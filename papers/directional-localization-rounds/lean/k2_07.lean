-- Exact cop and round counts for directional localization on nearly complete bipartite graphs — Theorem.
import Mathlib

def locWin {V : Type} (G : SimpleGraph V) (p : ℕ) : ℕ → Set V → Prop
  | 0, S => S.Subsingleton
  | t+1, S => ∃ probe : Fin p → V, ∀ reply : Fin p → V,
    let A := {v ∈ S | ∀ i, (probe i = v ∧ reply i = v) ∨
      (G.Adj (probe i) (reply i) ∧ G.dist (reply i) v + 1 = G.dist (probe i) v)}
    A.Subsingleton ∨ locWin G p t {w | ∃ v ∈ A, v = w ∨ G.Adj v w}

def locEdge {k m : ℕ} (miss : Fin m → Fin (k+1)) :
    Fin (k+1) ⊕ (Fin k ⊕ Fin m) → Fin (k+1) ⊕ (Fin k ⊕ Fin m) → Prop
  | .inl _, .inr (.inl _) => True
  | .inl a, .inr (.inr b) => a ≠ miss b
  | _, _ => False

open scoped Classical

lemma locMono {V : Type} (G : SimpleGraph V) {q t : ℕ} {S T : Set V}
    (hw : locWin G q t S) (hs : T ⊆ S) : locWin G q t T := by
  induction t generalizing S T with
  | zero => rw [locWin] at hw ⊢; exact fun _ ha _ hb => hw (hs ha) (hs hb)
  | succ t ih =>
    rw [locWin] at hw ⊢
    obtain ⟨p,hp⟩ := hw
    refine ⟨p,fun r => ?_⟩
    rcases hp r with h | h
    · exact Or.inl (fun _ ha _ hb => h ⟨hs ha.1,ha.2⟩ ⟨hs hb.1,hb.2⟩)
    · right
      apply ih h
      rintro w ⟨v,⟨hv,ho⟩,he⟩
      exact ⟨v,⟨hs hv,ho⟩,he⟩


theorem directionalRounds (k m : ℕ) (hk : 2 ≤ k) (miss : Fin m → Fin (k+1))
    (G : SimpleGraph (Fin (k+1) ⊕ (Fin k ⊕ Fin m)))
    (h : ∀ u v, G.Adj u v ↔ locEdge miss u v ∨ locEdge miss v u) :
    let s := (Finset.univ.image miss).card
    let p := if s < 3 then k else k+1
    let r := if s < 3 then s+1 else 1
    G.Connected ∧
    IsLeast {d : ℕ | ∀ S : Finset (Fin (k+1) ⊕ (Fin k ⊕ Fin m)), S.Nonempty →
      ∃ v ∈ S, (S.filter (G.Adj v)).card ≤ d} k ∧
    IsLeast {q : ℕ | ∃ t, locWin G q t Set.univ} p ∧
    IsLeast {t : ℕ | locWin G p t Set.univ} r := by
  classical
  dsimp only
  letI : Nontrivial (Fin (k+1)) := Fin.nontrivial_iff_two_le.mpr (by omega)
  let u0 : Fin k := ⟨0,by omega⟩
  let A : Fin (k+1) → (Fin (k+1) ⊕ (Fin k ⊕ Fin m)) := Sum.inl
  let U : Fin k → (Fin (k+1) ⊕ (Fin k ⊕ Fin m)) := fun i => .inr (.inl i)
  let B : Fin m → (Fin (k+1) ⊕ (Fin k ⊕ Fin m)) := fun i => .inr (.inr i)
  let M := Finset.univ.image miss
  have hmem (b : Fin m) : miss b ∈ M := Finset.mem_image_of_mem _ (Finset.mem_univ b)
  let a0 : Fin (k+1) := 0
  have aa (i j) : ¬ G.Adj (A i) (A j) := by simp [h,A,locEdge]
  have au (i j) : G.Adj (A i) (U j) := by simp [h,A,U,locEdge]
  have ab (i j) : G.Adj (A i) (B j) ↔ i ≠ miss j := by simp [h,A,B,locEdge]
  have rr (i j : Fin k ⊕ Fin m) : ¬ G.Adj (.inr i) (.inr j) := by
    cases i <;> cases j <;> simp [h,locEdge]
  have reach (v) : G.Reachable v (U u0) := by
    match v with
    | .inl i => exact (au i u0).reachable
    | .inr (.inl j) => exact (au a0 j).symm.reachable.trans (au a0 u0).reachable
    | .inr (.inr b) =>
      obtain ⟨i,hi⟩ := exists_ne (miss b)
      exact ((ab i b).mpr hi).symm.reachable.trans (au i u0).reachable
  have conn : G.Connected := by
    exact ⟨fun u v => (reach u).trans (reach v).symm⟩
  have sparse : IsLeast {d : ℕ | ∀ S : Finset (Fin (k+1) ⊕ (Fin k ⊕ Fin m)), S.Nonempty →
      ∃ v ∈ S, (S.filter (G.Adj v)).card ≤ d} k := by
    let L := Finset.univ.image A
    let R := Finset.univ.image U
    have lc : L.card = k+1 := by
      rw [Finset.card_image_of_injective _ (show Function.Injective A from Sum.inl_injective)]
      simp
    have rc : R.card = k := by
      rw [Finset.card_image_of_injective _ (show Function.Injective U by
        intro a b e; simpa [U] using e)]
      simp
    constructor
    · intro S hs
      by_cases hb : ∃ b, B b ∈ S
      · obtain ⟨b,hb⟩ := hb
        refine ⟨B b,hb,le_trans (show (S.filter (G.Adj (B b))).card ≤ (L.erase (A (miss b))).card from Finset.card_le_card ?_) ?_⟩
        · intro v hv
          obtain ⟨_,hv⟩ := Finset.mem_filter.mp hv
          match v with
          | .inl i =>
            exact Finset.mem_erase.mpr ⟨fun e => (ab i b).mp hv.symm (Sum.inl.inj e),
              Finset.mem_image_of_mem A (Finset.mem_univ i)⟩
          | .inr j => exact (rr _ _ hv).elim
        · rw [Finset.card_erase_of_mem (Finset.mem_image_of_mem _ (Finset.mem_univ _)),lc]
          omega
      by_cases ha : ∃ i, A i ∈ S
      · obtain ⟨i,hi⟩ := ha
        refine ⟨A i,hi,le_trans (Finset.card_le_card ?_) rc.le⟩
        intro v hv
        obtain ⟨hv,had⟩ := Finset.mem_filter.mp hv
        match v with
        | .inl j => exact (aa _ _ had).elim
        | .inr (.inl j) => exact Finset.mem_image_of_mem U (Finset.mem_univ j)
        | .inr (.inr j) => exact (hb ⟨j,hv⟩).elim
      obtain ⟨v,hv⟩ := hs
      refine ⟨v,hv,?_⟩
      have hz : S.filter (G.Adj v) = ∅ := by
        apply Finset.eq_empty_iff_forall_notMem.mpr
        intro w hw
        obtain ⟨hw,had⟩ := Finset.mem_filter.mp hw
        match v,w with
        | .inl i,_ => exact ha ⟨i,hv⟩
        | _,.inl i => exact ha ⟨i,hw⟩
        | .inr _,.inr _ => exact rr _ _ had
      simp [hz]
    · intro d hd
      obtain ⟨v,hv,hv'⟩ := hd (L ∪ R) ⟨A a0,Finset.mem_union_left _ (Finset.mem_image_of_mem _ (Finset.mem_univ _))⟩
      rcases Finset.mem_union.mp hv with hl | hr
      · obtain ⟨i,_,rfl⟩ := Finset.mem_image.mp hl
        apply le_trans _ hv'
        apply le_trans rc.ge
        apply Finset.card_le_card
        intro w hw
        obtain ⟨j,_,rfl⟩ := Finset.mem_image.mp hw
        exact Finset.mem_filter.mpr ⟨Finset.mem_union_right _ (Finset.mem_image_of_mem _ (Finset.mem_univ _)),au i j⟩
      · obtain ⟨j,_,rfl⟩ := Finset.mem_image.mp hr
        have hl' : L ⊆ (L ∪ R).filter (G.Adj (U j)) := by
          intro w hw
          obtain ⟨i,_,rfl⟩ := Finset.mem_image.mp hw
          exact Finset.mem_filter.mpr ⟨Finset.mem_union_left _ (Finset.mem_image_of_mem _ (Finset.mem_univ _)),(au i j).symm⟩
        have := (Finset.card_le_card hl').trans hv'
        omega
  let ok := fun (p r v : (Fin (k+1) ⊕ (Fin k ⊕ Fin m))) => (p = v ∧ r = v) ∨
    (G.Adj p r ∧ G.dist r v + 1 = G.dist p v)
  have direct {p r v} (hp : G.Adj p v) (ho : ok p r v) : r = v := by
    rcases ho with ⟨_,e⟩ | ⟨_,e⟩
    · exact e
    · rw [SimpleGraph.dist_eq_one_iff_adj.mpr hp] at e
      exact conn.dist_eq_zero_iff.mp (by omega)
  have hit {p r v} (ho : ok p r v) (he : p = r) : p = v := by
    rcases ho with ⟨e,_⟩ | ⟨ha,_⟩
    · exact e
    · exact (ha.ne he).elim
  have name {p v} (e : G.Adj p v) : ok p v v :=
    Or.inr ⟨e,by rw [SimpleGraph.dist_self, SimpleGraph.dist_eq_one_iff_adj.mpr e]⟩
  have via {p r v} (e : G.Adj p r) (f : G.Adj r v) (ne : p ≠ v) (hn : ¬ G.Adj p v) :
      ok p r v := by
    have ht := conn.dist_triangle (u := p) (v := r) (w := v)
    have hg := conn.one_lt_dist_of_ne_of_not_adj ne hn
    rw [SimpleGraph.dist_eq_one_iff_adj.mpr e, SimpleGraph.dist_eq_one_iff_adj.mpr f] at ht
    exact Or.inr ⟨e,by rw [SimpleGraph.dist_eq_one_iff_adj.mpr f]; omega⟩
  let step := fun (S : Set (Fin (k+1) ⊕ (Fin k ⊕ Fin m))) => {w | ∃ v ∈ S, v = w ∨ G.Adj v w}
  let zone := fun (i : Fin (k+1)) => {v | ∀ b, v = B b → i ≠ miss b}
  have zoneA (i j) : A j ∈ zone i := by simp [zone,A,B]
  have zoneU (i j) : U j ∈ zone i := by simp [zone,U,B]
  have zoneB (i j) : B j ∈ zone i ↔ i ≠ miss j := by simp [zone,B]
  have large {S : Set (Fin (k+1) ⊕ (Fin k ⊕ Fin m))} {i} (hs : zone i ⊆ S) : ¬ S.Subsingleton := by
    intro ht
    exact Sum.inl_ne_inr (ht (hs (zoneA i a0)) (hs (zoneU i u0)))
  have lost {q t : ℕ} {S : Set (Fin (k+1) ⊕ (Fin k ⊕ Fin m))} (win : locWin G q (t+1) S) :
      ∃ f : Fin q → (Fin (k+1) ⊕ (Fin k ⊕ Fin m)), ∀ r : Fin q → (Fin (k+1) ⊕ (Fin k ⊕ Fin m)), ∀ W : Set (Fin (k+1) ⊕ (Fin k ⊕ Fin m)), W ⊆ S →
        (∀ v ∈ W, ∀ j, ok (f j) (r j) v) → ¬ W.Subsingleton →
        ∀ T ⊆ step W, locWin G q t T := by
    rw [locWin] at win
    obtain ⟨f,hf⟩ := win
    refine ⟨f,?_⟩
    intro r W hW ho hne T hT
    have sub : W ⊆ {v ∈ S | ∀ j, ok (f j) (r j) v} := fun v hv => ⟨hW hv,ho v hv⟩
    rcases hf r with hsub | hw
    · exact (hne (fun _ ha _ hb => hsub (sub ha) (sub hb))).elim
    · apply locMono G hw
      intro w hw'
      obtain ⟨v,hv,e⟩ := hT hw'
      exact ⟨v,sub hv,e⟩

  have fresh {q : ℕ} (hq : q ≤ k) (f : Fin q → (Fin (k+1) ⊕ (Fin k ⊕ Fin m))) :
      ∃ i, (∀ j, f j ≠ A i) ∧ ∀ j b, f j = B b → i ≠ miss b := by
    let mark : (Fin (k+1) ⊕ (Fin k ⊕ Fin m)) → Fin (k+1)
      | .inl j => j
      | .inr (.inl _) => a0
      | .inr (.inr b) => miss b
    have hc : (Finset.univ.image (mark ∘ f)).card < (Finset.univ : Finset (Fin (k+1))).card :=
      lt_of_le_of_lt Finset.card_image_le (by simp; omega)
    obtain ⟨i,_,hi⟩ := Finset.exists_mem_notMem_of_card_lt_card hc
    refine ⟨i,fun j e => hi ?_,fun j b e eq => hi ?_⟩
    · exact Finset.mem_image.mpr ⟨j,Finset.mem_univ _,by simp [e,A,mark]⟩
    · exact Finset.mem_image.mpr ⟨j,Finset.mem_univ _,by simp [e,B,mark,eq]⟩
  have hole {q : ℕ} (hq : q ≤ k) (f : Fin q → (Fin (k+1) ⊕ (Fin k ⊕ Fin m))) :
      (∃ u, ∀ j, f j ≠ U u) ∨ (k ≤ q ∧ ∀ j, ∃ u, f j = U u) := by
    by_cases hh : ∃ u, ∀ j, f j ≠ U u
    · exact .inl hh
    push Not at hh
    choose g hg using hh
    have gi : Function.Injective g := by
      intro i j e
      have hh' := hg i
      rw [e,hg j] at hh'
      simpa [U] using hh'.symm
    have card := Fintype.card_le_of_injective _ gi
    simp at card
    have gs := (Fintype.bijective_iff_injective_and_card g).mpr ⟨gi,by simp; omega⟩
    exact .inr ⟨card, fun j => by obtain ⟨i,rfl⟩ := gs.2 j; exact ⟨i,hg i⟩⟩
  have escape {q t : ℕ} (hq : q ≤ k) {i} (win : locWin G q (t+1) (zone i)) :
      (∃ j, locWin G q t (zone j)) ∨
      (k ≤ q ∧ ∀ j, ∀ D : Set (Fin m), (∀ b ∈ D, i ≠ miss b ∧ j ≠ miss b) →
        D.Nonempty → locWin G q t (step (insert (A j) (B '' D)))) := by
    obtain ⟨f,hf⟩ := lost win
    rcases hole hq f with ⟨u,hu⟩ | ⟨hq',hu⟩
    · obtain ⟨j,hj,hb⟩ := fresh hq f
      let r : Fin q → (Fin (k+1) ⊕ (Fin k ⊕ Fin m)) := fun l => match f l with
        | .inl _ => U u
        | .inr _ => A j
      have wo : ∀ v ∈ ({A j,U u} : Set (Fin (k+1) ⊕ (Fin k ⊕ Fin m))), ∀ l, ok (f l) (r l) v := by
        intro v hv l
        have hne := hu l
        have hne' := hj l
        have hn := hb l
        unfold r
        cases e : f l with
        | inl a =>
          rw [e] at hne'
          rcases Set.mem_insert_iff.mp hv with rfl | rfl
          · exact via (au a u) (au j u).symm hne' (aa a j)
          · exact name (au a u)
        | inr d =>
          have had : G.Adj (.inr d) (A j) := by
            cases d with
            | inl b => exact (au j b).symm
            | inr b => exact ((ab j b).mpr (hn b e)).symm
          rw [e] at hne
          rcases Set.mem_insert_iff.mp hv with rfl | rfl
          · exact name had
          · exact via had (au j u) hne (rr _ _)
      left
      refine ⟨j,hf r {A j,U u} (by rintro v (rfl|rfl); exact zoneA _ _; exact zoneU _ _) wo
        (fun hh => Sum.inl_ne_inr (hh (by simp : A j ∈ ({A j,U u} : Set (Fin (k+1) ⊕ (Fin k ⊕ Fin m)))) (by simp : U u ∈ ({A j,U u} : Set (Fin (k+1) ⊕ (Fin k ⊕ Fin m)))))) _ ?_⟩
      intro v hv
      match v with
      | .inl a => exact ⟨U u,by simp,Or.inr (au a u).symm⟩
      | .inr (.inl a) => exact ⟨A j,by simp,Or.inr (au j a)⟩
      | .inr (.inr b) => exact ⟨A j,by simp,Or.inr ((ab j b).mpr ((zoneB j b).mp hv))⟩
    · right
      refine ⟨hq',?_⟩
      intro j D hd hn
      apply hf (fun _ => A j) (insert (A j) (B '' D)) _ _ _ _ (Set.Subset.refl _)
      · rintro v (rfl | ⟨b,hb,rfl⟩)
        · exact zoneA i j
        · exact (zoneB i b).mpr (hd b hb).1
      · intro v hv l
        obtain ⟨u,eu⟩ := hu l
        rw [eu]
        rcases hv with rfl | ⟨b,hb,rfl⟩
        · exact name (au j u).symm
        · exact via (au j u).symm ((ab j b).mpr (hd b hb).2) (by simp [U,B]) (rr _ _)
      · obtain ⟨b,hb⟩ := hn
        intro sub
        have heq : A j = B b := sub (by simp) (by exact Or.inr ⟨b,hb,rfl⟩)
        simp [A,B] at heq
  have cover (i b c) (hne : miss b ≠ miss c) :
      zone i ⊆ step (insert (A i) (B '' ({b,c} : Set (Fin m)))) := by
    intro v hv
    match v with
    | .inl j =>
      by_cases hj : j = miss b
      · exact ⟨B c,Or.inr ⟨c,by simp,rfl⟩,Or.inr ((ab j c).mpr (by rwa [hj])).symm⟩
      · exact ⟨B b,Or.inr ⟨b,by simp,rfl⟩,Or.inr ((ab j b).mpr hj).symm⟩
    | .inr (.inl u) => exact ⟨A i,Or.inl rfl,Or.inr (au i u)⟩
    | .inr (.inr b) => exact ⟨A i,Or.inl rfl,Or.inr ((ab i b).mpr ((zoneB i b).mp hv))⟩
  have elem {i} (hi : i ∈ M) : ∃ b, miss b = i := by
    obtain ⟨b,_,hb⟩ := Finset.mem_image.mp hi
    exact ⟨b,hb⟩
  have two (i : Fin (k+1)) (hs : 3 ≤ M.card) :
      ∃ b c, i ≠ miss b ∧ i ≠ miss c ∧ miss b ≠ miss c := by
    have hc : 1 < (M.erase i).card := by
      have hh : M.card - 1 ≤ (M.erase i).card := Finset.pred_card_le_card_erase
      omega
    obtain ⟨j,hj⟩ := Finset.card_pos.mp (show 0 < (M.erase i).card by omega)
    obtain ⟨l,hl,hne⟩ := Finset.exists_mem_ne hc j
    obtain ⟨b,rfl⟩ := elem (Finset.mem_erase.mp hl).2
    obtain ⟨c,rfl⟩ := elem (Finset.mem_erase.mp hj).2
    exact ⟨b,c,(Finset.mem_erase.mp hl).1.symm,(Finset.mem_erase.mp hj).1.symm,hne⟩
  have lower (q t : ℕ) (hq : q ≤ k) (hs : q < k ∨ 3 ≤ M.card) :
      ∀ i, ¬ locWin G q t (zone i) := by
    induction t with
    | zero => intro i; rw [locWin]; exact large (Set.Subset.refl _)
    | succ t ih =>
      intro i hw
      rcases escape hq hw with ⟨j,hj⟩ | ⟨hge,full⟩
      · exact ih j hj
      obtain ⟨b,c,hb,hc,hne⟩ := two i (hs.resolve_left (by omega))
      apply ih i
      apply locMono G (full i {b,c} (by simp [hb,hc]) (by simp))
      exact cover i b c hne
  have oneFail (i : Fin (k+1)) (hs : ∃ b, i ≠ miss b) : ¬ locWin G k 1 (zone i) := by
    intro hw
    rcases escape le_rfl hw with ⟨j,hj⟩ | ⟨_,full⟩
    · exact large (Set.Subset.refl _) (show (zone j).Subsingleton by simpa only [locWin] using hj)
    obtain ⟨b,hb⟩ := hs
    obtain ⟨j,hj⟩ := exists_ne (miss b)
    have hh := full j {b} (by simp [hj,hb]) (by simp)
    rw [locWin] at hh
    have eq : A j = B b := hh ⟨A j,Or.inl rfl,Or.inl rfl⟩ ⟨B b,Or.inr ⟨b,by simp,rfl⟩,Or.inl rfl⟩
    simp [A,B] at eq
  have fromA {q t : ℕ} (f : Fin q → Fin (k+1))
      (com : ∃ j, ∀ b, f j ≠ miss b) (uniq : ∀ i j, (∀ l, f l ≠ i) → (∀ l, f l ≠ j) → i = j) (S : Set (Fin (k+1) ⊕ (Fin k ⊕ Fin m)))
      (next : ∀ i, A i ∈ S → (∀ j, f j ≠ i) → locWin G q t (zone i)) :
      locWin G q (t+1) S := by
    rw [locWin]
    refine ⟨A ∘ f,fun r => ?_⟩
    let W := {v ∈ S | ∀ j, ok (A (f j)) (r j) v}
    change W.Subsingleton ∨ locWin G q t (step W)
    by_cases hw : W.Subsingleton
    · exact .inl hw
    right
    have unhit (i) (hi : A i ∈ W) (j) : f j ≠ i := by
      intro e
      have hr : r j = A i := by
        have ho := hi.2 j
        rw [e] at ho
        exact ho.resolve_right (fun h => by have := h.2; rw [SimpleGraph.dist_self] at this; omega) |>.2
      apply hw
      intro v hv w hw
      have hv' := hit (hv.2 j) (by rw [e,hr])
      have hw' := hit (hw.2 j) (by rw [e,hr])
      exact hv'.symm.trans hw'
    obtain ⟨d,hd⟩ := com
    have rightUnique (v w : Fin k ⊕ Fin m) (hv : Sum.inr v ∈ W) (hw : Sum.inr w ∈ W) :
        (Sum.inr v : (Fin (k+1) ⊕ (Fin k ⊕ Fin m))) = Sum.inr w := by
      have adj (z : Fin k ⊕ Fin m) : G.Adj (A (f d)) (Sum.inr z) := by
        cases z with
        | inl u => exact au _ u
        | inr b => exact (ab _ _).mpr (hd b)
      exact (direct (adj v) (hv.2 d)).symm.trans (direct (adj w) (hw.2 d))
    obtain ⟨i,hi⟩ : ∃ i, A i ∈ W := by
      by_contra! hh
      apply hw
      intro v hv w hw'
      match v,w with
      | .inl i,_ => exact (hh i hv).elim
      | _,.inl i => exact (hh i hw').elim
      | .inr v,.inr w => exact rightUnique v w hv hw'
    have noB (b) (hb : B b ∈ W) : i ≠ miss b := by
      intro he
      have hr := direct ((ab _ b).mpr (hd b)) (hb.2 d)
      have ho := hi.2 d
      rcases ho with ⟨e,_⟩ | ⟨_,e⟩
      · exact unhit i hi d (Sum.inl.inj e)
      · have ht := conn.dist_triangle (u := A (f d)) (v := U u0) (w := A i)
        rw [SimpleGraph.dist_eq_one_iff_adj.mpr (au _ _),
          SimpleGraph.dist_eq_one_iff_adj.mpr (au _ _).symm] at ht
        have hg := conn.one_lt_dist_of_ne_of_not_adj (show B b ≠ A i by simp [B,A])
          (fun h' => (ab i b).mp h'.symm he)
        rw [hr] at e
        omega
    apply locMono G (next i hi.1 (unhit i hi))
    rintro w ⟨v,hv,e⟩ b rfl
    rcases e with rfl | had
    · exact noB b hv
    match v with
    | .inl j =>
      have e' := uniq j i (unhit j hv) (unhit i hi)
      exact e' ▸ (ab j b).mp had
    | .inr j => exact (rr _ _ had).elim
  have fromU (S : Set (Fin (k+1) ⊕ (Fin k ⊕ Fin m))) (i : Fin (k+1)) (t : ℕ)
      (next : (∃ b, B b ∈ S) → locWin G k t {v | v ≠ A i})
      (same : ∀ b, B b ∈ S → miss b = i) : locWin G k (t+1) S := by
    rw [locWin]
    refine ⟨U,fun r => ?_⟩
    let W := {v ∈ S | ∀ j, ok (U j) (r j) v}
    change W.Subsingleton ∨ locWin G k t (step W)
    by_cases sub : W.Subsingleton
    · exact Or.inl sub
    right
    have noU (j) (hj : U j ∈ W) : False := by
      have he : r j = U j := ((hj.2 j).resolve_right (fun h => by have := h.2; rw [SimpleGraph.dist_self] at this; omega)).2
      exact sub (fun v hv w hw => (hit (hv.2 j) he.symm).symm.trans (hit (hw.2 j) he.symm))
    have noI (hi : A i ∈ W) : False := by
      apply sub
      have allEq : ∀ v ∈ W, v = A i := by
        intro v hv
        have e := direct (au i u0).symm (hi.2 u0)
        match v with
        | .inl j => exact (direct (au j u0).symm (hv.2 u0)).symm.trans e
        | .inr (.inl j) => exact (noU j hv).elim
        | .inr (.inr b) =>
          have ho := hv.2 u0
          rcases ho with ⟨he,_⟩ | ⟨_,he⟩
          · simp [U] at he
          obtain ⟨j,hj⟩ := exists_ne (miss b)
          have ht := conn.dist_triangle (u := U u0) (v := A j) (w := B b)
          rw [SimpleGraph.dist_eq_one_iff_adj.mpr (au _ _).symm,
            SimpleGraph.dist_eq_one_iff_adj.mpr ((ab _ _).mpr hj)] at ht
          have hg := conn.one_lt_dist_of_ne_of_not_adj (show A i ≠ B b by simp [A,B])
            (fun h' => (ab i b).mp h' (same b hv.1).symm)
          change G.dist (r u0) (B b) + 1 = G.dist (U u0) (B b) at he
          rw [e] at he
          omega
      exact fun v hv w hw => (allEq v hv).trans (allEq w hw).symm
    have someB : ∃ b, B b ∈ S := by
      by_contra! hn
      apply sub
      have allA : ∀ v ∈ W, v = r u0 := by
        intro v hv
        match v with
        | .inl j => exact (direct (au j u0).symm (hv.2 u0)).symm
        | .inr (.inl j) => exact (noU j hv).elim
        | .inr (.inr b) => exact (hn b hv.1).elim
      exact fun v hv w hw => (allA v hv).trans (allA w hw).symm
    apply locMono G (next someB)
    rintro w ⟨v,hv,e⟩ (rfl : w = A i)
    rcases e with rfl | had
    · exact noI hv
    match v with
    | .inl j => exact aa j i had
    | .inr (.inl j) => exact noU j hv
    | .inr (.inr b) => exact (ab i b).mp had.symm (same b hv.1).symm
  have avoid (i j : Fin (k+1)) : ∃ l : Fin (k+1), l ≠ i ∧ l ≠ j := by
    obtain ⟨l,_,hl⟩ := Finset.exists_mem_notMem_of_card_lt_card
      (show ({i,j} : Finset (Fin (k+1))).card < (Finset.univ : Finset (Fin (k+1))).card from
        lt_of_le_of_lt Finset.card_le_two (by simp; omega))
    simpa using show ∃ l : Fin (k+1), l ∉ ({i,j} : Finset (Fin (k+1))) from ⟨l,hl⟩
  have allWin : locWin G (k+1) 1 Set.univ := by
    rw [locWin]
    refine ⟨A,fun r => Or.inl ?_⟩
    intro v hv w hw
    match v,w with
    | .inl i,_ =>
      have he : r i = A i := ((hv.2 i).resolve_right (fun h => by have := h.2; rw [SimpleGraph.dist_self] at this; omega)).2
      exact hit (hw.2 i) he.symm
    | _,.inl j =>
      have he : r j = A j := ((hw.2 j).resolve_right (fun h => by have := h.2; rw [SimpleGraph.dist_self] at this; omega)).2
      exact (hit (hv.2 j) he.symm).symm
    | .inr (.inl i),.inr (.inl j) =>
      exact (direct (au a0 i) (hv.2 a0)).symm.trans (direct (au a0 j) (hw.2 a0))
    | .inr (.inl i),.inr (.inr b) =>
      obtain ⟨l,hl⟩ := exists_ne (miss b)
      exact (direct (au l i) (hv.2 l)).symm.trans (direct ((ab l b).mpr hl) (hw.2 l))
    | .inr (.inr b),.inr (.inl i) =>
      obtain ⟨l,hl⟩ := exists_ne (miss b)
      exact (direct ((ab l b).mpr hl) (hv.2 l)).symm.trans (direct (au l i) (hw.2 l))
    | .inr (.inr b),.inr (.inr c) =>
      obtain ⟨l,hl,hc⟩ := avoid (miss b) (miss c)
      exact (direct ((ab l b).mpr hl) (hv.2 l)).symm.trans (direct ((ab l c).mpr hc) (hw.2 l))
  have noZero (q) : ¬ locWin G q 0 Set.univ := by
    rw [locWin]
    exact large (i := a0) (Set.subset_univ _)
  have lastTwo (hs : 2 ≤ M.card) : ¬ locWin G k 2 Set.univ := by
    intro win
    obtain ⟨i,hi⟩ := Finset.card_pos.mp (show 0 < M.card by omega)
    obtain ⟨j,hj,hne⟩ := Finset.exists_mem_ne hs i
    obtain ⟨b,rfl⟩ := elem hi
    obtain ⟨c,rfl⟩ := elem hj
    obtain ⟨l,hl,hc⟩ := avoid (miss b) (miss c)
    rcases escape (le_refl k) (locMono G win (Set.subset_univ (zone l))) with ⟨z,hz⟩ | ⟨_,full⟩
    · apply oneFail z _ hz
      by_cases he : z = miss b
      · exact ⟨c,by rw [he]; exact hne.symm⟩
      · exact ⟨b,he⟩
    · have hw := full l {b,c} (by simp [hl,hc]) (by simp)
      exact oneFail l ⟨b,hl⟩ (locMono G hw (cover l b c hne.symm))
  refine ⟨conn,sparse,?_⟩
  change IsLeast {q : ℕ | ∃ t, locWin G q t Set.univ} (if M.card < 3 then k else k+1) ∧
    IsLeast {t : ℕ | locWin G (if M.card < 3 then k else k+1) t Set.univ}
      (if M.card < 3 then M.card+1 else 1)
  by_cases hs : M.card < 3
  · rw [if_pos hs,if_pos hs]
    have win : locWin G k (M.card+1) Set.univ := by
      have uniq (i j z : Fin (k+1)) (hj : ∀ l, i.succAbove l ≠ j) (hz : ∀ l, i.succAbove l ≠ z) :
          j = z := by
        have hh (w : Fin (k+1)) (hw : ∀ l, i.succAbove l ≠ w) : w = i := by
          by_contra he
          obtain ⟨l,hl⟩ := Fin.exists_succAbove_eq he
          exact hw l hl
        exact (hh j hj).trans (hh z hz).symm
      have endgame (i : Fin (k+1)) (hi : i ∈ M) : locWin G k 1 {v | v ≠ A i} := by
        obtain ⟨z,_,hz⟩ := Finset.exists_mem_notMem_of_card_lt_card
          (show M.card < (Finset.univ : Finset (Fin (k+1))).card by simp; omega)
        obtain ⟨l,hl⟩ := Fin.exists_succAbove_eq (show z ≠ i by intro e; exact hz (e.symm ▸ hi))
        refine fromA i.succAbove ⟨l,fun b => by rw [hl]; exact fun e => hz (e.symm ▸ hmem b)⟩ (uniq i) _ ?_
        intro j hj hne
        exact (hj (congrArg A (uniq i j i hne (Fin.succAbove_ne i)))).elim
      rcases show M.card = 0 ∨ M.card = 1 ∨ M.card = 2 by omega with h0 | h1 | h2
      · rw [h0]
        have noneB (b : Fin m) : False := by have := Finset.card_pos.mpr ⟨_,hmem b⟩; omega
        exact fromU _ a0 0 (fun ⟨b,_⟩ => (noneB b).elim) (fun b _ => (noneB b).elim)
      · rw [h1]
        obtain ⟨i,hi⟩ := Finset.card_eq_one.mp h1
        have hm (b) := hmem b
        simp only [hi,Finset.mem_singleton] at hm
        exact fromU _ i 1 (fun _ => endgame i (by simp [hi])) (fun b _ => hm b)
      · rw [h2]
        obtain ⟨i,j,hij,he⟩ := Finset.card_eq_two.mp h2
        obtain ⟨z,zi,zj⟩ := avoid i j
        obtain ⟨l,hl⟩ := Fin.exists_succAbove_eq zi
        have hm (b) : miss b = i ∨ miss b = j := by simpa [he] using hmem b
        refine fromA i.succAbove ⟨l,fun b => by rw [hl]; rcases hm b with e | e <;> grind⟩ (uniq i) _ ?_
        intro y _ hy
        have eq := uniq i y i hy (Fin.succAbove_ne i)
        subst y
        refine fromU _ j 1 (fun _ => endgame j (by simp [he])) ?_
        intro b hb
        exact (hm b).resolve_left ((zoneB i b).mp hb).symm
    refine ⟨⟨⟨_,win⟩,?_⟩,⟨win,?_⟩⟩
    · rintro q ⟨t,hw⟩
      by_contra! hq
      exact lower q t hq.le (.inl hq) a0 (locMono G hw (Set.subset_univ _))
    · intro t hw
      change locWin G k t Set.univ at hw
      by_contra! ht
      rcases show t = 0 ∨ t = 1 ∨ t = 2 by omega with rfl | rfl | rfl
      · exact noZero k hw
      · obtain ⟨i,hi⟩ := Finset.card_pos.mp (show 0 < M.card by omega)
        obtain ⟨b,rfl⟩ := elem hi
        obtain ⟨j,hj⟩ := exists_ne (miss b)
        exact oneFail j ⟨b,hj⟩ (locMono G hw (Set.subset_univ _))
      · exact lastTwo (by omega) hw
  · rw [if_neg hs,if_neg hs]
    refine ⟨⟨⟨1,allWin⟩,?_⟩,⟨allWin,?_⟩⟩
    · rintro q ⟨t,hw⟩
      by_contra! hq
      exact lower q t (by omega) (.inr (by omega)) a0 (locMono G hw (Set.subset_univ _))
    · intro t hw
      by_contra! ht
      have hz : t = 0 := by omega
      subst t
      exact noZero (k+1) hw

#print axioms directionalRounds
