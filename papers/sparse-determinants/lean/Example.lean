import RowDet
import Mathlib.LinearAlgebra.Matrix.Block
import Mathlib.Tactic

/-! The hypotheses are satisfiable and the bound is attained: `J - I` of order 3 (`k = 2`)
and the Fano plane (`k = 3`). -/
open Matrix

def tri : Matrix (Fin 3) (Fin 3) ℤ := !![0,1,1;1,0,1;1,1,0]
def fano : Matrix (Fin 7) (Fin 7) ℤ :=
  !![1,1,0,1,0,0,0; 0,1,1,0,1,0,0; 0,0,1,1,0,1,0; 0,0,0,1,1,0,1;
     1,0,0,0,1,1,0; 0,1,0,0,0,1,1; 1,0,1,0,0,0,1]

/-- Triangular certificate: `fE * fano = fU`. -/
def fE : Matrix (Fin 7) (Fin 7) ℤ := !![1,0,0,0,0,0,0; 0,1,0,0,0,0,0; 0,0,1,0,0,0,0; 0,0,0,1,0,0,0; -1,1,-1,2,1,0,0; -1,-1,1,0,1,2,0; -1,-1,-1,2,-1,2,2]
def fU : Matrix (Fin 7) (Fin 7) ℤ := !![1,1,0,1,0,0,0; 0,1,1,0,1,0,0; 0,0,1,1,0,1,0; 0,0,0,1,1,0,1; 0,0,0,0,4,0,2; 0,0,0,0,0,4,2; 0,0,0,0,0,0,6]

theorem tri_attains : (∀ i j, tri i j = 0 ∨ tri i j = 1) ∧ (∀ i, ∑ j, tri i j = 2) ∧
    |tri.det| ^ (2 * (2 ^ 2 - 2 + 1)) = ((2 : ℤ) ^ 2 * ((2 : ℤ) - 1) ^ (2 ^ 2 - 2)) ^ 3 := by
  refine ⟨fun i j => ?_, fun i => ?_, ?_⟩
  · fin_cases i <;> fin_cases j <;> simp [tri]
  · fin_cases i <;> simp [tri, Fin.sum_univ_succ]
  · simp [tri, det_succ_row_zero, Fin.sum_univ_succ, Fin.succAbove]

theorem fano_attains : (∀ i j, fano i j = 0 ∨ fano i j = 1) ∧ (∀ i, ∑ j, fano i j = 3) ∧
    |fano.det| = 24 := by
  refine ⟨fun i j => ?_, fun i => ?_, ?_⟩
  · fin_cases i <;> fin_cases j <;> simp [fano]
  · fin_cases i <;> simp [fano, Fin.sum_univ_succ]
  · have h1 : fE.det = 4 := by
      rw [det_of_isLowerTriangular fE (fun i j h => (show ∀ i j : Fin 7, i < j → (fE : Fin 7 → Fin 7 → ℤ) i j = 0 from by
        have : ∀ p : Fin 7 × Fin 7, p.1 < p.2 → fE p.1 p.2 = 0 := by decide
        exact fun i j => this (i, j)) i j h)]
      decide
    have h2 : (fE * fano).det = 96 := by
      rw [show fE * fano = fU by decide,
        det_of_isUpperTriangular (fun i j h => (show ∀ i j : Fin 7, j < i → (fU : Fin 7 → Fin 7 → ℤ) i j = 0 from by
          have : ∀ p : Fin 7 × Fin 7, p.2 < p.1 → fU p.1 p.2 = 0 := by decide
          exact fun i j => this (i, j)) i j h)]
      decide
    rw [det_mul, h1] at h2
    have h : fano.det = 24 := by omega
    rw [h]; norm_num

#print axioms tri_attains
#print axioms fano_attains
