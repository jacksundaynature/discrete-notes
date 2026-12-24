import Scalar

/-! The constants: `e = k - 1`, `N = e² + e + 1`, `L = log (k²/e)`. -/
open Real

namespace RowDet

/-- `N/e - L`. -/
noncomputable def dd (e : ℝ) : ℝ := (e ^ 2 + e + 1) / e - log ((e + 1) ^ 2 / e)

lemma dd_pos {e : ℝ} (he : 1 ≤ e) : 0 < dd e := by
  have h0 : 0 < e := by linarith
  have h1 : (e + 1) ^ 2 / e ≠ 1 := by
    rw [Ne, div_eq_one_iff_eq h0.ne']; nlinarith
  have h2 := log_lt_sub_one_of_pos (show 0 < (e + 1) ^ 2 / e by positivity) h1
  have h3 : (e ^ 2 + e + 1) / e = (e + 1) ^ 2 / e - 1 := by field_simp; ring
  unfold dd; rw [h3]; linarith

lemma dd_le {e : ℝ} (he : 1 ≤ e) : dd e ≤ (e ^ 2 + e + 1) / e := by
  have h0 : 0 < e := by linarith
  have : 0 ≤ log ((e + 1) ^ 2 / e) := by
    apply log_nonneg; rw [le_div_iff₀ h0]; nlinarith
  unfold dd; linarith

/-- The quadratic majorant of `log` on `(0, k²]`. -/
lemma log_le_quad {e : ℝ} (he : 1 ≤ e) {x : ℝ} (hx : 0 < x) (hxT : x ≤ (e + 1) ^ 2) :
    log x ≤ log e + (x - e) / e - dd e / (e ^ 2 + e + 1) ^ 2 * (x - e) ^ 2 := by
  have h0 : 0 < e := by linarith
  set N := e ^ 2 + e + 1 with hN
  have hN0 : 0 < N := by positivity
  set Y := (e + 1) ^ 2 / e with hY
  have hY1 : Y - 1 = N / e := by rw [hY, hN]; field_simp; ring
  have hY4 : 4 ≤ Y := by rw [hY, le_div_iff₀ h0]; nlinarith [sq_nonneg (e - 1)]
  have hdd : dd e = Y - 1 - log Y := by rw [hY1]; rfl
  have hd := dd_pos he
  have hg2 : 2 * (dd e * e ^ 2 / N ^ 2) ≤ 1 := by
    have h1 := one_sub_inv_le_log_of_pos (show 0 < Y by linarith)
    have h2 : Y * Y⁻¹ = 1 := mul_inv_cancel₀ (by linarith)
    have h3 : 0 < Y⁻¹ := by positivity
    have h4 : 2 * dd e ≤ (Y - 1) ^ 2 := by rw [hdd]; nlinarith
    rw [hY1, div_pow, le_div_iff₀ (by positivity)] at h4
    rw [← mul_div_assoc, div_le_one (by positivity)]
    linarith
  have hq := quad_ge (g := dd e * e ^ 2 / N ^ 2) (Y := Y) (by positivity) hg2
    (by rw [← hdd, hY1]; field_simp) (y := x / e) (by positivity)
    (by rw [hY]; gcongr)
  rw [log_div hx.ne' h0.ne'] at hq
  have e1 : dd e * e ^ 2 / N ^ 2 * (x / e - 1) ^ 2 = dd e / N ^ 2 * (x - e) ^ 2 := by
    field_simp
  have e2 : x / e - 1 = (x - e) / e := by field_simp
  rw [e1, e2] at hq
  linarith

/-- The column inequality. -/
lemma col_ineq {e : ℝ} (he : e = 1 ∨ 2 ≤ e) {u : ℝ} (hu : 0 < u) (huK : u ≤ e + 1) :
    dd e / (e ^ 2 + e + 1) ^ 2 * (e + 1) * (u - 1) - log u ≤
      (1 - dd e / (e ^ 2 + e + 1) ^ 2 * (e + 1)) * (1 / u - 1) := by
  have he1 : 1 ≤ e := by rcases he with h | h <;> linarith
  have h0 : 0 < e := by linarith
  have hd := dd_pos he1
  set N := e ^ 2 + e + 1 with hN
  have hN0 : 0 < N := by positivity
  apply col_le (by positivity) _ _ hu huK
  · rcases he with h | h
    · subst h
      have hl : dd 1 = 3 - 2 * log 2 := by
        unfold dd
        rw [show ((1 : ℝ) + 1) ^ 2 / 1 = 2 ^ 2 by norm_num, log_pow]; norm_num
      rw [hl, hN]
      have := log_two_gt_d9
      norm_num at this ⊢
      linarith
    · have h1 := dd_le he1
      rw [← hN, le_div_iff₀ h0] at h1
      have h2 : dd e / N ^ 2 * (e + 1) = dd e * (e + 1) / N ^ 2 := by ring
      rw [h2, ← mul_div_assoc, div_le_one (by positivity)]
      have h3 : 2 * (e + 1) ≤ e * N := by rw [hN]; nlinarith
      have h4 : dd e * (2 * (e + 1)) ≤ dd e * (e * N) := mul_le_mul_of_nonneg_left h3 hd.le
      nlinarith
  · rcases he with h | h
    · subst h
      have hl : dd 1 = 3 - 2 * log 2 := by
        unfold dd
        rw [show ((1 : ℝ) + 1) ^ 2 / 1 = 2 ^ 2 by norm_num, log_pow]; norm_num
      rw [hl, hN]
      have := log_two_gt_d9
      norm_num at this ⊢
      linarith
    · have h1 := dd_le he1
      rw [← hN, le_div_iff₀ h0] at h1
      have hk : 1 ≤ log (e + 1) := by
        rw [le_log_iff_exp_le (by linarith)]
        linarith [exp_one_lt_d9]
      have h5 : log (e + 1) - dd e / N ^ 2 * (e + 1) * (e + 1 - 1)
          + (1 - dd e / N ^ 2 * (e + 1)) * (1 / (e + 1) - 1)
          = log (e + 1) - e / (e + 1) - dd e * e ^ 2 / N ^ 2 := by
        field_simp
        ring
      rw [h5]
      have h6 : dd e * e ^ 2 / N ^ 2 ≤ 1 / (e + 1) := by
        rw [div_le_div_iff₀ (by positivity) (by positivity)]
        have h7 : dd e * e * (e * (e + 1)) ≤ N * (e * (e + 1)) :=
          mul_le_mul_of_nonneg_right h1 (by positivity)
        have h8 : N * (e * (e + 1)) ≤ N * N :=
          mul_le_mul_of_nonneg_left (by rw [hN]; nlinarith) hN0.le
        nlinarith
      have h9 : e / (e + 1) + 1 / (e + 1) = 1 := by field_simp
      linarith

end RowDet
