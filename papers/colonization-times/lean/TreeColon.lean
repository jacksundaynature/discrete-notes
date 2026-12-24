import Mathlib.Combinatorics.SimpleGraph.Acyclic
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.NumberTheory.Harmonic.Defs
import Mathlib.Tactic

/-!
# Colonization order bound on trees

Vertices `0, 1, …, N` of a tree are occupied in this order, each new vertex having an earlier
neighbour. `rate G k` is the total rate at which `{0, …, k-1}` occupies a new vertex, when every
occupied vertex `i` sends to a uniform neighbour at rate one. The expected waiting times add up to
at most `N * H_N`, the value attained by the star.
-/

open Finset

namespace TreeColon

variable {N : ℕ}

/-- Occupation rate out of the set `{i | i < k}`. -/
def rate (G : SimpleGraph (Fin (N + 1))) [DecidableRel G.Adj] (k : Fin (N + 1)) : ℚ :=
  ∑ i ∈ univ.filter (· < k), ((univ.filter fun j => k ≤ j ∧ G.Adj i j).card : ℚ) / G.degree i

/-- Forward neighbours. -/
def fwd (G : SimpleGraph (Fin (N + 1))) [DecidableRel G.Adj] (x : Fin (N + 1)) :
    Finset (Fin (N + 1)) := univ.filter fun j => x < j ∧ G.Adj x j

/-- Backward neighbours. -/
def bwd (G : SimpleGraph (Fin (N + 1))) [DecidableRel G.Adj] (x : Fin (N + 1)) :
    Finset (Fin (N + 1)) := univ.filter fun i => i < x ∧ G.Adj i x

lemma harmonic_mono {a b : ℕ} (h : a ≤ b) : harmonic a ≤ harmonic b := by
  induction h with
  | refl => exact le_rfl
  | step _ ih => rw [harmonic_succ]; exact ih.trans (le_add_of_nonneg_right (by positivity))

lemma succ_mul_harmonic (n : ℕ) :
    ((n + 1 : ℕ) : ℚ) * harmonic (n + 1) = ((n + 1 : ℕ) : ℚ) * harmonic n + 1 := by
  rw [harmonic_succ, mul_add, mul_inv_cancel₀ (by positivity)]

lemma merge (M c : ℕ) (hM : 1 ≤ M) :
    (M : ℚ) * harmonic M + (c + 1) * harmonic c ≤ ((M + c : ℕ) : ℚ) * harmonic (M + c) := by
  induction c with
  | zero => simp
  | succ c ih =>
    have h1 := succ_mul_harmonic (M + c)
    have h2 := succ_mul_harmonic c
    have h3 : harmonic (c + 1) ≤ harmonic (M + c) := harmonic_mono (by omega)
    rw [← add_assoc M c 1, h1]
    push_cast at *
    nlinarith

lemma merge_sum {ι : Type*} [DecidableEq ι] (s : Finset ι) (c : ι → ℕ) (M : ℕ) (hM : 1 ≤ M) :
    (M : ℚ) * harmonic M + ∑ x ∈ s, ((c x : ℚ) + 1) * harmonic (c x)
      ≤ ((M + ∑ x ∈ s, c x : ℕ) : ℚ) * harmonic (M + ∑ x ∈ s, c x) := by
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih =>
    rw [sum_insert ha, sum_insert ha]
    have := merge (M + ∑ x ∈ s, c x) (c a) (by omega)
    rw [show M + (c a + ∑ x ∈ s, c x) = M + ∑ x ∈ s, c x + c a by ring]
    linarith

lemma sum_rank (C : Finset (Fin (N + 1))) :
    ∑ k ∈ C, (((C.filter (k ≤ ·)).card : ℚ))⁻¹ = harmonic C.card := by
  induction C using Finset.induction_on_min with
  | empty => simp
  | insert a s ha ih =>
    have hn : a ∉ s := fun h => lt_irrefl _ (ha a h)
    rw [sum_insert hn, card_insert_of_notMem hn, harmonic_succ, ← ih, add_comm]
    congr 1
    · refine sum_congr rfl fun k hk => ?_
      rw [filter_insert, if_neg (not_le.2 (ha k hk))]
    · rw [filter_true_of_mem, card_insert_of_notMem hn]
      intro x hx
      rcases mem_insert.1 hx with rfl | h
      · exact le_rfl
      · exact (ha x h).le

variable (G : SimpleGraph (Fin (N + 1))) [DecidableRel G.Adj]

lemma degree_eq (x : Fin (N + 1)) : G.degree x = (bwd G x).card + (fwd G x).card := by
  rw [← card_union_of_disjoint]
  · rw [← G.card_neighborFinset_eq_degree]
    congr 1
    ext j
    simp only [SimpleGraph.mem_neighborFinset, bwd, fwd, mem_union, mem_filter, mem_univ, true_and]
    constructor
    · intro h
      rcases lt_trichotomy j x with h' | h' | h'
      · exact Or.inl ⟨h', h.symm⟩
      · exact absurd h' h.ne'
      · exact Or.inr ⟨h', h⟩
    · rintro (h | h)
      · exact h.2.symm
      · exact h.2
  · rw [disjoint_left]
    intro j h1 h2
    simp only [bwd, fwd, mem_filter, mem_univ, true_and] at h1 h2
    exact absurd h1.1 (not_lt.2 h2.1.le)

lemma sum_fwd_eq_sum_bwd : ∑ x, (fwd G x).card = ∑ x, (bwd G x).card := by
  simp only [fwd, bwd, card_filter]
  rw [sum_comm]

variable {G}

lemma sum_bwd (hT : G.IsTree) : ∑ x, (bwd G x).card = N := by
  have h1 := G.sum_degrees_eq_twice_card_edges
  have h2 := hT.card_edgeFinset
  simp only [degree_eq, sum_add_distrib, sum_fwd_eq_sum_bwd] at h1
  simp only [Fintype.card_fin] at h2
  omega

lemma bwd_card (hT : G.IsTree) (ho : ∀ k : Fin (N + 1), k ≠ 0 → ∃ i < k, G.Adj i k)
    (k : Fin (N + 1)) : (bwd G k).card = if k = 0 then 0 else 1 := by
  have hle : ∀ x ∈ (univ : Finset (Fin (N + 1))), (if x = 0 then 0 else 1) ≤ (bwd G x).card := by
    intro x _
    split_ifs with h
    · exact Nat.zero_le _
    · obtain ⟨i, hi, ha⟩ := ho x h
      exact card_pos.2 ⟨i, by simp [bwd, hi, ha]⟩
  have hs : ∑ x : Fin (N + 1), (if x = 0 then 0 else 1) = ∑ x, (bwd G x).card := by
    rw [sum_bwd hT, Fin.sum_univ_succ]
    simp [Fin.succ_ne_zero]
  exact ((sum_eq_sum_iff_of_le hle).1 hs k (mem_univ k)).symm

/-- **Tree bound.** The waiting times along any connected occupation order of a tree on `N + 1`
vertices add up to at most `N * H_N`. -/
theorem sum_inv_rate_le (hT : G.IsTree)
    (ho : ∀ k : Fin (N + 1), k ≠ 0 → ∃ i < k, G.Adj i k) :
    ∑ k ∈ univ.filter (· ≠ (0 : Fin (N + 1))), (rate G k)⁻¹ ≤ N * harmonic N := by
  classical
  choose! p hp using ho
  have ho : ∀ k : Fin (N + 1), k ≠ 0 → ∃ i < k, G.Adj i k := fun k hk => ⟨p k, hp k hk⟩
  have hb := bwd_card hT ho
  -- the forward neighbours of `x` are its children
  have hfib : ∀ x, (univ.filter (· ≠ (0 : Fin (N + 1)))).filter (fun k => p k = x) = fwd G x := by
    intro x
    ext k
    simp only [fwd, mem_filter, mem_univ, true_and]
    constructor
    · rintro ⟨hk, rfl⟩
      exact hp k hk
    · rintro ⟨hx, ha⟩
      have hk : k ≠ 0 := fun h => by subst h; exact absurd hx (Fin.not_lt_zero x)
      refine ⟨hk, ?_⟩
      have h1 : (bwd G k).card ≤ 1 := by rw [hb, if_neg hk]
      exact card_le_one.1 h1 _ (by simp [bwd, (hp k hk).1, (hp k hk).2]) _ (by simp [bwd, hx, ha])
  -- one parent bounds the rate from below
  have hrate : ∀ k ∈ univ.filter (· ≠ (0 : Fin (N + 1))),
      (rate G k)⁻¹ ≤ (G.degree (p k) : ℚ) * (((fwd G (p k)).filter (k ≤ ·)).card : ℚ)⁻¹ := by
    intro k hk
    have hk0 : k ≠ 0 := by simpa using hk
    obtain ⟨hlt, hadj⟩ := hp k hk0
    have hset : (fwd G (p k)).filter (k ≤ ·) = univ.filter fun j => k ≤ j ∧ G.Adj (p k) j := by
      ext j
      simp only [fwd, mem_filter, mem_univ, true_and]
      exact ⟨fun h => ⟨h.2, h.1.2⟩, fun h => ⟨⟨hlt.trans_le h.1, h.2⟩, h.1⟩⟩
    rw [hset]
    have hd : 0 < G.degree (p k) := (G.degree_pos_iff_exists_adj _).2 ⟨k, hadj⟩
    have hc : 0 < (univ.filter fun j => k ≤ j ∧ G.Adj (p k) j).card :=
      card_pos.2 ⟨k, by simp [hadj]⟩
    have hge : ((univ.filter fun j => k ≤ j ∧ G.Adj (p k) j).card : ℚ) / G.degree (p k)
        ≤ rate G k :=
      single_le_sum (f := fun i =>
        ((univ.filter fun j => k ≤ j ∧ G.Adj i j).card : ℚ) / G.degree i)
        (fun i _ => by positivity) (by simp [hlt])
    have hpos : (0 : ℚ) < ((univ.filter fun j => k ≤ j ∧ G.Adj (p k) j).card : ℚ)
        / G.degree (p k) := by positivity
    calc (rate G k)⁻¹ ≤ _ := inv_anti₀ hpos hge
      _ = _ := by rw [inv_div, div_eq_mul_inv]
  refine (sum_le_sum hrate).trans ?_
  rw [← sum_fiberwise (univ.filter (· ≠ (0 : Fin (N + 1)))) p]
  have hx : ∀ x : Fin (N + 1),
      ∑ k ∈ (univ.filter (· ≠ (0 : Fin (N + 1)))).filter (fun k => p k = x),
        (G.degree (p k) : ℚ) * (((fwd G (p k)).filter (k ≤ ·)).card : ℚ)⁻¹
      = (G.degree x : ℚ) * harmonic (fwd G x).card := by
    intro x
    rw [← sum_rank, mul_sum]
    refine sum_congr (hfib x) fun k hk => ?_
    rw [← hfib x] at hk
    rw [(mem_filter.1 hk).2]
  simp only [hx]
  rcases Nat.eq_zero_or_pos N with rfl | hN
  · have : ∀ x : Fin (0 + 1), (fwd G x).card = 0 := by
      intro x
      refine card_eq_zero.2 (filter_eq_empty_iff.2 fun j _ h => ?_)
      exact absurd h.1 (by omega)
    simp [this]
  have hsum : ∑ x, (fwd G x).card = N := by rw [sum_fwd_eq_sum_bwd, sum_bwd hT]
  have h0 : 1 ≤ (fwd G 0).card := by
    have h1 : (⟨1, by omega⟩ : Fin (N + 1)) ≠ 0 := by simp [Fin.ext_iff]
    obtain ⟨hl, ha⟩ := hp _ h1
    have : p ⟨1, by omega⟩ = 0 := by
      apply Fin.ext
      have := Fin.lt_def.1 hl
      simpa using this
    rw [this] at hl ha
    exact card_pos.2 ⟨_, by simp only [fwd, mem_filter, mem_univ, true_and]; exact ⟨hl, ha⟩⟩
  rw [Fin.sum_univ_succ]
  have hm := merge_sum (univ : Finset (Fin N)) (fun i => (fwd G i.succ).card) _ h0
  rw [← Fin.sum_univ_succ (fun x => (fwd G x).card), hsum] at hm
  refine le_trans (le_of_eq ?_) hm
  congr 1
  · rw [degree_eq, hb]; simp
  · refine sum_congr rfl fun i _ => ?_
    rw [degree_eq, hb, if_neg (Fin.succ_ne_zero i)]
    push_cast
    ring

/-- **The star attains the bound**, here occupied from its centre `0`. -/
theorem sum_inv_rate_star
    (hs : ∀ i j : Fin (N + 1), G.Adj i j ↔ i ≠ j ∧ (i = 0 ∨ j = 0)) :
    ∑ k ∈ univ.filter (· ≠ (0 : Fin (N + 1))), (rate G k)⁻¹ = N * harmonic N := by
  classical
  have hC : (univ.filter (· ≠ (0 : Fin (N + 1)))).card = N := by
    rw [filter_ne', card_erase_of_mem (mem_univ _), card_univ, Fintype.card_fin]; rfl
  have hd : G.degree 0 = N := by
    rw [← G.card_neighborFinset_eq_degree]
    refine Eq.trans (congrArg card ?_) hC
    ext j
    simp [hs, eq_comm]
  have hr : ∀ k ∈ univ.filter (· ≠ (0 : Fin (N + 1))), rate G k
      = (((univ.filter (· ≠ (0 : Fin (N + 1)))).filter (k ≤ ·)).card : ℚ) / N := by
    intro k hk
    have hk0 : k ≠ 0 := by simpa using hk
    have hpos : 0 < k := Fin.pos_of_ne_zero hk0
    unfold rate
    rw [sum_eq_single (0 : Fin (N + 1))]
    · rw [hd]
      congr 3
      ext j
      simp only [hs, mem_filter, mem_univ, true_and]
      constructor
      · rintro ⟨h, h1, -⟩
        exact ⟨h1.symm, h⟩
      · rintro ⟨h1, h⟩
        exact ⟨h, h1.symm, by simp⟩
    · intro i hi hi0
      have : (univ.filter fun j => k ≤ j ∧ G.Adj i j) = ∅ := by
        refine filter_eq_empty_iff.2 fun j _ h => ?_
        rcases ((hs i j).1 h.2).2 with h' | h'
        · exact hi0 h'
        · subst h'; exact absurd h.1 (not_le.2 hpos)
      simp [this]
    · intro h
      exact absurd (by simp [hpos]) h
  rw [sum_congr rfl fun k hk => by rw [hr k hk, inv_div, div_eq_mul_inv], ← mul_sum, sum_rank, hC]

end TreeColon

#print axioms TreeColon.sum_inv_rate_le
#print axioms TreeColon.sum_inv_rate_star
