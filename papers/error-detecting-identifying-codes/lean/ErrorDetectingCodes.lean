/-
Error-detecting identifying codes in cubic graphs.
Theorem 1 of AMR-2026-051 (`../paper.md`, the report in the parent folder).

Correspondence with Section 1 of the report:

* graphs are finite and simple                  : `G : SimpleGraph V` with `[Fintype V]`.
* `n = |V|`                                     : `Fintype.card V`.
* cubic                                         : `∀ v, G.degree v = 3`.
* `N[v]` (closed neighbourhood)                 : `N G v := insert v (G.neighborFinset v)`.
* `N[v] ∩ S`                                    : `I G S v`.
* DET:IC, conditions (D) and (I)                : `IsDET G S`. In (I),
  `(N[u] \ N[v]) ∩ S = (N[u] ∩ S) \ (N[v] ∩ S)`, which is `I G S u \ I G S v`.

The four parts of Theorem 1 (`amr051_theorem1`):
* `bound_cubic` : every DET:IC of a cubic graph has `18 n ≤ 25 |S|`.
* the family: for every `m ≥ 1` a connected cubic graph with `50 m` vertices and a DET:IC with
  `36 m` vertices. It is the `m`-fold cyclic cover `H50 m` of the graph `G50` with 50
  vertices of the report, along the edge 32-33 (Section 3: the copies of this edge are
  replaced by edges from 32 in copy `i` to 33 in copy `i + 1`); the code is the preimage of
  the code `S50`.
* the graph `G22` with 22 vertices and the code `S22` with 16 vertices (connected, cubic).
* `small_cubic` : if `n ≤ 20`, every DET:IC of a cubic graph has `3 n ≤ 4 |S|`.

The graphs and codes are those of `data/cubic_graphs.json` of the report. Their adjacency is
computed from adjacency lists; `G22_adj_iff` and `G50_adj_iff` show that it agrees with the
edge lists of the report. Cubicity, the size of the codes, the DET:IC property and the spanning
trees used for connectivity are checked by `decide +kernel`.

Proofs.
* `bound_cubic` is the case `d = 3` of the bound `18 n ≤ (6d+7) s` of AMR-2026-054 (`det_bound`),
  proved by a vertex-by-vertex discharging; this replaces the count (a)-(e) of Section 2.
* `det_cover` : the preimage of a DET:IC under a covering map is a DET:IC (Section 3), for
  the derived graph `cover G c hc` of any voltage assignment `c` in a finite abelian group.
* `small_cubic` : `n` is even, and for `n ≤ 20` the bound leaves only `n = 18, |S| = 13`,
  where the slack `25 |S| - 18 n` would be 1. This is excluded by `det_slack_ne_one`
  (Theorem 1 (a) of AMR-2026-058) instead of the case analysis of Section 3.
-/
import Mathlib

open Finset

set_option linter.unusedSectionVars false

namespace FTCodes

variable {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]

/-- The closed neighbourhood `N[v]`. -/
def N (v : V) : Finset V := insert v (G.neighborFinset v)

/-- `N_S[v] = N[v] ∩ S`. -/
def I (S : Finset V) (v : V) : Finset V := N G v ∩ S

/-- `x_v = |N_S[v]|`, as an integer. -/
def X (S : Finset V) (v : V) : ℤ := ((I G S v).card : ℤ)

/-- Neighbours of `u` that are detectors. -/
def nb (S : Finset V) (u : V) : Finset V := S.filter (G.Adj u)

/-- Error-detecting identifying code (DET:IC). -/
def IsDET (S : Finset V) : Prop :=
  (∀ v, 2 ≤ (I G S v).card) ∧
    ∀ u v, u ≠ v → 2 ≤ (I G S u \ I G S v).card ∨ 2 ≤ (I G S v \ I G S u).card

variable {G}

lemma mem_N {u v : V} : u ∈ N G v ↔ u = v ∨ G.Adj v u := by
  simp [N, SimpleGraph.mem_neighborFinset]

lemma mem_N_comm {u v : V} : u ∈ N G v ↔ v ∈ N G u := by
  rw [mem_N, mem_N, G.adj_comm v u]
  exact or_congr eq_comm Iff.rfl

lemma card_N (v : V) : (N G v).card = G.degree v + 1 := by
  rw [N, card_insert_of_notMem (by simp), SimpleGraph.card_neighborFinset_eq_degree]

lemma mem_nb {S : Finset V} {u w : V} : w ∈ nb G S u ↔ w ∈ S ∧ G.Adj u w := by
  simp [nb]

lemma mem_I_self {S : Finset V} {v : V} (hv : v ∈ S) : v ∈ I G S v := by
  simp [I, N, hv]

lemma mem_I_of_adj {S : Finset V} {v w : V} (hw : w ∈ S) (h : G.Adj v w) : w ∈ I G S v := by
  simp [I, N, hw, h]

lemma I_of_mem {S : Finset V} {u : V} (hu : u ∈ S) : I G S u = insert u (nb G S u) := by
  ext w
  simp only [I, N, nb, mem_inter, mem_insert, SimpleGraph.mem_neighborFinset, mem_filter]
  constructor
  · rintro ⟨h | h, hw⟩
    · exact Or.inl h
    · exact Or.inr ⟨hw, h⟩
  · rintro (rfl | ⟨hw, h⟩)
    · exact ⟨Or.inl rfl, hu⟩
    · exact ⟨Or.inr h, hw⟩

lemma X_of_mem {S : Finset V} {u : V} (hu : u ∈ S) : X G S u = (nb G S u).card + 1 := by
  rw [X, I_of_mem hu, card_insert_of_notMem (by simp [nb])]
  push_cast; ring

/-- Double count (1): `∑_v x_v = ∑_{u∈S} (deg u + 1)`. -/
lemma sum_card_I (S : Finset V) :
    ∑ v, (I G S v).card = ∑ u ∈ S, (G.degree u + 1) := by
  have h1 : ∀ v, (I G S v).card = ∑ u ∈ S, if u ∈ N G v then 1 else 0 := by
    intro v
    rw [sum_boole, Nat.cast_id]
    congr 1
    ext u
    simp [I, and_comm]
  simp_rw [h1]
  rw [sum_comm]
  refine sum_congr rfl fun u _ => ?_
  rw [← card_N, sum_boole, Nat.cast_id]
  congr 1
  ext v
  simp [mem_N_comm]

/-- (1) with the degree bound: `∑_v x_v ≤ (Δ+1) s`. -/
lemma sum_X_le (S : Finset V) (Δ : ℕ) (hΔ : ∀ v, G.degree v ≤ Δ) :
    ∑ v, X G S v ≤ ((Δ : ℤ) + 1) * S.card := by
  have h2 : ∑ u ∈ S, (G.degree u + 1) ≤ ∑ _u ∈ S, (Δ + 1) :=
    sum_le_sum fun u _ => by have := hΔ u; omega
  rw [sum_const, smul_eq_mul, ← sum_card_I] at h2
  have h3 : ((∑ v, (I G S v).card : ℕ) : ℤ) ≤ ((S.card * (Δ + 1) : ℕ) : ℤ) := by
    exact_mod_cast h2
  push_cast at h3
  simp only [X]
  linarith

/-- Double count over the edges of the subgraph induced by `S`. -/
lemma sum_nb (S : Finset V) (f : V → ℤ) :
    ∑ u ∈ S, ∑ w ∈ nb G S u, f w = ∑ w ∈ S, f w * (nb G S w).card := by
  simp only [nb, sum_filter]
  rw [sum_comm]
  refine sum_congr rfl fun w _ => ?_
  rw [← sum_filter, sum_const, nsmul_eq_mul, mul_comm]
  congr 3
  exact filter_congr fun u _ => G.adj_comm u w

lemma card_symmDiff_le (A B : Finset V) :
    (symmDiff A B).card ≤ (A \ B).card + (B \ A).card := by
  rw [Finset.symmDiff_def]
  exact card_union_le _ _

lemma card_sdiff_add_two {A B : Finset V} {a b : V} (hab : a ≠ b) (ha : a ∈ A) (hb : b ∈ A)
    (ha' : a ∈ B) (hb' : b ∈ B) : (A \ B).card + 2 ≤ A.card := by
  have h1 : ({a, b} : Finset V) ⊆ A ∩ B := by
    intro x hx
    rcases mem_insert.mp hx with rfl | hx
    · exact mem_inter.mpr ⟨ha, ha'⟩
    · rw [mem_singleton.mp hx]; exact mem_inter.mpr ⟨hb, hb'⟩
  have h2 := card_le_card h1
  rw [card_pair hab] at h2
  have := card_sdiff_add_card_inter A B
  omega

lemma card_sdiff_add_one {A B : Finset V} {a : V} (ha : a ∈ A) (ha' : a ∈ B) :
    (A \ B).card + 1 ≤ A.card := by
  have : 0 < (A ∩ B).card := card_pos.mpr ⟨a, mem_inter.mpr ⟨ha, ha'⟩⟩
  have := card_sdiff_add_card_inter A B
  omega

lemma sum_lin (s : Finset V) (f : V → ℤ) (a b : ℤ) :
    ∑ v ∈ s, (a * f v + b) = a * ∑ v ∈ s, f v + b * s.card := by
  rw [sum_add_distrib, ← mul_sum, sum_const, nsmul_eq_mul]; ring

/-! ### Error-detecting codes -/

theorem det_bound (S : Finset V) (hS : IsDET G S) (Δ : ℕ) (hΔ : ∀ v, G.degree v ≤ Δ) :
    18 * Fintype.card V ≤ (6 * Δ + 7) * S.card := by
  obtain ⟨h2, hdet⟩ := hS
  have hX2 : ∀ v, 2 ≤ X G S v := fun v => by rw [X]; exact_mod_cast h2 v
  -- (i): two sets with two elements are disjoint
  have conf1 : ∀ v₁ v₂, v₁ ≠ v₂ → X G S v₁ = 2 → X G S v₂ = 2 →
      ∀ c, c ∈ I G S v₁ → c ∈ I G S v₂ → False := by
    intro v₁ v₂ hne e1 e2 c hc1 hc2
    have a := card_sdiff_add_one hc1 hc2
    have b := card_sdiff_add_one hc2 hc1
    have := hdet v₁ v₂ hne
    rw [X] at e1 e2
    omega
  -- (ii): two adjacent detectors do not both have x ≤ 3
  have conf2 : ∀ u ∈ S, ∀ w ∈ nb G S u, X G S u ≤ 3 → X G S w ≤ 3 → False := by
    intro u hu w hw hu3 hw3
    obtain ⟨hwS, hadj⟩ := mem_nb.mp hw
    have hne : u ≠ w := G.ne_of_adj hadj
    have a := card_sdiff_add_two (A := I G S u) (B := I G S w) hne (mem_I_self hu)
      (mem_I_of_adj hwS hadj) (mem_I_of_adj hu hadj.symm) (mem_I_self hwS)
    have b := card_sdiff_add_two (A := I G S w) (B := I G S u) hne (mem_I_of_adj hu hadj.symm)
      (mem_I_self hwS) (mem_I_self hu) (mem_I_of_adj hwS hadj)
    have := hdet u w hne
    rw [X] at hu3 hw3
    omega
  -- n₂ ≤ s/2
  have hn2 : 2 * (univ.filter fun v => X G S v = 2).card ≤ S.card := by
    have hdisj : ((univ.filter fun v => X G S v = 2 : Finset V) : Set V).PairwiseDisjoint
        (I G S) := by
      intro v₁ hv₁ v₂ hv₂ hne
      have e1 : X G S v₁ = 2 := by simpa using hv₁
      have e2 : X G S v₂ = 2 := by simpa using hv₂
      exact disjoint_left.mpr fun c hc1 hc2 => conf1 v₁ v₂ hne e1 e2 c hc1 hc2
    have hsub : (univ.filter fun v => X G S v = 2).biUnion (I G S) ⊆ S :=
      biUnion_subset.mpr fun v _ => inter_subset_right
    have hc := card_biUnion hdisj
    have : ∑ v ∈ univ.filter (fun v => X G S v = 2), (I G S v).card
        = ∑ _v ∈ univ.filter (fun v => X G S v = 2), 2 :=
      sum_congr rfl fun v hv => by
        have h' : X G S v = 2 := (mem_filter.mp hv).2
        rw [X] at h'; omega
    rw [this, sum_const, smul_eq_mul] at hc
    have := card_le_card hsub
    omega
  -- ∑_{u∈S} e_u ≤ ∑_v x_v - 3n + n₂, with e_u = x_u - 3 for high detectors
  have hE : ∑ u ∈ S, (if 4 ≤ X G S u then X G S u - 3 else 0)
      ≤ ∑ v, (1 * X G S v + (-3)) + ∑ v, (if X G S v = 2 then (1 : ℤ) else 0) := by
    rw [← sum_add_distrib]
    calc _ ≤ ∑ v, (if 4 ≤ X G S v then X G S v - 3 else 0) :=
          sum_le_sum_of_subset_of_nonneg (subset_univ _) fun v _ _ => by split_ifs <;> linarith
      _ ≤ _ := sum_le_sum fun v _ => by have := hX2 v; split_ifs <;> omega
  rw [sum_lin, sum_boole, card_univ] at hE
  -- discharging: low detectors receive 2 in total from their (high) neighbours
  have point : ∀ u ∈ S,
      ∑ w ∈ nb G S u, (if X G S w = 2 then (2 : ℤ) else if X G S w = 3 then 1 else 0)
      ≤ 6 * (if 4 ≤ X G S u then X G S u - 3 else 0) + (-2)
        + 2 * (if X G S u ≤ 3 then 1 else 0) := by
    intro u hu
    have hc := X_of_mem (G := G) hu
    by_cases h : X G S u ≤ 3
    · have : ∑ w ∈ nb G S u,
          (if X G S w = 2 then (2 : ℤ) else if X G S w = 3 then 1 else 0) = 0 := by
        refine sum_eq_zero fun w hw => ?_
        by_cases hw3 : X G S w ≤ 3
        · exact (conf2 u hu w hw h hw3).elim
        · rw [if_neg (by omega), if_neg (by omega)]
      rw [this, if_neg (by omega), if_pos h]
      norm_num
    · have hle1 : ((nb G S u).filter fun w => X G S w = 2).card ≤ 1 := by
        refine card_le_one.mpr fun a ha b hb => ?_
        by_contra hab
        obtain ⟨ha1, ha2⟩ := mem_filter.mp ha
        obtain ⟨hb1, hb2⟩ := mem_filter.mp hb
        exact conf1 a b hab ha2 hb2 u (mem_I_of_adj hu (mem_nb.mp ha1).2.symm)
          (mem_I_of_adj hu (mem_nb.mp hb1).2.symm)
      have hb : ∑ w ∈ nb G S u,
          (if X G S w = 2 then (2 : ℤ) else if X G S w = 3 then 1 else 0)
          ≤ ∑ w ∈ nb G S u, (1 + if X G S w = 2 then (1 : ℤ) else 0) :=
        sum_le_sum fun w _ => by split_ifs <;> omega
      rw [sum_add_distrib, sum_const, sum_boole, nsmul_eq_mul, mul_one] at hb
      have hle1' : (((nb G S u).filter fun w => X G S w = 2).card : ℤ) ≤ 1 := by
        exact_mod_cast hle1
      rw [if_pos (by omega), if_neg h]
      linarith
  have hsum := sum_le_sum point
  rw [sum_nb] at hsum
  have hid : ∀ w ∈ S,
      (if X G S w = 2 then (2 : ℤ) else if X G S w = 3 then 1 else 0) * (nb G S w).card
      = 2 * (if X G S w ≤ 3 then 1 else 0) := by
    intro w hw
    have := X_of_mem (G := G) hw
    have := hX2 w
    split_ifs <;> omega
  rw [sum_congr rfl hid] at hsum
  have hs2 : ∑ u ∈ S, (6 * (if 4 ≤ X G S u then X G S u - 3 else 0) + (-2)
        + 2 * (if X G S u ≤ 3 then (1 : ℤ) else 0))
      = 6 * ∑ u ∈ S, (if 4 ≤ X G S u then X G S u - 3 else 0) + (-2) * S.card
        + 2 * ∑ u ∈ S, (if X G S u ≤ 3 then (1 : ℤ) else 0) := by
    rw [sum_add_distrib, sum_lin, ← mul_sum]
  rw [hs2, ← mul_sum] at hsum
  have hmain := sum_X_le S Δ hΔ
  have hn2' : (2 * (univ.filter fun v => X G S v = 2).card : ℤ) ≤ S.card := by
    exact_mod_cast hn2
  have : (18 * Fintype.card V : ℤ) ≤ (6 * Δ + 7) * S.card := by nlinarith
  exact_mod_cast this

/-- **DET:IC.** The slack `δ = (6Δ+7) s - 18 n` is at least `3 (s - 2 n₂)`, where `n₂` is the
number of vertices with `x_v = 2`, and `2 n₂ ≤ s` (Lemma 4 of AMR-2026-058, in the form used). -/
theorem det_slack (S : Finset V) (hS : IsDET G S) (Δ : ℕ) (hΔ : ∀ v, G.degree v ≤ Δ) :
    2 * (univ.filter fun v => X G S v = 2).card ≤ S.card ∧
    (18 * Fintype.card V : ℤ) + 3 * (S.card - 2 * (univ.filter fun v => X G S v = 2).card)
      ≤ (6 * Δ + 7) * S.card := by
  obtain ⟨h2, hdet⟩ := hS
  have hX2 : ∀ v, 2 ≤ X G S v := fun v => by rw [X]; exact_mod_cast h2 v
  have conf1 : ∀ v₁ v₂, v₁ ≠ v₂ → X G S v₁ = 2 → X G S v₂ = 2 →
      ∀ c, c ∈ I G S v₁ → c ∈ I G S v₂ → False := by
    intro v₁ v₂ hne e1 e2 c hc1 hc2
    have a := card_sdiff_add_one hc1 hc2
    have b := card_sdiff_add_one hc2 hc1
    have := hdet v₁ v₂ hne
    rw [X] at e1 e2
    omega
  have conf2 : ∀ u ∈ S, ∀ w ∈ nb G S u, X G S u ≤ 3 → X G S w ≤ 3 → False := by
    intro u hu w hw hu3 hw3
    obtain ⟨hwS, hadj⟩ := mem_nb.mp hw
    have hne : u ≠ w := G.ne_of_adj hadj
    have a := card_sdiff_add_two (A := I G S u) (B := I G S w) hne (mem_I_self hu)
      (mem_I_of_adj hwS hadj) (mem_I_of_adj hu hadj.symm) (mem_I_self hwS)
    have b := card_sdiff_add_two (A := I G S w) (B := I G S u) hne (mem_I_of_adj hu hadj.symm)
      (mem_I_self hwS) (mem_I_self hu) (mem_I_of_adj hwS hadj)
    have := hdet u w hne
    rw [X] at hu3 hw3
    omega
  have hn2 : 2 * (univ.filter fun v => X G S v = 2).card ≤ S.card := by
    have hdisj : ((univ.filter fun v => X G S v = 2 : Finset V) : Set V).PairwiseDisjoint
        (I G S) := by
      intro v₁ hv₁ v₂ hv₂ hne
      have e1 : X G S v₁ = 2 := by simpa using hv₁
      have e2 : X G S v₂ = 2 := by simpa using hv₂
      exact disjoint_left.mpr fun c hc1 hc2 => conf1 v₁ v₂ hne e1 e2 c hc1 hc2
    have hsub : (univ.filter fun v => X G S v = 2).biUnion (I G S) ⊆ S :=
      biUnion_subset.mpr fun v _ => inter_subset_right
    have hc := card_biUnion hdisj
    have : ∑ v ∈ univ.filter (fun v => X G S v = 2), (I G S v).card
        = ∑ _v ∈ univ.filter (fun v => X G S v = 2), 2 :=
      sum_congr rfl fun v hv => by
        have h' : X G S v = 2 := (mem_filter.mp hv).2
        rw [X] at h'; omega
    rw [this, sum_const, smul_eq_mul] at hc
    have := card_le_card hsub
    omega
  refine ⟨hn2, ?_⟩
  have hE : ∑ u ∈ S, (if 4 ≤ X G S u then X G S u - 3 else 0)
      ≤ ∑ v, (1 * X G S v + (-3)) + ∑ v, (if X G S v = 2 then (1 : ℤ) else 0) := by
    rw [← sum_add_distrib]
    calc _ ≤ ∑ v, (if 4 ≤ X G S v then X G S v - 3 else 0) :=
          sum_le_sum_of_subset_of_nonneg (subset_univ _) fun v _ _ => by split_ifs <;> linarith
      _ ≤ _ := sum_le_sum fun v _ => by have := hX2 v; split_ifs <;> omega
  rw [sum_lin, sum_boole, card_univ] at hE
  have point : ∀ u ∈ S,
      ∑ w ∈ nb G S u, (if X G S w = 2 then (2 : ℤ) else if X G S w = 3 then 1 else 0)
      ≤ 6 * (if 4 ≤ X G S u then X G S u - 3 else 0) + (-2)
        + 2 * (if X G S u ≤ 3 then 1 else 0) := by
    intro u hu
    have hc := X_of_mem (G := G) hu
    by_cases h : X G S u ≤ 3
    · have : ∑ w ∈ nb G S u,
          (if X G S w = 2 then (2 : ℤ) else if X G S w = 3 then 1 else 0) = 0 := by
        refine sum_eq_zero fun w hw => ?_
        by_cases hw3 : X G S w ≤ 3
        · exact (conf2 u hu w hw h hw3).elim
        · rw [if_neg (by omega), if_neg (by omega)]
      rw [this, if_neg (by omega), if_pos h]
      norm_num
    · have hle1 : ((nb G S u).filter fun w => X G S w = 2).card ≤ 1 := by
        refine card_le_one.mpr fun a ha b hb => ?_
        by_contra hab
        obtain ⟨ha1, ha2⟩ := mem_filter.mp ha
        obtain ⟨hb1, hb2⟩ := mem_filter.mp hb
        exact conf1 a b hab ha2 hb2 u (mem_I_of_adj hu (mem_nb.mp ha1).2.symm)
          (mem_I_of_adj hu (mem_nb.mp hb1).2.symm)
      have hb : ∑ w ∈ nb G S u,
          (if X G S w = 2 then (2 : ℤ) else if X G S w = 3 then 1 else 0)
          ≤ ∑ w ∈ nb G S u, (1 + if X G S w = 2 then (1 : ℤ) else 0) :=
        sum_le_sum fun w _ => by split_ifs <;> omega
      rw [sum_add_distrib, sum_const, sum_boole, nsmul_eq_mul, mul_one] at hb
      have hle1' : (((nb G S u).filter fun w => X G S w = 2).card : ℤ) ≤ 1 := by
        exact_mod_cast hle1
      rw [if_pos (by omega), if_neg h]
      linarith
  have hsum := sum_le_sum point
  rw [sum_nb] at hsum
  have hid : ∀ w ∈ S,
      (if X G S w = 2 then (2 : ℤ) else if X G S w = 3 then 1 else 0) * (nb G S w).card
      = 2 * (if X G S w ≤ 3 then 1 else 0) := by
    intro w hw
    have := X_of_mem (G := G) hw
    have := hX2 w
    split_ifs <;> omega
  rw [sum_congr rfl hid] at hsum
  have hs2 : ∑ u ∈ S, (6 * (if 4 ≤ X G S u then X G S u - 3 else 0) + (-2)
        + 2 * (if X G S u ≤ 3 then (1 : ℤ) else 0))
      = 6 * ∑ u ∈ S, (if 4 ≤ X G S u then X G S u - 3 else 0) + (-2) * S.card
        + 2 * ∑ u ∈ S, (if X G S u ≤ 3 then (1 : ℤ) else 0) := by
    rw [sum_add_distrib, sum_lin, ← mul_sum]
  rw [hs2, ← mul_sum] at hsum
  have hmain := sum_X_le S Δ hΔ
  nlinarith

/-- **Theorem 1 (a) of AMR-2026-058, DET:IC.** The slack `(6Δ+7) s - 18 n` is never `1`. -/
theorem det_slack_ne_one (S : Finset V) (hS : IsDET G S) (Δ : ℕ) (hΔ : ∀ v, G.degree v ≤ Δ) :
    ((6 * Δ + 7) * S.card : ℤ) - 18 * Fintype.card V ≠ 1 := by
  obtain ⟨h1, h2⟩ := det_slack S hS Δ hΔ
  have e : ((6 * Δ + 7) * S.card : ℤ) = 6 * ((Δ : ℤ) * S.card) + 7 * S.card := by ring
  rw [e] at h2 ⊢
  omega


/-- The edges of the graph with 22 vertices, as listed in the report (`data/cubic_graphs.json`). -/
def E22 : List (ℕ × ℕ) := [(0, 4), (0, 6), (0, 8), (1, 4), (1, 10), (1, 12), (2, 6), (2, 10), (2, 14), (3, 8), (3, 12), (3, 14), (4, 5), (5, 18), (5, 21), (6, 7), (7, 9), (7, 19), (8, 9), (9, 20), (10, 11), (11, 19), (11, 20), (12, 13), (13, 15), (13, 21), (14, 15), (15, 18), (16, 17), (16, 18), (16, 19), (17, 20), (17, 21)]

/-- The same graph as adjacency lists (used for computation). -/
def A22 : List (List ℕ) := [[4, 6, 8], [4, 10, 12], [6, 10, 14], [8, 12, 14], [0, 1, 5], [4, 18, 21], [0, 2, 7], [6, 9, 19], [0, 3, 9], [7, 8, 20], [1, 2, 11], [10, 19, 20], [1, 3, 13], [12, 15, 21], [2, 3, 15], [13, 14, 18], [17, 18, 19], [16, 20, 21], [5, 15, 16], [7, 11, 16], [9, 11, 17], [5, 13, 17]]

/-- The graph with 22 vertices. -/
def G22 : SimpleGraph (Fin 22) where
  Adj a b := b.val ∈ A22.getD a.val []
  symm := ⟨by decide +kernel⟩
  loopless := ⟨by decide +kernel⟩

instance : DecidableRel G22.Adj := fun a b =>
  inferInstanceAs (Decidable (b.val ∈ A22.getD a.val []))

/-- The adjacency of `G22` is the edge list of the report. -/
theorem G22_adj_iff (a b : Fin 22) :
    G22.Adj a b ↔ (a.val, b.val) ∈ E22 ∨ (b.val, a.val) ∈ E22 := by
  have h1 : ∀ a : Fin 22, ∀ x ∈ A22.getD a.val [], (a.val, x) ∈ E22 ∨ (x, a.val) ∈ E22 := by
    decide +kernel
  have h2 : ∀ e ∈ E22, e.2 ∈ A22.getD e.1 [] ∧ e.1 ∈ A22.getD e.2 [] := by decide +kernel
  constructor
  · exact fun h => h1 a b.val h
  · rintro (h | h)
    · exact (h2 _ h).1
    · exact (h2 _ h).2

/-- The code: all vertices except the non-detectors `[0, 1, 2, 3, 16, 17]` of the report. -/
def S22 : Finset (Fin 22) := univ.filter fun v => v.val ∉ ([0, 1, 2, 3, 16, 17] : List ℕ)

theorem G22_cubic : ∀ v, G22.degree v = 3 := by decide +kernel

theorem S22_card : S22.card = 16 := by decide +kernel

theorem S22_det : IsDET G22 S22 := by unfold IsDET; decide +kernel

/-- A spanning tree (parent and depth). -/
def par22 (v : Fin 22) : Fin 22 := ⟨([0, 4, 6, 8, 0, 4, 0, 6, 0, 8, 1, 10, 1, 12, 2, 18, 18, 21, 5, 7, 9, 5] : List ℕ).getD v.val 0 % 22, Nat.mod_lt _ (by norm_num)⟩
def dep22 (v : Fin 22) : ℕ := ([0, 2, 2, 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 3, 4, 4, 4, 3, 3, 3, 3] : List ℕ).getD v.val 0

/-- The edges of the graph with 50 vertices, as listed in the report (`data/cubic_graphs.json`). -/
def E50 : List (ℕ × ℕ) := [(0, 8), (0, 10), (0, 12), (1, 8), (1, 14), (1, 16), (2, 10), (2, 18), (2, 20), (3, 14), (3, 18), (3, 22), (4, 12), (4, 24), (4, 26), (5, 16), (5, 24), (5, 28), (6, 20), (6, 26), (6, 30), (7, 22), (7, 28), (7, 30), (8, 9), (9, 34), (9, 40), (10, 11), (11, 36), (11, 42), (12, 13), (13, 35), (13, 49), (14, 15), (15, 37), (15, 43), (16, 17), (17, 46), (17, 48), (18, 19), (19, 41), (19, 43), (20, 21), (21, 36), (21, 40), (22, 23), (23, 41), (23, 47), (24, 25), (25, 37), (25, 48), (26, 27), (27, 47), (27, 49), (28, 29), (29, 34), (29, 35), (30, 31), (31, 42), (31, 46), (32, 33), (32, 34), (32, 35), (33, 36), (33, 37), (38, 39), (38, 40), (38, 41), (39, 42), (39, 43), (44, 45), (44, 46), (44, 47), (45, 48), (45, 49)]

/-- The same graph as adjacency lists (used for computation). -/
def A50 : List (List ℕ) := [[8, 10, 12], [8, 14, 16], [10, 18, 20], [14, 18, 22], [12, 24, 26], [16, 24, 28], [20, 26, 30], [22, 28, 30], [0, 1, 9], [8, 34, 40], [0, 2, 11], [10, 36, 42], [0, 4, 13], [12, 35, 49], [1, 3, 15], [14, 37, 43], [1, 5, 17], [16, 46, 48], [2, 3, 19], [18, 41, 43], [2, 6, 21], [20, 36, 40], [3, 7, 23], [22, 41, 47], [4, 5, 25], [24, 37, 48], [4, 6, 27], [26, 47, 49], [5, 7, 29], [28, 34, 35], [6, 7, 31], [30, 42, 46], [33, 34, 35], [32, 36, 37], [9, 29, 32], [13, 29, 32], [11, 21, 33], [15, 25, 33], [39, 40, 41], [38, 42, 43], [9, 21, 38], [19, 23, 38], [11, 31, 39], [15, 19, 39], [45, 46, 47], [44, 48, 49], [17, 31, 44], [23, 27, 44], [17, 25, 45], [13, 27, 45]]

/-- The graph with 50 vertices. -/
def G50 : SimpleGraph (Fin 50) where
  Adj a b := b.val ∈ A50.getD a.val []
  symm := ⟨by decide +kernel⟩
  loopless := ⟨by decide +kernel⟩

instance : DecidableRel G50.Adj := fun a b =>
  inferInstanceAs (Decidable (b.val ∈ A50.getD a.val []))

/-- The adjacency of `G50` is the edge list of the report. -/
theorem G50_adj_iff (a b : Fin 50) :
    G50.Adj a b ↔ (a.val, b.val) ∈ E50 ∨ (b.val, a.val) ∈ E50 := by
  have h1 : ∀ a : Fin 50, ∀ x ∈ A50.getD a.val [], (a.val, x) ∈ E50 ∨ (x, a.val) ∈ E50 := by
    decide +kernel
  have h2 : ∀ e ∈ E50, e.2 ∈ A50.getD e.1 [] ∧ e.1 ∈ A50.getD e.2 [] := by decide +kernel
  constructor
  · exact fun h => h1 a b.val h
  · rintro (h | h)
    · exact (h2 _ h).1
    · exact (h2 _ h).2

/-- The code: all vertices except the non-detectors `[0, 1, 2, 3, 4, 5, 6, 7, 32, 33, 38, 39, 44, 45]` of the report. -/
def S50 : Finset (Fin 50) := univ.filter fun v => v.val ∉ ([0, 1, 2, 3, 4, 5, 6, 7, 32, 33, 38, 39, 44, 45] : List ℕ)

theorem G50_cubic : ∀ v, G50.degree v = 3 := by decide +kernel

theorem S50_card : S50.card = 36 := by decide +kernel

theorem S50_det : IsDET G50 S50 := by unfold IsDET; decide +kernel

/-- A spanning tree (parent and depth) avoiding the edge 32-33. -/
def par50 (v : Fin 50) : Fin 50 := ⟨([0, 8, 10, 14, 12, 16, 20, 22, 0, 8, 0, 10, 0, 12, 1, 14, 1, 16, 2, 18, 2, 40, 3, 22, 4, 24, 4, 26, 5, 34, 6, 42, 34, 36, 9, 13, 11, 15, 40, 42, 9, 38, 11, 15, 45, 49, 17, 27, 17, 13] : List ℕ).getD v.val 0 % 50, Nat.mod_lt _ (by norm_num)⟩
def dep50 (v : Fin 50) : ℕ := ([0, 2, 2, 4, 2, 4, 4, 6, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 3, 4, 3, 4, 5, 6, 3, 4, 3, 4, 5, 4, 5, 4, 4, 4, 3, 3, 3, 5, 4, 4, 3, 5, 3, 5, 5, 4, 5, 5, 5, 3] : List ℕ).getD v.val 0

/-! ### Connectivity from a spanning tree -/

lemma reachable_of_parent {W : Type*} (H : SimpleGraph W) (r : W) (p : W → W) (d : W → ℕ)
    (h : ∀ v, v ≠ r → H.Adj v (p v) ∧ d (p v) < d v) (v : W) : H.Reachable v r := by
  suffices ∀ n, ∀ v, d v < n → H.Reachable v r from this _ v (Nat.lt_succ_self _)
  intro n
  induction n with
  | zero => intro v hv; exact absurd hv (Nat.not_lt_zero _)
  | succ n ih =>
    intro v hv
    by_cases hvr : v = r
    · rw [hvr]
    · obtain ⟨ha, hd⟩ := h v hvr
      exact ha.reachable.trans (ih _ (by omega))

/-! ### Voltage covers -/

section Cover

variable {A : Type*} [AddCommGroup A] [Fintype A] [DecidableEq A]

/-- The derived graph of a voltage assignment `c` with `c b a = - c a b`: the vertices are
`A × V`, and `(i, a) ~ (j, b)` iff `a ~ b` and `j = i + c a b`. The projection to `V` is a
covering map. -/
def cover (G : SimpleGraph V) (c : V → V → A) (hc : ∀ a b, c b a = - c a b) :
    SimpleGraph (A × V) where
  Adj p q := G.Adj p.2 q.2 ∧ q.1 = p.1 + c p.2 q.2
  symm := ⟨fun p q h => ⟨h.1.symm, by rw [h.2, hc]; abel⟩⟩
  loopless := ⟨fun _ h => G.irrefl h.1⟩

variable {c : V → V → A} {hc : ∀ a b, c b a = - c a b}

instance : DecidableRel (cover G c hc).Adj := fun p q =>
  inferInstanceAs (Decidable (G.Adj p.2 q.2 ∧ q.1 = p.1 + c p.2 q.2))

lemma lift_inj (i : A) (a : V) : Function.Injective fun b : V => (i + c a b, b) :=
  fun _ _ h => (Prod.mk.inj h).2

/-- The covering map sends `N[(i,a)]` bijectively onto `N[a]`. -/
lemma N_cover (hc0 : ∀ a, c a a = 0) (i : A) (a : V) :
    N (cover G c hc) (i, a) = (N G a).image fun b => (i + c a b, b) := by
  ext ⟨j, b⟩
  rw [mem_N, mem_image]
  constructor
  · rintro (h | h)
    · obtain ⟨h1, h2⟩ := Prod.mk.inj h
      subst h1 h2
      exact ⟨b, mem_N.mpr (Or.inl rfl), by rw [hc0, add_zero]⟩
    · have h' : G.Adj a b ∧ j = i + c a b := h
      exact ⟨b, mem_N.mpr (Or.inr h'.1), by rw [h'.2]⟩
  · rintro ⟨b', hb', he⟩
    obtain ⟨hj, hb⟩ := Prod.mk.inj he
    subst hb
    rcases mem_N.mp hb' with h | h
    · subst h; left; rw [← hj, hc0, add_zero]
    · right; show G.Adj a b' ∧ j = i + c a b'; exact ⟨h, hj.symm⟩

lemma I_cover (hc0 : ∀ a, c a a = 0) (S : Finset V) (i : A) (a : V) :
    I (cover G c hc) (univ ×ˢ S) (i, a) = (I G S a).image fun b => (i + c a b, b) := by
  ext ⟨j, b⟩
  rw [I, N_cover hc0, mem_inter, mem_image, mem_image, mem_product]
  constructor
  · rintro ⟨⟨b', hb', he⟩, -, hb⟩
    obtain ⟨-, rfl⟩ := Prod.mk.inj he
    exact ⟨b', mem_inter.mpr ⟨hb', hb⟩, he⟩
  · rintro ⟨b', hb', he⟩
    obtain ⟨-, rfl⟩ := Prod.mk.inj he
    exact ⟨⟨b', (mem_inter.mp hb').1, he⟩, mem_univ _, (mem_inter.mp hb').2⟩

lemma card_I_cover (hc0 : ∀ a, c a a = 0) (S : Finset V) (i : A) (a : V) :
    (I (cover G c hc) (univ ×ˢ S) (i, a)).card = (I G S a).card := by
  rw [I_cover hc0, card_image_of_injective _ (lift_inj i a)]

lemma card_sdiff_cover (hc0 : ∀ a, c a a = 0) (S : Finset V) (i j : A) (a b : V) :
    (I G S a \ I G S b).card
      ≤ (I (cover G c hc) (univ ×ˢ S) (i, a) \ I (cover G c hc) (univ ×ˢ S) (j, b)).card := by
  rw [← card_image_of_injective _ (lift_inj (c := c) i a)]
  refine card_le_card fun q hq => ?_
  obtain ⟨x, hx, rfl⟩ := mem_image.mp hq
  obtain ⟨hxa, hxb⟩ := mem_sdiff.mp hx
  rw [mem_sdiff, I_cover hc0, I_cover hc0]
  refine ⟨mem_image_of_mem _ hxa, fun hm => hxb ?_⟩
  obtain ⟨y, hy, he⟩ := mem_image.mp hm
  rw [← (Prod.mk.inj he).2]; exact hy

lemma degree_cover (hc0 : ∀ a, c a a = 0) (i : A) (a : V) :
    (cover G c hc).degree (i, a) = G.degree a := by
  have h1 := card_N (G := cover G c hc) (i, a)
  have h2 := card_N (G := G) a
  rw [N_cover hc0, card_image_of_injective _ (lift_inj i a)] at h1
  omega

/-- The preimage of a DET:IC under the covering map is a DET:IC (Section 3 of the report). -/
theorem det_cover (hc0 : ∀ a, c a a = 0) {S : Finset V} (hS : IsDET G S) :
    IsDET (cover G c hc) (univ ×ˢ S) := by
  obtain ⟨h2, hd⟩ := hS
  refine ⟨fun ⟨i, a⟩ => by rw [card_I_cover hc0]; exact h2 a, fun ⟨i, a⟩ ⟨j, b⟩ hne => ?_⟩
  by_cases hab : a = b
  · subst hab
    have hij : i ≠ j := fun h => hne (by rw [h])
    left
    have hdisj : Disjoint (I (cover G c hc) (univ ×ˢ S) (i, a))
        (I (cover G c hc) (univ ×ˢ S) (j, a)) := by
      rw [I_cover hc0, I_cover hc0, disjoint_left]
      intro q hq hq'
      obtain ⟨x, -, rfl⟩ := mem_image.mp hq
      obtain ⟨y, -, he⟩ := mem_image.mp hq'
      obtain ⟨h1, h2⟩ := Prod.mk.inj he
      subst h2
      exact hij (add_right_cancel h1).symm
    rw [sdiff_eq_self_of_disjoint hdisj, card_I_cover hc0]
    exact h2 a
  · rcases hd a b hab with h | h
    · exact Or.inl (h.trans (card_sdiff_cover hc0 S i j a b))
    · exact Or.inr (h.trans (card_sdiff_cover hc0 S j i b a))

/-- Connectivity of the cover along a spanning tree of `G` whose edges have voltage 0. -/
lemma cover_reach_root (r : V) (p : V → V) (d : V → ℕ)
    (hp : ∀ v, v ≠ r → G.Adj v (p v) ∧ c v (p v) = 0 ∧ d (p v) < d v) (i : A) (v : V) :
    (cover G c hc).Reachable (i, v) (i, r) := by
  suffices ∀ n, ∀ v, d v < n → (cover G c hc).Reachable (i, v) (i, r) from
    this _ v (Nat.lt_succ_self _)
  intro n
  induction n with
  | zero => intro v hv; exact absurd hv (Nat.not_lt_zero _)
  | succ n ih =>
    intro v hv
    by_cases hvr : v = r
    · rw [hvr]
    · obtain ⟨ha, h0, hd⟩ := hp v hvr
      have hadj : (cover G c hc).Adj (i, v) (i, p v) := by
        show G.Adj v (p v) ∧ i = i + c v (p v)
        exact ⟨ha, by rw [h0, add_zero]⟩
      exact hadj.reachable.trans (ih _ (by omega))

end Cover

/-! ### The family with `50 m` vertices -/

/-- The voltage `1` on the edge `32 → 33` of `G50`, `-1` on `33 → 32`, and `0` elsewhere. -/
def volt (m : ℕ) (a b : Fin 50) : ZMod m :=
  if a = 32 ∧ b = 33 then 1 else if a = 33 ∧ b = 32 then -1 else 0

lemma volt_anti (m : ℕ) (a b : Fin 50) : volt m b a = - volt m a b := by
  unfold volt
  by_cases h1 : a = 32 ∧ b = 33
  · rw [if_neg (by rintro ⟨rfl, rfl⟩; exact absurd h1.1 (by decide)),
      if_pos ⟨h1.2, h1.1⟩, if_pos h1]
  · by_cases h2 : a = 33 ∧ b = 32
    · rw [if_pos ⟨h2.2, h2.1⟩, if_neg h1, if_pos h2, neg_neg]
    · rw [if_neg (fun h => h2 ⟨h.2, h.1⟩), if_neg (fun h => h1 ⟨h.2, h.1⟩), if_neg h1, if_neg h2,
        neg_zero]

lemma volt_self (m : ℕ) (a : Fin 50) : volt m a a = 0 := by
  unfold volt
  rw [if_neg (by rintro ⟨rfl, h⟩; exact absurd h (by decide)),
    if_neg (by rintro ⟨rfl, h⟩; exact absurd h (by decide))]

/-- The `m`-fold cyclic cover of `G50` along the edge 32-33. -/
abbrev H50 (m : ℕ) : SimpleGraph (ZMod m × Fin 50) := cover G50 (volt m) (volt_anti m)

lemma tree50 : ∀ v : Fin 50, v ≠ 0 → G50.Adj v (par50 v) ∧ ¬(v = 32 ∧ par50 v = 33) ∧
    ¬(v = 33 ∧ par50 v = 32) ∧ dep50 (par50 v) < dep50 v := by decide +kernel

lemma H50_connected (m : ℕ) [NeZero m] : (H50 m).Connected := by
  have hroot : ∀ (i : ZMod m) (v : Fin 50), (H50 m).Reachable (i, v) (i, 0) :=
    cover_reach_root 0 par50 dep50 (fun v hv => by
      obtain ⟨h1, h2, h3, h4⟩ := tree50 v hv
      refine ⟨h1, ?_, h4⟩
      unfold volt; rw [if_neg h2, if_neg h3])
  have hstep : ∀ i : ZMod m, (H50 m).Reachable (i, 0) (i + 1, 0) := by
    intro i
    have hadj : (H50 m).Adj (i, 32) (i + 1, 33) := by
      show G50.Adj 32 33 ∧ i + 1 = i + volt m 32 33
      refine ⟨by decide, ?_⟩
      unfold volt; rw [if_pos ⟨rfl, rfl⟩]
    exact (hroot i 32).symm.trans (hadj.reachable.trans (hroot (i + 1) 33))
  have hnat : ∀ n : ℕ, (H50 m).Reachable (0, 0) ((n : ZMod m), 0) := by
    intro n
    induction n with
    | zero => rw [Nat.cast_zero]
    | succ n ih => rw [Nat.cast_succ]; exact ih.trans (hstep _)
  have hall : ∀ q : ZMod m × Fin 50, (H50 m).Reachable (0, 0) q := by
    rintro ⟨i, v⟩
    have := hnat i.val
    rw [ZMod.natCast_zmod_val] at this
    exact this.trans (hroot i v).symm
  exact ⟨fun p q => (hall p).symm.trans (hall q)⟩

/-! ### Theorem 1 of AMR-2026-051 -/

/-- In a cubic graph the number of vertices is even. -/
lemma even_card_of_cubic (H : SimpleGraph V) [DecidableRel H.Adj] (h3 : ∀ v, H.degree v = 3) :
    Even (Fintype.card V) := by
  have h := H.sum_degrees_eq_twice_card_edges
  simp only [h3, sum_const, card_univ, smul_eq_mul] at h
  exact ⟨H.edgeFinset.card - Fintype.card V, by omega⟩

/-- **Lower bound.** Every DET:IC of a cubic graph has `|S| ≥ 18 n / 25`. -/
theorem bound_cubic (S : Finset V) (hS : IsDET G S) (h3 : ∀ v, G.degree v = 3) :
    18 * Fintype.card V ≤ 25 * S.card :=
  det_bound S hS 3 fun v => (h3 v).le

/-- **Small graphs.** If a cubic graph has `n ≤ 20` vertices, every DET:IC has `|S| ≥ 3n/4`. -/
theorem small_cubic (S : Finset V) (hS : IsDET G S) (h3 : ∀ v, G.degree v = 3)
    (hn : Fintype.card V ≤ 20) : 3 * Fintype.card V ≤ 4 * S.card := by
  have hb := bound_cubic S hS h3
  have hne := det_slack_ne_one S hS 3 fun v => (h3 v).le
  obtain ⟨k, hk⟩ := even_card_of_cubic G h3
  have e : ((6 * (3 : ℕ) + 7) * S.card : ℤ) = 25 * S.card := by push_cast; ring
  rw [e] at hne
  have hk10 : k ≤ 10 := by omega
  rw [hk] at hb hne ⊢
  interval_cases k <;> omega

/-- **Theorem 1 of AMR-2026-051.** -/
theorem amr051_theorem1 :
    -- the lower bound `|S| ≥ 18n/25` for cubic graphs
    (∀ (W : Type) [Fintype W] [DecidableEq W] (H : SimpleGraph W) [DecidableRel H.Adj]
      (S : Finset W), (∀ v, H.degree v = 3) → IsDET H S → 18 * Fintype.card W ≤ 25 * S.card) ∧
    -- connected cubic graphs with `50 m` vertices and a DET:IC with `36 m` vertices
    (∀ m : ℕ, 1 ≤ m → ∃ (W : Type) (_ : Fintype W) (_ : DecidableEq W) (H : SimpleGraph W)
      (_ : DecidableRel H.Adj) (S : Finset W), Fintype.card W = 50 * m ∧
      (∀ v, H.degree v = 3) ∧ H.Connected ∧ IsDET H S ∧ S.card = 36 * m) ∧
    -- a connected cubic graph with 22 vertices and a DET:IC with 16 vertices
    (Fintype.card (Fin 22) = 22 ∧ (∀ v, G22.degree v = 3) ∧ G22.Connected ∧ IsDET G22 S22 ∧
      S22.card = 16) ∧
    -- `|S| ≥ 3n/4` whenever `n ≤ 20`
    (∀ (W : Type) [Fintype W] [DecidableEq W] (H : SimpleGraph W) [DecidableRel H.Adj]
      (S : Finset W), (∀ v, H.degree v = 3) → IsDET H S → Fintype.card W ≤ 20 →
      3 * Fintype.card W ≤ 4 * S.card) := by
  refine ⟨fun W _ _ H _ S h3 hS => bound_cubic S hS h3, fun m hm => ?_,
    ⟨Fintype.card_fin 22, G22_cubic, ?_, S22_det, S22_card⟩,
    fun W _ _ H _ S h3 hS hn => small_cubic S hS h3 hn⟩
  · obtain ⟨k, rfl⟩ : ∃ k, m = k + 1 := ⟨m - 1, by omega⟩
    refine ⟨ZMod (k + 1) × Fin 50, inferInstance, inferInstance, H50 (k + 1), inferInstance,
      univ ×ˢ S50, ?_, fun ⟨i, a⟩ => ?_, H50_connected (k + 1),
      det_cover (volt_self (k + 1)) S50_det, ?_⟩
    · rw [Fintype.card_prod, ZMod.card, Fintype.card_fin]; ring
    · rw [degree_cover (volt_self (k + 1))]; exact G50_cubic a
    · rw [card_product, card_univ, ZMod.card, S50_card]; ring
  · have := reachable_of_parent G22 0 par22 dep22 (by decide +kernel)
    exact ⟨fun p q => (this p).trans (this q).symm⟩

end FTCodes

#print axioms FTCodes.amr051_theorem1
