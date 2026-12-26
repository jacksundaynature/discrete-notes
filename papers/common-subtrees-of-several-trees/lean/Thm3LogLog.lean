import SeveralTrees

/-!
# The last sentence of Theorem 3 of AMR-2026-052

`log log M_k(m) ≤ 4 k log(k m)` for all `k, m ≥ 2` (logarithms to base 2), from the bound of
Theorem 3 (`thm3`).
-/

open Finset

namespace OneCat

namespace S052

lemma t3_le_two_rpow {y : ℝ} (hy : 0 ≤ y) : y ≤ (2 : ℝ) ^ y := by
  set n := ⌊y⌋₊ with hn
  have h1 : y < n + 1 := Nat.lt_floor_add_one y
  have h2 : n + 1 ≤ 2 ^ n := Nat.lt_two_pow_self
  have h2' : (n : ℝ) + 1 ≤ 2 ^ n := by exact_mod_cast h2
  have h3 : (2 : ℝ) ^ (n : ℝ) ≤ 2 ^ y :=
    Real.rpow_le_rpow_of_exponent_le (by norm_num) (Nat.floor_le hy)
  rw [Real.rpow_natCast] at h3
  linarith

lemma t3_logb_le {y : ℝ} (hy : 0 < y) : Real.logb 2 y ≤ y := by
  rw [Real.logb_le_iff_le_rpow one_lt_two hy]; exact t3_le_two_rpow hy.le

/-- `a_r(m) + 2 ≤ (4 m (r + 2))^(r + 1)` for `m ≥ 2`. -/
lemma ar_bound {m : ℕ} (hm : 2 ≤ m) : ∀ r : ℕ, ar m r + 2 ≤ (4 * m * ((r : ℝ) + 2)) ^ (r + 1)
  | 0 => by
    have hm2 : (2 : ℝ) ≤ m := by exact_mod_cast hm
    have := t3_logb_le (by linarith : (0 : ℝ) < m)
    show Real.logb 2 m + 2 ≤ (4 * m * (((0 : ℕ) : ℝ) + 2)) ^ (0 + 1)
    push_cast
    nlinarith
  | 1 => by
    have hm2 : (2 : ℝ) ≤ m := by exact_mod_cast hm
    show 2 * (m : ℝ) + 2 ≤ (4 * m * (((1 : ℕ) : ℝ) + 2)) ^ (1 + 1)
    push_cast
    nlinarith
  | r + 2 => by
    have hm2 : (2 : ℝ) ≤ m := by exact_mod_cast hm
    have ih := ar_bound hm r
    have h0 := ar_nonneg (by omega : 1 ≤ m) r
    have hr0 : (0 : ℝ) ≤ r := Nat.cast_nonneg r
    have hl : Real.logb 2 ((r : ℝ) + 3) ≤ (r : ℝ) + 3 := t3_logb_le (by positivity)
    have rhs_eq : (4 * (m : ℝ) * (((r + 2 : ℕ) : ℝ) + 2)) ^ (r + 2 + 1) =
        (4 * m * ((r : ℝ) + 4)) ^ 2 * (4 * m * ((r : ℝ) + 4)) ^ (r + 1) := by
      rw [show r + 2 + 1 = 2 + (r + 1) by omega, pow_add]; push_cast; ring
    rw [ar_succ_succ, rhs_eq]
    have hB2 : 2 ≤ ar m r + 2 := by linarith
    have s1 : 2 * (m : ℝ) * (((r : ℝ) + 1) * (ar m r + 2) + Real.logb 2 ((r : ℝ) + 3)) + 2 ≤
        4 * m * ((r : ℝ) + 3) * (ar m r + 2) := by
      have q1 : 2 * (m : ℝ) * Real.logb 2 ((r : ℝ) + 3) ≤ 2 * m * ((r : ℝ) + 3) :=
        mul_le_mul_of_nonneg_left hl (by positivity)
      have q2 : 2 * (m : ℝ) * ((r : ℝ) + 3) * 2 ≤ 2 * m * ((r : ℝ) + 3) * (ar m r + 2) :=
        mul_le_mul_of_nonneg_left hB2 (by positivity)
      have q3 : 0 ≤ (m : ℝ) * (ar m r + 2) := mul_nonneg (by linarith) (by linarith)
      have q4 : 0 ≤ (m : ℝ) * r := mul_nonneg (by linarith) hr0
      linarith
    have s2 := mul_le_mul_of_nonneg_left ih (by positivity : (0 : ℝ) ≤ 4 * m * ((r : ℝ) + 3))
    have s3 : (4 * (m : ℝ) * ((r : ℝ) + 2)) ^ (r + 1) ≤ (4 * m * ((r : ℝ) + 4)) ^ (r + 1) :=
      pow_le_pow_left₀ (by positivity) (by nlinarith) _
    have s4 : 4 * (m : ℝ) * ((r : ℝ) + 3) ≤ (4 * m * ((r : ℝ) + 4)) ^ 2 := by
      have hx : 1 ≤ 4 * (m : ℝ) * ((r : ℝ) + 4) := by nlinarith
      have hxx : 4 * (m : ℝ) * ((r : ℝ) + 4) ≤ (4 * m * ((r : ℝ) + 4)) ^ 2 := by nlinarith
      have h34 : 4 * (m : ℝ) * ((r : ℝ) + 3) ≤ 4 * m * ((r : ℝ) + 4) := by nlinarith
      linarith
    calc 2 * (m : ℝ) * (((r : ℝ) + 1) * (ar m r + 2) + Real.logb 2 ((r : ℝ) + 3)) + 2
        ≤ 4 * m * ((r : ℝ) + 3) * (ar m r + 2) := s1
      _ ≤ 4 * m * ((r : ℝ) + 3) * (4 * (m : ℝ) * ((r : ℝ) + 2)) ^ (r + 1) := s2
      _ ≤ (4 * m * ((r : ℝ) + 4)) ^ 2 * (4 * m * ((r : ℝ) + 4)) ^ (r + 1) :=
          mul_le_mul s4 s3 (by positivity) (by positivity)

/-- **Theorem 3, last sentence**, with the constant 4: for all `k, m ≥ 2`,
`log log M_k(m) ≤ 4 k log(k m)` (logarithms to base 2). In particular
`log log M_k(m) = O(k log(k m))`, uniformly in `k` and `m`. -/
theorem thm3_loglog {k m : ℕ} (hk : 2 ≤ k) (hm : 2 ≤ m) :
    Real.logb 2 (Real.logb 2 (Mk k m)) ≤ 4 * (k : ℝ) * Real.logb 2 ((k : ℝ) * m) := by
  have hk2 : (2 : ℝ) ≤ k := by exact_mod_cast hk
  have hm2 : (2 : ℝ) ≤ m := by exact_mod_cast hm
  have hlk : 1 ≤ Real.logb 2 (k : ℝ) := by
    rw [Real.le_logb_iff_rpow_le one_lt_two (by linarith), Real.rpow_one]; exact hk2
  have hlm : 1 ≤ Real.logb 2 (m : ℝ) := by
    rw [Real.le_logb_iff_rpow_le one_lt_two (by linarith), Real.rpow_one]; exact hm2
  have hk0' : (k : ℝ) ≠ 0 := (by linarith : (0 : ℝ) < k).ne'
  have hm0' : (m : ℝ) ≠ 0 := (by linarith : (0 : ℝ) < m).ne'
  have hkm : Real.logb 2 ((k : ℝ) * m) = Real.logb 2 k + Real.logb 2 m :=
    Real.logb_mul hk0' hm0' 
  rw [hkm]
  set L := Real.logb 2 (Mk k m) with hL
  have hL0 : 0 ≤ L := by
    rcases Nat.eq_zero_or_pos (Mk k m) with h | h
    · rw [hL, h, Nat.cast_zero, Real.logb_zero]
    · exact Real.logb_nonneg one_lt_two (by exact_mod_cast h)
  rcases hL0.eq_or_lt with h | h
  · rw [← h, Real.logb_zero]
    exact mul_nonneg (by positivity) (by linarith)
  have hT := thm3 k m hk hm
  rw [← hL] at hT
  have hB := B7_pos (by omega : 1 ≤ k) (by omega : 1 ≤ m)
  have hp : (1 : ℝ) ≤ 2 ^ (k - 1) := one_le_pow₀ (by norm_num)
  have h2k : (2 : ℝ) ^ k = 2 * 2 ^ (k - 1) := by
    rw [← pow_succ', show k - 1 + 1 = k by omega]
  have h1 : L ≤ 2 ^ k * B7 k m := by
    rw [h2k]; nlinarith
  have h2 := Real.logb_le_logb_of_le one_lt_two h h1
  rw [Real.logb_mul (by positivity) (ne_of_gt (by linarith)), Real.logb_pow,
    Real.logb_self_eq_one one_lt_two, mul_one] at h2
  -- the bound for `B7 k m`
  set Q : ℝ := 4 * m * ((k : ℝ) + 1) with hQ
  have hQ1 : 1 ≤ Q := by rw [hQ]; nlinarith
  have har : ar m (k - 1) + 2 ≤ Q ^ k := by
    have h0 := ar_bound hm (k - 1)
    have e : ((k - 1 : ℕ) : ℝ) + 2 = (k : ℝ) + 1 := by
      rw [Nat.cast_sub (by omega : 1 ≤ k)]; push_cast; ring
    rw [e, show k - 1 + 1 = k by omega] at h0
    rw [hQ]; exact h0
  have hclog : ((Nat.clog 2 m : ℕ) : ℝ) ≤ m := by
    have : Nat.clog 2 m ≤ m := Nat.clog_le_of_le_pow (Nat.lt_two_pow_self).le
    exact_mod_cast this
  have hlk' : Real.logb 2 (k : ℝ) ≤ k := t3_logb_le (by linarith)
  have hQ24 : 24 ≤ Q := by rw [hQ]; nlinarith
  have hQQ : 24 * Q ≤ Q ^ 2 := by nlinarith
  have hQk : Q ^ 2 ≤ Q ^ k := pow_le_pow_right₀ hQ1 hk
  have hrest : (11 + 4 * Real.logb 2 k) * (Nat.clog 2 m : ℝ) + 2 + Real.logb 2 k ≤ Q ^ k := by
    have h3 : (11 + 4 * Real.logb 2 k) * (Nat.clog 2 m : ℝ) ≤ (11 + 4 * k) * m :=
      mul_le_mul (by linarith) hclog (Nat.cast_nonneg _) (by linarith)
    have h4 : (11 + 4 * (k : ℝ)) * m + 2 + k ≤ 24 * Q := by rw [hQ]; nlinarith
    linarith
  have hB7 : B7 k m ≤ 4 * Q ^ k := by
    unfold B7
    have := ar_nonneg (by omega : 1 ≤ m) (k - 1)
    linarith
  have h5 := Real.logb_le_logb_of_le one_lt_two (by linarith) hB7
  rw [Real.logb_mul (by norm_num) (pow_pos (by linarith) _).ne', Real.logb_pow] at h5
  have e4 : Real.logb 2 (4 : ℝ) = 2 := by
    rw [show (4 : ℝ) = 2 ^ (2 : ℕ) by norm_num, Real.logb_pow, Real.logb_self_eq_one one_lt_two]
    norm_num
  have hlQ : Real.logb 2 Q ≤ 3 + Real.logb 2 m + Real.logb 2 k := by
    have hQ' : Q ≤ 8 * m * k := by rw [hQ]; nlinarith
    have := Real.logb_le_logb_of_le one_lt_two (by linarith) hQ'
    rw [Real.logb_mul (mul_ne_zero (by norm_num) hm0') hk0', Real.logb_mul (by norm_num) hm0']
      at this
    have e8 : Real.logb 2 (8 : ℝ) = 3 := by
      rw [show (8 : ℝ) = 2 ^ (3 : ℕ) by norm_num, Real.logb_pow, Real.logb_self_eq_one one_lt_two]
      norm_num
    linarith
  rw [e4] at h5
  have hk0 : (0 : ℝ) ≤ k := by linarith
  have h6 : (k : ℝ) * Real.logb 2 Q ≤ k * (3 + Real.logb 2 m + Real.logb 2 k) :=
    mul_le_mul_of_nonneg_left hlQ hk0
  have h7 : (k : ℝ) * 2 ≤ k * (Real.logb 2 k + Real.logb 2 m) :=
    mul_le_mul_of_nonneg_left (by linarith) hk0
  linarith

end S052

end OneCat

#print axioms OneCat.S052.ar_bound
#print axioms OneCat.S052.thm3_loglog
