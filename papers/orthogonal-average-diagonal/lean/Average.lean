module
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.Basic.Real.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Positivity

@[expose] public noncomputable section
namespace AMR018
open Matrix Finset
abbrev Mat (d : ℕ) := Matrix (Fin d) (Fin d) ℝ
variable {d N : ℕ}

def Orth (U : Mat d) := Uᵀ * U = 1 ∧ U * Uᵀ = 1
def Δ (X : Mat d) : Mat d := diagonal fun j => X j j
def special (d : ℕ) : Mat d := Matrix.of fun j k =>
  if j = k then (j.val : ℝ) + 1 else if j < k then 1 else -1

def Mean (U : Fin N → Mat d) (X : Mat d) :=
  (N : ℝ)⁻¹ • (∑ i, U i * X * (U i)ᵀ) = Δ X

def Signs (d N : ℕ) := ∃ e : Fin N → Fin d → ℝ,
  (∀ i j, e i j = 1 ∨ e i j = -1) ∧
  ∀ j k, j ≠ k → ∑ i, e i j * e i k = 0

def Uniform (d N : ℕ) := ∃ U : Fin N → Mat d, (∀ i, Orth (U i)) ∧ ∀ X, Mean U X
def Works (N : ℕ) (X : Mat d) := ∃ U : Fin N → Mat d, (∀ i, Orth (U i)) ∧ Mean U X

lemma scaled (hN : 0 < N) (U : Fin N → Mat d) (X : Mat d) :
    Mean U X ↔ (∑ i, U i * X * (U i)ᵀ) = (N : ℝ) • Δ X := by
  have nz : (N : ℝ) ≠ 0 := by positivity
  unfold Mean
  constructor
  · intro h
    rw [← h, smul_inv_smul₀ nz]
  · intro h
    rw [h, inv_smul_smul₀ nz]

lemma dt (v : Fin d → ℝ) : (diagonal v)ᵀ = diagonal v := by
  ext j k
  by_cases h : j = k <;> simp [h, Ne.symm]

lemma entry (e : Fin N → Fin d → ℝ) (X : Mat d) (j k : Fin d) :
    (∑ i, diagonal (e i) * X * (diagonal (e i))ᵀ) j k =
      X j k * ∑ i, e i j * e i k := by
  rw [Matrix.sum_apply, Finset.mul_sum]
  apply sum_congr rfl
  intro i _
  rw [dt, Matrix.mul_diagonal, Matrix.diagonal_mul]
  ring

theorem signs_uniform (hN : 0 < N) (h : Signs d N) : Uniform d N := by
  obtain ⟨e,sg,ort⟩ := h
  have unit (i j) : e i j * e i j = 1 := by
    rw [← sq, sq_eq_one_iff]; exact sg i j
  refine ⟨fun i => diagonal (e i), ?_, ?_⟩
  · intro i
    unfold Orth
    rw [dt, and_self]
    change (diagonal (e i) : Mat d) * diagonal (e i) = 1
    ext j k
    rw [Matrix.diagonal_mul, Matrix.one_apply, Matrix.diagonal_apply]
    split
    · subst k; exact unit i j
    · simp
  · intro X
    rw [scaled hN]
    ext j k
    rw [entry, Matrix.smul_apply, smul_eq_mul]
    by_cases hj : j = k
    · subst k; simp [Δ, unit, mul_comm]
    · simp [Δ, Matrix.diagonal_apply_ne _ hj, ort _ _ hj]

lemma squares (M : Mat d) : trace (M * Mᵀ) = ∑ j, ∑ k, (M j k)^2 := by
  simp [trace, Matrix.mul_apply, sq]

lemma rigid (S : Mat d) (Y : Fin N → Mat d)
    (norm : ∀ i, trace (Y i * (Y i)ᵀ) = trace (S * Sᵀ))
    (avg : ∑ i, Y i = (N : ℝ) • S) : ∀ i, Y i = S := by
  have h : (∑ i, trace ((Y i - S) * (Y i - S)ᵀ)) = 0 := by
    simp only [transpose_sub, sub_mul, mul_sub, trace_sub, norm, sum_sub_distrib]
    have c₁ : (∑ i, trace (Y i * Sᵀ)) = (N : ℝ) * trace (S * Sᵀ) := by
      rw [← trace_sum, ← Finset.sum_mul, avg, smul_mul_assoc, trace_smul, smul_eq_mul]
    have c₂ : (∑ i, trace (S * (Y i)ᵀ)) = (N : ℝ) * trace (S * Sᵀ) := by
      rw [← trace_sum, ← Finset.mul_sum, ← transpose_sum, avg, transpose_smul,
        mul_smul_comm, trace_smul, smul_eq_mul]
    rw [c₁, c₂]
    simp
  simp_rw [squares] at h
  have z := (sum_eq_zero_iff_of_nonneg (fun i _ =>
    sum_nonneg fun j _ => sum_nonneg fun k _ => sq_nonneg ((Y i - S) j k))).mp h
  intro i
  ext j k
  have r := (sum_eq_zero_iff_of_nonneg (fun j _ =>
    sum_nonneg fun k _ => sq_nonneg ((Y i - S) j k))).mp (z i (mem_univ _))
  have a := (sum_eq_zero_iff_of_nonneg (fun k _ =>
    sq_nonneg ((Y i - S) j k))).mp (r j (mem_univ _)) k (mem_univ _)
  simpa [sub_eq_zero] using a

lemma fixed (hN : 0 < N) (U : Fin N → Mat d) (ort : ∀ i, Orth (U i))
    (avg : Mean U (special d)) :
    ∀ i, U i * Δ (special d) = Δ (special d) * U i := by
  let X := special d
  let S := Δ X
  have sym : X + Xᵀ = S + S := by
    ext j k
    rcases lt_trichotomy j k with h|h|h
    · simp [S, Δ, X, special, Function.swap, h, h.ne, h.ne', not_lt.mpr h.le]
    · subst k; simp [S, Δ]
    · simp [S, Δ, X, special, Function.swap, h, h.ne, h.ne', not_lt.mpr h.le]
  let Y := fun i => U i * S * (U i)ᵀ
  have av : (∑ i, Y i) = (N : ℝ) • S := by
    have ax := (scaled hN U X).mp avg
    have tr := congrArg Matrix.transpose ax
    rw [transpose_sum, transpose_smul, show (Δ X)ᵀ = S from dt _] at tr
    have e := congrArg₂ (· + ·) ax tr
    rw [← sum_add_distrib] at e
    have q (i) : U i * X * (U i)ᵀ + (U i * X * (U i)ᵀ)ᵀ = Y i + Y i := by
      rw [transpose_mul, transpose_mul, transpose_transpose, ← Matrix.mul_assoc,
          ← add_mul, ← mul_add, sym, mul_add, add_mul]
    simp_rw [q, sum_add_distrib] at e
    ext j k
    have eq := congrArg (fun M : Mat d => M j k) e
    simp only [Matrix.add_apply] at eq
    exact (show (∑ i, Y i) j k = ((N : ℝ) • Δ X) j k by linarith)
  have nm (i) : trace (Y i * (Y i)ᵀ) = trace (S * Sᵀ) := by
    unfold Y
    rw [transpose_mul, transpose_mul, transpose_transpose]
    simp only [Matrix.mul_assoc, ← Matrix.mul_assoc (U i)ᵀ (U i), (ort i).1, one_mul]
    rw [trace_mul_comm, Matrix.mul_assoc, Matrix.mul_assoc, (ort i).1, mul_one]
  intro i
  have h := congrArg (fun M : Mat d => M * U i) (rigid S Y nm av i)
  change U i * S * (U i)ᵀ * U i = S * U i at h
  rw [Matrix.mul_assoc, (ort i).1, mul_one] at h
  exact h


theorem test_signs (hN : 0 < N) (h : Works N (special d)) : Signs d N := by
  obtain ⟨U,ort,avg⟩ := h
  let e := fun i j => U i j j
  have diagU (i) : U i = diagonal (e i) := by
    ext j k
    by_cases ne : j = k
    · subst k; simp [e]
    rw [Matrix.diagonal_apply_ne _ ne]
    have c := congrArg (fun M : Mat d => M j k) (fixed hN U ort avg i)
    simp only [Δ, Matrix.mul_diagonal, Matrix.diagonal_mul, special, Matrix.of_apply,
      ite_true] at c
    have eq : U i j k * ((k.val : ℝ) - (j.val : ℝ)) = 0 := by linarith
    refine (mul_eq_zero.mp eq).resolve_right ?_
    intro he
    have v : k.val = j.val := by exact_mod_cast sub_eq_zero.mp he
    exact ne (Fin.ext v.symm)
  refine ⟨e, ?_, ?_⟩
  · intro i j
    have u := (ort i).1
    rw [diagU, dt] at u
    have c := congrArg (fun M : Mat d => M j j) u
    rw [← sq_eq_one_iff, sq]
    simpa [Matrix.diagonal_mul] using c
  · intro j k ne
    have a := (scaled hN U _).mp avg
    simp_rw [diagU] at a
    have eq := congrArg (fun M : Mat d => M j k) a
    simp only [entry, Matrix.smul_apply, Δ, Matrix.diagonal_apply_ne _ ne, smul_zero] at eq
    have nz : special d j k ≠ 0 := by
      by_cases hj : j < k <;> simp [special, ne, hj]
    exact (mul_eq_zero.mp eq).resolve_left nz

/-- The four equivalent conditions, with the additional openness assertion excluded. -/
theorem theorem1 (d N : ℕ) (hN : 0 < N) :
    (Signs d N ↔ Uniform d N) ∧
    (Uniform d N ↔ ∀ X : Mat d, Works N X) ∧
    ((∀ X : Mat d, Works N X) ↔ Works N (special d)) := by
  have ab := signs_uniform (d := d) hN
  have bc : Uniform d N → ∀ X : Mat d, Works N X := by
    rintro ⟨U,h,f⟩ X
    exact ⟨U,h,f X⟩
  have cd : (∀ X : Mat d, Works N X) → Works N (special d) := fun f => f _
  have da := test_signs (d := d) hN
  exact ⟨⟨ab,fun b => da (cd (bc b))⟩, ⟨bc,fun c => ab (da (cd c))⟩,
    ⟨cd,fun t => bc (ab (da t))⟩⟩

end AMR018
