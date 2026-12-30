-- Synchronous diamond-closure times of cographs — Theorem, total time.
import Mathlib

variable {n : ℕ}
abbrev CoverState (n : ℕ) := Fin n → Finset (Fin n) → Prop

def diamondStep (E : CoverState n) : CoverState n := fun i A =>
  E i A ∨ ∃ j B, i ≠ j ∧ i ∉ B ∧ j ∉ B ∧ (A = B ∨ A = insert j B) ∧
    ((E i B ∧ E j B) ∨ (E i (insert j B) ∧ E j (insert i B)))

def completeAt (G : SimpleGraph (Fin n)) (t : ℕ) : Prop :=
  ∀ i A, i ∉ A → (diamondStep^[t] (fun j B => ∀ k, k ∈ B ↔ G.Adj j k)) i A

inductive ReducedScore (G : SimpleGraph (Fin n)) : Finset (Fin n) → Bool → ℕ → Prop
  | leaf (i : Fin n) (b : Bool) : ReducedScore G {i} b 0
  | branch (X : Finset (Fin n)) (b : Bool) (P : Finset (Finset (Fin n)))
      (w : Finset (Fin n) → ℕ) (arity : 2 ≤ P.card)
      (cover : ∀ i, i ∈ X ↔ ∃ A ∈ P, i ∈ A)
      (cross : ∀ A ∈ P, ∀ B ∈ P, A ≠ B → Disjoint A B ∧
        ∀ i ∈ A, ∀ j ∈ B, G.Adj i j ↔ b = true)
      (children : ∀ A ∈ P, ReducedScore G A (!b) (w A)) :
      ReducedScore G X b (X.card - 1 + P.sup w)

open Finset
variable {G : SimpleGraph (Fin n)} {X C A : Finset (Fin n)} {b : Bool} {t : ℕ}

private theorem later {i : Fin n} {s : ℕ} (h : s ≤ t)
    (e : (diamondStep^[s] (fun j B => ∀ k, k ∈ B ↔ G.Adj j k)) i A) :
    (diamondStep^[t] (fun j B => ∀ k, k ∈ B ↔ G.Adj j k)) i A := by
  induction h with
  | refl => exact e
  | step _ ih => rw [Function.iterate_succ_apply']; exact Or.inl ih

private theorem fillFace (F : Finset (Fin n))
    (start : ∀ i ∈ X, ∀ A : Finset (Fin n), i ∉ A →
      (∀ k ∉ X, k ∈ A ↔ k ∈ F) → (∀ k ∈ X, k ≠ i → (k ∈ A ↔ b = true)) →
      (diamondStep^[t] (fun j B => ∀ k, k ∈ B ↔ G.Adj j k)) i A)
    (i : Fin n) (hi : i ∈ X) (A : Finset (Fin n)) (ha : i ∉ A)
    (ext : ∀ k ∉ X, k ∈ A ↔ k ∈ F) :
    (diamondStep^[t + (X.filter fun k => k ≠ i ∧ ¬ (k ∈ A ↔ b = true)).card]
      (fun j B => ∀ k, k ∈ B ↔ G.Adj j k)) i A := by
  generalize hd : (X.filter fun k => k ≠ i ∧ ¬ (k ∈ A ↔ b = true)).card = d
  induction d generalizing A i with
  | zero =>
    rw [Nat.add_zero]
    apply start i hi A ha ext
    intro k hk ne
    by_contra h
    have z := card_pos.mpr (show (X.filter fun l => l ≠ i ∧ ¬ (l ∈ A ↔ b = true)).Nonempty from ⟨k,mem_filter.mpr ⟨hk,ne,h⟩⟩)
    omega
  | succ d ih =>
    obtain ⟨j,hj⟩ := card_pos.mp (show 0 < (X.filter fun k => k ≠ i ∧ ¬ (k ∈ A ↔ b = true)).card by omega)
    obtain ⟨jx,ji,diff⟩ := mem_filter.mp hj
    rw [Nat.add_succ,Function.iterate_succ_apply']
    right
    have smaller := card_erase_of_mem hj
    rw [hd,Nat.add_sub_cancel] at smaller
    cases b with
    | false =>
      have ja : j ∈ A := by simp at diff; exact diff
      refine ⟨j,A.erase j,Ne.symm ji,by simp [ha],by simp, .inr (insert_erase ja).symm, .inl ⟨?_,?_⟩⟩
      · apply ih i hi _ (by simp [ha]) (by grind)
        rw [← smaller]
        congr 1
        ext k
        simp only [mem_filter,mem_erase]
        grind
      · apply ih j jx _ (by simp) (by grind)
        rw [← smaller]
        congr 1
        ext k
        simp only [mem_filter,mem_erase]
        grind
    | true =>
      have ja : j ∉ A := by simpa using diff
      refine ⟨j,A,Ne.symm ji,ha,ja,.inl rfl,.inr ⟨?_,?_⟩⟩
      · apply ih i hi _ (by simp [ha,Ne.symm ji]) (by grind)
        rw [← smaller]
        congr 1
        ext k
        simp only [mem_filter,mem_insert,mem_erase]
        grind
      · apply ih j jx _ (by simp [ja,ji]) (by grind)
        rw [← smaller]
        congr 1
        ext k
        simp only [mem_filter,mem_insert,mem_erase]
        grind

private theorem scoreInhabited (h : ReducedScore G X b t) : X.Nonempty := by
  induction h with
  | leaf i _ => exact ⟨i,mem_singleton_self _⟩
  | branch X b P w ar cov _ _ ih =>
    obtain ⟨C,hc⟩ := card_pos.mp (show 0 < P.card by omega)
    obtain ⟨i,hi⟩ := ih C hc
    exact ⟨i,(cov i).mpr ⟨C,hc,hi⟩⟩

private theorem starUpper (h : ReducedScore G X b t) (F : Finset (Fin n))
    (outside : ∀ i ∈ X, ∀ k ∉ X, k ∈ F ↔ G.Adj i k)
    (i : Fin n) (hi : i ∈ X) (A : Finset (Fin n)) (ha : i ∉ A)
    (ext : ∀ k ∉ X, k ∈ A ↔ k ∈ F)
    :
    (diamondStep^[t] (fun j B => ∀ k, k ∈ B ↔ G.Adj j k)) i A := by
  induction h generalizing F i A with
  | leaf j b =>
    simp only [mem_singleton] at hi
    subst j
    intro k
    by_cases e : k = i
    · subst k; simp [ha]
    exact (ext k (by simpa using e)).trans (outside i (by simp) k (by simpa using e))
  | branch X b P w ar cov cross ch ih =>
    have start : ∀ j ∈ X, ∀ B : Finset (Fin n), j ∉ B →
        (∀ k ∉ X, k ∈ B ↔ k ∈ F) → (∀ k ∈ X, k ≠ j → (k ∈ B ↔ b = true)) →
        (diamondStep^[P.sup w] (fun u D => ∀ k, k ∈ D ↔ G.Adj u k)) j B := by
      intro j hj B hB ex fa
      obtain ⟨C,hc,jc⟩ := (cov j).mp hj
      let D := (F \ X) ∪ X.filter (fun _ => b = true)
      have sub : C ⊆ X := fun l hl => (cov l).mpr ⟨C,hc,hl⟩
      apply later (le_sup hc (f := w))
      apply ih C hc D _ j jc B hB _
      · intro l hl k nk
        by_cases kx : k ∈ X
        · obtain ⟨U,hu,ku⟩ := (cov k).mp kx
          have ne : C ≠ U := by grind
          simpa only [D,mem_union,mem_sdiff,mem_filter,kx,not_true_eq_false,and_false,false_or,true_and,and_true,not_false_eq_true,false_and,or_false] using (cross C hc U hu ne).2 l hl k ku |>.symm
        · simpa only [D,mem_union,mem_sdiff,mem_filter,kx,not_true_eq_false,and_false,false_or,true_and,and_true,not_false_eq_true,false_and,or_false] using outside l (sub hl) k kx
      · intro k nk
        by_cases kx : k ∈ X
        · simpa only [D,mem_union,mem_sdiff,mem_filter,kx,not_true_eq_false,and_false,false_or,true_and,and_true,not_false_eq_true,false_and,or_false] using fa k kx (fun eq => nk (eq.symm ▸ jc))
        · simpa only [D,mem_union,mem_sdiff,mem_filter,kx,not_true_eq_false,and_false,false_or,true_and,and_true,not_false_eq_true,false_and,or_false] using ex k kx
    have bound := fillFace (G := G) (b := b) F start i hi A ha ext
    apply later _ bound
    have sub : (X.filter fun k => k ≠ i ∧ ¬ (k ∈ A ↔ b = true)) ⊆ X.erase i := by
      intro k hk
      exact mem_erase.mpr ⟨(mem_filter.mp hk).2.1,(mem_filter.mp hk).1⟩
    have sz := card_le_card sub
    rw [card_erase_of_mem hi] at sz
    omega

set_option maxHeartbeats 500000 in
private theorem squareShape {E : CoverState n}
    (D : Fin n → Finset (Fin n) → Finset (Fin n))
    (mem : ∀ u B k, k ∈ D u B ↔ k = u ∨ k ∈ X ∧ ¬ (k ∈ B ↔ b = true))
    {i j : Fin n} {B : Finset (Fin n)} (ij : i ≠ j) (ni : i ∉ B) (nj : j ∉ B)
    (form : A = B ∨ A = insert j B)
    (inputs : (E i B ∧ E j B) ∨ (E i (insert j B) ∧ E j (insert i B))) :
    ∃ U W : Finset (Fin n), i ∉ U ∧ j ∉ W ∧ E i U ∧ E j W ∧
      (D i A ⊆ D i U ∨ (j ∈ X ∧ D i A = insert j (D i U) ∧
        D i A = insert i (D j W) ∧ j ∉ D i U ∧ i ∉ D j W)) := by
  rcases inputs with ⟨f,g⟩ | ⟨f,g⟩
  · refine ⟨B,B,ni,nj,f,g,?_⟩
    by_cases c : j ∈ X ∧ j ∈ A ∧ b = false
    · right
      refine ⟨c.1,?_,?_,?_,?_⟩
      · apply Finset.ext; intro k; simp only [mem,mem_insert]; grind only [mem_insert]
      · apply Finset.ext; intro k; simp only [mem,mem_insert]; grind only [mem_insert]
      · rw [mem]; grind only [mem_insert]
      · rw [mem]; grind only [mem_insert]
    · left; intro k; simp only [mem]; grind only [mem_insert]
  · refine ⟨insert j B,insert i B,by simp [ij,ni],by simp [Ne.symm ij,nj],f,g,?_⟩
    by_cases c : j ∈ X ∧ j ∉ A ∧ b = true
    · right
      refine ⟨c.1,?_,?_,?_,?_⟩
      · apply Finset.ext; intro k; simp only [mem,mem_insert]; grind only [mem_insert]
      · apply Finset.ext; intro k; simp only [mem,mem_insert]; grind only [mem_insert]
      · simp only [mem,mem_insert]; grind only [mem_insert]
      · simp only [mem,mem_insert]; grind only [mem_insert]
    · left; intro k; simp only [mem,mem_insert]; grind only [mem_insert]

set_option maxHeartbeats 500000 in
private theorem delayCut (sub : C ⊆ X)
    (sep : ∀ i ∈ C, ∀ j ∈ X, j ∉ C → (G.Adj i j ↔ b = true))
    (base : ∀ i ∈ C, ∀ B : Finset (Fin n), i ∉ B →
      (∀ k ∈ C, k ≠ i → (k ∈ B ↔ b = true)) →
      ∀ s, (diamondStep^[s] (fun j D => ∀ k, k ∈ D ↔ G.Adj j k)) i B → t ≤ s)
    (s : ℕ) (i : Fin n) (A : Finset (Fin n)) (hi : i ∈ X) (ha : i ∉ A)
    (e : (diamondStep^[s] (fun j D => ∀ k, k ∈ D ↔ G.Adj j k)) i A) :
    let H := insert i (X.filter fun k => ¬ (k ∈ A ↔ b = true))
    (∃ x ∈ H, x ∈ C) → (∃ y ∈ H, y ∉ C) → t + H.card ≤ s + 1 := by
  let D := fun (u : Fin n) (B : Finset (Fin n)) =>
    insert u (X.filter fun k => ¬ (k ∈ B ↔ b = true))
  have mem : ∀ u B k, k ∈ D u B ↔ k = u ∨ k ∈ X ∧ ¬ (k ∈ B ↔ b = true) := by
    simp [D]
  change (∃ x ∈ D i A, x ∈ C) → (∃ y ∈ D i A, y ∉ C) → t + (D i A).card ≤ s + 1
  induction s generalizing i A with
  | zero =>
    rw [Function.iterate_zero_apply] at e
    rintro ⟨x,hx,xc⟩ ⟨y,hy,yc⟩
    by_cases ic : i ∈ C
    · rw [mem] at hy
      have yx : y ∈ X := by grind only
      exact False.elim <| (hy.resolve_left (by grind only)).2 ((e y).trans (sep i ic y yx yc))
    · rw [mem] at hx
      have rev := sep x xc i hi ic
      rw [G.adj_comm] at rev
      exact False.elim <| (hx.resolve_left (by grind only)).2 ((e x).trans rev)
  | succ s ih =>
    rw [Function.iterate_succ_apply'] at e
    intro l r
    rcases e with old | ⟨j,B,ij,ni,nj,form,inputs⟩
    · exact (ih i A hi ha old l r).trans (by omega)
    obtain ⟨U,W,ui,wj,ei,ej,shape⟩ := squareShape D mem ij ni nj form inputs
    rcases shape with incl | ⟨jx,h1,h2,ju,iw⟩
    · have bd := ih i U hi ui ei (by obtain ⟨x,hx,hc⟩ := l; exact ⟨x,incl hx,hc⟩)
        (by obtain ⟨x,hx,hc⟩ := r; exact ⟨x,incl hx,hc⟩)
      have := card_le_card incl
      omega
    have sz1 := congrArg Finset.card h1
    have sz2 := congrArg Finset.card h2
    rw [card_insert_of_notMem ju] at sz1
    rw [card_insert_of_notMem iw] at sz2
    by_cases small : (D i A).card ≤ 2
    · have one : ∀ (v : Fin n) (T : Finset (Fin n)), v ∈ C → v ∉ T →
          (diamondStep^[s] (fun j D => ∀ k, k ∈ D ↔ G.Adj j k)) v T →
          (D v T).card ≤ 1 → t ≤ s := by
        intro v T vc vt edge size
        apply base v vc T vt _ s edge
        intro k kc kv
        by_contra bad
        have a1 := (mem v T v).mpr (.inl rfl)
        have a2 := (mem v T k).mpr (.inr ⟨sub kc,bad⟩)
        exact kv (card_le_one.mp size k a2 v a1)
      obtain ⟨x,hx,xc⟩ := l
      rw [h1,mem_insert] at hx
      rcases hx with rfl | hx
      · have := one _ _ xc wj ej (by omega)
        omega
      · have ic : i ∈ C := by
          have im := (mem i U i).mpr (.inl rfl)
          exact (card_le_one.mp (show (D i U).card ≤ 1 by omega) i im x hx).symm ▸ xc
        have := one _ _ ic ui ei (by omega)
        omega
    have common : ∃ z, z ∈ D i U ∧ z ∈ D j W := by
      by_contra no
      have sub2 : D i U ⊆ {i} := by
        intro z hz
        have hz' : z ∈ D i A := by rw [h1]; exact mem_insert_of_mem hz
        rw [h2,mem_insert] at hz'
        exact mem_singleton.mpr (hz'.resolve_right fun f => no ⟨z,hz,f⟩)
      have := card_le_card sub2
      rw [card_singleton] at this
      omega
    obtain ⟨z,zu,zw⟩ := common
    by_cases zc : z ∈ C
    · obtain ⟨y,hy,yc⟩ := r
      rw [h1,mem_insert] at hy
      rcases hy with rfl | hy
      · have := ih _ W jx wj ej ⟨z,zw,zc⟩ ⟨_,(mem _ _ _).mpr (.inl rfl),yc⟩
        omega
      · have := ih i U hi ui ei ⟨z,zu,zc⟩ ⟨y,hy,yc⟩
        omega
    · obtain ⟨x,hx,xc⟩ := l
      rw [h1,mem_insert] at hx
      rcases hx with rfl | hx
      · have := ih _ W jx wj ej ⟨_,(mem _ _ _).mpr (.inl rfl),xc⟩ ⟨z,zw,zc⟩
        omega
      · have := ih i U hi ui ei ⟨x,hx,xc⟩ ⟨z,zu,zc⟩
        omega

private theorem starLower (h : ReducedScore G X b t)
    (i : Fin n) (hi : i ∈ X) (A : Finset (Fin n)) (ha : i ∉ A)
    (face : ∀ k ∈ X, k ≠ i → (k ∈ A ↔ (!b) = true))
    (s : ℕ) (edge : (diamondStep^[s] (fun j D => ∀ k, k ∈ D ↔ G.Adj j k)) i A) :
    t ≤ s := by
  induction h generalizing i A s with
  | leaf => omega
  | branch X b P w ar cov cross ch ih =>
    obtain ⟨C,hc,mx⟩ := exists_mem_eq_sup P (card_pos.mp (by omega)) w
    have sub : C ⊆ X := fun x hx => (cov x).mpr ⟨C,hc,hx⟩
    have sep : ∀ u ∈ C, ∀ v ∈ X, v ∉ C → (G.Adj u v ↔ b = true) := by
      intro u hu v hv nv
      obtain ⟨Y,hy,vy⟩ := (cov v).mp hv
      exact (cross C hc Y hy (by grind only)).2 u hu v vy
    have bd := delayCut (G := G) (t := w C) sub sep (by
      intro u hu B ub f
      apply ih C hc u hu B ub
      intro k hk ne
      simpa using f k hk ne) s i A hi ha edge
    have full : insert i (X.filter fun k => ¬ (k ∈ A ↔ b = true)) = X := by
      ext k
      simp only [mem_insert,mem_filter]
      by_cases ki : k = i
      · simp [ki,hi]
      by_cases kx : k ∈ X
      · have f := face k kx ki
        cases b <;> simp [ki,kx] at f ⊢ <;> grind only
      · simp [ki,kx]
    dsimp only at bd
    rw [full] at bd
    obtain ⟨x,hx⟩ := scoreInhabited (ch C hc)
    obtain ⟨Y,hy,ne⟩ := exists_mem_ne (show 1 < P.card by omega) C
    obtain ⟨y,yy⟩ := scoreInhabited (ch Y hy)
    have yx := (cov y).mpr ⟨Y,hy,yy⟩
    have ny : y ∉ C := fun h => disjoint_left.mp (cross Y hy C hc ne).1 yy h
    have := bd ⟨x,sub hx,hx⟩ ⟨y,yx,ny⟩
    rw [mx]
    have := card_pos.mpr (show X.Nonempty from ⟨i,hi⟩)
    omega

theorem cotreeTime (n : ℕ) (hn : 1 ≤ n) (G : SimpleGraph (Fin n))
    (b : Bool) (t : ℕ) (h : ReducedScore G Finset.univ b t) :
    IsLeast {s : ℕ | completeAt G s} t := by
  constructor
  · intro i A ha
    exact starUpper h ∅ (by simp) i (mem_univ _) A ha (by simp)
  · intro s hs
    let i : Fin n := ⟨0,hn⟩
    let A := (univ.erase i).filter fun _ => (!b) = true
    have ha : i ∉ A := by simp only [A,mem_filter,mem_erase,ne_eq,not_true_eq_false,false_and,not_false_eq_true]
    exact starLower h i (mem_univ _) A ha (by
      intro k _ ne
      exact mem_filter.trans (and_iff_right (mem_erase.mpr ⟨ne,mem_univ _⟩)))
      s (hs i A ha)

#print axioms cotreeTime
