import Mathlib.Data.Matrix.Mul
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic

/-! Combinatorial part of the equality case: direct sums of projective planes. -/
open Matrix Finset

namespace RowDet
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- `A` is, up to permutations of rows and columns, a direct sum of incidence matrices of projective
planes of order `k - 1` (for `k = 2`: of triangles `J₃ - I₃`). Rows and columns carry labels
(the blocks); ones occur only where the labels agree; every block has `k² - k + 1` rows and as many
columns; every row and column has `k` ones; two distinct rows of a block meet in exactly one column,
and two distinct columns of a block in exactly one row. -/
def IsPlaneSum (k : ℕ) (A : Matrix ι ι ℤ) : Prop :=
  ∃ f g : ι → ι,
    (∀ i j, A i j = 1 → f i = g j) ∧
    (∀ i, #{l | f l = f i} = k ^ 2 - k + 1) ∧
    (∀ j, #{m | g m = g j} = k ^ 2 - k + 1) ∧
    (∀ i, ∑ j, A i j = k) ∧ (∀ j, ∑ i, A i j = k) ∧
    (∀ i l, i ≠ l → f i = f l → ∑ j, A i j * A l j = 1) ∧
    (∀ j m, j ≠ m → g j = g m → ∑ i, A i j * A i m = 1)

omit [DecidableEq ι] in
lemma class_struct {N : ℤ} (C : ι → ι → ℤ) (h0 : ∀ i l, 0 ≤ C i l) (hs : ∀ i l, C i l = C l i)
    (hd : ∀ i, C i i = 1) (hr : ∀ i, ∑ l, C i l = N)
    (hsq : ∀ i l, ∑ m, C i m * C m l = N * C i l) :
    (∀ i l, C i l = 0 ∨ C i l = 1) ∧ (∀ i l m, C i l = 1 → C i m = 1 → C m l = 1) ∧
      ∀ i, (#{l | C i l = 1} : ℤ) = N := by
  have h01 : ∀ i l, C i l = 0 ∨ C i l = 1 := by
    intro i l
    have h1 : ∑ m, C i m * (C i m - 1) = 0 := by
      have := hsq i i
      simp_rw [hs _ i] at this
      simp_rw [mul_sub, mul_one]
      rw [sum_sub_distrib, this, hr, hd]; ring
    have h2 : ∀ m ∈ univ, 0 ≤ C i m * (C i m - 1) := by
      intro m _
      rcases (h0 i m).eq_or_lt with h | h
      · rw [← h]; simp
      · exact mul_nonneg (h0 i m) (by omega)
    rcases mul_eq_zero.mp ((sum_eq_zero_iff_of_nonneg h2).mp h1 l (mem_univ l)) with h | h
    · left; exact h
    · right; omega
  refine ⟨h01, ?_, ?_⟩
  · intro i l m hl hm
    have h1 : ∑ m, C i m * (1 - C m l) = 0 := by
      simp_rw [mul_sub, mul_one]
      rw [sum_sub_distrib, hsq, hr, hl]; ring
    have h2 : ∀ m ∈ univ, 0 ≤ C i m * (1 - C m l) := by
      intro m _
      rcases h01 m l with h | h <;> simp [h, h0 i m]
    have := (sum_eq_zero_iff_of_nonneg h2).mp h1 m (mem_univ m)
    rw [hm] at this
    omega
  · intro i
    rw [← hr i, card_filter]
    push_cast
    apply sum_congr rfl
    intro l _
    rcases h01 i l with h | h <;> simp [h]

/-- The shifted Gram matrix of the rows. -/
def gramC (e : ℤ) (A : Matrix ι ι ℤ) (i l : ι) : ℤ := ∑ j, A i j * A l j - if i = l then e else 0

/-- Matrix identity for `A Aᵀ` ⟹ class structure of the rows. -/
lemma gram_struct {e : ℤ} (A : Matrix ι ι ℤ) (h01 : ∀ i j, A i j = 0 ∨ A i j = 1)
    (hrow : ∀ i, ∑ j, A i j = e + 1) (hcol : ∀ j, ∑ i, A i j = e + 1)
    (hsq : (A * Aᵀ) * (A * Aᵀ) =
      (e + (e + 1) ^ 2) • (A * Aᵀ) - (e * (e + 1) ^ 2) • (1 : Matrix ι ι ℤ)) :
    (∀ i l, gramC e A i l = 0 ∨ gramC e A i l = 1) ∧
      (∀ i l m, gramC e A i l = 1 → gramC e A i m = 1 → gramC e A m l = 1) ∧
      ∀ i, (#{l | gramC e A i l = 1} : ℤ) = e ^ 2 + e + 1 := by
  have hA0 : ∀ i j, 0 ≤ A i j := fun i j => by rcases h01 i j with h | h <;> simp [h]
  have hP : ∀ i l, ∑ j, A i j * A l j = (A * Aᵀ) i l := fun i l => by simp [mul_apply]
  have hself : ∀ i, ∑ j, A i j * A i j = e + 1 := by
    intro i; rw [← hrow i]; apply sum_congr rfl; intro j _
    rcases h01 i j with h | h <;> simp [h]
  have hCM : ∀ i l, gramC e A i l = (A * Aᵀ - e • (1 : Matrix ι ι ℤ)) i l := by
    intro i l
    simp only [gramC, hP, Matrix.sub_apply, Matrix.smul_apply, Matrix.one_apply, smul_eq_mul]
    split_ifs <;> simp
  have hsq' : (A * Aᵀ - e • (1 : Matrix ι ι ℤ)) * (A * Aᵀ - e • (1 : Matrix ι ι ℤ)) =
      (e ^ 2 + e + 1) • (A * Aᵀ - e • (1 : Matrix ι ι ℤ)) := by
    rw [sub_mul, mul_sub, mul_sub, hsq]
    simp only [Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_one, Matrix.one_mul, smul_sub, smul_smul]
    module
  apply class_struct
  · intro i l
    unfold gramC
    split_ifs with h
    · subst h; rw [hself]; omega
    · rw [sub_zero]; exact sum_nonneg fun j _ => mul_nonneg (hA0 i j) (hA0 l j)
  · intro i l
    unfold gramC
    congr 1
    · exact sum_congr rfl fun j _ => mul_comm _ _
    · simp only [eq_comm]
  · intro i; unfold gramC; rw [hself]; simp
  · intro i
    unfold gramC
    rw [sum_sub_distrib, sum_comm]
    simp_rw [← mul_sum, hcol, ← sum_mul, hrow]
    simp; ring
  · intro i l
    simp_rw [hCM]
    rw [← mul_apply, hsq', Matrix.smul_apply, smul_eq_mul]

/-- From the two matrix identities to the block structure. -/
theorem isPlaneSum_of_sq {k : ℕ} (hk : 1 ≤ k) (A : Matrix ι ι ℤ) (h01 : ∀ i j, A i j = 0 ∨ A i j = 1)
    (hrow : ∀ i, ∑ j, A i j = k) (hcol : ∀ j, ∑ i, A i j = k)
    (hsq : (A * Aᵀ) * (A * Aᵀ) = (((k : ℤ) - 1) + (k : ℤ) ^ 2) • (A * Aᵀ)
      - (((k : ℤ) - 1) * (k : ℤ) ^ 2) • (1 : Matrix ι ι ℤ))
    (hsq' : (Aᵀ * A) * (Aᵀ * A) = (((k : ℤ) - 1) + (k : ℤ) ^ 2) • (Aᵀ * A)
      - (((k : ℤ) - 1) * (k : ℤ) ^ 2) • (1 : Matrix ι ι ℤ)) : IsPlaneSum k A := by
  have hN : ((k ^ 2 - k + 1 : ℕ) : ℤ) = ((k : ℤ) - 1) ^ 2 + ((k : ℤ) - 1) + 1 := by
    have : k ≤ k ^ 2 := by nlinarith
    push_cast [Nat.cast_sub this]; ring
  obtain ⟨hC01, hCt, hCn⟩ := gram_struct (e := (k : ℤ) - 1) A h01 (by simpa using hrow)
    (by simpa using hcol) (by simpa using hsq)
  obtain ⟨hD01, hDt, hDn⟩ := gram_struct (e := (k : ℤ) - 1) Aᵀ (fun i j => h01 j i)
    (by simpa using hcol) (by simpa using hrow) (by simpa using hsq')
  set C := gramC ((k : ℤ) - 1) A with hCdef
  set D := gramC ((k : ℤ) - 1) Aᵀ with hDdef
  have hA0 : ∀ i j, 0 ≤ A i j := fun i j => by rcases h01 i j with h | h <;> simp [h]
  have hself : ∀ i, C i i = 1 := by
    intro i
    have : ∑ j, A i j * A i j = k := by
      rw [← hrow i]; apply sum_congr rfl; intro j _
      rcases h01 i j with h | h <;> simp [h]
    simp [hCdef, gramC, this]
  have hsymm : ∀ i l, C i l = 1 → C l i = 1 := fun i l h => hCt i i l (hself i) h
  -- two rows with a common column are related
  have hshare : ∀ i l j, A i j = 1 → A l j = 1 → C i l = 1 := by
    intro i l j hi hl
    by_cases h : i = l
    · rw [h]; exact hself l
    · have h1 : 1 ≤ C i l := by
        simp only [hCdef, gramC, if_neg h, sub_zero]
        calc (1 : ℤ) = A i j * A l j := by rw [hi, hl]; rfl
          _ ≤ _ := single_le_sum (f := fun j => A i j * A l j)
            (fun j _ => mul_nonneg (hA0 i j) (hA0 l j)) (mem_univ j)
      rcases hC01 i l with h2 | h2 <;> omega
  let s : Setoid ι := ⟨fun i l => C i l = 1,
    ⟨hself, fun {i l} h => hsymm i l h, fun {i l m} h h' => hCt l m i h' (hsymm i l h)⟩⟩
  let f : ι → ι := fun i => (Quotient.mk s i).out
  have hf : ∀ i l, f i = f l ↔ C i l = 1 := by
    intro i l
    change (Quotient.mk s i).out = (Quotient.mk s l).out ↔ _
    rw [Quotient.out_inj, Quotient.eq]
    rfl
  have hex : ∀ j, ∃ i, A i j = 1 := by
    intro j
    by_contra h
    push Not at h
    have : ∑ i, A i j = 0 := sum_eq_zero fun i _ => (h01 i j).resolve_right (h i)
    rw [hcol] at this
    omega
  choose r hr using hex
  have hfg : ∀ i j, A i j = 1 → f i = f (r j) := fun i j h => (hf _ _).mpr (hshare i (r j) j h (hr j))
  have hrows : ∀ i, #{l | f l = f i} = k ^ 2 - k + 1 := by
    intro i
    have h1 := hCn i
    rw [← hN] at h1
    have h2 : ({l | f l = f i} : Finset ι) = ({l | C i l = 1} : Finset ι) := by
      ext l; simp only [mem_filter, mem_univ, true_and]; rw [eq_comm, hf]
    rw [h2]; exact_mod_cast h1
  have hcols : ∀ j, #{m | f (r m) = f (r j)} = k ^ 2 - k + 1 := by
    intro j
    have h1 : ∑ i with f i = f (r j), ∑ m, A i m = ∑ m with f (r m) = f (r j), ∑ i, A i m := by
      have hL : ∑ i with f i = f (r j), ∑ m, A i m
          = ∑ i, ∑ m, if f i = f (r j) then A i m else 0 := by
        rw [sum_filter]; apply sum_congr rfl; intro i _; split_ifs <;> simp
      have hR : ∑ m with f (r m) = f (r j), ∑ i, A i m
          = ∑ m, ∑ i, if f (r m) = f (r j) then A i m else 0 := by
        rw [sum_filter]; apply sum_congr rfl; intro i _; split_ifs <;> simp
      rw [hL, hR, sum_comm]
      apply sum_congr rfl; intro m _; apply sum_congr rfl; intro i _
      rcases h01 i m with h2 | h2
      · simp [h2]
      · rw [hfg i m h2]
    simp only [hrow, hcol, sum_const, nsmul_eq_mul] at h1
    rw [hrows (r j)] at h1
    have hk0 : (k : ℤ) ≠ 0 := by omega
    exact_mod_cast (mul_right_cancel₀ hk0 h1).symm
  have hD : ∀ j m, f (r j) = f (r m) → D j m = 1 := by
    intro j m h
    have hsub : ({m | D j m = 1} : Finset ι) ⊆ ({m | f (r m) = f (r j)} : Finset ι) := by
      intro m hm
      simp only [mem_filter, mem_univ, true_and] at hm ⊢
      by_cases hjm : j = m
      · rw [hjm]
      · simp only [hDdef, gramC, if_neg hjm, sub_zero, transpose_apply] at hm
        obtain ⟨i, -, hi⟩ := exists_ne_zero_of_sum_ne_zero (by rw [hm]; exact one_ne_zero)
        have h1 := (h01 i j).resolve_left (left_ne_zero_of_mul hi)
        have h2 := (h01 i m).resolve_left (right_ne_zero_of_mul hi)
        rw [← hfg i j h1, ← hfg i m h2]
    have hcard : #({m | f (r m) = f (r j)} : Finset ι) ≤ #({m | D j m = 1} : Finset ι) := by
      rw [hcols]
      have h1 := hDn j
      rw [← hN] at h1
      exact le_of_eq (by exact_mod_cast h1.symm)
    have := eq_of_subset_of_card_le hsub hcard
    have hm : m ∈ ({m | f (r m) = f (r j)} : Finset ι) := by simp [h]
    rw [← this] at hm
    simpa using hm
  refine ⟨f, fun j => f (r j), hfg, hrows, hcols, hrow, hcol, ?_, ?_⟩
  · intro i l hil h
    have := (hf i l).mp h
    simpa [hCdef, gramC, hil] using this
  · intro j m hjm h
    have := hD j m h
    simpa [hDdef, gramC, hjm] using this

/-- The block structure gives the matrix identity back. -/
theorem sq_of_isPlaneSum {k : ℕ} (hk : 1 ≤ k) (A : Matrix ι ι ℤ) (h01 : ∀ i j, A i j = 0 ∨ A i j = 1)
    (h : IsPlaneSum k A) : (∀ i, (A * Aᵀ) i i = k) ∧
    (A * Aᵀ) * (A * Aᵀ) = (((k : ℤ) - 1) + (k : ℤ) ^ 2) • (A * Aᵀ)
      - (((k : ℤ) - 1) * (k : ℤ) ^ 2) • (1 : Matrix ι ι ℤ) := by
  obtain ⟨f, g, hfg, hrows, -, hrow, -, hmeet, -⟩ := h
  have hN : ((k ^ 2 - k + 1 : ℕ) : ℤ) = (k : ℤ) ^ 2 - k + 1 := by
    have : k ≤ k ^ 2 := by nlinarith
    push_cast [Nat.cast_sub this]; ring
  obtain ⟨C, hC⟩ : ∃ C : Matrix ι ι ℤ, ∀ i l, C i l = if f i = f l then 1 else 0 :=
    ⟨fun i l => if f i = f l then 1 else 0, fun _ _ => rfl⟩
  have hdiag : ∀ i, (A * Aᵀ) i i = k := by
    intro i
    simp only [mul_apply, transpose_apply]
    rw [← hrow i]; apply sum_congr rfl; intro j _
    rcases h01 i j with h | h <;> simp [h]
  have hAC : A * Aᵀ = ((k : ℤ) - 1) • (1 : Matrix ι ι ℤ) + C := by
    ext i l
    by_cases hil : i = l
    · subst hil
      rw [hdiag, Matrix.add_apply, Matrix.smul_apply, one_apply_eq, hC, if_pos rfl, smul_eq_mul]; ring
    · simp only [mul_apply, transpose_apply, Matrix.add_apply, Matrix.smul_apply, one_apply_ne hil, hC]
      split_ifs with h
      · rw [hmeet i l hil h]; simp
      · rw [smul_zero, add_zero]
        apply sum_eq_zero
        intro j _
        rcases h01 i j with h1 | h1
        · simp [h1]
        · rcases h01 l j with h2 | h2
          · simp [h2]
          · exact absurd ((hfg i j h1).trans (hfg l j h2).symm) h
  have hCC : C * C = ((k : ℤ) ^ 2 - k + 1) • C := by
    ext i l
    simp only [mul_apply, Matrix.smul_apply, hC, smul_eq_mul, mul_ite, mul_one, mul_zero]
    split_ifs with h
    · rw [← hN, ← hrows i, card_filter]
      push_cast
      apply sum_congr rfl; intro m _
      by_cases h1 : f m = f i
      · simp [h1, h]
      · simp [h1, Ne.symm h1]
    · apply sum_eq_zero; intro m _
      split_ifs with h1 h2
      · exact absurd (h2.trans h1) h
      · rfl
      · rfl
  refine ⟨hdiag, ?_⟩
  rw [hAC, add_mul, mul_add, mul_add, hCC]
  simp only [Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_one, Matrix.one_mul, smul_add, smul_smul]
  module

end RowDet
