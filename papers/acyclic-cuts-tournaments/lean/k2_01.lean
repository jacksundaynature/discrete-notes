-- Finding an acyclic cut with two large sides in a tournament is NP-complete — Theorem 2.
import Mathlib

abbrev CutDigraph (n : ℕ) := Fin n → Fin n → Prop

def colourTwo {n : ℕ} (D : CutDigraph n) : Prop :=
  ∃ c : Fin n → Bool, ∀ b : Bool, ∃ r : Fin n → ℕ, ∀ u v, D u v →
    (decide (c u = c v) = b → r u < r v)

def orientedParts {n : ℕ} (D : CutDigraph n) {α : Type} (f : Fin n → α) : Prop :=
  ∀ u v, (f u = f v → ¬ D u v) ∧ (f u ≠ f v → (D u v ↔ ¬ D v u))

def containsCutGraph {n : ℕ} (D : CutDigraph n) (H : Σ m, CutDigraph m) : Prop :=
  ∃ f : Fin H.1 → Fin n, Function.Injective f ∧ ∀ i j, H.2 i j ↔ D (f i) (f j)

lemma pullColour {n : ℕ} {D : CutDigraph n} {H : Σ m, CutDigraph m}
    (h : containsCutGraph D H) (hc : colourTwo D) : colourTwo H.2 := by
  obtain ⟨f,_,hf⟩ := h
  obtain ⟨c,hc⟩ := hc
  refine ⟨c ∘ f,fun b => ?_⟩
  obtain ⟨r,hr⟩ := hc b
  exact ⟨r ∘ f,fun i j hij => hr _ _ ((hf i j).mp hij)⟩

lemma nestedRank {R C : Type} [Fintype R] [Fintype C] (e : R → C → Prop)
    (x : R → Bool) (y : C → Bool)
    (nests : ∀ i j u v, x i = x j → y u = y v → e i u → ¬ e j u → e j v → ¬ e i v → False) :
    ∀ b : Bool, ∃ r : (R ⊕ C) → ℕ, ∀ i j, (match i,j with
      | .inl a,.inr c => e a c
      | .inr c,.inl a => ¬ e a c
      | _,_ => False) → (decide (Sum.elim x y i = Sum.elim x y j) = b → r i < r j) := by
  classical
  intro b
  let incoming := fun a => Finset.univ.filter (fun c => ¬ e a c ∧ decide (x a = y c) = b)
  let r := fun a => 2 * (incoming a).card
  let s := fun c => Finset.univ.sup (fun a => if e a c ∧ decide (x a = y c) = b then r a + 1 else 0)
  refine ⟨Sum.elim r s,?_⟩
  intro i j
  match i,j with
  | .inl a,.inl _ => simp
  | .inr c,.inr _ => simp
  | .inl a,.inr c =>
    intro ha he
    change e a c at ha
    change decide (x a = y c) = b at he
    change r a < s c
    have ht := Finset.le_sup (s := Finset.univ)
      (f := fun a => if e a c ∧ decide (x a = y c) = b then r a + 1 else 0) (Finset.mem_univ a)
    rw [if_pos ⟨ha,he⟩] at ht
    exact ht
  | .inr c,.inl a =>
    intro ha he
    change ¬ e a c at ha
    change decide (y c = x a) = b at he
    have he' : decide (x a = y c) = b := (decide_eq_decide.mpr eq_comm).trans he
    change s c < r a
    have hc : c ∈ incoming a := Finset.mem_filter.mpr ⟨Finset.mem_univ _,ha,he'⟩
    have hp := Finset.card_pos.mpr (show (incoming a).Nonempty from ⟨_,hc⟩)
    apply lt_of_le_of_lt (b := r a - 1) _ (by unfold r; omega)
    apply Finset.sup_le
    intro d _
    split
    · next hd =>
      have ex : x d = x a := by
        have hf := decide_eq_decide.mp (hd.2.trans he'.symm)
        exact (by decide : ∀ i j u : Bool, (i = u ↔ j = u) → i = j) _ _ _ hf
      have hsub : incoming d ⊂ incoming a := by
        constructor
        · intro u hu
          obtain ⟨_,hdu,hy⟩ := Finset.mem_filter.mp hu
          have ey : y c = y u := by
            rw [ex] at hy
            have hf := decide_eq_decide.mp (he'.trans hy.symm)
            exact (by decide : ∀ i j u : Bool, (u = i ↔ u = j) → i = j) _ _ _ hf
          exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,
            fun hau => nests d a c u ex ey hd.1 ha hau hdu,by rwa [← ex]⟩
        · intro rev
          exact (Finset.mem_filter.mp (rev hc)).2.1 hd.1
      have := Finset.card_lt_card hsub
      unfold r
      omega
    · exact Nat.zero_le _

lemma fourCycleConflict {n : ℕ} {D : CutDigraph n} (c : Fin n → Bool)
    (hc : ∀ b : Bool, ∃ r : Fin n → ℕ, ∀ u v, D u v →
      (decide (c u = c v) = b → r u < r v))
    (i j u v : Fin n) (hi : c i = c j) (hu : c u = c v)
    (a : D i u) (b : D u j) (d : D j v) (e : D v i) : False := by
  obtain ⟨r,hr⟩ := hc (decide (c i = c u))
  have h1 := hr _ _ a rfl
  have h2 := hr _ _ b (by simp only [decide_eq_decide,← hi,eq_comm])
  have h3 := hr _ _ d (by rw [← hi,← hu])
  have h4 := hr _ _ e (by simp only [decide_eq_decide,← hu,eq_comm])
  omega

lemma twoOther (a b c : Bool) (ha : a ≠ c) (hb : b ≠ c) : a = b := by
  cases a <;> cases b <;> cases c <;> simp_all

lemma cycleRows {n : ℕ} (hn : 2 ≤ n)
    (x : (Fin (2*n+1) ⊕ Fin 4) → Bool) (y : (Fin (2*n+1) ⊕ Fin 5) → Bool)
    (e : (Fin (2*n+1) ⊕ Fin 4) → (Fin (2*n+1) ⊕ Fin 5) → Prop)
    (ep : ∀ i j, e (.inl i) (.inl j) ↔ i = j ∨ j.val+1 < i.val)
    (ef : ∀ i j, e (.inl i) (.inr j) ↔
      (j.val = 0 ∧ i.val = 0) ∨ (j.val = 1 ∧ i.val = 2*n) ∨ j.val = 2 ∨ j.val = 3)
    (ea : ∀ i j, e (.inr i) (.inl j) ↔ i.val ≠ 3)
    (eb : ∀ i j, e (.inr i) (.inr j) ↔
      (i.val = 3 ∧ j.val < 4) ∨ (i.val ≠ 3 ∧ j.val = i.val+2))
    (nest : ∀ i j u v, x i = x j → y u = y v → e i u → ¬ e j u → e j v → ¬ e i v → False) :
    False := by
  have force : ∃ i : Fin 4, i.val < 3 ∧ x (.inr i) = x (.inr 3) := by
    by_contra! hn'
    have heq (i j : Fin 4) (hi : i.val < 3) (hj : j.val < 3) : x (.inr i) = x (.inr j) := by
      exact twoOther _ _ _ (hn' i hi) (hn' j hj)
    have diff (i j : Fin 4) (hi : i.val < 3) (hj : j.val < 3) (hne : i ≠ j) :
        y (.inr ⟨i.val+2,by omega⟩) ≠ y (.inr ⟨j.val+2,by omega⟩) := by
      intro he
      apply nest _ _ _ _ (heq i j hi hj) he <;> rw [eb] <;> dsimp <;> omega
    have h01 := diff 0 1 (by decide) (by decide) (by decide)
    have h12 := diff 1 2 (by decide) (by decide) (by decide)
    have h02 := diff 0 2 (by decide) (by decide) (by decide)
    exact (by decide : ∀ a b c : Bool, a ≠ b → b ≠ c → a ≠ c → False) _ _ _ h01 h12 h02
  obtain ⟨d,hd,hd'⟩ := force
  have opp (i : Fin (2*n+1)) (j : Fin 5) (hj : j.val < 2) : y (.inl i) ≠ y (.inr j) := by
    intro he
    apply nest _ _ _ _ hd' he <;> simp only [ea,eb] <;> norm_num <;> omega
  have leftEq (i j : Fin (2*n+1)) : y (.inl i) = y (.inl j) := by
    have ha := opp i 0 (by decide)
    have hb := opp j 0 (by decide)
    exact twoOther _ _ _ ha hb
  have rightEq : y (.inr 0) = y (.inr 1) := by
    have ha := opp 0 0 (by decide)
    have hb := opp 0 1 (by decide)
    exact twoOther _ _ _ (Ne.symm ha) (Ne.symm hb)
  have path (i j : Fin (2*n+1)) (hij : i.val+1 = j.val) :
      x (.inl i) ≠ x (.inl j) := by
    intro he
    apply nest _ _ _ _ he (leftEq i j) <;> simp only [ep] <;> first | tauto | omega
  have par (i : ℕ) (hi : i ≤ n) : x (.inl ⟨2*i,by omega⟩) = x (.inl 0) := by
    induction i with
    | zero => rfl
    | succ i ih =>
      have h1 := path ⟨2*i,by omega⟩ ⟨2*i+1,by omega⟩ rfl
      have h2 := path ⟨2*i+1,by omega⟩ ⟨2*(i+1),by omega⟩ (by simp [Nat.mul_succ])
      exact (show x (.inl ⟨2*(i+1),by omega⟩) = x (.inl ⟨2*i,by omega⟩) from twoOther _ _ _ h2.symm h1).trans (ih (by omega))
  apply nest _ _ _ _ (par n le_rfl).symm rightEq <;> simp [ef] <;> omega

lemma cycleDelete {n : ℕ} (hn : 2 ≤ n) (d : Fin (2*n+1))
    (e : (Fin (2*n+1) ⊕ Fin 4) → (Fin (2*n+1) ⊕ Fin 5) → Prop)
    (ep : ∀ i j, e (.inl i) (.inl j) ↔ i = j ∨ j.val+1 < i.val)
    (ef : ∀ i j, e (.inl i) (.inr j) ↔
      (j.val = 0 ∧ i.val = 0) ∨ (j.val = 1 ∧ i.val = 2*n) ∨ j.val = 2 ∨ j.val = 3)
    (ea : ∀ i j, e (.inr i) (.inl j) ↔ i.val ≠ 3)
    (eb : ∀ i j, e (.inr i) (.inr j) ↔
      (i.val = 3 ∧ j.val < 4) ∨ (i.val ≠ 3 ∧ j.val = i.val+2)) :
    ∃ x : (Fin (2*n+1) ⊕ Fin 4) → Bool, ∃ y : (Fin (2*n+1) ⊕ Fin 5) → Bool,
      ∀ i j u v, i ≠ .inl d → j ≠ .inl d → x i = x j → y u = y v →
        e i u → ¬ e j u → e j v → ¬ e i v → False := by
  let x : (Fin (2*n+1) ⊕ Fin 4) → Bool :=
    Sum.elim (fun i => decide ((i.val + if i < d then 1 else 0)%2 = 0))
      (fun i => decide (i.val = 0 ∨ i.val = 3))
  let y : (Fin (2*n+1) ⊕ Fin 5) → Bool := Sum.elim (fun _ => false) (fun j => decide (j.val < 4))
  refine ⟨x,y,?_⟩
  have mono (i j : Fin (2*n+1)) (hi : i ≠ d) (hj : j ≠ d) (hij : x (.inl i) = x (.inl j))
      (u : Fin (2*n+1) ⊕ Fin 5) (hu : e (.inl i) u) (hu' : ¬ e (.inl j) u) :
      if y u then i.val = 0 ∧ j.val ≠ 0 ∨ i.val = 2*n ∧ j.val ≠ 2*n else j.val < i.val := by
    simp only [x,Sum.elim_inl,decide_eq_decide] at hij
    cases u with
    | inl u =>
      simp only [ep] at hu hu'
      simp only [y,Sum.elim_inl,Bool.false_eq_true,if_false]
      split_ifs at hij <;> omega
    | inr u =>
      simp only [ef] at hu hu'
      simp only [y,Sum.elim_inr,decide_eq_true_eq]
      split_ifs <;> omega
  have mix (i : Fin (2*n+1)) (j : Fin 4) (u v : Fin (2*n+1) ⊕ Fin 5)
      (hy : y u = y v) (h1 : e (.inl i) u) (h2 : ¬ e (.inr j) u)
      (h3 : e (.inr j) v) (h4 : ¬ e (.inl i) v) : False := by
    cases u <;> cases v <;> simp only [y,Sum.elim_inl,Sum.elim_inr,ep,ef,ea,eb,
      decide_eq_decide, false_eq_decide_iff, decide_eq_false_iff_not] at hy h1 h2 h3 h4 <;> omega
  rintro (i|i) (j|j) u v hi hj hx hy h1 h2 h3 h4
  · change Sum.inl i ≠ (Sum.inl d : Fin (2*n+1) ⊕ Fin 4) at hi
    change Sum.inl j ≠ (Sum.inl d : Fin (2*n+1) ⊕ Fin 4) at hj
    have hi' : i ≠ d := fun z => hi (congrArg Sum.inl z)
    have hj' : j ≠ d := fun z => hj (congrArg Sum.inl z)
    have a := mono i j hi' hj' hx u h1 h2
    have b := mono j i hj' hi' hx.symm v h3 h4
    rw [hy] at a
    simp only [x,Sum.elim_inl,decide_eq_decide] at hx
    split at a <;> rename_i ht <;> simp only [ht,if_true,if_false,Bool.false_eq_true] at b <;>
      split_ifs at hx <;> omega
  · exact mix i j u v hy h1 h2 h3 h4
  · exact mix j i v u hy.symm h3 h4 h1 h2
  · cases u <;> cases v <;> simp only [x,y,Sum.elim_inl,Sum.elim_inr,ea,eb,decide_eq_decide,
      false_eq_decide_iff,decide_eq_false_iff_not] at hx hy h1 h2 h3 h4 <;> omega

theorem acyclicColourObstructions (F : Finset (Σ m, CutDigraph m)) :
    (∃ n, ∃ D : CutDigraph n, (∃ f : Fin n → Bool, orientedParts D f) ∧
      ¬ (colourTwo D ↔ ∀ H ∈ F, ¬ containsCutGraph D H)) ∧
    (∃ n, ∃ D : CutDigraph n, (∃ f : Fin n → Fin n, orientedParts D f) ∧
      ¬ (colourTwo D ↔ ∀ H ∈ F, ¬ containsCutGraph D H)) := by
  classical
  let N := F.sup Sigma.fst + 2
  have hn : 2 ≤ N := by unfold N; omega
  let R := Fin (2*N+1) ⊕ Fin 4
  let C := Fin (2*N+1) ⊕ Fin 5
  let e : R → C → Prop
    | .inl i,.inl j => i = j ∨ j.val+1 < i.val
    | .inl i,.inr j => (j.val = 0 ∧ i.val = 0) ∨ (j.val = 1 ∧ i.val = 2*N) ∨ j.val = 2 ∨ j.val = 3
    | .inr i,.inl _ => i.val ≠ 3
    | .inr i,.inr j => (i.val = 3 ∧ j.val < 4) ∨ (i.val ≠ 3 ∧ j.val = i.val+2)
  let T : (R ⊕ C) → (R ⊕ C) → Prop
    | .inl i,.inr j => e i j
    | .inr j,.inl i => ¬ e i j
    | _,_ => False
  let n := Fintype.card (R ⊕ C)
  let φ := Fintype.equivFin (R ⊕ C)
  let D : CutDigraph n := fun i j => T (φ.symm i) (φ.symm j)
  have transport (i j) : D (φ i) (φ j) ↔ T i j := by simp [D]
  have parts : ∃ f : Fin n → Bool, orientedParts D f := by
    refine ⟨fun i => Sum.isLeft (φ.symm i),?_⟩
    intro i j
    dsimp only [D]
    cases hi : φ.symm i <;> cases hj : φ.symm j <;> simp [T,hi,hj]
  have bad : ¬ colourTwo D := by
    rintro ⟨c,hc⟩
    apply cycleRows hn (fun i => c (φ (.inl i))) (fun j => c (φ (.inr j))) e
      (fun _ _ => Iff.rfl) (fun _ _ => Iff.rfl) (fun _ _ => Iff.rfl) (fun _ _ => Iff.rfl)
    intro i j u v hi hu h1 h2 h3 h4
    exact fourCycleConflict c hc _ _ _ _ hi hu
      ((transport _ _).mpr h1) ((transport _ _).mpr h2) ((transport _ _).mpr h3) ((transport _ _).mpr h4)
  have small (H : Σ m, CutDigraph m) (hh : H ∈ F) (emb : containsCutGraph D H) : colourTwo H.2 := by
    obtain ⟨g,_,hg⟩ := emb
    let f := φ.symm ∘ g
    have sz : H.1 ≤ F.sup Sigma.fst := Finset.le_sup hh
    let mark : (R ⊕ C) → Fin (2*N+1)
      | .inl (.inl i) => i
      | _ => 0
    obtain ⟨d,_,hd⟩ := Finset.exists_mem_notMem_of_card_lt_card
      (show (Finset.univ.image (mark ∘ f)).card < (Finset.univ : Finset (Fin (2*N+1))).card from
        lt_of_le_of_lt Finset.card_image_le (by simp; unfold N; omega))
    have skip (i) : f i ≠ .inl (.inl d) := by
      intro he
      exact hd (Finset.mem_image.mpr ⟨i,Finset.mem_univ _,by simp [he,mark]⟩)
    obtain ⟨x,y,hnest⟩ := cycleDelete hn d e (fun _ _ => Iff.rfl) (fun _ _ => Iff.rfl)
      (fun _ _ => Iff.rfl) (fun _ _ => Iff.rfl)
    let e' := fun i j => e i j ∧ i ≠ .inl d
    have nested : ∀ i j u v, x i = x j → y u = y v → e' i u → ¬ e' j u → e' j v → ¬ e' i v → False := by
      rintro i j u v hx hy ⟨h1,hi⟩ h2 ⟨h3,hj⟩ h4
      exact hnest i j u v hi hj hx hy h1 (fun z => h2 ⟨z,hj⟩) h3 (fun z => h4 ⟨z,hi⟩)
    refine ⟨Sum.elim x y ∘ f,fun b => ?_⟩
    obtain ⟨r,hr⟩ := nestedRank e' x y nested b
    refine ⟨r ∘ f,?_⟩
    intro i j heq
    have ed : T (f i) (f j) := (hg i j).mp heq
    apply hr
    have hi := skip i
    have hj := skip j
    cases hfi : f i <;> cases hfj : f j <;> simp [hfi,hfj,T,e'] at ed hi hj ⊢ <;> tauto
  have result : ∃ m, ∃ H : CutDigraph m, (∃ f : Fin m → Bool, orientedParts H f) ∧
      ¬ (colourTwo H ↔ ∀ J ∈ F, ¬ containsCutGraph H J) := by
    by_cases ok : ∀ H ∈ F, ¬ containsCutGraph D H
    · exact ⟨n,D,parts,fun equiv => bad (equiv.mpr ok)⟩
    push Not at ok
    obtain ⟨H,hH,emb⟩ := ok
    have good := small H hH emb
    obtain ⟨g,_,hg⟩ := emb
    obtain ⟨f,hf⟩ := parts
    refine ⟨H.1,H.2,⟨f ∘ g,?_⟩,fun eq => ?_⟩
    · intro i j
      simp only [Function.comp_apply,hg]
      exact hf _ _
    · exact (eq.mp good H hH) ⟨id,Function.injective_id,fun _ _ => Iff.rfl⟩
  refine ⟨result,?_⟩
  obtain ⟨l,H,⟨f,hf⟩,hne⟩ := result
  refine ⟨l,H,?_,hne⟩
  by_cases hl : 2 ≤ l
  · let p : Bool ↪ Fin l := ⟨fun b => ⟨if b then 1 else 0, by split <;> omega⟩,
      by intro a b; cases a <;> cases b <;> simp⟩
    exact ⟨p ∘ f,by simpa [orientedParts,p.injective.eq_iff] using hf⟩
  · refine ⟨id,fun i j => ⟨fun _ => (hf i j).1 (congrArg f (by omega)),fun he => ?_⟩⟩
    exact (he (show i = j by omega)).elim

#print axioms acyclicColourObstructions
