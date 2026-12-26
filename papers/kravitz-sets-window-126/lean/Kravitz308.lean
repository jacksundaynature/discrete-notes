import KravitzSound
import KravitzPart1
import KravitzPart2
import KravitzPart3

open Finset KravitzCheck
open scoped Pointwise

namespace KravitzWindow

lemma good_309 : Good table 309 :=
  steps_sound (a := 230) (steps_sound (a := 228) (steps_sound good_one (by norm_num) 227 part1) (by norm_num) 2 part2)
    (by norm_num) 79 part3

/-- `Δ_{42,0}({0, …, 307}) = 84`. -/
theorem localMaxInt_42_Icc_307 : localMaxInt 42 (Icc (0 : ℤ) 307) = 84 := by
  have := localMax_of_good (m := 308) (v := 84) good_309 (by decide +kernel) (by decide +kernel)
  simpa using this

/-- In a cyclic group of any order `n ≥ 1`: if `42` is not in `A + A - 2 A`, then `|A| ≤ 3 n / 11`. -/
theorem card_le_of_42 {n : ℕ} [NeZero n] {A : Finset (ZMod n)} (hA : (42 : ZMod n) ∉ sumsetMod A) : 11 * #A ≤ 3 * n := by
  have := density_of_window (m := 308) (v := 84)
    (fun X hX a => (good_309 308 (by norm_num) X hX a).trans (by decide +kernel)) hA
  omega

/-- For every prime `p ≥ 11`: if `A + A - 2 A` is not everything, then `|A| ≤ 3 p / 11`. -/
theorem card_le_three_elevenths {p : ℕ} [NeZero p] (hp : p.Prime) (h11 : 11 ≤ p) {A : Finset (ZMod p)}
    (hA : sumsetMod A ≠ univ) : 11 * #A ≤ 3 * p := by
  refine density_prime hp (fun h => ?_) hA fun B hB => card_le_of_42 hB
  have h1 : p ∣ 42 := (ZMod.natCast_eq_zero_iff 42 p).mp (by exact_mod_cast h)
  have h2 : p ≤ 42 := Nat.le_of_dvd (by norm_num) h1
  interval_cases p <;> first | omega | (exact absurd hp (by norm_num))

/-- The bound is attained for `p = 11`. -/
theorem eleven_sharp : ∃ A : Finset (ZMod 11), sumsetMod A ≠ univ ∧ #A = 3 :=
  ⟨{0, 1, 2}, by unfold sumsetMod; decide +kernel, by decide +kernel⟩

end KravitzWindow

#print axioms KravitzWindow.localMaxInt_42_Icc_307
#print axioms KravitzWindow.card_le_of_42
#print axioms KravitzWindow.card_le_three_elevenths
#print axioms KravitzWindow.eleven_sharp
