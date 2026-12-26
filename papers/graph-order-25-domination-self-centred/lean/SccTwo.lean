import Mathlib.Combinatorics.SimpleGraph.Diam
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic

/-!
# A counterexample of order 25 to a conjecture on domination in self-centred graphs

Conjecture 2.8 of Arumugam, Hegde and Kulamarva (arXiv:2401.02765v2): if `G` and its complement
both have radius and diameter 2, then the domination numbers of both are at most `⌈√n⌉`.

The rest of the file, after the first section, is new.
To use another graph, change `order`, `bound`, `masks` and `lists`.
-/

/-! ### Definitions copied from formal-papers and formal-papers-2024 -/

/- Attribution of the copied definitions.

`SimpleGraph.IsDominatingSet` and `SimpleGraph.dominationNumber` are from
`PaperLib/Combinatorics/Domination/Basic.lean`, and `SimpleGraph.IsCompSelfCentered` is from
`PaperLib/Combinatorics/Domination/Bounds.lean`, both in
https://github.com/google-deepmind/formal-papers, commit a83cc06f548cf3e81555fba2de928e8d66fbe8e5.
`SccTwoDominationConjecture` is from
`arxiv/2401.02765/Papers/arxiv_2401_02765/SufficiencyAndDecision.lean` in
https://github.com/google-deepmind/formal-papers-2024,
commit 386f845dce130a8604f86e8df99303918c544a9f.
Both repositories are by Google DeepMind, under the Apache License 2.0 (`LICENSE-formal-papers.txt`).
Changes: the attribute `@[expose]` was removed from the first two; `SccTwoDominationConjecture` was
taken out of the namespace `Papers.arxiv_2401_02765`; surrounding `section` and `variable` lines
were adapted. The definitions and their comments are otherwise unchanged.

The file `SufficiencyAndDecision.lean` has the following notice, which is kept here:

   Source paper attribution (adapted work):
   Adapted (AI-generated Lean 4 formalization) from: Subramanian Arumugam, Suresh Manjanath
   Hegde, Shashanka Kulamarva, "An improved upper bound for the domination number of a graph",
   arXiv:2401.02765, https://arxiv.org/abs/2401.02765, DOI:
   https://doi.org/10.1007/s12044-025-00850-5. Original paper copyright (c) 2024 the author(s),
   licensed under CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/), provided without
   warranties (see https://creativecommons.org/licenses/by/4.0/legalcode). Modifications:
   mathematical statements and proofs translated and formalized in Lean 4; no endorsement by the
   original authors is implied. See README.md.

"See README.md" in this notice refers to the README of the source project.
-/

namespace SimpleGraph

variable {V : Type*}

/-- A set `S` of vertices **dominates** `G` when every vertex lies in `S` or is adjacent to a
vertex of `S`. -/
def IsDominatingSet (G : SimpleGraph V) (S : Set V) : Prop :=
  ∀ v, v ∈ S ∨ ∃ s ∈ S, G.Adj v s

/-- The **domination number** $\gamma(G)$ of a finite graph `G`: the minimum cardinality of a
dominating set in `G`. Because `Finset.univ` always dominates, the infimum is over a nonempty set
of natural numbers. -/
noncomputable def dominationNumber [Fintype V] (G : SimpleGraph V) : ℕ :=
  sInf {k | k ≤ Fintype.card V ∧ ∃ S : Finset V, G.IsDominatingSet (S : Set V) ∧ S.card = k}

/-- A graph `G` is **complementary self-centered** with parameter `t`, written `G ∈ SCC(t)`, if
both `G` and `Gᶜ` are self-centered with radius and extended diameter equal to `t`. -/
def IsCompSelfCentered (G : SimpleGraph V) (t : ℕ) : Prop :=
  G.radius = t ∧ G.ediam = t ∧ Gᶜ.radius = t ∧ Gᶜ.ediam = t

end SimpleGraph

/-- Open conjecture on $2$-complementary self-centered graphs: every $G \in \mathrm{SCC}(2)$ of
order `n` satisfies $\gamma(G) \le \lceil\sqrt{n}\rceil$ and
$\gamma(\overline{G}) \le \lceil\sqrt{n}\rceil$. -/
def SccTwoDominationConjecture : Prop :=
  ∀ (n : ℕ) (G : SimpleGraph (Fin n)), G.IsCompSelfCentered 2 →
    G.dominationNumber ≤ Nat.ceil (Real.sqrt n) ∧
      Gᶜ.dominationNumber ≤ Nat.ceil (Real.sqrt n)

/-! ### General lemmas -/

namespace SccTwo

open SimpleGraph

/-- The largest number below `n` that is not in the set coded by `m`, if there is one. -/
def missing (n m : ℕ) : ℕ := Nat.log2 ((2 ^ n - 1) ^^^ m)

/-- `noCover n N L k m`: some vertex is outside the set coded by `m`, and this remains so after
adding any `k` of the sets `N s`. The search takes one missing vertex `u` and branches over the
list `L u`, which has to contain all `s` with `u` in `N s`. -/
def noCover (n : ℕ) (N : ℕ → ℕ) (L : ℕ → List ℕ) : ℕ → ℕ → Bool
  | 0, m => Nat.blt (missing n m) n && !m.testBit (missing n m)
  | k + 1, m => Nat.blt (missing n m) n && !m.testBit (missing n m) &&
      (L (missing n m)).all fun s => noCover n N L k (m ||| N s)

theorem noCover_sound {n : ℕ} {N : ℕ → ℕ} {L : ℕ → List ℕ}
    (hL : ∀ s u : Fin n, (N s).testBit u = true → (s : ℕ) ∈ L u) (k : ℕ) :
    ∀ m, noCover n N L k m = true → ∀ S : Finset (Fin n), S.card ≤ k →
      ¬ ∀ v : Fin n, m.testBit v = true ∨ ∃ s ∈ S, (N s).testBit v = true := by
  induction k with
  | zero =>
    intro m h S hS hc
    rw [noCover, Bool.and_eq_true, Bool.not_eq_true'] at h
    have hS0 : S = ∅ := Finset.card_eq_zero.mp (Nat.le_zero.mp hS)
    rcases hc ⟨missing n m, Nat.blt_eq.mp h.1⟩ with h1 | ⟨s, hs, _⟩
    · exact absurd (h1.symm.trans h.2) (by decide)
    · simp [hS0] at hs
  | succ k ih =>
    intro m h S hS hc
    rw [noCover, Bool.and_eq_true, Bool.and_eq_true, Bool.not_eq_true'] at h
    obtain ⟨⟨hu, hm1⟩, hm2⟩ := h
    rcases hc ⟨missing n m, Nat.blt_eq.mp hu⟩ with h1 | ⟨s, hs, hsu⟩
    · exact absurd (h1.symm.trans hm1) (by decide)
    · have h3 : noCover n N L k (m ||| N s) = true :=
        List.all_eq_true.mp hm2 s (hL s ⟨missing n m, Nat.blt_eq.mp hu⟩ hsu)
      refine ih _ h3 (S.erase s) (by rw [Finset.card_erase_of_mem hs]; omega) fun v => ?_
      rw [Nat.testBit_or, Bool.or_eq_true]
      rcases hc v with h4 | ⟨r, hr, hrv⟩
      · exact Or.inl (Or.inl h4)
      · by_cases hrs : r = s
        · exact Or.inl (Or.inr (hrs ▸ hrv))
        · exact Or.inr ⟨r, Finset.mem_erase.mpr ⟨hrs, hr⟩, hrv⟩

theorem lt_dominationNumber {n : ℕ} {G : SimpleGraph (Fin n)} {N : ℕ → ℕ} {L : ℕ → List ℕ} {k : ℕ}
    (hN : ∀ s v : Fin n, v = s ∨ G.Adj v s → (N s).testBit v = true)
    (hL : ∀ s u : Fin n, (N s).testBit u = true → (s : ℕ) ∈ L u)
    (h : noCover n N L k 0 = true) : k < G.dominationNumber := by
  have hne : {j | j ≤ Fintype.card (Fin n) ∧
      ∃ S : Finset (Fin n), G.IsDominatingSet (S : Set (Fin n)) ∧ S.card = j}.Nonempty :=
    ⟨_, le_rfl, Finset.univ, fun v => Or.inl (by simp), Finset.card_univ⟩
  obtain ⟨-, S, hS, hc⟩ := Nat.sInf_mem hne
  by_contra hlt
  have hk : S.card ≤ k := hc.trans_le (not_lt.mp hlt)
  refine noCover_sound hL k 0 h S hk fun v => Or.inr ?_
  rcases hS v with hv | ⟨s, hs, hvs⟩
  · exact ⟨v, Finset.mem_coe.mp hv, hN v v (Or.inl rfl)⟩
  · exact ⟨s, Finset.mem_coe.mp hs, hN s v (Or.inr hvs)⟩

theorem radius_ediam_eq_two {V : Type*} [Nonempty V] {G : SimpleGraph V}
    (h1 : ∀ u v, ∃ w, (G.Adj u w ∨ u = w) ∧ (G.Adj w v ∨ w = v))
    (h2 : ∀ u, ∃ v, ¬ (G.Adj u v ∨ u = v)) : G.radius = 2 ∧ G.ediam = 2 := by
  have hle : ∀ u v, G.edist u v ≤ 2 := fun u v => by
    obtain ⟨w, ha, hb⟩ := h1 u v
    calc G.edist u v ≤ G.edist u w + G.edist w v := G.edist_triangle
      _ ≤ 1 + 1 := add_le_add (edist_le_one_iff_adj_or_eq.mpr ha)
          (edist_le_one_iff_adj_or_eq.mpr hb)
      _ = 2 := one_add_one_eq_two
  have hecc : ∀ u, G.eccent u = 2 := fun u => by
    refine le_antisymm (iSup_le (hle u)) ?_
    obtain ⟨v, hv⟩ := h2 u
    have h3 : 1 < G.edist u v := not_le.mp fun h => hv (edist_le_one_iff_adj_or_eq.mp h)
    calc (2 : ℕ∞) = 1 + 1 := one_add_one_eq_two.symm
      _ ≤ G.edist u v := Order.add_one_le_of_lt h3
      _ ≤ G.eccent u := G.edist_le_eccent
  constructor
  · simp [radius, hecc]
  · simp [ediam, hecc]

/-! ### The graph -/

/-- The number of vertices. -/
abbrev order : ℕ := 25

/-- `⌈√order⌉`. -/
abbrev bound : ℕ := 5

/-- Bit `v` of the entry `u` says whether `v = u` or `v` is adjacent to `u`. -/
def masks : List ℕ :=
  [11141139, 21266439, 10027022, 19038236, 5570585, 19464800, 5406944, 10813888, 21627776,
    9732896, 18232320, 3958784, 6870016, 12692480, 25384960, 45642, 90292, 148809, 265874, 530725,
    1052244, 2103465, 4206930, 8413829, 16794922]

/-- The same data as lists: the closed neighbourhood of each vertex. -/
def lists : List (List ℕ) :=
  [[0, 1, 4, 17, 19, 21, 23],
    [0, 1, 2, 15, 18, 22, 24],
    [1, 2, 3, 16, 19, 20, 23],
    [2, 3, 4, 15, 17, 21, 24],
    [0, 3, 4, 16, 18, 20, 22],
    [5, 6, 9, 16, 19, 21, 24],
    [5, 6, 7, 15, 17, 20, 22],
    [6, 7, 8, 16, 18, 21, 23],
    [7, 8, 9, 17, 19, 22, 24],
    [5, 8, 9, 15, 18, 20, 23],
    [10, 12, 13, 17, 18, 20, 24],
    [11, 13, 14, 18, 19, 20, 21],
    [10, 12, 14, 15, 19, 21, 22],
    [10, 11, 13, 15, 16, 22, 23],
    [11, 12, 14, 16, 17, 23, 24],
    [1, 3, 6, 9, 12, 13, 15],
    [2, 4, 5, 7, 13, 14, 16],
    [0, 3, 6, 8, 10, 14, 17],
    [1, 4, 7, 9, 10, 11, 18],
    [0, 2, 5, 8, 11, 12, 19],
    [2, 4, 6, 9, 10, 11, 20],
    [0, 3, 5, 7, 11, 12, 21],
    [1, 4, 6, 8, 12, 13, 22],
    [0, 2, 7, 9, 13, 14, 23],
    [1, 3, 5, 8, 10, 14, 24]]

/-- The closed neighbourhood of a vertex, as a bit mask. -/
def nbhd (u : ℕ) : ℕ := masks.getD u 0

/-- The closed neighbourhood of a vertex, as a list. -/
def nbhdList (u : ℕ) : List ℕ := lists.getD u []

theorem nbhd_symm : ∀ u v : Fin order, (nbhd u).testBit v = (nbhd v).testBit u := by
  decide +kernel

/-- The counterexample. -/
def graph : SimpleGraph (Fin order) where
  Adj u v := u ≠ v ∧ (nbhd u).testBit v = true
  symm := ⟨fun u v h => ⟨h.1.symm, (nbhd_symm v u).trans h.2⟩⟩
  loopless := ⟨fun _ h => h.1 rfl⟩

instance : DecidableRel graph.Adj := fun u v =>
  inferInstanceAs (Decidable (u ≠ v ∧ (nbhd u).testBit v = true))

theorem graph_isCompSelfCentered : graph.IsCompSelfCentered 2 := by
  have h := radius_ediam_eq_two (G := graph) (by decide +kernel) (by decide +kernel)
  have h' := radius_ediam_eq_two (G := graphᶜ) (by decide +kernel) (by decide +kernel)
  exact ⟨h.1, h.2, h'.1, h'.2⟩

theorem bound_lt_dominationNumber : bound < graph.dominationNumber :=
  lt_dominationNumber (N := nbhd) (L := nbhdList) (by decide +kernel) (by decide +kernel)
    (by decide +kernel)

/-- The domination number is exactly 6. -/
theorem dominationNumber_graph : graph.dominationNumber = 6 := by
  refine le_antisymm (Nat.sInf_le ⟨by rw [Fintype.card_fin]; decide, {0, 1, 2, 15, 17, 21}, ?_, by decide⟩)
    bound_lt_dominationNumber
  have h : ∀ v : Fin order, v ∈ ({0, 1, 2, 15, 17, 21} : Finset (Fin order)) ∨
      ∃ s ∈ ({0, 1, 2, 15, 17, 21} : Finset (Fin order)), graph.Adj v s := by decide +kernel
  exact fun v => by simpa only [Finset.mem_coe] using h v

/-- Conjecture 2.8 of arXiv:2401.02765v2 is false. -/
theorem not_sccTwoDominationConjecture : ¬ SccTwoDominationConjecture := fun h => by
  have h1 := (h order graph graph_isCompSelfCentered).1
  have h2 : Nat.ceil (Real.sqrt (order : ℕ)) ≤ bound :=
    Nat.ceil_le.mpr (Real.sqrt_le_iff.mpr ⟨by positivity, by norm_num [order, bound]⟩)
  exact absurd (h1.trans h2) (not_le.mpr bound_lt_dominationNumber)

end SccTwo

#print axioms SccTwo.not_sccTwoDominationConjecture
#print axioms SccTwo.dominationNumber_graph
