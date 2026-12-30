-- Graphs of k-local words are not finitely defined: the odd wheels — Theorem (minimal obstruction).
import Mathlib

open Classical in
def localRep {V : Type} [Fintype V] [DecidableEq V] (k : ℕ) (R : V → V → Prop) : Prop :=
  ∃ (w : List V) (rank : V ≃ Fin (Fintype.card V)),
    (∀ v, v ∈ w) ∧
    (∀ x y, x ≠ y → (R x y ↔
      ¬ ∃ a b : List V, ∃ v : V, w.filter (fun z => decide (z = x ∨ z = y)) =
        a ++ [v,v] ++ b)) ∧
    ∀ i : ℕ, ((Finset.range w.length).filter fun j =>
      (∃ x, w[j]? = some x ∧ (rank x).val < i) ∧
      (j = 0 ∨ ∀ y, w[j-1]? = some y → i ≤ (rank y).val)).card ≤ k

def wheelRel (s : ℕ) : Option (Fin s) → Option (Fin s) → Prop
  | none, none => False
  | none, some _ | some _, none => True
  | some x, some y => (x.val+1)%s = y.val ∨ (y.val+1)%s = x.val

open List

private lemma cleanCons {V : Type} (z : V) (w : List V) :
    (¬ ∃ a b : List V, ∃ v, z :: w = a ++ [v,v] ++ b) ↔
      (¬ ∃ b, w = z :: b) ∧ ¬ ∃ a b : List V, ∃ v, w = a ++ [v,v] ++ b := by
  constructor
  · intro h
    exact ⟨fun ⟨b,hb⟩ => h ⟨[],b,z,by simp [hb]⟩,
      fun ⟨a,b,v,e⟩ => h ⟨z::a,b,v,congrArg (List.cons z) e⟩⟩
  · rintro ⟨h,g⟩ ⟨_|⟨t,a⟩,b,v,e⟩
    · simp at e
      exact h ⟨b,by rw [e.1,e.2]⟩
    · exact g ⟨a,b,v,(List.cons.inj e).2⟩

private lemma phase {V : Type} [DecidableEq V] [BEq V] [LawfulBEq V] (w : List V) (x y : V) (ne : x ≠ y) :
    ((¬ ∃ b, w.filter (fun z => decide (z = x ∨ z = y)) = y :: b) ∧
      ¬ ∃ a b : List V, ∃ v, w.filter (fun z => decide (z = x ∨ z = y)) = a ++ [v,v] ++ b) ↔
    ∀ i, (w.take i).count y ≤ (w.take i).count x ∧
      (w.take i).count x ≤ (w.take i).count y + 1 := by
  induction w generalizing x y with
  | nil => simp
  | cons z w ih =>
    rw [show ∀ P : ℕ → Prop, (∀ i, P i) ↔ P 0 ∧ ∀ i, P (i+1) from fun P =>
        ⟨fun h => ⟨h 0,fun i => h (i+1)⟩,fun h i => by cases i; exact h.1; exact h.2 _⟩]
    by_cases zx : z = x
    · subst z
      simp only [filter_cons,decide_eq_true_eq, true_or, if_true, cleanCons,
        take_zero, count_nil, le_refl, Nat.zero_le, and_self, true_and,
        take_succ_cons, count_cons, beq_iff_eq,ne, if_false, add_zero]
      rw [← show (fun t => decide (t = y ∨ t = x)) = (fun t => decide (t = x ∨ t = y)) by
        funext t; simp [or_comm],ih y x ne.symm]
      simp only [List.cons.injEq,ne,false_and,exists_false,not_false_eq_true,true_and]
      apply forall_congr'
      intro i; omega
    by_cases zy : z = y
    · subst z
      simp only [filter_cons,decide_eq_true_eq, or_true, if_true, not_exists,
        take_zero,take_succ_cons,count_cons,beq_iff_eq,zx,if_false]
      constructor
      · intro h
        exact (h.1 _ rfl).elim
      · intro h
        have := (h.2 0).1
        simp at this
    simp only [filter_cons,decide_eq_true_eq,zx,zy,false_or,if_false,take_zero,count_nil,
      le_refl,Nat.zero_le,and_self,true_and,take_succ_cons,count_cons,beq_iff_eq,add_zero]
    exact ih x y ne

private lemma bothPhases {V : Type} [DecidableEq V] [BEq V] [LawfulBEq V] (w : List V) (x y : V) (ne : x ≠ y) :
    (¬ ∃ a b : List V, ∃ v, w.filter (fun z => decide (z = x ∨ z = y)) = a ++ [v,v] ++ b) ↔
    (∀ i, (w.take i).count y ≤ (w.take i).count x ∧
      (w.take i).count x ≤ (w.take i).count y + 1) ∨
    (∀ i, (w.take i).count x ≤ (w.take i).count y ∧
      (w.take i).count y ≤ (w.take i).count x + 1) := by
  rw [← phase w x y ne,← phase w y x ne.symm,
    show (fun t => decide (t = y ∨ t = x)) = (fun t => decide (t = x ∨ t = y)) by
      funext t; simp [or_comm]]
  constructor
  · intro h
    by_cases e : ∃ b, w.filter (fun z => decide (z = x ∨ z = y)) = y :: b
    · right
      obtain ⟨b,hb⟩ := e
      exact ⟨by rintro ⟨a,ha⟩; rw [hb] at ha; exact ne.symm (List.cons.inj ha).1,h⟩
    · exact Or.inl ⟨e,h⟩
  · exact fun e => e.elim And.right And.right

private lemma wheelObstruction (k s : ℕ) (hs : 5 ≤ s) (ho : Odd s) :
    ¬ localRep k (wheelRel s) := by
  rintro ⟨w,_,all,adj,_⟩
  obtain ⟨p,q,hp⟩ := mem_iff_append.mp (all none)
  let C := fun (x : Option (Fin s)) (i : ℕ) => ((w.take i).count x : ℤ)
  let D := fun x i => C (some x) i - C (some x) p.length
  have hz : C none (p.length+1) = C none p.length + 1 := by
    simp [C,hp,List.take_append,take_of_length_le (Nat.le_succ p.length)]
  have hd : ∀ x : Fin s, C (some x) (p.length+1) = C (some x) p.length := by
    intro x
    simp [C,hp,List.take_append,take_of_length_le (Nat.le_succ p.length)]
  have bounds : ∀ x i, C none i - C none p.length - 1 ≤ D x i ∧ D x i ≤ C none i - C none p.length := by
    intro x i
    have h := (bothPhases w (some x) none (by simp)).mp
      ((adj (some x) none (by simp)).mp trivial)
    dsimp [D]
    have hh := hd x
    dsimp [C] at hz hh ⊢
    rcases h with h|h <;> have h1 := h i <;> have h2 := h p.length <;>
      have h3 := h (p.length+1) <;> omega
  have cmp : ∀ x y : Fin s, x ≠ y → (wheelRel s (some x) (some y) ↔
      (∀ i, D x i ≤ D y i) ∨ ∀ i, D y i ≤ D x i) := by
    intro x y hxy
    rw [adj _ _ (by simpa using hxy),bothPhases _ _ _ (by simpa using hxy)]
    constructor
    · rintro (h|h)
      · by_cases e : C (some x) p.length = C (some y) p.length
        · right; intro i; have hi := h i; dsimp [D,C] at *; omega
        · left; intro i; have hi := h i; have hl := h p.length; dsimp [D,C] at *; omega
      · by_cases e : C (some x) p.length = C (some y) p.length
        · left; intro i; have hi := h i; dsimp [D,C] at *; omega
        · right; intro i; have hi := h i; have hl := h p.length; dsimp [D,C] at *; omega
    · rintro (h|h)
      · have zero := h 0
        simp [D,C] at zero
        have diff : C (some x) p.length ≤ C (some y) p.length + 1 := by
          have := bounds x 0
          have := bounds y 0
          simp [D,C] at *; omega
        by_cases e : C (some x) p.length = C (some y) p.length
        · right; intro i; have := h i; have := bounds x i; have := bounds y i
          dsimp [D,C] at *; omega
        · left; intro i; have := h i; have := bounds x i; have := bounds y i
          dsimp [D,C] at *; omega
      · have zero := h 0
        simp [D,C] at zero
        have diff : C (some y) p.length ≤ C (some x) p.length + 1 := by
          have := bounds x 0
          have := bounds y 0
          simp [D,C] at *; omega
        by_cases e : C (some x) p.length = C (some y) p.length
        · left; intro i; have := h i; have := bounds x i; have := bounds y i
          dsimp [D,C] at *; omega
        · right; intro i; have := h i; have := bounds x i; have := bounds y i
          dsimp [D,C] at *; omega
  let v := fun i : ℕ => (⟨i%s, Nat.mod_lt _ (by omega)⟩ : Fin s)
  let F := fun i => ∀ j, D (v i) j ≤ D (v (i+1)) j
  have turn : ∀ i < s, F (i+1) ↔ ¬ F i := by
    intro i hi
    have m1 : (i+1)%s = if i+1 < s then i+1 else i+1-s := by
      split
      · exact Nat.mod_eq_of_lt (by omega)
      · rw [Nat.mod_eq_sub_mod (by omega), Nat.mod_eq_of_lt (by omega)]
    have m2 : (i+2)%s = if i+2 < s then i+2 else i+2-s := by
      split
      · exact Nat.mod_eq_of_lt (by omega)
      · rw [Nat.mod_eq_sub_mod (by omega),Nat.mod_eq_of_lt (by omega)]
    have m3 : (i+2+1)%s = if i+3 < s then i+3 else i+3-s := by
      split
      · exact Nat.mod_eq_of_lt (by omega)
      · rw [Nat.mod_eq_sub_mod (by omega),Nat.mod_eq_of_lt (by omega)]
    have e : ∀ j : ℕ, (v j).val = j%s := fun _ => rfl
    have ed : ∀ j, wheelRel s (some (v j)) (some (v (j+1))) := by
      intro j
      left
      simp only [e,Nat.mod_add_mod]
    have a := (cmp (v i) (v (i+1)) (by simp only [Ne,Fin.ext_iff,e,Nat.mod_eq_of_lt hi]; split_ifs at m1 m2 m3 <;> omega)).mp (ed i)
    have b := (cmp (v (i+1)) (v (i+2)) (by simp only [Ne,Fin.ext_iff,e]; split_ifs at m1 m2 m3 <;> omega)).mp (ed (i+1))
    have no := mt (cmp (v i) (v (i+2)) (by simp only [Ne,Fin.ext_iff,e,Nat.mod_eq_of_lt hi]; split_ifs at m1 m2 m3 <;> omega)).mpr
      (by simp only [wheelRel,e,Nat.mod_add_mod,Nat.mod_eq_of_lt hi]; split_ifs at m1 m2 m3 <;> omega)
    exact ⟨fun h g => no (Or.inl fun j => le_trans (g j) (h j)), fun h => b.resolve_right
      fun g => no (Or.inr fun j => le_trans (g j) ((a.resolve_left h) j))⟩
  have par : ∀ i ≤ s, F i ↔ if i%2 = 0 then F 0 else ¬ F 0 := by
    intro i hi
    induction i with
    | zero => simp
    | succ i ih =>
      rw [turn i hi,ih (by omega)]
      split_ifs <;> first | tauto | omega
  have endF : F s ↔ F 0 := by simp [F,v,Nat.mod_eq_of_lt (show 1 < s by omega)]
  have os := Nat.odd_iff.mp ho
  have e := par s le_rfl
  rw [if_neg (by omega),endF] at e
  exact iff_not_self e
open List

private lemma separated {V : Type} [DecidableEq V] (l : List ℕ) (f : ℕ → V)
    (ord : l.Pairwise (· < ·)) (x y : V) (_ne : x ≠ y) :
    (¬ ∃ a b : List V, ∃ v, (l.map f).filter (fun z => decide (z = x ∨ z = y)) =
      a ++ [v,v] ++ b) ↔
    ∀ p ∈ l, ∀ q ∈ l, p < q → f p = f q → (f p = x ∨ f p = y) →
      ∃ t ∈ l, p < t ∧ t < q ∧ (f t = x ∨ f t = y) ∧ f t ≠ f p := by
  let g := fun t => decide (f t = x ∨ f t = y)
  rw [filter_map]
  change (¬ ∃ a b : List V, ∃ v, (l.filter g).map f = a ++ [v,v] ++ b) ↔ _
  have sorted : (l.filter g).Pairwise (· < ·) := ord.filter _
  have between : ∀ a b p q, l.filter g = a ++ p :: q :: b →
      ¬ ∃ t ∈ l, p < t ∧ t < q ∧ (f t = x ∨ f t = y) ∧ f t ≠ f p := by
    rintro a b p q e ⟨t,ht,pt,tq,hit,_⟩
    have m := mem_filter.mpr (show t ∈ l ∧ g t = true from ⟨ht,decide_eq_true hit⟩)
    rw [e] at sorted m
    obtain ⟨_,hs,hcross⟩ := pairwise_append.mp sorted
    rcases mem_append.mp m with ha|hb
    · exact (not_lt_of_ge pt.le) (hcross _ ha _ (by simp))
    · have := (pairwise_cons.mp hs).2
      simp only [mem_cons] at hb
      rcases hb with rfl|rfl|hb
      · omega
      · omega
      · exact (not_lt_of_ge tq.le) ((pairwise_cons.mp this).1 _ hb)
  constructor
  · intro clean p hp q hq pq eq hit
    have mp : p ∈ l.filter g := mem_filter.mpr ⟨hp,decide_eq_true hit⟩
    have mq : q ∈ l.filter g := mem_filter.mpr ⟨hq,decide_eq_true (eq ▸ hit)⟩
    obtain ⟨a,b,e⟩ := mem_iff_append.mp mp
    rw [e] at sorted mq
    have qb : q ∈ b := by
      rcases mem_append.mp mq with m|m
      · have := (pairwise_append.mp sorted).2.2 q m p (by simp)
        omega
      · exact (mem_cons.mp m).resolve_left (by omega)
    have bn : b ≠ [] := ne_nil_of_mem qb
    obtain ⟨t,r,rfl⟩ := exists_cons_of_ne_nil bn
    have pt := (pairwise_cons.mp (pairwise_append.mp sorted).2.1).1 t (by simp)
    have tn : f t ≠ f p := by
      intro et
      exact clean ⟨a.map f,r.map f,f p,by simp [e,et]⟩
    have mt : t ∈ l.filter g := by rw [e]; simp
    obtain ⟨hl,hg⟩ := mem_filter.mp mt
    refine ⟨t,hl,pt,?_,of_decide_eq_true hg,tn⟩
    rcases mem_cons.mp qb with rfl|qr
    · exact (tn eq.symm).elim
    · exact (pairwise_cons.mp (pairwise_cons.mp (pairwise_append.mp sorted).2.1).2).1 _ qr
  · rintro sep ⟨a,b,v,h⟩
    obtain ⟨u,r,e,eu,er⟩ := map_eq_append_iff.mp h
    obtain ⟨d,z,ed,_,ez⟩ := map_eq_append_iff.mp eu
    obtain ⟨p,ps,ep,hp,eps⟩ := map_eq_cons_iff.mp ez
    obtain ⟨q,qs,eq,hq,eqs⟩ := map_eq_cons_iff.mp eps
    have nil : qs = [] := by simpa using eqs
    subst qs ps z u
    have mp : p ∈ l.filter g := by rw [e]; simp
    have mq : q ∈ l.filter g := by rw [e]; simp
    rw [e,append_assoc] at sorted
    have pq := (pairwise_cons.mp (pairwise_append.mp sorted).2.1).1 q (by simp)
    exact between d r p q (by simpa using e)
      (sep p (mem_filter.mp mp).1 q (mem_filter.mp mq).1 pq (hp.trans hq.symm)
        (of_decide_eq_true (mem_filter.mp mp).2))

private lemma wordOfTimes {V : Type} [Fintype V] [DecidableEq V]
    (k : ℕ) (hk : 2 ≤ k) (R : V → V → Prop) (r l h : V → ℕ)
    (inj : Function.Injective r) (lh : ∀ x, l x ≤ h x)
    (uniq : ∀ x y p, (p = l x ∨ p = h x) → (p = l y ∨ p = h y) → x = y)
    (edges : ∀ x y, x ≠ y → (R x y ↔
      (l x = h x ∨ (l x < l y ∧ l y < h x) ∨ (l x < h y ∧ h y < h x)) ∧
      (l y = h y ∨ (l y < l x ∧ l x < h y) ∨ (l y < h x ∧ h x < h y))))
    (blocks : ∀ t : ℕ, ∃ a b e : ℕ, ∀ x p, (p = l x ∨ p = h x) →
      (r x ≤ t ↔ (a ≤ p ∧ p ≤ b) ∨ p = e)) :
    localRep k R := by
  classical
  cases isEmpty_or_nonempty V with
  | inl emp =>
    exact ⟨[],Fintype.equivFin _,isEmptyElim,isEmptyElim,by simp⟩
  | inr non =>
    let A := (Finset.univ.image l) ∪ (Finset.univ.image h)
    let L := A.sort (· ≤ ·)
    have sorted : L.Pairwise (· < ·) := A.sortedLT_sort.pairwise
    have occurs : ∀ p, p ∈ L ↔ ∃ x, p = l x ∨ p = h x := by
      intro p
      simp [L,A,exists_or,eq_comm]
    have pick : ∀ p, ∃ x, p ∈ L → p = l x ∨ p = h x := by
      intro p
      by_cases hp : p ∈ L
      · obtain ⟨x,hx⟩ := (occurs p).mp hp
        exact ⟨x,fun _ => hx⟩
      · exact ⟨non.some,fun e => (hp e).elim⟩
    choose f hf using pick
    have atX : ∀ x p, (p = l x ∨ p = h x) → p ∈ L ∧ f p = x := by
      intro x p ep
      have m := (occurs p).mpr ⟨x,ep⟩
      exact ⟨m,uniq _ _ p (hf p m) ep⟩
    let B := Finset.univ.image r
    have cb : B.card = Fintype.card V := by simp [B,Finset.card_image_of_injective _ inj]
    let rank := (Equiv.ofInjective r inj).trans
      ((Equiv.setCongr (show Set.range r = ↑B by ext; simp [B])).trans
        (B.orderIsoOfFin cb).symm.toEquiv)
    have rankLe : ∀ x y, (rank x).val ≤ (rank y).val ↔ r x ≤ r y := by
      intro x y
      change rank x ≤ rank y ↔ _
      simp only [rank,Equiv.trans_apply,OrderIso.coe_toEquiv,OrderIso.le_iff_le]
      rfl
    refine ⟨L.map f,rank,fun x => mem_map.mpr ⟨l x,atX x _ (Or.inl rfl)⟩,?_,?_⟩
    · intro x y ne
      rw [separated L f sorted x y ne,edges x y ne]
      have gap : ∀ x y (_ : x ≠ y),
          (l x = h x ∨ (l x < l y ∧ l y < h x) ∨ (l x < h y ∧ h y < h x)) ↔
          ∀ p ∈ L, ∀ q ∈ L, p < q → f p = x → f q = x →
            ∃ t ∈ L, p < t ∧ t < q ∧ f t = y := by
        intro u v nu
        constructor
        · intro gap p hp q hq pq ep eq
          have l1 := hf p hp
          have l2 := hf q hq
          rw [ep] at l1
          rw [eq] at l2
          have hl := lh u
          rcases gap with e|e|e
          · omega
          · exact ⟨l v,(atX v _ (Or.inl rfl)).1,by omega,by omega,(atX v _ (Or.inl rfl)).2⟩
          · exact ⟨h v,(atX v _ (Or.inr rfl)).1,by omega,by omega,(atX v _ (Or.inr rfl)).2⟩
        · intro alt
          rcases (lh u).eq_or_lt with e|e
          · exact Or.inl e
          obtain ⟨t,mt,lt,gt,et⟩ := alt (l u) (atX u _ (Or.inl rfl)).1
            (h u) (atX u _ (Or.inr rfl)).1 e (atX u _ (Or.inl rfl)).2 (atX u _ (Or.inr rfl)).2
          have ht := hf t mt
          rw [et] at ht
          rcases ht with rfl|rfl
          · exact Or.inr (Or.inl ⟨lt,gt⟩)
          · exact Or.inr (Or.inr ⟨lt,gt⟩)
      rw [gap x y ne,gap y x ne.symm]
      constructor
      · rintro ⟨a,b⟩ p hp q hq pq eq (e|e)
        · obtain ⟨t,m,pt,tq,et⟩ := a p hp q hq pq e (eq.symm.trans e)
          exact ⟨t,m,pt,tq,Or.inr et,by rw [et,e]; exact ne.symm⟩
        · obtain ⟨t,m,pt,tq,et⟩ := b p hp q hq pq e (eq.symm.trans e)
          exact ⟨t,m,pt,tq,Or.inl et,by rw [et,e]; exact ne⟩
      · intro sep
        constructor
        · intro p hp q hq pq ep eq
          obtain ⟨t,m,pt,tq,et,nt⟩ := sep p hp q hq pq (ep.trans eq.symm) (Or.inl ep)
          exact ⟨t,m,pt,tq,et.resolve_left (by rw [ep] at nt; exact nt)⟩
        · intro p hp q hq pq ep eq
          obtain ⟨t,m,pt,tq,et,nt⟩ := sep p hp q hq pq (ep.trans eq.symm) (Or.inr ep)
          exact ⟨t,m,pt,tq,et.resolve_right (by rw [ep] at nt; exact nt)⟩
    · intro i
      let S := (Finset.range (L.map f).length).filter fun j =>
        (∃ x, (L.map f)[j]? = some x ∧ (rank x).val < i) ∧
        (j = 0 ∨ ∀ y, (L.map f)[j-1]? = some y → i ≤ (rank y).val)
      change S.card ≤ k
      by_cases ne : S.Nonempty
      · obtain ⟨j,hj⟩ := ne
        let D := Finset.univ.filter fun x => (rank x).val < i
        obtain ⟨x,_,hx⟩ := (Finset.mem_filter.mp hj).2.1
        obtain ⟨u,hu,mu⟩ := D.exists_max_image r ⟨x,Finset.mem_filter.mpr ⟨Finset.mem_univ _,hx⟩⟩
        obtain ⟨a,b,e,band⟩ := blocks (r u)
        have marked : ∀ z ∈ L, (rank (f z)).val < i ↔ (a ≤ z ∧ z ≤ b) ∨ z = e := by
          intro z hz
          rw [← band (f z) z (hf z hz)]
          exact ⟨fun h => mu _ (Finset.mem_filter.mpr ⟨Finset.mem_univ _,h⟩),
            fun h => lt_of_le_of_lt ((rankLe _ _).mpr h) (Finset.mem_filter.mp hu).2⟩
        have info : ∀ j ∈ S, ∃ hj : j < L.length, ((a ≤ L[j] ∧ L[j] ≤ b) ∨ L[j] = e) ∧
            (0 < j → ¬ (a ≤ L[j-1] ∧ L[j-1] ≤ b)) := by
          intro z hz
          obtain ⟨h,⟨v,hv,lv⟩,prev⟩ := Finset.mem_filter.mp hz
          have h' : z < L.length := by simpa using h
          have ev : f L[z] = v := by simpa [getElem?_eq_getElem h'] using hv
          refine ⟨h',(marked _ (getElem_mem h')).mp (by rw [ev]; exact lv),?_⟩
          intro nz hmid
          have hz' : z-1 < L.length := by omega
          have lower := prev.resolve_left (by omega) (f L[z-1]) (by simp [getElem?_eq_getElem hz'])
          exact (not_lt_of_ge lower) ((marked _ (getElem_mem hz')).mpr (Or.inl hmid))
        have diff : ∀ p ∈ S, ∀ q ∈ S, p < q →
            (L[p]?.getD 0 = e) ≠ (L[q]?.getD 0 = e) := by
          intro p mp q mq pq
          obtain ⟨hp,mp',_⟩ := info p mp
          obtain ⟨hq,mq',prev⟩ := info q mq
          simp only [getElem?_eq_getElem hp,getElem?_eq_getElem hq,Option.getD_some]
          have ep := pairwise_iff_getElem.mp sorted p q hp hq pq
          have hq' : q-1 < L.length := by omega
          have le : L[p] ≤ L[q-1] := by
            rcases lt_or_eq_of_le (show p ≤ q-1 by omega) with h|h
            · exact (pairwise_iff_getElem.mp sorted _ _ hp hq' h).le
            · simp [h]
          have lt := pairwise_iff_getElem.mp sorted _ _ hq' hq (show q-1 < q by omega)
          specialize prev (by omega)
          intro eq
          rcases mp' with mp'|mp'
          · rcases mq' with mq'|mq'
            · exact prev ⟨le_trans mp'.1 le,lt.le.trans mq'.2⟩
            · exact ep.ne ((eq.mpr mq').trans mq'.symm)
          · exact ep.ne (mp'.trans (eq.mp mp').symm)
        have bound : S.card ≤ (Finset.univ : Finset Bool).card := by
          apply Finset.card_le_card_of_injOn (fun p => decide (L[p]?.getD 0 = e))
          · exact fun _ _ => Finset.mem_univ _
          · intro p mp q mq eq
            have iff' := decide_eq_decide.mp eq
            rcases lt_trichotomy p q with h|h|h
            · exact (diff p mp q mq h (propext iff')).elim
            · exact h
            · exact (diff q mq p mp h (propext iff'.symm)).elim
        exact bound.trans (by simpa using hk)
      · simp [Finset.not_nonempty_iff_eq_empty.mp ne]

private lemma rimWord {V : Type} [Fintype V] [DecidableEq V]
    (k s : ℕ) (hk : 2 ≤ k) (hs : 5 ≤ s) (r : V → ℕ)
    (inj : Function.Injective r) (bd : ∀ x, r x < s) :
    localRep k (fun x y => (r x+1)%s = r y ∨ (r y+1)%s = r x) := by
  let l := fun x => if r x = 0 then 2 else 2*r x-1
  let h := fun x => if r x + 1 = s then 2*r x-1 else 2*r x+2
  apply wordOfTimes k hk _ r l h inj
  · intro x
    have := bd x
    dsimp [l,h]
    split_ifs <;> omega
  · intro x y p hx hy
    apply inj
    dsimp [l,h] at hx hy
    split_ifs at hx hy <;> omega
  · intro x y ne
    have nx := bd x
    have ny := bd y
    have nxy := inj.ne ne
    have mod : ∀ z, r z < s → (r z + 1)%s = if r z+1 = s then 0 else r z+1 := by
      intro z hz
      split
      · simp [*]
      · exact Nat.mod_eq_of_lt (by omega)
    rw [mod x nx,mod y ny]
    dsimp only [l,h]
    split_ifs <;> omega
  · intro t
    refine ⟨0,2*t,2*t+2,?_⟩
    intro x p hp
    dsimp [l,h] at hp
    split_ifs at hp <;> omega

private lemma fanWord {V : Type} [Fintype V] [DecidableEq V]
    (k s : ℕ) (hk : 2 ≤ k) (r : V → ℕ)
    (inj : Function.Injective r) (bd : ∀ x, r x < s) :
    ∀ R : V → V → Prop, (∀ x y, x ≠ y → (R x y ↔
      r x = 0 ∨ r y = 0 ∨ r x+1 = r y ∨ r y+1 = r x)) → localRep k R := by
  intro R rel
  let m := 2*s+4
  let l := fun x => if r x = 0 then m else if r x%2 = 0 then m-(2*r x+3) else m-(2*r x-1)
  let h := fun x => if r x = 0 then m else if r x%2 = 0 then m+(2*r x-1) else m+(2*r x+3)
  apply wordOfTimes k hk _ r l h inj
  · intro x
    have := bd x
    dsimp [l,h,m]
    split_ifs <;> omega
  · intro x y p hx hy
    have := bd x
    have := bd y
    apply inj
    dsimp [l,h,m] at hx hy
    split_ifs at hx hy <;> omega
  · intro x y ne
    rw [rel x y ne]
    have nx := bd x
    have ny := bd y
    have nxy := inj.ne ne
    dsimp only [l,h,m]
    split_ifs <;> omega
  · intro t
    by_cases ht : t = 0
    · subst t
      refine ⟨m,m,m,?_⟩
      intro x p hp
      have := bd x
      dsimp [l,h,m] at hp ⊢
      split_ifs at hp <;> omega
    refine ⟨if t%2 = 0 then m-(2*t-1) else m-(2*t+1),
      if t%2 = 0 then m+(2*t+1) else m+(2*t-1),if t%2 = 0 then m-(2*t+3) else m+(2*t+3),?_⟩
    intro x p hp
    have := bd x
    dsimp [l,h,m] at hp ⊢
    split_ifs at hp ⊢ <;> omega

theorem oddWheelMinimal (k s : ℕ) (hk : 2 ≤ k) (hs : 5 ≤ s) (ho : Odd s) :
    ¬ localRep k (wheelRel s) ∧
      ∀ U : Finset (Option (Fin s)), U ≠ Finset.univ →
        localRep k (fun x y : ↥U => wheelRel s x.val y.val) := by
  classical
  refine ⟨wheelObstruction k s hs ho,?_⟩
  intro U hu
  by_cases hub : none ∈ U
  · obtain ⟨a,ha⟩ : ∃ a : Fin s, some a ∉ U := by
      by_contra! h
      apply hu
      ext z
      cases z <;> simp [hub,h]
    let rot := fun x : Fin s => if a.val < x.val then x.val-a.val else x.val+s-a.val
    let r := fun x : ↥U => x.val.elim 0 rot
    have off : ∀ x : Fin s, some x ∈ U → x.val ≠ a.val := by
      intro x hx e
      exact ha (Fin.ext e ▸ hx)
    have inj : Function.Injective r := by
      rintro ⟨_|x,hx⟩ ⟨_|y,hy⟩ e
      · rfl
      · have := off y hy
        simp [r,rot] at e; split_ifs at e <;> omega
      · have := off x hx
        simp [r,rot] at e; split_ifs at e <;> omega
      · apply Subtype.ext
        simp [r,rot] at e ⊢
        split_ifs at e <;> omega
    have bd : ∀ x, r x < s := by
      rintro ⟨_|x,hx⟩
      · simp [r]; omega
      · have := off x hx
        simp [r,rot]; split <;> omega
    apply fanWord k s hk r inj bd
    intro x y ne
    have step : ∀ x : Fin s, (x.val+1)%s = if x.val+1 = s then 0 else x.val+1 := by
      intro x
      split
      · simp [*]
      · exact Nat.mod_eq_of_lt (by omega)
    rcases x with ⟨_|x,hx⟩ <;> rcases y with ⟨_|y,hy⟩
    · exact (ne rfl).elim
    · simp [wheelRel,r]
    · simp [wheelRel,r]
    · have nx := off x hx
      have ny := off y hy
      simp only [wheelRel,step,r,Option.elim,rot]
      split_ifs <;> omega
  · have only : ∀ x : ↥U, ∃ a, x.val = some a := by
      rintro ⟨_|x,hx⟩
      · exact (hub hx).elim
      · exact ⟨x,rfl⟩
    choose label lab using only
    have inj : Function.Injective (fun x => (label x).val) := by
      intro x y e
      exact Subtype.ext ((lab x).trans ((congrArg some (Fin.ext e)).trans (lab y).symm))
    have eq : (fun x y : ↥U => wheelRel s x.val y.val) =
        (fun x y => ((label x).val+1)%s = (label y).val ∨ ((label y).val+1)%s = (label x).val) := by
      funext x y
      rw [lab x,lab y]
      rfl
    rw [eq]
    exact rimWord k s hk hs _ inj fun x => (label x).isLt

#print axioms oddWheelMinimal

