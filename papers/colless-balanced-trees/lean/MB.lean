import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! Weighted Colless indices with a nondecreasing weight are least at the maximally balanced tree. -/

namespace MBal

/-! ### The truncated Colless index of the maximally balanced tree -/

/-- number of vertices with an odd number `≥ s` of leaves in the maximally balanced tree with `n`
leaves -/
def M (s n : ℕ) : ℕ :=
  if n < s ∨ n < 2 then 0 else M s (n / 2) + M s ((n + 1) / 2) + n % 2
termination_by n
decreasing_by all_goals omega

variable {s : ℕ}

lemma M_small {n : ℕ} (h : n < s) : M s n = 0 := by rw [M, if_pos (Or.inl h)]

lemma M_even (x : ℕ) : M s (2 * x) = 2 * M s x := by
  by_cases h : 2 * x < s
  · rw [M_small h, M_small (by omega)]
  · by_cases h2 : x = 0
    · subst h2; rw [Nat.mul_zero, M, if_pos (Or.inr (by norm_num))]
    · rw [M, if_neg (by omega), show 2 * x / 2 = x by omega, show (2 * x + 1) / 2 = x by omega]
      omega

lemma M_odd (hs : 3 ≤ s) (x : ℕ) :
    M s (2 * x + 1) = M s x + M s (x + 1) + if s ≤ 2 * x + 1 then 1 else 0 := by
  split_ifs with h
  · rw [M, if_neg (by omega), show (2 * x + 1) / 2 = x by omega,
      show (2 * x + 1 + 1) / 2 = x + 1 by omega]
    omega
  · rw [M_small (by omega : 2 * x + 1 < s), M_small (by omega : x < s)]
    by_cases h0 : x = 0
    · subst h0; rw [M_small (by omega)]
    · rw [M_small (by omega)]

/-- (P) and (Q), by a common induction. -/
theorem PQ (hs : 3 ≤ s) : ∀ n a b : ℕ, a + b = n → b ≤ a →
    M s (a + b) + b ≤ M s a + M s b + a ∧
    (b < s → b + 3 ≤ a → M s (a + b) + b + 1 ≤ M s a + a) := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n IH =>
  intro a b e hab
  by_cases hn : n < s
  · rw [M_small (by omega : a + b < s)]; omega
  have IP : ∀ x y, x + y < n → y ≤ x → M s (x + y) + y ≤ M s x + M s y + x :=
    fun x y h1 h2 => (IH _ h1 x y rfl h2).1
  have IQ : ∀ x y, x + y < n → y < s → y + 3 ≤ x → M s (x + y) + y + 1 ≤ M s x + x :=
    fun x y h1 h2 h3 => (IH _ h1 x y rfl (by omega)).2 h2 h3
  -- a balanced split of a number `2 z` with `z < s`
  have Z : ∀ z, z < s → M s (2 * z) = 0 := fun z h => by rw [M_even, M_small h]
  obtain ⟨x, hx | hx⟩ := Nat.even_or_odd' a <;> obtain ⟨y, hy | hy⟩ := Nat.even_or_odd' b
  · -- even, even
    have E : M s (a + b) = 2 * M s (x + y) := by
      rw [show a + b = 2 * (x + y) by omega, M_even]
    have Ea : M s a = 2 * M s x := by rw [hx, M_even]
    have Eb : M s b = 2 * M s y := by rw [hy, M_even]
    have p := IP x y (by omega) (by omega)
    refine ⟨by omega, fun h1 h2 => ?_⟩
    have y0 : M s y = 0 := M_small (by omega)
    by_cases d : x = y + 2
    · have := Z (y + 1) (by omega)
      rw [show 2 * (y + 1) = x + y by omega] at this; omega
    · have := IQ x y (by omega) (by omega) (by omega); omega
  · -- even, odd
    have E : M s (a + b) = M s (x + y) + M s (x + (y + 1)) + 1 := by
      rw [show a + b = 2 * (x + y) + 1 by omega, M_odd hs, if_pos (by omega)]; rfl
    have Ea : M s a = 2 * M s x := by rw [hx, M_even]
    have Eb := M_odd hs y
    rw [← hy] at Eb
    have p := IP x y (by omega) (by omega)
    have p' := IP x (y + 1) (by omega) (by omega)
    have Q : b < s → b + 3 ≤ a → M s (a + b) + b + 1 ≤ M s a + a := by
      intro h1 h2
      have y0 : M s y = 0 := M_small (by omega)
      have y1 : M s (y + 1) = 0 := M_small (by omega)
      by_cases d : x = y + 2
      · have := Z (y + 1) (by omega)
        rw [show 2 * (y + 1) = x + y by omega] at this; omega
      · have q := IQ x y (by omega) (by omega) (by omega)
        by_cases d' : x = y + 3
        · have := Z (y + 2) (by omega)
          rw [show 2 * (y + 2) = x + (y + 1) by omega] at this; omega
        · have := IQ x (y + 1) (by omega) (by omega) (by omega); omega
    refine ⟨?_, Q⟩
    by_cases h : s ≤ b
    · rw [if_pos h] at Eb; omega
    · by_cases d : a = b + 1
      · have : x = y + 1 := by omega
        subst this
        have : M s (y + 1 + (y + 1)) = 2 * M s (y + 1) := by rw [← M_even]; congr 1; ring
        have := M_small (s := s) (n := y) (by omega)
        have := M_small (s := s) (n := y + 1) (by omega)
        have h3 : M s (y + 1 + y) ≤ 1 := by
          have := M_odd hs y
          rw [show 2 * y + 1 = y + 1 + y by ring] at this
          split_ifs at this <;> omega
        have h4 : M s (y + 1 + y) = 0 := M_small (by omega)
        omega
      · have := Q (by omega) (by omega); omega
  · -- odd, even
    have E : M s (a + b) = M s (x + y) + M s (x + 1 + y) + 1 := by
      rw [show a + b = 2 * (x + y) + 1 by omega, M_odd hs, if_pos (by omega),
        show x + y + 1 = x + 1 + y by ring]
    have Ea := M_odd hs x
    rw [← hx] at Ea
    have Eb : M s b = 2 * M s y := by rw [hy, M_even]
    have p := IP x y (by omega) (by omega)
    have p' := IP (x + 1) y (by omega) (by omega)
    constructor
    · by_cases h : s ≤ a
      · rw [if_pos h] at Ea; omega
      · have h1 : M s (x + y) = 0 := M_small (by omega)
        have h2 : M s (x + 1 + y) = 0 := M_small (by omega)
        omega
    · intro h1 h2
      have y0 : M s y = 0 := M_small (by omega)
      by_cases d : x = y + 1
      · have := Z (y + 1) (by omega)
        rw [show 2 * (y + 1) = x + 1 + y by omega] at this; omega
      · have q := IQ (x + 1) y (by omega) (by omega) (by omega)
        by_cases d' : x = y + 2
        · have := Z (y + 1) (by omega)
          rw [show 2 * (y + 1) = x + y by omega] at this; omega
        · have := IQ x y (by omega) (by omega) (by omega); omega
  · -- odd, odd
    have E : M s (a + b) = 2 * M s (x + 1 + y) := by
      rw [show a + b = 2 * (x + 1 + y) by omega, M_even]
    have Ea := M_odd hs x
    have Eb := M_odd hs y
    rw [← hx] at Ea; rw [← hy] at Eb
    have p := IP (x + 1) y (by omega) (by omega)
    by_cases d : x = y
    · subst d
      have : M s (x + 1 + x) = M s a := by congr 1; omega
      have : M s b = M s a := by congr 1; omega
      omega
    · have p' := IP x (y + 1) (by omega) (by omega)
      rw [show x + (y + 1) = x + 1 + y by ring] at p'
      refine ⟨by omega, fun h1 h2 => ?_⟩
      have y0 : M s y = 0 := M_small (by omega)
      have y1 : M s (y + 1) = 0 := M_small (by omega)
      have := IQ (x + 1) y (by omega) (by omega) (by omega)
      omega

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

/-- truncated Colless index: sizes `≥ s` only -/
def ci (s : ℕ) : BT → ℕ
  | leaf => 0
  | node l r => ci s l + ci s r + if s ≤ l.n + r.n then dif l.n r.n else 0

theorem le_ci (hs : 3 ≤ s) : ∀ t : BT, M s t.n ≤ ci s t
  | leaf => by simp only [n]; rw [M_small (by omega)]; exact Nat.zero_le _
  | node l r => by
    have h1 := le_ci hs l; have h2 := le_ci hs r
    simp only [n, ci]
    split_ifs with c
    · unfold dif
      rcases le_total r.n l.n with d | d
      · have := (PQ hs _ l.n r.n rfl d).1; omega
      · have := (PQ hs _ r.n l.n rfl d).1
        rw [add_comm r.n l.n] at this; omega
    · rw [M_small (by omega)]; exact Nat.zero_le _

theorem ci_mb (hs : 3 ≤ s) : ∀ t : BT, IsMB t → ci s t = M s t.n
  | leaf, _ => by simp only [n, ci]; rw [M_small (by omega)]
  | node l r, ⟨h1, h2, h3⟩ => by
    have p1 := n_pos l; have p2 := n_pos r
    unfold dif at h3
    simp only [n, ci]; rw [ci_mb hs l h1, ci_mb hs r h2]
    split_ifs with c
    · rw [M.eq_1 s (l.n + r.n), if_neg (by omega)]
      unfold dif
      have : (l.n = (l.n + r.n) / 2 ∧ r.n = (l.n + r.n + 1) / 2) ∨
          (r.n = (l.n + r.n) / 2 ∧ l.n = (l.n + r.n + 1) / 2) := by omega
      rcases this with ⟨e1, e2⟩ | ⟨e1, e2⟩ <;> rw [← e1, ← e2] <;> omega
    · rw [M_small (by omega : l.n < s), M_small (by omega : r.n < s), M_small (by omega)]

/-! ### From thresholds to nondecreasing weights -/

/-- the coefficients of `w` with respect to the thresholds -/
def co (w : ℕ → ℝ) (s : ℕ) : ℝ := if s = 3 then w 3 else w s - w (s - 1)

lemma sum_co (w : ℕ → ℝ) {j : ℕ} (h : 3 ≤ j) : ∑ s ∈ Finset.Ico 3 (j + 1), co w s = w j := by
  induction j, h using Nat.le_induction with
  | base => simp [co]
  | succ j h ih => rw [Finset.sum_Ico_succ_top (by omega), ih, co, if_neg (by omega)]; simp

lemma sum_co' (w : ℕ → ℝ) {j N : ℕ} (h : 3 ≤ j) (hN : j ≤ N) :
    ∑ s ∈ Finset.Ico 3 (N + 1), co w s * (if s ≤ j then 1 else 0) = w j := by
  rw [← sum_co w h]
  symm
  apply Finset.sum_subset_zero_on_sdiff (Finset.Ico_subset_Ico_right (by omega))
  · intro x hx
    simp only [Finset.mem_sdiff, Finset.mem_Ico] at hx
    rw [if_neg (by omega), mul_zero]
  · intro x hx
    simp only [Finset.mem_Ico] at hx
    rw [if_pos (by omega), mul_one]

lemma cost_eq_sum (w : ℕ → ℝ) (N : ℕ) : ∀ t : BT, t.n ≤ N →
    cost (fun d j => d * w j) t = ∑ s ∈ Finset.Ico 3 (N + 1), co w s * (ci s t : ℝ)
  | leaf, _ => by simp [cost, ci]
  | node l r, H => by
    have p1 := n_pos l; have p2 := n_pos r
    simp only [n] at H
    simp only [cost, ci]
    rw [cost_eq_sum w N l (by omega), cost_eq_sum w N r (by omega), ← Finset.sum_add_distrib]
    by_cases c : 3 ≤ l.n + r.n
    · rw [← sum_co' w c H, Finset.mul_sum, ← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl (fun s _ => ?_)
      push_cast; split_ifs <;> ring
    · have e : dif l.n r.n = 0 := by unfold dif; omega
      rw [e]; simp only [Nat.cast_zero, zero_mul, add_zero]
      refine Finset.sum_congr rfl (fun s _ => ?_)
      push_cast; split_ifs <;> simp <;> ring

variable {N : ℕ}

/-- **Theorem 1.** If `w ≥ 0` is nondecreasing on `{3,…,N}`, the maximally balanced tree has the
least `∑ |a_v - b_v| w(n_v)` among the trees with `N` leaves. -/
theorem thm1 {w : ℕ → ℝ} (h0 : 3 ≤ N → 0 ≤ w 3)
    (mono : ∀ j, 3 ≤ j → j + 1 ≤ N → w j ≤ w (j + 1)) {g t : BT} (hg : IsMB g) (gN : g.n = N)
    (tN : t.n = N) : cost (fun d j => d * w j) g ≤ cost (fun d j => d * w j) t := by
  rw [cost_eq_sum w N g gN.le, cost_eq_sum w N t tN.le]
  refine Finset.sum_le_sum (fun s hs => ?_)
  obtain ⟨s1, s2⟩ := Finset.mem_Ico.1 hs
  refine mul_le_mul_of_nonneg_left ?_ ?_
  · have := le_ci s1 t
    rw [tN, ← gN, ← ci_mb s1 g hg] at this
    exact_mod_cast this
  · unfold co; split_ifs with c
    · exact h0 (by omega)
    · have := mono (s - 1) (by omega) (by omega)
      rw [show s - 1 + 1 = s by omega] at this; linarith

/-- hypotheses of Theorem 2 -/
structure Hyp (h : ℕ → ℕ → ℝ) (N : ℕ) : Prop where
  zero : ∀ j, 2 ≤ j → j ≤ N → h 0 j = 0
  nonneg : 3 ≤ N → 0 ≤ h 1 3
  mono : ∀ j, 3 ≤ j → j + 1 ≤ N → h 1 j ≤ h 1 (j + 1)
  lin : ∀ d j, 2 ≤ d → d + 2 ≤ j → j ≤ N → d * h 1 j ≤ h d j

variable {h : ℕ → ℕ → ℝ}

lemma vertex_le (H : Hyp h N) {a b : ℕ} (ha : 1 ≤ a) (hb : 1 ≤ b) (e : a + b ≤ N) :
    dif a b * h 1 (a + b) ≤ h (dif a b) (a + b) := by
  rcases Nat.lt_or_ge (dif a b) 2 with c | c
  · interval_cases k : dif a b
    · rw [H.zero _ (by omega) e]; simp
    · simp
  · exact H.lin _ _ c (by unfold dif; omega) e

lemma cost_ge (H : Hyp h N) : ∀ t : BT, t.n ≤ N → cost (fun d j => d * h 1 j) t ≤ cost h t
  | leaf, _ => le_rfl
  | node l r, e => by
    have p1 := n_pos l; have p2 := n_pos r
    simp only [n] at e
    have := cost_ge H l (by omega); have := cost_ge H r (by omega)
    have := vertex_le H p1 p2 e
    simp only [cost]; linarith

lemma cost_mb (H : Hyp h N) : ∀ t : BT, IsMB t → t.n ≤ N →
    cost h t = cost (fun d j => d * h 1 j) t
  | leaf, _, _ => rfl
  | node l r, ⟨h1, h2, h3⟩, e => by
    have p1 := n_pos l; have p2 := n_pos r
    simp only [n] at e
    simp only [cost]
    rw [cost_mb H l h1 (by omega), cost_mb H r h2 (by omega)]
    interval_cases k : dif l.n r.n
    · rw [H.zero _ (by omega) e]; simp
    · simp

/-- **Theorem 2.** Costs `h(|a_v - b_v|, n_v)`. -/
theorem thm2 (H : Hyp h N) {g t : BT} (hg : IsMB g) (gN : g.n = N) (tN : t.n = N) :
    cost h g ≤ cost h t := by
  rw [cost_mb H g hg gN.le]
  exact (thm1 (w := fun j => h 1 j) H.nonneg H.mono hg gN tN).trans (cost_ge H t tN.le)

lemma mb_of_eq (H : Hyp h N) (S : ∀ d j, 2 ≤ d → d + 2 ≤ j → j ≤ N → d * h 1 j < h d j) :
    ∀ t : BT, t.n ≤ N → cost h t = cost (fun d j => d * h 1 j) t → IsMB t
  | leaf, _, _ => trivial
  | node l r, e, q => by
    have p1 := n_pos l; have p2 := n_pos r
    simp only [n] at e
    have a1 := cost_ge H l (by omega); have a2 := cost_ge H r (by omega)
    have a3 := vertex_le H p1 p2 e
    simp only [cost] at q
    refine ⟨mb_of_eq H S l (by omega) (by linarith), mb_of_eq H S r (by omega) (by linarith), ?_⟩
    by_contra c
    have := S (dif l.n r.n) (l.n + r.n) (by omega) (by unfold dif; omega) e
    linarith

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

/-- **Theorem 2**, uniqueness: if `h(d,n) > d h(1,n)` for `d ≥ 2`, only the maximally balanced tree
has the least cost (up to exchanging children). -/
theorem thm2_unique (H : Hyp h N) (S : ∀ d j, 2 ≤ d → d + 2 ≤ j → j ≤ N → d * h 1 j < h d j)
    {g t : BT} (hg : IsMB g) (gN : g.n = N) (tN : t.n = N) :
    cost h t = cost h g ↔ Iso g t := by
  constructor
  · intro e
    refine mb_iso g t hg (mb_of_eq H S t tN.le (le_antisymm ?_ (cost_ge H t tN.le))) (by omega)
    rw [e, cost_mb H g hg gN.le]
    exact thm1 (w := fun j => h 1 j) H.nonneg H.mono hg gN tN
  · intro i
    exact le_antisymm (thm2 H (i.mb.2 hg) tN gN) (thm2 H hg gN tN)

end BT

-- the hypotheses, with the strict inequality, hold for `h(d,j) = d^2`
example (N : ℕ) : BT.Hyp (fun d _ => (d:ℝ) ^ 2) N ∧
    ∀ d j : ℕ, 2 ≤ d → d + 2 ≤ j → j ≤ N → (d:ℝ) * ((1:ℕ):ℝ) ^ 2 < (d:ℝ) ^ 2 := by
  refine ⟨⟨fun j _ _ => by simp, fun _ => by simp, fun j _ _ => le_rfl, fun d j h _ _ => ?_⟩,
    fun d j h _ _ => ?_⟩
  all_goals
    have : (2:ℝ) ≤ d := by exact_mod_cast h
    simp only [Nat.cast_one]; nlinarith

end MBal

#print axioms MBal.BT.thm1
#print axioms MBal.BT.thm2
#print axioms MBal.BT.thm2_unique
#print axioms MBal.BT.exists_mb
