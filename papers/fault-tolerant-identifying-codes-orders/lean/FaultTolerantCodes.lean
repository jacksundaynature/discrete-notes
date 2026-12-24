/-
Fault-tolerant identifying codes: the codes of size F(d,n).
Theorem 1 (a), Lemma 5, Theorems 2 and 3 of AMR-2026-058 (`../paper.md`, the report in the parent folder), together with
the bounds s ≥ pn/q of [B, Theorem 1] (AMR-2026-054) that it refines.

Correspondence with Section 1 of the report:

* graphs are finite and simple                  : `G : SimpleGraph V` with `[Fintype V]`.
* `n = |V|`                                     : `Fintype.card V`.
* maximum degree at most d                      : hypothesis `∀ v, G.degree v ≤ d`.
* `N[v]` (closed neighbourhood)                 : `N G v := insert v (G.neighborFinset v)`.
* detectors `S`, `s = |S|`                      : `S : Finset V`, `S.card`.
* `N_S[v] = N[v] ∩ S`, `x_v = |N_S[v]|`         : `I G S v`, `X G S v` (as an integer).
* RED:IC, DET:IC, ERR:IC                        : `IsRED`, `IsDET`, `IsERR`.
* the subgraph `H` induced by `S`               : `Hs G S`; `nb G S u` = neighbours of `u` in `H`.
* the slack `δ = q s - p n`                      : an integer difference (`ℤ`).

Bounds of [B, Theorem 1] (denominators cleared):
* `red_bound` : `4 n ≤ (2d+1) s`,  `det_bound` : `18 n ≤ (6d+7) s`,  `err_bound` : `15 n ≤ (5d+3) s`.

Theorem 1 (a): the exceptional values of the slack do not occur.
* `red_slack_ne_one`   : RED:IC, `d` odd: `(2d+1) s - 4 n ≠ 1`.
* `red_slack_ne_three` : RED:IC, `d = 3`: `7 s - 4 n ≠ 3`.
* `det_slack_ne_one`   : DET:IC: `(6d+7) s - 18 n ≠ 1`.
* `err_slack_ne`       : ERR:IC: `(5d+3) s - 15 n ∉ {1, 3}`.
In the form `s ≥ F(d,n)`: if `s₀` is a natural number with `q s₀ - p n` exceptional (such an
`s₀` is `⌈pn/q⌉`, since `0 ≤ q s₀ - p n < q`), then every code has at least `s₀ + 1` vertices:
`red_F_odd`, `red_F_three`, `det_F`, `err_F`.

Proofs. Lemma 4 of the report writes the slack as a sum of nonnegative terms. Here only the
parts needed for Section 3 are proved, without components of `H`:
* DET:IC (`det_slack`): `δ ≥ 3 (s - 2 n₂)` and `2 n₂ ≤ s`; then `δ ≡ s (mod 2)` excludes `δ = 1`.
* ERR:IC (`err_slack`): `δ = 5 Y + Z` with `Y, Z ≥ 0` and `Z` even (`Z = 10|E(H)| - 12 s`).
* RED:IC (`red_slack`): `F = 4|E(H)| - 3 s` satisfies `0 ≤ F ≤ δ` and `δ ≡ F (mod 2)`; then
  `δ ≡ (2d+1) s` and `F ≡ s (mod 4)` exclude `δ = 1` for odd `d`, and `δ = 3, F = 3` for `d = 3`.
  The case `F = 1` with maximum degree at most 3 (`red_F_ne_one`) is excluded by a local
  discharging instead of the report's classification of trees with 5 vertices: a detector with
  `x = 2` receives 1 from its neighbour, and a vertex with final charge 1 has a neighbour of
  final charge 0 that is not a leaf, which is impossible.

Theorem 2 (cubic graphs) and Lemma 5:
* `Kind`, `IsCode` : the three kinds as one condition `P |A| |B| |A ∩ B|` on the sets of two
  vertices (`kRED`, `kDET`, `kERR`; `isRED_iff`, `isDET_iff`, `isERR_iff`).
* `glue` : Lemma 5, remove `x₁y₁` and `x₂y₂`, add `x₁y₂` and `y₁x₂`; `glue_code`,
  `glue_degree`, `glue_connected`. Here `x₁y₁` is assumed to be no bridge either, so that the
  new edge `x₁y₂` is again no bridge and the step can be repeated (`Good`, `Good.add`).
* the graphs of `data/graphs.json` with `d = 3` used in Section 4 are checked by
  `decide +kernel` (cubic, code, edge as in Lemma 5, a spanning tree of `G - xy`).
* `amr058_theorem2` : for even `n`, the minimum size of a code over all cubic graphs with
  `n` vertices is `vRED n = ⌈4n/7⌉ + [n ≡ 8, 12 mod 14]` (`n ≥ 8`),
  `vDET n = ⌈18n/25⌉ + [n ≡ 18 mod 50]` (`n ≥ 10`) and `vERR n = ⌈5n/6⌉` (`n ≥ 8`),
  attained by a connected graph; and no cubic graph with 4 vertices has a code.

Theorem 3 (`d = 4, 5`):
* `amr058_theorem3` : the minimum size of a code over all `d`-regular graphs with `n` vertices
  is `F(d,n)` (`vR4`, `vD4`, `vE4`, `vR5`, `vD5`, `vE5`) for the `n` of the table of Theorem 3
  (even `n` if `d = 5`), attained by a connected graph.
* the graphs of `data/graphs.json` with `d = 4, 5` used in Section 4 are checked with the
  sets `N_S[u]` computed from the adjacency lists (`Jl`, `code_of_lists`), in chunks of
  vertices (`forall_lt_of_chunks`).

The column "Small n" of Theorem 2 (`amr058_theorem2_small`), for `n = 4, 6`:
* `small_six` : a cubic graph with 6 vertices has no DET:IC and no ERR:IC, and its only RED:IC
  is the whole vertex set. Every graph on `Fin 6` is `ofMask m` for a 15-bit mask `m`
  (`maskR`, `adj_maskR`), and codes are preserved by isomorphisms (`code_equiv`); the
  property `Q6 m` is checked for all `m < 2^15` by `decide +kernel`, in chunks.
* `K33` : `K₃,₃` with the whole vertex set is a RED:IC with 6 vertices.
* `no_code_four` : a cubic graph with 4 vertices has no code.
The value 7 for DET:IC and `n = 8` is not formalized.
-/
import Mathlib

open Finset

set_option linter.unusedSectionVars false
set_option Elab.async false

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

/-- Redundant identifying code (RED:IC). -/
def IsRED (S : Finset V) : Prop :=
  (∀ v, 2 ≤ (I G S v).card) ∧ ∀ u v, u ≠ v → 2 ≤ (symmDiff (I G S u) (I G S v)).card

/-- Error-detecting identifying code (DET:IC). -/
def IsDET (S : Finset V) : Prop :=
  (∀ v, 2 ≤ (I G S v).card) ∧
    ∀ u v, u ≠ v → 2 ≤ (I G S u \ I G S v).card ∨ 2 ≤ (I G S v \ I G S u).card

/-- Error-correcting identifying code (ERR:IC). -/
def IsERR (S : Finset V) : Prop :=
  (∀ v, 3 ≤ (I G S v).card) ∧ ∀ u v, u ≠ v → 3 ≤ (symmDiff (I G S u) (I G S v)).card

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

/-! ### Redundant codes -/

theorem red_bound (S : Finset V) (hS : IsRED G S) (Δ : ℕ) (hΔ : ∀ v, G.degree v ≤ Δ) :
    4 * Fintype.card V ≤ (2 * Δ + 1) * S.card := by
  obtain ⟨h2, hsd⟩ := hS
  have hX2 : ∀ v, 2 ≤ X G S v := fun v => by rw [X]; exact_mod_cast h2 v
  -- a detector with x = 2 has no neighbour in S with x ≤ 3
  have conflict : ∀ u ∈ S, ∀ w ∈ nb G S u, X G S w = 2 → X G S u ≤ 3 → False := by
    intro u hu w hw hXw hXu
    obtain ⟨hwS, hadj⟩ := mem_nb.mp hw
    have hne : u ≠ w := G.ne_of_adj hadj
    have h0 := hsd u w hne
    have hA := card_sdiff_add_two (A := I G S u) (B := I G S w) hne (mem_I_self hu)
      (mem_I_of_adj hwS hadj) (mem_I_of_adj hu hadj.symm) (mem_I_self hwS)
    have hB := card_sdiff_add_two (A := I G S w) (B := I G S u) hne (mem_I_of_adj hu hadj.symm)
      (mem_I_self hwS) (mem_I_self hu) (mem_I_of_adj hwS hadj)
    have := card_symmDiff_le (I G S u) (I G S w)
    rw [X] at hXw hXu
    omega
  -- discharging: a detector with x = 2 receives 1 from its neighbour
  have point : ∀ u ∈ S, ∑ w ∈ nb G S u, (if X G S w = 2 then (1 : ℤ) else 0)
      ≤ 2 * X G S u + (-5) + (if X G S u = 2 then 1 else 0) := by
    intro u hu
    have hc := X_of_mem (G := G) hu
    have hu2 := hX2 u
    by_cases h4 : 4 ≤ X G S u
    · have : ∑ w ∈ nb G S u, (if X G S w = 2 then (1 : ℤ) else 0) ≤ ∑ _w ∈ nb G S u, (1 : ℤ) :=
        sum_le_sum fun w _ => by split_ifs <;> norm_num
      rw [sum_const, nsmul_eq_mul, mul_one] at this
      split_ifs <;> linarith
    · have : ∑ w ∈ nb G S u, (if X G S w = 2 then (1 : ℤ) else 0) = 0 :=
        sum_eq_zero fun w hw => if_neg fun h => conflict u hu w hw h (by omega)
      rw [this]
      split_ifs <;> omega
  have hsum := sum_le_sum point
  rw [sum_nb] at hsum
  have hid : ∀ w ∈ S, (if X G S w = 2 then (1 : ℤ) else 0) * (nb G S w).card
      = 2 * (if X G S w = 2 then 1 else 0) + (-1) * (if X G S w = 2 then 1 else 0) := by
    intro w hw
    have := X_of_mem (G := G) hw
    split_ifs <;> linarith
  rw [sum_congr rfl hid, sum_add_distrib, ← mul_sum, ← mul_sum] at hsum
  have hs2 : ∑ u ∈ S, (2 * X G S u + (-5) + (if X G S u = 2 then (1 : ℤ) else 0))
      = 2 * ∑ u ∈ S, X G S u + (-5) * S.card + ∑ u ∈ S, (if X G S u = 2 then (1 : ℤ) else 0) := by
    rw [sum_add_distrib, sum_lin]
  rw [hs2] at hsum
  have hsub : ∑ u ∈ S, (1 * X G S u + (-2)) ≤ ∑ v, (1 * X G S v + (-2)) :=
    sum_le_sum_of_subset_of_nonneg (subset_univ S) fun v _ _ => by have := hX2 v; linarith
  rw [sum_lin, sum_lin, card_univ] at hsub
  have hmain := sum_X_le S Δ hΔ
  have : (4 * Fintype.card V : ℤ) ≤ (2 * Δ + 1) * S.card := by nlinarith
  exact_mod_cast this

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

/-! ### Error-correcting codes -/

theorem err_bound (S : Finset V) (hS : IsERR G S) (Δ : ℕ) (hΔ : ∀ v, G.degree v ≤ Δ) :
    15 * Fintype.card V ≤ (5 * Δ + 3) * S.card := by
  obtain ⟨h3, hsd⟩ := hS
  have hX3 : ∀ v, 3 ≤ X G S v := fun v => by rw [X]; exact_mod_cast h3 v
  -- two adjacent detectors do not both have x = 3
  have conflict : ∀ u ∈ S, ∀ w ∈ nb G S u, X G S u ≤ 3 → X G S w ≤ 3 → False := by
    intro u hu w hw hu3 hw3
    obtain ⟨hwS, hadj⟩ := mem_nb.mp hw
    have hne : u ≠ w := G.ne_of_adj hadj
    have h0 := hsd u w hne
    have hA := card_sdiff_add_two (A := I G S u) (B := I G S w) hne (mem_I_self hu)
      (mem_I_of_adj hwS hadj) (mem_I_of_adj hu hadj.symm) (mem_I_self hwS)
    have hB := card_sdiff_add_two (A := I G S w) (B := I G S u) hne (mem_I_of_adj hu hadj.symm)
      (mem_I_self hwS) (mem_I_self hu) (mem_I_of_adj hwS hadj)
    have := card_symmDiff_le (I G S u) (I G S w)
    rw [X] at hu3 hw3
    omega
  -- discharging: a detector with x = 3 receives 1 from each of its two neighbours
  have point : ∀ u ∈ S, ∑ w ∈ nb G S u, (if X G S w = 3 then (1 : ℤ) else 0)
      ≤ 5 * X G S u + (-17) + 2 * (if X G S u = 3 then 1 else 0) := by
    intro u hu
    have hc := X_of_mem (G := G) hu
    have hu3 := hX3 u
    by_cases h4 : 4 ≤ X G S u
    · have : ∑ w ∈ nb G S u, (if X G S w = 3 then (1 : ℤ) else 0) ≤ ∑ _w ∈ nb G S u, (1 : ℤ) :=
        sum_le_sum fun w _ => by split_ifs <;> norm_num
      rw [sum_const, nsmul_eq_mul, mul_one] at this
      rw [if_neg (by omega)]
      linarith
    · have : ∑ w ∈ nb G S u, (if X G S w = 3 then (1 : ℤ) else 0) = 0 :=
        sum_eq_zero fun w hw => if_neg fun h => conflict u hu w hw (by omega) (by omega)
      rw [this, if_pos (by omega)]
      omega
  have hsum := sum_le_sum point
  rw [sum_nb] at hsum
  have hid : ∀ w ∈ S, (if X G S w = 3 then (1 : ℤ) else 0) * (nb G S w).card
      = 2 * (if X G S w = 3 then 1 else 0) := by
    intro w hw
    have := X_of_mem (G := G) hw
    split_ifs <;> linarith
  rw [sum_congr rfl hid, ← mul_sum] at hsum
  have hs2 : ∑ u ∈ S, (5 * X G S u + (-17) + 2 * (if X G S u = 3 then (1 : ℤ) else 0))
      = 5 * ∑ u ∈ S, X G S u + (-17) * S.card
        + 2 * ∑ u ∈ S, (if X G S u = 3 then (1 : ℤ) else 0) := by
    rw [sum_add_distrib, sum_lin, ← mul_sum]
  rw [hs2] at hsum
  have hsub : ∑ u ∈ S, (1 * X G S u + (-3)) ≤ ∑ v, (1 * X G S v + (-3)) :=
    sum_le_sum_of_subset_of_nonneg (subset_univ S) fun v _ _ => by have := hX3 v; linarith
  rw [sum_lin, sum_lin, card_univ] at hsub
  have hmain := sum_X_le S Δ hΔ
  have : (15 * Fintype.card V : ℤ) ≤ (5 * Δ + 3) * S.card := by nlinarith
  exact_mod_cast this

/-! ### The exceptional slacks (Theorem 1 (a) of AMR-2026-058) -/

/-- The subgraph induced by `S`, as a graph on `V`. -/
def Hs (G : SimpleGraph V) (S : Finset V) : SimpleGraph V where
  Adj u w := u ∈ S ∧ w ∈ S ∧ G.Adj u w
  symm := ⟨fun _ _ h => ⟨h.2.1, h.1, h.2.2.symm⟩⟩
  loopless := ⟨fun _ h => G.irrefl h.2.2⟩

instance (S : Finset V) : DecidableRel (Hs G S).Adj := fun u w =>
  decidable_of_iff (u ∈ S ∧ w ∈ S ∧ G.Adj u w) Iff.rfl

/-- The handshake lemma in the subgraph induced by `S`. -/
lemma even_sum_nb (S : Finset V) : Even (∑ u ∈ S, (nb G S u).card) := by
  have h := (Hs G S).sum_degrees_eq_twice_card_edges
  have e : ∀ u, (Hs G S).degree u = if u ∈ S then (nb G S u).card else 0 := by
    intro u
    rw [← SimpleGraph.card_neighborFinset_eq_degree]
    split_ifs with hu
    · congr 1; ext w
      rw [SimpleGraph.mem_neighborFinset, mem_nb]
      exact ⟨fun h => ⟨h.2.1, h.2.2⟩, fun h => ⟨hu, h.1, h.2⟩⟩
    · rw [card_eq_zero]; ext w
      rw [SimpleGraph.mem_neighborFinset]
      exact ⟨fun h => (hu h.1).elim, fun h => (notMem_empty _ h).elim⟩
  simp_rw [e] at h
  rw [sum_ite_mem, univ_inter] at h
  exact ⟨_, h.trans (two_mul _)⟩

lemma sum_X_S (S : Finset V) :
    ∑ u ∈ S, X G S u = ((∑ u ∈ S, (nb G S u).card : ℕ) : ℤ) + S.card := by
  rw [sum_congr rfl fun u hu => X_of_mem (G := G) hu, sum_add_distrib]
  push_cast; simp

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

/-- **ERR:IC.** The slack `(5Δ+3) s - 15 n` is `5 Y + Z` with `Y, Z ≥ 0` and `Z` even
(Lemma 4 of AMR-2026-058, in the form used). -/
theorem err_slack (S : Finset V) (hS : IsERR G S) (Δ : ℕ) (hΔ : ∀ v, G.degree v ≤ Δ) :
    ∃ Y Z : ℤ, 0 ≤ Y ∧ 0 ≤ Z ∧ Even Z ∧
      ((5 * Δ + 3) * S.card : ℤ) - 15 * Fintype.card V = 5 * Y + Z := by
  obtain ⟨h3, hsd⟩ := hS
  have hX3 : ∀ v, 3 ≤ X G S v := fun v => by rw [X]; exact_mod_cast h3 v
  have conflict : ∀ u ∈ S, ∀ w ∈ nb G S u, X G S u ≤ 3 → X G S w ≤ 3 → False := by
    intro u hu w hw hu3 hw3
    obtain ⟨hwS, hadj⟩ := mem_nb.mp hw
    have hne : u ≠ w := G.ne_of_adj hadj
    have h0 := hsd u w hne
    have hA := card_sdiff_add_two (A := I G S u) (B := I G S w) hne (mem_I_self hu)
      (mem_I_of_adj hwS hadj) (mem_I_of_adj hu hadj.symm) (mem_I_self hwS)
    have hB := card_sdiff_add_two (A := I G S w) (B := I G S u) hne (mem_I_of_adj hu hadj.symm)
      (mem_I_self hwS) (mem_I_self hu) (mem_I_of_adj hwS hadj)
    have := card_symmDiff_le (I G S u) (I G S w)
    rw [X] at hu3 hw3
    omega
  have point : ∀ u ∈ S, ∑ w ∈ nb G S u, (if X G S w = 3 then (1 : ℤ) else 0)
      ≤ 5 * X G S u + (-17) + 2 * (if X G S u = 3 then 1 else 0) := by
    intro u hu
    have hc := X_of_mem (G := G) hu
    have hu3 := hX3 u
    by_cases h4 : 4 ≤ X G S u
    · have : ∑ w ∈ nb G S u, (if X G S w = 3 then (1 : ℤ) else 0) ≤ ∑ _w ∈ nb G S u, (1 : ℤ) :=
        sum_le_sum fun w _ => by split_ifs <;> norm_num
      rw [sum_const, nsmul_eq_mul, mul_one] at this
      rw [if_neg (by omega)]
      linarith
    · have : ∑ w ∈ nb G S u, (if X G S w = 3 then (1 : ℤ) else 0) = 0 :=
        sum_eq_zero fun w hw => if_neg fun h => conflict u hu w hw (by omega) (by omega)
      rw [this, if_pos (by omega)]
      omega
  have hsum := sum_le_sum point
  rw [sum_nb] at hsum
  have hid : ∀ w ∈ S, (if X G S w = 3 then (1 : ℤ) else 0) * (nb G S w).card
      = 2 * (if X G S w = 3 then 1 else 0) := by
    intro w hw
    have := X_of_mem (G := G) hw
    split_ifs <;> linarith
  rw [sum_congr rfl hid, ← mul_sum] at hsum
  have hs2 : ∑ u ∈ S, (5 * X G S u + (-17) + 2 * (if X G S u = 3 then (1 : ℤ) else 0))
      = 5 * ∑ u ∈ S, X G S u + (-17) * S.card
        + 2 * ∑ u ∈ S, (if X G S u = 3 then (1 : ℤ) else 0) := by
    rw [sum_add_distrib, sum_lin, ← mul_sum]
  rw [hs2] at hsum
  have hsub : ∑ u ∈ S, (1 * X G S u + (-3)) ≤ ∑ v, (1 * X G S v + (-3)) :=
    sum_le_sum_of_subset_of_nonneg (subset_univ S) fun v _ _ => by have := hX3 v; linarith
  rw [sum_lin, sum_lin, card_univ] at hsub
  have hmain := sum_X_le S Δ hΔ
  obtain ⟨r, hr⟩ := even_sum_nb (G := G) S
  have hXS := sum_X_S (G := G) S
  refine ⟨(Δ + 4) * S.card - 3 * Fintype.card V - ∑ u ∈ S, X G S u,
    5 * ∑ u ∈ S, X G S u - 17 * S.card, by nlinarith, by nlinarith, ⟨5 * r - 6 * S.card, ?_⟩,
    by ring⟩
  rw [hXS, hr]; push_cast; ring

/-- **Theorem 1 (a) of AMR-2026-058, ERR:IC.** The slack `(5Δ+3) s - 15 n` is neither `1`
nor `3`. -/
theorem err_slack_ne (S : Finset V) (hS : IsERR G S) (Δ : ℕ) (hΔ : ∀ v, G.degree v ≤ Δ) :
    ((5 * Δ + 3) * S.card : ℤ) - 15 * Fintype.card V ≠ 1 ∧
    ((5 * Δ + 3) * S.card : ℤ) - 15 * Fintype.card V ≠ 3 := by
  obtain ⟨Y, Z, hY, hZ, ⟨r, hr⟩, e⟩ := err_slack S hS Δ hΔ
  rw [e]
  constructor <;> omega

/-! #### Redundant codes -/

section RED

variable {S : Finset V}

lemma card_nb_le (S : Finset V) (u : V) : (nb G S u).card ≤ G.degree u := by
  rw [← SimpleGraph.card_neighborFinset_eq_degree]
  exact card_le_card fun w hw => by
    rw [SimpleGraph.mem_neighborFinset]; exact (mem_nb.mp hw).2

/-- In a RED:IC, a detector with `x = 2` has no neighbour `u` in `S` with `x_u ≤ 3`. -/
lemma red_conflict (hS : IsRED G S) {u w : V} (hu : u ∈ S) (hw : w ∈ nb G S u)
    (hXw : X G S w = 2) (hXu : X G S u ≤ 3) : False := by
  obtain ⟨hwS, hadj⟩ := mem_nb.mp hw
  have hne : u ≠ w := G.ne_of_adj hadj
  have h0 := hS.2 u w hne
  have hA := card_sdiff_add_two (A := I G S u) (B := I G S w) hne (mem_I_self hu)
    (mem_I_of_adj hwS hadj) (mem_I_of_adj hu hadj.symm) (mem_I_self hwS)
  have hB := card_sdiff_add_two (A := I G S w) (B := I G S u) hne (mem_I_of_adj hu hadj.symm)
    (mem_I_self hwS) (mem_I_self hu) (mem_I_of_adj hwS hadj)
  have := card_symmDiff_le (I G S u) (I G S w)
  rw [X] at hXw hXu
  omega

variable (G) in
/-- `L(u)`: the number of neighbours `w ∈ S` of `u` with `x_w = 2`. -/
def Lf (S : Finset V) (u : V) : ℤ := (((nb G S u).filter fun w => X G S w = 2).card : ℤ)

variable (G) in
/-- The charge of `u ∈ S` after discharging: `2 x_u - 5 + [x_u = 2] - L(u)`. -/
def fc (S : Finset V) (u : V) : ℤ :=
  2 * X G S u - 5 + (if X G S u = 2 then 1 else 0) - Lf G S u

lemma Lf_nonneg (u : V) : 0 ≤ Lf G S u := by unfold Lf; positivity

lemma Lf_le (u : V) : Lf G S u ≤ (nb G S u).card := by
  unfold Lf; exact_mod_cast card_filter_le _ _

lemma Lf_eq_zero (hS : IsRED G S) {u : V} (hu : u ∈ S) (h3 : X G S u ≤ 3) : Lf G S u = 0 := by
  unfold Lf
  rw [filter_false_of_mem fun w hw hXw => red_conflict hS hu hw hXw h3, card_empty, Nat.cast_zero]

lemma Lf_le_erase {u w : V} (hw : w ∈ nb G S u) (hXw : X G S w ≠ 2) :
    Lf G S u + 1 ≤ (nb G S u).card := by
  unfold Lf
  have h1 : (nb G S u).filter (fun w => X G S w = 2) ⊆ (nb G S u).erase w := by
    intro y hy
    obtain ⟨hy1, hy2⟩ := mem_filter.mp hy
    exact mem_erase.mpr ⟨fun h => hXw (h ▸ hy2), hy1⟩
  have h2 := card_le_card h1
  rw [card_erase_of_mem hw] at h2
  have : 0 < (nb G S u).card := card_pos.mpr ⟨w, hw⟩
  omega

/-- Each detector with `x = 2` has exactly one neighbour in `S`, so `∑ L(u) = #{u ∈ S : x_u = 2}`. -/
lemma sum_Lf : ∑ u ∈ S, Lf G S u = ∑ u ∈ S, (if X G S u = 2 then (1 : ℤ) else 0) := by
  have e : ∀ u, Lf G S u = ∑ w ∈ nb G S u, (if X G S w = 2 then (1 : ℤ) else 0) := by
    intro u; rw [Lf, sum_boole]
  simp_rw [e]
  rw [sum_nb]
  refine sum_congr rfl fun w hw => ?_
  have := X_of_mem (G := G) hw
  split_ifs with h
  · rw [one_mul]; linarith
  · rw [zero_mul]

lemma sum_fc : ∑ u ∈ S, fc G S u = 2 * ∑ u ∈ S, X G S u - 5 * S.card := by
  have e : ∀ u, fc G S u
      = (2 * X G S u + (-5)) + ((if X G S u = 2 then (1 : ℤ) else 0) - Lf G S u) := by
    intro u; unfold fc; ring
  simp_rw [e]
  rw [sum_add_distrib, sum_lin, sum_sub_distrib, sum_Lf]
  ring

lemma red_fc_nonneg (hS : IsRED G S) {u : V} (hu : u ∈ S) : 0 ≤ fc G S u := by
  unfold fc
  have hc := X_of_mem (G := G) hu
  have h2 : 2 ≤ X G S u := by rw [X]; exact_mod_cast hS.1 u
  by_cases h4 : 4 ≤ X G S u
  · have := Lf_le (G := G) (S := S) u
    rw [if_neg (by omega)]; omega
  · rw [Lf_eq_zero hS hu (by omega)]; split_ifs <;> omega

/-- In a RED:IC with maximum degree at most 3, `∑_{u∈S} (2 x_u - 5) = 4|E(H)| - 3 s ≠ 1`. -/
lemma red_F_ne_one (hS : IsRED G S) (h3 : ∀ v, G.degree v ≤ 3) :
    2 * ∑ u ∈ S, X G S u - 5 * S.card ≠ 1 := by
  intro hF
  rw [← sum_fc] at hF
  have hnn : ∀ u ∈ S, 0 ≤ fc G S u := fun u hu => red_fc_nonneg hS hu
  obtain ⟨u, hu, hfu⟩ : ∃ u ∈ S, 1 ≤ fc G S u := by
    by_contra hcon
    push Not at hcon
    have : ∑ u ∈ S, fc G S u ≤ 0 := sum_nonpos fun u hu => by have := hcon u hu; omega
    omega
  have hzero : ∀ w ∈ S, w ≠ u → fc G S w = 0 := by
    intro w hw hne
    have hsub : ({u, w} : Finset V) ⊆ S := by
      intro y hy
      rcases mem_insert.mp hy with h | h
      · rw [h]; exact hu
      · rw [mem_singleton.mp h]; exact hw
    have := sum_le_sum_of_subset_of_nonneg hsub fun y hy _ => hnn y hy
    rw [sum_pair hne.symm] at this
    have := hnn w hw
    omega
  have hcu := X_of_mem (G := G) hu
  have hX2u : 2 ≤ X G S u := by rw [X]; exact_mod_cast hS.1 u
  have hdeg : ((nb G S u).card : ℤ) ≤ 3 := by exact_mod_cast (card_nb_le S u).trans (h3 u)
  have hLu0 := Lf_nonneg (G := G) (S := S) u
  unfold fc at hfu
  have hXu2 : X G S u ≠ 2 := by intro h; rw [if_pos h] at hfu; omega
  rw [if_neg hXu2] at hfu
  have hlt : Lf G S u < (nb G S u).card := by omega
  obtain ⟨w, hw, hXw⟩ : ∃ w ∈ nb G S u, X G S w ≠ 2 := by
    by_contra hcon
    push Not at hcon
    have : Lf G S u = (nb G S u).card := by
      unfold Lf; rw [filter_true_of_mem hcon]
    omega
  obtain ⟨hwS, hadj⟩ := mem_nb.mp hw
  have hne : w ≠ u := (G.ne_of_adj hadj).symm
  have hfw := hzero w hwS hne
  have huw : u ∈ nb G S w := mem_nb.mpr ⟨hu, hadj.symm⟩
  have h1 := Lf_le_erase huw hXu2
  have hcw := X_of_mem (G := G) hwS
  unfold fc at hfw
  rw [if_neg hXw] at hfw
  by_cases h3w : X G S w ≤ 3
  · rw [Lf_eq_zero hS hwS h3w] at hfw; omega
  · omega

/-- **RED:IC.** With `F = ∑_{u∈S} (2 x_u - 5) = 4|E(H)| - 3s` (Lemma 4 of AMR-2026-058, in
the form used): `0 ≤ F ≤ δ`, `δ - F` is even, and `F ≠ 1` if the maximum degree is at most 3. -/
theorem red_slack (hS : IsRED G S) (Δ : ℕ) (hΔ : ∀ v, G.degree v ≤ Δ) :
    ∃ F E : ℤ, 0 ≤ F ∧ F = 4 * E - 3 * S.card ∧
      F ≤ (2 * Δ + 1) * S.card - 4 * Fintype.card V ∧
      Even ((2 * Δ + 1) * S.card - 4 * Fintype.card V - F) ∧
      ((∀ v, G.degree v ≤ 3) → F ≠ 1) := by
  have hX2 : ∀ v, 2 ≤ X G S v := fun v => by rw [X]; exact_mod_cast hS.1 v
  have hF0 : 0 ≤ 2 * ∑ u ∈ S, X G S u - 5 * S.card := by
    rw [← sum_fc]; exact sum_nonneg fun u hu => red_fc_nonneg hS hu
  obtain ⟨r, hr⟩ := even_sum_nb (G := G) S
  have hXS := sum_X_S (G := G) S
  have hsub : ∑ u ∈ S, (1 * X G S u + (-2)) ≤ ∑ v, (1 * X G S v + (-2)) :=
    sum_le_sum_of_subset_of_nonneg (subset_univ S) fun v _ _ => by have := hX2 v; linarith
  rw [sum_lin, sum_lin, card_univ] at hsub
  have hmain := sum_X_le S Δ hΔ
  refine ⟨2 * ∑ u ∈ S, X G S u - 5 * S.card, r, hF0, ?_, by nlinarith,
    ⟨(Δ : ℤ) * S.card + 3 * S.card - 2 * Fintype.card V - ∑ u ∈ S, X G S u, by ring⟩,
    fun h3 => red_F_ne_one hS h3⟩
  rw [hXS, hr]; push_cast; ring

/-- **Theorem 1 (a) of AMR-2026-058, RED:IC, `d` odd.** The slack `(2Δ+1) s - 4 n` is not `1`. -/
theorem red_slack_ne_one (hS : IsRED G S) (Δ : ℕ) (hΔ : ∀ v, G.degree v ≤ Δ) (hodd : Odd Δ) :
    ((2 * Δ + 1) * S.card : ℤ) - 4 * Fintype.card V ≠ 1 := by
  obtain ⟨F, E, h0, hFE, hle, ⟨r, hr⟩, -⟩ := red_slack hS Δ hΔ
  obtain ⟨k, hk⟩ := hodd
  have e1 : ((2 * Δ + 1) * S.card : ℤ) = 4 * ((k : ℤ) * S.card) + 3 * S.card := by
    rw [hk]; push_cast; ring
  rw [e1] at hle hr ⊢
  omega

/-- **Theorem 1 (a) of AMR-2026-058, RED:IC, `d = 3`.** The slack `7 s - 4 n` is not `3`. -/
theorem red_slack_ne_three (hS : IsRED G S) (hΔ : ∀ v, G.degree v ≤ 3) :
    (7 * S.card : ℤ) - 4 * Fintype.card V ≠ 3 := by
  obtain ⟨F, E, h0, hFE, hle, ⟨r, hr⟩, hne⟩ := red_slack hS 3 hΔ
  have hne := hne hΔ
  have e1 : ((2 * ((3 : ℕ) : ℤ) + 1) * S.card : ℤ) = 7 * S.card := by push_cast; ring
  rw [e1] at hle hr
  omega

end RED

/-! #### The bounds `s ≥ F(d,n)` -/

lemma step_up {q s s0 a : ℤ} (hq : 0 ≤ q) (hb : a ≤ q * s) (h2 : q * s0 < a + q)
    (hne : s ≠ s0) : s0 + 1 ≤ s := by
  by_contra h
  have h1 : s ≤ s0 - 1 := by omega
  have := mul_le_mul_of_nonneg_left h1 hq
  nlinarith

/-- **Theorem 1 (a), RED:IC, `d` odd.** If `(2d+1) s₀ - 4 n = 1` (so `s₀ = ⌈4n/(2d+1)⌉` and `n`
is exceptional), every RED:IC has at least `s₀ + 1` vertices. -/
theorem red_F_odd {S : Finset V} (hS : IsRED G S) (d : ℕ) (hd : ∀ v, G.degree v ≤ d)
    (hodd : Odd d) (s0 : ℕ) (hex : ((2 * d + 1) * s0 : ℤ) - 4 * Fintype.card V = 1) :
    s0 + 1 ≤ S.card := by
  have hb : (4 * Fintype.card V : ℤ) ≤ (2 * d + 1) * S.card := by
    exact_mod_cast red_bound S hS d hd
  have := step_up (q := 2 * d + 1) (s := S.card) (s0 := s0) (a := 4 * Fintype.card V)
    (by positivity) hb (by obtain ⟨k, rfl⟩ := hodd; push_cast at hex ⊢; linarith)
    (fun h => red_slack_ne_one hS d hd hodd (by rw [h]; exact hex))
  exact_mod_cast this

/-- **Theorem 1 (a), RED:IC, `d = 3`.** If `7 s₀ - 4 n = 3`, every RED:IC has at least
`s₀ + 1` vertices. -/
theorem red_F_three {S : Finset V} (hS : IsRED G S) (hd : ∀ v, G.degree v ≤ 3) (s0 : ℕ)
    (hex : (7 * s0 : ℤ) - 4 * Fintype.card V = 3) : s0 + 1 ≤ S.card := by
  have hb : (4 * Fintype.card V : ℤ) ≤ 7 * S.card := by exact_mod_cast red_bound S hS 3 hd
  have := step_up (q := 7) (s := S.card) (s0 := s0) (a := 4 * Fintype.card V)
    (by norm_num) hb (by linarith) (fun h => red_slack_ne_three hS hd (by rw [h]; exact hex))
  exact_mod_cast this

/-- **Theorem 1 (a), DET:IC.** If `(6d+7) s₀ - 18 n = 1`, every DET:IC has at least `s₀ + 1`
vertices. -/
theorem det_F {S : Finset V} (hS : IsDET G S) (d : ℕ) (hd : ∀ v, G.degree v ≤ d) (s0 : ℕ)
    (hex : ((6 * d + 7) * s0 : ℤ) - 18 * Fintype.card V = 1) : s0 + 1 ≤ S.card := by
  have hb : (18 * Fintype.card V : ℤ) ≤ (6 * d + 7) * S.card := by
    exact_mod_cast det_bound S hS d hd
  have := step_up (q := 6 * d + 7) (s := S.card) (s0 := s0) (a := 18 * Fintype.card V)
    (by positivity) hb (by linarith)
    (fun h => det_slack_ne_one S hS d hd (by rw [h]; exact hex))
  exact_mod_cast this

/-- **Theorem 1 (a), ERR:IC.** If `d ≥ 1` and `(5d+3) s₀ - 15 n ∈ {1, 3}`, every ERR:IC has at
least `s₀ + 1` vertices. -/
theorem err_F {S : Finset V} (hS : IsERR G S) (d : ℕ) (hd1 : 1 ≤ d) (hd : ∀ v, G.degree v ≤ d)
    (s0 : ℕ) (hex : ((5 * d + 3) * s0 : ℤ) - 15 * Fintype.card V = 1 ∨
      ((5 * d + 3) * s0 : ℤ) - 15 * Fintype.card V = 3) : s0 + 1 ≤ S.card := by
  have hb : (15 * Fintype.card V : ℤ) ≤ (5 * d + 3) * S.card := by
    exact_mod_cast err_bound S hS d hd
  have hd1' : (1 : ℤ) ≤ d := by exact_mod_cast hd1
  have := step_up (q := 5 * d + 3) (s := S.card) (s0 := s0) (a := 15 * Fintype.card V)
    (by positivity) hb (by rcases hex with h | h <;> linarith)
    (fun h => by
      have := err_slack_ne S hS d hd
      rw [h] at this
      rcases hex with h' | h'
      · exact this.1 h'
      · exact this.2 h')
  exact_mod_cast this

/-! ### Gluing (Lemma 5 of AMR-2026-058) -/

lemma mem_I {S : Finset V} {u v : V} : v ∈ I G S u ↔ (v = u ∨ G.Adj u v) ∧ v ∈ S := by
  rw [I, mem_inter, mem_N]

lemma card_symmDiff_eq (A B : Finset V) :
    (symmDiff A B).card + 2 * (A ∩ B).card = A.card + B.card := by
  rw [Finset.symmDiff_def, card_union_of_disjoint disjoint_sdiff_sdiff]
  have h1 := card_sdiff_add_card_inter A B
  have h2 := card_sdiff_add_card_inter B A
  rw [inter_comm] at h2
  omega

/-- A kind of code, described by the least size `m` of the sets `N_S[v]` and a condition
`P |A| |B| |A ∩ B|` for the sets `A`, `B` of two different vertices. `K` is the least size of
`N_S[x]` required at the edge used for gluing. -/
structure Kind where
  m : ℕ
  K : ℕ
  P : ℕ → ℕ → ℕ → Prop
  mono : ∀ a b c c', c' ≤ c → P a b c → P a b c'
  zero : ∀ a b, m ≤ a → m ≤ b → P a b 0
  one : ∀ a b, m ≤ a → m ≤ b → (K ≤ a ∨ K ≤ b) → P a b 1

variable (G) in
def IsCode (κ : Kind) (S : Finset V) : Prop :=
  (∀ v, κ.m ≤ (I G S v).card) ∧
    ∀ u v, u ≠ v → κ.P (I G S u).card (I G S v).card (I G S u ∩ I G S v).card

def kRED : Kind where
  m := 2
  K := 0
  P a b c := 2 + 2 * c ≤ a + b
  mono := by intro a b c c' h h'; omega
  zero := by intro a b h h'; omega
  one := by intro a b h h' _; omega

def kDET : Kind where
  m := 2
  K := 3
  P a b c := c + 2 ≤ a ∨ c + 2 ≤ b
  mono := by intro a b c c' h h'; omega
  zero := by intro a b h h'; omega
  one := by intro a b h h' h''; omega

def kERR : Kind where
  m := 3
  K := 0
  P a b c := 3 + 2 * c ≤ a + b
  mono := by intro a b c c' h h'; omega
  zero := by intro a b h h'; omega
  one := by intro a b h h' _; omega

lemma isRED_iff {S : Finset V} : IsRED G S ↔ IsCode G kRED S := by
  refine and_congr Iff.rfl (forall_congr' fun u => forall_congr' fun v =>
    imp_congr_right fun _ => ?_)
  have := card_symmDiff_eq (I G S u) (I G S v)
  show _ ↔ 2 + 2 * _ ≤ _ + _
  omega

lemma isERR_iff {S : Finset V} : IsERR G S ↔ IsCode G kERR S := by
  refine and_congr Iff.rfl (forall_congr' fun u => forall_congr' fun v =>
    imp_congr_right fun _ => ?_)
  have := card_symmDiff_eq (I G S u) (I G S v)
  show _ ↔ 3 + 2 * _ ≤ _ + _
  omega

lemma isDET_iff {S : Finset V} : IsDET G S ↔ IsCode G kDET S := by
  refine and_congr Iff.rfl (forall_congr' fun u => forall_congr' fun v =>
    imp_congr_right fun _ => ?_)
  have h1 := card_sdiff_add_card_inter (I G S u) (I G S v)
  have h2 := card_sdiff_add_card_inter (I G S v) (I G S u)
  rw [inter_comm] at h2
  show _ ↔ _ + 2 ≤ _ ∨ _ + 2 ≤ _
  omega

section Glue

variable {α β : Type*} [Fintype α] [DecidableEq α] [Fintype β] [DecidableEq β]

/-- The graph `G - xy`. -/
def del (H : SimpleGraph α) (x y : α) : SimpleGraph α where
  Adj a a' := H.Adj a a' ∧ ¬(a = x ∧ a' = y) ∧ ¬(a = y ∧ a' = x)
  symm := ⟨fun _ _ h => ⟨h.1.symm, fun h' => h.2.2 ⟨h'.2, h'.1⟩, fun h' => h.2.1 ⟨h'.2, h'.1⟩⟩⟩
  loopless := ⟨fun _ h => H.irrefl h.1⟩

/-- Lemma 5: remove `x₁y₁` from `G₁` and `x₂y₂` from `G₂`, and add `x₁y₂` and `y₁x₂`. -/
def glue (G1 : SimpleGraph α) (G2 : SimpleGraph β) (x1 y1 : α) (x2 y2 : β) :
    SimpleGraph (α ⊕ β) where
  Adj p q := match p, q with
    | .inl a, .inl a' => (del G1 x1 y1).Adj a a'
    | .inr b, .inr b' => (del G2 x2 y2).Adj b b'
    | .inl a, .inr b => (a = x1 ∧ b = y2) ∨ (a = y1 ∧ b = x2)
    | .inr b, .inl a => (a = x1 ∧ b = y2) ∨ (a = y1 ∧ b = x2)
  symm := ⟨by
    rintro (a | b) (a' | b') h
    · exact (del G1 x1 y1).adj_symm h
    · exact h
    · exact h
    · exact (del G2 x2 y2).adj_symm h⟩
  loopless := ⟨by
    rintro (a | b) h
    · exact (del G1 x1 y1).loopless.irrefl a h
    · exact (del G2 x2 y2).loopless.irrefl b h⟩

variable {G1 : SimpleGraph α} [DecidableRel G1.Adj] {G2 : SimpleGraph β} [DecidableRel G2.Adj]
  {x1 y1 : α} {x2 y2 : β}

instance (H : SimpleGraph α) [DecidableRel H.Adj] (x y : α) : DecidableRel (del H x y).Adj :=
  fun a a' => inferInstanceAs (Decidable (H.Adj a a' ∧ ¬(a = x ∧ a' = y) ∧ ¬(a = y ∧ a' = x)))

instance : DecidableRel (glue G1 G2 x1 y1 x2 y2).Adj := fun p q =>
  match p, q with
  | .inl a, .inl a' => inferInstanceAs (Decidable ((del G1 x1 y1).Adj a a'))
  | .inr b, .inr b' => inferInstanceAs (Decidable ((del G2 x2 y2).Adj b b'))
  | .inl a, .inr b => inferInstanceAs (Decidable ((a = x1 ∧ b = y2) ∨ (a = y1 ∧ b = x2)))
  | .inr b, .inl a => inferInstanceAs (Decidable ((a = x1 ∧ b = y2) ∨ (a = y1 ∧ b = x2)))

@[simp] lemma del_adj {H : SimpleGraph α} {x y a a' : α} :
    (del H x y).Adj a a' ↔ H.Adj a a' ∧ ¬(a = x ∧ a' = y) ∧ ¬(a = y ∧ a' = x) := Iff.rfl
@[simp] lemma glue_ll {a a' : α} :
    (glue G1 G2 x1 y1 x2 y2).Adj (.inl a) (.inl a') ↔ (del G1 x1 y1).Adj a a' := Iff.rfl
@[simp] lemma glue_rr {b b' : β} :
    (glue G1 G2 x1 y1 x2 y2).Adj (.inr b) (.inr b') ↔ (del G2 x2 y2).Adj b b' := Iff.rfl
@[simp] lemma glue_lr {a : α} {b : β} :
    (glue G1 G2 x1 y1 x2 y2).Adj (.inl a) (.inr b) ↔ (a = x1 ∧ b = y2) ∨ (a = y1 ∧ b = x2) :=
  Iff.rfl
@[simp] lemma glue_rl {a : α} {b : β} :
    (glue G1 G2 x1 y1 x2 y2).Adj (.inr b) (.inl a) ↔ (a = x1 ∧ b = y2) ∨ (a = y1 ∧ b = x2) :=
  Iff.rfl

/-- Hypotheses of Lemma 5 on one side. -/
structure Side (H : SimpleGraph α) [DecidableRel H.Adj] (S : Finset α) (x y : α) : Prop where
  adj : H.Adj x y
  x_notMem : x ∉ S
  y_mem : y ∈ S

variable {S1 : Finset α} {S2 : Finset β}

lemma I_glue_inl (h1 : Side G1 S1 x1 y1) (h2 : Side G2 S2 x2 y2) {a : α} (ha : a ≠ x1) :
    I (glue G1 G2 x1 y1 x2 y2) (S1.disjSum S2) (.inl a) = (I G1 S1 a).disjSum ∅ := by
  have := h1.x_notMem; have := h2.x_notMem
  ext (a' | b) <;> simp only [mem_I, inl_mem_disjSum, inr_mem_disjSum, glue_ll, glue_lr,
    del_adj, Sum.inl.injEq, reduceCtorEq, false_or, notMem_empty, iff_false] <;> aesop

lemma I_glue_x1 (h1 : Side G1 S1 x1 y1) (h2 : Side G2 S2 x2 y2) :
    I (glue G1 G2 x1 y1 x2 y2) (S1.disjSum S2) (.inl x1)
      = ((I G1 S1 x1).erase y1).disjSum {y2} := by
  have := h1.x_notMem; have := h2.y_mem; have hne := G1.ne_of_adj h1.adj
  ext (a' | b) <;> simp only [mem_I, inl_mem_disjSum, inr_mem_disjSum, glue_ll, glue_lr,
    del_adj, Sum.inl.injEq, reduceCtorEq, false_or, mem_erase, mem_singleton] <;> aesop

lemma I_glue_inr (h1 : Side G1 S1 x1 y1) (h2 : Side G2 S2 x2 y2) {b : β} (hb : b ≠ x2) :
    I (glue G1 G2 x1 y1 x2 y2) (S1.disjSum S2) (.inr b) = (∅ : Finset α).disjSum (I G2 S2 b) := by
  have := h1.x_notMem; have := h2.x_notMem
  ext (a | b') <;> simp only [mem_I, inl_mem_disjSum, inr_mem_disjSum, glue_rr,
    glue_rl, del_adj, Sum.inr.injEq, reduceCtorEq, false_or, notMem_empty, iff_false] <;> aesop

lemma I_glue_x2 (h1 : Side G1 S1 x1 y1) (h2 : Side G2 S2 x2 y2) :
    I (glue G1 G2 x1 y1 x2 y2) (S1.disjSum S2) (.inr x2)
      = ({y1} : Finset α).disjSum ((I G2 S2 x2).erase y2) := by
  have := h2.x_notMem; have := h1.y_mem; have hne := G2.ne_of_adj h2.adj
  ext (a | b') <;> simp only [mem_I, inl_mem_disjSum, inr_mem_disjSum, glue_rr,
    glue_rl, del_adj, Sum.inr.injEq, reduceCtorEq, false_or, mem_erase, mem_singleton] <;> aesop

lemma card_inter_disjSum (A C : Finset α) (B D : Finset β) :
    (A.disjSum B ∩ C.disjSum D).card ≤ (A ∩ C).card + (B ∩ D).card := by
  rw [← card_disjSum]
  refine card_le_card fun p hp => ?_
  rcases p with a | b <;> simp_all [mem_inter]

lemma y1_mem_I (h1 : Side G1 S1 x1 y1) : y1 ∈ I G1 S1 x1 :=
  mem_I_of_adj h1.y_mem h1.adj

end Glue
section Glue2

variable {α β : Type*} [Fintype α] [DecidableEq α] [Fintype β] [DecidableEq β]
  {G1 : SimpleGraph α} [DecidableRel G1.Adj] {G2 : SimpleGraph β} [DecidableRel G2.Adj]
  {x1 y1 : α} {x2 y2 : β} {S1 : Finset α} {S2 : Finset β}

lemma card_I_glue_inl (h1 : Side G1 S1 x1 y1) (h2 : Side G2 S2 x2 y2) (a : α) :
    (I (glue G1 G2 x1 y1 x2 y2) (S1.disjSum S2) (.inl a)).card = (I G1 S1 a).card := by
  by_cases ha : a = x1
  · subst ha
    rw [I_glue_x1 h1 h2, card_disjSum, card_singleton, card_erase_of_mem (y1_mem_I h1)]
    have : 0 < (I G1 S1 a).card := card_pos.mpr ⟨_, y1_mem_I h1⟩
    omega
  · rw [I_glue_inl h1 h2 ha, card_disjSum, card_empty, add_zero]

lemma card_I_glue_inr (h1 : Side G1 S1 x1 y1) (h2 : Side G2 S2 x2 y2) (b : β) :
    (I (glue G1 G2 x1 y1 x2 y2) (S1.disjSum S2) (.inr b)).card = (I G2 S2 b).card := by
  by_cases hb : b = x2
  · subst hb
    rw [I_glue_x2 h1 h2, card_disjSum, card_singleton, card_erase_of_mem (y1_mem_I h2)]
    have : 0 < (I G2 S2 b).card := card_pos.mpr ⟨_, y1_mem_I h2⟩
    omega
  · rw [I_glue_inr h1 h2 hb, card_disjSum, card_empty, zero_add]

lemma inter_glue_ll (h1 : Side G1 S1 x1 y1) (h2 : Side G2 S2 x2 y2) {a a' : α} (hne : a ≠ a') :
    (I (glue G1 G2 x1 y1 x2 y2) (S1.disjSum S2) (.inl a) ∩
      I (glue G1 G2 x1 y1 x2 y2) (S1.disjSum S2) (.inl a')).card
      ≤ (I G1 S1 a ∩ I G1 S1 a').card := by
  by_cases ha : a = x1
  · subst ha
    rw [I_glue_x1 h1 h2, I_glue_inl h1 h2 hne.symm]
    refine (card_inter_disjSum _ _ _ _).trans ?_
    rw [inter_empty, card_empty, add_zero]
    exact card_le_card (inter_subset_inter (erase_subset _ _) subset_rfl)
  · by_cases ha' : a' = x1
    · subst ha'
      rw [I_glue_x1 h1 h2, I_glue_inl h1 h2 ha]
      refine (card_inter_disjSum _ _ _ _).trans ?_
      rw [empty_inter, card_empty, add_zero]
      exact card_le_card (inter_subset_inter subset_rfl (erase_subset _ _))
    · rw [I_glue_inl h1 h2 ha, I_glue_inl h1 h2 ha']
      refine (card_inter_disjSum _ _ _ _).trans ?_
      rw [inter_empty, card_empty, add_zero]

lemma inter_glue_rr (h1 : Side G1 S1 x1 y1) (h2 : Side G2 S2 x2 y2) {b b' : β} (hne : b ≠ b') :
    (I (glue G1 G2 x1 y1 x2 y2) (S1.disjSum S2) (.inr b) ∩
      I (glue G1 G2 x1 y1 x2 y2) (S1.disjSum S2) (.inr b')).card
      ≤ (I G2 S2 b ∩ I G2 S2 b').card := by
  by_cases hb : b = x2
  · subst hb
    rw [I_glue_x2 h1 h2, I_glue_inr h1 h2 hne.symm]
    refine (card_inter_disjSum _ _ _ _).trans ?_
    rw [inter_empty, card_empty, zero_add]
    exact card_le_card (inter_subset_inter (erase_subset _ _) subset_rfl)
  · by_cases hb' : b' = x2
    · subst hb'
      rw [I_glue_x2 h1 h2, I_glue_inr h1 h2 hb]
      refine (card_inter_disjSum _ _ _ _).trans ?_
      rw [empty_inter, card_empty, zero_add]
      exact card_le_card (inter_subset_inter subset_rfl (erase_subset _ _))
    · rw [I_glue_inr h1 h2 hb, I_glue_inr h1 h2 hb']
      refine (card_inter_disjSum _ _ _ _).trans ?_
      rw [inter_empty, card_empty, zero_add]

lemma card_erase_inter_self {γ : Type*} [DecidableEq γ] (A : Finset γ) (y : γ) :
    (A.erase y ∩ {y}).card = 0 := by
  rw [card_eq_zero, eq_empty_iff_forall_notMem]
  intro z hz
  simp at hz

lemma card_self_inter_erase {γ : Type*} [DecidableEq γ] (A : Finset γ) (y : γ) :
    ({y} ∩ A.erase y).card = 0 := by
  rw [inter_comm]; exact card_erase_inter_self A y

lemma card_inter_single_le {γ : Type*} [DecidableEq γ] (A : Finset γ) (y : γ) :
    (A ∩ {y}).card ≤ 1 :=
  (card_le_card inter_subset_right).trans (card_singleton y).le

lemma card_single_inter_le {γ : Type*} [DecidableEq γ] (A : Finset γ) (y : γ) :
    ({y} ∩ A).card ≤ 1 :=
  (card_le_card inter_subset_left).trans (card_singleton y).le

lemma inter_glue_lr (h1 : Side G1 S1 x1 y1) (h2 : Side G2 S2 x2 y2) (a : α) (b : β) :
    (I (glue G1 G2 x1 y1 x2 y2) (S1.disjSum S2) (.inl a) ∩
      I (glue G1 G2 x1 y1 x2 y2) (S1.disjSum S2) (.inr b)).card = 0 ∨
    ((I (glue G1 G2 x1 y1 x2 y2) (S1.disjSum S2) (.inl a) ∩
      I (glue G1 G2 x1 y1 x2 y2) (S1.disjSum S2) (.inr b)).card ≤ 1 ∧ (a = x1 ∨ b = x2)) := by
  by_cases ha : a = x1 <;> by_cases hb : b = x2
  · subst ha hb
    left
    rw [I_glue_x1 h1 h2, I_glue_x2 h1 h2]
    have := card_inter_disjSum ((I G1 S1 a).erase y1) {y1} {y2} ((I G2 S2 b).erase y2)
    rw [card_erase_inter_self, card_self_inter_erase] at this
    omega
  · right
    subst ha
    rw [I_glue_x1 h1 h2, I_glue_inr h1 h2 hb]
    have := card_inter_disjSum ((I G1 S1 a).erase y1) ∅ {y2} (I G2 S2 b)
    rw [inter_empty, card_empty] at this
    have := card_single_inter_le (I G2 S2 b) y2
    exact ⟨by omega, Or.inl rfl⟩
  · right
    subst hb
    rw [I_glue_inl h1 h2 ha, I_glue_x2 h1 h2]
    have := card_inter_disjSum (I G1 S1 a) {y1} ∅ ((I G2 S2 b).erase y2)
    rw [empty_inter, card_empty] at this
    have := card_inter_single_le (I G1 S1 a) y1
    exact ⟨by omega, Or.inr rfl⟩
  · left
    rw [I_glue_inl h1 h2 ha, I_glue_inr h1 h2 hb]
    have := card_inter_disjSum (I G1 S1 a) ∅ ∅ (I G2 S2 b)
    simp only [inter_empty, empty_inter, card_empty] at this
    omega

lemma Kind.P_small (κ : Kind) {a b c : ℕ} (ha : κ.m ≤ a) (hb : κ.m ≤ b)
    (h : c = 0 ∨ (c ≤ 1 ∧ (κ.K ≤ a ∨ κ.K ≤ b))) : κ.P a b c := by
  rcases h with h | ⟨h, hK⟩
  · rw [h]; exact κ.zero a b ha hb
  · exact κ.mono a b 1 c h (κ.one a b ha hb hK)

/-- **Lemma 5 of AMR-2026-058**, the condition of the code. -/
theorem glue_code (κ : Kind) (h1 : Side G1 S1 x1 y1) (h2 : Side G2 S2 x2 y2)
    (hK1 : κ.K ≤ (I G1 S1 x1).card) (hK2 : κ.K ≤ (I G2 S2 x2).card)
    (hc1 : IsCode G1 κ S1) (hc2 : IsCode G2 κ S2) :
    IsCode (glue G1 G2 x1 y1 x2 y2) κ (S1.disjSum S2) := by
  refine ⟨?_, ?_⟩
  · rintro (a | b)
    · rw [card_I_glue_inl h1 h2]; exact hc1.1 a
    · rw [card_I_glue_inr h1 h2]; exact hc2.1 b
  · rintro (a | b) (a' | b') hne
    · have hne' : a ≠ a' := fun h => hne (by rw [h])
      rw [card_I_glue_inl h1 h2, card_I_glue_inl h1 h2]
      exact κ.mono _ _ _ _ (inter_glue_ll h1 h2 hne') (hc1.2 a a' hne')
    · refine κ.P_small (by rw [card_I_glue_inl h1 h2]; exact hc1.1 a)
        (by rw [card_I_glue_inr h1 h2]; exact hc2.1 b') ?_
      rcases inter_glue_lr h1 h2 a b' with h | ⟨h, hx⟩
      · exact Or.inl h
      · refine Or.inr ⟨h, ?_⟩
        rcases hx with rfl | rfl
        · left; rw [card_I_glue_inl h1 h2]; exact hK1
        · right; rw [card_I_glue_inr h1 h2]; exact hK2
    · refine κ.P_small (by rw [card_I_glue_inr h1 h2]; exact hc2.1 b)
        (by rw [card_I_glue_inl h1 h2]; exact hc1.1 a') ?_
      rw [inter_comm]
      rcases inter_glue_lr h1 h2 a' b with h | ⟨h, hx⟩
      · exact Or.inl h
      · refine Or.inr ⟨h, ?_⟩
        rcases hx with rfl | rfl
        · right; rw [card_I_glue_inl h1 h2]; exact hK1
        · left; rw [card_I_glue_inr h1 h2]; exact hK2
    · have hne' : b ≠ b' := fun h => hne (by rw [h])
      rw [card_I_glue_inr h1 h2, card_I_glue_inr h1 h2]
      exact κ.mono _ _ _ _ (inter_glue_rr h1 h2 hne') (hc2.2 b b' hne')

/-! #### Degrees -/

lemma N_glue_inl (hne1 : x1 ≠ y1) {a : α} (ha : a ≠ x1) (ha' : a ≠ y1) :
    N (glue G1 G2 x1 y1 x2 y2) (.inl a) = (N G1 a).disjSum ∅ := by
  ext (a' | b) <;> simp only [mem_N, inl_mem_disjSum, inr_mem_disjSum, glue_ll, glue_lr,
    del_adj, Sum.inl.injEq, reduceCtorEq, false_or, notMem_empty, iff_false] <;> aesop

lemma N_glue_x1 (hne1 : x1 ≠ y1) :
    N (glue G1 G2 x1 y1 x2 y2) (.inl x1) = ((N G1 x1).erase y1).disjSum {y2} := by
  ext (a' | b) <;> simp only [mem_N, inl_mem_disjSum, inr_mem_disjSum, glue_ll, glue_lr,
    del_adj, Sum.inl.injEq, reduceCtorEq, false_or, mem_erase, mem_singleton] <;> aesop

lemma N_glue_y1 (hne1 : x1 ≠ y1) :
    N (glue G1 G2 x1 y1 x2 y2) (.inl y1) = ((N G1 y1).erase x1).disjSum {x2} := by
  ext (a' | b) <;> simp only [mem_N, inl_mem_disjSum, inr_mem_disjSum, glue_ll, glue_lr,
    del_adj, Sum.inl.injEq, reduceCtorEq, false_or, mem_erase, mem_singleton] <;> aesop

lemma N_glue_inr (hne2 : x2 ≠ y2) {b : β} (hb : b ≠ x2) (hb' : b ≠ y2) :
    N (glue G1 G2 x1 y1 x2 y2) (.inr b) = (∅ : Finset α).disjSum (N G2 b) := by
  ext (a | b') <;> simp only [mem_N, inl_mem_disjSum, inr_mem_disjSum, glue_rr,
    glue_rl, del_adj, Sum.inr.injEq, reduceCtorEq, false_or, notMem_empty, iff_false] <;> aesop

lemma N_glue_x2 (hne2 : x2 ≠ y2) :
    N (glue G1 G2 x1 y1 x2 y2) (.inr x2) = ({y1} : Finset α).disjSum ((N G2 x2).erase y2) := by
  ext (a | b') <;> simp only [mem_N, inl_mem_disjSum, inr_mem_disjSum, glue_rr,
    glue_rl, del_adj, Sum.inr.injEq, reduceCtorEq, false_or, mem_erase, mem_singleton] <;> aesop

lemma N_glue_y2 (hne2 : x2 ≠ y2) :
    N (glue G1 G2 x1 y1 x2 y2) (.inr y2) = ({x1} : Finset α).disjSum ((N G2 y2).erase x2) := by
  ext (a | b') <;> simp only [mem_N, inl_mem_disjSum, inr_mem_disjSum, glue_rr,
    glue_rl, del_adj, Sum.inr.injEq, reduceCtorEq, false_or, mem_erase, mem_singleton] <;> aesop

theorem glue_degree (d : ℕ) (hxy1 : G1.Adj x1 y1) (hxy2 : G2.Adj x2 y2)
    (hd1 : ∀ v, G1.degree v = d) (hd2 : ∀ v, G2.degree v = d) :
    ∀ v, (glue G1 G2 x1 y1 x2 y2).degree v = d := by
  have hne1 := G1.ne_of_adj hxy1
  have hne2 := G2.ne_of_adj hxy2
  have hm1 : y1 ∈ N G1 x1 := mem_N.mpr (Or.inr hxy1)
  have hm1' : x1 ∈ N G1 y1 := mem_N.mpr (Or.inr hxy1.symm)
  have hm2 : y2 ∈ N G2 x2 := mem_N.mpr (Or.inr hxy2)
  have hm2' : x2 ∈ N G2 y2 := mem_N.mpr (Or.inr hxy2.symm)
  intro v
  have h := card_N (G := glue G1 G2 x1 y1 x2 y2) v
  rcases v with a | b
  · have ha := card_N (G := G1) a
    rw [hd1] at ha
    by_cases hx : a = x1
    · subst hx
      rw [N_glue_x1 hne1, card_disjSum, card_singleton, card_erase_of_mem hm1] at h
      omega
    · by_cases hy : a = y1
      · subst hy
        rw [N_glue_y1 hne1, card_disjSum, card_singleton, card_erase_of_mem hm1'] at h
        omega
      · rw [N_glue_inl hne1 hx hy, card_disjSum, card_empty] at h
        omega
  · have hb := card_N (G := G2) b
    rw [hd2] at hb
    by_cases hx : b = x2
    · subst hx
      rw [N_glue_x2 hne2, card_disjSum, card_singleton, card_erase_of_mem hm2] at h
      omega
    · by_cases hy : b = y2
      · subst hy
        rw [N_glue_y2 hne2, card_disjSum, card_singleton, card_erase_of_mem hm2'] at h
        omega
      · rw [N_glue_inr hne2 hx hy, card_disjSum, card_empty] at h
        omega

/-! #### Connectivity -/

theorem glue_connected (hxy1 : G1.Adj x1 y1) (hc1 : (del G1 x1 y1).Connected)
    (hc2 : (del G2 x2 y2).Connected) :
    (del (glue G1 G2 x1 y1 x2 y2) (.inl x1) (.inr y2)).Connected := by
  have hne1 := G1.ne_of_adj hxy1
  let f1 : del G1 x1 y1 →g del (glue G1 G2 x1 y1 x2 y2) (.inl x1) (.inr y2) :=
    ⟨Sum.inl, fun {a a'} h => ⟨h, by simp, by simp⟩⟩
  let f2 : del G2 x2 y2 →g del (glue G1 G2 x1 y1 x2 y2) (.inl x1) (.inr y2) :=
    ⟨Sum.inr, fun {b b'} h => ⟨h, by simp, by simp⟩⟩
  have hedge : (del (glue G1 G2 x1 y1 x2 y2) (.inl x1) (.inr y2)).Adj (.inr x2) (.inl y1) :=
    ⟨Or.inr ⟨rfl, rfl⟩, by simp, by simp [hne1.symm]⟩
  have hall : ∀ p, (del (glue G1 G2 x1 y1 x2 y2) (.inl x1) (.inr y2)).Reachable p (.inl y1) := by
    rintro (a | b)
    · exact (hc1.preconnected a y1).map f1
    · exact ((hc2.preconnected b x2).map f2).trans hedge.reachable
  have : Nonempty (α ⊕ β) := ⟨.inl x1⟩
  exact ⟨fun p q => (hall p).trans (hall q).symm⟩

end Glue2

/-! #### Gluing step -/

/-- `Good κ d n s`: a `d`-regular graph with `n` vertices, a code of kind `κ` with `s`
vertices, and an edge `xy` as in Lemma 5 (`x ∉ S`, `y ∈ S`, `|N_S[x]| ≥ K`) such that `G - xy`
is connected. -/
def Good (κ : Kind) (d n s : ℕ) : Prop :=
  ∃ (W : Type) (_ : Fintype W) (_ : DecidableEq W) (H : SimpleGraph W) (_ : DecidableRel H.Adj)
    (S : Finset W) (x y : W), Fintype.card W = n ∧ (∀ v, H.degree v = d) ∧
    (del H x y).Connected ∧ IsCode H κ S ∧ S.card = s ∧ Side H S x y ∧ κ.K ≤ (I H S x).card

theorem Good.add {κ : Kind} {d n s N t : ℕ} (g1 : Good κ d n s) (g2 : Good κ d N t) :
    Good κ d (n + N) (s + t) := by
  obtain ⟨W1, _, _, H1, _, S1, x1, y1, hn1, hd1, hc1, hk1, hs1, h1, hK1⟩ := g1
  obtain ⟨W2, _, _, H2, _, S2, x2, y2, hn2, hd2, hc2, hk2, hs2, h2, hK2⟩ := g2
  refine ⟨W1 ⊕ W2, inferInstance, inferInstance, glue H1 H2 x1 y1 x2 y2, inferInstance,
    S1.disjSum S2, .inl x1, .inr y2, by rw [Fintype.card_sum, hn1, hn2],
    glue_degree d h1.adj h2.adj hd1 hd2, glue_connected h1.adj hc1 hc2,
    glue_code κ h1 h2 hK1 hK2 hk1 hk2, by rw [card_disjSum, hs1, hs2], ⟨?_, ?_, ?_⟩, ?_⟩
  · exact Or.inl ⟨rfl, rfl⟩
  · rw [inl_mem_disjSum]; exact h1.x_notMem
  · rw [inr_mem_disjSum]; exact h2.y_mem
  · rw [card_I_glue_inl h1 h2]; exact hK1

theorem Good.connected {κ : Kind} {d n s : ℕ} (g : Good κ d n s) :
    ∃ (W : Type) (_ : Fintype W) (_ : DecidableEq W) (H : SimpleGraph W) (_ : DecidableRel H.Adj)
      (S : Finset W), Fintype.card W = n ∧ (∀ v, H.degree v = d) ∧ H.Connected ∧
      IsCode H κ S ∧ S.card = s := by
  obtain ⟨W, _, _, H, _, S, x, y, hn, hd, hc, hk, hs, -, -⟩ := g
  exact ⟨W, inferInstance, inferInstance, H, inferInstance, S, hn, hd,
    hc.mono (by intro a b h; exact h.1), hk, hs⟩

/-! ### Graphs given by adjacency lists -/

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

/-- The graph on `Fin n` with adjacency lists `L`. -/
def ofLists (n : ℕ) (L : List (List ℕ))
    (hs : ∀ a b : Fin n, b.val ∈ L.getD a.val [] → a.val ∈ L.getD b.val [])
    (hl : ∀ a : Fin n, a.val ∉ L.getD a.val []) : SimpleGraph (Fin n) where
  Adj a b := b.val ∈ L.getD a.val []
  symm := ⟨fun a b h => hs a b h⟩
  loopless := ⟨fun a h => hl a h⟩

instance {n : ℕ} {L : List (List ℕ)} {hs hl} : DecidableRel (ofLists n L hs hl).Adj :=
  fun a b => inferInstanceAs (Decidable (b.val ∈ L.getD a.val []))

/-- The facts checked for each graph of the data give `Good`. -/
theorem good_of (κ : Kind) (d : ℕ) {n s : ℕ} (H : SimpleGraph (Fin n)) [DecidableRel H.Adj]
    (S : Finset (Fin n)) (x y r : Fin n) (p : Fin n → Fin n) (dp : Fin n → ℕ)
    (hdeg : ∀ v, H.degree v = d)
    (htree : ∀ v, v ≠ r → (del H x y).Adj v (p v) ∧ dp (p v) < dp v)
    (hcode : IsCode H κ S) (hs : S.card = s) (hside : H.Adj x y ∧ x ∉ S ∧ y ∈ S)
    (hK : κ.K ≤ (I H S x).card) : Good κ d n s := by
  have : Nonempty (Fin n) := ⟨r⟩
  exact ⟨Fin n, inferInstance, inferInstance, H, inferInstance, S, x, y, Fintype.card_fin n, hdeg,
    ⟨fun u v => (reachable_of_parent _ r p dp htree u).trans
      (reachable_of_parent _ r p dp htree v).symm⟩,
    hcode, hs, ⟨hside.1, hside.2.1, hside.2.2⟩, hK⟩

/-- `RED:IC`, `n = 8`: the graph of `data/graphs.json` (detectors `0, …, 5`). -/
def A_R8 : List (List ℕ) := [[4, 6, 7], [5, 6, 7], [3, 5, 7], [2, 4, 6], [0, 3, 5], [1, 2, 4], [0, 1, 3], [0, 1, 2]]
abbrev G_R8 : SimpleGraph (Fin 8) := ofLists 8 A_R8 (by decide +kernel) (by decide +kernel)
def S_R8 : Finset (Fin 8) := univ.filter fun v => v.val < 6
theorem code_R8 : IsRED G_R8 S_R8 := by unfold IsRED; decide +kernel
theorem good_R8 : Good kRED 3 8 6 :=
  good_of kRED 3 G_R8 S_R8 6 0 0 (fun v => ⟨([0, 7, 7, 4, 0, 4, 3, 0] : List ℕ).getD v.val 0 % 8,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 2, 2, 1, 2, 3, 1] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) (isRED_iff.mp code_R8) (by decide +kernel) (by decide +kernel)
    (by decide +kernel)

/-- `RED:IC`, `n = 10`: the graph of `data/graphs.json` (detectors `0, …, 5`). -/
def A_R10 : List (List ℕ) := [[2, 3, 5], [2, 6, 8], [0, 1, 4], [0, 6, 7], [2, 8, 9], [0, 7, 9], [1, 3, 7], [3, 5, 6], [1, 4, 9], [4, 5, 8]]
abbrev G_R10 : SimpleGraph (Fin 10) := ofLists 10 A_R10 (by decide +kernel) (by decide +kernel)
def S_R10 : Finset (Fin 10) := univ.filter fun v => v.val < 6
theorem code_R10 : IsRED G_R10 S_R10 := by unfold IsRED; decide +kernel
theorem good_R10 : Good kRED 3 10 6 :=
  good_of kRED 3 G_R10 S_R10 6 1 0 (fun v => ⟨([0, 2, 0, 0, 2, 0, 3, 3, 1, 5] : List ℕ).getD v.val 0 % 10,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 1, 1, 2, 1, 2, 2, 3, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) (isRED_iff.mp code_R10) (by decide +kernel) (by decide +kernel)
    (by decide +kernel)

/-- `RED:IC`, `n = 12`: the graph of `data/graphs.json` (detectors `0, …, 7`). -/
def A_R12 : List (List ℕ) := [[2, 5, 7], [2, 3, 4], [0, 1, 5], [1, 8, 9], [1, 9, 11], [0, 2, 6], [5, 8, 10], [0, 10, 11], [3, 6, 10], [3, 4, 11], [6, 7, 8], [4, 7, 9]]
abbrev G_R12 : SimpleGraph (Fin 12) := ofLists 12 A_R12 (by decide +kernel) (by decide +kernel)
def S_R12 : Finset (Fin 12) := univ.filter fun v => v.val < 8
theorem code_R12 : IsRED G_R12 S_R12 := by unfold IsRED; decide +kernel
theorem good_R12 : Good kRED 3 12 8 :=
  good_of kRED 3 G_R12 S_R12 8 3 0 (fun v => ⟨([0, 2, 0, 1, 1, 0, 5, 0, 6, 11, 7, 7] : List ℕ).getD v.val 0 % 12,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 1, 3, 3, 1, 2, 1, 3, 3, 2, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) (isRED_iff.mp code_R12) (by decide +kernel) (by decide +kernel)
    (by decide +kernel)

/-- `RED:IC`, `n = 14`: the graph of `data/graphs.json` (detectors `0, …, 7`). -/
def A_R14 : List (List ℕ) := [[6, 11, 12], [4, 9, 13], [4, 10, 11], [6, 8, 10], [1, 2, 5], [4, 9, 12], [0, 3, 7], [6, 8, 13], [3, 7, 11], [1, 5, 13], [2, 3, 12], [0, 2, 8], [0, 5, 10], [1, 7, 9]]
abbrev G_R14 : SimpleGraph (Fin 14) := ofLists 14 A_R14 (by decide +kernel) (by decide +kernel)
def S_R14 : Finset (Fin 14) := univ.filter fun v => v.val < 8
theorem code_R14 : IsRED G_R14 S_R14 := by unfold IsRED; decide +kernel
theorem good_R14 : Good kRED 3 14 8 :=
  good_of kRED 3 G_R14 S_R14 8 3 0 (fun v => ⟨([0, 13, 11, 6, 2, 12, 0, 6, 11, 5, 12, 0, 0, 7] : List ℕ).getD v.val 0 % 14,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 4, 2, 2, 3, 2, 1, 2, 2, 3, 2, 1, 1, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) (isRED_iff.mp code_R14) (by decide +kernel) (by decide +kernel)
    (by decide +kernel)

/-- `RED:IC`, `n = 16`: the graph of `data/graphs.json` (detectors `0, …, 9`). -/
def A_R16 : List (List ℕ) := [[5, 11, 15], [5, 12, 13], [4, 14, 15], [4, 9, 12], [2, 3, 6], [0, 1, 6], [4, 5, 14], [9, 10, 11], [9, 10, 13], [3, 7, 8], [7, 8, 13], [0, 7, 12], [1, 3, 11], [1, 8, 10], [2, 6, 15], [0, 2, 14]]
abbrev G_R16 : SimpleGraph (Fin 16) := ofLists 16 A_R16 (by decide +kernel) (by decide +kernel)
def S_R16 : Finset (Fin 16) := univ.filter fun v => v.val < 10
theorem code_R16 : IsRED G_R16 S_R16 := by unfold IsRED; decide +kernel
theorem good_R16 : Good kRED 3 16 10 :=
  good_of kRED 3 G_R16 S_R16 10 7 0 (fun v => ⟨([0, 5, 15, 12, 6, 0, 5, 11, 13, 7, 13, 0, 11, 1, 15, 0] : List ℕ).getD v.val 0 % 16,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 2, 3, 3, 1, 2, 2, 4, 3, 4, 1, 2, 3, 2, 1] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) (isRED_iff.mp code_R16) (by decide +kernel) (by decide +kernel)
    (by decide +kernel)

/-- `RED:IC`, `n = 18`: the graph of `data/graphs.json` (detectors `0, …, 10`). -/
def A_R18 : List (List ℕ) := [[7, 13, 16], [5, 14, 16], [7, 12, 17], [6, 8, 10], [5, 11, 14], [1, 4, 9], [3, 11, 12], [0, 2, 10], [3, 15, 17], [5, 13, 17], [3, 7, 15], [4, 6, 15], [2, 6, 13], [0, 9, 12], [1, 4, 16], [8, 10, 11], [0, 1, 14], [2, 8, 9]]
abbrev G_R18 : SimpleGraph (Fin 18) := ofLists 18 A_R18 (by decide +kernel) (by decide +kernel)
def S_R18 : Finset (Fin 18) := univ.filter fun v => v.val < 11
theorem code_R18 : IsRED G_R18 S_R18 := by unfold IsRED; decide +kernel
theorem good_R18 : Good kRED 3 18 11 :=
  good_of kRED 3 G_R18 S_R18 11 4 0 (fun v => ⟨([0, 16, 7, 10, 14, 9, 12, 0, 17, 13, 7, 15, 13, 0, 16, 10, 0, 2] : List ℕ).getD v.val 0 % 18,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 2, 3, 3, 3, 3, 1, 4, 2, 2, 4, 2, 1, 2, 3, 1, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) (isRED_iff.mp code_R18) (by decide +kernel) (by decide +kernel)
    (by decide +kernel)

/-- `RED:IC`, `n = 20`: the graph of `data/graphs.json` (detectors `0, …, 11`). -/
def A_R20 : List (List ℕ) := [[7, 17, 19], [5, 8, 14], [7, 16, 17], [8, 9, 11], [5, 12, 15], [1, 4, 6], [5, 12, 16], [0, 2, 10], [1, 3, 19], [3, 14, 18], [7, 13, 18], [3, 13, 15], [4, 6, 19], [10, 11, 17], [1, 9, 15], [4, 11, 14], [2, 6, 18], [0, 2, 13], [9, 10, 16], [0, 8, 12]]
abbrev G_R20 : SimpleGraph (Fin 20) := ofLists 20 A_R20 (by decide +kernel) (by decide +kernel)
def S_R20 : Finset (Fin 20) := univ.filter fun v => v.val < 12
theorem code_R20 : IsRED G_R20 S_R20 := by unfold IsRED; decide +kernel
theorem good_R20 : Good kRED 3 20 12 :=
  good_of kRED 3 G_R20 S_R20 12 4 0 (fun v => ⟨([0, 8, 7, 8, 15, 1, 12, 0, 19, 18, 7, 13, 19, 17, 1, 11, 2, 0, 10, 0] : List ℕ).getD v.val 0 % 20,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 2, 3, 5, 4, 3, 1, 2, 4, 2, 3, 2, 2, 4, 4, 3, 1, 3, 1] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) (isRED_iff.mp code_R20) (by decide +kernel) (by decide +kernel)
    (by decide +kernel)

/-- `DET:IC`, `n = 12`: the graph of `data/graphs.json` (detectors `0, …, 8`). -/
def A_D12 : List (List ℕ) := [[6, 9, 10], [2, 5, 11], [1, 3, 7], [2, 6, 10], [5, 9, 11], [1, 4, 8], [0, 3, 8], [2, 10, 11], [5, 6, 9], [0, 4, 8], [0, 3, 7], [1, 4, 7]]
abbrev G_D12 : SimpleGraph (Fin 12) := ofLists 12 A_D12 (by decide +kernel) (by decide +kernel)
def S_D12 : Finset (Fin 12) := univ.filter fun v => v.val < 9
theorem code_D12 : IsDET G_D12 S_D12 := by unfold IsDET; decide +kernel
theorem good_D12 : Good kDET 3 12 9 :=
  good_of kDET 3 G_D12 S_D12 9 0 0 (fun v => ⟨([0, 2, 3, 6, 5, 8, 0, 10, 6, 8, 0, 7] : List ℕ).getD v.val 0 % 12,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 4, 3, 2, 4, 3, 1, 2, 2, 3, 1, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) (isDET_iff.mp code_D12) (by decide +kernel) (by decide +kernel)
    (by decide +kernel)

/-- `DET:IC`, `n = 14`: the graph of `data/graphs.json` (detectors `0, …, 10`). -/
def A_D14 : List (List ℕ) := [[6, 11, 13], [2, 3, 10], [1, 4, 5], [1, 11, 12], [2, 8, 12], [2, 12, 13], [0, 7, 9], [6, 10, 13], [4, 9, 10], [6, 8, 11], [1, 7, 8], [0, 3, 9], [3, 4, 5], [0, 5, 7]]
abbrev G_D14 : SimpleGraph (Fin 14) := ofLists 14 A_D14 (by decide +kernel) (by decide +kernel)
def S_D14 : Finset (Fin 14) := univ.filter fun v => v.val < 11
theorem code_D14 : IsDET G_D14 S_D14 := by unfold IsDET; decide +kernel
theorem good_D14 : Good kDET 3 14 11 :=
  good_of kDET 3 G_D14 S_D14 11 0 0 (fun v => ⟨([0, 10, 5, 11, 8, 13, 0, 6, 9, 6, 7, 9, 5, 0] : List ℕ).getD v.val 0 % 14,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 4, 3, 4, 4, 2, 1, 2, 3, 2, 3, 3, 3, 1] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) (isDET_iff.mp code_D14) (by decide +kernel) (by decide +kernel)
    (by decide +kernel)

/-- `DET:IC`, `n = 16`: the graph of `data/graphs.json` (detectors `0, …, 11`). -/
def A_D16 : List (List ℕ) := [[3, 8, 9], [9, 13, 15], [3, 5, 7], [0, 2, 13], [6, 9, 10], [2, 12, 15], [4, 12, 14], [2, 10, 11], [0, 12, 13], [0, 1, 4], [4, 7, 14], [7, 14, 15], [5, 6, 8], [1, 3, 8], [6, 10, 11], [1, 5, 11]]
abbrev G_D16 : SimpleGraph (Fin 16) := ofLists 16 A_D16 (by decide +kernel) (by decide +kernel)
def S_D16 : Finset (Fin 16) := univ.filter fun v => v.val < 12
theorem code_D16 : IsDET G_D16 S_D16 := by unfold IsDET; decide +kernel
theorem good_D16 : Good kDET 3 16 12 :=
  good_of kDET 3 G_D16 S_D16 12 5 0 (fun v => ⟨([0, 9, 3, 0, 9, 2, 12, 2, 0, 0, 4, 7, 8, 3, 6, 1] : List ℕ).getD v.val 0 % 16,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 2, 1, 2, 3, 3, 3, 1, 1, 3, 4, 2, 2, 4, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) (isDET_iff.mp code_D16) (by decide +kernel) (by decide +kernel)
    (by decide +kernel)

/-- `DET:IC`, `n = 18`: the graph of `data/graphs.json` (detectors `0, …, 13`). -/
def A_D18 : List (List ℕ) := [[1, 5, 10], [0, 4, 12], [6, 7, 13], [8, 9, 12], [1, 6, 17], [0, 14, 16], [2, 4, 10], [2, 8, 15], [3, 7, 11], [3, 15, 16], [0, 6, 14], [8, 14, 17], [1, 3, 15], [2, 16, 17], [5, 10, 11], [7, 9, 12], [5, 9, 13], [4, 11, 13]]
abbrev G_D18 : SimpleGraph (Fin 18) := ofLists 18 A_D18 (by decide +kernel) (by decide +kernel)
def S_D18 : Finset (Fin 18) := univ.filter fun v => v.val < 14
theorem code_D18 : IsDET G_D18 S_D18 := by unfold IsDET; decide +kernel
theorem good_D18 : Good kDET 3 18 14 :=
  good_of kDET 3 G_D18 S_D18 14 5 0 (fun v => ⟨([0, 0, 6, 12, 1, 0, 10, 15, 3, 16, 0, 14, 1, 16, 10, 12, 5, 4] : List ℕ).getD v.val 0 % 18,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 1, 3, 3, 2, 1, 2, 4, 4, 3, 1, 3, 2, 3, 2, 3, 2, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) (isDET_iff.mp code_D18) (by decide +kernel) (by decide +kernel)
    (by decide +kernel)

/-- `DET:IC`, `n = 20`: the graph of `data/graphs.json` (detectors `0, …, 14`). -/
def A_D20 : List (List ℕ) := [[3, 5, 6], [7, 15, 17], [4, 6, 8], [0, 7, 13], [2, 16, 17], [0, 15, 18], [0, 2, 17], [1, 3, 14], [2, 12, 15], [12, 18, 19], [11, 16, 19], [10, 12, 14], [8, 9, 11], [3, 16, 18], [7, 11, 19], [1, 5, 8], [4, 10, 13], [1, 4, 6], [5, 9, 13], [9, 10, 14]]
abbrev G_D20 : SimpleGraph (Fin 20) := ofLists 20 A_D20 (by decide +kernel) (by decide +kernel)
def S_D20 : Finset (Fin 20) := univ.filter fun v => v.val < 15
theorem code_D20 : IsDET G_D20 S_D20 := by unfold IsDET; decide +kernel
theorem good_D20 : Good kDET 3 20 15 :=
  good_of kDET 3 G_D20 S_D20 15 1 0 (fun v => ⟨([0, 7, 6, 0, 2, 0, 0, 3, 15, 18, 16, 14, 8, 3, 7, 5, 13, 6, 5, 14] : List ℕ).getD v.val 0 % 20,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 2, 1, 3, 1, 1, 2, 3, 3, 4, 4, 4, 2, 3, 2, 3, 2, 2, 4] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) (isDET_iff.mp code_D20) (by decide +kernel) (by decide +kernel)
    (by decide +kernel)

/-- `DET:IC`, `n = 22`: the graph of `data/graphs.json` (detectors `0, …, 15`). -/
def A_D22 : List (List ℕ) := [[3, 6, 13], [4, 11, 15], [3, 8, 21], [0, 2, 10], [1, 9, 21], [8, 16, 17], [0, 14, 15], [9, 18, 19], [2, 5, 12], [4, 7, 12], [3, 17, 18], [1, 16, 18], [8, 9, 20], [0, 16, 19], [6, 17, 19], [1, 6, 20], [5, 11, 13], [5, 10, 14], [7, 10, 11], [7, 13, 14], [12, 15, 21], [2, 4, 20]]
abbrev G_D22 : SimpleGraph (Fin 22) := ofLists 22 A_D22 (by decide +kernel) (by decide +kernel)
def S_D22 : Finset (Fin 22) := univ.filter fun v => v.val < 16
theorem code_D22 : IsDET G_D22 S_D22 := by unfold IsDET; decide +kernel
theorem good_D22 : Good kDET 3 22 16 :=
  good_of kDET 3 G_D22 S_D22 16 5 0 (fun v => ⟨([0, 15, 3, 0, 21, 8, 0, 19, 2, 7, 3, 16, 8, 0, 6, 6, 13, 10, 10, 13, 15, 2] : List ℕ).getD v.val 0 % 22,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 2, 1, 4, 4, 1, 3, 3, 4, 2, 3, 4, 1, 2, 2, 2, 3, 3, 2, 3, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) (isDET_iff.mp code_D22) (by decide +kernel) (by decide +kernel)
    (by decide +kernel)

/-- `DET:IC`, `n = 24`: the graph of `data/graphs.json` (detectors `0, …, 17`). -/
def A_D24 : List (List ℕ) := [[2, 12, 14], [17, 18, 23], [0, 5, 20], [9, 22, 23], [9, 11, 18], [2, 15, 16], [10, 11, 19], [10, 18, 21], [11, 19, 22], [3, 4, 10], [6, 7, 9], [4, 6, 8], [0, 13, 17], [12, 20, 23], [0, 19, 21], [5, 17, 22], [5, 20, 21], [1, 12, 15], [1, 4, 7], [6, 8, 14], [2, 13, 16], [7, 14, 16], [3, 8, 15], [1, 3, 13]]
abbrev G_D24 : SimpleGraph (Fin 24) := ofLists 24 A_D24 (by decide +kernel) (by decide +kernel)
def S_D24 : Finset (Fin 24) := univ.filter fun v => v.val < 18
theorem code_D24 : IsDET G_D24 S_D24 := by unfold IsDET; decide +kernel
theorem good_D24 : Good kDET 3 24 18 :=
  good_of kDET 3 G_D24 S_D24 18 1 0 (fun v => ⟨([0, 17, 0, 23, 11, 2, 19, 21, 19, 3, 6, 6, 0, 12, 0, 5, 5, 12, 7, 14, 2, 14, 15, 13] : List ℕ).getD v.val 0 % 24,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 1, 4, 5, 2, 3, 3, 3, 5, 4, 4, 1, 2, 1, 3, 3, 2, 4, 2, 2, 2, 4, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) (isDET_iff.mp code_D24) (by decide +kernel) (by decide +kernel)
    (by decide +kernel)

/-- `DET:IC`, `n = 26`: the graph of `data/graphs.json` (detectors `0, …, 18`). -/
def A_D26 : List (List ℕ) := [[3, 8, 12], [2, 18, 23], [1, 15, 17], [0, 14, 24], [10, 11, 15], [7, 9, 14], [18, 20, 22], [5, 8, 19], [0, 7, 13], [5, 20, 25], [4, 21, 25], [4, 18, 19], [0, 21, 22], [8, 20, 21], [3, 5, 16], [2, 4, 24], [14, 22, 23], [2, 23, 25], [1, 6, 11], [7, 11, 24], [6, 9, 13], [10, 12, 13], [6, 12, 16], [1, 16, 17], [3, 15, 19], [9, 10, 17]]
abbrev G_D26 : SimpleGraph (Fin 26) := ofLists 26 A_D26 (by decide +kernel) (by decide +kernel)
def S_D26 : Finset (Fin 26) := univ.filter fun v => v.val < 19
theorem code_D26 : IsDET G_D26 S_D26 := by unfold IsDET; decide +kernel
theorem good_D26 : Good kDET 3 26 19 :=
  good_of kDET 3 G_D26 S_D26 20 6 0 (fun v => ⟨([0, 23, 15, 0, 15, 14, 22, 8, 0, 5, 21, 19, 0, 8, 3, 24, 14, 23, 6, 24, 13, 12, 12, 16, 3, 10] : List ℕ).getD v.val 0 % 26,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 5, 4, 1, 4, 3, 3, 2, 1, 4, 3, 4, 1, 2, 2, 3, 3, 5, 4, 3, 3, 2, 2, 4, 2, 4] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) (isDET_iff.mp code_D26) (by decide +kernel) (by decide +kernel)
    (by decide +kernel)

/-- `DET:IC`, `n = 28`: the graph of `data/graphs.json` (detectors `0, …, 20`). -/
def A_D28 : List (List ℕ) := [[9, 13, 19], [4, 8, 18], [8, 22, 26], [6, 11, 16], [1, 5, 15], [4, 24, 27], [3, 23, 24], [19, 20, 26], [1, 2, 16], [0, 14, 21], [14, 22, 24], [3, 14, 27], [20, 22, 23], [0, 23, 25], [9, 10, 11], [4, 20, 25], [3, 8, 21], [19, 25, 26], [1, 21, 27], [0, 7, 17], [7, 12, 15], [9, 16, 18], [2, 10, 12], [6, 12, 13], [5, 6, 10], [13, 15, 17], [2, 7, 17], [5, 11, 18]]
abbrev G_D28 : SimpleGraph (Fin 28) := ofLists 28 A_D28 (by decide +kernel) (by decide +kernel)
def S_D28 : Finset (Fin 28) := univ.filter fun v => v.val < 21
theorem code_D28 : IsDET G_D28 S_D28 := by unfold IsDET; decide +kernel
theorem good_D28 : Good kDET 3 28 21 :=
  good_of kDET 3 G_D28 S_D28 21 9 0 (fun v => ⟨([0, 4, 26, 11, 15, 24, 23, 19, 2, 0, 14, 14, 23, 0, 9, 25, 3, 19, 27, 0, 7, 16, 10, 13, 10, 13, 7, 11] : List ℕ).getD v.val 0 % 28,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 5, 4, 4, 4, 5, 3, 2, 5, 1, 3, 3, 3, 1, 2, 3, 5, 2, 5, 1, 3, 6, 4, 2, 4, 2, 3, 4] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) (isDET_iff.mp code_D28) (by decide +kernel) (by decide +kernel)
    (by decide +kernel)

/-- `DET:IC`, `n = 30`: the graph of `data/graphs.json` (detectors `0, …, 21`). -/
def A_D30 : List (List ℕ) := [[6, 26, 27], [5, 11, 26], [8, 9, 13], [16, 24, 29], [10, 23, 29], [1, 14, 20], [0, 12, 15], [21, 26, 28], [2, 16, 24], [2, 17, 19], [4, 15, 21], [1, 12, 18], [6, 11, 22], [2, 24, 28], [5, 16, 22], [6, 10, 25], [3, 8, 14], [9, 23, 27], [11, 23, 28], [9, 21, 25], [5, 27, 29], [7, 10, 19], [12, 14, 25], [4, 17, 18], [3, 8, 13], [15, 19, 22], [0, 1, 7], [0, 17, 20], [7, 13, 18], [3, 4, 20]]
abbrev G_D30 : SimpleGraph (Fin 30) := ofLists 30 A_D30 (by decide +kernel) (by decide +kernel)
def S_D30 : Finset (Fin 30) := univ.filter fun v => v.val < 22
theorem code_D30 : IsDET G_D30 S_D30 := by unfold IsDET; decide +kernel
theorem good_D30 : Good kDET 3 30 22 :=
  good_of kDET 3 G_D30 S_D30 23 4 0 (fun v => ⟨([0, 26, 9, 29, 10, 1, 0, 26, 2, 17, 15, 12, 6, 28, 22, 6, 14, 27, 11, 25, 27, 7, 12, 17, 13, 15, 0, 0, 7, 20] : List ℕ).getD v.val 0 % 30,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 4, 4, 4, 3, 1, 2, 5, 3, 3, 3, 2, 4, 4, 2, 5, 2, 4, 4, 2, 3, 3, 3, 5, 3, 1, 1, 3, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) (isDET_iff.mp code_D30) (by decide +kernel) (by decide +kernel)
    (by decide +kernel)

/-- `DET:IC`, `n = 32`: the graph of `data/graphs.json` (detectors `0, …, 23`). -/
def A_D32 : List (List ℕ) := [[8, 13, 18], [21, 25, 30], [11, 26, 28], [12, 19, 23], [6, 10, 19], [6, 9, 31], [4, 5, 7], [6, 24, 27], [0, 16, 23], [5, 14, 15], [4, 24, 25], [2, 14, 22], [3, 17, 27], [0, 21, 24], [9, 11, 29], [9, 25, 28], [8, 21, 26], [12, 20, 22], [0, 27, 30], [3, 4, 29], [17, 26, 30], [1, 13, 16], [11, 17, 28], [3, 8, 31], [7, 10, 13], [1, 10, 15], [2, 16, 20], [7, 12, 18], [2, 15, 22], [14, 19, 31], [1, 18, 20], [5, 23, 29]]
abbrev G_D32 : SimpleGraph (Fin 32) := ofLists 32 A_D32 (by decide +kernel) (by decide +kernel)
def S_D32 : Finset (Fin 32) := univ.filter fun v => v.val < 24
theorem code_D32 : IsDET G_D32 S_D32 := by unfold IsDET; decide +kernel
theorem good_D32 : Good kDET 3 32 24 :=
  good_of kDET 3 G_D32 S_D32 24 7 0 (fun v => ⟨([0, 21, 26, 23, 10, 31, 7, 27, 0, 5, 24, 2, 27, 0, 29, 25, 8, 12, 0, 3, 30, 13, 17, 8, 13, 1, 16, 18, 2, 31, 18, 23] : List ℕ).getD v.val 0 % 32,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 4, 3, 4, 4, 4, 3, 1, 5, 3, 5, 3, 1, 5, 5, 2, 4, 1, 4, 3, 2, 5, 2, 2, 4, 3, 2, 5, 4, 2, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) (isDET_iff.mp code_D32) (by decide +kernel) (by decide +kernel)
    (by decide +kernel)

/-- `DET:IC`, `n = 34`: the graph of `data/graphs.json` (detectors `0, …, 24`). -/
def A_D34 : List (List ℕ) := [[5, 12, 31], [12, 25, 32], [15, 20, 32], [18, 28, 30], [15, 28, 33], [0, 8, 16], [11, 28, 29], [19, 31, 33], [5, 15, 23], [12, 20, 27], [14, 22, 24], [6, 13, 22], [0, 1, 9], [11, 19, 27], [10, 18, 26], [2, 4, 8], [5, 25, 29], [20, 25, 33], [3, 14, 21], [7, 13, 21], [2, 9, 17], [18, 19, 26], [10, 11, 29], [8, 30, 32], [10, 30, 31], [1, 16, 17], [14, 21, 27], [9, 13, 26], [3, 4, 6], [6, 16, 22], [3, 23, 24], [0, 7, 24], [1, 2, 23], [4, 7, 17]]
abbrev G_D34 : SimpleGraph (Fin 34) := ofLists 34 A_D34 (by decide +kernel) (by decide +kernel)
def S_D34 : Finset (Fin 34) := univ.filter fun v => v.val < 25
theorem code_D34 : IsDET G_D34 S_D34 := by unfold IsDET; decide +kernel
theorem good_D34 : Good kDET 3 34 25 :=
  good_of kDET 3 G_D34 S_D34 25 1 0 (fun v => ⟨([0, 12, 15, 30, 15, 0, 29, 31, 5, 12, 24, 6, 0, 27, 10, 8, 5, 25, 21, 7, 9, 19, 29, 8, 31, 16, 27, 9, 4, 16, 24, 0, 1, 7] : List ℕ).getD v.val 0 % 34,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 4, 4, 4, 1, 4, 2, 2, 2, 3, 5, 1, 4, 4, 3, 2, 4, 5, 3, 3, 4, 4, 3, 2, 3, 4, 3, 5, 3, 3, 1, 3, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) (isDET_iff.mp code_D34) (by decide +kernel) (by decide +kernel)
    (by decide +kernel)

/-- `DET:IC`, `n = 36`: the graph of `data/graphs.json` (detectors `0, …, 25`). -/
def A_D36 : List (List ℕ) := [[21, 22, 24], [20, 27, 34], [6, 19, 24], [25, 27, 31], [11, 14, 26], [9, 12, 23], [2, 20, 33], [14, 16, 26], [15, 25, 30], [5, 31, 35], [14, 28, 34], [4, 18, 25], [5, 16, 32], [16, 28, 35], [4, 7, 10], [8, 17, 22], [7, 12, 13], [15, 27, 29], [11, 29, 34], [2, 29, 35], [1, 6, 23], [0, 28, 31], [0, 15, 33], [5, 20, 30], [0, 2, 32], [3, 8, 11], [4, 7, 32], [1, 3, 17], [10, 13, 21], [17, 18, 19], [8, 23, 33], [3, 9, 21], [12, 24, 26], [6, 22, 30], [1, 10, 18], [9, 13, 19]]
abbrev G_D36 : SimpleGraph (Fin 36) := ofLists 36 A_D36 (by decide +kernel) (by decide +kernel)
def S_D36 : Finset (Fin 36) := univ.filter fun v => v.val < 26
theorem code_D36 : IsDET G_D36 S_D36 := by unfold IsDET; decide +kernel
theorem good_D36 : Good kDET 3 36 26 :=
  good_of kDET 3 G_D36 S_D36 27 1 0 (fun v => ⟨([0, 34, 24, 31, 26, 9, 33, 26, 15, 31, 28, 25, 32, 28, 10, 22, 13, 15, 34, 2, 6, 0, 0, 30, 0, 3, 32, 3, 21, 17, 33, 21, 24, 22, 10, 13] : List ℕ).getD v.val 0 % 36,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 5, 2, 3, 4, 4, 3, 4, 3, 3, 3, 5, 3, 3, 4, 2, 4, 3, 5, 3, 4, 1, 1, 4, 1, 4, 3, 4, 2, 4, 3, 2, 2, 2, 4, 4] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) (isDET_iff.mp code_D36) (by decide +kernel) (by decide +kernel)
    (by decide +kernel)

/-- `DET:IC`, `n = 38`: the graph of `data/graphs.json` (detectors `0, …, 27`). -/
def A_D38 : List (List ℕ) := [[10, 16, 28], [11, 24, 34], [16, 26, 31], [15, 30, 37], [7, 31, 37], [16, 30, 35], [24, 31, 32], [4, 19, 21], [12, 29, 33], [13, 29, 35], [0, 18, 25], [1, 14, 20], [8, 20, 27], [9, 17, 21], [11, 32, 34], [3, 18, 19], [0, 2, 5], [13, 26, 36], [10, 15, 36], [7, 15, 34], [11, 12, 23], [7, 13, 28], [26, 29, 37], [20, 33, 35], [1, 6, 27], [10, 32, 33], [2, 17, 22], [12, 24, 30], [0, 21, 36], [8, 9, 22], [3, 5, 27], [2, 4, 6], [6, 14, 25], [8, 23, 25], [1, 14, 19], [5, 9, 23], [17, 18, 28], [3, 4, 22]]
abbrev G_D38 : SimpleGraph (Fin 38) := ofLists 38 A_D38 (by decide +kernel) (by decide +kernel)
def S_D38 : Finset (Fin 38) := univ.filter fun v => v.val < 28
theorem code_D38 : IsDET G_D38 S_D38 := by unfold IsDET; decide +kernel
theorem good_D38 : Good kDET 3 38 28 :=
  good_of kDET 3 G_D38 S_D38 29 8 0 (fun v => ⟨([0, 34, 16, 15, 31, 16, 32, 21, 33, 35, 0, 14, 8, 21, 32, 18, 0, 36, 10, 15, 23, 28, 26, 33, 6, 10, 2, 30, 0, 22, 5, 2, 25, 25, 19, 5, 28, 3] : List ℕ).getD v.val 0 % 38,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 6, 2, 4, 4, 2, 4, 3, 4, 4, 1, 5, 5, 3, 4, 3, 1, 3, 2, 4, 5, 2, 4, 4, 5, 2, 3, 4, 1, 5, 3, 3, 3, 3, 5, 3, 2, 5] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) (isDET_iff.mp code_D38) (by decide +kernel) (by decide +kernel)
    (by decide +kernel)

/-- `DET:IC`, `n = 40`: the graph of `data/graphs.json` (detectors `0, …, 28`). -/
def A_D40 : List (List ℕ) := [[11, 23, 35], [22, 30, 35], [5, 8, 21], [5, 11, 31], [18, 35, 36], [2, 3, 28], [19, 36, 38], [20, 23, 32], [2, 29, 37], [10, 16, 26], [9, 33, 38], [0, 3, 14], [25, 29, 30], [18, 22, 31], [11, 36, 37], [23, 33, 37], [9, 20, 39], [19, 22, 34], [4, 13, 24], [6, 17, 24], [7, 16, 27], [2, 25, 39], [1, 13, 17], [0, 7, 15], [18, 19, 34], [12, 21, 26], [9, 25, 32], [20, 29, 38], [5, 30, 33], [8, 12, 27], [1, 12, 28], [3, 13, 34], [7, 26, 39], [10, 15, 28], [17, 24, 31], [0, 1, 4], [4, 6, 14], [8, 14, 15], [6, 10, 27], [16, 21, 32]]
abbrev G_D40 : SimpleGraph (Fin 40) := ofLists 40 A_D40 (by decide +kernel) (by decide +kernel)
def S_D40 : Finset (Fin 40) := univ.filter fun v => v.val < 29
theorem code_D40 : IsDET G_D40 S_D40 := by unfold IsDET; decide +kernel
theorem good_D40 : Good kDET 3 40 29 :=
  good_of kDET 3 G_D40 S_D40 29 8 0 (fun v => ⟨([0, 35, 5, 11, 35, 3, 36, 23, 37, 16, 33, 0, 30, 31, 11, 23, 20, 22, 4, 6, 7, 2, 1, 0, 18, 26, 32, 20, 5, 27, 1, 3, 7, 15, 31, 0, 14, 14, 6, 32] : List ℕ).getD v.val 0 % 40,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 4, 2, 2, 3, 4, 2, 4, 5, 4, 1, 4, 4, 2, 2, 4, 4, 3, 5, 3, 5, 3, 1, 4, 5, 4, 4, 4, 5, 3, 3, 3, 3, 4, 1, 3, 3, 5, 4] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) (isDET_iff.mp code_D40) (by decide +kernel) (by decide +kernel)
    (by decide +kernel)

/-- `DET:IC`, `n = 42`: the graph of `data/graphs.json` (detectors `0, …, 30`). -/
def A_D42 : List (List ℕ) := [[4, 34, 39], [13, 33, 38], [7, 21, 31], [11, 38, 40], [0, 24, 28], [24, 34, 35], [17, 28, 32], [2, 23, 26], [22, 34, 37], [13, 29, 35], [12, 25, 30], [3, 16, 19], [10, 13, 32], [1, 9, 12], [18, 33, 37], [24, 29, 41], [11, 18, 36], [6, 20, 25], [14, 16, 21], [11, 22, 31], [17, 38, 39], [2, 18, 28], [8, 19, 23], [7, 22, 41], [4, 5, 15], [10, 17, 36], [7, 33, 39], [29, 35, 40], [4, 6, 21], [9, 15, 27], [10, 37, 40], [2, 19, 41], [6, 12, 36], [1, 14, 26], [0, 5, 8], [5, 9, 27], [16, 25, 32], [8, 14, 30], [1, 3, 20], [0, 20, 26], [3, 27, 30], [15, 23, 31]]
abbrev G_D42 : SimpleGraph (Fin 42) := ofLists 42 A_D42 (by decide +kernel) (by decide +kernel)
def S_D42 : Finset (Fin 42) := univ.filter fun v => v.val < 31
theorem code_D42 : IsDET G_D42 S_D42 := by unfold IsDET; decide +kernel
theorem good_D42 : Good kDET 3 42 31 :=
  good_of kDET 3 G_D42 S_D42 33 1 0 (fun v => ⟨([0, 38, 21, 38, 0, 34, 28, 26, 34, 35, 30, 19, 32, 9, 37, 24, 18, 20, 21, 22, 39, 28, 8, 22, 4, 17, 39, 35, 4, 15, 37, 41, 6, 26, 0, 5, 32, 8, 20, 0, 27, 15] : List ℕ).getD v.val 0 % 42,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 4, 4, 4, 1, 2, 3, 3, 2, 4, 5, 5, 5, 5, 4, 3, 5, 3, 4, 4, 2, 3, 3, 4, 2, 4, 2, 4, 2, 4, 4, 5, 4, 3, 1, 3, 5, 3, 3, 1, 5, 4] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) (isDET_iff.mp code_D42) (by decide +kernel) (by decide +kernel)
    (by decide +kernel)

/-- `DET:IC`, `n = 44`: the graph of `data/graphs.json` (detectors `0, …, 31`). -/
def A_D44 : List (List ℕ) := [[4, 8, 16], [25, 28, 39], [13, 22, 34], [4, 6, 19], [0, 3, 40], [20, 32, 35], [3, 32, 38], [18, 33, 41], [0, 33, 36], [25, 32, 37], [12, 15, 24], [18, 23, 43], [10, 38, 42], [2, 15, 31], [28, 35, 37], [10, 13, 43], [0, 25, 34], [19, 28, 39], [7, 11, 29], [3, 17, 27], [5, 26, 29], [22, 33, 38], [2, 21, 26], [11, 24, 30], [10, 23, 36], [1, 9, 16], [20, 22, 40], [19, 36, 41], [1, 14, 17], [18, 20, 37], [23, 41, 42], [13, 35, 42], [5, 6, 9], [7, 8, 21], [2, 16, 40], [5, 14, 31], [8, 24, 27], [9, 14, 29], [6, 12, 21], [1, 17, 43], [4, 26, 34], [7, 27, 30], [12, 30, 31], [11, 15, 39]]
abbrev G_D44 : SimpleGraph (Fin 44) := ofLists 44 A_D44 (by decide +kernel) (by decide +kernel)
def S_D44 : Finset (Fin 44) := univ.filter fun v => v.val < 32
theorem code_D44 : IsDET G_D44 S_D44 := by unfold IsDET; decide +kernel
theorem good_D44 : Good kDET 3 44 32 :=
  good_of kDET 3 G_D44 S_D44 32 5 0 (fun v => ⟨([0, 25, 34, 4, 0, 20, 3, 33, 0, 25, 24, 18, 38, 2, 28, 10, 0, 19, 7, 3, 26, 33, 26, 24, 36, 16, 40, 36, 1, 20, 41, 13, 6, 8, 16, 5, 8, 9, 6, 1, 4, 7, 12, 39] : List ℕ).getD v.val 0 % 44,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 3, 2, 1, 5, 3, 3, 1, 3, 4, 5, 5, 4, 5, 5, 1, 4, 4, 3, 4, 3, 4, 4, 3, 2, 3, 3, 4, 5, 5, 5, 4, 2, 2, 6, 2, 4, 4, 4, 2, 4, 6, 5] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) (isDET_iff.mp code_D44) (by decide +kernel) (by decide +kernel)
    (by decide +kernel)

/-- `DET:IC`, `n = 46`: the graph of `data/graphs.json` (detectors `0, …, 33`). -/
def A_D46 : List (List ℕ) := [[7, 39, 40], [12, 34, 42], [17, 21, 32], [17, 38, 41], [21, 33, 37], [33, 40, 42], [31, 35, 45], [0, 11, 24], [27, 39, 42], [22, 29, 31], [11, 15, 26], [7, 10, 36], [1, 18, 29], [16, 27, 28], [30, 40, 41], [10, 25, 41], [13, 35, 43], [2, 3, 25], [12, 27, 43], [25, 43, 45], [30, 31, 35], [2, 4, 23], [9, 38, 45], [21, 39, 44], [7, 30, 37], [15, 17, 19], [10, 38, 44], [8, 13, 18], [13, 33, 34], [9, 12, 36], [14, 20, 24], [6, 9, 20], [2, 34, 44], [4, 5, 28], [1, 28, 32], [6, 16, 20], [11, 29, 37], [4, 24, 36], [3, 22, 26], [0, 8, 23], [0, 5, 14], [3, 14, 15], [1, 5, 8], [16, 18, 19], [23, 26, 32], [6, 19, 22]]
abbrev G_D46 : SimpleGraph (Fin 46) := ofLists 46 A_D46 (by decide +kernel) (by decide +kernel)
def S_D46 : Finset (Fin 46) := univ.filter fun v => v.val < 34
theorem code_D46 : IsDET G_D46 S_D46 := by unfold IsDET; decide +kernel
theorem good_D46 : Good kDET 3 46 34 :=
  good_of kDET 3 G_D46 S_D46 34 1 0 (fun v => ⟨([0, 42, 21, 41, 37, 40, 31, 0, 39, 29, 11, 7, 29, 27, 40, 10, 13, 2, 27, 25, 30, 23, 38, 39, 7, 15, 10, 8, 33, 36, 24, 20, 44, 5, 32, 20, 11, 24, 26, 0, 0, 14, 8, 18, 23, 19] : List ℕ).getD v.val 0 % 46,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 4, 4, 4, 4, 2, 6, 1, 2, 5, 3, 2, 5, 4, 2, 4, 5, 5, 4, 6, 4, 3, 6, 2, 2, 5, 4, 3, 4, 4, 3, 5, 4, 3, 5, 5, 3, 3, 5, 1, 1, 3, 3, 5, 3, 7] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) (isDET_iff.mp code_D46) (by decide +kernel) (by decide +kernel)
    (by decide +kernel)

/-- `DET:IC`, `n = 48`: the graph of `data/graphs.json` (detectors `0, …, 34`). -/
def A_D48 : List (List ℕ) := [[1, 7, 12], [0, 20, 35], [3, 37, 43], [2, 24, 31], [14, 26, 34], [6, 18, 35], [5, 22, 28], [0, 10, 42], [17, 27, 32], [21, 22, 32], [7, 16, 19], [20, 37, 44], [0, 41, 42], [34, 43, 47], [4, 44, 47], [18, 29, 39], [10, 34, 36], [8, 44, 45], [5, 15, 30], [10, 37, 40], [1, 11, 24], [9, 43, 46], [6, 9, 40], [25, 26, 31], [3, 20, 45], [23, 45, 46], [4, 23, 38], [8, 29, 38], [6, 41, 47], [15, 27, 33], [18, 40, 41], [3, 23, 36], [8, 9, 39], [29, 42, 46], [4, 13, 16], [1, 5, 36], [16, 31, 35], [2, 11, 19], [26, 27, 39], [15, 32, 38], [19, 22, 30], [12, 28, 30], [7, 12, 33], [2, 13, 21], [11, 14, 17], [17, 24, 25], [21, 25, 33], [13, 14, 28]]
abbrev G_D48 : SimpleGraph (Fin 48) := ofLists 48 A_D48 (by decide +kernel) (by decide +kernel)
def S_D48 : Finset (Fin 48) := univ.filter fun v => v.val < 35
theorem code_D48 : IsDET G_D48 S_D48 := by unfold IsDET; decide +kernel
theorem good_D48 : Good kDET 3 48 35 :=
  good_of kDET 3 G_D48 S_D48 37 2 0 (fun v => ⟨([0, 0, 3, 24, 34, 35, 5, 0, 17, 22, 7, 20, 0, 34, 44, 18, 10, 44, 5, 10, 1, 46, 6, 31, 20, 45, 23, 29, 41, 33, 41, 36, 8, 42, 16, 1, 35, 11, 27, 15, 19, 12, 7, 2, 11, 24, 33, 28] : List ℕ).getD v.val 0 % 48,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 1, 5, 4, 5, 3, 4, 1, 6, 6, 2, 3, 1, 5, 5, 5, 3, 5, 4, 3, 2, 5, 5, 5, 3, 5, 6, 5, 3, 4, 3, 4, 7, 3, 4, 2, 3, 4, 6, 6, 4, 2, 2, 6, 4, 4, 4, 4] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) (isDET_iff.mp code_D48) (by decide +kernel) (by decide +kernel)
    (by decide +kernel)

/-- `DET:IC`, `n = 50`: the graph of `data/graphs.json` (detectors `0, …, 35`). -/
def A_D50 : List (List ℕ) := [[1, 24, 47], [0, 8, 30], [9, 22, 30], [12, 35, 46], [11, 21, 23], [12, 40, 42], [17, 18, 20], [11, 28, 33], [1, 36, 49], [2, 36, 39], [13, 21, 33], [4, 7, 46], [3, 5, 20], [10, 37, 41], [26, 31, 45], [31, 40, 41], [35, 37, 39], [6, 39, 40], [6, 26, 38], [31, 34, 43], [6, 12, 44], [4, 10, 47], [2, 34, 45], [4, 48, 49], [0, 25, 29], [24, 42, 48], [14, 18, 32], [34, 42, 49], [7, 36, 41], [24, 35, 43], [1, 2, 44], [14, 15, 19], [26, 37, 48], [7, 10, 38], [19, 22, 27], [3, 16, 29], [8, 9, 28], [13, 16, 32], [18, 33, 46], [9, 16, 17], [5, 15, 17], [13, 15, 28], [5, 25, 27], [19, 29, 45], [20, 30, 47], [14, 22, 43], [3, 11, 38], [0, 21, 44], [23, 25, 32], [8, 23, 27]]
abbrev G_D50 : SimpleGraph (Fin 50) := ofLists 50 A_D50 (by decide +kernel) (by decide +kernel)
def S_D50 : Finset (Fin 50) := univ.filter fun v => v.val < 36
theorem code_D50 : IsDET G_D50 S_D50 := by unfold IsDET; decide +kernel
theorem good_D50 : Good kDET 3 50 36 :=
  good_of kDET 3 G_D50 S_D50 36 8 0 (fun v => ⟨([0, 0, 30, 35, 21, 42, 20, 11, 1, 2, 21, 4, 20, 10, 45, 40, 35, 6, 6, 43, 44, 47, 2, 49, 0, 24, 32, 49, 36, 24, 1, 19, 48, 10, 27, 29, 9, 32, 33, 9, 5, 13, 25, 29, 47, 43, 3, 0, 25, 8] : List ℕ).getD v.val 0 % 50,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 1, 3, 4, 3, 4, 4, 5, 2, 4, 3, 4, 4, 4, 5, 6, 4, 5, 5, 4, 3, 2, 4, 4, 1, 2, 5, 4, 6, 2, 2, 5, 4, 4, 5, 3, 5, 5, 5, 5, 5, 5, 3, 3, 2, 4, 5, 1, 3, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) (isDET_iff.mp code_D50) (by decide +kernel) (by decide +kernel)
    (by decide +kernel)

/-- `DET:IC`, `n = 52`: the graph of `data/graphs.json` (detectors `0, …, 37`). -/
def A_D52 : List (List ℕ) := [[1, 40, 44], [0, 10, 30], [12, 33, 38], [26, 41, 47], [28, 47, 51], [6, 12, 37], [5, 40, 50], [34, 44, 48], [20, 34, 45], [21, 41, 46], [1, 23, 27], [24, 36, 37], [2, 5, 32], [15, 18, 34], [20, 43, 44], [13, 22, 49], [21, 25, 35], [33, 41, 49], [13, 50, 51], [28, 33, 42], [8, 14, 30], [9, 16, 24], [15, 29, 35], [10, 26, 45], [11, 21, 40], [16, 43, 47], [3, 23, 31], [10, 46, 49], [4, 19, 31], [22, 43, 50], [1, 20, 39], [26, 28, 42], [12, 48, 51], [2, 17, 19], [7, 8, 13], [16, 22, 39], [11, 46, 48], [5, 11, 38], [2, 37, 39], [30, 35, 38], [0, 6, 24], [3, 9, 17], [19, 31, 45], [14, 25, 29], [0, 7, 14], [8, 23, 42], [9, 27, 36], [3, 4, 25], [7, 32, 36], [15, 17, 27], [6, 18, 29], [4, 18, 32]]
abbrev G_D52 : SimpleGraph (Fin 52) := ofLists 52 A_D52 (by decide +kernel) (by decide +kernel)
def S_D52 : Finset (Fin 52) := univ.filter fun v => v.val < 38
theorem code_D52 : IsDET G_D52 S_D52 := by unfold IsDET; decide +kernel
theorem good_D52 : Good kDET 3 52 38 :=
  good_of kDET 3 G_D52 S_D52 40 0 0 (fun v => ⟨([0, 0, 38, 26, 51, 37, 50, 44, 20, 46, 1, 36, 32, 34, 44, 49, 35, 49, 13, 42, 30, 9, 35, 10, 11, 43, 23, 10, 31, 43, 1, 26, 48, 17, 7, 39, 48, 38, 39, 30, 24, 3, 45, 14, 0, 23, 27, 25, 7, 27, 29, 32] : List ℕ).getD v.val 0 % 52,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 1, 5, 5, 6, 6, 6, 2, 4, 5, 2, 5, 5, 4, 2, 5, 5, 5, 5, 6, 3, 6, 5, 3, 6, 4, 4, 3, 6, 4, 2, 5, 4, 6, 3, 4, 4, 5, 4, 3, 7, 6, 5, 3, 1, 4, 4, 5, 3, 4, 5, 5] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) (isDET_iff.mp code_D52) (by decide +kernel) (by decide +kernel)
    (by decide +kernel)

/-- `DET:IC`, `n = 54`: the graph of `data/graphs.json` (detectors `0, …, 38`). -/
def A_D54 : List (List ℕ) := [[9, 30, 33], [4, 14, 37], [23, 24, 44], [13, 20, 25], [1, 39, 48], [12, 29, 34], [26, 45, 50], [19, 46, 52], [17, 47, 49], [0, 19, 53], [23, 32, 41], [23, 45, 49], [5, 18, 42], [3, 50, 52], [1, 19, 44], [21, 29, 35], [24, 47, 48], [8, 30, 31], [12, 22, 25], [7, 9, 14], [3, 26, 43], [15, 39, 45], [18, 52, 53], [2, 10, 11], [2, 16, 36], [3, 18, 51], [6, 20, 36], [32, 46, 49], [35, 37, 38], [5, 15, 43], [0, 17, 40], [17, 32, 42], [10, 27, 31], [0, 46, 53], [5, 48, 50], [15, 28, 40], [24, 26, 51], [1, 28, 41], [28, 39, 47], [4, 21, 38], [30, 35, 44], [10, 37, 42], [12, 31, 41], [20, 29, 51], [2, 14, 40], [6, 11, 21], [7, 27, 33], [8, 16, 38], [4, 16, 34], [8, 11, 27], [6, 13, 34], [25, 36, 43], [7, 13, 22], [9, 22, 33]]
abbrev G_D54 : SimpleGraph (Fin 54) := ofLists 54 A_D54 (by decide +kernel) (by decide +kernel)
def S_D54 : Finset (Fin 54) := univ.filter fun v => v.val < 39
theorem code_D54 : IsDET G_D54 S_D54 := by unfold IsDET; decide +kernel
theorem good_D54 : Good kDET 3 54 39 :=
  good_of kDET 3 G_D54 S_D54 39 4 0 (fun v => ⟨([0, 14, 44, 13, 1, 12, 50, 19, 17, 0, 32, 49, 18, 52, 19, 35, 47, 30, 22, 9, 3, 15, 53, 2, 2, 18, 36, 46, 35, 15, 0, 17, 31, 0, 50, 40, 24, 1, 47, 38, 30, 42, 31, 29, 40, 11, 33, 8, 4, 8, 13, 25, 7, 9] : List ℕ).getD v.val 0 % 54,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 4, 4, 6, 5, 6, 7, 3, 3, 1, 5, 5, 5, 5, 3, 4, 5, 2, 4, 2, 7, 5, 3, 5, 5, 5, 7, 3, 4, 5, 1, 3, 4, 1, 7, 3, 6, 5, 5, 6, 2, 5, 4, 6, 3, 6, 2, 4, 6, 4, 6, 6, 4, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) (isDET_iff.mp code_D54) (by decide +kernel) (by decide +kernel)
    (by decide +kernel)

/-- `DET:IC`, `n = 56`: the graph of `data/graphs.json` (detectors `0, …, 40`). -/
def A_D56 : List (List ℕ) := [[19, 46, 50], [3, 46, 49], [24, 29, 36], [1, 28, 36], [7, 31, 54], [10, 11, 28], [13, 29, 38], [4, 25, 30], [15, 34, 37], [10, 12, 32], [5, 9, 41], [5, 49, 52], [9, 42, 45], [6, 44, 48], [26, 47, 52], [8, 48, 50], [23, 50, 53], [30, 48, 49], [19, 33, 47], [0, 18, 40], [21, 23, 34], [20, 42, 53], [31, 43, 47], [16, 20, 38], [2, 45, 53], [7, 43, 44], [14, 37, 40], [33, 42, 44], [3, 5, 41], [2, 6, 54], [7, 17, 39], [4, 22, 33], [9, 39, 55], [18, 27, 31], [8, 20, 52], [39, 43, 45], [2, 3, 51], [8, 26, 51], [6, 23, 55], [30, 32, 35], [19, 26, 46], [10, 28, 55], [12, 21, 27], [22, 25, 35], [13, 25, 27], [12, 24, 35], [0, 1, 40], [14, 18, 22], [13, 15, 17], [1, 11, 17], [0, 15, 16], [36, 37, 54], [11, 14, 34], [16, 21, 24], [4, 29, 51], [32, 38, 41]]
abbrev G_D56 : SimpleGraph (Fin 56) := ofLists 56 A_D56 (by decide +kernel) (by decide +kernel)
def S_D56 : Finset (Fin 56) := univ.filter fun v => v.val < 41
theorem code_D56 : IsDET G_D56 S_D56 := by unfold IsDET; decide +kernel
theorem good_D56 : Good kDET 3 56 41 :=
  good_of kDET 3 G_D56 S_D56 42 12 0 (fun v => ⟨([0, 46, 36, 1, 31, 28, 13, 4, 15, 10, 5, 49, 45, 48, 47, 50, 50, 49, 19, 0, 23, 53, 47, 16, 53, 44, 40, 33, 3, 2, 17, 33, 55, 18, 8, 43, 3, 26, 23, 30, 19, 28, 27, 22, 27, 24, 0, 18, 15, 1, 0, 37, 14, 16, 4, 38] : List ℕ).getD v.val 0 % 56,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 5, 3, 5, 5, 5, 6, 3, 7, 6, 4, 6, 4, 4, 2, 2, 4, 2, 1, 4, 4, 4, 3, 4, 6, 3, 4, 4, 6, 5, 4, 6, 3, 4, 6, 4, 4, 4, 6, 2, 5, 5, 5, 5, 5, 1, 3, 3, 3, 1, 5, 5, 3, 6, 5] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) (isDET_iff.mp code_D56) (by decide +kernel) (by decide +kernel)
    (by decide +kernel)

/-- `DET:IC`, `n = 58`: the graph of `data/graphs.json` (detectors `0, …, 41`). -/
def A_D58 : List (List ℕ) := [[22, 26, 53], [13, 33, 37], [11, 48, 56], [4, 5, 36], [3, 18, 57], [3, 15, 42], [11, 16, 49], [8, 23, 41], [7, 12, 47], [24, 26, 45], [24, 54, 56], [2, 6, 41], [8, 17, 40], [1, 30, 57], [15, 48, 55], [5, 14, 39], [6, 31, 39], [12, 32, 50], [4, 27, 34], [30, 44, 52], [21, 32, 46], [20, 33, 35], [0, 27, 28], [7, 45, 52], [9, 10, 25], [24, 30, 47], [0, 9, 38], [18, 22, 53], [22, 54, 55], [32, 51, 52], [13, 19, 25], [16, 44, 51], [17, 20, 29], [1, 21, 42], [18, 49, 55], [21, 43, 49], [3, 43, 56], [1, 44, 45], [26, 48, 51], [15, 16, 50], [12, 43, 54], [7, 11, 46], [5, 33, 53], [35, 36, 40], [19, 31, 37], [9, 23, 37], [20, 41, 57], [8, 25, 50], [2, 14, 38], [6, 34, 35], [17, 39, 47], [29, 31, 38], [19, 23, 29], [0, 27, 42], [10, 28, 40], [14, 28, 34], [2, 10, 36], [4, 13, 46]]
abbrev G_D58 : SimpleGraph (Fin 58) := ofLists 58 A_D58 (by decide +kernel) (by decide +kernel)
def S_D58 : Finset (Fin 58) := univ.filter fun v => v.val < 42
theorem code_D58 : IsDET G_D58 S_D58 := by unfold IsDET; decide +kernel
theorem good_D58 : Good kDET 3 58 42 :=
  good_of kDET 3 G_D58 S_D58 43 35 0 (fun v => ⟨([0, 33, 48, 5, 18, 42, 49, 23, 12, 26, 54, 2, 40, 1, 55, 5, 31, 12, 27, 30, 21, 33, 0, 45, 9, 24, 0, 22, 22, 51, 25, 51, 29, 42, 18, 21, 3, 45, 26, 15, 54, 7, 53, 40, 37, 9, 57, 25, 38, 34, 47, 38, 23, 0, 28, 28, 10, 4] : List ℕ).getD v.val 0 % 58,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 4, 4, 4, 4, 3, 6, 5, 6, 2, 4, 5, 5, 5, 4, 4, 5, 6, 3, 6, 5, 4, 1, 4, 3, 4, 1, 2, 2, 4, 5, 4, 5, 3, 4, 5, 5, 4, 2, 5, 4, 6, 2, 5, 5, 3, 6, 5, 3, 5, 6, 3, 5, 1, 3, 3, 5, 5] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) (isDET_iff.mp code_D58) (by decide +kernel) (by decide +kernel)
    (by decide +kernel)

/-- `DET:IC`, `n = 60`: the graph of `data/graphs.json` (detectors `0, …, 43`). -/
def A_D60 : List (List ℕ) := [[9, 10, 32], [32, 50, 52], [14, 23, 55], [8, 12, 26], [17, 31, 46], [7, 29, 45], [31, 49, 56], [5, 21, 27], [3, 56, 58], [0, 50, 51], [0, 30, 48], [23, 57, 59], [3, 17, 44], [14, 52, 58], [2, 13, 30], [17, 51, 52], [18, 33, 48], [4, 12, 15], [16, 24, 34], [28, 36, 41], [32, 33, 40], [7, 39, 42], [26, 49, 50], [2, 11, 28], [18, 29, 45], [30, 56, 57], [3, 22, 37], [7, 54, 59], [19, 23, 49], [5, 24, 38], [10, 14, 25], [4, 6, 37], [0, 1, 20], [16, 20, 35], [18, 51, 53], [33, 46, 54], [19, 46, 47], [26, 31, 55], [29, 47, 53], [21, 41, 44], [20, 58, 59], [19, 39, 43], [21, 53, 57], [41, 47, 54], [12, 39, 55], [5, 24, 48], [4, 35, 36], [36, 38, 43], [10, 16, 45], [6, 22, 28], [1, 9, 22], [9, 15, 34], [1, 13, 15], [34, 38, 42], [27, 35, 43], [2, 37, 44], [6, 8, 25], [11, 25, 42], [8, 13, 40], [11, 27, 40]]
abbrev G_D60 : SimpleGraph (Fin 60) := ofLists 60 A_D60 (by decide +kernel) (by decide +kernel)
def S_D60 : Finset (Fin 60) := univ.filter fun v => v.val < 44
theorem code_D60 : IsDET G_D60 S_D60 := by unfold IsDET; decide +kernel
theorem good_D60 : Good kDET 3 60 44 :=
  good_of kDET 3 G_D60 S_D60 46 4 0 (fun v => ⟨([0, 32, 14, 26, 17, 45, 49, 5, 56, 0, 0, 57, 17, 14, 30, 51, 48, 15, 34, 28, 32, 42, 50, 2, 45, 30, 22, 59, 49, 5, 10, 37, 0, 20, 51, 33, 46, 26, 53, 44, 20, 19, 53, 54, 12, 48, 35, 38, 10, 22, 9, 9, 1, 34, 35, 2, 25, 25, 40, 40] : List ℕ).getD v.val 0 % 60,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 4, 5, 5, 4, 5, 5, 5, 1, 1, 5, 5, 4, 3, 3, 3, 4, 4, 6, 2, 6, 3, 5, 4, 3, 4, 5, 5, 5, 2, 6, 1, 3, 3, 4, 6, 5, 5, 7, 3, 7, 5, 6, 6, 3, 5, 6, 2, 4, 2, 2, 3, 4, 5, 5, 4, 4, 4, 4] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) (isDET_iff.mp code_D60) (by decide +kernel) (by decide +kernel)
    (by decide +kernel)

/-- `ERR:IC`, `n = 8`: the graph of `data/graphs.json` (detectors `0, …, 6`). -/
def A_E8 : List (List ℕ) := [[1, 5, 6], [0, 3, 4], [3, 5, 6], [1, 2, 7], [1, 6, 7], [0, 2, 7], [0, 2, 4], [3, 4, 5]]
abbrev G_E8 : SimpleGraph (Fin 8) := ofLists 8 A_E8 (by decide +kernel) (by decide +kernel)
def S_E8 : Finset (Fin 8) := univ.filter fun v => v.val < 7
theorem code_E8 : IsERR G_E8 S_E8 := by unfold IsERR; decide +kernel
theorem good_E8 : Good kERR 3 8 7 :=
  good_of kERR 3 G_E8 S_E8 7 3 0 (fun v => ⟨([0, 0, 5, 1, 1, 0, 0, 5] : List ℕ).getD v.val 0 % 8,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 1, 2, 2, 2, 1, 1, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) (isERR_iff.mp code_E8) (by decide +kernel) (by decide +kernel)
    (by decide +kernel)

/-- `ERR:IC`, `n = 10`: the graph of `data/graphs.json` (detectors `0, …, 8`). -/
def A_E10 : List (List ℕ) := [[6, 7, 9], [3, 7, 8], [4, 5, 7], [1, 4, 9], [2, 3, 6], [2, 8, 9], [0, 4, 8], [0, 1, 2], [1, 5, 6], [0, 3, 5]]
abbrev G_E10 : SimpleGraph (Fin 10) := ofLists 10 A_E10 (by decide +kernel) (by decide +kernel)
def S_E10 : Finset (Fin 10) := univ.filter fun v => v.val < 9
theorem code_E10 : IsERR G_E10 S_E10 := by unfold IsERR; decide +kernel
theorem good_E10 : Good kERR 3 10 9 :=
  good_of kERR 3 G_E10 S_E10 9 0 0 (fun v => ⟨([0, 7, 7, 4, 6, 8, 0, 0, 6, 3] : List ℕ).getD v.val 0 % 10,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 2, 3, 2, 3, 1, 1, 2, 4] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) (isERR_iff.mp code_E10) (by decide +kernel) (by decide +kernel)
    (by decide +kernel)

/-- `ERR:IC`, `n = 12`: the graph of `data/graphs.json` (detectors `0, …, 9`). -/
def A_E12 : List (List ℕ) := [[2, 7, 9], [3, 6, 11], [0, 3, 10], [1, 2, 5], [6, 8, 10], [3, 8, 11], [1, 4, 9], [0, 8, 10], [4, 5, 7], [0, 6, 11], [2, 4, 7], [1, 5, 9]]
abbrev G_E12 : SimpleGraph (Fin 12) := ofLists 12 A_E12 (by decide +kernel) (by decide +kernel)
def S_E12 : Finset (Fin 12) := univ.filter fun v => v.val < 10
theorem code_E12 : IsERR G_E12 S_E12 := by unfold IsERR; decide +kernel
theorem good_E12 : Good kERR 3 12 10 :=
  good_of kERR 3 G_E12 S_E12 10 2 0 (fun v => ⟨([0, 3, 0, 2, 8, 3, 9, 0, 7, 0, 7, 9] : List ℕ).getD v.val 0 % 12,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 1, 2, 3, 3, 2, 1, 2, 1, 2, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) (isERR_iff.mp code_E12) (by decide +kernel) (by decide +kernel)
    (by decide +kernel)

/-- `ERR:IC`, `n = 14`: the graph of `data/graphs.json` (detectors `0, …, 11`). -/
def A_E14 : List (List ℕ) := [[9, 10, 12], [3, 7, 11], [6, 10, 13], [1, 8, 13], [5, 7, 9], [4, 6, 12], [2, 5, 11], [1, 4, 13], [3, 9, 10], [0, 4, 8], [0, 2, 8], [1, 6, 12], [0, 5, 11], [2, 3, 7]]
abbrev G_E14 : SimpleGraph (Fin 14) := ofLists 14 A_E14 (by decide +kernel) (by decide +kernel)
def S_E14 : Finset (Fin 14) := univ.filter fun v => v.val < 12
theorem code_E14 : IsERR G_E14 S_E14 := by unfold IsERR; decide +kernel
theorem good_E14 : Good kERR 3 14 12 :=
  good_of kERR 3 G_E14 S_E14 12 0 0 (fun v => ⟨([0, 7, 10, 8, 9, 4, 2, 4, 9, 0, 0, 6, 5, 2] : List ℕ).getD v.val 0 % 14,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 4, 2, 3, 2, 3, 3, 3, 2, 1, 1, 4, 4, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) (isERR_iff.mp code_E14) (by decide +kernel) (by decide +kernel)
    (by decide +kernel)

/-- `ERR:IC`, `n = 16`: the graph of `data/graphs.json` (detectors `0, …, 13`). -/
def A_E16 : List (List ℕ) := [[8, 12, 14], [7, 11, 12], [4, 10, 11], [6, 11, 15], [2, 9, 13], [9, 12, 15], [3, 8, 10], [1, 9, 14], [0, 6, 13], [4, 5, 7], [2, 6, 14], [1, 2, 3], [0, 1, 5], [4, 8, 15], [0, 7, 10], [3, 5, 13]]
abbrev G_E16 : SimpleGraph (Fin 16) := ofLists 16 A_E16 (by decide +kernel) (by decide +kernel)
def S_E16 : Finset (Fin 16) := univ.filter fun v => v.val < 14
theorem code_E16 : IsERR G_E16 S_E16 := by unfold IsERR; decide +kernel
theorem good_E16 : Good kERR 3 16 14 :=
  good_of kERR 3 G_E16 S_E16 14 0 0 (fun v => ⟨([0, 12, 10, 6, 13, 12, 8, 1, 0, 5, 6, 1, 0, 8, 10, 13] : List ℕ).getD v.val 0 % 16,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 4, 3, 3, 2, 2, 3, 1, 3, 3, 3, 1, 2, 4, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) (isERR_iff.mp code_E16) (by decide +kernel) (by decide +kernel)
    (by decide +kernel)

/-- `ERR:IC`, `n = 18`: the graph of `data/graphs.json` (detectors `0, …, 14`). -/
def A_E18 : List (List ℕ) := [[6, 9, 10], [4, 5, 10], [5, 6, 14], [7, 8, 9], [1, 11, 15], [1, 2, 15], [0, 2, 16], [3, 12, 16], [3, 11, 15], [0, 3, 17], [0, 1, 17], [4, 8, 13], [7, 13, 14], [11, 12, 17], [2, 12, 16], [4, 5, 8], [6, 7, 14], [9, 10, 13]]
abbrev G_E18 : SimpleGraph (Fin 18) := ofLists 18 A_E18 (by decide +kernel) (by decide +kernel)
def S_E18 : Finset (Fin 18) := univ.filter fun v => v.val < 15
theorem code_E18 : IsERR G_E18 S_E18 := by unfold IsERR; decide +kernel
theorem good_E18 : Good kERR 3 18 15 :=
  good_of kERR 3 G_E18 S_E18 15 4 0 (fun v => ⟨([0, 10, 6, 9, 1, 2, 0, 16, 3, 0, 0, 8, 14, 17, 2, 5, 6, 9] : List ℕ).getD v.val 0 % 18,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 2, 2, 3, 3, 1, 3, 3, 1, 1, 4, 4, 3, 3, 4, 2, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) (isERR_iff.mp code_E18) (by decide +kernel) (by decide +kernel)
    (by decide +kernel)

/-- `DET:IC`, `n = 10`: the graph of `data/graphs.json` (detectors `0, …, 7`). -/
def A_D10 : List (List ℕ) := [[3, 4, 9], [2, 4, 7], [1, 6, 9], [0, 5, 7], [0, 1, 6], [3, 6, 8], [2, 4, 5], [1, 3, 8], [5, 7, 9], [0, 2, 8]]
abbrev G_D10 : SimpleGraph (Fin 10) := ofLists 10 A_D10 (by decide +kernel) (by decide +kernel)
def S_D10 : Finset (Fin 10) := univ.filter fun v => v.val < 8
theorem code_D10 : IsDET G_D10 S_D10 := by unfold IsDET; decide +kernel
theorem conn_D10 : G_D10.Connected := by
  have := reachable_of_parent G_D10 0 (fun v => ⟨([0, 4, 9, 0, 0, 3, 4, 3, 9, 0] : List ℕ).getD v.val 0 % 10,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 2, 1, 1, 2, 2, 2, 2, 1] : List ℕ).getD v.val 0) (by decide +kernel)
  exact ⟨fun p q => (this p).trans (this q).symm⟩
theorem cubic_D10 : ∀ v, G_D10.degree v = 3 := by decide +kernel
theorem card_D10 : S_D10.card = 8 := by decide +kernel

/-! ### Theorem 2 of AMR-2026-058 (cubic graphs) -/

/-- The minimum for RED:IC: `⌈4n/7⌉`, larger by one if `n ≡ 8, 12 (mod 14)`. -/
def vRED (n : ℕ) : ℕ := (4 * n + 6) / 7 + if n % 14 = 8 ∨ n % 14 = 12 then 1 else 0
/-- The minimum for DET:IC: `⌈18n/25⌉`, larger by one if `n ≡ 18 (mod 50)`. -/
def vDET (n : ℕ) : ℕ := (18 * n + 24) / 25 + if n % 50 = 18 then 1 else 0
/-- The minimum for ERR:IC: `⌈5n/6⌉`. -/
def vERR (n : ℕ) : ℕ := (5 * n + 5) / 6

lemma red_good : ∀ n, 8 ≤ n → n % 2 = 0 → Good kRED 3 n (vRED n) := by
  intro n
  refine Nat.strong_induction_on n ?_
  intro n ih h8 he
  by_cases hn : n ≤ 20
  · interval_cases n
    all_goals first | omega | exact good_R8 | exact good_R10 | exact good_R12 | exact good_R14 | exact good_R16 | exact good_R18 | exact good_R20
  · have g := (ih (n - 14) (by omega) (by omega) (by omega)).add good_R14
    have e1 : n - 14 + 14 = n := by omega
    have e2 : vRED (n - 14) + 8 = vRED n := by
      unfold vRED
      have : (n - 14) % 14 = n % 14 := by omega
      rw [this]; split_ifs <;> omega
    rw [e1, e2] at g
    exact g

lemma det_good : ∀ n, 12 ≤ n → n % 2 = 0 → Good kDET 3 n (vDET n) := by
  intro n
  refine Nat.strong_induction_on n ?_
  intro n ih h12 he
  by_cases hn : n ≤ 60
  · interval_cases n
    all_goals first | omega | exact good_D12 | exact good_D14 | exact good_D16 | exact good_D18 | exact good_D20 | exact good_D22 | exact good_D24 | exact good_D26 | exact good_D28 | exact good_D30 | exact good_D32 | exact good_D34 | exact good_D36 | exact good_D38 | exact good_D40 | exact good_D42 | exact good_D44 | exact good_D46 | exact good_D48 | exact good_D50 | exact good_D52 | exact good_D54 | exact good_D56 | exact good_D58 | exact good_D60
  · have g := (ih (n - 50) (by omega) (by omega) (by omega)).add good_D50
    have e1 : n - 50 + 50 = n := by omega
    have e2 : vDET (n - 50) + 36 = vDET n := by
      unfold vDET
      have : (n - 50) % 50 = n % 50 := by omega
      rw [this]; split_ifs <;> omega
    rw [e1, e2] at g
    exact g

lemma err_good : ∀ n, 8 ≤ n → n % 2 = 0 → Good kERR 3 n (vERR n) := by
  intro n
  refine Nat.strong_induction_on n ?_
  intro n ih h8 he
  by_cases hn : n ≤ 18
  · interval_cases n
    all_goals first | omega | exact good_E8 | exact good_E10 | exact good_E12 | exact good_E14 | exact good_E16 | exact good_E18
  · have g := (ih (n - 12) (by omega) (by omega) (by omega)).add good_E12
    have e1 : n - 12 + 12 = n := by omega
    have e2 : vERR (n - 12) + 10 = vERR n := by unfold vERR; omega
    rw [e1, e2] at g
    exact g

/-- Lower bound for RED:IC in cubic graphs (Theorem 1 (a) with `d = 3`). -/
lemma red_lower {V : Type} [Fintype V] [DecidableEq V] (H : SimpleGraph V) [DecidableRel H.Adj]
    (S : Finset V) (hS : IsRED H S) (h3 : ∀ v, H.degree v = 3) : vRED (Fintype.card V) ≤ S.card := by
  have hd : ∀ v, H.degree v ≤ 3 := fun v => (h3 v).le
  have hb := red_bound S hS 3 hd
  have h1 := red_slack_ne_one hS 3 hd ⟨1, rfl⟩
  have h3' := red_slack_ne_three hS hd
  have e : ((2 * (3 : ℕ) + 1) * S.card : ℤ) = 7 * S.card := by push_cast; ring
  rw [e] at h1
  unfold vRED
  split_ifs <;> omega

lemma det_lower {V : Type} [Fintype V] [DecidableEq V] (H : SimpleGraph V) [DecidableRel H.Adj]
    (S : Finset V) (hS : IsDET H S) (h3 : ∀ v, H.degree v = 3) : vDET (Fintype.card V) ≤ S.card := by
  have hd : ∀ v, H.degree v ≤ 3 := fun v => (h3 v).le
  have hb := det_bound S hS 3 hd
  have h1 := det_slack_ne_one S hS 3 hd
  have e : ((6 * (3 : ℕ) + 7) * S.card : ℤ) = 25 * S.card := by push_cast; ring
  rw [e] at h1
  unfold vDET
  split_ifs <;> omega

lemma err_lower {V : Type} [Fintype V] [DecidableEq V] (H : SimpleGraph V) [DecidableRel H.Adj]
    (S : Finset V) (hS : IsERR H S) (h3 : ∀ v, H.degree v = 3) : vERR (Fintype.card V) ≤ S.card := by
  have hb := err_bound S hS 3 fun v => (h3 v).le
  unfold vERR
  omega

/-- A cubic graph with 4 vertices is `K₄`: every closed neighbourhood is the whole vertex set. -/
lemma N_eq_univ_of_four {V : Type} [Fintype V] [DecidableEq V] (H : SimpleGraph V)
    [DecidableRel H.Adj] (h4 : Fintype.card V = 4) (h3 : ∀ v, H.degree v = 3) (v : V) :
    N H v = univ :=
  eq_univ_of_card _ (by rw [card_N, h3, h4])

/-- In a cubic graph with 4 vertices all sets `N_S[v]` are equal, so there is no code of any of
the three kinds. -/
lemma no_code_four {V : Type} [Fintype V] [DecidableEq V] (H : SimpleGraph V)
    [DecidableRel H.Adj] (h4 : Fintype.card V = 4) (h3 : ∀ v, H.degree v = 3) (S : Finset V) :
    ¬ IsRED H S ∧ ¬ IsDET H S ∧ ¬ IsERR H S := by
  obtain ⟨u, v, huv⟩ := Fintype.exists_pair_of_one_lt_card (by omega : 1 < Fintype.card V)
  have e : I H S u = I H S v := by rw [I, I, N_eq_univ_of_four H h4 h3, N_eq_univ_of_four H h4 h3]
  refine ⟨fun h => ?_, fun h => ?_, fun h => ?_⟩
  · have := h.2 u v huv; rw [e, symmDiff_self] at this; simp at this
  · have := h.2 u v huv; rw [e, sdiff_self] at this; simp at this
  · have := h.2 u v huv; rw [e, symmDiff_self] at this; simp at this

/-- `MinIs κ d n v`: some connected `d`-regular graph with `n` vertices has a code of kind `κ` with `v`
vertices, and every code of kind `κ` in a `d`-regular graph with `n` vertices has at least `v`
vertices. -/
def MinIs (κ : Kind) (d n v : ℕ) : Prop :=
  (∃ (W : Type) (_ : Fintype W) (_ : DecidableEq W) (H : SimpleGraph W) (_ : DecidableRel H.Adj)
      (S : Finset W), Fintype.card W = n ∧ (∀ w, H.degree w = d) ∧ H.Connected ∧
      IsCode H κ S ∧ S.card = v) ∧
  ∀ (W : Type) [Fintype W] [DecidableEq W] (H : SimpleGraph W) [DecidableRel H.Adj]
    (S : Finset W), Fintype.card W = n → (∀ w, H.degree w = d) → IsCode H κ S → v ≤ S.card

/-- **Theorem 2 of AMR-2026-058**, the main rows: for even `n`, the minimum size of a code over
all cubic graphs with `n` vertices is `vRED n` (`n ≥ 8`), `vDET n` (`n ≥ 10`) and `vERR n`
(`n ≥ 8`), attained by a connected graph. Also: no cubic graph with 4 vertices has a code. -/
theorem amr058_theorem2 :
    (∀ n, 8 ≤ n → n % 2 = 0 → MinIs kRED 3 n (vRED n)) ∧
    (∀ n, 10 ≤ n → n % 2 = 0 → MinIs kDET 3 n (vDET n)) ∧
    (∀ n, 8 ≤ n → n % 2 = 0 → MinIs kERR 3 n (vERR n)) ∧
    (∀ (W : Type) [Fintype W] [DecidableEq W] (H : SimpleGraph W) [DecidableRel H.Adj]
      (S : Finset W), Fintype.card W = 4 → (∀ w, H.degree w = 3) →
      ¬ IsRED H S ∧ ¬ IsDET H S ∧ ¬ IsERR H S) := by
  refine ⟨fun n h8 he => ⟨(red_good n h8 he).connected, ?_⟩,
    fun n h10 he => ⟨?_, ?_⟩, fun n h8 he => ⟨(err_good n h8 he).connected, ?_⟩,
    fun W _ _ H _ S h4 h3 => no_code_four H h4 h3 S⟩
  · intro W _ _ H _ S hn h3 hS
    rw [← hn]; exact red_lower H S (isRED_iff.mpr hS) h3
  · by_cases h : n = 10
    · subst h
      exact ⟨Fin 10, inferInstance, inferInstance, G_D10, inferInstance, S_D10, Fintype.card_fin 10,
        cubic_D10, conn_D10, isDET_iff.mp code_D10, card_D10⟩
    · exact (det_good n (by omega) he).connected
  · intro W _ _ H _ S hn h3 hS
    rw [← hn]; exact det_lower H S (isDET_iff.mpr hS) h3
  · intro W _ _ H _ S hn h3 hS
    rw [← hn]; exact err_lower H S (isERR_iff.mpr hS) h3


/-! ### Faster checks from adjacency lists -/

/-- The detectors in `N[u]`, computed from the adjacency lists (as natural numbers). -/
def Jl (L : List (List ℕ)) (s u : ℕ) : Finset ℕ := ((u :: L.getD u []).filter (· < s)).toFinset

lemma map_I_ofLists {n s : ℕ} {L : List (List ℕ)} {hs hl} (hsn : s ≤ n) (u : Fin n) :
    (I (ofLists n L hs hl) (univ.filter fun v : Fin n => v.val < s) u).map Fin.valEmbedding
      = Jl L s u.val := by
  ext x
  simp only [mem_map, Fin.valEmbedding_apply, Jl, List.mem_toFinset, List.mem_filter,
    List.mem_cons, decide_eq_true_eq, mem_I, mem_filter, mem_univ, true_and]
  constructor
  · rintro ⟨w, ⟨h | h, hw⟩, rfl⟩
    · exact ⟨Or.inl (congrArg Fin.val h), hw⟩
    · exact ⟨Or.inr h, hw⟩
  · rintro ⟨h | h, hx⟩
    · exact ⟨u, ⟨Or.inl rfl, h ▸ hx⟩, h.symm⟩
    · exact ⟨⟨x, by omega⟩, ⟨Or.inr h, hx⟩, rfl⟩

/-- A code of kind `κ` from checks on the lists `Jl`. -/
theorem code_of_lists (κ : Kind) {n s : ℕ} {L : List (List ℕ)} {hs hl} (hsn : s ≤ n)
    (h1 : ∀ u < n, κ.m ≤ (Jl L s u).card)
    (h2 : ∀ u < n, ∀ v < n, u ≠ v →
      κ.P (Jl L s u).card (Jl L s v).card (Jl L s u ∩ Jl L s v).card) :
    IsCode (ofLists n L hs hl) κ (univ.filter fun v : Fin n => v.val < s) := by
  have hc : ∀ u : Fin n, (I (ofLists n L hs hl) (univ.filter fun v : Fin n => v.val < s) u).card
      = (Jl L s u.val).card := fun u => by rw [← map_I_ofLists hsn u, card_map]
  refine ⟨fun u => by rw [hc]; exact h1 u.val u.isLt, fun u v huv => ?_⟩
  rw [hc, hc, ← card_map Fin.valEmbedding, map_inter, map_I_ofLists hsn, map_I_ofLists hsn]
  exact h2 u.val u.isLt v.val v.isLt (Fin.val_ne_of_ne huv)

lemma forall_lt_of_chunks {n : ℕ} (B m : ℕ) (hm : n ≤ B * m) {P : ℕ → Prop}
    (h : ∀ k < m, ∀ r < B, k * B + r < n → P (k * B + r)) : ∀ u < n, P u := by
  intro u hu
  have hB : 0 < B := by
    rcases Nat.eq_zero_or_pos B with h0 | h0
    · subst h0; omega
    · exact h0
  have e : u / B * B + u % B = u := by rw [mul_comm]; exact Nat.div_add_mod u B
  have hk : u / B < m := by
    rw [Nat.div_lt_iff_lt_mul hB, mul_comm m B]; omega
  have := h (u / B) hk (u % B) (Nat.mod_lt _ hB) (by rw [e]; exact hu)
  rwa [e] at this

/-- `RED:IC`, `d = 4`, `n = 11` (detectors `0, …, 4`). -/
def A_R4_11 : List (List ℕ) := [[4, 6, 7, 8], [4, 5, 8, 10], [4, 6, 9, 10], [4, 5, 7, 9], [0, 1, 2, 3], [1, 3, 6, 9], [0, 2, 5, 9], [0, 3, 8, 10], [0, 1, 7, 10], [2, 3, 5, 6], [1, 2, 7, 8]]
abbrev G_R4_11 : SimpleGraph (Fin 11) := ofLists 11 A_R4_11 (by decide +kernel) (by decide +kernel)
def S_R4_11 : Finset (Fin 11) := univ.filter fun v => v.val < 5
theorem chk_R4_11_0 : ∀ r < 136, 0 * 136 + r < 11 → ∀ v < 11, 0 * 136 + r ≠ v →
    2 + 2 * (Jl A_R4_11 5 (0 * 136 + r) ∩ Jl A_R4_11 5 v).card ≤ (Jl A_R4_11 5 (0 * 136 + r)).card + (Jl A_R4_11 5 v).card := by decide +kernel
theorem code_R4_11 : IsCode G_R4_11 kRED S_R4_11 :=
  code_of_lists kRED (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 136 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_R4_11_0])
theorem good_R4_11 : Good kRED 4 11 5 :=
  good_of kRED 4 G_R4_11 S_R4_11 5 1 0 (fun v => ⟨([0, 4, 4, 4, 0, 6, 0, 0, 0, 6, 7] : List ℕ).getD v.val 0 % 11,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 2, 2, 1, 2, 1, 1, 1, 2, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_R4_11 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `RED:IC`, `d = 4`, `n = 12` (detectors `0, …, 5`). -/
def A_R4_12 : List (List ℕ) := [[1, 7, 8, 10], [0, 4, 5, 11], [4, 5, 6, 10], [4, 6, 8, 9], [1, 2, 3, 11], [1, 2, 7, 9], [2, 3, 8, 11], [0, 5, 9, 10], [0, 3, 6, 9], [3, 5, 7, 8], [0, 2, 7, 11], [1, 4, 6, 10]]
abbrev G_R4_12 : SimpleGraph (Fin 12) := ofLists 12 A_R4_12 (by decide +kernel) (by decide +kernel)
def S_R4_12 : Finset (Fin 12) := univ.filter fun v => v.val < 6
theorem chk_R4_12_0 : ∀ r < 125, 0 * 125 + r < 12 → ∀ v < 12, 0 * 125 + r ≠ v →
    2 + 2 * (Jl A_R4_12 6 (0 * 125 + r) ∩ Jl A_R4_12 6 v).card ≤ (Jl A_R4_12 6 (0 * 125 + r)).card + (Jl A_R4_12 6 v).card := by decide +kernel
theorem code_R4_12 : IsCode G_R4_12 kRED S_R4_12 :=
  code_of_lists kRED (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 125 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_R4_12_0])
theorem good_R4_12 : Good kRED 4 12 6 :=
  good_of kRED 4 G_R4_12 S_R4_12 6 2 0 (fun v => ⟨([0, 0, 10, 8, 1, 1, 8, 0, 0, 7, 0, 1] : List ℕ).getD v.val 0 % 12,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 1, 2, 2, 2, 2, 2, 1, 1, 2, 1, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_R4_12 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `RED:IC`, `d = 4`, `n = 13` (detectors `0, …, 5`). -/
def A_R4_13 : List (List ℕ) := [[2, 4, 5, 12], [5, 6, 7, 11], [0, 7, 9, 10], [5, 6, 8, 12], [0, 8, 9, 11], [0, 1, 3, 10], [1, 3, 7, 10], [1, 2, 6, 8], [3, 4, 7, 11], [2, 4, 11, 12], [2, 5, 6, 12], [1, 4, 8, 9], [0, 3, 9, 10]]
abbrev G_R4_13 : SimpleGraph (Fin 13) := ofLists 13 A_R4_13 (by decide +kernel) (by decide +kernel)
def S_R4_13 : Finset (Fin 13) := univ.filter fun v => v.val < 6
theorem chk_R4_13_0 : ∀ r < 115, 0 * 115 + r < 13 → ∀ v < 13, 0 * 115 + r ≠ v →
    2 + 2 * (Jl A_R4_13 6 (0 * 115 + r) ∩ Jl A_R4_13 6 v).card ≤ (Jl A_R4_13 6 (0 * 115 + r)).card + (Jl A_R4_13 6 v).card := by decide +kernel
theorem code_R4_13 : IsCode G_R4_13 kRED S_R4_13 :=
  code_of_lists kRED (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 115 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_R4_13_0])
theorem good_R4_13 : Good kRED 4 13 6 :=
  good_of kRED 4 G_R4_13 S_R4_13 6 1 0 (fun v => ⟨([0, 5, 0, 5, 0, 0, 7, 2, 4, 2, 2, 4, 0] : List ℕ).getD v.val 0 % 13,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 1, 2, 1, 1, 3, 2, 2, 2, 2, 2, 1] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_R4_13 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `RED:IC`, `d = 4`, `n = 14` (detectors `0, …, 6`). -/
def A_R4_14 : List (List ℕ) := [[3, 10, 11, 12], [3, 8, 9, 13], [3, 4, 7, 9], [0, 1, 2, 6], [2, 5, 6, 12], [4, 7, 8, 10], [3, 4, 11, 13], [2, 5, 12, 13], [1, 5, 9, 10], [1, 2, 8, 10], [0, 5, 8, 9], [0, 6, 12, 13], [0, 4, 7, 11], [1, 6, 7, 11]]
abbrev G_R4_14 : SimpleGraph (Fin 14) := ofLists 14 A_R4_14 (by decide +kernel) (by decide +kernel)
def S_R4_14 : Finset (Fin 14) := univ.filter fun v => v.val < 7
theorem chk_R4_14_0 : ∀ r < 107, 0 * 107 + r < 14 → ∀ v < 14, 0 * 107 + r ≠ v →
    2 + 2 * (Jl A_R4_14 7 (0 * 107 + r) ∩ Jl A_R4_14 7 v).card ≤ (Jl A_R4_14 7 (0 * 107 + r)).card + (Jl A_R4_14 7 v).card := by decide +kernel
theorem code_R4_14 : IsCode G_R4_14 kRED S_R4_14 :=
  code_of_lists kRED (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 107 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_R4_14_0])
theorem good_R4_14 : Good kRED 4 14 7 :=
  good_of kRED 4 G_R4_14 S_R4_14 7 2 0 (fun v => ⟨([0, 3, 3, 0, 12, 10, 3, 12, 10, 10, 0, 0, 0, 11] : List ℕ).getD v.val 0 % 14,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 2, 1, 2, 2, 2, 2, 2, 2, 1, 1, 1, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_R4_14 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `RED:IC`, `d = 4`, `n = 15` (detectors `0, …, 6`). -/
def A_R4_15 : List (List ℕ) := [[4, 7, 9, 11], [2, 3, 6, 9], [1, 12, 13, 14], [1, 8, 11, 13], [0, 5, 6, 14], [4, 8, 10, 12], [1, 4, 7, 10], [0, 6, 8, 9], [3, 5, 7, 12], [0, 1, 7, 13], [5, 6, 11, 14], [0, 3, 10, 13], [2, 5, 8, 14], [2, 3, 9, 11], [2, 4, 10, 12]]
abbrev G_R4_15 : SimpleGraph (Fin 15) := ofLists 15 A_R4_15 (by decide +kernel) (by decide +kernel)
def S_R4_15 : Finset (Fin 15) := univ.filter fun v => v.val < 7
theorem chk_R4_15_0 : ∀ r < 100, 0 * 100 + r < 15 → ∀ v < 15, 0 * 100 + r ≠ v →
    2 + 2 * (Jl A_R4_15 7 (0 * 100 + r) ∩ Jl A_R4_15 7 v).card ≤ (Jl A_R4_15 7 (0 * 100 + r)).card + (Jl A_R4_15 7 v).card := by decide +kernel
theorem code_R4_15 : IsCode G_R4_15 kRED S_R4_15 :=
  code_of_lists kRED (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 100 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_R4_15_0])
theorem good_R4_15 : Good kRED 4 15 7 :=
  good_of kRED 4 G_R4_15 S_R4_15 7 0 0 (fun v => ⟨([0, 9, 14, 11, 0, 4, 4, 9, 5, 0, 11, 0, 5, 9, 4] : List ℕ).getD v.val 0 % 15,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 3, 2, 1, 2, 2, 2, 3, 1, 2, 1, 3, 2, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_R4_15 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `RED:IC`, `d = 4`, `n = 16` (detectors `0, …, 7`). -/
def A_R4_16 : List (List ℕ) := [[7, 8, 9, 10], [3, 13, 14, 15], [3, 9, 12, 15], [1, 2, 6, 11], [6, 7, 10, 14], [7, 8, 13, 15], [3, 4, 12, 13], [0, 4, 5, 11], [0, 5, 11, 14], [0, 2, 11, 15], [0, 4, 12, 13], [3, 7, 8, 9], [2, 6, 10, 14], [1, 5, 6, 10], [1, 4, 8, 12], [1, 2, 5, 9]]
abbrev G_R4_16 : SimpleGraph (Fin 16) := ofLists 16 A_R4_16 (by decide +kernel) (by decide +kernel)
def S_R4_16 : Finset (Fin 16) := univ.filter fun v => v.val < 8
theorem chk_R4_16_0 : ∀ r < 93, 0 * 93 + r < 16 → ∀ v < 16, 0 * 93 + r ≠ v →
    2 + 2 * (Jl A_R4_16 8 (0 * 93 + r) ∩ Jl A_R4_16 8 v).card ≤ (Jl A_R4_16 8 (0 * 93 + r)).card + (Jl A_R4_16 8 v).card := by decide +kernel
theorem code_R4_16 : IsCode G_R4_16 kRED S_R4_16 :=
  code_of_lists kRED (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 93 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_R4_16_0])
theorem good_R4_16 : Good kRED 4 16 8 :=
  good_of kRED 4 G_R4_16 S_R4_16 8 0 0 (fun v => ⟨([0, 15, 9, 11, 7, 7, 4, 0, 5, 0, 0, 7, 10, 10, 4, 9] : List ℕ).getD v.val 0 % 16,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 2, 3, 2, 2, 3, 1, 3, 1, 1, 2, 2, 2, 3, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_R4_16 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `RED:IC`, `d = 4`, `n = 17` (detectors `0, …, 7`). -/
def A_R4_17 : List (List ℕ) := [[5, 11, 12, 13], [3, 4, 6, 14], [5, 8, 14, 16], [1, 9, 12, 16], [1, 5, 8, 10], [0, 2, 4, 7], [1, 10, 13, 15], [5, 9, 11, 15], [2, 4, 11, 14], [3, 7, 12, 16], [4, 6, 14, 16], [0, 7, 8, 15], [0, 3, 9, 13], [0, 6, 12, 15], [1, 2, 8, 10], [6, 7, 11, 13], [2, 3, 9, 10]]
abbrev G_R4_17 : SimpleGraph (Fin 17) := ofLists 17 A_R4_17 (by decide +kernel) (by decide +kernel)
def S_R4_17 : Finset (Fin 17) := univ.filter fun v => v.val < 8
theorem chk_R4_17_0 : ∀ r < 88, 0 * 88 + r < 17 → ∀ v < 17, 0 * 88 + r ≠ v →
    2 + 2 * (Jl A_R4_17 8 (0 * 88 + r) ∩ Jl A_R4_17 8 v).card ≤ (Jl A_R4_17 8 (0 * 88 + r)).card + (Jl A_R4_17 8 v).card := by decide +kernel
theorem code_R4_17 : IsCode G_R4_17 kRED S_R4_17 :=
  code_of_lists kRED (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 88 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_R4_17_0])
theorem good_R4_17 : Good kRED 4 17 8 :=
  good_of kRED 4 G_R4_17 S_R4_17 8 2 0 (fun v => ⟨([0, 4, 5, 12, 5, 0, 13, 5, 11, 12, 4, 0, 0, 0, 2, 11, 2] : List ℕ).getD v.val 0 % 17,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 2, 2, 2, 1, 2, 2, 2, 2, 3, 1, 1, 1, 3, 2, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_R4_17 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `RED:IC`, `d = 4`, `n = 18` (detectors `0, …, 7`). -/
def A_R4_18 : List (List ℕ) := [[5, 12, 15, 17], [3, 11, 12, 14], [5, 10, 14, 15], [1, 6, 7, 16], [5, 9, 13, 17], [0, 2, 4, 16], [3, 8, 9, 11], [3, 8, 10, 13], [6, 7, 11, 14], [4, 6, 13, 15], [2, 7, 12, 16], [1, 6, 8, 17], [0, 1, 10, 15], [4, 7, 9, 14], [1, 2, 8, 13], [0, 2, 9, 12], [3, 5, 10, 17], [0, 4, 11, 16]]
abbrev G_R4_18 : SimpleGraph (Fin 18) := ofLists 18 A_R4_18 (by decide +kernel) (by decide +kernel)
def S_R4_18 : Finset (Fin 18) := univ.filter fun v => v.val < 8
theorem chk_R4_18_0 : ∀ r < 83, 0 * 83 + r < 18 → ∀ v < 18, 0 * 83 + r ≠ v →
    2 + 2 * (Jl A_R4_18 8 (0 * 83 + r) ∩ Jl A_R4_18 8 v).card ≤ (Jl A_R4_18 8 (0 * 83 + r)).card + (Jl A_R4_18 8 v).card := by decide +kernel
theorem code_R4_18 : IsCode G_R4_18 kRED S_R4_18 :=
  code_of_lists kRED (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 83 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_R4_18_0])
theorem good_R4_18 : Good kRED 4 18 8 :=
  good_of kRED 4 G_R4_18 S_R4_18 8 6 0 (fun v => ⟨([0, 12, 5, 16, 5, 0, 9, 10, 11, 15, 12, 17, 0, 4, 2, 0, 5, 0] : List ℕ).getD v.val 0 % 18,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 2, 3, 2, 1, 3, 3, 3, 2, 2, 2, 1, 3, 3, 1, 2, 1] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_R4_18 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `RED:IC`, `d = 4`, `n = 19` (detectors `0, …, 8`). -/
def A_R4_19 : List (List ℕ) := [[6, 9, 10, 11], [3, 14, 16, 17], [5, 7, 16, 18], [1, 5, 7, 11], [6, 13, 17, 18], [2, 3, 12, 15], [0, 4, 8, 15], [2, 3, 9, 13], [6, 10, 12, 14], [0, 7, 12, 14], [0, 8, 17, 18], [0, 3, 13, 14], [5, 8, 9, 15], [4, 7, 11, 16], [1, 8, 9, 11], [5, 6, 12, 17], [1, 2, 13, 18], [1, 4, 10, 15], [2, 4, 10, 16]]
abbrev G_R4_19 : SimpleGraph (Fin 19) := ofLists 19 A_R4_19 (by decide +kernel) (by decide +kernel)
def S_R4_19 : Finset (Fin 19) := univ.filter fun v => v.val < 9
theorem chk_R4_19_0 : ∀ r < 78, 0 * 78 + r < 19 → ∀ v < 19, 0 * 78 + r ≠ v →
    2 + 2 * (Jl A_R4_19 9 (0 * 78 + r) ∩ Jl A_R4_19 9 v).card ≤ (Jl A_R4_19 9 (0 * 78 + r)).card + (Jl A_R4_19 9 v).card := by decide +kernel
theorem code_R4_19 : IsCode G_R4_19 kRED S_R4_19 :=
  code_of_lists kRED (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 78 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_R4_19_0])
theorem good_R4_19 : Good kRED 4 19 9 :=
  good_of kRED 4 G_R4_19 S_R4_19 9 0 0 (fun v => ⟨([0, 17, 18, 11, 6, 15, 0, 3, 6, 14, 0, 0, 8, 11, 11, 6, 18, 10, 10] : List ℕ).getD v.val 0 % 19,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 3, 2, 2, 3, 1, 3, 2, 3, 1, 1, 3, 2, 2, 2, 3, 2, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_R4_19 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `RED:IC`, `d = 4`, `n = 20` (detectors `0, …, 8`). -/
def A_R4_20 : List (List ℕ) := [[6, 13, 17, 19], [6, 9, 16, 17], [4, 5, 8, 9], [6, 10, 13, 14], [2, 11, 12, 15], [2, 14, 15, 18], [0, 1, 3, 7], [6, 10, 12, 16], [2, 11, 18, 19], [1, 2, 14, 16], [3, 7, 17, 19], [4, 8, 13, 15], [4, 7, 16, 17], [0, 3, 11, 18], [3, 5, 9, 18], [4, 5, 11, 19], [1, 7, 9, 12], [0, 1, 10, 12], [5, 8, 13, 14], [0, 8, 10, 15]]
abbrev G_R4_20 : SimpleGraph (Fin 20) := ofLists 20 A_R4_20 (by decide +kernel) (by decide +kernel)
def S_R4_20 : Finset (Fin 20) := univ.filter fun v => v.val < 9
theorem chk_R4_20_0 : ∀ r < 75, 0 * 75 + r < 20 → ∀ v < 20, 0 * 75 + r ≠ v →
    2 + 2 * (Jl A_R4_20 9 (0 * 75 + r) ∩ Jl A_R4_20 9 v).card ≤ (Jl A_R4_20 9 (0 * 75 + r)).card + (Jl A_R4_20 9 v).card := by decide +kernel
theorem code_R4_20 : IsCode G_R4_20 kRED S_R4_20 :=
  code_of_lists kRED (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 75 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_R4_20_0])
theorem good_R4_20 : Good kRED 4 20 9 :=
  good_of kRED 4 G_R4_20 S_R4_20 9 1 0 (fun v => ⟨([0, 6, 8, 6, 11, 18, 0, 6, 19, 16, 17, 13, 17, 0, 3, 19, 1, 0, 13, 0] : List ℕ).getD v.val 0 % 20,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 3, 2, 3, 3, 1, 2, 2, 4, 2, 2, 2, 1, 3, 2, 3, 1, 2, 1] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_R4_20 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `RED:IC`, `d = 4`, `n = 21` (detectors `0, …, 9`). -/
def A_R4_21 : List (List ℕ) := [[3, 11, 12, 16], [3, 12, 15, 20], [9, 15, 17, 18], [0, 1, 8, 14], [8, 10, 17, 19], [7, 8, 10, 20], [9, 11, 13, 14], [5, 9, 13, 16], [3, 4, 5, 18], [2, 6, 7, 19], [4, 5, 11, 13], [0, 6, 10, 20], [0, 1, 17, 18], [6, 7, 10, 16], [3, 6, 15, 16], [1, 2, 14, 19], [0, 7, 13, 14], [2, 4, 12, 18], [2, 8, 12, 17], [4, 9, 15, 20], [1, 5, 11, 19]]
abbrev G_R4_21 : SimpleGraph (Fin 21) := ofLists 21 A_R4_21 (by decide +kernel) (by decide +kernel)
def S_R4_21 : Finset (Fin 21) := univ.filter fun v => v.val < 10
theorem chk_R4_21_0 : ∀ r < 71, 0 * 71 + r < 21 → ∀ v < 21, 0 * 71 + r ≠ v →
    2 + 2 * (Jl A_R4_21 10 (0 * 71 + r) ∩ Jl A_R4_21 10 v).card ≤ (Jl A_R4_21 10 (0 * 71 + r)).card + (Jl A_R4_21 10 v).card := by decide +kernel
theorem code_R4_21 : IsCode G_R4_21 kRED S_R4_21 :=
  code_of_lists kRED (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 71 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_R4_21_0])
theorem good_R4_21 : Good kRED 4 21 10 :=
  good_of kRED 4 G_R4_21 S_R4_21 10 4 0 (fun v => ⟨([0, 3, 17, 0, 8, 8, 11, 16, 3, 6, 11, 0, 0, 16, 3, 1, 0, 12, 12, 20, 11] : List ℕ).getD v.val 0 % 21,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 3, 1, 3, 3, 2, 2, 2, 3, 2, 1, 1, 2, 2, 3, 1, 2, 2, 3, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_R4_21 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `RED:IC`, `d = 4`, `n = 22` (detectors `0, …, 9`). -/
def A_R4_22 : List (List ℕ) := [[9, 11, 14, 20], [7, 10, 11, 18], [5, 16, 19, 20], [5, 10, 12, 17], [5, 12, 13, 16], [2, 3, 4, 21], [9, 14, 15, 18], [1, 8, 9, 15], [7, 13, 17, 21], [0, 6, 7, 19], [1, 3, 18, 19], [0, 1, 19, 20], [3, 4, 16, 21], [4, 8, 14, 17], [0, 6, 13, 15], [6, 7, 14, 18], [2, 4, 12, 20], [3, 8, 13, 21], [1, 6, 10, 15], [2, 9, 10, 11], [0, 2, 11, 16], [5, 8, 12, 17]]
abbrev G_R4_22 : SimpleGraph (Fin 22) := ofLists 22 A_R4_22 (by decide +kernel) (by decide +kernel)
def S_R4_22 : Finset (Fin 22) := univ.filter fun v => v.val < 10
theorem chk_R4_22_0 : ∀ r < 68, 0 * 68 + r < 22 → ∀ v < 22, 0 * 68 + r ≠ v →
    2 + 2 * (Jl A_R4_22 10 (0 * 68 + r) ∩ Jl A_R4_22 10 v).card ≤ (Jl A_R4_22 10 (0 * 68 + r)).card + (Jl A_R4_22 10 v).card := by decide +kernel
theorem code_R4_22 : IsCode G_R4_22 kRED S_R4_22 :=
  code_of_lists kRED (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 68 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_R4_22_0])
theorem good_R4_22 : Good kRED 4 22 10 :=
  good_of kRED 4 G_R4_22 S_R4_22 10 1 0 (fun v => ⟨([0, 11, 20, 10, 13, 2, 9, 9, 7, 0, 19, 0, 16, 14, 0, 14, 20, 13, 6, 9, 0, 8] : List ℕ).getD v.val 0 % 22,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 2, 4, 3, 3, 2, 2, 3, 1, 3, 1, 3, 2, 1, 2, 2, 3, 3, 2, 1, 4] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_R4_22 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `RED:IC`, `d = 4`, `n = 23` (detectors `0, …, 10`). -/
def A_R4_23 : List (List ℕ) := [[3, 12, 16, 20], [3, 17, 21, 22], [4, 6, 8, 18], [0, 1, 5, 11], [2, 10, 15, 20], [3, 14, 19, 21], [2, 10, 12, 13], [8, 13, 15, 18], [2, 7, 9, 22], [8, 11, 14, 17], [4, 6, 16, 19], [3, 9, 13, 22], [0, 6, 15, 21], [6, 7, 11, 19], [5, 9, 16, 18], [4, 7, 12, 22], [0, 10, 14, 21], [1, 9, 18, 20], [2, 7, 14, 17], [5, 10, 13, 20], [0, 4, 17, 19], [1, 5, 12, 16], [1, 8, 11, 15]]
abbrev G_R4_23 : SimpleGraph (Fin 23) := ofLists 23 A_R4_23 (by decide +kernel) (by decide +kernel)
def S_R4_23 : Finset (Fin 23) := univ.filter fun v => v.val < 11
theorem chk_R4_23_0 : ∀ r < 65, 0 * 65 + r < 23 → ∀ v < 23, 0 * 65 + r ≠ v →
    2 + 2 * (Jl A_R4_23 11 (0 * 65 + r) ∩ Jl A_R4_23 11 v).card ≤ (Jl A_R4_23 11 (0 * 65 + r)).card + (Jl A_R4_23 11 v).card := by decide +kernel
theorem code_R4_23 : IsCode G_R4_23 kRED S_R4_23 :=
  code_of_lists kRED (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 65 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_R4_23_0])
theorem good_R4_23 : Good kRED 4 23 11 :=
  good_of kRED 4 G_R4_23 S_R4_23 11 3 0 (fun v => ⟨([0, 3, 6, 0, 20, 3, 12, 15, 22, 14, 16, 22, 0, 6, 16, 12, 0, 20, 14, 20, 0, 12, 1] : List ℕ).getD v.val 0 % 23,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 3, 1, 2, 2, 2, 3, 4, 3, 2, 4, 1, 3, 2, 2, 1, 2, 3, 2, 1, 2, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_R4_23 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `RED:IC`, `d = 4`, `n = 24` (detectors `0, …, 10`). -/
def A_R4_24 : List (List ℕ) := [[10, 13, 14, 15], [9, 17, 20, 21], [10, 16, 20, 23], [4, 13, 18, 21], [3, 5, 6, 9], [4, 11, 17, 19], [4, 12, 15, 23], [9, 16, 18, 19], [10, 12, 14, 22], [1, 4, 7, 22], [0, 2, 8, 11], [5, 10, 15, 16], [6, 8, 15, 20], [0, 3, 22, 23], [0, 8, 17, 19], [0, 6, 11, 12], [2, 7, 11, 18], [1, 5, 14, 19], [3, 7, 16, 20], [5, 7, 14, 17], [1, 2, 12, 18], [1, 3, 22, 23], [8, 9, 13, 21], [2, 6, 13, 21]]
abbrev G_R4_24 : SimpleGraph (Fin 24) := ofLists 24 A_R4_24 (by decide +kernel) (by decide +kernel)
def S_R4_24 : Finset (Fin 24) := univ.filter fun v => v.val < 11
theorem chk_R4_24_0 : ∀ r < 62, 0 * 62 + r < 24 → ∀ v < 24, 0 * 62 + r ≠ v →
    2 + 2 * (Jl A_R4_24 11 (0 * 62 + r) ∩ Jl A_R4_24 11 v).card ≤ (Jl A_R4_24 11 (0 * 62 + r)).card + (Jl A_R4_24 11 v).card := by decide +kernel
theorem code_R4_24 : IsCode G_R4_24 kRED S_R4_24 :=
  code_of_lists kRED (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 62 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_R4_24_0])
theorem good_R4_24 : Good kRED 4 24 11 :=
  good_of kRED 4 G_R4_24 S_R4_24 11 5 0 (fun v => ⟨([0, 17, 10, 13, 3, 17, 15, 19, 10, 22, 0, 10, 15, 0, 0, 0, 2, 14, 3, 14, 2, 3, 13, 13] : List ℕ).getD v.val 0 % 24,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 2, 2, 3, 3, 2, 3, 2, 3, 1, 2, 2, 1, 1, 1, 3, 2, 3, 2, 3, 3, 2, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_R4_24 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `RED:IC`, `d = 4`, `n = 25` (detectors `0, …, 11`). -/
def A_R4_25 : List (List ℕ) := [[4, 11, 20, 24], [4, 11, 12, 22], [5, 6, 7, 9], [10, 14, 22, 23], [0, 1, 19, 23], [2, 17, 20, 21], [2, 17, 18, 19], [2, 13, 14, 18], [10, 13, 15, 16], [2, 10, 12, 15], [3, 8, 9, 24], [0, 1, 16, 21], [1, 9, 20, 23], [7, 8, 14, 16], [3, 7, 13, 19], [8, 9, 16, 22], [8, 11, 13, 15], [5, 6, 18, 20], [6, 7, 17, 22], [4, 6, 14, 21], [0, 5, 12, 17], [5, 11, 19, 24], [1, 3, 15, 18], [3, 4, 12, 24], [0, 10, 21, 23]]
abbrev G_R4_25 : SimpleGraph (Fin 25) := ofLists 25 A_R4_25 (by decide +kernel) (by decide +kernel)
def S_R4_25 : Finset (Fin 25) := univ.filter fun v => v.val < 12
theorem chk_R4_25_0 : ∀ r < 60, 0 * 60 + r < 25 → ∀ v < 25, 0 * 60 + r ≠ v →
    2 + 2 * (Jl A_R4_25 12 (0 * 60 + r) ∩ Jl A_R4_25 12 v).card ≤ (Jl A_R4_25 12 (0 * 60 + r)).card + (Jl A_R4_25 12 v).card := by decide +kernel
theorem code_R4_25 : IsCode G_R4_25 kRED S_R4_25 :=
  code_of_lists kRED (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 60 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_R4_25_0])
theorem good_R4_25 : Good kRED 4 25 12 :=
  good_of kRED 4 G_R4_25 S_R4_25 12 1 0 (fun v => ⟨([0, 4, 5, 23, 0, 20, 19, 14, 16, 12, 24, 0, 20, 16, 19, 16, 11, 20, 17, 4, 0, 11, 1, 4, 0] : List ℕ).getD v.val 0 % 25,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 3, 3, 1, 2, 3, 4, 3, 3, 2, 1, 2, 3, 3, 3, 2, 2, 3, 2, 1, 2, 3, 2, 1] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_R4_25 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `RED:IC`, `d = 4`, `n = 26` (detectors `0, …, 11`). -/
def A_R4_26 : List (List ℕ) := [[11, 12, 16, 18], [2, 4, 6, 16], [1, 3, 10, 13], [2, 5, 8, 17], [1, 14, 17, 20], [3, 12, 22, 25], [1, 19, 20, 23], [11, 13, 15, 19], [3, 21, 23, 24], [11, 15, 21, 22], [2, 18, 24, 25], [0, 7, 9, 14], [0, 5, 16, 19], [2, 7, 17, 25], [4, 11, 23, 24], [7, 9, 22, 23], [0, 1, 12, 22], [3, 4, 13, 20], [0, 10, 19, 24], [6, 7, 12, 18], [4, 6, 17, 21], [8, 9, 20, 25], [5, 9, 15, 16], [6, 8, 14, 15], [8, 10, 14, 18], [5, 10, 13, 21]]
abbrev G_R4_26 : SimpleGraph (Fin 26) := ofLists 26 A_R4_26 (by decide +kernel) (by decide +kernel)
def S_R4_26 : Finset (Fin 26) := univ.filter fun v => v.val < 12
theorem chk_R4_26_0 : ∀ r < 57, 0 * 57 + r < 26 → ∀ v < 26, 0 * 57 + r ≠ v →
    2 + 2 * (Jl A_R4_26 12 (0 * 57 + r) ∩ Jl A_R4_26 12 v).card ≤ (Jl A_R4_26 12 (0 * 57 + r)).card + (Jl A_R4_26 12 v).card := by decide +kernel
theorem code_R4_26 : IsCode G_R4_26 kRED S_R4_26 :=
  code_of_lists kRED (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 57 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_R4_26_0])
theorem good_R4_26 : Good kRED 4 26 12 :=
  good_of kRED 4 G_R4_26 S_R4_26 12 0 0 (fun v => ⟨([0, 16, 1, 2, 14, 12, 1, 11, 24, 11, 18, 0, 16, 7, 11, 7, 0, 13, 0, 18, 21, 9, 16, 14, 18, 10] : List ℕ).getD v.val 0 % 26,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 3, 4, 3, 3, 3, 2, 3, 2, 2, 1, 2, 3, 2, 3, 1, 4, 1, 2, 4, 3, 2, 3, 2, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_R4_26 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `RED:IC`, `d = 4`, `n = 27` (detectors `0, …, 11`). -/
def A_R4_27 : List (List ℕ) := [[3, 12, 19, 20], [7, 8, 9, 20], [4, 5, 6, 13], [0, 10, 11, 16], [2, 15, 19, 26], [2, 14, 16, 21], [2, 14, 23, 24], [1, 12, 22, 24], [1, 17, 18, 26], [1, 13, 17, 25], [3, 21, 22, 23], [3, 15, 18, 25], [0, 7, 19, 21], [2, 9, 15, 26], [5, 6, 17, 20], [4, 11, 13, 18], [3, 5, 18, 25], [8, 9, 14, 26], [8, 11, 15, 16], [0, 4, 12, 22], [0, 1, 14, 23], [5, 10, 12, 24], [7, 10, 19, 25], [6, 10, 20, 24], [6, 7, 21, 23], [9, 11, 16, 22], [4, 8, 13, 17]]
abbrev G_R4_27 : SimpleGraph (Fin 27) := ofLists 27 A_R4_27 (by decide +kernel) (by decide +kernel)
def S_R4_27 : Finset (Fin 27) := univ.filter fun v => v.val < 12
theorem chk_R4_27_0 : ∀ r < 55, 0 * 55 + r < 27 → ∀ v < 27, 0 * 55 + r ≠ v →
    2 + 2 * (Jl A_R4_27 12 (0 * 55 + r) ∩ Jl A_R4_27 12 v).card ≤ (Jl A_R4_27 12 (0 * 55 + r)).card + (Jl A_R4_27 12 v).card := by decide +kernel
theorem code_R4_27 : IsCode G_R4_27 kRED S_R4_27 :=
  code_of_lists kRED (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 55 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_R4_27_0])
theorem good_R4_27 : Good kRED 4 27 12 :=
  good_of kRED 4 G_R4_27 S_R4_27 12 0 0 (fun v => ⟨([0, 20, 4, 0, 19, 16, 14, 12, 1, 1, 3, 3, 19, 15, 20, 11, 3, 14, 11, 0, 0, 10, 19, 20, 23, 11, 4] : List ℕ).getD v.val 0 % 27,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 3, 1, 2, 3, 3, 3, 3, 3, 2, 2, 2, 4, 2, 3, 2, 3, 3, 1, 1, 3, 2, 2, 3, 3, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_R4_27 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `RED:IC`, `d = 4`, `n = 28` (detectors `0, …, 12`). -/
def A_R4_28 : List (List ℕ) := [[10, 14, 18, 27], [2, 16, 23, 24], [1, 5, 7, 17], [10, 15, 19, 25], [6, 14, 20, 23], [2, 14, 21, 26], [4, 9, 11, 13], [2, 18, 20, 22], [10, 13, 21, 25], [6, 15, 22, 24], [0, 3, 8, 12], [6, 17, 19, 23], [10, 16, 26, 27], [6, 8, 21, 22], [0, 4, 5, 26], [3, 9, 19, 25], [1, 12, 23, 27], [2, 11, 20, 22], [0, 7, 21, 25], [3, 11, 15, 26], [4, 7, 17, 24], [5, 8, 13, 18], [7, 9, 13, 17], [1, 4, 11, 16], [1, 9, 20, 27], [3, 8, 15, 18], [5, 12, 14, 19], [0, 12, 16, 24]]
abbrev G_R4_28 : SimpleGraph (Fin 28) := ofLists 28 A_R4_28 (by decide +kernel) (by decide +kernel)
def S_R4_28 : Finset (Fin 28) := univ.filter fun v => v.val < 13
theorem chk_R4_28_0 : ∀ r < 53, 0 * 53 + r < 28 → ∀ v < 28, 0 * 53 + r ≠ v →
    2 + 2 * (Jl A_R4_28 13 (0 * 53 + r) ∩ Jl A_R4_28 13 v).card ≤ (Jl A_R4_28 13 (0 * 53 + r)).card + (Jl A_R4_28 13 v).card := by decide +kernel
theorem code_R4_28 : IsCode G_R4_28 kRED S_R4_28 :=
  code_of_lists kRED (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 53 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_R4_28_0])
theorem good_R4_28 : Good kRED 4 28 13 :=
  good_of kRED 4 G_R4_28 S_R4_28 13 6 0 (fun v => ⟨([0, 16, 5, 10, 14, 14, 4, 18, 10, 24, 0, 19, 10, 8, 0, 3, 27, 20, 0, 3, 4, 18, 7, 4, 27, 18, 14, 0] : List ℕ).getD v.val 0 % 28,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 3, 2, 2, 2, 3, 2, 2, 3, 1, 4, 2, 3, 1, 3, 2, 4, 1, 3, 3, 2, 3, 3, 2, 2, 2, 1] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_R4_28 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 4`, `n = 11` (detectors `0, …, 6`). -/
def A_D4_11 : List (List ℕ) := [[4, 8, 9, 10], [5, 7, 8, 10], [6, 7, 8, 9], [4, 5, 7, 10], [0, 3, 6, 7], [1, 3, 6, 9], [2, 4, 5, 8], [1, 2, 3, 4], [0, 1, 2, 6], [0, 2, 5, 10], [0, 1, 3, 9]]
abbrev G_D4_11 : SimpleGraph (Fin 11) := ofLists 11 A_D4_11 (by decide +kernel) (by decide +kernel)
def S_D4_11 : Finset (Fin 11) := univ.filter fun v => v.val < 7
theorem chk_D4_11_0 : ∀ r < 136, 0 * 136 + r < 11 → ∀ v < 11, 0 * 136 + r ≠ v →
    (Jl A_D4_11 7 (0 * 136 + r) ∩ Jl A_D4_11 7 v).card + 2 ≤ (Jl A_D4_11 7 (0 * 136 + r)).card ∨ (Jl A_D4_11 7 (0 * 136 + r) ∩ Jl A_D4_11 7 v).card + 2 ≤ (Jl A_D4_11 7 v).card := by decide +kernel
theorem code_D4_11 : IsCode G_D4_11 kDET S_D4_11 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 136 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D4_11_0])
theorem good_D4_11 : Good kDET 4 11 7 :=
  good_of kDET 4 G_D4_11 S_D4_11 7 1 0 (fun v => ⟨([0, 8, 8, 4, 0, 9, 4, 4, 0, 0, 0] : List ℕ).getD v.val 0 % 11,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 2, 2, 1, 2, 2, 2, 1, 1, 1] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D4_11 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 4`, `n = 12` (detectors `0, …, 7`). -/
def A_D4_12 : List (List ℕ) := [[1, 2, 4, 11], [0, 6, 7, 9], [0, 3, 6, 10], [2, 5, 7, 8], [0, 7, 8, 10], [3, 9, 10, 11], [1, 2, 8, 11], [1, 3, 4, 9], [3, 4, 6, 10], [1, 5, 7, 11], [2, 4, 5, 8], [0, 5, 6, 9]]
abbrev G_D4_12 : SimpleGraph (Fin 12) := ofLists 12 A_D4_12 (by decide +kernel) (by decide +kernel)
def S_D4_12 : Finset (Fin 12) := univ.filter fun v => v.val < 8
theorem chk_D4_12_0 : ∀ r < 125, 0 * 125 + r < 12 → ∀ v < 12, 0 * 125 + r ≠ v →
    (Jl A_D4_12 8 (0 * 125 + r) ∩ Jl A_D4_12 8 v).card + 2 ≤ (Jl A_D4_12 8 (0 * 125 + r)).card ∨ (Jl A_D4_12 8 (0 * 125 + r) ∩ Jl A_D4_12 8 v).card + 2 ≤ (Jl A_D4_12 8 v).card := by decide +kernel
theorem code_D4_12 : IsCode G_D4_12 kDET S_D4_12 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 125 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D4_12_0])
theorem good_D4_12 : Good kDET 4 12 8 :=
  good_of kDET 4 G_D4_12 S_D4_12 8 3 0 (fun v => ⟨([0, 0, 0, 2, 0, 11, 1, 1, 4, 1, 2, 0] : List ℕ).getD v.val 0 % 12,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 1, 1, 2, 1, 2, 2, 2, 2, 2, 2, 1] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D4_12 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 4`, `n = 13` (detectors `0, …, 7`). -/
def A_D4_13 : List (List ℕ) := [[4, 6, 11, 12], [4, 5, 7, 10], [3, 4, 9, 12], [2, 6, 7, 11], [0, 1, 2, 10], [1, 6, 9, 12], [0, 3, 5, 8], [1, 3, 8, 12], [6, 7, 9, 10], [2, 5, 8, 11], [1, 4, 8, 11], [0, 3, 9, 10], [0, 2, 5, 7]]
abbrev G_D4_13 : SimpleGraph (Fin 13) := ofLists 13 A_D4_13 (by decide +kernel) (by decide +kernel)
def S_D4_13 : Finset (Fin 13) := univ.filter fun v => v.val < 8
theorem chk_D4_13_0 : ∀ r < 115, 0 * 115 + r < 13 → ∀ v < 13, 0 * 115 + r ≠ v →
    (Jl A_D4_13 8 (0 * 115 + r) ∩ Jl A_D4_13 8 v).card + 2 ≤ (Jl A_D4_13 8 (0 * 115 + r)).card ∨ (Jl A_D4_13 8 (0 * 115 + r) ∩ Jl A_D4_13 8 v).card + 2 ≤ (Jl A_D4_13 8 v).card := by decide +kernel
theorem code_D4_13 : IsCode G_D4_13 kDET S_D4_13 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 115 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D4_13_0])
theorem good_D4_13 : Good kDET 4 13 8 :=
  good_of kDET 4 G_D4_13 S_D4_13 12 0 0 (fun v => ⟨([0, 4, 4, 6, 0, 6, 0, 1, 6, 11, 4, 0, 2] : List ℕ).getD v.val 0 % 13,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 2, 2, 1, 2, 1, 3, 2, 2, 2, 1, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D4_13 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 4`, `n = 14` (detectors `0, …, 8`). -/
def A_D4_14 : List (List ℕ) := [[1, 2, 8, 11], [0, 5, 6, 11], [0, 7, 9, 13], [4, 5, 7, 13], [3, 6, 9, 12], [1, 3, 9, 10], [1, 4, 8, 9], [2, 3, 8, 12], [0, 6, 7, 10], [2, 4, 5, 6], [5, 8, 12, 13], [0, 1, 12, 13], [4, 7, 10, 11], [2, 3, 10, 11]]
abbrev G_D4_14 : SimpleGraph (Fin 14) := ofLists 14 A_D4_14 (by decide +kernel) (by decide +kernel)
def S_D4_14 : Finset (Fin 14) := univ.filter fun v => v.val < 9
theorem chk_D4_14_0 : ∀ r < 107, 0 * 107 + r < 14 → ∀ v < 14, 0 * 107 + r ≠ v →
    (Jl A_D4_14 9 (0 * 107 + r) ∩ Jl A_D4_14 9 v).card + 2 ≤ (Jl A_D4_14 9 (0 * 107 + r)).card ∨ (Jl A_D4_14 9 (0 * 107 + r) ∩ Jl A_D4_14 9 v).card + 2 ≤ (Jl A_D4_14 9 v).card := by decide +kernel
theorem code_D4_14 : IsCode G_D4_14 kDET S_D4_14 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 107 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D4_14_0])
theorem good_D4_14 : Good kDET 4 14 9 :=
  good_of kDET 4 G_D4_14 S_D4_14 9 2 0 (fun v => ⟨([0, 0, 0, 5, 6, 1, 1, 2, 0, 5, 8, 0, 11, 2] : List ℕ).getD v.val 0 % 14,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 1, 1, 3, 3, 2, 2, 2, 1, 3, 2, 1, 2, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D4_14 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 4`, `n = 15` (detectors `0, …, 8`). -/
def A_D4_15 : List (List ℕ) := [[3, 8, 11, 14], [2, 3, 6, 10], [1, 12, 13, 14], [0, 1, 5, 9], [6, 9, 11, 12], [3, 10, 11, 13], [1, 4, 8, 13], [8, 9, 10, 14], [0, 6, 7, 12], [3, 4, 7, 11], [1, 5, 7, 13], [0, 4, 5, 9], [2, 4, 8, 14], [2, 5, 6, 10], [0, 2, 7, 12]]
abbrev G_D4_15 : SimpleGraph (Fin 15) := ofLists 15 A_D4_15 (by decide +kernel) (by decide +kernel)
def S_D4_15 : Finset (Fin 15) := univ.filter fun v => v.val < 9
theorem chk_D4_15_0 : ∀ r < 100, 0 * 100 + r < 15 → ∀ v < 15, 0 * 100 + r ≠ v →
    (Jl A_D4_15 9 (0 * 100 + r) ∩ Jl A_D4_15 9 v).card + 2 ≤ (Jl A_D4_15 9 (0 * 100 + r)).card ∨ (Jl A_D4_15 9 (0 * 100 + r) ∩ Jl A_D4_15 9 v).card + 2 ≤ (Jl A_D4_15 9 v).card := by decide +kernel
theorem code_D4_15 : IsCode G_D4_15 kDET S_D4_15 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 100 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D4_15_0])
theorem good_D4_15 : Good kDET 4 15 9 :=
  good_of kDET 4 G_D4_15 S_D4_15 9 3 0 (fun v => ⟨([0, 3, 14, 0, 11, 3, 8, 8, 0, 11, 1, 0, 8, 5, 0] : List ℕ).getD v.val 0 % 15,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 2, 1, 2, 2, 2, 2, 1, 2, 3, 1, 2, 3, 1] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D4_15 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 4`, `n = 16` (detectors `0, …, 9`). -/
def A_D4_16 : List (List ℕ) := [[1, 2, 9, 15], [0, 3, 6, 15], [0, 4, 5, 10], [1, 4, 12, 14], [2, 3, 8, 11], [2, 9, 13, 14], [1, 7, 8, 12], [6, 9, 13, 14], [4, 6, 10, 14], [0, 5, 7, 11], [2, 8, 11, 15], [4, 9, 10, 12], [3, 6, 11, 13], [5, 7, 12, 15], [3, 5, 7, 8], [0, 1, 10, 13]]
abbrev G_D4_16 : SimpleGraph (Fin 16) := ofLists 16 A_D4_16 (by decide +kernel) (by decide +kernel)
def S_D4_16 : Finset (Fin 16) := univ.filter fun v => v.val < 10
theorem chk_D4_16_0 : ∀ r < 93, 0 * 93 + r < 16 → ∀ v < 16, 0 * 93 + r ≠ v →
    (Jl A_D4_16 10 (0 * 93 + r) ∩ Jl A_D4_16 10 v).card + 2 ≤ (Jl A_D4_16 10 (0 * 93 + r)).card ∨ (Jl A_D4_16 10 (0 * 93 + r) ∩ Jl A_D4_16 10 v).card + 2 ≤ (Jl A_D4_16 10 v).card := by decide +kernel
theorem code_D4_16 : IsCode G_D4_16 kDET S_D4_16 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 93 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D4_16_0])
theorem good_D4_16 : Good kDET 4 16 10 :=
  good_of kDET 4 G_D4_16 S_D4_16 14 3 0 (fun v => ⟨([0, 0, 0, 1, 2, 2, 1, 9, 6, 0, 2, 9, 3, 15, 5, 0] : List ℕ).getD v.val 0 % 16,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 1, 1, 2, 2, 2, 2, 2, 3, 1, 2, 2, 3, 2, 3, 1] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D4_16 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 4`, `n = 17` (detectors `0, …, 9`). -/
def A_D4_17 : List (List ℕ) := [[1, 2, 9, 16], [0, 5, 8, 13], [0, 4, 7, 14], [6, 11, 13, 14], [2, 6, 10, 11], [1, 12, 14, 16], [3, 4, 8, 12], [2, 11, 15, 16], [1, 6, 10, 15], [0, 12, 13, 15], [4, 8, 11, 12], [3, 4, 7, 10], [5, 6, 9, 10], [1, 3, 9, 16], [2, 3, 5, 15], [7, 8, 9, 14], [0, 5, 7, 13]]
abbrev G_D4_17 : SimpleGraph (Fin 17) := ofLists 17 A_D4_17 (by decide +kernel) (by decide +kernel)
def S_D4_17 : Finset (Fin 17) := univ.filter fun v => v.val < 10
theorem chk_D4_17_0 : ∀ r < 88, 0 * 88 + r < 17 → ∀ v < 17, 0 * 88 + r ≠ v →
    (Jl A_D4_17 10 (0 * 88 + r) ∩ Jl A_D4_17 10 v).card + 2 ≤ (Jl A_D4_17 10 (0 * 88 + r)).card ∨ (Jl A_D4_17 10 (0 * 88 + r) ∩ Jl A_D4_17 10 v).card + 2 ≤ (Jl A_D4_17 10 v).card := by decide +kernel
theorem code_D4_17 : IsCode G_D4_17 kDET S_D4_17 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 88 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D4_17_0])
theorem good_D4_17 : Good kDET 4 17 10 :=
  good_of kDET 4 G_D4_17 S_D4_17 11 3 0 (fun v => ⟨([0, 0, 0, 13, 2, 1, 8, 2, 1, 0, 8, 4, 9, 1, 2, 9, 0] : List ℕ).getD v.val 0 % 17,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 1, 1, 3, 2, 2, 3, 2, 2, 1, 3, 3, 2, 2, 2, 2, 1] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D4_17 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 4`, `n = 18` (detectors `0, …, 10`). -/
def A_D4_18 : List (List ℕ) := [[1, 6, 12, 16], [0, 2, 4, 15], [1, 10, 13, 17], [10, 11, 14, 16], [1, 9, 12, 14], [6, 9, 14, 17], [0, 5, 7, 13], [6, 10, 11, 15], [9, 10, 16, 17], [4, 5, 8, 11], [2, 3, 7, 8], [3, 7, 9, 13], [0, 4, 14, 17], [2, 6, 11, 15], [3, 4, 5, 12], [1, 7, 13, 16], [0, 3, 8, 15], [2, 5, 8, 12]]
abbrev G_D4_18 : SimpleGraph (Fin 18) := ofLists 18 A_D4_18 (by decide +kernel) (by decide +kernel)
def S_D4_18 : Finset (Fin 18) := univ.filter fun v => v.val < 11
theorem chk_D4_18_0 : ∀ r < 83, 0 * 83 + r < 18 → ∀ v < 18, 0 * 83 + r ≠ v →
    (Jl A_D4_18 11 (0 * 83 + r) ∩ Jl A_D4_18 11 v).card + 2 ≤ (Jl A_D4_18 11 (0 * 83 + r)).card ∨ (Jl A_D4_18 11 (0 * 83 + r) ∩ Jl A_D4_18 11 v).card + 2 ≤ (Jl A_D4_18 11 v).card := by decide +kernel
theorem code_D4_18 : IsCode G_D4_18 kDET S_D4_18 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 83 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D4_18_0])
theorem good_D4_18 : Good kDET 4 18 11 :=
  good_of kDET 4 G_D4_18 S_D4_18 11 3 0 (fun v => ⟨([0, 0, 1, 16, 1, 6, 0, 6, 16, 4, 2, 7, 0, 6, 12, 1, 0, 12] : List ℕ).getD v.val 0 % 18,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 1, 2, 2, 2, 2, 1, 2, 2, 3, 3, 3, 1, 2, 2, 2, 1, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D4_18 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 4`, `n = 19` (detectors `0, …, 11`). -/
def A_D4_19 : List (List ℕ) := [[3, 5, 10, 13], [2, 10, 16, 18], [1, 6, 11, 13], [0, 4, 14, 16], [3, 8, 11, 17], [0, 8, 12, 18], [2, 15, 16, 17], [8, 11, 12, 15], [4, 5, 7, 14], [10, 13, 15, 18], [0, 1, 9, 17], [2, 4, 7, 13], [5, 7, 14, 18], [0, 2, 9, 11], [3, 8, 12, 16], [6, 7, 9, 17], [1, 3, 6, 14], [4, 6, 10, 15], [1, 5, 9, 12]]
abbrev G_D4_19 : SimpleGraph (Fin 19) := ofLists 19 A_D4_19 (by decide +kernel) (by decide +kernel)
def S_D4_19 : Finset (Fin 19) := univ.filter fun v => v.val < 12
theorem chk_D4_19_0 : ∀ r < 78, 0 * 78 + r < 19 → ∀ v < 19, 0 * 78 + r ≠ v →
    (Jl A_D4_19 12 (0 * 78 + r) ∩ Jl A_D4_19 12 v).card + 2 ≤ (Jl A_D4_19 12 (0 * 78 + r)).card ∨ (Jl A_D4_19 12 (0 * 78 + r) ∩ Jl A_D4_19 12 v).card + 2 ≤ (Jl A_D4_19 12 v).card := by decide +kernel
theorem code_D4_19 : IsCode G_D4_19 kDET S_D4_19 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 78 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D4_19_0])
theorem good_D4_19 : Good kDET 4 19 12 :=
  good_of kDET 4 G_D4_19 S_D4_19 13 0 0 (fun v => ⟨([0, 10, 1, 0, 3, 0, 16, 8, 5, 10, 0, 4, 5, 9, 3, 9, 3, 10, 5] : List ℕ).getD v.val 0 % 19,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 3, 1, 2, 1, 3, 3, 2, 2, 1, 3, 2, 3, 2, 3, 2, 2, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D4_19 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 4`, `n = 20` (detectors `0, …, 11`). -/
def A_D4_20 : List (List ℕ) := [[5, 14, 16, 18], [4, 9, 15, 18], [4, 8, 16, 19], [9, 17, 18, 19], [1, 2, 10, 14], [0, 10, 11, 17], [8, 9, 12, 15], [11, 12, 14, 17], [2, 6, 11, 13], [1, 3, 6, 16], [4, 5, 12, 13], [5, 7, 8, 19], [6, 7, 10, 19], [8, 10, 14, 16], [0, 4, 7, 13], [1, 6, 17, 18], [0, 2, 9, 13], [3, 5, 7, 15], [0, 1, 3, 15], [2, 3, 11, 12]]
abbrev G_D4_20 : SimpleGraph (Fin 20) := ofLists 20 A_D4_20 (by decide +kernel) (by decide +kernel)
def S_D4_20 : Finset (Fin 20) := univ.filter fun v => v.val < 12
theorem chk_D4_20_0 : ∀ r < 75, 0 * 75 + r < 20 → ∀ v < 20, 0 * 75 + r ≠ v →
    (Jl A_D4_20 12 (0 * 75 + r) ∩ Jl A_D4_20 12 v).card + 2 ≤ (Jl A_D4_20 12 (0 * 75 + r)).card ∨ (Jl A_D4_20 12 (0 * 75 + r) ∩ Jl A_D4_20 12 v).card + 2 ≤ (Jl A_D4_20 12 v).card := by decide +kernel
theorem code_D4_20 : IsCode G_D4_20 kDET S_D4_20 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 75 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D4_20_0])
theorem good_D4_20 : Good kDET 4 20 12 :=
  good_of kDET 4 G_D4_20 S_D4_20 12 6 0 (fun v => ⟨([0, 18, 16, 18, 14, 0, 9, 14, 11, 16, 5, 5, 10, 14, 0, 18, 0, 5, 0, 11] : List ℕ).getD v.val 0 % 20,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 2, 2, 2, 1, 3, 2, 3, 2, 2, 2, 3, 2, 1, 2, 1, 2, 1, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D4_20 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 4`, `n = 21` (detectors `0, …, 12`). -/
def A_D4_21 : List (List ℕ) := [[2, 10, 15, 19], [8, 12, 16, 19], [0, 6, 9, 18], [8, 14, 16, 20], [5, 9, 10, 20], [4, 12, 13, 14], [2, 13, 19, 20], [11, 12, 16, 17], [1, 3, 11, 18], [2, 4, 14, 17], [0, 4, 11, 13], [7, 8, 10, 18], [1, 5, 7, 15], [5, 6, 10, 17], [3, 5, 9, 17], [0, 12, 18, 19], [1, 3, 7, 20], [7, 9, 13, 14], [2, 8, 11, 15], [0, 1, 6, 15], [3, 4, 6, 16]]
abbrev G_D4_21 : SimpleGraph (Fin 21) := ofLists 21 A_D4_21 (by decide +kernel) (by decide +kernel)
def S_D4_21 : Finset (Fin 21) := univ.filter fun v => v.val < 13
theorem chk_D4_21_0 : ∀ r < 71, 0 * 71 + r < 21 → ∀ v < 21, 0 * 71 + r ≠ v →
    (Jl A_D4_21 13 (0 * 71 + r) ∩ Jl A_D4_21 13 v).card + 2 ≤ (Jl A_D4_21 13 (0 * 71 + r)).card ∨ (Jl A_D4_21 13 (0 * 71 + r) ∩ Jl A_D4_21 13 v).card + 2 ≤ (Jl A_D4_21 13 v).card := by decide +kernel
theorem code_D4_21 : IsCode G_D4_21 kDET S_D4_21 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 71 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D4_21_0])
theorem good_D4_21 : Good kDET 4 21 13 :=
  good_of kDET 4 G_D4_21 S_D4_21 13 5 0 (fun v => ⟨([0, 19, 0, 20, 10, 4, 2, 11, 18, 2, 0, 10, 15, 10, 9, 0, 1, 9, 2, 0, 6] : List ℕ).getD v.val 0 % 21,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 1, 4, 2, 3, 2, 3, 3, 2, 1, 2, 2, 2, 3, 1, 3, 3, 2, 1, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D4_21 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 4`, `n = 22` (detectors `0, …, 12`). -/
def A_D4_22 : List (List ℕ) := [[6, 8, 15, 20], [11, 12, 14, 19], [6, 13, 16, 20], [4, 8, 9, 19], [3, 11, 14, 16], [12, 13, 18, 19], [0, 2, 10, 18], [8, 11, 15, 21], [0, 3, 7, 16], [3, 18, 20, 21], [6, 12, 13, 17], [1, 4, 7, 17], [1, 5, 10, 21], [2, 5, 10, 14], [1, 4, 13, 17], [0, 7, 16, 17], [2, 4, 8, 15], [10, 11, 14, 15], [5, 6, 9, 19], [1, 3, 5, 18], [0, 2, 9, 21], [7, 9, 12, 20]]
abbrev G_D4_22 : SimpleGraph (Fin 22) := ofLists 22 A_D4_22 (by decide +kernel) (by decide +kernel)
def S_D4_22 : Finset (Fin 22) := univ.filter fun v => v.val < 13
theorem chk_D4_22_0 : ∀ r < 68, 0 * 68 + r < 22 → ∀ v < 22, 0 * 68 + r ≠ v →
    (Jl A_D4_22 13 (0 * 68 + r) ∩ Jl A_D4_22 13 v).card + 2 ≤ (Jl A_D4_22 13 (0 * 68 + r)).card ∨ (Jl A_D4_22 13 (0 * 68 + r) ∩ Jl A_D4_22 13 v).card + 2 ≤ (Jl A_D4_22 13 v).card := by decide +kernel
theorem code_D4_22 : IsCode G_D4_22 kDET S_D4_22 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 68 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D4_22_0])
theorem good_D4_22 : Good kDET 4 22 13 :=
  good_of kDET 4 G_D4_22 S_D4_22 13 2 0 (fun v => ⟨([0, 12, 6, 8, 3, 18, 0, 8, 0, 20, 6, 7, 10, 10, 17, 0, 8, 15, 6, 18, 0, 20] : List ℕ).getD v.val 0 % 22,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 4, 2, 2, 3, 3, 1, 2, 1, 2, 2, 3, 3, 3, 3, 1, 2, 2, 2, 3, 1, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D4_22 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 4`, `n = 23` (detectors `0, …, 13`). -/
def A_D4_23 : List (List ℕ) := [[3, 7, 14, 17], [3, 5, 14, 15], [6, 10, 12, 18], [0, 1, 8, 19], [9, 11, 13, 17], [1, 7, 10, 22], [2, 11, 16, 21], [0, 5, 9, 20], [3, 11, 12, 19], [4, 7, 18, 21], [2, 5, 14, 16], [4, 6, 8, 15], [2, 8, 13, 20], [4, 12, 21, 22], [0, 1, 10, 20], [1, 11, 18, 22], [6, 10, 17, 19], [0, 4, 16, 22], [2, 9, 15, 20], [3, 8, 16, 21], [7, 12, 14, 18], [6, 9, 13, 19], [5, 13, 15, 17]]
abbrev G_D4_23 : SimpleGraph (Fin 23) := ofLists 23 A_D4_23 (by decide +kernel) (by decide +kernel)
def S_D4_23 : Finset (Fin 23) := univ.filter fun v => v.val < 14
theorem chk_D4_23_0 : ∀ r < 65, 0 * 65 + r < 23 → ∀ v < 23, 0 * 65 + r ≠ v →
    (Jl A_D4_23 14 (0 * 65 + r) ∩ Jl A_D4_23 14 v).card + 2 ≤ (Jl A_D4_23 14 (0 * 65 + r)).card ∨ (Jl A_D4_23 14 (0 * 65 + r) ∩ Jl A_D4_23 14 v).card + 2 ≤ (Jl A_D4_23 14 v).card := by decide +kernel
theorem code_D4_23 : IsCode G_D4_23 kDET S_D4_23 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 65 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D4_23_0])
theorem good_D4_23 : Good kDET 4 23 14 :=
  good_of kDET 4 G_D4_23 S_D4_23 14 0 0 (fun v => ⟨([0, 3, 12, 0, 17, 7, 16, 0, 3, 7, 5, 8, 8, 4, 1, 1, 17, 0, 9, 3, 7, 19, 17] : List ℕ).getD v.val 0 % 23,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 4, 1, 2, 2, 3, 1, 2, 2, 3, 3, 3, 3, 3, 3, 2, 1, 3, 2, 2, 3, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D4_23 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 4`, `n = 24` (detectors `0, …, 13`). -/
def A_D4_24 : List (List ℕ) := [[11, 19, 20, 22], [7, 14, 20, 21], [8, 16, 17, 21], [11, 13, 17, 23], [6, 7, 9, 22], [13, 14, 16, 18], [4, 17, 18, 19], [1, 4, 12, 16], [2, 10, 12, 18], [4, 11, 15, 19], [8, 13, 15, 20], [0, 3, 9, 21], [7, 8, 14, 23], [3, 5, 10, 22], [1, 5, 12, 15], [9, 10, 14, 22], [2, 5, 7, 17], [2, 3, 6, 16], [5, 6, 8, 19], [0, 6, 9, 18], [0, 1, 10, 23], [1, 2, 11, 23], [0, 4, 13, 15], [3, 12, 20, 21]]
abbrev G_D4_24 : SimpleGraph (Fin 24) := ofLists 24 A_D4_24 (by decide +kernel) (by decide +kernel)
def S_D4_24 : Finset (Fin 24) := univ.filter fun v => v.val < 14
theorem chk_D4_24_0 : ∀ r < 62, 0 * 62 + r < 24 → ∀ v < 24, 0 * 62 + r ≠ v →
    (Jl A_D4_24 14 (0 * 62 + r) ∩ Jl A_D4_24 14 v).card + 2 ≤ (Jl A_D4_24 14 (0 * 62 + r)).card ∨ (Jl A_D4_24 14 (0 * 62 + r) ∩ Jl A_D4_24 14 v).card + 2 ≤ (Jl A_D4_24 14 v).card := by decide +kernel
theorem code_D4_24 : IsCode G_D4_24 kDET S_D4_24 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 62 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D4_24_0])
theorem good_D4_24 : Good kDET 4 24 14 :=
  good_of kDET 4 G_D4_24 S_D4_24 14 1 0 (fun v => ⟨([0, 20, 21, 11, 22, 18, 19, 1, 18, 11, 20, 0, 23, 22, 15, 22, 17, 3, 19, 0, 0, 11, 0, 20] : List ℕ).getD v.val 0 % 24,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 3, 2, 2, 3, 2, 3, 3, 2, 2, 1, 3, 2, 3, 2, 4, 3, 2, 1, 1, 2, 1, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D4_24 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 4`, `n = 25` (detectors `0, …, 14`). -/
def A_D4_25 : List (List ℕ) := [[3, 4, 20, 23], [7, 18, 21, 24], [5, 8, 15, 23], [0, 12, 13, 15], [0, 6, 8, 16], [2, 7, 11, 20], [4, 15, 17, 24], [1, 5, 10, 16], [2, 4, 14, 17], [10, 11, 13, 18], [7, 9, 19, 22], [5, 9, 16, 21], [3, 17, 18, 19], [3, 9, 22, 24], [8, 19, 20, 21], [2, 3, 6, 23], [4, 7, 11, 23], [6, 8, 12, 22], [1, 9, 12, 19], [10, 12, 14, 18], [0, 5, 14, 22], [1, 11, 14, 24], [10, 13, 17, 20], [0, 2, 15, 16], [1, 6, 13, 21]]
abbrev G_D4_25 : SimpleGraph (Fin 25) := ofLists 25 A_D4_25 (by decide +kernel) (by decide +kernel)
def S_D4_25 : Finset (Fin 25) := univ.filter fun v => v.val < 15
theorem chk_D4_25_0 : ∀ r < 60, 0 * 60 + r < 25 → ∀ v < 25, 0 * 60 + r ≠ v →
    (Jl A_D4_25 15 (0 * 60 + r) ∩ Jl A_D4_25 15 v).card + 2 ≤ (Jl A_D4_25 15 (0 * 60 + r)).card ∨ (Jl A_D4_25 15 (0 * 60 + r) ∩ Jl A_D4_25 15 v).card + 2 ≤ (Jl A_D4_25 15 v).card := by decide +kernel
theorem code_D4_25 : IsCode G_D4_25 kDET S_D4_25 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 60 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D4_25_0])
theorem good_D4_25 : Good kDET 4 25 15 :=
  good_of kDET 4 G_D4_25 S_D4_25 15 2 0 (fun v => ⟨([0, 18, 23, 0, 0, 20, 4, 16, 4, 13, 22, 16, 3, 3, 20, 3, 4, 12, 12, 12, 0, 14, 20, 0, 13] : List ℕ).getD v.val 0 % 25,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 4, 2, 1, 1, 2, 2, 3, 2, 3, 3, 3, 2, 2, 2, 2, 2, 3, 3, 3, 1, 3, 2, 1, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D4_25 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 4`, `n = 26` (detectors `0, …, 15`). -/
def A_D4_26 : List (List ℕ) := [[2, 4, 10, 22], [9, 11, 20, 22], [0, 22, 24, 25], [5, 8, 10, 16], [0, 15, 23, 24], [3, 7, 19, 23], [9, 15, 17, 24], [5, 12, 13, 24], [3, 11, 17, 20], [1, 6, 14, 25], [0, 3, 12, 16], [1, 8, 15, 21], [7, 10, 19, 21], [7, 18, 22, 25], [9, 18, 19, 20], [4, 6, 11, 18], [3, 10, 19, 23], [6, 8, 20, 21], [13, 14, 15, 23], [5, 12, 14, 16], [1, 8, 14, 17], [11, 12, 17, 25], [0, 1, 2, 13], [4, 5, 16, 18], [2, 4, 6, 7], [2, 9, 13, 21]]
abbrev G_D4_26 : SimpleGraph (Fin 26) := ofLists 26 A_D4_26 (by decide +kernel) (by decide +kernel)
def S_D4_26 : Finset (Fin 26) := univ.filter fun v => v.val < 16
theorem chk_D4_26_0 : ∀ r < 57, 0 * 57 + r < 26 → ∀ v < 26, 0 * 57 + r ≠ v →
    (Jl A_D4_26 16 (0 * 57 + r) ∩ Jl A_D4_26 16 v).card + 2 ≤ (Jl A_D4_26 16 (0 * 57 + r)).card ∨ (Jl A_D4_26 16 (0 * 57 + r) ∩ Jl A_D4_26 16 v).card + 2 ≤ (Jl A_D4_26 16 v).card := by decide +kernel
theorem code_D4_26 : IsCode G_D4_26 kDET S_D4_26 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 57 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D4_26_0])
theorem good_D4_26 : Good kDET 4 26 16 :=
  good_of kDET 4 G_D4_26 S_D4_26 18 13 0 (fun v => ⟨([0, 22, 0, 10, 0, 23, 24, 24, 3, 25, 0, 15, 10, 22, 9, 4, 10, 6, 15, 12, 1, 25, 0, 4, 2, 2] : List ℕ).getD v.val 0 % 26,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 1, 2, 1, 3, 3, 3, 3, 3, 1, 3, 2, 2, 4, 2, 2, 4, 3, 3, 3, 3, 1, 2, 2, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D4_26 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 4`, `n = 27` (detectors `0, …, 15`). -/
def A_D4_27 : List (List ℕ) := [[3, 8, 13, 17], [2, 6, 22, 26], [1, 7, 10, 24], [0, 18, 21, 22], [5, 17, 21, 23], [4, 9, 15, 24], [1, 9, 12, 23], [2, 20, 21, 25], [0, 10, 19, 20], [5, 6, 19, 25], [2, 8, 14, 18], [13, 18, 24, 25], [6, 16, 17, 20], [0, 11, 15, 22], [10, 16, 17, 23], [5, 13, 16, 26], [12, 14, 15, 22], [0, 4, 12, 14], [3, 10, 11, 26], [8, 9, 23, 26], [7, 8, 12, 21], [3, 4, 7, 20], [1, 3, 13, 16], [4, 6, 14, 19], [2, 5, 11, 25], [7, 9, 11, 24], [1, 15, 18, 19]]
abbrev G_D4_27 : SimpleGraph (Fin 27) := ofLists 27 A_D4_27 (by decide +kernel) (by decide +kernel)
def S_D4_27 : Finset (Fin 27) := univ.filter fun v => v.val < 16
theorem chk_D4_27_0 : ∀ r < 55, 0 * 55 + r < 27 → ∀ v < 27, 0 * 55 + r ≠ v →
    (Jl A_D4_27 16 (0 * 55 + r) ∩ Jl A_D4_27 16 v).card + 2 ≤ (Jl A_D4_27 16 (0 * 55 + r)).card ∨ (Jl A_D4_27 16 (0 * 55 + r) ∩ Jl A_D4_27 16 v).card + 2 ≤ (Jl A_D4_27 16 v).card := by decide +kernel
theorem code_D4_27 : IsCode G_D4_27 kDET S_D4_27 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 55 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D4_27_0])
theorem good_D4_27 : Good kDET 4 27 16 :=
  good_of kDET 4 G_D4_27 S_D4_27 16 12 0 (fun v => ⟨([0, 22, 10, 0, 17, 15, 12, 21, 0, 19, 8, 13, 17, 0, 17, 13, 22, 0, 3, 8, 8, 3, 3, 19, 11, 11, 18] : List ℕ).getD v.val 0 % 27,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 3, 1, 2, 3, 3, 3, 1, 3, 2, 2, 2, 1, 2, 2, 3, 1, 2, 2, 2, 2, 2, 3, 3, 3, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D4_27 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 4`, `n = 28` (detectors `0, …, 16`). -/
def A_D4_28 : List (List ℕ) := [[11, 16, 23, 24], [14, 21, 25, 27], [3, 14, 24, 27], [2, 4, 6, 17], [3, 8, 26, 27], [11, 14, 21, 23], [3, 20, 25, 26], [9, 17, 19, 21], [4, 10, 15, 18], [7, 13, 15, 26], [8, 16, 20, 22], [0, 5, 12, 13], [11, 17, 20, 24], [9, 11, 22, 25], [1, 2, 5, 19], [8, 9, 16, 18], [0, 10, 15, 19], [3, 7, 12, 20], [8, 15, 23, 26], [7, 14, 16, 22], [6, 10, 12, 17], [1, 5, 7, 22], [10, 13, 19, 21], [0, 5, 18, 25], [0, 2, 12, 27], [1, 6, 13, 23], [4, 6, 9, 18], [1, 2, 4, 24]]
abbrev G_D4_28 : SimpleGraph (Fin 28) := ofLists 28 A_D4_28 (by decide +kernel) (by decide +kernel)
def S_D4_28 : Finset (Fin 28) := univ.filter fun v => v.val < 17
theorem chk_D4_28_0 : ∀ r < 53, 0 * 53 + r < 28 → ∀ v < 28, 0 * 53 + r ≠ v →
    (Jl A_D4_28 17 (0 * 53 + r) ∩ Jl A_D4_28 17 v).card + 2 ≤ (Jl A_D4_28 17 (0 * 53 + r)).card ∨ (Jl A_D4_28 17 (0 * 53 + r) ∩ Jl A_D4_28 17 v).card + 2 ≤ (Jl A_D4_28 17 v).card := by decide +kernel
theorem code_D4_28 : IsCode G_D4_28 kDET S_D4_28 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 53 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D4_28_0])
theorem good_D4_28 : Good kDET 4 28 17 :=
  good_of kDET 4 G_D4_28 S_D4_28 17 3 0 (fun v => ⟨([0, 25, 24, 2, 27, 11, 25, 19, 10, 13, 16, 0, 11, 11, 5, 16, 0, 12, 23, 16, 12, 5, 13, 0, 0, 23, 18, 24] : List ℕ).getD v.val 0 % 28,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 2, 3, 3, 2, 3, 3, 3, 3, 2, 1, 2, 2, 3, 2, 1, 3, 2, 2, 3, 3, 3, 1, 1, 2, 3, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D4_28 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 4`, `n = 29` (detectors `0, …, 16`). -/
def A_D4_29 : List (List ℕ) := [[2, 10, 14, 28], [6, 9, 16, 19], [0, 12, 23, 25], [15, 17, 25, 28], [12, 13, 26, 27], [7, 18, 24, 28], [1, 7, 20, 21], [5, 6, 10, 22], [13, 17, 18, 27], [1, 15, 21, 26], [0, 7, 19, 20], [12, 18, 21, 22], [2, 4, 11, 19], [4, 8, 15, 25], [0, 17, 23, 24], [3, 9, 13, 23], [1, 22, 24, 27], [3, 8, 14, 20], [5, 8, 11, 23], [1, 10, 12, 20], [6, 10, 17, 19], [6, 9, 11, 28], [7, 11, 16, 26], [2, 14, 15, 18], [5, 14, 16, 26], [2, 3, 13, 27], [4, 9, 22, 24], [4, 8, 16, 25], [0, 3, 5, 21]]
abbrev G_D4_29 : SimpleGraph (Fin 29) := ofLists 29 A_D4_29 (by decide +kernel) (by decide +kernel)
def S_D4_29 : Finset (Fin 29) := univ.filter fun v => v.val < 17
theorem chk_D4_29_0 : ∀ r < 51, 0 * 51 + r < 29 → ∀ v < 29, 0 * 51 + r ≠ v →
    (Jl A_D4_29 17 (0 * 51 + r) ∩ Jl A_D4_29 17 v).card + 2 ≤ (Jl A_D4_29 17 (0 * 51 + r)).card ∨ (Jl A_D4_29 17 (0 * 51 + r) ∩ Jl A_D4_29 17 v).card + 2 ≤ (Jl A_D4_29 17 v).card := by decide +kernel
theorem code_D4_29 : IsCode G_D4_29 kDET S_D4_29 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 51 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D4_29_0])
theorem good_D4_29 : Good kDET 4 29 17 :=
  good_of kDET 4 G_D4_29 S_D4_29 17 3 0 (fun v => ⟨([0, 19, 0, 28, 12, 28, 7, 10, 17, 21, 0, 12, 2, 25, 0, 23, 24, 14, 23, 10, 10, 28, 7, 2, 14, 2, 24, 25, 0] : List ℕ).getD v.val 0 % 29,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 1, 2, 3, 2, 3, 2, 3, 3, 1, 3, 2, 3, 1, 3, 3, 2, 3, 2, 2, 2, 3, 2, 2, 2, 3, 3, 1] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D4_29 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 4`, `n = 30` (detectors `0, …, 17`). -/
def A_D4_30 : List (List ℕ) := [[2, 11, 18, 29], [15, 17, 20, 26], [0, 5, 15, 24], [4, 6, 8, 21], [3, 15, 20, 27], [2, 23, 25, 28], [3, 19, 23, 28], [8, 10, 18, 26], [3, 7, 14, 24], [11, 18, 21, 23], [7, 13, 16, 22], [0, 9, 16, 25], [17, 21, 25, 28], [10, 17, 24, 29], [8, 19, 20, 28], [1, 2, 4, 22], [10, 11, 19, 27], [1, 12, 13, 19], [0, 7, 9, 26], [6, 14, 16, 17], [1, 4, 14, 27], [3, 9, 12, 26], [10, 15, 23, 24], [5, 6, 9, 22], [2, 8, 13, 22], [5, 11, 12, 29], [1, 7, 18, 21], [4, 16, 20, 29], [5, 6, 12, 14], [0, 13, 25, 27]]
abbrev G_D4_30 : SimpleGraph (Fin 30) := ofLists 30 A_D4_30 (by decide +kernel) (by decide +kernel)
def S_D4_30 : Finset (Fin 30) := univ.filter fun v => v.val < 18
theorem chk_D4_30_0 : ∀ r < 50, 0 * 50 + r < 30 → ∀ v < 30, 0 * 50 + r ≠ v →
    (Jl A_D4_30 18 (0 * 50 + r) ∩ Jl A_D4_30 18 v).card + 2 ≤ (Jl A_D4_30 18 (0 * 50 + r)).card ∨ (Jl A_D4_30 18 (0 * 50 + r) ∩ Jl A_D4_30 18 v).card + 2 ≤ (Jl A_D4_30 18 v).card := by decide +kernel
theorem code_D4_30 : IsCode G_D4_30 kDET S_D4_30 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 50 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D4_30_0])
theorem good_D4_30 : Good kDET 4 30 18 :=
  good_of kDET 4 G_D4_30 S_D4_30 18 0 0 (fun v => ⟨([0, 15, 0, 4, 15, 2, 23, 8, 24, 11, 16, 0, 25, 29, 28, 2, 11, 13, 9, 16, 27, 9, 15, 5, 2, 11, 1, 29, 5, 0] : List ℕ).getD v.val 0 % 30,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 1, 4, 3, 2, 4, 4, 3, 2, 3, 1, 3, 2, 4, 2, 2, 3, 3, 3, 3, 3, 3, 3, 2, 2, 4, 2, 3, 1] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D4_30 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 4`, `n = 31` (detectors `0, …, 17`). -/
def A_D4_31 : List (List ℕ) := [[4, 8, 14, 23], [10, 17, 21, 23], [4, 7, 11, 20], [8, 12, 15, 24], [0, 2, 21, 22], [9, 11, 16, 27], [17, 18, 22, 26], [2, 18, 25, 29], [0, 3, 19, 26], [5, 17, 18, 28], [1, 12, 13, 29], [2, 5, 19, 24], [3, 10, 28, 30], [10, 20, 23, 24], [0, 25, 27, 30], [3, 22, 27, 29], [5, 20, 25, 26], [1, 6, 9, 30], [6, 7, 9, 19], [8, 11, 18, 21], [2, 13, 16, 28], [1, 4, 19, 28], [4, 6, 15, 26], [0, 1, 13, 25], [3, 11, 13, 29], [7, 14, 16, 23], [6, 8, 16, 22], [5, 14, 15, 30], [9, 12, 20, 21], [7, 10, 15, 24], [12, 14, 17, 27]]
abbrev G_D4_31 : SimpleGraph (Fin 31) := ofLists 31 A_D4_31 (by decide +kernel) (by decide +kernel)
def S_D4_31 : Finset (Fin 31) := univ.filter fun v => v.val < 18
theorem chk_D4_31_0 : ∀ r < 48, 0 * 48 + r < 31 → ∀ v < 31, 0 * 48 + r ≠ v →
    (Jl A_D4_31 18 (0 * 48 + r) ∩ Jl A_D4_31 18 v).card + 2 ≤ (Jl A_D4_31 18 (0 * 48 + r)).card ∨ (Jl A_D4_31 18 (0 * 48 + r) ∩ Jl A_D4_31 18 v).card + 2 ≤ (Jl A_D4_31 18 v).card := by decide +kernel
theorem code_D4_31 : IsCode G_D4_31 kDET S_D4_31 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 48 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D4_31_0])
theorem good_D4_31 : Good kDET 4 31 18 :=
  good_of kDET 4 G_D4_31 S_D4_31 18 6 0 (fun v => ⟨([0, 23, 4, 8, 0, 27, 22, 2, 0, 28, 1, 2, 3, 23, 0, 22, 26, 30, 19, 8, 2, 4, 4, 0, 3, 14, 8, 14, 21, 7, 14] : List ℕ).getD v.val 0 % 31,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 2, 2, 1, 3, 3, 3, 1, 4, 3, 3, 3, 2, 1, 3, 3, 3, 3, 2, 3, 2, 2, 1, 3, 2, 2, 2, 3, 4, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D4_31 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 4`, `n = 32` (detectors `0, …, 18`). -/
def A_D4_32 : List (List ℕ) := [[17, 22, 24, 31], [15, 17, 21, 25], [11, 24, 28, 30], [4, 6, 13, 21], [3, 5, 16, 20], [4, 8, 23, 29], [3, 22, 27, 30], [8, 20, 24, 27], [5, 7, 18, 31], [10, 11, 12, 22], [9, 19, 30, 31], [2, 9, 13, 26], [9, 17, 21, 23], [3, 11, 25, 28], [15, 19, 27, 29], [1, 14, 18, 20], [4, 19, 26, 28], [0, 1, 12, 22], [8, 15, 26, 29], [10, 14, 16, 20], [4, 7, 15, 19], [1, 3, 12, 26], [0, 6, 9, 17], [5, 12, 25, 29], [0, 2, 7, 30], [1, 13, 23, 28], [11, 16, 18, 21], [6, 7, 14, 31], [2, 13, 16, 25], [5, 14, 18, 23], [2, 6, 10, 24], [0, 8, 10, 27]]
abbrev G_D4_32 : SimpleGraph (Fin 32) := ofLists 32 A_D4_32 (by decide +kernel) (by decide +kernel)
def S_D4_32 : Finset (Fin 32) := univ.filter fun v => v.val < 19
theorem chk_D4_32_0 : ∀ r < 46, 0 * 46 + r < 32 → ∀ v < 32, 0 * 46 + r ≠ v →
    (Jl A_D4_32 19 (0 * 46 + r) ∩ Jl A_D4_32 19 v).card + 2 ≤ (Jl A_D4_32 19 (0 * 46 + r)).card ∨ (Jl A_D4_32 19 (0 * 46 + r) ∩ Jl A_D4_32 19 v).card + 2 ≤ (Jl A_D4_32 19 v).card := by decide +kernel
theorem code_D4_32 : IsCode G_D4_32 kDET S_D4_32 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 46 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D4_32_0])
theorem good_D4_32 : Good kDET 4 32 19 :=
  good_of kDET 4 G_D4_32 S_D4_32 19 10 0 (fun v => ⟨([0, 17, 24, 6, 3, 8, 22, 24, 31, 22, 31, 9, 17, 25, 27, 1, 28, 0, 8, 20, 7, 1, 0, 12, 0, 1, 21, 31, 2, 23, 24, 0] : List ℕ).getD v.val 0 % 32,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 2, 3, 4, 3, 2, 2, 2, 2, 2, 3, 2, 4, 3, 3, 4, 1, 3, 4, 3, 3, 1, 3, 1, 3, 4, 2, 3, 4, 2, 1] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D4_32 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 4`, `n = 33` (detectors `0, …, 19`). -/
def A_D4_33 : List (List ℕ) := [[18, 20, 24, 25], [5, 14, 18, 28], [3, 5, 30, 32], [2, 6, 13, 24], [7, 10, 13, 31], [1, 2, 17, 22], [3, 21, 29, 30], [4, 22, 26, 28], [10, 20, 30, 32], [18, 19, 25, 27], [4, 8, 16, 21], [16, 19, 20, 22], [19, 26, 29, 31], [3, 4, 26, 27], [1, 23, 30, 31], [16, 23, 25, 29], [10, 11, 15, 21], [5, 22, 24, 28], [0, 1, 9, 32], [9, 11, 12, 23], [0, 8, 11, 24], [6, 10, 16, 23], [5, 7, 11, 17], [14, 15, 19, 21], [0, 3, 17, 20], [0, 9, 15, 29], [7, 12, 13, 32], [9, 13, 28, 31], [1, 7, 17, 27], [6, 12, 15, 25], [2, 6, 8, 14], [4, 12, 14, 27], [2, 8, 18, 26]]
abbrev G_D4_33 : SimpleGraph (Fin 33) := ofLists 33 A_D4_33 (by decide +kernel) (by decide +kernel)
def S_D4_33 : Finset (Fin 33) := univ.filter fun v => v.val < 20
theorem chk_D4_33_0 : ∀ r < 45, 0 * 45 + r < 33 → ∀ v < 33, 0 * 45 + r ≠ v →
    (Jl A_D4_33 20 (0 * 45 + r) ∩ Jl A_D4_33 20 v).card + 2 ≤ (Jl A_D4_33 20 (0 * 45 + r)).card ∨ (Jl A_D4_33 20 (0 * 45 + r) ∩ Jl A_D4_33 20 v).card + 2 ≤ (Jl A_D4_33 20 v).card := by decide +kernel
theorem code_D4_33 : IsCode G_D4_33 kDET S_D4_33 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 45 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D4_33_0])
theorem good_D4_33 : Good kDET 4 33 20 :=
  good_of kDET 4 G_D4_33 S_D4_33 20 0 0 (fun v => ⟨([0, 18, 32, 24, 13, 1, 3, 28, 32, 18, 8, 20, 29, 3, 1, 25, 15, 24, 0, 9, 24, 6, 17, 15, 0, 0, 32, 9, 1, 25, 14, 14, 18] : List ℕ).getD v.val 0 % 33,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 3, 2, 4, 3, 3, 4, 3, 2, 4, 3, 3, 3, 3, 2, 3, 2, 1, 3, 2, 4, 3, 3, 1, 1, 3, 3, 3, 2, 4, 4, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D4_33 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 4`, `n = 34` (detectors `0, …, 19`). -/
def A_D4_34 : List (List ℕ) := [[2, 11, 12, 32], [10, 19, 23, 28], [0, 19, 27, 33], [7, 10, 24, 30], [7, 21, 27, 30], [13, 14, 15, 31], [19, 22, 25, 29], [3, 4, 12, 31], [10, 25, 27, 31], [14, 21, 29, 32], [1, 3, 8, 21], [0, 20, 26, 29], [0, 7, 22, 33], [5, 16, 24, 26], [5, 9, 17, 20], [5, 20, 25, 28], [13, 17, 18, 28], [14, 16, 23, 32], [16, 22, 25, 30], [1, 2, 6, 26], [11, 14, 15, 28], [4, 9, 10, 27], [6, 12, 18, 23], [1, 17, 22, 33], [3, 13, 30, 32], [6, 8, 15, 18], [11, 13, 19, 31], [2, 4, 8, 21], [1, 15, 16, 20], [6, 9, 11, 33], [3, 4, 18, 24], [5, 7, 8, 26], [0, 9, 17, 24], [2, 12, 23, 29]]
abbrev G_D4_34 : SimpleGraph (Fin 34) := ofLists 34 A_D4_34 (by decide +kernel) (by decide +kernel)
def S_D4_34 : Finset (Fin 34) := univ.filter fun v => v.val < 20
theorem chk_D4_34_0 : ∀ r < 44, 0 * 44 + r < 34 → ∀ v < 34, 0 * 44 + r ≠ v →
    (Jl A_D4_34 20 (0 * 44 + r) ∩ Jl A_D4_34 20 v).card + 2 ≤ (Jl A_D4_34 20 (0 * 44 + r)).card ∨ (Jl A_D4_34 20 (0 * 44 + r) ∩ Jl A_D4_34 20 v).card + 2 ≤ (Jl A_D4_34 20 v).card := by decide +kernel
theorem code_D4_34 : IsCode G_D4_34 kDET S_D4_34 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 44 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D4_34_0])
theorem good_D4_34 : Good kDET 4 34 20 :=
  good_of kDET 4 G_D4_34 S_D4_34 20 11 0 (fun v => ⟨([0, 19, 0, 7, 27, 13, 19, 12, 27, 32, 1, 0, 0, 26, 9, 28, 17, 32, 22, 2, 14, 27, 12, 33, 32, 6, 11, 2, 1, 11, 24, 26, 0, 2] : List ℕ).getD v.val 0 % 34,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 1, 3, 3, 4, 3, 2, 3, 2, 4, 1, 1, 3, 3, 5, 3, 2, 3, 2, 4, 3, 2, 3, 2, 4, 2, 2, 4, 2, 3, 3, 1, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D4_34 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 4`, `n = 35` (detectors `0, …, 20`). -/
def A_D4_35 : List (List ℕ) := [[3, 22, 31, 33], [10, 17, 27, 30], [12, 17, 19, 21], [0, 14, 18, 26], [10, 23, 27, 34], [13, 23, 25, 29], [15, 25, 28, 33], [10, 13, 28, 30], [16, 32, 33, 34], [18, 22, 24, 26], [1, 4, 7, 24], [12, 21, 26, 34], [2, 11, 18, 24], [5, 7, 15, 31], [3, 16, 21, 31], [6, 13, 16, 29], [8, 14, 15, 25], [1, 2, 20, 28], [3, 9, 12, 32], [2, 22, 27, 29], [17, 23, 25, 32], [2, 11, 14, 28], [0, 9, 19, 29], [4, 5, 20, 24], [9, 10, 12, 23], [5, 6, 16, 20], [3, 9, 11, 32], [1, 4, 19, 30], [6, 7, 17, 21], [5, 15, 19, 22], [1, 7, 27, 31], [0, 13, 14, 30], [8, 18, 20, 26], [0, 6, 8, 34], [4, 8, 11, 33]]
abbrev G_D4_35 : SimpleGraph (Fin 35) := ofLists 35 A_D4_35 (by decide +kernel) (by decide +kernel)
def S_D4_35 : Finset (Fin 35) := univ.filter fun v => v.val < 21
theorem chk_D4_35_0 : ∀ r < 42, 0 * 42 + r < 35 → ∀ v < 35, 0 * 42 + r ≠ v →
    (Jl A_D4_35 21 (0 * 42 + r) ∩ Jl A_D4_35 21 v).card + 2 ≤ (Jl A_D4_35 21 (0 * 42 + r)).card ∨ (Jl A_D4_35 21 (0 * 42 + r) ∩ Jl A_D4_35 21 v).card + 2 ≤ (Jl A_D4_35 21 v).card := by decide +kernel
theorem code_D4_35 : IsCode G_D4_35 kDET S_D4_35 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 42 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D4_35_0])
theorem good_D4_35 : Good kDET 4 35 21 :=
  good_of kDET 4 G_D4_35 S_D4_35 21 2 0 (fun v => ⟨([0, 30, 19, 0, 34, 29, 33, 13, 33, 22, 24, 26, 18, 31, 3, 29, 14, 2, 3, 22, 32, 14, 0, 24, 9, 6, 3, 19, 6, 22, 31, 0, 18, 0, 33] : List ℕ).getD v.val 0 % 35,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 3, 1, 3, 3, 2, 3, 2, 2, 4, 3, 3, 2, 2, 3, 3, 4, 2, 2, 4, 3, 1, 4, 3, 3, 2, 3, 3, 2, 2, 1, 3, 1, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D4_35 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 4`, `n = 36` (detectors `0, …, 20`). -/
def A_D4_36 : List (List ℕ) := [[3, 27, 29, 33], [5, 24, 31, 35], [7, 22, 28, 33], [0, 9, 12, 35], [11, 27, 28, 34], [1, 12, 20, 22], [8, 19, 25, 30], [2, 16, 18, 35], [6, 10, 16, 33], [3, 11, 26, 31], [8, 24, 28, 32], [4, 9, 15, 21], [3, 5, 21, 25], [14, 15, 18, 22], [13, 24, 29, 34], [11, 13, 30, 31], [7, 8, 26, 32], [19, 21, 29, 32], [7, 13, 23, 34], [6, 17, 20, 27], [5, 19, 23, 25], [11, 12, 17, 23], [2, 5, 13, 30], [18, 20, 21, 34], [1, 10, 14, 28], [6, 12, 20, 26], [9, 16, 25, 31], [0, 4, 19, 33], [2, 4, 10, 24], [0, 14, 17, 30], [6, 15, 22, 29], [1, 9, 15, 26], [10, 16, 17, 35], [0, 2, 8, 27], [4, 14, 18, 23], [1, 3, 7, 32]]
abbrev G_D4_36 : SimpleGraph (Fin 36) := ofLists 36 A_D4_36 (by decide +kernel) (by decide +kernel)
def S_D4_36 : Finset (Fin 36) := univ.filter fun v => v.val < 21
theorem chk_D4_36_0 : ∀ r < 41, 0 * 41 + r < 36 → ∀ v < 36, 0 * 41 + r ≠ v →
    (Jl A_D4_36 21 (0 * 41 + r) ∩ Jl A_D4_36 21 v).card + 2 ≤ (Jl A_D4_36 21 (0 * 41 + r)).card ∨ (Jl A_D4_36 21 (0 * 41 + r) ∩ Jl A_D4_36 21 v).card + 2 ≤ (Jl A_D4_36 21 v).card := by decide +kernel
theorem code_D4_36 : IsCode G_D4_36 kDET S_D4_36 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 41 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D4_36_0])
theorem good_D4_36 : Good kDET 4 36 21 :=
  good_of kDET 4 G_D4_36 S_D4_36 21 11 0 (fun v => ⟨([0, 35, 33, 0, 27, 12, 19, 35, 33, 3, 8, 9, 3, 14, 29, 30, 8, 29, 7, 27, 19, 12, 30, 21, 14, 12, 9, 0, 4, 0, 29, 9, 35, 0, 4, 3] : List ℕ).getD v.val 0 % 36,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 2, 1, 2, 3, 3, 3, 2, 2, 3, 3, 2, 3, 2, 3, 3, 2, 4, 2, 3, 3, 3, 4, 3, 3, 3, 1, 3, 1, 2, 3, 3, 1, 3, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D4_36 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 4`, `n = 37` (detectors `0, …, 21`). -/
def A_D4_37 : List (List ℕ) := [[10, 23, 34, 35], [2, 9, 22, 36], [1, 10, 14, 29], [15, 26, 28, 33], [5, 6, 23, 36], [4, 16, 18, 25], [4, 13, 14, 26], [8, 11, 19, 23], [7, 25, 28, 32], [1, 12, 21, 24], [0, 2, 17, 32], [7, 15, 21, 22], [9, 26, 31, 34], [6, 25, 30, 35], [2, 6, 30, 34], [3, 11, 17, 24], [5, 19, 24, 27], [10, 15, 27, 33], [5, 22, 28, 31], [7, 16, 20, 35], [19, 30, 31, 33], [9, 11, 29, 32], [1, 11, 18, 27], [0, 4, 7, 29], [9, 15, 16, 36], [5, 8, 13, 32], [3, 6, 12, 29], [16, 17, 22, 30], [3, 8, 18, 36], [2, 21, 23, 26], [13, 14, 20, 27], [12, 18, 20, 35], [8, 10, 21, 25], [3, 17, 20, 34], [0, 12, 14, 33], [0, 13, 19, 31], [1, 4, 24, 28]]
abbrev G_D4_37 : SimpleGraph (Fin 37) := ofLists 37 A_D4_37 (by decide +kernel) (by decide +kernel)
def S_D4_37 : Finset (Fin 37) := univ.filter fun v => v.val < 22
theorem chk_D4_37_0 : ∀ r < 40, 0 * 40 + r < 37 → ∀ v < 37, 0 * 40 + r ≠ v →
    (Jl A_D4_37 22 (0 * 40 + r) ∩ Jl A_D4_37 22 v).card + 2 ≤ (Jl A_D4_37 22 (0 * 40 + r)).card ∨ (Jl A_D4_37 22 (0 * 40 + r) ∩ Jl A_D4_37 22 v).card + 2 ≤ (Jl A_D4_37 22 v).card := by decide +kernel
theorem code_D4_37 : IsCode G_D4_37 kDET S_D4_37 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 40 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D4_37_0])
theorem good_D4_37 : Good kDET 4 37 22 :=
  good_of kDET 4 G_D4_37 S_D4_37 22 1 0 (fun v => ⟨([0, 2, 10, 33, 23, 4, 4, 23, 32, 12, 0, 7, 34, 35, 34, 17, 19, 10, 31, 35, 33, 32, 27, 0, 15, 32, 29, 17, 8, 23, 14, 35, 10, 34, 0, 0, 4] : List ℕ).getD v.val 0 % 37,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 2, 3, 2, 3, 3, 2, 3, 3, 1, 3, 2, 2, 2, 3, 3, 2, 3, 2, 3, 3, 4, 1, 4, 3, 3, 3, 4, 2, 3, 2, 2, 2, 1, 1, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D4_37 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 4`, `n = 38` (detectors `0, …, 22`). -/
def A_D4_38 : List (List ℕ) := [[4, 10, 14, 32], [16, 22, 26, 34], [13, 15, 20, 32], [5, 25, 31, 33], [0, 8, 13, 30], [3, 10, 17, 29], [7, 28, 31, 34], [6, 9, 12, 35], [4, 9, 21, 25], [7, 8, 23, 36], [0, 5, 25, 36], [22, 27, 32, 35], [7, 16, 28, 29], [2, 4, 26, 27], [0, 24, 33, 35], [2, 24, 28, 37], [1, 12, 18, 31], [5, 19, 20, 22], [16, 24, 29, 34], [17, 23, 33, 37], [2, 17, 30, 32], [8, 27, 29, 37], [1, 11, 17, 23], [9, 19, 22, 31], [14, 15, 18, 33], [3, 8, 10, 26], [1, 13, 25, 27], [11, 13, 21, 26], [6, 12, 15, 36], [5, 12, 18, 21], [4, 20, 36, 37], [3, 6, 16, 23], [0, 2, 11, 20], [3, 14, 19, 24], [1, 6, 18, 35], [7, 11, 14, 34], [9, 10, 28, 30], [15, 19, 21, 30]]
abbrev G_D4_38 : SimpleGraph (Fin 38) := ofLists 38 A_D4_38 (by decide +kernel) (by decide +kernel)
def S_D4_38 : Finset (Fin 38) := univ.filter fun v => v.val < 23
theorem chk_D4_38_0 : ∀ r < 39, 0 * 39 + r < 38 → ∀ v < 38, 0 * 39 + r ≠ v →
    (Jl A_D4_38 23 (0 * 39 + r) ∩ Jl A_D4_38 23 v).card + 2 ≤ (Jl A_D4_38 23 (0 * 39 + r)).card ∨ (Jl A_D4_38 23 (0 * 39 + r) ∩ Jl A_D4_38 23 v).card + 2 ≤ (Jl A_D4_38 23 v).card := by decide +kernel
theorem code_D4_38 : IsCode G_D4_38 kDET S_D4_38 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 39 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D4_38_0])
theorem good_D4_38 : Good kDET 4 38 23 :=
  good_of kDET 4 G_D4_38 S_D4_38 23 9 0 (fun v => ⟨([0, 26, 32, 5, 0, 10, 28, 35, 4, 8, 0, 32, 29, 4, 0, 24, 18, 5, 24, 33, 32, 8, 11, 19, 14, 10, 13, 13, 36, 5, 4, 3, 0, 14, 35, 14, 10, 30] : List ℕ).getD v.val 0 % 38,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 4, 2, 3, 1, 2, 4, 3, 2, 3, 1, 2, 4, 2, 1, 3, 4, 3, 3, 3, 2, 3, 3, 4, 2, 2, 3, 3, 3, 3, 2, 4, 1, 2, 3, 2, 2, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D4_38 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 4`, `n = 39` (detectors `0, …, 22`). -/
def A_D4_39 : List (List ℕ) := [[3, 4, 5, 34], [10, 19, 24, 37], [20, 25, 27, 38], [0, 20, 30, 32], [0, 18, 22, 30], [0, 24, 26, 28], [19, 29, 33, 34], [15, 19, 24, 27], [10, 23, 31, 34], [12, 21, 29, 36], [1, 8, 13, 38], [15, 23, 27, 35], [9, 13, 17, 25], [10, 12, 23, 36], [20, 21, 26, 32], [7, 11, 18, 31], [21, 28, 30, 35], [12, 31, 32, 38], [4, 15, 35, 37], [1, 6, 7, 28], [2, 3, 14, 29], [9, 14, 16, 33], [4, 25, 26, 33], [8, 11, 13, 33], [1, 5, 7, 36], [2, 12, 22, 34], [5, 14, 22, 28], [2, 7, 11, 31], [5, 16, 19, 26], [6, 9, 20, 30], [3, 4, 16, 29], [8, 15, 17, 27], [3, 14, 17, 35], [6, 21, 22, 23], [0, 6, 8, 25], [11, 16, 18, 32], [9, 13, 24, 37], [1, 18, 36, 38], [2, 10, 17, 37]]
abbrev G_D4_39 : SimpleGraph (Fin 39) := ofLists 39 A_D4_39 (by decide +kernel) (by decide +kernel)
def S_D4_39 : Finset (Fin 39) := univ.filter fun v => v.val < 23
theorem chk_D4_39_0 : ∀ r < 38, 0 * 38 + r < 39 → ∀ v < 39, 0 * 38 + r ≠ v →
    (Jl A_D4_39 23 (0 * 38 + r) ∩ Jl A_D4_39 23 v).card + 2 ≤ (Jl A_D4_39 23 (0 * 38 + r)).card ∨ (Jl A_D4_39 23 (0 * 38 + r) ∩ Jl A_D4_39 23 v).card + 2 ≤ (Jl A_D4_39 23 v).card := by decide +kernel
theorem chk_D4_39_1 : ∀ r < 38, 1 * 38 + r < 39 → ∀ v < 39, 1 * 38 + r ≠ v →
    (Jl A_D4_39 23 (1 * 38 + r) ∩ Jl A_D4_39 23 v).card + 2 ≤ (Jl A_D4_39 23 (1 * 38 + r)).card ∨ (Jl A_D4_39 23 (1 * 38 + r) ∩ Jl A_D4_39 23 v).card + 2 ≤ (Jl A_D4_39 23 v).card := by decide +kernel
theorem code_D4_39 : IsCode G_D4_39 kDET S_D4_39 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 38 2 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D4_39_0, chk_D4_39_1])
theorem good_D4_39 : Good kDET 4 39 23 :=
  good_of kDET 4 G_D4_39 S_D4_39 23 8 0 (fun v => ⟨([0, 24, 20, 0, 0, 0, 34, 24, 34, 29, 8, 35, 25, 36, 20, 18, 30, 32, 4, 28, 3, 14, 4, 33, 5, 34, 5, 2, 5, 20, 3, 8, 3, 22, 0, 32, 24, 18, 2] : List ℕ).getD v.val 0 % 39,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 3, 1, 1, 1, 2, 3, 2, 4, 3, 4, 3, 4, 3, 3, 3, 3, 2, 3, 2, 4, 2, 4, 2, 2, 2, 4, 2, 3, 2, 3, 2, 3, 1, 3, 3, 3, 4] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D4_39 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 4`, `n = 40` (detectors `0, …, 23`). -/
def A_D4_40 : List (List ℕ) := [[7, 26, 30, 37], [7, 12, 18, 25], [17, 19, 28, 36], [23, 25, 30, 33], [9, 16, 19, 37], [10, 25, 31, 38], [10, 20, 22, 24], [0, 1, 19, 34], [15, 26, 27, 32], [4, 15, 31, 39], [5, 6, 18, 29], [20, 28, 34, 35], [1, 24, 32, 37], [17, 23, 29, 36], [19, 24, 30, 35], [8, 9, 20, 28], [4, 27, 33, 38], [2, 13, 21, 34], [1, 10, 31, 32], [2, 4, 7, 14], [6, 11, 15, 38], [17, 26, 29, 33], [6, 23, 35, 39], [3, 13, 22, 27], [6, 12, 14, 37], [1, 3, 5, 38], [0, 8, 21, 31], [8, 16, 23, 29], [2, 11, 15, 34], [10, 13, 21, 27], [0, 3, 14, 35], [5, 9, 18, 26], [8, 12, 18, 36], [3, 16, 21, 39], [7, 11, 17, 28], [11, 14, 22, 30], [2, 13, 32, 39], [0, 4, 12, 24], [5, 16, 20, 25], [9, 22, 33, 36]]
abbrev G_D4_40 : SimpleGraph (Fin 40) := ofLists 40 A_D4_40 (by decide +kernel) (by decide +kernel)
def S_D4_40 : Finset (Fin 40) := univ.filter fun v => v.val < 24
theorem chk_D4_40_0 : ∀ r < 37, 0 * 37 + r < 40 → ∀ v < 40, 0 * 37 + r ≠ v →
    (Jl A_D4_40 24 (0 * 37 + r) ∩ Jl A_D4_40 24 v).card + 2 ≤ (Jl A_D4_40 24 (0 * 37 + r)).card ∨ (Jl A_D4_40 24 (0 * 37 + r) ∩ Jl A_D4_40 24 v).card + 2 ≤ (Jl A_D4_40 24 v).card := by decide +kernel
theorem chk_D4_40_1 : ∀ r < 37, 1 * 37 + r < 40 → ∀ v < 40, 1 * 37 + r ≠ v →
    (Jl A_D4_40 24 (1 * 37 + r) ∩ Jl A_D4_40 24 v).card + 2 ≤ (Jl A_D4_40 24 (1 * 37 + r)).card ∨ (Jl A_D4_40 24 (1 * 37 + r) ∩ Jl A_D4_40 24 v).card + 2 ≤ (Jl A_D4_40 24 v).card := by decide +kernel
theorem code_D4_40 : IsCode G_D4_40 kDET S_D4_40 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 37 2 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D4_40_0, chk_D4_40_1])
theorem good_D4_40 : Good kDET 4 40 24 :=
  good_of kDET 4 G_D4_40 S_D4_40 24 6 0 (fun v => ⟨([0, 7, 19, 30, 37, 31, 22, 0, 26, 31, 18, 34, 37, 17, 30, 8, 4, 34, 1, 7, 11, 26, 35, 3, 37, 1, 0, 8, 34, 21, 0, 26, 8, 21, 7, 30, 2, 0, 25, 33] : List ℕ).getD v.val 0 % 40,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 3, 2, 2, 3, 4, 1, 2, 3, 4, 3, 2, 4, 2, 3, 3, 3, 3, 2, 4, 2, 3, 3, 2, 3, 1, 3, 3, 3, 1, 2, 3, 3, 2, 2, 4, 1, 4, 4] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D4_40 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 4`, `n = 41` (detectors `0, …, 23`). -/
def A_D4_41 : List (List ℕ) := [[15, 16, 17, 25], [7, 8, 31, 39], [4, 21, 28, 38], [7, 12, 27, 36], [2, 14, 18, 30], [10, 24, 33, 36], [11, 18, 19, 40], [1, 3, 20, 25], [1, 15, 22, 26], [11, 14, 22, 28], [5, 16, 20, 29], [6, 9, 30, 38], [3, 13, 19, 29], [12, 34, 37, 38], [4, 9, 34, 39], [0, 8, 24, 32], [0, 10, 26, 33], [0, 21, 32, 36], [4, 6, 35, 37], [6, 12, 27, 34], [7, 10, 31, 40], [2, 17, 23, 24], [8, 9, 31, 35], [21, 29, 33, 37], [5, 15, 21, 39], [0, 7, 30, 32], [8, 16, 27, 38], [3, 19, 26, 29], [2, 9, 36, 39], [10, 12, 23, 27], [4, 11, 25, 31], [1, 20, 22, 30], [15, 17, 25, 35], [5, 16, 23, 35], [13, 14, 19, 40], [18, 22, 32, 33], [3, 5, 17, 28], [13, 18, 23, 40], [2, 11, 13, 26], [1, 14, 24, 28], [6, 20, 34, 37]]
abbrev G_D4_41 : SimpleGraph (Fin 41) := ofLists 41 A_D4_41 (by decide +kernel) (by decide +kernel)
def S_D4_41 : Finset (Fin 41) := univ.filter fun v => v.val < 24
theorem chk_D4_41_0 : ∀ r < 36, 0 * 36 + r < 41 → ∀ v < 41, 0 * 36 + r ≠ v →
    (Jl A_D4_41 24 (0 * 36 + r) ∩ Jl A_D4_41 24 v).card + 2 ≤ (Jl A_D4_41 24 (0 * 36 + r)).card ∨ (Jl A_D4_41 24 (0 * 36 + r) ∩ Jl A_D4_41 24 v).card + 2 ≤ (Jl A_D4_41 24 v).card := by decide +kernel
theorem chk_D4_41_1 : ∀ r < 36, 1 * 36 + r < 41 → ∀ v < 41, 1 * 36 + r ≠ v →
    (Jl A_D4_41 24 (1 * 36 + r) ∩ Jl A_D4_41 24 v).card + 2 ≤ (Jl A_D4_41 24 (1 * 36 + r)).card ∨ (Jl A_D4_41 24 (1 * 36 + r) ∩ Jl A_D4_41 24 v).card + 2 ≤ (Jl A_D4_41 24 v).card := by decide +kernel
theorem code_D4_41 : IsCode G_D4_41 kDET S_D4_41 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 36 2 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D4_41_0, chk_D4_41_1])
theorem good_D4_41 : Good kDET 4 41 24 :=
  good_of kDET 4 G_D4_41 S_D4_41 24 5 0 (fun v => ⟨([0, 8, 21, 36, 30, 10, 11, 25, 15, 22, 16, 30, 29, 38, 39, 0, 0, 0, 35, 27, 10, 17, 8, 33, 15, 0, 16, 26, 36, 10, 25, 30, 15, 16, 14, 32, 17, 23, 26, 24, 20] : List ℕ).getD v.val 0 % 41,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 3, 3, 3, 3, 4, 2, 2, 4, 2, 3, 4, 4, 4, 1, 1, 1, 4, 4, 3, 2, 3, 3, 2, 1, 2, 3, 3, 3, 2, 3, 2, 2, 5, 3, 2, 4, 3, 3, 4] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D4_41 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `ERR:IC`, `d = 4`, `n = 13` (detectors `0, …, 8`). -/
def A_E4_13 : List (List ℕ) := [[2, 6, 9, 11], [3, 5, 9, 10], [0, 3, 8, 10], [1, 2, 7, 11], [6, 8, 10, 11], [1, 6, 8, 12], [0, 4, 5, 12], [3, 8, 9, 12], [2, 4, 5, 7], [0, 1, 7, 12], [1, 2, 4, 11], [0, 3, 4, 10], [5, 6, 7, 9]]
abbrev G_E4_13 : SimpleGraph (Fin 13) := ofLists 13 A_E4_13 (by decide +kernel) (by decide +kernel)
def S_E4_13 : Finset (Fin 13) := univ.filter fun v => v.val < 9
theorem chk_E4_13_0 : ∀ r < 115, 0 * 115 + r < 13 → ∀ v < 13, 0 * 115 + r ≠ v →
    3 + 2 * (Jl A_E4_13 9 (0 * 115 + r) ∩ Jl A_E4_13 9 v).card ≤ (Jl A_E4_13 9 (0 * 115 + r)).card + (Jl A_E4_13 9 v).card := by decide +kernel
theorem code_E4_13 : IsCode G_E4_13 kERR S_E4_13 :=
  code_of_lists kERR (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 115 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_E4_13_0])
theorem good_E4_13 : Good kERR 4 13 9 :=
  good_of kERR 4 G_E4_13 S_E4_13 9 0 0 (fun v => ⟨([0, 3, 0, 2, 6, 6, 0, 3, 2, 12, 2, 0, 6] : List ℕ).getD v.val 0 % 13,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 1, 2, 2, 2, 1, 3, 2, 3, 2, 1, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_E4_13 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `ERR:IC`, `d = 4`, `n = 14` (detectors `0, …, 9`). -/
def A_E4_14 : List (List ℕ) := [[1, 4, 6, 12], [0, 2, 3, 5], [1, 9, 10, 12], [1, 4, 8, 13], [0, 3, 10, 11], [1, 7, 11, 13], [0, 9, 10, 11], [5, 8, 9, 11], [3, 7, 10, 12], [2, 6, 7, 13], [2, 4, 6, 8], [4, 5, 6, 7], [0, 2, 8, 13], [3, 5, 9, 12]]
abbrev G_E4_14 : SimpleGraph (Fin 14) := ofLists 14 A_E4_14 (by decide +kernel) (by decide +kernel)
def S_E4_14 : Finset (Fin 14) := univ.filter fun v => v.val < 10
theorem chk_E4_14_0 : ∀ r < 107, 0 * 107 + r < 14 → ∀ v < 14, 0 * 107 + r ≠ v →
    3 + 2 * (Jl A_E4_14 10 (0 * 107 + r) ∩ Jl A_E4_14 10 v).card ≤ (Jl A_E4_14 10 (0 * 107 + r)).card + (Jl A_E4_14 10 v).card := by decide +kernel
theorem code_E4_14 : IsCode G_E4_14 kERR S_E4_14 :=
  code_of_lists kERR (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 107 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_E4_14_0])
theorem good_E4_14 : Good kERR 4 14 10 :=
  good_of kERR 4 G_E4_14 S_E4_14 10 2 0 (fun v => ⟨([0, 0, 1, 1, 0, 1, 0, 5, 12, 6, 4, 4, 0, 12] : List ℕ).getD v.val 0 % 14,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 1, 2, 2, 1, 2, 1, 3, 2, 2, 2, 2, 1, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_E4_14 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `ERR:IC`, `d = 4`, `n = 15` (detectors `0, …, 9`). -/
def A_E4_15 : List (List ℕ) := [[6, 8, 11, 13], [2, 4, 5, 11], [1, 8, 12, 14], [8, 9, 11, 14], [1, 6, 10, 14], [1, 9, 12, 13], [0, 4, 7, 13], [6, 9, 10, 12], [0, 2, 3, 10], [3, 5, 7, 13], [4, 7, 8, 12], [0, 1, 3, 14], [2, 5, 7, 10], [0, 5, 6, 9], [2, 3, 4, 11]]
abbrev G_E4_15 : SimpleGraph (Fin 15) := ofLists 15 A_E4_15 (by decide +kernel) (by decide +kernel)
def S_E4_15 : Finset (Fin 15) := univ.filter fun v => v.val < 10
theorem chk_E4_15_0 : ∀ r < 100, 0 * 100 + r < 15 → ∀ v < 15, 0 * 100 + r ≠ v →
    3 + 2 * (Jl A_E4_15 10 (0 * 100 + r) ∩ Jl A_E4_15 10 v).card ≤ (Jl A_E4_15 10 (0 * 100 + r)).card + (Jl A_E4_15 10 v).card := by decide +kernel
theorem code_E4_15 : IsCode G_E4_15 kERR S_E4_15 :=
  code_of_lists kERR (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 100 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_E4_15_0])
theorem good_E4_15 : Good kERR 4 15 10 :=
  good_of kERR 4 G_E4_15 S_E4_15 10 4 0 (fun v => ⟨([0, 11, 8, 8, 6, 13, 0, 6, 0, 13, 8, 0, 7, 0, 11] : List ℕ).getD v.val 0 % 15,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 2, 2, 2, 2, 1, 2, 1, 2, 2, 1, 3, 1, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_E4_15 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `ERR:IC`, `d = 4`, `n = 16` (detectors `0, …, 10`). -/
def A_E4_16 : List (List ℕ) := [[1, 7, 11, 15], [0, 4, 8, 13], [3, 4, 5, 14], [2, 6, 13, 15], [1, 2, 10, 12], [2, 7, 9, 11], [3, 8, 9, 14], [0, 5, 10, 14], [1, 6, 11, 12], [5, 6, 12, 13], [4, 7, 14, 15], [0, 5, 8, 15], [4, 8, 9, 13], [1, 3, 9, 12], [2, 6, 7, 10], [0, 3, 10, 11]]
abbrev G_E4_16 : SimpleGraph (Fin 16) := ofLists 16 A_E4_16 (by decide +kernel) (by decide +kernel)
def S_E4_16 : Finset (Fin 16) := univ.filter fun v => v.val < 11
theorem chk_E4_16_0 : ∀ r < 93, 0 * 93 + r < 16 → ∀ v < 16, 0 * 93 + r ≠ v →
    3 + 2 * (Jl A_E4_16 11 (0 * 93 + r) ∩ Jl A_E4_16 11 v).card ≤ (Jl A_E4_16 11 (0 * 93 + r)).card + (Jl A_E4_16 11 v).card := by decide +kernel
theorem code_E4_16 : IsCode G_E4_16 kERR S_E4_16 :=
  code_of_lists kERR (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 93 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_E4_16_0])
theorem good_E4_16 : Good kERR 4 16 11 :=
  good_of kERR 4 G_E4_16 S_E4_16 11 0 0 (fun v => ⟨([0, 0, 4, 15, 1, 7, 8, 0, 1, 13, 7, 15, 4, 1, 7, 0] : List ℕ).getD v.val 0 % 16,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 1, 3, 2, 2, 2, 3, 1, 2, 3, 2, 2, 3, 2, 2, 1] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_E4_16 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `ERR:IC`, `d = 4`, `n = 17` (detectors `0, …, 11`). -/
def A_E4_17 : List (List ℕ) := [[4, 5, 12, 16], [2, 3, 8, 16], [1, 4, 7, 16], [1, 9, 13, 14], [0, 2, 11, 14], [0, 7, 11, 13], [9, 10, 13, 15], [2, 5, 12, 15], [1, 9, 10, 15], [3, 6, 8, 14], [6, 8, 11, 12], [4, 5, 10, 14], [0, 7, 10, 16], [3, 5, 6, 15], [3, 4, 9, 11], [6, 7, 8, 13], [0, 1, 2, 12]]
abbrev G_E4_17 : SimpleGraph (Fin 17) := ofLists 17 A_E4_17 (by decide +kernel) (by decide +kernel)
def S_E4_17 : Finset (Fin 17) := univ.filter fun v => v.val < 12
theorem chk_E4_17_0 : ∀ r < 88, 0 * 88 + r < 17 → ∀ v < 17, 0 * 88 + r ≠ v →
    3 + 2 * (Jl A_E4_17 12 (0 * 88 + r) ∩ Jl A_E4_17 12 v).card ≤ (Jl A_E4_17 12 (0 * 88 + r)).card + (Jl A_E4_17 12 v).card := by decide +kernel
theorem code_E4_17 : IsCode G_E4_17 kERR S_E4_17 :=
  code_of_lists kERR (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 88 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_E4_17_0])
theorem good_E4_17 : Good kERR 4 17 12 :=
  good_of kERR 4 G_E4_17 S_E4_17 12 0 0 (fun v => ⟨([0, 16, 4, 14, 0, 0, 13, 5, 1, 14, 11, 4, 16, 5, 4, 7, 0] : List ℕ).getD v.val 0 % 17,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 2, 3, 1, 1, 3, 2, 3, 3, 3, 2, 2, 2, 2, 3, 1] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_E4_17 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `ERR:IC`, `d = 4`, `n = 18` (detectors `0, …, 11`). -/
def A_E4_18 : List (List ℕ) := [[3, 4, 6, 15], [6, 7, 10, 11], [3, 5, 11, 16], [0, 2, 14, 17], [0, 9, 12, 13], [2, 10, 15, 17], [0, 1, 13, 16], [1, 9, 16, 17], [9, 10, 12, 15], [4, 7, 8, 14], [1, 5, 8, 13], [1, 2, 12, 14], [4, 8, 11, 17], [4, 6, 10, 15], [3, 9, 11, 16], [0, 5, 8, 13], [2, 6, 7, 14], [3, 5, 7, 12]]
abbrev G_E4_18 : SimpleGraph (Fin 18) := ofLists 18 A_E4_18 (by decide +kernel) (by decide +kernel)
def S_E4_18 : Finset (Fin 18) := univ.filter fun v => v.val < 12
theorem chk_E4_18_0 : ∀ r < 83, 0 * 83 + r < 18 → ∀ v < 18, 0 * 83 + r ≠ v →
    3 + 2 * (Jl A_E4_18 12 (0 * 83 + r) ∩ Jl A_E4_18 12 v).card ≤ (Jl A_E4_18 12 (0 * 83 + r)).card + (Jl A_E4_18 12 v).card := by decide +kernel
theorem code_E4_18 : IsCode G_E4_18 kERR S_E4_18 :=
  code_of_lists kERR (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 83 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_E4_18_0])
theorem good_E4_18 : Good kERR 4 18 12 :=
  good_of kERR 4 G_E4_18 S_E4_18 12 4 0 (fun v => ⟨([0, 6, 3, 0, 0, 15, 0, 17, 15, 4, 13, 2, 17, 4, 3, 0, 6, 3] : List ℕ).getD v.val 0 % 18,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 2, 1, 1, 2, 1, 3, 2, 2, 3, 3, 3, 2, 2, 1, 2, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_E4_18 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `ERR:IC`, `d = 4`, `n = 19` (detectors `0, …, 12`). -/
def A_E4_19 : List (List ℕ) := [[4, 10, 12, 13], [5, 7, 8, 17], [9, 11, 16, 17], [6, 8, 15, 16], [0, 11, 15, 18], [1, 6, 13, 16], [3, 5, 10, 11], [1, 9, 14, 15], [1, 3, 12, 18], [2, 7, 12, 13], [0, 6, 14, 18], [2, 4, 6, 14], [0, 8, 9, 17], [0, 5, 9, 18], [7, 10, 11, 17], [3, 4, 7, 16], [2, 3, 5, 15], [1, 2, 12, 14], [4, 8, 10, 13]]
abbrev G_E4_19 : SimpleGraph (Fin 19) := ofLists 19 A_E4_19 (by decide +kernel) (by decide +kernel)
def S_E4_19 : Finset (Fin 19) := univ.filter fun v => v.val < 13
theorem chk_E4_19_0 : ∀ r < 78, 0 * 78 + r < 19 → ∀ v < 19, 0 * 78 + r ≠ v →
    3 + 2 * (Jl A_E4_19 13 (0 * 78 + r) ∩ Jl A_E4_19 13 v).card ≤ (Jl A_E4_19 13 (0 * 78 + r)).card + (Jl A_E4_19 13 v).card := by decide +kernel
theorem code_E4_19 : IsCode G_E4_19 kERR S_E4_19 :=
  code_of_lists kERR (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 78 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_E4_19_0])
theorem good_E4_19 : Good kERR 4 19 13 :=
  good_of kERR 4 G_E4_19 S_E4_19 13 0 0 (fun v => ⟨([0, 8, 11, 15, 0, 6, 10, 15, 12, 12, 0, 4, 0, 18, 10, 4, 15, 12, 4] : List ℕ).getD v.val 0 % 19,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 3, 3, 1, 3, 2, 3, 2, 2, 1, 2, 1, 3, 2, 2, 3, 2, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_E4_19 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `ERR:IC`, `d = 4`, `n = 20` (detectors `0, …, 13`). -/
def A_E4_20 : List (List ℕ) := [[2, 8, 12, 14], [4, 5, 10, 17], [0, 9, 10, 15], [5, 9, 12, 19], [1, 11, 16, 19], [1, 3, 15, 16], [10, 11, 18, 19], [8, 11, 13, 18], [0, 7, 16, 17], [2, 3, 13, 16], [1, 2, 6, 14], [4, 6, 7, 15], [0, 3, 17, 18], [7, 9, 14, 17], [0, 10, 13, 19], [2, 5, 11, 18], [4, 5, 8, 9], [1, 8, 12, 13], [6, 7, 12, 15], [3, 4, 6, 14]]
abbrev G_E4_20 : SimpleGraph (Fin 20) := ofLists 20 A_E4_20 (by decide +kernel) (by decide +kernel)
def S_E4_20 : Finset (Fin 20) := univ.filter fun v => v.val < 14
theorem chk_E4_20_0 : ∀ r < 75, 0 * 75 + r < 20 → ∀ v < 20, 0 * 75 + r ≠ v →
    3 + 2 * (Jl A_E4_20 14 (0 * 75 + r) ∩ Jl A_E4_20 14 v).card ≤ (Jl A_E4_20 14 (0 * 75 + r)).card + (Jl A_E4_20 14 v).card := by decide +kernel
theorem code_E4_20 : IsCode G_E4_20 kERR S_E4_20 :=
  code_of_lists kERR (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 75 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_E4_20_0])
theorem good_E4_20 : Good kERR 4 20 14 :=
  good_of kERR 4 G_E4_20 S_E4_20 14 0 0 (fun v => ⟨([0, 10, 0, 12, 16, 15, 10, 8, 0, 2, 2, 15, 0, 9, 10, 2, 8, 8, 12, 3] : List ℕ).getD v.val 0 % 20,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 1, 2, 3, 3, 3, 2, 1, 2, 2, 3, 1, 3, 3, 2, 2, 2, 2, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_E4_20 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `ERR:IC`, `d = 4`, `n = 21` (detectors `0, …, 13`). -/
def A_E4_21 : List (List ℕ) := [[12, 13, 14, 19], [5, 8, 10, 14], [5, 12, 16, 19], [4, 5, 18, 20], [3, 7, 10, 19], [1, 2, 3, 15], [7, 9, 11, 17], [4, 6, 15, 20], [1, 13, 16, 17], [6, 12, 16, 20], [1, 4, 15, 17], [6, 13, 14, 18], [0, 2, 9, 18], [0, 8, 11, 17], [0, 1, 11, 20], [5, 7, 10, 16], [2, 8, 9, 15], [6, 8, 10, 13], [3, 11, 12, 19], [0, 2, 4, 18], [3, 7, 9, 14]]
abbrev G_E4_21 : SimpleGraph (Fin 21) := ofLists 21 A_E4_21 (by decide +kernel) (by decide +kernel)
def S_E4_21 : Finset (Fin 21) := univ.filter fun v => v.val < 14
theorem chk_E4_21_0 : ∀ r < 71, 0 * 71 + r < 21 → ∀ v < 21, 0 * 71 + r ≠ v →
    3 + 2 * (Jl A_E4_21 14 (0 * 71 + r) ∩ Jl A_E4_21 14 v).card ≤ (Jl A_E4_21 14 (0 * 71 + r)).card + (Jl A_E4_21 14 v).card := by decide +kernel
theorem code_E4_21 : IsCode G_E4_21 kERR S_E4_21 :=
  code_of_lists kERR (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 71 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_E4_21_0])
theorem good_E4_21 : Good kERR 4 21 14 :=
  good_of kERR 4 G_E4_21 S_E4_21 14 0 0 (fun v => ⟨([0, 8, 12, 18, 19, 2, 9, 4, 13, 12, 17, 13, 0, 0, 11, 5, 2, 13, 12, 0, 9] : List ℕ).getD v.val 0 % 21,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 2, 3, 2, 3, 3, 3, 2, 2, 3, 2, 1, 1, 3, 4, 3, 2, 2, 1, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_E4_21 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `ERR:IC`, `d = 4`, `n = 22` (detectors `0, …, 14`). -/
def A_E4_22 : List (List ℕ) := [[6, 10, 14, 15], [3, 4, 12, 19], [3, 10, 13, 18], [1, 2, 18, 20], [1, 8, 11, 16], [8, 9, 14, 19], [0, 8, 17, 19], [11, 12, 13, 15], [4, 5, 6, 18], [5, 10, 15, 20], [0, 2, 9, 16], [4, 7, 18, 21], [1, 7, 17, 20], [2, 7, 16, 21], [0, 5, 17, 21], [0, 7, 9, 19], [4, 10, 13, 21], [6, 12, 14, 20], [2, 3, 8, 11], [1, 5, 6, 15], [3, 9, 12, 17], [11, 13, 14, 16]]
abbrev G_E4_22 : SimpleGraph (Fin 22) := ofLists 22 A_E4_22 (by decide +kernel) (by decide +kernel)
def S_E4_22 : Finset (Fin 22) := univ.filter fun v => v.val < 15
theorem chk_E4_22_0 : ∀ r < 68, 0 * 68 + r < 22 → ∀ v < 22, 0 * 68 + r ≠ v →
    3 + 2 * (Jl A_E4_22 15 (0 * 68 + r) ∩ Jl A_E4_22 15 v).card ≤ (Jl A_E4_22 15 (0 * 68 + r)).card + (Jl A_E4_22 15 v).card := by decide +kernel
theorem code_E4_22 : IsCode G_E4_22 kERR S_E4_22 :=
  code_of_lists kERR (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 68 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_E4_22_0])
theorem good_E4_22 : Good kERR 4 22 15 :=
  good_of kERR 4 G_E4_22 S_E4_22 15 0 0 (fun v => ⟨([0, 19, 10, 2, 8, 14, 0, 12, 6, 10, 0, 21, 17, 2, 0, 19, 10, 6, 8, 6, 17, 14] : List ℕ).getD v.val 0 % 22,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 2, 3, 3, 2, 1, 4, 2, 2, 1, 3, 3, 3, 1, 3, 2, 2, 3, 2, 3, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_E4_22 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `ERR:IC`, `d = 4`, `n = 23` (detectors `0, …, 14`). -/
def A_E4_23 : List (List ℕ) := [[9, 10, 17, 22], [2, 5, 15, 18], [1, 6, 7, 21], [4, 9, 15, 19], [3, 13, 14, 21], [1, 8, 13, 17], [2, 10, 20, 22], [2, 12, 16, 18], [5, 12, 16, 22], [0, 3, 11, 20], [0, 6, 14, 15], [9, 12, 17, 21], [7, 8, 11, 19], [4, 5, 18, 19], [4, 10, 16, 20], [1, 3, 10, 17], [7, 8, 14, 22], [0, 5, 11, 15], [1, 7, 13, 19], [3, 12, 13, 18], [6, 9, 14, 21], [2, 4, 11, 20], [0, 6, 8, 16]]
abbrev G_E4_23 : SimpleGraph (Fin 23) := ofLists 23 A_E4_23 (by decide +kernel) (by decide +kernel)
def S_E4_23 : Finset (Fin 23) := univ.filter fun v => v.val < 15
theorem chk_E4_23_0 : ∀ r < 65, 0 * 65 + r < 23 → ∀ v < 23, 0 * 65 + r ≠ v →
    3 + 2 * (Jl A_E4_23 15 (0 * 65 + r) ∩ Jl A_E4_23 15 v).card ≤ (Jl A_E4_23 15 (0 * 65 + r)).card + (Jl A_E4_23 15 v).card := by decide +kernel
theorem code_E4_23 : IsCode G_E4_23 kERR S_E4_23 :=
  code_of_lists kERR (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 65 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_E4_23_0])
theorem good_E4_23 : Good kERR 4 23 15 :=
  good_of kERR 4 G_E4_23 S_E4_23 15 1 0 (fun v => ⟨([0, 5, 6, 9, 3, 17, 10, 16, 22, 0, 0, 9, 11, 5, 10, 10, 22, 0, 19, 3, 9, 11, 0] : List ℕ).getD v.val 0 % 23,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 3, 2, 3, 2, 2, 3, 2, 1, 1, 2, 3, 3, 2, 2, 2, 1, 4, 3, 2, 3, 1] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_E4_23 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `ERR:IC`, `d = 4`, `n = 24` (detectors `0, …, 15`). -/
def A_E4_24 : List (List ℕ) := [[2, 15, 18, 22], [6, 8, 10, 16], [0, 3, 5, 23], [2, 7, 16, 20], [13, 15, 17, 21], [2, 11, 17, 20], [1, 7, 21, 22], [3, 6, 12, 19], [1, 11, 18, 23], [12, 15, 16, 23], [1, 12, 14, 22], [5, 8, 13, 21], [7, 9, 10, 17], [4, 11, 14, 20], [10, 13, 18, 19], [0, 4, 9, 19], [1, 3, 9, 22], [4, 5, 12, 23], [0, 8, 14, 19], [7, 14, 15, 18], [3, 5, 13, 21], [4, 6, 11, 20], [0, 6, 10, 16], [2, 8, 9, 17]]
abbrev G_E4_24 : SimpleGraph (Fin 24) := ofLists 24 A_E4_24 (by decide +kernel) (by decide +kernel)
def S_E4_24 : Finset (Fin 24) := univ.filter fun v => v.val < 16
theorem chk_E4_24_0 : ∀ r < 62, 0 * 62 + r < 24 → ∀ v < 24, 0 * 62 + r ≠ v →
    3 + 2 * (Jl A_E4_24 16 (0 * 62 + r) ∩ Jl A_E4_24 16 v).card ≤ (Jl A_E4_24 16 (0 * 62 + r)).card + (Jl A_E4_24 16 v).card := by decide +kernel
theorem code_E4_24 : IsCode G_E4_24 kERR S_E4_24 :=
  code_of_lists kERR (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 62 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_E4_24_0])
theorem good_E4_24 : Good kERR 4 24 16 :=
  good_of kERR 4 G_E4_24 S_E4_24 16 1 0 (fun v => ⟨([0, 8, 0, 2, 15, 2, 22, 3, 18, 15, 22, 5, 9, 4, 18, 0, 22, 5, 0, 15, 3, 4, 0, 2] : List ℕ).getD v.val 0 % 24,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 1, 2, 2, 2, 2, 3, 2, 2, 2, 3, 3, 3, 2, 1, 2, 3, 1, 2, 3, 3, 1, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_E4_24 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `ERR:IC`, `d = 4`, `n = 25` (detectors `0, …, 16`). -/
def A_E4_25 : List (List ℕ) := [[8, 10, 11, 16], [6, 7, 15, 19], [5, 7, 14, 23], [4, 8, 13, 19], [3, 9, 11, 19], [2, 15, 16, 21], [1, 12, 14, 21], [1, 2, 20, 22], [0, 3, 20, 24], [4, 14, 17, 23], [0, 13, 22, 23], [0, 4, 17, 21], [6, 13, 18, 24], [3, 10, 12, 20], [2, 6, 9, 24], [1, 5, 17, 18], [0, 5, 18, 22], [9, 11, 15, 21], [12, 15, 16, 24], [1, 3, 4, 22], [7, 8, 13, 23], [5, 6, 11, 17], [7, 10, 16, 19], [2, 9, 10, 20], [8, 12, 14, 18]]
abbrev G_E4_25 : SimpleGraph (Fin 25) := ofLists 25 A_E4_25 (by decide +kernel) (by decide +kernel)
def S_E4_25 : Finset (Fin 25) := univ.filter fun v => v.val < 17
theorem chk_E4_25_0 : ∀ r < 60, 0 * 60 + r < 25 → ∀ v < 25, 0 * 60 + r ≠ v →
    3 + 2 * (Jl A_E4_25 17 (0 * 60 + r) ∩ Jl A_E4_25 17 v).card ≤ (Jl A_E4_25 17 (0 * 60 + r)).card + (Jl A_E4_25 17 v).card := by decide +kernel
theorem code_E4_25 : IsCode G_E4_25 kERR S_E4_25 :=
  code_of_lists kERR (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 60 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_E4_25_0])
theorem good_E4_25 : Good kERR 4 25 17 :=
  good_of kERR 4 G_E4_25 S_E4_25 17 9 0 (fun v => ⟨([0, 19, 23, 8, 11, 16, 21, 20, 0, 23, 0, 0, 24, 10, 24, 17, 0, 11, 16, 3, 8, 11, 10, 10, 8] : List ℕ).getD v.val 0 % 25,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 4, 3, 2, 2, 2, 3, 3, 1, 3, 1, 1, 3, 2, 3, 3, 1, 2, 2, 3, 2, 2, 2, 2, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_E4_25 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `ERR:IC`, `d = 4`, `n = 26` (detectors `0, …, 17`). -/
def A_E4_26 : List (List ℕ) := [[11, 16, 17, 21], [2, 6, 13, 20], [1, 10, 14, 25], [4, 11, 15, 25], [3, 13, 20, 23], [6, 8, 15, 16], [1, 5, 18, 19], [8, 10, 20, 21], [5, 7, 17, 25], [10, 13, 23, 24], [2, 7, 9, 22], [0, 3, 19, 23], [13, 17, 18, 21], [1, 4, 9, 12], [2, 16, 18, 22], [3, 5, 22, 24], [0, 5, 14, 19], [0, 8, 12, 24], [6, 12, 14, 25], [6, 11, 16, 22], [1, 4, 7, 24], [0, 7, 12, 23], [10, 14, 15, 19], [4, 9, 11, 21], [9, 15, 17, 20], [2, 3, 8, 18]]
abbrev G_E4_26 : SimpleGraph (Fin 26) := ofLists 26 A_E4_26 (by decide +kernel) (by decide +kernel)
def S_E4_26 : Finset (Fin 26) := univ.filter fun v => v.val < 18
theorem chk_E4_26_0 : ∀ r < 57, 0 * 57 + r < 26 → ∀ v < 26, 0 * 57 + r ≠ v →
    3 + 2 * (Jl A_E4_26 18 (0 * 57 + r) ∩ Jl A_E4_26 18 v).card ≤ (Jl A_E4_26 18 (0 * 57 + r)).card + (Jl A_E4_26 18 v).card := by decide +kernel
theorem code_E4_26 : IsCode G_E4_26 kERR S_E4_26 :=
  code_of_lists kERR (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 57 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_E4_26_0])
theorem good_E4_26 : Good kERR 4 26 18 :=
  good_of kERR 4 G_E4_26 S_E4_26 18 6 0 (fun v => ⟨([0, 6, 14, 11, 3, 16, 19, 21, 17, 23, 7, 0, 17, 12, 16, 3, 0, 0, 14, 11, 24, 0, 19, 11, 17, 3] : List ℕ).getD v.val 0 % 26,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 4, 3, 2, 3, 2, 3, 2, 2, 3, 3, 1, 2, 3, 2, 3, 1, 1, 3, 2, 3, 1, 3, 2, 2, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_E4_26 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `ERR:IC`, `d = 4`, `n = 27` (detectors `0, …, 17`). -/
def A_E4_27 : List (List ℕ) := [[8, 15, 19, 22], [12, 16, 22, 25], [4, 9, 13, 18], [8, 11, 21, 26], [2, 12, 23, 26], [7, 12, 24, 25], [8, 13, 21, 23], [5, 9, 13, 26], [0, 3, 6, 20], [2, 7, 20, 22], [15, 16, 19, 20], [3, 14, 17, 25], [1, 4, 5, 19], [2, 6, 7, 24], [11, 15, 21, 23], [0, 10, 14, 18], [1, 10, 17, 21], [11, 16, 18, 24], [2, 15, 17, 24], [0, 10, 12, 22], [8, 9, 10, 23], [3, 6, 14, 16], [0, 1, 9, 19], [4, 6, 14, 20], [5, 13, 17, 18], [1, 5, 11, 26], [3, 4, 7, 25]]
abbrev G_E4_27 : SimpleGraph (Fin 27) := ofLists 27 A_E4_27 (by decide +kernel) (by decide +kernel)
def S_E4_27 : Finset (Fin 27) := univ.filter fun v => v.val < 18
theorem chk_E4_27_0 : ∀ r < 55, 0 * 55 + r < 27 → ∀ v < 27, 0 * 55 + r ≠ v →
    3 + 2 * (Jl A_E4_27 18 (0 * 55 + r) ∩ Jl A_E4_27 18 v).card ≤ (Jl A_E4_27 18 (0 * 55 + r)).card + (Jl A_E4_27 18 v).card := by decide +kernel
theorem code_E4_27 : IsCode G_E4_27 kERR S_E4_27 :=
  code_of_lists kERR (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 55 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_E4_27_0])
theorem good_E4_27 : Good kERR 4 27 18 :=
  good_of kERR 4 G_E4_27 S_E4_27 18 2 0 (fun v => ⟨([0, 22, 9, 8, 12, 12, 8, 9, 0, 22, 15, 3, 19, 6, 15, 0, 10, 18, 15, 0, 8, 3, 0, 6, 18, 1, 3] : List ℕ).getD v.val 0 % 27,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 3, 2, 3, 3, 2, 3, 1, 2, 2, 3, 2, 3, 2, 1, 3, 3, 2, 1, 2, 3, 1, 3, 3, 3, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_E4_27 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `ERR:IC`, `d = 4`, `n = 28` (detectors `0, …, 18`). -/
def A_E4_28 : List (List ℕ) := [[4, 5, 10, 20], [6, 14, 18, 25], [3, 11, 20, 22], [2, 8, 9, 25], [0, 14, 21, 27], [0, 17, 22, 25], [1, 12, 15, 27], [12, 14, 16, 19], [3, 17, 24, 27], [3, 13, 18, 23], [0, 11, 19, 21], [2, 10, 13, 26], [6, 7, 20, 25], [9, 11, 16, 24], [1, 4, 7, 26], [6, 17, 23, 26], [7, 13, 22, 23], [5, 8, 15, 19], [1, 9, 21, 24], [7, 10, 17, 27], [0, 2, 12, 22], [4, 10, 18, 23], [2, 5, 16, 20], [9, 15, 16, 21], [8, 13, 18, 26], [1, 3, 5, 12], [11, 14, 15, 24], [4, 6, 8, 19]]
abbrev G_E4_28 : SimpleGraph (Fin 28) := ofLists 28 A_E4_28 (by decide +kernel) (by decide +kernel)
def S_E4_28 : Finset (Fin 28) := univ.filter fun v => v.val < 19
theorem chk_E4_28_0 : ∀ r < 53, 0 * 53 + r < 28 → ∀ v < 28, 0 * 53 + r ≠ v →
    3 + 2 * (Jl A_E4_28 19 (0 * 53 + r) ∩ Jl A_E4_28 19 v).card ≤ (Jl A_E4_28 19 (0 * 53 + r)).card + (Jl A_E4_28 19 v).card := by decide +kernel
theorem code_E4_28 : IsCode G_E4_28 kERR S_E4_28 :=
  code_of_lists kERR (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 53 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_E4_28_0])
theorem good_E4_28 : Good kERR 4 28 19 :=
  good_of kERR 4 G_E4_28 S_E4_28 19 7 0 (fun v => ⟨([0, 14, 20, 25, 0, 0, 27, 14, 27, 18, 0, 10, 20, 11, 4, 17, 22, 5, 21, 10, 0, 4, 5, 21, 26, 5, 14, 4] : List ℕ).getD v.val 0 % 28,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 2, 3, 1, 1, 3, 3, 3, 4, 1, 2, 2, 3, 2, 3, 3, 2, 3, 2, 1, 2, 2, 3, 4, 2, 3, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_E4_28 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `ERR:IC`, `d = 4`, `n = 29` (detectors `0, …, 18`). -/
def A_E4_29 : List (List ℕ) := [[4, 11, 16, 22], [6, 9, 15, 25], [4, 5, 8, 20], [10, 17, 19, 26], [0, 2, 19, 23], [2, 16, 21, 28], [1, 16, 22, 26], [9, 13, 18, 23], [2, 14, 22, 24], [1, 7, 24, 28], [3, 12, 18, 20], [0, 17, 23, 27], [10, 14, 25, 27], [7, 14, 20, 25], [8, 12, 13, 21], [1, 17, 19, 28], [0, 5, 6, 27], [3, 11, 15, 21], [7, 10, 24, 26], [3, 4, 15, 20], [2, 10, 13, 19], [5, 14, 17, 22], [0, 6, 8, 21], [4, 7, 11, 26], [8, 9, 18, 28], [1, 12, 13, 27], [3, 6, 18, 23], [11, 12, 16, 25], [5, 9, 15, 24]]
abbrev G_E4_29 : SimpleGraph (Fin 29) := ofLists 29 A_E4_29 (by decide +kernel) (by decide +kernel)
def S_E4_29 : Finset (Fin 29) := univ.filter fun v => v.val < 19
theorem chk_E4_29_0 : ∀ r < 51, 0 * 51 + r < 29 → ∀ v < 29, 0 * 51 + r ≠ v →
    3 + 2 * (Jl A_E4_29 19 (0 * 51 + r) ∩ Jl A_E4_29 19 v).card ≤ (Jl A_E4_29 19 (0 * 51 + r)).card + (Jl A_E4_29 19 v).card := by decide +kernel
theorem code_E4_29 : IsCode G_E4_29 kERR S_E4_29 :=
  code_of_lists kERR (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 51 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_E4_29_0])
theorem good_E4_29 : Good kERR 4 29 19 :=
  good_of kERR 4 G_E4_29 S_E4_29 19 3 0 (fun v => ⟨([0, 6, 4, 17, 0, 16, 16, 23, 22, 7, 20, 0, 27, 20, 8, 19, 0, 11, 7, 4, 2, 22, 0, 4, 8, 27, 23, 11, 5] : List ℕ).getD v.val 0 % 29,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 2, 3, 1, 2, 2, 3, 2, 4, 4, 1, 3, 4, 3, 3, 1, 2, 4, 2, 3, 2, 1, 2, 3, 3, 3, 2, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_E4_29 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `ERR:IC`, `d = 4`, `n = 30` (detectors `0, …, 19`). -/
def A_E4_30 : List (List ℕ) := [[5, 10, 14, 20], [14, 17, 21, 25], [8, 9, 23, 25], [9, 12, 19, 21], [10, 14, 19, 26], [0, 7, 22, 29], [9, 16, 20, 22], [5, 13, 18, 26], [2, 11, 12, 26], [2, 3, 6, 29], [0, 4, 21, 24], [8, 15, 17, 27], [3, 8, 27, 28], [7, 16, 20, 29], [0, 1, 4, 27], [11, 16, 25, 28], [6, 13, 15, 23], [1, 11, 18, 23], [7, 17, 24, 28], [3, 4, 22, 24], [0, 6, 13, 23], [1, 3, 10, 28], [5, 6, 19, 25], [2, 16, 17, 20], [10, 18, 19, 27], [1, 2, 15, 22], [4, 7, 8, 29], [11, 12, 14, 24], [12, 15, 18, 21], [5, 9, 13, 26]]
abbrev G_E4_30 : SimpleGraph (Fin 30) := ofLists 30 A_E4_30 (by decide +kernel) (by decide +kernel)
def S_E4_30 : Finset (Fin 30) := univ.filter fun v => v.val < 20
theorem chk_E4_30_0 : ∀ r < 50, 0 * 50 + r < 30 → ∀ v < 30, 0 * 50 + r ≠ v →
    3 + 2 * (Jl A_E4_30 20 (0 * 50 + r) ∩ Jl A_E4_30 20 v).card ≤ (Jl A_E4_30 20 (0 * 50 + r)).card + (Jl A_E4_30 20 v).card := by decide +kernel
theorem code_E4_30 : IsCode G_E4_30 kERR S_E4_30 :=
  code_of_lists kERR (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 50 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_E4_30_0])
theorem good_E4_30 : Good kERR 4 30 20 :=
  good_of kERR 4 G_E4_30 S_E4_30 20 0 0 (fun v => ⟨([0, 14, 25, 21, 10, 0, 22, 5, 26, 29, 0, 27, 27, 7, 0, 25, 13, 1, 7, 22, 13, 10, 5, 17, 10, 22, 7, 14, 21, 5] : List ℕ).getD v.val 0 % 30,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 4, 3, 2, 1, 3, 2, 4, 3, 1, 3, 3, 3, 1, 4, 4, 3, 3, 3, 4, 2, 2, 4, 2, 3, 3, 2, 3, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_E4_30 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `ERR:IC`, `d = 4`, `n = 31` (detectors `0, …, 20`). -/
def A_E4_31 : List (List ℕ) := [[5, 6, 16, 26], [16, 19, 26, 30], [17, 20, 21, 25], [11, 19, 25, 28], [12, 14, 22, 29], [0, 17, 25, 29], [0, 9, 22, 27], [11, 15, 24, 30], [12, 17, 23, 26], [6, 18, 20, 27], [15, 19, 21, 23], [3, 7, 12, 21], [4, 8, 11, 21], [14, 16, 23, 30], [4, 13, 18, 28], [7, 10, 20, 28], [0, 1, 13, 24], [2, 5, 8, 27], [9, 14, 24, 29], [1, 3, 10, 27], [2, 9, 15, 22], [2, 10, 11, 12], [4, 6, 20, 26], [8, 10, 13, 29], [7, 16, 18, 30], [2, 3, 5, 28], [0, 1, 8, 22], [6, 9, 17, 19], [3, 14, 15, 25], [4, 5, 18, 23], [1, 7, 13, 24]]
abbrev G_E4_31 : SimpleGraph (Fin 31) := ofLists 31 A_E4_31 (by decide +kernel) (by decide +kernel)
def S_E4_31 : Finset (Fin 31) := univ.filter fun v => v.val < 21
theorem chk_E4_31_0 : ∀ r < 48, 0 * 48 + r < 31 → ∀ v < 31, 0 * 48 + r ≠ v →
    3 + 2 * (Jl A_E4_31 21 (0 * 48 + r) ∩ Jl A_E4_31 21 v).card ≤ (Jl A_E4_31 21 (0 * 48 + r)).card + (Jl A_E4_31 21 v).card := by decide +kernel
theorem code_E4_31 : IsCode G_E4_31 kERR S_E4_31 :=
  code_of_lists kERR (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 48 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_E4_31_0])
theorem good_E4_31 : Good kERR 4 31 21 :=
  good_of kERR 4 G_E4_31 S_E4_31 21 2 0 (fun v => ⟨([0, 16, 17, 25, 29, 0, 0, 24, 26, 6, 23, 3, 8, 16, 13, 28, 0, 5, 29, 27, 9, 12, 6, 29, 16, 5, 0, 6, 25, 5, 1] : List ℕ).getD v.val 0 % 31,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 3, 3, 3, 1, 1, 3, 2, 2, 4, 4, 3, 2, 3, 4, 1, 2, 3, 3, 3, 4, 2, 3, 2, 2, 1, 2, 3, 2, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_E4_31 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `ERR:IC`, `d = 4`, `n = 32` (detectors `0, …, 21`). -/
def A_E4_32 : List (List ℕ) := [[4, 12, 13, 27], [3, 13, 23, 26], [7, 11, 16, 25], [1, 11, 19, 30], [0, 15, 18, 30], [7, 13, 24, 27], [9, 15, 21, 29], [2, 5, 17, 28], [10, 17, 20, 25], [6, 20, 23, 31], [8, 16, 19, 21], [2, 3, 26, 29], [0, 20, 24, 31], [0, 1, 5, 31], [16, 20, 22, 29], [4, 6, 22, 28], [2, 10, 14, 25], [7, 8, 27, 30], [4, 19, 24, 26], [3, 10, 18, 22], [8, 9, 12, 14], [6, 10, 23, 28], [14, 15, 19, 27], [1, 9, 21, 29], [5, 12, 18, 25], [2, 8, 16, 24], [1, 11, 18, 28], [0, 5, 17, 22], [7, 15, 21, 26], [6, 11, 14, 23], [3, 4, 17, 31], [9, 12, 13, 30]]
abbrev G_E4_32 : SimpleGraph (Fin 32) := ofLists 32 A_E4_32 (by decide +kernel) (by decide +kernel)
def S_E4_32 : Finset (Fin 32) := univ.filter fun v => v.val < 22
theorem chk_E4_32_0 : ∀ r < 46, 0 * 46 + r < 32 → ∀ v < 32, 0 * 46 + r ≠ v →
    3 + 2 * (Jl A_E4_32 22 (0 * 46 + r) ∩ Jl A_E4_32 22 v).card ≤ (Jl A_E4_32 22 (0 * 46 + r)).card + (Jl A_E4_32 22 v).card := by decide +kernel
theorem code_E4_32 : IsCode G_E4_32 kERR S_E4_32 :=
  code_of_lists kERR (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 46 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_E4_32_0])
theorem good_E4_32 : Good kERR 4 32 22 :=
  good_of kERR 4 G_E4_32 S_E4_32 22 14 0 (fun v => ⟨([0, 13, 25, 30, 0, 13, 15, 5, 20, 20, 19, 26, 0, 0, 20, 4, 14, 27, 4, 18, 12, 6, 27, 1, 12, 24, 18, 0, 15, 6, 4, 12] : List ℕ).getD v.val 0 % 32,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 4, 3, 1, 2, 3, 3, 3, 3, 4, 4, 1, 1, 3, 2, 4, 2, 2, 3, 2, 4, 2, 3, 2, 3, 3, 1, 3, 4, 2, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_E4_32 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `ERR:IC`, `d = 4`, `n = 33` (detectors `0, …, 21`). -/
def A_E4_33 : List (List ℕ) := [[10, 12, 26, 30], [9, 21, 25, 31], [11, 19, 26, 31], [13, 21, 23, 29], [6, 18, 22, 32], [7, 13, 28, 29], [4, 12, 14, 28], [5, 8, 15, 31], [7, 10, 23, 25], [1, 10, 20, 24], [0, 8, 9, 32], [2, 14, 17, 25], [0, 6, 16, 22], [3, 5, 17, 27], [6, 11, 29, 32], [7, 21, 22, 31], [12, 18, 24, 28], [11, 13, 24, 30], [4, 16, 19, 27], [2, 18, 20, 30], [9, 19, 23, 27], [1, 3, 15, 26], [4, 12, 15, 24], [3, 8, 20, 27], [9, 16, 17, 22], [1, 8, 11, 29], [0, 2, 21, 28], [13, 18, 20, 23], [5, 6, 16, 26], [3, 5, 14, 25], [0, 17, 19, 32], [1, 2, 7, 15], [4, 10, 14, 30]]
abbrev G_E4_33 : SimpleGraph (Fin 33) := ofLists 33 A_E4_33 (by decide +kernel) (by decide +kernel)
def S_E4_33 : Finset (Fin 33) := univ.filter fun v => v.val < 22
theorem chk_E4_33_0 : ∀ r < 45, 0 * 45 + r < 33 → ∀ v < 33, 0 * 45 + r ≠ v →
    3 + 2 * (Jl A_E4_33 22 (0 * 45 + r) ∩ Jl A_E4_33 22 v).card ≤ (Jl A_E4_33 22 (0 * 45 + r)).card + (Jl A_E4_33 22 v).card := by decide +kernel
theorem code_E4_33 : IsCode G_E4_33 kERR S_E4_33 :=
  code_of_lists kERR (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 45 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_E4_33_0])
theorem good_E4_33 : Good kERR 4 33 22 :=
  good_of kERR 4 G_E4_33 S_E4_33 22 4 0 (fun v => ⟨([0, 9, 26, 21, 32, 28, 12, 8, 10, 10, 0, 2, 0, 17, 32, 22, 12, 30, 16, 30, 9, 26, 12, 8, 9, 8, 0, 23, 26, 25, 0, 2, 10] : List ℕ).getD v.val 0 % 33,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 2, 3, 3, 3, 2, 3, 2, 2, 1, 3, 1, 3, 3, 3, 2, 2, 3, 2, 3, 2, 2, 3, 3, 3, 1, 4, 2, 4, 1, 3, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_E4_33 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `ERR:IC`, `d = 4`, `n = 34` (detectors `0, …, 22`). -/
def A_E4_34 : List (List ℕ) := [[8, 12, 23, 28], [12, 19, 25, 29], [19, 21, 27, 32], [8, 15, 26, 33], [13, 17, 24, 31], [8, 16, 28, 32], [12, 13, 24, 28], [9, 18, 24, 33], [0, 3, 5, 31], [7, 15, 19, 30], [18, 19, 26, 27], [15, 16, 30, 32], [0, 1, 6, 32], [4, 6, 14, 33], [13, 22, 25, 30], [3, 9, 11, 29], [5, 11, 22, 27], [4, 18, 20, 25], [7, 10, 17, 29], [1, 2, 9, 10], [17, 21, 23, 26], [2, 20, 22, 31], [14, 16, 21, 23], [0, 20, 22, 29], [4, 6, 7, 25], [1, 14, 17, 24], [3, 10, 20, 28], [2, 10, 16, 30], [0, 5, 6, 26], [1, 15, 18, 23], [9, 11, 14, 27], [4, 8, 21, 33], [2, 5, 11, 12], [3, 7, 13, 31]]
abbrev G_E4_34 : SimpleGraph (Fin 34) := ofLists 34 A_E4_34 (by decide +kernel) (by decide +kernel)
def S_E4_34 : Finset (Fin 34) := univ.filter fun v => v.val < 23
theorem chk_E4_34_0 : ∀ r < 44, 0 * 44 + r < 34 → ∀ v < 34, 0 * 44 + r ≠ v →
    3 + 2 * (Jl A_E4_34 23 (0 * 44 + r) ∩ Jl A_E4_34 23 v).card ≤ (Jl A_E4_34 23 (0 * 44 + r)).card + (Jl A_E4_34 23 v).card := by decide +kernel
theorem code_E4_34 : IsCode G_E4_34 kERR S_E4_34 :=
  code_of_lists kERR (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 44 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_E4_34_0])
theorem good_E4_34 : Good kERR 4 34 23 :=
  good_of kERR 4 G_E4_34 S_E4_34 23 0 0 (fun v => ⟨([0, 12, 32, 8, 31, 8, 12, 33, 0, 15, 26, 32, 0, 6, 25, 3, 5, 4, 29, 1, 26, 31, 16, 29, 6, 1, 28, 16, 0, 1, 11, 8, 12, 3] : List ℕ).getD v.val 0 % 34,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 3, 2, 3, 2, 2, 4, 1, 4, 3, 3, 1, 3, 4, 3, 3, 4, 4, 3, 3, 3, 4, 4, 3, 3, 2, 4, 1, 3, 4, 2, 2, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_E4_34 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `ERR:IC`, `d = 4`, `n = 35` (detectors `0, …, 22`). -/
def A_E4_35 : List (List ℕ) := [[8, 19, 27, 33], [10, 14, 17, 32], [13, 17, 24, 26], [6, 16, 22, 23], [9, 18, 20, 26], [7, 19, 27, 30], [3, 7, 31, 32], [5, 6, 12, 24], [0, 10, 12, 34], [4, 21, 24, 28], [1, 8, 26, 31], [13, 19, 25, 32], [7, 8, 23, 30], [2, 11, 18, 23], [1, 15, 20, 33], [14, 21, 28, 29], [3, 21, 29, 30], [1, 2, 22, 34], [4, 13, 28, 33], [0, 5, 11, 31], [4, 14, 25, 27], [9, 15, 16, 34], [3, 17, 25, 29], [3, 12, 13, 29], [2, 7, 9, 27], [11, 20, 22, 26], [2, 4, 10, 25], [0, 5, 20, 24], [9, 15, 18, 33], [15, 16, 22, 23], [5, 12, 16, 34], [6, 10, 19, 32], [1, 6, 11, 31], [0, 14, 18, 28], [8, 17, 21, 30]]
abbrev G_E4_35 : SimpleGraph (Fin 35) := ofLists 35 A_E4_35 (by decide +kernel) (by decide +kernel)
def S_E4_35 : Finset (Fin 35) := univ.filter fun v => v.val < 23
theorem chk_E4_35_0 : ∀ r < 42, 0 * 42 + r < 35 → ∀ v < 35, 0 * 42 + r ≠ v →
    3 + 2 * (Jl A_E4_35 23 (0 * 42 + r) ∩ Jl A_E4_35 23 v).card ≤ (Jl A_E4_35 23 (0 * 42 + r)).card + (Jl A_E4_35 23 v).card := by decide +kernel
theorem code_E4_35 : IsCode G_E4_35 kERR S_E4_35 :=
  code_of_lists kERR (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 42 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_E4_35_0])
theorem good_E4_35 : Good kERR 4 35 23 :=
  good_of kERR 4 G_E4_35 S_E4_35 23 3 0 (fun v => ⟨([0, 10, 24, 6, 20, 19, 31, 12, 0, 24, 8, 19, 8, 11, 33, 14, 30, 34, 33, 0, 27, 34, 17, 12, 27, 11, 10, 0, 33, 23, 12, 19, 11, 0, 8] : List ℕ).getD v.val 0 % 35,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 3, 4, 3, 2, 3, 3, 1, 3, 2, 2, 2, 3, 2, 3, 4, 3, 2, 1, 2, 3, 4, 3, 2, 3, 3, 1, 2, 4, 3, 2, 3, 1, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_E4_35 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `ERR:IC`, `d = 4`, `n = 10` (detectors `0, …, 6`). -/
def A_E4_10 : List (List ℕ) := [[1, 2, 6, 9], [0, 3, 5, 9], [0, 5, 7, 8], [1, 4, 6, 7], [3, 5, 8, 9], [1, 2, 4, 7], [0, 3, 7, 8], [2, 3, 5, 6], [2, 4, 6, 9], [0, 1, 4, 8]]
abbrev G_E4_10 : SimpleGraph (Fin 10) := ofLists 10 A_E4_10 (by decide +kernel) (by decide +kernel)
def S_E4_10 : Finset (Fin 10) := univ.filter fun v => v.val < 7
theorem chk_E4_10_0 : ∀ r < 150, 0 * 150 + r < 10 → ∀ v < 10, 0 * 150 + r ≠ v →
    3 + 2 * (Jl A_E4_10 7 (0 * 150 + r) ∩ Jl A_E4_10 7 v).card ≤ (Jl A_E4_10 7 (0 * 150 + r)).card + (Jl A_E4_10 7 v).card := by decide +kernel
theorem code_E4_10 : IsCode G_E4_10 kERR S_E4_10 :=
  code_of_lists kERR (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 150 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_E4_10_0])
theorem good_E4_10 : Good kERR 4 10 7 :=
  good_of kERR 4 G_E4_10 S_E4_10 7 2 0 (fun v => ⟨([0, 0, 0, 1, 9, 1, 0, 6, 2, 0] : List ℕ).getD v.val 0 % 10,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 1, 1, 2, 2, 2, 1, 2, 2, 1] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_E4_10 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `ERR:IC`, `d = 4`, `n = 11` (detectors `0, …, 7`). -/
def A_E4_11 : List (List ℕ) := [[3, 4, 6, 8], [2, 6, 9, 10], [1, 5, 7, 8], [0, 5, 9, 10], [0, 5, 7, 10], [2, 3, 4, 9], [0, 1, 7, 9], [2, 4, 6, 8], [0, 2, 7, 10], [1, 3, 5, 6], [1, 3, 4, 8]]
abbrev G_E4_11 : SimpleGraph (Fin 11) := ofLists 11 A_E4_11 (by decide +kernel) (by decide +kernel)
def S_E4_11 : Finset (Fin 11) := univ.filter fun v => v.val < 8
theorem chk_E4_11_0 : ∀ r < 136, 0 * 136 + r < 11 → ∀ v < 11, 0 * 136 + r ≠ v →
    3 + 2 * (Jl A_E4_11 8 (0 * 136 + r) ∩ Jl A_E4_11 8 v).card ≤ (Jl A_E4_11 8 (0 * 136 + r)).card + (Jl A_E4_11 8 v).card := by decide +kernel
theorem code_E4_11 : IsCode G_E4_11 kERR S_E4_11 :=
  code_of_lists kERR (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 136 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_E4_11_0])
theorem good_E4_11 : Good kERR 4 11 8 :=
  good_of kERR 4 G_E4_11 S_E4_11 8 0 0 (fun v => ⟨([0, 6, 5, 0, 0, 3, 0, 4, 10, 3, 3] : List ℕ).getD v.val 0 % 11,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 3, 1, 1, 2, 1, 2, 3, 2, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_E4_11 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `RED:IC`, `d = 5`, `n = 14` (detectors `0, …, 5`). -/
def A_R5_14 : List (List ℕ) := [[1, 6, 11, 12, 13], [0, 2, 5, 7, 13], [1, 8, 9, 11, 12], [5, 6, 10, 12, 13], [5, 7, 9, 10, 13], [1, 3, 4, 8, 12], [0, 3, 7, 9, 10], [1, 4, 6, 9, 11], [2, 5, 9, 10, 11], [2, 4, 6, 7, 8], [3, 4, 6, 8, 12], [0, 2, 7, 8, 13], [0, 2, 3, 5, 10], [0, 1, 3, 4, 11]]
abbrev G_R5_14 : SimpleGraph (Fin 14) := ofLists 14 A_R5_14 (by decide +kernel) (by decide +kernel)
def S_R5_14 : Finset (Fin 14) := univ.filter fun v => v.val < 6
theorem chk_R5_14_0 : ∀ r < 107, 0 * 107 + r < 14 → ∀ v < 14, 0 * 107 + r ≠ v →
    2 + 2 * (Jl A_R5_14 6 (0 * 107 + r) ∩ Jl A_R5_14 6 v).card ≤ (Jl A_R5_14 6 (0 * 107 + r)).card + (Jl A_R5_14 6 v).card := by decide +kernel
theorem code_R5_14 : IsCode G_R5_14 kRED S_R5_14 :=
  code_of_lists kRED (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 107 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_R5_14_0])
theorem good_R5_14 : Good kRED 5 14 6 :=
  good_of kRED 5 G_R5_14 S_R5_14 6 0 0 (fun v => ⟨([0, 0, 1, 12, 13, 1, 7, 1, 11, 2, 12, 0, 0, 0] : List ℕ).getD v.val 0 % 14,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 1, 2, 2, 2, 2, 3, 2, 2, 3, 2, 1, 1, 1] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_R5_14 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `RED:IC`, `d = 5`, `n = 16` (detectors `0, …, 5`). -/
def A_R5_16 : List (List ℕ) := [[2, 11, 12, 13, 15], [2, 7, 8, 9, 15], [0, 1, 4, 6, 14], [4, 8, 10, 12, 14], [2, 3, 5, 7, 11], [4, 6, 9, 10, 13], [2, 5, 10, 12, 13], [1, 4, 11, 13, 15], [1, 3, 9, 11, 15], [1, 5, 8, 11, 13], [3, 5, 6, 12, 14], [0, 4, 7, 8, 9], [0, 3, 6, 10, 14], [0, 5, 6, 7, 9], [2, 3, 10, 12, 15], [0, 1, 7, 8, 14]]
abbrev G_R5_16 : SimpleGraph (Fin 16) := ofLists 16 A_R5_16 (by decide +kernel) (by decide +kernel)
def S_R5_16 : Finset (Fin 16) := univ.filter fun v => v.val < 6
theorem chk_R5_16_0 : ∀ r < 93, 0 * 93 + r < 16 → ∀ v < 16, 0 * 93 + r ≠ v →
    2 + 2 * (Jl A_R5_16 6 (0 * 93 + r) ∩ Jl A_R5_16 6 v).card ≤ (Jl A_R5_16 6 (0 * 93 + r)).card + (Jl A_R5_16 6 v).card := by decide +kernel
theorem code_R5_16 : IsCode G_R5_16 kRED S_R5_16 :=
  code_of_lists kRED (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 93 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_R5_16_0])
theorem good_R5_16 : Good kRED 5 16 6 :=
  good_of kRED 5 G_R5_16 S_R5_16 6 2 0 (fun v => ⟨([0, 2, 0, 12, 2, 13, 12, 11, 11, 11, 12, 0, 0, 0, 2, 0] : List ℕ).getD v.val 0 % 16,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 2, 1] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_R5_16 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `RED:IC`, `d = 5`, `n = 18` (detectors `0, …, 6`). -/
def A_R5_18 : List (List ℕ) := [[3, 7, 10, 15, 16], [3, 7, 11, 12, 13], [4, 9, 13, 16, 17], [0, 1, 4, 5, 8], [2, 3, 6, 8, 15], [3, 9, 12, 14, 15], [4, 10, 11, 14, 17], [0, 1, 8, 11, 12], [3, 4, 7, 9, 16], [2, 5, 8, 10, 13], [0, 6, 9, 16, 17], [1, 6, 7, 14, 17], [1, 5, 7, 14, 15], [1, 2, 9, 15, 17], [5, 6, 11, 12, 16], [0, 4, 5, 12, 13], [0, 2, 8, 10, 14], [2, 6, 10, 11, 13]]
abbrev G_R5_18 : SimpleGraph (Fin 18) := ofLists 18 A_R5_18 (by decide +kernel) (by decide +kernel)
def S_R5_18 : Finset (Fin 18) := univ.filter fun v => v.val < 7
theorem chk_R5_18_0 : ∀ r < 83, 0 * 83 + r < 18 → ∀ v < 18, 0 * 83 + r ≠ v →
    2 + 2 * (Jl A_R5_18 7 (0 * 83 + r) ∩ Jl A_R5_18 7 v).card ≤ (Jl A_R5_18 7 (0 * 83 + r)).card + (Jl A_R5_18 7 v).card := by decide +kernel
theorem code_R5_18 : IsCode G_R5_18 kRED S_R5_18 :=
  code_of_lists kRED (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 83 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_R5_18_0])
theorem good_R5_18 : Good kRED 5 18 7 :=
  good_of kRED 5 G_R5_18 S_R5_18 7 0 0 (fun v => ⟨([0, 3, 16, 0, 3, 3, 10, 1, 3, 10, 0, 1, 15, 15, 16, 0, 0, 10] : List ℕ).getD v.val 0 % 18,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 2, 1, 2, 2, 2, 3, 2, 2, 1, 3, 2, 2, 2, 1, 1, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_R5_18 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `RED:IC`, `d = 5`, `n = 20` (detectors `0, …, 7`). -/
def A_R5_20 : List (List ℕ) := [[3, 6, 8, 14, 17], [6, 9, 10, 11, 19], [3, 5, 8, 16, 19], [0, 2, 7, 10, 18], [5, 6, 11, 12, 18], [2, 4, 9, 14, 15], [0, 1, 4, 13, 16], [3, 12, 13, 15, 17], [0, 2, 9, 10, 14], [1, 5, 8, 16, 19], [1, 3, 8, 12, 13], [1, 4, 12, 15, 16], [4, 7, 10, 11, 14], [6, 7, 10, 15, 17], [0, 5, 8, 12, 16], [5, 7, 11, 13, 18], [2, 6, 9, 11, 14], [0, 7, 13, 18, 19], [3, 4, 15, 17, 19], [1, 2, 9, 17, 18]]
abbrev G_R5_20 : SimpleGraph (Fin 20) := ofLists 20 A_R5_20 (by decide +kernel) (by decide +kernel)
def S_R5_20 : Finset (Fin 20) := univ.filter fun v => v.val < 8
theorem chk_R5_20_0 : ∀ r < 75, 0 * 75 + r < 20 → ∀ v < 20, 0 * 75 + r ≠ v →
    2 + 2 * (Jl A_R5_20 8 (0 * 75 + r) ∩ Jl A_R5_20 8 v).card ≤ (Jl A_R5_20 8 (0 * 75 + r)).card + (Jl A_R5_20 8 v).card := by decide +kernel
theorem code_R5_20 : IsCode G_R5_20 kRED S_R5_20 :=
  code_of_lists kRED (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 75 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_R5_20_0])
theorem good_R5_20 : Good kRED 5 20 8 :=
  good_of kRED 5 G_R5_20 S_R5_20 8 0 0 (fun v => ⟨([0, 6, 3, 0, 6, 14, 0, 3, 14, 1, 3, 1, 14, 6, 0, 7, 6, 0, 3, 17] : List ℕ).getD v.val 0 % 20,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 2, 1, 2, 2, 1, 2, 2, 3, 2, 3, 2, 2, 1, 3, 2, 1, 2, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_R5_20 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `RED:IC`, `d = 5`, `n = 22` (detectors `0, …, 7`). -/
def A_R5_22 : List (List ℕ) := [[2, 6, 7, 8, 13], [4, 10, 13, 16, 20], [0, 16, 18, 19, 21], [4, 14, 15, 17, 21], [1, 3, 5, 8, 19], [4, 10, 11, 12, 15], [0, 9, 12, 17, 18], [0, 9, 11, 14, 20], [0, 4, 16, 17, 20], [6, 7, 16, 20, 21], [1, 5, 15, 18, 19], [5, 7, 13, 14, 15], [5, 6, 13, 14, 21], [0, 1, 11, 12, 19], [3, 7, 11, 12, 17], [3, 5, 10, 11, 18], [1, 2, 8, 9, 20], [3, 6, 8, 14, 19], [2, 6, 10, 15, 21], [2, 4, 10, 13, 17], [1, 7, 8, 9, 16], [2, 3, 9, 12, 18]]
abbrev G_R5_22 : SimpleGraph (Fin 22) := ofLists 22 A_R5_22 (by decide +kernel) (by decide +kernel)
def S_R5_22 : Finset (Fin 22) := univ.filter fun v => v.val < 8
theorem chk_R5_22_0 : ∀ r < 68, 0 * 68 + r < 22 → ∀ v < 22, 0 * 68 + r ≠ v →
    2 + 2 * (Jl A_R5_22 8 (0 * 68 + r) ∩ Jl A_R5_22 8 v).card ≤ (Jl A_R5_22 8 (0 * 68 + r)).card + (Jl A_R5_22 8 v).card := by decide +kernel
theorem code_R5_22 : IsCode G_R5_22 kRED S_R5_22 :=
  code_of_lists kRED (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 68 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_R5_22_0])
theorem good_R5_22 : Good kRED 5 22 8 :=
  good_of kRED 5 G_R5_22 S_R5_22 8 0 0 (fun v => ⟨([0, 13, 0, 21, 19, 12, 0, 0, 16, 6, 18, 7, 6, 0, 7, 18, 2, 6, 2, 2, 7, 2] : List ℕ).getD v.val 0 % 22,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 1, 3, 3, 3, 1, 1, 3, 2, 3, 2, 2, 1, 2, 3, 2, 2, 2, 2, 2, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_R5_22 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `RED:IC`, `d = 5`, `n = 24` (detectors `0, …, 8`). -/
def A_R5_24 : List (List ℕ) := [[1, 2, 3, 8, 17], [0, 11, 13, 15, 20], [0, 12, 14, 16, 21], [0, 9, 13, 14, 22], [5, 12, 15, 19, 23], [4, 6, 7, 9, 11], [5, 10, 17, 22, 23], [5, 10, 15, 18, 21], [0, 16, 18, 19, 20], [3, 5, 11, 19, 22], [6, 7, 16, 17, 20], [1, 5, 9, 12, 18], [2, 4, 11, 15, 21], [1, 3, 15, 16, 18], [2, 3, 17, 19, 20], [1, 4, 7, 12, 13], [2, 8, 10, 13, 22], [0, 6, 10, 14, 23], [7, 8, 11, 13, 22], [4, 8, 9, 14, 21], [1, 8, 10, 14, 23], [2, 7, 12, 19, 23], [3, 6, 9, 16, 18], [4, 6, 17, 20, 21]]
abbrev G_R5_24 : SimpleGraph (Fin 24) := ofLists 24 A_R5_24 (by decide +kernel) (by decide +kernel)
def S_R5_24 : Finset (Fin 24) := univ.filter fun v => v.val < 9
theorem chk_R5_24_0 : ∀ r < 62, 0 * 62 + r < 24 → ∀ v < 24, 0 * 62 + r ≠ v →
    2 + 2 * (Jl A_R5_24 9 (0 * 62 + r) ∩ Jl A_R5_24 9 v).card ≤ (Jl A_R5_24 9 (0 * 62 + r)).card + (Jl A_R5_24 9 v).card := by decide +kernel
theorem code_R5_24 : IsCode G_R5_24 kRED S_R5_24 :=
  code_of_lists kRED (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 62 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_R5_24_0])
theorem good_R5_24 : Good kRED 5 24 9 :=
  good_of kRED 5 G_R5_24 S_R5_24 9 3 0 (fun v => ⟨([0, 0, 0, 0, 15, 11, 17, 15, 0, 11, 17, 1, 2, 1, 2, 1, 2, 0, 8, 8, 1, 2, 3, 17] : List ℕ).getD v.val 0 % 24,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 1, 1, 1, 3, 3, 2, 3, 1, 3, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_R5_24 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `RED:IC`, `d = 5`, `n = 26` (detectors `0, …, 9`). -/
def A_R5_26 : List (List ℕ) := [[3, 8, 9, 12, 24], [4, 6, 7, 11, 13], [6, 14, 21, 22, 24], [0, 16, 18, 19, 20], [1, 10, 15, 18, 23], [6, 11, 14, 15, 23], [1, 2, 5, 12, 17], [1, 10, 17, 20, 25], [0, 13, 15, 16, 21], [0, 15, 19, 22, 25], [4, 7, 18, 19, 23], [1, 5, 16, 21, 22], [0, 6, 14, 20, 24], [1, 8, 20, 22, 24], [2, 5, 12, 17, 18], [4, 5, 8, 9, 22], [3, 8, 11, 17, 21], [6, 7, 14, 16, 23], [3, 4, 10, 14, 19], [3, 9, 10, 18, 25], [3, 7, 12, 13, 25], [2, 8, 11, 16, 25], [2, 9, 11, 13, 15], [4, 5, 10, 17, 24], [0, 2, 12, 13, 23], [7, 9, 19, 20, 21]]
abbrev G_R5_26 : SimpleGraph (Fin 26) := ofLists 26 A_R5_26 (by decide +kernel) (by decide +kernel)
def S_R5_26 : Finset (Fin 26) := univ.filter fun v => v.val < 10
theorem chk_R5_26_0 : ∀ r < 57, 0 * 57 + r < 26 → ∀ v < 26, 0 * 57 + r ≠ v →
    2 + 2 * (Jl A_R5_26 10 (0 * 57 + r) ∩ Jl A_R5_26 10 v).card ≤ (Jl A_R5_26 10 (0 * 57 + r)).card + (Jl A_R5_26 10 v).card := by decide +kernel
theorem code_R5_26 : IsCode G_R5_26 kRED S_R5_26 :=
  code_of_lists kRED (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 57 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_R5_26_0])
theorem good_R5_26 : Good kRED 5 26 10 :=
  good_of kRED 5 G_R5_26 S_R5_26 10 4 0 (fun v => ⟨([0, 13, 24, 0, 18, 15, 12, 20, 0, 0, 18, 16, 0, 8, 12, 8, 3, 16, 3, 3, 3, 8, 9, 24, 0, 9] : List ℕ).getD v.val 0 % 26,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 2, 1, 3, 3, 2, 3, 1, 1, 3, 3, 1, 2, 2, 2, 2, 3, 2, 2, 2, 2, 2, 2, 1, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_R5_26 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `RED:IC`, `d = 5`, `n = 28` (detectors `0, …, 10`). -/
def A_R5_28 : List (List ℕ) := [[3, 16, 19, 24, 26], [7, 10, 13, 19, 23], [3, 11, 21, 23, 27], [0, 2, 4, 15, 17], [3, 13, 22, 25, 26], [7, 14, 15, 18, 27], [10, 11, 12, 18, 20], [1, 5, 9, 11, 23], [10, 14, 20, 22, 24], [7, 12, 17, 21, 25], [1, 6, 8, 16, 21], [2, 6, 7, 12, 15], [6, 9, 11, 13, 22], [1, 4, 12, 14, 22], [5, 8, 13, 18, 20], [3, 5, 11, 16, 26], [0, 10, 15, 19, 25], [3, 9, 18, 21, 24], [5, 6, 14, 17, 26], [0, 1, 16, 25, 27], [6, 8, 14, 22, 27], [2, 9, 10, 17, 24], [4, 8, 12, 13, 20], [1, 2, 7, 25, 26], [0, 8, 17, 21, 27], [4, 9, 16, 19, 23], [0, 4, 15, 18, 23], [2, 5, 19, 20, 24]]
abbrev G_R5_28 : SimpleGraph (Fin 28) := ofLists 28 A_R5_28 (by decide +kernel) (by decide +kernel)
def S_R5_28 : Finset (Fin 28) := univ.filter fun v => v.val < 11
theorem chk_R5_28_0 : ∀ r < 53, 0 * 53 + r < 28 → ∀ v < 28, 0 * 53 + r ≠ v →
    2 + 2 * (Jl A_R5_28 11 (0 * 53 + r) ∩ Jl A_R5_28 11 v).card ≤ (Jl A_R5_28 11 (0 * 53 + r)).card + (Jl A_R5_28 11 v).card := by decide +kernel
theorem code_R5_28 : IsCode G_R5_28 kRED S_R5_28 :=
  code_of_lists kRED (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 53 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_R5_28_0])
theorem good_R5_28 : Good kRED 5 28 11 :=
  good_of kRED 5 G_R5_28 S_R5_28 11 2 0 (fun v => ⟨([0, 19, 3, 0, 3, 15, 10, 1, 24, 17, 16, 15, 13, 4, 8, 3, 0, 3, 26, 0, 27, 24, 4, 26, 0, 16, 0, 19] : List ℕ).getD v.val 0 % 28,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 2, 1, 2, 3, 3, 3, 2, 3, 2, 3, 4, 3, 3, 2, 1, 2, 2, 1, 3, 2, 3, 2, 1, 2, 1, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_R5_28 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `RED:IC`, `d = 5`, `n = 30` (detectors `0, …, 11`). -/
def A_R5_30 : List (List ℕ) := [[9, 16, 19, 25, 27], [9, 17, 19, 24, 26], [3, 5, 7, 13, 16], [2, 6, 10, 13, 21], [9, 14, 15, 24, 28], [2, 12, 19, 22, 27], [3, 15, 20, 22, 23], [2, 17, 21, 27, 28], [10, 13, 20, 25, 28], [0, 1, 4, 18, 29], [3, 8, 11, 18, 23], [10, 12, 14, 26, 29], [5, 11, 14, 21, 23], [2, 3, 8, 16, 18], [4, 11, 12, 22, 24], [4, 6, 17, 21, 22], [0, 2, 13, 20, 29], [1, 7, 15, 18, 26], [9, 10, 13, 17, 29], [0, 1, 5, 27, 29], [6, 8, 16, 23, 25], [3, 7, 12, 15, 28], [5, 6, 14, 15, 24], [6, 10, 12, 20, 24], [1, 4, 14, 22, 23], [0, 8, 20, 26, 27], [1, 11, 17, 25, 28], [0, 5, 7, 19, 25], [4, 7, 8, 21, 26], [9, 11, 16, 18, 19]]
abbrev G_R5_30 : SimpleGraph (Fin 30) := ofLists 30 A_R5_30 (by decide +kernel) (by decide +kernel)
def S_R5_30 : Finset (Fin 30) := univ.filter fun v => v.val < 12
theorem chk_R5_30_0 : ∀ r < 50, 0 * 50 + r < 30 → ∀ v < 30, 0 * 50 + r ≠ v →
    2 + 2 * (Jl A_R5_30 12 (0 * 50 + r) ∩ Jl A_R5_30 12 v).card ≤ (Jl A_R5_30 12 (0 * 50 + r)).card + (Jl A_R5_30 12 v).card := by decide +kernel
theorem code_R5_30 : IsCode G_R5_30 kRED S_R5_30 :=
  code_of_lists kRED (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 50 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_R5_30_0])
theorem good_R5_30 : Good kRED 5 30 12 :=
  good_of kRED 5 G_R5_30 S_R5_30 12 5 0 (fun v => ⟨([0, 9, 16, 2, 9, 19, 20, 27, 25, 0, 18, 29, 14, 16, 4, 4, 0, 1, 9, 0, 16, 7, 5, 20, 1, 0, 25, 0, 4, 9] : List ℕ).getD v.val 0 % 30,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 2, 3, 2, 2, 3, 2, 2, 1, 3, 3, 4, 2, 3, 3, 1, 3, 2, 1, 2, 3, 3, 3, 3, 1, 2, 1, 3, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_R5_30 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `RED:IC`, `d = 5`, `n = 32` (detectors `0, …, 11`). -/
def A_R5_32 : List (List ℕ) := [[5, 15, 20, 25, 30], [11, 16, 28, 29, 30], [11, 14, 25, 27, 29], [7, 17, 18, 28, 31], [5, 13, 15, 18, 19], [0, 4, 9, 22, 24], [7, 19, 20, 23, 26], [3, 6, 10, 14, 16], [11, 12, 23, 24, 27], [5, 12, 21, 30, 31], [7, 17, 22, 25, 26], [1, 2, 8, 13, 21], [8, 9, 14, 15, 16], [4, 11, 17, 21, 31], [2, 7, 12, 16, 28], [0, 4, 12, 24, 27], [1, 7, 12, 14, 20], [3, 10, 13, 20, 23], [3, 4, 23, 26, 28], [4, 6, 25, 26, 28], [0, 6, 16, 17, 22], [9, 11, 13, 27, 29], [5, 10, 20, 23, 29], [6, 8, 17, 18, 22], [5, 8, 15, 25, 29], [0, 2, 10, 19, 24], [6, 10, 18, 19, 30], [2, 8, 15, 21, 31], [1, 3, 14, 18, 19], [1, 2, 21, 22, 24], [0, 1, 9, 26, 31], [3, 9, 13, 27, 30]]
abbrev G_R5_32 : SimpleGraph (Fin 32) := ofLists 32 A_R5_32 (by decide +kernel) (by decide +kernel)
def S_R5_32 : Finset (Fin 32) := univ.filter fun v => v.val < 12
theorem chk_R5_32_0 : ∀ r < 46, 0 * 46 + r < 32 → ∀ v < 32, 0 * 46 + r ≠ v →
    2 + 2 * (Jl A_R5_32 12 (0 * 46 + r) ∩ Jl A_R5_32 12 v).card ≤ (Jl A_R5_32 12 (0 * 46 + r)).card + (Jl A_R5_32 12 v).card := by decide +kernel
theorem code_R5_32 : IsCode G_R5_32 kRED S_R5_32 :=
  code_of_lists kRED (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 46 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_R5_32_0])
theorem good_R5_32 : Good kRED 5 32 12 :=
  good_of kRED 5 G_R5_32 S_R5_32 12 8 0 (fun v => ⟨([0, 30, 25, 17, 5, 0, 20, 6, 24, 5, 25, 2, 15, 4, 12, 0, 20, 20, 4, 25, 0, 9, 5, 22, 5, 0, 30, 15, 19, 22, 0, 30] : List ℕ).getD v.val 0 % 32,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 2, 3, 2, 1, 2, 3, 3, 2, 2, 3, 2, 3, 3, 1, 2, 2, 3, 2, 1, 3, 2, 3, 2, 1, 2, 2, 3, 3, 1, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_R5_32 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `RED:IC`, `d = 5`, `n = 34` (detectors `0, …, 12`). -/
def A_R5_34 : List (List ℕ) := [[6, 27, 28, 29, 31], [2, 20, 26, 27, 33], [1, 5, 7, 15, 24], [8, 18, 19, 30, 31], [12, 22, 23, 24, 30], [2, 8, 14, 31, 32], [0, 9, 12, 19, 22], [2, 18, 25, 32, 33], [3, 5, 11, 25, 26], [6, 13, 15, 17, 21], [12, 13, 14, 16, 29], [8, 16, 20, 21, 23], [4, 6, 10, 17, 28], [9, 10, 14, 20, 21], [5, 10, 13, 21, 31], [2, 9, 16, 22, 29], [10, 11, 15, 25, 33], [9, 12, 22, 31, 33], [3, 7, 27, 29, 32], [3, 6, 21, 24, 30], [1, 11, 13, 25, 33], [9, 11, 13, 14, 19], [4, 6, 15, 17, 25], [4, 11, 27, 28, 32], [2, 4, 19, 28, 30], [7, 8, 16, 20, 22], [1, 8, 28, 29, 32], [0, 1, 18, 23, 30], [0, 12, 23, 24, 26], [0, 10, 15, 18, 26], [3, 4, 19, 24, 27], [0, 3, 5, 14, 17], [5, 7, 18, 23, 26], [1, 7, 16, 17, 20]]
abbrev G_R5_34 : SimpleGraph (Fin 34) := ofLists 34 A_R5_34 (by decide +kernel) (by decide +kernel)
def S_R5_34 : Finset (Fin 34) := univ.filter fun v => v.val < 13
theorem chk_R5_34_0 : ∀ r < 44, 0 * 44 + r < 34 → ∀ v < 34, 0 * 44 + r ≠ v →
    2 + 2 * (Jl A_R5_34 13 (0 * 44 + r) ∩ Jl A_R5_34 13 v).card ≤ (Jl A_R5_34 13 (0 * 44 + r)).card + (Jl A_R5_34 13 v).card := by decide +kernel
theorem code_R5_34 : IsCode G_R5_34 kRED S_R5_34 :=
  code_of_lists kRED (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 44 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_R5_34_0])
theorem good_R5_34 : Good kRED 5 34 13 :=
  good_of kRED 5 G_R5_34 S_R5_34 13 9 0 (fun v => ⟨([0, 27, 1, 31, 12, 31, 0, 18, 26, 6, 29, 23, 6, 10, 31, 29, 10, 31, 27, 6, 1, 9, 6, 27, 28, 22, 28, 0, 0, 0, 27, 0, 18, 1] : List ℕ).getD v.val 0 % 34,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 3, 2, 3, 2, 1, 3, 3, 2, 2, 3, 2, 3, 2, 2, 3, 2, 2, 2, 3, 3, 2, 2, 2, 3, 2, 1, 1, 1, 2, 1, 3, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_R5_34 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 5`, `n = 20` (detectors `0, …, 9`). -/
def A_D5_20 : List (List ℕ) := [[8, 10, 11, 16, 19], [3, 4, 7, 11, 13], [6, 7, 10, 13, 15], [1, 8, 15, 16, 17], [1, 10, 12, 17, 18], [7, 12, 14, 17, 19], [2, 8, 9, 18, 19], [1, 2, 5, 11, 12], [0, 3, 6, 14, 18], [6, 12, 13, 14, 16], [0, 2, 4, 14, 18], [0, 1, 7, 13, 17], [4, 5, 7, 9, 18], [1, 2, 9, 11, 15], [5, 8, 9, 10, 17], [2, 3, 13, 16, 19], [0, 3, 9, 15, 19], [3, 4, 5, 11, 14], [4, 6, 8, 10, 12], [0, 5, 6, 15, 16]]
abbrev G_D5_20 : SimpleGraph (Fin 20) := ofLists 20 A_D5_20 (by decide +kernel) (by decide +kernel)
def S_D5_20 : Finset (Fin 20) := univ.filter fun v => v.val < 10
theorem chk_D5_20_0 : ∀ r < 75, 0 * 75 + r < 20 → ∀ v < 20, 0 * 75 + r ≠ v →
    (Jl A_D5_20 10 (0 * 75 + r) ∩ Jl A_D5_20 10 v).card + 2 ≤ (Jl A_D5_20 10 (0 * 75 + r)).card ∨ (Jl A_D5_20 10 (0 * 75 + r) ∩ Jl A_D5_20 10 v).card + 2 ≤ (Jl A_D5_20 10 v).card := by decide +kernel
theorem code_D5_20 : IsCode G_D5_20 kDET S_D5_20 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 75 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D5_20_0])
theorem good_D5_20 : Good kDET 5 20 10 :=
  good_of kDET 5 G_D5_20 S_D5_20 10 0 0 (fun v => ⟨([0, 11, 6, 8, 18, 19, 8, 11, 0, 16, 14, 0, 18, 11, 8, 16, 0, 11, 8, 0] : List ℕ).getD v.val 0 % 20,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 3, 2, 3, 2, 2, 2, 1, 2, 3, 1, 3, 2, 2, 2, 1, 2, 2, 1] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D5_20 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 5`, `n = 22` (detectors `0, …, 10`). -/
def A_D5_22 : List (List ℕ) := [[6, 9, 15, 16, 21], [4, 9, 12, 14, 19], [3, 5, 7, 15, 19], [2, 6, 11, 18, 21], [1, 5, 10, 11, 16], [2, 4, 14, 18, 20], [0, 3, 8, 10, 12], [2, 9, 12, 13, 16], [6, 11, 14, 15, 17], [0, 1, 7, 17, 20], [4, 6, 13, 17, 18], [3, 4, 8, 13, 21], [1, 6, 7, 17, 19], [7, 10, 11, 18, 20], [1, 5, 8, 16, 21], [0, 2, 8, 16, 19], [0, 4, 7, 14, 15], [8, 9, 10, 12, 18], [3, 5, 10, 13, 17], [1, 2, 12, 15, 20], [5, 9, 13, 19, 21], [0, 3, 11, 14, 20]]
abbrev G_D5_22 : SimpleGraph (Fin 22) := ofLists 22 A_D5_22 (by decide +kernel) (by decide +kernel)
def S_D5_22 : Finset (Fin 22) := univ.filter fun v => v.val < 11
theorem chk_D5_22_0 : ∀ r < 68, 0 * 68 + r < 22 → ∀ v < 22, 0 * 68 + r ≠ v →
    (Jl A_D5_22 11 (0 * 68 + r) ∩ Jl A_D5_22 11 v).card + 2 ≤ (Jl A_D5_22 11 (0 * 68 + r)).card ∨ (Jl A_D5_22 11 (0 * 68 + r) ∩ Jl A_D5_22 11 v).card + 2 ≤ (Jl A_D5_22 11 v).card := by decide +kernel
theorem code_D5_22 : IsCode G_D5_22 kDET S_D5_22 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 68 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D5_22_0])
theorem good_D5_22 : Good kDET 5 22 11 :=
  good_of kDET 5 G_D5_22 S_D5_22 11 3 0 (fun v => ⟨([0, 9, 15, 6, 16, 20, 0, 9, 6, 0, 6, 21, 6, 10, 16, 0, 0, 9, 3, 15, 9, 0] : List ℕ).getD v.val 0 % 22,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 2, 2, 2, 3, 1, 2, 2, 1, 2, 2, 2, 3, 2, 1, 1, 2, 3, 2, 2, 1] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D5_22 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 5`, `n = 24` (detectors `0, …, 11`). -/
def A_D5_24 : List (List ℕ) := [[7, 8, 15, 19, 23], [7, 13, 17, 22, 23], [4, 6, 7, 18, 20], [8, 11, 12, 14, 22], [2, 9, 10, 13, 22], [11, 15, 16, 17, 18], [2, 11, 12, 17, 19], [0, 1, 2, 12, 18], [0, 3, 9, 16, 20], [4, 8, 14, 15, 21], [4, 16, 21, 22, 23], [3, 5, 6, 13, 21], [3, 6, 7, 13, 20], [1, 4, 11, 12, 23], [3, 9, 16, 18, 21], [0, 5, 9, 19, 23], [5, 8, 10, 14, 21], [1, 5, 6, 19, 22], [2, 5, 7, 14, 20], [0, 6, 15, 17, 20], [2, 8, 12, 18, 19], [9, 10, 11, 14, 16], [1, 3, 4, 10, 17], [0, 1, 10, 13, 15]]
abbrev G_D5_24 : SimpleGraph (Fin 24) := ofLists 24 A_D5_24 (by decide +kernel) (by decide +kernel)
def S_D5_24 : Finset (Fin 24) := univ.filter fun v => v.val < 12
theorem chk_D5_24_0 : ∀ r < 62, 0 * 62 + r < 24 → ∀ v < 24, 0 * 62 + r ≠ v →
    (Jl A_D5_24 12 (0 * 62 + r) ∩ Jl A_D5_24 12 v).card + 2 ≤ (Jl A_D5_24 12 (0 * 62 + r)).card ∨ (Jl A_D5_24 12 (0 * 62 + r) ∩ Jl A_D5_24 12 v).card + 2 ≤ (Jl A_D5_24 12 v).card := by decide +kernel
theorem code_D5_24 : IsCode G_D5_24 kDET S_D5_24 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 62 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D5_24_0])
theorem good_D5_24 : Good kDET 5 24 12 :=
  good_of kDET 5 G_D5_24 S_D5_24 12 3 0 (fun v => ⟨([0, 7, 7, 8, 2, 15, 19, 0, 0, 8, 23, 3, 7, 23, 18, 0, 8, 19, 7, 0, 8, 9, 1, 0] : List ℕ).getD v.val 0 % 24,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 2, 2, 3, 2, 2, 1, 1, 2, 2, 3, 2, 2, 3, 1, 2, 2, 2, 1, 2, 3, 3, 1] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D5_24 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 5`, `n = 26` (detectors `0, …, 12`). -/
def A_D5_26 : List (List ℕ) := [[2, 5, 16, 22, 23], [10, 18, 20, 21, 23], [0, 8, 10, 15, 20], [12, 14, 16, 21, 25], [5, 7, 15, 16, 18], [0, 4, 8, 19, 24], [8, 12, 14, 23, 24], [4, 9, 11, 13, 21], [2, 5, 6, 13, 25], [7, 10, 17, 18, 19], [1, 2, 9, 14, 22], [7, 12, 17, 20, 25], [3, 6, 11, 19, 22], [7, 8, 18, 19, 22], [3, 6, 10, 17, 23], [2, 4, 16, 21, 25], [0, 3, 4, 15, 17], [9, 11, 14, 16, 22], [1, 4, 9, 13, 24], [5, 9, 12, 13, 23], [1, 2, 11, 24, 25], [1, 3, 7, 15, 24], [0, 10, 12, 13, 17], [0, 1, 6, 14, 19], [5, 6, 18, 20, 21], [3, 8, 11, 15, 20]]
abbrev G_D5_26 : SimpleGraph (Fin 26) := ofLists 26 A_D5_26 (by decide +kernel) (by decide +kernel)
def S_D5_26 : Finset (Fin 26) := univ.filter fun v => v.val < 13
theorem chk_D5_26_0 : ∀ r < 57, 0 * 57 + r < 26 → ∀ v < 26, 0 * 57 + r ≠ v →
    (Jl A_D5_26 13 (0 * 57 + r) ∩ Jl A_D5_26 13 v).card + 2 ≤ (Jl A_D5_26 13 (0 * 57 + r)).card ∨ (Jl A_D5_26 13 (0 * 57 + r) ∩ Jl A_D5_26 13 v).card + 2 ≤ (Jl A_D5_26 13 v).card := by decide +kernel
theorem code_D5_26 : IsCode G_D5_26 kDET S_D5_26 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 57 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D5_26_0])
theorem good_D5_26 : Good kDET 5 26 13 :=
  good_of kDET 5 G_D5_26 S_D5_26 14 3 0 (fun v => ⟨([0, 23, 0, 16, 5, 0, 23, 4, 2, 10, 2, 20, 22, 22, 23, 2, 0, 16, 4, 5, 2, 15, 0, 0, 5, 8] : List ℕ).getD v.val 0 % 26,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 1, 2, 2, 1, 2, 3, 2, 3, 2, 3, 2, 2, 2, 2, 1, 2, 3, 2, 2, 3, 1, 1, 2, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D5_26 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 5`, `n = 28` (detectors `0, …, 13`). -/
def A_D5_28 : List (List ℕ) := [[4, 6, 11, 14, 18], [7, 8, 10, 22, 26], [11, 19, 20, 25, 26], [13, 16, 19, 20, 24], [0, 15, 22, 24, 27], [8, 13, 23, 25, 27], [0, 10, 12, 20, 21], [1, 14, 15, 16, 25], [1, 5, 9, 21, 24], [8, 11, 17, 19, 27], [1, 6, 16, 17, 20], [0, 2, 9, 15, 18], [6, 13, 14, 22, 23], [3, 5, 12, 18, 26], [0, 7, 12, 21, 25], [4, 7, 11, 19, 24], [3, 7, 10, 17, 23], [9, 10, 16, 18, 25], [0, 11, 13, 17, 20], [2, 3, 9, 15, 21], [2, 3, 6, 10, 18], [6, 8, 14, 19, 26], [1, 4, 12, 23, 24], [5, 12, 16, 22, 27], [3, 4, 8, 15, 22], [2, 5, 7, 14, 17], [1, 2, 13, 21, 27], [4, 5, 9, 23, 26]]
abbrev G_D5_28 : SimpleGraph (Fin 28) := ofLists 28 A_D5_28 (by decide +kernel) (by decide +kernel)
def S_D5_28 : Finset (Fin 28) := univ.filter fun v => v.val < 14
theorem chk_D5_28_0 : ∀ r < 53, 0 * 53 + r < 28 → ∀ v < 28, 0 * 53 + r ≠ v →
    (Jl A_D5_28 14 (0 * 53 + r) ∩ Jl A_D5_28 14 v).card + 2 ≤ (Jl A_D5_28 14 (0 * 53 + r)).card ∨ (Jl A_D5_28 14 (0 * 53 + r) ∩ Jl A_D5_28 14 v).card + 2 ≤ (Jl A_D5_28 14 v).card := by decide +kernel
theorem code_D5_28 : IsCode G_D5_28 kDET S_D5_28 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 53 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D5_28_0])
theorem good_D5_28 : Good kDET 5 28 14 :=
  good_of kDET 5 G_D5_28 S_D5_28 14 0 0 (fun v => ⟨([0, 22, 11, 24, 0, 27, 0, 15, 24, 11, 6, 0, 6, 18, 12, 4, 10, 18, 0, 15, 6, 6, 4, 22, 4, 2, 27, 4] : List ℕ).getD v.val 0 % 28,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 2, 3, 1, 3, 1, 3, 3, 2, 2, 1, 2, 2, 3, 2, 3, 2, 1, 3, 2, 2, 2, 3, 2, 3, 3, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D5_28 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 5`, `n = 30` (detectors `0, …, 14`). -/
def A_D5_30 : List (List ℕ) := [[3, 15, 20, 23, 27], [11, 13, 15, 21, 24], [5, 10, 14, 18, 26], [0, 4, 7, 28, 29], [3, 5, 13, 22, 25], [2, 4, 15, 16, 17], [11, 20, 22, 24, 28], [3, 9, 14, 16, 28], [10, 12, 13, 16, 21], [7, 19, 24, 26, 27], [2, 8, 19, 22, 23], [1, 6, 12, 23, 26], [8, 11, 18, 19, 29], [1, 4, 8, 17, 20], [2, 7, 25, 27, 29], [0, 1, 5, 19, 20], [5, 7, 8, 20, 29], [5, 13, 18, 28, 29], [2, 12, 17, 23, 25], [9, 10, 12, 15, 28], [0, 6, 13, 15, 16], [1, 8, 24, 25, 26], [4, 6, 10, 25, 27], [0, 10, 11, 18, 26], [1, 6, 9, 21, 27], [4, 14, 18, 21, 22], [2, 9, 11, 21, 23], [0, 9, 14, 22, 24], [3, 6, 7, 17, 19], [3, 12, 14, 16, 17]]
abbrev G_D5_30 : SimpleGraph (Fin 30) := ofLists 30 A_D5_30 (by decide +kernel) (by decide +kernel)
def S_D5_30 : Finset (Fin 30) := univ.filter fun v => v.val < 15
theorem chk_D5_30_0 : ∀ r < 50, 0 * 50 + r < 30 → ∀ v < 30, 0 * 50 + r ≠ v →
    (Jl A_D5_30 15 (0 * 50 + r) ∩ Jl A_D5_30 15 v).card + 2 ≤ (Jl A_D5_30 15 (0 * 50 + r)).card ∨ (Jl A_D5_30 15 (0 * 50 + r) ∩ Jl A_D5_30 15 v).card + 2 ≤ (Jl A_D5_30 15 v).card := by decide +kernel
theorem code_D5_30 : IsCode G_D5_30 kDET S_D5_30 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 50 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D5_30_0])
theorem good_D5_30 : Good kDET 5 30 15 :=
  good_of kDET 5 G_D5_30 S_D5_30 15 0 0 (fun v => ⟨([0, 13, 10, 0, 3, 4, 20, 3, 13, 27, 23, 23, 29, 20, 27, 20, 20, 28, 23, 28, 0, 26, 27, 0, 27, 4, 23, 0, 3, 3] : List ℕ).getD v.val 0 % 30,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 3, 1, 2, 3, 2, 2, 3, 2, 2, 2, 3, 2, 2, 2, 2, 3, 2, 3, 1, 3, 2, 1, 2, 3, 2, 1, 2, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D5_30 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 5`, `n = 32` (detectors `0, …, 15`). -/
def A_D5_32 : List (List ℕ) := [[10, 19, 23, 26, 27], [2, 11, 15, 24, 27], [1, 9, 16, 22, 25], [6, 13, 14, 17, 24], [9, 10, 18, 26, 31], [8, 10, 17, 28, 31], [3, 7, 15, 25, 28], [6, 18, 19, 20, 24], [5, 11, 12, 23, 29], [2, 4, 12, 21, 30], [0, 4, 5, 13, 25], [1, 8, 16, 20, 21], [8, 9, 17, 20, 27], [3, 10, 22, 26, 29], [3, 18, 21, 23, 28], [1, 6, 19, 22, 30], [2, 11, 24, 28, 29], [3, 5, 12, 21, 25], [4, 7, 14, 29, 30], [0, 7, 15, 27, 31], [7, 11, 12, 26, 28], [9, 11, 14, 17, 22], [2, 13, 15, 21, 23], [0, 8, 14, 22, 25], [1, 3, 7, 16, 30], [2, 6, 10, 17, 23], [0, 4, 13, 20, 31], [0, 1, 12, 19, 31], [5, 6, 14, 16, 20], [8, 13, 16, 18, 30], [9, 15, 18, 24, 29], [4, 5, 19, 26, 27]]
abbrev G_D5_32 : SimpleGraph (Fin 32) := ofLists 32 A_D5_32 (by decide +kernel) (by decide +kernel)
def S_D5_32 : Finset (Fin 32) := univ.filter fun v => v.val < 16
theorem chk_D5_32_0 : ∀ r < 46, 0 * 46 + r < 32 → ∀ v < 32, 0 * 46 + r ≠ v →
    (Jl A_D5_32 16 (0 * 46 + r) ∩ Jl A_D5_32 16 v).card + 2 ≤ (Jl A_D5_32 16 (0 * 46 + r)).card ∨ (Jl A_D5_32 16 (0 * 46 + r) ∩ Jl A_D5_32 16 v).card + 2 ≤ (Jl A_D5_32 16 v).card := by decide +kernel
theorem code_D5_32 : IsCode G_D5_32 kDET S_D5_32 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 46 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D5_32_0])
theorem good_D5_32 : Good kDET 5 32 16 :=
  good_of kDET 5 G_D5_32 S_D5_32 17 3 0 (fun v => ⟨([0, 27, 25, 13, 10, 10, 25, 19, 23, 4, 0, 8, 27, 10, 23, 19, 28, 5, 4, 0, 26, 14, 23, 0, 7, 10, 0, 0, 5, 13, 15, 19] : List ℕ).getD v.val 0 % 32,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 3, 3, 2, 2, 3, 2, 2, 3, 1, 3, 2, 2, 2, 2, 4, 3, 3, 1, 2, 3, 2, 1, 3, 2, 1, 1, 3, 3, 3, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D5_32 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 5`, `n = 34` (detectors `0, …, 16`). -/
def A_D5_34 : List (List ℕ) := [[7, 24, 27, 31, 33], [4, 5, 28, 30, 31], [7, 9, 22, 27, 28], [9, 19, 20, 21, 26], [1, 12, 15, 23, 33], [1, 13, 14, 20, 32], [8, 11, 12, 22, 26], [0, 2, 10, 20, 23], [6, 9, 10, 25, 26], [2, 3, 8, 31, 32], [7, 8, 18, 21, 29], [6, 17, 19, 30, 33], [4, 6, 25, 27, 29], [5, 15, 17, 18, 22], [5, 21, 23, 24, 30], [4, 13, 16, 19, 26], [15, 17, 24, 29, 32], [11, 13, 16, 25, 31], [10, 13, 22, 24, 28], [3, 11, 15, 29, 33], [3, 5, 7, 21, 30], [3, 10, 14, 20, 23], [2, 6, 13, 18, 31], [4, 7, 14, 21, 28], [0, 14, 16, 18, 27], [8, 12, 17, 26, 29], [3, 6, 8, 15, 25], [0, 2, 12, 24, 32], [1, 2, 18, 23, 32], [10, 12, 16, 19, 25], [1, 11, 14, 20, 33], [0, 1, 9, 17, 22], [5, 9, 16, 27, 28], [0, 4, 11, 19, 30]]
abbrev G_D5_34 : SimpleGraph (Fin 34) := ofLists 34 A_D5_34 (by decide +kernel) (by decide +kernel)
def S_D5_34 : Finset (Fin 34) := univ.filter fun v => v.val < 17
theorem chk_D5_34_0 : ∀ r < 44, 0 * 44 + r < 34 → ∀ v < 34, 0 * 44 + r ≠ v →
    (Jl A_D5_34 17 (0 * 44 + r) ∩ Jl A_D5_34 17 v).card + 2 ≤ (Jl A_D5_34 17 (0 * 44 + r)).card ∨ (Jl A_D5_34 17 (0 * 44 + r) ∩ Jl A_D5_34 17 v).card + 2 ≤ (Jl A_D5_34 17 v).card := by decide +kernel
theorem code_D5_34 : IsCode G_D5_34 kDET S_D5_34 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 44 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D5_34_0])
theorem good_D5_34 : Good kDET 5 34 17 :=
  good_of kDET 5 G_D5_34 S_D5_34 17 11 0 (fun v => ⟨([0, 31, 7, 20, 33, 20, 12, 0, 10, 31, 7, 33, 27, 18, 24, 16, 24, 31, 24, 33, 7, 10, 31, 7, 0, 12, 8, 0, 2, 10, 33, 0, 27, 0] : List ℕ).getD v.val 0 % 34,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 2, 3, 2, 3, 3, 1, 3, 2, 2, 2, 2, 3, 2, 3, 2, 2, 2, 2, 2, 3, 2, 2, 1, 3, 4, 1, 3, 3, 2, 1, 2, 1] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D5_34 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 5`, `n = 36` (detectors `0, …, 17`). -/
def A_D5_36 : List (List ℕ) := [[8, 19, 27, 33, 35], [5, 23, 24, 27, 31], [10, 14, 16, 22, 34], [5, 12, 15, 30, 33], [16, 19, 26, 29, 31], [1, 3, 10, 28, 29], [7, 8, 18, 22, 24], [6, 11, 17, 30, 35], [0, 6, 16, 21, 26], [11, 13, 14, 19, 25], [2, 5, 21, 24, 30], [7, 9, 18, 20, 31], [3, 16, 20, 25, 32], [9, 23, 26, 33, 34], [2, 9, 23, 28, 32], [3, 20, 28, 34, 35], [2, 4, 8, 12, 27], [7, 21, 22, 25, 29], [6, 11, 24, 30, 34], [0, 4, 9, 22, 27], [11, 12, 15, 33, 34], [8, 10, 17, 25, 26], [2, 6, 17, 19, 29], [1, 13, 14, 28, 31], [1, 6, 10, 18, 32], [9, 12, 17, 21, 33], [4, 8, 13, 21, 35], [0, 1, 16, 19, 32], [5, 14, 15, 23, 31], [4, 5, 17, 22, 30], [3, 7, 10, 18, 29], [1, 4, 11, 23, 28], [12, 14, 24, 27, 35], [0, 3, 13, 20, 25], [2, 13, 15, 18, 20], [0, 7, 15, 26, 32]]
abbrev G_D5_36 : SimpleGraph (Fin 36) := ofLists 36 A_D5_36 (by decide +kernel) (by decide +kernel)
def S_D5_36 : Finset (Fin 36) := univ.filter fun v => v.val < 18
theorem chk_D5_36_0 : ∀ r < 41, 0 * 41 + r < 36 → ∀ v < 36, 0 * 41 + r ≠ v →
    (Jl A_D5_36 18 (0 * 41 + r) ∩ Jl A_D5_36 18 v).card + 2 ≤ (Jl A_D5_36 18 (0 * 41 + r)).card ∨ (Jl A_D5_36 18 (0 * 41 + r) ∩ Jl A_D5_36 18 v).card + 2 ≤ (Jl A_D5_36 18 v).card := by decide +kernel
theorem code_D5_36 : IsCode G_D5_36 kDET S_D5_36 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 41 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D5_36_0])
theorem good_D5_36 : Good kDET 5 36 18 :=
  good_of kDET 5 G_D5_36 S_D5_36 19 0 0 (fun v => ⟨([0, 27, 16, 33, 16, 1, 8, 35, 0, 19, 21, 20, 16, 33, 32, 35, 8, 21, 6, 27, 33, 8, 6, 1, 6, 33, 8, 0, 15, 22, 3, 1, 27, 0, 13, 0] : List ℕ).getD v.val 0 % 36,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 3, 2, 3, 3, 2, 2, 1, 3, 3, 3, 3, 2, 3, 2, 2, 3, 3, 2, 2, 2, 3, 3, 3, 2, 2, 1, 3, 4, 3, 3, 2, 1, 3, 1] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D5_36 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 5`, `n = 38` (detectors `0, …, 18`). -/
def A_D5_38 : List (List ℕ) := [[10, 12, 14, 33, 36], [5, 9, 18, 20, 26], [12, 13, 15, 23, 37], [8, 22, 24, 27, 32], [7, 11, 18, 22, 23], [1, 19, 23, 24, 25], [8, 10, 17, 29, 32], [4, 9, 32, 34, 35], [3, 6, 15, 25, 33], [1, 7, 14, 21, 31], [0, 6, 20, 31, 35], [4, 19, 27, 30, 36], [0, 2, 16, 35, 36], [2, 20, 21, 29, 30], [0, 9, 25, 28, 30], [2, 8, 26, 27, 28], [12, 21, 24, 26, 37], [6, 19, 22, 28, 37], [1, 4, 29, 33, 34], [5, 11, 17, 22, 34], [1, 10, 13, 32, 35], [9, 13, 16, 34, 36], [3, 4, 17, 19, 37], [2, 4, 5, 32, 36], [3, 5, 16, 27, 28], [5, 8, 14, 26, 28], [1, 15, 16, 25, 29], [3, 11, 15, 24, 33], [14, 15, 17, 24, 25], [6, 13, 18, 26, 31], [11, 13, 14, 31, 34], [9, 10, 29, 30, 35], [3, 6, 7, 20, 23], [0, 8, 18, 27, 37], [7, 18, 19, 21, 30], [7, 10, 12, 20, 31], [0, 11, 12, 21, 23], [2, 16, 17, 22, 33]]
abbrev G_D5_38 : SimpleGraph (Fin 38) := ofLists 38 A_D5_38 (by decide +kernel) (by decide +kernel)
def S_D5_38 : Finset (Fin 38) := univ.filter fun v => v.val < 19
theorem chk_D5_38_0 : ∀ r < 39, 0 * 39 + r < 38 → ∀ v < 38, 0 * 39 + r ≠ v →
    (Jl A_D5_38 19 (0 * 39 + r) ∩ Jl A_D5_38 19 v).card + 2 ≤ (Jl A_D5_38 19 (0 * 39 + r)).card ∨ (Jl A_D5_38 19 (0 * 39 + r) ∩ Jl A_D5_38 19 v).card + 2 ≤ (Jl A_D5_38 19 v).card := by decide +kernel
theorem code_D5_38 : IsCode G_D5_38 kDET S_D5_38 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 39 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D5_38_0])
theorem good_D5_38 : Good kDET 5 38 19 :=
  good_of kDET 5 G_D5_38 S_D5_38 19 5 0 (fun v => ⟨([0, 20, 12, 8, 18, 25, 10, 35, 33, 14, 0, 36, 0, 20, 0, 2, 12, 6, 33, 11, 10, 36, 37, 36, 16, 14, 16, 33, 14, 6, 14, 10, 6, 0, 30, 10, 0, 33] : List ℕ).getD v.val 0 % 38,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 2, 3, 3, 3, 2, 3, 2, 2, 1, 2, 1, 3, 1, 3, 2, 3, 2, 3, 2, 2, 3, 2, 3, 2, 3, 2, 2, 3, 2, 2, 3, 1, 3, 2, 1, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D5_38 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 5`, `n = 40` (detectors `0, …, 19`). -/
def A_D5_40 : List (List ℕ) := [[4, 6, 26, 27, 30], [4, 15, 22, 31, 33], [3, 11, 18, 32, 39], [2, 17, 21, 27, 35], [0, 1, 19, 24, 34], [8, 11, 20, 26, 29], [0, 9, 16, 23, 29], [14, 17, 23, 25, 36], [5, 14, 16, 22, 32], [6, 10, 25, 33, 38], [9, 14, 15, 20, 28], [2, 5, 13, 21, 38], [15, 17, 25, 27, 37], [11, 18, 19, 30, 31], [7, 8, 10, 28, 34], [1, 10, 12, 32, 36], [6, 8, 20, 31, 39], [3, 7, 12, 24, 33], [2, 13, 26, 34, 35], [4, 13, 21, 23, 37], [5, 10, 16, 26, 27], [3, 11, 19, 29, 39], [1, 8, 28, 31, 35], [6, 7, 19, 31, 38], [4, 17, 29, 35, 37], [7, 9, 12, 30, 34], [0, 5, 18, 20, 36], [0, 3, 12, 20, 33], [10, 14, 22, 36, 39], [5, 6, 21, 24, 30], [0, 13, 25, 29, 32], [1, 13, 16, 22, 23], [2, 8, 15, 30, 38], [1, 9, 17, 27, 34], [4, 14, 18, 25, 33], [3, 18, 22, 24, 37], [7, 15, 26, 28, 38], [12, 19, 24, 35, 39], [9, 11, 23, 32, 36], [2, 16, 21, 28, 37]]
abbrev G_D5_40 : SimpleGraph (Fin 40) := ofLists 40 A_D5_40 (by decide +kernel) (by decide +kernel)
def S_D5_40 : Finset (Fin 40) := univ.filter fun v => v.val < 20
theorem chk_D5_40_0 : ∀ r < 37, 0 * 37 + r < 40 → ∀ v < 40, 0 * 37 + r ≠ v →
    (Jl A_D5_40 20 (0 * 37 + r) ∩ Jl A_D5_40 20 v).card + 2 ≤ (Jl A_D5_40 20 (0 * 37 + r)).card ∨ (Jl A_D5_40 20 (0 * 37 + r) ∩ Jl A_D5_40 20 v).card + 2 ≤ (Jl A_D5_40 20 v).card := by decide +kernel
theorem chk_D5_40_1 : ∀ r < 37, 1 * 37 + r < 40 → ∀ v < 40, 1 * 37 + r ≠ v →
    (Jl A_D5_40 20 (1 * 37 + r) ∩ Jl A_D5_40 20 v).card + 2 ≤ (Jl A_D5_40 20 (1 * 37 + r)).card ∨ (Jl A_D5_40 20 (1 * 37 + r) ∩ Jl A_D5_40 20 v).card + 2 ≤ (Jl A_D5_40 20 v).card := by decide +kernel
theorem code_D5_40 : IsCode G_D5_40 kDET S_D5_40 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 37 2 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D5_40_0, chk_D5_40_1])
theorem good_D5_40 : Good kDET 5 40 20 :=
  good_of kDET 5 G_D5_40 S_D5_40 20 5 0 (fun v => ⟨([0, 4, 18, 27, 0, 26, 0, 23, 16, 6, 9, 5, 27, 30, 34, 1, 6, 24, 26, 4, 26, 19, 1, 6, 4, 30, 0, 0, 36, 6, 0, 1, 30, 27, 4, 24, 26, 19, 9, 16] : List ℕ).getD v.val 0 % 40,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 3, 2, 1, 2, 1, 3, 3, 2, 3, 3, 2, 2, 3, 3, 2, 3, 2, 2, 2, 3, 3, 2, 2, 2, 1, 1, 3, 2, 1, 3, 2, 2, 2, 3, 2, 3, 3, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D5_40 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 5`, `n = 42` (detectors `0, …, 20`). -/
def A_D5_42 : List (List ℕ) := [[8, 14, 26, 31, 41], [14, 17, 22, 25, 32], [6, 11, 16, 22, 39], [19, 22, 31, 34, 35], [12, 25, 29, 36, 41], [10, 15, 17, 38, 40], [2, 27, 30, 31, 36], [16, 24, 25, 35, 39], [0, 18, 19, 34, 36], [10, 19, 21, 37, 38], [5, 9, 16, 26, 27], [2, 12, 23, 28, 34], [4, 11, 13, 21, 33], [12, 17, 28, 30, 39], [0, 1, 20, 33, 38], [5, 24, 27, 31, 41], [2, 7, 10, 23, 29], [1, 5, 13, 24, 37], [8, 23, 32, 33, 35], [3, 8, 9, 32, 40], [14, 21, 29, 30, 40], [9, 12, 20, 27, 35], [1, 2, 3, 29, 34], [11, 16, 18, 25, 26], [7, 15, 17, 33, 38], [1, 4, 7, 23, 39], [0, 10, 23, 28, 38], [6, 10, 15, 21, 36], [11, 13, 26, 32, 37], [4, 16, 20, 22, 34], [6, 13, 20, 33, 40], [0, 3, 6, 15, 35], [1, 18, 19, 28, 39], [12, 14, 18, 24, 30], [3, 8, 11, 22, 29], [3, 7, 18, 21, 31], [4, 6, 8, 27, 41], [9, 17, 28, 40, 41], [5, 9, 14, 24, 26], [2, 7, 13, 25, 32], [5, 19, 20, 30, 37], [0, 4, 15, 36, 37]]
abbrev G_D5_42 : SimpleGraph (Fin 42) := ofLists 42 A_D5_42 (by decide +kernel) (by decide +kernel)
def S_D5_42 : Finset (Fin 42) := univ.filter fun v => v.val < 21
theorem chk_D5_42_0 : ∀ r < 35, 0 * 35 + r < 42 → ∀ v < 42, 0 * 35 + r ≠ v →
    (Jl A_D5_42 21 (0 * 35 + r) ∩ Jl A_D5_42 21 v).card + 2 ≤ (Jl A_D5_42 21 (0 * 35 + r)).card ∨ (Jl A_D5_42 21 (0 * 35 + r) ∩ Jl A_D5_42 21 v).card + 2 ≤ (Jl A_D5_42 21 v).card := by decide +kernel
theorem chk_D5_42_1 : ∀ r < 35, 1 * 35 + r < 42 → ∀ v < 42, 1 * 35 + r ≠ v →
    (Jl A_D5_42 21 (1 * 35 + r) ∩ Jl A_D5_42 21 v).card + 2 ≤ (Jl A_D5_42 21 (1 * 35 + r)).card ∨ (Jl A_D5_42 21 (1 * 35 + r) ∩ Jl A_D5_42 21 v).card + 2 ≤ (Jl A_D5_42 21 v).card := by decide +kernel
theorem code_D5_42 : IsCode G_D5_42 kDET S_D5_42 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 35 2 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D5_42_0, chk_D5_42_1])
theorem good_D5_42 : Good kDET 5 42 21 :=
  good_of kDET 5 G_D5_42 S_D5_42 21 9 0 (fun v => ⟨([0, 14, 6, 31, 41, 38, 31, 35, 0, 19, 26, 34, 33, 28, 0, 31, 10, 1, 8, 8, 14, 20, 34, 26, 33, 1, 0, 36, 26, 34, 20, 0, 18, 14, 8, 31, 8, 41, 14, 32, 19, 0] : List ℕ).getD v.val 0 % 42,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 3, 2, 2, 3, 2, 3, 1, 3, 2, 3, 3, 3, 1, 2, 3, 3, 2, 2, 2, 3, 3, 2, 3, 3, 1, 3, 2, 3, 3, 1, 3, 2, 2, 2, 2, 2, 2, 4, 3, 1] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D5_42 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 5`, `n = 44` (detectors `0, …, 21`). -/
def A_D5_44 : List (List ℕ) := [[5, 30, 36, 37, 42], [7, 12, 33, 35, 37], [7, 24, 27, 30, 38], [10, 15, 30, 33, 41], [14, 16, 20, 22, 35], [0, 9, 16, 37, 39], [9, 14, 22, 24, 25], [1, 2, 18, 31, 34], [10, 26, 32, 38, 39], [5, 6, 17, 31, 32], [3, 8, 11, 23, 31], [10, 12, 36, 41, 43], [1, 11, 20, 26, 42], [21, 23, 24, 29, 41], [4, 6, 19, 34, 40], [3, 19, 21, 39, 43], [4, 5, 23, 25, 27], [9, 26, 29, 34, 36], [7, 21, 27, 28, 37], [14, 15, 28, 35, 42], [4, 12, 29, 32, 40], [13, 15, 18, 25, 38], [4, 6, 38, 40, 41], [10, 13, 16, 24, 42], [2, 6, 13, 23, 25], [6, 16, 21, 24, 43], [8, 12, 17, 29, 32], [2, 16, 18, 30, 38], [18, 19, 36, 40, 41], [13, 17, 20, 26, 31], [0, 2, 3, 27, 37], [7, 9, 10, 29, 39], [8, 9, 20, 26, 33], [1, 3, 32, 39, 43], [7, 14, 17, 36, 42], [1, 4, 19, 40, 43], [0, 11, 17, 28, 34], [0, 1, 5, 18, 30], [2, 8, 21, 22, 27], [5, 8, 15, 31, 33], [14, 20, 22, 28, 35], [3, 11, 13, 22, 28], [0, 12, 19, 23, 34], [11, 15, 25, 33, 35]]
abbrev G_D5_44 : SimpleGraph (Fin 44) := ofLists 44 A_D5_44 (by decide +kernel) (by decide +kernel)
def S_D5_44 : Finset (Fin 44) := univ.filter fun v => v.val < 22
theorem chk_D5_44_0 : ∀ r < 34, 0 * 34 + r < 44 → ∀ v < 44, 0 * 34 + r ≠ v →
    (Jl A_D5_44 22 (0 * 34 + r) ∩ Jl A_D5_44 22 v).card + 2 ≤ (Jl A_D5_44 22 (0 * 34 + r)).card ∨ (Jl A_D5_44 22 (0 * 34 + r) ∩ Jl A_D5_44 22 v).card + 2 ≤ (Jl A_D5_44 22 v).card := by decide +kernel
theorem chk_D5_44_1 : ∀ r < 34, 1 * 34 + r < 44 → ∀ v < 44, 1 * 34 + r ≠ v →
    (Jl A_D5_44 22 (1 * 34 + r) ∩ Jl A_D5_44 22 v).card + 2 ≤ (Jl A_D5_44 22 (1 * 34 + r)).card ∨ (Jl A_D5_44 22 (1 * 34 + r) ∩ Jl A_D5_44 22 v).card + 2 ≤ (Jl A_D5_44 22 v).card := by decide +kernel
theorem code_D5_44 : IsCode G_D5_44 kDET S_D5_44 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 34 2 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D5_44_0, chk_D5_44_1])
theorem good_D5_44 : Good kDET 5 44 22 :=
  good_of kDET 5 G_D5_44 S_D5_44 23 10 0 (fun v => ⟨([0, 37, 30, 30, 16, 0, 9, 2, 39, 5, 3, 36, 42, 23, 34, 39, 5, 36, 37, 42, 12, 18, 6, 42, 2, 16, 17, 30, 36, 17, 0, 9, 9, 39, 36, 1, 0, 0, 2, 5, 28, 3, 0, 11] : List ℕ).getD v.val 0 % 44,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 2, 2, 3, 1, 3, 3, 3, 2, 3, 2, 2, 3, 3, 3, 2, 2, 2, 2, 3, 3, 4, 2, 3, 3, 3, 2, 2, 3, 1, 3, 3, 3, 2, 3, 1, 1, 3, 2, 3, 3, 1, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D5_44 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 5`, `n = 46` (detectors `0, …, 22`). -/
def A_D5_46 : List (List ℕ) := [[1, 4, 9, 31, 43], [0, 11, 30, 41, 42], [6, 24, 26, 35, 42], [8, 27, 42, 43, 44], [0, 5, 34, 35, 37], [4, 10, 15, 24, 32], [2, 7, 18, 33, 42], [6, 16, 27, 28, 39], [3, 12, 22, 28, 34], [0, 23, 24, 30, 36], [5, 16, 25, 31, 44], [1, 17, 21, 23, 29], [8, 17, 33, 36, 37], [19, 23, 26, 27, 31], [20, 33, 35, 44, 45], [5, 20, 25, 40, 45], [7, 10, 22, 29, 40], [11, 12, 19, 32, 39], [6, 20, 28, 38, 43], [13, 17, 21, 30, 39], [14, 15, 18, 29, 36], [11, 19, 25, 34, 38], [8, 16, 26, 41, 45], [9, 11, 13, 30, 32], [2, 5, 9, 30, 43], [10, 15, 21, 31, 40], [2, 13, 22, 27, 34], [3, 7, 13, 26, 35], [7, 8, 18, 32, 40], [11, 16, 20, 36, 37], [1, 9, 19, 23, 24], [0, 10, 13, 25, 41], [5, 17, 23, 28, 37], [6, 12, 14, 36, 40], [4, 8, 21, 26, 44], [2, 4, 14, 27, 38], [9, 12, 20, 29, 33], [4, 12, 29, 32, 39], [18, 21, 35, 39, 45], [7, 17, 19, 37, 38], [15, 16, 25, 28, 33], [1, 22, 31, 43, 44], [1, 2, 3, 6, 45], [0, 3, 18, 24, 41], [3, 10, 14, 34, 41], [14, 15, 22, 38, 42]]
abbrev G_D5_46 : SimpleGraph (Fin 46) := ofLists 46 A_D5_46 (by decide +kernel) (by decide +kernel)
def S_D5_46 : Finset (Fin 46) := univ.filter fun v => v.val < 23
theorem chk_D5_46_0 : ∀ r < 32, 0 * 32 + r < 46 → ∀ v < 46, 0 * 32 + r ≠ v →
    (Jl A_D5_46 23 (0 * 32 + r) ∩ Jl A_D5_46 23 v).card + 2 ≤ (Jl A_D5_46 23 (0 * 32 + r)).card ∨ (Jl A_D5_46 23 (0 * 32 + r) ∩ Jl A_D5_46 23 v).card + 2 ≤ (Jl A_D5_46 23 v).card := by decide +kernel
theorem chk_D5_46_1 : ∀ r < 32, 1 * 32 + r < 46 → ∀ v < 46, 1 * 32 + r ≠ v →
    (Jl A_D5_46 23 (1 * 32 + r) ∩ Jl A_D5_46 23 v).card + 2 ≤ (Jl A_D5_46 23 (1 * 32 + r)).card ∨ (Jl A_D5_46 23 (1 * 32 + r) ∩ Jl A_D5_46 23 v).card + 2 ≤ (Jl A_D5_46 23 v).card := by decide +kernel
theorem code_D5_46 : IsCode G_D5_46 kDET S_D5_46 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 32 2 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D5_46_0, chk_D5_46_1])
theorem good_D5_46 : Good kDET 5 46 23 :=
  good_of kDET 5 G_D5_46 S_D5_46 23 9 0 (fun v => ⟨([0, 0, 42, 43, 0, 4, 42, 6, 34, 0, 31, 1, 37, 31, 35, 5, 10, 11, 43, 30, 36, 11, 41, 11, 9, 31, 34, 35, 18, 11, 1, 0, 5, 36, 4, 4, 9, 4, 35, 37, 25, 1, 1, 0, 41, 42] : List ℕ).getD v.val 0 % 46,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 1, 3, 2, 1, 2, 3, 4, 3, 1, 2, 2, 3, 2, 3, 3, 3, 3, 2, 3, 3, 3, 3, 3, 2, 2, 3, 3, 3, 3, 2, 1, 3, 3, 2, 2, 2, 2, 3, 3, 3, 2, 2, 1, 3, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D5_46 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 5`, `n = 48` (detectors `0, …, 23`). -/
def A_D5_48 : List (List ℕ) := [[16, 18, 21, 30, 31], [21, 29, 35, 39, 45], [4, 19, 21, 28, 41], [4, 39, 42, 46, 47], [2, 3, 5, 31, 32], [4, 7, 25, 37, 41], [10, 15, 16, 33, 44], [5, 8, 23, 29, 33], [7, 9, 25, 38, 42], [8, 20, 22, 40, 45], [6, 20, 35, 36, 47], [12, 13, 18, 24, 27], [11, 14, 30, 36, 44], [11, 28, 42, 43, 45], [12, 15, 17, 32, 43], [6, 14, 27, 29, 34], [0, 6, 26, 38, 43], [14, 28, 34, 40, 44], [0, 11, 26, 37, 39], [2, 27, 32, 35, 37], [9, 10, 23, 31, 46], [0, 1, 2, 40, 46], [9, 24, 30, 41, 47], [7, 20, 24, 34, 38], [11, 22, 23, 25, 27], [5, 8, 24, 29, 47], [16, 18, 28, 40, 44], [11, 15, 19, 24, 33], [2, 13, 17, 26, 29], [1, 7, 15, 25, 28], [0, 12, 22, 44, 45], [0, 4, 20, 34, 39], [4, 14, 19, 33, 46], [6, 7, 27, 32, 37], [15, 17, 23, 31, 38], [1, 10, 19, 36, 37], [10, 12, 35, 41, 42], [5, 18, 19, 33, 35], [8, 16, 23, 34, 47], [1, 3, 18, 31, 41], [9, 17, 21, 26, 46], [2, 5, 22, 36, 39], [3, 8, 13, 36, 43], [13, 14, 16, 42, 45], [6, 12, 17, 26, 30], [1, 9, 13, 30, 43], [3, 20, 21, 32, 40], [3, 10, 22, 25, 38]]
abbrev G_D5_48 : SimpleGraph (Fin 48) := ofLists 48 A_D5_48 (by decide +kernel) (by decide +kernel)
def S_D5_48 : Finset (Fin 48) := univ.filter fun v => v.val < 24
theorem chk_D5_48_0 : ∀ r < 31, 0 * 31 + r < 48 → ∀ v < 48, 0 * 31 + r ≠ v →
    (Jl A_D5_48 24 (0 * 31 + r) ∩ Jl A_D5_48 24 v).card + 2 ≤ (Jl A_D5_48 24 (0 * 31 + r)).card ∨ (Jl A_D5_48 24 (0 * 31 + r) ∩ Jl A_D5_48 24 v).card + 2 ≤ (Jl A_D5_48 24 v).card := by decide +kernel
theorem chk_D5_48_1 : ∀ r < 31, 1 * 31 + r < 48 → ∀ v < 48, 1 * 31 + r ≠ v →
    (Jl A_D5_48 24 (1 * 31 + r) ∩ Jl A_D5_48 24 v).card + 2 ≤ (Jl A_D5_48 24 (1 * 31 + r)).card ∨ (Jl A_D5_48 24 (1 * 31 + r) ∩ Jl A_D5_48 24 v).card + 2 ≤ (Jl A_D5_48 24 v).card := by decide +kernel
theorem code_D5_48 : IsCode G_D5_48 kDET S_D5_48 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 31 2 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D5_48_0, chk_D5_48_1])
theorem good_D5_48 : Good kDET 5 48 24 :=
  good_of kDET 5 G_D5_48 S_D5_48 24 11 0 (fun v => ⟨([0, 21, 21, 39, 31, 37, 16, 33, 38, 40, 6, 18, 30, 43, 43, 6, 0, 40, 0, 37, 31, 0, 30, 38, 22, 8, 16, 11, 26, 1, 0, 0, 46, 6, 31, 37, 12, 18, 16, 18, 21, 39, 43, 16, 30, 30, 21, 38] : List ℕ).getD v.val 0 % 48,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 2, 3, 2, 3, 2, 4, 3, 3, 3, 2, 2, 3, 3, 3, 1, 3, 1, 3, 2, 1, 2, 3, 3, 4, 2, 3, 3, 3, 1, 1, 3, 3, 2, 3, 3, 2, 2, 2, 2, 3, 3, 2, 2, 2, 2, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D5_48 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 5`, `n = 50` (detectors `0, …, 24`). -/
def A_D5_50 : List (List ℕ) := [[1, 37, 40, 43, 44], [0, 2, 4, 29, 35], [1, 11, 41, 45, 49], [10, 13, 22, 42, 43], [1, 14, 26, 37, 49], [12, 31, 34, 41, 46], [9, 14, 25, 26, 35], [11, 20, 28, 36, 38], [9, 16, 28, 47, 48], [6, 8, 15, 36, 44], [3, 29, 32, 33, 34], [2, 7, 21, 27, 40], [5, 13, 19, 27, 42], [3, 12, 16, 34, 47], [4, 6, 20, 39, 48], [9, 26, 29, 30, 45], [8, 13, 23, 36, 40], [20, 32, 36, 46, 47], [19, 22, 24, 33, 47], [12, 18, 31, 32, 38], [7, 14, 17, 30, 39], [11, 28, 33, 39, 45], [3, 18, 25, 31, 37], [16, 27, 30, 43, 46], [18, 35, 41, 42, 44], [6, 22, 31, 32, 41], [4, 6, 15, 27, 30], [11, 12, 23, 26, 48], [7, 8, 21, 43, 45], [1, 10, 15, 30, 34], [15, 20, 23, 26, 29], [5, 19, 22, 25, 47], [10, 17, 19, 25, 39], [10, 18, 21, 40, 48], [5, 10, 13, 29, 38], [1, 6, 24, 38, 49], [7, 9, 16, 17, 46], [0, 4, 22, 39, 49], [7, 19, 34, 35, 40], [14, 20, 21, 32, 37], [0, 11, 16, 33, 38], [2, 5, 24, 25, 42], [3, 12, 24, 41, 44], [0, 3, 23, 28, 49], [0, 9, 24, 42, 45], [2, 15, 21, 28, 44], [5, 17, 23, 36, 48], [8, 13, 17, 18, 31], [8, 14, 27, 33, 46], [2, 4, 35, 37, 43]]
abbrev G_D5_50 : SimpleGraph (Fin 50) := ofLists 50 A_D5_50 (by decide +kernel) (by decide +kernel)
def S_D5_50 : Finset (Fin 50) := univ.filter fun v => v.val < 25
theorem chk_D5_50_0 : ∀ r < 30, 0 * 30 + r < 50 → ∀ v < 50, 0 * 30 + r ≠ v →
    (Jl A_D5_50 25 (0 * 30 + r) ∩ Jl A_D5_50 25 v).card + 2 ≤ (Jl A_D5_50 25 (0 * 30 + r)).card ∨ (Jl A_D5_50 25 (0 * 30 + r) ∩ Jl A_D5_50 25 v).card + 2 ≤ (Jl A_D5_50 25 v).card := by decide +kernel
theorem chk_D5_50_1 : ∀ r < 30, 1 * 30 + r < 50 → ∀ v < 50, 1 * 30 + r ≠ v →
    (Jl A_D5_50 25 (1 * 30 + r) ∩ Jl A_D5_50 25 v).card + 2 ≤ (Jl A_D5_50 25 (1 * 30 + r)).card ∨ (Jl A_D5_50 25 (1 * 30 + r) ∩ Jl A_D5_50 25 v).card + 2 ≤ (Jl A_D5_50 25 v).card := by decide +kernel
theorem code_D5_50 : IsCode G_D5_50 kDET S_D5_50 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 30 2 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D5_50_0, chk_D5_50_1])
theorem good_D5_50 : Good kDET 5 50 25 :=
  good_of kDET 5 G_D5_50 S_D5_50 26 4 0 (fun v => ⟨([0, 0, 1, 43, 1, 41, 35, 11, 16, 44, 29, 40, 42, 16, 4, 29, 40, 20, 22, 38, 39, 39, 37, 43, 44, 22, 15, 11, 43, 1, 29, 22, 39, 40, 29, 1, 16, 0, 40, 37, 0, 2, 44, 0, 0, 44, 23, 18, 33, 37] : List ℕ).getD v.val 0 % 50,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 1, 2, 2, 2, 4, 3, 3, 3, 2, 3, 2, 3, 3, 3, 3, 2, 4, 3, 3, 3, 3, 2, 2, 2, 3, 4, 3, 2, 2, 3, 3, 3, 2, 3, 2, 3, 1, 2, 2, 1, 3, 2, 1, 1, 2, 3, 4, 3, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D5_50 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 5`, `n = 52` (detectors `0, …, 25`). -/
def A_D5_52 : List (List ℕ) := [[11, 25, 39, 44, 51], [12, 13, 17, 33, 51], [15, 28, 31, 37, 47], [4, 25, 34, 42, 44], [3, 6, 7, 36, 47], [16, 21, 22, 32, 48], [4, 12, 14, 40, 43], [4, 21, 29, 46, 49], [24, 35, 39, 40, 48], [18, 33, 37, 45, 48], [25, 27, 31, 32, 41], [0, 17, 20, 35, 41], [1, 6, 26, 47, 49], [1, 27, 39, 49, 50], [6, 21, 28, 41, 42], [2, 16, 23, 35, 48], [5, 15, 30, 43, 45], [1, 11, 32, 38, 50], [9, 19, 23, 29, 44], [18, 24, 28, 34, 38], [11, 29, 34, 45, 51], [5, 7, 14, 30, 33], [5, 24, 26, 31, 46], [15, 18, 27, 36, 43], [8, 19, 22, 37, 50], [0, 3, 10, 40, 46], [12, 22, 30, 44, 51], [10, 13, 23, 44, 50], [2, 14, 19, 39, 49], [7, 18, 20, 41, 50], [16, 21, 26, 35, 46], [2, 10, 22, 48, 49], [5, 10, 17, 41, 45], [1, 9, 21, 36, 42], [3, 19, 20, 36, 51], [8, 11, 15, 30, 42], [4, 23, 33, 34, 43], [2, 9, 24, 39, 47], [17, 19, 40, 42, 45], [0, 8, 13, 28, 37], [6, 8, 25, 38, 46], [10, 11, 14, 29, 32], [3, 14, 33, 35, 38], [6, 16, 23, 36, 47], [0, 3, 18, 26, 27], [9, 16, 20, 32, 38], [7, 22, 25, 30, 40], [2, 4, 12, 37, 43], [5, 8, 9, 15, 31], [7, 12, 13, 28, 31], [13, 17, 24, 27, 29], [0, 1, 20, 26, 34]]
abbrev G_D5_52 : SimpleGraph (Fin 52) := ofLists 52 A_D5_52 (by decide +kernel) (by decide +kernel)
def S_D5_52 : Finset (Fin 52) := univ.filter fun v => v.val < 26
theorem chk_D5_52_0 : ∀ r < 28, 0 * 28 + r < 52 → ∀ v < 52, 0 * 28 + r ≠ v →
    (Jl A_D5_52 26 (0 * 28 + r) ∩ Jl A_D5_52 26 v).card + 2 ≤ (Jl A_D5_52 26 (0 * 28 + r)).card ∨ (Jl A_D5_52 26 (0 * 28 + r) ∩ Jl A_D5_52 26 v).card + 2 ≤ (Jl A_D5_52 26 v).card := by decide +kernel
theorem chk_D5_52_1 : ∀ r < 28, 1 * 28 + r < 52 → ∀ v < 52, 1 * 28 + r ≠ v →
    (Jl A_D5_52 26 (1 * 28 + r) ∩ Jl A_D5_52 26 v).card + 2 ≤ (Jl A_D5_52 26 (1 * 28 + r)).card ∨ (Jl A_D5_52 26 (1 * 28 + r) ∩ Jl A_D5_52 26 v).card + 2 ≤ (Jl A_D5_52 26 v).card := by decide +kernel
theorem code_D5_52 : IsCode G_D5_52 kDET S_D5_52 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 28 2 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D5_52_0, chk_D5_52_1])
theorem good_D5_52 : Good kDET 5 52 26 :=
  good_of kDET 5 G_D5_52 S_D5_52 27 10 0 (fun v => ⟨([0, 51, 28, 25, 3, 32, 40, 46, 39, 37, 25, 0, 26, 39, 41, 35, 45, 11, 44, 28, 11, 30, 46, 18, 8, 0, 44, 44, 39, 20, 35, 10, 17, 1, 51, 11, 34, 39, 17, 0, 25, 11, 35, 6, 0, 20, 25, 37, 8, 13, 17, 0] : List ℕ).getD v.val 0 % 52,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 3, 2, 3, 4, 3, 3, 2, 3, 2, 1, 3, 2, 3, 3, 4, 2, 2, 3, 2, 4, 3, 3, 3, 1, 2, 2, 2, 3, 3, 3, 3, 3, 2, 2, 3, 2, 3, 1, 2, 2, 3, 4, 1, 3, 2, 3, 3, 3, 3, 1] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D5_52 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 5`, `n = 54` (detectors `0, …, 26`). -/
def A_D5_54 : List (List ℕ) := [[18, 19, 27, 32, 53], [12, 26, 28, 29, 46], [3, 4, 14, 41, 51], [2, 34, 36, 38, 44], [2, 24, 37, 47, 53], [7, 14, 23, 31, 36], [8, 15, 30, 38, 50], [5, 17, 45, 47, 48], [6, 18, 22, 34, 45], [15, 24, 31, 35, 43], [12, 34, 35, 42, 46], [12, 17, 29, 39, 42], [1, 10, 11, 36, 49], [16, 19, 31, 37, 46], [2, 5, 27, 33, 36], [6, 9, 26, 39, 49], [13, 17, 25, 40, 44], [7, 11, 16, 21, 52], [0, 8, 21, 48, 51], [0, 13, 20, 33, 38], [19, 40, 43, 45, 50], [17, 18, 28, 40, 41], [8, 42, 47, 50, 51], [5, 29, 32, 35, 44], [4, 9, 26, 30, 32], [16, 41, 43, 49, 53], [1, 15, 24, 33, 52], [0, 14, 33, 34, 37], [1, 21, 31, 38, 40], [1, 11, 23, 48, 53], [6, 24, 31, 32, 45], [5, 9, 13, 28, 30], [0, 23, 24, 30, 51], [14, 19, 26, 27, 38], [3, 8, 10, 27, 47], [9, 10, 23, 41, 44], [3, 5, 12, 14, 50], [4, 13, 27, 43, 47], [3, 6, 19, 28, 33], [11, 15, 46, 48, 50], [16, 20, 21, 28, 42], [2, 21, 25, 35, 42], [10, 11, 22, 40, 41], [9, 20, 25, 37, 51], [3, 16, 23, 35, 52], [7, 8, 20, 30, 53], [1, 10, 13, 39, 52], [4, 7, 22, 34, 37], [7, 18, 29, 39, 49], [12, 15, 25, 48, 52], [6, 20, 22, 36, 39], [2, 18, 22, 32, 43], [17, 26, 44, 46, 49], [0, 4, 25, 29, 45]]
abbrev G_D5_54 : SimpleGraph (Fin 54) := ofLists 54 A_D5_54 (by decide +kernel) (by decide +kernel)
def S_D5_54 : Finset (Fin 54) := univ.filter fun v => v.val < 27
theorem chk_D5_54_0 : ∀ r < 27, 0 * 27 + r < 54 → ∀ v < 54, 0 * 27 + r ≠ v →
    (Jl A_D5_54 27 (0 * 27 + r) ∩ Jl A_D5_54 27 v).card + 2 ≤ (Jl A_D5_54 27 (0 * 27 + r)).card ∨ (Jl A_D5_54 27 (0 * 27 + r) ∩ Jl A_D5_54 27 v).card + 2 ≤ (Jl A_D5_54 27 v).card := by decide +kernel
theorem chk_D5_54_1 : ∀ r < 27, 1 * 27 + r < 54 → ∀ v < 54, 1 * 27 + r ≠ v →
    (Jl A_D5_54 27 (1 * 27 + r) ∩ Jl A_D5_54 27 v).card + 2 ≤ (Jl A_D5_54 27 (1 * 27 + r)).card ∨ (Jl A_D5_54 27 (1 * 27 + r) ∩ Jl A_D5_54 27 v).card + 2 ≤ (Jl A_D5_54 27 v).card := by decide +kernel
theorem code_D5_54 : IsCode G_D5_54 kDET S_D5_54 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 27 2 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D5_54_0, chk_D5_54_1])
theorem good_D5_54 : Good kDET 5 54 27 :=
  good_of kDET 5 G_D5_54 S_D5_54 29 1 0 (fun v => ⟨([0, 28, 51, 38, 53, 14, 8, 48, 18, 24, 34, 29, 49, 19, 27, 6, 13, 21, 0, 0, 19, 18, 8, 32, 32, 53, 33, 0, 21, 53, 32, 13, 0, 19, 27, 23, 14, 27, 19, 48, 21, 21, 22, 51, 23, 53, 13, 34, 18, 48, 20, 18, 17, 0] : List ℕ).getD v.val 0 % 54,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 4, 3, 3, 2, 3, 3, 3, 2, 3, 3, 3, 4, 2, 2, 4, 3, 3, 1, 1, 2, 2, 3, 2, 2, 2, 3, 1, 3, 2, 2, 3, 1, 2, 2, 3, 3, 2, 2, 3, 3, 3, 4, 3, 3, 2, 3, 3, 2, 3, 3, 2, 4, 1] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D5_54 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 5`, `n = 56` (detectors `0, …, 27`). -/
def A_D5_56 : List (List ℕ) := [[5, 17, 29, 33, 38], [10, 27, 46, 52, 55], [7, 22, 27, 36, 43], [12, 16, 19, 32, 34], [5, 29, 40, 45, 53], [0, 4, 18, 46, 54], [7, 39, 41, 43, 47], [2, 6, 9, 33, 53], [12, 23, 24, 48, 54], [7, 19, 21, 39, 48], [1, 15, 18, 36, 50], [25, 26, 40, 50, 52], [3, 8, 35, 40, 44], [17, 20, 34, 38, 51], [20, 36, 41, 46, 49], [10, 25, 30, 41, 51], [3, 26, 29, 37, 45], [0, 13, 23, 30, 47], [5, 10, 31, 51, 53], [3, 9, 28, 33, 35], [13, 14, 25, 42, 54], [9, 26, 28, 34, 49], [2, 29, 35, 37, 52], [8, 17, 37, 42, 55], [8, 27, 32, 45, 49], [11, 15, 20, 44, 47], [11, 16, 21, 31, 43], [1, 2, 24, 39, 42], [19, 21, 31, 38, 51], [0, 4, 16, 22, 42], [15, 17, 31, 34, 54], [18, 26, 28, 30, 39], [3, 24, 33, 36, 37], [0, 7, 19, 32, 50], [3, 13, 21, 30, 49], [12, 19, 22, 40, 45], [2, 10, 14, 32, 55], [16, 22, 23, 32, 43], [0, 13, 28, 44, 46], [6, 9, 27, 31, 44], [4, 11, 12, 35, 47], [6, 14, 15, 48, 55], [20, 23, 27, 29, 47], [2, 6, 26, 37, 52], [12, 25, 38, 39, 48], [4, 16, 24, 35, 51], [1, 5, 14, 38, 53], [6, 17, 25, 40, 42], [8, 9, 41, 44, 54], [14, 21, 24, 34, 50], [10, 11, 33, 49, 52], [13, 15, 18, 28, 45], [1, 11, 22, 43, 50], [4, 7, 18, 46, 55], [5, 8, 20, 30, 48], [1, 23, 36, 41, 53]]
abbrev G_D5_56 : SimpleGraph (Fin 56) := ofLists 56 A_D5_56 (by decide +kernel) (by decide +kernel)
def S_D5_56 : Finset (Fin 56) := univ.filter fun v => v.val < 28
theorem chk_D5_56_0 : ∀ r < 26, 0 * 26 + r < 56 → ∀ v < 56, 0 * 26 + r ≠ v →
    (Jl A_D5_56 28 (0 * 26 + r) ∩ Jl A_D5_56 28 v).card + 2 ≤ (Jl A_D5_56 28 (0 * 26 + r)).card ∨ (Jl A_D5_56 28 (0 * 26 + r) ∩ Jl A_D5_56 28 v).card + 2 ≤ (Jl A_D5_56 28 v).card := by decide +kernel
theorem chk_D5_56_1 : ∀ r < 26, 1 * 26 + r < 56 → ∀ v < 56, 1 * 26 + r ≠ v →
    (Jl A_D5_56 28 (1 * 26 + r) ∩ Jl A_D5_56 28 v).card + 2 ≤ (Jl A_D5_56 28 (1 * 26 + r)).card ∨ (Jl A_D5_56 28 (1 * 26 + r) ∩ Jl A_D5_56 28 v).card + 2 ≤ (Jl A_D5_56 28 v).card := by decide +kernel
theorem chk_D5_56_2 : ∀ r < 26, 2 * 26 + r < 56 → ∀ v < 56, 2 * 26 + r ≠ v →
    (Jl A_D5_56 28 (2 * 26 + r) ∩ Jl A_D5_56 28 v).card + 2 ≤ (Jl A_D5_56 28 (2 * 26 + r)).card ∨ (Jl A_D5_56 28 (2 * 26 + r) ∩ Jl A_D5_56 28 v).card + 2 ≤ (Jl A_D5_56 28 v).card := by decide +kernel
theorem code_D5_56 : IsCode G_D5_56 kDET S_D5_56 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 26 3 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D5_56_0, chk_D5_56_1, chk_D5_56_2])
theorem good_D5_56 : Good kDET 5 56 28 :=
  good_of kDET 5 G_D5_56 S_D5_56 29 0 0 (fun v => ⟨([0, 46, 7, 19, 5, 0, 47, 33, 54, 7, 18, 50, 44, 17, 46, 30, 29, 0, 5, 33, 54, 28, 29, 17, 32, 47, 31, 1, 38, 4, 17, 18, 33, 0, 13, 19, 32, 23, 0, 44, 4, 14, 23, 37, 38, 4, 5, 17, 54, 50, 33, 18, 50, 4, 5, 23] : List ℕ).getD v.val 0 % 56,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 3, 3, 2, 1, 3, 2, 3, 3, 3, 3, 3, 2, 3, 3, 4, 1, 2, 2, 3, 3, 4, 2, 3, 3, 4, 4, 2, 3, 2, 3, 2, 1, 3, 3, 3, 3, 1, 3, 3, 4, 3, 4, 2, 3, 2, 2, 3, 3, 2, 3, 3, 3, 2, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D5_56 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 5`, `n = 58` (detectors `0, …, 28`). -/
def A_D5_58 : List (List ℕ) := [[5, 8, 44, 49, 51], [3, 10, 26, 33, 43], [6, 15, 25, 32, 50], [1, 11, 25, 31, 39], [11, 19, 20, 34, 37], [0, 14, 23, 29, 56], [2, 22, 31, 48, 53], [27, 32, 35, 37, 44], [0, 19, 21, 34, 54], [24, 32, 36, 46, 47], [1, 22, 37, 47, 50], [3, 4, 33, 36, 41], [13, 17, 20, 45, 56], [12, 24, 39, 49, 52], [5, 36, 38, 39, 43], [2, 17, 30, 55, 56], [28, 40, 47, 49, 54], [12, 15, 22, 46, 54], [22, 28, 38, 41, 42], [4, 8, 24, 52, 53], [4, 12, 40, 46, 51], [8, 28, 30, 40, 41], [6, 10, 17, 18, 45], [5, 27, 35, 43, 57], [9, 13, 19, 29, 44], [2, 3, 35, 42, 48], [1, 27, 29, 55, 57], [7, 23, 26, 38, 53], [16, 18, 21, 48, 55], [5, 24, 26, 30, 50], [15, 21, 29, 45, 52], [3, 6, 32, 42, 43], [2, 7, 9, 31, 51], [1, 11, 36, 42, 49], [4, 8, 39, 40, 52], [7, 23, 25, 42, 53], [9, 11, 14, 33, 40], [4, 7, 10, 38, 46], [14, 18, 27, 37, 41], [3, 13, 14, 34, 51], [16, 20, 21, 34, 36], [11, 18, 21, 38, 43], [18, 25, 31, 33, 35], [1, 14, 23, 31, 41], [0, 7, 24, 54, 55], [12, 22, 30, 56, 57], [9, 17, 20, 37, 52], [9, 10, 16, 48, 50], [6, 25, 28, 47, 57], [0, 13, 16, 33, 56], [2, 10, 29, 47, 51], [0, 20, 32, 39, 50], [13, 19, 30, 34, 46], [6, 19, 27, 35, 54], [8, 16, 17, 44, 53], [15, 26, 28, 44, 57], [5, 12, 15, 45, 49], [23, 26, 45, 48, 55]]
abbrev G_D5_58 : SimpleGraph (Fin 58) := ofLists 58 A_D5_58 (by decide +kernel) (by decide +kernel)
def S_D5_58 : Finset (Fin 58) := univ.filter fun v => v.val < 29
theorem chk_D5_58_0 : ∀ r < 25, 0 * 25 + r < 58 → ∀ v < 58, 0 * 25 + r ≠ v →
    (Jl A_D5_58 29 (0 * 25 + r) ∩ Jl A_D5_58 29 v).card + 2 ≤ (Jl A_D5_58 29 (0 * 25 + r)).card ∨ (Jl A_D5_58 29 (0 * 25 + r) ∩ Jl A_D5_58 29 v).card + 2 ≤ (Jl A_D5_58 29 v).card := by decide +kernel
theorem chk_D5_58_1 : ∀ r < 25, 1 * 25 + r < 58 → ∀ v < 58, 1 * 25 + r ≠ v →
    (Jl A_D5_58 29 (1 * 25 + r) ∩ Jl A_D5_58 29 v).card + 2 ≤ (Jl A_D5_58 29 (1 * 25 + r)).card ∨ (Jl A_D5_58 29 (1 * 25 + r) ∩ Jl A_D5_58 29 v).card + 2 ≤ (Jl A_D5_58 29 v).card := by decide +kernel
theorem chk_D5_58_2 : ∀ r < 25, 2 * 25 + r < 58 → ∀ v < 58, 2 * 25 + r ≠ v →
    (Jl A_D5_58 29 (2 * 25 + r) ∩ Jl A_D5_58 29 v).card + 2 ≤ (Jl A_D5_58 29 (2 * 25 + r)).card ∨ (Jl A_D5_58 29 (2 * 25 + r) ∩ Jl A_D5_58 29 v).card + 2 ≤ (Jl A_D5_58 29 v).card := by decide +kernel
theorem code_D5_58 : IsCode G_D5_58 kDET S_D5_58 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 25 3 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D5_58_0, chk_D5_58_1, chk_D5_58_2])
theorem good_D5_58 : Good kDET 5 58 29 :=
  good_of kDET 5 G_D5_58 S_D5_58 29 5 0 (fun v => ⟨([0, 33, 32, 39, 19, 0, 53, 44, 0, 24, 50, 33, 56, 49, 5, 56, 49, 54, 38, 8, 51, 8, 45, 5, 44, 35, 55, 23, 21, 24, 21, 32, 51, 49, 8, 23, 14, 7, 14, 51, 21, 21, 33, 14, 0, 56, 20, 16, 57, 0, 51, 0, 19, 19, 8, 44, 5, 23] : List ℕ).getD v.val 0 % 58,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 3, 3, 3, 1, 4, 2, 1, 3, 3, 3, 3, 2, 2, 3, 2, 3, 4, 2, 2, 2, 4, 2, 2, 4, 3, 3, 3, 3, 3, 3, 2, 2, 2, 3, 3, 3, 3, 2, 3, 3, 3, 3, 1, 3, 3, 3, 4, 1, 2, 1, 3, 3, 2, 2, 2, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D5_58 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 5`, `n = 60` (detectors `0, …, 29`). -/
def A_D5_60 : List (List ℕ) := [[11, 18, 23, 49, 50], [9, 21, 25, 49, 51], [3, 16, 24, 33, 38], [2, 21, 31, 37, 43], [7, 12, 32, 34, 56], [7, 34, 35, 39, 45], [17, 31, 34, 52, 57], [4, 5, 14, 30, 53], [27, 38, 50, 54, 56], [1, 14, 42, 44, 48], [29, 37, 39, 42, 49], [0, 22, 36, 43, 44], [4, 25, 29, 33, 35], [24, 26, 27, 45, 50], [7, 9, 15, 46, 53], [14, 30, 31, 38, 58], [2, 17, 46, 51, 59], [6, 16, 28, 37, 48], [0, 20, 21, 48, 52], [22, 39, 41, 42, 46], [18, 36, 41, 47, 58], [1, 3, 18, 55, 56], [11, 19, 27, 30, 54], [0, 42, 44, 45, 47], [2, 13, 40, 41, 52], [1, 12, 40, 55, 59], [13, 35, 47, 55, 57], [8, 13, 22, 57, 58], [17, 29, 32, 36, 54], [10, 12, 28, 53, 59], [7, 15, 22, 33, 57], [3, 6, 15, 44, 45], [4, 28, 41, 43, 44], [2, 12, 30, 46, 53], [4, 5, 6, 53, 57], [5, 12, 26, 51, 54], [11, 20, 28, 38, 48], [3, 10, 17, 47, 55], [2, 8, 15, 36, 50], [5, 10, 19, 50, 55], [24, 25, 42, 46, 52], [19, 20, 24, 32, 56], [9, 10, 19, 23, 40], [3, 11, 32, 52, 59], [9, 11, 23, 31, 32], [5, 13, 23, 31, 48], [14, 16, 19, 33, 40], [20, 23, 26, 37, 58], [9, 17, 18, 36, 45], [0, 1, 10, 51, 58], [0, 8, 13, 38, 39], [1, 16, 35, 49, 56], [6, 18, 24, 40, 43], [7, 14, 29, 33, 34], [8, 22, 28, 35, 59], [21, 25, 26, 37, 39], [4, 8, 21, 41, 51], [6, 26, 27, 30, 34], [15, 20, 27, 47, 49], [16, 25, 29, 43, 54]]
abbrev G_D5_60 : SimpleGraph (Fin 60) := ofLists 60 A_D5_60 (by decide +kernel) (by decide +kernel)
def S_D5_60 : Finset (Fin 60) := univ.filter fun v => v.val < 30
theorem chk_D5_60_0 : ∀ r < 25, 0 * 25 + r < 60 → ∀ v < 60, 0 * 25 + r ≠ v →
    (Jl A_D5_60 30 (0 * 25 + r) ∩ Jl A_D5_60 30 v).card + 2 ≤ (Jl A_D5_60 30 (0 * 25 + r)).card ∨ (Jl A_D5_60 30 (0 * 25 + r) ∩ Jl A_D5_60 30 v).card + 2 ≤ (Jl A_D5_60 30 v).card := by decide +kernel
theorem chk_D5_60_1 : ∀ r < 25, 1 * 25 + r < 60 → ∀ v < 60, 1 * 25 + r ≠ v →
    (Jl A_D5_60 30 (1 * 25 + r) ∩ Jl A_D5_60 30 v).card + 2 ≤ (Jl A_D5_60 30 (1 * 25 + r)).card ∨ (Jl A_D5_60 30 (1 * 25 + r) ∩ Jl A_D5_60 30 v).card + 2 ≤ (Jl A_D5_60 30 v).card := by decide +kernel
theorem chk_D5_60_2 : ∀ r < 25, 2 * 25 + r < 60 → ∀ v < 60, 2 * 25 + r ≠ v →
    (Jl A_D5_60 30 (2 * 25 + r) ∩ Jl A_D5_60 30 v).card + 2 ≤ (Jl A_D5_60 30 (2 * 25 + r)).card ∨ (Jl A_D5_60 30 (2 * 25 + r) ∩ Jl A_D5_60 30 v).card + 2 ≤ (Jl A_D5_60 30 v).card := by decide +kernel
theorem code_D5_60 : IsCode G_D5_60 kDET S_D5_60 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 25 3 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D5_60_0, chk_D5_60_1, chk_D5_60_2])
theorem good_D5_60 : Good kDET 5 60 30 :=
  good_of kDET 5 G_D5_60 S_D5_60 30 7 0 (fun v => ⟨([0, 49, 38, 43, 32, 45, 52, 5, 50, 44, 49, 0, 25, 50, 9, 58, 51, 48, 0, 22, 18, 18, 11, 0, 52, 1, 47, 22, 36, 10, 22, 44, 43, 30, 6, 51, 11, 47, 50, 50, 52, 20, 23, 11, 11, 23, 19, 23, 18, 0, 0, 49, 18, 29, 22, 21, 21, 27, 49, 43] : List ℕ).getD v.val 0 % 60,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 3, 3, 4, 3, 3, 4, 2, 3, 2, 1, 4, 2, 4, 3, 3, 3, 1, 3, 2, 2, 2, 1, 3, 3, 3, 3, 3, 3, 3, 3, 3, 4, 4, 3, 2, 3, 2, 2, 3, 3, 2, 2, 2, 2, 4, 2, 2, 1, 1, 2, 2, 4, 3, 3, 3, 4, 2, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D5_60 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 5`, `n = 62` (detectors `0, …, 30`). -/
def A_D5_62 : List (List ℕ) := [[6, 9, 20, 39, 56], [17, 28, 30, 37, 45], [4, 5, 22, 33, 54], [4, 10, 29, 31, 59], [2, 3, 32, 41, 46], [2, 25, 36, 49, 52], [0, 32, 57, 58, 61], [25, 30, 35, 49, 55], [16, 33, 35, 44, 46], [0, 24, 29, 36, 50], [3, 30, 35, 42, 55], [16, 17, 48, 53, 60], [14, 19, 32, 40, 45], [14, 41, 44, 47, 58], [12, 13, 15, 31, 50], [14, 16, 35, 51, 61], [8, 11, 15, 54, 56], [1, 11, 18, 36, 38], [17, 39, 43, 44, 60], [12, 21, 23, 46, 48], [0, 21, 26, 40, 51], [19, 20, 44, 57, 59], [2, 34, 37, 42, 61], [19, 38, 41, 49, 50], [9, 31, 42, 43, 56], [5, 7, 27, 37, 60], [20, 33, 39, 45, 58], [25, 38, 40, 47, 48], [1, 34, 47, 51, 57], [3, 9, 34, 53, 54], [1, 7, 10, 43, 52], [3, 14, 24, 39, 55], [4, 6, 12, 34, 48], [2, 8, 26, 49, 53], [22, 28, 29, 32, 44], [7, 8, 10, 15, 43], [5, 9, 17, 42, 58], [1, 22, 25, 56, 58], [17, 23, 27, 41, 60], [0, 18, 26, 31, 50], [12, 20, 27, 53, 57], [4, 13, 23, 38, 60], [10, 22, 24, 36, 47], [18, 24, 30, 35, 59], [8, 13, 18, 21, 34], [1, 12, 26, 51, 59], [4, 8, 19, 52, 57], [13, 27, 28, 42, 54], [11, 19, 27, 32, 53], [5, 7, 23, 33, 61], [9, 14, 23, 39, 51], [15, 20, 28, 45, 50], [5, 30, 46, 56, 61], [11, 29, 33, 40, 48], [2, 16, 29, 47, 55], [7, 10, 31, 54, 59], [0, 16, 24, 37, 52], [6, 21, 28, 40, 46], [6, 13, 26, 36, 37], [3, 21, 43, 45, 55], [11, 18, 25, 38, 41], [6, 15, 22, 49, 52]]
abbrev G_D5_62 : SimpleGraph (Fin 62) := ofLists 62 A_D5_62 (by decide +kernel) (by decide +kernel)
def S_D5_62 : Finset (Fin 62) := univ.filter fun v => v.val < 31
theorem chk_D5_62_0 : ∀ r < 24, 0 * 24 + r < 62 → ∀ v < 62, 0 * 24 + r ≠ v →
    (Jl A_D5_62 31 (0 * 24 + r) ∩ Jl A_D5_62 31 v).card + 2 ≤ (Jl A_D5_62 31 (0 * 24 + r)).card ∨ (Jl A_D5_62 31 (0 * 24 + r) ∩ Jl A_D5_62 31 v).card + 2 ≤ (Jl A_D5_62 31 v).card := by decide +kernel
theorem chk_D5_62_1 : ∀ r < 24, 1 * 24 + r < 62 → ∀ v < 62, 1 * 24 + r ≠ v →
    (Jl A_D5_62 31 (1 * 24 + r) ∩ Jl A_D5_62 31 v).card + 2 ≤ (Jl A_D5_62 31 (1 * 24 + r)).card ∨ (Jl A_D5_62 31 (1 * 24 + r) ∩ Jl A_D5_62 31 v).card + 2 ≤ (Jl A_D5_62 31 v).card := by decide +kernel
theorem chk_D5_62_2 : ∀ r < 24, 2 * 24 + r < 62 → ∀ v < 62, 2 * 24 + r ≠ v →
    (Jl A_D5_62 31 (2 * 24 + r) ∩ Jl A_D5_62 31 v).card + 2 ≤ (Jl A_D5_62 31 (2 * 24 + r)).card ∨ (Jl A_D5_62 31 (2 * 24 + r) ∩ Jl A_D5_62 31 v).card + 2 ≤ (Jl A_D5_62 31 v).card := by decide +kernel
theorem code_D5_62 : IsCode G_D5_62 kDET S_D5_62 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 24 3 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D5_62_0, chk_D5_62_1, chk_D5_62_2])
theorem good_D5_62 : Good kDET 5 62 31 :=
  good_of kDET 5 G_D5_62 S_D5_62 31 3 0 (fun v => ⟨([0, 37, 4, 29, 32, 36, 0, 49, 16, 0, 42, 16, 32, 58, 50, 61, 56, 36, 39, 21, 0, 20, 61, 50, 9, 37, 20, 40, 57, 9, 52, 39, 6, 26, 32, 15, 9, 56, 17, 0, 20, 4, 24, 24, 21, 26, 57, 28, 32, 61, 9, 20, 56, 29, 29, 31, 0, 6, 6, 21, 18, 6] : List ℕ).getD v.val 0 % 62,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 4, 3, 3, 3, 1, 4, 3, 1, 4, 3, 3, 3, 3, 3, 2, 3, 2, 3, 1, 2, 3, 3, 2, 3, 2, 3, 3, 2, 3, 2, 2, 3, 3, 4, 2, 2, 4, 1, 2, 4, 3, 3, 3, 3, 3, 4, 3, 3, 2, 2, 2, 3, 3, 3, 1, 2, 2, 3, 3, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D5_62 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 5`, `n = 64` (detectors `0, …, 31`). -/
def A_D5_64 : List (List ℕ) := [[7, 8, 37, 41, 61], [13, 16, 41, 58, 63], [7, 26, 35, 36, 55], [24, 42, 53, 59, 63], [9, 23, 28, 46, 57], [13, 26, 34, 52, 54], [29, 33, 52, 61, 63], [0, 2, 16, 51, 58], [0, 18, 27, 39, 47], [4, 12, 36, 38, 62], [15, 21, 31, 43, 52], [25, 32, 42, 44, 60], [9, 21, 29, 49, 59], [1, 5, 23, 35, 62], [24, 25, 44, 50, 57], [10, 27, 46, 48, 54], [1, 7, 17, 39, 42], [16, 24, 33, 34, 47], [8, 38, 43, 50, 60], [25, 29, 39, 46, 49], [22, 36, 40, 41, 47], [10, 12, 40, 50, 53], [20, 27, 28, 32, 48], [4, 13, 37, 40, 45], [3, 14, 17, 32, 51], [11, 14, 19, 33, 38], [2, 5, 30, 53, 61], [8, 15, 22, 43, 56], [4, 22, 55, 56, 60], [6, 12, 19, 43, 59], [26, 34, 45, 48, 56], [10, 35, 44, 45, 51], [11, 22, 24, 48, 62], [6, 17, 25, 43, 57], [5, 17, 30, 37, 52], [2, 13, 31, 46, 62], [2, 9, 20, 39, 53], [0, 23, 34, 47, 61], [9, 18, 25, 42, 54], [8, 16, 19, 36, 44], [20, 21, 23, 47, 48], [0, 1, 20, 54, 60], [3, 11, 16, 38, 49], [10, 18, 27, 29, 33], [11, 14, 31, 39, 61], [23, 30, 31, 55, 63], [4, 15, 19, 35, 60], [8, 17, 20, 37, 40], [15, 22, 30, 32, 40], [12, 19, 42, 54, 63], [14, 18, 21, 53, 57], [7, 24, 31, 55, 57], [5, 6, 10, 34, 58], [3, 21, 26, 36, 50], [5, 15, 38, 41, 49], [2, 28, 45, 51, 56], [27, 28, 30, 55, 59], [4, 14, 33, 50, 51], [1, 7, 52, 59, 62], [3, 12, 29, 56, 58], [11, 18, 28, 41, 46], [0, 6, 26, 37, 44], [9, 13, 32, 35, 58], [1, 3, 6, 45, 49]]
abbrev G_D5_64 : SimpleGraph (Fin 64) := ofLists 64 A_D5_64 (by decide +kernel) (by decide +kernel)
def S_D5_64 : Finset (Fin 64) := univ.filter fun v => v.val < 32
theorem chk_D5_64_0 : ∀ r < 23, 0 * 23 + r < 64 → ∀ v < 64, 0 * 23 + r ≠ v →
    (Jl A_D5_64 32 (0 * 23 + r) ∩ Jl A_D5_64 32 v).card + 2 ≤ (Jl A_D5_64 32 (0 * 23 + r)).card ∨ (Jl A_D5_64 32 (0 * 23 + r) ∩ Jl A_D5_64 32 v).card + 2 ≤ (Jl A_D5_64 32 v).card := by decide +kernel
theorem chk_D5_64_1 : ∀ r < 23, 1 * 23 + r < 64 → ∀ v < 64, 1 * 23 + r ≠ v →
    (Jl A_D5_64 32 (1 * 23 + r) ∩ Jl A_D5_64 32 v).card + 2 ≤ (Jl A_D5_64 32 (1 * 23 + r)).card ∨ (Jl A_D5_64 32 (1 * 23 + r) ∩ Jl A_D5_64 32 v).card + 2 ≤ (Jl A_D5_64 32 v).card := by decide +kernel
theorem chk_D5_64_2 : ∀ r < 23, 2 * 23 + r < 64 → ∀ v < 64, 2 * 23 + r ≠ v →
    (Jl A_D5_64 32 (2 * 23 + r) ∩ Jl A_D5_64 32 v).card + 2 ≤ (Jl A_D5_64 32 (2 * 23 + r)).card ∨ (Jl A_D5_64 32 (2 * 23 + r) ∩ Jl A_D5_64 32 v).card + 2 ≤ (Jl A_D5_64 32 v).card := by decide +kernel
theorem code_D5_64 : IsCode G_D5_64 kDET S_D5_64 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 23 3 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D5_64_0, chk_D5_64_1, chk_D5_64_2])
theorem good_D5_64 : Good kDET 5 64 32 :=
  good_of kDET 5 G_D5_64 S_D5_64 32 11 0 (fun v => ⟨([0, 41, 7, 42, 23, 34, 61, 0, 0, 36, 31, 60, 59, 23, 44, 27, 7, 16, 8, 39, 41, 50, 27, 37, 51, 38, 61, 8, 60, 6, 34, 51, 24, 6, 37, 2, 2, 0, 18, 8, 47, 0, 16, 18, 61, 23, 60, 8, 15, 54, 18, 7, 58, 26, 41, 2, 27, 51, 7, 58, 41, 0, 58, 1] : List ℕ).getD v.val 0 % 64,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 2, 4, 3, 3, 2, 1, 1, 4, 4, 3, 4, 3, 3, 3, 2, 3, 2, 3, 2, 4, 3, 2, 3, 4, 2, 2, 3, 3, 3, 3, 4, 3, 2, 3, 3, 1, 3, 2, 3, 1, 3, 3, 2, 3, 3, 2, 4, 3, 3, 2, 3, 3, 2, 3, 3, 3, 2, 3, 2, 1, 3, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D5_64 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 5`, `n = 66` (detectors `0, …, 32`). -/
def A_D5_66 : List (List ℕ) := [[14, 17, 21, 43, 57], [11, 24, 38, 40, 54], [5, 31, 32, 50, 57], [14, 19, 30, 40, 52], [6, 9, 24, 33, 53], [2, 26, 46, 56, 62], [4, 18, 29, 37, 47], [12, 18, 35, 51, 55], [25, 26, 37, 52, 64], [4, 27, 35, 45, 60], [26, 27, 36, 62, 65], [1, 16, 28, 34, 49], [7, 22, 28, 41, 48], [14, 47, 49, 50, 58], [0, 3, 13, 44, 59], [18, 41, 42, 55, 57], [11, 33, 42, 48, 54], [0, 36, 39, 48, 60], [6, 7, 15, 43, 61], [3, 23, 32, 47, 52], [25, 27, 37, 54, 56], [0, 25, 39, 62, 63], [12, 43, 44, 46, 58], [19, 36, 46, 61, 63], [1, 4, 29, 35, 59], [8, 20, 21, 34, 59], [5, 8, 10, 49, 53], [9, 10, 20, 38, 41], [11, 12, 42, 50, 51], [6, 24, 44, 45, 65], [3, 33, 34, 58, 61], [2, 40, 55, 60, 63], [2, 19, 39, 45, 64], [4, 16, 30, 47, 64], [11, 25, 30, 43, 62], [7, 9, 24, 44, 48], [10, 17, 23, 46, 54], [6, 8, 20, 59, 65], [1, 27, 41, 45, 58], [17, 21, 32, 43, 45], [1, 3, 31, 53, 59], [12, 15, 27, 38, 54], [15, 16, 28, 51, 53], [0, 18, 22, 34, 39], [14, 22, 29, 35, 56], [9, 29, 32, 38, 39], [5, 22, 23, 36, 57], [6, 13, 19, 33, 49], [12, 16, 17, 35, 60], [11, 13, 26, 47, 51], [2, 13, 28, 51, 53], [7, 28, 42, 49, 50], [3, 8, 19, 62, 63], [4, 26, 40, 42, 50], [1, 16, 20, 36, 41], [7, 15, 31, 56, 60], [5, 20, 44, 55, 61], [0, 2, 15, 46, 61], [13, 22, 30, 38, 65], [14, 24, 25, 37, 40], [9, 17, 31, 48, 55], [18, 23, 30, 56, 57], [5, 10, 21, 34, 52], [21, 23, 31, 52, 64], [8, 32, 33, 63, 65], [10, 29, 37, 58, 64]]
abbrev G_D5_66 : SimpleGraph (Fin 66) := ofLists 66 A_D5_66 (by decide +kernel) (by decide +kernel)
def S_D5_66 : Finset (Fin 66) := univ.filter fun v => v.val < 33
theorem chk_D5_66_0 : ∀ r < 22, 0 * 22 + r < 66 → ∀ v < 66, 0 * 22 + r ≠ v →
    (Jl A_D5_66 33 (0 * 22 + r) ∩ Jl A_D5_66 33 v).card + 2 ≤ (Jl A_D5_66 33 (0 * 22 + r)).card ∨ (Jl A_D5_66 33 (0 * 22 + r) ∩ Jl A_D5_66 33 v).card + 2 ≤ (Jl A_D5_66 33 v).card := by decide +kernel
theorem chk_D5_66_1 : ∀ r < 22, 1 * 22 + r < 66 → ∀ v < 66, 1 * 22 + r ≠ v →
    (Jl A_D5_66 33 (1 * 22 + r) ∩ Jl A_D5_66 33 v).card + 2 ≤ (Jl A_D5_66 33 (1 * 22 + r)).card ∨ (Jl A_D5_66 33 (1 * 22 + r) ∩ Jl A_D5_66 33 v).card + 2 ≤ (Jl A_D5_66 33 v).card := by decide +kernel
theorem chk_D5_66_2 : ∀ r < 22, 2 * 22 + r < 66 → ∀ v < 66, 2 * 22 + r ≠ v →
    (Jl A_D5_66 33 (2 * 22 + r) ∩ Jl A_D5_66 33 v).card + 2 ≤ (Jl A_D5_66 33 (2 * 22 + r)).card ∨ (Jl A_D5_66 33 (2 * 22 + r) ∩ Jl A_D5_66 33 v).card + 2 ≤ (Jl A_D5_66 33 v).card := by decide +kernel
theorem code_D5_66 : IsCode G_D5_66 kDET S_D5_66 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 22 3 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D5_66_0, chk_D5_66_1, chk_D5_66_2])
theorem good_D5_66 : Good kDET 5 66 33 :=
  good_of kDET 5 G_D5_66 S_D5_66 33 4 0 (fun v => ⟨([0, 40, 57, 14, 24, 62, 18, 18, 25, 60, 36, 34, 48, 14, 0, 57, 48, 0, 43, 3, 25, 0, 43, 36, 59, 21, 49, 10, 50, 44, 3, 60, 39, 30, 43, 44, 17, 59, 58, 17, 3, 15, 15, 0, 14, 39, 57, 13, 17, 13, 13, 49, 3, 40, 36, 60, 44, 0, 13, 14, 17, 57, 21, 21, 63, 58] : List ℕ).getD v.val 0 % 66,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 4, 2, 2, 4, 3, 3, 3, 3, 3, 3, 3, 3, 2, 1, 2, 3, 1, 2, 3, 3, 1, 2, 3, 3, 2, 4, 4, 4, 3, 3, 3, 3, 4, 2, 3, 2, 3, 4, 2, 3, 3, 3, 1, 2, 3, 2, 3, 2, 3, 3, 4, 3, 4, 3, 3, 3, 1, 3, 2, 2, 2, 2, 2, 3, 4] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D5_66 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 5`, `n = 68` (detectors `0, …, 33`). -/
def A_D5_68 : List (List ℕ) := [[11, 15, 26, 51, 60], [17, 44, 49, 56, 62], [10, 16, 32, 36, 39], [7, 18, 35, 46, 49], [7, 43, 57, 58, 60], [30, 36, 38, 50, 54], [19, 29, 33, 53, 67], [3, 4, 19, 55, 61], [16, 17, 35, 41, 48], [11, 12, 22, 41, 56], [2, 28, 31, 45, 61], [0, 9, 58, 66, 67], [9, 50, 61, 62, 67], [14, 30, 46, 48, 50], [13, 20, 23, 40, 47], [0, 33, 54, 59, 63], [2, 8, 25, 53, 66], [1, 8, 28, 60, 65], [3, 21, 26, 37, 42], [6, 7, 38, 40, 63], [14, 33, 55, 57, 65], [18, 30, 46, 51, 56], [9, 28, 39, 44, 54], [14, 35, 43, 63, 65], [25, 27, 31, 58, 64], [16, 24, 43, 47, 59], [0, 18, 45, 53, 57], [24, 36, 37, 41, 47], [10, 17, 22, 34, 52], [6, 39, 40, 55, 62], [5, 13, 21, 34, 49], [10, 24, 38, 52, 55], [2, 34, 37, 44, 64], [6, 15, 20, 42, 64], [28, 30, 32, 38, 52], [3, 8, 23, 46, 61], [2, 5, 27, 50, 63], [18, 27, 32, 39, 43], [5, 19, 31, 34, 52], [2, 22, 29, 37, 64], [14, 19, 29, 60, 64], [8, 9, 27, 53, 63], [18, 33, 45, 49, 57], [4, 23, 25, 37, 51], [1, 22, 32, 45, 66], [10, 26, 42, 44, 67], [3, 13, 21, 35, 52], [14, 25, 27, 57, 62], [8, 13, 51, 53, 56], [1, 3, 30, 42, 59], [5, 12, 13, 36, 66], [0, 21, 43, 48, 58], [28, 31, 34, 38, 46], [6, 16, 26, 41, 48], [5, 15, 22, 55, 56], [7, 20, 29, 31, 54], [1, 9, 21, 48, 54], [4, 20, 26, 42, 47], [4, 11, 24, 51, 65], [15, 25, 49, 65, 67], [0, 4, 17, 40, 61], [7, 10, 12, 35, 60], [1, 12, 29, 47, 66], [15, 19, 23, 36, 41], [24, 32, 33, 39, 40], [17, 20, 23, 58, 59], [11, 16, 44, 50, 62], [6, 11, 12, 45, 59]]
abbrev G_D5_68 : SimpleGraph (Fin 68) := ofLists 68 A_D5_68 (by decide +kernel) (by decide +kernel)
def S_D5_68 : Finset (Fin 68) := univ.filter fun v => v.val < 34
theorem chk_D5_68_0 : ∀ r < 22, 0 * 22 + r < 68 → ∀ v < 68, 0 * 22 + r ≠ v →
    (Jl A_D5_68 34 (0 * 22 + r) ∩ Jl A_D5_68 34 v).card + 2 ≤ (Jl A_D5_68 34 (0 * 22 + r)).card ∨ (Jl A_D5_68 34 (0 * 22 + r) ∩ Jl A_D5_68 34 v).card + 2 ≤ (Jl A_D5_68 34 v).card := by decide +kernel
theorem chk_D5_68_1 : ∀ r < 22, 1 * 22 + r < 68 → ∀ v < 68, 1 * 22 + r ≠ v →
    (Jl A_D5_68 34 (1 * 22 + r) ∩ Jl A_D5_68 34 v).card + 2 ≤ (Jl A_D5_68 34 (1 * 22 + r)).card ∨ (Jl A_D5_68 34 (1 * 22 + r) ∩ Jl A_D5_68 34 v).card + 2 ≤ (Jl A_D5_68 34 v).card := by decide +kernel
theorem chk_D5_68_2 : ∀ r < 22, 2 * 22 + r < 68 → ∀ v < 68, 2 * 22 + r ≠ v →
    (Jl A_D5_68 34 (2 * 22 + r) ∩ Jl A_D5_68 34 v).card + 2 ≤ (Jl A_D5_68 34 (2 * 22 + r)).card ∨ (Jl A_D5_68 34 (2 * 22 + r) ∩ Jl A_D5_68 34 v).card + 2 ≤ (Jl A_D5_68 34 v).card := by decide +kernel
theorem chk_D5_68_3 : ∀ r < 22, 3 * 22 + r < 68 → ∀ v < 68, 3 * 22 + r ≠ v →
    (Jl A_D5_68 34 (3 * 22 + r) ∩ Jl A_D5_68 34 v).card + 2 ≤ (Jl A_D5_68 34 (3 * 22 + r)).card ∨ (Jl A_D5_68 34 (3 * 22 + r) ∩ Jl A_D5_68 34 v).card + 2 ≤ (Jl A_D5_68 34 v).card := by decide +kernel
theorem code_D5_68 : IsCode G_D5_68 kDET S_D5_68 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 22 4 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D5_68_0, chk_D5_68_1, chk_D5_68_2, chk_D5_68_3])
theorem good_D5_68 : Good kDET 5 68 34 :=
  good_of kDET 5 G_D5_68 S_D5_68 34 28 0 (fun v => ⟨([0, 17, 16, 18, 60, 54, 67, 4, 48, 11, 45, 0, 9, 48, 40, 0, 66, 60, 26, 63, 33, 51, 9, 63, 58, 59, 0, 41, 17, 40, 21, 24, 44, 15, 30, 61, 63, 18, 5, 22, 60, 9, 33, 51, 66, 26, 21, 57, 51, 59, 66, 0, 46, 26, 15, 54, 9, 26, 11, 15, 0, 60, 66, 15, 33, 58, 11, 11] : List ℕ).getD v.val 0 % 68,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 4, 3, 2, 3, 3, 3, 3, 2, 3, 1, 3, 3, 3, 1, 3, 2, 2, 3, 3, 2, 3, 3, 3, 3, 1, 4, 3, 3, 3, 4, 4, 2, 4, 3, 3, 3, 4, 4, 2, 3, 3, 2, 3, 2, 3, 3, 2, 3, 3, 1, 4, 2, 2, 3, 3, 2, 2, 2, 1, 2, 3, 2, 3, 3, 2, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D5_68 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 5`, `n = 70` (detectors `0, …, 34`). -/
def A_D5_70 : List (List ℕ) := [[27, 29, 33, 37, 48], [6, 15, 33, 40, 50], [4, 20, 37, 57, 59], [23, 29, 40, 54, 59], [2, 10, 31, 39, 61], [12, 14, 31, 56, 63], [1, 17, 36, 45, 47], [16, 46, 51, 62, 64], [13, 49, 51, 59, 66], [21, 38, 40, 52, 61], [4, 24, 26, 45, 69], [17, 51, 60, 63, 67], [5, 16, 17, 18, 35], [8, 23, 30, 43, 68], [5, 50, 58, 60, 65], [1, 21, 36, 42, 62], [7, 12, 19, 56, 67], [6, 11, 12, 57, 66], [12, 43, 49, 61, 69], [16, 22, 44, 55, 66], [2, 25, 28, 30, 62], [9, 15, 27, 45, 60], [19, 25, 26, 38, 47], [3, 13, 34, 36, 41], [10, 37, 44, 58, 68], [20, 22, 43, 44, 53], [10, 22, 42, 46, 48], [0, 21, 35, 39, 41], [20, 41, 49, 64, 67], [0, 3, 32, 52, 65], [13, 20, 35, 54, 65], [4, 5, 48, 50, 53], [29, 38, 56, 58, 69], [0, 1, 55, 63, 64], [23, 46, 52, 57, 68], [12, 27, 30, 40, 48], [6, 15, 23, 38, 50], [0, 2, 24, 52, 64], [9, 22, 32, 36, 62], [4, 27, 44, 54, 58], [1, 3, 9, 35, 50], [23, 27, 28, 45, 47], [15, 26, 55, 58, 63], [13, 18, 25, 46, 56], [19, 24, 25, 39, 66], [6, 10, 21, 41, 53], [7, 26, 34, 43, 65], [6, 22, 41, 55, 68], [0, 26, 31, 35, 66], [8, 18, 28, 54, 61], [1, 14, 31, 36, 40], [7, 8, 11, 52, 59], [9, 29, 34, 37, 51], [25, 31, 45, 62, 67], [3, 30, 39, 49, 59], [19, 33, 42, 47, 61], [5, 16, 32, 43, 67], [2, 17, 34, 60, 63], [14, 24, 32, 39, 42], [2, 3, 8, 51, 54], [11, 14, 21, 57, 65], [4, 9, 18, 49, 55], [7, 15, 20, 38, 53], [5, 11, 33, 42, 57], [7, 28, 33, 37, 69], [14, 29, 30, 46, 60], [8, 17, 19, 44, 48], [11, 16, 28, 53, 56], [13, 24, 34, 47, 69], [10, 18, 32, 64, 68]]
abbrev G_D5_70 : SimpleGraph (Fin 70) := ofLists 70 A_D5_70 (by decide +kernel) (by decide +kernel)
def S_D5_70 : Finset (Fin 70) := univ.filter fun v => v.val < 35
theorem chk_D5_70_0 : ∀ r < 21, 0 * 21 + r < 70 → ∀ v < 70, 0 * 21 + r ≠ v →
    (Jl A_D5_70 35 (0 * 21 + r) ∩ Jl A_D5_70 35 v).card + 2 ≤ (Jl A_D5_70 35 (0 * 21 + r)).card ∨ (Jl A_D5_70 35 (0 * 21 + r) ∩ Jl A_D5_70 35 v).card + 2 ≤ (Jl A_D5_70 35 v).card := by decide +kernel
theorem chk_D5_70_1 : ∀ r < 21, 1 * 21 + r < 70 → ∀ v < 70, 1 * 21 + r ≠ v →
    (Jl A_D5_70 35 (1 * 21 + r) ∩ Jl A_D5_70 35 v).card + 2 ≤ (Jl A_D5_70 35 (1 * 21 + r)).card ∨ (Jl A_D5_70 35 (1 * 21 + r) ∩ Jl A_D5_70 35 v).card + 2 ≤ (Jl A_D5_70 35 v).card := by decide +kernel
theorem chk_D5_70_2 : ∀ r < 21, 2 * 21 + r < 70 → ∀ v < 70, 2 * 21 + r ≠ v →
    (Jl A_D5_70 35 (2 * 21 + r) ∩ Jl A_D5_70 35 v).card + 2 ≤ (Jl A_D5_70 35 (2 * 21 + r)).card ∨ (Jl A_D5_70 35 (2 * 21 + r) ∩ Jl A_D5_70 35 v).card + 2 ≤ (Jl A_D5_70 35 v).card := by decide +kernel
theorem chk_D5_70_3 : ∀ r < 21, 3 * 21 + r < 70 → ∀ v < 70, 3 * 21 + r ≠ v →
    (Jl A_D5_70 35 (3 * 21 + r) ∩ Jl A_D5_70 35 v).card + 2 ≤ (Jl A_D5_70 35 (3 * 21 + r)).card ∨ (Jl A_D5_70 35 (3 * 21 + r) ∩ Jl A_D5_70 35 v).card + 2 ≤ (Jl A_D5_70 35 v).card := by decide +kernel
theorem code_D5_70 : IsCode G_D5_70 kDET S_D5_70 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 21 4 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D5_70_0, chk_D5_70_1, chk_D5_70_2, chk_D5_70_3])
theorem good_D5_70 : Good kDET 5 70 35 :=
  good_of kDET 5 G_D5_70 S_D5_70 35 12 0 (fun v => ⟨([0, 33, 37, 29, 39, 63, 1, 64, 66, 21, 24, 63, 5, 30, 65, 21, 56, 66, 69, 55, 2, 27, 26, 41, 37, 44, 48, 0, 41, 0, 35, 48, 29, 0, 52, 27, 15, 0, 32, 27, 35, 27, 55, 56, 39, 21, 65, 41, 0, 54, 1, 52, 29, 31, 39, 33, 32, 63, 39, 3, 21, 55, 15, 33, 33, 29, 48, 28, 24, 32] : List ℕ).getD v.val 0 % 70,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 2, 2, 3, 3, 3, 3, 3, 3, 3, 3, 4, 4, 3, 3, 4, 3, 4, 3, 3, 2, 3, 3, 2, 4, 2, 1, 3, 1, 3, 2, 2, 1, 3, 2, 4, 1, 3, 2, 3, 2, 3, 4, 3, 3, 3, 3, 1, 4, 3, 3, 2, 3, 3, 2, 3, 3, 3, 3, 3, 3, 4, 2, 2, 2, 2, 4, 3, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D5_70 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 5`, `n = 72` (detectors `0, …, 35`). -/
def A_D5_72 : List (List ℕ) := [[34, 41, 58, 59, 60], [25, 40, 55, 60, 64], [28, 34, 39, 46, 49], [6, 14, 21, 45, 52], [6, 10, 41, 47, 54], [15, 24, 28, 36, 58], [3, 4, 13, 36, 46], [32, 38, 47, 50, 51], [16, 23, 35, 45, 58], [12, 34, 48, 55, 57], [4, 12, 17, 19, 43], [14, 18, 30, 37, 40], [9, 10, 28, 44, 67], [6, 36, 42, 51, 70], [3, 11, 47, 56, 65], [5, 29, 39, 62, 66], [8, 32, 40, 52, 57], [10, 36, 42, 49, 64], [11, 19, 38, 60, 68], [10, 18, 22, 63, 69], [26, 37, 56, 62, 70], [3, 32, 53, 56, 61], [19, 43, 50, 55, 66], [8, 26, 41, 42, 69], [5, 43, 53, 63, 67], [1, 27, 33, 51, 67], [20, 23, 33, 48, 50], [25, 29, 44, 48, 71], [2, 5, 12, 54, 63], [15, 27, 35, 61, 70], [11, 38, 64, 66, 69], [33, 49, 52, 53, 68], [7, 16, 21, 59, 62], [25, 26, 31, 46, 71], [0, 2, 9, 37, 71], [8, 29, 59, 65, 68], [5, 6, 13, 17, 68], [11, 20, 34, 41, 60], [7, 18, 30, 61, 62], [2, 15, 42, 57, 71], [1, 11, 16, 42, 53], [0, 4, 23, 37, 66], [13, 17, 23, 39, 40], [10, 22, 24, 61, 66], [12, 27, 49, 55, 67], [3, 8, 46, 67, 71], [2, 6, 33, 45, 58], [4, 7, 14, 52, 62], [9, 26, 27, 54, 65], [2, 17, 31, 44, 59], [7, 22, 26, 52, 56], [7, 13, 25, 55, 64], [3, 16, 31, 47, 50], [21, 24, 31, 40, 61], [4, 28, 48, 59, 70], [1, 9, 22, 44, 51], [14, 20, 21, 50, 65], [9, 16, 39, 63, 70], [0, 5, 8, 46, 63], [0, 32, 35, 49, 54], [0, 1, 18, 37, 64], [21, 29, 38, 43, 53], [15, 20, 32, 38, 47], [19, 24, 28, 57, 58], [1, 17, 30, 51, 60], [14, 35, 48, 56, 69], [15, 22, 30, 41, 43], [12, 24, 25, 44, 45], [18, 31, 35, 36, 69], [19, 23, 30, 65, 68], [13, 20, 29, 54, 57], [27, 33, 34, 39, 45]]
abbrev G_D5_72 : SimpleGraph (Fin 72) := ofLists 72 A_D5_72 (by decide +kernel) (by decide +kernel)
def S_D5_72 : Finset (Fin 72) := univ.filter fun v => v.val < 36
theorem chk_D5_72_0 : ∀ r < 20, 0 * 20 + r < 72 → ∀ v < 72, 0 * 20 + r ≠ v →
    (Jl A_D5_72 36 (0 * 20 + r) ∩ Jl A_D5_72 36 v).card + 2 ≤ (Jl A_D5_72 36 (0 * 20 + r)).card ∨ (Jl A_D5_72 36 (0 * 20 + r) ∩ Jl A_D5_72 36 v).card + 2 ≤ (Jl A_D5_72 36 v).card := by decide +kernel
theorem chk_D5_72_1 : ∀ r < 20, 1 * 20 + r < 72 → ∀ v < 72, 1 * 20 + r ≠ v →
    (Jl A_D5_72 36 (1 * 20 + r) ∩ Jl A_D5_72 36 v).card + 2 ≤ (Jl A_D5_72 36 (1 * 20 + r)).card ∨ (Jl A_D5_72 36 (1 * 20 + r) ∩ Jl A_D5_72 36 v).card + 2 ≤ (Jl A_D5_72 36 v).card := by decide +kernel
theorem chk_D5_72_2 : ∀ r < 20, 2 * 20 + r < 72 → ∀ v < 72, 2 * 20 + r ≠ v →
    (Jl A_D5_72 36 (2 * 20 + r) ∩ Jl A_D5_72 36 v).card + 2 ≤ (Jl A_D5_72 36 (2 * 20 + r)).card ∨ (Jl A_D5_72 36 (2 * 20 + r) ∩ Jl A_D5_72 36 v).card + 2 ≤ (Jl A_D5_72 36 v).card := by decide +kernel
theorem chk_D5_72_3 : ∀ r < 20, 3 * 20 + r < 72 → ∀ v < 72, 3 * 20 + r ≠ v →
    (Jl A_D5_72 36 (3 * 20 + r) ∩ Jl A_D5_72 36 v).card + 2 ≤ (Jl A_D5_72 36 (3 * 20 + r)).card ∨ (Jl A_D5_72 36 (3 * 20 + r) ∩ Jl A_D5_72 36 v).card + 2 ≤ (Jl A_D5_72 36 v).card := by decide +kernel
theorem code_D5_72 : IsCode G_D5_72 kDET S_D5_72 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 20 4 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D5_72_0, chk_D5_72_1, chk_D5_72_2, chk_D5_72_3])
theorem good_D5_72 : Good kDET 5 72 36 :=
  good_of kDET 5 G_D5_72 S_D5_72 36 5 0 (fun v => ⟨([0, 60, 34, 45, 41, 58, 4, 32, 58, 34, 4, 37, 9, 6, 11, 66, 8, 49, 60, 63, 37, 32, 66, 41, 5, 1, 23, 71, 2, 35, 66, 49, 59, 71, 0, 59, 6, 34, 18, 2, 1, 0, 23, 66, 49, 71, 58, 4, 9, 59, 26, 64, 47, 24, 59, 9, 20, 9, 0, 0, 0, 43, 32, 58, 60, 35, 41, 12, 35, 23, 54, 34] : List ℕ).getD v.val 0 % 72,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 2, 4, 2, 2, 3, 3, 2, 2, 3, 3, 3, 4, 4, 3, 3, 3, 2, 3, 3, 3, 3, 2, 3, 3, 3, 3, 3, 3, 3, 3, 2, 3, 1, 2, 4, 2, 3, 3, 3, 1, 3, 3, 3, 3, 2, 3, 3, 2, 4, 3, 4, 4, 2, 3, 4, 3, 1, 1, 1, 4, 3, 2, 2, 3, 2, 4, 3, 3, 3, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D5_72 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 5`, `n = 74` (detectors `0, …, 35`). -/
def A_D5_74 : List (List ℕ) := [[10, 31, 41, 65, 66], [28, 37, 40, 48, 62], [21, 26, 35, 40, 58], [31, 41, 50, 51, 57], [9, 28, 44, 46, 60], [9, 23, 44, 49, 70], [7, 17, 39, 52, 69], [6, 29, 32, 53, 63], [13, 14, 15, 55, 57], [4, 5, 30, 37, 68], [0, 15, 27, 43, 48], [18, 31, 39, 43, 59], [16, 28, 46, 55, 62], [8, 52, 58, 64, 66], [8, 24, 48, 70, 71], [8, 10, 36, 51, 56], [12, 25, 26, 56, 64], [6, 33, 35, 38, 62], [11, 32, 34, 41, 58], [23, 40, 59, 67, 71], [24, 45, 49, 59, 68], [2, 54, 60, 68, 73], [23, 24, 44, 54, 65], [5, 19, 22, 42, 47], [14, 20, 22, 50, 72], [16, 51, 53, 60, 71], [2, 16, 36, 47, 73], [10, 42, 50, 55, 73], [1, 4, 12, 69, 72], [7, 38, 42, 45, 69], [9, 45, 47, 52, 67], [0, 3, 11, 38, 63], [7, 18, 37, 43, 61], [17, 53, 54, 66, 67], [18, 56, 57, 63, 72], [2, 17, 49, 61, 64], [15, 26, 46, 52, 60], [1, 9, 32, 45, 49], [17, 29, 31, 46, 66], [6, 11, 52, 56, 63], [1, 2, 19, 45, 47], [0, 3, 18, 44, 60], [23, 27, 29, 53, 59], [10, 11, 32, 61, 71], [4, 5, 22, 41, 71], [20, 29, 30, 37, 40], [4, 12, 36, 38, 67], [23, 26, 30, 40, 68], [1, 10, 14, 53, 64], [5, 20, 35, 37, 67], [3, 24, 27, 55, 68], [3, 15, 25, 64, 65], [6, 13, 30, 36, 39], [7, 25, 33, 42, 48], [21, 22, 33, 57, 65], [8, 12, 27, 50, 70], [15, 16, 34, 39, 69], [3, 8, 34, 54, 62], [2, 13, 18, 63, 73], [11, 19, 20, 42, 61], [4, 21, 25, 36, 41], [32, 35, 43, 59, 72], [1, 12, 17, 57, 65], [7, 31, 34, 39, 58], [13, 16, 35, 48, 51], [0, 22, 51, 54, 62], [0, 13, 33, 38, 70], [19, 30, 33, 46, 49], [9, 20, 21, 47, 50], [6, 28, 29, 56, 72], [5, 14, 55, 66, 73], [14, 19, 25, 43, 44], [24, 28, 34, 61, 69], [21, 26, 27, 58, 70]]
abbrev G_D5_74 : SimpleGraph (Fin 74) := ofLists 74 A_D5_74 (by decide +kernel) (by decide +kernel)
def S_D5_74 : Finset (Fin 74) := univ.filter fun v => v.val < 36
theorem chk_D5_74_0 : ∀ r < 20, 0 * 20 + r < 74 → ∀ v < 74, 0 * 20 + r ≠ v →
    (Jl A_D5_74 36 (0 * 20 + r) ∩ Jl A_D5_74 36 v).card + 2 ≤ (Jl A_D5_74 36 (0 * 20 + r)).card ∨ (Jl A_D5_74 36 (0 * 20 + r) ∩ Jl A_D5_74 36 v).card + 2 ≤ (Jl A_D5_74 36 v).card := by decide +kernel
theorem chk_D5_74_1 : ∀ r < 20, 1 * 20 + r < 74 → ∀ v < 74, 1 * 20 + r ≠ v →
    (Jl A_D5_74 36 (1 * 20 + r) ∩ Jl A_D5_74 36 v).card + 2 ≤ (Jl A_D5_74 36 (1 * 20 + r)).card ∨ (Jl A_D5_74 36 (1 * 20 + r) ∩ Jl A_D5_74 36 v).card + 2 ≤ (Jl A_D5_74 36 v).card := by decide +kernel
theorem chk_D5_74_2 : ∀ r < 20, 2 * 20 + r < 74 → ∀ v < 74, 2 * 20 + r ≠ v →
    (Jl A_D5_74 36 (2 * 20 + r) ∩ Jl A_D5_74 36 v).card + 2 ≤ (Jl A_D5_74 36 (2 * 20 + r)).card ∨ (Jl A_D5_74 36 (2 * 20 + r) ∩ Jl A_D5_74 36 v).card + 2 ≤ (Jl A_D5_74 36 v).card := by decide +kernel
theorem chk_D5_74_3 : ∀ r < 20, 3 * 20 + r < 74 → ∀ v < 74, 3 * 20 + r ≠ v →
    (Jl A_D5_74 36 (3 * 20 + r) ∩ Jl A_D5_74 36 v).card + 2 ≤ (Jl A_D5_74 36 (3 * 20 + r)).card ∨ (Jl A_D5_74 36 (3 * 20 + r) ∩ Jl A_D5_74 36 v).card + 2 ≤ (Jl A_D5_74 36 v).card := by decide +kernel
theorem code_D5_74 : IsCode G_D5_74 kDET S_D5_74 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 20 4 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D5_74_0, chk_D5_74_1, chk_D5_74_2, chk_D5_74_3])
theorem good_D5_74 : Good kDET 5 74 36 :=
  good_of kDET 5 G_D5_74 S_D5_74 37 1 0 (fun v => ⟨([0, 48, 58, 31, 44, 44, 39, 63, 15, 4, 0, 31, 62, 66, 48, 10, 56, 38, 41, 71, 59, 60, 65, 22, 22, 60, 36, 10, 1, 38, 52, 0, 43, 66, 63, 61, 15, 32, 31, 11, 1, 0, 27, 10, 41, 29, 38, 23, 10, 5, 27, 65, 13, 48, 65, 27, 15, 3, 63, 11, 41, 43, 65, 31, 48, 0, 0, 33, 50, 56, 66, 43, 61, 27] : List ℕ).getD v.val 0 % 74,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 4, 2, 3, 3, 4, 3, 3, 4, 1, 2, 3, 2, 3, 2, 4, 3, 2, 4, 4, 3, 2, 3, 3, 3, 4, 2, 4, 3, 4, 1, 3, 2, 3, 4, 3, 4, 2, 3, 4, 1, 3, 2, 2, 4, 3, 4, 2, 4, 3, 2, 3, 3, 2, 3, 3, 3, 3, 3, 2, 3, 2, 2, 3, 1, 1, 3, 4, 4, 2, 3, 4, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D5_74 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 5`, `n = 76` (detectors `0, …, 37`). -/
def A_D5_76 : List (List ℕ) := [[36, 49, 53, 62, 70], [21, 23, 46, 57, 68], [6, 27, 60, 65, 70], [8, 9, 20, 39, 72], [6, 45, 46, 59, 67], [7, 37, 53, 58, 65], [2, 4, 25, 52, 66], [5, 27, 33, 49, 75], [3, 22, 47, 52, 61], [3, 37, 50, 51, 74], [17, 27, 30, 42, 49], [17, 18, 30, 57, 64], [29, 32, 35, 44, 56], [23, 44, 46, 62, 71], [21, 26, 47, 64, 69], [22, 37, 59, 63, 68], [19, 40, 41, 63, 70], [10, 11, 29, 51, 67], [11, 23, 45, 50, 60], [16, 20, 28, 45, 73], [3, 19, 38, 50, 67], [1, 14, 24, 56, 58], [8, 15, 36, 38, 48], [1, 13, 18, 41, 75], [21, 25, 31, 43, 61], [6, 24, 40, 59, 72], [14, 28, 34, 57, 71], [2, 7, 10, 47, 74], [19, 26, 41, 54, 66], [12, 17, 42, 48, 52], [10, 11, 39, 44, 54], [24, 51, 56, 64, 71], [12, 36, 55, 62, 69], [7, 55, 61, 63, 65], [26, 39, 53, 55, 66], [12, 43, 48, 73, 75], [0, 22, 32, 43, 59], [5, 9, 15, 40, 73], [20, 22, 40, 47, 70], [3, 30, 34, 43, 49], [16, 25, 37, 38, 44], [16, 23, 28, 53, 66], [10, 29, 44, 54, 63], [24, 35, 36, 39, 59], [12, 13, 30, 40, 42], [4, 18, 19, 61, 65], [1, 4, 13, 66, 74], [8, 14, 27, 38, 64], [22, 29, 35, 69, 72], [0, 7, 10, 39, 57], [9, 18, 20, 62, 74], [9, 17, 31, 54, 60], [6, 8, 29, 58, 67], [0, 5, 34, 41, 55], [28, 30, 42, 51, 58], [32, 33, 34, 53, 65], [12, 21, 31, 68, 74], [1, 11, 26, 49, 70], [5, 21, 52, 54, 60], [4, 15, 25, 36, 43], [2, 18, 51, 58, 75], [8, 24, 33, 45, 69], [0, 13, 32, 50, 68], [15, 16, 33, 42, 69], [11, 14, 31, 47, 71], [2, 5, 33, 45, 55], [6, 28, 34, 41, 46], [4, 17, 20, 52, 73], [1, 15, 56, 62, 72], [14, 32, 48, 61, 63], [0, 2, 16, 38, 57], [13, 26, 31, 64, 73], [3, 25, 48, 68, 75], [19, 35, 37, 67, 71], [9, 27, 46, 50, 56], [7, 23, 35, 60, 72]]
abbrev G_D5_76 : SimpleGraph (Fin 76) := ofLists 76 A_D5_76 (by decide +kernel) (by decide +kernel)
def S_D5_76 : Finset (Fin 76) := univ.filter fun v => v.val < 38
theorem chk_D5_76_0 : ∀ r < 19, 0 * 19 + r < 76 → ∀ v < 76, 0 * 19 + r ≠ v →
    (Jl A_D5_76 38 (0 * 19 + r) ∩ Jl A_D5_76 38 v).card + 2 ≤ (Jl A_D5_76 38 (0 * 19 + r)).card ∨ (Jl A_D5_76 38 (0 * 19 + r) ∩ Jl A_D5_76 38 v).card + 2 ≤ (Jl A_D5_76 38 v).card := by decide +kernel
theorem chk_D5_76_1 : ∀ r < 19, 1 * 19 + r < 76 → ∀ v < 76, 1 * 19 + r ≠ v →
    (Jl A_D5_76 38 (1 * 19 + r) ∩ Jl A_D5_76 38 v).card + 2 ≤ (Jl A_D5_76 38 (1 * 19 + r)).card ∨ (Jl A_D5_76 38 (1 * 19 + r) ∩ Jl A_D5_76 38 v).card + 2 ≤ (Jl A_D5_76 38 v).card := by decide +kernel
theorem chk_D5_76_2 : ∀ r < 19, 2 * 19 + r < 76 → ∀ v < 76, 2 * 19 + r ≠ v →
    (Jl A_D5_76 38 (2 * 19 + r) ∩ Jl A_D5_76 38 v).card + 2 ≤ (Jl A_D5_76 38 (2 * 19 + r)).card ∨ (Jl A_D5_76 38 (2 * 19 + r) ∩ Jl A_D5_76 38 v).card + 2 ≤ (Jl A_D5_76 38 v).card := by decide +kernel
theorem chk_D5_76_3 : ∀ r < 19, 3 * 19 + r < 76 → ∀ v < 76, 3 * 19 + r ≠ v →
    (Jl A_D5_76 38 (3 * 19 + r) ∩ Jl A_D5_76 38 v).card + 2 ≤ (Jl A_D5_76 38 (3 * 19 + r)).card ∨ (Jl A_D5_76 38 (3 * 19 + r) ∩ Jl A_D5_76 38 v).card + 2 ≤ (Jl A_D5_76 38 v).card := by decide +kernel
theorem code_D5_76 : IsCode G_D5_76 kDET S_D5_76 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 19 4 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D5_76_0, chk_D5_76_1, chk_D5_76_2, chk_D5_76_3])
theorem good_D5_76 : Good kDET 5 76 38 :=
  good_of kDET 5 G_D5_76 S_D5_76 39 3 0 (fun v => ⟨([0, 57, 70, 8, 59, 53, 2, 49, 22, 50, 49, 57, 32, 62, 69, 22, 70, 10, 50, 16, 50, 24, 36, 41, 43, 59, 57, 7, 41, 48, 10, 24, 36, 7, 53, 43, 0, 5, 70, 49, 16, 53, 10, 36, 13, 4, 13, 38, 22, 0, 62, 17, 8, 0, 30, 53, 68, 49, 5, 36, 2, 8, 0, 16, 11, 5, 34, 4, 62, 32, 0, 13, 68, 35, 50, 7] : List ℕ).getD v.val 0 % 76,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 2, 4, 3, 2, 3, 2, 3, 3, 2, 3, 3, 2, 4, 3, 2, 3, 3, 3, 3, 4, 2, 3, 3, 3, 3, 3, 3, 4, 3, 4, 2, 3, 2, 3, 1, 3, 2, 2, 3, 2, 3, 2, 3, 4, 3, 3, 3, 1, 2, 4, 4, 1, 4, 2, 3, 2, 3, 2, 3, 4, 1, 3, 4, 3, 3, 4, 2, 3, 1, 3, 3, 4, 3, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D5_76 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 5`, `n = 78` (detectors `0, …, 37`). -/
def A_D5_78 : List (List ℕ) := [[26, 43, 59, 67, 73], [3, 18, 22, 48, 61], [25, 33, 36, 38, 67], [1, 12, 42, 52, 64], [5, 39, 40, 50, 71], [4, 6, 7, 51, 73], [5, 37, 43, 56, 65], [5, 20, 45, 49, 58], [30, 51, 55, 68, 70], [15, 18, 21, 69, 73], [27, 34, 54, 57, 71], [16, 20, 32, 50, 77], [3, 17, 29, 53, 69], [34, 40, 41, 48, 75], [20, 47, 61, 66, 75], [9, 19, 41, 50, 56], [11, 34, 60, 62, 76], [12, 30, 49, 57, 68], [1, 9, 38, 52, 74], [15, 24, 31, 44, 63], [7, 11, 14, 39, 65], [9, 43, 44, 71, 77], [1, 58, 60, 70, 72], [37, 47, 55, 62, 63], [19, 26, 46, 64, 67], [2, 37, 66, 72, 76], [0, 24, 35, 53, 54], [10, 28, 33, 69, 75], [27, 42, 44, 54, 58], [12, 39, 62, 66, 70], [8, 17, 35, 40, 42], [19, 41, 55, 59, 77], [11, 38, 47, 48, 53], [2, 27, 51, 60, 74], [10, 13, 16, 59, 63], [26, 30, 45, 52, 61], [2, 46, 49, 65, 72], [6, 23, 25, 46, 68], [2, 18, 32, 39, 62], [4, 20, 29, 38, 72], [4, 13, 30, 42, 71], [13, 15, 31, 47, 64], [3, 28, 30, 40, 46], [0, 6, 21, 62, 77], [19, 21, 28, 71, 76], [7, 35, 46, 50, 72], [24, 36, 37, 42, 45], [14, 23, 32, 41, 73], [1, 13, 32, 65, 76], [7, 17, 36, 56, 61], [4, 11, 15, 45, 68], [5, 8, 33, 70, 73], [3, 18, 35, 57, 60], [12, 26, 32, 66, 70], [10, 26, 28, 56, 74], [8, 23, 31, 75, 77], [6, 15, 49, 54, 57], [10, 17, 52, 56, 63], [7, 22, 28, 67, 68], [0, 31, 34, 63, 74], [16, 22, 33, 52, 74], [1, 14, 35, 49, 65], [16, 23, 29, 38, 43], [19, 23, 34, 57, 59], [3, 24, 41, 66, 69], [6, 20, 36, 48, 61], [14, 25, 29, 53, 64], [0, 2, 24, 58, 75], [8, 17, 37, 50, 58], [9, 12, 27, 64, 76], [8, 22, 29, 51, 53], [4, 10, 21, 40, 44], [22, 25, 36, 39, 45], [0, 5, 9, 47, 51], [18, 33, 54, 59, 60], [13, 14, 27, 55, 67], [16, 25, 44, 48, 69], [11, 21, 31, 43, 55]]
abbrev G_D5_78 : SimpleGraph (Fin 78) := ofLists 78 A_D5_78 (by decide +kernel) (by decide +kernel)
def S_D5_78 : Finset (Fin 78) := univ.filter fun v => v.val < 38
theorem chk_D5_78_0 : ∀ r < 19, 0 * 19 + r < 78 → ∀ v < 78, 0 * 19 + r ≠ v →
    (Jl A_D5_78 38 (0 * 19 + r) ∩ Jl A_D5_78 38 v).card + 2 ≤ (Jl A_D5_78 38 (0 * 19 + r)).card ∨ (Jl A_D5_78 38 (0 * 19 + r) ∩ Jl A_D5_78 38 v).card + 2 ≤ (Jl A_D5_78 38 v).card := by decide +kernel
theorem chk_D5_78_1 : ∀ r < 19, 1 * 19 + r < 78 → ∀ v < 78, 1 * 19 + r ≠ v →
    (Jl A_D5_78 38 (1 * 19 + r) ∩ Jl A_D5_78 38 v).card + 2 ≤ (Jl A_D5_78 38 (1 * 19 + r)).card ∨ (Jl A_D5_78 38 (1 * 19 + r) ∩ Jl A_D5_78 38 v).card + 2 ≤ (Jl A_D5_78 38 v).card := by decide +kernel
theorem chk_D5_78_2 : ∀ r < 19, 2 * 19 + r < 78 → ∀ v < 78, 2 * 19 + r ≠ v →
    (Jl A_D5_78 38 (2 * 19 + r) ∩ Jl A_D5_78 38 v).card + 2 ≤ (Jl A_D5_78 38 (2 * 19 + r)).card ∨ (Jl A_D5_78 38 (2 * 19 + r) ∩ Jl A_D5_78 38 v).card + 2 ≤ (Jl A_D5_78 38 v).card := by decide +kernel
theorem chk_D5_78_3 : ∀ r < 19, 3 * 19 + r < 78 → ∀ v < 78, 3 * 19 + r ≠ v →
    (Jl A_D5_78 38 (3 * 19 + r) ∩ Jl A_D5_78 38 v).card + 2 ≤ (Jl A_D5_78 38 (3 * 19 + r)).card ∨ (Jl A_D5_78 38 (3 * 19 + r) ∩ Jl A_D5_78 38 v).card + 2 ≤ (Jl A_D5_78 38 v).card := by decide +kernel
theorem chk_D5_78_4 : ∀ r < 19, 4 * 19 + r < 78 → ∀ v < 78, 4 * 19 + r ≠ v →
    (Jl A_D5_78 38 (4 * 19 + r) ∩ Jl A_D5_78 38 v).card + 2 ≤ (Jl A_D5_78 38 (4 * 19 + r)).card ∨ (Jl A_D5_78 38 (4 * 19 + r) ∩ Jl A_D5_78 38 v).card + 2 ≤ (Jl A_D5_78 38 v).card := by decide +kernel
theorem code_D5_78 : IsCode G_D5_78 kDET S_D5_78 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 19 5 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D5_78_0, chk_D5_78_1, chk_D5_78_2, chk_D5_78_3, chk_D5_78_4])
theorem good_D5_78 : Good kDET 5 78 38 :=
  good_of kDET 5 G_D5_78 S_D5_78 38 2 0 (fun v => ⟨([0, 61, 67, 64, 5, 73, 43, 58, 51, 73, 54, 77, 53, 34, 75, 9, 62, 30, 74, 24, 65, 43, 58, 62, 26, 2, 0, 75, 54, 62, 35, 59, 53, 74, 59, 26, 2, 6, 62, 29, 30, 31, 46, 0, 21, 35, 24, 73, 32, 61, 45, 73, 35, 26, 26, 77, 54, 63, 67, 0, 74, 35, 43, 59, 24, 6, 53, 0, 58, 9, 53, 21, 45, 0, 59, 67, 44, 43] : List ℕ).getD v.val 0 % 78,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 4, 2, 4, 3, 2, 2, 3, 3, 2, 3, 3, 3, 3, 3, 3, 3, 4, 3, 3, 4, 2, 3, 3, 2, 3, 1, 3, 3, 3, 3, 2, 3, 3, 2, 2, 3, 3, 3, 4, 4, 3, 4, 1, 3, 3, 3, 2, 4, 4, 4, 2, 3, 2, 2, 3, 3, 3, 2, 1, 3, 3, 2, 2, 3, 3, 3, 1, 3, 3, 3, 3, 4, 1, 2, 2, 4, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D5_78 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 5`, `n = 80` (detectors `0, …, 38`). -/
def A_D5_80 : List (List ℕ) := [[31, 59, 65, 71, 79], [4, 7, 32, 61, 75], [9, 14, 32, 49, 50], [28, 42, 48, 62, 64], [1, 49, 52, 77, 79], [23, 46, 47, 67, 79], [25, 42, 63, 69, 75], [1, 22, 68, 74, 78], [10, 23, 39, 52, 53], [2, 25, 43, 45, 57], [8, 17, 18, 41, 47], [26, 33, 42, 45, 50], [16, 21, 35, 58, 64], [22, 23, 40, 63, 72], [2, 43, 64, 76, 78], [21, 24, 38, 62, 65], [12, 44, 61, 72, 77], [10, 48, 65, 67, 77], [10, 27, 40, 46, 70], [25, 31, 56, 66, 78], [26, 57, 66, 67, 76], [12, 15, 44, 55, 60], [7, 13, 29, 46, 57], [5, 8, 13, 43, 44], [15, 31, 56, 59, 73], [6, 9, 19, 41, 58], [11, 20, 37, 48, 75], [18, 34, 35, 52, 76], [3, 36, 37, 59, 70], [22, 54, 58, 73, 74], [33, 50, 51, 62, 63], [0, 19, 24, 51, 72], [1, 2, 60, 70, 71], [11, 30, 36, 47, 73], [27, 49, 61, 69, 71], [12, 27, 39, 51, 54], [28, 33, 53, 55, 74], [26, 28, 53, 54, 68], [15, 41, 55, 66, 69], [8, 35, 43, 58, 68], [13, 18, 42, 65, 68], [10, 25, 38, 45, 64], [3, 6, 11, 40, 46], [9, 14, 23, 39, 48], [16, 21, 23, 59, 62], [9, 11, 41, 60, 66], [5, 18, 22, 42, 79], [5, 10, 33, 49, 74], [3, 17, 26, 43, 78], [2, 4, 34, 47, 73], [2, 11, 30, 67, 72], [30, 31, 35, 56, 61], [4, 8, 27, 56, 75], [8, 36, 37, 55, 74], [29, 35, 37, 57, 69], [21, 36, 38, 53, 56], [19, 24, 51, 52, 55], [9, 20, 22, 54, 73], [12, 25, 29, 39, 72], [0, 24, 28, 44, 62], [21, 32, 45, 70, 71], [1, 16, 34, 51, 75], [3, 15, 30, 44, 59], [6, 13, 30, 67, 70], [3, 12, 14, 41, 77], [0, 15, 17, 40, 77], [19, 20, 38, 45, 76], [5, 17, 20, 50, 63], [7, 37, 39, 40, 78], [6, 34, 38, 54, 71], [18, 28, 32, 60, 63], [0, 32, 34, 60, 69], [13, 16, 31, 50, 58], [24, 29, 33, 49, 57], [7, 29, 36, 47, 53], [1, 6, 26, 52, 61], [14, 20, 27, 66, 79], [4, 16, 17, 64, 65], [7, 14, 19, 48, 68], [0, 4, 5, 46, 76]]
abbrev G_D5_80 : SimpleGraph (Fin 80) := ofLists 80 A_D5_80 (by decide +kernel) (by decide +kernel)
def S_D5_80 : Finset (Fin 80) := univ.filter fun v => v.val < 39
theorem chk_D5_80_0 : ∀ r < 18, 0 * 18 + r < 80 → ∀ v < 80, 0 * 18 + r ≠ v →
    (Jl A_D5_80 39 (0 * 18 + r) ∩ Jl A_D5_80 39 v).card + 2 ≤ (Jl A_D5_80 39 (0 * 18 + r)).card ∨ (Jl A_D5_80 39 (0 * 18 + r) ∩ Jl A_D5_80 39 v).card + 2 ≤ (Jl A_D5_80 39 v).card := by decide +kernel
theorem chk_D5_80_1 : ∀ r < 18, 1 * 18 + r < 80 → ∀ v < 80, 1 * 18 + r ≠ v →
    (Jl A_D5_80 39 (1 * 18 + r) ∩ Jl A_D5_80 39 v).card + 2 ≤ (Jl A_D5_80 39 (1 * 18 + r)).card ∨ (Jl A_D5_80 39 (1 * 18 + r) ∩ Jl A_D5_80 39 v).card + 2 ≤ (Jl A_D5_80 39 v).card := by decide +kernel
theorem chk_D5_80_2 : ∀ r < 18, 2 * 18 + r < 80 → ∀ v < 80, 2 * 18 + r ≠ v →
    (Jl A_D5_80 39 (2 * 18 + r) ∩ Jl A_D5_80 39 v).card + 2 ≤ (Jl A_D5_80 39 (2 * 18 + r)).card ∨ (Jl A_D5_80 39 (2 * 18 + r) ∩ Jl A_D5_80 39 v).card + 2 ≤ (Jl A_D5_80 39 v).card := by decide +kernel
theorem chk_D5_80_3 : ∀ r < 18, 3 * 18 + r < 80 → ∀ v < 80, 3 * 18 + r ≠ v →
    (Jl A_D5_80 39 (3 * 18 + r) ∩ Jl A_D5_80 39 v).card + 2 ≤ (Jl A_D5_80 39 (3 * 18 + r)).card ∨ (Jl A_D5_80 39 (3 * 18 + r) ∩ Jl A_D5_80 39 v).card + 2 ≤ (Jl A_D5_80 39 v).card := by decide +kernel
theorem chk_D5_80_4 : ∀ r < 18, 4 * 18 + r < 80 → ∀ v < 80, 4 * 18 + r ≠ v →
    (Jl A_D5_80 39 (4 * 18 + r) ∩ Jl A_D5_80 39 v).card + 2 ≤ (Jl A_D5_80 39 (4 * 18 + r)).card ∨ (Jl A_D5_80 39 (4 * 18 + r) ∩ Jl A_D5_80 39 v).card + 2 ≤ (Jl A_D5_80 39 v).card := by decide +kernel
theorem code_D5_80 : IsCode G_D5_80 kDET S_D5_80 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 18 5 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D5_80_0, chk_D5_80_1, chk_D5_80_2, chk_D5_80_3, chk_D5_80_4])
theorem good_D5_80 : Good kDET 5 80 39 :=
  good_of kDET 5 G_D5_80 S_D5_80 41 10 0 (fun v => ⟨([0, 32, 32, 28, 79, 79, 69, 78, 23, 25, 17, 50, 35, 72, 76, 65, 72, 65, 40, 31, 76, 44, 46, 44, 31, 19, 37, 34, 59, 73, 51, 0, 71, 73, 71, 51, 28, 28, 15, 35, 65, 25, 40, 23, 59, 60, 79, 5, 17, 34, 72, 31, 4, 36, 69, 56, 19, 73, 72, 0, 71, 51, 59, 30, 77, 0, 19, 17, 40, 71, 28, 0, 31, 24, 36, 61, 79, 65, 19, 0] : List ℕ).getD v.val 0 % 80,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 3, 3, 2, 2, 3, 4, 4, 4, 3, 4, 4, 3, 3, 2, 3, 2, 3, 2, 3, 3, 3, 3, 2, 3, 4, 3, 2, 4, 3, 1, 2, 4, 2, 3, 3, 3, 3, 4, 2, 4, 3, 4, 2, 3, 2, 3, 3, 3, 3, 2, 3, 4, 3, 4, 3, 4, 3, 1, 2, 3, 2, 4, 3, 1, 3, 3, 3, 2, 3, 1, 2, 3, 4, 4, 2, 2, 3, 1] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D5_80 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 5`, `n = 82` (detectors `0, …, 39`). -/
def A_D5_82 : List (List ℕ) := [[22, 36, 54, 58, 79], [15, 26, 44, 48, 66], [4, 27, 50, 56, 60], [18, 45, 47, 49, 62], [2, 28, 38, 40, 61], [13, 42, 68, 75, 79], [10, 45, 57, 70, 76], [15, 19, 49, 55, 61], [27, 40, 42, 43, 53], [20, 21, 25, 56, 81], [6, 14, 16, 65, 78], [20, 37, 39, 53, 57], [26, 36, 60, 65, 67], [5, 14, 29, 71, 72], [10, 13, 50, 53, 74], [1, 7, 24, 57, 67], [10, 18, 41, 44, 51], [30, 54, 56, 70, 73], [3, 16, 25, 67, 76], [7, 31, 38, 51, 59], [9, 11, 52, 64, 77], [9, 41, 49, 59, 78], [0, 32, 35, 59, 77], [36, 42, 47, 48, 70], [15, 55, 69, 73, 81], [9, 18, 47, 77, 80], [1, 12, 29, 64, 81], [2, 8, 33, 72, 79], [4, 33, 34, 52, 65], [13, 26, 55, 62, 80], [17, 35, 37, 52, 78], [19, 62, 63, 68, 73], [22, 51, 63, 71, 75], [27, 28, 43, 46, 76], [28, 50, 66, 68, 69], [22, 30, 48, 74, 75], [0, 12, 23, 69, 71], [11, 30, 40, 45, 46], [4, 19, 41, 58, 72], [11, 43, 54, 63, 66], [4, 8, 37, 41, 42], [16, 21, 38, 40, 77], [5, 8, 23, 40, 47], [8, 33, 39, 46, 69], [1, 16, 46, 57, 74], [3, 6, 37, 50, 58], [33, 37, 43, 44, 63], [3, 23, 25, 42, 49], [1, 23, 35, 52, 78], [3, 7, 21, 47, 65], [2, 14, 34, 45, 74], [16, 19, 32, 56, 80], [20, 28, 30, 48, 60], [8, 11, 14, 55, 81], [0, 17, 39, 64, 72], [7, 24, 29, 53, 56], [2, 9, 17, 51, 55], [6, 11, 15, 44, 64], [0, 38, 45, 61, 80], [19, 21, 22, 72, 76], [2, 12, 52, 73, 80], [4, 7, 58, 73, 79], [3, 29, 31, 66, 75], [31, 32, 39, 46, 71], [20, 26, 54, 57, 74], [10, 12, 28, 49, 75], [1, 34, 39, 62, 67], [12, 15, 18, 66, 77], [5, 31, 34, 69, 81], [24, 34, 36, 43, 68], [6, 17, 23, 76, 78], [13, 32, 36, 63, 79], [13, 27, 38, 54, 59], [17, 24, 31, 60, 61], [14, 35, 44, 50, 64], [5, 32, 35, 62, 65], [6, 18, 33, 59, 70], [20, 22, 25, 41, 67], [10, 21, 30, 48, 70], [0, 5, 27, 61, 71], [25, 29, 51, 58, 60], [9, 24, 26, 53, 68]]
abbrev G_D5_82 : SimpleGraph (Fin 82) := ofLists 82 A_D5_82 (by decide +kernel) (by decide +kernel)
def S_D5_82 : Finset (Fin 82) := univ.filter fun v => v.val < 40
theorem chk_D5_82_0 : ∀ r < 18, 0 * 18 + r < 82 → ∀ v < 82, 0 * 18 + r ≠ v →
    (Jl A_D5_82 40 (0 * 18 + r) ∩ Jl A_D5_82 40 v).card + 2 ≤ (Jl A_D5_82 40 (0 * 18 + r)).card ∨ (Jl A_D5_82 40 (0 * 18 + r) ∩ Jl A_D5_82 40 v).card + 2 ≤ (Jl A_D5_82 40 v).card := by decide +kernel
theorem chk_D5_82_1 : ∀ r < 18, 1 * 18 + r < 82 → ∀ v < 82, 1 * 18 + r ≠ v →
    (Jl A_D5_82 40 (1 * 18 + r) ∩ Jl A_D5_82 40 v).card + 2 ≤ (Jl A_D5_82 40 (1 * 18 + r)).card ∨ (Jl A_D5_82 40 (1 * 18 + r) ∩ Jl A_D5_82 40 v).card + 2 ≤ (Jl A_D5_82 40 v).card := by decide +kernel
theorem chk_D5_82_2 : ∀ r < 18, 2 * 18 + r < 82 → ∀ v < 82, 2 * 18 + r ≠ v →
    (Jl A_D5_82 40 (2 * 18 + r) ∩ Jl A_D5_82 40 v).card + 2 ≤ (Jl A_D5_82 40 (2 * 18 + r)).card ∨ (Jl A_D5_82 40 (2 * 18 + r) ∩ Jl A_D5_82 40 v).card + 2 ≤ (Jl A_D5_82 40 v).card := by decide +kernel
theorem chk_D5_82_3 : ∀ r < 18, 3 * 18 + r < 82 → ∀ v < 82, 3 * 18 + r ≠ v →
    (Jl A_D5_82 40 (3 * 18 + r) ∩ Jl A_D5_82 40 v).card + 2 ≤ (Jl A_D5_82 40 (3 * 18 + r)).card ∨ (Jl A_D5_82 40 (3 * 18 + r) ∩ Jl A_D5_82 40 v).card + 2 ≤ (Jl A_D5_82 40 v).card := by decide +kernel
theorem chk_D5_82_4 : ∀ r < 18, 4 * 18 + r < 82 → ∀ v < 82, 4 * 18 + r ≠ v →
    (Jl A_D5_82 40 (4 * 18 + r) ∩ Jl A_D5_82 40 v).card + 2 ≤ (Jl A_D5_82 40 (4 * 18 + r)).card ∨ (Jl A_D5_82 40 (4 * 18 + r) ∩ Jl A_D5_82 40 v).card + 2 ≤ (Jl A_D5_82 40 v).card := by decide +kernel
theorem code_D5_82 : IsCode G_D5_82 kDET S_D5_82 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 18 5 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D5_82_0, chk_D5_82_1, chk_D5_82_2, chk_D5_82_3, chk_D5_82_4])
theorem good_D5_82 : Good kDET 5 82 40 :=
  good_of kDET 5 G_D5_82 S_D5_82 40 4 0 (fun v => ⟨([0, 48, 27, 45, 38, 79, 45, 61, 27, 21, 65, 39, 36, 71, 74, 67, 51, 54, 76, 59, 77, 59, 0, 36, 69, 77, 12, 79, 65, 80, 35, 63, 22, 27, 69, 22, 0, 45, 58, 54, 41, 77, 23, 69, 74, 58, 63, 23, 35, 21, 45, 32, 30, 11, 0, 24, 17, 64, 0, 22, 12, 58, 75, 32, 54, 12, 39, 77, 69, 36, 23, 36, 54, 17, 35, 32, 59, 22, 30, 0, 58, 26] : List ℕ).getD v.val 0 % 82,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 4, 3, 3, 3, 2, 3, 3, 3, 4, 4, 3, 2, 3, 4, 4, 4, 2, 4, 3, 3, 3, 1, 2, 3, 3, 3, 2, 4, 3, 3, 4, 2, 3, 3, 2, 1, 3, 2, 2, 4, 3, 3, 3, 4, 2, 4, 3, 3, 4, 3, 3, 4, 4, 1, 4, 3, 3, 1, 2, 3, 2, 4, 3, 2, 3, 3, 3, 3, 2, 3, 2, 2, 3, 3, 3, 3, 2, 4, 1, 2, 4] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D5_82 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 5`, `n = 84` (detectors `0, …, 40`). -/
def A_D5_84 : List (List ℕ) := [[24, 30, 53, 75, 83], [35, 36, 43, 60, 80], [12, 13, 45, 47, 83], [25, 43, 59, 77, 78], [37, 49, 61, 62, 78], [6, 12, 63, 76, 80], [5, 7, 31, 61, 75], [6, 22, 44, 52, 63], [36, 65, 74, 79, 81], [13, 43, 50, 56, 57], [35, 48, 59, 63, 69], [22, 24, 72, 76, 79], [2, 5, 39, 41, 66], [2, 9, 16, 59, 82], [17, 38, 40, 65, 80], [27, 30, 48, 55, 58], [13, 36, 70, 71, 79], [14, 23, 53, 57, 64], [22, 48, 52, 64, 65], [23, 25, 47, 67, 78], [27, 37, 58, 73, 77], [27, 42, 50, 68, 81], [7, 11, 18, 54, 58], [17, 19, 32, 51, 54], [0, 11, 34, 66, 67], [3, 19, 34, 56, 64], [29, 38, 39, 60, 62], [15, 20, 21, 45, 67], [35, 37, 68, 71, 75], [26, 41, 52, 72, 77], [0, 15, 33, 70, 72], [6, 42, 46, 51, 70], [23, 45, 56, 60, 81], [30, 41, 54, 69, 82], [24, 25, 44, 49, 50], [1, 10, 28, 42, 61], [1, 8, 16, 62, 68], [4, 20, 28, 51, 69], [14, 26, 57, 73, 74], [12, 26, 46, 55, 74], [14, 46, 49, 82, 83], [12, 29, 33, 55, 60], [21, 31, 35, 76, 82], [1, 3, 9, 49, 69], [7, 34, 54, 63, 68], [2, 27, 32, 46, 65], [31, 39, 40, 45, 70], [2, 19, 50, 52, 64], [10, 15, 18, 53, 71], [4, 34, 40, 43, 80], [9, 21, 34, 47, 69], [23, 31, 37, 66, 77], [7, 18, 29, 47, 68], [0, 17, 48, 61, 62], [22, 23, 33, 44, 58], [15, 39, 41, 71, 72], [9, 25, 32, 57, 79], [9, 17, 38, 56, 61], [15, 20, 22, 54, 73], [3, 10, 13, 67, 82], [1, 26, 32, 41, 70], [4, 6, 35, 53, 57], [4, 26, 36, 53, 75], [5, 7, 10, 44, 74], [17, 18, 25, 47, 83], [8, 14, 18, 45, 76], [12, 24, 51, 71, 81], [19, 24, 27, 59, 80], [21, 28, 36, 44, 52], [10, 33, 37, 43, 50], [16, 30, 31, 46, 60], [16, 28, 48, 55, 66], [11, 29, 30, 55, 83], [20, 38, 58, 76, 79], [8, 38, 39, 63, 75], [0, 6, 28, 62, 74], [5, 11, 42, 65, 73], [3, 20, 29, 51, 78], [3, 4, 19, 77, 81], [8, 11, 16, 56, 73], [1, 5, 14, 49, 67], [8, 21, 32, 66, 78], [13, 33, 40, 42, 59], [0, 2, 40, 64, 72]]
abbrev G_D5_84 : SimpleGraph (Fin 84) := ofLists 84 A_D5_84 (by decide +kernel) (by decide +kernel)
def S_D5_84 : Finset (Fin 84) := univ.filter fun v => v.val < 41
theorem chk_D5_84_0 : ∀ r < 17, 0 * 17 + r < 84 → ∀ v < 84, 0 * 17 + r ≠ v →
    (Jl A_D5_84 41 (0 * 17 + r) ∩ Jl A_D5_84 41 v).card + 2 ≤ (Jl A_D5_84 41 (0 * 17 + r)).card ∨ (Jl A_D5_84 41 (0 * 17 + r) ∩ Jl A_D5_84 41 v).card + 2 ≤ (Jl A_D5_84 41 v).card := by decide +kernel
theorem chk_D5_84_1 : ∀ r < 17, 1 * 17 + r < 84 → ∀ v < 84, 1 * 17 + r ≠ v →
    (Jl A_D5_84 41 (1 * 17 + r) ∩ Jl A_D5_84 41 v).card + 2 ≤ (Jl A_D5_84 41 (1 * 17 + r)).card ∨ (Jl A_D5_84 41 (1 * 17 + r) ∩ Jl A_D5_84 41 v).card + 2 ≤ (Jl A_D5_84 41 v).card := by decide +kernel
theorem chk_D5_84_2 : ∀ r < 17, 2 * 17 + r < 84 → ∀ v < 84, 2 * 17 + r ≠ v →
    (Jl A_D5_84 41 (2 * 17 + r) ∩ Jl A_D5_84 41 v).card + 2 ≤ (Jl A_D5_84 41 (2 * 17 + r)).card ∨ (Jl A_D5_84 41 (2 * 17 + r) ∩ Jl A_D5_84 41 v).card + 2 ≤ (Jl A_D5_84 41 v).card := by decide +kernel
theorem chk_D5_84_3 : ∀ r < 17, 3 * 17 + r < 84 → ∀ v < 84, 3 * 17 + r ≠ v →
    (Jl A_D5_84 41 (3 * 17 + r) ∩ Jl A_D5_84 41 v).card + 2 ≤ (Jl A_D5_84 41 (3 * 17 + r)).card ∨ (Jl A_D5_84 41 (3 * 17 + r) ∩ Jl A_D5_84 41 v).card + 2 ≤ (Jl A_D5_84 41 v).card := by decide +kernel
theorem chk_D5_84_4 : ∀ r < 17, 4 * 17 + r < 84 → ∀ v < 84, 4 * 17 + r ≠ v →
    (Jl A_D5_84 41 (4 * 17 + r) ∩ Jl A_D5_84 41 v).card + 2 ≤ (Jl A_D5_84 41 (4 * 17 + r)).card ∨ (Jl A_D5_84 41 (4 * 17 + r) ∩ Jl A_D5_84 41 v).card + 2 ≤ (Jl A_D5_84 41 v).card := by decide +kernel
theorem code_D5_84 : IsCode G_D5_84 kDET S_D5_84 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 17 5 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D5_84_0, chk_D5_84_1, chk_D5_84_2, chk_D5_84_3, chk_D5_84_4])
theorem good_D5_84 : Good kDET 5 84 41 :=
  good_of kDET 5 G_D5_84 S_D5_84 41 12 0 (fun v => ⟨([0, 80, 83, 25, 61, 6, 75, 6, 74, 50, 48, 24, 66, 2, 17, 30, 70, 53, 48, 67, 27, 50, 11, 17, 0, 34, 62, 67, 75, 72, 0, 70, 81, 30, 24, 61, 62, 28, 74, 74, 83, 33, 76, 49, 34, 2, 70, 2, 53, 34, 34, 66, 29, 0, 33, 15, 79, 17, 15, 67, 70, 53, 53, 74, 83, 76, 24, 24, 28, 33, 30, 66, 30, 76, 75, 0, 11, 51, 81, 11, 67, 66, 33, 0] : List ℕ).getD v.val 0 % 84,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 4, 2, 4, 3, 3, 2, 3, 3, 4, 3, 2, 3, 3, 3, 2, 3, 2, 3, 3, 4, 4, 3, 3, 1, 3, 3, 3, 2, 3, 1, 3, 4, 2, 2, 3, 3, 3, 3, 3, 2, 3, 4, 4, 3, 3, 3, 3, 2, 3, 3, 3, 4, 1, 3, 3, 4, 3, 3, 3, 3, 2, 2, 3, 2, 4, 2, 2, 3, 3, 2, 3, 2, 4, 2, 1, 3, 4, 4, 3, 3, 3, 3, 1] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D5_84 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 5`, `n = 86` (detectors `0, …, 41`). -/
def A_D5_86 : List (List ℕ) := [[4, 5, 11, 50, 58], [6, 11, 22, 53, 70], [37, 57, 61, 70, 75], [12, 14, 23, 79, 81], [0, 43, 48, 67, 72], [0, 19, 55, 65, 66], [1, 44, 46, 56, 69], [40, 42, 47, 54, 58], [30, 38, 57, 68, 72], [13, 33, 45, 53, 78], [16, 20, 34, 67, 77], [0, 1, 49, 62, 80], [3, 40, 44, 52, 64], [9, 32, 39, 42, 43], [3, 26, 48, 60, 85], [38, 50, 57, 73, 84], [10, 54, 71, 79, 82], [33, 53, 66, 79, 84], [28, 61, 77, 80, 82], [5, 24, 27, 44, 67], [10, 29, 39, 45, 83], [26, 38, 48, 56, 59], [1, 28, 47, 55, 76], [3, 37, 49, 76, 82], [19, 56, 58, 74, 83], [30, 37, 63, 69, 75], [14, 21, 31, 62, 64], [19, 30, 60, 63, 80], [18, 22, 36, 46, 50], [20, 41, 49, 66, 68], [8, 25, 27, 78, 85], [26, 41, 51, 65, 74], [13, 51, 60, 69, 73], [9, 17, 34, 73, 83], [10, 33, 52, 74, 78], [41, 61, 64, 71, 72], [28, 40, 42, 59, 75], [2, 23, 25, 43, 47], [8, 15, 21, 71, 77], [13, 20, 54, 81, 84], [7, 12, 36, 51, 55], [29, 31, 35, 46, 70], [7, 13, 36, 69, 78], [4, 13, 37, 52, 78], [6, 12, 19, 61, 65], [9, 20, 54, 76, 77], [6, 28, 41, 66, 70], [7, 22, 37, 55, 74], [4, 14, 21, 68, 80], [11, 23, 29, 60, 85], [0, 15, 28, 62, 75], [31, 32, 40, 55, 73], [12, 34, 43, 74, 75], [1, 9, 17, 68, 76], [7, 16, 39, 45, 72], [5, 22, 40, 47, 51], [6, 21, 24, 63, 81], [2, 8, 15, 68, 79], [0, 7, 24, 70, 72], [21, 36, 64, 82, 85], [14, 27, 32, 49, 65], [2, 18, 35, 44, 67], [11, 26, 50, 71, 77], [25, 27, 56, 73, 82], [12, 26, 35, 59, 85], [5, 31, 44, 60, 76], [5, 17, 29, 46, 79], [4, 10, 19, 61, 83], [8, 29, 48, 53, 57], [6, 25, 32, 42, 84], [1, 2, 41, 46, 58], [16, 35, 38, 62, 84], [4, 8, 35, 54, 58], [15, 32, 33, 51, 63], [24, 31, 34, 47, 52], [2, 25, 36, 50, 52], [22, 23, 45, 53, 65], [10, 18, 38, 45, 62], [9, 30, 34, 42, 43], [3, 16, 17, 57, 66], [11, 18, 27, 48, 81], [3, 39, 56, 80, 83], [16, 18, 23, 59, 63], [20, 24, 33, 67, 81], [15, 17, 39, 69, 71], [14, 30, 49, 59, 64]]
abbrev G_D5_86 : SimpleGraph (Fin 86) := ofLists 86 A_D5_86 (by decide +kernel) (by decide +kernel)
def S_D5_86 : Finset (Fin 86) := univ.filter fun v => v.val < 42
theorem chk_D5_86_0 : ∀ r < 17, 0 * 17 + r < 86 → ∀ v < 86, 0 * 17 + r ≠ v →
    (Jl A_D5_86 42 (0 * 17 + r) ∩ Jl A_D5_86 42 v).card + 2 ≤ (Jl A_D5_86 42 (0 * 17 + r)).card ∨ (Jl A_D5_86 42 (0 * 17 + r) ∩ Jl A_D5_86 42 v).card + 2 ≤ (Jl A_D5_86 42 v).card := by decide +kernel
theorem chk_D5_86_1 : ∀ r < 17, 1 * 17 + r < 86 → ∀ v < 86, 1 * 17 + r ≠ v →
    (Jl A_D5_86 42 (1 * 17 + r) ∩ Jl A_D5_86 42 v).card + 2 ≤ (Jl A_D5_86 42 (1 * 17 + r)).card ∨ (Jl A_D5_86 42 (1 * 17 + r) ∩ Jl A_D5_86 42 v).card + 2 ≤ (Jl A_D5_86 42 v).card := by decide +kernel
theorem chk_D5_86_2 : ∀ r < 17, 2 * 17 + r < 86 → ∀ v < 86, 2 * 17 + r ≠ v →
    (Jl A_D5_86 42 (2 * 17 + r) ∩ Jl A_D5_86 42 v).card + 2 ≤ (Jl A_D5_86 42 (2 * 17 + r)).card ∨ (Jl A_D5_86 42 (2 * 17 + r) ∩ Jl A_D5_86 42 v).card + 2 ≤ (Jl A_D5_86 42 v).card := by decide +kernel
theorem chk_D5_86_3 : ∀ r < 17, 3 * 17 + r < 86 → ∀ v < 86, 3 * 17 + r ≠ v →
    (Jl A_D5_86 42 (3 * 17 + r) ∩ Jl A_D5_86 42 v).card + 2 ≤ (Jl A_D5_86 42 (3 * 17 + r)).card ∨ (Jl A_D5_86 42 (3 * 17 + r) ∩ Jl A_D5_86 42 v).card + 2 ≤ (Jl A_D5_86 42 v).card := by decide +kernel
theorem chk_D5_86_4 : ∀ r < 17, 4 * 17 + r < 86 → ∀ v < 86, 4 * 17 + r ≠ v →
    (Jl A_D5_86 42 (4 * 17 + r) ∩ Jl A_D5_86 42 v).card + 2 ≤ (Jl A_D5_86 42 (4 * 17 + r)).card ∨ (Jl A_D5_86 42 (4 * 17 + r) ∩ Jl A_D5_86 42 v).card + 2 ≤ (Jl A_D5_86 42 v).card := by decide +kernel
theorem chk_D5_86_5 : ∀ r < 17, 5 * 17 + r < 86 → ∀ v < 86, 5 * 17 + r ≠ v →
    (Jl A_D5_86 42 (5 * 17 + r) ∩ Jl A_D5_86 42 v).card + 2 ≤ (Jl A_D5_86 42 (5 * 17 + r)).card ∨ (Jl A_D5_86 42 (5 * 17 + r) ∩ Jl A_D5_86 42 v).card + 2 ≤ (Jl A_D5_86 42 v).card := by decide +kernel
theorem code_D5_86 : IsCode G_D5_86 kDET S_D5_86 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 17 6 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D5_86_0, chk_D5_86_1, chk_D5_86_2, chk_D5_86_3, chk_D5_86_4, chk_D5_86_5])
theorem good_D5_86 : Good kDET 5 86 42 :=
  good_of kDET 5 G_D5_86 S_D5_86 42 7 0 (fun v => ⟨([0, 11, 75, 14, 0, 0, 1, 58, 72, 13, 67, 0, 52, 43, 48, 50, 10, 66, 80, 5, 10, 48, 55, 49, 58, 75, 62, 19, 50, 66, 78, 65, 13, 83, 52, 72, 28, 43, 15, 13, 55, 70, 13, 4, 19, 54, 66, 55, 4, 11, 0, 55, 43, 1, 72, 5, 24, 15, 0, 21, 65, 67, 11, 27, 35, 5, 5, 4, 48, 6, 58, 62, 4, 15, 24, 50, 65, 62, 43, 66, 11, 80, 23, 67, 15, 49] : List ℕ).getD v.val 0 % 86,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 3, 4, 1, 1, 3, 2, 3, 4, 3, 1, 4, 3, 3, 2, 4, 3, 3, 2, 4, 3, 3, 3, 2, 3, 3, 3, 2, 3, 4, 3, 4, 4, 4, 3, 3, 3, 3, 4, 3, 3, 4, 2, 3, 4, 3, 3, 2, 2, 1, 3, 3, 3, 3, 2, 3, 3, 1, 4, 3, 3, 2, 4, 4, 2, 2, 2, 3, 4, 2, 3, 2, 3, 3, 2, 3, 3, 3, 3, 2, 3, 4, 3, 3, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D5_86 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 5`, `n = 88` (detectors `0, …, 42`). -/
def A_D5_88 : List (List ℕ) := [[38, 60, 71, 74, 75], [42, 55, 62, 65, 87], [20, 42, 51, 58, 81], [32, 51, 83, 86, 87], [14, 49, 50, 57, 69], [8, 47, 48, 72, 76], [14, 30, 31, 64, 78], [38, 42, 43, 53, 67], [5, 18, 26, 62, 83], [15, 49, 52, 72, 75], [13, 46, 50, 53, 63], [28, 48, 66, 80, 86], [22, 36, 39, 49, 73], [10, 15, 16, 60, 70], [4, 6, 26, 75, 78], [9, 13, 24, 43, 64], [13, 21, 54, 77, 80], [41, 48, 51, 52, 59], [8, 20, 50, 80, 82], [28, 38, 59, 65, 77], [2, 18, 33, 52, 74], [16, 27, 34, 63, 65], [12, 45, 53, 70, 71], [25, 29, 56, 58, 87], [15, 29, 54, 57, 66], [23, 35, 40, 61, 64], [8, 14, 69, 74, 84], [21, 46, 55, 70, 85], [11, 19, 39, 76, 85], [23, 24, 37, 62, 73], [6, 41, 68, 72, 79], [6, 47, 56, 68, 71], [3, 34, 36, 44, 45], [20, 44, 56, 76, 81], [21, 32, 46, 54, 82], [25, 45, 59, 66, 83], [12, 32, 63, 67, 69], [29, 44, 57, 61, 86], [0, 7, 19, 61, 68], [12, 28, 43, 79, 81], [25, 41, 73, 78, 84], [17, 30, 40, 55, 60], [1, 2, 7, 47, 85], [7, 15, 39, 53, 85], [32, 33, 37, 56, 69], [22, 32, 35, 63, 87], [10, 27, 34, 47, 84], [5, 31, 42, 46, 85], [5, 11, 17, 73, 87], [4, 9, 12, 54, 84], [4, 10, 18, 60, 72], [2, 3, 17, 61, 79], [9, 17, 20, 54, 65], [7, 10, 22, 43, 60], [16, 24, 34, 49, 52], [1, 27, 41, 81, 83], [23, 31, 33, 44, 80], [4, 24, 37, 67, 79], [2, 23, 67, 74, 81], [17, 19, 35, 61, 71], [0, 13, 41, 50, 53], [25, 37, 38, 51, 59], [1, 8, 29, 70, 73], [10, 21, 36, 45, 83], [6, 15, 25, 65, 69], [1, 19, 21, 52, 64], [11, 24, 35, 71, 80], [7, 36, 57, 58, 78], [30, 31, 38, 72, 77], [4, 26, 36, 44, 64], [13, 22, 27, 62, 86], [0, 22, 31, 59, 66], [5, 9, 30, 50, 68], [12, 29, 40, 48, 62], [0, 20, 26, 58, 75], [0, 9, 14, 74, 82], [5, 28, 33, 77, 82], [16, 19, 68, 76, 82], [6, 14, 40, 67, 79], [30, 39, 51, 57, 78], [11, 16, 18, 56, 66], [2, 33, 39, 55, 58], [18, 34, 75, 76, 77], [3, 8, 35, 55, 63], [26, 40, 46, 49, 86], [27, 28, 42, 43, 47], [3, 11, 37, 70, 84], [1, 3, 23, 45, 48]]
abbrev G_D5_88 : SimpleGraph (Fin 88) := ofLists 88 A_D5_88 (by decide +kernel) (by decide +kernel)
def S_D5_88 : Finset (Fin 88) := univ.filter fun v => v.val < 43
theorem chk_D5_88_0 : ∀ r < 17, 0 * 17 + r < 88 → ∀ v < 88, 0 * 17 + r ≠ v →
    (Jl A_D5_88 43 (0 * 17 + r) ∩ Jl A_D5_88 43 v).card + 2 ≤ (Jl A_D5_88 43 (0 * 17 + r)).card ∨ (Jl A_D5_88 43 (0 * 17 + r) ∩ Jl A_D5_88 43 v).card + 2 ≤ (Jl A_D5_88 43 v).card := by decide +kernel
theorem chk_D5_88_1 : ∀ r < 17, 1 * 17 + r < 88 → ∀ v < 88, 1 * 17 + r ≠ v →
    (Jl A_D5_88 43 (1 * 17 + r) ∩ Jl A_D5_88 43 v).card + 2 ≤ (Jl A_D5_88 43 (1 * 17 + r)).card ∨ (Jl A_D5_88 43 (1 * 17 + r) ∩ Jl A_D5_88 43 v).card + 2 ≤ (Jl A_D5_88 43 v).card := by decide +kernel
theorem chk_D5_88_2 : ∀ r < 17, 2 * 17 + r < 88 → ∀ v < 88, 2 * 17 + r ≠ v →
    (Jl A_D5_88 43 (2 * 17 + r) ∩ Jl A_D5_88 43 v).card + 2 ≤ (Jl A_D5_88 43 (2 * 17 + r)).card ∨ (Jl A_D5_88 43 (2 * 17 + r) ∩ Jl A_D5_88 43 v).card + 2 ≤ (Jl A_D5_88 43 v).card := by decide +kernel
theorem chk_D5_88_3 : ∀ r < 17, 3 * 17 + r < 88 → ∀ v < 88, 3 * 17 + r ≠ v →
    (Jl A_D5_88 43 (3 * 17 + r) ∩ Jl A_D5_88 43 v).card + 2 ≤ (Jl A_D5_88 43 (3 * 17 + r)).card ∨ (Jl A_D5_88 43 (3 * 17 + r) ∩ Jl A_D5_88 43 v).card + 2 ≤ (Jl A_D5_88 43 v).card := by decide +kernel
theorem chk_D5_88_4 : ∀ r < 17, 4 * 17 + r < 88 → ∀ v < 88, 4 * 17 + r ≠ v →
    (Jl A_D5_88 43 (4 * 17 + r) ∩ Jl A_D5_88 43 v).card + 2 ≤ (Jl A_D5_88 43 (4 * 17 + r)).card ∨ (Jl A_D5_88 43 (4 * 17 + r) ∩ Jl A_D5_88 43 v).card + 2 ≤ (Jl A_D5_88 43 v).card := by decide +kernel
theorem chk_D5_88_5 : ∀ r < 17, 5 * 17 + r < 88 → ∀ v < 88, 5 * 17 + r ≠ v →
    (Jl A_D5_88 43 (5 * 17 + r) ∩ Jl A_D5_88 43 v).card + 2 ≤ (Jl A_D5_88 43 (5 * 17 + r)).card ∨ (Jl A_D5_88 43 (5 * 17 + r) ∩ Jl A_D5_88 43 v).card + 2 ≤ (Jl A_D5_88 43 v).card := by decide +kernel
theorem code_D5_88 : IsCode G_D5_88 kDET S_D5_88 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 17 6 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D5_88_0, chk_D5_88_1, chk_D5_88_2, chk_D5_88_3, chk_D5_88_4, chk_D5_88_5])
theorem good_D5_88 : Good kDET 5 88 43 :=
  good_of kDET 5 G_D5_88 S_D5_88 43 7 0 (fun v => ⟨([0, 42, 20, 51, 50, 72, 31, 38, 26, 75, 13, 66, 22, 60, 75, 13, 13, 41, 50, 38, 74, 65, 71, 58, 66, 61, 74, 70, 19, 37, 68, 71, 45, 20, 82, 59, 67, 61, 0, 28, 41, 60, 7, 53, 37, 22, 10, 31, 17, 9, 60, 61, 20, 60, 16, 41, 31, 67, 74, 71, 0, 38, 70, 10, 65, 19, 71, 7, 38, 26, 13, 0, 68, 40, 0, 0, 82, 19, 14, 51, 66, 58, 75, 55, 26, 42, 37, 45] : List ℕ).getD v.val 0 % 88,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 4, 3, 4, 3, 4, 3, 2, 3, 2, 3, 3, 3, 2, 2, 3, 3, 3, 3, 2, 2, 4, 2, 3, 3, 3, 2, 4, 3, 4, 3, 2, 4, 3, 3, 3, 4, 3, 1, 4, 3, 2, 3, 3, 4, 3, 4, 3, 4, 3, 2, 3, 3, 2, 4, 3, 3, 4, 2, 2, 1, 2, 4, 4, 4, 3, 2, 3, 2, 3, 3, 1, 3, 4, 1, 1, 3, 3, 3, 4, 3, 3, 2, 4, 3, 4, 4, 4] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D5_88 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 5`, `n = 90` (detectors `0, …, 43`). -/
def A_D5_90 : List (List ℕ) := [[22, 48, 83, 85, 88], [3, 11, 25, 60, 79], [34, 44, 54, 62, 86], [1, 29, 51, 66, 75], [18, 41, 51, 78, 81], [21, 49, 59, 72, 74], [34, 39, 45, 78, 88], [9, 31, 45, 57, 64], [11, 14, 36, 49, 83], [7, 27, 35, 82, 88], [19, 22, 68, 73, 83], [1, 8, 59, 68, 80], [25, 28, 39, 55, 65], [19, 44, 53, 60, 89], [8, 42, 50, 53, 67], [18, 56, 61, 69, 72], [43, 47, 52, 57, 84], [39, 54, 58, 69, 77], [4, 15, 37, 74, 77], [10, 13, 24, 65, 87], [31, 33, 41, 76, 77], [5, 32, 38, 48, 84], [0, 10, 30, 51, 71], [42, 48, 66, 86, 87], [19, 42, 46, 63, 80], [1, 12, 58, 64, 71], [41, 47, 50, 62, 74], [9, 43, 69, 70, 87], [12, 49, 52, 54, 71], [3, 32, 40, 57, 89], [22, 31, 61, 70, 81], [7, 20, 30, 67, 76], [21, 29, 52, 55, 79], [20, 53, 62, 63, 65], [2, 6, 37, 50, 85], [9, 45, 46, 47, 72], [8, 55, 60, 66, 85], [18, 34, 75, 81, 89], [21, 43, 63, 73, 82], [6, 12, 17, 46, 56], [29, 58, 59, 61, 82], [4, 20, 26, 44, 84], [14, 23, 24, 56, 76], [16, 27, 38, 68, 86], [2, 13, 41, 83, 89], [6, 7, 35, 52, 72], [24, 35, 39, 47, 73], [16, 26, 35, 46, 66], [0, 21, 23, 59, 62], [5, 8, 28, 74, 87], [14, 26, 34, 57, 69], [3, 4, 22, 78, 80], [16, 28, 32, 45, 84], [13, 14, 33, 55, 71], [2, 17, 28, 75, 85], [12, 32, 36, 53, 63], [15, 39, 42, 60, 67], [7, 16, 29, 50, 75], [17, 25, 40, 64, 66], [5, 11, 40, 48, 68], [1, 13, 36, 56, 64], [15, 30, 40, 65, 88], [2, 26, 33, 48, 79], [24, 33, 38, 55, 76], [7, 25, 58, 60, 69], [12, 19, 33, 61, 79], [3, 23, 36, 47, 58], [14, 31, 56, 83, 85], [10, 11, 43, 59, 73], [15, 17, 27, 50, 64], [27, 30, 78, 82, 87], [22, 25, 28, 53, 88], [5, 15, 35, 45, 80], [10, 38, 46, 68, 81], [5, 18, 26, 49, 82], [3, 37, 54, 57, 80], [20, 31, 42, 63, 77], [17, 18, 20, 76, 81], [4, 6, 51, 70, 84], [1, 32, 62, 65, 86], [11, 24, 51, 72, 75], [4, 30, 37, 73, 77], [9, 38, 40, 70, 74], [0, 8, 10, 44, 67], [16, 21, 41, 52, 78], [0, 34, 36, 54, 67], [2, 23, 43, 79, 89], [19, 23, 27, 49, 70], [0, 6, 9, 61, 71], [13, 29, 37, 44, 86]]
abbrev G_D5_90 : SimpleGraph (Fin 90) := ofLists 90 A_D5_90 (by decide +kernel) (by decide +kernel)
def S_D5_90 : Finset (Fin 90) := univ.filter fun v => v.val < 44
theorem chk_D5_90_0 : ∀ r < 16, 0 * 16 + r < 90 → ∀ v < 90, 0 * 16 + r ≠ v →
    (Jl A_D5_90 44 (0 * 16 + r) ∩ Jl A_D5_90 44 v).card + 2 ≤ (Jl A_D5_90 44 (0 * 16 + r)).card ∨ (Jl A_D5_90 44 (0 * 16 + r) ∩ Jl A_D5_90 44 v).card + 2 ≤ (Jl A_D5_90 44 v).card := by decide +kernel
theorem chk_D5_90_1 : ∀ r < 16, 1 * 16 + r < 90 → ∀ v < 90, 1 * 16 + r ≠ v →
    (Jl A_D5_90 44 (1 * 16 + r) ∩ Jl A_D5_90 44 v).card + 2 ≤ (Jl A_D5_90 44 (1 * 16 + r)).card ∨ (Jl A_D5_90 44 (1 * 16 + r) ∩ Jl A_D5_90 44 v).card + 2 ≤ (Jl A_D5_90 44 v).card := by decide +kernel
theorem chk_D5_90_2 : ∀ r < 16, 2 * 16 + r < 90 → ∀ v < 90, 2 * 16 + r ≠ v →
    (Jl A_D5_90 44 (2 * 16 + r) ∩ Jl A_D5_90 44 v).card + 2 ≤ (Jl A_D5_90 44 (2 * 16 + r)).card ∨ (Jl A_D5_90 44 (2 * 16 + r) ∩ Jl A_D5_90 44 v).card + 2 ≤ (Jl A_D5_90 44 v).card := by decide +kernel
theorem chk_D5_90_3 : ∀ r < 16, 3 * 16 + r < 90 → ∀ v < 90, 3 * 16 + r ≠ v →
    (Jl A_D5_90 44 (3 * 16 + r) ∩ Jl A_D5_90 44 v).card + 2 ≤ (Jl A_D5_90 44 (3 * 16 + r)).card ∨ (Jl A_D5_90 44 (3 * 16 + r) ∩ Jl A_D5_90 44 v).card + 2 ≤ (Jl A_D5_90 44 v).card := by decide +kernel
theorem chk_D5_90_4 : ∀ r < 16, 4 * 16 + r < 90 → ∀ v < 90, 4 * 16 + r ≠ v →
    (Jl A_D5_90 44 (4 * 16 + r) ∩ Jl A_D5_90 44 v).card + 2 ≤ (Jl A_D5_90 44 (4 * 16 + r)).card ∨ (Jl A_D5_90 44 (4 * 16 + r) ∩ Jl A_D5_90 44 v).card + 2 ≤ (Jl A_D5_90 44 v).card := by decide +kernel
theorem chk_D5_90_5 : ∀ r < 16, 5 * 16 + r < 90 → ∀ v < 90, 5 * 16 + r ≠ v →
    (Jl A_D5_90 44 (5 * 16 + r) ∩ Jl A_D5_90 44 v).card + 2 ≤ (Jl A_D5_90 44 (5 * 16 + r)).card ∨ (Jl A_D5_90 44 (5 * 16 + r) ∩ Jl A_D5_90 44 v).card + 2 ≤ (Jl A_D5_90 44 v).card := by decide +kernel
theorem code_D5_90 : IsCode G_D5_90 kDET S_D5_90 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 16 6 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D5_90_0, chk_D5_90_1, chk_D5_90_2, chk_D5_90_3, chk_D5_90_4, chk_D5_90_5])
theorem good_D5_90 : Good kDET 5 90 44 :=
  good_of kDET 5 G_D5_90 S_D5_90 44 2 0 (fun v => ⟨([0, 3, 62, 51, 51, 21, 88, 9, 83, 88, 22, 59, 25, 44, 8, 61, 84, 54, 4, 10, 31, 48, 0, 48, 19, 71, 62, 9, 71, 3, 22, 30, 21, 62, 85, 9, 85, 34, 21, 6, 59, 44, 23, 68, 83, 6, 73, 66, 0, 8, 34, 22, 28, 71, 85, 36, 67, 50, 25, 48, 36, 88, 48, 38, 25, 61, 23, 83, 10, 50, 30, 22, 80, 10, 5, 54, 31, 81, 51, 62, 51, 30, 9, 0, 21, 0, 23, 23, 0, 44] : List ℕ).getD v.val 0 % 90,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 4, 3, 3, 3, 3, 2, 3, 2, 2, 2, 3, 4, 3, 3, 3, 4, 3, 4, 3, 4, 2, 1, 2, 4, 3, 3, 3, 3, 4, 2, 3, 3, 3, 2, 3, 2, 3, 3, 3, 3, 3, 3, 4, 2, 3, 4, 4, 1, 3, 3, 2, 4, 3, 2, 3, 3, 4, 4, 2, 3, 2, 2, 4, 4, 3, 3, 2, 3, 4, 3, 2, 4, 3, 4, 3, 4, 4, 3, 3, 3, 3, 3, 1, 3, 1, 3, 3, 1, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D5_90 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `DET:IC`, `d = 5`, `n = 92` (detectors `0, …, 44`). -/
def A_D5_92 : List (List ℕ) := [[1, 2, 34, 69, 75], [0, 4, 31, 57, 90], [0, 24, 54, 62, 64], [21, 35, 42, 49, 59], [1, 13, 55, 62, 67], [20, 25, 29, 66, 82], [12, 36, 43, 71, 87], [14, 47, 60, 67, 78], [18, 30, 49, 51, 55], [10, 26, 63, 70, 79], [9, 17, 29, 46, 74], [16, 23, 44, 61, 88], [6, 32, 62, 74, 85], [4, 15, 41, 56, 71], [7, 33, 43, 63, 75], [13, 72, 75, 82, 88], [11, 40, 73, 79, 80], [10, 30, 53, 72, 80], [8, 39, 41, 77, 90], [26, 51, 52, 76, 81], [5, 45, 52, 65, 73], [3, 47, 65, 81, 83], [30, 60, 63, 76, 89], [11, 37, 50, 64, 83], [2, 35, 38, 79, 90], [5, 26, 78, 85, 89], [9, 19, 25, 58, 68], [37, 40, 48, 64, 69], [32, 45, 59, 71, 88], [5, 10, 77, 89, 91], [8, 17, 22, 56, 61], [1, 49, 56, 66, 81], [12, 28, 33, 47, 68], [14, 32, 66, 77, 86], [0, 40, 45, 50, 53], [3, 24, 54, 61, 84], [6, 48, 68, 76, 84], [23, 27, 42, 46, 52], [24, 58, 59, 73, 84], [18, 48, 51, 60, 65], [16, 27, 34, 70, 72], [13, 18, 78, 86, 87], [3, 37, 57, 87, 91], [6, 14, 53, 58, 82], [11, 57, 67, 74, 83], [20, 28, 34, 54, 84], [10, 37, 53, 77, 86], [7, 21, 32, 55, 70], [27, 36, 39, 67, 74], [3, 8, 31, 51, 86], [23, 34, 62, 69, 89], [8, 19, 39, 49, 91], [19, 20, 37, 76, 80], [17, 34, 43, 46, 91], [2, 35, 45, 77, 82], [4, 8, 47, 58, 61], [13, 30, 31, 68, 72], [1, 42, 44, 59, 75], [26, 38, 43, 55, 71], [3, 28, 38, 57, 67], [7, 22, 39, 82, 84], [11, 30, 35, 55, 78], [2, 4, 12, 50, 90], [9, 14, 22, 74, 83], [2, 23, 27, 73, 81], [20, 21, 39, 80, 85], [5, 31, 33, 79, 87], [4, 7, 44, 48, 59], [26, 32, 36, 56, 87], [0, 27, 50, 70, 78], [9, 40, 47, 69, 90], [6, 13, 28, 58, 75], [15, 17, 40, 56, 85], [16, 20, 38, 64, 88], [10, 12, 44, 48, 63], [0, 14, 15, 57, 71], [19, 22, 36, 52, 89], [18, 29, 33, 46, 54], [7, 25, 41, 61, 69], [9, 16, 24, 66, 88], [16, 17, 52, 65, 81], [19, 21, 31, 64, 80], [5, 15, 43, 54, 60], [21, 23, 44, 63, 91], [35, 36, 38, 45, 60], [12, 25, 65, 72, 86], [33, 41, 46, 49, 85], [6, 41, 42, 66, 68], [11, 15, 28, 73, 79], [22, 25, 29, 50, 76], [1, 18, 24, 62, 70], [29, 42, 51, 53, 83]]
abbrev G_D5_92 : SimpleGraph (Fin 92) := ofLists 92 A_D5_92 (by decide +kernel) (by decide +kernel)
def S_D5_92 : Finset (Fin 92) := univ.filter fun v => v.val < 45
theorem chk_D5_92_0 : ∀ r < 16, 0 * 16 + r < 92 → ∀ v < 92, 0 * 16 + r ≠ v →
    (Jl A_D5_92 45 (0 * 16 + r) ∩ Jl A_D5_92 45 v).card + 2 ≤ (Jl A_D5_92 45 (0 * 16 + r)).card ∨ (Jl A_D5_92 45 (0 * 16 + r) ∩ Jl A_D5_92 45 v).card + 2 ≤ (Jl A_D5_92 45 v).card := by decide +kernel
theorem chk_D5_92_1 : ∀ r < 16, 1 * 16 + r < 92 → ∀ v < 92, 1 * 16 + r ≠ v →
    (Jl A_D5_92 45 (1 * 16 + r) ∩ Jl A_D5_92 45 v).card + 2 ≤ (Jl A_D5_92 45 (1 * 16 + r)).card ∨ (Jl A_D5_92 45 (1 * 16 + r) ∩ Jl A_D5_92 45 v).card + 2 ≤ (Jl A_D5_92 45 v).card := by decide +kernel
theorem chk_D5_92_2 : ∀ r < 16, 2 * 16 + r < 92 → ∀ v < 92, 2 * 16 + r ≠ v →
    (Jl A_D5_92 45 (2 * 16 + r) ∩ Jl A_D5_92 45 v).card + 2 ≤ (Jl A_D5_92 45 (2 * 16 + r)).card ∨ (Jl A_D5_92 45 (2 * 16 + r) ∩ Jl A_D5_92 45 v).card + 2 ≤ (Jl A_D5_92 45 v).card := by decide +kernel
theorem chk_D5_92_3 : ∀ r < 16, 3 * 16 + r < 92 → ∀ v < 92, 3 * 16 + r ≠ v →
    (Jl A_D5_92 45 (3 * 16 + r) ∩ Jl A_D5_92 45 v).card + 2 ≤ (Jl A_D5_92 45 (3 * 16 + r)).card ∨ (Jl A_D5_92 45 (3 * 16 + r) ∩ Jl A_D5_92 45 v).card + 2 ≤ (Jl A_D5_92 45 v).card := by decide +kernel
theorem chk_D5_92_4 : ∀ r < 16, 4 * 16 + r < 92 → ∀ v < 92, 4 * 16 + r ≠ v →
    (Jl A_D5_92 45 (4 * 16 + r) ∩ Jl A_D5_92 45 v).card + 2 ≤ (Jl A_D5_92 45 (4 * 16 + r)).card ∨ (Jl A_D5_92 45 (4 * 16 + r) ∩ Jl A_D5_92 45 v).card + 2 ≤ (Jl A_D5_92 45 v).card := by decide +kernel
theorem chk_D5_92_5 : ∀ r < 16, 5 * 16 + r < 92 → ∀ v < 92, 5 * 16 + r ≠ v →
    (Jl A_D5_92 45 (5 * 16 + r) ∩ Jl A_D5_92 45 v).card + 2 ≤ (Jl A_D5_92 45 (5 * 16 + r)).card ∨ (Jl A_D5_92 45 (5 * 16 + r) ∩ Jl A_D5_92 45 v).card + 2 ≤ (Jl A_D5_92 45 v).card := by decide +kernel
theorem code_D5_92 : IsCode G_D5_92 kDET S_D5_92 :=
  code_of_lists kDET (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 16 6 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_D5_92_0, chk_D5_92_1, chk_D5_92_2, chk_D5_92_3, chk_D5_92_4, chk_D5_92_5])
theorem good_D5_92 : Good kDET 5 92 45 :=
  good_of kDET 5 G_D5_92 S_D5_92 45 20 0 (fun v => ⟨([0, 0, 0, 49, 1, 66, 71, 78, 55, 70, 17, 44, 62, 4, 75, 75, 40, 53, 90, 81, 73, 81, 89, 64, 2, 78, 9, 69, 45, 77, 56, 1, 12, 14, 0, 24, 84, 27, 24, 18, 34, 78, 57, 53, 57, 34, 53, 70, 27, 31, 34, 49, 37, 34, 2, 4, 31, 1, 71, 57, 82, 78, 2, 14, 2, 21, 31, 4, 56, 0, 69, 75, 40, 64, 44, 0, 89, 54, 69, 24, 81, 31, 54, 44, 45, 12, 49, 66, 15, 50, 1, 53] : List ℕ).getD v.val 0 % 92,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 1, 1, 4, 2, 4, 3, 3, 4, 3, 4, 4, 3, 3, 2, 2, 3, 3, 3, 4, 4, 4, 4, 3, 2, 3, 4, 2, 3, 4, 4, 2, 4, 3, 1, 3, 4, 3, 3, 4, 2, 3, 3, 3, 3, 2, 3, 3, 3, 3, 2, 4, 4, 2, 2, 3, 3, 2, 3, 3, 4, 3, 2, 3, 2, 5, 3, 3, 4, 1, 2, 2, 3, 3, 4, 1, 4, 3, 2, 3, 4, 3, 3, 4, 3, 4, 4, 4, 3, 3, 2, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_D5_92 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `ERR:IC`, `d = 5`, `n = 16` (detectors `0, …, 8`). -/
def A_E5_16 : List (List ℕ) := [[1, 7, 9, 12, 15], [0, 2, 5, 10, 14], [1, 3, 11, 12, 15], [2, 7, 8, 9, 14], [6, 7, 10, 11, 15], [1, 6, 9, 11, 13], [4, 5, 8, 12, 14], [0, 3, 4, 13, 14], [3, 6, 10, 13, 15], [0, 3, 5, 10, 13], [1, 4, 8, 9, 14], [2, 4, 5, 12, 13], [0, 2, 6, 11, 15], [5, 7, 8, 9, 11], [1, 3, 6, 7, 10], [0, 2, 4, 8, 12]]
abbrev G_E5_16 : SimpleGraph (Fin 16) := ofLists 16 A_E5_16 (by decide +kernel) (by decide +kernel)
def S_E5_16 : Finset (Fin 16) := univ.filter fun v => v.val < 9
theorem chk_E5_16_0 : ∀ r < 93, 0 * 93 + r < 16 → ∀ v < 16, 0 * 93 + r ≠ v →
    3 + 2 * (Jl A_E5_16 9 (0 * 93 + r) ∩ Jl A_E5_16 9 v).card ≤ (Jl A_E5_16 9 (0 * 93 + r)).card + (Jl A_E5_16 9 v).card := by decide +kernel
theorem code_E5_16 : IsCode G_E5_16 kERR S_E5_16 :=
  code_of_lists kERR (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 93 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_E5_16_0])
theorem good_E5_16 : Good kERR 5 16 9 :=
  good_of kERR 5 G_E5_16 S_E5_16 9 0 0 (fun v => ⟨([0, 0, 1, 7, 7, 1, 12, 0, 15, 5, 1, 12, 0, 7, 1, 0] : List ℕ).getD v.val 0 % 16,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 1, 2, 2, 2, 2, 2, 1, 2, 3, 2, 2, 1, 2, 2, 1] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_E5_16 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `ERR:IC`, `d = 5`, `n = 18` (detectors `0, …, 9`). -/
def A_E5_18 : List (List ℕ) := [[7, 8, 9, 10, 12], [2, 6, 9, 11, 15], [1, 5, 12, 16, 17], [4, 5, 10, 11, 14], [3, 6, 8, 15, 16], [2, 3, 7, 12, 15], [1, 4, 10, 13, 17], [0, 5, 11, 13, 15], [0, 4, 12, 14, 17], [0, 1, 13, 14, 16], [0, 3, 6, 14, 17], [1, 3, 7, 14, 15], [0, 2, 5, 8, 16], [6, 7, 9, 16, 17], [3, 8, 9, 10, 11], [1, 4, 5, 7, 11], [2, 4, 9, 12, 13], [2, 6, 8, 10, 13]]
abbrev G_E5_18 : SimpleGraph (Fin 18) := ofLists 18 A_E5_18 (by decide +kernel) (by decide +kernel)
def S_E5_18 : Finset (Fin 18) := univ.filter fun v => v.val < 10
theorem chk_E5_18_0 : ∀ r < 83, 0 * 83 + r < 18 → ∀ v < 18, 0 * 83 + r ≠ v →
    3 + 2 * (Jl A_E5_18 10 (0 * 83 + r) ∩ Jl A_E5_18 10 v).card ≤ (Jl A_E5_18 10 (0 * 83 + r)).card + (Jl A_E5_18 10 v).card := by decide +kernel
theorem code_E5_18 : IsCode G_E5_18 kERR S_E5_18 :=
  code_of_lists kERR (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 83 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_E5_18_0])
theorem good_E5_18 : Good kERR 5 18 10 :=
  good_of kERR 5 G_E5_18 S_E5_18 10 0 0 (fun v => ⟨([0, 9, 12, 5, 8, 7, 13, 0, 0, 0, 14, 7, 0, 7, 8, 7, 9, 8] : List ℕ).getD v.val 0 % 18,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 2, 3, 2, 2, 3, 1, 1, 1, 3, 2, 1, 2, 2, 2, 2, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_E5_18 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `ERR:IC`, `d = 5`, `n = 20` (detectors `0, …, 10`). -/
def A_E5_20 : List (List ℕ) := [[6, 9, 10, 13, 14], [2, 9, 11, 13, 15], [1, 3, 5, 12, 14], [2, 7, 10, 12, 18], [7, 8, 9, 16, 19], [2, 8, 13, 17, 18], [0, 8, 11, 12, 19], [3, 4, 14, 15, 17], [4, 5, 6, 15, 16], [0, 1, 4, 18, 19], [0, 3, 11, 16, 17], [1, 6, 10, 12, 18], [2, 3, 6, 11, 17], [0, 1, 5, 16, 19], [0, 2, 7, 17, 18], [1, 7, 8, 16, 19], [4, 8, 10, 13, 15], [5, 7, 10, 12, 14], [3, 5, 9, 11, 14], [4, 6, 9, 13, 15]]
abbrev G_E5_20 : SimpleGraph (Fin 20) := ofLists 20 A_E5_20 (by decide +kernel) (by decide +kernel)
def S_E5_20 : Finset (Fin 20) := univ.filter fun v => v.val < 11
theorem chk_E5_20_0 : ∀ r < 75, 0 * 75 + r < 20 → ∀ v < 20, 0 * 75 + r ≠ v →
    3 + 2 * (Jl A_E5_20 11 (0 * 75 + r) ∩ Jl A_E5_20 11 v).card ≤ (Jl A_E5_20 11 (0 * 75 + r)).card + (Jl A_E5_20 11 v).card := by decide +kernel
theorem code_E5_20 : IsCode G_E5_20 kERR S_E5_20 :=
  code_of_lists kERR (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 75 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_E5_20_0])
theorem good_E5_20 : Good kERR 5 20 11 :=
  good_of kERR 5 G_E5_20 S_E5_20 11 1 0 (fun v => ⟨([0, 9, 14, 10, 9, 13, 0, 14, 6, 0, 0, 6, 6, 0, 0, 8, 10, 10, 9, 6] : List ℕ).getD v.val 0 % 20,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 2, 2, 2, 2, 1, 2, 2, 1, 1, 2, 2, 1, 1, 3, 2, 2, 2, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_E5_20 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `ERR:IC`, `d = 5`, `n = 22` (detectors `0, …, 11`). -/
def A_E5_22 : List (List ℕ) := [[5, 10, 13, 15, 16], [8, 9, 15, 17, 21], [9, 11, 16, 18, 21], [8, 11, 14, 20, 21], [6, 10, 12, 13, 18], [0, 6, 9, 19, 20], [4, 5, 7, 16, 20], [6, 11, 12, 15, 19], [1, 3, 10, 18, 19], [1, 2, 5, 12, 14], [0, 4, 8, 14, 17], [2, 3, 7, 13, 17], [4, 7, 9, 14, 19], [0, 4, 11, 15, 16], [3, 9, 10, 12, 17], [0, 1, 7, 13, 17], [0, 2, 6, 13, 19], [1, 10, 11, 14, 15], [2, 4, 8, 20, 21], [5, 7, 8, 12, 16], [3, 5, 6, 18, 21], [1, 2, 3, 18, 20]]
abbrev G_E5_22 : SimpleGraph (Fin 22) := ofLists 22 A_E5_22 (by decide +kernel) (by decide +kernel)
def S_E5_22 : Finset (Fin 22) := univ.filter fun v => v.val < 12
theorem chk_E5_22_0 : ∀ r < 68, 0 * 68 + r < 22 → ∀ v < 22, 0 * 68 + r ≠ v →
    3 + 2 * (Jl A_E5_22 12 (0 * 68 + r) ∩ Jl A_E5_22 12 v).card ≤ (Jl A_E5_22 12 (0 * 68 + r)).card + (Jl A_E5_22 12 v).card := by decide +kernel
theorem code_E5_22 : IsCode G_E5_22 kERR S_E5_22 :=
  code_of_lists kERR (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 68 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_E5_22_0])
theorem good_E5_22 : Good kERR 5 22 12 :=
  good_of kERR 5 G_E5_22 S_E5_22 12 4 0 (fun v => ⟨([0, 15, 16, 20, 10, 0, 5, 15, 10, 5, 0, 13, 9, 0, 10, 0, 0, 10, 20, 5, 5, 20] : List ℕ).getD v.val 0 % 22,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 2, 3, 2, 1, 2, 2, 2, 2, 1, 2, 3, 1, 2, 1, 1, 2, 3, 2, 2, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_E5_22 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `ERR:IC`, `d = 5`, `n = 24` (detectors `0, …, 12`). -/
def A_E5_24 : List (List ℕ) := [[2, 9, 11, 13, 16], [8, 10, 13, 22, 23], [0, 8, 17, 19, 21], [4, 5, 12, 15, 18], [3, 10, 13, 14, 21], [3, 10, 11, 15, 20], [7, 8, 16, 17, 23], [6, 9, 12, 19, 20], [1, 2, 6, 14, 18], [0, 7, 14, 15, 22], [1, 4, 5, 17, 20], [0, 5, 18, 19, 23], [3, 7, 16, 21, 22], [0, 1, 4, 20, 21], [4, 8, 9, 15, 17], [3, 5, 9, 14, 22], [0, 6, 12, 17, 18], [2, 6, 10, 14, 16], [3, 8, 11, 16, 20], [2, 7, 11, 22, 23], [5, 7, 10, 13, 18], [2, 4, 12, 13, 23], [1, 9, 12, 15, 19], [1, 6, 11, 19, 21]]
abbrev G_E5_24 : SimpleGraph (Fin 24) := ofLists 24 A_E5_24 (by decide +kernel) (by decide +kernel)
def S_E5_24 : Finset (Fin 24) := univ.filter fun v => v.val < 13
theorem chk_E5_24_0 : ∀ r < 62, 0 * 62 + r < 24 → ∀ v < 24, 0 * 62 + r ≠ v →
    3 + 2 * (Jl A_E5_24 13 (0 * 62 + r) ∩ Jl A_E5_24 13 v).card ≤ (Jl A_E5_24 13 (0 * 62 + r)).card + (Jl A_E5_24 13 v).card := by decide +kernel
theorem code_E5_24 : IsCode G_E5_24 kERR S_E5_24 :=
  code_of_lists kERR (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 62 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_E5_24_0])
theorem good_E5_24 : Good kERR 5 24 13 :=
  good_of kERR 5 G_E5_24 S_E5_24 13 0 0 (fun v => ⟨([0, 8, 0, 15, 21, 11, 16, 9, 2, 0, 17, 0, 16, 21, 9, 9, 0, 2, 11, 2, 7, 2, 9, 11] : List ℕ).getD v.val 0 % 24,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 1, 3, 3, 2, 2, 2, 2, 1, 3, 1, 2, 3, 2, 2, 1, 2, 2, 2, 3, 2, 2, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_E5_24 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `ERR:IC`, `d = 5`, `n = 26` (detectors `0, …, 13`). -/
def A_E5_26 : List (List ℕ) := [[9, 12, 18, 22, 25], [2, 7, 15, 16, 24], [1, 4, 5, 18, 19], [5, 13, 15, 21, 22], [2, 9, 14, 16, 21], [2, 3, 6, 18, 20], [5, 9, 19, 24, 25], [1, 10, 11, 21, 23], [12, 13, 19, 22, 23], [0, 4, 6, 17, 23], [7, 12, 14, 17, 25], [7, 13, 14, 15, 20], [0, 8, 10, 16, 20], [3, 8, 11, 17, 24], [4, 10, 11, 17, 23], [1, 3, 11, 21, 22], [1, 4, 12, 19, 22], [9, 10, 13, 14, 21], [0, 2, 5, 19, 24], [2, 6, 8, 16, 18], [5, 11, 12, 23, 25], [3, 4, 7, 15, 17], [0, 3, 8, 15, 16], [7, 8, 9, 14, 20], [1, 6, 13, 18, 25], [0, 6, 10, 20, 24]]
abbrev G_E5_26 : SimpleGraph (Fin 26) := ofLists 26 A_E5_26 (by decide +kernel) (by decide +kernel)
def S_E5_26 : Finset (Fin 26) := univ.filter fun v => v.val < 14
theorem chk_E5_26_0 : ∀ r < 57, 0 * 57 + r < 26 → ∀ v < 26, 0 * 57 + r ≠ v →
    3 + 2 * (Jl A_E5_26 14 (0 * 57 + r) ∩ Jl A_E5_26 14 v).card ≤ (Jl A_E5_26 14 (0 * 57 + r)).card + (Jl A_E5_26 14 v).card := by decide +kernel
theorem code_E5_26 : IsCode G_E5_26 kERR S_E5_26 :=
  code_of_lists kERR (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 57 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_E5_26_0])
theorem good_E5_26 : Good kERR 5 26 14 :=
  good_of kERR 5 G_E5_26 S_E5_26 14 4 0 (fun v => ⟨([0, 16, 18, 22, 9, 18, 9, 23, 12, 0, 12, 20, 0, 17, 17, 22, 12, 9, 0, 18, 12, 4, 0, 9, 18, 0] : List ℕ).getD v.val 0 % 26,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 2, 2, 2, 2, 2, 3, 2, 1, 2, 3, 1, 3, 3, 2, 2, 2, 1, 2, 2, 3, 1, 2, 2, 1] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_E5_26 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `ERR:IC`, `d = 5`, `n = 28` (detectors `0, …, 14`). -/
def A_E5_28 : List (List ℕ) := [[2, 10, 15, 21, 23], [4, 8, 16, 17, 24], [0, 13, 14, 19, 26], [4, 10, 15, 19, 24], [1, 3, 11, 25, 26], [7, 12, 20, 21, 26], [8, 12, 18, 21, 25], [5, 9, 14, 23, 24], [1, 6, 13, 22, 23], [7, 10, 16, 19, 22], [0, 3, 9, 20, 27], [4, 12, 15, 17, 18], [5, 6, 11, 16, 27], [2, 8, 17, 20, 25], [2, 7, 18, 22, 27], [0, 3, 11, 17, 23], [1, 9, 12, 18, 27], [1, 11, 13, 15, 25], [6, 11, 14, 16, 24], [2, 3, 9, 20, 25], [5, 10, 13, 19, 21], [0, 5, 6, 20, 24], [8, 9, 14, 26, 27], [0, 7, 8, 15, 26], [1, 3, 7, 18, 21], [4, 6, 13, 17, 19], [2, 4, 5, 22, 23], [10, 12, 14, 16, 22]]
abbrev G_E5_28 : SimpleGraph (Fin 28) := ofLists 28 A_E5_28 (by decide +kernel) (by decide +kernel)
def S_E5_28 : Finset (Fin 28) := univ.filter fun v => v.val < 15
theorem chk_E5_28_0 : ∀ r < 53, 0 * 53 + r < 28 → ∀ v < 28, 0 * 53 + r ≠ v →
    3 + 2 * (Jl A_E5_28 15 (0 * 53 + r) ∩ Jl A_E5_28 15 v).card ≤ (Jl A_E5_28 15 (0 * 53 + r)).card + (Jl A_E5_28 15 v).card := by decide +kernel
theorem code_E5_28 : IsCode G_E5_28 kERR S_E5_28 :=
  code_of_lists kERR (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 53 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_E5_28_0])
theorem good_E5_28 : Good kERR 5 28 15 :=
  good_of kERR 5 G_E5_28 S_E5_28 15 0 0 (fun v => ⟨([0, 24, 0, 10, 26, 21, 21, 23, 23, 10, 0, 15, 27, 2, 2, 23, 9, 13, 14, 2, 10, 0, 14, 0, 21, 13, 2, 10] : List ℕ).getD v.val 0 % 28,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 1, 2, 3, 2, 2, 2, 2, 2, 1, 3, 3, 2, 2, 2, 3, 3, 3, 2, 2, 1, 3, 1, 2, 3, 2, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_E5_28 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `ERR:IC`, `d = 5`, `n = 30` (detectors `0, …, 16`). -/
def A_E5_30 : List (List ℕ) := [[11, 12, 16, 20, 27], [2, 3, 18, 20, 29], [1, 13, 16, 17, 19], [1, 14, 15, 27, 28], [5, 7, 15, 17, 21], [4, 10, 20, 24, 28], [10, 13, 17, 18, 25], [4, 8, 9, 21, 25], [7, 10, 23, 26, 27], [7, 12, 22, 23, 28], [5, 6, 8, 14, 22], [0, 13, 15, 18, 23], [0, 9, 13, 24, 29], [2, 6, 11, 12, 19], [3, 10, 24, 25, 26], [3, 4, 11, 19, 26], [0, 2, 21, 22, 29], [2, 4, 6, 21, 25], [1, 6, 11, 24, 26], [2, 13, 15, 23, 24], [0, 1, 5, 21, 22], [4, 7, 16, 17, 20], [9, 10, 16, 20, 29], [8, 9, 11, 19, 27], [5, 12, 14, 18, 19], [6, 7, 14, 17, 28], [8, 14, 15, 18, 28], [0, 3, 8, 23, 29], [3, 5, 9, 25, 26], [1, 12, 16, 22, 27]]
abbrev G_E5_30 : SimpleGraph (Fin 30) := ofLists 30 A_E5_30 (by decide +kernel) (by decide +kernel)
def S_E5_30 : Finset (Fin 30) := univ.filter fun v => v.val < 17
theorem chk_E5_30_0 : ∀ r < 50, 0 * 50 + r < 30 → ∀ v < 30, 0 * 50 + r ≠ v →
    3 + 2 * (Jl A_E5_30 17 (0 * 50 + r) ∩ Jl A_E5_30 17 v).card ≤ (Jl A_E5_30 17 (0 * 50 + r)).card + (Jl A_E5_30 17 v).card := by decide +kernel
theorem code_E5_30 : IsCode G_E5_30 kERR S_E5_30 :=
  code_of_lists kERR (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 50 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_E5_30_0])
theorem good_E5_30 : Good kERR 5 30 17 :=
  good_of kERR 5 G_E5_30 S_E5_30 17 2 0 (fun v => ⟨([0, 20, 16, 27, 15, 20, 13, 9, 27, 12, 22, 0, 0, 11, 24, 11, 0, 21, 11, 13, 0, 16, 16, 11, 12, 6, 15, 0, 9, 12] : List ℕ).getD v.val 0 % 30,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 2, 2, 3, 2, 3, 3, 2, 2, 3, 1, 1, 2, 3, 2, 1, 3, 2, 3, 1, 2, 2, 2, 2, 4, 3, 1, 3, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_E5_30 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `ERR:IC`, `d = 5`, `n = 32` (detectors `0, …, 17`). -/
def A_E5_32 : List (List ℕ) := [[1, 7, 16, 18, 27], [0, 14, 17, 26, 29], [13, 16, 17, 19, 25], [10, 11, 13, 22, 26], [5, 6, 15, 23, 27], [4, 9, 12, 19, 30], [4, 13, 24, 30, 31], [0, 8, 19, 20, 24], [7, 11, 15, 25, 27], [5, 10, 18, 20, 26], [3, 9, 12, 21, 28], [3, 8, 21, 29, 30], [5, 10, 14, 23, 25], [2, 3, 6, 20, 28], [1, 12, 18, 22, 27], [4, 8, 19, 29, 31], [0, 2, 22, 28, 31], [1, 2, 21, 23, 24], [0, 9, 14, 25, 29], [2, 5, 7, 15, 24], [7, 9, 13, 28, 29], [10, 11, 17, 23, 30], [3, 14, 16, 23, 30], [4, 12, 17, 21, 22], [6, 7, 17, 19, 27], [2, 8, 12, 18, 31], [1, 3, 9, 28, 31], [0, 4, 8, 14, 24], [10, 13, 16, 20, 26], [1, 11, 15, 18, 20], [5, 6, 11, 21, 22], [6, 15, 16, 25, 26]]
abbrev G_E5_32 : SimpleGraph (Fin 32) := ofLists 32 A_E5_32 (by decide +kernel) (by decide +kernel)
def S_E5_32 : Finset (Fin 32) := univ.filter fun v => v.val < 18
theorem chk_E5_32_0 : ∀ r < 46, 0 * 46 + r < 32 → ∀ v < 32, 0 * 46 + r ≠ v →
    3 + 2 * (Jl A_E5_32 18 (0 * 46 + r) ∩ Jl A_E5_32 18 v).card ≤ (Jl A_E5_32 18 (0 * 46 + r)).card + (Jl A_E5_32 18 v).card := by decide +kernel
theorem code_E5_32 : IsCode G_E5_32 kERR S_E5_32 :=
  code_of_lists kERR (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 46 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_E5_32_0])
theorem good_E5_32 : Good kERR 5 32 18 :=
  good_of kERR 5 G_E5_32 S_E5_32 18 0 0 (fun v => ⟨([0, 0, 16, 26, 27, 19, 24, 0, 7, 26, 28, 29, 14, 20, 1, 29, 0, 1, 14, 7, 7, 17, 16, 17, 7, 8, 1, 0, 16, 1, 22, 16] : List ℕ).getD v.val 0 % 32,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 1, 2, 3, 2, 3, 3, 1, 2, 3, 3, 3, 3, 3, 2, 3, 1, 2, 3, 2, 2, 3, 2, 3, 2, 3, 2, 1, 2, 2, 3, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_E5_32 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `ERR:IC`, `d = 5`, `n = 34` (detectors `0, …, 18`). -/
def A_E5_34 : List (List ℕ) := [[14, 17, 28, 31, 32], [4, 9, 10, 29, 32], [5, 6, 7, 22, 23], [5, 8, 11, 31, 32], [1, 11, 25, 31, 33], [2, 3, 20, 21, 23], [2, 8, 20, 26, 29], [2, 18, 21, 24, 25], [3, 6, 15, 19, 33], [1, 17, 24, 27, 30], [1, 14, 18, 24, 33], [3, 4, 16, 21, 30], [14, 16, 19, 22, 29], [17, 18, 25, 27, 32], [0, 10, 12, 20, 27], [8, 16, 22, 26, 28], [11, 12, 15, 23, 30], [0, 9, 13, 19, 26], [7, 10, 13, 23, 28], [8, 12, 17, 23, 31], [5, 6, 14, 22, 26], [5, 7, 11, 24, 27], [2, 12, 15, 20, 28], [2, 5, 16, 18, 19], [7, 9, 10, 21, 32], [4, 7, 13, 29, 30], [6, 15, 17, 20, 29], [9, 13, 14, 21, 31], [0, 15, 18, 22, 33], [1, 6, 12, 25, 26], [9, 11, 16, 25, 33], [0, 3, 4, 19, 27], [0, 1, 3, 13, 24], [4, 8, 10, 28, 30]]
abbrev G_E5_34 : SimpleGraph (Fin 34) := ofLists 34 A_E5_34 (by decide +kernel) (by decide +kernel)
def S_E5_34 : Finset (Fin 34) := univ.filter fun v => v.val < 19
theorem chk_E5_34_0 : ∀ r < 44, 0 * 44 + r < 34 → ∀ v < 34, 0 * 44 + r ≠ v →
    3 + 2 * (Jl A_E5_34 19 (0 * 44 + r) ∩ Jl A_E5_34 19 v).card ≤ (Jl A_E5_34 19 (0 * 44 + r)).card + (Jl A_E5_34 19 v).card := by decide +kernel
theorem code_E5_34 : IsCode G_E5_34 kERR S_E5_34 :=
  code_of_lists kERR (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 44 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_E5_34_0])
theorem good_E5_34 : Good kERR 5 34 19 :=
  good_of kERR 5 G_E5_34 S_E5_34 19 8 0 (fun v => ⟨([0, 32, 22, 31, 31, 20, 20, 18, 15, 17, 14, 3, 14, 17, 0, 28, 12, 0, 28, 17, 14, 27, 28, 19, 32, 13, 17, 14, 0, 12, 9, 0, 0, 28] : List ℕ).getD v.val 0 % 34,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 3, 2, 2, 3, 3, 3, 3, 2, 2, 3, 2, 2, 1, 2, 3, 1, 2, 2, 2, 3, 2, 3, 2, 3, 2, 2, 1, 3, 3, 1, 1, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_E5_34 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `ERR:IC`, `d = 5`, `n = 36` (detectors `0, …, 19`). -/
def A_E5_36 : List (List ℕ) := [[2, 3, 5, 25, 27], [6, 9, 21, 28, 34], [0, 8, 11, 25, 33], [0, 15, 20, 21, 30], [12, 16, 19, 24, 31], [0, 14, 22, 27, 29], [1, 10, 11, 26, 29], [9, 14, 22, 25, 30], [2, 18, 20, 22, 24], [1, 7, 15, 27, 35], [6, 13, 29, 30, 35], [2, 6, 23, 28, 31], [4, 15, 18, 26, 28], [10, 16, 17, 21, 32], [5, 7, 19, 32, 34], [3, 9, 12, 31, 32], [4, 13, 23, 27, 33], [13, 18, 24, 33, 34], [8, 12, 17, 26, 29], [4, 14, 20, 23, 35], [3, 8, 19, 21, 35], [1, 3, 13, 20, 32], [5, 7, 8, 23, 25], [11, 16, 19, 22, 33], [4, 8, 17, 33, 35], [0, 2, 7, 22, 26], [6, 12, 18, 25, 28], [0, 5, 9, 16, 34], [1, 11, 12, 26, 31], [5, 6, 10, 18, 30], [3, 7, 10, 29, 32], [4, 11, 15, 28, 34], [13, 14, 15, 21, 30], [2, 16, 17, 23, 24], [1, 14, 17, 27, 31], [9, 10, 19, 20, 24]]
abbrev G_E5_36 : SimpleGraph (Fin 36) := ofLists 36 A_E5_36 (by decide +kernel) (by decide +kernel)
def S_E5_36 : Finset (Fin 36) := univ.filter fun v => v.val < 20
theorem chk_E5_36_0 : ∀ r < 41, 0 * 41 + r < 36 → ∀ v < 36, 0 * 41 + r ≠ v →
    3 + 2 * (Jl A_E5_36 20 (0 * 41 + r) ∩ Jl A_E5_36 20 v).card ≤ (Jl A_E5_36 20 (0 * 41 + r)).card + (Jl A_E5_36 20 v).card := by decide +kernel
theorem code_E5_36 : IsCode G_E5_36 kERR S_E5_36 :=
  code_of_lists kERR (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 41 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_E5_36_0])
theorem good_E5_36 : Good kERR 5 36 20 :=
  good_of kERR 5 G_E5_36 S_E5_36 20 3 0 (fun v => ⟨([0, 21, 0, 0, 16, 0, 11, 25, 2, 27, 30, 2, 15, 21, 5, 3, 27, 33, 8, 14, 8, 3, 5, 11, 8, 0, 25, 0, 11, 5, 3, 11, 15, 2, 27, 9] : List ℕ).getD v.val 0 % 36,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 1, 1, 3, 1, 3, 2, 2, 2, 3, 2, 3, 3, 2, 2, 2, 3, 3, 3, 3, 2, 2, 3, 3, 1, 2, 1, 3, 2, 2, 3, 3, 2, 2, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_E5_36 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `ERR:IC`, `d = 5`, `n = 38` (detectors `0, …, 20`). -/
def A_E5_38 : List (List ℕ) := [[14, 18, 26, 32, 33], [16, 19, 27, 32, 34], [3, 5, 13, 21, 37], [2, 8, 27, 29, 31], [6, 14, 31, 35, 36], [2, 6, 24, 25, 30], [4, 5, 12, 26, 31], [10, 13, 15, 28, 35], [3, 11, 20, 24, 31], [12, 18, 24, 34, 37], [7, 19, 21, 22, 28], [8, 14, 22, 23, 34], [6, 9, 17, 26, 35], [2, 7, 22, 25, 32], [0, 4, 11, 30, 37], [7, 16, 20, 29, 33], [1, 15, 18, 33, 36], [12, 19, 23, 28, 30], [0, 9, 16, 21, 23], [1, 10, 17, 25, 29], [8, 15, 27, 28, 36], [2, 10, 18, 32, 37], [10, 11, 13, 30, 36], [11, 17, 18, 30, 33], [5, 8, 9, 27, 34], [5, 13, 19, 32, 35], [0, 6, 12, 33, 36], [1, 3, 20, 24, 35], [7, 10, 17, 20, 37], [3, 15, 19, 31, 34], [5, 14, 17, 22, 23], [3, 4, 6, 8, 29], [0, 1, 13, 21, 25], [0, 15, 16, 23, 26], [1, 9, 11, 24, 29], [4, 7, 12, 25, 27], [4, 16, 20, 22, 26], [2, 9, 14, 21, 28]]
abbrev G_E5_38 : SimpleGraph (Fin 38) := ofLists 38 A_E5_38 (by decide +kernel) (by decide +kernel)
def S_E5_38 : Finset (Fin 38) := univ.filter fun v => v.val < 21
theorem chk_E5_38_0 : ∀ r < 39, 0 * 39 + r < 38 → ∀ v < 38, 0 * 39 + r ≠ v →
    3 + 2 * (Jl A_E5_38 21 (0 * 39 + r) ∩ Jl A_E5_38 21 v).card ≤ (Jl A_E5_38 21 (0 * 39 + r)).card + (Jl A_E5_38 21 v).card := by decide +kernel
theorem code_E5_38 : IsCode G_E5_38 kERR S_E5_38 :=
  code_of_lists kERR (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 39 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_E5_38_0])
theorem good_E5_38 : Good kERR 5 38 21 :=
  good_of kERR 5 G_E5_38 S_E5_38 21 2 0 (fun v => ⟨([0, 32, 37, 31, 14, 30, 26, 13, 11, 18, 21, 14, 26, 32, 0, 33, 18, 30, 0, 1, 36, 18, 11, 18, 9, 32, 0, 1, 37, 15, 14, 4, 0, 0, 11, 4, 26, 14] : List ℕ).getD v.val 0 % 38,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 3, 4, 2, 3, 2, 3, 3, 2, 3, 2, 2, 2, 1, 2, 2, 3, 1, 3, 3, 2, 3, 2, 3, 2, 1, 3, 3, 3, 2, 3, 1, 1, 3, 3, 2, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_E5_38 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `ERR:IC`, `d = 5`, `n = 40` (detectors `0, …, 21`). -/
def A_E5_40 : List (List ℕ) := [[4, 15, 19, 23, 30], [16, 21, 29, 32, 35], [3, 9, 19, 32, 37], [2, 7, 23, 31, 34], [0, 7, 25, 31, 36], [8, 10, 22, 36, 38], [15, 17, 23, 24, 37], [3, 4, 20, 27, 28], [5, 9, 18, 28, 34], [2, 8, 26, 29, 38], [5, 12, 14, 24, 29], [12, 16, 20, 32, 39], [10, 11, 22, 27, 33], [15, 16, 33, 34, 39], [10, 17, 23, 27, 35], [0, 6, 13, 28, 31], [1, 11, 13, 26, 37], [6, 14, 21, 38, 39], [8, 21, 30, 33, 35], [0, 2, 25, 26, 36], [7, 11, 22, 25, 30], [1, 17, 18, 24, 25], [5, 12, 20, 25, 32], [0, 3, 6, 14, 26], [6, 10, 21, 27, 30], [4, 19, 20, 21, 22], [9, 16, 19, 23, 33], [7, 12, 14, 24, 38], [7, 8, 15, 32, 36], [1, 9, 10, 33, 36], [0, 18, 20, 24, 35], [3, 4, 15, 38, 39], [1, 2, 11, 22, 28], [12, 13, 18, 26, 29], [3, 8, 13, 35, 37], [1, 14, 18, 30, 34], [4, 5, 19, 28, 29], [2, 6, 16, 34, 39], [5, 9, 17, 27, 31], [11, 13, 17, 31, 37]]
abbrev G_E5_40 : SimpleGraph (Fin 40) := ofLists 40 A_E5_40 (by decide +kernel) (by decide +kernel)
def S_E5_40 : Finset (Fin 40) := univ.filter fun v => v.val < 22
theorem chk_E5_40_0 : ∀ r < 37, 0 * 37 + r < 40 → ∀ v < 40, 0 * 37 + r ≠ v →
    3 + 2 * (Jl A_E5_40 22 (0 * 37 + r) ∩ Jl A_E5_40 22 v).card ≤ (Jl A_E5_40 22 (0 * 37 + r)).card + (Jl A_E5_40 22 v).card := by decide +kernel
theorem chk_E5_40_1 : ∀ r < 37, 1 * 37 + r < 40 → ∀ v < 40, 1 * 37 + r ≠ v →
    3 + 2 * (Jl A_E5_40 22 (1 * 37 + r) ∩ Jl A_E5_40 22 v).card ≤ (Jl A_E5_40 22 (1 * 37 + r)).card + (Jl A_E5_40 22 v).card := by decide +kernel
theorem code_E5_40 : IsCode G_E5_40 kERR S_E5_40 :=
  code_of_lists kERR (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 37 2 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_E5_40_0, chk_E5_40_1])
theorem good_E5_40 : Good kERR 5 40 22 :=
  good_of kERR 5 G_E5_40 S_E5_40 22 5 0 (fun v => ⟨([0, 35, 19, 23, 0, 36, 15, 4, 28, 2, 14, 20, 27, 15, 23, 0, 13, 6, 30, 0, 30, 25, 25, 0, 30, 4, 19, 7, 15, 36, 0, 4, 28, 13, 13, 30, 4, 6, 31, 31] : List ℕ).getD v.val 0 % 40,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 3, 2, 2, 1, 3, 2, 2, 3, 3, 3, 3, 4, 2, 2, 1, 3, 3, 2, 1, 2, 3, 3, 1, 2, 2, 2, 3, 2, 3, 1, 2, 3, 3, 3, 2, 2, 3, 3, 3] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_E5_40 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `ERR:IC`, `d = 5`, `n = 42` (detectors `0, …, 22`). -/
def A_E5_42 : List (List ℕ) := [[7, 12, 19, 25, 28], [12, 20, 21, 26, 34], [11, 20, 28, 31, 33], [11, 14, 25, 33, 34], [15, 16, 22, 32, 37], [8, 15, 19, 27, 39], [18, 20, 27, 30, 41], [0, 10, 29, 36, 37], [5, 9, 16, 27, 36], [8, 21, 23, 31, 32], [7, 13, 17, 26, 32], [2, 3, 13, 36, 39], [0, 1, 29, 39, 41], [10, 11, 29, 30, 38], [3, 15, 17, 23, 40], [4, 5, 14, 26, 38], [4, 8, 23, 33, 35], [10, 14, 24, 28, 35], [6, 21, 22, 35, 40], [0, 5, 24, 34, 37], [1, 2, 6, 24, 38], [1, 9, 18, 30, 40], [4, 18, 25, 31, 41], [9, 14, 16, 26, 34], [17, 19, 20, 27, 29], [0, 3, 22, 35, 37], [1, 10, 15, 23, 28], [5, 6, 8, 24, 33], [0, 2, 17, 26, 41], [7, 12, 13, 24, 41], [6, 13, 21, 33, 35], [2, 9, 22, 39, 40], [4, 9, 10, 36, 37], [2, 3, 16, 27, 30], [1, 3, 19, 23, 39], [16, 17, 18, 25, 30], [7, 8, 11, 32, 38], [4, 7, 19, 25, 32], [13, 15, 20, 36, 40], [5, 11, 12, 31, 34], [14, 18, 21, 31, 38], [6, 12, 22, 28, 29]]
abbrev G_E5_42 : SimpleGraph (Fin 42) := ofLists 42 A_E5_42 (by decide +kernel) (by decide +kernel)
def S_E5_42 : Finset (Fin 42) := univ.filter fun v => v.val < 23
theorem chk_E5_42_0 : ∀ r < 35, 0 * 35 + r < 42 → ∀ v < 42, 0 * 35 + r ≠ v →
    3 + 2 * (Jl A_E5_42 23 (0 * 35 + r) ∩ Jl A_E5_42 23 v).card ≤ (Jl A_E5_42 23 (0 * 35 + r)).card + (Jl A_E5_42 23 v).card := by decide +kernel
theorem chk_E5_42_1 : ∀ r < 35, 1 * 35 + r < 42 → ∀ v < 42, 1 * 35 + r ≠ v →
    3 + 2 * (Jl A_E5_42 23 (1 * 35 + r) ∩ Jl A_E5_42 23 v).card ≤ (Jl A_E5_42 23 (1 * 35 + r)).card + (Jl A_E5_42 23 v).card := by decide +kernel
theorem code_E5_42 : IsCode G_E5_42 kERR S_E5_42 :=
  code_of_lists kERR (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 35 2 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_E5_42_0, chk_E5_42_1])
theorem good_E5_42 : Good kERR 5 42 23 :=
  good_of kERR 5 G_E5_42 S_E5_42 23 9 0 (fun v => ⟨([0, 12, 28, 25, 37, 19, 41, 0, 36, 32, 7, 36, 0, 10, 3, 5, 35, 28, 22, 0, 1, 1, 25, 34, 19, 0, 28, 5, 0, 7, 35, 39, 10, 3, 19, 25, 7, 7, 36, 12, 38, 12] : List ℕ).getD v.val 0 % 42,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 2, 2, 3, 2, 3, 1, 3, 4, 2, 3, 1, 3, 3, 3, 3, 2, 3, 1, 3, 3, 2, 3, 2, 1, 2, 3, 1, 2, 3, 3, 3, 3, 2, 2, 2, 2, 3, 2, 4, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_E5_42 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- `ERR:IC`, `d = 5`, `n = 12` (detectors `0, …, 6`). -/
def A_E5_12 : List (List ℕ) := [[3, 5, 6, 8, 9], [2, 5, 6, 7, 9], [1, 4, 8, 9, 10], [0, 4, 7, 9, 10], [2, 3, 5, 8, 11], [0, 1, 4, 7, 11], [0, 1, 8, 10, 11], [1, 3, 5, 8, 11], [0, 2, 4, 6, 7], [0, 1, 2, 3, 10], [2, 3, 6, 9, 11], [4, 5, 6, 7, 10]]
abbrev G_E5_12 : SimpleGraph (Fin 12) := ofLists 12 A_E5_12 (by decide +kernel) (by decide +kernel)
def S_E5_12 : Finset (Fin 12) := univ.filter fun v => v.val < 7
theorem chk_E5_12_0 : ∀ r < 125, 0 * 125 + r < 12 → ∀ v < 12, 0 * 125 + r ≠ v →
    3 + 2 * (Jl A_E5_12 7 (0 * 125 + r) ∩ Jl A_E5_12 7 v).card ≤ (Jl A_E5_12 7 (0 * 125 + r)).card + (Jl A_E5_12 7 v).card := by decide +kernel
theorem code_E5_12 : IsCode G_E5_12 kERR S_E5_12 :=
  code_of_lists kERR (by norm_num) (by decide +kernel)
    (forall_lt_of_chunks 125 1 (by norm_num) fun k hk => by
      interval_cases k
      exacts [chk_E5_12_0])
theorem good_E5_12 : Good kERR 5 12 7 :=
  good_of kERR 5 G_E5_12 S_E5_12 7 1 0 (fun v => ⟨([0, 5, 8, 0, 3, 0, 0, 3, 0, 0, 3, 5] : List ℕ).getD v.val 0 % 12,
    Nat.mod_lt _ (by norm_num)⟩) (fun v => ([0, 2, 2, 1, 2, 1, 1, 2, 1, 1, 2, 2] : List ℕ).getD v.val 0) (by decide +kernel)
    (by decide +kernel) code_E5_12 (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-! ### Theorem 3 of AMR-2026-058 (`d = 4, 5`) -/

/-- `F(4,n)` for RED:IC: `⌈4n/9⌉` (no exceptional `n`, since `d` is even). -/
def vR4 (n : ℕ) : ℕ := (4 * n + 8) / 9
/-- `F(4,n)` for DET:IC: `s₀ = ⌈18n/31⌉`, plus one if `31 s₀ - 18 n = 1`. -/
def vD4 (n : ℕ) : ℕ := (18 * n + 30) / 31 + if 31 * ((18 * n + 30) / 31) = 18 * n + 1 then 1 else 0
/-- `F(4,n)` for ERR:IC: `s₀ = ⌈15n/23⌉`, plus one if `23 s₀ - 15 n ∈ {1, 3}`. -/
def vE4 (n : ℕ) : ℕ := (15 * n + 22) / 23 +
  if 23 * ((15 * n + 22) / 23) = 15 * n + 1 ∨ 23 * ((15 * n + 22) / 23) = 15 * n + 3 then 1 else 0
/-- `F(5,n)` for RED:IC: `s₀ = ⌈4n/11⌉`, plus one if `11 s₀ - 4 n = 1`. -/
def vR5 (n : ℕ) : ℕ := (4 * n + 10) / 11 + if 11 * ((4 * n + 10) / 11) = 4 * n + 1 then 1 else 0
/-- `F(5,n)` for DET:IC: `s₀ = ⌈18n/37⌉`, plus one if `37 s₀ - 18 n = 1`. -/
def vD5 (n : ℕ) : ℕ := (18 * n + 36) / 37 + if 37 * ((18 * n + 36) / 37) = 18 * n + 1 then 1 else 0
/-- `F(5,n)` for ERR:IC: `s₀ = ⌈15n/28⌉`, plus one if `28 s₀ - 15 n ∈ {1, 3}`. -/
def vE5 (n : ℕ) : ℕ := (15 * n + 27) / 28 +
  if 28 * ((15 * n + 27) / 28) = 15 * n + 1 ∨ 28 * ((15 * n + 27) / 28) = 15 * n + 3 then 1 else 0

lemma r4_good : ∀ n, 11 ≤ n → Good kRED 4 n (vR4 n) := by
  intro n
  refine Nat.strong_induction_on n ?_
  intro n ih h0
  by_cases hn : n ≤ 28
  · interval_cases n
    all_goals first | omega | exact good_R4_11 | exact good_R4_12 | exact good_R4_13 | exact good_R4_14 | exact good_R4_15 | exact good_R4_16 | exact good_R4_17 | exact good_R4_18 | exact good_R4_19 | exact good_R4_20 | exact good_R4_21 | exact good_R4_22 | exact good_R4_23 | exact good_R4_24 | exact good_R4_25 | exact good_R4_26 | exact good_R4_27 | exact good_R4_28
  · have g := (ih (n - 18) (by omega) (by omega)).add good_R4_18
    have e1 : n - 18 + 18 = n := by omega
    have e2 : vR4 (n - 18) + 8 = vR4 n := by unfold vR4; omega
    rw [e1, e2] at g
    exact g

lemma d4_good : ∀ n, 11 ≤ n → Good kDET 4 n (vD4 n) := by
  intro n
  refine Nat.strong_induction_on n ?_
  intro n ih h0
  by_cases hn : n ≤ 41
  · interval_cases n
    all_goals first | omega | exact good_D4_11 | exact good_D4_12 | exact good_D4_13 | exact good_D4_14 | exact good_D4_15 | exact good_D4_16 | exact good_D4_17 | exact good_D4_18 | exact good_D4_19 | exact good_D4_20 | exact good_D4_21 | exact good_D4_22 | exact good_D4_23 | exact good_D4_24 | exact good_D4_25 | exact good_D4_26 | exact good_D4_27 | exact good_D4_28 | exact good_D4_29 | exact good_D4_30 | exact good_D4_31 | exact good_D4_32 | exact good_D4_33 | exact good_D4_34 | exact good_D4_35 | exact good_D4_36 | exact good_D4_37 | exact good_D4_38 | exact good_D4_39 | exact good_D4_40 | exact good_D4_41
  · have g := (ih (n - 31) (by omega) (by omega)).add good_D4_31
    have e1 : n - 31 + 31 = n := by omega
    have e2 : vD4 (n - 31) + 18 = vD4 n := by unfold vD4; split_ifs <;> omega
    rw [e1, e2] at g
    exact g

lemma e4_good : ∀ n, 13 ≤ n → Good kERR 4 n (vE4 n) := by
  intro n
  refine Nat.strong_induction_on n ?_
  intro n ih h0
  by_cases hn : n ≤ 35
  · interval_cases n
    all_goals first | omega | exact good_E4_13 | exact good_E4_14 | exact good_E4_15 | exact good_E4_16 | exact good_E4_17 | exact good_E4_18 | exact good_E4_19 | exact good_E4_20 | exact good_E4_21 | exact good_E4_22 | exact good_E4_23 | exact good_E4_24 | exact good_E4_25 | exact good_E4_26 | exact good_E4_27 | exact good_E4_28 | exact good_E4_29 | exact good_E4_30 | exact good_E4_31 | exact good_E4_32 | exact good_E4_33 | exact good_E4_34 | exact good_E4_35
  · have g := (ih (n - 23) (by omega) (by omega)).add good_E4_23
    have e1 : n - 23 + 23 = n := by omega
    have e2 : vE4 (n - 23) + 15 = vE4 n := by unfold vE4; split_ifs <;> omega
    rw [e1, e2] at g
    exact g

lemma r5_good : ∀ n, 14 ≤ n → n % 2 = 0 → Good kRED 5 n (vR5 n) := by
  intro n
  refine Nat.strong_induction_on n ?_
  intro n ih h0 he
  by_cases hn : n ≤ 34
  · interval_cases n
    all_goals first | omega | exact good_R5_14 | exact good_R5_16 | exact good_R5_18 | exact good_R5_20 | exact good_R5_22 | exact good_R5_24 | exact good_R5_26 | exact good_R5_28 | exact good_R5_30 | exact good_R5_32 | exact good_R5_34
  · have g := (ih (n - 22) (by omega) (by omega) (by omega)).add good_R5_22
    have e1 : n - 22 + 22 = n := by omega
    have e2 : vR5 (n - 22) + 8 = vR5 n := by unfold vR5; split_ifs <;> omega
    rw [e1, e2] at g
    exact g

lemma d5_good : ∀ n, 20 ≤ n → n % 2 = 0 → Good kDET 5 n (vD5 n) := by
  intro n
  refine Nat.strong_induction_on n ?_
  intro n ih h0 he
  by_cases hn : n ≤ 92
  · interval_cases n
    all_goals first | omega | exact good_D5_20 | exact good_D5_22 | exact good_D5_24 | exact good_D5_26 | exact good_D5_28 | exact good_D5_30 | exact good_D5_32 | exact good_D5_34 | exact good_D5_36 | exact good_D5_38 | exact good_D5_40 | exact good_D5_42 | exact good_D5_44 | exact good_D5_46 | exact good_D5_48 | exact good_D5_50 | exact good_D5_52 | exact good_D5_54 | exact good_D5_56 | exact good_D5_58 | exact good_D5_60 | exact good_D5_62 | exact good_D5_64 | exact good_D5_66 | exact good_D5_68 | exact good_D5_70 | exact good_D5_72 | exact good_D5_74 | exact good_D5_76 | exact good_D5_78 | exact good_D5_80 | exact good_D5_82 | exact good_D5_84 | exact good_D5_86 | exact good_D5_88 | exact good_D5_90 | exact good_D5_92
  · have g := (ih (n - 74) (by omega) (by omega) (by omega)).add good_D5_74
    have e1 : n - 74 + 74 = n := by omega
    have e2 : vD5 (n - 74) + 36 = vD5 n := by unfold vD5; split_ifs <;> omega
    rw [e1, e2] at g
    exact g

lemma e5_good : ∀ n, 16 ≤ n → n % 2 = 0 → Good kERR 5 n (vE5 n) := by
  intro n
  refine Nat.strong_induction_on n ?_
  intro n ih h0 he
  by_cases hn : n ≤ 42
  · interval_cases n
    all_goals first | omega | exact good_E5_16 | exact good_E5_18 | exact good_E5_20 | exact good_E5_22 | exact good_E5_24 | exact good_E5_26 | exact good_E5_28 | exact good_E5_30 | exact good_E5_32 | exact good_E5_34 | exact good_E5_36 | exact good_E5_38 | exact good_E5_40 | exact good_E5_42
  · have g := (ih (n - 28) (by omega) (by omega) (by omega)).add good_E5_28
    have e1 : n - 28 + 28 = n := by omega
    have e2 : vE5 (n - 28) + 15 = vE5 n := by unfold vE5; split_ifs <;> omega
    rw [e1, e2] at g
    exact g

lemma r4_lower {V : Type} [Fintype V] [DecidableEq V] (H : SimpleGraph V)
    [DecidableRel H.Adj] (S : Finset V) (hS : IsRED H S) (hd : ∀ v, H.degree v = 4) :
    vR4 (Fintype.card V) ≤ S.card := by
  have hd' : ∀ v, H.degree v ≤ 4 := fun v => (hd v).le
  have hb := red_bound S hS 4 hd'
  unfold vR4
  omega

lemma d4_lower {V : Type} [Fintype V] [DecidableEq V] (H : SimpleGraph V)
    [DecidableRel H.Adj] (S : Finset V) (hS : IsDET H S) (hd : ∀ v, H.degree v = 4) :
    vD4 (Fintype.card V) ≤ S.card := by
  have hd' : ∀ v, H.degree v ≤ 4 := fun v => (hd v).le
  have hb := det_bound S hS 4 hd'
  have h1 := det_slack_ne_one S hS 4 hd'
  have e : ((6 * (4 : ℕ) + 7) * S.card : ℤ) = 31 * S.card := by push_cast; ring
  rw [e] at h1
  unfold vD4
  split_ifs <;> omega

lemma e4_lower {V : Type} [Fintype V] [DecidableEq V] (H : SimpleGraph V)
    [DecidableRel H.Adj] (S : Finset V) (hS : IsERR H S) (hd : ∀ v, H.degree v = 4) :
    vE4 (Fintype.card V) ≤ S.card := by
  have hd' : ∀ v, H.degree v ≤ 4 := fun v => (hd v).le
  have hb := err_bound S hS 4 hd'
  have h1 := err_slack_ne S hS 4 hd'
  have e : ((5 * (4 : ℕ) + 3) * S.card : ℤ) = 23 * S.card := by push_cast; ring
  rw [e] at h1
  obtain ⟨h1, h3⟩ := h1
  unfold vE4
  split_ifs <;> omega

lemma r5_lower {V : Type} [Fintype V] [DecidableEq V] (H : SimpleGraph V)
    [DecidableRel H.Adj] (S : Finset V) (hS : IsRED H S) (hd : ∀ v, H.degree v = 5) :
    vR5 (Fintype.card V) ≤ S.card := by
  have hd' : ∀ v, H.degree v ≤ 5 := fun v => (hd v).le
  have hb := red_bound S hS 5 hd'
  have h1 := red_slack_ne_one hS 5 hd' ⟨2, rfl⟩
  have e : ((2 * (5 : ℕ) + 1) * S.card : ℤ) = 11 * S.card := by push_cast; ring
  rw [e] at h1
  unfold vR5
  split_ifs <;> omega

lemma d5_lower {V : Type} [Fintype V] [DecidableEq V] (H : SimpleGraph V)
    [DecidableRel H.Adj] (S : Finset V) (hS : IsDET H S) (hd : ∀ v, H.degree v = 5) :
    vD5 (Fintype.card V) ≤ S.card := by
  have hd' : ∀ v, H.degree v ≤ 5 := fun v => (hd v).le
  have hb := det_bound S hS 5 hd'
  have h1 := det_slack_ne_one S hS 5 hd'
  have e : ((6 * (5 : ℕ) + 7) * S.card : ℤ) = 37 * S.card := by push_cast; ring
  rw [e] at h1
  unfold vD5
  split_ifs <;> omega

lemma e5_lower {V : Type} [Fintype V] [DecidableEq V] (H : SimpleGraph V)
    [DecidableRel H.Adj] (S : Finset V) (hS : IsERR H S) (hd : ∀ v, H.degree v = 5) :
    vE5 (Fintype.card V) ≤ S.card := by
  have hd' : ∀ v, H.degree v ≤ 5 := fun v => (hd v).le
  have hb := err_bound S hS 5 hd'
  have h1 := err_slack_ne S hS 5 hd'
  have e : ((5 * (5 : ℕ) + 3) * S.card : ℤ) = 28 * S.card := by push_cast; ring
  rw [e] at h1
  obtain ⟨h1, h3⟩ := h1
  unfold vE5
  split_ifs <;> omega

/-- **Theorem 3 of AMR-2026-058.** For `d = 4` and `d = 5`, the minimum size of a code over all
`d`-regular graphs with `n` vertices is `F(d,n)` for the following `n` (even `n` if `d = 5`), and
it is attained by a connected graph. -/
theorem amr058_theorem3 :
    (∀ n, 11 ≤ n → MinIs kRED 4 n (vR4 n)) ∧
    (∀ n, 11 ≤ n → MinIs kDET 4 n (vD4 n)) ∧
    (∀ n, 13 ≤ n ∨ n = 10 ∨ n = 11 → MinIs kERR 4 n (vE4 n)) ∧
    (∀ n, 14 ≤ n → n % 2 = 0 → MinIs kRED 5 n (vR5 n)) ∧
    (∀ n, 20 ≤ n → n % 2 = 0 → MinIs kDET 5 n (vD5 n)) ∧
    (∀ n, 16 ≤ n ∨ n = 12 → n % 2 = 0 → MinIs kERR 5 n (vE5 n)) := by
  refine ⟨fun n h => ⟨(r4_good n h).connected, ?_⟩, fun n h => ⟨(d4_good n h).connected, ?_⟩,
    fun n h => ⟨?_, ?_⟩, fun n h he => ⟨(r5_good n h he).connected, ?_⟩,
    fun n h he => ⟨(d5_good n h he).connected, ?_⟩, fun n h he => ⟨?_, ?_⟩⟩
  · intro W _ _ H _ S hn hd hS; rw [← hn]; exact r4_lower H S (isRED_iff.mpr hS) hd
  · intro W _ _ H _ S hn hd hS; rw [← hn]; exact d4_lower H S (isDET_iff.mpr hS) hd
  · rcases h with h | rfl | rfl
    · exact (e4_good n h).connected
    · exact good_E4_10.connected
    · exact good_E4_11.connected
  · intro W _ _ H _ S hn hd hS; rw [← hn]; exact e4_lower H S (isERR_iff.mpr hS) hd
  · intro W _ _ H _ S hn hd hS; rw [← hn]; exact r5_lower H S (isRED_iff.mpr hS) hd
  · intro W _ _ H _ S hn hd hS; rw [← hn]; exact d5_lower H S (isDET_iff.mpr hS) hd
  · rcases h with h | rfl
    · exact (e5_good n h he).connected
    · exact good_E5_12.connected
  · intro W _ _ H _ S hn hd hS; rw [← hn]; exact e5_lower H S (isERR_iff.mpr hS) hd


/-! ### Cubic graphs with 6 vertices -/

instance decIsRED {W : Type*} [Fintype W] [DecidableEq W] (H : SimpleGraph W) [DecidableRel H.Adj]
    (S : Finset W) : Decidable (IsRED H S) :=
  inferInstanceAs (Decidable ((∀ v, 2 ≤ (I H S v).card) ∧
    ∀ u v, u ≠ v → 2 ≤ (symmDiff (I H S u) (I H S v)).card))
instance decIsDET {W : Type*} [Fintype W] [DecidableEq W] (H : SimpleGraph W) [DecidableRel H.Adj]
    (S : Finset W) : Decidable (IsDET H S) :=
  inferInstanceAs (Decidable ((∀ v, 2 ≤ (I H S v).card) ∧
    ∀ u v, u ≠ v → 2 ≤ (I H S u \ I H S v).card ∨ 2 ≤ (I H S v \ I H S u).card))
instance decIsERR {W : Type*} [Fintype W] [DecidableEq W] (H : SimpleGraph W) [DecidableRel H.Adj]
    (S : Finset W) : Decidable (IsERR H S) :=
  inferInstanceAs (Decidable ((∀ v, 3 ≤ (I H S v).card) ∧
    ∀ u v, u ≠ v → 3 ≤ (symmDiff (I H S u) (I H S v)).card))

/-- Bit `k` of `m`. -/
def bitAt (m k : ℕ) : Prop := m / 2 ^ k % 2 = 1

instance (m k : ℕ) : Decidable (bitAt m k) := inferInstanceAs (Decidable (m / 2 ^ k % 2 = 1))

/-- The index of the pair `{a, b}` (`a ≠ b`) among the 15 pairs of `Fin 6`. -/
def pidx (a b : ℕ) : ℕ :=
  if a < b then a * (11 - a) / 2 + (b - a - 1) else b * (11 - b) / 2 + (a - b - 1)

/-- The graph on `Fin 6` whose edges are the bits of `m`. -/
def ofMask (m : ℕ) : SimpleGraph (Fin 6) where
  Adj a b := a ≠ b ∧ bitAt m (pidx a.val b.val)
  symm := ⟨fun a b h => ⟨h.1.symm, by
    have : pidx b.val a.val = pidx a.val b.val := by
      unfold pidx; split_ifs <;> omega
    rw [this]; exact h.2⟩⟩
  loopless := ⟨fun _ h => h.1 rfl⟩

instance (m : ℕ) : DecidableRel (ofMask m).Adj := fun a b =>
  inferInstanceAs (Decidable (a ≠ b ∧ bitAt m (pidx a.val b.val)))

/-- The property checked for the graph `ofMask m`. -/
def Q6 (m : ℕ) : Prop :=
  (∀ v, (ofMask m).degree v = 3) → ∀ S : Finset (Fin 6),
    ¬ IsDET (ofMask m) S ∧ ¬ IsERR (ofMask m) S ∧ (IsRED (ofMask m) S → 6 ≤ S.card)

instance (m : ℕ) : Decidable (Q6 m) := inferInstanceAs (Decidable ((∀ v, (ofMask m).degree v = 3) →
  ∀ S : Finset (Fin 6), ¬ IsDET (ofMask m) S ∧ ¬ IsERR (ofMask m) S ∧ (IsRED (ofMask m) S → 6 ≤ S.card)))


theorem enum6_0 : ∀ r < 256, 0 * 256 + r < 32768 → Q6 (0 * 256 + r) := by decide +kernel
theorem enum6_1 : ∀ r < 256, 1 * 256 + r < 32768 → Q6 (1 * 256 + r) := by decide +kernel
theorem enum6_2 : ∀ r < 256, 2 * 256 + r < 32768 → Q6 (2 * 256 + r) := by decide +kernel
theorem enum6_3 : ∀ r < 256, 3 * 256 + r < 32768 → Q6 (3 * 256 + r) := by decide +kernel
theorem enum6_4 : ∀ r < 256, 4 * 256 + r < 32768 → Q6 (4 * 256 + r) := by decide +kernel
theorem enum6_5 : ∀ r < 256, 5 * 256 + r < 32768 → Q6 (5 * 256 + r) := by decide +kernel
theorem enum6_6 : ∀ r < 256, 6 * 256 + r < 32768 → Q6 (6 * 256 + r) := by decide +kernel
theorem enum6_7 : ∀ r < 256, 7 * 256 + r < 32768 → Q6 (7 * 256 + r) := by decide +kernel
theorem enum6_8 : ∀ r < 256, 8 * 256 + r < 32768 → Q6 (8 * 256 + r) := by decide +kernel
theorem enum6_9 : ∀ r < 256, 9 * 256 + r < 32768 → Q6 (9 * 256 + r) := by decide +kernel
theorem enum6_10 : ∀ r < 256, 10 * 256 + r < 32768 → Q6 (10 * 256 + r) := by decide +kernel
theorem enum6_11 : ∀ r < 256, 11 * 256 + r < 32768 → Q6 (11 * 256 + r) := by decide +kernel
theorem enum6_12 : ∀ r < 256, 12 * 256 + r < 32768 → Q6 (12 * 256 + r) := by decide +kernel
theorem enum6_13 : ∀ r < 256, 13 * 256 + r < 32768 → Q6 (13 * 256 + r) := by decide +kernel
theorem enum6_14 : ∀ r < 256, 14 * 256 + r < 32768 → Q6 (14 * 256 + r) := by decide +kernel
theorem enum6_15 : ∀ r < 256, 15 * 256 + r < 32768 → Q6 (15 * 256 + r) := by decide +kernel
theorem enum6_16 : ∀ r < 256, 16 * 256 + r < 32768 → Q6 (16 * 256 + r) := by decide +kernel
theorem enum6_17 : ∀ r < 256, 17 * 256 + r < 32768 → Q6 (17 * 256 + r) := by decide +kernel
theorem enum6_18 : ∀ r < 256, 18 * 256 + r < 32768 → Q6 (18 * 256 + r) := by decide +kernel
theorem enum6_19 : ∀ r < 256, 19 * 256 + r < 32768 → Q6 (19 * 256 + r) := by decide +kernel
theorem enum6_20 : ∀ r < 256, 20 * 256 + r < 32768 → Q6 (20 * 256 + r) := by decide +kernel
theorem enum6_21 : ∀ r < 256, 21 * 256 + r < 32768 → Q6 (21 * 256 + r) := by decide +kernel
theorem enum6_22 : ∀ r < 256, 22 * 256 + r < 32768 → Q6 (22 * 256 + r) := by decide +kernel
theorem enum6_23 : ∀ r < 256, 23 * 256 + r < 32768 → Q6 (23 * 256 + r) := by decide +kernel
theorem enum6_24 : ∀ r < 256, 24 * 256 + r < 32768 → Q6 (24 * 256 + r) := by decide +kernel
theorem enum6_25 : ∀ r < 256, 25 * 256 + r < 32768 → Q6 (25 * 256 + r) := by decide +kernel
theorem enum6_26 : ∀ r < 256, 26 * 256 + r < 32768 → Q6 (26 * 256 + r) := by decide +kernel
theorem enum6_27 : ∀ r < 256, 27 * 256 + r < 32768 → Q6 (27 * 256 + r) := by decide +kernel
theorem enum6_28 : ∀ r < 256, 28 * 256 + r < 32768 → Q6 (28 * 256 + r) := by decide +kernel
theorem enum6_29 : ∀ r < 256, 29 * 256 + r < 32768 → Q6 (29 * 256 + r) := by decide +kernel
theorem enum6_30 : ∀ r < 256, 30 * 256 + r < 32768 → Q6 (30 * 256 + r) := by decide +kernel
theorem enum6_31 : ∀ r < 256, 31 * 256 + r < 32768 → Q6 (31 * 256 + r) := by decide +kernel
theorem enum6_32 : ∀ r < 256, 32 * 256 + r < 32768 → Q6 (32 * 256 + r) := by decide +kernel
theorem enum6_33 : ∀ r < 256, 33 * 256 + r < 32768 → Q6 (33 * 256 + r) := by decide +kernel
theorem enum6_34 : ∀ r < 256, 34 * 256 + r < 32768 → Q6 (34 * 256 + r) := by decide +kernel
theorem enum6_35 : ∀ r < 256, 35 * 256 + r < 32768 → Q6 (35 * 256 + r) := by decide +kernel
theorem enum6_36 : ∀ r < 256, 36 * 256 + r < 32768 → Q6 (36 * 256 + r) := by decide +kernel
theorem enum6_37 : ∀ r < 256, 37 * 256 + r < 32768 → Q6 (37 * 256 + r) := by decide +kernel
theorem enum6_38 : ∀ r < 256, 38 * 256 + r < 32768 → Q6 (38 * 256 + r) := by decide +kernel
theorem enum6_39 : ∀ r < 256, 39 * 256 + r < 32768 → Q6 (39 * 256 + r) := by decide +kernel
theorem enum6_40 : ∀ r < 256, 40 * 256 + r < 32768 → Q6 (40 * 256 + r) := by decide +kernel
theorem enum6_41 : ∀ r < 256, 41 * 256 + r < 32768 → Q6 (41 * 256 + r) := by decide +kernel
theorem enum6_42 : ∀ r < 256, 42 * 256 + r < 32768 → Q6 (42 * 256 + r) := by decide +kernel
theorem enum6_43 : ∀ r < 256, 43 * 256 + r < 32768 → Q6 (43 * 256 + r) := by decide +kernel
theorem enum6_44 : ∀ r < 256, 44 * 256 + r < 32768 → Q6 (44 * 256 + r) := by decide +kernel
theorem enum6_45 : ∀ r < 256, 45 * 256 + r < 32768 → Q6 (45 * 256 + r) := by decide +kernel
theorem enum6_46 : ∀ r < 256, 46 * 256 + r < 32768 → Q6 (46 * 256 + r) := by decide +kernel
theorem enum6_47 : ∀ r < 256, 47 * 256 + r < 32768 → Q6 (47 * 256 + r) := by decide +kernel
theorem enum6_48 : ∀ r < 256, 48 * 256 + r < 32768 → Q6 (48 * 256 + r) := by decide +kernel
theorem enum6_49 : ∀ r < 256, 49 * 256 + r < 32768 → Q6 (49 * 256 + r) := by decide +kernel
theorem enum6_50 : ∀ r < 256, 50 * 256 + r < 32768 → Q6 (50 * 256 + r) := by decide +kernel
theorem enum6_51 : ∀ r < 256, 51 * 256 + r < 32768 → Q6 (51 * 256 + r) := by decide +kernel
theorem enum6_52 : ∀ r < 256, 52 * 256 + r < 32768 → Q6 (52 * 256 + r) := by decide +kernel
theorem enum6_53 : ∀ r < 256, 53 * 256 + r < 32768 → Q6 (53 * 256 + r) := by decide +kernel
theorem enum6_54 : ∀ r < 256, 54 * 256 + r < 32768 → Q6 (54 * 256 + r) := by decide +kernel
theorem enum6_55 : ∀ r < 256, 55 * 256 + r < 32768 → Q6 (55 * 256 + r) := by decide +kernel
theorem enum6_56 : ∀ r < 256, 56 * 256 + r < 32768 → Q6 (56 * 256 + r) := by decide +kernel
theorem enum6_57 : ∀ r < 256, 57 * 256 + r < 32768 → Q6 (57 * 256 + r) := by decide +kernel
theorem enum6_58 : ∀ r < 256, 58 * 256 + r < 32768 → Q6 (58 * 256 + r) := by decide +kernel
theorem enum6_59 : ∀ r < 256, 59 * 256 + r < 32768 → Q6 (59 * 256 + r) := by decide +kernel
theorem enum6_60 : ∀ r < 256, 60 * 256 + r < 32768 → Q6 (60 * 256 + r) := by decide +kernel
theorem enum6_61 : ∀ r < 256, 61 * 256 + r < 32768 → Q6 (61 * 256 + r) := by decide +kernel
theorem enum6_62 : ∀ r < 256, 62 * 256 + r < 32768 → Q6 (62 * 256 + r) := by decide +kernel
theorem enum6_63 : ∀ r < 256, 63 * 256 + r < 32768 → Q6 (63 * 256 + r) := by decide +kernel
theorem enum6_64 : ∀ r < 256, 64 * 256 + r < 32768 → Q6 (64 * 256 + r) := by decide +kernel
theorem enum6_65 : ∀ r < 256, 65 * 256 + r < 32768 → Q6 (65 * 256 + r) := by decide +kernel
theorem enum6_66 : ∀ r < 256, 66 * 256 + r < 32768 → Q6 (66 * 256 + r) := by decide +kernel
theorem enum6_67 : ∀ r < 256, 67 * 256 + r < 32768 → Q6 (67 * 256 + r) := by decide +kernel
theorem enum6_68 : ∀ r < 256, 68 * 256 + r < 32768 → Q6 (68 * 256 + r) := by decide +kernel
theorem enum6_69 : ∀ r < 256, 69 * 256 + r < 32768 → Q6 (69 * 256 + r) := by decide +kernel
theorem enum6_70 : ∀ r < 256, 70 * 256 + r < 32768 → Q6 (70 * 256 + r) := by decide +kernel
theorem enum6_71 : ∀ r < 256, 71 * 256 + r < 32768 → Q6 (71 * 256 + r) := by decide +kernel
theorem enum6_72 : ∀ r < 256, 72 * 256 + r < 32768 → Q6 (72 * 256 + r) := by decide +kernel
theorem enum6_73 : ∀ r < 256, 73 * 256 + r < 32768 → Q6 (73 * 256 + r) := by decide +kernel
theorem enum6_74 : ∀ r < 256, 74 * 256 + r < 32768 → Q6 (74 * 256 + r) := by decide +kernel
theorem enum6_75 : ∀ r < 256, 75 * 256 + r < 32768 → Q6 (75 * 256 + r) := by decide +kernel
theorem enum6_76 : ∀ r < 256, 76 * 256 + r < 32768 → Q6 (76 * 256 + r) := by decide +kernel
theorem enum6_77 : ∀ r < 256, 77 * 256 + r < 32768 → Q6 (77 * 256 + r) := by decide +kernel
theorem enum6_78 : ∀ r < 256, 78 * 256 + r < 32768 → Q6 (78 * 256 + r) := by decide +kernel
theorem enum6_79 : ∀ r < 256, 79 * 256 + r < 32768 → Q6 (79 * 256 + r) := by decide +kernel
theorem enum6_80 : ∀ r < 256, 80 * 256 + r < 32768 → Q6 (80 * 256 + r) := by decide +kernel
theorem enum6_81 : ∀ r < 256, 81 * 256 + r < 32768 → Q6 (81 * 256 + r) := by decide +kernel
theorem enum6_82 : ∀ r < 256, 82 * 256 + r < 32768 → Q6 (82 * 256 + r) := by decide +kernel
theorem enum6_83 : ∀ r < 256, 83 * 256 + r < 32768 → Q6 (83 * 256 + r) := by decide +kernel
theorem enum6_84 : ∀ r < 256, 84 * 256 + r < 32768 → Q6 (84 * 256 + r) := by decide +kernel
theorem enum6_85 : ∀ r < 256, 85 * 256 + r < 32768 → Q6 (85 * 256 + r) := by decide +kernel
theorem enum6_86 : ∀ r < 256, 86 * 256 + r < 32768 → Q6 (86 * 256 + r) := by decide +kernel
theorem enum6_87 : ∀ r < 256, 87 * 256 + r < 32768 → Q6 (87 * 256 + r) := by decide +kernel
theorem enum6_88 : ∀ r < 256, 88 * 256 + r < 32768 → Q6 (88 * 256 + r) := by decide +kernel
theorem enum6_89 : ∀ r < 256, 89 * 256 + r < 32768 → Q6 (89 * 256 + r) := by decide +kernel
theorem enum6_90 : ∀ r < 256, 90 * 256 + r < 32768 → Q6 (90 * 256 + r) := by decide +kernel
theorem enum6_91 : ∀ r < 256, 91 * 256 + r < 32768 → Q6 (91 * 256 + r) := by decide +kernel
theorem enum6_92 : ∀ r < 256, 92 * 256 + r < 32768 → Q6 (92 * 256 + r) := by decide +kernel
theorem enum6_93 : ∀ r < 256, 93 * 256 + r < 32768 → Q6 (93 * 256 + r) := by decide +kernel
theorem enum6_94 : ∀ r < 256, 94 * 256 + r < 32768 → Q6 (94 * 256 + r) := by decide +kernel
theorem enum6_95 : ∀ r < 256, 95 * 256 + r < 32768 → Q6 (95 * 256 + r) := by decide +kernel
theorem enum6_96 : ∀ r < 256, 96 * 256 + r < 32768 → Q6 (96 * 256 + r) := by decide +kernel
theorem enum6_97 : ∀ r < 256, 97 * 256 + r < 32768 → Q6 (97 * 256 + r) := by decide +kernel
theorem enum6_98 : ∀ r < 256, 98 * 256 + r < 32768 → Q6 (98 * 256 + r) := by decide +kernel
theorem enum6_99 : ∀ r < 256, 99 * 256 + r < 32768 → Q6 (99 * 256 + r) := by decide +kernel
theorem enum6_100 : ∀ r < 256, 100 * 256 + r < 32768 → Q6 (100 * 256 + r) := by decide +kernel
theorem enum6_101 : ∀ r < 256, 101 * 256 + r < 32768 → Q6 (101 * 256 + r) := by decide +kernel
theorem enum6_102 : ∀ r < 256, 102 * 256 + r < 32768 → Q6 (102 * 256 + r) := by decide +kernel
theorem enum6_103 : ∀ r < 256, 103 * 256 + r < 32768 → Q6 (103 * 256 + r) := by decide +kernel
theorem enum6_104 : ∀ r < 256, 104 * 256 + r < 32768 → Q6 (104 * 256 + r) := by decide +kernel
theorem enum6_105 : ∀ r < 256, 105 * 256 + r < 32768 → Q6 (105 * 256 + r) := by decide +kernel
theorem enum6_106 : ∀ r < 256, 106 * 256 + r < 32768 → Q6 (106 * 256 + r) := by decide +kernel
theorem enum6_107 : ∀ r < 256, 107 * 256 + r < 32768 → Q6 (107 * 256 + r) := by decide +kernel
theorem enum6_108 : ∀ r < 256, 108 * 256 + r < 32768 → Q6 (108 * 256 + r) := by decide +kernel
theorem enum6_109 : ∀ r < 256, 109 * 256 + r < 32768 → Q6 (109 * 256 + r) := by decide +kernel
theorem enum6_110 : ∀ r < 256, 110 * 256 + r < 32768 → Q6 (110 * 256 + r) := by decide +kernel
theorem enum6_111 : ∀ r < 256, 111 * 256 + r < 32768 → Q6 (111 * 256 + r) := by decide +kernel
theorem enum6_112 : ∀ r < 256, 112 * 256 + r < 32768 → Q6 (112 * 256 + r) := by decide +kernel
theorem enum6_113 : ∀ r < 256, 113 * 256 + r < 32768 → Q6 (113 * 256 + r) := by decide +kernel
theorem enum6_114 : ∀ r < 256, 114 * 256 + r < 32768 → Q6 (114 * 256 + r) := by decide +kernel
theorem enum6_115 : ∀ r < 256, 115 * 256 + r < 32768 → Q6 (115 * 256 + r) := by decide +kernel
theorem enum6_116 : ∀ r < 256, 116 * 256 + r < 32768 → Q6 (116 * 256 + r) := by decide +kernel
theorem enum6_117 : ∀ r < 256, 117 * 256 + r < 32768 → Q6 (117 * 256 + r) := by decide +kernel
theorem enum6_118 : ∀ r < 256, 118 * 256 + r < 32768 → Q6 (118 * 256 + r) := by decide +kernel
theorem enum6_119 : ∀ r < 256, 119 * 256 + r < 32768 → Q6 (119 * 256 + r) := by decide +kernel
theorem enum6_120 : ∀ r < 256, 120 * 256 + r < 32768 → Q6 (120 * 256 + r) := by decide +kernel
theorem enum6_121 : ∀ r < 256, 121 * 256 + r < 32768 → Q6 (121 * 256 + r) := by decide +kernel
theorem enum6_122 : ∀ r < 256, 122 * 256 + r < 32768 → Q6 (122 * 256 + r) := by decide +kernel
theorem enum6_123 : ∀ r < 256, 123 * 256 + r < 32768 → Q6 (123 * 256 + r) := by decide +kernel
theorem enum6_124 : ∀ r < 256, 124 * 256 + r < 32768 → Q6 (124 * 256 + r) := by decide +kernel
theorem enum6_125 : ∀ r < 256, 125 * 256 + r < 32768 → Q6 (125 * 256 + r) := by decide +kernel
theorem enum6_126 : ∀ r < 256, 126 * 256 + r < 32768 → Q6 (126 * 256 + r) := by decide +kernel
theorem enum6_127 : ∀ r < 256, 127 * 256 + r < 32768 → Q6 (127 * 256 + r) := by decide +kernel

/-! #### From a graph on six vertices to its mask -/

def maskL : List Bool → ℕ
  | [] => 0
  | b :: l => (if b then 1 else 0) + 2 * maskL l

lemma bitAt_maskL : ∀ (l : List Bool) (k : ℕ), bitAt (maskL l) k ↔ l.getD k false = true
  | [], k => by simp [bitAt, maskL]
  | b :: l, 0 => by cases b <;> simp [bitAt, maskL]
  | b :: l, k + 1 => by
    have h2 : ((if b then 1 else 0) + 2 * maskL l) / 2 = maskL l := by split_ifs <;> omega
    rw [List.getD_cons_succ, ← bitAt_maskL l k, bitAt, bitAt, maskL, pow_succ',
      ← Nat.div_div_eq_div_mul, h2]

lemma maskL_lt : ∀ l : List Bool, maskL l < 2 ^ l.length
  | [] => by simp [maskL]
  | b :: l => by
    have := maskL_lt l
    rw [maskL, List.length_cons, pow_succ]
    split_ifs <;> omega

/-- The two ends of the pair with index `k`. -/
def pa (k : ℕ) : Fin 6 :=
  ⟨([0, 0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 3, 3, 4] : List ℕ).getD k 0 % 6, Nat.mod_lt _ (by norm_num)⟩
def pb (k : ℕ) : Fin 6 :=
  ⟨([1, 2, 3, 4, 5, 2, 3, 4, 5, 3, 4, 5, 4, 5, 5] : List ℕ).getD k 0 % 6, Nat.mod_lt _ (by norm_num)⟩

lemma ptab : ∀ a b : Fin 6, a ≠ b → pidx a.val b.val < 15 ∧
    ((pa (pidx a.val b.val) = a ∧ pb (pidx a.val b.val) = b) ∨
      (pa (pidx a.val b.val) = b ∧ pb (pidx a.val b.val) = a)) := by decide

lemma getD_map_range {f : ℕ → Bool} {n k : ℕ} (hk : k < n) :
    ((List.range n).map f).getD k false = f k := by
  simp [List.getD_eq_getElem?_getD, hk]

/-- The mask of a symmetric relation on `Fin 6`. -/
def maskR (r : Fin 6 → Fin 6 → Prop) [DecidableRel r] : ℕ :=
  maskL ((List.range 15).map fun k => decide (r (pa k) (pb k)))

lemma maskR_lt (r : Fin 6 → Fin 6 → Prop) [DecidableRel r] : maskR r < 32768 := by
  have := maskL_lt ((List.range 15).map fun k => decide (r (pa k) (pb k)))
  rw [List.length_map, List.length_range] at this
  exact this

lemma adj_maskR (r : Fin 6 → Fin 6 → Prop) [DecidableRel r] (hsymm : ∀ a b, r a b → r b a)
    (hirr : ∀ a, ¬ r a a) (a b : Fin 6) : (ofMask (maskR r)).Adj a b ↔ r a b := by
  show a ≠ b ∧ bitAt _ _ ↔ _
  constructor
  · rintro ⟨hne, hb⟩
    rw [maskR, bitAt_maskL] at hb
    obtain ⟨hlt, h | h⟩ := ptab a b hne
    · rw [getD_map_range hlt, h.1, h.2] at hb; exact of_decide_eq_true hb
    · rw [getD_map_range hlt, h.1, h.2] at hb; exact hsymm _ _ (of_decide_eq_true hb)
  · intro hr
    have hne : a ≠ b := fun h => hirr a (h ▸ hr)
    refine ⟨hne, ?_⟩
    rw [maskR, bitAt_maskL]
    obtain ⟨hlt, h | h⟩ := ptab a b hne
    · rw [getD_map_range hlt, h.1, h.2]; exact decide_eq_true hr
    · rw [getD_map_range hlt, h.1, h.2]; exact decide_eq_true (hsymm _ _ hr)

/-! #### Codes are preserved by isomorphisms -/

section Transfer

variable {W W' : Type*} [Fintype W] [DecidableEq W] [Fintype W'] [DecidableEq W']
  {H : SimpleGraph W} [DecidableRel H.Adj] {H' : SimpleGraph W'} [DecidableRel H'.Adj]

lemma N_equiv (e : W ≃ W') (he : ∀ a b, H.Adj a b ↔ H'.Adj (e a) (e b)) (v : W) :
    N H' (e v) = (N H v).map e.toEmbedding := by
  ext x
  obtain ⟨y, rfl⟩ := e.surjective x
  simp only [mem_N, Finset.mem_map_equiv, Equiv.symm_apply_apply, he, e.apply_eq_iff_eq]

lemma I_equiv (e : W ≃ W') (he : ∀ a b, H.Adj a b ↔ H'.Adj (e a) (e b)) (S : Finset W)
    (v : W) : I H' (S.map e.toEmbedding) (e v) = (I H S v).map e.toEmbedding := by
  rw [I, I, N_equiv e he, map_inter]

lemma degree_equiv (e : W ≃ W') (he : ∀ a b, H.Adj a b ↔ H'.Adj (e a) (e b)) (v : W) :
    H'.degree (e v) = H.degree v := by
  have h1 := card_N (G := H') (e v)
  have h2 := card_N (G := H) v
  rw [N_equiv e he, card_map] at h1
  omega

lemma code_equiv (κ : Kind) (e : W ≃ W') (he : ∀ a b, H.Adj a b ↔ H'.Adj (e a) (e b))
    {S : Finset W} (hS : IsCode H κ S) : IsCode H' κ (S.map e.toEmbedding) := by
  refine ⟨fun v' => ?_, fun u' v' huv => ?_⟩
  · obtain ⟨v, rfl⟩ := e.surjective v'
    rw [I_equiv e he, card_map]; exact hS.1 v
  · obtain ⟨u, rfl⟩ := e.surjective u'
    obtain ⟨v, rfl⟩ := e.surjective v'
    rw [I_equiv e he, I_equiv e he, ← map_inter, card_map, card_map, card_map]
    exact hS.2 u v fun h => huv (by rw [h])

end Transfer

/-- **Cubic graphs with 6 vertices.** No DET:IC, no ERR:IC, and every RED:IC is the whole vertex
set. Checked over all graphs on `Fin 6` (encoded by 15 bits). -/
theorem small_six {W : Type} [Fintype W] [DecidableEq W] (H : SimpleGraph W) [DecidableRel H.Adj]
    (h6 : Fintype.card W = 6) (h3 : ∀ v, H.degree v = 3) (S : Finset W) :
    ¬ IsDET H S ∧ ¬ IsERR H S ∧ (IsRED H S → 6 ≤ S.card) := by
  have hQ : ∀ m < 32768, Q6 m := forall_lt_of_chunks 256 128 (by norm_num) fun k hk => by
    interval_cases k
    exacts [enum6_0, enum6_1, enum6_2, enum6_3, enum6_4, enum6_5, enum6_6, enum6_7, enum6_8, enum6_9, enum6_10, enum6_11, enum6_12, enum6_13, enum6_14, enum6_15, enum6_16, enum6_17, enum6_18, enum6_19, enum6_20, enum6_21, enum6_22, enum6_23, enum6_24, enum6_25, enum6_26, enum6_27, enum6_28, enum6_29, enum6_30, enum6_31, enum6_32, enum6_33, enum6_34, enum6_35, enum6_36, enum6_37, enum6_38, enum6_39, enum6_40, enum6_41, enum6_42, enum6_43, enum6_44, enum6_45, enum6_46, enum6_47, enum6_48, enum6_49, enum6_50, enum6_51, enum6_52, enum6_53, enum6_54, enum6_55, enum6_56, enum6_57, enum6_58, enum6_59, enum6_60, enum6_61, enum6_62, enum6_63, enum6_64, enum6_65, enum6_66, enum6_67, enum6_68, enum6_69, enum6_70, enum6_71, enum6_72, enum6_73, enum6_74, enum6_75, enum6_76, enum6_77, enum6_78, enum6_79, enum6_80, enum6_81, enum6_82, enum6_83, enum6_84, enum6_85, enum6_86, enum6_87, enum6_88, enum6_89, enum6_90, enum6_91, enum6_92, enum6_93, enum6_94, enum6_95, enum6_96, enum6_97, enum6_98, enum6_99, enum6_100, enum6_101, enum6_102, enum6_103, enum6_104, enum6_105, enum6_106, enum6_107, enum6_108, enum6_109, enum6_110, enum6_111, enum6_112, enum6_113, enum6_114, enum6_115, enum6_116, enum6_117, enum6_118, enum6_119, enum6_120, enum6_121, enum6_122, enum6_123, enum6_124, enum6_125, enum6_126, enum6_127]
  let e := Fintype.equivFinOfCardEq h6
  let r : Fin 6 → Fin 6 → Prop := fun a b => H.Adj (e.symm a) (e.symm b)
  have he : ∀ x y, H.Adj x y ↔ (ofMask (maskR r)).Adj (e x) (e y) := by
    intro x y
    rw [adj_maskR r (fun a b h => H.adj_symm h) (fun a h => H.loopless.irrefl _ h)]
    simp only [r, Equiv.symm_apply_apply]
  have h3' : ∀ v, (ofMask (maskR r)).degree v = 3 := by
    intro v
    obtain ⟨x, rfl⟩ := e.surjective v
    rw [degree_equiv e he]; exact h3 x
  obtain ⟨hD, hE, hR⟩ := hQ _ (maskR_lt r) h3' (S.map e.toEmbedding)
  refine ⟨fun h => hD (isDET_iff.mpr (code_equiv kDET e he (isDET_iff.mp h))),
    fun h => hE (isERR_iff.mpr (code_equiv kERR e he (isERR_iff.mp h))), fun h => ?_⟩
  have := hR (isRED_iff.mpr (code_equiv kRED e he (isRED_iff.mp h)))
  rwa [card_map] at this

/-- `K₃,₃` (mask of the nine edges between `{0,1,2}` and `{3,4,5}`). -/
abbrev K33 : SimpleGraph (Fin 6) := ofMask 4060

theorem K33_cubic : ∀ v, K33.degree v = 3 := by decide +kernel
theorem K33_red : IsRED K33 univ := by decide +kernel
theorem K33_connected : K33.Connected := by
  have := reachable_of_parent K33 0 (fun v => if v.val < 3 then 3 else 0) (fun v => if v = 0 then 0 else if v.val < 3 then 2 else 1) (by decide +kernel)
  exact ⟨fun p q => (this p).trans (this q).symm⟩

/-- **Theorem 2 of AMR-2026-058, the column "Small n"** for `n = 4, 6`: for RED:IC the minimum
for `n = 6` is 6; there is no DET:IC and no ERR:IC in a cubic graph with 4 or 6 vertices,
and no RED:IC with 4 vertices. -/
theorem amr058_theorem2_small :
    MinIs kRED 3 6 6 ∧
    (∀ (W : Type) [Fintype W] [DecidableEq W] (H : SimpleGraph W) [DecidableRel H.Adj]
      (S : Finset W), (Fintype.card W = 4 ∨ Fintype.card W = 6) → (∀ w, H.degree w = 3) →
      ¬ IsDET H S ∧ ¬ IsERR H S) ∧
    (∀ (W : Type) [Fintype W] [DecidableEq W] (H : SimpleGraph W) [DecidableRel H.Adj]
      (S : Finset W), Fintype.card W = 4 → (∀ w, H.degree w = 3) → ¬ IsRED H S) := by
  refine ⟨⟨⟨Fin 6, inferInstance, inferInstance, K33, inferInstance, univ, Fintype.card_fin 6,
      K33_cubic, K33_connected, isRED_iff.mp K33_red, by simp⟩, ?_⟩, ?_, ?_⟩
  · intro W _ _ H _ S h6 h3 hS
    exact (small_six H h6 h3 S).2.2 (isRED_iff.mpr hS)
  · intro W _ _ H _ S h h3
    rcases h with h4 | h6
    · exact ⟨(no_code_four H h4 h3 S).2.1, (no_code_four H h4 h3 S).2.2⟩
    · exact ⟨(small_six H h6 h3 S).1, (small_six H h6 h3 S).2.1⟩
  · intro W _ _ H _ S h4 h3
    exact (no_code_four H h4 h3 S).1

end FTCodes

#print axioms FTCodes.red_F_odd
#print axioms FTCodes.red_F_three
#print axioms FTCodes.det_F
#print axioms FTCodes.err_F
#print axioms FTCodes.Good.add
#print axioms FTCodes.amr058_theorem2
#print axioms FTCodes.amr058_theorem2_small
#print axioms FTCodes.amr058_theorem3
