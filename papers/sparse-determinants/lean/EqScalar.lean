import Param

/-! Equality cases of the two one-variable inequalities. -/
open Real Set

namespace RowDet

/-- Strict form of `quad_ge` away from the two contact points. -/
lemma quad_gt {g Y : ℝ} (hg : 0 < g) (hg2 : 2 * g ≤ 1)
    (hY : Y - 1 - log Y = g * (Y - 1) ^ 2) {y : ℝ} (hy : 0 < y) (hyY : y < Y) (hy1 : y ≠ 1) :
    g * (y - 1) ^ 2 < y - 1 - log y := by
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
  suffices h : 0 < F y by simp only [hF] at h; linarith
  rcases lt_or_gt_of_ne hy1 with h1 | h1
  · have : StrictAntiOn F (Icc y 1) := by
      apply strictAntiOn_of_deriv_neg (convex_Icc _ _) (hc _ fun x hx => hy.trans_le hx.1)
      intro x hx
      rw [interior_Icc] at hx
      have hx0 := hy.trans hx.1
      rw [(hd x hx0).deriv]
      have : 1 < 1 / x := by rw [lt_div_iff₀ hx0]; linarith [hx.2]
      exact mul_neg_of_neg_of_pos (by linarith [hx.2]) (by linarith)
    rw [← hF1]
    exact this ⟨le_rfl, h1.le⟩ ⟨h1.le, le_rfl⟩ h1
  · set c := 1 / (2 * g) with hcdef
    rcases le_total y c with h2 | h2
    · have : StrictMonoOn F (Icc 1 y) := by
        apply strictMonoOn_of_deriv_pos (convex_Icc _ _)
          (hc _ fun x hx => one_pos.trans_le hx.1)
        intro x hx
        rw [interior_Icc] at hx
        have hx0 := one_pos.trans hx.1
        rw [(hd x hx0).deriv]
        have : 2 * g < 1 / x := by
          rw [lt_div_iff₀ hx0]
          have : x < 1 / (2 * g) := hx.2.trans_le h2
          rw [lt_div_iff₀ (by positivity)] at this
          linarith
        exact mul_pos (by linarith [hx.1]) (by linarith)
      rw [← hF1]
      exact this ⟨le_rfl, h1.le⟩ ⟨h1.le, le_rfl⟩ h1
    · have : StrictAntiOn F (Icc y Y) := by
        apply strictAntiOn_of_deriv_neg (convex_Icc _ _) (hc _ fun x hx => hy.trans_le hx.1)
        intro x hx
        rw [interior_Icc] at hx
        have hx0 := hy.trans hx.1
        rw [(hd x hx0).deriv]
        have : 1 / x < 2 * g := by
          rw [div_lt_iff₀ hx0]
          have : 1 / (2 * g) < x := h2.trans_lt hx.1
          rw [div_lt_iff₀ (by positivity)] at this
          linarith
        exact mul_neg_of_pos_of_neg (by linarith [hx.1]) (by linarith)
      rw [← hFY]
      exact this ⟨le_rfl, hyY.le⟩ ⟨hyY.le, le_rfl⟩ hyY

/-- Equality in `log_le_quad` only at `e` and `(e+1)²`. -/
lemma log_eq_quad {e : ℝ} (he : 1 ≤ e) {x : ℝ} (hx : 0 < x) (hxT : x ≤ (e + 1) ^ 2)
    (heq : log x = log e + (x - e) / e - dd e / (e ^ 2 + e + 1) ^ 2 * (x - e) ^ 2) :
    x = e ∨ x = (e + 1) ^ 2 := by
  have h0 : 0 < e := by linarith
  by_contra hne
  push Not at hne
  obtain ⟨hne1, hne2⟩ := hne
  have hlt := lt_of_le_of_ne hxT hne2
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
  have hq := quad_gt (g := dd e * e ^ 2 / N ^ 2) (Y := Y) (by positivity) hg2
    (by rw [← hdd, hY1]; field_simp) (y := x / e) (by positivity)
    (by rw [hY]; gcongr) (by rw [Ne, div_eq_one_iff_eq h0.ne']; exact hne1)
  rw [log_div hx.ne' h0.ne'] at hq
  have e1 : dd e * e ^ 2 / N ^ 2 * (x / e - 1) ^ 2 = dd e / N ^ 2 * (x - e) ^ 2 := by
    field_simp
  have e2 : x / e - 1 = (x - e) / e := by field_simp
  rw [e1, e2] at hq
  linarith

/-- `col_le` with room to spare is strict away from `u = 1`: raise `β` a little. -/
lemma col_eq {β K : ℝ} (hβ : 0 < β) (hβ2 : 2 * β < 1) (hK1 : 1 < K)
    (hK : 0 < log K - β * (K - 1) + (1 - β) * (1 / K - 1)) {u : ℝ} (hu : 0 < u) (huK : u ≤ K)
    (heq : β * (u - 1) - log u = (1 - β) * (1 / u - 1)) : u = 1 := by
  set G := log K - β * (K - 1) + (1 - β) * (1 / K - 1) with hG
  have hK0 : 0 < K := by linarith
  have hK2 : 0 < (K - 1) ^ 2 / K := div_pos (pow_pos (by linarith) 2) hK0
  set δ := min ((1 - 2 * β) / 2) (G / ((K - 1) ^ 2 / K)) with hδ
  have hδ0 : 0 < δ := lt_min (by linarith) (div_pos hK hK2)
  have hδ1 : δ ≤ (1 - 2 * β) / 2 := min_le_left _ _
  have hδ2 : δ * ((K - 1) ^ 2 / K) ≤ G := (le_div_iff₀ hK2).mp (min_le_right _ _)
  have h1 := col_le (β := β + δ) (K := K) (by linarith) (by linarith) (by
    have : log K - (β + δ) * (K - 1) + (1 - (β + δ)) * (1 / K - 1)
        = G - δ * ((K - 1) ^ 2 / K) := by rw [hG]; field_simp; ring
    rw [this]; linarith) hu huK
  have h2 : (β + δ) * (u - 1) - (1 - (β + δ)) * (1 / u - 1)
      = β * (u - 1) - (1 - β) * (1 / u - 1) + δ * ((u - 1) ^ 2 / u) := by field_simp; ring
  have h3 : δ * ((u - 1) ^ 2 / u) ≤ 0 := by linarith
  have h4 : (u - 1) ^ 2 / u ≤ 0 := by
    by_contra h; push Not at h; exact absurd (mul_pos hδ0 h) (not_lt.mpr h3)
  rw [div_le_iff₀ hu, zero_mul] at h4
  have h5 : (u - 1) ^ 2 = 0 := le_antisymm h4 (sq_nonneg _)
  linarith [pow_eq_zero_iff (two_ne_zero) |>.mp h5]

/-- Equality in `col_ineq` only at `u = 1`. -/
lemma col_ineq_eq {e : ℝ} (he : e = 1 ∨ 2 ≤ e) {u : ℝ} (hu : 0 < u) (huK : u ≤ e + 1)
    (heq : dd e / (e ^ 2 + e + 1) ^ 2 * (e + 1) * (u - 1) - log u =
      (1 - dd e / (e ^ 2 + e + 1) ^ 2 * (e + 1)) * (1 / u - 1)) : u = 1 := by
  have he1 : 1 ≤ e := by rcases he with h | h <;> linarith
  have h0 : 0 < e := by linarith
  have hd := dd_pos he1
  set N := e ^ 2 + e + 1 with hN
  have hN0 : 0 < N := by positivity
  refine col_eq (by positivity) ?_ (by linarith) ?_ hu huK heq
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
      rw [h2, ← mul_div_assoc, div_lt_one (by positivity)]
      have h3 : 2 * (e + 1) < e * N := by rw [hN]; nlinarith
      have h4 : dd e * (2 * (e + 1)) < dd e * (e * N) := mul_lt_mul_of_pos_left h3 hd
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
      have hk : 1 < log (e + 1) := by
        rw [lt_log_iff_exp_lt (by linarith)]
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
