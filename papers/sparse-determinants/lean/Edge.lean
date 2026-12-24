import Param

/-! One- and two-variable inequalities for the bound in terms of the number of ones.
`e = k - 1`, `N = e² + e + 1`; `ga e = γ`, `s2 e = 2 s`. -/
open Real Set

namespace RowDet

noncomputable def ga (e : ℝ) : ℝ := dd e / (e ^ 2 + e + 1) ^ 2
noncomputable def s2 (e : ℝ) : ℝ := e / (e + 1) ^ 2 + 2 * e * ga e

lemma ga_pos {e : ℝ} (he : 1 ≤ e) : 0 < ga e := by
  have := dd_pos he
  unfold ga; positivity

/-- `γ e N ≤ 1`. -/
lemma ga_le {e : ℝ} (he : 1 ≤ e) : ga e * (e * (e ^ 2 + e + 1)) ≤ 1 := by
  have h0 : 0 < e := by linarith
  have h1 := dd_le he
  rw [le_div_iff₀ h0] at h1
  unfold ga
  rw [div_mul_eq_mul_div, div_le_one (by positivity)]
  nlinarith [show 0 < e ^ 2 + e + 1 by positivity]

/-- `1 ≤ 2 γ e N` for `e ≥ 7`. -/
lemma le_ga {e : ℝ} (he : 7 ≤ e) : 1 ≤ 2 * (ga e * (e * (e ^ 2 + e + 1))) := by
  have h0 : 0 < e := by linarith
  set N := e ^ 2 + e + 1 with hN
  have hN0 : 0 < N := by positivity
  have hl : log ((e + 1) ^ 2 / e) ≤ N / (2 * e) := by
    have h3 : (e + 1) ^ 2 / e = 4 * ((e + 1) ^ 2 / (4 * e)) := by field_simp
    have h4 := log_le_sub_one_of_pos (show 0 < (e + 1) ^ 2 / (4 * e) by positivity)
    have h5 : log 4 ≤ 1.3863 := by
      rw [show (4 : ℝ) = 2 ^ 2 by norm_num, log_pow]
      have := log_two_lt_d9; push_cast; linarith
    rw [h3, log_mul (by norm_num) (by positivity)]
    have h6 : N / (2 * e) - (e + 1) ^ 2 / (4 * e) = (e ^ 2 + 1) / (4 * e) := by
      rw [hN]; field_simp; ring
    have h7 : 1 ≤ (e ^ 2 + 1) / (4 * e) := by rw [le_div_iff₀ (by positivity)]; nlinarith
    linarith
  have hd : N / (2 * e) ≤ dd e := by
    have : N / e = N / (2 * e) + N / (2 * e) := by field_simp; ring
    unfold dd; rw [← hN]; linarith
  rw [div_le_iff₀ (by positivity)] at hd
  have : 2 * (ga e * (e * N)) = dd e * (2 * e) / N := by
    unfold ga; rw [← hN]; field_simp
  rw [this, le_div_iff₀ hN0]; linarith

/-- lower bound for the logarithm -/
lemma two_mul_le_log {x : ℝ} (hx : 1 ≤ x) : 2 * (x - 1) / (x + 1) ≤ log x := by
  have h0 : 0 < x := by linarith
  set F : ℝ → ℝ := fun y => log y + 4 / (y + 1) with hF
  have hd : ∀ y : ℝ, 1 ≤ y → HasDerivAt F ((y - 1) ^ 2 / (y * (y + 1) ^ 2)) y := by
    intro y hy
    have hy0 : y ≠ 0 := by linarith
    have hy1 : y + 1 ≠ 0 := by linarith
    have h1 := (hasDerivAt_log hy0).add
      (((hasDerivAt_id y).add_const 1).fun_inv hy1 |>.const_mul 4)
    have h2 : F = fun y => log y + 4 * (id y + 1)⁻¹ := by
      funext y; simp [hF, div_eq_mul_inv]
    rw [h2]
    refine h1.congr_deriv ?_
    simp only [id]
    field_simp
    ring
  have hm : MonotoneOn F (Icc 1 x) := by
    apply monotoneOn_of_deriv_nonneg (convex_Icc _ _)
      (fun y hy => (hd y hy.1).continuousAt.continuousWithinAt)
    · intro y hy
      rw [interior_Icc] at hy
      exact (hd y hy.1.le).differentiableAt.differentiableWithinAt
    · intro y hy
      rw [interior_Icc] at hy
      rw [(hd y hy.1.le).deriv]
      have : 0 < y := by linarith [hy.1]
      positivity
  have h := hm ⟨le_rfl, hx⟩ ⟨hx, le_rfl⟩ hx
  simp only [hF, log_one] at h
  have h3 : 2 * (x - 1) / (x + 1) = 2 - 4 / (x + 1) := by field_simp; ring
  rw [h3]; norm_num at h; linarith

/-- `ψ ≤ 0`. -/
lemma psi_nonpos {e : ℝ} (he : 1 ≤ e) {r : ℝ} (hr : e + 1 ≤ r) :
    ((e + 1) ^ 2 / r - (e + 1)) / e + 2 * log (r / (e + 1)) - e * (r - (e + 1)) / (e + 1) ^ 2 ≤ 0 := by
  have h0 : 0 < e := by linarith
  set k := e + 1 with hk
  have hk0 : 0 < k := by linarith
  set F : ℝ → ℝ := fun r => (k ^ 2 * r⁻¹ - k) / e + 2 * (log r - log k) - e * (r - k) / k ^ 2 with hF
  have hd : ∀ y : ℝ, 0 < y → HasDerivAt F (-(1 / e) * (k / y - e / k) ^ 2) y := by
    intro y hy
    have h1 := ((((hasDerivAt_inv hy.ne').const_mul (k ^ 2)).sub_const k).div_const e).add
      (((hasDerivAt_log hy.ne').sub_const (log k)).const_mul 2)
    have h2 := h1.sub ((((hasDerivAt_id y).sub_const k).const_mul e).div_const (k ^ 2))
    refine h2.congr_deriv ?_
    have := hy.ne'
    field_simp
    ring
  have hm : AntitoneOn F (Icc k r) := by
    apply antitoneOn_of_deriv_nonpos (convex_Icc _ _)
      (fun y hy => (hd y (hk0.trans_le hy.1)).continuousAt.continuousWithinAt)
    · intro y hy
      rw [interior_Icc] at hy
      exact (hd y (hk0.trans hy.1)).differentiableAt.differentiableWithinAt
    · intro y hy
      rw [interior_Icc] at hy
      rw [(hd y (hk0.trans hy.1)).deriv]
      have : 0 ≤ 1 / e * (k / y - e / k) ^ 2 := by positivity
      linarith
  have h := hm ⟨le_rfl, hr⟩ ⟨hr, le_rfl⟩ hr
  have hFk : F k = 0 := by simp only [hF]; field_simp; simp
  rw [hFk] at h
  rw [log_div (by linarith) hk0.ne', div_eq_mul_inv (k ^ 2) r]
  exact h

/-- The diagonal quantity `Φ(r)` with `z = w_r²`. -/
noncomputable def Phi (e r z : ℝ) : ℝ :=
  (r * z - (e + 1)) / e - log z
    + ga e * ((e + 1) + 2 * e * (r * z) - (2 * r - 1) * r * z ^ 2) - s2 e * (r - (e + 1))

lemma Phi_high {e : ℝ} (he : 1 ≤ e) {r : ℝ} (hr : r = e + 1 ∨ e + 2 ≤ r) :
    Phi e r (((e + 1) / r) ^ 2) ≤ 0 := by
  have h0 : 0 < e := by linarith
  have hr1 : e + 1 ≤ r := by rcases hr with h | h <;> linarith
  have hr0 : 0 < r := by linarith
  have hg := ga_pos he
  have hpsi := psi_nonpos he hr1
  have hJ : (e + 1) + 2 * e * (r * ((e + 1) / r) ^ 2) - (2 * r - 1) * r * (((e + 1) / r) ^ 2) ^ 2
      - 2 * e * (r - (e + 1)) ≤ 0 := by
    rcases hr with h | h
    · subst h; field_simp; ring_nf; simp
    · have : (e + 1) + 2 * e * (r * ((e + 1) / r) ^ 2)
          - (2 * r - 1) * r * (((e + 1) / r) ^ 2) ^ 2 - 2 * e * (r - (e + 1))
          = (e + 1) * (r - (e + 1)) * ((r ^ 2 + (e + 1) * r - (e + 1) ^ 2) * (e + 1)
            - 2 * e * (r - (e + 1)) * (r + (e + 1)) * r) / ((e + 1) * r ^ 3) := by
        field_simp
        ring
      rw [this]
      apply div_nonpos_of_nonpos_of_nonneg _ (by positivity)
      apply mul_nonpos_of_nonneg_of_nonpos
      · exact mul_nonneg (by linarith) (by linarith)
      · have h1 : (e + 1) * ((r + (e + 1)) * r) ≤ 2 * e * (r - (e + 1)) * ((r + (e + 1)) * r) := by
          apply mul_le_mul_of_nonneg_right _ (by positivity)
          nlinarith
        nlinarith [show 0 < (e + 1) ^ 3 by positivity]
  have hl : log (((e + 1) / r) ^ 2) = - (2 * log (r / (e + 1))) := by
    rw [log_pow, ← inv_div, log_inv]; push_cast; ring
  have hrz : r * ((e + 1) / r) ^ 2 = (e + 1) ^ 2 / r := by field_simp
  have h2 := mul_nonpos_of_nonneg_of_nonpos hg.le hJ
  unfold Phi s2
  rw [hl]
  rw [← hrz] at hpsi
  have : (e / (e + 1) ^ 2 + 2 * e * ga e) * (r - (e + 1))
      = e * (r - (e + 1)) / (e + 1) ^ 2 + ga e * (2 * e * (r - (e + 1))) := by ring
  rw [this]
  linarith

/-- slack at `r = R = e - 1` -/
lemma sigma_ge {e : ℝ} (he : 7 ≤ e) :
    (e + 2) ^ 2 / (e * (e ^ 2 + e + 1)) ≤
      (e - 1) * (1 - e * (e - 1) / (e + 1) ^ 2 - 2 * (e - 1) / (e ^ 2 + e + 1)) := by
  have h0 : 0 < e := by linarith
  set N := e ^ 2 + e + 1 with hN
  have hN0 : 0 < N := by positivity
  set R := e - 1 with hR
  rw [← sub_nonneg]
  obtain ⟨t, ht⟩ : ∃ t, e = 7 + t := ⟨e - 7, by ring⟩
  have ht0 : 0 ≤ t := by linarith
  have : R * (1 - e * R / (e + 1) ^ 2 - 2 * R / N) - (e + 2) ^ 2 / (e * N)
      = (R * (e * (e + 1) ^ 2 * N - e ^ 2 * R * N - 2 * R * e * (e + 1) ^ 2)
        - (e + 2) ^ 2 * (e + 1) ^ 2) / (e * (e + 1) ^ 2 * N) := by
    field_simp
  rw [this]
  apply div_nonneg _ (by positivity)
  rw [hN, hR, ht]; ring_nf; positivity

set_option maxHeartbeats 1000000 in
/-- the increment from `r` to `R = e - 1` is dominated by `log (R/r)` -/
lemma slope_le {e : ℝ} (he : 7 ≤ e) {r : ℝ} (hr1 : 1 ≤ r) (h : r ≤ e - 1) :
    e * (e - 1 - r) / (e + 1) ^ 2
      + 1 / (e * (e ^ 2 + e + 1)) * ((e + 2) ^ 2 / r - (e + 2) ^ 2 / (e - 1) + 2 * e * (e - 1 - r))
      ≤ 2 * (e - 1 - r) / (e - 1 + r) := by
  have h0 : 0 < e := by linarith
  have hr0 : 0 < r := by linarith
  set N := e ^ 2 + e + 1 with hN
  have hN0 : 0 < N := by positivity
  set R := e - 1 with hR
  have hR0 : 0 < R := by linarith
  have hRr : 0 ≤ R - r := by linarith
  have e1 : e * (R - r) / (e + 1) ^ 2
      + 1 / (e * N) * ((e + 2) ^ 2 / r - (e + 2) ^ 2 / R + 2 * e * (R - r))
      = (R - r) / R * (e * R / (e + 1) ^ 2 + 2 * R / N + (e + 2) ^ 2 / (e * N) / r) := by
    field_simp
    ring
  have e2 : 2 * (R - r) / (R + r) = (R - r) / R * (1 + (R - r) / (R + r)) := by
    field_simp; ring
  rw [e1, e2]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  have e3 : (R - r) / (2 * R) ≤ (R - r) / (R + r) := by
    apply div_le_div_of_nonneg_left hRr (by positivity) (by linarith)
  -- slack at `r = R`
  set K := (e + 2) ^ 2 / (e * N) with hK
  set σ := 1 - e * R / (e + 1) ^ 2 - 2 * R / N with hσ
  have hσK : K ≤ R * σ := sigma_ge he
  have hσ0 : 0 ≤ σ := by
    have : 0 < K := by positivity
    by_contra hneg
    push Not at hneg
    nlinarith
  have hK1 : K ≤ σ + (R - 1) / (2 * R) := by
    have a1 : K ≤ 1 / 3 := by
      rw [hK, div_le_iff₀ (by positivity), hN]
      nlinarith [mul_nonneg h0.le (show 0 ≤ e ^ 2 - 49 by nlinarith),
        mul_nonneg h0.le (show 0 ≤ e - 7 by linarith)]
    have a2 : 1 / 3 ≤ (R - 1) / (2 * R) := by
      rw [div_le_div_iff₀ (by norm_num) (by positivity)]; linarith
    linarith
  have hquad : K ≤ (σ + (R - r) / (2 * R)) * r := by
    have hR1 : 0 < R - 1 := by linarith
    have e4 : ((σ + (R - r) / (2 * R)) * r - K) * (R - 1)
        = (R - r) * (σ + (R - 1) / (2 * R) - K) + (r - 1) * (R * σ - K)
          + (r - 1) * (R - r) * (R - 1) / (2 * R) := by
      field_simp; ring
    have e5 : 0 ≤ ((σ + (R - r) / (2 * R)) * r - K) * (R - 1) := by
      rw [e4]
      have b1 := mul_nonneg hRr (sub_nonneg.mpr hK1)
      have b2 := mul_nonneg (sub_nonneg.mpr hr1) (sub_nonneg.mpr hσK)
      have b3 : 0 ≤ (r - 1) * (R - r) * (R - 1) / (2 * R) :=
        div_nonneg (mul_nonneg (mul_nonneg (by linarith) hRr) hR1.le) (by positivity)
      linarith
    have := nonneg_of_mul_nonneg_left e5 hR1
    linarith
  have h7 : K / r ≤ σ + (R - r) / (2 * R) := by rw [div_le_iff₀ hr0]; exact hquad
  linarith

lemma Phi_low {e : ℝ} (he : 7 ≤ e) {r : ℝ} (hr1 : 1 ≤ r) (hr : r = e ∨ r ≤ e - 1) :
    Phi e r ((e + 2) / r) ≤ 0 := by
  have h0 : 0 < e := by linarith
  have hr0 : 0 < r := by linarith
  have hg := ga_pos (show 1 ≤ e by linarith)
  have hgu := ga_le (show 1 ≤ e by linarith)
  have hgl := le_ga he
  set N := e ^ 2 + e + 1 with hN
  have hN0 : 0 < N := by positivity
  have hrz : r * ((e + 2) / r) = e + 2 := by field_simp
  have hP : Phi e r ((e + 2) / r) = 1 / e - log ((e + 2) / r) + e * (e + 1 - r) / (e + 1) ^ 2
      + ga e * (-3 * (e + 1) - 4 + (e + 2) ^ 2 / r + 2 * e * (e + 1 - r)) := by
    unfold Phi s2
    rw [hrz]
    field_simp
    ring
  rw [hP]
  rcases hr with h | h
  · subst h
    have h1 := two_mul_le_log (show 1 ≤ (r + 2) / r by rw [le_div_iff₀ hr0]; linarith)
    have h2 : 2 * ((r + 2) / r - 1) / ((r + 2) / r + 1) = 2 / (r + 1) := by field_simp; ring
    rw [h2] at h1
    have h3 : -3 * (r + 1) - 4 + (r + 2) ^ 2 / r + 2 * r * (r + 1 - r) = -(3 - 4 / r) := by
      field_simp; ring
    have h4 : 1 / r + r * (r + 1 - r) / (r + 1) ^ 2 - 2 / (r + 1) = 1 / (r * (r + 1) ^ 2) := by
      field_simp; ring
    have h5 : 1 / (r * (r + 1) ^ 2) ≤ ga r * (3 - 4 / r) := by
      have h6 : 1 / (2 * (r * N)) ≤ ga r := by
        rw [div_le_iff₀ (by positivity)]; linarith
      have h7 : 0 ≤ 3 - 4 / r := by
        rw [sub_nonneg, div_le_iff₀ hr0]; linarith
      refine le_trans ?_ (mul_le_mul_of_nonneg_right h6 h7)
      have h8 : 1 / (2 * (r * N)) * (3 - 4 / r) = (3 * r - 4) / (2 * (r * N) * r) := by field_simp
      rw [h8, div_le_div_iff₀ (by positivity) (by positivity), hN]
      have : 0 ≤ r * (r ^ 3 - 4 * r - 1 - 3 * r - 3) := by
        apply mul_nonneg hr0.le; nlinarith [mul_nonneg hr0.le (show 0 ≤ r ^ 2 - 49 by nlinarith)]
      nlinarith
    rw [h3]
    linarith
  · set R := e - 1 with hR
    have hR0 : 0 < R := by linarith
    have hJ0 : 0 ≤ -3 * (e + 1) - 4 + (e + 2) ^ 2 / r + 2 * e * (e + 1 - r) := by
      have h1 : e + 5 ≤ (e + 2) ^ 2 / r := by
        rw [le_div_iff₀ hr0]; nlinarith
      nlinarith
    have hga : ga e ≤ 1 / (e * N) := by rw [le_div_iff₀ (by positivity)]; exact hgu
    have h2 := mul_le_mul_of_nonneg_right hga hJ0
    -- split the logarithm
    have hl : log ((e + 2) / r) = log ((e + 2) / R) + log (R / r) := by
      rw [← log_mul (by positivity) (by positivity)]; congr 1; field_simp
    have h3 := two_mul_le_log (show 1 ≤ (e + 2) / R by rw [le_div_iff₀ hR0]; linarith)
    have h4 := two_mul_le_log (show 1 ≤ R / r by rw [le_div_iff₀ hr0]; linarith)
    have h5 : 2 * ((e + 2) / R - 1) / ((e + 2) / R + 1) = 6 / (2 * e + 1) := by
      have a1 : (e + 2) / R - 1 = 3 / R := by rw [hR] at hR0 ⊢; field_simp; ring
      have a2 : (e + 2) / R + 1 = (2 * e + 1) / R := by rw [hR] at hR0 ⊢; field_simp; ring
      rw [a1, a2]; field_simp; norm_num
    have h6 : 2 * (R / r - 1) / (R / r + 1) = 2 * (R - r) / (R + r) := by field_simp
    rw [h5] at h3; rw [h6] at h4
    rw [hl]
    -- value at `R`
    have hval : 1 / e + 2 * e / (e + 1) ^ 2
        + 1 / (e * N) * (-3 * (e + 1) - 4 + (e + 2) ^ 2 / R + 4 * e) ≤ 6 / (2 * e + 1) := by
      rw [← sub_nonneg]
      obtain ⟨t, ht⟩ : ∃ t, e = 7 + t := ⟨e - 7, by ring⟩
      have ht0 : 0 ≤ t := by linarith
      have : 6 / (2 * e + 1) - (1 / e + 2 * e / (e + 1) ^ 2
        + 1 / (e * N) * (-3 * (e + 1) - 4 + (e + 2) ^ 2 / R + 4 * e))
        = (6 * (e * (e + 1) ^ 2 * N * R) - (2 * e + 1) * ((e + 1) ^ 2 * N * R + 2 * e ^ 2 * N * R
            + (e + 1) ^ 2 * ((e - 7) * R + (e + 2) ^ 2)))
          / ((2 * e + 1) * e * (e + 1) ^ 2 * N * R) := by
        field_simp
        ring
      rw [this]
      apply div_nonneg _ (by positivity)
      rw [hN, hR, ht]
      ring_nf
      positivity
    -- slope
    have hslope : e * (R - r) / (e + 1) ^ 2
        + 1 / (e * N) * ((e + 2) ^ 2 / r - (e + 2) ^ 2 / R + 2 * e * (R - r))
        ≤ 2 * (R - r) / (R + r) := slope_le he hr1 h
    have e6 : e * (e + 1 - r) / (e + 1) ^ 2 = 2 * e / (e + 1) ^ 2 + e * (R - r) / (e + 1) ^ 2 := by
      rw [hR]; ring
    have e7 : 1 / (e * N) * (-3 * (e + 1) - 4 + (e + 2) ^ 2 / r + 2 * e * (e + 1 - r))
        = 1 / (e * N) * (-3 * (e + 1) - 4 + (e + 2) ^ 2 / R + 4 * e)
          + 1 / (e * N) * ((e + 2) ^ 2 / r - (e + 2) ^ 2 / R + 2 * e * (R - r)) := by
      rw [hR]; ring
    rw [e6]
    rw [e7] at h2
    linarith

end RowDet
