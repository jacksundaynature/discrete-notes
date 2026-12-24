import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.List.Count
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Logic.Equiv.Fin.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! Soundness of Colless-like indices with rational values of `f`. -/

set_option Elab.async false

namespace Sound

/-! ### Words and their sizes -/

/-- the size `f(d₁) + d₁ f(d₂) + ⋯ + d₁⋯d_h f(0)` of the fully symmetric tree of a word -/
def size {R : Type*} [Semiring R] (f : ℕ → R) : List ℕ → R
  | [] => f 0
  | d :: w => f d + d * size f w

lemma size_le {S : Finset ℕ} (hS : ∀ d ∈ S, 2 ≤ d) {f : ℕ → ℕ} {A : ℕ} (h0 : f 0 ≤ A)
    (hf : ∀ d ∈ S, f d ≤ A) :
    ∀ w : List ℕ, (∀ d ∈ w, d ∈ S) → size f w + A ≤ 2 * A * w.prod
  | [], _ => by simp [size]; omega
  | d :: w, h => by
    have h1 := hf d (h d (by simp))
    have h2 := size_le hS h0 hf w (fun e he => h e (by simp [he]))
    have h3 : 2 ≤ d := hS d (h d (by simp))
    have h4 := Nat.mul_le_mul_left d h2
    have h5 := Nat.mul_le_mul_right A h3
    simp only [size, List.prod_cons, Nat.cast_id]
    nlinarith

/-- the word of a function -/
def wd {S : Finset ℕ} {L : ℕ} (p : Fin L → S) : List ℕ := List.ofFn fun i => (p i : ℕ)

variable {S : Finset ℕ}

lemma wd_mem {L : ℕ} (p : Fin L → S) : ∀ d ∈ wd p, d ∈ S := by
  intro d hd
  obtain ⟨i, rfl⟩ := (List.mem_ofFn' _ _).1 hd
  exact (p i).2

lemma wd_inj {L : ℕ} {p q : Fin L → S} (h : wd p = wd q) : p = q := by
  have := List.ofFn_injective h
  funext i; exact Subtype.ext (congrFun this i)

lemma sum_inv (L : ℕ) : ∑ p : Fin L → S, ((wd p).prod : ℝ)⁻¹ = (∑ d ∈ S, (d : ℝ)⁻¹) ^ L := by
  rw [← Finset.sum_coe_sort S (fun d => (d : ℝ)⁻¹), Fintype.sum_pow]
  refine Finset.sum_congr rfl fun p _ => ?_
  rw [wd, List.prod_ofFn, Nat.cast_prod, Finset.prod_inv_distrib]

lemma growth (C : ℝ) (k : ℕ) {r : ℝ} (hr : 1 < r) : ∃ L : ℕ, C * ((L : ℝ) + 1) ^ k < r ^ L := by
  have h := tendsto_pow_const_div_const_pow_of_one_lt k hr
  have h' := h.eventually (gt_mem_nhds (show (0 : ℝ) < 1 / (2 ^ k * |C| + 1) by positivity))
  obtain ⟨L, h1, h2⟩ := (h'.and (Filter.eventually_ge_atTop 1)).exists
  refine ⟨L, ?_⟩
  have p1 : (0 : ℝ) < r ^ L := by positivity
  have p2 : (0 : ℝ) < 2 ^ k * |C| + 1 := by positivity
  rw [div_lt_div_iff₀ p1 p2] at h1
  have h3 : (1 : ℝ) ≤ L := by exact_mod_cast h2
  have h4 : ((L : ℝ) + 1) ^ k ≤ 2 ^ k * L ^ k := by
    rw [← mul_pow]; exact pow_le_pow_left₀ (by positivity) (by linarith) k
  have h5 : C * ((L : ℝ) + 1) ^ k ≤ |C| * (2 ^ k * L ^ k) :=
    (mul_le_mul_of_nonneg_right (le_abs_self C) (by positivity)).trans
      (mul_le_mul_of_nonneg_left h4 (abs_nonneg C))
  have h6 : (0 : ℝ) ≤ (L : ℝ) ^ k := by positivity
  nlinarith

/-- **Collision.** If `∑ 1/d > 1` over the finite set `S`, then for `f` with values in `ℕ` there
are two different words over `S` that are permutations of each other and have the same size. -/
theorem collision (hS : ∀ d ∈ S, 2 ≤ d) (h1 : 1 < ∑ d ∈ S, (d : ℝ)⁻¹) (f : ℕ → ℕ) :
    ∃ u v : List ℕ, u ≠ v ∧ u.Perm v ∧ (∀ d ∈ u, d ∈ S) ∧ (∀ d ∈ v, d ∈ S) ∧
      size f u = size f v := by
  classical
  by_contra hc
  set A := f 0 + ∑ d ∈ S, f d with hA
  obtain ⟨L, hL⟩ := growth (2 * A + 1) S.card h1
  -- the content of a word
  let κ : (Fin L → S) → (S → Fin (L + 1)) := fun p d =>
    ⟨(wd p).count (d : ℕ), by have := List.count_le_length (a := (d : ℕ)) (l := wd p)
                              simp only [wd, List.length_ofFn] at this ⊢; omega⟩
  have hκ : ∀ p q, κ p = κ q → (wd p).Perm (wd q) := by
    intro p q e
    rw [List.perm_iff_count]
    intro d
    by_cases hd : d ∈ S
    · exact congrArg Fin.val (congrFun e ⟨d, hd⟩)
    · rw [List.count_eq_zero_of_not_mem fun h => hd (wd_mem p d h),
        List.count_eq_zero_of_not_mem fun h => hd (wd_mem q d h)]
  have hs := sum_inv (S := S) L
  rw [← Finset.sum_fiberwise_of_maps_to (g := κ) (t := Finset.univ)
    (fun _ _ => Finset.mem_univ _)] at hs
  have hb : ∀ z ∈ (Finset.univ : Finset (S → Fin (L + 1))),
      ∑ p ∈ Finset.univ.filter (fun p => κ p = z), ((wd p).prod : ℝ)⁻¹ ≤ 2 * A + 1 := by
    intro z _
    rcases (Finset.univ.filter (fun p => κ p = z)).eq_empty_or_nonempty with h | ⟨p₀, hp₀⟩
    · rw [h, Finset.sum_empty]; positivity
    have hz := (Finset.mem_filter.1 hp₀).2
    have hperm : ∀ p ∈ Finset.univ.filter (fun p => κ p = z), (wd p).Perm (wd p₀) := fun p hp =>
      hκ _ _ ((Finset.mem_filter.1 hp).2.trans hz.symm)
    have hpos : 0 < (wd p₀).prod := List.prod_pos fun d hd => by
      have := hS d (wd_mem p₀ d hd); omega
    rw [Finset.sum_congr rfl (fun p hp => by rw [(hperm p hp).prod_eq]), Finset.sum_const,
      nsmul_eq_mul]
    have hcard : (Finset.univ.filter (fun p => κ p = z)).card ≤ 2 * A * (wd p₀).prod + 1 := by
      rw [← Finset.card_range (2 * A * (wd p₀).prod + 1)]
      refine Finset.card_le_card_of_injOn (fun p => size f (wd p)) ?_ ?_
      · intro p hp
        have h2 := size_le hS (f := f) (A := A) (by omega) (fun d hd => by
          have := Finset.single_le_sum (f := f) (fun _ _ => Nat.zero_le _) hd; omega)
          (wd p) (wd_mem p)
        rw [(hperm p (Finset.mem_coe.1 hp)).prod_eq] at h2
        simp only [Finset.coe_range, Set.mem_Iio]; omega
      · intro p hp q hq e
        by_contra hpq
        exact hc ⟨wd p, wd q, fun h => hpq (wd_inj h),
          (hperm p (Finset.mem_coe.1 hp)).trans (hperm q (Finset.mem_coe.1 hq)).symm,
          wd_mem p, wd_mem q, e⟩
    have hn' : (1 : ℝ) ≤ (wd p₀).prod := by exact_mod_cast hpos
    rw [← div_eq_mul_inv, div_le_iff₀ (by linarith)]
    have : ((Finset.univ.filter (fun p => κ p = z)).card : ℝ) ≤ 2 * A * (wd p₀).prod + 1 := by
      exact_mod_cast hcard
    linarith
  have := Finset.sum_le_card_nsmul Finset.univ _ _ hb
  rw [hs, nsmul_eq_mul, Finset.card_univ, Fintype.card_fun, Fintype.card_fin,
    Fintype.card_coe] at this
  push_cast at this
  linarith

/-- the condition on `f`: on `S` it is `b` times an integer plus a multiple of `d - 1` -/
def Hyp (S : Finset ℕ) (f : ℕ → ℝ) : Prop := ∃ b c : ℝ, ∀ d ∈ S, ∃ m : ℤ,
  f d = m * b + (d - 1) * c

lemma size_real {f : ℕ → ℝ} {b c : ℝ} {m : ℕ → ℕ} (h0 : m 0 = 0)
    (hm : ∀ d ∈ S, f d = m d * b + (d - 1) * c) :
    ∀ w : List ℕ, (∀ d ∈ w, d ∈ S) →
      size f w = b * (size m w : ℕ) + c * (w.prod - 1) + f 0 * w.prod
  | [], _ => by simp [size, h0]
  | d :: w, h => by
    have h2 := size_real h0 hm w (fun e he => h e (by simp [he]))
    simp only [size, h2, hm d (h d (by simp)), List.prod_cons, Nat.cast_id]
    push_cast; ring

theorem collision_real (hS : ∀ d ∈ S, 2 ≤ d) (h1 : 1 < ∑ d ∈ S, (d : ℝ)⁻¹) {f : ℕ → ℝ}
    (hf : Hyp S f) : ∃ u v : List ℕ, u ≠ v ∧ u.Perm v ∧ (∀ d ∈ u, d ∈ S) ∧ (∀ d ∈ v, d ∈ S) ∧
      size f u = size f v := by
  classical
  obtain ⟨b, c, h⟩ := hf
  choose! m hm using h
  let K : ℤ := ∑ d ∈ S, |m d|
  let m' : ℕ → ℕ := fun d => if d = 0 then 0 else (m d + K * (d - 1)).toNat
  have hm' : ∀ d ∈ S, f d = m' d * b + (d - 1) * (c - K * b) := by
    intro d hd
    have h2 := hS d hd
    have h3 : |m d| ≤ K := Finset.single_le_sum (f := fun d => |m d|) (fun _ _ => abs_nonneg _) hd
    have h4 : 0 ≤ m d + K * (d - 1) := by
      have h5 := neg_abs_le (m d)
      have h6 : (1 : ℤ) ≤ d - 1 := by omega
      have h7 : 0 ≤ K := (abs_nonneg _).trans h3
      nlinarith
    have h8 : ((m' d : ℕ) : ℝ) = m d + K * (d - 1) := by
      simp only [m', if_neg (show d ≠ 0 by omega)]
      have := Int.toNat_of_nonneg h4
      exact_mod_cast congrArg (Int.cast : ℤ → ℝ) this
    rw [hm d hd, h8]; ring
  obtain ⟨u, v, h1, h2, h3, h4, h6⟩ := collision hS h1 m'
  exact ⟨u, v, h1, h2, h3, h4, by
    rw [size_real (by simp [m']) hm' u h3, size_real (by simp [m']) hm' v h4, h2.prod_eq, h6]⟩

/-! ### The construction for `∑ 1/d ≤ 1` -/

section construction
open Classical

/-- the left end of the interval of `d` -/
noncomputable def left (S : Set ℕ) (d : ℕ) : ℚ :=
  ∑ e ∈ (Finset.range d).filter (· ∈ S), (e : ℚ)⁻¹

/-- rational part of the weight function -/
noncomputable def ratf (S : Set ℕ) (d : ℕ) : ℚ := d * left S d

/-- the weight function -/
noncomputable def con (S : Set ℕ) (d : ℕ) : ℝ := if d = 0 then √2 else ratf S d

lemma ratf_zero (S : Set ℕ) : ratf S 0 = 0 := by simp [ratf]

lemma left_nonneg (S : Set ℕ) (d : ℕ) : 0 ≤ left S d := Finset.sum_nonneg fun _ _ => by positivity

lemma size_con (S : Set ℕ) (hS : ∀ d ∈ S, 2 ≤ d) : ∀ w : List ℕ, (∀ d ∈ w, d ∈ S) →
    size (con S) w = (size (ratf S) w : ℚ) + w.prod * √2
  | [], _ => by simp [size, con, ratf_zero]
  | d :: w, h => by
    have := hS d (h d (by simp))
    simp only [size, size_con S hS w (fun e he => h e (by simp [he])), con, List.prod_cons,
      if_neg (show d ≠ 0 by omega)]
    push_cast; ring

lemma size_append (h : ℕ → ℚ) (h0 : h 0 = 0) (d : ℕ) : ∀ w : List ℕ,
    size h (w ++ [d]) = size h w + w.prod * h d
  | [] => by simp [size, h0]
  | e :: w => by
    simp only [List.cons_append, size, size_append h h0 d w, List.prod_cons]; push_cast; ring

lemma left_step {S : Set ℕ} {a b : ℕ} (ha : a ∈ S) (h : a < b) :
    left S a + (a : ℚ)⁻¹ ≤ left S b := by
  have h1 : a ∉ (Finset.range a).filter (· ∈ S) := by simp
  rw [left, add_comm, ← Finset.sum_insert (f := fun e : ℕ => (e : ℚ)⁻¹) h1]
  refine Finset.sum_le_sum_of_subset_of_nonneg ?_ fun _ _ _ => by positivity
  intro e he
  rcases Finset.mem_insert.1 he with rfl | he
  · simp [ha, h]
  · have := Finset.mem_filter.1 he
    simp only [Finset.mem_filter, Finset.mem_range] at this ⊢
    exact ⟨by omega, this.2⟩

/-- the sums over finite subsets are at most 1 -/
def Small (S : Set ℕ) : Prop := ∀ F : Finset ℕ, (∀ d ∈ F, d ∈ S) → ∑ d ∈ F, (d : ℝ)⁻¹ ≤ 1

lemma left_le {S : Set ℕ} (h : Small S) {a : ℕ} (ha : a ∈ S) : left S a + (a : ℚ)⁻¹ ≤ 1 := by
  have h1 := left_step ha (Nat.lt_succ_self a)
  have h2 := h ((Finset.range (a + 1)).filter (· ∈ S)) fun d hd => (Finset.mem_filter.1 hd).2
  have h3 : left S (a + 1) ≤ 1 := by
    have h4 : ((left S (a + 1) : ℚ) : ℝ) ≤ 1 := by unfold left; push_cast; exact h2
    exact_mod_cast h4
  exact h1.trans h3

lemma size_bounds {S : Set ℕ} (hS : ∀ d ∈ S, 2 ≤ d) (h : Small S) (w : List ℕ) :
    (∀ d ∈ w, d ∈ S) → 0 < w.prod ∧ 0 ≤ size (ratf S) w ∧ size (ratf S) w < w.prod := by
  induction w using List.reverseRecOn with
  | nil => intro _; simp [size, ratf_zero]
  | append_singleton w d ih =>
    intro hw
    obtain ⟨p, l, r⟩ := ih fun e he => hw e (by simp [he])
    have hd : d ∈ S := hw d (by simp)
    have h2 := hS d hd
    have hdq : (0 : ℚ) < d := by exact_mod_cast (by omega : 0 < d)
    have hp : (0 : ℚ) < w.prod := by exact_mod_cast p
    have h3 := left_le h hd
    have h4 : (d : ℚ) * left S d + 1 ≤ d := by
      have := mul_le_mul_of_nonneg_left h3 hdq.le
      rwa [mul_add, mul_inv_cancel₀ hdq.ne', mul_one] at this
    rw [size_append _ (ratf_zero S), List.prod_append, List.prod_singleton]
    refine ⟨Nat.mul_pos p (by omega), ?_, ?_⟩
    · have := left_nonneg S d
      rw [show ratf S d = d * left S d from rfl]; positivity
    · have := mul_le_mul_of_nonneg_left h4 hp.le
      rw [show ratf S d = d * left S d from rfl, Nat.cast_mul]; linarith

lemma last_le {S : Set ℕ} (hS : ∀ d ∈ S, 2 ≤ d) (h : Small S) {u v : List ℕ} {a b : ℕ}
    (hu : ∀ d ∈ u ++ [a], d ∈ S) (hv : ∀ d ∈ v ++ [b], d ∈ S)
    (hp : (u ++ [a]).prod = (v ++ [b]).prod)
    (hs : size (ratf S) (u ++ [a]) = size (ratf S) (v ++ [b])) : b ≤ a := by
  by_contra hab
  have ha : a ∈ S := hu a (by simp)
  have h1 := left_step ha (not_le.1 hab)
  obtain ⟨p, l, r⟩ := size_bounds hS h u fun e he => hu e (by simp [he])
  obtain ⟨p', l', r'⟩ := size_bounds hS h v fun e he => hv e (by simp [he])
  have haq : (0 : ℚ) < a := by have := hS a ha; exact_mod_cast (by omega : 0 < a)
  rw [size_append _ (ratf_zero S), size_append _ (ratf_zero S)] at hs
  rw [List.prod_append, List.prod_append, List.prod_singleton, List.prod_singleton] at hp
  have hpq : (u.prod : ℚ) * a = v.prod * b := by exact_mod_cast hp
  have hpos : (0 : ℚ) < u.prod * a := by
    have : (0 : ℚ) < u.prod := by exact_mod_cast p
    positivity
  have h2 := mul_le_mul_of_nonneg_left h1 hpos.le
  have h3 : (u.prod : ℚ) * a * (a : ℚ)⁻¹ = u.prod := by field_simp
  rw [mul_add, h3] at h2
  rw [show ratf S a = a * left S a from rfl, show ratf S b = b * left S b from rfl] at hs
  have h4 : (u.prod : ℚ) * a * left S b = v.prod * (b * left S b) := by rw [hpq]; ring
  linarith

lemma size_inj {S : Set ℕ} (hS : ∀ d ∈ S, 2 ≤ d) (h : Small S) (u : List ℕ) :
    ∀ v : List ℕ, (∀ d ∈ u, d ∈ S) → (∀ d ∈ v, d ∈ S) → u.prod = v.prod →
      size (ratf S) u = size (ratf S) v → u = v := by
  have big : ∀ (w : List ℕ) (d : ℕ), (∀ e ∈ w ++ [d], e ∈ S) → (w ++ [d]).prod ≠ 1 := by
    intro w d hw e
    rw [List.prod_append, List.prod_singleton] at e
    have := hS d (hw d (by simp))
    have := Nat.eq_one_of_mul_eq_one_left e
    omega
  induction u using List.reverseRecOn with
  | nil =>
    intro v _ hv hp _
    rcases List.eq_nil_or_concat v with rfl | ⟨w, d, rfl⟩
    · rfl
    · rw [List.concat_eq_append] at hv hp
      exact absurd hp.symm (big w d hv)
  | append_singleton u a ih =>
    intro v hu hv hp hs
    rcases List.eq_nil_or_concat v with rfl | ⟨w, b, rfl⟩
    · exact absurd hp (big u a hu)
    · rw [List.concat_eq_append] at hv hp hs ⊢
      have hab : a = b := le_antisymm (last_le hS h hv hu hp.symm hs.symm) (last_le hS h hu hv hp hs)
      subst hab
      have h2 := hS a (hu a (by simp))
      rw [size_append _ (ratf_zero S), size_append _ (ratf_zero S)] at hs
      rw [List.prod_append, List.prod_append, List.prod_singleton] at hp
      have hp' := Nat.eq_of_mul_eq_mul_right (by omega) hp
      rw [hp'] at hs
      rw [ih w (fun e he => hu e (by simp [he])) (fun e he => hv e (by simp [he])) hp'
        (add_right_cancel hs)]

lemma con_inj {S : Set ℕ} (hS : ∀ d ∈ S, 2 ≤ d) (h : Small S) {u v : List ℕ}
    (hu : ∀ d ∈ u, d ∈ S) (hv : ∀ d ∈ v, d ∈ S) (e : size (con S) u = size (con S) v) : u = v := by
  rw [size_con S hS u hu, size_con S hS v hv] at e
  have hp : u.prod = v.prod := by
    by_contra hne
    have h1 : ((v.prod : ℝ) - u.prod) ≠ 0 := by
      intro h0; exact hne (by exact_mod_cast (sub_eq_zero.1 h0).symm)
    apply irrational_sqrt_two
    refine ⟨(size (ratf S) u - size (ratf S) v) / ((v.prod : ℚ) - u.prod), ?_⟩
    rw [Rat.cast_div, Rat.cast_sub, Rat.cast_sub, Rat.cast_natCast, Rat.cast_natCast,
      div_eq_iff h1]
    linarith
  refine size_inj hS h u v hu hv hp ?_
  rw [hp] at e
  exact_mod_cast add_right_cancel e

end construction

/-! ### Trees, Colless-like indices and soundness -/

/-- rooted trees (ordered; `Iso` forgets the order) -/
inductive Tree where
  | node (k : ℕ) (c : Fin k → Tree) : Tree

namespace Tree

/-- equality of trees up to permutations of the children -/
inductive Iso : Tree → Tree → Prop
  | node {k : ℕ} {c c' : Fin k → Tree} (σ : Equiv.Perm (Fin k)) :
      (∀ i, Iso (c i) (c' (σ i))) → Iso (node k c) (node k c')

/-- no vertex has out-degree 1 -/
def Proper : Tree → Prop
  | node k c => k ≠ 1 ∧ ∀ i, Proper (c i)

/-- fully symmetric: at every vertex the subtrees at the children are isomorphic -/
def FullSym : Tree → Prop
  | node _ c => (∀ i, FullSym (c i)) ∧ ∀ i j, Iso (c i) (c j)

/-- the `f`-size: the sum of `f` of the out-degree over all vertices -/
def fsize (f : ℕ → ℝ) : Tree → ℝ
  | node k c => f k + ∑ i, fsize f (c i)

/-- the Colless-like index: the sum of the dissimilarities of the `f`-sizes of the children.
A dissimilarity is a function on multisets, that is, symmetric. -/
noncomputable def index (D : Multiset ℝ → ℝ) (f : ℕ → ℝ) : Tree → ℝ
  | node k c => ∑ i, index D f (c i) +
      if k = 0 then 0 else D (Finset.univ.val.map fun i => fsize f (c i))

/-- dissimilarities: nonnegative, and zero exactly if all entries are equal -/
def IsDissim (D : Multiset ℝ → ℝ) : Prop := (∀ s, 0 ≤ D s) ∧
  ∀ s, s ≠ 0 → (D s = 0 ↔ ∀ x ∈ s, ∀ y ∈ s, x = y)

/-- soundness: the index is zero exactly for the fully symmetric trees -/
def IsSound (D : Multiset ℝ → ℝ) (f : ℕ → ℝ) : Prop :=
  ∀ T : Tree, Proper T → (index D f T = 0 ↔ FullSym T)

/-- all out-degrees are in `S` or zero -/
def DegIn (S : Set ℕ) : Tree → Prop
  | node k c => (k = 0 ∨ k ∈ S) ∧ ∀ i, DegIn S (c i)

/-- soundness for the trees with out-degrees in `S ∪ {0}` -/
def SoundOn (S : Set ℕ) (D : Multiset ℝ → ℝ) (f : ℕ → ℝ) : Prop :=
  ∀ T : Tree, DegIn S T → (index D f T = 0 ↔ FullSym T)

/-- the fully symmetric tree of a word -/
def sym : List ℕ → Tree
  | [] => node 0 Fin.elim0
  | d :: w => node d fun _ => sym w

lemma Iso.refl : ∀ T : Tree, Iso T T
  | Tree.node _ c => Iso.node (Equiv.refl _) fun i => Iso.refl (c i)

lemma sym_degIn {S : Set ℕ} : ∀ w : List ℕ, (∀ d ∈ w, d ∈ S) → DegIn S (sym w)
  | [], _ => ⟨Or.inl rfl, fun i => i.elim0⟩
  | d :: w, h => ⟨Or.inr (h d (by simp)), fun _ => sym_degIn w fun e he => h e (by simp [he])⟩

lemma DegIn.proper {S : Set ℕ} (hS : ∀ d ∈ S, 2 ≤ d) : ∀ T : Tree, DegIn S T → Proper T
  | node k c, ⟨h1, h2⟩ => ⟨by rcases h1 with h | h
                              · omega
                              · have := hS k h; omega, fun i => DegIn.proper hS (c i) (h2 i)⟩

lemma sym_proper : ∀ w : List ℕ, (∀ d ∈ w, 2 ≤ d) → Proper (sym w)
  | [], _ => ⟨by simp, fun i => i.elim0⟩
  | d :: w, h => ⟨by have := h d (by simp); omega,
      fun _ => sym_proper w fun e he => h e (by simp [he])⟩

lemma sym_fsize (f : ℕ → ℝ) : ∀ w : List ℕ, fsize f (sym w) = size f w
  | [] => by simp [sym, fsize, size]
  | d :: w => by simp [sym, fsize, size, sym_fsize f w]

lemma sym_index {D : Multiset ℝ → ℝ} (hD : IsDissim D) (f : ℕ → ℝ) :
    ∀ w : List ℕ, index D f (sym w) = 0
  | [] => by simp [sym, index]
  | d :: w => by
    simp only [sym, index, sym_index hD f w, Finset.sum_const_zero, zero_add]
    split_ifs with h
    · rfl
    · refine (hD.2 _ ?_).2 ?_
      · intro e
        have := congrArg Multiset.card e
        simp at this; exact h this
      · intro x hx y hy
        obtain ⟨_, _, rfl⟩ := Multiset.mem_map.1 hx
        obtain ⟨_, _, rfl⟩ := Multiset.mem_map.1 hy
        rfl

lemma sym_inj : ∀ u v : List ℕ, (∀ d ∈ u, 2 ≤ d) → (∀ d ∈ v, 2 ≤ d) → Iso (sym u) (sym v) → u = v
  | [], [], _, _, _ => rfl
  | [], d :: v, _, hv, h => by
    have := hv d (by simp)
    simp only [sym] at h; cases h; omega
  | d :: u, [], hu, _, h => by
    have := hu d (by simp)
    simp only [sym] at h; cases h; omega
  | d :: u, e :: v, hu, hv, h => by
    have h2 := hu d (by simp)
    simp only [sym] at h
    cases h with
    | node σ h =>
      rw [sym_inj u v (fun x hx => hu x (by simp [hx])) (fun x hx => hv x (by simp [hx]))
        (h ⟨0, by omega⟩)]

lemma Iso.symm {T U : Tree} (h : Iso T U) : Iso U T := by
  induction h with
  | node σ _ ih =>
    refine Iso.node σ.symm fun i => ?_
    have := ih (σ.symm i)
    rwa [Equiv.apply_symm_apply] at this

lemma Iso.trans {T U V : Tree} (h : Iso T U) : Iso U V → Iso T V := by
  induction h generalizing V with
  | node σ _ ih =>
    intro h'
    cases h' with
    | node τ h' => exact Iso.node (σ.trans τ) fun i => ih i (h' (σ i))

lemma Iso.fsize_eq (f : ℕ → ℝ) {T U : Tree} (h : Iso T U) : fsize f T = fsize f U := by
  induction h with
  | @node k c c' σ _ ih =>
    simp only [fsize]
    rw [Finset.sum_congr rfl (fun i _ => ih i), Equiv.sum_comp σ (fun i => fsize f (c' i))]

lemma index_nonneg {D : Multiset ℝ → ℝ} (hD : IsDissim D) (f : ℕ → ℝ) :
    ∀ T : Tree, 0 ≤ index D f T
  | node k c => by
    simp only [index]
    have := Finset.sum_nonneg fun i (_ : i ∈ Finset.univ) => index_nonneg hD f (c i)
    split_ifs
    · linarith
    · have := hD.1 (Finset.univ.val.map fun i => fsize f (c i)); linarith

/-- the index is zero iff at every vertex the sizes of the children are equal -/
lemma index_zero {D : Multiset ℝ → ℝ} (hD : IsDissim D) (f : ℕ → ℝ) (k : ℕ) (c : Fin k → Tree) :
    index D f (node k c) = 0 ↔
      (∀ i, index D f (c i) = 0) ∧ ∀ i j, fsize f (c i) = fsize f (c j) := by
  have h1 : 0 ≤ ∑ i, index D f (c i) := Finset.sum_nonneg fun i _ => index_nonneg hD f (c i)
  have h2 : 0 ≤ (if k = 0 then 0 else D (Finset.univ.val.map fun i => fsize f (c i))) := by
    split_ifs
    · exact le_rfl
    · exact hD.1 _
  have h3 : (if k = 0 then 0 else D (Finset.univ.val.map fun i => fsize f (c i))) = 0 ↔
      ∀ i j, fsize f (c i) = fsize f (c j) := by
    split_ifs with h
    · subst h; exact ⟨fun _ i => i.elim0, fun _ => rfl⟩
    · rw [hD.2 _ fun e => h (by simpa using congrArg Multiset.card e)]
      constructor
      · intro H i j
        exact H _ (Multiset.mem_map.2 ⟨i, Finset.mem_univ i, rfl⟩) _
          (Multiset.mem_map.2 ⟨j, Finset.mem_univ j, rfl⟩)
      · intro H x hx y hy
        obtain ⟨i, _, rfl⟩ := Multiset.mem_map.1 hx
        obtain ⟨j, _, rfl⟩ := Multiset.mem_map.1 hy
        exact H i j
  simp only [index]
  rw [add_eq_zero_iff_of_nonneg h1 h2, h3,
    Finset.sum_eq_zero_iff_of_nonneg fun i _ => index_nonneg hD f (c i)]
  simp

lemma FullSym.index_eq {D : Multiset ℝ → ℝ} (hD : IsDissim D) (f : ℕ → ℝ) :
    ∀ T : Tree, FullSym T → index D f T = 0
  | node k c, ⟨h1, h2⟩ => (index_zero hD f k c).2
      ⟨fun i => FullSym.index_eq hD f (c i) (h1 i), fun i j => (h2 i j).fsize_eq f⟩

lemma FullSym.word {S : Set ℕ} (hS : ∀ d ∈ S, 2 ≤ d) : ∀ T : Tree, DegIn S T → FullSym T →
    ∃ w : List ℕ, (∀ d ∈ w, d ∈ S) ∧ Iso T (sym w)
  | node k c, ⟨h1, h2⟩, ⟨h3, h4⟩ => by
    rcases h1 with rfl | hk
    · refine ⟨[], by simp, ?_⟩
      exact Iso.node (Equiv.refl _) fun i => i.elim0
    · obtain ⟨w, hw, hi⟩ := FullSym.word hS (c ⟨0, by have := hS k hk; omega⟩) (h2 _) (h3 _)
      refine ⟨k :: w, ?_, Iso.node (Equiv.refl _) fun i => (h4 i _).trans hi⟩
      intro d hd
      rcases List.mem_cons.1 hd with rfl | hd
      · exact hk
      · exact hw d hd

/-- [MRR], Lemma 10, one direction: if different words have different sizes, the index is sound -/
theorem sound_of_inj {S : Set ℕ} (hS : ∀ d ∈ S, 2 ≤ d) {D : Multiset ℝ → ℝ} (hD : IsDissim D)
    {f : ℕ → ℝ} (hf : ∀ u v : List ℕ, (∀ d ∈ u, d ∈ S) → (∀ d ∈ v, d ∈ S) →
      size f u = size f v → u = v) : SoundOn S D f := by
  have key : ∀ T : Tree, DegIn S T → index D f T = 0 → FullSym T := by
    intro T
    induction T with
    | node k c ih =>
      rintro ⟨h1, h2⟩ h
      obtain ⟨h3, h4⟩ := (index_zero hD f k c).1 h
      have h5 := fun i => ih i (h2 i) (h3 i)
      refine ⟨h5, fun i j => ?_⟩
      obtain ⟨u, hu, iu⟩ := FullSym.word hS (c i) (h2 i) (h5 i)
      obtain ⟨v, hv, iv⟩ := FullSym.word hS (c j) (h2 j) (h5 j)
      have e : u = v := hf u v hu hv (by
        rw [← sym_fsize, ← sym_fsize, ← iu.fsize_eq f, ← iv.fsize_eq f, h4 i j])
      subst e
      exact iu.trans iv.symm
  exact fun T hT => ⟨key T hT, FullSym.index_eq hD f T⟩

/-- the other direction, for a root with `d` children -/
theorem not_soundOn_of_collision {S : Set ℕ} (hS : ∀ d ∈ S, 2 ≤ d) (hne : S.Nonempty)
    {D : Multiset ℝ → ℝ} (hD : IsDissim D) {f : ℕ → ℝ} {u v : List ℕ} (h1 : u ≠ v)
    (h3 : ∀ d ∈ u, d ∈ S) (h4 : ∀ d ∈ v, d ∈ S) (h6 : size f u = size f v) : ¬ SoundOn S D f := by
  intro hs
  obtain ⟨d, hd⟩ := hne
  have h2 := hS d hd
  let c : Fin d → Tree := fun i => if (i : ℕ) = 0 then sym u else sym v
  have hz : index D f (node d c) = 0 := by
    refine (index_zero hD f d c).2 ⟨fun i => ?_, fun i j => ?_⟩
    · simp only [c]; split_ifs <;> exact sym_index hD f _
    · simp only [c]; split_ifs <;> simp [sym_fsize, h6]
  have hp : DegIn S (node d c) := by
    refine ⟨Or.inr hd, fun i => ?_⟩
    simp only [c]; split_ifs
    · exact sym_degIn u h3
    · exact sym_degIn v h4
  have := ((hs _ hp).1 hz).2 ⟨0, by omega⟩ ⟨1, by omega⟩
  simp only [c, if_pos, if_neg one_ne_zero] at this
  exact h1 (sym_inj u v (fun d hd => hS d (h3 d hd)) (fun d hd => hS d (h4 d hd)) this)

/-- **Theorem 4**: collisions for finite sets with `∑ 1/d > 1` -/
theorem not_soundOn {S : Set ℕ} (hS : ∀ d ∈ S, 2 ≤ d) {F : Finset ℕ} (hF : ∀ d ∈ F, d ∈ S)
    (h1 : 1 < ∑ d ∈ F, (d : ℝ)⁻¹) {D : Multiset ℝ → ℝ} (hD : IsDissim D) {f : ℕ → ℝ}
    (hf : Hyp F f) : ¬ SoundOn S D f := by
  have hne : S.Nonempty := by
    rcases F.eq_empty_or_nonempty with rfl | ⟨d, hd⟩
    · simp at h1; linarith
    · exact ⟨d, hF d hd⟩
  obtain ⟨u, v, a, _, b, c, e⟩ := collision_real (fun d hd => hS d (hF d hd)) h1 hf
  exact not_soundOn_of_collision hS hne hD a (fun d hd => hF d (b d hd))
    (fun d hd => hF d (c d hd)) e

/-- rational values on a finite set satisfy the condition -/
lemma hyp_of_rat {F : Finset ℕ} {f : ℕ → ℝ} (h : ∀ d ∈ F, ∃ q : ℚ, f d = q) : Hyp F f := by
  classical
  choose! q hq using h
  let N : ℕ := ∏ d ∈ F, (q d).den
  refine ⟨(N : ℝ)⁻¹, 0, fun d hd => ?_⟩
  obtain ⟨t, ht⟩ : (q d).den ∣ N := Finset.dvd_prod_of_mem (fun d => (q d).den) hd
  have hN : (N : ℝ) ≠ 0 := by
    have : N ≠ 0 := Finset.prod_ne_zero_iff.2 fun d _ => (q d).den_ne_zero
    exact_mod_cast this
  refine ⟨(q d).num * t, ?_⟩
  have h2 : ((q d).den : ℝ) ≠ 0 := by exact_mod_cast (q d).den_ne_zero
  have h3 : (N : ℝ) = (q d).den * t := by exact_mod_cast ht
  have h4 : (t : ℝ) ≠ 0 := by rintro h; rw [h, mul_zero] at h3; exact hN h3
  rw [hq d hd, h3, mul_zero, add_zero]
  push_cast
  rw [Rat.cast_def]; field_simp

/-- **Theorem 2.** Let `S` be a nonempty set of integers `≥ 2`. There is a weight function with
values `≥ 0`, rational on `S`, whose index is sound for the trees with out-degrees in `S ∪ {0}`,
if and only if `∑ 1/d ≤ 1` over `S` (that is, over every finite subset of `S`). -/
theorem main {S : Set ℕ} (hS : ∀ d ∈ S, 2 ≤ d) {D : Multiset ℝ → ℝ} (hD : IsDissim D) :
    (∃ f : ℕ → ℝ, (∀ n, 0 ≤ f n) ∧ (∀ d ∈ S, ∃ q : ℚ, f d = q) ∧ SoundOn S D f) ↔ Small S := by
  constructor
  · rintro ⟨f, _, hq, hs⟩ F hF
    by_contra h
    exact not_soundOn hS hF (not_le.1 h) hD (hyp_of_rat fun d hd => hq d (hF d hd)) hs
  · intro h
    refine ⟨con S, fun n => ?_, fun d hd => ⟨ratf S d, ?_⟩,
      sound_of_inj hS hD fun u v hu hv e => con_inj hS h hu hv e⟩
    · unfold con; split_ifs
      · positivity
      · have : 0 ≤ ratf S n := mul_nonneg (by positivity) (left_nonneg S n)
        exact_mod_cast this
    · have := hS d hd
      unfold con; rw [if_neg (by omega)]

lemma proper_iff : ∀ T : Tree, Proper T ↔ DegIn {d | 2 ≤ d} T
  | node k c => by
    simp only [Proper, DegIn, Set.mem_ofPred_eq, proper_iff]
    refine and_congr_left fun _ => ?_
    omega

/-- **The conjecture of Mir, Rosselló and Rotger**, for rational values at 2, 3, 4 -/
theorem conjecture_rat {D : Multiset ℝ → ℝ} (hD : IsDissim D) (f : ℕ → ℝ)
    (h : ∀ d ∈ ({2, 3, 4} : Finset ℕ), ∃ q : ℚ, f d = q) : ¬ IsSound D f := by
  intro hs
  refine not_soundOn (S := {d | 2 ≤ d}) (fun _ h => h) (F := {2, 3, 4}) ?_ ?_ hD
    (hyp_of_rat h) fun T hT => hs T ((proper_iff T).2 hT)
  · intro d hd
    simp only [Finset.mem_insert, Finset.mem_singleton] at hd
    simp only [Set.mem_ofPred_eq]; omega
  · rw [Finset.sum_insert (by decide), Finset.sum_insert (by decide), Finset.sum_singleton]
    norm_num

/-- **The conjecture of Mir, Rosselló and Rotger**: no `f : ℕ → ℕ` gives a sound index. -/
theorem conjecture {D : Multiset ℝ → ℝ} (hD : IsDissim D) (f : ℕ → ℕ) :
    ¬ IsSound D (fun n => (f n : ℝ)) :=
  conjecture_rat hD _ fun d _ => ⟨(f d : ℚ), by simp⟩

end Tree
end Sound

#print axioms Sound.collision_real
#print axioms Sound.Tree.main
#print axioms Sound.Tree.conjecture_rat
#print axioms Sound.Tree.conjecture
