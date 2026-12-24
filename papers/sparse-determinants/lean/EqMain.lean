import EqDet
import EqStruct

/-!
# Theorem 2 with its equality case

For a square 0-1 matrix `A` of order `n` with `k ≥ 2` ones in every row,
`|det A| ^ (2N) = (k² (k-1)^(k²-k)) ^ n`, `N = k² - k + 1`, holds if and only if `A` is a direct sum
of projective planes of order `k - 1` (`IsPlaneSum`).
-/
open Matrix Finset Real

namespace RowDet
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- Equality of powers, in logarithmic form (`m = k - 1`). -/
lemma pow_eq_iff_log {m n : ℕ} (hm : 1 ≤ m) {D : ℝ} (hD : 0 < D) :
    D ^ (2 * (m ^ 2 + m + 1)) = (((m : ℝ) + 1) ^ 2 * (m : ℝ) ^ (m ^ 2 + m)) ^ n ↔
      2 * log D = n * (log m + log (((m : ℝ) + 1) ^ 2 / m) / ((m : ℝ) ^ 2 + m + 1)) := by
  have hm0 : (0 : ℝ) < m := by exact_mod_cast hm
  have hN0 : (0 : ℝ) < (m : ℝ) ^ 2 + m + 1 := by positivity
  have h1 : D ^ (2 * (m ^ 2 + m + 1)) = (((m : ℝ) + 1) ^ 2 * (m : ℝ) ^ (m ^ 2 + m)) ^ n ↔
      log (D ^ (2 * (m ^ 2 + m + 1))) = log ((((m : ℝ) + 1) ^ 2 * (m : ℝ) ^ (m ^ 2 + m)) ^ n) :=
    ⟨fun h => by rw [h], fun h => log_injOn_pos (Set.mem_Ioi.mpr (by positivity))
      (Set.mem_Ioi.mpr (by positivity)) h⟩
  have h2 : log (D ^ (2 * (m ^ 2 + m + 1))) = ((m : ℝ) ^ 2 + m + 1) * (2 * log D) := by
    rw [log_pow]; push_cast; ring
  have h3 : log ((((m : ℝ) + 1) ^ 2 * (m : ℝ) ^ (m ^ 2 + m)) ^ n) = ((m : ℝ) ^ 2 + m + 1) *
      (n * (log m + log (((m : ℝ) + 1) ^ 2 / m) / ((m : ℝ) ^ 2 + m + 1))) := by
    rw [log_pow, log_mul (by positivity) (by positivity), log_pow, log_pow,
      log_div (by positivity) (by positivity), log_pow]
    push_cast; field_simp; ring
  rw [h1, h2, h3]
  exact mul_right_inj' hN0.ne'

/-- **Equality case of Theorem 2.** -/
theorem det_pow_eq_iff {k : ℕ} (hk : 2 ≤ k) (A : Matrix ι ι ℤ) (h01 : ∀ i j, A i j = 0 ∨ A i j = 1)
    (hrow : ∀ i, ∑ j, A i j = k) :
    |A.det| ^ (2 * (k ^ 2 - k + 1)) = ((k : ℤ) ^ 2 * ((k : ℤ) - 1) ^ (k ^ 2 - k)) ^ Fintype.card ι ↔
      IsPlaneSum k A := by
  obtain ⟨m, rfl⟩ : ∃ m, k = m + 1 := ⟨k - 1, by omega⟩
  have hm : 1 ≤ m := by omega
  have hexp : (m + 1) ^ 2 - (m + 1) = m ^ 2 + m := by
    rw [show (m + 1) ^ 2 = m ^ 2 + m + (m + 1) by ring]; simp
  rw [hexp]
  have he : (m : ℝ) = 1 ∨ 2 ≤ (m : ℝ) := by
    rcases hm.eq_or_lt with h | h
    · left; exact_mod_cast h.symm
    · right; exact_mod_cast h
  have he1 : (1 : ℝ) ≤ m := by exact_mod_cast hm
  set B : Matrix ι ι ℝ := A.map (Int.cast) with hB
  have hBdet : B.det = (A.det : ℝ) := (Int.cast_det (R := ℝ) A).symm
  have hB01 : ∀ i j, B i j = 0 ∨ B i j = 1 := fun i j => by
    rcases h01 i j with h | h
    · left; simp [hB, h]
    · right; simp [hB, h]
  have hBrow : ∀ i, ∑ j, B i j = (m : ℝ) + 1 := fun i => by
    have := hrow i; simp only [hB, map_apply]; exact_mod_cast this
  have hBt : Bᵀ = (Aᵀ).map (Int.cast) := rfl
  -- the integer equation is the real one
  have hcast : |A.det| ^ (2 * (m ^ 2 + m + 1)) =
      (((m + 1 : ℕ) : ℤ) ^ 2 * (((m + 1 : ℕ) : ℤ) - 1) ^ (m ^ 2 + m)) ^ Fintype.card ι ↔
      |B.det| ^ (2 * (m ^ 2 + m + 1)) =
        (((m : ℝ) + 1) ^ 2 * (m : ℝ) ^ (m ^ 2 + m)) ^ Fintype.card ι := by
    rw [hBdet, ← @Int.cast_inj ℝ]
    push_cast
    rw [add_sub_cancel_right]
  rw [hcast]
  -- integer form of the matrix identity
  have hint : ∀ P : Matrix ι ι ℤ, ((P.map (Int.cast) : Matrix ι ι ℝ) * (P.map (Int.cast))
        = ((m : ℝ) + ((m : ℝ) + 1) ^ 2) • P.map (Int.cast)
          - ((m : ℝ) * ((m : ℝ) + 1) ^ 2) • (1 : Matrix ι ι ℝ)) ↔
      P * P = ((((m + 1 : ℕ) : ℤ) - 1) + ((m + 1 : ℕ) : ℤ) ^ 2) • P
        - ((((m + 1 : ℕ) : ℤ) - 1) * ((m + 1 : ℕ) : ℤ) ^ 2) • (1 : Matrix ι ι ℤ) := by
    intro P
    rw [← Matrix.ext_iff, ← Matrix.ext_iff]
    refine forall_congr' fun i => forall_congr' fun j => ?_
    rw [← @Int.cast_inj ℝ]
    simp only [mul_apply, Matrix.sub_apply, Matrix.smul_apply, map_apply, Matrix.one_apply,
      smul_eq_mul]
    push_cast
    rw [add_sub_cancel_right]
  have hAA : (A * Aᵀ).map (Int.cast) = B * Bᵀ := by
    ext i j; simp [mul_apply, hB]
  have hAA' : (Aᵀ * A).map (Int.cast) = Bᵀ * B := by
    ext i j; simp [mul_apply, hB]
  constructor
  · intro h
    have hdet : B.det ≠ 0 := by
      intro h0
      rw [h0, abs_zero, zero_pow (by omega)] at h
      have : (0 : ℝ) < m := by linarith
      have : (0 : ℝ) < (((m : ℝ) + 1) ^ 2 * (m : ℝ) ^ (m ^ 2 + m)) ^ Fintype.card ι := by positivity
      linarith
    have hlog := (pow_eq_iff_log hm (abs_pos.mpr hdet)).mp h
    obtain ⟨hcol, hsq⟩ := eq_case he B hB01 hBrow hdet hlog
    obtain ⟨-, hsq'⟩ := eq_case he Bᵀ (fun i j => hB01 j i) hcol (by rwa [det_transpose])
      (by rwa [det_transpose])
    rw [transpose_transpose] at hsq'
    refine isPlaneSum_of_sq (by omega) A h01 hrow (fun j => ?_) ?_ ?_
    · have := hcol j; simp only [hB, map_apply] at this; exact_mod_cast this
    · rw [← hint, hAA]; exact hsq
    · rw [← hint, hAA']; exact hsq'
  · intro h
    obtain ⟨hdiag, hsq⟩ := sq_of_isPlaneSum (by omega) A h01 h
    rw [← hint, hAA] at hsq
    obtain ⟨hdet, hlog⟩ := eq_of_sq he1 B (fun i => by
      rw [← hAA, map_apply, hdiag]; push_cast; ring) hsq
    exact (pow_eq_iff_log hm (abs_pos.mpr hdet)).mpr hlog

end RowDet

#print axioms RowDet.det_pow_eq_iff
