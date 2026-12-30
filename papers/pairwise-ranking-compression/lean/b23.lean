-- Sharp additive loss for pairwise proportionality in ranking compression — Theorem 1.
import Mathlib

def voteCount {m n : ℕ} (P : Fin n → Equiv.Perm (Fin m)) (x y : Fin m) : ℕ :=
  (Finset.univ.filter fun i => P i x < P i y).card

def worksForProfiles (n k r : ℕ) : Prop :=
  ∀ m : ℕ, 1 ≤ m → ∀ P : Fin n → Equiv.Perm (Fin m),
    ∃ Q : Fin k → Equiv.Perm (Fin m), ∀ x y, x ≠ y →
      k * voteCount P x y / n ≤ voteCount Q x y + r

private lemma triangleBound {C : Type} [Fintype C] (t : Finset C) :
    ∃ m : ℕ, 0 < m ∧ ∀ s : Finset ℕ, m ≤ s.card → ∀ c : ℕ → ℕ → C,
      (∀ x ∈ s, ∀ y ∈ s, x < y → c x y ∈ t) →
      ∃ x ∈ s, ∃ y ∈ s, ∃ z ∈ s, x < y ∧ y < z ∧ c x y = c x z ∧ c x y = c y z := by
  classical
  induction t using Finset.strongInductionOn with
  | _ t ih =>
    by_cases ht : t.Nonempty
    · choose m hm aux using fun i : ↥t => ih (t.erase i.val) (Finset.erase_ssubset i.property)
      let M := ∑ i, m i
      refine ⟨t.card * M + 1,by omega,?_⟩
      intro s hs c hc
      have hs' := Finset.card_pos.mp (show 0 < s.card by omega)
      let x := s.min' hs'
      have hx := s.min'_mem hs'
      have lt (y) (hy : y ∈ s.erase x) : x < y :=
        lt_of_le_of_ne (s.min'_le y (Finset.mem_of_mem_erase hy)) (Finset.ne_of_mem_erase hy).symm
      obtain ⟨a,ha,hcard⟩ := Finset.exists_le_card_fiber_of_mul_le_card_of_maps_to
        (s := s.erase x) (t := t) (f := c x) (n := M)
        (fun y hy => hc x hx y (Finset.mem_of_mem_erase hy) (lt y hy)) ht
        (by rw [Finset.card_erase_of_mem hx]; omega)
      let U := (s.erase x).filter fun y => c x y = a
      have mem (y) (hy : y ∈ U) := Finset.mem_of_mem_erase (Finset.mem_filter.mp hy).1
      by_cases he : ∃ y ∈ U, ∃ z ∈ U, y < z ∧ c y z = a
      · obtain ⟨y,hy,z,hz,hyz,e⟩ := he
        exact ⟨x,hx,y,mem y hy,z,mem z hz,lt y (Finset.mem_filter.mp hy).1,hyz,
          (Finset.mem_filter.mp hy).2.trans (Finset.mem_filter.mp hz).2.symm,
          (Finset.mem_filter.mp hy).2.trans e.symm⟩
      · have hma : m ⟨a,ha⟩ ≤ M := Finset.single_le_sum (fun i _ => Nat.zero_le (m i))
            (Finset.mem_univ _)
        obtain ⟨u,hu,v,hv,w,hw,h'⟩ := aux ⟨a,ha⟩ U (hma.trans hcard) c (by
          intro y hy z hz hyz
          exact Finset.mem_erase.mpr ⟨fun e => he ⟨y,hy,z,hz,hyz,e⟩, hc y (mem y hy) z (mem z hz) hyz⟩)
        exact ⟨u,mem u hu,v,mem v hv,w,mem w hw,h'⟩
    · refine ⟨2,by decide,?_⟩
      intro s hs c hc
      obtain ⟨x,hx,y,hy,hxy⟩ := Finset.one_lt_card.mp hs
      rcases hxy.lt_or_gt with h | h
      · exact (ht ⟨_,hc x hx y hy h⟩).elim
      · exact (ht ⟨_,hc y hy x hx h⟩).elim

private lemma triangle {C : Type} [Fintype C] :
    ∃ m : ℕ, 0 < m ∧ ∀ c : ℕ → ℕ → C, ∃ g : Fin 3 → ℕ, StrictMono g ∧
      (∀ i, g i < m) ∧ ∀ i j, i < j → c (g i) (g j) = c (g 0) (g 1) := by
  obtain ⟨m,hm,H⟩ := triangleBound (Finset.univ : Finset C)
  refine ⟨m,hm,fun c => ?_⟩
  obtain ⟨x,hx,y,hy,z,hz,hxy,hyz,e,e'⟩ :=
    H (Finset.range m) (by simp) c (by intros; simp)
  simp only [Finset.mem_range] at hx hy hz
  refine ⟨![x,y,z],?_,?_,?_⟩
  · intro i j; fin_cases i <;> fin_cases j <;> simp <;> omega
  · intro i; fin_cases i <;> simp_all
  · intro i j; fin_cases i <;> fin_cases j <;> simp [e.symm,e'.symm]

private lemma grid {I C : Type} [Fintype I] [DecidableEq I] [Fintype C] (s : Finset I) :
    ∃ m : ℕ, 0 < m ∧ ∀ c : (I → ℕ) → (I → ℕ) → C,
      ∃ g : I → Fin 3 → ℕ, (∀ i, StrictMono (g i)) ∧ (∀ i j, g i j < m) ∧
      ∀ x y u v : I → Fin 3, (∀ i ∈ s, x i ≠ y i ∧ u i ≠ v i ∧ (x i < y i ↔ u i < v i)) →
        c (fun i => if i ∈ s then g i (x i) else 0) (fun i => if i ∈ s then g i (y i) else 0) =
        c (fun i => if i ∈ s then g i (u i) else 0) (fun i => if i ∈ s then g i (v i) else 0) := by
  classical
  induction s using Finset.induction_on generalizing C with
  | empty => exact ⟨3, by decide, fun _ => ⟨fun _ j => j.val, fun _ => fun _ _ h => h,
      fun _ j => j.isLt, by simp⟩⟩
  | @insert i s hi ih =>
    obtain ⟨m,hm,H⟩ := ih (C := C × C)
    let A := I → Fin m
    obtain ⟨l,hl,T⟩ := triangle (C := A → A → C × C)
    refine ⟨max m l,by omega,fun c => ?_⟩
    let F := fun (a : ℕ) (x : I → ℕ) (j : I) => if j = i then a else x j
    let pair := fun (a b : ℕ) (x y : I → ℕ) => (c (F a x) (F b y),c (F b x) (F a y))
    obtain ⟨g,hg,hgm,hg'⟩ := T (fun a b x y => pair a b (fun j => (x j).val) (fun j => (y j).val))
    obtain ⟨f,hf,hfm,hf'⟩ := H (pair (g 0) (g 1))
    let G := fun j => if j = i then g else f j
    let r := fun (x : I → Fin 3) j => if j ∈ s then f j (x j) else 0
    have key (x y : I → Fin 3) (h : x i ≠ y i) :
        c (fun j => if j ∈ insert i s then G j (x j) else 0)
          (fun j => if j ∈ insert i s then G j (y j) else 0) =
        if x i < y i then (pair (g 0) (g 1) (r x) (r y)).1 else
          (pair (g 0) (g 1) (r x) (r y)).2 := by
      have eq (z : I → Fin 3) : (fun j => if j ∈ insert i s then G j (z j) else 0) =
          F (g (z i)) (r z) := by
        funext j; by_cases hj : j = i <;> simp [G,F,r,hj]
      rw [eq,eq]
      have bnd (z : I → Fin 3) (j) : r z j < m := by unfold r; split; exact hfm _ _; exact hm
      let X : A := fun j => ⟨r x j,bnd x j⟩
      let Y : A := fun j => ⟨r y j,bnd y j⟩
      split
      · exact congrArg Prod.fst (congrFun (congrFun (hg' _ _ ‹_›) X) Y)
      · exact congrArg Prod.snd (congrFun (congrFun (hg' _ _ (lt_of_le_of_ne
          (le_of_not_gt ‹_›) (Ne.symm h))) X) Y)
    refine ⟨G,fun j => by unfold G; split; exact hg; exact hf _,fun j a => ?_,?_⟩
    · unfold G; split
      · exact lt_of_lt_of_le (hgm a) (le_max_right _ _)
      · exact lt_of_lt_of_le (hfm j a) (le_max_left _ _)
    · intro x y u v h
      obtain ⟨h1,h2,h3⟩ := h i (by simp)
      rw [key x y h1,key u v h2, show pair (g 0) (g 1) (r x) (r y) =
        pair (g 0) (g 1) (r u) (r v) from hf' x y u v (fun j hj => h j (by simp [hj]))]
      simp only [h3]

private lemma signedRule {n : ℕ} (hn : 0 < n) {α : Type} [LinearOrder α]
    (R : (Fin n → Fin 3) → α) (W : Finset (Fin n) → Prop)
    (h : ∀ x y : Fin n → Fin 3, (∀ i, x i ≠ y i) →
      (R x < R y ↔ W (Finset.univ.filter fun i => x i < y i)))
    (hi : Function.Injective R) :
    ∃ i : Fin n, ∃ d : Bool, ∀ S, W S ↔ (i ∈ S ↔ d = true) := by
  classical
  let X := fun (S : Finset (Fin n)) (i : Fin n) => if i ∈ S then (0 : Fin 3) else 2
  let Y := fun (_ : Fin n) => (1 : Fin 3)
  have ne (S) (i) : X S i ≠ Y i := by simp [X,Y]; split <;> decide
  have comp (S : Finset (Fin n)) : W Sᶜ ↔ ¬ W S := by
    have a := h (X S) Y (ne S)
    have b := h Y (X S) (fun i => (ne S i).symm)
    have eq : (Finset.univ.filter fun i => X S i < Y i) = S := by
      ext i; by_cases hi' : i ∈ S <;> simp [X,Y,hi']
    have eq' : (Finset.univ.filter fun i => Y i < X S i) = Sᶜ := by
      ext i; by_cases hi' : i ∈ S <;> simp [X,Y,hi']
    rw [eq] at a
    rw [eq'] at b
    have le : R (X S) ≠ R Y := fun e => ne S ⟨0,hn⟩ (congrFun (hi e) _)
    rw [← b,← a,not_lt,le_iff_lt_or_eq]
    simp [Ne.symm le]
  have inter {β : Type} [LinearOrder β] (U : Finset (Fin n) → Prop) (r : (Fin n → Fin 3) → β)
      (h : ∀ x y : Fin n → Fin 3, (∀ i, x i ≠ y i) →
        (r x < r y ↔ U (Finset.univ.filter fun i => x i < y i))) (S T : Finset (Fin n)) (hs : U S) (ht : U T) : U (S ∩ T) := by
    let z := fun i => if i ∈ T then (if i ∈ S then (2 : Fin 3) else 1) else 0
    let x := fun i => if i ∈ S then (if i ∈ T then (0 : Fin 3) else 1) else
      2
    let y := fun i => if i ∈ S then (if i ∈ T then (1 : Fin 3) else 2) else
      (if i ∈ T then 0 else 1)
    have a : r x < r y := by
      rw [h x y (by intro i; unfold x y; split_ifs <;> decide)]
      convert hs using 1
      ext i; by_cases e : i ∈ S <;> by_cases f : i ∈ T <;> simp [x,y,e,f]
    have b : r y < r z := by
      rw [h y z (by intro i; unfold y z; split_ifs <;> decide)]
      convert ht using 1
      ext i; by_cases e : i ∈ S <;> by_cases f : i ∈ T <;> simp [y,z,e,f]
    have c := (h x z (by intro i; unfold x z; split_ifs <;> decide)).mp (a.trans b)
    convert c using 1
    ext i; by_cases e : i ∈ S <;> by_cases f : i ∈ T <;> simp [x,z,e,f]
  have pick (U : Finset (Fin n) → Prop) (full : U Finset.univ)
      (co : ∀ S, U Sᶜ ↔ ¬ U S) (cl : ∀ S T, U S → U T → U (S ∩ T)) :
      ∃ i, ∀ S, U S ↔ i ∈ S := by
    have empty : ¬ U ∅ := by simpa using (co Finset.univ).trans (by simp [full] : ¬ U Finset.univ ↔ False)
    by_contra! bad
    have ex (i : Fin n) : ∃ S, U S ∧ i ∉ S := by
      by_contra! hu
      obtain ⟨S,hs⟩ := bad i
      by_cases hs' : U S
      · exact hs.elim (fun a => a.2 (hu S hs')) (fun a => a.1 hs')
      · have a := hu Sᶜ ((co S).mpr hs')
        exact hs.elim (fun u => hs' u.1) (fun u => (Finset.mem_compl.mp a) u.2)
    have shrink (s : Finset (Fin n)) : ∃ S, U S ∧ ∀ i ∈ s, i ∉ S := by
      induction s using Finset.induction_on with
      | empty => exact ⟨_,full,by simp⟩
      | @insert i s _ ih =>
        obtain ⟨A,ha,hA⟩ := ih
        obtain ⟨B,hb,hB⟩ := ex i
        exact ⟨_,cl A B ha hb,by simp; grind⟩
    obtain ⟨S,hs,hS⟩ := shrink Finset.univ
    exact empty ((Finset.eq_empty_of_forall_notMem (fun i => hS i (Finset.mem_univ _))) ▸ hs)
  by_cases full : W Finset.univ
  · obtain ⟨i,hi'⟩ := pick W full comp (inter W R h)
    exact ⟨i,true,by simp [hi']⟩
  · have flip := inter (fun S => ¬ W S) (fun x => OrderDual.toDual (R x)) (by
      intro x y hxy
      change R y < R x ↔ ¬ W _
      rw [← h x y hxy,not_lt,le_iff_lt_or_eq]
      have ne' : R y ≠ R x := fun e => hxy ⟨0,hn⟩ (congrFun (hi e.symm) _)
      simp [ne'])
    obtain ⟨i,hi'⟩ := pick (fun S => ¬ W S) full (by intro S; simp [comp]) flip
    exact ⟨i,false,fun S => by specialize hi' S; simp; tauto⟩

private lemma lossCount {n k r : ℕ} (hn : 0 < n) (hk : k ≤ n)
    (p : Fin k → Fin n) (d : Fin k → Bool)
    (h : ∀ S : Finset (Fin n), k * S.card / n ≤
      (Finset.univ.filter fun j => (p j ∈ S ↔ d j = true)).card + r) :
    min (k / 2) (k * (n-k) / n) ≤ r := by
  classical
  let F := fun i => ((Finset.univ.filter fun j => p j = i).filter fun j => d j = true).card
  let B := fun i => ((Finset.univ.filter fun j => p j = i).filter fun j => d j ≠ true).card
  let S := Finset.univ.filter fun i => F i ≤ B i
  let a := fun i => if i ∈ S then 0 else 1
  let b := fun i => if i ∈ S then F i else B i
  let M := max (2*k) n
  have bd (i) : 2*k*a i + 2*n*b i ≤ M * (F i + B i) := by
    have e : i ∈ S ↔ F i ≤ B i := by simp [S]
    have m1 : 2*k ≤ M := le_max_left _ _
    have m2 : n ≤ M := le_max_right _ _
    unfold a b
    by_cases hi : i ∈ S
    · simp only [if_pos hi]
      have := Nat.mul_le_mul_left M ((e.mp hi))
      nlinarith
    · simp only [if_neg hi]
      have := Nat.mul_le_mul_left M (show 1+B i ≤ F i by have := mt e.mpr hi; omega)
      nlinarith
  have A : ∑ i, a i = n - S.card := by
    have ee (i) : a i = if i ∈ Sᶜ then 1 else 0 := by simp [a]
    simp only [ee, Finset.sum_boole,Finset.filter_mem_eq_inter,Finset.univ_inter,Nat.cast_id,Finset.card_compl,Fintype.card_fin]
  have T : ∑ i, (F i + B i) = k := by
    have ee (i) : F i + B i = (Finset.univ.filter fun j => p j = i).card :=
      Finset.card_filter_add_card_filter_not _
    simp_rw [ee]
    simpa using Finset.sum_fiberwise Finset.univ p (fun _ => (1 : ℕ))
  have U : ∑ i, b i = (Finset.univ.filter fun j => (p j ∈ S ↔ d j = true)).card := by
    have ee (i) : b i = ((Finset.univ.filter fun j => p j = i).filter
        fun j => (p j ∈ S ↔ d j = true)).card := by
      unfold b F B
      split <;> congr 1 <;> ext j <;> simp <;> grind
    simp_rw [ee,Finset.card_filter]
    exact Finset.sum_fiberwise Finset.univ p (fun j => if (p j ∈ S ↔ d j = true) then 1 else 0)
  have e := Finset.sum_le_sum (s := Finset.univ) (fun i _ => bd i)
  rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum, ← Finset.mul_sum, A, T, U] at e
  have v := h S
  have hs := Finset.card_le_univ S
  rw [Fintype.card_fin] at hs
  rw [Nat.div_le_iff_le_mul hn] at v
  have v' : k*S.card + 1 ≤ ((Finset.univ.filter fun j => (p j ∈ S ↔ d j = true)).card + r)*n+n := by omega
  have eq : k * (n - S.card) = k*n - k*S.card := Nat.mul_sub _ _ _
  have eq' : k * (n-k) = k*n - k*k := Nat.mul_sub _ _ _
  have kk : k*S.card ≤ k*n := Nat.mul_le_mul_left k hs
  have kk' : k*k ≤ k*n := Nat.mul_le_mul_left k hk
  by_cases hk2 : 2*k ≤ n
  · rw [show M = n from max_eq_right hk2] at e
    apply min_le_of_left_le
    by_contra! hr
    have he := Nat.mul_le_mul_right n (show 2*(r+1) ≤ k by omega)
    nlinarith [show k*S.card + k*(n-S.card) = k*n by omega]
  · rw [show M = 2*k from max_eq_left (by omega)] at e
    apply min_le_of_right_le
    rw [Nat.div_le_iff_le_mul hn]
    suffices hh : k*(n-k)+1 ≤ r*n+n by omega
    nlinarith [show k*S.card + k*(n-S.card) = k*n by omega,
      show k*k + k*(n-k) = k*n by omega]

private lemma rankingLower {n k r : ℕ} (hn : 0 < n) (hk : k ≤ n)
    (h : worksForProfiles n k r) : min (k / 2) (k * (n-k) / n) ≤ r := by
  classical
  let I := Fin n
  let C := Fin k → Bool
  obtain ⟨m,hm,H⟩ := grid (I := Fin n) (C := Fin k → Bool) Finset.univ
  let A := Fin n → Fin m
  let N := Fintype.card A
  let e := (Fintype.equivFin A).symm
  have hN : 1 ≤ N := by
    let v : A := fun _ => ⟨0,hm⟩
    exact Fintype.card_pos_iff.mpr ⟨v⟩
  let pos := fun (i : Fin n) (a : Fin N) => toLex (e a i, a)
  have pinj (i) : Function.Injective (pos i) := by
    intro x y he
    exact congrArg (fun z : Fin m ×ₗ Fin N => (ofLex z).2) he
  let U := fun i => Finset.univ.image (pos i)
  have sz (i) : (U i).card = N := by simp [U,Finset.card_image_of_injective _ (pinj i)]
  let rank := fun i => (U i).orderIsoOfFin (sz i)
  let p := fun i a => (rank i).symm (⟨pos i a,Finset.mem_image.mpr ⟨_,Finset.mem_univ _,rfl⟩⟩ : ↥(U i))
  have inj (i) : Function.Injective (p i) := by
    intro x y eq
    exact pinj i (congrArg Subtype.val ((rank i).symm.injective eq))
  let P := fun i => Equiv.ofBijective (p i) (Finite.injective_iff_bijective.mp (inj i))
  obtain ⟨Q,hQ⟩ := h N hN P
  let clip := fun (x : Fin n → ℕ) => e.symm (fun i => ⟨x i % m, Nat.mod_lt _ hm⟩)
  obtain ⟨g,hg,bnd,Hg⟩ := H (fun x y j => decide (Q j (clip x) < Q j (clip y)))
  let G := fun (x : Fin n → Fin 3) => clip (fun i => g i (x i))
  have Gval (x i) : (e (G x) i).val = g i (x i) := by simp [G,clip,Nat.mod_eq_of_lt (bnd _ _)]
  have Gin : Function.Injective G := by
    intro x y eq
    funext i
    apply (hg i).injective
    rw [← Gval, ← Gval, eq]
  let X := fun (S : Finset (Fin n)) (i : Fin n) => if i ∈ S then (0 : Fin 3) else 2
  let Y := fun (_ : Fin n) => (1 : Fin 3)
  let W := fun j (S : Finset (Fin n)) => Q j (G (X S)) < Q j (G Y)
  have rule (j : Fin k) (x y : Fin n → Fin 3) (hne : ∀ i, x i ≠ y i) :
      Q j (G x) < Q j (G y) ↔ W j (Finset.univ.filter fun i => x i < y i) := by
    let S := Finset.univ.filter fun i => x i < y i
    have eq := congrFun (Hg x y (X S) Y (by
      intro i _
      refine ⟨hne i,?_,?_⟩ <;> by_cases hxy : x i < y i <;> simp [S,X,Y,hxy])) j
    simpa [G,W,S] using eq
  choose p' d hd using fun j => signedRule hn (fun x => Q j (G x)) (W j) (rule j)
    ((Q j).injective.comp Gin)
  apply lossCount hn hk p' d
  intro S
  have eP : voteCount P (G (X S)) (G Y) = S.card := by
    unfold voteCount
    congr 1
    ext i
    have lt (x y : Fin n → Fin 3) (hlt : x i < y i) : P i (G x) < P i (G y) := by
      apply (rank i).symm.lt_iff_lt.mpr
      change pos i (G x) < pos i (G y)
      apply Prod.Lex.left
      change (e (G x) i).val < (e (G y) i).val
      rw [Gval,Gval]
      exact hg i hlt
    by_cases hi : i ∈ S
    · simp [hi,lt (X S) Y (by simp [X,Y,hi])]
    · simp [hi,not_lt.mpr (lt Y (X S) (by simp [X,Y,hi])).le]
  have eQ : voteCount Q (G (X S)) (G Y) =
      (Finset.univ.filter fun j => (p' j ∈ S ↔ d j = true)).card := by
    unfold voteCount
    congr 1
    ext j
    simp only [Finset.mem_filter,Finset.mem_univ,true_and]
    exact hd j S
  rw [← eP,← eQ]
  exact hQ _ _ (fun eq => by
    have he := congrFun (Gin eq) (⟨0,hn⟩ : Fin n)
    unfold X Y at he
    split at he <;> contradiction)

private lemma capVotes {m n : ℕ} (P : Fin n → Equiv.Perm (Fin m)) (x y : Fin m) :
    voteCount P x y ≤ n := by
  simpa [voteCount] using Finset.card_filter_le (Finset.univ : Finset (Fin n)) (fun i => P i x < P i y)

private lemma rankingUpper {n k : ℕ} (hk : 1 ≤ k) (hn : k ≤ n) :
    worksForProfiles n k (min (k / 2) (k * (n-k) / n)) := by
  classical
  have pos : 0 < n := by omega
  intro m _ P
  rcases le_total (k / 2) (k * (n-k) / n) with h | h
  · rw [min_eq_left h]
    let R := P ⟨0,pos⟩
    let Q : Fin k → Equiv.Perm (Fin m) := fun i => if i.val < k / 2 then R.trans Fin.revPerm else R
    refine ⟨Q,fun x y hxy => ?_⟩
    have low : (if R x < R y then k - k/2 else k/2) ≤ voteCount Q x y := by
      let d := if R x < R y then k - k/2 else k/2
      let f := fun i : Fin d => if R x < R y then (⟨i.val+k/2,by have := i.isLt; unfold d at this; split at this <;> omega⟩ : Fin k) else ⟨i.val,by have := i.isLt; unfold d at this; split at this <;> omega⟩
      have hf : Function.Injective f := by
        intro a b h'
        have := congrArg Fin.val h'
        unfold f at this; split at this <;> simp at this <;> exact Fin.ext this
      have sub : Finset.univ.image f ⊆ Finset.univ.filter (fun i => Q i x < Q i y) := by
        apply Finset.image_subset_iff.mpr
        intro i _
        have hlt := i.isLt
        unfold d at hlt
        by_cases e : R x < R y
        · simp [Q,f,e]
        · have ey := lt_of_le_of_ne (le_of_not_gt e) (Ne.symm (R.injective.ne hxy))
          have hlt' : i.val < k/2 := by simpa [e] using hlt
          apply Finset.mem_filter.mpr
          refine ⟨Finset.mem_univ _,?_⟩
          simp only [Q,f,if_neg e,if_pos hlt',Equiv.trans_apply]
          exact Fin.rev_lt_rev.mpr ey
      simpa [Finset.card_image_of_injective _ hf,d,voteCount] using Finset.card_le_card sub
    have hi : k * voteCount P x y / n ≤ k := by
      rw [Nat.div_le_iff_le_mul pos]
      have := Nat.mul_le_mul_left k (capVotes P x y)
      omega
    have himp : k * voteCount P x y / n = k → voteCount P x y = n := by
      intro e
      have hh := (Nat.le_div_iff_mul_le pos).mp e.ge
      exact le_antisymm (capVotes P x y) (Nat.le_of_mul_le_mul_left hh hk)
    split at low
    · omega
    · have lack : voteCount P x y < n := by
        have lt := Finset.card_lt_card (show (Finset.univ.filter fun i => P i x < P i y) ⊂ Finset.univ from
          ⟨Finset.filter_subset _ _,fun sub => ‹¬ R x < R y› (Finset.mem_filter.mp (sub (Finset.mem_univ ⟨0,pos⟩))).2⟩)
        simpa [voteCount] using lt
      have ne := mt himp lack.ne
      omega
  · rw [min_eq_right h]
    let Q := fun i : Fin k => P (Fin.castLE hn i)
    refine ⟨Q,fun x y _ => ?_⟩
    let U := Finset.univ.image (Fin.castLE hn)
    let S := Finset.univ.filter fun i => P i x < P i y
    have e : (S ∩ U).card = voteCount Q x y := by
      have eq : S ∩ U = (Finset.univ.filter fun i => Q i x < Q i y).image (Fin.castLE hn) := by
        ext i; simp [S,U,Q]; grind
      rw [eq,Finset.card_image_of_injective _ (Fin.castLE_injective hn)]
      rfl
    have sub : S \ U ⊆ Uᶜ := fun i hi => Finset.mem_compl.mpr (Finset.mem_sdiff.mp hi).2
    have ub := Finset.card_le_card sub
    have hU : U.card = k := by simp [U,Finset.card_image_of_injective _ (Fin.castLE_injective hn)]
    rw [Finset.card_compl,hU,Fintype.card_fin] at ub
    have vs : voteCount P x y ≤ voteCount Q x y + (n-k) := by
      have hh := Finset.card_sdiff_add_card_inter S U
      change S.card ≤ _
      omega
    have e' := Nat.mul_le_mul_left k vs
    rw [mul_add] at e'
    rw [Nat.div_le_iff_le_mul pos]
    have hh := (Nat.div_le_iff_le_mul pos).mp (le_refl (k*(n-k)/n))
    have hq := Nat.mul_le_mul_right (voteCount Q x y) hn
    rw [add_mul,mul_comm (voteCount Q x y) n]
    omega


theorem rankingRelaxation (n k : ℕ) (hk : 1 ≤ k) (hn : k ≤ n) :
    IsLeast {r | worksForProfiles n k r} (min (k / 2) (k * (n-k) / n)) := by
  exact ⟨rankingUpper hk hn,fun r hr => rankingLower (by omega) hn hr⟩

#print axioms rankingRelaxation
