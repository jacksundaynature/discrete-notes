import TBReal

/-! The function `f` (value of the claimed optimal tree) and the lemmas S, G, G1, G2. -/

namespace TreeBal

open Real

/-- Value of the tree built by the GFB rule, except that for `θ = 2` a tree with `2^k+1` leaves is
split as `(2^k, 1)`. -/
noncomputable def f (θ : ℝ) (n : ℕ) : ℝ :=
  if hn : n ≤ 2 then 0 else
  if h0 : n = 2 ^ Nat.log 2 n then 0 else
  if n = 2 ^ Nat.log 2 n + 1 ∧ θ = 2 then 1 else
  if 2 ^ Nat.log 2 n ≤ 2 * (n - 2 ^ Nat.log 2 n) then
    f θ (n - 2 ^ Nat.log 2 n) + h θ ((n - 2 ^ Nat.log 2 n : ℕ) : ℝ) ((2 ^ Nat.log 2 n : ℕ) : ℝ)
  else
    f θ (n - 2 ^ (Nat.log 2 n - 1)) +
      h θ ((n - 2 ^ (Nat.log 2 n - 1) : ℕ) : ℝ) ((2 ^ (Nat.log 2 n - 1) : ℕ) : ℝ)
termination_by n
decreasing_by
  · have := Nat.two_pow_pos (Nat.log 2 n); omega
  · have := Nat.two_pow_pos (Nat.log 2 n - 1); omega

variable {θ : ℝ}

lemma log_eq {k r : ℕ} (hr : r < 2 ^ k) : Nat.log 2 (2 ^ k + r) = k := by
  rw [Nat.log_eq_iff (by right; constructor <;> [norm_num; positivity])]
  constructor
  · omega
  · rw [pow_succ]; omega

lemma f_pow (k : ℕ) : f θ (2 ^ k) = 0 := by
  rw [f]
  split_ifs with h1 h2 h3 h4
  · rfl
  · rfl
  all_goals exact absurd (by rw [Nat.log_pow (by norm_num)]) h2

lemma f_one : f θ 1 = 0 := f_pow 0
lemma f_two : f θ 2 = 0 := f_pow 1

lemma f_U {k : ℕ} (hk : 1 ≤ k) : f 2 (2 ^ k + 1) = 1 := by
  have h2 : 2 ≤ 2 ^ k := by calc 2 = 2 ^ 1 := rfl
    _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) hk
  have hl : Nat.log 2 (2 ^ k + 1) = k := log_eq (by omega)
  rw [f, hl, dif_neg (by omega), dif_neg (by omega), if_pos ⟨rfl, rfl⟩]

lemma f_H' {k r : ℕ} (h1 : 2 ^ k ≤ r) (h2 : r < 2 ^ (k + 1)) (h3 : θ = 2 → 2 ≤ r) :
    f θ (2 ^ (k + 1) + r) = f θ r + h θ r (2 ^ (k + 1) : ℕ) := by
  have hl : Nat.log 2 (2 ^ (k + 1) + r) = k + 1 := log_eq h2
  have hp : 0 < 2 ^ k := by positivity
  have hq : 2 ^ (k + 1) = 2 * 2 ^ k := by ring
  rw [f, hl, dif_neg (by omega), dif_neg (by omega), if_neg, if_pos (by omega),
    Nat.add_sub_cancel_left]
  rintro ⟨e, t⟩; have := h3 t; omega

lemma h_self (a : ℝ) : h θ a a = 0 := by simp [h]

lemma f_H {k r : ℕ} (h1 : 2 ^ k ≤ r) (h2 : r ≤ 2 ^ (k + 1)) (h3 : θ = 2 → 2 ≤ r) :
    f θ (2 ^ (k + 1) + r) = f θ r + h θ r (2 ^ (k + 1) : ℕ) := by
  rcases h2.lt_or_eq with h | h
  · exact f_H' h1 h h3
  · subst h
    rw [show 2 ^ (k + 1) + 2 ^ (k + 1) = 2 ^ (k + 2) by ring, f_pow, f_pow, h_self]; simp

lemma f_L' {k r : ℕ} (h1 : 1 ≤ r) (h2 : r < 2 ^ k) (h3 : θ = 2 → 2 ≤ r) :
    f θ (2 ^ (k + 1) + r) = f θ (2 ^ k + r) + h θ (2 ^ k + r : ℕ) (2 ^ k : ℕ) := by
  have hq : 2 ^ (k + 1) = 2 * 2 ^ k := by ring
  have hl : Nat.log 2 (2 ^ (k + 1) + r) = k + 1 := log_eq (by omega)
  rw [f, hl, dif_neg (by omega), dif_neg (by omega), if_neg, if_neg (by omega),
    Nat.add_sub_cancel, show 2 ^ (k + 1) + r - 2 ^ k = 2 ^ k + r by omega]
  rintro ⟨e, t⟩; have := h3 t; omega

/-- One binary step. -/
lemma f_step {k r : ℕ} (h1 : 1 ≤ r) (h2 : r ≤ 2 ^ k) (h3 : θ = 2 → 2 ≤ r) :
    f θ (2 ^ (k + 1) + r) = f θ (2 ^ k + r) + (r : ℝ) / (2 * 2 ^ k + r - θ) := by
  have e : ∀ x : ℝ, 0 ≤ x → h θ (2 ^ k + x) (2 ^ k) = x / (2 * 2 ^ k + x - θ) := by
    intro x hx
    rw [h_of_le (by linarith)]; congr 1 <;> ring
  rcases h2.lt_or_eq with h | h
  · rw [f_L' h1 h h3]; push_cast; rw [e _ (by positivity)]
  · subst h
    rw [f_H (k := k) (r := 2 ^ k) le_rfl (by rw [pow_succ]; omega) h3,
      show 2 ^ k + 2 ^ k = 2 ^ (k + 1) by ring, f_pow, f_pow, h_of_ge]
    · push_cast; congr 1; rw [pow_succ]; congr 1 <;> ring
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

/-! ### Lemma S -/

lemma S_real (hθ : θ ≤ 2) {D b : ℝ} (hb : 1 ≤ b) (hbθ : θ ≤ b) (h1 : b < D) :
    h θ D b + b / (2 * D + b - θ) ≤ h θ (2 * D) b ∧
    (h θ D b + b / (2 * D + b - θ) = h θ (2 * D) b → b = θ) := by
  have d1 : 0 < D + b - θ := by linarith
  have d2 : 0 < 2 * D + b - θ := by linarith
  have key : h θ (2 * D) b - (h θ D b + b / (2 * D + b - θ))
      = (D - b) * (b - θ) / ((2 * D + b - θ) * (D + b - θ)) := by
    rw [h_of_le h1.le, h_of_le (by linarith), eq_div_iff (by positivity)]
    have := d1.ne'; have := d2.ne'
    field_simp; ring
  constructor
  · have : 0 ≤ (D - b) * (b - θ) / ((2 * D + b - θ) * (D + b - θ)) :=
      div_nonneg (mul_nonneg (by linarith) (by linarith)) (by positivity)
    linarith
  · intro e
    rw [e, sub_self, eq_comm, div_eq_zero_iff, mul_eq_zero] at key
    rcases key with (k | k) | k
    · linarith
    · linarith
    · exact absurd k (by positivity)

lemma S (hθ : θ = 2 ∨ θ ≤ 1) : ∀ k b : ℕ, 1 ≤ b → b < 2 ^ k →
    f θ (2 ^ k + b) ≤ f θ b + h θ (2 ^ k : ℕ) b ∧
    (f θ (2 ^ k + b) = f θ b + h θ (2 ^ k : ℕ) b →
      2 ^ k ≤ 2 * b ∨ (θ = 2 ∧ b ≤ 2) ∨ (θ = 1 ∧ b = 1)) := by
  have hθ2 : θ ≤ 2 := by rcases hθ with h | h <;> linarith
  intro k b hb
  by_cases hU : θ = 2 ∧ b = 1
  · obtain ⟨rfl, rfl⟩ := hU
    intro hk
    have k1 : 1 ≤ k := by rcases k with _ | k <;> simp_all
    have : (2:ℝ) ≤ 2 ^ k := by
      calc (2:ℝ) = 2 ^ 1 := by norm_num
        _ ≤ 2 ^ k := pow_le_pow_right₀ (by norm_num) k1
    rw [f_U k1, f_one, h_of_le (by push_cast; linarith)]
    push_cast
    rw [show (2:ℝ) ^ k + 1 - 2 = 2 ^ k - 1 by ring, div_self (by linarith)]
    exact ⟨by simp, fun _ => by right; left; simp⟩
  have hA : θ = 2 → 2 ≤ b := by
    intro t; by_contra; exact hU ⟨t, by omega⟩
  have hbθ : θ ≤ b := by
    rcases hθ with t | t
    · rw [t]; exact_mod_cast hA t
    · have : (1:ℝ) ≤ b := by exact_mod_cast hb
      linarith
  induction k with
  | zero => intro h; simp at h; omega
  | succ k ih =>
    intro hk
    rcases le_or_gt (2 ^ k) b with h1 | h1
    · rw [f_H h1 hk.le hA, h_comm]
      exact ⟨le_rfl, fun _ => by left; rw [pow_succ]; omega⟩
    · obtain ⟨i1, i2⟩ := ih h1
      have b1 : (1:ℝ) ≤ b := by exact_mod_cast hb
      have b2 : (b:ℝ) < 2 ^ k := by exact_mod_cast h1
      obtain ⟨s1, s2⟩ := S_real hθ2 b1 hbθ b2
      rw [f_step hb h1.le hA]
      push_cast at i1 ⊢
      rw [show (2:ℝ) ^ (k + 1) = 2 * 2 ^ k by ring]
      refine ⟨by linarith, fun e => ?_⟩
      have e' := s2 (by linarith)
      rcases hθ with t | t
      · right; left; refine ⟨t, ?_⟩
        have : (b:ℝ) ≤ 2 := by linarith
        exact_mod_cast this
      · right; right
        have : (b:ℝ) ≤ 1 := by linarith
        have : b ≤ 1 := by exact_mod_cast this
        have hb1 : b = 1 := by omega
        subst hb1; push_cast at e'; exact ⟨e'.symm, rfl⟩

/-! ### Lemma G -/

lemma G_step {K r : ℝ} (hr : 1 ≤ r) (hK : 2 ≤ K) :
    (r + 1) / (K + (r + 1) - 2) + 2 / (2 * K + r - 1) ≤ r / (K + r - 2) + 2 / (K + r - 1) := by
  have d1 : 0 < K + r - 1 := by linarith
  have d2 : 0 < K + r - 2 := by linarith
  have d3 : 0 < 2 * K + r - 1 := by linarith
  have k1 : (r + 1) / (K + r - 1) - r / (K + r - 2) = (K - 2) / ((K + r - 1) * (K + r - 2)) := by
    rw [div_sub_div _ _ d1.ne' d2.ne']; congr 1; ring
  have k2 : 2 / (K + r - 1) - 2 / (2 * K + r - 1) = 2 * K / ((K + r - 1) * (2 * K + r - 1)) := by
    rw [div_sub_div _ _ d1.ne' d3.ne']; congr 1; ring
  have k3 : (K - 2) / ((K + r - 1) * (K + r - 2)) ≤ 2 * K / ((K + r - 1) * (2 * K + r - 1)) := by
    rw [← div_div, ← div_div, div_right_comm, div_right_comm (2 * K)]
    apply div_le_div_of_nonneg_right _ d1.le
    rw [div_le_div_iff₀ d2 d3]
    nlinarith [mul_nonneg (by linarith : (0:ℝ) ≤ K) (by linarith : (0:ℝ) ≤ r)]
  rw [show K + (r + 1) - 2 = K + r - 1 by ring]
  linarith

lemma G_base1 {r : ℝ} (hr : 2 ≤ r) :
    h 2 (r + 1) (2 * r) + 2 / (2 * (2 * r) + r - 1) < h 2 r (2 * r) := by
  rw [h_of_ge (by linarith), h_of_ge (by linarith)]
  have d1 : 0 < r + 1 + 2 * r - 2 := by linarith
  have d2 : 0 < 2 * (2 * r) + r - 1 := by linarith
  have d3 : 0 < r + 2 * r - 2 := by linarith
  rw [div_add_div _ _ d1.ne' d2.ne', div_lt_div_iff₀ (by positivity) d3]
  nlinarith [mul_pos (by linarith : (0:ℝ) < r) (by linarith : (0:ℝ) < r)]

lemma h_J_anti (hθ : θ ≤ 2) {r r' J : ℝ} (h0 : 1 ≤ r) (h1 : r ≤ r') (h2 : r' ≤ J)
    (h3 : 0 < r + J - θ) : h θ r' J ≤ h θ r J := by
  rw [h_of_ge h2, h_of_ge (h1.trans h2)]
  exact div_le_div₀ (by linarith) (by linarith) h3 (by linarith)

lemma two_le_pow {k : ℕ} (hk : 1 ≤ k) : 2 ≤ 2 ^ k := by
  calc 2 = 2 ^ 1 := rfl
    _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) hk

lemma G : ∀ a p r : ℕ, a = 2 ^ p + r → 1 ≤ r → r < 2 ^ p →
    f 2 (2 ^ p + r + 1) + 2 / (2 * 2 ^ p + r - 1) < 1 + f 2 (2 ^ p + r) := by
  intro a
  induction a using Nat.strong_induction_on with
  | _ a IH =>
  intro p r ha hr hrp
  have hp1 : 1 ≤ p := by
    rcases p with _ | p
    · simp at hrp; omega
    · omega
  rcases Nat.lt_or_ge r 2 with h2 | h2
  · -- r = 1
    have hr1 : r = 1 := by omega
    subst hr1
    rw [f_U hp1]
    have P2 : (2:ℝ) ≤ 2 ^ p := by exact_mod_cast two_le_pow hp1
    have e1 : (2:ℝ) / (2 * 2 ^ p + (1:ℕ) - 1) ≤ 1 / 2 := by
      push_cast; rw [div_le_div_iff₀ (by linarith) (by norm_num)]; linarith
    have e2 : f 2 (2 ^ p + 1 + 1) ≤ 1 := by
      rcases hp1.eq_or_lt with h | h
      · subst h
        have : f 2 (2 ^ 1 + 1 + 1) = 0 := f_pow 2
        rw [this]; norm_num
      · have h4 : 2 < 2 ^ p := by
          calc 2 < 2 ^ 2 := by norm_num
            _ ≤ 2 ^ p := Nat.pow_le_pow_right (by norm_num) h
        have := (S (θ := 2) (Or.inl rfl) p 2 (by norm_num) h4).1
        rw [f_two, h_of_le (by push_cast; exact P2)] at this
        push_cast at this
        have : ((2:ℝ) ^ p - 2) / (2 ^ p + 2 - 2) ≤ 1 := by
          rw [div_le_one (by linarith)]; linarith
        linarith
    linarith
  · clear hp1
    subst ha
    -- induction on p
    induction p with
    | zero => simp at hrp; omega
    | succ q ihq =>
      rcases le_or_gt (2 ^ q) r with h1 | h1
      · -- base
        have q1 : 1 ≤ q := by
          rcases q with _ | q
          · simp at hrp; omega
          · omega
        have e1 := f_H (θ := 2) h1 hrp.le (fun _ => h2)
        have e2 := f_H (θ := 2) (k := q) (r := r + 1) (by omega) (by omega) (fun _ => by omega)
        rw [← add_assoc] at e2
        rw [e1, e2]
        have R2 : (2:ℝ) ≤ r := by exact_mod_cast h2
        have RQ : (r:ℝ) + 1 ≤ 2 ^ (q + 1) := by exact_mod_cast hrp
        have Qpos : (2:ℝ) ≤ 2 ^ q := by exact_mod_cast two_le_pow q1
        rcases h1.eq_or_lt with h | h
        · -- r is a power
          have hf : f 2 (r + 1) = 1 := by rw [← h]; exact f_U q1
          have hf' : f 2 r = 0 := by rw [← h]; exact f_pow q
          have hJ : (2:ℝ) ^ (q + 1) = 2 * r := by rw [← h]; push_cast; ring
          rw [hf, hf']; push_cast; rw [hJ]
          have := G_base1 R2
          linarith
        · obtain ⟨r', hr'⟩ := Nat.exists_eq_add_of_lt h
          have i := IH r (by have : 0 < 2 ^ (q+1) := by positivity
                             omega) q (r' + 1) (by omega) (by omega) (by rw [pow_succ] at hrp; omega)
          rw [show 2 ^ q + (r' + 1) = r by omega] at i
          have c : (2:ℝ) ^ q + (r' + 1) = r := by rw [hr']; push_cast; ring
          push_cast at i ⊢
          have m := h_J_anti (θ := 2) le_rfl (r := r) (r' := r + 1) (J := 2 ^ (q + 1))
            (by linarith) (by linarith) RQ (by linarith)
          have : (2:ℝ) / (2 * 2 ^ (q + 1) + r - 1) ≤ 2 / (2 * 2 ^ q + (r' + 1) - 1) := by
            apply div_le_div_of_nonneg_left (by norm_num)
            · have : (0:ℝ) ≤ r' := by positivity
              linarith
            · rw [pow_succ]; linarith
          linarith
      · have i := ihq h1 (fun m hm => IH m (by
          have : 0 < 2 ^ q := by positivity
          rw [pow_succ]; omega))
        have e1 := f_step (θ := 2) hr h1.le (fun _ => h2)
        have e2 := f_step (θ := 2) (k := q) (r := r + 1) (by omega) (by omega) (fun _ => by omega)
        rw [← add_assoc, ← add_assoc] at e2
        rw [e1, e2]
        have R2 : (2:ℝ) ≤ r := by exact_mod_cast h2
        have Q1 : (1:ℝ) ≤ 2 ^ q := one_le_pow₀ (by norm_num)
        have s := G_step (K := 2 * 2 ^ q) (r := r) (by linarith) (by linarith)
        push_cast at i ⊢
        rw [show (2:ℝ) * 2 ^ (q + 1) = 2 * (2 * 2 ^ q) by ring]
        linarith

/-! ### Lemma G1 -/

lemma G1_aux (h0 : 0 ≤ θ) (h1 : θ ≤ 1) {j r : ℕ} (hr : 1 ≤ r) (hj : 2 ^ j ≤ r)
    (hj2 : r + 1 ≤ 2 ^ (j + 1)) (i : ℕ) :
    f θ (2 ^ (j + 1 + i) + r + 1) - f θ (2 ^ (j + 1 + i) + r)
      < f θ (r + 1) - f θ r + 1 / 2 ^ (j + 1) - 1 / 2 ^ (j + 1 + i) := by
  have R1 : (1:ℝ) ≤ r := by exact_mod_cast hr
  have RJ : (r:ℝ) + 1 ≤ 2 ^ (j + 1) := by exact_mod_cast hj2
  have t2 : ∀ x, θ = 2 → 2 ≤ x := fun x t => by linarith
  induction i with
  | zero =>
    have e1 := f_H (θ := θ) hj (by omega) (by exact_mod_cast t2 r)
    have e2 := f_H (θ := θ) (k := j) (r := r + 1) (by omega) hj2
      (fun t => by exfalso; linarith)
    rw [← add_assoc] at e2
    rw [add_zero, e1, e2]
    have : h θ (r + 1) (2 ^ (j + 1)) < h θ r (2 ^ (j + 1)) := by
      rw [h_of_ge RJ, h_of_ge (by linarith)]
      exact div_lt_div₀ (by linarith) (by linarith) (by linarith) (by linarith)
    push_cast; linarith
  | succ i ih =>
    have JP : 2 ^ (j + 1) ≤ 2 ^ (j + 1 + i) := Nat.pow_le_pow_right (by norm_num) (by omega)
    have e1 := f_step (θ := θ) (k := j + 1 + i) hr (by omega) (fun t => by exfalso; linarith)
    have e2 := f_step (θ := θ) (k := j + 1 + i) (r := r + 1) (by omega) (by omega)
      (fun t => by exfalso; linarith)
    rw [← add_assoc, ← add_assoc] at e2
    rw [show j + 1 + (i + 1) = j + 1 + i + 1 by ring, e1, e2, pow_succ (2:ℝ) (j + 1 + i)]
    obtain ⟨K, hK⟩ : ∃ K : ℝ, K = 2 ^ (j + 1 + i) := ⟨_, rfl⟩
    have K1 : 1 ≤ K := by rw [hK]; exact one_le_pow₀ (by norm_num)
    push_cast
    rw [← hK] at ih ⊢
    have d1 : 0 < 2 * K + r - θ := by linarith
    have d2 : 0 < 2 * K + (r + 1) - θ := by linarith
    have s1 : (r + 1) / (2 * K + (r + 1) - θ) - r / (2 * K + r - θ) ≤ 1 / (2 * K) := by
      have : (r + 1) / (2 * K + (r + 1) - θ) - r / (2 * K + r - θ)
          = (2 * K - θ) / ((2 * K + (r + 1) - θ) * (2 * K + r - θ)) := by
        rw [div_sub_div _ _ d2.ne' d1.ne']; congr 1; ring
      rw [this, div_le_div_iff₀ (by positivity) (by linarith)]
      have a1 : (2 * K - θ) * (2 * K) ≤ (2 * K + r - θ) * (2 * K + (r + 1) - θ) :=
        mul_le_mul (by linarith) (by linarith) (by linarith) d1.le
      linarith
    have s2 : 1 / K - 1 / (K * 2) = 1 / (2 * K) := by
      have : K ≠ 0 := by linarith
      field_simp; norm_num
    linarith

lemma G1 (h0 : 0 ≤ θ) (h1 : θ ≤ 1) {k r : ℕ} (hr : 1 ≤ r) (hrk : r < 2 ^ k)
    (ih : f θ (r + 1) ≤ f θ r + h θ r 1) :
    f θ (2 ^ (k + 1) + r + 1) < f θ (2 ^ (k + 1) + r) + h θ (2 ^ (k + 1) + r) 1 := by
  have l1 : 2 ^ Nat.log 2 r ≤ r := Nat.pow_log_le_self 2 (by omega)
  have l2 : r < 2 ^ (Nat.log 2 r + 1) := Nat.lt_pow_succ_log_self (by norm_num) r
  generalize Nat.log 2 r = j at l1 l2
  have jk : j < k := by
    by_contra hh
    have : 2 ^ k ≤ 2 ^ j := Nat.pow_le_pow_right (by norm_num) (by omega)
    omega
  obtain ⟨i, hi⟩ := Nat.exists_eq_add_of_lt jk
  have a := G1_aux h0 h1 hr l1 l2 (i + 1)
  rw [show j + 1 + (i + 1) = k + 1 by omega] at a
  have R1 : (1:ℝ) ≤ r := by exact_mod_cast hr
  have RJ : (r:ℝ) + 1 ≤ 2 ^ (j + 1) := by exact_mod_cast l2
  obtain ⟨J, hJ⟩ : ∃ J : ℝ, J = 2 ^ (j + 1) := ⟨_, rfl⟩
  obtain ⟨N, hN⟩ : ∃ N : ℝ, N = 2 ^ (k + 1) := ⟨_, rfl⟩
  have JN : J ≤ N := by rw [hJ, hN]; exact pow_le_pow_right₀ (by norm_num) (by omega)
  rw [← hJ] at RJ
  rw [← hJ, ← hN] at a
  rw [← hN]
  rw [h_of_le R1] at ih
  rw [h_of_le (by linarith)]
  have d1 : 0 < (r:ℝ) + 1 - θ := by linarith
  have d2 : 0 < N + r + 1 - θ := by linarith
  have key : (N + r - 1) / (N + r + 1 - θ) - (r - 1) / (r + 1 - θ)
      = (2 - θ) * (N / ((r + 1 - θ) * (N + r + 1 - θ))) := by
    have := d1.ne'; have := d2.ne'
    rw [div_sub_div _ _ d2.ne' d1.ne', ← mul_div_assoc]
    rw [mul_comm (N + r + 1 - θ) (r + 1 - θ)]; congr 1; ring
  have k2 : 1 / J - 1 / N ≤ N / ((r + 1 - θ) * (N + r + 1 - θ)) := by
    have : 1 / J - 1 / N ≤ 1 / J - 1 / (N + J) := by
      have : 1 / (N + J) ≤ 1 / N := one_div_le_one_div_of_le (by linarith) (by linarith)
      linarith
    have e : 1 / J - 1 / (N + J) = N / (J * (N + J)) := by
      have : J ≠ 0 := by linarith
      have : N + J ≠ 0 := by linarith
      field_simp; ring
    have : N / (J * (N + J)) ≤ N / ((r + 1 - θ) * (N + r + 1 - θ)) := by
      apply div_le_div_of_nonneg_left (by linarith) (by positivity)
      exact mul_le_mul (by linarith) (by linarith) d2.le (by linarith)
    linarith
  have k3 : N / ((r + 1 - θ) * (N + r + 1 - θ)) ≤ (2 - θ) * (N / ((r + 1 - θ) * (N + r + 1 - θ))) := by
    have : 0 ≤ N / ((r + 1 - θ) * (N + r + 1 - θ)) := div_nonneg (by linarith) (by positivity)
    nlinarith
  linarith

/-! ### Lemma G2 -/

lemma G2_term {K r : ℝ} (hr : 1 ≤ r) (hK : 1 ≤ K) :
    (r + 2) / (2 * K + (r + 2) - 2) - r / (2 * K + r - 2) ≤ 2 / K - 2 / (K * 2) := by
  have d1 : 0 < 2 * K + r - 2 := by linarith
  have d2 : 0 < 2 * K + (r + 2) - 2 := by linarith
  have : (r + 2) / (2 * K + (r + 2) - 2) - r / (2 * K + r - 2)
      = (4 * K - 4) / ((2 * K + (r + 2) - 2) * (2 * K + r - 2)) := by
    rw [div_sub_div _ _ d2.ne' d1.ne']; congr 1; ring
  rw [this]
  have e : 2 / K - 2 / (K * 2) = 1 / K := by
    have : K ≠ 0 := by linarith
    field_simp; norm_num
  rw [e, div_le_div_iff₀ (by positivity) (by linarith)]
  have a1 : (2 * K - 2) * (2 * K) ≤ (2 * K + r - 2) * (2 * K + (r + 2) - 2) :=
    mul_le_mul (by linarith) (by linarith) (by linarith) d1.le
  linarith

lemma G2_aux {j r : ℕ} (hr : 2 ≤ r) (hj : 2 ^ j ≤ r)
    (hj2 : r + 2 ≤ 2 ^ (j + 1)) (i : ℕ) :
    f 2 (2 ^ (j + 1 + i) + r + 2) - f 2 (2 ^ (j + 1 + i) + r)
      < f 2 (r + 2) - f 2 r + 2 / 2 ^ (j + 1) - 2 / 2 ^ (j + 1 + i) := by
  have R1 : (2:ℝ) ≤ r := by exact_mod_cast hr
  have RJ : (r:ℝ) + 2 ≤ 2 ^ (j + 1) := by exact_mod_cast hj2
  induction i with
  | zero =>
    have e1 := f_H (θ := 2) hj (by omega) (fun _ => hr)
    have e2 := f_H (θ := 2) (k := j) (r := r + 2) (by omega) hj2 (fun _ => by omega)
    rw [← add_assoc] at e2
    rw [add_zero, e1, e2]
    have : h 2 (r + 2) (2 ^ (j + 1)) < h 2 r (2 ^ (j + 1)) := by
      rw [h_of_ge RJ, h_of_ge (by linarith)]
      exact div_lt_div₀ (by linarith) (by linarith) (by linarith) (by linarith)
    push_cast; linarith
  | succ i ih =>
    have JP : 2 ^ (j + 1) ≤ 2 ^ (j + 1 + i) := Nat.pow_le_pow_right (by norm_num) (by omega)
    have e1 := f_step (θ := 2) (k := j + 1 + i) (by omega) (by omega) (fun _ => hr)
    have e2 := f_step (θ := 2) (k := j + 1 + i) (r := r + 2) (by omega) (by omega)
      (fun _ => by omega)
    rw [← add_assoc, ← add_assoc] at e2
    rw [show j + 1 + (i + 1) = j + 1 + i + 1 by ring, e1, e2, pow_succ (2:ℝ) (j + 1 + i)]
    have s := G2_term (K := 2 ^ (j + 1 + i)) (r := r) (by linarith) (one_le_pow₀ (by norm_num))
    push_cast; linarith

lemma f_mersenne (j : ℕ) : 1 ≤ f 2 (2 ^ (j + 2) - 1) := by
  induction j with
  | zero => have : f 2 (2 ^ 1 + 1) = 1 := f_U le_rfl
            simpa using this.ge
  | succ j ih =>
    have hp : 1 ≤ 2 ^ j := Nat.one_le_two_pow
    have hq : 2 ^ (j + 2) = 4 * 2 ^ j := by ring
    have hq' : 2 ^ (j + 1) = 2 * 2 ^ j := by ring
    have hq3 : 2 ^ (j + 1 + 2) = 8 * 2 ^ j := by ring
    have e := f_H (θ := 2) (k := j + 1) (r := 2 ^ (j + 2) - 1) (by omega)
      (by rw [show j + 1 + 1 = j + 2 by ring]; omega) (fun _ => by omega)
    rw [show 2 ^ (j + 1 + 2) - 1 = 2 ^ (j + 1 + 1) + (2 ^ (j + 2) - 1) by
      rw [show j + 1 + 1 = j + 2 by ring]; omega, e]
    have : 0 ≤ h 2 ((2 ^ (j + 2) - 1 : ℕ) : ℝ) ((2 ^ (j + 1 + 1) : ℕ) : ℝ) := by
      unfold h
      apply div_nonneg (abs_nonneg _)
      have a1 : (1:ℝ) ≤ ((2 ^ (j + 2) - 1 : ℕ) : ℝ) := by exact_mod_cast (by omega : 1 ≤ 2 ^ (j + 2) - 1)
      have a2 : (1:ℝ) ≤ ((2 ^ (j + 1 + 1) : ℕ) : ℝ) := by exact_mod_cast Nat.one_le_two_pow
      linarith
    linarith

/-- The case `r = J - 1`. -/
lemma G2_cross {j : ℕ} (hj : 2 ≤ j) (i : ℕ) :
    f 2 (2 ^ (j + 1 + i) + (2 ^ j - 1) + 2) - f 2 (2 ^ (j + 1 + i) + (2 ^ j - 1))
      < 1 - f 2 (2 ^ j - 1) + 1 / 2 ^ j - 2 / 2 ^ (j + 1 + i) := by
  have J4 : 4 ≤ 2 ^ j := by
    calc 4 = 2 ^ 2 := rfl
      _ ≤ 2 ^ j := Nat.pow_le_pow_right (by norm_num) hj
  have hq : 2 ^ (j + 1) = 2 * 2 ^ j := by ring
  obtain ⟨r, hr⟩ : ∃ r, r = 2 ^ j - 1 := ⟨_, rfl⟩
  have rJ : r + 1 = 2 ^ j := by omega
  have JR : (2:ℝ) ^ j = r + 1 := by exact_mod_cast rJ.symm
  have R3 : (3:ℝ) ≤ r := by exact_mod_cast (by omega : 3 ≤ r)
  rw [← hr]
  induction i with
  | zero =>
    rw [add_zero]
    have e2 := f_H (θ := 2) (k := j) (r := r + 2) (by omega) (by omega) (fun _ => by omega)
    rw [← add_assoc] at e2
    have hf : f 2 (r + 2) = 1 := by
      rw [show r + 2 = 2 ^ j + 1 by omega]; exact f_U (by omega)
    have e1 := f_step (θ := 2) (k := j) (r := r) (by omega) (by omega) (fun _ => by omega)
    obtain ⟨q, rfl⟩ : ∃ q, j = q + 1 := ⟨j - 1, by omega⟩
    have e0 := f_H (θ := 2) (k := q) (r := r) (by rw [pow_succ] at rJ J4; omega) (by omega)
      (fun _ => by omega)
    rw [e2, e1, e0, hf]
    push_cast
    rw [pow_succ (2:ℝ) (q + 1), JR, h_of_ge (by linarith), h_of_ge (by linarith)]
    have a1 : ((r + 1) * 2 - (r + 2)) / ((r:ℝ) + 2 + (r + 1) * 2 - 2) < 1 / 3 := by
      rw [div_lt_div_iff₀ (by linarith) (by norm_num)]; linarith
    have a2 : (r:ℝ) / (2 * (r + 1) + r - 2) = 1 / 3 := by
      rw [div_eq_div_iff (by linarith) (by norm_num)]; ring
    have a3 : 0 ≤ ((r:ℝ) + 1 - r) / (r + (r + 1) - 2) := div_nonneg (by linarith) (by linarith)
    have a4 : 2 / (((r:ℝ) + 1) * 2) = 1 / (r + 1) := by
      rw [div_eq_div_iff (by linarith) (by linarith)]; ring
    linarith
  | succ i ih =>
    have JP : 2 ^ (j + 1) ≤ 2 ^ (j + 1 + i) := Nat.pow_le_pow_right (by norm_num) (by omega)
    have e1 := f_step (θ := 2) (k := j + 1 + i) (r := r) (by omega) (by omega) (fun _ => by omega)
    have e2 := f_step (θ := 2) (k := j + 1 + i) (r := r + 2) (by omega) (by omega)
      (fun _ => by omega)
    rw [← add_assoc, ← add_assoc] at e2
    rw [show j + 1 + (i + 1) = j + 1 + i + 1 by ring, e1, e2, pow_succ (2:ℝ) (j + 1 + i)]
    have s := G2_term (K := 2 ^ (j + 1 + i)) (r := r) (by linarith) (one_le_pow₀ (by norm_num))
    push_cast; linarith

end TreeBal
