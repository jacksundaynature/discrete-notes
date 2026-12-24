import Mathlib.Tactic
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Data.Nat.Lattice

/-!
# Universal binary trees: the recursive lower bound

`u(n)` is the least number of leaves of a rooted binary tree that contains every rooted binary
tree with `n` leaves as an induced binary subtree.

* `lemma2`: if `T` is `n`-universal and `1 ≤ h ≤ n - 1`, the vertices of height `h` of `T`
  (represented by `reps h T`) induce a `⌊n/(h+1)⌋`-universal tree.
* `u_rec`: `u(n) ≥ 1 + ∑_{s=2}^{n} u(⌊n/s⌋)` (Theorem 1).
* `F_le_u`: `u(n) ≥ F(n)`, where `F` is defined by the recursion (1).
* `F_eq_sum_H`, `sum_H_le_u`: `F(n) = ∑_{m=1}^{n} H(m)` with `H(m)` the number of ordered
  factorizations of `m`, so `u(n) ≥ ∑_{m ≤ n} H(m)`.
* `induced_iff`, `univ_iff`, `u_eq_induced`: the definition used in the proofs (`Emb`: an
  injective map of the leaves that keeps the rooted triples) agrees with the definition of the
  note (`Induced`: isomorphic to the tree induced on a set of leaves, `prune`).

Trees are rooted binary trees `BT` with leaves in `ℕ`.
-/

/-!
## Basic definitions (shared with the earlier files): binary trees with leaves in `ℕ`, rooted
triples and quartets

A binary tree is given as a rooted binary tree `BT` whose leaves are natural numbers. It is
read as an unrooted binary tree by suppressing the root. Every unrooted binary tree with at
least two leaves arises in this way (put the root on any edge).

* `trip T y z w` : the rooted triple `yz|w` (the last common ancestor of `y, z` is strictly
  below that of `y, z, w`).
* `Qt T a b c d` : the quartet `ab|cd` of the unrooted tree:
  `(ab|c ∧ ab|d) ∨ (cd|a ∧ cd|b)` in rooted triples.
-/

open Finset

namespace OneCat

/-- Rooted binary trees with leaves labelled by natural numbers. -/
inductive BT where
  | leaf : ℕ → BT
  | node : BT → BT → BT

namespace BT

/-- The set of leaves. -/
def leaves : BT → Finset ℕ
  | leaf a => {a}
  | node l r => l.leaves ∪ r.leaves

/-- The leaves are distinct. -/
def WF : BT → Prop
  | leaf _ => True
  | node l r => l.WF ∧ r.WF ∧ Disjoint l.leaves r.leaves

/-- The rooted triple `yz|w`. -/
def trip : BT → ℕ → ℕ → ℕ → Prop
  | leaf _, _, _, _ => False
  | node l r, y, z, w => l.trip y z w ∨ r.trip y z w ∨
      (y ∈ l.leaves ∧ z ∈ l.leaves ∧ w ∈ r.leaves) ∨ (y ∈ r.leaves ∧ z ∈ r.leaves ∧ w ∈ l.leaves)

/-- The quartet `ab|cd` of the unrooted tree. -/
def Qt (T : BT) (a b c d : ℕ) : Prop :=
  (T.trip a b c ∧ T.trip a b d) ∨ (T.trip c d a ∧ T.trip c d b)

@[simp] lemma leaves_leaf (a : ℕ) : (leaf a).leaves = {a} := rfl
@[simp] lemma leaves_node (l r : BT) : (node l r).leaves = l.leaves ∪ r.leaves := rfl
@[simp] lemma trip_leaf (a y z w : ℕ) : ¬ (leaf a).trip y z w := fun h => h
lemma trip_node (l r : BT) (y z w : ℕ) : (node l r).trip y z w ↔ (l.trip y z w ∨ r.trip y z w ∨
      (y ∈ l.leaves ∧ z ∈ l.leaves ∧ w ∈ r.leaves) ∨
      (y ∈ r.leaves ∧ z ∈ r.leaves ∧ w ∈ l.leaves)) := Iff.rfl
@[simp] lemma WF_node (l r : BT) : (node l r).WF ↔ l.WF ∧ r.WF ∧ Disjoint l.leaves r.leaves :=
  Iff.rfl
@[simp] lemma WF_leaf (a : ℕ) : (leaf a).WF := trivial

lemma leaves_nonempty : ∀ T : BT, T.leaves.Nonempty
  | leaf a => by simp
  | node l _ => (leaves_nonempty l).mono (by simp)

lemma trip_mem : ∀ {T : BT} {y z w : ℕ}, T.trip y z w →
    y ∈ T.leaves ∧ z ∈ T.leaves ∧ w ∈ T.leaves
  | leaf _, _, _, _, h => h.elim
  | node l r, y, z, w, h => by
    simp only [leaves_node, mem_union]
    rcases h with h | h | ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩
    · obtain ⟨a, b, c⟩ := trip_mem h; exact ⟨Or.inl a, Or.inl b, Or.inl c⟩
    · obtain ⟨a, b, c⟩ := trip_mem h; exact ⟨Or.inr a, Or.inr b, Or.inr c⟩
    · exact ⟨Or.inl h1, Or.inl h2, Or.inr h3⟩
    · exact ⟨Or.inr h1, Or.inr h2, Or.inl h3⟩

lemma trip_nmem1 {T : BT} {y z w : ℕ} (h : y ∉ T.leaves) : T.trip y z w ↔ False :=
  ⟨fun t => h (trip_mem t).1, False.elim⟩
lemma trip_nmem2 {T : BT} {y z w : ℕ} (h : z ∉ T.leaves) : T.trip y z w ↔ False :=
  ⟨fun t => h (trip_mem t).2.1, False.elim⟩
lemma trip_nmem3 {T : BT} {y z w : ℕ} (h : w ∉ T.leaves) : T.trip y z w ↔ False :=
  ⟨fun t => h (trip_mem t).2.2, False.elim⟩

lemma trip_symm : ∀ {T : BT} {y z w : ℕ}, T.trip y z w → T.trip z y w
  | leaf _, _, _, _, h => h.elim
  | node l r, y, z, w, h => by
    rcases h with h | h | ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩
    · exact Or.inl (trip_symm h)
    · exact Or.inr (Or.inl (trip_symm h))
    · exact Or.inr (Or.inr (Or.inl ⟨h2, h1, h3⟩))
    · exact Or.inr (Or.inr (Or.inr ⟨h2, h1, h3⟩))

lemma trip_comm {T : BT} {y z w : ℕ} : T.trip y z w ↔ T.trip z y w :=
  ⟨trip_symm, trip_symm⟩

/-! ### Triples in a node, by the sides of the leaves -/

section node

variable {l r : BT} {y z w : ℕ}

lemma trip_LLL (hy : y ∈ l.leaves) (hz : z ∈ l.leaves) (hw : w ∈ l.leaves)
    (hd : Disjoint l.leaves r.leaves) : (node l r).trip y z w ↔ l.trip y z w := by
  have ny := disjoint_left.mp hd hy
  constructor
  · rintro (h | h | ⟨-, -, h⟩ | ⟨h, -, -⟩)
    · exact h
    · exact absurd (trip_mem h).1 ny
    · exact absurd h (disjoint_left.mp hd hw)
    · exact absurd h ny
  · exact Or.inl

lemma trip_RRR (hy : y ∈ r.leaves) (hz : z ∈ r.leaves) (hw : w ∈ r.leaves)
    (hd : Disjoint l.leaves r.leaves) : (node l r).trip y z w ↔ r.trip y z w := by
  have ny := disjoint_right.mp hd hy
  constructor
  · rintro (h | h | ⟨h, -, -⟩ | ⟨-, -, h⟩)
    · exact absurd (trip_mem h).1 ny
    · exact h
    · exact absurd h ny
    · exact absurd h (disjoint_right.mp hd hw)
  · exact fun h => Or.inr (Or.inl h)

lemma trip_LLR (hy : y ∈ l.leaves) (hz : z ∈ l.leaves) (hw : w ∈ r.leaves) :
    (node l r).trip y z w := Or.inr (Or.inr (Or.inl ⟨hy, hz, hw⟩))

lemma trip_RRL (hy : y ∈ r.leaves) (hz : z ∈ r.leaves) (hw : w ∈ l.leaves) :
    (node l r).trip y z w := Or.inr (Or.inr (Or.inr ⟨hy, hz, hw⟩))

lemma not_trip_LR (hy : y ∈ l.leaves) (hz : z ∈ r.leaves) (hd : Disjoint l.leaves r.leaves) :
    ¬ (node l r).trip y z w := by
  rintro (h | h | ⟨-, h, -⟩ | ⟨h, -, -⟩)
  · exact disjoint_left.mp hd (trip_mem h).2.1 hz
  · exact disjoint_left.mp hd hy (trip_mem h).1
  · exact disjoint_left.mp hd h hz
  · exact disjoint_left.mp hd hy h

lemma not_trip_RL (hy : y ∈ r.leaves) (hz : z ∈ l.leaves) (hd : Disjoint l.leaves r.leaves) :
    ¬ (node l r).trip y z w := fun h => not_trip_LR hz hy hd (trip_symm h)

end node

/-! ### Exclusivity -/

lemma trip_ne3 : ∀ {T : BT}, T.WF → ∀ {y z w : ℕ}, T.trip y z w → y ≠ w
  | leaf _, _, _, _, _, h => h.elim
  | node l r, ⟨hl, hr, hd⟩, y, z, w, h => by
    rcases h with h | h | ⟨h1, -, h3⟩ | ⟨h1, -, h3⟩
    · exact trip_ne3 hl h
    · exact trip_ne3 hr h
    · rintro rfl; exact disjoint_left.mp hd h1 h3
    · rintro rfl; exact disjoint_left.mp hd h3 h1

lemma trip_excl : ∀ {T : BT}, T.WF → ∀ {x y z : ℕ}, x ≠ y → x ≠ z → y ≠ z →
    T.trip x y z → T.trip x z y → False
  | leaf _, _, _, _, _, _, _, _, h, _ => h.elim
  | node l r, ⟨hl, hr, hd⟩, x, y, z, hxy, hxz, hyz, h1, h2 => by
    have m1 := trip_mem h1
    simp only [leaves_node, mem_union] at m1
    rcases m1 with ⟨hx | hx, hy | hy, hz | hz⟩
    · exact trip_excl hl hxy hxz hyz ((trip_LLL hx hy hz hd).mp h1) ((trip_LLL hx hz hy hd).mp h2)
    · exact not_trip_LR hx hz hd h2
    · exact not_trip_LR hx hy hd h1
    · exact not_trip_LR hx hy hd h1
    · exact not_trip_RL hx hy hd h1
    · exact not_trip_RL hx hy hd h1
    · exact not_trip_RL hx hz hd h2
    · exact trip_excl hr hxy hxz hyz ((trip_RRR hx hy hz hd).mp h1) ((trip_RRR hx hz hy hd).mp h2)

/-! ### Quartets -/

lemma Qt_mem {T : BT} {a b c d : ℕ} (h : T.Qt a b c d) :
    a ∈ T.leaves ∧ b ∈ T.leaves ∧ c ∈ T.leaves ∧ d ∈ T.leaves := by
  rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · exact ⟨(trip_mem h1).1, (trip_mem h1).2.1, (trip_mem h1).2.2, (trip_mem h2).2.2⟩
  · exact ⟨(trip_mem h1).2.2, (trip_mem h2).2.2, (trip_mem h1).1, (trip_mem h1).2.1⟩

lemma Qt_swap12 {T : BT} {a b c d : ℕ} : T.Qt a b c d → T.Qt b a c d := by
  rintro (⟨h1, h2⟩ | ⟨h1, h2⟩)
  · exact Or.inl ⟨trip_symm h1, trip_symm h2⟩
  · exact Or.inr ⟨h2, h1⟩

lemma Qt_swap34 {T : BT} {a b c d : ℕ} : T.Qt a b c d → T.Qt a b d c := by
  rintro (⟨h1, h2⟩ | ⟨h1, h2⟩)
  · exact Or.inl ⟨h2, h1⟩
  · exact Or.inr ⟨trip_symm h1, trip_symm h2⟩

lemma Qt_swap {T : BT} {a b c d : ℕ} : T.Qt a b c d → T.Qt c d a b := by
  rintro (h | h)
  · exact Or.inr h
  · exact Or.inl h

lemma Qt_comm12 {T : BT} {a b c d : ℕ} : T.Qt a b c d ↔ T.Qt b a c d := ⟨Qt_swap12, Qt_swap12⟩
lemma Qt_comm34 {T : BT} {a b c d : ℕ} : T.Qt a b c d ↔ T.Qt a b d c := ⟨Qt_swap34, Qt_swap34⟩
lemma Qt_comm {T : BT} {a b c d : ℕ} : T.Qt a b c d ↔ T.Qt c d a b := ⟨Qt_swap, Qt_swap⟩

/-- At most one of the three quartets on four distinct leaves holds. -/
lemma Qt_excl {T : BT} (hT : T.WF) {a b c d : ℕ} (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d)
    (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d) : T.Qt a b c d → T.Qt a c b d → False := by
  rintro (⟨h1, h2⟩ | ⟨h1, h2⟩) (⟨h3, h4⟩ | ⟨h3, h4⟩)
  · exact trip_excl hT hab hac hbc h1 h3
  · exact trip_excl hT (Ne.symm hab) hbd had (trip_symm h2) h3
  · exact trip_excl hT hcd (Ne.symm hac) (Ne.symm had) h1 (trip_symm h4)
  · exact trip_excl hT (Ne.symm hcd) (Ne.symm hbd) (Ne.symm hbc) (trip_symm h2) (trip_symm h4)

/-! ### Moving the root -/

lemma leaves_swap (l r : BT) : (node l r).leaves = (node r l).leaves := by
  simp [union_comm]

lemma trip_swap (l r : BT) (y z w : ℕ) : (node l r).trip y z w ↔ (node r l).trip y z w := by
  simp only [trip_node]; tauto

lemma Qt_swap_root (l r : BT) (a b c d : ℕ) : (node l r).Qt a b c d ↔ (node r l).Qt a b c d := by
  simp only [Qt, trip_swap l r]

lemma trip_swap_inner (l r A : BT) (y z w : ℕ) :
    (node (node l r) A).trip y z w ↔ (node (node r l) A).trip y z w := by
  rw [trip_node, trip_node (node r l), trip_swap l r, leaves_swap l r]

lemma Qt_swap_inner (l r A : BT) (a b c d : ℕ) :
    (node (node l r) A).Qt a b c d ↔ (node (node r l) A).Qt a b c d := by
  simp only [Qt, trip_swap_inner l r A]

lemma part3 {X Y Z : BT} (h1 : Disjoint X.leaves Y.leaves)
    (h2 : Disjoint (X.leaves ∪ Y.leaves) Z.leaves) {p : ℕ}
    (hp : p ∈ X.leaves ∪ Y.leaves ∪ Z.leaves) :
    (p ∈ X.leaves ∧ p ∉ Y.leaves ∧ p ∉ Z.leaves) ∨ (p ∉ X.leaves ∧ p ∈ Y.leaves ∧ p ∉ Z.leaves) ∨
    (p ∉ X.leaves ∧ p ∉ Y.leaves ∧ p ∈ Z.leaves) := by
  simp only [mem_union] at hp
  rcases hp with (hp | hp) | hp
  · exact Or.inl ⟨hp, disjoint_left.mp h1 hp, disjoint_left.mp h2 (mem_union_left _ hp)⟩
  · exact Or.inr (Or.inl ⟨disjoint_right.mp h1 hp, hp,
      disjoint_left.mp h2 (mem_union_right _ hp)⟩)
  · exact Or.inr (Or.inr ⟨fun h => disjoint_right.mp h2 hp (mem_union_left _ h),
      fun h => disjoint_right.mp h2 hp (mem_union_right _ h), hp⟩)

/-- Moving the root along an edge does not change the quartets. -/
lemma Qt_rot {X Y Z : BT} (h : (node (node X Y) Z).WF) {a b c d : ℕ}
    (ha : a ∈ (node (node X Y) Z).leaves) (hb : b ∈ (node (node X Y) Z).leaves)
    (hc : c ∈ (node (node X Y) Z).leaves) (hd : d ∈ (node (node X Y) Z).leaves) :
    (node (node X Y) Z).Qt a b c d ↔ (node X (node Y Z)).Qt a b c d := by
  obtain ⟨⟨-, -, h1⟩, -, h2⟩ := h
  simp only [leaves_node] at h2 ha hb hc hd
  rcases part3 h1 h2 ha with ⟨a1, a2, a3⟩ | ⟨a1, a2, a3⟩ | ⟨a1, a2, a3⟩ <;>
  rcases part3 h1 h2 hb with ⟨b1, b2, b3⟩ | ⟨b1, b2, b3⟩ | ⟨b1, b2, b3⟩ <;>
  rcases part3 h1 h2 hc with ⟨c1, c2, c3⟩ | ⟨c1, c2, c3⟩ | ⟨c1, c2, c3⟩ <;>
  rcases part3 h1 h2 hd with ⟨d1, d2, d3⟩ | ⟨d1, d2, d3⟩ | ⟨d1, d2, d3⟩ <;>
  simp only [Qt, trip_node, leaves_node, mem_union, a1, a2, a3, b1, b2, b3, c1, c2, c3, d1, d2, d3,
    trip_nmem1, trip_nmem2, trip_nmem3, not_false_eq_true, true_and, and_true, false_and,
    and_false, or_false, false_or, true_or, or_true, and_self] <;>
  tauto

/-! ### Branches of a leaf -/

/-- `Dec T c B1 B2`: the two branches of the leaf `c` of `T` are the rooted trees `B1`, `B2`,
and the quartets of `T` are those of the tree in which `c` is attached at the root of
`node B1 B2`. -/
structure Dec (T : BT) (c : ℕ) (B1 B2 : BT) : Prop where
  wf1 : B1.WF
  wf2 : B2.WF
  disj : Disjoint B1.leaves B2.leaves
  cmem : c ∈ T.leaves
  lv : B1.leaves ∪ B2.leaves = T.leaves.erase c
  qt : ∀ a ∈ T.leaves, ∀ b ∈ T.leaves, ∀ d ∈ T.leaves, ∀ e ∈ T.leaves,
    (T.Qt a b d e ↔ (node (node B1 B2) (leaf c)).Qt a b d e)

lemma reroot_aux : ∀ (T A : BT) (c : ℕ), (node T A).WF → c ∈ T.leaves →
    ∃ R : BT, R.WF ∧ R.leaves = (T.leaves ∪ A.leaves).erase c ∧
      ∀ a ∈ (node T A).leaves, ∀ b ∈ (node T A).leaves, ∀ d ∈ (node T A).leaves,
        ∀ e ∈ (node T A).leaves, ((node T A).Qt a b d e ↔ (node R (leaf c)).Qt a b d e)
  | leaf x, A, c, h, hc => by
    have hcx : c = x := by simpa using hc
    subst hcx
    obtain ⟨-, hA, hd⟩ := h
    refine ⟨A, hA, ?_, fun a _ b _ d _ e _ => Qt_swap_root _ _ _ _ _ _⟩
    have : c ∉ A.leaves := disjoint_left.mp hd (by simp)
    ext y; simp only [leaves_leaf, mem_erase, mem_union, mem_singleton]
    constructor
    · intro hy; exact ⟨fun h => this (h ▸ hy), Or.inr hy⟩
    · rintro ⟨h1, h2 | h2⟩
      · exact absurd h2 h1
      · exact h2
  | node l r, A, c, h, hc => by
    obtain ⟨⟨hl, hr, hlr⟩, hA, hd⟩ := h
    simp only [leaves_node, mem_union] at hc
    simp only [leaves_node] at hd
    rw [disjoint_union_left] at hd
    by_cases hcl : c ∈ l.leaves
    · have hw : (node l (node r A)).WF :=
        ⟨hl, ⟨hr, hA, hd.2⟩, by rw [leaves_node, disjoint_union_right]; exact ⟨hlr, hd.1⟩⟩
      obtain ⟨R, hR, hRl, hRq⟩ := reroot_aux l (node r A) c hw hcl
      refine ⟨R, hR, by rw [hRl]; simp [union_assoc], ?_⟩
      intro a ha b hb d hd' e he
      have hwf : (node (node l r) A).WF := ⟨⟨hl, hr, hlr⟩, hA, by
        rw [leaves_node, disjoint_union_left]; exact hd⟩
      rw [Qt_rot hwf ha hb hd' he]
      have e1 : (node (node l r) A).leaves = (node l (node r A)).leaves := by simp [union_assoc]
      rw [e1] at ha hb hd' he
      exact hRq a ha b hb d hd' e he
    · have hcr : c ∈ r.leaves := by tauto
      have hw : (node r (node l A)).WF :=
        ⟨hr, ⟨hl, hA, hd.1⟩, by rw [leaves_node, disjoint_union_right]; exact ⟨hlr.symm, hd.2⟩⟩
      obtain ⟨R, hR, hRl, hRq⟩ := reroot_aux r (node l A) c hw hcr
      refine ⟨R, hR, by rw [hRl]; congr 1; ext y; simp; tauto, ?_⟩
      intro a ha b hb d hd' e he
      have hwf : (node (node r l) A).WF := ⟨⟨hr, hl, hlr.symm⟩, hA, by
        rw [leaves_node, disjoint_union_left]; exact ⟨hd.2, hd.1⟩⟩
      have e0 : (node (node l r) A).leaves = (node (node r l) A).leaves := by
        simp [union_comm l.leaves]
      rw [Qt_swap_inner]
      rw [e0] at ha hb hd' he
      rw [Qt_rot hwf ha hb hd' he]
      have e1 : (node (node r l) A).leaves = (node r (node l A)).leaves := by simp [union_assoc]
      rw [e1] at ha hb hd' he
      exact hRq a ha b hb d hd' e he

lemma dec_exists {T : BT} (hT : T.WF) {c : ℕ} (hc : c ∈ T.leaves) (h3 : 3 ≤ T.leaves.card) :
    ∃ B1 B2, Dec T c B1 B2 := by
  cases T with
  | leaf x => simp at h3
  | node l r =>
    obtain ⟨hl, hr, hlr⟩ := hT
    have key : ∀ (T A : BT), (node T A).WF → c ∈ T.leaves →
        (∀ a b d e, (node l r).Qt a b d e ↔ (node T A).Qt a b d e) →
        (node T A).leaves = (node l r).leaves → ∃ B1 B2, Dec (node l r) c B1 B2 := by
      intro T A hw hcT hq hlv
      obtain ⟨R, hR, hRl, hRq⟩ := reroot_aux T A c hw hcT
      cases R with
      | leaf x =>
        exfalso
        have : ((T.leaves ∪ A.leaves).erase c).card = 1 := by rw [← hRl]; simp
        rw [card_erase_of_mem (by simp [hcT]), ← leaves_node, hlv] at this
        omega
      | node B1 B2 =>
        obtain ⟨h1, h2, h12⟩ := hR
        refine ⟨B1, B2, ⟨h1, h2, h12, ?_, ?_, ?_⟩⟩
        · rw [← hlv]; simp [hcT]
        · rw [← leaves_node, hRl, ← leaves_node, hlv]
        · intro a ha b hb d hd e he
          rw [← hlv] at ha hb hd he
          rw [hq]; exact hRq a ha b hb d hd e he
    by_cases hcl : c ∈ l.leaves
    · exact key l r ⟨hl, hr, hlr⟩ hcl (fun _ _ _ _ => Iff.rfl) rfl
    · have hcr : c ∈ r.leaves := by simp only [leaves_node, mem_union] at hc; tauto
      exact key r l ⟨hr, hl, hlr.symm⟩ hcr (fun a b d e => Qt_swap_root l r a b d e)
        (leaves_swap r l)

/-! ### Rooted subtrees -/

/-- `Sub X T`: `X` is a rooted subtree of `T`. -/
inductive Sub : BT → BT → Prop
  | refl (X : BT) : Sub X X
  | left {X l : BT} (r : BT) : Sub X l → Sub X (node l r)
  | right {X r : BT} (l : BT) : Sub X r → Sub X (node l r)

lemma Sub.leaves_subset {X T : BT} (h : Sub X T) : X.leaves ⊆ T.leaves := by
  induction h with
  | refl => exact Subset.rfl
  | left r _ ih => exact ih.trans (by simp)
  | right l _ ih => exact ih.trans (by simp)

lemma Sub.wf {X T : BT} (h : Sub X T) (hT : T.WF) : X.WF := by
  induction h with
  | refl => exact hT
  | left r _ ih => exact ih hT.1
  | right l _ ih => exact ih hT.2.1

lemma Sub.trans {X Y T : BT} (h1 : Sub X Y) (h2 : Sub Y T) : Sub X T := by
  induction h2 with
  | refl => exact h1
  | left r _ ih => exact Sub.left r ih
  | right l _ ih => exact Sub.right l ih

lemma Sub.trip_iff {X T : BT} (h : Sub X T) (hT : T.WF) {x y z : ℕ} (hx : x ∈ X.leaves)
    (hy : y ∈ X.leaves) (hz : z ∈ X.leaves) : T.trip x y z ↔ X.trip x y z := by
  induction h with
  | refl => exact Iff.rfl
  | left r hs ih =>
    have s := hs.leaves_subset
    rw [trip_LLL (s hx) (s hy) (s hz) hT.2.2]; exact ih hT.1
  | right l hs ih =>
    have s := hs.leaves_subset
    rw [trip_RRR (s hx) (s hy) (s hz) hT.2.2]; exact ih hT.2.1

/-- Two leaves of a subtree and a leaf outside form a triple. -/
lemma Sub.trip_out {X T : BT} (h : Sub X T) (hT : T.WF) {x y o : ℕ} (hx : x ∈ X.leaves)
    (hy : y ∈ X.leaves) (ho : o ∈ T.leaves) (hoX : o ∉ X.leaves) : T.trip x y o := by
  induction h with
  | refl => exact absurd ho hoX
  | left r hs ih =>
    have s := hs.leaves_subset
    simp only [leaves_node, mem_union] at ho
    rcases ho with ho | ho
    · exact Or.inl (ih hT.1 ho)
    · exact trip_LLR (s hx) (s hy) ho
  | right l hs ih =>
    have s := hs.leaves_subset
    simp only [leaves_node, mem_union] at ho
    rcases ho with ho | ho
    · exact trip_RRL (s hx) (s hy) ho
    · exact Or.inr (Or.inl (ih hT.2.1 ho))

/-- A leaf of a subtree, a leaf outside and another leaf of the subtree: no triple. -/
lemma Sub.not_trip_out {X T : BT} (h : Sub X T) (hT : T.WF) {x o z : ℕ} (hx : x ∈ X.leaves)
    (hoX : o ∉ X.leaves) (hz : z ∈ X.leaves) : ¬ T.trip x o z := by
  induction h with
  | refl => exact fun t => hoX (trip_mem t).2.1
  | @left l r hs ih =>
    have s := hs.leaves_subset
    intro t
    by_cases ho : o ∈ l.leaves
    · exact ih hT.1 ((trip_LLL (s hx) ho (s hz) hT.2.2).mp t)
    · rcases t with t | t | ⟨-, t, -⟩ | ⟨t, -, -⟩
      · exact ho (trip_mem t).2.1
      · exact disjoint_left.mp hT.2.2 (s hx) (trip_mem t).1
      · exact ho t
      · exact disjoint_left.mp hT.2.2 (s hx) t
  | @right r l hs ih =>
    have s := hs.leaves_subset
    intro t
    by_cases ho : o ∈ r.leaves
    · exact ih hT.2.1 ((trip_RRR (s hx) ho (s hz) hT.2.2).mp t)
    · rcases t with t | t | ⟨t, -, -⟩ | ⟨-, t, -⟩
      · exact disjoint_right.mp hT.2.2 (s hx) (trip_mem t).1
      · exact ho (trip_mem t).2.1
      · exact disjoint_right.mp hT.2.2 (s hx) t
      · exact ho t

/-! ### Restriction to a set of leaves -/

/-- The tree induced on the leaves in `s` (none if there are no such leaves). -/
def prune (s : Finset ℕ) : BT → Option BT
  | leaf a => if a ∈ s then some (leaf a) else none
  | node l r =>
    match prune s l, prune s r with
    | some l', some r' => some (node l' r')
    | some l', none => some l'
    | none, o => o

lemma prune_none (s : Finset ℕ) : ∀ T : BT, T.prune s = none → ∀ x ∈ T.leaves, x ∉ s
  | leaf a, h, x, hx => by
    simp only [leaves_leaf, mem_singleton] at hx; subst hx
    intro hs; simp [prune, hs] at h
  | node l r, h, x, hx => by
    simp only [leaves_node, mem_union] at hx
    cases h1 : prune s l <;> cases h2 : prune s r <;> simp [prune, h1, h2] at h
    rcases hx with hx | hx
    · exact prune_none s l h1 x hx
    · exact prune_none s r h2 x hx

lemma prune_some (s : Finset ℕ) : ∀ (T T' : BT), T.WF → T.prune s = some T' →
    T'.WF ∧ T'.leaves = T.leaves.filter (· ∈ s) ∧
      ∀ x ∈ T'.leaves, ∀ y ∈ T'.leaves, ∀ z ∈ T'.leaves, (T'.trip x y z ↔ T.trip x y z)
  | leaf a, T', _, h => by
    by_cases hs : a ∈ s
    · simp only [prune, hs, if_true, Option.some.injEq] at h
      subst h
      refine ⟨trivial, ?_, fun _ _ _ _ _ _ => Iff.rfl⟩
      ext x; simp only [leaves_leaf, mem_singleton, mem_filter]
      constructor
      · rintro rfl; exact ⟨rfl, hs⟩
      · exact fun h => h.1
    · simp [prune, hs] at h
  | node l r, T', ⟨hl, hr, hlr⟩, h => by
    cases h1 : prune s l with
    | none =>
      have n1 := prune_none s l h1
      cases h2 : prune s r with
      | none => simp [prune, h1, h2] at h
      | some r' =>
        simp only [prune, h1, h2, Option.some.injEq] at h
        subst h
        obtain ⟨w, lv, tr⟩ := prune_some s r r' hr h2
        refine ⟨w, ?_, ?_⟩
        · rw [lv]; ext x; simp only [mem_filter, leaves_node, mem_union]
          constructor
          · rintro ⟨hx, hs⟩; exact ⟨Or.inr hx, hs⟩
          · rintro ⟨hx | hx, hs⟩
            · exact absurd hs (n1 x hx)
            · exact ⟨hx, hs⟩
        · intro x hx y hy z hz
          have m : ∀ u ∈ r'.leaves, u ∈ r.leaves := fun u hu => by
            rw [lv] at hu; exact (mem_filter.mp hu).1
          rw [tr x hx y hy z hz, trip_RRR (m x hx) (m y hy) (m z hz) hlr]
    | some l' =>
      obtain ⟨w1, lv1, tr1⟩ := prune_some s l l' hl h1
      have m1 : ∀ u ∈ l'.leaves, u ∈ l.leaves := fun u hu => by
        rw [lv1] at hu; exact (mem_filter.mp hu).1
      cases h2 : prune s r with
      | none =>
        have n2 := prune_none s r h2
        simp only [prune, h1, h2, Option.some.injEq] at h
        subst h
        refine ⟨w1, ?_, ?_⟩
        · rw [lv1]; ext x; simp only [mem_filter, leaves_node, mem_union]
          constructor
          · rintro ⟨hx, hs⟩; exact ⟨Or.inl hx, hs⟩
          · rintro ⟨hx | hx, hs⟩
            · exact ⟨hx, hs⟩
            · exact absurd hs (n2 x hx)
        · intro x hx y hy z hz
          rw [tr1 x hx y hy z hz, trip_LLL (m1 x hx) (m1 y hy) (m1 z hz) hlr]
      | some r' =>
        obtain ⟨w2, lv2, tr2⟩ := prune_some s r r' hr h2
        have m2 : ∀ u ∈ r'.leaves, u ∈ r.leaves := fun u hu => by
          rw [lv2] at hu; exact (mem_filter.mp hu).1
        simp only [prune, h1, h2, Option.some.injEq] at h
        subst h
        have hd' : Disjoint l'.leaves r'.leaves :=
          disjoint_left.mpr fun u hu hu' => disjoint_left.mp hlr (m1 u hu) (m2 u hu')
        refine ⟨⟨w1, w2, hd'⟩, by rw [leaves_node, lv1, lv2, leaves_node, filter_union], ?_⟩
        intro x hx y hy z hz
        simp only [leaves_node, mem_union] at hx hy hz
        have mem1 : ∀ u, u ∈ l'.leaves ↔ (u ∈ l.leaves ∧ u ∈ s) := fun u => by
          rw [lv1, mem_filter]
        have mem2 : ∀ u, u ∈ r'.leaves ↔ (u ∈ r.leaves ∧ u ∈ s) := fun u => by
          rw [lv2, mem_filter]
        have sx : x ∈ s := by
          rcases hx with hx | hx
          exacts [((mem1 x).mp hx).2, ((mem2 x).mp hx).2]
        have sy : y ∈ s := by
          rcases hy with hy | hy
          exacts [((mem1 y).mp hy).2, ((mem2 y).mp hy).2]
        have sz : z ∈ s := by
          rcases hz with hz | hz
          exacts [((mem1 z).mp hz).2, ((mem2 z).mp hz).2]
        rw [trip_node, trip_node, mem1, mem1, mem1, mem2, mem2, mem2]
        simp only [sx, sy, sz, and_true]
        constructor
        · rintro (t | t | t | t)
          · exact Or.inl ((tr1 _ (trip_mem t).1 _ (trip_mem t).2.1 _ (trip_mem t).2.2).mp t)
          · exact Or.inr (Or.inl ((tr2 _ (trip_mem t).1 _ (trip_mem t).2.1 _
              (trip_mem t).2.2).mp t))
          · exact Or.inr (Or.inr (Or.inl t))
          · exact Or.inr (Or.inr (Or.inr t))
        · rintro (t | t | t | t)
          · have m := trip_mem t
            have : x ∈ l'.leaves ∧ y ∈ l'.leaves ∧ z ∈ l'.leaves :=
              ⟨(mem1 x).mpr ⟨m.1, sx⟩, (mem1 y).mpr ⟨m.2.1, sy⟩, (mem1 z).mpr ⟨m.2.2, sz⟩⟩
            exact Or.inl ((tr1 _ this.1 _ this.2.1 _ this.2.2).mpr t)
          · have m := trip_mem t
            have : x ∈ r'.leaves ∧ y ∈ r'.leaves ∧ z ∈ r'.leaves :=
              ⟨(mem2 x).mpr ⟨m.1, sx⟩, (mem2 y).mpr ⟨m.2.1, sy⟩, (mem2 z).mpr ⟨m.2.2, sz⟩⟩
            exact Or.inr (Or.inl ((tr2 _ this.1 _ this.2.1 _ this.2.2).mpr t))
          · exact Or.inr (Or.inr (Or.inl t))
          · exact Or.inr (Or.inr (Or.inr t))

/-- The induced tree on a nonempty set of leaves. -/
lemma restrict_exists {T : BT} (hT : T.WF) {s : Finset ℕ} (hs : s ⊆ T.leaves)
    (hne : s.Nonempty) : ∃ T' : BT, T'.WF ∧ T'.leaves = s ∧
      ∀ x ∈ s, ∀ y ∈ s, ∀ z ∈ s, (T'.trip x y z ↔ T.trip x y z) := by
  cases h : T.prune s with
  | none =>
    obtain ⟨x, hx⟩ := hne
    exact absurd hx (prune_none s T h x (hs hx))
  | some T' =>
    obtain ⟨w, lv, tr⟩ := prune_some s T T' hT h
    have e : T'.leaves = s := by
      rw [lv]; ext x; simp only [mem_filter]
      exact ⟨fun h => h.2, fun h => ⟨hs h, h⟩⟩
    exact ⟨T', w, e, fun x hx y hy z hz => tr x (e ▸ hx) y (e ▸ hy) z (e ▸ hz)⟩

end BT

open BT

/-! ### Agreement with the caterpillar -/

/-- The quartet `ab|cd` of the caterpillar given by the order of `ℕ`. -/
def Qc (a b c d : ℕ) : Prop :=
  (a < c ∧ a < d ∧ b < c ∧ b < d) ∨ (c < a ∧ c < b ∧ d < a ∧ d < b)

/-- The tree `T` and the caterpillar of the order of `ℕ` agree on `S`: every quartet of four
distinct leaves of `S` is the same in both trees. -/
def AgreeCT (T : BT) (S : Finset ℕ) : Prop :=
  ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, ∀ d ∈ S, a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d →
    (Qc a b c d ↔ T.Qt a b c d)

/-- Agreement in sorted form: `ab|cd` holds in `T` for all `a < b < c < d` in `S`. -/
def AgS (T : BT) (S : Finset ℕ) : Prop :=
  ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, ∀ d ∈ S, a < b → b < c → c < d → T.Qt a b c d

lemma AgS.mono {T : BT} {S S' : Finset ℕ} (h : AgS T S) (hs : S' ⊆ S) : AgS T S' :=
  fun a ha b hb c hc d hd => h a (hs ha) b (hs hb) c (hs hc) d (hs hd)

lemma agS_of_agree {T : BT} {S : Finset ℕ} (h : AgreeCT T S) : AgS T S := by
  intro a ha b hb c hc d hd h1 h2 h3
  exact (h a ha b hb c hc d hd (by omega) (by omega) (by omega) (by omega) (by omega)
    (by omega)).mp (Or.inl ⟨by omega, by omega, by omega, by omega⟩)

lemma agree_aux {T : BT} (hT : T.WF) {S : Finset ℕ} (h : AgS T S) {a b c d : ℕ} (ha : a ∈ S)
    (hb : b ∈ S) (hc : c ∈ S) (hd : d ∈ S) (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d)
    (h1 : a < b) (h2 : a < c) (h3 : a < d) : Qc a b c d ↔ T.Qt a b c d := by
  unfold Qc
  rcases lt_or_gt_of_ne hbc with e1 | e1 <;> rcases lt_or_gt_of_ne hbd with e2 | e2 <;>
    rcases lt_or_gt_of_ne hcd with e3 | e3
  · exact ⟨fun _ => h a ha b hb c hc d hd h1 e1 e3, fun _ => Or.inl ⟨h2, h3, e1, e2⟩⟩
  · exact ⟨fun _ => Qt_swap34 (h a ha b hb d hd c hc h1 e2 e3),
      fun _ => Or.inl ⟨h2, h3, e1, e2⟩⟩
  · omega
  · -- d < b < c
    have q : T.Qt a d b c := h a ha d hd b hb c hc h3 e2 e1
    refine ⟨fun h' => by omega, fun h' => (Qt_excl hT (by omega) (by omega) (by omega)
      (by omega) (by omega) (by omega) (Qt_swap34 h') q).elim⟩
  · -- c < b < d
    have q : T.Qt a c b d := h a ha c hc b hb d hd h2 e1 e2
    refine ⟨fun h' => by omega, fun h' => (Qt_excl hT (by omega) (by omega) (by omega)
      (by omega) (by omega) (by omega) h' q).elim⟩
  · omega
  · -- c < d < b
    have q : T.Qt a c b d := Qt_swap34 (h a ha c hc d hd b hb h2 e3 e2)
    refine ⟨fun h' => by omega, fun h' => (Qt_excl hT (by omega) (by omega) (by omega)
      (by omega) (by omega) (by omega) h' q).elim⟩
  · -- d < c < b
    have q : T.Qt a d b c := Qt_swap34 (h a ha d hd c hc b hb h3 e3 e1)
    refine ⟨fun h' => by omega, fun h' => (Qt_excl hT (by omega) (by omega) (by omega)
      (by omega) (by omega) (by omega) (Qt_swap34 h') q).elim⟩

lemma agree_of_agS {T : BT} (hT : T.WF) {S : Finset ℕ} (h : AgS T S) : AgreeCT T S := by
  intro a ha b hb c hc d hd hab hac had hbc hbd hcd
  have qc12 : Qc a b c d ↔ Qc b a c d := by unfold Qc; constructor <;> intro h <;> omega
  have qc13 : Qc a b c d ↔ Qc c d a b := by unfold Qc; constructor <;> intro h <;> omega
  have qc14 : Qc a b c d ↔ Qc d c a b := by unfold Qc; constructor <;> intro h <;> omega
  rcases lt_or_gt_of_ne hab with e1 | e1 <;> rcases lt_or_gt_of_ne hac with e2 | e2 <;>
    rcases lt_or_gt_of_ne had with e3 | e3 <;> rcases lt_or_gt_of_ne hbc with e4 | e4 <;>
    rcases lt_or_gt_of_ne hbd with e5 | e5 <;> rcases lt_or_gt_of_ne hcd with e6 | e6 <;>
    first
    | omega
    | exact agree_aux hT h ha hb hc hd hbc hbd hcd e1 e2 e3
    | (rw [qc12, Qt_comm12]
       exact agree_aux hT h hb ha hc hd hac had hcd (by omega) (by omega) (by omega))
    | (rw [qc13, Qt_comm]
       exact agree_aux hT h hc hd ha hb had.symm hbd.symm hab (by omega) (by omega) (by omega))
    | (rw [qc14, Qt_comm, Qt_comm12]
       exact agree_aux hT h hd hc ha hb hac.symm hbc.symm hab (by omega) (by omega) (by omega))

lemma agree_iff {T : BT} (hT : T.WF) {S : Finset ℕ} : AgreeCT T S ↔ AgS T S :=
  ⟨agS_of_agree, agree_of_agS hT⟩

/-- In an agreement set, every quartet of the tree is a quartet of the caterpillar. -/
lemma agS_pair {T : BT} (hT : T.WF) {S : Finset ℕ} (h : AgS T S) {x y u v : ℕ} (hx : x ∈ S)
    (hy : y ∈ S) (hu : u ∈ S) (hv : v ∈ S) (hxy : x ≠ y) (hxu : x ≠ u) (hxv : x ≠ v)
    (hyu : y ≠ u) (hyv : y ≠ v) (huv : u ≠ v) (q : T.Qt x y u v) :
    (x < u ∧ x < v ∧ y < u ∧ y < v) ∨ (u < x ∧ u < y ∧ v < x ∧ v < y) :=
  (agree_of_agS hT h x hx y hy u hu v hv hxy hxu hxv hyu hyv huv).mpr q

/-- A set of four leaves is an agreement set if its sorted quartet holds. -/
lemma agS4 {T : BT} {p q s t : ℕ} (h1 : p < q) (h2 : q < s) (h3 : s < t) (h : T.Qt p q s t) :
    AgS T {p, q, s, t} := by
  intro a ha b hb c hc d hd e1 e2 e3
  simp only [mem_insert, mem_singleton] at ha hb hc hd
  rcases ha with rfl | rfl | rfl | rfl <;> rcases hb with rfl | rfl | rfl | rfl <;>
    rcases hc with rfl | rfl | rfl | rfl <;> rcases hd with rfl | rfl | rfl | rfl <;>
    first | omega | exact h

/-- A set of four leaves `{p, q} ∪ {s, t}` with `p, q < s, t` is an agreement set if `pq|st`. -/
lemma agS4' {T : BT} {p q s t : ℕ} (hpq : p ≠ q) (hst : s ≠ t) (h1 : p < s) (h2 : p < t)
    (h3 : q < s) (h4 : q < t) (h : T.Qt p q s t) : AgS T {p, q, s, t} := by
  rcases lt_or_gt_of_ne hpq with e1 | e1 <;> rcases lt_or_gt_of_ne hst with e2 | e2
  · exact agS4 e1 h3 e2 h
  · have := agS4 (T := T) e1 h4 e2 (Qt_swap34 h)
    rwa [show ({p, q, t, s} : Finset ℕ) = {p, q, s, t} by ext; simp; tauto] at this
  · have := agS4 (T := T) e1 h1 e2 (Qt_swap12 h)
    rwa [show ({q, p, s, t} : Finset ℕ) = {p, q, s, t} by ext; simp; tauto] at this
  · have := agS4 (T := T) e1 h2 e2 (Qt_swap12 (Qt_swap34 h))
    rwa [show ({q, p, t, s} : Finset ℕ) = {p, q, s, t} by ext; simp; tauto] at this

end OneCat

open Finset

namespace OneCat

open BT

/-! ### Renaming leaves and substitution -/

/-- Rename the leaves by `f`. -/
def BT.map (f : ℕ → ℕ) : BT → BT
  | leaf a => leaf (f a)
  | node l r => node (BT.map f l) (BT.map f r)

lemma leaves_map (f : ℕ → ℕ) : ∀ T : BT, (T.map f).leaves = T.leaves.image f
  | leaf a => by simp [BT.map]
  | node l r => by simp only [BT.map, leaves_node, leaves_map f l, leaves_map f r, image_union]

lemma sub_l (l r : BT) : (l.leaves : Set ℕ) ⊆ ((node l r).leaves : Set ℕ) :=
  coe_subset.mpr subset_union_left
lemma sub_r (l r : BT) : (r.leaves : Set ℕ) ⊆ ((node l r).leaves : Set ℕ) :=
  coe_subset.mpr subset_union_right

lemma WF_map {f : ℕ → ℕ} : ∀ {T : BT}, T.WF → Set.InjOn f T.leaves → (T.map f).WF
  | leaf _, _, _ => trivial
  | node l r, ⟨h1, h2, h3⟩, hf => by
    refine ⟨WF_map h1 (hf.mono (sub_l l r)), WF_map h2 (hf.mono (sub_r l r)), ?_⟩
    rw [leaves_map, leaves_map, disjoint_left]
    intro y hy hy'
    obtain ⟨x, hx, rfl⟩ := mem_image.mp hy
    obtain ⟨x', hx', e⟩ := mem_image.mp hy'
    have := hf (mem_coe.mpr (mem_union_right _ hx')) (mem_coe.mpr (mem_union_left _ hx)) e
    exact disjoint_left.mp h3 hx (this ▸ hx')

lemma mem_map_iff {f : ℕ → ℕ} {T X : BT} (hf : Set.InjOn f T.leaves) (hX : X.leaves ⊆ T.leaves)
    {p : ℕ} (hp : p ∈ T.leaves) : f p ∈ (X.map f).leaves ↔ p ∈ X.leaves := by
  rw [leaves_map]
  constructor
  · intro h
    obtain ⟨q, hq, e⟩ := mem_image.mp h
    rw [← hf (mem_coe.mpr (hX hq)) (mem_coe.mpr hp) e]; exact hq
  · intro h; exact mem_image_of_mem f h

lemma trip_map {f : ℕ → ℕ} : ∀ {T : BT}, Set.InjOn f T.leaves → ∀ {x y z : ℕ},
    x ∈ T.leaves → y ∈ T.leaves → z ∈ T.leaves →
    ((T.map f).trip (f x) (f y) (f z) ↔ T.trip x y z)
  | leaf _, _, _, _, _, _, _, _ => Iff.rfl
  | node l r, hf, x, y, z, hx, hy, hz => by
    have side : ∀ X : BT, X.leaves ⊆ (node l r).leaves → Set.InjOn f X.leaves →
        (∀ {x y z : ℕ}, x ∈ X.leaves → y ∈ X.leaves → z ∈ X.leaves →
          ((X.map f).trip (f x) (f y) (f z) ↔ X.trip x y z)) →
        ((X.map f).trip (f x) (f y) (f z) ↔ X.trip x y z) := by
      intro X hX _ ih
      by_cases h : x ∈ X.leaves ∧ y ∈ X.leaves ∧ z ∈ X.leaves
      · exact ih h.1 h.2.1 h.2.2
      · constructor
        · intro t
          obtain ⟨a, b, c⟩ := trip_mem t
          exact absurd ⟨(mem_map_iff hf hX hx).mp a, (mem_map_iff hf hX hy).mp b,
            (mem_map_iff hf hX hz).mp c⟩ h
        · intro t; exact absurd (trip_mem t) h
    have hl := side l subset_union_left (hf.mono (sub_l l r))
      (fun a b c => trip_map (hf.mono (sub_l l r)) a b c)
    have hr := side r subset_union_right (hf.mono (sub_r l r))
      (fun a b c => trip_map (hf.mono (sub_r l r)) a b c)
    have ml : ∀ {p}, p ∈ (node l r).leaves → (f p ∈ (l.map f).leaves ↔ p ∈ l.leaves) :=
      fun hp => mem_map_iff hf subset_union_left hp
    have mr : ∀ {p}, p ∈ (node l r).leaves → (f p ∈ (r.map f).leaves ↔ p ∈ r.leaves) :=
      fun hp => mem_map_iff hf subset_union_right hp
    show (l.map f).trip _ _ _ ∨ (r.map f).trip _ _ _ ∨ _ ∨ _ ↔ l.trip _ _ _ ∨ r.trip _ _ _ ∨ _ ∨ _
    rw [hl, hr, ml hx, ml hy, ml hz, mr hx, mr hy, mr hz]


/-! ### Substitution of trees for leaves -/

/-- Replace each leaf `x` by the tree `f x`. -/
def BT.bind (f : ℕ → BT) : BT → BT
  | leaf a => f a
  | node l r => node (BT.bind f l) (BT.bind f r)

section Bind

variable {f : ℕ → BT} {top : ℕ → ℕ}

lemma leaves_bind (f : ℕ → BT) : ∀ T : BT,
    (T.bind f).leaves = T.leaves.biUnion (fun x => (f x).leaves)
  | leaf a => by simp [BT.bind]
  | node l r => by
    simp only [BT.bind, leaves_node, leaves_bind f l, leaves_bind f r, union_biUnion]

lemma mem_bind (htop : ∀ x a, a ∈ (f x).leaves → top a = x) (T : BT) (a : ℕ) :
    a ∈ (T.bind f).leaves ↔ top a ∈ T.leaves ∧ a ∈ (f (top a)).leaves := by
  rw [leaves_bind, mem_biUnion]
  constructor
  · rintro ⟨x, hx, ha⟩
    rw [htop x a ha]; exact ⟨hx, ha⟩
  · rintro ⟨h1, h2⟩; exact ⟨_, h1, h2⟩

lemma WF_bind (htop : ∀ x a, a ∈ (f x).leaves → top a = x) (hf : ∀ x, (f x).WF) :
    ∀ {T : BT}, T.WF → (T.bind f).WF
  | leaf a, _ => hf a
  | node l r, h => by
    obtain ⟨hl, hr, hd⟩ := h
    refine ⟨WF_bind htop hf hl, WF_bind htop hf hr, ?_⟩
    rw [Finset.disjoint_left]
    intro a h1 h2
    rw [mem_bind htop] at h1 h2
    exact Finset.disjoint_left.mp hd h1.1 h2.1

/-- Leaves from three different blocks: the triple is that of the blocks. -/
lemma trip_bind_top (htop : ∀ x a, a ∈ (f x).leaves → top a = x) {a b c : ℕ}
    (ha : a ∈ (f (top a)).leaves) (hb : b ∈ (f (top b)).leaves) (hc : c ∈ (f (top c)).leaves)
    (hab : top a ≠ top b) (hac : top a ≠ top c) (hbc : top b ≠ top c) :
    ∀ T : BT, (T.bind f).trip a b c ↔ T.trip (top a) (top b) (top c)
  | leaf x => by
    simp only [BT.bind, trip_leaf, iff_false]
    intro h
    obtain ⟨h1, h2, -⟩ := trip_mem h
    exact hab ((htop x a h1).trans (htop x b h2).symm)
  | node l r => by
    simp only [BT.bind, trip_node, trip_bind_top htop ha hb hc hab hac hbc l,
      trip_bind_top htop ha hb hc hab hac hbc r, mem_bind htop, ha, hb, hc, and_true]

/-- Leaves from one block: the triple is that of the block. -/
lemma trip_bind_same (htop : ∀ x a, a ∈ (f x).leaves → top a = x) {x a b c : ℕ}
    (ha : a ∈ (f x).leaves) (hb : b ∈ (f x).leaves) (hc : c ∈ (f x).leaves) :
    ∀ {T : BT}, T.WF → x ∈ T.leaves → ((T.bind f).trip a b c ↔ (f x).trip a b c)
  | leaf y, _, hx => by
    rw [leaves_leaf, mem_singleton] at hx
    subst hx; exact Iff.rfl
  | node l r, h, hx => by
    obtain ⟨hl, hr, hd⟩ := h
    have ta := htop x a ha
    have tb := htop x b hb
    have tc := htop x c hc
    rw [leaves_node, mem_union] at hx
    have nb : ∀ {S : BT}, x ∉ S.leaves → ¬ (S.bind f).trip a b c := fun hxS h => hxS (by
      have := (trip_mem h).1
      rw [mem_bind htop, ta] at this
      exact this.1)
    simp only [BT.bind, trip_node, mem_bind htop, ta, tb, tc, ha, hb, hc, and_true]
    rcases hx with hx | hx
    · have hxr : x ∉ r.leaves := Finset.disjoint_left.mp hd hx
      rw [trip_bind_same htop ha hb hc hl hx]
      simp [nb hxr, hxr]
    · have hxl : x ∉ l.leaves := fun h => Finset.disjoint_left.mp hd h hx
      rw [trip_bind_same htop ha hb hc hr hx]
      simp [nb hxl, hxl]

end Bind

/-! ### Arithmetic of blocks -/

lemma blk_div {N x y : ℕ} (hy : y < N) : (x * N + y) / N = x := by
  have hN : 0 < N := by omega
  rw [add_comm, Nat.add_mul_div_right _ _ hN, Nat.div_eq_of_lt hy, zero_add]

lemma blk_mod {N x y : ℕ} (hy : y < N) : (x * N + y) % N = y := by
  rw [add_comm, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt hy]


/-! ### Embeddings and universal trees -/

/-- `S` is an induced binary subtree of `T`: an injective map of the leaves that keeps the
rooted triples of distinct leaves. -/
def Emb (S T : BT) : Prop :=
  ∃ f : ℕ → ℕ, Set.InjOn f S.leaves ∧ (∀ a ∈ S.leaves, f a ∈ T.leaves) ∧
    ∀ a ∈ S.leaves, ∀ b ∈ S.leaves, ∀ c ∈ S.leaves, a ≠ b → a ≠ c → b ≠ c →
      (S.trip a b c ↔ T.trip (f a) (f b) (f c))

/-- `T` is `n`-universal: it contains every binary tree with `n` leaves. -/
def Univ (n : ℕ) (T : BT) : Prop :=
  T.WF ∧ ∀ S : BT, S.WF → S.leaves.card = n → Emb S T

/-- The numbers of leaves of `n`-universal trees. -/
def Uset (n : ℕ) : Set ℕ := {m | ∃ T : BT, Univ n T ∧ T.leaves.card = m}

/-- `u(n)`, the least number of leaves of an `n`-universal tree. -/
noncomputable def u (n : ℕ) : ℕ := sInf (Uset n)

/-! ### Heights and the vertices of a given height -/

/-- The height: the length of a longest path down to a leaf. -/
def height : BT → ℕ
  | leaf _ => 0
  | node l r => max (height l) (height r) + 1

/-- The leftmost leaf. -/
def first : BT → ℕ
  | leaf a => a
  | node l _ => first l

lemma first_mem : ∀ T : BT, first T ∈ T.leaves
  | leaf a => by simp [first]
  | node l r => by
    simp only [first, leaves_node]
    exact mem_union_left _ (first_mem l)

/-- The vertices of height `h`, each represented by its leftmost leaf. -/
def reps (h : ℕ) : BT → Finset ℕ
  | leaf a => if h = 0 then {a} else ∅
  | node l r => reps h l ∪ reps h r ∪
      (if max (height l) (height r) + 1 = h then {first l} else ∅)

variable {h : ℕ}

lemma reps_subset : ∀ T : BT, reps h T ⊆ T.leaves
  | leaf a => by
    unfold reps
    split_ifs <;> simp
  | node l r => by
    simp only [reps, leaves_node]
    refine union_subset (union_subset ((reps_subset l).trans subset_union_left)
      ((reps_subset r).trans subset_union_right)) ?_
    split_ifs
    · exact singleton_subset_iff.mpr (mem_union_left _ (first_mem l))
    · exact empty_subset _

lemma reps_empty : ∀ T : BT, height T < h → reps h T = ∅
  | leaf a, hh => by
    simp only [height] at hh
    simp [reps, show h ≠ 0 by omega]
  | node l r, hh => by
    simp only [height] at hh
    simp only [reps, reps_empty l (by omega), reps_empty r (by omega), empty_union]
    rw [if_neg (by omega)]

lemma reps_nonempty : ∀ T : BT, h ≤ height T → (reps h T).Nonempty
  | leaf a, hh => by
    simp only [height] at hh
    simp [reps, show h = 0 by omega]
  | node l r, hh => by
    simp only [height] at hh
    by_cases he : max (height l) (height r) + 1 = h
    · exact ⟨first l, by simp [reps, he]⟩
    · rcases le_max_iff.mp (show h ≤ max (height l) (height r) by omega) with h1 | h1
      · obtain ⟨x, hx⟩ := reps_nonempty l h1
        exact ⟨x, by simp [reps, hx]⟩
      · obtain ⟨x, hx⟩ := reps_nonempty r h1
        exact ⟨x, by simp [reps, hx]⟩

lemma reps_zero : ∀ T : BT, reps 0 T = T.leaves
  | leaf a => by simp [reps]
  | node l r => by simp [reps, reps_zero l, reps_zero r]

lemma reps_sub {V T : BT} (hs : Sub V T) : reps h V ⊆ reps h T := by
  induction hs with
  | refl => exact Subset.rfl
  | left r _ ih =>
    refine ih.trans ?_
    simp only [reps]
    exact subset_union_left.trans subset_union_left
  | right l _ ih =>
    refine ih.trans ?_
    simp only [reps]
    exact subset_union_right.trans subset_union_left

/-- A binary tree has one more leaf than inner vertices, and the inner vertices are those of
height at least 1. -/
lemma card_leaves_eq : ∀ T : BT, T.WF → ∀ M, height T < M →
    T.leaves.card = 1 + ∑ h ∈ Ico 1 M, (reps h T).card
  | leaf a, _, M, _ => by
    simp only [leaves_leaf, card_singleton]
    rw [sum_eq_zero (fun h hh => by
      simp only [mem_Ico] at hh
      simp [reps, show h ≠ 0 by omega])]
    rfl
  | node l r, hT, M, hM => by
    obtain ⟨hl, hr, hd⟩ := hT
    simp only [height] at hM
    have el := card_leaves_eq l hl M (by omega)
    have er := card_leaves_eq r hr M (by omega)
    have hcard : ∀ h, (reps h (node l r)).card = (reps h l).card + (reps h r).card +
        (if max (height l) (height r) + 1 = h then 1 else 0) := by
      intro h
      have d1 : Disjoint (reps h l) (reps h r) :=
        disjoint_of_subset_left (reps_subset l) (disjoint_of_subset_right (reps_subset r) hd)
      by_cases he : max (height l) (height r) + 1 = h
      · simp only [reps, if_pos he, reps_empty l (show height l < h by omega),
          reps_empty r (show height r < h by omega)]
        simp
      · simp only [reps, if_neg he, union_empty]
        rw [card_union_of_disjoint d1, add_zero]
    rw [leaves_node, card_union_of_disjoint hd, el, er, sum_congr rfl (fun h _ => hcard h),
      sum_add_distrib, sum_add_distrib, sum_ite_eq, if_pos (by simp only [mem_Ico]; omega)]
    ring

lemma height_le_card : ∀ T : BT, T.WF → height T + 1 ≤ T.leaves.card
  | leaf a, _ => by simp [height]
  | node l r, hT => by
    obtain ⟨hl, hr, hd⟩ := hT
    have h1 := height_le_card l hl
    have h2 := height_le_card r hr
    simp only [height, leaves_node, card_union_of_disjoint hd]
    have := le_max_left (height l) (height r)
    have := le_max_right (height l) (height r)
    rcases le_total (height l) (height r) with h3 | h3
    · rw [max_eq_right h3]; omega
    · rw [max_eq_left h3]; omega

/-! ### Rooted subtrees -/

lemma sub_cases : ∀ {T X Y : BT}, T.WF → Sub X T → Sub Y T →
    X.leaves ⊆ Y.leaves ∨ Y.leaves ⊆ X.leaves ∨ Disjoint X.leaves Y.leaves := by
  intro T
  induction T with
  | leaf a =>
    intro X Y _ hX hY
    cases hX
    cases hY
    exact Or.inl Subset.rfl
  | node l r ihl ihr =>
    intro X Y hT hX hY
    cases hX with
    | refl => exact Or.inr (Or.inl hY.leaves_subset)
    | left _ hX' =>
      cases hY with
      | refl => exact Or.inl (Sub.left r hX').leaves_subset
      | left _ hY' => exact ihl hT.1 hX' hY'
      | right _ hY' =>
        exact Or.inr (Or.inr (disjoint_of_subset_left hX'.leaves_subset
          (disjoint_of_subset_right hY'.leaves_subset hT.2.2)))
    | right _ hX' =>
      cases hY with
      | refl => exact Or.inl (Sub.right l hX').leaves_subset
      | left _ hY' =>
        exact Or.inr (Or.inr (disjoint_of_subset_left hX'.leaves_subset
          (disjoint_of_subset_right hY'.leaves_subset hT.2.2.symm)))
      | right _ hY' => exact ihr hT.2.1 hX' hY'

/-- The smallest rooted subtree containing a set of leaves. -/
lemma lca_exists : ∀ (T : BT), T.WF → ∀ (A : Finset ℕ), A.Nonempty → A ⊆ T.leaves →
    ∃ V : BT, Sub V T ∧ A ⊆ V.leaves ∧
      ∀ L R, V = node L R → (∃ a ∈ A, a ∈ L.leaves) ∧ ∃ a ∈ A, a ∈ R.leaves
  | leaf x, _, A, _, hA => ⟨leaf x, Sub.refl _, hA, fun L R h => by cases h⟩
  | node l r, hT, A, hne, hA => by
    obtain ⟨hl, hr, hd⟩ := hT
    by_cases h1 : A ⊆ l.leaves
    · obtain ⟨V, hs, hAV, hmin⟩ := lca_exists l hl A hne h1
      exact ⟨V, Sub.left r hs, hAV, hmin⟩
    by_cases h2 : A ⊆ r.leaves
    · obtain ⟨V, hs, hAV, hmin⟩ := lca_exists r hr A hne h2
      exact ⟨V, Sub.right l hs, hAV, hmin⟩
    refine ⟨node l r, Sub.refl _, hA, fun L R h => ?_⟩
    obtain ⟨rfl, rfl⟩ := BT.node.inj h
    rw [not_subset] at h1 h2
    obtain ⟨a, ha, ha'⟩ := h1
    obtain ⟨b, hb, hb'⟩ := h2
    exact ⟨⟨b, hb, (mem_union.mp (hA hb)).resolve_right hb'⟩,
      ⟨a, ha, (mem_union.mp (hA ha)).resolve_left ha'⟩⟩

/-- Replacing a leaf of a triple by another leaf of the same rooted subtree, first position. -/
lemma swap1 {X T : BT} (hs : Sub X T) (hT : T.WF) {p p' q r : ℕ} (hp : p ∈ X.leaves)
    (hp' : p' ∈ X.leaves) (hq : q ∉ X.leaves) : T.trip p q r ↔ T.trip p' q r := by
  induction hs with
  | refl => rw [trip_nmem2 hq, trip_nmem2 hq]
  | @left l r0 hs' ih =>
    have hpl := hs'.leaves_subset hp
    have hpl' := hs'.leaves_subset hp'
    have hpr : p ∉ r0.leaves := disjoint_left.mp hT.2.2 hpl
    have hpr' : p' ∉ r0.leaves := disjoint_left.mp hT.2.2 hpl'
    rw [trip_node, trip_node, ih hT.1, trip_nmem1 hpr, trip_nmem1 hpr']
    simp only [hpl, hpl', hpr, hpr', true_and, false_and]
  | @right r0 l hs' ih =>
    have hpr := hs'.leaves_subset hp
    have hpr' := hs'.leaves_subset hp'
    have hpl : p ∉ l.leaves := disjoint_right.mp hT.2.2 hpr
    have hpl' : p' ∉ l.leaves := disjoint_right.mp hT.2.2 hpr'
    rw [trip_node, trip_node, ih hT.2.1, trip_nmem1 hpl, trip_nmem1 hpl']
    simp only [hpl, hpl', hpr, hpr', true_and, false_and]

/-- The same in the third position. -/
lemma swap3 {X T : BT} (hs : Sub X T) (hT : T.WF) {p p' q r : ℕ} (hp : p ∈ X.leaves)
    (hp' : p' ∈ X.leaves) (hq : q ∉ X.leaves) : T.trip q r p ↔ T.trip q r p' := by
  induction hs with
  | refl => rw [trip_nmem1 hq, trip_nmem1 hq]
  | @left l r0 hs' ih =>
    have hpl := hs'.leaves_subset hp
    have hpl' := hs'.leaves_subset hp'
    have hpr : p ∉ r0.leaves := disjoint_left.mp hT.2.2 hpl
    have hpr' : p' ∉ r0.leaves := disjoint_left.mp hT.2.2 hpl'
    rw [trip_node, trip_node, ih hT.1, trip_nmem3 hpr, trip_nmem3 hpr']
    simp only [hpl, hpl', hpr, hpr', and_true, and_false]
  | @right r0 l hs' ih =>
    have hpr := hs'.leaves_subset hp
    have hpr' := hs'.leaves_subset hp'
    have hpl : p ∉ l.leaves := disjoint_right.mp hT.2.2 hpr
    have hpl' : p' ∉ l.leaves := disjoint_right.mp hT.2.2 hpr'
    rw [trip_node, trip_node, ih hT.2.1, trip_nmem3 hpl, trip_nmem3 hpl']
    simp only [hpl, hpl', hpr, hpr', and_true, and_false]

/-- For three disjoint rooted subtrees, the triple does not depend on the chosen leaves. -/
lemma swap_all {X Y Z T : BT} (hX : Sub X T) (hY : Sub Y T) (hZ : Sub Z T) (hT : T.WF)
    (dXY : Disjoint X.leaves Y.leaves) (dXZ : Disjoint X.leaves Z.leaves)
    {p p' q q' r r' : ℕ} (hp : p ∈ X.leaves) (hp' : p' ∈ X.leaves) (hq : q ∈ Y.leaves)
    (hq' : q' ∈ Y.leaves) (hr : r ∈ Z.leaves) (hr' : r' ∈ Z.leaves) :
    T.trip p q r ↔ T.trip p' q' r' := by
  rw [swap1 hX hT hp hp' (disjoint_right.mp dXY hq), trip_comm,
    swap1 hY hT hq hq' (disjoint_left.mp dXY hp'), trip_comm]
  exact swap3 hZ hT hr hr' (disjoint_left.mp dXZ hp')

lemma sub_bind {f : ℕ → BT} {x : ℕ} : ∀ {T : BT}, x ∈ T.leaves → Sub (f x) (T.bind f)
  | leaf a, hx => by
    rw [leaves_leaf, mem_singleton] at hx
    subst hx
    exact Sub.refl _
  | node l r, hx => by
    rw [leaves_node, mem_union] at hx
    rcases hx with hx | hx
    · exact Sub.left _ (sub_bind hx)
    · exact Sub.right _ (sub_bind hx)

/-! ### Caterpillars, complete trees and the height bound -/

/-- The caterpillar with the leaves `0, …, h`, of height `h`: `(…((0,1),2)…,h)`. -/
def cat : ℕ → BT
  | 0 => leaf 0
  | h + 1 => node (cat h) (leaf (h + 1))

lemma cat_props : ∀ h, (cat h).WF ∧ (cat h).leaves = range (h + 1)
  | 0 => by simp [cat]
  | h + 1 => by
    obtain ⟨w, lv⟩ := cat_props h
    refine ⟨⟨w, trivial, ?_⟩, ?_⟩
    · rw [lv, leaves_leaf, disjoint_singleton_right]; simp
    · simp only [cat, leaves_node, lv, leaves_leaf]
      ext x
      simp only [mem_union, mem_range, mem_singleton]
      omega

lemma cat_trip : ∀ h i j l, i ≠ j → i < l → j < l → l ≤ h → (cat h).trip i j l
  | 0, i, j, l, _, h1, _, h3 => by omega
  | h + 1, i, j, l, hij, h1, h2, h3 => by
    rcases eq_or_lt_of_le h3 with rfl | h3
    · have lv := (cat_props h).2
      exact trip_LLR (by rw [lv]; simp; omega) (by rw [lv]; simp; omega) (by simp)
    · exact Or.inl (cat_trip h i j l hij h1 h2 (by omega))

/-- A set of leaves on which the tree induces a caterpillar with `h + 1` leaves forces height
at least `h`. -/
lemma height_ge : ∀ (X : BT), X.WF → ∀ (h : ℕ) (c : ℕ → ℕ), (∀ j ≤ h, c j ∈ X.leaves) →
    (∀ i ≤ h, ∀ j ≤ h, c i = c j → i = j) →
    (∀ i j l, i ≠ j → i < l → j < l → l ≤ h → X.trip (c i) (c j) (c l)) → h ≤ height X
  | leaf a, _, h, c, hm, hinj, _ => by
    by_contra hh
    have h0 := hm 0 (by omega)
    have h1 := hm 1 (by omega)
    simp only [leaves_leaf, mem_singleton] at h0 h1
    have := hinj 0 (by omega) 1 (by omega) (h0.trans h1.symm)
    omega
  | node L R, hT, h, c, hm, hinj, htr => by
    obtain ⟨hL, hR, hd⟩ := hT
    simp only [height]
    have mL := le_max_left (height L) (height R)
    have mR := le_max_right (height L) (height R)
    rcases Nat.eq_zero_or_pos h with rfl | hpos
    · omega
    have hc0 := hm 0 (by omega)
    rw [leaves_node, mem_union] at hc0
    rcases hc0 with h0 | h0
    · have allL : ∀ j < h, c j ∈ L.leaves := by
        intro j hj
        rcases Nat.eq_zero_or_pos j with rfl | hjpos
        · exact h0
        have t := htr 0 j h (by omega) (by omega) hj le_rfl
        rcases t with t | t | ⟨-, t, -⟩ | ⟨t, -, -⟩
        · exact (trip_mem t).2.1
        · exact absurd (trip_mem t).1 (disjoint_left.mp hd h0)
        · exact t
        · exact absurd t (disjoint_left.mp hd h0)
      by_cases hhL : c h ∈ L.leaves
      · have all' : ∀ j ≤ h, c j ∈ L.leaves := fun j hj => by
          rcases eq_or_lt_of_le hj with rfl | hj'
          · exact hhL
          · exact allL j hj'
        have := height_ge L hL h c all' hinj (fun i j l hij hil hjl hlh =>
          (trip_LLL (all' i (by omega)) (all' j (by omega)) (all' l hlh) hd).mp
            (htr i j l hij hil hjl hlh))
        omega
      · have := height_ge L hL (h - 1) c (fun j hj => allL j (by omega))
          (fun i hi j hj e => hinj i (by omega) j (by omega) e)
          (fun i j l hij hil hjl hlh =>
            (trip_LLL (allL i (by omega)) (allL j (by omega)) (allL l (by omega)) hd).mp
              (htr i j l hij hil hjl (by omega)))
        omega
    · have allR : ∀ j < h, c j ∈ R.leaves := by
        intro j hj
        rcases Nat.eq_zero_or_pos j with rfl | hjpos
        · exact h0
        have t := htr 0 j h (by omega) (by omega) hj le_rfl
        rcases t with t | t | ⟨t, -, -⟩ | ⟨-, t, -⟩
        · exact absurd (trip_mem t).1 (disjoint_right.mp hd h0)
        · exact (trip_mem t).2.1
        · exact absurd t (disjoint_right.mp hd h0)
        · exact t
      by_cases hhR : c h ∈ R.leaves
      · have all' : ∀ j ≤ h, c j ∈ R.leaves := fun j hj => by
          rcases eq_or_lt_of_le hj with rfl | hj'
          · exact hhR
          · exact allR j hj'
        have := height_ge R hR h c all' hinj (fun i j l hij hil hjl hlh =>
          (trip_RRR (all' i (by omega)) (all' j (by omega)) (all' l hlh) hd).mp
            (htr i j l hij hil hjl hlh))
        omega
      · have := height_ge R hR (h - 1) c (fun j hj => allR j (by omega))
          (fun i hi j hj e => hinj i (by omega) j (by omega) e)
          (fun i j l hij hil hjl hlh =>
            (trip_RRR (allR i (by omega)) (allR j (by omega)) (allR l (by omega)) hd).mp
              (htr i j l hij hil hjl (by omega)))
        omega

/-- The complete binary tree of depth `d` with the leaves `o, …, o + 2^d - 1`. -/
def full : ℕ → ℕ → BT
  | 0, o => leaf o
  | d + 1, o => node (full d o) (full d (o + 2 ^ d))

lemma full_props : ∀ d o, (full d o).WF ∧ (full d o).leaves = Ico o (o + 2 ^ d)
  | 0, o => by simp [full]
  | d + 1, o => by
    obtain ⟨w1, l1⟩ := full_props d o
    obtain ⟨w2, l2⟩ := full_props d (o + 2 ^ d)
    refine ⟨⟨w1, w2, ?_⟩, ?_⟩
    · rw [l1, l2, disjoint_left]
      intro x h1 h2
      simp only [mem_Ico] at h1 h2
      omega
    · simp only [full, leaves_node, l1, l2]
      ext x
      simp only [mem_union, mem_Ico, pow_succ]
      omega

/-- Triples in `node l r` and `node L R` under a map that sends `l` to `L` and `r` to `R`. -/
lemma trip_hom_node {l r L R : BT} (hT : (node L R).WF) {f : ℕ → ℕ}
    (fl : ∀ a ∈ l.leaves, f a ∈ L.leaves) (fr : ∀ a ∈ r.leaves, f a ∈ R.leaves)
    (tl : ∀ a ∈ l.leaves, ∀ b ∈ l.leaves, ∀ c ∈ l.leaves, a ≠ b → a ≠ c → b ≠ c →
      (l.trip a b c ↔ L.trip (f a) (f b) (f c)))
    (tr : ∀ a ∈ r.leaves, ∀ b ∈ r.leaves, ∀ c ∈ r.leaves, a ≠ b → a ≠ c → b ≠ c →
      (r.trip a b c ↔ R.trip (f a) (f b) (f c)))
    {a b c : ℕ} (ha : a ∈ (node l r).leaves) (hb : b ∈ (node l r).leaves)
    (hc : c ∈ (node l r).leaves) (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    (node l r).trip a b c ↔ (node L R).trip (f a) (f b) (f c) := by
  have ml : ∀ p ∈ (node l r).leaves, (f p ∈ L.leaves ↔ p ∈ l.leaves) := by
    intro p hp
    constructor
    · intro h
      by_contra h'
      have := fr p ((mem_union.mp hp).resolve_left h')
      exact disjoint_left.mp hT.2.2 h this
    · exact fl p
  have mr : ∀ p ∈ (node l r).leaves, (f p ∈ R.leaves ↔ p ∈ r.leaves) := by
    intro p hp
    constructor
    · intro h
      by_contra h'
      have := fl p ((mem_union.mp hp).resolve_right h')
      exact disjoint_left.mp hT.2.2 this h
    · exact fr p
  have ul : l.trip a b c ↔ L.trip (f a) (f b) (f c) := by
    by_cases h : a ∈ l.leaves ∧ b ∈ l.leaves ∧ c ∈ l.leaves
    · exact tl a h.1 b h.2.1 c h.2.2 hab hac hbc
    · constructor
      · intro t; exact absurd (trip_mem t) h
      · intro t
        obtain ⟨x, y, z⟩ := trip_mem t
        exact absurd ⟨(ml a ha).mp x, (ml b hb).mp y, (ml c hc).mp z⟩ h
  have ur : r.trip a b c ↔ R.trip (f a) (f b) (f c) := by
    by_cases h : a ∈ r.leaves ∧ b ∈ r.leaves ∧ c ∈ r.leaves
    · exact tr a h.1 b h.2.1 c h.2.2 hab hac hbc
    · constructor
      · intro t; exact absurd (trip_mem t) h
      · intro t
        obtain ⟨x, y, z⟩ := trip_mem t
        exact absurd ⟨(mr a ha).mp x, (mr b hb).mp y, (mr c hc).mp z⟩ h
  rw [trip_node, trip_node, ul, ur, ml a ha, ml b hb, ml c hc, mr a ha, mr b hb, mr c hc]

/-- Every tree of height at most `d` is an induced subtree of the complete tree of depth `d`. -/
lemma emb_full : ∀ S : BT, S.WF → ∀ d o, height S ≤ d → Emb S (full d o)
  | leaf a, _, d, o, _ => by
    refine ⟨fun _ => o, fun x hx y hy _ => ?_, fun x _ => ?_, fun x hx y hy _ _ hxy _ _ => ?_⟩
    · simp only [coe_singleton, Set.mem_singleton_iff, leaves_leaf] at hx hy
      rw [hx, hy]
    · rw [(full_props d o).2, mem_Ico]
      exact ⟨le_rfl, by have := Nat.one_le_two_pow (n := d); show o < o + 2 ^ d; omega⟩
    · simp only [leaves_leaf, mem_singleton] at hx hy
      exact absurd (hx.trans hy.symm) hxy
  | node l r, hS, d, o, hh => by
    obtain ⟨hl, hr, hd⟩ := hS
    cases d with
    | zero => simp [height] at hh
    | succ d =>
      simp only [height] at hh
      obtain ⟨fl, il, ml, tl⟩ := emb_full l hl d o (by omega)
      obtain ⟨fr, ir, mr, tr⟩ := emb_full r hr d (o + 2 ^ d) (by omega)
      have Ll := (full_props d o).2
      have Rl := (full_props d (o + 2 ^ d)).2
      let f : ℕ → ℕ := fun a => if a ∈ l.leaves then fl a else fr a
      have fl' : ∀ a ∈ l.leaves, f a = fl a := fun a ha => if_pos ha
      have fr' : ∀ a ∈ r.leaves, f a = fr a := fun a ha =>
        if_neg (disjoint_right.mp hd ha)
      have hT := (full_props (d + 1) o).1
      refine ⟨f, ?_, ?_, ?_⟩
      · intro a ha b hb e
        simp only [coe_union, Set.mem_union, mem_coe, leaves_node] at ha hb
        rcases ha with ha | ha <;> rcases hb with hb | hb
        · rw [fl' a ha, fl' b hb] at e; exact il ha hb e
        · rw [fl' a ha, fr' b hb] at e
          have h1 := ml a ha
          have h2 := mr b hb
          rw [Ll, mem_Ico] at h1
          rw [Rl, mem_Ico] at h2
          omega
        · rw [fr' a ha, fl' b hb] at e
          have h1 := mr a ha
          have h2 := ml b hb
          rw [Rl, mem_Ico] at h1
          rw [Ll, mem_Ico] at h2
          omega
        · rw [fr' a ha, fr' b hb] at e; exact ir ha hb e
      · intro a ha
        rw [leaves_node, mem_union] at ha
        show f a ∈ (full d o).leaves ∪ (full d (o + 2 ^ d)).leaves
        rcases ha with ha | ha
        · rw [fl' a ha]; exact mem_union_left _ (ml a ha)
        · rw [fr' a ha]; exact mem_union_right _ (mr a ha)
      · intro a ha b hb c hc hab hac hbc
        exact trip_hom_node hT (fun a ha => by rw [fl' a ha]; exact ml a ha)
          (fun a ha => by rw [fr' a ha]; exact mr a ha)
          (fun a ha b hb c hc h1 h2 h3 => by
            rw [fl' a ha, fl' b hb, fl' c hc]; exact tl a ha b hb c hc h1 h2 h3)
          (fun a ha b hb c hc h1 h2 h3 => by
            rw [fr' a ha, fr' b hb, fr' c hc]; exact tr a ha b hb c hc h1 h2 h3)
          ha hb hc hab hac hbc

/-- `n`-universal trees exist. -/
lemma univ_full {n : ℕ} (hn : 1 ≤ n) : Univ n (full (n - 1) 0) :=
  ⟨(full_props _ _).1, fun S hS hc => emb_full S hS _ _ (by
    have := height_le_card S hS; omega)⟩

lemma Uset_nonempty {n : ℕ} (hn : 1 ≤ n) : (Uset n).Nonempty :=
  ⟨_, full (n - 1) 0, univ_full hn, rfl⟩

/-- Adding leaves: every tree is an induced subtree of a tree with any larger number of
leaves. -/
lemma ext_exists (X : BT) (hX : X.WF) {n : ℕ} (hn : X.leaves.card ≤ n) :
    ∃ Y : BT, Y.WF ∧ Y.leaves.card = n ∧ X.leaves ⊆ Y.leaves ∧
      ∀ a ∈ X.leaves, ∀ b ∈ X.leaves, ∀ c ∈ X.leaves, (Y.trip a b c ↔ X.trip a b c) := by
  rcases eq_or_lt_of_le hn with he | hlt
  · exact ⟨X, hX, he, Subset.rfl, fun _ _ _ _ _ _ => Iff.rfl⟩
  set e := n - X.leaves.card with he
  set o := X.leaves.sup id + 1 with ho
  have hinj : Set.InjOn (· + o) (cat (e - 1)).leaves := fun x _ y _ h => by
    simp only at h; omega
  set C := (cat (e - 1)).map (· + o) with hC
  have Cl : C.leaves = (range e).image (· + o) := by
    rw [hC, leaves_map, (cat_props _).2, show e - 1 + 1 = e by omega]
  have hdisj : Disjoint X.leaves C.leaves := by
    rw [disjoint_left, Cl]
    intro a ha hc
    obtain ⟨j, -, rfl⟩ := mem_image.mp hc
    have := le_sup (f := id) ha
    simp only [id] at this
    omega
  refine ⟨node X C, ⟨hX, WF_map (cat_props _).1 hinj, hdisj⟩, ?_, subset_union_left, ?_⟩
  · rw [leaves_node, card_union_of_disjoint hdisj, Cl, card_image_of_injective _
      (fun x y h => Nat.add_right_cancel h), card_range]
    omega
  · intro a ha b hb c hc
    exact trip_LLL ha hb hc hdisj

/-! ### Lemma 2 -/

/-- **Lemma 2.** If `T` is `n`-universal, `1 ≤ h` and `k (h + 1) ≤ n`, then every tree `R` with
`k` leaves is induced by leaves of `T` that represent vertices of height `h`. -/
theorem lemma2 {n : ℕ} {T : BT} (hT : Univ n T) {h k : ℕ} (hh : 1 ≤ h) (hkn : k * (h + 1) ≤ n)
    (R : BT) (hR : R.WF) (hRk : R.leaves.card = k) :
    ∃ g : ℕ → ℕ, Set.InjOn g R.leaves ∧ (∀ x ∈ R.leaves, g x ∈ reps h T) ∧
      ∀ x ∈ R.leaves, ∀ y ∈ R.leaves, ∀ z ∈ R.leaves, x ≠ y → x ≠ z → y ≠ z →
        (R.trip x y z ↔ T.trip (g x) (g y) (g z)) := by
  obtain ⟨cw, cl⟩ := cat_props h
  set N := h + 1 with hN
  have hN0 : 0 < N := by omega
  have bne : ∀ x y i j, x ≠ y → i < N → j < N → x * N + i ≠ y * N + j := by
    intro x y i j hxy hi hj e
    apply hxy
    have h1 : (x * N + i) / N = (y * N + j) / N := by rw [e]
    rwa [blk_div hi, blk_div hj] at h1
  let blk : ℕ → BT := fun x => (cat h).map (fun j => x * N + j)
  have binj : ∀ x, Set.InjOn (fun j => x * N + j) (cat h).leaves := fun x i _ j _ e => by
    simp only at e; omega
  have bleaves : ∀ x, (blk x).leaves = (range N).image (fun j => x * N + j) := fun x => by
    simp only [blk, leaves_map, cl]
  have htop : ∀ x a, a ∈ (blk x).leaves → a / N = x := fun x a ha => by
    rw [bleaves, mem_image] at ha
    obtain ⟨j, hj, rfl⟩ := ha
    exact blk_div (mem_range.mp hj)
  have bmem : ∀ x j, j < N → x * N + j ∈ (blk x).leaves := fun x j hj => by
    rw [bleaves]; exact mem_image_of_mem _ (mem_range.mpr hj)
  set Rs := R.bind blk with hRs
  have Rsw : Rs.WF := WF_bind htop (fun x => WF_map cw (binj x)) hR
  have Rsmem : ∀ x ∈ R.leaves, ∀ j < N, x * N + j ∈ Rs.leaves := fun x hx j hj => by
    rw [hRs, mem_bind htop, blk_div hj]
    exact ⟨hx, bmem x j hj⟩
  have Rscard : Rs.leaves.card = k * N := by
    rw [hRs, leaves_bind, card_biUnion (fun x _ y _ hxy => by
      rw [Function.onFun, disjoint_left]
      intro a h1 h2
      exact hxy ((htop x a h1).symm.trans (htop y a h2)))]
    rw [sum_congr rfl (fun x _ => by rw [bleaves, card_image_of_injective _
      (fun i j e => Nat.add_left_cancel e), card_range]), sum_const, smul_eq_mul, hRk]
  -- the tree `Rs` is induced by leaves of `T`
  obtain ⟨Y, Yw, Yc, Ysub, Ytr⟩ := ext_exists Rs Rsw (show Rs.leaves.card ≤ n by omega)
  obtain ⟨f, finj, fmem, ftr⟩ := hT.2 Y Yw Yc
  have emb : ∀ a ∈ Rs.leaves, ∀ b ∈ Rs.leaves, ∀ c ∈ Rs.leaves, a ≠ b → a ≠ c → b ≠ c →
      (Rs.trip a b c ↔ T.trip (f a) (f b) (f c)) := fun a ha b hb c hc h1 h2 h3 =>
    (Ytr a ha b hb c hc).symm.trans (ftr a (Ysub ha) b (Ysub hb) c (Ysub hc) h1 h2 h3)
  have finj' : Set.InjOn f Rs.leaves := finj.mono (coe_subset.mpr Ysub)
  -- the images of the blocks and their smallest subtrees
  let A : ℕ → Finset ℕ := fun x => ((range N).image (fun j => x * N + j)).image f
  have Asub : ∀ x ∈ R.leaves, A x ⊆ T.leaves := fun x hx a ha => by
    obtain ⟨b, hb, rfl⟩ := mem_image.mp ha
    obtain ⟨j, hj, rfl⟩ := mem_image.mp hb
    exact fmem _ (Ysub (Rsmem x hx j (mem_range.mp hj)))
  have Amem : ∀ x j, j < N → f (x * N + j) ∈ A x := fun x j hj =>
    mem_image_of_mem f (mem_image_of_mem _ (mem_range.mpr hj))
  have hV : ∀ x, ∃ V : BT, x ∈ R.leaves → Sub V T ∧ A x ⊆ V.leaves ∧
      ∀ L R', V = node L R' → (∃ a ∈ A x, a ∈ L.leaves) ∧ ∃ a ∈ A x, a ∈ R'.leaves := by
    intro x
    by_cases hx : x ∈ R.leaves
    · obtain ⟨V, h1, h2, h3⟩ := lca_exists T hT.1 (A x) ⟨_, Amem x 0 hN0⟩ (Asub x hx)
      exact ⟨V, fun _ => ⟨h1, h2, h3⟩⟩
    · exact ⟨leaf 0, fun h' => absurd h' hx⟩
  choose V hV using hV
  -- block triples
  have btrip : ∀ x ∈ R.leaves, ∀ i j l, i ≠ j → i < l → j < l → l ≤ h →
      Rs.trip (x * N + i) (x * N + j) (x * N + l) := by
    intro x hx i j l hij hil hjl hlh
    rw [hRs, trip_bind_same htop (bmem x i (by omega)) (bmem x j (by omega))
      (bmem x l (by omega)) hR hx]
    have := (trip_map (binj x) (by rw [cl]; simp; omega) (by rw [cl]; simp; omega)
      (by rw [cl]; simp; omega)).mpr (cat_trip h i j l hij hil hjl hlh)
    exact this
  -- the subtrees have height at least `h`
  have Vh : ∀ x ∈ R.leaves, h ≤ height (V x) := by
    intro x hx
    obtain ⟨hs, hA, -⟩ := hV x hx
    refine height_ge (V x) (hs.wf hT.1) h (fun j => f (x * N + j))
      (fun j hj => hA (Amem x j (by omega))) (fun i hi j hj e => ?_)
      (fun i j l hij hil hjl hlh => ?_)
    · have := finj' (Rsmem x hx i (by omega)) (Rsmem x hx j (by omega)) e
      omega
    · have t := (emb _ (Rsmem x hx i (by omega)) _ (Rsmem x hx j (by omega)) _
        (Rsmem x hx l (by omega)) (by omega) (by omega) (by omega)).mp
        (btrip x hx i j l hij hil hjl hlh)
      exact (hs.trip_iff hT.1 (hA (Amem x i (by omega))) (hA (Amem x j (by omega)))
        (hA (Amem x l (by omega)))).mp t
  -- the subtrees for different leaves of `R` are disjoint
  have notsub : ∀ x ∈ R.leaves, ∀ y ∈ R.leaves, x ≠ y → ¬ (V y).leaves ⊆ (V x).leaves := by
    intro x hx y hy hxy hsub
    obtain ⟨hsx, hAx, hmin⟩ := hV x hx
    obtain ⟨-, hAy, -⟩ := hV y hy
    have hq : f (y * N + 0) ∈ (V x).leaves := hsub (hAy (Amem y 0 hN0))
    have bad : ∀ i i', i < N → i' < N → ¬ T.trip (f (x * N + i)) (f (y * N + 0)) (f (x * N + i'))
        ∨ i = i' := by
      intro i i' hi hi'
      by_cases hii : i = i'
      · exact Or.inr hii
      left
      intro t
      have t' := (emb _ (Rsmem x hx i hi) _ (Rsmem y hy 0 hN0) _ (Rsmem x hx i' hi')
        (bne x y i 0 hxy hi hN0) (by omega) (bne y x 0 i' (Ne.symm hxy) hN0 hi')).mpr t
      exact Sub.not_trip_out (sub_bind hx) Rsw (bmem x i hi)
        (fun h' => hxy (by have := htop x _ h'; rw [blk_div hN0] at this; exact this.symm))
        (bmem x i' hi') t'
    cases hVx : V x with
    | leaf z =>
      have h0 := hAx (Amem x 0 hN0)
      have h1 := hAx (Amem x 1 (by omega))
      rw [hVx, leaves_leaf, mem_singleton] at h0 h1
      have := finj' (Rsmem x hx 0 hN0) (Rsmem x hx 1 (by omega)) (h0.trans h1.symm)
      omega
    | node L R' =>
      obtain ⟨⟨a, ha, haL⟩, ⟨a', ha', haR⟩⟩ := hmin L R' hVx
      obtain ⟨b, hb, rfl⟩ := mem_image.mp ha
      obtain ⟨i, hi, rfl⟩ := mem_image.mp hb
      obtain ⟨b', hb', rfl⟩ := mem_image.mp ha'
      obtain ⟨i', hi', rfl⟩ := mem_image.mp hb'
      rw [mem_range] at hi hi'
      have hw : (node L R').WF := hVx ▸ hsx.wf hT.1
      have hne : i ≠ i' := fun e => by
        subst e; exact disjoint_left.mp hw.2.2 haL haR
      rw [hVx, leaves_node, mem_union] at hq
      have hsx' : Sub (node L R') T := hVx ▸ hsx
      rcases hq with hq | hq
      · have t := trip_LLR (r := R') haL hq haR
        rw [← hsx'.trip_iff hT.1 (mem_union_left _ haL) (mem_union_left _ hq)
          (mem_union_right _ haR)] at t
        rcases bad i i' hi hi' with b1 | b1
        · exact b1 t
        · exact hne b1
      · have t := trip_RRL (l := L) haR hq haL
        rw [← hsx'.trip_iff hT.1 (mem_union_right _ haR) (mem_union_right _ hq)
          (mem_union_left _ haL)] at t
        rcases bad i' i hi' hi with b1 | b1
        · exact b1 t
        · exact hne b1.symm
  have Vdisj : ∀ x ∈ R.leaves, ∀ y ∈ R.leaves, x ≠ y → Disjoint (V x).leaves (V y).leaves := by
    intro x hx y hy hxy
    rcases sub_cases hT.1 (hV x hx).1 (hV y hy).1 with h1 | h1 | h1
    · exact absurd h1 (notsub y hy x hx (Ne.symm hxy))
    · exact absurd h1 (notsub x hx y hy hxy)
    · exact h1
  -- the representatives
  have hpsi : ∀ x, ∃ p, x ∈ R.leaves → p ∈ reps h T ∧ p ∈ (V x).leaves := by
    intro x
    by_cases hx : x ∈ R.leaves
    · obtain ⟨p, hp⟩ := reps_nonempty (V x) (Vh x hx)
      exact ⟨p, fun _ => ⟨reps_sub (hV x hx).1 hp, reps_subset _ hp⟩⟩
    · exact ⟨0, fun h' => absurd h' hx⟩
  choose psi hpsi using hpsi
  refine ⟨psi, fun x hx y hy e => ?_, fun x hx => (hpsi x hx).1, ?_⟩
  · by_contra hxy
    exact disjoint_left.mp (Vdisj x hx y hy hxy) (hpsi x hx).2 (e ▸ (hpsi y hy).2)
  · intro x hx y hy z hz hxy hxz hyz
    have e1 : Rs.trip (x * N + 0) (y * N + 0) (z * N + 0) ↔ R.trip x y z := by
      have := trip_bind_top (f := blk) (top := (· / N)) htop
        (a := x * N + 0) (b := y * N + 0) (c := z * N + 0)
        (by show _ ∈ (blk ((x * N + 0) / N)).leaves; rw [blk_div hN0]; exact bmem x 0 hN0)
        (by show _ ∈ (blk ((y * N + 0) / N)).leaves; rw [blk_div hN0]; exact bmem y 0 hN0)
        (by show _ ∈ (blk ((z * N + 0) / N)).leaves; rw [blk_div hN0]; exact bmem z 0 hN0)
        (by show (x * N + 0) / N ≠ (y * N + 0) / N; rw [blk_div hN0, blk_div hN0]; exact hxy)
        (by show (x * N + 0) / N ≠ (z * N + 0) / N; rw [blk_div hN0, blk_div hN0]; exact hxz)
        (by show (y * N + 0) / N ≠ (z * N + 0) / N; rw [blk_div hN0, blk_div hN0]; exact hyz) R
      rw [hRs, this]
      show R.trip ((x * N + 0) / N) ((y * N + 0) / N) ((z * N + 0) / N) ↔ _
      rw [blk_div hN0, blk_div hN0, blk_div hN0]
    rw [← e1, emb _ (Rsmem x hx 0 hN0) _ (Rsmem y hy 0 hN0) _ (Rsmem z hz 0 hN0)
      (bne x y 0 0 hxy hN0 hN0) (bne x z 0 0 hxz hN0 hN0) (bne y z 0 0 hyz hN0 hN0)]
    exact swap_all (hV x hx).1 (hV y hy).1 (hV z hz).1 hT.1 (Vdisj x hx y hy hxy)
      (Vdisj x hx z hz hxz) ((hV x hx).2.1 (Amem x 0 hN0)) (hpsi x hx).2
      ((hV y hy).2.1 (Amem y 0 hN0)) (hpsi y hy).2 ((hV z hz).2.1 (Amem z 0 hN0)) (hpsi z hz).2

/-- The vertices of height `h` of an `n`-universal tree induce a `⌊n/(h+1)⌋`-universal tree. -/
theorem key {n : ℕ} {T : BT} (hT : Univ n T) {h : ℕ} (hh : 1 ≤ h) (hhn : h + 1 ≤ n) :
    ∃ T' : BT, Univ (n / (h + 1)) T' ∧ T'.leaves.card = (reps h T).card := by
  set k := n / (h + 1) with hk
  have hk1 : 1 ≤ k := (Nat.le_div_iff_mul_le (by omega)).mpr (by omega)
  have hkn : k * (h + 1) ≤ n := Nat.div_mul_le_self n (h + 1)
  obtain ⟨cw, cl⟩ := cat_props (k - 1)
  obtain ⟨g0, -, gm0, -⟩ := lemma2 hT hh hkn (cat (k - 1)) cw
    (by rw [cl, card_range]; omega)
  have hne : (reps h T).Nonempty := ⟨_, gm0 0 (by rw [cl]; simp)⟩
  obtain ⟨T', w, lv, tr⟩ := restrict_exists hT.1 (reps_subset T) hne
  refine ⟨T', ⟨w, fun S hS hSc => ?_⟩, by rw [lv]⟩
  obtain ⟨g, ginj, gm, gtr⟩ := lemma2 hT hh hkn S hS hSc
  refine ⟨g, ginj, fun x hx => lv ▸ gm x hx, fun a ha b hb c hc h1 h2 h3 => ?_⟩
  rw [gtr a ha b hb c hc h1 h2 h3, tr _ (gm a ha) _ (gm b hb) _ (gm c hc)]

/-- **Lemma 2** in the form of the note: `N_h(T) ≥ u(⌊n/(h+1)⌋)` for `0 ≤ h ≤ n - 1`. -/
theorem lemma2_u {n : ℕ} {T : BT} (hT : Univ n T) {h : ℕ} (hhn : h + 1 ≤ n) :
    u (n / (h + 1)) ≤ (reps h T).card := by
  rcases Nat.eq_zero_or_pos h with rfl | hh
  · rw [Nat.div_one, reps_zero]
    exact Nat.sInf_le ⟨T, hT, rfl⟩
  · obtain ⟨T', hT', hc⟩ := key hT hh hhn
    rw [← hc]
    exact Nat.sInf_le ⟨T', hT', rfl⟩

/-! ### Theorem 1 -/

/-- `F(n)`, defined by the recursion (1): `F(0) = 0`, `F(n) = 1 + ∑_{s=2}^{n} F(⌊n/s⌋)`. -/
def F : ℕ → ℕ
  | 0 => 0
  | n + 1 => 1 + ∑ s ∈ (Icc 2 (n + 1)).attach, F ((n + 1) / s.1)
decreasing_by
  have := (mem_Icc.mp s.2).1
  exact Nat.div_lt_self (Nat.succ_pos n) (by omega)

lemma F_eq {n : ℕ} (hn : 1 ≤ n) : F n = 1 + ∑ s ∈ Icc 2 n, F (n / s) := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  rw [F]
  congr 1
  exact sum_attach (Icc 2 (m + 1)) (fun s => F ((m + 1) / s))

lemma sum_shift (g : ℕ → ℕ) (n : ℕ) : ∑ s ∈ Icc 2 n, g s = ∑ h ∈ Ico 1 n, g (h + 1) := by
  refine sum_nbij' (fun s => s - 1) (fun h => h + 1) ?_ ?_ ?_ ?_ ?_
  · intro s hs; simp only [mem_Icc, mem_Ico] at hs ⊢; omega
  · intro s hs; simp only [mem_Icc, mem_Ico] at hs ⊢; omega
  · intro s hs; simp only [mem_Icc] at hs; omega
  · intro s hs; simp only [mem_Ico] at hs; omega
  · intro s hs; simp only [mem_Icc] at hs; rw [Nat.sub_add_cancel (by omega)]

/-- The count of the proof of Theorem 1: `|T| ≥ 1 + ∑_{h=1}^{n-1} N_h(T)`. -/
lemma card_ge_sum {n : ℕ} {T : BT} (hT : T.WF) :
    1 + ∑ h ∈ Ico 1 n, (reps h T).card ≤ T.leaves.card := by
  rw [card_leaves_eq T hT (max n (height T + 1)) (by omega)]
  have := sum_le_sum_of_subset (f := fun h => (reps h T).card)
    (Ico_subset_Ico_right (le_max_left n (height T + 1)) : Ico 1 n ⊆ Ico 1 (max n (height T + 1)))
  omega

/-- **Theorem 1.** `u(n) ≥ 1 + ∑_{s=2}^{n} u(⌊n/s⌋)` for `n ≥ 1`. -/
theorem u_rec {n : ℕ} (hn : 1 ≤ n) : 1 + ∑ s ∈ Icc 2 n, u (n / s) ≤ u n := by
  obtain ⟨T, hT, hc⟩ := Nat.sInf_mem (Uset_nonempty hn)
  rw [show u n = T.leaves.card from hc.symm, sum_shift (fun s => u (n / s))]
  refine le_trans ?_ (card_ge_sum (n := n) hT.1)
  have := sum_le_sum (s := Ico 1 n) (f := fun h => u (n / (h + 1)))
    (g := fun h => (reps h T).card) (fun h hh => lemma2_u hT (by simp only [mem_Ico] at hh; omega))
  omega

/-- Every `n`-universal tree has at least `F(n)` leaves. -/
theorem F_le : ∀ n, 1 ≤ n → ∀ T : BT, Univ n T → F n ≤ T.leaves.card := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro hn T hT
    rw [F_eq hn, sum_shift (fun s => F (n / s))]
    refine le_trans ?_ (card_ge_sum (n := n) hT.1)
    have : ∑ h ∈ Ico 1 n, F (n / (h + 1)) ≤ ∑ h ∈ Ico 1 n, (reps h T).card := by
      refine sum_le_sum fun h hh => ?_
      simp only [mem_Ico] at hh
      obtain ⟨T', hT', hc⟩ := key hT hh.1 (by omega)
      rw [← hc]
      have hk1 : 1 ≤ n / (h + 1) := (Nat.le_div_iff_mul_le (by omega)).mpr (by omega)
      exact ih _ (Nat.div_lt_self (by omega) (by omega)) hk1 T' hT'
    omega

/-- **Theorem 1, second part.** `u(n) ≥ F(n)`. -/
theorem F_le_u (n : ℕ) : F n ≤ u n := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp [F]
  obtain ⟨T, hT, hc⟩ := Nat.sInf_mem (Uset_nonempty hn)
  rw [show u n = T.leaves.card from hc.symm]
  exact F_le n hn T hT

/-! ### `F` as the sum of the numbers of ordered factorizations -/

/-- `H(m)`, the number of ordered factorizations of `m` into factors at least 2
(`H(1) = 1`, the empty factorization; `H(0) = 0`). A factorization of `m ≥ 2` ends with a
factor `m / d ≥ 2`, so `H(m) = ∑_{d ∣ m, d < m} H(d)`. -/
def H (m : ℕ) : ℕ :=
  if m = 1 then 1 else ∑ d ∈ m.properDivisors.attach, H d.1
decreasing_by exact (Nat.mem_properDivisors.mp d.2).2

lemma H_eq {m : ℕ} (hm : 2 ≤ m) : H m = ∑ d ∈ m.properDivisors, H d := by
  rw [H, if_neg (by omega)]
  exact sum_attach m.properDivisors H

lemma H_one : H 1 = 1 := by rw [H, if_pos rfl]

/-- The double sum of the recursion: `∑_{s=2}^{n} ∑_{d ≤ n/s} H(d) = ∑_{m=2}^{n} H(m)`. -/
lemma double_sum (n : ℕ) :
    ∑ s ∈ Icc 2 n, ∑ d ∈ Icc 1 (n / s), H d = ∑ m ∈ Icc 2 n, H m := by
  rw [sum_congr rfl (fun m hm => H_eq (mem_Icc.mp hm).1), sum_sigma', sum_sigma']
  refine sum_nbij' (fun x => ⟨x.2 * x.1, x.2⟩) (fun x => ⟨x.1 / x.2, x.2⟩) ?_ ?_ ?_ ?_ ?_
  · rintro ⟨s, d⟩ hx
    simp only [mem_sigma, mem_Icc] at hx ⊢
    obtain ⟨⟨h1, h2⟩, h3, h4⟩ := hx
    have h5 : d * s ≤ n := (Nat.le_div_iff_mul_le (by omega)).mp h4
    have h6 : d * 2 ≤ d * s := Nat.mul_le_mul_left d h1
    refine ⟨⟨by omega, h5⟩, Nat.mem_properDivisors.mpr ⟨Dvd.intro s rfl, by omega⟩⟩
  · rintro ⟨m, d⟩ hx
    simp only [mem_sigma, mem_Icc] at hx ⊢
    obtain ⟨⟨h1, h2⟩, h3⟩ := hx
    obtain ⟨hd, hlt⟩ := Nat.mem_properDivisors.mp h3
    have hd0 : 0 < d := Nat.pos_of_dvd_of_pos hd (by omega)
    have e : d * (m / d) = m := Nat.mul_div_cancel' hd
    have q2 : 2 ≤ m / d := by
      by_contra hq
      interval_cases hq' : m / d <;> omega
    have q3 : m / d ≤ n := le_trans (Nat.div_le_self m d) h2
    refine ⟨⟨q2, q3⟩, hd0, (Nat.le_div_iff_mul_le (by omega)).mpr ?_⟩
    rw [e]; exact h2
  · rintro ⟨s, d⟩ hx
    simp only [mem_sigma, mem_Icc] at hx
    simp only [Nat.mul_div_cancel_left s (show 0 < d by omega)]
  · rintro ⟨m, d⟩ hx
    simp only [mem_sigma, mem_Icc] at hx
    obtain ⟨hd, -⟩ := Nat.mem_properDivisors.mp hx.2
    simp only [Nat.mul_div_cancel' hd]
  · rintro ⟨s, d⟩ _
    rfl

/-- `F(n) = ∑_{m=1}^{n} H(m)`, the number of ordered factorizations of the integers `1, …, n`. -/
theorem F_eq_sum_H : ∀ n, F n = ∑ m ∈ Icc 1 n, H m := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · simp [F]
    have e : Icc 1 n = insert 1 (Icc 2 n) := by
      ext x
      simp only [mem_insert, mem_Icc]
      omega
    rw [F_eq hn, e, sum_insert (by simp), H_one, ← double_sum n]
    congr 1
    refine sum_congr rfl fun s hs => ?_
    simp only [mem_Icc] at hs
    exact ih _ (Nat.div_lt_self hn (by omega))

/-- **Theorem 1** with `F` written as the sum of the numbers of ordered factorizations. -/
theorem sum_H_le_u (n : ℕ) : ∑ m ∈ Icc 1 n, H m ≤ u n := by
  rw [← F_eq_sum_H]
  exact F_le_u n

end OneCat

/-!
## The definition of induced binary subtrees

The note defines: `S` is an induced binary subtree of `T` if `S` is obtained from the smallest
subtree of `T` containing some set `A` of leaves by suppressing the vertices with one child. This
tree is `T.prune A`. Since the leaves of `S` carry labels, `S` is compared with `T.prune A` after
renaming its leaves by a bijection onto `A`, up to isomorphism of rooted trees with unordered
children (`Iso`). `induced_iff` shows that this is the same as `Emb S T`: rooted binary trees on
the same leaves are isomorphic if and only if they have the same rooted triples (`determ`).
-/

open Finset

namespace OneCat

open BT

/-- Isomorphism of rooted binary trees with the same leaf labels; the two children of a vertex
are not ordered. -/
inductive Iso : BT → BT → Prop
  | leaf (a : ℕ) : Iso (leaf a) (leaf a)
  | node {l r l' r' : BT} : Iso l l' → Iso r r' → Iso (node l r) (node l' r')
  | swap {l r l' r' : BT} : Iso l r' → Iso r l' → Iso (node l r) (node l' r')

/-- `S` is an induced binary subtree of `T` in the sense of the note: after renaming its leaves
by an injective map `f` into the leaves of `T`, it is isomorphic to the tree that `T` induces on
the image (the smallest subtree containing these leaves, with the vertices with one child
suppressed). -/
def Induced (S T : BT) : Prop :=
  ∃ f : ℕ → ℕ, Set.InjOn f S.leaves ∧ S.leaves.image f ⊆ T.leaves ∧
    ∃ P : BT, T.prune (S.leaves.image f) = some P ∧ Iso (S.map f) P

lemma iso_leaves {X Y : BT} (h : Iso X Y) : X.leaves = Y.leaves := by
  induction h with
  | leaf a => rfl
  | node _ _ ih1 ih2 => simp only [leaves_node, ih1, ih2]
  | swap _ _ ih1 ih2 => simp only [leaves_node, ih1, ih2, union_comm]

lemma trip_node_comm (l r : BT) (a b c : ℕ) : (node l r).trip a b c ↔ (node r l).trip a b c := by
  rw [trip_node, trip_node]
  tauto

lemma iso_trip {X Y : BT} (h : Iso X Y) (a b c : ℕ) : X.trip a b c ↔ Y.trip a b c := by
  induction h with
  | leaf a => exact Iff.rfl
  | node h1 h2 ih1 ih2 =>
    rw [trip_node, trip_node, ih1, ih2, iso_leaves h1, iso_leaves h2]
  | swap h1 h2 ih1 ih2 =>
    rw [trip_node_comm, trip_node, trip_node, ih1, ih2, iso_leaves h1, iso_leaves h2]

/-- The root splits of two trees with the same leaves and the same rooted triples agree. -/
lemma split_eq {l r l' r' : BT} (hX : (node l r).WF) (hY : (node l' r').WF)
    (hlv : (node l r).leaves = (node l' r').leaves)
    (htr : ∀ a ∈ (node l r).leaves, ∀ b ∈ (node l r).leaves, ∀ c ∈ (node l r).leaves,
      a ≠ b → a ≠ c → b ≠ c → ((node l r).trip a b c ↔ (node l' r').trip a b c))
    {x : ℕ} (hx : x ∈ l.leaves) (hx' : x ∈ l'.leaves) :
    l.leaves = l'.leaves ∧ r.leaves = r'.leaves := by
  have dX := hX.2.2
  have dY := hY.2.2
  have inX : ∀ u, u ∈ l.leaves ∨ u ∈ r.leaves → u ∈ (node l r).leaves := fun u hu => by
    rw [leaves_node, mem_union]; exact hu
  have toY : ∀ u, u ∈ l.leaves ∨ u ∈ r.leaves → u ∈ l'.leaves ∨ u ∈ r'.leaves := fun u hu => by
    have := inX u hu
    rw [hlv, leaves_node, mem_union] at this
    exact this
  have toX : ∀ u, u ∈ l'.leaves ∨ u ∈ r'.leaves → u ∈ l.leaves ∨ u ∈ r.leaves := fun u hu => by
    have : u ∈ (node l' r').leaves := by rw [leaves_node, mem_union]; exact hu
    rw [← hlv, leaves_node, mem_union] at this
    exact this
  -- the leaves of `r` lie in `r'`
  have rr : ∀ y ∈ r.leaves, y ∈ r'.leaves := by
    intro y hy
    rcases toY y (Or.inr hy) with hy' | hy'
    · exfalso
      obtain ⟨z, hz⟩ := leaves_nonempty r'
      have hxy : x ≠ y := fun e => disjoint_left.mp dX hx (e ▸ hy)
      have hxz : x ≠ z := fun e => disjoint_left.mp dY hx' (e ▸ hz)
      have hyz : y ≠ z := fun e => disjoint_left.mp dY hy' (e ▸ hz)
      have hzX := inX z (toX z (Or.inr hz))
      have t := (htr x (inX x (Or.inl hx)) y (inX y (Or.inr hy)) z hzX hxy hxz hyz).mpr
        (trip_LLR hx' hy' hz)
      exact not_trip_LR hx hy dX t
    · exact hy'
  -- the leaves of `l` lie in `l'`
  have ll : ∀ y ∈ l.leaves, y ∈ l'.leaves := by
    intro y hy
    by_cases hxy : x = y
    · exact hxy ▸ hx'
    rcases toY y (Or.inl hy) with hy' | hy'
    · exact hy'
    · exfalso
      obtain ⟨z, hz⟩ := leaves_nonempty r
      have hxz : x ≠ z := fun e => disjoint_left.mp dX hx (e ▸ hz)
      have hyz : y ≠ z := fun e => disjoint_left.mp dX hy (e ▸ hz)
      have t := (htr x (inX x (Or.inl hx)) y (inX y (Or.inl hy)) z (inX z (Or.inr hz))
        hxy hxz hyz).mp (trip_LLR hx hy hz)
      exact not_trip_LR hx' hy' dY t
  refine ⟨Subset.antisymm ll fun u hu => ?_, Subset.antisymm rr fun u hu => ?_⟩
  · rcases toX u (Or.inl hu) with h | h
    · exact h
    · exact absurd (rr u h) (disjoint_left.mp dY hu)
  · rcases toX u (Or.inr hu) with h | h
    · exact absurd (ll u h) (fun h' => disjoint_left.mp dY h' hu)
    · exact h

/-- Triples inside a part of the root split. -/
lemma trip_part {l r l' r' X X' : BT} (hX : (node l r).WF) (hY : (node l' r').WF)
    (hpart : X = l ∨ X = r) (hpart' : X' = l' ∨ X' = r') (he : X.leaves = X'.leaves)
    (htr : ∀ a ∈ (node l r).leaves, ∀ b ∈ (node l r).leaves, ∀ c ∈ (node l r).leaves,
      a ≠ b → a ≠ c → b ≠ c → ((node l r).trip a b c ↔ (node l' r').trip a b c)) :
    ∀ a ∈ X.leaves, ∀ b ∈ X.leaves, ∀ c ∈ X.leaves, a ≠ b → a ≠ c → b ≠ c →
      (X.trip a b c ↔ X'.trip a b c) := by
  intro a ha b hb c hc h1 h2 h3
  have sub : X.leaves ⊆ (node l r).leaves := by
    rcases hpart with rfl | rfl
    exacts [subset_union_left, subset_union_right]
  have eX : (node l r).trip a b c ↔ X.trip a b c := by
    rcases hpart with rfl | rfl
    · exact trip_LLL ha hb hc hX.2.2
    · exact trip_RRR ha hb hc hX.2.2
  have eY : (node l' r').trip a b c ↔ X'.trip a b c := by
    rw [he] at ha hb hc
    rcases hpart' with rfl | rfl
    · exact trip_LLL ha hb hc hY.2.2
    · exact trip_RRR ha hb hc hY.2.2
  rw [← eX, ← eY]
  exact htr a (sub ha) b (sub hb) c (sub hc) h1 h2 h3

/-- Rooted binary trees on the same leaves with the same rooted triples are isomorphic. -/
theorem determ : ∀ X : BT, X.WF → ∀ Y : BT, Y.WF → X.leaves = Y.leaves →
    (∀ a ∈ X.leaves, ∀ b ∈ X.leaves, ∀ c ∈ X.leaves, a ≠ b → a ≠ c → b ≠ c →
      (X.trip a b c ↔ Y.trip a b c)) → Iso X Y
  | leaf a, _, leaf b, _, hlv, _ => by
    simp only [leaves_leaf, singleton_inj] at hlv
    subst hlv
    exact Iso.leaf a
  | leaf a, _, node l' r', hY, hlv, _ => by
    exfalso
    obtain ⟨x, hx⟩ := leaves_nonempty l'
    obtain ⟨y, hy⟩ := leaves_nonempty r'
    have h1 : x ∈ (leaf a).leaves := by rw [hlv]; exact mem_union_left _ hx
    have h2 : y ∈ (leaf a).leaves := by rw [hlv]; exact mem_union_right _ hy
    simp only [leaves_leaf, mem_singleton] at h1 h2
    subst h1
    subst h2
    exact disjoint_left.mp hY.2.2 hx hy
  | node l r, hX, leaf b, _, hlv, _ => by
    exfalso
    obtain ⟨x, hx⟩ := leaves_nonempty l
    obtain ⟨y, hy⟩ := leaves_nonempty r
    have h1 : x ∈ (leaf b).leaves := by rw [← hlv]; exact mem_union_left _ hx
    have h2 : y ∈ (leaf b).leaves := by rw [← hlv]; exact mem_union_right _ hy
    simp only [leaves_leaf, mem_singleton] at h1 h2
    subst h1
    subst h2
    exact disjoint_left.mp hX.2.2 hx hy
  | node l r, hX, node l' r', hY, hlv, htr => by
    obtain ⟨x, hx⟩ := leaves_nonempty l
    have hxY : x ∈ (node l' r').leaves := by rw [← hlv]; exact mem_union_left _ hx
    rw [leaves_node, mem_union] at hxY
    rcases hxY with hx' | hx'
    · obtain ⟨e1, e2⟩ := split_eq hX hY hlv htr hx hx'
      exact Iso.node
        (determ l hX.1 l' hY.1 e1 (trip_part hX hY (Or.inl rfl) (Or.inl rfl) e1 htr))
        (determ r hX.2.1 r' hY.2.1 e2 (trip_part hX hY (Or.inr rfl) (Or.inr rfl) e2 htr))
    · have hY' : (node r' l').WF := ⟨hY.2.1, hY.1, hY.2.2.symm⟩
      have hlv' : (node l r).leaves = (node r' l').leaves := by
        rw [hlv, leaves_node, leaves_node, union_comm]
      have htr' : ∀ a ∈ (node l r).leaves, ∀ b ∈ (node l r).leaves, ∀ c ∈ (node l r).leaves,
          a ≠ b → a ≠ c → b ≠ c → ((node l r).trip a b c ↔ (node r' l').trip a b c) :=
        fun a ha b hb c hc h1 h2 h3 => (htr a ha b hb c hc h1 h2 h3).trans (trip_node_comm _ _ _ _ _)
      obtain ⟨e1, e2⟩ := split_eq hX hY' hlv' htr' hx hx'
      exact Iso.swap
        (determ l hX.1 r' hY.2.1 e1 (trip_part hX hY' (Or.inl rfl) (Or.inl rfl) e1 htr'))
        (determ r hX.2.1 l' hY.1 e2 (trip_part hX hY' (Or.inr rfl) (Or.inr rfl) e2 htr'))

/-- The definition of the note agrees with `Emb`. -/
theorem induced_iff {S T : BT} (hS : S.WF) (hT : T.WF) : Induced S T ↔ Emb S T := by
  constructor
  · rintro ⟨f, finj, fsub, P, hP, hiso⟩
    obtain ⟨-, Plv, Ptr⟩ := prune_some _ T P hT hP
    have Plv' : P.leaves = S.leaves.image f := by
      rw [Plv]; ext x; simp only [mem_filter]
      exact ⟨fun h => h.2, fun h => ⟨fsub h, h⟩⟩
    have mP : ∀ a ∈ S.leaves, f a ∈ P.leaves := fun a ha => by
      rw [Plv']; exact mem_image_of_mem f ha
    refine ⟨f, finj, fun a ha => fsub (mem_image_of_mem f ha), ?_⟩
    intro a ha b hb c hc _ _ _
    rw [← trip_map finj ha hb hc, iso_trip hiso, Ptr _ (mP a ha) _ (mP b hb) _ (mP c hc)]
  · rintro ⟨f, finj, fmem, ftr⟩
    set A := S.leaves.image f with hA
    have Asub : A ⊆ T.leaves := fun x hx => by
      obtain ⟨a, ha, rfl⟩ := mem_image.mp hx
      exact fmem a ha
    cases hP : T.prune A with
    | none =>
      obtain ⟨a, ha⟩ := leaves_nonempty S
      exact absurd (mem_image_of_mem f ha) (prune_none A T hP _ (fmem a ha))
    | some P =>
      obtain ⟨Pw, Plv, Ptr⟩ := prune_some A T P hT hP
      have Plv' : P.leaves = A := by
        rw [Plv]; ext x; simp only [mem_filter]
        exact ⟨fun h => h.2, fun h => ⟨Asub h, h⟩⟩
      refine ⟨f, finj, Asub, P, hP, determ _ (WF_map hS finj) P Pw
        (by rw [leaves_map, Plv']) ?_⟩
      intro p hp q hq r hr hpq hpr hqr
      rw [leaves_map] at hp hq hr
      obtain ⟨a, ha, rfl⟩ := mem_image.mp hp
      obtain ⟨b, hb, rfl⟩ := mem_image.mp hq
      obtain ⟨c, hc, rfl⟩ := mem_image.mp hr
      have mP : ∀ x ∈ S.leaves, f x ∈ P.leaves := fun x hx => by
        rw [Plv']; exact mem_image_of_mem f hx
      rw [trip_map finj ha hb hc, Ptr _ (mP a ha) _ (mP b hb) _ (mP c hc)]
      exact ftr a ha b hb c hc (fun e => hpq (e ▸ rfl)) (fun e => hpr (e ▸ rfl))
        (fun e => hqr (e ▸ rfl))

/-- `n`-universality in the sense of the note. -/
theorem univ_iff {n : ℕ} {T : BT} :
    Univ n T ↔ T.WF ∧ ∀ S : BT, S.WF → S.leaves.card = n → Induced S T :=
  ⟨fun h => ⟨h.1, fun S hS hc => (induced_iff hS h.1).mpr (h.2 S hS hc)⟩,
    fun h => ⟨h.1, fun S hS hc => (induced_iff hS h.1).mp (h.2 S hS hc)⟩⟩

/-- `u(n)` with the definition of the note. -/
theorem u_eq_induced (n : ℕ) : u n = sInf {m | ∃ T : BT, (T.WF ∧
    ∀ S : BT, S.WF → S.leaves.card = n → Induced S T) ∧ T.leaves.card = m} := by
  unfold u Uset
  congr 1
  ext m
  simp only [Set.mem_setOf_eq, univ_iff]

end OneCat

/-! ### Checks -/

#check @OneCat.lemma2
#check @OneCat.lemma2_u
#check @OneCat.u_rec
#check @OneCat.F_eq
#check @OneCat.F_le_u
#check @OneCat.F_eq_sum_H
#check @OneCat.sum_H_le_u
#check @OneCat.determ
#check @OneCat.induced_iff
#check @OneCat.univ_iff
#check @OneCat.u_eq_induced

#print axioms OneCat.lemma2_u
#print axioms OneCat.u_rec
#print axioms OneCat.F_le_u
#print axioms OneCat.F_eq_sum_H
#print axioms OneCat.sum_H_le_u
#print axioms OneCat.induced_iff
#print axioms OneCat.u_eq_induced
