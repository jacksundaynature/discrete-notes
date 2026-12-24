import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! For `1 ≤ p ≤ 2` and `n^(p-1) w(n)` nondecreasing, `∑ |a_v - b_v|^p w(n_v)` is least at the
maximally balanced tree. -/

set_option Elab.async false

namespace PBal

/-! ### The costs `d^2 / (v d + u n)` and the inequalities for the induction -/

/-- `(v,u) = (1,0)` gives `d`, and `(v,u) = (0,1)` gives `d^2/n` -/
noncomputable def K (v u d n : ℝ) : ℝ := d ^ 2 / (v * d + u * n)

/-- the margin in (Q) -/
noncomputable def q (v u n : ℝ) : ℝ := 4 / (4 * v + u * n)

section real
variable {v u y e : ℝ}

/-- clear denominators; all coefficients of the difference are nonnegative -/
macro "clear_pos" : tactic => `(tactic|
  (simp only [K, q]
   rcases ‹0 < v ∨ 0 < u› with h | h <;>
   (rw [← sub_nonneg]; field_simp; ring_nf; positivity)))

lemma q_le (hv : 0 ≤ v) (hu : 0 ≤ u) (h : 0 < v ∨ 0 < u) (hy : 0 ≤ y) (he : 0 ≤ e) :
    q v u (2 + y) ≤ K v u (2 + e) (2 + y) := by clear_pos

lemma q_half (hv : 0 ≤ v) (hu : 0 ≤ u) (h : 0 < v ∨ 0 < u) (hy : 0 ≤ y) :
    q v u (2 * (1 + y)) ≤ q v u (1 + y) := by clear_pos

lemma oo_gain1 (hv : 0 ≤ v) (hu : 0 ≤ u) (h : 0 < v ∨ 0 < u) (hy : 0 ≤ y) :
    K v u 2 (2 * y + 2) ≤
      K v u 2 (4 * y + 4) + K v u 1 (2 * y + 3) + K v u 1 (2 * y + 1) := by clear_pos

lemma oo_gain (hv : 0 ≤ v) (hu : 0 ≤ u) (h : 0 < v ∨ 0 < u) (hy : 0 ≤ y) (he : 0 ≤ e) :
    K v u (3 + e) (2 * y + 3 + e) + K v u (1 + e) (2 * y + 3 + e) ≤
      K v u (4 + 2 * e) (4 * y + 6 + 2 * e) + K v u 1 (2 * y + 5 + 2 * e) + K v u 1 (2 * y + 1) := by
  clear_pos

lemma oo_Q (hv : 0 ≤ v) (hu : 0 ≤ u) (h : 0 < v ∨ 0 < u) (hy : 0 ≤ y) (he : 0 ≤ e) :
    K v u (3 + e) (2 * y + 3 + e) + K v u (1 + e) (2 * y + 3 + e) + q v u (4 * y + 6 + 2 * e) ≤
      K v u (4 + 2 * e) (4 * y + 6 + 2 * e) + q v u (2 * y + 3 + e) := by clear_pos

lemma oe_gain (hv : 0 ≤ v) (hu : 0 ≤ u) (h : 0 < v ∨ 0 < u) (hy : 0 ≤ y) (he : 0 ≤ e) :
    K v u (1 + e) (2 * y + 1 + e) + K v u (2 + e) (2 * y + 2 + e) + K v u 1 (4 * y + 3 + 2 * e) ≤
      K v u (3 + 2 * e) (4 * y + 3 + 2 * e) + K v u 1 (2 * y + 3 + 2 * e) := by clear_pos

lemma oe_Q1 (hv : 0 ≤ v) (hu : 0 ≤ u) (h : 0 < v ∨ 0 < u) (hy : 0 ≤ y) :
    K v u 1 (4 * y + 3) + q v u (4 * y + 3) ≤ K v u 3 (4 * y + 3) := by clear_pos

lemma oe_Q1' (hv : 0 ≤ v) (hu : 0 ≤ u) (h : 0 < v ∨ 0 < u) (hy : 0 ≤ y) :
    K v u 1 (2 * y + 1) + K v u 1 (4 * y + 3) + q v u (4 * y + 3) ≤
      K v u 3 (4 * y + 3) + K v u 1 (2 * y + 3) := by clear_pos

lemma oe_Q (hv : 0 ≤ v) (hu : 0 ≤ u) (h : 0 < v ∨ 0 < u) (hy : 0 ≤ y) (he : 0 ≤ e) :
    K v u (2 + e) (2 * y + 2 + e) + K v u (3 + e) (2 * y + 3 + e) + K v u 1 (4 * y + 5 + 2 * e)
        + q v u (4 * y + 5 + 2 * e) ≤
      K v u (5 + 2 * e) (4 * y + 5 + 2 * e) + q v u (2 * y + 2 + e) + q v u (2 * y + 3 + e) := by
  clear_pos

lemma eo_gain (hv : 0 ≤ v) (hu : 0 ≤ u) (h : 0 < v ∨ 0 < u) (hy : 0 ≤ y) (he : 0 ≤ e) :
    K v u (2 + e) (2 * y + 2 + e) + K v u (1 + e) (2 * y + 3 + e) + K v u 1 (4 * y + 5 + 2 * e) ≤
      K v u (3 + 2 * e) (4 * y + 5 + 2 * e) + K v u 1 (2 * y + 1) := by clear_pos

lemma eo_Q2 (hv : 0 ≤ v) (hu : 0 ≤ u) (h : 0 < v ∨ 0 < u) (hy : 0 ≤ y) :
    K v u 1 (2 * y + 3) + K v u 1 (4 * y + 5) + q v u (4 * y + 5) ≤ K v u 3 (4 * y + 5) := by
  clear_pos

lemma eo_Q (hv : 0 ≤ v) (hu : 0 ≤ u) (h : 0 < v ∨ 0 < u) (hy : 0 ≤ y) (he : 0 ≤ e) :
    K v u (3 + e) (2 * y + 3 + e) + K v u (2 + e) (2 * y + 4 + e) + K v u 1 (4 * y + 7 + 2 * e)
        + q v u (4 * y + 7 + 2 * e) ≤
      K v u (5 + 2 * e) (4 * y + 7 + 2 * e) + q v u (2 * y + 3 + e) + q v u (2 * y + 4 + e) := by
  clear_pos

end real
/-! ### The cost of the maximally balanced tree -/

variable {v u : ℝ} {s : ℕ}

lemma K_zero (n : ℝ) : K v u 0 n = 0 := by simp [K]

lemma K_nonneg (hv : 0 ≤ v) (hu : 0 ≤ u) {d n : ℝ} (hd : 0 ≤ d) (hn : 0 ≤ n) : 0 ≤ K v u d n := by
  unfold K; positivity

lemma K_two (d n : ℝ) : K v u (2 * d) (2 * n) = 2 * K v u d n := by
  unfold K
  rw [show v * (2 * d) + u * (2 * n) = 2 * (v * d + u * n) by ring,
    show (2 * d) ^ 2 = 2 * (2 * d ^ 2) by ring, mul_div_mul_left _ _ two_ne_zero, mul_div_assoc]

/-- cost of the maximally balanced tree with `n` leaves; only vertices with at least `s` leaves
count -/
noncomputable def M (v u : ℝ) (s n : ℕ) : ℝ :=
  if n < s ∨ n < 2 then 0 else M v u s (n / 2) + M v u s ((n + 1) / 2) + K v u ((n % 2 : ℕ) : ℝ) n
termination_by n
decreasing_by all_goals omega

lemma M_small {n : ℕ} (h : n < s) : M v u s n = 0 := by rw [M, if_pos (Or.inl h)]

lemma M_even (x : ℕ) : M v u s (2 * x) = 2 * M v u s x := by
  by_cases h : 2 * x < s
  · rw [M_small h, M_small (by omega)]; ring
  · by_cases h2 : x = 0
    · subst h2; rw [Nat.mul_zero, M, if_pos (Or.inr (by norm_num))]; ring
    · rw [M, if_neg (by omega), show 2 * x / 2 = x by omega, show (2 * x + 1) / 2 = x by omega,
        show 2 * x % 2 = 0 by omega, Nat.cast_zero, K_zero]
      ring

/-- the term for odd `m ≥ s` -/
noncomputable def g (v u : ℝ) (s m : ℕ) : ℝ := if s ≤ m then K v u 1 m else 0

lemma g_nonneg (hv : 0 ≤ v) (hu : 0 ≤ u) (m : ℕ) : 0 ≤ g v u s m := by
  unfold g; split_ifs
  · exact K_nonneg hv hu zero_le_one (Nat.cast_nonneg _)
  · exact le_rfl

lemma g_le (hv : 0 ≤ v) (hu : 0 ≤ u) (m : ℕ) : g v u s m ≤ K v u 1 m := by
  unfold g; split_ifs
  · exact le_rfl
  · exact K_nonneg hv hu zero_le_one (Nat.cast_nonneg _)

lemma M_odd (hs : 3 ≤ s) (x : ℕ) :
    M v u s (2 * x + 1) = M v u s x + M v u s (x + 1) + g v u s (2 * x + 1) := by
  unfold g
  split_ifs with h
  · rw [M, if_neg (by omega), show (2 * x + 1) / 2 = x by omega,
      show (2 * x + 1 + 1) / 2 = x + 1 by omega, show (2 * x + 1) % 2 = 1 by omega, Nat.cast_one]
  · rw [M_small (by omega : 2 * x + 1 < s), M_small (by omega : x < s)]
    by_cases h0 : x = 0
    · subst h0; rw [M_small (by omega)]; ring
    · rw [M_small (by omega)]; ring

lemma M_nonneg (hv : 0 ≤ v) (hu : 0 ≤ u) (n : ℕ) : 0 ≤ M v u s n := by
  induction n using Nat.strong_induction_on with
  | _ n IH =>
  rw [M]; split_ifs with h
  · exact le_rfl
  · have := IH (n / 2) (by omega); have := IH ((n + 1) / 2) (by omega)
    have := K_nonneg hv hu (Nat.cast_nonneg (n % 2)) (Nat.cast_nonneg (α := ℝ) n)
    linarith

/-- cost of the split `(a,b)` -/
noncomputable def e (v u : ℝ) (a b : ℕ) : ℝ := K v u ((a : ℝ) - b) (a + b)

/-- (P) and (Q), by a common induction. -/
theorem PQ (hv : 0 ≤ v) (hu : 0 ≤ u) (h0 : 0 < v ∨ 0 < u) (hs : 3 ≤ s) :
    ∀ n a b : ℕ, a + b = n → b ≤ a →
    M v u s (a + b) ≤ M v u s a + M v u s b + e v u a b ∧
    (b < s → b + 3 ≤ a →
      M v u s (a + b) + q v u (a + b) ≤ M v u s a + M v u s b + e v u a b) := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n IH =>
  intro a b hn hab
  -- if `M (a+b) = 0`, both statements are clear
  have small : ∀ a b : ℕ, M v u s (a + b) = 0 → b ≤ a →
      M v u s (a + b) ≤ M v u s a + M v u s b + e v u a b ∧
      (b + 2 ≤ a → M v u s (a + b) + q v u (a + b) ≤ M v u s a + M v u s b + e v u a b) := by
    intro a b h0' hab
    have Ma := M_nonneg (s := s) hv hu a
    have Mb := M_nonneg (s := s) hv hu b
    have hab' : (b : ℝ) ≤ a := by exact_mod_cast hab
    have : 0 ≤ e v u a b := K_nonneg hv hu (by linarith) (by positivity)
    refine ⟨by linarith, fun h => ?_⟩
    obtain ⟨c, rfl⟩ := Nat.exists_eq_add_of_le h
    have := q_le hv hu h0 (y := 2 * b + c) (e := c) (by positivity) (by positivity)
    have h1 : e v u (b + 2 + c) b = K v u (2 + c) (2 + (2 * b + c)) := by
      unfold e; push_cast; congr 1 <;> ring
    have h2 : q v u (((b + 2 + c : ℕ) : ℝ) + b) = q v u (2 + (2 * b + c)) := by
      push_cast; congr 1; ring
    rw [h1, h2] at *
    linarith
  by_cases hns : n < s
  · have := small a b (M_small (by omega)) hab; exact ⟨this.1, fun _ h => this.2 (by omega)⟩
  have IP : ∀ x y, x + y < n → y ≤ x →
      M v u s (x + y) ≤ M v u s x + M v u s y + e v u x y :=
    fun x y h1 h2 => (IH _ h1 x y rfl h2).1
  -- (Q) for a difference of at least 2, if `y + 1 < s`
  have IQ : ∀ x y, x + y < n → y + 1 < s → y + 2 ≤ x →
      M v u s (x + y) + q v u (x + y) ≤ M v u s x + M v u s y + e v u x y := by
    intro x y h1 h2 h3
    by_cases d : x = y + 2
    · refine (small x y ?_ (by omega)).2 h3
      rw [show x + y = 2 * (y + 1) by omega, M_even, M_small h2]; ring
    · exact (IH _ h1 x y rfl (by omega)).2 (by omega) (by omega)
  -- the split of the maximally balanced tree
  have bal : ∀ z : ℕ, M v u s (z + 1 + z) ≤ M v u s (z + 1) + M v u s z + e v u (z + 1) z := by
    intro z
    have h1 := M_odd (v := v) (u := u) hs z
    have h2 := g_le (s := s) hv hu (2 * z + 1)
    have h3 : e v u (z + 1) z = K v u 1 ((2 * z + 1 : ℕ) : ℝ) := by
      unfold e; push_cast; congr 1 <;> ring
    rw [show z + 1 + z = 2 * z + 1 by ring, h3]; linarith
  have qn : ∀ {r t : ℝ}, r = t → q v u r = q v u t := fun h => by rw [h]
  have Kn : ∀ {d d' r t : ℝ}, d = d' → r = t → K v u d r = K v u d' t := fun h h' => by rw [h, h']
  obtain ⟨x, hx | hx⟩ := Nat.even_or_odd' a <;> obtain ⟨y, hy | hy⟩ := Nat.even_or_odd' b
  · -- even, even
    subst hx hy
    have E : M v u s (2 * x + 2 * y) = 2 * M v u s (x + y) := by
      rw [show 2 * x + 2 * y = 2 * (x + y) by omega, M_even]
    have Ee : e v u (2 * x) (2 * y) = 2 * e v u x y := by
      unfold e; rw [← K_two]; push_cast; exact Kn (by ring) (by ring)
    have p := IP x y (by omega) (by omega)
    rw [E, M_even, M_even, Ee]
    refine ⟨by linarith, fun h1 h2 => ?_⟩
    have r := IQ x y (by omega) (by omega) (by omega)
    obtain ⟨c, rfl⟩ := Nat.exists_eq_add_of_le (show y + 2 ≤ x by omega)
    have h3 := q_half hv hu h0 (y := 2 * y + 1 + c) (by positivity)
    have h4 : 0 ≤ q v u (((y + 2 + c : ℕ) : ℝ) + y) := by unfold q; positivity
    rw [qn (show 1 + (2 * (y : ℝ) + 1 + c) = ((y + 2 + c : ℕ) : ℝ) + y by push_cast; ring)] at h3
    rw [qn (show ((2 * (y + 2 + c) : ℕ) : ℝ) + (2 * y : ℕ) = 2 * (1 + (2 * (y : ℝ) + 1 + c)) by
      push_cast; ring)]
    linarith
  · -- even, odd
    subst hx hy
    obtain ⟨c, rfl⟩ := Nat.exists_eq_add_of_le (show y + 1 ≤ x by omega)
    have y0 : (0 : ℝ) ≤ y := Nat.cast_nonneg y
    rcases c with _ | c
    · have := bal (2 * y + 1)
      rw [show 2 * (y + 1 + 0) = 2 * y + 1 + 1 by ring]
      exact ⟨this, fun _ _ => by omega⟩
    have c0 : (0 : ℝ) ≤ c := Nat.cast_nonneg c
    have E : M v u s (2 * (y + 1 + (c + 1)) + (2 * y + 1)) = M v u s (y + 1 + (c + 1) + y) +
        M v u s (y + 1 + (c + 1) + (y + 1)) + K v u 1 (4 * y + 5 + 2 * c) := by
      rw [show 2 * (y + 1 + (c + 1)) + (2 * y + 1) = 2 * (y + 1 + (c + 1) + y) + 1 by ring,
        M_odd hs, g, if_pos (by omega)]
      congr 1; push_cast; exact Kn rfl (by ring)
    have Eb := M_odd (v := v) (u := u) hs y
    have Ee : e v u (2 * (y + 1 + (c + 1))) (2 * y + 1) = K v u (3 + 2 * c) (4 * y + 5 + 2 * c) := by
      unfold e; push_cast; exact Kn (by ring) (by ring)
    have e1 : e v u (y + 1 + (c + 1)) y = K v u (2 + c) (2 * y + 2 + c) := by
      unfold e; push_cast; exact Kn (by ring) (by ring)
    have e2 : e v u (y + 1 + (c + 1)) (y + 1) = K v u (1 + c) (2 * y + 3 + c) := by
      unfold e; push_cast; exact Kn (by ring) (by ring)
    have p := IP (y + 1 + (c + 1)) y (by omega) (by omega)
    have p' := IP (y + 1 + (c + 1)) (y + 1) (by omega) (by omega)
    have hg := g_nonneg (s := s) hv hu (2 * y + 1)
    have Q : 2 * y + 1 < s → M v u s (2 * (y + 1 + (c + 1)) + (2 * y + 1)) +
        q v u (4 * y + 5 + 2 * c) ≤ M v u s (2 * (y + 1 + (c + 1))) + M v u s (2 * y + 1) +
        e v u (2 * (y + 1 + (c + 1))) (2 * y + 1) := by
      intro h1
      rw [E, Ee, M_even]
      rcases c with _ | c
      · -- difference 3
        have := eo_Q2 hv hu h0 y0
        have z1 : M v u s (y + 1 + (0 + 1) + y) = 0 := by
          rw [show y + 1 + (0 + 1) + y = 2 * (y + 1) by ring, M_even, M_small (by omega)]; ring
        have z2 : M v u s (y + 1 + (0 + 1) + (y + 1)) ≤ K v u 1 (2 * y + 3) := by
          rw [show y + 1 + (0 + 1) + (y + 1) = 2 * (y + 1) + 1 by ring, M_odd hs,
            M_small (by omega : y + 1 < s), M_small (by omega : y + 1 + 1 < s), zero_add, zero_add]
          refine (g_le hv hu _).trans (le_of_eq ?_)
          push_cast; exact Kn rfl (by ring)
        have h3 := M_nonneg (s := s) hv hu (y + 1 + (0 + 1))
        have h4 := M_nonneg (s := s) hv hu (2 * y + 1)
        simp only [Nat.cast_zero, mul_zero, add_zero] at *
        linarith
      · have r1 := IQ (y + 1 + (c + 1 + 1)) y (by omega) (by omega) (by omega)
        have r2 := IQ (y + 1 + (c + 1 + 1)) (y + 1) (by omega) (by omega) (by omega)
        have := eo_Q hv hu h0 y0 (Nat.cast_nonneg c)
        rw [e1] at r1; rw [e2] at r2
        rw [qn (show ((y + 1 + (c + 1 + 1) : ℕ) : ℝ) + y = 2 * y + 3 + c by push_cast; ring),
          Kn (show (2 : ℝ) + (c + 1 : ℕ) = 3 + c by push_cast; ring)
            (show 2 * (y : ℝ) + 2 + (c + 1 : ℕ) = 2 * y + 3 + c by push_cast; ring)] at r1
        rw [qn (show ((y + 1 + (c + 1 + 1) : ℕ) : ℝ) + (y + 1 : ℕ) = 2 * y + 4 + c by
            push_cast; ring),
          Kn (show (1 : ℝ) + (c + 1 : ℕ) = 2 + c by push_cast; ring)
            (show 2 * (y : ℝ) + 3 + (c + 1 : ℕ) = 2 * y + 4 + c by push_cast; ring)] at r2
        rw [qn (show 4 * (y : ℝ) + 5 + 2 * (c + 1 : ℕ) = 4 * y + 7 + 2 * c by push_cast; ring),
          Kn rfl (show 4 * (y : ℝ) + 5 + 2 * (c + 1 : ℕ) = 4 * y + 7 + 2 * c by push_cast; ring),
          Kn (show (3 : ℝ) + 2 * (c + 1 : ℕ) = 5 + 2 * c by push_cast; ring)
            (show 4 * (y : ℝ) + 5 + 2 * (c + 1 : ℕ) = 4 * y + 7 + 2 * c by push_cast; ring)]
        linarith
    have hq : ((2 * (y + 1 + (c + 1)) : ℕ) : ℝ) + (2 * y + 1 : ℕ) = 4 * y + 5 + 2 * c := by
      push_cast; ring
    refine ⟨?_, fun h1 _ => by rw [hq]; exact Q h1⟩
    by_cases h : s ≤ 2 * y + 1
    · have := eo_gain hv hu h0 y0 c0
      have hg' : g v u s (2 * y + 1) = K v u 1 (2 * y + 1) := by
        unfold g; rw [if_pos h]; push_cast; rfl
      rw [E, Ee, M_even, Eb, hg']
      rw [e1] at p; rw [e2] at p'
      linarith
    · have := Q (by omega)
      have : 0 ≤ q v u (4 * y + 5 + 2 * c) := by unfold q; positivity
      linarith
  · -- odd, even
    subst hx hy
    obtain ⟨c, rfl⟩ := Nat.exists_eq_add_of_le (show y ≤ x by omega)
    have y0 : (0 : ℝ) ≤ y := Nat.cast_nonneg y
    rcases c with _ | c
    · exact ⟨bal (2 * y), fun _ _ => by omega⟩
    have c0 : (0 : ℝ) ≤ c := Nat.cast_nonneg c
    have E : M v u s (2 * (y + (c + 1)) + 1 + 2 * y) = M v u s (y + (c + 1) + y) +
        M v u s (y + (c + 1) + 1 + y) + K v u 1 (4 * y + 3 + 2 * c) := by
      rw [show 2 * (y + (c + 1)) + 1 + 2 * y = 2 * (y + (c + 1) + y) + 1 by ring,
        M_odd hs, g, if_pos (by omega),
        show y + (c + 1) + y + 1 = y + (c + 1) + 1 + y by ring]
      congr 1; push_cast; exact Kn rfl (by ring)
    have Ea := M_odd (v := v) (u := u) hs (y + (c + 1))
    have Ee : e v u (2 * (y + (c + 1)) + 1) (2 * y) = K v u (3 + 2 * c) (4 * y + 3 + 2 * c) := by
      unfold e; push_cast; exact Kn (by ring) (by ring)
    have e1 : e v u (y + (c + 1)) y = K v u (1 + c) (2 * y + 1 + c) := by
      unfold e; push_cast; exact Kn (by ring) (by ring)
    have e2 : e v u (y + (c + 1) + 1) y = K v u (2 + c) (2 * y + 2 + c) := by
      unfold e; push_cast; exact Kn (by ring) (by ring)
    have hg := g_nonneg (s := s) hv hu (2 * (y + (c + 1)) + 1)
    have hq : ((2 * (y + (c + 1)) + 1 : ℕ) : ℝ) + (2 * y : ℕ) = 4 * y + 3 + 2 * c := by
      push_cast; ring
    have hga : s ≤ 2 * (y + (c + 1)) + 1 →
        g v u s (2 * (y + (c + 1)) + 1) = K v u 1 (2 * y + 3 + 2 * c) := by
      intro h; unfold g; rw [if_pos h]; push_cast; exact Kn rfl (by ring)
    have Q : 2 * y < s → M v u s (2 * (y + (c + 1)) + 1 + 2 * y) +
        q v u (4 * y + 3 + 2 * c) ≤ M v u s (2 * (y + (c + 1)) + 1) + M v u s (2 * y) +
        e v u (2 * (y + (c + 1)) + 1) (2 * y) := by
      intro h1
      rw [E, Ee, Ea]
      rcases c with _ | c
      · -- difference 3
        have z1 : M v u s (y + (0 + 1) + 1 + y) = 0 := by
          rw [show y + (0 + 1) + 1 + y = 2 * (y + 1) by ring, M_even, M_small (by omega)]; ring
        have z2 : M v u s (y + (0 + 1) + y) = g v u s (2 * y + 1) := by
          rw [show y + (0 + 1) + y = 2 * y + 1 by ring, M_odd hs,
            M_small (by omega : y < s), M_small (by omega : y + 1 < s), zero_add, zero_add]
        have h3 := M_nonneg (s := s) hv hu (y + (0 + 1))
        have h4 := M_nonneg (s := s) hv hu (y + (0 + 1) + 1)
        have h5 := M_nonneg (s := s) hv hu (2 * y)
        rw [z1, z2]
        by_cases h : s ≤ 2 * y + 1
        · have := oe_Q1' hv hu h0 y0
          rw [hga (by omega)]
          have h6 := g_le (s := s) hv hu (2 * y + 1)
          rw [Kn rfl (show ((2 * y + 1 : ℕ) : ℝ) = 2 * y + 1 by push_cast; ring)] at h6
          simp only [Nat.cast_zero, mul_zero, add_zero] at *
          linarith
        · have := oe_Q1 hv hu h0 y0
          have h6 : g v u s (2 * y + 1) = 0 := by unfold g; rw [if_neg h]
          simp only [Nat.cast_zero, mul_zero, add_zero] at *
          linarith
      · have r1 := IQ (y + (c + 1 + 1)) y (by omega) (by omega) (by omega)
        have r2 := IQ (y + (c + 1 + 1) + 1) y (by omega) (by omega) (by omega)
        have := oe_Q hv hu h0 y0 (Nat.cast_nonneg c)
        rw [e1] at r1; rw [e2] at r2; rw [M_even]
        rw [qn (show ((y + (c + 1 + 1) : ℕ) : ℝ) + y = 2 * y + 2 + c by push_cast; ring),
          Kn (show (1 : ℝ) + (c + 1 : ℕ) = 2 + c by push_cast; ring)
            (show 2 * (y : ℝ) + 1 + (c + 1 : ℕ) = 2 * y + 2 + c by push_cast; ring)] at r1
        rw [qn (show ((y + (c + 1 + 1) + 1 : ℕ) : ℝ) + y = 2 * y + 3 + c by push_cast; ring),
          Kn (show (2 : ℝ) + (c + 1 : ℕ) = 3 + c by push_cast; ring)
            (show 2 * (y : ℝ) + 2 + (c + 1 : ℕ) = 2 * y + 3 + c by push_cast; ring)] at r2
        rw [qn (show 4 * (y : ℝ) + 3 + 2 * (c + 1 : ℕ) = 4 * y + 5 + 2 * c by push_cast; ring),
          Kn rfl (show 4 * (y : ℝ) + 3 + 2 * (c + 1 : ℕ) = 4 * y + 5 + 2 * c by push_cast; ring),
          Kn (show (3 : ℝ) + 2 * (c + 1 : ℕ) = 5 + 2 * c by push_cast; ring)
            (show 4 * (y : ℝ) + 3 + 2 * (c + 1 : ℕ) = 4 * y + 5 + 2 * c by push_cast; ring)]
        linarith
    refine ⟨?_, fun h1 _ => by rw [hq]; exact Q h1⟩
    by_cases h : s ≤ 2 * (y + (c + 1)) + 1
    · have := oe_gain hv hu h0 y0 c0
      have p := IP (y + (c + 1)) y (by omega) (by omega)
      have p' := IP (y + (c + 1) + 1) y (by omega) (by omega)
      rw [E, Ee, M_even, Ea, hga h]
      rw [e1] at p; rw [e2] at p'
      linarith
    · have := Q (by omega)
      have : 0 ≤ q v u (4 * y + 3 + 2 * c) := by unfold q; positivity
      linarith
  · -- odd, odd
    subst hx hy
    obtain ⟨c, rfl⟩ := Nat.exists_eq_add_of_le (show y ≤ x by omega)
    have y0 : (0 : ℝ) ≤ y := Nat.cast_nonneg y
    have E : M v u s (2 * (y + c) + 1 + (2 * y + 1)) = 2 * M v u s (y + c + 1 + y) := by
      rw [show 2 * (y + c) + 1 + (2 * y + 1) = 2 * (y + c + 1 + y) by ring, M_even]
    have hgb : s ≤ 2 * y + 1 → g v u s (2 * y + 1) = K v u 1 (2 * y + 1) := by
      intro h; unfold g; rw [if_pos h]; push_cast; rfl
    rcases c with _ | _ | c
    · refine ⟨?_, fun _ _ => by omega⟩
      have : e v u (2 * (y + 0) + 1) (2 * y + 1) = 0 := by
        unfold e; rw [← K_zero (v := v) (u := u) (((2 * (y + 0) + 1 : ℕ) : ℝ) + (2 * y + 1 : ℕ))]
        exact Kn (by push_cast; ring) rfl
      rw [E, this, show y + 0 + 1 + y = 2 * y + 1 by ring, show 2 * (y + 0) + 1 = 2 * y + 1 by ring]
      linarith
    · refine ⟨?_, fun _ _ => by omega⟩
      by_cases h : s ≤ 2 * y + 1
      · have p := IP (y + 1 + 1) y (by omega) (by omega)
        have := oo_gain1 hv hu h0 y0
        have Ea := M_odd (v := v) (u := u) hs (y + 1)
        have Eb := M_odd (v := v) (u := u) hs y
        have hga : g v u s (2 * (y + 1) + 1) = K v u 1 (2 * y + 3) := by
          unfold g; rw [if_pos (by omega)]; push_cast; exact Kn rfl (by ring)
        have e1 : e v u (y + 1 + 1) y = K v u 2 (2 * y + 2) := by
          unfold e; push_cast; exact Kn (by ring) (by ring)
        have Ee : e v u (2 * (y + 1) + 1) (2 * y + 1) = K v u 2 (4 * y + 4) := by
          unfold e; push_cast; exact Kn (by ring) (by ring)
        have E2 : M v u s (y + 1 + 1 + y) = 2 * M v u s (y + 1) := by
          rw [show y + 1 + 1 + y = 2 * (y + 1) by ring, M_even]
        simp only [zero_add] at *
        rw [E, Ea, Eb, hga, hgb h, Ee]
        rw [e1] at p
        linarith
      · refine (small _ _ ?_ (by omega)).1
        rw [E, show y + (0 + 1) + 1 + y = 2 * (y + 1) by ring, M_even, M_small (by omega)]; ring
    have c0 : (0 : ℝ) ≤ c := Nat.cast_nonneg c
    have Ea := M_odd (v := v) (u := u) hs (y + (c + 1 + 1))
    have Eb := M_odd (v := v) (u := u) hs y
    have Ee : e v u (2 * (y + (c + 1 + 1)) + 1) (2 * y + 1) =
        K v u (4 + 2 * c) (4 * y + 6 + 2 * c) := by
      unfold e; push_cast; exact Kn (by ring) (by ring)
    have e1 : e v u (y + (c + 1 + 1) + 1) y = K v u (3 + c) (2 * y + 3 + c) := by
      unfold e; push_cast; exact Kn (by ring) (by ring)
    have e2 : e v u (y + (c + 1 + 1)) (y + 1) = K v u (1 + c) (2 * y + 3 + c) := by
      unfold e; push_cast; exact Kn (by ring) (by ring)
    have p := IP (y + (c + 1 + 1) + 1) y (by omega) (by omega)
    have p' := IP (y + (c + 1 + 1)) (y + 1) (by omega) (by omega)
    rw [show y + (c + 1 + 1) + (y + 1) = y + (c + 1 + 1) + 1 + y by ring, e2] at p'
    have hq : ((2 * (y + (c + 1 + 1)) + 1 : ℕ) : ℝ) + (2 * y + 1 : ℕ) = 4 * y + 6 + 2 * c := by
      push_cast; ring
    have hg := g_nonneg (s := s) hv hu (2 * (y + (c + 1 + 1)) + 1)
    have hg2 := g_nonneg (s := s) hv hu (2 * y + 1)
    have Q : 2 * y + 1 < s → M v u s (2 * (y + (c + 1 + 1)) + 1 + (2 * y + 1)) +
        q v u (4 * y + 6 + 2 * c) ≤ M v u s (2 * (y + (c + 1 + 1)) + 1) + M v u s (2 * y + 1) +
        e v u (2 * (y + (c + 1 + 1)) + 1) (2 * y + 1) := by
      intro h1
      have r := IQ (y + (c + 1 + 1) + 1) y (by omega) (by omega) (by omega)
      have := oo_Q hv hu h0 y0 c0
      rw [e1, qn (show ((y + (c + 1 + 1) + 1 : ℕ) : ℝ) + y = 2 * y + 3 + c by push_cast; ring)] at r
      rw [E, Ea, Eb, Ee]
      linarith
    refine ⟨?_, fun h1 _ => by rw [hq]; exact Q h1⟩
    by_cases h : s ≤ 2 * y + 1
    · have := oo_gain hv hu h0 y0 c0
      have hga : g v u s (2 * (y + (c + 1 + 1)) + 1) = K v u 1 (2 * y + 5 + 2 * c) := by
        unfold g; rw [if_pos (by omega)]; push_cast; exact Kn rfl (by ring)
      rw [E, Ea, Eb, Ee, hga, hgb h]
      rw [e1] at p
      linarith
    · have := Q (by omega)
      have : 0 ≤ q v u (4 * y + 6 + 2 * c) := by unfold q; positivity
      linarith

/-! ### Trees -/

/-- Rooted binary trees (ordered; the order of the two children does not matter below). -/
inductive BT where
  | leaf : BT
  | node : BT → BT → BT

namespace BT

/-- number of leaves -/
def n : BT → ℕ
  | leaf => 1
  | node l r => l.n + r.n

lemma n_pos : ∀ t : BT, 1 ≤ t.n
  | leaf => le_rfl
  | node l r => by have := n_pos l; simp only [n]; omega

/-- `|a - b|` -/
def dif (a b : ℕ) : ℕ := (a - b) + (b - a)

/-- `∑_v h(|a_v - b_v|, n_v)` over the inner vertices `v` -/
noncomputable def cost (h : ℕ → ℕ → ℝ) : BT → ℝ
  | leaf => 0
  | node l r => cost h l + cost h r + h (dif l.n r.n) (l.n + r.n)

/-- maximally balanced: the two sides of every inner vertex differ by at most one leaf -/
def IsMB : BT → Prop
  | leaf => True
  | node l r => IsMB l ∧ IsMB r ∧ dif l.n r.n ≤ 1

/-- equality of trees up to exchanging the two children at inner vertices -/
inductive Iso : BT → BT → Prop
  | leaf : Iso leaf leaf
  | node {l r l' r' : BT} : Iso l l' → Iso r r' → Iso (node l r) (node l' r')
  | swap {l r l' r' : BT} : Iso l r' → Iso r l' → Iso (node l r) (node l' r')

/-- the cost `K v u` for the vertices with at least `s` leaves -/
noncomputable def Kc (v u : ℝ) (s d j : ℕ) : ℝ := if s ≤ j then K v u d j else 0

lemma split_eq {a b : ℕ} (h : b ≤ a) : K v u (dif a b : ℕ) ((a + b : ℕ) : ℝ) = e v u a b := by
  unfold e dif; rw [Nat.sub_eq_zero_of_le h, add_zero, Nat.cast_sub h]; push_cast; rfl

lemma dif_comm (a b : ℕ) : dif a b = dif b a := by unfold dif; omega

theorem le_cost (hv : 0 ≤ v) (hu : 0 ≤ u) (h0 : 0 < v ∨ 0 < u) (hs : 3 ≤ s) :
    ∀ t : BT, M v u s t.n ≤ cost (Kc v u s) t
  | leaf => by simp only [n, cost]; rw [M_small (by omega)]
  | node l r => by
    have h1 := le_cost hv hu h0 hs l; have h2 := le_cost hv hu h0 hs r
    simp only [n, cost, Kc]
    split_ifs with c
    · rcases le_total r.n l.n with d | d
      · have := (PQ hv hu h0 hs _ l.n r.n rfl d).1
        rw [split_eq d]; linarith
      · have := (PQ hv hu h0 hs _ r.n l.n rfl d).1
        rw [dif_comm, add_comm l.n, split_eq d]; linarith
    · have := M_nonneg (s := s) hv hu l.n; have := M_nonneg (s := s) hv hu r.n
      rw [M_small (by omega)]; linarith

theorem cost_mb_eq (hs : 3 ≤ s) : ∀ t : BT, IsMB t → cost (Kc v u s) t = M v u s t.n
  | leaf, _ => by simp only [n, cost]; rw [M_small (by omega)]
  | node l r, ⟨h1, h2, h3⟩ => by
    have p1 := n_pos l; have p2 := n_pos r
    simp only [n, cost, Kc]; rw [cost_mb_eq hs l h1, cost_mb_eq hs r h2]
    split_ifs with c
    · rw [M.eq_1 v u s (l.n + r.n), if_neg (by omega),
        show dif l.n r.n = (l.n + r.n) % 2 by unfold dif at *; omega]
      unfold dif at h3
      have : (l.n = (l.n + r.n) / 2 ∧ r.n = (l.n + r.n + 1) / 2) ∨
          (r.n = (l.n + r.n) / 2 ∧ l.n = (l.n + r.n + 1) / 2) := by omega
      rcases this with ⟨e1, e2⟩ | ⟨e1, e2⟩ <;> rw [← e1, ← e2] <;> ring
    · rw [M_small (by omega : l.n < s), M_small (by omega : r.n < s), M_small (by omega)]; ring

/-- For the cost `d^2 / (v d + u n)`, restricted to the vertices with at least `s` leaves, the
maximally balanced tree is optimal. -/
theorem K_opt (hv : 0 ≤ v) (hu : 0 ≤ u) (h0 : 0 < v ∨ 0 < u) (hs : 3 ≤ s) {g t : BT}
    (hg : IsMB g) (e : t.n = g.n) : cost (Kc v u s) g ≤ cost (Kc v u s) t := by
  rw [cost_mb_eq hs g hg, ← e]; exact le_cost hv hu h0 hs t

theorem mb_iso : ∀ g t : BT, IsMB g → IsMB t → t.n = g.n → Iso g t
  | leaf, leaf, _, _, _ => Iso.leaf
  | leaf, node l r, _, _, e => by
    have := n_pos l; have := n_pos r; simp only [n] at e; omega
  | node l r, leaf, _, _, e => by
    have := n_pos l; have := n_pos r; simp only [n] at e; omega
  | node l r, node l' r', ⟨g1, g2, g3⟩, ⟨t1, t2, t3⟩, e => by
    simp only [n] at e
    unfold dif at g3 t3
    have : (l'.n = l.n ∧ r'.n = r.n) ∨ (r'.n = l.n ∧ l'.n = r.n) := by omega
    rcases this with ⟨a, b⟩ | ⟨a, b⟩
    · exact Iso.node (mb_iso l l' g1 t1 a) (mb_iso r r' g2 t2 b)
    · exact Iso.swap (mb_iso l r' g1 t2 a) (mb_iso r l' g2 t1 b)

theorem exists_mb (m : ℕ) (hm : 1 ≤ m) : ∃ t : BT, t.n = m ∧ IsMB t := by
  induction m using Nat.strong_induction_on with
  | _ m IH =>
  by_cases h1 : m = 1
  · exact ⟨leaf, h1.symm, trivial⟩
  · obtain ⟨t1, e1, g1⟩ := IH (m / 2) (by omega) (by omega)
    obtain ⟨t2, e2, g2⟩ := IH ((m + 1) / 2) (by omega) (by omega)
    exact ⟨node t1 t2, by simp only [n]; omega, g1, g2, by unfold dif; omega⟩

lemma Iso.mb {g t : BT} (i : Iso g t) : g.n = t.n ∧ (IsMB g → IsMB t) := by
  induction i with
  | leaf => exact ⟨rfl, fun _ => trivial⟩
  | node _ _ i1 i2 =>
    refine ⟨by simp only [n]; rw [i1.1, i2.1], fun ⟨a, b, c⟩ => ⟨i1.2 a, i2.2 b, ?_⟩⟩
    rw [← i1.1, ← i2.1]; exact c
  | swap _ _ i1 i2 =>
    refine ⟨by simp only [n]; rw [i1.1, i2.1, add_comm], fun ⟨a, b, c⟩ => ⟨i2.2 b, i1.2 a, ?_⟩⟩
    rw [← i1.1, ← i2.1]; unfold dif at *; omega

end BT

end PBal

#print axioms PBal.BT.K_opt
#print axioms PBal.BT.exists_mb
