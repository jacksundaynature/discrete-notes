-- Decomposition before assembly for the operations named in Conjecture D of Rabel and Runge — Theorem 1.
import Mathlib

abbrev KernelModel (V : Type) := Set V × Set V
variable {V : Type} (E : V → V → Prop)

def witnessEnd (M : KernelModel V) (x y : V) : Prop :=
  x ∈ M.2 ∧ y ∈ M.1 \ M.2 ∧
  Relation.TransGen (fun i j => i ∈ M.2 ∧ E i j) x y

def componentOf (M Q : KernelModel V) : Prop :=
  ∃ y ∈ M.1 \ M.2, Q.2 = M.2 ∩ Q.1 ∧
    Q.1 = {x | Relation.EqvGen (witnessEnd E M) y x}

def inherited (A M : KernelModel V) : Prop :=
  A.1 ⊆ M.1 ∧ A.2 = M.2 ∩ A.1 ∧ ∀ x ∈ A.1, ∀ p ∈ M.2, E p x → p ∈ A.1

def prune (M A : KernelModel V) : Prop :=
  A.1 ⊆ M.1 ∧ A.2 = M.2 ∩ A.1 ∧ ∀ x ∈ A.1, ∀ p ∈ M.1, E p x → p ∈ A.1

def basicStep (M A : KernelModel V) := prune E M A ∨ componentOf E M A

def decomp (blocks : Bool) (M A : KernelModel V) : Prop :=
  basicStep E M A ∨ (blocks = true ∧ ∃ Q, componentOf E M Q ∧
    Relation.ReflTransGen (fun U W => basicStep E U W ∨
      (U.1 = W.1 ∧ U.2 ⊆ W.2 ∧ W.2 ⊆ W.1)) Q A)

def glueOK (A B M : KernelModel V) : Prop :=
  inherited E A M ∧ inherited E B M ∧ ∀ Q, componentOf E M Q → inherited E Q A ∨ inherited E Q B

inductive ModelTree (blocks : Bool) (K : Set (KernelModel V)) : KernelModel V → Prop
  | known {M} : M ∈ K → ModelTree blocks K M
  | splitStep {M A} : ModelTree blocks K M → decomp E blocks M A → ModelTree blocks K A
  | glue {A B M} : ModelTree blocks K A → ModelTree blocks K B → glueOK E A B M →
      M.2 ⊆ M.1 → ModelTree blocks K M

inductive Assembly (D : Set (KernelModel V)) : KernelModel V → Prop
  | start {M} : M ∈ D → Assembly D M
  | glue {A B M} : Assembly D A → Assembly D B → glueOK E A B M →
      M.2 ⊆ M.1 → Assembly D M

open Relation
variable {A B M Q R : KernelModel V}

private theorem liftClass {r s : V → V → Prop} (h : ∀ x y, r x y → s x y)
    {x y} (e : EqvGen r x y) : EqvGen s x y := by
  induction e with
  | rel x y t => exact .rel _ _ (h x y t)
  | refl x => exact .refl _
  | symm x y _ ih => exact .symm _ _ ih
  | trans x y z _ _ ih ij => exact .trans _ _ _ ih ij

private theorem liftWitness (sub : A.1 ⊆ M.1) (hid : A.2 = M.2 ∩ A.1)
    (x y : V) (w : witnessEnd E A x y) : witnessEnd E M x y := by
  unfold witnessEnd at *
  rw [hid] at w
  refine ⟨w.1.1, ⟨sub w.2.1.1, fun h => w.2.1.2 ⟨h,w.2.1.1⟩⟩,
    ?_⟩
  have path := w.2.2
  clear w
  induction path with
  | single e => exact .single ⟨e.1.1,e.2⟩
  | tail _ e ih => exact ih.tail ⟨e.1.1,e.2⟩

private theorem restrictWitness (h : inherited E A M) (x y : V)
    (w : witnessEnd E M x y) (hy : y ∈ A.1) : witnessEnd E A x y := by
  have path : x ∈ A.1 ∧ TransGen (fun i j => i ∈ A.2 ∧ E i j) x y := by
    have t := w.2.2
    clear w
    induction t using TransGen.head_induction_on with
    | single e =>
      have hx := h.2.2 _ hy _ e.1 e.2
      exact ⟨hx, .single ⟨by rw [h.2.1]; exact ⟨e.1,hx⟩, e.2⟩⟩
    | head e _ ih =>
      have hx := h.2.2 _ ih.1 _ e.1 e.2
      exact ⟨hx, ih.2.head ⟨by rw [h.2.1]; exact ⟨e.1,hx⟩, e.2⟩⟩
  exact ⟨by rw [h.2.1]; exact ⟨w.1,path.1⟩, ⟨hy, by rw [h.2.1]; exact fun t => w.2.1.2 t.1⟩,
    path.2⟩

private theorem route (h : inherited E A M) (c : componentOf E M Q)
    (sub : Q.1 ⊆ A.1) : componentOf E A Q := by
  obtain ⟨y,hy,hq,eq⟩ := c
  have yy : y ∈ Q.1 := by rw [eq]; exact EqvGen.refl _
  refine ⟨y, ⟨sub yy, by rw [h.2.1]; exact fun t => hy.2 t.1⟩, ?_, ?_⟩
  · rw [hq,h.2.1,Set.inter_assoc,Set.inter_eq_self_of_subset_right sub]
  · let r := witnessEnd E M
    have aux : ∀ i j, EqvGen r i j → i ∈ Q.1 →
        j ∈ Q.1 ∧ EqvGen (witnessEnd E A) i j := by
      intro i j t
      have step : ∀ a b, EqvGen r a b → a ∈ Q.1 → b ∈ Q.1 := by
        rw [eq]
        exact fun _ _ e f => EqvGen.trans _ _ _ f e
      induction t with
      | rel a b e =>
        intro ha
        have hb := step a b (.rel _ _ e) ha
        exact ⟨hb, .rel _ _ (restrictWitness E h a b e (sub hb))⟩
      | refl => exact fun ha => ⟨ha,.refl _⟩
      | symm a b e ih =>
        intro hb
        have ha := step b a (.symm _ _ e) hb
        exact ⟨ha,.symm _ _ (ih ha).2⟩
      | trans a b d _ _ ih ij =>
        intro ha
        obtain ⟨hb,e⟩ := ih ha
        exact ⟨(ij hb).1,.trans _ _ _ e (ij hb).2⟩
    ext x
    constructor
    · intro hx
      exact (aux y x (by rw [eq] at hx; exact hx) yy).2
    · rw [eq]
      exact fun e => liftClass (liftWitness E h.1 h.2.1) e

private theorem cutOperand (a : inherited E A M) (p : prune E M R) (_wf : M.2 ⊆ M.1) :
    ∃ U, prune E A U ∧ inherited E U R ∧ U.1 = A.1 ∩ R.1 := by
  refine ⟨(A.1 ∩ R.1, A.2 ∩ R.1), ⟨Set.inter_subset_left, ?_, ?_⟩,
    ⟨Set.inter_subset_right, ?_, ?_⟩, rfl⟩
  · change A.2 ∩ R.1 = A.2 ∩ (A.1 ∩ R.1)
    rw [← Set.inter_assoc, Set.inter_eq_self_of_subset_left (show A.2 ⊆ A.1 by
      rw [a.2.1]; exact Set.inter_subset_right)]
  · exact fun x hx i hi e => ⟨hi,p.2.2 x hx.2 i (a.1 hi) e⟩
  · change A.2 ∩ R.1 = R.2 ∩ (A.1 ∩ R.1)
    rw [a.2.1,p.2.1]
    ext
    simp only [Set.mem_inter_iff]
    tauto
  · intro x hx i hi e
    rw [p.2.1] at hi
    exact ⟨a.2.2 x hx.1 i hi.1 e,hi.2⟩

private theorem cutCover (p : prune E M R) (c : componentOf E R Q)
    (cov : ∀ D, componentOf E M D → inherited E D A ∨ inherited E D B)
    (a : inherited E A M) (b : inherited E B M)
    {U W : KernelModel V} (u : inherited E U R) (w : inherited E W R)
    (eu : U.1 = A.1 ∩ R.1) (ew : W.1 = B.1 ∩ R.1) :
    inherited E Q U ∨ inherited E Q W := by
  obtain ⟨y,hy,hq,eq⟩ := c
  let S := {x | EqvGen (witnessEnd E M) y x}
  have sub : Q.1 ⊆ S := by
    rw [eq]
    exact fun _ e => liftClass (liftWitness E p.1 p.2.1) e
  have live : ∀ i j, EqvGen (witnessEnd E R) i j →
      ((i ∈ R.1 \ R.2 ∨ ∃ z, witnessEnd E R i z) ↔
      (j ∈ R.1 \ R.2 ∨ ∃ z, witnessEnd E R j z)) := by
    intro i j t
    induction t with
    | rel i j e => exact iff_of_true (.inr ⟨j,e⟩) (.inl e.2.1)
    | refl => exact Iff.rfl
    | symm _ _ _ ih => exact ih.symm
    | trans _ _ _ _ _ ih ij => exact ih.trans ij
  have alive : ∀ x ∈ Q.1, x ∈ R.1 \ R.2 ∨ ∃ z, witnessEnd E R x z := by
    rw [eq]
    exact fun x hx => (live y x hx).mp (.inl hy)
  have inner : Q.1 ⊆ R.1 := by
    intro x hx
    rcases alive x hx with o | ⟨z,e⟩
    · exact o.1
    · have t := e.1
      rw [p.2.1] at t
      exact t.2
  have send : ∀ L Z, inherited E L M → inherited E Z R → Z.1 = L.1 ∩ R.1 →
      inherited E (S,M.2 ∩ S) L → inherited E Q Z := by
    intro L Z h g ez d
    refine ⟨fun x hx => by rw [ez]; exact ⟨d.1 (sub hx), inner hx⟩, ?_, ?_⟩
    · rw [hq,g.2.1,Set.inter_assoc, Set.inter_eq_self_of_subset_right
        (show Q.1 ⊆ Z.1 by rw [ez]; exact fun x hx => ⟨d.1 (sub hx),inner hx⟩)]
    · intro x hx i hi e
      rw [g.2.1] at hi
      have f : ∃ z, witnessEnd E R i z ∧ EqvGen (witnessEnd E R) x z := by
        rcases alive x hx with o | ⟨z,t⟩
        · exact ⟨x,⟨hi.1,o,.single ⟨hi.1,e⟩⟩,.refl _⟩
        · exact ⟨z,⟨hi.1,t.2.1,t.2.2.head ⟨hi.1,e⟩⟩,.rel _ _ t⟩
      obtain ⟨z,t,s⟩ := f
      rw [eq] at hx ⊢
      exact EqvGen.trans _ _ _ (.trans _ _ _ hx s) (.symm _ _ (.rel _ _ t))
  exact (cov (S,M.2 ∩ S) ⟨y,⟨p.1 hy.1,fun t => hy.2 (by rw [p.2.1]; exact ⟨t,hy.1⟩)⟩,
    rfl,rfl⟩).imp (send A U a u eu) (send B W b w ew)

private theorem normalizeStep {blocks : Bool} {K : Set (KernelModel V)}
    (tree : Assembly E {U | ∃ L ∈ K, ReflTransGen (decomp E blocks) L U} M)
    (step : decomp E blocks M R) :
    Assembly E {U | ∃ L ∈ K, ReflTransGen (decomp E blocks) L U} R := by
  induction tree generalizing R with
  | start h =>
    obtain ⟨L,hl,path⟩ := h
    exact .start ⟨L,hl,path.tail step⟩
  | @glue A B M _ _ g wf ia ib =>
    have send : ∀ Q, componentOf E M Q →
        (∀ X, componentOf E X Q → decomp E blocks X R) →
        Assembly E {U | ∃ L ∈ K, ReflTransGen (decomp E blocks) L U} R := by
      intro Q c t
      rcases g.2.2 Q c with h | h
      · exact ia (t A (route E g.1 c h.1))
      · exact ib (t B (route E g.2.1 c h.1))
    rcases step with (p | c) | ⟨hb,Q,c,path⟩
    · obtain ⟨U,pu,u,eu⟩ := cutOperand E g.1 p wf
      obtain ⟨W,pw,w,ew⟩ := cutOperand E g.2.1 p wf
      exact .glue (ia (.inl (.inl pu))) (ib (.inl (.inl pw)))
        ⟨u,w,fun _ d => cutCover E p d g.2.2 g.1 g.2.1 u w eu ew⟩
        (by rw [p.2.1]; exact Set.inter_subset_right)
    · exact send R c fun _ e => .inl (.inr e)
    · exact send Q c fun _ e => .inr ⟨hb,Q,e,path⟩

theorem decomposeFirst [Fintype V] (hdag : WellFounded E) (blocks : Bool)
    (K : Set (KernelModel V)) (hk : ∀ M ∈ K, M.2 ⊆ M.1)
    (T : KernelModel V) (ht : ModelTree E blocks K T) :
    Assembly E {A | ∃ M ∈ K, Relation.ReflTransGen (decomp E blocks) M A} T := by
  induction ht with
  | known h => exact .start ⟨_,h,.refl⟩
  | splitStep _ step ih => exact normalizeStep E ih step
  | glue _ _ g wf ia ib => exact .glue ia ib g wf

#print axioms decomposeFirst
