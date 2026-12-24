import MidFun

/-! The inequality `f (a+b) ≤ f a + f b + h a b` and its equality cases, for `1 < θ < 2`. -/

namespace TreeBalMid

variable {θ : ℝ}

/-- The splits that occur in the optimal tree: one part is `2^s`, the other is `x`; either `x = 1`,
or the split is a GFB split other than `{2^s, 2^s+1}` with `s ≥ 1`. -/
def Good (a b : ℕ) : Prop := ∃ s x : ℕ, ((a = 2 ^ s ∧ b = x) ∨ (a = x ∧ b = 2 ^ s)) ∧
  (x = 1 ∨ (2 ^ s ≤ 2 * x ∧ x ≤ 2 ^ (s + 1) ∧ ¬ (x = 2 ^ s + 1 ∧ 1 ≤ s)))

lemma Good.symm {a b : ℕ} (H : Good a b) : Good b a := by
  obtain ⟨s, x, h1, h2⟩ := H
  exact ⟨s, x, h1.symm.imp And.symm And.symm, h2⟩

def Le (θ : ℝ) (a b : ℕ) : Prop := f θ (a + b) ≤ f θ a + f θ b + h θ a b ∧
  (f θ (a + b) = f θ a + f θ b + h θ a b → Good a b)

lemma Le.symm {a b : ℕ} (H : Le θ a b) : Le θ b a := by
  unfold Le at *
  rw [add_comm b a, h_comm θ b a, add_comm (f θ b)]
  exact ⟨H.1, fun e => (H.2 e).symm⟩

lemma Le.of_lt {a b : ℕ} (H : f θ (a + b) < f θ a + f θ b + h θ a b) : Le θ a b :=
  ⟨H.le, fun e => absurd e H.ne⟩

lemma types {x : ℕ} (hx : 1 ≤ x) : (∃ k, x = 2 ^ k) ∨ (1 < θ ∧ ∃ p, 1 ≤ p ∧ x = 2 ^ p + 1) ∨
    (∃ k r, x = r + 2 ^ (k + 1) ∧ 2 ^ k ≤ r ∧ r < 2 ^ (k + 1) ∧ (1 < θ → 2 ≤ r)) ∨
    (∃ k r, x = 2 ^ k + r + 2 ^ k ∧ 1 ≤ r ∧ r < 2 ^ k ∧ (1 < θ → 2 ≤ r)) := by
  rcases cases_n hx with ⟨k, h⟩ | ⟨k, r, h, h1, h2⟩ | ⟨k, r, h, h1, h2⟩
  · exact Or.inl ⟨k, h⟩
  · have := Nat.two_pow_pos k
    by_cases c : 1 < θ ∧ r = 1
    · right; left; exact ⟨c.1, k + 1, by omega, by rw [h, c.2]⟩
    · right; right; left
      exact ⟨k, r, by omega, h1, h2, fun t => by by_contra; exact c ⟨t, by omega⟩⟩
  · by_cases c : 1 < θ ∧ r = 1
    · right; left; exact ⟨c.1, k + 1, by omega, by rw [h, c.2]⟩
    · right; right; right
      exact ⟨k, r, by rw [h, pow_succ]; ring, h1, h2, fun t => by
        by_contra; exact c ⟨t, by omega⟩⟩

lemma fH {k r : ℕ} (h1 : 2 ^ k ≤ r) (h2 : r ≤ 2 ^ (k + 1)) (h3 : 1 < θ → 2 ≤ r) :
    f θ (r + 2 ^ (k + 1)) = f θ r + h θ r (2 ^ (k + 1) : ℕ) := by
  rw [add_comm]; exact f_H h1 h2 h3

lemma fL {k r : ℕ} (h1 : 1 ≤ r) (h2 : r < 2 ^ k) (h3 : 1 < θ → 2 ≤ r) :
    f θ (2 ^ k + r + 2 ^ k) = f θ (2 ^ k + r) + h θ (2 ^ k + r : ℕ) (2 ^ k : ℕ) := by
  rw [← f_L' h1 h2 h3]; congr 1; rw [pow_succ]; ring

lemma h_nonneg' {a b : ℝ} (hab : θ ≤ a + b) : 0 ≤ h θ a b := by
  unfold h; exact div_nonneg (abs_nonneg _) (by linarith)

/-! ### Bookkeeping -/

lemma comb1 {A P b x : ℕ} (hx : x = A + P) (fx : f θ (A + P) = f θ A + h θ A P)
    (ih : f θ (A + b) ≤ f θ A + f θ b + h θ A b)
    (u : f θ (A + b + P) ≤ f θ (A + b) + h θ (A + b : ℕ) P)
    (E : h θ A b + h θ ((A:ℝ) + b) P < h θ A P + h θ ((A:ℝ) + P) b) :
    f θ (x + b) < f θ x + f θ b + h θ x b := by
  subst hx
  rw [show A + P + b = A + b + P by ring]
  push_cast at u ⊢; linarith

lemma comb2 {A B P a b : ℕ} (ha : a = A + P) (hb : b = B + P)
    (fa : f θ (A + P) = f θ A + h θ A P) (fb : f θ (B + P) = f θ B + h θ B P)
    (ih : f θ (A + B) ≤ f θ A + f θ B + h θ A B)
    (u : f θ (A + B + 2 * P) ≤ f θ (A + B) + h θ (A + B : ℕ) (2 * P : ℕ))
    (E : h θ (A:ℝ) B + h θ ((A:ℝ) + B) (2 * P) < h θ (A:ℝ) P + h θ (B:ℝ) P + h θ ((A:ℝ) + P) (B + P)) :
    f θ (a + b) < f θ a + f θ b + h θ a b := by
  subst ha; subst hb
  rw [show A + P + (B + P) = A + B + 2 * P by ring]
  push_cast at u ⊢; linarith

/-! ### Inequalities special to `1 < θ < 2` -/

/-- `b = 1`. -/
lemma b_one (hθ : 1 < θ ∧ θ < 2) {p r : ℕ} (hr : 1 ≤ r) (hrp : r < 2 ^ p) :
    f θ (2 ^ p + r + 1) < f θ (2 ^ p + r) + f θ 1 + h θ (2 ^ p + r : ℕ) (1 : ℕ) := by
  have g := G hθ.1 hθ.2 _ p r rfl hr hrp
  have P1 : (1:ℝ) ≤ 2 ^ p := one_le_pow₀ (by norm_num)
  have R1 : (1:ℝ) ≤ r := by exact_mod_cast hr
  have m := h1_mono hθ.2 P1 (by linarith : (2:ℝ) ^ p ≤ 2 ^ p + r)
  have : (0:ℝ) < 2 / (2 * 2 ^ p + r + 1 - θ) := div_pos (by norm_num) (by linarith [hθ.2])
  rw [f_one]; push_cast; linarith

lemma G2_end (h1θ : 1 < θ) (h2θ : θ < 2) {r J N : ℝ} (hr : 2 ≤ r) (hJ : r + 2 ≤ J) (hN : J ≤ N) :
    h θ r 2 + 2 / J - 2 / N ≤ h θ (N + r) 2 := by
  have J0 : 0 < J := by linarith
  have N0 : 0 < N := by linarith
  obtain ⟨x, hx⟩ : ∃ x, x = r + 2 - θ := ⟨_, rfl⟩
  have x0 : 0 < x := by linarith
  have xJ : x ≤ J := by linarith
  have xN : 0 < x + N := by linarith
  have e1 : h θ r 2 = 1 - (4 - θ) * (1 / x) := by
    rw [h_of_le hr, ← hx, show r - 2 = x - (4 - θ) by rw [hx]; ring, sub_div, div_self x0.ne',
      mul_one_div]
  have e2 : h θ (N + r) 2 = 1 - (4 - θ) * (1 / (x + N)) := by
    rw [h_of_le (by linarith), show N + r + 2 - θ = x + N by rw [hx]; ring,
      show N + r - 2 = (x + N) - (4 - θ) by rw [hx]; ring, sub_div, div_self xN.ne', mul_one_div]
  have k : 1 / J - 1 / N ≤ 1 / x - 1 / (x + N) := by
    rw [div_sub_div _ _ J0.ne' N0.ne', div_sub_div _ _ x0.ne' xN.ne',
      div_le_div_iff₀ (by positivity) (by positivity)]
    have a1 : x * (x + N) ≤ J * (J + N) := mul_le_mul xJ (by linarith) xN.le J0.le
    have a2 : (N - J) * (x * (x + N)) ≤ (N - J) * (J * (J + N)) :=
      mul_le_mul_of_nonneg_left a1 (by linarith)
    have a3 : 0 ≤ J * J * J := by positivity
    linarith
  have k0 : 0 ≤ 1 / J - 1 / N := by
    have := one_div_le_one_div_of_le J0 hN
    linarith
  have k2 : 2 * (1 / J - 1 / N) ≤ (4 - θ) * (1 / x - 1 / (x + N)) :=
    mul_le_mul (by linarith) k k0 (by linarith)
  rw [e1, e2, show 2 / J = 2 * (1 / J) by ring, show 2 / N = 2 * (1 / N) by ring]
  linarith

/-- type U and one more tree of size `P`; here `1 < θ` is needed. -/
lemma UP (h1θ : 1 < θ) (h2θ : θ < 2) {P : ℝ} (hP : 2 ≤ P) :
    h θ (2 * P) 1 < h θ P 1 + h θ (P + 1) P := by
  rw [h_of_le (by linarith), h_of_le (by linarith), h_of_le (by linarith)]
  have d1 : 0 < P + 1 - θ := by linarith
  have d2 : 0 < 2 * P + 1 - θ := by linarith
  have e : (P - 1) / (P + 1 - θ) - (2 * P - 2) / (2 * P + 1 - θ)
      = (P - 1) * (θ - 1) / ((P + 1 - θ) * (2 * P + 1 - θ)) := by
    rw [div_sub_div _ _ d1.ne' d2.ne']; congr 1; ring
  have p : 0 < (P - 1) * (θ - 1) / ((P + 1 - θ) * (2 * P + 1 - θ)) :=
    div_pos (mul_pos (by linarith) (by linarith)) (by positivity)
  have e2 : (2 * P - 1) / (2 * P + 1 - θ) = (2 * P - 2) / (2 * P + 1 - θ) + 1 / (2 * P + 1 - θ) := by
    rw [← add_div]; congr 1; ring
  rw [show P + 1 - P = 1 by ring, show P + 1 + P - θ = 2 * P + 1 - θ by ring]
  linarith

lemma C6_real (h1θ : 1 < θ) (h2θ : θ < 2) {A P : ℝ} (hP : 4 ≤ P) (h1 : P < A) :
    h θ A 1 < h θ P 1 + h θ A P := by
  rw [h_of_le (by linarith), h_of_le (by linarith), h_of_le h1.le]
  have d1 : 0 < P + 1 - θ := by linarith
  have d2 : 0 < A + 1 - θ := by linarith
  have d3 : 0 < A + P - θ := by linarith
  have e : (A - 1) / (A + 1 - θ) - (P - 1) / (P + 1 - θ)
      = (A - P) * (2 - θ) / ((A + 1 - θ) * (P + 1 - θ)) := by
    rw [div_sub_div _ _ d2.ne' d1.ne']; congr 1; ring
  have k : (A - P) * (2 - θ) / ((A + 1 - θ) * (P + 1 - θ)) < (A - P) / (A + P - θ) := by
    rw [div_lt_div_iff₀ (by positivity) d3, mul_assoc]
    apply mul_lt_mul_of_pos_left _ (by linarith)
    have a1 : (A - 1) * 3 ≤ (A + 1 - θ) * (P + 1 - θ) :=
      mul_le_mul (by linarith) (by linarith) (by norm_num) d2.le
    have a2 : (2 - θ) * (A + P - θ) ≤ 1 * (A + P - θ) :=
      mul_le_mul_of_nonneg_right (by linarith) d3.le
    linarith
  linarith

/-! ### `b < P` -/

section
variable {n : ℕ} (hθ : 1 < θ ∧ θ < 2)
  (IH : ∀ a b, 1 ≤ a → 1 ≤ b → a + b < n → f θ (a + b) ≤ f θ a + f θ b + h θ a b)

lemma le_two_of (hθ : 1 < θ ∧ θ < 2) : θ ≤ 2 := hθ.2.le

include hθ IH in
lemma C1U {p b : ℕ} (hp : 1 ≤ p) (hb : 1 ≤ b) (hbP : b < 2 ^ p)
    (hn : 2 ^ p + 1 + b = n)
    (u : f θ (1 + b + 2 ^ p) ≤ f θ (1 + b) + h θ (1 + b : ℕ) (2 ^ p : ℕ)) :
    f θ (2 ^ p + 1 + b) < f θ (2 ^ p + 1) + f θ b + h θ (2 ^ p + 1 : ℕ) b := by
  rcases hb.eq_or_lt with h1 | h1
  · subst h1
    exact b_one hθ le_rfl hbP
  · have b2 : (2:ℝ) ≤ b := by exact_mod_cast h1
    have bP : (b:ℝ) < 2 ^ p := by exact_mod_cast hbP
    apply comb1 (A := 1) (P := 2 ^ p) (add_comm _ _) _ (IH 1 b le_rfl hb (by omega)) u
    · push_cast
      exact X1 hθ.2.le le_rfl (by linarith) bP (by linarith [hθ.2])
    · rw [f_one, add_comm, f_U hθ.1 hp, h_comm]; push_cast; ring

include hθ IH in
lemma C1H {k r b : ℕ} (h1 : 2 ^ k ≤ r) (h2 : r < 2 ^ (k + 1)) (h3 : 1 < θ → 2 ≤ r)
    (hb : 1 ≤ b) (hbP : b < 2 ^ (k + 1)) (hn : r + 2 ^ (k + 1) + b = n)
    (u : f θ (r + b + 2 ^ (k + 1)) ≤ f θ (r + b) + h θ (r + b : ℕ) (2 ^ (k + 1) : ℕ)) :
    f θ (r + 2 ^ (k + 1) + b) < f θ (r + 2 ^ (k + 1)) + f θ b + h θ (r + 2 ^ (k + 1) : ℕ) b := by
  have hθ2 := le_two_of hθ
  have hr : 1 ≤ r := le_trans (Nat.two_pow_pos k) h1
  have pk := Nat.two_pow_pos k
  have R1 : (1:ℝ) ≤ r := by exact_mod_cast hr
  have B1 : (1:ℝ) ≤ b := by exact_mod_cast hb
  have R2 : (r:ℝ) < 2 ^ (k + 1) := by exact_mod_cast h2
  have B2 : (b:ℝ) < 2 ^ (k + 1) := by exact_mod_cast hbP
  rcases hb.eq_or_lt with c | c
  · subst c
    have g := b_one hθ (p := k + 1) hr h2
    rwa [add_comm (2 ^ (k + 1)) r] at g
  have b2 : (2:ℝ) ≤ b := by exact_mod_cast c
  have hbθ : θ ≤ b := by linarith
  apply comb1 rfl (fH h1 h2.le h3) (IH r b hr hb (by omega)) u
  push_cast
  rcases le_or_gt r b with h4 | h4
  · exact X1 hθ2 R1 (by exact_mod_cast h4) B2 (by linarith)
  · refine X2 hθ2 B1 hbθ (by exact_mod_cast h4) R2 ?_
    exact_mod_cast (by rw [pow_succ]; omega : 2 ^ (k + 1) ≤ 2 * r)

/-- strict inequality for a type L tree and one more tree of size `P`. -/
lemma PL_lt (hθ : 1 < θ ∧ θ < 2) {k r : ℕ} (h1 : 1 ≤ r) (h2 : r < 2 ^ k) (h3 : 1 < θ → 2 ≤ r) :
    f θ (2 ^ k + r + 2 ^ k + 2 ^ k)
      < f θ (2 ^ k + r + 2 ^ k) + h θ (2 ^ k + r + 2 ^ k : ℕ) (2 ^ k : ℕ) := by
  have e : 2 ^ k + r + 2 ^ k + 2 ^ k = 2 ^ k + r + 2 ^ (k + 1) := by rw [pow_succ]; ring
  have K1 : (1:ℝ) ≤ 2 ^ k := one_le_pow₀ (by norm_num)
  have R1 : (1:ℝ) ≤ r := by exact_mod_cast h1
  have R2 : (r:ℝ) < 2 ^ k := by exact_mod_cast h2
  rw [e, fH (by omega) (by rw [pow_succ]; omega) (fun t => by have := h3 t; omega), fL h1 h2 h3]
  have := PL (le_two_of hθ) (A := 2 ^ k + r) (P := 2 ^ k) K1 (by linarith) (by linarith)
  push_cast
  rw [show (2:ℝ) ^ (k + 1) = 2 * 2 ^ k by ring]
  linarith

include hθ IH in
lemma C1L {k r b : ℕ} (h1 : 1 ≤ r) (h2 : r < 2 ^ k) (h3 : 1 < θ → 2 ≤ r)
    (hb : 1 ≤ b) (hbP : b < 2 ^ k) (hn : 2 ^ k + r + 2 ^ k + b = n)
    (u : f θ (2 ^ k + r + b + 2 ^ k) ≤ f θ (2 ^ k + r + b) + h θ (2 ^ k + r + b : ℕ) (2 ^ k : ℕ)) :
    f θ (2 ^ k + r + 2 ^ k + b)
      < f θ (2 ^ k + r + 2 ^ k) + f θ b + h θ (2 ^ k + r + 2 ^ k : ℕ) b := by
  have hθ2 := le_two_of hθ
  have R1 : (1:ℝ) ≤ r := by exact_mod_cast h1
  have R2 : (r:ℝ) + 1 ≤ 2 ^ k := by exact_mod_cast h2
  have B1 : (1:ℝ) ≤ b := by exact_mod_cast hb
  have B2 : (b:ℝ) + 1 ≤ 2 ^ k := by exact_mod_cast hbP
  have e : 2 ^ k + r + 2 ^ k = 2 ^ (k + 1) + r := by rw [pow_succ]; ring
  have ih := IH (2 ^ k + r) b (by omega) hb (by omega)
  -- the generic argument
  have gen : 0 < 2 * (2:ℝ) ^ k * b - θ * (2 ^ k + r + 2 ^ k + b) + θ ^ 2 →
      f θ (2 ^ k + r + 2 ^ k + b)
      < f θ (2 ^ k + r + 2 ^ k) + f θ b + h θ (2 ^ k + r + 2 ^ k : ℕ) b := by
    intro hpos
    apply comb1 rfl (fL h1 h2 h3) ih u
    push_cast
    have dd : 0 < (2:ℝ) ^ k + r + b - θ := by linarith
    have id := X3_id (θ := θ) (A := 2 ^ k + r) (b := b) (P := 2 ^ k) (by linarith) (by linarith)
      (by linarith) dd
    have : 0 < ((2:ℝ) ^ k - b) * (2 * 2 ^ k * b - θ * (2 ^ k + r + 2 ^ k + b) + θ ^ 2)
        / ((2 ^ k + r + 2 ^ k - θ) * (2 ^ k + r + b - θ) * (2 ^ k + r + 2 ^ k + b - θ)) := by
      apply div_pos (mul_pos (by linarith) hpos)
      exact mul_pos (mul_pos (by linarith) dd) (by linarith)
    linarith
  have r2 := h3 hθ.1
  have R3 : (2:ℝ) ≤ r := by exact_mod_cast r2
  obtain ⟨h1θ, h2θ⟩ := hθ
  have hc : b = 1 ∨ b = 2 ∨ 3 ≤ b := by omega
  rcases hc with c | c | c
  · subst c
    rw [e]
    exact b_one ⟨h1θ, h2θ⟩ h1 (by rw [pow_succ]; omega)
  · subst c
    rw [e, f_two]
    have hN : (2:ℝ) ^ (k + 1) = 2 * 2 ^ k := by ring
    have l1 : 2 ^ Nat.log 2 r ≤ r := Nat.pow_log_le_self 2 (by omega)
    have l2 : r < 2 ^ (Nat.log 2 r + 1) := Nat.lt_pow_succ_log_self (by norm_num) r
    generalize Nat.log 2 r = j at l1 l2
    have jk : j < k := by
      by_contra hh
      have : 2 ^ k ≤ 2 ^ j := Nat.pow_le_pow_right (by norm_num) (by omega)
      omega
    obtain ⟨i, hi⟩ := Nat.exists_eq_add_of_lt jk
    have JN : (2:ℝ) ^ (j + 1) ≤ 2 ^ k := pow_le_pow_right₀ (by norm_num) (by omega)
    rcases Nat.lt_or_ge (r + 1) (2 ^ (j + 1)) with h5 | h5
    · have a := G2_aux h1θ h2θ r2 l1 h5 (i + 1)
      rw [show j + 1 + (i + 1) = k + 1 by omega] at a
      have ih2 := IH r 2 (by omega) (by omega) (by omega)
      rw [f_two] at ih2
      have E := G2_end h1θ h2θ (r := r) (J := 2 ^ (j + 1)) (N := 2 ^ (k + 1)) R3
        (by exact_mod_cast h5) (by linarith)
      push_cast at ih2 ⊢
      linarith
    · have hr1 : r = 2 ^ (j + 1) - 1 := by omega
      have j1 : 1 ≤ j := by
        rcases j with _ | j
        · simp at hr1; omega
        · omega
      have a := G2_cross h1θ h2θ (j := j + 1) (by omega) i
      rw [show j + 1 + 1 + i = k + 1 by omega, ← hr1] at a
      have m := f_mersenne h1θ h2θ (j - 1)
      rw [show j - 1 + 2 = j + 1 by omega, ← hr1] at m
      have m' : (1:ℝ) / 2 < 1 / (3 - θ) := one_div_lt_one_div_of_lt (by linarith) (by linarith)
      have J4 : (4:ℝ) ≤ 2 ^ (j + 1) := by
        calc (4:ℝ) = 2 ^ 2 := by norm_num
          _ ≤ 2 ^ (j + 1) := pow_le_pow_right₀ (by norm_num) (by omega)
      have rJ : (r:ℝ) + 1 = 2 ^ (j + 1) := by exact_mod_cast (by omega : r + 1 = 2 ^ (j + 1))
      have b1 : (1:ℝ) / 2 ^ (j + 1) ≤ 1 / 4 := one_div_le_one_div_of_le (by norm_num) J4
      have b2 : (0:ℝ) < 2 / 2 ^ (k + 1) := by positivity
      have b3 : 3 / 4 ≤ h θ (2 ^ (k + 1) + r) 2 := by
        rw [h_of_le (by linarith), div_le_div_iff₀ (by norm_num) (by linarith)]
        linarith
      push_cast
      linarith
  · have B3 : (3:ℝ) ≤ b := by exact_mod_cast c
    apply gen
    have m1 : 0 ≤ ((2:ℝ) ^ k - 1) * (b - 3) := mul_nonneg (by linarith) (by linarith)
    have m2 : 0 < (2 - θ) * ((2 ^ k + r + 2 ^ k + b) - 2 - θ) :=
      mul_pos (by linarith) (by linarith)
    linarith

/-! ### One part is a power of two -/

lemma good_of_S {k b : ℕ} (hb : b < 2 ^ k) (H : 2 ^ k ≤ 2 * b ∨ b = 1) : Good (2 ^ k) b := by
  refine ⟨k, b, Or.inl ⟨rfl, rfl⟩, ?_⟩
  rcases H with H | H
  · right; exact ⟨H, by rw [pow_succ]; omega, by rintro ⟨h, -⟩; omega⟩
  · exact Or.inl H

lemma Le_S (hθ : 1 < θ ∧ θ < 2) {k b : ℕ} (hb1 : 1 ≤ b) (hb : b < 2 ^ k) : Le θ (2 ^ k) b := by
  obtain ⟨s1, s2⟩ := S hθ.1 hθ.2 k b hb1 hb
  unfold Le
  rw [f_pow, zero_add]
  exact ⟨s1, fun e => good_of_S hb (s2 e)⟩

lemma lt_of_pow_lt {s k : ℕ} (H : 2 ^ s < 2 ^ k) : s < k :=
  (Nat.pow_lt_pow_iff_right (by norm_num)).1 H

include hθ IH in
lemma Upow : ∀ d x s : ℕ, x ≤ d → 1 ≤ x → x + 2 ^ s = n → Le θ x (2 ^ s) := by
  intro d
  induction d using Nat.strong_induction_on with
  | _ d IHd =>
  intro x s hxd hx hn
  have ps := Nat.two_pow_pos s
  have U : ∀ y t, y < x → 1 ≤ y → y + 2 ^ t = n →
      f θ (y + 2 ^ t) ≤ f θ y + h θ y (2 ^ t : ℕ) := by
    intro y t h1 h2 h3
    have := (IHd y (by omega) y t le_rfl h2 h3).1
    rwa [f_pow, add_zero] at this
  rcases lt_trichotomy x (2 ^ s) with hs | hs | hs
  · exact (Le_S hθ hx hs).symm
  · subst hs
    have e : 2 ^ s + 2 ^ s = 2 ^ (s + 1) := by ring
    unfold Le
    rw [e, f_pow, f_pow, h_self]
    refine ⟨by simp, fun _ => ⟨s, 2 ^ s, Or.inl ⟨rfl, rfl⟩, Or.inr ⟨by omega, by omega, ?_⟩⟩⟩
    rintro ⟨h, -⟩; omega
  rcases types (θ := θ) hx with ⟨k, h1⟩ | ⟨ht, p, hp, h1⟩ | ⟨k, r, h1, h2, h3, h4⟩ |
      ⟨k, r, h1, h2, h3, h4⟩
  · subst h1; exact Le_S hθ (Nat.one_le_two_pow) hs
  · -- type U
    subst h1
    have hsp : s ≤ p := by
      by_contra hh
      have : 2 ^ (p + 1) ≤ 2 ^ s := Nat.pow_le_pow_right (by norm_num) (by omega)
      have := two_le_pow hp
      rw [pow_succ] at *; omega
    apply Le.of_lt
    rcases hsp.eq_or_lt with c | c
    · subst c
      have P2 : (2:ℝ) ≤ 2 ^ s := by exact_mod_cast two_le_pow hp
      have E := UP hθ.1 hθ.2 P2
      rw [show 2 ^ s + 1 + 2 ^ s = 2 ^ (s + 1) + 1 by ring, f_U hθ.1 (by omega), f_U hθ.1 hp, f_pow,
        pow_succ (2:ℝ) s, mul_comm ((2:ℝ) ^ s) 2]
      push_cast
      linarith
    · have c' : 2 ^ s < 2 ^ p := Nat.pow_lt_pow_right (by norm_num) c
      exact C1U hθ IH hp Nat.one_le_two_pow c' hn
        (U (1 + 2 ^ s) p (by omega) (by omega) (by omega))
  · -- type H
    subst h1
    have hsp : s ≤ k + 1 := by
      by_contra hh
      have : 2 ^ (k + 2) ≤ 2 ^ s := Nat.pow_le_pow_right (by norm_num) (by omega)
      rw [show 2 ^ (k + 2) = 2 * 2 ^ (k + 1) by ring] at this; omega
    have pk := Nat.two_pow_pos k
    rcases hsp.eq_or_lt with c | c
    · subst c
      have e : f θ (r + 2 ^ (k + 1) + 2 ^ (k + 1)) = f θ (r + 2 ^ (k + 1)) + f θ (2 ^ (k + 1))
          + h θ (r + 2 ^ (k + 1) : ℕ) (2 ^ (k + 1) : ℕ) := by
        rw [f_pow, add_zero, add_comm r, fL (by omega) h3 h4]
      refine ⟨e.le, fun _ => ⟨k + 1, _, Or.inr ⟨rfl, rfl⟩, Or.inr ⟨by omega, ?_, ?_⟩⟩⟩
      · rw [pow_succ 2 (k + 1)]; omega
      · rintro ⟨h, -⟩; have := h4 hθ.1; omega
    · apply Le.of_lt
      have c' : 2 ^ s < 2 ^ (k + 1) := Nat.pow_lt_pow_right (by norm_num) c
      exact C1H hθ IH h2 h3 h4 Nat.one_le_two_pow c' hn
        (U (r + 2 ^ s) (k + 1) (by omega) (by omega) (by omega))
  · -- type L
    subst h1
    have e2 : 2 ^ (k + 1) = 2 ^ k + 2 ^ k := by ring
    have hsp : s ≤ k + 1 := by
      by_contra hh
      have : 2 ^ (k + 2) ≤ 2 ^ s := Nat.pow_le_pow_right (by norm_num) (by omega)
      rw [show 2 ^ (k + 2) = 2 * 2 ^ (k + 1) by ring] at this; omega
    rcases hsp.eq_or_lt with c | c
    · subst c
      have hx' : 2 ^ k + r + 2 ^ k = 2 ^ (k + 1) + r := by omega
      have e : f θ (2 ^ (k + 1) + r + 2 ^ (k + 1)) = f θ (2 ^ (k + 1) + r) + f θ (2 ^ (k + 1))
          + h θ (2 ^ (k + 1) + r : ℕ) (2 ^ (k + 1) : ℕ) := by
        rw [f_pow, add_zero, fL h2 (by omega) h4]
      rw [hx']
      refine ⟨e.le, fun _ => ⟨k + 1, _, Or.inr ⟨rfl, rfl⟩, Or.inr ⟨by omega, ?_, ?_⟩⟩⟩
      · rw [pow_succ 2 (k + 1)]; omega
      · rintro ⟨h, -⟩; have := h4 hθ.1; omega
    apply Le.of_lt
    rcases (Nat.lt_succ_iff.1 c).eq_or_lt with c | c
    · subst c
      have := PL_lt hθ h2 h3 h4
      rw [f_pow]; linarith
    · have c' : 2 ^ s < 2 ^ k := Nat.pow_lt_pow_right (by norm_num) c
      exact C1L hθ IH h2 h3 h4 Nat.one_le_two_pow c' hn
        (U (2 ^ k + r + 2 ^ s) k (by omega) (by omega) (by omega))

/-! ### No part is a power of two -/

variable (U : ∀ y t, 1 ≤ y → y + 2 ^ t = n → f θ (y + 2 ^ t) ≤ f θ y + h θ y (2 ^ t : ℕ))

include U in
lemma U2 (y t : ℕ) (hy : 1 ≤ y) (hn : y + 2 * 2 ^ t = n) :
    f θ (y + 2 * 2 ^ t) ≤ f θ y + h θ y (2 * 2 ^ t : ℕ) := by
  have := U y (t + 1) hy (by rw [pow_succ]; omega)
  rwa [show 2 ^ (t + 1) = 2 * 2 ^ t by ring] at this

include U in
lemma U4 (y t : ℕ) (hy : 1 ≤ y) (hn : y + 4 * 2 ^ t = n) :
    f θ (y + 4 * 2 ^ t) ≤ f θ y + h θ y (4 * 2 ^ t : ℕ) := by
  have := U y (t + 2) hy (by rw [show 2 ^ (t + 2) = 4 * 2 ^ t by ring]; omega)
  rwa [show 2 ^ (t + 2) = 4 * 2 ^ t by ring] at this

include hθ in
/-- `b = 2^p + 1` and `a = 2^p + r`. -/
lemma C5 {p r : ℕ} (hr : 2 ≤ r) (hrp : r < 2 ^ p)
    (u : f θ (2 ^ p + r + 1 + 2 ^ p) ≤ f θ (2 ^ p + r + 1) + h θ (2 ^ p + r + 1 : ℕ) (2 ^ p : ℕ)) :
    f θ (2 ^ p + r + (2 ^ p + 1))
      < f θ (2 ^ p + r) + f θ (2 ^ p + 1) + h θ (2 ^ p + r : ℕ) (2 ^ p + 1 : ℕ) := by
  have hp : 1 ≤ p := by
    rcases p with _ | p
    · simp at hrp; omega
    · omega
  have g := G hθ.1 hθ.2 _ p r rfl (by omega) hrp
  have R2 : (2:ℝ) ≤ r := by exact_mod_cast hr
  rw [f_U hθ.1 hp, show 2 ^ p + r + (2 ^ p + 1) = 2 ^ p + r + 1 + 2 ^ p by ring]
  push_cast at u ⊢
  rw [h_of_le (a := (2:ℝ) ^ p + r + 1) (by linarith)] at u
  rw [h_of_le (a := (2:ℝ) ^ p + r) (by linarith)]
  have e : ((2:ℝ) ^ p + r + 1 - 2 ^ p) / (2 ^ p + r + 1 + 2 ^ p - θ)
      = 2 / (2 * 2 ^ p + r + 1 - θ) + (2 ^ p + r - (2 ^ p + 1)) / (2 ^ p + r + (2 ^ p + 1) - θ) := by
    rw [show (2:ℝ) ^ p + r + 1 + 2 ^ p - θ = 2 * 2 ^ p + r + 1 - θ by ring,
      show (2:ℝ) ^ p + r + (2 ^ p + 1) - θ = 2 * 2 ^ p + r + 1 - θ by ring, ← add_div]
    congr 1; ring
  linarith

include hθ IH U in
lemma C2 {k A B a b : ℕ} (ha : a = A + 2 ^ k) (hb : b = B + 2 ^ k) (hA : 1 ≤ A) (hB : 1 ≤ B)
    (fa : f θ (A + 2 ^ k) = f θ A + h θ A (2 ^ k : ℕ))
    (fb : f θ (B + 2 ^ k) = f θ B + h θ B (2 ^ k : ℕ)) (hAB : B ≤ A)
    (c1 : A ≠ 2 ^ k) (c2 : B ≠ 2 ^ k) (c3 : A < 2 ^ k → 2 ^ k ≤ 2 * B)
    (hn : a + b = n) : f θ (a + b) < f θ a + f θ b + h θ a b := by
  have hθ2 := le_two_of hθ
  have pk := Nat.two_pow_pos k
  have K1 : (1:ℝ) ≤ 2 ^ k := one_le_pow₀ (by norm_num)
  have A1 : (1:ℝ) ≤ A := by exact_mod_cast hA
  have B1 : (1:ℝ) ≤ B := by exact_mod_cast hB
  have AB : (B:ℝ) ≤ A := by exact_mod_cast hAB
  apply comb2 ha hb fa fb (IH A B hA hB (by omega)) (U2 U (A + B) k (by omega) (by omega))
  push_cast
  rcases Nat.lt_or_gt_of_ne c1 with a1 | a1
  · have a2 : (A:ℝ) + 1 ≤ 2 ^ k := by exact_mod_cast a1
    have a3 : (2:ℝ) ^ k ≤ 2 * B := by exact_mod_cast c3 a1
    exact C2c hθ2 (by linarith) a3 AB (by linarith)
  · have a2 : (2:ℝ) ^ k < A := by exact_mod_cast a1
    rcases Nat.lt_or_gt_of_ne c2 with b1 | b1
    · exact C2b hθ2 B1 (by exact_mod_cast b1) a2
    · exact C2a hθ2 K1 (by exact_mod_cast b1) AB

include hθ IH U in
/-- `a` of type H with `P = 2Q`, `b` of type L, `Q = 2^k`. -/
lemma C3 {k A v : ℕ} (h1 : 2 ^ k ≤ A) (h2 : A < 2 ^ (k + 1)) (h3 : 1 < θ → 2 ≤ A)
    (h4 : 1 ≤ v) (h5 : v < 2 ^ k) (h6 : 1 < θ → 2 ≤ v)
    (hn : A + 2 ^ (k + 1) + (2 ^ k + v + 2 ^ k) = n) :
    f θ (A + 2 ^ (k + 1) + (2 ^ k + v + 2 ^ k)) < f θ (A + 2 ^ (k + 1)) + f θ (2 ^ k + v + 2 ^ k)
      + h θ (A + 2 ^ (k + 1) : ℕ) (2 ^ k + v + 2 ^ k : ℕ) := by
  have hθ2 := le_two_of hθ
  have fa := fH h1 h2.le h3
  have fb := fL h4 h5 h6
  have ih := IH A (2 ^ k + v) (by omega) (by omega) (by omega)
  have e2 : 2 ^ (k + 1) = 2 * 2 ^ k := by ring
  have Q2 : (2:ℝ) ≤ 2 ^ k := by exact_mod_cast (by omega : 2 ≤ 2 ^ k)
  have A1 : (2:ℝ) ^ k ≤ A := by exact_mod_cast h1
  have A2 : (A:ℝ) < 2 * 2 ^ k := by exact_mod_cast e2 ▸ h2
  have V1 : (1:ℝ) ≤ v := by exact_mod_cast h4
  have V2 : (v:ℝ) < 2 ^ k := by exact_mod_cast h5
  rw [fa, fb]
  rcases le_total (A + v) (2 * 2 ^ k) with c | c
  · obtain ⟨C, hC⟩ : ∃ C, C = A + v := ⟨_, rfl⟩
    have C1 : 2 ^ k < C := by omega
    have CR : (C:ℝ) = A + v := by rw [hC]; push_cast; ring
    -- value at A + B
    have fAB : f θ (A + (2 ^ k + v)) = f θ C + h θ C (2 ^ k : ℕ) := by
      rcases c.eq_or_lt with c' | c'
      · have hC' : C = 2 ^ (k + 1) := by omega
        rw [show A + (2 ^ k + v) = 2 ^ k + 2 ^ (k + 1) by omega,
          fH le_rfl (by omega) (fun t => by have := h6 t; omega), hC', f_pow, f_pow, h_comm]
      · obtain ⟨w, hw⟩ := Nat.exists_eq_add_of_lt C1
        have := fL (θ := θ) (k := k) (r := w + 1) (by omega) (by omega)
          (fun t => by have := h6 t; omega)
        rw [show 2 ^ k + (w + 1) = C by omega] at this
        rw [show A + (2 ^ k + v) = C + 2 ^ k by omega, this]
    have i2 := IH C (2 * 2 ^ k) (by omega) (by omega) (by omega)
    have u := U2 U (C + 2 * 2 ^ k) k (by omega) (by omega)
    rw [← e2, f_pow, e2] at i2
    rw [show A + 2 ^ (k + 1) + (2 ^ k + v + 2 ^ k) = C + 2 * 2 ^ k + 2 * 2 ^ k by omega]
    have E := C3a hθ2 (A := A) (B := 2 ^ k + v) (Q := 2 ^ k) Q2 A1 A2 (by linarith) (by linarith)
      (by have : (A:ℝ) + v ≤ 2 * 2 ^ k := by exact_mod_cast c
          linarith)
    rw [show (A:ℝ) + (2 ^ k + v) - 2 ^ k = C by rw [CR]; ring] at E
    rw [fAB] at ih
    push_cast at ih i2 u ⊢
    rw [show (2:ℝ) ^ (k + 1) = 2 * 2 ^ k by ring]
    linarith
  · obtain ⟨C, hC⟩ : ∃ C, C + 2 ^ k = A + v := ⟨A + v - 2 ^ k, by omega⟩
    have CR : (C:ℝ) + 2 ^ k = A + v := by exact_mod_cast hC
    have fAB : f θ (A + (2 ^ k + v)) = f θ C + h θ C (2 ^ (k + 1) : ℕ) := by
      rw [← fH (by omega) (by omega) (fun t => by have := h6 t; omega)]
      congr 1; omega
    have i2 := IH C (2 ^ k) (by omega) (by omega) (by omega)
    have u := U4 U (C + 2 ^ k) k (by omega) (by omega)
    rw [f_pow] at i2
    rw [show A + 2 ^ (k + 1) + (2 ^ k + v + 2 ^ k) = C + 2 ^ k + 4 * 2 ^ k by omega]
    have E := C3b hθ2 (A := A) (B := 2 ^ k + v) (Q := 2 ^ k) Q2 A1 A2 (by linarith) (by linarith)
      (by have : 2 * (2:ℝ) ^ k ≤ A + v := by exact_mod_cast c
          linarith)
    rw [show (A:ℝ) + (2 ^ k + v) - 2 * 2 ^ k = C by linarith] at E
    rw [fAB] at ih
    push_cast at ih i2 u ⊢
    rw [show (2:ℝ) ^ (k + 1) = 2 * 2 ^ k by ring] at ih ⊢
    linarith

include hθ IH U in
/-- both of type L, `a = 4Q + r`, `b = 2Q + v`, `Q = 2^k`. -/
lemma C4 {k r v : ℕ} (h1 : 1 ≤ r) (h2 : r < 2 ^ (k + 1)) (h3 : 1 < θ → 2 ≤ r)
    (h4 : 1 ≤ v) (h5 : v < 2 ^ k) (h6 : 1 < θ → 2 ≤ v)
    (hn : 2 ^ (k + 1) + r + 2 ^ (k + 1) + (2 ^ k + v + 2 ^ k) = n) :
    f θ (2 ^ (k + 1) + r + 2 ^ (k + 1) + (2 ^ k + v + 2 ^ k))
      < f θ (2 ^ (k + 1) + r + 2 ^ (k + 1)) + f θ (2 ^ k + v + 2 ^ k)
      + h θ (2 ^ (k + 1) + r + 2 ^ (k + 1) : ℕ) (2 ^ k + v + 2 ^ k : ℕ) := by
  have hθ2 := le_two_of hθ
  have fa := fL h1 h2 h3
  have fb := fL h4 h5 h6
  have e2 : 2 ^ (k + 1) = 2 * 2 ^ k := by ring
  have e2' : (2:ℝ) ^ (k + 1) = 2 * 2 ^ k := by ring
  have Q2 : (2:ℝ) ≤ 2 ^ k := by exact_mod_cast (by omega : 2 ≤ 2 ^ k)
  have R1 : (1:ℝ) ≤ r := by exact_mod_cast h1
  have R2 : (r:ℝ) < 2 * 2 ^ k := by exact_mod_cast e2 ▸ h2
  have V1 : (1:ℝ) ≤ v := by exact_mod_cast h4
  have V2 : (v:ℝ) < 2 ^ k := by exact_mod_cast h5
  rcases le_or_gt (2 ^ k) r with c | c
  · have R3 : (2:ℝ) ^ k ≤ r := by exact_mod_cast c
    have fA := fH (θ := θ) c h2.le h3
    obtain ⟨b, hb⟩ : ∃ b, b = 2 ^ k + v + 2 ^ k := ⟨_, rfl⟩
    have bR : (b:ℝ) = 2 * 2 ^ k + v := by rw [hb]; push_cast; ring
    rw [← hb] at hn ⊢
    have ih := IH r b h1 (by omega) (by omega)
    have u := U4 U (r + b) k (by omega) (by omega)
    rw [fa, add_comm (2 ^ (k + 1)) r, fA,
      show r + 2 ^ (k + 1) + 2 ^ (k + 1) + b = r + b + 4 * 2 ^ k by omega]
    have E := C4a hθ2 (r := r) (b := b) (Q := 2 ^ k) Q2 R3 R2 (by linarith) (by linarith)
    push_cast at ih u ⊢
    rw [e2', add_comm (r:ℝ) (2 * 2 ^ k), show 2 * 2 ^ k + (r:ℝ) + 2 * 2 ^ k = 4 * 2 ^ k + r by ring]
    linarith
  · have R3 : (r:ℝ) < 2 ^ k := by exact_mod_cast c
    have fA := fL (θ := θ) h1 c h3
    have ih := IH (2 ^ k + r) (2 ^ k + v) (by omega) (by omega) (by omega)
    have u := U4 U (2 ^ k + r + (2 ^ k + v)) k (by omega) (by omega)
    rw [fa, fb, show 2 ^ (k + 1) + r = 2 ^ k + r + 2 ^ k by omega, fA,
      show 2 ^ k + r + 2 ^ k + 2 ^ (k + 1) + (2 ^ k + v + 2 ^ k)
        = 2 ^ k + r + (2 ^ k + v) + 4 * 2 ^ k by omega]
    have E := C4b hθ2 (x := 2 ^ k + r) (y := 2 ^ k + v) (Q := 2 ^ k) Q2 (by linarith) (by linarith)
      (by linarith) (by linarith)
    push_cast at ih u ⊢
    rw [e2']
    linarith

include hθ IH U in
/-- `a = 2P + r`, `b = P + 1`. -/
lemma C6 {k r : ℕ} (h1 : 2 ≤ r) (h2 : r < 2 ^ k)
    (hn : 2 ^ k + r + 2 ^ k + (2 ^ k + 1) = n) :
    f θ (2 ^ k + r + 2 ^ k + (2 ^ k + 1)) < f θ (2 ^ k + r + 2 ^ k) + f θ (2 ^ k + 1)
      + h θ (2 ^ k + r + 2 ^ k : ℕ) (2 ^ k + 1 : ℕ) := by
  have k0 : k ≠ 0 := by rintro rfl; simp at h2; omega
  have k1 : k ≠ 1 := by rintro rfl; simp at h2; omega
  have K4 : (4:ℝ) ≤ 2 ^ k := by
    calc (4:ℝ) = 2 ^ 2 := by norm_num
      _ ≤ 2 ^ k := pow_le_pow_right₀ (by norm_num) (by omega)
  have R1 : (2:ℝ) ≤ r := by exact_mod_cast h1
  have R2 : (r:ℝ) + 1 ≤ 2 ^ k := by exact_mod_cast h2
  obtain ⟨h1θ, h2θ⟩ := hθ
  have ih := IH (2 ^ k + r) 1 (by omega) le_rfl (by omega)
  have u := U2 U (2 ^ k + r + 1) k (by omega) (by omega)
  rw [fL (by omega) h2 (fun _ => h1), f_U h1θ (by omega),
    show 2 ^ k + r + 2 ^ k + (2 ^ k + 1) = 2 ^ k + r + 1 + 2 * 2 ^ k by ring]
  rw [f_one] at ih
  push_cast at ih u ⊢
  have a1 := C6_real h1θ h2θ (A := 2 ^ k + r) K4 (by linarith)
  have a2 : h θ ((2:ℝ) ^ k + r + 1) (2 * 2 ^ k) ≤ h θ ((2:ℝ) ^ k + r + 2 ^ k) (2 ^ k + 1) := by
    rw [h_of_ge (by linarith), h_of_le (by linarith),
      show (2:ℝ) ^ k + r + 2 ^ k + (2 ^ k + 1) - θ = 2 ^ k + r + 1 + 2 * 2 ^ k - θ by ring]
    exact div_le_div_of_nonneg_right (by linarith) (by linarith)
  linarith

end

lemma exp_eq {i j x : ℕ} (h1 : 2 ^ i ≤ x) (h2 : x < 2 ^ (i + 1)) (h3 : 2 ^ j ≤ x)
    (h4 : x < 2 ^ (j + 1)) : i = j := by
  have a := lt_of_pow_lt (h1.trans_lt h4)
  have b := lt_of_pow_lt (h3.trans_lt h2)
  omega

/-- Main inequality. -/
theorem main (hθ : 1 < θ ∧ θ < 2) : ∀ n a b : ℕ, 1 ≤ a → 1 ≤ b → a + b = n → Le θ a b := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n IH0 =>
  have IH : ∀ a b, 1 ≤ a → 1 ≤ b → a + b < n → f θ (a + b) ≤ f θ a + f θ b + h θ a b :=
    fun a b h1 h2 h3 => (IH0 (a + b) h3 a b h1 h2 rfl).1
  have UL : ∀ y t, 1 ≤ y → y + 2 ^ t = n → Le θ y (2 ^ t) :=
    fun y t h1 h2 => Upow hθ IH y y t le_rfl h1 h2
  have U : ∀ y t, 1 ≤ y → y + 2 ^ t = n → f θ (y + 2 ^ t) ≤ f θ y + h θ y (2 ^ t : ℕ) := by
    intro y t h1 h2
    have := (UL y t h1 h2).1
    rwa [f_pow, add_zero] at this
  -- reduction to `b ≤ a`
  suffices H : ∀ a b, 1 ≤ a → 1 ≤ b → a + b = n → b ≤ a → Le θ a b by
    intro a b h1 h2 h3
    rcases le_total b a with c | c
    · exact H a b h1 h2 h3 c
    · exact (H b a h2 h1 (by omega) c).symm
  intro a b ha hb hn hba
  by_cases hbp : ∃ m, b = 2 ^ m
  · obtain ⟨m, rfl⟩ := hbp; exact UL a m ha hn
  by_cases hap : ∃ m, a = 2 ^ m
  · obtain ⟨m, rfl⟩ := hap; exact (UL b m hb (by omega)).symm
  have hat := (types (θ := θ) ha).resolve_left hap
  have hbt := (types (θ := θ) hb).resolve_left hbp
  apply Le.of_lt
  rcases hat with ⟨ht, p, hp, rfl⟩ | ⟨k, r, rfl, a1, a2, a3⟩ | ⟨k, r, rfl, a1, a2, a3⟩
  · -- a type U
    rcases Nat.lt_trichotomy b (2 ^ p) with c | c | c
    · exact C1U hθ IH hp hb c hn (U _ _ (by omega) (by omega))
    · exact absurd ⟨p, c⟩ hbp
    · have hb' : b = 2 ^ p + 1 := by omega
      subst hb'
      have P2 := two_le_pow hp
      have P2' : (2:ℝ) ≤ 2 ^ p := by exact_mod_cast P2
      obtain ⟨h1θ, h2θ⟩ := hθ
      have s := (S h1θ h2θ (p + 1) 2 (by norm_num) (by rw [pow_succ]; omega)).1
      rw [show 2 ^ p + 1 + (2 ^ p + 1) = 2 ^ (p + 1) + 2 by rw [pow_succ]; ring, f_U h1θ hp, h_self]
      rw [f_two] at s
      push_cast at s
      rw [h_of_le (by rw [pow_succ]; linarith), pow_succ (2:ℝ) p] at s
      rw [h_of_le (by linarith)]
      have : ((2:ℝ) ^ p * 2 - 2) / (2 ^ p * 2 + 2 - θ) < 2 * ((2 ^ p - 1) / (2 ^ p + 1 - θ)) := by
        rw [← mul_div_assoc, show 2 * ((2:ℝ) ^ p - 1) = 2 ^ p * 2 - 2 by ring]
        exact div_lt_div_of_pos_left (by linarith) (by linarith) (by linarith)
      linarith
  · -- a type H
    have pk := Nat.two_pow_pos k
    have e1 : 2 ^ (k + 1) = 2 * 2 ^ k := by ring
    have e2 : 2 ^ (k + 1 + 1) = 4 * 2 ^ k := by ring
    rcases Nat.lt_trichotomy b (2 ^ (k + 1)) with c | c | c
    · exact C1H hθ IH a1 a2 a3 hb c hn (U _ _ (by omega) (by omega))
    · exact absurd ⟨_, c⟩ hbp
    rcases hbt with ⟨ht, q, hq, rfl⟩ | ⟨j, v, rfl, b1, b2, b3⟩ | ⟨j, v, rfl, b1, b2, b3⟩
    · have Q2 := two_le_pow hq
      have : k + 1 = q := exp_eq (x := 2 ^ q + 1) c.le (by omega) (by omega) (by rw [pow_succ]; omega)
      subst this
      rw [add_comm r]
      exact C5 hθ (a3 ht) a2 (U _ _ (by omega) (by omega))
    · have pj := Nat.two_pow_pos j
      have : k + 1 = j + 1 := exp_eq (x := v + 2 ^ (j + 1)) c.le (by omega) (by omega)
        (by rw [pow_succ]; omega)
      have : k = j := by omega
      subst this
      exact C2 hθ IH U rfl rfl (by omega) (by omega) (fH a1 a2.le a3) (fH b1 b2.le b3) (by omega)
        a2.ne b2.ne (fun _ => by omega) hn
    · have pj := Nat.two_pow_pos j
      have : k + 1 = j + 1 := exp_eq (x := 2 ^ j + v + 2 ^ j) c.le (by omega) (by rw [pow_succ]; omega)
        (by rw [show 2 ^ (j + 1 + 1) = 4 * 2 ^ j by ring]; omega)
      have : k = j := by omega
      subst this
      exact C3 hθ IH U a1 a2 a3 b1 b2 b3 hn
  · -- a type L
    have e1 : 2 ^ (k + 1) = 2 * 2 ^ k := by ring
    have e2 : 2 ^ (k + 1 + 1) = 4 * 2 ^ k := by ring
    rcases Nat.lt_trichotomy b (2 ^ k) with c | c | c
    · exact C1L hθ IH a1 a2 a3 hb c hn (U _ _ (by omega) (by omega))
    · exact absurd ⟨_, c⟩ hbp
    rcases Nat.lt_trichotomy b (2 ^ (k + 1)) with d | d | d
    · rcases hbt with ⟨ht, q, hq, rfl⟩ | ⟨j, v, rfl, b1, b2, b3⟩ | ⟨j, v, rfl, b1, b2, b3⟩
      · have Q2 := two_le_pow hq
        have : k = q := exp_eq (x := 2 ^ q + 1) c.le d (by omega) (by rw [pow_succ]; omega)
        subst this
        exact C6 hθ IH U (a3 ht) a2 hn
      · have pj := Nat.two_pow_pos j
        have : k = j + 1 := exp_eq (x := v + 2 ^ (j + 1)) c.le d (by omega)
          (by rw [pow_succ]; omega)
        subst this
        exact C2 hθ IH U rfl rfl (by omega) (by omega) (fL a1 a2 a3) (fH b1 b2.le b3) (by omega)
          (by omega) b2.ne (fun h => by omega) hn
      · have pj := Nat.two_pow_pos j
        have : k = j + 1 := exp_eq (x := 2 ^ j + v + 2 ^ j) c.le d (by rw [pow_succ]; omega)
          (by rw [show 2 ^ (j + 1 + 1) = 4 * 2 ^ j by ring]; omega)
        subst this
        exact C4 hθ IH U a1 a2 a3 b1 b2 b3 hn
    · exact absurd ⟨_, d⟩ hbp
    · rcases hbt with ⟨ht, q, hq, rfl⟩ | ⟨j, v, rfl, b1, b2, b3⟩ | ⟨j, v, rfl, b1, b2, b3⟩
      · have Q2 := two_le_pow hq
        have : k + 1 = q := exp_eq (x := 2 ^ q + 1) d.le (by omega) (by omega)
          (by rw [pow_succ]; omega)
        subst this
        have hx : 2 ^ k + r + 2 ^ k = 2 ^ (k + 1) + r := by omega
        rw [hx] at hn ⊢
        exact C5 hθ (a3 ht) (by omega) (U _ _ (by omega) (by omega))
      · have pj := Nat.two_pow_pos j
        have : k + 1 = j + 1 := exp_eq (x := v + 2 ^ (j + 1)) d.le (by omega) (by omega)
          (by rw [pow_succ]; omega)
        have : k = j := by omega
        subst this
        omega
      · have pj := Nat.two_pow_pos j
        have : k + 1 = j + 1 := exp_eq (x := 2 ^ j + v + 2 ^ j) d.le (by omega)
          (by rw [pow_succ]; omega) (by rw [show 2 ^ (j + 1 + 1) = 4 * 2 ^ j by ring]; omega)
        have : k = j := by omega
        subst this
        exact C2 hθ IH U rfl rfl (by omega) (by omega) (fL a1 a2 a3) (fL b1 b2 b3) (by omega)
          (by omega) (by omega) (fun h => by omega) hn

/-- The listed splits do attain the value. -/
theorem Good.eq (hθ : 1 < θ ∧ θ < 2) {a b : ℕ} (ha : 1 ≤ a) (hb : 1 ≤ b) (H : Good a b) :
    f θ (a + b) = f θ a + f θ b + h θ a b := by
  have key : ∀ s x : ℕ, 1 ≤ x → (x = 1 ∨ (2 ^ s ≤ 2 * x ∧ x ≤ 2 ^ (s + 1) ∧ ¬ (x = 2 ^ s + 1 ∧ 1 ≤ s))) →
      f θ (2 ^ s + x) = f θ (2 ^ s) + f θ x + h θ (2 ^ s : ℕ) x := by
    intro s x hx H
    have ps := Nat.two_pow_pos s
    by_cases hx1 : x = 1
    · subst hx1
      rcases Nat.eq_zero_or_pos s with h0 | h0
      · subst h0
        rw [show 2 ^ 0 + 1 = 2 ^ 1 by norm_num, f_pow, f_pow, f_one]; simp [h]
      · rw [f_U hθ.1 h0, f_pow, f_one]; push_cast; ring
    obtain ⟨H1, H2, H3⟩ := H.resolve_left hx1
    have H2' : x ≤ 2 * 2 ^ s := by rw [pow_succ] at H2; omega
    rcases Nat.eq_zero_or_pos s with h0 | h0
    · subst h0
      have hx2 : x = 2 := by simp at H2'; omega
      subst hx2
      have : f θ (2 ^ 0 + 2) = h θ (2 ^ 1) 1 := f_U hθ.1 (k := 1) le_rfl
      rw [this, f_pow, f_two, h_comm]; push_cast; norm_num
    have P2 := two_le_pow h0
    rcases lt_trichotomy x (2 ^ s) with c | c | c
    · obtain ⟨k, rfl⟩ : ∃ k, s = k + 1 := ⟨s - 1, by omega⟩
      rw [f_H (by rw [pow_succ] at H1; omega) c.le (fun _ => by omega), f_pow, h_comm]; ring
    · subst c
      rw [show 2 ^ s + 2 ^ s = 2 ^ (s + 1) by ring, f_pow, f_pow, h_self]; ring
    · obtain ⟨w, hw⟩ := Nat.exists_eq_add_of_lt c
      rcases H2'.eq_or_lt with d | d
      · have : 2 ^ s + x = 2 ^ (s + 1) + 2 ^ s := by rw [pow_succ]; omega
        rw [this, f_H le_rfl (by rw [pow_succ]; omega) (fun _ => P2),
          show x = 2 ^ (s + 1) by rw [pow_succ]; omega, f_pow, f_pow]; ring
      · have : 2 ^ s + x = 2 ^ (s + 1) + (w + 1) := by rw [pow_succ]; omega
        have e := f_L' (θ := θ) (k := s) (r := w + 1) (by omega) (by omega) (fun _ => by
          by_contra; exact H3 ⟨by omega, h0⟩)
        rw [this, e, show 2 ^ s + (w + 1) = x by omega, f_pow, h_comm]; ring
  obtain ⟨s, x, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩, h2⟩ := H
  · exact key s _ hb h2
  · rw [add_comm, key s _ ha h2, h_comm]; ring

/-- The number of leaves determines the split. -/
theorem Good_unique {a b c d : ℕ} (h1 : Good a b) (h2 : Good c d) (e : a + b = c + d) :
    (a = c ∧ b = d) ∨ (a = d ∧ b = c) := by
  have pc : ∀ s t : ℕ, (s = t ∧ 2 ^ s = 2 ^ t) ∨ 2 * 2 ^ s ≤ 2 ^ t ∨ 2 * 2 ^ t ≤ 2 ^ s := by
    intro s t
    rcases lt_trichotomy s t with c | c | c
    · right; left; rw [← pow_succ']; exact Nat.pow_le_pow_right (by norm_num) c
    · exact Or.inl ⟨c, by rw [c]⟩
    · right; right; rw [← pow_succ']; exact Nat.pow_le_pow_right (by norm_num) c
  have ev : ∀ s : ℕ, (s = 0 ∧ 2 ^ s = 1) ∨ (1 ≤ s ∧ 2 ≤ 2 ^ s) := by
    intro s
    rcases Nat.eq_zero_or_pos s with h | h
    · subst h; exact Or.inl ⟨rfl, rfl⟩
    · exact Or.inr ⟨h, two_le_pow h⟩
  have aux : ∀ s x t y : ℕ, (x = 1 ∨ (2 ^ s ≤ 2 * x ∧ x ≤ 2 ^ s * 2 ∧ ¬ (x = 2 ^ s + 1 ∧ 1 ≤ s))) →
      (y = 1 ∨ (2 ^ t ≤ 2 * y ∧ y ≤ 2 ^ t * 2 ∧ ¬ (y = 2 ^ t + 1 ∧ 1 ≤ t))) →
      2 ^ s + x = 2 ^ t + y → 2 * 2 ^ s ≤ 2 ^ t → 2 ^ s = y ∧ x = 2 ^ t := by
    intro s x t y h3 h4 E r
    have e := ev s
    have r2 := pc (s + 1) t
    rw [pow_succ] at r2
    generalize 2 ^ s = S at *
    generalize 2 ^ t = T at *
    rcases r2 with r2 | r2 | r2
    · rcases h3 with h3 | ⟨h3, h3', h3''⟩ <;> rcases h4 with h4 | ⟨h4, h4', -⟩ <;>
        rcases e with e | e <;> omega
    · omega
    · omega
  obtain ⟨s, x, h1, h3⟩ := h1
  obtain ⟨t, y, h2, h4⟩ := h2
  rw [pow_succ] at h3 h4
  have E : 2 ^ s + x = 2 ^ t + y := by
    rcases h1 with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> rcases h2 with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> omega
  have key : (2 ^ s = 2 ^ t ∧ x = y) ∨ (2 ^ s = y ∧ x = 2 ^ t) := by
    rcases pc s t with r | r | r
    · left; exact ⟨r.2, by omega⟩
    · right; exact aux s x t y h3 h4 E r
    · right; have := aux t y s x h4 h3 E.symm r; exact ⟨this.2.symm, this.1.symm⟩
  rcases h1 with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> rcases h2 with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> omega

end TreeBalMid
