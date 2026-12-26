import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Combinatorics.SimpleGraph.Clique
import Mathlib.Data.Set.Finite.List
import Mathlib.Data.Nat.Log
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Tactic

/-!
# Degeneracy and symmetric difference are not weakly awesome, and a weakly awesome hyperparameter that is not awesome

"The paper" is K. Bešter Štorgel, C. Dallard, V. Lozin, M. Milanič, V. Zamaraev, *Awesome graph parameters*,
arXiv:2511.05285v3. A basic hyperparameter (`Hyper`) assigns to every finite graph a family of sets of vertex sets. It gives a
graph parameter (`value`) and its independence variant (`alpha`).

- `exists_graph`: for every `k` there is a graph for which the independence variants of the degeneracy and of the symmetric
  difference are at least `k` and `k - 2`, while the degeneracy and the symmetric difference of every induced subgraph with the
  clique number `ω` are at most `2 ω` and `4 ω`.
- `dgn_not_weaklyAwesome`, `sd_not_weaklyAwesome`: so neither parameter is weakly awesome.
- `sigma_weaklyAwesome`, `sigma_not_awesome`: a basic hyperparameter that is weakly awesome and not awesome.
- `tau_*`, `kappa_*`: two more such hyperparameters; `tau` is also monotone and inheritable.
-/

namespace Awesome

open Finset Classical

/-! ## Definitions -/

/-- A finite simple graph. -/
structure FinGraph where
  V : Type
  [fin : Fintype V]
  graph : SimpleGraph V

attribute [instance] FinGraph.fin

namespace FinGraph

/-- The subgraph of `G` induced by `S`. -/
def ind (G : FinGraph) (S : Finset G.V) : FinGraph where
  V := {x // x ∈ S}
  graph := G.graph.comap Subtype.val

/-- The clique number. -/
noncomputable def omega (G : FinGraph) : ℕ := G.graph.cliqueNum

/-- The independence number of the subgraph induced by `X`. -/
noncomputable def alphaOn (G : FinGraph) (X : Finset G.V) : ℕ := (G.ind X).graph.indepNum

end FinGraph

/-- The two forms of the optimisation. -/
inductive Opt
  | minmax
  | maxmin

/-- A basic hyperparameter `(card, opt, F)`: `F G` is a non-empty family of non-empty sets of vertex sets of `G` (the family is
finite, since `G` is finite), and isomorphisms preserve it. -/
structure Hyper where
  opt : Opt
  F : ∀ G : FinGraph, Set (Set (Finset G.V))
  nonempty : ∀ G, (F G).Nonempty
  mem_nonempty : ∀ G, ∀ H ∈ F G, H.Nonempty
  iso : ∀ (G G' : FinGraph) (e : G.graph ≃g G'.graph), ∀ H ∈ F G, (Finset.map e.toEquiv.toEmbedding) '' H ∈ F G'

/-- `min_H max_{X ∈ H} w X` or `max_H min_{X ∈ H} w X`. -/
noncomputable def optimum {V : Type} (o : Opt) (F : Set (Set (Finset V))) (w : Finset V → ℕ) : ℕ :=
  match o with
  | .minmax => sInf ((fun H => sSup (w '' H)) '' F)
  | .maxmin => sSup ((fun H => sInf (w '' H)) '' F)

/-- The parameter `ρ`. -/
noncomputable def Hyper.value (ρ : Hyper) (G : FinGraph) : ℕ := optimum ρ.opt (ρ.F G) Finset.card

/-- Its independence variant `α-ρ`. -/
noncomputable def Hyper.alpha (ρ : Hyper) (G : FinGraph) : ℕ := optimum ρ.opt (ρ.F G) G.alphaOn

/-- The class `𝒢` has clique-bounded `ρ` with the function `f`. -/
def CliqueBounded (ρ : Hyper) (𝒢 : Set FinGraph) (f : ℕ → ℕ) : Prop :=
  ∀ G ∈ 𝒢, ∀ S : Finset G.V, ρ.value (G.ind S) ≤ f (G.ind S).omega

/-- Every class with clique-bounded `ρ` has bounded `α-ρ`. -/
def IsAwesome (ρ : Hyper) : Prop :=
  ∀ 𝒢 : Set FinGraph, (∃ f, CliqueBounded ρ 𝒢 f) → ∃ m, ∀ G ∈ 𝒢, ρ.alpha G ≤ m

/-- Every class with polynomially clique-bounded `ρ` has bounded `α-ρ`. -/
def IsWeaklyAwesome (ρ : Hyper) : Prop :=
  ∀ 𝒢 : Set FinGraph, (∃ P : Polynomial ℕ, CliqueBounded ρ 𝒢 fun p => P.eval p) → ∃ m, ∀ G ∈ 𝒢, ρ.alpha G ≤ m

/-- The neighbours of `v` in the subgraph induced by `S`. -/
noncomputable def nb (G : FinGraph) (S : Finset G.V) (v : G.V) : Finset G.V := S.filter fun x => G.graph.Adj v x

/-- The vertices of `S` other than `x` and `y` that are adjacent to exactly one of them. -/
noncomputable def dif (G : FinGraph) (S : Finset G.V) (x y : G.V) : Finset G.V :=
  S.filter fun z => z ≠ x ∧ z ≠ y ∧ ¬ (G.graph.Adj x z ↔ G.graph.Adj y z)

/-- The degeneracy: `max_S min_{v ∈ S} |N_S(v)|` over the non-empty sets `S`. (For the null graph the family is `{{∅}}`.) -/
noncomputable def dgn : Hyper where
  opt := .maxmin
  F G := {H | (∃ S : Finset G.V, S.Nonempty ∧ H = {X | ∃ v ∈ S, X = nb G S v}) ∨ (IsEmpty G.V ∧ H = {∅})}
  nonempty G := by
    rcases isEmpty_or_nonempty G.V with h | h
    · exact ⟨_, Or.inr ⟨h, rfl⟩⟩
    · exact ⟨_, Or.inl ⟨univ, univ_nonempty, rfl⟩⟩
  mem_nonempty := by
    rintro G _ (⟨S, ⟨v, hv⟩, rfl⟩ | ⟨_, rfl⟩)
    · exact ⟨_, v, hv, rfl⟩
    · exact ⟨∅, rfl⟩
  iso := by
    rintro G G' e _ (⟨S, hS, rfl⟩ | ⟨h, rfl⟩)
    · refine Or.inl ⟨S.map e.toEquiv.toEmbedding, hS.map, ?_⟩
      have key : ∀ v, (nb G S v).map e.toEquiv.toEmbedding = nb G' (S.map e.toEquiv.toEmbedding) (e v) := by
        intro v
        ext x
        obtain ⟨x, rfl⟩ := e.surjective x
        have h1 : e x ∈ (nb G S v).map e.toEquiv.toEmbedding ↔ x ∈ nb G S v := mem_map' e.toEquiv.toEmbedding
        have h2 : e x ∈ S.map e.toEquiv.toEmbedding ↔ x ∈ S := mem_map' e.toEquiv.toEmbedding
        rw [h1]
        simp only [nb, mem_filter, h2, e.map_adj_iff]
      ext X
      constructor
      · rintro ⟨_, ⟨v, hv, rfl⟩, rfl⟩
        exact ⟨e v, mem_map_of_mem _ hv, key v⟩
      · rintro ⟨v', hv', rfl⟩
        obtain ⟨v, hv, rfl⟩ := mem_map.1 hv'
        exact ⟨_, ⟨v, hv, rfl⟩, key v⟩
    · exact Or.inr ⟨e.toEquiv.symm.isEmpty, by simp⟩

/-- The symmetric difference: `max_S min_{x ≠ y} |D_S(x,y)|` over the sets `S` with at least two elements. (If the graph has at
most one vertex, the family is `{{∅}}`.) -/
noncomputable def sd : Hyper where
  opt := .maxmin
  F G := {H | (∃ S : Finset G.V, 2 ≤ S.card ∧ H = {X | ∃ x ∈ S, ∃ y ∈ S, x ≠ y ∧ X = dif G S x y}) ∨
    (Fintype.card G.V ≤ 1 ∧ H = {∅})}
  nonempty G := by
    rcases le_or_gt (Fintype.card G.V) 1 with h | h
    · exact ⟨_, Or.inr ⟨h, rfl⟩⟩
    · exact ⟨_, Or.inl ⟨univ, h, rfl⟩⟩
  mem_nonempty := by
    rintro G _ (⟨S, hS, rfl⟩ | ⟨_, rfl⟩)
    · obtain ⟨x, hx, y, hy, hxy⟩ := one_lt_card.1 hS
      exact ⟨_, x, hx, y, hy, hxy, rfl⟩
    · exact ⟨∅, rfl⟩
  iso := by
    rintro G G' e _ (⟨S, hS, rfl⟩ | ⟨h, rfl⟩)
    · refine Or.inl ⟨S.map e.toEquiv.toEmbedding, by rwa [card_map], ?_⟩
      have key : ∀ x y, (dif G S x y).map e.toEquiv.toEmbedding = dif G' (S.map e.toEquiv.toEmbedding) (e x) (e y) := by
        intro x y
        ext z
        obtain ⟨z, rfl⟩ := e.surjective z
        have h1 : e z ∈ (dif G S x y).map e.toEquiv.toEmbedding ↔ z ∈ dif G S x y := mem_map' e.toEquiv.toEmbedding
        have h2 : e z ∈ S.map e.toEquiv.toEmbedding ↔ z ∈ S := mem_map' e.toEquiv.toEmbedding
        rw [h1]
        simp only [dif, mem_filter, h2, e.map_adj_iff, ne_eq, e.injective.eq_iff]
      ext X
      constructor
      · rintro ⟨_, ⟨x, hx, y, hy, hxy, rfl⟩, rfl⟩
        exact ⟨e x, mem_map_of_mem _ hx, e y, mem_map_of_mem _ hy, e.injective.ne hxy, key x y⟩
      · rintro ⟨x', hx', y', hy', hxy, rfl⟩
        obtain ⟨x, hx, rfl⟩ := mem_map.1 hx'
        obtain ⟨y, hy, rfl⟩ := mem_map.1 hy'
        exact ⟨_, ⟨x, hx, y, hy, fun h => hxy (by rw [h]), rfl⟩, key x y⟩
    · exact Or.inr ⟨by rwa [← Fintype.card_congr e.toEquiv], by simp⟩

/-! ## Lemmas on the optimum, cliques and independent sets -/

theorem le_maxmin {V : Type} [Fintype V] {F : Set (Set (Finset V))} {w : Finset V → ℕ} {m : ℕ} {H : Set (Finset V)}
    (hH : H ∈ F) (hne : H.Nonempty) (h : ∀ X ∈ H, m ≤ w X) : m ≤ optimum .maxmin F w := by
  have h1 : m ≤ sInf (w '' H) := le_csInf (hne.image w) (by rintro _ ⟨X, hX, rfl⟩; exact h X hX)
  exact h1.trans (le_csSup (Set.toFinite ((fun H => sInf (w '' H)) '' F)).bddAbove (Set.mem_image_of_mem _ hH))

theorem maxmin_le {V : Type} {F : Set (Set (Finset V))} {w : Finset V → ℕ} {m : ℕ} (hF : F.Nonempty)
    (h : ∀ H ∈ F, ∃ X ∈ H, w X ≤ m) : optimum .maxmin F w ≤ m := by
  refine csSup_le (hF.image _) ?_
  rintro _ ⟨H, hH, rfl⟩
  obtain ⟨X, hX, hw⟩ := h H hH
  exact (Nat.sInf_le (Set.mem_image_of_mem w hX)).trans hw

theorem le_minmax {V : Type} [Fintype V] {H : Set (Finset V)} {w : Finset V → ℕ} {X : Finset V} (hX : X ∈ H) :
    w X ≤ optimum .minmax {H} w := by
  simp only [optimum, Set.image_singleton, csInf_singleton]
  exact le_csSup (Set.toFinite _).bddAbove ⟨X, hX, rfl⟩

theorem minmax_le {V : Type} {H : Set (Finset V)} {w : Finset V → ℕ} {m : ℕ} (hH : H.Nonempty) (h : ∀ X ∈ H, w X ≤ m) :
    optimum .minmax {H} w ≤ m := by
  simp only [optimum, Set.image_singleton, csInf_singleton]
  exact csSup_le (hH.image w) (by rintro _ ⟨X, hX, rfl⟩; exact h X hX)

namespace FinGraph

variable {G : FinGraph}

/-- The inclusion of an induced subgraph. -/
def incl (G : FinGraph) (X : Finset G.V) : (G.ind X).V ↪ G.V := Function.Embedding.subtype _

theorem incl_mem {X : Finset G.V} (x : (G.ind X).V) : G.incl X x ∈ X := x.2

theorem exists_incl {X : Finset G.V} {v : G.V} (h : v ∈ X) : ∃ x, G.incl X x = v := ⟨⟨v, h⟩, rfl⟩

theorem ind_adj {X : Finset G.V} (x y : (G.ind X).V) :
    (G.ind X).graph.Adj x y ↔ G.graph.Adj (G.incl X x) (G.incl X y) := Iff.rfl

theorem map_incl_subset {X : Finset G.V} (I : Finset (G.ind X).V) : I.map (G.incl X) ⊆ X := by
  intro v hv
  obtain ⟨x, -, rfl⟩ := mem_map.1 hv
  exact incl_mem x

/-- A subset of `X` as a set of vertices of the induced subgraph. -/
theorem exists_map_eq {X I : Finset G.V} (h : I ⊆ X) : ∃ J : Finset (G.ind X).V, J.map (G.incl X) = I := by
  refine ⟨univ.filter fun x => G.incl X x ∈ I, ?_⟩
  ext v
  constructor
  · intro hv
    obtain ⟨x, hx, rfl⟩ := mem_map.1 hv
    exact (mem_filter.1 hx).2
  · intro hv
    obtain ⟨x, rfl⟩ := exists_incl (h hv)
    exact mem_map_of_mem _ (mem_filter.2 ⟨mem_univ x, hv⟩)

theorem card_le_alphaOn {X I : Finset G.V} (hIX : I ⊆ X) (hI : ∀ x ∈ I, ∀ y ∈ I, x ≠ y → ¬ G.graph.Adj x y) :
    I.card ≤ G.alphaOn X := by
  obtain ⟨J, rfl⟩ := exists_map_eq hIX
  rw [card_map]
  have h : (G.ind X).graph.IsIndepSet (J : Set (G.ind X).V) := fun x hx y hy hxy =>
    hI _ (mem_map_of_mem _ hx) _ (mem_map_of_mem _ hy) ((G.incl X).injective.ne hxy)
  exact SimpleGraph.IsIndepSet.card_le_indepNum h

theorem exists_indep (X : Finset G.V) :
    ∃ I ⊆ X, (∀ x ∈ I, ∀ y ∈ I, x ≠ y → ¬ G.graph.Adj x y) ∧ I.card = G.alphaOn X := by
  obtain ⟨I, hI⟩ := (G.ind X).graph.exists_isNIndepSet_indepNum
  refine ⟨I.map (G.incl X), map_incl_subset I, ?_, (card_map _).trans hI.card_eq⟩
  intro x hx y hy hxy
  obtain ⟨x', hx', rfl⟩ := mem_map.1 hx
  obtain ⟨y', hy', rfl⟩ := mem_map.1 hy
  exact hI.isIndepSet hx' hy' fun h => hxy (by rw [h])

theorem card_le_omega {X K : Finset G.V} (hKX : K ⊆ X) (hK : ∀ x ∈ K, ∀ y ∈ K, x ≠ y → G.graph.Adj x y) :
    K.card ≤ (G.ind X).omega := by
  obtain ⟨J, rfl⟩ := exists_map_eq hKX
  rw [card_map]
  have h : (G.ind X).graph.IsClique (J : Set (G.ind X).V) := fun x hx y hy hxy =>
    hK _ (mem_map_of_mem _ hx) _ (mem_map_of_mem _ hy) ((G.incl X).injective.ne hxy)
  exact SimpleGraph.IsClique.card_le_cliqueNum (tc := h)

theorem exists_clique (X : Finset G.V) :
    ∃ K ⊆ X, (∀ x ∈ K, ∀ y ∈ K, x ≠ y → G.graph.Adj x y) ∧ K.card = (G.ind X).omega := by
  obtain ⟨I, hI⟩ := (G.ind X).graph.exists_isNClique_cliqueNum
  refine ⟨I.map (G.incl X), map_incl_subset I, ?_, (card_map _).trans hI.card_eq⟩
  intro x hx y hy hxy
  obtain ⟨x', hx', rfl⟩ := mem_map.1 hx
  obtain ⟨y', hy', rfl⟩ := mem_map.1 hy
  exact hI.isClique hx' hy' fun h => hxy (by rw [h])

/-- The clique number of an induced subgraph is at most that of the graph. -/
theorem omega_ind_le (X : Finset G.V) : (G.ind X).omega ≤ G.omega := by
  obtain ⟨K, _, hK, hc⟩ := exists_clique X
  rw [← hc]
  have h : G.graph.IsClique (K : Set G.V) := fun x hx y hy hxy => hK x hx y hy hxy
  exact SimpleGraph.IsClique.card_le_cliqueNum (tc := h)

end FinGraph

/-! ## A `k`-regular graph of large girth

The vertices are the permutations of a finite set of words, and `x` is joined to `x * s i` for each letter `i`. -/

/-- The words of length at most `L` over `k` letters without two equal consecutive letters. -/
abbrev Word (k L : ℕ) := {w : List (Fin k) // w.length ≤ L ∧ w.IsChain (· ≠ ·)}

instance (k L : ℕ) : Finite (Word k L) := by
  have : Finite {w : List (Fin k) // w.length ≤ L} := List.finite_length_le (Fin k) L
  exact Finite.of_injective (fun w : Word k L => (⟨w.1, w.2.1⟩ : {w : List (Fin k) // w.length ≤ L}))
    fun a b h => Subtype.ext (congrArg (fun z : {w : List (Fin k) // w.length ≤ L} => z.1) h)

/-- Delete the first letter if it is `i`, and otherwise put `i` in front if the word is short enough. -/
def act {k : ℕ} (L : ℕ) (i : Fin k) : List (Fin k) → List (Fin k)
  | [] => if 0 < L then [i] else []
  | j :: w => if j = i then w else if (j :: w).length < L then i :: j :: w else j :: w

theorem act_valid {k L : ℕ} (i : Fin k) (w : List (Fin k)) (h : w.length ≤ L ∧ w.IsChain (· ≠ ·)) :
    (act L i w).length ≤ L ∧ (act L i w).IsChain (· ≠ ·) := by
  obtain ⟨h1, h2⟩ := h
  rcases w with _ | ⟨j, w⟩
  · by_cases h : 0 < L
    · rw [act, if_pos h]; exact ⟨h, by simp⟩
    · rw [act, if_neg h]; exact ⟨h1, h2⟩
  · by_cases h : j = i
    · rw [act, if_pos h]; exact ⟨(Nat.le_succ _).trans h1, h2.tail⟩
    · by_cases h' : (j :: w).length < L
      · rw [act, if_neg h, if_pos h']; exact ⟨h', List.isChain_cons_cons.2 ⟨Ne.symm h, h2⟩⟩
      · rw [act, if_neg h, if_neg h']; exact ⟨h1, h2⟩

theorem act_act {k L : ℕ} (i : Fin k) (w : List (Fin k)) (h : w.length ≤ L ∧ w.IsChain (· ≠ ·)) :
    act L i (act L i w) = w := by
  obtain ⟨h1, h2⟩ := h
  rcases w with _ | ⟨j, w⟩
  · by_cases h : 0 < L <;> simp [act, h]
  · by_cases h : j = i
    · subst h
      rw [act, if_pos rfl]
      rcases w with _ | ⟨l, w⟩
      · simp only [List.length_cons, List.length_nil] at h1
        rw [act, if_pos (by omega)]
      · have hjl := (List.isChain_cons_cons.1 h2).1
        rw [act, if_neg hjl.symm, if_pos]
        simp only [List.length_cons] at h1 ⊢; omega
    · by_cases h' : (j :: w).length < L
      · rw [act, if_neg h, if_pos h', act, if_pos rfl]
      · rw [act, if_neg h, if_neg h', act, if_neg h, if_neg h']

/-- The involution that belongs to the letter `i`. -/
def s {k L : ℕ} (i : Fin k) : Equiv.Perm (Word k L) :=
  Function.Involutive.toPerm (fun w => ⟨act L i w.1, act_valid i w.1 w.2⟩) fun w => Subtype.ext (act_act i w.1 w.2)

theorem s_mul_self {k L : ℕ} (i : Fin k) : (s i : Equiv.Perm (Word k L)) * s i = 1 := by
  ext1 w
  exact Subtype.ext (act_act i w.1 w.2)

theorem mul_s_s {k L : ℕ} (x : Equiv.Perm (Word k L)) (i : Fin k) : x * s i * s i = x := by
  rw [mul_assoc, s_mul_self, mul_one]

/-- The product of the involutions of a word maps the empty word to this word. -/
theorem prod_apply {k L : ℕ} : ∀ (w : List (Fin k)), w.length ≤ L → w.IsChain (· ≠ ·) →
    ((w.map (s (L := L))).prod ⟨[], Nat.zero_le _, List.isChain_nil⟩).1 = w := by
  intro w
  induction w with
  | nil => intros; rfl
  | cons i w ih =>
    intro h1 h2
    have := ih ((Nat.le_succ _).trans h1) h2.tail
    rw [List.map_cons, List.prod_cons, Equiv.Perm.mul_apply]
    change act L i _ = _
    rw [this]
    rcases w with _ | ⟨j, w⟩
    · rw [act, if_pos (lt_of_lt_of_le (Nat.succ_pos _) h1)]
    · rw [act, if_neg (List.isChain_cons_cons.1 h2).1.symm, if_pos (by simpa using h1)]

theorem prod_ne_one {k L : ℕ} {w : List (Fin k)} (hne : w ≠ []) (h1 : w.length ≤ L) (h2 : w.IsChain (· ≠ ·)) :
    (w.map (s (L := L))).prod ≠ 1 := by
  intro h
  have := prod_apply w h1 h2
  rw [h] at this
  exact hne this.symm

section

variable {k L : ℕ} (hL : 4 ≤ L)
include hL

theorem s_ne_one (i : Fin k) : (s i : Equiv.Perm (Word k L)) ≠ 1 := by
  have := prod_ne_one (L := L) (w := [i]) (by simp) (by simp; omega) (by simp)
  simpa using this

theorem s_injective : Function.Injective (s : Fin k → Equiv.Perm (Word k L)) := by
  intro i j h
  by_contra hij
  have := prod_ne_one (L := L) (w := [i, j]) (by simp) (by simp; omega) (by simp [hij])
  apply this
  simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]
  rw [h, s_mul_self]

/-- There are no triangles. -/
theorem s_three (i j l : Fin k) : (s i * s j * s l : Equiv.Perm (Word k L)) ≠ 1 := by
  by_cases hij : i = j
  · subst hij; rw [s_mul_self, one_mul]; exact s_ne_one hL l
  by_cases hjl : j = l
  · subst hjl; rw [mul_s_s]; exact s_ne_one hL i
  have := prod_ne_one (L := L) (w := [i, j, l]) (by simp) (by simp; omega) (by simp [hij, hjl])
  simpa [mul_assoc] using this

/-- There are no cycles of length four. -/
theorem s_four {i j i' j' : Fin k} (h : (s i * s j : Equiv.Perm (Word k L)) = s i' * s j') (hij : i ≠ j) : i = i' := by
  by_contra hi
  by_cases hij' : i' = j'
  · subst hij'
    rw [s_mul_self] at h
    exact hij (s_injective hL (by rw [← mul_s_s (s i) j, h, one_mul]))
  have := prod_ne_one (L := L) (w := [j', i', i, j]) (by simp) (by simpa using hL)
    (by simp [Ne.symm hij', Ne.symm hi, hij])
  apply this
  simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]
  rw [h, ← mul_assoc (s i'), s_mul_self, one_mul, s_mul_self]

omit hL in
/-- A set of at most `L` vertices has a vertex with at most one neighbour in the set. -/
theorem exists_leaf {S : Finset (Equiv.Perm (Word k L))} (hS : S.Nonempty) (hSL : S.card ≤ L) :
    ∃ v ∈ S, ∀ i j, v * s i ∈ S → v * s j ∈ S → i = j := by
  by_contra hn
  push Not at hn
  have hstep : ∀ p : {v // v ∈ S} × Fin k, ∃ q : {v // v ∈ S} × Fin k, q.2 ≠ p.2 ∧ q.1.1 = p.1.1 * s q.2 := by
    rintro ⟨⟨v, hv⟩, l⟩
    obtain ⟨i, j, hi, hj, hij⟩ := hn v hv
    by_cases h : i = l
    · exact ⟨⟨⟨_, hj⟩, j⟩, fun h' => hij (h.trans h'.symm), rfl⟩
    · exact ⟨⟨⟨_, hi⟩, i⟩, h, rfl⟩
  choose nxt h1 h2 using hstep
  obtain ⟨v₀, hv₀⟩ := hS
  obtain ⟨i₀, -⟩ := hn v₀ hv₀
  let st : ℕ → {v // v ∈ S} × Fin k := fun n => nxt^[n] ⟨⟨v₀, hv₀⟩, i₀⟩
  have hst : ∀ n, st (n + 1) = nxt (st n) := fun n => Function.iterate_succ_apply' nxt n _
  have hword : ∀ d m, ∃ w : List (Fin k), w.length = d ∧ w.IsChain (· ≠ ·) ∧ (∀ x ∈ w.head?, x = (st (m + 1)).2) ∧
      (st (m + d)).1.1 = (st m).1.1 * (w.map s).prod := by
    intro d
    induction d with
    | zero => intro m; exact ⟨[], rfl, List.isChain_nil, by simp, by simp⟩
    | succ d ih =>
      intro m
      obtain ⟨w, hw1, hw2, hw3, hw4⟩ := ih (m + 1)
      refine ⟨(st (m + 1)).2 :: w, by simp [hw1], ?_, by simp, ?_⟩
      · rcases w with _ | ⟨j, w⟩
        · simp
        · refine List.isChain_cons_cons.2 ⟨?_, hw2⟩
          rw [hw3 j (by simp), hst (m + 1)]
          exact (h1 _).symm
      · rw [List.map_cons, List.prod_cons, ← mul_assoc, show m + (d + 1) = m + 1 + d by omega, hw4]
        congr 1
        rw [hst m]; exact h2 _
  obtain ⟨a, b, hab, he⟩ := Fintype.exists_ne_map_eq_of_card_lt (fun n : Fin (L + 1) => (st n).1)
    (by rw [Fintype.card_coe, Fintype.card_fin]; omega)
  have key : ∀ a b : Fin (L + 1), a < b → (st a).1 = (st b).1 → False := by
    intro a b hab he
    obtain ⟨w, hw1, hw2, -, hw4⟩ := hword (b.1 - a.1) a.1
    have hlt : a.1 < b.1 := hab
    rw [show a.1 + (b.1 - a.1) = b.1 by omega, ← he] at hw4
    exact prod_ne_one (L := L) (by rintro rfl; simp at hw1; omega) (by omega) hw2 (left_eq_mul.1 hw4)
  rcases lt_or_gt_of_ne hab with h | h
  · exact key a b h he
  · exact key b a h he.symm

/-! ## The colouring -/

/-- Colours for the vertices such that vertices at distance one or two have different colours. -/
theorem exists_colouring : ∃ c : Equiv.Perm (Word k L) → Fin (k * k + 1),
    (∀ x i, c (x * s i) ≠ c x) ∧ ∀ x i j, i ≠ j → c (x * s i) ≠ c (x * s j) := by
  have : Fintype (Word k L) := Fintype.ofFinite _
  let g : Fin k × Fin k → Equiv.Perm (Word k L) := fun p => if p.1 = p.2 then s p.1 else s p.1 * s p.2
  have hginv : ∀ p x y, y = x * g p → ∃ p', x = y * g p' := by
    rintro ⟨i, j⟩ x y rfl
    by_cases h : i = j
    · subst h; exact ⟨(i, i), by simp [g, mul_s_s]⟩
    · refine ⟨(j, i), ?_⟩
      simp only [g, if_neg h, if_neg (Ne.symm h)]
      rw [← mul_assoc, ← mul_assoc, mul_s_s, mul_s_s]
  have key : ∀ S : Finset (Equiv.Perm (Word k L)), ∃ c : Equiv.Perm (Word k L) → Fin (k * k + 1),
      ∀ x ∈ S, ∀ y ∈ S, x ≠ y → (∃ p, y = x * g p) → c x ≠ c y := by
    intro S
    induction S using Finset.induction_on with
    | empty => exact ⟨fun _ => 0, by simp⟩
    | insert a S ha ih =>
      obtain ⟨c, hc⟩ := ih
      have hcard : (univ.image fun p => c (a * g p)).card < (univ : Finset (Fin (k * k + 1))).card := by
        refine lt_of_le_of_lt card_image_le ?_
        simp
      obtain ⟨z, -, hz⟩ := exists_mem_notMem_of_card_lt_card hcard
      have hz' : ∀ p, c (a * g p) ≠ z := fun p h => hz (mem_image.2 ⟨p, mem_univ p, h⟩)
      refine ⟨Function.update c a z, ?_⟩
      intro x hx y hy hxy hp
      rcases mem_insert.1 hx with rfl | hx' <;> rcases mem_insert.1 hy with rfl | hy'
      · exact (hxy rfl).elim
      · rw [Function.update_self, Function.update_of_ne hxy.symm]
        obtain ⟨p, rfl⟩ := hp
        exact (hz' p).symm
      · rw [Function.update_self, Function.update_of_ne hxy]
        obtain ⟨p, hp⟩ := hp
        obtain ⟨p', rfl⟩ := hginv p _ _ hp
        exact hz' p'
      · rw [Function.update_of_ne (show x ≠ a from fun h => ha (h ▸ hx')),
          Function.update_of_ne (show y ≠ a from fun h => ha (h ▸ hy'))]
        exact hc x hx' y hy' hxy hp
  obtain ⟨c, hc⟩ := key univ
  refine ⟨c, fun x i => ?_, fun x i j hij => ?_⟩
  · refine (hc x (mem_univ _) _ (mem_univ _) (fun h => s_ne_one hL i (left_eq_mul.1 h)) ⟨(i, i), by simp [g]⟩).symm
  · refine hc _ (mem_univ _) _ (mem_univ _) (fun h => hij (s_injective hL (mul_left_cancel h))) ⟨(i, j), ?_⟩
    simp only [g, if_neg hij]
    rw [← mul_assoc, mul_s_s]

end

/-! ## The graph `G_k` -/

/-- For a set `V`, neighbours `n x i` for `i = 1, …, k` and colours `c`: `x` is joined to its neighbours and to the other
vertices of its colour. -/
def Gk {V C : Type} [Fintype V] {k : ℕ} (n : V → Fin k → V) (hn : ∀ x i, n (n x i) i = x) (c : V → C) : FinGraph where
  V := V
  graph :=
    { Adj := fun x y => x ≠ y ∧ ((∃ i, y = n x i) ∨ c x = c y)
      symm := ⟨by
        rintro x y ⟨h, ⟨i, rfl⟩ | h'⟩
        · exact ⟨h.symm, Or.inl ⟨i, (hn x i).symm⟩⟩
        · exact ⟨h.symm, Or.inr h'.symm⟩⟩
      loopless := ⟨fun x h => h.1 rfl⟩ }

/-- The proof of Theorem 1 from the properties of the regular graph and of the colouring. -/
theorem bounds {V C : Type} [Fintype V] [Nonempty V] [Fintype C] {k : ℕ} (n : V → Fin k → V) (hn : ∀ x i, n (n x i) i = x)
    (c : V → C) (hne : ∀ x i, n x i ≠ x) (hinj : ∀ x, Function.Injective (n x))
    (htri : ∀ x i j l, n x j ≠ n (n x i) l)
    (hsq : ∀ x y i j l l', x ≠ y → n x i = n y l → n x j = n y l' → i = j)
    (hleaf : ∀ S : Finset V, S.Nonempty → S.card ≤ Fintype.card C * k → ∃ v ∈ S, ∀ i j, n v i ∈ S → n v j ∈ S → i = j)
    (hc : ∀ x i j, i ≠ j → c (n x i) ≠ c (n x j)) :
    k ≤ dgn.alpha (Gk n hn c) ∧ k - 2 ≤ sd.alpha (Gk n hn c) ∧ ∀ S : Finset (Gk n hn c).V,
      dgn.value ((Gk n hn c).ind S) ≤ 2 * ((Gk n hn c).ind S).omega ∧
      sd.value ((Gk n hn c).ind S) ≤ 4 * ((Gk n hn c).ind S).omega := by
  let G := Gk n hn c
  -- two neighbours of `x` are not adjacent
  have hA : ∀ x i j, i ≠ j → ¬ G.graph.Adj (n x i) (n x j) := by
    rintro x i j hij ⟨-, ⟨l, hl⟩ | h⟩
    · exact htri x i j l hl
    · exact hc x i j hij h
  have hind : ∀ (x : V) (J : Finset (Fin k)), ∀ a ∈ J.image (n x), ∀ b ∈ J.image (n x), a ≠ b → ¬ G.graph.Adj a b := by
    intro x J a ha b hb hab
    obtain ⟨i, -, rfl⟩ := mem_image.1 ha
    obtain ⟨j, -, rfl⟩ := mem_image.1 hb
    exact hA x i j fun h => hab (by rw [h])
  -- the upper bound for the degree
  have hdeg : ∀ (S : Finset V) (p : ℕ), S.Nonempty → (∀ K ⊆ S, (∀ x ∈ K, ∀ y ∈ K, x ≠ y → G.graph.Adj x y) → K.card ≤ p) →
      ∃ v ∈ S, (nb G S v).card ≤ 2 * p := by
    intro S p hS hp
    have hcol : ∀ z, (S.filter fun x => c x = z).card ≤ p := fun z => hp _ (filter_subset _ _) fun x hx y hy hxy =>
      ⟨hxy, Or.inr ((mem_filter.1 hx).2.trans (mem_filter.1 hy).2.symm)⟩
    have hnb : ∀ v ∈ S, ∀ q, ((univ : Finset (Fin k)).filter fun i => n v i ∈ S).card ≤ q →
        (nb G S v).card + 1 ≤ p + q := by
      intro v hv q hq
      obtain ⟨A, hA⟩ : ∃ A : Finset V, A = (S.filter fun x => c x = c v).erase v := ⟨_, rfl⟩
      obtain ⟨B, hB⟩ : ∃ B : Finset V, B = ((univ : Finset (Fin k)).filter fun i => n v i ∈ S).image (n v) := ⟨_, rfl⟩
      have hsub : (nb G S v : Finset V) ⊆ A ∪ B := by
        intro x hx
        rw [hA, hB]
        obtain ⟨hxS, hne, ⟨i, rfl⟩ | h⟩ := mem_filter.1 hx
        · exact mem_union_right _ (mem_image.2 ⟨i, mem_filter.2 ⟨mem_univ i, hxS⟩, rfl⟩)
        · exact mem_union_left _ (mem_erase.2 ⟨hne.symm, mem_filter.2 ⟨hxS, h.symm⟩⟩)
      have h1 : (nb G S v).card ≤ A.card + B.card := (card_le_card hsub).trans (card_union_le _ _)
      have h2 : A.card + 1 ≤ p := by
        have hvA : v ∈ S.filter fun x => c x = c v := mem_filter.2 ⟨hv, rfl⟩
        rw [hA]
        exact (card_erase_add_one hvA).trans_le (hcol (c v))
      have h3 : B.card ≤ q := by
        rw [hB]
        exact card_image_le.trans hq
      omega
    by_cases hpk : p ≤ k
    · have hcard : S.card ≤ Fintype.card C * k := by
        calc S.card = ∑ z : C, (S.filter fun x => c x = z).card :=
              card_eq_sum_card_fiberwise fun _ _ => mem_coe.2 (mem_univ _)
          _ ≤ ∑ _z : C, p := sum_le_sum fun z _ => hcol z
          _ = Fintype.card C * p := by rw [sum_const, card_univ, smul_eq_mul]
          _ ≤ Fintype.card C * k := Nat.mul_le_mul_left _ hpk
      obtain ⟨v, hv, hl⟩ := hleaf S hS hcard
      have h1 := hnb v hv 1 (card_le_one.2 fun i hi j hj => hl i j (mem_filter.1 hi).2 (mem_filter.1 hj).2)
      exact ⟨v, hv, by omega⟩
    · obtain ⟨v, hv⟩ := hS
      have h1 := hnb v hv k ((card_filter_le _ _).trans (by simp))
      exact ⟨v, hv, by omega⟩
  -- the same for the subsets of an induced subgraph
  have hdeg' : ∀ (S : Finset G.V) (T : Finset (G.ind S).V), T.Nonempty →
      ∃ v ∈ T, (nb (G.ind S) T v).card ≤ 2 * (G.ind S).omega := by
    intro S T hT
    obtain ⟨v, hv, hle⟩ := hdeg (T.map (G.incl S)) (G.ind S).omega hT.map fun K hK hcl =>
      FinGraph.card_le_omega (G := G) (hK.trans (FinGraph.map_incl_subset T)) hcl
    obtain ⟨v, hvT, rfl⟩ := mem_map.1 hv
    refine ⟨v, hvT, le_trans (le_of_eq ?_) hle⟩
    rw [← card_map (G.incl S)]
    congr 1
    ext x
    constructor
    · intro hx
      obtain ⟨y, hy, rfl⟩ := mem_map.1 hx
      exact mem_filter.2 ⟨mem_map_of_mem _ (mem_filter.1 hy).1, (mem_filter.1 hy).2⟩
    · intro hx
      obtain ⟨hx, hvx⟩ := mem_filter.1 hx
      obtain ⟨y, hy, rfl⟩ := mem_map.1 hx
      exact mem_map_of_mem _ (mem_filter.2 ⟨hy, hvx⟩)
  obtain ⟨x₀⟩ := ‹Nonempty V›
  refine ⟨?_, ?_, fun S => ⟨?_, ?_⟩⟩
  · -- the independence variant of the degeneracy
    refine le_maxmin (H := {X | ∃ v ∈ (univ : Finset G.V), X = nb G univ v})
      (Or.inl ⟨univ, ⟨x₀, mem_univ _⟩, rfl⟩) ⟨_, x₀, mem_univ _, rfl⟩ ?_
    rintro _ ⟨v, -, rfl⟩
    have h1 : ((univ : Finset (Fin k)).image (n v)).card = k := by rw [card_image_of_injective _ (hinj v)]; simp
    refine h1.symm.le.trans (FinGraph.card_le_alphaOn (G := G) ?_ (hind v univ))
    intro a ha
    obtain ⟨i, -, rfl⟩ := mem_image.1 ha
    exact mem_filter.2 ⟨mem_univ _, (hne v i).symm, Or.inl ⟨i, rfl⟩⟩
  · -- the independence variant of the symmetric difference
    rcases Nat.lt_or_ge k 3 with hk | hk
    · omega
    have htwo : 2 ≤ (univ : Finset G.V).card :=
      one_lt_card.2 ⟨x₀, mem_univ _, n x₀ ⟨0, by omega⟩, mem_univ _, (hne x₀ _).symm⟩
    refine le_maxmin (H := {X | ∃ x ∈ (univ : Finset G.V), ∃ y ∈ (univ : Finset G.V), x ≠ y ∧ X = dif G univ x y})
      (Or.inl ⟨univ, htwo, rfl⟩) ?_ ?_
    · obtain ⟨x, hx, y, hy, hxy⟩ := one_lt_card.1 htwo
      exact ⟨_, x, hx, y, hy, hxy, rfl⟩
    rintro _ ⟨x, -, y, -, hxy, rfl⟩
    -- all `j` outside of a set `B` of at most two elements give elements of `D(x,y)`
    obtain ⟨B, hB, hBj⟩ : ∃ B : Finset (Fin k), B.card ≤ 2 ∧ ∀ j ∉ B, n x j ≠ y ∧ ¬ G.graph.Adj y (n x j) := by
      by_cases hq : ∃ i, y = n x i
      · obtain ⟨i, rfl⟩ := hq
        refine ⟨{i}, by simp, fun j hj => ?_⟩
        have hji : j ≠ i := fun h => hj (mem_singleton.2 h)
        exact ⟨fun h => hji (hinj x h), hA x i j hji.symm⟩
      · push Not at hq
        refine ⟨(univ.filter fun j => ∃ l, n x j = n y l) ∪ univ.filter fun j => c (n x j) = c y, ?_, ?_⟩
        · refine (card_union_le _ _).trans (Nat.add_le_add ?_ ?_ : _ ≤ 1 + 1)
          · refine card_le_one.2 fun i hi j hj => ?_
            obtain ⟨l, hl⟩ := (mem_filter.1 hi).2
            obtain ⟨l', hl'⟩ := (mem_filter.1 hj).2
            exact hsq x y i j l l' hxy hl hl'
          · refine card_le_one.2 fun i hi j hj => ?_
            by_contra hij
            exact hc x i j hij ((mem_filter.1 hi).2.trans (mem_filter.1 hj).2.symm)
        · intro j hj
          simp only [mem_union, mem_filter, mem_univ, true_and, not_or] at hj
          refine ⟨fun h => hq j h.symm, ?_⟩
          rintro ⟨-, h | h⟩
          · exact hj.1 h
          · exact hj.2 h.symm
    have h1 : k - 2 ≤ ((univ \ B).image (n x)).card := by
      rw [card_image_of_injective _ (hinj x), card_univ_sdiff, Fintype.card_fin]; omega
    refine h1.trans (FinGraph.card_le_alphaOn (G := G) ?_ (hind x _))
    intro a ha
    obtain ⟨j, hj, rfl⟩ := mem_image.1 ha
    obtain ⟨h1, h2⟩ := hBj j (mem_sdiff.1 hj).2
    exact mem_filter.2 ⟨mem_univ _, hne x j, h1, fun h => h2 (h.1 ⟨(hne x j).symm, Or.inl ⟨j, rfl⟩⟩)⟩
  · -- the degeneracy
    refine maxmin_le (dgn.nonempty _) ?_
    rintro _ (⟨T, hT, rfl⟩ | ⟨_, rfl⟩)
    · obtain ⟨v, hv, h⟩ := hdeg' S T hT
      exact ⟨_, ⟨v, hv, rfl⟩, h⟩
    · exact ⟨∅, rfl, by simp⟩
  · -- the symmetric difference
    refine maxmin_le (sd.nonempty _) ?_
    rintro _ (⟨T, hT, rfl⟩ | ⟨_, rfl⟩)
    · obtain ⟨x, hx, h1⟩ := hdeg' S T (card_pos.1 (by omega))
      obtain ⟨y, hy, h2⟩ := hdeg' S (T.erase x) (card_pos.1 (by rw [card_erase_of_mem hx]; omega))
      refine ⟨_, ⟨x, hx, y, mem_of_mem_erase hy, (ne_of_mem_erase hy).symm, rfl⟩, ?_⟩
      have hsub : dif (G.ind S) T x y ⊆ nb (G.ind S) T x ∪ nb (G.ind S) (T.erase x) y := by
        intro z hz
        obtain ⟨hzT, hzx, hzy, hz⟩ := mem_filter.1 hz
        by_cases hxz : (G.ind S).graph.Adj x z
        · exact mem_union_left _ (mem_filter.2 ⟨hzT, hxz⟩)
        · refine mem_union_right _ (mem_filter.2 ⟨mem_erase.2 ⟨hzx, hzT⟩, ?_⟩)
          by_contra hyz
          exact hz (iff_of_false hxz hyz)
      have h3 := (card_le_card hsub).trans (card_union_le _ _)
      change (dif (G.ind S) T x y).card ≤ 4 * (G.ind S).omega
      omega
    · exact ⟨∅, rfl, by simp⟩

/-- **Theorem 1.** -/
theorem exists_graph (k : ℕ) : ∃ G : FinGraph, k ≤ dgn.alpha G ∧ k - 2 ≤ sd.alpha G ∧
    ∀ S : Finset G.V, dgn.value (G.ind S) ≤ 2 * (G.ind S).omega ∧ sd.value (G.ind S) ≤ 4 * (G.ind S).omega := by
  obtain ⟨L, hL, hkL⟩ : ∃ L, 4 ≤ L ∧ (k * k + 1) * k ≤ L := ⟨max 4 ((k * k + 1) * k), le_max_left _ _, le_max_right _ _⟩
  obtain ⟨c, -, hc⟩ := exists_colouring (k := k) hL
  have : Fintype (Equiv.Perm (Word k L)) := Fintype.ofFinite _
  refine ⟨_, bounds (fun (x : Equiv.Perm (Word k L)) i => x * s i) mul_s_s c (fun x i h => s_ne_one hL i (mul_eq_left.1 h))
    (fun x i j h => s_injective hL (mul_left_cancel h)) ?_ ?_ ?_ hc⟩
  · intro x i j l h
    rw [mul_assoc] at h
    have h3 := mul_left_cancel h
    exact s_three hL i l j (by rw [← h3, s_mul_self])
  · intro x y i j l l' hxy h h'
    have e1 : y = x * (s i * s l) := by rw [← mul_assoc, h, mul_s_s]
    have e2 : y = x * (s j * s l') := by rw [← mul_assoc, h', mul_s_s]
    refine s_four hL (mul_left_cancel (e1.symm.trans e2)) ?_
    rintro rfl
    rw [s_mul_self, mul_one] at e1
    exact hxy e1.symm
  · intro S hS hcard
    rw [Fintype.card_fin] at hcard
    exact exists_leaf hS (hcard.trans hkL)

/-- **Corollary 2** for the degeneracy. -/
theorem dgn_not_weaklyAwesome : ¬ IsWeaklyAwesome dgn := by
  intro h
  choose G h1 _ h3 using exists_graph
  obtain ⟨m, hm⟩ := h (Set.range G) ⟨Polynomial.C 2 * Polynomial.X, by
    rintro _ ⟨k, rfl⟩ S
    simpa using (h3 k S).1⟩
  have := (h1 (m + 1)).trans (hm _ ⟨m + 1, rfl⟩)
  omega

/-- **Corollary 2** for the symmetric difference. -/
theorem sd_not_weaklyAwesome : ¬ IsWeaklyAwesome sd := by
  intro h
  choose G _ h2 h3 using exists_graph
  obtain ⟨m, hm⟩ := h (Set.range G) ⟨Polynomial.C 4 * Polynomial.X, by
    rintro _ ⟨k, rfl⟩ S
    simpa using (h3 k S).2⟩
  have := (h2 (m + 3)).trans (hm _ ⟨m + 3, rfl⟩)
  omega

theorem IsAwesome.weakly {ρ : Hyper} (h : IsAwesome ρ) : IsWeaklyAwesome ρ := fun 𝒢 ⟨_, hP⟩ => h 𝒢 ⟨_, hP⟩

theorem dgn_not_awesome : ¬ IsAwesome dgn := fun h => dgn_not_weaklyAwesome h.weakly

theorem sd_not_awesome : ¬ IsAwesome sd := fun h => sd_not_weaklyAwesome h.weakly

/-! ## A weakly awesome hyperparameter that is not awesome -/

/-- The sets `X` of vertices with `|X| ≤ 2 ^ ω(G[X])`. -/
def small (G : FinGraph) : Set (Finset G.V) := {X | X.card ≤ 2 ^ (G.ind X).omega}

theorem empty_mem_small (G : FinGraph) : ∅ ∈ small G := by simp [small]

theorem omega_ind_map {G G' : FinGraph} (e : G.graph ≃g G'.graph) (X : Finset G.V) :
    (G.ind X).omega ≤ (G'.ind (X.map e.toEquiv.toEmbedding)).omega := by
  obtain ⟨K, hKX, hK, hc⟩ := FinGraph.exists_clique X
  rw [← hc, ← card_map e.toEquiv.toEmbedding]
  refine FinGraph.card_le_omega (map_subset_map.2 hKX) fun x hx y hy hxy => ?_
  obtain ⟨x', hx', rfl⟩ := mem_map.1 hx
  obtain ⟨y', hy', rfl⟩ := mem_map.1 hy
  exact e.map_adj_iff.2 (hK x' hx' y' hy' fun h => hxy (by rw [h]))

theorem map_mem_small {G G' : FinGraph} (e : G.graph ≃g G'.graph) {X : Finset G.V} (hX : X ∈ small G) :
    X.map e.toEquiv.toEmbedding ∈ small G' := by
  change (X.map _).card ≤ _
  rw [card_map]
  exact le_trans hX (Nat.pow_le_pow_right two_pos (omega_ind_map e X))

/-- The hyperparameter `σ(G) = max {|X| : |X| ≤ 2 ^ ω(G[X])}`. -/
noncomputable def sigma : Hyper where
  opt := .minmax
  F G := {small G}
  nonempty _ := Set.singleton_nonempty _
  mem_nonempty := by rintro G _ rfl; exact ⟨∅, empty_mem_small G⟩
  iso := by
    rintro G G' e _ rfl
    rw [Set.mem_singleton_iff]
    ext Y
    constructor
    · rintro ⟨X, hX, rfl⟩; exact map_mem_small e hX
    · intro hY
      refine ⟨Y.map e.symm.toEquiv.toEmbedding, map_mem_small e.symm hY, ?_⟩
      ext y
      constructor
      · intro h
        obtain ⟨x, hx, rfl⟩ := mem_map.1 h
        obtain ⟨z, hz, rfl⟩ := mem_map.1 hx
        exact (show e (e.symm z) = z from e.apply_symm_apply z).symm ▸ hz
      · intro h
        exact mem_map.2 ⟨e.symm y, mem_map.2 ⟨y, h, rfl⟩, e.apply_symm_apply y⟩

/-- Lemma 3: `σ(G) = min (|V(G)|, 2 ^ ω(G))`. -/
theorem sigma_value (G : FinGraph) : sigma.value G = min (Fintype.card G.V) (2 ^ G.omega) := by
  apply le_antisymm
  · refine minmax_le ⟨∅, empty_mem_small G⟩ fun X hX => le_min (card_le_univ X) (le_trans hX ?_)
    exact Nat.pow_le_pow_right two_pos (FinGraph.omega_ind_le X)
  · obtain ⟨K, hK⟩ := G.graph.exists_isNClique_cliqueNum
    have hKc : K.card = G.omega := hK.card_eq
    have h1 : K.card ≤ min (Fintype.card G.V) (2 ^ G.omega) :=
      le_min (card_le_univ K) (by rw [hKc]; exact Nat.lt_two_pow_self.le)
    obtain ⟨X, hKX, -, hX⟩ := exists_subsuperset_card_eq (subset_univ K) h1 (by rw [card_univ]; exact min_le_left _ _)
    have hmem : X ∈ small G := by
      change X.card ≤ _
      rw [hX]
      refine (min_le_right _ _).trans (Nat.pow_le_pow_right two_pos ?_)
      rw [← hKc]
      exact FinGraph.card_le_omega hKX fun x hx y hy hxy => hK.isClique hx hy hxy
    rw [← hX]
    exact le_minmax (w := Finset.card) hmem

/-- A clique with `t` vertices and `2 ^ t - t` isolated vertices. -/
def cliqueAndPoints (t : ℕ) : FinGraph where
  V := Fin (2 ^ t)
  graph :=
    { Adj := fun x y => x ≠ y ∧ x.1 < t ∧ y.1 < t
      symm := ⟨fun _ _ h => ⟨h.1.symm, h.2.2, h.2.1⟩⟩
      loopless := ⟨fun _ h => h.1 rfl⟩ }

theorem sigma_not_awesome : ¬ IsAwesome sigma := by
  intro h
  obtain ⟨m, hm⟩ := h Set.univ ⟨fun p => 2 ^ p, fun G _ S => by rw [sigma_value]; exact min_le_right _ _⟩
  let t := m + 1
  let G := cliqueAndPoints t
  have ht : t < 2 ^ t := Nat.lt_two_pow_self
  have hlow : (univ.filter fun x : Fin (2 ^ t) => x.1 < t).card = t := by
    rw [Fin.card_filter_val_lt]; exact min_eq_right ht.le
  have hhigh : (univ.filter fun x : Fin (2 ^ t) => ¬ x.1 < t).card = 2 ^ t - t := by
    have := card_filter_add_card_filter_not (s := (univ : Finset (Fin (2 ^ t)))) fun x => x.1 < t
    rw [hlow, card_univ, Fintype.card_fin] at this
    omega
  have hmem : (univ : Finset G.V) ∈ small G := by
    change (univ : Finset G.V).card ≤ _
    have h1 : t ≤ (G.ind univ).omega := by
      conv_lhs => rw [← hlow]
      exact FinGraph.card_le_omega (G := G) (subset_univ _) fun x hx y hy hxy =>
        ⟨hxy, (mem_filter.1 hx).2, (mem_filter.1 hy).2⟩
    refine le_trans (le_of_eq ?_) (Nat.pow_le_pow_right two_pos h1)
    exact Fintype.card_fin _
  have h2 : 2 ^ t - t ≤ G.alphaOn univ := by
    rw [← hhigh]
    exact FinGraph.card_le_alphaOn (G := G) (subset_univ _) fun x hx y _ _ hxy => (mem_filter.1 hx).2 hxy.2.1
  have h3 : G.alphaOn univ ≤ sigma.alpha G := le_minmax (w := G.alphaOn) hmem
  have h4 := hm G trivial
  have h5 : m < 2 ^ m := Nat.lt_two_pow_self
  have h6 : 2 ^ t = 2 * 2 ^ m := by rw [show t = m + 1 from rfl, pow_succ, mul_comm]
  omega

/-- A polynomial grows more slowly than `2 ^ n`. -/
theorem poly_lt (P : Polynomial ℕ) : ∃ N, ∀ n, N ≤ n → P.eval n < 2 ^ n := by
  have h : Filter.Tendsto (fun n : ℕ => ((P.eval n : ℕ) : ℝ) / 2 ^ n) Filter.atTop (nhds 0) := by
    induction P using Polynomial.induction_on' with
    | add p q hp hq =>
      have := hp.add hq
      rw [add_zero] at this
      refine this.congr fun n => ?_
      rw [Polynomial.eval_add]; push_cast; ring
    | monomial d a =>
      have := (tendsto_pow_const_div_const_pow_of_one_lt d (one_lt_two : (1 : ℝ) < 2)).const_mul (a : ℝ)
      rw [mul_zero] at this
      refine this.congr fun n => ?_
      rw [Polynomial.eval_monomial]; push_cast; ring
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.1 (h.eventually (gt_mem_nhds (zero_lt_one' ℝ)))
  refine ⟨N, fun n hn => ?_⟩
  have := hN n hn
  rw [div_lt_one (by positivity)] at this
  exact_mod_cast this

theorem poly_mono (P : Polynomial ℕ) : Monotone fun n => P.eval n := by
  intro m n h
  simp only [Polynomial.eval_eq_sum_range]
  exact sum_le_sum fun i _ => Nat.mul_le_mul_left _ (Nat.pow_le_pow_left h i)

theorem sigma_weaklyAwesome : IsWeaklyAwesome sigma := by
  rintro 𝒢 ⟨P, hP⟩
  obtain ⟨N, hN⟩ := poly_lt (4 * P)
  refine ⟨2 ^ N, fun G hG => minmax_le ⟨∅, empty_mem_small G⟩ fun X hX => ?_⟩
  by_contra hlt
  push Not at hlt
  obtain ⟨I, hIX, hI, hIc⟩ := FinGraph.exists_indep X
  obtain ⟨K, hKX, hK, hKc⟩ := FinGraph.exists_clique X
  set a := G.alphaOn X with ha
  -- `2 ^ (t - 1) < a ≤ 2 ^ t`
  let t := Nat.clog 2 a
  have hat : a ≤ 2 ^ t := Nat.le_pow_clog one_lt_two a
  have hNt : N < t := (Nat.lt_clog_iff_pow_lt one_lt_two).2 hlt
  have hta : 2 ^ (t - 1) < a := (Nat.lt_clog_iff_pow_lt one_lt_two).1 (by omega)
  have htK : t ≤ K.card := by
    rw [hKc]
    refine Nat.clog_le_of_le_pow ?_
    rw [← hIc]
    exact (card_le_card hIX).trans hX
  obtain ⟨K', hK'K, hK'c⟩ := exists_subset_card_eq htK
  let S := K' ∪ I
  have h1 : t ≤ (G.ind S).omega := by
    rw [← hK'c]
    exact FinGraph.card_le_omega subset_union_left fun x hx y hy hxy => hK x (hK'K hx) y (hK'K hy) hxy
  have h2 : (G.ind S).omega ≤ t + 1 := by
    obtain ⟨C, hCS, hC, hCc⟩ := FinGraph.exists_clique S
    rw [← hCc]
    have hsub : C ⊆ K' ∪ (C ∩ I) := by
      intro x hx
      rcases mem_union.1 (hCS hx) with h | h
      · exact mem_union_left _ h
      · exact mem_union_right _ (mem_inter.2 ⟨hx, h⟩)
    have hone : (C ∩ I).card ≤ 1 := by
      refine card_le_one.2 fun x hx y hy => ?_
      by_contra hxy
      exact hI x (mem_inter.1 hx).2 y (mem_inter.1 hy).2 hxy (hC x (mem_inter.1 hx).1 y (mem_inter.1 hy).1 hxy)
    have := (card_le_card hsub).trans (card_union_le _ _)
    omega
  have h3 : a ≤ sigma.value (G.ind S) := by
    rw [sigma_value]
    refine le_min ?_ (hat.trans (Nat.pow_le_pow_right two_pos h1))
    change a ≤ Fintype.card {x // x ∈ S}
    rw [Fintype.card_coe, ← hIc]
    exact card_le_card subset_union_right
  have h4 := (h3.trans (hP G hG S)).trans (poly_mono P h2)
  have h5 := hN (t + 1) (by omega)
  have h6 : 2 ^ (t + 1) = 4 * 2 ^ (t - 1) := by
    rw [show t + 1 = (t - 1) + 2 by omega, pow_add]; ring
  have h7 : (4 * P).eval (t + 1) = 4 * P.eval (t + 1) := by simp [Polynomial.eval_mul]
  simp only at h4
  rw [h6, h7] at h5
  omega

/-- There is a basic hyperparameter that is weakly awesome and not awesome. -/
theorem exists_weaklyAwesome_not_awesome : ∃ ρ : Hyper, IsWeaklyAwesome ρ ∧ ¬ IsAwesome ρ :=
  ⟨sigma, sigma_weaklyAwesome, sigma_not_awesome⟩

/-! ## Two more examples -/

namespace FinGraph

variable {G : FinGraph}

theorem omega_ind_mono {S T : Finset G.V} (h : S ⊆ T) : (G.ind S).omega ≤ (G.ind T).omega := by
  obtain ⟨K, hKS, hK, hc⟩ := exists_clique S
  rw [← hc]
  exact card_le_omega (hKS.trans h) hK

theorem omega_empty : (G.ind ∅).omega = 0 := by
  obtain ⟨K, hK, -, hc⟩ := exists_clique (∅ : Finset G.V)
  rw [← hc, subset_empty.1 hK, card_empty]

theorem alphaOn_empty : G.alphaOn ∅ = 0 := by
  obtain ⟨K, hK, -, hc⟩ := exists_indep (∅ : Finset G.V)
  rw [← hc, subset_empty.1 hK, card_empty]

/-- The clique number of an induced subgraph of an induced subgraph. -/
theorem omega_ind_ind (S : Finset G.V) (T : Finset (G.ind S).V) :
    ((G.ind S).ind T).omega = (G.ind (T.map (G.incl S))).omega := by
  apply le_antisymm
  · obtain ⟨K, hKT, hK, hc⟩ := exists_clique T
    rw [← hc, ← card_map (G.incl S)]
    refine card_le_omega (map_subset_map.2 hKT) fun x hx y hy hxy => ?_
    obtain ⟨x', hx', rfl⟩ := mem_map.1 hx
    obtain ⟨y', hy', rfl⟩ := mem_map.1 hy
    exact hK x' hx' y' hy' fun h => hxy (by rw [h])
  · obtain ⟨K, hKT, hK, hc⟩ := exists_clique (T.map (G.incl S))
    obtain ⟨K', rfl⟩ := exists_map_eq (hKT.trans (map_incl_subset T))
    rw [← hc, card_map]
    refine card_le_omega (map_subset_map.1 hKT) fun x hx y hy hxy => ?_
    exact hK _ (mem_map_of_mem _ hx) _ (mem_map_of_mem _ hy) ((G.incl S).injective.ne hxy)

theorem alphaOn_union_le {X Y S : Finset G.V} (h : X ⊆ Y ∪ S) : G.alphaOn X ≤ Y.card + G.alphaOn S := by
  obtain ⟨I, hIX, hI, hc⟩ := exists_indep X
  rw [← hc]
  have h1 : I ⊆ Y ∪ (I ∩ S) := by
    intro x hx
    rcases mem_union.1 (h (hIX hx)) with h | h
    · exact mem_union_left _ h
    · exact mem_union_right _ (mem_inter.2 ⟨hx, h⟩)
  have h2 : (I ∩ S).card ≤ G.alphaOn S := card_le_alphaOn inter_subset_right fun x hx y hy hxy =>
    hI x (mem_inter.1 hx).1 y (mem_inter.1 hy).1 hxy
  have h3 := (card_le_card h1).trans (card_union_le _ _)
  omega

end FinGraph

/-- The disjoint union of `m` complete graphs with `t` vertices. -/
def copies (m t : ℕ) : FinGraph where
  V := Fin m × Fin t
  graph :=
    { Adj := fun x y => x ≠ y ∧ x.1 = y.1
      symm := ⟨fun _ _ h => ⟨h.1.symm, h.2.symm⟩⟩
      loopless := ⟨fun _ h => h.1 rfl⟩ }

theorem copies_adj {m t : ℕ} (x y : Fin m × Fin t) : (copies m t).graph.Adj x y ↔ x ≠ y ∧ x.1 = y.1 := Iff.rfl

/-- The vertices of one of the complete graphs. -/
def copy (m t : ℕ) (i : Fin m) : Finset (copies m t).V := univ.map ⟨fun j : Fin t => (i, j), fun _ _ h => (Prod.mk.inj h).2⟩

theorem mem_copy {m t : ℕ} (i : Fin m) (x : Fin m × Fin t) : x ∈ copy m t i ↔ x.1 = i := by
  constructor
  · intro h
    obtain ⟨j, -, rfl⟩ := mem_map.1 h
    rfl
  · rintro rfl
    exact mem_map.2 ⟨x.2, mem_univ _, rfl⟩

theorem card_copy (m t : ℕ) (i : Fin m) : (copy m t i).card = t := by
  rw [copy, card_map, card_univ, Fintype.card_fin]

theorem copy_clique {m t : ℕ} (i : Fin m) : ∀ x ∈ copy m t i, ∀ y ∈ copy m t i, x ≠ y → (copies m t).graph.Adj x y :=
  fun x hx y hy hxy => ⟨hxy, ((mem_copy i x).1 hx).trans ((mem_copy i y).1 hy).symm⟩

theorem card_copies (m t : ℕ) : Fintype.card (copies m t).V = m * t := by
  change Fintype.card (Fin m × Fin t) = _
  rw [Fintype.card_prod, Fintype.card_fin, Fintype.card_fin]

/-- A set that meets every copy has an independent subset with one vertex of each copy. -/
theorem le_alphaOn_copies {m t : ℕ} {X : Finset (copies m t).V} (h : ∀ i, ∃ x ∈ X, x ∈ copy m t i) :
    m ≤ (copies m t).alphaOn X := by
  choose f hf hf' using h
  have h1 : ∀ i, (f i).1 = i := fun i => (mem_copy i _).1 (hf' i)
  have hinj : Function.Injective f := fun i j hij => by rw [← h1 i, ← h1 j, hij]
  have h2 : (univ.image f).card = m := by rw [card_image_of_injective _ hinj, card_univ, Fintype.card_fin]
  refine h2.symm.le.trans (FinGraph.card_le_alphaOn ?_ ?_)
  · intro x hx
    obtain ⟨i, -, rfl⟩ := mem_image.1 hx
    exact hf i
  · intro x hx y hy hxy hadj
    obtain ⟨i, -, rfl⟩ := mem_image.1 hx
    obtain ⟨j, -, rfl⟩ := mem_image.1 hy
    have h3 : (f i).1 = (f j).1 := hadj.2
    rw [h1, h1] at h3
    exact hxy (by rw [h3])

/-! ### The second example -/

/-- A disjoint union of complete graphs. -/
def IsCluster (G : FinGraph) : Prop := ∀ x y z, G.graph.Adj x y → G.graph.Adj y z → x ≠ z → G.graph.Adj x z

/-- A non-null cluster graph with fewer than `2 ^ ω` vertices. The other graphs are good. -/
def Bad (G : FinGraph) : Prop := Nonempty G.V ∧ IsCluster G ∧ Fintype.card G.V < 2 ^ G.omega

theorem bad_ind {G : FinGraph} (S : Finset G.V) : Bad (G.ind S) ↔ S.Nonempty ∧
    (∀ x ∈ S, ∀ y ∈ S, ∀ z ∈ S, G.graph.Adj x y → G.graph.Adj y z → x ≠ z → G.graph.Adj x z) ∧
    S.card < 2 ^ (G.ind S).omega := by
  have hcard : Fintype.card (G.ind S).V = S.card := Fintype.card_coe S
  constructor
  · rintro ⟨⟨x⟩, h1, h2⟩
    refine ⟨⟨_, FinGraph.incl_mem x⟩, ?_, hcard ▸ h2⟩
    intro x hx y hy z hz hxy hyz hxz
    exact h1 ⟨x, hx⟩ ⟨y, hy⟩ ⟨z, hz⟩ hxy hyz fun h => hxz (congrArg (G.incl S) h)
  · rintro ⟨⟨x, hx⟩, h1, h2⟩
    refine ⟨⟨⟨x, hx⟩⟩, ?_, hcard.symm ▸ h2⟩
    intro x y z hxy hyz hxz
    exact h1 _ (FinGraph.incl_mem x) _ (FinGraph.incl_mem y) _ (FinGraph.incl_mem z) hxy hyz ((G.incl S).injective.ne hxz)

theorem bad_ind_ind {G : FinGraph} (S : Finset G.V) (T : Finset (G.ind S).V) :
    Bad ((G.ind S).ind T) ↔ Bad (G.ind (T.map (G.incl S))) := by
  rw [bad_ind, bad_ind, FinGraph.omega_ind_ind, card_map, map_nonempty]
  refine and_congr_right fun _ => and_congr_left fun _ => ⟨fun h x hx y hy z hz hxy hyz hxz => ?_,
    fun h x hx y hy z hz hxy hyz hxz => ?_⟩
  · obtain ⟨x, hx', rfl⟩ := mem_map.1 hx
    obtain ⟨y, hy', rfl⟩ := mem_map.1 hy
    obtain ⟨z, hz', rfl⟩ := mem_map.1 hz
    exact h x hx' y hy' z hz' hxy hyz fun h => hxz (by rw [h])
  · exact h _ (mem_map_of_mem _ hx) _ (mem_map_of_mem _ hy) _ (mem_map_of_mem _ hz) hxy hyz ((G.incl S).injective.ne hxz)

theorem bad_map {G G' : FinGraph} (e : G.graph ≃g G'.graph) (S : Finset G.V) (h : Bad (G.ind S)) :
    Bad (G'.ind (S.map e.toEquiv.toEmbedding)) := by
  rw [bad_ind] at h ⊢
  obtain ⟨h1, h2, h3⟩ := h
  refine ⟨h1.map, ?_, ?_⟩
  · intro x hx y hy z hz hxy hyz hxz
    obtain ⟨x, hx', rfl⟩ := mem_map.1 hx
    obtain ⟨y, hy', rfl⟩ := mem_map.1 hy
    obtain ⟨z, hz', rfl⟩ := mem_map.1 hz
    exact e.map_adj_iff.2 (h2 x hx' y hy' z hz' (e.map_adj_iff.1 hxy) (e.map_adj_iff.1 hyz) fun h => hxz (by rw [h]))
  · rw [card_map]
    exact h3.trans_le (Nat.pow_le_pow_right two_pos (omega_ind_map e S))

theorem map_symm_map {G G' : FinGraph} (e : G.graph ≃g G'.graph) (Y : Finset G'.V) :
    (Y.map e.symm.toEquiv.toEmbedding).map e.toEquiv.toEmbedding = Y := by
  ext y
  constructor
  · intro h
    obtain ⟨x, hx, rfl⟩ := mem_map.1 h
    obtain ⟨z, hz, rfl⟩ := mem_map.1 hx
    exact (show e (e.symm z) = z from e.apply_symm_apply z).symm ▸ hz
  · intro h
    exact mem_map.2 ⟨e.symm y, mem_map.2 ⟨y, h, rfl⟩, e.apply_symm_apply y⟩

/-- The sets `X ⊆ J` for which `G[J \ X]` is good. -/
def hit (G : FinGraph) (J : Finset G.V) : Set (Finset G.V) := {X | X ⊆ J ∧ ¬ Bad (G.ind (J \ X))}

theorem not_bad_empty (G : FinGraph) : ¬ Bad (G.ind ∅) := fun h => not_nonempty_empty ((bad_ind _).1 h).1

theorem self_mem_hit (G : FinGraph) (J : Finset G.V) : J ∈ hit G J :=
  ⟨subset_rfl, by rw [Finset.sdiff_self]; exact not_bad_empty G⟩

theorem map_mem_hit {G G' : FinGraph} (e : G.graph ≃g G'.graph) {J X : Finset G.V} (h : X ∈ hit G J) :
    X.map e.toEquiv.toEmbedding ∈ hit G' (J.map e.toEquiv.toEmbedding) := by
  refine ⟨map_subset_map.2 h.1, fun hb => h.2 ?_⟩
  rw [← Finset.map_sdiff] at hb
  have h1 := bad_map e.symm _ hb
  rwa [show ((J \ X).map e.toEquiv.toEmbedding).map e.symm.toEquiv.toEmbedding = J \ X from map_symm_map e.symm _] at h1

/-- The hyperparameter `τ(G) = max_J min {|X| : X ⊆ J, G[J \ X] is good}`. -/
noncomputable def tau : Hyper where
  opt := .maxmin
  F G := {H | ∃ J, H = hit G J}
  nonempty G := ⟨_, ∅, rfl⟩
  mem_nonempty := by rintro G _ ⟨J, rfl⟩; exact ⟨J, self_mem_hit G J⟩
  iso := by
    rintro G G' e _ ⟨J, rfl⟩
    refine ⟨J.map e.toEquiv.toEmbedding, ?_⟩
    ext Y
    constructor
    · rintro ⟨X, hX, rfl⟩; exact map_mem_hit e hX
    · intro hY
      refine ⟨Y.map e.symm.toEquiv.toEmbedding, ?_, map_symm_map e Y⟩
      have h1 := map_mem_hit e.symm hY
      rwa [show (J.map e.toEquiv.toEmbedding).map e.symm.toEquiv.toEmbedding = J from map_symm_map e.symm J] at h1

/-- A lower bound for `τ` of an induced subgraph. -/
theorem le_tau_ind {G : FinGraph} {S J : Finset G.V} (hJ : J ⊆ S) {m : ℕ} (h : ∀ X ∈ hit G J, m ≤ X.card) :
    m ≤ tau.value (G.ind S) := by
  obtain ⟨J', rfl⟩ := FinGraph.exists_map_eq hJ
  refine le_maxmin (H := hit (G.ind S) J') ⟨J', rfl⟩ ⟨J', self_mem_hit _ J'⟩ fun X hX => ?_
  rw [← card_map (G.incl S)]
  refine h _ ⟨map_subset_map.2 hX.1, fun hb => hX.2 ?_⟩
  rwa [← Finset.map_sdiff, ← bad_ind_ind] at hb

/-- Every `J` has a set `X` with at most `τ` elements. -/
theorem exists_hit {G : FinGraph} {S J : Finset G.V} (hJ : J ⊆ S) : ∃ X ∈ hit G J, X.card ≤ tau.value (G.ind S) := by
  by_contra h
  push Not at h
  have := le_tau_ind hJ (m := tau.value (G.ind S) + 1) fun X hX => h X hX
  omega

/-- `τ` is monotone under induced subgraphs. -/
theorem tau_mono {G : FinGraph} {S T : Finset G.V} (h : S ⊆ T) : tau.value (G.ind S) ≤ tau.value (G.ind T) := by
  refine maxmin_le (tau.nonempty _) ?_
  rintro _ ⟨J, rfl⟩
  obtain ⟨X, hX, hc⟩ := exists_hit ((FinGraph.map_incl_subset J).trans h)
  obtain ⟨X', rfl⟩ := FinGraph.exists_map_eq (hX.1.trans (FinGraph.map_incl_subset J))
  refine ⟨X', ⟨map_subset_map.1 hX.1, fun hb => hX.2 ?_⟩, by rwa [card_map] at hc⟩
  rwa [← Finset.map_sdiff, ← bad_ind_ind]

/-- Inheritable: `ρ(G) ≤ ρ(G - S) + |S|` and `α-ρ(G) ≤ ρ(G - S) + α(G[S])`. -/
def IsInheritable (ρ : Hyper) : Prop := ∀ (G : FinGraph) (S : Finset G.V),
  ρ.value G ≤ ρ.value (G.ind (univ \ S)) + S.card ∧ ρ.alpha G ≤ ρ.value (G.ind (univ \ S)) + G.alphaOn S

/-- Strongly inheritable, for `opt = maxmin`: for every `H` in the family of `G` there is an `H'` in the family of `G - S`
such that every element of `H'` has the form `Y \ S` with `Y ∈ H`. -/
def IsStronglyInheritable (ρ : Hyper) : Prop := ρ.opt = .maxmin ∧ ∀ (G : FinGraph) (S : Finset G.V), ∀ H ∈ ρ.F G,
  ∃ H' ∈ ρ.F (G.ind (univ \ S)), ∀ X' ∈ H', ∃ Y ∈ H, X'.map (G.incl (univ \ S)) = Y \ S

theorem union_mem_hit {G : FinGraph} {J S X : Finset G.V} (hX : X ∈ hit G (J \ S)) : X ∪ (J ∩ S) ∈ hit G J := by
  refine ⟨union_subset (hX.1.trans sdiff_subset) inter_subset_left, fun hb => hX.2 ?_⟩
  have h1 : J \ (X ∪ (J ∩ S)) = (J \ S) \ X := by
    ext x; simp only [mem_sdiff, mem_union, mem_inter]; tauto
  rwa [h1] at hb

theorem tau_stronglyInheritable : IsStronglyInheritable tau := by
  refine ⟨rfl, ?_⟩
  rintro G S _ ⟨J, rfl⟩
  obtain ⟨J', hJ'⟩ := FinGraph.exists_map_eq (sdiff_subset_sdiff (subset_univ J) (subset_refl S))
  refine ⟨_, ⟨J', rfl⟩, fun X' hX' => ?_⟩
  have h1 : X'.map (G.incl (univ \ S)) ∈ hit G (J \ S) := by
    rw [← hJ']
    refine ⟨map_subset_map.2 hX'.1, fun hb => hX'.2 ?_⟩
    rwa [← Finset.map_sdiff, ← bad_ind_ind] at hb
  refine ⟨_, union_mem_hit h1, ?_⟩
  ext x
  have h2 : x ∈ X'.map (G.incl (univ \ S)) → x ∉ S := fun h => (mem_sdiff.1 (h1.1 h)).2
  simp only [mem_sdiff, mem_union, mem_inter]; tauto

theorem tau_inheritable : IsInheritable tau := by
  intro G S
  constructor
  · refine maxmin_le (tau.nonempty _) ?_
    rintro _ ⟨J, rfl⟩
    obtain ⟨X, hX, hc⟩ := exists_hit (sdiff_subset_sdiff (subset_univ J) (subset_refl S))
    refine ⟨_, union_mem_hit hX, (card_union_le _ _).trans (Nat.add_le_add hc (card_le_card inter_subset_right))⟩
  · refine maxmin_le (tau.nonempty _) ?_
    rintro _ ⟨J, rfl⟩
    obtain ⟨X, hX, hc⟩ := exists_hit (sdiff_subset_sdiff (subset_univ J) (subset_refl S))
    exact ⟨_, union_mem_hit hX, (FinGraph.alphaOn_union_le (union_subset_union (subset_refl X) inter_subset_right)).trans
      (Nat.add_le_add_right hc _)⟩

theorem tau_le (G : FinGraph) : tau.value G ≤ 2 ^ G.omega := by
  refine maxmin_le (tau.nonempty _) ?_
  rintro _ ⟨J, rfl⟩
  by_cases h : Bad (G.ind J)
  · exact ⟨J, self_mem_hit G J, ((bad_ind J).1 h).2.2.le.trans (Nat.pow_le_pow_right two_pos (FinGraph.omega_ind_le J))⟩
  · exact ⟨∅, ⟨empty_subset _, by rwa [sdiff_empty]⟩, by simp⟩

theorem le_tau_alpha_copies {m t : ℕ} (ht : 1 ≤ t) (h : m * t < 2 ^ t) : m ≤ tau.alpha (copies m t) := by
  refine le_maxmin (H := hit (copies m t) univ) ⟨univ, rfl⟩ ⟨univ, self_mem_hit _ _⟩ fun X hX => ?_
  refine le_alphaOn_copies fun i => ?_
  by_contra hn
  push Not at hn
  have hsub : copy m t i ⊆ univ \ X := fun x hx => mem_sdiff.2 ⟨mem_univ x, fun hxX => hn x hxX hx⟩
  refine hX.2 ((bad_ind _).2 ⟨?_, ?_, ?_⟩)
  · exact (card_pos.1 (by rw [card_copy]; exact ht)).mono hsub
  · intro x _ y _ z _ hxy hyz hxz
    exact ⟨hxz, hxy.2.trans hyz.2⟩
  · have h1 := FinGraph.card_le_omega hsub (copy_clique i)
    rw [card_copy] at h1
    refine lt_of_le_of_lt ?_ (h.trans_le (Nat.pow_le_pow_right two_pos h1))
    rw [← card_copies]
    exact card_le_univ _

theorem tau_not_awesome : ¬ IsAwesome tau := by
  intro h
  obtain ⟨m, hm⟩ := h Set.univ ⟨fun p => 2 ^ p, fun G _ S => tau_le _⟩
  obtain ⟨N, hN⟩ := poly_lt (Polynomial.C (m + 1) * Polynomial.X)
  have h1 := hN (N + 1) (by omega)
  rw [Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_X] at h1
  have h2 := (le_tau_alpha_copies (by omega) h1).trans (hm _ trivial)
  omega

theorem tau_weaklyAwesome : IsWeaklyAwesome tau := by
  rintro 𝒢 ⟨P, hP⟩
  obtain ⟨N₀, hN₀⟩ := poly_lt (2 * (P + 1) * Polynomial.X)
  -- `k` is large, and `n * k ≤ 2 ^ (k - 1)` for `n = P(k) + 1`
  obtain ⟨e, he⟩ : ∃ e, e = N₀ + 1 := ⟨_, rfl⟩
  obtain ⟨n, hn⟩ : ∃ n, n = P.eval (e + 1) + 1 := ⟨_, rfl⟩
  have hnk : n * (e + 1) ≤ 2 ^ e := by
    have h1 := hN₀ (e + 1) (by omega)
    have h2 : (2 * (P + 1) * Polynomial.X).eval (e + 1) = 2 * (n * (e + 1)) := by
      rw [hn]; simp [Polynomial.eval_mul, mul_assoc]
    rw [h2, pow_succ] at h1
    omega
  refine ⟨2 ^ e, fun G hG => maxmin_le (tau.nonempty _) ?_⟩
  rintro _ ⟨J, rfl⟩
  by_contra hcon
  push Not at hcon
  have hpos : 0 < 2 ^ e := Nat.two_pow_pos e
  -- `J` is a cluster graph
  have hbad : Bad (G.ind J) := by
    by_contra hg
    have := hcon ∅ ⟨empty_subset _, by rwa [sdiff_empty]⟩
    rw [FinGraph.alphaOn_empty] at this
    omega
  obtain ⟨-, hcl, -⟩ := (bad_ind J).1 hbad
  -- a largest subset `K` of `J` without a clique of `e + 1` vertices
  obtain ⟨I₀, hI₀J, hI₀, hI₀c⟩ := FinGraph.exists_indep J
  have hI₀mem : I₀ ∈ J.powerset.filter fun K => (G.ind K).omega ≤ e := by
    refine mem_filter.2 ⟨mem_powerset.2 hI₀J, ?_⟩
    obtain ⟨C, hC, hCcl, hCc⟩ := FinGraph.exists_clique I₀
    have h1 : C.card ≤ 1 := card_le_one.2 fun x hx y hy => by
      by_contra hxy
      exact hI₀ x (hC hx) y (hC hy) hxy (hCcl x hx y hy hxy)
    omega
  obtain ⟨K, hKmem, hKmax⟩ := exists_max_image _ card ⟨I₀, hI₀mem⟩
  obtain ⟨hKJ, hKω⟩ := mem_filter.1 hKmem
  rw [mem_powerset] at hKJ
  have hKcard : 2 ^ e < K.card := by
    have h1 := hKmax I₀ hI₀mem
    have h2 := hcon J (self_mem_hit G J)
    omega
  have hX : J \ K ∈ hit G J := by
    refine ⟨sdiff_subset, fun hb => ?_⟩
    rw [Finset.sdiff_sdiff_eq_self hKJ] at hb
    have h1 := ((bad_ind K).1 hb).2.2
    have h2 := Nat.pow_le_pow_right two_pos hKω
    omega
  -- every vertex of `J \ K` lies in a clique with `e + 1` vertices
  have hclique : ∀ x ∈ J \ K, ∃ Q ⊆ J, x ∈ Q ∧ Q.card = e + 1 ∧ ∀ a ∈ Q, ∀ b ∈ Q, a ≠ b → G.graph.Adj a b := by
    intro x hx
    obtain ⟨hxJ, hxK⟩ := mem_sdiff.1 hx
    have hins : insert x K ⊆ J := insert_subset hxJ hKJ
    have h1 : e + 1 ≤ (G.ind (insert x K)).omega := by
      by_contra hlt
      have h2 := hKmax _ (mem_filter.2 ⟨mem_powerset.2 hins, by omega⟩)
      rw [card_insert_of_notMem hxK] at h2
      omega
    obtain ⟨C, hC, hCcl, hCc⟩ := FinGraph.exists_clique (insert x K)
    have hxC : x ∈ C := by
      by_contra hxC
      have h2 : C ⊆ K := fun y hy => (mem_insert.1 (hC hy)).resolve_left fun h => hxC (h ▸ hy)
      have h3 := FinGraph.card_le_omega h2 hCcl
      omega
    obtain ⟨Q, hxQ, hQC, hQc⟩ := exists_subsuperset_card_eq (singleton_subset_iff.2 hxC)
      (show ({x} : Finset G.V).card ≤ e + 1 by rw [card_singleton]; omega) (by omega)
    exact ⟨Q, hQC.trans (hC.trans hins), singleton_subset_iff.1 hxQ, hQc, fun a ha b hb => hCcl a (hQC ha) b (hQC hb)⟩
  obtain ⟨I₁, hI₁X, hI₁, hI₁c⟩ := FinGraph.exists_indep (J \ K)
  have hnI : n ≤ I₁.card := by
    have h1 := hcon _ hX
    have h2 : n ≤ n * (e + 1) := Nat.le_mul_of_pos_right n (Nat.succ_pos e)
    omega
  obtain ⟨I, hII₁, hIc⟩ := exists_subset_card_eq hnI
  have hI : ∀ x ∈ I, ∀ y ∈ I, x ≠ y → ¬ G.graph.Adj x y := fun x hx y hy => hI₁ x (hII₁ hx) y (hII₁ hy)
  have hclique' : ∀ x : G.V, ∃ Q : Finset G.V, x ∈ I → Q ⊆ J ∧ x ∈ Q ∧ Q.card = e + 1 ∧
      ∀ a ∈ Q, ∀ b ∈ Q, a ≠ b → G.graph.Adj a b := by
    intro x
    by_cases hx : x ∈ I
    · obtain ⟨Q, h⟩ := hclique x (hI₁X (hII₁ hx))
      exact ⟨Q, fun _ => h⟩
    · exact ⟨∅, fun h => (hx h).elim⟩
  choose Q hQ using hclique'
  -- equal or adjacent vertices lie in the same clique
  have hsame : ∀ x ∈ I, ∀ y ∈ I, ∀ a ∈ Q x, ∀ b ∈ Q y, (a = b ∨ G.graph.Adj a b) → x = y := by
    intro x hx y hy a ha b hb hab
    by_contra hxy
    obtain ⟨hxJ, hxx, -, hxc⟩ := hQ x hx
    obtain ⟨hyJ, hyy, -, hyc⟩ := hQ y hy
    have trans : ∀ u ∈ J, ∀ v ∈ J, ∀ w ∈ J, (u = v ∨ G.graph.Adj u v) → (v = w ∨ G.graph.Adj v w) →
        (u = w ∨ G.graph.Adj u w) := by
      rintro u hu v hv w hw (rfl | h1) (rfl | h2)
      · exact Or.inl rfl
      · exact Or.inr h2
      · exact Or.inr h1
      · by_cases huw : u = w
        · exact Or.inl huw
        · exact Or.inr (hcl u hu v hv w hw h1 h2 huw)
    have h1 : x = a ∨ G.graph.Adj x a := (Classical.em (x = a)).imp_right (hxc x hxx a ha)
    have h2 : b = y ∨ G.graph.Adj b y := (Classical.em (b = y)).imp_right (hyc b hb y hyy)
    have h3 := trans x (hxJ hxx) b (hyJ hb) y (hyJ hyy) (trans x (hxJ hxx) a (hxJ ha) b (hyJ hb) h1 hab) h2
    exact h3.elim hxy (hI x hx y hy hxy)
  let S := I.biUnion Q
  have hSJ : S ⊆ J := biUnion_subset.2 fun x hx => (hQ x hx).1
  have hScard : S.card ≤ 2 ^ e := by
    refine le_trans ?_ hnk
    rw [← hIc]
    exact card_biUnion_le_card_mul _ _ _ fun x hx => (hQ x hx).2.2.1.le
  have hSω : (G.ind S).omega ≤ e + 1 := by
    obtain ⟨C, hC, hCcl, hCc⟩ := FinGraph.exists_clique S
    rw [← hCc]
    rcases C.eq_empty_or_nonempty with rfl | ⟨a, ha⟩
    · simp
    obtain ⟨x, hx, hax⟩ := mem_biUnion.1 (hC ha)
    rw [← (hQ x hx).2.2.1]
    refine card_le_card fun b hb => ?_
    obtain ⟨y, hy, hby⟩ := mem_biUnion.1 (hC hb)
    rw [hsame x hx y hy a hax b hby ((Classical.em (a = b)).imp_right (hCcl a ha b hb))]
    exact hby
  have hlow : n ≤ tau.value (G.ind S) := by
    refine le_tau_ind (subset_refl S) fun X hX => ?_
    by_contra hlt
    -- some clique does not meet `X`
    obtain ⟨x, hx, hxX⟩ : ∃ x ∈ I, ∀ a ∈ Q x, a ∉ X := by
      by_contra hno
      push Not at hno
      have hno' : ∀ x : G.V, ∃ a, x ∈ I → a ∈ Q x ∧ a ∈ X := fun x => by
        by_cases hx : x ∈ I
        · obtain ⟨a, h⟩ := hno x hx; exact ⟨a, fun _ => h⟩
        · exact ⟨x, fun h => (hx h).elim⟩
      choose f hf using hno'
      have h1 := card_le_card_of_injOn f (fun x hx => (hf x hx).2) fun x hx y hy hxy =>
        hsame x hx y hy _ (hf x hx).1 _ (hf y hy).1 (Or.inl hxy)
      omega
    obtain ⟨-, hxx, hxc, hxcl⟩ := hQ x hx
    have hsub : Q x ⊆ S \ X := fun a ha => mem_sdiff.2 ⟨mem_biUnion.2 ⟨x, hx, ha⟩, hxX a ha⟩
    refine hX.2 ((bad_ind _).2 ⟨⟨x, hsub hxx⟩, ?_, ?_⟩)
    · intro u hu v hv w hw
      exact hcl u (hSJ (sdiff_subset hu)) v (hSJ (sdiff_subset hv)) w (hSJ (sdiff_subset hw))
    · have h1 := FinGraph.card_le_omega hsub hxcl
      rw [hxc] at h1
      have h2 := Nat.pow_le_pow_right two_pos h1
      have h3 : (S \ X).card ≤ S.card := card_le_card sdiff_subset
      rw [pow_succ] at h2
      omega
  have h1 := (hlow.trans (hP G hG S)).trans (poly_mono P hSω)
  simp only at h1
  omega

/-! ### The third example -/

/-- The induced subgraph on the image of `X` under an isomorphism. -/
theorem ind_iso {G G' : FinGraph} (e : G.graph ≃g G'.graph) (X : Finset G.V) :
    Nonempty ((G.ind X).graph ≃g (G'.ind (X.map e.toEquiv.toEmbedding)).graph) := by
  have h : ∀ x : G.V, x ∈ X ↔ e x ∈ X.map e.toEquiv.toEmbedding := fun x => (mem_map' e.toEquiv.toEmbedding).symm
  exact ⟨{ toEquiv := e.toEquiv.subtypeEquiv h, map_rel_iff' := e.map_adj_iff }⟩

/-- The empty set and the sets that induce the disjoint union of `2 ^ (t - 1)` graphs `K_t`, for some `t ≥ 1`. -/
def full (G : FinGraph) : Set (Finset G.V) :=
  {X | X = ∅ ∨ ∃ t, 1 ≤ t ∧ Nonempty ((G.ind X).graph ≃g (copies (2 ^ (t - 1)) t).graph)}

theorem map_mem_full {G G' : FinGraph} (e : G.graph ≃g G'.graph) {X : Finset G.V} (hX : X ∈ full G) :
    X.map e.toEquiv.toEmbedding ∈ full G' := by
  rcases hX with rfl | ⟨t, ht, ⟨f⟩⟩
  · exact Or.inl (map_empty _)
  · obtain ⟨g⟩ := ind_iso e X
    exact Or.inr ⟨t, ht, ⟨g.symm.trans f⟩⟩

/-- The hyperparameter `κ(G) = max {|X| : X ∈ full G}`. -/
noncomputable def kappa : Hyper where
  opt := .minmax
  F G := {full G}
  nonempty _ := Set.singleton_nonempty _
  mem_nonempty := by rintro G _ rfl; exact ⟨∅, Or.inl rfl⟩
  iso := by
    rintro G G' e _ rfl
    rw [Set.mem_singleton_iff]
    ext Y
    constructor
    · rintro ⟨X, hX, rfl⟩; exact map_mem_full e hX
    · intro hY
      exact ⟨Y.map e.symm.toEquiv.toEmbedding, map_mem_full e.symm hY, map_symm_map e Y⟩

theorem omega_le_of_iso {G G' : FinGraph} (e : G.graph ≃g G'.graph) : G.omega ≤ G'.omega := by
  obtain ⟨K, hK⟩ := G.graph.exists_isNClique_cliqueNum
  have hKc : K.card = G.omega := hK.card_eq
  rw [← hKc, ← card_map e.toEquiv.toEmbedding]
  refine (FinGraph.card_le_omega (subset_univ _) fun x hx y hy hxy => ?_).trans (FinGraph.omega_ind_le univ)
  obtain ⟨x, hx', rfl⟩ := mem_map.1 hx
  obtain ⟨y, hy', rfl⟩ := mem_map.1 hy
  exact e.map_adj_iff.2 (hK.isClique hx' hy' fun h => hxy (by rw [h]))

theorem omega_copies {m t : ℕ} (hm : 0 < m) : (copies m t).omega = t := by
  apply le_antisymm
  · obtain ⟨K, hK⟩ := (copies m t).graph.exists_isNClique_cliqueNum
    have hKc : K.card = (copies m t).omega := hK.card_eq
    rw [← hKc]
    rcases K.eq_empty_or_nonempty with rfl | ⟨a, ha⟩
    · simp
    refine (card_le_card fun b hb => (mem_copy a.1 b).2 ?_).trans_eq (card_copy m t a.1)
    by_cases hab : a = b
    · rw [hab]
    · exact (hK.isClique ha hb hab).2.symm
  · have h := (FinGraph.card_le_omega (subset_univ _) (copy_clique (m := m) (t := t) ⟨0, hm⟩)).trans
      (FinGraph.omega_ind_le univ)
    rwa [card_copy] at h

/-- The size and the clique number of a non-empty element of `full G`. -/
theorem full_spec {G : FinGraph} {X : Finset G.V} {t : ℕ}
    (f : (G.ind X).graph ≃g (copies (2 ^ (t - 1)) t).graph) : X.card = 2 ^ (t - 1) * t ∧ (G.ind X).omega = t := by
  constructor
  · rw [← card_copies, ← Fintype.card_congr f.toEquiv]
    exact (Fintype.card_coe X).symm
  · have h1 := omega_le_of_iso f
    have h2 := omega_le_of_iso f.symm
    rw [omega_copies (Nat.two_pow_pos _)] at h1 h2
    exact le_antisymm h1 h2

theorem univ_iso (G : FinGraph) : Nonempty ((G.ind univ).graph ≃g G.graph) :=
  ⟨{ toEquiv := Equiv.subtypeUnivEquiv fun x => mem_univ x, map_rel_iff' := Iff.rfl }⟩

theorem kappa_le (G : FinGraph) : kappa.value G ≤ 2 ^ (G.omega - 1) * G.omega := by
  refine minmax_le ⟨∅, Or.inl rfl⟩ ?_
  rintro X (rfl | ⟨t, _, ⟨f⟩⟩)
  · simp
  · obtain ⟨h1, h2⟩ := full_spec f
    have h3 : t ≤ G.omega := h2 ▸ FinGraph.omega_ind_le X
    rw [h1]
    exact Nat.mul_le_mul (Nat.pow_le_pow_right two_pos (Nat.sub_le_sub_right h3 1)) h3

theorem kappa_not_awesome : ¬ IsAwesome kappa := by
  intro h
  obtain ⟨m, hm⟩ := h Set.univ ⟨fun p => 2 ^ (p - 1) * p, fun G _ S => kappa_le _⟩
  let G := copies (2 ^ (m + 1 - 1)) (m + 1)
  have hmem : (univ : Finset G.V) ∈ full G := Or.inr ⟨m + 1, by omega, univ_iso G⟩
  have h1 : 2 ^ (m + 1 - 1) ≤ G.alphaOn univ :=
    le_alphaOn_copies fun i => ⟨(i, ⟨0, Nat.succ_pos m⟩), mem_univ _, (mem_copy i _).2 rfl⟩
  have h2 : G.alphaOn univ ≤ kappa.alpha G := le_minmax (w := G.alphaOn) hmem
  have h3 := hm G trivial
  have h4 : m < 2 ^ m := Nat.lt_two_pow_self
  rw [Nat.add_sub_cancel] at h1
  omega

theorem kappa_weaklyAwesome : IsWeaklyAwesome kappa := by
  rintro 𝒢 ⟨P, hP⟩
  obtain ⟨N, hN⟩ := poly_lt (2 * P)
  refine ⟨2 ^ N * N, fun G hG => minmax_le ⟨∅, Or.inl rfl⟩ ?_⟩
  rintro X (rfl | ⟨t, ht, ⟨f⟩⟩)
  · rw [FinGraph.alphaOn_empty]; exact Nat.zero_le _
  obtain ⟨h1, h2⟩ := full_spec f
  -- `t` is bounded
  have h3 : 2 ^ (t - 1) * t ≤ P.eval t := by
    obtain ⟨g⟩ := univ_iso (G.ind X)
    have hmem : (univ : Finset (G.ind X).V) ∈ full (G.ind X) := Or.inr ⟨t, ht, ⟨g.trans f⟩⟩
    have h4 := (le_minmax (w := card) hmem).trans (hP G hG X)
    simp only [h2] at h4
    refine le_trans (le_of_eq ?_) h4
    rw [← h1, card_univ]
    exact (Fintype.card_coe X).symm
  have htN : t < N := by
    by_contra hge
    have h4 := hN t (by omega)
    have h5 : (2 * P).eval t = 2 * P.eval t := by simp [Polynomial.eval_mul]
    have h6 : 2 ^ t = 2 * 2 ^ (t - 1) := by
      conv_lhs => rw [show t = (t - 1) + 1 by omega, pow_succ, mul_comm]
    have h7 : 2 ^ (t - 1) ≤ 2 ^ (t - 1) * t := Nat.le_mul_of_pos_right _ ht
    omega
  obtain ⟨I, hIX, -, hIc⟩ := FinGraph.exists_indep X
  rw [← hIc]
  refine (card_le_card hIX).trans ?_
  rw [h1]
  exact Nat.mul_le_mul (Nat.pow_le_pow_right two_pos (by omega)) htN.le

end Awesome

#print axioms Awesome.exists_graph
#print axioms Awesome.dgn_not_weaklyAwesome
#print axioms Awesome.sd_not_weaklyAwesome
#print axioms Awesome.exists_weaklyAwesome_not_awesome
#print axioms Awesome.tau_mono
#print axioms Awesome.tau_stronglyInheritable
#print axioms Awesome.tau_inheritable
#print axioms Awesome.tau_weaklyAwesome
#print axioms Awesome.tau_not_awesome
#print axioms Awesome.kappa_weaklyAwesome
#print axioms Awesome.kappa_not_awesome
