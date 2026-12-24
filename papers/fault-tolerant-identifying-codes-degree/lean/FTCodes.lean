/-
Lower bounds for fault-tolerant identifying codes in terms of the maximum degree.
Formalization of Theorem 1 of AMR-2026-054
(`../paper.md`, the report in the parent folder).

Correspondence with the definitions of the report (Section 1):

* "Graphs are finite and simple": `G : SimpleGraph V` with `[Fintype V]`.
* `n = |V|`                         : `Fintype.card V`.
* maximum degree at most Δ          : hypothesis `hΔ : ∀ v, G.degree v ≤ Δ`.
* `N[v]` (closed neighbourhood)     : `N G v := insert v (G.neighborFinset v)`.
* detectors `S`, `s = |S|`          : `S : Finset V`, `S.card`.
* `N_S[v] = N[v] ∩ S`               : `I G S v := N G v ∩ S`.
* `x_v = |N_S[v]|`                  : `(I G S v).card` (as an integer: `X G S v`).
* `A △ B`                           : `symmDiff A B` (for `Finset`, `A \ B ∪ B \ A`).
* RED:IC : `x_v ≥ 2` for all `v`, and `|N_S[u] △ N_S[v]| ≥ 2` for all `u ≠ v`  : `IsRED`.
* DET:IC : `x_v ≥ 2` for all `v`, and for all `u ≠ v` at least one of
           `N_S[u] \ N_S[v]`, `N_S[v] \ N_S[u]` has at least two elements         : `IsDET`.
* ERR:IC : `x_v ≥ 3` for all `v`, and `|N_S[u] △ N_S[v]| ≥ 3` for all `u ≠ v`  : `IsERR`.

Theorem 1, with denominators cleared (natural numbers):
* `red_bound` : `4 n ≤ (2Δ+1) s`    (s ≥ 4n/(2Δ+1))
* `det_bound` : `18 n ≤ (6Δ+7) s`   (s ≥ 18n/(6Δ+7))
* `err_bound` : `15 n ≤ (5Δ+3) s`   (s ≥ 15n/(5Δ+3))

Proof: the double count (1) `∑_v x_v = ∑_{u∈S} (deg u + 1) ≤ (Δ+1) s` (`sum_X_le`),
and for each kind a lower bound for `∑_{u∈S} x_u`, proved by a local discharging
over the subgraph induced by `S` (`nb G S u` = neighbours of `u` in `S`).
For DET and ERR this is the count of Sections 2.2 and 2.3 written vertex by vertex.
For RED the report argues with components of `H`; here we use instead that a detector
with `x = 2` has no neighbour in `S` with `x ≤ 3`, which gives the same inequality
`∑_{u∈S} (x_u - 2) ≥ s/2`.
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

end FTCodes

/-! ### The definitions are not vacuous

For each kind of code, a small graph on `Fin n` and a code `S` that is a proper subset of the
vertices. The adjacency is given by a list of edges; all properties are checked by `decide`. -/

namespace FTCodes.Examples

/-- The simple graph on `Fin n` with the given list of edges. -/
def ofEdges (n : ℕ) (E : List (ℕ × ℕ)) : SimpleGraph (Fin n) :=
  SimpleGraph.fromRel fun i j => (i.val, j.val) ∈ E

instance (n : ℕ) (E : List (ℕ × ℕ)) : DecidableRel (ofEdges n E).Adj := fun i j =>
  inferInstanceAs (Decidable (i ≠ j ∧ ((i.val, j.val) ∈ E ∨ (j.val, i.val) ∈ E)))

/-- 5 vertices, a RED:IC with 4 detectors. -/
theorem red_example : IsRED (ofEdges 5 [(0, 2), (0, 4), (1, 2), (1, 4), (2, 3)]) {0, 1, 2, 3} := by
  unfold IsRED; decide

/-- 8 vertices, a DET:IC with 7 detectors. -/
theorem det_example : IsDET (ofEdges 8 [(0, 1), (0, 7), (1, 3), (1, 6), (2, 4), (2, 6), (2, 7), (3, 4),
    (3, 7), (5, 7)]) {0, 1, 3, 4, 5, 6, 7} := by
  unfold IsDET; decide

/-- 9 vertices, an ERR:IC with 8 detectors. -/
theorem err_example : IsERR (ofEdges 9 [(0, 5), (0, 7), (0, 8), (1, 2), (1, 3), (1, 4), (1, 6), (2, 5),
    (2, 7), (3, 5), (3, 8), (4, 8), (6, 7), (6, 8)]) {0, 1, 3, 4, 5, 6, 7, 8} := by
  unfold IsERR; decide

end FTCodes.Examples

#print axioms FTCodes.red_bound
#print axioms FTCodes.det_bound
#print axioms FTCodes.err_bound
#print axioms FTCodes.Examples.red_example
#print axioms FTCodes.Examples.det_example
#print axioms FTCodes.Examples.err_example

#check @FTCodes.red_bound
#check @FTCodes.det_bound
#check @FTCodes.err_bound
