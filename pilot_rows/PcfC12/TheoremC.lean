import PcfC12.MeanNorm
import PcfC12.Mean
import PcfC12.Norm

/-!
# Theorem C without hypotheses (C12.5)

The conditional theorem of C12.2 applied to the mean fact (C12.3) and the norm fact (C12.4).
-/

namespace PcfC12

theorem theorem_c_proved : TheoremCStatement :=
  fun s hs => theorem_c_of_mean_norm_proved lemma_b_mean_proved lemma_b_norm_proved s hs

end PcfC12
