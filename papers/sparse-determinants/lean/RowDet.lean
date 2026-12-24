import Param
import Spec
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Algebra.Order.Star.Real

/-!
# The determinant of a 0-1 matrix with `k` ones in every row

If `A` is a square matrix of order `n` with entries in `{0,1}` and exactly `k ≥ 2` ones in every
row (no condition on the columns), then with `N = k² - k + 1`
  `|det A| ^ (2 N) ≤ (k² (k-1)^(k² - k)) ^ n`.
The right side is attained by direct sums of projective planes of order `k - 1`.
-/
open Matrix Finset Real

namespace RowDet
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The logarithmic form over the reals, `e = k - 1`. -/
theorem log_bound {e : ℝ} (he : e = 1 ∨ 2 ≤ e) (A : Matrix ι ι ℝ)
    (h01 : ∀ i j, A i j = 0 ∨ A i j = 1) (hrow : ∀ i, ∑ j, A i j = e + 1) (hdet : A.det ≠ 0) :
    2 * log |A.det| ≤ Fintype.card ι * (log e + log ((e + 1) ^ 2 / e) / (e ^ 2 + e + 1)) := by
  have he1 : 1 ≤ e := by rcases he with h | h <;> linarith
  have h0 : 0 < e := by linarith
  have hd := dd_pos he1
  set N := e ^ 2 + e + 1 with hN
  have hN0 : 0 < N := by positivity
  set γ := dd e / N ^ 2 with hγ
  have hγ0 : 0 < γ := by positivity
  set k := e + 1 with hk
  have hk0 : 0 < k := by linarith
  have hA0 : ∀ i j, 0 ≤ A i j := fun i j => by rcases h01 i j with h | h <;> simp [h]
  have hsq : ∀ i j, A i j * A i j = A i j := fun i j => by rcases h01 i j with h | h <;> simp [h]
  set c : ι → ℝ := fun j => ∑ i, A i j with hc
  have hc1 : ∀ j, 1 ≤ c j := by
    intro j
    by_contra hlt
    apply hdet
    apply det_eq_zero_of_column_eq_zero j
    intro i
    rcases h01 i j with h | h
    · exact h
    · exact absurd (h ▸ single_le_sum (f := fun i => A i j) (fun i _ => hA0 i j) (mem_univ i)) hlt
  have hc0 : ∀ j, 0 < c j := fun j => one_pos.trans_le (hc1 j)
  set u : ι → ℝ := fun j => k / c j with hu
  have hu0 : ∀ j, 0 < u j := fun j => div_pos hk0 (hc0 j)
  have huk : ∀ j, u j ≤ k := fun j => div_le_self hk0.le (hc1 j)
  have huc : ∀ j, u j * c j = k := fun j => div_mul_cancel₀ _ (hc0 j).ne'
  set n : ℝ := (Fintype.card ι : ℝ) with hn
  have hsumc : ∑ j, c j = n * k := by
    rw [hc, sum_comm]; simp [hrow, hn]
  -- the weighted Gram matrix
  set M : Matrix ι ι ℝ := A * diagonal u * Aᵀ with hM
  have hMe : ∀ i l, M i l = ∑ j, A i j * u j * A l j := by
    intro i l; rw [hM, mul_apply]; simp [mul_diagonal]
  have hPSD : M.PosSemidef := by
    have := (PosSemidef.diagonal (n := ι) (d := u) (fun j => (hu0 j).le)).mul_mul_conjTranspose_same A
    simpa [hM, conjTranspose_eq_transpose_of_trivial] using this
  have hH := hPSD.isHermitian
  have hdetM : M.det = A.det ^ 2 * ∏ j, u j := by
    rw [hM, det_mul, det_mul, det_transpose, det_diagonal]; ring
  have hdetM0 : M.det ≠ 0 := by
    rw [hdetM]; exact mul_ne_zero (pow_ne_zero _ hdet) (prod_ne_zero_iff.mpr fun j _ => (hu0 j).ne')
  have hprod : M.det = ∏ i, hH.eigenvalues i := by simpa using hH.det_eq_prod_eigenvalues
  have hev0 : ∀ i, 0 < hH.eigenvalues i := by
    intro i
    refine lt_of_le_of_ne (hPSD.eigenvalues_nonneg i) (Ne.symm ?_)
    rw [hprod] at hdetM0
    exact prod_ne_zero_iff.mp hdetM0 i (mem_univ i)
  have hM0 : ∀ i l, 0 ≤ M i l := fun i l => by
    rw [hMe]; exact sum_nonneg fun j _ => mul_nonneg (mul_nonneg (hA0 i j) (hu0 j).le) (hA0 l j)
  have hMrow : ∀ i, ∑ l, M i l = k ^ 2 := by
    intro i
    simp_rw [hMe]
    rw [sum_comm]
    simp_rw [← mul_sum]
    calc ∑ j, A i j * u j * ∑ l, A l j = ∑ j, A i j * k := by
          apply sum_congr rfl; intro j _; rw [mul_assoc]; congr 1; exact huc j
      _ = k ^ 2 := by rw [← sum_mul, hrow]; ring
  have hev1 : ∀ i, hH.eigenvalues i ≤ k ^ 2 := eigenvalue_le hH hM0 hMrow
  -- traces
  have hdiag : ∀ i, M i i = ∑ j, A i j * u j := by
    intro i; rw [hMe]; apply sum_congr rfl; intro j _
    rw [mul_right_comm, hsq]
  have hsumAu : ∀ f : ι → ℝ, ∑ i, ∑ j, A i j * f j = ∑ j, c j * f j := by
    intro f; rw [sum_comm]; apply sum_congr rfl; intro j _; rw [← sum_mul]
  have htr : ∑ i, M i i = n * k := by
    simp_rw [hdiag]
    rw [hsumAu]
    simp_rw [mul_comm (c _), huc]
    simp [hn]
  have htr1 : ∑ i, hH.eigenvalues i = n * k := by
    rw [← htr]; simpa [Matrix.trace] using hH.trace_eq_sum_eigenvalues.symm
  have hrowsq : ∀ i, M i i ^ 2 + k * M i i - ∑ j, A i j * u j ^ 2 ≤ ∑ l, M i l ^ 2 := by
    intro i
    have h1 : ∀ l, ∑ j, A i j * u j ^ 2 * A l j ≤ M i l ^ 2 := by
      intro l
      rw [hMe]
      calc ∑ j, A i j * u j ^ 2 * A l j = ∑ j, (A i j * u j * A l j) ^ 2 := by
            apply sum_congr rfl; intro j _
            rcases h01 i j with h | h <;> rcases h01 l j with h' | h' <;> simp [h, h']
        _ ≤ _ := sum_sq_le_sq_sum_of_nonneg fun j _ =>
            mul_nonneg (mul_nonneg (hA0 i j) (hu0 j).le) (hA0 l j)
    have h2 : ∑ l, ∑ j, A i j * u j ^ 2 * A l j = k * M i i := by
      rw [sum_comm, hdiag, mul_sum]
      apply sum_congr rfl; intro j _
      rw [← mul_sum]
      calc A i j * u j ^ 2 * c j = A i j * u j * (u j * c j) := by ring
        _ = _ := by rw [huc]; ring
    have h3 : ∑ j, A i j * u j ^ 2 * A i j = ∑ j, A i j * u j ^ 2 := by
      apply sum_congr rfl; intro j _; rw [mul_right_comm, hsq]
    rw [← add_sum_erase _ _ (mem_univ i)] at h2
    rw [← add_sum_erase _ (fun l => M i l ^ 2) (mem_univ i)]
    have h4 := sum_le_sum fun l (_ : l ∈ univ.erase i) => h1 l
    linarith
  have htr2 : 2 * k ^ 2 * n - k * ∑ j, u j ≤ ∑ i, hH.eigenvalues i ^ 2 := by
    rw [← trace_mul_self_eq hH]
    have h1 : (M * M).trace = ∑ i, ∑ l, M i l ^ 2 := by
      simp only [Matrix.trace, diag_apply, mul_apply]
      apply sum_congr rfl; intro i _; apply sum_congr rfl; intro l _
      have : M l i = M i l := by simpa using hH.apply i l
      rw [this]; ring
    have h2 := sum_le_sum fun i (_ : i ∈ univ) => hrowsq i
    rw [sum_sub_distrib, sum_add_distrib, ← mul_sum, htr, hsumAu] at h2
    have h3 : ∑ j, c j * u j ^ 2 = k * ∑ j, u j := by
      rw [mul_sum]; apply sum_congr rfl; intro j _
      calc c j * u j ^ 2 = (u j * c j) * u j := by ring
        _ = _ := by rw [huc]
    have h4 : 0 ≤ ∑ i, (M i i - k) ^ 2 := sum_nonneg fun i _ => sq_nonneg _
    have h5 : ∑ i, (M i i - k) ^ 2 = ∑ i, M i i ^ 2 - k ^ 2 * n := by
      have : ∀ i, (M i i - k) ^ 2 = M i i ^ 2 - 2 * k * M i i + k ^ 2 := fun i => by ring
      simp_rw [this]
      rw [sum_add_distrib, sum_sub_distrib, ← mul_sum, htr]
      simp only [sum_const, card_univ, nsmul_eq_mul, ← hn]
      ring
    rw [h1, ← h3]
    linarith
  -- logarithms
  have hlogdet : 2 * log |A.det| + ∑ j, log (u j) = ∑ i, log (hH.eigenvalues i) := by
    rw [← log_prod fun i _ => (hev0 i).ne', ← hprod, hdetM,
      log_mul (pow_ne_zero _ hdet) (prod_ne_zero_iff.mpr fun j _ => (hu0 j).ne'),
      log_prod fun j _ => (hu0 j).ne', log_pow, log_abs]
    norm_num
  have hS : ∑ i, log (hH.eigenvalues i) ≤
      n * log e + (n * k - n * e) / e
        - γ * (∑ i, hH.eigenvalues i ^ 2 - 2 * e * (n * k) + n * e ^ 2) := by
    refine (sum_le_sum fun i _ => log_le_quad he1 (hev0 i) (hev1 i)).trans (le_of_eq ?_)
    rw [sum_sub_distrib, sum_add_distrib, ← sum_div, ← mul_sum, sum_sub_distrib, htr1]
    have : ∀ i, (hH.eigenvalues i - e) ^ 2
        = hH.eigenvalues i ^ 2 - 2 * e * hH.eigenvalues i + e ^ 2 := fun i => by ring
    simp_rw [this]
    rw [sum_add_distrib, sum_sub_distrib, ← mul_sum, htr1]
    simp only [sum_const, card_univ, nsmul_eq_mul, ← hn]
    rfl
  have hcol : ∑ j, (γ * k * (u j - 1) - log (u j)) ≤ 0 := by
    refine (sum_le_sum fun j _ => col_ineq he (hu0 j) (huk j)).trans (le_of_eq ?_)
    rw [← mul_sum, sum_sub_distrib]
    have : ∑ j, 1 / u j = n := by
      have h1 : ∀ j, 1 / u j = c j / k := fun j => by rw [hu]; simp
      simp_rw [h1]
      rw [← sum_div, hsumc]; field_simp
    rw [this]; simp [hn]
  rw [sum_sub_distrib, ← mul_sum, sum_sub_distrib] at hcol
  simp only [sum_const, card_univ, nsmul_eq_mul, mul_one, ← hn] at hcol
  have h6 := mul_le_mul_of_nonneg_left htr2 hγ0.le
  have h7 : γ * N = 1 / e - log (k ^ 2 / e) / N := by
    rw [hγ]; unfold dd; rw [← hN, ← hk]; field_simp
  have h8 : n * (log e + log (k ^ 2 / e) / N) = n * log e + n / e - n * (γ * N) := by
    rw [h7]; ring
  rw [h8]
  have h9 : (n * k - n * e) / e = n / e := by rw [hk]; ring
  rw [h9] at hS
  have h10 : n * (γ * N) = γ * (2 * k ^ 2 * n) - 2 * e * (n * k) * γ + n * e ^ 2 * γ - γ * k * n := by
    rw [hN, hk]; ring
  rw [h10]
  nlinarith

/-- **Main theorem.** -/
theorem det_pow_le {k : ℕ} (hk : 2 ≤ k) (A : Matrix ι ι ℤ) (h01 : ∀ i j, A i j = 0 ∨ A i j = 1)
    (hrow : ∀ i, ∑ j, A i j = k) :
    |A.det| ^ (2 * (k ^ 2 - k + 1)) ≤
      ((k : ℤ) ^ 2 * ((k : ℤ) - 1) ^ (k ^ 2 - k)) ^ Fintype.card ι := by
  obtain ⟨m, rfl⟩ : ∃ m, k = m + 1 := ⟨k - 1, by omega⟩
  have hm : 1 ≤ m := by omega
  have hexp : (m + 1) ^ 2 - (m + 1) = m ^ 2 + m := by
    rw [show (m + 1) ^ 2 = m ^ 2 + m + (m + 1) by ring]; simp
  rw [hexp]
  rcases eq_or_ne A.det 0 with h | hdet
  · rw [h, abs_zero, zero_pow (by omega)]
    have : (0 : ℤ) ≤ (m : ℤ) := by positivity
    push_cast
    simp only [add_sub_cancel_right]
    positivity
  set B : Matrix ι ι ℝ := A.map (Int.cast) with hB
  have hBdet : B.det = (A.det : ℝ) := (Int.cast_det (R := ℝ) A).symm
  have he : (m : ℝ) = 1 ∨ 2 ≤ (m : ℝ) := by
    rcases hm.eq_or_lt with h | h
    · left; exact_mod_cast h.symm
    · right; exact_mod_cast h
  have hb := log_bound he B (fun i j => by
      rcases h01 i j with h | h
      · left; simp [hB, h]
      · right; simp [hB, h])
    (fun i => by have := hrow i; simp only [hB, map_apply]; exact_mod_cast this)
    (by rw [hBdet]; exact_mod_cast hdet)
  rw [hBdet] at hb
  have hm0 : (0 : ℝ) < m := by exact_mod_cast hm
  have hD : (0 : ℝ) < |(A.det : ℝ)| := abs_pos.mpr (by exact_mod_cast hdet)
  have key : |(A.det : ℝ)| ^ (2 * (m ^ 2 + m + 1)) ≤
      (((m : ℝ) + 1) ^ 2 * (m : ℝ) ^ (m ^ 2 + m)) ^ Fintype.card ι := by
    rw [← log_le_log_iff (by positivity) (by positivity), log_pow, log_pow,
      log_mul (by positivity) (by positivity), log_pow, log_pow]
    rw [log_div (by positivity) (by positivity), log_pow] at hb
    have hN0 : (0 : ℝ) < (m : ℝ) ^ 2 + m + 1 := by positivity
    have := mul_le_mul_of_nonneg_left hb hN0.le
    refine le_trans (le_of_eq ?_) (this.trans (le_of_eq ?_))
    · push_cast; ring
    · push_cast; field_simp; ring
  have : ((|A.det| ^ (2 * (m ^ 2 + m + 1)) : ℤ) : ℝ) ≤
      (((((m + 1 : ℕ) : ℤ) ^ 2 * (((m + 1 : ℕ) : ℤ) - 1) ^ (m ^ 2 + m)) ^ Fintype.card ι : ℤ) : ℝ) := by
    push_cast
    rw [← hBdet] at key
    simpa [hB] using key
  exact_mod_cast this

/-- The case `k = 3`: `|det A| ^ 7 ≤ 24 ^ n`. -/
theorem det_pow_seven_le (A : Matrix ι ι ℤ) (h01 : ∀ i j, A i j = 0 ∨ A i j = 1)
    (hrow : ∀ i, ∑ j, A i j = 3) : |A.det| ^ 7 ≤ 24 ^ Fintype.card ι := by
  have h := det_pow_le (k := 3) (by norm_num) A h01 (by simpa using hrow)
  norm_num at h
  have h2 : (|A.det| ^ 7) ^ 2 ≤ (24 ^ Fintype.card ι) ^ 2 := by
    rw [← pow_mul, ← pow_mul, mul_comm (Fintype.card ι), pow_mul (24 : ℤ)]
    norm_num
    rw [← abs_pow] at h ⊢
    simpa using h
  exact le_of_sq_le_sq h2 (by positivity)

end RowDet

#print axioms RowDet.det_pow_le
#print axioms RowDet.det_pow_seven_le
