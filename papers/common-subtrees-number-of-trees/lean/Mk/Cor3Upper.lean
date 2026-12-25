import Thm2
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Data.Nat.Choose.Bounds

/-!
# Upper bounds for `log log M_k(m)` (AMR-2026-053, Corollary 3)
-/

open Finset

namespace OneCat

namespace S052

open BT

lemma le_two_rpow {y : ℝ} (hy : 0 ≤ y) : y ≤ (2 : ℝ) ^ y := by
  set n := ⌊y⌋₊ with hn
  have h1 : y < n + 1 := Nat.lt_floor_add_one y
  have h2 : n + 1 ≤ 2 ^ n := Nat.lt_two_pow_self
  have h2' : (n : ℝ) + 1 ≤ 2 ^ n := by exact_mod_cast h2
  have h3 : (2 : ℝ) ^ (n : ℝ) ≤ 2 ^ y :=
    Real.rpow_le_rpow_of_exponent_le (by norm_num) (Nat.floor_le hy)
  rw [Real.rpow_natCast] at h3
  linarith

lemma logb_le_self {y : ℝ} (hy : 0 < y) : Real.logb 2 y ≤ y := by
  rw [Real.logb_le_iff_le_rpow one_lt_two hy]; exact le_two_rpow hy.le

lemma nat_aux : ∀ k, 2 ≤ k → 11 + 4 * k ≤ 2 ^ (4 * k - 1) := by
  intro k hk
  induction k, hk using Nat.le_induction with
  | base => norm_num
  | succ k hk ih =>
    have e : 4 * (k + 1) - 1 = (4 * k - 1) + 4 := by omega
    rw [e, pow_add]
    norm_num
    omega

lemma logb_small {k : ℕ} (hk : 2 ≤ k) : Real.logb 2 (11 + 4 * Real.logb 2 k) ≤ 4 * k - 1 := by
  have hl := logb_le_self (by exact_mod_cast (by omega : 0 < k) : (0 : ℝ) < k)
  have hl0 := logk_nonneg (by omega : 1 ≤ k)
  have h1 : (11 + 4 * k : ℝ) ≤ 2 ^ (4 * k - 1 : ℕ) := by exact_mod_cast nat_aux k hk
  rw [Real.logb_le_iff_le_rpow one_lt_two (by positivity)]
  have e : ((4 * k - 1 : ℕ) : ℝ) = 4 * (k : ℝ) - 1 := by
    rw [Nat.cast_sub (by omega)]; push_cast; ring
  rw [← e, Real.rpow_natCast]
  linarith

/-- `log C(k + s, k) ≤ k (2 + log((k + s)/k))`, from `C(n, k) ≤ n^k / k!` and `k^k / k! ≤ e^k`. -/
lemma logb_choose_le {k s : ℕ} (hk : 1 ≤ k) :
    Real.logb 2 ((k + s).choose k : ℝ) ≤ k * (2 + Real.logb 2 (((k + s : ℕ) : ℝ) / k)) := by
  have hB : (1 : ℝ) ≤ (k + s).choose k := by exact_mod_cast Nat.choose_pos (by omega)
  have h1 : ((k + s).choose k : ℝ) ≤ (((k + s : ℕ) : ℝ) ^ k) / (Nat.factorial k) := Nat.choose_le_pow_div k (k + s)
  have h2 : (k : ℝ) ^ k / (Nat.factorial k) ≤ Real.exp k := Real.pow_div_factorial_le_exp (x := (k : ℝ)) (by positivity) k
  have h3 : Real.exp k ≤ 4 ^ k := by
    rw [show (k : ℝ) = k * 1 by ring, Real.exp_nat_mul]
    exact pow_le_pow_left₀ (by positivity) (by linarith [Real.exp_one_lt_d9]) k
  have hk0 : (0 : ℝ) < k := by exact_mod_cast hk
  have hfac : (0 : ℝ) < (Nat.factorial k) := by exact_mod_cast Nat.factorial_pos k
  have hks : (0 : ℝ) < ((k + s : ℕ) : ℝ) / k := by
    apply div_pos _ hk0; exact_mod_cast (by omega : 0 < k + s)
  have h4 : ((k + s).choose k : ℝ) ≤ (4 * (((k + s : ℕ) : ℝ) / k)) ^ k := by
    calc ((k + s).choose k : ℝ) ≤ (((k + s : ℕ) : ℝ) ^ k) / (Nat.factorial k) := h1
      _ = (((k + s : ℕ) : ℝ) / k) ^ k * ((k : ℝ) ^ k / (Nat.factorial k)) := by
          rw [div_pow]; field_simp
      _ ≤ (((k + s : ℕ) : ℝ) / k) ^ k * 4 ^ k :=
          mul_le_mul_of_nonneg_left (h2.trans h3) (by positivity)
      _ = (4 * (((k + s : ℕ) : ℝ) / k)) ^ k := by rw [mul_pow, mul_comm]
  have h5 := Real.logb_le_logb_of_le one_lt_two (by linarith) h4
  rw [Real.logb_pow, Real.logb_mul (by norm_num) hks.ne'] at h5
  have e4 : Real.logb 2 (4 : ℝ) = 2 := by
    rw [show (4 : ℝ) = 2 ^ (2 : ℕ) by norm_num, Real.logb_pow, Real.logb_self_eq_one one_lt_two]
    norm_num
  rw [e4] at h5
  exact h5

/-- **Inequality (1) of the proof of Corollary 3.** For `k, m ≥ 2`,
`log log M_k(m) ≤ k + log(10 + 3 log k + log m) + log C(k + ⌊m/2⌋ - 1, k)`. -/
theorem cor3_eq1 {k m : ℕ} (hk : 2 ≤ k) (hm : 2 ≤ m) :
    Real.logb 2 (Real.logb 2 (Mk k m)) ≤
      k + Real.logb 2 (10 + 3 * Real.logb 2 k + Real.logb 2 m) +
        Real.logb 2 ((k + m / 2 - 1).choose k : ℝ) := by
  set A : ℝ := 10 + 3 * Real.logb 2 k + Real.logb 2 m with hA
  set B : ℝ := ((k + m / 2 - 1).choose k : ℝ) with hB
  have hlk := logk_nonneg (by omega : 1 ≤ k)
  have hlm := logk_nonneg (by omega : 1 ≤ m)
  have hA10 : 10 ≤ A := by rw [hA]; linarith
  have hB1 : 1 ≤ B := by rw [hB]; exact_mod_cast Nat.choose_pos (by omega)
  have hlA : 0 ≤ Real.logb 2 A := Real.logb_nonneg one_lt_two (by linarith)
  have hlB : 0 ≤ Real.logb 2 B := Real.logb_nonneg one_lt_two hB1
  have hM1 := (mk_spec hk (by omega)).1
  set L := Real.logb 2 (Mk k m) with hL
  have hL0 : 0 ≤ L := Real.logb_nonneg one_lt_two (by exact_mod_cast hM1)
  rcases hL0.eq_or_lt with h | h
  · rw [← h, Real.logb_zero]; have : (2 : ℝ) ≤ k := by exact_mod_cast hk
    linarith
  have hT := thm2_053 hk hm
  rw [← hA, ← hB, ← hL] at hT
  have h2k : (2 : ℝ) ^ k = 2 * 2 ^ (k - 1) := by
    rw [← pow_succ', show k - 1 + 1 = k by omega]
  have hp : (1 : ℝ) ≤ 2 ^ (k - 1) := one_le_pow₀ (by norm_num)
  have hAB : (1 : ℝ) ≤ A * B := by nlinarith
  have hY : 1 ≤ 2 ^ (k - 1) * A * B := by
    have := mul_le_mul hp hAB zero_le_one (by positivity)
    rw [mul_assoc]; linarith
  have h1 : L ≤ 2 ^ k * A * B := by
    have e : 2 * 2 ^ (k - 1) * A * B = 2 * (2 ^ (k - 1) * A * B) := by ring
    rw [h2k, e]; linarith
  have h2 := Real.logb_le_logb_of_le one_lt_two h h1
  rw [Real.logb_mul (by positivity) (by linarith), Real.logb_mul (by positivity) (by linarith),
    Real.logb_pow, Real.logb_self_eq_one one_lt_two, mul_one] at h2
  exact h2

/-- **Corollary 3(b), upper bound**, with the constant `C = 8`: for `k, m ≥ 2`,
`log log M_k(m) ≤ 8 k log(2 + m/k)` (logarithms to base 2). -/
theorem cor3b_upper {k m : ℕ} (hk : 2 ≤ k) (hm : 2 ≤ m) :
    Real.logb 2 (Real.logb 2 (Mk k m)) ≤ 8 * (k : ℝ) * Real.logb 2 (2 + (m : ℝ) / k) := by
  have h1 := cor3_eq1 hk hm
  have hk0 : (0 : ℝ) < k := by exact_mod_cast (by omega : 0 < k)
  have hk2 : (2 : ℝ) ≤ k := by exact_mod_cast hk
  have hm0 : (0 : ℝ) < m := by exact_mod_cast (by omega : 0 < m)
  set x : ℝ := (m : ℝ) / k with hx
  have hx0 : 0 ≤ x := by positivity
  set l := Real.logb 2 (2 + x) with hl
  have hl1 : 1 ≤ l := by
    rw [hl, Real.le_logb_iff_rpow_le one_lt_two (by linarith), Real.rpow_one]; linarith
  have hlk := logk_nonneg (by omega : 1 ≤ k)
  -- the logarithm of `10 + 3 log k + log m`
  have hmk : (m : ℝ) ≤ k * (2 + x) := by
    rw [hx, mul_add, mul_div_cancel₀ _ hk0.ne']; linarith
  have hlm : Real.logb 2 m ≤ Real.logb 2 k + l := by
    have := Real.logb_le_logb_of_le one_lt_two hm0 hmk
    rwa [Real.logb_mul hk0.ne' (by linarith)] at this
  have hlm0 := logk_nonneg (by omega : 1 ≤ m)
  have hA : 10 + 3 * Real.logb 2 k + Real.logb 2 m ≤ (11 + 4 * Real.logb 2 k) * l := by nlinarith
  have hA' := Real.logb_le_logb_of_le one_lt_two (by linarith) hA
  rw [Real.logb_mul (by linarith) (by linarith)] at hA'
  have hll := logb_le_self (by linarith : 0 < l)
  have hsm := logb_small hk
  -- the logarithm of the binomial coefficient
  have e : k + m / 2 - 1 = k + (m / 2 - 1) := by omega
  have hB := logb_choose_le (k := k) (s := m / 2 - 1) (by omega)
  rw [← e] at hB
  have hks : ((k + m / 2 - 1 : ℕ) : ℝ) / k ≤ 2 + x := by
    rw [div_le_iff₀ hk0, hx, add_mul, div_mul_cancel₀ _ hk0.ne']
    have : ((k + m / 2 - 1 : ℕ) : ℝ) ≤ k + m := by exact_mod_cast (by omega : k + m / 2 - 1 ≤ k + m)
    linarith
  have hks0 : (0 : ℝ) < ((k + m / 2 - 1 : ℕ) : ℝ) / k := by
    apply div_pos _ hk0; exact_mod_cast (by omega : 0 < k + m / 2 - 1)
  have hlks := Real.logb_le_logb_of_le one_lt_two hks0 hks
  have hB' : Real.logb 2 ((k + m / 2 - 1).choose k : ℝ) ≤ k * (2 + l) := by
    refine hB.trans ?_
    exact mul_le_mul_of_nonneg_left (by linarith) hk0.le
  -- together
  have : (k : ℝ) + ((4 * k - 1) + l) + k * (2 + l) ≤ 8 * k * l := by nlinarith
  linarith

end S052

end OneCat

#print axioms OneCat.S052.cor3_eq1
#print axioms OneCat.S052.cor3b_upper
