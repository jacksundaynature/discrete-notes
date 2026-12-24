import Mathlib.Tactic
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Data.Nat.Lattice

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
# AMR-2026-068, Theorem 1: `P_k(4) ≤ 5 · 2^(k-2) + 1`

With `K + 1` caterpillars (the order of `ℕ` and the orders `σ i`) and one tree, `k = K + 2` and
`2^(k-2) = 2^K`. The statement is `P4_upper`, for `PKnumT` (common agreement sets as defined in
the note on one caterpillar and one tree, Section 5).
-/

open Finset

namespace OneCat

open BT

namespace P4

variable {K : ℕ}

/-- `Sep f A X`: in the order `f`, all leaves of `A` come before all leaves of `X`, or all come
after them. -/
def Sep (f : ℕ → ℕ) (A X : Finset ℕ) : Prop :=
  (∀ a ∈ A, ∀ x ∈ X, f a < f x) ∨ (∀ a ∈ A, ∀ x ∈ X, f x < f a)

lemma Sep.mono {f : ℕ → ℕ} {A X A' X' : Finset ℕ} (h : Sep f A X) (hA : A' ⊆ A)
    (hX : X' ⊆ X) : Sep f A' X' := by
  rcases h with h | h
  · exact Or.inl fun a ha x hx => h a (hA ha) x (hX hx)
  · exact Or.inr fun a ha x hx => h a (hA ha) x (hX hx)

lemma Sep.qcf {f : ℕ → ℕ} {A X : Finset ℕ} (h : Sep f A X) {a b c d : ℕ} (ha : a ∈ A)
    (hb : b ∈ A) (hc : c ∈ X) (hd : d ∈ X) : QcF f a b c d := by
  unfold QcF Qc
  rcases h with h | h
  · exact Or.inl ⟨h a ha c hc, h a ha d hd, h b hb c hc, h b hb d hd⟩
  · exact Or.inr ⟨h a ha c hc, h b hb c hc, h a ha d hd, h b hb d hd⟩

lemma qcf_swap {f : ℕ → ℕ} {a b c d : ℕ} (h : QcF f a b c d) : QcF f c d a b := by
  unfold QcF Qc at *
  omega

/-- The number of leaves of `A` before the position `c` in the order `f`. -/
def pre (f : ℕ → ℕ) (A : Finset ℕ) (c : ℕ) : ℕ := (A.filter (fun y => f y < c)).card

lemma pre_zero (f : ℕ → ℕ) (A : Finset ℕ) : pre f A 0 = 0 := by
  simp [pre]

lemma pre_succ (f : ℕ → ℕ) (A : Finset ℕ) (c : ℕ) :
    pre f A (c + 1) = pre f A c + (A.filter (fun y => f y = c)).card := by
  unfold pre
  rw [← card_union_of_disjoint (disjoint_filter.mpr (fun y _ h1 h2 => by omega))]
  congr 1
  ext y
  simp only [mem_filter, mem_union]
  constructor
  · rintro ⟨h1, h2⟩
    rcases Nat.lt_or_ge (f y) c with h | h
    · exact Or.inl ⟨h1, h⟩
    · exact Or.inr ⟨h1, by omega⟩
  · rintro (⟨h1, h2⟩ | ⟨h1, h2⟩)
    · exact ⟨h1, by omega⟩
    · exact ⟨h1, by omega⟩

lemma pre_union (f : ℕ → ℕ) {B C : Finset ℕ} (h : Disjoint B C) (c : ℕ) :
    pre f (B ∪ C) c = pre f B c + pre f C c := by
  unfold pre
  rw [filter_union, card_union_of_disjoint (disjoint_filter_filter h)]

lemma card_eq_le_one {f : ℕ → ℕ} {U : Finset ℕ} (hf : Set.InjOn f U) (c : ℕ) :
    (U.filter (fun y => f y = c)).card ≤ 1 := by
  rw [card_le_one]
  intro a ha b hb
  simp only [mem_filter] at ha hb
  exact hf ha.1 hb.1 (ha.2.trans hb.2.symm)

/-- Go through the order `f` until one of three disjoint sets has `s` leaves before the
current position; then the other two have fewer than `s`. -/
lemma reach3 (f : ℕ → ℕ) {A B C : Finset ℕ} (hAB : Disjoint A B) (hAC : Disjoint A C)
    (hBC : Disjoint B C) (hf : Set.InjOn f ↑(A ∪ B ∪ C)) {s : ℕ} (hs : 1 ≤ s)
    (hex : s ≤ A.card ∨ s ≤ B.card ∨ s ≤ C.card) :
    ∃ c, (s ≤ pre f A c ∧ pre f B c < s ∧ pre f C c < s) ∨
      (pre f A c < s ∧ s ≤ pre f B c ∧ pre f C c < s) ∨
      (pre f A c < s ∧ pre f B c < s ∧ s ≤ pre f C c) := by
  classical
  have hP : ∃ c, s ≤ pre f A c ∨ s ≤ pre f B c ∨ s ≤ pre f C c := by
    refine ⟨(A ∪ B ∪ C).sup f + 1, ?_⟩
    have hall : ∀ X ⊆ A ∪ B ∪ C, pre f X ((A ∪ B ∪ C).sup f + 1) = X.card := by
      intro X hX
      unfold pre
      rw [filter_true_of_mem]
      intro y hy
      have := le_sup (f := f) (hX hy)
      omega
    rw [hall A (fun y hy => by simp [hy]), hall B (fun y hy => by simp [hy]),
      hall C (fun y hy => by simp [hy])]
    exact hex
  obtain ⟨c0, h0, hmin⟩ : ∃ c0, (s ≤ pre f A c0 ∨ s ≤ pre f B c0 ∨ s ≤ pre f C c0) ∧
      ∀ c < c0, ¬ (s ≤ pre f A c ∨ s ≤ pre f B c ∨ s ≤ pre f C c) :=
    ⟨Nat.find hP, Nat.find_spec hP, fun c h => Nat.find_min hP h⟩
  have hne : c0 ≠ 0 := by
    intro e
    rw [e, pre_zero, pre_zero, pre_zero] at h0
    omega
  obtain ⟨c, rfl⟩ : ∃ c, c0 = c + 1 := ⟨c0 - 1, by omega⟩
  have hprev := hmin c (by omega)
  have hsum : (A.filter (fun y => f y = c)).card + (B.filter (fun y => f y = c)).card +
      (C.filter (fun y => f y = c)).card ≤ 1 := by
    have e : ((A ∪ B ∪ C).filter (fun y => f y = c)).card =
        (A.filter (fun y => f y = c)).card + (B.filter (fun y => f y = c)).card +
          (C.filter (fun y => f y = c)).card := by
      rw [filter_union, filter_union, card_union_of_disjoint, card_union_of_disjoint]
      all_goals first
        | exact disjoint_filter_filter hAB
        | exact disjoint_union_left.mpr ⟨disjoint_filter_filter hAC, disjoint_filter_filter hBC⟩
    rw [← e]
    exact card_eq_le_one hf c
  refine ⟨c + 1, ?_⟩
  rw [pre_succ, pre_succ, pre_succ] at h0 ⊢
  omega

/-- One step of Lemma 4: two disjoint sets with at least `2t + 1` leaves each have subsets with
at least `t + 1` leaves each that are separated in the order `f`. -/
lemma halve (f : ℕ → ℕ) {A X : Finset ℕ} (hAX : Disjoint A X) (hf : Set.InjOn f ↑(A ∪ X))
    {t : ℕ} (ht : 1 ≤ t) (hA : 2 * t + 1 ≤ A.card) (hX : 2 * t + 1 ≤ X.card) :
    ∃ A' ⊆ A, ∃ X' ⊆ X, t + 1 ≤ A'.card ∧ t + 1 ≤ X'.card ∧ Sep f A' X' := by
  classical
  have hf' : Set.InjOn f ↑(A ∪ X ∪ ∅) := by simpa using hf
  obtain ⟨c, hc⟩ := reach3 f hAX (disjoint_empty_right A) (disjoint_empty_right X) hf'
    (s := t + 1) (by omega) (Or.inl (by omega))
  have cX := card_filter_add_card_filter_not (s := X) (fun y => f y < c)
  have cA := card_filter_add_card_filter_not (s := A) (fun y => f y < c)
  unfold pre at hc
  rcases hc with ⟨h1, h2, -⟩ | ⟨h1, h2, -⟩ | ⟨-, -, h3⟩
  · refine ⟨A.filter (fun y => f y < c), filter_subset _ _, X.filter (fun y => ¬ f y < c),
      filter_subset _ _, h1, by omega, Or.inl ?_⟩
    intro a ha x hx
    simp only [mem_filter] at ha hx
    omega
  · refine ⟨A.filter (fun y => ¬ f y < c), filter_subset _ _, X.filter (fun y => f y < c),
      filter_subset _ _, by omega, h2, Or.inr ?_⟩
    intro a ha x hx
    simp only [mem_filter] at ha hx
    omega
  · simp at h3

/-- **Lemma 4 of AMR-2026-068.** Two disjoint sets with at least `2^j + 1` leaves each have
subsets with at least two leaves each that are separated in all of `j` orders. -/
lemma lemma4 : ∀ (j : ℕ) (g : Fin j → ℕ → ℕ) (A X : Finset ℕ), Disjoint A X →
    (∀ i, Set.InjOn (g i) ↑(A ∪ X)) → 2 ^ j + 1 ≤ A.card → 2 ^ j + 1 ≤ X.card →
    ∃ A' ⊆ A, ∃ X' ⊆ X, 2 ≤ A'.card ∧ 2 ≤ X'.card ∧ ∀ i, Sep (g i) A' X'
  | 0, g, A, X, _, _, hA, hX =>
    ⟨A, Subset.rfl, X, Subset.rfl, by simpa using hA, by simpa using hX, fun i => i.elim0⟩
  | j + 1, g, A, X, hd, hg, hA, hX => by
    have hp := Nat.one_le_two_pow (n := j)
    rw [pow_succ] at hA hX
    obtain ⟨A1, hA1, X1, hX1, c1, c2, hs⟩ :=
      halve (g 0) hd (hg 0) (t := 2 ^ j) hp (by omega) (by omega)
    obtain ⟨A', hA', X', hX', d1, d2, hs'⟩ := lemma4 j (fun i => g i.succ) A1 X1
      (disjoint_of_subset_left hA1 (disjoint_of_subset_right hX1 hd))
      (fun i => (hg i.succ).mono (coe_subset.mpr (union_subset_union hA1 hX1))) c1 c2
    refine ⟨A', hA'.trans hA1, X', hX'.trans hX1, d1, d2, fun i => ?_⟩
    refine Fin.cases ?_ (fun i => ?_) i
    · exact hs.mono hA' hX'
    · exact hs' i

/-- Two leaves of a subtree and two leaves outside it form a quartet. -/
lemma qt_of_sub {X T : BT} (h : Sub X T) (hT : T.WF) {a b c d : ℕ} (ha : a ∈ X.leaves)
    (hb : b ∈ X.leaves) (hc : c ∈ T.leaves) (hcX : c ∉ X.leaves) (hd : d ∈ T.leaves)
    (hdX : d ∉ X.leaves) : T.Qt a b c d :=
  Or.inl ⟨h.trip_out hT ha hb hc hcX, h.trip_out hT ha hb hd hdX⟩

lemma card4 {p q s t : ℕ} (h1 : p ≠ q) (h2 : p ≠ s) (h3 : p ≠ t) (h4 : q ≠ s) (h5 : q ≠ t)
    (h6 : s ≠ t) : ({p, q, s, t} : Finset ℕ).card = 4 := by
  rw [card_insert_of_notMem (by simp [h1, h2, h3]), card_insert_of_notMem (by simp [h4, h5]),
    card_pair_eq_two_iff.mpr h6]

/-- Four leaves with `p, q < s, t` and the quartet `pq|st` in the tree and in all caterpillars
form a common agreement set. -/
lemma agreeAll4 {T : BT} (hT : T.WF) {σ : Fin K → ℕ → ℕ} {p q s t : ℕ}
    (hpq : p ≠ q) (hst : s ≠ t) (h1 : p < s) (h2 : p < t) (h3 : q < s) (h4 : q < t)
    (hQ : T.Qt p q s t) (hσ : ∀ i, QcF (σ i) p q s t)
    (hinj : ∀ i, σ i p ≠ σ i q ∧ σ i s ≠ σ i t) : AgreeAll T σ {p, q, s, t} := by
  refine ⟨agree_of_agS hT (agS4' hpq hst h1 h2 h3 h4 hQ), fun i => ?_⟩
  have hs := hσ i
  have hi := hinj i
  intro a ha b hb c hc d hd e1 e2 e3 e4 e5 e6
  simp only [mem_insert, mem_singleton] at ha hb hc hd
  unfold QcF Qc at hs ⊢
  rcases ha with rfl | rfl | rfl | rfl <;> rcases hb with rfl | rfl | rfl | rfl <;>
    rcases hc with rfl | rfl | rfl | rfl <;> rcases hd with rfl | rfl | rfl | rfl <;>
    first
      | exact absurd rfl e1 | exact absurd rfl e2 | exact absurd rfl e3
      | exact absurd rfl e4 | exact absurd rfl e5 | exact absurd rfl e6
      | (constructor <;> intro <;> omega)

/-- Two separated sets with at least two leaves each, whose pairs form quartets in the tree,
give a common agreement set of four leaves. -/
lemma exists_agree_of_sep {T : BT} (hT : T.WF) {σ : Fin K → ℕ → ℕ}
    (hσ : ∀ i, Set.InjOn (σ i) T.leaves) {A X : Finset ℕ} (hA : A ⊆ T.leaves)
    (hX : X ⊆ T.leaves) (h2A : 2 ≤ A.card) (h2X : 2 ≤ X.card) (hsep0 : Sep id A X)
    (hsep : ∀ i, Sep (σ i) A X)
    (hq : ∀ a ∈ A, ∀ b ∈ A, ∀ c ∈ X, ∀ d ∈ X, T.Qt a b c d) :
    ∃ S ⊆ T.leaves, S.card = 4 ∧ AgreeAll T σ S := by
  obtain ⟨a, ha, b, hb, hab⟩ := one_lt_card.mp (by omega : 1 < A.card)
  obtain ⟨c, hc, d, hd, hcd⟩ := one_lt_card.mp (by omega : 1 < X.card)
  have hinj : ∀ i, σ i a ≠ σ i b ∧ σ i c ≠ σ i d := fun i =>
    ⟨fun e => hab (hσ i (hA ha) (hA hb) e), fun e => hcd (hσ i (hX hc) (hX hd) e)⟩
  rcases hsep0 with h0 | h0
  · simp only [id_eq] at h0
    have k1 := h0 a ha c hc
    have k2 := h0 a ha d hd
    have k3 := h0 b hb c hc
    have k4 := h0 b hb d hd
    refine ⟨{a, b, c, d}, ?_, card4 hab (by omega) (by omega) (by omega) (by omega) hcd,
      agreeAll4 hT hab hcd k1 k2 k3 k4 (hq a ha b hb c hc d hd)
        (fun i => (hsep i).qcf ha hb hc hd) hinj⟩
    intro y hy
    simp only [mem_insert, mem_singleton] at hy
    rcases hy with rfl | rfl | rfl | rfl
    · exact hA ha
    · exact hA hb
    · exact hX hc
    · exact hX hd
  · simp only [id_eq] at h0
    have k1 := h0 a ha c hc
    have k2 := h0 a ha d hd
    have k3 := h0 b hb c hc
    have k4 := h0 b hb d hd
    refine ⟨{c, d, a, b}, ?_, card4 hcd (by omega) (by omega) (by omega) (by omega) hab,
      agreeAll4 hT hcd hab k1 k3 k2 k4 (Qt_swap (hq a ha b hb c hc d hd))
        (fun i => qcf_swap ((hsep i).qcf ha hb hc hd)) (fun i => ⟨(hinj i).2, (hinj i).1⟩)⟩
    intro y hy
    simp only [mem_insert, mem_singleton] at hy
    rcases hy with rfl | rfl | rfl | rfl
    · exact hX hc
    · exact hX hd
    · exact hA ha
    · exact hA hb

/-- Steps (iii) and (iv) of the proof, for the part `P` that first reaches `2^K + 1` leaves in
the order of `ℕ` and the union `R` of the two other parts. -/
lemma finish {T : BT} (hT : T.WF) {σ : Fin K → ℕ → ℕ} (hσ : ∀ i, Set.InjOn (σ i) T.leaves)
    {P R : Finset ℕ} (hP : P ⊆ T.leaves) (hR : R ⊆ T.leaves) (hPR : Disjoint P R) {c : ℕ}
    (h1 : 2 ^ K + 1 ≤ pre id P c) (h2 : 2 ^ K + 1 + pre id R c ≤ R.card)
    (hq : ∀ a ∈ P, ∀ b ∈ P, ∀ x ∈ R, ∀ y ∈ R, T.Qt a b x y) :
    ∃ S ⊆ T.leaves, S.card = 4 ∧ AgreeAll T σ S := by
  classical
  have cR := card_filter_add_card_filter_not (s := R) (fun y => id y < c)
  unfold pre at h1 h2
  obtain ⟨A'', hA'', X'', hX'', d1, d2, hs⟩ := lemma4 K σ (P.filter (fun y => id y < c))
    (R.filter (fun y => ¬ id y < c)) (disjoint_filter_filter hPR)
    (fun i => (hσ i).mono (coe_subset.mpr
      (union_subset ((filter_subset _ _).trans hP) ((filter_subset _ _).trans hR))))
    h1 (by omega)
  have sep0 : Sep id A'' X'' := by
    refine Sep.mono (Or.inl ?_) hA'' hX''
    intro a ha x hx
    simp only [mem_filter] at ha hx
    omega
  exact exists_agree_of_sep hT hσ (hA''.trans ((filter_subset _ _).trans hP))
    (hX''.trans ((filter_subset _ _).trans hR)) d1 d2 sep0 hs
    (fun a ha b hb x hx y hy => hq a (mem_filter.mp (hA'' ha)).1 b (mem_filter.mp (hA'' hb)).1
      x (mem_filter.mp (hX'' hx)).1 y (mem_filter.mp (hX'' hy)).1)

theorem mem_PKset4 (K : ℕ) : 5 * 2 ^ K + 1 ∈ PKset K 4 := by
  classical
  intro T hT hn σ hσ
  by_contra hno
  have hno' : ∀ S ⊆ T.leaves, S.card = 4 → ¬ AgreeAll T σ S :=
    fun S hS hc hag => hno ⟨S, hS, hc, hag⟩
  have hp := Nat.one_le_two_pow (n := K)
  -- (i) no subtree has more than `2q` leaves on both sides
  have hcut : ∀ Y, Sub Y T →
      Y.leaves.card ≤ 2 * 2 ^ K ∨ T.leaves.card ≤ Y.leaves.card + 2 * 2 ^ K := by
    intro Y hY
    by_contra hc
    push Not at hc
    have hYs := hY.leaves_subset
    have hcard : (T.leaves \ Y.leaves).card = T.leaves.card - Y.leaves.card :=
      card_sdiff_of_subset hYs
    let g : Fin (K + 1) → ℕ → ℕ := Fin.cons id σ
    have hg : ∀ i, Set.InjOn (g i) ↑(Y.leaves ∪ (T.leaves \ Y.leaves)) := by
      intro i
      refine Fin.cases ?_ (fun i => ?_) i
      · exact Set.injOn_id _
      · exact (hσ i).mono (coe_subset.mpr (union_subset hYs sdiff_subset))
    obtain ⟨A', hA', X', hX', d1, d2, hs⟩ := lemma4 (K + 1) g Y.leaves (T.leaves \ Y.leaves)
      disjoint_sdiff hg (by rw [pow_succ]; omega) (by rw [pow_succ]; omega)
    obtain ⟨S, hS, hc4, hag⟩ := exists_agree_of_sep hT hσ (hA'.trans hYs)
      (hX'.trans sdiff_subset) d1 d2 (by simpa [g] using hs 0)
      (fun i => by simpa [g] using hs i.succ)
      (fun a ha b hb c hc d hd => qt_of_sub hY hT (hA' ha) (hA' hb) (mem_sdiff.mp (hX' hc)).1
        (mem_sdiff.mp (hX' hc)).2 (mem_sdiff.mp (hX' hd)).1 (mem_sdiff.mp (hX' hd)).2)
    exact hno' S hS hc4 hag
  -- (ii) a vertex whose three parts have at most `2q` leaves each
  have hdesc : ∀ Y, Sub Y T → 2 * 2 ^ K < Y.leaves.card → ∃ l r, Sub (node l r) T ∧
      l.leaves.card ≤ 2 * 2 ^ K ∧ r.leaves.card ≤ 2 * 2 ^ K ∧
      T.leaves.card ≤ (node l r).leaves.card + 2 * 2 ^ K := by
    intro Y
    induction Y with
    | leaf a => intro _ h; simp at h
    | node l r ihl ihr =>
      intro hY hc
      by_cases hl : 2 * 2 ^ K < l.leaves.card
      · exact ihl (Sub.trans (Sub.left r (Sub.refl l)) hY) hl
      by_cases hr : 2 * 2 ^ K < r.leaves.card
      · exact ihr (Sub.trans (Sub.right l (Sub.refl r)) hY) hr
      refine ⟨l, r, hY, by omega, by omega, ?_⟩
      rcases hcut _ hY with h | h
      · omega
      · exact h
  obtain ⟨l, r, hv, hl, hr, hn'⟩ := hdesc T (Sub.refl T) (by omega)
  have hlr : Disjoint l.leaves r.leaves := (hv.wf hT).2.2
  have hvs := hv.leaves_subset
  simp only [leaves_node] at hvs hn'
  have hls : Sub l T := Sub.trans (Sub.left r (Sub.refl l)) hv
  have hrs : Sub r T := Sub.trans (Sub.right l (Sub.refl r)) hv
  have hcv : (l.leaves ∪ r.leaves).card = l.leaves.card + r.leaves.card :=
    card_union_of_disjoint hlr
  set C := T.leaves \ (l.leaves ∪ r.leaves) with hCdef
  have hC : C.card = T.leaves.card - (l.leaves.card + r.leaves.card) := by
    rw [hCdef, card_sdiff_of_subset hvs, hcv]
  have hvC : Disjoint (l.leaves ∪ r.leaves) C := disjoint_sdiff
  have hlC : Disjoint l.leaves C := disjoint_of_subset_left subset_union_left hvC
  have hrC : Disjoint r.leaves C := disjoint_of_subset_left subset_union_right hvC
  have hCs : C ⊆ T.leaves := sdiff_subset
  have hlT : l.leaves ⊆ T.leaves := fun y hy => hvs (mem_union_left _ hy)
  have hrT : r.leaves ⊆ T.leaves := fun y hy => hvs (mem_union_right _ hy)
  -- (iii) go through the order of `ℕ`
  obtain ⟨c, hc⟩ := reach3 id hlr hlC hrC (Set.injOn_id _) (s := 2 ^ K + 1) (by omega)
    (by omega)
  rcases hc with ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩
  · obtain ⟨S, hS, hc4, hag⟩ := finish hT hσ hlT (union_subset hrT hCs)
      (disjoint_union_right.mpr ⟨hlr, hlC⟩) h1
      (by rw [pre_union id hrC, card_union_of_disjoint hrC]; omega)
      (fun a ha b hb x hx y hy => qt_of_sub hls hT ha hb (union_subset hrT hCs hx)
        (fun h => (disjoint_union_right.mpr ⟨hlr, hlC⟩).notMem_of_mem_left_finset h hx)
        (union_subset hrT hCs hy)
        (fun h => (disjoint_union_right.mpr ⟨hlr, hlC⟩).notMem_of_mem_left_finset h hy))
    exact hno' S hS hc4 hag
  · obtain ⟨S, hS, hc4, hag⟩ := finish hT hσ hrT (union_subset hlT hCs)
      (disjoint_union_right.mpr ⟨hlr.symm, hrC⟩) h2
      (by rw [pre_union id hlC, card_union_of_disjoint hlC]; omega)
      (fun a ha b hb x hx y hy => qt_of_sub hrs hT ha hb (union_subset hlT hCs hx)
        (fun h => (disjoint_union_right.mpr ⟨hlr.symm, hrC⟩).notMem_of_mem_left_finset h hx)
        (union_subset hlT hCs hy)
        (fun h => (disjoint_union_right.mpr ⟨hlr.symm, hrC⟩).notMem_of_mem_left_finset h hy))
    exact hno' S hS hc4 hag
  · obtain ⟨S, hS, hc4, hag⟩ := finish hT hσ hCs (union_subset hlT hrT) hvC.symm h3
      (by rw [pre_union id hlr, hcv]; omega)
      (fun a ha b hb x hx y hy => Qt_swap (qt_of_sub hv hT (by simpa using hx)
        (by simpa using hy) (hCs ha) (fun h => hvC.notMem_of_mem_left_finset
          (by simpa using h) ha) (hCs hb) (fun h => hvC.notMem_of_mem_left_finset
          (by simpa using h) hb)))
    exact hno' S hS hc4 hag

/-- **Theorem 1 of AMR-2026-068.** `P_k(4) ≤ 5 · 2^(k-2) + 1` for all `k ≥ 2` (here
`k = K + 2`), with common agreement sets as defined in the note (`PKnumT`). -/
theorem P4_upper (K : ℕ) : PKnumT K 4 ≤ 5 * 2 ^ K + 1 := by
  rw [PKnumT_eq_PKnum]
  exact Nat.sInf_le (mem_PKset4 K)

end P4

end OneCat


/-!
# AMR-2026-068, Theorem 1, the lower bound: `2^k + 2 ≤ P_k(4)` (added in version 2 of this file)

The lower bound comes from `k` caterpillars on `2^k + 1` leaves that agree on no four leaves
(the case `m = 4` of the lower bound for `κ_k(m)`). The namespace `Caterpillars` below is a part
of the Lean file of AMR-2026-060 (its version 6), copied without change, with the module
comment at the beginning and all declarations after `theorem3` left out, and also the
declarations that `theorem3` does not use: `lt'_trans`, `Lv`, `Lv_up`, `Lv_down`,
`filter_range_down`, `cv`, `cv_le`, `Lv_iff`, `chain`, `config`, `lemma5`, `tb0_spec`,
`tb1_spec` (each with its comment). There, caterpillars are injective position functions
`π i : β → ℕ` on a finite type `β`, and `Agree π S` says that every quartet of four distinct
points of `S` is the same in all of them.

`P4_lower` turns these caterpillars into one tree and `K + 1` caterpillars as in `PKnumT`: the
leaf `x` gets the label `π 0 x`, so that the order of `ℕ` is the first caterpillar; the
caterpillars `π 1, …, π K` become the maps `σ`; and the tree is the caterpillar of the last
order `π (K + 1)`, as a binary tree.
-/

open Finset

set_option linter.unusedSectionVars false

namespace Caterpillars

open Classical

/-- The quartet `ab|cd` in the caterpillar whose order is given by the position function `f`:
the two leaves `a, b` are both before or both after the two leaves `c, d`. -/
def Q {α β : Type*} [LT β] (f : α → β) (a b c d : α) : Prop :=
  (f a < f c ∧ f a < f d ∧ f b < f c ∧ f b < f d) ∨ (f c < f a ∧ f c < f b ∧ f d < f a ∧ f d < f b)

/-- The caterpillars with position functions `π i` agree on `S`: every quartet of distinct
leaves of `S` is the same in all of them. -/
def Agree {α : Type*} {k : ℕ} (π : Fin k → α → ℕ) (S : Finset α) : Prop :=
  ∀ i j : Fin k, ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, ∀ d ∈ S,
    a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d → (Q (π i) a b c d ↔ Q (π j) a b c d)

/-! ### Quartets of an order that is monotone in a grouping -/

section QL

variable {α : Type*} (S : Finset α) (g : α → ℤ)

/-- No three elements of `S` have the same value of `g`. -/
def T1 : Prop := ∀ x ∈ S, ∀ y ∈ S, ∀ z ∈ S, x ≠ y → y ≠ z → x ≠ z → g x = g y → g y = g z → False

/-- Two elements with the same value of `g` form the lowest or the highest group. -/
def T2 : Prop := ∀ x ∈ S, ∀ y ∈ S, x ≠ y → g x = g y →
  ∀ w ∈ S, ∀ w' ∈ S, g w < g x → g x < g w' → False

lemma tie_contra (h1 : T1 S g) (h2 : T2 S g) {x y p q : α} (hx : x ∈ S) (hy : y ∈ S)
    (hp : p ∈ S) (hq : q ∈ S) (hxy : x ≠ y) (hpx : p ≠ x) (hpy : p ≠ y) (hqx : q ≠ x)
    (hqy : q ≠ y) (he : g x = g y) (hpl : g p ≤ g x) (hql : g y ≤ g q) : False := by
  rcases lt_or_eq_of_le hpl with hp' | hp'
  · rcases lt_or_eq_of_le hql with hq' | hq'
    · exact h2 x hx y hy hxy he p hp q hq hp' (by rw [he]; exact hq')
    · exact h1 x hx y hy q hq hxy (Ne.symm hqy) (Ne.symm hqx) he hq'
  · exact h1 p hp x hx y hy hpx hxy hpy hp' he

lemma half (f : α → ℕ) (hmono : ∀ a ∈ S, ∀ b ∈ S, g a < g b → f a < f b)
    (h1 : T1 S g) (h2 : T2 S g) {a b c d : α} (ha : a ∈ S) (hb : b ∈ S) (hc : c ∈ S) (hd : d ∈ S)
    (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d) (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d)
    (h : f a < f c ∧ f a < f d ∧ f b < f c ∧ f b < f d) :
    g a < g c ∧ g a < g d ∧ g b < g c ∧ g b < g d := by
  have l1 : g a ≤ g c := le_of_not_gt fun h' => lt_asymm h.1 (hmono c hc a ha h')
  have l2 : g a ≤ g d := le_of_not_gt fun h' => lt_asymm h.2.1 (hmono d hd a ha h')
  have l3 : g b ≤ g c := le_of_not_gt fun h' => lt_asymm h.2.2.1 (hmono c hc b hb h')
  have l4 : g b ≤ g d := le_of_not_gt fun h' => lt_asymm h.2.2.2 (hmono d hd b hb h')
  refine ⟨lt_of_le_of_ne l1 fun e => ?_, lt_of_le_of_ne l2 fun e => ?_,
    lt_of_le_of_ne l3 fun e => ?_, lt_of_le_of_ne l4 fun e => ?_⟩
  · exact tie_contra S g h1 h2 ha hc hb hd hac hab.symm hbc had.symm hcd.symm e (by omega)
      (by omega)
  · exact tie_contra S g h1 h2 ha hd hb hc had hab.symm hbd hac.symm hcd e (by omega) (by omega)
  · exact tie_contra S g h1 h2 hb hc ha hd hbc hab hac hbd.symm hcd.symm e (by omega) (by omega)
  · exact tie_contra S g h1 h2 hb hd ha hc hbd hab had hbc.symm hcd e (by omega) (by omega)

/-- If an order is monotone in the grouping `g`, its quartets on `S` are those of `g`. -/
lemma quartet_iff (f : α → ℕ) (hmono : ∀ a ∈ S, ∀ b ∈ S, g a < g b → f a < f b)
    (h1 : T1 S g) (h2 : T2 S g) {a b c d : α} (ha : a ∈ S) (hb : b ∈ S) (hc : c ∈ S) (hd : d ∈ S)
    (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d) (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d) :
    Q f a b c d ↔ Q g a b c d := by
  constructor
  · rintro (h | h)
    · exact Or.inl (half S g f hmono h1 h2 ha hb hc hd hab hac had hbc hbd hcd h)
    · exact Or.inr (half S g f hmono h1 h2 hc hd ha hb hcd hac.symm hbc.symm had.symm hbd.symm
        hab h)
  · rintro (h | h)
    · exact Or.inl ⟨hmono _ ha _ hc h.1, hmono _ ha _ hd h.2.1, hmono _ hb _ hc h.2.2.1,
        hmono _ hb _ hd h.2.2.2⟩
    · exact Or.inr ⟨hmono _ hc _ ha h.1, hmono _ hc _ hb h.2.1, hmono _ hd _ ha h.2.2.1,
        hmono _ hd _ hb h.2.2.2⟩

lemma T1_neg (h : T1 S g) : T1 S (fun x => -g x) := by
  intro x hx y hy z hz h1 h2 h3 e1 e2
  exact h x hx y hy z hz h1 h2 h3 (by simpa using e1) (by simpa using e2)

lemma T2_neg (h : T2 S g) : T2 S (fun x => -g x) := by
  intro x hx y hy hxy e w hw w' hw' h1 h2
  exact h x hx y hy hxy (by simpa using e) w' hw' w hw (by simp at h2; linarith)
    (by simp at h1; linarith)

lemma Q_neg (a b c d : α) : Q (fun x => -g x) a b c d ↔ Q g a b c d := by
  unfold Q
  simp only [neg_lt_neg_iff]
  tauto

end QL

/-! ### Types of pairs and chains -/

variable {α : Type*} [Fintype α] [DecidableEq α] {K : ℕ} (π : Fin (K + 1) → α → ℕ)

/-- `x <_ε y`: `x` is before `y` in the reference order `π 0`, and for each `i` before or after
it in `π (i+1)` according to `ε i`. -/
def lt' (ε : Fin K → Bool) (x y : α) : Prop :=
  π 0 x < π 0 y ∧ ∀ i : Fin K, if ε i then π i.succ x < π i.succ y else π i.succ y < π i.succ x

variable {π}

lemma lt'_ne {ε : Fin K → Bool} {x y : α} (h : lt' π ε x y) : x ≠ y := by
  rintro rfl; exact lt_irrefl _ h.1

variable (π)

variable {π}

variable (π)

variable {π}

/-! ### From a chain to a set on which the caterpillars agree -/

/-- `S` is an `m`-configuration with groups given by the values of `G`: the values lie in
`1, …, m-2`, no three points of `S` share a value, two points share a value only if it is `1`
or `m-2`, and each order `π l` is increasing or decreasing in `G` on `S`. (With `|S| = m` the
groups therefore have sizes `2, 1, …, 1, 2`.) -/
def Grouped {K : ℕ} (π : Fin (K + 1) → α → ℕ) (m : ℕ) (S : Finset α) (G : α → ℤ) : Prop :=
  S.card = m ∧ (∀ a ∈ S, 1 ≤ G a ∧ G a ≤ (m : ℤ) - 2) ∧
    (∀ a ∈ S, ∀ b ∈ S, a ≠ b → G a = G b → G a = 1 ∨ G a = (m : ℤ) - 2) ∧ T1 S G ∧
    ∀ l, (∀ a ∈ S, ∀ b ∈ S, G a < G b → π l a < π l b) ∨
      (∀ a ∈ S, ∀ b ∈ S, G a < G b → π l b < π l a)

/-- The caterpillars agree on an `m`-configuration (the easy half of Lemma 5). -/
lemma agree_of_grouped {m : ℕ} {S : Finset α} {G : α → ℤ} (h : Grouped π m S G) :
    Agree π S := by
  obtain ⟨_, hrange, htie, hT1, hmono⟩ := h
  have hT2 : T2 S G := by
    intro a ha b hb hab e w hw w' hw' h1 h2
    have := hrange w hw
    have := hrange w' hw'
    rcases htie a ha b hb hab e with h | h <;> omega
  have key : ∀ l : Fin (K + 1), ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, ∀ d ∈ S,
      a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d → (Q (π l) a b c d ↔ Q G a b c d) := by
    intro l a ha b hb c hc d hd hab hac had hbc hbd hcd
    rcases hmono l with hm | hm
    · exact quartet_iff S G (π l) hm hT1 hT2 ha hb hc hd hab hac had hbc hbd hcd
    · rw [← Q_neg G]
      exact quartet_iff S (fun z => -G z) (π l)
        (fun a ha b hb h' => hm b hb a ha (by simp at h'; linarith)) (T1_neg S G hT1)
        (T2_neg S G hT2) ha hb hc hd hab hac had hbc hbd hcd
  intro i j a ha b hb c hc d hd hab hac had hbc hbd hcd
  rw [key i a ha b hb c hc d hd hab hac had hbc hbd hcd,
    key j a ha b hb c hc d hd hab hac had hbc hbd hcd]

/-! ### The other direction of Lemma 5 -/

/-- The rank of `a` in the order `f` restricted to `S`. -/
noncomputable def rk (S : Finset α) (f : α → ℕ) (a : α) : ℕ := #(S.filter (fun b => f b < f a))

lemma rk_lt {S : Finset α} {f : α → ℕ} {a b : α} (ha : a ∈ S) (hab : f a < f b) :
    rk S f a < rk S f b := by
  unfold rk
  refine card_lt_card ((ssubset_iff_of_subset fun z hz => ?_).mpr ⟨a, ?_, ?_⟩)
  · simp only [mem_filter] at hz ⊢; exact ⟨hz.1, hz.2.trans hab⟩
  · simp only [mem_filter]; exact ⟨ha, hab⟩
  · simp

lemma rk_lt_card {S : Finset α} {f : α → ℕ} {a : α} (ha : a ∈ S) : rk S f a < S.card := by
  unfold rk
  refine card_lt_card ((ssubset_iff_of_subset (filter_subset _ _)).mpr ⟨a, ha, ?_⟩)
  simp

lemma rk_inj {S : Finset α} {f : α → ℕ} (hf : Function.Injective f) {a b : α} (ha : a ∈ S)
    (hb : b ∈ S) (h : rk S f a = rk S f b) : a = b := by
  by_contra hne
  rcases lt_trichotomy (f a) (f b) with h1 | h1 | h1
  · have := rk_lt ha h1; omega
  · exact hne (hf h1)
  · have := rk_lt hb h1; omega

lemma rk_surj {S : Finset α} {f : α → ℕ} (hf : Function.Injective f) {v : ℕ} (hv : v < S.card) :
    ∃ a ∈ S, rk S f a = v := by
  have himg : S.image (rk S f) = range S.card := by
    refine eq_of_subset_of_card_le (fun z hz => ?_) ?_
    · obtain ⟨a, ha, rfl⟩ := mem_image.mp hz
      exact mem_range.mpr (rk_lt_card ha)
    · rw [card_range, card_image_of_injOn fun a ha b hb h => rk_inj hf ha hb h]
  have : v ∈ S.image (rk S f) := by rw [himg]; exact mem_range.mpr hv
  obtain ⟨a, ha, h⟩ := mem_image.mp this
  exact ⟨a, ha, h⟩

/-- The groups of an `m`-configuration by rank: ranks `0, 1` and `m-2, m-1` are paired. -/
def cl (m r : ℕ) : ℤ := if r ≤ 1 then 1 else if m - 2 ≤ r then (m : ℤ) - 2 else r

lemma cross {S : Finset α} {G : α → ℤ} {f h : α → ℕ}
    (hf : ∀ a ∈ S, ∀ b ∈ S, G a < G b → f a < f b)
    (hQ : ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, ∀ d ∈ S,
      a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d → (Q f a b c d ↔ Q h a b c d))
    {w x y z : α} (hw : w ∈ S) (hx : x ∈ S) (hy : y ∈ S) (hz : z ∈ S) (hwx : w ≠ x)
    (hyz : y ≠ z) (h1 : G w < G y) (h2 : G w < G z) (h3 : G x < G y) (h4 : G x < G z) :
    (h w < h y ↔ h w < h z) ∧ (h w < h y ↔ h x < h y) := by
  have hwy : w ≠ y := fun e => by rw [e] at h1; exact lt_irrefl _ h1
  have hwz : w ≠ z := fun e => by rw [e] at h2; exact lt_irrefl _ h2
  have hxy : x ≠ y := fun e => by rw [e] at h3; exact lt_irrefl _ h3
  have hxz : x ≠ z := fun e => by rw [e] at h4; exact lt_irrefl _ h4
  have hq : Q f w x y z := Or.inl ⟨hf _ hw _ hy h1, hf _ hw _ hz h2, hf _ hx _ hy h3,
    hf _ hx _ hz h4⟩
  rcases (hQ w hw x hx y hy z hz hwx hwy hwz hxy hxz hyz).mp hq with h' | h'
  · refine ⟨⟨fun _ => h'.2.1, fun _ => h'.1⟩, ⟨fun _ => h'.2.2.1, fun _ => h'.1⟩⟩
  · refine ⟨⟨fun e => ?_, fun e => ?_⟩, ⟨fun e => ?_, fun e => ?_⟩⟩ <;> omega

/-- **Lemma 5, the other direction.** If `m ≥ 4` caterpillars agree on a set `S` of `m` points,
then `S` is an `m`-configuration. -/
theorem grouped_of_agree {m : ℕ} (hm : 4 ≤ m) (hπ : ∀ i, Function.Injective (π i))
    {S : Finset α} (hS : S.card = m) (hA : Agree π S) : ∃ G : α → ℤ, Grouped π m S G := by
  set f := π 0
  set G : α → ℤ := fun a => cl m (rk S f a) with hG
  have hrkm : ∀ a ∈ S, rk S f a < m := fun a ha => hS ▸ rk_lt_card ha
  have hGf : ∀ a ∈ S, ∀ b ∈ S, G a < G b → f a < f b := by
    intro a ha b hb h
    rcases lt_trichotomy (f a) (f b) with h1 | h1 | h1
    · exact h1
    · rw [hπ 0 h1] at h; exact absurd h (lt_irrefl _)
    · have := rk_lt hb h1
      simp only [hG, cl] at h
      split_ifs at h <;> omega
  obtain ⟨p, hp, hp0⟩ := rk_surj (S := S) (f := f) (hπ 0) (v := 0) (by omega)
  obtain ⟨p', hp', hp1⟩ := rk_surj (S := S) (f := f) (hπ 0) (v := 1) (by omega)
  obtain ⟨q, hq, hq0⟩ := rk_surj (S := S) (f := f) (hπ 0) (v := m - 2) (by omega)
  obtain ⟨q', hq', hq1⟩ := rk_surj (S := S) (f := f) (hπ 0) (v := m - 1) (by omega)
  have hGp : G p = 1 := by simp only [hG, cl, hp0]; norm_num
  have hGp' : G p' = 1 := by simp only [hG, cl, hp1]; norm_num
  have hGq : G q = m - 2 := by simp only [hG, cl, hq0]; split_ifs <;> omega
  have hGq' : G q' = m - 2 := by simp only [hG, cl, hq1]; split_ifs <;> omega
  have hpp : p ≠ p' := fun e => by rw [e] at hp0; omega
  have hqq : q ≠ q' := fun e => by rw [e] at hq0; omega
  have hrange : ∀ a ∈ S, 1 ≤ G a ∧ G a ≤ (m : ℤ) - 2 := by
    intro a ha; have := hrkm a ha; simp only [hG, cl]; split_ifs <;> omega
  refine ⟨G, hS, hrange, ?_, ?_, ?_⟩
  · intro a ha b hb hab e
    have hne : rk S f a ≠ rk S f b := fun h => hab (rk_inj (hπ 0) ha hb h)
    have := hrkm a ha; have := hrkm b hb
    simp only [hG, cl] at e ⊢
    split_ifs at e ⊢ <;> omega
  · intro a ha b hb c hc hab hbc hac e1 e2
    have n1 : rk S f a ≠ rk S f b := fun h => hab (rk_inj (hπ 0) ha hb h)
    have n2 : rk S f b ≠ rk S f c := fun h => hbc (rk_inj (hπ 0) hb hc h)
    have n3 : rk S f a ≠ rk S f c := fun h => hac (rk_inj (hπ 0) ha hc h)
    have := hrkm a ha; have := hrkm b hb; have := hrkm c hc
    simp only [hG, cl] at e1 e2
    split_ifs at e1 e2 <;> omega
  · intro l
    set h := π l
    have hQ : ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, ∀ d ∈ S,
        a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d → (Q f a b c d ↔ Q h a b c d) :=
      fun a ha b hb c hc d hd => hA 0 l a ha b hb c hc d hd
    -- a pair `(a, b)` and `(a, b')` have the same sign
    have linkR : ∀ a ∈ S, ∀ b ∈ S, ∀ b' ∈ S, G a < G b → G a < G b' →
        (h a < h b ↔ h a < h b') := by
      intro a ha b hb b' hb' h1 h2
      by_cases hbb : b = b'
      · rw [hbb]
      have hra := hrange a ha
      obtain ⟨x, hx, hxa, hGx⟩ : ∃ x ∈ S, x ≠ a ∧ G x = 1 := by
        by_cases hpa : p = a
        · exact ⟨p', hp', fun e => hpp (hpa.trans e.symm), hGp'⟩
        · exact ⟨p, hp, hpa, hGp⟩
      exact (cross hGf hQ ha hx hb hb' (Ne.symm hxa) hbb h1 h2 (by omega) (by omega)).1
    have linkL : ∀ a ∈ S, ∀ a' ∈ S, ∀ b ∈ S, G a < G b → G a' < G b →
        (h a < h b ↔ h a' < h b) := by
      intro a ha a' ha' b hb h1 h2
      by_cases haa : a = a'
      · rw [haa]
      have hrb := hrange b hb
      obtain ⟨y, hy, hyb, hGy⟩ : ∃ y ∈ S, y ≠ b ∧ G y = m - 2 := by
        by_cases hqb : q = b
        · exact ⟨q', hq', fun e => hqq (hqb.trans e.symm), hGq'⟩
        · exact ⟨q, hq, hqb, hGq⟩
      exact (cross hGf hQ ha ha' hb hy haa (Ne.symm hyb) h1 (by omega) h2 (by omega)).2
    have sgn : ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, ∀ d ∈ S, G a < G b → G c < G d →
        (h a < h b ↔ h c < h d) := by
      intro a ha b hb c hc d hd h1 h2
      by_cases h3 : G a < G d
      · exact (linkR a ha b hb d hd h1 h3).trans (linkL a ha c hc d hd h3 h2)
      · exact (linkL a ha c hc b hb h1 (by omega)).trans (linkR c hc b hb d hd (by omega) h2)
    by_cases hex : ∃ a ∈ S, ∃ b ∈ S, G a < G b ∧ h a < h b
    · obtain ⟨a0, ha0, b0, hb0, h0, hh0⟩ := hex
      exact Or.inl fun a ha b hb hab => (sgn a0 ha0 b0 hb0 a ha b hb h0 hab).mp hh0
    · refine Or.inr fun a ha b hb hab => ?_
      have hne : a ≠ b := fun e => by rw [e] at hab; exact lt_irrefl _ hab
      have h1 : ¬ h a < h b := fun h' => hex ⟨a, ha, b, hb, hab, h'⟩
      have h2 : h a ≠ h b := fun e => hne (hπ l e)
      omega

/-! ### Facts about configurations -/

lemma grouped_flip {m : ℕ} {S : Finset α} {G : α → ℤ} (h : Grouped π m S G) :
    Grouped π m S (fun x => (m : ℤ) - 1 - G x) := by
  obtain ⟨hc, hr, ht, h3, hm⟩ := h
  refine ⟨hc, fun a ha => ?_, fun a ha b hb hab e => ?_,
    fun a ha b hb c hc' hab hbc hac e1 e2 => ?_, fun l => ?_⟩
  · have := hr a ha; dsimp only; constructor <;> omega
  · dsimp only at e ⊢
    rcases ht a ha b hb hab (by omega) with h | h
    · right; omega
    · left; omega
  · dsimp only at e1 e2
    exact h3 a ha b hb c hc' hab hbc hac (by omega) (by omega)
  · rcases hm l with h | h
    · right; intro a ha b hb hab; dsimp only at hab; exact h b hb a ha (by omega)
    · left; intro a ha b hb hab; dsimp only at hab; exact h b hb a ha (by omega)

/-- In an `m`-configuration the first and the last group have two points, and every value
in between is taken. -/
lemma fibers {m : ℕ} (hm4 : 4 ≤ m) {S : Finset α} {G : α → ℤ} (h : Grouped π m S G) :
    (∃ u ∈ S, ∃ u' ∈ S, u ≠ u' ∧ G u = 1 ∧ G u' = 1) ∧
    (∃ w ∈ S, ∃ w' ∈ S, w ≠ w' ∧ G w = (m : ℤ) - 2 ∧ G w' = (m : ℤ) - 2) ∧
    ∀ v : ℤ, 1 < v → v < (m : ℤ) - 2 → ∃ x ∈ S, G x = v := by
  obtain ⟨hc, hr, ht, h3, -⟩ := h
  set S1 := S.filter (fun x => G x = 1) with hS1
  set S2 := S.filter (fun x => G x = (m : ℤ) - 2) with hS2
  set S3 := S.filter (fun x => 1 < G x ∧ G x < (m : ℤ) - 2) with hS3
  have hle : ∀ T ⊆ S, (∀ x ∈ T, ∀ y ∈ T, G x = G y) → T.card ≤ 2 := by
    intro T hT hall
    by_contra hlt
    obtain ⟨a, ha, b, hb, c, hc', hab, hac, hbc⟩ := (two_lt_card (s := T)).mp (by omega)
    exact h3 a (hT ha) b (hT hb) c (hT hc') hab hbc hac (hall a ha b hb) (hall b hb c hc')
  have h1 : S1.card ≤ 2 := hle _ (filter_subset _ _) fun x hx y hy => by
    rw [(mem_filter.mp hx).2, (mem_filter.mp hy).2]
  have h2 : S2.card ≤ 2 := hle _ (filter_subset _ _) fun x hx y hy => by
    rw [(mem_filter.mp hx).2, (mem_filter.mp hy).2]
  have hinj : Set.InjOn G S3 := by
    intro x hx y hy e
    by_contra hne
    have hx' := mem_filter.mp hx
    rcases ht x hx'.1 y (mem_filter.mp hy).1 hne e with h | h <;> omega
  have hmaps : ∀ T : Finset ℤ, (∀ x ∈ S3, G x ∈ T) → S3.card ≤ T.card := fun T hT =>
    card_le_card_of_injOn G (fun x hx => hT x hx) hinj
  have h3' : S3.card ≤ m - 4 := by
    have := hmaps (Ioo 1 ((m : ℤ) - 2)) fun x hx => by
      have := (mem_filter.mp hx).2; exact mem_Ioo.mpr this
    rw [Int.card_Ioo] at this; omega
  have hcov : S.card ≤ S1.card + S2.card + S3.card := by
    have hsub : S ⊆ S1 ∪ S2 ∪ S3 := by
      intro x hx
      have := hr x hx
      simp only [hS1, hS2, hS3, mem_union, mem_filter]
      by_cases e1 : G x = 1
      · exact Or.inl (Or.inl ⟨hx, e1⟩)
      by_cases e2 : G x = (m : ℤ) - 2
      · exact Or.inl (Or.inr ⟨hx, e2⟩)
      exact Or.inr ⟨hx, by omega, by omega⟩
    calc S.card ≤ (S1 ∪ S2 ∪ S3).card := card_le_card hsub
      _ ≤ (S1 ∪ S2).card + S3.card := card_union_le _ _
      _ ≤ S1.card + S2.card + S3.card := by
        have := card_union_le S1 S2; omega
  refine ⟨?_, ?_, ?_⟩
  · obtain ⟨u, u', hne, he⟩ := card_eq_two.mp (show S1.card = 2 by omega)
    have hu : u ∈ S1 := by rw [he]; simp
    have hu' : u' ∈ S1 := by rw [he]; simp
    exact ⟨u, (mem_filter.mp hu).1, u', (mem_filter.mp hu').1, hne, (mem_filter.mp hu).2,
      (mem_filter.mp hu').2⟩
  · obtain ⟨w, w', hne, he⟩ := card_eq_two.mp (show S2.card = 2 by omega)
    have hw : w ∈ S2 := by rw [he]; simp
    have hw' : w' ∈ S2 := by rw [he]; simp
    exact ⟨w, (mem_filter.mp hw).1, w', (mem_filter.mp hw').1, hne, (mem_filter.mp hw).2,
      (mem_filter.mp hw').2⟩
  · intro v hv1 hv2
    by_contra hno
    push_neg at hno
    have := hmaps ((Ioo 1 ((m : ℤ) - 2)).erase v) fun x hx => by
      have hx' := mem_filter.mp hx
      exact mem_erase.mpr ⟨hno x hx'.1, mem_Ioo.mpr hx'.2⟩
    rw [card_erase_of_mem (mem_Ioo.mpr ⟨hv1, hv2⟩), Int.card_Ioo] at this
    omega

/-- The counting core of Proposition 8: a quantity `φ` that increases from group to group,
with values in `1, …, t`, and the three local obstructions of the proof. -/
lemma core {t : ℕ} (ht : 3 ≤ t) {S : Finset α} {G : α → ℤ} (h : Grouped π (t + 1) S G)
    (φ : α → ℕ) (hmono : ∀ x ∈ S, ∀ y ∈ S, G x < G y → φ x < φ y)
    (hφ : ∀ x ∈ S, 1 ≤ φ x ∧ φ x ≤ t)
    (hstart : ∀ u ∈ S, ∀ u' ∈ S, ∀ x ∈ S, u ≠ u' → G u = 1 → G u' = 1 → G x = 2 →
      φ u = 1 → φ u' = 1 → φ x = 2 → False)
    (hend3 : t = 3 → ∀ w ∈ S, ∀ w' ∈ S, w ≠ w' → φ w = t → φ w' = t → False)
    (hend : ∀ y ∈ S, ∀ w ∈ S, ∀ w' ∈ S, w ≠ w' → G y < G w → G y < G w' →
      φ y = t - 1 → φ w = t → φ w' = t → False) : False := by
  obtain ⟨⟨u, hu, u', hu', huu, hGu, hGu'⟩, ⟨w, hw, w', hw', hww, hGw, hGw'⟩, hmid⟩ :=
    fibers (by omega) h
  push_cast at hGw hGw'
  by_cases hs : ∃ x ∈ S, G x = 2 ∧ φ x ≤ 2
  · obtain ⟨x, hx, hGx, hφx⟩ := hs
    have a1 := hmono u hu x hx (by omega)
    have a2 := hmono u' hu' x hx (by omega)
    have := hφ u hu; have := hφ u' hu'
    exact hstart u hu u' hu' x hx huu hGu hGu' hGx (by omega) (by omega) (by omega)
  push_neg at hs
  have claim : ∀ v : ℕ, ∀ x ∈ S, G x = (v : ℤ) + 2 → v + 3 ≤ t → v + 3 ≤ φ x := by
    intro v
    induction v with
    | zero => intro x hx hGx _; have := hs x hx (by simpa using hGx); omega
    | succ v ih =>
      intro x hx hGx hv
      obtain ⟨y, hy, hGy⟩ := hmid ((v : ℤ) + 2) (by omega) (by push_cast; omega)
      have := ih y hy hGy (by omega)
      have := hmono y hy x hx (by push_cast at hGx; omega)
      omega
  have ew := claim (t - 3) w hw (by push_cast [show 3 ≤ t from ht]; omega) (by omega)
  have ew' := claim (t - 3) w' hw' (by push_cast [show 3 ≤ t from ht]; omega) (by omega)
  have := hφ w hw; have := hφ w' hw'
  rcases Nat.lt_or_ge t 4 with h3 | h4
  · exact hend3 (by omega) w hw w' hw' hww (by omega) (by omega)
  · obtain ⟨y, hy, hGy⟩ := hmid ((t : ℤ) - 2) (by omega) (by push_cast; omega)
    have ey := claim (t - 4) y hy (by push_cast [show 4 ≤ t from h4]; omega) (by omega)
    have := hmono y hy w hw (by omega)
    exact hend y hy w hw w' hw' hww (by omega) (by omega) (by omega) (by omega) (by omega)

/-! ### Proposition 8: the grid -/

/-- The cell `(a, b)` belongs to the `t × t` grid without its four corners. -/
def inG (t a b : ℕ) : Prop :=
  1 ≤ a ∧ a ≤ t ∧ 1 ≤ b ∧ b ≤ t ∧ ¬((a = 1 ∨ a = t) ∧ (b = 1 ∨ b = t))

instance (t a b : ℕ) : Decidable (inG t a b) := by unfold inG; infer_instance

/-- The grid without its corners, `t^2 - 4` cells. -/
def gridF (t : ℕ) : Finset (ℕ × ℕ) :=
  (Icc 1 t ×ˢ Icc 1 t) \ {(1, 1), (1, t), (t, 1), (t, t)}

lemma mem_gridF {t : ℕ} {p : ℕ × ℕ} : p ∈ gridF t ↔ inG t p.1 p.2 := by
  rcases p with ⟨a, b⟩
  simp only [gridF, inG, mem_sdiff, mem_product, mem_Icc, mem_insert, mem_singleton,
    Prod.mk.injEq]
  constructor
  · rintro ⟨⟨⟨h1, h2⟩, h3, h4⟩, h5⟩
    refine ⟨h1, h2, h3, h4, ?_⟩
    rintro ⟨h6 | h6, h7 | h7⟩ <;> simp_all
  · rintro ⟨h1, h2, h3, h4, h5⟩
    refine ⟨⟨⟨h1, h2⟩, h3, h4⟩, ?_⟩
    rintro (⟨h6, h7⟩ | ⟨h6, h7⟩ | ⟨h6, h7⟩ | ⟨h6, h7⟩) <;> simp_all

lemma card_gridF {t : ℕ} (ht : 2 ≤ t) : (gridF t).card = t ^ 2 - 4 := by
  unfold gridF
  rw [card_sdiff_of_subset]
  · rw [card_product, Nat.card_Icc, card_insert_of_notMem, card_insert_of_notMem,
      card_insert_of_notMem, card_singleton]
    · have e : t + 1 - 1 = t := by omega
      rw [e, sq]
    · simp only [mem_singleton, Prod.mk.injEq]; omega
    · simp only [mem_insert, mem_singleton, Prod.mk.injEq]; omega
    · simp only [mem_insert, mem_singleton, Prod.mk.injEq]; omega
  · intro p hp
    simp only [mem_insert, mem_singleton] at hp
    simp only [mem_product, mem_Icc]
    rcases hp with rfl | rfl | rfl | rfl <;> simp <;> omega

/-- Ties on a line of slope `-1` (constant `a + b`) are ordered by `a`, except that the cells
with `a = 1, 2` and those with `a = t-1, t` are exchanged when both are present. For a cell
`(a, b)` of the grid the other cell of the line is present exactly under the conditions below:
`(2, b-1)` for `a = 1` always, `(1, b+1)` for `a = 2` iff `b ≤ t-2`, `(t, b-1)` for `a = t-1`
iff `b ≥ 3`, and `(t-1, b+1)` for `a = t` always. -/
def tb0 (t a b : ℕ) : ℕ :=
  if a = 1 then 2 else if a = 2 ∧ b + 2 ≤ t then 1 else
  if a = t - 1 ∧ 3 ≤ b then t else if a = t then t - 1 else a

/-- The same for the lines of slope `1` (constant `a - b`): the partner `(2, b+1)` of `(1, b)`
and `(t-1, b-1)` of `(t, b)` are always present, `(1, b-1)` of `(2, b)` iff `b ≥ 3`, and
`(t, b+1)` of `(t-1, b)` iff `b ≤ t-2`. -/
def tb1 (t a b : ℕ) : ℕ :=
  if a = 1 then 2 else if a = 2 ∧ 3 ≤ b then 1 else
  if a = t - 1 ∧ b + 2 ≤ t then t else if a = t then t - 1 else a

/-- The position in `π_2` (by `a + b`). -/
def P0 (t a b : ℕ) : ℕ := (a + b) * (t + 1) + tb0 t a b

/-- The position in `π_1` (by `a - b`). -/
def P1 (t a b : ℕ) : ℕ := (a + t - b) * (t + 1) + tb1 t a b

lemma lex_lt {C s s' r r' : ℕ} (hr : r < C) (hr' : r' < C) :
    s * C + r < s' * C + r' ↔ s < s' ∨ s = s' ∧ r < r' := by
  constructor
  · intro h
    rcases lt_trichotomy s s' with h1 | h1 | h1
    · exact Or.inl h1
    · subst h1; right; exact ⟨rfl, by omega⟩
    · exfalso
      have := Nat.mul_le_mul_right C (Nat.succ_le_of_lt h1)
      rw [Nat.succ_mul] at this
      omega
  · rintro (h1 | ⟨rfl, h1⟩)
    · have := Nat.mul_le_mul_right C (Nat.succ_le_of_lt h1)
      rw [Nat.succ_mul] at this
      omega
    · omega

lemma lex_eq {C s s' r r' : ℕ} (hr : r < C) (hr' : r' < C) (h : s * C + r = s' * C + r') :
    s = s' ∧ r = r' := by
  rcases lt_trichotomy s s' with h1 | h1 | h1
  · have := (lex_lt hr hr').mpr (Or.inl h1); omega
  · subst h1; exact ⟨rfl, by omega⟩
  · have := (lex_lt hr' hr).mpr (Or.inl h1); omega

lemma tb0_lt {t a b : ℕ} (ht : 3 ≤ t) (h : inG t a b) : tb0 t a b < t + 1 := by
  unfold tb0; unfold inG at h; split_ifs <;> omega

lemma tb1_lt {t a b : ℕ} (ht : 3 ≤ t) (h : inG t a b) : tb1 t a b < t + 1 := by
  unfold tb1; unfold inG at h; split_ifs <;> omega

lemma P0_lt {t a b a' b' : ℕ} (ht : 3 ≤ t) (h : inG t a b) (h' : inG t a' b') :
    P0 t a b < P0 t a' b' ↔ a + b < a' + b' ∨ a + b = a' + b' ∧ tb0 t a b < tb0 t a' b' :=
  lex_lt (tb0_lt ht h) (tb0_lt ht h')

lemma P1_lt {t a b a' b' : ℕ} (ht : 3 ≤ t) (h : inG t a b) (h' : inG t a' b') :
    P1 t a b < P1 t a' b' ↔
      a + t - b < a' + t - b' ∨ a + t - b = a' + t - b' ∧ tb1 t a b < tb1 t a' b' :=
  lex_lt (tb1_lt ht h) (tb1_lt ht h')

lemma P0_inj {t a b a' b' : ℕ} (ht : 3 ≤ t) (h : inG t a b) (h' : inG t a' b')
    (e : P0 t a b = P0 t a' b') : a = a' ∧ b = b' := by
  obtain ⟨e1, e2⟩ := lex_eq (tb0_lt ht h) (tb0_lt ht h') e
  unfold tb0 at e2; unfold inG at h h'
  split_ifs at e2 <;> omega

lemma P1_inj {t a b a' b' : ℕ} (ht : 3 ≤ t) (h : inG t a b) (h' : inG t a' b')
    (e : P1 t a b = P1 t a' b') : a = a' ∧ b = b' := by
  obtain ⟨e1, e2⟩ := lex_eq (tb1_lt ht h) (tb1_lt ht h') e
  unfold tb1 at e2; unfold inG at h h'
  split_ifs at e2 <;> omega

lemma tb0_adj {t a b a' b' : ℕ} (ht : 3 ≤ t) (h : inG t a b) (h' : inG t a' b')
    (ha : a' = a + 1) (hb : b = b' + 1) : tb0 t a' b' < tb0 t a b ↔ (a = 1 ∨ a = t - 1) := by
  subst ha hb; unfold tb0; unfold inG at h h'
  split_ifs <;> constructor <;> intro <;> omega

lemma tb1_adj {t a b a' b' : ℕ} (ht : 3 ≤ t) (h : inG t a b) (h' : inG t a' b')
    (ha : a' = a + 1) (hb : b' = b + 1) : tb1 t a' b' < tb1 t a b ↔ (a = 1 ∨ a = t - 1) := by
  subst ha hb; unfold tb1; unfold inG at h h'
  split_ifs <;> constructor <;> intro <;> omega

/-- In an increasing pair the later point has the larger `a`. -/
lemma inc_a {t a b a' b' : ℕ} (ht : 3 ≤ t) (h : inG t a b) (h' : inG t a' b')
    (hne : ¬(a = a' ∧ b = b')) (h0 : P0 t a b < P0 t a' b') (h1 : P1 t a b < P1 t a' b') :
    a < a' := by
  rw [P0_lt ht h h'] at h0; rw [P1_lt ht h h'] at h1
  unfold inG at h h'
  omega

/-- In a decreasing pair the later point (in `π_2`) has the larger `b`. -/
lemma dec_b {t a b a' b' : ℕ} (ht : 3 ≤ t) (h : inG t a b) (h' : inG t a' b')
    (hne : ¬(a = a' ∧ b = b')) (h0 : P0 t a b < P0 t a' b') (h1 : P1 t a' b' < P1 t a b) :
    b < b' := by
  rw [P0_lt ht h h'] at h0; rw [P1_lt ht h' h] at h1
  unfold inG at h h'
  omega

/-- An increasing pair in the rows `1, 2` or `t-1, t` lies in one column. -/
lemma inc_row {t a b a' b' : ℕ} (ht : 3 ≤ t) (h : inG t a b) (h' : inG t a' b')
    (ha : a' = a + 1) (ha1 : a = 1 ∨ a = t - 1)
    (h0 : P0 t a b < P0 t a' b') (h1 : P1 t a b < P1 t a' b') : b = b' := by
  rw [P0_lt ht h h'] at h0; rw [P1_lt ht h h'] at h1
  have hh := h; have hh' := h'
  unfold inG at hh hh'
  rcases (by omega : b' = b ∨ b' = b + 1 ∨ b = b' + 1) with e | e | e
  · exact e.symm
  · have := (tb1_adj ht h h' ha e).mpr ha1; omega
  · have := (tb0_adj ht h h' ha e).mpr ha1; omega

/-- A decreasing pair in two neighbouring columns `b, b+1`: the rows are equal, or they are
`1, 2` or `t-1, t`. -/
lemma dec_col {t a b a' b' : ℕ} (ht : 3 ≤ t) (h : inG t a b) (h' : inG t a' b')
    (hb : b' = b + 1) (h0 : P0 t a b < P0 t a' b') (h1 : P1 t a' b' < P1 t a b) :
    a = a' ∨ (a + a' = 3 ∧ a ≤ 2 ∧ a' ≤ 2) ∨ (a + a' = 2 * t - 1 ∧ t - 1 ≤ a ∧ t - 1 ≤ a') := by
  rw [P0_lt ht h h'] at h0; rw [P1_lt ht h' h] at h1
  have hh := h; have hh' := h'
  unfold inG at hh hh'
  rcases (by omega : a' = a ∨ a' = a + 1 ∨ a = a' + 1) with e | e | e
  · exact Or.inl e.symm
  · have := (tb1_adj ht h h' e hb).mp (by omega); omega
  · have := (tb0_adj ht h' h e (by omega)).mp (by omega); omega

/-- The points of the grid. -/
abbrev Pt (t : ℕ) := ↥(gridF t)

lemma pt_inG {t : ℕ} (p : Pt t) : inG t p.1.1 p.1.2 := mem_gridF.mp p.2

lemma pt_ext {t : ℕ} {p q : Pt t} (h1 : p.1.1 = q.1.1) (h2 : p.1.2 = q.1.2) : p = q :=
  Subtype.ext (Prod.ext h1 h2)

/-- The two caterpillars of Section 4: `π 0` orders by `a + b`, `π 1` by `a - b`. -/
def pg (t : ℕ) : Fin 2 → Pt t → ℕ :=
  fun i p => if i = 0 then P0 t p.1.1 p.1.2 else P1 t p.1.1 p.1.2

lemma pg0 {t : ℕ} (p : Pt t) : pg t 0 p = P0 t p.1.1 p.1.2 := by simp [pg]

lemma pg1 {t : ℕ} (p : Pt t) : pg t 1 p = P1 t p.1.1 p.1.2 := by simp [pg]

lemma pg_inj {t : ℕ} (ht : 3 ≤ t) (i : Fin 2) : Function.Injective (pg t i) := by
  intro p q e
  have hp := pt_inG p; have hq := pt_inG q
  by_cases hi : i = 0
  · subst hi; rw [pg0, pg0] at e
    obtain ⟨e1, e2⟩ := P0_inj ht hp hq e; exact pt_ext e1 e2
  · have hi1 : i = 1 := by omega
    subst hi1; rw [pg1, pg1] at e
    obtain ⟨e1, e2⟩ := P1_inj ht hp hq e; exact pt_ext e1 e2

/-- **Proposition 8 of AMR-2026-055 (Theorem 1, lower bound).** For `t ≥ 3` the two
caterpillars on the `t^2 - 4` cells of the `t × t` grid without its corners agree on no set of
`t + 1` cells. So `κ_2(m) > (m-1)^2 - 4` for `m ≥ 4`. -/
theorem prop8 (t : ℕ) (ht : 3 ≤ t) :
    Fintype.card (Pt t) = t ^ 2 - 4 ∧ (∀ i, Function.Injective (pg t i)) ∧
    ∀ S : Finset (Pt t), S.card = t + 1 → ¬ Agree (pg t) S := by
  refine ⟨by rw [Fintype.card_coe, card_gridF (by omega)], pg_inj ht, ?_⟩
  intro S hS hA
  obtain ⟨G0, hG0⟩ := grouped_of_agree (m := t + 1) (by omega) (pg_inj ht) hS hA
  -- make `π 0` increasing
  obtain ⟨G, hG, hinc0⟩ : ∃ G, Grouped (pg t) (t + 1) S G ∧
      ∀ a ∈ S, ∀ b ∈ S, G a < G b → pg t 0 a < pg t 0 b := by
    rcases hG0.2.2.2.2 0 with h | h
    · exact ⟨G0, hG0, h⟩
    · refine ⟨_, grouped_flip hG0, fun a ha b hb hab => h b hb a ha ?_⟩
      omega
  have hne : ∀ x y : Pt t, x ≠ y → ¬(x.1.1 = y.1.1 ∧ x.1.2 = y.1.2) :=
    fun x y hxy e => hxy (pt_ext e.1 e.2)
  rcases hG.2.2.2.2 1 with hinc1 | hdec1
  · -- increasing type: `a` increases from group to group
    have hmono : ∀ x ∈ S, ∀ y ∈ S, G x < G y → x.1.1 < y.1.1 := by
      intro x hx y hy h
      have hxy : x ≠ y := fun e => by rw [e] at h; exact lt_irrefl _ h
      have h0 := hinc0 x hx y hy h; have h1 := hinc1 x hx y hy h
      rw [pg0, pg0] at h0; rw [pg1, pg1] at h1
      exact inc_a ht (pt_inG x) (pt_inG y) (hne x y hxy) h0 h1
    refine core ht hG (fun x => x.1.1) hmono (fun x _ => ⟨(pt_inG x).1, (pt_inG x).2.1⟩)
      ?_ ?_ ?_
    · intro u hu u' hu' x hx huu hGu hGu' hGx e1 e2 e3
      have r : ∀ v ∈ S, G v = 1 → v.1.1 = 1 → v.1.2 = x.1.2 := by
        intro v hv hGv ev
        have h0 := hinc0 v hv x hx (by omega); have h1 := hinc1 v hv x hx (by omega)
        rw [pg0, pg0] at h0; rw [pg1, pg1] at h1
        exact inc_row ht (pt_inG v) (pt_inG x) (by omega) (Or.inl ev) h0 h1
      exact huu (pt_ext (by omega)
        ((r u hu hGu e1).trans (r u' hu' hGu' e2).symm))
    · intro h3 w _ w' _ hww e1 e2
      have := pt_inG w; have := pt_inG w'
      unfold inG at *
      exact hww (pt_ext (by omega) (by omega))
    · intro y hy w hw w' hw' hww hyw hyw' ey ew ew'
      have r : ∀ v ∈ S, G y < G v → v.1.1 = t → v.1.2 = y.1.2 := by
        intro v hv hGv ev
        have h0 := hinc0 y hy v hv hGv; have h1 := hinc1 y hy v hv hGv
        rw [pg0, pg0] at h0; rw [pg1, pg1] at h1
        exact (inc_row ht (pt_inG y) (pt_inG v) (by omega) (Or.inr ey) h0 h1).symm
      exact hww (pt_ext (by omega) ((r w hw hyw ew).trans (r w' hw' hyw' ew').symm))
  · -- decreasing type: `b` increases from group to group
    have hmono : ∀ x ∈ S, ∀ y ∈ S, G x < G y → x.1.2 < y.1.2 := by
      intro x hx y hy h
      have hxy : x ≠ y := fun e => by rw [e] at h; exact lt_irrefl _ h
      have h0 := hinc0 x hx y hy h; have h1 := hdec1 x hx y hy h
      rw [pg0, pg0] at h0; rw [pg1, pg1] at h1
      exact dec_b ht (pt_inG x) (pt_inG y) (hne x y hxy) h0 h1
    refine core ht hG (fun x => x.1.2) hmono
      (fun x _ => ⟨(pt_inG x).2.2.1, (pt_inG x).2.2.2.1⟩) ?_ ?_ ?_
    · intro u hu u' hu' x hx huu hGu hGu' hGx e1 e2 e3
      have r : ∀ v ∈ S, G v = 1 → v.1.2 = 1 →
          v.1.1 = x.1.1 ∨ (v.1.1 + x.1.1 = 3 ∧ v.1.1 ≤ 2 ∧ x.1.1 ≤ 2) ∨
            (v.1.1 + x.1.1 = 2 * t - 1 ∧ t - 1 ≤ v.1.1 ∧ t - 1 ≤ x.1.1) := by
        intro v hv hGv ev
        have h0 := hinc0 v hv x hx (by omega); have h1 := hdec1 v hv x hx (by omega)
        rw [pg0, pg0] at h0; rw [pg1, pg1] at h1
        exact dec_col ht (pt_inG v) (pt_inG x) (by omega) h0 h1
      have r1 := r u hu hGu e1; have r2 := r u' hu' hGu' e2
      have i1 := pt_inG u; have i2 := pt_inG u'; have i3 := pt_inG x
      unfold inG at i1 i2 i3
      exact huu (pt_ext (by omega) (by omega))
    · intro h3 w _ w' _ hww e1 e2
      have := pt_inG w; have := pt_inG w'
      unfold inG at *
      exact hww (pt_ext (by omega) (by omega))
    · intro y hy w hw w' hw' hww hyw hyw' ey ew ew'
      have r : ∀ v ∈ S, G y < G v → v.1.2 = t →
          y.1.1 = v.1.1 ∨ (y.1.1 + v.1.1 = 3 ∧ y.1.1 ≤ 2 ∧ v.1.1 ≤ 2) ∨
            (y.1.1 + v.1.1 = 2 * t - 1 ∧ t - 1 ≤ y.1.1 ∧ t - 1 ≤ v.1.1) := by
        intro v hv hGv ev
        have h0 := hinc0 y hy v hv hGv; have h1 := hdec1 y hy v hv hGv
        rw [pg0, pg0] at h0; rw [pg1, pg1] at h1
        exact dec_col ht (pt_inG y) (pt_inG v) (by omega) h0 h1
      have r1 := r w hw hyw ew; have r2 := r w' hw' hyw' ew'
      have i1 := pt_inG w; have i2 := pt_inG w'; have i3 := pt_inG y
      unfold inG at i1 i2 i3
      exact hww (pt_ext (by omega) (by omega))

/-! ### Theorem 3: adding a type by blocks -/

/-- The counting core of the proof of Theorem 3: block numbers `1, …, m-1` that increase from
group to group, where the blocks `1` and `m-1` have one point each. -/
lemma core_blocks {m : ℕ} (hm : 4 ≤ m) {S : Finset α} {G : α → ℤ} (h : Grouped π m S G)
    (β : α → ℕ) (hmono : ∀ x ∈ S, ∀ y ∈ S, G x < G y → β x < β y)
    (hβ : ∀ x ∈ S, 1 ≤ β x ∧ β x ≤ m - 1)
    (h1 : ∀ x ∈ S, ∀ y ∈ S, x ≠ y → β x = 1 → β y = 1 → False)
    (h2 : ∀ x ∈ S, ∀ y ∈ S, x ≠ y → β x = m - 1 → β y = m - 1 → False) : False := by
  obtain ⟨⟨u, hu, u', hu', huu, hGu, hGu'⟩, ⟨w, hw, w', hw', hww, hGw, hGw'⟩, hmid⟩ :=
    fibers hm h
  have hu2 : 2 ≤ β u ∨ 2 ≤ β u' := by
    have := hβ u hu; have := hβ u' hu'
    by_contra hc
    exact h1 u hu u' hu' huu (by omega) (by omega)
  have claim : ∀ v : ℕ, ∀ x ∈ S, G x = (v : ℤ) + 2 → v + 4 ≤ m → v + 3 ≤ β x := by
    intro v
    induction v with
    | zero =>
      intro x hx hGx _
      have := hmono u hu x hx (by simp at hGx; omega)
      have := hmono u' hu' x hx (by simp at hGx; omega)
      omega
    | succ v ih =>
      intro x hx hGx hv
      obtain ⟨y, hy, hGy⟩ := hmid ((v : ℤ) + 2) (by omega) (by push_cast at hGx ⊢; omega)
      have := ih y hy hGy (by omega)
      have := hmono y hy x hx (by push_cast at hGx; omega)
      omega
  have e1 := claim (m - 4) w hw (by push_cast [hm]; omega) (by omega)
  have e2 := claim (m - 4) w' hw' (by push_cast [hm]; omega) (by omega)
  have := hβ w hw; have := hβ w' hw'
  exact h2 w hw w' hw' hww (by omega) (by omega)

/-- The points of the new example: two single points (`inl false`, `inl true`) and `m - 3`
copies of the old points. -/
abbrev Blk (m : ℕ) (α : Type*) := Bool ⊕ (Fin (m - 3) × α)

/-- The block number: `1` and `m - 1` for the single points, `j + 2` for the copy `j`. -/
def bn (m : ℕ) : Blk m α → ℕ
  | Sum.inl false => 1
  | Sum.inl true => m - 1
  | Sum.inr p => p.1.val + 2

/-- The position inside a block. -/
def inn (π : Fin (K + 1) → α → ℕ) (l : Fin (K + 1)) : Blk m α → ℕ
  | Sum.inl _ => 0
  | Sum.inr p => π l p.2

/-- The new order `l` has the blocks in the order `1, …, m-1` for `l = 0` and for
`l = i + 1` with `ε i`, and in the reverse order otherwise. -/
def dir (ε : Fin K → Bool) (l : Fin (K + 1)) : Bool := Fin.cases true ε l

lemma dir_zero (ε : Fin K → Bool) : dir ε 0 = true := by simp [dir]

lemma dir_succ (ε : Fin K → Bool) (i : Fin K) : dir ε i.succ = ε i := by simp [dir]

/-- The position of the block of `z` in the new order `l`. -/
def bpos (m : ℕ) (ε : Fin K → Bool) (l : Fin (K + 1)) (z : Blk m α) : ℕ :=
  if dir ε l then bn m z else m - bn m z

/-- A bound for all old positions. -/
def Mb (π : Fin (K + 1) → α → ℕ) : ℕ := 1 + ∑ l, ∑ x, π l x

/-- The new orders. -/
def piB (m : ℕ) (π : Fin (K + 1) → α → ℕ) (ε : Fin K → Bool) : Fin (K + 1) → Blk m α → ℕ :=
  fun l z => bpos m ε l z * Mb π + inn π l z

lemma card_Blk (m : ℕ) : Fintype.card (Blk m α) = 2 + (m - 3) * Fintype.card α := by
  simp [Fintype.card_sum, Fintype.card_prod]

lemma inn_lt (π : Fin (K + 1) → α → ℕ) (l : Fin (K + 1)) (z : Blk m α) : inn π l z < Mb π := by
  rcases z with b | ⟨j, x⟩
  · simp [inn, Mb]
  · simp only [inn, Mb]
    have h1 : π l x ≤ ∑ x', π l x' :=
      single_le_sum (f := fun x' => π l x') (fun _ _ => Nat.zero_le _) (mem_univ x)
    have h2 : ∑ x', π l x' ≤ ∑ l', ∑ x', π l' x' :=
      single_le_sum (f := fun l' => ∑ x', π l' x') (fun _ _ => Nat.zero_le _) (mem_univ l)
    omega

lemma bn_range {m : ℕ} (hm : 4 ≤ m) (z : Blk m α) : 1 ≤ bn m z ∧ bn m z ≤ m - 1 := by
  rcases z with (_ | _) | ⟨j, x⟩
  · simp [bn]; omega
  · simp [bn]; omega
  · have := j.isLt; simp only [bn]; omega

lemma bn_one {m : ℕ} (hm : 4 ≤ m) {z : Blk m α} (h : bn m z = 1) : z = Sum.inl false := by
  rcases z with (_ | _) | ⟨j, x⟩
  · rfl
  · simp [bn] at h; omega
  · simp [bn] at h

lemma bn_top {m : ℕ} (hm : 4 ≤ m) {z : Blk m α} (h : bn m z = m - 1) : z = Sum.inl true := by
  rcases z with (_ | _) | ⟨j, x⟩
  · simp [bn] at h; omega
  · rfl
  · have := j.isLt; simp [bn] at h; omega

lemma bn_eq {m : ℕ} (hm : 4 ≤ m) {z z' : Blk m α} (h : bn m z = bn m z') :
    z = z' ∨ ∃ j x x', z = Sum.inr (j, x) ∧ z' = Sum.inr (j, x') := by
  rcases z with b | ⟨j, x⟩ <;> rcases z' with b' | ⟨j', x'⟩
  · left; cases b <;> cases b' <;> simp [bn] at h ⊢ <;> omega
  · have := j'.isLt; cases b <;> simp [bn] at h <;> omega
  · have := j.isLt; cases b' <;> simp [bn] at h <;> omega
  · simp only [bn] at h
    have hj : j = j' := Fin.ext (by omega)
    subst hj
    exact Or.inr ⟨j, x, x', rfl, rfl⟩

lemma piB_lt_same (π : Fin (K + 1) → α → ℕ) (ε : Fin K → Bool) (l : Fin (K + 1))
    (j : Fin (m - 3)) (x y : α) :
    piB m π ε l (Sum.inr (j, x)) < piB m π ε l (Sum.inr (j, y)) ↔ π l x < π l y := by
  show bpos m ε l (Sum.inr (j, x)) * Mb π + π l x < bpos m ε l (Sum.inr (j, y)) * Mb π + π l y ↔ _
  have : bpos m ε l (Sum.inr (j, x) : Blk m α) = bpos m ε l (Sum.inr (j, y) : Blk m α) := by
    simp [bpos, bn]
  rw [this]
  exact Nat.add_lt_add_iff_left

lemma piB_lt_diff {m : ℕ} (hm : 4 ≤ m) (π : Fin (K + 1) → α → ℕ) (ε : Fin K → Bool)
    (l : Fin (K + 1)) {z z' : Blk m α} (h : bn m z ≠ bn m z') :
    piB m π ε l z < piB m π ε l z' ↔ (if dir ε l then bn m z < bn m z' else bn m z' < bn m z) := by
  unfold piB
  rw [lex_lt (inn_lt π l z) (inn_lt π l z')]
  have r := bn_range hm z; have r' := bn_range hm z'
  unfold bpos
  split_ifs <;> constructor <;> intro <;> omega

lemma piB_inj {m : ℕ} (hm : 4 ≤ m) (π : Fin (K + 1) → α → ℕ) (hπ : ∀ i, Function.Injective (π i))
    (ε : Fin K → Bool) (l : Fin (K + 1)) : Function.Injective (piB m π ε l) := by
  intro z z' e
  obtain ⟨e1, e2⟩ := lex_eq (inn_lt π l z) (inn_lt π l z') e
  have hb : bn m z = bn m z' := by
    have := bn_range hm z; have := bn_range hm z'
    unfold bpos at e1; split_ifs at e1 <;> omega
  rcases bn_eq hm hb with h | ⟨j, x, x', rfl, rfl⟩
  · exact h
  · simp only [inn] at e2
    rw [hπ l e2]

lemma lt'_copy (π : Fin (K + 1) → α → ℕ) (ε δ : Fin K → Bool) (j : Fin (m - 3)) (x y : α) :
    lt' (piB m π ε) δ (Sum.inr (j, x)) (Sum.inr (j, y)) ↔ lt' π δ x y := by
  unfold lt'
  simp only [piB_lt_same]

lemma lt'_diff {m : ℕ} (hm : 4 ≤ m) {π : Fin (K + 1) → α → ℕ} {ε δ : Fin K → Bool}
    {z z' : Blk m α} (h : lt' (piB m π ε) δ z z') (hne : bn m z ≠ bn m z') :
    δ = ε ∧ bn m z < bn m z' := by
  obtain ⟨h0, hi⟩ := h
  rw [piB_lt_diff hm π ε 0 hne, dir_zero] at h0
  simp only [if_true] at h0
  refine ⟨funext fun i => ?_, h0⟩
  have hi' := hi i
  by_cases hδi : δ i = true
  · rw [if_pos hδi, piB_lt_diff hm π ε _ hne, dir_succ] at hi'
    cases hε : ε i
    · rw [hε] at hi'; simp at hi'; omega
    · rw [hδi]
  · rw [if_neg hδi, piB_lt_diff hm π ε _ (Ne.symm hne), dir_succ] at hi'
    cases hε : ε i
    · simp at hδi; rw [hδi]
    · rw [hε] at hi'; simp at hi'; omega

/-- **The step of Theorem 3.** If the old caterpillars have no `m`-configuration and no pair of
type `ε`, the new ones have no `m`-configuration, and every other type that did not occur still
does not occur. They have `(m-3) n + 2` points (`card_Blk`). -/
theorem block_step {m : ℕ} (hm : 4 ≤ m) (π : Fin (K + 1) → α → ℕ)
    (hπ : ∀ i, Function.Injective (π i)) (hno : ∀ S G, ¬ Grouped π m S G) (ε : Fin K → Bool)
    (hε : ∀ x y, ¬ lt' π ε x y) :
    (∀ i, Function.Injective (piB m π ε i)) ∧ (∀ S G, ¬ Grouped (piB m π ε) m S G) ∧
    (∀ δ, (∀ x y, ¬ lt' π δ x y) → δ ≠ ε → ∀ z z', ¬ lt' (piB m π ε) δ z z') := by
  refine ⟨piB_inj hm π hπ ε, ?_, ?_⟩
  swap
  · intro δ hδ hne z z' hl
    by_cases hb : bn m z = bn m z'
    · rcases bn_eq hm hb with h | ⟨j, x, x', rfl, rfl⟩
      · exact lt'_ne hl h
      · exact hδ x x' ((lt'_copy π ε δ j x x').mp hl)
    · exact hne (lt'_diff hm hl hb).1
  intro S' G0 hG0
  obtain ⟨G, hG, hinc0⟩ : ∃ G, Grouped (piB m π ε) m S' G ∧
      ∀ a ∈ S', ∀ b ∈ S', G a < G b → piB m π ε 0 a < piB m π ε 0 b := by
    rcases hG0.2.2.2.2 0 with h | h
    · exact ⟨G0, hG0, h⟩
    · refine ⟨_, grouped_flip hG0, fun a ha b hb hab => h b hb a ha ?_⟩
      omega
  obtain ⟨δ, hδ⟩ : ∃ δ : Fin K → Bool, ∀ i, δ i = true ↔
      ∀ a ∈ S', ∀ b ∈ S', G a < G b → piB m π ε i.succ a < piB m π ε i.succ b :=
    ⟨fun i => decide _, fun i => decide_eq_true_iff⟩
  have hlt : ∀ x ∈ S', ∀ y ∈ S', G x < G y → lt' (piB m π ε) δ x y := by
    intro x hx y hy h
    refine ⟨hinc0 x hx y hy h, fun i => ?_⟩
    by_cases hi : δ i = true
    · rw [if_pos hi]; exact (hδ i).mp hi x hx y hy h
    · rw [if_neg hi]
      rcases hG.2.2.2.2 i.succ with h' | h'
      · exact absurd ((hδ i).mpr h') hi
      · exact h' x hx y hy h
  by_cases hδε : δ = ε
  · subst hδε
    refine core_blocks hm hG (bn m) ?_ (fun x _ => bn_range hm x) ?_ ?_
    · intro x hx y hy h
      have hl := hlt x hx y hy h
      by_cases hb : bn m x = bn m y
      · exfalso
        rcases bn_eq hm hb with e | ⟨j, a, a', rfl, rfl⟩
        · rw [e] at h; exact lt_irrefl _ h
        · exact hε a a' ((lt'_copy π _ _ j a a').mp hl)
      · exact (lt'_diff hm hl hb).2
    · intro x _ y _ hxy e1 e2; exact hxy ((bn_one hm e1).trans (bn_one hm e2).symm)
    · intro x _ y _ hxy e1 e2; exact hxy ((bn_top hm e1).trans (bn_top hm e2).symm)
  · obtain ⟨⟨u, hu, u', hu', huu, hGu, hGu'⟩, ⟨w, hw, w', hw', -, hGw, -⟩, -⟩ := fibers hm hG
    have same : ∀ x ∈ S', ∀ y ∈ S', G x < G y → bn m x = bn m y := by
      intro x hx y hy h
      by_contra hne
      exact hδε (lt'_diff hm (hlt x hx y hy h) hne).1
    have hrg := hG.2.1
    have all : ∀ x ∈ S', bn m x = bn m u := by
      intro x hx
      have := hrg x hx
      rcases lt_or_eq_of_le this.1 with h | h
      · exact (same u hu x hx (by omega)).symm
      · rw [same x hx w hw (by omega), ← same u hu w hw (by omega)]
    rcases u with b | ⟨j, a0⟩
    · have e := all u' hu'
      cases b
      · exact huu (bn_one hm (by simpa [bn] using e)).symm
      · exact huu (bn_top hm (by simpa [bn] using e)).symm
    · set S := univ.filter (fun x => (Sum.inr (j, x) : Blk m α) ∈ S') with hS
      have memS : ∀ z ∈ S', ∃ x, z = Sum.inr (j, x) := by
        intro z hz
        rcases bn_eq hm (all z hz) with e | ⟨j', x, x', e1, e2⟩
        · exact ⟨a0, e⟩
        · simp only [Sum.inr.injEq, Prod.mk.injEq] at e2
          rw [e2.1]; exact ⟨x, e1⟩
      have hcardS : S.card = m := by
        rw [← hG.1]
        let emb : α ↪ Blk m α := ⟨fun x => Sum.inr (j, x), fun x y h => by simpa using h⟩
        have hmap : S.map emb = S' := by
          ext z
          simp only [mem_map, hS, mem_filter, mem_univ, true_and]
          constructor
          · rintro ⟨x, hx, rfl⟩; exact hx
          · intro hz; obtain ⟨x, rfl⟩ := memS z hz; exact ⟨x, hz, rfl⟩
        rw [← hmap, card_map]
      have hne' : ∀ {x y : α}, x ≠ y → (Sum.inr (j, x) : Blk m α) ≠ Sum.inr (j, y) := by
        intro x y h e; simp at e; exact h e
      have mS : ∀ {x}, x ∈ S → (Sum.inr (j, x) : Blk m α) ∈ S' := fun hx => (mem_filter.mp hx).2
      refine hno S (fun x => G (Sum.inr (j, x))) ⟨hcardS, fun x hx => hrg _ (mS hx), ?_, ?_, ?_⟩
      · intro x hx y hy hxy e
        exact hG.2.2.1 _ (mS hx) _ (mS hy) (hne' hxy) e
      · intro x hx y hy z hz hxy hyz hxz e1 e2
        exact hG.2.2.2.1 _ (mS hx) _ (mS hy) _ (mS hz) (hne' hxy) (hne' hyz) (hne' hxz) e1 e2
      · intro l
        rcases hG.2.2.2.2 l with h | h
        · exact Or.inl fun x hx y hy hxy =>
            (piB_lt_same π _ l j x y).mp (h _ (mS hx) _ (mS hy) hxy)
        · exact Or.inr fun x hx y hy hxy =>
            (piB_lt_same π _ l j y x).mp (h _ (mS hx) _ (mS hy) hxy)

/-! ### Theorem 3: the start and the induction -/

/-- The start of Theorem 3: the two orders of Section 4 as `π 0` (by `a + b`) and `π 1`
(by `a - b`), and `π l = π 0` for `l ≥ 2`. -/
def pb (t K : ℕ) : Fin (K + 1) → Pt t → ℕ := fun l => if l.val = 1 then pg t 1 else pg t 0

lemma pb_inj {t : ℕ} (ht : 3 ≤ t) (K : ℕ) (l : Fin (K + 1)) : Function.Injective (pb t K l) := by
  unfold pb; split_ifs
  · exact pg_inj ht 1
  · exact pg_inj ht 0

lemma pb_nogroup {t K : ℕ} (ht : 3 ≤ t) (hK : 1 ≤ K) :
    ∀ S G, ¬ Grouped (pb t K) (t + 1) S G := by
  intro S G h
  have h2 : Grouped (pg t) (t + 1) S G := by
    obtain ⟨hc, hr, hti, h3, hm⟩ := h
    refine ⟨hc, hr, hti, h3, fun l => ?_⟩
    by_cases hl : l = 0
    · subst hl
      have e : pb t K 0 = pg t 0 := by unfold pb; rw [if_neg (by simp)]
      rw [← e]; exact hm 0
    · have hl1 : l = 1 := Fin.ext (by
        have h1 := l.isLt; have h2 : l.val ≠ 0 := fun h => hl (Fin.ext h); show l.val = 1; omega)
      subst hl1
      have e : pb t K ⟨1, by omega⟩ = pg t 1 := by unfold pb; rw [if_pos rfl]
      rw [← e]; exact hm _
  exact (prop8 t ht).2.2 S h2.1 (agree_of_grouped h2)

lemma pb_missing {t K : ℕ} (ε : Fin K → Bool) (hε : ¬ ∀ i : Fin K, 1 ≤ i.val → ε i = true) :
    ∀ x y, ¬ lt' (pb t K) ε x y := by
  intro x y h
  push_neg at hε
  obtain ⟨i, hi, hεi⟩ := hε
  have h0 := h.1; have h1 := h.2 i
  rw [if_neg hεi] at h1
  have e1 : pb t K i.succ = pg t 0 := by unfold pb; rw [if_neg]; rw [Fin.val_succ]; omega
  have e0 : pb t K 0 = pg t 0 := by unfold pb; rw [if_neg (by simp)]
  rw [e1] at h1; rw [e0] at h0; omega

lemma card_M0 {K : ℕ} (hK : 1 ≤ K) :
    (univ.filter (fun ε : Fin K → Bool => ¬ ∀ i : Fin K, 1 ≤ i.val → ε i = true)).card
      = 2 ^ K - 2 := by
  have h := card_filter_add_card_filter_not (s := (univ : Finset (Fin K → Bool)))
    (fun ε => ∀ i : Fin K, 1 ≤ i.val → ε i = true)
  have hu : (univ : Finset (Fin K → Bool)).card = 2 ^ K := by simp [Fintype.card_fun]
  have hC : (univ.filter (fun ε : Fin K → Bool => ∀ i : Fin K, 1 ≤ i.val → ε i = true)).card
      = 2 := by
    let e : Bool → (Fin K → Bool) := fun b i => if i.val = 0 then b else true
    rw [card_eq_two]
    refine ⟨e true, e false, ?_, ?_⟩
    · intro h; have := congrFun h ⟨0, by omega⟩; simp [e] at this
    · ext ε
      simp only [mem_filter, mem_univ, true_and, mem_insert, mem_singleton]
      constructor
      · intro hε
        have key : ∀ b, ε ⟨0, by omega⟩ = b → ε = e b := by
          intro b hb
          funext i
          by_cases hi : i.val = 0
          · have : i = ⟨0, by omega⟩ := Fin.ext hi
            rw [this]; simp [e, hb]
          · simp only [e, if_neg hi]; exact hε i (by omega)
        cases h0 : ε ⟨0, by omega⟩
        · exact Or.inr (key false h0)
        · exact Or.inl (key true h0)
      · rintro (rfl | rfl) <;> intro i hi <;> simp [e] <;> omega
  omega

/-- `N_{2+r}` of Theorem 3: `N_2 = (m-3)(m+1)` and `N_{j+1} = (m-3) N_j + 2`. -/
def Nr (m : ℕ) : ℕ → ℕ
  | 0 => (m - 3) * (m + 1)
  | r + 1 => (m - 3) * Nr m r + 2

lemma induct (K m : ℕ) (hK : 1 ≤ K) (hm : 4 ≤ m) : ∀ r, r ≤ 2 ^ K - 2 →
    ∃ (β : Type) (_ : Fintype β) (_ : DecidableEq β) (π : Fin (K + 1) → β → ℕ)
      (M : Finset (Fin K → Bool)), (∀ i, Function.Injective (π i)) ∧
      Fintype.card β = Nr m r ∧ (∀ S G, ¬ Grouped π m S G) ∧ M.card + r = 2 ^ K - 2 ∧
      ∀ ε ∈ M, ∀ x y, ¬ lt' π ε x y := by
  obtain ⟨t, rfl⟩ : ∃ t, m = t + 1 := ⟨m - 1, by omega⟩
  intro r
  induction r with
  | zero =>
    intro _
    refine ⟨Pt t, inferInstance, inferInstance, pb t K,
      univ.filter (fun ε : Fin K → Bool => ¬ ∀ i : Fin K, 1 ≤ i.val → ε i = true),
      pb_inj (by omega) K, ?_, pb_nogroup (by omega) hK, ?_, ?_⟩
    · rw [(prop8 t (by omega)).1]
      simp only [Nr]
      obtain ⟨n, rfl⟩ : ∃ n, t = n + 3 := ⟨t - 3, by omega⟩
      rw [show n + 3 + 1 - 3 = n + 1 by omega, show n + 3 + 1 + 1 = n + 5 by omega]
      have : (n + 3) ^ 2 = (n + 1) * (n + 5) + 4 := by ring
      omega
    · rw [card_M0 hK]; omega
    · intro ε hε; exact pb_missing ε (mem_filter.mp hε).2
  | succ r ih =>
    intro hr
    obtain ⟨β, _, _, π, M, hπ, hcard, hno, hM, hmiss⟩ := ih (by omega)
    obtain ⟨ε, hεM⟩ : M.Nonempty := card_pos.mp (by omega)
    obtain ⟨hπ', hno', hmiss'⟩ := block_step (m := t + 1) (by omega) π hπ hno ε (hmiss ε hεM)
    refine ⟨Blk (t + 1) β, inferInstance, inferInstance, piB (t + 1) π ε, M.erase ε, hπ', ?_,
      hno', ?_, ?_⟩
    · rw [card_Blk, hcard]; simp only [Nr]; ring
    · rw [card_erase_of_mem hεM]; omega
    · intro δ hδ
      exact hmiss' δ (hmiss δ (mem_erase.mp hδ).2) (mem_erase.mp hδ).1

/-- **Theorem 3 of AMR-2026-055 (lower bound for `κ_k(m)`).** For `k = K + 1 ≥ 2` and `m ≥ 4`
there are `k` caterpillars on `N_{2^(k-1)}` leaves that agree on no set of `m` leaves, where
`N_2 = (m-3)(m+1)` and `N_{j+1} = (m-3) N_j + 2`; so `κ_k(m) > N_{2^(k-1)}`. -/
theorem theorem3 (K m : ℕ) (hK : 1 ≤ K) (hm : 4 ≤ m) :
    ∃ (β : Type) (_ : Fintype β) (_ : DecidableEq β) (π : Fin (K + 1) → β → ℕ),
      (∀ i, Function.Injective (π i)) ∧ Fintype.card β = Nr m (2 ^ K - 2) ∧
      ∀ S : Finset β, S.card = m → ¬ Agree π S := by
  obtain ⟨β, _, _, π, M, hπ, hcard, hno, -, -⟩ := induct K m hK hm (2 ^ K - 2) le_rfl
  refine ⟨β, inferInstance, inferInstance, π, hπ, hcard, fun S hS hA => ?_⟩
  obtain ⟨G, hG⟩ := grouped_of_agree hm hπ hS hA
  exact hno S G hG


end Caterpillars

namespace Caterpillars

lemma Nr4 : ∀ r, Nr 4 r = 5 + 2 * r
  | 0 => rfl
  | r + 1 => by simp only [Nr, Nr4 r]; omega

/-- The lower bound for `m = 4`: `k = K + 2` caterpillars on `2^k + 1` leaves that agree on no
four leaves. -/
theorem lower4 (K : ℕ) :
    ∃ (β : Type) (_ : Fintype β) (_ : DecidableEq β) (π : Fin (K + 2) → β → ℕ),
      (∀ i, Function.Injective (π i)) ∧ Fintype.card β = 2 ^ (K + 2) + 1 ∧
      ∀ S : Finset β, S.card = 4 → ¬ Agree π S := by
  obtain ⟨β, i1, i2, π, hπ, hcard, hno⟩ := theorem3 (K + 1) 4 (by omega) le_rfl
  refine ⟨β, i1, i2, π, hπ, ?_, hno⟩
  rw [hcard, Nr4]
  have : 2 ≤ 2 ^ (K + 1) := by
    calc 2 = 2 ^ 1 := by norm_num
      _ ≤ 2 ^ (K + 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
  rw [pow_succ 2 (K + 1)]
  omega

end Caterpillars

namespace OneCat

namespace P4

open Caterpillars in
/-- **The lower bound of Theorem 1 of AMR-2026-068.** `2^k + 2 ≤ P_k(4)` for all `k ≥ 2` (here
`k = K + 2`), with common agreement sets as defined in the note (`PKnumT`). -/
theorem P4_lower (K : ℕ) : 2 ^ (K + 2) + 2 ≤ PKnumT K 4 := by
  rw [PKnumT_eq_PKnum]
  refine le_csInf ⟨_, mem_PKset4 K⟩ (fun n hn => ?_)
  by_contra hlt
  obtain ⟨β, _, _, π, hπ, hcard, hno⟩ := lower4 K
  have hpos : 0 < Fintype.card β := by rw [hcard]; exact Nat.succ_pos _
  have hne : Nonempty β := Fintype.card_pos_iff.mp hpos
  set g := Function.invFun (π 0) with hgdef
  have hg : ∀ x, g (π 0 x) = x := Function.leftInverse_invFun (hπ 0)
  set g' := Function.invFun (π (Fin.last (K + 1))) with hg'def
  have hg' : ∀ x, g' (π (Fin.last (K + 1)) x) = x :=
    Function.leftInverse_invFun (hπ (Fin.last (K + 1)))
  set L' : Finset ℕ := univ.image (π (Fin.last (K + 1))) with hL'
  set h : ℕ → ℕ := fun y => π 0 (g' y) with hh
  have hL'ne : L'.Nonempty := univ_nonempty.image _
  obtain ⟨cw, cl, -⟩ := catS_props hL'ne
  have hinj : Set.InjOn h (catS L').leaves := by
    intro y hy y' hy' e
    rw [cl, coe_image] at hy hy'
    obtain ⟨x, -, rfl⟩ := hy
    obtain ⟨x', -, rfl⟩ := hy'
    simp only [hh, hg'] at e
    rw [hπ 0 e]
  set T := (catS L').map h with hT
  have hTl : T.leaves = univ.image (π 0) := by
    rw [hT, leaves_map, cl, hL', image_image]
    congr 1
    funext x
    simp [hh, hg']
  have hTw : T.WF := WF_map cw hinj
  have hTc : T.leaves.card = 2 ^ (K + 2) + 1 := by
    rw [hTl, card_image_of_injective _ (hπ 0), card_univ, hcard]
  set σ : Fin K → ℕ → ℕ := fun j y => π j.succ.castSucc (g y) with hσdef
  have hσ : ∀ j, Set.InjOn (σ j) T.leaves := by
    intro j y hy y' hy' e
    rw [hTl, coe_image] at hy hy'
    obtain ⟨x, -, rfl⟩ := hy
    obtain ⟨x', -, rfl⟩ := hy'
    simp only [hσdef, hg] at e
    rw [hπ _ e]
  obtain ⟨S, hS, hS4, hA⟩ := hn T hTw (by omega) σ hσ
  set S' : Finset β := univ.filter (fun x => π 0 x ∈ S) with hS'
  have hSS : S'.image (π 0) = S := by
    ext y
    simp only [hS', mem_image, mem_filter, mem_univ, true_and]
    constructor
    · rintro ⟨x, hx, rfl⟩; exact hx
    · intro hy
      have : y ∈ univ.image (π 0) := hTl ▸ hS hy
      obtain ⟨x, -, rfl⟩ := mem_image.mp this
      exact ⟨x, hy, rfl⟩
  have hS'4 : S'.card = 4 := by
    rw [← hS4, ← hSS, card_image_of_injective _ (hπ 0)]
  refine hno S' hS'4 (fun i j a ha b hb c hc d hd hab hac had hbc hbd hcd => ?_)
  have mS : ∀ {x}, x ∈ S' → π 0 x ∈ S := fun hx => (mem_filter.mp hx).2
  have ne : ∀ {x y}, x ≠ y → π 0 x ≠ π 0 y := fun hxy e => hxy (hπ 0 e)
  have mL : ∀ x, π (Fin.last (K + 1)) x ∈ (catS L').leaves := fun x => by
    rw [cl]; exact mem_image_of_mem _ (mem_univ x)
  have key : ∀ l, Q (π l) a b c d ↔ Q (π 0) a b c d := by
    intro l
    have h0 : Q (π 0) a b c d ↔ Qc (π 0 a) (π 0 b) (π 0 c) (π 0 d) := Iff.rfl
    induction l using Fin.lastCases with
    | last =>
      have e1 := hA.1 _ (mS ha) _ (mS hb) _ (mS hc) _ (mS hd) (ne hab) (ne hac) (ne had)
        (ne hbc) (ne hbd) (ne hcd)
      have e2 := Qt_map hinj (mL a) (mL b) (mL c) (mL d)
      have e3 := catS_qt hL'ne (cl ▸ mL a) (cl ▸ mL b) (cl ▸ mL c) (cl ▸ mL d)
        (fun e => hab (hπ _ e)) (fun e => hcd (hπ _ e))
      simp only [hh, hg'] at e2
      rw [h0, e1, hT, e2, e3]
      exact Iff.rfl
    | cast j =>
      induction j using Fin.cases with
      | zero => exact Iff.rfl
      | succ j =>
        have e1 := hA.2 j _ (mS ha) _ (mS hb) _ (mS hc) _ (mS hd) (ne hab) (ne hac) (ne had)
          (ne hbc) (ne hbd) (ne hcd)
        simp only [QcF, hσdef, hg] at e1
        rw [h0, e1]
        exact Iff.rfl
  exact (key i).trans (key j).symm

end P4

end OneCat


namespace OneCat

namespace P4

/-- **Theorem 1 of AMR-2026-068, both bounds.** `2^k + 2 ≤ P_k(4) ≤ 5 · 2^(k-2) + 1` for all
`k ≥ 2` (here `k = K + 2`), with common agreement sets as defined in the note (`PKnumT`). -/
theorem P4_bounds (K : ℕ) : 2 ^ (K + 2) + 2 ≤ PKnumT K 4 ∧ PKnumT K 4 ≤ 5 * 2 ^ K + 1 :=
  ⟨P4_lower K, P4_upper K⟩

end P4

end OneCat


/-!
# AMR-2026-068, Theorem 2: `P_k(m) ≥ x_q + 1` (added in version 3 of this file)

Here `q = 2^(k-2) = 2^K`, `x_1 = p_{m-1}` and `x_{j+1} = p_{m-3} x_j + 2` (`T2.xs`). The proof
follows Section 4 of the note.

* `T0` and `B1` are the trees of [1, Theorem 1] for `r = m - 4` and `r = m - 2`, with the leaves
  `0, …, p_{r+1} - 1` (`base_tree`).
* One level (`wT`): the rooted tree `((z, T0), z')` in which each leaf `c` of `T0` is replaced
  by a copy of the tree `B` of the inner levels. The leaves are numbers: `z = 0`, the leaf `y`
  of the copy at `c` is `1 + (c * N + y)`, and `z' = n0 * N + 1`, so that the order of `ℕ` is
  the lexicographic order with `z` as the coordinate `-1` and `z'` as the coordinate `n0`.
* The orders (`wS`): the coordinate in the direction of the type `e` of the level, the inner
  letter by the inner orders. A type is `e : Fin K → Bool`; the first caterpillar, the order of
  `ℕ`, has the direction "increasing" at every level, so the types are the vectors with first
  component `1` of the note.
* `gT`, `gS`, `gN`: the levels for a list of types, the innermost one being `B1` with the orders
  given by its type `b` (each order is the order of `ℕ` or its reversal).
* `g_props`: the tree is a binary tree with the leaves `0, …, x_j - 1`, the orders are injective,
  and two leaves `x < y` are ordered as in one of the types (`ltE`).
* `step`: one level of the induction in the claim, with the parts (1), (2), (3) and the count
  of the note; `claim`: the claim; `P4.T2_lower`: the theorem.
-/

namespace OneCat

namespace T2

open BT

variable {K : ℕ}

/-- One level: the leaf `0`, the copies `1 + (c * N + y)` of `B` at the leaves `c` of `T0`, and
the leaf `n0 * N + 1`, as the rooted tree `((0, T0[B]), n0 * N + 1)`. -/
def wT (T0 : BT) (n0 : ℕ) (B : BT) (N : ℕ) : BT :=
  node (node (leaf 0) ((prodT T0 B N).map (· + 1))) (leaf (n0 * N + 1))

/-- The orders of one level: lexicographic, the outer letter (the coordinate, with `0` as `-1`
and `n0 * N + 1` as `n0`) in the direction `e i`, the inner one by `σ i`. -/
def wS (n0 : ℕ) (σ : Fin K → ℕ → ℕ) (e : Fin K → Bool) (N : ℕ) : Fin K → ℕ → ℕ :=
  fun i z => if z = 0 then (if e i then 0 else n0 * N + 1)
    else if n0 * N + 1 ≤ z then (if e i then n0 * N + 1 else 0)
    else 1 + (flp (e i) n0 ((z - 1) / N) * N + σ i ((z - 1) % N))

/-- The number of leaves `x_j`. -/
def gN (n0 x1 : ℕ) : List (Fin K → Bool) → ℕ
  | [] => x1
  | _ :: l => n0 * gN n0 x1 l + 2

/-- The tree `B_j`, with the outer levels given by the list. -/
def gT (T0 B1 : BT) (n0 x1 : ℕ) : List (Fin K → Bool) → BT
  | [] => B1
  | _ :: l => wT T0 n0 (gT T0 B1 n0 x1 l) (gN n0 x1 l)

/-- The orders: the innermost level has the type `b`, the outer ones those of the list. -/
def gS (n0 x1 : ℕ) (b : Fin K → Bool) : List (Fin K → Bool) → Fin K → ℕ → ℕ
  | [] => fun i y => flp (b i) x1 y
  | e :: l => wS n0 (gS n0 x1 b l) e (gN n0 x1 l)

section W

variable {T0 B : BT} {n0 N : ℕ}

lemma wT_props (hT0 : T0.WF) (hT0l : T0.leaves = range n0) (hB : B.WF)
    (hBl : B.leaves = range N) (hN : 0 < N) :
    (wT T0 n0 B N).WF ∧ (wT T0 n0 B N).leaves = range (n0 * N + 2) := by
  have hP := prodT_WF hT0 hB hBl hN
  have hPl := prodT_leaves hT0l hBl hN
  have hinj : Set.InjOn (· + 1) (prodT T0 B N).leaves := fun u _ v _ h => by simpa using h
  have hml : ((prodT T0 B N).map (· + 1)).leaves = (range (n0 * N)).image (· + 1) := by
    rw [leaves_map, hPl]
  refine ⟨?_, ?_⟩
  · simp only [wT, WF_node, WF_leaf, true_and, leaves_node, leaves_leaf, hml]
    refine ⟨⟨WF_map hP hinj, ?_⟩, ?_⟩
    · rw [disjoint_singleton_left, mem_image]
      rintro ⟨y, -, h⟩; omega
    · rw [disjoint_singleton_right, mem_union, mem_singleton, mem_image]
      rintro (h | ⟨y, hy, h⟩)
      · omega
      · rw [mem_range] at hy; omega
  · ext z
    simp only [wT, leaves_node, leaves_leaf, hml, mem_union, mem_singleton, mem_image, mem_range]
    constructor
    · rintro ((rfl | ⟨y, hy, rfl⟩) | rfl) <;> omega
    · intro hz
      by_cases h0 : z = 0
      · exact Or.inl (Or.inl h0)
      · by_cases h1 : z = n0 * N + 1
        · exact Or.inr h1
        · exact Or.inl (Or.inr ⟨z - 1, by omega, by omega⟩)

/-- The values of the orders on the copies. -/
lemma wS_blk {σ : Fin K → ℕ → ℕ} {e : Fin K → Bool} (i : Fin K) {z : ℕ} (h0 : z ≠ 0)
    (h1 : z < n0 * N + 1) :
    wS n0 σ e N i z = 1 + (flp (e i) n0 ((z - 1) / N) * N + σ i ((z - 1) % N)) := by
  simp only [wS, h0, if_false, show ¬ n0 * N + 1 ≤ z by omega]

lemma wS_zero {σ : Fin K → ℕ → ℕ} {e : Fin K → Bool} (i : Fin K) :
    wS n0 σ e N i 0 = if e i then 0 else n0 * N + 1 := by
  simp [wS]

lemma wS_top {σ : Fin K → ℕ → ℕ} {e : Fin K → Bool} (i : Fin K) :
    wS n0 σ e N i (n0 * N + 1) = if e i then n0 * N + 1 else 0 := by
  simp [wS]

/-- A block value is below `n0 * N`. -/
lemma blk_bound {c r : ℕ} (hc : c < n0) (hr : r < N) : c * N + r < n0 * N := by
  have : (c + 1) * N ≤ n0 * N := Nat.mul_le_mul_right _ hc
  rw [add_mul, one_mul] at this; omega

lemma coord_lt {z : ℕ} (hN : 0 < N) (h0 : z ≠ 0) (h1 : z < n0 * N + 1) : (z - 1) / N < n0 :=
  (Nat.div_lt_iff_lt_mul hN).mpr (by omega)

lemma wS_blk_range {σ : Fin K → ℕ → ℕ} {e : Fin K → Bool} (hN : 0 < N)
    (hσ : ∀ i, ∀ y < N, σ i y < N) (i : Fin K) {z : ℕ} (h0 : z ≠ 0) (h1 : z < n0 * N + 1) :
    1 ≤ wS n0 σ e N i z ∧ wS n0 σ e N i z ≤ n0 * N := by
  rw [wS_blk i h0 h1]
  have := blk_bound (flp_lt (e i) (coord_lt hN h0 h1)) (hσ i _ (Nat.mod_lt (z - 1) hN))
  omega

lemma wS_props {σ : Fin K → ℕ → ℕ} (e : Fin K → Bool) (hN : 0 < N)
    (hσ : ∀ i, ∀ y < N, σ i y < N) (hinj : ∀ i, Set.InjOn (σ i) (range N)) :
    (∀ i, ∀ z < n0 * N + 2, wS n0 σ e N i z < n0 * N + 2) ∧
      ∀ i, Set.InjOn (wS n0 σ e N i) (range (n0 * N + 2)) := by
  refine ⟨fun i z hz => ?_, fun i z hz z' hz' h => ?_⟩
  · by_cases h0 : z = 0
    · subst h0; rw [wS_zero]; split_ifs <;> omega
    · by_cases h1 : z = n0 * N + 1
      · subst h1; rw [wS_top]; split_ifs <;> omega
      · have := wS_blk_range (n0 := n0) (e := e) hN hσ i h0 (by omega); omega
  · rw [coe_range, Set.mem_Iio] at hz hz'
    have key : ∀ {u v : ℕ}, u < n0 * N + 2 → v < n0 * N + 2 → u ≠ 0 → u ≠ n0 * N + 1 →
        wS n0 σ e N i u = wS n0 σ e N i v → v ≠ 0 ∧ v ≠ n0 * N + 1 := by
      intro u v hu hv hu0 hu1 h
      have := wS_blk_range (n0 := n0) (e := e) hN hσ i hu0 (by omega)
      refine ⟨fun hv0 => ?_, fun hv1 => ?_⟩
      · subst hv0; rw [wS_zero] at h; split_ifs at h <;> omega
      · subst hv1; rw [wS_top] at h; split_ifs at h <;> omega
    by_cases h0 : z = 0
    · subst h0
      by_cases h0' : z' = 0
      · exact h0'.symm
      · by_cases h1' : z' = n0 * N + 1
        · subst h1'; rw [wS_zero, wS_top] at h; split_ifs at h <;> omega
        · exact absurd rfl (key hz' hz h0' h1' h.symm).1
    · by_cases h1 : z = n0 * N + 1
      · subst h1
        by_cases h0' : z' = 0
        · subst h0'; rw [wS_zero, wS_top] at h; split_ifs at h <;> omega
        · by_cases h1' : z' = n0 * N + 1
          · exact h1'.symm
          · exact absurd rfl (key hz' hz h0' h1' h.symm).2
      · obtain ⟨h0', h1'⟩ := key hz hz' h0 h1 h
        rw [wS_blk i h0 (by omega), wS_blk i h0' (by omega)] at h
        have hc := coord_lt (n0 := n0) hN h0 (show z < n0 * N + 1 by omega)
        have hc' := coord_lt (n0 := n0) hN h0' (show z' < n0 * N + 1 by omega)
        have hr := hσ i _ (Nat.mod_lt (z - 1) hN)
        have hr' := hσ i _ (Nat.mod_lt (z' - 1) hN)
        have h2 : flp (e i) n0 ((z - 1) / N) * N + σ i ((z - 1) % N) =
            flp (e i) n0 ((z' - 1) / N) * N + σ i ((z' - 1) % N) := by omega
        have e1 := congrArg (· / N) h2
        have e2 := congrArg (· % N) h2
        simp only [blk_div hr, blk_div hr'] at e1
        simp only [blk_mod hr, blk_mod hr'] at e2
        have ec : (z - 1) / N = (z' - 1) / N := by
          have a := flp_lt_iff (e i) hc hc'
          have b := flp_lt_iff (e i) hc' hc
          rw [e1] at a b
          simp only [lt_irrefl, false_iff] at a b
          split_ifs at a b <;> omega
        have er : (z - 1) % N = (z' - 1) % N :=
          hinj i (by rw [coe_range, Set.mem_Iio]; exact Nat.mod_lt _ hN)
            (by rw [coe_range, Set.mem_Iio]; exact Nat.mod_lt _ hN) e2
        have := Nat.div_add_mod' (z - 1) N
        have := Nat.div_add_mod' (z' - 1) N
        rw [ec, er] at *
        omega

/-- The types of the pairs: those of the inner level, and the new type `e`. -/
lemma wS_typ {σ : Fin K → ℕ → ℕ} (e : Fin K → Bool) {U : List (Fin K → Bool)} (hN : 0 < N)
    (hσ : ∀ i, ∀ y < N, σ i y < N)
    (htyp : ∀ x < N, ∀ y < N, x < y → ∃ ε ∈ U, ltE σ ε x y) :
    ∀ x < n0 * N + 2, ∀ y < n0 * N + 2, x < y → ∃ ε ∈ e :: U, ltE (wS n0 σ e N) ε x y := by
  intro x hx y hy hxy
  by_cases hx0 : x = 0
  · subst hx0
    refine ⟨e, List.mem_cons_self, hxy, fun i => ?_⟩
    rw [wS_zero]
    by_cases hy1 : y = n0 * N + 1
    · subst hy1; rw [wS_top]; split_ifs <;> omega
    · have := wS_blk_range (e := e) hN hσ i (by omega) (show y < n0 * N + 1 by omega)
      split_ifs <;> omega
  · have hxr := fun i => wS_blk_range (e := e) hN hσ (n0 := n0) i hx0 (show x < n0 * N + 1 by omega)
    by_cases hy1 : y = n0 * N + 1
    · subst hy1
      refine ⟨e, List.mem_cons_self, hxy, fun i => ?_⟩
      rw [wS_top]; have := hxr i; split_ifs <;> omega
    · have hc := coord_lt (n0 := n0) hN hx0 (show x < n0 * N + 1 by omega)
      have hc' := coord_lt (n0 := n0) hN (show y ≠ 0 by omega) (show y < n0 * N + 1 by omega)
      have hlt := (lt_iff_blk hN (x - 1) (y - 1)).mp (by omega)
      rcases hlt with hlt | ⟨heq, hlt⟩
      · refine ⟨e, List.mem_cons_self, hxy, fun i => ?_⟩
        rw [wS_blk i hx0 (by omega), wS_blk i (by omega) (by omega)]
        have hr := hσ i _ (Nat.mod_lt (x - 1) hN)
        have hr' := hσ i _ (Nat.mod_lt (y - 1) hN)
        have a := flp_lt_iff (e i) hc hc'
        have b := flp_lt_iff (e i) hc' hc
        split_ifs at a b ⊢ with he
        · have := (blk_lt hr hr').mpr (Or.inl (a.mpr hlt)); omega
        · have := (blk_lt hr' hr).mpr (Or.inl (b.mpr hlt)); omega
      · obtain ⟨ε, hε, -, hl⟩ := htyp _ (Nat.mod_lt _ hN) _ (Nat.mod_lt _ hN) hlt
        refine ⟨ε, List.mem_cons_of_mem _ hε, hxy, fun i => ?_⟩
        rw [wS_blk i hx0 (by omega), wS_blk i (by omega) (by omega), heq]
        have hr := hσ i _ (Nat.mod_lt (x - 1) hN)
        have hr' := hσ i _ (Nat.mod_lt (y - 1) hN)
        have := hl i
        split_ifs at this ⊢
        · have := (blk_lt (a := flp (e i) n0 ((y - 1) / N)) (b := flp (e i) n0 ((y - 1) / N)) hr hr').mpr (Or.inr ⟨rfl, this⟩); omega
        · have := (blk_lt (a := flp (e i) n0 ((y - 1) / N)) (b := flp (e i) n0 ((y - 1) / N)) hr' hr).mpr (Or.inr ⟨rfl, this⟩); omega

end W

/-- The construction over a list of levels: the tree, its leaves, the orders and the types. -/
theorem g_props {T0 B1 : BT} {n0 x1 : ℕ} (hT0 : T0.WF) (hT0l : T0.leaves = range n0)
    (hB1 : B1.WF) (hB1l : B1.leaves = range x1) (hx1 : 0 < x1) (b : Fin K → Bool) :
    ∀ l : List (Fin K → Bool),
      (gT T0 B1 n0 x1 l).WF ∧ (gT T0 B1 n0 x1 l).leaves = range (gN n0 x1 l) ∧
      0 < gN n0 x1 l ∧ (∀ i, ∀ y < gN n0 x1 l, gS n0 x1 b l i y < gN n0 x1 l) ∧
      (∀ i, Set.InjOn (gS n0 x1 b l i) (range (gN n0 x1 l))) ∧
      ∀ x < gN n0 x1 l, ∀ y < gN n0 x1 l, x < y → ∃ ε ∈ l ++ [b], ltE (gS n0 x1 b l) ε x y
  | [] => by
    refine ⟨hB1, hB1l, hx1, fun i y hy => flp_lt _ hy, fun i u hu v hv h => ?_,
      fun x hx y hy hxy => ⟨b, by simp, hxy, fun i => ?_⟩⟩
    · rw [coe_range, Set.mem_Iio] at hu hv
      simp only [gS, gN] at h hu hv
      have a := flp_lt_iff (b i) hu hv
      have c := flp_lt_iff (b i) hv hu
      rw [h] at a c
      simp only [lt_irrefl, false_iff] at a c
      split_ifs at a c <;> omega
    · simp only [gS, gN] at hx hy ⊢
      have a := flp_lt_iff (b i) hx hy
      have c := flp_lt_iff (b i) hy hx
      split_ifs at a c ⊢
      · exact a.mpr hxy
      · exact c.mpr hxy
  | e :: l => by
    obtain ⟨hw, hl, hp, hσ, hinj, htyp⟩ := g_props hT0 hT0l hB1 hB1l hx1 b l
    obtain ⟨hw', hl'⟩ := wT_props hT0 hT0l hw hl hp
    obtain ⟨hσ', hinj'⟩ := wS_props (n0 := n0) e hp hσ hinj
    refine ⟨hw', hl', by simp only [gN]; omega, hσ', hinj', ?_⟩
    have := wS_typ (n0 := n0) e hp hσ htyp
    simpa only [gS, gN, List.cons_append] using this

/-- The trees of [1, Theorem 1] with the leaves `0, …, p_{r+1} - 1`. -/
lemma base_tree (r : ℕ) : ∃ T : BT, T.WF ∧ T.leaves = range (pell (r + 1)) ∧
    ∀ S ⊆ T.leaves, AgS T S → S.card ≤ r + 1 := by
  obtain ⟨T, w, c, s⟩ := lower_bound r
  refine ⟨T.map (ren T 0), WF_map w (ren_strictMonoOn T 0).injOn, ?_,
    small_map (ren_strictMonoOn T 0) s⟩
  rw [ren_leaves, c, zero_add, range_eq_Ico]

/-- `x_j` of Theorem 2: `x_1 = p_{m-1}`, `x_{j+1} = p_{m-3} x_j + 2` (and `x_0 = 0`). -/
def xs (m : ℕ) : ℕ → ℕ
  | 0 => 0
  | 1 => pell (m - 1)
  | j + 2 => pell (m - 3) * xs m (j + 1) + 2

lemma gN_eq (m : ℕ) : ∀ l : List (Fin K → Bool),
    gN (pell (m - 3)) (pell (m - 1)) l = xs m (l.length + 1)
  | [] => rfl
  | _ :: l => by simp only [gN, gN_eq m l, List.length_cons, xs]

end T2

end OneCat

namespace OneCat

namespace T2

open BT

variable {K : ℕ}

/-! ### The tree of one level as copies -/

lemma map_map' (f g : ℕ → ℕ) : ∀ T : BT, (T.map f).map g = T.map (fun y => g (f y))
  | leaf _ => rfl
  | node l r => by simp only [BT.map, map_map' f g l, map_map' f g r]

lemma map_bind' (f : ℕ → BT) (g : ℕ → ℕ) :
    ∀ T : BT, (T.bind f).map g = T.bind (fun c => (f c).map g)
  | leaf _ => rfl
  | node l r => by simp only [BT.bind, BT.map, map_bind' f g l, map_bind' f g r]

/-- The copy of `B` at the coordinate `c`. -/
def cp (B : BT) (N c : ℕ) : BT := B.map (fun y => c * N + y + 1)

lemma sub_bind (f : ℕ → BT) {c : ℕ} : ∀ {T : BT}, c ∈ T.leaves → Sub (f c) (T.bind f)
  | leaf a, h => by
    rw [leaves_leaf, mem_singleton] at h
    subst h; exact Sub.refl _
  | node l r, h => by
    rw [leaves_node, mem_union] at h
    show Sub (f c) (node (l.bind f) (r.bind f))
    rcases h with h | h
    · exact Sub.left _ (sub_bind f h)
    · exact Sub.right _ (sub_bind f h)

/-- The coordinate, shifted by one: `0` for the leaf `0`, `c + 1` on the copy at `c`, and
`n0 + 1` for the last leaf. -/
def cd (n0 N z : ℕ) : ℕ := if z = 0 then 0 else if n0 * N + 1 ≤ z then n0 + 1 else (z - 1) / N + 1

section C

variable {T0 B : BT} {n0 N : ℕ} {σ : Fin K → ℕ → ℕ} {e : Fin K → Bool}

lemma wT_eq : wT T0 n0 B N = node (node (leaf 0) (T0.bind (cp B N))) (leaf (n0 * N + 1)) := by
  simp only [wT, prodT, map_bind', map_map']
  rfl

lemma mem_cp (hBl : B.leaves = range N) (hN : 0 < N) (c a : ℕ) :
    a ∈ (cp B N c).leaves ↔ a ≠ 0 ∧ (a - 1) / N = c := by
  rw [cp, leaves_map, mem_image]
  constructor
  · rintro ⟨y, hy, rfl⟩
    rw [hBl, mem_range] at hy
    refine ⟨by omega, ?_⟩
    rw [show c * N + y + 1 - 1 = c * N + y by omega]
    exact blk_div hy
  · rintro ⟨h0, h⟩
    refine ⟨(a - 1) % N, by rw [hBl, mem_range]; exact Nat.mod_lt _ hN, ?_⟩
    have := Nat.div_add_mod' (a - 1) N
    rw [h] at this
    omega

lemma sub_cp {c : ℕ} (hc : c ∈ T0.leaves) : Sub (cp B N c) (wT T0 n0 B N) := by
  rw [wT_eq]; exact Sub.left _ (Sub.right _ (sub_bind _ hc))

lemma trip_wT {a b c : ℕ} (ha0 : a ≠ 0) (hat : a ≠ n0 * N + 1) (hc0 : c ≠ 0)
    (hct : c ≠ n0 * N + 1) :
    (wT T0 n0 B N).trip a b c ↔ (T0.bind (cp B N)).trip a b c := by
  rw [wT_eq]
  simp [trip_node, ha0, hat, hc0, hct]

lemma cd_blk {z : ℕ} (h0 : z ≠ 0) (ht : z < n0 * N + 1) : cd n0 N z = (z - 1) / N + 1 := by
  simp only [cd, h0, if_false, show ¬ n0 * N + 1 ≤ z by omega]

lemma cd_zero : cd n0 N 0 = 0 := by simp [cd]

lemma cd_top : cd n0 N (n0 * N + 1) = n0 + 1 := by simp [cd]

lemma cd_le (hN : 0 < N) {x : ℕ} (hx : x < n0 * N + 2) : cd n0 N x ≤ n0 + 1 := by
  unfold cd
  split_ifs with h1 h2
  · omega
  · omega
  · have := coord_lt (n0 := n0) hN h1 (show x < n0 * N + 1 by omega); omega

/-- The natural order is lexicographic. -/
lemma lt_of_cd (hN : 0 < N) {x y : ℕ} (hx : x < n0 * N + 2) (hy : y < n0 * N + 2)
    (h : cd n0 N x < cd n0 N y) : x < y := by
  by_cases hx0 : x = 0
  · subst hx0
    by_contra hc
    have : y = 0 := by omega
    subst this; exact lt_irrefl _ h
  by_cases hxt : n0 * N + 1 ≤ x
  · have := cd_le (n0 := n0) hN hy
    rw [show cd n0 N x = n0 + 1 by simp [cd, hx0, hxt]] at h; omega
  by_cases hy0 : y = 0
  · subst hy0; rw [cd_zero] at h; omega
  by_cases hyt : n0 * N + 1 ≤ y
  · omega
  rw [cd_blk hx0 (by omega), cd_blk hy0 (by omega)] at h
  by_contra hc
  have := Nat.div_le_div_right (c := N) (show y - 1 ≤ x - 1 by omega)
  omega

/-- Leaves with different coordinates have the new type `e`. -/
lemma wS_cross (hN : 0 < N) (hσ : ∀ i, ∀ y < N, σ i y < N) {x y : ℕ} (hx : x < n0 * N + 2)
    (hy : y < n0 * N + 2) (h : cd n0 N x < cd n0 N y) : ltE (wS n0 σ e N) e x y := by
  have hxy := lt_of_cd hN hx hy h
  refine ⟨hxy, fun i => ?_⟩
  have hyle := cd_le (n0 := n0) hN hy
  by_cases hx0 : x = 0
  · subst hx0
    rw [wS_zero]
    by_cases hy1 : y = n0 * N + 1
    · subst hy1; rw [wS_top]; split_ifs <;> omega
    · have := wS_blk_range (n0 := n0) (e := e) hN hσ i (by omega) (show y < n0 * N + 1 by omega)
      split_ifs <;> omega
  · have hxt : x < n0 * N + 1 := by
      by_contra hc
      have : x = n0 * N + 1 := by omega
      subst this; rw [cd_top] at h; omega
    have hxr := wS_blk_range (e := e) hN hσ (n0 := n0) i hx0 hxt
    by_cases hy1 : y = n0 * N + 1
    · subst hy1
      rw [wS_top]; split_ifs <;> omega
    · have hy0 : y ≠ 0 := by omega
      have hyt : y < n0 * N + 1 := by omega
      rw [cd_blk hx0 hxt, cd_blk hy0 hyt] at h
      have hc := coord_lt (n0 := n0) hN hx0 hxt
      have hc' := coord_lt (n0 := n0) hN hy0 hyt
      rw [wS_blk i hx0 hxt, wS_blk i hy0 hyt]
      have hr := hσ i _ (Nat.mod_lt (x - 1) hN)
      have hr' := hσ i _ (Nat.mod_lt (y - 1) hN)
      have a := flp_lt_iff (e i) hc hc'
      have b := flp_lt_iff (e i) hc' hc
      have hlt : (x - 1) / N < (y - 1) / N := by omega
      split_ifs at a b ⊢ with he
      · have := (blk_lt hr hr').mpr (Or.inl (a.mpr hlt)); omega
      · have := (blk_lt hr' hr).mpr (Or.inl (b.mpr hlt)); omega

/-- On one copy the orders are those of the copy. -/
lemma wS_same {x y : ℕ} (hx0 : x ≠ 0) (hxt : x < n0 * N + 1) (hy0 : y ≠ 0)
    (hyt : y < n0 * N + 1) (hc : (x - 1) / N = (y - 1) / N) (i : Fin K) :
    wS n0 σ e N i x < wS n0 σ e N i y ↔ σ i ((x - 1) % N) < σ i ((y - 1) % N) := by
  rw [wS_blk i hx0 hxt, wS_blk i hy0 hyt, hc]; omega

lemma Qc_mono {g : ℕ → ℕ} {s : Set ℕ} (hg : StrictMonoOn g s) {a b c d : ℕ} (ha : a ∈ s)
    (hb : b ∈ s) (hc : c ∈ s) (hd : d ∈ s) :
    Qc (g a) (g b) (g c) (g d) ↔ Qc a b c d := by
  unfold Qc
  rw [hg.lt_iff_lt ha hc, hg.lt_iff_lt ha hd, hg.lt_iff_lt hb hc, hg.lt_iff_lt hb hd,
    hg.lt_iff_lt hc ha, hg.lt_iff_lt hc hb, hg.lt_iff_lt hd ha, hg.lt_iff_lt hd hb]

end C

/-! ### One step of the claim -/

theorem step {T0 B : BT} {n0 N m : ℕ} {σ : Fin K → ℕ → ℕ} {e : Fin K → Bool} (hm : 4 ≤ m)
    (hT0 : T0.WF) (hT0l : T0.leaves = range n0)
    (hT0s : ∀ S ⊆ T0.leaves, AgS T0 S → S.card ≤ m - 3)
    (hB : B.WF) (hBl : B.leaves = range N) (hN : 0 < N)
    (hσ : ∀ i, ∀ y < N, σ i y < N) {U : List (Fin K → Bool)}
    (htyp : ∀ x < N, ∀ y < N, x < y → ∃ ε ∈ U, ltE σ ε x y) (he : e ∉ U)
    (ih : ∀ Y ⊆ B.leaves, AgreeAll B σ Y → Y.card ≤ m - 1) :
    ∀ Y ⊆ (wT T0 n0 B N).leaves, AgreeAll (wT T0 n0 B N) (wS n0 σ e N) Y →
      Y.card ≤ m - 1 := by
  intro Y hY hA
  rcases Y.eq_empty_or_nonempty with rfl | hne
  · simp
  obtain ⟨hW, hWl⟩ := wT_props hT0 hT0l hB hBl hN
  have hYr : ∀ y ∈ Y, y < n0 * N + 2 := fun y hy => by
    have := hY hy; rwa [hWl, mem_range] at this
  have mcp := mem_cp hBl hN
  have htop : ∀ x a, a ∈ (cp B N x).leaves → (fun z => (z - 1) / N) a = x :=
    fun x a h => ((mcp x a).mp h).2
  by_cases hone : ∃ c, ∀ y ∈ Y, y ≠ 0 ∧ y < n0 * N + 1 ∧ (y - 1) / N = c
  · -- all leaves in one copy: the induction hypothesis
    obtain ⟨c, hc⟩ := hone
    obtain ⟨y0, hy0⟩ := hne
    have hcn : c < n0 := (hc y0 hy0).2.2 ▸ coord_lt hN (hc y0 hy0).1 (hc y0 hy0).2.1
    have hc0 : c ∈ T0.leaves := by rw [hT0l, mem_range]; exact hcn
    set g : ℕ → ℕ := fun r => c * N + r + 1 with hg
    set h : ℕ → ℕ := fun z => (z - 1) % N with hh
    have hgh : ∀ y ∈ Y, g (h y) = y := fun y hy => by
      obtain ⟨h0, -, h1⟩ := hc y hy
      have := Nat.div_add_mod' (y - 1) N
      rw [h1] at this
      simp only [hg, hh]; omega
    have hgm : StrictMono g := fun a b hab => by simp only [hg]; omega
    set Y' := Y.image h with hY'
    have hYY : Y'.image g = Y := by
      ext y
      simp only [hY', mem_image]
      constructor
      · rintro ⟨_, ⟨x, hx, rfl⟩, rfl⟩; rw [hgh x hx]; exact hx
      · intro hy; exact ⟨h y, ⟨y, hy, rfl⟩, hgh y hy⟩
    have hcard : Y.card = Y'.card := by
      have := card_image_of_injective Y' hgm.injective
      rwa [hYY] at this
    have hY'N : ∀ a ∈ Y', a < N := fun a ha => by
      obtain ⟨y, -, rfl⟩ := mem_image.mp ha; exact Nat.mod_lt _ hN
    have hgY : ∀ a ∈ Y', g a ∈ Y := fun a ha => hYY ▸ mem_image_of_mem g ha
    have hgcp : ∀ a, a < N → g a ∈ (cp B N c).leaves := fun a ha => by
      rw [cp, leaves_map, hBl]; exact mem_image_of_mem _ (mem_range.mpr ha)
    have hsub : Sub (cp B N c) (wT T0 n0 B N) := sub_cp hc0
    have hinjg : Set.InjOn g B.leaves := hgm.injective.injOn
    have ctrip : ∀ a ∈ Y', ∀ b ∈ Y', ∀ d ∈ Y',
        (wT T0 n0 B N).trip (g a) (g b) (g d) ↔ B.trip a b d := by
      intro a ha b hb d hd
      rw [hsub.trip_iff hW (hgcp a (hY'N a ha)) (hgcp b (hY'N b hb)) (hgcp d (hY'N d hd))]
      have mB : ∀ x ∈ Y', x ∈ B.leaves := fun x hx => by rw [hBl, mem_range]; exact hY'N x hx
      exact trip_map hinjg (mB a ha) (mB b hb) (mB d hd)
    have hwS : ∀ i, ∀ a ∈ Y', wS n0 σ e N i (g a) = 1 + (flp (e i) n0 c * N + σ i a) := by
      intro i a ha
      have ha' := hY'N a ha
      have hb := blk_bound (n0 := n0) hcn ha'
      rw [wS_blk i (by simp only [hg]; omega) (by simp only [hg]; omega)]
      have e1 : g a - 1 = c * N + a := by simp only [hg]; omega
      rw [e1, blk_div ha', blk_mod ha']
    have hY'B : Y' ⊆ B.leaves := fun a ha => by rw [hBl, mem_range]; exact hY'N a ha
    have := ih Y' hY'B ⟨fun a ha b hb x hx w hw hab hax haw hbx hbw hxw => ?_,
      fun i a ha b hb x hx w hw hab hax haw hbx hbw hxw => ?_⟩
    · omega
    · have q := hA.1 _ (hgY a ha) _ (hgY b hb) _ (hgY x hx) _ (hgY w hw)
        (hgm.injective.ne hab) (hgm.injective.ne hax) (hgm.injective.ne haw)
        (hgm.injective.ne hbx) (hgm.injective.ne hbw) (hgm.injective.ne hxw)
      rw [Qc_mono (hgm.strictMonoOn Set.univ) trivial trivial trivial trivial] at q
      rw [q]
      unfold Qt
      rw [ctrip a ha b hb x hx, ctrip a ha b hb w hw, ctrip x hx w hw a ha, ctrip x hx w hw b hb]
    · have q := hA.2 i _ (hgY a ha) _ (hgY b hb) _ (hgY x hx) _ (hgY w hw)
        (hgm.injective.ne hab) (hgm.injective.ne hax) (hgm.injective.ne haw)
        (hgm.injective.ne hbx) (hgm.injective.ne hbw) (hgm.injective.ne hxw)
      rw [Qc_mono (hgm.strictMonoOn Set.univ) trivial trivial trivial trivial] at q
      rw [q]
      unfold QcF
      rw [hwS i a ha, hwS i b hb, hwS i x hx, hwS i w hw]
      have hk : StrictMono (fun v => 1 + (flp (e i) n0 c * N + v)) := fun u v huv => by dsimp only; omega
      exact Qc_mono (hk.strictMonoOn Set.univ) trivial trivial trivial trivial
  · push Not at hone
    have hout : ∀ c, c < n0 → ∃ w ∈ Y, cd n0 N w ≠ c + 1 := by
      intro c hc
      obtain ⟨w, hw, hw'⟩ := hone c
      refine ⟨w, hw, fun hcd => ?_⟩
      unfold cd at hcd
      split_ifs at hcd with h1 h2
      all_goals first | omega | exact hw' (by assumption) (by omega) (by omega)
    -- pairs in one copy have the types of the copy
    have hsame : ∀ y1 ∈ Y, ∀ y2 ∈ Y, y1 ≠ 0 → y1 < n0 * N + 1 → y2 ≠ 0 → y2 < n0 * N + 1 →
        (y1 - 1) / N = (y2 - 1) / N → y1 < y2 → ∃ ε ∈ U, ltE (wS n0 σ e N) ε y1 y2 := by
      intro y1 h1 y2 h2 a1 b1 a2 b2 hc hlt
      have hm1 := Nat.div_add_mod' (y1 - 1) N
      have hm2 := Nat.div_add_mod' (y2 - 1) N
      have hr : (y1 - 1) % N < (y2 - 1) % N := by rw [hc] at hm1; omega
      obtain ⟨ε, hε, -, hl⟩ := htyp _ (Nat.mod_lt _ hN) _ (Nat.mod_lt _ hN) hr
      refine ⟨ε, hε, hlt, fun i => ?_⟩
      have := hl i
      rw [wS_same a1 b1 a2 b2 hc i, wS_same a2 b2 a1 b1 hc.symm i]
      exact this
    -- (2) no three leaves of `Y` in one copy
    have no3 : ∀ y1 ∈ Y, ∀ y2 ∈ Y, ∀ y3 ∈ Y, y1 ≠ 0 → y1 < n0 * N + 1 → y2 ≠ 0 →
        y2 < n0 * N + 1 → y3 ≠ 0 → y3 < n0 * N + 1 → (y1 - 1) / N = (y2 - 1) / N →
        (y2 - 1) / N = (y3 - 1) / N → y1 < y2 → y2 < y3 → False := by
      intro y1 h1 y2 h2 y3 h3 a1 b1 a2 b2 a3 b3 c12 c23 l12 l23
      have hcn := coord_lt hN a1 b1
      obtain ⟨w, hw, hcw⟩ := hout _ hcn
      have e1 := cd_blk (n0 := n0) (N := N) a1 b1
      have e2 := cd_blk (n0 := n0) (N := N) a2 b2
      have e3 := cd_blk (n0 := n0) (N := N) a3 b3
      rcases Nat.lt_or_gt_of_ne hcw with hlt | hgt
      · have w1 := wS_cross (e := e) hN hσ (hYr w hw) (hYr y1 h1) (by omega)
        have w2 := wS_cross (e := e) hN hσ (hYr w hw) (hYr y2 h2) (by omega)
        have w3 := wS_cross (e := e) hN hσ (hYr w hw) (hYr y3 h3) (by omega)
        have lw1 := w1.1
        have lw2 := w2.1
        have lw3 := w3.1
        obtain ⟨ε, hε, hl⟩ := hsame y1 h1 y2 h2 a1 b1 a2 b2 c12 l12
        have hl' : ltE (wS n0 σ e N) e y1 y2 := by
          refine ⟨l12, fun i => ?_⟩
          have q := (hA.2 i w hw y1 h1 y2 h2 y3 h3 (by omega) (by omega) (by omega) (by omega)
            (by omega) (by omega)).mp (Or.inl ⟨by omega, by omega, by omega, by omega⟩)
          have t1 := w1.2 i
          have t2 := w2.2 i
          have t3 := w3.2 i
          unfold QcF Qc at q
          by_cases hei : e i = true
          · rw [if_pos hei] at t1 t2 t3 ⊢; rcases q with q | q <;> omega
          · rw [if_neg hei] at t1 t2 t3 ⊢; rcases q with q | q <;> omega
        apply he
        rw [ltE_unique hl' hl]; exact hε
      · have w1 := wS_cross (e := e) hN hσ (hYr y1 h1) (hYr w hw) (by omega)
        have w2 := wS_cross (e := e) hN hσ (hYr y2 h2) (hYr w hw) (by omega)
        have w3 := wS_cross (e := e) hN hσ (hYr y3 h3) (hYr w hw) (by omega)
        have lw1 := w1.1
        have lw2 := w2.1
        have lw3 := w3.1
        obtain ⟨ε, hε, hl⟩ := hsame y2 h2 y3 h3 a2 b2 a3 b3 c23 l23
        have hl' : ltE (wS n0 σ e N) e y2 y3 := by
          refine ⟨l23, fun i => ?_⟩
          have q := (hA.2 i y1 h1 y2 h2 y3 h3 w hw (by omega) (by omega) (by omega) (by omega)
            (by omega) (by omega)).mp (Or.inl ⟨by omega, by omega, by omega, by omega⟩)
          have t1 := w1.2 i
          have t2 := w2.2 i
          have t3 := w3.2 i
          unfold QcF Qc at q
          by_cases hei : e i = true
          · rw [if_pos hei] at t1 t2 t3 ⊢; rcases q with q | q <;> omega
          · rw [if_neg hei] at t1 t2 t3 ⊢; rcases q with q | q <;> omega
        apply he
        rw [ltE_unique hl' hl]; exact hε
    -- (1) a coordinate with two leaves is the smallest or the largest one
    have ext : ∀ y ∈ Y, ∀ y' ∈ Y, y ≠ 0 → y < n0 * N + 1 → y' ≠ 0 → y' < n0 * N + 1 →
        (y - 1) / N = (y' - 1) / N → y ≠ y' → ∀ u ∈ Y, ∀ v ∈ Y,
        cd n0 N u < (y - 1) / N + 1 → (y - 1) / N + 1 < cd n0 N v → False := by
      intro y hy y' hy' a b a' b' hc hne' u hu v hv hlu hlv
      have hcn := coord_lt hN a b
      have hc0 : (y - 1) / N ∈ T0.leaves := by rw [hT0l, mem_range]; exact hcn
      have hsub : Sub (cp B N ((y - 1) / N)) (wT T0 n0 B N) := sub_cp hc0
      have yin := (mcp ((y - 1) / N) y).mpr ⟨a, rfl⟩
      have y'in := (mcp ((y - 1) / N) y').mpr ⟨a', hc.symm⟩
      have out : ∀ z ∈ Y, cd n0 N z ≠ (y - 1) / N + 1 → z ∉ (cp B N ((y - 1) / N)).leaves := by
        intro z hz hcz hzin
        obtain ⟨hz0, hzc⟩ := (mcp _ z).mp hzin
        have hzt : z < n0 * N + 1 := by
          by_contra hcon
          have hzeq : z = n0 * N + 1 := by have := hYr z hz; omega
          rw [hzeq, show n0 * N + 1 - 1 = n0 * N by omega, Nat.mul_div_cancel _ hN] at hzc
          omega
        exact hcz (by rw [cd_blk hz0 hzt, hzc])
      have q : (wT T0 n0 B N).Qt y y' u v :=
        Or.inl ⟨hsub.trip_out hW yin y'in (hY hu) (out u hu (by omega)),
          hsub.trip_out hW yin y'in (hY hv) (out v hv (by omega))⟩
      have ey := cd_blk (n0 := n0) (N := N) a b
      have ey' := cd_blk (n0 := n0) (N := N) a' b'
      have lu := lt_of_cd hN (hYr u hu) (hYr y hy) (by omega)
      have lu' := lt_of_cd hN (hYr u hu) (hYr y' hy') (by omega)
      have lv := lt_of_cd hN (hYr y hy) (hYr v hv) (by omega)
      have lv' := lt_of_cd hN (hYr y' hy') (hYr v hv) (by omega)
      have := (hA.1 y hy y' hy' u hu v hv hne' (by omega) (by omega) (by omega) (by omega)
        (by omega)).mpr q
      unfold Qc at this
      omega
    -- the leaves in the copies, and their coordinates
    set Yb := Y.filter (fun z => z ≠ 0 ∧ z < n0 * N + 1) with hYb
    have mYb : ∀ z, z ∈ Yb ↔ z ∈ Y ∧ z ≠ 0 ∧ z < n0 * N + 1 := fun z => by
      rw [hYb, mem_filter]
    set S := Yb.image (fun z => (z - 1) / N) with hS
    -- (3) the coordinates in `T0` form an agreement set of `T0`
    have tr : ∀ a ∈ Yb, ∀ b ∈ Yb, ∀ d ∈ Yb, (a - 1) / N ≠ (b - 1) / N →
        (a - 1) / N ≠ (d - 1) / N → (b - 1) / N ≠ (d - 1) / N →
        ((wT T0 n0 B N).trip a b d ↔ T0.trip ((a - 1) / N) ((b - 1) / N) ((d - 1) / N)) := by
      intro a ha b hb d hd hab had hbd
      obtain ⟨-, a0, at'⟩ := (mYb a).mp ha
      obtain ⟨-, b0, bt⟩ := (mYb b).mp hb
      obtain ⟨-, d0, dt⟩ := (mYb d).mp hd
      rw [trip_wT a0 (by omega) d0 (by omega)]
      exact trip_bind_top htop ((mcp _ a).mpr ⟨a0, rfl⟩) ((mcp _ b).mpr ⟨b0, rfl⟩)
        ((mcp _ d).mpr ⟨d0, rfl⟩) hab had hbd T0
    have hSc : S.card ≤ m - 3 := by
      apply hT0s S
      · intro c hc
        obtain ⟨z, hz, rfl⟩ := mem_image.mp hc
        obtain ⟨-, hz0, hzt⟩ := (mYb z).mp hz
        rw [hT0l, mem_range]; exact coord_lt hN hz0 hzt
      · intro c1 h1 c2 h2 c3 h3 c4 h4 l12 l23 l34
        obtain ⟨y1, hy1, rfl⟩ := mem_image.mp h1
        obtain ⟨y2, hy2, rfl⟩ := mem_image.mp h2
        obtain ⟨y3, hy3, rfl⟩ := mem_image.mp h3
        obtain ⟨y4, hy4, rfl⟩ := mem_image.mp h4
        obtain ⟨m1, a1, b1⟩ := (mYb y1).mp hy1
        obtain ⟨m2, a2, b2⟩ := (mYb y2).mp hy2
        obtain ⟨m3, a3, b3⟩ := (mYb y3).mp hy3
        obtain ⟨m4, a4, b4⟩ := (mYb y4).mp hy4
        have e1 := cd_blk (n0 := n0) (N := N) a1 b1
        have e2 := cd_blk (n0 := n0) (N := N) a2 b2
        have e3 := cd_blk (n0 := n0) (N := N) a3 b3
        have e4 := cd_blk (n0 := n0) (N := N) a4 b4
        have k12 := lt_of_cd hN (hYr y1 m1) (hYr y2 m2) (by omega)
        have k23 := lt_of_cd hN (hYr y2 m2) (hYr y3 m3) (by omega)
        have k34 := lt_of_cd hN (hYr y3 m3) (hYr y4 m4) (by omega)
        have q := (hA.1 y1 m1 y2 m2 y3 m3 y4 m4 (by omega) (by omega) (by omega) (by omega)
          (by omega) (by omega)).mp (Or.inl ⟨by omega, by omega, by omega, by omega⟩)
        unfold Qt at q ⊢
        rw [tr y1 hy1 y2 hy2 y3 hy3 (by omega) (by omega) (by omega),
          tr y1 hy1 y2 hy2 y4 hy4 (by omega) (by omega) (by omega),
          tr y3 hy3 y4 hy4 y1 hy1 (by omega) (by omega) (by omega),
          tr y3 hy3 y4 hy4 y2 hy2 (by omega) (by omega) (by omega)] at q
        exact q
    -- the fibres have at most two leaves
    set F : ℕ → Finset ℕ := fun c => Yb.filter (fun z => (z - 1) / N = c) with hF
    have mF : ∀ c z, z ∈ F c ↔ (z ∈ Y ∧ z ≠ 0 ∧ z < n0 * N + 1) ∧ (z - 1) / N = c :=
      fun c z => by rw [hF, mem_filter, mYb]
    have hfib : ∀ c, (F c).card ≤ 2 := by
      intro c
      by_contra hc
      push Not at hc
      obtain ⟨a, ha, b, hb, d, hd, hab, had, hbd⟩ := two_lt_card.mp hc
      have key : ∀ x ∈ F c, ∀ y ∈ F c, ∀ z ∈ F c, x < y → y < z → False := by
        intro x hx y hy z hz hxy hyz
        obtain ⟨⟨mx, x0, xt⟩, cx⟩ := (mF c x).mp hx
        obtain ⟨⟨my, y0, yt⟩, cy⟩ := (mF c y).mp hy
        obtain ⟨⟨mz, z0, zt⟩, cz⟩ := (mF c z).mp hz
        exact no3 x mx y my z mz x0 xt y0 yt z0 zt (cx.trans cy.symm) (cy.trans cz.symm) hxy hyz
      rcases Nat.lt_or_gt_of_ne hab with h1 | h1 <;> rcases Nat.lt_or_gt_of_ne had with h2 | h2 <;>
        rcases Nat.lt_or_gt_of_ne hbd with h3 | h3 <;>
        first
        | omega
        | exact key a ha b hb d hd (by omega) (by omega)
        | exact key a ha d hd b hb (by omega) (by omega)
        | exact key b hb a ha d hd (by omega) (by omega)
        | exact key b hb d hd a ha (by omega) (by omega)
        | exact key d hd a ha b hb (by omega) (by omega)
        | exact key d hd b hb a ha (by omega) (by omega)
    have hYbS : Yb.card = ∑ c ∈ S, (F c).card := card_eq_sum_card_image _ Yb
    set D := S.filter (fun c => 2 ≤ (F c).card) with hD
    have hsum : ∑ c ∈ S, (F c).card ≤ S.card + D.card := by
      calc ∑ c ∈ S, (F c).card ≤ ∑ c ∈ S, (1 + if 2 ≤ (F c).card then 1 else 0) := by
            apply sum_le_sum
            intro c _
            have := hfib c
            split_ifs <;> omega
        _ = S.card + D.card := by
            rw [sum_add_distrib, hD, card_filter, sum_const, smul_eq_mul, mul_one]
    -- the fibres with two leaves are at the ends
    have wit : ∀ c ∈ D, ∃ y ∈ Y, cd n0 N y = c + 1 ∧ c < n0 := by
      intro c hc
      rw [hD, mem_filter] at hc
      obtain ⟨z, hz, rfl⟩ := mem_image.mp hc.1
      obtain ⟨mz, z0, zt⟩ := (mYb z).mp hz
      exact ⟨z, mz, cd_blk z0 zt, coord_lt hN z0 zt⟩
    have hDext : ∀ c ∈ D, (∀ u ∈ Y, c + 1 ≤ cd n0 N u) ∨ (∀ v ∈ Y, cd n0 N v ≤ c + 1) := by
      intro c hc
      rw [hD, mem_filter] at hc
      obtain ⟨y, hy, y', hy', hne'⟩ := one_lt_card.mp (by omega : 1 < (F c).card)
      obtain ⟨⟨my, y0, yt⟩, cy⟩ := (mF c y).mp hy
      obtain ⟨⟨my', y0', yt'⟩, cy'⟩ := (mF c y').mp hy'
      by_contra hcon
      push Not at hcon
      obtain ⟨⟨u, hu, hlu⟩, ⟨v, hv, hlv⟩⟩ := hcon
      exact ext y my y' my' y0 yt y0' yt' (cy.trans cy'.symm) hne' u hu v hv (by omega)
        (by omega)
    set Dlo := D.filter (fun c => ∀ u ∈ Y, c + 1 ≤ cd n0 N u) with hDlo
    set Dhi := D.filter (fun c => ∀ v ∈ Y, cd n0 N v ≤ c + 1) with hDhi
    have hDsub : D ⊆ Dlo ∪ Dhi := fun c hc => by
      rcases hDext c hc with h | h
      · exact mem_union_left _ (by rw [hDlo, mem_filter]; exact ⟨hc, h⟩)
      · exact mem_union_right _ (by rw [hDhi, mem_filter]; exact ⟨hc, h⟩)
    have hDcard : D.card ≤ Dlo.card + Dhi.card := (card_le_card hDsub).trans (card_union_le _ _)
    have hlo : Dlo.card ≤ 1 := card_le_one.mpr (fun c hc c' hc' => by
      rw [hDlo, mem_filter] at hc hc'
      obtain ⟨y, hy, ey, -⟩ := wit c hc.1
      obtain ⟨y', hy', ey', -⟩ := wit c' hc'.1
      have := hc.2 y' hy'
      have := hc'.2 y hy
      omega)
    have hhi : Dhi.card ≤ 1 := card_le_one.mpr (fun c hc c' hc' => by
      rw [hDhi, mem_filter] at hc hc'
      obtain ⟨y, hy, ey, -⟩ := wit c hc.1
      obtain ⟨y', hy', ey', -⟩ := wit c' hc'.1
      have := hc.2 y' hy'
      have := hc'.2 y hy
      omega)
    have hlo0 : 0 ∈ Y → Dlo.card = 0 := fun h0 => card_eq_zero.mpr (eq_empty_of_forall_notMem
      (fun c hc => by
        rw [hDlo, mem_filter] at hc
        have := hc.2 0 h0
        rw [cd_zero] at this
        omega))
    have hhi0 : n0 * N + 1 ∈ Y → Dhi.card = 0 := fun ht => card_eq_zero.mpr
      (eq_empty_of_forall_notMem (fun c hc => by
        rw [hDhi, mem_filter] at hc
        obtain ⟨-, -, -, hcn⟩ := wit c hc.1
        have := hc.2 _ ht
        rw [cd_top] at this
        omega))
    -- the leaves outside the copies
    have hrest : (Y.filter (fun z => ¬ (z ≠ 0 ∧ z < n0 * N + 1))).card ≤
        (if 0 ∈ Y then 1 else 0) + (if n0 * N + 1 ∈ Y then 1 else 0) := by
      have hs : Y.filter (fun z => ¬ (z ≠ 0 ∧ z < n0 * N + 1)) ⊆
          Y.filter (fun z => z = 0) ∪ Y.filter (fun z => z = n0 * N + 1) := by
        intro z hz
        rw [mem_filter] at hz
        have := hYr z hz.1
        rw [mem_union, mem_filter, mem_filter]
        by_cases h0 : z = 0
        · exact Or.inl ⟨hz.1, h0⟩
        · exact Or.inr ⟨hz.1, by omega⟩
      refine (card_le_card hs).trans ((card_union_le _ _).trans ?_)
      rw [filter_eq', filter_eq']
      split_ifs <;> simp
    have htot := card_filter_add_card_filter_not (s := Y) (fun z => z ≠ 0 ∧ z < n0 * N + 1)
    have h1 : Dlo.card + (if 0 ∈ Y then 1 else 0) ≤ 1 := by
      split_ifs with h
      · have := hlo0 h; omega
      · omega
    have h2 : Dhi.card + (if n0 * N + 1 ∈ Y then 1 else 0) ≤ 1 := by
      split_ifs with h
      · have := hhi0 h; omega
      · omega
    rw [← hYb] at htot
    omega

end T2

end OneCat

namespace OneCat

namespace T2

open BT

variable {K : ℕ}

/-- **The claim of Section 4.** For distinct types (the list `l` for the outer levels and `b`
for the innermost one), every common agreement set of `B_j` and the orders has at most `m - 1`
leaves. -/
theorem claim {m : ℕ} (hm : 4 ≤ m) {T0 B1 : BT} {n0 x1 : ℕ} (hT0 : T0.WF)
    (hT0l : T0.leaves = range n0) (hT0s : ∀ S ⊆ T0.leaves, AgS T0 S → S.card ≤ m - 3)
    (hB1 : B1.WF) (hB1l : B1.leaves = range x1) (hx1 : 0 < x1)
    (hB1s : ∀ S ⊆ B1.leaves, AgS B1 S → S.card ≤ m - 1) (b : Fin K → Bool) :
    ∀ l : List (Fin K → Bool), (l ++ [b]).Nodup → ∀ Y ⊆ (gT T0 B1 n0 x1 l).leaves,
      AgreeAll (gT T0 B1 n0 x1 l) (gS n0 x1 b l) Y → Y.card ≤ m - 1
  | [], _, Y, hY, hA => hB1s Y hY (agS_of_agree hA.1)
  | e :: l, hnd, Y, hY, hA => by
    obtain ⟨hw, hl, hp, hσ, -, htyp⟩ := g_props hT0 hT0l hB1 hB1l hx1 b l
    have hnd' : (l ++ [b]).Nodup := (List.nodup_cons.mp hnd).2
    have he : e ∉ l ++ [b] := (List.nodup_cons.mp hnd).1
    exact step hm hT0 hT0l hT0s hw hl hp hσ htyp he
      (claim hm hT0 hT0l hT0s hB1 hB1l hx1 hB1s b l hnd') Y hY hA

end T2

namespace P4

/-- **Theorem 2 of AMR-2026-068.** For `m ≥ 4`, `P_k(m) ≥ x_q + 1`, where `q = 2^(k-2)`,
`x_1 = p_{m-1}` and `x_{j+1} = p_{m-3} x_j + 2` (here `k = K + 2`, so `q = 2^K`), with common
agreement sets as defined in the note (`PKnumT`). -/
theorem T2_lower (K m : ℕ) (hm : 4 ≤ m) : T2.xs m (2 ^ K) + 1 ≤ PKnumT K m := by
  obtain ⟨T0, w0, l0, s0⟩ := T2.base_tree (m - 4)
  obtain ⟨B1, w1, l1, s1⟩ := T2.base_tree (m - 2)
  rw [show m - 4 + 1 = m - 3 by omega] at l0 s0
  rw [show m - 2 + 1 = m - 1 by omega] at l1 s1
  have hx1 : 0 < pell (m - 1) := by have := pell_ge_self (m - 1); omega
  set L := (univ : Finset (Fin K → Bool)).toList with hL
  have hlen0 : L.length = 2 ^ K := card_types
  have hLne : L ≠ [] := by
    intro h
    rw [h, List.length_nil] at hlen0
    exact absurd hlen0.symm (pow_pos (by norm_num) K).ne'
  have hLe : L.dropLast ++ [L.getLast hLne] = L := List.dropLast_append_getLast hLne
  have hnd : (L.dropLast ++ [L.getLast hLne]).Nodup := by rw [hLe]; exact nodup_toList _
  have hlen : L.dropLast.length + 1 = 2 ^ K := by
    have := congrArg List.length hLe
    rw [List.length_append, List.length_singleton] at this
    omega
  obtain ⟨hw, hl, -, -, hinj, -⟩ := T2.g_props w0 l0 w1 l1 hx1 (L.getLast hLne) L.dropLast
  have hcl := T2.claim hm w0 l0 s0 w1 l1 hx1 s1 (L.getLast hLne) L.dropLast hnd
  have hcard : (T2.gT T0 B1 (pell (m - 3)) (pell (m - 1)) L.dropLast).leaves.card =
      T2.xs m (2 ^ K) := by
    rw [hl, card_range, T2.gN_eq, hlen]
  rw [PKnumT_eq_PKnum]
  refine le_csInf ⟨_, mem_PKset (K := K) hm⟩ (fun n hn => ?_)
  by_contra hlt
  obtain ⟨S, hS, hSc, hA⟩ := hn _ hw (by omega) _ (fun i => by rw [hl]; exact hinj i)
  have := hcl S hS hA
  omega

end P4

end OneCat

/-- Values of Theorem 2 quoted in the note: `x_q + 1 = 27, 148, 843` for `q = 2` and
`m = 5, 6, 7`. -/
example : OneCat.T2.xs 5 2 + 1 = 27 ∧ OneCat.T2.xs 6 2 + 1 = 148 ∧ OneCat.T2.xs 7 2 + 1 = 843 := by
  decide

#print axioms OneCat.P4.lemma4
#print axioms OneCat.P4.P4_upper
#print axioms Caterpillars.theorem3
#print axioms OneCat.P4.P4_lower
#print axioms OneCat.P4.P4_bounds

#print axioms OneCat.P4.T2_lower
