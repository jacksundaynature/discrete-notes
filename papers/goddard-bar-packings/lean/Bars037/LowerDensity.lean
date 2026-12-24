import Bars037.Example

/-!
# The lower density of a maximal packing (AMR-2026-037, Corollary 4)

The lower and the upper density in the squares with a fixed corner, as a lower and an upper limit. They exist for every packing,
also if the density does not exist.
-/

namespace Bars037

open Filter

/-- The proportion of covered cells in the square of `N × N` cells with the corner `(r, c)`. -/
noncomputable def ratio (P : Set (Set (ℤ × ℤ))) (r c : ℤ) (N : ℕ) : ℝ := (count P r c N : ℝ) / (N : ℝ) ^ 2

/-- The lower density: the lower limit of the proportion of covered cells. -/
noncomputable def lowerDensity (P : Set (Set (ℤ × ℤ))) (r c : ℤ) : ℝ := liminf (ratio P r c) atTop

/-- The upper density. -/
noncomputable def upperDensity (P : Set (Set (ℤ × ℤ))) (r c : ℤ) : ℝ := limsup (ratio P r c) atTop

variable {P : Set (Set (ℤ × ℤ))}

theorem ratio_nonneg (r c : ℤ) (N : ℕ) : 0 ≤ ratio P r c N := by unfold ratio; positivity

theorem ratio_le_one (r c : ℤ) (N : ℕ) : ratio P r c N ≤ 1 := by
  classical
  have h : count P r c N ≤ N ^ 2 := by
    unfold count
    refine (Finset.card_filter_le _ _).trans (le_of_eq ?_)
    simp [square, sq]
  exact div_le_one_of_le₀ (by exact_mod_cast h) (by positivity)

theorem ratio_bdd_above (r c : ℤ) : IsBoundedUnder (· ≤ ·) atTop (ratio P r c) := isBoundedUnder_of ⟨1, ratio_le_one r c⟩

theorem ratio_bdd_below (r c : ℤ) : IsBoundedUnder (· ≥ ·) atTop (ratio P r c) := isBoundedUnder_of ⟨0, ratio_nonneg r c⟩

/-- The density is `d` exactly if the lower and the upper density are `d`, for every corner. -/
theorem hasDensity_iff (d : ℝ) : HasDensity P d ↔ ∀ r c, lowerDensity P r c = d ∧ upperDensity P r c = d :=
  ⟨fun h r c => ⟨(h r c).liminf_eq, (h r c).limsup_eq⟩,
    fun h r c => tendsto_of_liminf_eq_limsup (h r c).1 (h r c).2 (ratio_bdd_above r c) (ratio_bdd_below r c)⟩

/-- Corollary 4, uniformly in the position of the square. -/
theorem ratio_lower {m : ℕ} (hm : 2 ≤ m) (hP : IsPacking m P) (hmax : IsMaximal m P) (r c : ℤ) {N : ℕ} (hN : 0 < N) :
    2 / (m + 1) - (2 * m ^ 3 / (m + 1) : ℝ) / N ≤ ratio P r c N := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have h1 : 2 * (N : ℝ) ^ 2 - 2 * m ^ 3 * N ≤ (m + 1) * count P r c N := by exact_mod_cast lower_bound hm hP hmax r c N
  have h2 : 2 / (m + 1) - (2 * m ^ 3 / (m + 1) : ℝ) / N = (2 * (N : ℝ) ^ 2 - 2 * m ^ 3 * N) / ((m + 1) * (N : ℝ) ^ 2) := by
    field_simp
  unfold ratio
  rw [h2, div_le_div_iff₀ (by positivity) (by positivity)]
  nlinarith [mul_le_mul_of_nonneg_right h1 (show (0 : ℝ) ≤ (N : ℝ) ^ 2 by positivity)]

/-- **Corollary 4 of AMR-2026-037** (Goddard): every maximal packing by bars of `m ≥ 2` cells has lower density at least `2/(m+1)`. The
packing need not be periodic, and need not have a density. -/
theorem lowerDensity_ge {m : ℕ} (hm : 2 ≤ m) (hP : IsPacking m P) (hmax : IsMaximal m P) (r c : ℤ) :
    2 / (m + 1) ≤ lowerDensity P r c := by
  have lim : Tendsto (fun N : ℕ => 2 / (m + 1) - (2 * m ^ 3 / (m + 1) : ℝ) / N) atTop (nhds (2 / (m + 1) - 0)) :=
    tendsto_const_nhds.sub (tendsto_const_div_atTop_nhds_zero_nat _)
  rw [sub_zero] at lim
  rw [← lim.liminf_eq]
  refine liminf_le_liminf ?_ lim.isBoundedUnder_ge (ratio_bdd_above r c).isCoboundedUnder_ge
  filter_upwards [eventually_gt_atTop 0] with N hN
  exact ratio_lower hm hP hmax r c hN

end Bars037

#print axioms Bars037.lowerDensity_ge
#print axioms Bars037.hasDensity_iff
