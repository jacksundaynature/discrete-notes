/-
Fault-tolerant identifying codes: the codes of size F(d,n).
Theorem 1 (a), Lemma 5 and Theorem 2 of AMR-2026-058 (`../paper.md`, the report in the parent folder), together with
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

/-- `MinIs κ n v`: some connected cubic graph with `n` vertices has a code of kind `κ` with `v`
vertices, and every code of kind `κ` in a cubic graph with `n` vertices has at least `v`
vertices. -/
def MinIs (κ : Kind) (n v : ℕ) : Prop :=
  (∃ (W : Type) (_ : Fintype W) (_ : DecidableEq W) (H : SimpleGraph W) (_ : DecidableRel H.Adj)
      (S : Finset W), Fintype.card W = n ∧ (∀ w, H.degree w = 3) ∧ H.Connected ∧
      IsCode H κ S ∧ S.card = v) ∧
  ∀ (W : Type) [Fintype W] [DecidableEq W] (H : SimpleGraph W) [DecidableRel H.Adj]
    (S : Finset W), Fintype.card W = n → (∀ w, H.degree w = 3) → IsCode H κ S → v ≤ S.card

/-- **Theorem 2 of AMR-2026-058**, the main rows: for even `n`, the minimum size of a code over
all cubic graphs with `n` vertices is `vRED n` (`n ≥ 8`), `vDET n` (`n ≥ 10`) and `vERR n`
(`n ≥ 8`), attained by a connected graph. Also: no cubic graph with 4 vertices has a code. -/
theorem amr058_theorem2 :
    (∀ n, 8 ≤ n → n % 2 = 0 → MinIs kRED n (vRED n)) ∧
    (∀ n, 10 ≤ n → n % 2 = 0 → MinIs kDET n (vDET n)) ∧
    (∀ n, 8 ≤ n → n % 2 = 0 → MinIs kERR n (vERR n)) ∧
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

end FTCodes

#print axioms FTCodes.red_F_odd
#print axioms FTCodes.red_F_three
#print axioms FTCodes.det_F
#print axioms FTCodes.err_F
#print axioms FTCodes.Good.add
#print axioms FTCodes.amr058_theorem2
