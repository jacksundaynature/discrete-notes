import Weight

/-! Strict forms of the edge inequality (the proofs follow `Edge.lean` and `Weight.lean`). -/
open Real Set

namespace RowDet

lemma Phi_high_lt {e : ℝ} (he : 1 ≤ e) {r : ℝ} (h : e + 2 ≤ r) :
    Phi e r (((e + 1) / r) ^ 2) < 0 := by
  have h0 : 0 < e := by linarith
  have hr1 : e + 1 ≤ r := by linarith
  have hr0 : 0 < r := by linarith
  have hg := ga_pos he
  have hpsi := psi_nonpos he hr1
  have hJ : (e + 1) + 2 * e * (r * ((e + 1) / r) ^ 2) - (2 * r - 1) * r * (((e + 1) / r) ^ 2) ^ 2
      - 2 * e * (r - (e + 1)) < 0 := by
    · have : (e + 1) + 2 * e * (r * ((e + 1) / r) ^ 2)
          - (2 * r - 1) * r * (((e + 1) / r) ^ 2) ^ 2 - 2 * e * (r - (e + 1))
          = (e + 1) * (r - (e + 1)) * ((r ^ 2 + (e + 1) * r - (e + 1) ^ 2) * (e + 1)
            - 2 * e * (r - (e + 1)) * (r + (e + 1)) * r) / ((e + 1) * r ^ 3) := by
        field_simp
        ring
      rw [this]
      apply div_neg_of_neg_of_pos _ (by positivity)
      apply mul_neg_of_pos_of_neg
      · exact mul_pos (by linarith) (by linarith)
      · have h1 : (e + 1) * ((r + (e + 1)) * r) ≤ 2 * e * (r - (e + 1)) * ((r + (e + 1)) * r) := by
          apply mul_le_mul_of_nonneg_right _ (by positivity)
          nlinarith
        nlinarith [show 0 < (e + 1) ^ 3 by positivity]
  have hl : log (((e + 1) / r) ^ 2) = - (2 * log (r / (e + 1))) := by
    rw [log_pow, ← inv_div, log_inv]; push_cast; ring
  have hrz : r * ((e + 1) / r) ^ 2 = (e + 1) ^ 2 / r := by field_simp
  have h2 := mul_neg_of_pos_of_neg hg hJ
  unfold Phi s2
  rw [hl]
  rw [← hrz] at hpsi
  have : (e / (e + 1) ^ 2 + 2 * e * ga e) * (r - (e + 1))
      = e * (r - (e + 1)) / (e + 1) ^ 2 + ga e * (2 * e * (r - (e + 1))) := by ring
  rw [this]
  linarith

lemma Phi_low_lt {e : ℝ} (he : 7 ≤ e) {r : ℝ} (hr1 : 1 ≤ r) (hr : r = e ∨ r ≤ e - 1) :
    Phi e r ((e + 2) / r) < 0 := by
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
    have h5 : 1 / (r * (r + 1) ^ 2) < ga r * (3 - 4 / r) := by
      have h6 : 1 / (2 * (r * N)) ≤ ga r := by
        rw [div_le_iff₀ (by positivity)]; linarith
      have h7 : 0 ≤ 3 - 4 / r := by
        rw [sub_nonneg, div_le_iff₀ hr0]; linarith
      refine lt_of_lt_of_le ?_ (mul_le_mul_of_nonneg_right h6 h7)
      have h8 : 1 / (2 * (r * N)) * (3 - 4 / r) = (3 * r - 4) / (2 * (r * N) * r) := by field_simp
      rw [h8, div_lt_div_iff₀ (by positivity) (by positivity), hN]
      have : 0 < r * (r ^ 3 - 4 * r - 1 - 3 * r - 3) := by
        apply mul_pos hr0; nlinarith [mul_nonneg hr0.le (show 0 ≤ r ^ 2 - 49 by nlinarith)]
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
        + 1 / (e * N) * (-3 * (e + 1) - 4 + (e + 2) ^ 2 / R + 4 * e) < 6 / (2 * e + 1) := by
      rw [← sub_pos]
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
      apply div_pos _ (by positivity)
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

lemma Phi_neg {e r : ℝ} (he : 7 ≤ e) (h : Deg e r) (hne : r ≠ e + 1) :
    Phi e r (wt e r ^ 2) < 0 := by
  rw [wt_sq he (h.pos he)]
  unfold wq
  split_ifs with hr
  · obtain ⟨h1, h2⟩ := low_lt h hr
    exact Phi_low_lt he h1 h2
  · exact Phi_high_lt (by linarith) ((high_ge h hr).resolve_left hne)

lemma EE_le_Phi {e r c : ℝ} (he : 7 ≤ e) (hr : Deg e r) (hc : Deg e c) (hrc : r ≤ c) :
    EE e r c (wt e r) (wt e c)
      ≤ (Phi e r (wt e r ^ 2) / r + Phi e c (wt e c ^ 2) / c) / 2 := by
  have h0 : 0 < e := by linarith
  have hr0 := hr.pos he
  have hc0 := hc.pos he
  have hg := ga_pos (show 1 ≤ e by linarith)
  have hgu := ga_le (show 1 ≤ e by linarith)
  have hp0 := wt_pos he hr0
  have hq0 := wt_pos he hc0
  set p := wt e r with hp
  set q := wt e c with hq
  -- the basic constant
  have hb : 4 * ga e * (2 * e + 3) ≤ 1 / e + 2 * ga e * e := by
    have h1 : 1 / e + 2 * ga e * e - 4 * ga e * (2 * e + 3)
        = (1 - ga e * (e * (6 * e + 12))) / e := by field_simp; ring
    have h2 : ga e * (e * (6 * e + 12)) ≤ ga e * (e * (e ^ 2 + e + 1)) := by
      apply mul_le_mul_of_nonneg_left _ hg.le
      apply mul_le_mul_of_nonneg_left _ h0.le
      nlinarith
    have h3 : 0 ≤ (1 - ga e * (e * (6 * e + 12))) / e := div_nonneg (by linarith) h0.le
    linarith
  suffices h : q ≤ p ∧ r * p ^ 3 - c * q ^ 3 ≤ (2 * e + 3) * (p - q) by
    refine EE_le h0 hg hr0 hc0 h.1 ?_
    calc 4 * ga e * (r * p ^ 3 - c * q ^ 3) ≤ 4 * ga e * ((2 * e + 3) * (p - q)) :=
          mul_le_mul_of_nonneg_left h.2 (by linarith)
      _ = 4 * ga e * (2 * e + 3) * (p - q) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_right hb (by linarith [h.1])
  by_cases h1 : r < e + 1
  · have hp2 : r * p ^ 2 = e + 2 := wt_low he hr0 h1
    by_cases h2 : c < e + 1
    · have hq2 : c * q ^ 2 = e + 2 := wt_low he hc0 h2
      have hqp : q ≤ p := by
        apply le_of_sq_le_sq _ hp0.le
        have : r * q ^ 2 ≤ r * p ^ 2 := by rw [hp2, ← hq2]; gcongr
        exact le_of_mul_le_mul_left this hr0
      refine ⟨hqp, ?_⟩
      have : r * p ^ 3 - c * q ^ 3 = (r * p ^ 2) * p - (c * q ^ 2) * q := by ring
      rw [this, hp2, hq2]
      nlinarith
    · have hc1 := not_lt.mp h2
      have hq2 : c * q = e + 1 := wt_high he hc1
      have hq1 : q ≤ 1 := by
        have : c * q ≤ c * 1 := by rw [hq2]; linarith
        exact le_of_mul_le_mul_left this hc0
      have hr2 : r ≤ e := by rcases (low_lt hr h1).2 with h | h <;> linarith
      have hp1 : 1 + 1 / (e + 1) ≤ p := by
        apply le_of_sq_le_sq _ hp0.le
        have h3 : (1 + 1 / (e + 1)) ^ 2 * r ≤ p ^ 2 * r := by
          rw [mul_comm (p ^ 2), hp2]
          have h4 : (1 + 1 / (e + 1)) ^ 2 * r ≤ (1 + 1 / (e + 1)) ^ 2 * e := by gcongr
          refine h4.trans ?_
          have h5 : (1 + 1 / (e + 1)) ^ 2 * e = (e + 2) ^ 2 * e / (e + 1) ^ 2 := by
            field_simp; ring
          rw [h5, div_le_iff₀ (by positivity)]
          nlinarith
        exact le_of_mul_le_mul_right h3 hr0
      have hk : 1 ≤ (e + 1) * (p - 1) := by
        have := mul_le_mul_of_nonneg_left hp1 (show 0 ≤ e + 1 by linarith)
        have h6 : (e + 1) * (1 + 1 / (e + 1)) = e + 2 := by field_simp; ring
        linarith
      refine ⟨by have : 0 < 1 / (e + 1) := by positivity
                 linarith, ?_⟩
      have : r * p ^ 3 - c * q ^ 3 = (r * p ^ 2) * p - (c * q) * q ^ 2 := by ring
      rw [this, hp2, hq2]
      nlinarith [mul_nonneg hq0.le (sub_nonneg.mpr hq1), mul_nonneg (sub_nonneg.mpr hq1) (sub_nonneg.mpr hq1)]
  · have hr1 := not_lt.mp h1
    have hp2 : r * p = e + 1 := wt_high he hr1
    have hq2 : c * q = e + 1 := wt_high he (hr1.trans hrc)
    have hp1 : p ≤ 1 := by
      have : r * p ≤ r * 1 := by rw [hp2]; linarith
      exact le_of_mul_le_mul_left this hr0
    have hqp : q ≤ p := by
      have : r * q ≤ r * p := by rw [hp2, ← hq2]; gcongr
      exact le_of_mul_le_mul_left this hr0
    refine ⟨hqp, ?_⟩
    have : r * p ^ 3 - c * q ^ 3 = (r * p) * p ^ 2 - (c * q) * q ^ 2 := by ring
    rw [this, hp2, hq2]
    have h3 : (e + 1) * p ^ 2 - (e + 1) * q ^ 2 = (e + 1) * (p + q) * (p - q) := by ring
    rw [h3]
    apply mul_le_mul_of_nonneg_right _ (by linarith)
    nlinarith

/-- The edge inequality is an equality only at degrees `(k, k)`. -/
lemma EE_eq_zero {e r c : ℝ} (he : 7 ≤ e) (hr : Deg e r) (hc : Deg e c)
    (h : EE e r c (wt e r) (wt e c) = 0) : r = e + 1 ∧ c = e + 1 := by
  have hr0 := hr.pos he
  have hc0 := hc.pos he
  have h1 : 0 ≤ Phi e r (wt e r ^ 2) / r + Phi e c (wt e c ^ 2) / c := by
    rcases le_total r c with hrc | hrc
    · linarith [EE_le_Phi he hr hc hrc]
    · rw [EE_symm] at h
      linarith [EE_le_Phi he hc hr hrc]
  have a1 := div_nonpos_of_nonpos_of_nonneg (Phi_nonpos he hr) hr0.le
  have a2 := div_nonpos_of_nonpos_of_nonneg (Phi_nonpos he hc) hc0.le
  constructor
  · by_contra hne
    linarith [div_neg_of_neg_of_pos (Phi_neg he hr hne) hr0]
  · by_contra hne
    linarith [div_neg_of_neg_of_pos (Phi_neg he hc hne) hc0]

end RowDet
