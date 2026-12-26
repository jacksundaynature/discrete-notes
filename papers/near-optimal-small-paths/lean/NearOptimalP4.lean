import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Combinatorics.Enumerative.DoubleCounting
import Mathlib.Combinatorics.Hall.Basic
import Mathlib.Combinatorics.SimpleGraph.Clique
import Mathlib.Combinatorics.SimpleGraph.Coloring.Vertex
import Mathlib.Combinatorics.SimpleGraph.Copy
import Mathlib.Tactic

/-!
# Graphs without `K_n - e` and without a linear forest with small components are near optimal colorable

- `near_optimal`: if `a ≥ 1`, `n ≥ 4` and a finite graph has neither `a P_4` nor `K_n - e` as an induced subgraph, then its
  chromatic number is at most the maximum of `bound a n` and its clique number.
- `near_optimal_linear_forest`: for every linear forest whose components have at most four vertices and all `n ≥ 4` there is
  such a constant for the graphs without this forest and without `K_n - e` as induced subgraphs.
-/

namespace NearOptimalP4

open Finset Classical
open scoped SimpleGraph

/-! ## Definitions -/

/-- The linear forest whose components are paths with `t 0`, `t 1`, … vertices. -/
def linForest {m : ℕ} (t : Fin m → ℕ) : SimpleGraph (Σ i, Fin (t i)) where
  Adj p q := p.1 = q.1 ∧ (p.2.1 + 1 = q.2.1 ∨ q.2.1 + 1 = p.2.1)
  symm := ⟨fun _ _ h => ⟨h.1.symm, h.2.symm⟩⟩
  loopless := ⟨fun _ h => by have := h.2; omega⟩

/-- The graph `a P_4`: `a` disjoint paths with four vertices. -/
def aP4 (a : ℕ) : SimpleGraph (Σ _ : Fin a, Fin 4) := linForest fun _ => 4

/-- The graph `K_n - e`: all pairs are adjacent, except the first two vertices. -/
def KnE (n : ℕ) : SimpleGraph (Fin n) where
  Adj i j := i ≠ j ∧ ¬ (i.1 < 2 ∧ j.1 < 2)
  symm := ⟨fun _ _ h => ⟨h.1.symm, fun h' => h.2 ⟨h'.2, h'.1⟩⟩⟩
  loopless := ⟨fun _ h => h.1 rfl⟩

/-- `h 1 w = w`, `h a 1 = 1` and `h a w = 4 h a (w - 1) + h (a - 1) w` for `a, w ≥ 2`. The values for `a = 0` and for `w = 0` are
not used in the report. -/
def h : ℕ → ℕ → ℕ
  | 0, _ => 0
  | 1, w => w
  | _ + 2, 0 => 0
  | a + 2, w + 1 => 4 * h (a + 2) w + h (a + 1) (w + 1)

/-- The number `z = 4 (a - 1) L` with `L = 3 d + 1`. -/
def bz (a d : ℕ) : ℕ := 4 * (a - 1) * (3 * d + 1)
/-- The size `s` of a large clique. -/
def bs (a d : ℕ) : ℕ := bz a d * (d + 1) + 4 * d + 1
/-- The bound `t₀` for the vertices of an ordinary clique outside its core. -/
def bt (a d : ℕ) : ℕ := bz a d * (d + 1) + d
/-- The number `r` of colours for the rest. -/
def br (a d : ℕ) : ℕ := h a (bs a d - 1)
/-- The threshold `T` for bad cliques. -/
def bT (a d : ℕ) : ℕ := (a - 1) * d + 4 * a ^ 2 * d
/-- The bound `e` for the number of X-cliques. -/
def be (a d : ℕ) : ℕ := (bz a d).choose (d + 1) + (a - 1) * br a d
/-- The bound `B` for the neighbours in `X`. -/
def bB (a d : ℕ) : ℕ := bz a d + be a d * d

/-- The constant `c(a, n)` of the report, with `d = n - 3`. -/
def bound (a n : ℕ) : ℕ :=
  max (bz a (n - 3) + (be a (n - 3)).choose 2 * (n - 3))
    (bt a (n - 3) + bT a (n - 3) + bB a (n - 3) + (2 * be a (n - 3) + 1) * (n - 3) + br a (n - 3) * (bB a (n - 3) + 1))

/-- The recursion for `h` as it is stated in the report. -/
theorem h_rec : (∀ w, h 1 w = w) ∧ (∀ a, 1 ≤ a → h a 1 = 1) ∧
    ∀ a w, 2 ≤ a → 2 ≤ w → h a w = 4 * h a (w - 1) + h (a - 1) w := by
  refine ⟨fun w => by rw [h], fun a ha => ?_, fun a w ha hw => ?_⟩
  · induction a, ha using Nat.le_induction with
    | base => rw [h]
    | succ a ha ih =>
      obtain ⟨b, rfl⟩ : ∃ b, a = b + 1 := ⟨a - 1, by omega⟩
      rw [h, h, ih]
  · obtain ⟨b, rfl⟩ : ∃ b, a = b + 2 := ⟨a - 2, by omega⟩
    obtain ⟨v, rfl⟩ : ∃ v, w = v + 1 := ⟨w - 1, by omega⟩
    rw [h]; rfl

/-- The values of the report for `a = 2`, `n = 4`, except for `r`. -/
theorem bound_examples : bz 2 1 = 16 ∧ bs 2 1 = 37 ∧ (bz 2 1).choose 2 = 120 ∧ bt 2 1 = 33 ∧ bT 2 1 = 17 := by decide

variable {V : Type*} {G : SimpleGraph V}

/-- `Q` is a maximal clique. -/
def MaxClique (G : SimpleGraph V) (Q : Finset V) : Prop := G.IsClique (Q : Set V) ∧ ∀ x ∉ Q, ∃ q ∈ Q, ¬ G.Adj x q

/-- `c` is a proper colouring of the subgraph induced by `R` with the colours `0, …, k - 1`. -/
abbrev Proper (G : SimpleGraph V) (R : Finset V) (c : V → ℕ) (k : ℕ) : Prop :=
  (∀ x ∈ R, c x < k) ∧ ∀ x ∈ R, ∀ y ∈ R, G.Adj x y → c x ≠ c y

/-- The subgraph induced by `R` has a colouring with `k` colours. -/
def Col (G : SimpleGraph V) (R : Finset V) (k : ℕ) : Prop := ∃ c : V → ℕ, Proper G R c k

/-- The vertices `y 0, y 1, y 2, y 3` induce a path in this order. -/
def IsP4 (G : SimpleGraph V) (y : Fin 4 → V) : Prop :=
  G.Adj (y 0) (y 1) ∧ G.Adj (y 1) (y 2) ∧ G.Adj (y 2) (y 3) ∧ ¬ G.Adj (y 0) (y 2) ∧ ¬ G.Adj (y 0) (y 3) ∧ ¬ G.Adj (y 1) (y 3)

/-- The subgraph induced by `R` contains `a` pairwise anticomplete induced paths with four vertices, chosen one after another. -/
def Ps (G : SimpleGraph V) : ℕ → Finset V → Prop
  | 0, _ => True
  | a + 1, R => ∃ y : Fin 4 → V, (∀ s, y s ∈ R) ∧ IsP4 G y ∧ Ps G a (R.filter fun x => ∀ s, ¬ G.Adj (y s) x)

/-! ## Induced paths -/

theorem forall4 {p : Fin 4 → Prop} (h0 : p 0) (h1 : p 1) (h2 : p 2) (h3 : p 3) : ∀ s, p s := by
  intro s
  fin_cases s <;> assumption

theorem IsP4.adj_iff {y : Fin 4 → V} (hy : IsP4 G y) : ∀ s t, G.Adj (y s) (y t) ↔ (s.1 + 1 = t.1 ∨ t.1 + 1 = s.1) := by
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := hy
  have g4 := fun h => h4 (G.adj_symm h)
  have g5 := fun h => h5 (G.adj_symm h)
  have g6 := fun h => h6 (G.adj_symm h)
  refine forall4 (forall4 ?_ ?_ ?_ ?_) (forall4 ?_ ?_ ?_ ?_) (forall4 ?_ ?_ ?_ ?_) (forall4 ?_ ?_ ?_ ?_)
  · exact iff_of_false G.irrefl (by decide)
  · exact iff_of_true h1 (by decide)
  · exact iff_of_false h4 (by decide)
  · exact iff_of_false h5 (by decide)
  · exact iff_of_true h1.symm (by decide)
  · exact iff_of_false G.irrefl (by decide)
  · exact iff_of_true h2 (by decide)
  · exact iff_of_false h6 (by decide)
  · exact iff_of_false g4 (by decide)
  · exact iff_of_true h2.symm (by decide)
  · exact iff_of_false G.irrefl (by decide)
  · exact iff_of_true h3 (by decide)
  · exact iff_of_false g5 (by decide)
  · exact iff_of_false g6 (by decide)
  · exact iff_of_true h3.symm (by decide)
  · exact iff_of_false G.irrefl (by decide)

/-- Pairwise anticomplete induced paths give an induced `a P_4`. -/
theorem aP4_isIndContained {a : ℕ} {y : Fin a → Fin 4 → V} (h1 : ∀ i, IsP4 G (y i))
    (h2 : ∀ i j, i ≠ j → ∀ s t, ¬ G.Adj (y i s) (y j t)) : aP4 a ⊴ G := by
  let f : (Σ _ : Fin a, Fin 4) → V := fun p => y p.1 p.2
  have hf : ∀ p q, G.Adj (f p) (f q) ↔ (aP4 a).Adj p q := by
    rintro ⟨i, s⟩ ⟨j, t⟩
    change G.Adj (y i s) (y j t) ↔ i = j ∧ (s.1 + 1 = t.1 ∨ t.1 + 1 = s.1)
    by_cases hij : i = j
    · subst hij
      rw [(h1 i).adj_iff]
      exact (and_iff_right rfl).symm
    · exact iff_of_false (h2 i j hij s t) fun h => hij h.1
  refine ⟨⟨⟨f, ?_⟩, fun {p q} => hf p q⟩⟩
  rintro ⟨i, s⟩ ⟨j, t⟩ hpq
  have key : ∀ u : Fin a × Fin 4, (i = u.1 ∧ (s.1 + 1 = u.2.1 ∨ u.2.1 + 1 = s.1)) ↔
      (j = u.1 ∧ (t.1 + 1 = u.2.1 ∨ u.2.1 + 1 = t.1)) := by
    intro u
    have k1 := hf ⟨i, s⟩ ⟨u.1, u.2⟩
    have k2 := hf ⟨j, t⟩ ⟨u.1, u.2⟩
    rw [hpq] at k1
    exact k1.symm.trans k2
  have hex : ∀ s : Fin 4, ∃ u : Fin 4, s.1 + 1 = u.1 ∨ u.1 + 1 = s.1 := by decide
  obtain ⟨u, hu⟩ := hex s
  have hij : j = i := ((key (i, u)).1 ⟨rfl, hu⟩).1
  subst hij
  have hst : ∀ s t : Fin 4, (∀ u : Fin 4, (s.1 + 1 = u.1 ∨ u.1 + 1 = s.1) ↔ (t.1 + 1 = u.1 ∨ u.1 + 1 = t.1)) → s = t := by decide
  have : s = t := hst s t fun u => by simpa using key (j, u)
  rw [this]

theorem Ps.mono : ∀ {a : ℕ} {R R' : Finset V}, Ps G a R → R ⊆ R' → Ps G a R'
  | 0, _, _, _, _ => trivial
  | _ + 1, _, _, ⟨y, hy, hP, h⟩, hR => ⟨y, fun s => hR (hy s), hP, h.mono (filter_subset_filter _ hR)⟩

theorem Ps.exists_paths : ∀ {a : ℕ} {R : Finset V}, Ps G a R → ∃ y : Fin a → Fin 4 → V,
    (∀ i, IsP4 G (y i) ∧ ∀ s, y i s ∈ R) ∧ ∀ i j, i ≠ j → ∀ s t, ¬ G.Adj (y i s) (y j t)
  | 0, _, _ => ⟨Fin.elim0, fun i => i.elim0, fun i => i.elim0⟩
  | a + 1, R, ⟨x, hx, hP, hr⟩ => by
    obtain ⟨y, h1, h2⟩ := hr.exists_paths
    have k := fun i s => mem_filter.1 ((h1 i).2 s)
    refine ⟨Fin.cons x y, fun i => ?_, fun i j => ?_⟩
    · refine Fin.cases ⟨hP, hx⟩ (fun i => ?_) i
      simp only [Fin.cons_succ]
      exact ⟨(h1 i).1, fun s => (k i s).1⟩
    · refine Fin.cases ?_ (fun i => ?_) i <;> refine Fin.cases ?_ (fun j => ?_) j
      · exact fun h => absurd rfl h
      · intro _ s t
        simp only [Fin.cons_succ, Fin.cons_zero]
        exact (k j t).2 s
      · intro _ s t
        simp only [Fin.cons_succ, Fin.cons_zero]
        exact fun h => (k i s).2 t h.symm
      · intro hij
        simp only [Fin.cons_succ]
        exact h2 i j fun h => hij (by rw [h])

theorem Ps.isIndContained {a : ℕ} {R : Finset V} (h : Ps G a R) : aP4 a ⊴ G := by
  obtain ⟨y, h1, h2⟩ := h.exists_paths
  exact aP4_isIndContained (fun i => (h1 i).1) h2

/-! ## Lemma 3 -/

section
variable {d : ℕ}

/-- Lemma 3, first part: a vertex outside a maximal clique has at most `n - 3` neighbours in it. -/
theorem nbr_le (hK : ¬ KnE (d + 3) ⊴ G) {Q : Finset V} (hQ : MaxClique G Q) {x : V} (hx : x ∉ Q) :
    (Q.filter fun q => G.Adj x q).card ≤ d := by
  by_contra hd
  obtain ⟨T, hT, hTc⟩ := exists_subset_card_eq (show d + 1 ≤ (Q.filter fun q => G.Adj x q).card by omega)
  obtain ⟨q, hq, hxq⟩ := hQ.2 x hx
  let e := (T.equivFinOfCardEq hTc).symm
  have hT1 : ∀ i, (e i).1 ∈ Q := fun i => (mem_filter.1 (hT (e i).2)).1
  have hT2 : ∀ i, G.Adj x (e i).1 := fun i => (mem_filter.1 (hT (e i).2)).2
  have hT3 : ∀ i, G.Adj q (e i).1 := fun i => hQ.1 hq (hT1 i) fun h => hxq (h ▸ hT2 i)
  have hT4 : ∀ i j, i ≠ j → G.Adj (e i).1 (e j).1 := fun i j hij =>
    hQ.1 (hT1 i) (hT1 j) fun h => hij (e.injective (Subtype.ext h))
  let f : Fin (d + 1 + 1 + 1) → V := Fin.cons x (Fin.cons q fun i => (e i).1)
  have hf : ∀ i j, G.Adj (f i) (f j) ↔ (KnE (d + 1 + 1 + 1)).Adj i j := by
    have key : ∀ i j, (KnE (d + 1 + 1 + 1)).Adj i j ↔ i ≠ j ∧ ¬ (i.1 < 2 ∧ j.1 < 2) := fun _ _ => Iff.rfl
    have hbig : ∀ i : Fin (d + 1), ¬ (i.succ.succ : Fin (d + 1 + 1 + 1)).1 < 2 := fun i => by
      rw [Fin.val_succ, Fin.val_succ]; omega
    intro i j
    rw [key]
    refine Fin.cases ?_ (fun i => Fin.cases ?_ (fun i => ?_) i) i <;>
      refine Fin.cases ?_ (fun j => Fin.cases ?_ (fun j => ?_) j) j
    · exact iff_of_false G.irrefl fun h => h.1 rfl
    · exact iff_of_false hxq fun h => h.2 ⟨Nat.zero_lt_two, Nat.one_lt_two⟩
    · exact iff_of_true (hT2 j) ⟨(Fin.succ_ne_zero _).symm, fun h => hbig j h.2⟩
    · exact iff_of_false (fun h => hxq h.symm) fun h => h.2 ⟨Nat.one_lt_two, Nat.zero_lt_two⟩
    · exact iff_of_false G.irrefl fun h => h.1 rfl
    · exact iff_of_true (hT3 j) ⟨fun h => Fin.succ_ne_zero j (Fin.succ_injective _ h).symm, fun h => hbig j h.2⟩
    · exact iff_of_true (hT2 i).symm ⟨Fin.succ_ne_zero _, fun h => hbig i h.1⟩
    · exact iff_of_true (hT3 i).symm ⟨fun h => Fin.succ_ne_zero i (Fin.succ_injective _ h), fun h => hbig i h.1⟩
    · by_cases hij : i = j
      · subst hij
        exact iff_of_false G.irrefl fun h => h.1 rfl
      · exact iff_of_true (hT4 i j hij)
          ⟨fun h => hij (Fin.succ_injective _ (Fin.succ_injective _ h)), fun h => hbig i h.1⟩
  refine hK ⟨⟨⟨f, ?_⟩, fun {i j} => hf i j⟩⟩
  intro i j hij
  by_contra hne
  by_cases hs : i.1 < 2 ∧ j.1 < 2
  · have hxq' : x ≠ q := fun h => hx (h ▸ hq)
    have h01 : ∀ i : Fin (d + 1 + 1 + 1), i.1 < 2 → (i = 0 ∧ f i = x) ∨ (i = 1 ∧ f i = q) := by
      intro i hi
      have : i.1 = 0 ∨ i.1 = 1 := by omega
      rcases this with h | h
      · have : i = 0 := Fin.ext h
        subst this; exact Or.inl ⟨rfl, rfl⟩
      · have : i = 1 := Fin.ext h
        subst this; exact Or.inr ⟨rfl, rfl⟩
    rcases h01 i hs.1 with ⟨a1, a2⟩ | ⟨a1, a2⟩ <;> rcases h01 j hs.2 with ⟨b1, b2⟩ | ⟨b1, b2⟩
    · exact hne (a1.trans b1.symm)
    · exact hxq' (a2.symm.trans (hij.trans b2))
    · exact hxq' (b2.symm.trans (hij.symm.trans a2))
    · exact hne (a1.trans b1.symm)
  · have := (hf i j).2 ⟨hne, hs⟩
    rw [hij] at this
    exact G.irrefl this

/-- Lemma 3, second part. -/
theorem inter_le (hK : ¬ KnE (d + 3) ⊴ G) {Q Q' : Finset V} (hQ : MaxClique G Q) (hQ' : MaxClique G Q') (hne : Q ≠ Q') :
    (Q ∩ Q').card ≤ d := by
  obtain ⟨x, hx', hx⟩ : ∃ x ∈ Q', x ∉ Q := by
    by_contra h
    push Not at h
    obtain ⟨y, hy, hy'⟩ : ∃ y ∈ Q, y ∉ Q' := by
      by_contra h'
      push Not at h'
      exact hne (Subset.antisymm h' h)
    obtain ⟨q, hq, hyq⟩ := hQ'.2 y hy'
    exact hyq (hQ.1 hy (h q hq) fun h => hy' (h ▸ hq))
  refine (card_le_card fun y hy => ?_).trans (nbr_le hK hQ hx)
  obtain ⟨y1, y2⟩ := mem_inter.1 hy
  exact mem_filter.2 ⟨y1, hQ'.1 hx' y2 fun h => hx (h ▸ y1)⟩

end

/-! ## Colourings of sets of vertices -/

theorem Col.mono {R R' : Finset V} {k k' : ℕ} (h : Col G R k) (hR : R' ⊆ R) (hk : k ≤ k') : Col G R' k' := by
  obtain ⟨c, h1, h2⟩ := h
  exact ⟨c, fun x hx => (h1 x (hR hx)).trans_le hk, fun x hx y hy => h2 x (hR hx) y (hR hy)⟩

theorem Col.union {A B : Finset V} {j k : ℕ} (hA : Col G A j) (hB : Col G B k) : Col G (A ∪ B) (j + k) := by
  obtain ⟨a, a1, a2⟩ := hA
  obtain ⟨b, b1, b2⟩ := hB
  have hB' : ∀ x ∈ A ∪ B, x ∉ A → x ∈ B := fun x hx h => (mem_union.1 hx).resolve_left h
  refine ⟨fun x => if x ∈ A then a x else j + b x, fun x hx => ?_, fun x hx y hy hxy => ?_⟩
  · dsimp only
    split_ifs with h
    · have := a1 x h; omega
    · have := b1 x (hB' x hx h); omega
  · dsimp only
    split_ifs with h h' h'
    · exact a2 x h y h' hxy
    · have := a1 x h; omega
    · have := a1 y h'; omega
    · have := b2 x (hB' x hx h) y (hB' y hy h') hxy; omega

theorem Col.biUnion {ι : Type*} {A : ι → Finset V} {k : ℕ} (I : Finset ι) :
    (∀ i ∈ I, Col G (A i) k) → Col G (I.biUnion A) (I.card * k) := by
  induction I using Finset.induction_on with
  | empty => exact fun _ => ⟨fun _ => 0, by simp, by simp⟩
  | insert i I hi ih =>
    intro h
    rw [biUnion_insert, card_insert_of_notMem hi, Nat.add_mul, one_mul, add_comm]
    exact (h i (mem_insert_self i I)).union (ih fun j hj => h j (mem_insert_of_mem hj))

theorem Col.of_card {R : Finset V} {k : ℕ} (h : R.card ≤ k) : Col G R k := by
  refine ⟨fun x => if hx : x ∈ R then (R.equivFin ⟨x, hx⟩).1 else 0, fun x hx => ?_, fun x hx y hy hxy he => ?_⟩
  · simp only [hx, dif_pos]
    exact (R.equivFin ⟨x, hx⟩).2.trans_le h
  · simp only [hx, hy, dif_pos] at he
    exact hxy.ne (congrArg Subtype.val (R.equivFin.injective (Fin.ext he)))

theorem exists_maxClique [Fintype V] {K : Finset V} (hK : G.IsClique (K : Set V)) : ∃ Q, MaxClique G Q ∧ K ⊆ Q := by
  obtain ⟨Q, hQ, hmax⟩ := exists_max_image (univ.filter fun Q : Finset V => G.IsClique (Q : Set V) ∧ K ⊆ Q) card
    ⟨K, mem_filter.2 ⟨mem_univ _, hK, Subset.rfl⟩⟩
  obtain ⟨-, h1, h2⟩ := mem_filter.1 hQ
  refine ⟨Q, ⟨h1, fun x hx => ?_⟩, h2⟩
  by_contra hcon
  push Not at hcon
  have hcl : G.IsClique ((insert x Q : Finset V) : Set V) := by
    rw [coe_insert, SimpleGraph.isClique_insert]
    exact ⟨h1, fun u hu _ => hcon u hu⟩
  have := hmax _ (mem_filter.2 ⟨mem_univ _, hcl, h2.trans (subset_insert x Q)⟩)
  rw [card_insert_of_notMem hx] at this
  omega

/-! ## Graphs without an induced path with four vertices, and Lemma 4 -/

/-- There is a greedy colouring: every vertex has a neighbour of each smaller colour. -/
theorem exists_greedy (R : Finset V) : ∀ (n : ℕ) (c : V → ℕ), (∀ x ∈ R, ∀ y ∈ R, G.Adj x y → c x ≠ c y) → ∑ x ∈ R, c x = n →
    ∃ c' : V → ℕ, (∀ x ∈ R, ∀ y ∈ R, G.Adj x y → c' x ≠ c' y) ∧ ∀ x ∈ R, ∀ j < c' x, ∃ y ∈ R, G.Adj x y ∧ c' y = j := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro c hc hn
    by_cases hg : ∀ x ∈ R, ∀ j < c x, ∃ y ∈ R, G.Adj x y ∧ c y = j
    · exact ⟨c, hc, hg⟩
    · push Not at hg
      obtain ⟨x, hx, j, hj, hxj⟩ := hg
      refine ih (∑ y ∈ R, Function.update c x j y) ?_ (Function.update c x j) ?_ rfl
      · rw [← hn]
        refine sum_lt_sum (fun y _ => ?_) ⟨x, hx, ?_⟩
        · by_cases hy : y = x
          · subst hy; rw [Function.update_self]; exact hj.le
          · rw [Function.update_of_ne hy]
        · rw [Function.update_self]; exact hj
      · intro y hy y' hy' hyy
        by_cases h1 : y = x
        · subst h1
          rw [Function.update_self, Function.update_of_ne hyy.ne']
          exact (hxj y' hy' hyy).symm
        · rw [Function.update_of_ne h1]
          by_cases h2 : y' = x
          · subst h2
            rw [Function.update_self]
            exact hxj y hy hyy.symm
          · rw [Function.update_of_ne h2]
            exact hc y hy y' hy' hyy

/-- Seinsche's theorem in the form that is used: without an induced path with four vertices, the size of the largest clique is
a sufficient number of colours. -/
theorem col_of_no_P4 {R : Finset V} {w : ℕ} (hP : ∀ y : Fin 4 → V, (∀ s, y s ∈ R) → ¬ IsP4 G y)
    (hw : ∀ K ⊆ R, G.IsClique (K : Set V) → K.card ≤ w) : Col G R w := by
  obtain ⟨c₀, -, h0⟩ := Col.of_card (G := G) (R := R) le_rfl
  obtain ⟨c, h1, h2⟩ := exists_greedy R _ c₀ h0 rfl
  refine ⟨c, fun x hx => ?_, h1⟩
  have key : ∀ j ≤ c x, ∃ K ⊆ R, G.IsClique (K : Set V) ∧ K.card = j + 1 ∧ ∀ u ∈ K, c x - j ≤ c u := by
    intro j
    induction j with
    | zero => exact fun _ => ⟨{x}, singleton_subset_iff.2 hx, by simp, card_singleton x, fun u hu => by rw [mem_singleton.1 hu]; omega⟩
    | succ j ih =>
      intro hj
      obtain ⟨K, k1, k2, k3, k4⟩ := ih (by omega)
      have hnb : ∀ u ∈ K, ∃ p ∈ R, G.Adj u p ∧ c p = c x - (j + 1) := fun u hu =>
        h2 u (k1 hu) _ (by have := k4 u hu; omega)
      obtain ⟨u₀, hu₀⟩ := card_pos.1 (show 0 < K.card by omega)
      obtain ⟨p₀, p1, -, p2⟩ := hnb u₀ hu₀
      obtain ⟨p, hp, hmax⟩ := exists_max_image (R.filter fun p => c p = c x - (j + 1)) (fun p => (K.filter fun u => G.Adj p u).card)
        ⟨p₀, mem_filter.2 ⟨p1, p2⟩⟩
      obtain ⟨hpR, hpc⟩ := mem_filter.1 hp
      have hall : ∀ q ∈ K, G.Adj p q := by
        by_contra hcon
        push Not at hcon
        obtain ⟨q, hq, hpq⟩ := hcon
        obtain ⟨p', q1, q2, q3⟩ := hnb q hq
        obtain ⟨q', hq', a1, a2⟩ : ∃ q' ∈ K, G.Adj p q' ∧ ¬ G.Adj p' q' := by
          by_contra hcon
          push Not at hcon
          refine (hmax p' (mem_filter.2 ⟨q1, q3⟩)).not_gt (card_lt_card ⟨fun u hu => ?_, fun hs => ?_⟩)
          · obtain ⟨u1, u2⟩ := mem_filter.1 hu
            exact mem_filter.2 ⟨u1, hcon u u1 u2⟩
          · exact hpq (mem_filter.1 (hs (mem_filter.2 ⟨hq, q2.symm⟩))).2
        have hqq : q' ≠ q := fun h => hpq (h ▸ a1)
        exact hP ![p, q', q, p'] (forall4 hpR (k1 hq') (k1 hq) q1)
          ⟨a1, k2 hq' hq hqq, q2, hpq, fun h => h1 p hpR p' q1 h (hpc.trans q3.symm), fun h => a2 h.symm⟩
      have hpK : p ∉ K := fun h => G.irrefl (hall p h)
      refine ⟨insert p K, insert_subset hpR k1, ?_, by rw [card_insert_of_notMem hpK, k3], fun u hu => ?_⟩
      · rw [coe_insert, SimpleGraph.isClique_insert]
        exact ⟨k2, fun u hu _ => hall u hu⟩
      · rcases mem_insert.1 hu with rfl | hu
        · exact hpc.ge
        · have := k4 u hu; omega
  obtain ⟨K, k1, k2, k3, -⟩ := key (c x) le_rfl
  have := hw K k1 k2
  omega

theorem le_h : ∀ (a w : ℕ), w ≤ h (a + 1) w
  | 0, w => by rw [h]
  | a + 1, 0 => Nat.zero_le _
  | a + 1, w + 1 => by rw [h]; exact (le_h a (w + 1)).trans (Nat.le_add_left _ _)

/-- Lemma 4. -/
theorem col_h : ∀ (a w : ℕ) (R : Finset V), ¬ Ps G (a + 1) R →
    (∀ K ⊆ R, G.IsClique (K : Set V) → K.card ≤ w) → Col G R (h (a + 1) w)
  | 0, w, R, hR, hw => by
    rw [h]
    exact col_of_no_P4 (fun y hy hP => hR ⟨y, hy, hP, trivial⟩) hw
  | a + 1, 0, R, _, hw => by
    refine ⟨fun _ => 0, fun x hx => ?_, fun x hx => ?_⟩ <;>
    · have := hw {x} (singleton_subset_iff.2 hx) (by simp)
      rw [card_singleton] at this
      omega
  | a + 1, w + 1, R, hR, hw => by
    by_cases hP : ∀ y : Fin 4 → V, (∀ s, y s ∈ R) → ¬ IsP4 G y
    · exact (col_of_no_P4 hP hw).mono Subset.rfl (le_h _ _)
    · push Not at hP
      obtain ⟨y, hy, hyP⟩ := hP
      have h1 : Col G ((univ : Finset (Fin 4)).biUnion fun s => R.filter fun x => G.Adj (y s) x)
          ((univ : Finset (Fin 4)).card * h (a + 2) w) := by
        refine Col.biUnion _ fun s _ => col_h (a + 1) w _ (fun hs => hR (Ps.mono hs (filter_subset _ _))) fun K hK hKc => ?_
        have hyK : y s ∉ K := fun hs => G.irrefl (mem_filter.1 (hK hs)).2
        have := hw (insert (y s) K) (insert_subset (hy s) (hK.trans (filter_subset _ _))) (by
          rw [coe_insert, SimpleGraph.isClique_insert]
          exact ⟨hKc, fun u hu _ => (mem_filter.1 (hK hu)).2⟩)
        rw [card_insert_of_notMem hyK] at this
        omega
      have h2 : Col G (R.filter fun x => ∀ s, ¬ G.Adj (y s) x) (h (a + 1) (w + 1)) :=
        col_h a (w + 1) _ (fun hs => hR ⟨y, hy, hyP, hs⟩) fun K hK => hw K (hK.trans (filter_subset _ _))
      rw [card_univ, Fintype.card_fin] at h1
      rw [h]
      refine (h1.union h2).mono (fun x hx => ?_) le_rfl
      by_cases hs : ∀ s, ¬ G.Adj (y s) x
      · exact mem_union_right _ (mem_filter.2 ⟨hx, hs⟩)
      · push Not at hs
        obtain ⟨s, hs⟩ := hs
        exact mem_union_left _ (mem_biUnion.2 ⟨s, mem_univ s, mem_filter.2 ⟨hx, hs⟩⟩)

/-! ## Section 3: rounds -/

/-- A set of at most `4 a` vertices such that every induced path in `R` has a vertex with a neighbour in this set. -/
theorem exists_round : ∀ (a : ℕ) (R : Finset V), ¬ Ps G (a + 1) R → ∃ P ⊆ R, P.card ≤ 4 * a ∧
    ∀ y : Fin 4 → V, (∀ s, y s ∈ R) → IsP4 G y → ∃ s, ∃ u ∈ P, G.Adj (y s) u
  | a, R, hR => by
    by_cases hP : ∀ y : Fin 4 → V, (∀ s, y s ∈ R) → ¬ IsP4 G y
    · exact ⟨∅, empty_subset R, by simp, fun y hy h => absurd h (hP y hy)⟩
    push Not at hP
    obtain ⟨y, hy, hyP⟩ := hP
    match a, hR with
    | 0, hR => exact absurd ⟨y, hy, hyP, trivial⟩ hR
    | a + 1, hR =>
      obtain ⟨P, h1, h2, h3⟩ := exists_round a (R.filter fun x => ∀ s, ¬ G.Adj (y s) x) fun hs => hR ⟨y, hy, hyP, hs⟩
      refine ⟨P ∪ univ.image y, union_subset (h1.trans (filter_subset _ _)) fun x hx => ?_, ?_, fun x hx hxP => ?_⟩
      · obtain ⟨s, -, rfl⟩ := mem_image.1 hx
        exact hy s
      · have k1 := card_union_le P (univ.image y)
        have k2 := card_image_le (s := (univ : Finset (Fin 4))) (f := y)
        rw [card_univ, Fintype.card_fin] at k2
        omega
      · by_cases hs : ∀ s, x s ∈ R.filter fun x => ∀ s, ¬ G.Adj (y s) x
        · obtain ⟨s, u, hu, hsu⟩ := h3 x hs hxP
          exact ⟨s, u, mem_union_left _ hu, hsu⟩
        · push Not at hs
          obtain ⟨s, hs⟩ := hs
          have : ¬ ∀ t, ¬ G.Adj (y t) (x s) := fun h => hs (mem_filter.2 ⟨hx s, h⟩)
          push Not at this
          obtain ⟨t, ht⟩ := this
          exact ⟨s, y t, mem_union_right _ (mem_image_of_mem y (mem_univ t)), ht.symm⟩

/-- The sets `P 0, …, P (L - 1)` of the rounds, with the properties that are used later. -/
structure Rounds (G : SimpleGraph V) (P : ℕ → Finset V) (L m : ℕ) (Z : Finset V) : Prop where
  eq : Z = (range L).biUnion P
  card : ∀ i, (P i).card ≤ m
  disj : ∀ i j, i ≠ j → Disjoint (P i) (P j)
  hit : ∀ i < L, ∀ y : Fin 4 → V, (∀ s, y s ∉ Z) → IsP4 G y → ∃ s, ∃ u ∈ P i, G.Adj (y s) u

theorem exists_rounds [Fintype V] {a : ℕ} (hG : ¬ aP4 (a + 1) ⊴ G) (L : ℕ) : ∃ P Z, Rounds G P L (4 * a) Z := by
  have hex := fun R => exists_round (G := G) a R fun hs => hG hs.isIndContained
  choose f f1 f2 f3 using hex
  let S : ℕ → Finset V := fun n => Nat.rec univ (fun _ R => R \ f R) n
  have hS : ∀ n, S (n + 1) = S n \ f (S n) := fun _ => rfl
  have hanti : Antitone S := antitone_nat_of_succ_le fun n => by rw [hS]; exact sdiff_subset
  have hdis : ∀ i j, i < j → Disjoint (f (S i)) (f (S j)) := by
    intro i j hij
    rw [disjoint_left]
    intro x hx hx'
    have := hanti (Nat.succ_le_of_lt hij) (f1 _ hx')
    rw [Nat.succ_eq_add_one, hS] at this
    exact (mem_sdiff.1 this).2 hx
  have hmem : ∀ n x, (∀ i < n, x ∉ f (S i)) → x ∈ S n := by
    intro n x
    induction n with
    | zero => exact fun _ => mem_univ x
    | succ n ih =>
      intro hx
      rw [hS]
      exact mem_sdiff.2 ⟨ih fun i hi => hx i (by omega), hx n (by omega)⟩
  refine ⟨fun i => f (S i), _, rfl, fun i => f2 _, fun i j hij => ?_, fun i hi y hy hP => ?_⟩
  · rcases lt_or_gt_of_ne hij with h | h
    · exact hdis i j h
    · exact (hdis j i h).symm
  · refine f3 (S i) y (fun s => hmem i _ fun i' hi' hx => ?_) hP
    exact hy s (mem_biUnion.2 ⟨i', mem_range.2 (by omega), hx⟩)

theorem Rounds.card_le {P : ℕ → Finset V} {L m : ℕ} {Z : Finset V} (hR : Rounds G P L m Z) : Z.card ≤ m * L := by
  rw [hR.eq, mul_comm]
  exact (card_biUnion_le_card_mul _ _ _ fun i _ => hR.card i).trans (by rw [card_range])

/-! ## Section 4: cores -/

/-- An ordinary clique: a maximal clique with at least `s` vertices that meets at most `d` of the sets `P i`. -/
def Ord (G : SimpleGraph V) (P : ℕ → Finset V) (L d s : ℕ) (Q : Finset V) : Prop :=
  MaxClique G Q ∧ s ≤ Q.card ∧ ((range L).filter fun i => ¬ Disjoint Q (P i)).card ≤ d

/-- The set `Q¹`: the vertices of `Q \ Z` without a neighbour in `Z \ Q`. -/
noncomputable def inner (G : SimpleGraph V) (Z Q : Finset V) : Finset V := Q.filter fun x => x ∉ Z ∧ ∀ u ∈ Z, u ∉ Q → ¬ G.Adj x u

theorem inner_sub {Z Q : Finset V} {x : V} (hx : x ∈ inner G Z Q) : x ∈ Q := (mem_filter.1 hx).1

theorem inner_notMem {Z Q : Finset V} {x : V} (hx : x ∈ inner G Z Q) : x ∉ Z := (mem_filter.1 hx).2.1

theorem card_inner {d z : ℕ} (hK : ¬ KnE (d + 3) ⊴ G) {Z Q : Finset V} (hQ : MaxClique G Q) (hZ : Z.card ≤ z) :
    Q.card ≤ (inner G Z Q).card + z * (d + 1) := by
  have h1 : Q ⊆ inner G Z Q ∪ (Z ∪ (Z \ Q).biUnion fun u => Q.filter fun q => G.Adj u q) := by
    intro x hx
    by_cases hxZ : x ∈ Z
    · exact mem_union_right _ (mem_union_left _ hxZ)
    by_cases h : ∀ u ∈ Z, u ∉ Q → ¬ G.Adj x u
    · exact mem_union_left _ (mem_filter.2 ⟨hx, hxZ, h⟩)
    · push Not at h
      obtain ⟨u, u1, u2, u3⟩ := h
      exact mem_union_right _ (mem_union_right _ (mem_biUnion.2 ⟨u, mem_sdiff.2 ⟨u1, u2⟩, mem_filter.2 ⟨hx, u3.symm⟩⟩))
  have h2 := (card_le_card h1).trans (card_union_le _ _)
  have h3 := card_union_le Z ((Z \ Q).biUnion fun u => Q.filter fun q => G.Adj u q)
  have h4 : ((Z \ Q).biUnion fun u => Q.filter fun q => G.Adj u q).card ≤ (Z \ Q).card * d :=
    card_biUnion_le_card_mul _ _ _ fun u hu => nbr_le hK hQ (mem_sdiff.1 hu).2
  have h5 : (Z \ Q).card * d ≤ z * d := Nat.mul_le_mul_right d ((card_le_card sdiff_subset).trans hZ)
  rw [mul_add, mul_one]
  omega

section
variable {P : ℕ → Finset V} {L m d s : ℕ} {Z : Finset V}

/-- There is no induced path in the inner parts of three ordinary cliques. -/
theorem no_P4 (hR : Rounds G P L m Z) (hL : 3 * d < L) {A B C : Finset V} (hA : Ord G P L d s A) (hB : Ord G P L d s B)
    (hC : Ord G P L d s C) {y : Fin 4 → V} (hy : ∀ s, y s ∈ inner G Z A ∨ y s ∈ inner G Z B ∨ y s ∈ inner G Z C) :
    ¬ IsP4 G y := by
  intro hP
  obtain ⟨i, hi, hiA, hiB, hiC⟩ : ∃ i < L, Disjoint A (P i) ∧ Disjoint B (P i) ∧ Disjoint C (P i) := by
    by_contra hcon
    push Not at hcon
    have h1 : range L ⊆ ((range L).filter fun i => ¬ Disjoint A (P i)) ∪ (((range L).filter fun i => ¬ Disjoint B (P i)) ∪
        (range L).filter fun i => ¬ Disjoint C (P i)) := by
      intro i hi
      have := hcon i (mem_range.1 hi)
      simp only [mem_union, mem_filter]
      tauto
    have h2 := (card_le_card h1).trans (card_union_le _ _)
    have h3 := card_union_le ((range L).filter fun i => ¬ Disjoint B (P i)) ((range L).filter fun i => ¬ Disjoint C (P i))
    have := hA.2.2
    have := hB.2.2
    have := hC.2.2
    rw [card_range] at h2
    omega
  have key : ∀ Q, Disjoint Q (P i) → ∀ x ∈ inner G Z Q, x ∉ Z ∧ ∀ u ∈ P i, ¬ G.Adj x u := by
    intro Q hQ x hx
    obtain ⟨-, x1, x2⟩ := mem_filter.1 hx
    refine ⟨x1, fun u hu => x2 u ?_ fun h => disjoint_left.1 hQ h hu⟩
    rw [hR.eq]
    exact mem_biUnion.2 ⟨i, mem_range.2 hi, hu⟩
  have hall : ∀ s, y s ∉ Z ∧ ∀ u ∈ P i, ¬ G.Adj (y s) u := by
    intro s
    rcases hy s with h | h | h
    · exact key A hiA _ h
    · exact key B hiB _ h
    · exact key C hiC _ h
  obtain ⟨s, u, hu, hsu⟩ := hR.hit i hi y (fun s => (hall s).1) hP
  exact (hall s).2 u hu hsu

theorem pick {X A B C : Finset V} (hX : 3 * d < X.card) (hA : A.card ≤ d) (hB : B.card ≤ d) (hC : C.card ≤ d) :
    ∃ x ∈ X, x ∉ A ∧ x ∉ B ∧ x ∉ C := by
  by_contra hcon
  push Not at hcon
  have h1 : X ⊆ A ∪ (B ∪ C) := by
    intro x hx
    have := hcon x hx
    simp only [mem_union]
    tauto
  have h2 := (card_le_card h1).trans (card_union_le _ _)
  have h3 := card_union_le B C
  omega

/-- Lemma 5 (i). -/
theorem no_edge (hK : ¬ KnE (d + 3) ⊴ G) (hR : Rounds G P L m Z) (hL : 3 * d < L)
    (hi : ∀ Q, Ord G P L d s Q → 3 * d < (inner G Z Q).card) {Q Q' : Finset V} (hQ : Ord G P L d s Q) (hQ' : Ord G P L d s Q')
    (hne : Q ≠ Q') {q u : V} (hq : q ∈ inner G Z Q) (hqQ' : q ∉ Q') (hu : u ∈ inner G Z Q') (huQ : u ∉ Q) : ¬ G.Adj q u := by
  intro hqu
  obtain ⟨q', a1, a2, a3, -⟩ := pick (hi Q hQ) (inter_le hK hQ.1 hQ'.1 hne) (nbr_le hK hQ.1 huQ) (nbr_le hK hQ.1 huQ)
  have b1 := inner_sub a1
  have b2 : q' ∉ Q' := fun h => a2 (mem_inter.2 ⟨b1, h⟩)
  have b3 : ¬ G.Adj u q' := fun h => a3 (mem_filter.2 ⟨b1, h⟩)
  obtain ⟨u', c1, c2, c3, -⟩ := pick (hi Q' hQ') (nbr_le hK hQ'.1 hqQ') (nbr_le hK hQ'.1 b2) (nbr_le hK hQ'.1 b2)
  have d1 := inner_sub c1
  have d2 : ¬ G.Adj q u' := fun h => c2 (mem_filter.2 ⟨d1, h⟩)
  have d3 : ¬ G.Adj q' u' := fun h => c3 (mem_filter.2 ⟨d1, h⟩)
  refine no_P4 hR hL hQ hQ' hQ' (y := ![q', q, u, u']) (forall4 (Or.inl a1) (Or.inl hq) (Or.inr (Or.inl hu)) (Or.inr (Or.inl c1)))
    ⟨hQ.1.1 b1 (inner_sub hq) ?_, hqu, hQ'.1.1 (inner_sub hu) d1 ?_, fun h => b3 h.symm, d3, d2⟩
  · rintro rfl; exact b3 hqu.symm
  · rintro rfl; exact d2 hqu

/-- Lemma 5 (ii). -/
theorem chain (hK : ¬ KnE (d + 3) ⊴ G) (hR : Rounds G P L m Z) (hL : 3 * d < L)
    (hi : ∀ Q, Ord G P L d s Q → 3 * d < (inner G Z Q).card) {Q Q' Q'' : Finset V} (hQ : Ord G P L d s Q)
    (hQ' : Ord G P L d s Q') (hQ'' : Ord G P L d s Q'') {v v' : V} (hv : v ∈ inner G Z Q) (hvQ' : v ∈ Q') (hvQ'' : v ∉ Q'')
    (hv' : v' ∈ inner G Z Q) (hvQ''' : v' ∈ Q'') : v' ∈ Q' := by
  by_contra hv'Q'
  have hne : Q' ≠ Q'' := fun h => hvQ'' (h ▸ hvQ')
  have hvv : G.Adj v v' := hQ.1.1 (inner_sub hv) (inner_sub hv') fun h => hvQ'' (h ▸ hvQ''')
  obtain ⟨w', a1, a2, a3, -⟩ := pick (hi Q' hQ') (inter_le hK hQ'.1 hQ''.1 hne) (nbr_le hK hQ'.1 hv'Q') (nbr_le hK hQ'.1 hv'Q')
  have b1 := inner_sub a1
  have b2 : w' ∉ Q'' := fun h => a2 (mem_inter.2 ⟨b1, h⟩)
  have b3 : ¬ G.Adj v' w' := fun h => a3 (mem_filter.2 ⟨b1, h⟩)
  obtain ⟨w'', c1, c2, c3, -⟩ := pick (hi Q'' hQ'') (nbr_le hK hQ''.1 hvQ'') (nbr_le hK hQ''.1 b2) (nbr_le hK hQ''.1 b2)
  have d1 := inner_sub c1
  have d2 : ¬ G.Adj v w'' := fun h => c2 (mem_filter.2 ⟨d1, h⟩)
  have d3 : ¬ G.Adj w' w'' := fun h => c3 (mem_filter.2 ⟨d1, h⟩)
  refine no_P4 hR hL hQ hQ' hQ'' (y := ![w', v, v', w''])
    (forall4 (Or.inr (Or.inl a1)) (Or.inl hv) (Or.inl hv') (Or.inr (Or.inr c1)))
    ⟨hQ'.1.1 b1 hvQ' ?_, hvv, hQ''.1.1 hvQ''' d1 ?_, fun h => b3 h.symm, d3, d2⟩
  · rintro rfl; exact b3 hvv.symm
  · rintro rfl; exact d2 hvv

end

/-- The core of `Q`: the vertices of `Q¹` that are in no other clique of `𝒪`. -/
noncomputable def core (G : SimpleGraph V) (𝒪 : Finset (Finset V)) (Z Q : Finset V) : Finset V :=
  (inner G Z Q).filter fun x => ∀ Q' ∈ 𝒪, Q' ≠ Q → x ∉ Q'

theorem mem_core {𝒪 : Finset (Finset V)} {Z Q : Finset V} {x : V} :
    x ∈ core G 𝒪 Z Q ↔ x ∈ inner G Z Q ∧ ∀ Q' ∈ 𝒪, Q' ≠ Q → x ∉ Q' := mem_filter

theorem card_core {P : ℕ → Finset V} {L m d s z : ℕ} {Z : Finset V} (hK : ¬ KnE (d + 3) ⊴ G) (hR : Rounds G P L m Z)
    (hL : 3 * d < L) (hi : ∀ Q, Ord G P L d s Q → 3 * d < (inner G Z Q).card) (hZ : Z.card ≤ z) {𝒪 : Finset (Finset V)}
    (hO : ∀ Q ∈ 𝒪, Ord G P L d s Q) {Q : Finset V} (hQ : Q ∈ 𝒪) : (Q \ core G 𝒪 Z Q).card ≤ z * (d + 1) + d := by
  have h1 := card_inner hK (hO Q hQ).1 hZ
  have h2 : (inner G Z Q \ core G 𝒪 Z Q).card ≤ d := by
    rcases (𝒪.erase Q).eq_empty_or_nonempty with he | hne
    · have : inner G Z Q \ core G 𝒪 Z Q = ∅ := by
        rw [sdiff_eq_empty_iff_subset]
        intro x hx
        refine mem_filter.2 ⟨hx, fun Q' hQ' hne => ?_⟩
        have : Q' ∈ 𝒪.erase Q := mem_erase.2 ⟨hne, hQ'⟩
        rw [he] at this
        exact absurd this (notMem_empty _)
      rw [this, card_empty]
      exact Nat.zero_le d
    · obtain ⟨Q', hQ', hmax⟩ := exists_max_image (𝒪.erase Q) (fun Q' => (inner G Z Q ∩ Q').card) hne
      obtain ⟨n1, n2⟩ := mem_erase.1 hQ'
      refine (card_le_card fun x hx => ?_).trans (inter_le hK (hO Q hQ).1 (hO Q' n2).1 (Ne.symm n1))
      obtain ⟨x1, x2⟩ := mem_sdiff.1 hx
      refine mem_inter.2 ⟨inner_sub x1, ?_⟩
      have : ¬ ∀ Q' ∈ 𝒪, Q' ≠ Q → x ∉ Q' := fun h => x2 (mem_filter.2 ⟨x1, h⟩)
      push Not at this
      obtain ⟨Q'', m1, m2, m3⟩ := this
      by_contra hxQ'
      refine (hmax Q'' (mem_erase.2 ⟨m2, m1⟩)).not_gt (card_lt_card ⟨fun v hv => ?_, fun hs => ?_⟩)
      · obtain ⟨v1, v2⟩ := mem_inter.1 hv
        refine mem_inter.2 ⟨v1, ?_⟩
        by_contra hvQ
        exact hxQ' (chain hK hR hL hi (hO Q hQ) (hO Q' n2) (hO Q'' m1) v1 v2 hvQ x1 m3)
      · exact hxQ' (mem_inter.1 (hs (mem_inter.2 ⟨x1, m3⟩))).2
  have h3 : Q \ core G 𝒪 Z Q ⊆ (Q \ inner G Z Q) ∪ (inner G Z Q \ core G 𝒪 Z Q) := by
    intro x hx
    simp only [mem_sdiff, mem_union] at hx ⊢
    tauto
  have h4 := (card_le_card h3).trans (card_union_le _ _)
  have h5 := card_sdiff_add_card_eq_card (show inner G Z Q ⊆ Q from filter_subset _ _)
  omega

/-! ## Section 5: bad cliques -/

/-- The choice in the proof of Lemma 7. The relation `A` is reflexive on the sets `W i`, and every vertex has at most `d` successors
in each `W i`. Then there are vertices in prescribed sets without a relation between any two of them. -/
theorem transversal {a d : ℕ} {A : V → V → Prop} {γ : Type*} (σ : γ → Fin a) (J : Finset γ) : ∀ W : Fin a → Finset V,
    (∀ i, J.card * (a * d + d) < (W i).card) → (∀ i j, ∀ x ∈ W i, ((W j).filter fun y => A x y).card ≤ d) →
    (∀ i, ∀ x ∈ W i, A x x) →
    ∃ y : γ → V, (∀ j ∈ J, y j ∈ W (σ j)) ∧ ∀ j ∈ J, ∀ l ∈ J, j ≠ l → ¬ A (y j) (y l) := by
  induction J using Finset.induction_on with
  | empty =>
    intro W hW _ _
    have := fun j => card_pos.1 ((Nat.zero_le _).trans_lt (hW (σ j)))
    choose y _ using this
    exact ⟨y, by simp, by simp⟩
  | insert j₀ J hj ih =>
    intro W hW hd hr
    rw [card_insert_of_notMem hj] at hW
    obtain ⟨N, hN⟩ : ∃ N, N = (J.card + 1) * (a * d + d) + 1 := ⟨_, rfl⟩
    have := fun i => exists_subset_card_eq (show N ≤ (W i).card by rw [hN]; exact hW i)
    choose W' w1 w2 using this
    have hd' : ∀ i j, ∀ x ∈ W' i, ((W' j).filter fun y => A x y).card ≤ d := fun i j x hx =>
      (card_le_card (filter_subset_filter _ (w1 j))).trans (hd i j x (w1 i hx))
    obtain ⟨x, hx, hxA⟩ : ∃ x ∈ W' (σ j₀), ∑ i, ((W' i).filter fun z => A z x).card ≤ a * d := by
      refine exists_le_of_sum_le (card_pos.1 (by rw [w2, hN]; exact Nat.succ_pos _)) ?_
      rw [sum_comm, sum_const, w2, smul_eq_mul]
      calc ∑ i, ∑ x ∈ W' (σ j₀), ((W' i).filter fun z => A z x).card
          = ∑ i, ∑ z ∈ W' i, ((W' (σ j₀)).filter fun x => A z x).card :=
            sum_congr rfl fun i _ => (sum_card_bipartiteAbove_eq_sum_card_bipartiteBelow A).symm
        _ ≤ ∑ _i : Fin a, N * d := sum_le_sum fun i _ => by
            refine (sum_le_card_nsmul _ _ d fun z hz => hd' i _ z hz).trans ?_
            rw [w2, smul_eq_mul]
        _ = N * (a * d) := by rw [sum_const, card_univ, Fintype.card_fin, smul_eq_mul]; ring
    have hsub : ∀ i, (W' i).filter (fun z => ¬ A z x ∧ ¬ A x z) ⊆ W i := fun i => (filter_subset _ _).trans (w1 i)
    have hcount : ∀ i, J.card * (a * d + d) < ((W' i).filter fun z => ¬ A z x ∧ ¬ A x z).card := by
      intro i
      have h1 : W' i ⊆ ((W' i).filter fun z => ¬ A z x ∧ ¬ A x z) ∪ (((W' i).filter fun z => A z x) ∪ (W' i).filter fun z => A x z) := by
        intro z hz
        simp only [mem_union, mem_filter]
        tauto
      have h2 := (card_le_card h1).trans (card_union_le _ _)
      have h3 := card_union_le ((W' i).filter fun z => A z x) ((W' i).filter fun z => A x z)
      have h4 : ((W' i).filter fun z => A z x).card ≤ a * d :=
        (single_le_sum (f := fun i => ((W' i).filter fun z => A z x).card) (fun _ _ => Nat.zero_le _) (mem_univ i)).trans hxA
      have h5 := hd' _ i x hx
      rw [w2, hN, Nat.add_mul, one_mul] at h2
      omega
    obtain ⟨y, y1, y2⟩ := ih (fun i => (W' i).filter fun z => ¬ A z x ∧ ¬ A x z) hcount
      (fun i j v hv => (card_le_card (filter_subset_filter _ (hsub j))).trans (hd i j v (hsub i hv)))
      (fun i v hv => hr i v (hsub i hv))
    have hy : ∀ j ∈ J, ¬ A (y j) x ∧ ¬ A x (y j) := fun j hj => (mem_filter.1 (y1 j hj)).2
    have hne : ∀ j ∈ J, j ≠ j₀ := fun j h1 h2 => hj (h2 ▸ h1)
    refine ⟨Function.update y j₀ x, fun j hj' => ?_, fun j hj' l hl hjl => ?_⟩
    · rcases mem_insert.1 hj' with rfl | h
      · rw [Function.update_self]; exact w1 _ hx
      · rw [Function.update_of_ne (hne j h)]; exact hsub _ (y1 j h)
    · rcases mem_insert.1 hj' with rfl | h1 <;> rcases mem_insert.1 hl with rfl | h2
      · exact absurd rfl hjl
      · rw [Function.update_self, Function.update_of_ne (hne l h2)]; exact (hy l h2).2
      · rw [Function.update_self, Function.update_of_ne (hne j h1)]; exact (hy j h1).1
      · rw [Function.update_of_ne (hne j h1), Function.update_of_ne (hne l h2)]; exact y2 j h1 l h2 hjl

/-- Lemma 7: `a` cliques cannot all be bad for the same independent set `I`. -/
theorem not_all_bad {a d : ℕ} (hG : ¬ aP4 a ⊴ G) (hK : ¬ KnE (d + 3) ⊴ G) {Q C : Fin a → Finset V} {I : Finset V}
    (hQ : ∀ i, MaxClique G (Q i)) (hC : ∀ i, C i ⊆ Q i) (hCC : ∀ i j, i ≠ j → ∀ x ∈ C i, ∀ y ∈ C j, ¬ G.Adj x y)
    (hI : ∀ x ∈ I, ∀ y ∈ I, ¬ G.Adj x y)
    (hbad : ∀ i, bT a d < ((C i).filter fun x => ∃ u ∈ I, u ∉ Q i ∧ G.Adj x u).card) : False := by
  obtain ⟨W, hW⟩ : ∃ W : Fin a → Finset V, W = fun i => (C i).filter fun x => ∃ u ∈ I, (∀ l, u ∉ Q l) ∧ G.Adj x u := ⟨_, rfl⟩
  have hWm : ∀ i x, x ∈ W i → x ∈ C i ∧ ∃ u ∈ I, (∀ l, u ∉ Q l) ∧ G.Adj x u := fun i x hx => by
    rw [hW] at hx; exact mem_filter.1 hx
  have hWc : ∀ i, 4 * a ^ 2 * d < (W i).card := by
    intro i
    have h1 : ((C i).filter fun x => ∃ u ∈ I, u ∉ Q i ∧ G.Adj x u) ⊆
        W i ∪ (univ.erase i).biUnion fun l => (Q i).filter fun x => ∃ u ∈ I, u ∉ Q i ∧ u ∈ Q l ∧ G.Adj x u := by
      intro x hx
      obtain ⟨x1, u, u1, u2, u3⟩ := mem_filter.1 hx
      by_cases hl : ∀ l, u ∉ Q l
      · refine mem_union_left _ ?_
        rw [hW]
        exact mem_filter.2 ⟨x1, u, u1, hl, u3⟩
      · push Not at hl
        obtain ⟨l, hl⟩ := hl
        refine mem_union_right _ (mem_biUnion.2 ⟨l, mem_erase.2 ⟨?_, mem_univ l⟩, mem_filter.2 ⟨hC i x1, u, u1, u2, hl, u3⟩⟩)
        rintro rfl; exact u2 hl
    have h2 := (card_le_card h1).trans (card_union_le _ _)
    have h3 : ((univ.erase i).biUnion fun l => (Q i).filter fun x => ∃ u ∈ I, u ∉ Q i ∧ u ∈ Q l ∧ G.Adj x u).card ≤ (a - 1) * d := by
      refine (card_biUnion_le_card_mul _ _ d fun l _ => ?_).trans (by rw [card_erase_of_mem (mem_univ i), card_univ, Fintype.card_fin])
      by_cases hex : ∃ u ∈ I, u ∉ Q i ∧ u ∈ Q l
      · obtain ⟨u₀, u1, u2, u3⟩ := hex
        refine (card_le_card fun x hx => ?_).trans (nbr_le hK (hQ i) u2)
        obtain ⟨x1, u, v1, v2, v3, v4⟩ := mem_filter.1 hx
        have : u = u₀ := by
          by_contra hne
          exact hI u v1 u₀ u1 ((hQ l).1 v3 u3 hne)
        subst this
        exact mem_filter.2 ⟨x1, v4.symm⟩
      · rw [filter_eq_empty_iff.2 fun x _ ⟨u, w1, w2, w3, _⟩ => hex ⟨u, w1, w2, w3⟩]
        exact Nat.zero_le d
    have h4 := hbad i
    unfold bT at h4
    omega
  have hf : ∀ x, ∃ u, ∀ i, x ∈ W i → u ∈ I ∧ (∀ l, u ∉ Q l) ∧ G.Adj x u := by
    intro x
    by_cases hx : ∃ i, x ∈ W i
    · obtain ⟨i, hi⟩ := hx
      obtain ⟨-, u, hu⟩ := hWm i x hi
      exact ⟨u, fun _ _ => hu⟩
    · exact ⟨x, fun i hi => absurd ⟨i, hi⟩ hx⟩
  choose f hf using hf
  obtain ⟨y, y1, y2⟩ := transversal (d := d) (A := fun x y => G.Adj (f x) y) (Prod.fst : Fin a × Bool → Fin a) univ W
    (fun i => by
      refine lt_of_le_of_lt ?_ (hWc i)
      rw [card_univ, Fintype.card_prod, Fintype.card_fin, Fintype.card_bool]
      have ha : 1 ≤ a := (Nat.zero_le _).trans_lt i.2
      have : a * d ≤ a * (a * d) := Nat.mul_le_mul_left a (Nat.le_mul_of_pos_left d ha)
      calc a * 2 * (a * d + d) = 2 * (a * (a * d)) + 2 * (a * d) := by ring
        _ ≤ 4 * (a * (a * d)) := by omega
        _ = 4 * a ^ 2 * d := by ring)
    (fun i j x hx => (card_le_card (filter_subset_filter _ fun v hv => hC j (hWm j v hv).1)).trans
      (nbr_le hK (hQ j) ((hf x i hx).2.1 j)))
    (fun i x hx => (hf x i hx).2.2.symm)
  have g1 : ∀ i b, y (i, b) ∈ W i := fun i b => y1 (i, b) (mem_univ _)
  have g2 : ∀ p q : Fin a × Bool, p ≠ q → ¬ G.Adj (f (y p)) (y q) := fun p q => y2 p (mem_univ p) q (mem_univ q)
  have g3 : ∀ i b, f (y (i, b)) ∈ I := fun i b => (hf _ i (g1 i b)).1
  have g4 : ∀ i b, G.Adj (y (i, b)) (f (y (i, b))) := fun i b => (hf _ i (g1 i b)).2.2
  have htf : ∀ i : Fin a, (i, true) ≠ (i, false) := fun i h => Bool.noConfusion (congrArg Prod.snd h)
  refine hG (aP4_isIndContained (y := fun i => ![f (y (i, true)), y (i, true), y (i, false), f (y (i, false))]) (fun i => ?_) ?_)
  · refine ⟨(g4 i true).symm, (hQ i).1 (hC i (hWm i _ (g1 i true)).1) (hC i (hWm i _ (g1 i false)).1) fun h => ?_, g4 i false,
      g2 _ _ (htf i), hI _ (g3 i true) _ (g3 i false), fun h => g2 _ _ (htf i).symm h.symm⟩
    have := g4 i true
    rw [h] at this
    refine g2 _ _ (htf i) ?_
    rw [h]
    exact this.symm
  · intro i j hij
    have k1 : ∀ b b', ¬ G.Adj (f (y (i, b))) (y (j, b')) := fun b b' => g2 _ _ fun h => hij (congrArg Prod.fst h)
    have k2 : ∀ b b', ¬ G.Adj (y (i, b)) (f (y (j, b'))) := fun b b' h =>
      g2 (j, b') (i, b) (fun h => hij (congrArg Prod.fst h).symm) h.symm
    have k3 : ∀ b b', ¬ G.Adj (y (i, b)) (y (j, b')) := fun b b' => hCC i j hij _ (hWm i _ (g1 i b)).1 _ (hWm j _ (g1 j b')).1
    have k4 : ∀ b b', ¬ G.Adj (f (y (i, b))) (f (y (j, b'))) := fun b b' => hI _ (g3 i b) _ (g3 j b')
    exact forall4 (forall4 (k4 _ _) (k1 _ _) (k1 _ _) (k4 _ _)) (forall4 (k2 _ _) (k3 _ _) (k3 _ _) (k2 _ _))
      (forall4 (k2 _ _) (k3 _ _) (k3 _ _) (k2 _ _)) (forall4 (k4 _ _) (k1 _ _) (k1 _ _) (k4 _ _))

/-! ## Section 6: the colouring -/

/-- The step with Hall's theorem, statement (4) of the report: a proper colouring of `D` is extended to `Q`; the new vertices get
different colours. Every new vertex has at most `β` forbidden colours, and every colour is forbidden for at most `γ` new
vertices. -/
theorem extend {D Q : Finset V} {c : V → ℕ} {k p β γ : ℕ} (hc : Proper G D c k) (hk : Q.card ≤ k) (he : p + β + γ ≤ k)
    (h1 : (Q ∩ D).card ≤ p) (h2 : ∀ v ∈ Q, v ∉ D → (((D \ Q).filter fun u => G.Adj v u).image c).card ≤ β)
    (h3 : ∀ a, (∀ u ∈ Q ∩ D, c u ≠ a) → (Q.filter fun v => v ∉ D ∧ ∃ u ∈ D, c u = a ∧ G.Adj v u).card ≤ γ) :
    ∃ c', Proper G (D ∪ Q) c' k ∧ ∀ x ∈ D, c' x = c x := by
  obtain ⟨C, hCdef⟩ : ∃ C, C = range k \ (Q ∩ D).image c := ⟨_, rfl⟩
  have hC : k ≤ C.card + (Q ∩ D).card := by
    have a1 := le_card_sdiff ((Q ∩ D).image c) (range k)
    have a2 := card_image_le (s := Q ∩ D) (f := c)
    rw [card_range, ← hCdef] at a1
    omega
  have hCm : ∀ a ∈ C, a < k ∧ ∀ u ∈ Q ∩ D, c u ≠ a := by
    intro a ha
    rw [hCdef, mem_sdiff, mem_range] at ha
    exact ⟨ha.1, fun u hu h => ha.2 (mem_image.2 ⟨u, hu, h⟩)⟩
  have hQD := card_sdiff_add_card_inter Q D
  let t : {v // v ∈ Q \ D} → Finset ℕ := fun v => C.filter fun a => ∀ u ∈ D, c u = a → ¬ G.Adj v.1 u
  obtain ⟨f, hf1, hf2⟩ := (Finset.all_card_le_biUnion_card_iff_exists_injective t).1 (by
    intro X
    by_cases hX : X.card ≤ γ
    · rcases X.eq_empty_or_nonempty with rfl | ⟨v, hv⟩
      · simp
      · obtain ⟨v1, v2⟩ := mem_sdiff.1 v.2
        have b1 : C ⊆ t v ∪ ((D \ Q).filter fun u => G.Adj v.1 u).image c := by
          intro a ha
          by_cases hat : a ∈ t v
          · exact mem_union_left _ hat
          · refine mem_union_right _ ?_
            have : ¬ ∀ u ∈ D, c u = a → ¬ G.Adj v.1 u := fun h => hat (mem_filter.2 ⟨ha, h⟩)
            push Not at this
            obtain ⟨u, hu, hua, hvu⟩ := this
            have huQ : u ∉ Q := fun h => (hCm a ha).2 u (mem_inter.2 ⟨h, hu⟩) hua
            exact mem_image.2 ⟨u, mem_filter.2 ⟨mem_sdiff.2 ⟨hu, huQ⟩, hvu⟩, hua⟩
        have b2 := (card_le_card b1).trans (card_union_le _ _)
        have b4 := h2 v.1 v1 v2
        have b5 := card_le_card (subset_biUnion_of_mem t hv)
        omega
    · have b1 : C ⊆ X.biUnion t := by
        intro a ha
        by_contra hcon
        refine hX ((card_map (Function.Embedding.subtype _)).symm.le.trans ((card_le_card fun v hv => ?_).trans
          (h3 a (hCm a ha).2)))
        obtain ⟨v, hv', rfl⟩ := mem_map.1 hv
        obtain ⟨v1, v2⟩ := mem_sdiff.1 v.2
        have : ¬ ∀ u ∈ D, c u = a → ¬ G.Adj v.1 u := fun h => hcon (mem_biUnion.2 ⟨v, hv', mem_filter.2 ⟨ha, h⟩⟩)
        push Not at this
        exact mem_filter.2 ⟨v1, v2, this⟩
      have b2 := card_le_card b1
      have b3 : X.card ≤ (Q \ D).card := by
        have := card_le_univ X
        rwa [Fintype.card_coe] at this
      omega)
  have hf3 : ∀ v, f v < k ∧ ∀ u ∈ D, c u = f v → ¬ G.Adj v.1 u := fun v =>
    ⟨(hCm _ (mem_filter.1 (hf2 v)).1).1, (mem_filter.1 (hf2 v)).2⟩
  have hD : ∀ x ∈ D ∪ Q, x ∉ Q \ D → x ∈ D := by
    intro x hx h
    by_contra hxD
    exact h (mem_sdiff.2 ⟨(mem_union.1 hx).resolve_left hxD, hxD⟩)
  refine ⟨fun x => if h : x ∈ Q \ D then f ⟨x, h⟩ else c x, ⟨fun x hx => ?_, fun x hx y hy hxy => ?_⟩, fun x hx => ?_⟩
  · dsimp only
    split_ifs with h
    · exact (hf3 _).1
    · exact hc.1 x (hD x hx h)
  · dsimp only
    split_ifs with h h' h'
    · exact fun he => hxy.ne (congrArg Subtype.val (hf1 he))
    · exact fun he => (hf3 ⟨x, h⟩).2 y (hD y hy h') he.symm hxy
    · exact fun he => (hf3 ⟨y, h'⟩).2 x (hD x hx h) he hxy.symm
    · exact hc.2 x (hD x hx h) y (hD y hy h') hxy
  · exact dif_neg fun h => (mem_sdiff.1 h).2 hx

/-- If a colour occurs at most once on `F` and not on `Q`, then its vertices in `F` have together at most `d` neighbours in `Q`. -/
theorem count_colour {d a : ℕ} (hK : ¬ KnE (d + 3) ⊴ G) {D Q F : Finset V} {c : V → ℕ} (hQ : MaxClique G Q)
    (hF : ∀ u ∈ D, u ∈ F → ∀ u' ∈ D, u' ∈ F → c u = c u' → u = u') (ha : ∀ u ∈ Q ∩ D, c u ≠ a) :
    (Q.filter fun v => ∃ u ∈ D, u ∈ F ∧ c u = a ∧ G.Adj v u).card ≤ d := by
  by_cases hex : ∃ u ∈ D, u ∈ F ∧ c u = a
  · obtain ⟨u₀, u1, u2, u3⟩ := hex
    have hu₀ : u₀ ∉ Q := fun h => ha u₀ (mem_inter.2 ⟨h, u1⟩) u3
    refine le_trans (card_le_card fun v hv => ?_) (nbr_le hK hQ hu₀)
    obtain ⟨v1, u, w1, w2, w3, w4⟩ := mem_filter.1 hv
    have := hF u w1 w2 u₀ u1 u2 (w3.trans u3.symm)
    subst this
    exact mem_filter.2 ⟨v1, w4.symm⟩
  · rw [filter_eq_empty_iff.2 fun v _ ⟨u, w1, w2, w3, _⟩ => hex ⟨u, w1, w2, w3⟩]
    exact Nat.zero_le d

theorem Proper.inj_clique {D Q : Finset V} {c : V → ℕ} {k : ℕ} (hc : Proper G D c k) (hQ : MaxClique G Q) :
    ∀ u ∈ D, u ∈ Q → ∀ u' ∈ D, u' ∈ Q → c u = c u' → u = u' := by
  intro u h1 h2 u' h3 h4 h5
  by_contra hne
  exact hc.2 u h1 u' h3 (hQ.1 h2 h4 hne) h5

/-- The vertices that are in at least two of the cliques in `𝒳`. -/
noncomputable def shared (𝒳 : Finset (Finset V)) : Finset V := (𝒳.biUnion id).filter fun x => ∃ Q ∈ 𝒳, ∃ Q' ∈ 𝒳, Q ≠ Q' ∧ x ∈ Q ∧ x ∈ Q'

theorem card_shared {d : ℕ} (hK : ¬ KnE (d + 3) ⊴ G) (𝒳 : Finset (Finset V)) :
    (∀ Q ∈ 𝒳, MaxClique G Q) → (shared 𝒳).card ≤ 𝒳.card.choose 2 * d := by
  induction 𝒳 using Finset.induction_on with
  | empty => exact fun _ => by simp [shared]
  | insert Q 𝒳 hQ ih =>
    intro hX
    have h1 : shared (insert Q 𝒳) ⊆ shared 𝒳 ∪ 𝒳.biUnion fun Q' => Q ∩ Q' := by
      intro x hx
      obtain ⟨-, A, hA', B, hB', hne, hxA, hxB⟩ := mem_filter.1 hx
      rcases mem_insert.1 hA' with rfl | hA <;> rcases mem_insert.1 hB' with rfl | hB
      · exact absurd rfl hne
      · exact mem_union_right _ (mem_biUnion.2 ⟨B, hB, mem_inter.2 ⟨hxA, hxB⟩⟩)
      · exact mem_union_right _ (mem_biUnion.2 ⟨A, hA, mem_inter.2 ⟨hxB, hxA⟩⟩)
      · exact mem_union_left _ (mem_filter.2 ⟨mem_biUnion.2 ⟨A, hA, hxA⟩, A, hA, B, hB, hne, hxA, hxB⟩)
    have h2 := (card_le_card h1).trans (card_union_le _ _)
    have h3 := ih fun Q' h => hX Q' (mem_insert_of_mem h)
    have h4 : (𝒳.biUnion fun Q' => Q ∩ Q').card ≤ 𝒳.card * d := card_biUnion_le_card_mul _ _ _ fun Q' h =>
      inter_le hK (hX Q (mem_insert_self Q 𝒳)) (hX Q' (mem_insert_of_mem h)) fun he => hQ (he ▸ h)
    have h5 : (𝒳.card + 1).choose 2 = 𝒳.card + 𝒳.card.choose 2 := by
      rw [Nat.choose_succ_succ' 𝒳.card 1, Nat.choose_one_right]
    rw [card_insert_of_notMem hQ, h5, Nat.add_mul]
    omega

/-- Step 1: a colouring of `Z` and the X-cliques in which the vertices of `Z` have different colours. -/
theorem col_X {d k z e : ℕ} (hK : ¬ KnE (d + 3) ⊴ G) {Z : Finset V} {𝒳 : Finset (Finset V)} (hX : ∀ Q ∈ 𝒳, MaxClique G Q)
    (hk : ∀ Q ∈ 𝒳, Q.card ≤ k) (hZ : Z.card ≤ z) (he : 𝒳.card ≤ e) (hS : z + e.choose 2 * d ≤ k) (h3 : 3 * (z + e * d) ≤ k) :
    ∃ c, Proper G (Z ∪ 𝒳.biUnion id) c k ∧ ∀ u ∈ Z, ∀ u' ∈ Z, c u = c u' → u = u' := by
  obtain ⟨S, hSdef⟩ : ∃ S, S = Z ∪ shared 𝒳 := ⟨_, rfl⟩
  have hSc : S.card ≤ k := by
    have h1 := card_union_le Z (shared 𝒳)
    have h2 := card_shared hK 𝒳 hX
    have h4 : 𝒳.card.choose 2 * d ≤ e.choose 2 * d := Nat.mul_le_mul_right d (Nat.choose_le_choose 2 he)
    rw [← hSdef] at h1
    omega
  obtain ⟨c₀, i1, i2⟩ : ∃ c₀ : V → ℕ, (∀ x ∈ S, c₀ x < k) ∧ ∀ x ∈ S, ∀ y ∈ S, c₀ x = c₀ y → x = y := by
    refine ⟨fun x => if hx : x ∈ S then (S.equivFin ⟨x, hx⟩).1 else 0, fun x hx => ?_, fun x hx y hy he => ?_⟩
    · simp only [hx, dif_pos]
      exact (S.equivFin ⟨x, hx⟩).2.trans_le hSc
    · simp only [hx, hy, dif_pos] at he
      exact congrArg Subtype.val (S.equivFin.injective (Fin.ext he))
  have main : ∀ 𝒜 : Finset (Finset V), 𝒜 ⊆ 𝒳 → ∃ c, Proper G (S ∪ 𝒜.biUnion id) c k ∧ ∀ x ∈ S, c x = c₀ x := by
    intro 𝒜
    induction 𝒜 using Finset.induction_on with
    | empty =>
      intro _
      rw [biUnion_empty, union_empty]
      exact ⟨c₀, ⟨i1, fun x hx y hy hxy h => hxy.ne (i2 x hx y hy h)⟩, fun _ _ => rfl⟩
    | insert Q 𝒜 hQA ih =>
      intro hA
      have hQm : Q ∈ 𝒳 := hA (mem_insert_self Q 𝒜)
      have hA' : 𝒜 ⊆ 𝒳 := (subset_insert Q 𝒜).trans hA
      obtain ⟨c, hc, hcS⟩ := ih hA'
      obtain ⟨D, hD⟩ : ∃ D, D = S ∪ 𝒜.biUnion id := ⟨_, rfl⟩
      rw [← hD] at hc
      have hSD : S ⊆ D := by rw [hD]; exact subset_union_left
      have hE : (𝒳.erase Q).card * d + d ≤ e * d := by
        rw [card_erase_of_mem hQm, ← Nat.succ_mul]
        refine Nat.mul_le_mul_right d ?_
        have := card_pos.2 ⟨Q, hQm⟩
        omega
      have fA : ∀ u ∈ D, u ∈ Z ∨ ∃ Q' ∈ 𝒳.erase Q, u ∈ Q' := by
        intro u hu
        rw [hD, hSdef, mem_union, mem_union] at hu
        rcases hu with (hu | hu) | hu
        · exact Or.inl hu
        · obtain ⟨-, A, hA, B, hB, hne, u1, u2⟩ := mem_filter.1 hu
          by_cases h : A = Q
          · exact Or.inr ⟨B, mem_erase.2 ⟨fun h' => hne (h.trans h'.symm), hB⟩, u2⟩
          · exact Or.inr ⟨A, mem_erase.2 ⟨h, hA⟩, u1⟩
        · obtain ⟨Q', hQ', hu⟩ := mem_biUnion.1 hu
          exact Or.inr ⟨Q', mem_erase.2 ⟨fun h => hQA (h ▸ hQ'), hA' hQ'⟩, hu⟩
      have fB : ∀ v ∈ Q, v ∉ D → ∀ Q' ∈ 𝒳.erase Q, v ∉ Q' := by
        intro v hv hvD Q' hQ' hvQ'
        refine hvD (hSD ?_)
        rw [hSdef]
        exact mem_union_right _ (mem_filter.2 ⟨mem_biUnion.2 ⟨Q, hQm, hv⟩, Q, hQm, Q', mem_of_mem_erase hQ',
          (ne_of_mem_erase hQ').symm, hv, hvQ'⟩)
      obtain ⟨c', hc', hcc⟩ := extend (D := D) (Q := Q) (c := c) (p := z + e * d) (β := z + e * d) (γ := e * d) hc (hk Q hQm)
        (by omega) (by
          have h1 : Q ∩ D ⊆ Z ∪ (𝒳.erase Q).biUnion fun Q' => Q ∩ Q' := by
            intro u hu
            obtain ⟨u1, u2⟩ := mem_inter.1 hu
            rcases fA u u2 with h | ⟨Q', hQ', hu'⟩
            · exact mem_union_left _ h
            · exact mem_union_right _ (mem_biUnion.2 ⟨Q', hQ', mem_inter.2 ⟨u1, hu'⟩⟩)
          have h2 := (card_le_card h1).trans (card_union_le _ _)
          have h4 : ((𝒳.erase Q).biUnion fun Q' => Q ∩ Q').card ≤ (𝒳.erase Q).card * d := card_biUnion_le_card_mul _ _ _
            fun Q' hQ' => inter_le hK (hX Q hQm) (hX Q' (mem_of_mem_erase hQ')) (ne_of_mem_erase hQ').symm
          omega) (by
          intro v hv hvD
          refine card_image_le.trans ?_
          have h1 : (D \ Q).filter (fun u => G.Adj v u) ⊆ Z ∪ (𝒳.erase Q).biUnion fun Q' => Q'.filter fun u => G.Adj v u := by
            intro u hu
            obtain ⟨u1, u2⟩ := mem_filter.1 hu
            rcases fA u (mem_sdiff.1 u1).1 with h | ⟨Q', hQ', hu'⟩
            · exact mem_union_left _ h
            · exact mem_union_right _ (mem_biUnion.2 ⟨Q', hQ', mem_filter.2 ⟨hu', u2⟩⟩)
          have h2 := (card_le_card h1).trans (card_union_le _ _)
          have h4 : ((𝒳.erase Q).biUnion fun Q' => Q'.filter fun u => G.Adj v u).card ≤ (𝒳.erase Q).card * d :=
            card_biUnion_le_card_mul _ _ _ fun Q' hQ' => nbr_le hK (hX Q' (mem_of_mem_erase hQ')) (fB v hv hvD Q' hQ')
          omega) (by
          intro a ha
          have h1 : (Q.filter fun v => v ∉ D ∧ ∃ u ∈ D, c u = a ∧ G.Adj v u) ⊆
              (Q.filter fun v => ∃ u ∈ D, u ∈ Z ∧ c u = a ∧ G.Adj v u) ∪
              (𝒳.erase Q).biUnion fun Q' => Q.filter fun v => ∃ u ∈ D, u ∈ Q' ∧ c u = a ∧ G.Adj v u := by
            intro v hv
            obtain ⟨v1, -, u, hu, hua, hvu⟩ := mem_filter.1 hv
            rcases fA u hu with h | ⟨Q', hQ', hu'⟩
            · exact mem_union_left _ (mem_filter.2 ⟨v1, u, hu, h, hua, hvu⟩)
            · exact mem_union_right _ (mem_biUnion.2 ⟨Q', hQ', mem_filter.2 ⟨v1, u, hu, hu', hua, hvu⟩⟩)
          have h2 := (card_le_card h1).trans (card_union_le _ _)
          have hZS : ∀ u ∈ Z, u ∈ S := fun u hu => by rw [hSdef]; exact mem_union_left _ hu
          have h4 := count_colour (a := a) (F := Z) hK (hX Q hQm) (fun u _ u2 u' _ u4 h => i2 u (hZS u u2) u' (hZS u' u4) (by
            rw [← hcS u (hZS u u2), ← hcS u' (hZS u' u4), h])) ha
          have h5 : ((𝒳.erase Q).biUnion fun Q' => Q.filter fun v => ∃ u ∈ D, u ∈ Q' ∧ c u = a ∧ G.Adj v u).card ≤
              (𝒳.erase Q).card * d := card_biUnion_le_card_mul _ _ _ fun Q' hQ' =>
            count_colour hK (hX Q hQm) (hc.inj_clique (hX Q' (mem_of_mem_erase hQ'))) ha
          omega)
      have hsub : S ∪ (insert Q 𝒜).biUnion id ⊆ D ∪ Q := by
        intro x hx
        rw [biUnion_insert] at hx
        simp only [hD, mem_union, id] at hx ⊢
        tauto
      exact ⟨c', ⟨fun x hx => hc'.1 x (hsub hx), fun x hx y hy => hc'.2 x (hsub hx) y (hsub hy)⟩,
        fun x hx => (hcc x (hSD hx)).trans (hcS x hx)⟩
  obtain ⟨c, hc, hcS⟩ := main 𝒳 Subset.rfl
  have hsub : Z ∪ 𝒳.biUnion id ⊆ S ∪ 𝒳.biUnion id := by
    rw [hSdef]
    exact union_subset_union_left subset_union_left
  have hZS : ∀ u ∈ Z, u ∈ S := fun u hu => by rw [hSdef]; exact mem_union_left _ hu
  exact ⟨c, ⟨fun x hx => hc.1 x (hsub hx), fun x hx y hy => hc.2 x (hsub hx) y (hsub hy)⟩, fun u hu u' hu' h =>
    i2 u (hZS u hu) u' (hZS u' hu') (by rw [← hcS u (hZS u hu), ← hcS u' (hZS u' hu'), h])⟩

/-- Step 2: vertices with at most `s` neighbours in `U` are coloured with `r` disjoint sets of `s + 1` colours. -/
theorem col_rest {U R : Finset V} {k r s : ℕ} {c b : V → ℕ} (hc : Proper G U c k) (hb : Proper G R b r)
    (hs : ∀ x ∈ R, x ∉ U → (U.filter fun u => G.Adj x u).card ≤ s) (hk : r * (s + 1) ≤ k) :
    ∃ c', Proper G (U ∪ R) c' k ∧ (∀ x ∈ U, c' x = c x) ∧ ∀ x ∈ R, x ∉ U → c' x < r * (s + 1) ∧ c' x / (s + 1) = b x := by
  have hex : ∀ x, ∃ a, x ∈ R → x ∉ U → a < s + 1 ∧ ∀ u ∈ U, G.Adj x u → c u ≠ b x * (s + 1) + a := by
    intro x
    by_cases hx : x ∈ R ∧ x ∉ U
    · by_contra hcon
      push Not at hcon
      have h1 : (range (s + 1)).card ≤ (U.filter fun u => G.Adj x u).card := by
        refine (card_le_card_of_surjOn (fun u => c u - b x * (s + 1)) fun a ha => ?_)
        obtain ⟨-, -, h⟩ := hcon a
        obtain ⟨u, hu, hxu, hcu⟩ := h (mem_range.1 ha)
        exact ⟨u, mem_filter.2 ⟨hu, hxu⟩, by simp [hcu]⟩
      rw [card_range] at h1
      have := hs x hx.1 hx.2
      omega
    · exact ⟨0, fun h h' => absurd ⟨h, h'⟩ hx⟩
  choose a ha using hex
  have hRm : ∀ x ∈ U ∪ R, x ∉ U → x ∈ R := fun x hx h => (mem_union.1 hx).resolve_left h
  have hlt : ∀ x ∈ R, x ∉ U → b x * (s + 1) + a x < r * (s + 1) := by
    intro x hx h
    have h1 := (ha x hx h).1
    have h2 : (b x + 1) * (s + 1) ≤ r * (s + 1) := Nat.mul_le_mul_right _ (hb.1 x hx)
    rw [Nat.add_mul, one_mul] at h2
    omega
  have hdiv : ∀ x ∈ R, x ∉ U → (b x * (s + 1) + a x) / (s + 1) = b x := by
    intro x hx h
    rw [mul_comm, Nat.mul_add_div (Nat.succ_pos s), Nat.div_eq_of_lt (ha x hx h).1, add_zero]
  refine ⟨fun x => if x ∈ U then c x else b x * (s + 1) + a x, ⟨fun x hx => ?_, fun x hx y hy hxy => ?_⟩, fun x hx => if_pos hx,
    fun x hx h => ?_⟩
  · dsimp only
    split_ifs with h
    · exact hc.1 x h
    · exact (hlt x (hRm x hx h) h).trans_le hk
  · dsimp only
    split_ifs with h h' h'
    · exact hc.2 x h y h' hxy
    · exact (ha y (hRm y hy h') h').2 x h hxy.symm
    · exact ((ha x (hRm x hx h) h).2 y h' hxy).symm
    · intro he
      refine hb.2 x (hRm x hx h) y (hRm y hy h') hxy ?_
      rw [← hdiv x (hRm x hx h) h, ← hdiv y (hRm y hy h') h', he]
  · dsimp only
    rw [if_neg h]
    exact ⟨hlt x hx h, hdiv x hx h⟩

/-- Step 3: the cores of the other ordinary cliques are coloured one after another. -/
theorem col_cores [Fintype V] {d k t e r B T : ℕ} (hK : ¬ KnE (d + 3) ⊴ G) {𝒪 𝒳 : Finset (Finset V)} {C : Finset V → Finset V}
    {Z X R : Finset V} {b c : V → ℕ} (hXdef : X = Z ∪ 𝒳.biUnion id) (hO : ∀ Q ∈ 𝒪, MaxClique G Q) (hX : ∀ Q ∈ 𝒳, MaxClique G Q)
    (hXe : 𝒳.card ≤ e) (hCQ : ∀ Q ∈ 𝒪, C Q ⊆ Q) (hCZ : ∀ Q ∈ 𝒪, ∀ x ∈ C Q, x ∉ Z)
    (hCC : ∀ Q ∈ 𝒪, ∀ Q' ∈ 𝒪, Q ≠ Q' → ∀ x ∈ C Q, ∀ y ∈ C Q', ¬ G.Adj x y)
    (hCm : ∀ Q ∈ 𝒪, ∀ Q' ∈ 𝒪, ∀ x ∈ C Q, x ∈ Q' → Q' = Q) (ht : ∀ Q ∈ 𝒪, (Q \ C Q).card ≤ t)
    (hRC : ∀ x ∈ R, ∀ Q ∈ 𝒪, x ∉ C Q) (hcov : ∀ x, x ∈ X ∨ x ∈ R ∨ ∃ Q ∈ 𝒪, x ∈ C Q)
    (hT : ∀ Q ∈ 𝒪, Q ∉ 𝒳 → ∀ j < r, ((C Q).filter fun x => ∃ u ∈ R, b u = j ∧ u ∉ Q ∧ G.Adj x u).card ≤ T)
    (hc : Proper G (X ∪ R) c k) (hcZ : ∀ u ∈ Z, ∀ u' ∈ Z, c u = c u' → u = u')
    (hcR : ∀ x ∈ R, x ∉ X → c x < r * (B + 1) ∧ c x / (B + 1) = b x) (hbr : ∀ x ∈ R, b x < r)
    (hB : ∀ v ∉ X, (X.filter fun u => G.Adj v u).card ≤ B) (hk : ∀ Q ∈ 𝒪, Q.card ≤ k)
    (hkk : t + e * d + (B + r * (B + 1)) + (d + e * d + T) ≤ k) : ∃ c', Proper G univ c' k := by
  have hrest : ∀ Q ∈ 𝒪, ∀ x ∈ Q, x ∉ C Q → x ∈ X ∪ R := by
    intro Q hQ x hx hxC
    rcases hcov x with h | h | ⟨Q', hQ', h⟩
    · exact mem_union_left _ h
    · exact mem_union_right _ h
    · have := hCm Q' hQ' Q hQ x h hx
      subst this
      exact absurd h hxC
  have main : ∀ 𝒜 : Finset (Finset V), 𝒜 ⊆ 𝒪.filter (fun Q => Q ∉ 𝒳) →
      ∃ c', Proper G (X ∪ R ∪ 𝒜.biUnion C) c' k ∧ ∀ x ∈ X ∪ R, c' x = c x := by
    intro 𝒜
    induction 𝒜 using Finset.induction_on with
    | empty =>
      intro _
      rw [biUnion_empty, union_empty]
      exact ⟨c, hc, fun _ _ => rfl⟩
    | insert Q 𝒜 hQA ih =>
      intro hA
      obtain ⟨hQO, hQX⟩ := mem_filter.1 (hA (mem_insert_self Q 𝒜))
      have hA' := (subset_insert Q 𝒜).trans hA
      obtain ⟨c₁, hc₁, hcc⟩ := ih hA'
      obtain ⟨D, hD⟩ : ∃ D, D = X ∪ R ∪ 𝒜.biUnion C := ⟨_, rfl⟩
      rw [← hD] at hc₁
      have hXR : X ∪ R ⊆ D := by rw [hD]; exact subset_union_left
      have hXD : ∀ u ∈ X, u ∈ X ∪ R := fun u hu => mem_union_left _ hu
      have hZX : ∀ u ∈ Z, u ∈ X := fun u hu => by rw [hXdef]; exact mem_union_left _ hu
      have fA : ∀ u ∈ D, u ∈ X ∨ (u ∈ R ∧ u ∉ X) ∨ ∃ Q' ∈ 𝒪, Q ≠ Q' ∧ u ∈ C Q' := by
        intro u hu
        rw [hD, mem_union, mem_union] at hu
        by_cases huX : u ∈ X
        · exact Or.inl huX
        rcases hu with (hu | hu) | hu
        · exact Or.inl hu
        · exact Or.inr (Or.inl ⟨hu, huX⟩)
        · obtain ⟨Q', hQ', hu⟩ := mem_biUnion.1 hu
          exact Or.inr (Or.inr ⟨Q', (mem_filter.1 (hA' hQ')).1, fun h => hQA (h ▸ hQ'), hu⟩)
      have fX : ∀ u ∈ X, u ∈ Z ∨ ∃ Q' ∈ 𝒳, u ∈ Q' := by
        intro u hu
        rw [hXdef, mem_union] at hu
        exact hu.imp_right fun h => mem_biUnion.1 h
      have fC : ∀ v ∈ Q, v ∉ D → v ∈ C Q := fun v hv hvD => by
        by_contra h
        exact hvD (hXR (hrest Q hQO v hv h))
      obtain ⟨c', hc', hcc'⟩ := extend (D := D) (Q := Q) (c := c₁) (p := t + e * d) (β := B + r * (B + 1)) (γ := d + e * d + T) hc₁
        (hk Q hQO) hkk (by
          have h1 : Q ∩ D ⊆ (Q \ C Q) ∪ 𝒳.biUnion fun Q' => Q ∩ Q' := by
            intro u hu
            obtain ⟨u1, u2⟩ := mem_inter.1 hu
            by_cases huC : u ∈ C Q
            · refine mem_union_right _ ?_
              rcases fA u u2 with h | ⟨h, -⟩ | ⟨Q', q1, q2, q3⟩
              · rcases fX u h with h | ⟨Q', hQ', h⟩
                · exact absurd h (hCZ Q hQO u huC)
                · exact mem_biUnion.2 ⟨Q', hQ', mem_inter.2 ⟨u1, h⟩⟩
              · exact absurd huC (hRC u h Q hQO)
              · exact absurd (hCm Q' q1 Q hQO u q3 u1) q2
            · exact mem_union_left _ (mem_sdiff.2 ⟨u1, huC⟩)
          have h2 := (card_le_card h1).trans (card_union_le _ _)
          have h3 : (𝒳.biUnion fun Q' => Q ∩ Q').card ≤ 𝒳.card * d := card_biUnion_le_card_mul _ _ _
            fun Q' hQ' => inter_le hK (hO Q hQO) (hX Q' hQ') fun h => hQX (h ▸ hQ')
          have h4 := ht Q hQO
          have h5 := Nat.mul_le_mul_right d hXe
          omega) (by
          intro v hv hvD
          have hvC := fC v hv hvD
          have hvX : v ∉ X := fun h => hvD (hXR (hXD v h))
          have h1 : ((D \ Q).filter fun u => G.Adj v u).image c₁ ⊆ ((X.filter fun u => G.Adj v u).image c₁) ∪ range (r * (B + 1)) := by
            intro α hα
            obtain ⟨u, hu, rfl⟩ := mem_image.1 hα
            obtain ⟨u1, u2⟩ := mem_filter.1 hu
            rcases fA u (mem_sdiff.1 u1).1 with h | ⟨h, h'⟩ | ⟨Q', q1, q2, q3⟩
            · exact mem_union_left _ (mem_image_of_mem c₁ (mem_filter.2 ⟨h, u2⟩))
            · refine mem_union_right _ (mem_range.2 ?_)
              rw [hcc u (mem_union_right _ h)]
              exact (hcR u h h').1
            · exact absurd u2 (hCC Q hQO Q' q1 q2 v hvC u q3)
          have h2 := (card_le_card h1).trans (card_union_le _ _)
          have h3 := card_image_le (s := X.filter fun u => G.Adj v u) (f := c₁)
          have h4 := hB v hvX
          rw [card_range] at h2
          omega) (by
          intro α hα
          have h1 : (Q.filter fun v => v ∉ D ∧ ∃ u ∈ D, c₁ u = α ∧ G.Adj v u) ⊆
              ((Q.filter fun v => ∃ u ∈ D, u ∈ Z ∧ c₁ u = α ∧ G.Adj v u) ∪
              𝒳.biUnion fun Q' => Q.filter fun v => ∃ u ∈ D, u ∈ Q' ∧ c₁ u = α ∧ G.Adj v u) ∪
              (C Q).filter fun x => ∃ u ∈ R, u ∉ X ∧ c₁ u = α ∧ u ∉ Q ∧ G.Adj x u := by
            intro v hv
            obtain ⟨v1, v2, u, hu, hua, hvu⟩ := mem_filter.1 hv
            have huQ : u ∉ Q := fun h => hα u (mem_inter.2 ⟨h, hu⟩) hua
            rcases fA u hu with h | ⟨h, h'⟩ | ⟨Q', q1, q2, q3⟩
            · rcases fX u h with h | ⟨Q', hQ', h⟩
              · exact mem_union_left _ (mem_union_left _ (mem_filter.2 ⟨v1, u, hu, h, hua, hvu⟩))
              · exact mem_union_left _ (mem_union_right _ (mem_biUnion.2 ⟨Q', hQ', mem_filter.2 ⟨v1, u, hu, h, hua, hvu⟩⟩))
            · exact mem_union_right _ (mem_filter.2 ⟨fC v v1 v2, u, h, h', hua, huQ, hvu⟩)
            · exact absurd hvu (hCC Q hQO Q' q1 q2 v (fC v v1 v2) u q3)
          have h2 := (card_le_card h1).trans (card_union_le _ _)
          have h3 := card_union_le (Q.filter fun v => ∃ u ∈ D, u ∈ Z ∧ c₁ u = α ∧ G.Adj v u)
            (𝒳.biUnion fun Q' => Q.filter fun v => ∃ u ∈ D, u ∈ Q' ∧ c₁ u = α ∧ G.Adj v u)
          have h4 := count_colour (a := α) (F := Z) hK (hO Q hQO) (fun u _ u2 u' _ u4 h => hcZ u u2 u' u4 (by
            rw [← hcc u (hXD u (hZX u u2)), ← hcc u' (hXD u' (hZX u' u4)), h])) hα
          have h5 : (𝒳.biUnion fun Q' => Q.filter fun v => ∃ u ∈ D, u ∈ Q' ∧ c₁ u = α ∧ G.Adj v u).card ≤ 𝒳.card * d :=
            card_biUnion_le_card_mul _ _ _ fun Q' hQ' => count_colour hK (hO Q hQO) (hc₁.inj_clique (hX Q' hQ')) hα
          have h6 := Nat.mul_le_mul_right d hXe
          have h7 : ((C Q).filter fun x => ∃ u ∈ R, u ∉ X ∧ c₁ u = α ∧ u ∉ Q ∧ G.Adj x u).card ≤ T := by
            have hb : ∀ u ∈ R, u ∉ X → c₁ u = α → b u = α / (B + 1) := fun u h h' hu => by
              rw [← (hcR u h h').2, ← hcc u (mem_union_right _ h), hu]
            by_cases hj : α / (B + 1) < r
            · refine (card_le_card fun x hx => ?_).trans (hT Q hQO hQX _ hj)
              obtain ⟨x1, u, u1, u2, u3, u4, u5⟩ := mem_filter.1 hx
              exact mem_filter.2 ⟨x1, u, u1, hb u u1 u2 u3, u4, u5⟩
            · rw [filter_eq_empty_iff.2 fun x _ ⟨u, u1, u2, u3, _⟩ => hj (hb u u1 u2 u3 ▸ hbr u u1)]
              exact Nat.zero_le T
          omega)
      have hsub : X ∪ R ∪ (insert Q 𝒜).biUnion C ⊆ D ∪ Q := by
        intro x hx
        rw [biUnion_insert, mem_union, mem_union (s := C Q)] at hx
        rw [hD, mem_union, mem_union (t := 𝒜.biUnion C)]
        rcases hx with h | h | h
        · exact Or.inl (Or.inl h)
        · exact Or.inr (hCQ Q hQO h)
        · exact Or.inl (Or.inr h)
      exact ⟨c', ⟨fun x hx => hc'.1 x (hsub hx), fun x hx y hy => hc'.2 x (hsub hx) y (hsub hy)⟩,
        fun x hx => (hcc' x (hXR hx)).trans (hcc x hx)⟩
  obtain ⟨c', hc', -⟩ := main _ Subset.rfl
  have hall : ∀ x, x ∈ X ∪ R ∪ (𝒪.filter fun Q => Q ∉ 𝒳).biUnion C := by
    intro x
    rcases hcov x with h | h | ⟨Q, hQ, h⟩
    · exact mem_union_left _ (mem_union_left _ h)
    · exact mem_union_left _ (mem_union_right _ h)
    · by_cases hQX : Q ∈ 𝒳
      · refine mem_union_left _ (mem_union_left _ ?_)
        rw [hXdef]
        exact mem_union_right _ (mem_biUnion.2 ⟨Q, hQX, hCQ Q hQ h⟩)
      · exact mem_union_right _ (mem_biUnion.2 ⟨Q, mem_filter.2 ⟨hQ, hQX⟩, h⟩)
  exact ⟨c', fun x _ => hc'.1 x (hall x), fun x _ y _ => hc'.2 x (hall x) y (hall y)⟩

/-! ## The theorem -/

theorem colorable_of_col [Fintype V] {k : ℕ} (hc : Col G univ k) : G.Colorable k := by
  obtain ⟨c, c1, c2⟩ := hc
  exact ⟨SimpleGraph.Coloring.mk (fun x => ⟨c x, c1 x (mem_univ x)⟩) fun {x y} hxy he =>
    c2 x (mem_univ x) y (mem_univ y) hxy (congrArg Fin.val he)⟩

/-- There are at most `(z choose (d + 1))` exceptional cliques. -/
theorem card_exceptional {d L m z : ℕ} (hK : ¬ KnE (d + 3) ⊴ G) {P : ℕ → Finset V} {Z : Finset V} (hR : Rounds G P L m Z)
    (hZ : Z.card ≤ z) {ℰ : Finset (Finset V)} (hE : ∀ Q ∈ ℰ, MaxClique G Q)
    (hE' : ∀ Q ∈ ℰ, d < ((range L).filter fun i => ¬ Disjoint Q (P i)).card) : ℰ.card ≤ z.choose (d + 1) := by
  have h1 : ∀ Q, ∃ T, Q ∈ ℰ → T ⊆ Q ∩ Z ∧ T.card = d + 1 := by
    intro Q
    by_cases hQ : Q ∈ ℰ
    · have : d + 1 ≤ (Q ∩ Z).card := by
        have h2 := hE' Q hQ
        have h3 : ∀ i, ∃ x, i ∈ (range L).filter (fun i => ¬ Disjoint Q (P i)) → x ∈ Q ∧ x ∈ P i := by
          intro i
          by_cases hi : i ∈ (range L).filter fun i => ¬ Disjoint Q (P i)
          · obtain ⟨x, hx⟩ := not_disjoint_iff.1 (mem_filter.1 hi).2
            exact ⟨x, fun _ => hx⟩
          · obtain ⟨j, hj⟩ := card_pos.1 ((Nat.zero_le _).trans_lt h2)
            obtain ⟨x, -⟩ := not_disjoint_iff.1 (mem_filter.1 hj).2
            exact ⟨x, fun h => absurd h hi⟩
        choose g hg using h3
        refine Nat.succ_le_of_lt (h2.trans_le (card_le_card_of_injOn g (fun i hi => ?_) fun i hi j hj hij => ?_))
        · refine mem_coe.2 (mem_inter.2 ⟨(hg i hi).1, ?_⟩)
          rw [hR.eq]
          exact mem_biUnion.2 ⟨i, (mem_filter.1 hi).1, (hg i hi).2⟩
        · by_contra hne
          refine disjoint_left.1 (hR.disj i j hne) (hg i hi).2 ?_
          rw [hij]
          exact (hg j hj).2
      obtain ⟨T, hT⟩ := exists_subset_card_eq this
      exact ⟨T, fun _ => hT⟩
    · exact ⟨∅, fun h => absurd h hQ⟩
  choose T hT using h1
  have h2 : ℰ.card ≤ (Z.powersetCard (d + 1)).card := by
    refine card_le_card_of_injOn T (fun Q hQ => ?_) fun Q hQ Q' hQ' h => ?_
    · exact mem_coe.2 (mem_powersetCard.2 ⟨(hT Q hQ).1.trans inter_subset_right, (hT Q hQ).2⟩)
    · by_contra hne
      have h3 := inter_le hK (hE Q hQ) (hE Q' hQ') hne
      have h4 := card_le_card (subset_inter ((hT Q hQ).1.trans inter_subset_left)
        (h ▸ (hT Q' hQ').1.trans inter_subset_left : T Q ⊆ Q'))
      rw [(hT Q hQ).2] at h4
      omega
  rw [card_powersetCard] at h2
  exact h2.trans (Nat.choose_le_choose _ hZ)

/-- Theorem 1 of the report. -/
theorem near_optimal [Fintype V] {a n : ℕ} (ha : 1 ≤ a) (hn : 4 ≤ n) (hG : ¬ aP4 a ⊴ G) (hK : ¬ KnE n ⊴ G) :
    G.chromaticNumber ≤ ((max (bound a n) G.cliqueNum : ℕ) : ℕ∞) := by
  obtain ⟨d, rfl⟩ : ∃ d, n = d + 3 := ⟨n - 3, by omega⟩
  obtain ⟨a', rfl⟩ : ∃ a', a = a' + 1 := ⟨a - 1, by omega⟩
  obtain ⟨k, hk⟩ : ∃ k, k = max (bound (a' + 1) (d + 3)) G.cliqueNum := ⟨_, rfl⟩
  rw [← hk]
  refine (colorable_of_col ?_).chromaticNumber_le
  have hω : ∀ Q : Finset V, G.IsClique (Q : Set V) → Q.card ≤ k := fun Q hQ =>
    (SimpleGraph.IsClique.card_le_cliqueNum (tc := hQ)).trans (by rw [hk]; exact le_max_right _ _)
  obtain ⟨z, hz⟩ : ∃ z, z = bz (a' + 1) d := ⟨_, rfl⟩
  obtain ⟨s, hs⟩ : ∃ s, s = z * (d + 1) + 4 * d + 1 := ⟨_, rfl⟩
  obtain ⟨r, hr⟩ : ∃ r, r = h (a' + 1) (s - 1) := ⟨_, rfl⟩
  obtain ⟨e, he⟩ : ∃ e, e = z.choose (d + 1) + a' * r := ⟨_, rfl⟩
  obtain ⟨B, hBd⟩ : ∃ B, B = z + e * d := ⟨_, rfl⟩
  obtain ⟨T, hTd⟩ : ∃ T, T = bT (a' + 1) d := ⟨_, rfl⟩
  obtain ⟨hk1, hk2⟩ : z + e.choose 2 * d ≤ k ∧ z * (d + 1) + d + T + B + (2 * e + 1) * d + r * (B + 1) ≤ k := by
    have h1 : bound (a' + 1) (d + 3) ≤ k := by rw [hk]; exact le_max_left _ _
    have e1 : be (a' + 1) d = e := by rw [he, hr, hs, hz]; rfl
    have e2 : bB (a' + 1) d = B := by rw [hBd, ← e1, hz]; rfl
    have e3 : br (a' + 1) d = r := by rw [hr, hs, hz]; rfl
    have e4 : bt (a' + 1) d = z * (d + 1) + d := by rw [hz]; rfl
    unfold bound at h1
    rw [Nat.add_sub_cancel, e1, e2, e3, e4, ← hz, ← hTd] at h1
    exact max_le_iff.1 h1
  obtain ⟨P, Z, hR⟩ := exists_rounds hG (3 * d + 1)
  have hZ : Z.card ≤ z := by
    rw [hz]
    unfold bz
    rw [Nat.add_sub_cancel]
    exact hR.card_le
  have hL : 3 * d < 3 * d + 1 := Nat.lt_succ_self _
  have hi : ∀ Q, Ord G P (3 * d + 1) d s Q → 3 * d < (inner G Z Q).card := by
    intro Q hQ
    have h1 := card_inner hK hQ.1 hZ
    have h2 := hQ.2.1
    omega
  let 𝒪 : Finset (Finset V) := univ.filter fun Q => Ord G P (3 * d + 1) d s Q
  let ℰ : Finset (Finset V) := univ.filter fun Q =>
    MaxClique G Q ∧ s ≤ Q.card ∧ d < ((range (3 * d + 1)).filter fun i => ¬ Disjoint Q (P i)).card
  have hO : ∀ Q ∈ 𝒪, Ord G P (3 * d + 1) d s Q := fun Q hQ => (mem_filter.1 hQ).2
  have hE : ∀ Q ∈ ℰ, MaxClique G Q := fun Q hQ => (mem_filter.1 hQ).2.1
  have hEc : ℰ.card ≤ z.choose (d + 1) := card_exceptional hK hR hZ hE fun Q hQ => (mem_filter.1 hQ).2.2.2
  let C := core G 𝒪 Z
  have hCi : ∀ Q, ∀ x ∈ C Q, x ∈ inner G Z Q := fun Q x hx => (mem_core.1 hx).1
  have hCQ : ∀ Q, C Q ⊆ Q := fun Q x hx => inner_sub (hCi Q x hx)
  have hCm : ∀ Q ∈ 𝒪, ∀ Q' ∈ 𝒪, ∀ x ∈ C Q, x ∈ Q' → Q' = Q := by
    intro Q _ Q' hQ' x hx hxQ'
    by_contra hne
    exact (mem_core.1 hx).2 Q' hQ' hne hxQ'
  have hCC : ∀ Q ∈ 𝒪, ∀ Q' ∈ 𝒪, Q ≠ Q' → ∀ x ∈ C Q, ∀ y ∈ C Q', ¬ G.Adj x y := fun Q hQ Q' hQ' hne x hx y hy =>
    no_edge hK hR hL hi (hO Q hQ) (hO Q' hQ') hne (hCi Q x hx) (fun h => hne (hCm Q hQ Q' hQ' x hx h).symm) (hCi Q' y hy)
      fun h => hne (hCm Q' hQ' Q hQ y hy h)
  have ht : ∀ Q ∈ 𝒪, (Q \ C Q).card ≤ z * (d + 1) + d := fun Q hQ => card_core hK hR hL hi hZ hO hQ
  let R : Finset V := univ.filter fun x => x ∉ Z ∧ (∀ Q ∈ ℰ, x ∉ Q) ∧ ∀ Q ∈ 𝒪, x ∉ C Q
  have hRm : ∀ x ∈ R, x ∉ Z ∧ (∀ Q ∈ ℰ, x ∉ Q) ∧ ∀ Q ∈ 𝒪, x ∉ C Q := fun x hx => (mem_filter.1 hx).2
  -- Lemma 6
  obtain ⟨b, hb⟩ : Col G R r := by
    rw [hr]
    refine col_h a' (s - 1) R (fun h => hG h.isIndContained) fun K hKR hKc => ?_
    by_contra hcon
    obtain ⟨Q, hQm, hKQ⟩ := exists_maxClique hKc
    have hQs : s ≤ Q.card := by
      have := card_le_card hKQ
      omega
    obtain ⟨x, hx⟩ := card_pos.1 (show 0 < K.card by omega)
    by_cases hQ : Q ∈ 𝒪
    · have h1 : K ⊆ Q \ C Q := fun y hy => mem_sdiff.2 ⟨hKQ hy, (hRm y (hKR hy)).2.2 Q hQ⟩
      have h2 := (card_le_card h1).trans (ht Q hQ)
      omega
    · refine (hRm x (hKR hx)).2.1 Q (mem_filter.2 ⟨mem_univ _, hQm, hQs, ?_⟩) (hKQ hx)
      by_contra h
      exact hQ (mem_filter.2 ⟨mem_univ _, hQm, hQs, not_lt.1 h⟩)
  let bad : ℕ → Finset (Finset V) := fun j =>
    𝒪.filter fun Q => T < ((C Q).filter fun x => ∃ u ∈ R, b u = j ∧ u ∉ Q ∧ G.Adj x u).card
  have hbad : ∀ j, (bad j).card ≤ a' := by
    intro j
    by_contra hcon
    obtain ⟨𝒬, h1, h2⟩ := exists_subset_card_eq (show a' + 1 ≤ (bad j).card by omega)
    let f := (𝒬.equivFinOfCardEq h2).symm
    have hf : ∀ i, (f i).1 ∈ 𝒪 ∧ T < ((C (f i).1).filter fun x => ∃ u ∈ R, b u = j ∧ u ∉ (f i).1 ∧ G.Adj x u).card :=
      fun i => mem_filter.1 (h1 (f i).2)
    refine not_all_bad hG hK (Q := fun i => (f i).1) (C := fun i => C (f i).1) (I := R.filter fun u => b u = j)
      (fun i => (hO _ (hf i).1).1) (fun i => hCQ _) (fun i l hil => hCC _ (hf i).1 _ (hf l).1 fun h =>
        hil (f.injective (Subtype.ext h))) (fun x hx y hy hxy => ?_) fun i => ?_
    · obtain ⟨x1, x2⟩ := mem_filter.1 hx
      obtain ⟨y1, y2⟩ := mem_filter.1 hy
      exact hb.2 x x1 y y1 hxy (x2.trans y2.symm)
    · rw [← hTd]
      refine (hf i).2.trans_le (card_le_card fun x hx => ?_)
      obtain ⟨x1, u, u1, u2, u3, u4⟩ := mem_filter.1 hx
      exact mem_filter.2 ⟨x1, u, mem_filter.2 ⟨u1, u2⟩, u3, u4⟩
  let 𝒳 : Finset (Finset V) := ℰ ∪ (range r).biUnion bad
  have hX : ∀ Q ∈ 𝒳, MaxClique G Q := by
    intro Q hQ
    rcases mem_union.1 hQ with h | h
    · exact hE Q h
    · obtain ⟨j, -, h⟩ := mem_biUnion.1 h
      exact (hO Q (mem_filter.1 h).1).1
  have hXe : 𝒳.card ≤ e := by
    have h1 := card_union_le ℰ ((range r).biUnion bad)
    have h2 : ((range r).biUnion bad).card ≤ (range r).card * a' := card_biUnion_le_card_mul _ _ _ fun j _ => hbad j
    rw [card_range, mul_comm] at h2
    rw [he]
    exact h1.trans (Nat.add_le_add hEc h2)
  have hr2 : s - 1 ≤ r := by rw [hr]; exact le_h _ _
  have hB3 : 2 * (B + 1) ≤ r * (B + 1) := Nat.mul_le_mul_right _ (by omega)
  obtain ⟨c, hc, hcZ⟩ := col_X hK hX (fun Q hQ => hω Q (hX Q hQ).1) hZ hXe hk1 (by omega)
  obtain ⟨X, hXdef⟩ : ∃ X, X = Z ∪ 𝒳.biUnion id := ⟨_, rfl⟩
  rw [← hXdef] at hc
  have hZX : ∀ u ∈ Z, u ∈ X := fun u hu => by rw [hXdef]; exact mem_union_left _ hu
  have hB : ∀ v ∉ X, (X.filter fun u => G.Adj v u).card ≤ B := by
    intro v hv
    have h1 : X.filter (fun u => G.Adj v u) ⊆ Z ∪ 𝒳.biUnion fun Q => Q.filter fun u => G.Adj v u := by
      intro u hu
      obtain ⟨u1, u2⟩ := mem_filter.1 hu
      rw [hXdef, mem_union] at u1
      rcases u1 with h | h
      · exact mem_union_left _ h
      · obtain ⟨Q, hQ, h⟩ := mem_biUnion.1 h
        exact mem_union_right _ (mem_biUnion.2 ⟨Q, hQ, mem_filter.2 ⟨h, u2⟩⟩)
    have h2 := (card_le_card h1).trans (card_union_le _ _)
    have h3 : (𝒳.biUnion fun Q => Q.filter fun u => G.Adj v u).card ≤ 𝒳.card * d := card_biUnion_le_card_mul _ _ _
      fun Q hQ => nbr_le hK (hX Q hQ) fun h => hv (by rw [hXdef]; exact mem_union_right _ (mem_biUnion.2 ⟨Q, hQ, h⟩))
    have h4 := Nat.mul_le_mul_right d hXe
    omega
  obtain ⟨c₂, hc₂, k1, k2⟩ := col_rest hc hb (fun x _ hx => hB x hx) (by omega)
  refine col_cores (t := z * (d + 1) + d) (T := T) hK hXdef (fun Q hQ => (hO Q hQ).1) hX hXe (fun Q _ => hCQ Q)
    (fun Q _ x hx => inner_notMem (hCi Q x hx)) hCC hCm ht (fun x hx => (hRm x hx).2.2) (fun x => ?_)
    (fun Q hQ hQX j hj => ?_) hc₂ (fun u hu u' hu' h => hcZ u hu u' hu' (by rw [← k1 u (hZX u hu), ← k1 u' (hZX u' hu'), h]))
    k2 hb.1 hB (fun Q hQ => hω Q (hO Q hQ).1.1) ?_
  · by_cases h1 : x ∈ X
    · exact Or.inl h1
    by_cases h2 : ∃ Q ∈ 𝒪, x ∈ C Q
    · exact Or.inr (Or.inr h2)
    refine Or.inr (Or.inl (mem_filter.2 ⟨mem_univ x, fun h => h1 (hZX x h), fun Q hQ h => h1 ?_, fun Q hQ h => h2 ⟨Q, hQ, h⟩⟩))
    rw [hXdef]
    exact mem_union_right _ (mem_biUnion.2 ⟨Q, mem_union_left _ hQ, h⟩)
  · by_contra h
    exact hQX (mem_union_right _ (mem_biUnion.2 ⟨j, mem_range.2 hj, mem_filter.2 ⟨hQ, not_le.1 h⟩⟩))
  · have : (2 * e + 1) * d = 2 * (e * d) + d := by ring
    omega

/-- A linear forest with `m` components that have at most four vertices is an induced subgraph of `a P_4` if `m ≤ a`. -/
theorem linForest_isIndContained {m a : ℕ} {t : Fin m → ℕ} (ht : ∀ i, t i ≤ 4) (h : m ≤ a) : linForest t ⊴ aP4 a := by
  refine ⟨⟨⟨fun p => ⟨Fin.castLE h p.1, Fin.castLE (ht p.1) p.2⟩, ?_⟩, ?_⟩⟩
  · rintro ⟨i, s⟩ ⟨j, u⟩ hij
    obtain ⟨h1, h2⟩ := Sigma.mk.inj_iff.1 hij
    have h3 : i = j := Fin.castLE_injective h h1
    subst h3
    have h4 : s = u := Fin.castLE_injective (ht i) (eq_of_heq h2)
    rw [h4]
  · rintro ⟨i, s⟩ ⟨j, u⟩
    exact and_congr_left' (Fin.castLE_injective h).eq_iff

/-- Corollary 2 of the report: for a linear forest whose components have at most four vertices, the class of the graphs without
this forest and without `K_n - e` as induced subgraphs is near optimal colorable. -/
theorem near_optimal_linear_forest {m : ℕ} (t : Fin m → ℕ) (ht : ∀ i, t i ≤ 4) {n : ℕ} (hn : 4 ≤ n) :
    ∃ c : ℕ, ∀ (V : Type*) [Fintype V] (G : SimpleGraph V), ¬ linForest t ⊴ G → ¬ KnE n ⊴ G →
      G.chromaticNumber ≤ ((max c G.cliqueNum : ℕ) : ℕ∞) :=
  ⟨bound (max m 1) n, fun _ _ _ h1 h2 => near_optimal (le_max_right _ _) hn
    (fun h => h1 ((linForest_isIndContained ht (le_max_left _ _)).trans h)) h2⟩

end NearOptimalP4

#print axioms NearOptimalP4.near_optimal
#print axioms NearOptimalP4.near_optimal_linear_forest
