import Mathlib.Data.Int.GCD
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Order.Ring.Pow
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Tactic.Positivity.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Push
import Mathlib.Tactic.LinearCombination
import Mathlib.Data.Nat.GCD.Basic

/-!
# A sharp lower bound for the conductor of complete intersection numerical semigroups

Sets of natural numbers.  `glue a b S₁ S₂ = a S₁ + b S₂`.  `CI k S` says that `S` is obtained
from `ℕ` by `k` gluings in the sense of Delorme: at each step `a` is a nonzero element of `S₂`
that is not a minimal generator (a sum of two nonzero elements of `S₂`), `b` likewise in `S₁`,
and `gcd(a, b) = 1`.  By Delorme's theorem these are exactly the complete intersection numerical
semigroups, and the embedding dimension is `k + 1`; that identification is NOT proved here.
-/

open Set

namespace CIConductor

/-- The gluing `a S₁ + b S₂`. -/
def glue (a b : ℕ) (S₁ S₂ : Set ℕ) : Set ℕ :=
  {n | ∃ s₁ ∈ S₁, ∃ s₂ ∈ S₂, n = a * s₁ + b * s₂}

/-- `x` is a sum of two nonzero elements of `S`, i.e. a nonzero element that is not a
minimal generator. -/
def NonMin (S : Set ℕ) (x : ℕ) : Prop :=
  ∃ y ∈ S, ∃ z ∈ S, 0 < y ∧ 0 < z ∧ x = y + z

/-- `CI k S`: `S` is obtained from `ℕ` by `k` gluings. -/
inductive CI : ℕ → Set ℕ → Prop
  | nat : CI 0 univ
  | glue {k₁ k₂ : ℕ} {S₁ S₂ : Set ℕ} (a b : ℕ) :
      CI k₁ S₁ → CI k₂ S₂ → NonMin S₂ a → NonMin S₁ b → Nat.Coprime a b →
      CI (k₁ + k₂ + 1) (glue a b S₁ S₂)

/-- `m` is the multiplicity: the least nonzero element. -/
def IsMult (S : Set ℕ) (m : ℕ) : Prop :=
  m ∈ S ∧ 0 < m ∧ ∀ x ∈ S, 0 < x → m ≤ x

/-- `c` is the conductor: the least `c` with `[c, ∞) ⊆ S` (so the Frobenius number is `c - 1`). -/
def IsCond (S : Set ℕ) (c : ℕ) : Prop :=
  (∀ n, c ≤ n → n ∈ S) ∧ ∀ c', (∀ n, c' ≤ n → n ∈ S) → c ≤ c'

/-- additively closed and containing `0` -/
def Closed (S : Set ℕ) : Prop := 0 ∈ S ∧ ∀ x ∈ S, ∀ y ∈ S, x + y ∈ S

lemma IsMult.unique {S : Set ℕ} {m m' : ℕ} (h : IsMult S m) (h' : IsMult S m') : m = m' :=
  le_antisymm (h.2.2 _ h'.1 h'.2.1) (h'.2.2 _ h.1 h.2.1)

lemma IsCond.unique {S : Set ℕ} {c c' : ℕ} (h : IsCond S c) (h' : IsCond S c') : c = c' :=
  le_antisymm (h.2 _ h'.1) (h'.2 _ h.1)

lemma Closed.add_mul {S : Set ℕ} (hS : Closed S) {x a : ℕ} (hx : x ∈ S) (ha : a ∈ S) :
    ∀ j : ℕ, x + a * j ∈ S := by
  intro j
  induction j with
  | zero => simpa using hx
  | succ j ih =>
    have := hS.2 _ ih _ ha
    simpa [Nat.mul_succ, Nat.add_assoc] using this

lemma Closed.glue {S₁ S₂ : Set ℕ} (h₁ : Closed S₁) (h₂ : Closed S₂) (a b : ℕ) :
    Closed (glue a b S₁ S₂) := by
  refine ⟨⟨0, h₁.1, 0, h₂.1, by simp⟩, ?_⟩
  rintro x ⟨s₁, hs₁, s₂, hs₂, rfl⟩ y ⟨t₁, ht₁, t₂, ht₂, rfl⟩
  exact ⟨s₁ + t₁, h₁.2 _ hs₁ _ ht₁, s₂ + t₂, h₂.2 _ hs₂ _ ht₂, by ring⟩

lemma NonMin.mem {S : Set ℕ} (hS : Closed S) {x : ℕ} (h : NonMin S x) : x ∈ S := by
  obtain ⟨y, hy, z, hz, -, -, rfl⟩ := h
  exact hS.2 _ hy _ hz

lemma NonMin.two_mul_le {S : Set ℕ} {m x : ℕ} (hm : IsMult S m) (h : NonMin S x) :
    2 * m ≤ x := by
  obtain ⟨y, hy, z, hz, hy0, hz0, rfl⟩ := h
  have := hm.2.2 y hy hy0
  have := hm.2.2 z hz hz0
  omega

lemma IsCond.pred_not_mem {S : Set ℕ} {c : ℕ} (h : IsCond S c) (hc : 1 ≤ c) : c - 1 ∉ S := by
  intro hmem
  have : c ≤ c - 1 := h.2 (c - 1) (fun n hn => by
    rcases Nat.eq_or_lt_of_le hn with h' | h'
    · exact h' ▸ hmem
    · exact h.1 n (by omega))
  omega

lemma isMult_glue {S₁ S₂ : Set ℕ} {m₁ m₂ a b : ℕ} (h₁ : IsMult S₁ m₁) (h₂ : IsMult S₂ m₂)
    (c₁ : Closed S₁) (c₂ : Closed S₂) (ha : 0 < a) (hb : 0 < b) :
    IsMult (glue a b S₁ S₂) (min (a * m₁) (b * m₂)) := by
  refine ⟨?_, ?_, ?_⟩
  · rcases le_total (a * m₁) (b * m₂) with h | h
    · rw [min_eq_left h]; exact ⟨m₁, h₁.1, 0, c₂.1, by ring⟩
    · rw [min_eq_right h]; exact ⟨0, c₁.1, m₂, h₂.1, by ring⟩
  · exact lt_min (Nat.mul_pos ha h₁.2.1) (Nat.mul_pos hb h₂.2.1)
  · rintro x ⟨s₁, hs₁, s₂, hs₂, rfl⟩ hx
    rcases Nat.eq_zero_or_pos s₁ with h0 | h0
    · subst h0
      have hs₂0 : 0 < s₂ := by
        rcases Nat.eq_zero_or_pos s₂ with h | h
        · subst h; simp at hx
        · exact h
      have := h₂.2.2 s₂ hs₂ hs₂0
      have : b * m₂ ≤ b * s₂ := Nat.mul_le_mul_left b this
      exact le_trans (min_le_right _ _) (by omega)
    · have := h₁.2.2 s₁ hs₁ h0
      have : a * m₁ ≤ a * s₁ := Nat.mul_le_mul_left a this
      exact le_trans (min_le_left _ _) (by omega)

/-- Every `n ≥ a c₁ + b c₂ + (a-1)(b-1)` lies in the gluing. -/
lemma glue_upper {S₁ S₂ : Set ℕ} {c₁ c₂ a b : ℕ} (h₁ : IsCond S₁ c₁) (h₂ : IsCond S₂ c₂)
    (ha : 1 ≤ a) (hb : 1 ≤ b) (hab : Nat.Coprime a b) :
    ∀ n, a * c₁ + b * c₂ + (a - 1) * (b - 1) ≤ n → n ∈ glue a b S₁ S₂ := by
  intro n hn
  -- Bezout: a * u + b * v = 1 in ℤ
  have hg : Int.gcd (a : ℤ) (b : ℤ) = 1 := by simpa [Int.gcd_natCast_natCast] using hab
  set u := Int.gcdA (a : ℤ) (b : ℤ)
  set v := Int.gcdB (a : ℤ) (b : ℤ)
  have hbez : (a : ℤ) * u + (b : ℤ) * v = 1 := by
    have := Int.gcd_eq_gcd_ab (a : ℤ) (b : ℤ)
    rw [hg] at this; push_cast at this; linarith
  have haZ : (0 : ℤ) < a := by exact_mod_cast ha
  set r : ℤ := ((n : ℤ) * v - c₂) % a with hr
  have hr0 : 0 ≤ r := Int.emod_nonneg _ (ne_of_gt haZ)
  have hra : r < a := Int.emod_lt_of_pos _ haZ
  set q : ℤ := ((n : ℤ) * v - c₂) / a with hq
  have hdiv : ((n : ℤ) * v - c₂) = a * q + r := by
    rw [hq, hr]; exact (Int.mul_ediv_add_emod _ _).symm
  -- y = c₂ + r, and a * x = n - b * y
  set y : ℤ := c₂ + r
  set x : ℤ := n * u + b * q
  have hxy : (n : ℤ) = a * x + b * y := by
    have : (n : ℤ) = n * (a * u + b * v) := by rw [hbez]; ring
    simp only [x, y]
    have hr' : r = (n : ℤ) * v - c₂ - a * q := by linarith
    have h2 : (b : ℤ) * (c₂ + r) = b * (n * v - a * q) := by rw [hr']; ring
    rw [h2]; linarith [this]
  have hy0 : 0 ≤ y := by simp only [y]; positivity
  -- lower bound for x
  have hnZ : ((a * c₁ + b * c₂ + (a - 1) * (b - 1) : ℕ) : ℤ) ≤ n := by exact_mod_cast hn
  have hcast : ((a * c₁ + b * c₂ + (a - 1) * (b - 1) : ℕ) : ℤ)
      = a * c₁ + b * c₂ + (a - 1) * (b - 1) := by
    push_cast [Nat.cast_sub ha, Nat.cast_sub hb]; ring
  rw [hcast] at hnZ
  have hx : (c₁ : ℤ) ≤ x := by
    by_contra hcon
    push Not at hcon
    have hx' : x ≤ c₁ - 1 := by omega
    have : (a : ℤ) * x ≤ a * (c₁ - 1) := mul_le_mul_of_nonneg_left hx' haZ.le
    have hbZ : (0 : ℤ) ≤ b := by positivity
    have : (b : ℤ) * y ≤ b * (c₂ + a - 1) := by
      apply mul_le_mul_of_nonneg_left _ hbZ; simp only [y]; linarith
    nlinarith
  have hx0 : 0 ≤ x := le_trans (by positivity) hx
  refine ⟨x.toNat, h₁.1 _ (by omega), y.toNat, h₂.1 _ (by omega), ?_⟩
  have : ((a * x.toNat + b * y.toNat : ℕ) : ℤ) = n := by
    push_cast [Int.toNat_of_nonneg hx0, Int.toNat_of_nonneg hy0]; linarith
  exact_mod_cast this.symm

/-- The conductor of a gluing. -/
lemma isCond_glue {S₁ S₂ : Set ℕ} {c₁ c₂ a b : ℕ} (h₁ : IsCond S₁ c₁) (h₂ : IsCond S₂ c₂)
    (cl₁ : Closed S₁) (cl₂ : Closed S₂) (ha : a ∈ S₂) (hb : b ∈ S₁) (ha1 : 1 ≤ a) (hb1 : 1 ≤ b)
    (hab : Nat.Coprime a b) :
    IsCond (glue a b S₁ S₂) (a * c₁ + b * c₂ + (a - 1) * (b - 1)) := by
  refine ⟨glue_upper h₁ h₂ ha1 hb1 hab, ?_⟩
  intro c' hc'
  by_contra hlt
  push Not at hlt
  set C := a * c₁ + b * c₂ + (a - 1) * (b - 1)
  obtain ⟨s₁, hs₁, s₂, hs₂, hG⟩ := hc' (C - 1) (by omega)
  -- integer identity a s₁ + b s₂ = a (c₁ - 1) + b (c₂ - 1) + a b
  have hC1 : 1 ≤ C := by
    have : 0 < (a - 1) * (b - 1) ∨ True := Or.inr trivial
    -- C - 1 ≥ c' ≥ 0 and C > c' ≥ 0
    omega
  have hZ : (a : ℤ) * s₁ + b * s₂ = a * (c₁ - 1) + b * (c₂ - 1) + a * b := by
    have : ((C - 1 : ℕ) : ℤ) = ((a * s₁ + b * s₂ : ℕ) : ℤ) := by rw [hG]
    push_cast [Nat.cast_sub hC1] at this
    simp only [C] at this
    push_cast [Nat.cast_sub ha1, Nat.cast_sub hb1] at this
    linarith
  -- b ∣ s₁ - (c₁ - 1)
  have hbdvd : (b : ℤ) ∣ (s₁ : ℤ) - (c₁ - 1) := by
    have h1 : (b : ℤ) ∣ a * ((s₁ : ℤ) - (c₁ - 1)) := ⟨c₂ - 1 - s₂ + a, by linarith⟩
    have hg : Int.gcd (b : ℤ) (a : ℤ) = 1 := by
      rw [Int.gcd_natCast_natCast]; exact hab.symm
    exact Int.dvd_of_dvd_mul_right_of_gcd_one h1 hg
  obtain ⟨t, ht⟩ := hbdvd
  have hb0 : (b : ℤ) ≠ 0 := by exact_mod_cast (show b ≠ 0 by omega)
  have ha0 : (a : ℤ) ≠ 0 := by exact_mod_cast (show a ≠ 0 by omega)
  have h2 : (s₂ : ℤ) + a * (t - 1) = c₂ - 1 := by
    have : (b : ℤ) * (a * t) + b * s₂ = b * (c₂ - 1) + b * a := by
      have := hZ; rw [show (s₁ : ℤ) = b * t + (c₁ - 1) by linarith] at this; linarith
    have := mul_left_cancel₀ hb0 (show (b : ℤ) * (s₂ + a * (t - 1)) = b * (c₂ - 1) by linarith)
    exact this
  rcases le_or_gt 1 t with ht1 | ht1
  · -- c₂ - 1 = s₂ + a (t - 1) ∈ S₂
    have hc2 : 1 ≤ c₂ := by
      have : (0 : ℤ) ≤ a * (t - 1) := mul_nonneg (by positivity) (by linarith)
      have : (1 : ℤ) ≤ c₂ := by linarith [show (0 : ℤ) ≤ s₂ by positivity]
      exact_mod_cast this
    apply h₂.pred_not_mem hc2
    have hmem := cl₂.add_mul hs₂ ha (t - 1).toNat
    have : s₂ + a * (t - 1).toNat = c₂ - 1 := by
      have h3 : ((s₂ + a * (t - 1).toNat : ℕ) : ℤ) = ((c₂ - 1 : ℕ) : ℤ) := by
        push_cast [Int.toNat_of_nonneg (show (0 : ℤ) ≤ t - 1 by linarith), Nat.cast_sub hc2]
        linarith
      exact_mod_cast h3
    rw [← this]; exact hmem
  · -- c₁ - 1 = s₁ + b (-t) ∈ S₁
    have h1' : (s₁ : ℤ) + b * (-t) = c₁ - 1 := by linarith
    have hc1 : 1 ≤ c₁ := by
      have : (0 : ℤ) ≤ b * (-t) := mul_nonneg (by positivity) (by linarith)
      have : (1 : ℤ) ≤ c₁ := by linarith [show (0 : ℤ) ≤ s₁ by positivity]
      exact_mod_cast this
    apply h₁.pred_not_mem hc1
    have hmem := cl₁.add_mul hs₁ hb (-t).toNat
    have : s₁ + b * (-t).toNat = c₁ - 1 := by
      have h3 : ((s₁ + b * (-t).toNat : ℕ) : ℤ) = ((c₁ - 1 : ℕ) : ℤ) := by
        push_cast [Int.toNat_of_nonneg (show (0 : ℤ) ≤ -t by linarith), Nat.cast_sub hc1]
        linarith
      exact_mod_cast h3
    rw [← this]; exact hmem

/-! ## The inequality of arithmetic and geometric means, proved from Bernoulli's inequality -/

/-- Strict Bernoulli inequality. -/
lemma bernoulli_strict {h : ℝ} (h1 : -1 < h) (h0 : h ≠ 0) :
    ∀ n : ℕ, 1 ≤ n → 1 + ((n + 1 : ℕ) : ℝ) * h < (1 + h) ^ (n + 1) := by
  intro n hn
  induction n with
  | zero => omega
  | succ n ih =>
    rcases Nat.eq_zero_or_pos n with hn0 | hnp
    · subst hn0
      have : 0 < h ^ 2 := by positivity
      push_cast; nlinarith
    · have ih' := ih hnp
      have hpos : 0 < 1 + h := by linarith
      have : (1 + ((n + 1 : ℕ) : ℝ) * h) * (1 + h) < (1 + h) ^ (n + 1) * (1 + h) :=
        mul_lt_mul_of_pos_right ih' hpos
      have hsq : 0 ≤ ((n + 1 : ℕ) : ℝ) * h ^ 2 := by positivity
      rw [pow_succ (1 + h) (n + 1)]
      push_cast at this hsq ⊢
      nlinarith

/-- One step: `a s^n (n+1)^(n+1) ≤ (a+s)^(n+1) n^n` for `a, s ≥ 0`, strictly if `n ≥ 1`,
`s > 0` and `n a ≠ s`. -/
lemma amgm_step (n : ℕ) {a s : ℝ} (ha : 0 ≤ a) (hs : 0 ≤ s) :
    a * s ^ n * ((n + 1 : ℕ) : ℝ) ^ (n + 1) ≤ (a + s) ^ (n + 1) * (n : ℝ) ^ n ∧
      (1 ≤ n → 0 < s → (n : ℝ) * a ≠ s →
        a * s ^ n * ((n + 1 : ℕ) : ℝ) ^ (n + 1) < (a + s) ^ (n + 1) * (n : ℝ) ^ n) := by
  rcases Nat.eq_zero_or_pos n with hn0 | hnp
  · subst hn0
    refine ⟨by simp; linarith, fun h => by omega⟩
  have hnR : (0 : ℝ) < n := by exact_mod_cast hnp
  rcases eq_or_lt_of_le hs with hs0 | hsp
  · subst hs0
    refine ⟨?_, fun _ h => by linarith⟩
    rw [zero_pow (by omega), mul_zero, zero_mul]; positivity
  -- A = s / n > 0, h = (a - A) / ((n+1) A)
  set A : ℝ := s / n with hA
  have hAp : 0 < A := by positivity
  have hsA : s = n * A := by simp only [A]; field_simp
  set h : ℝ := (a - A) / ((n + 1 : ℕ) * A) with hh
  have hn1 : (0 : ℝ) < ((n + 1 : ℕ) : ℝ) := by positivity
  have hh1 : -1 < h := by
    rw [hh, lt_div_iff₀ (by positivity)]
    push_cast; nlinarith
  have key : A * (1 + h) = (a + s) / ((n + 1 : ℕ) : ℝ) := by
    rw [hh, hsA]; field_simp; push_cast; ring
  have hlin : A ^ (n + 1) * (1 + ((n + 1 : ℕ) : ℝ) * h) = a * A ^ n := by
    rw [hh]; field_simp; ring
  -- general identity turning `a A^n ≤ (A(1+h))^(n+1)` into the claim
  have hLHS : a * s ^ n * ((n + 1 : ℕ) : ℝ) ^ (n + 1)
      = (a * A ^ n) * ((n + 1 : ℕ) : ℝ) ^ (n + 1) * (n : ℝ) ^ n := by
    rw [hsA, mul_pow]; ring
  have hRHS : (a + s) ^ (n + 1) * (n : ℝ) ^ n
      = (A * (1 + h)) ^ (n + 1) * ((n + 1 : ℕ) : ℝ) ^ (n + 1) * (n : ℝ) ^ n := by
    rw [key, div_pow]; field_simp
  have hpos : 0 < ((n + 1 : ℕ) : ℝ) ^ (n + 1) * (n : ℝ) ^ n := by positivity
  refine ⟨?_, fun _ _ hne => ?_⟩
  · have hb := one_add_mul_le_pow (show (-2 : ℝ) ≤ h by linarith) (n + 1)
    have : a * A ^ n ≤ (A * (1 + h)) ^ (n + 1) := by
      rw [← hlin, mul_pow]
      exact mul_le_mul_of_nonneg_left hb (by positivity)
    rw [hLHS, hRHS, mul_assoc, mul_assoc (_ ^ (n + 1))]
    exact mul_le_mul_of_nonneg_right this hpos.le
  · have hh0 : h ≠ 0 := by
      intro h0
      apply hne
      rw [hh, div_eq_zero_iff] at h0
      rcases h0 with h0 | h0
      · have haA : a = A := by linarith
        rw [hsA, haA]
      · exfalso; have : (0 : ℝ) < ((n + 1 : ℕ) : ℝ) * A := by positivity
        linarith
    have hb := bernoulli_strict hh1 hh0 n hnp
    have : a * A ^ n < (A * (1 + h)) ^ (n + 1) := by
      rw [← hlin, mul_pow]
      exact mul_lt_mul_of_pos_left hb (by positivity)
    rw [hLHS, hRHS, mul_assoc, mul_assoc (_ ^ (n + 1))]
    exact mul_lt_mul_of_pos_right this hpos

lemma list_nonneg : ∀ (l : List ℝ), (∀ x ∈ l, 0 ≤ x) → 0 ≤ l.sum ∧ 0 ≤ l.prod
  | [], _ => by simp
  | a :: l, hl => by
    have ha : 0 ≤ a := hl a (by simp)
    obtain ⟨h1, h2⟩ := list_nonneg l (fun x hx => hl x (by simp [hx]))
    simp only [List.sum_cons, List.prod_cons]
    exact ⟨by linarith, mul_nonneg ha h2⟩

/-- AM-GM for a list of nonnegative reals, in polynomial form. -/
lemma amgm_list : ∀ (l : List ℝ), (∀ x ∈ l, 0 ≤ x) →
    l.prod * (l.length : ℝ) ^ l.length ≤ l.sum ^ l.length
  | [], _ => by simp
  | a :: l, hl => by
    have ha : 0 ≤ a := hl a (by simp)
    have hl' : ∀ x ∈ l, 0 ≤ x := fun x hx => hl x (by simp [hx])
    have ih := amgm_list l hl'
    have hs : 0 ≤ l.sum := (list_nonneg l hl').1
    have hp : 0 ≤ l.prod := (list_nonneg l hl').2
    obtain ⟨step, -⟩ := amgm_step l.length ha hs
    simp only [List.prod_cons, List.sum_cons, List.length_cons]
    have hnn : (0 : ℝ) < (l.length : ℝ) ^ l.length := by
      rcases Nat.eq_zero_or_pos l.length with h | h
      · simp [h]
      · positivity
    have : a * l.prod * ((l.length + 1 : ℕ) : ℝ) ^ (l.length + 1) * (l.length : ℝ) ^ l.length
        ≤ (a + l.sum) ^ (l.length + 1) * (l.length : ℝ) ^ l.length := by
      calc _ = a * (l.prod * (l.length : ℝ) ^ l.length) * ((l.length + 1 : ℕ) : ℝ) ^ (l.length + 1) := by ring
        _ ≤ a * l.sum ^ l.length * ((l.length + 1 : ℕ) : ℝ) ^ (l.length + 1) := by
          apply mul_le_mul_of_nonneg_right _ (by positivity)
          exact mul_le_mul_of_nonneg_left ih ha
        _ ≤ _ := step
    have := le_of_mul_le_mul_right this hnn
    push_cast at this ⊢
    linarith

/-- Weighted AM-GM in polynomial form:
`k^k X^k₁ Y^k₂ Z ≤ k₁^k₁ k₂^k₂ (X+Y+Z)^k` with `k = k₁ + k₂ + 1`. -/
lemma amgm3 (k₁ k₂ : ℕ) {X Y Z : ℝ} (hX : 0 ≤ X) (hY : 0 ≤ Y) (hZ : 0 ≤ Z) :
    ((k₁ + k₂ + 1 : ℕ) : ℝ) ^ (k₁ + k₂ + 1) * X ^ k₁ * Y ^ k₂ * Z
      ≤ (k₁ : ℝ) ^ k₁ * (k₂ : ℝ) ^ k₂ * (X + Y + Z) ^ (k₁ + k₂ + 1) := by
  set x : ℝ := X / k₁
  set y : ℝ := Y / k₂
  have hx : 0 ≤ x := by positivity
  have hy : 0 ≤ y := by positivity
  have hxX : (k₁ : ℝ) * x ≤ X := by
    rcases Nat.eq_zero_or_pos k₁ with h | h
    · simp [h, hX]
    · have : (k₁ : ℝ) ≠ 0 := by positivity
      simp only [x]; field_simp; exact le_refl _
  have hyY : (k₂ : ℝ) * y ≤ Y := by
    rcases Nat.eq_zero_or_pos k₂ with h | h
    · simp [h, hY]
    · have : (k₂ : ℝ) ≠ 0 := by positivity
      simp only [y]; field_simp; exact le_refl _
  have hxp : x ^ k₁ * (k₁ : ℝ) ^ k₁ = X ^ k₁ := by
    rcases Nat.eq_zero_or_pos k₁ with h | h
    · simp [h]
    · have : (k₁ : ℝ) ≠ 0 := by positivity
      simp only [x]; rw [div_pow]; field_simp
  have hyp : y ^ k₂ * (k₂ : ℝ) ^ k₂ = Y ^ k₂ := by
    rcases Nat.eq_zero_or_pos k₂ with h | h
    · simp [h]
    · have : (k₂ : ℝ) ≠ 0 := by positivity
      simp only [y]; rw [div_pow]; field_simp
  set l : List ℝ := List.replicate k₁ x ++ List.replicate k₂ y ++ [Z]
  have hl : ∀ t ∈ l, 0 ≤ t := by
    intro t ht
    simp only [l, List.mem_append, List.mem_replicate, List.mem_singleton] at ht
    rcases ht with ((⟨-, rfl⟩ | ⟨-, rfl⟩) | rfl) <;> assumption
  have h := amgm_list l hl
  have hlen : l.length = k₁ + k₂ + 1 := by simp [l]; try omega
  have hprod : l.prod = x ^ k₁ * y ^ k₂ * Z := by
    simp [l, List.prod_append, List.prod_replicate]; try ring
  have hsum : l.sum = k₁ * x + k₂ * y + Z := by
    simp [l, List.sum_append, List.sum_replicate]; try ring
  rw [hlen, hprod, hsum] at h
  have hmono : ((k₁ : ℝ) * x + k₂ * y + Z) ^ (k₁ + k₂ + 1) ≤ (X + Y + Z) ^ (k₁ + k₂ + 1) :=
    pow_le_pow_left₀ (by positivity) (by linarith) _
  have hk1 : (0 : ℝ) ≤ (k₁ : ℝ) ^ k₁ := by positivity
  have hk2 : (0 : ℝ) ≤ (k₂ : ℝ) ^ k₂ := by positivity
  calc ((k₁ + k₂ + 1 : ℕ) : ℝ) ^ (k₁ + k₂ + 1) * X ^ k₁ * Y ^ k₂ * Z
      = (k₁ : ℝ) ^ k₁ * (k₂ : ℝ) ^ k₂ *
          (x ^ k₁ * y ^ k₂ * Z * (((k₁ + k₂ + 1 : ℕ) : ℕ) : ℝ) ^ (k₁ + k₂ + 1)) := by
        rw [← hxp, ← hyp]; push_cast; ring
    _ ≤ (k₁ : ℝ) ^ k₁ * (k₂ : ℝ) ^ k₂ * ((k₁ : ℝ) * x + k₂ * y + Z) ^ (k₁ + k₂ + 1) := by
        apply mul_le_mul_of_nonneg_left _ (by positivity)
        push_cast at h ⊢; exact h
    _ ≤ _ := mul_le_mul_of_nonneg_left hmono (by positivity)

/-- The key inductive inequality `c/m ≥ c₁/m₁ + c₂/m₂ + a/m₂ - 1` when `m = a m₁ < b m₂`. -/
lemma step_ineq {a b m₁ m₂ c₁ c₂ : ℕ} (ha : 1 ≤ a) (hm₁ : 1 ≤ m₁) (hm₂ : 1 ≤ m₂)
    (hlt : a * m₁ < b * m₂) :
    ((c₁ : ℝ) / m₁ + c₂ / m₂ + (a : ℝ) / m₂ - 1) * (a * m₁)
      ≤ a * c₁ + b * c₂ + ((a : ℝ) - 1) * ((b : ℝ) - 1) := by
  have hm₁' : (1 : ℝ) ≤ m₁ := by exact_mod_cast hm₁
  have hm₂' : (1 : ℝ) ≤ m₂ := by exact_mod_cast hm₂
  have ha' : (1 : ℝ) ≤ a := by exact_mod_cast ha
  have hlt' : (a : ℝ) * m₁ + 1 ≤ b * m₂ := by exact_mod_cast hlt
  have hc₂ : (0 : ℝ) ≤ c₂ := by positivity
  have hm₂pos : (0 : ℝ) < m₂ := by linarith
  have hm₁pos : (0 : ℝ) < m₁ := by linarith
  -- multiply out by m₂
  have goal' : (c₁ * a * m₂ + c₂ * a * m₁ + a * a * m₁ - a * m₁ * m₂ : ℝ)
      ≤ (a * c₁ + b * c₂ + ((a : ℝ) - 1) * ((b : ℝ) - 1)) * m₂ := by
    nlinarith [mul_nonneg (sub_nonneg.2 hlt') (sub_nonneg.2 ha'),
      mul_nonneg (sub_nonneg.2 (le_trans (by linarith) hlt' : (a : ℝ) * m₁ ≤ b * m₂)) hc₂,
      mul_nonneg (mul_nonneg (sub_nonneg.2 hm₁') (sub_nonneg.2 hm₂')) (by linarith : (0:ℝ) ≤ a)]
  have : ((c₁ : ℝ) / m₁ + c₂ / m₂ + (a : ℝ) / m₂ - 1) * (a * m₁) * m₂
      = c₁ * a * m₂ + c₂ * a * m₁ + a * a * m₁ - a * m₁ * m₂ := by
    field_simp; try ring
  nlinarith

/-- The invariant carried through the induction. -/
theorem ci_invariant {k : ℕ} {S : Set ℕ} (h : CI k S) :
    Closed S ∧ ∃ m c : ℕ, IsMult S m ∧ IsCond S c ∧
      (k : ℝ) ^ k * m ≤ ((c : ℝ) / m + k) ^ k := by
  induction h with
  | nat =>
    refine ⟨⟨trivial, fun _ _ _ _ => trivial⟩, 1, 0, ⟨trivial, one_pos, fun x _ hx => hx⟩,
      ⟨fun _ _ => trivial, fun _ _ => Nat.zero_le _⟩, by simp⟩
  | @glue k₁ k₂ S₁ S₂ a b h₁ h₂ na nb hab ih₁ ih₂ =>
    obtain ⟨cl₁, m₁, c₁, hm₁, hc₁, hi₁⟩ := ih₁
    obtain ⟨cl₂, m₂, c₂, hm₂, hc₂, hi₂⟩ := ih₂
    have ha2 := na.two_mul_le hm₂
    have hb2 := nb.two_mul_le hm₁
    have hm₁p := hm₁.2.1
    have hm₂p := hm₂.2.1
    have ha1 : 1 ≤ a := by omega
    have hb1 : 1 ≤ b := by omega
    refine ⟨cl₁.glue cl₂ a b, min (a * m₁) (b * m₂), a * c₁ + b * c₂ + (a - 1) * (b - 1),
      isMult_glue hm₁ hm₂ cl₁ cl₂ (by omega) (by omega),
      isCond_glue hc₁ hc₂ cl₁ cl₂ (na.mem cl₂) (nb.mem cl₁) ha1 hb1 hab, ?_⟩
    -- a m₁ ≠ b m₂
    have hne : a * m₁ ≠ b * m₂ := by
      intro heq
      have : a ∣ m₂ := hab.dvd_of_dvd_mul_left ⟨m₁, by rw [heq]; try ring⟩
      have := Nat.le_of_dvd hm₂p this
      omega
    set c := a * c₁ + b * c₂ + (a - 1) * (b - 1)
    have hcR : (c : ℝ) = a * c₁ + b * c₂ + ((a : ℝ) - 1) * ((b : ℝ) - 1) := by
      simp only [c]; push_cast [Nat.cast_sub ha1, Nat.cast_sub hb1]; ring
    -- general closing argument given Φ ≥ Φ₁ + Φ₂ + r, with m₁ m₂ r = m
    have close : ∀ (m : ℕ) (r : ℝ), 0 < m → 0 ≤ r → (m₁ : ℝ) * m₂ * r = m →
        (c₁ : ℝ) / m₁ + k₁ + ((c₂ : ℝ) / m₂ + k₂) + r ≤ (c : ℝ) / m + ((k₁ + k₂ + 1 : ℕ) : ℝ) →
        ((k₁ + k₂ + 1 : ℕ) : ℝ) ^ (k₁ + k₂ + 1) * m ≤
          ((c : ℝ) / m + ((k₁ + k₂ + 1 : ℕ) : ℝ)) ^ (k₁ + k₂ + 1) := by
      intro m r hm hr hprod hΦ
      have hX : (0 : ℝ) ≤ (c₁ : ℝ) / m₁ + k₁ := by positivity
      have hY : (0 : ℝ) ≤ (c₂ : ℝ) / m₂ + k₂ := by positivity
      have am := amgm3 k₁ k₂ hX hY hr
      have hk1 : (0 : ℝ) < (k₁ : ℝ) ^ k₁ := by
        rcases Nat.eq_zero_or_pos k₁ with h | h
        · simp [h]
        · positivity
      have hk2 : (0 : ℝ) < (k₂ : ℝ) ^ k₂ := by
        rcases Nat.eq_zero_or_pos k₂ with h | h
        · simp [h]
        · positivity
      have hmon : ((c₁ : ℝ) / m₁ + k₁ + ((c₂ : ℝ) / m₂ + k₂) + r) ^ (k₁ + k₂ + 1)
          ≤ ((c : ℝ) / m + ((k₁ + k₂ + 1 : ℕ) : ℝ)) ^ (k₁ + k₂ + 1) :=
        pow_le_pow_left₀ (by positivity) hΦ _
      set K : ℝ := ((k₁ + k₂ + 1 : ℕ) : ℝ) ^ (k₁ + k₂ + 1)
      have hK : 0 ≤ K := by positivity
      -- K m₁ m₂ r k₁^k₁ k₂^k₂ ≤ K X^k₁ Y^k₂ r ≤ k₁^k₁ k₂^k₂ (X+Y+r)^k
      have s1 : K * ((k₁ : ℝ) ^ k₁ * m₁) * ((k₂ : ℝ) ^ k₂ * m₂) * r ≤
          K * ((c₁ : ℝ) / m₁ + k₁) ^ k₁ * ((c₂ : ℝ) / m₂ + k₂) ^ k₂ * r := by
        apply mul_le_mul_of_nonneg_right _ hr
        rw [mul_assoc K, mul_assoc K]
        apply mul_le_mul_of_nonneg_left _ hK
        exact mul_le_mul hi₁ hi₂ (by positivity) (by positivity)
      have s2 : (k₁ : ℝ) ^ k₁ * (k₂ : ℝ) ^ k₂ * (K * m) ≤
          (k₁ : ℝ) ^ k₁ * (k₂ : ℝ) ^ k₂ *
            ((c : ℝ) / m + ((k₁ + k₂ + 1 : ℕ) : ℝ)) ^ (k₁ + k₂ + 1) := by
        have : (k₁ : ℝ) ^ k₁ * (k₂ : ℝ) ^ k₂ * (K * m)
            = K * ((k₁ : ℝ) ^ k₁ * m₁) * ((k₂ : ℝ) ^ k₂ * m₂) * r := by
          rw [← hprod]; ring
        rw [this]
        calc _ ≤ _ := s1
          _ ≤ _ := am
          _ ≤ _ := mul_le_mul_of_nonneg_left hmon (by positivity)
      exact le_of_mul_le_mul_left s2 (by positivity)
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · -- m = a m₁, r = a / m₂
      rw [min_eq_left hlt.le]
      apply close (a * m₁) ((a : ℝ) / m₂) (by positivity) (by positivity)
        (by push_cast; field_simp)
      have hs := step_ineq (c₁ := c₁) (c₂ := c₂) ha1 hm₁p hm₂p hlt
      rw [← hcR] at hs
      have : (c₁ : ℝ) / m₁ + c₂ / m₂ + a / m₂ - 1 ≤ c / (a * m₁) := by
        rw [le_div_iff₀ (by positivity)]; linarith
      push_cast; linarith
    · -- m = b m₂, r = b / m₁ (symmetric)
      rw [min_eq_right hlt.le]
      apply close (b * m₂) ((b : ℝ) / m₁) (by positivity) (by positivity)
        (by push_cast; field_simp)
      have hs := step_ineq (a := b) (b := a) (m₁ := m₂) (m₂ := m₁) (c₁ := c₂) (c₂ := c₁)
        hb1 hm₂p hm₁p hlt
      have hcR' : (c : ℝ) = b * c₂ + a * c₁ + ((b : ℝ) - 1) * ((a : ℝ) - 1) := by
        rw [hcR]; ring
      rw [← hcR'] at hs
      have : (c₂ : ℝ) / m₂ + c₁ / m₁ + b / m₁ - 1 ≤ c / (b * m₂) := by
        rw [le_div_iff₀ (by positivity)]; linarith
      push_cast; linarith

/-- Existence of multiplicity and conductor. -/
theorem ci_exists {k : ℕ} {S : Set ℕ} (h : CI k S) : ∃ m c, IsMult S m ∧ IsCond S c := by
  obtain ⟨-, m, c, hm, hc, -⟩ := ci_invariant h
  exact ⟨m, c, hm, hc⟩

/-- **Main theorem.**  If `S` is obtained from `ℕ` by `k` gluings, with multiplicity `m` and
conductor `c` (Frobenius number `c - 1`), then `k^k m^(k+1) ≤ (c + k m)^k`, i.e.
`c ≥ k m (m^(1/k) - 1)`. -/
theorem conductor_bound {k : ℕ} {S : Set ℕ} (h : CI k S) {m c : ℕ} (hm : IsMult S m)
    (hc : IsCond S c) : k ^ k * m ^ (k + 1) ≤ (c + k * m) ^ k := by
  obtain ⟨-, m', c', hm', hc', hi⟩ := ci_invariant h
  obtain rfl := hm.unique hm'
  obtain rfl := hc.unique hc'
  have hmpos : (0 : ℝ) < m := by exact_mod_cast hm.2.1
  have : (k : ℝ) ^ k * m * m ^ k ≤ ((c : ℝ) / m + k) ^ k * m ^ k :=
    mul_le_mul_of_nonneg_right hi (by positivity)
  rw [← mul_pow, add_mul, div_mul_cancel₀ _ hmpos.ne'] at this
  have : ((k ^ k * m ^ (k + 1) : ℕ) : ℝ) ≤ (((c + k * m) ^ k : ℕ) : ℝ) := by
    push_cast; rw [pow_succ]; linarith
  exact_mod_cast this

/-- The same bound for every `c'` with `[c', ∞) ⊆ S`. -/
theorem conductor_bound' {k : ℕ} {S : Set ℕ} (h : CI k S) {m c' : ℕ} (hm : IsMult S m)
    (hc' : ∀ n, c' ≤ n → n ∈ S) : k ^ k * m ^ (k + 1) ≤ (c' + k * m) ^ k := by
  obtain ⟨m₀, c, -, hc⟩ := ci_exists h
  exact le_trans (conductor_bound h hm hc)
    (Nat.pow_le_pow_left (by have := hc.2 c' hc'; omega) _)

/-- Equality forces `m` to be a perfect `k`-th power. -/
theorem eq_imp_perfect_pow {k m c : ℕ} (hk : 1 ≤ k) (hm : 0 < m)
    (heq : (c + k * m) ^ k = k ^ k * m ^ (k + 1)) : ∃ q, m = q ^ k := by
  have hdvd : (k * m) ^ k ∣ (c + k * m) ^ k := ⟨m, by rw [heq]; ring⟩
  rw [Nat.pow_dvd_pow_iff (by omega)] at hdvd
  obtain ⟨q, hq⟩ := hdvd
  refine ⟨q, ?_⟩
  rw [hq, mul_pow] at heq
  have hpos : 0 < (k * m) ^ k := by positivity
  have : (k * m) ^ k * q ^ k = (k * m) ^ k * m := by rw [heq]; ring
  exact (Nat.eq_of_mul_eq_mul_left hpos this).symm

/-- The extremal semigroups `T q k`: `T q 0 = ℕ`, `T q (k+1) = q · T q k + (q^(k+1) + 1) · ℕ`.
(`T q k = ⟨q^k, q^k + q^(k-1), …, q^k + q, q^k + 1⟩`.) -/
def T (q : ℕ) : ℕ → Set ℕ
  | 0 => univ
  | k + 1 => glue q (q ^ (k + 1) + 1) (T q k) univ

theorem T_spec (q : ℕ) (hq : 2 ≤ q) (k : ℕ) :
    CI k (T q k) ∧ Closed (T q k) ∧ IsMult (T q k) (q ^ k) ∧ IsCond (T q k) (k * q ^ k * (q - 1)) ∧
      q ^ k ∈ T q k ∧ q ^ k + 1 ∈ T q k := by
  induction k with
  | zero =>
    refine ⟨CI.nat, ⟨trivial, fun _ _ _ _ => trivial⟩, ⟨trivial, by simp, fun x _ hx => by simpa⟩,
      ⟨fun _ _ => trivial, fun _ _ => by simp⟩, trivial, trivial⟩
  | succ k ih =>
    obtain ⟨hci, hcl, hm, hc, hqk, hqk1⟩ := ih
    have clN : Closed (univ : Set ℕ) := ⟨trivial, fun _ _ _ _ => trivial⟩
    have multN : IsMult (univ : Set ℕ) 1 := ⟨trivial, one_pos, fun x _ hx => hx⟩
    have condN : IsCond (univ : Set ℕ) 0 := ⟨fun _ _ => trivial, fun _ _ => Nat.zero_le _⟩
    have naq : NonMin univ q := ⟨1, trivial, q - 1, trivial, one_pos, by omega, by omega⟩
    have nb : NonMin (T q k) (q ^ (k + 1) + 1) := by
      refine ⟨q ^ k + 1, hqk1, q ^ k * (q - 1), ?_, by positivity, ?_, ?_⟩
      · have := hcl.add_mul hcl.1 hqk (q - 1); simpa [mul_comm] using this
      · have : 0 < q ^ k := by positivity
        exact Nat.mul_pos this (by omega)
      · have hq' : q = (q - 1) + 1 := by omega
        have h1 : q ^ (k + 1) = q ^ k * q := pow_succ q k
        have h2 : q ^ k * q = q ^ k * (q - 1) + q ^ k := by
          calc q ^ k * q = q ^ k * ((q - 1) + 1) := by rw [← hq']
            _ = _ := by ring
        omega
    have hcop : Nat.Coprime q (q ^ (k + 1) + 1) := by
      rw [show q ^ (k + 1) + 1 = 1 + q * q ^ k by ring, Nat.coprime_add_mul_left_right]
      exact Nat.coprime_one_right q
    refine ⟨CI.glue q _ hci CI.nat naq nb hcop, hcl.glue clN _ _, ?_, ?_, ?_, ?_⟩
    · have := isMult_glue (a := q) (b := q ^ (k + 1) + 1) hm multN hcl clN (by omega)
        (by positivity)
      have hmin : min (q * q ^ k) ((q ^ (k + 1) + 1) * 1) = q ^ (k + 1) := by
        rw [min_eq_left (by rw [pow_succ]; nlinarith)]; ring
      rwa [hmin] at this
    · have := isCond_glue (a := q) (b := q ^ (k + 1) + 1) hc condN hcl clN (naq.mem clN)
        (nb.mem hcl) (by omega) (by omega) hcop
      have e : q * (k * q ^ k * (q - 1)) + (q ^ (k + 1) + 1) * 0 + (q - 1) * (q ^ (k + 1) + 1 - 1)
          = (k + 1) * q ^ (k + 1) * (q - 1) := by
        rw [Nat.add_sub_cancel, pow_succ]; ring
      rw [← e]; exact this
    · exact ⟨q ^ k, hqk, 0, trivial, by ring⟩
    · exact ⟨0, hcl.1, 1, trivial, by ring⟩

/-- `T q k` attains the bound with equality. -/
theorem T_attains (q : ℕ) (hq : 2 ≤ q) (k : ℕ) :
    CI k (T q k) ∧ IsMult (T q k) (q ^ k) ∧ IsCond (T q k) (k * q ^ k * (q - 1)) ∧
      (k * q ^ k * (q - 1) + k * q ^ k) ^ k = k ^ k * (q ^ k) ^ (k + 1) := by
  obtain ⟨h1, -, h2, h3, -, -⟩ := T_spec q hq k
  refine ⟨h1, h2, h3, ?_⟩
  have hq' : q = (q - 1) + 1 := by omega
  have : k * q ^ k * (q - 1) + k * q ^ k = k * q ^ (k + 1) := by
    calc k * q ^ k * (q - 1) + k * q ^ k = k * q ^ k * ((q - 1) + 1) := by ring
      _ = k * q ^ k * q := by rw [← hq']
      _ = k * q ^ (k + 1) := by rw [pow_succ]; ring
  rw [this, mul_pow, ← pow_mul, ← pow_mul]
  ring_nf

/-- **Theorem (equality).** For `k ≥ 1` and `m ≥ 1`, some `S` obtained by `k` gluings has
multiplicity `m` and attains equality iff `m = q^k` for some `q ≥ 2`. -/
theorem equality_iff (k m : ℕ) (hk : 1 ≤ k) :
    (∃ S c, CI k S ∧ IsMult S m ∧ IsCond S c ∧ (c + k * m) ^ k = k ^ k * m ^ (k + 1)) ↔
      ∃ q, 2 ≤ q ∧ m = q ^ k := by
  constructor
  · rintro ⟨S, c, hS, hm, hc, heq⟩
    obtain ⟨q, rfl⟩ := eq_imp_perfect_pow hk hm.2.1 heq
    refine ⟨q, ?_, rfl⟩
    -- q ≥ 2: the multiplicity of a proper gluing is ≥ 2 (in fact ≥ 2^k)
    by_contra hq
    push Not at hq
    rcases (show q = 0 ∨ q = 1 by omega) with rfl | rfl
    · exact absurd hm.2.1 (by simp [zero_pow (by omega : k ≠ 0)])
    · -- m = 1 means 1 ∈ S, so S = ℕ, conductor 0, equality gives k^k = k^k·... check
      have h1 : (1 : ℕ) ^ k = 1 := one_pow k
      rw [h1] at heq hm
      -- S contains 1, closed, so S = ℕ and c = 0
      obtain ⟨hcl, -⟩ := ci_invariant hS
      have hall : ∀ n, n ∈ S := by
        intro n
        have := hcl.add_mul hcl.1 hm.1 n
        simpa using this
      have hc0 : c = 0 := le_antisymm (hc.2 0 (fun n _ => hall n)) (Nat.zero_le _)
      subst hc0
      -- but S is a proper gluing: its multiplicity is ≥ 2
      cases hS with
      | nat => omega
      | @glue k₁ k₂ S₁ S₂ a b h₁ h₂ na nb hab =>
        obtain ⟨cl₁, m₁, c₁, hm₁, -, -⟩ := ci_invariant h₁
        obtain ⟨cl₂, m₂, c₂, hm₂, -, -⟩ := ci_invariant h₂
        have := isMult_glue (a := a) (b := b) hm₁ hm₂ cl₁ cl₂
          (by have := na.two_mul_le hm₂; have := hm₂.2.1; omega)
          (by have := nb.two_mul_le hm₁; have := hm₁.2.1; omega)
        have hmeq := hm.unique this
        have := na.two_mul_le hm₂
        have := nb.two_mul_le hm₁
        have := hm₁.2.1
        have := hm₂.2.1
        have : 2 ≤ min (a * m₁) (b * m₂) := le_min (by nlinarith) (by nlinarith)
        omega
  · rintro ⟨q, hq, rfl⟩
    obtain ⟨h1, h2, h3, h4⟩ := T_attains q hq k
    exact ⟨T q k, _, h1, h2, h3, h4⟩


/-! ## Uniqueness of the extremal semigroup -/

lemma glue_comm (a b : ℕ) (S₁ S₂ : Set ℕ) : glue a b S₁ S₂ = glue b a S₂ S₁ := by
  ext n
  constructor
  · rintro ⟨s₁, h₁, s₂, h₂, rfl⟩; exact ⟨s₂, h₂, s₁, h₁, by ring⟩
  · rintro ⟨s₂, h₂, s₁, h₁, rfl⟩; exact ⟨s₁, h₁, s₂, h₂, by ring⟩

lemma ci_zero {S : Set ℕ} (h : CI 0 S) : S = univ := by
  cases h with
  | nat => rfl

/-- Multiplicity `1` only for `ℕ` itself. -/
lemma ci_mult_one {k : ℕ} {S : Set ℕ} (h : CI k S) (hm : IsMult S 1) : k = 0 ∧ S = univ := by
  cases h with
  | nat => exact ⟨rfl, rfl⟩
  | @glue k₁ k₂ S₁ S₂ a b h₁ h₂ na nb hab =>
    exfalso
    obtain ⟨cl₁, m₁, c₁, hm₁, -, -⟩ := ci_invariant h₁
    obtain ⟨cl₂, m₂, c₂, hm₂, -, -⟩ := ci_invariant h₂
    have ha := na.two_mul_le hm₂
    have hb := nb.two_mul_le hm₁
    have := hm₁.2.1
    have := hm₂.2.1
    have hg := isMult_glue (a := a) (b := b) hm₁ hm₂ cl₁ cl₂ (by omega) (by omega)
    have := hm.unique hg
    have : 2 ≤ min (a * m₁) (b * m₂) := le_min (by nlinarith) (by nlinarith)
    omega

/-- Equality case of the two-block AM-GM. -/
lemma amgm2_eq (k₁ : ℕ) (hk₁ : 1 ≤ k₁) {X Z : ℝ} (hX : 0 ≤ X) (hZ : 0 < Z)
    (heq : ((k₁ + 1 : ℕ) : ℝ) ^ (k₁ + 1) * X ^ k₁ * Z = (k₁ : ℝ) ^ k₁ * (X + Z) ^ (k₁ + 1)) :
    X = k₁ * Z := by
  obtain ⟨-, hstrict⟩ := amgm_step k₁ hZ.le hX
  rcases eq_or_lt_of_le hX with hX0 | hXp
  · exfalso
    subst hX0
    rw [zero_pow (by omega), mul_zero, zero_mul, zero_add] at heq
    have : 0 < (k₁ : ℝ) ^ k₁ * Z ^ (k₁ + 1) := by
      have : (0 : ℝ) < k₁ := by exact_mod_cast hk₁
      positivity
    linarith
  by_contra hne
  have := hstrict hk₁ hXp (fun h => hne (by linarith))
  rw [add_comm Z X] at this
  linarith [show ((k₁ + 1 : ℕ) : ℝ) ^ (k₁ + 1) * X ^ k₁ * Z = Z * X ^ k₁ * ((k₁ + 1 : ℕ) : ℝ) ^ (k₁ + 1) by ring,
    show (k₁ : ℝ) ^ k₁ * (X + Z) ^ (k₁ + 1) = (X + Z) ^ (k₁ + 1) * (k₁ : ℝ) ^ k₁ by ring]

/-- The glue step of the uniqueness proof, for the orientation `a m₁ < b m₂`. -/
lemma uniq_core {k₁ k₂ : ℕ} {S₁ S₂ : Set ℕ} {a b m₁ m₂ c₁ c₂ : ℕ}
    (h₁ : CI k₁ S₁) (h₂ : CI k₂ S₂) (na : NonMin S₂ a) (nb : NonMin S₁ b)
    (hm₁ : IsMult S₁ m₁) (hm₂ : IsMult S₂ m₂)
    (hi₁ : (k₁ : ℝ) ^ k₁ * m₁ ≤ ((c₁ : ℝ) / m₁ + k₁) ^ k₁)
    (hi₂ : (k₂ : ℝ) ^ k₂ * m₂ ≤ ((c₂ : ℝ) / m₂ + k₂) ^ k₂)
    (IH₁ : 1 ≤ k₁ → ((c₁ : ℝ) / m₁ + k₁) ^ k₁ = (k₁ : ℝ) ^ k₁ * m₁ →
      ∃ q, S₁ = T q k₁ ∧ m₁ = q ^ k₁)
    (hlt : a * m₁ < b * m₂)
    (heq : ((a * c₁ + b * c₂ + ((a : ℝ) - 1) * ((b : ℝ) - 1)) / (a * m₁) + ((k₁ + k₂ + 1 : ℕ) : ℝ))
        ^ (k₁ + k₂ + 1) = ((k₁ + k₂ + 1 : ℕ) : ℝ) ^ (k₁ + k₂ + 1) * (a * m₁)) :
    ∃ q, glue a b S₁ S₂ = T q (k₁ + k₂ + 1) ∧ a * m₁ = q ^ (k₁ + k₂ + 1) := by
  have ha2 := na.two_mul_le hm₂
  have hb2 := nb.two_mul_le hm₁
  have hm₁p := hm₁.2.1
  have hm₂p := hm₂.2.1
  have ha1 : 1 ≤ a := by omega
  set k : ℕ := k₁ + k₂ + 1 with hk
  set X : ℝ := (c₁ : ℝ) / m₁ + k₁
  set Y : ℝ := (c₂ : ℝ) / m₂ + k₂
  set r : ℝ := (a : ℝ) / m₂
  set cR : ℝ := a * c₁ + b * c₂ + ((a : ℝ) - 1) * ((b : ℝ) - 1)
  set Φ : ℝ := cR / (a * m₁) + (k : ℝ)
  have hXn : 0 ≤ X := by positivity
  have hYn : 0 ≤ Y := by positivity
  have hrp : 0 < r := by positivity
  have hm₁R : (0 : ℝ) < m₁ := by exact_mod_cast hm₁p
  have hm₂R : (0 : ℝ) < m₂ := by exact_mod_cast hm₂p
  have haR : (0 : ℝ) < a := by exact_mod_cast ha1
  have hmR : (0 : ℝ) < a * m₁ := by positivity
  -- Step 1
  have hs := step_ineq (c₁ := c₁) (c₂ := c₂) ha1 hm₁p hm₂p hlt
  have hstep : X + Y + r ≤ Φ := by
    have : (c₁ : ℝ) / m₁ + c₂ / m₂ + a / m₂ - 1 ≤ cR / (a * m₁) := by
      rw [le_div_iff₀ hmR]; linarith
    simp only [X, Y, r, Φ, hk]; push_cast; linarith
  have hΦn : 0 ≤ Φ := le_trans (by positivity) hstep
  have am := amgm3 k₁ k₂ hXn hYn hrp.le
  have hk1 : (0 : ℝ) < (k₁ : ℝ) ^ k₁ := by
    rcases Nat.eq_zero_or_pos k₁ with h | h
    · simp [h]
    · positivity
  have hk2 : (0 : ℝ) < (k₂ : ℝ) ^ k₂ := by
    rcases Nat.eq_zero_or_pos k₂ with h | h
    · simp [h]
    · positivity
  set K : ℝ := ((k : ℕ) : ℝ) ^ k
  have hKp : 0 < K := by positivity
  have hprod : (m₁ : ℝ) * m₂ * r = a * m₁ := by simp only [r]; field_simp
  have hmon : (X + Y + r) ^ k ≤ Φ ^ k := pow_le_pow_left₀ (by positivity) hstep _
  have s1 : K * ((k₁ : ℝ) ^ k₁ * m₁) * ((k₂ : ℝ) ^ k₂ * m₂) * r ≤ K * X ^ k₁ * Y ^ k₂ * r := by
    apply mul_le_mul_of_nonneg_right _ hrp.le
    rw [mul_assoc K, mul_assoc K]
    exact mul_le_mul_of_nonneg_left (mul_le_mul hi₁ hi₂ (by positivity) (by positivity)) hKp.le
  have hΦeq : Φ ^ k = K * (a * m₁) := by simpa [Φ, K, hk] using heq
  have hleft : K * ((k₁ : ℝ) ^ k₁ * m₁) * ((k₂ : ℝ) ^ k₂ * m₂) * r
      = (k₁ : ℝ) ^ k₁ * (k₂ : ℝ) ^ k₂ * Φ ^ k := by
    rw [hΦeq, ← hprod]; ring
  -- all inequalities in the chain are equalities
  have e1 : (X + Y + r) ^ k = Φ ^ k := by
    apply le_antisymm hmon
    have := le_trans (le_trans s1 am) le_rfl
    rw [hleft] at this
    exact le_of_mul_le_mul_left this (by positivity)
  have e2 : K * X ^ k₁ * Y ^ k₂ * r = (k₁ : ℝ) ^ k₁ * (k₂ : ℝ) ^ k₂ * (X + Y + r) ^ k := by
    apply le_antisymm am
    rw [e1, ← hleft]; exact s1
  have e3 : K * ((k₁ : ℝ) ^ k₁ * m₁) * ((k₂ : ℝ) ^ k₂ * m₂) * r = K * X ^ k₁ * Y ^ k₂ * r := by
    apply le_antisymm s1
    rw [e2, e1, ← hleft]
  have hsum : X + Y + r = Φ :=
    (pow_left_inj₀ (by positivity) hΦn (show k ≠ 0 by omega)).1 e1
  -- the identity behind Step 1
  have hid : (Φ - X - Y - r) * (a * m₁ * m₂) = c₂ * (b * m₂ - a * m₁) +
      ((a : ℝ) - 1) * (b * m₂ - a * m₁ - 1) + a * ((m₁ : ℝ) - 1) * ((m₂ : ℝ) - 1) + ((m₂ : ℝ) - 1) := by
    simp only [Φ, X, Y, r, cR, hk]; push_cast; field_simp; ring
  rw [show Φ - X - Y - r = 0 by linarith, zero_mul] at hid
  have hlt' : (a : ℝ) * m₁ + 1 ≤ b * m₂ := by exact_mod_cast hlt
  have t1 : (0 : ℝ) ≤ c₂ * (b * m₂ - a * m₁) := mul_nonneg (by positivity) (by linarith)
  have t2 : (0 : ℝ) ≤ ((a : ℝ) - 1) * (b * m₂ - a * m₁ - 1) :=
    mul_nonneg (by have h1a : (1 : ℝ) ≤ a := (by exact_mod_cast ha1)
                   linarith) (by linarith)
  have t3 : (0 : ℝ) ≤ a * ((m₁ : ℝ) - 1) * ((m₂ : ℝ) - 1) := by
    have : (1 : ℝ) ≤ m₁ := by exact_mod_cast hm₁p
    have : (1 : ℝ) ≤ m₂ := by exact_mod_cast hm₂p
    apply mul_nonneg (mul_nonneg haR.le (by linarith)) (by linarith)
  have t4 : (0 : ℝ) ≤ (m₂ : ℝ) - 1 := by
    have : (1 : ℝ) ≤ m₂ := by exact_mod_cast hm₂p
    linarith
  have hm₂1 : m₂ = 1 := by
    have : (m₂ : ℝ) - 1 = 0 := by linarith
    have : (m₂ : ℝ) = 1 := by linarith
    exact_mod_cast this
  have hb' : b * m₂ = a * m₁ + 1 := by
    have h2 : ((a : ℝ) - 1) * (b * m₂ - a * m₁ - 1) = 0 := by linarith
    have ha2R : (2 : ℝ) ≤ a := by
      have : 2 * m₂ ≤ a := ha2
      rw [hm₂1] at this; exact_mod_cast (by omega : 2 ≤ a)
    rcases mul_eq_zero.1 h2 with h | h
    · linarith
    · have : (b : ℝ) * m₂ = a * m₁ + 1 := by linarith
      exact_mod_cast this
  have hc₂0 : (c₂ : ℝ) = 0 := by
    have h1 : (c₂ : ℝ) * (b * m₂ - a * m₁) = 0 := by linarith
    rcases mul_eq_zero.1 h1 with h | h
    · exact h
    · linarith
  obtain ⟨hk₂0, rfl⟩ := ci_mult_one h₂ (hm₂1 ▸ hm₂)
  subst hk₂0
  subst hm₂1
  have hb1 : b = a * m₁ + 1 := by simpa using hb'
  have hY0 : Y = 0 := by simp [Y, hc₂0]
  have hr : r = a := by simp [r]
  -- X^k₁ = k₁^k₁ m₁
  have hX : X ^ k₁ = (k₁ : ℝ) ^ k₁ * m₁ := by
    have h := e3
    simp only [pow_zero, Nat.cast_zero, Nat.cast_one, mul_one] at h
    have hK' : 0 < K * r := by positivity
    have : (K * r) * ((k₁ : ℝ) ^ k₁ * m₁) = (K * r) * X ^ k₁ := by linear_combination h
    exact (mul_left_cancel₀ hK'.ne' this).symm
  rcases Nat.eq_zero_or_pos k₁ with hk₁0 | hk₁p
  · subst hk₁0
    have hS₁ := ci_zero h₁
    subst hS₁
    have hm₁1 : m₁ = 1 := (hm₁.unique ⟨trivial, one_pos, fun x _ hx => hx⟩)
    subst hm₁1
    refine ⟨a, ?_, by ring⟩
    rw [hb1]
    show glue a (a * 1 + 1) univ univ = glue a (a ^ (0 + 1) + 1) (T a 0) univ
    simp [T]
  · -- AM-GM equality: X = k₁ a
    have e2' := e2
    rw [hY0, hr] at e2'
    simp only [pow_zero, Nat.cast_zero, mul_one, add_zero] at e2'
    have hXa : X = k₁ * a := by
      apply amgm2_eq k₁ hk₁p hXn haR
      have : K = ((k₁ + 1 : ℕ) : ℝ) ^ (k₁ + 1) := by simp [K, hk]
      rw [← this]; linarith [e2']
    have hm₁a : (m₁ : ℝ) = (a : ℝ) ^ k₁ := by
      rw [hXa, mul_pow] at hX
      exact (mul_left_cancel₀ (by positivity) hX).symm
    obtain ⟨q, hS₁, hq⟩ := IH₁ hk₁p hX
    have hqa : q = a := by
      have : q ^ k₁ = a ^ k₁ := by
        have : (m₁ : ℝ) = (a ^ k₁ : ℕ) := by push_cast; exact hm₁a
        have : m₁ = a ^ k₁ := by exact_mod_cast this
        rw [← hq, this]
      exact Nat.pow_left_injective (by omega) this
    subst hqa
    refine ⟨q, ?_, ?_⟩
    · rw [hS₁, hb1, hq]
      show glue q (q * q ^ k₁ + 1) (T q k₁) univ = T q (k₁ + 0 + 1)
      simp only [T, pow_succ]
      ring_nf
    · rw [hq]; ring

/-- **Uniqueness.** A set obtained by `k ≥ 1` gluings that attains equality in
`conductor_bound` is `T q k` with `m = q^k`. -/
theorem unique_extremal {k : ℕ} {S : Set ℕ} (h : CI k S) :
    1 ≤ k → ∀ {m c : ℕ}, IsMult S m → IsCond S c → (c + k * m) ^ k = k ^ k * m ^ (k + 1) →
      ∃ q, S = T q k ∧ m = q ^ k := by
  -- real form of the statement, proved by induction
  suffices H : ∀ {k : ℕ} {S : Set ℕ}, CI k S → 1 ≤ k → ∀ {m c : ℕ}, IsMult S m → IsCond S c →
      ((c : ℝ) / m + k) ^ k = (k : ℝ) ^ k * m → ∃ q, S = T q k ∧ m = q ^ k by
    intro hk m c hm hc heq
    apply H h hk hm hc
    have hmR : (0 : ℝ) < m := by exact_mod_cast hm.2.1
    have heqR : (((c : ℝ) + k * m)) ^ k = (k : ℝ) ^ k * m ^ (k + 1) := by exact_mod_cast heq
    have : ((c : ℝ) / m + k) ^ k * m ^ k = (k : ℝ) ^ k * m * m ^ k := by
      rw [← mul_pow, add_mul, div_mul_cancel₀ _ hmR.ne', heqR, pow_succ]; ring
    exact mul_right_cancel₀ (by positivity) this
  intro k S h
  induction h with
  | nat => intro hk; omega
  | @glue k₁ k₂ S₁ S₂ a b h₁ h₂ na nb hab ih₁ ih₂ =>
    intro _ m c hm hc heq
    obtain ⟨cl₁, m₁, c₁, hm₁, hc₁, hi₁⟩ := ci_invariant h₁
    obtain ⟨cl₂, m₂, c₂, hm₂, hc₂, hi₂⟩ := ci_invariant h₂
    have ha2 := na.two_mul_le hm₂
    have hb2 := nb.two_mul_le hm₁
    have hm₁p := hm₁.2.1
    have hm₂p := hm₂.2.1
    have ha1 : 1 ≤ a := by omega
    have hb1 : 1 ≤ b := by omega
    have hmg := isMult_glue (a := a) (b := b) hm₁ hm₂ cl₁ cl₂ (by omega) (by omega)
    have hcg := isCond_glue hc₁ hc₂ cl₁ cl₂ (na.mem cl₂) (nb.mem cl₁) ha1 hb1 hab
    obtain rfl := hm.unique hmg
    obtain rfl := hc.unique hcg
    have hcR : ((a * c₁ + b * c₂ + (a - 1) * (b - 1) : ℕ) : ℝ)
        = a * c₁ + b * c₂ + ((a : ℝ) - 1) * ((b : ℝ) - 1) := by
      push_cast [Nat.cast_sub ha1, Nat.cast_sub hb1]; ring
    have hne : a * m₁ ≠ b * m₂ := by
      intro heq'
      have : a ∣ m₂ := hab.dvd_of_dvd_mul_left ⟨m₁, by rw [heq']; try ring⟩
      have := Nat.le_of_dvd hm₂p this
      omega
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · rw [min_eq_left hlt.le] at heq ⊢
      rw [hcR] at heq
      push_cast at heq
      exact uniq_core h₁ h₂ na nb hm₁ hm₂ hi₁ hi₂ (fun hk h => ih₁ hk hm₁ hc₁ h) hlt
        (by push_cast; exact heq)
    · rw [min_eq_right hlt.le] at heq ⊢
      rw [hcR] at heq
      push_cast at heq
      have heq' : ((b * c₂ + a * c₁ + ((b : ℝ) - 1) * ((a : ℝ) - 1)) / (b * m₂)
          + ((k₂ + k₁ + 1 : ℕ) : ℝ)) ^ (k₂ + k₁ + 1)
          = ((k₂ + k₁ + 1 : ℕ) : ℝ) ^ (k₂ + k₁ + 1) * (b * m₂) := by
        rw [show k₂ + k₁ + 1 = k₁ + k₂ + 1 by ring]
        push_cast
        convert heq using 3; ring
      obtain ⟨q, hq1, hq2⟩ := uniq_core h₂ h₁ nb na hm₂ hm₁ hi₂ hi₁
        (fun hk h => ih₂ hk hm₂ hc₂ h) hlt heq'
      refine ⟨q, ?_, ?_⟩
      · rw [glue_comm, hq1, show k₂ + k₁ + 1 = k₁ + k₂ + 1 by ring]
      · rw [hq2, show k₂ + k₁ + 1 = k₁ + k₂ + 1 by ring]

end CIConductor

#print axioms CIConductor.conductor_bound
#print axioms CIConductor.conductor_bound'
#print axioms CIConductor.equality_iff
#print axioms CIConductor.T_attains
#print axioms CIConductor.unique_extremal
