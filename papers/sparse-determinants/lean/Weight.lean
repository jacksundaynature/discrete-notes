import Edge

/-! Weights and the two-variable inequality. -/
open Real

namespace RowDet

/-- Possible degrees (`e = k - 1`, both integers). -/
def Deg (e r : ℝ) : Prop := (1 ≤ r ∧ (r = e ∨ r ≤ e - 1)) ∨ (r = e + 1 ∨ e + 2 ≤ r)

lemma Deg.pos {e r : ℝ} (he : 7 ≤ e) (h : Deg e r) : 0 < r := by
  rcases h with ⟨h, -⟩ | h | h <;> linarith

noncomputable def wq (e r : ℝ) : ℝ := if r < e + 1 then (e + 2) / r else ((e + 1) / r) ^ 2
noncomputable def wt (e r : ℝ) : ℝ := √(wq e r)

lemma wq_pos {e r : ℝ} (he : 7 ≤ e) (hr : 0 < r) : 0 < wq e r := by
  unfold wq; split_ifs <;> positivity

lemma wt_pos {e r : ℝ} (he : 7 ≤ e) (hr : 0 < r) : 0 < wt e r := sqrt_pos.mpr (wq_pos he hr)

lemma wt_sq {e r : ℝ} (he : 7 ≤ e) (hr : 0 < r) : wt e r ^ 2 = wq e r :=
  sq_sqrt (wq_pos he hr).le

lemma wt_high {e r : ℝ} (he : 7 ≤ e) (hr : e + 1 ≤ r) : r * wt e r = e + 1 := by
  have hr0 : 0 < r := by linarith
  unfold wt wq
  rw [if_neg (not_lt.mpr hr), sqrt_sq (by positivity)]
  field_simp

lemma wt_low {e r : ℝ} (he : 7 ≤ e) (hr0 : 0 < r) (hr : r < e + 1) : r * wt e r ^ 2 = e + 2 := by
  rw [wt_sq he hr0]; unfold wq; rw [if_pos hr]; field_simp

lemma low_lt {e r : ℝ} (h : Deg e r) (hr : r < e + 1) : 1 ≤ r ∧ (r = e ∨ r ≤ e - 1) := by
  rcases h with h | h | h
  · exact h
  · linarith
  · linarith

lemma high_ge {e r : ℝ} (h : Deg e r) (hr : ¬ r < e + 1) : r = e + 1 ∨ e + 2 ≤ r := by
  rcases h with ⟨_, h | h⟩ | h
  · exact absurd (by linarith) hr
  · exact absurd (by linarith) hr
  · exact h

lemma Phi_nonpos {e r : ℝ} (he : 7 ≤ e) (h : Deg e r) : Phi e r (wt e r ^ 2) ≤ 0 := by
  rw [wt_sq he (h.pos he)]
  unfold wq
  split_ifs with hr
  · obtain ⟨h1, h2⟩ := low_lt h hr
    exact Phi_low he h1 h2
  · exact Phi_high (by linarith) (high_ge h hr)

/-- `r w_r ≤ k`. -/
lemma wt_le {e r : ℝ} (he : 7 ≤ e) (h : Deg e r) : r * wt e r ≤ e + 1 := by
  have hr0 := h.pos he
  by_cases hr : r < e + 1
  · have h1 := wt_low he hr0 hr
    have h2 : r ≤ e := by rcases (low_lt h hr).2 with h | h <;> linarith
    have : (r * wt e r) ^ 2 ≤ (e + 1) ^ 2 := by
      have : (r * wt e r) ^ 2 = r * (r * wt e r ^ 2) := by ring
      rw [this, h1]; nlinarith
    exact le_of_sq_le_sq this (by linarith)
  · exact (wt_high he (not_lt.mp hr)).le

/-- The edge quantity. -/
noncomputable def EE (e r c p q : ℝ) : ℝ :=
  (-log p + (e + 1) / 2 * (s2 e + ga e - 1 / e) + ga e * (r * p ^ 2) ^ 2) / r
  + (-log q + (e + 1) / 2 * (s2 e + ga e - 1 / e) + ga e * (c * q ^ 2) ^ 2) / c
  + (1 / e + 2 * ga e * e) * (p * q) - 2 * ga e * (r * p ^ 2 + c * q ^ 2) * (p * q)
  + ga e * (p ^ 2 * q ^ 2) - s2 e

lemma EE_symm (e r c p q : ℝ) : EE e r c p q = EE e c r q p := by unfold EE; ring

lemma EE_le {e r c p q : ℝ} (he : 0 < e) (hg : 0 < ga e) (hr : 0 < r) (hc : 0 < c) (hqp : q ≤ p)
    (h : 4 * ga e * (r * p ^ 3 - c * q ^ 3) ≤ (1 / e + 2 * ga e * e) * (p - q)) :
    EE e r c p q ≤ (Phi e r (p ^ 2) / r + Phi e c (q ^ 2) / c) / 2 := by
  have key : EE e r c p q - (Phi e r (p ^ 2) / r + Phi e c (q ^ 2) / c) / 2
      = (p - q) / 2 * (4 * ga e * (r * p ^ 3 - c * q ^ 3) - (1 / e + 2 * ga e * e) * (p - q))
        - ga e / 2 * (p ^ 2 - q ^ 2) ^ 2 := by
    unfold EE Phi
    rw [log_pow, log_pow]
    push_cast
    generalize log p = lp
    generalize log q = lq
    generalize ga e = g
    generalize s2 e = s
    field_simp
    ring
  have h1 := mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ (p - q) / 2 by linarith) (sub_nonpos.mpr h)
  have h2 : 0 ≤ ga e / 2 * (p ^ 2 - q ^ 2) ^ 2 := by positivity
  linarith

lemma EE_nonpos_of_le {e r c : ℝ} (he : 7 ≤ e) (hr : Deg e r) (hc : Deg e c) (hrc : r ≤ c) :
    EE e r c (wt e r) (wt e c) ≤ 0 := by
  have h0 : 0 < e := by linarith
  have hr0 := hr.pos he
  have hc0 := hc.pos he
  have hg := ga_pos (show 1 ≤ e by linarith)
  have hgu := ga_le (show 1 ≤ e by linarith)
  have hp0 := wt_pos he hr0
  have hq0 := wt_pos he hc0
  have hP1 := div_nonpos_of_nonpos_of_nonneg (Phi_nonpos he hr) hr0.le
  have hP2 := div_nonpos_of_nonpos_of_nonneg (Phi_nonpos he hc) hc0.le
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
    refine (EE_le h0 hg hr0 hc0 h.1 ?_).trans (by linarith)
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

lemma EE_nonpos {e r c : ℝ} (he : 7 ≤ e) (hr : Deg e r) (hc : Deg e c) :
    EE e r c (wt e r) (wt e c) ≤ 0 := by
  rcases le_total r c with h | h
  · exact EE_nonpos_of_le he hr hc h
  · rw [EE_symm]; exact EE_nonpos_of_le he hc hr h

end RowDet
