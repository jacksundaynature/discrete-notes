import Thm2Order
import Thm3LogLog

/-!
# Explicit constants in the upper bounds of the last sentence of Theorem 2 (AMR-2026-052)

`log M_{2p}(m) ≤ 4 (32p)^p m^p` and `log M_{2p+1}(m) ≤ 19 (32(p + 1))^p m^p log m` for `m ≥ 2`
(logarithms to base 2), from Theorem 3 (`thm3`) and explicit bounds for `a_r(m)`.
-/

open Finset

namespace OneCat

namespace S052

/-- One step of the recursion: `a_{r+2}(m) + 2 ≤ 4m(r + 3)(a_r(m) + 2)` for `m ≥ 2`. -/
lemma ar_step {m : ℕ} (hm : 2 ≤ m) (r : ℕ) :
    ar m (r + 2) + 2 ≤ 4 * m * ((r : ℝ) + 3) * (ar m r + 2) := by
  have hm2 : (2 : ℝ) ≤ m := by exact_mod_cast hm
  have h0 := ar_nonneg (by omega : 1 ≤ m) r
  have hr0 : (0 : ℝ) ≤ r := Nat.cast_nonneg r
  have hl : Real.logb 2 ((r : ℝ) + 3) ≤ (r : ℝ) + 3 := t3_logb_le (by positivity)
  rw [ar_succ_succ]
  have hB2 : 2 ≤ ar m r + 2 := by linarith
  have q1 : 2 * (m : ℝ) * Real.logb 2 ((r : ℝ) + 3) ≤ 2 * m * ((r : ℝ) + 3) :=
    mul_le_mul_of_nonneg_left hl (by positivity)
  have q2 : 2 * (m : ℝ) * ((r : ℝ) + 3) * 2 ≤ 2 * m * ((r : ℝ) + 3) * (ar m r + 2) :=
    mul_le_mul_of_nonneg_left hB2 (by positivity)
  have q3 : 0 ≤ (m : ℝ) * (ar m r + 2) := mul_nonneg (by linarith) (by linarith)
  have q4 : 0 ≤ (m : ℝ) * r := mul_nonneg (by linarith) hr0
  linarith

/-- `a_{2q+1}(m) + 2 ≤ (8(q + 1)m)^(q+1)` for `m ≥ 2`. -/
lemma ar_odd_bound {m : ℕ} (hm : 2 ≤ m) :
    ∀ q : ℕ, ar m (2 * q + 1) + 2 ≤ (8 * ((q : ℝ) + 1) * m) ^ (q + 1)
  | 0 => by
    have hm2 : (2 : ℝ) ≤ m := by exact_mod_cast hm
    have e : ar m (2 * 0 + 1) = 2 * m := rfl
    rw [e]
    push_cast
    nlinarith
  | q + 1 => by
    have hm2 : (2 : ℝ) ≤ m := by exact_mod_cast hm
    have ih := ar_odd_bound hm q
    have hq : (0 : ℝ) ≤ q := Nat.cast_nonneg q
    have hs := ar_step hm (2 * q + 1)
    rw [show 2 * q + 1 + 2 = 2 * (q + 1) + 1 by ring] at hs
    have e1 : 4 * (m : ℝ) * (((2 * q + 1 : ℕ) : ℝ) + 3) = 8 * ((q : ℝ) + 2) * m := by
      push_cast; ring
    rw [e1] at hs
    have h1 : (8 * ((q : ℝ) + 1) * m) ^ (q + 1) ≤ (8 * ((q : ℝ) + 2) * m) ^ (q + 1) :=
      pow_le_pow_left₀ (by positivity) (by nlinarith) _
    have h2 := mul_le_mul_of_nonneg_left (ih.trans h1) (by positivity : (0 : ℝ) ≤ 8 * ((q : ℝ) + 2) * m)
    have e2 : (8 * (((q + 1 : ℕ) : ℝ) + 1) * m) ^ (q + 1 + 1) =
        8 * ((q : ℝ) + 2) * m * (8 * ((q : ℝ) + 2) * m) ^ (q + 1) := by
      push_cast; rw [pow_succ]; ring
    rw [e2]
    linarith

/-- `a_{2p}(m) + 2 ≤ 3 (8(p + 1)m)^p log m` for `m ≥ 2`. -/
lemma ar_even_bound {m : ℕ} (hm : 2 ≤ m) :
    ∀ p : ℕ, ar m (2 * p) + 2 ≤ 3 * (8 * ((p : ℝ) + 1) * m) ^ p * Real.logb 2 m
  | 0 => by
    have hm2 : (2 : ℝ) ≤ m := by exact_mod_cast hm
    have hlm : 1 ≤ Real.logb 2 (m : ℝ) := by
      rw [Real.le_logb_iff_rpow_le one_lt_two (by linarith), Real.rpow_one]; exact hm2
    have e : ar m (2 * 0) = Real.logb 2 m := rfl
    rw [e, pow_zero]
    linarith
  | p + 1 => by
    have hm2 : (2 : ℝ) ≤ m := by exact_mod_cast hm
    have hlm : 1 ≤ Real.logb 2 (m : ℝ) := by
      rw [Real.le_logb_iff_rpow_le one_lt_two (by linarith), Real.rpow_one]; exact hm2
    have ih := ar_even_bound hm p
    have hp : (0 : ℝ) ≤ p := Nat.cast_nonneg p
    have hs := ar_step hm (2 * p)
    rw [show 2 * p + 2 = 2 * (p + 1) by ring] at hs
    have e1 : 4 * (m : ℝ) * (((2 * p : ℕ) : ℝ) + 3) ≤ 8 * ((p : ℝ) + 2) * m := by
      push_cast; nlinarith
    have hA0 : 0 ≤ ar m (2 * p) + 2 := by
      have := ar_nonneg (by omega : 1 ≤ m) (2 * p); linarith
    have h1 : (8 * ((p : ℝ) + 1) * m) ^ p ≤ (8 * ((p : ℝ) + 2) * m) ^ p :=
      pow_le_pow_left₀ (by positivity) (by nlinarith) _
    have h1' : 3 * (8 * ((p : ℝ) + 1) * m) ^ p * Real.logb 2 m ≤
        3 * (8 * ((p : ℝ) + 2) * m) ^ p * Real.logb 2 m :=
      mul_le_mul_of_nonneg_right (by linarith) (by linarith)
    have h2 : 4 * (m : ℝ) * (((2 * p : ℕ) : ℝ) + 3) * (ar m (2 * p) + 2) ≤
        8 * ((p : ℝ) + 2) * m * (3 * (8 * ((p : ℝ) + 2) * m) ^ p * Real.logb 2 m) :=
      mul_le_mul e1 (ih.trans h1') hA0 (by positivity)
    have e2 : 3 * (8 * (((p + 1 : ℕ) : ℝ) + 1) * m) ^ (p + 1) * Real.logb 2 m =
        8 * ((p : ℝ) + 2) * m * (3 * (8 * ((p : ℝ) + 2) * m) ^ p * Real.logb 2 m) := by
      push_cast; rw [pow_succ]; ring
    rw [e2]
    linarith

/-- The part of `B7 k m` without `a_{k-1}(m)`: `(11 + 4 log k)⌈log m⌉ + 2 + log k ≤ (13 + 5k) m`. -/
lemma b7_rest {k m : ℕ} (hk : 2 ≤ k) (hm : 2 ≤ m) :
    (11 + 4 * Real.logb 2 k) * (Nat.clog 2 m : ℝ) + 2 + Real.logb 2 k ≤ (13 + 5 * (k : ℝ)) * m := by
  have hk2 : (2 : ℝ) ≤ k := by exact_mod_cast hk
  have hm2 : (2 : ℝ) ≤ m := by exact_mod_cast hm
  have hclog : ((Nat.clog 2 m : ℕ) : ℝ) ≤ m := by
    have : Nat.clog 2 m ≤ m := Nat.clog_le_of_le_pow (Nat.lt_two_pow_self).le
    exact_mod_cast this
  have hlk : Real.logb 2 (k : ℝ) ≤ k := t3_logb_le (by linarith)
  have hlk0 : 0 ≤ Real.logb 2 (k : ℝ) := Real.logb_nonneg one_lt_two (by linarith)
  have h3 : (11 + 4 * Real.logb 2 k) * (Nat.clog 2 m : ℝ) ≤ (11 + 4 * k) * m :=
    mul_le_mul (by linarith) hclog (Nat.cast_nonneg _) (by linarith)
  nlinarith

/-- **Theorem 2, last sentence, upper bound for `k = 2p` with an explicit constant.**
`log M_{2p}(m) ≤ 4 (32p)^p m^p` for `p ≥ 1` and `m ≥ 2`. -/
theorem upper_even_explicit {p m : ℕ} (hp : 1 ≤ p) (hm : 2 ≤ m) :
    Real.logb 2 (Mk (2 * p) m) ≤ 4 * (32 * p : ℝ) ^ p * (m : ℝ) ^ p := by
  obtain ⟨q, rfl⟩ : ∃ q, p = q + 1 := ⟨p - 1, by omega⟩
  have hm2 : (2 : ℝ) ≤ m := by exact_mod_cast hm
  have hq : (0 : ℝ) ≤ q := Nat.cast_nonneg q
  have hT := thm3 (2 * (q + 1)) m (by omega) hm
  rw [show 2 * (q + 1) - 1 = 2 * q + 1 by omega] at hT
  have ha := ar_odd_bound hm q
  have hr := b7_rest (k := 2 * (q + 1)) (by omega) hm
  set X : ℝ := (8 * ((q : ℝ) + 1) * m) ^ (q + 1) with hX
  have hX1 : 8 * ((q : ℝ) + 1) * m ≤ X :=
    le_self_pow₀ (by nlinarith) (by omega)
  have hqm : 0 ≤ (q : ℝ) * m := mul_nonneg hq (by linarith)
  have hB : B7 (2 * (q + 1)) m ≤ 6 * X := by
    unfold B7
    rw [show 2 * (q + 1) - 1 = 2 * q + 1 by omega]
    push_cast at hr ⊢
    nlinarith
  have hp2 : (0 : ℝ) ≤ 2 ^ (2 * q + 1) := by positivity
  have h1 := mul_le_mul_of_nonneg_left hB hp2
  have e2 : (2 : ℝ) ^ (2 * q + 1) = 2 * 4 ^ q := by
    rw [pow_succ, pow_mul, show ((2 : ℝ) ^ 2) = 4 by norm_num, mul_comm]
  have e3a : (32 * ((q + 1 : ℕ) : ℝ)) ^ (q + 1) * (m : ℝ) ^ (q + 1) = 4 ^ (q + 1) * X := by
    rw [hX, ← mul_pow, ← mul_pow]; congr 1; push_cast; ring
  have e3 : 4 * (32 * ((q + 1 : ℕ) : ℝ)) ^ (q + 1) * (m : ℝ) ^ (q + 1) = 16 * 4 ^ q * X := by
    rw [show 4 * (32 * ((q + 1 : ℕ) : ℝ)) ^ (q + 1) * (m : ℝ) ^ (q + 1) =
      4 * ((32 * ((q + 1 : ℕ) : ℝ)) ^ (q + 1) * (m : ℝ) ^ (q + 1)) by ring, e3a, pow_succ]
    ring
  rw [e3]
  rw [e2] at h1 hT
  have h4 : (1 : ℝ) ≤ 4 ^ q * X :=
    one_le_mul_of_one_le_of_one_le (one_le_pow₀ (by norm_num)) (by nlinarith)
  linarith

/-- **Theorem 2, last sentence, upper bound for `k = 2p + 1` with an explicit constant.**
`log M_{2p+1}(m) ≤ 19 (32(p + 1))^p m^p log m` for `p ≥ 1` and `m ≥ 2`. -/
theorem upper_odd_explicit {p m : ℕ} (hp : 1 ≤ p) (hm : 2 ≤ m) :
    Real.logb 2 (Mk (2 * p + 1) m) ≤
      19 * (32 * ((p : ℝ) + 1)) ^ p * ((m : ℝ) ^ p * Real.logb 2 m) := by
  have hm2 : (2 : ℝ) ≤ m := by exact_mod_cast hm
  have hlm : 1 ≤ Real.logb 2 (m : ℝ) := by
    rw [Real.le_logb_iff_rpow_le one_lt_two (by linarith), Real.rpow_one]; exact hm2
  have hp0 : (1 : ℝ) ≤ p := by exact_mod_cast hp
  have hT := thm3 (2 * p + 1) m (by omega) hm
  rw [show 2 * p + 1 - 1 = 2 * p by omega] at hT
  have ha := ar_even_bound hm p
  have hr := b7_rest (k := 2 * p + 1) (by omega) hm
  set Y : ℝ := (8 * ((p : ℝ) + 1) * m) ^ p with hY
  have hY1 : 8 * ((p : ℝ) + 1) * m ≤ Y := le_self_pow₀ (by nlinarith) (by omega)
  set X : ℝ := Y * Real.logb 2 m with hX
  have hY0 : 0 ≤ Y := le_trans (by positivity) hY1
  have hXY : Y ≤ X := by rw [hX]; exact le_mul_of_one_le_right hY0 hlm
  have hpm : 0 ≤ (p : ℝ) * m := mul_nonneg (by linarith) (by linarith)
  have hB : B7 (2 * p + 1) m ≤ 18 * X := by
    unfold B7
    rw [show 2 * p + 1 - 1 = 2 * p by omega]
    push_cast at hr ⊢
    have : 3 * Y * Real.logb 2 m = 3 * X := by rw [hX]; ring
    nlinarith
  have hp2 : (0 : ℝ) ≤ 2 ^ (2 * p) := by positivity
  have h1 := mul_le_mul_of_nonneg_left hB hp2
  have e2 : (2 : ℝ) ^ (2 * p) = 4 ^ p := by rw [pow_mul]; norm_num
  have e3 : 19 * (32 * ((p : ℝ) + 1)) ^ p * ((m : ℝ) ^ p * Real.logb 2 m) = 19 * 4 ^ p * X := by
    rw [hX, hY, show (8 * ((p : ℝ) + 1) * m) ^ p = (8 * ((p : ℝ) + 1)) ^ p * (m : ℝ) ^ p from
      mul_pow _ _ _, show (32 * ((p : ℝ) + 1)) ^ p = 4 ^ p * (8 * ((p : ℝ) + 1)) ^ p by
      rw [← mul_pow]; congr 1; ring]
    ring
  rw [e3]
  rw [e2] at h1 hT
  have h4 : (1 : ℝ) ≤ 4 ^ p * X :=
    one_le_mul_of_one_le_of_one_le (one_le_pow₀ (by norm_num)) (by nlinarith)
  nlinarith

/-- **Theorem 2, last sentence, `k = 2p`, with explicit constants.** For `p ≥ 1` and `m ≥ 8p`,
`m^p ≤ (8p)^p log M_{2p}(m)` and `log M_{2p}(m) ≤ 4 (32p)^p m^p`. -/
theorem thm2_order_even_explicit {p m : ℕ} (hp : 1 ≤ p) (hm : 8 * p ≤ m) :
    (m : ℝ) ^ p ≤ (8 * p : ℝ) ^ p * Real.logb 2 (Mk (2 * p) m) ∧
      Real.logb 2 (Mk (2 * p) m) ≤ 4 * (32 * p : ℝ) ^ p * (m : ℝ) ^ p :=
  ⟨lower_even hp hm, upper_even_explicit hp (by omega)⟩

/-- **Theorem 2, last sentence, `k = 2p + 1`, with explicit constants.** For `p ≥ 1` and
`m ≥ (8p + 4)^2`, `m^p log m ≤ 2 (8p + 4)^p log M_{2p+1}(m)` and
`log M_{2p+1}(m) ≤ 19 (32(p + 1))^p m^p log m`. -/
theorem thm2_order_odd_explicit {p m : ℕ} (hp : 1 ≤ p) (hm : (8 * p + 4) ^ 2 ≤ m) :
    (m : ℝ) ^ p * Real.logb 2 m ≤ 2 * (8 * p + 4 : ℝ) ^ p * Real.logb 2 (Mk (2 * p + 1) m) ∧
      Real.logb 2 (Mk (2 * p + 1) m) ≤
        19 * (32 * ((p : ℝ) + 1)) ^ p * ((m : ℝ) ^ p * Real.logb 2 m) := by
  have hsq : 8 * p + 4 ≤ (8 * p + 4) ^ 2 := Nat.le_self_pow (by norm_num) _
  exact ⟨lower_odd hp hm, upper_odd_explicit hp (by omega)⟩

end S052

end OneCat

#print axioms OneCat.S052.upper_even_explicit
#print axioms OneCat.S052.upper_odd_explicit
#print axioms OneCat.S052.thm2_order_even_explicit
#print axioms OneCat.S052.thm2_order_odd_explicit
