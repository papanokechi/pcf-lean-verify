# SPDX-License-Identifier: MIT
"""Build and check every artifact of one toolchain group. Imported by check_v4.29.0.py, check_v4.30.0.py, check_v4.34.1.py.

Steps (each command is logged under DIR/logs; logs are never overwritten):
  0. preflight: tools on PATH, free disk >= 40 GB (the free space it measured, and where, is printed; on WSL a warning says that a virtual disk's
     free space is not the Windows drive's), available RAM printed (a warning below 10 GB), the timeouts in force printed.
  1. for each artifact: extract the downloaded zip into DIR/projects/<KEY>; check that every package clone in DIR/projects/<KEY>/.lake/packages answers
     `git rev-parse HEAD` (if one does not, that project's .lake is deleted and rebuilt from the pins; `lake update` is never run); `lake exe cache get`; `lake build`.
     Pins are never changed.
  2. controls (a checker that cannot fail proves nothing): build DIR/ctrl/<toolchain> with a module Bad that adds `hacked : False`
     bypassing the kernel. leanchecker (default) must reject Bad with "leanchecker found a problem in Bad"; leanchecker --fresh must
     reject it with "while replaying declaration 'hacked'"; nanoda must reject it (rc != 0 with its own assertion). Good must pass.
     A control counts as CAUGHT only when the checker prints its own rejection message, not when something else crashes.
  3. leanchecker default mode: all project modules in one call. Project declarations are replayed; imports, including Mathlib,
     are TRUSTED from the cached .olean files.
  4. leanchecker --fresh <root>: replays every constant, Mathlib included, one root module per call (hours).
  5. nanoda (independent implementation of the Lean kernel, written in Rust): lean4export -> nanoda_bin, one root module per call.
     With --cleanup-exports the export file is deleted as soon as nanoda has finished with it; its sha256 and size are recorded before that
     (in result_<toolchain>.json and in the log). The verdicts and the comparison with EXPECTED.tsv do not change.
Every row ends as one outcome: PASS, FAIL, FINDING:<cause>, TIMEOUT (its time limit was reached; the process tree was killed and the run goes on) or
ERROR (the row raised an exception; the run goes on). Each finished row is appended to DIR/logs/results_<toolchain>.jsonl at once. TIMEOUT and ERROR rows have no
verdict, so they make the final comparison FAIL; they are listed with their elapsed time. If the results file disappears or changes size during the run, the run stops with RESULT: FAIL.
Options: --work DIR (default: work/ next to the scripts; a relative DIR is resolved against the bundle root, not the current directory)
         --only A1,A4  --skip-fresh  --skip-nanoda  --skip-default
         --timeout-NAME SECONDS, NAME = leanchecker, fresh, lean4export, nanoda, lake, cargo, git (environment variable VB_TIMEOUT_<NAME>; defaults in common.py;
           the older --timeout SECONDS sets leanchecker and fresh)
         --resume (use the latest results_<toolchain>.jsonl of this bundle version and skip every row that ended PASS, FAIL or FINDING; TIMEOUT and ERROR rows run again)
         --cleanup-exports (delete each nanoda export after its check; off unless given)
         --expected PATH (default: EXPECTED.tsv next to this script)  --partial (a deliberately partial run: rows not run are listed, not failed)
Prints per item its outcome, writes DIR/logs/result_<toolchain>.json, then compares every item (skipped rows included) with EXPECTED.tsv (see expected.py) and
ends with "RESULT: PASS" only if every expected row matches (a documented gap such as A5 nanoda QEkr counts as matching), else "RESULT: FAIL" with a diff."""
import json, os, sys, time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import common as C
import expected as E

COMPLETED = ("PASS", "FAIL")


def _completed(outcome):
    return outcome in COMPLETED or str(outcome).startswith("FINDING:")


class Ctx:
    def __init__(self, tc, argv):
        self.tc = tc
        self.work = C.work_dir(argv)
        self.keys = (argv[argv.index("--only") + 1].split(",") if "--only" in argv else C.GROUPS[tc])
        bad = [k for k in self.keys if k not in C.GROUPS[tc]]
        if bad:
            raise SystemExit("artifacts %s are not in toolchain group %s" % (bad, tc))
        self.skip_fresh, self.skip_nanoda, self.skip_default = "--skip-fresh" in argv, "--skip-nanoda" in argv, "--skip-default" in argv
        self.timeouts = C.all_timeouts(argv)
        self.t = {n: v[0] for n, v in self.timeouts.items()}
        self.expected = os.path.abspath(argv[argv.index("--expected") + 1] if "--expected" in argv else os.path.join(os.path.dirname(os.path.abspath(__file__)), "EXPECTED.tsv"))
        self.partial = "--partial" in argv
        self.cleanup_exports = "--cleanup-exports" in argv
        self.resume = "--resume" in argv
        self.logs = os.path.join(self.work, "logs")
        os.makedirs(self.logs, exist_ok=True)
        self.items = []
        self.done = {}
        self.blocked = {}
        self.open_results()

    def log(self, s):
        print(s, flush=True)

    def open_results(self):
        path = C.latest_results(self.logs, self.tc) if self.resume else None
        if path:
            self.results = C.ResultsFile(path)
            rows = self.results.load()
            other = 0
            for r in rows:
                if r.get("bundle_version") != C.BUNDLE_VERSION or r.get("toolchain") != self.tc:
                    other += 1
                    continue
                if r.get("key"):
                    k = tuple(r["key"])
                    if _completed(r.get("outcome")):
                        self.done[k] = r
                    else:
                        self.done.pop(k, None)
            self.log("--resume: %s holds %d rows (%d unreadable lines skipped, %d from another bundle version or toolchain); %d rows are already recorded and are skipped"
                     % (path, len(rows), self.results.skipped, other, len(self.done)))
        else:
            if self.resume:
                self.log("--resume: no results file for %s in %s; starting an empty one" % (self.tc, self.logs))
            path = C.fresh_name(os.path.join(self.logs, "results_%s.jsonl" % self.tc))
            self.results = C.ResultsFile(path)
            self.results.create()
        self.log("results file (one line per finished row): %s" % path)

    def record(self, name, passed, key=None, cause=None, outcome=None, **kw):
        """key = (artifact, root, checker) ties the item to an EXPECTED.tsv row; cause names a documented finding (e.g. sorryAx);
        outcome TIMEOUT or ERROR marks a row that has no verdict. The row is appended to the results file before it is counted."""
        cls = E.classify(passed, cause, outcome)
        row = {"bundle_version": C.BUNDLE_VERSION, "toolchain": self.tc, "item": name, "key": list(key) if key else None,
               "outcome": cls, "passed": bool(passed) and cls == "PASS", "utc": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime())}
        row.update(kw)
        self.results.append(row)
        self.items.append(row)
        if cls == "TIMEOUT":
            when = ("after %.0f s" % row["seconds"]) if "seconds" in row else "(elapsed time not recorded)"
            self.log("%s: TIMEOUT %s (limit %s s; see README, \"Time limits\")" % (name, when, row.get("limit_s", "?")))
        elif cls == "ERROR":
            self.log("%s: ERROR (%s)" % (name, row.get("error", "")))
        else:
            self.log("%s: %s" % (name, "PASS" if passed else ("FAIL (finding: %s)" % cause if cause else "FAIL")))
        return row["passed"]

    def resumed(self, key):
        """True (and the stored row is counted, not written again) if this key was recorded by an earlier run that --resume is continuing."""
        r = self.done.get(tuple(key))
        if r is None:
            return False
        self.items.append(dict(r, resumed=True))
        self.log("%s: %s (resumed from results file; recorded %s, %s s)" % (r["item"], r["outcome"], r.get("utc", "?"), r.get("seconds", "?")))
        return True

    def pending(self, key):
        return tuple(key) not in self.done

    def run_row(self, name, key, fn):
        """Run one row. Resumed rows are counted without running. Any exception (SystemExit included) in the row becomes an ERROR row and the run goes on.
        KeyboardInterrupt, and the loss of the results file (ResultsLost), are not caught here."""
        if self.resumed(key):
            return self.done[tuple(key)]["passed"]
        if key[0] in self.blocked:
            return self.record(name, False, key=key, outcome="ERROR", error="not run: %s" % self.blocked[key[0]])
        n0 = len(self.items)
        try:
            return fn()
        except (Exception, SystemExit) as e:
            if len(self.items) == n0:
                return self.record(name, False, key=key, outcome="ERROR", error=repr(e))
            self.log("exception after the row was recorded: %r" % (e,))
            return False


def ctrl_default(ctx, cdir):
    """Returns (ok, timed_out)."""
    rc, out, s = C.run(["lake", "env", "leanchecker", "-v", "Bad"], cdir, ctx.t["leanchecker"], log=os.path.join(ctx.logs, "ctrl_%s_default_Bad.txt" % ctx.tc))
    caught = rc not in (0, "TIMEOUT") and "leanchecker found a problem in Bad" in out
    rc2, out2, _ = C.run(["lake", "env", "leanchecker", "-v", "Good"], cdir, ctx.t["leanchecker"], log=os.path.join(ctx.logs, "ctrl_%s_default_Good.txt" % ctx.tc))
    good = C.leanchecker_verdict(rc2, out2)
    ctx.log("CONTROL %s leanchecker default: Good accepted=%s, Bad rejected by the checker's own message=%s" % (ctx.tc, good, caught))
    if caught:
        ctx.log("CONTROL %s mutant Bad (leanchecker default): RESULT: FAIL (expected, control)" % ctx.tc)
    return caught and good, "TIMEOUT" in (rc, rc2)


def ctrl_fresh(ctx, cdir):
    """Returns (ok, timed_out)."""
    rc, out, s = C.run(["lake", "env", "leanchecker", "--fresh", "Bad"], cdir, ctx.t["fresh"], log=os.path.join(ctx.logs, "ctrl_%s_fresh_Bad.txt" % ctx.tc))
    caught = rc not in (0, "TIMEOUT") and "while replaying declaration 'hacked'" in out
    ctx.log("CONTROL %s leanchecker --fresh: Bad rejected by the checker's own replay message=%s" % (ctx.tc, caught))
    if caught:
        ctx.log("CONTROL %s mutant Bad (leanchecker --fresh): RESULT: FAIL (expected, control)" % ctx.tc)
    return caught, rc == "TIMEOUT"


def do_default(ctx, key):
    k = (key, E.ALL_MODULES, "leanchecker-default")
    mods = C.MODULES[key]
    name = "%s leanchecker default (%d modules; Mathlib imports trusted)" % (key, len(mods))

    def go():
        rc, out, s = C.run(["lake", "env", "leanchecker", "-v"] + mods, C.project_dir(ctx.work, key), ctx.t["leanchecker"], log=os.path.join(ctx.logs, "%s_leanchecker_default.txt" % key))
        return ctx.record(name, C.leanchecker_verdict(rc, out), key=k, outcome="TIMEOUT" if rc == "TIMEOUT" else None, rc=rc, seconds=round(s, 1), limit_s=ctx.t["leanchecker"])
    return ctx.run_row(name, k, go)


def do_fresh(ctx, key):
    ok = True
    for root in C.ROOTS[key]:
        k = (key, root, "leanchecker-fresh")
        name = "%s leanchecker --fresh %s (Mathlib replayed)" % (key, root)

        def go(root=root, k=k, name=name):
            rc, out, s = C.run(["lake", "env", "leanchecker", "--fresh", root], C.project_dir(ctx.work, key), ctx.t["fresh"], log=os.path.join(ctx.logs, "%s_leanchecker_fresh_%s.txt" % (key, root)))
            return ctx.record(name, C.leanchecker_verdict(rc, out), key=k, outcome="TIMEOUT" if rc == "TIMEOUT" else None, rc=rc, seconds=round(s, 1), limit_s=ctx.t["fresh"])
        ok = ctx.run_row(name, k, go) and ok
    return ok


def build_nanoda_tools(ctx):
    tools = os.path.join(ctx.work, "tools")
    os.makedirs(tools, exist_ok=True)
    env = dict(os.environ)
    env["PATH"] = os.path.expanduser(os.path.join("~", ".cargo", "bin")) + os.pathsep + env["PATH"]
    C.need_tools(["git", "cargo", "lake"])

    def clone(name, url, ref, rev):
        d = os.path.join(tools, name)
        if not os.path.isdir(os.path.join(d, ".git")):
            C.run(["git", "clone", url, d], tools, ctx.t["git"], log=os.path.join(ctx.logs, "clone_%s.txt" % name))
        C.run(["git", "checkout", "--detach", ref], d, ctx.t["git"], log=os.path.join(ctx.logs, "checkout_%s.txt" % name))
        rc, out, _ = C.run(["git", "rev-parse", "HEAD"], d, ctx.t["git"])
        if out.strip() != rev:
            raise SystemExit("%s: HEAD %s != pinned %s; aborting" % (name, out.strip(), rev))
        return d
    nd = clone("nanoda_lib", C.NANODA_URL, C.NANODA_REV, C.NANODA_REV)
    rc, _, s = C.run(["cargo", "build", "--release"], nd, ctx.t["cargo"], env=env, log=os.path.join(ctx.logs, "cargo_build_nanoda.txt"))
    nbin = os.path.join(nd, "target", "release", "nanoda_bin" + C.EXE)
    if rc != 0 or not os.path.isfile(nbin):
        raise SystemExit("cargo build of nanoda_lib failed (rc=%s); see logs" % rc)
    tag, rev = C.L4E[ctx.tc]
    ld = clone("lean4export_" + ctx.tc, C.L4E_URL, tag, rev)
    e2 = dict(env); e2["ELAN_TOOLCHAIN"] = "leanprover/lean4:" + ctx.tc
    rc, _, s = C.run(["lake", "build"], ld, ctx.t["lake"], env=e2, log=os.path.join(ctx.logs, "lake_build_lean4export_%s.txt" % ctx.tc))
    l4e = os.path.join(ld, ".lake", "build", "bin", "lean4export" + C.EXE)
    if rc != 0 or not os.path.isfile(l4e):
        raise SystemExit("lake build of lean4export %s failed (rc=%s); see logs" % (tag, rc))
    ctx.log("nanoda_lib %s nanoda_bin sha256 %s" % (C.NANODA_REV, C.sha256_file(nbin)))
    ctx.log("lean4export %s (%s) sha256 %s" % (tag, rev, C.sha256_file(l4e)))
    return nbin, l4e, env


def nanoda_one(ctx, nbin, l4e, env, projdir, root, tag):
    """Export `root` from projdir with lean4export and check it with nanoda.
    Returns (passed, rc, out, err, decls, seconds, export); `export` holds the export's sha256, size and deletion state (empty if no export was made).
    rc is "TIMEOUT:lean4export" or "TIMEOUT:nanoda" if a time limit was reached (the process tree was killed). An incomplete export is not hashed;
    with ctx.cleanup_exports it is deleted. With ctx.cleanup_exports a complete export is deleted only after nanoda has finished with it."""
    ex = os.path.join(ctx.work, "nanoda_work")
    os.makedirs(ex, exist_ok=True)
    exp = C.fresh_name(os.path.join(ex, "%s_%s.ndjson" % (tag, root)))
    t0 = time.time()
    rc, _, err, _ = C.run_split(["lake", "env", l4e, root], projdir, ctx.t["lean4export"], env, stdout_path=exp)
    if rc == "TIMEOUT":
        return False, "TIMEOUT:lean4export", "", err[-600:], None, time.time() - t0, C.discard_export(exp, ctx.cleanup_exports)
    if rc != 0:
        return False, "export rc=%d" % rc, "", err[-600:], None, time.time() - t0, C.discard_export(exp, ctx.cleanup_exports)
    cfg = dict(C.NANODA_CFG); cfg["export_file_path"] = os.path.abspath(exp)
    cp = C.fresh_name(os.path.join(ex, "%s_%s.json" % (tag, root)))
    with open(cp, "w") as f:
        json.dump(cfg, f, indent=1)
    qrc, qout, qerr, _ = C.run_split([nbin, cp], None, ctx.t["nanoda"])
    export = C.finish_export(exp, ctx.cleanup_exports)
    if qrc == "TIMEOUT":
        return False, "TIMEOUT:nanoda", qout, qerr, None, time.time() - t0, export
    passed, n = C.nanoda_verdict(qrc, qout, qerr)
    if os.name == "nt" and not export["export_deleted"]:
        try:
            C.run_split(["compact", "/c", "/exe:lzx", exp])
        except OSError:
            pass  # compression is optional; the verdict is already known
    return passed, qrc, qout, qerr, n, time.time() - t0, export


def log_export(ctx, label, export):
    if export and "export_sha256" in export:
        ctx.log("export %s: sha256 %s, %d bytes, deleted=%s" % (label, export["export_sha256"], export["export_bytes"], export["export_deleted"]))
    elif export:
        ctx.log("export %s: incomplete, %d bytes, deleted=%s" % (label, export["export_bytes"], export["export_deleted"]))


def nanoda_controls(ctx, nbin, l4e, env, cdir):
    """Returns (ok, timed_out)."""
    g, grc, _, _, _, _, gx = nanoda_one(ctx, nbin, l4e, env, cdir, "Good", "ctrl_" + ctx.tc)
    log_export(ctx, "control Good", gx)
    b, rc, out, err, _, _, bx = nanoda_one(ctx, nbin, l4e, env, cdir, "Bad", "ctrl_" + ctx.tc)
    log_export(ctx, "control Bad", bx)
    caught = (not b) and rc != 0 and "assertion failed" in err
    ctx.log("CONTROL %s nanoda: Good accepted=%s, Bad rejected by nanoda's own assertion=%s" % (ctx.tc, g, caught))
    if caught:
        ctx.log("CONTROL %s mutant Bad (nanoda): RESULT: FAIL (expected, control)" % ctx.tc)
    return g and caught, str(grc).startswith("TIMEOUT") or str(rc).startswith("TIMEOUT")


def do_nanoda_row(ctx, nbin, l4e, env, key, root):
    k = (key, root, "nanoda")
    name = "%s nanoda %s" % (key, root)

    def go():
        if C.free_gb(ctx.work) < 6:
            return ctx.record(name, False, key=k, why="free disk below 6 GB")
        passed, rc, out, err, n, s, ex = nanoda_one(ctx, nbin, l4e, env, C.project_dir(ctx.work, key), root, key)
        log_export(ctx, "%s %s" % (key, root), ex)
        C.write_text(os.path.join(ctx.logs, "%s_nanoda_%s.txt" % (key, root)), "rc %s\n--stdout--\n%s\n--stderr--\n%s\n" % (rc, out[-4000:], err[-4000:]))
        timed = str(rc).startswith("TIMEOUT")
        cause = "sorryAx" if (not passed and not timed and "depends on sorryAx" in (out + err)) else None
        limit = ctx.t["nanoda"] if rc == "TIMEOUT:nanoda" else ctx.t["lean4export"]
        return ctx.record(name, passed, key=k, cause=cause, outcome="TIMEOUT" if timed else None, rc=rc, declarations=n, seconds=round(s, 1), limit_s=limit, **ex)
    return ctx.run_row(name, k, go)


def do_nanoda(ctx, cdir):
    keys = [(key, root) for key in ctx.keys for root in C.ROOTS[key]]
    if not any(ctx.pending((a, r, "nanoda")) for a, r in keys):
        for a, r in keys:
            ctx.resumed((a, r, "nanoda"))
        return True
    ok, tools, why = True, None, None
    try:
        tools = build_nanoda_tools(ctx)
        good, timed_out = nanoda_controls(ctx, *tools, cdir)
        if not good:
            ctx.record("nanoda control %s" % ctx.tc, False, outcome="TIMEOUT" if timed_out else None, limit_s=ctx.t["lean4export"])
            why = "control"
    except (Exception, SystemExit) as e:
        ctx.record("nanoda tools or control %s" % ctx.tc, False, outcome="ERROR", error=repr(e))
        why = "error: %r" % (e,)
    for key, root in keys:
        k = (key, root, "nanoda")
        if why is None:
            ok = do_nanoda_row(ctx, *tools, key, root) and ok
        elif ctx.resumed(k):
            continue
        elif why == "control":
            ok = False
        else:
            ok = ctx.record("%s nanoda %s" % (key, root), False, key=k, outcome="ERROR", error="not run: nanoda tools or control failed (%s)" % why) and ok
    return ok


def run_group(tc, argv, script):
    sys.stdout.reconfigure(encoding="utf-8")
    C.print_header(script)
    ctx = Ctx(tc, argv)
    try:
        return run_body(ctx)
    except C.ResultsLost as e:
        ctx.log("RESULTS FILE LOST: %s" % e)
        print("RESULT: FAIL (results file lost or changed during the run: %s ; the rows written so far are in the log and on stdout)" % e)
        return 1
    except Exception as e:
        ctx.log("UNEXPECTED ERROR outside any row: %r" % (e,))
        print("RESULT: FAIL (unexpected error outside any row: %r)" % (e,))
        return 1


def run_body(ctx):
    tc = ctx.tc
    ctx.log("toolchain group %s ; artifacts %s ; work dir %s" % (tc, ctx.keys, ctx.work))
    ctx.log("timeouts (seconds): " + ", ".join("%s %d (%s)" % (n, v[0], v[1]) for n, v in ctx.timeouts.items()))
    C.need_tools(["elan", "lake", "git"])
    fg, disk_lines = C.disk_report(ctx.work)
    for line in disk_lines:
        ctx.log(line)
    ram = C.avail_ram_gb()
    ctx.log("need >= %d GB free (a floor, not the peak: see README, \"Disk space\") ; available RAM %s GB ; deletion of nanoda exports after each check: %s" % (C.MIN_FREE_GB, ram, "ON" if ctx.cleanup_exports else "OFF"))
    if ram is not None and ram < C.WARN_RAM_GB:
        ctx.log("WARNING: less than %d GB of RAM is available. The A4 export needs about 8 GB; with less it is much slower and may reach its timeout (README, \"Memory\")." % C.WARN_RAM_GB)
    if fg < C.MIN_FREE_GB:
        print("RESULT: FAIL (less than %d GB free; measured %.1f GB)" % (C.MIN_FREE_GB, fg))
        return 1
    rows = {"default": [(k, E.ALL_MODULES, "leanchecker-default") for k in ctx.keys] if not ctx.skip_default else [],
            "fresh": [(k, r, "leanchecker-fresh") for k in ctx.keys for r in C.ROOTS[k]] if not ctx.skip_fresh else [],
            "nanoda": [(k, r, "nanoda") for k in ctx.keys for r in C.ROOTS[k]] if not ctx.skip_nanoda else []}
    need = {k[0] for ks in rows.values() for k in ks if ctx.pending(k)}
    for key in ctx.keys:
        if key not in need:
            ctx.log("%s: every selected row is already recorded; prepare, build and checks are skipped" % key)
            continue
        try:
            C.prepare_project(ctx.work, key, ctx.log)
            st = C.build_project(ctx.work, key, ctx.logs, ctx.log, ctx.t["lake"], ctx.t["git"])
            if st != "OK":
                ctx.record("%s build" % key, False, outcome="TIMEOUT" if st == "TIMEOUT" else None, limit_s=ctx.t["lake"])
        except (Exception, SystemExit) as e:
            ctx.blocked[key] = repr(e)
            ctx.record("%s prepare or build" % key, False, outcome="ERROR", error=repr(e))
    cdir = None
    if need:
        cdir = C.make_control(ctx.work, tc)
        rc, _, _ = C.run(["lake", "build"], cdir, ctx.t["lake"], log=os.path.join(ctx.logs, "ctrl_%s_build.txt" % tc))
        if rc != 0:
            print("RESULT: FAIL (control project did not build; rc=%s)" % rc)
            return 1
    for label, ctrl, fn, ks in (("leanchecker default", ctrl_default, do_default, rows["default"]),
                                ("leanchecker --fresh", ctrl_fresh, do_fresh, rows["fresh"])):
        if not ks:
            continue
        if not any(ctx.pending(k) for k in ks):
            for k in ks:
                ctx.resumed(k)
            continue
        try:
            good, timed_out = ctrl(ctx, cdir)
        except (Exception, SystemExit) as e:
            ctx.record("%s control %s" % (label, tc), False, outcome="ERROR", error=repr(e))
            good, timed_out = None, False
        if good:
            for key in ctx.keys:
                fn(ctx, key)
        else:
            if good is not None:
                ctx.record("%s control %s" % (label, tc), False, outcome="TIMEOUT" if timed_out else None, limit_s=ctx.t["fresh" if "fresh" in label else "leanchecker"])
            for k in ks:
                ctx.resumed(k)
    if rows["nanoda"]:
        do_nanoda(ctx, cdir)
    p = C.write_text(os.path.join(ctx.logs, "result_%s.json" % tc), json.dumps({"toolchain": tc, "items": ctx.items}, indent=1))
    n_rows = ctx.results.final_check()
    n_fail = sum(1 for i in ctx.items if not i["passed"])
    print("items: %d ; failing (before the comparison with EXPECTED.tsv): %d ; result file %s ; results file %s (%d rows)" % (len(ctx.items), n_fail, p, ctx.results.path, n_rows))
    ok = bool(ctx.items) and E.report(ctx.items, tc, ctx.keys, ctx.expected, ctx.partial, ctx.log)
    return 0 if ok else 1
