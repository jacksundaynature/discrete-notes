-- Ex-ante envy-freeness in expected bundle costs and ex-post EF1 can conflict for four chores — Theorem.
import Mathlib

open Finset
abbrev ChorePlan := Fin 4 → Fin 3
def choreBag (A : ChorePlan) (j : Fin 3) := univ.filter fun x => A x = j
def coverPrice (i : Fin 3) (S : Finset (Fin 4)) : ℝ :=
  20*(S.card : ℝ) - 6*(Nat.choose S.card 2 : ℝ) +
    if i.val ∈ S.image Fin.val then
      -1 + ∑ x ∈ S, if x.val = i.val then (0 : ℝ)
        else if x.val = 3 then 4 else if x.val = (i.val+1)%3 then 3 else 5
    else 0
def priceEF1 (A : ChorePlan) : Prop :=
  ∀ i j, coverPrice i (choreBag A i) ≤ coverPrice i (choreBag A j) ∨
    ∃ x ∈ choreBag A i, coverPrice i ((choreBag A i).erase x) ≤ coverPrice i (choreBag A j)
def priceLot (p : ChorePlan → ℝ) : Prop :=
  (∀ A, 0 ≤ p A) ∧ (∑ A, p A) = 1 ∧ ∀ A, 0 < p A → priceEF1 A
def priceGap (p : ChorePlan → ℝ) (i j : Fin 3) : ℝ :=
  ∑ A, p A * (coverPrice i (choreBag A i) - coverPrice i (choreBag A j))

set_option maxHeartbeats 4000000 in
set_option maxRecDepth 8000 in
theorem fourChoreCostGap :
    (∀ p, priceLot p → ∃ i j, i ≠ j ∧ 1/3 ≤ priceGap p i j) ∧
    ∃ p, priceLot p ∧ ∀ i j, i ≠ j → priceGap p i j ≤ 1/3 := by
  let c := fun (i : Fin 3) (S : Finset (Fin 4)) =>
    20*(S.card : ℤ) - 6*(Nat.choose S.card 2 : ℤ) +
      if i.val ∈ S.image Fin.val then
        -1 + ∑ x ∈ S, if x.val = i.val then (0 : ℤ)
          else if x.val = 3 then 4 else if x.val = (i.val+1)%3 then 3 else 5
      else 0
  let ok := fun (A : ChorePlan) =>
    ∀ i j, c i (choreBag A i) ≤ c i (choreBag A j) ∨
      ∃ x ∈ choreBag A i, c i ((choreBag A i).erase x) ≤ c i (choreBag A j)
  let g := fun (A : ChorePlan) (i j : Fin 3) => c i (choreBag A i) - c i (choreBag A j)
  let u : ChorePlan := ![0,0,2,1]
  let v : ChorePlan := ![0,1,1,2]
  let w : ChorePlan := ![2,1,2,0]
  have check : ∀ a b d e : Fin 3, let A : ChorePlan := ![a,b,d,e]
                                  ok A → 1 ≤ g A 0 1 + g A 1 2 + g A 2 0 := by
    unfold ok g c
    decide +kernel
  have witness : ok u ∧ ok v ∧ ok w ∧ ∀ i j, g u i j + g v i j + g w i j ≤ 1 := by
    unfold ok g c u v w
    decide +kernel
  have castC (i S) : (c i S : ℝ) = coverPrice i S := by
    simp only [c, coverPrice, apply_ite ((↑) : ℤ → ℝ), Int.cast_add, Int.cast_sub,
      Int.cast_mul, Int.cast_natCast, Int.cast_sum, Int.cast_neg, Int.cast_one,
      Int.cast_ofNat, Int.cast_zero]
  have iffOk (A) : priceEF1 A ↔ ok A := by
    simp only [priceEF1, ok, ← castC, Int.cast_le]
  have gaps (p i j) : priceGap p i j = ∑ A, p A * (g A i j : ℝ) := by
    simp only [priceGap, g, Int.cast_sub, castC]
  constructor
  · rintro p ⟨hp, hsum, hs⟩
    have lower : 1 ≤ priceGap p 0 1 + priceGap p 1 2 + priceGap p 2 0 := by
      rw [gaps, gaps, gaps, ← sum_add_distrib, ← sum_add_distrib]
      conv_lhs => rw [← hsum]
      apply sum_le_sum
      intro A _
      rcases (hp A).eq_or_lt with h | h
      · simp [← h]
      have ha : 1 ≤ g A 0 1 + g A 1 2 + g A 2 0 := by
        have he : A = ![A 0, A 1, A 2, A 3] := by funext i; fin_cases i <;> rfl
        rw [he]
        exact check _ _ _ _ ((iffOk _).mp (he ▸ hs A h))
      have hr : (1 : ℝ) ≤ (g A 0 1 : ℝ) + g A 1 2 + g A 2 0 := by exact_mod_cast ha
      rw [← mul_add, ← mul_add]
      exact le_mul_of_one_le_right h.le hr
    by_cases h₁ : 1/3 ≤ priceGap p 0 1
    · exact ⟨0,1,by decide,h₁⟩
    by_cases h₂ : 1/3 ≤ priceGap p 1 2
    · exact ⟨1,2,by decide,h₂⟩
    exact ⟨2,0,by decide,by linarith⟩
  · let p := fun A : ChorePlan => (if u = A then (1:ℝ)/3 else 0) +
        (if v = A then (1:ℝ)/3 else 0) + (if w = A then (1:ℝ)/3 else 0)
    refine ⟨p, ⟨?_, ?_, ?_⟩, ?_⟩
    · intro A
      unfold p
      split_ifs <;> norm_num
    · simp [p, sum_add_distrib] <;> norm_num
    · intro A h
      rw [iffOk]
      by_cases hu : u = A
      · exact hu ▸ witness.1
      by_cases hv : v = A
      · exact hv ▸ witness.2.1
      by_cases hw : w = A
      · exact hw ▸ witness.2.2.1
      simp [p, hu, hv, hw] at h
    · intro i j _
      have hi : (g u i j : ℝ) + g v i j + g w i j ≤ 1 := by
        exact_mod_cast witness.2.2.2 i j
      rw [gaps]
      simp only [p, add_mul, sum_add_distrib, ite_mul, zero_mul, sum_ite_eq, mem_univ,
        if_true]
      linarith

#print axioms fourChoreCostGap
