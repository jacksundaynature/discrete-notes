import Sound
import Mathlib.Data.Nat.Log
import Mathlib.Tactic.LinearCombination

/-! A sound Colless-like index whose weights lie in `ℚ + ℚ√2 + ℚ√3`. -/

set_option Elab.async false

namespace Sound

/-- `1, √2, √3` are linearly independent over `ℚ` -/
lemma indep {p q r : ℚ} (h : (p : ℝ) + q * √2 + r * √3 = 0) : p = 0 ∧ q = 0 ∧ r = 0 := by
  have h2 : √2 * √2 = 2 := Real.mul_self_sqrt (by norm_num)
  have h3 : √3 * √3 = 3 := Real.mul_self_sqrt (by norm_num)
  have i2 : Irrational √2 := irrational_sqrt_two
  have i3 : Irrational √3 := by simpa using Nat.prime_three.irrational_sqrt
  have i6 : Irrational √6 := by
    rw [show (6 : ℝ) = ((6 : ℕ) : ℝ) by norm_num, irrational_sqrt_natCast_iff]
    rintro ⟨n, hn⟩
    have : n ≤ 2 := by nlinarith
    interval_cases n <;> omega
  have e6 : √2 * √3 = √6 := by
    rw [← Real.sqrt_mul (by norm_num)]; norm_num
  have hpq : p * q = 0 := by
    by_contra hne
    apply i2
    refine ⟨(3 * r ^ 2 - p ^ 2 - 2 * q ^ 2) / (2 * (p * q)), ?_⟩
    have hne' : (2 * ((p : ℝ) * q)) ≠ 0 := by exact_mod_cast mul_ne_zero two_ne_zero hne
    push_cast
    rw [div_eq_iff hne']
    have e : ((p : ℝ) + q * √2) ^ 2 = (r * √3) ^ 2 := by
      rw [show (p : ℝ) + q * √2 = -(r * √3) by linarith]; ring
    have e' : (p : ℝ) ^ 2 + 2 * p * q * √2 + q ^ 2 * (√2 * √2) = r ^ 2 * (√3 * √3) := by
      linear_combination e
    rw [h2, h3] at e'
    linarith
  rcases mul_eq_zero.1 hpq with hp | hq
  · subst hp
    have hr : r = 0 := by
      by_contra hr
      apply i6
      refine ⟨-(2 * q) / r, ?_⟩
      have hr' : (r : ℝ) ≠ 0 := by exact_mod_cast hr
      push_cast
      rw [div_eq_iff hr', ← e6]
      push_cast at h
      linear_combination (-√2) * h + (q : ℝ) * h2
    subst hr
    have : (q : ℝ) * √2 = 0 := by simpa using h
    rcases mul_eq_zero.1 this with h | h
    · exact ⟨rfl, by exact_mod_cast h, rfl⟩
    · exact absurd h (by positivity)
  · subst hq
    have hr : r = 0 := by
      by_contra hr
      apply i3
      refine ⟨-p / r, ?_⟩
      have hr' : (r : ℝ) ≠ 0 := by exact_mod_cast hr
      push_cast
      rw [div_eq_iff hr']
      push_cast at h
      linarith
    subst hr
    exact ⟨by simpa using h, rfl, rfl⟩

/-! ### One coordinate -/

/-- one rational coordinate of the weight function: `d` times the position of the side of `d` -/
def co (g : ℕ → ℚ) (d : ℕ) : ℚ := d * g d

lemma co_zero (g : ℕ → ℚ) : co g 0 = 0 := by simp [co]

/-- the interval `[g d, g d + 1/d)` lies in `[0, 1)` for all `d ≥ 2` -/
def Inside (g : ℕ → ℚ) : Prop := ∀ d, 2 ≤ d → 0 ≤ g d ∧ g d + (d : ℚ)⁻¹ ≤ 1

lemma co_bounds {g : ℕ → ℚ} (hg : Inside g) (w : List ℕ) :
    (∀ d ∈ w, 2 ≤ d) → 0 < w.prod ∧ 0 ≤ size (co g) w ∧ size (co g) w < w.prod := by
  induction w using List.reverseRecOn with
  | nil => intro _; simp [size, co_zero]
  | append_singleton w d ih =>
    intro hw
    obtain ⟨p, l, r⟩ := ih fun e he => hw e (by simp [he])
    have h2 : 2 ≤ d := hw d (by simp)
    obtain ⟨h0, h3⟩ := hg d h2
    have hdq : (0 : ℚ) < d := by exact_mod_cast (by omega : 0 < d)
    have hp : (0 : ℚ) < w.prod := by exact_mod_cast p
    have h4 : (d : ℚ) * g d + 1 ≤ d := by
      have := mul_le_mul_of_nonneg_left h3 hdq.le
      rwa [mul_add, mul_inv_cancel₀ hdq.ne', mul_one] at this
    rw [size_append _ (co_zero g), List.prod_append, List.prod_singleton]
    refine ⟨Nat.mul_pos p (by omega), ?_, ?_⟩
    · rw [show co g d = d * g d from rfl]; positivity
    · have := mul_le_mul_of_nonneg_left h4 hp.le
      rw [show co g d = d * g d from rfl, Nat.cast_mul]; linarith

/-- words with the same number of leaves and the same coordinate do not end with letters whose
intervals are disjoint -/
lemma co_sep {g : ℕ → ℚ} (hg : Inside g) {u v : List ℕ} {a b : ℕ}
    (hu : ∀ d ∈ u ++ [a], 2 ≤ d) (hv : ∀ d ∈ v ++ [b], 2 ≤ d)
    (hp : (u ++ [a]).prod = (v ++ [b]).prod)
    (hs : size (co g) (u ++ [a]) = size (co g) (v ++ [b]))
    (h1 : g a + (a : ℚ)⁻¹ ≤ g b) : False := by
  obtain ⟨p, l, r⟩ := co_bounds hg u fun e he => hu e (by simp [he])
  obtain ⟨p', l', r'⟩ := co_bounds hg v fun e he => hv e (by simp [he])
  have haq : (0 : ℚ) < a := by have := hu a (by simp); exact_mod_cast (by omega : 0 < a)
  rw [size_append _ (co_zero g), size_append _ (co_zero g)] at hs
  rw [List.prod_append, List.prod_append, List.prod_singleton, List.prod_singleton] at hp
  have hpq : (u.prod : ℚ) * a = v.prod * b := by exact_mod_cast hp
  have hup : (0 : ℚ) < u.prod := by exact_mod_cast p
  have h2 := mul_le_mul_of_nonneg_left h1 (mul_pos hup haq).le
  have h3 : (u.prod : ℚ) * a * (a : ℚ)⁻¹ = u.prod := by field_simp
  rw [mul_add, h3] at h2
  rw [show co g a = a * g a from rfl, show co g b = b * g b from rfl] at hs
  have h4 : (u.prod : ℚ) * a * g b = v.prod * (b * g b) := by rw [hpq]; ring
  linarith

/-! ### Two coordinates -/

/-- the squares with lower left corner `(g₁ d, g₂ d)` and side `1/d`, `d ≥ 2`, are disjoint -/
def Disj (g₁ g₂ : ℕ → ℚ) : Prop := ∀ a b, 2 ≤ a → 2 ≤ b → a ≠ b →
  (g₁ a + (a : ℚ)⁻¹ ≤ g₁ b ∨ g₁ b + (b : ℚ)⁻¹ ≤ g₁ a) ∨
  (g₂ a + (a : ℚ)⁻¹ ≤ g₂ b ∨ g₂ b + (b : ℚ)⁻¹ ≤ g₂ a)

lemma co_inj {g₁ g₂ : ℕ → ℚ} (i₁ : Inside g₁) (i₂ : Inside g₂) (h : Disj g₁ g₂) (u : List ℕ) :
    ∀ v : List ℕ, (∀ d ∈ u, 2 ≤ d) → (∀ d ∈ v, 2 ≤ d) → u.prod = v.prod →
      size (co g₁) u = size (co g₁) v → size (co g₂) u = size (co g₂) v → u = v := by
  have big : ∀ (w : List ℕ) (d : ℕ), (∀ e ∈ w ++ [d], 2 ≤ e) → (w ++ [d]).prod ≠ 1 := by
    intro w d hw e
    rw [List.prod_append, List.prod_singleton] at e
    have := hw d (by simp)
    have := Nat.eq_one_of_mul_eq_one_left e
    omega
  induction u using List.reverseRecOn with
  | nil =>
    intro v _ hv hp _ _
    rcases List.eq_nil_or_concat v with rfl | ⟨w, d, rfl⟩
    · rfl
    · rw [List.concat_eq_append] at hv hp
      exact absurd hp.symm (big w d hv)
  | append_singleton u a ih =>
    intro v hu hv hp h₁ h₂
    rcases List.eq_nil_or_concat v with rfl | ⟨w, b, rfl⟩
    · exact absurd hp (big u a hu)
    · rw [List.concat_eq_append] at hv hp h₁ h₂ ⊢
      have h2 : 2 ≤ a := hu a (by simp)
      have hab : a = b := by
        by_contra hne
        rcases h a b h2 (hv b (by simp)) hne with (c | c) | (c | c)
        · exact co_sep i₁ hu hv hp h₁ c
        · exact co_sep i₁ hv hu hp.symm h₁.symm c
        · exact co_sep i₂ hu hv hp h₂ c
        · exact co_sep i₂ hv hu hp.symm h₂.symm c
      subst hab
      rw [size_append _ (co_zero _), size_append _ (co_zero _)] at h₁ h₂
      rw [List.prod_append, List.prod_append, List.prod_singleton] at hp
      have hp' := Nat.eq_of_mul_eq_mul_right (by omega) hp
      rw [hp'] at h₁ h₂
      rw [ih w (fun e he => hu e (by simp [he])) (fun e he => hv e (by simp [he])) hp'
        (add_right_cancel h₁) (add_right_cancel h₂)]

/-- the weight function: `f 0 = √3` and `f d = d (g₁ d + g₂ d √2)` for `d ≥ 1` -/
noncomputable def wt (g₁ g₂ : ℕ → ℚ) (d : ℕ) : ℝ :=
  if d = 0 then √3 else d * (g₁ d + g₂ d * √2)

lemma size_wt (g₁ g₂ : ℕ → ℚ) : ∀ w : List ℕ, (∀ d ∈ w, 2 ≤ d) →
    size (wt g₁ g₂) w = (size (co g₁) w : ℚ) + (size (co g₂) w : ℚ) * √2 + w.prod * √3
  | [], _ => by simp [size, wt, co_zero]
  | d :: w, h => by
    have := h d (by simp)
    simp only [size, size_wt g₁ g₂ w (fun e he => h e (by simp [he])), wt, co, List.prod_cons,
      if_neg (show d ≠ 0 by omega)]
    push_cast; ring

lemma wt_inj {g₁ g₂ : ℕ → ℚ} (i₁ : Inside g₁) (i₂ : Inside g₂) (h : Disj g₁ g₂) {u v : List ℕ}
    (hu : ∀ d ∈ u, 2 ≤ d) (hv : ∀ d ∈ v, 2 ≤ d)
    (e : size (wt g₁ g₂) u = size (wt g₁ g₂) v) : u = v := by
  rw [size_wt _ _ u hu, size_wt _ _ v hv] at e
  obtain ⟨h1, h2, h3⟩ := indep (p := size (co g₁) u - size (co g₁) v)
    (q := size (co g₂) u - size (co g₂) v) (r := (u.prod : ℚ) - v.prod) (by
      rw [Rat.cast_sub, Rat.cast_sub, Rat.cast_sub, Rat.cast_natCast, Rat.cast_natCast]
      linear_combination e)
  exact co_inj i₁ i₂ h u v hu hv (by exact_mod_cast sub_eq_zero.1 h3) (sub_eq_zero.1 h1)
    (sub_eq_zero.1 h2)

/-- disjoint squares give a sound index -/
theorem Tree.sound_of_squares {g₁ g₂ : ℕ → ℚ} (i₁ : Inside g₁) (i₂ : Inside g₂)
    (h : Disj g₁ g₂) {D : Multiset ℝ → ℝ} (hD : IsDissim D) : IsSound D (wt g₁ g₂) := fun T hT =>
  sound_of_inj (S := {d | 2 ≤ d}) (fun _ h => h) hD (fun _ _ hu hv e => wt_inj i₁ i₂ h hu hv e) T
    ((proper_iff T).1 hT)

/-! ### Explicit squares: the row `k` contains the squares for `2 ^ k ≤ d < 2 ^ (k + 1)` -/

/-- first coordinate of the corner of the square of `d` -/
def px (d : ℕ) : ℚ := d / 2 ^ Nat.log 2 d - 1

/-- second coordinate of the corner of the square of `d` -/
def py (d : ℕ) : ℚ := 1 - 2 / 2 ^ Nat.log 2 d

lemma log_facts {d : ℕ} (hd : 2 ≤ d) : 1 ≤ Nat.log 2 d ∧ (2 : ℚ) ^ Nat.log 2 d ≤ d ∧
    (d : ℚ) + 1 ≤ 2 * 2 ^ Nat.log 2 d ∧ (d : ℚ)⁻¹ ≤ (2 ^ Nat.log 2 d)⁻¹ := by
  have h1 : 2 ^ Nat.log 2 d ≤ d := Nat.pow_log_le_self 2 (by omega)
  have h2 : d < 2 ^ (Nat.log 2 d + 1) := Nat.lt_pow_succ_log_self (by norm_num) d
  have h1' : (2 : ℚ) ^ Nat.log 2 d ≤ d := by exact_mod_cast h1
  refine ⟨Nat.log_pos (by norm_num) hd, h1', ?_, inv_anti₀ (by positivity) h1'⟩
  have : d + 1 ≤ 2 * 2 ^ Nat.log 2 d := by rw [pow_succ] at h2; omega
  exact_mod_cast this

lemma px_inside : Inside px := fun d hd => by
  obtain ⟨-, h1, h2, h3⟩ := log_facts hd
  have hp : (0 : ℚ) < 2 ^ Nat.log 2 d := by positivity
  have a1 := (one_le_div hp).2 h1
  have a2 : ((d : ℚ) + 1) / 2 ^ Nat.log 2 d ≤ 2 := (div_le_iff₀ hp).2 h2
  rw [add_div, one_div] at a2
  unfold px
  exact ⟨by linarith, by linarith⟩

lemma py_inside : Inside py := fun d hd => by
  obtain ⟨h0, -, -, h3⟩ := log_facts hd
  have hp : (0 : ℚ) < 2 ^ Nat.log 2 d := by positivity
  have a1 : (2 : ℚ) ≤ 2 ^ Nat.log 2 d := by
    calc (2 : ℚ) = 2 ^ 1 := (pow_one _).symm
      _ ≤ _ := pow_le_pow_right₀ (by norm_num) h0
  have a2 : (2 : ℚ) / 2 ^ Nat.log 2 d ≤ 1 := (div_le_one hp).2 a1
  have a3 : (0 : ℚ) < (2 ^ Nat.log 2 d)⁻¹ := by positivity
  unfold py
  rw [div_eq_mul_inv] at a2 ⊢
  exact ⟨by linarith, by linarith⟩

lemma py_step {a b : ℕ} (ha : 2 ≤ a) (h : Nat.log 2 a < Nat.log 2 b) :
    py a + (a : ℚ)⁻¹ ≤ py b := by
  obtain ⟨-, -, -, h3⟩ := log_facts ha
  have hp : (0 : ℚ) < 2 ^ Nat.log 2 a := by positivity
  have a1 : (2 : ℚ) * 2 ^ Nat.log 2 a ≤ 2 ^ Nat.log 2 b := by
    rw [← pow_succ']; exact pow_le_pow_right₀ (by norm_num) h
  have a2 : (2 : ℚ) / 2 ^ Nat.log 2 b ≤ (2 ^ Nat.log 2 a)⁻¹ := by
    rw [div_le_iff₀ (by positivity), ← div_eq_inv_mul, le_div_iff₀ hp]; exact a1
  unfold py
  rw [div_eq_mul_inv] at a2 ⊢
  rw [div_eq_mul_inv]
  linarith

lemma px_step {a b : ℕ} (ha : 2 ≤ a) (h : Nat.log 2 a = Nat.log 2 b) (hab : a < b) :
    px a + (a : ℚ)⁻¹ ≤ px b := by
  obtain ⟨-, -, -, h3⟩ := log_facts ha
  have hp : (0 : ℚ) < 2 ^ Nat.log 2 a := by positivity
  have a1 : (a : ℚ) + 1 ≤ b := by exact_mod_cast hab
  have a2 := (div_le_div_iff_of_pos_right hp).2 a1
  rw [add_div, one_div] at a2
  unfold px
  rw [← h]
  linarith

lemma pxy_disj : Disj px py := by
  intro a b ha hb hab
  rcases lt_trichotomy (Nat.log 2 a) (Nat.log 2 b) with h | h | h
  · exact Or.inr (Or.inl (py_step ha h))
  · rcases lt_or_gt_of_ne hab with c | c
    · exact Or.inl (Or.inl (px_step ha h c))
    · exact Or.inl (Or.inr (px_step hb h.symm c))
  · exact Or.inr (Or.inr (py_step hb h))

/-- **A sound index with weights in a space of dimension 3 over `ℚ`.** With `k = ⌊log₂ d⌋`:
`f 0 = √3`, `f 1 = 0` and `f d = d ((d / 2 ^ k - 1) + (1 - 2 / 2 ^ k) √2)` for `d ≥ 2`. -/
theorem Tree.sound_rank_three : ∃ f : ℕ → ℝ, (∀ n, 0 ≤ f n) ∧
    (∀ n, ∃ p q r : ℚ, f n = p + q * √2 + r * √3) ∧ f 0 = √3 ∧ f 1 = 0 ∧
    (∀ d, 2 ≤ d → f d = d * ((d / 2 ^ Nat.log 2 d - 1) + (1 - 2 / 2 ^ Nat.log 2 d) * √2)) ∧
    ∀ D : Multiset ℝ → ℝ, IsDissim D → IsSound D f := by
  refine ⟨fun n => if n = 1 then 0 else wt px py n, fun n => ?_, fun n => ?_, by simp [wt], by simp,
    fun d hd => ?_, fun D hD T hT => ?_⟩
  · dsimp only
    split_ifs with h1
    · exact le_rfl
    · unfold wt; split_ifs with h0
      · positivity
      · have a1 : (0 : ℝ) ≤ px n := by exact_mod_cast (px_inside n (by omega)).1
        have a2 : (0 : ℝ) ≤ py n := by exact_mod_cast (py_inside n (by omega)).1
        positivity
  · dsimp only
    split_ifs with h1
    · exact ⟨0, 0, 0, by simp⟩
    · unfold wt; split_ifs with h0
      · exact ⟨0, 0, 1, by simp⟩
      · exact ⟨n * px n, n * py n, 0, by push_cast; ring⟩
  · dsimp only
    rw [if_neg (by omega), wt, if_neg (by omega), px, py]
    push_cast; ring
  · refine sound_of_inj (S := {d | 2 ≤ d}) (fun _ h => h) hD (fun u v hu hv e => ?_) T
      ((proper_iff T).1 hT)
    have key : ∀ w : List ℕ, (∀ d ∈ w, 2 ≤ d) →
        size (fun n => if n = 1 then 0 else wt px py n) w = size (wt px py) w := by
      intro w
      induction w with
      | nil => intro _; simp [size]
      | cons d w ih =>
        intro hw
        have := hw d (by simp)
        simp only [size, ih fun e he => hw e (by simp [he]), if_neg (show d ≠ 1 by omega)]
    rw [key u hu, key v hv] at e
    exact wt_inj px_inside py_inside pxy_disj hu hv e

end Sound

#print axioms Sound.Tree.sound_rank_three
#print axioms Sound.Tree.sound_of_squares
