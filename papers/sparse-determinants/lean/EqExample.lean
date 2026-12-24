import EqMain
import Example

/-! Both sides of `det_pow_eq_iff` occur: the triangle and the Fano plane are plane sums, and a
5-cycle (`k = 2`) is not. -/
open Matrix

theorem tri_isPlaneSum : RowDet.IsPlaneSum 2 tri :=
  (RowDet.det_pow_eq_iff (k := 2) le_rfl tri tri_attains.1 (by simpa using tri_attains.2.1)).mp
    (by simpa using tri_attains.2.2)

theorem fano_isPlaneSum : RowDet.IsPlaneSum 3 fano :=
  (RowDet.det_pow_eq_iff (k := 3) (by norm_num) fano fano_attains.1
    (by simpa using fano_attains.2.1)).mp (by rw [fano_attains.2.2]; norm_num)

def cyc5 : Matrix (Fin 5) (Fin 5) ℤ := !![1,1,0,0,0;0,1,1,0,0;0,0,1,1,0;0,0,0,1,1;1,0,0,0,1]

theorem cyc5_not : (∀ i j, cyc5 i j = 0 ∨ cyc5 i j = 1) ∧ (∀ i, ∑ j, cyc5 i j = 2) ∧
    ¬ RowDet.IsPlaneSum 2 cyc5 := by
  have h1 : ∀ i j, cyc5 i j = 0 ∨ cyc5 i j = 1 := by
    intro i j; fin_cases i <;> fin_cases j <;> simp [cyc5]
  have h2 : ∀ i, ∑ j, cyc5 i j = 2 := by
    intro i; fin_cases i <;> simp [cyc5, Fin.sum_univ_succ]
  refine ⟨h1, h2, fun h => ?_⟩
  have h3 := (RowDet.det_pow_eq_iff (k := 2) le_rfl cyc5 h1 (by simpa using h2)).mpr h
  have hd : cyc5.det = 2 := by simp [cyc5, det_succ_row_zero, Fin.sum_univ_succ, Fin.succAbove]
  rw [hd] at h3
  norm_num at h3

#print axioms tri_isPlaneSum
#print axioms fano_isPlaneSum
#print axioms cyc5_not
