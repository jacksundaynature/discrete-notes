import Mathlib.Tactic
import Mathlib.Data.Real.Basic
import Mathlib.Data.Nat.Log

/-! Inequalities between real numbers for the weight `1/(n-θ)`, `θ ≤ 2`. -/

namespace TreeBalMid

/-- Cost of a vertex with `a` and `b` leaves on its two sides. -/
noncomputable def h (θ a b : ℝ) : ℝ := |a - b| / (a + b - θ)

lemma h_comm (θ a b : ℝ) : h θ a b = h θ b a := by
  unfold h; rw [abs_sub_comm, add_comm a b]

lemma h_of_le {θ a b : ℝ} (hab : b ≤ a) : h θ a b = (a - b) / (a + b - θ) := by
  unfold h; rw [abs_of_nonneg (by linarith)]

lemma h_of_ge {θ a b : ℝ} (hab : a ≤ b) : h θ a b = (b - a) / (a + b - θ) := by
  unfold h; rw [abs_of_nonpos (by linarith)]; congr 1; ring

variable {θ : ℝ}

lemma h_mono (hθ : θ ≤ 2) {A x y : ℝ} (hA : 1 ≤ A) (h1 : A ≤ x) (h2 : x ≤ y)
    (h3 : 0 < A + x - θ) : h θ A x ≤ h θ A y := by
  rw [h_of_ge h1, h_of_ge (h1.trans h2), div_le_div_iff₀ h3 (by linarith)]
  nlinarith [mul_nonneg (sub_nonneg.2 h2) (by linarith : (0:ℝ) ≤ 2 * A - θ)]

lemma X1 (hθ : θ ≤ 2) {A b P : ℝ} (hA : 1 ≤ A) (h1 : A ≤ b) (h2 : b < P) (h3 : 0 < A + b - θ) :
    h θ A b + h θ (A + b) P < h θ A P + h θ (A + P) b := by
  have e1 := h_mono hθ hA h1 h2.le h3
  have e2 : h θ (A + b) P < h θ (A + P) b := by
    unfold h
    rw [show A + P + b - θ = A + b + P - θ by ring]
    apply div_lt_div_of_pos_right _ (by linarith)
    rw [abs_of_pos (by linarith : 0 < A + P - b), abs_lt]
    constructor <;> linarith
  linarith

lemma X2 (hθ : θ ≤ 2) {A b P : ℝ} (hb : 1 ≤ b) (hbθ : θ ≤ b) (h1 : b < A) (h2 : A < P)
    (h3 : P ≤ 2 * A) :
    h θ A b + h θ (A + b) P < h θ A P + h θ (A + P) b := by
  have dT : 0 < A + b + P - θ := by linarith
  have d1 : 0 < A + b - θ := by linarith
  have d2 : 0 < A + P - θ := by linarith
  rw [h_of_le h1.le, h_of_ge h2.le, h_of_le (by linarith : b ≤ A + P),
    show A + P + b - θ = A + b + P - θ by ring]
  rcases le_total P (A + b) with h4 | h4
  · rw [h_of_le h4]
    have e1 : (A - b) / (A + b - θ) ≤ 2 * (A - b) / (2 * A + b - θ) := by
      rw [div_le_div_iff₀ d1 (by linarith)]
      nlinarith [mul_nonneg (sub_nonneg.2 h1.le) (sub_nonneg.2 hbθ)]
    have e2 : 2 * (A - b) / (2 * A + b - θ) < 2 * (P - b) / (A + b + P - θ) := by
      rw [div_lt_div_iff₀ (by linarith) dT]
      nlinarith [mul_pos (sub_pos.2 h2) (by linarith : (0:ℝ) < A + 2 * b - θ)]
    have e3 : 0 ≤ (P - A) / (A + P - θ) := div_nonneg (by linarith) d2.le
    have e4 : 2 * (P - b) / (A + b + P - θ)
        = (A + P - b) / (A + b + P - θ) - (A + b - P) / (A + b + P - θ) := by
      rw [← sub_div]; congr 1; ring
    linarith
  · rw [h_of_ge h4]
    have e4 : 2 * A / (A + b + P - θ)
        = (A + P - b) / (A + b + P - θ) - (P - (A + b)) / (A + b + P - θ) := by
      rw [← sub_div]; congr 1; ring
    -- compare with the value at `P = A + b`
    have e5 : b / (2 * A + b - θ) + 2 * A / (2 * A + 2 * b - θ) ≤
        (P - A) / (A + P - θ) + 2 * A / (A + b + P - θ) := by
      have i1 : (P - A) / (A + P - θ) - b / (2 * A + b - θ)
          = (P - A - b) * (2 * A - θ) / ((A + P - θ) * (2 * A + b - θ)) := by
        have p1 : 0 < 2 * A + b - θ := by linarith
        rw [div_sub_div _ _ d2.ne' p1.ne']; congr 1; ring
      have i2 : 2 * A / (2 * A + 2 * b - θ) - 2 * A / (A + b + P - θ)
          = (P - A - b) * (2 * A) / ((A + b + P - θ) * (2 * A + 2 * b - θ)) := by
        have p1 : 0 < 2 * A + 2 * b - θ := by linarith
        rw [div_sub_div _ _ p1.ne' dT.ne', mul_comm (A + b + P - θ)]; congr 1; ring
      have i3 : (P - A - b) * (2 * A) / ((A + b + P - θ) * (2 * A + 2 * b - θ)) ≤
          (P - A - b) * (2 * A - θ) / ((A + P - θ) * (2 * A + b - θ)) := by
        have p1 : 0 < 2 * A + b - θ := by linarith
        have p2 : 0 < 2 * A + 2 * b - θ := by linarith
        rw [div_le_div_iff₀ (by positivity) (by positivity)]
        have q : 2 * A * ((A + P - θ) * (2 * A + b - θ)) ≤
            (2 * A - θ) * ((A + b + P - θ) * (2 * A + 2 * b - θ)) := by
          have g1 : 0 < 2 * A - θ := by linarith
          have g2 : (A + P - θ) * (2 * A + b - θ)
              ≤ (2 * A - θ) * ((A + P - θ) + (2 * A + b - θ) + b) := by
            have m1 : (A + P - θ) * (2 * A + b - θ) ≤ (A + P - θ) * (3 * A - θ) :=
              mul_le_mul_of_nonneg_left (by linarith) d2.le
            have m2 : (A + P - θ) * (2 * A + b - θ) ≤ (3 * A - θ) * (2 * A + b - θ) :=
              mul_le_mul_of_nonneg_right (by linarith) p1.le
            have m3 : 0 ≤ (A - θ) * ((A + P - θ) + (2 * A + b - θ)) :=
              mul_nonneg (by linarith) (by linarith)
            have m4 : 0 ≤ (2 * A - θ) * b := by positivity
            nlinarith
          have g3 := mul_le_mul_of_nonneg_left g2 (by linarith : (0:ℝ) ≤ b)
          have g4 : θ * ((A + P - θ) * (2 * A + b - θ)) ≤ b * ((A + P - θ) * (2 * A + b - θ)) :=
            mul_le_mul_of_nonneg_right hbθ (by positivity)
          nlinarith
        have q2 := mul_le_mul_of_nonneg_left q (by linarith : (0:ℝ) ≤ P - A - b)
        nlinarith [q2]
      linarith
    have e6 : (A - b) / (A + b - θ) < b / (2 * A + b - θ) + 2 * A / (2 * A + 2 * b - θ) := by
      have p1 : 0 < 2 * A + b - θ := by linarith
      have p2 : 0 < 2 * A + 2 * b - θ := by linarith
      have e1 : (A - b) / (A + b - θ) ≤ 2 * (A - b) / (2 * A + b - θ) := by
        rw [div_le_div_iff₀ d1 (by linarith)]
        nlinarith [mul_nonneg (sub_nonneg.2 h1.le) (sub_nonneg.2 hbθ)]
      have e2 : 2 * (A - b) / (2 * A + b - θ) < 2 * A / (2 * A + 2 * b - θ) := by
        rw [div_lt_div_iff₀ p1 p2]
        nlinarith [mul_pos (by linarith : (0:ℝ) < b) (by linarith : (0:ℝ) < A + 2 * b - θ)]
      have : 0 < b / (2 * A + b - θ) := by positivity
      linarith
    linarith

lemma X3_id {A b P : ℝ} (h1 : P < A) (h2 : b < P) (hb : 0 ≤ b) (d1 : 0 < A + b - θ) :
    h θ A P + h θ (A + P) b - h θ A b - h θ (A + b) P
      = (P - b) * (2 * P * b - θ * (A + P + b) + θ ^ 2)
        / ((A + P - θ) * (A + b - θ) * (A + P + b - θ)) := by
  have d2 : 0 < A + P - θ := by linarith
  have d3 : 0 < A + P + b - θ := by linarith
  rw [h_of_le h1.le, h_of_le (by linarith : b ≤ A), h_of_le (by linarith : b ≤ A + P),
      h_of_le (by linarith : P ≤ A + b), show A + b + P - θ = A + P + b - θ by ring]
  have := d1.ne'; have := d2.ne'; have := d3.ne'
  rw [eq_div_iff (by positivity)]
  field_simp; ring

/-- `A ≥ B ≥ P` (both of type L). -/
lemma C2a (hθ : θ ≤ 2) {A B P : ℝ} (hP : 1 ≤ P) (h1 : P < B) (h2 : B ≤ A) :
    h θ A B + h θ (A + B) (2 * P) < h θ A P + h θ B P + h θ (A + P) (B + P) := by
  have d1 : 0 < A + P - θ := by linarith
  have d2 : 0 < A + B - θ := by linarith
  have d3 : 0 < B + P - θ := by linarith
  have d4 : 0 < A + B + 2 * P - θ := by linarith
  rw [h_of_le h2, h_of_le (by linarith : 2 * P ≤ A + B), h_of_le (by linarith : P ≤ A),
    h_of_le h1.le, h_of_le (by linarith : B + P ≤ A + P),
    show A + P + (B + P) - θ = A + B + 2 * P - θ by ring]
  have i1 : (A - P) / (A + P - θ) - (A - B) / (A + B - θ)
      = (B - P) * (2 * A - θ) / ((A + P - θ) * (A + B - θ)) := by
    rw [div_sub_div _ _ d1.ne' d2.ne']; congr 1; ring
  have i2 : (A + B - 2 * P) / (A + B + 2 * P - θ) - (A + P - (B + P)) / (A + B + 2 * P - θ)
      = (B - P) / (A + B + 2 * P - θ) + (B - P) / (A + B + 2 * P - θ) := by
    rw [← sub_div, ← add_div]; congr 1; ring
  have i3 : (B - P) / (A + B + 2 * P - θ) < (B - P) / (B + P - θ) :=
    div_lt_div_of_pos_left (by linarith) d3 (by linarith)
  have i4 : (B - P) / (A + B + 2 * P - θ)
      ≤ (B - P) * (2 * A - θ) / ((A + P - θ) * (A + B - θ)) := by
    rw [div_le_div_iff₀ d4 (by positivity), mul_assoc]
    apply mul_le_mul_of_nonneg_left _ (by linarith)
    rw [mul_comm (2 * A - θ)]
    apply mul_le_mul <;> linarith
  linarith

/-- `A ≥ P ≥ B`. -/
lemma C2b (hθ : θ ≤ 2) {A B P : ℝ} (hB : 1 ≤ B) (h1 : B < P) (h2 : P < A) :
    h θ A B + h θ (A + B) (2 * P) < h θ A P + h θ B P + h θ (A + P) (B + P) := by
  have d1 : 0 < A + P - θ := by linarith
  have d2 : 0 < A + B - θ := by linarith
  have d3 : 0 < B + P - θ := by linarith
  have d4 : 0 < A + B + 2 * P - θ := by linarith
  have r1 : h θ (A + B) (2 * P) < h θ (A + P) (B + P) := by
    unfold h
    rw [show A + P + (B + P) - θ = A + B + 2 * P - θ by ring]
    apply div_lt_div_of_pos_right _ d4
    rw [abs_of_pos (by linarith : 0 < A + P - (B + P)), abs_lt]
    constructor <;> linarith
  have r2 : h θ A B ≤ h θ A P + h θ B P := by
    rw [h_of_le (by linarith : B ≤ A), h_of_le h2.le, h_of_ge h1.le]
    have i1 : (A - P) / (A + P - θ) + (P - B) / (B + P - θ) - (A - B) / (A + B - θ)
      = (A - P) * (P - B) * (A - B) / ((A + P - θ) * (B + P - θ) * (A + B - θ)) := by
      have := d1.ne'; have := d2.ne'; have := d3.ne'
      rw [eq_div_iff (by positivity)]
      field_simp; ring
    have : 0 ≤ (A - P) * (P - B) * (A - B) / ((A + P - θ) * (B + P - θ) * (A + B - θ)) := by
      apply div_nonneg _ (by positivity)
      exact mul_nonneg (mul_nonneg (by linarith) (by linarith)) (by linarith)
    linarith
  linarith

/-- `P ≥ A ≥ B ≥ P/2` (both of type H). -/
lemma C2c (hθ : θ ≤ 2) {A B P : ℝ} (hP : 2 ≤ P) (hB : P ≤ 2 * B) (h1 : B ≤ A) (h2 : A ≤ P - 1) :
    h θ A B + h θ (A + B) (2 * P) < h θ A P + h θ B P + h θ (A + P) (B + P) := by
  have d1 : 0 < A + P - θ := by linarith
  have d2 : 0 ≤ A + B - θ := by linarith
  have d3 : 0 < B + P - θ := by linarith
  have d4 : 0 < A + B + 2 * P - θ := by linarith
  have key : (P + B - θ) * (A + B - θ) ≤ (2 * B - θ) * (A + B + 2 * P - θ) := by
    have m1 : 0 ≤ (2 * B - P) * (A + B + 2 * P - θ) := mul_nonneg (by linarith) d4.le
    have m2 : B * (A + B - θ) ≤ (P - 1) * (2 * P - 2 - θ) :=
      mul_le_mul (by linarith) (by linarith) d2 (by linarith)
    nlinarith
  rw [h_of_le h1, h_of_ge (by linarith : A + B ≤ 2 * P), h_of_ge (by linarith : A ≤ P),
    h_of_ge (by linarith : B ≤ P), h_of_le (by linarith : B + P ≤ A + P),
    show A + P + (B + P) - θ = A + B + 2 * P - θ by ring]
  have i2 : (2 * P - (A + B)) / (A + B + 2 * P - θ) - (A + P - (B + P)) / (A + B + 2 * P - θ)
      = (P - A) / (A + B + 2 * P - θ) + (P - A) / (A + B + 2 * P - θ) := by
    rw [← sub_div, ← add_div]; congr 1; ring
  have i3 : (P - A) / (A + B + 2 * P - θ) < (P - A) / (A + P - θ) :=
    div_lt_div_of_pos_left (by linarith) d1 (by linarith)
  have i4 : (A - B) / (A + B - θ) + (P - A) / (A + B + 2 * P - θ) ≤ (P - B) / (B + P - θ) := by
    rcases d2.eq_or_lt with z | z
    · rw [← z, div_zero, zero_add]
      exact div_le_div₀ (by linarith) (by linarith) d3 (by linarith)
    have i1 : (P - B) / (B + P - θ) - (A - B) / (A + B - θ)
        = (P - A) * (2 * B - θ) / ((P + B - θ) * (A + B - θ)) := by
      rw [div_sub_div _ _ d3.ne' z.ne', add_comm B P]; congr 1; ring
    have : (P - A) / (A + B + 2 * P - θ) ≤
        (P - A) * (2 * B - θ) / ((P + B - θ) * (A + B - θ)) := by
      have : 0 < P + B - θ := by linarith
      rw [div_le_div_iff₀ d4 (by positivity), mul_assoc]
      exact mul_le_mul_of_nonneg_left key (by linarith)
    linarith
  linarith

/-- H against L, `A + B ≤ 3Q`; `u = 2Q - A`, `v = B - Q`. -/
lemma C3a (hθ : θ ≤ 2) {A B Q : ℝ} (hQ : 2 ≤ Q) (h1 : Q ≤ A) (h2 : A < 2 * Q) (h3 : Q < B)
    (h4 : B < 2 * Q) (h5 : A + B ≤ 3 * Q) :
    h θ A B + h θ (A + B - Q) (2 * Q) + h θ (A + B - Q + 2 * Q) (2 * Q)
      < h θ A (2 * Q) + h θ B Q + h θ (A + 2 * Q) (B + Q) + h θ (A + B - Q) Q := by
  have d1 : 0 < A + 2 * Q - θ := by linarith
  have d2 : 0 < A + B + Q - θ := by linarith
  have d3 : 0 < B + Q - θ := by linarith
  have d4 : 0 < A + B + 3 * Q - θ := by linarith
  have d5 : 0 < A + B - θ := by linarith
  have r1 : h θ A B ≤ h θ (A + B - Q) Q := by
    unfold h
    rw [show A + B - Q + Q - θ = A + B - θ by ring]
    apply div_le_div_of_nonneg_right _ d5.le
    rw [abs_of_nonneg (by linarith : 0 ≤ A + B - Q - Q), abs_le]
    constructor <;> linarith
  rw [h_of_ge (by linarith : A + B - Q ≤ 2 * Q), h_of_le (by linarith : 2 * Q ≤ A + B - Q + 2 * Q),
    h_of_ge h2.le, h_of_le h3.le, h_of_le (by linarith : B + Q ≤ A + 2 * Q),
    show A + B - Q + 2 * Q + 2 * Q - θ = A + B + 3 * Q - θ by ring,
    show A + 2 * Q + (B + Q) - θ = A + B + 3 * Q - θ by ring,
    show A + B - Q + 2 * Q - θ = A + B + Q - θ by ring]
  have i1 : (2 * Q - A) / (A + 2 * Q - θ) - (2 * Q - (A + B - Q)) / (A + B + Q - θ)
      = (B - Q) * (4 * Q - θ) / ((A + 2 * Q - θ) * (A + B + Q - θ)) := by
    rw [div_sub_div _ _ d1.ne' d2.ne']; congr 1; ring
  have i2 : (A + B - Q + 2 * Q - 2 * Q) / (A + B + 3 * Q - θ)
        - (A + 2 * Q - (B + Q)) / (A + B + 3 * Q - θ)
      = (B - Q) / (A + B + 3 * Q - θ) + (B - Q) / (A + B + 3 * Q - θ) := by
    rw [← sub_div, ← add_div]; congr 1; ring
  have i3 : (B - Q) / (A + B + 3 * Q - θ) < (B - Q) / (B + Q - θ) :=
    div_lt_div_of_pos_left (by linarith) d3 (by linarith)
  have i4 : (B - Q) / (A + B + 3 * Q - θ)
      ≤ (B - Q) * (4 * Q - θ) / ((A + 2 * Q - θ) * (A + B + Q - θ)) := by
    rw [div_le_div_iff₀ d4 (by positivity), mul_assoc]
    apply mul_le_mul_of_nonneg_left _ (by linarith)
    rw [mul_comm (4 * Q - θ)]
    apply mul_le_mul <;> linarith
  linarith

/-- H against L, `A + B ≥ 3Q`. -/
lemma C3b (hθ : θ ≤ 2) {A B Q : ℝ} (hQ : 2 ≤ Q) (h1 : Q ≤ A) (h2 : A < 2 * Q) (h3 : Q < B)
    (h4 : B < 2 * Q) (h5 : 3 * Q ≤ A + B) :
    h θ A B + h θ (A + B - 2 * Q) Q + h θ (A + B - 2 * Q + Q) (4 * Q)
      < h θ A (2 * Q) + h θ B Q + h θ (A + 2 * Q) (B + Q) + h θ (A + B - 2 * Q) (2 * Q) := by
  have d1 : 0 < A + 2 * Q - θ := by linarith
  have d2 : 0 < A + B - Q - θ := by linarith
  have d3 : 0 < B + Q - θ := by linarith
  have d4 : 0 < A + B + 3 * Q - θ := by linarith
  have d5 : 0 < A + B - θ := by linarith
  have r1 : h θ A B ≤ h θ (A + B - 2 * Q) (2 * Q) := by
    unfold h
    rw [show A + B - 2 * Q + 2 * Q - θ = A + B - θ by ring]
    apply div_le_div_of_nonneg_right _ d5.le
    rw [abs_of_nonpos (by linarith : A + B - 2 * Q - 2 * Q ≤ 0), abs_le]
    constructor <;> linarith
  rw [h_of_le (by linarith : Q ≤ A + B - 2 * Q), h_of_ge (by linarith : A + B - 2 * Q + Q ≤ 4 * Q),
    h_of_ge h2.le, h_of_le h3.le, h_of_le (by linarith : B + Q ≤ A + 2 * Q),
    show A + B - 2 * Q + Q + 4 * Q - θ = A + B + 3 * Q - θ by ring,
    show A + 2 * Q + (B + Q) - θ = A + B + 3 * Q - θ by ring,
    show A + B - 2 * Q + Q - θ = A + B - Q - θ by ring]
  have i1 : (B - Q) / (B + Q - θ) - (A + B - 2 * Q - Q) / (A + B - Q - θ)
      = (2 * Q - A) * (2 * Q - θ) / ((B + Q - θ) * (A + B - Q - θ)) := by
    rw [div_sub_div _ _ d3.ne' d2.ne']; congr 1; ring
  have i2 : (4 * Q - (A + B - 2 * Q + Q)) / (A + B + 3 * Q - θ)
        - (A + 2 * Q - (B + Q)) / (A + B + 3 * Q - θ)
      = (2 * Q - A) / (A + B + 3 * Q - θ) + (2 * Q - A) / (A + B + 3 * Q - θ) := by
    rw [← sub_div, ← add_div]; congr 1; ring
  have i3 : (2 * Q - A) / (A + B + 3 * Q - θ) < (2 * Q - A) / (A + 2 * Q - θ) :=
    div_lt_div_of_pos_left (by linarith) d1 (by linarith)
  have i4 : (2 * Q - A) / (A + B + 3 * Q - θ)
      ≤ (2 * Q - A) * (2 * Q - θ) / ((B + Q - θ) * (A + B - Q - θ)) := by
    rw [div_le_div_iff₀ d4 (by positivity), mul_assoc]
    apply mul_le_mul_of_nonneg_left _ (by linarith)
    have m1 : (B - Q) * (A + B - Q - θ) ≤ Q * (3 * Q - θ) :=
      mul_le_mul (by linarith) (by linarith) d2.le (by linarith)
    nlinarith [mul_nonneg (by linarith : (0:ℝ) ≤ Q) (by linarith : (0:ℝ) ≤ Q - 2)]
  linarith

/-- L against L with `P = 2Q`, `a = 4Q + r`, `b = 2Q + r'`, `r ≥ Q`. -/
lemma C4a (hθ : θ ≤ 2) {r b Q : ℝ} (hQ : 2 ≤ Q) (h1 : Q ≤ r) (h2 : r < 2 * Q) (h3 : 2 * Q < b)
    (h4 : b < 3 * Q) :
    h θ r b + h θ (r + b) (4 * Q)
      < h θ r (2 * Q) + h θ (2 * Q + r) (2 * Q) + h θ (4 * Q + r) b := by
  have d1 : 0 < r + 2 * Q - θ := by linarith
  have d2 : 0 < r + 3 * Q - θ := by linarith
  have d3 : 0 < 4 * Q + r - θ := by linarith
  have r1 : h θ (r + b) (4 * Q) < h θ (4 * Q + r) b := by
    unfold h
    rw [show r + b + 4 * Q - θ = 4 * Q + r + b - θ by ring]
    apply div_lt_div_of_pos_right _ (by linarith)
    rw [abs_of_pos (by linarith : 0 < 4 * Q + r - b), abs_lt]
    constructor <;> linarith
  have r2 : h θ r b ≤ h θ r (3 * Q) :=
    h_mono hθ (by linarith) (by linarith) h4.le (by linarith)
  have r3 : h θ r (3 * Q) ≤ h θ r (2 * Q) + h θ (2 * Q + r) (2 * Q) := by
    rw [h_of_ge (by linarith : r ≤ 3 * Q), h_of_ge h2.le, h_of_le (by linarith : 2 * Q ≤ 2 * Q + r),
      show 2 * Q + r + 2 * Q - θ = 4 * Q + r - θ by ring]
    have i1 : (3 * Q - r) / (r + 3 * Q - θ) - (2 * Q - r) / (r + 2 * Q - θ)
        = Q * (2 * r - θ) / ((r + 3 * Q - θ) * (r + 2 * Q - θ)) := by
      rw [div_sub_div _ _ d2.ne' d1.ne']; congr 1; ring
    have i2 : Q * (2 * r - θ) / ((r + 3 * Q - θ) * (r + 2 * Q - θ))
        ≤ (2 * Q + r - 2 * Q) / (4 * Q + r - θ) := by
      rw [div_le_div_iff₀ (by positivity) d3]
      obtain ⟨t, ht⟩ : ∃ t, t = r - Q := ⟨_, rfl⟩
      have t0 : 0 ≤ t := by linarith
      have t1 : t ≤ Q := by linarith
      have hr : r = Q + t := by linarith
      subst hr
      have id : (2 * Q + (Q + t) - 2 * Q) * ((Q + t + 3 * Q - θ) * (Q + t + 2 * Q - θ))
          - Q * (2 * (Q + t) - θ) * (4 * Q + (Q + t) - θ)
          = t * θ ^ 2 - 2 * θ * (t * (3 * Q + t)) + (Q + t) * (2 * Q ^ 2 + 5 * Q * t + t ^ 2) := by
        ring
      have p1 : 0 ≤ t * (3 * Q + t) := mul_nonneg t0 (by linarith)
      have p2 : θ * (t * (3 * Q + t)) ≤ 2 * (t * (3 * Q + t)) :=
        mul_le_mul_of_nonneg_right hθ p1
      have p3 : 2 * (5 * Q * t + t ^ 2) ≤ (Q + t) * (5 * Q * t + t ^ 2) :=
        mul_le_mul_of_nonneg_right (by linarith) (by positivity)
      have p4 : (Q + t) * (2 * t) ≤ (Q + t) * (2 * Q ^ 2) :=
        mul_le_mul_of_nonneg_left (by nlinarith) (by linarith)
      have p5 : 0 ≤ t * θ ^ 2 := by positivity
      nlinarith
    linarith
  linarith

/-- L against L, `r < Q`; here `x = Q + r`, `y = Q + r'`. -/
lemma C4b (hθ : θ ≤ 2) {x y Q : ℝ} (hQ : 2 ≤ Q) (h1 : Q < x) (h2 : x < 2 * Q) (h3 : Q < y)
    (h4 : y < 2 * Q) :
    h θ x y + h θ (x + y) (4 * Q)
      < h θ x Q + h θ y Q + h θ (x + Q) (2 * Q) + h θ (x + Q + 2 * Q) (y + Q) := by
  have r1 : h θ (x + y) (4 * Q) < h θ (x + Q + 2 * Q) (y + Q) := by
    unfold h
    rw [show x + Q + 2 * Q + (y + Q) - θ = x + y + 4 * Q - θ by ring]
    apply div_lt_div_of_pos_right _ (by linarith)
    rw [abs_of_pos (by linarith : 0 < x + Q + 2 * Q - (y + Q)), abs_lt]
    constructor <;> linarith
  have r2 : 0 ≤ h θ (x + Q) (2 * Q) := by
    unfold h; exact div_nonneg (abs_nonneg _) (by linarith)
  have r3 : h θ x y ≤ h θ x Q + h θ y Q := by
    have e1 : (x - Q) / (x + y - θ) ≤ (x - Q) / (x + Q - θ) :=
      div_le_div_of_nonneg_left (by linarith) (by linarith) (by linarith)
    have e2 : (y - Q) / (x + y - θ) ≤ (y - Q) / (y + Q - θ) :=
      div_le_div_of_nonneg_left (by linarith) (by linarith) (by linarith)
    have e3 : h θ x y ≤ (x - Q) / (x + y - θ) + (y - Q) / (x + y - θ) := by
      unfold h
      rw [← add_div]
      apply div_le_div_of_nonneg_right _ (by linarith)
      rw [abs_le]; constructor <;> linarith
    rw [h_of_le h1.le, h_of_le h3.le]
    linarith
  linarith

/-- L with an extra tree of size `P`. -/
lemma PL (hθ : θ ≤ 2) {A P : ℝ} (hP : 1 ≤ P) (h1 : P < A) (h2 : A < 2 * P) :
    h θ A (2 * P) < h θ A P + h θ (A + P) P := by
  have d : 0 < A + 2 * P - θ := by linarith
  have r1 : h θ A (2 * P) < h θ (A + P) P := by
    unfold h
    rw [show A + P + P - θ = A + 2 * P - θ by ring]
    apply div_lt_div_of_pos_right _ d
    rw [abs_of_pos (by linarith : 0 < A + P - P), abs_lt]
    constructor <;> linarith
  have : 0 ≤ h θ A P := by
    unfold h; exact div_nonneg (abs_nonneg _) (by linarith)
  linarith

end TreeBalMid
