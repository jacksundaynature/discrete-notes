import MidReal

/-! Inequalities between real numbers for the weight `V μ x = min μ (1/(x-1))`, `μ > 0`.
`MidReal` (paper 023) is used only at `θ = 1`. -/

namespace TreeBalW

/-- The weight `min(μ, 1/(x-1))`; for `μ = 1/(m-1)` this is `1/(max(m,x)-1)`. -/
noncomputable def V (μ x : ℝ) : ℝ := min μ (1 / (x - 1))

/-- Cost of a vertex with `a` and `b` leaves on its two sides. -/
noncomputable def h (μ a b : ℝ) : ℝ := |a - b| * V μ (a + b)

lemma h_comm (μ a b : ℝ) : h μ a b = h μ b a := by
  unfold h; rw [abs_sub_comm, add_comm a b]

lemma h_of_le {μ a b : ℝ} (hab : b ≤ a) : h μ a b = (a - b) * V μ (a + b) := by
  unfold h; rw [abs_of_nonneg (by linarith)]

lemma h_of_ge {μ a b : ℝ} (hab : a ≤ b) : h μ a b = (b - a) * V μ (a + b) := by
  unfold h; rw [abs_of_nonpos (by linarith)]; ring

variable {μ : ℝ}

lemma V_pos (hμ : 0 < μ) {x : ℝ} (hx : 1 < x) : 0 < V μ x :=
  lt_min hμ (one_div_pos.2 (by linarith))

lemma V_le_mu (μ x : ℝ) : V μ x ≤ μ := min_le_left _ _

lemma V_le_inv (μ x : ℝ) : V μ x ≤ 1 / (x - 1) := min_le_right _ _

lemma V_anti {x y : ℝ} (hx : 1 < x) (h : x ≤ y) : V μ y ≤ V μ x :=
  min_le_min le_rfl (one_div_le_one_div_of_le (by linarith) (by linarith))

/-- small `μ` -/
lemma V_lo {x : ℝ} (hx : 1 < x) (h : μ * (x - 1) ≤ 1) : V μ x = μ :=
  min_eq_left (by rw [le_div_iff₀ (by linarith)]; exact h)

/-- large `μ` -/
lemma V_hi {x : ℝ} (hx : 1 < x) (h : 1 ≤ μ * (x - 1)) : V μ x = 1 / (x - 1) :=
  min_eq_right (by rw [div_le_iff₀ (by linarith)]; exact h)

lemma V_two (hμ : 0 < μ) {x y : ℝ} (hx : 1 < x) (hy : 1 < y) (h : x - 1 ≤ 2 * (y - 1)) :
    V μ y ≤ 2 * V μ x := by
  rcases le_total (μ * (x - 1)) 1 with c | c
  · rw [V_lo hx c]; have := V_le_mu μ y; linarith
  · rw [V_hi hx c]
    refine (V_le_inv μ y).trans ?_
    rw [mul_one_div, div_le_div_iff₀ (by linarith) (by linarith)]; linarith

/-- The condition `m = T - 1`: every size below `T` has weight `μ`, the size `T` has less. -/
def Sc (μ T : ℝ) : Prop := 1 < μ * (T - 1) ∧ μ * (T - 2) ≤ 1

lemma Sc.eq {T x : ℝ} (hμ : 0 < μ) (H : Sc μ T) (hx : 1 < x) (h : x ≤ T - 1) : V μ x = μ :=
  V_lo hx ((mul_le_mul_of_nonneg_left (by linarith) hμ.le).trans H.2)

lemma Sc.lt {T : ℝ} (H : Sc μ T) (hT : 1 < T) : V μ T < μ := by
  rw [V_hi hT H.1.le, div_lt_iff₀ (by linarith)]; exact H.1

/-! ### (S) -/

lemma S_real (hμ : 0 < μ) {D b : ℝ} (hb : 1 ≤ b) (h1 : b < D) :
    h μ D b + b * V μ (2 * D + b) ≤ h μ (2 * D) b ∧
    (Sc μ (2 * D + b) → 2 ≤ D → h μ D b + b * V μ (2 * D + b) < h μ (2 * D) b) := by
  have key : h μ (2 * D) b - (h μ D b + b * V μ (2 * D + b))
      = (D - b) * (2 * V μ (2 * D + b) - V μ (D + b)) := by
    rw [h_of_le h1.le, h_of_le (by linarith)]; ring
  constructor
  · have := V_two hμ (x := 2 * D + b) (y := D + b) (by linarith) (by linarith) (by linarith)
    have : 0 ≤ (D - b) * (2 * V μ (2 * D + b) - V μ (D + b)) :=
      mul_nonneg (by linarith) (by linarith)
    linarith
  · intro H hD
    have e : μ < 2 * V μ (2 * D + b) := by
      rw [V_hi (by linarith) H.1.le, mul_one_div, lt_div_iff₀ (by linarith)]
      have := mul_lt_mul_of_pos_left (by linarith : 2 * D + b - 1 < 2 * (2 * D + b - 2)) hμ
      have := H.2
      linarith
    have := V_le_mu μ (D + b)
    have : 0 < (D - b) * (2 * V μ (2 * D + b) - V μ (D + b)) :=
      mul_pos (by linarith) (by linarith)
    linarith

/-! ### (X) -/

lemma h_mono (hμ : 0 < μ) {A x y : ℝ} (hA : 1 ≤ A) (h1 : A ≤ x) (h2 : x ≤ y) :
    h μ A x ≤ h μ A y := by
  rw [h_of_ge h1, h_of_ge (h1.trans h2)]
  rcases le_total (μ * (A + y - 1)) 1 with c | c
  · rw [V_lo (by linarith) c]
    exact (mul_le_mul_of_nonneg_left (V_le_mu μ _) (by linarith)).trans
      (mul_le_mul_of_nonneg_right (by linarith) hμ.le)
  · rw [V_hi (by linarith) c]
    refine (mul_le_mul_of_nonneg_left (V_le_inv μ _) (by linarith)).trans ?_
    rw [mul_one_div, mul_one_div, div_le_div_iff₀ (by linarith) (by linarith)]
    nlinarith [mul_nonneg (sub_nonneg.2 h2) (by linarith : (0:ℝ) ≤ 2 * A - 1)]

lemma X_root (hμ : 0 < μ) {A b P : ℝ} (hA : 1 ≤ A) (hb : 1 ≤ b) (h2 : b < P) :
    h μ (A + b) P < h μ (A + P) b := by
  unfold h
  rw [show A + P + b = A + b + P by ring]
  apply mul_lt_mul_of_pos_right _ (V_pos hμ (by linarith))
  rw [abs_of_pos (by linarith : 0 < A + P - b), abs_lt]
  constructor <;> linarith

lemma X1 (hμ : 0 < μ) {A b P : ℝ} (hA : 1 ≤ A) (h1 : A ≤ b) (h2 : b < P) :
    h μ A b + h μ (A + b) P < h μ A P + h μ (A + P) b := by
  have e1 := h_mono hμ hA h1 h2.le
  have e2 := X_root hμ hA (hA.trans h1) h2
  linarith

/-- the smallest size has weight at most `1/(x-1)`, the others have exactly this weight -/
lemma h_le_mid {a b : ℝ} : h μ a b ≤ TreeBalMid.h 1 a b := by
  unfold h TreeBalMid.h
  rw [div_eq_mul_one_div]
  exact mul_le_mul_of_nonneg_left (V_le_inv _ _) (abs_nonneg _)

lemma h_eq_mid {a b : ℝ} (hx : 1 < a + b) (c : 1 ≤ μ * (a + b - 1)) :
    h μ a b = TreeBalMid.h 1 a b := by
  unfold h TreeBalMid.h
  rw [V_hi hx c, mul_one_div]

lemma up (hμ : 0 < μ) {x y : ℝ} (c : 1 ≤ μ * (x - 1)) (h : x ≤ y) : 1 ≤ μ * (y - 1) :=
  c.trans (mul_le_mul_of_nonneg_left (by linarith) hμ.le)

lemma X2 (hμ : 0 < μ) {A b P : ℝ} (hb : 1 ≤ b) (h1 : b < A) (h2 : A < P) (h3 : P ≤ 2 * A) :
    h μ A b + h μ (A + b) P < h μ A P + h μ (A + P) b := by
  rcases le_total 1 (μ * (A + P - 1)) with c | c
  · have m := TreeBalMid.X2 (θ := 1) (by norm_num) hb hb h1 h2 h3
    have e := h_le_mid (μ := μ) (a := A) (b := b)
    rw [h_eq_mid (by linarith) c, h_eq_mid (a := A + P) (by linarith) (up hμ c (by linarith)),
      h_eq_mid (a := A + b) (by linarith) (up hμ c (by linarith))]
    linarith
  · have v1 : V μ (A + b) = μ :=
      V_lo (by linarith) ((mul_le_mul_of_nonneg_left (by linarith) hμ.le).trans c)
    have v2 := V_lo (μ := μ) (x := A + P) (by linarith) c
    rw [h_of_le h1.le, h_of_ge h2.le, h_of_le (by linarith : b ≤ A + P), v1, v2,
      show A + P + b = A + b + P by ring]
    have vT := V_pos hμ (x := A + b + P) (by linarith)
    have low : ∀ c : ℝ, 0 < c → 0 < (P + b - 2 * A) + c →
        0 < (P + b - 2 * A) * (A + b + P - 1) + c * (A + P - 1) →
        0 < (P + b - 2 * A) * μ + c * V μ (A + b + P) := by
      intro c0 hc p1 p2
      rcases le_total (μ * (A + b + P - 1)) 1 with d | d
      · rw [V_lo (by linarith) d, ← add_mul]; exact mul_pos p1 hμ
      · rcases le_or_gt 0 (P + b - 2 * A) with s | s
        · have := mul_nonneg s hμ.le; have := mul_pos hc vT; linarith
        · rw [V_hi (by linarith) d]
          have t2 : 0 < A + P - 1 := by linarith
          have t3 : 0 < A + b + P - 1 := by linarith
          have a1 : μ ≤ 1 / (A + P - 1) := by rw [le_div_iff₀ t2]; exact c
          have a2 := mul_le_mul_of_nonpos_left a1 s.le
          have a3 : 0 < (P + b - 2 * A) * (1 / (A + P - 1)) + c0 * (1 / (A + b + P - 1)) := by
            rw [mul_one_div, mul_one_div, div_add_div _ _ t2.ne' t3.ne']
            exact div_pos (by linarith) (mul_pos t2 t3)
          linarith
    rcases le_total P (A + b) with h4 | h4
    · rw [h_of_le h4]
      have := low (2 * (P - b)) (by linarith) (by linarith) (by
        nlinarith [mul_pos (sub_pos.2 h2) (by linarith : (0:ℝ) < A + P - 1),
          mul_nonneg (by linarith : (0:ℝ) ≤ P - b) (by linarith : (0:ℝ) ≤ A - b),
          mul_nonneg (by linarith : (0:ℝ) ≤ P - b) (by linarith : (0:ℝ) ≤ P - 1)])
      linarith
    · rw [h_of_ge h4]
      have := low (2 * A) (by linarith) (by linarith) (by
        nlinarith [mul_nonneg (by linarith : (0:ℝ) ≤ A - b) (by linarith : (0:ℝ) ≤ P - 1),
          mul_pos (by linarith : (0:ℝ) < b) (by linarith : (0:ℝ) < P),
          mul_pos (by linarith : (0:ℝ) < P) (by linarith : (0:ℝ) < A + P - 1)])
      linarith

/-- `P < A`, `μ ≤ 1/(A+P-1)`, every `b ≥ 1` -/
lemma X3_lo (hμ : 0 < μ) {A b P : ℝ} (hb : 1 ≤ b) (h1 : b < P) (h2 : P < A)
    (c : μ * (A + P - 1) ≤ 1) :
    h μ A b + h μ (A + b) P < h μ A P + h μ (A + P) b := by
  have v1 : V μ (A + b) = μ :=
    V_lo (by linarith) ((mul_le_mul_of_nonneg_left (by linarith) hμ.le).trans c)
  have v2 := V_lo (μ := μ) (x := A + P) (by linarith) c
  rw [h_of_le (by linarith : b ≤ A), h_of_le h2.le, h_of_le (by linarith : b ≤ A + P),
    h_of_le (by linarith : P ≤ A + b), v1, v2, show A + P + b = A + b + P by ring]
  have : μ < 2 * V μ (A + b + P) := by
    rcases le_total (μ * (A + b + P - 1)) 1 with d | d
    · rw [V_lo (by linarith) d]; linarith
    · rw [V_hi (by linarith) d, mul_one_div, lt_div_iff₀ (by linarith)]
      have := mul_lt_mul_of_pos_left (by linarith : A + b + P - 1 < 2 * (A + P - 1)) hμ
      linarith
  have := mul_pos (sub_pos.2 h1) (sub_pos.2 this)
  linarith

lemma X3 (hμ : 0 < μ) {A b P : ℝ} (hb : 2 ≤ b) (h1 : b < P) (h2 : P < A) (h3 : A < 2 * P) :
    h μ A b + h μ (A + b) P < h μ A P + h μ (A + P) b := by
  rcases le_total 1 (μ * (A + P - 1)) with c | c
  · have m := TreeBalMid.X3_id (θ := 1) h2 h1 (by linarith) (by linarith)
    have : 0 < (P - b) * (2 * P * b - 1 * (A + P + b) + 1 ^ 2)
        / ((A + P - 1) * (A + b - 1) * (A + P + b - 1)) := by
      apply div_pos
      · apply mul_pos (by linarith)
        nlinarith [mul_nonneg (by linarith : (0:ℝ) ≤ P - 1) (by linarith : (0:ℝ) ≤ b - 2)]
      · exact mul_pos (mul_pos (by linarith) (by linarith)) (by linarith)
    have e := h_le_mid (μ := μ) (a := A) (b := b)
    rw [h_eq_mid (by linarith) c, h_eq_mid (a := A + P) (by linarith) (up hμ c (by linarith)),
      h_eq_mid (a := A + b) (by linarith) (up hμ c (by linarith))]
    linarith
  · exact X3_lo hμ (by linarith) h1 h2 c

/-- L with an extra tree of size `P`. -/
lemma PL (hμ : 0 < μ) {A P : ℝ} (hP : 1 ≤ P) (h1 : P < A) (h2 : A < 2 * P) :
    h μ A (2 * P) < h μ A P + h μ (A + P) P := by
  rw [h_of_ge h2.le, h_of_le h1.le, h_of_le (by linarith : P ≤ A + P),
    show A + P + P = A + 2 * P by ring]
  have := mul_pos (sub_pos.2 h1) (V_pos hμ (x := A + 2 * P) (by linarith))
  have := mul_pos (sub_pos.2 h1) (V_pos hμ (x := A + P) (by linarith))
  linarith

/-! ### C2 -/

lemma C2a (hμ : 0 < μ) {A B P : ℝ} (hP : 1 ≤ P) (h1 : P < B) (h2 : B ≤ A) :
    h μ A B + h μ (A + B) (2 * P) ≤ h μ A P + h μ B P + h μ (A + P) (B + P) ∧
    (Sc μ (A + B + 2 * P) →
      h μ A B + h μ (A + B) (2 * P) < h μ A P + h μ B P + h μ (A + P) (B + P)) := by
  rw [h_of_le h2, h_of_le (by linarith : 2 * P ≤ A + B), h_of_le (by linarith : P ≤ A),
    h_of_le h1.le, h_of_le (by linarith : B + P ≤ A + P),
    show A + P + (B + P) = A + B + 2 * P by ring]
  have a1 := mul_le_mul_of_nonneg_left
    (V_anti (μ := μ) (x := A + P) (y := A + B) (by linarith) (by linarith)) (by linarith : 0 ≤ A - P)
  have a2 := mul_le_mul_of_nonneg_left
    (V_anti (μ := μ) (x := B + P) (y := A + B) (by linarith) (by linarith)) (by linarith : 0 ≤ B - P)
  have a3 := V_anti (μ := μ) (x := A + B) (y := A + B + 2 * P) (by linarith) (by linarith)
  constructor
  · have := mul_nonneg (sub_nonneg.2 h1.le) (sub_nonneg.2 a3); linarith
  · intro H
    have b1 := H.eq hμ (x := A + B) (by linarith) (by linarith)
    have b2 := H.lt (by linarith)
    have := mul_pos (sub_pos.2 h1) (sub_pos.2 (b2.trans_eq b1.symm)); linarith

lemma C2b (hμ : 0 < μ) {A B P : ℝ} (hB : 1 ≤ B) (h1 : B < P) (h2 : P < A)
    (h4 : B + 2 ≤ A) :
    h μ A B + h μ (A + B) (2 * P) < h μ A P + h μ B P + h μ (A + P) (B + P) := by
  have vT := V_pos hμ (x := A + B + 2 * P) (by linarith)
  -- the root
  obtain ⟨e, he, e1, e2⟩ : ∃ e : ℝ, h μ (A + P) (B + P) - h μ (A + B) (2 * P)
      = 2 * e * V μ (A + B + 2 * P) ∧ 0 < e ∧ (e = P - B ∨ e = A - P) := by
    rw [h_of_le (by linarith : B + P ≤ A + P), show A + P + (B + P) = A + B + 2 * P by ring]
    rcases le_total (A + B) (2 * P) with d | d
    · exact ⟨A - P, by rw [h_of_ge d]; ring, by linarith, Or.inr rfl⟩
    · exact ⟨P - B, by rw [h_of_le d]; ring, by linarith, Or.inl rfl⟩
  suffices H : 0 < (P - B) * V μ (B + P) + (A - P) * V μ (A + P) - (A - B) * V μ (A + B)
      + 2 * e * V μ (A + B + 2 * P) by
    rw [h_of_le (by linarith : B ≤ A), h_of_le h2.le, h_of_ge h1.le]; linarith
  have eT := mul_pos e1 vT
  rcases le_total 1 (μ * (A + B - 1)) with c | c
  · have a1 := mul_le_mul_of_nonneg_left
      (V_anti (μ := μ) (x := B + P) (y := A + B) (by linarith) (by linarith))
      (by linarith : 0 ≤ P - B)
    have t2 : 0 < A + B - 1 := by linarith
    have t3 : 0 < A + P - 1 := by linarith
    have t4 : 0 < A + B + 2 * P - 1 := by linarith
    have k : (A - P) * V μ (A + B) - (A - P) * V μ (A + P) < 2 * e * V μ (A + B + 2 * P) := by
      rw [V_hi (by linarith) c, V_hi (by linarith) (up hμ c (by linarith)),
        V_hi (by linarith) (up hμ c (by linarith)), ← mul_sub, div_sub_div _ _ t2.ne' t3.ne',
        ← mul_div_assoc, mul_one_div, div_lt_div_iff₀ (mul_pos t2 t3) t4]
      have m1 : (A - P) * (P - B) ≤ e * (A + B - 1) := by
        rcases e2 with e2 | e2 <;> rw [e2]
        · rw [mul_comm]; exact mul_le_mul_of_nonneg_left (by linarith) (by linarith)
        · exact mul_le_mul_of_nonneg_left (by linarith) (by linarith)
      have m2 : (A - P) * (P - B) * (A + B + 2 * P - 1)
          ≤ e * (A + B - 1) * (A + B + 2 * P - 1) := mul_le_mul_of_nonneg_right m1 t4.le
      have m3 : e * (A + B - 1) * (A + B + 2 * P - 1) < e * (A + B - 1) * (2 * (A + P - 1)) :=
        mul_lt_mul_of_pos_left (by linarith) (mul_pos e1 t2)
      nlinarith
    linarith
  · have v2 := V_lo (μ := μ) (x := A + B) (by linarith) c
    have v1 : V μ (B + P) = μ :=
      V_lo (by linarith) ((mul_le_mul_of_nonneg_left (by linarith) hμ.le).trans c)
    rw [v1, v2]
    -- `t3 ≤ μ ≤ t2`
    rcases le_total 1 (μ * (A + P - 1)) with d | d
    · have t2 : 0 < A + B - 1 := by linarith
      have t3 : 0 < A + P - 1 := by linarith
      have t4 : 0 < A + B + 2 * P - 1 := by linarith
      have a1 : μ ≤ 1 / (A + B - 1) := by rw [le_div_iff₀ t2]; exact c
      have k : (A - P) * (1 / (A + B - 1)) - (A - P) * V μ (A + P)
          < 2 * e * V μ (A + B + 2 * P) := by
        rw [V_hi (by linarith) d, V_hi (by linarith) (up hμ d (by linarith)), ← mul_sub,
          div_sub_div _ _ t2.ne' t3.ne', ← mul_div_assoc, mul_one_div,
          div_lt_div_iff₀ (mul_pos t2 t3) t4]
        have m1 : (A - P) * (P - B) ≤ e * (A + B - 1) := by
          rcases e2 with e2 | e2 <;> rw [e2]
          · rw [mul_comm]; exact mul_le_mul_of_nonneg_left (by linarith) (by linarith)
          · exact mul_le_mul_of_nonneg_left (by linarith) (by linarith)
        have m2 : (A - P) * (P - B) * (A + B + 2 * P - 1)
            ≤ e * (A + B - 1) * (A + B + 2 * P - 1) := mul_le_mul_of_nonneg_right m1 t4.le
        have m3 : e * (A + B - 1) * (A + B + 2 * P - 1) < e * (A + B - 1) * (2 * (A + P - 1)) :=
          mul_lt_mul_of_pos_left (by linarith) (mul_pos e1 t2)
        nlinarith
      have := mul_le_mul_of_nonneg_left a1 (by linarith : 0 ≤ A - P)
      linarith
    · rw [V_lo (by linarith) d]; linarith

lemma C2c (hμ : 0 < μ) {A B P : ℝ} (hP : 2 ≤ P) (hB : P ≤ 2 * B) (h1 : B ≤ A) (h2 : A ≤ P - 1) :
    h μ A B + h μ (A + B) (2 * P) ≤ h μ A P + h μ B P + h μ (A + P) (B + P) ∧
    (Sc μ (A + B + 2 * P) →
      h μ A B + h μ (A + B) (2 * P) < h μ A P + h μ B P + h μ (A + P) (B + P)) := by
  rcases le_total 1 (μ * (B + P - 1)) with c | c
  · have m := TreeBalMid.C2c (θ := 1) (by norm_num) hP hB h1 h2
    have e := h_le_mid (μ := μ) (a := A) (b := B)
    have : h μ A B + h μ (A + B) (2 * P) < h μ A P + h μ B P + h μ (A + P) (B + P) := by
      rw [h_eq_mid (by linarith) c, h_eq_mid (a := A) (b := P) (by linarith) (up hμ c (by linarith)),
        h_eq_mid (a := A + B) (by linarith) (up hμ c (by linarith)),
        h_eq_mid (a := A + P) (by linarith) (up hμ c (by linarith))]
      linarith
    exact ⟨this.le, fun _ => this⟩
  · have v2 := V_lo (μ := μ) (x := B + P) (by linarith) c
    have v1 := V_le_mu μ (A + B)
    rw [h_of_le h1, h_of_ge (by linarith : A + B ≤ 2 * P), h_of_ge (by linarith : A ≤ P),
      h_of_ge (by linarith : B ≤ P), h_of_le (by linarith : B + P ≤ A + P),
      show A + P + (B + P) = A + B + 2 * P by ring, v2]
    have a1 := mul_le_mul_of_nonneg_left v1 (sub_nonneg.2 h1)
    have a3 := V_anti (μ := μ) (x := A + P) (y := A + B + 2 * P) (by linarith) (by linarith)
    have a4 := V_le_mu μ (A + B + 2 * P)
    constructor
    · have := mul_nonneg (by linarith : 0 ≤ P - A)
        (by linarith : 0 ≤ μ + V μ (A + P) - 2 * V μ (A + B + 2 * P))
      linarith
    · intro H
      have b2 := H.lt (by linarith)
      have := mul_pos (by linarith : 0 < P - A)
        (by linarith : 0 < μ + V μ (A + P) - 2 * V μ (A + B + 2 * P))
      linarith

/-! ### C3 -/

/-- H against L, `A + B ≤ 3Q`. -/
lemma C3a (hμ : 0 < μ) {A B Q : ℝ} (hQ : 2 ≤ Q) (h1 : Q ≤ A) (h2 : A < 2 * Q) (h3 : Q < B)
    (h4 : B < 2 * Q) (h5 : A + B ≤ 3 * Q) :
    h μ A B + h μ (A + B - Q) (2 * Q) + h μ (A + B - Q + 2 * Q) (2 * Q)
      ≤ h μ A (2 * Q) + h μ B Q + h μ (A + 2 * Q) (B + Q) + h μ (A + B - Q) Q ∧
    (Sc μ (A + B + 3 * Q) →
      h μ A B + h μ (A + B - Q) (2 * Q) + h μ (A + B - Q + 2 * Q) (2 * Q)
      < h μ A (2 * Q) + h μ B Q + h μ (A + 2 * Q) (B + Q) + h μ (A + B - Q) Q) := by
  have r1 : h μ A B ≤ h μ (A + B - Q) Q := by
    unfold h
    rw [show A + B - Q + Q = A + B by ring]
    apply mul_le_mul_of_nonneg_right _ (V_pos hμ (by linarith)).le
    rw [abs_of_nonneg (by linarith : 0 ≤ A + B - Q - Q), abs_le]
    constructor <;> linarith
  rw [h_of_ge (by linarith : A + B - Q ≤ 2 * Q), h_of_le (by linarith : 2 * Q ≤ A + B - Q + 2 * Q),
    h_of_ge h2.le, h_of_le h3.le, h_of_le (by linarith : B + Q ≤ A + 2 * Q),
    show A + B - Q + 2 * Q + 2 * Q = A + B + 3 * Q by ring,
    show A + 2 * Q + (B + Q) = A + B + 3 * Q by ring,
    show A + B - Q + 2 * Q = A + B + Q by ring]
  have a1 := V_anti (μ := μ) (x := A + 2 * Q) (y := A + B + Q) (by linarith) (by linarith)
  have a2 := V_anti (μ := μ) (x := A + B + Q) (y := A + B + 3 * Q) (by linarith) (by linarith)
  have a3 := V_anti (μ := μ) (x := B + Q) (y := A + B + 3 * Q) (by linarith) (by linarith)
  have b1 := mul_le_mul_of_nonneg_left a1 (by linarith : 0 ≤ 2 * Q - A)
  have b2 := mul_le_mul_of_nonneg_left a2 (by linarith : 0 ≤ B - Q)
  constructor
  · have := mul_nonneg (by linarith : 0 ≤ B - Q) (sub_nonneg.2 a3); linarith
  · intro H
    have b3 := H.eq hμ (x := B + Q) (by linarith) (by linarith)
    have b4 := H.lt (by linarith)
    have := mul_pos (by linarith : 0 < B - Q) (sub_pos.2 (b4.trans_eq b3.symm)); linarith

/-- H against L, `A + B ≥ 3Q`. -/
lemma C3b (hμ : 0 < μ) {A B Q : ℝ} (hQ : 2 ≤ Q) (h1 : Q ≤ A) (h2 : A < 2 * Q) (h3 : Q < B)
    (h4 : B < 2 * Q) (h5 : 3 * Q ≤ A + B) :
    h μ A B + h μ (A + B - 2 * Q) Q + h μ (A + B - 2 * Q + Q) (4 * Q)
      ≤ h μ A (2 * Q) + h μ B Q + h μ (A + 2 * Q) (B + Q) + h μ (A + B - 2 * Q) (2 * Q) ∧
    (Sc μ (A + B + 3 * Q) →
      h μ A B + h μ (A + B - 2 * Q) Q + h μ (A + B - 2 * Q + Q) (4 * Q)
      < h μ A (2 * Q) + h μ B Q + h μ (A + 2 * Q) (B + Q) + h μ (A + B - 2 * Q) (2 * Q)) := by
  rcases le_total 1 (μ * (B + Q - 1)) with c | c
  · have m := TreeBalMid.C3b (θ := 1) (by norm_num) hQ h1 h2 h3 h4 h5
    have e := h_le_mid (μ := μ) (a := A + B - 2 * Q) (b := Q)
    have : h μ A B + h μ (A + B - 2 * Q) Q + h μ (A + B - 2 * Q + Q) (4 * Q)
        < h μ A (2 * Q) + h μ B Q + h μ (A + 2 * Q) (B + Q) + h μ (A + B - 2 * Q) (2 * Q) := by
      rw [h_eq_mid (a := B) (by linarith) c,
        h_eq_mid (a := A) (b := B) (by linarith) (up hμ c (by linarith)),
        h_eq_mid (a := A + B - 2 * Q + Q) (by linarith) (up hμ c (by linarith)),
        h_eq_mid (a := A) (b := 2 * Q) (by linarith) (up hμ c (by linarith)),
        h_eq_mid (a := A + 2 * Q) (by linarith) (up hμ c (by linarith)),
        h_eq_mid (a := A + B - 2 * Q) (b := 2 * Q) (by linarith) (up hμ c (by linarith))]
      linarith
    exact ⟨this.le, fun _ => this⟩
  · have r1 : h μ A B ≤ h μ (A + B - 2 * Q) (2 * Q) := by
      unfold h
      rw [show A + B - 2 * Q + 2 * Q = A + B by ring]
      apply mul_le_mul_of_nonneg_right _ (V_pos hμ (by linarith)).le
      rw [abs_of_nonpos (by linarith : A + B - 2 * Q - 2 * Q ≤ 0), abs_le]
      constructor <;> linarith
    have v2 := V_lo (μ := μ) (x := B + Q) (by linarith) c
    have v1 := V_le_mu μ (A + B - Q)
    rw [h_of_le (by linarith : Q ≤ A + B - 2 * Q), h_of_ge (by linarith : A + B - 2 * Q + Q ≤ 4 * Q),
      h_of_ge h2.le, h_of_le h3.le, h_of_le (by linarith : B + Q ≤ A + 2 * Q),
      show A + B - 2 * Q + Q + 4 * Q = A + B + 3 * Q by ring,
      show A + 2 * Q + (B + Q) = A + B + 3 * Q by ring,
      show A + B - 2 * Q + Q = A + B - Q by ring, v2]
    have a1 := mul_le_mul_of_nonneg_left v1 (by linarith : 0 ≤ A + B - 3 * Q)
    have a3 := V_anti (μ := μ) (x := A + 2 * Q) (y := A + B + 3 * Q) (by linarith) (by linarith)
    have a4 := V_le_mu μ (A + B + 3 * Q)
    constructor
    · have := mul_nonneg (by linarith : 0 ≤ 2 * Q - A)
        (by linarith : 0 ≤ μ + V μ (A + 2 * Q) - 2 * V μ (A + B + 3 * Q))
      linarith
    · intro H
      have b2 := H.lt (by linarith)
      have := mul_pos (by linarith : 0 < 2 * Q - A)
        (by linarith : 0 < μ + V μ (A + 2 * Q) - 2 * V μ (A + B + 3 * Q))
      linarith

/-! ### C4 -/

/-- L against L with `P = 2Q`, `a = 4Q + r`, `b = 2Q + r'`, `r ≥ Q`. -/
lemma C4a (hμ : 0 < μ) {r b Q : ℝ} (hQ : 2 ≤ Q) (h1 : Q ≤ r) (h2 : r < 2 * Q) (h3 : 2 * Q < b)
    (h4 : b < 3 * Q) :
    h μ r b + h μ (r + b) (4 * Q)
      < h μ r (2 * Q) + h μ (2 * Q + r) (2 * Q) + h μ (4 * Q + r) b := by
  have vT := V_pos hμ (x := r + b + 4 * Q) (by linarith)
  have root : h μ (r + b) (4 * Q) + 2 * Q * V μ (r + b + 4 * Q) ≤ h μ (4 * Q + r) b := by
    rw [h_of_le (by linarith : b ≤ 4 * Q + r), show 4 * Q + r + b = r + b + 4 * Q by ring]
    rcases le_total (r + b) (4 * Q) with d | d
    · rw [h_of_ge d, ← add_mul]; exact mul_le_mul_of_nonneg_right (by linarith) vT.le
    · rw [h_of_le d, ← add_mul]; exact mul_le_mul_of_nonneg_right (by linarith) vT.le
  rw [h_of_ge (by linarith : r ≤ b), h_of_ge h2.le, h_of_le (by linarith : 2 * Q ≤ 2 * Q + r),
    show 2 * Q + r + 2 * Q = 4 * Q + r by ring]
  suffices H : 0 < (2 * Q - r) * V μ (r + 2 * Q) + r * V μ (4 * Q + r) - (b - r) * V μ (r + b)
      + 2 * Q * V μ (r + b + 4 * Q) by linarith
  have a1 := mul_le_mul_of_nonneg_left
    (V_anti (μ := μ) (x := r + 2 * Q) (y := r + b) (by linarith) (by linarith))
    (by linarith : 0 ≤ 2 * Q - r)
  have qT := mul_pos (by linarith : 0 < 2 * Q) vT
  suffices H : (b - 2 * Q) * V μ (r + b) < r * V μ (4 * Q + r) + 2 * Q * V μ (r + b + 4 * Q) by
    linarith
  rcases le_total 1 (μ * (4 * Q + r - 1)) with c | c
  · rw [V_hi (x := 4 * Q + r) (by linarith) c,
      V_hi (x := r + b + 4 * Q) (by linarith) (up hμ c (by linarith))]
    refine (mul_le_mul_of_nonneg_left (V_le_inv μ _) (by linarith)).trans_lt ?_
    have k1 : (b - 2 * Q) * (1 / (r + b - 1)) < 2 / 5 := by
      rw [mul_one_div, div_lt_div_iff₀ (by linarith) (by norm_num)]; linarith
    have k2 : 1 / 5 < r * (1 / (4 * Q + r - 1)) := by
      rw [mul_one_div, div_lt_div_iff₀ (by norm_num) (by linarith)]; linarith
    have k3 : 2 / 9 < 2 * Q * (1 / (r + b + 4 * Q - 1)) := by
      rw [mul_one_div, div_lt_div_iff₀ (by norm_num) (by linarith)]; linarith
    linarith
  · rw [V_lo (x := 4 * Q + r) (by linarith) c]
    have := mul_le_mul_of_nonneg_left (V_le_mu μ (r + b)) (by linarith : 0 ≤ b - 2 * Q)
    have := mul_le_mul_of_nonneg_right (by linarith : b - 2 * Q ≤ r) hμ.le
    linarith

/-- L against L, `r < Q`; here `x = Q + r`, `y = Q + r'`. -/
lemma C4b (hμ : 0 < μ) {x y Q : ℝ} (hQ : 2 ≤ Q) (h1 : Q < x) (h3 : Q < y)
    (h4 : y < 2 * Q) :
    h μ x y + h μ (x + y) (4 * Q)
      < h μ x Q + h μ y Q + h μ (x + Q) (2 * Q) + h μ (x + Q + 2 * Q) (y + Q) := by
  have r1 : h μ (x + y) (4 * Q) < h μ (x + Q + 2 * Q) (y + Q) := by
    unfold h
    rw [show x + Q + 2 * Q + (y + Q) = x + y + 4 * Q by ring]
    apply mul_lt_mul_of_pos_right _ (V_pos hμ (by linarith))
    rw [abs_of_pos (by linarith : 0 < x + Q + 2 * Q - (y + Q)), abs_lt]
    constructor <;> linarith
  have r2 : 0 ≤ h μ (x + Q) (2 * Q) := by
    unfold h; exact mul_nonneg (abs_nonneg _) (V_pos hμ (by linarith)).le
  have r3 : h μ x y ≤ h μ x Q + h μ y Q := by
    have e1 := mul_le_mul_of_nonneg_left
      (V_anti (μ := μ) (x := x + Q) (y := x + y) (by linarith) (by linarith))
      (by linarith : 0 ≤ x - Q)
    have e2 := mul_le_mul_of_nonneg_left
      (V_anti (μ := μ) (x := y + Q) (y := x + y) (by linarith) (by linarith))
      (by linarith : 0 ≤ y - Q)
    have e3 : h μ x y ≤ (x - Q + (y - Q)) * V μ (x + y) := by
      unfold h
      apply mul_le_mul_of_nonneg_right _ (V_pos hμ (by linarith)).le
      rw [abs_le]; constructor <;> linarith
    rw [h_of_le h1.le, h_of_le h3.le]
    linarith
  linarith

end TreeBalW
