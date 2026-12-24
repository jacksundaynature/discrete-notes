import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Tactic

/-! Two one-variable inequalities. -/
open Real Set

namespace RowDet

/-- `y - 1 - log y ≥ g (y-1)^2` on `(0,Y]` when equality holds at `Y ≥ 1` and `0 < g`, `2g ≤ 1`. -/
lemma quad_ge {g Y : ℝ} (hg : 0 < g) (hg2 : 2 * g ≤ 1)
    (hY : Y - 1 - log Y = g * (Y - 1) ^ 2) {y : ℝ} (hy : 0 < y) (hyY : y ≤ Y) :
    g * (y - 1) ^ 2 ≤ y - 1 - log y := by
  set F : ℝ → ℝ := fun y => y - 1 - log y - g * (y - 1) ^ 2 with hF
  have hd : ∀ x : ℝ, 0 < x → HasDerivAt F ((x - 1) * (1 / x - 2 * g)) x := by
    intro x hx
    have h1 := (((hasDerivAt_id x).sub_const 1).sub (hasDerivAt_log hx.ne')).sub
      ((((hasDerivAt_id x).sub_const 1).pow 2).const_mul g)
    refine h1.congr_deriv ?_
    have := hx.ne'
    simp
    field_simp
  have hc : ∀ s : Set ℝ, (∀ x ∈ s, 0 < x) → ContinuousOn F s := fun s hs x hx =>
    (hd x (hs x hx)).continuousAt.continuousWithinAt
  have hF1 : F 1 = 0 := by simp [hF]
  have hFY : F Y = 0 := by simp only [hF]; linarith
  suffices h : 0 ≤ F y by simp only [hF] at h; linarith
  rcases le_total y 1 with h1 | h1
  · have : AntitoneOn F (Icc y 1) := by
      apply antitoneOn_of_deriv_nonpos (convex_Icc _ _) (hc _ fun x hx => hy.trans_le hx.1)
      · intro x hx
        rw [interior_Icc] at hx
        exact (hd x (hy.trans hx.1)).differentiableAt.differentiableWithinAt
      · intro x hx
        rw [interior_Icc] at hx
        have hx0 := hy.trans hx.1
        rw [(hd x hx0).deriv]
        have : 1 ≤ 1 / x := by rw [le_div_iff₀ hx0]; linarith [hx.2]
        exact mul_nonpos_of_nonpos_of_nonneg (by linarith [hx.2]) (by linarith)
    rw [← hF1]
    exact this ⟨le_rfl, h1⟩ ⟨h1, le_rfl⟩ h1
  · set c := 1 / (2 * g) with hcdef
    have hc1 : 0 < c := by positivity
    rcases le_total y c with h2 | h2
    · have : MonotoneOn F (Icc 1 y) := by
        apply monotoneOn_of_deriv_nonneg (convex_Icc _ _)
          (hc _ fun x hx => one_pos.trans_le hx.1)
        · intro x hx
          rw [interior_Icc] at hx
          exact (hd x (one_pos.trans hx.1)).differentiableAt.differentiableWithinAt
        · intro x hx
          rw [interior_Icc] at hx
          have hx0 := one_pos.trans hx.1
          rw [(hd x hx0).deriv]
          have : 2 * g ≤ 1 / x := by
            rw [le_div_iff₀ hx0]
            have : x ≤ 1 / (2 * g) := (hx.2.le).trans h2
            rw [le_div_iff₀ (by positivity)] at this
            linarith
          exact mul_nonneg (by linarith [hx.1]) (by linarith)
      rw [← hF1]
      exact this ⟨le_rfl, h1⟩ ⟨h1, le_rfl⟩ h1
    · have : AntitoneOn F (Icc y Y) := by
        apply antitoneOn_of_deriv_nonpos (convex_Icc _ _) (hc _ fun x hx => hy.trans_le hx.1)
        · intro x hx
          rw [interior_Icc] at hx
          exact (hd x (hy.trans hx.1)).differentiableAt.differentiableWithinAt
        · intro x hx
          rw [interior_Icc] at hx
          have hx0 := hy.trans hx.1
          rw [(hd x hx0).deriv]
          have : 1 / x ≤ 2 * g := by
            rw [div_le_iff₀ hx0]
            have : 1 / (2 * g) ≤ x := h2.trans hx.1.le
            rw [div_le_iff₀ (by positivity)] at this
            linarith
          exact mul_nonpos_of_nonneg_of_nonpos (by linarith [hx.1]) (by linarith)
      rw [← hFY]
      exact this ⟨le_rfl, hyY⟩ ⟨hyY, le_rfl⟩ hyY

/-- `β (u-1) - log u ≤ (1-β)(1/u - 1)` on `(0,K]` when it holds at `K ≥ 1` and `0 < β`, `2β ≤ 1`. -/
lemma col_le {β K : ℝ} (hβ : 0 < β) (hβ2 : 2 * β ≤ 1)
    (hK : 0 ≤ log K - β * (K - 1) + (1 - β) * (1 / K - 1)) {u : ℝ} (hu : 0 < u) (huK : u ≤ K) :
    β * (u - 1) - log u ≤ (1 - β) * (1 / u - 1) := by
  set F : ℝ → ℝ := fun u => log u - β * (u - 1) + (1 - β) * (u⁻¹ - 1) with hF
  have hd : ∀ x : ℝ, 0 < x → HasDerivAt F ((x - 1) * ((1 - β) - β * x) / x ^ 2) x := by
    intro x hx
    have h1 := ((hasDerivAt_log hx.ne').sub (((hasDerivAt_id x).sub_const 1).const_mul β)).add
      (((hasDerivAt_inv hx.ne').sub_const 1).const_mul (1 - β))
    refine h1.congr_deriv ?_
    have := hx.ne'
    simp
    field_simp
    ring
  have hc : ∀ s : Set ℝ, (∀ x ∈ s, 0 < x) → ContinuousOn F s := fun s hs x hx =>
    (hd x (hs x hx)).continuousAt.continuousWithinAt
  have hF1 : F 1 = 0 := by simp [hF]
  have hFK : 0 ≤ F K := by simp only [hF]; rw [← one_div]; exact hK
  suffices h : 0 ≤ F u by simp only [hF] at h; rw [one_div]; linarith
  rcases le_total u 1 with h1 | h1
  · have : AntitoneOn F (Icc u 1) := by
      apply antitoneOn_of_deriv_nonpos (convex_Icc _ _) (hc _ fun x hx => hu.trans_le hx.1)
      · intro x hx
        rw [interior_Icc] at hx
        exact (hd x (hu.trans hx.1)).differentiableAt.differentiableWithinAt
      · intro x hx
        rw [interior_Icc] at hx
        have hx0 := hu.trans hx.1
        rw [(hd x hx0).deriv]
        apply div_nonpos_of_nonpos_of_nonneg _ (by positivity)
        exact mul_nonpos_of_nonpos_of_nonneg (by linarith [hx.2]) (by nlinarith [hx.2])
    rw [← hF1]
    exact this ⟨le_rfl, h1⟩ ⟨h1, le_rfl⟩ h1
  · set c := (1 - β) / β with hcdef
    rcases le_total u c with h2 | h2
    · have : MonotoneOn F (Icc 1 u) := by
        apply monotoneOn_of_deriv_nonneg (convex_Icc _ _)
          (hc _ fun x hx => one_pos.trans_le hx.1)
        · intro x hx
          rw [interior_Icc] at hx
          exact (hd x (one_pos.trans hx.1)).differentiableAt.differentiableWithinAt
        · intro x hx
          rw [interior_Icc] at hx
          have hx0 := one_pos.trans hx.1
          rw [(hd x hx0).deriv]
          have : x ≤ (1 - β) / β := (hx.2.le).trans h2
          rw [le_div_iff₀ hβ] at this
          exact div_nonneg (mul_nonneg (by linarith [hx.1]) (by linarith)) (by positivity)
      rw [← hF1]
      exact this ⟨le_rfl, h1⟩ ⟨h1, le_rfl⟩ h1
    · have : AntitoneOn F (Icc u K) := by
        apply antitoneOn_of_deriv_nonpos (convex_Icc _ _) (hc _ fun x hx => hu.trans_le hx.1)
        · intro x hx
          rw [interior_Icc] at hx
          exact (hd x (hu.trans hx.1)).differentiableAt.differentiableWithinAt
        · intro x hx
          rw [interior_Icc] at hx
          have hx0 := hu.trans hx.1
          rw [(hd x hx0).deriv]
          have : (1 - β) / β ≤ x := h2.trans hx.1.le
          rw [div_le_iff₀ hβ] at this
          apply div_nonpos_of_nonpos_of_nonneg _ (by positivity)
          exact mul_nonpos_of_nonneg_of_nonpos (by linarith [hx.1]) (by linarith)
      exact hFK.trans (this ⟨le_rfl, huK⟩ ⟨huK, le_rfl⟩ huK)

end RowDet
