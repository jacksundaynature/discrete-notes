-- Fault-tolerant identifying codes in regular graphs: a lower bound for the range of the formula, and exact values for small degrees — Theorem 1.
import Mathlib

open Classical Finset
variable {n : ℕ}
noncomputable def nb (G : SimpleGraph (Fin n)) (v : Fin n) := univ.filter (G.Adj v)

def identifying (G : SimpleGraph (Fin n)) (S : Finset (Fin n)) (err : Bool) : Prop :=
  let T := fun v => insert v (nb G v) ∩ S
  (∀ v, (if err then 3 else 2) ≤ (T v).card) ∧ ∀ u v, u ≠ v →
    if err then 3 ≤ ((T u \ T v) ∪ (T v \ T u)).card
    else 2 ≤ (T u \ T v).card ∨ 2 ≤ (T v \ T u).card

private lemma incidence (S A : Finset (Fin n)) (T : Fin n → Finset (Fin n))
    (hs : ∀ u, T u ⊆ S) :
    (∑ v ∈ S, ((A.filter fun u => v ∈ T u).card : ℤ)) =
      ∑ u ∈ A, ((T u).card : ℤ) := by
  have eq (v : Fin n) : ((A.filter fun u => v ∈ T u).card : ℤ) =
      ∑ u ∈ A, if v ∈ T u then (1 : ℤ) else 0 := (sum_boole _ _).symm
  simp_rw [eq]
  rw [sum_comm]
  refine sum_congr rfl fun u _ => ?_
  rw [sum_boole, filter_mem_eq_inter, inter_eq_right.mpr (hs u)]

private lemma pack (S A : Finset (Fin n)) (T : Fin n → Finset (Fin n))
    (hs : ∀ u, T u ⊆ S) (v : Fin n) (hv : v ∈ S) (ha : ∀ u ∈ A, v ∈ T u)
    (hi : ∀ u ∈ A, ∀ w ∈ A, u ≠ w → (T u ∩ T w).card ≤ 1) :
    (∑ u ∈ A, (((T u).card : ℤ) - 1)) ≤ (S.card : ℤ) - 1 := by
  have hdis : Set.PairwiseDisjoint (A : Set (Fin n)) (fun u => (T u).erase v) := by
    intro u hu w hw hne
    apply disjoint_left.mpr
    intro z hz hz'
    obtain ⟨hzv,hzu⟩ := mem_erase.mp hz
    exact hzv (card_le_one.mp (hi u hu w hw hne) z
      (mem_inter.mpr ⟨hzu, (mem_erase.mp hz').2⟩)
      v (mem_inter.mpr ⟨ha u hu, ha w hw⟩))
  have sub : (A.biUnion fun u => (T u).erase v) ⊆ S.erase v := by
    intro z hz
    obtain ⟨u,_,h⟩ := mem_biUnion.mp hz
    exact mem_erase.mpr ⟨(mem_erase.mp h).1, hs u (mem_erase.mp h).2⟩
  have h := card_le_card sub
  rw [card_biUnion hdis, card_erase_of_mem hv] at h
  calc
    _ = ∑ u ∈ A, (((T u).erase v).card : ℤ) := by
      refine sum_congr rfl fun u hu => ?_
      have := card_erase_add_one (ha u hu)
      omega
    _ ≤ (S.card : ℤ) - 1 := by
      rw [← Nat.cast_sum]
      have := card_pos.mpr ⟨v,hv⟩
      omega

private lemma little (T : Fin n → Finset (Fin n)) (err : Bool)
    (sep : ∀ u v, u ≠ v →
      if err then 3 ≤ ((T u \ T v) ∪ (T v \ T u)).card
      else 2 ≤ (T u \ T v).card ∨ 2 ≤ (T v \ T u).card)
    (u w : Fin n) (hne : u ≠ w) (hu : (T u).card ≤ 3) (hw : (T w).card ≤ 3) :
    (T u ∩ T w).card ≤ 1 ∧
      ((T u).card = 2 → (T w).card = 2 → (T u ∩ T w).card = 0) := by
  have a := card_sdiff_add_card_inter (T u) (T w)
  have b := card_sdiff_add_card_inter (T w) (T u)
  rw [inter_comm (T w)] at b
  have c := card_union_le (T u \ T w) (T w \ T u)
  specialize sep u w hne
  split at sep <;> omega

private lemma small_counts (S : Finset (Fin n)) (T : Fin n → Finset (Fin n))
    (hs : ∀ u, T u ⊆ S) (err : Bool)
    (hmin : ∀ u, (if err then 3 else 2) ≤ (T u).card)
    (sep : ∀ u v, u ≠ v →
      if err then 3 ≤ ((T u \ T v) ∪ (T v \ T u)).card
      else 2 ≤ (T u \ T v).card ∨ 2 ≤ (T v \ T u).card) :
    let A := univ.filter fun u => (T u).card ≤ 3
    let B := univ.filter fun u => (T u).card = 2
    (∑ u ∈ A, ((T u).card : ℤ)) ≤
        (S.card : ℤ) * (((S.card : ℤ) - (if err then 1 else 0))/2) ∧
      2 * (B.card : ℤ) ≤ S.card := by
  intro A B
  have localBound (v : Fin n) (hv : v ∈ S) :
      ((A.filter fun u => v ∈ T u).card : ℤ) ≤
        ((S.card : ℤ) - (if err then 1 else 0))/2 ∧
      ((B.filter fun u => v ∈ T u).card : ℤ) ≤ 1 := by
    let U := A.filter fun u => v ∈ T u
    let V := B.filter fun u => v ∈ T u
    have memU (u) (hu : u ∈ U) : (T u).card ≤ 3 ∧ v ∈ T u :=
      ⟨(mem_filter.mp (mem_filter.mp hu).1).2, (mem_filter.mp hu).2⟩
    have memV (u) (hu : u ∈ V) : (T u).card = 2 ∧ v ∈ T u :=
      ⟨(mem_filter.mp (mem_filter.mp hu).1).2, (mem_filter.mp hu).2⟩
    have one : V.card ≤ 1 := by
      refine card_le_one.mpr fun u hu w hw => ?_
      by_contra h
      obtain ⟨a,b⟩ := memV u hu
      obtain ⟨c,d⟩ := memV w hw
      have hzero := (little T err sep u w h (by omega) (by omega)).2 a c
      have hp := card_pos.mpr (show (T u ∩ T w).Nonempty from ⟨v,mem_inter.mpr ⟨b,d⟩⟩)
      omega
    have pk := pack S U T hs v hv (fun u hu => (memU u hu).2)
      (fun u hu w hw ne => (little T err sep u w ne (memU u hu).1 (memU w hw).1).1)
    have lower : (∑ _u ∈ U, (2 : ℤ)) ≤ (∑ u ∈ U, (((T u).card : ℤ) - 1)) +
        ∑ u ∈ U, if v ∈ T u ∧ (T u).card = 2 then (1 : ℤ) else 0 := by
      rw [← sum_add_distrib]
      refine sum_le_sum fun u hu => ?_
      have hvu := (memU u hu).2
      have hmu := hmin u
      have h2 : 2 ≤ (T u).card := by split at hmu <;> omega
      by_cases heq : (T u).card = 2
      · rw [if_pos ⟨hvu,heq⟩, heq]
        norm_num
      · rw [if_neg (fun h => heq h.2)]
        have h3 : 3 ≤ (T u).card := by omega
        exact_mod_cast (show (2 : ℤ) ≤ ((T u).card : ℤ) - 1 + 0 by linarith)
    have ef : (U.filter fun u => v ∈ T u ∧ (T u).card = 2) = V := by
      ext u
      simp only [V, U, A, B, mem_filter, mem_univ]
      grind
    rw [sum_const, nsmul_eq_mul, sum_boole, ef] at lower
    change (U.card : ℤ) ≤ _ ∧ (V.card : ℤ) ≤ 1
    have ez : err = true → V.card = 0 := by
      intro he
      apply card_eq_zero.mpr
      apply eq_empty_iff_forall_notMem.mpr
      intro u hu
      have := hmin u
      rw [if_pos he] at this
      have := (memV u hu).1
      omega
    split
    · rename_i he
      specialize ez he
      omega
    · omega
  constructor
  · rw [← incidence S A T hs]
    have hh := sum_le_sum (s := S) (fun v hv => (localBound v hv).1)
    rw [sum_const, nsmul_eq_mul] at hh
    exact hh
  · have hh := sum_le_sum (s := S) (fun v hv => (localBound v hv).2)
    rw [incidence S B T hs, sum_const, nsmul_eq_mul, mul_one] at hh
    have eq : (∑ u ∈ B, ((T u).card : ℤ)) = ∑ _u ∈ B, (2 : ℤ) := by
      refine sum_congr rfl fun u hu => ?_
      rw [show (T u).card = 2 from (mem_filter.mp hu).2]
      norm_num
    rw [eq, sum_const, nsmul_eq_mul] at hh
    omega

theorem identifyingSlack (G : SimpleGraph (Fin n)) (d : ℕ) (hr : ∀ v, (nb G v).card = d)
    (S : Finset (Fin n)) (err : Bool) (hc : identifying G S err) :
    let s : ℤ := S.card
    let D : ℤ := d
    let δ := if err then (5*D+3)*s-15*n else (6*D+7)*s-18*n
    if err then
      4*δ ≥ (5*(D+1-(s-1)/2)-8)*s ∧ (s ≤ 2*D → 2*δ ≥ s)
    else
      4*(δ-s+6*(s/2)) ≥ 6*(D+1-s/2)*s ∧
      (s ≤ 2*D-1 → δ ≥ s ∧ (Odd s → δ ≥ s+3)) := by
  let T := fun v => insert v (nb G v) ∩ S
  have hs : ∀ u, T u ⊆ S := fun _ => inter_subset_right
  have col (v : Fin n) (hv : v ∈ S) :
      (univ.filter fun u => v ∈ T u) = insert v (nb G v) := by
    ext u
    simp [T, nb, hv, eq_comm, SimpleGraph.adj_comm]
  have deg (v : Fin n) (hv : v ∈ S) :
      ((univ.filter fun u => v ∈ T u).card : ℤ) = (d : ℤ) + 1 := by
    rw [col v hv, card_insert_of_notMem (by simp [nb]), hr]
    simp
  have total := incidence S univ T hs
  rw [sum_congr rfl deg, sum_const, nsmul_eq_mul] at total
  obtain ⟨hmin,sep⟩ := hc
  obtain ⟨small,two⟩ := small_counts S T hs err hmin sep
  let A := univ.filter fun u => (T u).card ≤ 3
  let B := univ.filter fun u => (T u).card = 2
  change 2 * (B.card : ℤ) ≤ S.card at two
  change (∑ u ∈ A, ((T u).card : ℤ)) ≤ _ at small
  have main : (∑ u, ((T u).card : ℤ)) - (∑ u ∈ A, ((T u).card : ℤ)) ≤
      4 * (∑ u, ((T u).card : ℤ)) - 12 * n + 4 * B.card := by
    have h := sum_le_sum (s := (univ : Finset (Fin n))) (f := fun u => ((T u).card : ℤ) -
        (if (T u).card ≤ 3 then ((T u).card : ℤ) else 0))
      (g := fun u => 4 * ((T u).card : ℤ) - 12 + 4 * (if (T u).card = 2 then 1 else 0)) (by
        intro u _
        have h := hmin u
        change (if err then 3 else 2) ≤ (T u).card at h
        split_ifs at * <;> omega)
    rw [sum_sub_distrib, ← sum_filter, sum_add_distrib, sum_sub_distrib, ← mul_sum,
      sum_const, nsmul_eq_mul, card_univ, Fintype.card_fin, ← mul_sum, sum_boole] at h
    rw [mul_comm (n : ℤ)] at h
    exact h
  rw [← total] at main
  dsimp only
  have hn : (0 : ℤ) ≤ S.card := by positivity
  cases err
  · simp only [Bool.false_eq_true, if_false, sub_zero] at small ⊢
    have aux : 6 * ((d : ℤ)+1-(S.card : ℤ)/2)*S.card ≤
        4 * (((6*(d : ℤ)+7)*S.card-18*n)-S.card+6*((S.card : ℤ)/2)) := by
      linarith only [main, small, two, show (B.card : ℤ) ≤ (S.card : ℤ)/2 by omega]
    refine ⟨aux, fun h => ?_⟩
    have hh : (2 : ℤ) ≤ (d : ℤ)+1-(S.card : ℤ)/2 := by omega
    have hh' := mul_le_mul_of_nonneg_right hh hn
    constructor
    · linarith
    · rintro ⟨k,hk⟩
      have odd : (S.card : ℤ) = 2*((S.card : ℤ)/2)+1 := by omega
      linarith
  · simp only [if_true] at small ⊢
    have emptyB : B = ∅ := by
      apply eq_empty_iff_forall_notMem.mpr
      intro u hu
      have a : (T u).card = 2 := (mem_filter.mp hu).2
      have b : 3 ≤ (T u).card := hmin u
      omega
    rw [emptyB, card_empty, Nat.cast_zero] at main
    have aux : (5*((d : ℤ)+1-((S.card : ℤ)-1)/2)-8)*S.card ≤
        4*((5*(d : ℤ)+3)*S.card-15*n) := by
      linarith only [main, small]
    refine ⟨aux, fun h => ?_⟩
    have hh : (2 : ℤ) ≤ (d : ℤ)+1-((S.card : ℤ)-1)/2 := by omega
    have hh' := mul_le_mul_of_nonneg_right hh hn
    linarith

#print axioms identifyingSlack
