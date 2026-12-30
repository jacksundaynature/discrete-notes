-- The semiproduct finite model property of SOL and S5 — Theorem.
import Mathlib

inductive BiModal where
  | atom : ℕ → BiModal
  | neg : BiModal → BiModal
  | conj : BiModal → BiModal → BiModal
  | box : Bool → BiModal → BiModal

def validSOL {X : Type} (R : X → X → Prop) : Prop :=
  let B := fun (P : X → Prop) x => ∀ y, R x y → P y
  (∀ (P : X → Prop) x, B (fun y => B P y → P y) x → B P x) ∧
  ∀ (P Q : X → Prop) x, B (fun y => B P y → B Q y) x ∨
    B (fun y => B Q y → P y ∧ B P y) x

def holdsAt {X I : Type} (R : X → X → Prop) (E : I → I → Prop)
    (W : Set (X × I)) (V : ℕ → Set (X × I)) : BiModal → X → I → Prop
  | .atom a, x, i => (x,i) ∈ V a
  | .neg f, x, i => ¬ holdsAt R E W V f x i
  | .conj f g, x, i => holdsAt R E W V f x i ∧ holdsAt R E W V g x i
  | .box true f, x, i => ∀ y, R x y → (y,i) ∈ W → holdsAt R E W V f y i
  | .box false f, x, i => ∀ j, E i j → (x,j) ∈ W → holdsAt R E W V f x j

def failsOn {X I : Type} (R : X → X → Prop) (E : I → I → Prop) (f : BiModal) : Prop :=
  validSOL R ∧ Equivalence E ∧ ∃ W : Set (X × I),
    (∀ x i y, (x,i) ∈ W → R x y → (y,i) ∈ W) ∧
    ∃ (V : ℕ → Set (X × I)) (x : X) (i : I), (x,i) ∈ W ∧ ¬ holdsAt R E W V f x i

private lemma layerFacts {X : Type} {R : X → X → Prop} (h : validSOL R) :
    (∀ x y z, R x y → R y z → R x z) ∧
    (∀ x y z, R x y → R x z → R y = R z ∨ R y z ∨ R z y) ∧
    WellFounded (fun y x => R x y) := by
  classical
  have tr : ∀ x y z, R x y → R y z → R x z := by
    intro x y z xy yz
    have b := h.1 (fun u => R x u ∧ ∀ v, R u v → R x v) x
      (fun u xu hu => ⟨xu, fun v uv => (hu v uv).1⟩)
    exact (b y xy).2 z yz
  refine ⟨tr,?_,?_⟩
  · intro x y z xy xz
    by_cases a : R y z
    · exact Or.inr (Or.inl a)
    by_cases b : R z y
    · exact Or.inr (Or.inr b)
    left
    funext u
    apply propext
    constructor
    · rcases h.2 (R y) (R z) x with e|e
      · exact e y xy (fun _ t => t) u
      · exact (a (e z xz (fun _ t => t)).1).elim
    · rcases h.2 (R z) (R y) x with e|e
      · exact e z xz (fun _ t => t) u
      · exact (b (e y xy (fun _ t => t)).1).elim
  · constructor
    intro x
    exact Acc.intro x (h.1 (fun y => Acc (fun v u => R u v) y) x
      (fun y _ hy => Acc.intro y hy))

private lemma restrictSOL {X Y : Type} {R : X → X → Prop} (h : validSOL R)
    (g : Y → X) : validSOL (fun x y => R (g x) (g y)) := by
  classical
  let lift := fun (p : Y → Prop) (x : X) => ∀ j, g j = x → p j
  constructor
  · intro p x step y xy
    refine h.1 (lift p) (g x) ?_ (g y) xy y rfl
    intro u hu all j e
    subst u
    exact step j hu fun k jk => all (g k) jk k rfl
  · intro p q x
    rcases h.2 (lift p) (lift q) (g x) with e|e
    · left
      intro y xy hy z yz
      refine e (g y) xy ?_ (g z) yz z rfl
      intro u hu j eq
      exact hy j (by change R (g y) (g j); rw [eq]; exact hu)
    · right
      intro y xy hy
      have d := e (g y) xy (fun u hu j eq => hy j (by change R (g y) (g j); rw [eq]; exact hu))
      exact ⟨d.1 y rfl,fun z yz => d.2 (g z) yz z rfl⟩

private lemma boxList (f : BiModal) :
    ∃ L : Set BiModal, L.Finite ∧ ∀ P : BiModal → Prop,
      (∀ a, P (.atom a)) → (∀ g, P g → P (.neg g)) →
      (∀ g h, P g → P h → P (.conj g h)) →
      (∀ b g, g ∈ L → P g → P (.box b g)) → P f := by
  induction f with
  | atom a => exact ⟨∅,Set.finite_empty,fun _ at' _ _ _ => at' a⟩
  | neg g ih =>
    obtain ⟨L,fl,hl⟩ := ih
    exact ⟨L,fl,fun P a n c b => n g (hl P a n c b)⟩
  | conj g h ig ih =>
    obtain ⟨L,fl,hl⟩ := ig
    obtain ⟨M,fm,hm⟩ := ih
    exact ⟨L ∪ M,fl.union fm,fun P a n c b => c g h
      (hl P a n c fun t u hu => b t u (Or.inl hu))
      (hm P a n c fun t u hu => b t u (Or.inr hu))⟩
  | box t g ih =>
    obtain ⟨L,fl,hl⟩ := ih
    exact ⟨insert g L,fl.insert _,fun P a n c b => b t g (Set.mem_insert _ _)
      (hl P a n c fun s u hu => b s u (Set.mem_insert_of_mem _ hu))⟩

private lemma finiteHits {A B : Type} (s : Set A) (fs : s.Finite) (p : A → B → Prop) :
    ∃ t : Set B, t.Finite ∧ (∀ y ∈ t, ∃ x ∈ s, p x y) ∧
      ∀ x ∈ s, (∃ y, p x y) → ∃ y ∈ t, p x y := by
  classical
  let d := {x ∈ s | ∃ y, p x y}
  have fd : d.Finite := fs.subset fun _ h => h.1
  let _ := fd.fintype
  choose g hg using fun x : d => x.property.2
  refine ⟨Set.range g,Set.finite_range (by exact g),?_,?_⟩
  · rintro _ ⟨x,rfl⟩
    exact ⟨x.val,x.property.1,hg x⟩
  · intro x hx ex
    let z : d := ⟨x,hx,ex⟩
    exact ⟨g z,⟨z,rfl⟩,hg z⟩

private lemma selectCells {X I : Type} {R : X → X → Prop} (h : validSOL R)
    {E : I → I → Prop} (eqv : Equivalence E)
    {W : Set (X × I)} (cl : ∀ x i y, (x,i) ∈ W → R x y → (y,i) ∈ W)
    (V : ℕ → Set (X × I)) (r : X) (a : I) (L : Set BiModal) (fl : L.Finite) :
    ∃ U : Set (X × I), U.Finite ∧ ((r,a) ∈ W → (r,a) ∈ U) ∧ U ⊆ W ∧
      (∀ x i, (x,i) ∈ U → E a i) ∧
      (∀ x i y, (x,i) ∈ U → (y ∈ Prod.fst '' U) → R x y → (y,i) ∈ U) ∧
      (∀ x i, (x,i) ∈ U → ∀ g ∈ L,
        (¬ holdsAt R E W V (.box true g) x i →
          ∃ y, (y,i) ∈ U ∧ R x y ∧ ¬ holdsAt R E W V g y i) ∧
        (¬ holdsAt R E W V (.box false g) x i →
          ∃ j, (x,j) ∈ U ∧ ¬ holdsAt R E W V g x j)) := by
  classical
  obtain ⟨tr,comp,wf⟩ := layerFacts h
  let cone := fun x => r = x ∨ R r x
  have down : ∀ x y, cone x → R x y → cone y := by
    rintro x y (e|e) xy
    · exact Or.inr (e.symm ▸ xy)
    · exact Or.inr (tr _ _ _ e xy)
  have cmp : ∀ x y, cone x → cone y → R x = R y ∨ R x y ∨ R y x := by
    rintro x y (e|e) (d|d)
    · rw [← e,← d]; exact Or.inl rfl
    · rw [← e]; exact Or.inr (Or.inl d)
    · rw [← d]; exact Or.inr (Or.inr e)
    · exact comp _ _ _ e d
  have top : ∀ (P : Set X), P.Finite → P.Nonempty → (∀ y ∈ P, cone y) →
      ∃ x ∈ P, ∀ y ∈ P, R x = R y ∨ R x y := by
    intro P fp ne cp
    obtain ⟨x,hx,hm⟩ := Set.Finite.exists_maximalFor (fun x => {y | R x y}) P fp ne
    refine ⟨x,hx,fun y hy => ?_⟩
    rcases cmp x y (cp x hx) (cp y hy) with e|e|e
    · exact Or.inl e
    · exact Or.inr e
    · exact Or.inl (funext fun z => propext ⟨tr y x z e,fun yz =>
        hm hy (fun u hu => tr y x u e hu) yz⟩)
  have go : ∀ w : X, ∀ (P : Set X) (J : Set I), cone w → P.Finite → J.Finite →
      (∀ i ∈ J, E a i) → (∀ x ∈ P, cone x ∧ (R w = R x ∨ R w x)) →
      ∃ U : Set (X × I), U.Finite ∧
        (∀ x ∈ P, ∀ i ∈ J, (x,i) ∈ W → (x,i) ∈ U) ∧
        (∀ x i, (x,i) ∈ U → (x,i) ∈ W ∧ E a i ∧ cone x ∧ (R w = R x ∨ R w x) ∧
          (∀ j ∈ J, (x,j) ∈ W → (x,j) ∈ U) ∧
          (∀ y, y ∈ Prod.fst '' U → R x y → (y,i) ∈ U) ∧
          ∀ g ∈ L,
            (¬ holdsAt R E W V (.box true g) x i →
              ∃ y, (y,i) ∈ U ∧ R x y ∧ ¬ holdsAt R E W V g y i) ∧
            (¬ holdsAt R E W V (.box false g) x i →
              ∃ j, (x,j) ∈ U ∧ ¬ holdsAt R E W V g x j)) := by
    intro w
    induction w using wf.induction with
    | h w ih =>
      intro P J cw fp fj ej cp
      let T := {x ∈ P | R w = R x}
      have ft : T.Finite := fp.subset fun _ hx => hx.1
      obtain ⟨D,fd,vd,vd'⟩ := finiteHits (T ×ˢ L) (ft.prod fl) fun z i =>
        E a i ∧ (z.1,i) ∈ W ∧ ¬ holdsAt R E W V z.2 z.1 i
      let K := J ∪ D
      have fk : K.Finite := fj.union fd
      have ek : ∀ i ∈ K, E a i := by
        rintro i (hi|hi)
        · exact ej i hi
        obtain ⟨_,_,e,_⟩ := vd i hi
        exact e
      let A := (T ×ˢ K) ∩ W
      have fa : A.Finite := (ft.prod fk).subset Set.inter_subset_left
      obtain ⟨B,fb,hb,hb'⟩ := finiteHits (A ×ˢ L) (fa.prod fl) fun z y =>
        R z.1.1 y ∧ ¬ holdsAt R E W V z.2 y z.1.2
      let Q := {x ∈ P | R w x} ∪ B
      have fq : Q.Finite := (fp.subset (show {x ∈ P | R w x} ⊆ P from fun _ t => t.1)).union fb
      have cq : ∀ x ∈ Q, cone x ∧ R w x := by
        rintro x (hx|hx)
        · exact ⟨(cp x hx.1).1,hx.2⟩
        obtain ⟨⟨⟨y,i⟩,g⟩,hy,hyx,_⟩ := hb x hx
        have ht : y ∈ T := hy.1.1.1
        exact ⟨down y x (cp y ht.1).1 hyx,by rw [ht.2]; exact hyx⟩
      have lower : ∃ U : Set (X × I), U.Finite ∧
          (∀ x ∈ Q, ∀ i ∈ K, (x,i) ∈ W → (x,i) ∈ U) ∧
          (∀ x i, (x,i) ∈ U → (x,i) ∈ W ∧ E a i ∧ R w x ∧
            (∀ j ∈ K, (x,j) ∈ W → (x,j) ∈ U) ∧
            (∀ y, y ∈ Prod.fst '' U → R x y → (y,i) ∈ U) ∧
            ∀ g ∈ L,
              (¬ holdsAt R E W V (.box true g) x i →
                ∃ y, (y,i) ∈ U ∧ R x y ∧ ¬ holdsAt R E W V g y i) ∧
              (¬ holdsAt R E W V (.box false g) x i →
                ∃ j, (x,j) ∈ U ∧ ¬ holdsAt R E W V g x j)) := by
        by_cases ne : Q.Nonempty
        · obtain ⟨v,hv,maxv⟩ := top Q fq ne (fun x hx => (cq x hx).1)
          have wv := (cq v hv).2
          obtain ⟨U,fu,req,gu⟩ := ih v wv Q K (cq v hv).1 fq fk ek (fun x hx => ⟨(cq x hx).1,maxv x hx⟩)
          refine ⟨U,fu,req,fun x i hi => ?_⟩
          obtain ⟨hw,he,cx,e,rest⟩ := gu x i hi
          refine ⟨hw,he,?_,rest⟩
          rcases e with e|e
          · rcases cmp w x cw cx with d|d|d
            · rw [d,← e] at wv
              exact (wf.irrefl.irrefl v wv).elim
            · exact d
            · have vv := tr _ _ _ d wv
              rw [← e] at vv
              exact (wf.irrefl.irrefl v vv).elim
          · exact tr _ _ _ wv e
        · exact ⟨∅,Set.finite_empty,fun x hx => (ne ⟨x,hx⟩).elim,by simp⟩
      obtain ⟨U,fu,req,gu⟩ := lower
      refine ⟨A ∪ U,fa.union fu,?_,?_⟩
      · intro x hx i hi hw
        rcases (cp x hx).2 with e|e
        · exact Or.inl ⟨⟨⟨hx,e⟩,Or.inl hi⟩,hw⟩
        · exact Or.inr (req x (Or.inl ⟨hx,e⟩) i (Or.inl hi) hw)
      · rintro x i (hi|hi)
        · have xt : x ∈ T := hi.1.1
          have ik : i ∈ K := hi.1.2
          refine ⟨hi.2,ek i ik,(cp x xt.1).1,Or.inl xt.2,
            fun j hj hw => Or.inl ⟨⟨xt,Or.inl hj⟩,hw⟩,?_,?_⟩
          · rintro y ⟨⟨z,j⟩,hj,eq⟩ xy
            change z = y at eq
            subst z
            rcases hj with hj|hj
            · have yt : y ∈ T := hj.1.1
              rw [← xt.2,yt.2] at xy
              exact (wf.irrefl.irrefl y xy).elim
            · exact Or.inr ((gu y j hj).2.2.2.1 i ik (cl x i y hi.2 xy))
          · intro g hg
            constructor
            · intro hn
              rw [holdsAt] at hn
              push Not at hn
              obtain ⟨y,hy,wy,ny⟩ := hn
              obtain ⟨z,hz,xz,nz⟩ := hb' ((x,i),g) ⟨hi,hg⟩ ⟨y,hy,ny⟩
              exact ⟨z,Or.inr (req z (Or.inr hz) i ik (cl x i z hi.2 xz)),xz,nz⟩
            · intro hn
              rw [holdsAt] at hn
              push Not at hn
              obtain ⟨j,ij,wj,nj⟩ := hn
              obtain ⟨l,hl,_,wl,nl⟩ := vd' (x,g) ⟨xt,hg⟩ ⟨j,eqv.trans (ek i ik) ij,wj,nj⟩
              exact ⟨l,Or.inl ⟨⟨xt,Or.inr hl⟩,wl⟩,nl⟩
        · obtain ⟨hw,he,wx,all,closed,boxes⟩ := gu x i hi
          refine ⟨hw,he,down w x cw wx,Or.inr wx,
            fun j hj wj => Or.inr (all j (Or.inl hj) wj),?_,?_⟩
          · rintro y ⟨⟨z,j⟩,hj,eq⟩ xy
            change z = y at eq
            subst z
            rcases hj with hj|hj
            · have yt : y ∈ T := hj.1.1
              have yy := tr _ _ _ wx xy
              rw [yt.2] at yy
              exact (wf.irrefl.irrefl y yy).elim
            · exact Or.inr (closed y ⟨(y,j),hj,rfl⟩ xy)
          · intro g hg
            exact ⟨fun hn => by
              obtain ⟨y,hy,e⟩ := (boxes g hg).1 hn
              exact ⟨y,Or.inr hy,e⟩,fun hn => by
              obtain ⟨j,hj,e⟩ := (boxes g hg).2 hn
              exact ⟨j,Or.inr hj,e⟩⟩
  obtain ⟨U,fu,req,gu⟩ := go r {r} {a} (Or.inl rfl) (Set.finite_singleton _)
    (Set.finite_singleton _) (by simp [eqv.refl])
    (by intro x hx; obtain rfl := Set.mem_singleton_iff.mp hx; exact ⟨Or.inl rfl,Or.inl rfl⟩)
  exact ⟨U,fu,req r (Set.mem_singleton _) a (Set.mem_singleton _),
    fun ⟨x,i⟩ hxi => (gu x i hxi).1,fun x i hi => (gu x i hi).2.1,
    fun x i y hi => (gu x i hi).2.2.2.2.2.1 y,fun x i hi => (gu x i hi).2.2.2.2.2.2⟩

theorem finiteSemiproduct (f : BiModal) {X I : Type}
    (R : X → X → Prop) (E : I → I → Prop) (h : failsOn R E f) :
    ∃ (n m : ℕ) (S : Fin n → Fin n → Prop), failsOn (X := Fin n) (I := Fin m) S
      (fun _ _ => True) f := by
  classical
  obtain ⟨sol,eqv,W,cl,V,r,a,ha,bad⟩ := h
  obtain ⟨L,fl,ind⟩ := boxList f
  obtain ⟨U,fu,hr,sub,cls,clos,boxes⟩ := selectCells sol eqv cl V r a L fl
  have root := hr ha
  let A := Prod.fst '' U
  let B := Prod.snd '' U
  let _ := (fu.image Prod.fst).fintype
  let _ := (fu.image Prod.snd).fintype
  let e := (Fintype.equivFin A).symm
  let d := (Fintype.equivFin B).symm
  let g := fun x => (e x).val
  let u := fun i => (d i).val
  let S := fun x y => R (g x) (g y)
  let H : Set (Fin (Fintype.card A) × Fin (Fintype.card B)) := {p | (g p.1,u p.2) ∈ U} 
  let V' : ℕ → Set (Fin (Fintype.card A) × Fin (Fintype.card B)) := fun n => {p | (g p.1,u p.2) ∈ V n}
  let x₀ := e.symm ⟨r,(r,a),root,rfl⟩
  let i₀ := d.symm ⟨a,(r,a),root,rfl⟩
  have gx : g x₀ = r := by simp [g,x₀]
  have ui : u i₀ = a := by simp [u,i₀]
  have initial : (x₀,i₀) ∈ H := by
    change (g x₀,u i₀) ∈ U
    rwa [gx,ui]
  refine ⟨_,_,S,restrictSOL sol g,
    ⟨fun _ => trivial,fun _ => trivial,fun _ _ => trivial⟩,H,
    fun x i y hi xy => clos _ _ _ hi (e y).property xy,V',x₀,i₀,initial,?_⟩
  let P := fun t => ∀ x i, (x,i) ∈ H →
    (holdsAt S (fun _ _ => True) H V' t x i ↔ holdsAt R E W V t (g x) (u i))
  have truth : P f := by
    refine ind P (fun _ _ _ _ => by simp [holdsAt,V']) ?_ ?_ ?_
    · intro t ih x i hi
      simp only [holdsAt,ih x i hi]
    · intro t l it il x i hi
      simp only [holdsAt,it x i hi,il x i hi]
    · intro b t ht it x i hi
      obtain ⟨hor,ver⟩ := boxes (g x) (u i) hi t ht
      cases b
      · rw [holdsAt]
        constructor
        · intro hall
          by_contra hn
          obtain ⟨j,hj,nj⟩ := ver hn
          let l := d.symm ⟨j,(g x,j),hj,rfl⟩
          have el : u l = j := by simp [u,l]
          have hl : (x,l) ∈ H := by change (g x,u l) ∈ U; rwa [el]
          exact nj (el ▸ (it x l hl).mp (hall l trivial hl))
        · intro hall j _ hj
          rw [holdsAt] at hall
          exact (it x j hj).mpr (hall _ (eqv.trans (eqv.symm (cls _ _ hi)) (cls _ _ hj)) (sub hj))
      · rw [holdsAt]
        constructor
        · intro hall
          by_contra hn
          obtain ⟨y,hy,xy,ny⟩ := hor hn
          let l := e.symm ⟨y,(y,u i),hy,rfl⟩
          have el : g l = y := by simp [g,l]
          have hl : (l,i) ∈ H := by change (g l,u i) ∈ U; rwa [el]
          have xl : S x l := by change R (g x) (g l); rwa [el]
          exact ny (el ▸ (it l i hl).mp (hall l xl hl))
        · intro hall y xy hy
          rw [holdsAt] at hall
          exact (it y i hy).mpr (hall _ xy (sub hy))
  intro hf
  have hv := (truth x₀ i₀ initial).mp hf
  rw [gx,ui] at hv
  exact bad hv

#print axioms finiteSemiproduct

