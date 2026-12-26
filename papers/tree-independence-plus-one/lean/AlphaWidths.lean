import Mathlib.Combinatorics.SimpleGraph.Acyclic
import Mathlib.Combinatorics.SimpleGraph.Hasse
import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Sort
import Mathlib.Data.Nat.Find
import Mathlib.Data.Prod.Lex
import Mathlib.Tactic

/-!
# A graph transformation that increases alpha-treewidth, alpha-pathwidth and alpha-treedepth by one

For a graph `G`, the graph `C2 G` arises by adding a vertex `w` (`apex`) and, for every vertex `v` of `G`, two vertices `x(v,i)`
(`aux v i`), each adjacent to exactly `v` and `w`.

- `lemma3`: if a bag of a tree decomposition of `C2 G` contains `k` independent vertices of `G`, then some bag contains `k + 1`
  independent vertices of `C2 G`.
- `alphaTw_C2`, `alphaPw_C2`, `alphaTd_C2`: for every finite graph `G` with at least one vertex, the alpha-treewidth, the
  alpha-pathwidth and the alpha-treedepth of `C2 G` are larger than those of `G` by exactly one.

Each of the three numbers is the least `k` for which there is a decomposition in which every independent subset of a bag (of a
root-to-leaf path for the treedepth) has at most `k` elements. There is no "minus one". The trees are trees in the sense of Mathlib.
The vertex types and the types of nodes are in `Type`, which covers all finite graphs up to isomorphism.
-/

namespace AlphaWidths

open SimpleGraph Finset

/-- Pairwise nonadjacency, written explicitly to avoid any convention about
induced-subgraph independence numbers. -/
def Independent {V : Type} (G : SimpleGraph V) (I : Finset V) : Prop :=
  ∀ a ∈ I, ∀ b ∈ I, a ≠ b → ¬ G.Adj a b

theorem independent_iff {V : Type} {G : SimpleGraph V} {I : Finset V} : Independent G I ↔ G.IsIndepSet I :=
  ⟨fun h _ ha _ hb hab => h _ ha _ hb hab, fun h _ ha _ hb hab => h ha hb hab⟩

/-- A walk whose entire support lies in a prescribed set. -/
def Within {N : Type} (T : SimpleGraph N) (S : Set N) (s t : N) : Prop :=
  ∃ p : T.Walk s t, ∀ r ∈ p.support, r ∈ S

namespace Within

variable {N : Type} {T : SimpleGraph N} {S : Set N} {s t u : N}

theorem refl (hs : s ∈ S) : Within T S s s := by
  refine ⟨.nil, ?_⟩
  simpa using hs

theorem symm (h : Within T S s t) : Within T S t s := by
  obtain ⟨p, hp⟩ := h
  exact ⟨p.reverse, by simpa using hp⟩

theorem trans (h : Within T S s t) (h' : Within T S t u) :
    Within T S s u := by
  obtain ⟨p, hp⟩ := h
  obtain ⟨q, hq⟩ := h'
  refine ⟨p.append q, ?_⟩
  intro r hr
  rcases (p.mem_support_append_iff q).mp hr with hr | hr
  · exact hp r hr
  · exact hq r hr

theorem edge (h : T.Adj s t) (hs : s ∈ S) (ht : t ∈ S) : Within T S s t := by
  refine ⟨.cons h .nil, ?_⟩
  simpa using And.intro hs ht

end Within

/-- A tree decomposition: every vertex occurs, every edge is covered, and the
nodes carrying a given vertex induce a connected set in a tree. Finiteness of
the node type is imposed by the width minimization, not by this structure. -/
structure TreeDecomposition {V : Type} (G : SimpleGraph V) (N : Type) where
  tree : SimpleGraph N
  isTree : tree.IsTree
  bag : N → Set V
  vertex_covered : ∀ v, ∃ t, v ∈ bag t
  edge_covered : ∀ {u v}, G.Adj u v → ∃ t, u ∈ bag t ∧ v ∈ bag t
  running : ∀ v s t, v ∈ bag s → v ∈ bag t →
    Within tree {r | v ∈ bag r} s t

namespace TreeDecomposition

variable {V N : Type} {G : SimpleGraph V}

def WidthAtMost (D : TreeDecomposition G N) (k : ℕ) : Prop :=
  ∀ t I, Independent G I → (∀ v ∈ I, v ∈ D.bag t) → I.card ≤ k

/-- The one-bag decomposition, including for the empty graph. -/
def oneBag (G : SimpleGraph V) : TreeDecomposition G Unit where
  tree := ⊥
  isTree := SimpleGraph.IsTree.of_subsingleton
  bag := fun _ => Set.univ
  vertex_covered := fun _ => ⟨(), Set.mem_univ _⟩
  edge_covered := fun _ => ⟨(), Set.mem_univ _, Set.mem_univ _⟩
  running := by
    intro v s t hs ht
    cases s
    cases t
    exact Within.refl (Set.mem_univ _)

theorem oneBag_bound [Fintype V] : (oneBag G).WidthAtMost (Fintype.card V) := by
  intro t I hI hbag
  exact Finset.card_le_card (Finset.subset_univ I)

end TreeDecomposition

/-- There is a finite tree decomposition with all bag independence numbers at
most k. Node types are quantified over, so no bound on the number of bags is
silently imposed. -/
def HasAlphaWidth {V : Type} (G : SimpleGraph V) (k : ℕ) : Prop :=
  ∃ N : Type, ∃ _ : Fintype N, ∃ D : TreeDecomposition G N, D.WidthAtMost k

theorem hasAlphaWidth_exists {V : Type} [Fintype V] (G : SimpleGraph V) :
    ∃ k, HasAlphaWidth G k := by
  exact ⟨Fintype.card V, Unit, inferInstance,
    TreeDecomposition.oneBag G, TreeDecomposition.oneBag_bound⟩

/-- The minimum bag independence bound. In particular this has no minus one. -/
noncomputable def alphaTw {V : Type} [Fintype V] (G : SimpleGraph V) : ℕ := by
  classical
  exact Nat.find (hasAlphaWidth_exists G)

theorem alphaTw_spec {V : Type} [Fintype V] (G : SimpleGraph V) :
    HasAlphaWidth G (alphaTw G) := by
  classical
  exact Nat.find_spec (hasAlphaWidth_exists G)

theorem alphaTw_le {V : Type} [Fintype V] {G : SimpleGraph V} {k : ℕ}
    (h : HasAlphaWidth G k) : alphaTw G ≤ k := by
  classical
  exact Nat.find_min' (hasAlphaWidth_exists G) h

theorem alphaTw_pos {V : Type} [Fintype V] [Nonempty V] (G : SimpleGraph V) :
    1 ≤ alphaTw G := by
  classical
  obtain ⟨N, hN, D, hD⟩ := alphaTw_spec G
  let v : V := Classical.choice inferInstance
  obtain ⟨t, ht⟩ := D.vertex_covered v
  have hi : Independent G ({v} : Finset V) := by
    intro a ha b hb hab
    simp only [Finset.mem_singleton] at ha hb
    exact (hab (ha.trans hb.symm)).elim
  simpa using hD t {v} hi (by simpa using ht)

/-! ## The graph C2(G) -/

abbrev CVertex (V : Type) := V ⊕ (Unit ⊕ (V × Bool))

abbrev old {V : Type} (v : V) : CVertex V := Sum.inl v
abbrev apex {V : Type} : CVertex V := Sum.inr (Sum.inl ())
abbrev aux {V : Type} (v : V) (i : Bool) : CVertex V := Sum.inr (Sum.inr (v, i))

def C2Adj {V : Type} (G : SimpleGraph V) : CVertex V → CVertex V → Prop
  | .inl u, .inl v => G.Adj u v
  | .inl u, .inr (.inr (v, _)) => u = v
  | .inr (.inr (u, _)), .inl v => u = v
  | .inr (.inl _), .inr (.inr _) => True
  | .inr (.inr _), .inr (.inl _) => True
  | _, _ => False

/-- The old edges, and exactly the edges v--x(v,i)--w, i = false,true. -/
def C2 {V : Type} (G : SimpleGraph V) : SimpleGraph (CVertex V) where
  Adj := C2Adj G
  symm := by
    constructor
    intro a b h
    rcases a with a | (a | a) <;> rcases b with b | (b | b)
    · exact SimpleGraph.Adj.symm (G := G) h
    all_goals simp_all [C2Adj, eq_comm]
  loopless := by
    constructor
    intro a
    rcases a with a | (a | a)
    · exact G.loopless.irrefl a
    all_goals simp [C2Adj]

@[simp] theorem C2_old_old {V : Type} (G : SimpleGraph V) (u v : V) :
    (C2 G).Adj (old u) (old v) ↔ G.Adj u v := Iff.rfl

@[simp] theorem C2_old_apex {V : Type} (G : SimpleGraph V) (u : V) :
    ¬ (C2 G).Adj (old u) apex := by simp [C2, C2Adj]

@[simp] theorem C2_apex_old {V : Type} (G : SimpleGraph V) (u : V) :
    ¬ (C2 G).Adj apex (old u) := by simp [C2, C2Adj]

@[simp] theorem C2_aux_aux {V : Type} (G : SimpleGraph V) (u v : V) (i j : Bool) :
    ¬ (C2 G).Adj (aux u i) (aux v j) := by simp [C2, C2Adj]

@[simp] theorem C2_old_aux {V : Type} (G : SimpleGraph V) (u v : V) (i : Bool) :
    (C2 G).Adj (old u) (aux v i) ↔ u = v := Iff.rfl

@[simp] theorem C2_aux_old {V : Type} (G : SimpleGraph V) (u v : V) (i : Bool) :
    (C2 G).Adj (aux u i) (old v) ↔ u = v := Iff.rfl

@[simp] theorem C2_aux_apex {V : Type} (G : SimpleGraph V) (v : V) (i : Bool) :
    (C2 G).Adj (aux v i) apex := by trivial

@[simp] theorem C2_apex_aux {V : Type} (G : SimpleGraph V) (v : V) (i : Bool) :
    (C2 G).Adj apex (aux v i) := by trivial

/-- C2(G) has 3n + 1 vertices. -/
theorem card_CVertex (V : Type) [Fintype V] : Fintype.card (CVertex V) = 3 * Fintype.card V + 1 := by
  simp only [CVertex, Fintype.card_sum, Fintype.card_prod, Fintype.card_unit, Fintype.card_bool]
  omega

/-! ## Finset operations used by the bag argument -/

noncomputable def withApex {V : Type} (I : Finset V) : Finset (CVertex V) := by
  classical
  exact insert apex (I.image old)

noncomputable def replaceByTwins {V : Type} (I : Finset V) (v : V) :
    Finset (CVertex V) := by
  classical
  exact insert (aux v false) (insert (aux v true) ((I.erase v).image old))

theorem withApex_card {V : Type} (I : Finset V) : (withApex I).card = I.card + 1 := by
  classical
  rw [withApex, Finset.card_insert_of_notMem]
  · rw [Finset.card_image_of_injective I Sum.inl_injective]
  · simp

theorem withApex_independent {V : Type} {G : SimpleGraph V} {I : Finset V}
    (hI : Independent G I) : Independent (C2 G) (withApex I) := by
  classical
  intro a ha b hb hab
  simp only [withApex, Finset.mem_insert, Finset.mem_image] at ha hb
  rcases ha with rfl | ⟨u, hu, rfl⟩ <;>
    rcases hb with rfl | ⟨v, hv, rfl⟩
  · exact (hab rfl).elim
  · exact C2_apex_old G v
  · exact C2_old_apex G u
  · exact hI u hu v hv (fun h => hab (congrArg old h))

theorem replaceByTwins_card {V : Type} {I : Finset V} {v : V} (hv : v ∈ I) :
    (replaceByTwins I v).card = I.card + 1 := by
  classical
  have h := Finset.card_erase_add_one hv
  simp only [replaceByTwins]
  rw [Finset.card_insert_of_notMem (by simp),
    Finset.card_insert_of_notMem (by simp),
    Finset.card_image_of_injective (I.erase v) Sum.inl_injective]
  omega

theorem replaceByTwins_independent {V : Type} {G : SimpleGraph V} {I : Finset V}
    (hI : Independent G I) (v : V) : Independent (C2 G) (replaceByTwins I v) := by
  classical
  intro a ha b hb hab
  simp only [replaceByTwins, Finset.mem_insert, Finset.mem_image,
    Finset.mem_erase] at ha hb
  rcases ha with rfl | rfl | ⟨u, ⟨huv, hu⟩, rfl⟩ <;>
    rcases hb with rfl | rfl | ⟨z, ⟨hzv, hz⟩, rfl⟩
  all_goals first
    | exact C2_aux_aux G _ _ _ _
    | simpa [C2, C2Adj, eq_comm] using huv
    | simpa [C2, C2Adj, eq_comm] using hzv
    | exact hI u hu z hz (fun h => hab (congrArg old h))

/-! ## A bridge separates vertex occurrence sets -/

/-- A walk avoiding the left endpoint of an edge survives deleting that edge. -/
theorem delete_reachable_left {N : Type} {T : SimpleGraph N} {s t a b : N}
    (p : T.Walk a b) (h : s ∉ p.support) :
    (T.deleteEdges {s(s, t)}).Reachable a b := by
  rw [SimpleGraph.reachable_deleteEdges_iff_exists_walk]
  exact ⟨p, fun he => h (p.fst_mem_support_of_mem_edges he)⟩

/-- The corresponding assertion for the right endpoint. -/
theorem delete_reachable_right {N : Type} {T : SimpleGraph N} {s t a b : N}
    (p : T.Walk a b) (h : t ∉ p.support) :
    (T.deleteEdges {s(s, t)}).Reachable a b := by
  rw [SimpleGraph.reachable_deleteEdges_iff_exists_walk]
  exact ⟨p, fun he => h (p.snd_mem_support_of_mem_edges he)⟩

/-- If v is on the t-side of a tree edge and w is on the other side, an
occurrence subtree meeting both v and w contains t. -/
theorem auxiliary_at_separator {V N : Type} {G : SimpleGraph V}
    (D : TreeDecomposition (C2 G) N) {t s : N} (hts : D.tree.Adj t s)
    {v : V} (hvt : old v ∈ D.bag t) (hvs : old v ∉ D.bag s)
    (hws : ∀ b, apex ∈ D.bag b →
      (D.tree.deleteEdges {s(t, s)}).Reachable s b) (i : Bool) :
    aux v i ∈ D.bag t := by
  let H := D.tree.deleteEdges {s(t, s)}
  have hsep : ¬ H.Reachable t s :=
    SimpleGraph.isBridge_iff.mp
      ((SimpleGraph.isAcyclic_iff_forall_adj_isBridge.mp D.isTree.isAcyclic) hts)
  obtain ⟨a, hva, hxa⟩ := D.edge_covered (show (C2 G).Adj (old v) (aux v i) from rfl)
  obtain ⟨b, hwb, hxb⟩ := D.edge_covered (C2_apex_aux G v i)
  obtain ⟨p, hp⟩ := D.running (old v) t a hvt hva
  have hta : H.Reachable t a := delete_reachable_right p (fun hs => hvs (hp s hs))
  have hsb : H.Reachable s b := hws b hwb
  obtain ⟨q, hq⟩ := D.running (aux v i) a b hxa hxb
  have hab : ¬ H.Reachable a b := by
    intro h
    exact hsep (hta.trans (h.trans hsb.symm))
  have he := q.mem_edges_of_not_reachable_deleteEdges hab
  exact hq t (q.fst_mem_support_of_mem_edges he)

/-- A node is big when it contains k independent old vertices. -/
def Big {V N : Type} {G : SimpleGraph V}
    (D : TreeDecomposition (C2 G) N) (k : ℕ) (t : N) : Prop :=
  ∃ I : Finset V, Independent G I ∧
    (∀ v ∈ I, old v ∈ D.bag t) ∧ I.card = k

/-- Lemma 3 of the paper. The witness is an actual independent finset of size
k+1 in a bag. The case k = 0 is included, and the argument does not require the decomposition tree to be finite. -/
theorem lemma3 {V N : Type} {G : SimpleGraph V}
    (D : TreeDecomposition (C2 G) N) {k : ℕ}
    (hbig : ∃ t, Big D k t) :
    ∃ t J, Independent (C2 G) J ∧
      (∀ z ∈ J, z ∈ D.bag t) ∧ J.card = k + 1 := by
  classical
  by_cases hwbig : ∃ t, Big D k t ∧ apex ∈ D.bag t
  · obtain ⟨t, ⟨I, hI, hIt, hcard⟩, hwt⟩ := hwbig
    refine ⟨t, withApex I, withApex_independent hI, ?_, ?_⟩
    · intro z hz
      simp only [withApex, Finset.mem_insert, Finset.mem_image] at hz
      rcases hz with rfl | ⟨v, hv, rfl⟩
      · exact hwt
      · exact hIt v hv
    · rw [withApex_card, hcard]
  have hnotw : ∀ t, Big D k t → apex ∉ D.bag t := by
    intro t ht hw
    exact hwbig ⟨t, ht, hw⟩
  obtain ⟨r, hwr⟩ := D.vertex_covered (apex : CVertex V)
  have hex : ∃ n : ℕ, ∃ t, Big D k t ∧ D.tree.dist t r = n := by
    obtain ⟨t, ht⟩ := hbig
    exact ⟨D.tree.dist t r, t, ht, rfl⟩
  obtain ⟨t, htbig, htmin⟩ := Nat.find_spec hex
  have hminimal : ∀ s, Big D k s → D.tree.dist t r ≤ D.tree.dist s r := by
    intro s hs
    rw [htmin]
    exact Nat.find_min' hex ⟨s, hs, rfl⟩
  obtain ⟨I, hI, hIt, hcard⟩ := htbig
  have hwt : apex ∉ D.bag t := hnotw t ⟨I, hI, hIt, hcard⟩
  have htr : t ≠ r := by
    intro h
    exact hwt (h ▸ hwr)
  obtain ⟨p, hp, hplen⟩ := D.isTree.connected.exists_path_of_dist t r
  cases p with
  | nil => exact (htr rfl).elim
  | @cons t s r hts q =>
    have htsupp : t ∉ q.support := (SimpleGraph.Walk.cons_isPath_iff hts q).mp hp |>.2
    have hsnot : ¬ Big D k s := by
      intro hs
      have h₁ := hminimal s hs
      have h₂ := SimpleGraph.dist_le q
      simp only [SimpleGraph.Walk.length_cons] at hplen
      omega
    have hvex : ∃ v ∈ I, old v ∉ D.bag s := by
      by_contra h
      push Not at h
      exact hsnot ⟨I, hI, h, hcard⟩
    obtain ⟨v, hv, hvs⟩ := hvex
    have hsr : (D.tree.deleteEdges {s(t, s)}).Reachable s r :=
      delete_reachable_left q htsupp
    have hws : ∀ b, apex ∈ D.bag b →
        (D.tree.deleteEdges {s(t, s)}).Reachable s b := by
      intro b hwb
      obtain ⟨q', hq'⟩ := D.running apex r b hwr hwb
      have hrb := delete_reachable_left (t := s) q' (fun ht => hwt (hq' t ht))
      exact hsr.trans hrb
    have hx : ∀ i, aux v i ∈ D.bag t :=
      auxiliary_at_separator D hts (hIt v hv) hvs hws
    refine ⟨t, replaceByTwins I v, replaceByTwins_independent hI v, ?_, ?_⟩
    · intro z hz
      simp only [replaceByTwins, Finset.mem_insert, Finset.mem_image,
        Finset.mem_erase] at hz
      rcases hz with rfl | rfl | ⟨u, ⟨huv, hu⟩, rfl⟩
      · exact hx false
      · exact hx true
      · exact hIt u hu
    · rw [replaceByTwins_card hv, hcard]

/-! ## Restriction to the old graph -/

namespace TreeDecomposition

/-- Restrict all bags along the old-vertex embedding. -/
def restrictOld {V N : Type} {G : SimpleGraph V}
    (D : TreeDecomposition (C2 G) N) : TreeDecomposition G N where
  tree := D.tree
  isTree := D.isTree
  bag := fun t => {v | old v ∈ D.bag t}
  vertex_covered := fun v => D.vertex_covered (old v)
  edge_covered := fun h => D.edge_covered h
  running := fun v s t hs ht => D.running (old v) s t hs ht

end TreeDecomposition

/-- Every decomposition of G has a bag witnessing its minimum width. -/
theorem exists_large_bag {V N : Type} [Fintype V] [Fintype N]
    (G : SimpleGraph V) (D : TreeDecomposition G N) :
    ∃ t I, Independent G I ∧ (∀ v ∈ I, v ∈ D.bag t) ∧ alphaTw G ≤ I.card := by
  classical
  by_contra h
  push Not at h
  have hwidth : D.WidthAtMost (alphaTw G - 1) := by
    intro t I hI hIt
    have := h t I hI hIt
    omega
  have hle := alphaTw_le (G := G) ⟨N, inferInstance, D, hwidth⟩
  by_cases hz : alphaTw G = 0
  · have : Nonempty N := D.isTree.connected.nonempty
    let t : N := Classical.choice inferInstance
    have := h t ∅ (by simp [Independent]) (by simp)
    omega
  · omega

/-- The lower bound needs neither an upper-bound construction nor an optimal
choice of a decomposition of C2(G). -/
theorem alphaTw_lower {V : Type} [Fintype V] [Nonempty V] (G : SimpleGraph V) :
    alphaTw G + 1 ≤ alphaTw (C2 G) := by
  classical
  obtain ⟨N, hN, D, hD⟩ := alphaTw_spec (C2 G)
  let _ : Fintype N := hN
  obtain ⟨t, I, hI, hIt, hcard⟩ := exists_large_bag G D.restrictOld
  obtain ⟨s, J, hJ, hJs, hJcard⟩ := lemma3 D ⟨t, I, hI, hIt, rfl⟩
  have hbound := hD s J hJ hJs
  omega

/-! ## Adding an arbitrary family of leaves to a genuine tree -/

/-- Attach a leaf l to anchor l. There are no edges between two new leaves. -/
def leafGraph {N L : Type} (T : SimpleGraph N) (anchor : L → N) : SimpleGraph (N ⊕ L) where
  Adj a b := match a, b with
    | .inl s, .inl t => T.Adj s t
    | .inl s, .inr l => s = anchor l
    | .inr l, .inl t => anchor l = t
    | .inr _, .inr _ => False
  symm := by
    constructor
    intro a b h
    cases a <;> cases b
    · exact SimpleGraph.Adj.symm (G := T) h
    all_goals simp_all [eq_comm]
  loopless := by
    constructor
    intro a
    cases a
    · exact T.loopless.irrefl _
    · simp

/-- Inclusion of the old tree into its leaf extension. -/
def leafInclusion {N L : Type} (T : SimpleGraph N) (anchor : L → N) :
    T →g leafGraph T anchor where
  toFun := Sum.inl
  map_rel' := fun h => h

theorem leaf_neighbor_subsingleton {N L : Type} (T : SimpleGraph N)
    (anchor : L → N) (l : L) :
    ((leafGraph T anchor).neighborSet (Sum.inr l)).Subsingleton := by
  intro a ha b hb
  have ha' : a = Sum.inl (anchor l) := by
    cases a <;> simp_all [SimpleGraph.neighborSet, leafGraph]
  have hb' : b = Sum.inl (anchor l) := by
    cases b <;> simp_all [SimpleGraph.neighborSet, leafGraph]
  exact ha'.trans hb'.symm

/-- The core of a leaf extension is precisely the original vertex set. -/
def leafCore (N L : Type) : Set (N ⊕ L) := Set.range Sum.inl

noncomputable def leafCoreVertex {N L : Type} (z : leafCore N L) : N :=
  Classical.choose z.property

theorem leafCoreVertex_spec {N L : Type} (z : leafCore N L) :
    Sum.inl (leafCoreVertex z) = z.val := Classical.choose_spec z.property

/-- An induced graph on the core maps injectively to the original tree. -/
noncomputable def leafCoreHom {N L : Type} (T : SimpleGraph N) (anchor : L → N) :
    (leafGraph T anchor).induce (leafCore N L) →g T where
  toFun := leafCoreVertex
  map_rel' := by
    intro a b h
    change (leafGraph T anchor).Adj a.val b.val at h
    rw [← leafCoreVertex_spec a, ← leafCoreVertex_spec b] at h
    exact h

theorem leafCoreHom_injective {N L : Type} (T : SimpleGraph N) (anchor : L → N) :
    Function.Injective (leafCoreHom T anchor) := by
  intro a b h
  apply Subtype.ext
  calc
    a.val = Sum.inl (leafCoreVertex a) := (leafCoreVertex_spec a).symm
    _ = Sum.inl (leafCoreVertex b) := congrArg Sum.inl h
    _ = b.val := leafCoreVertex_spec b

/-- A leaf extension of a tree is a tree. This is proved from Mathlib IsTree,
not assumed as a field of the decomposition. -/
theorem leafGraph_isTree {N L : Type} {T : SimpleGraph N} (hT : T.IsTree)
    (anchor : L → N) : (leafGraph T anchor).IsTree := by
  have : Nonempty N := hT.connected.nonempty
  let π : N ⊕ L → N := Sum.elim id anchor
  have hreach : ∀ z : N ⊕ L,
      (leafGraph T anchor).Reachable z (Sum.inl (π z)) := by
    intro z
    cases z with
    | inl t => exact .refl _
    | inr l => exact SimpleGraph.Adj.reachable (show
        (leafGraph T anchor).Adj (Sum.inr l) (Sum.inl (anchor l)) from rfl)
  have hpre : (leafGraph T anchor).Preconnected := by
    intro a b
    have hab := SimpleGraph.Reachable.map (leafInclusion T anchor) (hT.connected (π a) (π b))
    exact (hreach a).trans (hab.trans (hreach b).symm)
  refine ⟨⟨hpre⟩, ?_⟩
  · intro z p hp
    cases z with
    | inr l =>
      exact hp.snd_ne_penultimate
        (leaf_neighbor_subsingleton T anchor l
          (p.adj_snd hp.not_nil) (p.adj_penultimate hp.not_nil).symm)
    | inl t =>
      have hcore : ∀ z ∈ p.support, z ∈ leafCore N L := by
        intro z hz
        cases z with
        | inl u => exact ⟨u, rfl⟩
        | inr l =>
          exact (hp.isTrail.not_mem_support_of_subsingleton_neighborSet
            (by simp) (by simp) (leaf_neighbor_subsingleton T anchor l) hz).elim
      let q := p.induce (leafCore N L) hcore
      have hq : q.IsCycle := by
        apply SimpleGraph.Walk.IsCycle.of_map
          (f := (SimpleGraph.Embedding.induce (leafCore N L)).toHom)
        simpa [q] using hp
      exact hT.isAcyclic (q.map (leafCoreHom T anchor))
        (hq.map (leafCoreHom_injective T anchor))

/-- Project a leaf to its attachment point, and keep a core node fixed. -/
def leafBase {N L : Type} (anchor : L → N) : N ⊕ L → N := Sum.elim id anchor

/-- Connectedness can be checked on the core if every included leaf has its
attachment point included. -/
theorem leafGraph_within {N L : Type} {T : SimpleGraph N} {anchor : L → N}
    {S : Set (N ⊕ L)}
    (hattach : ∀ l, Sum.inr l ∈ S → Sum.inl (anchor l) ∈ S)
    (hcore : ∀ s t, Sum.inl s ∈ S → Sum.inl t ∈ S →
      Within T {u | Sum.inl u ∈ S} s t)
    {a b : N ⊕ L} (ha : a ∈ S) (hb : b ∈ S) :
    Within (leafGraph T anchor) S a b := by
  have hbase : ∀ z, z ∈ S → Sum.inl (leafBase anchor z) ∈ S := by
    intro z hz
    cases z with
    | inl t => exact hz
    | inr l => exact hattach l hz
  have hto : ∀ z, z ∈ S → Within (leafGraph T anchor) S z
      (Sum.inl (leafBase anchor z)) := by
    intro z hz
    cases z with
    | inl t => exact Within.refl hz
    | inr l =>
      exact Within.edge (show (leafGraph T anchor).Adj (.inr l) (.inl (anchor l)) from rfl)
        hz (hattach l hz)
  obtain ⟨p, hp⟩ := hcore _ _ (hbase a ha) (hbase b hb)
  have hmiddle : Within (leafGraph T anchor) S
      (Sum.inl (leafBase anchor a)) (Sum.inl (leafBase anchor b)) := by
    refine ⟨p.map (leafInclusion T anchor), ?_⟩
    intro z hz
    obtain ⟨u, hu, rfl⟩ := List.mem_map.mp
      ((SimpleGraph.Walk.support_map (leafInclusion T anchor) p) ▸ hz :
        z ∈ p.support.map (leafInclusion T anchor))
    exact hp u hu
  exact (hto a ha).trans (hmiddle.trans (hto b hb).symm)

/-! ## The upper-bound tree decomposition -/

namespace TreeDecomposition

variable {V N : Type} {G : SimpleGraph V}

noncomputable def chosenBag (D : TreeDecomposition G N) (v : V) : N :=
  Classical.choose (D.vertex_covered v)

theorem mem_chosenBag (D : TreeDecomposition G N) (v : V) :
    v ∈ D.bag (D.chosenBag v) := Classical.choose_spec (D.vertex_covered v)

noncomputable def upperAnchor (D : TreeDecomposition G N) : V × Bool → N :=
  fun l => D.chosenBag l.1

/-- Core bags gain only w; a new leaf for x(v,i) gets {v,w,x(v,i)}. -/
def upperBag (D : TreeDecomposition G N) : N ⊕ (V × Bool) → Set (CVertex V)
  | .inl t => {z | (∃ v ∈ D.bag t, z = old v) ∨ z = apex}
  | .inr (v, i) => {old v, apex, aux v i}

@[simp] theorem upperBag_old_core (D : TreeDecomposition G N) (t : N) (v : V) :
    old v ∈ D.upperBag (.inl t) ↔ v ∈ D.bag t := by
  simp [upperBag]

@[simp] theorem upperBag_apex_core (D : TreeDecomposition G N) (t : N) :
    apex ∈ D.upperBag (.inl t) := by simp [upperBag]

@[simp] theorem upperBag_aux_core (D : TreeDecomposition G N) (t : N) (v : V) (i : Bool) :
    aux v i ∉ D.upperBag (.inl t) := by simp [upperBag]

@[simp] theorem upperBag_old_leaf (D : TreeDecomposition G N) (l : V × Bool) (v : V) :
    old v ∈ D.upperBag (.inr l) ↔ v = l.1 := by
  rcases l with ⟨u, i⟩
  simp [upperBag]

@[simp] theorem upperBag_apex_leaf (D : TreeDecomposition G N) (l : V × Bool) :
    apex ∈ D.upperBag (.inr l) := by
  rcases l with ⟨v, i⟩
  simp [upperBag]

@[simp] theorem upperBag_aux_leaf (D : TreeDecomposition G N)
    (l : V × Bool) (v : V) (i : Bool) :
    aux v i ∈ D.upperBag (.inr l) ↔ (v, i) = l := by
  rcases l with ⟨u, j⟩
  simp [upperBag, Prod.mk.injEq]

/-- The ordinary leaf construction for the upper bound. -/
noncomputable def liftC2 (D : TreeDecomposition G N) :
    TreeDecomposition (C2 G) (N ⊕ (V × Bool)) where
  tree := leafGraph D.tree D.upperAnchor
  isTree := leafGraph_isTree D.isTree D.upperAnchor
  bag := D.upperBag
  vertex_covered := by
    intro z
    rcases z with v | (u | ⟨v, i⟩)
    · obtain ⟨t, ht⟩ := D.vertex_covered v
      exact ⟨.inl t, by simpa using ht⟩
    · cases u
      have : Nonempty N := D.isTree.connected.nonempty
      exact ⟨.inl (Classical.choice inferInstance), by simp⟩
    · exact ⟨.inr (v, i), by simp⟩
  edge_covered := by
    intro a b hab
    rcases a with u | (u | ⟨u, i⟩) <;>
      rcases b with v | (v | ⟨v, j⟩)
    · obtain ⟨t, hut, hvt⟩ := D.edge_covered hab
      exact ⟨.inl t, by simpa using hut, by simpa using hvt⟩
    · exact hab.elim
    · change u = v at hab
      subst v
      exact ⟨.inr (u, j), by simp, by simp⟩
    · exact hab.elim
    · exact hab.elim
    · cases u
      exact ⟨.inr (v, j), by simp, by simp⟩
    · change u = v at hab
      subst v
      exact ⟨.inr (u, i), by simp, by simp⟩
    · cases v
      exact ⟨.inr (u, i), by simp, by simp⟩
    · exact hab.elim
  running := by
    intro z s t hs ht
    rcases z with v | (u | ⟨v, i⟩)
    · apply leafGraph_within (S := {r | old v ∈ D.upperBag r}) ?_ ?_ hs ht
      · intro l hl
        have hv : v = l.1 := (upperBag_old_leaf D l v).mp hl
        simp only [Set.mem_ofPred_eq, upperBag_old_core]
        rw [upperAnchor, hv]
        exact D.mem_chosenBag l.1
      · intro a b ha hb
        obtain ⟨p, hp⟩ := D.running v a b ((D.upperBag_old_core a v).mp ha) ((D.upperBag_old_core b v).mp hb)
        exact ⟨p, fun r hr => (D.upperBag_old_core r v).mpr (hp r hr)⟩
    · cases u
      apply leafGraph_within (S := {r | (apex : CVertex V) ∈ D.upperBag r}) ?_ ?_ hs ht
      · intro l hl
        simp
      · intro a b ha hb
        obtain ⟨p⟩ := D.isTree.connected a b
        exact ⟨p, by intro r hr; simp⟩
    · have hs' : s = .inr (v, i) := by
        cases s with
        | inl a => exact (upperBag_aux_core D a v i hs).elim
        | inr l => exact congrArg Sum.inr ((upperBag_aux_leaf D l v i).mp hs).symm
      have ht' : t = .inr (v, i) := by
        cases t with
        | inl a => exact (upperBag_aux_core D a v i ht).elim
        | inr l => exact congrArg Sum.inr ((upperBag_aux_leaf D l v i).mp ht).symm
      subst s
      subst t
      exact Within.refl hs

end TreeDecomposition

/-! ## Cardinal bounds for the two sorts of new bags -/

/-- Recover precisely the old vertices of a finset of C2(G). -/
noncomputable def oldPart {V : Type} [Fintype V] (J : Finset (CVertex V)) : Finset V := by
  classical
  exact Finset.univ.filter (fun v => old v ∈ J)

@[simp] theorem mem_oldPart {V : Type} [Fintype V] (J : Finset (CVertex V)) (v : V) :
    v ∈ oldPart J ↔ old v ∈ J := by
  classical
  simp [oldPart]

theorem oldPart_independent {V : Type} [Fintype V] {G : SimpleGraph V}
    {J : Finset (CVertex V)} (hJ : Independent (C2 G) J) :
    Independent G (oldPart J) := by
  intro u hu v hv huv
  exact hJ (old u) ((mem_oldPart J u).mp hu)
    (old v) ((mem_oldPart J v).mp hv) (Sum.inl_injective.ne huv)

theorem coreBag_card_bound {V N : Type} [Fintype V] {G : SimpleGraph V}
    (D : TreeDecomposition G N) {k : ℕ} (hD : D.WidthAtMost k)
    (t : N) (J : Finset (CVertex V)) (hJ : Independent (C2 G) J)
    (hbag : ∀ z ∈ J, z ∈ D.upperBag (.inl t)) : J.card ≤ k + 1 := by
  classical
  have hI : (oldPart J).card ≤ k := hD t (oldPart J) (oldPart_independent hJ) (by
    intro v hv
    exact (D.upperBag_old_core t v).mp (hbag (old v) ((mem_oldPart J v).mp hv)))
  have hsub : J ⊆ withApex (oldPart J) := by
    intro z hz
    rcases hbag z hz with ⟨v, hv, rfl⟩ | rfl
    · simp [withApex, hz]
    · simp [withApex]
  calc
    J.card ≤ (withApex (oldPart J)).card := Finset.card_le_card hsub
    _ = (oldPart J).card + 1 := withApex_card _
    _ ≤ k + 1 := Nat.add_le_add_right hI 1

/-- Every independent subset of {v,w,x(v,i)} has at most two vertices. -/
theorem leafBag_card_bound {V N : Type} {G : SimpleGraph V}
    (D : TreeDecomposition G N) (v : V) (i : Bool)
    (J : Finset (CVertex V)) (hJ : Independent (C2 G) J)
    (hbag : ∀ z ∈ J, z ∈ D.upperBag (.inr (v, i))) : J.card ≤ 2 := by
  classical
  by_cases hx : aux v i ∈ J
  · have hsub : J ⊆ {aux v i} := by
      intro z hz
      have hz' := hbag z hz
      simp only [TreeDecomposition.upperBag, Set.mem_insert_iff, Set.mem_singleton_iff] at hz'
      rcases hz' with rfl | rfl | rfl
      · exact (hJ (aux v i) hx (old v) hz (by simp) (by rfl)).elim
      · exact (hJ (aux v i) hx apex hz (by simp) (C2_aux_apex G v i)).elim
      · simp
    have := Finset.card_le_card hsub
    simp only [Finset.card_singleton] at this
    omega
  · have hsub : J ⊆ {old v, apex} := by
      intro z hz
      have hz' := hbag z hz
      simp only [TreeDecomposition.upperBag, Set.mem_insert_iff, Set.mem_singleton_iff] at hz'
      rcases hz' with rfl | rfl | rfl
      · simp
      · simp
      · exact (hx hz).elim
    have := Finset.card_le_card hsub
    simpa using this

theorem liftC2_width {V N : Type} [Fintype V] {G : SimpleGraph V}
    (D : TreeDecomposition G N) {k : ℕ} (hk : 1 ≤ k) (hD : D.WidthAtMost k) :
    D.liftC2.WidthAtMost (k + 1) := by
  intro t J hJ hbag
  cases t with
  | inl t => exact coreBag_card_bound D hD t J hJ hbag
  | inr l =>
    have := leafBag_card_bound D l.1 l.2 J hJ hbag
    omega

theorem alphaTw_upper {V : Type} [Fintype V] [Nonempty V] (G : SimpleGraph V) :
    alphaTw (C2 G) ≤ alphaTw G + 1 := by
  classical
  obtain ⟨N, hN, D, hD⟩ := alphaTw_spec G
  let _ : Fintype N := hN
  exact alphaTw_le ⟨N ⊕ (V × Bool), inferInstance, D.liftC2,
    liftC2_width D (alphaTw_pos G) hD⟩

/-- The alpha-treewidth part of Theorem 1. -/
theorem alphaTw_C2 {V : Type} [Fintype V] [Nonempty V] (G : SimpleGraph V) :
    alphaTw (C2 G) = alphaTw G + 1 :=
  Nat.le_antisymm (alphaTw_upper G) (alphaTw_lower G)

/-! ## A bag with at most one new vertex `x(v,i)` -/

/-- An independent set of C2(G) with at most `k` old vertices and at most one of the vertices `x(v,i)` has at most `k + 1`
elements, since `w` is adjacent to every `x(v,i)`. -/
theorem card_le_of_one_aux {V : Type} [Fintype V] {G : SimpleGraph V} {J : Finset (CVertex V)}
    (hJ : Independent (C2 G) J) (l : V × Bool) (hl : ∀ v i, aux v i ∈ J → (v, i) = l) {k : ℕ}
    (hk : (oldPart J).card ≤ k) : J.card ≤ k + 1 := by
  classical
  obtain ⟨u, j⟩ := l
  have key : ∃ z : CVertex V, J ⊆ insert z ((oldPart J).image old) := by
    by_cases hx : aux u j ∈ J
    · refine ⟨aux u j, fun z hz => ?_⟩
      rcases z with v | (v | ⟨v, i⟩)
      · exact mem_insert_of_mem (mem_image_of_mem _ ((mem_oldPart J v).mpr hz))
      · exact (hJ _ hx _ hz (by simp) (C2_aux_apex G u j)).elim
      · rw [show Sum.inr (Sum.inr (v, i)) = (aux u j : CVertex V) by rw [hl v i hz]]
        exact mem_insert_self _ _
    · refine ⟨apex, fun z hz => ?_⟩
      rcases z with v | (v | ⟨v, i⟩)
      · exact mem_insert_of_mem (mem_image_of_mem _ ((mem_oldPart J v).mpr hz))
      · exact mem_insert_self _ _
      · have h := hl v i hz
        rw [Prod.mk.injEq] at h
        obtain ⟨rfl, rfl⟩ := h
        exact (hx hz).elim
  obtain ⟨z, hz⟩ := key
  have h1 := card_le_card hz
  have h2 := card_insert_le z ((oldPart J).image old)
  have h3 := card_image_le (s := oldPart J) (f := (old : V → CVertex V))
  omega

/-! ## Pathwidth -/

/-- A path decomposition: the bags are indexed by the nodes of a path in their order, every vertex occurs, every edge is
covered, and the nodes whose bags contain a given vertex are consecutive. -/
structure PathDecomposition {V : Type} (G : SimpleGraph V) (N : Type) [LinearOrder N] where
  bag : N → Set V
  vertex_covered : ∀ v, ∃ t, v ∈ bag t
  edge_covered : ∀ {u v}, G.Adj u v → ∃ t, u ∈ bag t ∧ v ∈ bag t
  running : ∀ v s t r, s ≤ t → t ≤ r → v ∈ bag s → v ∈ bag r → v ∈ bag t

/-- There is a path decomposition with `n` bags, for some `n`, in which all bag independence numbers are at most `k`. -/
def HasAlphaPathWidth {V : Type} (G : SimpleGraph V) (k : ℕ) : Prop :=
  ∃ n : ℕ, ∃ D : PathDecomposition G (Fin n), ∀ t I, Independent G I → (∀ v ∈ I, v ∈ D.bag t) → I.card ≤ k

theorem hasAlphaPathWidth_exists {V : Type} [Fintype V] (G : SimpleGraph V) : ∃ k, HasAlphaPathWidth G k :=
  ⟨Fintype.card V, 1, ⟨fun _ => Set.univ, fun _ => ⟨0, trivial⟩, fun _ => ⟨0, trivial, trivial⟩,
    fun _ _ _ _ _ _ _ _ => trivial⟩, fun _ I _ _ => card_le_card (subset_univ I)⟩

/-- The alpha-pathwidth. -/
noncomputable def alphaPw {V : Type} [Fintype V] (G : SimpleGraph V) : ℕ := by
  classical
  exact Nat.find (hasAlphaPathWidth_exists G)

theorem alphaPw_spec {V : Type} [Fintype V] (G : SimpleGraph V) : HasAlphaPathWidth G (alphaPw G) := by
  classical
  exact Nat.find_spec (hasAlphaPathWidth_exists G)

theorem alphaPw_le {V : Type} [Fintype V] {G : SimpleGraph V} {k : ℕ} (h : HasAlphaPathWidth G k) : alphaPw G ≤ k := by
  classical
  exact Nat.find_min' (hasAlphaPathWidth_exists G) h

theorem pathGraph_isAcyclic (n : ℕ) : (pathGraph n).IsAcyclic := by
  rw [isAcyclic_iff_forall_adj_isBridge]
  have key : ∀ u v : Fin n, u.val + 1 = v.val → ¬ ((pathGraph n).deleteEdges {s(u, v)}).Reachable u v := by
    rintro u v huv ⟨p⟩
    have h : ∀ {a b : Fin n} (_ : ((pathGraph n).deleteEdges {s(u, v)}).Walk a b), a ≤ u → b ≤ u := by
      intro a b p
      induction p with
      | nil => exact id
      | @cons a c b hac _ ih =>
        intro hau
        apply ih
        rw [deleteEdges_adj, pathGraph_adj] at hac
        obtain ⟨h1, h2⟩ := hac
        by_contra hcu
        apply h2
        have e1 : a = u := by apply Fin.ext; rw [Fin.le_def] at hau hcu; omega
        have e2 : c = v := by apply Fin.ext; rw [Fin.le_def] at hau hcu; omega
        rw [e1, e2]; rfl
    have := h p le_rfl
    rw [Fin.le_def] at this; omega
  intro u v h
  rw [isBridge_iff]
  rcases pathGraph_adj.mp h with h | h
  · exact key u v h
  · intro h'
    rw [Sym2.eq_swap] at h'
    exact key v u h h'.symm

theorem pathGraph_within {n : ℕ} {S : Set (Fin n)} (d : ℕ) : ∀ i j : Fin n, i.val + d = j.val →
    (∀ l, i ≤ l → l ≤ j → l ∈ S) → Within (pathGraph n) S i j := by
  induction d with
  | zero =>
    intro i j h hS
    obtain rfl : i = j := Fin.ext h
    exact Within.refl (hS i le_rfl le_rfl)
  | succ d ih =>
    intro i j h hS
    have hi : i.val + 1 < n := by omega
    have h1 : i ≤ ⟨i.val + 1, hi⟩ := Fin.le_def.mpr (Nat.le_succ _)
    have h2 : (⟨i.val + 1, hi⟩ : Fin n) ≤ j := Fin.le_def.mpr (by simp only; omega)
    exact (Within.edge (pathGraph_adj.mpr (Or.inl rfl)) (hS i le_rfl (h1.trans h2)) (hS _ h1 h2)).trans
      (ih _ j (by simp only; omega) fun l h3 h4 => hS l (h1.trans h3) h4)

namespace PathDecomposition

variable {V : Type} {G : SimpleGraph V}

/-- A path decomposition is a tree decomposition whose tree is a path. -/
def toTree {n : ℕ} (hn : 0 < n) (D : PathDecomposition G (Fin n)) : TreeDecomposition G (Fin n) where
  tree := pathGraph n
  isTree := ⟨by obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'; exact pathGraph_connected m, pathGraph_isAcyclic n⟩
  bag := D.bag
  vertex_covered := D.vertex_covered
  edge_covered := D.edge_covered
  running := by
    have h : ∀ v (s t : Fin n), s ≤ t → v ∈ D.bag s → v ∈ D.bag t → Within (pathGraph n) {r | v ∈ D.bag r} s t :=
      fun v s t hst hs ht => pathGraph_within (t.val - s.val) s t (by rw [Fin.le_def] at hst; omega)
        fun l h1 h2 => D.running v s l t h1 h2 hs ht
    intro v s t hs ht
    rcases le_total s t with hst | hst
    · exact h v s t hst hs ht
    · exact (h v t s hst ht hs).symm

def restrictOld {N : Type} [LinearOrder N] (D : PathDecomposition (C2 G) N) : PathDecomposition G N where
  bag := fun t => {v | old v ∈ D.bag t}
  vertex_covered := fun v => D.vertex_covered (old v)
  edge_covered := fun h => D.edge_covered h
  running := fun v => D.running (old v)

/-- The bags in a different numbering with the same order. -/
def reindex {N N' : Type} [LinearOrder N] [LinearOrder N'] (D : PathDecomposition G N) (e : N' ≃o N) :
    PathDecomposition G N' where
  bag := fun t => D.bag (e t)
  vertex_covered := fun v => by
    obtain ⟨t, ht⟩ := D.vertex_covered v
    exact ⟨e.symm t, by simpa using ht⟩
  edge_covered := fun h => by
    obtain ⟨t, ht⟩ := D.edge_covered h
    exact ⟨e.symm t, by simpa using ht⟩
  running := fun v s t r h1 h2 => D.running v _ _ _ (e.monotone h1) (e.monotone h2)

/-- The path decomposition of C2(G) for the upper bound. Every bag of `D` is repeated once for each `l = (v,i)`, in the order given
by a numbering `e`. All bags get `w`, and `x(v,i)` is added to the copy with the number of `(v,i)` of one bag that contains `v`. -/
noncomputable def liftC2 {N : Type} [LinearOrder N] {m : ℕ} (D : PathDecomposition G N) (e : V × Bool ≃ Fin m)
    (l₀ : V × Bool) : PathDecomposition (C2 G) (N ×ₗ Fin m) where
  bag := fun p => {z | match z with
    | .inl v => v ∈ D.bag (ofLex p).1
    | .inr (.inl _) => True
    | .inr (.inr l) => p = toLex (Classical.choose (D.vertex_covered l.1), e l)}
  vertex_covered := by
    rintro (v | (_ | l))
    · obtain ⟨t, ht⟩ := D.vertex_covered v
      exact ⟨toLex (t, e l₀), ht⟩
    · exact ⟨toLex (Classical.choose (D.vertex_covered l₀.1), e l₀), trivial⟩
    · exact ⟨_, rfl⟩
  edge_covered := by
    have hc := fun v => Classical.choose_spec (D.vertex_covered v)
    rintro (u | (u | ⟨u, i⟩)) (v | (v | ⟨v, j⟩)) hab
    · obtain ⟨t, h1, h2⟩ := D.edge_covered hab
      exact ⟨toLex (t, e l₀), h1, h2⟩
    · exact hab.elim
    · change u = v at hab
      subst hab
      exact ⟨toLex (_, e (u, j)), hc u, rfl⟩
    · exact hab.elim
    · exact hab.elim
    · exact ⟨_, trivial, rfl⟩
    · change u = v at hab
      subst hab
      exact ⟨toLex (_, e (u, i)), rfl, hc u⟩
    · exact ⟨_, rfl, trivial⟩
    · exact hab.elim
  running := by
    rintro (v | (_ | l)) s t r h1 h2 hs hr
    · exact D.running v _ _ _ (Prod.Lex.monotone_fst_ofLex h1) (Prod.Lex.monotone_fst_ofLex h2) hs hr
    · trivial
    · change s = _ at hs
      change r = _ at hr
      change t = _
      exact le_antisymm (hr ▸ h2) (hs ▸ h1)

end PathDecomposition

theorem alphaPw_pos {V : Type} [Fintype V] [Nonempty V] (G : SimpleGraph V) : 1 ≤ alphaPw G := by
  obtain ⟨n, D, hD⟩ := alphaPw_spec G
  obtain ⟨v⟩ := ‹Nonempty V›
  obtain ⟨t, ht⟩ := D.vertex_covered v
  simpa using hD t {v} (by simp [Independent]) (by simpa using ht)

theorem alphaPw_lower {V : Type} [Fintype V] [Nonempty V] (G : SimpleGraph V) : alphaPw G + 1 ≤ alphaPw (C2 G) := by
  obtain ⟨n, D, hD⟩ := alphaPw_spec (C2 G)
  have hn : 0 < n := by
    obtain ⟨t, _⟩ := D.vertex_covered apex
    exact t.pos
  have h : ∃ t I, Independent G I ∧ (∀ v ∈ I, old v ∈ D.bag t) ∧ alphaPw G ≤ I.card := by
    by_contra h
    push Not at h
    have h1 := alphaPw_le (G := G) (k := alphaPw G - 1) ⟨n, D.restrictOld, fun t I hI hIt => by
      have := h t I hI hIt
      omega⟩
    have := alphaPw_pos G
    omega
  obtain ⟨t, I, hI, hIt, hcard⟩ := h
  obtain ⟨s, J, hJ, hJs, hJcard⟩ := lemma3 (D.toTree hn) ⟨t, I, hI, hIt, rfl⟩
  have := hD s J hJ hJs
  omega

theorem alphaPw_upper {V : Type} [Fintype V] [Nonempty V] (G : SimpleGraph V) : alphaPw (C2 G) ≤ alphaPw G + 1 := by
  obtain ⟨n, D, hD⟩ := alphaPw_spec G
  obtain ⟨v₀⟩ := ‹Nonempty V›
  let e := Fintype.equivFin (V × Bool)
  let D' := D.liftC2 e (v₀, false)
  let _ : Fintype (Fin n ×ₗ Fin (Fintype.card (V × Bool))) := inferInstanceAs (Fintype (Fin n × Fin _))
  refine alphaPw_le ⟨_, D'.reindex (monoEquivOfFin _ rfl), fun t J hJ hJt => ?_⟩
  generalize monoEquivOfFin (Fin n ×ₗ Fin (Fintype.card (V × Bool))) rfl = f at hJt
  refine card_le_of_one_aux hJ (e.symm (ofLex (f t)).2) (fun v i h => ?_)
    (hD (ofLex (f t)).1 _ (oldPart_independent hJ) fun v hv => hJt _ ((mem_oldPart J v).mp hv))
  have h1 : f t = toLex (_, e (v, i)) := hJt _ h
  rw [h1]
  exact (e.symm_apply_apply _).symm

/-- The alpha-pathwidth part of Theorem 1. -/
theorem alphaPw_C2 {V : Type} [Fintype V] [Nonempty V] (G : SimpleGraph V) : alphaPw (C2 G) = alphaPw G + 1 :=
  Nat.le_antisymm (alphaPw_upper G) (alphaPw_lower G)

/-! ## Treedepth -/

/-- A treedepth decomposition: a rooted forest on the vertex set in which the ends of every edge are comparable. The forest is
given by its order, `le u v` if `u` is `v` or an ancestor of `v`. An order on a finite set belongs to a rooted forest if and only
if the elements below each element form a chain. -/
structure TreedepthDecomposition {V : Type} (G : SimpleGraph V) where
  le : V → V → Prop
  refl : ∀ u, le u u
  trans : ∀ {u v w}, le u v → le v w → le u w
  antisymm : ∀ {u v}, le u v → le v u → u = v
  chain : ∀ {u v w}, le u w → le v w → le u v ∨ le v u
  edge : ∀ {u v}, G.Adj u v → le u v ∨ le v u

/-- There is a treedepth decomposition in which the independent subsets of the root-to-leaf paths have at most `k` elements. The
condition is stated for the path from a root to any vertex `y`; each of these is part of a root-to-leaf path. -/
def HasAlphaTreedepth {V : Type} (G : SimpleGraph V) (k : ℕ) : Prop :=
  ∃ D : TreedepthDecomposition G, ∀ y I, Independent G I → (∀ v ∈ I, D.le v y) → I.card ≤ k

theorem hasAlphaTreedepth_exists {V : Type} [Fintype V] (G : SimpleGraph V) : ∃ k, HasAlphaTreedepth G k :=
  let e := Fintype.equivFin V
  ⟨Fintype.card V, ⟨fun u v => e u ≤ e v, fun _ => le_rfl, fun h h' => le_trans h h',
    fun h h' => e.injective (le_antisymm h h'), fun _ _ => le_total _ _, fun _ => le_total _ _⟩,
    fun _ I _ _ => card_le_card (subset_univ I)⟩

/-- The alpha-treedepth. -/
noncomputable def alphaTd {V : Type} [Fintype V] (G : SimpleGraph V) : ℕ := by
  classical
  exact Nat.find (hasAlphaTreedepth_exists G)

theorem alphaTd_spec {V : Type} [Fintype V] (G : SimpleGraph V) : HasAlphaTreedepth G (alphaTd G) := by
  classical
  exact Nat.find_spec (hasAlphaTreedepth_exists G)

theorem alphaTd_le {V : Type} [Fintype V] {G : SimpleGraph V} {k : ℕ} (h : HasAlphaTreedepth G k) : alphaTd G ≤ k := by
  classical
  exact Nat.find_min' (hasAlphaTreedepth_exists G) h

theorem alphaTd_pos {V : Type} [Fintype V] [Nonempty V] (G : SimpleGraph V) : 1 ≤ alphaTd G := by
  obtain ⟨D, hD⟩ := alphaTd_spec G
  obtain ⟨v⟩ := ‹Nonempty V›
  simpa using hD v {v} (by simp [Independent]) (by simpa using D.refl v)

namespace TreedepthDecomposition

variable {V : Type} {G : SimpleGraph V}

def restrictOld (D : TreedepthDecomposition (C2 G)) : TreedepthDecomposition G where
  le := fun u v => D.le (old u) (old v)
  refl := fun _ => D.refl _
  trans := D.trans
  antisymm := fun h h' => Sum.inl_injective (D.antisymm h h')
  chain := D.chain
  edge := fun h => D.edge (u := old _) (v := old _) h

/-- A non-empty set below one element has a largest element. -/
theorem exists_top (D : TreedepthDecomposition G) {y : V} {I : Finset V} (hI : I.Nonempty) :
    (∀ v ∈ I, D.le v y) → ∃ v ∈ I, ∀ u ∈ I, D.le u v := by
  classical
  induction hI using Finset.Nonempty.cons_induction with
  | singleton a => exact fun _ => ⟨a, by simp, by simpa using D.refl a⟩
  | cons a s ha hs ih =>
    intro h
    simp only [mem_cons, forall_eq_or_imp] at h
    obtain ⟨v, hv, hmax⟩ := ih h.2
    rcases D.chain h.1 (h.2 v hv) with h1 | h1
    · exact ⟨v, mem_cons_of_mem hv, by simpa using ⟨h1, hmax⟩⟩
    · exact ⟨a, mem_cons_self _ _, by simpa using ⟨D.refl a, fun u hu => D.trans (hmax u hu) h1⟩⟩

/-- `w` is put above all roots, that is below everything in the order, and the `x(v,i)` are leaves attached to `v`. -/
def liftC2 (D : TreedepthDecomposition G) : TreedepthDecomposition (C2 G) where
  le := fun a b => match a, b with
    | .inr (.inl _), _ => True
    | .inl u, .inl v => D.le u v
    | .inl u, .inr (.inr l) => D.le u l.1
    | .inr (.inr l), .inr (.inr l') => l = l'
    | _, _ => False
  refl := by
    rintro (v | (_ | l))
    · exact D.refl v
    · trivial
    · rfl
  trans := by
    rintro (u | (_ | l)) (v | (_ | l')) (w | (_ | l'')) h h'
    all_goals first
      | trivial
      | exact h.elim
      | exact h'.elim
      | exact D.trans h h'
      | (cases h'; exact h)
  antisymm := by
    rintro (u | (_ | l)) (v | (_ | l')) h h'
    all_goals first
      | rfl
      | exact h.elim
      | exact h'.elim
      | exact congrArg _ (D.antisymm h h')
      | exact congrArg _ (congrArg _ h)
  chain := by
    rintro (u | (_ | l)) (v | (_ | l')) (w | (_ | l'')) h h'
    all_goals first
      | exact Or.inl trivial
      | exact Or.inr trivial
      | exact h.elim
      | exact h'.elim
      | exact D.chain h h'
      | (cases h'; exact Or.inl h)
      | (cases h; exact Or.inr h')
  edge := by
    rintro (u | (_ | ⟨u, i⟩)) (v | (_ | ⟨v, j⟩)) h
    all_goals first
      | exact h.elim
      | exact Or.inl trivial
      | exact Or.inr trivial
      | exact D.edge h
      | (change u = v at h; subst h; exact Or.inl (D.refl u))
      | (change u = v at h; subst h; exact Or.inr (D.refl u))

end TreedepthDecomposition

theorem alphaTd_lower {V : Type} [Fintype V] [Nonempty V] (G : SimpleGraph V) : alphaTd G + 1 ≤ alphaTd (C2 G) := by
  classical
  obtain ⟨D, hD⟩ := alphaTd_spec (C2 G)
  have h : ∃ y I, Independent G I ∧ (∀ v ∈ I, D.restrictOld.le v y) ∧ alphaTd G ≤ I.card := by
    by_contra h
    push Not at h
    have h1 := alphaTd_le (G := G) (k := alphaTd G - 1) ⟨D.restrictOld, fun t I hI hIt => by
      have := h t I hI hIt
      omega⟩
    have := alphaTd_pos G
    omega
  obtain ⟨y, I, hI, hIy, hcard⟩ := h
  have hpos := alphaTd_pos G
  -- the largest element `v` of `I`
  obtain ⟨v, hv, hmax⟩ := D.restrictOld.exists_top (card_pos.mp (by omega)) hIy
  replace hmax : ∀ u ∈ I, D.le (old u) (old v) := hmax
  -- if `w` is comparable to `v`, then `w` can be added to `I`
  have hw : ∀ z, D.le apex z → D.le (old v) z → alphaTd G + 1 ≤ alphaTd (C2 G) := by
    intro z h1 h2
    have := hD z (withApex I) (withApex_independent hI) (by
      intro a ha
      simp only [withApex, mem_insert, mem_image] at ha
      rcases ha with rfl | ⟨u, hu, rfl⟩
      · exact h1
      · exact D.trans (hmax u hu) h2)
    rw [withApex_card] at this
    omega
  by_cases h1 : D.le apex (old v)
  · exact hw _ h1 (D.refl _)
  by_cases h2 : D.le (old v) apex
  · exact hw _ (D.refl _) h2
  -- otherwise both `x(v,i)` are ancestors of `v`
  have hx : ∀ i, D.le (aux v i) (old v) := by
    intro i
    rcases D.edge (show (C2 G).Adj (old v) (aux v i) from rfl) with h3 | h3
    · rcases D.edge (C2_aux_apex G v i) with h4 | h4
      · exact (h2 (D.trans h3 h4)).elim
      · exact ((D.chain h3 h4).elim h2 h1).elim
    · exact h3
  have := hD (old v) (replaceByTwins I v) (replaceByTwins_independent hI v) (by
    intro a ha
    simp only [replaceByTwins, mem_insert, mem_image, mem_erase] at ha
    rcases ha with rfl | rfl | ⟨u, ⟨_, hu⟩, rfl⟩
    · exact hx _
    · exact hx _
    · exact hmax u hu)
  rw [replaceByTwins_card hv] at this
  omega

theorem alphaTd_upper {V : Type} [Fintype V] [Nonempty V] (G : SimpleGraph V) : alphaTd (C2 G) ≤ alphaTd G + 1 := by
  obtain ⟨D, hD⟩ := alphaTd_spec G
  obtain ⟨v₀⟩ := ‹Nonempty V›
  refine alphaTd_le ⟨D.liftC2, fun y J hJ hJy => ?_⟩
  rcases y with v | (_ | l)
  · exact card_le_of_one_aux hJ (v₀, false) (fun u i h => (hJy _ h).elim)
      (hD v _ (oldPart_independent hJ) fun u hu => hJy _ ((mem_oldPart J u).mp hu))
  · exact card_le_of_one_aux hJ (v₀, false) (fun u i h => (hJy _ h).elim)
      (hD v₀ _ (oldPart_independent hJ) fun u hu => (hJy _ ((mem_oldPart J u).mp hu)).elim)
  · exact card_le_of_one_aux hJ l (fun u i h => hJy _ h)
      (hD l.1 _ (oldPart_independent hJ) fun u hu => hJy _ ((mem_oldPart J u).mp hu))

/-- The alpha-treedepth part of Theorem 1. -/
theorem alphaTd_C2 {V : Type} [Fintype V] [Nonempty V] (G : SimpleGraph V) : alphaTd (C2 G) = alphaTd G + 1 :=
  Nat.le_antisymm (alphaTd_upper G) (alphaTd_lower G)

end AlphaWidths

#print axioms AlphaWidths.lemma3
#print axioms AlphaWidths.alphaTw_C2
#print axioms AlphaWidths.alphaPw_C2
#print axioms AlphaWidths.alphaTd_C2
