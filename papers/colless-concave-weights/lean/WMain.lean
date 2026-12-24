import WFun

/-! The inequality `f (a+b) ≤ f a + f b + h a b` and its equality cases for `m = a + b - 1`. -/

namespace TreeBalW

variable {μ : ℝ}

/-- The split of the "greedy from the bottom" tree: `{2^s, x}` with `2^(s-1) ≤ x ≤ 2^(s+1)`. -/
def GFB (a b : ℕ) : Prop := ∃ s x : ℕ, ((a = 2 ^ s ∧ b = x) ∨ (a = x ∧ b = 2 ^ s)) ∧
  2 ^ s ≤ 2 * x ∧ x ≤ 2 ^ (s + 1)

lemma GFB.symm {a b : ℕ} (H : GFB a b) : GFB b a := by
  obtain ⟨s, x, h1, h2⟩ := H
  exact ⟨s, x, h1.symm.imp And.symm And.symm, h2⟩

def Le (μ : ℝ) (a b : ℕ) : Prop := f μ (a + b) ≤ f μ a + f μ b + h μ a b ∧
  (Sc μ ((a:ℝ) + b) → f μ (a + b) = f μ a + f μ b + h μ a b → GFB a b)

lemma Le.symm {a b : ℕ} (H : Le μ a b) : Le μ b a := by
  unfold Le at *
  rw [add_comm b a, h_comm μ b a, add_comm (f μ b), add_comm (b:ℝ)]
  exact ⟨H.1, fun c e => (H.2 c e).symm⟩

lemma Le.of_lt {a b : ℕ} (H : f μ (a + b) < f μ a + f μ b + h μ a b) : Le μ a b :=
  ⟨H.le, fun _ e => absurd e H.ne⟩

/-- nonstrict in general, strict for `m = a + b - 1` -/
def LeS (μ : ℝ) (a b : ℕ) : Prop := f μ (a + b) ≤ f μ a + f μ b + h μ a b ∧
  (Sc μ ((a:ℝ) + b) → f μ (a + b) < f μ a + f μ b + h μ a b)

lemma LeS.le {a b : ℕ} (H : LeS μ a b) : Le μ a b :=
  ⟨H.1, fun c e => absurd e (H.2 c).ne⟩

lemma LeS.of_lt {a b : ℕ} (H : f μ (a + b) < f μ a + f μ b + h μ a b) : LeS μ a b :=
  ⟨H.le, fun _ => H⟩

lemma types {x : ℕ} (hx : 1 ≤ x) : (∃ k, x = 2 ^ k) ∨
    (∃ k r, x = r + 2 ^ (k + 1) ∧ 2 ^ k ≤ r ∧ r < 2 ^ (k + 1)) ∨
    (∃ k r, x = 2 ^ k + r + 2 ^ k ∧ 1 ≤ r ∧ r < 2 ^ k) := by
  rcases cases_n hx with ⟨k, h⟩ | ⟨k, r, h, h1, h2⟩ | ⟨k, r, h, h1, h2⟩
  · exact Or.inl ⟨k, h⟩
  · exact Or.inr (Or.inl ⟨k, r, by omega, h1, h2⟩)
  · exact Or.inr (Or.inr ⟨k, r, by rw [h, pow_succ]; ring, h1, h2⟩)

lemma fH {k r : ℕ} (h1 : 2 ^ k ≤ r) (h2 : r ≤ 2 ^ (k + 1)) :
    f μ (r + 2 ^ (k + 1)) = f μ r + h μ r (2 ^ (k + 1) : ℕ) := by
  rw [add_comm]; exact f_H h1 h2

lemma fL {k r : ℕ} (h1 : 1 ≤ r) (h2 : r < 2 ^ k) :
    f μ (2 ^ k + r + 2 ^ k) = f μ (2 ^ k + r) + h μ (2 ^ k + r : ℕ) (2 ^ k : ℕ) := by
  rw [← f_L' h1 h2]; congr 1; rw [pow_succ]; ring

/-! ### Bookkeeping -/

lemma comb1 {A P b x : ℕ} (hx : x = A + P) (fx : f μ (A + P) = f μ A + h μ A P)
    (ih : f μ (A + b) ≤ f μ A + f μ b + h μ A b)
    (u : f μ (A + b + P) ≤ f μ (A + b) + h μ (A + b : ℕ) P)
    (E : h μ A b + h μ ((A:ℝ) + b) P < h μ A P + h μ ((A:ℝ) + P) b) :
    f μ (x + b) < f μ x + f μ b + h μ x b := by
  subst hx
  rw [show A + P + b = A + b + P by ring]
  push_cast at u ⊢; linarith

lemma comb2 {A B P a b : ℕ} (ha : a = A + P) (hb : b = B + P)
    (fa : f μ (A + P) = f μ A + h μ A P) (fb : f μ (B + P) = f μ B + h μ B P)
    (ih : f μ (A + B) ≤ f μ A + f μ B + h μ A B)
    (u : f μ (A + B + 2 * P) ≤ f μ (A + B) + h μ (A + B : ℕ) (2 * P : ℕ))
    (E : h μ (A:ℝ) B + h μ ((A:ℝ) + B) (2 * P)
        ≤ h μ (A:ℝ) P + h μ (B:ℝ) P + h μ ((A:ℝ) + P) (B + P) ∧
      (Sc μ ((A:ℝ) + B + 2 * P) → h μ (A:ℝ) B + h μ ((A:ℝ) + B) (2 * P)
        < h μ (A:ℝ) P + h μ (B:ℝ) P + h μ ((A:ℝ) + P) (B + P))) :
    LeS μ a b := by
  subst ha; subst hb
  unfold LeS
  rw [show A + P + (B + P) = A + B + 2 * P by ring]
  push_cast at u ⊢
  rw [show (A:ℝ) + P + (B + P) = A + B + 2 * P by ring]
  exact ⟨by linarith [E.1], fun H => by linarith [E.2 H]⟩

/-! ### `b < P` -/

section
variable {n : ℕ} (hμ : 0 < μ)
  (IH : ∀ a b, 1 ≤ a → 1 ≤ b → a + b < n → f μ (a + b) ≤ f μ a + f μ b + h μ a b)

include hμ IH in
lemma C1H {k r b : ℕ} (h1 : 2 ^ k ≤ r) (h2 : r < 2 ^ (k + 1))
    (hb : 1 ≤ b) (hbP : b < 2 ^ (k + 1)) (hn : r + 2 ^ (k + 1) + b = n)
    (u : f μ (r + b + 2 ^ (k + 1)) ≤ f μ (r + b) + h μ (r + b : ℕ) (2 ^ (k + 1) : ℕ)) :
    f μ (r + 2 ^ (k + 1) + b) < f μ (r + 2 ^ (k + 1)) + f μ b + h μ (r + 2 ^ (k + 1) : ℕ) b := by
  have hr : 1 ≤ r := le_trans (Nat.two_pow_pos k) h1
  have pk := Nat.two_pow_pos k
  have R1 : (1:ℝ) ≤ r := by exact_mod_cast hr
  have B1 : (1:ℝ) ≤ b := by exact_mod_cast hb
  have R2 : (r:ℝ) < 2 ^ (k + 1) := by exact_mod_cast h2
  have B2 : (b:ℝ) < 2 ^ (k + 1) := by exact_mod_cast hbP
  apply comb1 rfl (fH h1 h2.le) (IH r b hr hb (by omega)) u
  push_cast
  rcases le_or_gt r b with h4 | h4
  · exact X1 hμ R1 (by exact_mod_cast h4) B2
  · refine X2 hμ B1 (by exact_mod_cast h4) R2 ?_
    exact_mod_cast (by rw [pow_succ]; omega : 2 ^ (k + 1) ≤ 2 * r)

include hμ in
/-- strict inequality for a type L tree and one more tree of size `P`. -/
lemma PL_lt {k r : ℕ} (h1 : 1 ≤ r) (h2 : r < 2 ^ k) :
    f μ (2 ^ k + r + 2 ^ k + 2 ^ k)
      < f μ (2 ^ k + r + 2 ^ k) + h μ (2 ^ k + r + 2 ^ k : ℕ) (2 ^ k : ℕ) := by
  have e : 2 ^ k + r + 2 ^ k + 2 ^ k = 2 ^ k + r + 2 ^ (k + 1) := by rw [pow_succ]; ring
  have K1 : (1:ℝ) ≤ 2 ^ k := one_le_pow₀ (by norm_num)
  have R1 : (1:ℝ) ≤ r := by exact_mod_cast h1
  have R2 : (r:ℝ) < 2 ^ k := by exact_mod_cast h2
  rw [e, fH (by omega) (by rw [pow_succ]; omega), fL h1 h2]
  have := PL hμ (A := 2 ^ k + r) (P := 2 ^ k) K1 (by linarith) (by linarith)
  push_cast
  rw [show (2:ℝ) ^ (k + 1) = 2 * 2 ^ k by ring]
  linarith

include hμ IH in
lemma C1L {k r b : ℕ} (h1 : 1 ≤ r) (h2 : r < 2 ^ k)
    (hb : 1 ≤ b) (hbP : b < 2 ^ k) (hn : 2 ^ k + r + 2 ^ k + b = n)
    (u : f μ (2 ^ k + r + b + 2 ^ k) ≤ f μ (2 ^ k + r + b) + h μ (2 ^ k + r + b : ℕ) (2 ^ k : ℕ)) :
    f μ (2 ^ k + r + 2 ^ k + b)
      < f μ (2 ^ k + r + 2 ^ k) + f μ b + h μ (2 ^ k + r + 2 ^ k : ℕ) b := by
  have R1 : (1:ℝ) ≤ r := by exact_mod_cast h1
  have R2 : (r:ℝ) < 2 ^ k := by exact_mod_cast h2
  have B1 : (1:ℝ) ≤ b := by exact_mod_cast hb
  have B2 : (b:ℝ) < 2 ^ k := by exact_mod_cast hbP
  have ih := IH (2 ^ k + r) b (by omega) hb (by omega)
  by_cases c : b = 1 ∧ 1 ≤ μ * (2 ^ (k + 1) + r)
  · obtain ⟨rfl, c⟩ := c
    have e : 2 ^ k + r + 2 ^ k = 2 ^ (k + 1) + r := by rw [pow_succ]; ring
    have g := G1 hμ h1 h2 (by simpa [f_one] using IH r 1 h1 le_rfl (by omega)) c
    rw [e, f_one]; push_cast; linarith
  · apply comb1 rfl (fL h1 h2) ih u
    push_cast
    rcases hb.eq_or_lt with d | d
    · subst d
      have c' : μ * (2 ^ (k + 1) + r) < 1 := by
        by_contra hh; exact c ⟨rfl, not_lt.1 hh⟩
      refine X3_lo hμ B1 B2 (by linarith) (le_trans ?_ c'.le)
      exact mul_le_mul_of_nonneg_left (by rw [pow_succ]; linarith) hμ.le
    · exact X3 hμ (by exact_mod_cast d) B2 (by linarith) (by linarith)

/-! ### One part is a power of two -/

include hμ in
lemma Le_S {k b : ℕ} (hb1 : 1 ≤ b) (hb : b < 2 ^ k) : Le μ (2 ^ k) b := by
  obtain ⟨s1, s2⟩ := S hμ k b hb1 hb
  unfold Le
  rw [f_pow, zero_add]
  exact ⟨s1, fun c e => ⟨k, b, Or.inl ⟨rfl, rfl⟩, s2 c e, by rw [pow_succ]; omega⟩⟩

lemma lt_of_pow_lt {s k : ℕ} (H : 2 ^ s < 2 ^ k) : s < k :=
  (Nat.pow_lt_pow_iff_right (by norm_num)).1 H

include hμ IH in
lemma Upow : ∀ d x s : ℕ, x ≤ d → 1 ≤ x → x + 2 ^ s = n → Le μ x (2 ^ s) := by
  intro d
  induction d using Nat.strong_induction_on with
  | _ d IHd =>
  intro x s hxd hx hn
  have ps := Nat.two_pow_pos s
  have U : ∀ y t, y < x → 1 ≤ y → y + 2 ^ t = n →
      f μ (y + 2 ^ t) ≤ f μ y + h μ y (2 ^ t : ℕ) := by
    intro y t h1 h2 h3
    have := (IHd y (by omega) y t le_rfl h2 h3).1
    rwa [f_pow, add_zero] at this
  rcases lt_trichotomy x (2 ^ s) with hs | hs | hs
  · exact (Le_S hμ hx hs).symm
  · subst hs
    have e : 2 ^ s + 2 ^ s = 2 ^ (s + 1) := by ring
    unfold Le
    rw [e, f_pow, f_pow, h_self]
    exact ⟨by simp, fun _ _ => ⟨s, 2 ^ s, Or.inl ⟨rfl, rfl⟩, by omega, by omega⟩⟩
  rcases types hx with ⟨k, h1⟩ | ⟨k, r, h1, h2, h3⟩ | ⟨k, r, h1, h2, h3⟩
  · subst h1; exact Le_S hμ (Nat.one_le_two_pow) hs
  · -- type H
    subst h1
    have hsp : s ≤ k + 1 := by
      by_contra hh
      have : 2 ^ (k + 2) ≤ 2 ^ s := Nat.pow_le_pow_right (by norm_num) (by omega)
      rw [show 2 ^ (k + 2) = 2 * 2 ^ (k + 1) by ring] at this; omega
    have pk := Nat.two_pow_pos k
    rcases hsp.eq_or_lt with c | c
    · subst c
      have e : f μ (r + 2 ^ (k + 1) + 2 ^ (k + 1)) = f μ (r + 2 ^ (k + 1)) + f μ (2 ^ (k + 1))
          + h μ (r + 2 ^ (k + 1) : ℕ) (2 ^ (k + 1) : ℕ) := by
        rw [f_pow, add_zero, add_comm r, fL (by omega) h3]
      refine ⟨e.le, fun _ _ => ⟨k + 1, _, Or.inr ⟨rfl, rfl⟩, by omega, ?_⟩⟩
      rw [pow_succ 2 (k + 1)]; omega
    · apply Le.of_lt
      have c' : 2 ^ s < 2 ^ (k + 1) := Nat.pow_lt_pow_right (by norm_num) c
      have g := C1H hμ IH h2 h3 Nat.one_le_two_pow c' hn
        (U (r + 2 ^ s) (k + 1) (by omega) (by omega) (by omega))
      exact g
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
      have e : f μ (2 ^ (k + 1) + r + 2 ^ (k + 1)) = f μ (2 ^ (k + 1) + r) + f μ (2 ^ (k + 1))
          + h μ (2 ^ (k + 1) + r : ℕ) (2 ^ (k + 1) : ℕ) := by
        rw [f_pow, add_zero, fL h2 (by omega)]
      rw [hx']
      refine ⟨e.le, fun _ _ => ⟨k + 1, _, Or.inr ⟨rfl, rfl⟩, by omega, ?_⟩⟩
      rw [pow_succ 2 (k + 1)]; omega
    apply Le.of_lt
    rcases (Nat.lt_succ_iff.1 c).eq_or_lt with c | c
    · subst c
      have := PL_lt hμ h2 h3
      rw [f_pow]; linarith
    · have c' : 2 ^ s < 2 ^ k := Nat.pow_lt_pow_right (by norm_num) c
      exact C1L hμ IH h2 h3 Nat.one_le_two_pow c' hn
        (U (2 ^ k + r + 2 ^ s) k (by omega) (by omega) (by omega))

/-! ### No part is a power of two -/

variable (U : ∀ y t, 1 ≤ y → y + 2 ^ t = n → f μ (y + 2 ^ t) ≤ f μ y + h μ y (2 ^ t : ℕ))

include U in
lemma U2 (y t : ℕ) (hy : 1 ≤ y) (hn : y + 2 * 2 ^ t = n) :
    f μ (y + 2 * 2 ^ t) ≤ f μ y + h μ y (2 * 2 ^ t : ℕ) := by
  have := U y (t + 1) hy (by rw [pow_succ]; omega)
  rwa [show 2 ^ (t + 1) = 2 * 2 ^ t by ring] at this

include U in
lemma U4 (y t : ℕ) (hy : 1 ≤ y) (hn : y + 4 * 2 ^ t = n) :
    f μ (y + 4 * 2 ^ t) ≤ f μ y + h μ y (4 * 2 ^ t : ℕ) := by
  have := U y (t + 2) hy (by rw [show 2 ^ (t + 2) = 4 * 2 ^ t by ring]; omega)
  rwa [show 2 ^ (t + 2) = 4 * 2 ^ t by ring] at this

include hμ IH U in
lemma C2 {k A B a b : ℕ} (ha : a = A + 2 ^ k) (hb : b = B + 2 ^ k) (hA : 1 ≤ A) (hB : 1 ≤ B)
    (fa : f μ (A + 2 ^ k) = f μ A + h μ A (2 ^ k : ℕ))
    (fb : f μ (B + 2 ^ k) = f μ B + h μ B (2 ^ k : ℕ)) (hAB : B ≤ A)
    (c1 : A ≠ 2 ^ k) (c2 : B ≠ 2 ^ k) (c3 : A < 2 ^ k → 2 ^ k ≤ 2 * B)
    (hn : a + b = n) : LeS μ a b := by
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
    exact C2c hμ (by linarith) a3 AB (by linarith)
  · have a2 : (2:ℝ) ^ k < A := by exact_mod_cast a1
    rcases Nat.lt_or_gt_of_ne c2 with b1 | b1
    · have g := C2b hμ B1 (P := 2 ^ k) (A := A) (by exact_mod_cast b1) a2
        (by exact_mod_cast (by omega : B + 2 ≤ A))
      exact ⟨g.le, fun _ => g⟩
    · exact C2a hμ K1 (by exact_mod_cast b1) AB

include hμ IH U in
/-- `a` of type H with `P = 2Q`, `b` of type L, `Q = 2^k`. -/
lemma C3 {k A v : ℕ} (h1 : 2 ^ k ≤ A) (h2 : A < 2 ^ (k + 1)) (h4 : 1 ≤ v) (h5 : v < 2 ^ k)
    (hn : A + 2 ^ (k + 1) + (2 ^ k + v + 2 ^ k) = n) :
    LeS μ (A + 2 ^ (k + 1)) (2 ^ k + v + 2 ^ k) := by
  have fa := fH (μ := μ) h1 h2.le
  have fb := fL (μ := μ) h4 h5
  have ih := IH A (2 ^ k + v) (by omega) (by omega) (by omega)
  have e2 : 2 ^ (k + 1) = 2 * 2 ^ k := by ring
  have Q2 : (2:ℝ) ≤ 2 ^ k := by exact_mod_cast (by omega : 2 ≤ 2 ^ k)
  have A1 : (2:ℝ) ^ k ≤ A := by exact_mod_cast h1
  have A2 : (A:ℝ) < 2 * 2 ^ k := by exact_mod_cast e2 ▸ h2
  have V1 : (1:ℝ) ≤ v := by exact_mod_cast h4
  have V2 : (v:ℝ) < 2 ^ k := by exact_mod_cast h5
  have sT : ((A + 2 ^ (k + 1) : ℕ) : ℝ) + ((2 ^ k + v + 2 ^ k : ℕ) : ℝ)
      = A + (2 ^ k + v) + 3 * 2 ^ k := by push_cast; rw [pow_succ]; ring
  unfold LeS
  rw [fa, fb, sT]
  rcases le_total (A + v) (2 * 2 ^ k) with c | c
  · obtain ⟨C, hC⟩ : ∃ C, C = A + v := ⟨_, rfl⟩
    have C1 : 2 ^ k < C := by omega
    have CR : (C:ℝ) = A + v := by rw [hC]; push_cast; ring
    -- value at A + B
    have fAB : f μ (A + (2 ^ k + v)) = f μ C + h μ C (2 ^ k : ℕ) := by
      rcases c.eq_or_lt with c' | c'
      · have hC' : C = 2 ^ (k + 1) := by omega
        rw [show A + (2 ^ k + v) = 2 ^ k + 2 ^ (k + 1) by omega,
          fH le_rfl (by omega), hC', f_pow, f_pow, h_comm]
      · obtain ⟨w, hw⟩ := Nat.exists_eq_add_of_lt C1
        have := fL (μ := μ) (k := k) (r := w + 1) (by omega) (by omega)
        rw [show 2 ^ k + (w + 1) = C by omega] at this
        rw [show A + (2 ^ k + v) = C + 2 ^ k by omega, this]
    have i2 := IH C (2 * 2 ^ k) (by omega) (by omega) (by omega)
    have u := U2 U (C + 2 * 2 ^ k) k (by omega) (by omega)
    rw [← e2, f_pow, e2] at i2
    rw [show A + 2 ^ (k + 1) + (2 ^ k + v + 2 ^ k) = C + 2 * 2 ^ k + 2 * 2 ^ k by omega]
    have E := C3a hμ (A := A) (B := 2 ^ k + v) (Q := 2 ^ k) Q2 A1 A2 (by linarith) (by linarith)
      (by have : (A:ℝ) + v ≤ 2 * 2 ^ k := by exact_mod_cast c
          linarith)
    rw [show (A:ℝ) + (2 ^ k + v) - 2 ^ k = C by rw [CR]; ring] at E
    rw [fAB] at ih
    push_cast at ih i2 u ⊢
    rw [show (2:ℝ) ^ (k + 1) = 2 * 2 ^ k by ring]
    exact ⟨by linarith [E.1], fun H => by linarith [E.2 H]⟩
  · obtain ⟨C, hC⟩ : ∃ C, C + 2 ^ k = A + v := ⟨A + v - 2 ^ k, by omega⟩
    have CR : (C:ℝ) + 2 ^ k = A + v := by exact_mod_cast hC
    have fAB : f μ (A + (2 ^ k + v)) = f μ C + h μ C (2 ^ (k + 1) : ℕ) := by
      rw [← fH (by omega) (by omega)]
      congr 1; omega
    have i2 := IH C (2 ^ k) (by omega) (by omega) (by omega)
    have u := U4 U (C + 2 ^ k) k (by omega) (by omega)
    rw [f_pow] at i2
    rw [show A + 2 ^ (k + 1) + (2 ^ k + v + 2 ^ k) = C + 2 ^ k + 4 * 2 ^ k by omega]
    have E := C3b hμ (A := A) (B := 2 ^ k + v) (Q := 2 ^ k) Q2 A1 A2 (by linarith) (by linarith)
      (by have : 2 * (2:ℝ) ^ k ≤ A + v := by exact_mod_cast c
          linarith)
    rw [show (A:ℝ) + (2 ^ k + v) - 2 * 2 ^ k = C by linarith] at E
    rw [fAB] at ih
    push_cast at ih i2 u ⊢
    rw [show (2:ℝ) ^ (k + 1) = 2 * 2 ^ k by ring] at ih ⊢
    exact ⟨by linarith [E.1], fun H => by linarith [E.2 H]⟩

include hμ IH U in
/-- both of type L, `a = 4Q + r`, `b = 2Q + v`, `Q = 2^k`. -/
lemma C4 {k r v : ℕ} (h1 : 1 ≤ r) (h2 : r < 2 ^ (k + 1)) (h4 : 1 ≤ v) (h5 : v < 2 ^ k)
    (hn : 2 ^ (k + 1) + r + 2 ^ (k + 1) + (2 ^ k + v + 2 ^ k) = n) :
    f μ (2 ^ (k + 1) + r + 2 ^ (k + 1) + (2 ^ k + v + 2 ^ k))
      < f μ (2 ^ (k + 1) + r + 2 ^ (k + 1)) + f μ (2 ^ k + v + 2 ^ k)
      + h μ (2 ^ (k + 1) + r + 2 ^ (k + 1) : ℕ) (2 ^ k + v + 2 ^ k : ℕ) := by
  have fa := fL (μ := μ) h1 h2
  have fb := fL (μ := μ) h4 h5
  have e2 : 2 ^ (k + 1) = 2 * 2 ^ k := by ring
  have e2' : (2:ℝ) ^ (k + 1) = 2 * 2 ^ k := by ring
  have Q2 : (2:ℝ) ≤ 2 ^ k := by exact_mod_cast (by omega : 2 ≤ 2 ^ k)
  have R1 : (1:ℝ) ≤ r := by exact_mod_cast h1
  have R2 : (r:ℝ) < 2 * 2 ^ k := by exact_mod_cast e2 ▸ h2
  have V1 : (1:ℝ) ≤ v := by exact_mod_cast h4
  have V2 : (v:ℝ) < 2 ^ k := by exact_mod_cast h5
  rcases le_or_gt (2 ^ k) r with c | c
  · have R3 : (2:ℝ) ^ k ≤ r := by exact_mod_cast c
    have fA := fH (μ := μ) c h2.le
    obtain ⟨b, hb⟩ : ∃ b, b = 2 ^ k + v + 2 ^ k := ⟨_, rfl⟩
    have bR : (b:ℝ) = 2 * 2 ^ k + v := by rw [hb]; push_cast; ring
    rw [← hb] at hn ⊢
    have ih := IH r b h1 (by omega) (by omega)
    have u := U4 U (r + b) k (by omega) (by omega)
    rw [fa, add_comm (2 ^ (k + 1)) r, fA,
      show r + 2 ^ (k + 1) + 2 ^ (k + 1) + b = r + b + 4 * 2 ^ k by omega]
    have E := C4a hμ (r := r) (b := b) (Q := 2 ^ k) Q2 R3 R2 (by linarith) (by linarith)
    push_cast at ih u ⊢
    rw [e2', add_comm (r:ℝ) (2 * 2 ^ k), show 2 * 2 ^ k + (r:ℝ) + 2 * 2 ^ k = 4 * 2 ^ k + r by ring]
    linarith
  · have R3 : (r:ℝ) < 2 ^ k := by exact_mod_cast c
    have fA := fL (μ := μ) h1 c
    have ih := IH (2 ^ k + r) (2 ^ k + v) (by omega) (by omega) (by omega)
    have u := U4 U (2 ^ k + r + (2 ^ k + v)) k (by omega) (by omega)
    rw [fa, fb, show 2 ^ (k + 1) + r = 2 ^ k + r + 2 ^ k by omega, fA,
      show 2 ^ k + r + 2 ^ k + 2 ^ (k + 1) + (2 ^ k + v + 2 ^ k)
        = 2 ^ k + r + (2 ^ k + v) + 4 * 2 ^ k by omega]
    have E := C4b hμ (x := 2 ^ k + r) (y := 2 ^ k + v) (Q := 2 ^ k) Q2 (by linarith) (by linarith)
      (by linarith)
    push_cast at ih u ⊢
    rw [e2']
    linarith

end

lemma exp_eq {i j x : ℕ} (h1 : 2 ^ i ≤ x) (h2 : x < 2 ^ (i + 1)) (h3 : 2 ^ j ≤ x)
    (h4 : x < 2 ^ (j + 1)) : i = j := by
  have a := lt_of_pow_lt (h1.trans_lt h4)
  have b := lt_of_pow_lt (h3.trans_lt h2)
  omega

/-- Main inequality (Proposition 2, for every real `μ > 0`). -/
theorem main (hμ : 0 < μ) : ∀ n a b : ℕ, 1 ≤ a → 1 ≤ b → a + b = n → Le μ a b := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n IH0 =>
  have IH : ∀ a b, 1 ≤ a → 1 ≤ b → a + b < n → f μ (a + b) ≤ f μ a + f μ b + h μ a b :=
    fun a b h1 h2 h3 => (IH0 (a + b) h3 a b h1 h2 rfl).1
  have UL : ∀ y t, 1 ≤ y → y + 2 ^ t = n → Le μ y (2 ^ t) :=
    fun y t h1 h2 => Upow hμ IH y y t le_rfl h1 h2
  have U : ∀ y t, 1 ≤ y → y + 2 ^ t = n → f μ (y + 2 ^ t) ≤ f μ y + h μ y (2 ^ t : ℕ) := by
    intro y t h1 h2
    have := (UL y t h1 h2).1
    rwa [f_pow, add_zero] at this
  -- reduction to `b ≤ a`
  suffices H : ∀ a b, 1 ≤ a → 1 ≤ b → a + b = n → b ≤ a → Le μ a b by
    intro a b h1 h2 h3
    rcases le_total b a with c | c
    · exact H a b h1 h2 h3 c
    · exact (H b a h2 h1 (by omega) c).symm
  intro a b ha hb hn hba
  by_cases hbp : ∃ m, b = 2 ^ m
  · obtain ⟨m, rfl⟩ := hbp; exact UL a m ha hn
  by_cases hap : ∃ m, a = 2 ^ m
  · obtain ⟨m, rfl⟩ := hap; exact (UL b m hb (by omega)).symm
  have hat := (types ha).resolve_left hap
  have hbt := (types hb).resolve_left hbp
  apply LeS.le
  rcases hat with ⟨k, r, rfl, a1, a2⟩ | ⟨k, r, rfl, a1, a2⟩
  · -- a type H
    have pk := Nat.two_pow_pos k
    have e1 : 2 ^ (k + 1) = 2 * 2 ^ k := by ring
    have e2 : 2 ^ (k + 1 + 1) = 4 * 2 ^ k := by ring
    rcases Nat.lt_trichotomy b (2 ^ (k + 1)) with c | c | c
    · exact LeS.of_lt (C1H hμ IH a1 a2 hb c hn (U _ _ (by omega) (by omega)))
    · exact absurd ⟨_, c⟩ hbp
    rcases hbt with ⟨j, v, rfl, b1, b2⟩ | ⟨j, v, rfl, b1, b2⟩
    · have pj := Nat.two_pow_pos j
      have : k + 1 = j + 1 := exp_eq (x := v + 2 ^ (j + 1)) c.le (by omega) (by omega)
        (by rw [pow_succ]; omega)
      have : k = j := by omega
      subst this
      exact C2 hμ IH U rfl rfl (by omega) (by omega) (fH a1 a2.le) (fH b1 b2.le) (by omega)
        a2.ne b2.ne (fun _ => by omega) hn
    · have pj := Nat.two_pow_pos j
      have : k + 1 = j + 1 := exp_eq (x := 2 ^ j + v + 2 ^ j) c.le (by omega) (by rw [pow_succ]; omega)
        (by rw [show 2 ^ (j + 1 + 1) = 4 * 2 ^ j by ring]; omega)
      have : k = j := by omega
      subst this
      exact C3 hμ IH U a1 a2 b1 b2 hn
  · -- a type L
    have e1 : 2 ^ (k + 1) = 2 * 2 ^ k := by ring
    have e2 : 2 ^ (k + 1 + 1) = 4 * 2 ^ k := by ring
    rcases Nat.lt_trichotomy b (2 ^ k) with c | c | c
    · exact LeS.of_lt (C1L hμ IH a1 a2 hb c hn (U _ _ (by omega) (by omega)))
    · exact absurd ⟨_, c⟩ hbp
    rcases Nat.lt_trichotomy b (2 ^ (k + 1)) with d | d | d
    · rcases hbt with ⟨j, v, rfl, b1, b2⟩ | ⟨j, v, rfl, b1, b2⟩
      · have pj := Nat.two_pow_pos j
        have : k = j + 1 := exp_eq (x := v + 2 ^ (j + 1)) c.le d (by omega)
          (by rw [pow_succ]; omega)
        subst this
        exact C2 hμ IH U rfl rfl (by omega) (by omega) (fL a1 a2) (fH b1 b2.le) (by omega)
          (by omega) b2.ne (fun h => by omega) hn
      · have pj := Nat.two_pow_pos j
        have : k = j + 1 := exp_eq (x := 2 ^ j + v + 2 ^ j) c.le d (by rw [pow_succ]; omega)
          (by rw [show 2 ^ (j + 1 + 1) = 4 * 2 ^ j by ring]; omega)
        subst this
        exact LeS.of_lt (C4 hμ IH U a1 a2 b1 b2 hn)
    · exact absurd ⟨_, d⟩ hbp
    · rcases hbt with ⟨j, v, rfl, b1, b2⟩ | ⟨j, v, rfl, b1, b2⟩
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
        exact C2 hμ IH U rfl rfl (by omega) (by omega) (fL a1 a2) (fL b1 b2) (by omega)
          (by omega) (by omega) (fun h => by omega) hn

/-- The GFB splits do attain the value (every `μ`). -/
theorem GFB.eq {a b : ℕ} (ha : 1 ≤ a) (hb : 1 ≤ b) (H : GFB a b) :
    f μ (a + b) = f μ a + f μ b + h μ a b := by
  have key : ∀ s x : ℕ, 1 ≤ x → 2 ^ s ≤ 2 * x → x ≤ 2 ^ (s + 1) →
      f μ (2 ^ s + x) = f μ (2 ^ s) + f μ x + h μ (2 ^ s : ℕ) x := by
    intro s x hx H1 H2
    have ps := Nat.two_pow_pos s
    have H2' : x ≤ 2 * 2 ^ s := by rw [pow_succ] at H2; omega
    rcases lt_trichotomy x (2 ^ s) with c | c | c
    · obtain ⟨k, rfl⟩ : ∃ k, s = k + 1 := by
        rcases s with _ | k
        · simp at c; omega
        · exact ⟨k, rfl⟩
      rw [f_H (by rw [pow_succ] at H1; omega) c.le, f_pow, h_comm]; ring
    · subst c
      rw [show 2 ^ s + 2 ^ s = 2 ^ (s + 1) by ring, f_pow, f_pow, h_self]; ring
    · obtain ⟨w, hw⟩ := Nat.exists_eq_add_of_lt c
      rcases H2'.eq_or_lt with d | d
      · have : 2 ^ s + x = 2 ^ (s + 1) + 2 ^ s := by rw [pow_succ]; omega
        rw [this, f_H le_rfl (by rw [pow_succ]; omega), show x = 2 ^ (s + 1) by rw [pow_succ]; omega,
          f_pow, f_pow]; ring
      · have : 2 ^ s + x = 2 ^ (s + 1) + (w + 1) := by rw [pow_succ]; omega
        have e := f_L' (μ := μ) (k := s) (r := w + 1) (by omega) (by omega)
        rw [this, e, show 2 ^ s + (w + 1) = x by omega, f_pow, h_comm]; ring
  obtain ⟨s, x, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩, h2, h3⟩ := H
  · exact key s _ hb h2 h3
  · rw [add_comm, key s _ ha h2 h3, h_comm]; ring

end TreeBalW
