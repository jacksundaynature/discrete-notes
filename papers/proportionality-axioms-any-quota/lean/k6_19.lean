-- The axioms for PJR+ and EJR+ work for every monotone quota — Theorem 1, parts 1 and 2.
import Mathlib

open Finset
open scoped Classical
structure Contest (n k : ℕ) where
  C : Finset ℕ
  W : Finset ℕ
  A : Fin n → Finset ℕ
  valid : W ⊆ C ∧ W.card = k ∧ ∀ i, A i ⊆ C
variable {n k : ℕ}
abbrev ApprovalRule (n k : ℕ) := Contest n k → Prop
def jointApproval (e : Contest n k) (S : Finset (Fin n)) : Prop :=
  S.Nonempty ∧ ∃ x ∈ e.C \ e.W, ∀ i ∈ S, x ∈ e.A i
def quotaTest (d : ℕ → ℕ) (individual : Bool) (e : Contest n k) : Prop :=
  ∀ S, jointApproval e S → if individual then ∃ i ∈ S, d S.card ≤ (e.A i ∩ e.W).card
    else d S.card ≤ (S.biUnion fun i => e.A i ∩ e.W).card
def partyFloor (d : ℕ → ℕ) (e : Contest n k) : Prop :=
  ∀ P : Finset (Finset ℕ), (∀ B ∈ P, B.Nonempty) → (P.biUnion id = e.C) →
    (∀ B ∈ P, ∀ D ∈ P, B ≠ D → Disjoint B D) → (∀ i, e.A i ∈ P) →
    ∀ B ∈ P, min B.card (d (univ.filter fun i => e.A i = B).card) ≤ (B ∩ e.W).card

def upperAxioms (d : ℕ → ℕ) (individual : Bool) (f : ApprovalRule n k) : Prop :=
  ∀ e, f e → partyFloor d e ∧ ∀ t : Contest n k, t.W = e.W →
    ((t.C ⊆ e.C ∧ ∀ i, t.A i = e.A i ∩ t.C) ∨
     (t.C = e.C ∧ ∀ i, t.A i = e.A i ∨ t.A i ⊆ e.A i ∩ e.W) ∨
     (t.C = e.C ∧ ∀ i, e.A i ⊆ t.A i ∧ t.A i ⊆ e.A i ∪ e.W) ∨
     (individual = true ∧ t.C = e.C ∧ ∀ i, t.A i \ e.W = e.A i \ e.W ∧
       (t.A i ∩ e.W).card = (e.A i ∩ e.W).card)) → f t

private lemma quota_floor {d : ℕ → ℕ} {b : Bool} {e : Contest n k}
    (hz : d 0 = 0) (h : quotaTest d b e) : partyFloor d e := by
  intro P _ _ _ _ B _
  let S := univ.filter fun i => e.A i = B
  change min B.card (d S.card) ≤ _
  by_cases hs : S.Nonempty
  · by_cases hB : B ⊆ e.W
    · rw [inter_eq_left.mpr hB]
      exact min_le_left _ _
    obtain ⟨x,hx,hw⟩ := Set.not_subset.mp (show ¬ (B : Set ℕ) ⊆ e.W from hB)
    have eq : ∀ i ∈ S, e.A i = B := fun i hi => (mem_filter.mp hi).2
    obtain ⟨i,hi⟩ := hs
    have hx' : x ∈ B := hx
    have q := h S ⟨⟨i,hi⟩,x,mem_sdiff.mpr ⟨e.valid.2.2 i ((eq i hi).symm ▸ hx'),hw⟩,
      fun j hj => by rw [eq j hj]; exact hx'⟩
    apply le_trans (min_le_right _ _)
    split at q
    · obtain ⟨j,hj,hq⟩ := q
      rwa [eq j hj] at hq
    · apply q.trans
      apply card_le_card
      intro y hy
      obtain ⟨j,hj,hy⟩ := mem_biUnion.mp hy
      rwa [eq j hj] at hy
  · rw [not_nonempty_iff_eq_empty.mp hs, card_empty, hz, _root_.min_zero]
    exact Nat.zero_le _

private lemma quota_stable {d : ℕ → ℕ} {b : Bool} {e t : Contest n k}
    (h : quotaTest d b e) (S : Finset (Fin n)) (hs : S.Nonempty)
    (x : ℕ) (hx : x ∈ e.C \ e.W) (ha : ∀ i ∈ S, x ∈ e.A i)
    (hw : t.W = e.W)
    (hc : ∀ i ∈ S, (e.A i ∩ e.W) ⊆ (t.A i ∩ e.W) ∨
      (b = true ∧ (e.A i ∩ e.W).card ≤ (t.A i ∩ e.W).card)) :
    if b then ∃ i ∈ S, d S.card ≤ (t.A i ∩ t.W).card
    else d S.card ≤ (S.biUnion fun i => t.A i ∩ t.W).card := by
  have q := h S ⟨hs,x,hx,ha⟩
  rw [hw]
  split at q <;> rename_i hcase
  · rw [if_pos hcase]
    obtain ⟨i,hi,hq⟩ := q
    exact ⟨i,hi,hq.trans ((hc i hi).elim card_le_card And.right)⟩
  · rw [if_neg hcase]
    apply q.trans
    apply card_le_card
    intro y hy
    obtain ⟨i,hi,hy⟩ := mem_biUnion.mp hy
    exact mem_biUnion.mpr ⟨i,hi,((hc i hi).resolve_right fun h' => hcase h'.1) hy⟩

private lemma quota_axioms {d : ℕ → ℕ} (hz : d 0 = 0) (b : Bool) :
    upperAxioms d b (quotaTest (n := n) (k := k) d b) := by
  intro e h
  refine ⟨quota_floor hz h, ?_⟩
  rintro t hw step S ⟨hs,x,hx,ha⟩
  rw [hw] at hx
  obtain ⟨xc,xw⟩ := mem_sdiff.mp hx
  rcases step with ⟨sub,eq⟩ | ⟨eq,rep⟩ | ⟨eq,add⟩ | ⟨hb,eq,swap⟩
  · refine quota_stable h S hs x (mem_sdiff.mpr ⟨sub xc,xw⟩) ?_ hw ?_
    · intro i hi
      exact (mem_inter.mp (eq i ▸ ha i hi : x ∈ e.A i ∩ t.C)).1
    · intro i _
      left
      rw [eq i]
      exact fun y hy => mem_inter.mpr ⟨mem_inter.mpr ⟨(mem_inter.mp hy).1,
        t.valid.1 (hw.symm ▸ (mem_inter.mp hy).2)⟩,(mem_inter.mp hy).2⟩
  · have same : ∀ i ∈ S, t.A i = e.A i := by
      intro i hi
      exact (rep i).resolve_right fun r => xw (mem_inter.mp (r (ha i hi))).2
    refine quota_stable h S hs x (mem_sdiff.mpr ⟨eq ▸ xc,xw⟩) ?_ hw ?_
    · intro i hi
      rw [← same i hi]
      exact ha i hi
    · intro i hi
      rw [same i hi]
      exact Or.inl (Subset.refl _)
  · refine quota_stable h S hs x (mem_sdiff.mpr ⟨eq ▸ xc,xw⟩) ?_ hw ?_
    · intro i hi
      exact (mem_union.mp ((add i).2 (ha i hi))).resolve_right xw
    · exact fun i _ => Or.inl (inter_subset_inter (add i).1 (Subset.refl _))
  · refine quota_stable h S hs x (mem_sdiff.mpr ⟨eq ▸ xc,xw⟩) ?_ hw ?_
    · intro i hi
      have hmem := mem_sdiff.mpr ⟨ha i hi,xw⟩
      rw [(swap i).1] at hmem
      exact (mem_sdiff.mp hmem).1
    · exact fun i _ => Or.inr ⟨hb,(swap i).2.ge⟩

private lemma quota_bound {d : ℕ → ℕ} {b : Bool} {f : ApprovalRule n k}
    (hm : Monotone d) (hb : d n ≤ k) (hf : upperAxioms d b f)
    (e : Contest n k) (he : f e) (S : Finset (Fin n)) (x : ℕ)
    (hx : x ∈ e.C \ e.W) (ha : ∀ i ∈ S, x ∈ e.A i)
    (U : Finset ℕ) (hu : U ⊆ e.W) (hs : ∀ i ∈ S, e.A i ∩ e.W ⊆ U) :
    d S.card ≤ U.card := by
  by_contra! bad
  have small : U.card < e.W.card := by
    rw [e.valid.2.1]
    exact bad.trans_le ((hm (card_le_univ S)).trans (by simpa using hb))
  obtain ⟨xc,xw⟩ := mem_sdiff.mp hx
  let B := insert x U
  let D := e.W \ U
  let C := insert x e.W
  have bc : B ⊆ C := insert_subset_insert x hu
  have dc : D ⊆ C := sdiff_subset.trans (subset_insert _ _)
  have cc : C ⊆ e.C := insert_subset xc e.valid.1
  let t : Contest n k := ⟨C,e.W,fun i => e.A i ∩ C,
    subset_insert _ _,e.valid.2.1,fun _ => inter_subset_right⟩
  have ht : f t := (hf e he).2 t rfl (.inl ⟨cc,fun _ => rfl⟩)
  let r : Contest n k := ⟨C,e.W,fun i => if i ∈ S then t.A i else ∅,
    subset_insert _ _,e.valid.2.1,by
      intro i
      split
      · exact t.valid.2.2 i
      · exact empty_subset _⟩
  have hr : f r := by
    apply (hf t ht).2 r rfl
    refine Or.inr (Or.inl ⟨rfl,?_⟩)
    intro i
    change (if i ∈ S then t.A i else ∅) = t.A i ∨ _
    split
    · exact Or.inl rfl
    · right
      change (if i ∈ S then t.A i else ∅) ⊆ _
      rw [if_neg (by assumption)]
      exact empty_subset _
  let u : Contest n k := ⟨C,e.W,fun i => if i ∈ S then B else D,
    subset_insert _ _,e.valid.2.1,by intro i; split <;> assumption⟩
  have hu' : f u := by
    apply (hf r hr).2 u rfl
    refine Or.inr (Or.inr (Or.inl ⟨rfl,?_⟩))
    intro i
    change (if i ∈ S then e.A i ∩ insert x e.W else ∅) ⊆
      (if i ∈ S then insert x U else e.W \ U) ∧
      (if i ∈ S then insert x U else e.W \ U) ⊆
        (if i ∈ S then e.A i ∩ insert x e.W else ∅) ∪ e.W
    split <;> rename_i hi
    · specialize hs i hi
      specialize ha i hi
      simp only [Finset.subset_iff, mem_inter, mem_insert, mem_union] at hs ⊢
      grind
    · exact ⟨empty_subset _,sdiff_subset.trans subset_union_right⟩
  have dn : D.Nonempty := by
    obtain ⟨y,hy,hy'⟩ := exists_mem_notMem_of_card_lt_card small
    exact ⟨y,mem_sdiff.mpr ⟨hy,hy'⟩⟩
  have dis : Disjoint B D := by
    simp only [Finset.disjoint_left,B,D,mem_insert,mem_sdiff]
    grind
  have cover : B ∪ D = C := by
    ext y
    simp only [B,D,C,mem_union,mem_insert,mem_sdiff]
    simp only [Finset.subset_iff] at hu
    grind
  have floor := (hf u hu').1 {B,D}
  have q : min B.card (d (univ.filter fun i => u.A i = B).card) ≤ (B ∩ e.W).card := by
    apply floor
    · intro Z hz
      simp only [mem_insert,mem_singleton] at hz
      rcases hz with rfl | rfl
      · exact insert_nonempty _ _
      · exact dn
    · simpa [u] using cover
    · intro Y hY Z hZ ne
      simp only [mem_insert,mem_singleton] at hY hZ
      rcases hY with rfl | rfl <;> rcases hZ with rfl | rfl <;> first
        | exact (ne rfl).elim
        | exact dis
        | exact dis.symm
    · intro i
      change (if i ∈ S then B else D) ∈ ({B,D} : Finset (Finset ℕ))
      split <;> simp
    · simp
  have count : S ⊆ univ.filter fun i => u.A i = B := by
    intro i hi
    exact mem_filter.mpr ⟨mem_univ _,if_pos hi⟩
  have eq : B ∩ e.W = U := by
    ext y
    simp only [B,mem_inter,mem_insert]
    simp only [Finset.subset_iff] at hu
    grind
  rw [eq] at q
  have big : U.card < B.card := by
    rw [show B = insert x U from rfl,card_insert_of_notMem (fun h => xw (hu h))]
    omega
  exact (lt_min big (bad.trans_le (hm (card_le_card count)))).not_ge q

theorem quotaUpperCharacterizations (n k : ℕ) (hn : 1 ≤ n) (hk : 1 ≤ k)
    (d : ℕ → ℕ) (hz : d 0 = 0) (hm : Monotone d) (hb : d n ≤ k)
    (individual : Bool) :
    upperAxioms d individual (quotaTest (n := n) (k := k) d individual) ∧
    ∀ f : ApprovalRule n k, upperAxioms d individual f → ∀ e, f e → quotaTest d individual e := by
  refine ⟨quota_axioms hz individual, ?_⟩
  rintro f hf e he S ⟨hs,x,hx,ha⟩
  split
  · rename_i hbool
    obtain ⟨j,hj,hmax⟩ := S.exists_max_image (fun i => (e.A i ∩ e.W).card) hs
    refine ⟨j,hj,?_⟩
    let U := e.A j ∩ e.W
    have hu : U ⊆ e.W := inter_subset_right
    have pick : ∀ i, ∃ V ⊆ e.W, V.card = (e.A i ∩ e.W).card ∧ (i ∈ S → V ⊆ U) := by
      intro i
      by_cases hi : i ∈ S
      · obtain ⟨V,hv,hc⟩ := exists_subset_card_eq (hmax i hi)
        exact ⟨V,hv.trans hu,hc,fun _ => hv⟩
      · exact ⟨_,inter_subset_right,rfl,fun h => (hi h).elim⟩
    choose V hv card sub using pick
    let t : Contest n k := ⟨e.C,e.W,fun i => e.A i \ e.W ∪ V i,
      e.valid.1,e.valid.2.1,fun i =>
        union_subset (sdiff_subset.trans (e.valid.2.2 i)) ((hv i).trans e.valid.1)⟩
    have win : ∀ i, t.A i ∩ e.W = V i := by
      intro i
      specialize hv i
      ext y
      change y ∈ (e.A i \ e.W ∪ V i) ∩ e.W ↔ _
      simp only [mem_inter,mem_sdiff,mem_union,Finset.subset_iff] at hv ⊢
      grind
    have ht : f t := by
      apply (hf e he).2 t rfl
      refine Or.inr (Or.inr (Or.inr ⟨hbool,rfl,?_⟩))
      intro i
      refine ⟨?_, by rw [win,card]⟩
      specialize hv i
      ext y
      change y ∈ (e.A i \ e.W ∪ V i) \ e.W ↔ _
      simp only [mem_sdiff,mem_union,Finset.subset_iff] at hv ⊢
      grind
    apply quota_bound hm hb hf t ht S x hx _ U hu
    · intro i hi
      change t.A i ∩ e.W ⊆ U
      rw [win]
      exact sub i hi
    · exact fun i hi => mem_union_left _ (mem_sdiff.mpr ⟨ha i hi,(mem_sdiff.mp hx).2⟩)
  · apply quota_bound hm hb hf e he S x hx ha
    · intro y hy
      obtain ⟨i,_,hy⟩ := mem_biUnion.mp hy
      exact (mem_inter.mp hy).2
    · exact fun i hi y hy => mem_biUnion.mpr ⟨i,hi,hy⟩

#print axioms quotaUpperCharacterizations
