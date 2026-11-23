# SPDX-License-Identifier: MIT
"""Shared tables and helpers for the verify bundle. Standard library only.

Everything the audit used is recorded here: Zenodo record ids, the toolchain group of each artifact, the project
directory inside each deposited archive, the module list for leanchecker default mode, and the root modules for the
--fresh and nanoda checks. The deposits themselves are the source of truth; this file only says how they were checked.

Work directory layout (default: work/ next to the scripts; a relative --work is resolved against the bundle root, never the current directory; override with --work):
  downloads/<record>/<files>   from fetch.py
  projects/<KEY>/              extracted copy of the deposited Lean project (built in place; the download is never touched)
  tools/                       nanoda_lib and lean4export clones (nanoda step only)
  ctrl/<toolchain>/            tiny control project (Good / Bad), written at run time
  logs/                        one log per command, plus results_<toolchain>.jsonl (one line per finished row, written as the run goes), result_<KEY>_*.json and RESULT lines on stdout
Logs are never overwritten: an existing log file name gets a numeric suffix."""
import ctypes, hashlib, json, os, re, shutil, signal, stat, subprocess, sys, time, zipfile

BUNDLE_VERSION = "1.0.0"  # written into every row of the results file; --resume uses only rows of the same version

RECORDS = {"A1": "23073027", "A2": "23309312", "A3": "23072950", "A4": "23073057",
           "A5": "23073077", "A6": "23581163", "A7": "23596311"}

# toolchain group -> artifacts (each deposit pins its own lean-toolchain; these are the three that occur)
GROUPS = {"v4.29.0": ["A1", "A4", "A5"], "v4.30.0": ["A3", "A6", "A7"], "v4.34.1": ["A2"]}

# artifact -> (zip file name in the record, Lean project directory inside the zip; "" = zip root)
PROJECT = {
    "A1": ("pcf-casoratian-lean-v1.0.1.zip", "pcf-casoratian-lean-v1.0.1"),
    "A2": ("evenquadcf_L1c_artifact.zip", "evenquadcf"),
    "A3": ("pcf-delta-v1.5.zip", "pcf-delta-v1.5/lean/pcf_continuant"),
    "A4": ("ebr-uplift-lean-v1.0.zip", "ebr-uplift-lean-v1.0"),
    "A5": ("qekr-tier2-source-v1.1.zip", ""),
    "A6": ("artifact.zip", "artifact/lean"),
    "A7": ("if-direction-conjecture-1.4-arXiv-2111.04468-v1.1.0.zip",
           "if-direction-conjecture-1.4-arXiv-2111.04468-v1.1.0/lean"),
}

# leanchecker default mode: all project modules in one call (imports, Mathlib included, are TRUSTED from the cached .olean files)
MODULES = {
    "A1": ["Casoratian", "CasoratianConcrete"],
    "A2": ["AnalyticAxiomAudit", "AnalyticStatements", "AxiomAudit", "EvenQuadCF", "EvenQuadCFAnalytic", "Statements"],
    "A3": ["PcfContinuant", "PcfContinuant.Basic", "PcfContinuant.Bracket", "PcfContinuant.GeneralCaso",
           "PcfContinuant.HermitePade", "PcfContinuant.HigherCaso", "PcfContinuant.Indep", "PcfContinuant.Sigma",
           "PcfContinuant.Sigma3", "PcfContinuant.Topic3", "PcfContinuant.Topic5"],
    "A4": ["EBR_uplift"],
    "A5": ["QEkr", "QEkr.IsDimIntersectingOf", "QEkr.PointPencilCounting.Basic", "QEkr.Substrate"],
    "A6": ["PcfC6", "PcfC6.DataTest", "PcfC6.Defs", "PcfC6.Smoke", "PcfC6.Statements", "PcfC6.T0", "PcfC6.T1", "PcfC6.T2"],
    "A7": ["PcfC7", "PcfC7.Axioms2", "PcfC7.Axioms3", "PcfC7.DataTest", "PcfC7.Defs", "PcfC7.Delta0Combine",
           "PcfC7.Delta0Drise", "PcfC7.Delta0Explicit", "PcfC7.Delta0Main", "PcfC7.Delta0Rise", "PcfC7.Families",
           "PcfC7.Gauss", "PcfC7.Lprime", "PcfC7.MainDelta0", "PcfC7.Sanity", "PcfC7.Smoke", "PcfC7.Statements",
           "PcfC7.StatementsM2", "PcfC7.StatementsM3"],
}

# root modules for `leanchecker --fresh` (one module per call) and for the nanoda export
ROOTS = {"A1": ["Casoratian", "CasoratianConcrete"], "A2": ["EvenQuadCFAnalytic", "EvenQuadCF"],
         "A3": ["PcfContinuant"], "A4": ["EBR_uplift"], "A5": ["QEkr"], "A6": ["PcfC6"], "A7": ["PcfC7.Axioms3"]}

# nanoda step: pinned revisions used in the audit (git rev-parse HEAD must equal these, else abort)
NANODA_URL, NANODA_REV = "https://github.com/ammkrn/nanoda_lib", "0da9f98feadd3a0a2ef4b3dbcf52a298a6fef929"
L4E_URL = "https://github.com/leanprover/lean4export"
L4E = {"v4.29.0": ("v4.29.0", "5a53b634f6a3e21e55b4852337c4fcf0781ad1aa"),
       "v4.30.0": ("v4.30.0", "a3e35a584f59b390667db7269cd37fca8575e4bf"),
       # no v4.34.1 tag exists upstream: the v4.34.0 tag is built with the v4.34.1 toolchain
       "v4.34.1": ("v4.34.0", "076e8e57707e813375e8f9da8bf989799ace9680")}
NANODA_CFG = {"use_stdin": False, "num_threads": 4, "stack_size_bytes": 536870912,
              "permitted_axioms": ["propext", "Classical.choice", "Quot.sound", "Lean.trustCompiler"],
              "unpermitted_axiom_hard_error": False, "nat_extension": True, "string_extension": True,
              "print_success_message": True}

# Timeouts in seconds. Each can be set with --timeout-<name> S or the environment variable VB_TIMEOUT_<NAME> (the flag wins over the variable, and the variable over this default).
#   leanchecker  leanchecker default mode and the two leanchecker controls
#   fresh        each `leanchecker --fresh <root>` call (the older --timeout S sets leanchecker and fresh)
#   lean4export  each lean4export call that writes an export for nanoda
#   nanoda       each nanoda_bin call
#   lake         each `lake build` and `lake exe cache get`
#   cargo        the cargo build of nanoda_lib
#   git          each git clone / checkout / rev-parse
# lean4export default 28800 s = 8 h. Basis: the audit exported A4 (EBR_uplift, 670,670 declarations) in 2512 s on a 16 GB machine (CHECKERS.md);
# an earlier clean run on a WSL distro with 7.2 GB of available RAM was still exporting A4 when its 7200 s limit expired. The time at 7-8 GB is not measured,
# so 28800 s is a margin (11.5 times the audit time), not a prediction. A run that reaches it records TIMEOUT for that row and continues.
TIMEOUT_DEFAULTS = {"leanchecker": 10800, "fresh": 10800, "lean4export": 28800, "nanoda": 14400, "lake": 14400, "cargo": 3600, "git": 1800}

MIN_FREE_GB = 40
WARN_RAM_GB = 10  # below this much available RAM a warning is printed (A4 export needs about 8 GB; see README, "Memory")
BAD_OUTPUT = ("leanchecker found a problem", "uncaught exception")
EXE = ".exe" if os.name == "nt" else ""
ROOT = os.path.dirname(os.path.abspath(__file__))

# control project: Bad adds `hacked : False` bypassing the kernel (debug.skipKernelTC); every checker must reject it
CTRL_FILES = {
    "Hack.lean": ("import Lean\nopen Lean Elab Command\n\nelab \"#hack\" : command => liftCoreM do\n"
                  "  let decl := Declaration.thmDecl\n"
                  "    { name := `hacked, levelParams := [], type := mkConst ``False, value := mkConst ``True.intro }\n"
                  "  withOptions (fun o => o.setBool `debug.skipKernelTC true) (addDecl decl)\n"),
    "Good.lean": "theorem good : 1 + 1 = 2 := rfl\n",
    "Bad.lean": "import Hack\n\n#hack\n",
    "lakefile.toml": ("name = \"ctrl\"\ndefaultTargets = [\"Hack\", \"Good\", \"Bad\"]\n\n"
                      "[[lean_lib]]\nname = \"Hack\"\n\n[[lean_lib]]\nname = \"Good\"\n\n[[lean_lib]]\nname = \"Bad\"\n"),
}


def sha256_file(path, chunk=1 << 22):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for b in iter(lambda: f.read(chunk), b""):
            h.update(b)
    return h.hexdigest()


def print_header(script):
    print("script sha256:", sha256_file(script))


def free_gb(path):
    return shutil.disk_usage(os.path.abspath(path)).free / 1024 ** 3


def work_dir(argv):
    """The work directory: --work PATH, default <bundle root>/work. A relative PATH is resolved against the bundle root,
    so the result does not depend on the current directory."""
    w = argv[argv.index("--work") + 1] if "--work" in argv else "work"
    return os.path.normpath(w if os.path.isabs(w) else os.path.join(ROOT, w))


def parse_seconds(text, origin):
    try:
        n = int(text)
    except (TypeError, ValueError):
        raise SystemExit("%s: %r is not a whole number of seconds" % (origin, text))
    if n <= 0:
        raise SystemExit("%s: the timeout must be at least 1 second, got %d" % (origin, n))
    return n


def timeout_for(name, argv, env=None):
    """Timeout in seconds for `name` (a key of TIMEOUT_DEFAULTS). Returns (seconds, source). Precedence: --timeout-<name> S, then (for leanchecker and fresh)
    the older --timeout S, then the environment variable VB_TIMEOUT_<NAME>, then the default. A bad value stops the run with a message."""
    env = os.environ if env is None else env
    if name not in TIMEOUT_DEFAULTS:
        raise KeyError(name)
    flags = ["--timeout-" + name] + (["--timeout"] if name in ("leanchecker", "fresh") else [])
    for f in flags:
        if f in argv:
            i = argv.index(f)
            if i + 1 >= len(argv):
                raise SystemExit("%s needs a number of seconds" % f)
            return parse_seconds(argv[i + 1], f), "flag " + f
    var = "VB_TIMEOUT_" + name.upper()
    if env.get(var, "") != "":
        return parse_seconds(env[var], var), "environment " + var
    return TIMEOUT_DEFAULTS[name], "default"


def all_timeouts(argv, env=None):
    """{name: (seconds, source)} for every timeout."""
    return {n: timeout_for(n, argv, env) for n in TIMEOUT_DEFAULTS}


def existing_ancestor(path):
    p = os.path.abspath(path)
    while not os.path.exists(p):
        parent = os.path.dirname(p)
        if parent == p:
            break
        p = parent
    return p


def is_wsl():
    if os.name == "nt":
        return False
    if os.environ.get("WSL_DISTRO_NAME") or os.environ.get("WSL_INTEROP"):
        return True
    try:
        return "microsoft" in open("/proc/sys/kernel/osrelease").read().lower()
    except OSError:
        return False


def disk_report(path, wsl=None):
    """Measure the free space of the filesystem that holds `path` (its nearest existing ancestor; the current directory is
    never used). Returns (free_gb, lines): the lines say what was measured, and on WSL warn that a virtual disk's free space
    is not the Windows drive's free space."""
    where = existing_ancestor(path)
    free = shutil.disk_usage(where).free / 1024 ** 3
    lines = ["free disk %.1f GB, measured on the filesystem of %s" % (free, where)]
    if is_wsl() if wsl is None else wsl:
        if where.startswith("/mnt/"):
            lines.append("WSL: this path is on a Windows drive mount, so the figure above is that Windows drive's free space.")
        else:
            lines.append("WARNING (WSL): the figure above is the free space of the distro's virtual disk, not of the Windows drive. "
                         "The virtual disk can grow only as far as the Windows drive that holds its ext4.vhdx file allows: "
                         "check the free space of that Windows drive yourself.")
    return free, lines


def finish_export(path, cleanup):
    """Record the sha256 and size of a nanoda export, then delete the export when `cleanup` is set. Call it only after nanoda
    has finished with the file. Returns a dict for the result file; a failed deletion is reported there and does not change a verdict."""
    info = {"export_sha256": sha256_file(path), "export_bytes": os.path.getsize(path), "export_deleted": False}
    if cleanup:
        try:
            os.remove(path)
            info["export_deleted"] = not os.path.exists(path)
        except OSError as e:
            info["export_delete_error"] = str(e)
    return info


def discard_export(path, cleanup):
    """For an export that is incomplete (lean4export timed out or failed): no hash is taken. Deleted when `cleanup` is set, else kept. Returns a dict for the result file."""
    info = {"export_partial": True, "export_bytes": os.path.getsize(path) if os.path.exists(path) else 0, "export_deleted": False}
    if cleanup and os.path.exists(path):
        try:
            os.remove(path)
            info["export_deleted"] = not os.path.exists(path)
        except OSError as e:
            info["export_delete_error"] = str(e)
    return info


def avail_ram_gb():
    if os.name != "nt":
        try:
            for l in open("/proc/meminfo"):
                if l.startswith("MemAvailable"):
                    return round(int(l.split()[1]) / 2 ** 20, 1)
        except OSError:
            pass
        return None

    class MS(ctypes.Structure):
        _fields_ = [("l", ctypes.c_ulong), ("m", ctypes.c_ulong)] + [(x, ctypes.c_ulonglong) for x in ("tp", "ap", "tpf", "apf", "tv", "av", "ae")]
    ms = MS(); ms.l = ctypes.sizeof(ms)
    ctypes.windll.kernel32.GlobalMemoryStatusEx(ctypes.byref(ms))
    return round(ms.ap / 2 ** 30, 1)


def fresh_name(path):
    """Never overwrite: return path, or path with a numeric suffix if it exists."""
    if not os.path.exists(path):
        return path
    b, e = os.path.splitext(path)
    i = 2
    while os.path.exists("%s_%d%s" % (b, i, e)):
        i += 1
    return "%s_%d%s" % (b, i, e)


def write_text(path, text):
    path = fresh_name(path)
    with open(path, "w", encoding="utf-8", newline="\n") as f:
        f.write(text)
    return path


class ResultsLost(BaseException):
    """The results file vanished or was changed by something else during the run. Derived from BaseException so that no per-row guard
    (`except Exception`) can swallow it: the run stops with RESULT: FAIL."""


class ResultsFile:
    """Append-only JSON-lines file, one line per finished row. Every append is opened, written, flushed, fsynced and closed.
    The expected byte size is tracked; verify() raises ResultsLost if the file is gone or its size is not the one this run wrote."""

    def __init__(self, path):
        self.path, self.size, self.count, self.skipped = path, 0, 0, 0

    def create(self):
        with open(self.path, "xb"):
            pass
        self.size = 0

    def read_rows(self):
        """Parse the file. Lines that are not valid JSON objects (a write cut short by a crash) are skipped and counted in the second return value."""
        data = open(self.path, "rb").read()
        rows, skipped = [], 0
        for l in data.split(b"\n"):
            if not l.strip():
                continue
            try:
                r = json.loads(l.decode("utf-8"))
            except ValueError:
                skipped += 1
                continue
            if isinstance(r, dict):
                rows.append(r)
            else:
                skipped += 1
        return rows, skipped, data

    def load(self):
        """Open an existing file for resuming. A last line without a newline gets one (an append), so the next row starts on its own line. Returns the rows."""
        rows, self.skipped, data = self.read_rows()
        if data and not data.endswith(b"\n"):
            with open(self.path, "ab") as f:
                f.write(b"\n")
            data += b"\n"
        self.size, self.count = len(data), len(rows)
        return rows

    def verify(self):
        if not os.path.isfile(self.path):
            raise ResultsLost("%s no longer exists" % self.path)
        n = os.path.getsize(self.path)
        if n != self.size:
            raise ResultsLost("%s has %d bytes, this run wrote %d" % (self.path, n, self.size))

    def append(self, row):
        self.verify()
        line = (json.dumps(row) + "\n").encode("utf-8")
        with open(self.path, "ab") as f:
            f.write(line)
            f.flush()
            os.fsync(f.fileno())
        self.size += len(line)
        self.count += 1

    def final_check(self):
        """At the end of the run: the file still exists, has the expected size, and holds exactly the rows this run and any resumed run wrote."""
        self.verify()
        rows, skipped, _ = self.read_rows()
        if len(rows) != self.count:
            raise ResultsLost("%s holds %d rows, expected %d" % (self.path, len(rows), self.count))
        return len(rows)


def latest_results(logs, tc):
    """The most recent results_<tc>[_N].jsonl in logs, or None."""
    pat = re.compile(r"^results_%s(?:_(\d+))?\.jsonl$" % re.escape(tc))
    best = None
    if os.path.isdir(logs):
        for n in os.listdir(logs):
            m = pat.match(n)
            if m:
                k = int(m.group(1) or 1)
                if best is None or k > best[0]:
                    best = (k, n)
    return os.path.join(logs, best[1]) if best else None


def _group_kwargs():
    # on POSIX the child starts in a session of its own, so its whole process group can be killed on timeout
    return {} if os.name == "nt" else {"start_new_session": True}


def kill_tree(p):
    """Kill the child and everything it started: taskkill /T on Windows, the whole process group on POSIX."""
    if os.name == "nt":
        try:
            subprocess.run(["taskkill", "/T", "/F", "/PID", str(p.pid)], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        except OSError:
            pass
    else:
        try:
            os.killpg(p.pid, signal.SIGKILL)
        except OSError:
            pass
    try:
        p.kill()
    except OSError:
        pass


def _reap(p):
    """Collect the output of a killed child; give up after 60 s if a survivor still holds the pipes."""
    try:
        return p.communicate(timeout=60)
    except subprocess.TimeoutExpired:
        return b"", b""


def run(cmd, cwd=None, timeout=None, env=None, log=None):
    """Run a command (list); stdout and stderr are captured together; the whole process tree is killed on timeout.
    Returns (rc, text, seconds); rc is the string "TIMEOUT" on timeout. The log (if given) is written, never overwritten."""
    exe = shutil.which(cmd[0], path=(env or os.environ).get("PATH")) or cmd[0]
    t0 = time.time()
    p = subprocess.Popen([exe] + list(cmd[1:]), cwd=cwd, env=env, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, **_group_kwargs())
    try:
        out, _ = p.communicate(timeout=timeout)
        rc = p.returncode
    except subprocess.TimeoutExpired:
        kill_tree(p)
        out, _ = _reap(p)
        rc = "TIMEOUT"
    text = (out or b"").decode("utf-8", "replace")
    dt = time.time() - t0
    if log:
        write_text(log, "$ %s\n# cwd %s\n# rc %s wall %.1fs\n%s" % (" ".join(cmd), cwd, rc, dt, text))
    return rc, text, dt


def run_split(cmd, cwd=None, timeout=None, env=None, stdout_path=None):
    """Like run(), but stdout and stderr are kept apart. With stdout_path the stdout goes to that file (and the returned stdout is "").
    Returns (rc, stdout, stderr, seconds); rc is "TIMEOUT" on timeout, after the whole process tree was killed."""
    exe = shutil.which(cmd[0], path=(env or os.environ).get("PATH")) or cmd[0]
    t0 = time.time()
    fh = open(stdout_path, "wb") if stdout_path else None
    try:
        p = subprocess.Popen([exe] + list(cmd[1:]), cwd=cwd, env=env, stdout=fh if fh else subprocess.PIPE, stderr=subprocess.PIPE, **_group_kwargs())
        try:
            out, err = p.communicate(timeout=timeout)
            rc = p.returncode
        except subprocess.TimeoutExpired:
            kill_tree(p)
            out, err = _reap(p)
            rc = "TIMEOUT"
    finally:
        if fh:
            fh.close()
    return rc, (out or b"").decode("utf-8", "replace"), (err or b"").decode("utf-8", "replace"), time.time() - t0


def leanchecker_verdict(rc, out):
    """PASS only if rc == 0 and the output has neither 'leanchecker found a problem' nor 'uncaught exception'."""
    return rc == 0 and not any(b in out for b in BAD_OUTPUT)


def nanoda_verdict(rc, out, err):
    """PASS only if rc == 0, stdout says 'Checked N declarations with no typechecker errors' and stderr has no panic.
    Returns (passed, N or None)."""
    m = re.search(r"Checked (\d+) declarations with no typechecker errors", out)
    return (rc == 0 and m is not None and "panicked" not in err), (int(m.group(1)) if m else None)


def extract_zip(zpath, dest):
    """Extract with '\\' in entry names treated as '/' (some deposits were zipped on Windows). Refuses paths that escape dest."""
    dest = os.path.abspath(dest)
    n = 0
    with zipfile.ZipFile(zpath) as z:
        for zi in z.infolist():
            name = zi.orig_filename.replace("\\", "/")
            target = os.path.abspath(os.path.join(dest, name))
            if not (target == dest or target.startswith(dest + os.sep)):
                raise RuntimeError("zip entry escapes destination: " + zi.orig_filename)
            if name.endswith("/"):
                os.makedirs(target, exist_ok=True)
                continue
            os.makedirs(os.path.dirname(target), exist_ok=True)
            with z.open(zi) as src, open(target, "wb") as dst:
                shutil.copyfileobj(src, dst)
            n += 1
    return n


def need_tools(names):
    missing = [n for n in names if shutil.which(n) is None]
    if missing:
        raise SystemExit("missing required tools on PATH: %s (see README.md, section \"Prerequisites\"). "
                         "On Linux, a shell that is not a login shell has not read the setup files of elan and cargo; "
                         "run   . \"$HOME/.elan/env\"; . \"$HOME/.cargo/env\"   beforehand." % ", ".join(missing))


def project_dir(work, key):
    z, sub = PROJECT[key]
    return os.path.join(work, "projects", key, *([p for p in sub.split("/") if p]))


def prepare_project(work, key, log):
    """Extract the downloaded zip into work/projects/<key> (if not already there)."""
    z, _ = PROJECT[key]
    zp = os.path.join(work, "downloads", RECORDS[key], z)
    if not os.path.isfile(zp):
        raise SystemExit("%s: %s not found; run fetch.py first" % (key, zp))
    dest = os.path.join(work, "projects", key)
    if not os.path.isdir(dest):
        n = extract_zip(zp, dest)
        log("%s: extracted %d files from %s (sha256 %s)" % (key, n, z, sha256_file(zp)))
    return project_dir(work, key)


def rmtree_readonly(path):
    """Delete a directory tree, including read-only files (git object files are read-only on Windows)."""
    def make_writable_and_retry(func, p, _exc):
        os.chmod(p, stat.S_IWRITE)
        func(p)
    if sys.version_info >= (3, 12):
        shutil.rmtree(path, onexc=make_writable_and_retry)
    else:
        shutil.rmtree(path, onerror=make_writable_and_retry)


def recover_lake(project, log, git_timeout=60, remove=None):
    """Broken-clone recovery, run before `lake exe cache get` and `lake build`. Every directory in <project>/.lake/packages must be a git clone that
    answers `git -C <dir> rev-parse HEAD`. If one does not (an interrupted clone leaves a directory with no HEAD), the whole <project>/.lake is
    deleted and lake rebuilds it from the pins in lake-manifest.json. `lake update` is never run and the manifest is never touched.
    `remove` replaces the deletion (tests). Returns the list of broken package names (empty = nothing was done)."""
    pk = os.path.join(project, ".lake", "packages")
    if not os.path.isdir(pk):
        return []
    broken = []
    for name in sorted(os.listdir(pk)):
        d = os.path.join(pk, name)
        if not os.path.isdir(d):
            continue
        if not os.path.exists(os.path.join(d, ".git")):
            broken.append(name)
            log("recovery check: %s has no .git entry" % d)
            continue
        rc, out, _ = run(["git", "-C", d, "rev-parse", "HEAD"], timeout=git_timeout)
        if rc != 0:
            broken.append(name)
            log("recovery check: git -C %s rev-parse HEAD failed (rc=%s): %s" % (d, rc, out.strip()[:300]))
    if not broken:
        return []
    lk = os.path.join(project, ".lake")
    log("RECOVERY: broken package clone(s) %s in %s; deleting %s and rebuilding from the pins in lake-manifest.json (lake update is not run)" % (", ".join(broken), project, lk))
    (remove or rmtree_readonly)(lk)
    return broken


def build_project(work, key, tlog, log, lake_timeout=14400, git_timeout=60, remove=None):
    """recover_lake, then lake exe cache get (prebuilt Mathlib .olean files), then lake build. The pins in lake-manifest.json are never changed.
    Returns "OK", "FAILED" or "TIMEOUT" (the build timed out)."""
    d = project_dir(work, key)
    recover_lake(d, log, git_timeout, remove)
    rc, out, s = run(["lake", "exe", "cache", "get"], d, lake_timeout, log=os.path.join(tlog, "%s_cache_get.txt" % key))
    log("%s: lake exe cache get rc=%s %.0fs" % (key, rc, s))
    rc, out, s = run(["lake", "build"], d, lake_timeout, log=os.path.join(tlog, "%s_build.txt" % key))
    status = "OK" if rc == 0 else ("TIMEOUT" if rc == "TIMEOUT" else "FAILED")
    log("%s: lake build rc=%s %.0fs %s" % (key, rc, s, status))
    return status


def make_control(work, tc):
    """Create work/ctrl/<tc>/ and build it. Returns the directory."""
    d = os.path.join(work, "ctrl", tc)
    os.makedirs(d, exist_ok=True)
    for n, t in CTRL_FILES.items():
        p = os.path.join(d, n)
        if not os.path.exists(p):
            with open(p, "w", encoding="utf-8", newline="\n") as f:
                f.write(t)
    p = os.path.join(d, "lean-toolchain")
    if not os.path.exists(p):
        with open(p, "w", newline="\n") as f:
            f.write("leanprover/lean4:%s\n" % tc)
    return d
