import RowDet
import EqScalar

/-!
# Equality in the determinant bound for constant row sums (logarithmic form)

The first part of the proof of `eq_case` repeats the computation in `RowDet.log_bound`; the new part
follows the equality through every inequality.
-/
open Matrix Finset Real

namespace RowDet
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- A real symmetric matrix whose eigenvalues are `a` or `b` satisfies `M² = (a+b) M - ab`. -/
lemma sq_eq_of_eigenvalues {M : Matrix ι ι ℝ} (hM : M.IsHermitian) {a b : ℝ}
    (h : ∀ i, hM.eigenvalues i = a ∨ hM.eigenvalues i = b) :
    M * M = (a + b) • M - (a * b) • (1 : Matrix ι ι ℝ) := by
  have hs := hM.spectral_theorem
  set D : Matrix ι ι ℝ := diagonal (RCLike.ofReal ∘ hM.eigenvalues) with hD
  have hDD : D * D = (a + b) • D - (a * b) • (1 : Matrix ι ι ℝ) := by
    rw [hD, diagonal_mul_diagonal]
    ext i j
    by_cases hij : i = j
    · subst hij
      rcases h i with h | h <;> simp [h] <;> ring
    · simp [hij]
  calc M * M = Unitary.conjStarAlgAut ℝ _ hM.eigenvectorUnitary (D * D) := by rw [map_mul, ← hs]
    _ = _ := by rw [hDD, map_sub, map_smul, map_smul, map_one, ← hs]

/-- Conversely `M² = (a+b) M - ab` forces every eigenvalue to be `a` or `b`. -/
lemma eigenvalues_of_sq_eq {M : Matrix ι ι ℝ} (hM : M.IsHermitian) {a b : ℝ}
    (h : M * M = (a + b) • M - (a * b) • (1 : Matrix ι ι ℝ)) (i : ι) :
    hM.eigenvalues i = a ∨ hM.eigenvalues i = b := by
  set w : ι → ℝ := ⇑(hM.eigenvectorBasis i) with hw
  have hmul : M *ᵥ w = hM.eigenvalues i • w := hM.mulVec_eigenvectorBasis i
  have hw0 : w ≠ 0 := by
    intro h
    apply hM.eigenvectorBasis.orthonormal.ne_zero i
    ext j
    exact congrFun h j
  have h1 : (M * M) *ᵥ w = (hM.eigenvalues i * hM.eigenvalues i) • w := by
    rw [← mulVec_mulVec, hmul, mulVec_smul, hmul, smul_smul]
  rw [h, sub_mulVec, smul_mulVec, smul_mulVec, one_mulVec, hmul] at h1
  obtain ⟨j, hj⟩ := Function.ne_iff.mp hw0
  have h2 := congrFun h1 j
  simp only [Pi.sub_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply] at h2 hj
  have h3 : ((hM.eigenvalues i - a) * (hM.eigenvalues i - b)) * w j = 0 := by linarith
  rcases mul_eq_zero.mp ((mul_eq_zero.mp h3).resolve_right hj) with h | h
  · left; linarith
  · right; linarith

/-- The linear arithmetic of the equality case. -/
lemma eq_arith {S X n k e γ E U L l : ℝ}
    (heq : 2 * X = n * l + n / e - (γ * (2 * k ^ 2 * n) - 2 * e * (n * k) * γ + n * e ^ 2 * γ - γ * k * n))
    (hdet : 2 * X + L = S)
    (hS : S ≤ n * l + n / e - γ * (E - 2 * e * (n * k) + n * e ^ 2))
    (hC : γ * k * (U - n) - L ≤ 0)
    (h6 : γ * (2 * k ^ 2 * n - k * U) ≤ γ * E) :
    n * l + n / e - γ * (E - 2 * e * (n * k) + n * e ^ 2) ≤ S ∧ 0 ≤ γ * k * (U - n) - L := by
  constructor <;> linarith

/-- Equality in `log_bound`: all column sums equal `k = e + 1`, and `A Aᵀ` has only the
eigenvalues `k - 1` and `k²`. -/
theorem eq_case {e : ℝ} (he : e = 1 ∨ 2 ≤ e) (A : Matrix ι ι ℝ)
    (h01 : ∀ i j, A i j = 0 ∨ A i j = 1) (hrow : ∀ i, ∑ j, A i j = e + 1) (hdet : A.det ≠ 0)
    (heq : 2 * log |A.det| = Fintype.card ι * (log e + log ((e + 1) ^ 2 / e) / (e ^ 2 + e + 1))) :
    (∀ j, ∑ i, A i j = e + 1) ∧
      (A * Aᵀ) * (A * Aᵀ) = (e + (e + 1) ^ 2) • (A * Aᵀ) - (e * (e + 1) ^ 2) • (1 : Matrix ι ι ℝ) := by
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
  have hSle : ∀ i ∈ univ, log (hH.eigenvalues i) ≤ log e + (hH.eigenvalues i - e) / e
      - dd e / (e ^ 2 + e + 1) ^ 2 * (hH.eigenvalues i - e) ^ 2 :=
    fun i _ => log_le_quad he1 (hev0 i) (hev1 i)
  have hSval : ∑ i, (log e + (hH.eigenvalues i - e) / e
      - dd e / (e ^ 2 + e + 1) ^ 2 * (hH.eigenvalues i - e) ^ 2) =
      n * log e + (n * k - n * e) / e
        - γ * (∑ i, hH.eigenvalues i ^ 2 - 2 * e * (n * k) + n * e ^ 2) := by
    rw [sum_sub_distrib, sum_add_distrib, ← sum_div, ← mul_sum, sum_sub_distrib, htr1]
    have : ∀ i, (hH.eigenvalues i - e) ^ 2
        = hH.eigenvalues i ^ 2 - 2 * e * hH.eigenvalues i + e ^ 2 := fun i => by ring
    simp_rw [this]
    rw [sum_add_distrib, sum_sub_distrib, ← mul_sum, htr1]
    simp only [sum_const, card_univ, nsmul_eq_mul, ← hn]
    rfl
  have hCle : ∀ j ∈ univ, γ * k * (u j - 1) - log (u j) ≤ (1 - γ * k) * (1 / u j - 1) :=
    fun j _ => col_ineq he (hu0 j) (huk j)
  have hCval : ∑ j, (1 - γ * k) * (1 / u j - 1) = 0 := by
    rw [← mul_sum, sum_sub_distrib]
    have : ∑ j, 1 / u j = n := by
      have h1 : ∀ j, 1 / u j = c j / k := fun j => by rw [hu]; simp
      simp_rw [h1]
      rw [← sum_div, hsumc]; field_simp
    rw [this]; simp [hn]
  have hS := sum_le_sum hSle
  have hC := sum_le_sum hCle
  have hS' := hS
  have hC' := hC
  rw [hSval] at hS'
  rw [hCval, sum_sub_distrib, ← mul_sum, sum_sub_distrib] at hC'
  simp only [sum_const, card_univ, nsmul_eq_mul, mul_one, ← hn] at hC'
  have h6 := mul_le_mul_of_nonneg_left htr2 hγ0.le
  have h7 : γ * N = 1 / e - log (k ^ 2 / e) / N := by
    rw [hγ]; unfold dd; rw [← hN, ← hk]; field_simp
  have h8 : n * (log e + log (k ^ 2 / e) / N) = n * log e + n / e - n * (γ * N) := by
    rw [h7]; ring
  have h9 : (n * k - n * e) / e = n / e := by rw [hk]; ring
  have h10 : n * (γ * N) = γ * (2 * k ^ 2 * n) - 2 * e * (n * k) * γ + n * e ^ 2 * γ - γ * k * n := by
    rw [hN, hk]; ring
  rw [h8, h10] at heq
  rw [h9] at hS'
  -- equality in both sums
  obtain ⟨hS2, hC2⟩ := eq_arith heq hlogdet hS' hC' h6
  have hSeq : ∑ i, log (hH.eigenvalues i) = ∑ i, (log e + (hH.eigenvalues i - e) / e
      - dd e / (e ^ 2 + e + 1) ^ 2 * (hH.eigenvalues i - e) ^ 2) := by
    apply le_antisymm hS
    rw [hSval, h9]
    exact hS2
  have hCeq : ∑ j, (γ * k * (u j - 1) - log (u j)) = ∑ j, (1 - γ * k) * (1 / u j - 1) := by
    apply le_antisymm hC
    rw [hCval, sum_sub_distrib, ← mul_sum, sum_sub_distrib]
    simp only [sum_const, card_univ, nsmul_eq_mul, mul_one, ← hn]
    exact hC2
  have hev : ∀ i, hH.eigenvalues i = e ∨ hH.eigenvalues i = k ^ 2 := fun i =>
    log_eq_quad he1 (hev0 i) (hev1 i) ((sum_eq_sum_iff_of_le hSle).mp hSeq i (mem_univ i))
  have hu1 : ∀ j, u j = 1 := fun j =>
    col_ineq_eq he (hu0 j) (huk j) ((sum_eq_sum_iff_of_le hCle).mp hCeq j (mem_univ j))
  have hMA : M = A * Aᵀ := by
    rw [hM, show u = 1 from funext hu1]; simp
  refine ⟨fun j => ?_, ?_⟩
  · have := huc j
    rw [hu1, one_mul] at this
    exact this
  · have := sq_eq_of_eigenvalues hH hev
    rw [hMA] at this
    exact this

/-- The converse, in logarithmic form. -/
theorem eq_of_sq {e : ℝ} (he : 1 ≤ e) (A : Matrix ι ι ℝ) (hdiag : ∀ i, (A * Aᵀ) i i = e + 1)
    (hsq : (A * Aᵀ) * (A * Aᵀ) =
      (e + (e + 1) ^ 2) • (A * Aᵀ) - (e * (e + 1) ^ 2) • (1 : Matrix ι ι ℝ)) :
    A.det ≠ 0 ∧
    2 * log |A.det| = Fintype.card ι * (log e + log ((e + 1) ^ 2 / e) / (e ^ 2 + e + 1)) := by
  have h0 : 0 < e := by linarith
  have hH : (A * Aᵀ).IsHermitian := by
    simpa [conjTranspose_eq_transpose_of_trivial] using isHermitian_mul_conjTranspose_self A
  have hev := eigenvalues_of_sq_eq hH hsq
  have hev0 : ∀ i, 0 < hH.eigenvalues i := fun i => by
    rcases hev i with h | h <;> rw [h] <;> positivity
  have hprod : A.det ^ 2 = ∏ i, hH.eigenvalues i := by
    have := hH.det_eq_prod_eigenvalues
    rw [det_mul, det_transpose, ← pow_two] at this
    simpa using this
  have hdet : A.det ≠ 0 := by
    intro h
    have := prod_pos fun i (_ : i ∈ univ) => hev0 i
    rw [← hprod, h] at this
    norm_num at this
  refine ⟨hdet, ?_⟩
  have h1 : 2 * log |A.det| = ∑ i, log (hH.eigenvalues i) := by
    rw [← log_prod fun i _ => (hev0 i).ne', ← hprod, log_pow, log_abs]; norm_num
  have h2 : ∀ i, log (hH.eigenvalues i) =
      log e + (hH.eigenvalues i - e) * (log ((e + 1) ^ 2 / e) / (e ^ 2 + e + 1)) := by
    intro i
    rcases hev i with h | h
    · rw [h]; ring
    · rw [h, show (e + 1) ^ 2 - e = e ^ 2 + e + 1 by ring, mul_div_cancel₀ _ (by positivity),
        log_div (by positivity) (by positivity)]
      ring
  have h3 : ∑ i, hH.eigenvalues i = Fintype.card ι * (e + 1) := by
    have h4 : (A * Aᵀ).trace = ∑ i, hH.eigenvalues i := by simpa using hH.trace_eq_sum_eigenvalues
    rw [← h4]
    simp only [Matrix.trace, diag_apply, hdiag, sum_const, card_univ, nsmul_eq_mul]
  rw [h1]
  simp_rw [h2]
  rw [sum_add_distrib, ← sum_mul, sum_sub_distrib, h3]
  simp only [sum_const, card_univ, nsmul_eq_mul]
  ring

end RowDet

#print axioms RowDet.eq_case
#print axioms RowDet.eq_of_sq
