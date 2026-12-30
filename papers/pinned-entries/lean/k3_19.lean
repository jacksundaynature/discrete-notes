-- Avoiding pinned entries in odd-order Latin squares with a maximum subsquare — §5, Simultaneous avoidance.
import Mathlib

def alignedCell {m : ℕ} (S : Fin m → Fin m → Fin m)
    (K : Fin (m+1) → Fin (m+1) → Fin m)
    (x y z : Fin m ⊕ Fin (m+1)) : Prop :=
  (∃ i j, x = .inl i ∧ y = .inl j ∧ z = .inl (S i j)) ∨
  (∃ a, x = .inr a ∧ y = .inr a ∧ z = .inr a) ∨
  ∃ a b, a ≠ b ∧ let i := Sum.inl (K a b)
                  let u := Sum.inr a
                  let v := Sum.inr b
                  (x=i ∧ y=u ∧ z=v) ∨ (x=v ∧ y=i ∧ z=u) ∨ (x=u ∧ y=v ∧ z=i)

open Finset

private lemma room {n : ℕ} (A B C D : Finset (Fin n))
    (h : A.card + B.card + C.card + D.card < n) :
    ∃ x, x ∉ A ∧ x ∉ B ∧ x ∉ C ∧ x ∉ D := by
  have lt : (A ∪ B ∪ C ∪ D).card < (univ : Finset (Fin n)).card := by
    rw [card_univ, Fintype.card_fin]
    have := card_union_le A B
    have := card_union_le (A ∪ B) C
    have := card_union_le (A ∪ B ∪ C) D
    omega
  obtain ⟨x, _, hx⟩ := exists_mem_notMem_of_card_lt_card lt
  simp only [mem_union, not_or] at hx
  exact ⟨x,hx.1.1.1,hx.1.1.2,hx.1.2,hx.2⟩

private lemma pickArc {m : ℕ} (hq : 6 ≤ m+1)
    (K : Fin (m+1) → Fin (m+1) → Fin m)
    (outgoing : ∀ a i, ∃! b, b ≠ a ∧ K a b = i)
    (incoming : ∀ b i, ∃! a, a ≠ b ∧ K a b = i)
    (A : Finset (Fin m)) (B : Finset (Fin (m+1))) (T : Finset (Fin (m+1) × Fin (m+1))) (j : ℕ)
    (ha : A.card ≤ j) (hb : B.card ≤ 2*j) (bound : 4*(j+T.card) < m+1)
    (x : Fin m ⊕ Fin (m+1)) (fresh : x ∉ A.disjSum B) :
    ∃ a b, a ≠ b ∧ (a,b) ∉ T ∧ a ∉ B ∧ b ∉ B ∧ K a b ∉ A ∧
      (x = Sum.inl (K a b) ∨ x = Sum.inr a ∨ x = Sum.inr b) := by
  cases x with
  | inl i =>
    simp at fresh
    choose g hg hu using fun a => outgoing a i
    let C := univ.filter fun a => g a ∈ B
    have hc : C.card ≤ B.card := by
      apply card_le_card_of_injOn g
      · intro a h
        exact (mem_filter.mp h).2
      · intro a _ b _ e
        exact (incoming (g b) i).unique (by rw [← e]; exact ⟨(hg a).1.symm,(hg a).2⟩) ⟨(hg b).1.symm,(hg b).2⟩
    let H := univ.filter fun a => (a,g a) ∈ T
    have hh : H.card ≤ T.card := by
      apply card_le_card_of_injOn (fun a => (a,g a))
      · exact fun a h => (mem_filter.mp h).2
      · exact fun a _ b _ e => congrArg Prod.fst e
    obtain ⟨a,ha',ht,hc',_⟩ := room B H C ∅ (by simp only [card_empty]; omega)
    have e := hg a
    refine ⟨a,g a,Ne.symm e.1,fun h => ht (mem_filter.mpr ⟨mem_univ _,h⟩),ha',?_,by rw [e.2]; exact fresh,Or.inl (congrArg Sum.inl e.2.symm)⟩
    exact fun h => hc' (mem_filter.mpr ⟨mem_univ _,h⟩)
  | inr a =>
    simp at fresh
    let C := univ.filter fun b => b ≠ a ∧ K a b ∈ A
    have hc : C.card ≤ A.card := by
      apply card_le_card_of_injOn (K a)
      · intro b h
        exact (mem_filter.mp h).2.2
      · intro b h d hd e
        exact (outgoing a (K a d)).unique ⟨(mem_filter.mp h).2.1,e⟩
          ⟨(mem_filter.mp hd).2.1,rfl⟩
    let H := univ.filter fun b => (a,b) ∈ T
    have hh : H.card ≤ T.card := by
      apply card_le_card_of_injOn (fun b => (a,b))
      · exact fun b h => (mem_filter.mp h).2
      · exact fun b _ d _ e => congrArg Prod.snd e
    obtain ⟨b,hb',hc',hne,ht⟩ := room B C {a} H (by simp only [card_singleton]; omega)
    have e : b ≠ a := by simpa using hne
    exact ⟨a,b,e.symm,fun h => ht (mem_filter.mpr ⟨mem_univ _,h⟩),fresh,hb',fun h => hc' (mem_filter.mpr ⟨mem_univ _,e,h⟩),
      Or.inr (Or.inl rfl)⟩

theorem avoidEntries (m : ℕ) (hq : 6 ≤ m+1) (S : Fin m → Fin m → Fin m)
    (rows : ∀ i, Function.Bijective (S i)) (cols : ∀ j, Function.Bijective (fun i => S i j))
    (diag : ∀ i, S i i = i) (K : Fin (m+1) → Fin (m+1) → Fin m)
    (outgoing : ∀ a i, ∃! b, b ≠ a ∧ K a b = i)
    (incoming : ∀ b i, ∃! a, a ≠ b ∧ K a b = i)
    (F : Finset ((Fin m ⊕ Fin (m+1)) × (Fin m ⊕ Fin (m+1)) × (Fin m ⊕ Fin (m+1))))
    (size : F.card ≤ (m+1+3)/4) :
    ∃ c z : Equiv.Perm (Fin m ⊕ Fin (m+1)), ∀ x,
      alignedCell S K x (c x) (z x) ∧ (x,c x,z x) ∉ F := by
  classical
  let X := Fin m ⊕ Fin (m+1)
  let decode : X × X × X → Fin (m+1) × Fin (m+1)
    | (.inl _, .inr a, .inr b) => (a,b)
    | (.inr b, .inl _, .inr a) => (a,b)
    | (.inr a, .inr b, .inl _) => (a,b)
    | _ => (⟨0,by omega⟩,⟨0,by omega⟩)
  let P := fun e : X × X × X => e.1 = e.2.1 ∧ e.1 = e.2.2
  let D := (F.filter P).image Prod.fst
  let T := (F.filter fun e => ¬ P e).image decode
  have bound : D.card + T.card ≤ (m+1+3)/4 := by
    have h := card_filter_add_card_filter_not (s := F) P
    exact le_trans (Nat.add_le_add card_image_le card_image_le) (h.le.trans size)
  have build : ∀ L : Finset X, L.card + T.card ≤ (m+1+3)/4 →
      ∃ (A : Finset (Fin m)) (B : Finset (Fin (m+1))) (c z : Equiv.Perm X),
      A.card ≤ L.card ∧ B.card ≤ 2*L.card ∧
      ∀ x, (x ∉ A.disjSum B ∧ c x = x ∧ z x = x ∧ x ∉ L) ∨
        (x ∈ A.disjSum B ∧ alignedCell S K x (c x) (z x) ∧ (x,c x,z x) ∉ F) := by
    intro L
    induction L using Finset.induction_on with
    | empty =>
      intro _
      exact ⟨∅,∅,Equiv.refl _,Equiv.refl _,by simp⟩
    | @insert x L hx ih =>
      rw [card_insert_of_notMem hx]
      intro h
      obtain ⟨A,B,c,z,hA,hB,good⟩ := ih (by omega)
      by_cases used : x ∈ A.disjSum B
      · refine ⟨A,B,c,z,by omega,by omega,fun y => ?_⟩
        rcases good y with ⟨hy,hc,hz,hl⟩ | hg
        · exact Or.inl ⟨hy,hc,hz,by simp [hl,show y ≠ x from fun e => hy (e.symm ▸ used)]⟩
        · exact Or.inr hg
      obtain ⟨a,b,hab,free,ha,hb,hi,hx'⟩ :=
        pickArc hq K outgoing incoming A B T L.card hA hB (by omega) x used
      let i : X := Sum.inl (K a b)
      let u : X := Sum.inr a
      let v : X := Sum.inr b
      have fix : ∀ y, y ∉ A.disjSum B → c y = y ∧ z y = y := by
        intro y hy
        rcases good y with e | e
        · exact ⟨e.2.1,e.2.2.1⟩
        · exact (hy e.1).elim
      have fi := fix i (by simp [i,hi])
      have fu := fix u (by simp [u,ha])
      have fv := fix v (by simp [v,hb])
      let r := (Equiv.swap i u).trans (Equiv.swap i v)
      have uv : u ≠ v := fun e => hab (Sum.inr.inj e)
      have ri : r i = u := by simp [r,Equiv.swap_apply_of_ne_of_ne (show u ≠ i by simp [u,i]) uv]
      have ru : r u = v := by simp [r]
      have rv : r v = i := by simp [r,Equiv.swap_apply_of_ne_of_ne (show v ≠ i by simp [v,i]) uv.symm]
      have safe : ∀ e, ¬ P e → decode e = (a,b) → e ∉ F := by
        intro e he eq hf
        exact free (mem_image.mpr ⟨e,mem_filter.mpr ⟨hf,he⟩,eq⟩)
      refine ⟨insert (K a b) A,insert a (insert b B),r.trans c,(r.trans r).trans z,
        (card_insert_le _ _).trans (by omega), (card_insert_le _ _).trans
          (by have := card_insert_le b B; omega),fun y => ?_⟩
      simp only [Equiv.trans_apply]
      by_cases yi : y = i
      · subst y
        rw [ri,ru,fu.1,fv.2]
        exact Or.inr ⟨by simp [i],Or.inr (Or.inr ⟨a,b,hab,Or.inl ⟨rfl,rfl,rfl⟩⟩),
          safe _ (by simp [P,i,u]) rfl⟩
      by_cases yu : y = u
      · subst y
        rw [ru,rv,fv.1,fi.2]
        exact Or.inr ⟨by simp [u],Or.inr (Or.inr ⟨a,b,hab,Or.inr (Or.inr ⟨rfl,rfl,rfl⟩)⟩),
          safe _ (by simp [P,u,i]) rfl⟩
      by_cases yv : y = v
      · subst y
        rw [rv,ri,fi.1,fu.2]
        exact Or.inr ⟨by simp [v],Or.inr (Or.inr ⟨a,b,hab,Or.inr (Or.inl ⟨rfl,rfl,rfl⟩)⟩),
          safe _ (by simp [P,v,i]) rfl⟩
      have yr : r y = y := by
        simp only [r,Equiv.trans_apply,Equiv.swap_apply_of_ne_of_ne yi yu,
          Equiv.swap_apply_of_ne_of_ne yi yv]
      simp only [yr]
      have yx : y ≠ x := by
        rcases hx' with e|e|e
        · exact e.symm ▸ yi
        · exact e.symm ▸ yu
        · exact e.symm ▸ yv
      have mem : y ∈ (insert (K a b) A).disjSum (insert a (insert b B)) ↔ y ∈ A.disjSum B := by
        cases y <;> simp [i,u,v] at yi yu yv ⊢ <;> simp [yi,yu,yv]
      rw [mem]
      simpa only [mem_insert, yx, false_or] using good y
  obtain ⟨A,B,c,z,_,_,good⟩ := build D bound
  refine ⟨c,z,fun x => ?_⟩
  rcases good x with ⟨_,hc,hz,hd⟩ | ⟨_,hg⟩
  · rw [hc,hz]
    refine ⟨?_,fun hf => hd (mem_image.mpr ⟨(x,x,x),mem_filter.mpr ⟨hf,⟨rfl,rfl⟩⟩,rfl⟩)⟩
    cases x with
    | inl i => exact Or.inl ⟨i,i,rfl,rfl,by rw [diag]⟩
    | inr a => exact Or.inr (Or.inl ⟨a,rfl,rfl,rfl⟩)
  · exact hg

#print axioms avoidEntries

