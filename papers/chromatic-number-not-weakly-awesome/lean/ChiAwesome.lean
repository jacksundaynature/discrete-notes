import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Combinatorics.SimpleGraph.Clique
import Mathlib.Combinatorics.SimpleGraph.Coloring.Vertex
import Mathlib.Tactic

/-!
# The chromatic number has no weakly awesome hyperparameterisation

"The paper" is K. Bešter Štorgel, C. Dallard, V. Lozin, M. Milanič, V. Zamaraev, *Awesome graph parameters*,
arXiv:2511.05285v3. A basic hyperparameter (`Hyper`) assigns to every finite graph a family of sets of vertex sets. It gives a
graph parameter (`value`) and its independence variant (`alpha`).

- `W k`: the graph that arises from one vertex by `k` substitutions into the cycle of length five.
- `chi_le`: in every induced subgraph of `W k` the chromatic number is at most the square of the clique number.
- `alpha_ge`: for every basic hyperparameterisation of the chromatic number, the independence variant of `W k` is at least
  `(5/4)^(k/2)`.
- `not_weaklyAwesome`: no basic hyperparameterisation of the chromatic number is weakly awesome.
- `exists_isChi`: there is a basic hyperparameterisation of the chromatic number, so the last statement is not empty.
-/

namespace ChiAwesome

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

/-- Every class with polynomially clique-bounded `ρ` has bounded `α-ρ`. -/
def IsWeaklyAwesome (ρ : Hyper) : Prop :=
  ∀ 𝒢 : Set FinGraph, (∃ P : Polynomial ℕ, CliqueBounded ρ 𝒢 fun p => P.eval p) → ∃ m, ∀ G ∈ 𝒢, ρ.alpha G ≤ m

/-- `ρ` is a hyperparameterisation of the chromatic number. -/
def IsChi (ρ : Hyper) : Prop := ∀ G : FinGraph, (ρ.value G : ℕ∞) = G.graph.chromaticNumber

/-- The adjacency of the cycle of length five. -/
def C5 (i j : Fin 5) : Prop := j = i + 1 ∨ i = j + 1

/-- The substitution of `G` for every vertex of the cycle of length five. -/
def sub (G : FinGraph) : FinGraph where
  V := Fin 5 × G.V
  graph :=
    { Adj := fun p q => C5 p.1 q.1 ∨ (p.1 = q.1 ∧ G.graph.Adj p.2 q.2)
      symm := ⟨fun _ _ h => h.elim (fun h => Or.inl h.symm) fun h => Or.inr ⟨h.1.symm, h.2.symm⟩⟩
      loopless := ⟨fun p h => h.elim (fun h => by revert h; generalize p.1 = i; unfold C5; revert i; decide)
        fun h => G.graph.irrefl h.2⟩ }

/-- `W 0` is one vertex, and `W (k + 1)` is the substitution of `W k` into the cycle of length five. -/
def W : ℕ → FinGraph
  | 0 => { V := Unit, graph := ⊥ }
  | k + 1 => sub (W k)

/-! ## Lemmas on cliques and independent sets -/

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

/-! ## A lower bound for all hyperparameterisations -/

/-- Some set `X` with at least `ρ(G)` elements has independence number at most `α-ρ(G)`. -/
theorem exists_set (ρ : Hyper) (G : FinGraph) : ∃ X : Finset G.V, ρ.value G ≤ X.card ∧ G.alphaOn X ≤ ρ.alpha G := by
  unfold Hyper.value Hyper.alpha
  have hF := ρ.nonempty G
  have hne := ρ.mem_nonempty G
  cases ρ.opt with
  | minmax =>
    obtain ⟨H, hH, h⟩ := Nat.sInf_mem (hF.image fun H => sSup (G.alphaOn '' H))
    obtain ⟨X, hX, h1⟩ := Nat.sSup_mem ((hne H hH).image Finset.card) (Set.toFinite _).bddAbove
    refine ⟨X, ?_, ?_⟩
    · rw [h1]
      exact Nat.sInf_le (Set.mem_image_of_mem (fun H => sSup (Finset.card '' H)) hH)
    · exact (le_csSup (Set.toFinite _).bddAbove (Set.mem_image_of_mem G.alphaOn hX)).trans h.le
  | maxmin =>
    obtain ⟨H, hH, h⟩ := Nat.sSup_mem (hF.image fun H => sInf (Finset.card '' H)) (Set.toFinite _).bddAbove
    obtain ⟨X, hX, h1⟩ := Nat.sInf_mem ((hne H hH).image G.alphaOn)
    refine ⟨X, h.ge.trans (Nat.sInf_le (Set.mem_image_of_mem Finset.card hX)), ?_⟩
    rw [h1]
    exact le_csSup (Set.toFinite _).bddAbove (Set.mem_image_of_mem (fun H => sInf (G.alphaOn '' H)) hH)

/-! ## Weighted colourings of the cycle of length five -/

/-- After one colour is used for the first and the third vertex, the weights satisfy the bounds for `M` colours. -/
def Step (M a b c d e : ℕ) : Prop :=
  a - 1 + b ≤ M ∧ b + (c - 1) ≤ M ∧ c - 1 + d ≤ M ∧ d + e ≤ M ∧ e + (a - 1) ≤ M ∧ a - 1 + b + (c - 1) + d + e ≤ 2 * M

theorem step_zero {M a b c d e : ℕ} (h0 : a = 0) (h1 : a + b ≤ M + 1) (h2 : b + c ≤ M + 1) (h3 : c + d ≤ M + 1)
    (h4 : d + e ≤ M + 1) (h5 : e + a ≤ M + 1) (hs : a + b + c + d + e ≤ 2 * (M + 1)) :
    Step M b c d e a ∨ Step M c d e a b ∨ Step M e a b c d := by
  unfold Step
  subst h0
  rcases Nat.eq_zero_or_pos b with hb | hb
  · by_cases h : 0 < c ∧ 0 < e ∨ d = 0
    · right; left; omega
    · left; omega
  · rcases Nat.eq_zero_or_pos d with hd | hd
    · rcases Nat.eq_zero_or_pos e with he | he
      · left; omega
      · right; right; omega
    · left; omega

theorem step_all {M a b c d e : ℕ} (h1 : a + b ≤ M + 1) (h2 : b + c ≤ M + 1) (h3 : c + d ≤ M + 1)
    (h4 : d + e ≤ M + 1) (h5 : e + a ≤ M + 1) (hs : a + b + c + d + e ≤ 2 * (M + 1)) :
    Step M a b c d e ∨ Step M b c d e a ∨ Step M c d e a b ∨ Step M d e a b c ∨ Step M e a b c d := by
  by_cases ha : a = 0
  · have := step_zero ha h1 h2 h3 h4 h5 hs; tauto
  by_cases hb : b = 0
  · have := step_zero hb h2 h3 h4 h5 h1 (by omega); tauto
  by_cases hc : c = 0
  · have := step_zero hc h3 h4 h5 h1 h2 (by omega); tauto
  by_cases hd : d = 0
  · have := step_zero hd h4 h5 h1 h2 h3 (by omega); tauto
  by_cases he : e = 0
  · have := step_zero he h5 h1 h2 h3 h4 (by omega); tauto
  unfold Step
  by_cases k4 : d + e ≤ M
  · left; omega
  by_cases k5 : e + a ≤ M
  · right; left; omega
  by_cases k1 : a + b ≤ M
  · right; right; left; omega
  by_cases k2 : b + c ≤ M
  · right; right; right; left; omega
  right; right; right; right; omega

/-- If the weights of two consecutive vertices have sum at most `M`, and all weights together at most `2 M`, then there are sets
of colours below `M` with these sizes, disjoint for consecutive vertices. -/
theorem weighted : ∀ (M : ℕ) (w : Fin 5 → ℕ), (∀ i, w i + w (i + 1) ≤ M) → w 0 + w 1 + w 2 + w 3 + w 4 ≤ 2 * M →
    ∃ S : Fin 5 → Finset ℕ, (∀ i, (S i).card = w i) ∧ (∀ i, ∀ n ∈ S i, n < M) ∧ ∀ i, Disjoint (S i) (S (i + 1))
  | 0, w, h, _ => ⟨fun _ => ∅, fun i => by have := h i; simp; omega, by simp, by simp⟩
  | M + 1, w, h, hs => by
    obtain ⟨m, hm⟩ : ∃ m : Fin 5, Step M (w m) (w (m + 1)) (w (m + 2)) (w (m + 3)) (w (m + 4)) := by
      rcases step_all (h 0) (h 1) (h 2) (h 3) (h 4) hs with k | k | k | k | k
      exacts [⟨0, k⟩, ⟨1, k⟩, ⟨2, k⟩, ⟨3, k⟩, ⟨4, k⟩]
    set w' : Fin 5 → ℕ := fun i => if i = m ∨ i = m + 2 then w i - 1 else w i with hw'
    have e0 : w' m = w m - 1 := if_pos (Or.inl rfl)
    have e2 : w' (m + 2) = w (m + 2) - 1 := if_pos (Or.inr rfl)
    have e1 : w' (m + 1) = w (m + 1) := if_neg (by clear * - m; revert m; decide)
    have e3 : w' (m + 3) = w (m + 3) := if_neg (by clear * - m; revert m; decide)
    have e4 : w' (m + 4) = w (m + 4) := if_neg (by clear * - m; revert m; decide)
    obtain ⟨k1, k2, k3, k4, k5, k6⟩ := hm
    rw [← e0, ← e1] at k1
    rw [← e1, ← e2] at k2
    rw [← e2, ← e3] at k3
    rw [← e3, ← e4] at k4
    rw [← e4, ← e0] at k5
    rw [← e0, ← e1, ← e2, ← e3, ← e4] at k6
    clear_value w'
    obtain ⟨S, s1, s2, s3⟩ := weighted M w' (by
      intro i
      have : i = m ∨ i = m + 1 ∨ i = m + 2 ∨ i = m + 3 ∨ i = m + 4 := by clear * - i m; revert i m; decide
      rcases this with rfl | rfl | rfl | rfl | rfl
      · exact k1
      · rw [show m + 1 + 1 = m + 2 by clear * - m; revert m; decide]; exact k2
      · rw [show m + 2 + 1 = m + 3 by clear * - m; revert m; decide]; exact k3
      · rw [show m + 3 + 1 = m + 4 by clear * - m; revert m; decide]; exact k4
      · rw [show m + 4 + 1 = m by clear * - m; revert m; decide]; exact k5) (by
      clear hs h k1 k2 k3 k4 k5 e0 e1 e2 e3 e4 hw'
      fin_cases m <;> simp at k6 <;> omega)
    have hM : ∀ i, M ∉ S i := fun i hi => lt_irrefl _ (s2 i M hi)
    refine ⟨fun i => if (i = m ∨ i = m + 2) ∧ 0 < w i then insert M (S i) else S i, fun i => ?_, fun i n => ?_, fun i => ?_⟩
    · have := s1 i
      have h2 := congrFun hw' i
      dsimp only at h2 ⊢
      split_ifs with c
      · rw [card_insert_of_notMem (hM i), this, h2, if_pos c.1]; omega
      · rw [this, h2]; split_ifs with c'
        · have : ¬ 0 < w i := fun h => c ⟨c', h⟩
          omega
        · rfl
    · dsimp only
      split_ifs with c
      · intro hn
        rcases mem_insert.1 hn with rfl | hn
        · omega
        · exact (s2 i n hn).trans (Nat.lt_succ_self M)
      · exact fun hn => (s2 i n hn).trans (Nat.lt_succ_self M)
    · have key : (i = m ∨ i = m + 2) → ¬ (i + 1 = m ∨ i + 1 = m + 2) := by clear * - i m; revert i m; decide
      dsimp only
      split_ifs with c c' c'
      · exact absurd c'.1 (key c.1)
      · exact disjoint_insert_left.2 ⟨hM _, s3 i⟩
      · exact disjoint_insert_right.2 ⟨hM _, s3 i⟩
      · exact s3 i

theorem exists_inj {S : Finset ℕ} {n : ℕ} (h : S.card = n) :
    ∃ f : ℕ → ℕ, (∀ a < n, f a ∈ S) ∧ ∀ a < n, ∀ b < n, f a = f b → a = b := by
  refine ⟨fun a => if ha : a < n then S.orderEmbOfFin h ⟨a, ha⟩ else 0, fun a ha => ?_, fun a ha b hb hab => ?_⟩
  · simp only [ha, dif_pos]
    exact S.orderEmbOfFin_mem h _
  · simp only [ha, hb, dif_pos] at hab
    exact congrArg Fin.val ((S.orderEmbOfFin h).injective hab)

theorem squares_max {a b c d e p : ℕ} (hb : b ≤ a) (hc : c ≤ a) (hd : d ≤ a) (h1 : a + b ≤ p) (h3 : c + d ≤ p)
    (h5 : e + a ≤ p) : a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 + e ^ 2 ≤ 2 * p ^ 2 := by
  obtain ⟨y, rfl⟩ := Nat.exists_eq_add_of_le (show a ≤ p by omega)
  have hb' : b ≤ y := by omega
  have he' : e ≤ y := by omega
  have b2 : b ^ 2 ≤ y ^ 2 := Nat.pow_le_pow_left hb' 2
  have e2 : e ^ 2 ≤ y ^ 2 := Nat.pow_le_pow_left he' 2
  rcases le_total a y with h | h
  · have q1 : a ^ 2 ≤ a * y := by nlinarith
    have q2 : b ^ 2 ≤ a * y := by nlinarith
    have q3 : c ^ 2 ≤ a ^ 2 := Nat.pow_le_pow_left hc 2
    have q4 : d ^ 2 ≤ a ^ 2 := Nat.pow_le_pow_left hd 2
    nlinarith
  · have key : c ^ 2 + d ^ 2 ≤ a ^ 2 + y ^ 2 := by
      rcases le_total c y with hy | hy
      · have k1 : c ^ 2 ≤ y ^ 2 := Nat.pow_le_pow_left hy 2
        have k2 : d ^ 2 ≤ a ^ 2 := Nat.pow_le_pow_left hd 2
        omega
      · zify at h3 hc hy ⊢
        have k1 : (d : ℤ) ^ 2 ≤ (a + y - c) ^ 2 := pow_le_pow_left₀ (Int.natCast_nonneg d) (by linarith) 2
        nlinarith [mul_nonneg (sub_nonneg.2 hc) (sub_nonneg.2 hy)]
    have : y ^ 2 ≤ a * y := by nlinarith
    nlinarith

theorem squares {x : Fin 5 → ℕ} {p : ℕ} (h : ∀ i, x i + x (i + 1) ≤ p) :
    x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2 + x 3 ^ 2 + x 4 ^ 2 ≤ 2 * p ^ 2 := by
  have h0 : x 0 + x 1 ≤ p := h 0
  have h1 : x 1 + x 2 ≤ p := h 1
  have h2 : x 2 + x 3 ≤ p := h 2
  have h3 : x 3 + x 4 ≤ p := h 3
  have h4 : x 4 + x 0 ≤ p := h 4
  obtain ⟨m, hm⟩ := Finite.exists_max x
  have m0 := hm 0
  have m1 := hm 1
  have m2 := hm 2
  have m3 := hm 3
  have m4 := hm 4
  have hc : m = 0 ∨ m = 1 ∨ m = 2 ∨ m = 3 ∨ m = 4 := by clear * - m; revert m; decide
  rcases hc with rfl | rfl | rfl | rfl | rfl
  · exact squares_max m1 m2 m3 h0 h2 h4
  · have := squares_max m2 m3 m4 h1 h3 h0; omega
  · have := squares_max m3 m4 m0 h2 h4 h1; omega
  · have := squares_max m4 m0 m1 h3 h0 h2; omega
  · have := squares_max m0 m1 m2 h4 h1 h3; omega

/-! ## The chromatic number is at most the square of the clique number -/

/-- Every set `X` of vertices contains a clique `K` such that `X` has a colouring with `|K|^2` colours. -/
def Quad (G : FinGraph) : Prop := ∀ X : Finset G.V, ∃ K ⊆ X, (∀ x ∈ K, ∀ y ∈ K, x ≠ y → G.graph.Adj x y) ∧
  ∃ c : G.V → ℕ, (∀ x ∈ X, c x < K.card ^ 2) ∧ ∀ x ∈ X, ∀ y ∈ X, G.graph.Adj x y → c x ≠ c y

theorem quad_sub {G : FinGraph} (h : Quad G) : Quad (sub G) := by
  intro X
  choose K hKX hK c hc1 hc2 using fun i : Fin 5 => h (univ.filter fun v => ((i, v) : Fin 5 × G.V) ∈ X)
  have hc1' : ∀ i v, ((i, v) : Fin 5 × G.V) ∈ X → c i v < (K i).card ^ 2 := fun i v hv =>
    hc1 i v (mem_filter.2 ⟨mem_univ _, hv⟩)
  have hc2' : ∀ i v v', ((i, v) : Fin 5 × G.V) ∈ X → ((i, v') : Fin 5 × G.V) ∈ X → G.graph.Adj v v' → c i v ≠ c i v' :=
    fun i v v' hv hv' => hc2 i v (mem_filter.2 ⟨mem_univ _, hv⟩) v' (mem_filter.2 ⟨mem_univ _, hv'⟩)
  have hKX' : ∀ i, ∀ v ∈ K i, ((i, v) : Fin 5 × G.V) ∈ X := fun i v hv => (mem_filter.1 (hKX i hv)).2
  obtain ⟨m, hm⟩ := Finite.exists_max fun i : Fin 5 => (K i).card + (K (i + 1)).card
  let emb : Fin 5 → G.V ↪ (sub G).V := fun i => ⟨fun v => (i, v), fun _ _ h => (Prod.mk.inj h).2⟩
  have hne : m ≠ m + 1 := by clear * - m; revert m; decide
  have hcard : ((K m).map (emb m) ∪ (K (m + 1)).map (emb (m + 1))).card = (K m).card + (K (m + 1)).card := by
    rw [card_union_of_disjoint, card_map, card_map]
    rw [disjoint_left]
    intro p hp hp'
    obtain ⟨v, -, rfl⟩ := mem_map.1 hp
    obtain ⟨v', -, h'⟩ := mem_map.1 hp'
    exact hne (Prod.mk.inj h').1.symm
  obtain ⟨S, s1, s2, s3⟩ := weighted (((K m).card + (K (m + 1)).card) ^ 2) (fun i => (K i).card ^ 2)
    (fun i => by
      have : ((K i).card + (K (i + 1)).card) ^ 2 ≤ ((K m).card + (K (m + 1)).card) ^ 2 := Nat.pow_le_pow_left (hm i) 2
      change (K i).card ^ 2 + (K (i + 1)).card ^ 2 ≤ _
      refine le_trans ?_ this
      rw [add_sq]
      omega) (squares hm)
  choose f hf1 hf2 using fun i => exists_inj (s1 i)
  refine ⟨(K m).map (emb m) ∪ (K (m + 1)).map (emb (m + 1)), ?_, ?_, fun q => f q.1 (c q.1 q.2), ?_, ?_⟩
  · intro p hp
    rcases mem_union.1 hp with hp | hp <;> obtain ⟨v, hv, rfl⟩ := mem_map.1 hp
    exacts [hKX' _ v hv, hKX' _ v hv]
  · intro p hp q hq hpq
    rcases mem_union.1 hp with hp | hp <;> obtain ⟨v, hv, rfl⟩ := mem_map.1 hp <;>
      rcases mem_union.1 hq with hq | hq <;> obtain ⟨v', hv', rfl⟩ := mem_map.1 hq
    · exact Or.inr ⟨rfl, hK _ v hv v' hv' fun h => hpq (by rw [h])⟩
    · exact Or.inl (Or.inl rfl)
    · exact Or.inl (Or.inr rfl)
    · exact Or.inr ⟨rfl, hK _ v hv v' hv' fun h => hpq (by rw [h])⟩
  · rintro ⟨i, v⟩ hv
    rw [hcard]
    exact s2 i _ (hf1 i _ (hc1' i v hv))
  · rintro ⟨i, v⟩ hv ⟨j, v'⟩ hv' hadj heq
    have a1 := hf1 i _ (hc1' i v hv)
    have a2 := hf1 j _ (hc1' j v' hv')
    dsimp only at heq
    rcases hadj with (h | h) | ⟨h, h'⟩
    · dsimp only at h
      subst h
      rw [heq] at a1
      exact disjoint_left.1 (s3 i) a1 a2
    · dsimp only at h
      subst h
      rw [← heq] at a2
      exact disjoint_left.1 (s3 j) a2 a1
    · dsimp only at h h'
      subst h
      exact hc2' i v v' hv hv' h' (hf2 i _ (hc1' i v hv) _ (hc1' i v' hv') heq)

theorem quad_W : ∀ k, Quad (W k)
  | 0 => fun X => ⟨X, Subset.rfl, fun _ _ _ _ h => absurd rfl h, fun _ => 0,
      fun x hx => pow_pos (card_pos.2 ⟨x, hx⟩) 2, fun _ _ _ _ h => absurd rfl h.ne⟩
  | k + 1 => quad_sub (quad_W k)

/-- Step 4 of the report: `χ(H) ≤ ω(H)²` for every induced subgraph `H` of `W k`. -/
theorem chi_le (k : ℕ) (S : Finset (W k).V) :
    ((W k).ind S).graph.chromaticNumber ≤ ((((W k).ind S).omega ^ 2 : ℕ) : ℕ∞) := by
  obtain ⟨K, hKS, hK, c, h1, h2⟩ := quad_W k S
  have hc : ((W k).ind S).graph.Colorable (K.card ^ 2) :=
    ⟨SimpleGraph.Coloring.mk (fun x => ⟨c x.1, h1 x.1 x.2⟩) fun {x y} hxy he =>
      h2 x.1 x.2 y.1 y.2 hxy (congrArg Fin.val he)⟩
  refine hc.chromaticNumber_le.trans ?_
  exact_mod_cast Nat.pow_le_pow_left (FinGraph.card_le_omega hKS hK) 2

/-! ## The complement, independent sets and the chromatic number of `W k` -/

/-- `W k` is isomorphic to its complement. -/
theorem exists_compl : ∀ k, ∃ e : Equiv.Perm (W k).V, ∀ x y, (W k).graph.Adj (e x) (e y) ↔ x ≠ y ∧ ¬ (W k).graph.Adj x y
  | 0 => ⟨1, fun _ _ => ⟨fun h => absurd rfl h.ne, fun h => absurd rfl h.1⟩⟩
  | k + 1 => by
    obtain ⟨e, he⟩ := exists_compl k
    have hd : Function.Bijective fun i : Fin 5 => 2 * i := by decide
    refine ⟨(Equiv.ofBijective _ hd).prodCongr e, ?_⟩
    rintro ⟨i, v⟩ ⟨j, v'⟩
    have a1 : C5 (2 * i) (2 * j) ↔ i ≠ j ∧ ¬ C5 i j := by unfold C5; revert i j; decide
    have a2 : 2 * i = 2 * j ↔ i = j := hd.1.eq_iff
    have a3 : ¬ C5 i i := by unfold C5; clear * - i; revert i; decide
    change C5 (2 * i) (2 * j) ∨ (2 * i = 2 * j ∧ (W k).graph.Adj (e v) (e v')) ↔
      ((i, v) : Fin 5 × (W k).V) ≠ (j, v') ∧ ¬ (C5 i j ∨ (i = j ∧ (W k).graph.Adj v v'))
    have a4 : ((i, v) : Fin 5 × (W k).V) ≠ (j, v') ↔ ¬ (i = j ∧ v = v') := by rw [Ne, Prod.mk.injEq]
    rw [a1, a2, he, a4]
    by_cases hij : i = j
    · subst hij; tauto
    · tauto

/-- An independent set of `W k` has at most `2^k` elements. -/
theorem indep_card : ∀ k (I : Finset (W k).V), (∀ x ∈ I, ∀ y ∈ I, x ≠ y → ¬ (W k).graph.Adj x y) → I.card ≤ 2 ^ k
  | 0, I, _ => card_le_univ I
  | k + 1, I, hI => by
    let I' : Finset (Fin 5 × (W k).V) := I
    have h1 : (I'.image Prod.fst).card ≤ 2 := by
      have key : ∀ J : Finset (Fin 5), (∀ i ∈ J, ∀ j ∈ J, ¬ (j = i + 1 ∨ i = j + 1)) → J.card ≤ 2 := by decide
      refine key _ fun i hi j hj hij => ?_
      obtain ⟨p, hp, rfl⟩ := mem_image.1 hi
      obtain ⟨q, hq, rfl⟩ := mem_image.1 hj
      refine hI p hp q hq (fun h => ?_) (Or.inl hij)
      subst h
      revert hij; generalize p.1 = i; revert i; decide
    have h2 : I'.card ≤ 2 ^ k * (I'.image Prod.fst).card := by
      refine card_le_mul_card_image I' _ fun i _ => ?_
      rw [← card_image_of_injOn (f := Prod.snd) (s := I'.filter fun p => p.1 = i)]
      · refine indep_card k _ fun x hx y hy hxy hadj => ?_
        obtain ⟨p, hp, rfl⟩ := mem_image.1 hx
        obtain ⟨q, hq, rfl⟩ := mem_image.1 hy
        have p1 := (mem_filter.1 hp).2
        have q1 := (mem_filter.1 hq).2
        exact hI p (mem_filter.1 hp).1 q (mem_filter.1 hq).1 (fun h => hxy (by rw [h])) (Or.inr ⟨p1.trans q1.symm, hadj⟩)
      · intro p hp q hq hpq
        exact Prod.ext ((mem_filter.1 hp).2.trans (mem_filter.1 hq).2.symm) hpq
    have h3 : I'.card ≤ 2 ^ (k + 1) := by
      calc I'.card ≤ 2 ^ k * (I'.image Prod.fst).card := h2
        _ ≤ 2 ^ k * 2 := Nat.mul_le_mul_left _ h1
        _ = 2 ^ (k + 1) := (pow_succ 2 k).symm
    exact h3

theorem card_W : ∀ k, Fintype.card (W k).V = 5 ^ k
  | 0 => rfl
  | k + 1 => by
    have : Fintype.card (W (k + 1)).V = Fintype.card (Fin 5 × (W k).V) := rfl
    rw [this, Fintype.card_prod, Fintype.card_fin, card_W k, pow_succ, mul_comm]

/-- `W k` has no colouring with fewer than `(5/2)^k` colours. -/
theorem le_of_colorable {k n : ℕ} (h : (W k).graph.Colorable n) : 5 ^ k ≤ 2 ^ k * n := by
  obtain ⟨c⟩ := h
  have := card_le_mul_card_image_of_maps_to (s := (univ : Finset (W k).V)) (t := (univ : Finset (Fin n))) (f := c)
    (fun _ _ => mem_univ _) (2 ^ k) fun a _ => indep_card k _ fun x hx y hy _ hadj =>
      c.valid hadj ((mem_filter.1 hx).2.trans (mem_filter.1 hy).2.symm)
  rwa [card_univ, card_W, card_univ, Fintype.card_fin] at this

/-- Step 5 of the report: `|X| ≤ α(W_k[X])² 2^k`. -/
theorem card_le_alpha (k : ℕ) (X : Finset (W k).V) : X.card ≤ 2 ^ k * (W k).alphaOn X ^ 2 := by
  obtain ⟨e, he⟩ := exists_compl k
  obtain ⟨K, hKX, hK, c, h1, h2⟩ := quad_W k (X.map e.toEmbedding)
  have hKa : K.card ≤ (W k).alphaOn X := by
    rw [← card_map e.symm.toEmbedding]
    refine FinGraph.card_le_alphaOn (fun x hx => ?_) fun x hx y hy hxy hadj => ?_
    · obtain ⟨z, hz, rfl⟩ := mem_map.1 hx
      obtain ⟨x, hx', rfl⟩ := mem_map.1 (hKX hz)
      simpa using hx'
    · obtain ⟨z, hz, rfl⟩ := mem_map.1 hx
      obtain ⟨z', hz', rfl⟩ := mem_map.1 hy
      have := hK z hz z' hz' fun h => hxy (by rw [h])
      have h3 := (he (e.symm z) (e.symm z')).1 (by simpa using this)
      exact h3.2 hadj
  obtain ⟨e', he'⟩ : ∃ e' : Equiv.Perm (W k).V, ∀ x y, (W k).graph.Adj x y → x ≠ y ∧ ¬ (W k).graph.Adj (e' x) (e' y) :=
    ⟨e, fun x y h => ⟨h.ne, fun h' => ((he x y).1 h').2 h⟩⟩
  have hX : X.card ≤ 2 ^ k * (range (K.card ^ 2)).card := by
    refine card_le_mul_card_image_of_maps_to (f := fun x => c (e x)) (fun x hx => ?_) _ fun a _ => ?_
    · exact mem_range.2 (h1 _ (mem_map_of_mem _ hx))
    · rw [← card_map e.toEmbedding]
      refine indep_card k _ fun x hx y hy _ hadj => ?_
      obtain ⟨x, hx', rfl⟩ := mem_map.1 hx
      obtain ⟨y, hy', rfl⟩ := mem_map.1 hy
      obtain ⟨u1, u2⟩ := mem_filter.1 hx'
      obtain ⟨v1, v2⟩ := mem_filter.1 hy'
      exact h2 _ (mem_map_of_mem _ u1) _ (mem_map_of_mem _ v1) hadj (Eq.trans u2 v2.symm)
  rw [card_range] at hX
  exact hX.trans (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hKa 2))

/-! ## The theorem -/

theorem alpha_ge_nat {ρ : Hyper} (hρ : IsChi ρ) (k : ℕ) : 5 ^ k ≤ 4 ^ k * ρ.alpha (W k) ^ 2 := by
  obtain ⟨X, hX, hα⟩ := exists_set ρ (W k)
  have h1 : 5 ^ k ≤ 2 ^ k * ρ.value (W k) :=
    le_of_colorable (SimpleGraph.chromaticNumber_le_iff_colorable.1 (hρ (W k)).ge)
  calc 5 ^ k ≤ 2 ^ k * X.card := h1.trans (Nat.mul_le_mul_left _ hX)
    _ ≤ 2 ^ k * (2 ^ k * ρ.alpha (W k) ^ 2) :=
      Nat.mul_le_mul_left _ ((card_le_alpha k X).trans (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hα 2)))
    _ = 4 ^ k * ρ.alpha (W k) ^ 2 := by rw [← mul_assoc, ← mul_pow]; norm_num

/-- For every basic hyperparameterisation `ρ` of the chromatic number, `α-ρ(W k) ≥ (5/4)^(k/2)`. -/
theorem alpha_ge {ρ : Hyper} (hρ : IsChi ρ) (k : ℕ) : √((5 / 4 : ℝ) ^ k) ≤ ρ.alpha (W k) := by
  refine Real.sqrt_le_iff.2 ⟨Nat.cast_nonneg _, ?_⟩
  rw [div_pow, div_le_iff₀ (by positivity), mul_comm]
  exact_mod_cast alpha_ge_nat hρ k

/-- No basic hyperparameterisation of the chromatic number is weakly awesome. -/
theorem not_weaklyAwesome {ρ : Hyper} (hρ : IsChi ρ) : ¬ IsWeaklyAwesome ρ := by
  intro h
  obtain ⟨m, hm⟩ := h (Set.range W) ⟨Polynomial.X ^ 2, by
    rintro _ ⟨k, rfl⟩ S
    have := (hρ ((W k).ind S)).le.trans (chi_le k S)
    simpa using (by exact_mod_cast this : ρ.value ((W k).ind S) ≤ ((W k).ind S).omega ^ 2)⟩
  obtain ⟨k, hk⟩ := pow_unbounded_of_one_lt ((m : ℝ) ^ 2) (show (1 : ℝ) < 5 / 4 by norm_num)
  have h1 := Real.sqrt_le_iff.1 (alpha_ge hρ k)
  have h2 : (ρ.alpha (W k) : ℝ) ≤ m := by exact_mod_cast hm _ ⟨k, rfl⟩
  have h3 : (ρ.alpha (W k) : ℝ) ^ 2 ≤ (m : ℝ) ^ 2 := pow_le_pow_left₀ h1.1 h2 2
  linarith [h1.2]

/-- The set of all vertex sets with `χ(G)` elements gives a basic hyperparameterisation of the chromatic number. -/
theorem exists_isChi : ∃ ρ : Hyper, IsChi ρ := by
  have hc : ∀ G : FinGraph, ∃ X : Finset G.V, (X.card : ℕ∞) = G.graph.chromaticNumber := by
    intro G
    have h := G.graph.chromaticNumber_le_card
    obtain ⟨n, hn⟩ := ENat.ne_top_iff_exists.1 (ne_top_of_le_ne_top (ENat.natCast_ne_top _) h)
    rw [← hn] at h ⊢
    obtain ⟨X, -, hX⟩ := exists_subset_card_eq (s := (univ : Finset G.V)) (n := n) (by rw [card_univ]; exact_mod_cast h)
    exact ⟨X, by rw [hX]⟩
  have hiso : ∀ G G' : FinGraph, (G.graph ≃g G'.graph) → G.graph.chromaticNumber = G'.graph.chromaticNumber := by
    intro G G' e
    exact le_antisymm (SimpleGraph.chromaticNumber_mono_of_hom e.toHom) (SimpleGraph.chromaticNumber_mono_of_hom e.symm.toHom)
  refine ⟨{ opt := .minmax
            F := fun G => {{X | (X.card : ℕ∞) = G.graph.chromaticNumber}}
            nonempty := fun G => ⟨_, rfl⟩
            mem_nonempty := ?_
            iso := ?_ }, ?_⟩
  · rintro G _ rfl
    exact hc G
  · rintro G G' e _ rfl
    refine Set.mem_singleton_iff.2 (Set.ext fun X => ⟨?_, fun hX => ?_⟩)
    · rintro ⟨X, hX, rfl⟩
      rw [Set.mem_ofPred_eq, card_map, ← hiso G G' e]
      exact hX
    · refine ⟨X.map e.symm.toEquiv.toEmbedding, ?_, ?_⟩
      · rw [Set.mem_ofPred_eq, card_map, hiso G G' e]
        exact hX
      · ext x
        simp only [mem_map]
        constructor
        · rintro ⟨_, ⟨y, hy, rfl⟩, rfl⟩
          exact (e.apply_symm_apply y).symm ▸ hy
        · exact fun hx => ⟨_, ⟨x, hx, rfl⟩, e.apply_symm_apply x⟩
  · intro G
    obtain ⟨X, hX⟩ := hc G
    rw [← hX]
    congr 1
    change sInf ((fun H : Set (Finset G.V) => sSup (Finset.card '' H)) '' {{X | (X.card : ℕ∞) = G.graph.chromaticNumber}}) = X.card
    rw [Set.image_singleton, csInf_singleton]
    have : Finset.card '' {X : Finset G.V | (X.card : ℕ∞) = G.graph.chromaticNumber} = {X.card} := by
      ext n
      constructor
      · rintro ⟨Y, hY, rfl⟩
        exact_mod_cast (show (Y.card : ℕ∞) = X.card from Eq.trans hY hX.symm)
      · rintro rfl
        exact ⟨X, hX, rfl⟩
    rw [this, csSup_singleton]

end ChiAwesome

#print axioms ChiAwesome.chi_le
#print axioms ChiAwesome.alpha_ge
#print axioms ChiAwesome.not_weaklyAwesome
#print axioms ChiAwesome.exists_isChi
