import WReal

/-! The function `f` (value of the GFB tree) for the weight `V μ`, and the lemmas S and G1. -/

namespace TreeBalW

open Real

/-- Value of the tree built by the GFB rule. -/
noncomputable def f (μ : ℝ) (n : ℕ) : ℝ :=
  if _hn : n ≤ 2 then 0 else
  if _h0 : n = 2 ^ Nat.log 2 n then 0 else
  if 2 ^ Nat.log 2 n ≤ 2 * (n - 2 ^ Nat.log 2 n) then
    f μ (n - 2 ^ Nat.log 2 n) + h μ ((n - 2 ^ Nat.log 2 n : ℕ) : ℝ) ((2 ^ Nat.log 2 n : ℕ) : ℝ)
  else
    f μ (n - 2 ^ (Nat.log 2 n - 1)) +
      h μ ((n - 2 ^ (Nat.log 2 n - 1) : ℕ) : ℝ) ((2 ^ (Nat.log 2 n - 1) : ℕ) : ℝ)
termination_by n
decreasing_by
  · have := Nat.two_pow_pos (Nat.log 2 n); omega
  · have := Nat.two_pow_pos (Nat.log 2 n - 1); omega

variable {μ : ℝ}

lemma log_eq {k r : ℕ} (hr : r < 2 ^ k) : Nat.log 2 (2 ^ k + r) = k := by
  rw [Nat.log_eq_iff (by right; constructor <;> [norm_num; positivity])]
  constructor
  · omega
  · rw [pow_succ]; omega

lemma f_pow (k : ℕ) : f μ (2 ^ k) = 0 := by
  rw [f]
  split_ifs with h1 h2 h4
  · rfl
  · rfl
  all_goals exact absurd (by rw [Nat.log_pow (by norm_num)]) h2

lemma f_one : f μ 1 = 0 := f_pow 0
lemma f_two : f μ 2 = 0 := f_pow 1

lemma f_H' {k r : ℕ} (h1 : 2 ^ k ≤ r) (h2 : r < 2 ^ (k + 1)) :
    f μ (2 ^ (k + 1) + r) = f μ r + h μ r (2 ^ (k + 1) : ℕ) := by
  have hl : Nat.log 2 (2 ^ (k + 1) + r) = k + 1 := log_eq h2
  have hp : 0 < 2 ^ k := by positivity
  have hq : 2 ^ (k + 1) = 2 * 2 ^ k := by ring
  rw [f, hl, dif_neg (by omega), dif_neg (by omega), if_pos (by omega), Nat.add_sub_cancel_left]

lemma h_self (a : ℝ) : h μ a a = 0 := by simp [h]

lemma f_H {k r : ℕ} (h1 : 2 ^ k ≤ r) (h2 : r ≤ 2 ^ (k + 1)) :
    f μ (2 ^ (k + 1) + r) = f μ r + h μ r (2 ^ (k + 1) : ℕ) := by
  rcases h2.lt_or_eq with h | h
  · exact f_H' h1 h
  · subst h
    rw [show 2 ^ (k + 1) + 2 ^ (k + 1) = 2 ^ (k + 2) by ring, f_pow, f_pow, h_self]; simp

lemma f_L' {k r : ℕ} (h1 : 1 ≤ r) (h2 : r < 2 ^ k) :
    f μ (2 ^ (k + 1) + r) = f μ (2 ^ k + r) + h μ (2 ^ k + r : ℕ) (2 ^ k : ℕ) := by
  have hq : 2 ^ (k + 1) = 2 * 2 ^ k := by ring
  have hl : Nat.log 2 (2 ^ (k + 1) + r) = k + 1 := log_eq (by omega)
  rw [f, hl, dif_neg (by omega), dif_neg (by omega), if_neg (by omega),
    Nat.add_sub_cancel, show 2 ^ (k + 1) + r - 2 ^ k = 2 ^ k + r by omega]

/-- One binary step. -/
lemma f_step {k r : ℕ} (h1 : 1 ≤ r) (h2 : r ≤ 2 ^ k) :
    f μ (2 ^ (k + 1) + r) = f μ (2 ^ k + r) + (r : ℝ) * V μ (2 * 2 ^ k + r) := by
  have e : ∀ x : ℝ, 0 ≤ x → h μ (2 ^ k + x) (2 ^ k) = x * V μ (2 * 2 ^ k + x) := by
    intro x hx
    rw [h_of_le (by linarith)]; congr 1
    · ring
    · congr 1; ring
  rcases h2.lt_or_eq with h | h
  · rw [f_L' h1 h]; push_cast; rw [e _ (by positivity)]
  · subst h
    rw [f_H (k := k) (r := 2 ^ k) le_rfl (by rw [pow_succ]; omega),
      show 2 ^ k + 2 ^ k = 2 ^ (k + 1) by ring, f_pow, f_pow, h_of_ge]
    · push_cast; rw [pow_succ]; congr 1; congr 1
      · ring
      · congr 1; ring
    · push_cast; rw [pow_succ]; have : (0:ℝ) < 2 ^ k := by positivity
      linarith

lemma cases_n {n : ℕ} (hn : 1 ≤ n) : (∃ k, n = 2 ^ k) ∨
    (∃ k r, n = 2 ^ (k + 1) + r ∧ 2 ^ k ≤ r ∧ r < 2 ^ (k + 1)) ∨
    (∃ k r, n = 2 ^ (k + 1) + r ∧ 1 ≤ r ∧ r < 2 ^ k) := by
  have l1 : 2 ^ Nat.log 2 n ≤ n := Nat.pow_log_le_self 2 (by omega)
  have l2 : n < 2 ^ (Nat.log 2 n + 1) := Nat.lt_pow_succ_log_self (by norm_num) n
  generalize Nat.log 2 n = k at l1 l2
  obtain ⟨r, rfl⟩ := Nat.exists_eq_add_of_le l1
  rw [pow_succ] at l2
  rcases Nat.eq_zero_or_pos r with h | h
  · left; exact ⟨k, by omega⟩
  right
  rcases k with _ | k
  · simp at l2; omega
  rcases le_or_gt (2 ^ k) r with h' | h'
  · left; exact ⟨k, r, rfl, h', by omega⟩
  · right; exact ⟨k, r, rfl, h, h'⟩

lemma two_le_pow {k : ℕ} (hk : 1 ≤ k) : 2 ≤ 2 ^ k := by
  calc 2 = 2 ^ 1 := rfl
    _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) hk

/-! ### Lemma S -/

lemma S (hμ : 0 < μ) : ∀ k b : ℕ, 1 ≤ b → b < 2 ^ k →
    f μ (2 ^ k + b) ≤ f μ b + h μ (2 ^ k : ℕ) b ∧
    (Sc μ ((2 ^ k : ℕ) + b : ℝ) → f μ (2 ^ k + b) = f μ b + h μ (2 ^ k : ℕ) b → 2 ^ k ≤ 2 * b) := by
  intro k b hb
  induction k with
  | zero => intro h; simp at h; omega
  | succ k ih =>
    intro hk
    rcases le_or_gt (2 ^ k) b with h1 | h1
    · rw [f_H h1 hk.le, h_comm]
      exact ⟨le_rfl, fun _ _ => by rw [pow_succ]; omega⟩
    · have i1 := (ih h1).1
      have b1 : (1:ℝ) ≤ b := by exact_mod_cast hb
      have b2 : (b:ℝ) < 2 ^ k := by exact_mod_cast h1
      obtain ⟨s1, s2⟩ := S_real hμ b1 b2
      have D2 : (2:ℝ) ≤ 2 ^ k := by exact_mod_cast (by omega : 2 ≤ 2 ^ k)
      rw [f_step hb h1.le]
      push_cast at i1 ⊢
      rw [show (2:ℝ) ^ (k + 1) = 2 * 2 ^ k by ring]
      refine ⟨by linarith, fun H e => ?_⟩
      have := s2 H D2
      linarith

/-! ### Lemma G1 -/

lemma G1_aux (hμ : 0 < μ) {j r : ℕ} (hr : 1 ≤ r) (hj : 2 ^ j ≤ r)
    (hj2 : r + 1 ≤ 2 ^ (j + 1)) (i : ℕ) :
    f μ (2 ^ (j + 1 + i) + r + 1) - f μ (2 ^ (j + 1 + i) + r)
      < f μ (r + 1) - f μ r + 1 / 2 ^ (j + 1) - 1 / 2 ^ (j + 1 + i) := by
  have R1 : (1:ℝ) ≤ r := by exact_mod_cast hr
  have RJ : (r:ℝ) + 1 ≤ 2 ^ (j + 1) := by exact_mod_cast hj2
  induction i with
  | zero =>
    have e1 := f_H (μ := μ) hj (by omega)
    have e2 := f_H (μ := μ) (k := j) (r := r + 1) (by omega) hj2
    rw [← add_assoc] at e2
    rw [add_zero, e1, e2]
    have : h μ (r + 1) (2 ^ (j + 1)) < h μ r (2 ^ (j + 1)) := by
      rw [h_of_ge RJ, h_of_ge (by linarith)]
      have a1 := mul_le_mul_of_nonneg_left (V_anti (μ := μ) (x := r + 2 ^ (j + 1))
        (y := r + 1 + 2 ^ (j + 1)) (by linarith) (by linarith))
        (by linarith : (0:ℝ) ≤ 2 ^ (j + 1) - (r + 1))
      have a2 := V_pos hμ (x := r + 2 ^ (j + 1)) (by linarith)
      linarith
    push_cast; linarith
  | succ i ih =>
    have JP : 2 ^ (j + 1) ≤ 2 ^ (j + 1 + i) := Nat.pow_le_pow_right (by norm_num) (by omega)
    have e1 := f_step (μ := μ) (k := j + 1 + i) hr (by omega)
    have e2 := f_step (μ := μ) (k := j + 1 + i) (r := r + 1) (by omega) (by omega)
    rw [← add_assoc, ← add_assoc] at e2
    rw [show j + 1 + (i + 1) = j + 1 + i + 1 by ring, e1, e2, pow_succ (2:ℝ) (j + 1 + i)]
    obtain ⟨K, hK⟩ : ∃ K : ℝ, K = 2 ^ (j + 1 + i) := ⟨_, rfl⟩
    have K1 : 1 ≤ K := by rw [hK]; exact one_le_pow₀ (by norm_num)
    push_cast
    rw [← hK] at ih ⊢
    have a1 := mul_le_mul_of_nonneg_left (V_anti (μ := μ) (x := 2 * K + r) (y := 2 * K + (r + 1))
      (by linarith) (by linarith)) (by linarith : (0:ℝ) ≤ r)
    have a2 : V μ (2 * K + (r + 1)) ≤ 1 / (2 * K) :=
      (V_le_inv μ _).trans (one_div_le_one_div_of_le (by linarith) (by linarith))
    have s2 : 1 / K - 1 / (K * 2) = 1 / (2 * K) := by
      have : K ≠ 0 := by linarith
      field_simp; norm_num
    linarith

/-- `F(a,1) > 0` for `a = 2^(k+1) + r` of type L when `μ ≥ 1/a`. -/
lemma G1 (hμ : 0 < μ) {k r : ℕ} (hr : 1 ≤ r) (hrk : r < 2 ^ k)
    (ih : f μ (r + 1) ≤ f μ r + h μ r 1) (hm : 1 ≤ μ * (2 ^ (k + 1) + r)) :
    f μ (2 ^ (k + 1) + r + 1) < f μ (2 ^ (k + 1) + r) + h μ (2 ^ (k + 1) + r) 1 := by
  have l1 : 2 ^ Nat.log 2 r ≤ r := Nat.pow_log_le_self 2 (by omega)
  have l2 : r < 2 ^ (Nat.log 2 r + 1) := Nat.lt_pow_succ_log_self (by norm_num) r
  generalize Nat.log 2 r = j at l1 l2
  have jk : j < k := by
    by_contra hh
    have : 2 ^ k ≤ 2 ^ j := Nat.pow_le_pow_right (by norm_num) (by omega)
    omega
  obtain ⟨i, hi⟩ := Nat.exists_eq_add_of_lt jk
  have a := G1_aux hμ hr l1 l2 (i + 1)
  rw [show j + 1 + (i + 1) = k + 1 by omega] at a
  have R1 : (1:ℝ) ≤ r := by exact_mod_cast hr
  have RJ : (r:ℝ) + 1 ≤ 2 ^ (j + 1) := by exact_mod_cast l2
  obtain ⟨J, hJ⟩ : ∃ J : ℝ, J = 2 ^ (j + 1) := ⟨_, rfl⟩
  obtain ⟨N, hN⟩ : ∃ N : ℝ, N = 2 ^ (k + 1) := ⟨_, rfl⟩
  have JN : J ≤ N := by rw [hJ, hN]; exact pow_le_pow_right₀ (by norm_num) (by omega)
  rw [← hJ] at RJ
  rw [← hJ, ← hN] at a
  rw [← hN] at hm ⊢
  rw [h_of_le R1] at ih
  rw [h_of_le (by linarith), V_hi (by linarith) (by rwa [add_sub_cancel_right]),
    add_sub_cancel_right]
  have b1 : ((r:ℝ) - 1) * V μ (r + 1) ≤ 1 - 1 / r := by
    refine (mul_le_mul_of_nonneg_left (V_le_inv μ _) (by linarith)).trans ?_
    rw [add_sub_cancel_right, mul_one_div, sub_div, div_self (by linarith)]
  have b2 : (N + r - 1) * (1 / (N + r)) = 1 - 1 / (N + r) := by
    rw [mul_one_div, sub_div, div_self (by linarith)]
  have b3 : 1 / J - 1 / N ≤ 1 / r - 1 / (N + r) := by
    have r0 : (0:ℝ) < r := by linarith
    have e1 : 1 / J - 1 / (N + J) = N / (J * (N + J)) := by
      have : J ≠ 0 := by linarith
      have : N + J ≠ 0 := by linarith
      field_simp; ring
    have e2 : 1 / (r:ℝ) - 1 / (N + r) = N / (r * (N + r)) := by
      have : N + r ≠ 0 := by linarith
      field_simp; ring
    have e3 : N / (J * (N + J)) ≤ N / (r * (N + r)) := by
      apply div_le_div_of_nonneg_left (by linarith) (mul_pos r0 (by linarith))
      exact mul_le_mul (by linarith) (by linarith) (by linarith) (by linarith)
    have e4 : 1 / (N + J) ≤ 1 / N := one_div_le_one_div_of_le (by linarith) (by linarith)
    linarith
  linarith

end TreeBalW
