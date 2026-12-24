import MidReal

/-! The function `f` (value of the claimed optimal tree) for `1 < θ < 2`, and the lemmas S, G, G2. -/

namespace TreeBalMid

open Real

/-- Value of the tree built by the GFB rule, except that for `1 < θ` a tree with `2^k+1` leaves is
split as `(2^k, 1)`. -/
noncomputable def f (θ : ℝ) (n : ℕ) : ℝ :=
  if hn : n ≤ 2 then 0 else
  if h0 : n = 2 ^ Nat.log 2 n then 0 else
  if n = 2 ^ Nat.log 2 n + 1 ∧ 1 < θ then h θ (2 ^ Nat.log 2 n) 1 else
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

lemma f_U (ht : 1 < θ) {k : ℕ} (hk : 1 ≤ k) : f θ (2 ^ k + 1) = h θ (2 ^ k) 1 := by
  have h2 : 2 ≤ 2 ^ k := by calc 2 = 2 ^ 1 := rfl
    _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) hk
  have hl : Nat.log 2 (2 ^ k + 1) = k := log_eq (by omega)
  rw [f, hl, dif_neg (by omega), dif_neg (by omega), if_pos ⟨rfl, ht⟩]

lemma f_H' {k r : ℕ} (h1 : 2 ^ k ≤ r) (h2 : r < 2 ^ (k + 1)) (h3 : 1 < θ → 2 ≤ r) :
    f θ (2 ^ (k + 1) + r) = f θ r + h θ r (2 ^ (k + 1) : ℕ) := by
  have hl : Nat.log 2 (2 ^ (k + 1) + r) = k + 1 := log_eq h2
  have hp : 0 < 2 ^ k := by positivity
  have hq : 2 ^ (k + 1) = 2 * 2 ^ k := by ring
  rw [f, hl, dif_neg (by omega), dif_neg (by omega), if_neg, if_pos (by omega),
    Nat.add_sub_cancel_left]
  rintro ⟨e, t⟩; have := h3 t; omega

lemma h_self (a : ℝ) : h θ a a = 0 := by simp [h]

lemma f_H {k r : ℕ} (h1 : 2 ^ k ≤ r) (h2 : r ≤ 2 ^ (k + 1)) (h3 : 1 < θ → 2 ≤ r) :
    f θ (2 ^ (k + 1) + r) = f θ r + h θ r (2 ^ (k + 1) : ℕ) := by
  rcases h2.lt_or_eq with h | h
  · exact f_H' h1 h h3
  · subst h
    rw [show 2 ^ (k + 1) + 2 ^ (k + 1) = 2 ^ (k + 2) by ring, f_pow, f_pow, h_self]; simp

lemma f_L' {k r : ℕ} (h1 : 1 ≤ r) (h2 : r < 2 ^ k) (h3 : 1 < θ → 2 ≤ r) :
    f θ (2 ^ (k + 1) + r) = f θ (2 ^ k + r) + h θ (2 ^ k + r : ℕ) (2 ^ k : ℕ) := by
  have hq : 2 ^ (k + 1) = 2 * 2 ^ k := by ring
  have hl : Nat.log 2 (2 ^ (k + 1) + r) = k + 1 := log_eq (by omega)
  rw [f, hl, dif_neg (by omega), dif_neg (by omega), if_neg, if_neg (by omega),
    Nat.add_sub_cancel, show 2 ^ (k + 1) + r - 2 ^ k = 2 ^ k + r by omega]
  rintro ⟨e, t⟩; have := h3 t; omega

/-- One binary step. -/
lemma f_step {k r : ℕ} (h1 : 1 ≤ r) (h2 : r ≤ 2 ^ k) (h3 : 1 < θ → 2 ≤ r) :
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

lemma two_le_pow {k : ℕ} (hk : 1 ≤ k) : 2 ≤ 2 ^ k := by
  calc 2 = 2 ^ 1 := rfl
    _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) hk

lemma S_real (hθ : θ < 2) {D b : ℝ} (hb : 2 ≤ b) (h1 : b < D) :
    h θ D b + b / (2 * D + b - θ) < h θ (2 * D) b := by
  have d1 : 0 < D + b - θ := by linarith
  have d2 : 0 < 2 * D + b - θ := by linarith
  have key : h θ (2 * D) b - (h θ D b + b / (2 * D + b - θ))
      = (D - b) * (b - θ) / ((2 * D + b - θ) * (D + b - θ)) := by
    rw [h_of_le h1.le, h_of_le (by linarith), eq_div_iff (by positivity)]
    have := d1.ne'; have := d2.ne'
    field_simp; ring
  have : 0 < (D - b) * (b - θ) / ((2 * D + b - θ) * (D + b - θ)) :=
    div_pos (mul_pos (by linarith) (by linarith)) (by positivity)
  linarith

lemma S (h1θ : 1 < θ) (h2θ : θ < 2) : ∀ k b : ℕ, 1 ≤ b → b < 2 ^ k →
    f θ (2 ^ k + b) ≤ f θ b + h θ (2 ^ k : ℕ) b ∧
    (f θ (2 ^ k + b) = f θ b + h θ (2 ^ k : ℕ) b → 2 ^ k ≤ 2 * b ∨ b = 1) := by
  intro k b hb
  rcases hb.eq_or_lt with hU | hA
  · subst hU
    intro hk
    have k1 : 1 ≤ k := by
      rcases k with _ | k
      · simp at hk
      · omega
    rw [f_U h1θ k1, f_one]; push_cast
    exact ⟨by simp, fun _ => Or.inr (by trivial)⟩
  have hA2 : 2 ≤ b := hA
  induction k with
  | zero => intro h; simp at h; omega
  | succ k ih =>
    intro hk
    rcases le_or_gt (2 ^ k) b with h1 | h1
    · rw [f_H h1 hk.le (fun _ => hA2), h_comm]
      exact ⟨le_rfl, fun _ => by left; rw [pow_succ]; omega⟩
    · obtain ⟨i1, -⟩ := ih h1
      have b1 : (2:ℝ) ≤ b := by exact_mod_cast hA2
      have b2 : (b:ℝ) < 2 ^ k := by exact_mod_cast h1
      have s1 := S_real h2θ b1 b2
      rw [f_step hb h1.le (fun _ => hA2)]
      push_cast at i1 ⊢
      rw [show (2:ℝ) ^ (k + 1) = 2 * 2 ^ k by ring]
      exact ⟨by linarith, fun e => by exfalso; linarith⟩

/-- `h(x,1)` increases with `x`. -/
lemma h1_mono (h2θ : θ < 2) {x y : ℝ} (hx : 1 ≤ x) (hxy : x ≤ y) : h θ x 1 ≤ h θ y 1 := by
  rw [h_comm θ x, h_comm θ y]
  exact h_mono h2θ.le le_rfl hx hxy (by linarith)

/-! ### Lemma G -/

lemma G_step (h1θ : 1 < θ) (h2θ : θ < 2) {K r : ℝ} (hr : 1 ≤ r) (hK : 2 ≤ K) :
    (r + 1) / (K + (r + 1) - θ) + 2 / (2 * K + r + 1 - θ) ≤ r / (K + r - θ) + 2 / (K + r + 1 - θ) := by
  have d1 : 0 < K + r + 1 - θ := by linarith
  have d2 : 0 < K + r - θ := by linarith
  have d3 : 0 < 2 * K + r + 1 - θ := by linarith
  have k1 : (r + 1) / (K + r + 1 - θ) - r / (K + r - θ) = (K - θ) / ((K + r + 1 - θ) * (K + r - θ)) := by
    rw [div_sub_div _ _ d1.ne' d2.ne']; congr 1; ring
  have k2 : 2 / (K + r + 1 - θ) - 2 / (2 * K + r + 1 - θ)
      = 2 * K / ((K + r + 1 - θ) * (2 * K + r + 1 - θ)) := by
    rw [div_sub_div _ _ d1.ne' d3.ne']; congr 1; ring
  have k3 : (K - θ) / ((K + r + 1 - θ) * (K + r - θ))
      ≤ 2 * K / ((K + r + 1 - θ) * (2 * K + r + 1 - θ)) := by
    rw [← div_div, ← div_div, div_right_comm, div_right_comm (2 * K)]
    apply div_le_div_of_nonneg_right _ d1.le
    rw [div_le_div_iff₀ d2 d3]
    nlinarith [mul_nonneg (by linarith : (0:ℝ) ≤ K) (by linarith : (0:ℝ) ≤ r),
      mul_nonneg (by linarith : (0:ℝ) ≤ K) (by linarith : (0:ℝ) ≤ θ - 1),
      mul_nonneg (by linarith : (0:ℝ) ≤ θ) (by linarith : (0:ℝ) ≤ r + 1 - θ)]
  rw [show K + (r + 1) - θ = K + r + 1 - θ by ring]
  linarith

lemma G_base1 (h1θ : 1 < θ) (h2θ : θ < 2) {r : ℝ} (hr : 2 ≤ r) :
    h θ (r + 1) (2 * r) + 2 / (2 * (2 * r) + r + 1 - θ) < h θ r (2 * r) := by
  rw [h_of_ge (by linarith), h_of_ge (by linarith)]
  have d1 : 0 < r + 1 + 2 * r - θ := by linarith
  have d2 : 0 < 2 * (2 * r) + r + 1 - θ := by linarith
  have d3 : 0 < r + 2 * r - θ := by linarith
  have k1 : (2 * r - r) / (r + 2 * r - θ) - (2 * r - (r + 1)) / (r + 1 + 2 * r - θ)
      = (4 * r - θ) / ((r + 2 * r - θ) * (r + 1 + 2 * r - θ)) := by
    rw [div_sub_div _ _ d3.ne' d1.ne']; congr 1; ring
  have k2 : 2 / (2 * (2 * r) + r + 1 - θ) < (4 * r - θ) / ((r + 2 * r - θ) * (r + 1 + 2 * r - θ)) := by
    rw [div_lt_div_iff₀ d2 (by positivity)]
    nlinarith [mul_nonneg (by linarith : (0:ℝ) ≤ r - 2) (by linarith : (0:ℝ) ≤ r),
      mul_nonneg (by linarith : (0:ℝ) ≤ r - 2) (by linarith : (0:ℝ) ≤ θ),
      mul_nonneg (by linarith : (0:ℝ) ≤ 2 - θ) (by linarith : (0:ℝ) ≤ θ)]
  linarith

lemma h_J_anti (hθ : θ ≤ 2) {r r' J : ℝ} (h0 : 1 ≤ r) (h1 : r ≤ r') (h2 : r' ≤ J)
    (h3 : 0 < r + J - θ) : h θ r' J ≤ h θ r J := by
  rw [h_of_ge h2, h_of_ge (h1.trans h2)]
  exact div_le_div₀ (by linarith) (by linarith) h3 (by linarith)

lemma G (h1θ : 1 < θ) (h2θ : θ < 2) : ∀ a p r : ℕ, a = 2 ^ p + r → 1 ≤ r → r < 2 ^ p →
    f θ (2 ^ p + r + 1) + 2 / (2 * 2 ^ p + r + 1 - θ) < h θ (2 ^ p) 1 + f θ (2 ^ p + r) := by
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
    rw [f_U h1θ hp1]
    have P2 : (2:ℝ) ≤ 2 ^ p := by exact_mod_cast two_le_pow hp1
    rcases hp1.eq_or_lt with hp2 | hp2
    · subst hp2
      have : f θ (2 ^ 1 + 1 + 1) = 0 := f_pow 2
      rw [this, h_of_le (by norm_num)]; push_cast
      have : (2:ℝ) / (2 * 2 ^ 1 + 1 + 1 - θ) < 2 * ((2 ^ 1 - 1) / (2 ^ 1 + 1 - θ)) := by
        rw [← mul_div_assoc, div_lt_div_iff₀ (by linarith) (by linarith)]
        linarith
      linarith
    · have h4 : 4 ≤ 2 ^ p := by
        calc 4 = 2 ^ 2 := by norm_num
          _ ≤ 2 ^ p := Nat.pow_le_pow_right (by norm_num) hp2
      have P4 : (4:ℝ) ≤ 2 ^ p := by exact_mod_cast h4
      have s := (S h1θ h2θ p 2 (by norm_num) (by omega)).1
      rw [f_two] at s
      push_cast at s ⊢
      have m1 : h θ ((2:ℝ) ^ p) 2 ≤ h θ (2 ^ p) 1 := by
        rw [h_of_le (by linarith), h_of_le (by linarith)]
        exact div_le_div₀ (by linarith) (by linarith) (by linarith) (by linarith)
      have m2 := h1_mono h2θ (x := 4) (by norm_num) P4
      have m3 : 2 / (2 * 2 ^ p + 1 + 1 - θ) < h θ 4 1 := by
        rw [h_of_le (by norm_num)]
        apply div_lt_div₀ <;> linarith
      linarith
  · clear hp1
    subst ha
    induction p with
    | zero => simp at hrp; omega
    | succ q ihq =>
      have Q1 : (1:ℝ) ≤ 2 ^ q := one_le_pow₀ (by norm_num)
      have mono := h1_mono h2θ Q1 (by rw [pow_succ]; linarith : (2:ℝ) ^ q ≤ 2 ^ (q + 1))
      rcases le_or_gt (2 ^ q) r with h1 | h1
      · have q1 : 1 ≤ q := by
          rcases q with _ | q
          · simp at hrp; omega
          · omega
        have e1 := f_H (θ := θ) h1 hrp.le (fun _ => h2)
        have e2 := f_H (θ := θ) (k := q) (r := r + 1) (by omega) (by omega) (fun _ => by omega)
        rw [← add_assoc] at e2
        rw [e1, e2]
        have R2 : (2:ℝ) ≤ r := by exact_mod_cast h2
        have RQ : (r:ℝ) + 1 ≤ 2 ^ (q + 1) := by exact_mod_cast hrp
        have Qpos : (2:ℝ) ≤ 2 ^ q := by exact_mod_cast two_le_pow q1
        rcases h1.eq_or_lt with hq | hq
        · have hf : f θ (r + 1) = h θ (2 ^ q) 1 := by rw [← hq]; exact f_U h1θ q1
          have hf' : f θ r = 0 := by rw [← hq]; exact f_pow q
          have hJ : (2:ℝ) ^ (q + 1) = 2 * r := by rw [← hq]; push_cast; ring
          rw [hf, hf']; push_cast; rw [hJ] at mono ⊢
          have := G_base1 h1θ h2θ R2
          linarith
        · obtain ⟨r', hr'⟩ := Nat.exists_eq_add_of_lt hq
          have i := IH r (by have : 0 < 2 ^ (q+1) := by positivity
                             omega) q (r' + 1) (by omega) (by omega) (by rw [pow_succ] at hrp; omega)
          rw [show 2 ^ q + (r' + 1) = r by omega] at i
          have c : (2:ℝ) ^ q + (r' + 1) = r := by rw [hr']; push_cast; ring
          push_cast at i ⊢
          have m := h_J_anti (θ := θ) h2θ.le (r := r) (r' := r + 1) (J := 2 ^ (q + 1))
            (by linarith) (by linarith) RQ (by linarith)
          have : (2:ℝ) / (2 * 2 ^ (q + 1) + r + 1 - θ) ≤ 2 / (2 * 2 ^ q + (r' + 1) + 1 - θ) := by
            apply div_le_div_of_nonneg_left (by norm_num)
            · have : (0:ℝ) ≤ r' := by positivity
              linarith
            · rw [pow_succ]; linarith
          linarith
      · have i := ihq h1 (fun m hm => IH m (by
          have : 0 < 2 ^ q := by positivity
          rw [pow_succ]; omega))
        have e1 := f_step (θ := θ) hr h1.le (fun _ => h2)
        have e2 := f_step (θ := θ) (k := q) (r := r + 1) (by omega) (by omega) (fun _ => by omega)
        rw [← add_assoc, ← add_assoc] at e2
        rw [e1, e2]
        have R2 : (2:ℝ) ≤ r := by exact_mod_cast h2
        have s := G_step h1θ h2θ (K := 2 * 2 ^ q) (r := r) (by linarith) (by linarith)
        push_cast at i ⊢
        rw [show (2:ℝ) * 2 ^ (q + 1) = 2 * (2 * 2 ^ q) by ring]
        linarith

/-! ### Lemma G2 -/

lemma G2_term (h1θ : 1 < θ) (h2θ : θ < 2) {K r : ℝ} (hr : 1 ≤ r) (hK : 1 ≤ K) :
    (r + 2) / (2 * K + (r + 2) - θ) - r / (2 * K + r - θ) ≤ 2 / K - 2 / (K * 2) := by
  have d1 : 0 < 2 * K + r - θ := by linarith
  have d2 : 0 < 2 * K + (r + 2) - θ := by linarith
  have : (r + 2) / (2 * K + (r + 2) - θ) - r / (2 * K + r - θ)
      = (4 * K - 2 * θ) / ((2 * K + (r + 2) - θ) * (2 * K + r - θ)) := by
    rw [div_sub_div _ _ d2.ne' d1.ne']; congr 1; ring
  rw [this]
  have e : 2 / K - 2 / (K * 2) = 1 / K := by
    have : K ≠ 0 := by linarith
    field_simp; norm_num
  rw [e, div_le_div_iff₀ (by positivity) (by linarith)]
  have a1 : (2 * K - θ) * (2 * K) ≤ (2 * K + r - θ) * (2 * K + (r + 2) - θ) :=
    mul_le_mul (by linarith) (by linarith) (by linarith) d1.le
  linarith

lemma G2_aux (h1θ : 1 < θ) (h2θ : θ < 2) {j r : ℕ} (hr : 2 ≤ r) (hj : 2 ^ j ≤ r)
    (hj2 : r + 2 ≤ 2 ^ (j + 1)) (i : ℕ) :
    f θ (2 ^ (j + 1 + i) + r + 2) - f θ (2 ^ (j + 1 + i) + r)
      < f θ (r + 2) - f θ r + 2 / 2 ^ (j + 1) - 2 / 2 ^ (j + 1 + i) := by
  have R1 : (2:ℝ) ≤ r := by exact_mod_cast hr
  have RJ : (r:ℝ) + 2 ≤ 2 ^ (j + 1) := by exact_mod_cast hj2
  induction i with
  | zero =>
    have e1 := f_H (θ := θ) hj (by omega) (fun _ => hr)
    have e2 := f_H (θ := θ) (k := j) (r := r + 2) (by omega) hj2 (fun _ => by omega)
    rw [← add_assoc] at e2
    rw [add_zero, e1, e2]
    have : h θ (r + 2) (2 ^ (j + 1)) < h θ r (2 ^ (j + 1)) := by
      rw [h_of_ge RJ, h_of_ge (by linarith)]
      exact div_lt_div₀ (by linarith) (by linarith) (by linarith) (by linarith)
    push_cast; linarith
  | succ i ih =>
    have JP : 2 ^ (j + 1) ≤ 2 ^ (j + 1 + i) := Nat.pow_le_pow_right (by norm_num) (by omega)
    have e1 := f_step (θ := θ) (k := j + 1 + i) (by omega) (by omega) (fun _ => hr)
    have e2 := f_step (θ := θ) (k := j + 1 + i) (r := r + 2) (by omega) (by omega)
      (fun _ => by omega)
    rw [← add_assoc, ← add_assoc] at e2
    rw [show j + 1 + (i + 1) = j + 1 + i + 1 by ring, e1, e2, pow_succ (2:ℝ) (j + 1 + i)]
    have s := G2_term h1θ h2θ (K := 2 ^ (j + 1 + i)) (r := r) (by linarith) (one_le_pow₀ (by norm_num))
    push_cast; linarith

lemma f_mersenne (h1θ : 1 < θ) (h2θ : θ < 2) (j : ℕ) : 1 / (3 - θ) ≤ f θ (2 ^ (j + 2) - 1) := by
  induction j with
  | zero =>
    have : f θ (2 ^ 1 + 1) = h θ (2 ^ 1) 1 := f_U h1θ le_rfl
    have e : f θ (2 ^ (0 + 2) - 1) = 1 / (3 - θ) := by
      rw [show 2 ^ (0 + 2) - 1 = 2 ^ 1 + 1 by norm_num, this, h_of_le (by norm_num)]
      norm_num
    exact e.ge
  | succ j ih =>
    have hp : 1 ≤ 2 ^ j := Nat.one_le_two_pow
    have hq : 2 ^ (j + 2) = 4 * 2 ^ j := by ring
    have hq' : 2 ^ (j + 1) = 2 * 2 ^ j := by ring
    have hq3 : 2 ^ (j + 1 + 2) = 8 * 2 ^ j := by ring
    have e := f_H (θ := θ) (k := j + 1) (r := 2 ^ (j + 2) - 1) (by omega)
      (by rw [show j + 1 + 1 = j + 2 by ring]; omega) (fun _ => by omega)
    rw [show 2 ^ (j + 1 + 2) - 1 = 2 ^ (j + 1 + 1) + (2 ^ (j + 2) - 1) by
      rw [show j + 1 + 1 = j + 2 by ring]; omega, e]
    have : 0 ≤ h θ ((2 ^ (j + 2) - 1 : ℕ) : ℝ) ((2 ^ (j + 1 + 1) : ℕ) : ℝ) := by
      unfold h
      apply div_nonneg (abs_nonneg _)
      have a1 : (1:ℝ) ≤ ((2 ^ (j + 2) - 1 : ℕ) : ℝ) := by exact_mod_cast (by omega : 1 ≤ 2 ^ (j + 2) - 1)
      have a2 : (1:ℝ) ≤ ((2 ^ (j + 1 + 1) : ℕ) : ℝ) := by exact_mod_cast Nat.one_le_two_pow
      linarith
    linarith

/-- The case `r = J - 1`. -/
lemma G2_cross (h1θ : 1 < θ) (h2θ : θ < 2) {j : ℕ} (hj : 2 ≤ j) (i : ℕ) :
    f θ (2 ^ (j + 1 + i) + (2 ^ j - 1) + 2) - f θ (2 ^ (j + 1 + i) + (2 ^ j - 1))
      < 1 - f θ (2 ^ j - 1) + 1 / 2 ^ j - 2 / 2 ^ (j + 1 + i) := by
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
    have e2 := f_H (θ := θ) (k := j) (r := r + 2) (by omega) (by omega) (fun _ => by omega)
    rw [← add_assoc] at e2
    have hf : f θ (r + 2) ≤ 1 := by
      rw [show r + 2 = 2 ^ j + 1 by omega, f_U h1θ (by omega), JR, h_of_le (by linarith),
        div_le_one (by linarith)]
      linarith
    have e1 := f_step (θ := θ) (k := j) (r := r) (by omega) (by omega) (fun _ => by omega)
    obtain ⟨q, rfl⟩ : ∃ q, j = q + 1 := ⟨j - 1, by omega⟩
    have e0 := f_H (θ := θ) (k := q) (r := r) (by rw [pow_succ] at rJ J4; omega) (by omega)
      (fun _ => by omega)
    rw [e2, e1, e0]
    push_cast
    rw [pow_succ (2:ℝ) (q + 1), JR, h_of_ge (by linarith), h_of_ge (by linarith)]
    have a1 : ((r + 1) * 2 - (r + 2)) / ((r:ℝ) + 2 + (r + 1) * 2 - θ)
        < (r:ℝ) / (2 * (r + 1) + r - θ) := by
      rw [show ((r:ℝ) + 1) * 2 - (r + 2) = r by ring]
      exact div_lt_div_of_pos_left (by linarith) (by linarith) (by linarith)
    have a3 : 0 ≤ ((r:ℝ) + 1 - r) / (r + (r + 1) - θ) := div_nonneg (by linarith) (by linarith)
    have a4 : 2 / (((r:ℝ) + 1) * 2) = 1 / (r + 1) := by
      rw [div_eq_div_iff (by linarith) (by linarith)]; ring
    linarith
  | succ i ih =>
    have JP : 2 ^ (j + 1) ≤ 2 ^ (j + 1 + i) := Nat.pow_le_pow_right (by norm_num) (by omega)
    have e1 := f_step (θ := θ) (k := j + 1 + i) (r := r) (by omega) (by omega) (fun _ => by omega)
    have e2 := f_step (θ := θ) (k := j + 1 + i) (r := r + 2) (by omega) (by omega)
      (fun _ => by omega)
    rw [← add_assoc, ← add_assoc] at e2
    rw [show j + 1 + (i + 1) = j + 1 + i + 1 by ring, e1, e2, pow_succ (2:ℝ) (j + 1 + i)]
    have s := G2_term h1θ h2θ (K := 2 ^ (j + 1 + i)) (r := r) (by linarith) (one_le_pow₀ (by norm_num))
    push_cast; linarith

end TreeBalMid
