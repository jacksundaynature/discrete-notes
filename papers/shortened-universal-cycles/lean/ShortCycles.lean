import Mathlib

/-!
# Shortened universal cycles for multidimensional permutations

`question_1`: Question 1 of S. Kitaev and D. Qiu, *On shortening universal words for multi-dimensional permutations*, arXiv:2603.01005,
has a positive answer for all `n ≥ 3` and `d ≥ 2`.
-/

namespace ShortCycles

open Finset Equiv

/-! ## The statement -/

/-- `A` is a cyclic array with rows `R` and `ℓ` columns. It is a universal cycle for the tuples of permutations of length `n` if every
tuple is covered by exactly one window of `n` consecutive columns. A window covers a tuple if in each row the permutation is a linear
extension of the window, where equal entries are incomparable. -/
def IsUCycle {R : Type*} {ℓ : ℕ} (n : ℕ) (A : R → ZMod ℓ → ℕ) : Prop :=
  ∀ σ : R → Perm (Fin n), ∃! t : ZMod ℓ, ∀ j, ∀ a b : Fin n, A j (t + (a.1 : ZMod ℓ)) < A j (t + (b.1 : ZMod ℓ)) → σ j a < σ j b

/-- Equal entries in a row of a window occur only in its first and last column. -/
def TiesAtEnds {R : Type*} {ℓ : ℕ} (n : ℕ) (A : R → ZMod ℓ → ℕ) : Prop :=
  ∀ (t : ZMod ℓ) (j : R) (a b : Fin n), a < b → A j (t + (a.1 : ZMod ℓ)) = A j (t + (b.1 : ZMod ℓ)) → a.1 = 0 ∧ b.1 = n - 1

/-! ## Euler circuits -/

section Euler
variable {A V : Type*} (src tgt : A → V)

/-- `l` is a walk from `u` to `v`. -/
def Walk : V → List A → V → Prop
  | u, [], v => u = v
  | u, a :: l, v => src a = u ∧ Walk (tgt a) l v

variable {src tgt}

theorem walk_append {l l' : List A} {u v : V} : Walk src tgt u (l ++ l') v ↔ ∃ x, Walk src tgt u l x ∧ Walk src tgt x l' v := by
  induction l generalizing u with
  | nil => simp [Walk]
  | cons a l ih => simp [Walk, ih, and_assoc]

theorem walk_sum (g : V → ℕ) : ∀ (l : List A) (u v : V), Walk src tgt u l v →
    (l.map fun a => g (src a)).sum + g v = (l.map fun a => g (tgt a)).sum + g u
  | [], u, v, h => by obtain rfl : u = v := h; rfl
  | a :: l, u, v, h => by
    have := walk_sum g l _ _ h.2
    simp only [List.map_cons, List.sum_cons, h.1]
    omega

theorem euler (E : Finset A) (hb : ∀ g : V → ℕ, ∑ a ∈ E, g (src a) = ∑ a ∈ E, g (tgt a))
    (hc : ∀ a ∈ E, ∀ b ∈ E, Relation.ReflTransGen (fun x y => ∃ e ∈ E, src e = x ∧ tgt e = y) (src a) (src b)) {e₀ : A} (h₀ : e₀ ∈ E) :
    ∃ l : List A, (l ++ [e₀]).Nodup ∧ (∀ a, a ∈ l ++ [e₀] ↔ a ∈ E) ∧ Walk src tgt (tgt e₀) (l ++ [e₀]) (tgt e₀) := by
  classical
  let P : ℕ → Prop := fun n => ∃ (l : List A) (u v : V), l.Nodup ∧ (∀ a ∈ l, a ∈ E) ∧ Walk src tgt u l v ∧ l.length = n
  have hP : ∀ n, P n → n ≤ E.card := by
    rintro n ⟨l, u, v, h1, h2, -, rfl⟩
    rw [← List.toFinset_card_of_nodup h1]
    exact card_le_card fun a ha => h2 a (List.mem_toFinset.1 ha)
  obtain ⟨l, u, v, hn, hs, hw, hl⟩ : P (Nat.findGreatest P E.card) :=
    Nat.findGreatest_spec (m := 0) (Nat.zero_le _) ⟨[], src e₀, src e₀, List.nodup_nil, by simp, rfl, rfl⟩
  have hmax : ∀ (l' : List A) (u' v' : V), l'.Nodup → (∀ a ∈ l', a ∈ E) → Walk src tgt u' l' v' → l'.length ≤ l.length := by
    intro l' u' v' h1 h2 h3
    rw [hl]
    exact Nat.le_findGreatest (hP _ ⟨l', u', v', h1, h2, h3, rfl⟩) ⟨l', u', v', h1, h2, h3, rfl⟩
  have hadd : ∀ (l' : List A) (a : A), l'.Nodup → a ∉ l' → (l' ++ [a]).Nodup := by
    intro l' a h1 h2
    refine List.nodup_append.2 ⟨h1, List.nodup_singleton a, ?_⟩
    rintro b hb c hc rfl
    exact h2 (List.mem_singleton.1 hc ▸ hb)
  have huv : u = v := by
    by_contra huv
    by_cases hx : ∃ a ∈ E, a ∉ l ∧ src a = v
    · obtain ⟨a, ha, hal, hav⟩ := hx
      have := hmax (l ++ [a]) u (tgt a) (hadd l a hn hal) (fun b hb => (List.mem_append.1 hb).elim (hs b) fun h =>
        List.mem_singleton.1 h ▸ ha) (walk_append.2 ⟨v, hw, hav, rfl⟩)
      rw [List.length_append, List.length_singleton] at this
      omega
    · have h1 := walk_sum (src := src) (tgt := tgt) (fun x => if x = v then 1 else 0) l u v hw
      have h2 := hb fun x => if x = v then 1 else 0
      have hsub : l.toFinset ⊆ E := fun a ha => hs a (List.mem_toFinset.1 ha)
      have h3 : ∑ a ∈ E, (if src a = v then 1 else 0) = (l.map fun a => if src a = v then 1 else 0).sum := by
        rw [← List.sum_toFinset _ hn]
        refine (sum_subset hsub fun a ha hal => if_neg fun h => hx ⟨a, ha, fun h' => hal (List.mem_toFinset.2 h'), h⟩).symm
      have h4 : (l.map fun a => if tgt a = v then 1 else 0).sum ≤ ∑ a ∈ E, (if tgt a = v then 1 else 0) := by
        rw [← List.sum_toFinset _ hn]
        exact sum_le_sum_of_subset hsub
      simp only [if_true, if_neg huv] at h1 h2
      omega
  subst huv
  have hS : ∀ x, (∃ a ∈ l, src a = x) → ∀ e ∈ E, src e = x → e ∈ l ∧ ∃ a ∈ l, src a = tgt e := by
    rintro x ⟨a, ha, hax⟩ e he hex
    have hel : e ∈ l := by
      by_contra hne
      obtain ⟨l1, l2, h12⟩ := List.append_of_mem ha
      rw [h12] at hw hn hne hs
      obtain ⟨y, w1, w2⟩ := walk_append.1 hw
      have hy : x = y := by rw [← hax]; exact w2.1
      have hp : (l1 ++ a :: l2).Perm ((a :: l2) ++ l1) := List.perm_append_comm
      have := hmax ((a :: l2) ++ l1 ++ [e]) y (tgt e) (hadd _ e (hp.nodup_iff.1 hn) fun h => hne (hp.mem_iff.2 h))
        (fun b hb => (List.mem_append.1 hb).elim (fun h => hs b (hp.mem_iff.2 h)) fun h => List.mem_singleton.1 h ▸ he)
        (walk_append.2 ⟨y, walk_append.2 ⟨u, w2, w1⟩, by rw [hex, hy], rfl⟩)
      rw [h12] at this
      simp only [List.length_append, List.length_cons, List.length_nil] at this
      omega
    refine ⟨hel, ?_⟩
    obtain ⟨l1, l2, h12⟩ := List.append_of_mem hel
    rw [h12] at hw ⊢
    obtain ⟨y, w1, w2, w3⟩ := walk_append.1 hw
    cases l2 with
    | cons b l2 => exact ⟨b, by simp, w3.1⟩
    | nil =>
      have w3' : tgt e = u := w3
      cases l1 with
      | nil =>
        have w1' : u = y := w1
        exact ⟨e, by simp, by rw [w2, w3', w1']⟩
      | cons b l1 => exact ⟨b, by simp, by rw [w1.1, w3']⟩
  have hall : ∀ b ∈ E, b ∈ l := by
    intro b hb
    have hne : l ≠ [] := by
      rintro rfl
      have := hmax [e₀] (src e₀) (tgt e₀) (List.nodup_singleton _) (by simpa using h₀) ⟨rfl, rfl⟩
      simp at this
    obtain ⟨a, l', rfl⟩ := List.exists_cons_of_ne_nil hne
    have key : ∀ y, Relation.ReflTransGen (fun x y => ∃ e ∈ E, src e = x ∧ tgt e = y) (src a) y → ∃ a' ∈ a :: l', src a' = y := by
      intro y hy
      induction hy with
      | refl => exact ⟨a, by simp, rfl⟩
      | tail _ h ih =>
        obtain ⟨e, he, h1, h2⟩ := h
        exact h2 ▸ (hS _ ih e he h1).2
    exact (hS _ (key _ (hc a (hs a (by simp)) b hb)) b hb rfl).1
  obtain ⟨l1, l2, rfl⟩ := List.append_of_mem (hall e₀ h₀)
  obtain ⟨y, w1, w2, w3⟩ := walk_append.1 hw
  have hp : (l1 ++ e₀ :: l2).Perm (l2 ++ l1 ++ [e₀]) := by
    exact List.perm_append_comm.trans (List.perm_append_singleton e₀ (l2 ++ l1)).symm
  exact ⟨l2 ++ l1, hp.nodup_iff.1 hn, fun a => ⟨fun h => hs a (hp.mem_iff.2 h), fun h => hp.mem_iff.1 (hall a h)⟩,
    walk_append.2 ⟨y, walk_append.2 ⟨u, w3, w1⟩, w2, rfl⟩⟩

end Euler

/-! ## Compression of the bundles -/

section Compress
variable {k : ℕ} {R : Type*} [Fintype R] [DecidableEq R]

/-- Patterns of length `n - 1 = k + 1`. -/
abbrev Pm (k : ℕ) := Perm (Fin (k + 1))

/-- A row of an arc in a bundle: a pair of twins (given by a pattern) that is tied or split, or a monotone permutation. -/
abbrev Q (k : ℕ) := (Pm k × Option Bool) ⊕ Bool

/-- A permutation that is a twin or monotone. -/
abbrev T (k : ℕ) := (Pm k × Bool) ⊕ Bool

/-- Rotation of a pattern. -/
def sh (t : Fin (k + 1)) (α : Pm k) : Pm k := (Equiv.addRight t).trans α

theorem sh_apply (t : Fin (k + 1)) (α : Pm k) (a : Fin (k + 1)) : sh t α a = α (a + t) := rfl

theorem sh_sh (s t : Fin (k + 1)) (α : Pm k) : sh s (sh t α) = sh (s + t) α := by
  ext a
  rw [sh_apply, sh_apply, sh_apply, add_assoc]

theorem sh_zero (α : Pm k) : sh 0 α = α := by
  ext a
  rw [sh_apply, add_zero]

def shQ (t : Fin (k + 1)) : Q k → Q k
  | .inl (α, o) => .inl (sh t α, o)
  | .inr b => .inr b

theorem shQ_shQ (s t : Fin (k + 1)) (x : Q k) : shQ s (shQ t x) = shQ (s + t) x := by
  rcases x with ⟨α, o⟩ | b
  · simp only [shQ, sh_sh]
  · rfl

theorem shQ_zero (x : Q k) : shQ 0 x = x := by
  rcases x with ⟨α, o⟩ | b
  · simp only [shQ, sh_zero]
  · rfl

/-- The row `x` of an arc covers the permutation `t`. -/
def qc : Q k → T k → Prop
  | .inl (α, o), .inl (β, b) => α = β ∧ (o = none ∨ o = some b)
  | .inr b, .inr c => b = c
  | _, _ => False

def rot (t : Fin (k + 1)) (q : R → Q k) : R → Q k := fun j => shQ t (q j)

omit [Fintype R] [DecidableEq R] in
theorem rot_rot (s t : Fin (k + 1)) (q : R → Q k) : rot s (rot t q) = rot (s + t) q := funext fun _ => shQ_shQ s t _

omit [Fintype R] [DecidableEq R] in
theorem rot_zero (q : R → Q k) : rot 0 q = q := funext fun _ => shQ_zero _

/-- A set of arcs that covers every tuple of twins and monotone permutations once and is closed under rotation. -/
structure Good (S : Finset (R → Q k)) : Prop where
  cov : ∀ t : R → T k, ∃! q, q ∈ S ∧ ∀ j, qc (q j) (t j)
  cl : ∀ q ∈ S, ∀ t, rot t q ∈ S

omit [Fintype R] [DecidableEq R] in
theorem exists_qc (q : R → Q k) : ∃ t : R → T k, ∀ j, qc (q j) (t j) := by
  have : ∀ x : Q k, ∃ t : T k, qc x t := by
    rintro (⟨α, _ | b⟩ | b)
    · exact ⟨.inl (α, true), rfl, Or.inl rfl⟩
    · exact ⟨.inl (α, b), rfl, Or.inr rfl⟩
    · exact ⟨.inr b, rfl⟩
  choose f hf using this
  exact ⟨fun j => f (q j), fun j => hf _⟩

theorem card_T (k : ℕ) : Fintype.card (T k) = 2 * (k + 1).factorial + 2 := by
  simp [T, Pm, Fintype.card_perm, mul_comm]

theorem Good.card_le {S : Finset (R → Q k)} (h : Good S) : S.card ≤ (2 * (k + 1).factorial + 2) ^ Fintype.card R := by
  choose f hf using exists_qc (k := k) (R := R)
  rw [← card_T, ← Fintype.card_fun, ← card_univ]
  refine card_le_card_of_injOn f (fun _ _ => mem_coe.2 (mem_univ _)) fun q hq q' hq' he => ?_
  exact (h.cov (f q)).unique ⟨hq, hf q⟩ ⟨hq', he ▸ hf q'⟩

def setb (b : Bool) : Q k → Q k
  | .inl (α, _) => .inl (α, some b)
  | .inr c => .inr c

def upd (j₀ : R) (b : Bool) (q : R → Q k) : R → Q k := Function.update q j₀ (setb b (q j₀))

omit [Fintype R] in
theorem qc_upd {j₀ : R} {b : Bool} {q : R → Q k} {α : Pm k} (h : q j₀ = .inl (α, none)) (t : R → T k) :
    (∀ j, qc (upd j₀ b q j) (t j)) ↔ (∀ j, qc (q j) (t j)) ∧ t j₀ = .inl (α, b) := by
  have h1 : upd j₀ b q j₀ = .inl (α, some b) := by rw [upd, Function.update_self, h]; rfl
  have h2 : ∀ j, j ≠ j₀ → upd j₀ b q j = q j := fun j hj => Function.update_of_ne hj _ _
  constructor
  · intro H
    have h3 := H j₀
    rw [h1] at h3
    have h4 : t j₀ = .inl (α, b) := by
      rcases ht : t j₀ with ⟨β, c⟩ | c
      · rw [ht] at h3
        obtain ⟨rfl, h | h⟩ := h3
        · cases h
        · cases h; rfl
      · rw [ht] at h3; exact h3.elim
    refine ⟨fun j => ?_, h4⟩
    by_cases hj : j = j₀
    · subst hj; rw [h, h4]; exact ⟨rfl, Or.inl rfl⟩
    · rw [← h2 j hj]; exact H j
  · rintro ⟨H, h4⟩ j
    by_cases hj : j = j₀
    · subst hj; rw [h1, h4]; exact ⟨rfl, Or.inr rfl⟩
    · rw [h2 j hj]; exact H j

omit [Fintype R] in
theorem rot_upd (j₀ : R) (b : Bool) (q : R → Q k) (t : Fin (k + 1)) : rot t (upd j₀ b q) = upd j₀ b (rot t q) := by
  funext j
  by_cases hj : j = j₀
  · subst hj
    rw [rot, upd, upd, Function.update_self, Function.update_self, rot]
    rcases q j with ⟨α, o⟩ | c <;> rfl
  · rw [rot, upd, upd, Function.update_of_ne hj, Function.update_of_ne hj, rot]

/-- Splitting one closed cycle of bundles in one row adds `k + 1` arcs. -/
theorem Good.split {S : Finset (R → Q k)} (hS : Good S) {q₀ : R → Q k} (hq : q₀ ∈ S) {j₀ : R} {α : Pm k} (h₀ : q₀ j₀ = .inl (α, none)) :
    ∃ S' : Finset (R → Q k), Good S' ∧ S'.card = S.card + (k + 1) := by
  let O : Finset (R → Q k) := univ.image fun t => rot t q₀
  have hO : ∀ o ∈ O, o ∈ S ∧ ∃ β, o j₀ = .inl (β, none) := by
    intro o ho
    obtain ⟨t, -, rfl⟩ := mem_image.1 ho
    exact ⟨hS.cl _ hq t, sh t α, by rw [rot, h₀]; rfl⟩
  have hOS : O ⊆ S := fun o ho => (hO o ho).1
  have hOr : ∀ o ∈ O, ∀ t, rot t o ∈ O := by
    intro o ho t
    obtain ⟨s, -, rfl⟩ := mem_image.1 ho
    exact mem_image.2 ⟨t + s, mem_univ _, (rot_rot t s q₀).symm⟩
  have hOc : O.card = k + 1 := by
    rw [card_image_of_injective, card_univ, Fintype.card_fin]
    intro s t hst
    have h := congrFun hst j₀
    simp only [rot, h₀, shQ, Sum.inl.injEq, Prod.mk.injEq, and_true] at h
    have h' := congrArg (fun β : Pm k => β 0) h
    simp only [sh_apply, zero_add] at h'
    exact α.injective h'
  let N : Bool → Finset (R → Q k) := fun b => O.image (upd j₀ b)
  have hN : ∀ b, (N b).card = k + 1 := by
    intro b
    rw [← hOc]
    refine card_image_of_injOn fun o ho o' ho' he => ?_
    obtain ⟨h1, β, h2⟩ := hO o ho
    obtain ⟨h1', β', h2'⟩ := hO o' ho'
    obtain ⟨t, ht⟩ := exists_qc (upd j₀ b o)
    exact (hS.cov t).unique ⟨h1, ((qc_upd h2 t).1 ht).1⟩ ⟨h1', ((qc_upd h2' t).1 (he ▸ ht)).1⟩
  have hdis : ∀ b, Disjoint (S \ O) (N b) := by
    refine fun b => disjoint_left.2 fun q h1 h2 => ?_
    obtain ⟨o, ho, rfl⟩ := mem_image.1 h2
    obtain ⟨h3, β, h4⟩ := hO o ho
    obtain ⟨t, ht⟩ := exists_qc (upd j₀ b o)
    have := (hS.cov t).unique ⟨(mem_sdiff.1 h1).1, ht⟩ ⟨h3, ((qc_upd h4 t).1 ht).1⟩
    exact (mem_sdiff.1 h1).2 (by rw [this]; exact ho)
  have hdis' : Disjoint (N true) (N false) := by
    refine disjoint_left.2 fun q h1 h2 => ?_
    obtain ⟨o, ho, rfl⟩ := mem_image.1 h1
    obtain ⟨o', ho', he⟩ := mem_image.1 h2
    obtain ⟨-, β, h4⟩ := hO o ho
    obtain ⟨-, β', h4'⟩ := hO o' ho'
    have := congrFun he j₀
    simp [upd, h4, h4', setb] at this
  refine ⟨(S \ O) ∪ (N true ∪ N false), ⟨fun t => ?_, fun q hq t => ?_⟩, ?_⟩
  · obtain ⟨q, ⟨h1, h2⟩, h3⟩ := hS.cov t
    have hnew : ∀ b, ∀ q' ∈ N b, (∀ j, qc (q' j) (t j)) → q ∈ O ∧ q' = upd j₀ b q ∧ ∃ β, t j₀ = .inl (β, b) := by
      intro b q' h4 h5
      obtain ⟨o, ho, rfl⟩ := mem_image.1 h4
      obtain ⟨h6, β, h7⟩ := hO o ho
      obtain ⟨h8, h9⟩ := (qc_upd h7 t).1 h5
      obtain rfl : o = q := h3 o ⟨h6, h8⟩
      exact ⟨ho, rfl, β, h9⟩
    by_cases hqO : q ∈ O
    · obtain ⟨-, β, h4⟩ := hO q hqO
      obtain ⟨b, hb⟩ : ∃ b, t j₀ = .inl (β, b) := by
        have h5 := h2 j₀
        rw [h4] at h5
        rcases ht : t j₀ with ⟨γ, c⟩ | c
        · rw [ht] at h5; obtain ⟨rfl, -⟩ := h5; exact ⟨c, rfl⟩
        · rw [ht] at h5; exact h5.elim
      have hmem : ∀ b, upd j₀ b q ∈ N b := fun b => mem_image_of_mem _ hqO
      refine ⟨upd j₀ b q, ⟨?_, (qc_upd h4 t).2 ⟨h2, hb⟩⟩, ?_⟩
      · cases b
        · exact mem_union_right _ (mem_union_right _ (hmem _))
        · exact mem_union_right _ (mem_union_left _ (hmem _))
      · rintro q' ⟨h5, h6⟩
        have fin : ∀ b', q' ∈ N b' → q' = upd j₀ b q := by
          intro b' h7
          obtain ⟨-, h8, γ, h9⟩ := hnew b' q' h7 h6
          rw [hb] at h9
          cases h9
          exact h8
        rcases mem_union.1 h5 with h7 | h7
        · obtain rfl := h3 q' ⟨(mem_sdiff.1 h7).1, h6⟩
          exact absurd hqO (mem_sdiff.1 h7).2
        · exact (mem_union.1 h7).elim (fin _) (fin _)
    · refine ⟨q, ⟨mem_union_left _ (mem_sdiff.2 ⟨h1, hqO⟩), h2⟩, ?_⟩
      rintro q' ⟨h5, h6⟩
      rcases mem_union.1 h5 with h7 | h7
      · exact h3 q' ⟨(mem_sdiff.1 h7).1, h6⟩
      · exact (mem_union.1 h7).elim (fun h => absurd (hnew _ q' h h6).1 hqO) fun h => absurd (hnew _ q' h h6).1 hqO
  · have hNr : ∀ b, q ∈ N b → rot t q ∈ N b := by
      intro b h
      obtain ⟨o, ho, rfl⟩ := mem_image.1 h
      rw [rot_upd]
      exact mem_image_of_mem _ (hOr o ho t)
    rcases mem_union.1 hq with h | h
    · refine mem_union_left _ (mem_sdiff.2 ⟨hS.cl _ (mem_sdiff.1 h).1 t, fun h' => (mem_sdiff.1 h).2 ?_⟩)
      have := hOr _ h' (-t)
      rwa [rot_rot, neg_add_cancel, rot_zero] at this
    · refine mem_union_right _ ((mem_union.1 h).elim (fun h => mem_union_left _ (hNr _ h)) fun h => mem_union_right _ (hNr _ h))
  · rw [card_union_of_disjoint (disjoint_union_right.2 ⟨hdis _, hdis _⟩), card_union_of_disjoint hdis', hN, hN]
    have := card_sdiff_add_card_eq_card hOS
    omega

theorem Good.card_eq {S : Finset (R → Q k)} (hS : Good S) (h : ∀ q ∈ S, ∀ j α, q j ≠ .inl (α, none)) :
    S.card = (2 * (k + 1).factorial + 2) ^ Fintype.card R := by
  refine le_antisymm hS.card_le ?_
  rw [← card_T, ← Fintype.card_fun, ← card_univ]
  choose f hf hf' using fun t => (hS.cov t).exists
  refine card_le_card_of_injOn f (fun t _ => hf t) fun t _ t' _ he => funext fun j => ?_
  have h1 := hf' t j
  have h2 := hf' t' j
  rw [← he] at h2
  rcases hx : f t j with ⟨α, _ | b⟩ | b
  · exact absurd hx (h _ (hf t) j α)
  all_goals
    rw [hx] at h1 h2
    rcases ht : t j with ⟨β, c⟩ | c <;> rcases ht' : t' j with ⟨β', c'⟩ | c' <;> rw [ht] at h1 <;> rw [ht'] at h2 <;>
      simp_all [qc]

theorem Good.chain : ∀ (d : ℕ) (S : Finset (R → Q k)), Good S → (2 * (k + 1).factorial + 2) ^ Fintype.card R ≤ S.card + d →
    ∀ i, i * (k + 1) + S.card ≤ (2 * (k + 1).factorial + 2) ^ Fintype.card R →
      ∃ S' : Finset (R → Q k), Good S' ∧ S'.card + i * (k + 1) = (2 * (k + 1).factorial + 2) ^ Fintype.card R := by
  -- the number of arcs that are missing is a multiple of `k + 1`, and each intermediate multiple occurs
  suffices H : ∀ (d : ℕ) (S : Finset (R → Q k)), Good S → (2 * (k + 1).factorial + 2) ^ Fintype.card R ≤ S.card + d →
      ∃ K, S.card + K * (k + 1) = (2 * (k + 1).factorial + 2) ^ Fintype.card R ∧
        ∀ i ≤ K, ∃ S' : Finset (R → Q k), Good S' ∧ S'.card + i * (k + 1) = (2 * (k + 1).factorial + 2) ^ Fintype.card R by
    intro d S hS hd i hi
    obtain ⟨K, h1, h2⟩ := H d S hS hd
    exact h2 i (Nat.le_of_mul_le_mul_right (c := k + 1) (by omega) (by omega))
  intro d
  induction d with
  | zero =>
    intro S hS hd
    refine ⟨0, by have := hS.card_le; omega, fun i hi => ⟨S, hS, ?_⟩⟩
    obtain rfl : i = 0 := by omega
    have := hS.card_le
    omega
  | succ d ih =>
    intro S hS hd
    by_cases h : ∀ q ∈ S, ∀ j α, q j ≠ .inl (α, none)
    · refine ⟨0, by have := hS.card_eq h; omega, fun i hi => ⟨S, hS, ?_⟩⟩
      obtain rfl : i = 0 := by omega
      have := hS.card_eq h
      omega
    · push Not at h
      obtain ⟨q, hq, j, α, hj⟩ := h
      obtain ⟨S', hS', hc⟩ := hS.split hq hj
      obtain ⟨K, h1, h2⟩ := ih S' hS' (by omega)
      have h3 : S.card + (K + 1) * (k + 1) = (2 * (k + 1).factorial + 2) ^ Fintype.card R := by rw [← h1, hc]; ring
      refine ⟨K + 1, h3, fun i hi => ?_⟩
      rcases Nat.lt_or_ge K i with h | h
      · obtain rfl : i = K + 1 := by omega
        exact ⟨S, hS, h3⟩
      · exact h2 i h

/-- The most compressed set of arcs. -/
theorem exists_good (k : ℕ) (R : Type*) [Fintype R] [DecidableEq R] :
    ∃ S : Finset (R → Q k), Good S ∧ S.card = ((k + 1).factorial + 2) ^ Fintype.card R := by
  let B : Finset (Q k) := (univ.image fun α : Pm k => (α, (none : Option Bool))).disjSum univ
  have hB : ∀ x : Q k, x ∈ B ↔ ∀ α b, x ≠ .inl (α, some b) := by
    rintro (⟨α, _ | b⟩ | b) <;> simp [B]
  refine ⟨Fintype.piFinset fun _ => B, ⟨fun t => ?_, fun q hq t => ?_⟩, ?_⟩
  · have : ∀ x : T k, ∃! y, y ∈ B ∧ qc y x := by
      rintro (⟨α, b⟩ | b)
      · refine ⟨.inl (α, none), ⟨(hB _).2 (by simp), rfl, Or.inl rfl⟩, ?_⟩
        rintro (⟨β, _ | c⟩ | c) ⟨h1, h2⟩
        · rw [h2.1]
        · exact absurd rfl ((hB _).1 h1 β c)
        · exact h2.elim
      · refine ⟨.inr b, ⟨(hB _).2 (by simp), rfl⟩, ?_⟩
        rintro (⟨β, o⟩ | c) ⟨h1, h2⟩
        · exact h2.elim
        · exact congrArg _ h2
    choose f hf hf' using this
    refine ⟨fun j => f (t j), ⟨Fintype.mem_piFinset.2 fun j => (hf _).1, fun j => (hf _).2⟩, ?_⟩
    rintro q ⟨h1, h2⟩
    exact funext fun j => hf' _ _ ⟨Fintype.mem_piFinset.1 h1 j, h2 j⟩
  · refine Fintype.mem_piFinset.2 fun j => ?_
    have h := Fintype.mem_piFinset.1 hq j
    rw [hB] at h ⊢
    rw [rot]
    rcases hq' : q j with ⟨α, _ | b⟩ | b
    · simp [shQ]
    · exact absurd hq' (h α b)
    · simp [shQ]
  · rw [Fintype.card_piFinset, prod_const, card_univ]
    have hi : Function.Injective fun α : Pm k => (α, (none : Option Bool)) := fun _ _ h => (Prod.mk.inj h).1
    simp [B, card_disjSum, card_image_of_injective _ hi, Fintype.card_perm]

end Compress

/-! ## Rows of arcs -/

section Rows
variable {k : ℕ}

/-- A row of an arc: a pair of twins that is tied, given by the pattern of its first `k + 1` letters, or one permutation. -/
abbrev Sym (k : ℕ) := Pm k ⊕ Perm (Fin (k + 2))

/-- A word with the order of the row. -/
def rep : Sym k → Fin (k + 2) → ℕ
  | .inl α, a => (α ⟨a.1 % (k + 1), Nat.mod_lt _ (Nat.succ_pos k)⟩).1
  | .inr σ, a => (σ a).1

/-- The row `s` covers the permutation `τ`. -/
def cov (s : Sym k) (τ : Perm (Fin (k + 2))) : Prop := ∀ a b, rep s a < rep s b → τ a < τ b

/-- `a` and `b` are not the first and the last position. -/
def NE (a b : Fin (k + 2)) : Prop := ¬ (a.1 = 0 ∧ b.1 = k + 1) ∧ ¬ (a.1 = k + 1 ∧ b.1 = 0)

theorem rep_of_lt (α : Pm k) (a : Fin (k + 2)) (h : a.1 < k + 1) : rep (.inl α) a = (α ⟨a.1, h⟩).1 := by
  simp only [rep, Nat.mod_eq_of_lt h]

theorem rep_last (α : Pm k) (a : Fin (k + 2)) (h : ¬ a.1 < k + 1) : rep (.inl α) a = (α 0).1 := by
  have : a.1 = k + 1 := by omega
  simp only [rep, this, Nat.mod_self]
  rfl

theorem rep_ends (α : Pm k) : rep (.inl α) 0 = rep (.inl α) (Fin.last (k + 1)) := by
  rw [rep_of_lt α 0 (Nat.succ_pos k), rep_last α _ (by simp)]
  rfl

theorem pm_inj (α : Pm k) {a b : ℕ} (ha : a < k + 1) (hb : b < k + 1) (h : (α ⟨a, ha⟩).1 = (α ⟨b, hb⟩).1) : a = b :=
  congrArg Fin.val (α.injective (Fin.ext h))

theorem rep_inj (s : Sym k) {a b : Fin (k + 2)} (h : NE a b) (he : rep s a = rep s b) : a = b := by
  rcases s with α | σ
  · unfold NE at h
    by_cases ha : a.1 < k + 1 <;> by_cases hb : b.1 < k + 1
    · rw [rep_of_lt α a ha, rep_of_lt α b hb] at he
      exact Fin.ext (pm_inj α ha hb he)
    · rw [rep_of_lt α a ha, rep_last α b hb] at he
      have := pm_inj α ha (Nat.succ_pos k) he
      omega
    · rw [rep_last α a ha, rep_of_lt α b hb] at he
      have := pm_inj α (Nat.succ_pos k) hb he
      omega
    · exact Fin.ext (by omega)
  · exact σ.injective (Fin.ext he)

theorem cov_ne {s : Sym k} {τ : Perm (Fin (k + 2))} (h : cov s τ) {a b : Fin (k + 2)} (hab : NE a b) : rep s a < rep s b ↔ τ a < τ b := by
  refine ⟨h a b, fun h1 => ?_⟩
  rcases lt_trichotomy (rep s a) (rep s b) with h2 | h2 | h2
  · exact h2
  · rw [rep_inj s hab h2] at h1; exact absurd h1 (lt_irrefl _)
  · exact absurd (h b a h2) (lt_asymm h1)

theorem cov_between {α : Pm k} {τ : Perm (Fin (k + 2))} (h : cov (.inl α) τ) (c : Fin (k + 2)) :
    ¬ (τ 0 < τ c ∧ τ c < τ (Fin.last _)) ∧ ¬ (τ (Fin.last _) < τ c ∧ τ c < τ 0) := by
  have e := rep_ends α
  have key : ∀ h0 : c ≠ 0, ∀ h1 : c ≠ Fin.last _, NE 0 c ∧ NE c 0 ∧ NE c (Fin.last _) ∧ NE (Fin.last _) c := by
    intro h0 h1
    have h0' : c.1 ≠ 0 := fun h => h0 (Fin.ext h)
    have h1' : c.1 ≠ k + 1 := fun h => h1 (Fin.ext h)
    simp [NE, h0', h1']
  constructor
  · rintro ⟨h1, h2⟩
    obtain ⟨k1, k2, k3, k4⟩ := key (by rintro rfl; exact lt_irrefl _ h1) (by rintro rfl; exact lt_irrefl _ h2)
    have := (cov_ne h k1).2 h1
    have := (cov_ne h k3).2 h2
    omega
  · rintro ⟨h1, h2⟩
    obtain ⟨k1, k2, k3, k4⟩ := key (by rintro rfl; exact lt_irrefl _ h2) (by rintro rfl; exact lt_irrefl _ h1)
    have := (cov_ne h k4).2 h1
    have := (cov_ne h k2).2 h2
    omega

theorem perm_ext {n : ℕ} {σ τ : Perm (Fin n)} (h : ∀ a b, σ a < σ b → τ a < τ b) : τ = σ := by
  have h1 : StrictMono (τ ∘ σ.symm) := fun a b hab => h _ _ (by simpa using hab)
  have h2 : (τ ∘ σ.symm : Fin n → Fin n) = id := h1.eq_id
  ext a
  have := congrFun h2 (σ a)
  simp only [Function.comp_apply, Equiv.symm_apply_apply, id] at this
  rw [this]

theorem cov_inr {σ τ : Perm (Fin (k + 2))} : cov (.inr σ) τ ↔ τ = σ :=
  ⟨fun h => perm_ext h, fun h _ _ hab => h ▸ hab⟩

/-- The values of a twin with the pattern `α`; for `b = true` the last letter is greater than the first one. -/
def tv (α : Pm k) (b : Bool) (a : Fin (k + 2)) : ℕ :=
  if h : a.1 < k + 1 then (if (α ⟨a.1, h⟩).1 < (α 0).1 + b.toNat then (α ⟨a.1, h⟩).1 else (α ⟨a.1, h⟩).1 + 1) else (α 0).1 + b.toNat

theorem tv_lt (α : Pm k) (b : Bool) (a : Fin (k + 2)) : tv α b a < k + 2 := by
  have h0 := (α 0).2
  have h1 := b.toNat_le
  unfold tv
  split_ifs with h h'
  · have := (α ⟨a.1, h⟩).2; omega
  · have := (α ⟨a.1, h⟩).2; omega
  · omega

theorem tv_inj (α : Pm k) (b : Bool) {a c : Fin (k + 2)} (h : tv α b a = tv α b c) : a = c := by
  unfold tv at h
  apply Fin.ext
  by_cases ha : a.1 < k + 1 <;> by_cases hc : c.1 < k + 1
  · rw [dif_pos ha, dif_pos hc] at h
    exact pm_inj α ha hc (by split_ifs at h <;> omega)
  · rw [dif_pos ha, dif_neg hc] at h
    split_ifs at h <;> omega
  · rw [dif_neg ha, dif_pos hc] at h
    split_ifs at h <;> omega
  · omega

noncomputable def tw (α : Pm k) (b : Bool) : Perm (Fin (k + 2)) :=
  Equiv.ofBijective (fun a => ⟨tv α b a, tv_lt α b a⟩)
    (Finite.injective_iff_bijective.1 fun _ _ h => tv_inj α b (congrArg Fin.val h))

theorem tw_lt {α : Pm k} {b : Bool} {a c : Fin (k + 2)} : tw α b a < tw α b c ↔ tv α b a < tv α b c := Iff.rfl

theorem cov_inl {α : Pm k} {τ : Perm (Fin (k + 2))} : cov (.inl α) τ ↔ ∃ b, τ = tw α b := by
  constructor
  · intro h
    have hne : τ 0 ≠ τ (Fin.last _) := fun h => by simpa [Fin.ext_iff] using τ.injective h
    refine ⟨decide (τ 0 < τ (Fin.last _)), perm_ext fun a c hac => ?_⟩
    rw [tw_lt] at hac
    have hl : ∀ d : Fin (k + 2), ¬ d.1 < k + 1 → d = Fin.last _ := fun d hd => Fin.ext (by simp; omega)
    have hz : ∀ (d : Fin (k + 2)) (hd : d.1 < k + 1), (α ⟨d.1, hd⟩).1 = (α 0).1 → d = 0 := fun d hd he =>
      Fin.ext (pm_inj α hd (Nat.succ_pos k) he)
    unfold tv at hac
    by_cases ha : a.1 < k + 1 <;> by_cases hc : c.1 < k + 1
    · rw [dif_pos ha, dif_pos hc] at hac
      refine h a c ?_
      rw [rep_of_lt α a ha, rep_of_lt α c hc]
      split_ifs at hac <;> omega
    · rw [dif_pos ha, dif_neg hc] at hac
      by_cases h1 : (α ⟨a.1, ha⟩).1 < (α 0).1
      · exact h a c (by rw [rep_of_lt α a ha, rep_last α c hc]; exact h1)
      · by_cases h2 : τ 0 < τ (Fin.last _)
        · rw [hl c hc, hz a ha (by simp only [h2, decide_true, Bool.toNat_true] at hac; split_ifs at hac <;> omega)]
          exact h2
        · simp only [h2, decide_false, Bool.toNat_false] at hac
          split_ifs at hac <;> omega
    · rw [dif_neg ha, dif_pos hc] at hac
      by_cases h1 : (α 0).1 < (α ⟨c.1, hc⟩).1
      · exact h a c (by rw [rep_of_lt α c hc, rep_last α a ha]; exact h1)
      · by_cases h2 : τ 0 < τ (Fin.last _)
        · simp only [h2, decide_true, Bool.toNat_true] at hac
          split_ifs at hac <;> omega
        · rw [hl a ha, hz c hc (by simp only [h2, decide_false, Bool.toNat_false] at hac; split_ifs at hac <;> omega)]
          exact lt_of_le_of_ne (not_lt.1 h2) hne.symm
    · rw [dif_neg ha, dif_neg hc] at hac
      exact absurd hac (lt_irrefl _)
  · rintro ⟨b, rfl⟩ a c hac
    rw [tw_lt]
    have hb := b.toNat_le
    unfold tv
    by_cases ha : a.1 < k + 1 <;> by_cases hc : c.1 < k + 1
    · rw [rep_of_lt α a ha, rep_of_lt α c hc] at hac
      rw [dif_pos ha, dif_pos hc]
      split_ifs <;> omega
    · rw [rep_of_lt α a ha, rep_last α c hc] at hac
      rw [dif_pos ha, dif_neg hc]
      split_ifs <;> omega
    · rw [rep_last α a ha, rep_of_lt α c hc] at hac
      rw [dif_neg ha, dif_pos hc]
      split_ifs <;> omega
    · rw [rep_last α a ha, rep_last α c hc] at hac
      omega

/-- The permutation of a twin or monotone row. -/
noncomputable def eT : T k → Perm (Fin (k + 2))
  | .inl (α, b) => tw α b
  | .inr true => 1
  | .inr false => Fin.revPerm

theorem tw_ne_mono (hk : 1 ≤ k) (α : Pm k) (b c : Bool) : tw α b ≠ eT (.inr c) := by
  intro h
  have h1 := cov_between (cov_inl.2 ⟨b, h.symm⟩ : cov (.inl α) (eT (.inr c))) ⟨1, by omega⟩
  cases c
  · refine h1.2 ⟨?_, ?_⟩ <;> simp [eT, Fin.lt_def]
    omega
  · refine h1.1 ⟨?_, ?_⟩ <;> simp [eT, Fin.lt_def]
    omega

theorem tw_inj {α β : Pm k} {b c : Bool} (h : tw α b = tw β c) : α = β ∧ b = c := by
  have h1 : ∀ a, tv α b a = tv β c a := fun a => congrArg Fin.val (DFunLike.congr_fun h a)
  have e0 := h1 0
  have el := h1 (Fin.last _)
  have z0 : ((0 : Fin (k + 2)).1 < k + 1) := Nat.succ_pos k
  have zl : ¬ ((Fin.last (k + 1)).1 < k + 1) := by simp
  have za : (⟨(0 : Fin (k + 2)).1, z0⟩ : Fin (k + 1)) = 0 := rfl
  unfold tv at e0 el
  rw [dif_pos z0, dif_pos z0, za] at e0
  rw [dif_neg zl, dif_neg zl] at el
  have hbc : b = c := by
    cases b <;> cases c <;> simp only [Bool.toNat_true, Bool.toNat_false] at e0 el <;> first | rfl | (split_ifs at e0 <;> omega)
  subst hbc
  refine ⟨Equiv.ext fun a => Fin.ext ?_, rfl⟩
  have := h1 a.castSucc
  have ha : a.castSucc.1 < k + 1 := a.2
  unfold tv at this
  rw [dif_pos ha, dif_pos ha] at this
  have e : (⟨a.castSucc.1, ha⟩ : Fin (k + 1)) = a := rfl
  rw [e] at this
  split_ifs at this <;> omega

theorem eT_inj (hk : 1 ≤ k) : Function.Injective (eT (k := k)) := by
  have hm : (1 : Perm (Fin (k + 2))) ≠ Fin.revPerm := fun h => by
    have := congrArg Fin.val (DFunLike.congr_fun h 0)
    simp at this
  rintro (⟨α, b⟩ | b) (⟨β, c⟩ | c) h
  · obtain ⟨rfl, rfl⟩ := tw_inj h; rfl
  · exact absurd h (tw_ne_mono hk α b c)
  · exact absurd h.symm (tw_ne_mono hk β c b)
  · cases b <;> cases c
    · rfl
    · exact absurd h.symm hm
    · exact absurd h hm
    · rfl

noncomputable def emb : Q k → Sym k
  | .inl (α, none) => .inl α
  | .inl (α, some b) => .inr (tw α b)
  | .inr b => .inr (eT (.inr b))

theorem cov_emb {x : Q k} {τ : Perm (Fin (k + 2))} : cov (emb x) τ ↔ ∃ t, qc x t ∧ eT t = τ := by
  rcases x with ⟨α, _ | b⟩ | b
  · rw [emb, cov_inl]
    constructor
    · rintro ⟨b, rfl⟩; exact ⟨.inl (α, b), ⟨rfl, Or.inl rfl⟩, rfl⟩
    · rintro ⟨⟨β, b⟩ | b, h1, h2⟩
      · obtain ⟨rfl, -⟩ := h1; exact ⟨b, h2.symm⟩
      · exact h1.elim
  · rw [emb, cov_inr]
    constructor
    · rintro rfl; exact ⟨.inl (α, b), ⟨rfl, Or.inr rfl⟩, rfl⟩
    · rintro ⟨⟨β, c⟩ | c, h1, h2⟩
      · obtain ⟨rfl, h | h⟩ := h1
        · cases h
        · cases h; exact h2.symm
      · exact h1.elim
  · rw [emb, cov_inr]
    constructor
    · rintro rfl; exact ⟨.inr b, rfl, rfl⟩
    · rintro ⟨⟨β, c⟩ | c, h1, h2⟩
      · exact h1.elim
      · obtain rfl : b = c := h1
        exact h2.symm

/-- The order of the first `k + 1` letters. -/
def pre (s : Sym k) : Fin (k + 1) → Fin (k + 1) → Prop := fun a b => rep s a.castSucc < rep s b.castSucc

/-- The order of the last `k + 1` letters. -/
def suf (s : Sym k) : Fin (k + 1) → Fin (k + 1) → Prop := fun a b => rep s a.succ < rep s b.succ

theorem ne_castSucc (a b : Fin (k + 1)) : NE a.castSucc b.castSucc := by
  have := a.2; have := b.2
  simp only [NE, Fin.val_castSucc]; omega

theorem ne_succ (a b : Fin (k + 1)) : NE a.succ b.succ := by
  simp only [NE, Fin.val_succ]; omega

theorem pre_shift (α : Pm k) : pre (.inl (sh 1 α)) = suf (.inl α) := by
  have h : ∀ a : Fin (k + 1), rep (.inl (sh 1 α)) a.castSucc = rep (.inl α) a.succ := by
    intro a
    rw [rep_of_lt _ _ a.2]
    simp only [rep, sh_apply]
    congr 2
    apply Fin.ext
    simp only [Fin.val_add, Fin.val_castSucc, Fin.val_succ, Fin.val_one', Nat.add_mod_mod]
  funext a b
  simp only [pre, suf, h]

theorem pre_tw (α : Pm k) (b : Bool) : pre (.inr (tw α b)) = pre (.inl α) := by
  funext a c
  exact propext (cov_ne (cov_inl.2 ⟨b, rfl⟩) (ne_castSucc a c)).symm

theorem suf_tw (α : Pm k) (b : Bool) : suf (.inr (tw α b)) = suf (.inl α) := by
  funext a c
  exact propext (cov_ne (cov_inl.2 ⟨b, rfl⟩) (ne_succ a c)).symm

theorem pre_emb (x : Q k) : pre (emb (shQ 1 x)) = suf (emb x) := by
  rcases x with ⟨α, _ | b⟩ | b
  · exact pre_shift α
  · rw [shQ, emb, emb, pre_tw, suf_tw, pre_shift]
  · funext a c
    cases b
    · simp only [shQ, emb, pre, suf, rep, eT, Fin.revPerm_apply, Fin.val_rev, Fin.val_castSucc, Fin.val_succ, eq_iff_iff]
      have := a.2; have := c.2
      omega
    · simp only [shQ, emb, pre, suf, rep, eT, Perm.one_apply, Fin.val_castSucc, Fin.val_succ, eq_iff_iff]
      omega

end Rows

/-! ## The compressed graph -/

section Graph
variable {k : ℕ} {R : Type*}

def src (c : R → Sym k) : R → Fin (k + 1) → Fin (k + 1) → Prop := fun j => pre (c j)

def tgt (c : R → Sym k) : R → Fin (k + 1) → Fin (k + 1) → Prop := fun j => suf (c j)

theorem compress [Fintype R] [DecidableEq R] (hk : 1 ≤ k) {i : ℕ}
    (hi : i * (k + 1) + ((k + 1).factorial + 2) ^ Fintype.card R ≤ (2 * (k + 1).factorial + 2) ^ Fintype.card R) :
    ∃ 𝒜 : Finset (R → Sym k), (∀ τ : R → Perm (Fin (k + 2)), ∃! c, c ∈ 𝒜 ∧ ∀ j, cov (c j) (τ j)) ∧
      (∀ g : (R → Fin (k + 1) → Fin (k + 1) → Prop) → ℕ, ∑ c ∈ 𝒜, g (src c) = ∑ c ∈ 𝒜, g (tgt c)) ∧
      𝒜.card + i * (k + 1) = (k + 2).factorial ^ Fintype.card R := by
  classical
  obtain ⟨S₀, h1, h2⟩ := exists_good k R
  obtain ⟨S, hS, hc⟩ := Good.chain _ S₀ h1 (Nat.le_add_left _ _) i (by rw [h2]; exact hi)
  let U : Finset (R → Perm (Fin (k + 2))) := univ.filter fun τ => ∃ j, ∀ t, eT t ≠ τ j
  let f : (R → Q k) → R → Sym k := fun q j => emb (q j)
  let f' : (R → Perm (Fin (k + 2))) → R → Sym k := fun τ j => .inr (τ j)
  let e : (R → T k) → R → Perm (Fin (k + 2)) := fun t j => eT (t j)
  have he : Function.Injective e := fun t t' h => funext fun j => eT_inj hk (congrFun h j)
  have hf' : Function.Injective f' := fun τ τ' h => funext fun j => Sum.inr.inj (congrFun h j)
  have hfc : ∀ q τ, (∀ j, cov (f q j) (τ j)) ↔ ∃ t, (∀ j, qc (q j) (t j)) ∧ e t = τ := by
    intro q τ
    constructor
    · intro h
      choose t ht ht' using fun j => cov_emb.1 (h j)
      exact ⟨t, ht, funext ht'⟩
    · rintro ⟨t, ht, rfl⟩ j
      exact cov_emb.2 ⟨t j, ht j, rfl⟩
  have hfc' : ∀ τ' τ, (∀ j, cov (f' τ' j) (τ j)) ↔ τ = τ' := by
    intro τ' τ
    exact ⟨fun h => funext fun j => cov_inr.1 (h j), fun h j => cov_inr.2 (congrFun h j)⟩
  have hfi : Set.InjOn f S := by
    intro q hq q' hq' h
    obtain ⟨t, ht⟩ := exists_qc q
    obtain ⟨t', ht', h'⟩ := (hfc q' (e t)).1 (h ▸ (hfc q (e t)).2 ⟨t, ht, rfl⟩)
    obtain rfl := he h'
    exact (hS.cov _).unique ⟨hq, ht⟩ ⟨hq', ht'⟩
  have hU : ∀ t, e t ∉ U := fun t h => by
    obtain ⟨j, hj⟩ := (mem_filter.1 h).2
    exact hj (t j) rfl
  have hU' : ∀ τ, τ ∉ U → ∃ t, e t = τ := by
    intro τ h
    have : ∀ j, ∃ t, eT t = τ j := by
      intro j
      by_contra hj
      push Not at hj
      exact h (mem_filter.2 ⟨mem_univ _, j, hj⟩)
    choose t ht using this
    exact ⟨t, funext ht⟩
  have hdis : Disjoint (S.image f) (U.image f') := by
    refine disjoint_left.2 fun c h1 h2 => ?_
    obtain ⟨q, -, rfl⟩ := mem_image.1 h1
    obtain ⟨τ, hτ, h3⟩ := mem_image.1 h2
    obtain ⟨t, ht⟩ := exists_qc q
    have h4 := (hfc q (e t)).2 ⟨t, ht, rfl⟩
    rw [← h3, hfc'] at h4
    exact hU t (h4 ▸ hτ)
  have hcompl : univ.filter (fun τ : R → Perm (Fin (k + 2)) => ¬ ∃ j, ∀ t, eT t ≠ τ j) = univ.image e := by
    ext τ
    simp only [mem_filter, mem_univ, true_and, mem_image]
    constructor
    · intro h; exact hU' τ fun h' => h (mem_filter.1 h').2
    · rintro ⟨t, rfl⟩ h; exact hU t (mem_filter.2 ⟨mem_univ _, h⟩)
  refine ⟨S.image f ∪ U.image f', fun τ => ?_, fun g => ?_, ?_⟩
  · by_cases hτ : τ ∈ U
    · refine ⟨f' τ, ⟨mem_union_right _ (mem_image_of_mem _ hτ), (hfc' τ τ).2 rfl⟩, ?_⟩
      rintro c ⟨h1, h2⟩
      rcases mem_union.1 h1 with h3 | h3
      · obtain ⟨q, -, rfl⟩ := mem_image.1 h3
        obtain ⟨t, -, rfl⟩ := (hfc q τ).1 h2
        exact absurd hτ (hU t)
      · obtain ⟨τ', -, rfl⟩ := mem_image.1 h3
        rw [(hfc' τ' τ).1 h2]
    · obtain ⟨t, rfl⟩ := hU' τ hτ
      obtain ⟨q, ⟨h1, h2⟩, h3⟩ := hS.cov t
      refine ⟨f q, ⟨mem_union_left _ (mem_image_of_mem _ h1), (hfc q _).2 ⟨t, h2, rfl⟩⟩, ?_⟩
      rintro c ⟨h4, h5⟩
      rcases mem_union.1 h4 with h6 | h6
      · obtain ⟨q', h7, rfl⟩ := mem_image.1 h6
        obtain ⟨t', h8, h9⟩ := (hfc q' _).1 h5
        obtain rfl := he h9
        rw [h3 q' ⟨h7, h8⟩]
      · obtain ⟨τ', h7, rfl⟩ := mem_image.1 h6
        exact absurd ((hfc' τ' _).1 h5 ▸ h7) (hU t)
  · -- both parts are balanced
    have hQ : ∀ q : R → Q k, src (f (rot 1 q)) = tgt (f q) := fun q => funext fun j => pre_emb (q j)
    have b1 : ∑ c ∈ S.image f, g (src c) = ∑ c ∈ S.image f, g (tgt c) := by
      rw [sum_image hfi, sum_image hfi]
      symm
      refine sum_bij (fun q _ => rot 1 q) (fun q hq => hS.cl q hq 1) (fun q _ q' _ h => ?_) (fun q hq => ⟨rot (-1) q, hS.cl q hq _, ?_⟩)
        fun q _ => by rw [hQ]
      · have := congrArg (rot (-1)) h
        rwa [rot_rot, rot_rot, neg_add_cancel, rot_zero, rot_zero] at this
      · rw [rot_rot, add_neg_cancel, rot_zero]
    have b2 : ∑ τ, g (src (f' τ)) = ∑ τ, g (tgt (f' τ)) := by
      symm
      refine Fintype.sum_equiv (Equiv.piCongrRight fun _ => Equiv.mulRight (Equiv.addRight (1 : Fin (k + 2)))) _ _ fun τ => ?_
      congr 1
      funext j a b
      simp [src, tgt, pre, suf, f', rep, Fin.coeSucc_eq_succ]
    have b3 : ∑ t, g (src (f' (e t))) = ∑ t, g (tgt (f' (e t))) := by
      let toQ : T k → Q k := fun x => x.elim (fun p => .inl (p.1, some p.2)) .inr
      let s : T k → T k := fun x => x.elim (fun p => .inl (sh 1 p.1, p.2)) .inr
      have h1 : ∀ t : R → T k, f' (e t) = f fun j => toQ (t j) := by
        intro t; funext j
        simp only [f', e, f, toQ]
        rcases t j with ⟨α, b⟩ | b <;> rfl
      have h2 : ∀ t : R → T k, src (f' (e fun j => s (t j))) = tgt (f' (e t)) := by
        intro t
        rw [h1, h1, ← hQ]
        congr 2
        funext j
        simp only [rot, toQ, s]
        rcases t j with ⟨α, b⟩ | b <;> rfl
      have hs : Function.Injective s := by
        rintro (⟨α, b⟩ | b) (⟨β, c⟩ | c) h
        · simp only [s, Sum.elim_inl, Sum.inl.injEq, Prod.mk.injEq] at h
          have := congrArg (sh (-1)) h.1
          rw [sh_sh, sh_sh, neg_add_cancel, sh_zero, sh_zero] at this
          rw [this, h.2]
        · simp [s] at h
        · simp [s] at h
        · simpa [s] using h
      have hb : Function.Bijective fun (t : R → T k) j => s (t j) :=
        Finite.injective_iff_bijective.1 fun t t' h => funext fun j => hs (congrFun h j)
      rw [← hb.sum_comp]
      exact sum_congr rfl fun t _ => by rw [h2]
    have b4 : ∑ c ∈ U.image f', g (src c) = ∑ c ∈ U.image f', g (tgt c) := by
      rw [sum_image hf'.injOn, sum_image hf'.injOn]
      have h1 := sum_filter_add_sum_filter_not univ (fun τ : R → Perm (Fin (k + 2)) => ∃ j, ∀ t, eT t ≠ τ j) fun τ => g (src (f' τ))
      have h2 := sum_filter_add_sum_filter_not univ (fun τ : R → Perm (Fin (k + 2)) => ∃ j, ∀ t, eT t ≠ τ j) fun τ => g (tgt (f' τ))
      rw [hcompl, sum_image he.injOn] at h1 h2
      simp only [U]
      omega
    rw [sum_union hdis, sum_union hdis, b1, b4]
  · rw [card_union_of_disjoint hdis, card_image_of_injOn hfi, card_image_of_injective _ hf']
    have h1 := card_filter_add_card_filter_not (s := univ) (fun τ : R → Perm (Fin (k + 2)) => ∃ j, ∀ t, eT t ≠ τ j)
    rw [hcompl, card_image_of_injective _ he, card_univ, card_univ, Fintype.card_fun, Fintype.card_fun, card_T, Fintype.card_perm,
      Fintype.card_fin] at h1
    simp only [U]
    omega

/-! ## Words and arcs -/

/-- The row `s` covers the permutation that has the order of the word `X`. -/
def Fit (s : Sym k) (X : Fin (k + 2) → ℤ) : Prop := ∃ σ, cov s σ ∧ ∀ a b, σ a < σ b ↔ X a < X b

theorem Fit.ne {s : Sym k} {X : Fin (k + 2) → ℤ} (h : Fit s X) {a b : Fin (k + 2)} (hab : NE a b) : rep s a < rep s b ↔ X a < X b := by
  obtain ⟨σ, h1, h2⟩ := h
  exact (cov_ne h1 hab).trans (h2 a b)

theorem Fit.strict {s : Sym k} {X : Fin (k + 2) → ℤ} (h : Fit s X) (hs : ¬ ∃ α, s = .inl α) (a b : Fin (k + 2)) :
    rep s a < rep s b ↔ X a < X b := by
  obtain ⟨σ, h1, h2⟩ := h
  rcases s with α | τ
  · exact absurd ⟨α, rfl⟩ hs
  · rw [cov_inr] at h1
    subst h1
    exact h2 a b

theorem Fit.not_tied {s : Sym k} {X : Fin (k + 2) → ℤ} (h : Fit s X) (c : Fin (k + 2))
    (hc : (X 0 < X c ∧ X c < X (Fin.last _)) ∨ (X (Fin.last _) < X c ∧ X c < X 0)) : ¬ ∃ α, s = .inl α := by
  rintro ⟨α, rfl⟩
  obtain ⟨σ, h1, h2⟩ := h
  have := cov_between h1 c
  simp only [h2] at this
  tauto

theorem Fit.inj {s : Sym k} {X : Fin (k + 2) → ℤ} (h : Fit s X) {a b : Fin (k + 2)} (hab : X a = X b) : a = b := by
  obtain ⟨σ, -, h2⟩ := h
  refine σ.injective (le_antisymm (not_lt.1 fun h => ?_) (not_lt.1 fun h => ?_))
  · exact absurd ((h2 _ _).1 h) (by rw [hab]; exact lt_irrefl _)
  · exact absurd ((h2 _ _).1 h) (by rw [hab]; exact lt_irrefl _)

theorem Fit.pre {s : Sym k} {X : Fin (k + 2) → ℤ} (h : Fit s X) (a b : Fin (k + 1)) :
    ShortCycles.pre s a b ↔ X a.castSucc < X b.castSucc := h.ne (ne_castSucc a b)

theorem Fit.suf {s : Sym k} {X : Fin (k + 2) → ℤ} (h : Fit s X) (a b : Fin (k + 1)) :
    ShortCycles.suf s a b ↔ X a.succ < X b.succ := h.ne (ne_succ a b)

theorem exists_perm {n : ℕ} {X : Fin n → ℤ} (hX : Function.Injective X) : ∃ σ : Perm (Fin n), ∀ a b, σ a < σ b ↔ X a < X b := by
  have h : StrictMono (X ∘ Tuple.sort X) := (Tuple.monotone_sort X).strictMono_of_injective (hX.comp (Tuple.sort X).injective)
  refine ⟨(Tuple.sort X).symm, fun a b => ?_⟩
  rw [← h.lt_iff_lt]
  simp

/-- The window `x` shows the row `s`. -/
def Shows (s : Sym k) (x : Fin (k + 2) → ℚ) : Prop := ∀ a b, x a < x b ↔ rep s a < rep s b

theorem shows_of_fit {s : Sym k} {X : Fin (k + 2) → ℤ} (h : Fit s X) {x : Fin (k + 2) → ℚ} (h1 : ∀ a b, NE a b → X a < X b → x a < x b)
    (h2 : (∃ α, s = .inl α) → x 0 = x (Fin.last _))
    (h3 : (¬ ∃ α, s = .inl α) → (X 0 < X (Fin.last _) → x 0 < x (Fin.last _)) ∧ (X (Fin.last _) < X 0 → x (Fin.last _) < x 0)) :
    Shows s x := by
  have mk : ∀ a b, (X a < X b → x a < x b) → (X b < X a → x b < x a) → (x a < x b ↔ X a < X b) := by
    intro a b h4 h5
    refine ⟨fun h6 => ?_, h4⟩
    rcases lt_trichotomy (X a) (X b) with h7 | h7 | h7
    · exact h7
    · rw [h.inj h7] at h6; exact absurd h6 (lt_irrefl _)
    · exact absurd (h5 h7) (lt_asymm h6)
  have hsym : ∀ {a b : Fin (k + 2)}, NE a b → NE b a := fun h => ⟨fun h' => h.2 h'.symm, fun h' => h.1 h'.symm⟩
  intro a b
  by_cases hab : NE a b
  · exact (mk a b (h1 a b hab) (h1 b a (hsym hab))).trans (h.ne hab).symm
  · have hor : (a = 0 ∧ b = Fin.last _) ∨ (a = Fin.last _ ∧ b = 0) := by
      have h' : (a.1 = 0 ∧ b.1 = k + 1) ∨ (a.1 = k + 1 ∧ b.1 = 0) := by unfold NE at hab; omega
      exact h'.imp (fun h => ⟨Fin.ext h.1, Fin.ext h.2⟩) fun h => ⟨Fin.ext h.1, Fin.ext h.2⟩
    by_cases hs : ∃ α, s = .inl α
    · have e := h2 hs
      obtain ⟨α, rfl⟩ := hs
      have e' := rep_ends α
      rcases hor with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> simp [e, e']
    · rw [h.strict hs]
      obtain ⟨h4, h5⟩ := h3 hs
      rcases hor with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · exact mk _ _ h4 h5
      · exact mk _ _ h5 h4

/-- Extending an array by one column. -/
theorem extend (s : Sym k) (x : Fin (k + 1) → ℚ) (hx : ∀ a b, x a < x b ↔ pre s a b) :
    ∃ y, ∀ X : Fin (k + 2) → ℚ, (∀ a, X a.castSucc = x a) → X (Fin.last _) = y → Shows s X := by
  rcases s with α | σ
  · refine ⟨x 0, fun X h1 h2 a b => ?_⟩
    have h0 : rep (.inl α) (Fin.last (k + 1)) = rep (.inl α) (Fin.castSucc (0 : Fin (k + 1))) := (rep_ends α).symm
    induction a using Fin.lastCases <;> induction b using Fin.lastCases <;> simp only [h1, h2, h0, hx, pre]
  · obtain ⟨y, h1, h2⟩ := Order.exists_between_finsets ((univ.filter fun a : Fin (k + 1) => σ a.castSucc < σ (Fin.last _)).image x)
      ((univ.filter fun a : Fin (k + 1) => σ (Fin.last _) < σ a.castSucc).image x) (by
        intro p hp q hq
        obtain ⟨a, ha, rfl⟩ := mem_image.1 hp
        obtain ⟨b, hb, rfl⟩ := mem_image.1 hq
        exact (hx a b).2 ((mem_filter.1 ha).2.trans (mem_filter.1 hb).2))
    have h3 : ∀ a : Fin (k + 1), σ a.castSucc < σ (Fin.last _) → x a < y := fun a ha =>
      h1 _ (mem_image_of_mem _ (mem_filter.2 ⟨mem_univ _, ha⟩))
    have h4 : ∀ a : Fin (k + 1), σ (Fin.last _) < σ a.castSucc → y < x a := fun a ha =>
      h2 _ (mem_image_of_mem _ (mem_filter.2 ⟨mem_univ _, ha⟩))
    have h5 : ∀ a : Fin (k + 1), σ a.castSucc < σ (Fin.last _) ∨ σ (Fin.last _) < σ a.castSucc := fun a =>
      lt_or_gt_of_ne fun h => absurd (σ.injective h) (Fin.castSucc_lt_last a).ne
    refine ⟨y, fun X e1 e2 a b => ?_⟩
    change _ ↔ σ a < σ b
    induction a using Fin.lastCases with
    | last =>
      induction b using Fin.lastCases with
      | last => simp
      | cast b =>
        rw [e1, e2]
        exact ⟨fun h => (h5 b).resolve_left fun h' => lt_asymm h (h3 b h'), h4 b⟩
    | cast a =>
      induction b using Fin.lastCases with
      | last =>
        rw [e1, e2]
        exact ⟨fun h => (h5 a).resolve_right fun h' => lt_asymm h (h4 a h'), h3 a⟩
      | cast b => rw [e1, e1]; exact hx a b

/-- Lifting a walk, in one row. -/
theorem lift (s : ℕ → Sym k) : ∀ S : ℕ, (∀ t, t + 1 < S + 1 → suf (s t) = pre (s (t + 1))) →
    ∃ w : ℕ → ℚ, ∀ t < S + 1, Shows (s t) fun a => w (t + a.1)
  | 0, _ => by
    refine ⟨fun i => if h : i < k + 2 then rep (s 0) ⟨i, h⟩ else 0, fun t ht a b => ?_⟩
    obtain rfl : t = 0 := by omega
    simp only [zero_add, a.2, b.2, dif_pos, Fin.eta, Nat.cast_lt]
  | S + 1, h => by
    obtain ⟨w, hw⟩ := lift s S fun t ht => h t (by omega)
    obtain ⟨y, hy⟩ := extend (s (S + 1)) (fun a => w (S + 1 + a.1)) (by
      intro a b
      rw [← h S (by omega)]
      have := hw S (by omega) a.succ b.succ
      simp only [Fin.val_succ] at this
      rw [show S + 1 + a.1 = S + (a.1 + 1) by omega, show S + 1 + b.1 = S + (b.1 + 1) by omega]
      exact this)
    refine ⟨Function.update w (S + 1 + (k + 1)) y, fun t ht => ?_⟩
    rcases Nat.lt_or_ge t (S + 1) with h1 | h1
    · have : (fun a : Fin (k + 2) => Function.update w (S + 1 + (k + 1)) y (t + a.1)) = fun a => w (t + a.1) :=
        funext fun a => Function.update_of_ne (by have := a.2; omega) _ _
      rw [this]
      exact hw t h1
    · obtain rfl : t = S + 1 := by omega
      refine hy _ (fun a => ?_) ?_
      · exact Function.update_of_ne (by have := a.2; simp; omega) _ _
      · exact Function.update_self ..

/-! ## Assembling the cycle -/

/-- The vertices on the walk of the joining word. -/
def vt (Z : R → ℕ → ℤ) (u : ℕ) : R → Fin (k + 1) → Fin (k + 1) → Prop := fun j a b => Z j (u + a.1) < Z j (u + b.1)

theorem src_fit {c : R → Sym k} {Z : R → ℕ → ℤ} {u : ℕ} (h : ∀ j, Fit (c j) fun a => Z j (u + a.1)) : src c = vt Z u := by
  funext j a b
  exact propext ((h j).pre a b)

theorem tgt_fit {c : R → Sym k} {Z : R → ℕ → ℤ} {u : ℕ} (h : ∀ j, Fit (c j) fun a => Z j (u + a.1)) : tgt c = vt Z (u + 1) := by
  funext j a b
  refine propext (((h j).suf a b).trans ?_)
  simp only [Fin.val_succ, vt]
  rw [show u + (a.1 + 1) = u + 1 + a.1 by omega, show u + (b.1 + 1) = u + 1 + b.1 by omega]

theorem walk_range {A V : Type*} {src tgt : A → V} (c : ℕ → A) (p : ℕ → V) : ∀ K, (∀ u < K, src (c u) = p u ∧ tgt (c u) = p (u + 1)) →
    Walk src tgt (p 0) ((List.range K).map c) (p K)
  | 0, _ => rfl
  | K + 1, h => by
    rw [List.range_succ, List.map_append]
    exact walk_append.2 ⟨p K, walk_range c p K fun u hu => h u (by omega), h K (by omega)⟩

theorem walk_get {A V : Type*} {src tgt : A → V} (d : A) : ∀ (l : List A) (u v : V), Walk src tgt u l v → l ≠ [] →
    src (l.getD 0 d) = u ∧ ∀ t, t + 1 < l.length → tgt (l.getD t d) = src (l.getD (t + 1) d)
  | [], _, _, _, h => absurd rfl h
  | [a], u, v, h, _ => ⟨h.1, fun t ht => by simp at ht⟩
  | a :: b :: l, u, v, h, _ => by
    obtain ⟨h1, h2⟩ := walk_get d (b :: l) _ v h.2 (by simp)
    refine ⟨h.1, fun t ht => ?_⟩
    cases t with
    | zero => exact h1.symm
    | succ t => exact h2 t (by simpa using ht)

theorem assemble [Fintype R] [DecidableEq R] {𝒜 : Finset (R → Sym k)} (hcov : ∀ τ : R → Perm (Fin (k + 2)), ∃! c, c ∈ 𝒜 ∧ ∀ j, cov (c j) (τ j))
    (hbal : ∀ g : (R → Fin (k + 1) → Fin (k + 1) → Prop) → ℕ, ∑ c ∈ 𝒜, g (src c) = ∑ c ∈ 𝒜, g (tgt c))
    (Z : R → ℕ → ℤ) (hZ : vt (k := k) Z (2 * k + 4) = vt Z 0) (c : ℕ → R → Sym k)
    (hc : ∀ u < 2 * k + 4, c u ∈ 𝒜 ∧ ∀ j, Fit (c u j) fun a => Z j (u + a.1))
    (hinj : ∀ u < 2 * k + 4, ∀ u' < 2 * k + 4, c u = c u' → u = u')
    {e₀ : R → Sym k} (he : e₀ ∈ 𝒜) (hne : ∀ u < 2 * k + 4, c u ≠ e₀) (ht : tgt e₀ = vt Z 0)
    (hcon : ∀ a ∈ 𝒜, ∀ b ∈ 𝒜, Relation.ReflTransGen (fun x y => ∃ e ∈ 𝒜, (∀ u < 2 * k + 4, c u ≠ e) ∧ src e = x ∧ tgt e = y) (src a) (src b))
    (hrow : ∀ (j : R) (S : ℕ) (s : ℕ → Sym k), (∀ t, t + 1 < S + 1 → suf (s t) = pre (s (t + 1))) → s S = e₀ j → pre (s 0) = vt Z 0 j →
      (∀ u < 2 * k + 4, s (S + 1 + u) = c u j) →
      ∃ z : ℕ → ℚ, ∀ t < S + 1 + (2 * k + 4), Shows (s t) fun a => z ((t + a.1) % (S + 1 + (2 * k + 4)))) :
    ∃ A : R → ZMod 𝒜.card → ℕ, IsUCycle (k + 2) A ∧ TiesAtEnds (k + 2) A ∧ k + 2 ≤ 𝒜.card := by
  let rl := (List.range (2 * k + 4)).map c
  have hrl : ∀ a, a ∈ rl ↔ ∃ u < 2 * k + 4, c u = a := by simp [rl]
  have hrn : rl.Nodup := List.Nodup.map_on (fun u hu u' hu' h => hinj u (List.mem_range.1 hu) u' (List.mem_range.1 hu') h) List.nodup_range
  have hrw : Walk src tgt (vt (k := k) Z 0) rl (vt Z 0) := by
    have := walk_range (src := src) (tgt := tgt) c (vt (k := k) Z) (2 * k + 4) fun u hu => ⟨src_fit (hc u hu).2, tgt_fit (hc u hu).2⟩
    rwa [hZ] at this
  have hrs : rl.toFinset ⊆ 𝒜 := by
    intro a ha
    obtain ⟨u, hu, rfl⟩ := (hrl a).1 (List.mem_toFinset.1 ha)
    exact (hc u hu).1
  have hE : ∀ a, a ∈ 𝒜 \ rl.toFinset ↔ a ∈ 𝒜 ∧ ∀ u < 2 * k + 4, c u ≠ a := by
    intro a
    rw [mem_sdiff, List.mem_toFinset, hrl]
    push Not
    rfl
  obtain ⟨l, l1, l2, l3⟩ := euler (src := src) (tgt := tgt) (𝒜 \ rl.toFinset) (by
      intro g
      have h1 := walk_sum g rl _ _ hrw
      rw [← List.sum_toFinset _ hrn, ← List.sum_toFinset _ hrn] at h1
      have h2 := sum_sdiff (f := fun a => g (src a)) hrs
      have h3 := sum_sdiff (f := fun a => g (tgt a)) hrs
      have h4 := hbal g
      omega) (by
      intro a ha b hb
      refine Relation.ReflTransGen.mono ?_ _ _ (hcon a ((hE a).1 ha).1 b ((hE b).1 hb).1)
      rintro x y ⟨e, h1, h2, h3⟩
      exact ⟨e, (hE e).2 ⟨h1, h2⟩, h3⟩) ((hE e₀).2 ⟨he, hne⟩)
  rw [ht] at l3
  obtain ⟨L, hL⟩ : ∃ L, L = l ++ [e₀] ++ rl := ⟨_, rfl⟩
  have hLn : L.Nodup := by
    rw [hL]
    refine List.nodup_append.2 ⟨l1, hrn, ?_⟩
    rintro a ha b hb rfl
    exact (mem_sdiff.1 ((l2 a).1 ha)).2 (List.mem_toFinset.2 hb)
  have hLm : ∀ a, a ∈ L ↔ a ∈ 𝒜 := by
    intro a
    rw [hL, List.mem_append, l2, mem_sdiff, List.mem_toFinset]
    constructor
    · rintro (h | h)
      · exact h.1
      · exact hrs (List.mem_toFinset.2 h)
    · intro h
      by_cases h' : a ∈ rl
      · exact Or.inr h'
      · exact Or.inl ⟨h, h'⟩
  have hLw : Walk src tgt (vt Z 0) L (vt Z 0) := by rw [hL]; exact walk_append.2 ⟨_, l3, hrw⟩
  have hLl : L.length = l.length + 1 + (2 * k + 4) := by simp [hL, rl]; omega
  have hcard : 𝒜.card = l.length + 1 + (2 * k + 4) := by
    rw [← hLl, ← List.toFinset_card_of_nodup hLn]
    congr 1
    ext a
    rw [List.mem_toFinset, hLm]
  obtain ⟨g1, g2⟩ := walk_get e₀ L _ _ hLw (by rintro rfl; simp at hLl)
  have ge : L.getD l.length e₀ = e₀ := by simp [hL]
  have gr : ∀ u < 2 * k + 4, L.getD (l.length + 1 + u) e₀ = c u := by
    intro u hu
    rw [hL, List.getD_append_right _ _ _ _ (by simp)]
    simp [rl, hu]
  choose z hz using fun j => hrow j l.length (fun t => L.getD t e₀ j) (fun t h => congrFun (g2 t (by omega)) j) (congrFun ge j)
    (congrFun g1 j) fun u hu => congrFun (gr u hu) j
  rw [← hcard] at hz
  have hpos : 0 < 𝒜.card := by omega
  have : NeZero 𝒜.card := ⟨hpos.ne'⟩
  -- integer entries
  let rk : R → ℕ → ℕ := fun j x => ((range 𝒜.card).filter fun y => z j y < z j x).card
  have hrk : ∀ j x y, x < 𝒜.card → y < 𝒜.card → (rk j x < rk j y ↔ z j x < z j y) := by
    intro j x y hx hy
    have mono : ∀ p q, z j p ≤ z j q → rk j p ≤ rk j q := fun p q h =>
      card_le_card fun i hi => mem_filter.2 ⟨(mem_filter.1 hi).1, (mem_filter.1 hi).2.trans_le h⟩
    refine ⟨fun h => not_le.1 fun h' => absurd (mono y x h') (not_le.2 h), fun h => card_lt_card ⟨fun i hi => ?_, fun h' => ?_⟩⟩
    · exact mem_filter.2 ⟨(mem_filter.1 hi).1, (mem_filter.1 hi).2.trans h⟩
    · exact lt_irrefl _ (mem_filter.1 (h' (mem_filter.2 ⟨mem_range.2 hx, h⟩))).2
  have hval : ∀ (t : ZMod 𝒜.card) (a : ℕ), (t + (a : ZMod 𝒜.card)).val = (t.val + a) % 𝒜.card := by
    intro t a
    rw [ZMod.val_add, ZMod.val_natCast, Nat.add_mod_mod]
  have hsh : ∀ (t : ZMod 𝒜.card) (j : R) (a b : Fin (k + 2)),
      rk j (t + (a.1 : ZMod 𝒜.card)).val < rk j (t + (b.1 : ZMod 𝒜.card)).val ↔ rep (L.getD t.val e₀ j) a < rep (L.getD t.val e₀ j) b := by
    intro t j a b
    rw [hrk j _ _ (ZMod.val_lt _) (ZMod.val_lt _), hval, hval]
    exact hz j t.val (ZMod.val_lt t) a b
  refine ⟨fun j x => rk j x.val, fun σ => ?_, fun t j a b hab h => ?_, by omega⟩
  · obtain ⟨a, ⟨h1, h2⟩, h3⟩ := hcov σ
    have hg : ∀ (t : ℕ) (h : t < L.length), L.getD t e₀ = L[t] := fun t h => List.getD_eq_getElem _ _ h
    obtain ⟨t, h4, h5⟩ := List.mem_iff_getElem.1 ((hLm a).2 h1)
    have h4' : t < 𝒜.card := by omega
    refine ⟨(t : ZMod 𝒜.card), fun j x y hxy => ?_, fun t' ht' => ?_⟩
    · rw [hsh, ZMod.val_natCast, Nat.mod_eq_of_lt h4', hg t h4, h5] at hxy
      exact h2 j x y hxy
    · have h6 : t'.val < L.length := by have := ZMod.val_lt t'; omega
      have h7 : L[t'.val] = a := by
        refine h3 _ ⟨(hLm _).1 (List.getElem_mem h6), fun j x y hxy => ht' j x y ?_⟩
        rw [hsh, hg _ h6]
        exact hxy
      have h8 : t'.val = t := (List.Nodup.getElem_inj_iff hLn).1 (h7.trans h5.symm)
      rw [← h8, ZMod.natCast_zmod_val]
  · have h1 := (hsh t j a b).not.1 (by simp only at h ⊢; omega)
    have h2 := (hsh t j b a).not.1 (by simp only at h ⊢; omega)
    have hab' : a.1 < b.1 := hab
    by_contra h3
    have : a = b := rep_inj (L.getD t.val e₀ j) ⟨by omega, by omega⟩ (by omega)
    exact absurd this hab.ne

theorem exists_arc {𝒜 : Finset (R → Sym k)} (hcov : ∀ τ : R → Perm (Fin (k + 2)), ∃! c, c ∈ 𝒜 ∧ ∀ j, cov (c j) (τ j))
    (X : R → Fin (k + 2) → ℤ) (hX : ∀ j, Function.Injective (X j)) : ∃ c ∈ 𝒜, ∀ j, Fit (c j) (X j) := by
  choose σ hσ using fun j => exists_perm (hX j)
  obtain ⟨c, ⟨h1, h2⟩, -⟩ := hcov σ
  exact ⟨c, h1, fun j => ⟨σ j, h2 j, hσ j⟩⟩

/-- The windows of a joining word `J` that has the order of `Z`, up to the prescribed ties. -/
theorem row_common {Z : ℕ → ℤ} {J : ℕ → ℚ} {Bad : ℕ → Prop} {s : Sym k} {u : ℕ} (hu : u < 2 * k + 4) (hf : Fit s fun a => Z (u + a.1))
    (hcmp : ∀ v v', v ≤ 3 * k + 4 → v' ≤ 3 * k + 4 → v ≤ v' + (k + 1) → v' ≤ v + (k + 1) → ¬ (Bad v ∧ v' = v + (k + 1)) →
      ¬ (Bad v' ∧ v = v' + (k + 1)) → Z v < Z v' → J v < J v')
    (h1 : Bad u → (∃ α, s = .inl α) → J u = J (u + (k + 1)))
    (h2 : Bad u → (¬ ∃ α, s = .inl α) → (Z u < Z (u + (k + 1)) → J u < J (u + (k + 1))) ∧ (Z (u + (k + 1)) < Z u → J (u + (k + 1)) < J u))
    (h3 : ¬ Bad u → ∃ c < k + 2, (Z u < Z (u + c) ∧ Z (u + c) < Z (u + (k + 1))) ∨ (Z (u + (k + 1)) < Z (u + c) ∧ Z (u + c) < Z u)) :
    Shows s fun a => J (u + a.1) := by
  have hb : ¬ Bad u → ¬ ∃ α, s = .inl α := by
    intro h
    obtain ⟨c, hc, hc'⟩ := h3 h
    exact hf.not_tied ⟨c, hc⟩ (by simpa using hc')
  refine shows_of_fit hf (fun a b hab h => ?_) (fun hs => ?_) fun hs => ?_
  · have := a.2; have := b.2
    unfold NE at hab
    exact hcmp _ _ (by omega) (by omega) (by omega) (by omega) (fun h => hab.1 (by omega)) (fun h => hab.2 (by omega)) h
  · by_cases h : Bad u
    · simpa using h1 h hs
    · exact absurd hs (hb h)
  · by_cases h : Bad u
    · simpa using h2 h hs
    · simp only [Fin.val_zero, add_zero, Fin.val_last]
      exact ⟨hcmp _ _ (by omega) (by omega) (by omega) (by omega) (fun h' => h h'.1) (by omega),
        hcmp _ _ (by omega) (by omega) (by omega) (by omega) (by omega) fun h' => h h'.1⟩

end Graph

/-! ## The joining word for `n ≥ 4` -/

section Large
variable {k : ℕ}

/-- The joining word `X L H T A`. -/
def ZA (k v : ℕ) : ℤ :=
  if v < k + 1 then 10 * (k + 1) - v else if v < 2 * k + 2 then v - 10 * (k + 1) else if v = 2 * k + 2 then 100 * (k + 1)
    else if v = 2 * k + 3 then 0 else 10 * (k + 1) - v

theorem ZA_val (k v : ℕ) : (v ≤ k ∧ ZA k v = 10 * (k + 1) - v) ∨ (k + 1 ≤ v ∧ v ≤ 2 * k + 1 ∧ ZA k v = v - 10 * (k + 1)) ∨
    (v = 2 * k + 2 ∧ ZA k v = 100 * (k + 1)) ∨ (v = 2 * k + 3 ∧ ZA k v = 0) ∨ (2 * k + 4 ≤ v ∧ ZA k v = 10 * (k + 1) - v) := by
  unfold ZA
  split_ifs <;> omega

theorem ZA_inj {v v' : ℕ} (h1 : v ≤ 3 * k + 4) (h2 : v' ≤ 3 * k + 4) (h : ZA k v = ZA k v') : v = v' := by
  have := ZA_val k v
  have := ZA_val k v'
  omega

theorem ZA_up {v : ℕ} (h : v ≤ 3 * k + 3) : ZA k v < ZA k (v + 1) ↔ (k + 1 ≤ v ∧ v ≤ 2 * k + 1) ∨ v = 2 * k + 3 := by
  have := ZA_val k v
  have := ZA_val k (v + 1)
  omega

/-- A word with the stated properties has the order of `ZA`, except for the two pairs that may be tied. -/
theorem cmpA {J : ℕ → ℚ} {B : ℚ} (pX : ∀ v v', v < v' → v' ≤ k → J v' < J v) (pXl : ∀ v < k, -B < J v) (pXl' : ∀ v ≤ k, -B - 1 ≤ J v)
    (pL : ∀ v v', k + 1 ≤ v → v < v' → v' ≤ 2 * k + 1 → J v < J v') (pLl : J (2 * k + 1) = -B - 1)
    (pLu : ∀ v, k + 1 ≤ v → v ≤ 2 * k + 1 → J v ≤ -B - 1) (jH : J (2 * k + 2) = B + 1) (pT : -B ≤ J (2 * k + 3) ∧ J (2 * k + 3) < B)
    (pA : ∀ v, 2 * k + 4 ≤ v → v ≤ 3 * k + 4 → -B < J v ∧ J v < B) (pTA : ∀ v, 2 * k + 4 ≤ v → v < 3 * k + 4 → J (2 * k + 3) < J v)
    (pAA : ∀ v v', 2 * k + 4 ≤ v → v < v' → v' ≤ 3 * k + 4 → J v' < J v) (v v' : ℕ) (a1 : v ≤ 3 * k + 4) (a2 : v' ≤ 3 * k + 4)
    (a3 : v ≤ v' + (k + 1)) (a4 : v' ≤ v + (k + 1)) (a5 : ¬ ((v = k ∨ v = 2 * k + 3) ∧ v' = v + (k + 1)))
    (a6 : ¬ ((v' = k ∨ v' = 2 * k + 3) ∧ v = v' + (k + 1))) (hZ : ZA k v < ZA k v') : J v < J v' := by
  rcases ZA_val k v with ⟨c1, e1⟩ | ⟨c1, c1', e1⟩ | ⟨c1, e1⟩ | ⟨c1, e1⟩ | ⟨c1, e1⟩ <;>
    rcases ZA_val k v' with ⟨c2, e2⟩ | ⟨c2, c2', e2⟩ | ⟨c2, e2⟩ | ⟨c2, e2⟩ | ⟨c2, e2⟩ <;> rw [e1, e2] at hZ <;> try (exfalso; omega)
  · exact pX v' v (by omega) c1
  · rcases Nat.lt_or_ge v' k with h | h
    · linarith [pXl v' h, pLu v c1 c1']
    · linarith [pL v (2 * k + 1) c1 (by omega) le_rfl, pXl' v' c2]
  · exact pL v v' c1 (by omega) c2'
  · rw [c2, jH]; linarith [pLu v c1 c1', pT.1, pT.2]
  · rw [c2]; linarith [pLu v c1 c1', pT.1]
  · linarith [pLu v c1 c1', (pA v' c2 a2).1]
  · rw [c1, c2, jH]; linarith [pT.2]
  · rw [c1]; exact pTA v' c2 (by omega)
  · rw [c2, jH]; linarith [(pA v c1 a1).2]
  · exact pAA v' v c2 (by omega) a1

set_option maxHeartbeats 1000000 in
theorem rowA (hk : 2 ≤ k) (S : ℕ) (s : ℕ → Sym k) (hch : ∀ t, t + 1 < S + 1 → suf (s t) = pre (s (t + 1)))
    (h0 : ∀ a b, pre (s 0) a b ↔ b < a) (h1 : ∀ a b, suf (s S) a b ↔ b < a) (h2 : ∀ a, a ≠ Fin.last _ → rep (s S) (Fin.last _) < rep (s S) a)
    (h3 : ∀ u < 2 * k + 4, Fit (s (S + 1 + u)) fun a => ZA k (u + a.1)) :
    ∃ z : ℕ → ℚ, ∀ t < S + 1 + (2 * k + 4), Shows (s t) fun a => z ((t + a.1) % (S + 1 + (2 * k + 4))) := by
  classical
  obtain ⟨w, hw⟩ := lift s S hch
  obtain ⟨B, hB⟩ : ∃ B : ℚ, ∀ i ≤ S + 1 + k, -B < w i ∧ w i < B := by
    refine ⟨∑ i ∈ range (S + 1 + k + 1), |w i| + 1, fun i hi => ?_⟩
    have := single_le_sum (f := fun i => |w i|) (fun i _ => abs_nonneg _) (mem_range.2 (Nat.lt_succ_of_le hi))
    exact abs_lt.1 (by linarith)
  let t1 : Prop := ∃ α, s (S + 1 + k) = .inl α
  let t2 : Prop := ∃ α, s (S + 1 + (2 * k + 3)) = .inl α
  let z : ℕ → ℚ := fun i => if i < S + 1 + k then w i else if i = S + 1 + k then (if t1 then -B - 1 else w i)
    else if i < S + 1 + (2 * k + 2) then (i : ℚ) - (S + 1 + (2 * k + 1) : ℕ) - B - 1 else if i = S + 1 + (2 * k + 2) then B + 1
    else if t2 then w k else -B
  let J : ℕ → ℚ := fun v => z ((S + 1 + v) % (S + 1 + (2 * k + 4)))
  have jm : ∀ v < 2 * k + 4, J v = z (S + 1 + v) := fun v hv => by simp only [J]; rw [Nat.mod_eq_of_lt (by omega)]
  have jX : ∀ v < k, J v = w (S + 1 + v) := fun v hv => by rw [jm v (by omega)]; exact if_pos (by omega)
  have jk : J k = if t1 then -B - 1 else w (S + 1 + k) := by
    rw [jm k (by omega)]; simp only [z]; rw [if_neg (by omega), if_pos trivial]
  have jL : ∀ v, k + 1 ≤ v → v ≤ 2 * k + 1 → J v = (v : ℚ) - (2 * k + 1 : ℕ) - B - 1 := fun v h h' => by
    rw [jm v (by omega)]; simp only [z]; rw [if_neg (by omega), if_neg (by omega), if_pos (by omega)]; push_cast; ring
  have jH : J (2 * k + 2) = B + 1 := by
    rw [jm _ (by omega)]; simp only [z]; rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_pos trivial]
  have jT : J (2 * k + 3) = if t2 then w k else -B := by
    rw [jm _ (by omega)]; simp only [z]; rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega)]
  have jA : ∀ v, 2 * k + 4 ≤ v → v ≤ 3 * k + 4 → J v = w (v - (2 * k + 4)) := fun v h h' => by
    simp only [J]
    rw [show S + 1 + v = v - (2 * k + 4) + (S + 1 + (2 * k + 4)) by omega, Nat.add_mod_right, Nat.mod_eq_of_lt (by omega)]
    exact if_pos (by omega)
  have wA : ∀ v v', v < v' → v' ≤ k → w v' < w v := fun v v' h h' => by
    have := (hw 0 (by omega) (Fin.castSucc ⟨v', by omega⟩) (Fin.castSucc ⟨v, by omega⟩)).2 ((h0 _ _).2 h)
    simpa using this
  have wX : ∀ v v', v < v' → v' ≤ k → w (S + 1 + v') < w (S + 1 + v) := fun v v' h h' => by
    have := (hw S (by omega) (Fin.succ ⟨v', by omega⟩) (Fin.succ ⟨v, by omega⟩)).2 ((h1 _ _).2 h)
    simp only [Fin.val_succ] at this
    rw [show S + 1 + v' = S + (v' + 1) by omega, show S + 1 + v = S + (v + 1) by omega]
    exact this
  have pX : ∀ v v', v < v' → v' ≤ k → J v' < J v := fun v v' h h' => by
    rw [jX v (by omega)]
    rcases Nat.lt_or_ge v' k with h4 | h4
    · rw [jX v' h4]; exact wX v v' h h'
    · obtain rfl : v' = k := by omega
      rw [jk]
      split_ifs
      · have := (hB (S + 1 + v) (by omega)).1; linarith
      · exact wX v v' h h'
  have pXl : ∀ v < k, -B < J v := fun v h => by rw [jX v h]; exact (hB _ (by omega)).1
  have pXl' : ∀ v ≤ k, -B - 1 ≤ J v := fun v h => by
    rcases Nat.lt_or_ge v k with h4 | h4
    · have := pXl v h4; linarith
    · obtain rfl : v = k := by omega
      rw [jk]
      split_ifs
      · exact le_rfl
      · have := (hB (S + 1 + v) (by omega)).1; linarith
  have hB0 : 0 < B := by have := hB 0 (by omega); linarith
  have pL : ∀ v v', k + 1 ≤ v → v < v' → v' ≤ 2 * k + 1 → J v < J v' := fun v v' h h' h'' => by
    rw [jL v h (by omega), jL v' (by omega) h'']
    have : (v : ℚ) < v' := by exact_mod_cast h'
    linarith
  have pLl : J (2 * k + 1) = -B - 1 := by rw [jL _ (by omega) le_rfl]; ring
  have pLu : ∀ v, k + 1 ≤ v → v ≤ 2 * k + 1 → J v ≤ -B - 1 := fun v h h' => by
    rcases Nat.lt_or_ge v (2 * k + 1) with h4 | h4
    · rw [← pLl]; exact (pL v _ h h4 le_rfl).le
    · obtain rfl : v = 2 * k + 1 := by omega
      exact pLl.le
  have pT : -B ≤ J (2 * k + 3) ∧ J (2 * k + 3) < B := by
    rw [jT]
    have := hB k (by omega)
    split_ifs
    · exact ⟨this.1.le, this.2⟩
    · exact ⟨le_rfl, by linarith⟩
  have pA : ∀ v, 2 * k + 4 ≤ v → v ≤ 3 * k + 4 → -B < J v ∧ J v < B := fun v h h' => by rw [jA v h h']; exact hB _ (by omega)
  have pTA : ∀ v, 2 * k + 4 ≤ v → v < 3 * k + 4 → J (2 * k + 3) < J v := fun v h h' => by
    rw [jT]
    split_ifs
    · rw [jA v h (by omega)]; exact wA _ _ (by omega) le_rfl
    · exact (pA v h (by omega)).1
  have pAA : ∀ v v', 2 * k + 4 ≤ v → v < v' → v' ≤ 3 * k + 4 → J v' < J v := fun v v' h h' h'' => by
    rw [jA v h (by omega), jA v' (by omega) h'']; exact wA _ _ (by omega) (by omega)
  refine ⟨z, fun t ht => ?_⟩
  rcases Nat.lt_or_ge t S with h4 | h4
  · have : (fun a : Fin (k + 2) => z ((t + a.1) % (S + 1 + (2 * k + 4)))) = fun a => w (t + a.1) := funext fun a => by
      have := a.2
      rw [Nat.mod_eq_of_lt (by omega)]
      exact if_pos (by omega)
    rw [this]
    exact hw t (by omega)
  rcases Nat.lt_or_ge S t with h5 | h5
  · obtain ⟨u, rfl⟩ : ∃ u, t = S + 1 + u := ⟨t - (S + 1), by omega⟩
    have hu : u < 2 * k + 4 := by omega
    have : (fun a : Fin (k + 2) => z ((S + 1 + u + a.1) % (S + 1 + (2 * k + 4)))) = fun a => J (u + a.1) :=
      funext fun a => by simp only [J]; rw [add_assoc (S + 1) u a.1]
    rw [this]
    refine row_common (Bad := fun u => u = k ∨ u = 2 * k + 3) hu (h3 u hu) ?_ ?_ ?_ ?_
    · exact cmpA pX pXl pXl' pL pLl pLu jH pT pA pTA pAA
    · rintro (rfl | rfl) hs
      · rw [show u + (u + 1) = 2 * u + 1 by omega, pLl, jk, if_pos hs]
      · rw [show 2 * k + 3 + (k + 1) = 3 * k + 4 by omega, jA _ (by omega) le_rfl, jT, if_pos hs]
        congr 1; omega
    · rintro (rfl | rfl) hs
      · rw [show u + (u + 1) = 2 * u + 1 by omega, pLl, jk, if_neg hs]
        refine ⟨fun h => ?_, fun _ => ?_⟩
        · exfalso; have := ZA_val u u; have := ZA_val u (2 * u + 1); omega
        · have := (hB (S + 1 + u) (by omega)).1; linarith
      · rw [show 2 * k + 3 + (k + 1) = 3 * k + 4 by omega, jT, if_neg hs]
        refine ⟨fun _ => (pA _ (by omega) le_rfl).1, fun h => ?_⟩
        exfalso; have := ZA_val k (2 * k + 3); have := ZA_val k (3 * k + 4); omega
    · intro hb
      have hb' : u ≠ k ∧ u ≠ 2 * k + 3 := not_or.1 hb
      obtain ⟨c, hc, hc'⟩ : ∃ c < k + 2, (u < k ∧ u + c = k) ∨ (u = k + 1 ∧ c = 1) ∨ (u = k + 2 ∧ u + c = 2 * k + 1) ∨
          (k + 3 ≤ u ∧ u ≤ 2 * k + 1 ∧ u + c = 2 * k + 3) ∨ (u = 2 * k + 2 ∧ c = 2) := by
        rcases Nat.lt_or_ge u k with h | h
        · exact ⟨k - u, by omega, by omega⟩
        rcases Nat.lt_or_ge u (k + 2) with h | h
        · exact ⟨1, by omega, by omega⟩
        rcases Nat.lt_or_ge u (k + 3) with h | h
        · exact ⟨2 * k + 1 - u, by omega, by omega⟩
        rcases Nat.lt_or_ge u (2 * k + 2) with h | h
        · exact ⟨2 * k + 3 - u, by omega, by omega⟩
        · exact ⟨2, by omega, by omega⟩
      refine ⟨c, hc, ?_⟩
      have := ZA_val k u
      have := ZA_val k (u + c)
      have := ZA_val k (u + (k + 1))
      omega
  · obtain rfl : t = S := by omega
    have e : ∀ a : Fin (k + 2), z ((t + a.1) % (t + 1 + (2 * k + 4))) = if a = Fin.last _ then J k else w (t + a.1) := by
      intro a
      have := a.2
      rw [Nat.mod_eq_of_lt (by omega)]
      split_ifs with h
      · subst h; rw [jm k (by omega)]; congr 1; simp; omega
      · have : a.1 ≠ k + 1 := fun h' => h (Fin.ext h')
        exact if_pos (by omega)
    have hl : ∀ a : Fin (k + 2), a ≠ Fin.last _ → J k < w (t + a.1) := by
      intro a ha
      have ha' : a.1 ≠ k + 1 := fun h' => ha (Fin.ext h')
      have := a.2
      rw [jk]
      split_ifs
      · linarith [(hB (t + a.1) (by omega)).1]
      · have := (hw t (by omega) (Fin.last _) a).2 (h2 a ha)
        rw [show t + 1 + k = t + (k + 1) by omega]
        exact this
    intro a b
    simp only [e]
    by_cases ha : a = Fin.last _ <;> by_cases hb : b = Fin.last _
    · subst ha; subst hb; simp
    · subst ha; rw [if_pos rfl, if_neg hb]; exact iff_of_true (hl b hb) (h2 b hb)
    · subst hb; rw [if_pos rfl, if_neg ha]; exact iff_of_false (lt_asymm (hl a ha)) (lt_asymm (h2 a ha))
    · rw [if_neg ha, if_neg hb]; exact hw t (by omega) a b

set_option maxHeartbeats 1000000 in
/-- The graph without the arcs of the joining word is strongly connected. -/
theorem connect (hk : 2 ≤ k) {R : Type*} (j₀ : R) {𝒜 : Finset (R → Sym k)}
    (hcov : ∀ τ : R → Perm (Fin (k + 2)), ∃! c, c ∈ 𝒜 ∧ ∀ j, cov (c j) (τ j)) (c : ℕ → R → Sym k)
    (hc : ∀ u < 2 * k + 4, c u ∈ 𝒜 ∧ ∀ j, Fit (c u j) fun a => ZA k (u + a.1)) :
    ∀ a ∈ 𝒜, ∀ b ∈ 𝒜, Relation.ReflTransGen (fun x y => ∃ e ∈ 𝒜, (∀ u < 2 * k + 4, c u ≠ e) ∧ src e = x ∧ tgt e = y) (src a) (src b) := by
  intro a ha b hb
  let y : R → ℕ → ℤ := fun j i =>
    if h : i < k + 1 then rep (a j) (Fin.castSucc ⟨i, h⟩)
    else if i = k + 1 then (if rep (a j) (Fin.castSucc ⟨k, by omega⟩) < rep (a j) (Fin.castSucc ⟨k - 1, by omega⟩) then k + 2 else -1)
    else if h : i - (k + 2) < k + 1 then
      (if rep (b j) (Fin.castSucc 0) + rep (b j) (Fin.castSucc ⟨1, by omega⟩) < 2 * rep (b j) (Fin.castSucc ⟨i - (k + 2), h⟩)
        then rep (b j) (Fin.castSucc ⟨i - (k + 2), h⟩) + (k + 3) else rep (b j) (Fin.castSucc ⟨i - (k + 2), h⟩) - (k + 3))
    else 0
  have hbd : ∀ (s : Sym k) (i : Fin (k + 2)), rep s i < k + 2 := by
    intro s i
    rcases s with α | σ
    · exact (α _).2.trans (Nat.lt_succ_self _)
    · exact (σ i).2
  have hri : ∀ (s : Sym k) (i i' : Fin (k + 1)), rep s i.castSucc = rep s i'.castSucc → i = i' := fun s i i' h =>
    Fin.castSucc_injective _ (rep_inj s (ne_castSucc i i') h)
  have y1 : ∀ j i (h : i < k + 1), y j i = rep (a j) (Fin.castSucc ⟨i, h⟩) := fun j i h => dif_pos h
  have y2 : ∀ j, y j (k + 1) = if rep (a j) (Fin.castSucc ⟨k, by omega⟩) < rep (a j) (Fin.castSucc ⟨k - 1, by omega⟩) then (k : ℤ) + 2 else -1 :=
    fun j => by simp only [y]; rw [dif_neg (by omega), if_pos trivial]
  have y3 : ∀ j i (h : i < k + 1), y j (k + 2 + i) =
      if rep (b j) (Fin.castSucc 0) + rep (b j) (Fin.castSucc ⟨1, by omega⟩) < 2 * rep (b j) (Fin.castSucc ⟨i, h⟩)
        then (rep (b j) (Fin.castSucc ⟨i, h⟩) : ℤ) + (k + 3) else rep (b j) (Fin.castSucc ⟨i, h⟩) - (k + 3) := by
    intro j i h
    simp only [y]
    rw [dif_neg (by omega), if_neg (by omega), dif_pos (by omega)]
    simp only [Nat.add_sub_cancel_left]
  have yr : ∀ i < 2 * k + 3, i < k + 1 ∨ i = k + 1 ∨ ∃ i' < k + 1, i = k + 2 + i' := fun i hi => by
    rcases Nat.lt_or_ge i (k + 2) with h | h
    · omega
    · exact Or.inr (Or.inr ⟨i - (k + 2), by omega, by omega⟩)
  have yb1 : ∀ j i, i < k + 1 → 0 ≤ y j i ∧ y j i < k + 2 := fun j i h => by
    rw [y1 j i h]; have := hbd (a j) (Fin.castSucc ⟨i, h⟩); omega
  have yb2 : ∀ j, y j (k + 1) = k + 2 ∨ y j (k + 1) = -1 := fun j => by
    rw [y2]; split_ifs <;> simp
  have yb3 : ∀ j i, i < k + 1 → k + 3 ≤ y j (k + 2 + i) ∨ y j (k + 2 + i) < -1 := fun j i h => by
    rw [y3 j i h]; have := hbd (b j) (Fin.castSucc ⟨i, h⟩); split_ifs <;> omega
  have yi : ∀ j i i', i < 2 * k + 3 → i' < 2 * k + 3 → y j i = y j i' → i = i' := by
    intro j i i' hi hi' h
    rcases yr i hi with c1 | c1 | ⟨p, c1, rfl⟩ <;> rcases yr i' hi' with c2 | c2 | ⟨p', c2, rfl⟩
    · rw [y1 j i c1, y1 j i' c2] at h
      exact congrArg Fin.val (hri _ _ _ (by exact_mod_cast h))
    · subst c2; have := yb1 j i c1; have := yb2 j; omega
    · have := yb1 j i c1; have := yb3 j p' c2; omega
    · subst c1; have := yb1 j i' c2; have := yb2 j; omega
    · omega
    · subst c1; have := yb3 j p' c2; have := yb2 j; omega
    · have := yb1 j i' c2; have := yb3 j p c1; omega
    · subst c2; have := yb3 j p c1; have := yb2 j; omega
    · rw [y3 j p c1, y3 j p' c2] at h
      have h1 := hbd (b j) (Fin.castSucc ⟨p, c1⟩)
      have h2 := hbd (b j) (Fin.castSucc ⟨p', c2⟩)
      have := congrArg Fin.val (hri (b j) ⟨p, c1⟩ ⟨p', c2⟩ (by split_ifs at h <;> omega))
      simp only at this
      omega
  have hstep : ∀ u < k + 2, ∃ e ∈ 𝒜, (∀ v < 2 * k + 4, c v ≠ e) ∧ src e = vt (k := k) y u ∧ tgt e = vt y (u + 1) := by
    intro u hu
    obtain ⟨e, h1, h2⟩ := exists_arc hcov (fun j i => y j (u + i.1)) fun j i i' h => by
      have := i.2; have := i'.2
      exact Fin.ext (by have := yi j _ _ (by omega) (by omega) h; omega)
    refine ⟨e, h1, fun v hv h => ?_, src_fit h2, tgt_fit h2⟩
    have hf : Fit (c v j₀) fun i => y j₀ (u + i.1) := h ▸ h2 j₀
    -- the first letter of the triple lies between the other two
    have tri : ∀ p (hp : p + 2 < k + 2), ¬ ((y j₀ (u + (p + 1)) < y j₀ (u + p) ∧ y j₀ (u + p) < y j₀ (u + (p + 2))) ∨
        (y j₀ (u + (p + 2)) < y j₀ (u + p) ∧ y j₀ (u + p) < y j₀ (u + (p + 1)))) := by
      intro p hp
      have n1 : NE (⟨p, by omega⟩ : Fin (k + 2)) ⟨p + 1, by omega⟩ := by simp only [NE]; omega
      have n1' : NE (⟨p + 1, by omega⟩ : Fin (k + 2)) ⟨p, by omega⟩ := by simp only [NE]; omega
      have n2 : NE (⟨p, by omega⟩ : Fin (k + 2)) ⟨p + 2, by omega⟩ := by simp only [NE]; omega
      have n2' : NE (⟨p + 2, by omega⟩ : Fin (k + 2)) ⟨p, by omega⟩ := by simp only [NE]; omega
      have m1 := (hf.ne n1).symm.trans (((hc v hv).2 j₀).ne n1)
      have m1' := (hf.ne n1').symm.trans (((hc v hv).2 j₀).ne n1')
      have m2 := (hf.ne n2).symm.trans (((hc v hv).2 j₀).ne n2)
      have m2' := (hf.ne n2').symm.trans (((hc v hv).2 j₀).ne n2')
      simp only at m1 m1' m2 m2'
      rw [m1, m1', m2, m2']
      have := ZA_val k (v + p)
      have := ZA_val k (v + (p + 1))
      have := ZA_val k (v + (p + 2))
      omega
    rcases Nat.lt_or_ge u 2 with h3 | h3
    · refine tri (k - 1 - u) (by omega) ?_
      rw [show u + (k - 1 - u) = k - 1 by omega, show u + (k - 1 - u + 1) = k by omega, show u + (k - 1 - u + 2) = k + 1 by omega,
        y1 j₀ (k - 1) (by omega), y1 j₀ k (by omega), y2]
      have b1 := hbd (a j₀) (Fin.castSucc ⟨k - 1, by omega⟩)
      have b2 : rep (a j₀) (Fin.castSucc ⟨k - 1, by omega⟩) ≠ rep (a j₀) (Fin.castSucc ⟨k, by omega⟩) := fun h => by
        have := congrArg Fin.val (hri _ _ _ h)
        simp only at this
        omega
      split_ifs <;> omega
    · refine tri (k + 1 - u) (by omega) ?_
      rw [show u + (k + 1 - u) = k + 1 by omega, show u + (k + 1 - u + 1) = k + 2 + 0 by omega, show u + (k + 1 - u + 2) = k + 2 + 1 by omega]
      have b0 := yb2 j₀
      rw [y3 j₀ 0 (by omega), y3 j₀ 1 (by omega)]
      have b1 := hbd (b j₀) (Fin.castSucc ⟨0, by omega⟩)
      have b3 := hbd (b j₀) (Fin.castSucc ⟨1, by omega⟩)
      have b2 : rep (b j₀) (Fin.castSucc ⟨0, by omega⟩) ≠ rep (b j₀) (Fin.castSucc ⟨1, by omega⟩) := fun h => by
        have := congrArg Fin.val (hri _ _ _ h)
        simp at this
      have b4 : (0 : Fin (k + 1)) = ⟨0, by omega⟩ := rfl
      rw [b4]
      split_ifs <;> omega
  have hwalk : ∀ u ≤ k + 2, Relation.ReflTransGen (fun x y => ∃ e ∈ 𝒜, (∀ u < 2 * k + 4, c u ≠ e) ∧ src e = x ∧ tgt e = y)
      (vt (k := k) y 0) (vt y u) := by
    intro u
    induction u with
    | zero => exact fun _ => Relation.ReflTransGen.refl
    | succ u ih => exact fun h => (ih (by omega)).tail (hstep u (by omega))
  have s1 : vt (k := k) y 0 = src a := by
    funext j p p'
    simp only [vt, zero_add, src, pre]
    rw [y1 j _ p.2, y1 j _ p'.2, Nat.cast_lt]
  have s2 : vt (k := k) y (k + 2) = src b := by
    funext j p p'
    simp only [vt, src, pre]
    rw [y3 j _ p.2, y3 j _ p'.2]
    have h1 := hbd (b j) p.castSucc
    have h2 := hbd (b j) p'.castSucc
    simp only [Fin.eta, eq_iff_iff]
    split_ifs <;> omega
  rw [← s1, ← s2]
  exact hwalk _ le_rfl

set_option maxHeartbeats 1000000 in
theorem cycle_large (hk : 2 ≤ k) {R : Type*} [Fintype R] [DecidableEq R] [Nonempty R] {𝒜 : Finset (R → Sym k)}
    (hcov : ∀ τ : R → Perm (Fin (k + 2)), ∃! c, c ∈ 𝒜 ∧ ∀ j, cov (c j) (τ j))
    (hbal : ∀ g : (R → Fin (k + 1) → Fin (k + 1) → Prop) → ℕ, ∑ c ∈ 𝒜, g (src c) = ∑ c ∈ 𝒜, g (tgt c)) :
    ∃ A : R → ZMod 𝒜.card → ℕ, IsUCycle (k + 2) A ∧ TiesAtEnds (k + 2) A ∧ k + 2 ≤ 𝒜.card := by
  obtain ⟨j₀⟩ := ‹Nonempty R›
  have hex : ∀ u, ∃ c : R → Sym k, u < 2 * k + 4 → c ∈ 𝒜 ∧ ∀ j, Fit (c j) fun a => ZA k (u + a.1) := by
    intro u
    by_cases hu : u < 2 * k + 4
    · obtain ⟨c, h1, h2⟩ := exists_arc hcov (fun _ a => ZA k (u + a.1)) fun _ a b h => by
        have := a.2; have := b.2
        have := ZA_inj (by omega) (by omega) h
        exact Fin.ext (by omega)
      exact ⟨c, fun _ => ⟨h1, h2⟩⟩
    · exact ⟨fun _ => .inr 1, fun h => absurd h hu⟩
  choose c hc using hex
  have hD : ∀ a b : Fin (k + 1), ZA k (0 + a.1) < ZA k (0 + b.1) ↔ b < a := by
    intro a b
    have := a.2; have := b.2
    rw [Fin.lt_def]
    have := ZA_val k (0 + a.1)
    have := ZA_val k (0 + b.1)
    omega
  -- adjacent letters of a reserved arc
  have hup : ∀ u < 2 * k + 4, ∀ X : Fin (k + 2) → ℤ, Fit (c u j₀) X → ∀ a (ha : a < k + 1),
      (X ⟨a, by omega⟩ < X ⟨a + 1, by omega⟩ ↔ (k + 1 ≤ u + a ∧ u + a ≤ 2 * k + 1) ∨ u + a = 2 * k + 3) := by
    intro u hu X hX a ha
    have hne : NE (⟨a, by omega⟩ : Fin (k + 2)) ⟨a + 1, by omega⟩ := by simp only [NE]; omega
    rw [← hX.ne hne, ((hc u hu).2 j₀).ne hne]
    exact ZA_up (v := u + a) (by omega)
  let q : R → Fin (k + 2) → ℤ := fun j a => if j = j₀ ∧ a.1 = 0 then -2 * k + 1 else -2 * a.1
  obtain ⟨e₀, he, hef⟩ := exists_arc hcov q fun j a b h => by
    simp only [q] at h
    exact Fin.ext (by split_ifs at h <;> omega)
  have q0 : ∀ j, q j 0 = if j = j₀ then -2 * (k : ℤ) + 1 else 0 := fun j => by simp [q]
  have qa : ∀ j a (h : a < k + 2), a ≠ 0 → q j ⟨a, h⟩ = -2 * (a : ℤ) := fun j a h h' => by simp [q, h']
  have qs : ∀ j (a : Fin (k + 1)), q j a.succ = -2 * ((a.1 : ℤ) + 1) := fun j a => by simp [q]
  have ql : ∀ j, q j (Fin.last _) = -2 * ((k : ℤ) + 1) := fun j => by simp [q]
  clear_value q
  refine assemble hcov hbal (fun _ => ZA k) ?_ c hc ?_ he ?_ ?_ ?_ ?_
  · funext j a b
    refine propext (Iff.trans ?_ (hD a b).symm)
    have := a.2; have := b.2
    rw [Fin.lt_def]
    change ZA k (2 * k + 4 + a.1) < ZA k (2 * k + 4 + b.1) ↔ _
    have := ZA_val k (2 * k + 4 + a.1)
    have := ZA_val k (2 * k + 4 + b.1)
    omega
  · suffices H : ∀ u u', u < u' → u' < 2 * k + 4 → c u ≠ c u' by
      intro u hu u' hu' h
      rcases lt_trichotomy u u' with h' | h' | h'
      · exact absurd h (H u u' h' hu')
      · exact h'
      · exact absurd h.symm (H u' u h' hu)
    intro u u' h1 h2 h3
    have key : ∀ a < k + 1, ((k + 1 ≤ u + a ∧ u + a ≤ 2 * k + 1) ∨ u + a = 2 * k + 3 ↔ (k + 1 ≤ u' + a ∧ u' + a ≤ 2 * k + 1) ∨ u' + a = 2 * k + 3) := by
      intro a ha
      have e1 := hup u (by omega) _ ((hc u (by omega)).2 j₀) a ha
      have e2 := hup u' h2 _ (h3 ▸ (hc u (by omega)).2 j₀) a ha
      exact e1.symm.trans e2
    have k0 := key 0 (by omega)
    have k1 := key 1 (by omega)
    have k2 := key 2 (by omega)
    rcases Nat.lt_or_ge (k + 1) u' with h | h
    · rcases Nat.lt_or_ge (2 * k + 2) u' with h' | h'
      · omega
      · have k3 := key (2 * k + 2 - u') (by omega)
        by_cases h4 : u' = k + 2
        · omega
        · have k4 := key (2 * k + 3 - u') (by omega)
          by_cases h5 : u' = k + 3
          · omega
          · have k5 := key (2 * k + 4 - u') (by omega)
            omega
    · have k3 := key (k + 1 - u') (by omega)
      omega
  · intro u hu h
    have hf : Fit (c u j₀) (q j₀) := h ▸ hef j₀
    have k0 := hup u hu _ hf 0 (by omega)
    have k1 := hup u hu _ hf 1 (by omega)
    have k2 := hup u hu _ hf 2 (by omega)
    have hne : NE (⟨0, by omega⟩ : Fin (k + 2)) ⟨k, by omega⟩ := by simp only [NE]; omega
    have k3 := (hf.ne hne).symm.trans (((hc u hu).2 j₀).ne hne)
    have z0 : q j₀ ⟨0, by omega⟩ = -2 * (k : ℤ) + 1 := (q0 j₀).trans (if_pos rfl)
    simp only [zero_add, Nat.reduceAdd] at k0 k1 k2
    rw [z0, qa _ 1 _ (by omega)] at k0
    rw [qa _ 1 _ (by omega), qa _ 2 _ (by omega)] at k1
    rw [qa _ 2 _ (by omega)] at k2
    rw [z0, qa _ k _ (by omega)] at k3
    have k2' := k2
    rw [qa _ 3 (by omega) (by omega)] at k2'
    have := ZA_val k (u + 0)
    have := ZA_val k (u + k)
    push_cast at k0 k1 k2'
    simp only at k3
    omega
  · funext j a b
    refine propext (((hef j).suf a b).trans (Iff.trans ?_ (hD a b).symm))
    rw [Fin.lt_def]
    rw [qs, qs]
    omega
  · exact connect hk j₀ hcov c hc
  · intro j S s h1 h2 h3 h4
    refine rowA hk S s h1 (fun a b => ?_) (fun a b => ?_) (fun a ha => ?_) fun u hu => h4 u hu ▸ (hc u hu).2 j
    · rw [h3]; exact hD a b
    · rw [h2]
      refine ((hef j).suf a b).trans ?_
      rw [Fin.lt_def]
      rw [qs, qs]
      omega
    · rw [h2]
      have ha' : a.1 ≠ k + 1 := fun h => ha (Fin.ext h)
      have := a.2
      have hnt : ¬ ∃ α, e₀ j = .inl α := by
        refine (hef j).not_tied ⟨k, by omega⟩ (Or.inr ?_)
        rw [ql, q0, qa _ k _ (by omega)]
        constructor
        · omega
        · split_ifs <;> omega
      rw [(hef j).strict hnt]
      rw [ql]
      by_cases h0 : a = 0
      · rw [h0, q0]; split_ifs <;> omega
      · have h0' : a.1 ≠ 0 := fun h => h0 (Fin.ext h)
        have := qa j a.1 a.2 h0'
        rw [Fin.eta] at this
        rw [this]
        omega

end Large

/-! ## The case `n = 3` -/

section Three

/-- The joining words for `n = 3`; the second one is used in one row. -/
def ZB (y : Bool) (v : ℕ) : ℤ := (if y then [1, 2, 10, 11, 9, 5, 3, 4] else [8, 9, 7, 2, 1, 3, 4, 5]).getD v 0

theorem cmpB_false {J : ℕ → ℚ} (h1 : J 0 < J 1) (h2 : J 2 < J 1) (h3 : J 3 < J 2) (h4 : J 4 < J 3) (h5 : J 4 < J 5) (h6 : J 5 < J 6)
    (h7 : J 6 < J 7) (v v' : ℕ) (a1 : v ≤ 7) (a2 : v' ≤ 7) (a3 : v ≤ v' + 2) (a4 : v' ≤ v + 2) (a5 : ¬ ((v = 0 ∨ v = 3) ∧ v' = v + 2))
    (a6 : ¬ ((v' = 0 ∨ v' = 3) ∧ v = v' + 2)) (hZ : ZB false v < ZB false v') : J v < J v' := by
  interval_cases v <;> interval_cases v' <;> first | (exfalso; omega) | exact absurd hZ (by decide) | linarith

theorem cmpB_true {J : ℕ → ℚ} (h1 : J 0 < J 1) (h2 : J 1 < J 2) (h3 : J 2 < J 3) (h4 : J 4 < J 3) (h5 : J 5 < J 4) (h6 : J 6 < J 5)
    (h7 : J 6 < J 7) (v v' : ℕ) (a1 : v ≤ 7) (a2 : v' ≤ 7) (a3 : v ≤ v' + 2) (a4 : v' ≤ v + 2) (a5 : ¬ ((v = 2 ∨ v = 5) ∧ v' = v + 2))
    (a6 : ¬ ((v' = 2 ∨ v' = 5) ∧ v = v' + 2)) (hZ : ZB true v < ZB true v') : J v < J v' := by
  interval_cases v <;> interval_cases v' <;> first | (exfalso; omega) | exact absurd hZ (by decide) | linarith

set_option maxHeartbeats 1000000 in
theorem rowB (y : Bool) (S : ℕ) (s : ℕ → Sym 1) (hch : ∀ t, t + 1 < S + 1 → suf (s t) = pre (s (t + 1)))
    (h0 : pre (s 0) 0 1) (h1 : suf (s S) 0 1) (h3 : ∀ u < 6, Fit (s (S + 1 + u)) fun a => ZB y (u + a.1)) :
    ∃ z : ℕ → ℚ, ∀ t < S + 1 + 6, Shows (s t) fun a => z ((t + a.1) % (S + 1 + 6)) := by
  classical
  obtain ⟨w, hw⟩ := lift s S hch
  have hbc : w 0 < w 1 := by simpa using (hw 0 (by omega) (Fin.castSucc 0) (Fin.castSucc 1)).2 h0
  have hxy : w (S + 1) < w (S + 1 + 1) := by simpa using (hw S (by omega) (Fin.succ 0) (Fin.succ 1)).2 h1
  -- it suffices to find the four new entries
  suffices H : ∃ n0 n1 n2 n3 : ℚ, ∀ J : ℕ → ℚ, J 0 = w (S + 1) → J 1 = w (S + 1 + 1) → J 2 = n0 → J 3 = n1 → J 4 = n2 → J 5 = n3 →
      J 6 = w 0 → J 7 = w 1 → ∀ u < 6, Shows (s (S + 1 + u)) fun a => J (u + a.1) by
    obtain ⟨n0, n1, n2, n3, H⟩ := H
    let z : ℕ → ℚ := fun i => if i < S + 1 + 2 then w i else if i = S + 1 + 2 then n0 else if i = S + 1 + 3 then n1
      else if i = S + 1 + 4 then n2 else n3
    refine ⟨z, fun t ht => ?_⟩
    rcases Nat.lt_or_ge t (S + 1) with h4 | h4
    · have : (fun a : Fin (1 + 2) => z ((t + a.1) % (S + 1 + 6))) = fun a => w (t + a.1) := funext fun a => by
        have := a.2
        rw [Nat.mod_eq_of_lt (by omega)]
        exact if_pos (by omega)
      rw [this]
      exact hw t h4
    · obtain ⟨u, rfl⟩ : ∃ u, t = S + 1 + u := ⟨t - (S + 1), by omega⟩
      have : (fun a : Fin (1 + 2) => z ((S + 1 + u + a.1) % (S + 1 + 6))) = fun a => (fun v => z ((S + 1 + v) % (S + 1 + 6))) (u + a.1) :=
        funext fun a => by simp only [add_assoc]
      rw [this]
      have m : ∀ v < 6, (S + 1 + v) % (S + 1 + 6) = S + 1 + v := fun v hv => Nat.mod_eq_of_lt (by omega)
      have m6 : (S + 1 + 6) % (S + 1 + 6) = 0 := Nat.mod_self _
      have m7 : (S + 1 + 7) % (S + 1 + 6) = 1 := by
        rw [show S + 1 + 7 = 1 + (S + 1 + 6) by omega, Nat.add_mod_right, Nat.mod_eq_of_lt (by omega)]
      refine H (fun v => z ((S + 1 + v) % (S + 1 + 6))) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ u (by omega)
      all_goals clear H this
      · simp [m 0, z]
      · simp [m 1, z]
      · simp [m 2, z]
      · simp [m 3, z]
      · simp [m 4, z]
      · simp [m 5, z]
      · simp [m6, z]
      · simp only [m7, z]; exact if_pos (by omega)
  obtain ⟨M, hM⟩ : ∃ M : ℚ, w 0 < M ∧ w 1 < M ∧ w (S + 1 + 1) < M :=
    ⟨|w 0| + |w 1| + |w (S + 1 + 1)| + 1, by
      have := le_abs_self (w 0); have := le_abs_self (w 1); have := le_abs_self (w (S + 1 + 1))
      have := abs_nonneg (w 0); have := abs_nonneg (w 1); have := abs_nonneg (w (S + 1 + 1))
      refine ⟨?_, ?_, ?_⟩ <;> linarith⟩
  obtain ⟨M', hM'⟩ : ∃ M' : ℚ, M' < w 0 ∧ M' < w (S + 1) :=
    ⟨-(|w 0| + |w (S + 1)| + 1), by
      have := neg_abs_le (w 0); have := neg_abs_le (w (S + 1))
      have := abs_nonneg (w 0); have := abs_nonneg (w (S + 1))
      refine ⟨?_, ?_⟩ <;> linarith⟩
  cases y
  · refine ⟨if ∃ α, s (S + 1 + 0) = .inl α then w (S + 1) else w (S + 1) - 1, M' - 3, M' - 4,
      if ∃ α, s (S + 1 + 3) = .inl α then M' - 3 else M' - 2, fun J j0 j1 j2 j3 j4 j5 j6 j7 u hu => ?_⟩
    have b2 : J 2 ≤ J 0 ∧ J 0 - 1 ≤ J 2 := by rw [j2, j0]; split_ifs <;> constructor <;> linarith
    have b5 : J 3 ≤ J 5 ∧ J 5 ≤ J 3 + 1 := by rw [j5, j3]; split_ifs <;> constructor <;> linarith
    refine row_common (k := 1) (Bad := fun u => u = 0 ∨ u = 3) hu (h3 u hu) ?_ ?_ ?_ ?_
    · exact cmpB_false (by linarith) (by linarith) (by linarith) (by linarith) (by linarith) (by linarith) (by linarith)
    · rintro (rfl | rfl) hs
      · rw [j0, j2, if_pos hs]
      · rw [j3, j5, if_pos hs]
    · rintro (rfl | rfl) hs
      · rw [j0, j2, if_neg hs]; simp [ZB]
      · rw [j3, j5, if_neg hs]; simp [ZB]; linarith
    · intro hb
      refine ⟨1, by omega, ?_⟩
      interval_cases u <;> simp [ZB] at hb ⊢
  · refine ⟨M + 3, M + 4, if ∃ α, s (S + 1 + 2) = .inl α then M + 3 else M + 2,
      if ∃ α, s (S + 1 + 5) = .inl α then w 1 else w 1 + 1, fun J j0 j1 j2 j3 j4 j5 j6 j7 u hu => ?_⟩
    have b4 : J 4 ≤ J 2 ∧ J 2 - 1 ≤ J 4 := by rw [j4, j2]; split_ifs <;> constructor <;> linarith
    have b5 : J 7 ≤ J 5 ∧ J 5 ≤ J 7 + 1 := by rw [j5, j7]; split_ifs <;> constructor <;> linarith
    refine row_common (k := 1) (Bad := fun u => u = 2 ∨ u = 5) hu (h3 u hu) ?_ ?_ ?_ ?_
    · exact cmpB_true (by linarith) (by linarith) (by linarith) (by linarith) (by linarith) (by linarith) (by linarith)
    · rintro (rfl | rfl) hs
      · rw [j2, j4, if_pos hs]
      · rw [j5, j7, if_pos hs]
    · rintro (rfl | rfl) hs
      · rw [j2, j4, if_neg hs]; simp [ZB]; linarith
      · rw [j5, j7, if_neg hs]; simp [ZB]
    · intro hb
      refine ⟨1, by omega, ?_⟩
      interval_cases u <;> simp [ZB] at hb ⊢

/-- The digits of the closed walk: `true` for an increasing pattern of length 2. -/
def dg (y : Bool) (u : ℕ) : Bool := (if y then [true, true, true, false, false, false, true] else [true, false, false, false, true, true, true]).getD u true

theorem dg_eq (y : Bool) {u : ℕ} (hu : u ≤ 6) : ZB y u < ZB y (u + 1) ↔ dg y u = true := by
  cases y <;> interval_cases u <;> simp [ZB, dg]

theorem cycle_three {R : Type*} [Fintype R] [DecidableEq R] {j₁ j₂ : R} (hj : j₁ ≠ j₂) {𝒜 : Finset (R → Sym 1)}
    (hcov : ∀ τ : R → Perm (Fin (1 + 2)), ∃! c, c ∈ 𝒜 ∧ ∀ j, cov (c j) (τ j))
    (hbal : ∀ g : (R → Fin (1 + 1) → Fin (1 + 1) → Prop) → ℕ, ∑ c ∈ 𝒜, g (src c) = ∑ c ∈ 𝒜, g (tgt c)) :
    ∃ A : R → ZMod 𝒜.card → ℕ, IsUCycle (1 + 2) A ∧ TiesAtEnds (1 + 2) A ∧ 1 + 2 ≤ 𝒜.card := by
  let ty : R → Bool := fun j => decide (j ≠ j₂)
  have t1 : ty j₁ = true := by simp [ty, hj]
  have t2 : ty j₂ = false := by simp [ty]
  let Z : R → ℕ → ℤ := fun j => ZB (ty j)
  -- the vertex with given digits
  let vb : (R → Bool) → R → Fin (1 + 1) → Fin (1 + 1) → Prop := fun e j a b => (a < b ∧ e j = true) ∨ (b < a ∧ e j = false)
  have vb_of : ∀ (X : R → Fin (1 + 1) → ℤ) (e : R → Bool), (∀ j, X j 0 ≠ X j 1) → (∀ j, X j 0 < X j 1 ↔ e j = true) →
      (fun j a b => X j a < X j b) = vb e := by
    intro X e h1 h2
    funext j a b
    have h1 := h1 j
    have h2 := h2 j
    simp only [vb, eq_iff_iff]
    fin_cases a <;> fin_cases b <;> cases h : e j <;> simp [h] at h2 ⊢ <;> omega
  have vb_inj : ∀ e e', vb e = vb e' → e = e' := by
    intro e e' h
    funext j
    have := congrFun (congrFun (congrFun h j) 0) 1
    cases h1 : e j <;> cases h2 : e' j <;> simp [vb, h1, h2] at this ⊢
  have hZi : ∀ y, ∀ v ≤ 7, ∀ v' ≤ 7, ZB y v = ZB y v' → v = v' := by
    intro y v hv v' hv' h
    cases y <;> interval_cases v <;> interval_cases v' <;> simp [ZB] at h ⊢
  let D : ℕ → R → Bool := fun u j => dg (ty j) u
  have hvt : ∀ u ≤ 6, vt (k := 1) Z u = vb (D u) := by
    intro u hu
    refine vb_of (fun j a => Z j (u + a.1)) (D u) (fun j h => ?_) fun j => dg_eq _ hu
    have := hZi _ _ (by simp; omega) _ (by simp; omega) h
    simp at this
  have hex : ∀ u, ∃ c : R → Sym 1, u < 2 * 1 + 4 → c ∈ 𝒜 ∧ ∀ j, Fit (c j) fun a => Z j (u + a.1) := by
    intro u
    by_cases hu : u < 2 * 1 + 4
    · obtain ⟨c, h1, h2⟩ := exists_arc hcov (fun j a => Z j (u + a.1)) fun j a b h => by
        have := a.2; have := b.2
        have := hZi _ _ (by omega) _ (by omega) h
        exact Fin.ext (by omega)
      exact ⟨c, fun _ => ⟨h1, h2⟩⟩
    · exact ⟨fun _ => .inr 1, fun h => absurd h hu⟩
  choose c hc using hex
  have hcs : ∀ u < 6, src (c u) = vb (D u) ∧ tgt (c u) = vb (D (u + 1)) := fun u hu =>
    ⟨(src_fit (hc u hu).2).trans (hvt u (by omega)), (tgt_fit (hc u hu).2).trans (hvt (u + 1) (by omega))⟩
  -- an arc between any two vertices
  have harc : ∀ e e' : R → Bool, ∃ a ∈ 𝒜, src a = vb e ∧ tgt a = vb e' := by
    intro e e'
    let X : R → Fin (1 + 2) → ℤ := fun j a => if a.1 = 0 then (if e j then -1 else 1) else if a.1 = 1 then 0 else (if e' j then 2 else -2)
    obtain ⟨a, h1, h2⟩ := exists_arc hcov X fun j a b h => by
      fin_cases a <;> fin_cases b <;> cases h1 : e j <;> cases h2 : e' j <;> simp [X, h1, h2] at h ⊢
    refine ⟨a, h1, ?_, ?_⟩
    · have : src a = fun j p p' => X j p.castSucc < X j p'.castSucc := by
        funext j p p'; exact propext ((h2 j).pre p p')
      rw [this]
      refine vb_of (fun j p => X j p.castSucc) e (fun j => ?_) fun j => ?_ <;> cases h : e j <;> simp [X, h]
    · have : tgt a = fun j p p' => X j p.succ < X j p'.succ := by
        funext j p p'; exact propext ((h2 j).suf p p')
      rw [this]
      refine vb_of (fun j p => X j p.succ) e' (fun j => ?_) fun j => ?_ <;> cases h : e' j <;> simp [X, h]
  have hD : ∀ x y, D x = D y → ∀ b, dg b x = dg b y := by
    intro x y h b
    cases b
    · have := congrFun h j₂; simpa only [D, t2] using this
    · have := congrFun h j₁; simpa only [D, t1] using this
  -- arcs between the special vertices that are not reserved
  have hfree : ∀ x y, (∀ u < 6, ¬ ((∀ b, dg b x = dg b u) ∧ ∀ b, dg b y = dg b (u + 1))) →
      ∃ a ∈ 𝒜, (∀ u < 2 * 1 + 4, c u ≠ a) ∧ src a = vb (D x) ∧ tgt a = vb (D y) := by
    intro x y h
    obtain ⟨a, h1, h2, h3⟩ := harc (D x) (D y)
    refine ⟨a, h1, fun u hu he => h u hu ?_, h2, h3⟩
    obtain ⟨h4, h5⟩ := hcs u hu
    rw [he, h2] at h4
    rw [he, h3] at h5
    exact ⟨hD _ _ (vb_inj _ _ h4), hD _ _ (vb_inj _ _ h5)⟩
  obtain ⟨e₀, he, hne, -, het⟩ := hfree 3 0 (by decide)
  refine assemble hcov hbal Z ?_ c hc ?_ he hne ?_ ?_ ?_
  · rw [hvt _ (by omega), hvt _ (by omega)]
    congr 1
    funext j
    simp only [D]
    cases ty j <;> rfl
  · intro u hu u' hu' h
    have h1 := hcs u hu
    have h2 := hcs u' hu'
    rw [h] at h1
    have h3 := hD _ _ (vb_inj _ _ (h1.1.symm.trans h2.1))
    have h4 := hD _ _ (vb_inj _ _ (h1.2.symm.trans h2.2))
    have key : ∀ u < 6, ∀ u' < 6, (∀ b, dg b u = dg b u') → (∀ b, dg b (u + 1) = dg b (u' + 1)) → u = u' := by decide
    exact key u hu u' hu' h3 h4
  · rw [het, hvt 0 (by omega)]
  · intro a ha b hb
    have hvx : ∀ x ∈ 𝒜, ∃ e, src x = vb e := by
      intro x _
      refine ⟨fun j => decide (rep (x j) (Fin.castSucc 0) < rep (x j) (Fin.castSucc 1)), ?_⟩
      have : src x = fun j p p' => ((rep (x j) p.castSucc : ℕ) : ℤ) < (rep (x j) p'.castSucc : ℕ) := by
        funext j p p'; simp [src, pre]
      rw [this]
      refine vb_of (fun j p => ((rep (x j) p.castSucc : ℕ) : ℤ)) _ (fun j h => ?_) fun j => by simp
      have := rep_inj (x j) (ne_castSucc 0 1) (by exact_mod_cast h)
      exact absurd (Fin.castSucc_injective _ this) (by decide)
    obtain ⟨e, h1⟩ := hvx a ha
    obtain ⟨e', h2⟩ := hvx b hb
    rw [h1, h2]
    by_cases hr : ∃ u < 6, D u = e ∧ D (u + 1) = e'
    · obtain ⟨u, hu, rfl, rfl⟩ := hr
      have st : ∀ x y, (∀ u < 6, ¬ ((∀ b, dg b x = dg b u) ∧ ∀ b, dg b y = dg b (u + 1))) →
          Relation.ReflTransGen (fun x y => ∃ e ∈ 𝒜, (∀ u < 2 * 1 + 4, c u ≠ e) ∧ src e = x ∧ tgt e = y) (vb (D x)) (vb (D y)) :=
        fun x y h => Relation.ReflTransGen.single (hfree x y h)
      have D12 : D 1 = D 2 := by funext j; simp only [D]; cases ty j <;> rfl
      have D45 : D 4 = D 5 := by funext j; simp only [D]; cases ty j <;> rfl
      interval_cases u
      · exact (st 0 3 (by decide)).trans (st 3 1 (by decide))
      · rw [← D12]
      · exact (st 2 0 (by decide)).trans (st 0 3 (by decide))
      · exact (st 3 1 (by decide)).trans (st 1 4 (by decide))
      · rw [← D45]
      · exact (st 5 1 (by decide)).trans (st 1 6 (by decide))
    · obtain ⟨x, h3, h4, h5⟩ := harc e e'
      refine Relation.ReflTransGen.single ⟨x, h3, fun u hu hx => hr ⟨u, hu, ?_⟩, h4, h5⟩
      obtain ⟨h6, h7⟩ := hcs u hu
      rw [hx, h4] at h6
      rw [hx, h5] at h7
      exact ⟨(vb_inj _ _ h6).symm, (vb_inj _ _ h7).symm⟩
  · intro j S s h1 h2 h3 h4
    have d0 : ∀ j, vb (D 0) j 0 1 := fun j => by
      simp only [vb, D]
      cases ty j <;> simp [dg]
    refine rowB (ty j) S s h1 ?_ ?_ fun u hu => h4 u hu ▸ (hc u hu).2 j
    · rw [h3, hvt 0 (by omega)]; exact d0 j
    · rw [h2]
      have := congrFun het j
      simp only [tgt] at this
      rw [this]
      exact d0 j

end Three

/-! ## The theorem -/

theorem cycle_six : IsUCycle (ℓ := 6) 3 (fun (_ : Fin 1) (x : Fin 6) => ![1, 4, 5, 2, 4, 3] x) ∧
    TiesAtEnds (ℓ := 6) 3 (fun (_ : Fin 1) (x : Fin 6) => ![1, 4, 5, 2, 4, 3] x) := by
  unfold IsUCycle TiesAtEnds ExistsUnique
  decide +kernel

theorem cycle_four : IsUCycle (ℓ := 4) 3 (fun (_ : Fin 1) (x : Fin 4) => ![1, 2, 3, 2] x) ∧
    TiesAtEnds (ℓ := 4) 3 (fun (_ : Fin 1) (x : Fin 4) => ![1, 2, 3, 2] x) := by
  unfold IsUCycle TiesAtEnds ExistsUnique
  decide +kernel

/-- The two universal cycles for `n = 3` and `d = 2`. -/
theorem cycle_three_one : ∀ i ≤ 1, ∃ A : Fin 1 → ZMod (6 - i * 2) → ℕ, IsUCycle 3 A ∧ TiesAtEnds 3 A
  | 0, _ => ⟨_, cycle_six⟩
  | 1, _ => ⟨_, cycle_four⟩

/-- The theorem in natural numbers, with `n = k + 2` and `r = d - 1` rows. -/
theorem main_nat {k r i : ℕ} (hk : 1 ≤ k) (hr : 1 ≤ r)
    (hi : i * (k + 1) + ((k + 1).factorial + 2) ^ r ≤ (2 * (k + 1).factorial + 2) ^ r) :
    ∃ ℓ, ℓ + i * (k + 1) = (k + 2).factorial ^ r ∧ k + 2 ≤ ℓ ∧ ∃ A : Fin r → ZMod ℓ → ℕ, IsUCycle (k + 2) A ∧ TiesAtEnds (k + 2) A := by
  by_cases h : k = 1 ∧ r = 1
  · obtain ⟨rfl, rfl⟩ := h
    have hi' : i ≤ 1 := by
      simp only [pow_one, show (1 + 1).factorial = 2 from rfl] at hi
      omega
    refine ⟨6 - i * 2, ?_, by omega, cycle_three_one i hi'⟩
    simp only [pow_one, show (1 + 2).factorial = 6 from rfl]
    omega
  · obtain ⟨𝒜, h1, h2, h3⟩ := compress (R := Fin r) hk (i := i) (by rw [Fintype.card_fin]; exact hi)
    rw [Fintype.card_fin] at h3
    have : Nonempty (Fin r) := ⟨⟨0, by omega⟩⟩
    obtain ⟨A, h4, h5, h6⟩ : ∃ A : Fin r → ZMod 𝒜.card → ℕ, IsUCycle (k + 2) A ∧ TiesAtEnds (k + 2) A ∧ k + 2 ≤ 𝒜.card := by
      by_cases hk2 : 2 ≤ k
      · exact cycle_large hk2 h1 h2
      · obtain rfl : k = 1 := by omega
        exact cycle_three (j₁ := ⟨0, by omega⟩) (j₂ := ⟨1, by omega⟩) (fun h => by simpa using congrArg Fin.val h) h1 h2
    exact ⟨𝒜.card, h3, h6, A, h4, h5⟩

/-- Question 1 of arXiv:2603.01005: for all `n ≥ 3`, `d ≥ 2` and all `i` in the range of the question, there is a universal cycle of
length `(n!) ^ (d - 1) - i (n - 1)` for `d`-dimensional permutations of length `n`. The difference is not truncated, the length is at
least `n`, and equal entries in a window occur only in its first and last column. -/
theorem question_1 (n d i : ℕ) (hn : 3 ≤ n) (hd : 2 ≤ d)
    (hi : (i : ℝ) ≤ 2 ^ (d - 1) / ((n : ℝ) - 1) *
      ((1 + ((n - 1).factorial : ℝ)) ^ (d - 1) - (1 + ((n - 1).factorial : ℝ) / 2) ^ (d - 1))) :
    i * (n - 1) ≤ n.factorial ^ (d - 1) ∧ n ≤ n.factorial ^ (d - 1) - i * (n - 1) ∧
      ∃ A : Fin (d - 1) → ZMod (n.factorial ^ (d - 1) - i * (n - 1)) → ℕ, IsUCycle n A ∧ TiesAtEnds n A := by
  obtain ⟨k, rfl⟩ : ∃ k, n = k + 2 := ⟨n - 2, by omega⟩
  obtain ⟨r, rfl⟩ : ∃ r, d = r + 1 := ⟨d - 1, by omega⟩
  simp only [Nat.add_sub_cancel, show k + 2 - 1 = k + 1 by omega] at hi ⊢
  have hk : (0 : ℝ) < (k : ℝ) + 1 := by positivity
  have hi' : i * (k + 1) + ((k + 1).factorial + 2) ^ r ≤ (2 * (k + 1).factorial + 2) ^ r := by
    have h1 : (((k + 2 : ℕ) : ℝ) - 1) = k + 1 := by push_cast; ring
    rw [h1, div_mul_eq_mul_div, le_div_iff₀ hk, mul_sub, ← mul_pow, ← mul_pow] at hi
    have h2 : (2 : ℝ) * (1 + ((k + 1).factorial : ℝ)) = 2 * (k + 1).factorial + 2 := by ring
    have h3 : (2 : ℝ) * (1 + ((k + 1).factorial : ℝ) / 2) = (k + 1).factorial + 2 := by ring
    rw [h2, h3] at hi
    have h4 : (i : ℝ) * (k + 1) + ((k + 1).factorial + 2) ^ r ≤ (2 * (k + 1).factorial + 2) ^ r := by linarith
    exact_mod_cast h4
  obtain ⟨ℓ, h1, h2, A, h3⟩ := main_nat (by omega) (by omega) hi'
  obtain rfl : ℓ = (k + 2).factorial ^ r - i * (k + 1) := by omega
  exact ⟨by omega, h2, A, h3⟩

end ShortCycles

#print axioms ShortCycles.question_1
#print axioms ShortCycles.main_nat
