import Cor3Upper
import Cor3Lower

/-!
# Corollary 3(b) of AMR-2026-053 with the constants `c = 1/8` and `C = 8`
-/

namespace OneCat

namespace S052

/-- **Corollary 3(b).** For `k ≥ 2` and `m ≥ 5`,
`(1/8) k log(2 + m/k) ≤ log log M_k(m) ≤ 8 k log(2 + m/k)` (logarithms to base 2). -/
theorem cor3b {k m : ℕ} (hk : 2 ≤ k) (hm : 5 ≤ m) :
    1 / 8 * (k : ℝ) * Real.logb 2 (2 + (m : ℝ) / k) ≤ Real.logb 2 (Real.logb 2 (Mk k m)) ∧
      Real.logb 2 (Real.logb 2 (Mk k m)) ≤ 8 * (k : ℝ) * Real.logb 2 (2 + (m : ℝ) / k) :=
  ⟨cor3b_lower hk hm, cor3b_upper hk (by omega)⟩

end S052

end OneCat

#print axioms OneCat.S052.cor3b
