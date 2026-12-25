import Mathlib.Analysis.SpecialFunctions.Log.Base
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Data.Nat.Lattice
import Mathlib.Algebra.Order.Group.Nat
import Mathlib.Data.Finset.Max
import Mathlib.Data.Fintype.Powerset
import Mathlib.Data.Set.Monotone

/-!
# Binary trees with leaves in `ℕ`, rooted triples and quartets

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

-- ===== Part: Lower =====

/-!
# The lower bound: a tree with `p_{r+1}` leaves whose agreement sets have at most `r+1` leaves

* Increasing and decreasing chains of a rooted tree, and the trees `R(a,d)` with `D(a,d)`
  leaves (Delannoy numbers) whose increasing chains have at most `a` steps and decreasing chains
  at most `d` steps.
* The tree `comb r`: the trees `R(r-j, j)`, `j = 0, …, r`, attached to a path.
-/

open Finset

namespace OneCat

open BT

/-! ### Chains of rooted trees -/

/-- An increasing chain (given by all its leaves): each leaf is separated from any two larger
ones. -/
def IncCh (X : BT) (C : Finset ℕ) : Prop :=
  C ⊆ X.leaves ∧ ∀ u ∈ C, ∀ v ∈ C, ∀ w ∈ C, v ≠ w → u < v → u < w → X.trip v w u

/-- A decreasing chain: each leaf is separated from any two smaller ones. -/
def DecCh (X : BT) (C : Finset ℕ) : Prop :=
  C ⊆ X.leaves ∧ ∀ u ∈ C, ∀ v ∈ C, ∀ w ∈ C, v ≠ w → v < u → w < u → X.trip v w u

/-- All increasing chains have at most `k` steps (`k + 1` leaves). -/
def IncB (X : BT) (k : ℕ) : Prop := ∀ C, IncCh X C → C.card ≤ k + 1

/-- All decreasing chains have at most `k` steps. -/
def DecB (X : BT) (k : ℕ) : Prop := ∀ C, DecCh X C → C.card ≤ k + 1

lemma IncCh.mono {X : BT} {C C' : Finset ℕ} (h : IncCh X C) (hs : C' ⊆ C) : IncCh X C' :=
  ⟨hs.trans h.1, fun u hu v hv w hw => h.2 u (hs hu) v (hs hv) w (hs hw)⟩

lemma DecCh.mono {X : BT} {C C' : Finset ℕ} (h : DecCh X C) (hs : C' ⊆ C) : DecCh X C' :=
  ⟨hs.trans h.1, fun u hu v hv w hw => h.2 u (hs hu) v (hs hv) w (hs hw)⟩

lemma IncCh.down {X R : BT} (hX : Sub X R) (hR : R.WF) {C : Finset ℕ} (h : IncCh R C)
    (hs : C ⊆ X.leaves) : IncCh X C :=
  ⟨hs, fun u hu v hv w hw h1 h2 h3 =>
    (hX.trip_iff hR (hs hv) (hs hw) (hs hu)).mp (h.2 u hu v hv w hw h1 h2 h3)⟩

lemma DecCh.down {X R : BT} (hX : Sub X R) (hR : R.WF) {C : Finset ℕ} (h : DecCh R C)
    (hs : C ⊆ X.leaves) : DecCh X C :=
  ⟨hs, fun u hu v hv w hw h1 h2 h3 =>
    (hX.trip_iff hR (hs hv) (hs hw) (hs hu)).mp (h.2 u hu v hv w hw h1 h2 h3)⟩

lemma incCh_of_T {X T : BT} (hX : Sub X T) (hT : T.WF) {C : Finset ℕ} (hC : C ⊆ X.leaves)
    (h : ∀ u ∈ C, ∀ v ∈ C, ∀ w ∈ C, v ≠ w → u < v → u < w → T.trip v w u) : IncCh X C :=
  ⟨hC, fun u hu v hv w hw h1 h2 h3 =>
    (hX.trip_iff hT (hC hv) (hC hw) (hC hu)).mp (h u hu v hv w hw h1 h2 h3)⟩

lemma decCh_of_T {X T : BT} (hX : Sub X T) (hT : T.WF) {C : Finset ℕ} (hC : C ⊆ X.leaves)
    (h : ∀ u ∈ C, ∀ v ∈ C, ∀ w ∈ C, v ≠ w → v < u → w < u → T.trip v w u) : DecCh X C :=
  ⟨hC, fun u hu v hv w hw h1 h2 h3 =>
    (hX.trip_iff hT (hC hv) (hC hw) (hC hu)).mp (h u hu v hv w hw h1 h2 h3)⟩

lemma IncB.leaf (a k : ℕ) : IncB (leaf a) k := fun C hC => by
  have := card_le_card hC.1; simp only [leaves_leaf, card_singleton] at this; omega

lemma DecB.leaf (a k : ℕ) : DecB (leaf a) k := fun C hC => by
  have := card_le_card hC.1; simp only [leaves_leaf, card_singleton] at this; omega

lemma two_sides {C P Q : Finset ℕ} (hC : ∀ v ∈ C, v ∈ P ∨ v ∈ Q)
    (hx : ∀ v ∈ C, ∀ w ∈ C, v ∈ P → w ∈ Q → False) : C ⊆ P ∨ C ⊆ Q := by
  by_cases h : ∃ v ∈ C, v ∈ P
  · obtain ⟨v, hv, hvP⟩ := h
    left; intro w hw
    rcases hC w hw with h' | h'
    · exact h'
    · exact (hx v hv w hw hvP h').elim
  · right; intro w hw
    rcases hC w hw with h' | h'
    · exact (h ⟨w, hw, h'⟩).elim
    · exact h'

/-! ### Combining three trees -/

lemma blockInc {A H M : BT} (hR : (node (node A H) M).WF)
    (hAM : ∀ x ∈ A.leaves, ∀ y ∈ M.leaves, x < y) (hMH : ∀ x ∈ M.leaves, ∀ y ∈ H.leaves, x < y)
    {k : ℕ} (hA : IncB A (k + 1)) (hM : IncB M k) (hH : IncB H k) :
    IncB (node (node A H) M) (k + 1) := by
  intro C hC
  have hw' := hR
  obtain ⟨⟨-, -, dAH⟩, -, dAHM⟩ := hw'
  have sA : Sub A (node (node A H) M) := Sub.left M (Sub.left H (Sub.refl A))
  have sH : Sub H (node (node A H) M) := Sub.left M (Sub.right A (Sub.refl H))
  have sM : Sub M (node (node A H) M) := Sub.right (node A H) (Sub.refl M)
  have sAH : Sub (node A H) (node (node A H) M) := Sub.left M (Sub.refl _)
  have hAH : ∀ x ∈ A.leaves, ∀ y ∈ H.leaves, x < y := fun x hx y hy => by
    obtain ⟨m, hm⟩ := leaves_nonempty M
    exact (hAM x hx m hm).trans (hMH m hm y hy)
  rcases C.eq_empty_or_nonempty with rfl | hne
  · simp
  obtain ⟨x, hx, hxle⟩ : ∃ x ∈ C, ∀ y ∈ C, x ≤ y :=
    ⟨C.min' hne, C.min'_mem hne, fun y hy => C.min'_le y hy⟩
  have hcard : C.card = (C.erase x).card + 1 := (card_erase_add_one hx).symm
  have hC' : IncCh _ (C.erase x) := hC.mono (erase_subset _ _)
  have gt : ∀ v ∈ C.erase x, x < v := fun v hv =>
    lt_of_le_of_ne (hxle v (mem_of_mem_erase hv)) (ne_of_mem_erase hv).symm
  have tr : ∀ v ∈ C.erase x, ∀ w ∈ C.erase x, v ≠ w → (node (node A H) M).trip v w x :=
    fun v hv w hw hvw =>
      hC.2 x hx v (mem_of_mem_erase hv) w (mem_of_mem_erase hw) hvw (gt v hv) (gt w hw)
  have mem : ∀ v ∈ C, v ∈ A.leaves ∨ v ∈ H.leaves ∨ v ∈ M.leaves := fun v hv => by
    have := hC.1 hv; simp only [leaves_node, mem_union] at this; tauto
  have ins : ∀ X : BT, x ∈ X.leaves → C.erase x ⊆ X.leaves → C ⊆ X.leaves := fun X h1 h2 => by
    rw [← insert_erase hx]; exact insert_subset h1 h2
  rcases mem x hx with hxA | hxH | hxM
  · have hxAH : x ∈ (node A H).leaves := by simp [hxA]
    have c1 : C.erase x ⊆ M.leaves ∨ C.erase x ⊆ (node A H).leaves := by
      apply two_sides
      · intro v hv; have := mem v (mem_of_mem_erase hv)
        simp only [leaves_node, mem_union]; tauto
      · intro v hv w hw hvM hwAH
        have hvAH : v ∉ (node A H).leaves := disjoint_right.mp dAHM hvM
        have hne : v ≠ w := by rintro rfl; exact hvAH hwAH
        exact sAH.not_trip_out hR hwAH hvAH hxAH (trip_symm (tr v hv w hw hne))
    rcases c1 with c1 | c1
    · have := hM _ (hC'.down sM hR c1); omega
    · have c2 : C.erase x ⊆ A.leaves ∨ C.erase x ⊆ H.leaves := by
        apply two_sides
        · intro v hv; have := c1 hv; simpa only [leaves_node, mem_union] using this
        · intro v hv w hw hvA hwH
          have hwA : w ∉ A.leaves := disjoint_right.mp dAH hwH
          have hne : v ≠ w := by rintro rfl; exact hwA hvA
          exact sA.not_trip_out hR hvA hwA hxA (tr v hv w hw hne)
      rcases c2 with c2 | c2
      · have := hA _ (hC.down sA hR (ins A hxA c2)); omega
      · have := hH _ (hC'.down sH hR c2); omega
  · have hsub : C ⊆ H.leaves := by
      intro v hv
      by_cases hvx : v = x
      · exact hvx ▸ hxH
      · have hlt : x < v := gt v (mem_erase.mpr ⟨hvx, hv⟩)
        rcases mem v hv with h | h | h
        · exact absurd (hAH v h x hxH) (by omega)
        · exact h
        · exact absurd (hMH v h x hxH) (by omega)
    have := hH _ (hC.down sH hR hsub); omega
  · have c1 : C.erase x ⊆ M.leaves ∨ C.erase x ⊆ H.leaves := by
      apply two_sides
      · intro v hv
        rcases mem v (mem_of_mem_erase hv) with h | h | h
        · exact absurd (hAM v h x hxM) (by have := gt v hv; omega)
        · exact Or.inr h
        · exact Or.inl h
      · intro v hv w hw hvM hwH
        have hwM : w ∉ M.leaves := disjoint_left.mp (disjoint_union_left.mp dAHM).2 hwH
        have hne : v ≠ w := by rintro rfl; exact hwM hvM
        exact sM.not_trip_out hR hvM hwM hxM (tr v hv w hw hne)
    rcases c1 with c1 | c1
    · have := hM _ (hC.down sM hR (ins M hxM c1)); omega
    · have := hH _ (hC'.down sH hR c1); omega

lemma blockDec {A H M : BT} (hR : (node (node A H) M).WF)
    (hAM : ∀ x ∈ A.leaves, ∀ y ∈ M.leaves, x < y) (hMH : ∀ x ∈ M.leaves, ∀ y ∈ H.leaves, x < y)
    {k : ℕ} (hA : DecB A k) (hM : DecB M k) (hH : DecB H (k + 1)) :
    DecB (node (node A H) M) (k + 1) := by
  intro C hC
  have hw' := hR
  obtain ⟨⟨-, -, dAH⟩, -, dAHM⟩ := hw'
  have sA : Sub A (node (node A H) M) := Sub.left M (Sub.left H (Sub.refl A))
  have sH : Sub H (node (node A H) M) := Sub.left M (Sub.right A (Sub.refl H))
  have sM : Sub M (node (node A H) M) := Sub.right (node A H) (Sub.refl M)
  have sAH : Sub (node A H) (node (node A H) M) := Sub.left M (Sub.refl _)
  have hAH : ∀ x ∈ A.leaves, ∀ y ∈ H.leaves, x < y := fun x hx y hy => by
    obtain ⟨m, hm⟩ := leaves_nonempty M
    exact (hAM x hx m hm).trans (hMH m hm y hy)
  rcases C.eq_empty_or_nonempty with rfl | hne
  · simp
  obtain ⟨x, hx, hxle⟩ : ∃ x ∈ C, ∀ y ∈ C, y ≤ x :=
    ⟨C.max' hne, C.max'_mem hne, fun y hy => C.le_max' y hy⟩
  have hcard : C.card = (C.erase x).card + 1 := (card_erase_add_one hx).symm
  have hC' : DecCh _ (C.erase x) := hC.mono (erase_subset _ _)
  have lt : ∀ v ∈ C.erase x, v < x := fun v hv =>
    lt_of_le_of_ne (hxle v (mem_of_mem_erase hv)) (ne_of_mem_erase hv)
  have tr : ∀ v ∈ C.erase x, ∀ w ∈ C.erase x, v ≠ w → (node (node A H) M).trip v w x :=
    fun v hv w hw hvw =>
      hC.2 x hx v (mem_of_mem_erase hv) w (mem_of_mem_erase hw) hvw (lt v hv) (lt w hw)
  have mem : ∀ v ∈ C, v ∈ A.leaves ∨ v ∈ H.leaves ∨ v ∈ M.leaves := fun v hv => by
    have := hC.1 hv; simp only [leaves_node, mem_union] at this; tauto
  have ins : ∀ X : BT, x ∈ X.leaves → C.erase x ⊆ X.leaves → C ⊆ X.leaves := fun X h1 h2 => by
    rw [← insert_erase hx]; exact insert_subset h1 h2
  rcases mem x hx with hxA | hxH | hxM
  · have hsub : C ⊆ A.leaves := by
      intro v hv
      by_cases hvx : v = x
      · exact hvx ▸ hxA
      · have hlt : v < x := lt v (mem_erase.mpr ⟨hvx, hv⟩)
        rcases mem v hv with h | h | h
        · exact h
        · exact absurd (hAH x hxA v h) (by omega)
        · exact absurd (hAM x hxA v h) (by omega)
    have := hA _ (hC.down sA hR hsub); omega
  · have hxAH : x ∈ (node A H).leaves := by simp [hxH]
    have c1 : C.erase x ⊆ M.leaves ∨ C.erase x ⊆ (node A H).leaves := by
      apply two_sides
      · intro v hv; have := mem v (mem_of_mem_erase hv)
        simp only [leaves_node, mem_union]; tauto
      · intro v hv w hw hvM hwAH
        have hvAH : v ∉ (node A H).leaves := disjoint_right.mp dAHM hvM
        have hne : v ≠ w := by rintro rfl; exact hvAH hwAH
        exact sAH.not_trip_out hR hwAH hvAH hxAH (trip_symm (tr v hv w hw hne))
    rcases c1 with c1 | c1
    · have := hM _ (hC'.down sM hR c1); omega
    · have c2 : C.erase x ⊆ H.leaves ∨ C.erase x ⊆ A.leaves := by
        apply two_sides
        · intro v hv; have := c1 hv; simp only [leaves_node, mem_union] at this; tauto
        · intro v hv w hw hvH hwA
          have hwH : w ∉ H.leaves := disjoint_left.mp dAH hwA
          have hne : v ≠ w := by rintro rfl; exact hwH hvH
          exact sH.not_trip_out hR hvH hwH hxH (tr v hv w hw hne)
      rcases c2 with c2 | c2
      · have := hH _ (hC.down sH hR (ins H hxH c2)); omega
      · have := hA _ (hC'.down sA hR c2); omega
  · have c1 : C.erase x ⊆ M.leaves ∨ C.erase x ⊆ A.leaves := by
      apply two_sides
      · intro v hv
        rcases mem v (mem_of_mem_erase hv) with h | h | h
        · exact Or.inr h
        · exact absurd (hMH x hxM v h) (by have := lt v hv; omega)
        · exact Or.inl h
      · intro v hv w hw hvM hwA
        have hwM : w ∉ M.leaves := disjoint_left.mp (disjoint_union_left.mp dAHM).1 hwA
        have hne : v ≠ w := by rintro rfl; exact hwM hvM
        exact sM.not_trip_out hR hvM hwM hxM (tr v hv w hw hne)
    rcases c1 with c1 | c1
    · have := hM _ (hC.down sM hR (ins M hxM c1)); omega
    · have := hA _ (hC'.down sA hR c1); omega

/-! ### Delannoy numbers and the trees `R(a,d)` -/

/-- One row of the Delannoy numbers, from the previous row `f`. -/
def Drow (f : ℕ → ℕ) : ℕ → ℕ
  | 0 => 1
  | d + 1 => Drow f d + f (d + 1) + f d

/-- The Delannoy numbers `D(a,d)`. -/
def D : ℕ → ℕ → ℕ
  | 0, _ => 1
  | a + 1, d => Drow (D a) d

lemma D_zero_left (d : ℕ) : D 0 d = 1 := rfl
lemma D_zero_right (a : ℕ) : D a 0 = 1 := by cases a <;> rfl
lemma D_succ (a d : ℕ) : D (a + 1) (d + 1) = D (a + 1) d + D a (d + 1) + D a d := rfl

lemma D_le : ∀ a d : ℕ, D a d ≤ 3 ^ (a + d)
  | 0, d => (D_zero_left d).le.trans (Nat.one_le_pow _ _ (by norm_num))
  | a + 1, 0 => (D_zero_right (a + 1)).le.trans (Nat.one_le_pow _ _ (by norm_num))
  | a + 1, d + 1 => by
    rw [D_succ]
    have h1 := D_le (a + 1) d
    have h2 := D_le a (d + 1)
    have h3 := D_le a d
    have e1 : a + 1 + d = a + d + 1 := by ring
    have e2 : a + (d + 1) = a + d + 1 := by ring
    have e3 : a + 1 + (d + 1) = a + d + 2 := by ring
    rw [e1] at h1; rw [e2] at h2; rw [e3]
    have : 3 ^ (a + d) ≤ 3 ^ (a + d + 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
    rw [pow_succ 3 (a + d + 1)]
    omega

/-- One row of the trees `R(a+1, ·)`, from the trees `Ra = R(a, ·)`; the second argument is the
smallest leaf. -/
def Rrow (Ra : ℕ → ℕ → BT) (a : ℕ) : ℕ → ℕ → BT
  | 0, o => leaf o
  | d + 1, o => node (node (Rrow Ra a d o) (Ra (d + 1) (o + D (a + 1) d + D a d)))
      (Ra d (o + D (a + 1) d))

/-- The tree `R(a,d)` with the leaves `o, o+1, …, o + D(a,d) - 1`:
`R(a+1,d+1) = ((A, H), M)` with `A = R(a+1,d)`, `M = R(a,d)`, `H = R(a,d+1)`, the leaves of `A`
smaller than those of `M`, and these smaller than those of `H`. -/
def Rt : ℕ → ℕ → ℕ → BT
  | 0, _, o => leaf o
  | a + 1, d, o => Rrow (Rt a) a d o

lemma Rt_zero_left (d o : ℕ) : Rt 0 d o = leaf o := rfl
lemma Rt_zero_right (a o : ℕ) : Rt a 0 o = leaf o := by cases a <;> rfl
lemma Rt_succ (a d o : ℕ) : Rt (a + 1) (d + 1) o =
    node (node (Rt (a + 1) d o) (Rt a (d + 1) (o + D (a + 1) d + D a d)))
      (Rt a d (o + D (a + 1) d)) := rfl

lemma Rt_props : ∀ (a d o : ℕ), (Rt a d o).WF ∧ (Rt a d o).leaves = Ico o (o + D a d) ∧
    IncB (Rt a d o) a ∧ DecB (Rt a d o) d
  | 0, d, o => by
    rw [Rt_zero_left, D_zero_left]
    exact ⟨trivial, by ext x; simp <;> omega, IncB.leaf _ _, DecB.leaf _ _⟩
  | a + 1, 0, o => by
    rw [Rt_zero_right, D_zero_right]
    exact ⟨trivial, by ext x; simp <;> omega, IncB.leaf _ _, DecB.leaf _ _⟩
  | a + 1, d + 1, o => by
    rw [Rt_succ]
    obtain ⟨wA, lA, iA, dA⟩ := Rt_props (a + 1) d o
    obtain ⟨wH, lH, iH, dH⟩ := Rt_props a (d + 1) (o + D (a + 1) d + D a d)
    obtain ⟨wM, lM, iM, dM⟩ := Rt_props a d (o + D (a + 1) d)
    have hw : (node (node (Rt (a + 1) d o) (Rt a (d + 1) (o + D (a + 1) d + D a d)))
        (Rt a d (o + D (a + 1) d))).WF := by
      refine ⟨⟨wA, wH, ?_⟩, wM, ?_⟩
      · rw [lA, lH]; exact disjoint_left.mpr (by intro x; simp only [mem_Ico]; omega)
      · rw [leaves_node, lA, lH, lM]
        exact disjoint_left.mpr (by intro x; simp only [mem_union, mem_Ico]; omega)
    have hAM : ∀ x ∈ (Rt (a + 1) d o).leaves, ∀ y ∈ (Rt a d (o + D (a + 1) d)).leaves, x < y := by
      intro x hx y hy; rw [lA] at hx; rw [lM] at hy; simp only [mem_Ico] at hx hy; omega
    have hMH : ∀ x ∈ (Rt a d (o + D (a + 1) d)).leaves,
        ∀ y ∈ (Rt a (d + 1) (o + D (a + 1) d + D a d)).leaves, x < y := by
      intro x hx y hy; rw [lM] at hx; rw [lH] at hy; simp only [mem_Ico] at hx hy; omega
    refine ⟨hw, ?_, blockInc hw hAM hMH iA iM iH, blockDec hw hAM hMH dA dM dH⟩
    rw [leaves_node, leaves_node, lA, lH, lM, D_succ]
    ext x; simp only [mem_union, mem_Ico]; omega

/-! ### Splitting a rooted tree between two leaves -/

lemma split_exists : ∀ (X : BT), X.WF → ∀ {x y : ℕ}, x ∈ X.leaves → y ∈ X.leaves → x ≠ y →
    ∃ V1 V2, Sub (node V1 V2) X ∧
      ((x ∈ V1.leaves ∧ y ∈ V2.leaves) ∨ (x ∈ V2.leaves ∧ y ∈ V1.leaves))
  | leaf a, _, x, y, hx, hy, hxy => by
    simp only [leaves_leaf, mem_singleton] at hx hy
    exact absurd (hx.trans hy.symm) hxy
  | node l r, ⟨hl, hr, _⟩, x, y, hx, hy, hxy => by
    simp only [leaves_node, mem_union] at hx hy
    rcases hx with hx | hx <;> rcases hy with hy | hy
    · obtain ⟨V1, V2, hs, h⟩ := split_exists l hl hx hy hxy
      exact ⟨V1, V2, Sub.left r hs, h⟩
    · exact ⟨l, r, Sub.refl _, Or.inl ⟨hx, hy⟩⟩
    · exact ⟨l, r, Sub.refl _, Or.inr ⟨hx, hy⟩⟩
    · obtain ⟨V1, V2, hs, h⟩ := split_exists r hr hx hy hxy
      exact ⟨V1, V2, Sub.right l hs, h⟩

/-! ### Agreement sets inside one pendant subtree -/

/-- An agreement set of `T` inside a subtree `X` whose increasing chains have at most `ka`
steps and decreasing chains at most `kd` steps has at most `ka + kd + 1` leaves. -/
lemma within {T X : BT} (hT : T.WF) (hX : Sub X T) {ka kd : ℕ} (hia : IncB X ka)
    (hid : DecB X kd) {S : Finset ℕ} (hS : S ⊆ X.leaves) (hag : AgS T S) :
    S.card ≤ ka + kd + 1 := by
  by_cases h1 : S.card ≤ 1
  · omega
  have hne : S.Nonempty := card_pos.mp (by omega)
  have hlt : S.min' hne < S.max' hne := min'_lt_max'_of_card S (by omega)
  obtain ⟨c1, m1, lo, hc1⟩ : ∃ c1 ∈ S, (∀ y ∈ S, c1 ≤ y) ∧ c1 = S.min' hne :=
    ⟨S.min' hne, min'_mem S hne, fun y hy => min'_le S y hy, rfl⟩
  obtain ⟨cs, ms, hi, hcs⟩ : ∃ cs ∈ S, (∀ y ∈ S, y ≤ cs) ∧ cs = S.max' hne :=
    ⟨S.max' hne, max'_mem S hne, fun y hy => le_max' S y hy, rfl⟩
  rw [← hc1, ← hcs] at hlt
  have hXw : X.WF := hX.wf hT
  have hTS : ∀ y ∈ S, y ∈ T.leaves := fun y hy => hX.leaves_subset (hS hy)
  have AG := agree_of_agS hT hag
  obtain ⟨V1, V2, hV, hsplit⟩ := split_exists X hXw (hS m1) (hS ms) (ne_of_lt hlt)
  have sV : Sub (node V1 V2) T := hV.trans hX
  have hVw : (node V1 V2).WF := sV.wf hT
  have key : ∀ P Q : BT, Sub P T → Sub Q T → Disjoint P.leaves Q.leaves →
      (∀ u, u ∈ (node V1 V2).leaves ↔ u ∈ P.leaves ∨ u ∈ Q.leaves) →
      c1 ∈ P.leaves → cs ∈ Q.leaves → S.card ≤ ka + kd + 1 := by
    intro P Q sP sQ dPQ hPQ hc1P hcsQ
    have nPQ : ∀ u ∈ P.leaves, u ∉ Q.leaves := fun u hu hu' => disjoint_left.mp dPQ hu hu'
    have nVP : ∀ u, u ∉ (node V1 V2).leaves → u ∉ P.leaves := fun u hu hu' =>
      hu ((hPQ u).mpr (Or.inl hu'))
    have nVQ : ∀ u, u ∉ (node V1 V2).leaves → u ∉ Q.leaves := fun u hu hu' =>
      hu ((hPQ u).mpr (Or.inr hu'))
    have hc1V : c1 ∈ (node V1 V2).leaves := (hPQ c1).mpr (Or.inl hc1P)
    have hcsV : cs ∈ (node V1 V2).leaves := (hPQ cs).mpr (Or.inr hcsQ)
    have hcsP : cs ∉ P.leaves := fun h => nPQ cs h hcsQ
    have hc1Q : c1 ∉ Q.leaves := nPQ c1 hc1P
    set S1 := S.filter (· ∈ P.leaves) with hS1
    set S2 := S.filter (· ∈ Q.leaves) with hS2
    set Z := S.filter (· ∉ (node V1 V2).leaves) with hZ
    have hcover : S ⊆ S1 ∪ S2 ∪ Z := by
      intro y hy; simp only [hS1, hS2, hZ, mem_union, mem_filter]
      by_cases h : y ∈ (node V1 V2).leaves
      · rcases (hPQ y).mp h with h' | h'
        · exact Or.inl (Or.inl ⟨hy, h'⟩)
        · exact Or.inl (Or.inr ⟨hy, h'⟩)
      · exact Or.inr ⟨hy, h⟩
    have hcard : S.card ≤ S1.card + S2.card + Z.card := by
      have a1 := card_le_card hcover
      have a2 := card_union_le (S1 ∪ S2) Z
      have a3 := card_union_le S1 S2
      omega
    have F2 : Z.card ≤ 1 := by
      rw [card_le_one]
      intro z hz z' hz'
      simp only [hZ, mem_filter] at hz hz'
      by_contra hzz
      have hz1 : z ≠ c1 := by rintro rfl; exact hz.2 hc1V
      have hzs : z ≠ cs := by rintro rfl; exact hz.2 hcsV
      have hz'1 : z' ≠ c1 := by rintro rfl; exact hz'.2 hc1V
      have hz's : z' ≠ cs := by rintro rfl; exact hz'.2 hcsV
      have q : T.Qt z z' c1 cs := Or.inr ⟨sV.trip_out hT hc1V hcsV (hTS z hz.1) hz.2,
        sV.trip_out hT hc1V hcsV (hTS z' hz'.1) hz'.2⟩
      rcases agS_pair hT hag hz.1 hz'.1 m1 ms hzz hz1 hzs hz'1 hz's (ne_of_lt hlt) q with
        ⟨h, -⟩ | ⟨-, -, h, -⟩
      · have := lo z hz.1; omega
      · have := hi z hz.1; omega
    have F4 : ∀ z ∈ Z, ∀ u ∈ S1, u < z := by
      intro z hz u hu
      simp only [hZ, hS1, mem_filter] at hz hu
      have hz1 : z ≠ c1 := by rintro rfl; exact hz.2 hc1V
      by_cases hu1 : u = c1
      · subst hu1; exact lt_of_le_of_ne (lo z hz.1) (Ne.symm hz1)
      · have hus : u ≠ cs := by rintro rfl; exact hcsP hu.2
        have hzs : z ≠ cs := by rintro rfl; exact hz.2 hcsV
        have hzu : z ≠ u := by rintro rfl; exact hz.2 ((hPQ z).mpr (Or.inl hu.2))
        have q : T.Qt c1 u z cs := Or.inl ⟨sP.trip_out hT hc1P hu.2 (hTS z hz.1) (nVP z hz.2),
          sP.trip_out hT hc1P hu.2 (hTS cs ms) hcsP⟩
        rcases agS_pair hT hag m1 hu.1 hz.1 ms (Ne.symm hu1) (Ne.symm hz1) (ne_of_lt hlt)
          (Ne.symm hzu) hus hzs q with ⟨-, -, h, -⟩ | ⟨h, -⟩
        · exact h
        · have := lo z hz.1; omega
    have F5 : ∀ z ∈ Z, ∀ w ∈ S2, z < w := by
      intro z hz w hw
      simp only [hZ, hS2, mem_filter] at hz hw
      have hzs : z ≠ cs := by rintro rfl; exact hz.2 hcsV
      by_cases hws : w = cs
      · subst hws; exact lt_of_le_of_ne (hi z hz.1) hzs
      · have hw1 : w ≠ c1 := by rintro rfl; exact hc1Q hw.2
        have hz1 : z ≠ c1 := by rintro rfl; exact hz.2 hc1V
        have hzw : z ≠ w := by rintro rfl; exact hz.2 ((hPQ z).mpr (Or.inr hw.2))
        have q : T.Qt w cs c1 z := Or.inl ⟨sQ.trip_out hT hw.2 hcsQ (hTS c1 m1) hc1Q,
          sQ.trip_out hT hw.2 hcsQ (hTS z hz.1) (nVQ z hz.2)⟩
        rcases agS_pair hT hag hw.1 ms m1 hz.1 hws hw1 (Ne.symm hzw) (ne_of_lt hlt).symm hzs.symm
          hz1.symm q with ⟨h, -⟩ | ⟨-, -, h, -⟩
        · have := lo w hw.1; omega
        · exact h
    have F6 : ∀ u ∈ S1, ∀ v ∈ S1, ∀ w ∈ S1, v ≠ w → v < u → w < u → T.trip v w u := by
      intro u hu v hv w hw hvw h1 h2
      simp only [hS1, mem_filter] at hu hv hw
      have hus : u ≠ cs := by rintro rfl; exact hcsP hu.2
      have hu_cs : u < cs := lt_of_le_of_ne (hi u hu.1) hus
      have q := (AG v hv.1 w hw.1 u hu.1 cs ms hvw (by omega) (by omega) (by omega) (by omega)
        hus).mp (Or.inl ⟨h1, by omega, h2, by omega⟩)
      rcases q with ⟨t, -⟩ | ⟨t, -⟩
      · exact t
      · exact (sP.not_trip_out hT hu.2 hcsP hv.2 t).elim
    have F7 : ∀ u ∈ S2, ∀ v ∈ S2, ∀ w ∈ S2, v ≠ w → u < v → u < w → T.trip v w u := by
      intro u hu v hv w hw hvw h1 h2
      simp only [hS2, mem_filter] at hu hv hw
      have hu1 : u ≠ c1 := by rintro rfl; exact hc1Q hu.2
      have h1u : c1 < u := lt_of_le_of_ne (lo u hu.1) (Ne.symm hu1)
      have q := (AG c1 m1 u hu.1 v hv.1 w hw.1 (Ne.symm hu1) (by omega) (by omega) (by omega)
        (by omega) hvw).mp (Or.inl ⟨by omega, by omega, h1, h2⟩)
      rcases Qt_swap q with ⟨-, t⟩ | ⟨t, -⟩
      · exact t
      · exact (sQ.not_trip_out hT hu.2 hc1Q hv.2 (trip_symm t)).elim
    have S1X : S1 ⊆ X.leaves := (filter_subset _ _).trans hS
    have S2X : S2 ⊆ X.leaves := (filter_subset _ _).trans hS
    rcases Z.eq_empty_or_nonempty with hZe | ⟨z, hz⟩
    · -- no leaf outside `V`: put `c1` in front of `S2`
      have hc1S2 : c1 ∉ S2 := by simp only [hS2, mem_filter]; exact fun h => hc1Q h.2
      have C2 : IncCh X (insert c1 S2) := by
        refine incCh_of_T hX hT (insert_subset (hS m1) S2X) ?_
        intro u hu v hv w hw hvw h1 h2
        rw [mem_insert] at hu hv hw
        have hv' : v ∈ S2 := by
          rcases hv with rfl | hv
          · rcases hu with rfl | hu
            · omega
            · have := lo u (mem_filter.mp hu).1; omega
          · exact hv
        have hw' : w ∈ S2 := by
          rcases hw with rfl | hw
          · rcases hu with rfl | hu
            · omega
            · have := lo u (mem_filter.mp hu).1; omega
          · exact hw
        rcases hu with rfl | hu
        · exact sQ.trip_out hT (mem_filter.mp hv').2 (mem_filter.mp hw').2 (hTS u m1) hc1Q
        · exact F7 u hu v hv' w hw' hvw h1 h2
      have b2 := hia _ C2
      rw [card_insert_of_notMem hc1S2] at b2
      have b1 := hid S1 (decCh_of_T hX hT S1X F6)
      rw [hZe, card_empty] at hcard
      omega
    · have hz' := mem_filter.mp hz
      have hzS2 : z ∉ S2 := by
        simp only [hS2, mem_filter]; exact fun h => nVQ z hz'.2 h.2
      have hzS1 : z ∉ S1 := by
        simp only [hS1, mem_filter]; exact fun h => nVP z hz'.2 h.2
      have C2 : IncCh X (insert z S2) := by
        refine incCh_of_T hX hT (insert_subset (hS hz'.1) S2X) ?_
        intro u hu v hv w hw hvw h1 h2
        rw [mem_insert] at hu hv hw
        have hv' : v ∈ S2 := by
          rcases hv with rfl | hv
          · rcases hu with rfl | hu
            · omega
            · have := F5 v hz u hu; omega
          · exact hv
        have hw' : w ∈ S2 := by
          rcases hw with rfl | hw
          · rcases hu with rfl | hu
            · omega
            · have := F5 w hz u hu; omega
          · exact hw
        rcases hu with rfl | hu
        · exact sQ.trip_out hT (mem_filter.mp hv').2 (mem_filter.mp hw').2 (hTS u hz'.1)
            (nVQ u hz'.2)
        · exact F7 u hu v hv' w hw' hvw h1 h2
      have C1 : DecCh X (insert z S1) := by
        refine decCh_of_T hX hT (insert_subset (hS hz'.1) S1X) ?_
        intro u hu v hv w hw hvw h1 h2
        rw [mem_insert] at hu hv hw
        have hv' : v ∈ S1 := by
          rcases hv with rfl | hv
          · rcases hu with rfl | hu
            · omega
            · have := F4 v hz u hu; omega
          · exact hv
        have hw' : w ∈ S1 := by
          rcases hw with rfl | hw
          · rcases hu with rfl | hu
            · omega
            · have := F4 w hz u hu; omega
          · exact hw
        rcases hu with rfl | hu
        · exact sP.trip_out hT (mem_filter.mp hv').2 (mem_filter.mp hw').2 (hTS u hz'.1)
            (nVP u hz'.2)
        · exact F6 u hu v hv' w hw' hvw h1 h2
      have b2 := hia _ C2
      rw [card_insert_of_notMem hzS2] at b2
      have b1 := hid _ C1
      rw [card_insert_of_notMem hzS1] at b1
      omega
  have s1 : Sub V1 T := (Sub.left V2 (Sub.refl V1)).trans sV
  have s2 : Sub V2 T := (Sub.right V1 (Sub.refl V2)).trans sV
  rcases hsplit with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · exact key V1 V2 s1 s2 hVw.2.2 (fun u => by simp only [leaves_node, mem_union]) h1 h2
  · exact key V2 V1 s2 s1 hVw.2.2.symm (fun u => by simp only [leaves_node, mem_union]; tauto)
      h1 h2

/-! ### The tree of the lower bound -/

/-- The block `X_l = R(r-l, l)`, with leaves in `[l·3^r, (l+1)·3^r)`. -/
def Xb (r l : ℕ) : BT := Rt (r - l) l (l * 3 ^ r)

/-- `comb r k`: the blocks `X_0, …, X_k` attached to a path. -/
def comb (r : ℕ) : ℕ → BT
  | 0 => Xb r 0
  | k + 1 => node (comb r k) (Xb r (k + 1))

lemma Xb_props (r l : ℕ) : (Xb r l).WF ∧ (Xb r l).leaves = Ico (l * 3 ^ r) (l * 3 ^ r + D (r - l) l)
    ∧ IncB (Xb r l) (r - l) ∧ DecB (Xb r l) l :=
  Rt_props (r - l) l (l * 3 ^ r)

lemma Xb_div {r l x : ℕ} (hl : l ≤ r) (hx : x ∈ (Xb r l).leaves) : x / 3 ^ r = l := by
  rw [(Xb_props r l).2.1, mem_Ico] at hx
  have hD : D (r - l) l ≤ 3 ^ r := by
    have := D_le (r - l) l; rwa [Nat.sub_add_cancel hl] at this
  apply Nat.div_eq_of_lt_le hx.1
  rw [add_mul, one_mul]; omega

lemma comb_props (r : ℕ) : ∀ k, k ≤ r → (comb r k).WF ∧
    (∀ x, x ∈ (comb r k).leaves ↔ (x / 3 ^ r ≤ k ∧ x ∈ (Xb r (x / 3 ^ r)).leaves)) ∧
    (comb r k).leaves.card = ∑ l ∈ range (k + 1), D (r - l) l
  | 0, _ => by
    refine ⟨(Xb_props r 0).1, fun x => ?_, ?_⟩
    · constructor
      · intro hx
        have := Xb_div (Nat.zero_le r) hx
        exact ⟨by omega, by rw [this]; exact hx⟩
      · rintro ⟨h1, h2⟩
        have : x / 3 ^ r = 0 := Nat.le_zero.mp h1
        rw [this] at h2; exact h2
    · simp only [comb, zero_add, range_one, sum_singleton, (Xb_props r 0).2.1, Nat.card_Ico]
      omega
  | k + 1, hk => by
    obtain ⟨w, mem, card⟩ := comb_props r k (by omega)
    have hd : Disjoint (comb r k).leaves (Xb r (k + 1)).leaves := by
      rw [disjoint_left]; intro x hx hx'
      have := Xb_div hk hx'
      have := ((mem x).mp hx).1
      omega
    refine ⟨⟨w, (Xb_props r (k + 1)).1, hd⟩, fun x => ?_, ?_⟩
    · simp only [comb, leaves_node, mem_union, mem]
      constructor
      · rintro (⟨h1, h2⟩ | h)
        · exact ⟨by omega, h2⟩
        · have := Xb_div hk h
          exact ⟨by omega, by rw [this]; exact h⟩
      · rintro ⟨h1, h2⟩
        rcases Nat.lt_or_ge (x / 3 ^ r) (k + 1) with h | h
        · exact Or.inl ⟨by omega, h2⟩
        · have : x / 3 ^ r = k + 1 := by omega
          rw [this] at h2; exact Or.inr h2
    · simp only [comb, leaves_node]
      rw [card_union_of_disjoint hd, card, sum_range_succ (fun l => D (r - l) l) (k + 1),
        (Xb_props r (k + 1)).2.1, Nat.card_Ico]
      omega

lemma Xb_sub_comb (r : ℕ) : ∀ k l, l ≤ k → Sub (Xb r l) (comb r k)
  | 0, l, hl => by
    have : l = 0 := by omega
    subst this; exact Sub.refl _
  | k + 1, l, hl => by
    rcases Nat.lt_or_ge l (k + 1) with h | h
    · exact Sub.left _ (Xb_sub_comb r k l (by omega))
    · have : l = k + 1 := by omega
      subst this; exact Sub.right _ (Sub.refl _)

/-- Every agreement set of `comb r r` has at most `r + 1` leaves. -/
theorem comb_bound (r : ℕ) {S : Finset ℕ} (hS : S ⊆ (comb r r).leaves)
    (hag : AgS (comb r r) S) : S.card ≤ r + 1 := by
  obtain ⟨hw, hmem, -⟩ := comb_props r r le_rfl
  rcases S.eq_empty_or_nonempty with rfl | hne
  · simp
  obtain ⟨a, ma, lo⟩ : ∃ a ∈ S, ∀ y ∈ S, a ≤ y :=
    ⟨S.min' hne, min'_mem S hne, fun y hy => min'_le S y hy⟩
  obtain ⟨b, mb, hi⟩ : ∃ b ∈ S, ∀ y ∈ S, y ≤ b :=
    ⟨S.max' hne, max'_mem S hne, fun y hy => le_max' S y hy⟩
  have blk : ∀ y ∈ S, y / 3 ^ r ≤ r ∧ y ∈ (Xb r (y / 3 ^ r)).leaves := fun y hy =>
    (hmem y).mp (hS hy)
  have mono : ∀ y ∈ S, a / 3 ^ r ≤ y / 3 ^ r ∧ y / 3 ^ r ≤ b / 3 ^ r := fun y hy =>
    ⟨Nat.div_le_div_right (lo y hy), Nat.div_le_div_right (hi y hy)⟩
  have AG := agree_of_agS hw hag
  have hj := (blk b mb).1
  have sub : ∀ l, l ≤ r → Sub (Xb r l) (comb r r) := fun l hl => Xb_sub_comb r r l hl
  have notin : ∀ y ∈ S, ∀ l, l ≤ r → y / 3 ^ r ≠ l → y ∉ (Xb r l).leaves := fun y _ l hl hne h =>
    hne (Xb_div hl h)
  rcases eq_or_lt_of_le (mono b mb).1 with hij | hij
  · have hsub : S ⊆ (Xb r (b / 3 ^ r)).leaves := by
      intro y hy
      have e : y / 3 ^ r = b / 3 ^ r := le_antisymm (mono y hy).2 (hij ▸ (mono y hy).1)
      rw [← e]; exact (blk y hy).2
    have := within hw (sub _ hj) (Xb_props r _).2.2.1 (Xb_props r _).2.2.2 hsub hag
    omega
  · set i := a / 3 ^ r with hi_def
    set j := b / 3 ^ r with hj_def
    have hi_r : i ≤ r := by omega
    set Si := S.filter (fun y => y / 3 ^ r = i) with hSi
    set Sj := S.filter (fun y => y / 3 ^ r = j) with hSj
    set Sm := S.filter (fun y => i < y / 3 ^ r ∧ y / 3 ^ r < j) with hSm
    have hcover : S ⊆ Si ∪ Sj ∪ Sm := by
      intro y hy
      have := mono y hy
      simp only [hSi, hSj, hSm, mem_union, mem_filter]
      rcases eq_or_lt_of_le this.1 with h | h
      · exact Or.inl (Or.inl ⟨hy, h.symm⟩)
      · rcases eq_or_lt_of_le this.2 with h' | h'
        · exact Or.inl (Or.inr ⟨hy, h'⟩)
        · exact Or.inr ⟨hy, h, h'⟩
    have hcard : S.card ≤ Si.card + Sj.card + Sm.card := by
      have a1 := card_le_card hcover
      have a2 := card_union_le (Si ∪ Sj) Sm
      have a3 := card_union_le Si Sj
      omega
    have ab : a < b := by
      rcases eq_or_lt_of_le (lo b mb) with h | h
      · have e : i = j := by simp only [hi_def, hj_def, h]
        omega
      · exact h
    -- the leaves in `X_i`
    have bi : b ∉ (Xb r i).leaves := notin b mb i hi_r (by omega)
    have Ci : DecCh (Xb r i) Si := by
      refine decCh_of_T (sub i hi_r) hw ?_ ?_
      · intro y hy; have hy' := mem_filter.mp hy; rw [← hy'.2]; exact (blk y hy'.1).2
      · intro u hu v hv w hw' hvw h1 h2
        have hu' := mem_filter.mp hu
        have hv' := mem_filter.mp hv
        have hw'' := mem_filter.mp hw'
        have hub : u ≠ b := by rintro rfl; omega
        have hub' : u < b := lt_of_le_of_ne (hi u hu'.1) hub
        have q := (AG v hv'.1 w hw''.1 u hu'.1 b mb hvw (by omega) (by omega) (by omega)
          (by omega) hub).mp (Or.inl ⟨h1, by omega, h2, by omega⟩)
        have uX : u ∈ (Xb r i).leaves := by rw [← hu'.2]; exact (blk u hu'.1).2
        have vX : v ∈ (Xb r i).leaves := by rw [← hv'.2]; exact (blk v hv'.1).2
        rcases q with ⟨t, -⟩ | ⟨t, -⟩
        · exact t
        · exact ((sub i hi_r).not_trip_out hw uX bi vX t).elim
    -- the leaves in `X_j`
    have aj : a ∉ (Xb r j).leaves := notin a ma j hj (by omega)
    have Cj : IncCh (Xb r j) Sj := by
      refine incCh_of_T (sub j hj) hw ?_ ?_
      · intro y hy; have hy' := mem_filter.mp hy; rw [← hy'.2]; exact (blk y hy'.1).2
      · intro u hu v hv w hw' hvw h1 h2
        have hu' := mem_filter.mp hu
        have hv' := mem_filter.mp hv
        have hw'' := mem_filter.mp hw'
        have hua : u ≠ a := by rintro rfl; omega
        have hau : a < u := lt_of_le_of_ne (lo u hu'.1) (Ne.symm hua)
        have q := (AG a ma u hu'.1 v hv'.1 w hw''.1 (Ne.symm hua) (by omega) (by omega)
          (by omega) (by omega) hvw).mp (Or.inl ⟨by omega, by omega, h1, h2⟩)
        have uX : u ∈ (Xb r j).leaves := by rw [← hu'.2]; exact (blk u hu'.1).2
        have vX : v ∈ (Xb r j).leaves := by rw [← hv'.2]; exact (blk v hv'.1).2
        rcases Qt_swap q with ⟨-, t⟩ | ⟨t, -⟩
        · exact t
        · exact ((sub j hj).not_trip_out hw uX aj vX (trip_symm t)).elim
    -- at most one leaf in each block between
    have Cm : Sm.card ≤ (Ioo i j).card := by
      apply card_le_card_of_injOn (fun y => y / 3 ^ r)
      · intro y hy
        have hy' := mem_filter.mp (mem_coe.mp hy)
        simp only [coe_Ioo, Set.mem_Ioo]; exact hy'.2
      · intro y hy y' hy' e
        have hy1 := mem_filter.mp (mem_coe.mp hy)
        have hy2 := mem_filter.mp (mem_coe.mp hy')
        simp only at e
        by_contra hne'
        set l := y / 3 ^ r with hl
        have hl_r : l ≤ r := by omega
        have yX : y ∈ (Xb r l).leaves := (blk y hy1.1).2
        have y'X : y' ∈ (Xb r l).leaves := by rw [e]; exact (blk y' hy2.1).2
        have al : a ∉ (Xb r l).leaves := notin a ma l hl_r (by omega)
        have bl : b ∉ (Xb r l).leaves := notin b mb l hl_r (by omega)
        have q : (comb r r).Qt y y' a b :=
          Or.inl ⟨(sub l hl_r).trip_out hw yX y'X (hS ma) al,
            (sub l hl_r).trip_out hw yX y'X (hS mb) bl⟩
        have hya : y ≠ a := by rintro rfl; omega
        have hyb : y ≠ b := by rintro rfl; omega
        have hy'a : y' ≠ a := by rintro rfl; omega
        have hy'b : y' ≠ b := by rintro rfl; omega
        rcases agS_pair hw hag hy1.1 hy2.1 ma mb hne' hya hyb hy'a hy'b (ne_of_lt ab) q with
          ⟨h, -⟩ | ⟨-, -, h, -⟩
        · have := lo y hy1.1; omega
        · have := hi y hy1.1; omega
    have b1 := (Xb_props r i).2.2.2 Si Ci
    have b2 := (Xb_props r j).2.2.1 Sj Cj
    rw [Nat.card_Ioo] at Cm
    omega

/-! ### Pell numbers -/

/-- The Pell numbers `0, 1, 2, 5, 12, 29, 70, …`. -/
def pell : ℕ → ℕ
  | 0 => 0
  | 1 => 1
  | n + 2 => 2 * pell (n + 1) + pell n

/-- `q r = ∑_j D(r-j, j)`, the number of leaves of `comb r r`. -/
def qs (n : ℕ) : ℕ := ∑ l ∈ range (n + 1), D (n - l) l

lemma qs_rec (n : ℕ) : qs (n + 2) = 2 * qs (n + 1) + qs n := by
  unfold qs
  rw [sum_range_succ' _ (n + 2), sum_range_succ (fun l => D (n + 2 - (l + 1)) (l + 1)) (n + 1)]
  have e1 : ∀ l ∈ range (n + 1), D (n + 2 - (l + 1)) (l + 1) =
      D (n + 1 - l) l + D (n - l) (l + 1) + D (n - l) l := by
    intro l hl; rw [mem_range] at hl
    rw [show n + 2 - (l + 1) = (n - l) + 1 by omega, show n + 1 - l = (n - l) + 1 by omega]
    rfl
  rw [sum_congr rfl e1, sum_add_distrib, sum_add_distrib]
  have e2 : ∑ l ∈ range (n + 1 + 1), D (n + 1 - l) l = ∑ l ∈ range (n + 1), D (n + 1 - l) l + 1 := by
    rw [sum_range_succ]; simp [D_zero_left]
  have e3 : ∑ l ∈ range (n + 1 + 1), D (n + 1 - l) l = ∑ l ∈ range (n + 1), D (n - l) (l + 1) + 1 := by
    rw [sum_range_succ']
    congr 1
    exact sum_congr rfl (fun l hl => by rw [show n + 1 - (l + 1) = n - l by omega])
  have e4 : D (n + 2 - (n + 1 + 1)) (n + 1 + 1) = 1 := by simp [D_zero_left]
  have e5 : D (n + 2 - 0) 0 = 1 := D_zero_right _
  rw [e4, e5]
  omega

lemma qs_eq_pell : ∀ n, qs n = pell (n + 1) ∧ qs (n + 1) = pell (n + 2)
  | 0 => ⟨rfl, rfl⟩
  | n + 1 => by
    obtain ⟨h1, h2⟩ := qs_eq_pell n
    refine ⟨h2, ?_⟩
    rw [qs_rec, h1, h2]; rfl

/-- **Lower bound.** For every `r` there is a tree with `p_{r+1}` leaves all of whose agreement
sets with the caterpillar have at most `r + 1` leaves. -/
theorem lower_bound (r : ℕ) : ∃ T : BT, T.WF ∧ T.leaves.card = pell (r + 1) ∧
    ∀ S ⊆ T.leaves, AgS T S → S.card ≤ r + 1 := by
  obtain ⟨hw, -, hc⟩ := comb_props r r le_rfl
  refine ⟨comb r r, hw, ?_, fun S hS hag => comb_bound r hS hag⟩
  rw [hc]; exact (qs_eq_pell r).1

end OneCat

-- ===== Part: Upper1 =====

/-!
# The upper bound, part 1: branches of a leaf, the extension (2), the types of leaves and
Lemma 5
-/

open Finset

namespace OneCat

open BT

/-- All agreement sets of `T` have at most `k` leaves. -/
def Small (T : BT) (k : ℕ) : Prop := ∀ S ⊆ T.leaves, AgS T S → S.card ≤ k

lemma card4 {p q s t : ℕ} (h1 : p ≠ q) (h2 : p ≠ s) (h3 : p ≠ t) (h4 : q ≠ s) (h5 : q ≠ t)
    (h6 : s ≠ t) : ({p, q, s, t} : Finset ℕ).card = 4 := by
  rw [card_insert_of_notMem (by simp [h1, h2, h3]), card_insert_of_notMem (by simp [h4, h5]),
    card_pair h6]

/-! ### Quartets through the branches of a leaf -/

namespace BT.Dec

variable {T : BT} {c : ℕ} {B1 B2 : BT}

lemma wfR (hD : Dec T c B1 B2) : (node B1 B2).WF := ⟨hD.wf1, hD.wf2, hD.disj⟩

lemma memR (hD : Dec T c B1 B2) {u : ℕ} : u ∈ (node B1 B2).leaves ↔ u ∈ T.leaves ∧ u ≠ c := by
  rw [leaves_node, hD.lv, mem_erase]; tauto

lemma c_nmem (hD : Dec T c B1 B2) : c ∉ (node B1 B2).leaves := fun h => ((memR hD).mp h).2 rfl

lemma c_nmem1 (hD : Dec T c B1 B2) : c ∉ B1.leaves := fun h => c_nmem hD (mem_union_left _ h)
lemma c_nmem2 (hD : Dec T c B1 B2) : c ∉ B2.leaves := fun h => c_nmem hD (mem_union_right _ h)

lemma inT (hD : Dec T c B1 B2) {u : ℕ} (h : u ∈ (node B1 B2).leaves) : u ∈ T.leaves :=
  ((memR hD).mp h).1

lemma inT1 (hD : Dec T c B1 B2) {u : ℕ} (h : u ∈ B1.leaves) : u ∈ T.leaves :=
  inT hD (mem_union_left _ h)
lemma inT2 (hD : Dec T c B1 B2) {u : ℕ} (h : u ∈ B2.leaves) : u ∈ T.leaves :=
  inT hD (mem_union_right _ h)

lemma side (hD : Dec T c B1 B2) {u : ℕ} (hu : u ∈ T.leaves) (huc : u ≠ c) :
    u ∈ B1.leaves ∨ u ∈ B2.leaves := by
  have := (memR hD).mpr ⟨hu, huc⟩; simpa only [leaves_node, mem_union] using this

lemma disjc (hD : Dec T c B1 B2) : Disjoint (node B1 B2).leaves (leaf c).leaves := by
  rw [leaves_leaf, disjoint_singleton_right]; exact c_nmem hD

/-- A quartet `uv|cw` with the leaf `c`: the triple `uv|w` of `node B1 B2`. -/
lemma qt_c (hD : Dec T c B1 B2) {u v w : ℕ} (hu : u ∈ (node B1 B2).leaves)
    (hv : v ∈ (node B1 B2).leaves) (hw : w ∈ (node B1 B2).leaves) :
    T.Qt u v c w ↔ (node B1 B2).trip u v w := by
  rw [hD.qt u (inT hD hu) v (inT hD hv) c hD.cmem w (inT hD hw)]
  have hd := disjc hD
  unfold Qt
  rw [trip_LLL hu hv hw hd]
  have t1 : (node (node B1 B2) (leaf c)).trip u v c := trip_LLR hu hv (by simp)
  have t2 : ¬ (node (node B1 B2) (leaf c)).trip c w u := not_trip_RL (by simp) hw hd
  constructor
  · rintro (⟨-, h⟩ | ⟨h, -⟩)
    · exact h
    · exact absurd h t2
  · intro h; exact Or.inl ⟨t1, h⟩

/-- A quartet without the leaf `c`: the quartet of `node B1 B2`. -/
lemma qt_in (hD : Dec T c B1 B2) {a b d e : ℕ} (ha : a ∈ (node B1 B2).leaves)
    (hb : b ∈ (node B1 B2).leaves) (hd : d ∈ (node B1 B2).leaves)
    (he : e ∈ (node B1 B2).leaves) : T.Qt a b d e ↔ (node B1 B2).Qt a b d e := by
  rw [hD.qt a (inT hD ha) b (inT hD hb) d (inT hD hd) e (inT hD he)]
  have hj := disjc hD
  unfold Qt
  rw [trip_LLL ha hb hd hj, trip_LLL ha hb he hj, trip_LLL hd he ha hj, trip_LLL hd he hb hj]

lemma swap (hD : Dec T c B1 B2) : Dec T c B2 B1 :=
  ⟨hD.wf2, hD.wf1, hD.disj.symm, hD.cmem, by rw [union_comm]; exact hD.lv,
    fun a ha b hb d hd e he => by
      rw [hD.qt a ha b hb d hd e he]; exact Qt_swap_inner B1 B2 (leaf c) a b d e⟩

end BT.Dec

/-! ### Chains below a leaf, and the extension (2) -/

/-- A decreasing chain of the branches of `c` (rooted next to `c`). -/
def DecAt (T : BT) (c : ℕ) (Y : Finset ℕ) : Prop :=
  ∀ u ∈ Y, ∀ v ∈ Y, ∀ w ∈ Y, v ≠ w → v < u → w < u → T.Qt v w c u

/-- An increasing chain of the branches of `c`. -/
def IncAt (T : BT) (c : ℕ) (Z : Finset ℕ) : Prop :=
  ∀ u ∈ Z, ∀ v ∈ Z, ∀ w ∈ Z, v ≠ w → u < v → u < w → T.Qt v w c u

lemma decAt_two {T : BT} {c x1 x2 : ℕ} : DecAt T c {x1, x2} := by
  intro u hu v hv w hw hvw h1 h2
  simp only [mem_insert, mem_singleton] at hu hv hw
  rcases hu with rfl | rfl <;> rcases hv with rfl | rfl <;> rcases hw with rfl | rfl <;> omega

lemma incAt_two {T : BT} {c x1 x2 : ℕ} : IncAt T c {x1, x2} := by
  intro u hu v hv w hw hvw h1 h2
  simp only [mem_insert, mem_singleton] at hu hv hw
  rcases hu with rfl | rfl <;> rcases hv with rfl | rfl <;> rcases hw with rfl | rfl <;> omega

/-- **(2)** A decreasing chain below `c` in one branch, `c`, and an increasing chain above `c`
in the other branch form an agreement set. -/
lemma ext2 {T : BT} {c : ℕ} {B1 B2 : BT} (hD : Dec T c B1 B2) {Y Z : Finset ℕ}
    (hY : Y ⊆ B1.leaves) (hZ : Z ⊆ B2.leaves) (hYc : ∀ y ∈ Y, y < c) (hZc : ∀ z ∈ Z, c < z)
    (hYd : DecAt T c Y) (hZi : IncAt T c Z) : AgS T (insert c (Y ∪ Z)) := by
  have m1 : ∀ p ∈ B1.leaves, p ∈ (node B1 B2).leaves := fun p hp => mem_union_left _ hp
  have m2 : ∀ p ∈ B2.leaves, p ∈ (node B1 B2).leaves := fun p hp => mem_union_right _ hp
  have tY : ∀ u ∈ Y, ∀ v ∈ Y, ∀ w ∈ Y, v ≠ w → v < u → w < u → (node B1 B2).trip v w u :=
    fun u hu v hv w hw h1 h2 h3 =>
      (hD.qt_c (m1 v (hY hv)) (m1 w (hY hw)) (m1 u (hY hu))).mp (hYd u hu v hv w hw h1 h2 h3)
  have tZ : ∀ u ∈ Z, ∀ v ∈ Z, ∀ w ∈ Z, v ≠ w → u < v → u < w → (node B1 B2).trip v w u :=
    fun u hu v hv w hw h1 h2 h3 =>
      (hD.qt_c (m2 v (hZ hv)) (m2 w (hZ hw)) (m2 u (hZ hu))).mp (hZi u hu v hv w hw h1 h2 h3)
  have tYZ : ∀ v ∈ B1.leaves, ∀ w ∈ B1.leaves, ∀ z ∈ B2.leaves, (node B1 B2).trip v w z :=
    fun v hv w hw z hz => trip_LLR hv hw hz
  have tZY : ∀ v ∈ B2.leaves, ∀ w ∈ B2.leaves, ∀ y ∈ B1.leaves, (node B1 B2).trip v w y :=
    fun v hv w hw y hy => trip_RRL hv hw hy
  have cls : ∀ p ∈ insert c (Y ∪ Z), p = c ∨ (p ∈ B1.leaves ∧ p < c ∧ p ∈ Y) ∨
      (p ∈ B2.leaves ∧ c < p ∧ p ∈ Z) := by
    intro p hp; rw [mem_insert, mem_union] at hp
    rcases hp with h | h | h
    · exact Or.inl h
    · exact Or.inr (Or.inl ⟨hY h, hYc p h, h⟩)
    · exact Or.inr (Or.inr ⟨hZ h, hZc p h, h⟩)
  intro a ha b hb d hd e he h1 h2 h3
  rcases cls a ha with ea | ⟨a1, a2, a3⟩ | ⟨a1, a2, a3⟩ <;>
  rcases cls b hb with eb | ⟨b1, b2, b3⟩ | ⟨b1, b2, b3⟩ <;>
  rcases cls d hd with ed | ⟨d1, d2, d3⟩ | ⟨d1, d2, d3⟩ <;>
  rcases cls e he with ee | ⟨e1, e2, e3⟩ | ⟨e1, e2, e3⟩ <;>
  first
  | omega
  | exact (hD.qt_in (m1 a a1) (m1 b b1) (m1 d d1) (m1 e e1)).mpr
      (Or.inl ⟨tY d d3 a a3 b b3 (by omega) (by omega) (by omega),
        tY e e3 a a3 b b3 (by omega) (by omega) (by omega)⟩)
  | (rw [ee]; exact Qt_swap34 ((hD.qt_c (m1 a a1) (m1 b b1) (m1 d d1)).mpr
      (tY d d3 a a3 b b3 (by omega) (by omega) (by omega))))
  | exact (hD.qt_in (m1 a a1) (m1 b b1) (m1 d d1) (m2 e e1)).mpr
      (Or.inl ⟨tY d d3 a a3 b b3 (by omega) (by omega) (by omega), tYZ a a1 b b1 e e1⟩)
  | (rw [ed]; exact (hD.qt_c (m1 a a1) (m1 b b1) (m2 e e1)).mpr (tYZ a a1 b b1 e e1))
  | exact (hD.qt_in (m1 a a1) (m1 b b1) (m2 d d1) (m2 e e1)).mpr
      (Or.inl ⟨tYZ a a1 b b1 d d1, tYZ a a1 b b1 e e1⟩)
  | (rw [eb]; exact Qt_swap (Qt_swap34 ((hD.qt_c (m2 d d1) (m2 e e1) (m1 a a1)).mpr
      (tZY d d1 e e1 a a1))))
  | exact (hD.qt_in (m1 a a1) (m2 b b1) (m2 d d1) (m2 e e1)).mpr
      (Or.inr ⟨tZY d d1 e e1 a a1, tZ b b3 d d3 e e3 (by omega) (by omega) (by omega)⟩)
  | (rw [ea]; exact Qt_swap ((hD.qt_c (m2 d d1) (m2 e e1) (m2 b b1)).mpr
      (tZ b b3 d d3 e e3 (by omega) (by omega) (by omega))))
  | exact (hD.qt_in (m2 a a1) (m2 b b1) (m2 d d1) (m2 e e1)).mpr
      (Or.inr ⟨tZ a a3 d d3 e e3 (by omega) (by omega) (by omega),
        tZ b b3 d d3 e e3 (by omega) (by omega) (by omega)⟩)

/-! ### The types of leaves -/

/-- Upper-free: if one branch has a smaller leaf, the other one has a larger leaf. -/
def upF (c : ℕ) (P Q : Finset ℕ) : Prop :=
  ((∃ x ∈ P, x < c) → ∃ z ∈ Q, c < z) ∧ ((∃ x ∈ Q, x < c) → ∃ z ∈ P, c < z)

/-- Lower-free: if one branch has a larger leaf, the other one has a smaller leaf. -/
def loF (c : ℕ) (P Q : Finset ℕ) : Prop :=
  ((∃ x ∈ P, c < x) → ∃ z ∈ Q, z < c) ∧ ((∃ x ∈ Q, c < x) → ∃ z ∈ P, z < c)

/-- Mixed: both branches have smaller and larger leaves. -/
def mixed (c : ℕ) (P Q : Finset ℕ) : Prop :=
  (∃ x ∈ P, x < c) ∧ (∃ x ∈ P, c < x) ∧ (∃ x ∈ Q, x < c) ∧ (∃ x ∈ Q, c < x)

/-- Top-critical (without the condition "mixed"): a branch has a decreasing chain of `r - 1`
leaves smaller than `c`. -/
def topC (T : BT) (r c : ℕ) (P Q : Finset ℕ) : Prop :=
  ∃ Y : Finset ℕ, (Y ⊆ P ∨ Y ⊆ Q) ∧ Y.card = r - 1 ∧ (∀ y ∈ Y, y < c) ∧ DecAt T c Y

/-- Bottom-critical: a branch has an increasing chain of `r - 1` leaves larger than `c`. -/
def botC (T : BT) (r c : ℕ) (P Q : Finset ℕ) : Prop :=
  ∃ Z : Finset ℕ, (Z ⊆ P ∨ Z ⊆ Q) ∧ Z.card = r - 1 ∧ (∀ z ∈ Z, c < z) ∧ IncAt T c Z

lemma upF_comm {c : ℕ} {P Q : Finset ℕ} : upF c P Q ↔ upF c Q P := by unfold upF; tauto
lemma loF_comm {c : ℕ} {P Q : Finset ℕ} : loF c P Q ↔ loF c Q P := by unfold loF; tauto
lemma mixed_comm {c : ℕ} {P Q : Finset ℕ} : mixed c P Q ↔ mixed c Q P := by unfold mixed; tauto
lemma topC_comm {T : BT} {r c : ℕ} {P Q : Finset ℕ} : topC T r c P Q ↔ topC T r c Q P := by
  unfold topC
  constructor <;> rintro ⟨Y, h1, h2⟩ <;> exact ⟨Y, h1.symm, h2⟩
lemma botC_comm {T : BT} {r c : ℕ} {P Q : Finset ℕ} : botC T r c P Q ↔ botC T r c Q P := by
  unfold botC
  constructor <;> rintro ⟨Y, h1, h2⟩ <;> exact ⟨Y, h1.symm, h2⟩

lemma mixed_up {c : ℕ} {P Q : Finset ℕ} (h : mixed c P Q) : upF c P Q ∧ loF c P Q :=
  ⟨⟨fun _ => h.2.2.2, fun _ => h.2.1⟩, ⟨fun _ => h.2.2.1, fun _ => h.1⟩⟩

/-- **(3)** Every leaf is upper-free or lower-free. -/
lemma up_or_lo {c : ℕ} {P Q : Finset ℕ} (hP : P.Nonempty) (hQ : Q.Nonempty) (hcP : c ∉ P)
    (hcQ : c ∉ Q) : upF c P Q ∨ loF c P Q := by
  by_contra h
  rw [not_or] at h
  obtain ⟨h1, h2⟩ := h
  unfold upF at h1; unfold loF at h2
  rw [not_and_or] at h1 h2
  have nP : ∀ x ∈ P, x ≠ c := fun x hx e => hcP (e ▸ hx)
  have nQ : ∀ x ∈ Q, x ≠ c := fun x hx e => hcQ (e ▸ hx)
  obtain ⟨p, hp⟩ := hP
  obtain ⟨q, hq⟩ := hQ
  rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2 <;> rw [_root_.not_imp] at h1 h2 <;>
    obtain ⟨⟨x, hx, hxc⟩, h1⟩ := h1 <;> obtain ⟨⟨y, hy, hyc⟩, h2⟩ := h2 <;> push_neg at h1 h2
  · have := h1 q hq; have := h2 q hq; have := nQ q hq; omega
  · have := h1 y hy; omega
  · have := h1 y hy; omega
  · have := h1 p hp; have := h2 p hp; have := nP p hp; omega

/-! ### Lemma 5 -/

lemma split_card {S' P Q : Finset ℕ} (hd : Disjoint P Q) (hcov : ∀ y ∈ S', y ∈ P ∨ y ∈ Q) :
    S'.card = (S'.filter (· ∈ P)).card + (S'.filter (· ∈ Q)).card := by
  rw [← card_union_of_disjoint (disjoint_filter.mpr fun y _ h1 h2 => disjoint_left.mp hd h1 h2)]
  congr 1; ext y; simp only [mem_union, mem_filter]
  constructor
  · intro h
    rcases hcov y h with h' | h'
    · exact Or.inl ⟨h, h'⟩
    · exact Or.inr ⟨h, h'⟩
  · rintro (⟨h, _⟩ | ⟨h, _⟩) <;> exact h

section L5

variable {T : BT} {r : ℕ}

lemma L5a_case1 (hT : T.WF) (hS : Small T (r + 1)) {S : Finset ℕ} (hSs : S ⊆ T.leaves)
    (hag : AgS T S) (hcard : S.card = r + 1) {c : ℕ} (hcS : c ∈ S) (hmax : ∀ y ∈ S, y ≤ c)
    {B1 B2 : BT} (hD : Dec T c B1 B2) (h1 : S.erase c ⊆ B1.leaves) (hne : (S.erase c).Nonempty) :
    ¬ upF c B1.leaves B2.leaves := by
  intro hup
  obtain ⟨x, hx⟩ := hne
  have hxc : x < c := lt_of_le_of_ne (hmax x (mem_of_mem_erase hx)) (ne_of_mem_erase hx)
  obtain ⟨z, hz, hcz⟩ := hup.1 ⟨x, h1 hx, hxc⟩
  have lez : ∀ p ∈ S, p < z := fun p hp => lt_of_le_of_lt (hmax p hp) hcz
  have hzS : z ∉ S := fun h => by have := lez z h; omega
  have hle : ∀ p ∈ insert z S, p ≤ z := fun p hp => by
    rcases mem_insert.mp hp with rfl | hp
    · exact le_rfl
    · exact (lez p hp).le
  have m1 : ∀ p ∈ B1.leaves, p ∈ (node B1 B2).leaves := fun p hp => mem_union_left _ hp
  have m2 : ∀ p ∈ B2.leaves, p ∈ (node B1 B2).leaves := fun p hp => mem_union_right _ hp
  have hag' : AgS T (insert z S) := by
    intro a ha b hb d hd e he e1 e2 e3
    have ha' : a ∈ S := (mem_insert.mp ha).resolve_left (by have := hle e he; omega)
    have hb' : b ∈ S := (mem_insert.mp hb).resolve_left (by have := hle e he; omega)
    have hd' : d ∈ S := (mem_insert.mp hd).resolve_left (by have := hle e he; omega)
    have inB1 : ∀ p ∈ S, p < c → p ∈ B1.leaves := fun p hp hpc =>
      h1 (mem_erase.mpr ⟨ne_of_lt hpc, hp⟩)
    rcases mem_insert.mp he with rfl | he'
    · have hdc := hmax d hd'
      have aB := inB1 a ha' (by omega)
      have bB := inB1 b hb' (by omega)
      rcases eq_or_lt_of_le hdc with hdc | hdc
      · rw [hdc]; exact (hD.qt_c (m1 a aB) (m1 b bB) (m2 e hz)).mpr (trip_LLR aB bB hz)
      · have dB := inB1 d hd' hdc
        have t1 : (node B1 B2).trip a b d :=
          (hD.qt_c (m1 a aB) (m1 b bB) (m1 d dB)).mp (Qt_swap34 (hag a ha' b hb' d hd' c hcS
            e1 e2 hdc))
        exact (hD.qt_in (m1 a aB) (m1 b bB) (m1 d dB) (m2 e hz)).mpr
          (Or.inl ⟨t1, trip_LLR aB bB hz⟩)
    · exact hag a ha' b hb' d hd' e he' e1 e2 e3
  have := hS _ (insert_subset (hD.inT2 hz) hSs) hag'
  rw [card_insert_of_notMem hzS] at this; omega

lemma L5a_core (hT : T.WF) {S : Finset ℕ} (hag : AgS T S) (hcard : S.card = r + 1)
    {c : ℕ} (hcS : c ∈ S) (hmax : ∀ y ∈ S, y ≤ c) {B1 B2 : BT} (hD : Dec T c B1 B2)
    (hcov : ∀ y ∈ S.erase c, y ∈ B1.leaves ∨ y ∈ B2.leaves)
    (h2 : 2 ≤ ((S.erase c).filter (· ∈ B1.leaves)).card)
    (hne2 : ∃ a' ∈ S.erase c, a' ∈ B2.leaves) :
    ¬ upF c B1.leaves B2.leaves ∨ (mixed c B1.leaves B2.leaves ∧ topC T r c B1.leaves B2.leaves) := by
  set S' := S.erase c with hS'
  set A1 := S'.filter (· ∈ B1.leaves) with hA1
  set A2 := S'.filter (· ∈ B2.leaves) with hA2
  have AG := agree_of_agS hT hag
  have m1 : ∀ p ∈ B1.leaves, p ∈ (node B1 B2).leaves := fun p hp => mem_union_left _ hp
  have m2 : ∀ p ∈ B2.leaves, p ∈ (node B1 B2).leaves := fun p hp => mem_union_right _ hp
  have lt_c : ∀ p ∈ S', p < c := fun p hp =>
    lt_of_le_of_ne (hmax p (mem_of_mem_erase hp)) (ne_of_mem_erase hp)
  have inS : ∀ p ∈ S', p ∈ S := fun p hp => mem_of_mem_erase hp
  have dj := hD.disj
  -- two leaves on the first side are below every leaf on the second side
  have cross : ∀ a ∈ A1, ∀ b ∈ A1, a ≠ b → ∀ a' ∈ A2, a < a' := by
    intro a ha b hb hab a' ha'
    rw [hA1, mem_filter] at ha hb
    rw [hA2, mem_filter] at ha'
    have q : T.Qt a b c a' :=
      (hD.qt_c (m1 a ha.2) (m1 b hb.2) (m2 a' ha'.2)).mpr (trip_LLR ha.2 hb.2 ha'.2)
    have hac := lt_c a ha.1
    have hbc := lt_c b hb.1
    have ha'c := lt_c a' ha'.1
    have haa' : a ≠ a' := fun e => disjoint_left.mp dj ha.2 (e ▸ ha'.2)
    have hba' : b ≠ a' := fun e => disjoint_left.mp dj hb.2 (e ▸ ha'.2)
    rcases agS_pair hT hag (inS a ha.1) (inS b hb.1) hcS (inS a' ha'.1) hab (by omega) haa'
      (by omega) hba' (by omega) q with ⟨-, h, -, -⟩ | ⟨h, -⟩
    · exact h
    · omega
  have cross2 : ∀ a' ∈ A2, ∀ b' ∈ A2, a' ≠ b' → ∀ a ∈ A1, a' < a := by
    intro a ha b hb hab a' ha'
    rw [hA2, mem_filter] at ha hb
    rw [hA1, mem_filter] at ha'
    have q : T.Qt a b c a' :=
      (hD.swap.qt_c (m1' a ha.2) (m1' b hb.2) (m2' a' ha'.2)).mpr (trip_LLR ha.2 hb.2 ha'.2)
    have hac := lt_c a ha.1
    have hbc := lt_c b hb.1
    have ha'c := lt_c a' ha'.1
    have haa' : a ≠ a' := fun e => disjoint_left.mp dj ha'.2 (e ▸ ha.2)
    have hba' : b ≠ a' := fun e => disjoint_left.mp dj ha'.2 (e ▸ hb.2)
    rcases agS_pair hT hag (inS a ha.1) (inS b hb.1) hcS (inS a' ha'.1) hab (by omega) haa'
      (by omega) hba' (by omega) q with ⟨-, h, -, -⟩ | ⟨h, -⟩
    · exact h
    · omega
  obtain ⟨a', ha'S, ha'B⟩ := hne2
  have ha'A2 : a' ∈ A2 := by rw [hA2, mem_filter]; exact ⟨ha'S, ha'B⟩
  obtain ⟨a, haA, b, hbA, hab⟩ := one_lt_card.mp (by omega : 1 < A1.card)
  have A2_le : A2.card ≤ 1 := by
    by_contra h
    obtain ⟨u, hu, v, hv, huv⟩ := one_lt_card.mp (by omega : 1 < A2.card)
    have := cross a haA b hbA hab u hu
    have := cross2 u hu v hv huv a haA
    omega
  have hsplit : S'.card = A1.card + A2.card := split_card dj hcov
  have hS'card : S'.card = r := by rw [hS', card_erase_of_mem hcS, hcard]; rfl
  have A2_one : A2.card = 1 := le_antisymm A2_le (card_pos.mpr ⟨a', ha'A2⟩)
  have A1card : A1.card = r - 1 := by omega
  have hdec : DecAt T c A1 := by
    intro u hu v hv w hw hvw h1 h2
    rw [hA1, mem_filter] at hu hv hw
    have huc := lt_c u hu.1
    exact Qt_swap34 ((AG v (inS v hv.1) w (inS w hw.1) u (inS u hu.1) c hcS hvw (by omega)
      (by omega) (by omega) (by omega) (by omega)).mp (Or.inl ⟨h1, by omega, h2, by omega⟩))
  have htop : topC T r c B1.leaves B2.leaves :=
    ⟨A1, Or.inl (fun y hy => (mem_filter.mp hy).2), A1card,
      fun y hy => lt_c y (mem_filter.mp hy).1, hdec⟩
  by_cases hup : upF c B1.leaves B2.leaves
  · right
    refine ⟨⟨⟨a, (mem_filter.mp haA).2, lt_c a (mem_filter.mp haA).1⟩, ?_,
      ⟨a', ha'B, lt_c a' ha'S⟩, ?_⟩, htop⟩
    · exact hup.2 ⟨a', ha'B, lt_c a' ha'S⟩
    · exact hup.1 ⟨a, (mem_filter.mp haA).2, lt_c a (mem_filter.mp haA).1⟩
  · exact Or.inl hup
where
  m1' {B1 B2 : BT} (p : ℕ) (hp : p ∈ B2.leaves) : p ∈ (node B2 B1).leaves := mem_union_left _ hp
  m2' {B1 B2 : BT} (p : ℕ) (hp : p ∈ B1.leaves) : p ∈ (node B2 B1).leaves := mem_union_right _ hp

/-- **Lemma 5(a).** An agreement set with `r + 1` leaves contains a leaf `c` (its largest leaf)
that is not upper-free, or mixed and top-critical. -/
lemma L5a (hT : T.WF) (hS : Small T (r + 1)) (hr : 3 ≤ r) {S : Finset ℕ} (hSs : S ⊆ T.leaves)
    (hag : AgS T S) (hcard : S.card = r + 1) :
    ∃ c ∈ S, ∀ B1 B2, Dec T c B1 B2 → ¬ upF c B1.leaves B2.leaves ∨
      (mixed c B1.leaves B2.leaves ∧ topC T r c B1.leaves B2.leaves) := by
  have hne : S.Nonempty := card_pos.mp (by omega)
  refine ⟨S.max' hne, max'_mem S hne, fun B1 B2 hD => ?_⟩
  set c := S.max' hne with hc
  have hcS : c ∈ S := max'_mem S hne
  have hmax : ∀ y ∈ S, y ≤ c := fun y hy => le_max' S y hy
  have hcov : ∀ y ∈ S.erase c, y ∈ B1.leaves ∨ y ∈ B2.leaves := fun y hy =>
    hD.side (hSs (mem_of_mem_erase hy)) (ne_of_mem_erase hy)
  have hS'card : (S.erase c).card = r := by rw [card_erase_of_mem hcS, hcard]; rfl
  set A1 := (S.erase c).filter (· ∈ B1.leaves) with hA1
  set A2 := (S.erase c).filter (· ∈ B2.leaves) with hA2
  have hsplit : (S.erase c).card = A1.card + A2.card := split_card hD.disj hcov
  have hcov' : ∀ y ∈ S.erase c, y ∈ B2.leaves ∨ y ∈ B1.leaves := fun y hy => (hcov y hy).symm
  rcases Nat.eq_zero_or_pos A2.card with h0 | h0
  · left
    refine L5a_case1 hT hS hSs hag hcard hcS hmax hD ?_ (card_pos.mp (by omega))
    intro y hy
    rcases hcov y hy with h | h
    · exact h
    · exact absurd (card_eq_zero.mp h0 ▸ (mem_filter.mpr ⟨hy, h⟩ : y ∈ A2)) (notMem_empty y)
  rcases Nat.eq_zero_or_pos A1.card with h1 | h1
  · left
    rw [upF_comm]
    refine L5a_case1 hT hS hSs hag hcard hcS hmax hD.swap ?_ (card_pos.mp (by omega))
    intro y hy
    rcases hcov y hy with h | h
    · exact absurd (card_eq_zero.mp h1 ▸ (mem_filter.mpr ⟨hy, h⟩ : y ∈ A1)) (notMem_empty y)
    · exact h
  by_cases hA : 2 ≤ A1.card
  · obtain ⟨a', ha'⟩ := card_pos.mp h0
    exact L5a_core hT hag hcard hcS hmax hD hcov hA ⟨a', (mem_filter.mp ha').1,
      (mem_filter.mp ha').2⟩
  · obtain ⟨a', ha'⟩ := card_pos.mp h1
    have := L5a_core hT hag hcard hcS hmax hD.swap hcov' (by rw [← hA2]; omega)
      ⟨a', (mem_filter.mp ha').1, (mem_filter.mp ha').2⟩
    rwa [upF_comm, mixed_comm, topC_comm] at this

/-! Lemma 5(b): the same with the order reversed. -/

lemma L5b_case1 (hT : T.WF) (hS : Small T (r + 1)) {S : Finset ℕ} (hSs : S ⊆ T.leaves)
    (hag : AgS T S) (hcard : S.card = r + 1) {c : ℕ} (hcS : c ∈ S) (hmin : ∀ y ∈ S, c ≤ y)
    {B1 B2 : BT} (hD : Dec T c B1 B2) (h1 : S.erase c ⊆ B1.leaves) (hne : (S.erase c).Nonempty) :
    ¬ loF c B1.leaves B2.leaves := by
  intro hlo
  obtain ⟨x, hx⟩ := hne
  have hxc : c < x := lt_of_le_of_ne (hmin x (mem_of_mem_erase hx)) (ne_of_mem_erase hx).symm
  obtain ⟨z, hz, hcz⟩ := hlo.1 ⟨x, h1 hx, hxc⟩
  have gez : ∀ p ∈ S, z < p := fun p hp => lt_of_lt_of_le hcz (hmin p hp)
  have hzS : z ∉ S := fun h => by have := gez z h; omega
  have hge : ∀ p ∈ insert z S, z ≤ p := fun p hp => by
    rcases mem_insert.mp hp with rfl | hp
    · exact le_rfl
    · exact (gez p hp).le
  have m1 : ∀ p ∈ B1.leaves, p ∈ (node B1 B2).leaves := fun p hp => mem_union_left _ hp
  have m2 : ∀ p ∈ B2.leaves, p ∈ (node B1 B2).leaves := fun p hp => mem_union_right _ hp
  have hag' : AgS T (insert z S) := by
    intro a ha b hb d hd e he e1 e2 e3
    have hb' : b ∈ S := (mem_insert.mp hb).resolve_left (by have := hge a ha; omega)
    have hd' : d ∈ S := (mem_insert.mp hd).resolve_left (by have := hge a ha; omega)
    have he' : e ∈ S := (mem_insert.mp he).resolve_left (by have := hge a ha; omega)
    have inB1 : ∀ p ∈ S, c < p → p ∈ B1.leaves := fun p hp hpc =>
      h1 (mem_erase.mpr ⟨(ne_of_lt hpc).symm, hp⟩)
    rcases mem_insert.mp ha with rfl | ha'
    · have hbc := hmin b hb'
      have dB := inB1 d hd' (by omega)
      have eB := inB1 e he' (by omega)
      rcases eq_or_lt_of_le hbc with hbc | hbc
      · rw [← hbc]
        exact Qt_swap (Qt_swap34 ((hD.qt_c (m1 d dB) (m1 e eB) (m2 a hz)).mpr
          (trip_LLR dB eB hz)))
      · have bB := inB1 b hb' hbc
        have t1 : (node B1 B2).trip d e b :=
          (hD.qt_c (m1 d dB) (m1 e eB) (m1 b bB)).mp (Qt_swap (hag c hcS b hb' d hd' e he'
            hbc e2 e3))
        exact (hD.qt_in (m2 a hz) (m1 b bB) (m1 d dB) (m1 e eB)).mpr
          (Or.inr ⟨trip_LLR dB eB hz, t1⟩)
    · exact hag a ha' b hb' d hd' e he' e1 e2 e3
  have := hS _ (insert_subset (hD.inT2 hz) hSs) hag'
  rw [card_insert_of_notMem hzS] at this; omega

lemma L5b_core (hT : T.WF) {S : Finset ℕ} (hag : AgS T S) (hcard : S.card = r + 1)
    {c : ℕ} (hcS : c ∈ S) (hmin : ∀ y ∈ S, c ≤ y) {B1 B2 : BT} (hD : Dec T c B1 B2)
    (hcov : ∀ y ∈ S.erase c, y ∈ B1.leaves ∨ y ∈ B2.leaves)
    (h2 : 2 ≤ ((S.erase c).filter (· ∈ B1.leaves)).card)
    (hne2 : ∃ a' ∈ S.erase c, a' ∈ B2.leaves) :
    ¬ loF c B1.leaves B2.leaves ∨ (mixed c B1.leaves B2.leaves ∧ botC T r c B1.leaves B2.leaves) := by
  set S' := S.erase c with hS'
  set A1 := S'.filter (· ∈ B1.leaves) with hA1
  set A2 := S'.filter (· ∈ B2.leaves) with hA2
  have AG := agree_of_agS hT hag
  have m1 : ∀ p ∈ B1.leaves, p ∈ (node B1 B2).leaves := fun p hp => mem_union_left _ hp
  have m2 : ∀ p ∈ B2.leaves, p ∈ (node B1 B2).leaves := fun p hp => mem_union_right _ hp
  have gt_c : ∀ p ∈ S', c < p := fun p hp =>
    lt_of_le_of_ne (hmin p (mem_of_mem_erase hp)) (ne_of_mem_erase hp).symm
  have inS : ∀ p ∈ S', p ∈ S := fun p hp => mem_of_mem_erase hp
  have dj := hD.disj
  have cross : ∀ a ∈ A1, ∀ b ∈ A1, a ≠ b → ∀ a' ∈ A2, a' < a := by
    intro a ha b hb hab a' ha'
    rw [hA1, mem_filter] at ha hb
    rw [hA2, mem_filter] at ha'
    have q : T.Qt a b c a' :=
      (hD.qt_c (m1 a ha.2) (m1 b hb.2) (m2 a' ha'.2)).mpr (trip_LLR ha.2 hb.2 ha'.2)
    have hac := gt_c a ha.1
    have hbc := gt_c b hb.1
    have ha'c := gt_c a' ha'.1
    have haa' : a ≠ a' := fun e => disjoint_left.mp dj ha.2 (e ▸ ha'.2)
    have hba' : b ≠ a' := fun e => disjoint_left.mp dj hb.2 (e ▸ ha'.2)
    rcases agS_pair hT hag (inS a ha.1) (inS b hb.1) hcS (inS a' ha'.1) hab (by omega) haa'
      (by omega) hba' (by omega) q with ⟨h, -⟩ | ⟨-, -, h, -⟩
    · omega
    · exact h
  have cross2 : ∀ a' ∈ A2, ∀ b' ∈ A2, a' ≠ b' → ∀ a ∈ A1, a < a' := by
    intro a ha b hb hab a' ha'
    rw [hA2, mem_filter] at ha hb
    rw [hA1, mem_filter] at ha'
    have q : T.Qt a b c a' :=
      (hD.swap.qt_c (L5a_core.m1' a ha.2) (L5a_core.m1' b hb.2) (L5a_core.m2' a' ha'.2)).mpr
        (trip_LLR ha.2 hb.2 ha'.2)
    have hac := gt_c a ha.1
    have hbc := gt_c b hb.1
    have ha'c := gt_c a' ha'.1
    have haa' : a ≠ a' := fun e => disjoint_left.mp dj ha'.2 (e ▸ ha.2)
    have hba' : b ≠ a' := fun e => disjoint_left.mp dj ha'.2 (e ▸ hb.2)
    rcases agS_pair hT hag (inS a ha.1) (inS b hb.1) hcS (inS a' ha'.1) hab (by omega) haa'
      (by omega) hba' (by omega) q with ⟨h, -⟩ | ⟨-, -, h, -⟩
    · omega
    · exact h
  obtain ⟨a', ha'S, ha'B⟩ := hne2
  have ha'A2 : a' ∈ A2 := by rw [hA2, mem_filter]; exact ⟨ha'S, ha'B⟩
  obtain ⟨a, haA, b, hbA, hab⟩ := one_lt_card.mp (by omega : 1 < A1.card)
  have A2_le : A2.card ≤ 1 := by
    by_contra h
    obtain ⟨u, hu, v, hv, huv⟩ := one_lt_card.mp (by omega : 1 < A2.card)
    have := cross a haA b hbA hab u hu
    have := cross2 u hu v hv huv a haA
    omega
  have hsplit : S'.card = A1.card + A2.card := split_card dj hcov
  have hS'card : S'.card = r := by rw [hS', card_erase_of_mem hcS, hcard]; rfl
  have A2_one : A2.card = 1 := le_antisymm A2_le (card_pos.mpr ⟨a', ha'A2⟩)
  have A1card : A1.card = r - 1 := by omega
  have hinc : IncAt T c A1 := by
    intro u hu v hv w hw hvw h1 h2
    rw [hA1, mem_filter] at hu hv hw
    have huc := gt_c u hu.1
    exact (AG v (inS v hv.1) w (inS w hw.1) c hcS u (inS u hu.1) hvw (by omega)
      (by omega) (by omega) (by omega) (by omega)).mp (Or.inr ⟨by omega, by omega, h1, h2⟩)
  have hbot : botC T r c B1.leaves B2.leaves :=
    ⟨A1, Or.inl (fun y hy => (mem_filter.mp hy).2), A1card,
      fun y hy => gt_c y (mem_filter.mp hy).1, hinc⟩
  by_cases hlo : loF c B1.leaves B2.leaves
  · right
    refine ⟨⟨?_, ⟨a, (mem_filter.mp haA).2, gt_c a (mem_filter.mp haA).1⟩, ?_,
      ⟨a', ha'B, gt_c a' ha'S⟩⟩, hbot⟩
    · exact hlo.2 ⟨a', ha'B, gt_c a' ha'S⟩
    · exact hlo.1 ⟨a, (mem_filter.mp haA).2, gt_c a (mem_filter.mp haA).1⟩
  · exact Or.inl hlo

/-- **Lemma 5(b).** An agreement set with `r + 1` leaves contains a leaf `c` (its smallest leaf)
that is not lower-free, or mixed and bottom-critical. -/
lemma L5b (hT : T.WF) (hS : Small T (r + 1)) (hr : 3 ≤ r) {S : Finset ℕ} (hSs : S ⊆ T.leaves)
    (hag : AgS T S) (hcard : S.card = r + 1) :
    ∃ c ∈ S, ∀ B1 B2, Dec T c B1 B2 → ¬ loF c B1.leaves B2.leaves ∨
      (mixed c B1.leaves B2.leaves ∧ botC T r c B1.leaves B2.leaves) := by
  have hne : S.Nonempty := card_pos.mp (by omega)
  refine ⟨S.min' hne, min'_mem S hne, fun B1 B2 hD => ?_⟩
  set c := S.min' hne with hc
  have hcS : c ∈ S := min'_mem S hne
  have hmin : ∀ y ∈ S, c ≤ y := fun y hy => min'_le S y hy
  have hcov : ∀ y ∈ S.erase c, y ∈ B1.leaves ∨ y ∈ B2.leaves := fun y hy =>
    hD.side (hSs (mem_of_mem_erase hy)) (ne_of_mem_erase hy)
  have hS'card : (S.erase c).card = r := by rw [card_erase_of_mem hcS, hcard]; rfl
  set A1 := (S.erase c).filter (· ∈ B1.leaves) with hA1
  set A2 := (S.erase c).filter (· ∈ B2.leaves) with hA2
  have hsplit : (S.erase c).card = A1.card + A2.card := split_card hD.disj hcov
  have hcov' : ∀ y ∈ S.erase c, y ∈ B2.leaves ∨ y ∈ B1.leaves := fun y hy => (hcov y hy).symm
  rcases Nat.eq_zero_or_pos A2.card with h0 | h0
  · left
    refine L5b_case1 hT hS hSs hag hcard hcS hmin hD ?_ (card_pos.mp (by omega))
    intro y hy
    rcases hcov y hy with h | h
    · exact h
    · exact absurd (card_eq_zero.mp h0 ▸ (mem_filter.mpr ⟨hy, h⟩ : y ∈ A2)) (notMem_empty y)
  rcases Nat.eq_zero_or_pos A1.card with h1 | h1
  · left
    rw [loF_comm]
    refine L5b_case1 hT hS hSs hag hcard hcS hmin hD.swap ?_ (card_pos.mp (by omega))
    intro y hy
    rcases hcov y hy with h | h
    · exact absurd (card_eq_zero.mp h1 ▸ (mem_filter.mpr ⟨hy, h⟩ : y ∈ A1)) (notMem_empty y)
    · exact h
  by_cases hA : 2 ≤ A1.card
  · obtain ⟨a', ha'⟩ := card_pos.mp h0
    exact L5b_core hT hag hcard hcS hmin hD hcov hA ⟨a', (mem_filter.mp ha').1,
      (mem_filter.mp ha').2⟩
  · obtain ⟨a', ha'⟩ := card_pos.mp h1
    have := L5b_core hT hag hcard hcS hmin hD.swap hcov' (by rw [← hA2]; omega)
      ⟨a', (mem_filter.mp ha').1, (mem_filter.mp ha').2⟩
    rwa [loF_comm, mixed_comm, botC_comm] at this

end L5

end OneCat

-- ===== Part: Upper2 =====

/-!
# The upper bound, part 2: the leaves of `M` (cherries), Lemma 4, Proposition 6, and the
main theorem
-/

open Finset

namespace OneCat

open BT

/-! ### Cherries next to a leaf -/

/-- `Ch T y u v`: the two leaves `u, v` form one branch of the leaf `y`. Recorded by the
quartets that this implies. -/
structure Ch (T : BT) (y u v : ℕ) : Prop where
  mu : u ∈ T.leaves
  mv : v ∈ T.leaves
  my : y ∈ T.leaves
  uv : u ≠ v
  yu : y ≠ u
  yv : y ≠ v
  ch : ∀ s ∈ T.leaves, ∀ t ∈ T.leaves, s ≠ u → s ≠ v → t ≠ u → t ≠ v → s ≠ t → T.Qt u v s t
  sp : ∀ w, (w = u ∨ w = v) → ∀ s ∈ T.leaves, ∀ t ∈ T.leaves, s ≠ u → s ≠ v → s ≠ y →
    t ≠ u → t ≠ v → t ≠ y → T.Qt s t y w
  rep : ∀ w, (w = u ∨ w = v) → ∀ a ∈ T.leaves, ∀ b ∈ T.leaves, ∀ d ∈ T.leaves,
    a ≠ u → a ≠ v → a ≠ y → b ≠ u → b ≠ v → b ≠ y → d ≠ u → d ≠ v → d ≠ y →
    (T.Qt y a b d ↔ T.Qt w a b d)

lemma ch_of_dec {T : BT} {y u v : ℕ} {B B' : BT} (hD : Dec T y B B') (hB' : B'.leaves = {u, v})
    (huv : u ≠ v) : Ch T y u v := by
  have uB' : u ∈ B'.leaves := by rw [hB']; simp
  have vB' : v ∈ B'.leaves := by rw [hB']; simp
  have mB : ∀ s ∈ T.leaves, s ≠ u → s ≠ v → s ≠ y → s ∈ B.leaves := fun s hs h1 h2 h3 =>
    (hD.side hs h3).resolve_right (by rw [hB']; simp [h1, h2])
  have m1 : ∀ p ∈ B.leaves, p ∈ (node B B').leaves := fun p hp => mem_union_left _ hp
  have m2 : ∀ p ∈ B'.leaves, p ∈ (node B B').leaves := fun p hp => mem_union_right _ hp
  have wB' : ∀ w, (w = u ∨ w = v) → w ∈ B'.leaves := by
    rintro w (rfl | rfl)
    · exact uB'
    · exact vB'
  refine ⟨hD.inT2 uB', hD.inT2 vB', hD.cmem, huv, fun e => hD.c_nmem2 (by rw [e]; exact uB'),
    fun e => hD.c_nmem2 (by rw [e]; exact vB'), ?_, ?_, ?_⟩
  · intro s hs t ht hsu hsv htu htv hst
    by_cases hsy : s = y
    · rw [hsy]
      have tB := mB t ht htu htv (fun e => hst (hsy.trans e.symm))
      exact (hD.qt_c (m2 u uB') (m2 v vB') (m1 t tB)).mpr (trip_RRL uB' vB' tB)
    by_cases hty : t = y
    · rw [hty]
      have sB := mB s hs hsu hsv hsy
      exact Qt_swap34 ((hD.qt_c (m2 u uB') (m2 v vB') (m1 s sB)).mpr (trip_RRL uB' vB' sB))
    have sB := mB s hs hsu hsv hsy
    have tB := mB t ht htu htv hty
    exact (hD.qt_in (m2 u uB') (m2 v vB') (m1 s sB) (m1 t tB)).mpr
      (Or.inl ⟨trip_RRL uB' vB' sB, trip_RRL uB' vB' tB⟩)
  · intro w hw s hs t ht h1 h2 h3 h4 h5 h6
    have sB := mB s hs h1 h2 h3
    have tB := mB t ht h4 h5 h6
    exact (hD.qt_c (m1 s sB) (m1 t tB) (m2 w (wB' w hw))).mpr (trip_LLR sB tB (wB' w hw))
  · intro w hw a ha b hb d hd h1 h2 h3 h4 h5 h6 h7 h8 h9
    have aB := mB a ha h1 h2 h3
    have bB := mB b hb h4 h5 h6
    have dB := mB d hd h7 h8 h9
    have hwB := wB' w hw
    rw [Qt_comm, hD.qt_c (m1 b bB) (m1 d dB) (m1 a aB), hD.qt_in (m2 w hwB) (m1 a aB) (m1 b bB)
      (m1 d dB)]
    unfold Qt
    constructor
    · intro h; exact Or.inr ⟨trip_LLR bB dB hwB, h⟩
    · rintro (⟨h, -⟩ | ⟨-, h⟩)
      · exact absurd h (not_trip_RL hwB aB hD.disj)
      · exact h

lemma Ch.symm {T : BT} {y u v : ℕ} (h : Ch T y u v) : Ch T y v u :=
  ⟨h.mv, h.mu, h.my, h.uv.symm, h.yv, h.yu,
    fun s hs t ht h1 h2 h3 h4 h5 => Qt_swap12 (h.ch s hs t ht h2 h1 h4 h3 h5),
    fun w hw s hs t ht h1 h2 h3 h4 h5 h6 => h.sp w hw.symm s hs t ht h2 h1 h3 h5 h4 h6,
    fun w hw a ha b hb d hd h1 h2 h3 h4 h5 h6 h7 h8 h9 =>
      h.rep w hw.symm a ha b hb d hd h2 h1 h3 h5 h4 h6 h8 h7 h9⟩

/-- A leaf of a cherry is not mixed: one of its branches is the other leaf of the cherry. -/
lemma notMixed {T : BT} (hT : T.WF) {y u v : ℕ} (hc : Ch T y u v) {C1 C2 : BT}
    (hD : Dec T u C1 C2) : ¬ mixed u C1.leaves C2.leaves := by
  have key : ∀ {C1 C2 : BT}, Dec T u C1 C2 → v ∈ C1.leaves → ∀ p ∈ C1.leaves, p = v := by
    intro C1 C2 hD hv p hp
    by_contra hpv
    obtain ⟨w, hw⟩ := leaves_nonempty C2
    have hpu : p ≠ u := fun e => hD.c_nmem1 (by rw [← e]; exact hp)
    have hwu : w ≠ u := fun e => hD.c_nmem2 (by rw [← e]; exact hw)
    have hwv : w ≠ v := fun e => disjoint_left.mp hD.disj hv (by rw [← e]; exact hw)
    have hpw : p ≠ w := fun e => disjoint_left.mp hD.disj hp (by rw [e]; exact hw)
    have m1 : ∀ q ∈ C1.leaves, q ∈ (node C1 C2).leaves := fun q hq => mem_union_left _ hq
    have m2 : ∀ q ∈ C2.leaves, q ∈ (node C1 C2).leaves := fun q hq => mem_union_right _ hq
    have q1 : T.Qt v p u w := (hD.qt_c (m1 v hv) (m1 p hp) (m2 w hw)).mpr (trip_LLR hv hp hw)
    have q2 : T.Qt u v p w := hc.ch p (hD.inT1 hp) w (hD.inT2 hw) hpu hpv hwu hwv hpw
    exact Qt_excl hT hc.uv hwu.symm hpu.symm hwv.symm (Ne.symm hpv) hpw.symm (Qt_swap34 q2)
      (Qt_swap q1)
  intro hmix
  rcases hD.side hc.mv hc.uv.symm with hv | hv
  · obtain ⟨x1, hx1, h1⟩ := hmix.1
    obtain ⟨x2, hx2, h2⟩ := hmix.2.1
    have e1 := key hD hv x1 hx1
    have e2 := key hD hv x2 hx2
    omega
  · obtain ⟨x1, hx1, h1⟩ := hmix.2.2.1
    obtain ⟨x2, hx2, h2⟩ := hmix.2.2.2
    have e1 := key hD.swap hv x1 hx1
    have e2 := key hD.swap hv x2 hx2
    omega

lemma card_four_le (a b c d : ℕ) : ({a, b, c, d} : Finset ℕ).card ≤ 4 := by
  apply (card_insert_le _ _).trans
  apply Nat.succ_le_succ
  apply (card_insert_le _ _).trans
  apply Nat.succ_le_succ
  apply (card_insert_le _ _).trans
  simp

/-- Two leaves `y ≠ y'` whose cherries share a leaf: impossible if the tree has at least five
leaves. -/
lemma ch_disj {T : BT} (hT : T.WF) (h5 : 5 ≤ T.leaves.card) {y y' u v v' : ℕ}
    (hc : Ch T y u v) (hc' : Ch T y' u v') (hyy : y ≠ y') (h1 : y' ≠ v) (h2 : y ≠ v') : False := by
  by_cases hvv : v = v'
  · subst hvv
    obtain ⟨w, hw, hwn⟩ := exists_mem_notMem_of_card_lt_card
      (lt_of_le_of_lt (card_four_le u v y y') (by omega : 4 < T.leaves.card))
    simp only [mem_insert, mem_singleton, not_or] at hwn
    obtain ⟨hwu, hwv, hwy, hwy'⟩ := hwn
    have q1 : T.Qt y' w y u := hc.sp u (Or.inl rfl) y' hc'.my w hw hc'.yu h1 (Ne.symm hyy)
      hwu hwv hwy
    have q2 : T.Qt y w y' u := hc'.sp u (Or.inl rfl) y hc.my w hw hc.yu h2 hyy hwu hwv hwy'
    exact Qt_excl hT (Ne.symm hwy') hc'.yu (Ne.symm hyy) hwu hwy hc.yu.symm (Qt_swap34 q1)
      (Qt_swap34 (Qt_swap q2))
  · have q1 : T.Qt u v v' y' := hc.ch v' hc'.mv y' hc'.my hc'.uv.symm (Ne.symm hvv) hc'.yu h1
      hc'.yv.symm
    have q2 : T.Qt u v' v y' := hc'.ch v hc.mv y' hc'.my hc.uv.symm hvv hc'.yu hc'.yv h1.symm
    exact Qt_excl hT hc.uv hc'.uv hc'.yu.symm hvv h1.symm hc'.yv.symm q1 q2

/-! ### The leaves of `M` have cherries -/

section M

variable {T : BT} {r : ℕ}

lemma cherry_core (hT : T.WF) (hS : Small T (r + 1)) (hr : 3 ≤ r) {y : ℕ} {B B' : BT}
    (hD : Dec T y B B') {Y : Finset ℕ} (hY : Y ⊆ B.leaves) (hYc : Y.card = r - 1)
    (hYlt : ∀ p ∈ Y, p < y) (hYd : DecAt T y Y) (hmix : mixed y B.leaves B'.leaves)
    (hbot : botC T r y B.leaves B'.leaves) : ∃ x z, x < y ∧ y < z ∧ B'.leaves = {x, z} := by
  have sub2 : ∀ {X : BT} {a b : ℕ}, a ∈ X.leaves → b ∈ X.leaves → ({a, b} : Finset ℕ) ⊆ X.leaves :=
    fun ha hb p hp => by
      simp only [mem_insert, mem_singleton] at hp
      rcases hp with rfl | rfl
      · exact ha
      · exact hb
  have up1 : ∀ z1 ∈ B'.leaves, ∀ z2 ∈ B'.leaves, y < z1 → y < z2 → z1 = z2 := by
    have key : ∀ a ∈ B'.leaves, ∀ b ∈ B'.leaves, y < a → a < b → False := by
      intro a ha b hb hya hab
      have hag := ext2 hD hY (sub2 ha hb) hYlt
        (by intro p hp; simp only [mem_insert, mem_singleton] at hp; rcases hp with rfl | rfl <;> omega)
        hYd incAt_two
      have hsub : insert y (Y ∪ {a, b}) ⊆ T.leaves :=
        insert_subset hD.cmem (union_subset (fun p hp => hD.inT1 (hY hp))
          (fun p hp => hD.inT2 (sub2 ha hb hp)))
      have hc := hS _ hsub hag
      have hdisj : Disjoint Y {a, b} := disjoint_left.mpr fun p hp hp' =>
        disjoint_left.mp hD.disj (hY hp) (sub2 ha hb hp')
      have hyn : y ∉ Y ∪ {a, b} := by
        simp only [mem_union, mem_insert, mem_singleton, not_or]
        exact ⟨fun h => by have := hYlt y h; omega, by omega, by omega⟩
      rw [card_insert_of_notMem hyn, card_union_of_disjoint hdisj, hYc, card_pair (ne_of_lt hab)]
        at hc
      omega
    intro z1 h1 z2 h2 l1 l2
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · exact key z1 h1 z2 h2 l1 h
    · exact key z2 h2 z1 h1 l2 h
  obtain ⟨Z, hZsub, hZc, hZgt, hZi⟩ := hbot
  have hZB : Z ⊆ B.leaves := hZsub.resolve_right fun hZ' => by
    obtain ⟨a, ha, b, hb, hab⟩ := one_lt_card.mp (by omega : 1 < Z.card)
    exact hab (up1 a (hZ' ha) b (hZ' hb) (hZgt a ha) (hZgt b hb))
  have dn1 : ∀ x1 ∈ B'.leaves, ∀ x2 ∈ B'.leaves, x1 < y → x2 < y → x1 = x2 := by
    have key : ∀ a ∈ B'.leaves, ∀ b ∈ B'.leaves, a < b → b < y → False := by
      intro a ha b hb hab hby
      have hag := ext2 hD.swap (sub2 ha hb) hZB
        (by intro p hp; simp only [mem_insert, mem_singleton] at hp; rcases hp with rfl | rfl <;> omega)
        hZgt decAt_two hZi
      have hsub : insert y ({a, b} ∪ Z) ⊆ T.leaves :=
        insert_subset hD.cmem (union_subset (fun p hp => hD.inT2 (sub2 ha hb hp))
          (fun p hp => hD.inT1 (hZB hp)))
      have hc := hS _ hsub hag
      have hdisj : Disjoint {a, b} Z := disjoint_left.mpr fun p hp hp' =>
        disjoint_left.mp hD.disj (hZB hp') (sub2 ha hb hp)
      have hyn : y ∉ {a, b} ∪ Z := by
        simp only [mem_union, mem_insert, mem_singleton, not_or]
        exact ⟨⟨by omega, by omega⟩, fun h => by have := hZgt y h; omega⟩
      rw [card_insert_of_notMem hyn, card_union_of_disjoint hdisj, hZc, card_pair (ne_of_lt hab)]
        at hc
      omega
    intro x1 h1 x2 h2 l1 l2
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · exact key x1 h1 x2 h2 h l2
    · exact key x2 h2 x1 h1 h l1
  obtain ⟨x, hx, hxy⟩ := hmix.2.2.1
  obtain ⟨z, hz, hyz⟩ := hmix.2.2.2
  refine ⟨x, z, hxy, hyz, ?_⟩
  ext p
  simp only [mem_insert, mem_singleton]
  constructor
  · intro hp
    have hpy : p ≠ y := fun e => hD.c_nmem2 (by rw [← e]; exact hp)
    rcases lt_or_gt_of_ne hpy with h | h
    · exact Or.inl (dn1 p hp x hx h hxy)
    · exact Or.inr (up1 p hp z hz h hyz)
  · rintro (rfl | rfl)
    · exact hx
    · exact hz

/-- A leaf of `M` (mixed, top- and bottom-critical) has a cherry `{x, z}` with `x < y < z` as
one branch. -/
lemma ch_of_M (hT : T.WF) (hS : Small T (r + 1)) (hr : 3 ≤ r) {y : ℕ} {B1 B2 : BT}
    (hD : Dec T y B1 B2) (hmix : mixed y B1.leaves B2.leaves) (htop : topC T r y B1.leaves B2.leaves)
    (hbot : botC T r y B1.leaves B2.leaves) : ∃ x z, x < y ∧ y < z ∧ Ch T y x z := by
  obtain ⟨Y, hYs, hYc, hYlt, hYd⟩ := htop
  rcases hYs with hY | hY
  · obtain ⟨x, z, h1, h2, h3⟩ := cherry_core hT hS hr hD hY hYc hYlt hYd hmix hbot
    exact ⟨x, z, h1, h2, ch_of_dec hD h3 (by omega)⟩
  · obtain ⟨x, z, h1, h2, h3⟩ := cherry_core hT hS hr hD.swap hY hYc hYlt hYd
      (mixed_comm.mp hmix) (botC_comm.mp hbot)
    exact ⟨x, z, h1, h2, ch_of_dec hD.swap h3 (by omega)⟩

/-- An agreement set with `r` leaves in `M`, extended by the outer cherry leaves of its
smallest and largest leaf, gives an agreement set with `r + 2` leaves: impossible. -/
lemma M_ext (hT : T.WF) (hS : Small T (r + 1)) (hr : 3 ≤ r) {S : Finset ℕ} (hSs : S ⊆ T.leaves)
    (hag : AgS T S) (hcard : S.card = r)
    (cherry : ∀ y ∈ S, ∃ x z, x < y ∧ y < z ∧ Ch T y x z)
    (nm : ∀ s ∈ S, ∀ y x z, Ch T y x z → s ≠ x ∧ s ≠ z)
    (disj : ∀ y ∈ S, ∀ y' ∈ S, y ≠ y' → ∀ x z x' z', Ch T y x z → Ch T y' x' z' →
      x ≠ x' ∧ x ≠ z' ∧ z ≠ x' ∧ z ≠ z') : False := by
  have hne : S.Nonempty := card_pos.mp (by omega)
  obtain ⟨c1, m1, lo⟩ : ∃ c ∈ S, ∀ y ∈ S, c ≤ y :=
    ⟨S.min' hne, min'_mem S hne, fun y hy => min'_le S y hy⟩
  obtain ⟨cr, mr, hi⟩ : ∃ c ∈ S, ∀ y ∈ S, y ≤ c :=
    ⟨S.max' hne, max'_mem S hne, fun y hy => le_max' S y hy⟩
  have h1r : c1 < cr := by
    obtain ⟨a, ha, b, hb, hab⟩ := one_lt_card.mp (by omega : 1 < S.card)
    rcases lt_or_gt_of_ne hab with h | h
    · exact lt_of_le_of_lt (lo a ha) (lt_of_lt_of_le h (hi b hb))
    · exact lt_of_le_of_lt (lo b hb) (lt_of_lt_of_le h (hi a ha))
  obtain ⟨x, z1, hx, hz1, hc1⟩ := cherry c1 m1
  obtain ⟨x2, z, hx2, hz, hcr⟩ := cherry cr mr
  have xS : ∀ s ∈ S, s ≠ x ∧ s ≠ z1 := fun s hs => nm s hs c1 x z1 hc1
  have zS : ∀ s ∈ S, s ≠ x2 ∧ s ≠ z := fun s hs => nm s hs cr x2 z hcr
  obtain ⟨dxx2, dxz, dz1x2, dz1z⟩ := disj c1 m1 cr mr (ne_of_lt h1r) x z1 x2 z hc1 hcr
  have xlt : ∀ s ∈ S, x < s := fun s hs => lt_of_lt_of_le hx (lo s hs)
  have zgt : ∀ s ∈ S, s < z := fun s hs => lt_of_le_of_lt (hi s hs) hz
  have hxS : x ∉ S := fun h => by have := xlt x h; omega
  have hzS : z ∉ S := fun h => by have := zgt z h; omega
  have hxz : x < z := lt_trans hx (lt_trans h1r hz)
  have xT := hc1.mu
  have zT := hcr.mv
  have c1T := hSs m1
  have crT := hSs mr
  have hag' : AgS T (insert x (insert z S)) := by
    have bnd : ∀ p ∈ insert x (insert z S), x ≤ p ∧ p ≤ z := by
      intro p hp
      rcases mem_insert.mp hp with rfl | hp
      · omega
      rcases mem_insert.mp hp with rfl | hp
      · omega
      · exact ⟨(xlt p hp).le, (zgt p hp).le⟩
    intro a ha b hb d hd e he e1 e2 e3
    have bnda := bnd a ha
    have bnde := bnd e he
    have hb' : b ∈ S := by
      rcases mem_insert.mp hb with h | hb
      · omega
      rcases mem_insert.mp hb with h | hb
      · omega
      · exact hb
    have hd' : d ∈ S := by
      rcases mem_insert.mp hd with h | hd
      · omega
      rcases mem_insert.mp hd with h | hd
      · omega
      · exact hd
    have ha' : a = x ∨ a ∈ S := by
      rcases mem_insert.mp ha with h | ha
      · exact Or.inl h
      rcases mem_insert.mp ha with h | ha
      · omega
      · exact Or.inr ha
    have he' : e = z ∨ e ∈ S := by
      rcases mem_insert.mp he with h | he
      · omega
      rcases mem_insert.mp he with h | he
      · exact Or.inl h
      · exact Or.inr he
    have bT := hSs hb'
    have dT := hSs hd'
    have f1 := xlt b hb'
    have f2 := xlt d hd'
    have f3 := zgt b hb'
    have f4 := zgt d hd'
    have f5 := lo b hb'
    have f6 := lo d hd'
    have f7 := hi b hb'
    have f8 := hi d hd'
    have bx := xS b hb'
    have dx := xS d hd'
    have bz := zS b hb'
    have dz := zS d hd'
    rcases ha' with hax | ha' <;> rcases he' with hez | he'
    · rw [hax, hez]
      by_cases hb1 : b = c1 <;> by_cases hdr : d = cr
      · rw [hb1, hdr]
        have q := hc1.sp x (Or.inl rfl) cr crT z zT (xS cr mr).1 (xS cr mr).2 (by omega)
          (by omega) (Ne.symm dz1z) (by omega)
        exact Qt_swap12 (Qt_swap q)
      · rw [hb1]
        have q := hc1.sp x (Or.inl rfl) d dT z zT dx.1 dx.2 (by omega) (by omega)
          (Ne.symm dz1z) (by omega)
        exact Qt_swap12 (Qt_swap q)
      · rw [hdr]
        exact hcr.sp z (Or.inr rfl) x xT b bT dxx2 (by omega) (by omega) bz.1 bz.2 (by omega)
      · have q := hag c1 m1 b hb' d hd' cr mr (by omega) e2 (by omega)
        have q1 := (hc1.rep x (Or.inl rfl) b bT d dT cr crT bx.1 bx.2 (by omega) dx.1 dx.2
          (by omega) (xS cr mr).1 (xS cr mr).2 (by omega)).mp q
        have q2 : T.Qt cr d x b := Qt_swap12 (Qt_swap q1)
        have q3 := (hcr.rep z (Or.inr rfl) d dT x xT b bT dz.1 dz.2 (by omega) dxx2 (by omega)
          (by omega) bz.1 bz.2 (by omega)).mp q2
        exact Qt_swap (Qt_swap12 q3)
    · rw [hax]
      have eT := hSs he'
      have ex := xS e he'
      have g1 := xlt e he'
      have g2 := lo e he'
      by_cases hb1 : b = c1
      · rw [hb1]
        have q := hc1.sp x (Or.inl rfl) d dT e eT dx.1 dx.2 (by omega) ex.1 ex.2 (by omega)
        exact Qt_swap12 (Qt_swap q)
      · have q := hag c1 m1 b hb' d hd' e he' (by omega) e2 e3
        exact (hc1.rep x (Or.inl rfl) b bT d dT e eT bx.1 bx.2 (by omega) dx.1 dx.2 (by omega)
          ex.1 ex.2 (by omega)).mp q
    · rw [hez]
      have aT := hSs ha'
      have az := zS a ha'
      have g1 := zgt a ha'
      have g2 := hi a ha'
      by_cases hdr : d = cr
      · rw [hdr]
        exact hcr.sp z (Or.inr rfl) a aT b bT az.1 az.2 (by omega) bz.1 bz.2 (by omega)
      · have q := hag a ha' b hb' d hd' cr mr e1 e2 (by omega)
        have q' : T.Qt cr d a b := Qt_swap12 (Qt_swap q)
        have r' := (hcr.rep z (Or.inr rfl) d dT a aT b bT dz.1 dz.2 (by omega) az.1 az.2
          (by omega) bz.1 bz.2 (by omega)).mp q'
        exact Qt_swap (Qt_swap12 r')
    · exact hag a ha' b hb' d hd' e he' e1 e2 e3
  have := hS _ (insert_subset xT (insert_subset zT hSs)) hag'
  rw [card_insert_of_notMem (by simp [hxS, ne_of_lt hxz]), card_insert_of_notMem hzS, hcard]
    at this
  omega

end M

/-! ### Lemma 4: `U(2) ≤ 5` -/

lemma desc {R : BT} (hR : R.WF)
    (NT : ∀ p ∈ R.leaves, ∀ q ∈ R.leaves, ∀ s ∈ R.leaves, p < q → q < s → ¬ R.trip p q s)
    {X : BT} (hX : Sub X R) (h2 : 2 ≤ X.leaves.card) :
    ∃ d Y, Sub Y X ∧ X.leaves = insert d Y.leaves ∧ d ∉ Y.leaves ∧
      ∀ p ∈ Y.leaves, ∀ q ∈ Y.leaves, R.trip p q d := by
  cases X with
  | leaf a => simp at h2
  | node A B =>
    have hw : (node A B).WF := hX.wf hR
    obtain ⟨-, -, dAB⟩ := hw
    have sR := hX.leaves_subset
    have tr : ∀ p q s, p ∈ (node A B).leaves → q ∈ (node A B).leaves → s ∈ (node A B).leaves →
        (node A B).trip p q s → R.trip p q s := fun p q s hp hq hs h =>
      (hX.trip_iff hR hp hq hs).mpr h
    have mA : ∀ p ∈ A.leaves, p ∈ (node A B).leaves := fun p hp => mem_union_left _ hp
    have mB : ∀ p ∈ B.leaves, p ∈ (node A B).leaves := fun p hp => mem_union_right _ hp
    by_cases hA : 2 ≤ A.leaves.card
    · by_cases hB : 2 ≤ B.leaves.card
      · exfalso
        have key : ∀ a1 ∈ A.leaves, ∀ a2 ∈ A.leaves, ∀ b1 ∈ B.leaves, ∀ b2 ∈ B.leaves,
            a1 < a2 → b1 < b2 → False := by
          intro a1 ha1 a2 ha2 b1 hb1 b2 hb2 h1 h2
          have t1 := tr a1 a2 b2 (mA _ ha1) (mA _ ha2) (mB _ hb2) (trip_LLR ha1 ha2 hb2)
          have t2 := tr b1 b2 a2 (mB _ hb1) (mB _ hb2) (mA _ ha2) (trip_RRL hb1 hb2 ha2)
          have n1 : a2 ≠ b2 := fun e => disjoint_left.mp dAB ha2 (by rw [e]; exact hb2)
          rcases lt_or_gt_of_ne n1 with h | h
          · exact NT a1 (sR (mA _ ha1)) a2 (sR (mA _ ha2)) b2 (sR (mB _ hb2)) h1 h t1
          · exact NT b1 (sR (mB _ hb1)) b2 (sR (mB _ hb2)) a2 (sR (mA _ ha2)) h2 h t2
        obtain ⟨a1, ha1, a2, ha2, ha⟩ := one_lt_card.mp hA
        obtain ⟨b1, hb1, b2, hb2, hb⟩ := one_lt_card.mp hB
        rcases lt_or_gt_of_ne ha with h1 | h1 <;> rcases lt_or_gt_of_ne hb with h2 | h2
        · exact key a1 ha1 a2 ha2 b1 hb1 b2 hb2 h1 h2
        · exact key a1 ha1 a2 ha2 b2 hb2 b1 hb1 h1 h2
        · exact key a2 ha2 a1 ha1 b1 hb1 b2 hb2 h1 h2
        · exact key a2 ha2 a1 ha1 b2 hb2 b1 hb1 h1 h2
      · obtain ⟨d, hd⟩ : ∃ d, B.leaves = {d} :=
          card_eq_one.mp (by have := card_pos.mpr (leaves_nonempty B); omega)
        have hdB : d ∈ B.leaves := by rw [hd]; simp
        refine ⟨d, A, Sub.left B (Sub.refl A), ?_, ?_, ?_⟩
        · rw [leaves_node, hd, union_comm, insert_eq]
        · exact fun h => disjoint_left.mp dAB h hdB
        · intro p hp q hq
          exact tr p q d (mA _ hp) (mA _ hq) (mB _ hdB) (trip_LLR hp hq hdB)
    · obtain ⟨d, hd⟩ : ∃ d, A.leaves = {d} :=
        card_eq_one.mp (by have := card_pos.mpr (leaves_nonempty A); omega)
      have hdA : d ∈ A.leaves := by rw [hd]; simp
      refine ⟨d, B, Sub.right A (Sub.refl B), ?_, ?_, ?_⟩
      · rw [leaves_node, hd, insert_eq]
      · exact fun h => disjoint_left.mp dAB hdA h
      · intro p hp q hq
        exact tr p q d (mB _ hp) (mB _ hq) (mA _ hdA) (trip_RRL hp hq hdA)

lemma NT_of_small {T : BT} (hS : Small T 3) {c : ℕ} {B1 B2 : BT} (hD : Dec T c B1 B2)
    (hcmax : ∀ p ∈ T.leaves, p ≤ c) :
    ∀ p ∈ (node B1 B2).leaves, ∀ q ∈ (node B1 B2).leaves, ∀ s ∈ (node B1 B2).leaves,
      p < q → q < s → ¬ (node B1 B2).trip p q s := by
  intro p hp q hq s hs h1 h2 t
  have hsc : s < c := lt_of_le_of_ne (hcmax s (hD.inT hs)) (fun e => hD.c_nmem (e ▸ hs))
  have q4 : T.Qt p q s c := Qt_swap34 ((hD.qt_c hp hq hs).mpr t)
  have hsub : ({p, q, s, c} : Finset ℕ) ⊆ T.leaves := by
    intro x hx
    simp only [mem_insert, mem_singleton] at hx
    rcases hx with rfl | rfl | rfl | rfl
    · exact hD.inT hp
    · exact hD.inT hq
    · exact hD.inT hs
    · exact hD.cmem
  have := hS _ hsub (agS4 h1 h2 hsc q4)
  rw [card4 (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)] at this
  omega

lemma L4_core {T : BT} (hS : Small T 3) {c : ℕ} {B1 B2 : BT} (hD : Dec T c B1 B2)
    (hcmax : ∀ p ∈ T.leaves, p ≤ c) {d d' d'' e f : ℕ} {Y1 Y2 Y3 : Finset ℕ}
    (hY1 : Y1 ⊆ (node B1 B2).leaves) (hY2 : Y2 ⊆ Y1) (hY3 : Y3 ⊆ Y2)
    (hd : d ∈ (node B1 B2).leaves) (hd' : d' ∈ Y1) (hd'' : d'' ∈ Y2) (he : e ∈ Y3) (hf : f ∈ Y3)
    (nd : d ∉ Y1) (nd' : d' ∉ Y2) (nd'' : d'' ∉ Y3) (hef : e < f)
    (t1 : ∀ p ∈ Y1, ∀ q ∈ Y1, (node B1 B2).trip p q d)
    (t2 : ∀ p ∈ Y2, ∀ q ∈ Y2, (node B1 B2).trip p q d')
    (t3 : ∀ p ∈ Y3, ∀ q ∈ Y3, (node B1 B2).trip p q d'') : False := by
  have NT := NT_of_small hS hD hcmax
  have nt2 : ∀ p ∈ (node B1 B2).leaves, ∀ q ∈ (node B1 B2).leaves, ∀ s ∈ (node B1 B2).leaves,
      (node B1 B2).trip p q s → ¬ (p < q ∧ q < s) ∧ ¬ (q < p ∧ p < s) :=
    fun p hp q hq s hs t => ⟨fun h => NT p hp q hq s hs h.1 h.2 t,
      fun h => NT q hq p hp s hs h.1 h.2 (trip_symm t)⟩
  have four : ∀ p q s t, p ∈ (node B1 B2).leaves → q ∈ (node B1 B2).leaves →
      s ∈ (node B1 B2).leaves → t ∈ (node B1 B2).leaves → p ≠ q → s ≠ t → p < s → p < t →
      q < s → q < t → (node B1 B2).Qt p q s t → False := by
    intro p q s t hp hq hs ht hpq hst h1 h2 h3 h4 qq
    have q4 : T.Qt p q s t := (hD.qt_in hp hq hs ht).mpr qq
    have hsub : ({p, q, s, t} : Finset ℕ) ⊆ T.leaves := by
      intro x hx
      simp only [mem_insert, mem_singleton] at hx
      rcases hx with rfl | rfl | rfl | rfl
      · exact hD.inT hp
      · exact hD.inT hq
      · exact hD.inT hs
      · exact hD.inT ht
    have := hS _ hsub (agS4' hpq hst h1 h2 h3 h4 q4)
    rw [card4 hpq (by omega) (by omega) (by omega) (by omega) hst] at this
    omega
  have e2 := hY3 he
  have f2 := hY3 hf
  have e1 := hY2 e2
  have f1 := hY2 f2
  have d''1 := hY2 hd''
  have r1 : ∀ p ∈ Y1, p ∈ (node B1 B2).leaves := fun p hp => hY1 hp
  have n1 : d ≠ d' := fun h => nd (h ▸ hd')
  have n2 : d ≠ d'' := fun h => nd (h ▸ d''1)
  have n3 : d ≠ e := fun h => nd (h ▸ e1)
  have n4 : d ≠ f := fun h => nd (h ▸ f1)
  have n5 : d' ≠ d'' := fun h => nd' (h ▸ hd'')
  have n6 : d' ≠ e := fun h => nd' (h ▸ e2)
  have n7 : d' ≠ f := fun h => nd' (h ▸ f2)
  have n8 : d'' ≠ e := fun h => nd'' (h ▸ he)
  have n9 : d'' ≠ f := fun h => nd'' (h ▸ hf)
  have k3 := nt2 e (r1 e e1) f (r1 f f1) d'' (r1 d'' d''1) (t3 e he f hf)
  have k2 := nt2 d'' (r1 d'' d''1) e (r1 e e1) d' (r1 d' hd') (t2 d'' hd'' e e2)
  have k1 := nt2 e (r1 e e1) d' (r1 d' hd') d hd (t1 e e1 d' hd')
  have Q1 : (node B1 B2).Qt d' d'' e f := Or.inr ⟨t2 e e2 f f2, t3 e he f hf⟩
  have Q2 : (node B1 B2).Qt d d' d'' f := Or.inr ⟨t1 d'' d''1 f f1, t2 d'' hd'' f f2⟩
  rcases lt_or_gt_of_ne n8 with h | h
  · exact four d' d'' e f (r1 d' hd') (r1 d'' d''1) (r1 e e1) (r1 f f1) n5 (ne_of_lt hef)
      (by omega) (by omega) h (by omega) Q1
  · exact four d d' d'' f hd (r1 d' hd') (r1 d'' d''1) (r1 f f1) n1 n9
      (by omega) (by omega) (by omega) (by omega) Q2

/-- **Lemma 4.** `U(2) ≤ 5`: a tree with six leaves has an agreement set with four leaves. -/
lemma lemma4 {T : BT} (hT : T.WF) (hS : Small T 3) : T.leaves.card ≤ 5 := by
  by_contra hlt
  push Not at hlt
  have hne := leaves_nonempty T
  have hc : T.leaves.max' hne ∈ T.leaves := max'_mem _ _
  have hcmax : ∀ p ∈ T.leaves, p ≤ T.leaves.max' hne := fun p hp => le_max' _ p hp
  obtain ⟨B1, B2, hD⟩ := dec_exists hT hc (by omega)
  have hRcard : 5 ≤ (node B1 B2).leaves.card := by
    rw [leaves_node, hD.lv, card_erase_of_mem hc]; omega
  have NT := NT_of_small hS hD hcmax
  obtain ⟨d, Y1, s1, e1, n1, t1⟩ := desc hD.wfR NT (Sub.refl _) (by omega)
  have c1 : 4 ≤ Y1.leaves.card := by
    rw [e1, card_insert_of_notMem n1] at hRcard; omega
  obtain ⟨d', Y2, s2, e2, n2, t2⟩ := desc hD.wfR NT s1 (by omega)
  have c2 : 3 ≤ Y2.leaves.card := by
    rw [e2, card_insert_of_notMem n2] at c1; omega
  obtain ⟨d'', Y3, s3, e3, n3, t3⟩ := desc hD.wfR NT (s2.trans s1) (by omega)
  have c3 : 2 ≤ Y3.leaves.card := by
    rw [e3, card_insert_of_notMem n3] at c2; omega
  obtain ⟨e, he, f, hf, hef⟩ := one_lt_card.mp (by omega : 1 < Y3.leaves.card)
  have hY1 : Y1.leaves ⊆ (node B1 B2).leaves := by rw [e1]; exact subset_insert _ _
  have hY2 : Y2.leaves ⊆ Y1.leaves := by rw [e2]; exact subset_insert _ _
  have hY3 : Y3.leaves ⊆ Y2.leaves := by rw [e3]; exact subset_insert _ _
  have hd : d ∈ (node B1 B2).leaves := by rw [e1]; exact mem_insert_self _ _
  have hd' : d' ∈ Y1.leaves := by rw [e2]; exact mem_insert_self _ _
  have hd'' : d'' ∈ Y2.leaves := by rw [e3]; exact mem_insert_self _ _
  rcases lt_or_gt_of_ne hef with h | h
  · exact L4_core hS hD hcmax hY1 hY2 hY3 hd hd' hd'' he hf n1 n2 n3 h t1 t2 t3
  · exact L4_core hS hD hcmax hY1 hY2 hY3 hd hd' hd'' hf he n1 n2 n3 h t1 t2 t3

/-! ### Proposition 6 and the upper bound -/

lemma agS_small {T : BT} {S : Finset ℕ} (h : S.card ≤ 3) : AgS T S := by
  intro a ha b hb c hc d hd h1 h2 h3
  have hsub : ({a, b, c, d} : Finset ℕ) ⊆ S := by
    intro x hx
    simp only [mem_insert, mem_singleton] at hx
    rcases hx with rfl | rfl | rfl | rfl <;> assumption
  have := card_le_card hsub
  rw [card4 (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)] at this
  omega

lemma base1 {T : BT} (hS : Small T 2) : T.leaves.card ≤ 2 := by
  by_contra h
  obtain ⟨S, hS3, hSc⟩ := exists_subset_card_eq (show 3 ≤ T.leaves.card by omega)
  have := hS S hS3 (agS_small (by omega))
  omega

/-- The induced tree on a set of leaves inherits a bound on the agreement sets. -/
lemma restrict_small {T : BT} (hT : T.WF) {s : Finset ℕ} (hs : s ⊆ T.leaves) (hne : s.Nonempty)
    {k : ℕ} (h : ∀ S ⊆ s, AgS T S → S.card ≤ k) : ∃ T' : BT, T'.WF ∧ T'.leaves = s ∧ Small T' k := by
  obtain ⟨T', w, lv, tr⟩ := restrict_exists hT hs hne
  refine ⟨T', w, lv, fun S hS hag => h S (lv ▸ hS) ?_⟩
  have m : ∀ x ∈ S, x ∈ s := fun x hx => lv ▸ hS hx
  intro a ha b hb c hc d hd h1 h2 h3
  have q := hag a ha b hb c hc d hd h1 h2 h3
  unfold Qt at q ⊢
  rwa [tr a (m a ha) b (m b hb) c (m c hc), tr a (m a ha) b (m b hb) d (m d hd),
    tr c (m c hc) d (m d hd) a (m a ha), tr c (m c hc) d (m d hd) b (m b hb)] at q

open Classical in
/-- A chosen pair of branches of each leaf. -/
noncomputable def br (T : BT) (c : ℕ) : BT × BT :=
  if h : ∃ B : BT × BT, Dec T c B.1 B.2 then h.choose else (leaf 0, leaf 0)

lemma br_dec {T : BT} (hT : T.WF) {c : ℕ} (hc : c ∈ T.leaves) (h3 : 3 ≤ T.leaves.card) :
    Dec T c (br T c).1 (br T c).2 := by
  have h : ∃ B : BT × BT, Dec T c B.1 B.2 := by
    obtain ⟨B1, B2, hD⟩ := dec_exists hT hc h3
    exact ⟨(B1, B2), hD⟩
  rw [br, dif_pos h]; exact h.choose_spec

lemma pell_succ_succ (n : ℕ) : pell (n + 2) = 2 * pell (n + 1) + pell n := rfl

lemma pell_mono : ∀ n, pell n ≤ pell (n + 1)
  | 0 => by decide
  | n + 1 => by rw [pell_succ_succ]; have := pell_mono n; omega

lemma pell_ge : ∀ n, 4 ≤ n → 12 ≤ pell n
  | 0, h => by omega
  | 1, h => by omega
  | 2, h => by omega
  | 3, h => by omega
  | 4, _ => by decide
  | n + 5, _ => le_trans (pell_ge (n + 4) (by omega)) (pell_mono (n + 4))

/-- **Proposition 6** (the inductive step): `U(r) ≤ 2 U(r-1) + U(r-2)` for `r ≥ 3`. -/
lemma upper_step (r : ℕ) (hr : 3 ≤ r)
    (IH : ∀ r' < r, 1 ≤ r' → ∀ T : BT, T.WF → Small T (r' + 1) → T.leaves.card ≤ pell (r' + 1))
    (T : BT) (hT : T.WF) (hS : Small T (r + 1)) : T.leaves.card ≤ pell (r + 1) := by
  by_cases h6 : T.leaves.card ≤ 5
  · have := pell_ge (r + 1) (by omega); omega
  push Not at h6
  classical
  have hDex : ∀ c ∈ T.leaves, Dec T c (br T c).1 (br T c).2 := fun c hc =>
    br_dec hT hc (by omega)
  set inM : ℕ → Prop := fun c => mixed c (br T c).1.leaves (br T c).2.leaves ∧
    topC T r c (br T c).1.leaves (br T c).2.leaves ∧ botC T r c (br T c).1.leaves (br T c).2.leaves
    with hinM
  set inL : ℕ → Prop := fun c => upF c (br T c).1.leaves (br T c).2.leaves ∧
    ¬ (mixed c (br T c).1.leaves (br T c).2.leaves ∧ topC T r c (br T c).1.leaves (br T c).2.leaves)
    with hinL
  set L := T.leaves.filter inL with hL
  set M := T.leaves.filter inM with hM
  set H := T.leaves.filter (fun c => ¬ inL c ∧ ¬ inM c) with hH
  have hLM : ∀ c, inL c → ¬ inM c := fun c h1 h2 => h1.2 ⟨h2.1, h2.2.1⟩
  have e : T.leaves = L ∪ M ∪ H := by
    ext c
    simp only [hL, hM, hH, mem_union, mem_filter]
    constructor
    · intro hc
      by_cases h1 : inL c
      · exact Or.inl (Or.inl ⟨hc, h1⟩)
      · by_cases h2 : inM c
        · exact Or.inl (Or.inr ⟨hc, h2⟩)
        · exact Or.inr ⟨hc, h1, h2⟩
    · rintro ((⟨h, -⟩ | ⟨h, -⟩) | ⟨h, -⟩) <;> exact h
  have d1 : Disjoint L M := by
    rw [disjoint_left]; intro c h1 h2
    exact hLM c (mem_filter.mp h1).2 (mem_filter.mp h2).2
  have d2 : Disjoint (L ∪ M) H := by
    rw [disjoint_left]; intro c h1 h2
    have h2' := (mem_filter.mp h2).2
    rcases mem_union.mp h1 with h | h
    · exact h2'.1 (mem_filter.mp h).2
    · exact h2'.2 (mem_filter.mp h).2
  have hcard : T.leaves.card = L.card + M.card + H.card := by
    rw [e, card_union_of_disjoint d2, card_union_of_disjoint d1]
  have h5 : 5 ≤ T.leaves.card := by omega
  have hr1 : r - 1 + 1 = r := by omega
  have hr2 : r - 2 + 1 = r - 1 := by omega
  -- the set `L`
  have bL : L.card ≤ pell r := by
    rcases L.eq_empty_or_nonempty with h | h
    · rw [h, card_empty]; exact Nat.zero_le _
    obtain ⟨T', w, lv, sm⟩ := restrict_small hT (filter_subset _ _) h (k := r) (by
      intro S hSL hag
      by_contra hc
      push Not at hc
      obtain ⟨S0, hS0, hS0c⟩ := exists_subset_card_eq (show r + 1 ≤ S.card by omega)
      obtain ⟨c, hcS, hc⟩ := L5a hT hS hr (hS0.trans (hSL.trans (filter_subset _ _)))
        (hag.mono hS0) hS0c
      have hcL := mem_filter.mp (hSL (hS0 hcS))
      rcases hc _ _ (hDex c hcL.1) with h1 | h1
      · exact h1 hcL.2.1
      · exact hcL.2.2 h1)
    have := IH (r - 1) (by omega) (by omega) T' w (by rw [hr1]; exact sm)
    rwa [hr1, lv] at this
  -- the set `H`
  have bH : H.card ≤ pell r := by
    rcases H.eq_empty_or_nonempty with h | h
    · rw [h, card_empty]; exact Nat.zero_le _
    obtain ⟨T', w, lv, sm⟩ := restrict_small hT (filter_subset _ _) h (k := r) (by
      intro S hSH hag
      by_contra hc
      push Not at hc
      obtain ⟨S0, hS0, hS0c⟩ := exists_subset_card_eq (show r + 1 ≤ S.card by omega)
      obtain ⟨c, hcS, hc⟩ := L5b hT hS hr (hS0.trans (hSH.trans (filter_subset _ _)))
        (hag.mono hS0) hS0c
      have hcH := mem_filter.mp (hSH (hS0 hcS))
      have hD := hDex c hcH.1
      have hup := up_or_lo (leaves_nonempty _) (leaves_nonempty _) hD.c_nmem1 hD.c_nmem2
      have nL : upF c (br T c).1.leaves (br T c).2.leaves →
          mixed c (br T c).1.leaves (br T c).2.leaves ∧ topC T r c (br T c).1.leaves (br T c).2.leaves :=
        fun hu => by by_contra h; exact hcH.2.1 ⟨hu, h⟩
      have nM := hcH.2.2
      rcases hc _ _ hD with h1 | ⟨hmx, hbt⟩
      · rcases hup with hu | hl
        · exact h1 (mixed_up (nL hu).1).2
        · exact h1 hl
      · exact nM ⟨hmx, (nL (mixed_up hmx).1).2, hbt⟩)
    have := IH (r - 1) (by omega) (by omega) T' w (by rw [hr1]; exact sm)
    rwa [hr1, lv] at this
  -- the set `M`
  have bM : M.card ≤ pell (r - 1) := by
    rcases M.eq_empty_or_nonempty with h | h
    · rw [h, card_empty]; exact Nat.zero_le _
    obtain ⟨T', w, lv, sm⟩ := restrict_small hT (filter_subset _ _) h (k := r - 1) (by
      intro S hSM hag
      by_contra hc
      push Not at hc
      obtain ⟨S0, hS0, hS0c⟩ := exists_subset_card_eq (show r ≤ S.card by omega)
      have inMS : ∀ y ∈ S0, y ∈ T.leaves ∧ inM y := fun y hy => mem_filter.mp (hSM (hS0 hy))
      have nm : ∀ s ∈ S0, ∀ y x z, Ch T y x z → s ≠ x ∧ s ≠ z := by
        intro s hs y x z hc
        have hmx := (inMS s hs).2.1
        constructor
        · rintro rfl; exact notMixed hT hc (hDex s hc.mu) hmx
        · rintro rfl; exact notMixed hT hc.symm (hDex s hc.mv) hmx
      refine M_ext hT hS hr (hS0.trans (hSM.trans (filter_subset _ _))) (hag.mono hS0) hS0c
        ?_ nm ?_
      · intro y hy
        obtain ⟨hyT, hmx, htop, hbot⟩ := inMS y hy
        exact ch_of_M hT hS hr (hDex y hyT) hmx htop hbot
      · intro y hy y' hy' hyy x z x' z' hc hc'
        refine ⟨?_, ?_, ?_, ?_⟩
        · intro e
          rw [← e] at hc'
          exact ch_disj hT h5 hc hc' hyy (nm y' hy' y x z hc).2 (nm y hy y' x z' hc').2
        · intro e
          have hc'' := hc'.symm
          rw [← e] at hc''
          exact ch_disj hT h5 hc hc'' hyy (nm y' hy' y x z hc).2 (nm y hy y' x' z' hc').1
        · intro e
          have hc'' := hc.symm
          rw [e] at hc''
          exact ch_disj hT h5 hc'' hc' hyy (nm y' hy' y x z hc).1 (nm y hy y' x' z' hc').2
        · intro e
          have hc1 := hc.symm
          have hc2 := hc'.symm
          rw [e] at hc1
          exact ch_disj hT h5 hc1 hc2 hyy (nm y' hy' y x z hc).1 (nm y hy y' x' z' hc').1)
    have := IH (r - 2) (by omega) (by omega) T' w (by rw [hr2]; exact sm)
    rwa [hr2, lv] at this
  have hp : pell (r + 1) = 2 * pell r + pell (r - 1) := by
    rw [show r + 1 = (r - 1) + 2 by omega, pell_succ_succ, show r - 1 + 1 = r by omega]
  omega

/-- **Upper bound.** A tree all of whose agreement sets have at most `r + 1` leaves has at most
`p_{r+1}` leaves. -/
theorem upper_bound : ∀ r, 1 ≤ r → ∀ T : BT, T.WF → Small T (r + 1) →
    T.leaves.card ≤ pell (r + 1) := by
  intro r
  induction r using Nat.strong_induction_on with
  | _ r IH =>
    intro hr T hT hS
    rcases Nat.lt_or_ge r 3 with h | h
    · interval_cases r
      · exact base1 hS
      · exact lemma4 hT hS
    · exact upper_step r h (fun r' hr' h1 => IH r' hr' h1) T hT hS

end OneCat

-- ===== Part: Main =====

/-!
# Main theorem

`P(m) = p_{m-1} + 1`: the least `n` such that every binary tree with at least `n` leaves (the
leaves are distinct natural numbers) agrees with the caterpillar of the order of the leaves on
some set of `m` leaves. Equivalently `U(r) = p_{r+1}`.
-/

open Finset

namespace OneCat

open BT

/-- The set of `n` such that every tree with at least `n` leaves has a set of `m` leaves on
which it agrees with the caterpillar. -/
def Pset (m : ℕ) : Set ℕ :=
  {n | ∀ T : BT, T.WF → n ≤ T.leaves.card → ∃ S ⊆ T.leaves, S.card = m ∧ AgreeCT T S}

/-- `P(m)`, the least such `n`. -/
noncomputable def Pnum (m : ℕ) : ℕ := sInf (Pset m)

/-- **Theorem 1, upper bound.** If all agreement sets of `T` with the caterpillar have at most
`r + 1` leaves (`r ≥ 1`), then `T` has at most `p_{r+1}` leaves. -/
theorem U_le (r : ℕ) (hr : 1 ≤ r) (T : BT) (hT : T.WF)
    (h : ∀ S ⊆ T.leaves, AgreeCT T S → S.card ≤ r + 1) : T.leaves.card ≤ pell (r + 1) :=
  upper_bound r hr T hT fun S hS hag => h S hS (agree_of_agS hT hag)

/-- **Theorem 1, lower bound.** There is a tree with `p_{r+1}` leaves all of whose agreement
sets with the caterpillar have at most `r + 1` leaves. -/
theorem U_ge (r : ℕ) : ∃ T : BT, T.WF ∧ T.leaves.card = pell (r + 1) ∧
    ∀ S ⊆ T.leaves, AgreeCT T S → S.card ≤ r + 1 := by
  obtain ⟨T, hT, hc, hS⟩ := lower_bound r
  exact ⟨T, hT, hc, fun S hS' hag => hS S hS' (agS_of_agree hag)⟩

lemma mem_Pset {m : ℕ} (hm : 3 ≤ m) : pell (m - 1) + 1 ∈ Pset m := by
  intro T hT hn
  by_contra hno
  push Not at hno
  have h : ∀ S ⊆ T.leaves, AgreeCT T S → S.card ≤ m - 2 + 1 := by
    intro S hS hag
    by_contra hc
    push Not at hc
    obtain ⟨S0, hS0, hS0c⟩ := exists_subset_card_eq (show m ≤ S.card by omega)
    exact hno S0 (hS0.trans hS) hS0c ((agree_iff hT).mpr ((agS_of_agree hag).mono hS0))
  have := U_le (m - 2) (by omega) T hT h
  rw [show m - 2 + 1 = m - 1 by omega] at this
  omega

lemma not_mem_Pset {m n : ℕ} (hm : 3 ≤ m) (hn : n ≤ pell (m - 1)) : n ∉ Pset m := by
  intro hP
  obtain ⟨T, hT, hc, hS⟩ := U_ge (m - 2)
  rw [show m - 2 + 1 = m - 1 by omega] at hc
  obtain ⟨S, hSs, hSc, hag⟩ := hP T hT (by omega)
  have := hS S hSs hag
  omega

/-- **Theorem 1.** `P(m) = p_{m-1} + 1` for `m ≥ 3` (the manuscript states it for `m ≥ 4`). -/
theorem Pnum_eq (m : ℕ) (hm : 3 ≤ m) : Pnum m = pell (m - 1) + 1 := by
  apply le_antisymm (Nat.sInf_le (mem_Pset hm))
  apply le_csInf ⟨_, mem_Pset hm⟩
  intro n hn
  by_contra h
  exact not_mem_Pset hm (by omega) hn

/-- **Corollary 2 (the form for a fixed number of leaves).** For `m ≥ 3` and `n ≥ 1`: every
tree with exactly `n` leaves has a set of `m` leaves on which it agrees with the caterpillar if
and only if `n > p_{m-1}`. -/
theorem exact_iff (m n : ℕ) (hm : 3 ≤ m) (hn : 1 ≤ n) :
    (∀ T : BT, T.WF → T.leaves.card = n → ∃ S ⊆ T.leaves, S.card = m ∧ AgreeCT T S) ↔
      pell (m - 1) < n := by
  constructor
  · intro h
    by_contra hle
    push Not at hle
    obtain ⟨T, hT, hc, hS⟩ := U_ge (m - 2)
    rw [show m - 2 + 1 = m - 1 by omega] at hc
    obtain ⟨s, hs, hsc⟩ := exists_subset_card_eq (show n ≤ T.leaves.card by omega)
    have hne : s.Nonempty := card_pos.mp (by omega)
    obtain ⟨T', hT', lv, sm⟩ := restrict_small hT hs hne (k := m - 2 + 1)
      (fun S hS0 hag => hS S (hS0.trans hs) (agree_of_agS hT hag))
    obtain ⟨S, hSs, hSc, hag⟩ := h T' hT' (by rw [lv, hsc])
    have := sm S hSs (agS_of_agree hag)
    omega
  · intro hlt T hT hc
    exact mem_Pset hm T hT (by omega)

end OneCat

-- ===== Part: Glue =====

/-!
# Renaming leaves, and gluing arbitrary blocks to a path

* `BT.map f`: the tree with the leaf `x` renamed to `f x`. For `f` strictly increasing on the
  leaves the triples, quartets, chains and agreement sets are carried over (`trip_map`,
  `IncB_map`, `DecB_map`, `small_map`).
* `ren T o`: the renaming of the leaves of `T` by their ranks, onto `o, …, o + |T| - 1`.
* `gcomb B n`: the blocks `B 0, …, B n` attached to a path, and the bound for its agreement sets
  in terms of the chains in the blocks (`gcomb_bound`), the generalization of `comb_bound`.
-/

open Finset

namespace OneCat

open BT

/-! ### Renaming leaves -/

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

lemma Qt_map {f : ℕ → ℕ} {T : BT} (hf : Set.InjOn f T.leaves) {a b c d : ℕ}
    (ha : a ∈ T.leaves) (hb : b ∈ T.leaves) (hc : c ∈ T.leaves) (hd : d ∈ T.leaves) :
    (T.map f).Qt (f a) (f b) (f c) (f d) ↔ T.Qt a b c d := by
  unfold Qt
  rw [trip_map hf ha hb hc, trip_map hf ha hb hd, trip_map hf hc hd ha, trip_map hf hc hd hb]

/-- The leaves of `T` whose images lie in `C'`. -/
def pull (f : ℕ → ℕ) (T : BT) (C' : Finset ℕ) : Finset ℕ := T.leaves.filter (fun x => f x ∈ C')

lemma pull_card {f : ℕ → ℕ} {T : BT} {C' : Finset ℕ} (h : C' ⊆ (T.map f).leaves) :
    C'.card ≤ (pull f T C').card := by
  have : C' ⊆ (pull f T C').image f := by
    intro y hy
    have := h hy
    rw [leaves_map] at this
    obtain ⟨x, hx, rfl⟩ := mem_image.mp this
    exact mem_image_of_mem f (mem_filter.mpr ⟨hx, hy⟩)
  exact (card_le_card this).trans card_image_le

lemma IncB_map {f : ℕ → ℕ} {T : BT} (hf : StrictMonoOn f T.leaves) {k : ℕ} (h : IncB T k) :
    IncB (T.map f) k := by
  intro C' hC
  refine (pull_card hC.1).trans (h _ ⟨filter_subset _ _, ?_⟩)
  intro u hu v hv w hw hvw h1 h2
  obtain ⟨hu1, hu2⟩ := mem_filter.mp hu
  obtain ⟨hv1, hv2⟩ := mem_filter.mp hv
  obtain ⟨hw1, hw2⟩ := mem_filter.mp hw
  have t := hC.2 (f u) hu2 (f v) hv2 (f w) hw2 (fun e => hvw (hf.injOn hv1 hw1 e))
    (hf hu1 hv1 h1) (hf hu1 hw1 h2)
  exact (trip_map hf.injOn hv1 hw1 hu1).mp t

lemma DecB_map {f : ℕ → ℕ} {T : BT} (hf : StrictMonoOn f T.leaves) {k : ℕ} (h : DecB T k) :
    DecB (T.map f) k := by
  intro C' hC
  refine (pull_card hC.1).trans (h _ ⟨filter_subset _ _, ?_⟩)
  intro u hu v hv w hw hvw h1 h2
  obtain ⟨hu1, hu2⟩ := mem_filter.mp hu
  obtain ⟨hv1, hv2⟩ := mem_filter.mp hv
  obtain ⟨hw1, hw2⟩ := mem_filter.mp hw
  have t := hC.2 (f u) hu2 (f v) hv2 (f w) hw2 (fun e => hvw (hf.injOn hv1 hw1 e))
    (hf hv1 hu1 h1) (hf hw1 hu1 h2)
  exact (trip_map hf.injOn hv1 hw1 hu1).mp t

lemma small_map {f : ℕ → ℕ} {T : BT} (hf : StrictMonoOn f T.leaves) {k : ℕ}
    (h : ∀ S ⊆ T.leaves, AgS T S → S.card ≤ k) :
    ∀ S' ⊆ (T.map f).leaves, AgS (T.map f) S' → S'.card ≤ k := by
  intro S' hS' hag
  refine (pull_card hS').trans (h _ (filter_subset _ _) ?_)
  intro a ha b hb c hc d hd h1 h2 h3
  obtain ⟨ha1, ha2⟩ := mem_filter.mp ha
  obtain ⟨hb1, hb2⟩ := mem_filter.mp hb
  obtain ⟨hc1, hc2⟩ := mem_filter.mp hc
  obtain ⟨hd1, hd2⟩ := mem_filter.mp hd
  exact (Qt_map hf.injOn ha1 hb1 hc1 hd1).mp
    (hag _ ha2 _ hb2 _ hc2 _ hd2 (hf ha1 hb1 h1) (hf hb1 hc1 h2) (hf hc1 hd1 h3))

lemma card_map {f : ℕ → ℕ} {T : BT} (hf : Set.InjOn f T.leaves) :
    (T.map f).leaves.card = T.leaves.card := by
  rw [leaves_map, card_image_of_injOn hf]

/-! ### Renaming by ranks -/

/-- The renaming of the leaves of `T` by their ranks, shifted by `o`. -/
def ren (T : BT) (o : ℕ) (x : ℕ) : ℕ := o + (T.leaves.filter (· < x)).card

lemma ren_strictMonoOn (T : BT) (o : ℕ) : StrictMonoOn (ren T o) T.leaves := by
  intro x hx y hy hxy
  unfold ren
  apply Nat.add_lt_add_left
  apply card_lt_card
  refine ⟨fun z hz => ?_, fun h => ?_⟩
  · obtain ⟨h1, h2⟩ := mem_filter.mp hz
    exact mem_filter.mpr ⟨h1, lt_trans h2 hxy⟩
  · have := (mem_filter.mp (h (mem_filter.mpr ⟨hx, hxy⟩))).2
    exact lt_irrefl _ this

lemma ren_leaves (T : BT) (o : ℕ) : (T.map (ren T o)).leaves = Ico o (o + T.leaves.card) := by
  have hinj := (ren_strictMonoOn T o).injOn
  apply eq_of_subset_of_card_le
  · rw [leaves_map]
    intro y hy
    obtain ⟨x, hx, rfl⟩ := mem_image.mp hy
    rw [mem_Ico]
    unfold ren
    refine ⟨Nat.le_add_right _ _, Nat.add_lt_add_left (card_lt_card ⟨filter_subset _ _, ?_⟩) o⟩
    intro h
    exact lt_irrefl _ (mem_filter.mp (h hx)).2
  · rw [card_map hinj, Nat.card_Ico]; omega

/-! ### Gluing blocks to a path -/

/-- `gcomb B n`: the blocks `B 0, …, B n` attached to a path. -/
def gcomb (B : ℕ → BT) : ℕ → BT
  | 0 => B 0
  | k + 1 => node (gcomb B k) (B (k + 1))

/-- The blocks `B 0, …, B n` are trees with distinct leaves, and a monotone index function
`ix` tells the block of each leaf. So all leaves of a block are smaller than those of the
next one. -/
structure Blocks (B : ℕ → BT) (ix : ℕ → ℕ) (n : ℕ) : Prop where
  wf : ∀ l ≤ n, (B l).WF
  hix : ∀ l ≤ n, ∀ x ∈ (B l).leaves, ix x = l
  mono : Monotone ix

variable {B : ℕ → BT} {ix : ℕ → ℕ} {n : ℕ}

lemma gcomb_props (hB : Blocks B ix n) : ∀ k, k ≤ n → (gcomb B k).WF ∧
    (∀ x, x ∈ (gcomb B k).leaves ↔ (ix x ≤ k ∧ x ∈ (B (ix x)).leaves)) ∧
    (gcomb B k).leaves.card = ∑ l ∈ range (k + 1), (B l).leaves.card
  | 0, h0 => by
    refine ⟨hB.wf 0 h0, fun x => ?_, by simp [gcomb]⟩
    constructor
    · intro hx
      have := hB.hix 0 h0 x hx
      exact ⟨by omega, by rw [this]; exact hx⟩
    · rintro ⟨h1, h2⟩
      have : ix x = 0 := Nat.le_zero.mp h1
      rw [this] at h2; exact h2
  | k + 1, hk => by
    obtain ⟨w, mem, card⟩ := gcomb_props hB k (by omega)
    have hd : Disjoint (gcomb B k).leaves (B (k + 1)).leaves := by
      rw [disjoint_left]; intro x hx hx'
      have := hB.hix (k + 1) hk x hx'
      have := ((mem x).mp hx).1
      omega
    refine ⟨⟨w, hB.wf (k + 1) hk, hd⟩, fun x => ?_, ?_⟩
    · simp only [gcomb, leaves_node, mem_union, mem]
      constructor
      · rintro (⟨h1, h2⟩ | h)
        · exact ⟨by omega, h2⟩
        · have := hB.hix (k + 1) hk x h
          exact ⟨by omega, by rw [this]; exact h⟩
      · rintro ⟨h1, h2⟩
        rcases Nat.lt_or_ge (ix x) (k + 1) with h | h
        · exact Or.inl ⟨by omega, h2⟩
        · have : ix x = k + 1 := by omega
          rw [this] at h2; exact Or.inr h2
    · simp only [gcomb, leaves_node]
      rw [card_union_of_disjoint hd, card, sum_range_succ (fun l => (B l).leaves.card) (k + 1)]

lemma gsub : ∀ k l, l ≤ k → Sub (B l) (gcomb B k)
  | 0, l, hl => by
    have : l = 0 := by omega
    subst this; exact Sub.refl _
  | k + 1, l, hl => by
    rcases Nat.lt_or_ge l (k + 1) with h | h
    · exact Sub.left _ (gsub k l (by omega))
    · have : l = k + 1 := by omega
      subst this; exact Sub.right _ (Sub.refl _)

/-- An agreement set of `T` inside a rooted subtree `X` is an agreement set of `X`. -/
lemma agS_sub {X T : BT} (hX : Sub X T) (hT : T.WF) {S : Finset ℕ} (hS : S ⊆ X.leaves)
    (h : AgS T S) : AgS X S := by
  intro a ha b hb c hc d hd h1 h2 h3
  have q := h a ha b hb c hc d hd h1 h2 h3
  unfold Qt at q ⊢
  rwa [hX.trip_iff hT (hS ha) (hS hb) (hS hc), hX.trip_iff hT (hS ha) (hS hb) (hS hd),
    hX.trip_iff hT (hS hc) (hS hd) (hS ha), hX.trip_iff hT (hS hc) (hS hd) (hS hb)] at q

/-- **The bound for glued blocks.** An agreement set of `gcomb B n` lies in one block, or its
smallest leaf is in the block `i` and its largest in the block `j > i`; then it has at most
`kd i + 1` leaves in block `i`, `ka j + 1` in block `j`, and one in each block between. -/
theorem gcomb_bound (hB : Blocks B ix n) (ka kd : ℕ → ℕ)
    (hia : ∀ l ≤ n, IncB (B l) (ka l)) (hid : ∀ l ≤ n, DecB (B l) (kd l))
    {S : Finset ℕ} (hS : S ⊆ (gcomb B n).leaves) (hag : AgS (gcomb B n) S) :
    S.card ≤ 1 ∨ (∃ l ≤ n, S ⊆ (B l).leaves) ∨
      ∃ i j, i < j ∧ j ≤ n ∧ S.card ≤ kd i + ka j + (j - i) + 1 := by
  obtain ⟨hw, hmem, -⟩ := gcomb_props hB n le_rfl
  rcases S.eq_empty_or_nonempty with rfl | hne
  · simp
  obtain ⟨a, ma, lo⟩ : ∃ a ∈ S, ∀ y ∈ S, a ≤ y :=
    ⟨S.min' hne, min'_mem S hne, fun y hy => min'_le S y hy⟩
  obtain ⟨b, mb, hi⟩ : ∃ b ∈ S, ∀ y ∈ S, y ≤ b :=
    ⟨S.max' hne, max'_mem S hne, fun y hy => le_max' S y hy⟩
  have blk : ∀ y ∈ S, ix y ≤ n ∧ y ∈ (B (ix y)).leaves := fun y hy => (hmem y).mp (hS hy)
  have mono : ∀ y ∈ S, ix a ≤ ix y ∧ ix y ≤ ix b := fun y hy =>
    ⟨hB.mono (lo y hy), hB.mono (hi y hy)⟩
  have AG := agree_of_agS hw hag
  have hj := (blk b mb).1
  have sub : ∀ l, l ≤ n → Sub (B l) (gcomb B n) := fun l hl => gsub n l hl
  have notin : ∀ y, ∀ l, l ≤ n → ix y ≠ l → y ∉ (B l).leaves := fun y l hl hne h =>
    hne (hB.hix l hl y h)
  rcases eq_or_lt_of_le (mono b mb).1 with hij | hij
  · right; left
    refine ⟨ix b, hj, fun y hy => ?_⟩
    have e : ix y = ix b := le_antisymm (mono y hy).2 (hij ▸ (mono y hy).1)
    rw [← e]; exact (blk y hy).2
  right; right
  set i := ix a with hi_def
  set j := ix b with hj_def
  have hi_r : i ≤ n := by omega
  set Si := S.filter (fun y => ix y = i) with hSi
  set Sj := S.filter (fun y => ix y = j) with hSj
  set Sm := S.filter (fun y => i < ix y ∧ ix y < j) with hSm
  have hcover : S ⊆ Si ∪ Sj ∪ Sm := by
    intro y hy
    have := mono y hy
    simp only [hSi, hSj, hSm, mem_union, mem_filter]
    rcases eq_or_lt_of_le this.1 with h | h
    · exact Or.inl (Or.inl ⟨hy, h.symm⟩)
    · rcases eq_or_lt_of_le this.2 with h' | h'
      · exact Or.inl (Or.inr ⟨hy, h'⟩)
      · exact Or.inr ⟨hy, h, h'⟩
  have hcard : S.card ≤ Si.card + Sj.card + Sm.card := by
    have a1 := card_le_card hcover
    have a2 := card_union_le (Si ∪ Sj) Sm
    have a3 := card_union_le Si Sj
    omega
  have ab : a < b := by
    rcases eq_or_lt_of_le (lo b mb) with h | h
    · have e : i = j := by simp only [hi_def, hj_def, h]
      omega
    · exact h
  have bi : b ∉ (B i).leaves := notin b i hi_r (by omega)
  have Ci : DecCh (B i) Si := by
    refine decCh_of_T (sub i hi_r) hw ?_ ?_
    · intro y hy; have hy' := mem_filter.mp hy; rw [← hy'.2]; exact (blk y hy'.1).2
    · intro u hu v hv w hw' hvw h1 h2
      have hu' := mem_filter.mp hu
      have hv' := mem_filter.mp hv
      have hw'' := mem_filter.mp hw'
      have hub : u ≠ b := by rintro rfl; omega
      have hub' : u < b := lt_of_le_of_ne (hi u hu'.1) hub
      have q := (AG v hv'.1 w hw''.1 u hu'.1 b mb hvw (by omega) (by omega) (by omega)
        (by omega) hub).mp (Or.inl ⟨h1, by omega, h2, by omega⟩)
      have uX : u ∈ (B i).leaves := by rw [← hu'.2]; exact (blk u hu'.1).2
      have vX : v ∈ (B i).leaves := by rw [← hv'.2]; exact (blk v hv'.1).2
      rcases q with ⟨t, -⟩ | ⟨t, -⟩
      · exact t
      · exact ((sub i hi_r).not_trip_out hw uX bi vX t).elim
  have aj : a ∉ (B j).leaves := notin a j hj (by omega)
  have Cj : IncCh (B j) Sj := by
    refine incCh_of_T (sub j hj) hw ?_ ?_
    · intro y hy; have hy' := mem_filter.mp hy; rw [← hy'.2]; exact (blk y hy'.1).2
    · intro u hu v hv w hw' hvw h1 h2
      have hu' := mem_filter.mp hu
      have hv' := mem_filter.mp hv
      have hw'' := mem_filter.mp hw'
      have hua : u ≠ a := by rintro rfl; omega
      have hau : a < u := lt_of_le_of_ne (lo u hu'.1) (Ne.symm hua)
      have q := (AG a ma u hu'.1 v hv'.1 w hw''.1 (Ne.symm hua) (by omega) (by omega)
        (by omega) (by omega) hvw).mp (Or.inl ⟨by omega, by omega, h1, h2⟩)
      have uX : u ∈ (B j).leaves := by rw [← hu'.2]; exact (blk u hu'.1).2
      have vX : v ∈ (B j).leaves := by rw [← hv'.2]; exact (blk v hv'.1).2
      rcases Qt_swap q with ⟨-, t⟩ | ⟨t, -⟩
      · exact t
      · exact ((sub j hj).not_trip_out hw uX aj vX (trip_symm t)).elim
  have Cm : Sm.card ≤ (Ioo i j).card := by
    apply card_le_card_of_injOn ix
    · intro y hy
      have hy' := mem_filter.mp (mem_coe.mp hy)
      simp only [coe_Ioo, Set.mem_Ioo]; exact hy'.2
    · intro y hy y' hy' e
      have hy1 := mem_filter.mp (mem_coe.mp hy)
      have hy2 := mem_filter.mp (mem_coe.mp hy')
      by_contra hne'
      set l := ix y with hl
      have hl_r : l ≤ n := by omega
      have yX : y ∈ (B l).leaves := (blk y hy1.1).2
      have y'X : y' ∈ (B l).leaves := by rw [e]; exact (blk y' hy2.1).2
      have al : a ∉ (B l).leaves := notin a l hl_r (by omega)
      have bl : b ∉ (B l).leaves := notin b l hl_r (by omega)
      have q : (gcomb B n).Qt y y' a b :=
        Or.inl ⟨(sub l hl_r).trip_out hw yX y'X (hS ma) al,
          (sub l hl_r).trip_out hw yX y'X (hS mb) bl⟩
      have hya : y ≠ a := by rintro rfl; omega
      have hyb : y ≠ b := by rintro rfl; omega
      have hy'a : y' ≠ a := by rintro rfl; omega
      have hy'b : y' ≠ b := by rintro rfl; omega
      rcases agS_pair hw hag hy1.1 hy2.1 ma mb hne' hya hyb hy'a hy'b (ne_of_lt ab) q with
        ⟨h, -⟩ | ⟨-, -, h, -⟩
      · have := lo y hy1.1; omega
      · have := hi y hy1.1; omega
  have b1 := hid i hi_r Si Ci
  have b2 := hia j hj Sj Cj
  rw [Nat.card_Ioo] at Cm
  exact ⟨i, j, hij, hj, by omega⟩

end OneCat

-- ===== Part: T10Up =====

/-!
# Theorem 10, upper bound

`F(r; a, d) ≤ Σ_{j = r-a}^{d} D(r - j, j)` for `max(a, d) ≤ r ≤ a + d`: glue the blocks
`X_0, …, X_{r-a-1}, R, X_{d+1}, …, X_r` to a path and apply Theorem 1.
-/

open Finset

namespace OneCat

open BT

/-- The index `j` of the block `X_j` at the position `p ≠ r - a`. -/
def jm (r a d p : ℕ) : ℕ := if p < r - a then p else p + (a + d - r)

/-- The width of the intervals of leaves of the blocks. -/
def Mw (r : ℕ) (R : BT) : ℕ := 3 ^ r + R.leaves.card

/-- The block at the position `p`: `R` (renamed) at `p = r - a`, and `X_(jm p)` otherwise. -/
def blk10 (r a d : ℕ) (R : BT) (p : ℕ) : BT :=
  if p = r - a then R.map (ren R (p * Mw r R)) else Rt (r - jm r a d p) (jm r a d p) (p * Mw r R)

/-- The number of leaves of the block at the position `p`. -/
def sz10 (r a d : ℕ) (R : BT) (p : ℕ) : ℕ :=
  if p = r - a then R.leaves.card else D (r - jm r a d p) (jm r a d p)

def ka10 (r a d p : ℕ) : ℕ := if p = r - a then a else r - jm r a d p
def kd10 (r a d p : ℕ) : ℕ := if p = r - a then d else jm r a d p

lemma card_le_one_of_IncB0 {R : BT} (h : IncB R 0) : R.leaves.card ≤ 1 := by
  by_contra hc
  obtain ⟨u, hu, v, hv, huv⟩ := one_lt_card.mp (by omega : 1 < R.leaves.card)
  have key : ∀ x ∈ R.leaves, ∀ y ∈ R.leaves, x < y → False := by
    intro x hx y hy hxy
    have hC : IncCh R {x, y} := by
      refine ⟨fun z hz => ?_, ?_⟩
      · simp only [mem_insert, mem_singleton] at hz
        rcases hz with rfl | rfl
        · exact hx
        · exact hy
      · intro p hp q hq s hs hqs h1 h2
        simp only [mem_insert, mem_singleton] at hp hq hs
        rcases hp with rfl | rfl <;> rcases hq with rfl | rfl <;> rcases hs with rfl | rfl <;>
          omega
    have := h _ hC
    rw [card_pair (ne_of_lt hxy)] at this
    omega
  rcases lt_or_gt_of_ne huv with h' | h'
  · exact key u hu v hv h'
  · exact key v hv u hu h'

section Up

variable {r a d : ℕ} {R : BT}

lemma jm_le (hal : a ≤ r) (hdl : d ≤ r) (hrad : r ≤ a + d) {p : ℕ} (hp : p ≤ r - a + (r - d))
    (hpa : p ≠ r - a) : jm r a d p ≤ r := by
  unfold jm; split_ifs <;> omega

lemma sz_lt (hal : a ≤ r) (hdl : d ≤ r) (hrad : r ≤ a + d) {p : ℕ} (hp : p ≤ r - a + (r - d)) :
    sz10 r a d R p < Mw r R := by
  unfold sz10 Mw
  split_ifs with h
  · have := Nat.one_le_pow r 3 (by norm_num); omega
  · have h1 := D_le (r - jm r a d p) (jm r a d p)
    rw [Nat.sub_add_cancel (jm_le hal hdl hrad hp h)] at h1
    have := card_pos.mpr (leaves_nonempty R)
    omega

lemma blk_props (hR : R.WF) (p : ℕ) : (blk10 r a d R p).WF ∧
    (blk10 r a d R p).leaves = Ico (p * Mw r R) (p * Mw r R + sz10 r a d R p) := by
  unfold blk10 sz10
  split_ifs with h
  · exact ⟨WF_map hR (ren_strictMonoOn R _).injOn, ren_leaves R _⟩
  · exact ⟨(Rt_props _ _ _).1, (Rt_props _ _ _).2.1⟩

lemma blocks10 (hal : a ≤ r) (hdl : d ≤ r) (hrad : r ≤ a + d) (hR : R.WF) :
    Blocks (blk10 r a d R) (fun x => x / Mw r R) (r - a + (r - d)) := by
  refine ⟨fun p _ => (blk_props hR p).1, fun p hp x hx => ?_, fun x y hxy => ?_⟩
  · rw [(blk_props hR p).2, mem_Ico] at hx
    have := sz_lt (R := R) hal hdl hrad hp
    apply Nat.div_eq_of_lt_le hx.1
    rw [add_mul, one_mul]; omega
  · exact Nat.div_le_div_right hxy

lemma IncB10 (hal : a ≤ r) (hdl : d ≤ r) (hrad : r ≤ a + d) (hR : R.WF) (hia : IncB R a)
    (p : ℕ) : IncB (blk10 r a d R p) (ka10 r a d p) := by
  unfold blk10 ka10
  split_ifs with h
  · exact IncB_map (ren_strictMonoOn R _) hia
  · exact (Rt_props _ _ _).2.2.1

lemma DecB10 (hal : a ≤ r) (hdl : d ≤ r) (hrad : r ≤ a + d) (hR : R.WF) (hid : DecB R d)
    (p : ℕ) : DecB (blk10 r a d R p) (kd10 r a d p) := by
  unfold blk10 kd10
  split_ifs with h
  · exact DecB_map (ren_strictMonoOn R _) hid
  · exact (Rt_props _ _ _).2.2.2

/-- The glued tree has only agreement sets with at most `r + 1` leaves. -/
lemma small10 (hal : a ≤ r) (hdl : d ≤ r) (hrad : r ≤ a + d) (hR : R.WF) (hia : IncB R a)
    (hid : DecB R d) (hS : Small R (r + 1)) :
    Small (gcomb (blk10 r a d R) (r - a + (r - d))) (r + 1) := by
  intro S hSs hag
  have hB := blocks10 hal hdl hrad hR
  have hw := (gcomb_props hB _ le_rfl).1
  rcases gcomb_bound hB (ka10 r a d) (kd10 r a d) (fun p _ => IncB10 hal hdl hrad hR hia p)
    (fun p _ => DecB10 hal hdl hrad hR hid p) hSs hag with h | ⟨l, hl, hsub⟩ | ⟨i, j, hij, hj, h⟩
  · omega
  · have hsubT := gsub (B := blk10 r a d R) _ l hl
    have hagX := agS_sub hsubT hw hsub hag
    by_cases hlr : l = r - a
    · have e : blk10 r a d R l = R.map (ren R (l * Mw r R)) := by unfold blk10; rw [if_pos hlr]
      rw [e] at hsub hagX
      exact small_map (ren_strictMonoOn R _) hS S hsub hagX
    · have e : blk10 r a d R l =
          Rt (r - jm r a d l) (jm r a d l) (l * Mw r R) := by unfold blk10; rw [if_neg hlr]
      have hjl := jm_le hal hdl hrad hl hlr
      have := within hw hsubT (IncB10 hal hdl hrad hR hia l) (DecB10 hal hdl hrad hR hid l)
        hsub hag
      unfold ka10 kd10 at this
      rw [if_neg hlr, if_neg hlr] at this
      omega
  · unfold ka10 kd10 jm at h
    split_ifs at h <;> omega

lemma sum_blocks (hal : a ≤ r) (hdl : d ≤ r) (hrad : r ≤ a + d) :
    ∑ p ∈ range (r - a + (r - d) + 1), sz10 r a d R p =
      (∑ j ∈ range (r - a), D (r - j) j) + R.leaves.card +
        ∑ x ∈ range (r - d), D (r - (d + 1 + x)) (d + 1 + x) := by
  rw [show r - a + (r - d) + 1 = (r - a + 1) + (r - d) by omega, sum_range_add, sum_range_succ]
  congr 1
  · congr 1
    · apply sum_congr rfl
      intro j hj
      rw [mem_range] at hj
      unfold sz10 jm
      rw [if_neg (by omega), if_pos hj]
    · unfold sz10; rw [if_pos rfl]
  · apply sum_congr rfl
    intro x _
    unfold sz10 jm
    rw [if_neg (by omega), if_neg (by omega), show r - a + 1 + x + (a + d - r) = d + 1 + x by omega]

lemma qs_split (hal : a ≤ r) (hdl : d ≤ r) (hrad : r ≤ a + d) :
    qs r = (∑ j ∈ range (r - a), D (r - j) j) + (∑ j ∈ Icc (r - a) d, D (r - j) j) +
        ∑ x ∈ range (r - d), D (r - (d + 1 + x)) (d + 1 + x) := by
  unfold qs
  rw [show r + 1 = (r - a) + (a + d - r + 1) + (r - d) by omega, sum_range_add, sum_range_add,
    ← Ico_add_one_right_eq_Icc, sum_Ico_eq_sum_range,
    show d + 1 - (r - a) = a + d - r + 1 by omega]
  congr 1
  apply sum_congr rfl
  intro x _
  rw [show r - a + (a + d - r + 1) + x = d + 1 + x by omega]

/-- **Theorem 10, upper bound.** -/
theorem T10_upper (hal : a ≤ r) (hdl : d ≤ r) (hrad : r ≤ a + d) (hR : R.WF) (hia : IncB R a)
    (hid : DecB R d) (hS : Small R (r + 1)) :
    R.leaves.card ≤ ∑ j ∈ Icc (r - a) d, D (r - j) j := by
  rcases Nat.eq_zero_or_pos r with hr0 | hr1
  · subst hr0
    have ha : a = 0 := by omega
    subst ha
    have := card_le_one_of_IncB0 hia
    have hd : d = 0 := by omega
    subst hd
    simpa [D_zero_left] using this
  have hB := blocks10 hal hdl hrad hR
  obtain ⟨hw, -, hcard⟩ := gcomb_props hB _ le_rfl
  have hup := upper_bound r hr1 _ hw (small10 hal hdl hrad hR hia hid hS)
  have e1 : ∀ p, (blk10 r a d R p).leaves.card = sz10 r a d R p := fun p => by
    rw [(blk_props hR p).2, Nat.card_Ico]; omega
  simp_rw [e1] at hcard
  rw [hcard, sum_blocks hal hdl hrad, ← (qs_eq_pell r).1, qs_split hal hdl hrad] at hup
  omega

end Up

end OneCat

-- ===== Part: T10 =====

/-!
# Theorem 10, lower bound, and the equation `F(r; a, d) = Σ_{j=r-a}^{d} D(r - j, j)`

The lower bound uses the blocks `X_{r-a}, …, X_d` attached to a path, with the root on the edge
next to `X_d` (the choice `l = d - 1` of the manuscript; for `r = a + d` the tree is `R(a, d)`).
-/

open Finset

namespace OneCat

open BT

lemma IncB.mono_k {X : BT} {k k' : ℕ} (h : IncB X k) (hk : k ≤ k') : IncB X k' :=
  fun C hC => (h C hC).trans (by omega)

lemma DecB.mono_k {X : BT} {k k' : ℕ} (h : DecB X k) (hk : k ≤ k') : DecB X k' :=
  fun C hC => (h C hC).trans (by omega)

/-- Increasing chains of `node L Q`, when all leaves of `L` are smaller than those of `Q`: at
most one leaf in `L` if there are leaves in `Q`. -/
lemma inc_node {L Q : BT} (hw : (node L Q).WF) (hlt : ∀ x ∈ L.leaves, ∀ y ∈ Q.leaves, x < y)
    {kx ky : ℕ} (h1 : IncB L kx) (h2 : IncB Q ky) : IncB (node L Q) (max kx (ky + 1)) := by
  intro C hC
  have dj := hw.2.2
  have hcov : ∀ y ∈ C, y ∈ L.leaves ∨ y ∈ Q.leaves := fun y hy => by
    have := hC.1 hy; simpa only [leaves_node, mem_union] using this
  have hs := split_card dj hcov
  have cL : IncCh L (C.filter (· ∈ L.leaves)) :=
    IncCh.down (Sub.left Q (Sub.refl L)) hw (hC.mono (filter_subset _ _))
      (fun y hy => (mem_filter.mp hy).2)
  have cQ : IncCh Q (C.filter (· ∈ Q.leaves)) :=
    IncCh.down (Sub.right L (Sub.refl Q)) hw (hC.mono (filter_subset _ _))
      (fun y hy => (mem_filter.mp hy).2)
  have b1 := h1 _ cL
  have b2 := h2 _ cQ
  rcases (C.filter (· ∈ Q.leaves)).eq_empty_or_nonempty with he | ⟨w, hwQ⟩
  · rw [he, card_empty] at hs; omega
  have one : (C.filter (· ∈ L.leaves)).card ≤ 1 := by
    by_contra hc
    obtain ⟨u, hu, u', hu', huu⟩ := one_lt_card.mp (by omega : 1 < (C.filter (· ∈ L.leaves)).card)
    obtain ⟨hu1, hu2⟩ := mem_filter.mp hu
    obtain ⟨hu'1, hu'2⟩ := mem_filter.mp hu'
    obtain ⟨hw1, hw2⟩ := mem_filter.mp hwQ
    have hne : ∀ {p q}, p ∈ L.leaves → q ∈ Q.leaves → p ≠ q := fun hp hq e =>
      disjoint_left.mp dj hp (e ▸ hq)
    rcases lt_or_gt_of_ne huu with h | h
    · exact not_trip_LR hu'2 hw2 dj (hC.2 u hu1 u' hu'1 w hw1 (hne hu'2 hw2) h (hlt u hu2 w hw2))
    · exact not_trip_LR hu2 hw2 dj (hC.2 u' hu'1 u hu1 w hw1 (hne hu2 hw2) h (hlt u' hu'2 w hw2))
  omega

/-- Decreasing chains of `node L Q`: at most one leaf in `Q` if there are leaves in `L`. -/
lemma dec_node {L Q : BT} (hw : (node L Q).WF) (hlt : ∀ x ∈ L.leaves, ∀ y ∈ Q.leaves, x < y)
    {kx ky : ℕ} (h1 : DecB L kx) (h2 : DecB Q ky) : DecB (node L Q) (max (kx + 1) ky) := by
  intro C hC
  have dj := hw.2.2
  have hcov : ∀ y ∈ C, y ∈ L.leaves ∨ y ∈ Q.leaves := fun y hy => by
    have := hC.1 hy; simpa only [leaves_node, mem_union] using this
  have hs := split_card dj hcov
  have cL : DecCh L (C.filter (· ∈ L.leaves)) :=
    DecCh.down (Sub.left Q (Sub.refl L)) hw (hC.mono (filter_subset _ _))
      (fun y hy => (mem_filter.mp hy).2)
  have cQ : DecCh Q (C.filter (· ∈ Q.leaves)) :=
    DecCh.down (Sub.right L (Sub.refl Q)) hw (hC.mono (filter_subset _ _))
      (fun y hy => (mem_filter.mp hy).2)
  have b1 := h1 _ cL
  have b2 := h2 _ cQ
  rcases (C.filter (· ∈ L.leaves)).eq_empty_or_nonempty with he | ⟨y, hyL⟩
  · rw [he, card_empty] at hs; omega
  have one : (C.filter (· ∈ Q.leaves)).card ≤ 1 := by
    by_contra hc
    obtain ⟨x, hx, x', hx', hxx⟩ := one_lt_card.mp (by omega : 1 < (C.filter (· ∈ Q.leaves)).card)
    obtain ⟨hx1, hx2⟩ := mem_filter.mp hx
    obtain ⟨hx'1, hx'2⟩ := mem_filter.mp hx'
    obtain ⟨hy1, hy2⟩ := mem_filter.mp hyL
    have hne : ∀ {p q}, p ∈ L.leaves → q ∈ Q.leaves → p ≠ q := fun hp hq e =>
      disjoint_left.mp dj hp (e ▸ hq)
    rcases lt_or_gt_of_ne hxx with h | h
    · exact not_trip_LR hy2 hx2 dj (hC.2 x' hx'1 y hy1 x hx1 (hne hy2 hx2) (hlt y hy2 x' hx'2) h)
    · exact not_trip_LR hy2 hx'2 dj (hC.2 x hx1 y hy1 x' hx'1 (hne hy2 hx'2) (hlt y hy2 x hx2) h)
  omega

section Low

variable {r a d : ℕ}

/-- The block `X_{r-a+p}` at the position `p`. -/
def lb (r a p : ℕ) : BT := Rt (r - (r - a + p)) (r - a + p) (p * 3 ^ r)

lemma lb_props (r a p : ℕ) : (lb r a p).WF ∧
    (lb r a p).leaves = Ico (p * 3 ^ r) (p * 3 ^ r + D (r - (r - a + p)) (r - a + p)) ∧
    IncB (lb r a p) (r - (r - a + p)) ∧ DecB (lb r a p) (r - a + p) :=
  Rt_props _ _ _

lemma lb_D (hal : a ≤ r) {p : ℕ} (hp : p ≤ a) : D (r - (r - a + p)) (r - a + p) ≤ 3 ^ r := by
  have := D_le (r - (r - a + p)) (r - a + p)
  rwa [Nat.sub_add_cancel (by omega)] at this

lemma blocksL (hal : a ≤ r) (hdl : d ≤ r) :
    Blocks (lb r a) (fun x => x / 3 ^ r) (a + d - r) := by
  refine ⟨fun p _ => (lb_props r a p).1, fun p hp x hx => ?_, fun x y hxy => ?_⟩
  · rw [(lb_props r a p).2.1, mem_Ico] at hx
    have := lb_D hal (p := p) (by omega)
    apply Nat.div_eq_of_lt_le hx.1
    rw [add_mul, one_mul]; omega
  · exact Nat.div_le_div_right hxy

lemma lower_chains (hal : a ≤ r) (hdl : d ≤ r) (hrad : r ≤ a + d) :
    ∀ k, k ≤ a + d - r → IncB (gcomb (lb r a) k) a ∧ DecB (gcomb (lb r a) k) (r - a + k)
  | 0, _ => ⟨(lb_props r a 0).2.2.1.mono_k (by omega), (lb_props r a 0).2.2.2⟩
  | k + 1, hk => by
    obtain ⟨i1, d1⟩ := lower_chains hal hdl hrad k (by omega)
    have hB := blocksL hal hdl
    have hw := (gcomb_props hB (k + 1) hk).1
    have hmem := (gcomb_props hB k (by omega)).2.1
    have hlt : ∀ x ∈ (gcomb (lb r a) k).leaves, ∀ y ∈ (lb r a (k + 1)).leaves, x < y := by
      intro x hx y hy
      have h1 := ((hmem x).mp hx).1
      have h2 := hB.hix (k + 1) hk y hy
      by_contra h
      have := Nat.div_le_div_right (c := 3 ^ r) (not_lt.mp h)
      omega
    have i2 := inc_node hw hlt i1 (lb_props r a (k + 1)).2.2.1
    have d2 := dec_node hw hlt d1 (lb_props r a (k + 1)).2.2.2
    exact ⟨i2.mono_k (by omega), d2.mono_k (by omega)⟩

/-- **Theorem 10, lower bound.** -/
theorem T10_lower (hal : a ≤ r) (hdl : d ≤ r) (hrad : r ≤ a + d) :
    ∃ R : BT, R.WF ∧ IncB R a ∧ DecB R d ∧ Small R (r + 1) ∧
      R.leaves.card = ∑ j ∈ Icc (r - a) d, D (r - j) j := by
  have hB := blocksL hal hdl
  obtain ⟨hw, -, hcard⟩ := gcomb_props hB (a + d - r) le_rfl
  obtain ⟨hi, hd⟩ := lower_chains hal hdl hrad (a + d - r) le_rfl
  refine ⟨_, hw, hi, hd.mono_k (by omega), ?_, ?_⟩
  · intro S hSs hag
    rcases gcomb_bound hB (fun p => r - (r - a + p)) (fun p => r - a + p)
      (fun p _ => (lb_props r a p).2.2.1) (fun p _ => (lb_props r a p).2.2.2) hSs hag with
      h | ⟨l, hl, hsub⟩ | ⟨i, j, hij, hj, h⟩
    · omega
    · have := within hw (gsub _ l hl) (lb_props r a l).2.2.1 (lb_props r a l).2.2.2 hsub hag
      omega
    · omega
  · rw [hcard, ← Ico_add_one_right_eq_Icc, sum_Ico_eq_sum_range,
      show d + 1 - (r - a) = a + d - r + 1 by omega]
    apply sum_congr rfl
    intro p _
    rw [(lb_props r a p).2.1, Nat.card_Ico]
    omega

end Low

/-! ### The equation -/

/-- `F(r; a, d)`: the largest number of leaves of a rooted binary tree whose increasing chains
have at most `a` steps, whose decreasing chains have at most `d` steps, and all of whose
agreement sets with the caterpillar (as an unrooted tree) have at most `r + 1` leaves. -/
noncomputable def Fnum (r a d : ℕ) : ℕ :=
  sSup {n | ∃ R : BT, R.WF ∧ IncB R a ∧ DecB R d ∧
    (∀ S ⊆ R.leaves, AgreeCT R S → S.card ≤ r + 1) ∧ R.leaves.card = n}

/-- **Theorem 10.** `F(r; a, d) = Σ_{j=r-a}^{d} D(r - j, j)` for `max(a, d) ≤ r ≤ a + d`. -/
theorem Fnum_eq (r a d : ℕ) (hal : a ≤ r) (hdl : d ≤ r) (hrad : r ≤ a + d) :
    Fnum r a d = ∑ j ∈ Icc (r - a) d, D (r - j) j := by
  have mem : ∑ j ∈ Icc (r - a) d, D (r - j) j ∈ {n | ∃ R : BT, R.WF ∧ IncB R a ∧ DecB R d ∧
      (∀ S ⊆ R.leaves, AgreeCT R S → S.card ≤ r + 1) ∧ R.leaves.card = n} := by
    obtain ⟨R, hR, hi, hd, hS, hc⟩ := T10_lower hal hdl hrad
    exact ⟨R, hR, hi, hd, fun S hS' hag => hS S hS' (agS_of_agree hag), hc⟩
  have ub : ∀ n ∈ {n | ∃ R : BT, R.WF ∧ IncB R a ∧ DecB R d ∧
      (∀ S ⊆ R.leaves, AgreeCT R S → S.card ≤ r + 1) ∧ R.leaves.card = n},
      n ≤ ∑ j ∈ Icc (r - a) d, D (r - j) j := by
    rintro n ⟨R, hR, hi, hd, hS, rfl⟩
    exact T10_upper hal hdl hrad hR hi hd fun S hS' hag => hS S hS' (agree_of_agS hR hag)
  exact le_antisymm (csSup_le ⟨_, mem⟩ ub) (le_csSup ⟨_, ub⟩ mem)

/-! ### Other values of `r` -/

lemma agS_of_incCh {R : BT} {C : Finset ℕ} (h : IncCh R C) : AgS R C := by
  intro a ha b hb c hc d hd h1 h2 h3
  exact Or.inr ⟨h.2 a ha c hc d hd (by omega) (by omega) (by omega),
    h.2 b hb c hc d hd (by omega) (by omega) (by omega)⟩

lemma agS_of_decCh {R : BT} {C : Finset ℕ} (h : DecCh R C) : AgS R C := by
  intro a ha b hb c hc d hd h1 h2 h3
  exact Or.inl ⟨h.2 c hc a ha b hb (by omega) (by omega) (by omega),
    h.2 d hd a ha b hb (by omega) (by omega) (by omega)⟩

lemma cond_iff (R : BT) (hR : R.WF) (r a d : ℕ) :
    (IncB R a ∧ DecB R d ∧ (∀ S ⊆ R.leaves, AgreeCT R S → S.card ≤ r + 1)) ↔
    (IncB R (min a r) ∧ DecB R (min d r) ∧
      (∀ S ⊆ R.leaves, AgreeCT R S → S.card ≤ min r (min a r + min d r) + 1)) := by
  constructor
  · rintro ⟨hi, hd, hS⟩
    have hi' : IncB R (min a r) := fun C hC => by
      have := hi C hC
      have := hS C hC.1 (agree_of_agS hR (agS_of_incCh hC))
      omega
    have hd' : DecB R (min d r) := fun C hC => by
      have := hd C hC
      have := hS C hC.1 (agree_of_agS hR (agS_of_decCh hC))
      omega
    refine ⟨hi', hd', fun S hS' hag => ?_⟩
    have := hS S hS' hag
    have := within hR (Sub.refl R) hi' hd' hS' (agS_of_agree hag)
    omega
  · rintro ⟨hi, hd, hS⟩
    exact ⟨hi.mono_k (by omega), hd.mono_k (by omega), fun S hS' hag => by
      have := hS S hS' hag; omega⟩

/-- **Other values of `r`.** `F(r; a, d) = F(r'; a', d')` with `a' = min(a, r)`, `d' = min(d, r)`,
`r' = min(r, a' + d')`; the right side is given by Theorem 10. -/
theorem Fnum_reduce (r a d : ℕ) :
    Fnum r a d = Fnum (min r (min a r + min d r)) (min a r) (min d r) := by
  unfold Fnum
  congr 1
  ext n
  simp only [Set.mem_setOf_eq]
  constructor
  · rintro ⟨R, hR, h1, h2, h3, h4⟩
    obtain ⟨g1, g2, g3⟩ := (cond_iff R hR r a d).mp ⟨h1, h2, h3⟩
    exact ⟨R, hR, g1, g2, g3, h4⟩
  · rintro ⟨R, hR, h1, h2, h3, h4⟩
    obtain ⟨g1, g2, g3⟩ := (cond_iff R hR r a d).mpr ⟨h1, h2, h3⟩
    exact ⟨R, hR, g1, g2, g3, h4⟩

/-- **Theorem 10 for all `r, a, d`.** -/
theorem Fnum_all (r a d : ℕ) :
    Fnum r a d = ∑ j ∈ Icc (min r (min a r + min d r) - min a r) (min d r),
      D (min r (min a r + min d r) - j) j := by
  rw [Fnum_reduce]
  exact Fnum_eq _ _ _ (by omega) (by omega) (by omega)

end OneCat

-- ===== Part: Gcor =====
/-!
# Corollary 2: the guaranteed size `g(n)` of a common subtree

`g(n)` is the largest `m` such that every binary tree with `n` leaves agrees with the caterpillar
on some set of `m` leaves. Then `g(n) = m` exactly for `p_{m-1} < n ≤ p_m` (`m ≥ 3`), and
`log n / log(1+√2) + 1 ≤ g(n) < log n / log(1+√2) + 3` for `n ≥ 3`.
-/

open Finset

namespace OneCat

open BT

/-- The set of `m` such that every tree with exactly `n` leaves has a set of `m` leaves on which
it agrees with the caterpillar. -/
def Gset (n : ℕ) : Set ℕ :=
  {m | ∀ T : BT, T.WF → T.leaves.card = n → ∃ S ⊆ T.leaves, S.card = m ∧ AgreeCT T S}

/-- `g(n)`, the largest such `m`. -/
noncomputable def gnum (n : ℕ) : ℕ := sSup (Gset n)

lemma Gset_down {n m m' : ℕ} (h : m ∈ Gset n) (hm : m' ≤ m) : m' ∈ Gset n := by
  intro T hT hc
  obtain ⟨S, hS, hSc, hag⟩ := h T hT hc
  obtain ⟨S', hS', hS'c⟩ := exists_subset_card_eq (show m' ≤ S.card by omega)
  exact ⟨S', hS'.trans hS, hS'c, (agree_iff hT).mpr (((agree_iff hT).mp hag).mono hS')⟩

/-- **Corollary 2, first part.** For `m ≥ 3`: `g(n) = m` if `p_{m-1} < n ≤ p_m`. -/
theorem gnum_eq {m n : ℕ} (hm : 3 ≤ m) (h1 : pell (m - 1) < n) (h2 : n ≤ pell m) :
    gnum n = m := by
  have hn : 1 ≤ n := by omega
  have mem : m ∈ Gset n := (exact_iff m n hm hn).mpr h1
  have nmem : m + 1 ∉ Gset n := fun h => by
    have := (exact_iff (m + 1) n (by omega) hn).mp h
    rw [Nat.add_sub_cancel] at this
    omega
  have ub : ∀ k ∈ Gset n, k ≤ m := fun k hk => by
    by_contra hk'
    exact nmem (Gset_down hk (by omega))
  exact le_antisymm (csSup_le ⟨m, mem⟩ ub) (le_csSup ⟨m, ub⟩ mem)

lemma pell_ge_self : ∀ i, i ≤ pell i
  | 0 => le_rfl
  | 1 => le_rfl
  | i + 2 => by
    rw [pell_succ_succ]
    have := pell_ge_self (i + 1)
    have := pell_ge_self i
    omega

/-- Every `n ≥ 3` lies in one of the ranges `p_{m-1} < n ≤ p_m` with `m ≥ 3`. -/
lemma exists_range {n : ℕ} (hn : 3 ≤ n) : ∃ m, 3 ≤ m ∧ pell (m - 1) < n ∧ n ≤ pell m := by
  have hex : ∃ m, n ≤ pell m := ⟨n, pell_ge_self n⟩
  classical
  refine ⟨Nat.find hex, ?_, ?_, Nat.find_spec hex⟩
  · by_contra h
    push Not at h
    have hs := Nat.find_spec hex
    interval_cases (Nat.find hex) <;> simp [pell] at hs <;> omega
  · by_contra h
    push Not at h
    have hm := Nat.find_min hex (show Nat.find hex - 1 < Nat.find hex by
      have := Nat.find_spec hex
      rcases Nat.eq_zero_or_pos (Nat.find hex) with h0 | h0
      · rw [h0] at this; simp [pell] at this; omega
      · omega)
    exact hm h

/-! ### The growth of the Pell numbers -/

/-- `1 + √2`. -/
noncomputable def phi : ℝ := 1 + Real.sqrt 2

lemma phi_sq : phi ^ 2 = 2 * phi + 1 := by
  unfold phi
  have := Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num)
  nlinarith

lemma one_le_sqrt2 : (1 : ℝ) ≤ Real.sqrt 2 := by
  rw [show (1 : ℝ) = Real.sqrt 1 by simp]
  exact Real.sqrt_le_sqrt (by norm_num)

lemma sqrt2_le_two : Real.sqrt 2 ≤ 2 := by
  rw [show (2 : ℝ) = Real.sqrt 4 by rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]]
  exact Real.sqrt_le_sqrt (by norm_num)

lemma phi_two : 2 ≤ phi := by unfold phi; linarith [one_le_sqrt2]

lemma phi_rec (i : ℕ) : phi ^ (i + 2) = 2 * phi ^ (i + 1) + phi ^ i := by
  rw [pow_add, phi_sq, pow_succ]; ring

/-- `φ^i ≤ p_{i+2}`. -/
lemma pell_lo : ∀ i, phi ^ i ≤ (pell (i + 2) : ℝ)
  | 0 => by simp [pell]
  | 1 => by
    have : (pell 3 : ℝ) = 5 := by norm_num [pell]
    rw [this, pow_one]; unfold phi; linarith [sqrt2_le_two]
  | i + 2 => by
    have h1 := pell_lo i
    have h2 := pell_lo (i + 1)
    rw [phi_rec, show i + 2 + 2 = (i + 2) + 2 by rfl, pell_succ_succ]
    push_cast
    rw [show i + 2 + 1 = i + 1 + 2 by rfl]
    linarith

/-- `p_{i+1} ≤ φ^i`. -/
lemma pell_hi : ∀ i, (pell (i + 1) : ℝ) ≤ phi ^ i
  | 0 => by simp [pell]
  | 1 => by
    have : (pell 2 : ℝ) = 2 := by norm_num [pell]
    rw [this, pow_one]; exact phi_two
  | i + 2 => by
    have h1 := pell_hi i
    have h2 := pell_hi (i + 1)
    rw [phi_rec, show i + 2 + 1 = (i + 1) + 2 by rfl, pell_succ_succ]
    push_cast
    linarith

/-- **Corollary 2, second part.** For `n ≥ 3`:
`log n / log(1+√2) + 1 ≤ g(n) < log n / log(1+√2) + 3`; so `g(n) = log n / log(1+√2) + O(1)`. -/
theorem gnum_log {n : ℕ} (hn : 3 ≤ n) :
    Real.log n / Real.log phi + 1 ≤ gnum n ∧ (gnum n : ℝ) < Real.log n / Real.log phi + 3 := by
  obtain ⟨m, hm, h1, h2⟩ := exists_range hn
  rw [gnum_eq hm h1 h2]
  have hphi : 0 < Real.log phi := Real.log_pos (by linarith [phi_two])
  have hnpos : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have up : (n : ℝ) ≤ phi ^ (m - 1) := by
    have := pell_hi (m - 1)
    rw [Nat.sub_add_cancel (by omega)] at this
    exact (Nat.cast_le.mpr h2).trans this
  have lo : phi ^ (m - 3) < (n : ℝ) := by
    have := pell_lo (m - 3)
    rw [show m - 3 + 2 = m - 1 by omega] at this
    exact this.trans_lt (by exact_mod_cast h1)
  have l1 : Real.log n ≤ ((m - 1 : ℕ) : ℝ) * Real.log phi := by
    rw [← Real.log_pow]; exact Real.log_le_log hnpos up
  have l2 : ((m - 3 : ℕ) : ℝ) * Real.log phi < Real.log n := by
    rw [← Real.log_pow]; exact Real.log_lt_log (pow_pos (by linarith [phi_two]) _) lo
  rw [Nat.cast_sub (by omega)] at l1 l2
  push_cast at l1 l2
  constructor
  · have : Real.log n / Real.log phi ≤ (m : ℝ) - 1 := by
      rw [div_le_iff₀ hphi]; linarith
    linarith
  · have : (m : ℝ) - 3 < Real.log n / Real.log phi := by
      rw [lt_div_iff₀ hphi]; linarith
    linarith

end OneCat

-- ===== Part: Thm3 =====
/-!
# Theorem 3: rooted trees with bounded chains

The largest number of leaves of a rooted binary tree with `a(R) ≤ a` and `d(R) ≤ d` is
`D(a, d)`. Proved as in Remark 3: by (5) such a tree has only agreement sets with at most
`a + d + 1` leaves, so Theorem 10 with `r = a + d` applies.
-/

open Finset

namespace OneCat

open BT

/-- `D(a, d)` as the largest number of leaves, an `sSup`. -/
noncomputable def Dnum (a d : ℕ) : ℕ :=
  sSup {n | ∃ R : BT, R.WF ∧ IncB R a ∧ DecB R d ∧ R.leaves.card = n}

/-- **Theorem 3, upper bound.** -/
theorem thm3_upper {a d : ℕ} {R : BT} (hR : R.WF) (hi : IncB R a) (hd : DecB R d) :
    R.leaves.card ≤ D a d := by
  have h := T10_upper (r := a + d) (a := a) (d := d) (by omega) (by omega) le_rfl hR hi hd
    (fun S hS hag => within hR (Sub.refl R) hi hd hS hag)
  rwa [show a + d - a = d by omega, Icc_self, sum_singleton, show a + d - d = a by omega] at h

/-- **Theorem 3.** `D(a, d)` is the largest number of leaves of a rooted binary tree whose
increasing chains have at most `a` steps and whose decreasing chains have at most `d` steps. -/
theorem thm3 (a d : ℕ) : Dnum a d = D a d := by
  have mem : D a d ∈ {n | ∃ R : BT, R.WF ∧ IncB R a ∧ DecB R d ∧ R.leaves.card = n} := by
    obtain ⟨w, lv, hi, hd⟩ := Rt_props a d 0
    exact ⟨Rt a d 0, w, hi, hd, by rw [lv, Nat.card_Ico]; omega⟩
  have ub : ∀ n ∈ {n | ∃ R : BT, R.WF ∧ IncB R a ∧ DecB R d ∧ R.leaves.card = n}, n ≤ D a d := by
    rintro n ⟨R, hR, hi, hd, rfl⟩
    exact thm3_upper hR hi hd
  exact le_antisymm (csSup_le ⟨_, mem⟩ ub) (le_csSup ⟨_, ub⟩ mem)

end OneCat

-- ===== Part: SevUp =====
/-!
# Several caterpillars and one binary tree: the upper bounds (Section 5)

`K + 1` caterpillars: the first one has the order of the natural numbers, the others the
orders given by `σ i` (injective on the leaves), `i : Fin K`. So `k - 1 = K + 1`, and the number
of types is `q = 2^(k-2) = 2^K`. A type is `ε : Fin K → Bool`, and `x <_ε y` means `x < y` and,
for each `i`, `σ i x < σ i y` if `ε i` and `σ i y < σ i x` otherwise.

* `mirsky`: the product bound from Mirsky's theorem (heights of chains).
* `T7_upper`: Theorem 7, upper bound, `P_k(m) ≤ p_{m-1}^q + 1`.
* `T9_upper`: Theorem 9, upper bound, `|R| ≤ ∏_ε D(a_ε, d_ε)`.
-/

open Finset

namespace OneCat

open BT

/-! ### Mirsky's theorem, as a product bound -/

section Mirsky

variable {E : Type} [Fintype E] [DecidableEq E]

/-- If every pair `x < y` of `L` is comparable in one of the strict orders `lt e`, and the chains
of `lt e` in `L` have at most `b e` elements, then `|L| ≤ ∏ b e`. -/
theorem mirsky (L : Finset ℕ) (lt : E → ℕ → ℕ → Prop)
    (htrans : ∀ e x y z, lt e x y → lt e y z → lt e x z) (hlt : ∀ e x y, lt e x y → x < y)
    (htot : ∀ x ∈ L, ∀ y ∈ L, x < y → ∃ e, lt e x y) (b : E → ℕ)
    (hb : ∀ e, ∀ C ⊆ L, (∀ x ∈ C, ∀ y ∈ C, x < y → lt e x y) → C.card ≤ b e) :
    L.card ≤ ∏ e, b e := by
  classical
  let F : E → ℕ → Finset (Finset ℕ) := fun e x => L.powerset.filter
    (fun C => x ∈ C ∧ (∀ u ∈ C, ∀ v ∈ C, u < v → lt e u v) ∧ ∀ u ∈ C, u ≤ x)
  let h : E → ℕ → ℕ := fun e x => (F e x).sup card
  have single : ∀ e, ∀ x ∈ L, {x} ∈ F e x := fun e x hx =>
    mem_filter.mpr ⟨mem_powerset.mpr (singleton_subset_iff.mpr hx), mem_singleton_self x,
      fun u hu v hv h => by rw [mem_singleton] at hu hv; omega,
      fun u hu => by rw [mem_singleton.mp hu]⟩
  have h1 : ∀ e, ∀ x ∈ L, 1 ≤ h e x := fun e x hx => by
    have := le_sup (f := card) (single e x hx)
    rw [card_singleton] at this
    exact this
  have hbd : ∀ e x, h e x ≤ b e := fun e x => by
    apply Finset.sup_le
    intro C hC
    simp only [F, mem_filter, mem_powerset] at hC
    exact hb e C hC.1 hC.2.2.1
  have strict : ∀ e, ∀ x ∈ L, ∀ y ∈ L, lt e x y → h e x < h e y := by
    intro e x hx y hy hxy
    obtain ⟨C, hC, hCe⟩ := exists_mem_eq_sup (F e x) ⟨_, single e x hx⟩ card
    simp only [F, mem_filter, mem_powerset] at hC
    obtain ⟨hCL, hxC, hch, hmax⟩ := hC
    have hxy' := hlt e x y hxy
    have hyC : y ∉ C := fun h' => by have := hmax y h'; omega
    have mem : insert y C ∈ F e y := by
      simp only [F, mem_filter, mem_powerset]
      refine ⟨insert_subset hy hCL, mem_insert_self _ _, ?_, ?_⟩
      · intro u hu v hv huv
        rcases mem_insert.mp hu with rfl | hu'
        · rcases mem_insert.mp hv with rfl | hv'
          · omega
          · have := hmax v hv'; omega
        · rcases mem_insert.mp hv with rfl | hv'
          · have hux := hmax u hu'
            rcases eq_or_lt_of_le hux with e1 | e1
            · rw [e1]; exact hxy
            · exact htrans e u x _ (hch u hu' x hxC e1) hxy
          · exact hch u hu' v hv' huv
      · intro u hu
        rcases mem_insert.mp hu with rfl | hu'
        · exact le_rfl
        · have := hmax u hu'; omega
    have := le_sup (f := card) mem
    rw [card_insert_of_notMem hyC] at this
    show (F e x).sup card < (F e y).sup card
    rw [hCe]; omega
  let Φ : ℕ → E → ℕ := fun x e => h e x
  have hmaps : ∀ x ∈ L, Φ x ∈ Fintype.piFinset (fun e => Icc 1 (b e)) := by
    intro x hx
    rw [Fintype.mem_piFinset]
    intro e
    exact mem_Icc.mpr ⟨h1 e x hx, hbd e x⟩
  have hinj : Set.InjOn Φ L := by
    intro x hx y hy hxy
    by_contra hne
    rcases lt_or_gt_of_ne hne with hl | hl
    · obtain ⟨e, he⟩ := htot x hx y hy hl
      have := strict e x hx y hy he
      have := congrFun hxy e
      simp only [Φ] at this; omega
    · obtain ⟨e, he⟩ := htot y hy x hx hl
      have := strict e y hy x hx he
      have := congrFun hxy e
      simp only [Φ] at this; omega
  have := card_le_card_of_injOn Φ (fun x hx => mem_coe.mpr (hmaps x (mem_coe.mp hx))) hinj
  rw [Fintype.card_piFinset] at this
  simpa [Nat.card_Icc] using this

end Mirsky

/-! ### Types -/

variable {K : ℕ}

/-- `x <_ε y`. -/
def ltE (σ : Fin K → ℕ → ℕ) (ε : Fin K → Bool) (x y : ℕ) : Prop :=
  x < y ∧ ∀ i, if ε i then σ i x < σ i y else σ i y < σ i x

lemma ltE_trans {σ : Fin K → ℕ → ℕ} {ε : Fin K → Bool} {x y z : ℕ} (h1 : ltE σ ε x y)
    (h2 : ltE σ ε y z) : ltE σ ε x z := by
  refine ⟨lt_trans h1.1 h2.1, fun i => ?_⟩
  have a := h1.2 i
  have b := h2.2 i
  split_ifs at a b ⊢ <;> omega

lemma ltE_tot {σ : Fin K → ℕ → ℕ} {L : Finset ℕ} (hσ : ∀ i, Set.InjOn (σ i) L) {x y : ℕ}
    (hx : x ∈ L) (hy : y ∈ L) (hxy : x < y) : ∃ ε, ltE σ ε x y := by
  refine ⟨fun i => decide (σ i x < σ i y), hxy, fun i => ?_⟩
  by_cases h : σ i x < σ i y
  · simp [h]
  · simp only [h, decide_false, Bool.false_eq_true, if_false]
    have hne : σ i x ≠ σ i y := fun e => (ne_of_lt hxy) (hσ i hx hy e)
    omega

/-- A chain of `<_ε`. -/
def ChainE (σ : Fin K → ℕ → ℕ) (ε : Fin K → Bool) (C : Finset ℕ) : Prop :=
  ∀ x ∈ C, ∀ y ∈ C, x < y → ltE σ ε x y

/-- The quartets of the caterpillar with the order `f`. -/
def QcF (f : ℕ → ℕ) (a b c d : ℕ) : Prop := Qc (f a) (f b) (f c) (f d)

/-- On a chain of `<_ε` all caterpillars have the same quartets. -/
lemma qc_chain {σ : Fin K → ℕ → ℕ} {ε : Fin K → Bool} {C : Finset ℕ} (hC : ChainE σ ε C)
    (i : Fin K) {a b c d : ℕ} (ha : a ∈ C) (hb : b ∈ C) (hc : c ∈ C) (hd : d ∈ C) :
    QcF (σ i) a b c d ↔ Qc a b c d := by
  unfold QcF Qc
  by_cases he : ε i = true
  · have key : ∀ u ∈ C, ∀ v ∈ C, (σ i u < σ i v ↔ u < v) := by
      intro u hu v hv
      constructor
      · intro h
        by_contra h'
        rcases eq_or_lt_of_le (not_lt.mp h') with e | e
        · rw [e] at h; omega
        · have := (hC v hv u hu e).2 i; rw [if_pos he] at this; omega
      · intro h; have := (hC u hu v hv h).2 i; rwa [if_pos he] at this
    rw [key a ha c hc, key a ha d hd, key b hb c hc, key b hb d hd, key c hc a ha, key c hc b hb,
      key d hd a ha, key d hd b hb]
  · have key : ∀ u ∈ C, ∀ v ∈ C, (σ i u < σ i v ↔ v < u) := by
      intro u hu v hv
      constructor
      · intro h
        by_contra h'
        rcases eq_or_lt_of_le (not_lt.mp h') with e | e
        · rw [e] at h; omega
        · have := (hC u hu v hv e).2 i; rw [if_neg he] at this; omega
      · intro h; have := (hC v hv u hu h).2 i; rwa [if_neg he] at this
    rw [key a ha c hc, key a ha d hd, key b hb c hc, key b hb d hd, key c hc a ha, key c hc b hb,
      key d hd a ha, key d hd b hb]
    tauto

/-- The tree `T` and all `K + 1` caterpillars agree on `S`. -/
def AgreeAll (T : BT) (σ : Fin K → ℕ → ℕ) (S : Finset ℕ) : Prop :=
  AgreeCT T S ∧ ∀ i, ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, ∀ d ∈ S, a ≠ b → a ≠ c → a ≠ d → b ≠ c →
    b ≠ d → c ≠ d → (Qc a b c d ↔ QcF (σ i) a b c d)

lemma AgreeAll.mono {T : BT} {σ : Fin K → ℕ → ℕ} {S S' : Finset ℕ} (h : AgreeAll T σ S)
    (hs : S' ⊆ S) : AgreeAll T σ S' :=
  ⟨fun a ha b hb c hc d hd => h.1 a (hs ha) b (hs hb) c (hs hc) d (hs hd),
    fun i a ha b hb c hc d hd => h.2 i a (hs ha) b (hs hb) c (hs hc) d (hs hd)⟩

/-- The quartets of an induced tree. -/
lemma Qt_restrict {T T' : BT} {s : Finset ℕ}
    (tr : ∀ x ∈ s, ∀ y ∈ s, ∀ z ∈ s, (T'.trip x y z ↔ T.trip x y z)) {a b c d : ℕ} (ha : a ∈ s)
    (hb : b ∈ s) (hc : c ∈ s) (hd : d ∈ s) : T'.Qt a b c d ↔ T.Qt a b c d := by
  unfold Qt
  rw [tr a ha b hb c hc, tr a ha b hb d hd, tr c hc d hd a ha, tr c hc d hd b hb]

/-- **Theorem 7, upper bound.** If the tree and the `K + 1` caterpillars have no common
agreement set with `m ≥ 4` leaves, then there are at most `p_{m-1}^(2^K)` leaves. -/
theorem T7_upper (m : ℕ) (hm : 4 ≤ m) (T : BT) (hT : T.WF) (σ : Fin K → ℕ → ℕ)
    (hσ : ∀ i, Set.InjOn (σ i) T.leaves)
    (hno : ∀ S ⊆ T.leaves, S.card = m → ¬ AgreeAll T σ S) :
    T.leaves.card ≤ pell (m - 1) ^ (2 ^ K) := by
  have hall : ∀ S ⊆ T.leaves, AgreeAll T σ S → S.card ≤ m - 1 := by
    intro S hS hag
    by_contra hc
    obtain ⟨S0, hS0, hS0c⟩ := exists_subset_card_eq (show m ≤ S.card by omega)
    exact hno S0 (hS0.trans hS) hS0c (hag.mono hS0)
  have hb : ∀ ε, ∀ C ⊆ T.leaves, ChainE σ ε C → C.card ≤ pell (m - 1) := by
    intro ε C hC hch
    rcases C.eq_empty_or_nonempty with rfl | hne
    · simp
    obtain ⟨T', w, lv, tr⟩ := restrict_exists hT hC hne
    have sm : Small T' (m - 2 + 1) := by
      intro S hS hag
      have hSC : S ⊆ C := lv ▸ hS
      have hagT : AgS T S := fun a ha b hb c hc d hd h1 h2 h3 =>
        (Qt_restrict tr (hSC ha) (hSC hb) (hSC hc) (hSC hd)).mp (hag a ha b hb c hc d hd h1 h2 h3)
      have := hall S (hSC.trans hC) ⟨agree_of_agS hT hagT,
        fun i a ha b hb c hc d hd _ _ _ _ _ _ =>
          (qc_chain (fun x hx y hy h => hch x (hSC hx) y (hSC hy) h) i ha hb hc hd).symm⟩
      omega
    have := upper_bound (m - 2) (by omega) T' w sm
    rw [lv, show m - 2 + 1 = m - 1 by omega] at this
    exact this
  have := mirsky T.leaves (fun ε => ltE σ ε) (fun ε x y z => ltE_trans) (fun ε x y h => h.1)
    (fun x hx y hy h => ltE_tot hσ hx hy h) (fun _ => pell (m - 1)) hb
  simpa [prod_const, card_univ] using this

/-- **Theorem 9, upper bound.** If for each type `ε` the chains of `<_ε` that are increasing
chains of the rooted tree `R` have at most `a ε` steps and the decreasing ones at most `d ε`
steps, then `R` has at most `∏_ε D(a_ε, d_ε)` leaves. -/
theorem T9_upper (R : BT) (hR : R.WF) (σ : Fin K → ℕ → ℕ) (hσ : ∀ i, Set.InjOn (σ i) R.leaves)
    (a d : (Fin K → Bool) → ℕ)
    (ha : ∀ ε C, ChainE σ ε C → IncCh R C → C.card ≤ a ε + 1)
    (hd : ∀ ε C, ChainE σ ε C → DecCh R C → C.card ≤ d ε + 1) :
    R.leaves.card ≤ ∏ ε, D (a ε) (d ε) := by
  have hb : ∀ ε, ∀ C ⊆ R.leaves, ChainE σ ε C → C.card ≤ D (a ε) (d ε) := by
    intro ε C hC hch
    rcases C.eq_empty_or_nonempty with rfl | hne
    · simp
    obtain ⟨T', w, lv, tr⟩ := restrict_exists hR hC hne
    have sub : ∀ X ⊆ T'.leaves, ChainE σ ε X := fun X hX x hx y hy h =>
      hch x (lv ▸ hX hx) y (lv ▸ hX hy) h
    have hi : IncB T' (a ε) := fun X hX => by
      have hXC : X ⊆ C := lv ▸ hX.1
      exact ha ε X (sub X hX.1) ⟨hXC.trans hC, fun u hu v hv x hx h1 h2 h3 =>
        (tr v (hXC hv) x (hXC hx) u (hXC hu)).mp (hX.2 u hu v hv x hx h1 h2 h3)⟩
    have hdd : DecB T' (d ε) := fun X hX => by
      have hXC : X ⊆ C := lv ▸ hX.1
      exact hd ε X (sub X hX.1) ⟨hXC.trans hC, fun u hu v hv x hx h1 h2 h3 =>
        (tr v (hXC hv) x (hXC hx) u (hXC hu)).mp (hX.2 u hu v hv x hx h1 h2 h3)⟩
    have := thm3_upper w hi hdd
    rwa [lv] at this
  exact mirsky R.leaves (fun ε => ltE σ ε) (fun ε x y z => ltE_trans) (fun ε x y h => h.1)
    (fun x hx y hy h => ltE_tot hσ hx hy h) (fun ε => D (a ε) (d ε)) hb

end OneCat

-- ===== Part: SevLo =====
/-!
# Several caterpillars and one binary tree: the lower bounds (Section 5)

* `rigid`: if a linear order of `Y` gives the same caterpillar quartets as the order of `ℕ`,
  then it is monotone on `Y` without its smallest and largest element.
* The product construction: each leaf `x` of `T` is replaced by a copy of a block `B` with the
  leaves `x * N + y`, and the orders are extended lexicographically, with the new letter in the
  direction of a new type `e`. Iterating over all types gives the trees of the proofs of
  Theorems 7 and 9.
* `T7_lower`, `T9_lower`.
-/

open Finset

namespace OneCat

open BT

/-! ### Rigidity of caterpillar orders -/

/-- The elements of `Y` other than its smallest and largest one. -/
def inner (Y : Finset ℕ) : Finset ℕ :=
  Y.filter (fun x => (∃ u ∈ Y, u < x) ∧ ∃ v ∈ Y, x < v)

lemma inner_subset (Y : Finset ℕ) : inner Y ⊆ Y := filter_subset _ _

lemma card_le_inner (Y : Finset ℕ) : Y.card ≤ (inner Y).card + 2 := by
  rcases Y.eq_empty_or_nonempty with rfl | hne
  · simp
  have hsub : Y ⊆ inner Y ∪ {Y.min' hne, Y.max' hne} := by
    intro x hx
    by_cases hin : x ∈ inner Y
    · exact mem_union_left _ hin
    · apply mem_union_right
      have hin' : ¬ ((∃ u ∈ Y, u < x) ∧ ∃ v ∈ Y, x < v) := fun h => hin (mem_filter.mpr ⟨hx, h⟩)
      simp only [mem_insert, mem_singleton]
      by_cases h1 : ∃ u ∈ Y, u < x
      · right
        have := Y.le_max' x hx
        by_contra hne'
        exact hin' ⟨h1, _, Y.max'_mem hne, lt_of_le_of_ne this hne'⟩
      · left
        have := Y.min'_le x hx
        by_contra hne'
        exact h1 ⟨_, Y.min'_mem hne, lt_of_le_of_ne this (Ne.symm hne')⟩
  calc Y.card ≤ (inner Y ∪ {Y.min' hne, Y.max' hne}).card := card_le_card hsub
    _ ≤ (inner Y).card + ({Y.min' hne, Y.max' hne} : Finset ℕ).card := card_union_le _ _
    _ ≤ (inner Y).card + 2 := by
      have := card_insert_le (Y.min' hne) {Y.max' hne}
      rw [card_singleton] at this; omega

/-- Five leaves `u < x < y < z < w` of a caterpillar: `y` is between `x` and `z` in any order
with the same quartets. -/
lemma betw {A B C D E : ℕ} (hAB : A ≠ B) (hDE : D ≠ E) (q1 : Qc A B C D) (q2 : Qc A B C E)
    (q3 : Qc A B D E) (q4 : Qc A C D E) (q5 : Qc B C D E) :
    (B < C ↔ C < D) ∧ (B < C ↔ B < D) := by
  unfold Qc at *
  constructor <;> omega

lemma rigid {Y : Finset ℕ} {f : ℕ → ℕ} (hf : Set.InjOn f Y)
    (hq : ∀ a ∈ Y, ∀ b ∈ Y, ∀ c ∈ Y, ∀ d ∈ Y, a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d →
      (Qc a b c d ↔ Qc (f a) (f b) (f c) (f d))) :
    ∃ s : Bool, ∀ x ∈ inner Y, ∀ y ∈ inner Y, x < y → if s then f x < f y else f y < f x := by
  have Q : ∀ a ∈ Y, ∀ b ∈ Y, ∀ c ∈ Y, ∀ d ∈ Y, a < b → b < c → c < d →
      Qc (f a) (f b) (f c) (f d) := fun a ha b hb c hc d hd h1 h2 h3 =>
    (hq a ha b hb c hc d hd (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)).mp
      (Or.inl ⟨by omega, by omega, by omega, by omega⟩)
  have ne : ∀ a ∈ Y, ∀ b ∈ Y, a ≠ b → f a ≠ f b := fun a ha b hb h e => h (hf ha hb e)
  have L1 : ∀ x ∈ inner Y, ∀ y ∈ inner Y, ∀ z ∈ inner Y, x < y → y < z →
      (f x < f y ↔ f y < f z) ∧ (f x < f y ↔ f x < f z) := by
    intro x hx y hy z hz h1 h2
    obtain ⟨hxY, ⟨u, hu, hux⟩, -⟩ := mem_filter.mp hx
    obtain ⟨hzY, -, ⟨v, hv, hzv⟩⟩ := mem_filter.mp hz
    have hyY := inner_subset Y hy
    exact betw (ne u hu x hxY (by omega)) (ne z hzY v hv (by omega))
      (Q u hu x hxY y hyY z hzY hux h1 h2) (Q u hu x hxY y hyY v hv hux h1 (by omega))
      (Q u hu x hxY z hzY v hv hux (by omega) hzv) (Q u hu y hyY z hzY v hv (by omega) h2 hzv)
      (Q x hxY y hyY z hzY v hv h1 h2 hzv)
  have L2 : ∀ a ∈ inner Y, ∀ x ∈ inner Y, ∀ y ∈ inner Y, ∀ b ∈ inner Y, a ≤ x → x < y → y ≤ b →
      (f x < f y ↔ f a < f b) := by
    intro a ha x hx y hy b hb h1 h2 h3
    have e1 : f a < f y ↔ f a < f b := by
      rcases eq_or_lt_of_le h3 with rfl | h3
      · rfl
      · exact (L1 a ha y hy b hb (by omega) h3).2
    have e2 : f a < f y ↔ f x < f y := by
      rcases eq_or_lt_of_le h1 with rfl | h1
      · rfl
      · exact (L1 a ha x hx y hy h1 h2).2.symm.trans (L1 a ha x hx y hy h1 h2).1
    exact e2.symm.trans e1
  by_cases hex : ∃ x0 ∈ inner Y, ∃ y0 ∈ inner Y, x0 < y0
  · obtain ⟨x0, hx0, y0, hy0, h0⟩ := hex
    refine ⟨decide (f x0 < f y0), fun x hx y hy hxy => ?_⟩
    have key : f x < f y ↔ f x0 < f y0 := by
      rcases le_total x x0 with h1 | h1 <;> rcases le_total y y0 with h2 | h2
      · exact (L2 x hx x hx y hy y0 hy0 le_rfl hxy h2).trans
          (L2 x hx x0 hx0 y0 hy0 y0 hy0 h1 h0 le_rfl).symm
      · exact (L2 x hx x hx y hy y hy le_rfl hxy le_rfl).trans
          (L2 x hx x0 hx0 y0 hy0 y hy h1 h0 h2).symm
      · exact (L2 x0 hx0 x hx y hy y0 hy0 h1 hxy h2)
      · exact (L2 x0 hx0 x hx y hy y hy h1 hxy le_rfl).trans
          (L2 x0 hx0 x0 hx0 y0 hy0 y hy le_rfl h0 h2).symm
    have hne := ne x (inner_subset Y hx) y (inner_subset Y hy) (by omega)
    by_cases hc : f x0 < f y0
    · simp only [hc, decide_true, if_true]; exact key.mpr hc
    · simp only [hc, decide_false, Bool.false_eq_true, if_false]
      have := mt key.mp hc; omega
  · exact ⟨true, fun x hx y hy hxy => absurd ⟨x, hx, y, hy, hxy⟩ hex⟩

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

lemma blk_lt {N a b u v : ℕ} (hu : u < N) (hv : v < N) :
    a * N + u < b * N + v ↔ a < b ∨ (a = b ∧ u < v) := by
  constructor
  · intro h
    rcases lt_trichotomy a b with h1 | rfl | h1
    · exact Or.inl h1
    · exact Or.inr ⟨rfl, by omega⟩
    · exfalso
      have : (b + 1) * N ≤ a * N := Nat.mul_le_mul_right _ h1
      rw [add_mul, one_mul] at this; omega
  · rintro (h1 | ⟨rfl, h1⟩)
    · have : (a + 1) * N ≤ b * N := Nat.mul_le_mul_right _ h1
      rw [add_mul, one_mul] at this; omega
    · omega

lemma lt_iff_blk {N : ℕ} (hN : 0 < N) (z z' : ℕ) :
    z < z' ↔ z / N < z' / N ∨ (z / N = z' / N ∧ z % N < z' % N) := by
  have := blk_lt (a := z / N) (b := z' / N) (Nat.mod_lt z hN) (Nat.mod_lt z' hN)
  rwa [Nat.div_add_mod', Nat.div_add_mod'] at this

/-- The letter in the direction `b`. -/
def flp (b : Bool) (N y : ℕ) : ℕ := if b then y else N - 1 - y

lemma flp_lt (b : Bool) {N y : ℕ} (hy : y < N) : flp b N y < N := by
  cases b <;> simp [flp] <;> omega

lemma flp_lt_iff (b : Bool) {N u v : ℕ} (hu : u < N) (hv : v < N) :
    flp b N u < flp b N v ↔ (if b then u < v else v < u) := by
  cases b <;> simp [flp] <;> omega

/-! ### The product with a block -/

variable {K : ℕ}

/-- Replace each leaf `x` of `T` by a copy of `B` with the leaves `x * N + y`. -/
def prodT (T B : BT) (N : ℕ) : BT := T.bind (fun x => B.map (fun y => x * N + y))

/-- The extended orders: lexicographic, with the new letter in the direction of the type `e`. -/
def prodS (σ : Fin K → ℕ → ℕ) (e : Fin K → Bool) (N : ℕ) : Fin K → ℕ → ℕ :=
  fun i z => σ i (z / N) * N + flp (e i) N (z % N)

section Prod

variable {T B : BT} {N n : ℕ}

lemma mem_blk (hBl : B.leaves = range N) (hN : 0 < N) (x a : ℕ) :
    a ∈ (B.map (fun y => x * N + y)).leaves ↔ a / N = x := by
  rw [leaves_map, mem_image]
  constructor
  · rintro ⟨y, hy, rfl⟩
    rw [hBl, mem_range] at hy
    exact blk_div hy
  · intro h
    refine ⟨a % N, by rw [hBl, mem_range]; exact Nat.mod_lt a hN, ?_⟩
    rw [← h]; exact Nat.div_add_mod' a N

lemma trip_blk (hBl : B.leaves = range N) (hN : 0 < N) {x a b c : ℕ} (ha : a / N = x)
    (hb : b / N = x) (hc : c / N = x) :
    (B.map (fun y => x * N + y)).trip a b c ↔ B.trip (a % N) (b % N) (c % N) := by
  have inj : Set.InjOn (fun y => x * N + y) B.leaves := fun u _ v _ h => by
    simp only at h; omega
  have mem : ∀ z, z / N = x → z % N ∈ B.leaves := fun z _ => by
    rw [hBl, mem_range]; exact Nat.mod_lt z hN
  have eq : ∀ z, z / N = x → x * N + z % N = z := fun z hz => by
    rw [← hz]; exact Nat.div_add_mod' z N
  have := trip_map inj (mem a ha) (mem b hb) (mem c hc)
  simp only [eq a ha, eq b hb, eq c hc] at this
  exact this

lemma prodT_leaves (hTl : T.leaves = range n) (hBl : B.leaves = range N) (hN : 0 < N) :
    (prodT T B N).leaves = range (n * N) := by
  ext a
  unfold prodT
  rw [mem_bind (top := fun z => z / N) (fun x a h => (mem_blk hBl hN x a).mp h), hTl,
    mem_blk hBl hN, mem_range, mem_range, Nat.div_lt_iff_lt_mul hN]
  simp

lemma prodT_WF (hT : T.WF) (hB : B.WF) (hBl : B.leaves = range N) (hN : 0 < N) :
    (prodT T B N).WF :=
  WF_bind (top := fun z => z / N) (fun x a h => (mem_blk hBl hN x a).mp h)
    (fun x => WF_map hB (fun u _ v _ h => Nat.add_left_cancel h)) hT

lemma prodS_lt_top {σ : Fin K → ℕ → ℕ} {e : Fin K → Bool} (hN : 0 < N) {z z' : ℕ} (i : Fin K)
    (hne : σ i (z / N) ≠ σ i (z' / N)) :
    prodS σ e N i z < prodS σ e N i z' ↔ σ i (z / N) < σ i (z' / N) := by
  unfold prodS
  rw [blk_lt (flp_lt _ (Nat.mod_lt z hN)) (flp_lt _ (Nat.mod_lt z' hN))]
  simp only [hne, false_and, or_false]

lemma prodS_lt_same {σ : Fin K → ℕ → ℕ} {e : Fin K → Bool} (hN : 0 < N) {z z' : ℕ} (i : Fin K)
    (h : z / N = z' / N) :
    prodS σ e N i z < prodS σ e N i z' ↔ (if e i then z % N < z' % N else z' % N < z % N) := by
  unfold prodS
  rw [h, blk_lt (flp_lt _ (Nat.mod_lt z hN)) (flp_lt _ (Nat.mod_lt z' hN)),
    flp_lt_iff _ (Nat.mod_lt z hN) (Nat.mod_lt z' hN)]
  simp

lemma ltE_same {σ : Fin K → ℕ → ℕ} {e : Fin K → Bool} (hN : 0 < N) {z z' : ℕ}
    (h : z / N = z' / N) (hzz : z < z') : ltE (prodS σ e N) e z z' := by
  have hm : z % N < z' % N := by
    rcases (lt_iff_blk hN z z').mp hzz with h1 | h1
    · omega
    · exact h1.2
  refine ⟨hzz, fun i => ?_⟩
  by_cases hi : e i = true
  · rw [if_pos hi, prodS_lt_same hN i h, if_pos hi]; exact hm
  · rw [if_neg hi, prodS_lt_same hN i h.symm, if_neg hi]; exact hm

lemma ltE_top {σ : Fin K → ℕ → ℕ} {e ε : Fin K → Bool} (hN : 0 < N) {z z' : ℕ}
    (h : z / N ≠ z' / N) (hinj : ∀ i, σ i (z / N) ≠ σ i (z' / N)) :
    ltE (prodS σ e N) ε z z' ↔ ltE σ ε (z / N) (z' / N) := by
  have hlt : z < z' ↔ z / N < z' / N := by
    rw [lt_iff_blk hN z z']; simp [h]
  unfold ltE
  rw [hlt]
  apply and_congr Iff.rfl
  apply forall_congr'
  intro i
  split_ifs
  · exact prodS_lt_top hN i (hinj i)
  · exact prodS_lt_top hN i (hinj i).symm

lemma ltE_unique {σ : Fin K → ℕ → ℕ} {ε ε' : Fin K → Bool} {x y : ℕ} (h1 : ltE σ ε x y)
    (h2 : ltE σ ε' x y) : ε = ε' := by
  funext i
  have a := h1.2 i
  have b := h2.2 i
  by_cases e1 : ε i = true <;> by_cases e2 : ε' i = true
  · rw [e1, e2]
  · rw [if_pos e1] at a; rw [if_neg e2] at b; omega
  · rw [if_neg e1] at a; rw [if_pos e2] at b; omega
  · simp only [Bool.not_eq_true] at e1 e2; rw [e1, e2]

/-- One step of the construction: the shape. -/
lemma prod_struct {σ : Fin K → ℕ → ℕ} {e : Fin K → Bool} {U : Finset (Fin K → Bool)}
    (hT : T.WF) (hTl : T.leaves = range n) (hσ : ∀ i, Set.InjOn (σ i) (range n))
    (htyp : ∀ x ∈ range n, ∀ y ∈ range n, x < y → ∃ ε ∈ U, ltE σ ε x y)
    (hB : B.WF) (hBl : B.leaves = range N) (hN : 0 < N) :
    (prodT T B N).WF ∧ (prodT T B N).leaves = range (n * N) ∧
    (∀ i, Set.InjOn (prodS σ e N i) (range (n * N))) ∧
    ∀ x ∈ range (n * N), ∀ y ∈ range (n * N), x < y →
      ∃ ε ∈ insert e U, ltE (prodS σ e N) ε x y := by
  have top_lt : ∀ z ∈ range (n * N), z / N ∈ range n := fun z hz => by
    rw [mem_range] at hz ⊢; exact (Nat.div_lt_iff_lt_mul hN).mpr hz
  refine ⟨prodT_WF hT hB hBl hN, prodT_leaves hTl hBl hN, fun i z hz z' hz' h => ?_,
    fun z hz z' hz' h => ?_⟩
  · simp only [prodS] at h
    have h1 : (σ i (z / N) * N + flp (e i) N (z % N)) / N =
        (σ i (z' / N) * N + flp (e i) N (z' % N)) / N := by rw [h]
    have h2 : (σ i (z / N) * N + flp (e i) N (z % N)) % N =
        (σ i (z' / N) * N + flp (e i) N (z' % N)) % N := by rw [h]
    rw [blk_div (flp_lt _ (Nat.mod_lt z hN)), blk_div (flp_lt _ (Nat.mod_lt z' hN))] at h1
    rw [blk_mod (flp_lt _ (Nat.mod_lt z hN)), blk_mod (flp_lt _ (Nat.mod_lt z' hN))] at h2
    have e1 := hσ i (top_lt z hz) (top_lt z' hz') h1
    have e2 : z % N = z' % N := by
      have a := Nat.mod_lt z hN
      have b := Nat.mod_lt z' hN
      unfold flp at h2; split_ifs at h2 <;> omega
    rw [← Nat.div_add_mod' z N, ← Nat.div_add_mod' z' N, e1, e2]
  · by_cases ht : z / N = z' / N
    · exact ⟨e, mem_insert_self _ _, ltE_same hN ht h⟩
    · have hinj : ∀ i, σ i (z / N) ≠ σ i (z' / N) := fun i e' =>
        ht (hσ i (top_lt z hz) (top_lt z' hz') e')
      have hlt : z / N < z' / N := by
        rcases (lt_iff_blk hN z z').mp h with h1 | h1
        · exact h1
        · exact absurd h1.1 ht
      obtain ⟨ε, hε, hl⟩ := htyp _ (top_lt z hz) _ (top_lt z' hz') hlt
      exact ⟨ε, mem_insert_of_mem hε, (ltE_top hN ht hinj).mpr hl⟩

/-- Properties of sets of leaves that pass to images under a strictly monotone map that keeps
the rooted triples. -/
def Transfer (G : BT → Finset ℕ → Prop) : Prop :=
  ∀ (T T' : BT) (C : Finset ℕ) (g : ℕ → ℕ), StrictMonoOn g C → C.image g ⊆ T.leaves →
    (∀ a ∈ C, ∀ b ∈ C, ∀ c ∈ C, a ≠ b → a ≠ c → b ≠ c →
      (T'.trip a b c ↔ T.trip (g a) (g b) (g c))) →
    G T' C → G T (C.image g)

/-- One step of the construction: the bound on chains. -/
lemma prod_bound {σ : Fin K → ℕ → ℕ} {e : Fin K → Bool} {U : Finset (Fin K → Bool)}
    {G : BT → Finset ℕ → Prop} (hG : Transfer G) (b : (Fin K → Bool) → ℕ)
    (hT : T.WF) (hTl : T.leaves = range n) (hσ : ∀ i, Set.InjOn (σ i) (range n))
    (htyp : ∀ x ∈ range n, ∀ y ∈ range n, x < y → ∃ ε ∈ U, ltE σ ε x y)
    (hBl : B.leaves = range N) (hN : 0 < N) (he : e ∉ U)
    (hb : ∀ ε ∈ U, ∀ C ⊆ range n, ChainE σ ε C → G T C → C.card ≤ b ε)
    (hBb : ∀ C ⊆ range N, G B C → C.card ≤ b e) :
    ∀ ε ∈ insert e U, ∀ C ⊆ range (n * N), ChainE (prodS σ e N) ε C → G (prodT T B N) C →
      C.card ≤ b ε := by
  have top_lt : ∀ z ∈ range (n * N), z / N ∈ range n := fun z hz => by
    rw [mem_range] at hz ⊢; exact (Nat.div_lt_iff_lt_mul hN).mpr hz
  have htop : ∀ x a, a ∈ ((fun x => B.map (fun y => x * N + y)) x).leaves → a / N = x :=
    fun x a h => (mem_blk hBl hN x a).mp h
  have hinj : ∀ z ∈ range (n * N), ∀ z' ∈ range (n * N), z / N ≠ z' / N →
      ∀ i, σ i (z / N) ≠ σ i (z' / N) := fun z hz z' hz' ht i e' =>
    ht (hσ i (top_lt z hz) (top_lt z' hz') e')
  intro ε hε C hC hch hGC
  by_cases hεe : ε = e
  · subst hεe
    -- all leaves of `C` are in one block
    have same : ∀ z ∈ C, ∀ z' ∈ C, z / N = z' / N := by
      intro z hz z' hz'
      by_contra ht
      wlog hlt : z < z' generalizing z z'
      · have hlt' : z' < z := by
          rcases lt_trichotomy z z' with h | h | h
          · exact absurd h hlt
          · exact absurd (h ▸ rfl) ht
          · exact h
        exact this z' hz' z hz (Ne.symm ht) hlt'
      have hl := (ltE_top hN ht (hinj z (hC hz) z' (hC hz') ht)).mp (hch z hz z' hz' hlt)
      have htl : z / N < z' / N := by
        rcases (lt_iff_blk hN z z').mp hlt with h1 | h1
        · exact h1
        · exact absurd h1.1 ht
      obtain ⟨ε', hε', hl'⟩ := htyp _ (top_lt z (hC hz)) _ (top_lt z' (hC hz')) htl
      exact he (ltE_unique hl' hl ▸ hε')
    rcases C.eq_empty_or_nonempty with rfl | ⟨z0, hz0⟩
    · simp
    have hsm : StrictMonoOn (· % N) C := fun z hz z' hz' h => by
      rcases (lt_iff_blk hN z z').mp h with h1 | h1
      · exact absurd (same z hz z' hz') (ne_of_lt h1)
      · exact h1.2
    have hx : z0 / N ∈ T.leaves := hTl ▸ top_lt z0 (hC hz0)
    have himg : C.image (· % N) ⊆ range N := fun y hy => by
      obtain ⟨z, -, rfl⟩ := mem_image.mp hy
      exact mem_range.mpr (Nat.mod_lt z hN)
    have := hG B (prodT T B N) C (· % N) hsm (hBl ▸ himg) (fun a ha b' hb c hc _ _ _ => by
      have ta := same a ha z0 hz0
      have tb := same b' hb z0 hz0
      have tc := same c hc z0 hz0
      unfold prodT
      rw [trip_bind_same htop ((mem_blk hBl hN _ a).mpr ta) ((mem_blk hBl hN _ b').mpr tb)
        ((mem_blk hBl hN _ c).mpr tc) hT hx, trip_blk hBl hN ta tb tc]) hGC
    have h := hBb _ himg this
    rwa [card_image_of_injOn hsm.injOn] at h
  · have he' : ε ∈ U := by
      rcases mem_insert.mp hε with h | h
      · exact absurd h hεe
      · exact h
    -- the leaves of `C` are in different blocks
    have diff : ∀ z ∈ C, ∀ z' ∈ C, z ≠ z' → z / N ≠ z' / N := by
      intro z hz z' hz' hne ht
      wlog hlt : z < z' generalizing z z'
      · exact this z' hz' z hz (Ne.symm hne) ht.symm (by omega)
      exact hεe (ltE_unique (hch z hz z' hz' hlt) (ltE_same hN ht hlt))
    have hsm : StrictMonoOn (· / N) C := fun z hz z' hz' h => by
      rcases (lt_iff_blk hN z z').mp h with h1 | h1
      · exact h1
      · exact absurd h1.1 (diff z hz z' hz' (ne_of_lt h))
    have himg : C.image (· / N) ⊆ range n := fun y hy => by
      obtain ⟨z, hz, rfl⟩ := mem_image.mp hy
      exact top_lt z (hC hz)
    have hblk : ∀ z ∈ C, z ∈ ((fun x => B.map (fun y => x * N + y)) (z / N)).leaves :=
      fun z _ => (mem_blk hBl hN _ z).mpr rfl
    have := hG T (prodT T B N) C (· / N) hsm (hTl ▸ himg) (fun a ha b' hb c hc hab hac hbc => by
      unfold prodT
      exact trip_bind_top htop (hblk a ha) (hblk b' hb) (hblk c hc) (diff a ha b' hb hab)
        (diff a ha c hc hac) (diff b' hb c hc hbc) T) hGC
    have hchain : ChainE σ ε (C.image (· / N)) := by
      intro x hx y hy hxy
      obtain ⟨z, hz, rfl⟩ := mem_image.mp hx
      obtain ⟨z', hz', rfl⟩ := mem_image.mp hy
      have hzz : z < z' := by
        rcases lt_trichotomy z z' with h | h | h
        · exact h
        · subst h; omega
        · exact absurd hxy (not_lt.mpr (le_of_lt (hsm hz' hz h)))
      exact (ltE_top hN (diff z hz z' hz' (ne_of_lt hzz))
        (hinj z (hC hz) z' (hC hz') (diff z hz z' hz' (ne_of_lt hzz)))).mp (hch z hz z' hz' hzz)
    have h := hb ε he' _ himg hchain this
    rwa [card_image_of_injOn hsm.injOn] at h

end Prod

/-! ### Iterating over the types -/

section Build

variable (Bf : (Fin K → Bool) → BT) (Nf : (Fin K → Bool) → ℕ)

/-- The tree for the list of types `l`: the last type of the list is the first letter. -/
def bT : List (Fin K → Bool) → BT
  | [] => leaf 0
  | e :: l => prodT (bT l) (Bf e) (Nf e)

/-- The orders for the list of types `l`. -/
def bS : List (Fin K → Bool) → Fin K → ℕ → ℕ
  | [] => fun _ z => z
  | e :: l => prodS (bS l) e (Nf e)

/-- The number of leaves. -/
def bN : List (Fin K → Bool) → ℕ
  | [] => 1
  | e :: l => bN l * Nf e

lemma bN_eq : ∀ l : List (Fin K → Bool), bN Nf l = (l.map Nf).prod
  | [] => rfl
  | e :: l => by simp only [bN, bN_eq l, List.map_cons, List.prod_cons, mul_comm]

variable {Bf Nf}

lemma b_struct (hB : ∀ e, (Bf e).WF ∧ (Bf e).leaves = range (Nf e)) (hN : ∀ e, 0 < Nf e) :
    ∀ l : List (Fin K → Bool), (bT Bf Nf l).WF ∧ (bT Bf Nf l).leaves = range (bN Nf l) ∧
      (∀ i, Set.InjOn (bS Nf l i) (range (bN Nf l))) ∧
      ∀ x ∈ range (bN Nf l), ∀ y ∈ range (bN Nf l), x < y →
        ∃ ε ∈ l.toFinset, ltE (bS Nf l) ε x y
  | [] => by
    refine ⟨trivial, by simp [bT, bN], fun i => ?_, fun x hx y hy h => ?_⟩
    · intro u _ v _ h; exact h
    · simp only [bN, mem_range] at hx hy; omega
  | e :: l => by
    obtain ⟨h1, h2, h3, h4⟩ := b_struct hB hN l
    have := prod_struct (e := e) h1 h2 h3 h4 (hB e).1 (hB e).2 (hN e)
    simpa only [bT, bS, bN, List.toFinset_cons] using this

lemma b_bound (hB : ∀ e, (Bf e).WF ∧ (Bf e).leaves = range (Nf e)) (hN : ∀ e, 0 < Nf e)
    {G : BT → Finset ℕ → Prop} (hG : Transfer G) (b : (Fin K → Bool) → ℕ)
    (hBb : ∀ e, ∀ C ⊆ range (Nf e), G (Bf e) C → C.card ≤ b e) :
    ∀ l : List (Fin K → Bool), l.Nodup → ∀ ε ∈ l.toFinset, ∀ C ⊆ range (bN Nf l),
      ChainE (bS Nf l) ε C → G (bT Bf Nf l) C → C.card ≤ b ε
  | [], _ => by simp
  | e :: l, hnd => by
    obtain ⟨hel, hnd'⟩ := List.nodup_cons.mp hnd
    obtain ⟨h1, h2, h3, h4⟩ := b_struct hB hN l
    have := prod_bound (e := e) hG b h1 h2 h3 h4 (hB e).2 (hN e)
      (by simpa using hel) (b_bound hB hN hG b hBb l hnd') (hBb e)
    simpa only [bT, bS, bN, List.toFinset_cons] using this

end Build

/-! ### Transfer of agreement and of chains -/

lemma transfer_agS : Transfer AgS := by
  intro T T' C g hg _ htr hag a' ha' b' hb' c' hc' d' hd' h1 h2 h3
  obtain ⟨a, ha, rfl⟩ := mem_image.mp ha'
  obtain ⟨b, hb, rfl⟩ := mem_image.mp hb'
  obtain ⟨c, hc, rfl⟩ := mem_image.mp hc'
  obtain ⟨d, hd, rfl⟩ := mem_image.mp hd'
  have e1 := (hg.lt_iff_lt ha hb).mp h1
  have e2 := (hg.lt_iff_lt hb hc).mp h2
  have e3 := (hg.lt_iff_lt hc hd).mp h3
  have q := hag a ha b hb c hc d hd e1 e2 e3
  unfold Qt at q ⊢
  rwa [htr a ha b hb c hc (by omega) (by omega) (by omega),
    htr a ha b hb d hd (by omega) (by omega) (by omega),
    htr c hc d hd a ha (by omega) (by omega) (by omega),
    htr c hc d hd b hb (by omega) (by omega) (by omega)] at q

lemma transfer_inc : Transfer IncCh := by
  intro T T' C g hg hsub htr hC
  refine ⟨hsub, fun u' hu' v' hv' w' hw' hvw h1 h2 => ?_⟩
  obtain ⟨u, hu, rfl⟩ := mem_image.mp hu'
  obtain ⟨v, hv, rfl⟩ := mem_image.mp hv'
  obtain ⟨w, hw, rfl⟩ := mem_image.mp hw'
  have e1 := (hg.lt_iff_lt hu hv).mp h1
  have e2 := (hg.lt_iff_lt hu hw).mp h2
  have hvw' : v ≠ w := fun h => hvw (h ▸ rfl)
  exact (htr v hv w hw u hu hvw' (by omega) (by omega)).mp (hC.2 u hu v hv w hw hvw' e1 e2)

lemma transfer_dec : Transfer DecCh := by
  intro T T' C g hg hsub htr hC
  refine ⟨hsub, fun u' hu' v' hv' w' hw' hvw h1 h2 => ?_⟩
  obtain ⟨u, hu, rfl⟩ := mem_image.mp hu'
  obtain ⟨v, hv, rfl⟩ := mem_image.mp hv'
  obtain ⟨w, hw, rfl⟩ := mem_image.mp hw'
  have e1 := (hg.lt_iff_lt hv hu).mp h1
  have e2 := (hg.lt_iff_lt hw hu).mp h2
  have hvw' : v ≠ w := fun h => hvw (h ▸ rfl)
  exact (htr v hv w hw u hu hvw' (by omega) (by omega)).mp (hC.2 u hu v hv w hw hvw' e1 e2)

/-! ### The lower bounds -/

lemma card_types : (univ : Finset (Fin K → Bool)).toList.length = 2 ^ K := by
  simp

/-- **Theorem 7, lower bound.** For `m ≥ 4` there are a tree with `p_{m-3}^(2^K)` leaves and
`K + 1` caterpillars without a common agreement set of `m` leaves. -/
theorem T7_lower (K m : ℕ) (hm : 4 ≤ m) : ∃ T : BT, T.WF ∧
    T.leaves.card = pell (m - 3) ^ (2 ^ K) ∧ ∃ σ : Fin K → ℕ → ℕ,
      (∀ i, Set.InjOn (σ i) T.leaves) ∧ ∀ S ⊆ T.leaves, AgreeAll T σ S → S.card ≤ m - 1 := by
  obtain ⟨T0, w0, c0, s0⟩ := lower_bound (m - 4)
  have e3 : m - 4 + 1 = m - 3 := by omega
  rw [e3] at c0 s0
  set N := pell (m - 3) with hNdef
  have hN : 0 < N := by have := pell_ge_self (m - 3); omega
  set B := T0.map (ren T0 0) with hBdef
  have hBw : B.WF := WF_map w0 (ren_strictMonoOn T0 0).injOn
  have hBl : B.leaves = range N := by
    rw [hBdef, ren_leaves, c0, zero_add, range_eq_Ico]
  have hBs := small_map (ren_strictMonoOn T0 0) s0
  set l := (univ : Finset (Fin K → Bool)).toList with hl
  have hB : ∀ e : Fin K → Bool, ((fun _ => B) e).WF ∧ ((fun _ => B) e).leaves =
      range ((fun _ => N) e) := fun _ => ⟨hBw, hBl⟩
  obtain ⟨h1, h2, h3, -⟩ := b_struct hB (fun _ => hN) l
  have hcard : bN (fun _ => N) l = N ^ (2 ^ K) := by
    rw [bN_eq, List.map_const', List.prod_replicate, hl, card_types]
  refine ⟨bT (fun _ => B) (fun _ => N) l, h1, by rw [h2, card_range, hcard],
    bS (fun _ => N) l, fun i => h2 ▸ h3 i, fun S hS hag => ?_⟩
  have hbd := b_bound hB (fun _ => hN) transfer_agS (fun _ => m - 3)
    (fun _ C hC hag' => hBs C (hBl ▸ hC) hag') l (by rw [hl]; exact nodup_toList _)
  -- the inner part of `S` is a chain of one type
  have hdir : ∀ i, ∃ s : Bool, ∀ x ∈ inner S, ∀ y ∈ inner S, x < y →
      if s then bS (fun _ => N) l i x < bS (fun _ => N) l i y
      else bS (fun _ => N) l i y < bS (fun _ => N) l i x := by
    intro i
    refine rigid (fun u hu v hv h => h3 i (h2 ▸ hS hu) (h2 ▸ hS hv) h) ?_
    intro a ha b hb c hc d hd hab hac had hbc hbd hcd
    have := hag.2 i a ha b hb c hc d hd hab hac had hbc hbd hcd
    exact this
  choose ε hε using hdir
  have hch : ChainE (bS (fun _ => N) l) ε (inner S) := fun x hx y hy hxy => ⟨hxy, fun i => hε i x hx y hy hxy⟩
  have hin : inner S ⊆ range (bN (fun _ => N) l) := (inner_subset S).trans (h2 ▸ hS)
  have := hbd ε (by rw [hl, toList_toFinset]; exact mem_univ _) (inner S) hin hch
    ((agS_of_agree hag.1).mono (inner_subset S))
  have := card_le_inner S
  omega

/-- **Theorem 9, lower bound.** For all `a ε, d ε` there are a rooted tree with
`∏_ε D(a_ε, d_ε)` leaves and orders such that for each type `ε` the chains of `<_ε` that are
increasing chains have at most `a ε` steps and the decreasing ones at most `d ε` steps. -/
theorem T9_lower (a d : (Fin K → Bool) → ℕ) : ∃ R : BT, R.WF ∧
    R.leaves.card = ∏ ε, D (a ε) (d ε) ∧ ∃ σ : Fin K → ℕ → ℕ, (∀ i, Set.InjOn (σ i) R.leaves) ∧
      (∀ ε C, ChainE σ ε C → IncCh R C → C.card ≤ a ε + 1) ∧
      (∀ ε C, ChainE σ ε C → DecCh R C → C.card ≤ d ε + 1) := by
  set Bf : (Fin K → Bool) → BT := fun e => Rt (a e) (d e) 0
  set Nf : (Fin K → Bool) → ℕ := fun e => D (a e) (d e)
  have hB : ∀ e, (Bf e).WF ∧ (Bf e).leaves = range (Nf e) := fun e => by
    obtain ⟨w, lv, -, -⟩ := Rt_props (a e) (d e) 0
    exact ⟨w, by rw [lv, zero_add, range_eq_Ico]⟩
  have hN : ∀ e, 0 < Nf e := fun e => by
    have := (hB e).2
    have hne := leaves_nonempty (Bf e)
    rw [this] at hne
    exact nonempty_range_iff.mp hne |> Nat.pos_of_ne_zero
  set l := (univ : Finset (Fin K → Bool)).toList with hl
  have hnd : l.Nodup := by rw [hl]; exact nodup_toList _
  have hmem : ∀ ε, ε ∈ l.toFinset := fun ε => by rw [hl, toList_toFinset]; exact mem_univ _
  obtain ⟨h1, h2, h3, -⟩ := b_struct hB hN l
  have hi := b_bound hB hN transfer_inc (fun e => a e + 1)
    (fun e C _ hC => (Rt_props (a e) (d e) 0).2.2.1 C hC) l hnd
  have hd := b_bound hB hN transfer_dec (fun e => d e + 1)
    (fun e C _ hC => (Rt_props (a e) (d e) 0).2.2.2 C hC) l hnd
  refine ⟨bT Bf Nf l, h1, ?_, bS Nf l, fun i => h2 ▸ h3 i,
    fun ε C hch hC => hi ε (hmem ε) C (h2 ▸ hC.1) hch hC,
    fun ε C hch hC => hd ε (hmem ε) C (h2 ▸ hC.1) hch hC⟩
  rw [h2, card_range, bN_eq, hl, prod_map_toList]

end OneCat

-- ===== Part: Sev =====
/-!
# Several caterpillars and one binary tree: Theorem 7, Corollary 8, Theorem 9

`K + 1` caterpillars (so `k = K + 2` trees in all and `q = 2^(k-2) = 2^K`) and one binary tree.

* `PKnum K m`: the least `n` such that any binary tree and any `K + 1` caterpillars on `n` or
  more leaves have a common agreement set of `m` leaves.
* `gk K n`: the largest `m` such that a common agreement set of `m` leaves always exists for
  `n` leaves.
-/

open Finset

namespace OneCat

open BT

variable {K : ℕ}

/-- The numbers `n` such that any tree and `K + 1` caterpillars (the order of `ℕ` and the
orders `σ i`) on at least `n` leaves have a common agreement set of `m` leaves. -/
def PKset (K m : ℕ) : Set ℕ :=
  {n | ∀ T : BT, T.WF → n ≤ T.leaves.card → ∀ σ : Fin K → ℕ → ℕ,
    (∀ i, Set.InjOn (σ i) T.leaves) → ∃ S ⊆ T.leaves, S.card = m ∧ AgreeAll T σ S}

/-- `P_k(m)` for `k = K + 2`, the least such `n`. -/
noncomputable def PKnum (K m : ℕ) : ℕ := sInf (PKset K m)

lemma mem_PKset {m : ℕ} (hm : 4 ≤ m) : pell (m - 1) ^ (2 ^ K) + 1 ∈ PKset K m := by
  intro T hT hc σ hσ
  by_contra hno
  push Not at hno
  have := T7_upper m hm T hT σ hσ (fun S hS hSc hag => hno S hS hSc hag)
  omega

/-- **Theorem 7.** For `m ≥ 4`: `p_{m-3}^q + 1 ≤ P_k(m) ≤ p_{m-1}^q + 1`, `q = 2^(k-2)`. -/
theorem T7 (K m : ℕ) (hm : 4 ≤ m) :
    pell (m - 3) ^ (2 ^ K) + 1 ≤ PKnum K m ∧ PKnum K m ≤ pell (m - 1) ^ (2 ^ K) + 1 := by
  refine ⟨le_csInf ⟨_, mem_PKset hm⟩ fun n hn => ?_, Nat.sInf_le (mem_PKset hm)⟩
  by_contra h
  obtain ⟨T, hT, hc, σ, hσ, hb⟩ := T7_lower K m hm
  obtain ⟨S, hS, hSc, hag⟩ := hn T hT (by omega) σ hσ
  have := hb S hS hag
  omega

/-! ### Corollary 8 -/

/-- The sizes `m` of common agreement sets that exist for all trees and `K + 1` caterpillars
on `n` leaves. -/
def GKset (K n : ℕ) : Set ℕ :=
  {m | ∀ T : BT, T.WF → T.leaves.card = n → ∀ σ : Fin K → ℕ → ℕ,
    (∀ i, Set.InjOn (σ i) T.leaves) → ∃ S ⊆ T.leaves, S.card = m ∧ AgreeAll T σ S}

/-- `g_k(n)` for `k = K + 2`, the largest such `m`. -/
noncomputable def gk (K n : ℕ) : ℕ := sSup (GKset K n)

lemma GKset_down {n m m' : ℕ} (h : m ∈ GKset K n) (hm : m' ≤ m) : m' ∈ GKset K n := by
  intro T hT hc σ hσ
  obtain ⟨S, hS, hSc, hag⟩ := h T hT hc σ hσ
  obtain ⟨S', hS', hS'c⟩ := exists_subset_card_eq (show m' ≤ S.card by omega)
  exact ⟨S', hS'.trans hS, hS'c, hag.mono hS'⟩

/-- **Corollary 8, first part.** If `m ≥ 4` and `p_{m-1}^q < n ≤ p_m^q`, then
`m ≤ g_k(n) ≤ m + 2`. -/
theorem gk_range {m n : ℕ} (hm : 4 ≤ m) (h1 : pell (m - 1) ^ (2 ^ K) < n)
    (h2 : n ≤ pell m ^ (2 ^ K)) : m ≤ gk K n ∧ gk K n ≤ m + 2 := by
  have mem : m ∈ GKset K n := by
    intro T hT hc σ hσ
    by_contra hno
    push Not at hno
    have := T7_upper m hm T hT σ hσ (fun S hS hSc hag => hno S hS hSc hag)
    omega
  have nmem : m + 3 ∉ GKset K n := by
    intro h
    obtain ⟨T, hT, hc, σ, hσ, hb⟩ := T7_lower K (m + 3) (by omega)
    rw [show m + 3 - 3 = m by omega] at hc
    obtain ⟨s, hs, hsc⟩ := exists_subset_card_eq (show n ≤ T.leaves.card by omega)
    have hne : s.Nonempty := by rw [← card_pos]; omega
    obtain ⟨T', w, lv, tr⟩ := restrict_exists hT hs hne
    obtain ⟨S, hS, hSc, hag⟩ := h T' w (by rw [lv, hsc]) σ
      (fun i => (hσ i).mono (by rw [lv]; exact_mod_cast hs))
    have hSs : S ⊆ s := lv ▸ hS
    have hagT : AgreeAll T σ S := by
      refine ⟨fun a ha b hb c hc d hd h1 h2 h3 h4 h5 h6 => ?_, hag.2⟩
      rw [hag.1 a ha b hb c hc d hd h1 h2 h3 h4 h5 h6]
      exact Qt_restrict tr (hSs ha) (hSs hb) (hSs hc) (hSs hd)
    have := hb S (hSs.trans hs) hagT
    omega
  have ub : ∀ k ∈ GKset K n, k ≤ m + 2 := fun k hk => by
    by_contra hk'
    exact nmem (GKset_down hk (by omega))
  exact ⟨le_csSup ⟨m + 2, ub⟩ mem, csSup_le ⟨m, mem⟩ ub⟩

lemma pell_monotone : Monotone pell := monotone_nat_of_le_succ pell_mono

/-- Every `n > p_3^q` lies in one of the ranges `p_{m-1}^q < n ≤ p_m^q` with `m ≥ 4`. -/
lemma exists_range_pow {n : ℕ} (hn : pell 3 ^ (2 ^ K) < n) :
    ∃ m, 4 ≤ m ∧ pell (m - 1) ^ (2 ^ K) < n ∧ n ≤ pell m ^ (2 ^ K) := by
  have hex : ∃ m, n ≤ pell m ^ (2 ^ K) :=
    ⟨n, (pell_ge_self n).trans (Nat.le_self_pow (by positivity) _)⟩
  classical
  refine ⟨Nat.find hex, ?_, ?_, Nat.find_spec hex⟩
  · by_contra h
    have hs := Nat.find_spec hex
    have : pell (Nat.find hex) ^ (2 ^ K) ≤ pell 3 ^ (2 ^ K) :=
      Nat.pow_le_pow_left (pell_monotone (by omega)) _
    omega
  · by_contra h
    push Not at h
    have h0 : 0 < Nat.find hex := by
      by_contra h0
      have hs := Nat.find_spec hex
      rw [show Nat.find hex = 0 by omega] at hs
      have : pell 0 ^ (2 ^ K) ≤ pell 3 ^ (2 ^ K) := Nat.pow_le_pow_left (pell_monotone (by omega)) _
      omega
    exact Nat.find_min hex (show Nat.find hex - 1 < Nat.find hex by omega) h

/-- **Corollary 8, second part.** For `n > p_3^q`:
`log n / (q log(1+√2)) + 1 ≤ g_k(n) < log n / (q log(1+√2)) + 5`; so for fixed `k`,
`g_k(n) = log n / (2^(k-2) log(1+√2)) + O(1)`. -/
theorem gk_log {n : ℕ} (hn : pell 3 ^ (2 ^ K) < n) :
    Real.log n / ((2 : ℝ) ^ K * Real.log phi) + 1 ≤ gk K n ∧
      (gk K n : ℝ) < Real.log n / ((2 : ℝ) ^ K * Real.log phi) + 5 := by
  obtain ⟨m, hm, h1, h2⟩ := exists_range_pow hn
  obtain ⟨g1, g2⟩ := gk_range hm h1 h2
  have hphi : 0 < Real.log phi := Real.log_pos (by linarith [phi_two])
  have hq : (0 : ℝ) < 2 ^ K := by positivity
  have hqphi : 0 < (2 : ℝ) ^ K * Real.log phi := mul_pos hq hphi
  have hnpos : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have hphi0 : (0 : ℝ) ≤ phi := by linarith [phi_two]
  have up : (n : ℝ) ≤ (phi ^ (m - 1)) ^ (2 ^ K) := by
    have := pell_hi (m - 1)
    rw [Nat.sub_add_cancel (by omega)] at this
    calc (n : ℝ) ≤ ((pell m ^ (2 ^ K) : ℕ) : ℝ) := by exact_mod_cast h2
      _ = (pell m : ℝ) ^ (2 ^ K) := by push_cast; ring
      _ ≤ _ := pow_le_pow_left₀ (Nat.cast_nonneg _) this _
  have lo : (phi ^ (m - 3)) ^ (2 ^ K) < (n : ℝ) := by
    have := pell_lo (m - 3)
    rw [show m - 3 + 2 = m - 1 by omega] at this
    calc (phi ^ (m - 3)) ^ (2 ^ K) ≤ (pell (m - 1) : ℝ) ^ (2 ^ K) :=
          pow_le_pow_left₀ (pow_nonneg hphi0 _) this _
      _ = ((pell (m - 1) ^ (2 ^ K) : ℕ) : ℝ) := by push_cast; ring
      _ < n := by exact_mod_cast h1
  have l1 : Real.log n ≤ (2 : ℝ) ^ K * (((m - 1 : ℕ) : ℝ) * Real.log phi) := by
    have := Real.log_le_log hnpos up
    rw [Real.log_pow, Real.log_pow] at this
    exact_mod_cast this
  have l2 : (2 : ℝ) ^ K * (((m - 3 : ℕ) : ℝ) * Real.log phi) < Real.log n := by
    have := Real.log_lt_log (pow_pos (pow_pos (by linarith [phi_two]) _) _) lo
    rw [Real.log_pow, Real.log_pow] at this
    exact_mod_cast this
  rw [Nat.cast_sub (by omega)] at l1 l2
  push_cast at l1 l2
  have g1' : (m : ℝ) ≤ gk K n := by exact_mod_cast g1
  have g2' : (gk K n : ℝ) ≤ m + 2 := by exact_mod_cast g2
  constructor
  · have : Real.log n / ((2 : ℝ) ^ K * Real.log phi) ≤ (m : ℝ) - 1 := by
      rw [div_le_iff₀ hqphi]; nlinarith
    linarith
  · have : (m : ℝ) - 3 < Real.log n / ((2 : ℝ) ^ K * Real.log phi) := by
      rw [lt_div_iff₀ hqphi]; nlinarith
    linarith

/-! ### Theorem 9 -/

/-- **Theorem 9.** For a rooted tree `R` and orders `σ i`: if for each type `ε` the chains of
`<_ε` that are increasing chains of `R` have at most `a ε` steps and the decreasing ones at most
`d ε` steps, then `R` has at most `∏_ε D(a_ε, d_ε)` leaves; and this number is attained. -/
theorem T9 (a d : (Fin K → Bool) → ℕ) :
    (∀ (R : BT) (σ : Fin K → ℕ → ℕ), R.WF → (∀ i, Set.InjOn (σ i) R.leaves) →
      (∀ ε C, ChainE σ ε C → IncCh R C → C.card ≤ a ε + 1) →
      (∀ ε C, ChainE σ ε C → DecCh R C → C.card ≤ d ε + 1) →
      R.leaves.card ≤ ∏ ε, D (a ε) (d ε)) ∧
    ∃ R : BT, R.WF ∧ R.leaves.card = ∏ ε, D (a ε) (d ε) ∧ ∃ σ : Fin K → ℕ → ℕ,
      (∀ i, Set.InjOn (σ i) R.leaves) ∧
      (∀ ε C, ChainE σ ε C → IncCh R C → C.card ≤ a ε + 1) ∧
      (∀ ε C, ChainE σ ε C → DecCh R C → C.card ≤ d ε + 1) :=
  ⟨fun R σ hR hσ ha hd => T9_upper R hR σ hσ a d ha hd, T9_lower a d⟩

end OneCat

/-!
# Unrooted binary trees are determined by their quartets (version 6)

A tree `BT` is read as an unrooted binary tree by suppressing the root. Two rooted trees give
the same unrooted tree if one arises from the other by exchanging children and by moving the
root along edges (`UEq`).

* `determ`: rooted binary trees on the same leaves with the same rooted triples are isomorphic.
* `ueq_iff_qt`: two trees on the same leaves give the same unrooted tree if and only if they have
  the same quartets.
* `agree_iff_induced`: `AgreeCT T S` (all quartets of `S` agree with the caterpillar) holds if
  and only if the tree that `T` induces on `S` is, as an unrooted tree, the caterpillar on `S`.
-/

open Finset

namespace OneCat

open BT

/-! ### Rooted trees and rooted triples -/

/-- Isomorphism of rooted binary trees with the same leaf labels; the two children of a vertex
are not ordered. -/
inductive Iso : BT → BT → Prop
  | leaf (a : ℕ) : Iso (leaf a) (leaf a)
  | node {l r l' r' : BT} : Iso l l' → Iso r r' → Iso (node l r) (node l' r')
  | swap {l r l' r' : BT} : Iso l r' → Iso r l' → Iso (node l r) (node l' r')

lemma iso_leaves {X Y : BT} (h : Iso X Y) : X.leaves = Y.leaves := by
  induction h with
  | leaf a => rfl
  | node _ _ ih1 ih2 => simp only [leaves_node, ih1, ih2]
  | swap _ _ ih1 ih2 => simp only [leaves_node, ih1, ih2, union_comm]

lemma iso_trip {X Y : BT} (h : Iso X Y) (a b c : ℕ) : X.trip a b c ↔ Y.trip a b c := by
  induction h with
  | leaf a => exact Iff.rfl
  | node h1 h2 ih1 ih2 =>
    rw [trip_node, trip_node, ih1, ih2, iso_leaves h1, iso_leaves h2]
  | swap h1 h2 ih1 ih2 =>
    rw [trip_swap, trip_node, trip_node, ih1, ih2, iso_leaves h1, iso_leaves h2]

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
        fun a ha b hb c hc h1 h2 h3 => (htr a ha b hb c hc h1 h2 h3).trans (trip_swap _ _ _ _ _)
      obtain ⟨e1, e2⟩ := split_eq hX hY' hlv' htr' hx hx'
      exact Iso.swap
        (determ l hX.1 r' hY.2.1 e1 (trip_part hX hY' (Or.inl rfl) (Or.inl rfl) e1 htr'))
        (determ r hX.2.1 l' hY.1 e2 (trip_part hX hY' (Or.inr rfl) (Or.inr rfl) e2 htr'))


lemma iso_refl : ∀ X : BT, Iso X X
  | leaf a => Iso.leaf a
  | node l r => Iso.node (iso_refl l) (iso_refl r)

lemma iso_wf {X Y : BT} (h : Iso X Y) : X.WF ↔ Y.WF := by
  induction h with
  | leaf a => exact Iff.rfl
  | node h1 h2 ih1 ih2 =>
    simp only [WF_node, ih1, ih2, iso_leaves h1, iso_leaves h2]
  | swap h1 h2 ih1 ih2 =>
    simp only [WF_node, ih1, ih2, iso_leaves h1, iso_leaves h2, disjoint_comm]
    tauto

/-! ### Unrooted trees -/

/-- `UEq X Y`: `X` and `Y` give the same unrooted binary tree. It is generated by isomorphism of
rooted trees (exchanging children) and by moving the root along an edge:
`node (node X Y) Z` and `node X (node Y Z)` both have one inner vertex joining `X`, `Y` and `Z`
after the root is suppressed. -/
inductive UEq : BT → BT → Prop
  | iso {X Y : BT} : Iso X Y → UEq X Y
  | rot (X Y Z : BT) : UEq (node (node X Y) Z) (node X (node Y Z))
  | symm {X Y : BT} : UEq X Y → UEq Y X
  | trans {X Y Z : BT} : UEq X Y → UEq Y Z → UEq X Z

lemma ueq_leaves {X Y : BT} (h : UEq X Y) : X.leaves = Y.leaves := by
  induction h with
  | iso h => exact iso_leaves h
  | rot X Y Z => simp only [leaves_node, union_assoc]
  | symm _ ih => exact ih.symm
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

lemma ueq_wf {X Y : BT} (h : UEq X Y) : X.WF ↔ Y.WF := by
  induction h with
  | iso h => exact iso_wf h
  | rot X Y Z =>
    simp only [WF_node, leaves_node, disjoint_union_left, disjoint_union_right]
    tauto
  | symm _ ih => exact ih.symm
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

/-- The same unrooted tree has the same quartets. -/
lemma ueq_qt {X Y : BT} (h : UEq X Y) (hX : X.WF) {a b c d : ℕ} (ha : a ∈ X.leaves)
    (hb : b ∈ X.leaves) (hc : c ∈ X.leaves) (hd : d ∈ X.leaves) :
    X.Qt a b c d ↔ Y.Qt a b c d := by
  induction h with
  | iso h => simp only [Qt, iso_trip h]
  | rot X Y Z => exact Qt_rot hX ha hb hc hd
  | symm h ih =>
    have hY := (ueq_wf h).mpr hX
    rw [← ueq_leaves h] at ha hb hc hd
    exact (ih hY ha hb hc hd).symm
  | trans h1 _ ih1 ih2 =>
    have hY := (ueq_wf h1).mp hX
    rw [ih1 hX ha hb hc hd]
    rw [ueq_leaves h1] at ha hb hc hd
    exact ih2 hY ha hb hc hd

/-- Moving the root to the edge at a leaf `c`. -/
lemma reroot : ∀ (T A : BT) (c : ℕ), c ∈ T.leaves → ∃ B, UEq (node T A) (node (leaf c) B)
  | leaf x, A, c, hc => by
    rw [leaves_leaf, mem_singleton] at hc
    subst hc
    exact ⟨A, UEq.iso (iso_refl _)⟩
  | node l r, A, c, hc => by
    rw [leaves_node, mem_union] at hc
    rcases hc with hc | hc
    · obtain ⟨B, hB⟩ := reroot l (node r A) c hc
      exact ⟨B, UEq.trans (UEq.rot l r A) hB⟩
    · obtain ⟨B, hB⟩ := reroot r (node l A) c hc
      exact ⟨B, UEq.trans (UEq.iso (Iso.node (Iso.swap (iso_refl l) (iso_refl r)) (iso_refl A)))
        (UEq.trans (UEq.rot r l A) hB)⟩

lemma reroot_top (X : BT) (c : ℕ) (hc : c ∈ X.leaves) (hX : ∀ a, X ≠ leaf a) :
    ∃ B, UEq X (node (leaf c) B) := by
  cases X with
  | leaf a => exact absurd rfl (hX a)
  | node l r =>
    rw [leaves_node, mem_union] at hc
    rcases hc with hc | hc
    · exact reroot l r c hc
    · obtain ⟨B, hB⟩ := reroot r l c hc
      exact ⟨B, UEq.trans (UEq.iso (Iso.swap (iso_refl l) (iso_refl r))) hB⟩

/-- With the root at the leaf `c`, the quartets `ab|dc` are the rooted triples `ab|d`. -/
lemma qt_at_leaf {c : ℕ} {B : BT} (hW : (node (leaf c) B).WF) {a b d : ℕ} (ha : a ∈ B.leaves)
    (hb : b ∈ B.leaves) (hd : d ∈ B.leaves) :
    (node (leaf c) B).Qt a b d c ↔ B.trip a b d := by
  have hcl : c ∈ (leaf c).leaves := mem_singleton_self c
  have hd' := hW.2.2
  unfold Qt
  rw [trip_RRR ha hb hd hd']
  have t1 : (node (leaf c) B).trip a b c := trip_RRL ha hb hcl
  have t2 : ¬ (node (leaf c) B).trip d c a := not_trip_RL hd hcl hd'
  tauto

lemma card_ge_three {S : Finset ℕ} {a b c : ℕ} (ha : a ∈ S) (hb : b ∈ S) (hc : c ∈ S)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) : 3 ≤ S.card := by
  have h : ({a, b, c} : Finset ℕ) ⊆ S := by
    intro x hx
    simp only [mem_insert, mem_singleton] at hx
    rcases hx with rfl | rfl | rfl <;> assumption
  have := card_le_card h
  rwa [card_insert_of_notMem (by simp [hab, hac]), card_insert_of_notMem (by simp [hbc]),
    card_singleton] at this

/-- **Unrooted binary trees are determined by their quartets.** -/
theorem qt_determ (X : BT) (hX : X.WF) (Y : BT) (hY : Y.WF) (hlv : X.leaves = Y.leaves)
    (hq : ∀ a ∈ X.leaves, ∀ b ∈ X.leaves, ∀ c ∈ X.leaves, ∀ d ∈ X.leaves,
      a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d → (X.Qt a b c d ↔ Y.Qt a b c d)) :
    UEq X Y := by
  by_cases h2 : X.leaves.card ≤ 2
  · refine UEq.iso (determ X hX Y hY hlv fun a ha b hb c hc h1 h2' h3 => ?_)
    have := card_ge_three ha hb hc h1 h2' h3
    omega
  have notleaf : ∀ T : BT, T.leaves.card > 2 → ∀ a, T ≠ leaf a := by
    intro T hT a e
    subst e
    simp at hT
  obtain ⟨c, hc⟩ := leaves_nonempty X
  obtain ⟨B, hB⟩ := reroot_top X c hc (notleaf X (by omega))
  obtain ⟨B', hB'⟩ := reroot_top Y c (hlv ▸ hc) (notleaf Y (by rw [← hlv]; omega))
  have hW := (ueq_wf hB).mp hX
  have hW' := (ueq_wf hB').mp hY
  have lW := ueq_leaves hB
  have lW' := ueq_leaves hB'
  have cB : c ∉ B.leaves := disjoint_left.mp hW.2.2 (mem_singleton_self c)
  have cB' : c ∉ B'.leaves := disjoint_left.mp hW'.2.2 (mem_singleton_self c)
  have eB : B.leaves = X.leaves.erase c := by
    rw [lW, leaves_node, leaves_leaf, ← insert_eq, erase_insert cB]
  have eB' : B'.leaves = X.leaves.erase c := by
    rw [hlv, lW', leaves_node, leaves_leaf, ← insert_eq, erase_insert cB']
  have inX : ∀ x ∈ B.leaves, x ∈ X.leaves := fun x hx => by
    rw [eB] at hx; exact mem_of_mem_erase hx
  have neC : ∀ x ∈ B.leaves, x ≠ c := fun x hx e => cB (e ▸ hx)
  have inW : ∀ x ∈ X.leaves, x ∈ (node (leaf c) B).leaves := fun x hx => lW ▸ hx
  have inW' : ∀ x ∈ X.leaves, x ∈ (node (leaf c) B').leaves := fun x hx => by
    rw [← lW', ← hlv]; exact hx
  have hiso : Iso B B' := by
    refine determ B hW.2.1 B' hW'.2.1 (eB.trans eB'.symm) fun a ha b hb d hd h1 h2 h3 => ?_
    have ha' := inX a ha
    have hb' := inX b hb
    have hd' := inX d hd
    have hcX := hc
    rw [← qt_at_leaf hW ha hb hd, ← qt_at_leaf hW' (eB' ▸ eB ▸ ha) (eB' ▸ eB ▸ hb)
      (eB' ▸ eB ▸ hd), ← ueq_qt hB hX ha' hb' hd' hcX,
      ← ueq_qt hB' hY (hlv ▸ ha') (hlv ▸ hb') (hlv ▸ hd') (hlv ▸ hcX)]
    exact hq a ha' b hb' d hd' c hcX h1 h2 (neC a ha) h3 (neC b hb) (neC d hd)
  exact UEq.trans hB (UEq.trans (UEq.iso (Iso.node (Iso.leaf c) hiso)) (UEq.symm hB'))

/-- The quartets determine the unrooted tree, and conversely. -/
theorem ueq_iff_qt {X Y : BT} (hX : X.WF) (hY : Y.WF) (hlv : X.leaves = Y.leaves) :
    UEq X Y ↔ ∀ a ∈ X.leaves, ∀ b ∈ X.leaves, ∀ c ∈ X.leaves, ∀ d ∈ X.leaves,
      a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d → (X.Qt a b c d ↔ Y.Qt a b c d) :=
  ⟨fun h _ ha _ hb _ hc _ hd _ _ _ _ _ _ => ueq_qt h hX ha hb hc hd, qt_determ X hX Y hY hlv⟩

/-! ### The caterpillar on a set of leaves -/

/-- The rooted caterpillar `(…((s₁, s₂), s₃)…, s_k)` on the elements `s₁ < ⋯ < s_k` of `S`,
built by splitting off the largest element; `n` bounds the recursion. -/
def catF : ℕ → Finset ℕ → BT
  | 0, S => leaf (S.sup id)
  | n + 1, S => if S.card ≤ 1 then leaf (S.sup id) else
      node (catF n (S.erase (S.sup id))) (leaf (S.sup id))

/-- The caterpillar on `S` whose leaves come in the order of `ℕ` (read as an unrooted tree, it
has the quartets `ab|ce` for all `a < b < c < e`, see `catS_qt`). -/
def catS (S : Finset ℕ) : BT := catF S.card S

lemma sup_spec {S : Finset ℕ} (hne : S.Nonempty) : S.sup id ∈ S ∧ ∀ x ∈ S, x ≤ S.sup id := by
  obtain ⟨x, hx, hmax⟩ := S.exists_max_image id hne
  have e : S.sup id = x := le_antisymm (Finset.sup_le fun y hy => hmax y hy) (le_sup (f := id) hx)
  rw [e]
  exact ⟨hx, hmax⟩

lemma catF_props : ∀ n (S : Finset ℕ), S.Nonempty → S.card ≤ n + 1 →
    (catF n S).WF ∧ (catF n S).leaves = S ∧
      ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, a ≠ b → ((catF n S).trip a b c ↔ a < c ∧ b < c) := by
  intro n
  induction n with
  | zero =>
    intro S hne hc
    obtain ⟨hm, -⟩ := sup_spec hne
    have h1 : ∀ a ∈ S, ∀ b ∈ S, a = b := fun a ha b hb => card_le_one.mp (by omega) a ha b hb
    refine ⟨trivial, ?_, fun a ha b hb _ _ hab => absurd (h1 a ha b hb) hab⟩
    ext x
    simp only [catF, leaves_leaf, mem_singleton]
    exact ⟨fun e => e ▸ hm, fun hx => h1 x hx _ hm⟩
  | succ n ih =>
    intro S hne hc
    obtain ⟨hm, hle⟩ := sup_spec hne
    set m := S.sup id with hmdef
    by_cases h1 : S.card ≤ 1
    · have h1' : ∀ a ∈ S, ∀ b ∈ S, a = b := fun a ha b hb => card_le_one.mp h1 a ha b hb
      have e : catF (n + 1) S = leaf m := by simp only [catF, if_pos h1, hmdef]
      rw [e]
      refine ⟨trivial, ?_, fun a ha b hb _ _ hab => absurd (h1' a ha b hb) hab⟩
      ext x
      simp only [leaves_leaf, mem_singleton]
      exact ⟨fun e => e ▸ hm, fun hx => h1' x hx _ hm⟩
    · have e : catF (n + 1) S = node (catF n (S.erase m)) (leaf m) := by
        simp only [catF, if_neg h1, hmdef]
      rw [e]
      have hc' : (S.erase m).card = S.card - 1 := card_erase_of_mem hm
      have hne' : (S.erase m).Nonempty := by
        rw [← card_pos]; omega
      obtain ⟨w, lv, tr⟩ := ih (S.erase m) hne' (by omega)
      have mS : m ∉ (catF n (S.erase m)).leaves := by rw [lv]; simp
      refine ⟨⟨w, trivial, disjoint_singleton_right.mpr mS⟩, ?_, ?_⟩
      · rw [leaves_node, lv, leaves_leaf]
        ext x
        simp only [mem_union, mem_erase, mem_singleton]
        constructor
        · rintro (⟨-, hx⟩ | rfl)
          · exact hx
          · exact hm
        · intro hx
          by_cases hxm : x = m
          · exact Or.inr hxm
          · exact Or.inl ⟨hxm, hx⟩
      · intro a ha b hb c hc hab
        have mem' : ∀ x, x ∈ (catF n (S.erase m)).leaves ↔ x ≠ m ∧ x ∈ S := fun x => by
          rw [lv, mem_erase]
        rw [trip_node, mem' a, mem' b, mem' c]
        simp only [trip_leaf, leaves_leaf, mem_singleton, false_or]
        have la := hle a ha
        have lb := hle b hb
        have lc := hle c hc
        by_cases ham : a = m
        · subst ham
          have nt : ¬ (catF n (S.erase (S.sup id))).trip (S.sup id) b c := fun t =>
            ((mem' _).mp (trip_mem t).1).1 rfl
          constructor
          · rintro (t | ⟨h, -⟩ | ⟨-, h, -⟩)
            · exact absurd t nt
            · exact absurd rfl h.1
            · exact absurd h.symm hab
          · rintro ⟨h, -⟩; omega
        by_cases hbm : b = m
        · subst hbm
          have nt : ¬ (catF n (S.erase (S.sup id))).trip a (S.sup id) c := fun t =>
            ((mem' _).mp (trip_mem t).2.1).1 rfl
          constructor
          · rintro (t | ⟨-, h, -⟩ | ⟨h, -, -⟩)
            · exact absurd t nt
            · exact absurd rfl h.1
            · exact absurd h ham
          · rintro ⟨-, h⟩; omega
        by_cases hcm : c = m
        · subst hcm
          have nt : ¬ (catF n (S.erase (S.sup id))).trip a b (S.sup id) := fun t =>
            ((mem' _).mp (trip_mem t).2.2).1 rfl
          constructor
          · intro _; omega
          · intro _; exact Or.inr (Or.inl ⟨⟨ham, ha⟩, ⟨hbm, hb⟩, rfl⟩)
        · rw [tr a (mem_erase.mpr ⟨ham, ha⟩) b (mem_erase.mpr ⟨hbm, hb⟩) c
            (mem_erase.mpr ⟨hcm, hc⟩) hab]
          constructor
          · rintro (t | ⟨-, -, h⟩ | ⟨h, -⟩)
            · exact t
            · exact absurd h hcm
            · exact absurd h ham
          · exact Or.inl

lemma catS_props {S : Finset ℕ} (hne : S.Nonempty) :
    (catS S).WF ∧ (catS S).leaves = S ∧
      ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, a ≠ b → ((catS S).trip a b c ↔ a < c ∧ b < c) :=
  catF_props S.card S hne (by omega)

/-- The quartets of the caterpillar. -/
lemma catS_qt {S : Finset ℕ} (hne : S.Nonempty) {a b c d : ℕ} (ha : a ∈ S) (hb : b ∈ S)
    (hc : c ∈ S) (hd : d ∈ S) (hab : a ≠ b) (hcd : c ≠ d) :
    (catS S).Qt a b c d ↔ Qc a b c d := by
  obtain ⟨-, -, tr⟩ := catS_props hne
  unfold Qt Qc
  rw [tr a ha b hb c hc hab, tr a ha b hb d hd hab, tr c hc d hd a ha hcd, tr c hc d hd b hb hcd]
  tauto

/-! ### Agreement sets -/

/-- The tree induced on a nonempty set of leaves, with its defining equation. -/
lemma prune_spec {X : BT} (hX : X.WF) {S : Finset ℕ} (hS : S ⊆ X.leaves) (hne : S.Nonempty) :
    ∃ P : BT, X.prune S = some P ∧ P.WF ∧ P.leaves = S ∧
      ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, ∀ d ∈ S, (P.Qt a b c d ↔ X.Qt a b c d) := by
  cases hP : X.prune S with
  | none =>
    obtain ⟨x, hx⟩ := hne
    exact absurd hx (prune_none S X hP x (hS hx))
  | some P =>
    obtain ⟨w, lv, tr⟩ := prune_some S X P hX hP
    have lv' : P.leaves = S := by
      rw [lv]; ext x; simp only [mem_filter]
      exact ⟨fun h => h.2, fun h => ⟨hS h, h⟩⟩
    refine ⟨P, rfl, w, lv', fun a ha b hb c hc d hd => ?_⟩
    rw [← lv'] at ha hb hc hd
    unfold Qt
    rw [tr _ ha _ hb _ hc, tr _ ha _ hb _ hd, tr _ hc _ hd _ ha, tr _ hc _ hd _ hb]

/-- **Agreement sets as in Section 1 of the note.** `S` is an agreement set of `T` and the
caterpillar (on the leaves of `T`, in the order of `ℕ`) if and only if the two trees induce the
same unrooted tree on `S`. The quartet form `AgreeCT T S` used in the proofs is equivalent. -/
theorem agree_iff_induced {T : BT} (hT : T.WF) {S : Finset ℕ} (hS : S ⊆ T.leaves)
    (hne : S.Nonempty) :
    AgreeCT T S ↔ ∃ P Q : BT, T.prune S = some P ∧ (catS T.leaves).prune S = some Q ∧
      UEq P Q := by
  obtain ⟨cw, cl, -⟩ := catS_props (leaves_nonempty T)
  obtain ⟨P, hP, Pw, Pl, Pq⟩ := prune_spec hT hS hne
  obtain ⟨Q, hQ, Qw, Ql, Qq⟩ := prune_spec cw (by rw [cl]; exact hS) hne
  have cq : ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, ∀ d ∈ S, a ≠ b → c ≠ d →
      (Q.Qt a b c d ↔ Qc a b c d) := fun a ha b hb c hc d hd hab hcd => by
    rw [Qq a ha b hb c hc d hd]
    exact catS_qt (leaves_nonempty T) (hS ha) (hS hb) (hS hc) (hS hd) hab hcd
  constructor
  · intro h
    refine ⟨P, Q, hP, hQ, qt_determ P Pw Q Qw (Pl.trans Ql.symm) ?_⟩
    intro a ha b hb c hc d hd h1 h2 h3 h4 h5 h6
    rw [Pl] at ha hb hc hd
    rw [Pq a ha b hb c hc d hd, cq a ha b hb c hc d hd h1 h6]
    exact (h a ha b hb c hc d hd h1 h2 h3 h4 h5 h6).symm
  · rintro ⟨P', Q', hP', hQ', hu⟩
    rw [hP] at hP'
    rw [hQ] at hQ'
    obtain rfl := Option.some.inj hP'
    obtain rfl := Option.some.inj hQ'
    intro a ha b hb c hc d hd h1 h2 h3 h4 h5 h6
    rw [← cq a ha b hb c hc d hd h1 h6, ← Pq a ha b hb c hc d hd]
    rw [← Pl] at ha hb hc hd
    exact (ueq_qt hu Pw ha hb hc hd).symm

/-! ### Several caterpillars -/

/-- The caterpillar of the order `f` agrees with the caterpillar of the order of `ℕ` on `S`
(the condition in `AgreeAll`) if and only if they are the same unrooted tree on `S`: renaming
the leaves of the caterpillar on `S` by `f` gives the caterpillar on `f(S)`. -/
lemma cat_agree_iff {S : Finset ℕ} (hne : S.Nonempty) {f : ℕ → ℕ} (hf : Set.InjOn f S) :
    (∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, ∀ d ∈ S, a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d →
      (Qc a b c d ↔ QcF f a b c d)) ↔ UEq ((catS S).map f) (catS (S.image f)) := by
  obtain ⟨cw, cl, -⟩ := catS_props hne
  have hne' : (S.image f).Nonempty := hne.image f
  obtain ⟨cw', cl', -⟩ := catS_props hne'
  have hf' : Set.InjOn f (catS S).leaves := by rw [cl]; exact hf
  have lv : ((catS S).map f).leaves = (catS (S.image f)).leaves := by rw [leaves_map, cl, cl']
  have ne : ∀ {x y}, x ∈ S → y ∈ S → x ≠ y → f x ≠ f y := fun hx hy hxy e => hxy (hf hx hy e)
  have key : ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, ∀ d ∈ S, a ≠ b → c ≠ d →
      (((catS S).map f).Qt (f a) (f b) (f c) (f d) ↔ Qc a b c d) ∧
      ((catS (S.image f)).Qt (f a) (f b) (f c) (f d) ↔ QcF f a b c d) := by
    intro a ha b hb c hc d hd hab hcd
    refine ⟨?_, ?_⟩
    · have m : ∀ x ∈ S, x ∈ (catS S).leaves := fun x hx => by rw [cl]; exact hx
      rw [Qt_map hf' (m a ha) (m b hb) (m c hc) (m d hd)]
      exact catS_qt hne ha hb hc hd hab hcd
    · exact catS_qt hne' (mem_image_of_mem f ha) (mem_image_of_mem f hb) (mem_image_of_mem f hc)
        (mem_image_of_mem f hd) (ne ha hb hab) (ne hc hd hcd)
  rw [ueq_iff_qt (WF_map cw hf') cw' lv]
  constructor
  · intro h x hx y hy z hz w hw h1 h2 h3 h4 h5 h6
    rw [leaves_map, cl] at hx hy hz hw
    obtain ⟨a, ha, rfl⟩ := mem_image.mp hx
    obtain ⟨b, hb, rfl⟩ := mem_image.mp hy
    obtain ⟨c, hc, rfl⟩ := mem_image.mp hz
    obtain ⟨d, hd, rfl⟩ := mem_image.mp hw
    have k := key a ha b hb c hc d hd (fun e => h1 (e ▸ rfl)) (fun e => h6 (e ▸ rfl))
    rw [k.1, k.2]
    exact h a ha b hb c hc d hd (fun e => h1 (e ▸ rfl)) (fun e => h2 (e ▸ rfl))
      (fun e => h3 (e ▸ rfl)) (fun e => h4 (e ▸ rfl)) (fun e => h5 (e ▸ rfl))
      (fun e => h6 (e ▸ rfl))
  · intro h a ha b hb c hc d hd h1 h2 h3 h4 h5 h6
    have k := key a ha b hb c hc d hd h1 h6
    have m : ∀ x ∈ S, f x ∈ ((catS S).map f).leaves := fun x hx => by
      rw [leaves_map, cl]; exact mem_image_of_mem f hx
    rw [← k.1, ← k.2]
    exact h _ (m a ha) _ (m b hb) _ (m c hc) _ (m d hd) (ne ha hb h1) (ne ha hc h2)
      (ne ha hd h3) (ne hb hc h4) (ne hb hd h5) (ne hc hd h6)

/-- **Common agreement sets of a tree and several caterpillars, as in Section 5 of the note.**
`AgreeAll T σ S` holds if and only if `T` and the caterpillar of the order of `ℕ` induce the
same unrooted tree on `S`, and for each `i` the caterpillar of the order `σ i` on `S` is the
same unrooted tree as the caterpillar of the order of `ℕ` on `S` (compared after renaming the
leaves by `σ i`). -/
theorem agreeAll_iff_induced {K : ℕ} {T : BT} (hT : T.WF) {σ : Fin K → ℕ → ℕ}
    (hσ : ∀ i, Set.InjOn (σ i) T.leaves) {S : Finset ℕ} (hS : S ⊆ T.leaves)
    (hne : S.Nonempty) :
    AgreeAll T σ S ↔ (∃ P Q : BT, T.prune S = some P ∧ (catS T.leaves).prune S = some Q ∧
      UEq P Q) ∧ ∀ i, UEq ((catS S).map (σ i)) (catS (S.image (σ i))) := by
  unfold AgreeAll
  rw [agree_iff_induced hT hS hne]
  refine and_congr Iff.rfl (forall_congr' fun i => ?_)
  exact cat_agree_iff hne ((hσ i).mono (coe_subset.mpr hS))

end OneCat


/-!
# The statements with the definitions of the note (version 7)

`AgreeT T S` is the definition of an agreement set in Section 1 of the note: `T` and the
caterpillar on the leaves of `T` induce the same unrooted tree on `S`. `AgreeAllT T σ S` is the
definition of a common agreement set in Section 5. The numbers `P(m)`, `g(n)`, `F(r; a, d)`,
`P_k(m)` and `g_k(n)` are defined again with them (`PnumT`, `gnumT`, `FnumT`, `PKnumT`, `gkT`),
shown equal to the numbers defined with the quartet form, and Theorem 1, Corollary 2,
Theorem 10, Theorem 7 and Corollary 8 are stated for them. Theorem 3 and Theorem 9 are about
chains and do not involve agreement.
-/

open Finset

namespace OneCat

open BT

lemma prune_emptyset : ∀ X : BT, X.prune ∅ = none
  | leaf a => by simp [BT.prune]
  | node l r => by simp [BT.prune, prune_emptyset l, prune_emptyset r]

/-- **Agreement sets as defined in the note.** The trees that `T` and the caterpillar on the
leaves of `T` (in the order of `ℕ`) induce on `S` are the same unrooted tree. (For empty `S`
there are no induced trees and nothing to compare.) -/
def AgreeT (T : BT) (S : Finset ℕ) : Prop :=
  ∀ P Q : BT, T.prune S = some P → (catS T.leaves).prune S = some Q → UEq P Q

/-- **Common agreement sets as defined in the note.** `S` is an agreement set of `T` and the
caterpillar of the order of `ℕ`, and for each `i` the caterpillar of the order `σ i` on `S` is
the same unrooted tree as the caterpillar of the order of `ℕ` on `S` (compared after renaming
the leaves by `σ i`). For empty `S` there is nothing to compare. -/
def AgreeAllT {K : ℕ} (T : BT) (σ : Fin K → ℕ → ℕ) (S : Finset ℕ) : Prop :=
  AgreeT T S ∧ (S.Nonempty → ∀ i, UEq ((catS S).map (σ i)) (catS (S.image (σ i))))

theorem agreeT_iff {T : BT} (hT : T.WF) {S : Finset ℕ} (hS : S ⊆ T.leaves) :
    AgreeT T S ↔ AgreeCT T S := by
  rcases S.eq_empty_or_nonempty with rfl | hne
  · constructor
    · intro _ a ha
      simp at ha
    · intro _ P Q hP
      rw [prune_emptyset] at hP
      cases hP
  · rw [agree_iff_induced hT hS hne]
    obtain ⟨cw, cl, -⟩ := catS_props (leaves_nonempty T)
    obtain ⟨P, hP, -⟩ := prune_spec hT hS hne
    obtain ⟨Q, hQ, -⟩ := prune_spec cw (by rw [cl]; exact hS) hne
    constructor
    · intro h
      exact ⟨P, Q, hP, hQ, h P Q hP hQ⟩
    · rintro ⟨P', Q', hP', hQ', hu⟩ P'' Q'' hP'' hQ''
      rw [hP'] at hP''
      rw [hQ'] at hQ''
      obtain rfl := Option.some.inj hP''
      obtain rfl := Option.some.inj hQ''
      exact hu

theorem agreeAllT_iff {K : ℕ} {T : BT} (hT : T.WF) {σ : Fin K → ℕ → ℕ}
    (hσ : ∀ i, Set.InjOn (σ i) T.leaves) {S : Finset ℕ} (hS : S ⊆ T.leaves) :
    AgreeAllT T σ S ↔ AgreeAll T σ S := by
  unfold AgreeAllT AgreeAll
  rw [agreeT_iff hT hS]
  refine and_congr Iff.rfl ?_
  rcases S.eq_empty_or_nonempty with rfl | hne
  · constructor
    · intro _ i a ha
      simp at ha
    · intro _ h
      exact absurd h Finset.not_nonempty_empty
  · have c := fun i => cat_agree_iff hne ((hσ i).mono (coe_subset.mpr hS))
    exact ⟨fun h i => (c i).2 (h hne i), fun h _ i => (c i).1 (h i)⟩

/-! ### Theorem 1 -/

/-- The set of `n` such that every tree with at least `n` leaves has an agreement set of `m`
leaves with the caterpillar (agreement as in the note). -/
def PsetT (m : ℕ) : Set ℕ :=
  {n | ∀ T : BT, T.WF → n ≤ T.leaves.card → ∃ S ⊆ T.leaves, S.card = m ∧ AgreeT T S}

/-- `P(m)` with agreement as in the note. -/
noncomputable def PnumT (m : ℕ) : ℕ := sInf (PsetT m)

theorem PsetT_eq (m : ℕ) : PsetT m = Pset m := by
  ext n
  constructor
  · intro h T hT hn
    obtain ⟨S, hS, hc, hA⟩ := h T hT hn
    exact ⟨S, hS, hc, (agreeT_iff hT hS).1 hA⟩
  · intro h T hT hn
    obtain ⟨S, hS, hc, hA⟩ := h T hT hn
    exact ⟨S, hS, hc, (agreeT_iff hT hS).2 hA⟩

theorem PnumT_eq_Pnum (m : ℕ) : PnumT m = Pnum m := by
  unfold PnumT Pnum
  rw [PsetT_eq]

/-- **Theorem 1, with the definitions of the note.** `P(m) = p_{m-1} + 1` for `m ≥ 3`. -/
theorem PnumT_eq (m : ℕ) (hm : 3 ≤ m) : PnumT m = pell (m - 1) + 1 := by
  rw [PnumT_eq_Pnum]
  exact Pnum_eq m hm

/-! ### Corollary 2 -/

/-- The set of `m` such that every tree with exactly `n` leaves has an agreement set of `m`
leaves with the caterpillar (agreement as in the note). -/
def GsetT (n : ℕ) : Set ℕ :=
  {m | ∀ T : BT, T.WF → T.leaves.card = n → ∃ S ⊆ T.leaves, S.card = m ∧ AgreeT T S}

/-- `g(n)` with agreement as in the note. -/
noncomputable def gnumT (n : ℕ) : ℕ := sSup (GsetT n)

theorem GsetT_eq (n : ℕ) : GsetT n = Gset n := by
  ext m
  constructor
  · intro h T hT hn
    obtain ⟨S, hS, hc, hA⟩ := h T hT hn
    exact ⟨S, hS, hc, (agreeT_iff hT hS).1 hA⟩
  · intro h T hT hn
    obtain ⟨S, hS, hc, hA⟩ := h T hT hn
    exact ⟨S, hS, hc, (agreeT_iff hT hS).2 hA⟩

theorem gnumT_eq_gnum (n : ℕ) : gnumT n = gnum n := by
  unfold gnumT gnum
  rw [GsetT_eq]

/-- **Corollary 2, first part, with the definitions of the note.** For `m ≥ 3`: `g(n) = m` if
`p_{m-1} < n ≤ p_m`. -/
theorem gnumT_eq {m n : ℕ} (hm : 3 ≤ m) (h1 : pell (m - 1) < n) (h2 : n ≤ pell m) :
    gnumT n = m := by
  rw [gnumT_eq_gnum]
  exact gnum_eq hm h1 h2

/-- **Corollary 2, second part, with the definitions of the note.** -/
theorem gnumT_log {n : ℕ} (hn : 3 ≤ n) :
    Real.log n / Real.log phi + 1 ≤ gnumT n ∧ (gnumT n : ℝ) < Real.log n / Real.log phi + 3 := by
  rw [gnumT_eq_gnum]
  exact gnum_log hn

/-! ### Theorem 10 -/

/-- `F(r; a, d)` with agreement as in the note. -/
noncomputable def FnumT (r a d : ℕ) : ℕ :=
  sSup {n | ∃ R : BT, R.WF ∧ IncB R a ∧ DecB R d ∧
    (∀ S ⊆ R.leaves, AgreeT R S → S.card ≤ r + 1) ∧ R.leaves.card = n}

theorem FnumT_eq_Fnum (r a d : ℕ) : FnumT r a d = Fnum r a d := by
  unfold FnumT Fnum
  congr 1
  ext n
  simp only [Set.mem_setOf_eq]
  constructor
  · rintro ⟨R, hR, h1, h2, h3, h4⟩
    exact ⟨R, hR, h1, h2, fun S hS hA => h3 S hS ((agreeT_iff hR hS).2 hA), h4⟩
  · rintro ⟨R, hR, h1, h2, h3, h4⟩
    exact ⟨R, hR, h1, h2, fun S hS hA => h3 S hS ((agreeT_iff hR hS).1 hA), h4⟩

/-- **Theorem 10, with the definitions of the note.** -/
theorem FnumT_eq (r a d : ℕ) (hal : a ≤ r) (hdl : d ≤ r) (hrad : r ≤ a + d) :
    FnumT r a d = ∑ j ∈ Icc (r - a) d, D (r - j) j := by
  rw [FnumT_eq_Fnum]
  exact Fnum_eq r a d hal hdl hrad

/-- **Theorem 10 for all `r, a, d`, with the definitions of the note.** -/
theorem FnumT_all (r a d : ℕ) :
    FnumT r a d = ∑ j ∈ Icc (min r (min a r + min d r) - min a r) (min d r),
      D (min r (min a r + min d r) - j) j := by
  rw [FnumT_eq_Fnum]
  exact Fnum_all r a d

/-! ### Theorem 7 and Corollary 8 -/

/-- The numbers `n` such that any tree and `K + 1` caterpillars on at least `n` leaves have a
common agreement set of `m` leaves (as in the note). -/
def PKsetT (K m : ℕ) : Set ℕ :=
  {n | ∀ T : BT, T.WF → n ≤ T.leaves.card → ∀ σ : Fin K → ℕ → ℕ,
    (∀ i, Set.InjOn (σ i) T.leaves) → ∃ S ⊆ T.leaves, S.card = m ∧ AgreeAllT T σ S}

/-- `P_k(m)` for `k = K + 2`, with common agreement sets as in the note. -/
noncomputable def PKnumT (K m : ℕ) : ℕ := sInf (PKsetT K m)

/-- The sizes `m` of common agreement sets (as in the note) that exist for all trees and
`K + 1` caterpillars on `n` leaves. -/
def GKsetT (K n : ℕ) : Set ℕ :=
  {m | ∀ T : BT, T.WF → T.leaves.card = n → ∀ σ : Fin K → ℕ → ℕ,
    (∀ i, Set.InjOn (σ i) T.leaves) → ∃ S ⊆ T.leaves, S.card = m ∧ AgreeAllT T σ S}

/-- `g_k(n)` for `k = K + 2`, with common agreement sets as in the note. -/
noncomputable def gkT (K n : ℕ) : ℕ := sSup (GKsetT K n)

theorem PKsetT_eq (K m : ℕ) : PKsetT K m = PKset K m := by
  ext n
  constructor
  · intro h T hT hn σ hσ
    obtain ⟨S, hS, hc, hA⟩ := h T hT hn σ hσ
    exact ⟨S, hS, hc, (agreeAllT_iff hT hσ hS).1 hA⟩
  · intro h T hT hn σ hσ
    obtain ⟨S, hS, hc, hA⟩ := h T hT hn σ hσ
    exact ⟨S, hS, hc, (agreeAllT_iff hT hσ hS).2 hA⟩

theorem GKsetT_eq (K n : ℕ) : GKsetT K n = GKset K n := by
  ext m
  constructor
  · intro h T hT hn σ hσ
    obtain ⟨S, hS, hc, hA⟩ := h T hT hn σ hσ
    exact ⟨S, hS, hc, (agreeAllT_iff hT hσ hS).1 hA⟩
  · intro h T hT hn σ hσ
    obtain ⟨S, hS, hc, hA⟩ := h T hT hn σ hσ
    exact ⟨S, hS, hc, (agreeAllT_iff hT hσ hS).2 hA⟩

theorem PKnumT_eq_PKnum (K m : ℕ) : PKnumT K m = PKnum K m := by
  unfold PKnumT PKnum
  rw [PKsetT_eq]

theorem gkT_eq_gk (K n : ℕ) : gkT K n = gk K n := by
  unfold gkT gk
  rw [GKsetT_eq]

/-- **Theorem 7, with the definitions of the note.** For `m ≥ 4`:
`p_{m-3}^q + 1 ≤ P_k(m) ≤ p_{m-1}^q + 1`, `q = 2^(k-2)`. -/
theorem T7T (K m : ℕ) (hm : 4 ≤ m) :
    pell (m - 3) ^ (2 ^ K) + 1 ≤ PKnumT K m ∧ PKnumT K m ≤ pell (m - 1) ^ (2 ^ K) + 1 := by
  rw [PKnumT_eq_PKnum]
  exact T7 K m hm

/-- **Corollary 8, first part, with the definitions of the note.** -/
theorem gkT_range {K m n : ℕ} (hm : 4 ≤ m) (h1 : pell (m - 1) ^ (2 ^ K) < n)
    (h2 : n ≤ pell m ^ (2 ^ K)) : m ≤ gkT K n ∧ gkT K n ≤ m + 2 := by
  rw [gkT_eq_gk]
  exact gk_range hm h1 h2

/-- **Corollary 8, second part, with the definitions of the note.** -/
theorem gkT_log {K n : ℕ} (hn : pell 3 ^ (2 ^ K) < n) :
    Real.log n / ((2 : ℝ) ^ K * Real.log phi) + 1 ≤ gkT K n ∧
      (gkT K n : ℝ) < Real.log n / ((2 : ℝ) ^ K * Real.log phi) + 5 := by
  rw [gkT_eq_gk]
  exact gk_log hn

end OneCat

/-! ### Checks -/

example : OneCat.pell 1 = 1 ∧ OneCat.pell 2 = 2 ∧ OneCat.pell 3 = 5 ∧ OneCat.pell 4 = 12 ∧
    OneCat.pell 5 = 29 ∧ OneCat.pell 6 = 70 := ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

#print axioms OneCat.Pnum_eq
#print axioms OneCat.exact_iff
#print axioms OneCat.U_le
#print axioms OneCat.U_ge
#print axioms OneCat.lower_bound
#print axioms OneCat.upper_bound
#print axioms OneCat.lemma4
#print axioms OneCat.agree_iff
#print axioms OneCat.Fnum_eq
#print axioms OneCat.Fnum_all
#print axioms OneCat.T10_upper
#print axioms OneCat.T10_lower
#print axioms OneCat.gcomb_bound
#print axioms OneCat.gnum_eq
#print axioms OneCat.gnum_log
#print axioms OneCat.thm3
#print axioms OneCat.T7
#print axioms OneCat.T7_upper
#print axioms OneCat.T7_lower
#print axioms OneCat.gk_range
#print axioms OneCat.gk_log
#print axioms OneCat.T9
#print axioms OneCat.T9_upper
#print axioms OneCat.T9_lower
#print axioms OneCat.mirsky
#print axioms OneCat.rigid
#print axioms OneCat.determ
#print axioms OneCat.qt_determ
#print axioms OneCat.ueq_iff_qt
#print axioms OneCat.agree_iff_induced
#print axioms OneCat.agreeAll_iff_induced
#print axioms OneCat.agreeT_iff
#print axioms OneCat.agreeAllT_iff
#print axioms OneCat.PnumT_eq
#print axioms OneCat.gnumT_eq
#print axioms OneCat.gnumT_log
#print axioms OneCat.FnumT_eq
#print axioms OneCat.FnumT_all
#print axioms OneCat.T7T
#print axioms OneCat.gkT_range
#print axioms OneCat.gkT_log


/-!
# Lemma 1, Lemma 2 and Proposition 3 of the note on common subtrees of several trees

A plane tree is a rooted binary tree `BT` in which, at every node, the leaves on the left are
smaller than those on the right (`Plane`). For leaves `i < j < l` the rooted triple is `i|jl`
(type L) or `ij|l` (type R). A set of leaves all of whose triples have type L is an
`IncCh`, and one all of whose triples have type R is a `DecCh` (both from the library of the
note on a caterpillar and a tree). For a tuple of trees `t 0, …, t (r-1)` and `σ : ℕ → Bool`,
a `σ`-chain (`SigCh`) is a set that is an `IncCh` of `t i` when `σ i = true` and a `DecCh` of
`t i` when `σ i = false`, for every `i < r`.
-/

open Finset

namespace OneCat

namespace S052

open BT

/-! ### Plane trees and chains -/

/-- A plane tree: at every node the leaves on the left are smaller than those on the right. -/
def Plane : BT → Prop
  | leaf _ => True
  | node l r => Plane l ∧ Plane r ∧ ∀ x ∈ l.leaves, ∀ y ∈ r.leaves, x < y

/-- A `σ`-chain of the tuple `t 0, …, t (r - 1)`: type L (`true`) or type R (`false`) in
each tree. -/
def SigCh (t : ℕ → BT) (r : ℕ) (σ : ℕ → Bool) (C : Finset ℕ) : Prop :=
  ∀ i < r, if σ i then IncCh (t i) C else DecCh (t i) C

lemma sigCh_iff {t : ℕ → BT} {r : ℕ} {σ : ℕ → Bool} {C : Finset ℕ} :
    SigCh t r σ C ↔ ∀ i < r, (σ i = true → IncCh (t i) C) ∧ (σ i = false → DecCh (t i) C) := by
  unfold SigCh
  refine forall₂_congr fun i _ => ?_
  cases σ i <;> simp

lemma SigCh.mono {t : ℕ → BT} {r : ℕ} {σ : ℕ → Bool} {C C' : Finset ℕ} (h : SigCh t r σ C)
    (hs : C' ⊆ C) : SigCh t r σ C' := by
  rw [sigCh_iff] at h ⊢
  exact fun i hi => ⟨fun hσ => ((h i hi).1 hσ).mono hs, fun hσ => ((h i hi).2 hσ).mono hs⟩

lemma SigCh.sub {t : ℕ → BT} {r : ℕ} {σ : ℕ → Bool} {C : Finset ℕ} (h : SigCh t r σ C)
    {i : ℕ} (hi : i < r) : C ⊆ (t i).leaves := by
  rw [sigCh_iff] at h
  cases hσ : σ i
  · exact ((h i hi).2 hσ).1
  · exact ((h i hi).1 hσ).1

section Up

variable {l r : BT} {C : Finset ℕ}

lemma inc_upL (hd : Disjoint l.leaves r.leaves) (h : IncCh l C) : IncCh (node l r) C :=
  ⟨fun _ hx => mem_union_left _ (h.1 hx), fun u hu v hv w hw a b c =>
    (trip_LLL (h.1 hv) (h.1 hw) (h.1 hu) hd).mpr (h.2 u hu v hv w hw a b c)⟩

lemma dec_upL (hd : Disjoint l.leaves r.leaves) (h : DecCh l C) : DecCh (node l r) C :=
  ⟨fun _ hx => mem_union_left _ (h.1 hx), fun u hu v hv w hw a b c =>
    (trip_LLL (h.1 hv) (h.1 hw) (h.1 hu) hd).mpr (h.2 u hu v hv w hw a b c)⟩

lemma inc_upR (hd : Disjoint l.leaves r.leaves) (h : IncCh r C) : IncCh (node l r) C :=
  ⟨fun _ hx => mem_union_right _ (h.1 hx), fun u hu v hv w hw a b c =>
    (trip_RRR (h.1 hv) (h.1 hw) (h.1 hu) hd).mpr (h.2 u hu v hv w hw a b c)⟩

lemma dec_upR (hd : Disjoint l.leaves r.leaves) (h : DecCh r C) : DecCh (node l r) C :=
  ⟨fun _ hx => mem_union_right _ (h.1 hx), fun u hu v hv w hw a b c =>
    (trip_RRR (h.1 hv) (h.1 hw) (h.1 hu) hd).mpr (h.2 u hu v hv w hw a b c)⟩

lemma agS_L (hd : Disjoint l.leaves r.leaves) {Z : Finset ℕ} (hZ : Z ⊆ l.leaves)
    (h : AgS (node l r) Z) : AgS l Z := by
  intro a ha b hb c hc d hd' h1 h2 h3
  have q := h a ha b hb c hc d hd' h1 h2 h3
  unfold Qt at q ⊢
  rwa [trip_LLL (hZ ha) (hZ hb) (hZ hc) hd, trip_LLL (hZ ha) (hZ hb) (hZ hd') hd,
    trip_LLL (hZ hc) (hZ hd') (hZ ha) hd, trip_LLL (hZ hc) (hZ hd') (hZ hb) hd] at q

lemma agS_R (hd : Disjoint l.leaves r.leaves) {Z : Finset ℕ} (hZ : Z ⊆ r.leaves)
    (h : AgS (node l r) Z) : AgS r Z := by
  intro a ha b hb c hc d hd' h1 h2 h3
  have q := h a ha b hb c hc d hd' h1 h2 h3
  unfold Qt at q ⊢
  rwa [trip_RRR (hZ ha) (hZ hb) (hZ hc) hd, trip_RRR (hZ ha) (hZ hb) (hZ hd') hd,
    trip_RRR (hZ hc) (hZ hd') (hZ ha) hd, trip_RRR (hZ hc) (hZ hd') (hZ hb) hd] at q

end Up

/-! ### Lemma 1 -/

/-- One plane tree that agrees with the caterpillar on `Z`: there is a cut `m` such that the
leaves of `Z` up to `m` form a chain of type R and those from `m` on a chain of type L. -/
lemma cut : ∀ {t : BT}, t.WF → Plane t → ∀ {Z : Finset ℕ}, Z ⊆ t.leaves → AgS t Z →
    ∃ m, DecCh t (Z.filter (· ≤ m)) ∧ IncCh t (Z.filter (m ≤ ·))
  | leaf a, _, _, Z, hZ, _ => by
    have one : ∀ x ∈ Z, x = a := fun x hx => by simpa using hZ hx
    refine ⟨a, ⟨fun x hx => hZ (mem_filter.mp hx).1, fun u _ v hv w hw hvw _ _ => ?_⟩,
      ⟨fun x hx => hZ (mem_filter.mp hx).1, fun u _ v hv w hw hvw _ _ => ?_⟩⟩ <;>
    exact absurd ((one v (mem_filter.mp hv).1).trans (one w (mem_filter.mp hw).1).symm) hvw
  | node l r, ⟨wl, wr, hdj⟩, ⟨pl, pr, hlt⟩, Z, hZ, hA => by
    have hcov : ∀ x ∈ Z, x ∈ l.leaves ∨ x ∈ r.leaves := fun x hx => by
      simpa only [leaves_node, mem_union] using hZ hx
    by_cases hR : ∃ y ∈ Z, y ∈ r.leaves
    · by_cases hL : ∃ x ∈ Z, x ∈ l.leaves
      · obtain ⟨d, hdZ, hdr⟩ := hR
        have hne : (Z.filter (· ∈ l.leaves)).Nonempty :=
          let ⟨x, hx, hxl⟩ := hL; ⟨x, mem_filter.mpr ⟨hx, hxl⟩⟩
        obtain ⟨m, hm, hmax⟩ := exists_max_image (Z.filter (· ∈ l.leaves)) id hne
        obtain ⟨hmZ, hml⟩ := mem_filter.mp hm
        have le_m : ∀ x ∈ Z, x ∈ l.leaves → x ≤ m := fun x hx hxl =>
          hmax x (mem_filter.mpr ⟨hx, hxl⟩)
        have inL : ∀ x ∈ Z, x ≤ m → x ∈ l.leaves := fun x hx hxm => by
          rcases hcov x hx with h | h
          · exact h
          · exact absurd (hlt m hml x h) (by omega)
        have inR : ∀ x ∈ Z, m < x → x ∈ r.leaves := fun x hx hxm => by
          rcases hcov x hx with h | h
          · exact absurd (le_m x hx h) (by omega)
          · exact h
        refine ⟨m, ⟨fun x hx => hZ (mem_filter.mp hx).1, ?_⟩,
          ⟨fun x hx => hZ (mem_filter.mp hx).1, ?_⟩⟩
        · intro u hu v hv w hw hvw hvu hwu
          obtain ⟨huZ, hum⟩ := mem_filter.mp hu
          obtain ⟨hvZ, -⟩ := mem_filter.mp hv
          obtain ⟨hwZ, -⟩ := mem_filter.mp hw
          have hu' := inL u huZ hum
          have hud : u < d := hlt u hu' d hdr
          rcases lt_or_gt_of_ne hvw with h | h
          · rcases hA v hvZ w hwZ u huZ d hdZ h hwu hud with ⟨q, -⟩ | ⟨q, -⟩
            · exact q
            · exact absurd q (not_trip_LR hu' hdr hdj)
          · rcases hA w hwZ v hvZ u huZ d hdZ h hvu hud with ⟨q, -⟩ | ⟨q, -⟩
            · exact trip_symm q
            · exact absurd q (not_trip_LR hu' hdr hdj)
        · intro u hu v hv w hw hvw huv huw
          obtain ⟨huZ, hum⟩ := mem_filter.mp hu
          obtain ⟨hvZ, -⟩ := mem_filter.mp hv
          obtain ⟨hwZ, -⟩ := mem_filter.mp hw
          have hv' := inR v hvZ (by omega)
          have hw' := inR w hwZ (by omega)
          rcases eq_or_lt_of_le hum with he | hlt'
          · subst he
            exact trip_RRL hv' hw' hml
          · have hu' := inR u huZ hlt'
            rcases lt_or_gt_of_ne hvw with h | h
            · rcases hA m hmZ u huZ v hvZ w hwZ hlt' huv h with ⟨q, -⟩ | ⟨-, q⟩
              · exact absurd q (not_trip_LR hml hu' hdj)
              · exact q
            · rcases hA m hmZ u huZ w hwZ v hvZ hlt' huw h with ⟨q, -⟩ | ⟨-, q⟩
              · exact absurd q (not_trip_LR hml hu' hdj)
              · exact trip_symm q
      · push Not at hL
        have hZr : Z ⊆ r.leaves := fun x hx => (hcov x hx).resolve_left (hL x hx)
        obtain ⟨m, h1, h2⟩ := cut wr pr hZr (agS_R hdj hZr hA)
        exact ⟨m, dec_upR hdj h1, inc_upR hdj h2⟩
    · push Not at hR
      have hZl : Z ⊆ l.leaves := fun x hx => (hcov x hx).resolve_right (hR x hx)
      obtain ⟨m, h1, h2⟩ := cut wl pl hZl (agS_L hdj hZl hA)
      exact ⟨m, dec_upL hdj h1, inc_upL hdj h2⟩

/-- **Lemma 1.** If the caterpillar of the order of `ℕ` and the plane trees `t 0, …, t (r-1)`
agree on `Z` (as unrooted trees, `AgreeT`), then `Z` is the union of `r + 1` sets `P 0, …, P r`,
each of them a `σ`-chain for some `σ`. -/
theorem lemma1 (t : ℕ → BT) (r : ℕ) (Z : Finset ℕ) (hw : ∀ i < r, (t i).WF)
    (hp : ∀ i < r, Plane (t i)) (hZ : ∀ i < r, Z ⊆ (t i).leaves)
    (ha : ∀ i < r, AgreeT (t i) Z) :
    ∃ P : ℕ → Finset ℕ, (range (r + 1)).biUnion P = Z ∧
      ∀ k < r + 1, ∃ σ : ℕ → Bool, SigCh t r σ (P k) := by
  have hc : ∀ i, ∃ m, i < r → DecCh (t i) (Z.filter (· ≤ m)) ∧ IncCh (t i) (Z.filter (m ≤ ·)) := by
    intro i
    by_cases hi : i < r
    · obtain ⟨m, hm⟩ := cut (hw i hi) (hp i hi) (hZ i hi)
        (agS_of_agree ((agreeT_iff (hw i hi) (hZ i hi)).mp (ha i hi)))
      exact ⟨m, fun _ => hm⟩
    · exact ⟨0, fun h => absurd h hi⟩
  choose m hm using hc
  let A : ℕ → Finset ℕ := fun z => (range r).filter (fun i => m i < z)
  have Amono : ∀ {a b : ℕ}, a ≤ b → A a ⊆ A b := fun hab i hi => by
    simp only [A, mem_filter] at hi ⊢; exact ⟨hi.1, by omega⟩
  have key : ∀ {z z0 : ℕ}, (A z).card = (A z0).card → ∀ i < r, (m i < z ↔ m i < z0) := by
    intro z z0 hc i hi
    have mem : ∀ x, i ∈ A x ↔ m i < x := fun x => by simp [A, hi]
    rcases le_total z z0 with h | h
    · rw [← mem, ← mem, eq_of_subset_of_card_le (Amono h) hc.ge]
    · rw [← mem, ← mem, eq_of_subset_of_card_le (Amono h) hc.le]
  refine ⟨fun k => Z.filter (fun z => (A z).card = k), ?_, ?_⟩
  · ext z
    simp only [mem_biUnion, mem_range, mem_filter]
    constructor
    · rintro ⟨k, -, hz, -⟩; exact hz
    · intro hz
      refine ⟨(A z).card, ?_, hz, rfl⟩
      have : (A z).card ≤ (range r).card := card_le_card (filter_subset _ _)
      rw [card_range] at this; omega
  · intro k _
    rcases (Z.filter (fun z => (A z).card = k)).eq_empty_or_nonempty with he | ⟨z0, hz0⟩
    · refine ⟨fun _ => true, ?_⟩
      dsimp only
      rw [he, sigCh_iff]
      exact fun i _ => ⟨fun _ => ⟨empty_subset _, by simp⟩, fun h => absurd h (by simp)⟩
    · obtain ⟨_, hz0k⟩ := mem_filter.mp hz0
      refine ⟨fun i => decide (m i < z0), ?_⟩
      rw [sigCh_iff]
      intro i hi
      refine ⟨fun hσ => ?_, fun hσ => ?_⟩
      · have hlt : m i < z0 := by simpa using hσ
        refine (hm i hi).2.mono fun z hz => ?_
        obtain ⟨hzZ, hzk⟩ := mem_filter.mp hz
        exact mem_filter.mpr ⟨hzZ, le_of_lt ((key (hzk.trans hz0k.symm) i hi).mpr hlt)⟩
      · have hlt : ¬ m i < z0 := by simpa using hσ
        refine (hm i hi).1.mono fun z hz => ?_
        obtain ⟨hzZ, hzk⟩ := mem_filter.mp hz
        exact mem_filter.mpr ⟨hzZ, not_lt.mp fun h => hlt ((key (hzk.trans hz0k.symm) i hi).mp h)⟩

/-- Corollary of Lemma 1: if every `σ`-chain of the tuple has at most `c` leaves, then the
caterpillar and the tuple agree on at most `(r + 1) c` leaves. -/
theorem agree_le (t : ℕ → BT) (r c : ℕ) (hw : ∀ i < r, (t i).WF) (hp : ∀ i < r, Plane (t i))
    (hc : ∀ σ C, SigCh t r σ C → C.card ≤ c) (Z : Finset ℕ) (hZ : ∀ i < r, Z ⊆ (t i).leaves)
    (ha : ∀ i < r, AgreeT (t i) Z) : Z.card ≤ (r + 1) * c := by
  obtain ⟨P, hP, hch⟩ := lemma1 t r Z hw hp hZ ha
  rw [← hP]
  calc _ ≤ ∑ k ∈ range (r + 1), (P k).card := card_biUnion_le
    _ ≤ ∑ _k ∈ range (r + 1), c := sum_le_sum fun k hk =>
        let ⟨σ, hσ⟩ := hch k (mem_range.mp hk); hc σ _ hσ
    _ = (r + 1) * c := by rw [sum_const, card_range, smul_eq_mul]

/-! ### Products of trees (blocks) -/

section Prod

variable {T B : BT} {n N : ℕ}

lemma htopP (hBl : B.leaves = range N) (hN : 0 < N) :
    ∀ x a, a ∈ (B.map (fun y => x * N + y)).leaves → a / N = x :=
  fun x a h => (mem_blk hBl hN x a).mp h

lemma mem_prod (hTl : T.leaves = range n) (hBl : B.leaves = range N) (hN : 0 < N) {a : ℕ} :
    a ∈ (prodT T B N).leaves ↔ a < n * N := by
  rw [prodT_leaves hTl hBl hN, mem_range]

lemma blk_mem (hTl : T.leaves = range n) (hBl : B.leaves = range N) (hN : 0 < N) {a : ℕ}
    (ha : a ∈ (prodT T B N).leaves) : a / N ∈ T.leaves := by
  rw [hTl, mem_range]
  exact Nat.div_lt_of_lt_mul (by rw [mul_comm]; exact (mem_prod hTl hBl hN).mp ha)

lemma trip_prod_top (hBl : B.leaves = range N) (hN : 0 < N) {a b c : ℕ} (hab : a / N ≠ b / N)
    (hac : a / N ≠ c / N) (hbc : b / N ≠ c / N) :
    (prodT T B N).trip a b c ↔ T.trip (a / N) (b / N) (c / N) := by
  unfold prodT
  exact trip_bind_top (top := fun z => z / N) (htopP hBl hN) ((mem_blk hBl hN _ a).mpr rfl)
    ((mem_blk hBl hN _ b).mpr rfl) ((mem_blk hBl hN _ c).mpr rfl) hab hac hbc T

lemma trip_prod_same (hBl : B.leaves = range N) (hN : 0 < N) (hT : T.WF) {x a b c : ℕ}
    (ha : a / N = x) (hb : b / N = x) (hc : c / N = x) (hx : x ∈ T.leaves) :
    (prodT T B N).trip a b c ↔ B.trip (a % N) (b % N) (c % N) := by
  unfold prodT
  rw [trip_bind_same (top := fun z => z / N) (htopP hBl hN) ((mem_blk hBl hN x a).mpr ha)
    ((mem_blk hBl hN x b).mpr hb) ((mem_blk hBl hN x c).mpr hc) hT hx]
  exact trip_blk hBl hN ha hb hc

lemma trip_bind_two {f : ℕ → BT} {x y a b c : ℕ} (ha : a ∈ (f x).leaves) (hb : b ∈ (f x).leaves)
    (hc : c ∈ (f y).leaves) (hxy : x ≠ y) :
    ∀ {T : BT}, x ∈ T.leaves → y ∈ T.leaves → (T.bind f).trip a b c
  | leaf z, h1, h2 => by
    rw [leaves_leaf, mem_singleton] at h1 h2
    exact absurd (h1.trans h2.symm) hxy
  | node l r, h1, h2 => by
    have mem : ∀ {S : BT} {u z : ℕ}, u ∈ S.leaves → z ∈ (f u).leaves → z ∈ (S.bind f).leaves :=
      fun {S u z} hS hz => by rw [leaves_bind]; exact mem_biUnion.mpr ⟨u, hS, hz⟩
    rw [leaves_node, mem_union] at h1 h2
    show (node (l.bind f) (r.bind f)).trip a b c
    rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2
    · exact Or.inl (trip_bind_two ha hb hc hxy h1 h2)
    · exact Or.inr (Or.inr (Or.inl ⟨mem h1 ha, mem h1 hb, mem h2 hc⟩))
    · exact Or.inr (Or.inr (Or.inr ⟨mem h1 ha, mem h1 hb, mem h2 hc⟩))
    · exact Or.inr (Or.inl (trip_bind_two ha hb hc hxy h1 h2))

lemma trip_prod_two (hTl : T.leaves = range n) (hBl : B.leaves = range N) (hN : 0 < N)
    {a b c : ℕ} (ha : a ∈ (prodT T B N).leaves) (hc : c ∈ (prodT T B N).leaves)
    (hab : a / N = b / N) (hac : a / N ≠ c / N) : (prodT T B N).trip a b c := by
  have h1 := blk_mem hTl hBl hN ha
  have h2 := blk_mem hTl hBl hN hc
  unfold prodT
  exact trip_bind_two ((mem_blk hBl hN _ a).mpr rfl) ((mem_blk hBl hN _ b).mpr hab.symm)
    ((mem_blk hBl hN _ c).mpr rfl) hac h1 h2

lemma inc_top (hTl : T.leaves = range n) (hBl : B.leaves = range N) (hN : 0 < N)
    {C : Finset ℕ} (h : IncCh (prodT T B N) C) : IncCh T (C.image (· / N)) := by
  refine ⟨fun x hx => ?_, fun u hu v hv w hw hvw huv huw => ?_⟩
  · obtain ⟨a, ha, rfl⟩ := mem_image.mp hx
    exact blk_mem hTl hBl hN (h.1 ha)
  · obtain ⟨a, ha, rfl⟩ := mem_image.mp hu
    obtain ⟨b, hb, rfl⟩ := mem_image.mp hv
    obtain ⟨c, hc, rfl⟩ := mem_image.mp hw
    have hbc : b ≠ c := fun e => hvw (by rw [e])
    exact (trip_prod_top hBl hN hvw (ne_of_gt huv) (ne_of_gt huw)).mp
      (h.2 a ha b hb c hc hbc (Nat.lt_of_div_lt_div huv) (Nat.lt_of_div_lt_div huw))

lemma dec_top (hTl : T.leaves = range n) (hBl : B.leaves = range N) (hN : 0 < N)
    {C : Finset ℕ} (h : DecCh (prodT T B N) C) : DecCh T (C.image (· / N)) := by
  refine ⟨fun x hx => ?_, fun u hu v hv w hw hvw hvu hwu => ?_⟩
  · obtain ⟨a, ha, rfl⟩ := mem_image.mp hx
    exact blk_mem hTl hBl hN (h.1 ha)
  · obtain ⟨a, ha, rfl⟩ := mem_image.mp hu
    obtain ⟨b, hb, rfl⟩ := mem_image.mp hv
    obtain ⟨c, hc, rfl⟩ := mem_image.mp hw
    have hbc : b ≠ c := fun e => hvw (by rw [e])
    exact (trip_prod_top hBl hN hvw (ne_of_lt hvu) (ne_of_lt hwu)).mp
      (h.2 a ha b hb c hc hbc (Nat.lt_of_div_lt_div hvu) (Nat.lt_of_div_lt_div hwu))

lemma inc_blk (hTl : T.leaves = range n) (hBl : B.leaves = range N) (hN : 0 < N) (hT : T.WF)
    {C : Finset ℕ} (h : IncCh (prodT T B N) C) (β : ℕ) :
    IncCh B ((C.filter (· / N = β)).image (· % N)) := by
  refine ⟨fun x hx => ?_, fun u hu v hv w hw hvw huv huw => ?_⟩
  · obtain ⟨a, -, rfl⟩ := mem_image.mp hx
    rw [hBl, mem_range]; exact Nat.mod_lt _ hN
  · obtain ⟨a, ha, rfl⟩ := mem_image.mp hu
    obtain ⟨b, hb, rfl⟩ := mem_image.mp hv
    obtain ⟨c, hc, rfl⟩ := mem_image.mp hw
    obtain ⟨ha, ha'⟩ := mem_filter.mp ha
    obtain ⟨hb, hb'⟩ := mem_filter.mp hb
    obtain ⟨hc, hc'⟩ := mem_filter.mp hc
    have hβ : β ∈ T.leaves := ha' ▸ blk_mem hTl hBl hN (h.1 ha)
    have hab : a < b := (lt_iff_blk hN a b).mpr (Or.inr ⟨ha'.trans hb'.symm, huv⟩)
    have hac : a < c := (lt_iff_blk hN a c).mpr (Or.inr ⟨ha'.trans hc'.symm, huw⟩)
    have hbc : b ≠ c := fun e => hvw (by rw [e])
    exact (trip_prod_same hBl hN hT hb' hc' ha' hβ).mp (h.2 a ha b hb c hc hbc hab hac)

lemma dec_blk (hTl : T.leaves = range n) (hBl : B.leaves = range N) (hN : 0 < N) (hT : T.WF)
    {C : Finset ℕ} (h : DecCh (prodT T B N) C) (β : ℕ) :
    DecCh B ((C.filter (· / N = β)).image (· % N)) := by
  refine ⟨fun x hx => ?_, fun u hu v hv w hw hvw hvu hwu => ?_⟩
  · obtain ⟨a, -, rfl⟩ := mem_image.mp hx
    rw [hBl, mem_range]; exact Nat.mod_lt _ hN
  · obtain ⟨a, ha, rfl⟩ := mem_image.mp hu
    obtain ⟨b, hb, rfl⟩ := mem_image.mp hv
    obtain ⟨c, hc, rfl⟩ := mem_image.mp hw
    obtain ⟨ha, ha'⟩ := mem_filter.mp ha
    obtain ⟨hb, hb'⟩ := mem_filter.mp hb
    obtain ⟨hc, hc'⟩ := mem_filter.mp hc
    have hβ : β ∈ T.leaves := ha' ▸ blk_mem hTl hBl hN (h.1 ha)
    have hba : b < a := (lt_iff_blk hN b a).mpr (Or.inr ⟨hb'.trans ha'.symm, hvu⟩)
    have hca : c < a := (lt_iff_blk hN c a).mpr (Or.inr ⟨hc'.trans ha'.symm, hwu⟩)
    have hbc : b ≠ c := fun e => hvw (by rw [e])
    exact (trip_prod_same hBl hN hT hb' hc' ha' hβ).mp (h.2 a ha b hb c hc hbc hba hca)

/-- In a chain of type L, only the last block met can contain two leaves. -/
lemma inc_uniq (hTl : T.leaves = range n) (hBl : B.leaves = range N) (hN : 0 < N) (hT : T.WF)
    (hB : B.WF) {C : Finset ℕ} (h : IncCh (prodT T B N) C) {x x' y : ℕ} (hx : x ∈ C)
    (hx' : x' ∈ C) (hy : y ∈ C) (hxx : x / N = x' / N) (hxy : x / N < y / N) : x = x' := by
  have hP := prodT_WF hT hB hBl hN
  by_contra hne
  have key : ∀ a b, a ∈ C → b ∈ C → a / N = b / N → a / N < y / N → a < b → False := by
    intro a b ha hb hab hay hlt
    have h1 : a < y := Nat.lt_of_div_lt_div hay
    have hby : b ≠ y := fun e => by rw [e] at hab; omega
    have t1 := h.2 a ha b hb y hy hby hlt h1
    have t2 := trip_prod_two hTl hBl hN (h.1 ha) (h.1 hy) hab (by omega)
    exact trip_excl hP (by omega) hby (by omega) (trip_symm t2) t1
  rcases lt_or_gt_of_ne hne with hl | hl
  · exact key x x' hx hx' hxx hxy hl
  · exact key x' x hx' hx hxx.symm (hxx ▸ hxy) hl

/-- In a chain of type R, only the first block met can contain two leaves. -/
lemma dec_uniq (hTl : T.leaves = range n) (hBl : B.leaves = range N) (hN : 0 < N) (hT : T.WF)
    (hB : B.WF) {C : Finset ℕ} (h : DecCh (prodT T B N) C) {x x' y : ℕ} (hx : x ∈ C)
    (hx' : x' ∈ C) (hy : y ∈ C) (hxx : x / N = x' / N) (hxy : y / N < x / N) : x = x' := by
  have hP := prodT_WF hT hB hBl hN
  by_contra hne
  have key : ∀ a b, a ∈ C → b ∈ C → a / N = b / N → y / N < a / N → a < b → False := by
    intro a b ha hb hab hya hlt
    have h1 : y < a := Nat.lt_of_div_lt_div hya
    have hay : a ≠ y := by omega
    have t1 := h.2 b hb a ha y hy hay hlt (by omega)
    have t2 := trip_prod_two hTl hBl hN (h.1 ha) (h.1 hy) hab (by omega)
    exact trip_excl hP (by omega) (by omega) (by omega) t2 t1
  rcases lt_or_gt_of_ne hne with hl | hl
  · exact key x x' hx hx' hxx hxy hl
  · exact key x' x hx' hx hxx.symm (hxx ▸ hxy) hl

end Prod

/-! ### Lemma 2 -/

/-- The tuple `t ⊗ t'`: each leaf of `t i` is replaced by a copy of `t' i`. -/
def prT (t t' : ℕ → BT) (N : ℕ) : ℕ → BT := fun i => prodT (t i) (t' i) N

/-- Hypotheses of Lemma 2: the first `r` trees of `t` have the leaves `0, …, n-1` and those
of `t'` the leaves `0, …, N-1`. -/
structure PH (t t' : ℕ → BT) (r n N : ℕ) : Prop where
  wt : ∀ i < r, (t i).WF
  wt' : ∀ i < r, (t' i).WF
  lv : ∀ i < r, (t i).leaves = range n
  lv' : ∀ i < r, (t' i).leaves = range N
  pos : 0 < N

section L2

variable {t t' : ℕ → BT} {r n N : ℕ} {σ : ℕ → Bool} {C : Finset ℕ}

lemma sig_top (H : PH t t' r n N) (h : SigCh (prT t t' N) r σ C) :
    SigCh t r σ (C.image (· / N)) := by
  rw [sigCh_iff] at h ⊢
  exact fun i hi => ⟨fun hσ => inc_top (H.lv i hi) (H.lv' i hi) H.pos ((h i hi).1 hσ),
    fun hσ => dec_top (H.lv i hi) (H.lv' i hi) H.pos ((h i hi).2 hσ)⟩

lemma sig_blk (H : PH t t' r n N) (h : SigCh (prT t t' N) r σ C) (β : ℕ) :
    SigCh t' r σ ((C.filter (· / N = β)).image (· % N)) := by
  rw [sigCh_iff] at h ⊢
  exact fun i hi =>
    ⟨fun hσ => inc_blk (H.lv i hi) (H.lv' i hi) H.pos (H.wt i hi) ((h i hi).1 hσ) β,
     fun hσ => dec_blk (H.lv i hi) (H.lv' i hi) H.pos (H.wt i hi) ((h i hi).2 hσ) β⟩

lemma blk_card (H : PH t t' r n N) {b : ℕ} (hB : ∀ C, SigCh t' r σ C → C.card ≤ b)
    (h : SigCh (prT t t' N) r σ C) (β : ℕ) : (C.filter (· / N = β)).card ≤ b := by
  rw [← card_image_of_injOn (f := (· % N))]
  · exact hB _ (sig_blk H h β)
  · intro x hx y hy hxy
    have e1 := (mem_filter.mp hx).2
    have e2 := (mem_filter.mp hy).2
    simp only at e1 e2 hxy
    rw [← Nat.div_add_mod x N, ← Nat.div_add_mod y N, e1, e2, hxy]

/-- **Lemma 2.** Let `Z` be a `σ`-chain of `t ⊗ t'`, and let every `σ`-chain of `t` have at most
`a` leaves and every `σ`-chain of `t'` at most `b`. If `σ` takes the value L (or the value R)
at some `i < r`, then `|Z| ≤ a + b - 1`; if it takes both values, then `|Z| ≤ max a b`. -/
theorem lemma2 (H : PH t t' r n N) {a b : ℕ} (hA : ∀ C, SigCh t r σ C → C.card ≤ a)
    (hB : ∀ C, SigCh t' r σ C → C.card ≤ b) (h : SigCh (prT t t' N) r σ C) :
    ((∃ i < r, σ i = true) → C.card ≤ a + b - 1) ∧
    ((∃ i < r, σ i = false) → C.card ≤ a + b - 1) ∧
    ((∃ i < r, σ i = true) → (∃ j < r, σ j = false) → C.card ≤ max a b) := by
  have hN := H.pos
  have cB : (C.image (· / N)).card ≤ a := hA _ (sig_top H h)
  have uL : ∀ i < r, σ i = true → ∀ {x x' y}, x ∈ C → x' ∈ C → y ∈ C → x / N = x' / N →
      x / N < y / N → x = x' := fun i hi hσ x x' y hx hx' hy hxx hxy =>
    inc_uniq (H.lv i hi) (H.lv' i hi) hN (H.wt i hi) (H.wt' i hi)
      ((sigCh_iff.mp h i hi).1 hσ) hx hx' hy hxx hxy
  have uR : ∀ i < r, σ i = false → ∀ {x x' y}, x ∈ C → x' ∈ C → y ∈ C → x / N = x' / N →
      y / N < x / N → x = x' := fun i hi hσ x x' y hx hx' hy hxx hxy =>
    dec_uniq (H.lv i hi) (H.lv' i hi) hN (H.wt i hi) (H.wt' i hi)
      ((sigCh_iff.mp h i hi).2 hσ) hx hx' hy hxx hxy
  -- one extreme block `β`, all other blocks with one leaf
  have extreme : ∀ y0 ∈ C, (∀ {x x'}, x ∈ C → x' ∈ C → x / N = x' / N → x / N ≠ y0 / N →
      x = x') → C.card ≤ a + b - 1 := by
    intro y0 hy0 hu
    set β := y0 / N
    have hsplit : (C.filter (fun x => x / N = β)).card + (C.filter (fun x => ¬ x / N = β)).card
        = C.card := card_filter_add_card_filter_not _
    have c1 := blk_card H hB h β
    have hβ : β ∈ C.image (· / N) := mem_image_of_mem _ hy0
    have c2 : (C.filter (fun x => ¬ x / N = β)).card ≤ (C.image (· / N)).card - 1 := by
      rw [← card_erase_of_mem hβ, ← card_image_of_injOn (f := (· / N))]
      · apply card_le_card
        intro z hz
        obtain ⟨x, hx, rfl⟩ := mem_image.mp hz
        obtain ⟨hxC, hxβ⟩ := mem_filter.mp hx
        exact mem_erase.mpr ⟨hxβ, mem_image_of_mem _ hxC⟩
      · intro x hx x' hx' hxx
        exact hu (mem_filter.mp hx).1 (mem_filter.mp hx').1 hxx (mem_filter.mp hx).2
    have : 0 < (C.image (· / N)).card := card_pos.mpr ⟨β, hβ⟩
    omega
  refine ⟨fun ⟨i, hi, hσ⟩ => ?_, fun ⟨i, hi, hσ⟩ => ?_, fun ⟨i, hi, hσ⟩ ⟨j, hj, hσ'⟩ => ?_⟩
  · rcases C.eq_empty_or_nonempty with he | hne
    · rw [he, card_empty]; omega
    obtain ⟨y0, hy0, hmax⟩ := exists_max_image C (· / N) hne
    refine extreme y0 hy0 fun hx hx' hxx hne' => uL i hi hσ hx hx' hy0 hxx ?_
    exact lt_of_le_of_ne (hmax _ hx) hne'
  · rcases C.eq_empty_or_nonempty with he | hne
    · rw [he, card_empty]; omega
    obtain ⟨y0, hy0, hmin⟩ := exists_min_image C (· / N) hne
    refine extreme y0 hy0 fun hx hx' hxx hne' => uR i hi hσ hx hx' hy0 hxx ?_
    exact lt_of_le_of_ne (hmin _ hx) (Ne.symm hne')
  · by_cases h1 : (C.image (· / N)).card ≤ 1
    · rcases C.eq_empty_or_nonempty with he | ⟨y0, hy0⟩
      · rw [he, card_empty]; omega
      have : C.filter (· / N = y0 / N) = C := filter_true_of_mem fun x hx =>
        card_le_one.mp h1 _ (mem_image_of_mem _ hx) _ (mem_image_of_mem _ hy0)
      have := blk_card H hB h (y0 / N)
      rw [‹C.filter (· / N = y0 / N) = C›] at this
      exact le_max_of_le_right this
    · obtain ⟨β1, hβ1, β2, hβ2, hβ12⟩ := (one_lt_card (s := C.image (· / N))).mp (by omega)
      obtain ⟨z1, hz1, rfl⟩ := mem_image.mp hβ1
      obtain ⟨z2, hz2, rfl⟩ := mem_image.mp hβ2
      have inj : Set.InjOn (· / N) (C : Set ℕ) := by
        intro x hx x' hx' hxx
        simp only at hxx
        have other : ∃ z ∈ C, z / N ≠ x / N := by
          by_cases e : z1 / N = x / N
          · exact ⟨z2, hz2, fun e' => hβ12 (e.trans e'.symm)⟩
          · exact ⟨z1, hz1, e⟩
        obtain ⟨z, hz, hzx⟩ := other
        rcases lt_or_gt_of_ne hzx with hl | hl
        · exact uR j hj hσ' hx hx' hz hxx hl
        · exact uL i hi hσ hx hx' hz hxx hl
      rw [← card_image_of_injOn inj]
      exact le_max_of_le_left cB

end L2

/-! ### Plane trees under maps and products -/

lemma plane_map {g : ℕ → ℕ} (hg : StrictMono g) : ∀ {B : BT}, Plane B → Plane (B.map g)
  | leaf _, _ => trivial
  | node l r, ⟨pl, pr, h⟩ => by
    refine ⟨plane_map hg pl, plane_map hg pr, fun x hx y hy => ?_⟩
    rw [leaves_map, mem_image] at hx hy
    obtain ⟨x', hx', rfl⟩ := hx
    obtain ⟨y', hy', rfl⟩ := hy
    exact hg (h x' hx' y' hy')

lemma plane_bind {f : ℕ → BT} (hf : ∀ x, Plane (f x))
    (hmono : ∀ x y, x < y → ∀ a ∈ (f x).leaves, ∀ b ∈ (f y).leaves, a < b) :
    ∀ {T : BT}, Plane T → Plane (T.bind f)
  | leaf a, _ => hf a
  | node l r, ⟨pl, pr, h⟩ => by
    refine ⟨plane_bind hf hmono pl, plane_bind hf hmono pr, fun a ha b hb => ?_⟩
    rw [leaves_bind, mem_biUnion] at ha hb
    obtain ⟨x, hx, ha⟩ := ha
    obtain ⟨y, hy, hb⟩ := hb
    exact hmono x y (h x hx y hy) a ha b hb

lemma plane_prod {T B : BT} {N : ℕ} (hT : Plane T) (hB : Plane B) (hBl : B.leaves = range N)
    (hN : 0 < N) : Plane (prodT T B N) := by
  unfold prodT
  refine plane_bind (fun x => plane_map (fun u v h => Nat.add_lt_add_left h _) hB) ?_ hT
  intro x y hxy a ha b hb
  have e1 := (mem_blk hBl hN x a).mp ha
  have e2 := (mem_blk hBl hN y b).mp hb
  exact (lt_iff_blk hN a b).mpr (Or.inl (by omega))

/-! ### Combs and balanced trees -/

/-- The left comb on `o, …, o + k`: all its triples have type L. -/
def lc : ℕ → ℕ → BT
  | o, 0 => leaf o
  | o, k + 1 => node (leaf o) (lc (o + 1) k)

/-- The right comb on `0, …, k`: all its triples have type R. -/
def rc : ℕ → BT
  | 0 => leaf 0
  | k + 1 => node (rc k) (leaf (k + 1))

/-- The complete balanced tree of height `h` on `o, …, o + 2^h - 1`. -/
def bal : ℕ → ℕ → BT
  | o, 0 => leaf o
  | o, h + 1 => node (bal o h) (bal (o + 2 ^ h) h)

lemma lc_props : ∀ k o, (lc o k).WF ∧ Plane (lc o k) ∧ (lc o k).leaves = Ico o (o + k + 1) ∧
    DecB (lc o k) 1
  | 0, o => ⟨trivial, trivial, by ext x; simp only [lc, leaves_leaf, mem_singleton, mem_Ico]; omega,
      DecB.leaf o 1⟩
  | k + 1, o => by
    obtain ⟨w, p, l, d⟩ := lc_props k (o + 1)
    have hlt : ∀ x ∈ (leaf o).leaves, ∀ y ∈ (lc (o + 1) k).leaves, x < y := fun x hx y hy => by
      rw [l, mem_Ico] at hy; rw [leaves_leaf, mem_singleton] at hx; omega
    have hw : (node (leaf o) (lc (o + 1) k)).WF :=
      ⟨trivial, w, disjoint_left.mpr fun x h1 h2 => by
        rw [l, mem_Ico] at h2; rw [leaves_leaf, mem_singleton] at h1; omega⟩
    refine ⟨hw, ⟨trivial, p, hlt⟩, ?_, ?_⟩
    · show (leaf o).leaves ∪ (lc (o + 1) k).leaves = _
      rw [l]; ext x; simp; omega
    · have := dec_node hw hlt (DecB.leaf o 0) d
      show DecB (node (leaf o) (lc (o + 1) k)) 1
      simpa using this

lemma rc_props : ∀ k, (rc k).WF ∧ Plane (rc k) ∧ (rc k).leaves = range (k + 1) ∧ IncB (rc k) 1
  | 0 => ⟨trivial, trivial, by ext x; simp [rc], IncB.leaf 0 1⟩
  | k + 1 => by
    obtain ⟨w, p, l, d⟩ := rc_props k
    have hlt : ∀ x ∈ (rc k).leaves, ∀ y ∈ (leaf (k + 1)).leaves, x < y := fun x hx y hy => by
      rw [l, mem_range] at hx; rw [leaves_leaf, mem_singleton] at hy; omega
    have hw : (node (rc k) (leaf (k + 1))).WF :=
      ⟨w, trivial, disjoint_left.mpr fun x h1 h2 => by
        rw [l, mem_range] at h1; rw [leaves_leaf, mem_singleton] at h2; omega⟩
    refine ⟨hw, ⟨p, trivial, hlt⟩, ?_, ?_⟩
    · show (rc k).leaves ∪ (leaf (k + 1)).leaves = _
      rw [l]; ext x; simp; omega
    · have := inc_node hw hlt d (IncB.leaf (k + 1) 0)
      show IncB (node (rc k) (leaf (k + 1))) 1
      simpa using this

lemma bal_props : ∀ h o, (bal o h).WF ∧ Plane (bal o h) ∧ (bal o h).leaves = Ico o (o + 2 ^ h) ∧
    IncB (bal o h) h ∧ DecB (bal o h) h
  | 0, o => ⟨trivial, trivial, by
      ext x; simp only [bal, leaves_leaf, mem_singleton, mem_Ico, pow_zero]; omega,
      IncB.leaf o 0, DecB.leaf o 0⟩
  | h + 1, o => by
    obtain ⟨w1, p1, l1, i1, d1⟩ := bal_props h o
    obtain ⟨w2, p2, l2, i2, d2⟩ := bal_props h (o + 2 ^ h)
    have hlt : ∀ x ∈ (bal o h).leaves, ∀ y ∈ (bal (o + 2 ^ h) h).leaves, x < y :=
      fun x hx y hy => by rw [l1, mem_Ico] at hx; rw [l2, mem_Ico] at hy; omega
    have hw : (node (bal o h) (bal (o + 2 ^ h) h)).WF :=
      ⟨w1, w2, disjoint_left.mpr fun x h1 h2 => by
        rw [l1, mem_Ico] at h1; rw [l2, mem_Ico] at h2; omega⟩
    refine ⟨hw, ⟨p1, p2, hlt⟩, ?_, ?_, ?_⟩
    · show (bal o h).leaves ∪ (bal (o + 2 ^ h) h).leaves = _
      rw [l1, l2, pow_succ]; ext x; simp only [mem_union, mem_Ico]; omega
    · have := inc_node hw hlt i1 i2
      rwa [show max h (h + 1) = h + 1 by omega] at this
    · have := dec_node hw hlt d1 d2
      rwa [show max (h + 1) h = h + 1 by omega] at this

/-! ### The tuples `V_r(h)` -/

/-- The `k`-fold product `W ⊗ ⋯ ⊗ W` of a tuple `W` on `N` leaves (`N ^ k` leaves). -/
def pw (W : ℕ → BT) (N : ℕ) : ℕ → ℕ → BT
  | 0 => fun _ => leaf 0
  | k + 1 => prT W (pw W N k) (N ^ k)

/-- The number of leaves of `V_r(h)`. -/
def nV (h : ℕ) : ℕ → ℕ
  | 0 => h
  | 1 => 2 ^ h
  | r + 2 => nV h r ^ h

/-- `W_r`: the left comb, the right comb, and the trees of `V_{r-2}`, on `n` leaves. -/
def Wt (V : ℕ → BT) (n : ℕ) : ℕ → BT
  | 0 => lc 0 (n - 1)
  | 1 => rc (n - 1)
  | i + 2 => V i

/-- The tuple `V_r(h)` (only its first `r` trees matter): `V_1` is the balanced tree of height
`h`, and `V_{r+2} = W_{r+2} ⊗ ⋯ ⊗ W_{r+2}` with `h` factors. -/
def V (h : ℕ) : ℕ → ℕ → BT
  | 0 => fun _ => leaf 0
  | 1 => fun _ => bal 0 h
  | r + 2 => pw (Wt (V h r) (nV h r)) (nV h r) h

lemma nV_pos {h : ℕ} (hh : 1 ≤ h) : ∀ r, 0 < nV h r
  | 0 => hh
  | 1 => Nat.two_pow_pos h
  | r + 2 => pow_pos (nV_pos hh r) h

theorem nV_even (h p : ℕ) : nV h (2 * p) = h ^ (h ^ p) := by
  induction p with
  | zero => simp [nV]
  | succ p ih =>
    rw [show 2 * (p + 1) = 2 * p + 2 by ring, nV, ih, ← pow_mul, pow_succ]

theorem nV_odd (h p : ℕ) : nV h (2 * p + 1) = 2 ^ (h ^ (p + 1)) := by
  induction p with
  | zero => simp [nV]
  | succ p ih =>
    rw [show 2 * (p + 1) + 1 = (2 * p + 1) + 2 by ring, nV, ih, ← pow_mul, ← pow_succ]

lemma pw_props {W : ℕ → BT} {N r : ℕ} (hN : 0 < N)
    (hW : ∀ i < r, (W i).WF ∧ Plane (W i) ∧ (W i).leaves = range N) :
    ∀ k, ∀ i < r, (pw W N k i).WF ∧ Plane (pw W N k i) ∧ (pw W N k i).leaves = range (N ^ k)
  | 0, i, _ => ⟨trivial, trivial, by simp [pw]⟩
  | k + 1, i, hi => by
    obtain ⟨w1, p1, l1⟩ := hW i hi
    obtain ⟨w2, p2, l2⟩ := pw_props hN hW k i hi
    have hk : 0 < N ^ k := pow_pos hN k
    refine ⟨prodT_WF w1 w2 l2 hk, plane_prod p1 p2 l2 hk, ?_⟩
    show (prodT (W i) (pw W N k i) (N ^ k)).leaves = _
    rw [prodT_leaves l1 l2 hk, pow_succ']

theorem V_props {h : ℕ} (hh : 1 ≤ h) : ∀ r, 1 ≤ r → ∀ i < r,
    (V h r i).WF ∧ Plane (V h r i) ∧ (V h r i).leaves = range (nV h r)
  | 0, hr, _, _ => absurd hr (by omega)
  | 1, _, i, _ => by
    obtain ⟨w, p, l, -⟩ := bal_props h 0
    exact ⟨w, p, by rw [show V h 1 i = bal 0 h from rfl, l, zero_add, range_eq_Ico]; rfl⟩
  | r + 2, _, i, hi => by
    have hN := nV_pos hh r
    have hW : ∀ i < r + 2, (Wt (V h r) (nV h r) i).WF ∧ Plane (Wt (V h r) (nV h r) i) ∧
        (Wt (V h r) (nV h r) i).leaves = range (nV h r) := by
      intro i hi
      match i, hi with
      | 0, _ =>
        obtain ⟨w, p, l, -⟩ := lc_props (nV h r - 1) 0
        exact ⟨w, p, by rw [show Wt (V h r) (nV h r) 0 = lc 0 (nV h r - 1) from rfl, l,
          show 0 + (nV h r - 1) + 1 = nV h r by omega, range_eq_Ico]⟩
      | 1, _ =>
        obtain ⟨w, p, l, -⟩ := rc_props (nV h r - 1)
        exact ⟨w, p, by rw [show Wt (V h r) (nV h r) 1 = rc (nV h r - 1) from rfl, l,
          show nV h r - 1 + 1 = nV h r by omega]⟩
      | j + 2, hj => exact V_props hh r (by omega) j (by omega)
    obtain ⟨w, p, l⟩ := pw_props hN hW h i hi
    exact ⟨w, p, l⟩

/-! ### Proposition 3 -/

lemma card_le_of_sub {t : ℕ → BT} {r : ℕ} {σ : ℕ → Bool} {C : Finset ℕ} {i m : ℕ}
    (h : SigCh t r σ C) (hi : i < r) (hl : (t i).leaves = range m) : C.card ≤ m := by
  have := card_le_card (h.sub hi)
  rwa [hl, card_range] at this

/-- **Proposition 3** (chains). For `h ≥ 1` and `r ≥ 1`, every `σ`-chain of `V_r(h)` has at most
`h + 1` leaves. -/
theorem chain_bound {h : ℕ} (hh : 1 ≤ h) :
    ∀ r, 1 ≤ r → ∀ σ C, SigCh (V h r) r σ C → C.card ≤ h + 1 := by
  intro r
  induction r using Nat.strong_induction_on with
  | _ r ih =>
  intro hr σ C hC
  match r, ih, hr, hC with
  | 0, _, hr, _ => exact absurd hr (by omega)
  | 1, _, _, hC =>
    obtain ⟨-, -, -, hi, hd⟩ := bal_props h 0
    cases hσ : σ 0
    · exact hd C ((sigCh_iff.mp hC 0 one_pos).2 hσ)
    · exact hi C ((sigCh_iff.mp hC 0 one_pos).1 hσ)
  | r + 2, ih, _, hC =>
    have hN := nV_pos hh r
    -- the tuple `W_{r+2}`
    have WB_all : ∀ σ C, SigCh (Wt (V h r) (nV h r)) (r + 2) σ C → C.card ≤ h + 1 := by
      intro σ C hC
      rcases Nat.eq_zero_or_pos r with h0 | hpos
      · subst h0
        have := card_le_of_sub hC (i := 0) (m := nV h 0) (by omega)
          (by rw [show Wt (V h 0) (nV h 0) 0 = lc 0 (nV h 0 - 1) from rfl,
            (lc_props _ _).2.2.1, show 0 + (nV h 0 - 1) + 1 = nV h 0 by omega, range_eq_Ico])
        exact this.trans (by simp [nV])
      · refine ih r (by omega) hpos (fun i => σ (i + 2)) C ?_
        rw [sigCh_iff] at hC ⊢
        exact fun i hi => hC (i + 2) (by omega)
    have WB_pure : ∀ σ C, SigCh (Wt (V h r) (nV h r)) (r + 2) σ C → σ 0 = σ 1 → C.card ≤ 2 := by
      intro σ C hC h01
      cases hσ : σ 0
      · exact (lc_props _ _).2.2.2 C ((sigCh_iff.mp hC 0 (by omega)).2 hσ)
      · exact (rc_props _).2.2.2 C ((sigCh_iff.mp hC 1 (by omega)).1 (h01 ▸ hσ))
    have hW : ∀ i < r + 2, (Wt (V h r) (nV h r) i).WF ∧ (Wt (V h r) (nV h r) i).leaves =
        range (nV h r) := fun i hi => by
      match i, hi with
      | 0, _ =>
        obtain ⟨w, -, l, -⟩ := lc_props (nV h r - 1) 0
        exact ⟨w, by rw [show Wt (V h r) (nV h r) 0 = lc 0 (nV h r - 1) from rfl, l,
          show 0 + (nV h r - 1) + 1 = nV h r by omega, range_eq_Ico]⟩
      | 1, _ =>
        obtain ⟨w, -, l, -⟩ := rc_props (nV h r - 1)
        exact ⟨w, by rw [show Wt (V h r) (nV h r) 1 = rc (nV h r - 1) from rfl, l,
          show nV h r - 1 + 1 = nV h r by omega]⟩
      | j + 2, hj =>
        obtain ⟨w, -, l⟩ := V_props hh r (by omega) j (by omega)
        exact ⟨w, l⟩
    have hWp : ∀ i < r + 2, (Wt (V h r) (nV h r) i).WF ∧ Plane (Wt (V h r) (nV h r) i) ∧
        (Wt (V h r) (nV h r) i).leaves = range (nV h r) := fun i hi => by
      match i, hi with
      | 0, _ =>
        obtain ⟨w, p, l, -⟩ := lc_props (nV h r - 1) 0
        exact ⟨w, p, by rw [show Wt (V h r) (nV h r) 0 = lc 0 (nV h r - 1) from rfl, l,
          show 0 + (nV h r - 1) + 1 = nV h r by omega, range_eq_Ico]⟩
      | 1, _ =>
        obtain ⟨w, p, l, -⟩ := rc_props (nV h r - 1)
        exact ⟨w, p, by rw [show Wt (V h r) (nV h r) 1 = rc (nV h r - 1) from rfl, l,
          show nV h r - 1 + 1 = nV h r by omega]⟩
      | j + 2, hj => exact V_props hh r (by omega) j (by omega)
    have PHk : ∀ k, PH (Wt (V h r) (nV h r)) (pw (Wt (V h r) (nV h r)) (nV h r) k) (r + 2)
        (nV h r) (nV h r ^ k) := fun k =>
      ⟨fun i hi => (hW i hi).1, fun i hi => (pw_props hN hWp k i hi).1, fun i hi => (hW i hi).2,
        fun i hi => (pw_props hN hWp k i hi).2.2, pow_pos hN k⟩
    -- the powers `W ⊗ ⋯ ⊗ W`
    have hpw : ∀ k ≤ h, ∀ σ C, SigCh (pw (Wt (V h r) (nV h r)) (nV h r) k) (r + 2) σ C →
        C.card ≤ h + 1 ∧ ((∀ i < r + 2, σ i = σ 0) → C.card ≤ k + 1) := by
      intro k
      induction k with
      | zero =>
        intro _ σ C hC
        have := card_le_of_sub hC (i := 0) (m := 1) (by omega) (by simp [pw])
        exact ⟨by omega, fun _ => by omega⟩
      | succ k ihk =>
        intro hk σ C hC
        by_cases hmix : (∃ i < r + 2, σ i = true) ∧ (∃ j < r + 2, σ j = false)
        · have := (lemma2 (PHk k) (WB_all σ) (fun C hC => (ihk (by omega) σ C hC).1) hC).2.2
            hmix.1 hmix.2
          refine ⟨by simpa using this, fun hp => ?_⟩
          obtain ⟨⟨i, hi, h1⟩, ⟨j, hj, h2⟩⟩ := hmix
          rw [hp i hi] at h1; rw [hp j hj] at h2
          rw [h1] at h2; exact absurd h2 (by simp)
        · have hp : ∀ i < r + 2, σ i = σ 0 := by
            intro i hi
            cases h0 : σ 0 <;> cases hs : σ i <;> try rfl
            · exact absurd ⟨⟨i, hi, hs⟩, ⟨0, by omega, h0⟩⟩ hmix
            · exact absurd ⟨⟨0, by omega, h0⟩, ⟨i, hi, hs⟩⟩ hmix
          have hA : ∀ C, SigCh (Wt (V h r) (nV h r)) (r + 2) σ C → C.card ≤ 2 :=
            fun C hC => WB_pure σ C hC (hp 1 (by omega)).symm
          have hB : ∀ C, SigCh (pw (Wt (V h r) (nV h r)) (nV h r) k) (r + 2) σ C →
              C.card ≤ k + 1 := fun C hC => (ihk (by omega) σ C hC).2 hp
          have L := lemma2 (PHk k) hA hB hC
          have : C.card ≤ 2 + (k + 1) - 1 := by
            cases h0 : σ 0
            · exact L.2.1 ⟨0, by omega, h0⟩
            · exact L.1 ⟨0, by omega, h0⟩
          exact ⟨by omega, fun _ => by omega⟩
    exact (hpw h le_rfl σ C hC).1

/-- **Proposition 3.** For `h ≥ 1` and `r ≥ 1`, the caterpillar of the order of `ℕ` and the `r`
trees of `V_r(h)` (on the leaves `0, …, nV h r - 1`) agree on at most `(r + 1)(h + 1)` leaves. -/
theorem prop3 {h r : ℕ} (hh : 1 ≤ h) (hr : 1 ≤ r) (Z : Finset ℕ) (hZ : Z ⊆ range (nV h r))
    (ha : ∀ i < r, AgreeT (V h r i) Z) : Z.card ≤ (r + 1) * (h + 1) :=
  agree_le (V h r) r (h + 1) (fun i hi => (V_props hh r hr i hi).1)
    (fun i hi => (V_props hh r hr i hi).2.1) (chain_bound hh r hr) Z
    (fun i hi => by rw [(V_props hh r hr i hi).2.2]; exact hZ) ha

end S052

end OneCat


/-! ### Lemma 4 -/

open Finset

namespace OneCat

namespace S052

open BT

section Triples

lemma trip_R1 : ∀ {T : BT}, T.WF → ∀ {a b c w : ℕ}, T.trip a b w → T.trip a c w → T.trip b c w
  | leaf _, _, _, _, _, _, h, _ => h.elim
  | node l r, ⟨hl, hr, hd⟩, a, b, c, w, h1, h2 => by
    have dl : ∀ {x}, x ∈ l.leaves → x ∈ r.leaves → False := fun h h' => disjoint_left.mp hd h h'
    rcases h1 with h1 | h1 | ⟨ha, hb, hw⟩ | ⟨ha, hb, hw⟩ <;>
    rcases h2 with h2 | h2 | ⟨ha', hc, hw'⟩ | ⟨ha', hc, hw'⟩
    · exact Or.inl (trip_R1 hl h1 h2)
    · exact (dl (trip_mem h1).1 (trip_mem h2).1).elim
    · exact (dl (trip_mem h1).2.2 hw').elim
    · exact (dl (trip_mem h1).1 ha').elim
    · exact (dl (trip_mem h2).1 (trip_mem h1).1).elim
    · exact Or.inr (Or.inl (trip_R1 hr h1 h2))
    · exact (dl ha' (trip_mem h1).1).elim
    · exact (dl hw' (trip_mem h1).2.2).elim
    · exact (dl (trip_mem h2).2.2 hw).elim
    · exact (dl ha (trip_mem h2).1).elim
    · exact Or.inr (Or.inr (Or.inl ⟨hb, hc, hw⟩))
    · exact (dl ha ha').elim
    · exact (dl (trip_mem h2).1 ha).elim
    · exact (dl hw (trip_mem h2).2.2).elim
    · exact (dl ha' ha).elim
    · exact Or.inr (Or.inr (Or.inr ⟨hb, hc, hw⟩))

lemma trip_total : ∀ {T : BT}, T.WF → ∀ {x y z : ℕ}, x ∈ T.leaves → y ∈ T.leaves →
    z ∈ T.leaves → x ≠ y → x ≠ z → y ≠ z → T.trip x y z ∨ T.trip x z y ∨ T.trip y z x
  | leaf _, _, x, y, z, hx, hy, _, hxy, _, _ => by
    rw [leaves_leaf, mem_singleton] at hx hy; exact absurd (hx.trans hy.symm) hxy
  | node l r, ⟨hl, hr, _⟩, x, y, z, hx, hy, hz, hxy, hxz, hyz => by
    rw [leaves_node, mem_union] at hx hy hz
    rcases hx with hx | hx <;> rcases hy with hy | hy <;> rcases hz with hz | hz
    · rcases trip_total hl hx hy hz hxy hxz hyz with h | h | h
      · exact Or.inl (Or.inl h)
      · exact Or.inr (Or.inl (Or.inl h))
      · exact Or.inr (Or.inr (Or.inl h))
    · exact Or.inl (trip_LLR hx hy hz)
    · exact Or.inr (Or.inl (trip_LLR hx hz hy))
    · exact Or.inr (Or.inr (trip_RRL hy hz hx))
    · exact Or.inr (Or.inr (trip_LLR hy hz hx))
    · exact Or.inr (Or.inl (trip_RRL hx hz hy))
    · exact Or.inl (trip_RRL hx hy hz)
    · rcases trip_total hr hx hy hz hxy hxz hyz with h | h | h
      · exact Or.inl (Or.inr (Or.inl h))
      · exact Or.inr (Or.inl (Or.inr (Or.inl h)))
      · exact Or.inr (Or.inr (Or.inr (Or.inl h)))

/-- In a plane tree, for `a < b < c` the triple `ac|b` does not occur. -/
lemma plane_mid : ∀ {T : BT}, Plane T → ∀ {a b c : ℕ}, a < b → b < c → ¬ T.trip a c b
  | leaf _, _, _, _, _, _, _, h => h
  | node l r, ⟨pl, pr, hlt⟩, a, b, c, h1, h2, h => by
    rcases h with h | h | ⟨_, hc, hb⟩ | ⟨ha, _, hb⟩
    · exact plane_mid pl h1 h2 h
    · exact plane_mid pr h1 h2 h
    · have := hlt c hc b hb; omega
    · have := hlt b hb a ha; omega

lemma tripL {T : BT} (hw : T.WF) (hp : Plane T) {u v c : ℕ} (hu : u ∈ T.leaves)
    (hv : v ∈ T.leaves) (hc : c ∈ T.leaves) (h1 : u < v) (h2 : v < c) (hn : ¬ T.trip u v c) :
    T.trip v c u := by
  rcases trip_total hw hu hv hc (by omega) (by omega) (by omega) with h | h | h
  · exact absurd h hn
  · exact absurd h (plane_mid hp h1 h2)
  · exact h

lemma tripR {T : BT} (hw : T.WF) (hp : Plane T) {u v c : ℕ} (hu : u ∈ T.leaves)
    (hv : v ∈ T.leaves) (hc : c ∈ T.leaves) (h1 : c < v) (h2 : v < u) (hn : ¬ T.trip v u c) :
    T.trip v c u := by
  rcases trip_total hw hv hu hc (by omega) (by omega) (by omega) with h | h | h
  · exact absurd h hn
  · exact h
  · exact absurd (trip_symm h) (plane_mid hp h1 h2)

end Triples

/-- The leaf `x` lies outside the clade spanned by `Y`: `yy'|x` for all distinct `y, y'` in `Y`. -/
def Exc (T : BT) (Y : Finset ℕ) (x : ℕ) : Prop :=
  ∀ y ∈ Y, ∀ y' ∈ Y, y ≠ y' → T.trip y y' x

lemma Exc.mono {T : BT} {Y Y' : Finset ℕ} {x : ℕ} (h : Exc T Y x) (hs : Y' ⊆ Y) : Exc T Y' x :=
  fun y hy y' hy' hne => h y (hs hy) y' (hs hy') hne

/-- The cut of a set `X` of leaves by a plane tree: the leaves of `X` after `p` and those up
to `p` are on the two sides of the vertex that spans `X`. -/
lemma setcut : ∀ {t : BT}, t.WF → Plane t → ∀ {X : Finset ℕ}, X ⊆ t.leaves → ∃ p,
    (∀ x0 ∈ X, ∀ y ∈ X, ∀ y' ∈ X, x0 ≤ p → p < y → p < y' → y ≠ y' → t.trip y y' x0) ∧
    (∀ x0 ∈ X, ∀ y ∈ X, ∀ y' ∈ X, p < x0 → y ≤ p → y' ≤ p → y ≠ y' → t.trip y y' x0) ∧
    (2 ≤ X.card → (∃ x ∈ X, x ≤ p) ∧ ∃ x ∈ X, p < x)
  | leaf a, _, _, X, hX => by
    have one : ∀ x ∈ X, x = a := fun x hx => by simpa using hX hx
    refine ⟨a, fun _ _ y hy _ _ _ hpy _ _ => absurd (one y hy) (by omega),
      fun x0 hx0 _ _ _ _ hpx _ _ _ => absurd (one x0 hx0) (by omega), fun h2 => ?_⟩
    have := card_le_one.mpr (fun x hx y hy => (one x hx).trans (one y hy).symm)
    omega
  | node l r, ⟨wl, wr, hdj⟩, ⟨pl, pr, hlt⟩, X, hX => by
    have hcov : ∀ x ∈ X, x ∈ l.leaves ∨ x ∈ r.leaves := fun x hx => by
      simpa only [leaves_node, mem_union] using hX hx
    by_cases hR : ∃ y ∈ X, y ∈ r.leaves
    · by_cases hL : ∃ x ∈ X, x ∈ l.leaves
      · obtain ⟨d, hdX, hdr⟩ := hR
        have hne : (X.filter (· ∈ l.leaves)).Nonempty :=
          let ⟨x, hx, hxl⟩ := hL; ⟨x, mem_filter.mpr ⟨hx, hxl⟩⟩
        obtain ⟨m, hm, hmax⟩ := exists_max_image (X.filter (· ∈ l.leaves)) id hne
        obtain ⟨hmX, hml⟩ := mem_filter.mp hm
        have inL : ∀ x ∈ X, x ≤ m → x ∈ l.leaves := fun x hx hxm => by
          rcases hcov x hx with h | h
          · exact h
          · exact absurd (hlt m hml x h) (by omega)
        have inR : ∀ x ∈ X, m < x → x ∈ r.leaves := fun x hx hxm => by
          rcases hcov x hx with h | h
          · exact absurd (hmax x (mem_filter.mpr ⟨hx, h⟩)) (Nat.not_le.mpr hxm)
          · exact h
        exact ⟨m, fun x0 hx0 y hy y' hy' h1 h2 h3 _ =>
            trip_RRL (inR y hy h2) (inR y' hy' h3) (inL x0 hx0 h1),
          fun x0 hx0 y hy y' hy' h1 h2 h3 _ =>
            trip_LLR (inL y hy h2) (inL y' hy' h3) (inR x0 hx0 h1),
          fun _ => ⟨⟨m, hmX, le_rfl⟩, ⟨d, hdX, hlt m hml d hdr⟩⟩⟩
      · push Not at hL
        have hXr : X ⊆ r.leaves := fun x hx => (hcov x hx).resolve_left (hL x hx)
        obtain ⟨p, h1, h2, h3⟩ := setcut wr pr hXr
        exact ⟨p, fun x0 hx0 y hy y' hy' a b c d =>
            (trip_RRR (hXr hy) (hXr hy') (hXr hx0) hdj).mpr (h1 x0 hx0 y hy y' hy' a b c d),
          fun x0 hx0 y hy y' hy' a b c d =>
            (trip_RRR (hXr hy) (hXr hy') (hXr hx0) hdj).mpr (h2 x0 hx0 y hy y' hy' a b c d), h3⟩
    · push Not at hR
      have hXl : X ⊆ l.leaves := fun x hx => (hcov x hx).resolve_right (hR x hx)
      obtain ⟨p, h1, h2, h3⟩ := setcut wl pl hXl
      exact ⟨p, fun x0 hx0 y hy y' hy' a b c d =>
          (trip_LLL (hXl hy) (hXl hy') (hXl hx0) hdj).mpr (h1 x0 hx0 y hy y' hy' a b c d),
        fun x0 hx0 y hy y' hy' a b c d =>
          (trip_LLL (hXl hy) (hXl hy') (hXl hx0) hdj).mpr (h2 x0 hx0 y hy y' hy' a b c d), h3⟩

/-- A greedy choice: if every `j ∈ J` is related to at most `D` elements of `J`, then `J` has
a subset of pairwise unrelated elements with `|J| ≤ |Z| D`. -/
lemma greedy (R : ℕ → ℕ → Prop) [DecidableRel R] (hsymm : ∀ x y, R x y → R y x)
    (hrefl : ∀ x, R x x) (D : ℕ) :
    ∀ n, ∀ J : Finset ℕ, J.card = n → (∀ j ∈ J, (J.filter (R j)).card ≤ D) →
    ∃ Z ⊆ J, (∀ u ∈ Z, ∀ v ∈ Z, u ≠ v → ¬ R u v) ∧ J.card ≤ Z.card * D := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro J hJ hD
  rcases J.eq_empty_or_nonempty with he | ⟨j, hj⟩
  · exact ⟨∅, empty_subset _, by simp, by simp [he]⟩
  · have hsplit : (J.filter (R j)).card + (J.filter (fun y => ¬ R j y)).card = J.card :=
      card_filter_add_card_filter_not _
    have hpos : 0 < (J.filter (R j)).card := card_pos.mpr ⟨j, mem_filter.mpr ⟨hj, hrefl j⟩⟩
    obtain ⟨Z, hZ, hpair, hcard⟩ := ih _ (by omega) (J.filter (fun y => ¬ R j y)) rfl
      (fun y hy => (card_le_card (filter_subset_filter _ (filter_subset _ _))).trans
        (hD y (mem_filter.mp hy).1))
    have hjZ : j ∉ Z := fun h => (mem_filter.mp (hZ h)).2 (hrefl j)
    refine ⟨insert j Z, insert_subset hj (hZ.trans (filter_subset _ _)), ?_, ?_⟩
    · intro u hu v hv huv
      rw [mem_insert] at hu hv
      rcases hu with rfl | hu <;> rcases hv with rfl | hv
      · exact absurd rfl huv
      · exact (mem_filter.mp (hZ hv)).2
      · exact fun h => (mem_filter.mp (hZ hu)).2 (hsymm _ _ h)
      · exact hpair u hu v hv huv
    · rw [card_insert_of_notMem hjZ]
      have := hD j hj
      calc J.card = (J.filter (R j)).card + (J.filter (fun y => ¬ R j y)).card := hsplit.symm
        _ ≤ D + Z.card * D := add_le_add this hcard
        _ = (Z.card + 1) * D := by ring

section L4

open Classical

/-- The point that a tree of the given side is compared with: the last leaf for side L
(`true`), the first leaf for side R (`false`). -/
def anc (side : ℕ → Bool) (x1 xN i : ℕ) : ℕ := if side i = true then xN else x1

/-- Two leaves in the same piece of `Ta` (with respect to the last leaf) or of `Tb` (with
respect to the first leaf). -/
def Rel (Ta Tb : BT) (xN x1 j y : ℕ) : Prop := y = j ∨ Ta.trip j y xN ∨ Tb.trip j y x1

lemma exc_piece {T : BT} (hw : T.WF) (J : Finset ℕ) (j c : ℕ) :
    Exc T (J.filter (fun y => y = j ∨ T.trip j y c)) c := by
  intro y hy y' hy' hne
  rcases (mem_filter.mp hy).2 with rfl | h1 <;> rcases (mem_filter.mp hy').2 with rfl | h2
  · exact absurd rfl hne
  · exact h2
  · exact trip_symm h1
  · exact trip_R1 hw h1 h2

/-- The procedure in the proof of Lemma 4, by induction on the number of active indices
(those not in `I`). -/
lemma proc (t : ℕ → BT) (r M : ℕ) (X : Finset ℕ) (x1 xN : ℕ) (side : ℕ → Bool)
    (hw : ∀ i < r, (t i).WF) (hp : ∀ i < r, Plane (t i)) (hX : ∀ i < r, X ⊆ (t i).leaves)
    (hx1 : ∀ y ∈ X, x1 ≤ y) (hxN : ∀ y ∈ X, y ≤ xN) (hxNX : xN ∈ X) (hx1X : x1 ∈ X)
    (hM : 1 ≤ M) (hbig : (r + 1) * (2 * M) ^ (r - 1) < X.card) :
    ∀ n, ∀ J I : Finset ℕ, r - I.card = n → I ⊆ range r → I.card + 1 ≤ r → J ⊆ X →
    (∀ i < r, side i = true → Exc (t i) J x1) → (∀ i < r, side i = false → Exc (t i) J xN) →
    (∀ i ∈ I, Exc (t i) J x1 ∧ Exc (t i) J xN) →
    X.card ≤ J.card * ((r + 1) * (2 * M) ^ I.card) →
    (∃ Y ⊆ X, ∃ x, (x = x1 ∨ x = xN) ∧ X.card ≤ Y.card * ((r + 1) * (2 * M) ^ (r - 1)) ∧
      ∀ i < r, Exc (t i) Y x) ∨
    (∃ Z ⊆ X, M ≤ Z.card ∧ ∃ a < r, ∃ b < r, a ≠ b ∧ IncCh (t a) Z ∧ DecCh (t b) Z) := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro J I hn hIr hIc hJX hsA hsB hin hcard
  have hpowle : (2 * M) ^ I.card ≤ (2 * M) ^ (r - 1) := Nat.pow_le_pow_right (by omega) (by omega)
  have hcardA : X.card ≤ J.card * ((r + 1) * (2 * M) ^ (r - 1)) :=
    hcard.trans (Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ hpowle))
  by_cases hA : ∃ a < r, a ∉ I ∧ side a = true
  swap
  · have hA' : ∀ a < r, a ∉ I → side a = true → False := fun a ha h1 h2 => hA ⟨a, ha, h1, h2⟩
    refine Or.inl ⟨J, hJX, xN, Or.inr rfl, hcardA, fun i hi => ?_⟩
    cases hs : side i
    · exact hsB i hi hs
    · by_cases hiI : i ∈ I
      · exact (hin i hiI).2
      · exact (hA' i hi hiI hs).elim
  by_cases hB : ∃ b < r, b ∉ I ∧ side b = false
  swap
  · have hB' : ∀ b < r, b ∉ I → side b = false → False := fun b hb h1 h2 => hB ⟨b, hb, h1, h2⟩
    refine Or.inl ⟨J, hJX, x1, Or.inl rfl, hcardA, fun i hi => ?_⟩
    cases hs : side i
    · by_cases hiI : i ∈ I
      · exact (hin i hiI).1
      · exact (hB' i hi hiI hs).elim
    · exact hsA i hi hs
  obtain ⟨a, ha, haI, hsa⟩ := hA
  obtain ⟨b, hb, hbI, hsb⟩ := hB
  have hab : a ≠ b := fun e => by rw [e, hsb] at hsa; exact absurd hsa (by simp)
  have hI2 : I.card + 2 ≤ r := by
    have hsub : I ⊆ ((range r).erase a).erase b := fun i hi =>
      mem_erase.mpr ⟨fun e => hbI (e ▸ hi), mem_erase.mpr ⟨fun e => haI (e ▸ hi), hIr hi⟩⟩
    have := card_le_card hsub
    rw [card_erase_of_mem (mem_erase.mpr ⟨hab.symm, mem_range.mpr hb⟩),
      card_erase_of_mem (mem_range.mpr ha), card_range] at this
    omega
  by_cases hbigp : ∃ i < r, i ∉ I ∧ ∃ j ∈ J,
      J.card ≤ (J.filter (fun y => y = j ∨ (t i).trip j y (anc side x1 xN i))).card * (2 * M)
  · -- a large piece: refine
    obtain ⟨i, hi, hiI, j, _, hPc⟩ := hbigp
    obtain ⟨P, hP⟩ : ∃ P, P = J.filter (fun y => y = j ∨ (t i).trip j y (anc side x1 xN i)) :=
      ⟨_, rfl⟩
    rw [← hP] at hPc
    have hPJ : P ⊆ J := hP ▸ filter_subset _ _
    have hPexc : Exc (t i) P (anc side x1 xN i) := hP ▸ exc_piece (hw i hi) J j _
    refine ih (r - (insert i I).card) (by rw [card_insert_of_notMem hiI]; omega) P (insert i I)
      rfl (insert_subset (mem_range.mpr hi) hIr) (by rw [card_insert_of_notMem hiI]; omega)
      (hPJ.trans hJX) (fun i' hi' hs => (hsA i' hi' hs).mono hPJ)
      (fun i' hi' hs => (hsB i' hi' hs).mono hPJ) ?_ ?_
    · intro i' hi'
      rcases mem_insert.mp hi' with e | hi'
      · rw [e]
        cases hs : side i
        · refine ⟨?_, (hsB i hi hs).mono hPJ⟩
          have : anc side x1 xN i = x1 := by simp [anc, hs]
          rw [← this]; exact hPexc
        · refine ⟨(hsA i hi hs).mono hPJ, ?_⟩
          have : anc side x1 xN i = xN := by simp [anc, hs]
          rw [← this]; exact hPexc
      · exact ⟨(hin i' hi').1.mono hPJ, (hin i' hi').2.mono hPJ⟩
    · rw [card_insert_of_notMem hiI, pow_succ]
      calc X.card ≤ J.card * ((r + 1) * (2 * M) ^ I.card) := hcard
        _ ≤ (P.card * (2 * M)) * ((r + 1) * (2 * M) ^ I.card) := Nat.mul_le_mul_right _ hPc
        _ = P.card * ((r + 1) * ((2 * M) ^ I.card * (2 * M))) := by ring
  · -- all pieces of the active trees `a` and `b` are small: a chain by a greedy choice
    have hsmall : ∀ i < r, i ∉ I → ∀ j ∈ J,
        (J.filter (fun y => y = j ∨ (t i).trip j y (anc side x1 xN i))).card * (2 * M)
          < J.card := fun i hi hiI j hj => by
      by_contra hc; exact hbigp ⟨i, hi, hiI, j, hj, by omega⟩
    have hJne : J.Nonempty := by
      rcases J.eq_empty_or_nonempty with he | h
      · rw [he, card_empty, zero_mul] at hcard; omega
      · exact h
    have ancA : anc side x1 xN a = xN := by simp [anc, hsa]
    have ancB : anc side x1 xN b = x1 := by simp [anc, hsb]
    let f : ℕ → ℕ := fun j => (J.filter (Rel (t a) (t b) xN x1 j)).card
    have hfD : ∀ j ∈ J, f j * M < J.card := by
      intro j hj
      have sub : J.filter (Rel (t a) (t b) xN x1 j) ⊆
          J.filter (fun y => y = j ∨ (t a).trip j y (anc side x1 xN a)) ∪
          J.filter (fun y => y = j ∨ (t b).trip j y (anc side x1 xN b)) := by
        intro y hy
        obtain ⟨hyJ, hR⟩ := mem_filter.mp hy
        rw [ancA, ancB, mem_union, mem_filter, mem_filter]
        rcases hR with h | h | h
        · exact Or.inl ⟨hyJ, Or.inl h⟩
        · exact Or.inl ⟨hyJ, Or.inr h⟩
        · exact Or.inr ⟨hyJ, Or.inr h⟩
      have h1 := (card_le_card sub).trans (card_union_le _ _)
      have h2 := hsmall a ha haI j hj
      have h3 := hsmall b hb hbI j hj
      have h4 := Nat.mul_le_mul_right M h1
      show f j * M < J.card
      nlinarith
    obtain ⟨j0, hj0, hj0eq⟩ := exists_mem_eq_sup J hJne f
    have hD : ∀ j ∈ J, (J.filter (Rel (t a) (t b) xN x1 j)).card ≤ J.sup f :=
      fun j hj => le_sup (f := f) hj
    obtain ⟨Z, hZJ, hpair, hZc⟩ := greedy (Rel (t a) (t b) xN x1)
      (fun x y h => by
        rcases h with h | h | h
        · exact Or.inl h.symm
        · exact Or.inr (Or.inl (trip_symm h))
        · exact Or.inr (Or.inr (trip_symm h)))
      (fun x => Or.inl rfl) (J.sup f) _ J rfl hD
    have hMZ : M ≤ Z.card := by
      by_contra hc
      have h1 := hfD j0 hj0
      rw [← hj0eq] at h1
      have h2 : Z.card * J.sup f ≤ M * J.sup f := Nat.mul_le_mul_right _ (by omega)
      nlinarith
    have hZX : Z ⊆ X := hZJ.trans hJX
    have sepA : ∀ u ∈ Z, ∀ v ∈ Z, u < v → v = xN ∨ (t a).trip v xN u := by
      intro u hu v hv huv
      rcases eq_or_lt_of_le (hxN v (hZX hv)) with e | hlt
      · exact Or.inl e
      · exact Or.inr (tripL (hw a ha) (hp a ha) (hX a ha (hZX hu)) (hX a ha (hZX hv))
          (hX a ha hxNX) huv hlt (fun h => hpair u hu v hv (ne_of_lt huv) (Or.inr (Or.inl h))))
    have sepB : ∀ u ∈ Z, ∀ v ∈ Z, v < u → v = x1 ∨ (t b).trip v x1 u := by
      intro u hu v hv hvu
      rcases eq_or_lt_of_le (hx1 v (hZX hv)) with e | hlt
      · exact Or.inl e.symm
      · exact Or.inr (tripR (hw b hb) (hp b hb) (hX b hb (hZX hu)) (hX b hb (hZX hv))
          (hX b hb hx1X) hlt hvu (fun h => hpair v hv u hu (ne_of_lt hvu) (Or.inr (Or.inr h))))
    have incA : IncCh (t a) Z := ⟨fun y hy => hX a ha (hZX hy),
      fun u hu v hv w hw' hvw huv huw => by
        rcases sepA u hu v hv huv with e | h1 <;> rcases sepA u hu w hw' huw with e' | h2
        · exact absurd (e.trans e'.symm) hvw
        · rw [e]; exact trip_symm h2
        · rw [e']; exact h1
        · exact trip_R1 (hw a ha) (trip_symm h1) (trip_symm h2)⟩
    have decB : DecCh (t b) Z := ⟨fun y hy => hX b hb (hZX hy),
      fun u hu v hv w hw' hvw hvu hwu => by
        rcases sepB u hu v hv hvu with e | h1 <;> rcases sepB u hu w hw' hwu with e' | h2
        · exact absurd (e.trans e'.symm) hvw
        · rw [e]; exact trip_symm h2
        · rw [e']; exact h1
        · exact trip_R1 (hw b hb) (trip_symm h1) (trip_symm h2)⟩
    exact Or.inr ⟨Z, hZX, hMZ, a, ha, b, hb, hab, incA, decB⟩

/-- **Lemma 4.** Let `r ≥ 1`, `M ≥ 1`, let `t 0, …, t (r-1)` be plane trees containing the set
`X` of leaves, and let `|X| > Λ = (r + 1)(2M)^(r-1)`. Then (A) there are `Y ⊆ X` with
`|X| ≤ |Y| Λ` and the first or the last leaf `x` of `X`, not in `Y`, which lies outside the
clade spanned by `Y` in every `t i`; or (B) there are `Z ⊆ X` with `|Z| ≥ M` and `a ≠ b` such
that all triples of `Z` have type L in `t a` and type R in `t b`. -/
theorem lemma4 (t : ℕ → BT) (r M : ℕ) (X : Finset ℕ) (hr : 1 ≤ r) (hM : 1 ≤ M)
    (hw : ∀ i < r, (t i).WF) (hp : ∀ i < r, Plane (t i)) (hX : ∀ i < r, X ⊆ (t i).leaves)
    (hbig : (r + 1) * (2 * M) ^ (r - 1) < X.card) :
    (∃ Y ⊆ X, ∃ x ∈ X, ((∀ y ∈ X, x ≤ y) ∨ (∀ y ∈ X, y ≤ x)) ∧ x ∉ Y ∧
      X.card ≤ Y.card * ((r + 1) * (2 * M) ^ (r - 1)) ∧ ∀ i < r, Exc (t i) Y x) ∨
    (∃ Z ⊆ X, M ≤ Z.card ∧ ∃ a < r, ∃ b < r, a ≠ b ∧ IncCh (t a) Z ∧ DecCh (t b) Z) := by
  have hXne : X.Nonempty := card_pos.mp (by omega)
  obtain ⟨x1, hx1X, hx1⟩ := exists_min_image X id hXne
  obtain ⟨xN, hxNX, hxN⟩ := exists_max_image X id hXne
  have hpow1 : 1 ≤ (2 * M) ^ (r - 1) := Nat.one_le_pow _ _ (by omega)
  have hX2 : 2 ≤ X.card := by
    have := Nat.mul_le_mul (show 2 ≤ r + 1 by omega) hpow1
    omega
  have hc : ∀ i, ∃ p, i < r →
      (∀ x0 ∈ X, ∀ y ∈ X, ∀ y' ∈ X, x0 ≤ p → p < y → p < y' → y ≠ y' → (t i).trip y y' x0) ∧
      (∀ x0 ∈ X, ∀ y ∈ X, ∀ y' ∈ X, p < x0 → y ≤ p → y' ≤ p → y ≠ y' → (t i).trip y y' x0) ∧
      x1 ≤ p ∧ p < xN := by
    intro i
    by_cases hi : i < r
    · obtain ⟨p, h1, h2, h3⟩ := setcut (hw i hi) (hp i hi) (hX i hi)
      obtain ⟨⟨u, hu, hup⟩, ⟨v, hv, hpv⟩⟩ := h3 hX2
      exact ⟨p, fun _ => ⟨h1, h2, le_trans (hx1 u hu) hup, lt_of_lt_of_le hpv (hxN v hv)⟩⟩
    · exact ⟨0, fun h => absurd h hi⟩
  choose p hp' using hc
  let A : ℕ → Finset ℕ := fun z => (range r).filter (fun i => p i < z)
  have Amono : ∀ {a b : ℕ}, a ≤ b → A a ⊆ A b := fun hab i hi => by
    simp only [A, mem_filter] at hi ⊢; exact ⟨hi.1, by omega⟩
  have key : ∀ {z z0 : ℕ}, (A z).card = (A z0).card → ∀ i < r, (p i < z ↔ p i < z0) := by
    intro z z0 hc i hi
    have mem : ∀ x, i ∈ A x ↔ p i < x := fun x => by simp [A, hi]
    rcases le_total z z0 with h | h
    · rw [← mem, ← mem, eq_of_subset_of_card_le (Amono h) hc.ge]
    · rw [← mem, ← mem, eq_of_subset_of_card_le (Amono h) hc.le]
  have hAle : ∀ z, (A z).card < r + 1 := fun z => by
    have : (A z).card ≤ (range r).card := card_le_card (filter_subset _ _)
    rw [card_range] at this; omega
  obtain ⟨k, _, hkmax⟩ := exists_max_image (range (r + 1))
    (fun k => (X.filter (fun z => (A z).card = k)).card) ⟨0, by simp⟩
  have hXk : X.card ≤ (r + 1) * (X.filter (fun z => (A z).card = k)).card := by
    calc X.card = ∑ k ∈ range (r + 1), (X.filter (fun z => (A z).card = k)).card :=
          card_eq_sum_card_fiberwise (fun z _ => mem_range.mpr (hAle z))
      _ ≤ (range (r + 1)).card • (X.filter (fun z => (A z).card = k)).card :=
          sum_le_card_nsmul _ _ _ hkmax
      _ = _ := by rw [card_range, smul_eq_mul]
  obtain ⟨J0, hJ0⟩ : ∃ J0, J0 = X.filter (fun z => (A z).card = k) := ⟨_, rfl⟩
  rw [← hJ0] at hXk
  have hJ0X : J0 ⊆ X := hJ0 ▸ filter_subset _ _
  have hJ0ne : J0.Nonempty := card_pos.mp (by
    rcases Nat.eq_zero_or_pos J0.card with h | h
    · rw [h] at hXk; omega
    · exact h)
  obtain ⟨y0, hy0⟩ := hJ0ne
  have same : ∀ z ∈ J0, ∀ i < r, (p i < z ↔ p i < y0) := fun z hz i hi => by
    rw [hJ0] at hz hy0
    exact key ((mem_filter.mp hz).2.trans (mem_filter.mp hy0).2.symm) i hi
  let side : ℕ → Bool := fun i => decide (p i < y0)
  have hsA : ∀ i < r, side i = true → Exc (t i) J0 x1 := by
    intro i hi hs y hy y' hy' hne
    have hlt : p i < y0 := by simpa [side] using hs
    exact (hp' i hi).1 x1 hx1X y (hJ0X hy) y' (hJ0X hy') (hp' i hi).2.2.1
      ((same y hy i hi).mpr hlt) ((same y' hy' i hi).mpr hlt) hne
  have hsB : ∀ i < r, side i = false → Exc (t i) J0 xN := by
    intro i hi hs y hy y' hy' hne
    have hlt : ¬ p i < y0 := by simpa [side] using hs
    exact (hp' i hi).2.1 xN hxNX y (hJ0X hy) y' (hJ0X hy') (hp' i hi).2.2.2
      (not_lt.mp fun h => hlt ((same y hy i hi).mp h))
      (not_lt.mp fun h => hlt ((same y' hy' i hi).mp h)) hne
  rcases proc t r M X x1 xN side hw hp hX hx1 hxN hxNX hx1X hM hbig r J0 ∅ (by simp)
      (empty_subset _) (by simp; omega) hJ0X hsA hsB (by simp)
      (by rw [card_empty, pow_zero, mul_one, mul_comm]; exact hXk) with
    ⟨Y, hYX, x, hx, hYc, hexc⟩ | hB
  · left
    have hY2 : 2 ≤ Y.card := by
      by_contra hc
      have : Y.card * ((r + 1) * (2 * M) ^ (r - 1)) ≤ 1 * ((r + 1) * (2 * M) ^ (r - 1)) :=
        Nat.mul_le_mul_right _ (by omega)
      omega
    have hxY : x ∉ Y := by
      intro hxY
      obtain ⟨u, hu, v, hv, huv⟩ := (one_lt_card (s := Y)).mp (by omega)
      obtain ⟨y, hy, hyx⟩ : ∃ y ∈ Y, y ≠ x := by
        by_cases h : u = x
        · exact ⟨v, hv, fun e => huv (h.trans e.symm)⟩
        · exact ⟨u, hu, h⟩
      exact trip_ne3 (hw 0 (by omega)) (hexc 0 (by omega) x hxY y hy (Ne.symm hyx)) rfl
    rcases hx with rfl | rfl
    · exact ⟨Y, hYX, x, hx1X, Or.inl hx1, hxY, hYc, hexc⟩
    · exact ⟨Y, hYX, x, hxNX, Or.inr hxN, hxY, hYc, hexc⟩
  · exact Or.inr hB

end L4

end S052

end OneCat


/-! ### Proposition 5 (with a threshold in natural numbers) -/

open Finset

namespace OneCat

namespace S052

open BT

/-- On a chain of type L the tree is the caterpillar of the order: they agree. -/
lemma agreeT_of_inc {T : BT} (hw : T.WF) {S : Finset ℕ} (h : IncCh T S) : AgreeT T S :=
  (agreeT_iff hw h.1).mpr (agree_of_agS hw fun a ha b hb c hc d hd h1 h2 h3 =>
    Or.inr ⟨h.2 a ha c hc d hd (by omega) (by omega) (by omega),
      h.2 b hb c hc d hd (by omega) (by omega) (by omega)⟩)

/-- On a chain of type R the tree is the caterpillar of the order: they agree. -/
lemma agreeT_of_dec {T : BT} (hw : T.WF) {S : Finset ℕ} (h : DecCh T S) : AgreeT T S :=
  (agreeT_iff hw h.1).mpr (agree_of_agS hw fun a ha b hb c hc d hd h1 h2 h3 =>
    Or.inl ⟨h.2 c hc a ha b hb (by omega) (by omega) (by omega),
      h.2 d hd a ha b hb (by omega) (by omega) (by omega)⟩)

/-- The iteration in the proof of Proposition 5: Lemma 4 is applied at most `2m` times, as
long as (A) holds. `step` is Lemma 4 for the trees with indices in `Ix`, where (B) has already
been turned into an agreement set. -/
lemma iter (t : ℕ → BT) (Ix : Finset ℕ) (X : Finset ℕ) (Λ m : ℕ) (hΛ : 1 ≤ Λ)
    (hw : ∀ i ∈ Ix, (t i).WF) (hX : ∀ i ∈ Ix, X ⊆ (t i).leaves)
    (step : ∀ X' ⊆ X, Λ < X'.card → (∃ S ⊆ X', S.card = m ∧ ∀ i ∈ Ix, AgreeT (t i) S) ∨
      ∃ Y ⊆ X', ∃ x ∈ X', ((∀ y ∈ X', x ≤ y) ∨ (∀ y ∈ X', y ≤ x)) ∧ x ∉ Y ∧
        X'.card ≤ Y.card * Λ ∧ ∀ i ∈ Ix, Exc (t i) Y x)
    (hXc : Λ ^ (2 * m) < X.card) : ∃ S ⊆ X, S.card = m ∧ ∀ i ∈ Ix, AgreeT (t i) S := by
  have claim : ∀ j ≤ 2 * m, (∃ S ⊆ X, S.card = m ∧ ∀ i ∈ Ix, AgreeT (t i) S) ∨
      ∃ L R X' : Finset ℕ, L ⊆ X ∧ R ⊆ X ∧ X' ⊆ X ∧ L.card + R.card = j ∧
        Λ ^ (2 * m - j) < X'.card ∧
        (∀ u ∈ L, (∀ v ∈ X', u < v) ∧ ∀ v ∈ L ∪ X', ∀ w ∈ L ∪ X', v ≠ w → u < v → u < w →
          ∀ i ∈ Ix, (t i).trip v w u) ∧
        (∀ u ∈ R, (∀ v ∈ X', v < u) ∧ ∀ v ∈ R ∪ X', ∀ w ∈ R ∪ X', v ≠ w → v < u → w < u →
          ∀ i ∈ Ix, (t i).trip v w u) := by
    intro j
    induction j with
    | zero =>
      intro _
      exact Or.inr ⟨∅, ∅, X, empty_subset _, empty_subset _, subset_rfl, by simp,
        by simpa using hXc, by simp, by simp⟩
    | succ j ihj =>
      intro hj
      rcases ihj (by omega) with hS | ⟨L, R, X', hL, hR, hX', hcard, hsize, sL, sR⟩
      · exact Or.inl hS
      have hpow : Λ ^ (2 * m - j) = Λ * Λ ^ (2 * m - (j + 1)) := by
        rw [← pow_succ']; congr 1; omega
      have hpos : 1 ≤ Λ ^ (2 * m - (j + 1)) := Nat.one_le_pow _ _ hΛ
      have hΛX' : Λ < X'.card := by
        have : Λ * 1 ≤ Λ * Λ ^ (2 * m - (j + 1)) := Nat.mul_le_mul_left _ hpos
        rw [← hpow] at this; omega
      rcases step X' hX' hΛX' with ⟨S, hS1, hS2, hS3⟩ | ⟨Y, hYX', x, hx, hext, hxY, hYc, hexc⟩
      · exact Or.inl ⟨S, hS1.trans hX', hS2, hS3⟩
      right
      have hYsize : Λ ^ (2 * m - (j + 1)) < Y.card := by
        by_contra hc
        have : Y.card * Λ ≤ Λ ^ (2 * m - (j + 1)) * Λ := Nat.mul_le_mul_right _ (by omega)
        rw [hpow] at hsize
        nlinarith
      have subL : ∀ {A : Finset ℕ}, A ∪ Y ⊆ A ∪ X' := fun {A} =>
        union_subset_union (subset_refl A) hYX'
      rcases hext with hmin | hmax
      · -- the first leaf `x` joins `L`
        have hxL : x ∉ L := fun h => lt_irrefl x ((sL x h).1 x hx)
        refine ⟨insert x L, R, Y, insert_subset (hX' hx) hL, hR, hYX'.trans hX', ?_, hYsize,
          ?_, ?_⟩
        · rw [card_insert_of_notMem hxL]; omega
        · intro u hu
          rcases mem_insert.mp hu with e | hu
          · rw [e]
            refine ⟨fun v hv => lt_of_le_of_ne (hmin v (hYX' hv)) (fun e' => hxY (e' ▸ hv)), ?_⟩
            have inY : ∀ v ∈ insert x L ∪ Y, x < v → v ∈ Y := fun v hv hxv => by
              rcases mem_union.mp hv with hv | hv
              · rcases mem_insert.mp hv with e' | hv
                · omega
                · exact absurd ((sL v hv).1 x hx) (by omega)
              · exact hv
            intro v hv w hw' hvw hxv hxw i hi
            exact hexc i hi v (inY v hv hxv) w (inY w hw' hxw) hvw
          · refine ⟨fun v hv => (sL u hu).1 v (hYX' hv), ?_⟩
            have inLX : ∀ v ∈ insert x L ∪ Y, v ∈ L ∪ X' := fun v hv => by
              rcases mem_union.mp hv with hv | hv
              · rcases mem_insert.mp hv with e' | hv
                · rw [e']; exact mem_union_right _ hx
                · exact mem_union_left _ hv
              · exact mem_union_right _ (hYX' hv)
            intro v hv w hw' hvw huv huw i hi
            exact (sL u hu).2 v (inLX v hv) w (inLX w hw') hvw huv huw i hi
        · intro u hu
          exact ⟨fun v hv => (sR u hu).1 v (hYX' hv), fun v hv w hw' hvw hvu hwu i hi =>
            (sR u hu).2 v (subL hv) w (subL hw') hvw hvu hwu i hi⟩
      · -- the last leaf `x` joins `R`
        have hxR : x ∉ R := fun h => lt_irrefl x ((sR x h).1 x hx)
        refine ⟨L, insert x R, Y, hL, insert_subset (hX' hx) hR, hYX'.trans hX', ?_, hYsize,
          ?_, ?_⟩
        · rw [card_insert_of_notMem hxR]; omega
        · intro u hu
          exact ⟨fun v hv => (sL u hu).1 v (hYX' hv), fun v hv w hw' hvw huv huw i hi =>
            (sL u hu).2 v (subL hv) w (subL hw') hvw huv huw i hi⟩
        · intro u hu
          rcases mem_insert.mp hu with e | hu
          · rw [e]
            refine ⟨fun v hv => lt_of_le_of_ne (hmax v (hYX' hv)) (fun e' => hxY (e' ▸ hv)), ?_⟩
            have inY : ∀ v ∈ insert x R ∪ Y, v < x → v ∈ Y := fun v hv hvx => by
              rcases mem_union.mp hv with hv | hv
              · rcases mem_insert.mp hv with e' | hv
                · omega
                · exact absurd ((sR v hv).1 x hx) (by omega)
              · exact hv
            intro v hv w hw' hvw hvx hwx i hi
            exact hexc i hi v (inY v hv hvx) w (inY w hw' hwx) hvw
          · refine ⟨fun v hv => (sR u hu).1 v (hYX' hv), ?_⟩
            have inRX : ∀ v ∈ insert x R ∪ Y, v ∈ R ∪ X' := fun v hv => by
              rcases mem_union.mp hv with hv | hv
              · rcases mem_insert.mp hv with e' | hv
                · rw [e']; exact mem_union_right _ hx
                · exact mem_union_left _ hv
              · exact mem_union_right _ (hYX' hv)
            intro v hv w hw' hvw hvu hwu i hi
            exact (sR u hu).2 v (inRX v hv) w (inRX w hw') hvw hvu hwu i hi
  rcases claim (2 * m) le_rfl with hS | ⟨L, R, X', hL, hR, _, hcard, _, sL, sR⟩
  · exact hS
  by_cases hLm : m ≤ L.card
  · obtain ⟨S, hSL, hSc⟩ := exists_subset_card_eq hLm
    refine ⟨S, hSL.trans hL, hSc, fun i hi => agreeT_of_inc (hw i hi) ?_⟩
    exact ⟨hSL.trans (hL.trans (hX i hi)), fun u hu v hv w hw' hvw huv huw =>
      (sL u (hSL hu)).2 v (mem_union_left _ (hSL hv)) w (mem_union_left _ (hSL hw')) hvw huv
        huw i hi⟩
  · obtain ⟨S, hSR, hSc⟩ := exists_subset_card_eq (show m ≤ R.card by omega)
    refine ⟨S, hSR.trans hR, hSc, fun i hi => agreeT_of_dec (hw i hi) ?_⟩
    exact ⟨hSR.trans (hR.trans (hX i hi)), fun u hu v hv w hw' hvw hvu hwu =>
      (sR u (hSR hu)).2 v (mem_union_left _ (hSR hv)) w (mem_union_left _ (hSR hw')) hvw hvu
        hwu i hi⟩

/-- The threshold of Proposition 5 in natural numbers: `Bn m 0 = m`, and for `r ≥ 1`
`Bn m r = Λ^(2m)` with `Λ = (r + 1)(2M)^(r-1)`, where `M = 1` for `r = 1` and
`M = Bn m (r - 2) + 1` for `r ≥ 2`. -/
def Bn (m : ℕ) : ℕ → ℕ
  | 0 => m
  | 1 => ((1 + 1) * (2 * 1) ^ (1 - 1)) ^ (2 * m)
  | r + 2 => ((r + 2 + 1) * (2 * (Bn m r + 1)) ^ (r + 2 - 1)) ^ (2 * m)

/-- The number `M` in the proof of Proposition 5. -/
def Mv (m : ℕ) : ℕ → ℕ
  | 0 => 1
  | 1 => 1
  | r + 2 => Bn m r + 1

lemma Mv_pos (m r : ℕ) : 1 ≤ Mv m r := by
  match r with
  | 0 => exact le_rfl
  | 1 => exact le_rfl
  | r + 2 => exact Nat.le_add_left _ _

lemma Bn_eq {m r : ℕ} (hr : 1 ≤ r) : Bn m r = ((r + 1) * (2 * Mv m r) ^ (r - 1)) ^ (2 * m) := by
  match r, hr with
  | 1, _ => rfl
  | r + 2, _ => rfl

lemma Mv_eq {m r : ℕ} (hr : 2 ≤ r) : Mv m r = Bn m (r - 2) + 1 := by
  match r, hr with
  | r + 2, _ => rfl

/-- **Proposition 5** (threshold in natural numbers). Let `t i`, `i ∈ Ix`, be `r` plane trees
containing the set `X` of leaves. If `|X| > Bn m r`, then the caterpillar of the order of `ℕ`
and the trees `t i` agree on a set of `m` leaves of `X`. -/
theorem prop5nat : ∀ r m (t : ℕ → BT) (Ix : Finset ℕ), Ix.card = r → (∀ i ∈ Ix, (t i).WF) →
    (∀ i ∈ Ix, Plane (t i)) → ∀ X : Finset ℕ, (∀ i ∈ Ix, X ⊆ (t i).leaves) →
    Bn m r < X.card → ∃ S ⊆ X, S.card = m ∧ ∀ i ∈ Ix, AgreeT (t i) S := by
  intro r
  induction r using Nat.strong_induction_on with
  | _ r ih =>
  intro m t Ix hIx hw hp X hX hXc
  rcases Nat.eq_zero_or_pos r with h0 | hr
  · subst h0
    have hI : Ix = ∅ := card_eq_zero.mp hIx
    obtain ⟨S, hS, hSc⟩ := exists_subset_card_eq (show m ≤ X.card by simp only [Bn] at hXc; omega)
    exact ⟨S, hS, hSc, by simp [hI]⟩
  · have hBn := Bn_eq (m := m) hr
    have hpow1 : 1 ≤ (2 * Mv m r) ^ (r - 1) := Nat.one_le_pow _ _ (by have := Mv_pos m r; omega)
    have hΛ : 1 ≤ (r + 1) * (2 * Mv m r) ^ (r - 1) := by
      have := Nat.mul_le_mul (show 1 ≤ r + 1 by omega) hpow1; omega
    refine iter t Ix X _ m hΛ hw hX ?_ (hBn ▸ hXc)
    intro X' hX'X hX'c
    let e : ℕ → ℕ := fun i => if h : i < r then Ix.orderEmbOfFin hIx ⟨i, h⟩ else 0
    have he : ∀ i < r, e i ∈ Ix := fun i hi => by
      simp only [e, dif_pos hi]; exact orderEmbOfFin_mem _ _ _
    have he_inj : ∀ i < r, ∀ j < r, e i = e j → i = j := fun i hi j hj h => by
      simp only [e, dif_pos hi, dif_pos hj] at h
      exact congrArg Fin.val ((Ix.orderEmbOfFin hIx).injective h)
    have he_surj : ∀ j ∈ Ix, ∃ i < r, e i = j := fun j hj => by
      have : j ∈ Set.range (Ix.orderEmbOfFin hIx) := by rw [range_orderEmbOfFin]; exact hj
      obtain ⟨⟨i, hi⟩, h⟩ := this
      exact ⟨i, hi, by simp only [e, dif_pos hi]; exact h⟩
    rcases lemma4 (fun i => t (e i)) r (Mv m r) X' hr (Mv_pos m r) (fun i hi => hw _ (he i hi))
        (fun i hi => hp _ (he i hi)) (fun i hi => hX'X.trans (hX _ (he i hi))) hX'c with
      ⟨Y, hYX, x, hx, hext, hxY, hYc, hexc⟩ | ⟨Z, hZX, hMZ, a, ha, b, hb, hab, hinc, hdec⟩
    · right
      exact ⟨Y, hYX, x, hx, hext, hxY, hYc, fun j hj => by
        obtain ⟨i, hi, hij⟩ := he_surj j hj
        rw [← hij]; exact hexc i hi⟩
    · left
      have hr2 : 2 ≤ r := by omega
      have hne : e a ≠ e b := fun h => hab (he_inj a ha b hb h)
      have hcard : ((Ix.erase (e a)).erase (e b)).card = r - 2 := by
        rw [card_erase_of_mem (mem_erase.mpr ⟨hne.symm, he b hb⟩), card_erase_of_mem (he a ha),
          hIx]; omega
      have mem' : ∀ {i}, i ∈ (Ix.erase (e a)).erase (e b) → i ∈ Ix := fun hi =>
        mem_of_mem_erase (mem_of_mem_erase hi)
      have hZc : Bn m (r - 2) < Z.card := by rw [Mv_eq hr2] at hMZ; omega
      obtain ⟨S, hSZ, hSc, hSag⟩ := ih (r - 2) (by omega) m t _ hcard (fun i hi => hw i (mem' hi))
        (fun i hi => hp i (mem' hi)) Z (fun i hi => hZX.trans (hX'X.trans (hX i (mem' hi)))) hZc
      refine ⟨S, hSZ.trans hZX, hSc, fun j hj => ?_⟩
      by_cases hja : j = e a
      · rw [hja]; exact agreeT_of_inc (hw _ (he a ha)) (hinc.mono hSZ)
      by_cases hjb : j = e b
      · rw [hjb]; exact agreeT_of_dec (hw _ (he b hb)) (hdec.mono hSZ)
      exact hSag j (mem_erase.mpr ⟨hjb, mem_erase.mpr ⟨hja, hj⟩⟩)

/-- Proposition 5 for the trees `t 0, …, t (r - 1)`. -/
theorem prop5nat' (t : ℕ → BT) (r m : ℕ) (hw : ∀ i < r, (t i).WF) (hp : ∀ i < r, Plane (t i))
    (X : Finset ℕ) (hX : ∀ i < r, X ⊆ (t i).leaves) (hXc : Bn m r < X.card) :
    ∃ S ⊆ X, S.card = m ∧ ∀ i < r, AgreeT (t i) S := by
  obtain ⟨S, hS, hSc, hag⟩ := prop5nat r m t (range r) (card_range r)
    (fun i hi => hw i (mem_range.mp hi)) (fun i hi => hp i (mem_range.mp hi)) X
    (fun i hi => hX i (mem_range.mp hi)) hXc
  exact ⟨S, hS, hSc, fun i hi => hag i (mem_range.mpr hi)⟩

end S052

end OneCat


/-! ### Proposition 5 with the numbers `a_r(m)` of the report -/

open Finset

namespace OneCat

namespace S052

/-- The numbers `a_r(m)` of Theorem 3: `a_0 = log m`, `a_1 = 2m`,
`a_r = 2m((r - 1)(a_(r-2) + 2) + log(r + 1))`, logarithms to base 2. -/
noncomputable def ar (m : ℕ) : ℕ → ℝ
  | 0 => Real.logb 2 m
  | 1 => 2 * m
  | r + 2 => 2 * m * (((r : ℝ) + 1) * (ar m r + 2) + Real.logb 2 ((r : ℝ) + 3))

lemma ar_succ_succ (m r : ℕ) :
    ar m (r + 2) = 2 * m * (((r : ℝ) + 1) * (ar m r + 2) + Real.logb 2 ((r : ℝ) + 3)) := rfl

lemma ar_nonneg {m : ℕ} (hm : 1 ≤ m) : ∀ r, 0 ≤ ar m r
  | 0 => Real.logb_nonneg one_lt_two (by exact_mod_cast hm)
  | 1 => by simp only [ar]; positivity
  | r + 2 => by
    rw [ar_succ_succ]
    have := ar_nonneg hm r
    have : 0 ≤ Real.logb 2 ((r : ℝ) + 3) := Real.logb_nonneg one_lt_two (by linarith [r.cast_nonneg (α := ℝ)])
    positivity

/-- The threshold in natural numbers is at most `2 ^ a_r(m)`. -/
lemma Bn_le {m : ℕ} (hm : 1 ≤ m) : ∀ r, (Bn m r : ℝ) ≤ (2 : ℝ) ^ ar m r
  | 0 => by
    simp only [Bn, ar]
    rw [Real.rpow_logb two_pos (by norm_num) (by exact_mod_cast hm)]
  | 1 => by
    simp only [Bn, ar]
    rw [show (2 : ℝ) * m = ((2 * m : ℕ) : ℝ) by push_cast; ring, Real.rpow_natCast]
    push_cast; norm_num
  | r + 2 => by
    have ih := Bn_le hm r
    have ha := ar_nonneg hm r
    set a := ar m r
    have hB : Bn m (r + 2) = ((r + 3) * (2 * (Bn m r + 1)) ^ (r + 1)) ^ (2 * m) := rfl
    rw [hB, ar_succ_succ]
    push_cast
    have h1 : (1 : ℝ) ≤ 2 ^ a := Real.one_le_rpow (by norm_num) ha
    have h2 : 2 * ((Bn m r : ℝ) + 1) ≤ (2 : ℝ) ^ (a + 2) := by
      rw [Real.rpow_add two_pos, show (2 : ℝ) ^ (2 : ℝ) = 4 by norm_num]
      nlinarith
    have h3 : (2 * ((Bn m r : ℝ) + 1)) ^ (r + 1) ≤ (2 : ℝ) ^ ((a + 2) * ((r : ℝ) + 1)) := by
      rw [Real.rpow_mul (by norm_num), show ((r : ℝ) + 1) = ((r + 1 : ℕ) : ℝ) by push_cast; ring,
        Real.rpow_natCast]
      exact pow_le_pow_left₀ (by positivity) h2 _
    have h4 : ((r : ℝ) + 3) = (2 : ℝ) ^ Real.logb 2 ((r : ℝ) + 3) :=
      (Real.rpow_logb two_pos (by norm_num) (by positivity)).symm
    have h5 : ((r : ℝ) + 3) * (2 * ((Bn m r : ℝ) + 1)) ^ (r + 1) ≤
        (2 : ℝ) ^ (((r : ℝ) + 1) * (a + 2) + Real.logb 2 ((r : ℝ) + 3)) := by
      rw [Real.rpow_add two_pos, mul_comm ((r : ℝ) + 1) (a + 2)]
      calc ((r : ℝ) + 3) * (2 * ((Bn m r : ℝ) + 1)) ^ (r + 1)
          ≤ ((r : ℝ) + 3) * (2 : ℝ) ^ ((a + 2) * ((r : ℝ) + 1)) :=
            mul_le_mul_of_nonneg_left h3 (by positivity)
        _ = _ := by rw [mul_comm, ← h4]
    have h6 := pow_le_pow_left₀ (by positivity) h5 (2 * m)
    calc (((r : ℝ) + 3) * (2 * ((Bn m r : ℝ) + 1)) ^ (r + 1)) ^ (2 * m)
        ≤ ((2 : ℝ) ^ (((r : ℝ) + 1) * (a + 2) + Real.logb 2 ((r : ℝ) + 3))) ^ (2 * m) := h6
      _ = (2 : ℝ) ^ (2 * (m : ℝ) * (((r : ℝ) + 1) * (a + 2) + Real.logb 2 ((r : ℝ) + 3))) := by
        rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]
        congr 1; push_cast; ring

/-- **Proposition 5.** Let `r ≥ 0` and `m ≥ 2`, and let `t 0, …, t (r - 1)` be plane trees
containing a set `X` of `N` leaves. If `log N > a_r(m)`, then the caterpillar of the order of
`ℕ` and the `r` trees agree, as unrooted trees, on a set of `m` leaves of `X`. -/
theorem prop5 (t : ℕ → BT) (r m : ℕ) (hm : 2 ≤ m) (hw : ∀ i < r, (t i).WF)
    (hp : ∀ i < r, Plane (t i)) (X : Finset ℕ) (hX : ∀ i < r, X ⊆ (t i).leaves)
    (hlog : ar m r < Real.logb 2 X.card) : ∃ S ⊆ X, S.card = m ∧ ∀ i < r, AgreeT (t i) S := by
  refine prop5nat' t r m hw hp X hX ?_
  have hpos : 0 < X.card := by
    rcases Nat.eq_zero_or_pos X.card with h | h
    · rw [h, Nat.cast_zero, Real.logb_zero] at hlog
      exact absurd hlog (not_lt.mpr (ar_nonneg (by omega) r))
    · exact h
  have h1 := Bn_le (by omega : 1 ≤ m) r
  have h2 : (2 : ℝ) ^ ar m r < (X.card : ℝ) := by
    rw [← Real.rpow_logb two_pos (by norm_num) (by exact_mod_cast hpos : (0 : ℝ) < X.card)]
    exact (Real.rpow_lt_rpow_left_iff one_lt_two).mpr hlog
  exact_mod_cast h1.trans_lt h2

end S052

end OneCat

/-! ## The Erdős–Szekeres theorem, copied from Mathlib

The section below, between `section ErdosSzekeres` and `end ErdosSzekeres`, is the file
`Archive/Wiedijk100Theorems/AscendingDescendingSequences.lean` of Mathlib at commit
`0df444a360eaa60ab8c11dca51a86af692955474`, copied without change except that its `import` lines
were moved to the top of this file. The Archive of Mathlib is not compiled into the Mathlib
library, so the theorem cannot be imported. The file is Copyright (c) 2020 Bhavik Mehta and is
released under the Apache 2.0 license (see the copyright notice at the start of the section and
the file `LICENSE` of Mathlib). The rest of this file uses only the theorem
`Theorems100.erdos_szekeres`. -/

section ErdosSzekeres

/-
Copyright (c) 2020 Bhavik Mehta. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Bhavik Mehta
-/

/-!
# Erdős–Szekeres theorem

This file proves Theorem 73 from the [100 Theorems List](https://www.cs.ru.nl/~freek/100/), also
known as the Erdős–Szekeres theorem: given a sequence of more than `r * s` distinct
values, there is an increasing sequence of length longer than `r` or a decreasing sequence of length
longer than `s`.

We use the proof outlined at
https://en.wikipedia.org/wiki/Erdos-Szekeres_theorem#Pigeonhole_principle.

## Tags

sequences, increasing, decreasing, Ramsey, Erdos-Szekeres, Erdős–Szekeres, Erdős-Szekeres
-/

open Function Finset

namespace Theorems100

variable {α β : Type*} [Fintype α] [LinearOrder α] [LinearOrder β] {f : α → β} {i : α}

/-- The possible lengths of an increasing sequence which ends at `i`. -/
private noncomputable def incSequencesTo (f : α → β) (i : α) : Finset ℕ :=
  open scoped Classical in
  image card {t : Finset α | IsGreatest t i ∧ StrictMonoOn f t}

/-- The possible lengths of a decreasing sequence which ends at `i`. -/
private noncomputable def decSequencesTo (f : α → β) (i : α) : Finset ℕ :=
  open scoped Classical in
  image card {t : Finset α | IsGreatest t i ∧ StrictAntiOn f t}

/-- The singleton sequence is increasing, so 1 is a possible length. -/
private lemma one_mem_incSequencesTo : 1 ∈ incSequencesTo f i := mem_image.2 ⟨{i}, by simp⟩
/-- The singleton sequence is decreasing, so 1 is a possible length. -/
private lemma one_mem_decSequencesTo : 1 ∈ decSequencesTo f i := one_mem_incSequencesTo (β := βᵒᵈ)

/-- The singleton sequence is increasing, so the set of lengths is nonempty. -/
private lemma incSequencesTo_nonempty : (incSequencesTo f i).Nonempty := ⟨1, one_mem_incSequencesTo⟩
/-- The singleton sequence is decreasing, so the set of lengths is nonempty. -/
private lemma decSequencesTo_nonempty : (decSequencesTo f i).Nonempty := ⟨1, one_mem_decSequencesTo⟩

/-- The maximum length of an increasing sequence which ends at `i`. -/
private noncomputable def maxIncSequencesTo (f : α → β) (i : α) : ℕ :=
  max' (incSequencesTo f i) incSequencesTo_nonempty

/-- The maximum length of a decreasing sequence which ends at `i`. -/
private noncomputable def maxDecSequencesTo (f : α → β) (i : α) : ℕ :=
  max' (decSequencesTo f i) decSequencesTo_nonempty

private lemma one_le_maxIncSequencesTo : 1 ≤ maxIncSequencesTo f i :=
  le_max' _ _ one_mem_incSequencesTo
private lemma one_le_maxDecSequencesTo : 1 ≤ maxDecSequencesTo f i :=
  le_max' _ _ one_mem_decSequencesTo

private lemma maxIncSequencesTo_mem : maxIncSequencesTo f i ∈ incSequencesTo f i :=
  max'_mem _ incSequencesTo_nonempty
private lemma maxDecSequencesTo_mem : maxDecSequencesTo f i ∈ decSequencesTo f i :=
  max'_mem _ decSequencesTo_nonempty

/--
We will want to show that if `i ≠ j`, then the pairs
`(maxIncSequencesTo f i, maxDecSequencesTo f i)` and
`(maxIncSequencesTo f j, maxDecSequencesTo f j)` are different.
To this end, we will assume wlog that `i < j`, and show that if `f i < f j`,
then `maxIncSequencesTo f i < maxIncSequencesTo f j`, and later dualise to prove that if `f j < f i`
then `maxDecSequencesTo f i < maxDecSequencesTo f j`.
-/
private lemma maxIncSequencesTo_lt {i j : α} (hij : i < j) (hfij : f i < f j) :
    maxIncSequencesTo f i < maxIncSequencesTo f j := by
  rw [Nat.lt_iff_add_one_le]
  refine le_max' _ _ ?_
  have : maxIncSequencesTo f i ∈ incSequencesTo f i := max'_mem _ incSequencesTo_nonempty
  simp only [incSequencesTo, mem_image, mem_filter, mem_univ, true_and, and_assoc] at this
  obtain ⟨t, hti, ht₁, ht₂⟩ := this
  simp only [incSequencesTo, mem_image, mem_filter, mem_univ, true_and, and_assoc]
  have : ∀ x ∈ t, x < j := by
    intro x hx
    exact (hti.2 hx).trans_lt hij
  refine ⟨insert j t, ?_, ?_, ?_⟩
  next =>
    convert hti.insert j
    next => simp
    next => rw [max_eq_left hij.le]
  next =>
    simp only [coe_insert]
    rw [strictMonoOn_insert_iff_of_forall_le]
    · refine ⟨?_, ht₁⟩
      intro x hx hxj
      exact (ht₁.monotoneOn hx hti.1 (hti.2 hx)).trans_lt hfij
    · exact fun x hx ↦ (this x hx).le
  have : j ∉ t := fun hj ↦ lt_irrefl _ (this _ hj)
  simp [this, ht₂]

private lemma maxDecSequencesTo_gt {i j : α} (hij : i < j) (hfij : f j < f i) :
    maxDecSequencesTo f i < maxDecSequencesTo f j :=
  maxIncSequencesTo_lt (β := βᵒᵈ) hij hfij

/--
For each entry, we form a pair of labels consisting of the maximum lengths of increasing and
decreasing sequences ending there.
-/
private noncomputable def paired (f : α → β) (i : α) : ℕ × ℕ :=
  (maxIncSequencesTo f i, maxDecSequencesTo f i)

/--
By combining the previous two lemmas, we see that since `f` is injective, the pairs of labels
must also be unique.
-/
private lemma paired_injective (hf : Injective f) : Injective (paired f) := by
  apply Injective.of_lt_imp_ne
  intro i j hij q
  cases lt_or_gt_of_ne (hf.ne hij.ne)
  case inl h => exact (maxIncSequencesTo_lt hij h).ne congr($q.1)
  case inr h => exact (maxDecSequencesTo_gt hij h).ne congr($q.2)

/-- **Erdős–Szekeres Theorem**: Given a sequence of more than `r * s` distinct values, there is an
increasing sequence of length longer than `r` or a decreasing sequence of length longer than `s`.

Proof idea:
We label each value in the sequence with two numbers specifying the longest increasing
subsequence ending there, and the longest decreasing subsequence ending there.
We then show the pair of labels must be unique. Now if there is no increasing sequence longer than
`r` and no decreasing sequence longer than `s`, then there are at most `r * s` possible labels,
which is a contradiction if there are more than `r * s` elements.
-/
theorem erdos_szekeres {r s : ℕ} {f : α → β} (hn : r * s < Fintype.card α) (hf : Injective f) :
    (∃ t : Finset α, r < #t ∧ StrictMonoOn f t) ∨
      ∃ t : Finset α, s < #t ∧ StrictAntiOn f t := by
  classical
  -- It suffices to prove that there is some `i` where one of the max lengths is bigger than
  -- `r` or `s`, as this corresponds to a monotone sequence of the required length.
  rsuffices ⟨i, hi⟩ : ∃ i, r < maxIncSequencesTo f i ∨ s < maxDecSequencesTo f i
  · refine Or.imp ?_ ?_ hi
    on_goal 1 =>
      have : maxIncSequencesTo f i ∈ image card _ := maxIncSequencesTo_mem
    on_goal 2 =>
      have : maxDecSequencesTo f i ∈ image card _ := maxDecSequencesTo_mem
    all_goals
      intro hi
      obtain ⟨t, ht₁, ht₂⟩ := mem_image.1 this
      refine ⟨t, by rwa [ht₂], ?_⟩
      rw [mem_filter] at ht₁
      exact ht₁.2.2
  -- If such an `i` does not exist, then our pairs of labels lie in a small set, which is a
  -- contradiction since the pairs are unique.
  by_contra! q
  have : Set.MapsTo (paired f) (univ : Finset α) (Icc 1 r ×ˢ Icc 1 s : Finset _) := by
    simp [paired, one_le_maxIncSequencesTo, one_le_maxDecSequencesTo, Set.MapsTo, *]
  refine hn.not_ge ?_
  simpa using card_le_card_of_injOn (paired f) this (paired_injective hf).injOn

end Theorems100

end ErdosSzekeres

/-! ### Trees that are plane on a set of leaves; the common leaf order -/

open Finset

namespace OneCat

namespace S052

open BT

/-- The tree is plane on `X`: there is no triple `ac|b` with `a < b < c` in `X`. This is the
condition that the order of `ℕ` on `X` is a left-to-right order of the tree restricted to `X`
(up to reflection). -/
def PlaneOn (T : BT) (X : Finset ℕ) : Prop :=
  ∀ a ∈ X, ∀ b ∈ X, ∀ c ∈ X, a < b → b < c → ¬ T.trip a c b

lemma PlaneOn.mono {T : BT} {X Y : Finset ℕ} (h : PlaneOn T X) (hs : Y ⊆ X) : PlaneOn T Y :=
  fun a ha b hb c hc h1 h2 => h a (hs ha) b (hs hb) c (hs hc) h1 h2

lemma planeOn_of_plane {T : BT} (h : Plane T) (X : Finset ℕ) : PlaneOn T X :=
  fun _ _ _ _ _ _ h1 h2 => plane_mid h h1 h2

lemma tripL' {T : BT} (hw : T.WF) {u v c : ℕ} (hpm : ¬ T.trip u c v) (hu : u ∈ T.leaves)
    (hv : v ∈ T.leaves) (hc : c ∈ T.leaves) (h1 : u < v) (h2 : v < c) (hn : ¬ T.trip u v c) :
    T.trip v c u := by
  rcases trip_total hw hu hv hc (by omega) (by omega) (by omega) with h | h | h
  · exact absurd h hn
  · exact absurd h hpm
  · exact h

lemma tripR' {T : BT} (hw : T.WF) {u v c : ℕ} (hpm : ¬ T.trip c u v) (hu : u ∈ T.leaves)
    (hv : v ∈ T.leaves) (hc : c ∈ T.leaves) (h1 : c < v) (h2 : v < u) (hn : ¬ T.trip v u c) :
    T.trip v c u := by
  rcases trip_total hw hv hu hc (by omega) (by omega) (by omega) with h | h | h
  · exact absurd h hn
  · exact h
  · exact absurd (trip_symm h) hpm

/-- The cut of `X` at the root, when `X` meets both subtrees and its first leaf is on the left. -/
lemma cut_both {l r : BT} (hdj : Disjoint l.leaves r.leaves) {X : Finset ℕ}
    (hX : X ⊆ (node l r).leaves) (hp : PlaneOn (node l r) X) {a : ℕ} (haX : a ∈ X)
    (hmin : ∀ x ∈ X, a ≤ x) (hal : a ∈ l.leaves) {d : ℕ} (hdX : d ∈ X) (hdr : d ∈ r.leaves) :
    ∃ p,
    (∀ x0 ∈ X, ∀ y ∈ X, ∀ y' ∈ X, x0 ≤ p → p < y → p < y' → y ≠ y' → (node l r).trip y y' x0) ∧
    (∀ x0 ∈ X, ∀ y ∈ X, ∀ y' ∈ X, p < x0 → y ≤ p → y' ≤ p → y ≠ y' → (node l r).trip y y' x0) ∧
    (2 ≤ X.card → (∃ x ∈ X, x ≤ p) ∧ ∃ x ∈ X, p < x) := by
  have hcov : ∀ x ∈ X, x ∈ l.leaves ∨ x ∈ r.leaves := fun x hx => by
    simpa only [leaves_node, mem_union] using hX hx
  have hlt : ∀ x ∈ X, x ∈ l.leaves → ∀ y ∈ X, y ∈ r.leaves → x < y := by
    intro x hx hxl y hy hyr
    by_contra h
    have hne : y ≠ x := fun e => disjoint_left.mp hdj hxl (e ▸ hyr)
    have hay : a ≠ y := fun e => disjoint_left.mp hdj hal (e ▸ hyr)
    exact hp a haX y hy x hx (lt_of_le_of_ne (hmin y hy) hay) (by omega) (trip_LLR hal hxl hyr)
  obtain ⟨m, hm, hmax⟩ := exists_max_image (X.filter (· ∈ l.leaves)) id
    ⟨a, mem_filter.mpr ⟨haX, hal⟩⟩
  obtain ⟨hmX, hml⟩ := mem_filter.mp hm
  have inL : ∀ x ∈ X, x ≤ m → x ∈ l.leaves := fun x hx hxm => by
    rcases hcov x hx with h | h
    · exact h
    · exact absurd (hlt m hmX hml x hx h) (by omega)
  have inR : ∀ x ∈ X, m < x → x ∈ r.leaves := fun x hx hxm => by
    rcases hcov x hx with h | h
    · exact absurd (hmax x (mem_filter.mpr ⟨hx, h⟩)) (Nat.not_le.mpr hxm)
    · exact h
  exact ⟨m, fun x0 hx0 y hy y' hy' h1 h2 h3 _ =>
      trip_RRL (inR y hy h2) (inR y' hy' h3) (inL x0 hx0 h1),
    fun x0 hx0 y hy y' hy' h1 h2 h3 _ =>
      trip_LLR (inL y hy h2) (inL y' hy' h3) (inR x0 hx0 h1),
    fun _ => ⟨⟨m, hmX, le_rfl⟩, ⟨d, hdX, hlt m hmX hml d hdX hdr⟩⟩⟩

/-- The cut of a set `X` of leaves by a tree that is plane on `X`. -/
lemma setcutG : ∀ {t : BT}, t.WF → ∀ {X : Finset ℕ}, PlaneOn t X → X ⊆ t.leaves → ∃ p,
    (∀ x0 ∈ X, ∀ y ∈ X, ∀ y' ∈ X, x0 ≤ p → p < y → p < y' → y ≠ y' → t.trip y y' x0) ∧
    (∀ x0 ∈ X, ∀ y ∈ X, ∀ y' ∈ X, p < x0 → y ≤ p → y' ≤ p → y ≠ y' → t.trip y y' x0) ∧
    (2 ≤ X.card → (∃ x ∈ X, x ≤ p) ∧ ∃ x ∈ X, p < x)
  | leaf a, _, X, _, hX => by
    have one : ∀ x ∈ X, x = a := fun x hx => by simpa using hX hx
    refine ⟨a, fun _ _ y hy _ _ _ hpy _ _ => absurd (one y hy) (by omega),
      fun x0 hx0 _ _ _ _ hpx _ _ _ => absurd (one x0 hx0) (by omega), fun h2 => ?_⟩
    have := card_le_one.mpr (fun x hx y hy => (one x hx).trans (one y hy).symm)
    omega
  | node l r, ⟨wl, wr, hdj⟩, X, hp, hX => by
    have hcov : ∀ x ∈ X, x ∈ l.leaves ∨ x ∈ r.leaves := fun x hx => by
      simpa only [leaves_node, mem_union] using hX hx
    by_cases hR : ∃ y ∈ X, y ∈ r.leaves
    · by_cases hL : ∃ x ∈ X, x ∈ l.leaves
      · obtain ⟨d, hdX, hdr⟩ := hR
        obtain ⟨e, heX, hel⟩ := hL
        obtain ⟨a, haX, hmin⟩ := exists_min_image X id ⟨d, hdX⟩
        rcases hcov a haX with hal | har
        · exact cut_both hdj hX hp haX hmin hal hdX hdr
        · -- swap the two subtrees
          have hX' : X ⊆ (node r l).leaves := fun x hx => by
            have := hX hx; simp only [leaves_node, mem_union] at this ⊢; tauto
          have hp' : PlaneOn (node r l) X := fun a ha b hb c hc h1 h2 h =>
            hp a ha b hb c hc h1 h2 ((trip_swap l r a c b).mpr h)
          obtain ⟨p, h1, h2, h3⟩ := cut_both hdj.symm hX' hp' haX hmin har heX hel
          exact ⟨p, fun x0 hx0 y hy y' hy' a b c d => (trip_swap l r y y' x0).mpr
              (h1 x0 hx0 y hy y' hy' a b c d),
            fun x0 hx0 y hy y' hy' a b c d => (trip_swap l r y y' x0).mpr
              (h2 x0 hx0 y hy y' hy' a b c d), h3⟩
      · push Not at hL
        have hXr : X ⊆ r.leaves := fun x hx => (hcov x hx).resolve_left (hL x hx)
        have hp' : PlaneOn r X := fun a ha b hb c hc h1 h2 h =>
          hp a ha b hb c hc h1 h2 ((trip_RRR (hXr ha) (hXr hc) (hXr hb) hdj).mpr h)
        obtain ⟨p, h1, h2, h3⟩ := setcutG wr hp' hXr
        exact ⟨p, fun x0 hx0 y hy y' hy' a b c d =>
            (trip_RRR (hXr hy) (hXr hy') (hXr hx0) hdj).mpr (h1 x0 hx0 y hy y' hy' a b c d),
          fun x0 hx0 y hy y' hy' a b c d =>
            (trip_RRR (hXr hy) (hXr hy') (hXr hx0) hdj).mpr (h2 x0 hx0 y hy y' hy' a b c d), h3⟩
    · push Not at hR
      have hXl : X ⊆ l.leaves := fun x hx => (hcov x hx).resolve_right (hR x hx)
      have hp' : PlaneOn l X := fun a ha b hb c hc h1 h2 h =>
        hp a ha b hb c hc h1 h2 ((trip_LLL (hXl ha) (hXl hc) (hXl hb) hdj).mpr h)
      obtain ⟨p, h1, h2, h3⟩ := setcutG wl hp' hXl
      exact ⟨p, fun x0 hx0 y hy y' hy' a b c d =>
          (trip_LLL (hXl hy) (hXl hy') (hXl hx0) hdj).mpr (h1 x0 hx0 y hy y' hy' a b c d),
        fun x0 hx0 y hy y' hy' a b c d =>
          (trip_LLL (hXl hy) (hXl hy') (hXl hx0) hdj).mpr (h2 x0 hx0 y hy y' hy' a b c d), h3⟩

section LG

open Classical

/-- The procedure in the proof of Lemma 4, by induction on the number of active indices
(those not in `I`). -/
lemma procG (t : ℕ → BT) (r M : ℕ) (X : Finset ℕ) (x1 xN : ℕ) (side : ℕ → Bool)
    (hw : ∀ i < r, (t i).WF) (hp : ∀ i < r, PlaneOn (t i) X) (hX : ∀ i < r, X ⊆ (t i).leaves)
    (hx1 : ∀ y ∈ X, x1 ≤ y) (hxN : ∀ y ∈ X, y ≤ xN) (hxNX : xN ∈ X) (hx1X : x1 ∈ X)
    (hM : 1 ≤ M) (hbig : (r + 1) * (2 * M) ^ (r - 1) < X.card) :
    ∀ n, ∀ J I : Finset ℕ, r - I.card = n → I ⊆ range r → I.card + 1 ≤ r → J ⊆ X →
    (∀ i < r, side i = true → Exc (t i) J x1) → (∀ i < r, side i = false → Exc (t i) J xN) →
    (∀ i ∈ I, Exc (t i) J x1 ∧ Exc (t i) J xN) →
    X.card ≤ J.card * ((r + 1) * (2 * M) ^ I.card) →
    (∃ Y ⊆ X, ∃ x, (x = x1 ∨ x = xN) ∧ X.card ≤ Y.card * ((r + 1) * (2 * M) ^ (r - 1)) ∧
      ∀ i < r, Exc (t i) Y x) ∨
    (∃ Z ⊆ X, M ≤ Z.card ∧ ∃ a < r, ∃ b < r, a ≠ b ∧ IncCh (t a) Z ∧ DecCh (t b) Z) := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro J I hn hIr hIc hJX hsA hsB hin hcard
  have hpowle : (2 * M) ^ I.card ≤ (2 * M) ^ (r - 1) := Nat.pow_le_pow_right (by omega) (by omega)
  have hcardA : X.card ≤ J.card * ((r + 1) * (2 * M) ^ (r - 1)) :=
    hcard.trans (Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ hpowle))
  by_cases hA : ∃ a < r, a ∉ I ∧ side a = true
  swap
  · have hA' : ∀ a < r, a ∉ I → side a = true → False := fun a ha h1 h2 => hA ⟨a, ha, h1, h2⟩
    refine Or.inl ⟨J, hJX, xN, Or.inr rfl, hcardA, fun i hi => ?_⟩
    cases hs : side i
    · exact hsB i hi hs
    · by_cases hiI : i ∈ I
      · exact (hin i hiI).2
      · exact (hA' i hi hiI hs).elim
  by_cases hB : ∃ b < r, b ∉ I ∧ side b = false
  swap
  · have hB' : ∀ b < r, b ∉ I → side b = false → False := fun b hb h1 h2 => hB ⟨b, hb, h1, h2⟩
    refine Or.inl ⟨J, hJX, x1, Or.inl rfl, hcardA, fun i hi => ?_⟩
    cases hs : side i
    · by_cases hiI : i ∈ I
      · exact (hin i hiI).1
      · exact (hB' i hi hiI hs).elim
    · exact hsA i hi hs
  obtain ⟨a, ha, haI, hsa⟩ := hA
  obtain ⟨b, hb, hbI, hsb⟩ := hB
  have hab : a ≠ b := fun e => by rw [e, hsb] at hsa; exact absurd hsa (by simp)
  have hI2 : I.card + 2 ≤ r := by
    have hsub : I ⊆ ((range r).erase a).erase b := fun i hi =>
      mem_erase.mpr ⟨fun e => hbI (e ▸ hi), mem_erase.mpr ⟨fun e => haI (e ▸ hi), hIr hi⟩⟩
    have := card_le_card hsub
    rw [card_erase_of_mem (mem_erase.mpr ⟨hab.symm, mem_range.mpr hb⟩),
      card_erase_of_mem (mem_range.mpr ha), card_range] at this
    omega
  by_cases hbigp : ∃ i < r, i ∉ I ∧ ∃ j ∈ J,
      J.card ≤ (J.filter (fun y => y = j ∨ (t i).trip j y (anc side x1 xN i))).card * (2 * M)
  · -- a large piece: refine
    obtain ⟨i, hi, hiI, j, _, hPc⟩ := hbigp
    obtain ⟨P, hP⟩ : ∃ P, P = J.filter (fun y => y = j ∨ (t i).trip j y (anc side x1 xN i)) :=
      ⟨_, rfl⟩
    rw [← hP] at hPc
    have hPJ : P ⊆ J := hP ▸ filter_subset _ _
    have hPexc : Exc (t i) P (anc side x1 xN i) := hP ▸ exc_piece (hw i hi) J j _
    refine ih (r - (insert i I).card) (by rw [card_insert_of_notMem hiI]; omega) P (insert i I)
      rfl (insert_subset (mem_range.mpr hi) hIr) (by rw [card_insert_of_notMem hiI]; omega)
      (hPJ.trans hJX) (fun i' hi' hs => (hsA i' hi' hs).mono hPJ)
      (fun i' hi' hs => (hsB i' hi' hs).mono hPJ) ?_ ?_
    · intro i' hi'
      rcases mem_insert.mp hi' with e | hi'
      · rw [e]
        cases hs : side i
        · refine ⟨?_, (hsB i hi hs).mono hPJ⟩
          have : anc side x1 xN i = x1 := by simp [anc, hs]
          rw [← this]; exact hPexc
        · refine ⟨(hsA i hi hs).mono hPJ, ?_⟩
          have : anc side x1 xN i = xN := by simp [anc, hs]
          rw [← this]; exact hPexc
      · exact ⟨(hin i' hi').1.mono hPJ, (hin i' hi').2.mono hPJ⟩
    · rw [card_insert_of_notMem hiI, pow_succ]
      calc X.card ≤ J.card * ((r + 1) * (2 * M) ^ I.card) := hcard
        _ ≤ (P.card * (2 * M)) * ((r + 1) * (2 * M) ^ I.card) := Nat.mul_le_mul_right _ hPc
        _ = P.card * ((r + 1) * ((2 * M) ^ I.card * (2 * M))) := by ring
  · -- all pieces of the active trees `a` and `b` are small: a chain by a greedy choice
    have hsmall : ∀ i < r, i ∉ I → ∀ j ∈ J,
        (J.filter (fun y => y = j ∨ (t i).trip j y (anc side x1 xN i))).card * (2 * M)
          < J.card := fun i hi hiI j hj => by
      by_contra hc; exact hbigp ⟨i, hi, hiI, j, hj, by omega⟩
    have hJne : J.Nonempty := by
      rcases J.eq_empty_or_nonempty with he | h
      · rw [he, card_empty, zero_mul] at hcard; omega
      · exact h
    have ancA : anc side x1 xN a = xN := by simp [anc, hsa]
    have ancB : anc side x1 xN b = x1 := by simp [anc, hsb]
    let f : ℕ → ℕ := fun j => (J.filter (Rel (t a) (t b) xN x1 j)).card
    have hfD : ∀ j ∈ J, f j * M < J.card := by
      intro j hj
      have sub : J.filter (Rel (t a) (t b) xN x1 j) ⊆
          J.filter (fun y => y = j ∨ (t a).trip j y (anc side x1 xN a)) ∪
          J.filter (fun y => y = j ∨ (t b).trip j y (anc side x1 xN b)) := by
        intro y hy
        obtain ⟨hyJ, hR⟩ := mem_filter.mp hy
        rw [ancA, ancB, mem_union, mem_filter, mem_filter]
        rcases hR with h | h | h
        · exact Or.inl ⟨hyJ, Or.inl h⟩
        · exact Or.inl ⟨hyJ, Or.inr h⟩
        · exact Or.inr ⟨hyJ, Or.inr h⟩
      have h1 := (card_le_card sub).trans (card_union_le _ _)
      have h2 := hsmall a ha haI j hj
      have h3 := hsmall b hb hbI j hj
      have h4 := Nat.mul_le_mul_right M h1
      show f j * M < J.card
      nlinarith
    obtain ⟨j0, hj0, hj0eq⟩ := exists_mem_eq_sup J hJne f
    have hD : ∀ j ∈ J, (J.filter (Rel (t a) (t b) xN x1 j)).card ≤ J.sup f :=
      fun j hj => le_sup (f := f) hj
    obtain ⟨Z, hZJ, hpair, hZc⟩ := greedy (Rel (t a) (t b) xN x1)
      (fun x y h => by
        rcases h with h | h | h
        · exact Or.inl h.symm
        · exact Or.inr (Or.inl (trip_symm h))
        · exact Or.inr (Or.inr (trip_symm h)))
      (fun x => Or.inl rfl) (J.sup f) _ J rfl hD
    have hMZ : M ≤ Z.card := by
      by_contra hc
      have h1 := hfD j0 hj0
      rw [← hj0eq] at h1
      have h2 : Z.card * J.sup f ≤ M * J.sup f := Nat.mul_le_mul_right _ (by omega)
      nlinarith
    have hZX : Z ⊆ X := hZJ.trans hJX
    have sepA : ∀ u ∈ Z, ∀ v ∈ Z, u < v → v = xN ∨ (t a).trip v xN u := by
      intro u hu v hv huv
      rcases eq_or_lt_of_le (hxN v (hZX hv)) with e | hlt
      · exact Or.inl e
      · exact Or.inr (tripL' (hw a ha) (hp a ha u (hZX hu) v (hZX hv) xN hxNX huv hlt) (hX a ha (hZX hu)) (hX a ha (hZX hv))
          (hX a ha hxNX) huv hlt (fun h => hpair u hu v hv (ne_of_lt huv) (Or.inr (Or.inl h))))
    have sepB : ∀ u ∈ Z, ∀ v ∈ Z, v < u → v = x1 ∨ (t b).trip v x1 u := by
      intro u hu v hv hvu
      rcases eq_or_lt_of_le (hx1 v (hZX hv)) with e | hlt
      · exact Or.inl e.symm
      · exact Or.inr (tripR' (hw b hb) (hp b hb x1 hx1X v (hZX hv) u (hZX hu) hlt hvu) (hX b hb (hZX hu)) (hX b hb (hZX hv))
          (hX b hb hx1X) hlt hvu (fun h => hpair v hv u hu (ne_of_lt hvu) (Or.inr (Or.inr h))))
    have incA : IncCh (t a) Z := ⟨fun y hy => hX a ha (hZX hy),
      fun u hu v hv w hw' hvw huv huw => by
        rcases sepA u hu v hv huv with e | h1 <;> rcases sepA u hu w hw' huw with e' | h2
        · exact absurd (e.trans e'.symm) hvw
        · rw [e]; exact trip_symm h2
        · rw [e']; exact h1
        · exact trip_R1 (hw a ha) (trip_symm h1) (trip_symm h2)⟩
    have decB : DecCh (t b) Z := ⟨fun y hy => hX b hb (hZX hy),
      fun u hu v hv w hw' hvw hvu hwu => by
        rcases sepB u hu v hv hvu with e | h1 <;> rcases sepB u hu w hw' hwu with e' | h2
        · exact absurd (e.trans e'.symm) hvw
        · rw [e]; exact trip_symm h2
        · rw [e']; exact h1
        · exact trip_R1 (hw b hb) (trip_symm h1) (trip_symm h2)⟩
    exact Or.inr ⟨Z, hZX, hMZ, a, ha, b, hb, hab, incA, decB⟩

/-- **Lemma 4** (trees plane on `X`). Let `r ≥ 1`, `M ≥ 1`, let `t 0, …, t (r-1)` be plane trees containing the set
`X` of leaves, and let `|X| > Λ = (r + 1)(2M)^(r-1)`. Then (A) there are `Y ⊆ X` with
`|X| ≤ |Y| Λ` and the first or the last leaf `x` of `X`, not in `Y`, which lies outside the
clade spanned by `Y` in every `t i`; or (B) there are `Z ⊆ X` with `|Z| ≥ M` and `a ≠ b` such
that all triples of `Z` have type L in `t a` and type R in `t b`. -/
theorem lemma4G (t : ℕ → BT) (r M : ℕ) (X : Finset ℕ) (hr : 1 ≤ r) (hM : 1 ≤ M)
    (hw : ∀ i < r, (t i).WF) (hp : ∀ i < r, PlaneOn (t i) X) (hX : ∀ i < r, X ⊆ (t i).leaves)
    (hbig : (r + 1) * (2 * M) ^ (r - 1) < X.card) :
    (∃ Y ⊆ X, ∃ x ∈ X, ((∀ y ∈ X, x ≤ y) ∨ (∀ y ∈ X, y ≤ x)) ∧ x ∉ Y ∧
      X.card ≤ Y.card * ((r + 1) * (2 * M) ^ (r - 1)) ∧ ∀ i < r, Exc (t i) Y x) ∨
    (∃ Z ⊆ X, M ≤ Z.card ∧ ∃ a < r, ∃ b < r, a ≠ b ∧ IncCh (t a) Z ∧ DecCh (t b) Z) := by
  have hXne : X.Nonempty := card_pos.mp (by omega)
  obtain ⟨x1, hx1X, hx1⟩ := exists_min_image X id hXne
  obtain ⟨xN, hxNX, hxN⟩ := exists_max_image X id hXne
  have hpow1 : 1 ≤ (2 * M) ^ (r - 1) := Nat.one_le_pow _ _ (by omega)
  have hX2 : 2 ≤ X.card := by
    have := Nat.mul_le_mul (show 2 ≤ r + 1 by omega) hpow1
    omega
  have hc : ∀ i, ∃ p, i < r →
      (∀ x0 ∈ X, ∀ y ∈ X, ∀ y' ∈ X, x0 ≤ p → p < y → p < y' → y ≠ y' → (t i).trip y y' x0) ∧
      (∀ x0 ∈ X, ∀ y ∈ X, ∀ y' ∈ X, p < x0 → y ≤ p → y' ≤ p → y ≠ y' → (t i).trip y y' x0) ∧
      x1 ≤ p ∧ p < xN := by
    intro i
    by_cases hi : i < r
    · obtain ⟨p, h1, h2, h3⟩ := setcutG (hw i hi) (hp i hi) (hX i hi)
      obtain ⟨⟨u, hu, hup⟩, ⟨v, hv, hpv⟩⟩ := h3 hX2
      exact ⟨p, fun _ => ⟨h1, h2, le_trans (hx1 u hu) hup, lt_of_lt_of_le hpv (hxN v hv)⟩⟩
    · exact ⟨0, fun h => absurd h hi⟩
  choose p hp' using hc
  let A : ℕ → Finset ℕ := fun z => (range r).filter (fun i => p i < z)
  have Amono : ∀ {a b : ℕ}, a ≤ b → A a ⊆ A b := fun hab i hi => by
    simp only [A, mem_filter] at hi ⊢; exact ⟨hi.1, by omega⟩
  have key : ∀ {z z0 : ℕ}, (A z).card = (A z0).card → ∀ i < r, (p i < z ↔ p i < z0) := by
    intro z z0 hc i hi
    have mem : ∀ x, i ∈ A x ↔ p i < x := fun x => by simp [A, hi]
    rcases le_total z z0 with h | h
    · rw [← mem, ← mem, eq_of_subset_of_card_le (Amono h) hc.ge]
    · rw [← mem, ← mem, eq_of_subset_of_card_le (Amono h) hc.le]
  have hAle : ∀ z, (A z).card < r + 1 := fun z => by
    have : (A z).card ≤ (range r).card := card_le_card (filter_subset _ _)
    rw [card_range] at this; omega
  obtain ⟨k, _, hkmax⟩ := exists_max_image (range (r + 1))
    (fun k => (X.filter (fun z => (A z).card = k)).card) ⟨0, by simp⟩
  have hXk : X.card ≤ (r + 1) * (X.filter (fun z => (A z).card = k)).card := by
    calc X.card = ∑ k ∈ range (r + 1), (X.filter (fun z => (A z).card = k)).card :=
          card_eq_sum_card_fiberwise (fun z _ => mem_range.mpr (hAle z))
      _ ≤ (range (r + 1)).card • (X.filter (fun z => (A z).card = k)).card :=
          sum_le_card_nsmul _ _ _ hkmax
      _ = _ := by rw [card_range, smul_eq_mul]
  obtain ⟨J0, hJ0⟩ : ∃ J0, J0 = X.filter (fun z => (A z).card = k) := ⟨_, rfl⟩
  rw [← hJ0] at hXk
  have hJ0X : J0 ⊆ X := hJ0 ▸ filter_subset _ _
  have hJ0ne : J0.Nonempty := card_pos.mp (by
    rcases Nat.eq_zero_or_pos J0.card with h | h
    · rw [h] at hXk; omega
    · exact h)
  obtain ⟨y0, hy0⟩ := hJ0ne
  have same : ∀ z ∈ J0, ∀ i < r, (p i < z ↔ p i < y0) := fun z hz i hi => by
    rw [hJ0] at hz hy0
    exact key ((mem_filter.mp hz).2.trans (mem_filter.mp hy0).2.symm) i hi
  let side : ℕ → Bool := fun i => decide (p i < y0)
  have hsA : ∀ i < r, side i = true → Exc (t i) J0 x1 := by
    intro i hi hs y hy y' hy' hne
    have hlt : p i < y0 := by simpa [side] using hs
    exact (hp' i hi).1 x1 hx1X y (hJ0X hy) y' (hJ0X hy') (hp' i hi).2.2.1
      ((same y hy i hi).mpr hlt) ((same y' hy' i hi).mpr hlt) hne
  have hsB : ∀ i < r, side i = false → Exc (t i) J0 xN := by
    intro i hi hs y hy y' hy' hne
    have hlt : ¬ p i < y0 := by simpa [side] using hs
    exact (hp' i hi).2.1 xN hxNX y (hJ0X hy) y' (hJ0X hy') (hp' i hi).2.2.2
      (not_lt.mp fun h => hlt ((same y hy i hi).mp h))
      (not_lt.mp fun h => hlt ((same y' hy' i hi).mp h)) hne
  rcases procG t r M X x1 xN side hw hp hX hx1 hxN hxNX hx1X hM hbig r J0 ∅ (by simp)
      (empty_subset _) (by simp; omega) hJ0X hsA hsB (by simp)
      (by rw [card_empty, pow_zero, mul_one, mul_comm]; exact hXk) with
    ⟨Y, hYX, x, hx, hYc, hexc⟩ | hB
  · left
    have hY2 : 2 ≤ Y.card := by
      by_contra hc
      have : Y.card * ((r + 1) * (2 * M) ^ (r - 1)) ≤ 1 * ((r + 1) * (2 * M) ^ (r - 1)) :=
        Nat.mul_le_mul_right _ (by omega)
      omega
    have hxY : x ∉ Y := by
      intro hxY
      obtain ⟨u, hu, v, hv, huv⟩ := (one_lt_card (s := Y)).mp (by omega)
      obtain ⟨y, hy, hyx⟩ : ∃ y ∈ Y, y ≠ x := by
        by_cases h : u = x
        · exact ⟨v, hv, fun e => huv (h.trans e.symm)⟩
        · exact ⟨u, hu, h⟩
      exact trip_ne3 (hw 0 (by omega)) (hexc 0 (by omega) x hxY y hy (Ne.symm hyx)) rfl
    rcases hx with rfl | rfl
    · exact ⟨Y, hYX, x, hx1X, Or.inl hx1, hxY, hYc, hexc⟩
    · exact ⟨Y, hYX, x, hxNX, Or.inr hxN, hxY, hYc, hexc⟩
  · exact Or.inr hB

end LG

theorem prop5natG : ∀ r m (t : ℕ → BT) (Ix : Finset ℕ), Ix.card = r → (∀ i ∈ Ix, (t i).WF) →
    ∀ X : Finset ℕ, (∀ i ∈ Ix, PlaneOn (t i) X) → (∀ i ∈ Ix, X ⊆ (t i).leaves) →
    Bn m r < X.card → ∃ S ⊆ X, S.card = m ∧ ∀ i ∈ Ix, AgreeT (t i) S := by
  intro r
  induction r using Nat.strong_induction_on with
  | _ r ih =>
  intro m t Ix hIx hw X hp hX hXc
  rcases Nat.eq_zero_or_pos r with h0 | hr
  · subst h0
    have hI : Ix = ∅ := card_eq_zero.mp hIx
    obtain ⟨S, hS, hSc⟩ := exists_subset_card_eq (show m ≤ X.card by simp only [Bn] at hXc; omega)
    exact ⟨S, hS, hSc, by simp [hI]⟩
  · have hBn := Bn_eq (m := m) hr
    have hpow1 : 1 ≤ (2 * Mv m r) ^ (r - 1) := Nat.one_le_pow _ _ (by have := Mv_pos m r; omega)
    have hΛ : 1 ≤ (r + 1) * (2 * Mv m r) ^ (r - 1) := by
      have := Nat.mul_le_mul (show 1 ≤ r + 1 by omega) hpow1; omega
    refine iter t Ix X _ m hΛ hw hX ?_ (hBn ▸ hXc)
    intro X' hX'X hX'c
    let e : ℕ → ℕ := fun i => if h : i < r then Ix.orderEmbOfFin hIx ⟨i, h⟩ else 0
    have he : ∀ i < r, e i ∈ Ix := fun i hi => by
      simp only [e, dif_pos hi]; exact orderEmbOfFin_mem _ _ _
    have he_inj : ∀ i < r, ∀ j < r, e i = e j → i = j := fun i hi j hj h => by
      simp only [e, dif_pos hi, dif_pos hj] at h
      exact congrArg Fin.val ((Ix.orderEmbOfFin hIx).injective h)
    have he_surj : ∀ j ∈ Ix, ∃ i < r, e i = j := fun j hj => by
      have : j ∈ Set.range (Ix.orderEmbOfFin hIx) := by rw [range_orderEmbOfFin]; exact hj
      obtain ⟨⟨i, hi⟩, h⟩ := this
      exact ⟨i, hi, by simp only [e, dif_pos hi]; exact h⟩
    rcases lemma4G (fun i => t (e i)) r (Mv m r) X' hr (Mv_pos m r) (fun i hi => hw _ (he i hi))
        (fun i hi => (hp _ (he i hi)).mono hX'X) (fun i hi => hX'X.trans (hX _ (he i hi))) hX'c with
      ⟨Y, hYX, x, hx, hext, hxY, hYc, hexc⟩ | ⟨Z, hZX, hMZ, a, ha, b, hb, hab, hinc, hdec⟩
    · right
      exact ⟨Y, hYX, x, hx, hext, hxY, hYc, fun j hj => by
        obtain ⟨i, hi, hij⟩ := he_surj j hj
        rw [← hij]; exact hexc i hi⟩
    · left
      have hr2 : 2 ≤ r := by omega
      have hne : e a ≠ e b := fun h => hab (he_inj a ha b hb h)
      have hcard : ((Ix.erase (e a)).erase (e b)).card = r - 2 := by
        rw [card_erase_of_mem (mem_erase.mpr ⟨hne.symm, he b hb⟩), card_erase_of_mem (he a ha),
          hIx]; omega
      have mem' : ∀ {i}, i ∈ (Ix.erase (e a)).erase (e b) → i ∈ Ix := fun hi =>
        mem_of_mem_erase (mem_of_mem_erase hi)
      have hZc : Bn m (r - 2) < Z.card := by rw [Mv_eq hr2] at hMZ; omega
      obtain ⟨S, hSZ, hSc, hSag⟩ := ih (r - 2) (by omega) m t _ hcard (fun i hi => hw i (mem' hi)) Z
        (fun i hi => (hp i (mem' hi)).mono (hZX.trans hX'X)) (fun i hi => hZX.trans (hX'X.trans (hX i (mem' hi)))) hZc
      refine ⟨S, hSZ.trans hZX, hSc, fun j hj => ?_⟩
      by_cases hja : j = e a
      · rw [hja]; exact agreeT_of_inc (hw _ (he a ha)) (hinc.mono hSZ)
      by_cases hjb : j = e b
      · rw [hjb]; exact agreeT_of_dec (hw _ (he b hb)) (hdec.mono hSZ)
      exact hSag j (mem_erase.mpr ⟨hjb, mem_erase.mpr ⟨hja, hj⟩⟩)

/-- Proposition 5 (trees plane on `X`) for the trees `t 0, …, t (r - 1)`. -/
theorem prop5natG' (t : ℕ → BT) (r m : ℕ) (hw : ∀ i < r, (t i).WF)
    (X : Finset ℕ) (hp : ∀ i < r, PlaneOn (t i) X) (hX : ∀ i < r, X ⊆ (t i).leaves) (hXc : Bn m r < X.card) :
    ∃ S ⊆ X, S.card = m ∧ ∀ i < r, AgreeT (t i) S := by
  obtain ⟨S, hS, hSc, hag⟩ := prop5natG r m t (range r) (card_range r)
    (fun i hi => hw i (mem_range.mp hi)) X (fun i hi => hp i (mem_range.mp hi))
    (fun i hi => hX i (mem_range.mp hi)) hXc
  exact ⟨S, hS, hSc, fun i hi => hag i (mem_range.mpr hi)⟩


/-- **Proposition 5** (trees plane on `X`). Let `r ≥ 0` and `m ≥ 2`, and let `t 0, …, t (r - 1)` be plane trees
containing a set `X` of `N` leaves. If `log N > a_r(m)`, then the caterpillar of the order of
`ℕ` and the `r` trees agree, as unrooted trees, on a set of `m` leaves of `X`. -/
theorem prop5G (t : ℕ → BT) (r m : ℕ) (hm : 2 ≤ m) (hw : ∀ i < r, (t i).WF)
    (X : Finset ℕ) (hp : ∀ i < r, PlaneOn (t i) X) (hX : ∀ i < r, X ⊆ (t i).leaves)
    (hlog : ar m r < Real.logb 2 X.card) : ∃ S ⊆ X, S.card = m ∧ ∀ i < r, AgreeT (t i) S := by
  refine prop5natG' t r m hw X hp hX ?_
  have hpos : 0 < X.card := by
    rcases Nat.eq_zero_or_pos X.card with h | h
    · rw [h, Nat.cast_zero, Real.logb_zero] at hlog
      exact absurd hlog (not_lt.mpr (ar_nonneg (by omega) r))
    · exact h
  have h1 := Bn_le (by omega : 1 ≤ m) r
  have h2 : (2 : ℝ) ^ ar m r < (X.card : ℝ) := by
    rw [← Real.rpow_logb two_pos (by norm_num) (by exact_mod_cast hpos : (0 : ℝ) < X.card)]
    exact (Real.rpow_lt_rpow_left_iff one_lt_two).mpr hlog
  exact_mod_cast h1.trans_lt h2

end S052

end OneCat

/-! ### The left-to-right order of a tree and the Erdős–Szekeres step -/

open Finset

namespace OneCat

namespace S052

open BT

/-- The leaves from left to right. -/
def toList : BT → List ℕ
  | leaf a => [a]
  | node l r => toList l ++ toList r

lemma mem_toList : ∀ (T : BT) (x : ℕ), x ∈ toList T ↔ x ∈ T.leaves
  | leaf a, x => by simp [toList]
  | node l r, x => by
    simp only [toList, List.mem_append, mem_toList l, mem_toList r, leaves_node, mem_union]

/-- The position of a leaf in the left-to-right order. -/
def pos (T : BT) (x : ℕ) : ℕ := (toList T).idxOf x

lemma pos_lt {T : BT} {x : ℕ} (hx : x ∈ T.leaves) : pos T x < (toList T).length :=
  List.idxOf_lt_length_of_mem ((mem_toList T x).mpr hx)

lemma pos_inj {T : BT} {x y : ℕ} (hx : x ∈ T.leaves) (h : pos T x = pos T y) : x = y :=
  (List.idxOf_inj ((mem_toList T x).mpr hx)).mp h

/-- A leaf between two others in the left-to-right order is not outside their clade. -/
lemma trip_pos : ∀ {T : BT}, T.WF → ∀ {a b c : ℕ}, T.trip a c b →
    ¬ (pos T a < pos T b ∧ pos T b < pos T c)
  | leaf _, _, _, _, _, h => h.elim
  | node l r, ⟨hl, hr, hd⟩, a, b, c, h => by
    have pl : ∀ {x}, x ∈ l.leaves → pos (node l r) x = pos l x := fun hx =>
      List.idxOf_append_of_mem ((mem_toList l _).mpr hx)
    have pr : ∀ {x}, x ∈ r.leaves → pos (node l r) x = (toList l).length + pos r x := fun hx =>
      List.idxOf_append_of_notMem (fun h' => disjoint_left.mp hd ((mem_toList l _).mp h') hx)
    rcases h with h | h | ⟨ha, hc, hb⟩ | ⟨ha, hc, hb⟩
    · obtain ⟨ha, hc, hb⟩ := trip_mem h
      rw [pl ha, pl hb, pl hc]; exact trip_pos hl h
    · obtain ⟨ha, hc, hb⟩ := trip_mem h
      rw [pr ha, pr hb, pr hc]
      have := trip_pos hr h
      omega
    · rw [pl ha, pl hc, pr hb]
      have := pos_lt hc
      omega
    · rw [pr ha, pr hc, pl hb]
      have := pos_lt hb
      omega

/-- **The Erdős–Szekeres step.** A set `X` of leaves of a tree has a subset `Y` with
`|X| ≤ |Y|²` on which the tree is plane: the left-to-right order on `Y` is the order of `ℕ` or its
reverse. -/
lemma es_step {T : BT} (hw : T.WF) {X : Finset ℕ} (hX : X ⊆ T.leaves) (hne : X.Nonempty) :
    ∃ Y ⊆ X, X.card ≤ Y.card ^ 2 ∧ PlaneOn T Y := by
  obtain ⟨k, hkdef⟩ : ∃ k, k = Nat.sqrt (X.card - 1) := ⟨_, rfl⟩
  have hpos := card_pos.mpr hne
  have hk : k * k < Fintype.card X := by
    have h1 := Nat.sqrt_le' (X.card - 1)
    rw [← hkdef, pow_two] at h1
    rw [Fintype.card_coe]
    exact lt_of_le_of_lt h1 (by omega)
  have hk2 : X.card ≤ (k + 1) ^ 2 := by
    have h1 := Nat.lt_succ_sqrt' (X.card - 1)
    rw [← hkdef, Nat.succ_eq_add_one] at h1
    omega
  have hinj : Function.Injective (fun x : X => pos T x.1) := fun x y h =>
    Subtype.ext (pos_inj (hX x.2) h)
  rcases Theorems100.erdos_szekeres hk hinj with ⟨t, ht, hmono⟩ | ⟨t, ht, hanti⟩
  · refine ⟨t.map (Function.Embedding.subtype _), fun x hx => ?_, ?_, ?_⟩
    · obtain ⟨y, -, rfl⟩ := mem_map.mp hx; exact y.2
    · rw [Finset.card_map]; calc X.card ≤ (k + 1) ^ 2 := hk2
        _ ≤ t.card ^ 2 := Nat.pow_le_pow_left (by omega) 2
    · intro a ha b hb c hc h1 h2 h
      obtain ⟨a', ha', rfl⟩ := mem_map.mp ha
      obtain ⟨b', hb', rfl⟩ := mem_map.mp hb
      obtain ⟨c', hc', rfl⟩ := mem_map.mp hc
      exact trip_pos hw h ⟨hmono ha' hb' h1, hmono hb' hc' h2⟩
  · refine ⟨t.map (Function.Embedding.subtype _), fun x hx => ?_, ?_, ?_⟩
    · obtain ⟨y, -, rfl⟩ := mem_map.mp hx; exact y.2
    · rw [Finset.card_map]; calc X.card ≤ (k + 1) ^ 2 := hk2
        _ ≤ t.card ^ 2 := Nat.pow_le_pow_left (by omega) 2
    · intro a ha b hb c hc h1 h2 h
      obtain ⟨a', ha', rfl⟩ := mem_map.mp ha
      obtain ⟨b', hb', rfl⟩ := mem_map.mp hb
      obtain ⟨c', hc', rfl⟩ := mem_map.mp hc
      exact trip_pos hw (trip_symm h) ⟨hanti hb' hc' h2, hanti ha' hb' h1⟩

/-- The Erdős–Szekeres step for `r` trees, one after another. -/
lemma es_iter (t : ℕ → BT) : ∀ r, ∀ X : Finset ℕ, (∀ i < r, (t i).WF) →
    (∀ i < r, X ⊆ (t i).leaves) → X.Nonempty →
    ∃ Y ⊆ X, X.card ≤ Y.card ^ (2 ^ r) ∧ ∀ i < r, PlaneOn (t i) Y
  | 0, X, _, _, _ => ⟨X, subset_rfl, by simp, fun i hi => absurd hi (by omega)⟩
  | r + 1, X, hw, hX, hne => by
    obtain ⟨Y, hYX, hYc, hYp⟩ := es_iter t r X (fun i hi => hw i (by omega))
      (fun i hi => hX i (by omega)) hne
    have hYne : Y.Nonempty := by
      rcases Y.eq_empty_or_nonempty with he | h
      · rw [he, card_empty, zero_pow (by positivity)] at hYc
        exact absurd hYc (by have := card_pos.mpr hne; omega)
      · exact h
    obtain ⟨Z, hZY, hZc, hZp⟩ := es_step (hw r (by omega)) (hYX.trans (hX r (by omega))) hYne
    refine ⟨Z, hZY.trans hYX, ?_, fun i hi => ?_⟩
    · calc X.card ≤ Y.card ^ (2 ^ r) := hYc
        _ ≤ (Z.card ^ 2) ^ (2 ^ r) := Nat.pow_le_pow_left hZc _
        _ = Z.card ^ (2 ^ (r + 1)) := by rw [← pow_mul, pow_succ, mul_comm]
    · rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
      · exact (hYp i hi).mono hZY
      · exact hZp

/-- **The lower bound for one caterpillar and `r` arbitrary trees.** Let `t 0, …, t (r-1)` be
trees with the leaves `0, …, n - 1`. If `2^r a_r(m) < log n` and `m ≥ 2`, then they and the
caterpillar of the order of `ℕ` agree on a set of `m` leaves. -/
theorem agree_lower (t : ℕ → BT) (r n m : ℕ) (hm : 2 ≤ m) (hw : ∀ i < r, (t i).WF)
    (hl : ∀ i < r, (t i).leaves = range n) (hlog : 2 ^ r * ar m r < Real.logb 2 n) :
    ∃ S ⊆ range n, S.card = m ∧ ∀ i < r, AgreeT (t i) S := by
  have har := ar_nonneg (by omega : 1 ≤ m) r
  have hn : 0 < n := by
    rcases Nat.eq_zero_or_pos n with h | h
    · rw [h, Nat.cast_zero, Real.logb_zero] at hlog
      have : (0 : ℝ) ≤ 2 ^ r * ar m r := by positivity
      linarith
    · exact h
  obtain ⟨Y, hYX, hYc, hYp⟩ := es_iter t r (range n) hw (fun i hi => (hl i hi).symm ▸ subset_rfl)
    ⟨0, mem_range.mpr hn⟩
  have hYpos : 0 < Y.card := by
    rcases Nat.eq_zero_or_pos Y.card with h | h
    · rw [h, zero_pow (by positivity), card_range] at hYc; omega
    · exact h
  have hlogY : Real.logb 2 n ≤ 2 ^ r * Real.logb 2 Y.card := by
    have h1 : (n : ℝ) ≤ (Y.card : ℝ) ^ (2 ^ r) := by
      rw [card_range] at hYc; exact_mod_cast hYc
    have h2 := Real.logb_le_logb_of_le one_lt_two (by exact_mod_cast hn) h1
    rw [Real.logb_pow] at h2
    push_cast at h2
    exact h2
  obtain ⟨S, hS, hSc, hag⟩ := prop5G t r m hm hw Y hYp
    (fun i hi => hYX.trans ((hl i hi).symm ▸ subset_rfl)) (by
      have : (0 : ℝ) < 2 ^ r := by positivity
      by_contra hc
      push Not at hc
      nlinarith)
  exact ⟨S, hS.trans hYX, hSc, hag⟩

end S052

end OneCat

/-! ### The function `G_r(n)` -/

open Finset

namespace OneCat

namespace S052

open BT

/-- Any `r` trees with the leaves `0, …, n - 1`, together with the caterpillar of the order of
`ℕ`, agree (as unrooted trees) on some set of `m` leaves. -/
def GOK (r n m : ℕ) : Prop :=
  ∀ t : ℕ → BT, (∀ i < r, (t i).WF) → (∀ i < r, (t i).leaves = range n) →
    ∃ S ⊆ range n, S.card = m ∧ ∀ i < r, AgreeT (t i) S

lemma agreeT_empty (T : BT) : AgreeT T ∅ := fun P Q hP _ => by
  rw [prune_emptyset] at hP; exact absurd hP (by simp)

lemma GOK_zero (r n : ℕ) : GOK r n 0 :=
  fun _ _ _ => ⟨∅, empty_subset _, card_empty, fun _ _ => agreeT_empty _⟩

open Classical in
/-- `G_r(n)`: the largest `m` such that any `r` trees and a caterpillar on the same `n` leaves
agree on some `m` leaves (the leaves are `0, …, n - 1`, the caterpillar has the order of `ℕ`). -/
noncomputable def G (r n : ℕ) : ℕ := Nat.findGreatest (GOK r n) n

lemma le_G {r n m : ℕ} (hmn : m ≤ n) (h : GOK r n m) : m ≤ G r n := by
  classical
  exact Nat.le_findGreatest hmn h

lemma G_spec (r n : ℕ) : GOK r n (G r n) := by
  classical
  exact Nat.findGreatest_spec (Nat.zero_le n) (GOK_zero r n)

/-- Lower bound for `G_r(n)` from Proposition 5 and the Erdős–Szekeres step. -/
theorem G_lower {r n m : ℕ} (hm : 2 ≤ m) (hmn : m ≤ n) (hlog : 2 ^ r * ar m r < Real.logb 2 n) :
    m ≤ G r n :=
  le_G hmn fun t hw hl => agree_lower t r n m hm hw hl hlog

lemma agreeCT_congr {P V : BT} {S : Finset ℕ}
    (h : ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, ∀ d ∈ S, (P.Qt a b c d ↔ V.Qt a b c d)) :
    AgreeCT P S ↔ AgreeCT V S := by
  constructor
  · intro H a ha b hb c hc d hd h1 h2 h3 h4 h5 h6
    rw [← h a ha b hb c hc d hd]; exact H a ha b hb c hc d hd h1 h2 h3 h4 h5 h6
  · intro H a ha b hb c hc d hd h1 h2 h3 h4 h5 h6
    rw [h a ha b hb c hc d hd]; exact H a ha b hb c hc d hd h1 h2 h3 h4 h5 h6

/-- Upper bound for `G_r(n)` from Proposition 3: the trees of `V_r(h)` restricted to
`0, …, n - 1`. -/
theorem G_upper {r n h : ℕ} (hh : 1 ≤ h) (hr : 1 ≤ r) (hn : 1 ≤ n) (hnV : n ≤ nV h r) :
    G r n ≤ (r + 1) * (h + 1) := by
  have hsub : ∀ i < r, range n ⊆ (V h r i).leaves := fun i hi => by
    rw [(V_props hh r hr i hi).2.2]; exact range_subset_range.mpr hnV
  have hP : ∀ i, ∃ P : BT, i < r → P.WF ∧ P.leaves = range n ∧
      ∀ a ∈ range n, ∀ b ∈ range n, ∀ c ∈ range n, ∀ d ∈ range n,
        (P.Qt a b c d ↔ (V h r i).Qt a b c d) := by
    intro i
    by_cases hi : i < r
    · obtain ⟨P, -, w, l, q⟩ := prune_spec (V_props hh r hr i hi).1 (hsub i hi)
        ⟨0, mem_range.mpr hn⟩
      exact ⟨P, fun _ => ⟨w, l, q⟩⟩
    · exact ⟨leaf 0, fun h => absurd h hi⟩
  choose P hP using hP
  obtain ⟨S, hS, hSc, hag⟩ := G_spec r n P (fun i hi => (hP i hi).1) (fun i hi => (hP i hi).2.1)
  rw [← hSc]
  refine prop3 hh hr S (hS.trans (range_subset_range.mpr hnV)) fun i hi => ?_
  have h1 := hag i hi
  have hSP : S ⊆ (P i).leaves := (hP i hi).2.1 ▸ hS
  rw [agreeT_iff (hP i hi).1 hSP] at h1
  rw [agreeT_iff (V_props hh r hr i hi).1 (hS.trans (hsub i hi))]
  exact (agreeCT_congr fun a ha b hb c hc d hd =>
    (hP i hi).2.2 a (hS ha) b (hS hb) c (hS hc) d (hS hd)).mp h1

end S052

end OneCat

/-! ### Theorem 1 -/

open Finset

namespace OneCat

namespace S052

/-- `a_{2p+1}(m) = O_p(m^{p+1})`. -/
lemma ar_odd_le : ∀ p : ℕ, ∃ A : ℝ, 1 ≤ A ∧ ∀ m : ℕ, 2 ≤ m →
    ar m (2 * p + 1) ≤ A * (m : ℝ) ^ (p + 1)
  | 0 => ⟨2, by norm_num, fun m _ => by norm_num [ar]⟩
  | p + 1 => by
    obtain ⟨A, hA, h⟩ := ar_odd_le p
    have hc0 : (0 : ℝ) ≤ ((2 * p + 1 : ℕ) : ℝ) + 1 := by positivity
    have hc1 : (1 : ℝ) ≤ ((2 * p + 1 : ℕ) : ℝ) + 1 := by
      have := (Nat.cast_nonneg (2 * p + 1) : (0 : ℝ) ≤ _); linarith
    have hℓ : 0 ≤ Real.logb 2 (((2 * p + 1 : ℕ) : ℝ) + 3) :=
      Real.logb_nonneg one_lt_two (by linarith)
    refine ⟨2 * ((((2 * p + 1 : ℕ) : ℝ) + 1) * (A + 2) + Real.logb 2 (((2 * p + 1 : ℕ) : ℝ) + 3)),
      by nlinarith, fun m hm => ?_⟩
    rw [show 2 * (p + 1) + 1 = (2 * p + 1) + 2 by ring, ar_succ_succ]
    have hM : 1 ≤ (m : ℝ) ^ (p + 1) := one_le_pow₀ (by exact_mod_cast (by omega : 1 ≤ m))
    have h1 := h m hm
    have hm0 : (0 : ℝ) ≤ m := Nat.cast_nonneg m
    calc 2 * (m : ℝ) * ((((2 * p + 1 : ℕ) : ℝ) + 1) * (ar m (2 * p + 1) + 2) +
          Real.logb 2 (((2 * p + 1 : ℕ) : ℝ) + 3))
        ≤ 2 * (m : ℝ) * (((((2 * p + 1 : ℕ) : ℝ) + 1) * (A + 2) +
          Real.logb 2 (((2 * p + 1 : ℕ) : ℝ) + 3)) * (m : ℝ) ^ (p + 1)) := by
          apply mul_le_mul_of_nonneg_left _ (by positivity)
          nlinarith [mul_le_mul_of_nonneg_left h1 hc0, mul_le_mul_of_nonneg_left hM hc0,
            mul_le_mul_of_nonneg_left hM hℓ]
      _ = 2 * ((((2 * p + 1 : ℕ) : ℝ) + 1) * (A + 2) + Real.logb 2 (((2 * p + 1 : ℕ) : ℝ) + 3)) *
          (m : ℝ) ^ (p + 1 + 1) := by rw [pow_succ _ (p + 1)]; ring

lemma one_le_logb {m : ℕ} (hm : 2 ≤ m) : 1 ≤ Real.logb 2 (m : ℝ) := by
  rw [← Real.logb_self_eq_one one_lt_two]
  exact Real.logb_le_logb_of_le one_lt_two two_pos (by exact_mod_cast hm)

/-- `a_{2p}(m) = O_p(m^p log m)`. -/
lemma ar_even_le : ∀ p : ℕ, ∃ A : ℝ, 1 ≤ A ∧ ∀ m : ℕ, 2 ≤ m →
    ar m (2 * p) ≤ A * (m : ℝ) ^ p * Real.logb 2 m
  | 0 => ⟨1, le_rfl, fun m _ => by simp [ar]⟩
  | p + 1 => by
    obtain ⟨A, hA, h⟩ := ar_even_le p
    have hc0 : (0 : ℝ) ≤ ((2 * p : ℕ) : ℝ) + 1 := by positivity
    have hc1 : (1 : ℝ) ≤ ((2 * p : ℕ) : ℝ) + 1 := by
      have := (Nat.cast_nonneg (2 * p) : (0 : ℝ) ≤ _); linarith
    have hℓ : 0 ≤ Real.logb 2 (((2 * p : ℕ) : ℝ) + 3) :=
      Real.logb_nonneg one_lt_two (by linarith)
    refine ⟨2 * ((((2 * p : ℕ) : ℝ) + 1) * (A + 2) + Real.logb 2 (((2 * p : ℕ) : ℝ) + 3)),
      by nlinarith, fun m hm => ?_⟩
    rw [show 2 * (p + 1) = 2 * p + 2 by ring, ar_succ_succ]
    have hM : 1 ≤ (m : ℝ) ^ p * Real.logb 2 m :=
      one_le_mul_of_one_le_of_one_le (one_le_pow₀ (by exact_mod_cast (by omega : 1 ≤ m)))
        (one_le_logb hm)
    have h1 := h m hm
    have hm0 : (0 : ℝ) ≤ m := Nat.cast_nonneg m
    calc 2 * (m : ℝ) * ((((2 * p : ℕ) : ℝ) + 1) * (ar m (2 * p) + 2) +
          Real.logb 2 (((2 * p : ℕ) : ℝ) + 3))
        ≤ 2 * (m : ℝ) * (((((2 * p : ℕ) : ℝ) + 1) * (A + 2) +
          Real.logb 2 (((2 * p : ℕ) : ℝ) + 3)) * ((m : ℝ) ^ p * Real.logb 2 m)) := by
          apply mul_le_mul_of_nonneg_left _ (by positivity)
          nlinarith [mul_le_mul_of_nonneg_left h1 hc0, mul_le_mul_of_nonneg_left hM hc0,
            mul_le_mul_of_nonneg_left hM hℓ]
      _ = 2 * ((((2 * p : ℕ) : ℝ) + 1) * (A + 2) + Real.logb 2 (((2 * p : ℕ) : ℝ) + 3)) *
          (m : ℝ) ^ (p + 1) * Real.logb 2 m := by rw [pow_succ]; ring

lemma logb_ge (K : ℝ) : ∃ n0 : ℕ, 1 ≤ n0 ∧ ∀ n : ℕ, n0 ≤ n → K ≤ Real.logb 2 n := by
  refine ⟨2 ^ ⌈K⌉₊, Nat.one_le_two_pow, fun n hn => ?_⟩
  have h1 : (0 : ℝ) < ((2 ^ ⌈K⌉₊ : ℕ) : ℝ) := by positivity
  calc K ≤ (⌈K⌉₊ : ℝ) := Nat.le_ceil K
    _ = Real.logb 2 ((2 ^ ⌈K⌉₊ : ℕ) : ℝ) := by
        push_cast; rw [Real.logb_pow, Real.logb_self_eq_one one_lt_two, mul_one]
    _ ≤ Real.logb 2 n := Real.logb_le_logb_of_le one_lt_two h1 (by exact_mod_cast hn)

lemma logb_lt_self {n : ℕ} (hn : 1 ≤ n) : Real.logb 2 n < n := by
  rw [Real.logb_lt_iff_lt_rpow one_lt_two (by exact_mod_cast hn), Real.rpow_natCast]
  exact_mod_cast Nat.lt_two_pow_self

lemma logb_sq_le {x : ℝ} (hx : 1 ≤ x) : Real.logb 2 x ^ 2 ≤ 4 / Real.log 2 ^ 2 * x := by
  have h2 : 0 < Real.log 2 := Real.log_pos one_lt_two
  have hl : Real.log x = 2 * Real.log √x := by rw [Real.log_sqrt (by linarith)]; ring
  have h3 : Real.log √x ≤ √x - 1 := Real.log_le_sub_one_of_pos (Real.sqrt_pos.mpr (by linarith))
  have h4 : 0 ≤ Real.log √x := Real.log_nonneg (Real.one_le_sqrt.mpr hx)
  have hsq : √x ^ 2 = x := Real.sq_sqrt (by linarith)
  have h6 : Real.log √x ^ 2 ≤ √x ^ 2 := pow_le_pow_left₀ h4 (by linarith) 2
  have h5 : Real.log x ^ 2 ≤ 4 * x := by rw [hl]; nlinarith
  calc Real.logb 2 x ^ 2 = Real.log x ^ 2 / Real.log 2 ^ 2 := by rw [Real.logb, div_pow]
    _ ≤ 4 * x / Real.log 2 ^ 2 := by gcongr
    _ = 4 / Real.log 2 ^ 2 * x := by ring

/-- The choice of `m` in the lower bounds. -/
lemma floor_pick {B y : ℝ} {p : ℕ} (hp : 1 ≤ p) (hB : 0 < B) (hy : 2 ^ p * (2 * B) ≤ y) :
    ∃ m : ℕ, 2 ≤ m ∧ (m : ℝ) ^ p ≤ y / (2 * B) ∧
      1 / 2 / (2 * B) ^ ((p : ℝ)⁻¹) * y ^ ((p : ℝ)⁻¹) ≤ m := by
  have hp0 : p ≠ 0 := by omega
  have hB2 : 0 < 2 * B := by linarith
  have hq : (2 : ℝ) ^ p ≤ y / (2 * B) := (le_div_iff₀ hB2).mpr hy
  have hq0 : 0 ≤ y / (2 * B) := le_trans (by positivity) hq
  have hy0 : 0 ≤ y := le_trans (by positivity) hy
  obtain ⟨x, hxdef⟩ : ∃ x, x = (y / (2 * B)) ^ ((p : ℝ)⁻¹) := ⟨_, rfl⟩
  have hxp : x ^ p = y / (2 * B) := by rw [hxdef]; exact Real.rpow_inv_natCast_pow hq0 hp0
  have hx2 : 2 ≤ x := by
    have := Real.rpow_le_rpow (by positivity) hq (inv_nonneg.mpr (Nat.cast_nonneg p))
    rwa [Real.pow_rpow_inv_natCast (by norm_num) hp0, ← hxdef] at this
  have hx0 : 0 ≤ x := by linarith
  refine ⟨⌊x⌋₊, Nat.le_floor (by exact_mod_cast hx2), ?_, ?_⟩
  · rw [← hxp]; exact pow_le_pow_left₀ (Nat.cast_nonneg _) (Nat.floor_le hx0) p
  · have h1 := Nat.lt_floor_add_one x
    have h2 : 1 / 2 / (2 * B) ^ ((p : ℝ)⁻¹) * y ^ ((p : ℝ)⁻¹) = x / 2 := by
      rw [hxdef, Real.div_rpow hy0 hB2.le]; ring
    rw [h2]; linarith

/-- **Theorem 1, odd case.** For `p ≥ 1` there are constants `c, C > 0` and `n₀` such that
`c L^{1/p} ≤ G_{2p-1}(n) ≤ C L^{1/p}` for `n ≥ n₀`, where `L = log₂ n`. -/
theorem thm1_odd (p : ℕ) (hp : 1 ≤ p) :
    ∃ c : ℝ, 0 < c ∧ ∃ C : ℝ, 0 < C ∧ ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →
      c * Real.logb 2 n ^ ((p : ℝ)⁻¹) ≤ G (2 * p - 1) n ∧
      (G (2 * p - 1) n : ℝ) ≤ C * Real.logb 2 n ^ ((p : ℝ)⁻¹) := by
  obtain ⟨A, hA, har⟩ := ar_odd_le (p - 1)
  have hr : 2 * (p - 1) + 1 = 2 * p - 1 := by omega
  have hp1 : p - 1 + 1 = p := by omega
  have hpR : (1 : ℝ) ≤ p := by exact_mod_cast hp
  obtain ⟨B, hBdef⟩ : ∃ B : ℝ, B = 2 ^ (2 * p - 1) * A := ⟨_, rfl⟩
  have hB : 1 ≤ B := hBdef ▸ one_le_mul_of_one_le_of_one_le (one_le_pow₀ one_le_two) hA
  obtain ⟨n1, hn1, hlog1⟩ := logb_ge (2 ^ p * (2 * B))
  obtain ⟨n2, hn2, hlog2⟩ := logb_ge 1
  refine ⟨1 / 2 / (2 * B) ^ ((p : ℝ)⁻¹), div_pos (by norm_num) (Real.rpow_pos_of_pos
    (by linarith) _), 3 * (2 * p), by linarith, max n1 n2, fun n hn => ⟨?_, ?_⟩⟩
  · have hL := hlog1 n (le_of_max_le_left hn)
    have hn1' : 1 ≤ n := le_trans hn1 (le_of_max_le_left hn)
    have hL0 : 0 < Real.logb 2 n := lt_of_lt_of_le (by positivity) hL
    obtain ⟨m, hm2, hmp, hc⟩ := floor_pick hp (by linarith) hL
    have hmn : m ≤ n := by
      have h1 : (m : ℝ) ≤ (m : ℝ) ^ p := by exact_mod_cast Nat.le_self_pow (by omega) m
      have h2 : Real.logb 2 n / (2 * B) ≤ Real.logb 2 n := div_le_self hL0.le (by linarith)
      have h3 := logb_lt_self hn1'
      exact_mod_cast (by linarith : (m : ℝ) ≤ n)
    have hlog : (2 : ℝ) ^ (2 * p - 1) * ar m (2 * p - 1) < Real.logb 2 n := by
      have h1 := har m hm2
      rw [hr, hp1] at h1
      calc (2 : ℝ) ^ (2 * p - 1) * ar m (2 * p - 1) ≤ B * (m : ℝ) ^ p := by
            rw [hBdef, mul_assoc]; exact mul_le_mul_of_nonneg_left h1 (by positivity)
        _ ≤ B * (Real.logb 2 n / (2 * B)) := mul_le_mul_of_nonneg_left hmp (by linarith)
        _ = Real.logb 2 n / 2 := by field_simp
        _ < Real.logb 2 n := by linarith
    exact hc.trans (by exact_mod_cast G_lower hm2 hmn hlog)
  · have hL := hlog2 n (le_of_max_le_right hn)
    have hn1' : 1 ≤ n := le_trans hn2 (le_of_max_le_right hn)
    have hu : 1 ≤ Real.logb 2 n ^ ((p : ℝ)⁻¹) := Real.one_le_rpow hL (by positivity)
    obtain ⟨h, hhdef⟩ : ∃ h, h = ⌈Real.logb 2 n ^ ((p : ℝ)⁻¹)⌉₊ := ⟨_, rfl⟩
    have hh1 : Real.logb 2 n ^ ((p : ℝ)⁻¹) ≤ h := by rw [hhdef]; exact Nat.le_ceil _
    have hh2 : (h : ℝ) < Real.logb 2 n ^ ((p : ℝ)⁻¹) + 1 := by
      rw [hhdef]; exact Nat.ceil_lt_add_one (by positivity)
    have hh : 1 ≤ h := by exact_mod_cast hu.trans hh1
    have hnV : n ≤ nV h (2 * p - 1) := by
      rw [← hr, nV_odd, hp1]
      have hL0 : (0 : ℝ) < n := by exact_mod_cast hn1'
      have h1 : Real.logb 2 n ≤ (h : ℝ) ^ p := by
        have := pow_le_pow_left₀ (by positivity) hh1 p
        rwa [Real.rpow_inv_natCast_pow (by linarith) (by omega)] at this
      have h2 : (n : ℝ) ≤ (2 : ℝ) ^ ((h ^ p : ℕ) : ℝ) := by
        calc (n : ℝ) = 2 ^ Real.logb 2 n := (Real.rpow_logb two_pos (by norm_num) hL0).symm
          _ ≤ 2 ^ ((h ^ p : ℕ) : ℝ) :=
            Real.rpow_le_rpow_of_exponent_le one_le_two (by push_cast; exact h1)
      rw [Real.rpow_natCast] at h2
      exact_mod_cast h2
    have hG := G_upper hh (by omega : 1 ≤ 2 * p - 1) hn1' hnV
    rw [show 2 * p - 1 + 1 = 2 * p by omega] at hG
    have hG' : (G (2 * p - 1) n : ℝ) ≤ ((2 * p : ℕ) : ℝ) * ((h : ℝ) + 1) := by exact_mod_cast hG
    push_cast at hG'
    have h3 : (h : ℝ) + 1 ≤ 3 * Real.logb 2 n ^ ((p : ℝ)⁻¹) := by linarith
    calc (G (2 * p - 1) n : ℝ) ≤ 2 * p * ((h : ℝ) + 1) := hG'
      _ ≤ 2 * p * (3 * Real.logb 2 n ^ ((p : ℝ)⁻¹)) :=
          mul_le_mul_of_nonneg_left h3 (by positivity)
      _ = 3 * (2 * p) * Real.logb 2 n ^ ((p : ℝ)⁻¹) := by ring

/-- **Theorem 1, even case.** For `p ≥ 1` there are constants `c, C > 0` and `n₀` such that
`c (L / log₂ L)^{1/p} ≤ G_{2p}(n) ≤ C (L / log₂ L)^{1/p}` for `n ≥ n₀`, where `L = log₂ n`. -/
theorem thm1_even (p : ℕ) (hp : 1 ≤ p) :
    ∃ c : ℝ, 0 < c ∧ ∃ C : ℝ, 0 < C ∧ ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →
      c * (Real.logb 2 n / Real.logb 2 (Real.logb 2 n)) ^ ((p : ℝ)⁻¹) ≤ G (2 * p) n ∧
      (G (2 * p) n : ℝ) ≤ C * (Real.logb 2 n / Real.logb 2 (Real.logb 2 n)) ^ ((p : ℝ)⁻¹) := by
  obtain ⟨A, hA, har⟩ := ar_even_le p
  have hpR : (1 : ℝ) ≤ p := by exact_mod_cast hp
  obtain ⟨B, hBdef⟩ : ∃ B : ℝ, B = 2 ^ (2 * p) * A := ⟨_, rfl⟩
  have hB : 1 ≤ B := hBdef ▸ one_le_mul_of_one_le_of_one_le (one_le_pow₀ one_le_two) hA
  obtain ⟨K, hKdef⟩ : ∃ K : ℝ, K = 4 / Real.log 2 ^ 2 := ⟨_, rfl⟩
  have hK : 0 < K := by rw [hKdef]; have := Real.log_pos one_lt_two; positivity
  obtain ⟨T, hTdef⟩ : ∃ T : ℝ, T = 2 ^ p * (2 * B) := ⟨_, rfl⟩
  have hT : 0 ≤ T := by rw [hTdef]; have : (0 : ℝ) ≤ B := by linarith
                        positivity
  obtain ⟨a, hadef⟩ : ∃ a : ℝ, a = K + 2 := ⟨_, rfl⟩
  have ha2 : 2 ≤ a := by linarith
  have hap0 : 0 < a * p := by nlinarith
  obtain ⟨n1, hn1, hlog1⟩ := logb_ge (max 2 (K * T ^ 2))
  refine ⟨1 / 2 / (2 * B) ^ ((p : ℝ)⁻¹), div_pos (by norm_num) (Real.rpow_pos_of_pos
    (by linarith) _), 3 * (2 * p + 1) * (a * p) ^ ((p : ℝ)⁻¹),
    mul_pos (by linarith) (Real.rpow_pos_of_pos hap0 _), n1, fun n hn => ?_⟩
  have hn1' : 1 ≤ n := le_trans hn1 hn
  have hnR : (0 : ℝ) < n := by exact_mod_cast hn1'
  obtain ⟨L, hLdef⟩ : ∃ L, L = Real.logb 2 n := ⟨_, rfl⟩
  rw [← hLdef]
  have hLmax := hlog1 n hn
  rw [← hLdef] at hLmax
  have hL2 : 2 ≤ L := le_trans (le_max_left _ _) hLmax
  have hLK : K * T ^ 2 ≤ L := le_trans (le_max_right _ _) hLmax
  have hL0 : 0 < L := by linarith
  have hLn : L < n := hLdef ▸ logb_lt_self hn1'
  have hs1 : 1 ≤ Real.logb 2 L := by
    rw [← Real.logb_self_eq_one one_lt_two]
    exact Real.logb_le_logb_of_le one_lt_two two_pos hL2
  have hs2 : Real.logb 2 L ^ 2 ≤ K * L := hKdef ▸ logb_sq_le (by linarith)
  obtain ⟨s, hsdef⟩ : ∃ s, s = Real.logb 2 L := ⟨_, rfl⟩
  rw [← hsdef] at hs1 hs2 ⊢
  have hs0 : 0 < s := by linarith
  constructor
  · -- lower bound
    have hy0 : 0 ≤ L / s := div_nonneg hL0.le hs0.le
    have hyT : T ≤ L / s := by
      have h1 : L / K ≤ (L / s) ^ 2 := by
        rw [div_pow, div_le_div_iff₀ hK (by positivity)]
        nlinarith [mul_le_mul_of_nonneg_left hs2 hL0.le]
      have h2 : T ^ 2 ≤ L / K := by rw [le_div_iff₀ hK]; linarith
      exact (pow_le_pow_iff_left₀ hT hy0 two_ne_zero).mp (h2.trans h1)
    obtain ⟨m, hm2, hmp, hc⟩ := floor_pick hp (by linarith) (hTdef ▸ hyT)
    have hmL : (m : ℝ) ≤ L := by
      have h1 : (m : ℝ) ≤ (m : ℝ) ^ p := by exact_mod_cast Nat.le_self_pow (by omega) m
      have h2 : L / s / (2 * B) ≤ L / s := div_le_self hy0 (by linarith)
      have h3 : L / s ≤ L := div_le_self hL0.le hs1
      linarith
    have hmn : m ≤ n := by exact_mod_cast (by linarith : (m : ℝ) ≤ n)
    have hm0 : (0 : ℝ) < m := by exact_mod_cast (by omega : 0 < m)
    have hlm0 : 0 ≤ Real.logb 2 (m : ℝ) := (one_le_logb hm2).trans' zero_le_one
    have hlm : Real.logb 2 (m : ℝ) ≤ s := hsdef ▸ Real.logb_le_logb_of_le one_lt_two hm0 hmL
    have hlog : (2 : ℝ) ^ (2 * p) * ar m (2 * p) < Real.logb 2 n := by
      rw [← hLdef]
      have h1 := har m hm2
      calc (2 : ℝ) ^ (2 * p) * ar m (2 * p) ≤ B * (m : ℝ) ^ p * Real.logb 2 (m : ℝ) := by
            rw [hBdef, show (2 : ℝ) ^ (2 * p) * A * (m : ℝ) ^ p * Real.logb 2 (m : ℝ) =
              2 ^ (2 * p) * (A * (m : ℝ) ^ p * Real.logb 2 (m : ℝ)) by ring]
            exact mul_le_mul_of_nonneg_left h1 (by positivity)
        _ ≤ B * (L / s / (2 * B)) * s := by
            apply mul_le_mul (mul_le_mul_of_nonneg_left hmp (by linarith)) hlm hlm0
            have : 0 ≤ L / s / (2 * B) := div_nonneg hy0 (by linarith)
            positivity
        _ = L / 2 := by field_simp
        _ < L := by linarith
    exact hc.trans (by exact_mod_cast G_lower hm2 hmn hlog)
  · -- upper bound
    obtain ⟨Q, hQdef⟩ : ∃ Q, Q = a * p * (L / s) := ⟨_, rfl⟩
    have hQs : Q * s = a * p * L := by rw [hQdef]; field_simp
    have hsL : s ≤ a * L := by nlinarith
    have hQ1 : 1 ≤ Q := by
      rw [hQdef, show a * p * (L / s) = a * p * L / s by ring, one_le_div hs0]
      nlinarith
    have hQ0 : 0 ≤ Q := by linarith
    have hy1 : 1 ≤ Q ^ ((p : ℝ)⁻¹) := Real.one_le_rpow hQ1 (by positivity)
    obtain ⟨h, hhdef⟩ : ∃ h, h = ⌈Q ^ ((p : ℝ)⁻¹)⌉₊ := ⟨_, rfl⟩
    have hh1 : Q ^ ((p : ℝ)⁻¹) ≤ h := by rw [hhdef]; exact Nat.le_ceil _
    have hh2 : (h : ℝ) < Q ^ ((p : ℝ)⁻¹) + 1 := by
      rw [hhdef]; exact Nat.ceil_lt_add_one (by positivity)
    have hh : 1 ≤ h := by exact_mod_cast hy1.trans hh1
    have hhR : (1 : ℝ) ≤ h := by exact_mod_cast hh
    have hhp : Q ≤ (h : ℝ) ^ p := by
      have := pow_le_pow_left₀ (by positivity) hh1 p
      rwa [Real.rpow_inv_natCast_pow hQ0 (by omega)] at this
    have hQ2 : L ≤ Q ^ 2 := by
      have hapK : K ≤ (a * p) ^ 2 := by
        have h1 : a ≤ a * p := by nlinarith
        have h2 : a * p ≤ (a * p) ^ 2 := by nlinarith
        linarith
      have : L * s ^ 2 ≤ Q ^ 2 * s ^ 2 := by
        calc L * s ^ 2 ≤ L * (K * L) := mul_le_mul_of_nonneg_left hs2 hL0.le
          _ = K * L ^ 2 := by ring
          _ ≤ (a * p) ^ 2 * L ^ 2 := mul_le_mul_of_nonneg_right hapK (sq_nonneg L)
          _ = Q ^ 2 * s ^ 2 := by rw [← mul_pow, ← mul_pow, hQs]
      exact le_of_mul_le_mul_right this (by positivity)
    have hlh0 : 0 ≤ Real.logb 2 (h : ℝ) := Real.logb_nonneg one_lt_two hhR
    have hlh : s ≤ 2 * p * Real.logb 2 (h : ℝ) := by
      have h1 : L ≤ (h : ℝ) ^ (2 * p) := by
        rw [mul_comm 2 p, pow_mul]
        exact hQ2.trans (pow_le_pow_left₀ hQ0 hhp 2)
      have h2 := Real.logb_le_logb_of_le one_lt_two hL0 h1
      rw [Real.logb_pow, ← hsdef] at h2
      push_cast at h2
      linarith
    have hkey : L ≤ (h : ℝ) ^ p * Real.logb 2 (h : ℝ) := by
      have h1 : Q * s ≤ Q * (2 * p * Real.logb 2 (h : ℝ)) := mul_le_mul_of_nonneg_left hlh hQ0
      rw [hQs] at h1
      have h2 : Q * Real.logb 2 (h : ℝ) ≤ (h : ℝ) ^ p * Real.logb 2 (h : ℝ) :=
        mul_le_mul_of_nonneg_right hhp hlh0
      have h3 : 2 * (p * L) ≤ a * (p * L) :=
        mul_le_mul_of_nonneg_right ha2 (mul_nonneg (Nat.cast_nonneg p) hL0.le)
      have h4 : (2 * p) * L ≤ (2 * p) * ((h : ℝ) ^ p * Real.logb 2 (h : ℝ)) := by
        have h5 : (2 * p) * (Q * Real.logb 2 (h : ℝ)) ≤
            (2 * p) * ((h : ℝ) ^ p * Real.logb 2 (h : ℝ)) :=
          mul_le_mul_of_nonneg_left h2 (by positivity)
        have e1 : Q * (2 * p * Real.logb 2 (h : ℝ)) = (2 * p) * (Q * Real.logb 2 (h : ℝ)) := by
          ring
        have e2 : a * p * L = a * (p * L) := by ring
        have e3 : 2 * p * L = 2 * (p * L) := by ring
        linarith
      exact le_of_mul_le_mul_left h4 (by linarith)
    have hnV : n ≤ nV h (2 * p) := by
      rw [nV_even]
      have : (n : ℝ) ≤ (h : ℝ) ^ (h ^ p) := by
        refine (Real.logb_le_logb one_lt_two hnR (by positivity)).mp ?_
        rw [Real.logb_pow]; push_cast; rw [← hLdef]; exact hkey
      exact_mod_cast this
    have hG := G_upper hh (by omega : 1 ≤ 2 * p) hn1' hnV
    have hG' : (G (2 * p) n : ℝ) ≤ ((2 * p + 1 : ℕ) : ℝ) * ((h : ℝ) + 1) := by exact_mod_cast hG
    push_cast at hG'
    have h3 : (h : ℝ) + 1 ≤ 3 * Q ^ ((p : ℝ)⁻¹) := by linarith
    have h4 : Q ^ ((p : ℝ)⁻¹) = (a * p) ^ ((p : ℝ)⁻¹) * (L / s) ^ ((p : ℝ)⁻¹) := by
      rw [hQdef]; exact Real.mul_rpow hap0.le (div_nonneg hL0.le hs0.le)
    calc (G (2 * p) n : ℝ) ≤ (2 * p + 1) * ((h : ℝ) + 1) := hG'
      _ ≤ (2 * p + 1) * (3 * Q ^ ((p : ℝ)⁻¹)) := mul_le_mul_of_nonneg_left h3 (by positivity)
      _ = 3 * (2 * p + 1) * (a * p) ^ ((p : ℝ)⁻¹) * (L / s) ^ ((p : ℝ)⁻¹) := by rw [h4]; ring

end S052

end OneCat

/-! ### `G_r(n)` with a caterpillar of any order -/

open Finset

namespace OneCat

namespace S052

open BT

/-- The trees `T` and `U` agree on `S`: they induce the same unrooted tree on `S`. -/
def AgreeTT (T U : BT) (S : Finset ℕ) : Prop :=
  ∀ P Q : BT, T.prune S = some P → U.prune S = some Q → UEq P Q

/-- `C` is the caterpillar with the leaf order given by `f`: the leaves are ordered by their
values under `f` (which is injective on the leaves), and `ab|cd` holds in `C` exactly when
`a, b` come before `c, d` or after `c, d` in this order. -/
def IsCatOrd (C : BT) (f : ℕ → ℕ) : Prop :=
  Set.InjOn f C.leaves ∧ ∀ a ∈ C.leaves, ∀ b ∈ C.leaves, ∀ c ∈ C.leaves, ∀ d ∈ C.leaves,
    a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d → (C.Qt a b c d ↔ QcF f a b c d)

/-- Agreement of two trees in quartet form. -/
lemma agreeTT_iff {T U : BT} (hT : T.WF) (hU : U.WF) {S : Finset ℕ} (hST : S ⊆ T.leaves)
    (hSU : S ⊆ U.leaves) :
    AgreeTT T U S ↔ ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, ∀ d ∈ S,
      a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d → (T.Qt a b c d ↔ U.Qt a b c d) := by
  rcases S.eq_empty_or_nonempty with rfl | hne
  · constructor
    · intro _ a ha
      simp at ha
    · intro _ P Q hP
      rw [prune_emptyset] at hP
      cases hP
  · obtain ⟨P, hP, Pw, Pl, Pq⟩ := prune_spec hT hST hne
    obtain ⟨Q, hQ, Qw, Ql, Qq⟩ := prune_spec hU hSU hne
    have key : AgreeTT T U S ↔ UEq P Q := by
      constructor
      · intro h; exact h P Q hP hQ
      · intro hu P' Q' hP' hQ'
        rw [hP] at hP'
        rw [hQ] at hQ'
        obtain rfl := Option.some.inj hP'
        obtain rfl := Option.some.inj hQ'
        exact hu
    rw [key, ueq_iff_qt Pw Qw (Pl.trans Ql.symm), Pl]
    constructor
    · intro h a ha b hb c hc d hd h1 h2 h3 h4 h5 h6
      rw [← Pq a ha b hb c hc d hd, ← Qq a ha b hb c hc d hd]
      exact h a ha b hb c hc d hd h1 h2 h3 h4 h5 h6
    · intro h a ha b hb c hc d hd h1 h2 h3 h4 h5 h6
      rw [Pq a ha b hb c hc d hd, Qq a ha b hb c hc d hd]
      exact h a ha b hb c hc d hd h1 h2 h3 h4 h5 h6

/-- Any `r` trees and any caterpillar, all with the leaves `0, …, n - 1`, agree on some set of
`m` leaves: each of the `r` trees induces on it the same unrooted tree as the caterpillar. -/
def GOKc (r n m : ℕ) : Prop :=
  ∀ C : BT, ∀ f : ℕ → ℕ, C.WF → C.leaves = range n → IsCatOrd C f →
    ∀ t : ℕ → BT, (∀ i < r, (t i).WF) → (∀ i < r, (t i).leaves = range n) →
      ∃ S ⊆ range n, S.card = m ∧ ∀ i < r, AgreeTT (t i) C S

open Classical in
/-- `G_r(n)` as defined in the report: the largest `m` such that any `r + 1` trees on the
same `n` leaves, one of them a caterpillar (of any order), agree on some `m` leaves. -/
noncomputable def Gc (r n : ℕ) : ℕ := Nat.findGreatest (GOKc r n) n

/-- The rank of `x` among the values of `f` on `0, …, n - 1`. -/
def rk (f : ℕ → ℕ) (n x : ℕ) : ℕ := ((range n).filter (fun y => f y < f x)).card

lemma rk_lt_rk {f : ℕ → ℕ} {n x y : ℕ} (hx : x ∈ range n) (h : f x < f y) : rk f n x < rk f n y := by
  apply card_lt_card
  refine ⟨fun z hz => ?_, fun hsub => ?_⟩
  · simp only [mem_filter] at hz ⊢; exact ⟨hz.1, hz.2.trans h⟩
  · have : x ∈ (range n).filter (fun z => f z < f x) := hsub (mem_filter.mpr ⟨hx, h⟩)
    simp at this

lemma rk_iff {f : ℕ → ℕ} {n : ℕ} (hf : Set.InjOn f (range n)) {x y : ℕ} (hx : x ∈ range n)
    (hy : y ∈ range n) : rk f n x < rk f n y ↔ f x < f y := by
  refine ⟨fun h => ?_, rk_lt_rk hx⟩
  rcases lt_trichotomy (f x) (f y) with e | e | e
  · exact e
  · rw [hf (mem_coe.mpr hx) (mem_coe.mpr hy) e] at h; omega
  · have := rk_lt_rk hy e; omega

lemma rk_mem {f : ℕ → ℕ} {n x : ℕ} (hx : x ∈ range n) : rk f n x ∈ range n := by
  apply mem_range.mpr
  calc rk f n x < (range n).card := by
        apply card_lt_card
        refine ⟨filter_subset _ _, fun hsub => ?_⟩
        have := hsub hx
        simp at this
    _ = n := card_range n

lemma rk_inj {f : ℕ → ℕ} {n : ℕ} (hf : Set.InjOn f (range n)) : Set.InjOn (rk f n) (range n) := by
  intro x hx y hy h
  have hx' := mem_coe.mp hx
  have hy' := mem_coe.mp hy
  by_contra hne
  rcases lt_or_gt_of_ne (fun e => hne (hf hx hy e)) with e | e
  · have := rk_lt_rk hx' e; omega
  · have := rk_lt_rk hy' e; omega

lemma rk_image {f : ℕ → ℕ} {n : ℕ} (hf : Set.InjOn f (range n)) :
    (range n).image (rk f n) = range n := by
  apply eq_of_subset_of_card_le
  · intro z hz
    obtain ⟨x, hx, rfl⟩ := mem_image.mp hz
    exact rk_mem hx
  · rw [card_image_of_injOn (rk_inj hf)]

theorem GOKc_iff {r n m : ℕ} (hn : 1 ≤ n) : GOKc r n m ↔ GOK r n m := by
  have hne : (range n).Nonempty := ⟨0, mem_range.mpr hn⟩
  constructor
  · intro h t hw hl
    obtain ⟨cw, cl, -⟩ := catS_props hne
    obtain ⟨S, hS, hSc, hag⟩ := h (catS (range n)) id cw cl
      ⟨Set.injOn_id _, fun a ha b hb c hc d hd hab _ _ _ _ hcd => by
        rw [cl] at ha hb hc hd
        exact catS_qt hne ha hb hc hd hab hcd⟩ t hw hl
    refine ⟨S, hS, hSc, fun i hi => ?_⟩
    have := hag i hi
    unfold AgreeT
    rw [hl i hi]
    exact this
  · intro h C f hC hCl hcat t hw hl
    have hf : Set.InjOn f (range n) := hCl ▸ hcat.1
    set g := rk f n with hg
    have hgi := rk_inj hf
    have hgim := rk_image hf
    have hgl : ∀ i < r, ((t i).map g).leaves = range n := fun i hi => by
      rw [leaves_map, hl i hi, hgim]
    have hgw : ∀ i < r, ((t i).map g).WF := fun i hi =>
      WF_map (hw i hi) (by rw [hl i hi]; exact hgi)
    obtain ⟨S', hS', hS'c, hag⟩ := h (fun i => (t i).map g) hgw hgl
    refine ⟨(range n).filter (fun x => g x ∈ S'), filter_subset _ _, ?_, fun i hi => ?_⟩
    · rw [← hS'c, ← card_image_of_injOn (hgi.mono (coe_subset.mpr (filter_subset _ _)))]
      congr 1
      ext z
      simp only [mem_image, mem_filter]
      constructor
      · rintro ⟨x, ⟨-, hx⟩, rfl⟩; exact hx
      · intro hz
        have : z ∈ (range n).image g := by rw [hgim]; exact hS' hz
        obtain ⟨x, hx, rfl⟩ := mem_image.mp this
        exact ⟨x, ⟨hx, hz⟩, rfl⟩
    · have hsub : (range n).filter (fun x => g x ∈ S') ⊆ range n := filter_subset _ _
      rw [agreeTT_iff (hw i hi) hC (by rw [hl i hi]; exact hsub) (by rw [hCl]; exact hsub)]
      have hA := (agreeT_iff (hgw i hi) (by rw [hgl i hi]; exact hS')).mp (hag i hi)
      intro a ha b hb c hc d hd h1 h2 h3 h4 h5 h6
      obtain ⟨ha0, ha1⟩ := mem_filter.mp ha
      obtain ⟨hb0, hb1⟩ := mem_filter.mp hb
      obtain ⟨hc0, hc1⟩ := mem_filter.mp hc
      obtain ⟨hd0, hd1⟩ := mem_filter.mp hd
      have gne : ∀ {x y}, x ∈ range n → y ∈ range n → x ≠ y → g x ≠ g y := fun hx hy hxy e =>
        hxy (hgi (mem_coe.mpr hx) (mem_coe.mpr hy) e)
      have tl : ∀ {x}, x ∈ range n → x ∈ (t i).leaves := fun hx => (hl i hi).symm ▸ hx
      rw [← Qt_map (hl i hi ▸ hgi) (tl ha0) (tl hb0) (tl hc0) (tl hd0),
        ← hA _ ha1 _ hb1 _ hc1 _ hd1 (gne ha0 hb0 h1) (gne ha0 hc0 h2) (gne ha0 hd0 h3)
          (gne hb0 hc0 h4) (gne hb0 hd0 h5) (gne hc0 hd0 h6),
        hcat.2 a (hCl ▸ ha0) b (hCl ▸ hb0) c (hCl ▸ hc0) d (hCl ▸ hd0) h1 h2 h3 h4 h5 h6]
      unfold QcF Qc
      rw [hg, rk_iff hf ha0 hc0, rk_iff hf ha0 hd0, rk_iff hf hb0 hc0, rk_iff hf hb0 hd0,
        rk_iff hf hc0 ha0, rk_iff hf hc0 hb0, rk_iff hf hd0 ha0, rk_iff hf hd0 hb0]

/-- **The function `G` of the file is `G_r(n)` of the report.** -/
theorem Gc_eq (r n : ℕ) : Gc r n = G r n := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp [Gc, G]
  · have : GOKc r n = GOK r n := funext fun m => propext (GOKc_iff hn)
    unfold Gc G
    congr 1

/-- **Theorem 1, odd case, for `G_r(n)` as defined in the report** (`thm1_odd` with `Gc_eq`). -/
theorem thm1_odd_report (p : ℕ) (hp : 1 ≤ p) :
    ∃ c : ℝ, 0 < c ∧ ∃ C : ℝ, 0 < C ∧ ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →
      c * Real.logb 2 n ^ ((p : ℝ)⁻¹) ≤ Gc (2 * p - 1) n ∧
      (Gc (2 * p - 1) n : ℝ) ≤ C * Real.logb 2 n ^ ((p : ℝ)⁻¹) := by
  simpa only [Gc_eq] using thm1_odd p hp

/-- **Theorem 1, even case, for `G_r(n)` as defined in the report** (`thm1_even` with `Gc_eq`). -/
theorem thm1_even_report (p : ℕ) (hp : 1 ≤ p) :
    ∃ c : ℝ, 0 < c ∧ ∃ C : ℝ, 0 < C ∧ ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →
      c * (Real.logb 2 n / Real.logb 2 (Real.logb 2 n)) ^ ((p : ℝ)⁻¹) ≤ Gc (2 * p) n ∧
      (Gc (2 * p) n : ℝ) ≤ C * (Real.logb 2 n / Real.logb 2 (Real.logb 2 n)) ^ ((p : ℝ)⁻¹) := by
  simpa only [Gc_eq] using thm1_even p hp

end S052

end OneCat

#print axioms OneCat.S052.lemma1
#print axioms OneCat.S052.agree_le
#print axioms OneCat.S052.lemma2
#print axioms OneCat.S052.nV_even
#print axioms OneCat.S052.nV_odd
#print axioms OneCat.S052.V_props
#print axioms OneCat.S052.chain_bound
#print axioms OneCat.S052.prop3
#print axioms OneCat.S052.lemma4
#print axioms OneCat.S052.prop5nat
#print axioms OneCat.S052.prop5nat'
#print axioms OneCat.S052.Bn_le
#print axioms OneCat.S052.prop5
#print axioms OneCat.S052.lemma4G
#print axioms OneCat.S052.prop5natG
#print axioms OneCat.S052.prop5natG'
#print axioms OneCat.S052.prop5G
#print axioms OneCat.S052.trip_pos
#print axioms OneCat.S052.es_step
#print axioms OneCat.S052.es_iter
#print axioms OneCat.S052.agree_lower
#print axioms OneCat.S052.G_spec
#print axioms OneCat.S052.G_lower
#print axioms OneCat.S052.G_upper
#print axioms OneCat.S052.ar_odd_le
#print axioms OneCat.S052.ar_even_le
#print axioms OneCat.S052.thm1_odd
#print axioms OneCat.S052.thm1_even
#print axioms OneCat.S052.agreeTT_iff
#print axioms OneCat.S052.GOKc_iff
#print axioms OneCat.S052.Gc_eq
#print axioms OneCat.S052.thm1_odd_report
#print axioms OneCat.S052.thm1_even_report
#print axioms Theorems100.erdos_szekeres


/-! ### Separated sets and agreement on unions of blocks -/

open Finset

namespace OneCat

namespace S052

open BT

/-- In `T`, two distinct leaves of `A` form a triple with every leaf of `B`: the leaves of `A`
lie in a clade that contains no leaf of `B`. -/
def SepT (T : BT) (A B : Finset ℕ) : Prop :=
  ∀ x ∈ A, ∀ y ∈ A, ∀ z ∈ B, x ≠ y → T.trip x y z

lemma SepT.mono {T : BT} {A B A' B' : Finset ℕ} (h : SepT T A B) (hA : A' ⊆ A) (hB : B' ⊆ B) :
    SepT T A' B' := fun x hx y hy z hz hxy => h x (hA hx) y (hA hy) z (hB hz) hxy

/-- The `k` trees agree as rooted trees on `S` (all have the triples of `t 0`). -/
def RAg (t : ℕ → BT) (k : ℕ) (S : Finset ℕ) : Prop :=
  ∀ v < k, ∀ x ∈ S, ∀ y ∈ S, ∀ z ∈ S, x ≠ y → x ≠ z → y ≠ z →
    ((t v).trip x y z ↔ (t 0).trip x y z)

/-- The `k` trees agree as unrooted trees on `S` (all have the quartets of `t 0`). -/
def UAg (t : ℕ → BT) (k : ℕ) (S : Finset ℕ) : Prop :=
  ∀ v < k, ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, ∀ d ∈ S, a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d →
    ((t v).Qt a b c d ↔ (t 0).Qt a b c d)

lemma RAg.mono {t : ℕ → BT} {k : ℕ} {S S' : Finset ℕ} (h : RAg t k S) (hs : S' ⊆ S) :
    RAg t k S' := fun v hv x hx y hy z hz => h v hv x (hs hx) y (hs hy) z (hs hz)

lemma UAg.mono {t : ℕ → BT} {k : ℕ} {S S' : Finset ℕ} (h : UAg t k S) (hs : S' ⊆ S) :
    UAg t k S' := fun v hv a ha b hb c hc d hd =>
  h v hv a (hs ha) b (hs hb) c (hs hc) d (hs hd)

lemma uag_of_rag {t : ℕ → BT} {k : ℕ} {S : Finset ℕ} (h : RAg t k S) : UAg t k S := by
  intro v hv a ha b hb c hc d hd hab hac had hbc hbd hcd
  unfold Qt
  rw [h v hv a ha b hb c hc hab hac hbc, h v hv a ha b hb d hd hab had hbd,
    h v hv c hc d hd a ha hcd hac.symm had.symm, h v hv c hc d hd b hb hcd hbc.symm hbd.symm]

lemma rag_empty (t : ℕ → BT) (k : ℕ) : RAg t k ∅ := fun _ _ x hx => by simp at hx

lemma rag_single (t : ℕ → BT) (k : ℕ) (a : ℕ) : RAg t k {a} := by
  intro v hv x hx y hy z hz hxy
  simp only [mem_singleton] at hx hy hz
  subst hx; subst hy; exact absurd rfl hxy

/-- Replacing the third leaf of a triple by a leaf of the same clade. -/
lemma swap3 {T : BT} (hw : T.WF) {x x' y z : ℕ} (hyz : y ≠ z) (hxy : x ≠ y) (hxz : x ≠ z)
    (h1 : T.trip x x' y) (h2 : T.trip x x' z) (h : T.trip y z x) : T.trip y z x' := by
  have hx'y : x' ≠ y := trip_ne3 hw (trip_symm h1)
  have hx'z : x' ≠ z := trip_ne3 hw (trip_symm h2)
  obtain ⟨hy, hz, -⟩ := trip_mem h
  obtain ⟨-, hx', -⟩ := trip_mem h1
  rcases trip_total hw hy hz hx' hyz (Ne.symm hx'y) (Ne.symm hx'z) with h3 | h3 | h3
  · exact h3
  · have := trip_R1 hw (trip_symm h3) (trip_symm h2)
    exact (trip_excl hw hyz (Ne.symm hxy) (Ne.symm hxz) h this).elim
  · have := trip_R1 hw (trip_symm h3) (trip_symm h1)
    exact (trip_excl hw (Ne.symm hyz) (Ne.symm hxz) (Ne.symm hxy) (trip_symm h) this).elim

/-- In three pairwise separated, disjoint sets, a triple does not change when its leaves are
replaced by other leaves of the same sets. -/
lemma trip_blocks {T : BT} (hw : T.WF) {A B C : Finset ℕ}
    (_hAB : SepT T A B) (hAC : SepT T A C) (_hBA : SepT T B A) (hBC : SepT T B C)
    (hCA : SepT T C A) (hCB : SepT T C B) (dAB : Disjoint A B) (dAC : Disjoint A C)
    (dBC : Disjoint B C) {x x' y y' z z' : ℕ} (hx : x ∈ A) (hx' : x' ∈ A) (hy : y ∈ B)
    (hy' : y' ∈ B) (hz : z ∈ C) (hz' : z' ∈ C) : T.trip x y z → T.trip x' y' z' := by
  intro h
  have s1 : T.trip x' y z := by
    rcases eq_or_ne x x' with rfl | hne
    · exact h
    · exact trip_R1 hw (hAC x hx x' hx' z hz hne) h
  have s2 : T.trip x' y' z := by
    rcases eq_or_ne y y' with rfl | hne
    · exact s1
    · exact trip_symm (trip_R1 hw (hBC y hy y' hy' z hz hne) (trip_symm s1))
  rcases eq_or_ne z z' with rfl | hne
  · exact s2
  · have nxy : x' ≠ y' := fun e => disjoint_left.mp dAB hx' (e ▸ hy')
    have nzx : z ≠ x' := fun e => disjoint_left.mp dAC hx' (e ▸ hz)
    have nzy : z ≠ y' := fun e => disjoint_left.mp dBC hy' (e ▸ hz)
    exact swap3 hw nxy nzx nzy (hCA z hz z' hz' x' hx' hne) (hCB z hz z' hz' y' hy' hne) s2

section Blocks

variable {T : BT} {U R : Finset ℕ} {β : ℕ → Finset ℕ} {ρ : ℕ → ℕ}

/-- The hypotheses on blocks: every leaf of `U` lies in its block `β x`, together with its
representative `ρ x ∈ R`, and distinct blocks are disjoint and separated in `T`. -/
def BlockHyp (T : BT) (U R : Finset ℕ) (β : ℕ → Finset ℕ) (ρ : ℕ → ℕ) : Prop :=
  (∀ x ∈ U, x ∈ β x ∧ ρ x ∈ β x ∧ ρ x ∈ R) ∧
  ∀ x ∈ U, ∀ y ∈ U, β x ≠ β y → Disjoint (β x) (β y) ∧ SepT T (β x) (β y)

lemma bl_ne (_hB : BlockHyp T U R β ρ) {x y : ℕ} (_hx : x ∈ U) (hy : y ∈ U) (h : β x ≠ β y) :
    x ≠ y := by
  rintro rfl; exact h rfl

lemma bl_true (hB : BlockHyp T U R β ρ) {x y z : ℕ} (hx : x ∈ U) (hy : y ∈ U) (hz : z ∈ U)
    (hxy : x ≠ y) (h1 : β x = β y) (h2 : β z ≠ β x) : T.trip x y z := by
  have := (hB.2 x hx z hz (Ne.symm h2)).2
  exact this x (hB.1 x hx).1 y (h1 ▸ (hB.1 y hy).1) z (hB.1 z hz).1 hxy

lemma bl_false13 (hw : T.WF) (hB : BlockHyp T U R β ρ) {x y z : ℕ} (hx : x ∈ U) (hy : y ∈ U)
    (hz : z ∈ U) (hxz : x ≠ z) (h1 : β x = β z) (h2 : β y ≠ β x) : ¬ T.trip x y z := by
  intro h
  have h3 := bl_true hB hx hz hy hxz h1 h2
  exact trip_excl hw (bl_ne hB hx hy (Ne.symm h2)) hxz
    (bl_ne hB hy hz (h1 ▸ h2)) h h3

lemma bl_false23 (hw : T.WF) (hB : BlockHyp T U R β ρ) {x y z : ℕ} (hx : x ∈ U) (hy : y ∈ U)
    (hz : z ∈ U) (hyz : y ≠ z) (h1 : β y = β z) (h2 : β x ≠ β y) : ¬ T.trip x y z := by
  intro h
  have h3 := bl_true hB hy hz hx hyz h1 h2
  exact trip_excl hw (bl_ne hB hy hx (Ne.symm h2)) hyz (bl_ne hB hx hz (h1 ▸ h2)) (trip_symm h) h3

lemma bl_rep (hw : T.WF) (hB : BlockHyp T U R β ρ) {x y z : ℕ} (hx : x ∈ U) (hy : y ∈ U)
    (hz : z ∈ U) (h1 : β x ≠ β y) (h2 : β x ≠ β z) (h3 : β y ≠ β z) :
    T.trip x y z ↔ T.trip (ρ x) (ρ y) (ρ z) := by
  obtain ⟨d12, s12⟩ := hB.2 x hx y hy h1
  obtain ⟨d13, s13⟩ := hB.2 x hx z hz h2
  obtain ⟨d23, s23⟩ := hB.2 y hy z hz h3
  obtain ⟨-, s21⟩ := hB.2 y hy x hx (Ne.symm h1)
  obtain ⟨-, s31⟩ := hB.2 z hz x hx (Ne.symm h2)
  obtain ⟨-, s32⟩ := hB.2 z hz y hy (Ne.symm h3)
  have mx := hB.1 x hx
  have my := hB.1 y hy
  have mz := hB.1 z hz
  constructor
  · exact trip_blocks hw s12 s13 s21 s23 s31 s32 d12 d13 d23 mx.1 mx.2.1 my.1 my.2.1 mz.1 mz.2.1
  · exact trip_blocks hw s12 s13 s21 s23 s31 s32 d12 d13 d23 mx.2.1 mx.1 my.2.1 my.1 mz.2.1 mz.1

/-- The quartets of `T` on `U` in terms of blocks. -/
lemma bl_qt (hw : T.WF) (hB : BlockHyp T U R β ρ) {a b c d : ℕ} (ha : a ∈ U) (hb : b ∈ U)
    (hc : c ∈ U) (hd : d ∈ U) (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d) (hbc : b ≠ c)
    (hbd : b ≠ d) (_hcd : c ≠ d) :
    (β a = β b → β c ≠ β a → β d ≠ β a → T.Qt a b c d) ∧
    (β a = β b → β c = β a → β d ≠ β a → (T.Qt a b c d ↔ T.trip a b c)) ∧
    (β a = β b → β c ≠ β a → β d = β a → (T.Qt a b c d ↔ T.trip a b d)) ∧
    (β a ≠ β b → β c ≠ β d → (β a = β c ∨ β a = β d ∨ β b = β c ∨ β b = β d) →
      ¬ T.Qt a b c d) := by
  refine ⟨fun h1 h2 h3 => Or.inl ⟨bl_true hB ha hb hc hab h1 h2, bl_true hB ha hb hd hab h1 h3⟩,
    fun h1 h2 h3 => ?_, fun h1 h2 h3 => ?_, fun h1 h2 h3 => ?_⟩
  · have t1 := bl_true hB ha hb hd hab h1 h3
    have t2 := bl_false13 hw hB hc hd ha (Ne.symm hac) h2 (by rw [h2]; exact h3)
    unfold Qt; tauto
  · have t1 := bl_true hB ha hb hc hab h1 h2
    unfold Qt
    constructor
    · rintro (⟨-, h⟩ | ⟨h, -⟩)
      · exact h
      · exact absurd h (bl_false23 hw hB hc hd ha had.symm h3 (fun e => h2 (e.trans h3)))
    · intro h; exact Or.inl ⟨t1, h⟩
  · unfold Qt
    rintro (⟨h4, h5⟩ | ⟨h4, h5⟩)
    · rcases h3 with e | e | e | e
      · exact bl_false13 hw hB ha hb hc hac e (Ne.symm h1) h4
      · exact bl_false13 hw hB ha hb hd had e (Ne.symm h1) h5
      · exact bl_false23 hw hB ha hb hc hbc e h1 h4
      · exact bl_false23 hw hB ha hb hd hbd e h1 h5
    · rcases h3 with e | e | e | e
      · exact bl_false13 hw hB hc hd ha (Ne.symm hac) e.symm (fun e' => h2 e'.symm) h4
      · exact bl_false23 hw hB hc hd ha had.symm e.symm h2 h4
      · exact bl_false13 hw hB hc hd hb (Ne.symm hbc) e.symm (fun e' => h2 e'.symm) h5
      · exact bl_false23 hw hB hc hd hb hbd.symm e.symm h2 h5

end Blocks

end S052

end OneCat

/-! ### Agreement on unions of blocks -/

open Finset

namespace OneCat

namespace S052

open BT

lemma qt_swap (T : BT) (a b c d : ℕ) : T.Qt a b c d ↔ T.Qt c d a b := by
  unfold Qt; exact or_comm

section Blocks

variable {T T' : BT} {U R : Finset ℕ} {β : ℕ → Finset ℕ} {ρ : ℕ → ℕ}

lemma qt_blocks (hw : T.WF) (hw' : T'.WF) (hB : BlockHyp T U R β ρ) (hB' : BlockHyp T' U R β ρ)
    (hin : ∀ x ∈ U, ∀ y ∈ U, ∀ z ∈ U, x ≠ y → x ≠ z → y ≠ z → β x = β y → β y = β z →
      (T.trip x y z ↔ T'.trip x y z))
    (hR : ∀ a ∈ R, ∀ b ∈ R, ∀ c ∈ R, ∀ d ∈ R, a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d →
      (T.Qt a b c d ↔ T'.Qt a b c d))
    {a b c d : ℕ} (ha : a ∈ U) (hb : b ∈ U) (hc : c ∈ U) (hd : d ∈ U) (hab : a ≠ b) (hac : a ≠ c)
    (had : a ≠ d) (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d) :
    T.Qt a b c d ↔ T'.Qt a b c d := by
  have q := bl_qt hw hB ha hb hc hd hab hac had hbc hbd hcd
  have q' := bl_qt hw' hB' ha hb hc hd hab hac had hbc hbd hcd
  have qs := bl_qt hw hB hc hd ha hb hcd hac.symm hbc.symm had.symm hbd.symm hab
  have qs' := bl_qt hw' hB' hc hd ha hb hcd hac.symm hbc.symm had.symm hbd.symm hab
  by_cases h1 : β a = β b
  · by_cases h2 : β c = β a
    · by_cases h3 : β d = β a
      · unfold Qt
        rw [hin a ha b hb c hc hab hac hbc h1 (h1.symm.trans h2.symm),
          hin a ha b hb d hd hab had hbd h1 (h1.symm.trans h3.symm),
          hin c hc d hd a ha hcd hac.symm had.symm (h2.trans h3.symm) h3,
          hin c hc d hd b hb hcd hbc.symm hbd.symm (h2.trans h3.symm) (h3.trans h1)]
      · rw [q.2.1 h1 h2 h3, q'.2.1 h1 h2 h3]
        exact hin a ha b hb c hc hab hac hbc h1 (h1.symm.trans h2.symm)
    · by_cases h3 : β d = β a
      · rw [q.2.2.1 h1 h2 h3, q'.2.2.1 h1 h2 h3]
        exact hin a ha b hb d hd hab had hbd h1 (h1.symm.trans h3.symm)
      · exact iff_of_true (q.1 h1 h2 h3) (q'.1 h1 h2 h3)
  · by_cases h4 : β c = β d
    · rw [qt_swap T, qt_swap T']
      by_cases h2 : β a = β c
      · have h3 : β b ≠ β c := fun e => h1 (h2.trans e.symm)
        rw [qs.2.1 h4 h2 h3, qs'.2.1 h4 h2 h3]
        exact hin c hc d hd a ha hcd hac.symm had.symm h4 (h4.symm.trans h2.symm)
      · by_cases h3 : β b = β c
        · rw [qs.2.2.1 h4 h2 h3, qs'.2.2.1 h4 h2 h3]
          exact hin c hc d hd b hb hcd hbc.symm hbd.symm h4 (h4.symm.trans h3.symm)
        · exact iff_of_true (qs.1 h4 h2 h3) (qs'.1 h4 h2 h3)
    · by_cases hx : β a = β c ∨ β a = β d ∨ β b = β c ∨ β b = β d
      · exact iff_of_false (q.2.2.2 h1 h4 hx) (q'.2.2.2 h1 h4 hx)
      · push Not at hx
        obtain ⟨n1, n2, n3, n4⟩ := hx
        have r : ∀ {x y : ℕ}, x ∈ U → y ∈ U → β x ≠ β y → ρ x ≠ ρ y := fun hx hy hne e =>
          disjoint_left.mp (hB.2 _ hx _ hy hne).1 (hB.1 _ hx).2.1 (e ▸ (hB.1 _ hy).2.1)
        have e1 : T.Qt a b c d ↔ T.Qt (ρ a) (ρ b) (ρ c) (ρ d) := by
          unfold Qt
          rw [bl_rep hw hB ha hb hc h1 n1 n3, bl_rep hw hB ha hb hd h1 n2 n4,
            bl_rep hw hB hc hd ha h4 (Ne.symm n1) (Ne.symm n2),
            bl_rep hw hB hc hd hb h4 (Ne.symm n3) (Ne.symm n4)]
        have e2 : T'.Qt a b c d ↔ T'.Qt (ρ a) (ρ b) (ρ c) (ρ d) := by
          unfold Qt
          rw [bl_rep hw' hB' ha hb hc h1 n1 n3, bl_rep hw' hB' ha hb hd h1 n2 n4,
            bl_rep hw' hB' hc hd ha h4 (Ne.symm n1) (Ne.symm n2),
            bl_rep hw' hB' hc hd hb h4 (Ne.symm n3) (Ne.symm n4)]
        rw [e1, e2]
        exact hR _ (hB.1 a ha).2.2 _ (hB.1 b hb).2.2 _ (hB.1 c hc).2.2 _ (hB.1 d hd).2.2
          (r ha hb h1) (r ha hc n1) (r ha hd n2) (r hb hc n3) (r hb hd n4) (r hc hd h4)

end Blocks

/-- **Agreement on a union of blocks.** If distinct blocks are disjoint and separated in every
tree, the trees agree as rooted trees inside every block, and they agree as unrooted trees on a
set of representatives, then they agree as unrooted trees on the union. -/
theorem uag_blocks {t : ℕ → BT} {k : ℕ} (hk : 1 ≤ k) (hw : ∀ v < k, (t v).WF) {U R : Finset ℕ}
    {β : ℕ → Finset ℕ} {ρ : ℕ → ℕ} (hB : ∀ v < k, BlockHyp (t v) U R β ρ)
    (hin : ∀ x ∈ U, ∀ y ∈ U, ∀ z ∈ U, x ≠ y → x ≠ z → y ≠ z → β x = β y → β y = β z →
      ∀ v < k, ((t v).trip x y z ↔ (t 0).trip x y z))
    (hR : UAg t k R) : UAg t k U :=
  fun v hv _ ha _ hb _ hc _ hd hab hac had hbc hbd hcd =>
    qt_blocks (hw v hv) (hw 0 hk) (hB v hv) (hB 0 hk)
      (fun x hx y hy z hz h1 h2 h3 e1 e2 => hin x hx y hy z hz h1 h2 h3 e1 e2 v hv)
      (fun a ha b hb c hc d hd => hR v hv a ha b hb c hc d hd) ha hb hc hd hab hac had hbc hbd hcd

/-- Rooted agreement on the union of two separated sets. -/
theorem rag_union {t : ℕ → BT} {k : ℕ} (hk : 1 ≤ k) (hw : ∀ v < k, (t v).WF) {S1 S2 : Finset ℕ}
    (hd : Disjoint S1 S2) (hs : ∀ v < k, SepT (t v) S1 S2 ∧ SepT (t v) S2 S1)
    (h1 : RAg t k S1) (h2 : RAg t k S2) : RAg t k (S1 ∪ S2) := by
  classical
  obtain ⟨β, hβ⟩ : ∃ β : ℕ → Finset ℕ, β = fun x => if x ∈ S1 then S1 else S2 := ⟨_, rfl⟩
  have memb : ∀ {a}, a ∈ S1 ∪ S2 → (β a = S1 ∧ a ∈ S1) ∨ (β a = S2 ∧ a ∈ S2) := by
    intro a ha
    by_cases h : a ∈ S1
    · left; exact ⟨by rw [hβ]; exact if_pos h, h⟩
    · right; exact ⟨by rw [hβ]; exact if_neg h, (mem_union.mp ha).resolve_left h⟩
  have hB : ∀ v < k, BlockHyp (t v) (S1 ∪ S2) (S1 ∪ S2) β id := by
    intro v hv
    refine ⟨fun x hx => ?_, fun x hx y hy hxy => ?_⟩
    · have : x ∈ β x := by
        rcases memb hx with ⟨e, m⟩ | ⟨e, m⟩ <;> rw [e] <;> exact m
      exact ⟨this, this, hx⟩
    · rcases memb hx with ⟨ex, -⟩ | ⟨ex, -⟩ <;> rcases memb hy with ⟨ey, -⟩ | ⟨ey, -⟩ <;>
        rw [ex, ey] at hxy ⊢
      · exact absurd rfl hxy
      · exact ⟨hd, (hs v hv).1⟩
      · exact ⟨hd.symm, (hs v hv).2⟩
      · exact absurd rfl hxy
  intro v hv x hx y hy z hz hxy hxz hyz
  have q := hB v hv
  have q0 := hB 0 hk
  have mem : ∀ {a}, a ∈ S1 ∪ S2 → a ∈ β a := fun ha => (q.1 _ ha).1
  by_cases e1 : β x = β y
  · by_cases e2 : β y = β z
    · have my : y ∈ β x := e1 ▸ mem hy
      have mz : z ∈ β x := (e1.trans e2) ▸ mem hz
      rcases memb hx with ⟨ex, mx⟩ | ⟨ex, mx⟩ <;> rw [ex] at my mz
      · exact h1 v hv x mx y my z mz hxy hxz hyz
      · exact h2 v hv x mx y my z mz hxy hxz hyz
    · exact iff_of_true (bl_true q hx hy hz hxy e1 (fun e => e2 (e1 ▸ e.symm)))
        (bl_true q0 hx hy hz hxy e1 (fun e => e2 (e1 ▸ e.symm)))
  · by_cases e2 : β x = β z
    · exact iff_of_false (bl_false13 (hw v hv) q hx hy hz hxz e2 (fun e => e1 e.symm))
        (bl_false13 (hw 0 hk) q0 hx hy hz hxz e2 (fun e => e1 e.symm))
    · by_cases e3 : β y = β z
      · exact iff_of_false (bl_false23 (hw v hv) q hx hy hz hyz e3 e1)
          (bl_false23 (hw 0 hk) q0 hx hy hz hyz e3 e1)
      · exfalso
        rcases memb hx with ⟨bx, -⟩ | ⟨bx, -⟩ <;> rcases memb hy with ⟨by', -⟩ | ⟨by', -⟩ <;>
          rcases memb hz with ⟨bz, -⟩ | ⟨bz, -⟩ <;>
          (first | exact e1 (bx.trans by'.symm) | exact e2 (bx.trans bz.symm) | exact e3 (by'.trans bz.symm))

end S052

end OneCat

/-! ### Classes and groups of a tree on a set of leaves -/

open Finset

namespace OneCat

namespace S052

open BT Classical

/-- The class spanned by `T` on `X` (empty if `T` has no leaf in `X`). -/
noncomputable def topc (X : Finset ℕ) (T : BT) : Finset (Finset ℕ) :=
  if (T.leaves ∩ X).Nonempty then {T.leaves ∩ X} else ∅

/-- The `τ`-classes of `T` on `X`: the maximal sets `leaves(v) ∩ X` with at most `τ` elements,
for the vertices `v` of `T`. -/
noncomputable def cls (τ : ℝ) (X : Finset ℕ) : BT → Finset (Finset ℕ)
  | leaf a => topc X (leaf a)
  | node l r => if (((node l r).leaves ∩ X).card : ℝ) ≤ τ then topc X (node l r)
      else cls τ X l ∪ cls τ X r

/-- `T` is heavy: it has more than `τ` leaves in `X`. -/
def Heavy (τ : ℝ) (X : Finset ℕ) (T : BT) : Prop := τ < ((T.leaves ∩ X).card : ℝ)

lemma mem_topc {X : Finset ℕ} {T : BT} {C : Finset ℕ} : C ∈ topc X T ↔
    C = T.leaves ∩ X ∧ (T.leaves ∩ X).Nonempty := by
  unfold topc; split_ifs with h <;> simp [h]

lemma cls_light {τ : ℝ} (_hτ : 1 ≤ τ) {X : Finset ℕ} {T : BT} (h : ¬ Heavy τ X T) :
    cls τ X T = topc X T := by
  cases T with
  | leaf a => rfl
  | node l r => unfold Heavy at h; simp only [cls]; rw [if_pos (not_lt.mp h)]

lemma cls_heavy {τ : ℝ} {X : Finset ℕ} {l r : BT} (h : Heavy τ X (node l r)) :
    cls τ X (node l r) = cls τ X l ∪ cls τ X r := by
  unfold Heavy at h; simp only [cls]; rw [if_neg (not_le.mpr h)]

lemma not_heavy_leaf {τ : ℝ} (hτ : 1 ≤ τ) (X : Finset ℕ) (a : ℕ) : ¬ Heavy τ X (leaf a) := by
  unfold Heavy
  have : ((leaf a).leaves ∩ X).card ≤ 1 := by
    rw [leaves_leaf]; exact (card_le_card inter_subset_left).trans (by simp)
  have : (((leaf a).leaves ∩ X).card : ℝ) ≤ 1 := by exact_mod_cast this
  linarith

lemma card_node_inter {l r : BT} (hd : Disjoint l.leaves r.leaves) (X : Finset ℕ) :
    ((node l r).leaves ∩ X).card = (l.leaves ∩ X).card + (r.leaves ∩ X).card := by
  rw [leaves_node, union_inter_distrib_right]
  exact card_union_of_disjoint (disjoint_of_subset_left inter_subset_left
    (disjoint_of_subset_right inter_subset_left hd))

lemma cls_sub {τ : ℝ} {X : Finset ℕ} : ∀ {T : BT} {C : Finset ℕ}, C ∈ cls τ X T →
    C.Nonempty ∧ C ⊆ X ∧ C ⊆ T.leaves
  | leaf a, C, h => by
    obtain ⟨rfl, hne⟩ := mem_topc.mp h
    exact ⟨hne, inter_subset_right, inter_subset_left⟩
  | node l r, C, h => by
    simp only [cls] at h
    split_ifs at h
    · obtain ⟨rfl, hne⟩ := mem_topc.mp h
      exact ⟨hne, inter_subset_right, inter_subset_left⟩
    · rcases mem_union.mp h with h | h
      · obtain ⟨a, b, c⟩ := cls_sub h
        exact ⟨a, b, c.trans (by simp)⟩
      · obtain ⟨a, b, c⟩ := cls_sub h
        exact ⟨a, b, c.trans (by simp)⟩

lemma cls_cover {τ : ℝ} {X : Finset ℕ} : ∀ {T : BT} {x : ℕ}, x ∈ T.leaves → x ∈ X →
    ∃ C ∈ cls τ X T, x ∈ C
  | leaf a, x, hx, hX => ⟨(leaf a).leaves ∩ X, mem_topc.mpr ⟨rfl, ⟨x, mem_inter.mpr ⟨hx, hX⟩⟩⟩,
      mem_inter.mpr ⟨hx, hX⟩⟩
  | node l r, x, hx, hX => by
    simp only [cls]
    split_ifs
    · exact ⟨_, mem_topc.mpr ⟨rfl, ⟨x, mem_inter.mpr ⟨hx, hX⟩⟩⟩, mem_inter.mpr ⟨hx, hX⟩⟩
    · rcases mem_union.mp hx with h | h
      · obtain ⟨C, hC, hxC⟩ := cls_cover h hX
        exact ⟨C, mem_union_left _ hC, hxC⟩
      · obtain ⟨C, hC, hxC⟩ := cls_cover h hX
        exact ⟨C, mem_union_right _ hC, hxC⟩

lemma cls_card {τ : ℝ} (hτ : 1 ≤ τ) {X : Finset ℕ} : ∀ {T : BT} {C : Finset ℕ},
    C ∈ cls τ X T → (C.card : ℝ) ≤ τ
  | leaf a, C, h => by
    obtain ⟨rfl, -⟩ := mem_topc.mp h
    have : ((leaf a).leaves ∩ X).card ≤ 1 := by
      rw [leaves_leaf]; exact (card_le_card inter_subset_left).trans (by simp)
    have : (((leaf a).leaves ∩ X).card : ℝ) ≤ 1 := by exact_mod_cast this
    linarith
  | node l r, C, h => by
    simp only [cls] at h
    split_ifs at h with h1
    · obtain ⟨rfl, -⟩ := mem_topc.mp h; exact h1
    · rcases mem_union.mp h with h | h
      · exact cls_card hτ h
      · exact cls_card hτ h

lemma cls_sep {τ : ℝ} {X : Finset ℕ} : ∀ {T : BT}, T.WF → ∀ {C D : Finset ℕ},
    C ∈ cls τ X T → D ∈ cls τ X T → C ≠ D → Disjoint C D ∧ SepT T C D
  | leaf a, _, C, D, hC, hD, hne => by
    obtain ⟨rfl, -⟩ := mem_topc.mp hC
    obtain ⟨rfl, -⟩ := mem_topc.mp hD
    exact absurd rfl hne
  | node l r, ⟨wl, wr, hd⟩, C, D, hC, hD, hne => by
    simp only [cls] at hC hD
    split_ifs at hC hD
    · obtain ⟨rfl, -⟩ := mem_topc.mp hC
      obtain ⟨rfl, -⟩ := mem_topc.mp hD
      exact absurd rfl hne
    · rcases mem_union.mp hC with hC | hC <;> rcases mem_union.mp hD with hD | hD
      · obtain ⟨h1, h2⟩ := cls_sep wl hC hD hne
        obtain ⟨-, -, sC⟩ := cls_sub hC
        obtain ⟨-, -, sD⟩ := cls_sub hD
        exact ⟨h1, fun x hx y hy z hz hxy =>
          (trip_LLL (sC hx) (sC hy) (sD hz) hd).mpr (h2 x hx y hy z hz hxy)⟩
      · obtain ⟨-, -, sC⟩ := cls_sub hC
        obtain ⟨-, -, sD⟩ := cls_sub hD
        exact ⟨disjoint_of_subset_left sC (disjoint_of_subset_right sD hd),
          fun x hx y hy z hz _ => trip_LLR (sC hx) (sC hy) (sD hz)⟩
      · obtain ⟨-, -, sC⟩ := cls_sub hC
        obtain ⟨-, -, sD⟩ := cls_sub hD
        exact ⟨disjoint_of_subset_left sC (disjoint_of_subset_right sD hd.symm),
          fun x hx y hy z hz _ => trip_RRL (sC hx) (sC hy) (sD hz)⟩
      · obtain ⟨h1, h2⟩ := cls_sep wr hC hD hne
        obtain ⟨-, -, sC⟩ := cls_sub hC
        obtain ⟨-, -, sD⟩ := cls_sub hD
        exact ⟨h1, fun x hx y hy z hz hxy =>
          (trip_RRR (sC hx) (sC hy) (sD hz) hd).mpr (h2 x hx y hy z hz hxy)⟩

/-- In a plane tree the classes are intervals of `X`. -/
lemma cls_convex {τ : ℝ} {X : Finset ℕ} : ∀ {T : BT}, Plane T → ∀ {C : Finset ℕ},
    C ∈ cls τ X T → ∀ a ∈ C, ∀ c ∈ C, ∀ b ∈ X, b ∈ T.leaves → a < b → b < c → b ∈ C
  | leaf x, _, C, hC, a, ha, c, hc, b, hb, hbT, h1, h2 => by
    obtain ⟨rfl, -⟩ := mem_topc.mp hC
    exact mem_inter.mpr ⟨hbT, hb⟩
  | node l r, ⟨pl, pr, hlr⟩, C, hC, a, ha, c, hc, b, hb, hbT, h1, h2 => by
    simp only [cls] at hC
    split_ifs at hC
    · obtain ⟨rfl, -⟩ := mem_topc.mp hC
      exact mem_inter.mpr ⟨hbT, hb⟩
    · rcases mem_union.mp hC with hC | hC
      · obtain ⟨-, -, sC⟩ := cls_sub hC
        rcases mem_union.mp hbT with hbl | hbr
        · exact cls_convex pl hC a ha c hc b hb hbl h1 h2
        · exact absurd (hlr c (sC hc) b hbr) (by omega)
      · obtain ⟨-, -, sC⟩ := cls_sub hC
        rcases mem_union.mp hbT with hbl | hbr
        · exact absurd (hlr b hbl a (sC ha)) (by omega)
        · exact cls_convex pr hC a ha c hc b hb hbr h1 h2

lemma cls_light_sub {τ : ℝ} (hτ : 1 ≤ τ) {X : Finset ℕ} {T : BT} (h : ¬ Heavy τ X T)
    {C D : Finset ℕ} (hC : C ∈ cls τ X T) (hD : D ∈ cls τ X T) : C = D := by
  rw [cls_light hτ h] at hC hD
  exact (mem_topc.mp hC).1.trans (mem_topc.mp hD).1.symm

/-! #### Groups -/

/-- Leaves from three distinct sets of `F` form triples of type L. -/
def FamInc (T : BT) (F : Finset (Finset ℕ)) : Prop :=
  ∀ A ∈ F, ∀ B ∈ F, ∀ C ∈ F, A ≠ B → A ≠ C → B ≠ C →
    ∀ u ∈ A, ∀ v ∈ B, ∀ w ∈ C, u < v → u < w → T.trip v w u

/-- Leaves from three distinct sets of `F` form triples of type R. -/
def FamDec (T : BT) (F : Finset (Finset ℕ)) : Prop :=
  ∀ A ∈ F, ∀ B ∈ F, ∀ C ∈ F, A ≠ B → A ≠ C → B ≠ C →
    ∀ u ∈ A, ∀ v ∈ B, ∀ w ∈ C, v < u → w < u → T.trip v w u

/-- The groups of the chain that starts at `T` (left and right children) and the groups of the
chains below it. -/
noncomputable def gr (τ : ℝ) (X : Finset ℕ) :
    BT → Finset (Finset ℕ) × Finset (Finset ℕ) × List (Finset (Finset ℕ))
  | leaf _ => (∅, ∅, [])
  | node l r =>
    if τ < ((l.leaves ∩ X).card : ℝ) then
      (if τ < ((r.leaves ∩ X).card : ℝ) then
        (∅, ∅, ((gr τ X l).1 :: (gr τ X l).2.1 :: (gr τ X l).2.2) ++
          ((gr τ X r).1 :: (gr τ X r).2.1 :: (gr τ X r).2.2))
      else ((gr τ X l).1, (gr τ X l).2.1 ∪ cls τ X r, (gr τ X l).2.2))
    else
      (if τ < ((r.leaves ∩ X).card : ℝ) then
        ((gr τ X r).1 ∪ cls τ X l, (gr τ X r).2.1, (gr τ X r).2.2)
      else (cls τ X l, cls τ X r, []))

/-- All groups of `T`. -/
noncomputable def allg (τ : ℝ) (X : Finset ℕ) (T : BT) : List (Finset (Finset ℕ)) :=
  (gr τ X T).1 :: (gr τ X T).2.1 :: (gr τ X T).2.2

lemma gr_node (τ : ℝ) (X : Finset ℕ) (l r : BT) : gr τ X (node l r) =
    if Heavy τ X l then
      (if Heavy τ X r then (∅, ∅, allg τ X l ++ allg τ X r)
      else ((gr τ X l).1, (gr τ X l).2.1 ∪ cls τ X r, (gr τ X l).2.2))
    else
      (if Heavy τ X r then ((gr τ X r).1 ∪ cls τ X l, (gr τ X r).2.1, (gr τ X r).2.2)
      else (cls τ X l, cls τ X r, [])) := rfl

lemma allg_sub {τ : ℝ} (hτ : 1 ≤ τ) {X : Finset ℕ} : ∀ {T : BT}, Heavy τ X T →
    ∀ G ∈ allg τ X T, G ⊆ cls τ X T
  | leaf a, h, _, _ => absurd h (not_heavy_leaf hτ X a)
  | node l r, h, G, hG => by
    rw [cls_heavy h]
    unfold allg at hG
    rw [gr_node] at hG
    by_cases hl : Heavy τ X l <;> by_cases hr : Heavy τ X r <;>
      simp only [hl, hr, if_true, if_false, List.mem_cons, List.mem_append] at hG
    · rcases hG with rfl | rfl | hG | hG
      · exact empty_subset _
      · exact empty_subset _
      · exact (allg_sub hτ hl G hG).trans subset_union_left
      · exact (allg_sub hτ hr G hG).trans subset_union_right
    · rcases hG with rfl | rfl | hG
      · exact (allg_sub hτ hl _ (by simp [allg])).trans subset_union_left
      · exact union_subset_union (allg_sub hτ hl _ (by simp [allg])) subset_rfl
      · exact (allg_sub hτ hl G (by simp [allg, hG])).trans subset_union_left
    · rcases hG with rfl | rfl | hG
      · rw [union_comm]; exact union_subset_union subset_rfl (allg_sub hτ hr _ (by simp [allg]))
      · exact (allg_sub hτ hr _ (by simp [allg])).trans subset_union_right
      · exact (allg_sub hτ hr G (by simp [allg, hG])).trans subset_union_right
    · rcases hG with rfl | rfl | hG
      · exact subset_union_left
      · exact subset_union_right
      · simp at hG

lemma allg_cover {τ : ℝ} (hτ : 1 ≤ τ) {X : Finset ℕ} : ∀ {T : BT}, Heavy τ X T →
    ∀ C ∈ cls τ X T, ∃ G ∈ allg τ X T, C ∈ G
  | leaf a, h, _, _ => absurd h (not_heavy_leaf hτ X a)
  | node l r, h, C, hC => by
    rw [cls_heavy h] at hC
    unfold allg
    rw [gr_node]
    by_cases hl : Heavy τ X l <;> by_cases hr : Heavy τ X r <;> simp only [hl, hr, if_true, if_false]
    · rcases mem_union.mp hC with hC | hC
      · obtain ⟨G, hG, hCG⟩ := allg_cover hτ hl C hC
        exact ⟨G, by simp [hG], hCG⟩
      · obtain ⟨G, hG, hCG⟩ := allg_cover hτ hr C hC
        exact ⟨G, by simp [hG], hCG⟩
    · rcases mem_union.mp hC with hC | hC
      · obtain ⟨G, hG, hCG⟩ := allg_cover hτ hl C hC
        unfold allg at hG
        simp only [List.mem_cons] at hG
        rcases hG with rfl | rfl | hG
        · exact ⟨(gr τ X l).1, by simp, hCG⟩
        · exact ⟨(gr τ X l).2.1 ∪ cls τ X r, by simp, mem_union_left _ hCG⟩
        · exact ⟨G, by simp [hG], hCG⟩
      · exact ⟨(gr τ X l).2.1 ∪ cls τ X r, by simp, mem_union_right _ hC⟩
    · rcases mem_union.mp hC with hC | hC
      · exact ⟨(gr τ X r).1 ∪ cls τ X l, by simp, mem_union_right _ hC⟩
      · obtain ⟨G, hG, hCG⟩ := allg_cover hτ hr C hC
        unfold allg at hG
        simp only [List.mem_cons] at hG
        rcases hG with rfl | rfl | hG
        · exact ⟨(gr τ X r).1 ∪ cls τ X l, by simp, mem_union_left _ hCG⟩
        · exact ⟨(gr τ X r).2.1, by simp, hCG⟩
        · exact ⟨G, by simp [hG], hCG⟩
    · rcases mem_union.mp hC with hC | hC
      · exact ⟨cls τ X l, by simp, hC⟩
      · exact ⟨cls τ X r, by simp, hC⟩

lemma allg_count {τ : ℝ} (hτ : 1 ≤ τ) {X : Finset ℕ} : ∀ {T : BT}, T.WF → Heavy τ X T →
    ((allg τ X T).length : ℝ) * τ + 2 * τ ≤ 4 * ((T.leaves ∩ X).card : ℝ)
  | leaf a, _, h => absurd h (not_heavy_leaf hτ X a)
  | node l r, ⟨wl, wr, hd⟩, h => by
    have hc := card_node_inter hd X
    have hc' : (((node l r).leaves ∩ X).card : ℝ) = ((l.leaves ∩ X).card : ℝ) +
        ((r.leaves ∩ X).card : ℝ) := by exact_mod_cast hc
    rw [hc']
    have h0 : (0 : ℝ) ≤ ((l.leaves ∩ X).card : ℝ) := Nat.cast_nonneg _
    have h0' : (0 : ℝ) ≤ ((r.leaves ∩ X).card : ℝ) := Nat.cast_nonneg _
    unfold allg
    rw [gr_node]
    by_cases hl : Heavy τ X l <;> by_cases hr : Heavy τ X r <;>
      simp only [hl, hr, if_true, if_false, List.length_cons, List.length_append, List.length_nil]
    · have i1 := allg_count hτ wl hl
      have i2 := allg_count hτ wr hr
      push_cast at i1 i2 ⊢
      nlinarith
    · have i1 := allg_count hτ wl hl
      unfold allg at i1
      simp only [List.length_cons] at i1
      push_cast at i1 ⊢
      nlinarith
    · have i2 := allg_count hτ wr hr
      unfold allg at i2
      simp only [List.length_cons] at i2
      push_cast at i2 ⊢
      nlinarith
    · unfold Heavy at h
      rw [hc'] at h
      push_cast
      linarith

lemma famInc_lift_l {l r : BT} (hd : Disjoint l.leaves r.leaves) {F : Finset (Finset ℕ)}
    (hF : ∀ A ∈ F, A ⊆ l.leaves) (h : FamInc l F) : FamInc (node l r) F :=
  fun A hA B hB C hC h1 h2 h3 u hu v hv w hw e1 e2 =>
    (trip_LLL (hF B hB hv) (hF C hC hw) (hF A hA hu) hd).mpr (h A hA B hB C hC h1 h2 h3 u hu v hv w hw e1 e2)

lemma famInc_lift_r {l r : BT} (hd : Disjoint l.leaves r.leaves) {F : Finset (Finset ℕ)}
    (hF : ∀ A ∈ F, A ⊆ r.leaves) (h : FamInc r F) : FamInc (node l r) F :=
  fun A hA B hB C hC h1 h2 h3 u hu v hv w hw e1 e2 =>
    (trip_RRR (hF B hB hv) (hF C hC hw) (hF A hA hu) hd).mpr (h A hA B hB C hC h1 h2 h3 u hu v hv w hw e1 e2)

lemma famDec_lift_l {l r : BT} (hd : Disjoint l.leaves r.leaves) {F : Finset (Finset ℕ)}
    (hF : ∀ A ∈ F, A ⊆ l.leaves) (h : FamDec l F) : FamDec (node l r) F :=
  fun A hA B hB C hC h1 h2 h3 u hu v hv w hw e1 e2 =>
    (trip_LLL (hF B hB hv) (hF C hC hw) (hF A hA hu) hd).mpr (h A hA B hB C hC h1 h2 h3 u hu v hv w hw e1 e2)

lemma famDec_lift_r {l r : BT} (hd : Disjoint l.leaves r.leaves) {F : Finset (Finset ℕ)}
    (hF : ∀ A ∈ F, A ⊆ r.leaves) (h : FamDec r F) : FamDec (node l r) F :=
  fun A hA B hB C hC h1 h2 h3 u hu v hv w hw e1 e2 =>
    (trip_RRR (hF B hB hv) (hF C hC hw) (hF A hA hu) hd).mpr (h A hA B hB C hC h1 h2 h3 u hu v hv w hw e1 e2)

lemma famInc_sub {F : Finset (Finset ℕ)} (h : ∀ A ∈ F, ∀ B ∈ F, A = B) (T : BT) : FamInc T F :=
  fun A hA B hB _ _ h1 => absurd (h A hA B hB) h1

lemma famDec_sub {F : Finset (Finset ℕ)} (h : ∀ A ∈ F, ∀ B ∈ F, A = B) (T : BT) : FamDec T F :=
  fun A hA B hB _ _ h1 => absurd (h A hA B hB) h1

lemma allg_leaves {τ : ℝ} (hτ : 1 ≤ τ) {X : Finset ℕ} {T : BT} (h : Heavy τ X T) :
    ∀ G ∈ allg τ X T, ∀ A ∈ G, A ⊆ T.leaves :=
  fun G hG _ hA => (cls_sub (allg_sub hτ h G hG hA)).2.2

lemma gr_mono {τ : ℝ} (hτ : 1 ≤ τ) {X : Finset ℕ} : ∀ {T : BT}, T.WF → Plane T → Heavy τ X T →
    FamInc T (gr τ X T).1 ∧ FamDec T (gr τ X T).2.1 ∧
      ∀ G ∈ (gr τ X T).2.2, FamInc T G ∨ FamDec T G
  | leaf a, _, _, h => absurd h (not_heavy_leaf hτ X a)
  | node l r, ⟨wl, wr, hd⟩, ⟨pl, pr, hlr⟩, h => by
    rw [gr_node]
    by_cases hl : Heavy τ X l <;> by_cases hr : Heavy τ X r <;> simp only [hl, hr, if_true, if_false]
    · refine ⟨famInc_sub (by simp) _, famDec_sub (by simp) _, fun G hG => ?_⟩
      rcases List.mem_append.mp hG with hG | hG
      · have ih := gr_mono hτ wl pl hl
        have sl := allg_leaves hτ hl G hG
        unfold allg at hG
        simp only [List.mem_cons] at hG
        rcases hG with rfl | rfl | hG
        · exact Or.inl (famInc_lift_l hd sl ih.1)
        · exact Or.inr (famDec_lift_l hd sl ih.2.1)
        · rcases ih.2.2 G hG with h' | h'
          · exact Or.inl (famInc_lift_l hd sl h')
          · exact Or.inr (famDec_lift_l hd sl h')
      · have ih := gr_mono hτ wr pr hr
        have sr := allg_leaves hτ hr G hG
        unfold allg at hG
        simp only [List.mem_cons] at hG
        rcases hG with rfl | rfl | hG
        · exact Or.inl (famInc_lift_r hd sr ih.1)
        · exact Or.inr (famDec_lift_r hd sr ih.2.1)
        · rcases ih.2.2 G hG with h' | h'
          · exact Or.inl (famInc_lift_r hd sr h')
          · exact Or.inr (famDec_lift_r hd sr h')
    · have ih := gr_mono hτ wl pl hl
      have s1 := allg_leaves hτ hl (gr τ X l).1 (by simp [allg])
      have s2 := allg_leaves hτ hl (gr τ X l).2.1 (by simp [allg])
      have cr : ∀ {C D}, C ∈ cls τ X r → D ∈ cls τ X r → C = D := fun hC hD =>
        cls_light_sub hτ hr hC hD
      refine ⟨famInc_lift_l hd s1 ih.1, ?_, fun G hG => ?_⟩
      · intro A hA B hB C hC h1 h2 h3 u hu v hv w hw e1 e2
        rcases mem_union.mp hA with hA | hA
        · rcases mem_union.mp hB with hB | hB
          · rcases mem_union.mp hC with hC | hC
            · exact (trip_LLL (s2 B hB hv) (s2 C hC hw) (s2 A hA hu) hd).mpr
                (ih.2.1 A hA B hB C hC h1 h2 h3 u hu v hv w hw e1 e2)
            · exact absurd (hlr u (s2 A hA hu) w ((cls_sub hC).2.2 hw)) (by omega)
          · exact absurd (hlr u (s2 A hA hu) v ((cls_sub hB).2.2 hv)) (by omega)
        · have hB' : B ∈ (gr τ X l).2.1 := by
            rcases mem_union.mp hB with hB | hB
            · exact hB
            · exact absurd (cr hA hB) h1
          have hC' : C ∈ (gr τ X l).2.1 := by
            rcases mem_union.mp hC with hC | hC
            · exact hC
            · exact absurd (cr hA hC) h2
          exact trip_LLR (s2 B hB' hv) (s2 C hC' hw) ((cls_sub hA).2.2 hu)
      · have sl := allg_leaves hτ hl G (by simp [allg, hG])
        rcases ih.2.2 G hG with h' | h'
        · exact Or.inl (famInc_lift_l hd sl h')
        · exact Or.inr (famDec_lift_l hd sl h')
    · have ih := gr_mono hτ wr pr hr
      have s1 := allg_leaves hτ hr (gr τ X r).1 (by simp [allg])
      have s2 := allg_leaves hτ hr (gr τ X r).2.1 (by simp [allg])
      have cl : ∀ {C D}, C ∈ cls τ X l → D ∈ cls τ X l → C = D := fun hC hD =>
        cls_light_sub hτ hl hC hD
      refine ⟨?_, famDec_lift_r hd s2 ih.2.1, fun G hG => ?_⟩
      · intro A hA B hB C hC h1 h2 h3 u hu v hv w hw e1 e2
        rcases mem_union.mp hA with hA | hA
        · rcases mem_union.mp hB with hB | hB
          · rcases mem_union.mp hC with hC | hC
            · exact (trip_RRR (s1 B hB hv) (s1 C hC hw) (s1 A hA hu) hd).mpr
                (ih.1 A hA B hB C hC h1 h2 h3 u hu v hv w hw e1 e2)
            · exact absurd (hlr w ((cls_sub hC).2.2 hw) u (s1 A hA hu)) (by omega)
          · exact absurd (hlr v ((cls_sub hB).2.2 hv) u (s1 A hA hu)) (by omega)
        · have hB' : B ∈ (gr τ X r).1 := by
            rcases mem_union.mp hB with hB | hB
            · exact hB
            · exact absurd (cl hA hB) h1
          have hC' : C ∈ (gr τ X r).1 := by
            rcases mem_union.mp hC with hC | hC
            · exact hC
            · exact absurd (cl hA hC) h2
          exact trip_RRL (s1 B hB' hv) (s1 C hC' hw) ((cls_sub hA).2.2 hu)
      · have sr := allg_leaves hτ hr G (by simp [allg, hG])
        rcases ih.2.2 G hG with h' | h'
        · exact Or.inl (famInc_lift_r hd sr h')
        · exact Or.inr (famDec_lift_r hd sr h')
    · exact ⟨famInc_sub (fun A hA B hB => cls_light_sub hτ hl hA hB) _,
        famDec_sub (fun A hA B hB => cls_light_sub hτ hr hA hB) _, fun G hG => by simp at hG⟩

end S052

end OneCat

/-! ### Cells of `k` partitions into intervals -/

open Finset

namespace OneCat

namespace S052

open BT Classical

/-- `k` partitions `P 0, …, P (k-1)` of `W` into nonempty intervals with at most `τ` elements. -/
structure Parts (W : Finset ℕ) (k : ℕ) (P : ℕ → Finset (Finset ℕ)) (τ : ℝ) : Prop where
  sub : ∀ v < k, ∀ C ∈ P v, C ⊆ W ∧ C.Nonempty
  cover : ∀ v < k, ∀ x ∈ W, ∃ C ∈ P v, x ∈ C
  disj : ∀ v < k, ∀ C ∈ P v, ∀ D ∈ P v, C ≠ D → Disjoint C D
  conv : ∀ v < k, ∀ C ∈ P v, ∀ a ∈ C, ∀ c ∈ C, ∀ b ∈ W, a < b → b < c → b ∈ C
  card : ∀ v < k, ∀ C ∈ P v, (C.card : ℝ) ≤ τ

variable {W : Finset ℕ} {k : ℕ} {P : ℕ → Finset (Finset ℕ)} {τ : ℝ}

/-- The cell of `x`: the leaves of `W` that are in the same set as `x` in every partition. -/
noncomputable def cell (W : Finset ℕ) (k : ℕ) (P : ℕ → Finset (Finset ℕ)) (x : ℕ) : Finset ℕ :=
  W.filter (fun y => ∀ v < k, ∀ C ∈ P v, (x ∈ C ↔ y ∈ C))

/-- The cells. -/
noncomputable def cells (W : Finset ℕ) (k : ℕ) (P : ℕ → Finset (Finset ℕ)) : Finset (Finset ℕ) :=
  W.image (cell W k P)

/-- The least element (`0` for the empty set). -/
noncomputable def mn (C : Finset ℕ) : ℕ := if h : C.Nonempty then C.min' h else 0

lemma mn_mem {C : Finset ℕ} (h : C.Nonempty) : mn C ∈ C := by
  unfold mn; rw [dif_pos h]; exact min'_mem C h

lemma mn_le {C : Finset ℕ} {x : ℕ} (hx : x ∈ C) : mn C ≤ x := by
  unfold mn; rw [dif_pos ⟨x, hx⟩]; exact min'_le C x hx

lemma mem_cell_self {x : ℕ} (hx : x ∈ W) : x ∈ cell W k P x :=
  mem_filter.mpr ⟨hx, fun _ _ _ _ => Iff.rfl⟩

lemma cell_eq {x y : ℕ} (hy : y ∈ cell W k P x) : cell W k P y = cell W k P x := by
  obtain ⟨-, hxy⟩ := mem_filter.mp hy
  ext z
  simp only [cell, mem_filter]
  constructor
  · rintro ⟨hz, h⟩; exact ⟨hz, fun v hv C hC => (hxy v hv C hC).trans (h v hv C hC)⟩
  · rintro ⟨hz, h⟩; exact ⟨hz, fun v hv C hC => (hxy v hv C hC).symm.trans (h v hv C hC)⟩

lemma cell_sub_W {x : ℕ} : cell W k P x ⊆ W := filter_subset _ _

lemma cell_sub_cls {x : ℕ} {v : ℕ} (hv : v < k) {C : Finset ℕ} (hC : C ∈ P v) (hx : x ∈ C) :
    cell W k P x ⊆ C := fun _ hy => ((mem_filter.mp hy).2 v hv C hC).mp hx

lemma cells_eq_or_disj {Z Z' : Finset ℕ} (hZ : Z ∈ cells W k P) (hZ' : Z' ∈ cells W k P) :
    Z = Z' ∨ Disjoint Z Z' := by
  obtain ⟨x, -, rfl⟩ := mem_image.mp hZ
  obtain ⟨y, -, rfl⟩ := mem_image.mp hZ'
  by_cases h : Disjoint (cell W k P x) (cell W k P y)
  · exact Or.inr h
  · obtain ⟨z, hz1, hz2⟩ := not_disjoint_iff.mp h
    exact Or.inl ((cell_eq hz1).symm.trans (cell_eq hz2))

lemma cells_ne {Z : Finset ℕ} (hZ : Z ∈ cells W k P) : Z.Nonempty := by
  obtain ⟨x, hx, rfl⟩ := mem_image.mp hZ
  exact ⟨x, mem_cell_self hx⟩

lemma cells_sub {Z : Finset ℕ} (hZ : Z ∈ cells W k P) : Z ⊆ W := by
  obtain ⟨x, -, rfl⟩ := mem_image.mp hZ; exact cell_sub_W

lemma cells_in_cls (hP : Parts W k P τ) {Z : Finset ℕ} (hZ : Z ∈ cells W k P) {v : ℕ}
    (hv : v < k) : ∃ C ∈ P v, Z ⊆ C := by
  obtain ⟨x, hx, rfl⟩ := mem_image.mp hZ
  obtain ⟨C, hC, hxC⟩ := hP.cover v hv x hx
  exact ⟨C, hC, cell_sub_cls hv hC hxC⟩

lemma biUnion_cells : (cells W k P).biUnion id = W := by
  ext x
  simp only [mem_biUnion, id]
  constructor
  · rintro ⟨Z, hZ, hx⟩; exact cells_sub hZ hx
  · intro hx; exact ⟨_, mem_image_of_mem _ hx, mem_cell_self hx⟩

lemma card_cells_sum {𝔅 : Finset (Finset ℕ)} (h𝔅 : 𝔅 ⊆ cells W k P) :
    (𝔅.biUnion id).card = ∑ Z ∈ 𝔅, Z.card := by
  rw [card_biUnion]
  · rfl
  · intro Z hZ Z' hZ' hne
    exact (cells_eq_or_disj (h𝔅 hZ) (h𝔅 hZ')).resolve_left hne

/-- **The number of cells** is at most the total number of sets of the partitions. -/
theorem cells_card (hk : 1 ≤ k) (hP : Parts W k P τ) :
    (cells W k P).card ≤ ∑ v ∈ range k, (P v).card := by
  have hinj : Set.InjOn mn (cells W k P : Set (Finset ℕ)) := by
    intro Z hZ Z' hZ' he
    rcases cells_eq_or_disj (mem_coe.mp hZ) (mem_coe.mp hZ') with e | d
    · exact e
    · have a : mn Z ∈ Z := mn_mem (cells_ne (mem_coe.mp hZ))
      have b : mn Z ∈ Z' := by rw [he]; exact mn_mem (cells_ne (mem_coe.mp hZ'))
      exact absurd b (disjoint_left.mp d a)
  have hsub : (cells W k P).image mn ⊆ (range k).biUnion (fun v => (P v).image mn) := by
    intro z hz
    obtain ⟨Z, hZ, rfl⟩ := mem_image.mp hz
    obtain ⟨x, hx, rfl⟩ := mem_image.mp hZ
    set z := mn (cell W k P x) with hzdef
    have hzZ : z ∈ cell W k P x := mn_mem ⟨x, mem_cell_self hx⟩
    have hzW : z ∈ W := cell_sub_W hzZ
    have hc : ∀ v, ∃ C : Finset ℕ, v < k → C ∈ P v ∧ z ∈ C := by
      intro v
      by_cases hv : v < k
      · obtain ⟨C, hC, hzC⟩ := hP.cover v hv z hzW
        exact ⟨C, fun _ => ⟨hC, hzC⟩⟩
      · exact ⟨∅, fun h => absurd h hv⟩
    choose C hC using hc
    obtain ⟨v0, hv0, hmax⟩ := exists_max_image (range k) (fun v => mn (C v))
      ⟨0, mem_range.mpr (by omega)⟩
    have hv0' := mem_range.mp hv0
    set y := mn (C v0)
    have hyC0 : y ∈ C v0 := mn_mem ⟨z, (hC v0 hv0').2⟩
    have hyW : y ∈ W := (hP.sub v0 hv0' _ (hC v0 hv0').1).1 hyC0
    have hyz : y ≤ z := mn_le (hC v0 hv0').2
    have hyCv : ∀ v < k, y ∈ C v := by
      intro v hv
      have h1 : mn (C v) ≤ y := hmax v (mem_range.mpr hv)
      have h2 : mn (C v) ∈ C v := mn_mem ⟨z, (hC v hv).2⟩
      rcases eq_or_lt_of_le h1 with e | e
      · rw [← e]; exact h2
      · rcases eq_or_lt_of_le hyz with e' | e'
        · rw [e']; exact (hC v hv).2
        · exact hP.conv v hv _ (hC v hv).1 _ h2 _ (hC v hv).2 y hyW e e'
    have hy_cell : y ∈ cell W k P z := by
      refine mem_filter.mpr ⟨hyW, fun v hv D hD => ⟨fun hzD => ?_, fun hyD => ?_⟩⟩
      · by_contra hn
        have hne : D ≠ C v := fun e => hn (e ▸ hyCv v hv)
        exact disjoint_left.mp (hP.disj v hv D hD (C v) (hC v hv).1 hne) hzD (hC v hv).2
      · by_contra hn
        have hne : D ≠ C v := fun e => hn (e ▸ (hC v hv).2)
        exact disjoint_left.mp (hP.disj v hv D hD (C v) (hC v hv).1 hne) hyD (hyCv v hv)
    rw [cell_eq hzZ] at hy_cell
    have hzy : z ≤ y := mn_le hy_cell
    have : z = y := le_antisymm hzy hyz
    exact mem_biUnion.mpr ⟨v0, hv0, mem_image.mpr ⟨C v0, (hC v0 hv0').1, this.symm⟩⟩
  calc (cells W k P).card = ((cells W k P).image mn).card := (card_image_of_injOn hinj).symm
    _ ≤ ((range k).biUnion (fun v => (P v).image mn)).card := card_le_card hsub
    _ ≤ ∑ v ∈ range k, ((P v).image mn).card := card_biUnion_le
    _ ≤ ∑ v ∈ range k, (P v).card := sum_le_sum fun v _ => card_image_le

/-- Two cells are in different sets of every partition. -/
def Good (k : ℕ) (P : ℕ → Finset (Finset ℕ)) (Z Z' : Finset ℕ) : Prop :=
  ∀ v < k, ∀ C ∈ P v, ∀ a ∈ Z, ∀ b ∈ Z', a ∈ C → b ∉ C

/-- **Greedy choice of cells.** If the cells of `𝔅` have more than `(q - 1) k τ` leaves together,
then `q` of them are pairwise in different sets of every partition. -/
theorem choose_cells (hk : 1 ≤ k) (hP : Parts W k P τ) (hτ : 0 ≤ τ) : ∀ (q : ℕ) (𝔅 : Finset (Finset ℕ)),
    𝔅 ⊆ cells W k P → ((q : ℝ) - 1) * (k * τ) < ∑ Z ∈ 𝔅, (Z.card : ℝ) →
    ∃ 𝔄 ⊆ 𝔅, 𝔄.card = q ∧ ∀ Z ∈ 𝔄, ∀ Z' ∈ 𝔄, Z ≠ Z' → Good k P Z Z'
  | 0, 𝔅, _, _ => ⟨∅, empty_subset _, rfl, fun Z hZ => by simp at hZ⟩
  | q + 1, 𝔅, h𝔅, hsum => by
    have hpos : 0 < ∑ Z ∈ 𝔅, (Z.card : ℝ) := by
      have : (0 : ℝ) ≤ ((q + 1 : ℕ) - 1 : ℝ) * (k * τ) := by push_cast; simp only [add_sub_cancel_right]; positivity
      linarith
    obtain ⟨Z, hZ⟩ : 𝔅.Nonempty := by
      rcases 𝔅.eq_empty_or_nonempty with h | h
      · rw [h, sum_empty] at hpos; exact absurd hpos (lt_irrefl _)
      · exact h
    obtain ⟨x, hxW, rfl⟩ := mem_image.mp (h𝔅 hZ)
    set U := (range k).biUnion (fun v => ((P v).filter (fun C => x ∈ C)).biUnion id) with hU
    have hUcard : (U.card : ℝ) ≤ k * τ := by
      have h1 : U.card ≤ ∑ v ∈ range k, (((P v).filter (fun C => x ∈ C)).biUnion id).card :=
        card_biUnion_le
      have h2 : ∀ v ∈ range k, ((((P v).filter (fun C => x ∈ C)).biUnion id).card : ℝ) ≤ τ := by
        intro v hv
        have hv' := mem_range.mp hv
        obtain ⟨C, hC, hxC⟩ := hP.cover v hv' x hxW
        have : (P v).filter (fun C => x ∈ C) = {C} := by
          ext D
          simp only [mem_filter, mem_singleton]
          constructor
          · rintro ⟨hD, hxD⟩
            by_contra hne
            exact disjoint_left.mp (hP.disj v hv' D hD C hC hne) hxD hxC
          · rintro rfl; exact ⟨hC, hxC⟩
        rw [this, singleton_biUnion]
        exact hP.card v hv' C hC
      calc (U.card : ℝ) ≤ ∑ v ∈ range k, ((((P v).filter (fun C => x ∈ C)).biUnion id).card : ℝ) := by
            exact_mod_cast h1
        _ ≤ ∑ v ∈ range k, τ := sum_le_sum h2
        _ = k * τ := by simp
    set 𝔅' := 𝔅.filter (fun Z' => Disjoint Z' U)
    have hsub' : 𝔅 \ 𝔅' ⊆ cells W k P := sdiff_subset.trans h𝔅
    have hrest : ((𝔅 \ 𝔅').biUnion id) ⊆ U := by
      intro y hy
      obtain ⟨Z', hZ', hyZ'⟩ := mem_biUnion.mp hy
      obtain ⟨hZ'B, hZ'n⟩ := mem_sdiff.mp hZ'
      have hnd : ¬ Disjoint Z' U := fun h => hZ'n (mem_filter.mpr ⟨hZ'B, h⟩)
      obtain ⟨a, haZ', haU⟩ := not_disjoint_iff.mp hnd
      obtain ⟨v, hv, hav⟩ := mem_biUnion.mp haU
      obtain ⟨C, hC, haC⟩ := mem_biUnion.mp hav
      obtain ⟨hCP, hxC⟩ := mem_filter.mp hC
      obtain ⟨z, hzW, rfl⟩ := mem_image.mp (h𝔅 hZ'B)
      have : cell W k P z ⊆ C := by
        rw [← cell_eq haZ']; exact cell_sub_cls (mem_range.mp hv) hCP haC
      exact mem_biUnion.mpr ⟨v, hv, mem_biUnion.mpr ⟨C, hC, this hyZ'⟩⟩
    have hsplit : ∑ Z ∈ 𝔅, (Z.card : ℝ) = ∑ Z ∈ 𝔅', (Z.card : ℝ) + ∑ Z ∈ 𝔅 \ 𝔅', (Z.card : ℝ) := by
      rw [add_comm, sum_sdiff (filter_subset _ _)]
    have hrest' : ∑ Z ∈ 𝔅 \ 𝔅', (Z.card : ℝ) ≤ U.card := by
      have := card_cells_sum hsub'
      have h2 := card_le_card hrest
      have : (((𝔅 \ 𝔅').biUnion id).card : ℝ) = ∑ Z ∈ 𝔅 \ 𝔅', (Z.card : ℝ) := by
        exact_mod_cast card_cells_sum hsub'
      rw [← this]; exact_mod_cast h2
    have hsum' : ((q : ℝ) - 1) * (k * τ) < ∑ Z ∈ 𝔅', (Z.card : ℝ) := by
      push_cast at hsum
      nlinarith
    obtain ⟨𝔄, h𝔄, h𝔄c, h𝔄g⟩ := choose_cells hk hP hτ q 𝔅' ((filter_subset _ _).trans h𝔅) hsum'
    have hxU : x ∈ U := by
      obtain ⟨C, hC, hxC⟩ := hP.cover 0 (by omega) x hxW
      exact mem_biUnion.mpr ⟨0, mem_range.mpr (by omega),
        mem_biUnion.mpr ⟨C, mem_filter.mpr ⟨hC, hxC⟩, hxC⟩⟩
    have hZn : cell W k P x ∉ 𝔄 := by
      intro h
      have := (mem_filter.mp (h𝔄 h)).2
      exact disjoint_left.mp this (mem_cell_self hxW) hxU
    have good1 : ∀ Z' ∈ 𝔄, Good k P (cell W k P x) Z' ∧ Good k P Z' (cell W k P x) := by
      intro Z' hZ'
      have hdis : Disjoint Z' U := (mem_filter.mp (h𝔄 hZ')).2
      have key : ∀ v < k, ∀ C ∈ P v, ∀ a ∈ cell W k P x, a ∈ C → C ⊆ U := by
        intro v hv C hC a ha haC y hy
        have hxC : x ∈ C := ((mem_filter.mp ha).2 v hv C hC).mpr haC
        exact mem_biUnion.mpr ⟨v, mem_range.mpr hv, mem_biUnion.mpr ⟨C, mem_filter.mpr ⟨hC, hxC⟩, hy⟩⟩
      exact ⟨fun v hv C hC a ha b hb haC hbC => disjoint_left.mp hdis hb (key v hv C hC a ha haC hbC),
        fun v hv C hC a ha b hb haC hbC => disjoint_left.mp hdis ha (key v hv C hC b hb hbC haC)⟩
    refine ⟨insert (cell W k P x) 𝔄, insert_subset hZ (h𝔄.trans (filter_subset _ _)),
      by rw [card_insert_of_notMem hZn, h𝔄c], fun Z1 hZ1 Z2 hZ2 hne => ?_⟩
    rcases mem_insert.mp hZ1 with rfl | hZ1 <;> rcases mem_insert.mp hZ2 with rfl | hZ2
    · exact absurd rfl hne
    · exact (good1 Z2 hZ2).1
    · exact (good1 Z1 hZ1).2
    · exact h𝔄g Z1 hZ1 Z2 hZ2 hne

end S052

end OneCat

/-! ### The numbers `s_l` of Proposition 6 -/

open Finset

namespace OneCat

namespace S052

/-- `⌈m / 2^i⌉`. -/
def mq (m i : ℕ) : ℕ := (m + 2 ^ i - 1) / 2 ^ i

/-- `λ_{i+1} = a_{k-1}(⌈m/2^i⌉) + 11 + 4 log k`. -/
noncomputable def lam (k m i : ℕ) : ℝ := ar (mq m i) (k - 1) + 11 + 4 * Real.logb 2 k

/-- `s_0 = 0`, `s_1 = 2 + log k`, `s_{l+1} = s_l + λ_l`. -/
noncomputable def sq (k m : ℕ) : ℕ → ℝ
  | 0 => 0
  | 1 => 2 + Real.logb 2 k
  | i + 2 => sq k m (i + 1) + lam k m i

lemma mq_mul (m i : ℕ) : m ≤ 2 ^ i * mq m i := by
  unfold mq
  have h := Nat.div_add_mod (m + 2 ^ i - 1) (2 ^ i)
  have h2 := Nat.mod_lt (m + 2 ^ i - 1) (Nat.two_pow_pos i)
  have h3 := Nat.two_pow_pos i
  omega

lemma mq_le (m i : ℕ) : 2 ^ i * mq m i < m + 2 ^ i := by
  unfold mq
  have h := Nat.div_mul_le_self (m + 2 ^ i - 1) (2 ^ i)
  have h3 := Nat.two_pow_pos i
  rw [mul_comm]; omega

lemma mq_two {m i : ℕ} (h : 2 ^ i < m) : 2 ≤ mq m i := by
  have h1 := mq_mul m i
  by_contra hc
  push Not at hc
  have h2 : 2 ^ i * mq m i ≤ 2 ^ i * 1 := Nat.mul_le_mul_left _ (by omega)
  omega

lemma mq_pos {m : ℕ} (hm : 1 ≤ m) (i : ℕ) : 1 ≤ mq m i := by
  have h1 := mq_mul m i
  by_contra hc
  push Not at hc
  interval_cases hq : mq m i; simp at h1; omega

lemma logk_nonneg {k : ℕ} (hk : 1 ≤ k) : 0 ≤ Real.logb 2 (k : ℝ) :=
  Real.logb_nonneg one_lt_two (by exact_mod_cast hk)

lemma lam_ge {k m : ℕ} (hk : 1 ≤ k) (hm : 1 ≤ m) (i : ℕ) : 11 ≤ lam k m i := by
  unfold lam
  have := ar_nonneg (mq_pos hm i) (k - 1)
  have := logk_nonneg hk
  linarith

lemma sq_succ {k m : ℕ} (i : ℕ) (hi : 1 ≤ i) : sq k m (i + 1) = sq k m i + lam k m (i - 1) := by
  obtain ⟨i, rfl⟩ : ∃ i', i = i' + 1 := ⟨i - 1, by omega⟩
  rfl

lemma sq_one_le {k m : ℕ} (hk : 1 ≤ k) (hm : 1 ≤ m) : ∀ i, 1 ≤ i → 2 ≤ sq k m i
  | 0, h => absurd h (by omega)
  | 1, _ => by have := logk_nonneg hk; simp only [sq]; linarith
  | i + 2, _ => by
    have := sq_one_le hk hm (i + 1) (by omega)
    have := lam_ge hk hm (m := m) i
    simp only [sq]; linarith

lemma sq_step {k m : ℕ} (hk : 1 ≤ k) (hm : 1 ≤ m) (i : ℕ) : sq k m i ≤ sq k m (i + 1) := by
  rcases i with _ | i
  · have := logk_nonneg hk; simp only [sq]; linarith
  · have := lam_ge hk hm (m := m) i; simp only [sq]; linarith

lemma sq_mono {k m : ℕ} (hk : 1 ≤ k) (hm : 1 ≤ m) {i i' : ℕ} (h : i ≤ i') : sq k m i ≤ sq k m i' := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
  induction d with
  | zero => exact le_rfl
  | succ n ih => exact (ih (by omega)).trans (sq_step hk hm _)

lemma sq_nonneg {k m : ℕ} (hk : 1 ≤ k) (hm : 1 ≤ m) (i : ℕ) : 0 ≤ sq k m i :=
  (sq_mono hk hm (Nat.zero_le i)).trans_eq' rfl

/-- `s_{i_0+1} - s_{i+1} - (i_0 - i) ≥ λ_{i+1} - 1` for `i < i_0`. -/
lemma sq_gap {k m : ℕ} (hk : 1 ≤ k) (hm : 1 ≤ m) (i : ℕ) : ∀ i0, i < i0 →
    lam k m i - 1 ≤ sq k m (i0 + 1) - sq k m (i + 1) - ((i0 - i : ℕ) : ℝ) := by
  intro i0 h
  induction i0, h using Nat.le_induction with
  | base =>
    have : i + 1 - i = 1 := by omega
    rw [this]; simp only [sq]; push_cast; linarith
  | succ n hn ih =>
    have e : n + 1 - i = (n - i) + 1 := by omega
    rw [e]
    have := lam_ge hk hm (m := m) n
    have h2 : sq k m (n + 1 + 1) = sq k m (n + 1) + lam k m n := rfl
    rw [h2]; push_cast; linarith

lemma two_rpow_logb {k : ℕ} (hk : 1 ≤ k) : (2 : ℝ) ^ Real.logb 2 k = k :=
  Real.rpow_logb two_pos (by norm_num) (by exact_mod_cast hk)

/-- The inequality (1) of the proof. -/
lemma size_one {k m : ℕ} (hk : 1 ≤ k) (hm : 1 ≤ m) {i i0 : ℕ} (h : i < i0) {x : ℝ}
    (hx : (1 / 2 : ℝ) ^ (i0 - i) * (2 : ℝ) ^ sq k m (i0 + 1) / (64 * k ^ 2) ≤ x) :
    (2 : ℝ) ^ (ar (mq m i) (k - 1) + 1) ≤ x / (2 * k * (4 * k * (2 : ℝ) ^ sq k m (i + 1))) := by
  have hk0 : (0 : ℝ) < k := by exact_mod_cast hk
  have g := sq_gap hk hm i i0 h
  set d := ((i0 - i : ℕ) : ℝ)
  have hd : (1 / 2 : ℝ) ^ (i0 - i) = (2 : ℝ) ^ (-d) := by
    rw [Real.rpow_neg (by norm_num), Real.rpow_natCast, one_div, inv_pow]
  rw [hd] at hx
  have hp : (0 : ℝ) < 2 * k * (4 * k * (2 : ℝ) ^ sq k m (i + 1)) := by positivity
  rw [le_div_iff₀ hp]
  refine le_trans ?_ hx
  have e1 : (2 : ℝ) ^ (lam k m i - 1) = (2 : ℝ) ^ (ar (mq m i) (k - 1) + 1) * 512 * (k : ℝ) ^ 4 := by
    unfold lam
    have : ar (mq m i) (k - 1) + 11 + 4 * Real.logb 2 k - 1 =
        (ar (mq m i) (k - 1) + 1) + ((9 : ℕ) : ℝ) + Real.logb 2 k + Real.logb 2 k + Real.logb 2 k
          + Real.logb 2 k := by push_cast; ring
    rw [this]
    simp only [Real.rpow_add (two_pos : (0 : ℝ) < 2), Real.rpow_natCast, two_rpow_logb hk]
    ring
  have e2 : (2 : ℝ) ^ (lam k m i - 1) ≤ (2 : ℝ) ^ (sq k m (i0 + 1) - sq k m (i + 1) - d) :=
    Real.rpow_le_rpow_of_exponent_le (by norm_num) g
  have e3 : (2 : ℝ) ^ (sq k m (i0 + 1) - sq k m (i + 1) - d) * (2 : ℝ) ^ sq k m (i + 1) =
      (2 : ℝ) ^ (-d) * (2 : ℝ) ^ sq k m (i0 + 1) := by
    rw [← Real.rpow_add (by norm_num), ← Real.rpow_add (by norm_num)]; congr 1; ring
  have h2 : (0 : ℝ) < (2 : ℝ) ^ sq k m (i + 1) := by positivity
  rw [le_div_iff₀ (by positivity)]
  have : (2 : ℝ) ^ (ar (mq m i) (k - 1) + 1) * 512 * (k : ℝ) ^ 4 * (2 : ℝ) ^ sq k m (i + 1) ≤
      (2 : ℝ) ^ (-d) * (2 : ℝ) ^ sq k m (i0 + 1) := by
    rw [← e1, ← e3]; exact mul_le_mul_of_nonneg_right e2 h2.le
  nlinarith

/-- `∑_{i' < i} 2^{-(i - i')} = 1 - 2^{-i}`. -/
lemma geo_sum : ∀ i : ℕ, ∑ i' ∈ range i, (1 / 2 : ℝ) ^ (i - i') = 1 - (1 / 2 : ℝ) ^ i
  | 0 => by simp
  | i + 1 => by
    rw [sum_range_succ, show i + 1 - i = 1 by omega]
    have : ∑ i' ∈ range i, (1 / 2 : ℝ) ^ (i + 1 - i') = (1 / 2) * ∑ i' ∈ range i, (1 / 2 : ℝ) ^ (i - i') := by
      rw [mul_sum]
      refine sum_congr rfl fun i' hi' => ?_
      rw [show i + 1 - i' = (i - i') + 1 by have := mem_range.mp hi'; omega, pow_succ]; ring
    rw [this, geo_sum i]; ring

/-- A family of pairwise disjoint subsets of `X` with at least `θ > 0` elements each has at most
`|X| / θ` members. -/
lemma card_family_le {X : Finset ℕ} {F : Finset (Finset ℕ)} {θ : ℝ}
    (hs : ∀ C ∈ F, C ⊆ X) (hd : ∀ C ∈ F, ∀ D ∈ F, C ≠ D → Disjoint C D)
    (hc : ∀ C ∈ F, θ ≤ (C.card : ℝ)) : (F.card : ℝ) * θ ≤ X.card := by
  have h1 : (F.biUnion id).card = ∑ C ∈ F, C.card := card_biUnion (fun C hC D hD h => hd C hC D hD h)
  have h2 : (F.biUnion id).card ≤ X.card := card_le_card (biUnion_subset.mpr hs)
  have h3 : (F.card : ℝ) * θ ≤ ∑ C ∈ F, (C.card : ℝ) := by
    have := sum_le_sum hc
    rw [sum_const, nsmul_eq_mul] at this; exact this
  have h4 : (∑ C ∈ F, (C.card : ℝ)) ≤ X.card := by exact_mod_cast h1 ▸ h2
  linarith

end S052

end OneCat

/-! ### Separated cells at one scale -/

open Finset

namespace OneCat

namespace S052

open BT Classical

/-- Families of classes of the `k` trees on `X`: for each tree, nonempty pairwise disjoint and
separated intervals of `X` with at most `τ` elements that cover `X`. -/
structure ClsFam (t : ℕ → BT) (k : ℕ) (X : Finset ℕ) (Q : ℕ → Finset (Finset ℕ)) (τ : ℝ) :
    Prop where
  sub : ∀ v < k, ∀ C ∈ Q v, C.Nonempty ∧ C ⊆ X
  cover : ∀ v < k, ∀ x ∈ X, ∃ C ∈ Q v, x ∈ C
  sep : ∀ v < k, ∀ C ∈ Q v, ∀ D ∈ Q v, C ≠ D → Disjoint C D ∧ SepT (t v) C D
  conv : ∀ v < k, ∀ C ∈ Q v, ∀ a ∈ C, ∀ c ∈ C, ∀ b ∈ X, a < b → b < c → b ∈ C
  card : ∀ v < k, ∀ C ∈ Q v, (C.card : ℝ) ≤ τ

/-- The number of leaves in the classes with fewer than `θ` leaves (the tiny classes). -/
noncomputable def tinyS (Q : Finset (Finset ℕ)) (θ : ℝ) : ℝ :=
  ∑ C ∈ Q.filter (fun C => (C.card : ℝ) < θ), (C.card : ℝ)

variable {t : ℕ → BT} {k : ℕ} {X : Finset ℕ} {Q : ℕ → Finset (Finset ℕ)} {τ : ℝ}

/-- **Cells.** If in every tree the tiny classes have at most `|X| / (4k)` leaves together, then
there are `q` cells with at least `β` leaves each that are pairwise separated in every tree, as
long as `(q - 1) k τ < |X| / 2`. Here either `β ≤ 1`, or `4 k β ≤ θ`. -/
theorem cell_step (hk : 1 ≤ k) (hQ : ClsFam t k X Q τ) (hτ : 0 ≤ τ) {θ β : ℝ} (hβ0 : 0 < β)
    (hβ : β ≤ 1 ∨ 4 * k * β ≤ θ) (htiny : ∀ v < k, tinyS (Q v) θ ≤ X.card / (4 * k)) (q : ℕ)
    (hq : ((q : ℝ) - 1) * (k * τ) < X.card / 2) :
    ∃ 𝔄 : Finset (Finset ℕ), 𝔄.card = q ∧ (∀ Y ∈ 𝔄, Y ⊆ X ∧ Y.Nonempty ∧ β ≤ (Y.card : ℝ)) ∧
      ∀ Y ∈ 𝔄, ∀ Y' ∈ 𝔄, Y ≠ Y' → Disjoint Y Y' ∧ ∀ v < k, SepT (t v) Y Y' ∧
        ∃ C ∈ Q v, ∃ D ∈ Q v, C ≠ D ∧ Y ⊆ C ∧ Y' ⊆ D := by
  have hk0 : (0 : ℝ) < k := by exact_mod_cast hk
  set W := X.filter (fun x => ∀ v < k, ∀ C ∈ Q v, x ∈ C → θ ≤ (C.card : ℝ)) with hWdef
  have hWX : W ⊆ X := filter_subset _ _
  set P : ℕ → Finset (Finset ℕ) := fun v =>
    (((Q v).filter (fun C => θ ≤ (C.card : ℝ))).image (· ∩ W)).filter (·.Nonempty) with hPdef
  have memP : ∀ {v C'}, C' ∈ P v → ∃ C ∈ Q v, θ ≤ (C.card : ℝ) ∧ C' = C ∩ W ∧ C'.Nonempty := by
    intro v C' h
    obtain ⟨h1, h2⟩ := mem_filter.mp h
    obtain ⟨C, hC, rfl⟩ := mem_image.mp h1
    obtain ⟨hCQ, hCθ⟩ := mem_filter.mp hC
    exact ⟨C, hCQ, hCθ, rfl, h2⟩
  have hP : Parts W k P τ := by
    refine ⟨fun v hv C' hC' => ?_, fun v hv x hx => ?_, fun v hv C' hC' D' hD' hne => ?_,
      fun v hv C' hC' a ha c hc b hb h1 h2 => ?_, fun v hv C' hC' => ?_⟩
    · obtain ⟨C, -, -, rfl, hne⟩ := memP hC'
      exact ⟨inter_subset_right, hne⟩
    · obtain ⟨C, hC, hxC⟩ := hQ.cover v hv x (hWX hx)
      have hθ := (mem_filter.mp hx).2 v hv C hC hxC
      refine ⟨C ∩ W, mem_filter.mpr ⟨mem_image.mpr ⟨C, mem_filter.mpr ⟨hC, hθ⟩, rfl⟩,
        ⟨x, mem_inter.mpr ⟨hxC, hx⟩⟩⟩, mem_inter.mpr ⟨hxC, hx⟩⟩
    · obtain ⟨C, hC, -, rfl, -⟩ := memP hC'
      obtain ⟨D, hD, -, rfl, -⟩ := memP hD'
      have hCD : C ≠ D := fun e => hne (by rw [e])
      exact disjoint_of_subset_left inter_subset_left
        (disjoint_of_subset_right inter_subset_left (hQ.sep v hv C hC D hD hCD).1)
    · obtain ⟨C, hC, -, rfl, -⟩ := memP hC'
      exact mem_inter.mpr ⟨hQ.conv v hv C hC a (mem_inter.mp ha).1 c (mem_inter.mp hc).1 b
        (hWX hb) h1 h2, hb⟩
    · obtain ⟨C, hC, -, rfl, -⟩ := memP hC'
      exact le_trans (by exact_mod_cast card_le_card inter_subset_left) (hQ.card v hv C hC)
  -- the leaves outside `W`
  have hXW : ((X \ W).card : ℝ) ≤ X.card / 4 := by
    have hsub : X \ W ⊆ (range k).biUnion
        (fun v => ((Q v).filter (fun C => (C.card : ℝ) < θ)).biUnion id) := by
      intro x hx
      obtain ⟨hxX, hxW⟩ := mem_sdiff.mp hx
      have : ¬ ∀ v < k, ∀ C ∈ Q v, x ∈ C → θ ≤ (C.card : ℝ) := fun h =>
        hxW (mem_filter.mpr ⟨hxX, h⟩)
      push Not at this
      obtain ⟨v, hv, C, hC, hxC, hlt⟩ := this
      exact mem_biUnion.mpr ⟨v, mem_range.mpr hv, mem_biUnion.mpr ⟨C, mem_filter.mpr ⟨hC, hlt⟩, hxC⟩⟩
    have h1 := card_le_card hsub
    have h2 := card_biUnion_le (s := range k)
      (t := fun v => ((Q v).filter (fun C => (C.card : ℝ) < θ)).biUnion id)
    have h3 : ∀ v ∈ range k, ((((Q v).filter (fun C => (C.card : ℝ) < θ)).biUnion id).card : ℝ)
        ≤ X.card / (4 * k) := by
      intro v hv
      refine le_trans ?_ (htiny v (mem_range.mp hv))
      unfold tinyS
      exact_mod_cast card_biUnion_le
    calc ((X \ W).card : ℝ) ≤ ∑ v ∈ range k,
          ((((Q v).filter (fun C => (C.card : ℝ) < θ)).biUnion id).card : ℝ) := by
          exact_mod_cast h1.trans h2
      _ ≤ ∑ v ∈ range k, (X.card : ℝ) / (4 * k) := sum_le_sum h3
      _ = X.card / 4 := by rw [sum_const, card_range, nsmul_eq_mul]; field_simp
  have hW : (3 / 4 : ℝ) * X.card ≤ W.card := by
    have := card_sdiff_add_card_eq_card hWX
    have : ((X \ W).card : ℝ) + W.card = X.card := by exact_mod_cast this
    linarith
  -- the cells
  have hsumW : ∑ Z ∈ cells W k P, (Z.card : ℝ) = W.card := by
    have := card_cells_sum (W := W) (k := k) (P := P) (subset_refl _)
    rw [biUnion_cells] at this
    exact_mod_cast this.symm
  set 𝔅 := (cells W k P).filter (fun Z => β ≤ (Z.card : ℝ))
  have hsplit := sum_filter_add_sum_filter_not (cells W k P) (fun Z => β ≤ (Z.card : ℝ))
    (fun Z => (Z.card : ℝ))
  have hsmall : ∑ Z ∈ (cells W k P).filter (fun Z => ¬ β ≤ (Z.card : ℝ)), (Z.card : ℝ) ≤
      X.card / 4 := by
    rcases hβ with hβ1 | hβθ
    · rw [sum_eq_zero]
      · positivity
      · intro Z hZ
        obtain ⟨hZc, hZb⟩ := mem_filter.mp hZ
        have : (1 : ℝ) ≤ Z.card := by exact_mod_cast (cells_ne hZc).card_pos
        exact absurd (hβ1.trans this) hZb
    · have hθ0 : 0 < θ := by have : 0 < 4 * (k : ℝ) * β := by positivity
                             linarith
      have hc1 := cells_card hk hP
      have hc2 : ∀ v ∈ range k, ((P v).card : ℝ) * θ ≤ X.card := by
        intro v hv
        have hv' := mem_range.mp hv
        have e1 : (P v).card ≤ ((Q v).filter (fun C => θ ≤ (C.card : ℝ))).card :=
          (card_filter_le _ _).trans card_image_le
        have e2 := card_family_le (X := X) (F := (Q v).filter (fun C => θ ≤ (C.card : ℝ))) (θ := θ)
          (fun C hC => (hQ.sub v hv' C (mem_filter.mp hC).1).2)
          (fun C hC D hD h => (hQ.sep v hv' C (mem_filter.mp hC).1 D (mem_filter.mp hD).1 h).1)
          (fun C hC => (mem_filter.mp hC).2)
        have : ((P v).card : ℝ) ≤ ((Q v).filter (fun C => θ ≤ (C.card : ℝ))).card := by
          exact_mod_cast e1
        nlinarith
      have hc3 : ((cells W k P).card : ℝ) * θ ≤ k * X.card := by
        have : ((cells W k P).card : ℝ) ≤ ∑ v ∈ range k, ((P v).card : ℝ) := by exact_mod_cast hc1
        calc ((cells W k P).card : ℝ) * θ ≤ (∑ v ∈ range k, ((P v).card : ℝ)) * θ :=
              mul_le_mul_of_nonneg_right this hθ0.le
          _ = ∑ v ∈ range k, ((P v).card : ℝ) * θ := by rw [sum_mul]
          _ ≤ ∑ v ∈ range k, (X.card : ℝ) := sum_le_sum hc2
          _ = k * X.card := by rw [sum_const, card_range, nsmul_eq_mul]
      have hc4 : ∑ Z ∈ (cells W k P).filter (fun Z => ¬ β ≤ (Z.card : ℝ)), (Z.card : ℝ) ≤
          ((cells W k P).card : ℝ) * β := by
        calc _ ≤ ∑ Z ∈ (cells W k P).filter (fun Z => ¬ β ≤ (Z.card : ℝ)), β :=
              sum_le_sum fun Z hZ => (not_le.mp (mem_filter.mp hZ).2).le
          _ = ((cells W k P).filter (fun Z => ¬ β ≤ (Z.card : ℝ))).card * β := by
              rw [sum_const, nsmul_eq_mul]
          _ ≤ ((cells W k P).card : ℝ) * β := by
              apply mul_le_mul_of_nonneg_right _ hβ0.le
              exact_mod_cast card_filter_le _ _
      have hc5 : ((cells W k P).card : ℝ) * β * (4 * k) ≤ ((cells W k P).card : ℝ) * θ := by
        have : (0 : ℝ) ≤ (cells W k P).card := Nat.cast_nonneg _
        nlinarith
      have hc6 : ((cells W k P).card : ℝ) * β ≤ X.card / 4 := by
        rw [le_div_iff₀ (by norm_num : (0 : ℝ) < 4)]
        have : ((cells W k P).card : ℝ) * β * (4 * k) ≤ k * X.card := hc5.trans hc3
        nlinarith
      linarith
  have hbig : ((q : ℝ) - 1) * (k * τ) < ∑ Z ∈ 𝔅, (Z.card : ℝ) := by
    have : (X.card : ℝ) / 2 ≤ ∑ Z ∈ 𝔅, (Z.card : ℝ) := by linarith
    linarith
  obtain ⟨𝔄, h𝔄, h𝔄c, h𝔄g⟩ := choose_cells hk hP hτ q 𝔅 (filter_subset _ _) hbig
  refine ⟨𝔄, h𝔄c, fun Y hY => ?_, fun Y hY Y' hY' hne => ?_⟩
  · obtain ⟨hYc, hYb⟩ := mem_filter.mp (h𝔄 hY)
    exact ⟨(cells_sub hYc).trans hWX, cells_ne hYc, hYb⟩
  · have hYc := (mem_filter.mp (h𝔄 hY)).1
    have hYc' := (mem_filter.mp (h𝔄 hY')).1
    refine ⟨(cells_eq_or_disj hYc hYc').resolve_left hne, fun v hv => ?_⟩
    obtain ⟨C', hC', hYC'⟩ := cells_in_cls hP hYc hv
    obtain ⟨D', hD', hYD'⟩ := cells_in_cls hP hYc' hv
    obtain ⟨C, hC, -, rfl, -⟩ := memP hC'
    obtain ⟨D, hD, -, rfl, -⟩ := memP hD'
    obtain ⟨a, ha⟩ := cells_ne hYc
    obtain ⟨b, hb⟩ := cells_ne hYc'
    have hg := h𝔄g Y hY Y' hY' hne v hv (C ∩ W) hC' a ha b hb (hYC' ha)
    have hCD : C ≠ D := fun e => hg (by rw [e]; exact hYD' hb)
    refine ⟨SepT.mono (hQ.sep v hv C hC D hD hCD).2 (hYC'.trans inter_subset_left)
      (hYD'.trans inter_subset_left), C, hC, D, hD, hCD, hYC'.trans inter_subset_left,
      hYD'.trans inter_subset_left⟩

end S052

end OneCat

/-! ### Levels and groups: the pigeonhole steps (b) and (c) -/

open Finset

namespace OneCat

namespace S052

open BT Classical

/-- A class of level `i` (for the parameters `k`, `m`). -/
def Lev (k m i : ℕ) (C : Finset ℕ) : Prop :=
  (i = 0 ∨ 4 * k * (2 : ℝ) ^ sq k m i ≤ C.card) ∧ (C.card : ℝ) < 4 * k * (2 : ℝ) ^ sq k m (i + 1)

lemma famInc_mono {T : BT} {F F' : Finset (Finset ℕ)} (h : FamInc T F) (hs : F' ⊆ F) :
    FamInc T F' := fun A hA B hB C hC => h A (hs hA) B (hs hB) C (hs hC)

lemma famDec_mono {T : BT} {F F' : Finset (Finset ℕ)} (h : FamDec T F) (hs : F' ⊆ F) :
    FamDec T F' := fun A hA B hB C hC => h A (hs hA) B (hs hB) C (hs hC)

lemma allg_mono {τ : ℝ} (hτ : 1 ≤ τ) {X : Finset ℕ} {T : BT} (hw : T.WF) (hp : Plane T)
    (h : Heavy τ X T) {G : Finset (Finset ℕ)} (hG : G ∈ allg τ X T) : FamInc T G ∨ FamDec T G := by
  obtain ⟨h1, h2, h3⟩ := gr_mono hτ hw hp h
  unfold allg at hG
  simp only [List.mem_cons] at hG
  rcases hG with rfl | rfl | hG
  · exact Or.inl h1
  · exact Or.inr h2
  · exact h3 G hG

/-- The level decomposition of the tiny classes and the choice of a level (step (b)). -/
lemma pick_level {k m : ℕ} (_hk : 1 ≤ k) (_hm : 1 ≤ m) {i : ℕ} (hi : 1 ≤ i) (L : Finset (Finset ℕ))
    (hL : ∀ C ∈ L, (C.card : ℝ) < 4 * k * (2 : ℝ) ^ sq k m i) {A : ℝ} (hA0 : 0 < A)
    (hA : A < ∑ C ∈ L, (C.card : ℝ)) :
    ∃ i' < i, (1 / 2 : ℝ) ^ (i - i') * A < ∑ C ∈ L.filter (Lev k m i'), (C.card : ℝ) := by
  set f : Finset ℕ → ℕ := fun C =>
    Nat.findGreatest (fun i' => 4 * k * (2 : ℝ) ^ sq k m i' ≤ C.card) (i - 1)
  have hf : ∀ C ∈ L, f C ∈ range i := fun C _ => mem_range.mpr
    (lt_of_le_of_lt (Nat.findGreatest_le _) (by omega))
  have hlev : ∀ C ∈ L, Lev k m (f C) C := by
    intro C hC
    have hfe := (Nat.findGreatest_eq_iff (P := fun i' => 4 * k * (2 : ℝ) ^ sq k m i' ≤ C.card)
      (k := i - 1) (m := f C)).mp rfl
    refine ⟨?_, ?_⟩
    · by_cases h0 : f C = 0
      · exact Or.inl h0
      · exact Or.inr (hfe.2.1 h0)
    · by_cases hlt : f C + 1 ≤ i - 1
      · exact not_le.mp (hfe.2.2 (Nat.lt_succ_self _) hlt)
      · have e : f C + 1 = i := by have := hfe.1; omega
        rw [e]; exact hL C hC
  have hdec : ∑ C ∈ L, (C.card : ℝ) = ∑ i' ∈ range i, ∑ C ∈ L.filter (fun C => f C = i'),
      (C.card : ℝ) := (sum_fiberwise_of_maps_to hf _).symm
  by_contra hno
  push Not at hno
  have : ∑ C ∈ L, (C.card : ℝ) ≤ ∑ i' ∈ range i, (1 / 2 : ℝ) ^ (i - i') * A := by
    rw [hdec]
    refine sum_le_sum fun i' hi' => le_trans ?_ (hno i' (mem_range.mp hi'))
    apply sum_le_sum_of_subset_of_nonneg
    · intro C hC
      obtain ⟨hCL, hCf⟩ := mem_filter.mp hC
      exact mem_filter.mpr ⟨hCL, hCf ▸ hlev C hCL⟩
    · intro _ _ _; positivity
  rw [← sum_mul, geo_sum] at this
  have : 0 < (1 / 2 : ℝ) ^ i * A := by positivity
  nlinarith

/-- The choice of a group (steps (b) and (c)): if the tiny classes of a heavy tree have more than
`|X| / (4k)` leaves, then the classes of some level `i' < i` in some group have at least
`2^{-(i-i')} τ / (16 k)` leaves. -/
theorem pick_group {k m : ℕ} (hk : 1 ≤ k) (hm : 1 ≤ m) {i : ℕ} (hi : 1 ≤ i) {τ : ℝ} (hτ : 1 ≤ τ)
    {X : Finset ℕ} {T : BT} (hw : T.WF) (hp : Plane T) (hh : Heavy τ X T)
    (htiny : (X.card : ℝ) / (4 * k) < tinyS (cls τ X T) (4 * k * (2 : ℝ) ^ sq k m i)) :
    ∃ i' < i, ∃ F ⊆ cls τ X T, (FamInc T F ∨ FamDec T F) ∧ (∀ C ∈ F, Lev k m i' C) ∧
      (1 / 2 : ℝ) ^ (i - i') * τ / (16 * k) ≤ ∑ C ∈ F, (C.card : ℝ) := by
  have hk0 : (0 : ℝ) < k := by exact_mod_cast hk
  set L := (cls τ X T).filter (fun C => (C.card : ℝ) < 4 * k * (2 : ℝ) ^ sq k m i)
  have hX0 : (0 : ℝ) < X.card := by
    unfold Heavy at hh
    have : ((T.leaves ∩ X).card : ℝ) ≤ X.card := by exact_mod_cast card_le_card inter_subset_right
    linarith
  obtain ⟨i', hi', hgt⟩ := pick_level hk hm hi L (fun C hC => (mem_filter.mp hC).2)
    (by positivity) htiny
  set Lf := L.filter (Lev k m i')
  set Ag := (allg τ X T).toFinset
  have hAne : Ag.Nonempty := ⟨(gr τ X T).1, List.mem_toFinset.mpr (by unfold allg; simp)⟩
  have hcount := allg_count hτ hw hh
  have hAc : (Ag.card : ℝ) * τ ≤ 4 * (T.leaves ∩ X).card := by
    have : (Ag.card : ℝ) ≤ (allg τ X T).length := by exact_mod_cast List.toFinset_card_le _
    nlinarith
  have hXc : ((T.leaves ∩ X).card : ℝ) ≤ X.card := by exact_mod_cast card_le_card inter_subset_right
  have hcov : ∑ C ∈ Lf, (C.card : ℝ) ≤ ∑ G ∈ Ag, ∑ C ∈ Lf.filter (· ∈ G), (C.card : ℝ) := by
    have : ∀ C ∈ Lf, (C.card : ℝ) ≤ ∑ G ∈ Ag, if C ∈ G then (C.card : ℝ) else 0 := by
      intro C hC
      have hCc : C ∈ cls τ X T := (mem_filter.mp (mem_filter.mp hC).1).1
      obtain ⟨G, hG, hCG⟩ := allg_cover hτ hh C hCc
      have := single_le_sum (f := fun G => if C ∈ G then (C.card : ℝ) else 0)
        (fun G _ => by positivity) (List.mem_toFinset.mpr hG)
      simpa [hCG] using this
    calc ∑ C ∈ Lf, (C.card : ℝ) ≤ ∑ C ∈ Lf, ∑ G ∈ Ag, if C ∈ G then (C.card : ℝ) else 0 :=
          sum_le_sum this
      _ = ∑ G ∈ Ag, ∑ C ∈ Lf, if C ∈ G then (C.card : ℝ) else 0 := sum_comm
      _ = ∑ G ∈ Ag, ∑ C ∈ Lf.filter (· ∈ G), (C.card : ℝ) := by
          refine sum_congr rfl fun G _ => ?_
          exact (sum_filter (s := Lf) (fun C => C ∈ G) (fun C => (C.card : ℝ))).symm
  set tot := ∑ C ∈ Lf, (C.card : ℝ)
  have hAc0 : (0 : ℝ) < Ag.card := by exact_mod_cast hAne.card_pos
  obtain ⟨G, hG, hGge⟩ := exists_le_of_sum_le hAne (f := fun _ => tot / Ag.card)
    (g := fun G => ∑ C ∈ Lf.filter (· ∈ G), (C.card : ℝ)) (by
      rw [sum_const, nsmul_eq_mul, mul_div_cancel₀ _ hAc0.ne']; exact hcov)
  refine ⟨i', hi', Lf.filter (· ∈ G), fun C hC => (mem_filter.mp (mem_filter.mp
    (mem_filter.mp hC).1).1).1, ?_, fun C hC => (mem_filter.mp (mem_filter.mp hC).1).2, ?_⟩
  · have hsub : Lf.filter (· ∈ G) ⊆ G := fun C hC => (mem_filter.mp hC).2
    rcases allg_mono hτ hw hp hh (List.mem_toFinset.mp hG) with h | h
    · exact Or.inl (famInc_mono h hsub)
    · exact Or.inr (famDec_mono h hsub)
  · refine le_trans ?_ hGge
    have h1 : (1 / 2 : ℝ) ^ (i - i') * (X.card / (4 * k)) ≤ tot := hgt.le
    rw [le_div_iff₀ hAc0]
    have h2 : (Ag.card : ℝ) * τ ≤ 4 * X.card := by linarith
    have hp2 : (0 : ℝ) ≤ (1 / 2 : ℝ) ^ (i - i') := by positivity
    have e : (1 / 2 : ℝ) ^ (i - i') * τ / (16 * k) * Ag.card =
        ((1 / 2 : ℝ) ^ (i - i') / (16 * k)) * (Ag.card * τ) := by ring
    rw [e]
    calc ((1 / 2 : ℝ) ^ (i - i') / (16 * k)) * (Ag.card * τ) ≤
          ((1 / 2 : ℝ) ^ (i - i') / (16 * k)) * (4 * X.card) :=
          mul_le_mul_of_nonneg_left h2 (by positivity)
      _ = (1 / 2 : ℝ) ^ (i - i') * (X.card / (4 * k)) := by field_simp; ring
      _ ≤ tot := h1

end S052

end OneCat

/-! ### Replacing representatives by rooted agreement sets -/

open Finset

namespace OneCat

namespace S052

open BT Classical

lemma mn_inj {𝔄 : Finset (Finset ℕ)} (hne : ∀ Y ∈ 𝔄, Y.Nonempty)
    (hd : ∀ Y ∈ 𝔄, ∀ Y' ∈ 𝔄, Y ≠ Y' → Disjoint Y Y') {Y Y' : Finset ℕ} (hY : Y ∈ 𝔄)
    (hY' : Y' ∈ 𝔄) (h : mn Y = mn Y') : Y = Y' := by
  by_contra hc
  have a := mn_mem (hne Y hY)
  rw [h] at a
  exact disjoint_left.mp (hd Y hY Y' hY' hc) a (mn_mem (hne Y' hY'))

lemma card_reps {𝔄 : Finset (Finset ℕ)} (hne : ∀ Y ∈ 𝔄, Y.Nonempty)
    (hd : ∀ Y ∈ 𝔄, ∀ Y' ∈ 𝔄, Y ≠ Y' → Disjoint Y Y') : (𝔄.image mn).card = 𝔄.card :=
  card_image_of_injOn fun _ hY _ hY' h => mn_inj hne hd hY hY' h

lemma mem_of_two {𝔄 : Finset (Finset ℕ)} (hd : ∀ Y ∈ 𝔄, ∀ Y' ∈ 𝔄, Y ≠ Y' → Disjoint Y Y')
    {Y Y' : Finset ℕ} (hY : Y ∈ 𝔄) (hY' : Y' ∈ 𝔄) {x : ℕ} (h : x ∈ Y) (h' : x ∈ Y') : Y = Y' := by
  by_contra hc
  exact disjoint_left.mp (hd Y hY Y' hY' hc) h h'

/-- **Assembly.** Pairwise separated sets `Y ∈ 𝔄`, each containing a rooted agreement set of
`n` leaves, and an unrooted agreement set `S` of representatives give an unrooted agreement set
of `|S| n` leaves. -/
theorem assemble {t : ℕ → BT} {k : ℕ} (hk : 1 ≤ k) (hw : ∀ v < k, (t v).WF)
    {𝔄 : Finset (Finset ℕ)} (hne : ∀ Y ∈ 𝔄, Y.Nonempty)
    (hsep : ∀ Y ∈ 𝔄, ∀ Y' ∈ 𝔄, Y ≠ Y' → Disjoint Y Y' ∧ ∀ v < k, SepT (t v) Y Y') (n : ℕ)
    (hg : ∀ Y ∈ 𝔄, ∃ S' ⊆ Y, S'.card = n ∧ RAg t k S') {S : Finset ℕ} (hS : S ⊆ 𝔄.image mn)
    (hU : UAg t k S) : ∃ U ⊆ 𝔄.biUnion id, U.card = S.card * n ∧ UAg t k U := by
  have hd : ∀ Y ∈ 𝔄, ∀ Y' ∈ 𝔄, Y ≠ Y' → Disjoint Y Y' := fun Y hY Y' hY' h =>
    (hsep Y hY Y' hY' h).1
  have hg' : ∀ Y, ∃ S' : Finset ℕ, Y ∈ 𝔄 → S' ⊆ Y ∧ S'.card = n ∧ RAg t k S' := by
    intro Y
    by_cases hY : Y ∈ 𝔄
    · obtain ⟨S', h1, h2, h3⟩ := hg Y hY
      exact ⟨S', fun _ => ⟨h1, h2, h3⟩⟩
    · exact ⟨∅, fun h => absurd h hY⟩
  choose g hgs using hg'
  set 𝔄S := 𝔄.filter (fun Y => mn Y ∈ S) with h𝔄S
  have h𝔄S𝔄 : 𝔄S ⊆ 𝔄 := filter_subset _ _
  set U := 𝔄S.biUnion g with hUdef
  have hUc : U.card = S.card * n := by
    rw [hUdef, card_biUnion]
    · rw [sum_congr rfl fun Y hY => (hgs Y (h𝔄S𝔄 hY)).2.1, sum_const, smul_eq_mul]
      congr 1
      have : 𝔄S.image mn = S := by
        ext x
        simp only [mem_image, h𝔄S, mem_filter]
        constructor
        · rintro ⟨Y, ⟨-, hx⟩, rfl⟩; exact hx
        · intro hx
          obtain ⟨Y, hY, rfl⟩ := mem_image.mp (hS hx)
          exact ⟨Y, ⟨hY, hx⟩, rfl⟩
      rw [← this, card_image_of_injOn fun _ hY _ hY' h => mn_inj hne hd (h𝔄S𝔄 hY) (h𝔄S𝔄 hY') h]
    · intro Y hY Y' hY' hne'
      exact disjoint_of_subset_left (hgs Y (h𝔄S𝔄 hY)).1 (disjoint_of_subset_right
        (hgs Y' (h𝔄S𝔄 hY')).1 (hd Y (h𝔄S𝔄 hY) Y' (h𝔄S𝔄 hY') hne'))
  -- the blocks
  have hmemU : ∀ x ∈ U, ∃ Y ∈ 𝔄S, x ∈ g Y := fun x hx => mem_biUnion.mp hx
  set β : ℕ → Finset ℕ := fun x => if h : ∃ Y ∈ 𝔄S, x ∈ Y then h.choose else ∅ with hβ
  have hβspec : ∀ x ∈ U, β x ∈ 𝔄S ∧ x ∈ g (β x) := by
    intro x hx
    obtain ⟨Y, hY, hxY⟩ := hmemU x hx
    have hex : ∃ Y ∈ 𝔄S, x ∈ Y := ⟨Y, hY, (hgs Y (h𝔄S𝔄 hY)).1 hxY⟩
    have e1 : β x = hex.choose := by simp only [hβ, dif_pos hex]
    obtain ⟨h1, h2⟩ := hex.choose_spec
    have : hex.choose = Y := mem_of_two hd (h𝔄S𝔄 h1) (h𝔄S𝔄 hY) h2 ((hgs Y (h𝔄S𝔄 hY)).1 hxY)
    rw [e1, this]; exact ⟨hY, hxY⟩
  have hB : ∀ v < k, BlockHyp (t v) U S β (fun x => mn (β x)) := by
    intro v hv
    refine ⟨fun x hx => ?_, fun x hx y hy hxy => ?_⟩
    · obtain ⟨h1, h2⟩ := hβspec x hx
      obtain ⟨h1𝔄, h1S⟩ := mem_filter.mp h1
      exact ⟨(hgs _ h1𝔄).1 h2, mn_mem (hne _ h1𝔄), h1S⟩
    · have h1 := h𝔄S𝔄 (hβspec x hx).1
      have h2 := h𝔄S𝔄 (hβspec y hy).1
      exact ⟨(hsep _ h1 _ h2 hxy).1, (hsep _ h1 _ h2 hxy).2 v hv⟩
  refine ⟨U, ?_, hUc, uag_blocks hk hw hB ?_ hU⟩
  · intro x hx
    obtain ⟨Y, hY, hxY⟩ := hmemU x hx
    exact mem_biUnion.mpr ⟨Y, h𝔄S𝔄 hY, (hgs Y (h𝔄S𝔄 hY)).1 hxY⟩
  · intro x hx y hy z hz hxy hxz hyz e1 e2 v hv
    have hx' := (hβspec x hx).2
    have hy' := (hβspec y hy).2
    have hz' := (hβspec z hz).2
    rw [← e1] at hy'
    rw [← e2, ← e1] at hz'
    exact (hgs _ (h𝔄S𝔄 (hβspec x hx).1)).2.2 v hv x hx' y hy' z hz' hxy hxz hyz

end S052

end OneCat

/-! ### Proposition 6 -/

open Finset

namespace OneCat

namespace S052

open BT Classical

/-- The hypotheses of Proposition 6: `k ≥ 2` plane trees containing the set `X0`, which do not
agree, as unrooted trees, on any set of `m ≥ 2` leaves of `X0`. -/
structure P6Hyp (k m : ℕ) (t : ℕ → BT) (X0 : Finset ℕ) : Prop where
  hk : 2 ≤ k
  hm : 2 ≤ m
  wf : ∀ v < k, (t v).WF
  pl : ∀ v < k, Plane (t v)
  sub : ∀ v < k, X0 ⊆ (t v).leaves
  no : ∀ S ⊆ X0, S.card = m → ¬ UAg t k S

/-- The statement of Proposition 6 for one `j`. -/
def P6 (k m : ℕ) (t : ℕ → BT) (X0 : Finset ℕ) (j : ℕ) : Prop :=
  ∀ X ⊆ X0, (2 : ℝ) ^ sq k m j ≤ X.card → ∃ S ⊆ X, S.card = 2 ^ j ∧ RAg t k S

/-- The situation `(S_i)` of the proof, for the tree `t u`. -/
structure Sit (k m : ℕ) (t : ℕ → BT) (X0 : Finset ℕ) (i i0 u : ℕ) (X' : Finset ℕ)
    (F : Finset (Finset ℕ)) : Prop where
  hu : u < k
  hii0 : i < i0
  sub : X' ⊆ X0
  cov : F.biUnion id = X'
  ne : ∀ C ∈ F, C.Nonempty
  sep : ∀ C ∈ F, ∀ D ∈ F, C ≠ D → Disjoint C D ∧ SepT (t u) C D
  conv : ∀ C ∈ F, ∀ a ∈ C, ∀ c ∈ C, ∀ b ∈ X', a < b → b < c → b ∈ C
  mono : FamInc (t u) F ∨ FamDec (t u) F
  lev : ∀ C ∈ F, Lev k m i C
  size : (1 / 2 : ℝ) ^ (i0 - i) * (2 : ℝ) ^ sq k m (i0 + 1) / (64 * k ^ 2) ≤ X'.card

variable {k m : ℕ} {t : ℕ → BT} {X0 : Finset ℕ}

lemma sit_of_group (H : P6Hyp k m t X0) {v : ℕ} (hv : v < k) {τ : ℝ} {X : Finset ℕ} (hX : X ⊆ X0)
    {F : Finset (Finset ℕ)} (hF : F ⊆ cls τ X (t v)) (hmono : FamInc (t v) F ∨ FamDec (t v) F)
    {i i0 : ℕ} (hlev : ∀ C ∈ F, Lev k m i C) (hii0 : i < i0)
    (hsize : (1 / 2 : ℝ) ^ (i0 - i) * (2 : ℝ) ^ sq k m (i0 + 1) / (64 * k ^ 2) ≤
      ∑ C ∈ F, (C.card : ℝ)) : Sit k m t X0 i i0 v (F.biUnion id) F := by
  have hsubX : F.biUnion id ⊆ X := biUnion_subset.mpr fun C hC => (cls_sub (hF hC)).2.1
  refine ⟨hv, hii0, hsubX.trans hX, rfl, fun C hC => (cls_sub (hF hC)).1,
    fun C hC D hD h => cls_sep (H.wf v hv) (hF hC) (hF hD) h,
    fun C hC a ha c hc b hb h1 h2 => cls_convex (H.pl v hv) (hF hC) a ha c hc b (hsubX hb)
      (H.sub v hv (hX (hsubX hb))) h1 h2, hmono, hlev, ?_⟩
  have e := card_biUnion (s := F) (t := id) fun C hC D hD h => (cls_sep (H.wf v hv) (hF hC) (hF hD) h).1
  rw [e]
  push_cast
  exact hsize

lemma two_sq_one {k m : ℕ} (hk : 1 ≤ k) : (2 : ℝ) ^ sq k m 1 = 4 * k := by
  simp only [sq]
  rw [Real.rpow_add two_pos, two_rpow_logb hk]; norm_num

lemma tinyS_zero (Q : Finset (Finset ℕ)) : tinyS Q 0 = 0 := by
  unfold tinyS
  rw [sum_eq_zero]
  intro C hC
  exact absurd (mem_filter.mp hC).2 (not_lt.mpr (Nat.cast_nonneg _))

lemma tinyS_none {Q : Finset (Finset ℕ)} {θ : ℝ} (h : ∀ C ∈ Q, θ ≤ (C.card : ℝ)) :
    tinyS Q θ = 0 := by
  unfold tinyS
  rw [sum_eq_zero]
  intro C hC
  exact absurd (mem_filter.mp hC).2 (not_lt.mpr (h C (mem_filter.mp hC).1))

lemma clsFam_cls (H : P6Hyp k m t X0) {X : Finset ℕ} (hX : X ⊆ X0) {τ : ℝ} (hτ : 1 ≤ τ) :
    ClsFam t k X (fun v => cls τ X (t v)) τ :=
  ⟨fun _ _ _ hC => ⟨(cls_sub hC).1, (cls_sub hC).2.1⟩,
    fun v hv _ hx => cls_cover (H.sub v hv (hX hx)) hx,
    fun v hv _ hC _ hD h => cls_sep (H.wf v hv) hC hD h,
    fun v hv _ hC a ha c hc b hb h1 h2 => cls_convex (H.pl v hv) hC a ha c hc b hb
      (H.sub v hv (hX hb)) h1 h2,
    fun _ _ _ hC => cls_card hτ hC⟩

/-- **The descent**: the situation `(S_i)` cannot occur. -/
theorem descent (H : P6Hyp k m t X0) (j : ℕ) (hjm : 2 ^ j < m) (IH : ∀ i < j, P6 k m t X0 i) :
    ∀ i, i < j → ∀ i0, i0 ≤ j → ∀ u X' F, Sit k m t X0 i i0 u X' F → False := by
  intro i
  induction i using Nat.strong_induction_on with
  | _ i ihi =>
  intro hij i0 hi0j u X' F hS
  have hk1 : 1 ≤ k := by have := H.hk; omega
  have hm1 : 1 ≤ m := by have := H.hm; omega
  have hk0 : (0 : ℝ) < k := by exact_mod_cast hk1
  set τi := 4 * k * (2 : ℝ) ^ sq k m (i + 1) with hτidef
  set a := ar (mq m i) (k - 1) with hadef
  have ha0 : 0 ≤ a := ar_nonneg (mq_pos hm1 i) _
  have hsz : (2 : ℝ) ^ (a + 1) ≤ X'.card / (2 * k * τi) := size_one hk1 hm1 hS.hii0 hS.size
  have h2s : (1 : ℝ) ≤ (2 : ℝ) ^ sq k m (i + 1) :=
    Real.one_le_rpow (by norm_num) (sq_nonneg hk1 hm1 _)
  have hτi1 : 1 ≤ τi := by
    have : (1 : ℝ) ≤ k := by exact_mod_cast hk1
    nlinarith
  have h2a : (2 : ℝ) ≤ (2 : ℝ) ^ (a + 1) := by
    have := Real.rpow_le_rpow_of_exponent_le (by norm_num : (1 : ℝ) ≤ 2) (by linarith : (1 : ℝ) ≤ a + 1)
    simpa using this
  have hpos : (0 : ℝ) < 2 * k * τi := by positivity
  have hXτ : 2 * (2 * k * τi) ≤ (X'.card : ℝ) := by
    have := (le_div_iff₀ hpos).mp (h2a.trans hsz); linarith
  have hheavy : ∀ v < k, Heavy τi X' (t v) := by
    intro v hv
    unfold Heavy
    rw [inter_eq_right.mpr (hS.sub.trans (H.sub v hv))]
    have : τi ≤ 2 * k * τi := by
      have : (1 : ℝ) ≤ k := by exact_mod_cast hk1
      nlinarith
    linarith
  set θ : ℝ := if i = 0 then 0 else 4 * k * (2 : ℝ) ^ sq k m i with hθ
  by_cases hc : ∃ v < k, v ≠ u ∧ (X'.card : ℝ) / (4 * k) < tinyS (cls τi X' (t v)) θ
  · -- (c): descent to a smaller level
    obtain ⟨v, hv, -, hlt⟩ := hc
    have hi1 : 1 ≤ i := by
      by_contra h0
      have : i = 0 := by omega
      rw [hθ, if_pos this, tinyS_zero] at hlt
      have : (0 : ℝ) ≤ X'.card / (4 * k) := by positivity
      linarith
    rw [hθ, if_neg (by omega)] at hlt
    obtain ⟨i', hi', F', hF', hmono, hlev, hsum⟩ :=
      pick_group hk1 hm1 hi1 hτi1 (H.wf v hv) (H.pl v hv) (hheavy v hv) hlt
    have hS' := sit_of_group H hv hS.sub hF' hmono hlev hi' (i0 := i) (by
      refine le_trans ?_ hsum
      rw [hτidef]
      have hp : (0 : ℝ) ≤ (1 / 2 : ℝ) ^ (i - i') * (2 : ℝ) ^ sq k m (i + 1) := by positivity
      have e : (1 / 2 : ℝ) ^ (i - i') * (4 * k * (2 : ℝ) ^ sq k m (i + 1)) / (16 * k) =
          (1 / 2 : ℝ) ^ (i - i') * (2 : ℝ) ^ sq k m (i + 1) / 4 := by field_simp; ring
      rw [mul_assoc, ← mul_assoc ((1 / 2 : ℝ) ^ (i - i')), ← mul_assoc] at e ⊢
      have : (1 : ℝ) ≤ k := by exact_mod_cast hk1
      have h64 : (4 : ℝ) ≤ 64 * k ^ 2 := by nlinarith
      calc (1 / 2 : ℝ) ^ (i - i') * (2 : ℝ) ^ sq k m (i + 1) / (64 * k ^ 2)
          ≤ (1 / 2 : ℝ) ^ (i - i') * (2 : ℝ) ^ sq k m (i + 1) / 4 :=
            div_le_div_of_nonneg_left hp (by norm_num) h64
        _ = _ := by
            field_simp; ring)
    exact ihi i' (by omega) (by omega) i (by omega) v _ F' hS'
  · -- (d): many separated cells, and a contradiction
    push Not at hc
    set Q : ℕ → Finset (Finset ℕ) := fun v => if v = u then F else cls τi X' (t v) with hQdef
    have hQu : Q u = F := if_pos rfl
    have hQv : ∀ v, v ≠ u → Q v = cls τi X' (t v) := fun v h => if_neg h
    have hFX : ∀ C ∈ F, C ⊆ X' := fun C hC => hS.cov ▸ subset_biUnion_of_mem id hC
    have hlevτ : ∀ C ∈ F, (C.card : ℝ) ≤ τi := fun C hC => (hS.lev C hC).2.le
    have hQ : ClsFam t k X' Q τi := by
      have hc := clsFam_cls H hS.sub hτi1
      refine ⟨fun v hv C hC => ?_, fun v hv x hx => ?_, fun v hv C hC D hD h => ?_,
        fun v hv C hC a ha c hc' b hb h1 h2 => ?_, fun v hv C hC => ?_⟩
      · by_cases e : v = u
        · rw [e, hQu] at hC; exact ⟨hS.ne C hC, hFX C hC⟩
        · rw [hQv v e] at hC; exact hc.sub v hv C hC
      · by_cases e : v = u
        · rw [e, hQu]; rw [← hS.cov] at hx
          obtain ⟨C, hC, hxC⟩ := mem_biUnion.mp hx; exact ⟨C, hC, hxC⟩
        · rw [hQv v e]; exact hc.cover v hv x hx
      · by_cases e : v = u
        · rw [e, hQu] at hC hD; rw [e]; exact hS.sep C hC D hD h
        · rw [hQv v e] at hC hD; exact hc.sep v hv C hC D hD h
      · by_cases e : v = u
        · rw [e, hQu] at hC; exact hS.conv C hC a ha c hc' b hb h1 h2
        · rw [hQv v e] at hC; exact hc.conv v hv C hC a ha c hc' b hb h1 h2
      · by_cases e : v = u
        · rw [e, hQu] at hC; exact hlevτ C hC
        · rw [hQv v e] at hC; exact hc.card v hv C hC
    have htiny : ∀ v < k, tinyS (Q v) θ ≤ X'.card / (4 * k) := by
      intro v hv
      by_cases e : v = u
      · rw [e, hQu]
        have : tinyS F θ = 0 := by
          by_cases hi0 : i = 0
          · rw [hθ, if_pos hi0, tinyS_zero]
          · rw [hθ, if_neg hi0]
            exact tinyS_none fun C hC => ((hS.lev C hC).1.resolve_left hi0)
        rw [this]; positivity
      · rw [hQv v e]; exact hc v hv e
    set β : ℝ := (2 : ℝ) ^ sq k m i with hβdef
    have hβ0 : 0 < β := by positivity
    have hβ : β ≤ 1 ∨ 4 * k * β ≤ θ := by
      by_cases hi0 : i = 0
      · left; rw [hβdef, hi0]; simp [sq]
      · right; rw [hθ, if_neg hi0]
    set q := ⌊(X'.card : ℝ) / (2 * k * τi)⌋₊ with hqdef
    have hq1 : (q : ℝ) ≤ X'.card / (2 * k * τi) := Nat.floor_le (by positivity)
    have hq2 : (X'.card : ℝ) / (2 * k * τi) < q + 1 := Nat.lt_floor_add_one _
    have hq : ((q : ℝ) - 1) * (k * τi) < X'.card / 2 := by
      have : (q : ℝ) * (2 * k * τi) ≤ X'.card := (le_div_iff₀ hpos).mp hq1
      have : 0 < k * τi := by positivity
      nlinarith
    obtain ⟨𝔄, h𝔄c, h𝔄Y, h𝔄sep⟩ := cell_step hk1 hQ (by linarith) hβ0 hβ htiny q hq
    have hne : ∀ Y ∈ 𝔄, Y.Nonempty := fun Y hY => (h𝔄Y Y hY).2.1
    have hd : ∀ Y ∈ 𝔄, ∀ Y' ∈ 𝔄, Y ≠ Y' → Disjoint Y Y' := fun Y hY Y' hY' h =>
      (h𝔄sep Y hY Y' hY' h).1
    set R := 𝔄.image mn with hRdef
    have hRc : R.card = q := by rw [hRdef, card_reps hne hd, h𝔄c]
    have hRX : R ⊆ X' := by
      intro x hx
      obtain ⟨Y, hY, rfl⟩ := mem_image.mp hx
      exact (h𝔄Y Y hY).1 (mn_mem (hne Y hY))
    have hRX0 : R ⊆ X0 := hRX.trans hS.sub
    -- the size of `R`
    have hlogq : a < Real.logb 2 (R.card : ℝ) := by
      rw [hRc]
      have h2a1 : (1 : ℝ) ≤ (2 : ℝ) ^ a := Real.one_le_rpow (by norm_num) ha0
      have e : (2 : ℝ) ^ (a + 1) = 2 * (2 : ℝ) ^ a := by
        rw [Real.rpow_add two_pos, Real.rpow_one]; ring
      have hqa : (2 : ℝ) ^ a < q := by linarith
      have hq0 : (0 : ℝ) < q := lt_of_lt_of_le (by positivity) hqa.le
      exact (Real.lt_logb_iff_rpow_lt one_lt_two hq0).mpr hqa
    -- the classes of the tree `t u`
    have hcl : ∀ x, ∃ C, x ∈ X' → C ∈ F ∧ x ∈ C := by
      intro x
      by_cases hx : x ∈ X'
      · rw [← hS.cov] at hx
        obtain ⟨C, hC, hxC⟩ := mem_biUnion.mp hx
        exact ⟨C, fun _ => ⟨hC, hxC⟩⟩
      · exact ⟨∅, fun h => absurd h hx⟩
    choose cF hcF using hcl
    have hcF_ne : ∀ Y ∈ 𝔄, ∀ Y' ∈ 𝔄, Y ≠ Y' → cF (mn Y) ≠ cF (mn Y') := by
      intro Y hY Y' hY' hne'
      obtain ⟨-, hsep⟩ := h𝔄sep Y hY Y' hY' hne'
      obtain ⟨-, C, hC, D, hD, hCD, hYC, hY'D⟩ := hsep u hS.hu
      rw [hQu] at hC hD
      have m1 : mn Y ∈ X' := (h𝔄Y Y hY).1 (mn_mem (hne Y hY))
      have m2 : mn Y' ∈ X' := (h𝔄Y Y' hY').1 (mn_mem (hne Y' hY'))
      have e1 : cF (mn Y) = C := by
        by_contra h
        exact disjoint_left.mp (hS.sep _ (hcF _ m1).1 C hC h).1 (hcF _ m1).2 (hYC (mn_mem (hne Y hY)))
      have e2 : cF (mn Y') = D := by
        by_contra h
        exact disjoint_left.mp (hS.sep _ (hcF _ m2).1 D hD h).1 (hcF _ m2).2
          (hY'D (mn_mem (hne Y' hY')))
      rw [e1, e2]; exact hCD
    have hcls : ∀ x ∈ R, ∀ y ∈ R, x ≠ y → cF x ≠ cF y := by
      intro x hx y hy hxy
      obtain ⟨Y, hY, rfl⟩ := mem_image.mp hx
      obtain ⟨Y', hY', rfl⟩ := mem_image.mp hy
      exact hcF_ne Y hY Y' hY' (fun e => hxy (by rw [e]))
    have hRleaves : R ⊆ (t u).leaves := hRX0.trans (H.sub u hS.hu)
    have hchain : ∀ S ⊆ R, AgreeT (t u) S := by
      intro S hSR
      have hSl : S ⊆ (t u).leaves := hSR.trans hRleaves
      rcases hS.mono with hm | hm
      · refine agreeT_of_inc (H.wf u hS.hu) ⟨hSl, fun x hx y hy z hz hyz h1 h2 => ?_⟩
        have hx' := hRX (hSR hx); have hy' := hRX (hSR hy); have hz' := hRX (hSR hz)
        exact hm _ (hcF x hx').1 _ (hcF y hy').1 _ (hcF z hz').1
          (hcls x (hSR hx) y (hSR hy) (by omega)) (hcls x (hSR hx) z (hSR hz) (by omega))
          (hcls y (hSR hy) z (hSR hz) hyz) x (hcF x hx').2 y (hcF y hy').2 z (hcF z hz').2 h1 h2
      · refine agreeT_of_dec (H.wf u hS.hu) ⟨hSl, fun x hx y hy z hz hyz h1 h2 => ?_⟩
        have hx' := hRX (hSR hx); have hy' := hRX (hSR hy); have hz' := hRX (hSR hz)
        exact hm _ (hcF x hx').1 _ (hcF y hy').1 _ (hcF z hz').1
          (hcls x (hSR hx) y (hSR hy) (by omega)) (hcls x (hSR hx) z (hSR hz) (by omega))
          (hcls y (hSR hy) z (hSR hz) hyz) x (hcF x hx').2 y (hcF y hy').2 z (hcF z hz').2 h1 h2
    -- Proposition 5 for the other trees
    set t' : ℕ → BT := fun v => t (if v < u then v else v + 1) with ht'
    have hu := hS.hu
    have hw' : ∀ v < k - 1, (t' v).WF := fun v hv => H.wf _ (by split_ifs <;> omega)
    have hp' : ∀ v < k - 1, PlaneOn (t' v) R := fun v hv =>
      planeOn_of_plane (H.pl _ (by split_ifs <;> omega)) R
    have hl' : ∀ v < k - 1, R ⊆ (t' v).leaves := fun v hv =>
      hRX0.trans (H.sub _ (by split_ifs <;> omega))
    have hm' : 2 ≤ mq m i := mq_two (lt_of_le_of_lt (Nat.pow_le_pow_right (by norm_num) hij.le) hjm)
    obtain ⟨S, hSR, hSc, hSag⟩ := prop5G t' (k - 1) (mq m i) hm' hw' R hp' hl' hlogq
    have hSl : ∀ v < k, S ⊆ (t v).leaves := fun v hv => hSR.trans (hRX0.trans (H.sub v hv))
    have hall : ∀ v < k, AgreeCT (t v) S := by
      intro v hv
      refine (agreeT_iff (H.wf v hv) (hSl v hv)).mp ?_
      rcases lt_trichotomy v u with h | h | h
      · have := hSag v (by omega)
        simp only [ht', if_pos h] at this; exact this
      · rw [h]; exact hchain S hSR
      · have := hSag (v - 1) (by omega)
        simp only [ht', if_neg (show ¬ v - 1 < u by omega), show v - 1 + 1 = v by omega] at this
        exact this
    have hUS : UAg t k S := by
      intro v hv a ha b hb c hc' d hd' h1 h2 h3 h4 h5 h6
      rw [← hall v hv a ha b hb c hc' d hd' h1 h2 h3 h4 h5 h6,
        ← hall 0 (by omega) a ha b hb c hc' d hd' h1 h2 h3 h4 h5 h6]
    -- rooted agreement sets in the cells, and the assembly
    have hg : ∀ Y ∈ 𝔄, ∃ S' ⊆ Y, S'.card = 2 ^ i ∧ RAg t k S' := fun Y hY =>
      IH i hij Y ((h𝔄Y Y hY).1.trans hS.sub) (h𝔄Y Y hY).2.2
    obtain ⟨U, hU𝔄, hUc, hUag⟩ := assemble hk1 H.wf hne
      (fun Y hY Y' hY' h => ⟨(h𝔄sep Y hY Y' hY' h).1, fun v hv => ((h𝔄sep Y hY Y' hY' h).2 v hv).1⟩)
      (2 ^ i) hg hSR hUS
    have hmU : m ≤ U.card := by
      rw [hUc, hSc, mul_comm]; exact mq_mul m i
    obtain ⟨S'', hS''U, hS''c⟩ := exists_subset_card_eq hmU
    have hUX0 : U ⊆ X0 := fun x hx => by
      obtain ⟨Y, hY, hxY⟩ := mem_biUnion.mp (hU𝔄 hx)
      exact hS.sub ((h𝔄Y Y hY).1 hxY)
    exact H.no S'' (hS''U.trans hUX0) hS''c (hUag.mono hS''U)

/-- **Proposition 6.** -/
theorem prop6 (H : P6Hyp k m t X0) : ∀ j, j ≤ Nat.clog 2 m → P6 k m t X0 j := by
  intro j
  induction j using Nat.strong_induction_on with
  | _ j IH =>
  intro hj X hX hXc
  have hk1 : 1 ≤ k := by have := H.hk; omega
  have hm1 : 1 ≤ m := by have := H.hm; omega
  have hk0 : (0 : ℝ) < k := by exact_mod_cast hk1
  rcases j with _ | j
  · have : (1 : ℝ) ≤ X.card := by simpa [sq] using hXc
    obtain ⟨x, hx⟩ : X.Nonempty := card_pos.mp (by exact_mod_cast (by linarith : (0 : ℝ) < X.card))
    exact ⟨{x}, singleton_subset_iff.mpr hx, by simp, rag_single t k x⟩
  have hjm : 2 ^ j < m := Nat.pow_lt_of_lt_clog (by omega)
  have IH' : ∀ i ≤ j, P6 k m t X0 i := fun i hi => IH i (by omega) (by omega)
  have h4k : 4 * (k : ℝ) ≤ X.card := by
    rw [← two_sq_one (m := m) hk1]
    exact le_trans (Real.rpow_le_rpow_of_exponent_le (by norm_num) (sq_mono hk1 hm1 (by omega))) hXc
  set τ : ℝ := X.card / (4 * k) with hτdef
  have hτ1 : 1 ≤ τ := by rw [hτdef, le_div_iff₀ (by positivity)]; linarith
  have hX0 : (0 : ℝ) < X.card := by linarith
  set θ : ℝ := if j = 0 then 0 else 4 * k * (2 : ℝ) ^ sq k m j with hθ
  have hQ := clsFam_cls H hX hτ1
  by_cases ha : ∀ v < k, tinyS (cls τ X (t v)) θ ≤ X.card / (4 * k)
  · -- (a)
    set β : ℝ := (2 : ℝ) ^ sq k m j with hβdef
    have hβ0 : 0 < β := by positivity
    have hβ : β ≤ 1 ∨ 4 * k * β ≤ θ := by
      by_cases hj0 : j = 0
      · left; rw [hβdef, hj0]; simp [sq]
      · right; rw [hθ, if_neg hj0]
    obtain ⟨𝔄, h𝔄c, h𝔄Y, h𝔄sep⟩ := cell_step hk1 hQ (by linarith) hβ0 hβ ha 2 (by
      rw [hτdef]; push_cast; field_simp; linarith)
    obtain ⟨Y1, Y2, h12, rfl⟩ := card_eq_two.mp h𝔄c
    have hY1 := h𝔄Y Y1 (by simp)
    have hY2 := h𝔄Y Y2 (by simp)
    obtain ⟨S1, hS1, hS1c, hS1r⟩ := IH' j le_rfl Y1 (hY1.1.trans hX) hY1.2.2
    obtain ⟨S2, hS2, hS2c, hS2r⟩ := IH' j le_rfl Y2 (hY2.1.trans hX) hY2.2.2
    obtain ⟨hd12, hs12⟩ := h𝔄sep Y1 (by simp) Y2 (by simp) h12
    obtain ⟨-, hs21⟩ := h𝔄sep Y2 (by simp) Y1 (by simp) (Ne.symm h12)
    have hd : Disjoint S1 S2 := disjoint_of_subset_left hS1 (disjoint_of_subset_right hS2 hd12)
    refine ⟨S1 ∪ S2, union_subset (hS1.trans hY1.1) (hS2.trans hY2.1), ?_,
      rag_union hk1 H.wf hd (fun v hv => ⟨(hs12 v hv).1.mono hS1 hS2, (hs21 v hv).1.mono hS2 hS1⟩)
        hS1r hS2r⟩
    rw [card_union_of_disjoint hd, hS1c, hS2c, pow_succ]; ring
  · -- (b)
    push Not at ha
    obtain ⟨v, hv, hlt⟩ := ha
    have hj1 : 1 ≤ j := by
      by_contra h0
      have : j = 0 := by omega
      rw [hθ, if_pos this, tinyS_zero] at hlt
      have : (0 : ℝ) ≤ X.card / (4 * k) := by positivity
      linarith
    rw [hθ, if_neg (by omega)] at hlt
    have hheavy : Heavy τ X (t v) := by
      unfold Heavy
      rw [inter_eq_right.mpr (hX.trans (H.sub v hv)), hτdef, div_lt_iff₀ (by positivity)]
      have : (1 : ℝ) ≤ k := by exact_mod_cast hk1
      nlinarith
    obtain ⟨i', hi', F', hF', hmono, hlev, hsum⟩ :=
      pick_group hk1 hm1 hj1 hτ1 (H.wf v hv) (H.pl v hv) hheavy hlt
    have hS' := sit_of_group H hv hX hF' hmono hlev hi' (i0 := j) (by
      refine le_trans ?_ hsum
      rw [hτdef]
      have hp : (0 : ℝ) ≤ (1 / 2 : ℝ) ^ (j - i') := by positivity
      have e : (1 / 2 : ℝ) ^ (j - i') * (X.card / (4 * k)) / (16 * k) =
          (1 / 2 : ℝ) ^ (j - i') * X.card / (64 * k ^ 2) := by field_simp; ring
      rw [e]
      apply div_le_div_of_nonneg_right _ (by positivity)
      exact mul_le_mul_of_nonneg_left hXc hp)
    exact (descent H j hjm (fun i hi => IH' i hi.le) i' hi' j le_rfl v _ F' hS').elim

end S052

end OneCat

/-! ### Proposition 7 -/

open Finset

namespace OneCat

namespace S052

open BT

lemma ar_mono_left : ∀ (r : ℕ) {x y : ℕ}, 1 ≤ x → x ≤ y → ar x r ≤ ar y r
  | 0, x, y, hx, hxy => Real.logb_le_logb_of_le one_lt_two (by exact_mod_cast hx)
      (by exact_mod_cast hxy)
  | 1, x, y, _, hxy => by
    simp only [ar]; have : (x : ℝ) ≤ y := by exact_mod_cast hxy
    linarith
  | r + 2, x, y, hx, hxy => by
    rw [ar_succ_succ, ar_succ_succ]
    have h1 := ar_mono_left r hx hxy
    have h0 := ar_nonneg hx r
    have hl : 0 ≤ Real.logb 2 ((r : ℝ) + 3) := Real.logb_nonneg one_lt_two (by linarith)
    have : (x : ℝ) ≤ y := by exact_mod_cast hxy
    have hx0 : (0 : ℝ) ≤ x := Nat.cast_nonneg _
    apply mul_le_mul (by linarith) _ (by positivity) (by positivity)
    have : ((r : ℝ) + 1) * (ar x r + 2) ≤ ((r : ℝ) + 1) * (ar y r + 2) :=
      mul_le_mul_of_nonneg_left (by linarith) (by positivity)
    linarith

/-- `a_r(x) / x` is non-decreasing for `r ≥ 1`. -/
lemma ar_ratio {r : ℕ} (hr : 1 ≤ r) {x y : ℕ} (hx : 1 ≤ x) (hxy : x ≤ y) :
    ar x r * y ≤ ar y r * x := by
  rcases r with _ | _ | r
  · omega
  · simp only [ar]; ring_nf; rfl
  · rw [ar_succ_succ, ar_succ_succ]
    have h1 := ar_mono_left r hx hxy
    have : ((r : ℝ) + 1) * (ar x r + 2) ≤ ((r : ℝ) + 1) * (ar y r + 2) :=
      mul_le_mul_of_nonneg_left (by linarith) (by positivity)
    have hxy0 : (0 : ℝ) ≤ (x : ℝ) * y := by positivity
    nlinarith

lemma mq_zero (m : ℕ) : mq m 0 = m := by simp [mq]

lemma ar_mq_le {r : ℕ} (hr : 1 ≤ r) {m i : ℕ} (hm : 2 ≤ m) (hi : 1 ≤ i) (him : 2 ^ i ≤ m) :
    ar (mq m i) r ≤ (1 / 2 : ℝ) ^ (i - 1) * ar m r := by
  set c := mq m i
  have hc1 : 1 ≤ c := mq_pos (by omega) i
  have hlt : 2 ^ i * c < m + 2 ^ i := mq_le m i
  have h2i : 2 ≤ 2 ^ i := by
    calc 2 = 2 ^ 1 := rfl
      _ ≤ 2 ^ i := Nat.pow_le_pow_right (by norm_num) hi
  have hcm : c ≤ m := by
    by_contra h
    push Not at h
    have : 2 ^ i * m < 2 ^ i * c := Nat.mul_lt_mul_of_pos_left h (Nat.two_pow_pos i)
    nlinarith
  have hrat := ar_ratio hr hc1 hcm
  have hm0 : (0 : ℝ) < m := by exact_mod_cast (by omega : 0 < m)
  have ha0 := ar_nonneg (by omega : 1 ≤ m) r
  -- `c 2^i < 2m`
  have hc2 : (c : ℝ) * 2 ^ i ≤ 2 * m := by
    have : c * 2 ^ i ≤ 2 * m := by rw [mul_comm]; omega
    exact_mod_cast this
  have e : (1 / 2 : ℝ) ^ (i - 1) * 2 ^ i = 2 := by
    obtain ⟨i', rfl⟩ : ∃ i', i = i' + 1 := ⟨i - 1, by omega⟩
    rw [show i' + 1 - 1 = i' by omega, pow_succ, ← mul_assoc, ← mul_pow]; norm_num
  have hcm' : (c : ℝ) ≤ (1 / 2 : ℝ) ^ (i - 1) * m := by
    have h2 : (0 : ℝ) < 2 ^ i := by positivity
    have : (c : ℝ) * 2 ^ i ≤ (1 / 2 : ℝ) ^ (i - 1) * m * 2 ^ i := by
      calc (c : ℝ) * 2 ^ i ≤ 2 * m := hc2
        _ = (1 / 2 : ℝ) ^ (i - 1) * 2 ^ i * m := by rw [e]
        _ = (1 / 2 : ℝ) ^ (i - 1) * m * 2 ^ i := by ring
    exact le_of_mul_le_mul_right this h2
  have : ar c r * m ≤ (1 / 2 : ℝ) ^ (i - 1) * ar m r * m := by
    calc ar c r * m ≤ ar m r * c := hrat
      _ ≤ ar m r * ((1 / 2 : ℝ) ^ (i - 1) * m) := mul_le_mul_of_nonneg_left hcm' ha0
      _ = (1 / 2 : ℝ) ^ (i - 1) * ar m r * m := by ring
  exact le_of_mul_le_mul_right this hm0

lemma geo_half : ∀ n : ℕ, ∑ i ∈ range n, (1 / 2 : ℝ) ^ i ≤ 2
  | n => by
    have := geom_sum_eq (show (1 / 2 : ℝ) ≠ 1 by norm_num) n
    rw [this]
    have : (0 : ℝ) ≤ (1 / 2) ^ n := by positivity
    have e : ((1 / 2 : ℝ) ^ n - 1) / (1 / 2 - 1) = 2 - 2 * (1 / 2) ^ n := by
      field_simp; ring
    rw [e]; linarith

/-- `∑_{i < n} a_r(⌈m/2^i⌉) ≤ 3 a_r(m)` for `2^n ≤ m`. -/
lemma sum_ar_mq {r : ℕ} (hr : 1 ≤ r) {m : ℕ} (hm : 2 ≤ m) :
    ∀ n, 2 ^ n ≤ m → ∑ i ∈ range n, ar (mq m i) r ≤ 3 * ar m r
  | 0, _ => by simp; exact ar_nonneg (by omega) r
  | n + 1, hn => by
    rw [sum_range_succ', mq_zero]
    have ha0 := ar_nonneg (by omega : 1 ≤ m) r
    have : ∑ i ∈ range n, ar (mq m (i + 1)) r ≤ ∑ i ∈ range n, (1 / 2 : ℝ) ^ i * ar m r := by
      refine sum_le_sum fun i hi => ?_
      have hi' := mem_range.mp hi
      have := ar_mq_le hr hm (Nat.succ_pos i) (le_trans (Nat.pow_le_pow_right (by norm_num)
        (by omega)) hn)
      simpa using this
    rw [← sum_mul] at this
    have := geo_half n
    nlinarith

lemma sq_formula (k m : ℕ) : ∀ n, sq k m (n + 1) = 2 + Real.logb 2 k + ∑ i ∈ range n, lam k m i
  | 0 => by simp [sq]
  | n + 1 => by
    rw [sum_range_succ, ← add_assoc, ← sq_formula k m n]; rfl

/-- **Proposition 7.** `k ≥ 2` plane trees containing a set `X0` of leaves with
`log |X0| ≥ 3 a_{k-1}(m) + (11 + 4 log k) ⌈log m⌉ + 2 + log k` agree, as unrooted trees, on some
`m ≥ 2` leaves of `X0`. -/
theorem prop7 (k m : ℕ) (hk : 2 ≤ k) (hm : 2 ≤ m) (t : ℕ → BT) (hw : ∀ v < k, (t v).WF)
    (hp : ∀ v < k, Plane (t v)) (X0 : Finset ℕ) (hX0 : ∀ v < k, X0 ⊆ (t v).leaves)
    (hN : 3 * ar m (k - 1) + (11 + 4 * Real.logb 2 k) * Nat.clog 2 m + 2 + Real.logb 2 k ≤
      Real.logb 2 X0.card) : ∃ S ⊆ X0, S.card = m ∧ UAg t k S := by
  by_contra hno
  push Not at hno
  have H : P6Hyp k m t X0 := ⟨hk, hm, hw, hp, hX0, fun S hS hc hU => hno S hS hc hU⟩
  have hk1 : 1 ≤ k := by omega
  set J := Nat.clog 2 m with hJ
  have hJ1 : 1 ≤ J := Nat.clog_pos one_lt_two (by omega)
  have hlk := logk_nonneg hk1
  have ha0 := ar_nonneg (by omega : 1 ≤ m) (k - 1)
  have hsJ : sq k m J ≤ Real.logb 2 X0.card := by
    obtain ⟨n, hn⟩ : ∃ n, J = n + 1 := ⟨J - 1, by omega⟩
    rw [hn, sq_formula]
    have h2n : 2 ^ n < m := Nat.pow_lt_of_lt_clog (by omega)
    have hs := sum_ar_mq (r := k - 1) (by omega) hm n h2n.le
    have e : ∑ i ∈ range n, lam k m i =
        ∑ i ∈ range n, ar (mq m i) (k - 1) + n * (11 + 4 * Real.logb 2 k) := by
      unfold lam
      rw [sum_add_distrib, sum_add_distrib, sum_const, sum_const, card_range, nsmul_eq_mul,
        nsmul_eq_mul]; ring
    rw [e]
    have : (n : ℝ) * (11 + 4 * Real.logb 2 k) ≤ (J : ℝ) * (11 + 4 * Real.logb 2 k) := by
      apply mul_le_mul_of_nonneg_right _ (by positivity)
      exact_mod_cast (by omega : n ≤ J)
    linarith
  have hX0pos : (0 : ℝ) < X0.card := by
    rcases Nat.eq_zero_or_pos X0.card with h | h
    · rw [h, Nat.cast_zero, Real.logb_zero] at hN
      have : (0 : ℝ) ≤ (11 + 4 * Real.logb 2 k) * J := by positivity
      linarith
    · exact_mod_cast h
  have hc : (2 : ℝ) ^ sq k m J ≤ X0.card := by
    rw [← Real.rpow_logb two_pos (by norm_num) hX0pos]
    exact Real.rpow_le_rpow_of_exponent_le (by norm_num) hsJ
  obtain ⟨S, hS, hSc, hSr⟩ := prop6 H J le_rfl X0 subset_rfl hc
  have hmS : m ≤ S.card := by rw [hSc]; exact Nat.le_pow_clog one_lt_two m
  obtain ⟨S', hS', hS'c⟩ := exists_subset_card_eq hmS
  exact hno S' (hS'.trans hS) hS'c ((uag_of_rag hSr).mono hS')

end S052

end OneCat

/-! ### Normalizing a tree that is plane on a set, and Proposition 7 for such trees -/

open Finset

namespace OneCat

namespace S052

open BT

/-- Swap children so that the left child has the smaller least leaf. -/
noncomputable def srt : BT → BT
  | leaf a => leaf a
  | node l r => if mn l.leaves ≤ mn r.leaves then node (srt l) (srt r) else node (srt r) (srt l)

lemma leaves_srt : ∀ T : BT, (srt T).leaves = T.leaves
  | leaf a => rfl
  | node l r => by
    simp only [srt]
    split_ifs
    · simp only [leaves_node, leaves_srt l, leaves_srt r]
    · simp only [leaves_node, leaves_srt l, leaves_srt r, union_comm]

lemma WF_srt : ∀ {T : BT}, T.WF → (srt T).WF
  | leaf _, _ => trivial
  | node l r, ⟨wl, wr, hd⟩ => by
    simp only [srt]
    split_ifs
    · exact ⟨WF_srt wl, WF_srt wr, by rw [leaves_srt, leaves_srt]; exact hd⟩
    · exact ⟨WF_srt wr, WF_srt wl, by rw [leaves_srt, leaves_srt]; exact hd.symm⟩

lemma trip_srt : ∀ (T : BT) (x y z : ℕ), (srt T).trip x y z ↔ T.trip x y z
  | leaf _, _, _, _ => Iff.rfl
  | node l r, x, y, z => by
    have key : (node (srt l) (srt r)).trip x y z ↔ (node l r).trip x y z := by
      rw [trip_node, trip_node, trip_srt l, trip_srt r, leaves_srt, leaves_srt]
    simp only [srt]
    split_ifs
    · exact key
    · rw [← trip_swap]; exact key

lemma planeOn_leaves_l {l r : BT} (h : PlaneOn (node l r) (node l r).leaves) : PlaneOn l l.leaves :=
  fun a ha b hb c hc h1 h2 ht => h a (by simp [ha]) b (by simp [hb]) c (by simp [hc]) h1 h2
    (Or.inl ht)

lemma planeOn_leaves_r {l r : BT} (h : PlaneOn (node l r) (node l r).leaves) : PlaneOn r r.leaves :=
  fun a ha b hb c hc h1 h2 ht => h a (by simp [ha]) b (by simp [hb]) c (by simp [hc]) h1 h2
    (Or.inr (Or.inl ht))

lemma plane_srt : ∀ {T : BT}, T.WF → PlaneOn T T.leaves → Plane (srt T)
  | leaf _, _, _ => trivial
  | node l r, ⟨wl, wr, hd⟩, hP => by
    have pl := plane_srt wl (planeOn_leaves_l hP)
    have pr := plane_srt wr (planeOn_leaves_r hP)
    simp only [srt]
    split_ifs with h
    · refine ⟨pl, pr, fun x hx y hy => ?_⟩
      rw [leaves_srt] at hx hy
      by_contra hc
      have hyx : y < x := lt_of_le_of_ne (not_lt.mp hc) (fun e => disjoint_left.mp hd hx (e ▸ hy))
      have ha := mn_mem (leaves_nonempty l)
      have hay : mn l.leaves < y := lt_of_le_of_ne (h.trans (mn_le hy))
        (fun e => disjoint_left.mp hd ha (e ▸ hy))
      exact hP _ (by simp [ha]) y (by simp [hy]) x (by simp [hx]) hay hyx
        (Or.inr (Or.inr (Or.inl ⟨ha, hx, hy⟩)))
    · refine ⟨pr, pl, fun y hy x hx => ?_⟩
      rw [leaves_srt] at hx hy
      by_contra hc
      have hxy : x < y := lt_of_le_of_ne (not_lt.mp hc) (fun e => disjoint_left.mp hd hx (e ▸ hy))
      have hb := mn_mem (leaves_nonempty r)
      have hbx : mn r.leaves < x := lt_of_lt_of_le (not_le.mp h) (mn_le hx)
      exact hP _ (by simp [hb]) x (by simp [hx]) y (by simp [hy]) hbx hxy
        (Or.inr (Or.inr (Or.inr ⟨hb, hy, hx⟩)))

/-- A tree that is plane on `Y` induces on `Y` a plane tree. -/
lemma normalize {T : BT} (hw : T.WF) {Y : Finset ℕ} (hY : Y ⊆ T.leaves) (hne : Y.Nonempty)
    (hp : PlaneOn T Y) : ∃ T' : BT, T'.WF ∧ Plane T' ∧ T'.leaves = Y ∧
      ∀ a ∈ Y, ∀ b ∈ Y, ∀ c ∈ Y, ∀ d ∈ Y, (T'.Qt a b c d ↔ T.Qt a b c d) := by
  cases hP : T.prune Y with
  | none =>
    obtain ⟨x, hx⟩ := hne
    exact absurd hx (prune_none Y T hP x (hY hx))
  | some P =>
    obtain ⟨Pw, Pl, Pt⟩ := prune_some Y T P hw hP
    have Pl' : P.leaves = Y := by
      rw [Pl]; ext x; simp only [mem_filter]
      exact ⟨fun h => h.2, fun h => ⟨hY h, h⟩⟩
    have hPp : PlaneOn P P.leaves := by
      intro a ha b hb c hc h1 h2 ht
      rw [Pt a ha c hc b hb] at ht
      rw [Pl'] at ha hb hc
      exact hp a ha b hb c hc h1 h2 ht
    refine ⟨srt P, WF_srt Pw, plane_srt Pw hPp, by rw [leaves_srt, Pl'], fun a ha b hb c hc d hd => ?_⟩
    rw [← Pl'] at ha hb hc hd
    unfold Qt
    rw [trip_srt, trip_srt, trip_srt, trip_srt, Pt a ha b hb c hc, Pt a ha b hb d hd,
      Pt c hc d hd a ha, Pt c hc d hd b hb]

/-- **Proposition 7** for trees that are plane on the set `Y` (same leaf order on `Y`). -/
theorem prop7_on (k m : ℕ) (hk : 2 ≤ k) (hm : 2 ≤ m) (t : ℕ → BT) (hw : ∀ v < k, (t v).WF)
    (Y : Finset ℕ) (hY : ∀ v < k, Y ⊆ (t v).leaves) (hp : ∀ v < k, PlaneOn (t v) Y)
    (hN : 3 * ar m (k - 1) + (11 + 4 * Real.logb 2 k) * Nat.clog 2 m + 2 + Real.logb 2 k ≤
      Real.logb 2 Y.card) : ∃ S ⊆ Y, S.card = m ∧ UAg t k S := by
  have hne : Y.Nonempty := by
    rcases Y.eq_empty_or_nonempty with h | h
    · rw [h, card_empty, Nat.cast_zero, Real.logb_zero] at hN
      have := ar_nonneg (by omega : 1 ≤ m) (k - 1)
      have := logk_nonneg (by omega : 1 ≤ k)
      have : (0 : ℝ) ≤ (11 + 4 * Real.logb 2 k) * Nat.clog 2 m := by positivity
      linarith
    · exact h
  have hT : ∀ v, ∃ T' : BT, v < k → T'.WF ∧ Plane T' ∧ T'.leaves = Y ∧
      ∀ a ∈ Y, ∀ b ∈ Y, ∀ c ∈ Y, ∀ d ∈ Y, (T'.Qt a b c d ↔ (t v).Qt a b c d) := by
    intro v
    by_cases hv : v < k
    · obtain ⟨T', h⟩ := normalize (hw v hv) (hY v hv) hne (hp v hv)
      exact ⟨T', fun _ => h⟩
    · exact ⟨leaf 0, fun h => absurd h hv⟩
  choose T' hT' using hT
  obtain ⟨S, hSY, hSc, hSU⟩ := prop7 k m hk hm T' (fun v hv => (hT' v hv).1)
    (fun v hv => (hT' v hv).2.1) Y (fun v hv => (hT' v hv).2.2.1.symm ▸ subset_rfl) hN
  refine ⟨S, hSY, hSc, fun v hv a ha b hb c hc d hd h1 h2 h3 h4 h5 h6 => ?_⟩
  have k0 : 0 < k := by omega
  rw [← (hT' v hv).2.2.2 a (hSY ha) b (hSY hb) c (hSY hc) d (hSY hd),
    ← (hT' 0 k0).2.2.2 a (hSY ha) b (hSY hb) c (hSY hc) d (hSY hd)]
  exact hSU v hv a ha b hb c hc d hd h1 h2 h3 h4 h5 h6

end S052

end OneCat

/-! ### Theorem 3 -/

open Finset

namespace OneCat

namespace S052

open BT

/-- The bound of Proposition 7: `3 a_{k-1}(m) + (11 + 4 log k) ⌈log m⌉ + 2 + log k`. -/
noncomputable def B7 (k m : ℕ) : ℝ :=
  3 * ar m (k - 1) + (11 + 4 * Real.logb 2 k) * Nat.clog 2 m + 2 + Real.logb 2 k

lemma B7_pos {k m : ℕ} (hk : 1 ≤ k) (hm : 1 ≤ m) : 2 ≤ B7 k m := by
  unfold B7
  have := ar_nonneg hm (k - 1)
  have := logk_nonneg hk
  have : (0 : ℝ) ≤ (11 + 4 * Real.logb 2 k) * Nat.clog 2 m := by positivity
  linarith

/-- **Theorem 3 (main step).** Any `k ≥ 2` trees with the leaves `0, …, n - 1`, where
`log n ≥ 2^{k-1} (3 a_{k-1}(m) + (11 + 4 log k) ⌈log m⌉ + 2 + log k)`, agree on some `m ≥ 2`
leaves. -/
theorem thm3_main (k m n : ℕ) (hk : 2 ≤ k) (hm : 2 ≤ m) (t : ℕ → BT) (hw : ∀ v < k, (t v).WF)
    (hl : ∀ v < k, (t v).leaves = range n) (hn : 2 ^ (k - 1) * B7 k m ≤ Real.logb 2 n) :
    ∃ S ⊆ range n, S.card = m ∧ ∀ v < k, AgreeTT (t v) (t 0) S := by
  have k0 : 0 < k := by omega
  have hB := B7_pos (by omega : 1 ≤ k) (by omega : 1 ≤ m)
  have h2k : (1 : ℝ) ≤ 2 ^ (k - 1) := one_le_pow₀ (by norm_num)
  have hn0 : 0 < n := by
    rcases Nat.eq_zero_or_pos n with h | h
    · rw [h, Nat.cast_zero, Real.logb_zero] at hn; nlinarith
    · exact h
  -- relabel the leaves by their positions in the first tree
  set f : ℕ → ℕ := pos (t 0) with hfdef
  have hf : ∀ v < k, Set.InjOn f (t v).leaves := fun v hv x hx y hy h =>
    pos_inj (by rw [hl 0 k0]; rw [hl v hv] at hx; exact hx) h
  set t' : ℕ → BT := fun v => (t v).map f with ht'
  set L := (range n).image f with hL
  have hl' : ∀ v < k, (t' v).leaves = L := fun v hv => by rw [ht', leaves_map, hl v hv]
  have hw' : ∀ v < k, (t' v).WF := fun v hv => WF_map (hw v hv) (hf v hv)
  have hLc : L.card = n := by
    rw [hL, card_image_of_injOn (by rw [← hl 0 k0]; exact hf 0 k0), card_range]
  have hp0 : PlaneOn (t' 0) L := by
    intro a' ha' b' hb' c' hc' h1 h2 ht
    obtain ⟨a, ha, rfl⟩ := mem_image.mp ha'
    obtain ⟨b, hb, rfl⟩ := mem_image.mp hb'
    obtain ⟨c, hc, rfl⟩ := mem_image.mp hc'
    rw [← hl 0 k0] at ha hb hc
    rw [ht', trip_map (hf 0 k0) ha hc hb] at ht
    exact trip_pos (hw 0 k0) ht ⟨h1, h2⟩
  -- the Erdős–Szekeres step for the other `k - 1` trees
  have hLne : L.Nonempty := card_pos.mp (by omega)
  obtain ⟨Y, hYL, hYc, hYp⟩ := es_iter (fun v => t' (v + 1)) (k - 1) L
    (fun v hv => hw' (v + 1) (by omega)) (fun v hv => (hl' (v + 1) (by omega)).symm ▸ subset_rfl)
    hLne
  have hp : ∀ v < k, PlaneOn (t' v) Y := by
    intro v hv
    rcases v with _ | v
    · exact hp0.mono hYL
    · exact hYp v (by omega)
  have hYlog : B7 k m ≤ Real.logb 2 Y.card := by
    have hY0 : 0 < Y.card := by
      rcases Nat.eq_zero_or_pos Y.card with h | h
      · rw [h, zero_pow (by positivity)] at hYc; omega
      · exact h
    have h1 : (n : ℝ) ≤ (Y.card : ℝ) ^ (2 ^ (k - 1)) := by
      rw [← hLc]; exact_mod_cast hYc
    have h2 : Real.logb 2 n ≤ 2 ^ (k - 1) * Real.logb 2 Y.card := by
      have := Real.logb_le_logb_of_le one_lt_two (by exact_mod_cast hn0) h1
      rw [Real.logb_pow] at this; push_cast at this; exact this
    have h3 : 2 ^ (k - 1) * B7 k m ≤ 2 ^ (k - 1) * Real.logb 2 Y.card := hn.trans h2
    exact le_of_mul_le_mul_left h3 (by positivity)
  obtain ⟨S', hS'Y, hS'c, hS'U⟩ := prop7_on k m hk hm t' hw' Y
    (fun v hv => hYL.trans (hl' v hv).symm.subset) hp hYlog
  -- back to the original labels
  set S := (range n).filter (fun x => f x ∈ S') with hS
  have hSn : S ⊆ range n := filter_subset _ _
  have hfS : Set.InjOn f S := fun x hx y hy h =>
    hf 0 k0 (by rw [hl 0 k0]; exact hSn hx) (by rw [hl 0 k0]; exact hSn hy) h
  have hSim : S.image f = S' := by
    ext y
    simp only [mem_image, hS, mem_filter]
    constructor
    · rintro ⟨x, ⟨-, hx⟩, rfl⟩; exact hx
    · intro hy
      obtain ⟨x, hx, rfl⟩ := mem_image.mp (hYL (hS'Y hy))
      exact ⟨x, ⟨hx, hy⟩, rfl⟩
  have hSc : S.card = m := by rw [← card_image_of_injOn hfS, hSim, hS'c]
  refine ⟨S, hSn, hSc, fun v hv => ?_⟩
  have hSv : S ⊆ (t v).leaves := by rw [hl v hv]; exact hSn
  have hS0 : S ⊆ (t 0).leaves := by rw [hl 0 k0]; exact hSn
  refine (agreeTT_iff (hw v hv) (hw 0 k0) hSv hS0).mpr fun a ha b hb c hc d hd h1 h2 h3 h4 h5 h6 => ?_
  have mem : ∀ {x}, x ∈ S → f x ∈ S' := fun hx => (mem_filter.mp hx).2
  have ne : ∀ {x y}, x ∈ S → y ∈ S → x ≠ y → f x ≠ f y := fun hx hy h e => h (hfS hx hy e)
  rw [← Qt_map (hf v hv) (hSv ha) (hSv hb) (hSv hc) (hSv hd),
    ← Qt_map (hf 0 k0) (hS0 ha) (hS0 hb) (hS0 hc) (hS0 hd)]
  exact hS'U v hv _ (mem ha) _ (mem hb) _ (mem hc) _ (mem hd) (ne ha hb h1) (ne ha hc h2)
    (ne ha hd h3) (ne hb hc h4) (ne hb hd h5) (ne hc hd h6)

/-- Any `k` trees with the leaves `0, …, n - 1` agree on some `m` leaves. -/
def MkProp (k m n : ℕ) : Prop :=
  ∀ t : ℕ → BT, (∀ v < k, (t v).WF ∧ (t v).leaves = range n) →
    ∃ S ⊆ range n, S.card = m ∧ ∀ v < k, AgreeTT (t v) (t 0) S

/-- `M_k(m)`: the least `n ≥ 1` such that any `k` trees on `n` leaves agree on some `m` leaves.
(For `n = 0` there are no trees, so `MkProp k m 0` holds trivially; it is excluded.) -/
noncomputable def Mk (k m : ℕ) : ℕ := sInf {n | 1 ≤ n ∧ MkProp k m n}

/-- **Theorem 3.** `log M_k(m) ≤ 1 + 2^{k-1} (3 a_{k-1}(m) + (11 + 4 log k) ⌈log m⌉ + 2 + log k)`
for all `k, m ≥ 2`. -/
theorem thm3 (k m : ℕ) (hk : 2 ≤ k) (hm : 2 ≤ m) :
    Real.logb 2 (Mk k m) ≤ 1 + 2 ^ (k - 1) * B7 k m := by
  set R := 2 ^ (k - 1) * B7 k m with hR
  have hB := B7_pos (by omega : 1 ≤ k) (by omega : 1 ≤ m)
  have hR0 : 0 ≤ R := by positivity
  set n0 := ⌈(2 : ℝ) ^ R⌉₊ with hn0
  have h2R : (1 : ℝ) ≤ (2 : ℝ) ^ R := Real.one_le_rpow (by norm_num) hR0
  have hn0ge : (2 : ℝ) ^ R ≤ n0 := Nat.le_ceil _
  have hn0pos : (0 : ℝ) < n0 := by linarith
  have hn0le : (n0 : ℝ) ≤ (2 : ℝ) ^ (R + 1) := by
    have := Nat.ceil_lt_add_one (by linarith : (0 : ℝ) ≤ (2 : ℝ) ^ R)
    rw [Real.rpow_add two_pos, Real.rpow_one]
    linarith
  have hlog : R ≤ Real.logb 2 n0 := by
    rw [Real.le_logb_iff_rpow_le one_lt_two hn0pos]; exact hn0ge
  have hP : MkProp k m n0 := fun t ht =>
    thm3_main k m n0 hk hm t (fun v hv => (ht v hv).1) (fun v hv => (ht v hv).2) hlog
  have hn01 : 1 ≤ n0 := by exact_mod_cast (by linarith : (1 : ℝ) ≤ n0)
  have hle : Mk k m ≤ n0 := Nat.sInf_le ⟨hn01, hP⟩
  rcases Nat.eq_zero_or_pos (Mk k m) with h0 | hpos
  · rw [h0, Nat.cast_zero, Real.logb_zero]; linarith
  · calc Real.logb 2 (Mk k m) ≤ Real.logb 2 n0 :=
          Real.logb_le_logb_of_le one_lt_two (by exact_mod_cast hpos) (by exact_mod_cast hle)
      _ ≤ R + 1 := by
          rw [Real.logb_le_iff_le_rpow one_lt_two hn0pos]; exact hn0le
      _ = 1 + R := by ring

end S052

end OneCat

/-! ### Theorem 2 -/

open Finset

namespace OneCat

namespace S052

open BT

open Classical in
/-- `mast_k(n)`: the largest `m` such that any `k` trees on the same `n` leaves agree on some `m`
leaves. -/
noncomputable def mast (k n : ℕ) : ℕ := Nat.findGreatest (fun m => MkProp k m n) n

lemma le_mast {k n m : ℕ} (hmn : m ≤ n) (h : MkProp k m n) : m ≤ mast k n := by
  classical
  exact Nat.le_findGreatest hmn h

lemma gokc_of_mk {k n m : ℕ} (hk : 1 ≤ k) (h : MkProp k m n) : GOKc (k - 1) n m := by
  intro C f hCw hCl _ t hw hl
  set t'' : ℕ → BT := fun v => if v = 0 then C else t (v - 1) with ht''
  obtain ⟨S, hS, hSc, hSa⟩ := h t'' (fun v hv => by
    rcases v with _ | v
    · exact ⟨hCw, hCl⟩
    · simp only [ht'', if_neg (Nat.succ_ne_zero v), Nat.add_sub_cancel]
      exact ⟨hw v (by omega), hl v (by omega)⟩)
  refine ⟨S, hS, hSc, fun i hi => ?_⟩
  have := hSa (i + 1) (by omega)
  simpa [ht''] using this

/-- `mast_k(n) ≤ G_{k-1}(n)`. -/
lemma mast_le_Gc {k : ℕ} (hk : 1 ≤ k) (n : ℕ) : mast k n ≤ Gc (k - 1) n := by
  classical
  unfold mast Gc
  exact Nat.findGreatest_mono_left (fun m h => gokc_of_mk hk h) n

/-- The lower bound from Theorem 3. -/
lemma lower_mast {k n m : ℕ} (hk : 2 ≤ k) (hm : 2 ≤ m) (hmn : m ≤ n)
    (hlog : 2 ^ (k - 1) * B7 k m ≤ Real.logb 2 n) : m ≤ mast k n :=
  le_mast hmn fun t ht => thm3_main k m n hk hm t (fun v hv => (ht v hv).1) (fun v hv => (ht v hv).2) hlog

lemma clog_le_self (m : ℕ) : Nat.clog 2 m ≤ m := Nat.clog_le_of_le_pow Nat.lt_two_pow_self.le

lemma B7_even (p : ℕ) (hp : 1 ≤ p) : ∃ D : ℝ, 1 ≤ D ∧ ∀ m : ℕ, 2 ≤ m →
    B7 (2 * p) m ≤ D * (m : ℝ) ^ p := by
  obtain ⟨A, hA, har⟩ := ar_odd_le (p - 1)
  have hl := logk_nonneg (by omega : 1 ≤ 2 * p)
  refine ⟨3 * A + (11 + 4 * Real.logb 2 ((2 * p : ℕ) : ℝ)) + (2 + Real.logb 2 ((2 * p : ℕ) : ℝ)),
    by linarith, fun m hm => ?_⟩
  have h1 := har m hm
  rw [show 2 * (p - 1) + 1 = 2 * p - 1 by omega, show p - 1 + 1 = p by omega] at h1
  have hmp : (1 : ℝ) ≤ (m : ℝ) ^ p := one_le_pow₀ (by exact_mod_cast (by omega : 1 ≤ m))
  have hcl : (Nat.clog 2 m : ℝ) ≤ (m : ℝ) ^ p := by
    have : (Nat.clog 2 m : ℝ) ≤ m := by exact_mod_cast clog_le_self m
    have : (m : ℝ) ≤ (m : ℝ) ^ p := by exact_mod_cast Nat.le_self_pow (by omega) m
    linarith
  unfold B7
  have e1 : (11 + 4 * Real.logb 2 ((2 * p : ℕ) : ℝ)) * Nat.clog 2 m ≤
      (11 + 4 * Real.logb 2 ((2 * p : ℕ) : ℝ)) * (m : ℝ) ^ p :=
    mul_le_mul_of_nonneg_left hcl (by positivity)
  have e2 : (2 + Real.logb 2 ((2 * p : ℕ) : ℝ)) ≤ (2 + Real.logb 2 ((2 * p : ℕ) : ℝ)) * (m : ℝ) ^ p := by
    nlinarith
  nlinarith

lemma B7_odd (p : ℕ) (hp : 1 ≤ p) : ∃ D : ℝ, 1 ≤ D ∧ ∀ m : ℕ, 2 ≤ m →
    B7 (2 * p + 1) m ≤ D * (m : ℝ) ^ p * Real.logb 2 m := by
  obtain ⟨A, hA, har⟩ := ar_even_le p
  have hl := logk_nonneg (by omega : 1 ≤ 2 * p + 1)
  refine ⟨3 * A + (11 + 4 * Real.logb 2 ((2 * p + 1 : ℕ) : ℝ)) +
    (2 + Real.logb 2 ((2 * p + 1 : ℕ) : ℝ)), by linarith, fun m hm => ?_⟩
  have h1 := har m hm
  have hlm := one_le_logb hm
  have hmp : (1 : ℝ) ≤ (m : ℝ) ^ p := one_le_pow₀ (by exact_mod_cast (by omega : 1 ≤ m))
  have hml : (1 : ℝ) ≤ (m : ℝ) ^ p * Real.logb 2 m := by nlinarith
  have hcl : (Nat.clog 2 m : ℝ) ≤ (m : ℝ) ^ p * Real.logb 2 m := by
    have : (Nat.clog 2 m : ℝ) ≤ m := by exact_mod_cast clog_le_self m
    have : (m : ℝ) ≤ (m : ℝ) ^ p := by exact_mod_cast Nat.le_self_pow (by omega) m
    nlinarith
  unfold B7
  rw [show 2 * p + 1 - 1 = 2 * p by omega]
  have e1 : (11 + 4 * Real.logb 2 ((2 * p + 1 : ℕ) : ℝ)) * Nat.clog 2 m ≤
      (11 + 4 * Real.logb 2 ((2 * p + 1 : ℕ) : ℝ)) * ((m : ℝ) ^ p * Real.logb 2 m) :=
    mul_le_mul_of_nonneg_left hcl (by positivity)
  have e2 : (2 + Real.logb 2 ((2 * p + 1 : ℕ) : ℝ)) ≤
      (2 + Real.logb 2 ((2 * p + 1 : ℕ) : ℝ)) * ((m : ℝ) ^ p * Real.logb 2 m) := by nlinarith
  push_cast at e1 e2 ⊢
  nlinarith

/-- Lower bounds of the form `c L^{1/p}`. -/
lemma lower_gen_odd (p : ℕ) (hp : 1 ≤ p) (F : ℕ → ℕ) (B : ℝ) (hB : 1 ≤ B)
    (hF : ∀ n m : ℕ, 2 ≤ m → m ≤ n → B * (m : ℝ) ^ p < Real.logb 2 n → m ≤ F n) :
    ∃ c : ℝ, 0 < c ∧ ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n → c * Real.logb 2 n ^ ((p : ℝ)⁻¹) ≤ F n := by
  obtain ⟨n1, hn1, hlog1⟩ := logb_ge (2 ^ p * (2 * B))
  refine ⟨1 / 2 / (2 * B) ^ ((p : ℝ)⁻¹), div_pos (by norm_num) (Real.rpow_pos_of_pos
    (by linarith) _), n1, fun n hn => ?_⟩
  have hL := hlog1 n hn
  have hn1' : 1 ≤ n := le_trans hn1 hn
  have hL0 : 0 < Real.logb 2 n := lt_of_lt_of_le (by positivity) hL
  obtain ⟨m, hm2, hmp, hc⟩ := floor_pick hp (by linarith) hL
  have hmn : m ≤ n := by
    have h1 : (m : ℝ) ≤ (m : ℝ) ^ p := by exact_mod_cast Nat.le_self_pow (by omega) m
    have h2 : Real.logb 2 n / (2 * B) ≤ Real.logb 2 n := div_le_self hL0.le (by linarith)
    have h3 := logb_lt_self hn1'
    exact_mod_cast (by linarith : (m : ℝ) ≤ n)
  have hlog : B * (m : ℝ) ^ p < Real.logb 2 n := by
    calc B * (m : ℝ) ^ p ≤ B * (Real.logb 2 n / (2 * B)) := mul_le_mul_of_nonneg_left hmp (by linarith)
      _ = Real.logb 2 n / 2 := by field_simp
      _ < Real.logb 2 n := by linarith
  exact hc.trans (by exact_mod_cast hF n m hm2 hmn hlog)

/-- Lower bounds of the form `c (L / log L)^{1/p}`. -/
lemma lower_gen_even (p : ℕ) (hp : 1 ≤ p) (F : ℕ → ℕ) (B : ℝ) (hB : 1 ≤ B)
    (hF : ∀ n m : ℕ, 2 ≤ m → m ≤ n → B * (m : ℝ) ^ p * Real.logb 2 m < Real.logb 2 n → m ≤ F n) :
    ∃ c : ℝ, 0 < c ∧ ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →
      c * (Real.logb 2 n / Real.logb 2 (Real.logb 2 n)) ^ ((p : ℝ)⁻¹) ≤ F n := by
  have hpR : (1 : ℝ) ≤ p := by exact_mod_cast hp
  obtain ⟨K, hKdef⟩ : ∃ K : ℝ, K = 4 / Real.log 2 ^ 2 := ⟨_, rfl⟩
  have hK : 0 < K := by rw [hKdef]; have := Real.log_pos one_lt_two; positivity
  obtain ⟨T, hTdef⟩ : ∃ T : ℝ, T = 2 ^ p * (2 * B) := ⟨_, rfl⟩
  have hT : 0 ≤ T := by rw [hTdef]; have : (0 : ℝ) ≤ B := by linarith
                        positivity
  obtain ⟨n1, hn1, hlog1⟩ := logb_ge (max 2 (K * T ^ 2))
  refine ⟨1 / 2 / (2 * B) ^ ((p : ℝ)⁻¹), div_pos (by norm_num) (Real.rpow_pos_of_pos
    (by linarith) _), n1, fun n hn => ?_⟩
  have hn1' : 1 ≤ n := le_trans hn1 hn
  have hnR : (0 : ℝ) < n := by exact_mod_cast hn1'
  obtain ⟨L, hLdef⟩ : ∃ L, L = Real.logb 2 n := ⟨_, rfl⟩
  rw [← hLdef]
  have hLmax := hlog1 n hn
  rw [← hLdef] at hLmax
  have hL2 : 2 ≤ L := le_trans (le_max_left _ _) hLmax
  have hLK : K * T ^ 2 ≤ L := le_trans (le_max_right _ _) hLmax
  have hL0 : 0 < L := by linarith
  have hLn : L < n := hLdef ▸ logb_lt_self hn1'
  have hs1 : 1 ≤ Real.logb 2 L := by
    rw [← Real.logb_self_eq_one one_lt_two]
    exact Real.logb_le_logb_of_le one_lt_two two_pos hL2
  have hs2 : Real.logb 2 L ^ 2 ≤ K * L := hKdef ▸ logb_sq_le (by linarith)
  obtain ⟨s, hsdef⟩ : ∃ s, s = Real.logb 2 L := ⟨_, rfl⟩
  rw [← hsdef] at hs1 hs2 ⊢
  have hs0 : 0 < s := by linarith
  have hy0 : 0 ≤ L / s := div_nonneg hL0.le hs0.le
  have hyT : T ≤ L / s := by
    have h1 : L / K ≤ (L / s) ^ 2 := by
      rw [div_pow, div_le_div_iff₀ hK (by positivity)]
      nlinarith [mul_le_mul_of_nonneg_left hs2 hL0.le]
    have h2 : T ^ 2 ≤ L / K := by rw [le_div_iff₀ hK]; linarith
    exact (pow_le_pow_iff_left₀ hT hy0 two_ne_zero).mp (h2.trans h1)
  obtain ⟨m, hm2, hmp, hc⟩ := floor_pick hp (by linarith) (hTdef ▸ hyT)
  have hmL : (m : ℝ) ≤ L := by
    have h1 : (m : ℝ) ≤ (m : ℝ) ^ p := by exact_mod_cast Nat.le_self_pow (by omega) m
    have h2 : L / s / (2 * B) ≤ L / s := div_le_self hy0 (by linarith)
    have h3 : L / s ≤ L := div_le_self hL0.le hs1
    linarith
  have hmn : m ≤ n := by exact_mod_cast (by linarith : (m : ℝ) ≤ n)
  have hm0 : (0 : ℝ) < m := by exact_mod_cast (by omega : 0 < m)
  have hlm0 : 0 ≤ Real.logb 2 (m : ℝ) := (one_le_logb hm2).trans' zero_le_one
  have hlm : Real.logb 2 (m : ℝ) ≤ s := hsdef ▸ Real.logb_le_logb_of_le one_lt_two hm0 hmL
  have hlog : B * (m : ℝ) ^ p * Real.logb 2 m < Real.logb 2 n := by
    rw [← hLdef]
    calc B * (m : ℝ) ^ p * Real.logb 2 (m : ℝ) ≤ B * (L / s / (2 * B)) * s := by
          apply mul_le_mul (mul_le_mul_of_nonneg_left hmp (by linarith)) hlm hlm0
          have : 0 ≤ L / s / (2 * B) := div_nonneg hy0 (by linarith)
          positivity
      _ = L / 2 := by field_simp
      _ < L := by linarith
  exact hc.trans (by exact_mod_cast hF n m hm2 hmn hlog)

/-- **Theorem 2, even `k = 2p`.** `c L^{1/p} ≤ mast_{2p}(n) ≤ C L^{1/p}` for `n ≥ n₀`. -/
theorem thm2_even (p : ℕ) (hp : 1 ≤ p) :
    ∃ c : ℝ, 0 < c ∧ ∃ C : ℝ, 0 < C ∧ ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →
      c * Real.logb 2 n ^ ((p : ℝ)⁻¹) ≤ mast (2 * p) n ∧
      (mast (2 * p) n : ℝ) ≤ C * Real.logb 2 n ^ ((p : ℝ)⁻¹) := by
  obtain ⟨D, hD, hB7⟩ := B7_even p hp
  have h2 : (1 : ℝ) ≤ 2 ^ (2 * p - 1) := one_le_pow₀ (by norm_num)
  obtain ⟨c, hc, n1, hlow⟩ := lower_gen_odd p hp (mast (2 * p)) (2 ^ (2 * p - 1) * D)
    (one_le_mul_of_one_le_of_one_le h2 hD) fun n m hm hmn hlog => lower_mast (by omega) hm hmn (by
      rw [show 2 * p - 1 = 2 * p - 1 from rfl]
      calc (2 : ℝ) ^ (2 * p - 1) * B7 (2 * p) m ≤ 2 ^ (2 * p - 1) * (D * (m : ℝ) ^ p) :=
            mul_le_mul_of_nonneg_left (hB7 m hm) (by positivity)
        _ = 2 ^ (2 * p - 1) * D * (m : ℝ) ^ p := by ring
        _ ≤ Real.logb 2 n := hlog.le)
  obtain ⟨_, _, C, hC, n2, hup⟩ := thm1_odd_report p hp
  refine ⟨c, hc, C, hC, max n1 n2, fun n hn => ⟨hlow n (le_of_max_le_left hn), ?_⟩⟩
  have h1 := (hup n (le_of_max_le_right hn)).2
  have h2 : (mast (2 * p) n : ℝ) ≤ Gc (2 * p - 1) n := by
    exact_mod_cast mast_le_Gc (by omega) n
  linarith

/-- **Theorem 2, odd `k = 2p + 1`.** `c (L / log L)^{1/p} ≤ mast_{2p+1}(n) ≤ C (L / log L)^{1/p}`
for `n ≥ n₀`. -/
theorem thm2_odd (p : ℕ) (hp : 1 ≤ p) :
    ∃ c : ℝ, 0 < c ∧ ∃ C : ℝ, 0 < C ∧ ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →
      c * (Real.logb 2 n / Real.logb 2 (Real.logb 2 n)) ^ ((p : ℝ)⁻¹) ≤ mast (2 * p + 1) n ∧
      (mast (2 * p + 1) n : ℝ) ≤ C * (Real.logb 2 n / Real.logb 2 (Real.logb 2 n)) ^ ((p : ℝ)⁻¹) := by
  obtain ⟨D, hD, hB7⟩ := B7_odd p hp
  have h2 : (1 : ℝ) ≤ 2 ^ (2 * p) := one_le_pow₀ (by norm_num)
  obtain ⟨c, hc, n1, hlow⟩ := lower_gen_even p hp (mast (2 * p + 1)) (2 ^ (2 * p) * D)
    (one_le_mul_of_one_le_of_one_le h2 hD) fun n m hm hmn hlog => lower_mast (by omega) hm hmn (by
      rw [show 2 * p + 1 - 1 = 2 * p by omega]
      calc (2 : ℝ) ^ (2 * p) * B7 (2 * p + 1) m ≤ 2 ^ (2 * p) * (D * (m : ℝ) ^ p * Real.logb 2 m) :=
            mul_le_mul_of_nonneg_left (hB7 m hm) (by positivity)
        _ = 2 ^ (2 * p) * D * (m : ℝ) ^ p * Real.logb 2 m := by ring
        _ ≤ Real.logb 2 n := hlog.le)
  obtain ⟨_, _, C, hC, n2, hup⟩ := thm1_even_report p hp
  refine ⟨c, hc, C, hC, max n1 n2, fun n hn => ⟨hlow n (le_of_max_le_left hn), ?_⟩⟩
  have h1 := (hup n (le_of_max_le_right hn)).2
  have h2 : (mast (2 * p + 1) n : ℝ) ≤ Gc (2 * p) n := by
    have := mast_le_Gc (k := 2 * p + 1) (by omega) n
    rw [show 2 * p + 1 - 1 = 2 * p by omega] at this
    exact_mod_cast this
  linarith

/-- **Theorem 2, first form.** `mast_k(n) = Θ_k(G_{k-1}(n))`: for `k ≥ 2` there are `c > 0` and
`n₀` with `c G_{k-1}(n) ≤ mast_k(n) ≤ G_{k-1}(n)` for `n ≥ n₀`. -/
theorem thm2_theta (k : ℕ) (hk : 2 ≤ k) :
    ∃ c : ℝ, 0 < c ∧ ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →
      c * Gc (k - 1) n ≤ mast k n ∧ mast k n ≤ Gc (k - 1) n := by
  obtain ⟨p, hp | hp⟩ := Nat.even_or_odd' k
  · have hp1 : 1 ≤ p := by omega
    subst hp
    obtain ⟨c, hc, _, _, n1, hlow⟩ := thm2_even p hp1
    obtain ⟨_, _, C, hC, n2, hup⟩ := thm1_odd_report p hp1
    refine ⟨c / C, div_pos hc hC, max n1 n2, fun n hn => ⟨?_, mast_le_Gc (by omega) n⟩⟩
    have h1 := (hlow n (le_of_max_le_left hn)).1
    have h2 := (hup n (le_of_max_le_right hn)).2
    calc c / C * Gc (2 * p - 1) n ≤ c / C * (C * Real.logb 2 n ^ ((p : ℝ)⁻¹)) :=
          mul_le_mul_of_nonneg_left h2 (by positivity)
      _ = c * Real.logb 2 n ^ ((p : ℝ)⁻¹) := by field_simp
      _ ≤ mast (2 * p) n := h1
  · have hp1 : 1 ≤ p := by omega
    subst hp
    obtain ⟨c, hc, _, _, n1, hlow⟩ := thm2_odd p hp1
    obtain ⟨_, _, C, hC, n2, hup⟩ := thm1_even_report p hp1
    refine ⟨c / C, div_pos hc hC, max n1 n2, fun n hn => ⟨?_, mast_le_Gc (by omega) n⟩⟩
    have h1 := (hlow n (le_of_max_le_left hn)).1
    have h2 := (hup n (le_of_max_le_right hn)).2
    rw [show 2 * p + 1 - 1 = 2 * p by omega]
    calc c / C * Gc (2 * p) n ≤ c / C * (C * (Real.logb 2 n / Real.logb 2 (Real.logb 2 n)) ^
          ((p : ℝ)⁻¹)) := mul_le_mul_of_nonneg_left h2 (by positivity)
      _ = c * (Real.logb 2 n / Real.logb 2 (Real.logb 2 n)) ^ ((p : ℝ)⁻¹) := by field_simp
      _ ≤ mast (2 * p + 1) n := h1

end S052

end OneCat

#print axioms OneCat.S052.uag_blocks
#print axioms OneCat.S052.rag_union
#print axioms OneCat.S052.cls_sep
#print axioms OneCat.S052.cls_convex
#print axioms OneCat.S052.allg_count
#print axioms OneCat.S052.gr_mono
#print axioms OneCat.S052.cells_card
#print axioms OneCat.S052.choose_cells
#print axioms OneCat.S052.size_one
#print axioms OneCat.S052.cell_step
#print axioms OneCat.S052.pick_group
#print axioms OneCat.S052.assemble
#print axioms OneCat.S052.descent
#print axioms OneCat.S052.prop6
#print axioms OneCat.S052.prop7
#print axioms OneCat.S052.normalize
#print axioms OneCat.S052.prop7_on
#print axioms OneCat.S052.thm3_main
#print axioms OneCat.S052.thm3
#print axioms OneCat.S052.mast_le_Gc
#print axioms OneCat.S052.lower_mast
#print axioms OneCat.S052.thm2_even
#print axioms OneCat.S052.thm2_odd
#print axioms OneCat.S052.thm2_theta


/-!
# Section 7 (three trees): the statements for `k = 3`
-/

open Finset

namespace OneCat

namespace S052

open BT

/-- The number of leaves of `V_2(h)`: the words of length `h` over `h` letters. -/
lemma nV_two (h : ℕ) : nV h 2 = h ^ h := rfl

/-- **Section 7, upper bound.** For `h ≥ 1` and `n ≤ h ^ h`, `mast_3(n) ≤ 3 (h + 1)`: the
caterpillar and the two trees of `V_2(h)`, restricted to `n` leaves, have no common subtree with
more than `3 (h + 1)` leaves (Proposition 3 for `r = 2`, through `G_upper`). -/
theorem sec7_upper {h n : ℕ} (hh : 1 ≤ h) (hn : n ≤ h ^ h) : mast 3 n ≤ 3 * (h + 1) := by
  rcases Nat.eq_zero_or_pos n with rfl | hn0
  · simp [mast]
  calc mast 3 n ≤ Gc (3 - 1) n := mast_le_Gc (by norm_num) n
    _ = G 2 n := Gc_eq 2 n
    _ ≤ (2 + 1) * (h + 1) := G_upper hh (by norm_num) hn0 (by rw [nV_two]; exact hn)
    _ = 3 * (h + 1) := by norm_num

/-- **Section 7, the order of `mast_3`.** With `L = log n`, `c L / log L ≤ mast_3(n) ≤ C L / log L`
(Theorem 2 for `k = 3`). -/
theorem sec7_order :
    ∃ c : ℝ, 0 < c ∧ ∃ C : ℝ, 0 < C ∧ ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →
      c * (Real.logb 2 n / Real.logb 2 (Real.logb 2 n)) ≤ mast 3 n ∧
      (mast 3 n : ℝ) ≤ C * (Real.logb 2 n / Real.logb 2 (Real.logb 2 n)) := by
  simpa using thm2_odd 1 le_rfl

/-- **Section 7, the case with a caterpillar.** Two trees and a caterpillar on `n` leaves have a
common subtree with at least `c L / log L` leaves, and this is the right order
(`G_2(n)`, Theorem 1 for `r = 2`). -/
theorem sec7_cat :
    ∃ c : ℝ, 0 < c ∧ ∃ C : ℝ, 0 < C ∧ ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →
      c * (Real.logb 2 n / Real.logb 2 (Real.logb 2 n)) ≤ Gc 2 n ∧
      (Gc 2 n : ℝ) ≤ C * (Real.logb 2 n / Real.logb 2 (Real.logb 2 n)) := by
  simpa using thm1_even_report 1 le_rfl

/-- **Section 7, the bound of Section 5 for `k = 3`.** `B_3(m) = O(m log m)`. -/
theorem sec7_B7 : ∃ D : ℝ, 1 ≤ D ∧ ∀ m : ℕ, 2 ≤ m → B7 3 m ≤ D * m * Real.logb 2 m := by
  simpa using B7_odd 1 le_rfl

/-- **Section 7, `M_3(m)`.** `log M_3(m) = O(m log m)`: any three trees on `m^{O(m)}` leaves have a
common subtree with `m` leaves. -/
theorem sec7_Mk : ∃ D : ℝ, 0 < D ∧ ∀ m : ℕ, 2 ≤ m →
    Real.logb 2 (Mk 3 m) ≤ 1 + D * m * Real.logb 2 m := by
  obtain ⟨D, hD, hB⟩ := sec7_B7
  refine ⟨4 * D, by linarith, fun m hm => ?_⟩
  have h := thm3 3 m (by norm_num) hm
  have hb := hB m hm
  calc Real.logb 2 (Mk 3 m) ≤ 1 + 2 ^ (3 - 1) * B7 3 m := h
    _ ≤ 1 + 2 ^ (3 - 1) * (D * m * Real.logb 2 m) := by gcongr
    _ = 1 + 4 * D * m * Real.logb 2 m := by norm_num; ring

end S052

end OneCat

#print axioms OneCat.S052.sec7_upper
#print axioms OneCat.S052.sec7_order
#print axioms OneCat.S052.sec7_cat
#print axioms OneCat.S052.sec7_B7
#print axioms OneCat.S052.sec7_Mk


/-!
# Section 7: the two trees of `V_2(h)` alone agree on `2 ^ h` leaves
-/

open Finset

namespace OneCat

namespace S052

open BT

/-! ### Triples of a product, by the blocks of the leaves -/

section ProdCases

variable {T B : BT} {n M : ℕ}

lemma trip_ne23 {U : BT} (hU : U.WF) {y z w : ℕ} (h : U.trip y z w) : z ≠ w :=
  trip_ne3 hU (trip_symm h)

/-- If `a, c` lie in one block and `b` in another, `ab|c` is not a triple of the product. -/
lemma not_trip_prod_13 (hT : T.WF) (hB : B.WF) (hTl : T.leaves = range n)
    (hBl : B.leaves = range M) (hM : 0 < M) {a b c : ℕ} (ha : a ∈ (prodT T B M).leaves)
    (hb : b ∈ (prodT T B M).leaves) (hab : a / M ≠ b / M) (hac : a / M = c / M) :
    ¬ (prodT T B M).trip a b c := by
  intro h
  have hW := prodT_WF hT hB hBl hM
  have hne : a ≠ b := fun e => hab (by rw [e])
  have hbc : b ≠ c := fun e => hab (by rw [hac, e])
  have hac' : a ≠ c := trip_ne3 hW h
  have h2 : (prodT T B M).trip a c b := trip_prod_two hTl hBl hM ha hb hac hab
  exact trip_excl hW hne hac' hbc h h2

/-- If `b, c` lie in one block and `a` in another, `ab|c` is not a triple of the product. -/
lemma not_trip_prod_23 (hT : T.WF) (hB : B.WF) (hTl : T.leaves = range n)
    (hBl : B.leaves = range M) (hM : 0 < M) {a b c : ℕ} (ha : a ∈ (prodT T B M).leaves)
    (hb : b ∈ (prodT T B M).leaves) (hab : a / M ≠ b / M) (hbc : b / M = c / M) :
    ¬ (prodT T B M).trip a b c := by
  intro h
  have hW := prodT_WF hT hB hBl hM
  have hne : a ≠ b := fun e => hab (by rw [e])
  have hac : a ≠ c := fun e => hab (by rw [e, hbc])
  have hbc' : b ≠ c := trip_ne23 hW h
  have h2 : (prodT T B M).trip b c a :=
    trip_prod_two hTl hBl hM hb ha hbc (fun e => hab e.symm)
  exact trip_excl hW hne.symm hbc' hac (trip_symm h) h2

end ProdCases

/-! ### The words over two letters -/

/-- The words of length `k` over the letters `0, 1`, as numbers in base `N`. -/
def bw (N : ℕ) : ℕ → Finset ℕ
  | 0 => {0}
  | k + 1 => (range 2).biUnion fun x => (bw N k).image fun y => x * N ^ k + y

lemma bw_lt {N : ℕ} (hN : 2 ≤ N) : ∀ k, ∀ y ∈ bw N k, y < N ^ k
  | 0, y, hy => by simp [bw] at hy; simp [hy]
  | k + 1, y, hy => by
    simp only [bw, mem_biUnion, mem_range, mem_image] at hy
    obtain ⟨x, hx, z, hz, rfl⟩ := hy
    have := bw_lt hN k z hz
    have h2 : 2 * N ^ k ≤ N ^ (k + 1) := by rw [pow_succ']; exact Nat.mul_le_mul_right _ hN
    have : x * N ^ k ≤ N ^ k := by
      calc x * N ^ k ≤ 1 * N ^ k := Nat.mul_le_mul_right _ (by omega)
        _ = N ^ k := one_mul _
    omega

lemma bw_succ {N k a : ℕ} (hN : 2 ≤ N) (ha : a ∈ bw N (k + 1)) :
    a / N ^ k < 2 ∧ a % N ^ k ∈ bw N k := by
  simp only [bw, mem_biUnion, mem_range, mem_image] at ha
  obtain ⟨x, hx, z, hz, rfl⟩ := ha
  have hz' := bw_lt hN k z hz
  have hk : 0 < N ^ k := pow_pos (by omega) k
  refine ⟨?_, ?_⟩
  · rw [show x * N ^ k + z = z + x * N ^ k by ring, Nat.add_mul_div_right _ _ hk,
      Nat.div_eq_of_lt hz']
    omega
  · rw [show x * N ^ k + z = z + N ^ k * x by ring, Nat.add_mul_mod_self_left,
      Nat.mod_eq_of_lt hz']
    exact hz

lemma bw_card {N : ℕ} (hN : 2 ≤ N) : ∀ k, (bw N k).card = 2 ^ k
  | 0 => by simp [bw]
  | k + 1 => by
    have hk : 0 < N ^ k := pow_pos (by omega) k
    rw [bw, card_biUnion]
    · rw [sum_congr rfl fun x _ => card_image_of_injective _ (add_right_injective (x * N ^ k)),
        sum_const, card_range, bw_card hN k, smul_eq_mul, pow_succ, mul_comm]
    · intro x _ x' _ hxx'
      rw [Function.onFun, disjoint_left]
      intro a ha ha'
      simp only [mem_image] at ha ha'
      obtain ⟨z, hz, rfl⟩ := ha
      obtain ⟨z', hz', he⟩ := ha'
      have h1 := bw_lt hN k z hz
      have h2 := bw_lt hN k z' hz'
      have q1 : (x * N ^ k + z) / N ^ k = x := by
        rw [show x * N ^ k + z = z + x * N ^ k by ring, Nat.add_mul_div_right _ _ hk,
          Nat.div_eq_of_lt h1, zero_add]
      have q2 : (x' * N ^ k + z') / N ^ k = x' := by
        rw [show x' * N ^ k + z' = z' + x' * N ^ k by ring, Nat.add_mul_div_right _ _ hk,
          Nat.div_eq_of_lt h2, zero_add]
      exact hxx' (calc x = (x * N ^ k + z) / N ^ k := q1.symm
        _ = (x' * N ^ k + z') / N ^ k := by rw [he]
        _ = x' := q2)

/-! ### On the words over two letters, all trees of a power have the same rooted triples -/

lemma pw_bw_trip {W : ℕ → BT} {N r : ℕ} (hN : 2 ≤ N)
    (hW : ∀ i < r, (W i).WF ∧ Plane (W i) ∧ (W i).leaves = range N) {i j : ℕ} (hi : i < r)
    (hj : j < r) : ∀ k, ∀ a ∈ bw N k, ∀ b ∈ bw N k, ∀ c ∈ bw N k,
      ((pw W N k i).trip a b c ↔ (pw W N k j).trip a b c)
  | 0, a, _, b, _, c, _ => by simp [pw]
  | k + 1, a, ha, b, hb, c, hc => by
    have hN0 : 0 < N := by omega
    have hk : 0 < N ^ k := pow_pos hN0 k
    obtain ⟨wi, -, li⟩ := hW i hi
    obtain ⟨wj, -, lj⟩ := hW j hj
    obtain ⟨wi', -, li'⟩ := pw_props hN0 hW k i hi
    obtain ⟨wj', -, lj'⟩ := pw_props hN0 hW k j hj
    show (prodT (W i) (pw W N k i) (N ^ k)).trip a b c ↔
      (prodT (W j) (pw W N k j) (N ^ k)).trip a b c
    have mem : ∀ {l : ℕ}, (W l).leaves = range N → (pw W N k l).leaves = range (N ^ k) →
        ∀ z ∈ bw N (k + 1), z ∈ (prodT (W l) (pw W N k l) (N ^ k)).leaves := by
      intro l h1 h2 z hz
      rw [mem_prod h1 h2 hk, ← pow_succ']
      exact bw_lt hN _ z hz
    obtain ⟨qa, ra⟩ := bw_succ hN ha
    obtain ⟨qb, rb⟩ := bw_succ hN hb
    obtain ⟨qc, rc⟩ := bw_succ hN hc
    by_cases h1 : a / N ^ k = b / N ^ k <;> by_cases h2 : a / N ^ k = c / N ^ k
    · have hx : a / N ^ k ∈ (W i).leaves := by rw [li, mem_range]; exact lt_of_lt_of_le qa hN
      have hx' : a / N ^ k ∈ (W j).leaves := by rw [lj, mem_range]; exact lt_of_lt_of_le qa hN
      rw [trip_prod_same li' hk wi rfl h1.symm h2.symm hx,
        trip_prod_same lj' hk wj rfl h1.symm h2.symm hx']
      exact pw_bw_trip hN hW hi hj k _ ra _ rb _ rc
    · exact iff_of_true (trip_prod_two li li' hk (mem li li' a ha) (mem li li' c hc) h1 h2)
        (trip_prod_two lj lj' hk (mem lj lj' a ha) (mem lj lj' c hc) h1 h2)
    · exact iff_of_false
        (not_trip_prod_13 wi wi' li li' hk (mem li li' a ha) (mem li li' b hb) h1 h2)
        (not_trip_prod_13 wj wj' lj lj' hk (mem lj lj' a ha) (mem lj lj' b hb) h1 h2)
    · have h3 : b / N ^ k = c / N ^ k := by
        have := Nat.zero_le (a / N ^ k)
        have := Nat.zero_le (b / N ^ k)
        have := Nat.zero_le (c / N ^ k)
        omega
      exact iff_of_false
        (not_trip_prod_23 wi wi' li li' hk (mem li li' a ha) (mem li li' b hb) h1 h3)
        (not_trip_prod_23 wj wj' lj lj' hk (mem lj lj' a ha) (mem lj lj' b hb) h1 h3)

/-! ### The two trees of `V_2(h)` -/

lemma Wt2_props {h : ℕ} (hh : 1 ≤ h) : ∀ i < 2, (Wt (V h 0) h i).WF ∧ Plane (Wt (V h 0) h i) ∧
    (Wt (V h 0) h i).leaves = range h := by
  intro i hi
  match i, hi with
  | 0, _ =>
    obtain ⟨w, p, l, -⟩ := lc_props (h - 1) 0
    exact ⟨w, p, by rw [show Wt (V h 0) h 0 = lc 0 (h - 1) from rfl, l,
      show 0 + (h - 1) + 1 = h by omega, range_eq_Ico]⟩
  | 1, _ =>
    obtain ⟨w, p, l, -⟩ := rc_props (h - 1)
    exact ⟨w, p, by rw [show Wt (V h 0) h 1 = rc (h - 1) from rfl, l,
      show h - 1 + 1 = h by omega]⟩

/-- **Section 7, two trees.** For `h ≥ 2` the two trees of `V_2(h)` (on the `h ^ h` words of
length `h` over `h` letters) have the same rooted triples on the `2 ^ h` words over two
letters. -/
theorem sec7_two_trip {h : ℕ} (hh : 2 ≤ h) : ∀ a ∈ bw h h, ∀ b ∈ bw h h, ∀ c ∈ bw h h,
    ((V h 2 0).trip a b c ↔ (V h 2 1).trip a b c) :=
  pw_bw_trip hh (Wt2_props (by omega)) (by norm_num) (by norm_num) h

/-- **Section 7, two trees.** For `h ≥ 2` the two trees of `V_2(h)` agree on a set of `2 ^ h` of
their `h ^ h` leaves: two trees need not behave like three. -/
theorem sec7_two_trees {h : ℕ} (hh : 2 ≤ h) :
    ∃ S ⊆ range (h ^ h), S.card = 2 ^ h ∧ AgreeTT (V h 2 0) (V h 2 1) S := by
  have h1 : 1 ≤ h := by omega
  have hS : bw h h ⊆ range (h ^ h) := fun z hz => mem_range.mpr (bw_lt hh h z hz)
  refine ⟨bw h h, hS, bw_card hh h, ?_⟩
  obtain ⟨w0, -, l0⟩ := V_props h1 2 (by norm_num) 0 (by norm_num)
  obtain ⟨w1, -, l1⟩ := V_props h1 2 (by norm_num) 1 (by norm_num)
  rw [nV_two] at l0 l1
  rw [agreeTT_iff w0 w1 (l0 ▸ hS) (l1 ▸ hS)]
  intro a ha b hb c hc d hd _ _ _ _ _ _
  have e := sec7_two_trip hh
  unfold Qt
  rw [e a ha b hb c hc, e a ha b hb d hd, e c hc d hd a ha, e c hc d hd b hb]

end S052

end OneCat

#print axioms OneCat.S052.sec7_two_trip
#print axioms OneCat.S052.sec7_two_trees


/-!
# Section 7: the two trees of `V_2(h)` described by the first differing position
-/

open Finset

namespace OneCat

namespace S052

open BT

/-! ### The first position in which two words differ -/

/-- `fd N k a b`: the first position (counted from `1`, starting with the most significant
digit) in which the words `a, b` of length `k` in base `N` differ (the value is `1` if `k = 0`). -/
def fd (N : ℕ) : ℕ → ℕ → ℕ → ℕ
  | 0, _, _ => 1
  | k + 1, a, b => if a / N ^ k = b / N ^ k then fd N k (a % N ^ k) (b % N ^ k) + 1 else 1

/-- The digit in position `p` (counted from `1`, starting with the most significant digit) of the
word `x` of length `k` in base `N`. -/
def dig (N k p x : ℕ) : ℕ := x / N ^ (k - p) % N

lemma fd_pos {N : ℕ} : ∀ k a b, 1 ≤ fd N k a b
  | 0, _, _ => by simp [fd]
  | k + 1, a, b => by
    unfold fd
    split_ifs
    · omega
    · exact le_rfl

lemma fd_same {N k a b : ℕ} (h : a / N ^ k = b / N ^ k) :
    fd N (k + 1) a b = fd N k (a % N ^ k) (b % N ^ k) + 1 := by
  simp only [fd, if_pos h]

lemma fd_diff {N k a b : ℕ} (h : a / N ^ k ≠ b / N ^ k) : fd N (k + 1) a b = 1 := by
  simp only [fd, if_neg h]

lemma dig_mod {N k j a : ℕ} (hj : j < k) :
    a % N ^ k / N ^ j % N = a / N ^ j % N := by
  have e : N ^ k = N ^ j * N ^ (k - j) := by rw [← pow_add]; congr 1; omega
  rw [e, Nat.mod_mul_right_div_self]
  exact Nat.mod_mod_of_dvd _ (dvd_pow_self N (by omega))

/-- `fd` is the first position in which the digits differ. -/
theorem fd_spec {N : ℕ} (hN : 1 ≤ N) : ∀ k a b, a < N ^ k → b < N ^ k → a ≠ b →
    fd N k a b ≤ k ∧ (∀ p, 1 ≤ p → p < fd N k a b → dig N k p a = dig N k p b) ∧
      dig N k (fd N k a b) a ≠ dig N k (fd N k a b) b
  | 0, a, b, ha, hb, hab => by simp at ha hb; omega
  | k + 1, a, b, ha, hb, hab => by
    have hk : 0 < N ^ k := pow_pos (by omega) k
    have hqa : a / N ^ k < N := (Nat.div_lt_iff_lt_mul hk).mpr (by rw [← pow_succ']; exact ha)
    have hqb : b / N ^ k < N := (Nat.div_lt_iff_lt_mul hk).mpr (by rw [← pow_succ']; exact hb)
    by_cases hq : a / N ^ k = b / N ^ k
    · rw [fd_same hq]
      have ha' := Nat.mod_lt a hk
      have hb' := Nat.mod_lt b hk
      have hab' : a % N ^ k ≠ b % N ^ k := by
        intro e
        apply hab
        rw [← Nat.div_add_mod a (N ^ k), ← Nat.div_add_mod b (N ^ k), hq, e]
      obtain ⟨h1, h2, h3⟩ := fd_spec hN k _ _ ha' hb' hab'
      have hpos := fd_pos (N := N) k (a % N ^ k) (b % N ^ k)
      -- the digits in position `p ≥ 2` are those of the remainders
      have key : ∀ x p, 2 ≤ p → p ≤ k + 1 → dig N (k + 1) p x = dig N k (p - 1) (x % N ^ k) := by
        intro x p hp hpk
        unfold dig
        rw [show k + 1 - p = k - (p - 1) by omega, dig_mod (by omega)]
      refine ⟨by omega, fun p hp hpf => ?_, ?_⟩
      · rcases Nat.lt_or_ge p 2 with hp2 | hp2
        · have : p = 1 := by omega
          subst this
          unfold dig
          rw [show k + 1 - 1 = k by omega, hq]
        · rw [key a p hp2 (by omega), key b p hp2 (by omega)]
          exact h2 (p - 1) (by omega) (by omega)
      · rw [key a (fd N k (a % N ^ k) (b % N ^ k) + 1) (by omega) (by omega),
          key b (fd N k (a % N ^ k) (b % N ^ k) + 1) (by omega) (by omega),
          show fd N k (a % N ^ k) (b % N ^ k) + 1 - 1 = fd N k (a % N ^ k) (b % N ^ k) by omega]
        exact h3
    · rw [fd_diff hq]
      refine ⟨by omega, fun p hp hpf => by omega, ?_⟩
      unfold dig
      rw [show k + 1 - 1 = k by omega, Nat.mod_eq_of_lt hqa, Nat.mod_eq_of_lt hqb]
      exact hq

/-! ### Combs -/

lemma lc_left : ∀ k o x y z, o ≤ x → x < y → y < z → z ≤ o + k → (lc o k).trip y z x
  | 0, o, x, y, z, h1, h2, h3, h4 => by omega
  | k + 1, o, x, y, z, h1, h2, h3, h4 => by
    show (node (leaf o) (lc (o + 1) k)).trip y z x
    obtain ⟨-, -, l, -⟩ := lc_props k (o + 1)
    rcases Nat.eq_or_lt_of_le h1 with rfl | h1
    · refine Or.inr (Or.inr (Or.inr ⟨?_, ?_, by simp⟩)) <;> rw [l, mem_Ico] <;> omega
    · exact Or.inr (Or.inl (lc_left k (o + 1) x y z h1 h2 h3 (by omega)))

lemma rc_right : ∀ k x y z, x < y → y < z → z ≤ k → (rc k).trip x y z
  | 0, x, y, z, h1, h2, h3 => by omega
  | k + 1, x, y, z, h1, h2, h3 => by
    show (node (rc k) (leaf (k + 1))).trip x y z
    obtain ⟨-, -, l, -⟩ := rc_props k
    rcases Nat.eq_or_lt_of_le h3 with rfl | h3
    · refine Or.inr (Or.inr (Or.inl ⟨?_, ?_, by simp⟩)) <;> rw [l, mem_range] <;> omega
    · exact Or.inl (rc_right k x y z h1 h2 (by omega))

/-! ### The triples of a power of combs -/

/-- `cmp e u v` is `u ≤ v` for `e = true` (left combs) and `u < v` for `e = false` (right
combs). -/
def cmp (e : Bool) (u v : ℕ) : Prop := (e = true ∧ u ≤ v) ∨ (e = false ∧ u < v)

lemma cmp_succ {e : Bool} {u v : ℕ} : cmp e (u + 1) (v + 1) ↔ cmp e u v := by
  unfold cmp
  constructor
  · rintro (⟨h1, h2⟩ | ⟨h1, h2⟩)
    · exact Or.inl ⟨h1, by omega⟩
    · exact Or.inr ⟨h1, by omega⟩
  · rintro (⟨h1, h2⟩ | ⟨h1, h2⟩)
    · exact Or.inl ⟨h1, by omega⟩
    · exact Or.inr ⟨h1, by omega⟩

lemma pw_fd_trip {W : ℕ → BT} {N r i : ℕ} (hN : 1 ≤ N)
    (hW : ∀ i < r, (W i).WF ∧ Plane (W i) ∧ (W i).leaves = range N) (hi : i < r) (e : Bool)
    (hc : ∀ x y z, x < y → y < z → z < N →
      (e = true → (W i).trip y z x) ∧ (e = false → (W i).trip x y z)) :
    ∀ k a b c, a < b → b < c → c < N ^ k →
      (cmp e (fd N k a b) (fd N k b c) → (pw W N k i).trip b c a) ∧
      (¬ cmp e (fd N k a b) (fd N k b c) → (pw W N k i).trip a b c)
  | 0, a, b, c, hab, hbc, hc0 => by simp at hc0; omega
  | k + 1, a, b, c, hab, hbc, hck => by
    have hk : 0 < N ^ k := pow_pos (by omega) k
    obtain ⟨w, -, l⟩ := hW i hi
    obtain ⟨w', -, l'⟩ := pw_props (by omega) hW k i hi
    show (cmp e (fd N (k + 1) a b) (fd N (k + 1) b c) →
        (prodT (W i) (pw W N k i) (N ^ k)).trip b c a) ∧
      (¬ cmp e (fd N (k + 1) a b) (fd N (k + 1) b c) →
        (prodT (W i) (pw W N k i) (N ^ k)).trip a b c)
    have hlt : ∀ z, z ≤ c → z < N * N ^ k := fun z hz => by rw [← pow_succ']; omega
    have mem : ∀ z, z ≤ c → z ∈ (prodT (W i) (pw W N k i) (N ^ k)).leaves := fun z hz =>
      (mem_prod l l' hk).mpr (hlt z hz)
    have qab : a / N ^ k ≤ b / N ^ k := Nat.div_le_div_right hab.le
    have qbc : b / N ^ k ≤ c / N ^ k := Nat.div_le_div_right hbc.le
    have qc : c / N ^ k < N := (Nat.div_lt_iff_lt_mul hk).mpr (hlt c le_rfl)
    have da := Nat.div_add_mod a (N ^ k)
    have db := Nat.div_add_mod b (N ^ k)
    have dc := Nat.div_add_mod c (N ^ k)
    by_cases h1 : a / N ^ k = b / N ^ k <;> by_cases h2 : b / N ^ k = c / N ^ k
    · -- all three in one block
      rw [fd_same h1, fd_same h2, cmp_succ]
      have hx : b / N ^ k ∈ (W i).leaves := by rw [l, mem_range]; exact lt_of_le_of_lt qbc qc
      rw [trip_prod_same l' hk w rfl h2.symm h1 hx,
        trip_prod_same l' hk w h1 rfl h2.symm hx]
      rw [h1] at da
      rw [← h2] at dc
      exact pw_fd_trip hN hW hi e hc k _ _ _ (by omega) (by omega) (Nat.mod_lt c hk)
    · -- `a, b` in one block, `c` later
      rw [fd_same h1, fd_diff h2]
      have := fd_pos (N := N) k (a % N ^ k) (b % N ^ k)
      refine ⟨fun h => by unfold cmp at h; rcases h with ⟨-, h⟩ | ⟨-, h⟩ <;> omega, fun _ => ?_⟩
      exact trip_prod_two l l' hk (mem a (by omega)) (mem c le_rfl) h1 (fun e => h2 (h1.symm.trans e))
    · -- `a` earlier, `b, c` in one block
      rw [fd_diff h1, fd_same h2]
      have := fd_pos (N := N) k (b % N ^ k) (c % N ^ k)
      refine ⟨fun _ => ?_, fun h => absurd ?_ h⟩
      · exact trip_prod_two l l' hk (mem b hbc.le) (mem a (by omega)) h2 (fun e => h1 e.symm)
      · unfold cmp
        rcases e with _ | _
        · exact Or.inr ⟨rfl, by omega⟩
        · exact Or.inl ⟨rfl, by omega⟩
    · -- three blocks
      rw [fd_diff h1, fd_diff h2]
      have hab' : a / N ^ k < b / N ^ k := lt_of_le_of_ne qab h1
      have hbc' : b / N ^ k < c / N ^ k := lt_of_le_of_ne qbc h2
      have ht := hc _ _ _ hab' hbc' qc
      cases e
      · refine ⟨fun h => by unfold cmp at h; simp at h, fun _ => ?_⟩
        rw [trip_prod_top l' hk h1 (ne_of_lt (lt_trans hab' hbc')) h2]
        exact ht.2 rfl
      · refine ⟨fun _ => ?_, fun h => (h (Or.inl ⟨rfl, le_rfl⟩)).elim⟩
        rw [trip_prod_top l' hk h2 (fun e => h1 e.symm) (ne_of_lt (lt_trans hab' hbc')).symm]
        exact ht.1 rfl

lemma pw_fd_iff {W : ℕ → BT} {N r i : ℕ} (hN : 1 ≤ N)
    (hW : ∀ i < r, (W i).WF ∧ Plane (W i) ∧ (W i).leaves = range N) (hi : i < r) (e : Bool)
    (hc : ∀ x y z, x < y → y < z → z < N →
      (e = true → (W i).trip y z x) ∧ (e = false → (W i).trip x y z))
    {k a b c : ℕ} (hab : a < b) (hbc : b < c) (hck : c < N ^ k) :
    ((pw W N k i).trip b c a ↔ cmp e (fd N k a b) (fd N k b c)) ∧
      ((pw W N k i).trip a b c ↔ ¬ cmp e (fd N k a b) (fd N k b c)) := by
  obtain ⟨w, -, -⟩ := pw_props (by omega) hW k i hi
  have H := pw_fd_trip hN hW hi e hc k a b c hab hbc hck
  have ex : (pw W N k i).trip b c a → ¬ (pw W N k i).trip a b c := fun h1 h2 =>
    trip_excl w (by omega) (by omega) (by omega) (trip_symm h2) h1
  by_cases hC : cmp e (fd N k a b) (fd N k b c)
  · exact ⟨iff_of_true (H.1 hC) hC, iff_of_false (ex (H.1 hC)) (not_not.mpr hC)⟩
  · exact ⟨iff_of_false (fun h => ex h (H.2 hC)) hC, iff_of_true (H.2 hC) hC⟩

/-! ### The trees `A` and `B` of Section 7 -/

lemma Wt2_comb {h : ℕ} (hh : 1 ≤ h) : ∀ x y z, x < y → y < z → z < h →
    (true = true → (Wt (V h 0) h 0).trip y z x) ∧ (true = false → (Wt (V h 0) h 0).trip x y z) :=
  fun x y z h1 h2 h3 => ⟨fun _ => lc_left (h - 1) 0 x y z (Nat.zero_le _) h1 h2 (by omega),
    fun e => absurd e (by simp)⟩

lemma Wt2_comb' {h : ℕ} (hh : 1 ≤ h) : ∀ x y z, x < y → y < z → z < h →
    (false = true → (Wt (V h 0) h 1).trip y z x) ∧ (false = false → (Wt (V h 0) h 1).trip x y z) :=
  fun x y z h1 h2 h3 => ⟨fun e => absurd e (by simp),
    fun _ => rc_right (h - 1) x y z h1 h2 (by omega)⟩

/-- **Section 7, the tree `A`.** The first tree of `V_2(h)` (the left combs) has, for `a < b < c`,
the triple `a|bc` if `δ(a,b) ≤ δ(b,c)` and `ab|c` otherwise, where `δ = fd h h` is the first
position in which the words differ (`fd_spec`). -/
theorem sec7_A {h a b c : ℕ} (hh : 1 ≤ h) (hab : a < b) (hbc : b < c) (hc : c < h ^ h) :
    ((V h 2 0).trip b c a ↔ fd h h a b ≤ fd h h b c) ∧
      ((V h 2 0).trip a b c ↔ fd h h b c < fd h h a b) := by
  obtain ⟨h1, h2⟩ := pw_fd_iff hh (Wt2_props hh) (by norm_num) true (Wt2_comb hh) hab hbc hc
  refine ⟨h1.trans ?_, h2.trans ?_⟩ <;> unfold cmp <;> simp

/-- **Section 7, the tree `B`.** The second tree of `V_2(h)` (the right combs) has, for
`a < b < c`, the triple `a|bc` if `δ(a,b) < δ(b,c)` and `ab|c` otherwise. -/
theorem sec7_B {h a b c : ℕ} (hh : 1 ≤ h) (hab : a < b) (hbc : b < c) (hc : c < h ^ h) :
    ((V h 2 1).trip b c a ↔ fd h h a b < fd h h b c) ∧
      ((V h 2 1).trip a b c ↔ fd h h b c ≤ fd h h a b) := by
  obtain ⟨h1, h2⟩ := pw_fd_iff hh (Wt2_props hh) (by norm_num) false (Wt2_comb' hh) hab hbc hc
  refine ⟨h1.trans ?_, h2.trans ?_⟩ <;> unfold cmp <;> simp

end S052

end OneCat

#print axioms OneCat.S052.fd_spec
#print axioms OneCat.S052.sec7_A
#print axioms OneCat.S052.sec7_B
