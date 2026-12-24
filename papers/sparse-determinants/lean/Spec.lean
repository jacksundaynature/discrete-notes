import Mathlib.Analysis.Matrix.Spectrum
import Mathlib.Analysis.Matrix.PosDef
import Mathlib.Tactic

/-! Spectral facts for a real symmetric matrix. -/
open Matrix Finset

namespace RowDet
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- `tr (M²) = Σ λ²`. -/
lemma trace_mul_self_eq {M : Matrix ι ι ℝ} (hM : M.IsHermitian) :
    (M * M).trace = ∑ i, hM.eigenvalues i ^ 2 := by
  have h := hM.spectral_theorem
  set D : Matrix ι ι ℝ := diagonal (RCLike.ofReal ∘ hM.eigenvalues) with hD
  have h2 : M * M = Unitary.conjStarAlgAut ℝ _ hM.eigenvectorUnitary (D * D) := by
    rw [map_mul, ← h]
  rw [h2, Unitary.conjStarAlgAut_apply, Matrix.trace_mul_comm, ← mul_assoc,
    Unitary.coe_star_mul_self, one_mul, hD, diagonal_mul_diagonal, trace_diagonal]
  simp [pow_two]

/-- Eigenvalues of a nonnegative symmetric matrix with row sums `T` are at most `T`. -/
lemma eigenvalue_le {M : Matrix ι ι ℝ} (hM : M.IsHermitian) {T : ℝ} (h0 : ∀ i j, 0 ≤ M i j)
    (hT : ∀ i, ∑ j, M i j = T) (e : ι) : hM.eigenvalues e ≤ T := by
  set w : ι → ℝ := ⇑(hM.eigenvectorBasis e) with hw
  have hmul : M *ᵥ w = hM.eigenvalues e • w := hM.mulVec_eigenvectorBasis e
  have hw0 : w ≠ 0 := by
    intro h
    apply hM.eigenvectorBasis.orthonormal.ne_zero e
    ext i
    exact congrFun h i
  have : Nonempty ι := ⟨e⟩
  obtain ⟨i, -, hi⟩ := exists_max_image univ (fun i => |w i|) univ_nonempty
  have hpos : 0 < |w i| := by
    obtain ⟨j, hj⟩ := Function.ne_iff.mp hw0
    exact (abs_pos.mpr hj).trans_le (hi j (mem_univ j))
  have h1 : hM.eigenvalues e * w i = ∑ j, M i j * w j := by
    have := congrFun hmul i
    simp only [mulVec, dotProduct, Pi.smul_apply, smul_eq_mul] at this
    exact this.symm
  have h2 : hM.eigenvalues e * |w i| ≤ T * |w i| := by
    calc hM.eigenvalues e * |w i| ≤ |hM.eigenvalues e| * |w i| :=
          mul_le_mul_of_nonneg_right (le_abs_self _) (abs_nonneg _)
      _ = |∑ j, M i j * w j| := by rw [← abs_mul, h1]
      _ ≤ ∑ j, |M i j * w j| := abs_sum_le_sum_abs _ _
      _ ≤ ∑ j, M i j * |w i| := by
          apply sum_le_sum
          intro j _
          rw [abs_mul, abs_of_nonneg (h0 i j)]
          exact mul_le_mul_of_nonneg_left (hi j (mem_univ j)) (h0 i j)
      _ = T * |w i| := by rw [← sum_mul, hT]
  exact le_of_mul_le_mul_right h2 hpos

end RowDet
