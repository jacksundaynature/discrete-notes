import Bars050T4.Basic

/-!
# Theorem 4 of AMR-2026-050 for (4,5)

`bound45`: in every maximal packing by horizontal bars of 4 cells and vertical bars of 5 cells, the number `X` of covered
cells in a square of `N × N` cells satisfies `21000 X ≥ 9000 N² - 785016 N`. `theorem4_45`: the same as
`X ≥ (3/7) N² - (32709/875) N`, with the constant `C = 32709/875 < 38` of Section 6 of the paper. The upper bound
`d(4,5) ≤ 3/7` is Theorem 1, `theorem1` in `../BarPackings.lean`.
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Bars050

open Finset

/-! ## Theorem 4 for (4,5) -/

theorem hC1 : ∀ g ∈ SG1, ∀ p ∈ g.2, chk1 F1 Phi 4 3 1000 3 7 g.1 (next G1 4 g.1) p = true :=
  fun g hg p hp => List.all_eq_true.1 (List.all_eq_true.1 SG1_all g hg) p hp

theorem hC2 : ∀ g ∈ SG2, ∀ p ∈ g.2, chk2 F2 Phi 5 3 g.1 (next G2 5 g.1) p = true :=
  fun g hg p hp => List.all_eq_true.1 (List.all_eq_true.1 SG2_all g hg) p hp

open Classical in
/-- The bound in integers: `21000 X ≥ 9000 N² - 785016 N` for the number `X` of covered cells in a square of `N × N`
cells. -/
theorem bound45 (P : Packing 4 5) (hP : P.IsMaximal) (r0 c0 : ℤ) (N : ℕ) :
    9000 * (N : ℤ) * N - N * 785016 ≤ 21000 * (#((square r0 c0 N).filter P.covered) : ℤ) := by
  have hg1 : Good G1 4 (lab P) := good_lab hP (by norm_num) (by norm_num) colOK1
  have hg2 : Good G2 5 (lab P.transpose) :=
    good_lab (transpose_maximal P hP) (by norm_num) (by norm_num) colOK2
  have et1 : ∀ r c, typL 4 (lab P r c) = ty P r c := typL_lab hP (by norm_num) (by norm_num)
  have et2 : ∀ r c, typL 5 (lab P.transpose r c) = TRt (ty P c r) := fun r c => by
    rw [typL_lab (transpose_maximal P hP) (by norm_num) (by norm_num), ty_transpose]
  have h1 : ∀ r c, 0 ≤ 1000 * (7 * ((fun r c => if ty P r c ≠ 0 then (1 : ℤ) else 0) r c +
      (fun r c => if ty P r c ≠ 0 then (1 : ℤ) else 0) (r + 1) c + (fun r c => if ty P r c ≠ 0 then (1 : ℤ) else 0) (r + 2) c)
      - 3 * 3) + Fv F1 4 (lab P) r c - Fv F1 4 (lab P) r (c + 1) - (fun r c => phiAt Phi (pat3 (ty P) r c)) r c := by
    intro r c
    have := hg1.step1 (by norm_num) rulesOK_4 alist1 hC1 r c
    rw [cov_lcol] at this
    simp only [et1] at this
    push_cast at this
    exact this
  have h2 : ∀ r c, 0 ≤ Fv F2 5 (lab P.transpose) r c - Fv F2 5 (lab P.transpose) r (c + 1) +
      (fun r c => phiAt Phi (pat3 (ty P) r c)) (c - 1) (r + 1) := by
    intro r c
    have := hg2.step2 (by norm_num) rulesOK_5 alist2 hC2 r c
    simp only [et2] at this
    rw [trPat_pat3 (ty P) (fun r c => ty_lt r c)] at this
    exact this
  have hI : ∀ r c, |(fun r c => if ty P r c ≠ 0 then (1 : ℤ) else 0) r c| ≤ 1 := fun r c => by
    simp only; split_ifs <;> norm_num
  have hA : ∀ r c, |(fun r c => phiAt Phi (pat3 (ty P) r c)) r c| ≤ 117980 := fun r c => by
    have := T.getD_bound Phi_bounds (by norm_num) (key7 (pat3 (ty P) r c))
    simp only [phiAt]
    exact abs_le.2 ⟨by linarith [this.1], this.2⟩
  have hF1 : ∀ r c, -51511 ≤ Fv F1 4 (lab P) r c ∧ Fv F1 4 (lab P) r c ≤ 72730 :=
    fun r c => T.getD_bound F1_bounds (by norm_num) _
  have hF2 : ∀ r c, -63655 ≤ Fv F2 5 (lab P.transpose) r c ∧ Fv F2 5 (lab P.transpose) r c ≤ 83200 :=
    fun r c => T.getD_bound F2_bounds (by norm_num) _
  have key := sum_bound (r0 := r0) (c0 := c0) (N := N) _ _ _ _ (by norm_num) h1 h2 hI hA hF1 hF2
  have hX : S r0 c0 N (fun r c => if ty P r c ≠ 0 then (1 : ℤ) else 0) = #((square r0 c0 N).filter P.covered) := by
    rw [count_S]
    exact S_congr fun r c => by
      have := ty_ne_zero_iff (P := P) r c
      by_cases h : P.covered (r, c)
      · rw [if_pos (this.2 h), if_pos h]
      · rw [if_neg (fun h' => h (this.1 h')), if_neg h]
  rw [hX] at key
  linarith

open Classical in
/-- **Theorem 4 for (4,5)** (AMR-2026-050, Section 6): in every maximal packing by horizontal bars of 4 cells and
vertical bars of 5 cells, every square of `N × N` cells has at least `(3/7) N² - (32709/875) N` covered cells. -/
theorem theorem4_45 (P : Packing 4 5) (hP : P.IsMaximal) (r0 c0 : ℤ) (N : ℕ) :
    (3 / 7 : ℝ) * N ^ 2 - 32709 / 875 * N ≤ #((square r0 c0 N).filter P.covered) := by
  have h := bound45 P hP r0 c0 N
  have h' := (Int.cast_le (R := ℝ)).2 h
  push_cast at h'
  rw [sq]
  linarith

#print axioms bound45
#print axioms theorem4_45

end Bars050
