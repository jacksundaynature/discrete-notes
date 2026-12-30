-- Sub-additivity of the greedy saturating matching number under free combination — Theorem 1.
import Mathlib

abbrev Sample (I : Type) := Finset (I × Bool)

def supports {I : Type} (c : I → Bool) (s : Sample I) : Prop :=
  ∀ p ∈ s, c p.1 = p.2

def costs {X I : Type} (C : X → I → Bool) : Set ℕ :=
  {k | ∃ f : X → Sample I, Function.Injective f ∧
    (∀ x, supports (C x) (f x)) ∧
    (∀ x s, supports (C x) s → s.card < (f x).card → ∃ y, f y = s) ∧
    IsGreatest (Set.range (fun x => (f x).card)) k}

def localCondition {Y J : Type} (B : Y → J → Bool) (e : ℕ) : Prop :=
  ∀ b : Y, ∃ U : Finset Y, b ∈ U ∧ ∀ u ∈ U,
    U.card ≤ Nat.card {s : Sample J // s.card = e ∧ supports (B u) s ∧
      ∀ y, supports (B y) s → y ∈ U}

theorem completeGreedy {X I D : Type} [Fintype X] [Finite I] [Nonempty X]
    (A : X → I → Bool) (ha : Function.Injective A)
    (s : D → Sample I) (g : D → X) (hs : Function.Injective s) (hg : Function.Injective g)
    (hok : ∀ i, supports (A (g i)) (s i))
    (hsmall : ∀ i t, supports (A (g i)) t → t.card < (s i).card → ∃ j, s j = t) :
    ∃ k ∈ costs A, ∃ f : X → Sample I, Function.Injective f ∧
      (∀ x, supports (A x) (f x)) ∧ (∀ i, f (g i) = s i) ∧ ∀ x, (f x).card ≤ k := by
  classical
  let := Fintype.ofFinite I
  let full := fun x => Finset.univ.image (fun i => (i, A x i))
  have privateRow (x y) (hy : supports (A y) (full x)) : y = x := by
    apply ha
    funext i
    exact hy (i, A x i) (Finset.mem_image.mpr ⟨i, Finset.mem_univ _, rfl⟩)
  let S : Set (X → Sample I) := {f | Function.Injective f ∧
    (∀ x, supports (A x) (f x)) ∧ ∀ i, f (g i) = s i}
  have init : S.Nonempty := by
    let F := Function.extend g s full
    have hF (x) : supports (A x) (F x) := by
      by_cases hx : ∃ i, g i = x
      · obtain ⟨i, rfl⟩ := hx
        simpa only [F, hg.extend_apply] using hok i
      · unfold F
        rw [Function.extend_apply' _ _ _ hx]
        intro p hp
        obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hp
        rfl
    refine ⟨F, ?_, hF, hg.extend_apply _ _⟩
    intro x y hxy
    by_cases hx : ∃ i, g i = x
    · by_cases hy : ∃ i, g i = y
      · obtain ⟨i, rfl⟩ := hx
        obtain ⟨j, rfl⟩ := hy
        simp only [F, hg.extend_apply] at hxy
        exact congrArg g (hs hxy)
      · apply privateRow y x
        rw [← Function.extend_apply' (f := g) s full y hy]
        change supports (A x) (F y)
        rw [← hxy]
        exact hF x
    · apply Eq.symm
      apply privateRow x y
      rw [← Function.extend_apply' (f := g) s full x hx]
      change supports (A y) (F x)
      rw [hxy]
      exact hF y
  obtain ⟨f, ⟨hf, hsup, hfix⟩, hmin⟩ :=
    Set.exists_min_image S (fun f => ∑ x, (f x).card) (Set.toFinite _) init
  obtain ⟨z, -, hz⟩ := Finset.univ.exists_max_image (fun x => (f x).card)
    Finset.univ_nonempty
  have hmax : IsGreatest (Set.range (fun x => (f x).card)) (f z).card := by
    refine ⟨⟨z, rfl⟩, ?_⟩
    rintro _ ⟨x, rfl⟩
    exact hz x (Finset.mem_univ _)
  refine ⟨_, ⟨f, hf, hsup, ?_, hmax⟩, f, hf, hsup, hfix, fun x => hz x (Finset.mem_univ _)⟩
  intro x t ht hlt
  by_contra hfree
  have hx : ∀ i, g i ≠ x := by
    rintro i rfl
    rw [hfix] at hlt
    obtain ⟨j, hj⟩ := hsmall i t ht hlt
    exact hfree ⟨g j, (hfix j).trans hj⟩
  let F := Function.update f x t
  have fe : F x = t := Function.update_self ..
  have fo : ∀ y, y ≠ x → F y = f y := fun y hy => Function.update_of_ne hy _ _
  have hFS : F ∈ S := by
    refine ⟨?_, ?_, fun i => (fo _ (hx i)).trans (hfix i)⟩
    · intro y z he
      by_cases hy : y = x
      · subst y
        by_contra hz'
        exact hfree ⟨z, (fo _ (Ne.symm hz')).symm.trans (he.symm.trans fe)⟩
      by_cases hz' : z = x
      · subst z
        exact False.elim (hfree ⟨y, (fo _ hy).symm.trans (he.trans fe)⟩)
      exact hf ((fo _ hy).symm.trans (he.trans (fo _ hz')))
    · intro y
      by_cases hy : y = x
      · subst y
        rwa [fe]
      rw [fo _ hy]
      exact hsup y
  apply (hmin F hFS).not_gt
  apply Finset.sum_lt_sum
  · intro y _
    by_cases hy : y = x
    · subst y
      rw [fe]
      exact hlt.le
    rw [fo _ hy]
  · exact ⟨x, Finset.mem_univ _, by rwa [fe]⟩

theorem greedyMaximum {X I : Type} [Fintype X] [Finite I] [Nonempty X]
    (A : X → I → Bool) (ha : Function.Injective A) : ∃ d, IsGreatest (costs A) d := by
  classical
  let := Fintype.ofFinite I
  obtain ⟨k, hk, -⟩ := completeGreedy A ha (fun i : Empty => i.elim)
    (fun i => i.elim) (by intro i; cases i) (by intro i; cases i)
    (by intro i; cases i) (by intro i; cases i)
  have bounded : costs A ⊆ Set.Iic (Fintype.card (I × Bool)) := by
    rintro k ⟨f, _, _, _, ⟨⟨x, rfl⟩, _⟩⟩
    exact (f x).card_le_univ
  obtain ⟨d, hd, hm⟩ := Set.exists_max_image (costs A) id ((Set.finite_Iic _).subset bounded) ⟨k, hk⟩
  exact ⟨d, hd, fun _ h => hm _ h⟩

theorem matchRows {X Y D : Type} [Fintype X] [Fintype Y] [Fintype D]
    (rows : D → Finset (X × Y)) (a : X) (b : Y) (U : Finset Y) (hb : b ∈ U)
    (hc : ∀ i, U.card ≤ (rows i).card)
    (hu : ∀ i z, z ∈ rows i → z.2 ∈ U ∧ z ≠ (a,b))
    (hd : ∀ i j z, z ∈ rows i → z ∈ rows j → i = j) :
    ∃ g : D → X, Function.Injective g ∧ ∀ i, g i ≠ a ∧ ∃ y, (g i,y) ∈ rows i := by
  classical
  let T := fun i => Finset.univ.filter (fun x => x ≠ a ∧ ∃ y, (x,y) ∈ rows i)
  suffices ∀ s : Finset D, s.card ≤ (s.biUnion T).card by
    obtain ⟨g, hg, ht⟩ := (Finset.all_card_le_biUnion_card_iff_exists_injective T).mp this
    exact ⟨g, hg, fun i => (Finset.mem_filter.mp (ht i)).2⟩
  intro s
  let W := s.biUnion T
  have sub : s.biUnion rows ⊂ (insert a W) ×ˢ U := by
    constructor
    · intro z hz
      obtain ⟨i, hi, hzi⟩ := Finset.mem_biUnion.mp hz
      refine Finset.mem_product.mpr ⟨?_, (hu i z hzi).1⟩
      by_cases he : z.1 = a
      · exact Finset.mem_insert.mpr (.inl he)
      exact Finset.mem_insert.mpr (.inr (Finset.mem_biUnion.mpr
        ⟨i, hi, Finset.mem_filter.mpr ⟨Finset.mem_univ _, he, z.2, hzi⟩⟩))
    · intro hsub
      have hab : (a,b) ∈ (insert a W) ×ˢ U := Finset.mem_product.mpr ⟨Finset.mem_insert_self _ _, hb⟩
      obtain ⟨i, _, hi⟩ := Finset.mem_biUnion.mp
        (hsub hab)
      exact (hu i _ hi).2 rfl
  have hlt := Finset.card_lt_card sub
  rw [Finset.card_product, Finset.card_biUnion] at hlt
  · have hl : s.card * U.card ≤ ∑ i ∈ s, (rows i).card := by
      simpa using Finset.sum_le_sum (s := s) (fun i _ => hc i)
    have hr := Nat.mul_le_mul_right U.card (Finset.card_insert_le a W)
    exact Nat.le_of_lt_succ (Nat.lt_of_mul_lt_mul_right (hl.trans_lt (hlt.trans_le hr)))
  · intro i _ j _ hij
    exact Finset.disjoint_left.mpr fun z hi hj => hij (hd i j z hi hj)


theorem greedyFreeCombination {X I Y J : Type} [Finite X] [Finite I] [Finite Y] [Finite J]
    [Nonempty X] [Nonempty Y] (A : X → I → Bool) (B : Y → J → Bool)
    (ha : Function.Injective A) (hb : Function.Injective B)
    (e : ℕ) (h : localCondition B e) :
    ∃ d k : ℕ, IsGreatest (costs A) d ∧
      IsGreatest (costs (fun x : X × Y => Sum.elim (A x.1) (B x.2))) k ∧ k ≤ d+e := by
  classical
  let := Fintype.ofFinite X
  let := Fintype.ofFinite Y
  let := Fintype.ofFinite I
  let := Fintype.ofFinite J
  let C := fun x : X × Y => Sum.elim (A x.1) (B x.2)
  have hinj : Function.Injective C := by
    intro x y he
    exact Prod.ext (ha (funext fun i => congrFun he (.inl i)))
      (hb (funext fun j => congrFun he (.inr j)))
  obtain ⟨d, hd⟩ := greedyMaximum A ha
  obtain ⟨k, hk⟩ := greedyMaximum C hinj
  refine ⟨d, k, hd, hk, ?_⟩
  obtain ⟨f, hf, hsup, hgreedy, ⟨⟨⟨a,b⟩, heq⟩, _⟩⟩ := hk.1
  change (f (a,b)).card = k at heq
  by_contra! hbig
  obtain ⟨U, hbU, hU⟩ := h b
  let E := (Equiv.sumProdDistrib I J Bool).symm.toEmbedding
  let join := fun (s : Sample I) (t : Sample J) => (s.disjSum t).map E
  have size (s t) : (join s t).card = s.card + t.card := by
    simp [join]
  have inj (s t s' t') (he : join s t = join s' t') : s = s' ∧ t = t' := by
    exact Finset.disjSum_inj.mp (Finset.map_injective E he)
  have agree (z : X × Y) (s t) :
      supports (C z) (join s t) ↔ supports (A z.1) s ∧ supports (B z.2) t := by
    constructor
    · intro hs
      exact ⟨fun p hp => hs (E (.inl p)) (Finset.mem_map.mpr
        ⟨_, Finset.inl_mem_disjSum.mpr hp, rfl⟩),
        fun p hp => hs (E (.inr p)) (Finset.mem_map.mpr
        ⟨_, Finset.inr_mem_disjSum.mpr hp, rfl⟩)⟩
    · rintro ⟨hl, hr⟩ p hp
      obtain ⟨q, hq, rfl⟩ := Finset.mem_map.mp hp
      rcases Finset.mem_disjSum.mp hq with ⟨r, hr', rfl⟩ | ⟨r, hr', rfl⟩
      · exact hl r hr'
      · exact hr r hr'
  let R := fun s : Sample I => Finset.univ.filter (fun z : X × Y =>
    z.2 ∈ U ∧ ∃ t : Sample J, t.card = e ∧ f z = join s t)
  have keep (z : X × Y) (hz : z.2 ∈ U) (s : Sample I) (hs : supports (A z.1) s)
      (hlt : s.card + e < (f z).card) : U.card ≤ (R s).card := by
    let T := {t : Sample J // t.card = e ∧ supports (B z.2) t ∧
      ∀ y, supports (B y) t → y ∈ U}
    have occ (t : T) : ∃ w : X × Y, f w = join s t.val := by
      apply hgreedy z _ ((agree z _ _).mpr ⟨hs, t.property.2.1⟩)
      rwa [size, t.property.1]
    choose w hw using occ
    have hwR (t : T) : w t ∈ R s := by
      have hh := hsup (w t)
      rw [hw] at hh
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,
        t.property.2.2 _ ((agree _ _ _).mp hh).2, t.val, t.property.1, hw t⟩
    have hle := Nat.card_le_card_of_injective (fun t : T => (⟨w t, hwR t⟩ : ↥(R s)))
      (by
        intro i j he
        have hw' : w i = w j := congrArg Subtype.val he
        exact Subtype.ext (inj _ _ _ _ ((hw i).symm.trans
          ((congrArg f hw').trans (hw j)))).2)
    rw [Nat.card_eq_fintype_card (α := ↥(R s)), Fintype.card_coe] at hle
    exact (hU z.2 hz).trans hle
  let D := {s : Sample I // s.card ≤ d ∧ U.card ≤ (R s).card}
  have safe (i : D) (z : X × Y) (hz : z ∈ R i.val) : z.2 ∈ U ∧ z ≠ (a,b) := by
    obtain ⟨hy, t, ht, hw⟩ := (Finset.mem_filter.mp hz).2
    refine ⟨hy, ?_⟩
    rintro rfl
    rw [hw, size, ht] at heq
    have := i.property.1
    omega
  have disj (i j : D) (z : X × Y) (hi : z ∈ R i.val) (hj : z ∈ R j.val) : i = j := by
    obtain ⟨_, t, _, ht⟩ := (Finset.mem_filter.mp hi).2
    obtain ⟨_, t', _, ht'⟩ := (Finset.mem_filter.mp hj).2
    exact Subtype.ext (inj _ _ _ _ (ht.symm.trans ht')).1
  obtain ⟨g, hg, hgR⟩ := matchRows (fun i : D => R i.val) a b U hbU
    (fun i => i.property.2) safe disj
  have proj (i : D) : supports (A (g i)) i.val ∧
      ∀ t, supports (A (g i)) t → t.card < i.val.card → ∃ j : D, j.val = t := by
    obtain ⟨y, hy⟩ := (hgR i).2
    obtain ⟨hyU, t, ht, hw⟩ := (Finset.mem_filter.mp hy).2
    have hh := hsup (g i,y)
    rw [hw] at hh
    refine ⟨((agree _ _ _).mp hh).1, ?_⟩
    intro r hr hlt
    refine ⟨⟨r, hlt.le.trans i.property.1, keep (g i,y) hyU r hr ?_⟩, rfl⟩
    rw [hw, size, ht]
    exact Nat.add_lt_add_right hlt _
  obtain ⟨m, hm, F, hF, hFA, hFg, hFm⟩ := completeGreedy A ha
    (fun i : D => i.val) g Subtype.val_injective hg (fun i => (proj i).1) (fun i => (proj i).2)
  have hda : (F a).card ≤ d := (hFm a).trans (hd.2 hm)
  let i : D := ⟨F a, hda, keep (a,b) hbU (F a) (hFA a) (by rw [heq]; omega)⟩
  exact (hgR i).1 (hF (hFg i))

#print axioms greedyFreeCombination
