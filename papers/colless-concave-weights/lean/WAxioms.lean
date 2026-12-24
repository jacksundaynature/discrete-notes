import WTree
open TreeBalW
#print axioms main
#print axioms decomp
#print axioms thmE
#print axioms thmE_unique
#print axioms corE
#print axioms exists_gfb
#print axioms BT.Iso.cost_eq
#check @thmE
#check @thmE_unique
#check @corE
-- the hypotheses, including strict concavity, hold for w(j) = 1/j, N = 6
example : Hyp (fun j => 1 / (j:ℝ)) 6 ∧ ∀ j : ℕ, 3 ≤ j → j + 2 ≤ 6 →
    ((j:ℝ) - 1) * (1 / (j:ℝ)) + (((j + 2 : ℕ):ℝ) - 1) * (1 / ((j + 2 : ℕ):ℝ))
      < 2 * ((((j + 1 : ℕ):ℝ) - 1) * (1 / ((j + 1 : ℕ):ℝ))) := by
  refine ⟨⟨fun j h1 h2 => ?_, fun j h1 h2 => ?_, fun j h1 h2 => ?_⟩, fun j h1 h2 => ?_⟩
  all_goals (have : j ≤ 5 := by omega); interval_cases j <;> first | omega | norm_num
