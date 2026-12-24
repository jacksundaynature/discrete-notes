import Weight
import Spec
import Mathlib.Algebra.Order.Star.Real
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

/-!
# The determinant of a 0-1 matrix with at most `k n` ones, `k ≥ 8`

`|det A| ^ (2 N) ≤ (k² (k-1)^(k² - k)) ^ n`, `N = k² - k + 1`, for every 0-1 matrix of order `n`
with at most `k n` ones.
-/
open Matrix Finset Real

namespace RowDet
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

lemma eigenvalue_le_of_quad {M : Matrix ι ι ℝ} (hM : M.IsHermitian) {T : ℝ}
    (h : ∀ v : ι → ℝ, v ⬝ᵥ (M *ᵥ v) ≤ T * (v ⬝ᵥ v)) (i : ι) : hM.eigenvalues i ≤ T := by
  set w : ι → ℝ := ⇑(hM.eigenvectorBasis i) with hw
  have hmul : M *ᵥ w = hM.eigenvalues i • w := hM.mulVec_eigenvectorBasis i
  have hw0 : w ≠ 0 := by
    intro h
    apply hM.eigenvectorBasis.orthonormal.ne_zero i
    ext j
    exact congrFun h j
  have h1 := h w
  rw [hmul, dotProduct_smul, smul_eq_mul] at h1
  have h2 : 0 < w ⬝ᵥ w := by
    obtain ⟨j, hj⟩ := Function.ne_iff.mp hw0
    refine sum_pos' (fun j _ => mul_self_nonneg _) ⟨j, mem_univ j, mul_self_pos.mpr hj⟩
  exact le_of_mul_le_mul_right h1 h2

theorem log_bound_count {e : ℝ} (he : 7 ≤ e) (A : Matrix ι ι ℝ)
    (h01 : ∀ i j, A i j = 0 ∨ A i j = 1) (hrow : ∀ i, Deg e (∑ j, A i j))
    (hcol : ∀ j, Deg e (∑ i, A i j)) (hdet : A.det ≠ 0) :
    2 * log |A.det| ≤ Fintype.card ι * (log e + log ((e + 1) ^ 2 / e) / (e ^ 2 + e + 1))
      + s2 e * (∑ i, ∑ j, A i j - (e + 1) * Fintype.card ι) := by
  have he1 : 1 ≤ e := by linarith
  have h0 : 0 < e := by linarith
  have hg := ga_pos he1
  have hA0 : ∀ i j, 0 ≤ A i j := fun i j => by rcases h01 i j with h | h <;> simp [h]
  have hsq : ∀ i j, A i j * A i j = A i j := fun i j => by rcases h01 i j with h | h <;> simp [h]
  set r : ι → ℝ := fun i => ∑ j, A i j with hr
  set c : ι → ℝ := fun j => ∑ i, A i j with hc
  have hr0 : ∀ i, 0 < r i := fun i => (hrow i).pos he
  have hc0 : ∀ j, 0 < c j := fun j => (hcol j).pos he
  set x : ι → ℝ := fun i => wt e (r i) with hx
  set y : ι → ℝ := fun j => wt e (c j) with hy
  have hx0 : ∀ i, 0 < x i := fun i => wt_pos he (hr0 i)
  have hy0 : ∀ j, 0 < y j := fun j => wt_pos he (hc0 j)
  have hxr : ∀ i, r i * x i ≤ e + 1 := fun i => wt_le he (hrow i)
  have hyc : ∀ j, c j * y j ≤ e + 1 := fun j => wt_le he (hcol j)
  set n : ℝ := (Fintype.card ι : ℝ) with hn
  set ξ : ι → ℝ := fun i => √(x i) with hξ
  have hξ0 : ∀ i, 0 < ξ i := fun i => sqrt_pos.mpr (hx0 i)
  have hξ2 : ∀ i, ξ i * ξ i = x i := fun i => mul_self_sqrt (hx0 i).le
  set B : Matrix ι ι ℝ := diagonal ξ * A with hB
  have hBe : ∀ i j, B i j = ξ i * A i j := fun i j => by rw [hB, diagonal_mul]
  set M : Matrix ι ι ℝ := B * diagonal y * Bᵀ with hM
  have hMe : ∀ i l, M i l = ∑ j, ξ i * ξ l * (A i j * y j * A l j) := by
    intro i l; rw [hM, mul_apply]; simp only [mul_diagonal, transpose_apply, hBe]
    apply sum_congr rfl; intro j _; ring
  have hPSD : M.PosSemidef := by
    have := (PosSemidef.diagonal (n := ι) (d := y) (fun j => (hy0 j).le)).mul_mul_conjTranspose_same B
    simpa [hM, conjTranspose_eq_transpose_of_trivial] using this
  have hH := hPSD.isHermitian
  have hdetM : M.det = A.det ^ 2 * (∏ i, x i) * ∏ j, y j := by
    rw [hM, det_mul, det_mul, det_transpose, det_diagonal, hB, det_mul, det_diagonal]
    have : ∏ i, x i = (∏ i, ξ i) * ∏ i, ξ i := by
      rw [← prod_mul_distrib]; exact prod_congr rfl fun i _ => (hξ2 i).symm
    rw [this]; ring
  have hpx : (∏ i, x i) ≠ 0 := prod_ne_zero_iff.mpr fun i _ => (hx0 i).ne'
  have hpy : (∏ j, y j) ≠ 0 := prod_ne_zero_iff.mpr fun j _ => (hy0 j).ne'
  have hdetM0 : M.det ≠ 0 := by
    rw [hdetM]; exact mul_ne_zero (mul_ne_zero (pow_ne_zero _ hdet) hpx) hpy
  have hprod : M.det = ∏ i, hH.eigenvalues i := by simpa using hH.det_eq_prod_eigenvalues
  have hev0 : ∀ i, 0 < hH.eigenvalues i := by
    intro i
    refine lt_of_le_of_ne (hPSD.eigenvalues_nonneg i) (Ne.symm ?_)
    rw [hprod] at hdetM0
    exact prod_ne_zero_iff.mp hdetM0 i (mem_univ i)
  -- the largest eigenvalue
  have hev1 : ∀ i, hH.eigenvalues i ≤ (e + 1) ^ 2 := by
    apply eigenvalue_le_of_quad
    intro v
    have e1 : v ⬝ᵥ (M *ᵥ v) = ∑ j, y j * (∑ i, B i j * v i) ^ 2 := by
      rw [hM, ← mulVec_mulVec, ← mulVec_mulVec, dotProduct_mulVec, ← mulVec_transpose]
      simp only [dotProduct, mulVec_diagonal]
      apply sum_congr rfl; intro j _
      simp only [mulVec, dotProduct, transpose_apply]; ring
    have e2 : ∀ j, y j * (∑ i, B i j * v i) ^ 2 ≤ (e + 1) * ∑ i, A i j * (x i * v i ^ 2) := by
      intro j
      have h1 : (∑ i, B i j * v i) ^ 2 ≤ c j * ∑ i, A i j * (x i * v i ^ 2) := by
        have := sum_mul_sq_le_sq_mul_sq univ (fun i => A i j) (fun i => A i j * (ξ i * v i))
        have a1 : ∑ i, A i j * (A i j * (ξ i * v i)) = ∑ i, B i j * v i := by
          apply sum_congr rfl; intro i _; rw [hBe, ← mul_assoc, hsq]; ring
        have a2 : ∑ i, A i j ^ 2 = c j := sum_congr rfl fun i _ => by rw [pow_two, hsq]
        have a3 : ∑ i, (A i j * (ξ i * v i)) ^ 2 = ∑ i, A i j * (x i * v i ^ 2) := by
          apply sum_congr rfl; intro i _
          calc (A i j * (ξ i * v i)) ^ 2 = (A i j * A i j) * ((ξ i * ξ i) * v i ^ 2) := by ring
            _ = _ := by rw [hsq, hξ2]
        rwa [a1, a2, a3] at this
      have h2 : 0 ≤ ∑ i, A i j * (x i * v i ^ 2) := sum_nonneg fun i _ =>
        mul_nonneg (hA0 i j) (mul_nonneg (hx0 i).le (sq_nonneg _))
      calc y j * (∑ i, B i j * v i) ^ 2 ≤ y j * (c j * ∑ i, A i j * (x i * v i ^ 2)) :=
            mul_le_mul_of_nonneg_left h1 (hy0 j).le
        _ = (c j * y j) * ∑ i, A i j * (x i * v i ^ 2) := by ring
        _ ≤ _ := mul_le_mul_of_nonneg_right (hyc j) h2
    rw [e1]
    refine (sum_le_sum fun j _ => e2 j).trans ?_
    rw [← mul_sum, sum_comm]
    simp_rw [← sum_mul]
    have e3 : ∑ i, (∑ j, A i j) * (x i * v i ^ 2) ≤ (e + 1) * ∑ i, v i * v i := by
      rw [mul_sum]
      apply sum_le_sum; intro i _
      have := mul_le_mul_of_nonneg_right (hxr i) (mul_self_nonneg (v i))
      calc _ = (r i * x i) * (v i * v i) := by rw [hr]; ring
        _ ≤ _ := this
    calc _ ≤ (e + 1) * ((e + 1) * ∑ i, v i * v i) :=
          mul_le_mul_of_nonneg_left e3 (by linarith)
      _ = _ := by rw [dotProduct]; ring
  -- traces
  set P : ι → ℝ := fun i => x i * ∑ j, A i j * y j with hP
  set Q : ι → ℝ := fun j => y j * ∑ i, A i j * x i with hQ
  have hdiag : ∀ i, M i i = P i := by
    intro i; rw [hMe, ← mul_sum, hξ2, hP]; congr 1
    apply sum_congr rfl; intro j _; rw [mul_right_comm, hsq]
  have htr1 : ∑ i, hH.eigenvalues i = ∑ i, P i := by
    have : ∑ i, M i i = ∑ i, hH.eigenvalues i := by
      simpa [Matrix.trace] using hH.trace_eq_sum_eigenvalues
    rw [← this]; exact sum_congr rfl fun i _ => hdiag i
  have hPQ : ∑ i, P i = ∑ j, Q j := by
    simp only [hP, hQ, mul_sum]
    rw [sum_comm]
    apply sum_congr rfl; intro j _; apply sum_congr rfl; intro i _; ring
  have hrowsq : ∀ i, P i ^ 2 + ∑ l, ∑ j, x i * x l * (A i j * A l j * y j ^ 2)
      - ∑ j, A i j * (x i ^ 2 * y j ^ 2) ≤ ∑ l, M i l ^ 2 := by
    intro i
    have h1 : ∀ l, ∑ j, x i * x l * (A i j * A l j * y j ^ 2) ≤ M i l ^ 2 := by
      intro l
      rw [hMe]
      calc ∑ j, x i * x l * (A i j * A l j * y j ^ 2)
            = ∑ j, (ξ i * ξ l * (A i j * y j * A l j)) ^ 2 := by
            apply sum_congr rfl; intro j _
            calc x i * x l * (A i j * A l j * y j ^ 2)
                = (ξ i * ξ i) * (ξ l * ξ l) * ((A i j * A i j) * (A l j * A l j) * y j ^ 2) := by
                  rw [hξ2, hξ2, hsq, hsq]
              _ = _ := by ring
        _ ≤ _ := sum_sq_le_sq_sum_of_nonneg fun j _ =>
            mul_nonneg (mul_nonneg (hξ0 i).le (hξ0 l).le)
              (mul_nonneg (mul_nonneg (hA0 i j) (hy0 j).le) (hA0 l j))
    have h3 : ∑ j, x i * x i * (A i j * A i j * y j ^ 2) = ∑ j, A i j * (x i ^ 2 * y j ^ 2) := by
      apply sum_congr rfl; intro j _; rw [hsq]; ring
    rw [← add_sum_erase _ (fun l => ∑ j, x i * x l * (A i j * A l j * y j ^ 2)) (mem_univ i),
      ← add_sum_erase _ (fun l => M i l ^ 2) (mem_univ i)]
    have h4 := sum_le_sum fun l (_ : l ∈ univ.erase i) => h1 l
    simp only [h3, hdiag]
    linarith
  have htr2 : ∑ i, P i ^ 2 + ∑ j, Q j ^ 2 - ∑ i, ∑ j, A i j * (x i ^ 2 * y j ^ 2)
      ≤ ∑ i, hH.eigenvalues i ^ 2 := by
    rw [← trace_mul_self_eq hH]
    have h1 : (M * M).trace = ∑ i, ∑ l, M i l ^ 2 := by
      simp only [Matrix.trace, diag_apply, mul_apply]
      apply sum_congr rfl; intro i _; apply sum_congr rfl; intro l _
      have : M l i = M i l := by simpa using hH.apply i l
      rw [this]; ring
    have h2 := sum_le_sum fun i (_ : i ∈ univ) => hrowsq i
    rw [sum_sub_distrib, sum_add_distrib] at h2
    have h3 : ∑ i, ∑ l, ∑ j, x i * x l * (A i j * A l j * y j ^ 2) = ∑ j, Q j ^ 2 := by
      have : ∀ i, ∑ l, ∑ j, x i * x l * (A i j * A l j * y j ^ 2)
          = ∑ j, ∑ l, x i * x l * (A i j * A l j * y j ^ 2) := fun i => sum_comm
      simp_rw [this]
      rw [sum_comm]
      apply sum_congr rfl; intro j _
      have hQj : Q j = ∑ i, y j * (A i j * x i) := by rw [hQ]; simp only [mul_sum]
      rw [hQj, pow_two (∑ i, y j * (A i j * x i)), sum_mul_sum]
      apply sum_congr rfl; intro i _; apply sum_congr rfl; intro l _; ring
    rw [h1, ← h3]
    exact h2
  -- logarithms
  have hlogdet : 2 * log |A.det| + ∑ i, log (x i) + ∑ j, log (y j)
      = ∑ i, log (hH.eigenvalues i) := by
    rw [← log_prod fun i _ => (hev0 i).ne', ← hprod, hdetM,
      log_mul (mul_ne_zero (pow_ne_zero _ hdet) hpx) hpy, log_mul (pow_ne_zero _ hdet) hpx,
      log_prod fun j _ => (hx0 j).ne', log_prod fun j _ => (hy0 j).ne', log_pow, log_abs]
    norm_num
  have hS : ∑ i, log (hH.eigenvalues i) ≤
      n * log e + (∑ i, P i - n * e) / e
        - ga e * (∑ i, hH.eigenvalues i ^ 2 - 2 * e * ∑ i, P i + n * e ^ 2) := by
    refine (sum_le_sum fun i _ => log_le_quad he1 (hev0 i) (hev1 i)).trans (le_of_eq ?_)
    rw [sum_sub_distrib, sum_add_distrib, ← sum_div, ← mul_sum, sum_sub_distrib, htr1]
    have : ∀ i, (hH.eigenvalues i - e) ^ 2
        = hH.eigenvalues i ^ 2 - 2 * e * hH.eigenvalues i + e ^ 2 := fun i => by ring
    simp_rw [this]
    rw [sum_add_distrib, sum_sub_distrib, ← mul_sum, htr1]
    simp only [sum_const, card_univ, nsmul_eq_mul, ← hn]
    rfl
  -- the edge inequality, summed
  set K := (e + 1) / 2 * (s2 e + ga e - 1 / e) with hK
  set τ : ι → ℝ := fun i => r i * x i ^ 2 with hτ
  set σ : ι → ℝ := fun j => c j * y j ^ 2 with hσ
  have hE : ∑ i, ∑ j, A i j * EE e (r i) (c j) (x i) (y j) ≤ 0 :=
    sum_nonpos fun i _ => sum_nonpos fun j _ =>
      mul_nonpos_of_nonneg_of_nonpos (hA0 i j) (EE_nonpos he (hrow i) (hcol j))
  have hEs : ∑ i, ∑ j, A i j * EE e (r i) (c j) (x i) (y j)
      = (-(∑ i, log (x i)) + n * K + ga e * ∑ i, τ i ^ 2)
        + (-(∑ j, log (y j)) + n * K + ga e * ∑ j, σ j ^ 2)
        + (1 / e + 2 * ga e * e) * ∑ i, P i
        - 2 * ga e * (∑ i, τ i * P i + ∑ j, σ j * Q j)
        + ga e * ∑ i, ∑ j, A i j * (x i ^ 2 * y j ^ 2) - s2 e * ∑ i, ∑ j, A i j := by
    have f1 : ∀ f : ι → ℝ, ∑ i, ∑ j, A i j * (f i / r i) = ∑ i, f i := by
      intro f; apply sum_congr rfl; intro i _
      rw [← sum_mul]; exact mul_div_cancel₀ _ (hr0 i).ne'
    have f2 : ∀ f : ι → ℝ, ∑ i, ∑ j, A i j * (f j / c j) = ∑ j, f j := by
      intro f; rw [sum_comm]; apply sum_congr rfl; intro j _
      rw [← sum_mul]; exact mul_div_cancel₀ _ (hc0 j).ne'
    have f3 : ∑ i, ∑ j, A i j * (x i * y j) = ∑ i, P i := by
      apply sum_congr rfl; intro i _; rw [hP]; simp only [mul_sum]
      apply sum_congr rfl; intro j _; ring
    have f4 : ∑ i, ∑ j, A i j * (τ i * (x i * y j)) = ∑ i, τ i * P i := by
      apply sum_congr rfl; intro i _; rw [hP]; simp only [mul_sum]
      apply sum_congr rfl; intro j _; ring
    have f5 : ∑ i, ∑ j, A i j * (σ j * (x i * y j)) = ∑ j, σ j * Q j := by
      rw [sum_comm]; apply sum_congr rfl; intro j _; rw [hQ]; simp only [mul_sum]
      apply sum_congr rfl; intro i _; ring
    have g1 := f1 fun i => -log (x i) + K + ga e * τ i ^ 2
    have g2 := f2 fun j => -log (y j) + K + ga e * σ j ^ 2
    simp only [sum_add_distrib, sum_neg_distrib, sum_const, card_univ, nsmul_eq_mul, ← hn,
      ← mul_sum] at g1 g2
    rw [← g1, ← g2, ← f3, ← f4, ← f5]
    simp only [mul_sum, ← sum_add_distrib, ← sum_sub_distrib]
    apply sum_congr rfl; intro i _; apply sum_congr rfl; intro j _
    unfold EE
    ring
  rw [hEs] at hE
  have hPt : 2 * ∑ i, τ i * P i - ∑ i, τ i ^ 2 ≤ ∑ i, P i ^ 2 := by
    rw [mul_sum, ← sum_sub_distrib]
    apply sum_le_sum; intro i _; nlinarith [sq_nonneg (P i - τ i)]
  have hQt : 2 * ∑ j, σ j * Q j - ∑ j, σ j ^ 2 ≤ ∑ j, Q j ^ 2 := by
    rw [mul_sum, ← sum_sub_distrib]
    apply sum_le_sum; intro j _; nlinarith [sq_nonneg (Q j - σ j)]
  have h6 := mul_le_mul_of_nonneg_left htr2 hg.le
  have h61 := mul_le_mul_of_nonneg_left hPt hg.le
  have h62 := mul_le_mul_of_nonneg_left hQt hg.le
  have h7 : ga e * (e ^ 2 + e + 1) = 1 / e - log ((e + 1) ^ 2 / e) / (e ^ 2 + e + 1) := by
    unfold ga dd; field_simp
  have h8 : n * (log e + log ((e + 1) ^ 2 / e) / (e ^ 2 + e + 1))
      = n * log e + n / e - n * (ga e * (e ^ 2 + e + 1)) := by rw [h7]; ring
  have h9 : 2 * (n * K) = n * (e + 1) * s2 e + n * (e + 1) * ga e - n - n / e := by
    rw [hK]; field_simp; ring
  have h10 : (∑ i, P i - n * e) / e = 1 / e * ∑ i, P i - n := by field_simp
  rw [h8]
  rw [h10] at hS
  linarith

/-- **Main theorem.** -/
theorem det_pow_le_of_card {k : ℕ} (hk : 8 ≤ k) (A : Matrix ι ι ℤ)
    (h01 : ∀ i j, A i j = 0 ∨ A i j = 1) (hcount : ∑ i, ∑ j, A i j ≤ k * Fintype.card ι) :
    |A.det| ^ (2 * (k ^ 2 - k + 1)) ≤
      ((k : ℤ) ^ 2 * ((k : ℤ) - 1) ^ (k ^ 2 - k)) ^ Fintype.card ι := by
  obtain ⟨m, rfl⟩ : ∃ m, k = m + 1 := ⟨k - 1, by omega⟩
  have hm : 7 ≤ m := by omega
  have hexp : (m + 1) ^ 2 - (m + 1) = m ^ 2 + m := by
    rw [show (m + 1) ^ 2 = m ^ 2 + m + (m + 1) by ring]; simp
  rw [hexp]
  rcases eq_or_ne A.det 0 with h | hdet
  · rw [h, abs_zero, zero_pow (by omega)]
    have : (0 : ℤ) ≤ (m : ℤ) := by positivity
    push_cast
    simp only [add_sub_cancel_right]
    positivity
  have hA0 : ∀ i j, 0 ≤ A i j := fun i j => by rcases h01 i j with h | h <;> simp [h]
  have hdeg : ∀ z : ℤ, 1 ≤ z → Deg (m : ℝ) (z : ℝ) := by
    intro z hz
    unfold Deg
    have : (1 ≤ z ∧ (z = m ∨ z ≤ m - 1)) ∨ (z = m + 1 ∨ (m : ℤ) + 2 ≤ z) := by omega
    exact_mod_cast this
  have hr1 : ∀ i, 1 ≤ ∑ j, A i j := by
    intro i
    by_contra hlt
    apply hdet
    apply det_eq_zero_of_row_eq_zero i
    intro j
    have h1 : ∑ j, A i j = 0 := le_antisymm (by omega) (sum_nonneg fun j _ => hA0 i j)
    exact (sum_eq_zero_iff_of_nonneg fun j _ => hA0 i j).mp h1 j (mem_univ j)
  have hc1 : ∀ j, 1 ≤ ∑ i, A i j := by
    intro j
    by_contra hlt
    apply hdet
    apply det_eq_zero_of_column_eq_zero j
    intro i
    have h1 : ∑ i, A i j = 0 := le_antisymm (by omega) (sum_nonneg fun i _ => hA0 i j)
    exact (sum_eq_zero_iff_of_nonneg fun i _ => hA0 i j).mp h1 i (mem_univ i)
  set B : Matrix ι ι ℝ := A.map (Int.cast) with hB
  have hBdet : B.det = (A.det : ℝ) := (Int.cast_det (R := ℝ) A).symm
  have he : 7 ≤ (m : ℝ) := by exact_mod_cast hm
  have hb := log_bound_count he B (fun i j => by
      rcases h01 i j with h | h
      · left; simp [hB, h]
      · right; simp [hB, h])
    (fun i => by have := hdeg _ (hr1 i); simpa [hB] using this)
    (fun j => by have := hdeg _ (hc1 j); simpa [hB] using this)
    (by rw [hBdet]; exact_mod_cast hdet)
  rw [hBdet] at hb
  have hm0 : (0 : ℝ) < m := by linarith
  have hs : s2 (m : ℝ) * (∑ i, ∑ j, B i j - ((m : ℝ) + 1) * Fintype.card ι) ≤ 0 := by
    apply mul_nonpos_of_nonneg_of_nonpos
    · have := ga_pos (show 1 ≤ (m : ℝ) by linarith)
      unfold s2; positivity
    · have : ((∑ i, ∑ j, A i j : ℤ) : ℝ) ≤ (((m + 1 : ℕ) : ℤ) * (Fintype.card ι : ℤ) : ℤ) := by
        exact_mod_cast hcount
      push_cast at this
      simp only [hB, map_apply]
      linarith
  have hb2 := hb.trans (add_le_of_nonpos_right hs)
  have hD : (0 : ℝ) < |(A.det : ℝ)| := abs_pos.mpr (by exact_mod_cast hdet)
  have key : |(A.det : ℝ)| ^ (2 * (m ^ 2 + m + 1)) ≤
      (((m : ℝ) + 1) ^ 2 * (m : ℝ) ^ (m ^ 2 + m)) ^ Fintype.card ι := by
    rw [← log_le_log_iff (by positivity) (by positivity), log_pow, log_pow,
      log_mul (by positivity) (by positivity), log_pow, log_pow]
    rw [log_div (by positivity) (by positivity), log_pow] at hb2
    have hN0 : (0 : ℝ) < (m : ℝ) ^ 2 + m + 1 := by positivity
    have := mul_le_mul_of_nonneg_left hb2 hN0.le
    refine le_trans (le_of_eq ?_) (this.trans (le_of_eq ?_))
    · push_cast; ring
    · push_cast; field_simp; ring
  have : ((|A.det| ^ (2 * (m ^ 2 + m + 1)) : ℤ) : ℝ) ≤
      (((((m + 1 : ℕ) : ℤ) ^ 2 * (((m + 1 : ℕ) : ℤ) - 1) ^ (m ^ 2 + m)) ^ Fintype.card ι : ℤ) : ℝ) := by
    push_cast
    rw [← hBdet] at key
    simpa [hB] using key
  exact_mod_cast this

end RowDet

#print axioms RowDet.det_pow_le_of_card
