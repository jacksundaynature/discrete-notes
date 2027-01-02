import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.LinearAlgebra.BilinearMap
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Data.Nat.Choose.Central
import Mathlib.Algebra.Order.Chebyshev
import Mathlib.Data.Nat.Factorial.BigOperators
import Mathlib.Algebra.Polynomial.Inductions
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Explicit Runge-Kutta methods of order 4k with variable steps: when has the energy decayed?

`run p L [h₁, …, h_N] u` is the result of `N` steps of sizes `h₁, …, h_N` of the Taylor method of
degree `p` for `u' = L u`, which is what every explicit `p`-stage Runge-Kutta method of linear order
`p` does for this equation; `B` is the inner product (a symmetric positive semidefinite form on a
real vector space) and `Diss B L c` says `⟨L u, u⟩ ≤ 0` and `‖L u‖ ≤ c ‖u‖`.

Main results: `energy_variable_steps`, `energy_wait_two`, `energy_wait` (the energy does not grow),
`energy_sharp`, `energy_wait_sharp` (it can grow beyond the limit) and `waiting_time` (the two
sides meet at one constant).
-/

open Finset Nat

namespace RKSteps

/-! ## Finite sums -/

lemma sum_ite_lt {M k : ℕ} (h : k ≤ M) (g : ℕ → ℝ) :
    ∑ i ∈ range M, (if i < k then g i else 0) = ∑ i ∈ range k, g i := by
  rw [← sum_filter]
  congr 1
  ext i; simp only [mem_filter, mem_range]; omega

lemma sum_box {M k : ℕ} (h : k ≤ M) (f : ℕ → ℕ → ℝ) :
    ∑ i ∈ range M, ∑ j ∈ range M, (if i < k ∧ j < k then f i j else 0)
      = ∑ i ∈ range k, ∑ j ∈ range k, f i j := by
  rw [← sum_ite_lt h (fun i => ∑ j ∈ range k, f i j)]
  refine sum_congr rfl fun i _ => ?_
  by_cases hi : i < k
  · simp only [hi, true_and, if_true]; exact sum_ite_lt h (f i)
  · simp [hi]

lemma sum_tri {M K : ℕ} (h : K ≤ M) (f : ℕ → ℕ → ℝ) :
    ∑ n ∈ range K, ∑ p ∈ antidiagonal n, f p.1 p.2
      = ∑ i ∈ range M, ∑ j ∈ range M, (if i + j < K then f i j else 0) := by
  rw [← sum_product', ← sum_filter]
  rw [← sum_fiberwise_of_maps_to (s := (range M ×ˢ range M).filter fun p => p.1 + p.2 < K)
    (t := range K) (g := fun p => p.1 + p.2)]
  · refine sum_congr rfl fun n hn => sum_congr ?_ fun _ _ => rfl
    ext ⟨a, b⟩
    simp only [mem_antidiagonal, mem_filter, mem_product, mem_range] at hn ⊢
    omega
  · intro p hp
    simp only [mem_filter, mem_product, mem_range] at hp ⊢
    exact hp.2

lemma peel (n : ℕ) (f : ℕ × ℕ → ℝ) :
    ∑ p ∈ antidiagonal (n + 2), f p
      = f (0, n + 2) + f (n + 2, 0) + ∑ p ∈ antidiagonal n, f (p.1 + 1, p.2 + 1) := by
  rw [Finset.Nat.sum_antidiagonal_succ, Finset.Nat.sum_antidiagonal_succ']
  ring

lemma sum_inv_factorial_le (M : ℕ) : ∑ i ∈ range M, (1 : ℝ) / (i ! : ℝ) ≤ 3 := by
  have key : ∀ n : ℕ, ∑ i ∈ range (n + 2), (1 : ℝ) / (i ! : ℝ) ≤ 3 - 1 / ((n + 1)! : ℝ) := by
    intro n
    induction n with
    | zero => norm_num [sum_range_succ]
    | succ n ih =>
      rw [sum_range_succ]
      have h1 : ((n + 2)! : ℝ) = (n + 2) * ((n + 1)! : ℝ) := by
        rw [Nat.factorial_succ (n + 1)]; push_cast; ring
      have h2 : (0 : ℝ) < ((n + 1)! : ℝ) := by positivity
      have h3 : 2 * (1 / ((n + 2)! : ℝ)) ≤ 1 / ((n + 1)! : ℝ) := by
        rw [h1, mul_one_div, div_le_div_iff₀ (by positivity) h2]
        have : (0 : ℝ) ≤ n := by positivity
        nlinarith
      have h4 : n + 1 + 1 = n + 2 := rfl
      rw [h4]
      linarith
  rcases M with _ | _ | n
  · norm_num
  · norm_num
  · have := key n
    have h2 : (0 : ℝ) ≤ 1 / ((n + 1)! : ℝ) := by positivity
    have h4 : n + 1 + 1 = n + 2 := rfl
    rw [h4]; linarith

/-! ## The identity behind the energy law -/

lemma full_eq (b d : ℕ → ℕ → ℝ) (hrec : ∀ i j, b (i + 1) j + b i (j + 1) = -d i j) (N : ℕ) :
    ∑ p ∈ antidiagonal (N + 1), 1 / ((p.1 ! : ℝ) * (p.2 ! : ℝ)) * b p.1 p.2
      = -∑ p ∈ antidiagonal N, d p.1 p.2 / ((p.1 ! : ℝ) * (p.2 ! : ℝ) * ((p.1 : ℝ) + p.2 + 1)) := by
  have hN : ((N : ℝ) + 1) ≠ 0 := by positivity
  have e1 : ∑ p ∈ antidiagonal (N + 1), 1 / ((p.1 ! : ℝ) * (p.2 ! : ℝ)) * b p.1 p.2
      = 1 / ((N : ℝ) + 1) * ∑ p ∈ antidiagonal (N + 1),
          ((p.1 : ℝ) * (1 / ((p.1 ! : ℝ) * (p.2 ! : ℝ)) * b p.1 p.2)
            + (p.2 : ℝ) * (1 / ((p.1 ! : ℝ) * (p.2 ! : ℝ)) * b p.1 p.2)) := by
    rw [mul_sum]
    refine sum_congr rfl fun p hp => ?_
    have : ((p.1 : ℝ) + p.2) = N + 1 := by
      have := mem_antidiagonal.1 hp; exact_mod_cast this
    rw [← add_mul, this]; field_simp
  rw [e1, sum_add_distrib, Finset.Nat.sum_antidiagonal_succ, Finset.Nat.sum_antidiagonal_succ']
  simp only [Nat.cast_zero, zero_mul, zero_add]
  rw [← sum_add_distrib, mul_sum, ← sum_neg_distrib]
  refine sum_congr rfl fun p hp => ?_
  have h1 : ((p.1 : ℝ) + p.2) = N := by
    have := mem_antidiagonal.1 hp; exact_mod_cast this
  have h2 := hrec p.1 p.2
  have h3 : d p.1 p.2 = -(b (p.1 + 1) p.2 + b p.1 (p.2 + 1)) := by linarith
  rw [h1, h3, Nat.factorial_succ, Nat.factorial_succ]
  have f1 : (p.1 ! : ℝ) ≠ 0 := by positivity
  have f2 : (p.2 ! : ℝ) ≠ 0 := by positivity
  push_cast
  field_simp

/-- Shifting lemma. -/
lemma shift (b d : ℕ → ℕ → ℝ) (hrec : ∀ i j, b (i + 1) j + b i (j + 1) = -d i j)
    (m : ℕ) (X : ℝ) (hX : ∀ l n, l ≤ m → m + 1 ≤ n → |d l n| ≤ X) (j0 : ℕ) (hj : m + 1 ≤ j0) :
    ∀ k i, i + k = m + 1 → |b i (j0 + k) - (-1) ^ k * b (m + 1) j0| ≤ k * X := by
  intro k
  induction k with
  | zero => intro i hi; simp at hi; simp [hi]
  | succ k ih =>
    intro i hi
    have h1 := ih (i + 1) (by omega)
    have h2 := hX i (j0 + k) (by omega) (by omega)
    have h3 := hrec i (j0 + k)
    have h4 : b i (j0 + (k + 1)) - (-1) ^ (k + 1) * b (m + 1) j0
        = -d i (j0 + k) - (b (i + 1) (j0 + k) - (-1) ^ k * b (m + 1) j0) := by
      have : b i (j0 + (k + 1)) = -d i (j0 + k) - b (i + 1) (j0 + k) := by
        rw [← h3]; ring_nf
      rw [this, pow_succ]; ring
    rw [h4]
    calc |-d i (j0 + k) - (b (i + 1) (j0 + k) - (-1) ^ k * b (m + 1) j0)|
        ≤ |-d i (j0 + k)| + |b (i + 1) (j0 + k) - (-1) ^ k * b (m + 1) j0| := abs_sub _ _
      _ ≤ X + k * X := by rw [abs_neg]; exact add_le_add h2 h1
      _ = ((k + 1 : ℕ) : ℝ) * X := by push_cast; ring

/-- The same for the middle term, which ends at a bracket. -/
lemma shift_mid (b d : ℕ → ℕ → ℝ) (hb : ∀ i j, b i j = b j i)
    (hrec : ∀ i j, b (i + 1) j + b i (j + 1) = -d i j)
    (m : ℕ) (X : ℝ) (hX : ∀ l n, l ≤ m → m + 1 ≤ n → |d l n| ≤ X) :
    ∀ k i, i + k = m → |b i (m + 1 + k) + (-1) ^ k * (d m m / 2)| ≤ k * X := by
  intro k
  induction k with
  | zero =>
    intro i hi
    simp at hi; subst hi
    have h3 := hrec i i
    rw [hb (i + 1) i] at h3
    have : b i (i + 1 + 0) + (-1) ^ 0 * (d i i / 2) = 0 := by simp; linarith
    rw [this]; simp
  | succ k ih =>
    intro i hi
    have h1 := ih (i + 1) (by omega)
    have h2 := hX i (m + 1 + k) (by omega) (by omega)
    have h3 := hrec i (m + 1 + k)
    have h4 : b i (m + 1 + (k + 1)) + (-1) ^ (k + 1) * (d m m / 2)
        = -d i (m + 1 + k) - (b (i + 1) (m + 1 + k) + (-1) ^ k * (d m m / 2)) := by
      have : b i (m + 1 + (k + 1)) = -d i (m + 1 + k) - b (i + 1) (m + 1 + k) := by
        rw [← h3]; ring_nf
      rw [this, pow_succ]; ring
    rw [h4]
    calc |-d i (m + 1 + k) - (b (i + 1) (m + 1 + k) + (-1) ^ k * (d m m / 2))|
        ≤ |-d i (m + 1 + k)| + |b (i + 1) (m + 1 + k) + (-1) ^ k * (d m m / 2)| := abs_sub _ _
      _ ≤ X + k * X := by rw [abs_neg]; exact add_le_add h2 h1
      _ = ((k + 1 : ℕ) : ℝ) * X := by push_cast; ring


/-! ## The Hilbert matrix as a sum of squares -/

/-- Coefficients of the square decomposition of the Hilbert matrix. -/
noncomputable def al (k i : ℕ) : ℝ :=
  (∏ l ∈ range k, ((i : ℝ) - l)) / ∏ l ∈ range (k + 1), ((i : ℝ) + l + 1)

lemma al_partial (i j K : ℕ) :
    ∑ k ∈ range K, (2 * (k : ℝ) + 1) * (al k i * al k j)
      = (1 - (∏ l ∈ range K, ((i : ℝ) - l)) * (∏ l ∈ range K, ((j : ℝ) - l))
          / ((∏ l ∈ range K, ((i : ℝ) + l + 1)) * ∏ l ∈ range K, ((j : ℝ) + l + 1)))
        / ((i : ℝ) + j + 1) := by
  induction K with
  | zero => simp
  | succ K ih =>
    rw [sum_range_succ, ih]
    unfold al
    simp only [prod_range_succ]
    have h1 : (∏ l ∈ range K, ((i : ℝ) + l + 1)) ≠ 0 :=
      prod_ne_zero_iff.2 fun l _ => by positivity
    have h2 : (∏ l ∈ range K, ((j : ℝ) + l + 1)) ≠ 0 :=
      prod_ne_zero_iff.2 fun l _ => by positivity
    have h3 : ((i : ℝ) + K + 1) ≠ 0 := by positivity
    have h4 : ((j : ℝ) + K + 1) ≠ 0 := by positivity
    have h5 : ((i : ℝ) + j + 1) ≠ 0 := by positivity
    generalize (∏ l ∈ range K, ((i : ℝ) + l + 1)) = a at *
    generalize (∏ l ∈ range K, ((j : ℝ) + l + 1)) = b at *
    generalize (∏ l ∈ range K, ((i : ℝ) - l)) = c at *
    generalize (∏ l ∈ range K, ((j : ℝ) - l)) = e at *
    field_simp
    ring

lemma al_eq_zero {k i : ℕ} (h : i < k) : al k i = 0 := by
  unfold al
  rw [prod_eq_zero (mem_range.2 h) (sub_self _), zero_div]

lemma al_sum {i m : ℕ} (j : ℕ) (hi : i < m + 1) :
    ∑ k ∈ range (m + 1), (2 * (k : ℝ) + 1) * (al k i * al k j) = 1 / ((i : ℝ) + j + 1) := by
  rw [al_partial, prod_eq_zero (mem_range.2 hi) (sub_self _)]
  simp

lemma al_diag (m : ℕ) : al m m = (m ! : ℝ) * (m ! : ℝ) / ((2 * m + 1)! : ℝ) := by
  unfold al
  have h1 : (∏ l ∈ range m, ((m : ℝ) - l)) = (m ! : ℝ) := by
    rw [← Nat.descFactorial_self, Nat.descFactorial_eq_prod_range]
    push_cast
    refine prod_congr rfl fun l hl => ?_
    rw [Nat.cast_sub (mem_range.1 hl).le]
  have h2 : (m ! : ℝ) * (∏ l ∈ range (m + 1), ((m : ℝ) + l + 1)) = ((2 * m + 1)! : ℝ) := by
    have := Nat.factorial_mul_ascFactorial m (m + 1)
    rw [Nat.ascFactorial_eq_prod_range] at this
    have e : m + (m + 1) = 2 * m + 1 := by ring
    rw [e] at this
    rw [← this]; push_cast
    congr 1
    refine prod_congr rfl fun l _ => by ring
  have h3 : (m ! : ℝ) ≠ 0 := by positivity
  have h4 : (∏ l ∈ range (m + 1), ((m : ℝ) + l + 1)) ≠ 0 :=
    prod_ne_zero_iff.2 fun l _ => by positivity
  rw [h1, ← h2]
  field_simp

/-- The last pivot equals `1 / (binom(2m, m) (2m+1)!)`. -/
lemma pivot (m : ℕ) : (2 * (m : ℝ) + 1) * (al m m / (m ! : ℝ)) ^ 2
      = 1 / ((Nat.choose (2 * m) m : ℝ) * ((2 * m + 1)! : ℝ)) := by
  have h3 : (m ! : ℝ) ≠ 0 := by positivity
  have h5 : ((2 * m)! : ℝ) ≠ 0 := by positivity
  have hc : (Nat.choose (2 * m) m : ℝ) * (m ! : ℝ) * (m ! : ℝ) = ((2 * m)! : ℝ) := by
    have := Nat.choose_mul_factorial_mul_factorial (show m ≤ 2 * m by omega)
    have e : 2 * m - m = m := by omega
    rw [e] at this; exact_mod_cast this
  have hf : ((2 * m + 1)! : ℝ) = (2 * (m : ℝ) + 1) * ((2 * m)! : ℝ) := by
    rw [Nat.factorial_succ]; push_cast; ring
  have hc' : (Nat.choose (2 * m) m : ℝ) = ((2 * m)! : ℝ) / ((m ! : ℝ) * (m ! : ℝ)) := by
    rw [← hc]; field_simp
  rw [al_diag, hf, hc']
  have : (2 * (m : ℝ) + 1) ≠ 0 := by positivity
  field_simp

/-! ## Semidefinite forms -/

structure PSD {E : Type*} [AddCommGroup E] [Module ℝ E] (D : E →ₗ[ℝ] E →ₗ[ℝ] ℝ) : Prop where
  symm : ∀ u v, D u v = D v u
  nonneg : ∀ u, 0 ≤ D u u

section
variable {E : Type*} [AddCommGroup E] [Module ℝ E] {D : E →ₗ[ℝ] E →ₗ[ℝ] ℝ}

lemma PSD.abs_le (h : PSD D) {μ : ℝ} (hμ : 0 < μ) (v w : E) :
    |D v w| ≤ μ * D v v + D w w / (4 * μ) := by
  have h1 := h.nonneg ((2 * μ) • v + w)
  have h2 := h.nonneg ((2 * μ) • v - w)
  simp only [map_add, map_sub, map_smul, LinearMap.add_apply, LinearMap.sub_apply,
    LinearMap.smul_apply, smul_eq_mul, h.symm w v] at h1 h2
  have k1 : -(D v w) - μ * D v v ≤ D w w / (4 * μ) := by
    rw [le_div_iff₀ (by positivity)]; nlinarith
  have k2 : D v w - μ * D v v ≤ D w w / (4 * μ) := by
    rw [le_div_iff₀ (by positivity)]; nlinarith
  rw [_root_.abs_le]; constructor <;> linarith

lemma hilbert_sq (D : E →ₗ[ℝ] E →ₗ[ℝ] ℝ) (w : ℕ → E) (m : ℕ) :
    ∑ i ∈ range (m + 1), ∑ j ∈ range (m + 1),
        D (w i) (w j) / ((i ! : ℝ) * (j ! : ℝ) * ((i : ℝ) + j + 1))
      = ∑ k ∈ range (m + 1), (2 * (k : ℝ) + 1) *
          D (∑ i ∈ range (m + 1), (al k i / (i ! : ℝ)) • w i)
            (∑ i ∈ range (m + 1), (al k i / (i ! : ℝ)) • w i) := by
  simp only [map_sum, LinearMap.sum_apply, map_smul, LinearMap.smul_apply, smul_eq_mul, mul_sum]
  rw [sum_comm]
  conv_rhs => rw [sum_comm]
  refine sum_congr rfl fun j hj => ?_
  conv_rhs => rw [sum_comm]
  refine sum_congr rfl fun i hi => ?_
  have h := al_sum (i := i) (m := m) j (mem_range.1 hi)
  have e : D (w i) (w j) / ((i ! : ℝ) * (j ! : ℝ) * ((i : ℝ) + j + 1))
      = (D (w i) (w j) / ((i ! : ℝ) * (j ! : ℝ))) * (1 / ((i : ℝ) + j + 1)) := by
    rw [mul_one_div, div_div]
  rw [e, ← h, mul_sum]
  refine sum_congr rfl fun k _ => ?_
  ring
end

/-- A triangular change of vectors is bounded below, with a constant that does not depend on the
space, the form or the vectors. -/
lemma coercive.{u} (T : ℕ → ℕ → ℝ) (h0 : ∀ k i, i < k → T k i = 0) (h1 : ∀ k, T k k ≠ 0) (n : ℕ) :
    ∃ κ : ℝ, 0 < κ ∧ ∀ (E : Type u) [AddCommGroup E] [Module ℝ E] (D : E →ₗ[ℝ] E →ₗ[ℝ] ℝ),
      PSD D → ∀ w : ℕ → E, κ * ∑ i ∈ range n, D (w i) (w i)
        ≤ ∑ k ∈ range n, D (∑ i ∈ range n, T k i • w i) (∑ i ∈ range n, T k i • w i) := by
  induction n with
  | zero => exact ⟨1, one_pos, by intros; simp⟩
  | succ n ih =>
    obtain ⟨κ, hκ, H⟩ := ih
    set t := T n n ^ 2 with ht
    have htpos : 0 < t := by have := h1 n; positivity
    set S := ∑ k ∈ range n, T k n ^ 2 with hS
    have hSnn : 0 ≤ S := sum_nonneg fun _ _ => by positivity
    -- constant
    set M := 2 / κ + (2 * S / κ + 1) / t with hM
    have hMpos : 0 < M := by positivity
    refine ⟨1 / M, by positivity, ?_⟩
    intro E _ _ D hD w
    have last : ∑ i ∈ range (n + 1), T n i • w i = T n n • w n := by
      rw [sum_range_succ, sum_eq_zero, zero_add]
      intro i hi; rw [h0 n i (mem_range.1 hi), zero_smul]
    have hw := H E D hD w
    set Dn := D (w n) (w n) with hDn
    have hDn0 : 0 ≤ Dn := hD.nonneg _
    set V := fun k => ∑ i ∈ range (n + 1), T k i • w i with hV
    have hVk : ∀ k, D (∑ i ∈ range n, T k i • w i) (∑ i ∈ range n, T k i • w i)
        ≤ 2 * D (V k) (V k) + 2 * (T k n ^ 2 * Dn) := by
      intro k
      have e : ∑ i ∈ range n, T k i • w i = V k - T k n • w n := by
        simp only [hV, sum_range_succ]; abel
      have p := hD.nonneg (V k + T k n • w n)
      rw [e]
      simp only [map_add, map_sub, map_smul, LinearMap.add_apply, LinearMap.sub_apply,
        LinearMap.smul_apply, smul_eq_mul, hD.symm (w n) (V k)] at p ⊢
      nlinarith
    set Q := ∑ k ∈ range n, D (V k) (V k) with hQ
    have hQ0 : 0 ≤ Q := sum_nonneg fun _ _ => hD.nonneg _
    have s1 : κ * ∑ i ∈ range n, D (w i) (w i) ≤ 2 * Q + 2 * (S * Dn) := by
      refine hw.trans ((sum_le_sum fun k _ => hVk k).trans ?_)
      rw [sum_add_distrib, ← mul_sum, ← mul_sum, ← sum_mul]
    have s2 : D (V n) (V n) = t * Dn := by
      have : V n = T n n • w n := last
      rw [this]
      simp only [map_smul, LinearMap.smul_apply, smul_eq_mul]; ring
    change 1 / M * ∑ i ∈ range (n + 1), D (w i) (w i) ≤ ∑ k ∈ range (n + 1), D (V k) (V k)
    rw [sum_range_succ, sum_range_succ, s2, one_div_mul_eq_div, div_le_iff₀ hMpos]
    have s3 : ∑ i ∈ range n, D (w i) (w i) ≤ (2 * Q + 2 * (S * Dn)) / κ := by
      rw [le_div_iff₀ hκ]; linarith
    have s4 : (Q + t * Dn) * M = (2 * Q + 2 * (S * Dn)) / κ + Dn
        + (2 * (t * Dn) / κ + Q * ((2 * S / κ + 1) / t)) := by
      rw [hM]; field_simp; ring
    have s5 : 0 ≤ 2 * (t * Dn) / κ + Q * ((2 * S / κ + 1) / t) := by positivity
    rw [s4]; linarith


/-! ## The energy inequality for real sequences

`b i j` stands for `⟨xⁱu, xʲu⟩` and `d i j` for the bracket `-⟨xⁱ⁺¹u, xʲu⟩ - ⟨xⁱu, xʲ⁺¹u⟩`. -/

set_option maxHeartbeats 1000000 in
lemma energy_real (b d : ℕ → ℕ → ℝ) (hb : ∀ i j, b i j = b j i) (hd : ∀ i j, d i j = d j i)
    (hrec : ∀ i j, b (i + 1) j + b i (j + 1) = -d i j)
    (m : ℕ) (hm : Even m) (hm2 : 2 ≤ m) (X Z : ℝ) (hX0 : 0 ≤ X) (hZ0 : 0 ≤ Z)
    (hX : ∀ l n, l ≤ m → m + 1 ≤ n → |d l n| ≤ X)
    (hZ : ∀ i j, m + 1 ≤ i → m + 2 ≤ j → |b i j| ≤ Z)
    (r : ℕ → ℝ) (M : ℕ) (hM : 2 * m + 3 ≤ M) (η s : ℝ)
    (hr0 : ∀ k, 0 ≤ r k) (hr1 : ∀ k, r k ≤ 1 / (k ! : ℝ))
    (hr : ∀ k, k ≤ 2 * m → r k = 1 / (k ! : ℝ))
    (hrη : r (2 * m + 1) = 1 / ((2 * m + 1)! : ℝ) - η)
    (hrs : r (2 * m + 2) = 1 / ((2 * m + 2)! : ℝ) - (η - s)) :
    ∑ i ∈ range M, ∑ j ∈ range M, r i * r j * b i j
      ≤ b 0 0 - ∑ i ∈ range (m + 1), ∑ j ∈ range (m + 1),
            d i j / ((i ! : ℝ) * (j ! : ℝ) * ((i : ℝ) + j + 1))
        + η * d m m - 2 * s * b (m + 1) (m + 1)
        + ((2 * (m : ℝ) + 2) ^ 2 + 6 * m + 2) * X + 9 * ((m + 1) * X + Z) := by
  have fac1 : ∀ k : ℕ, 1 / (k ! : ℝ) ≤ 1 := fun k => by
    rw [div_le_one (by positivity)]; exact_mod_cast Nat.one_le_iff_ne_zero.2 (Nat.factorial_ne_zero k)
  have hη0 : 0 ≤ η := by have := hr1 (2 * m + 1); linarith
  have hη1 : η ≤ 1 := by have := hr0 (2 * m + 1); have := fac1 (2 * m + 1); linarith
  have hs0 : 0 ≤ η - s := by have := hr1 (2 * m + 2); linarith
  have hs1 : η - s ≤ 1 := by have := hr0 (2 * m + 2); have := fac1 (2 * m + 2); linarith
  -- bounds for the far entries
  have far : ∀ i j, i ≤ j → 2 * m + 3 ≤ i + j → |b i j| ≤ (m + 1) * X + Z := by
    intro i j hij hs
    by_cases hi : m + 1 ≤ i
    · have := hZ i j hi (by omega)
      have : 0 ≤ ((m : ℝ) + 1) * X := by positivity
      linarith
    · have h := shift b d hrec m X hX (i + j - (m + 1)) (by omega) (m + 1 - i) i (by omega)
      have e : i + j - (m + 1) + (m + 1 - i) = j := by omega
      rw [e] at h
      have h2 := hZ (m + 1) (i + j - (m + 1)) le_rfl (by omega)
      have h3 : |(-1 : ℝ) ^ (m + 1 - i) * b (m + 1) (i + j - (m + 1))| ≤ Z := by
        rw [abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul]; exact h2
      have h4 : ((m + 1 - i : ℕ) : ℝ) * X ≤ (m + 1) * X := by
        apply mul_le_mul_of_nonneg_right _ hX0
        have : m + 1 - i ≤ m + 1 := by omega
        exact_mod_cast this
      have h5 := abs_add_le (b i j - (-1) ^ (m + 1 - i) * b (m + 1) (i + j - (m + 1)))
        ((-1) ^ (m + 1 - i) * b (m + 1) (i + j - (m + 1)))
      rw [sub_add_cancel] at h5
      linarith
  set G : ℝ := (m + 1) * X + Z with hG
  have hG0 : 0 ≤ G := by positivity
  have far' : ∀ i j, 2 * m + 3 ≤ i + j → |b i j| ≤ G := by
    intro i j h
    rcases le_total i j with h1 | h1
    · exact far i j h1 h
    · rw [hb]; exact far j i h1 (by omega)
  -- splitting
  have split : ∑ i ∈ range M, ∑ j ∈ range M, r i * r j * b i j
      = ∑ n ∈ range (2 * m + 3), ∑ p ∈ antidiagonal n, r p.1 * r p.2 * b p.1 p.2
        + ∑ i ∈ range M, ∑ j ∈ range M, (if i + j < 2 * m + 3 then 0 else r i * r j * b i j) := by
    rw [sum_tri hM (fun i j => r i * r j * b i j), ← sum_add_distrib]
    refine sum_congr rfl fun i _ => ?_
    rw [← sum_add_distrib]
    refine sum_congr rfl fun j _ => ?_
    split_ifs <;> simp
  have rem : ∑ i ∈ range M, ∑ j ∈ range M, (if i + j < 2 * m + 3 then 0 else r i * r j * b i j)
      ≤ 9 * G := by
    have h1 : ∑ i ∈ range M, ∑ j ∈ range M, (if i + j < 2 * m + 3 then 0 else r i * r j * b i j)
        ≤ ∑ i ∈ range M, ∑ j ∈ range M, (1 / (i ! : ℝ)) * (1 / (j ! : ℝ)) * G := by
      refine sum_le_sum fun i _ => sum_le_sum fun j _ => ?_
      split_ifs with h
      · positivity
      · calc r i * r j * b i j ≤ r i * r j * G :=
              mul_le_mul_of_nonneg_left ((le_abs_self _).trans (far' i j (by omega)))
                (mul_nonneg (hr0 i) (hr0 j))
          _ ≤ (1 / (i ! : ℝ)) * (1 / (j ! : ℝ)) * G :=
              mul_le_mul_of_nonneg_right
                (mul_le_mul (hr1 i) (hr1 j) (hr0 j) (by positivity)) hG0
    have h2 : ∑ i ∈ range M, ∑ j ∈ range M, (1 / (i ! : ℝ)) * (1 / (j ! : ℝ)) * G
        = (∑ i ∈ range M, 1 / (i ! : ℝ)) * (∑ j ∈ range M, 1 / (j ! : ℝ)) * G := by
      rw [sum_mul_sum, sum_mul]
      refine sum_congr rfl fun i _ => by rw [sum_mul]
    have h3 := sum_inv_factorial_le M
    have h4 : 0 ≤ ∑ i ∈ range M, 1 / (i ! : ℝ) := sum_nonneg fun _ _ => by positivity
    rw [h2] at h1
    refine h1.trans (mul_le_mul_of_nonneg_right ?_ hG0)
    nlinarith
  -- the low part
  set g : ℕ × ℕ → ℝ := fun p =>
    (r p.1 * r p.2 - 1 / ((p.1 ! : ℝ) * (p.2 ! : ℝ))) * b p.1 p.2 with hg
  have r0 : r 0 = 1 := by rw [hr 0 (by omega)]; simp
  have r1 : r 1 = 1 := by rw [hr 1 (by omega)]; simp
  have g0 : ∀ i j, i ≤ 2 * m → j ≤ 2 * m → g (i, j) = 0 := by
    intro i j hi hj
    simp only [hg, hr i hi, hr j hj]
    rw [one_div_mul_one_div, sub_self, zero_mul]
  have low : ∑ n ∈ range (2 * m + 3), ∑ p ∈ antidiagonal n, r p.1 * r p.2 * b p.1 p.2
      = b 0 0 + ∑ N ∈ range (2 * m + 2),
          ∑ p ∈ antidiagonal (N + 1), 1 / ((p.1 ! : ℝ) * (p.2 ! : ℝ)) * b p.1 p.2
        + (∑ p ∈ antidiagonal (2 * m + 1), g p + ∑ p ∈ antidiagonal (2 * m + 2), g p) := by
    rw [sum_range_succ']
    have e1 : ∀ N, ∑ p ∈ antidiagonal (N + 1), r p.1 * r p.2 * b p.1 p.2
        = ∑ p ∈ antidiagonal (N + 1), 1 / ((p.1 ! : ℝ) * (p.2 ! : ℝ)) * b p.1 p.2
          + ∑ p ∈ antidiagonal (N + 1), g p := by
      intro N; rw [← sum_add_distrib]; refine sum_congr rfl fun p _ => by simp only [hg]; ring
    simp only [e1]
    rw [sum_add_distrib]
    have e2 : ∑ N ∈ range (2 * m + 2), ∑ p ∈ antidiagonal (N + 1), g p
        = ∑ p ∈ antidiagonal (2 * m + 1), g p + ∑ p ∈ antidiagonal (2 * m + 2), g p := by
      rw [sum_range_succ, sum_range_succ, sum_eq_zero, zero_add]
      intro N hN
      refine sum_eq_zero fun p hp => ?_
      have := mem_antidiagonal.1 hp; have := mem_range.1 hN
      exact g0 p.1 p.2 (by omega) (by omega)
    rw [e2]; simp [r0]; ring
  -- corrections
  have c1 : ∑ p ∈ antidiagonal (2 * m + 1), g p = -(2 * η * b 0 (2 * m + 1)) := by
    obtain ⟨q, hq⟩ : ∃ q, 2 * m + 1 = q + 2 := ⟨2 * m - 1, by omega⟩
    rw [hq, peel, sum_eq_zero, add_zero, ← hq]
    · simp only [hg, r0, hrη, hb (2 * m + 1) 0]; simp; ring
    · intro p hp
      have := mem_antidiagonal.1 hp
      exact g0 _ _ (by omega) (by omega)
  have c2 : ∑ p ∈ antidiagonal (2 * m + 2), g p
      = -(2 * (η - s) * b 0 (2 * m + 2)) - 2 * η * b 1 (2 * m + 1) := by
    obtain ⟨q, hq⟩ : ∃ q, 2 * m = q + 2 := ⟨2 * m - 2, by omega⟩
    have hz : ∑ p ∈ antidiagonal q, g (p.1 + 1 + 1, p.2 + 1 + 1) = 0 := by
      refine sum_eq_zero fun p hp => ?_
      have := mem_antidiagonal.1 hp
      exact g0 _ _ (by omega) (by omega)
    rw [peel, hq, peel q (fun p => g (p.1 + 1, p.2 + 1)), hz, ← hq]
    simp only [hg, r0, r1, zero_add, hrη, hrs, hb (2 * m + 1) 1, hb (2 * m + 2) 0]
    simp; ring
  -- the exponential part
  have hH : ∑ N ∈ range (2 * m + 2),
        ∑ p ∈ antidiagonal (N + 1), 1 / ((p.1 ! : ℝ) * (p.2 ! : ℝ)) * b p.1 p.2
      ≤ -∑ i ∈ range (m + 1), ∑ j ∈ range (m + 1),
            d i j / ((i ! : ℝ) * (j ! : ℝ) * ((i : ℝ) + j + 1)) + (2 * (m : ℝ) + 2) ^ 2 * X := by
    simp only [full_eq b d hrec]
    rw [sum_neg_distrib,
      sum_tri (M := 2 * m + 2) le_rfl
        (fun i j => d i j / ((i ! : ℝ) * (j ! : ℝ) * ((i : ℝ) + j + 1))),
      ← sum_box (M := 2 * m + 2) (by omega)
        (fun i j => d i j / ((i ! : ℝ) * (j ! : ℝ) * ((i : ℝ) + j + 1)))]
    have t : ∀ i j, (if i < m + 1 ∧ j < m + 1 then
            d i j / ((i ! : ℝ) * (j ! : ℝ) * ((i : ℝ) + j + 1)) else 0)
          ≤ (if i + j < 2 * m + 2 then
            d i j / ((i ! : ℝ) * (j ! : ℝ) * ((i : ℝ) + j + 1)) else 0) + X := by
      intro i j
      have q1 : ∀ v : ℝ, |v| ≤ X → -X ≤ v / ((i ! : ℝ) * (j ! : ℝ) * ((i : ℝ) + j + 1)) := by
        intro v hv
        have D1 : (1 : ℝ) ≤ (i ! : ℝ) * (j ! : ℝ) * ((i : ℝ) + j + 1) := by
          have a1 : (1 : ℝ) ≤ (i ! : ℝ) := by exact_mod_cast Nat.one_le_iff_ne_zero.2 (Nat.factorial_ne_zero i)
          have a2 : (1 : ℝ) ≤ (j ! : ℝ) := by exact_mod_cast Nat.one_le_iff_ne_zero.2 (Nat.factorial_ne_zero j)
          have a3 : (1 : ℝ) ≤ (i : ℝ) + j + 1 := by
            have : (0 : ℝ) ≤ (i : ℝ) + j := by positivity
            linarith
          have a4 := one_le_mul_of_one_le_of_one_le a1 a2
          exact one_le_mul_of_one_le_of_one_le a4 a3
        have hv' := (_root_.abs_le.1 hv).1
        rw [le_div_iff₀ (by linarith)]
        nlinarith
      by_cases h1 : i < m + 1 ∧ j < m + 1
      · rw [if_pos h1, if_pos (by omega)]; linarith
      · rw [if_neg h1]
        by_cases h2 : i + j < 2 * m + 2
        · rw [if_pos h2]
          have : |d i j| ≤ X := by
            by_cases h3 : i < m + 1
            · exact hX i j (by omega) (by omega)
            · rw [hd]; exact hX j i (by omega) (by omega)
          linarith [q1 _ this]
        · rw [if_neg h2]; linarith
    have tt := sum_le_sum fun i (_ : i ∈ range (2 * m + 2)) =>
      sum_le_sum fun j (_ : j ∈ range (2 * m + 2)) => t i j
    simp only [sum_add_distrib, sum_const, card_range, nsmul_eq_mul] at tt
    push_cast at tt
    have : (2 * (m : ℝ) + 2) * ((2 * m + 2) * X) = (2 * (m : ℝ) + 2) ^ 2 * X := by ring
    linarith
  -- the shifted corner terms
  have hme : (-1 : ℝ) ^ m = 1 := hm.neg_one_pow
  have b1 := shift_mid b d hb hrec m X hX m 0 (by omega)
  rw [hme, one_mul, show m + 1 + m = 2 * m + 1 by ring] at b1
  have b2 := shift b d hrec m X hX (m + 1) le_rfl (m + 1) 0 (by omega)
  rw [pow_succ, hme, show m + 1 + (m + 1) = 2 * m + 2 by ring] at b2
  have b3 := shift b d hrec m X hX (m + 1) le_rfl m 1 (by omega)
  rw [hme, show m + 1 + m = 2 * m + 1 by ring] at b3
  push_cast at b2
  have b1' := (_root_.abs_le.1 b1).1
  have b2' := (_root_.abs_le.1 b2).1
  have b3' := (_root_.abs_le.1 b3).1
  have hmX : 0 ≤ (m : ℝ) * X := by positivity
  have k1 : -(2 * η * b 0 (2 * m + 1)) ≤ η * d m m + 2 * (m * X) := by nlinarith
  have k2 : -(2 * (η - s) * b 0 (2 * m + 2))
      ≤ 2 * (η - s) * b (m + 1) (m + 1) + 2 * ((m + 1) * X) := by nlinarith
  have k3 : -(2 * η * b 1 (2 * m + 1)) ≤ -(2 * η * b (m + 1) (m + 1)) + 2 * (m * X) := by nlinarith
  rw [split, low, c1, c2]
  rw [hG] at rem
  linarith

open Polynomial

/-! ## Dissipative operators -/

/-- `B` is a symmetric positive semidefinite form (the inner product), `B (L u) u ≤ 0`, and
`c` bounds `L`: `‖L u‖ ≤ c ‖u‖`. -/
structure Diss {E : Type*} [AddCommGroup E] [Module ℝ E]
    (B : E →ₗ[ℝ] E →ₗ[ℝ] ℝ) (L : E →ₗ[ℝ] E) (c : ℝ) : Prop where
  symm : ∀ u v, B u v = B v u
  nonneg : ∀ u, 0 ≤ B u u
  diss : ∀ u, B (L u) u ≤ 0
  bdd : ∀ u, B (L u) (L u) ≤ c ^ 2 * B u u

section
variable {E : Type*} [AddCommGroup E] [Module ℝ E] {B : E →ₗ[ℝ] E →ₗ[ℝ] ℝ} {L : E →ₗ[ℝ] E} {c : ℝ}

/-- The bracket `[v, w] = -⟨L v, w⟩ - ⟨v, L w⟩`. -/
def br (B : E →ₗ[ℝ] E →ₗ[ℝ] ℝ) (L : E →ₗ[ℝ] E) : E →ₗ[ℝ] E →ₗ[ℝ] ℝ :=
  -(B.comp L) - B.compl₂ L

lemma br_apply (v w : E) : br B L v w = -B (L v) w - B v (L w) := by
  simp [br, LinearMap.sub_apply, LinearMap.neg_apply, LinearMap.compl₂_apply]

lemma Diss.psd (h : Diss B L c) : PSD B := ⟨h.symm, h.nonneg⟩

lemma Diss.br_psd (h : Diss B L c) : PSD (br B L) := by
  refine ⟨fun u v => ?_, fun u => ?_⟩
  · rw [br_apply, br_apply, h.symm (L u) v, h.symm u (L v)]; ring
  · rw [br_apply, h.symm u (L u)]; linarith [h.diss u]

lemma Diss.br_le (h : Diss B L c) (hc : 0 < c) (v : E) : br B L v v ≤ 2 * c * B v v := by
  have h1 := h.nonneg (L v + c • v)
  have h2 := h.bdd v
  simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul,
    h.symm v (L v)] at h1
  rw [br_apply, h.symm v (L v)]
  have h3 : 0 ≤ c * (2 * (B (L v) v) + 2 * c * B v v) := by nlinarith
  have := nonneg_of_mul_nonneg_right h3 hc
  linarith
end

set_option maxHeartbeats 1000000 in
/-- **Core estimate.** One polynomial whose coefficients agree with those of the exponential up to
degree `2m`, with defects `η`, `η - s` in degrees `2m+1`, `2m+2`. -/
theorem core.{u} (m : ℕ) (hm : Even m) (hm2 : 2 ≤ m) (ε s₀ : ℝ) (hε : 0 < ε) (hs₀ : 0 < s₀) :
    ∃ lam : ℝ, 0 < lam ∧ ∀ (E : Type u) [AddCommGroup E] [Module ℝ E]
      (B : E →ₗ[ℝ] E →ₗ[ℝ] ℝ) (L : E →ₗ[ℝ] E), Diss B L lam →
      ∀ (r : ℕ → ℝ) (M : ℕ) (η s : ℝ), 2 * m + 3 ≤ M →
        (∀ k, 0 ≤ r k) → (∀ k, r k ≤ 1 / (k ! : ℝ)) →
        (∀ k, k ≤ 2 * m → r k = 1 / (k ! : ℝ)) →
        r (2 * m + 1) = 1 / ((2 * m + 1)! : ℝ) - η →
        r (2 * m + 2) = 1 / ((2 * m + 2)! : ℝ) - (η - s) →
        (Nat.choose (2 * m) m : ℝ) * (((2 * m + 1)! : ℝ) * η) ≤ 1 - ε → s₀ ≤ s →
        ∀ u : E, B (∑ k ∈ range M, r k • (L ^ k) u) (∑ k ∈ range M, r k • (L ^ k) u) ≤ B u u := by
  obtain ⟨κ, hκ, H⟩ := coercive.{u} (fun k i => al k i / (i ! : ℝ))
    (fun k i h => by simp [al_eq_zero h])
    (fun k => by
      have : al k k ≠ 0 := by rw [al_diag]; positivity
      positivity) (m + 1)
  set K : ℝ := ((2 * (m : ℝ) + 2) ^ 2 + 6 * m + 2) + 9 * (m + 1) with hK
  have hKpos : 0 < K := by positivity
  set μ : ℝ := ε * κ / K with hμ
  have hμpos : 0 < μ := by positivity
  set W : ℝ := K / (2 * μ) + 9 with hW
  have hWpos : 0 < W := by positivity
  refine ⟨min 1 (2 * s₀ / W), by positivity, ?_⟩
  set c : ℝ := min 1 (2 * s₀ / W) with hc
  have hcpos : 0 < c := by positivity
  have hc1 : c ≤ 1 := min_le_left _ _
  have hcW : c * W ≤ 2 * s₀ := by
    have : c ≤ 2 * s₀ / W := min_le_right _ _
    rwa [le_div_iff₀ hWpos] at this
  intro E _ _ B L hD r M η s hM hr0 hr1 hr hrη hrs hη hs u
  set w : ℕ → E := fun n => (L ^ n) u with hw
  have hLw : ∀ n, L (w n) = w (n + 1) := fun n => by
    change L ((L ^ n) u) = (L ^ (n + 1)) u
    rw [_root_.pow_succ', Module.End.mul_apply]
  set D := br B L with hDdef
  have hP : PSD D := hD.br_psd
  set A : ℝ := ∑ i ∈ range (m + 1), D (w i) (w i) with hA
  have hA0 : 0 ≤ A := sum_nonneg fun _ _ => hP.nonneg _
  set Y : ℝ := B (w (m + 1)) (w (m + 1)) with hY
  have hY0 : 0 ≤ Y := hD.nonneg _
  have step : ∀ n, B (w (n + 1)) (w (n + 1)) ≤ c ^ 2 * B (w n) (w n) := fun n => by
    rw [← hLw]; exact hD.bdd _
  have hc2 : c ^ 2 ≤ 1 := by nlinarith
  have n1 : ∀ n, m + 1 ≤ n → B (w n) (w n) ≤ Y := by
    intro n hn
    induction n, hn using Nat.le_induction with
    | base => exact le_rfl
    | succ n hn ih =>
      have := step n; have := hD.nonneg (w n); nlinarith
  have n2 : ∀ n, m + 2 ≤ n → B (w n) (w n) ≤ c ^ 2 * Y := by
    intro n hn
    obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
    exact (step k).trans (mul_le_mul_of_nonneg_left (n1 k (by omega)) (by positivity))
  have hX : ∀ l n, l ≤ m → m + 1 ≤ n → |D (w l) (w n)| ≤ μ * A + c * Y / (2 * μ) := by
    intro l n hl hn
    refine (hP.abs_le hμpos _ _).trans ?_
    have a1 : D (w l) (w l) ≤ A :=
      single_le_sum (f := fun i => D (w i) (w i)) (fun i _ => hP.nonneg _)
        (mem_range.2 (by omega))
    have a2 : D (w n) (w n) ≤ 2 * c * Y :=
      (hD.br_le hcpos _).trans (mul_le_mul_of_nonneg_left (n1 n hn) (by positivity))
    have a3 : D (w n) (w n) / (4 * μ) ≤ c * Y / (2 * μ) := by
      rw [div_le_div_iff₀ (by positivity) (by positivity)]; nlinarith
    have := mul_le_mul_of_nonneg_left a1 hμpos.le
    linarith
  have hZ : ∀ i j, m + 1 ≤ i → m + 2 ≤ j → |B (w i) (w j)| ≤ c * Y := by
    intro i j hi hj
    refine (hD.psd.abs_le (show (0 : ℝ) < c / 2 by positivity) _ _).trans ?_
    have a1 := mul_le_mul_of_nonneg_left (n1 i hi) (show (0 : ℝ) ≤ c / 2 by positivity)
    have a2 : B (w j) (w j) / (4 * (c / 2)) ≤ c / 2 * Y := by
      rw [div_le_iff₀ (by positivity)]; have := n2 j hj; nlinarith
    linarith
  have hX0 : 0 ≤ μ * A + c * Y / (2 * μ) := by positivity
  have main := energy_real (fun i j => B (w i) (w j)) (fun i j => D (w i) (w j))
    (fun i j => hD.symm _ _) (fun i j => hP.symm _ _)
    (fun i j => by simp only [hDdef, br_apply, hLw]; ring)
    m hm hm2 _ _ hX0 (by positivity : (0 : ℝ) ≤ c * Y) hX hZ r M hM η s hr0 hr1 hr hrη hrs
  have expand : B (∑ k ∈ range M, r k • (L ^ k) u) (∑ k ∈ range M, r k • (L ^ k) u)
      = ∑ i ∈ range M, ∑ j ∈ range M, r i * r j * B (w i) (w j) := by
    simp only [map_sum, LinearMap.sum_apply, map_smul, LinearMap.smul_apply, smul_eq_mul, hw]
    rw [sum_comm]
    refine sum_congr rfl fun i _ => ?_
    try rw [mul_sum]
    refine sum_congr rfl fun j _ => ?_
    rw [hD.symm ((L ^ j) u) ((L ^ i) u)]; ring
  rw [expand]
  have w0 : B (w 0) (w 0) = B u u := by simp [hw]
  -- the quadratic form of the exponential part
  set HH : ℝ := ∑ i ∈ range (m + 1), ∑ j ∈ range (m + 1),
      D (w i) (w j) / ((i ! : ℝ) * (j ! : ℝ) * ((i : ℝ) + j + 1)) with hHH
  have hsq := hilbert_sq D w m
  rw [← hHH] at hsq
  set V : ℕ → E := fun k => ∑ i ∈ range (m + 1), (al k i / (i ! : ℝ)) • w i with hV
  have hsq' : HH = ∑ k ∈ range (m + 1), (2 * (k : ℝ) + 1) * D (V k) (V k) := hsq
  have H1 : κ * A ≤ HH := by
    refine (H E D hP w).trans ?_
    rw [hsq']
    refine sum_le_sum fun k _ => ?_
    have := hP.nonneg (V k)
    have hk : (0 : ℝ) ≤ k := by positivity
    change D (V k) (V k) ≤ _
    nlinarith
  have hVm : V m = (al m m / (m ! : ℝ)) • w m := by
    simp only [hV]
    rw [sum_range_succ, sum_eq_zero, zero_add]
    intro i hi; rw [al_eq_zero (mem_range.1 hi)]; simp
  have H2 : 1 / ((Nat.choose (2 * m) m : ℝ) * ((2 * m + 1)! : ℝ)) * D (w m) (w m) ≤ HH := by
    rw [hsq', sum_range_succ, hVm, ← pivot m]
    have : 0 ≤ ∑ k ∈ range m, (2 * (k : ℝ) + 1) * D (V k) (V k) :=
      sum_nonneg fun k _ => mul_nonneg (by positivity) (hP.nonneg _)
    simp only [map_smul, LinearMap.smul_apply, smul_eq_mul]
    nlinarith
  have hη0 : 0 ≤ η := by have := hr1 (2 * m + 1); linarith
  have hCpos : (0 : ℝ) < (Nat.choose (2 * m) m : ℝ) := by
    exact_mod_cast Nat.choose_pos (by omega)
  have hε1 : 0 ≤ 1 - ε := le_trans (by positivity) hη
  have hHH0 : 0 ≤ HH := le_trans (by positivity) H1
  have H3 : η * D (w m) (w m) ≤ (1 - ε) * HH := by
    have q : η ≤ (1 - ε) * (1 / ((Nat.choose (2 * m) m : ℝ) * ((2 * m + 1)! : ℝ))) := by
      rw [mul_one_div, le_div_iff₀ (by positivity)]; linarith
    calc η * D (w m) (w m)
        ≤ (1 - ε) * (1 / ((Nat.choose (2 * m) m : ℝ) * ((2 * m + 1)! : ℝ))) * D (w m) (w m) :=
          mul_le_mul_of_nonneg_right q (hP.nonneg _)
      _ = (1 - ε) * (1 / ((Nat.choose (2 * m) m : ℝ) * ((2 * m + 1)! : ℝ)) * D (w m) (w m)) := by
          ring
      _ ≤ (1 - ε) * HH := mul_le_mul_of_nonneg_left H2 hε1
  have H4 : ε * κ * A ≤ ε * HH := by rw [mul_assoc]; exact mul_le_mul_of_nonneg_left H1 hε.le
  have H5 : K * (μ * A + c * Y / (2 * μ)) + 9 * (c * Y) = ε * κ * A + c * W * Y := by
    rw [hW]
    have : K * μ = ε * κ := by rw [hμ]; field_simp
    calc K * (μ * A + c * Y / (2 * μ)) + 9 * (c * Y)
        = (K * μ) * A + c * (K / (2 * μ) + 9) * Y := by ring
      _ = _ := by rw [this]
  have H6 : c * W * Y ≤ 2 * s * Y :=
    mul_le_mul_of_nonneg_right (by linarith) hY0
  simp only [w0] at main
  rw [hK] at H5
  nlinarith

/-! ## Coefficients of a product of Taylor polynomials -/

/-- The Taylor polynomial of `exp (h z)` of degree `p`. -/
noncomputable def stepPoly (p : ℕ) (h : ℝ) : ℝ[X] :=
  ∑ k ∈ range (p + 1), monomial k (h ^ k / (k ! : ℝ))

noncomputable def listPoly (p : ℕ) (l : List ℝ) : ℝ[X] := (l.map (stepPoly p)).prod

lemma stepPoly_coeff (p : ℕ) (h : ℝ) (k : ℕ) :
    (stepPoly p h).coeff k = if k ≤ p then h ^ k / (k ! : ℝ) else 0 := by
  unfold stepPoly
  rw [finsetSum_coeff]
  simp only [coeff_monomial]
  rw [sum_ite_eq' (range (p + 1)) k]
  simp only [mem_range, Nat.lt_succ_iff]

lemma exp_conv (x y : ℝ) (n : ℕ) :
    ∑ p ∈ antidiagonal n, (x ^ p.1 / (p.1 ! : ℝ)) * (y ^ p.2 / (p.2 ! : ℝ))
      = (x + y) ^ n / (n ! : ℝ) := by
  rw [(Commute.all x y).add_pow', div_eq_mul_inv, sum_mul]
  refine sum_congr rfl fun p hp => ?_
  have h := mem_antidiagonal.1 hp
  have h1 : (Nat.choose n p.1 : ℝ) * (p.1 ! : ℝ) * (p.2 ! : ℝ) = (n ! : ℝ) := by
    have := Nat.choose_mul_factorial_mul_factorial (show p.1 ≤ n by omega)
    rw [show n - p.1 = p.2 by omega] at this
    exact_mod_cast this
  have f1 : (p.1 ! : ℝ) ≠ 0 := by positivity
  have f2 : (p.2 ! : ℝ) ≠ 0 := by positivity
  have f3 : (Nat.choose n p.1 : ℝ) ≠ 0 := by
    have : 0 < Nat.choose n p.1 := Nat.choose_pos (by omega)
    positivity
  rw [nsmul_eq_mul, ← h1]
  field_simp

set_option maxHeartbeats 1000000 in
lemma coeffs (p : ℕ) (hp : 2 ≤ p) : ∀ l : List ℝ, (∀ x ∈ l, 0 ≤ x) →
    (∀ k, 0 ≤ (listPoly p l).coeff k ∧ (listPoly p l).coeff k ≤ l.sum ^ k / (k ! : ℝ)) ∧
    (∀ k, k ≤ p → (listPoly p l).coeff k = l.sum ^ k / (k ! : ℝ)) ∧
    (listPoly p l).coeff (p + 1)
      = (l.sum ^ (p + 1) - (l.map (· ^ (p + 1))).sum) / ((p + 1)! : ℝ) ∧
    (listPoly p l).coeff (p + 2)
      = l.sum ^ (p + 2) / ((p + 2)! : ℝ) - l.sum * (l.map (· ^ (p + 1))).sum / ((p + 1)! : ℝ)
        + (l.map (· ^ (p + 2))).sum * (p + 1) / ((p + 2)! : ℝ) := by
  intro l
  induction l with
  | nil =>
    intro _
    have h : ∀ k, (listPoly p []).coeff k = (0 : ℝ) ^ k / (k ! : ℝ) := by
      intro k; simp only [listPoly, List.map_nil, List.prod_nil, coeff_one]
      rcases Nat.eq_zero_or_pos k with rfl | hk
      · simp
      · rw [if_neg (by omega), zero_pow (by omega), zero_div]
    refine ⟨fun k => ⟨?_, ?_⟩, fun k _ => ?_, ?_, ?_⟩
    · rw [h]; positivity
    · rw [h]; simp
    · rw [h]; simp
    · rw [h]; simp
    · rw [h]; simp
  | cons x l ih =>
    intro hl
    have hx : 0 ≤ x := hl x (by simp)
    obtain ⟨i0, i1, i2, i3⟩ := ih fun y hy => hl y (by simp [hy])
    set T := l.sum with hT
    set S1 := (l.map (· ^ (p + 1))).sum with hS1
    set S2 := (l.map (· ^ (p + 2))).sum with hS2
    set R := listPoly p l with hR
    have hmul : ∀ k, (listPoly p (x :: l)).coeff k
        = ∑ q ∈ antidiagonal k, (if q.1 ≤ p then x ^ q.1 / (q.1 ! : ℝ) else 0) * R.coeff q.2 := by
      intro k
      have : listPoly p (x :: l) = stepPoly p x * R := by simp [listPoly, hR]
      rw [this, coeff_mul]
      refine sum_congr rfl fun q _ => by rw [stepPoly_coeff]
    have c0 : ∀ i, 0 ≤ (if i ≤ p then x ^ i / (i ! : ℝ) else 0) := fun i => by
      split_ifs <;> positivity
    have c1 : ∀ i, (if i ≤ p then x ^ i / (i ! : ℝ) else 0) ≤ x ^ i / (i ! : ℝ) := fun i => by
      split_ifs
      · exact le_rfl
      · positivity
    simp only [List.sum_cons, List.map_cons]
    rw [← hT, ← hS1, ← hS2]
    -- the defect of one coefficient
    set g : ℕ × ℕ → ℝ := fun q => (if q.1 ≤ p then x ^ q.1 / (q.1 ! : ℝ) else 0) * R.coeff q.2
      - (x ^ q.1 / (q.1 ! : ℝ)) * (T ^ q.2 / (q.2 ! : ℝ)) with hg
    have hdef : ∀ k, (listPoly p (x :: l)).coeff k
        = (x + T) ^ k / (k ! : ℝ) + ∑ q ∈ antidiagonal k, g q := by
      intro k
      rw [hmul, ← exp_conv, ← sum_add_distrib]
      refine sum_congr rfl fun q _ => by simp only [hg]; ring
    have g0 : ∀ i j, i ≤ p → j ≤ p → g (i, j) = 0 := by
      intro i j hi hj
      simp only [hg, if_pos hi, i1 j hj, sub_self]
    have R0 : R.coeff 0 = 1 := by rw [i1 0 (by omega)]; simp
    have R1 : R.coeff 1 = T := by rw [i1 1 (by omega)]; simp
    have n1 : ¬ (p + 1 ≤ p) := by omega
    have n2 : ¬ (p + 2 ≤ p) := by omega
    have fp1 : ((p + 1)! : ℝ) ≠ 0 := by positivity
    have fp2 : ((p + 2)! : ℝ) = (p + 2) * ((p + 1)! : ℝ) := by
      rw [Nat.factorial_succ (p + 1)]; push_cast; ring
    have pp : (p : ℝ) + 2 ≠ 0 := by positivity
    refine ⟨fun k => ⟨?_, ?_⟩, fun k hk => ?_, ?_, ?_⟩
    · rw [hmul]; exact sum_nonneg fun q _ => mul_nonneg (c0 _) (i0 _).1
    · rw [hmul, ← exp_conv]
      refine sum_le_sum fun q _ => mul_le_mul (c1 _) (i0 _).2 (i0 _).1 (by positivity)
    · rw [hdef, sum_eq_zero, add_zero]
      intro q hq
      have := mem_antidiagonal.1 hq
      exact g0 q.1 q.2 (by omega) (by omega)
    · obtain ⟨q, hq⟩ : ∃ q, p + 1 = q + 2 := ⟨p - 1, by omega⟩
      rw [hdef, hq, peel, sum_eq_zero, ← hq]
      · simp only [hg, if_neg n1, if_pos (Nat.zero_le p), i2, R0]
        simp only [pow_zero, Nat.factorial_zero, Nat.cast_one]
        field_simp; ring
      · intro q' hq'
        have := mem_antidiagonal.1 hq'
        exact g0 _ _ (by omega) (by omega)
    · obtain ⟨q, hq⟩ : ∃ q, p = q + 2 := ⟨p - 2, by omega⟩
      have hz : ∑ a ∈ antidiagonal q, g (a.1 + 1 + 1, a.2 + 1 + 1) = 0 := by
        refine sum_eq_zero fun a ha => ?_
        have := mem_antidiagonal.1 ha
        exact g0 _ _ (by omega) (by omega)
      have hs : ∑ a ∈ antidiagonal (p + 2), g a
          = g (0, p + 2) + g (p + 2, 0) + (g (1, p + 1) + g (p + 1, 1)) := by
        rw [peel]
        congr 1
        have : ∑ a ∈ antidiagonal p, g (a.1 + 1, a.2 + 1)
            = ∑ a ∈ antidiagonal (q + 2), g (a.1 + 1, a.2 + 1) := by rw [← hq]
        rw [this, peel q (fun a => g (a.1 + 1, a.2 + 1)), hz, ← hq]
        simp
      rw [hdef, hs]
      simp only [hg, if_neg n1, if_neg n2, if_pos (Nat.zero_le p), if_pos (show 1 ≤ p by omega),
        i2, i3, R0, R1, fp2]
      simp only [pow_zero, pow_one, Nat.factorial_zero, Nat.factorial_one, Nat.cast_one]
      field_simp; ring

open Polynomial

section
variable {E : Type*} [AddCommGroup E] [Module ℝ E]

/-- One step of size `h` of the Taylor method of degree `p` for `u' = L u`:
`u ↦ ∑_{k ≤ p} (hL)ᵏ u / k!`.  (Every explicit `p`-stage Runge-Kutta method of linear order `p`
reduces to it for this equation; that reduction is not part of this file.) -/
noncomputable def rkStep (p : ℕ) (L : E →ₗ[ℝ] E) (h : ℝ) (u : E) : E :=
  ∑ k ∈ range (p + 1), (h ^ k / (k ! : ℝ)) • (L ^ k) u

/-- Steps of sizes `h₁, h₂, …` (the list `l`), one after the other. -/
noncomputable def run (p : ℕ) (L : E →ₗ[ℝ] E) (l : List ℝ) (u : E) : E :=
  l.foldl (fun v h => rkStep p L h v) u

lemma run_append (p : ℕ) (L : E →ₗ[ℝ] E) (l₁ l₂ : List ℝ) (u : E) :
    run p L (l₁ ++ l₂) u = run p L l₂ (run p L l₁ u) := by
  simp [run, List.foldl_append]

lemma rkStep_eq (p : ℕ) (L : E →ₗ[ℝ] E) (h : ℝ) (u : E) :
    rkStep p L h u = aeval L (stepPoly p h) u := by
  simp only [rkStep, stepPoly, map_sum, aeval_monomial, LinearMap.sum_apply, Module.End.mul_apply,
    Module.algebraMap_end_apply]

lemma run_eq (p : ℕ) (L : E →ₗ[ℝ] E) (l : List ℝ) : ∀ u : E,
    run p L l u = aeval L (listPoly p l) u := by
  induction l with
  | nil => intro u; simp [run, listPoly]
  | cons x l ih =>
    intro u
    have : run p L (x :: l) u = run p L l (rkStep p L x u) := by simp [run]
    rw [this, ih, rkStep_eq]
    have e : listPoly p (x :: l) = listPoly p l * stepPoly p x := by
      simp [listPoly, mul_comm]
    rw [e, map_mul, Module.End.mul_apply]
end

/-! ## Lists of step sizes -/

lemma exists_max (l : List ℝ) (hl : l ≠ []) : ∃ H ∈ l, ∀ x ∈ l, x ≤ H := by
  induction l with
  | nil => exact absurd rfl hl
  | cons a l ih =>
    by_cases h : l = []
    · subst h; exact ⟨a, by simp, by simp⟩
    · obtain ⟨H, hH, hm⟩ := ih h
      rcases le_total a H with h1 | h1
      · refine ⟨H, by simp [hH], ?_⟩
        intro x hx; rcases List.mem_cons.1 hx with rfl | hx
        · exact h1
        · exact hm x hx
      · refine ⟨a, by simp, ?_⟩
        intro x hx; rcases List.mem_cons.1 hx with rfl | hx
        · exact le_rfl
        · exact (hm x hx).trans h1

lemma sum_nonneg' (l : List ℝ) (h : ∀ x ∈ l, 0 < x) : 0 ≤ l.sum :=
  List.sum_nonneg fun x hx => (h x hx).le

lemma pow_sum_le (p : ℕ) (H : ℝ) (l : List ℝ) (h0 : ∀ x ∈ l, 0 < x) (h : ∀ x ∈ l, x ≤ H) :
    (l.map (· ^ (p + 1))).sum ≤ H ^ p * l.sum := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := h0 a (by simp); have hb := h a (by simp)
    have i := ih (fun x hx => h0 x (by simp [hx])) (fun x hx => h x (by simp [hx]))
    simp only [List.map_cons, List.sum_cons]
    have : a ^ (p + 1) ≤ H ^ p * a := by
      rw [pow_succ]; exact mul_le_mul_of_nonneg_right (pow_le_pow_left₀ ha.le hb p) ha.le
    linarith

lemma le_pow_sum (q : ℕ) (H : ℝ) (l : List ℝ) (h0 : ∀ x ∈ l, 0 < x) (h : H ∈ l) :
    H ^ q ≤ (l.map (· ^ q)).sum := by
  refine List.single_le_sum ?_ _ (List.mem_map_of_mem h)
  intro y hy
  obtain ⟨x, hx, rfl⟩ := List.mem_map.1 hy
  have := h0 x hx
  positivity

lemma prefix_split (t H : ℝ) (ht : 0 ≤ t) : ∀ l : List ℝ, (∀ x ∈ l, 0 < x) → (∀ x ∈ l, x ≤ H) →
    t ≤ l.sum → 0 < H → ∃ l₁ l₂, l = l₁ ++ l₂ ∧ t ≤ l₁.sum ∧ l₁.sum < t + H := by
  intro l
  induction l generalizing t with
  | nil => intro _ _ h hH; exact ⟨[], [], rfl, h, by simpa using by linarith⟩
  | cons a l ih =>
    intro h0 hm hs hH
    rcases le_or_gt t 0 with h | h
    · exact ⟨[], a :: l, rfl, by simpa using h, by simpa using by linarith⟩
    · have ha := h0 a (by simp); have hb := hm a (by simp)
      rw [List.sum_cons] at hs
      rcases le_or_gt t a with h1 | h1
      · exact ⟨[a], l, rfl, by simpa using h1, by simpa using by linarith⟩
      · obtain ⟨l₁, l₂, e, h2, h3⟩ := ih (t - a) (by linarith) (fun x hx => h0 x (by simp [hx]))
          (fun x hx => hm x (by simp [hx])) (by linarith) hH
        refine ⟨a :: l₁, l₂, by simp [e], ?_, ?_⟩ <;> rw [List.sum_cons] <;> linarith

/-! ## One block -/

lemma block.{u} (m : ℕ) (hm : Even m) (hm2 : 2 ≤ m) (ε : ℝ) (hε : 0 < ε) :
    ∃ lam : ℝ, 0 < lam ∧ ∀ (E : Type u) [AddCommGroup E] [Module ℝ E]
      (B : E →ₗ[ℝ] E →ₗ[ℝ] ℝ) (L : E →ₗ[ℝ] E) (c : ℝ), 0 ≤ c → Diss B L c →
      ∀ (l : List ℝ) (H : ℝ), (∀ x ∈ l, 0 < x) → H ∈ l → l.sum ≤ 5 * H → l.sum * c ≤ lam →
        (Nat.choose (2 * m) m : ℝ) * (l.map (· ^ (2 * m + 1))).sum
          ≤ (1 - ε) * l.sum ^ (2 * m + 1) →
        ∀ u : E, B (run (2 * m) L l u) (run (2 * m) L l u) ≤ B u u := by
  set s₀ : ℝ := (2 * (m : ℝ) + 1) / ((2 * m + 2)! : ℝ) / 5 ^ (2 * m + 2) with hs₀
  obtain ⟨lam, hlam, core⟩ := core.{u} m hm hm2 ε s₀ hε (by positivity)
  refine ⟨lam, hlam, ?_⟩
  intro E _ _ B L c hc hD l H hpos hH h5 hT hcond u
  have hH0 : 0 < H := hpos H hH
  set T := l.sum with hTdef
  have hTpos : 0 < T := lt_of_lt_of_le hH0 (List.single_le_sum (fun x hx => (hpos x hx).le) _ hH)
  obtain ⟨c0, c1, c2, c3⟩ := coeffs (2 * m) (by omega) l (fun x hx => (hpos x hx).le)
  rw [← hTdef] at c0 c1 c2 c3
  set S1 := (l.map (· ^ (2 * m + 1))).sum with hS1
  set S2 := (l.map (· ^ (2 * m + 2))).sum with hS2
  set Q := listPoly (2 * m) l with hQ
  have hD' : Diss B (T • L) lam := by
    refine ⟨hD.symm, hD.nonneg, fun v => ?_, fun v => ?_⟩
    · simp only [LinearMap.smul_apply, map_smul, smul_eq_mul]
      exact mul_nonpos_of_nonneg_of_nonpos hTpos.le (hD.diss v)
    · simp only [LinearMap.smul_apply, map_smul, smul_eq_mul]
      have h1 := hD.bdd v
      have h2 : (T * c) ^ 2 ≤ lam ^ 2 := pow_le_pow_left₀ (by positivity) hT 2
      have h3 := hD.nonneg v
      calc T * (T * B (L v) (L v)) = T ^ 2 * B (L v) (L v) := by ring
        _ ≤ T ^ 2 * (c ^ 2 * B v v) := mul_le_mul_of_nonneg_left h1 (by positivity)
        _ = (T * c) ^ 2 * B v v := by ring
        _ ≤ lam ^ 2 * B v v := mul_le_mul_of_nonneg_right h2 h3
  have hrun : run (2 * m) L l u = ∑ k ∈ range (Q.natDegree + (2 * m + 3)),
      (Q.coeff k / T ^ k) • ((T • L) ^ k) u := by
    rw [run_eq, ← hQ, aeval_eq_sum_range' (n := Q.natDegree + (2 * m + 3)) (by omega)]
    rw [LinearMap.sum_apply]
    refine sum_congr rfl fun k _ => ?_
    rw [smul_pow, LinearMap.smul_apply, LinearMap.smul_apply, smul_smul]
    congr 1
    have : T ^ k ≠ 0 := by positivity
    field_simp
  rw [hrun]
  have f1 : (0 : ℝ) < ((2 * m + 1)! : ℝ) := by positivity
  have f2 : (0 : ℝ) < ((2 * m + 2)! : ℝ) := by positivity
  have t1 : (0 : ℝ) < T ^ (2 * m + 1) := by positivity
  have t2 : (0 : ℝ) < T ^ (2 * m + 2) := by positivity
  refine core E B (T • L) hD' (fun k => Q.coeff k / T ^ k) _
    (S1 / ((2 * m + 1)! : ℝ) / T ^ (2 * m + 1))
    (S2 * (2 * (m : ℝ) + 1) / ((2 * m + 2)! : ℝ) / T ^ (2 * m + 2)) (by omega) ?_ ?_ ?_ ?_ ?_ ?_ ?_ u
  · intro k; have := (c0 k).1; positivity
  · intro k
    rw [div_le_iff₀ (by positivity)]
    refine (c0 k).2.trans (le_of_eq (by ring))
  · intro k hk
    simp only [c1 k hk]
    have : T ^ k ≠ 0 := by positivity
    field_simp
  · simp only [c2]; field_simp
  · simp only [c3]
    push_cast
    have : T ^ (2 * m + 2) = T * T ^ (2 * m + 1) := by ring
    rw [this]
    field_simp
    ring
  · have : ((2 * m + 1)! : ℝ) * (S1 / ((2 * m + 1)! : ℝ) / T ^ (2 * m + 1))
        = S1 / T ^ (2 * m + 1) := by field_simp
    rw [this, mul_div_assoc', div_le_iff₀ t1]
    exact hcond
  · have h1 : H ^ (2 * m + 2) ≤ S2 := le_pow_sum _ H l hpos hH
    have h2 : (T / 5) ^ (2 * m + 2) ≤ S2 :=
      (pow_le_pow_left₀ (by positivity) (by linarith) _).trans h1
    rw [div_pow, div_le_iff₀ (by positivity)] at h2
    rw [hs₀, div_div, div_div, div_le_div_iff₀ (by positivity) (by positivity)]
    have h3 := mul_le_mul_of_nonneg_left h2
      (show (0 : ℝ) ≤ (2 * (m : ℝ) + 1) * ((2 * m + 2)! : ℝ) by positivity)
    nlinarith

lemma choose_lt (m : ℕ) (hm : 1 ≤ m) : (Nat.choose (2 * m) m : ℝ) < 2 ^ (2 * m) := by
  have h : ∑ i ∈ range (2 * m + 1), Nat.choose (2 * m) i = 2 ^ (2 * m) := Nat.sum_range_choose _
  have h1 : Nat.choose (2 * m) m + Nat.choose (2 * m) 0 ≤ 2 ^ (2 * m) := by
    rw [← h]
    have : ({m, 0} : Finset ℕ) ⊆ range (2 * m + 1) := by
      intro x hx; simp at hx ⊢; omega
    have h2 := sum_le_sum_of_subset (f := fun i => Nat.choose (2 * m) i) this
    rwa [sum_pair (by omega)] at h2
  simp at h1
  exact_mod_cast h1

/-- Any number of steps, provided that the elapsed time is at least twice the largest step. -/
lemma wait.{u} (m : ℕ) (hm : Even m) (hm2 : 2 ≤ m) :
    ∃ lam : ℝ, 0 < lam ∧ ∀ (E : Type u) [AddCommGroup E] [Module ℝ E]
      (B : E →ₗ[ℝ] E →ₗ[ℝ] ℝ) (L : E →ₗ[ℝ] E) (c : ℝ), 0 ≤ c → Diss B L c →
      ∀ (n : ℕ) (l : List ℝ), l.length ≤ n → (∀ x ∈ l, 0 < x) → (∀ x ∈ l, x * c ≤ lam) →
        (∀ x ∈ l, 2 * x ≤ l.sum) →
        ∀ u : E, B (run (2 * m) L l u) (run (2 * m) L l u) ≤ B u u := by
  have hC := choose_lt m (by omega)
  have hC0 : (0 : ℝ) < (Nat.choose (2 * m) m : ℝ) := by exact_mod_cast Nat.choose_pos (by omega)
  have hpw : (0 : ℝ) < 2 ^ (2 * m) := by positivity
  set ε : ℝ := 1 - (Nat.choose (2 * m) m : ℝ) / 2 ^ (2 * m) with hε
  have hεpos : 0 < ε := by
    have : (Nat.choose (2 * m) m : ℝ) / 2 ^ (2 * m) < 1 := by rw [div_lt_one hpw]; exact hC
    linarith
  obtain ⟨lam, hlam, blk⟩ := block.{u} m hm hm2 ε hεpos
  refine ⟨lam / 5, by positivity, ?_⟩
  intro E _ _ B L c hc hD n
  induction n with
  | zero =>
    intro l hl _ _ _ u
    have : l = [] := List.length_eq_zero_iff.1 (by omega)
    subst this; simp [run]
  | succ n ih =>
    intro l hl hpos hsm h2 u
    by_cases hnil : l = []
    · subst hnil; simp [run]
    obtain ⟨H, hH, hmax⟩ := exists_max l hnil
    have hH0 := hpos H hH
    have hT2 := h2 H hH
    rcases le_or_gt l.sum (5 * H) with h5 | h5
    · refine blk E B L c hc hD l H hpos hH h5 ?_ ?_ u
      · have := mul_le_mul_of_nonneg_right h5 hc
        have := hsm H hH
        linarith
      · have e1 := pow_sum_le (2 * m) H l hpos hmax
        have hT0 : 0 ≤ l.sum := by linarith
        have e2 : H ^ (2 * m) ≤ (l.sum / 2) ^ (2 * m) := pow_le_pow_left₀ hH0.le (by linarith) _
        have e3 : (1 - ε) * l.sum ^ (2 * m + 1)
            = (Nat.choose (2 * m) m : ℝ) * ((l.sum / 2) ^ (2 * m) * l.sum) := by
          rw [hε, div_pow, pow_succ]; field_simp; ring
        rw [e3]
        refine mul_le_mul_of_nonneg_left (e1.trans ?_) hC0.le
        exact mul_le_mul_of_nonneg_right e2 hT0
    · obtain ⟨l₁, l₂, e, h3, h4⟩ := prefix_split (2 * H) H (by linarith) l hpos hmax
        (by linarith) hH0
      have hsum : l.sum = l₁.sum + l₂.sum := by rw [e, List.sum_append]
      have n1 : l₁ ≠ [] := by rintro rfl; simp at h3; linarith
      have n2 : l₂ ≠ [] := by rintro rfl; simp at hsum; linarith
      have len : l.length = l₁.length + l₂.length := by rw [e, List.length_append]
      have p1 := List.length_pos_iff.2 n1
      have p2 := List.length_pos_iff.2 n2
      have m1 : ∀ x ∈ l₁, x ∈ l := fun x hx => by rw [e]; simp [hx]
      have m2 : ∀ x ∈ l₂, x ∈ l := fun x hx => by rw [e]; simp [hx]
      have r1 := ih l₁ (by omega) (fun x hx => hpos x (m1 x hx)) (fun x hx => hsm x (m1 x hx))
        (fun x hx => by have := hmax x (m1 x hx); linarith) u
      have r2 := ih l₂ (by omega) (fun x hx => hpos x (m2 x hx)) (fun x hx => hsm x (m2 x hx))
        (fun x hx => by have := hmax x (m2 x hx); linarith) (run (2 * m) L l₁ u)
      rw [e, run_append]
      exact r2.trans r1

/-! ## Main theorems -/

/-- **Theorem (variable steps).** Let `p` be a positive multiple of 4 and `ε > 0`.  There is
`lam > 0`, depending only on `p` and `ε`, such that for every dissipative `L` with `‖L‖ ≤ c` and
all step sizes `h₁, …, h_N > 0` with `hᵢ c ≤ lam` and
`binom(p, p/2) ∑ hᵢ^(p+1) ≤ (1 - ε) (∑ hᵢ)^(p+1)`, the `N` steps together do not increase the
energy. -/
theorem energy_variable_steps.{u} (p : ℕ) (hp : 4 ∣ p) (hp0 : 0 < p) (ε : ℝ) (hε : 0 < ε) :
    ∃ lam : ℝ, 0 < lam ∧ ∀ (E : Type u) [AddCommGroup E] [Module ℝ E]
      (B : E →ₗ[ℝ] E →ₗ[ℝ] ℝ) (L : E →ₗ[ℝ] E) (c : ℝ), 0 ≤ c → Diss B L c →
      ∀ l : List ℝ, (∀ h ∈ l, 0 < h) → (∀ h ∈ l, h * c ≤ lam) →
        (Nat.choose p (p / 2) : ℝ) * (l.map (· ^ (p + 1))).sum ≤ (1 - ε) * l.sum ^ (p + 1) →
        ∀ u : E, B (run p L l u) (run p L l u) ≤ B u u := by
  obtain ⟨k, rfl⟩ := hp
  have e : 4 * k = 2 * (2 * k) := by ring
  have e2 : 2 * (2 * k) / 2 = 2 * k := by omega
  rw [e, e2]
  obtain ⟨l1, h1, blk⟩ := block.{u} (2 * k) (even_two_mul k) (by omega) ε hε
  obtain ⟨l2, h2, wt⟩ := wait.{u} (2 * k) (even_two_mul k) (by omega)
  refine ⟨min (l1 / 5) l2, by positivity, ?_⟩
  intro E _ _ B L c hc hD l hpos hsm hcond u
  by_cases hnil : l = []
  · subst hnil; simp [run]
  obtain ⟨H, hH, hmax⟩ := exists_max l hnil
  have hH0 := hpos H hH
  rcases le_or_gt l.sum (5 * H) with h5 | h5
  · refine blk E B L c hc hD l H hpos hH h5 ?_ hcond u
    have a1 := mul_le_mul_of_nonneg_right h5 hc
    have a2 := (hsm H hH).trans (min_le_left _ _)
    linarith
  · refine wt E B L c hc hD l.length l le_rfl hpos
      (fun x hx => (hsm x hx).trans (min_le_right _ _)) (fun x hx => ?_) u
    have := hmax x hx; linarith

/-- **Waiting rule.** Once the elapsed time is at least twice the largest step, the energy is not
larger than at the start; any number of steps, in any arrangement; `lam` depends only on `p`. -/
theorem energy_wait_two.{u} (p : ℕ) (hp : 4 ∣ p) (hp0 : 0 < p) :
    ∃ lam : ℝ, 0 < lam ∧ ∀ (E : Type u) [AddCommGroup E] [Module ℝ E]
      (B : E →ₗ[ℝ] E →ₗ[ℝ] ℝ) (L : E →ₗ[ℝ] E) (c : ℝ), 0 ≤ c → Diss B L c →
      ∀ l : List ℝ, (∀ h ∈ l, 0 < h) → (∀ h ∈ l, h * c ≤ lam) → (∀ h ∈ l, 2 * h ≤ l.sum) →
        ∀ u : E, B (run p L l u) (run p L l u) ≤ B u u := by
  obtain ⟨k, rfl⟩ := hp
  have e : 4 * k = 2 * (2 * k) := by ring
  rw [e]
  obtain ⟨l2, h2, wt⟩ := wait.{u} (2 * k) (even_two_mul k) (by omega)
  exact ⟨l2, h2, fun E _ _ B L c hc hD l hpos hsm h => wt E B L c hc hD l.length l le_rfl hpos hsm h⟩

open Polynomial

/-! ## Sharpness: one bounded operator for all orders

On real polynomials with the form `⟨p, q⟩ = ∑ pᵢ qᵢ` (finitely supported sequences in `ℓ²`) let
`J p = divX p - X p - p₀/2`, i.e. the Jacobi-type matrix with `1` above, `-1` below the diagonal and
`-1/2` in the corner.  Its bracket is `p₀ q₀`. -/

noncomputable def ip : ℝ[X] →ₗ[ℝ] ℝ[X] →ₗ[ℝ] ℝ :=
  LinearMap.mk₂ ℝ (fun p q => p.sum fun i a => a * q.coeff i)
    (fun p p' q => by
      refine sum_add_index p p' _ (fun i => by simp) (fun i a b => by ring))
    (fun r p q => by
      simp only [smul_eq_mul]
      rw [sum_smul_index _ _ _ (fun i => by simp), Polynomial.sum, Polynomial.sum, mul_sum]
      refine sum_congr rfl fun i _ => by ring)
    (fun p q q' => by
      simp only [Polynomial.sum, coeff_add, mul_add, sum_add_distrib])
    (fun r p q => by
      simp only [Polynomial.sum, coeff_smul, smul_eq_mul, mul_sum]
      refine sum_congr rfl fun i _ => by ring)

lemma ip_apply (p q : ℝ[X]) : ip p q = p.sum fun i a => a * q.coeff i := rfl

lemma ip_eq (p q : ℝ[X]) (n : ℕ) (hn : p.natDegree < n) :
    ip p q = ∑ i ∈ range n, p.coeff i * q.coeff i := by
  rw [ip_apply, sum_over_range' p (fun i => by simp) n hn]

noncomputable def J : ℝ[X] →ₗ[ℝ] ℝ[X] where
  toFun p := divX p - X * p - C (p.coeff 0 / 2)
  map_add' p q := by
    rw [divX_add, coeff_add, add_div, C_add]; ring
  map_smul' r p := by
    have h : divX (r • p) = r • divX p := by ext i; simp [coeff_divX]
    rw [h, coeff_smul, smul_eq_mul, RingHom.id_apply, mul_div_assoc, C_mul, smul_eq_C_mul,
      smul_eq_C_mul, smul_eq_C_mul]; ring

lemma J_apply (p : ℝ[X]) : J p = divX p - X * p - C (p.coeff 0 / 2) := rfl

lemma ip_symm (p q : ℝ[X]) : ip p q = ip q p := by
  rw [ip_eq p q (max p.natDegree q.natDegree + 1) (by omega),
    ip_eq q p (max p.natDegree q.natDegree + 1) (by omega)]
  exact sum_congr rfl fun i _ => mul_comm _ _

lemma ip_self (p : ℝ[X]) : ip p p = ∑ i ∈ range (p.natDegree + 1), p.coeff i ^ 2 := by
  rw [ip_eq p p _ (Nat.lt_succ_self _)]
  exact sum_congr rfl fun i _ => by ring

lemma ip_nonneg (p : ℝ[X]) : 0 ≤ ip p p := by
  rw [ip_self]; exact sum_nonneg fun _ _ => sq_nonneg _

lemma ip_psd : PSD ip := ⟨ip_symm, ip_nonneg⟩

lemma coeff_sq_le (p : ℝ[X]) (i : ℕ) : p.coeff i ^ 2 ≤ ip p p := by
  rw [ip_self]
  by_cases h : i < p.natDegree + 1
  · exact single_le_sum (f := fun i => p.coeff i ^ 2) (fun _ _ => sq_nonneg _) (mem_range.2 h)
  · rw [coeff_eq_zero_of_natDegree_lt (by omega)]
    simp; exact sum_nonneg fun _ _ => sq_nonneg _

/-- `⟨divX p, q⟩ = ⟨p, X q⟩`. -/
lemma ip_divX (p q : ℝ[X]) : ip (divX p) q = ip p (X * q) := by
  rw [ip_eq (divX p) q (p.natDegree + 1) (by rw [natDegree_divX_eq_natDegree_tsub_one]; omega),
    ip_eq p (X * q) (p.natDegree + 1 + 1) (by omega), sum_range_succ' _ (p.natDegree + 1)]
  simp only [coeff_divX, coeff_X_mul, coeff_X_mul_zero, mul_zero, add_zero]

lemma ip_C (a : ℝ) (q : ℝ[X]) : ip (C a) q = a * q.coeff 0 := by
  rw [ip_eq (C a) q 1 (by simp)]; simp

lemma ip_X_mul (p q : ℝ[X]) : ip (X * p) q = ip p (divX q) := by
  rw [ip_symm, ← ip_divX, ip_symm]

lemma br_J (p q : ℝ[X]) : br ip J p q = p.coeff 0 * q.coeff 0 := by
  rw [br_apply, J_apply, J_apply]
  simp only [map_sub, LinearMap.sub_apply]
  rw [ip_divX, ip_X_mul, ip_C, ip_symm p (C _), ip_C]
  ring

lemma ip_X_X (p : ℝ[X]) : ip (X * p) (X * p) = ip p p := by
  rw [ip_X_mul]
  congr 1
  ext i; rw [coeff_divX, coeff_X_mul]

lemma ip_divX_le (p : ℝ[X]) : ip (divX p) (divX p) ≤ ip p p := by
  rw [ip_eq (divX p) _ (p.natDegree + 1) (by rw [natDegree_divX_eq_natDegree_tsub_one]; omega),
    ip_eq p p (p.natDegree + 1 + 1) (by omega), sum_range_succ' _ (p.natDegree + 1)]
  simp only [coeff_divX]
  nlinarith [mul_self_nonneg (p.coeff 0)]

/-- `J` is dissipative and bounded. -/
theorem J_diss : Diss ip J 3 := by
  refine ⟨ip_symm, ip_nonneg, fun p => ?_, fun p => ?_⟩
  · have := br_J p p
    rw [br_apply, ip_symm p (J p)] at this
    nlinarith [mul_self_nonneg (p.coeff 0)]
  · have a1 := ip_divX_le p
    have a2 := ip_X_X p
    have a3 : ip (C (p.coeff 0 / 2)) (C (p.coeff 0 / 2)) ≤ ip p p / 4 := by
      rw [ip_C, coeff_C_zero]; have := coeff_sq_le p 0; nlinarith
    have b1 := ip_nonneg (divX p + X * p)
    have b2 := ip_nonneg (divX p + C (p.coeff 0 / 2))
    have b3 := ip_nonneg (X * p - C (p.coeff 0 / 2))
    have b4 := ip_nonneg p
    rw [J_apply]
    simp only [map_sub, map_add, LinearMap.sub_apply, LinearMap.add_apply, ip_symm (X * p) (divX p),
      ip_symm (C (p.coeff 0 / 2)) (divX p), ip_symm (C (p.coeff 0 / 2)) (X * p)] at b1 b2 b3 ⊢
    nlinarith

/-! ### Prescribing the boundary data `(Jⁱ u)₀` -/

lemma J_X_pow (i : ℕ) : J (X ^ (i + 1)) = X ^ i - X ^ (i + 2) := by
  rw [J_apply]
  have h1 : divX (X ^ (i + 1) : ℝ[X]) = X ^ i := by
    ext k; rw [coeff_divX, coeff_X_pow, coeff_X_pow]; simp
  rw [h1]
  simp only [coeff_X_pow]
  simp; ring

lemma tri_zero : ∀ n i, n < i → ((J ^ n) (X ^ i)).coeff 0 = 0 := by
  intro n
  induction n with
  | zero => intro i hi; simp [coeff_X_pow]; omega
  | succ n ih =>
    intro i hi
    obtain ⟨k, rfl⟩ : ∃ k, i = k + 1 := ⟨i - 1, by omega⟩
    rw [_root_.pow_succ, Module.End.mul_apply, J_X_pow, map_sub, coeff_sub, ih k (by omega),
      ih (k + 2) (by omega), sub_zero]

lemma tri_one : ∀ n, ((J ^ n) (X ^ n)).coeff 0 = 1 := by
  intro n
  induction n with
  | zero => simp
  | succ n ih =>
    rw [_root_.pow_succ, Module.End.mul_apply, J_X_pow, map_sub, coeff_sub, ih,
      tri_zero n (n + 2) (by omega), sub_zero]

lemma exists_data (z : ℕ → ℝ) (n : ℕ) :
    ∃ u : ℝ[X], ∀ j, j < n → ((J ^ j) u).coeff 0 = z j := by
  induction n with
  | zero => exact ⟨0, fun j hj => by omega⟩
  | succ n ih =>
    obtain ⟨u, hu⟩ := ih
    refine ⟨u + (z n - ((J ^ n) u).coeff 0) • X ^ n, fun j hj => ?_⟩
    rw [map_add, map_smul, coeff_add, coeff_smul, smul_eq_mul]
    rcases Nat.lt_succ_iff_lt_or_eq.1 hj with h | rfl
    · rw [hu j h, tri_zero j n h]; ring
    · rw [tri_one]; ring

/-- Uniform bound for combinations with coefficients in `[-1, 1]`. -/
lemma comb_bound (G : ℕ → ℝ[X]) (n : ℕ) :
    ∃ K : ℝ, 0 ≤ K ∧ ∀ a : ℕ → ℝ, (∀ i, |a i| ≤ 1) →
      ip (∑ i ∈ range n, a i • G i) (∑ i ∈ range n, a i • G i) ≤ K := by
  induction n with
  | zero => exact ⟨0, le_rfl, fun a _ => by simp⟩
  | succ n ih =>
    obtain ⟨K, hK, h⟩ := ih
    refine ⟨2 * K + 2 * ip (G n) (G n), by have := ip_nonneg (G n); positivity, fun a ha => ?_⟩
    rw [sum_range_succ]
    set S := ∑ i ∈ range n, a i • G i with hS
    have h1 := h a ha
    have h2 := ip_nonneg (S - a n • G n)
    have h3 : a n ^ 2 ≤ 1 := by rw [← sq_abs]; exact pow_le_one₀ (abs_nonneg _) (ha n)
    have h4 := ip_nonneg (G n)
    simp only [map_add, map_sub, map_smul, LinearMap.add_apply, LinearMap.sub_apply,
      LinearMap.smul_apply, smul_eq_mul, ip_symm (G n) S] at h2 ⊢
    nlinarith

/-- A triangular system can be solved. -/
lemma tri_solve (T : ℕ → ℕ → ℝ) (h1 : ∀ k, T k k ≠ 0) (m : ℕ) :
    ∀ n, n ≤ m → ∃ y : ℕ → ℝ, y m = 1 ∧ ∀ k, m - n ≤ k → k < m →
      ∑ i ∈ Ico k (m + 1), T k i * y i = 0 := by
  intro n
  induction n with
  | zero => intro _; exact ⟨fun _ => 1, rfl, fun k h h' => by omega⟩
  | succ n ih =>
    intro hn
    obtain ⟨y, ym, hy⟩ := ih (by omega)
    set q := m - (n + 1) with hq
    refine ⟨Function.update y q (-(∑ i ∈ Ico (q + 1) (m + 1), T q i * y i) / T q q), ?_, ?_⟩
    · rw [Function.update_of_ne (by omega), ym]
    · intro k hk hkm
      have e : ∀ a, q < a → ∑ i ∈ Ico a (m + 1), T k i *
          Function.update y q (-(∑ i ∈ Ico (q + 1) (m + 1), T q i * y i) / T q q) i
          = ∑ i ∈ Ico a (m + 1), T k i * y i := by
        intro a ha
        refine sum_congr rfl fun i hi => ?_
        rw [Function.update_of_ne (by have := (mem_Ico.1 hi).1; omega)]
      rcases Nat.lt_or_ge q k with h | h
      · rw [e k h]; exact hy k (by omega) hkm
      · have hkq : k = q := by omega
        rw [hkq] at e
        rw [hkq, sum_eq_sum_Ico_succ_bot (by omega), e (q + 1) (by omega), Function.update_self]
        have := h1 q
        field_simp; ring

/-- The vector on which the quadratic form of the exponential part is smallest. -/
lemma exists_min (m : ℕ) : ∃ y : ℕ → ℝ, y m = 1 ∧
    ∑ i ∈ range (m + 1), ∑ j ∈ range (m + 1),
        y i * y j / ((i ! : ℝ) * (j ! : ℝ) * ((i : ℝ) + j + 1))
      = 1 / ((Nat.choose (2 * m) m : ℝ) * ((2 * m + 1)! : ℝ)) := by
  obtain ⟨y, ym, hy⟩ := tri_solve (fun k i => al k i / (i ! : ℝ)) (fun k => by
      have : al k k ≠ 0 := by rw [al_diag]; positivity
      positivity) m m le_rfl
  refine ⟨y, ym, ?_⟩
  have h := hilbert_sq (LinearMap.mul ℝ ℝ) y m
  simp only [LinearMap.mul_apply', smul_eq_mul] at h
  rw [h, sum_range_succ, sum_eq_zero, zero_add]
  · have : ∑ i ∈ range (m + 1), al m i / (i ! : ℝ) * y i = al m m / (m ! : ℝ) := by
      rw [sum_range_succ, sum_eq_zero, zero_add, ym, mul_one]
      intro i hi; rw [al_eq_zero (mem_range.1 hi)]; simp
    rw [this, ← pivot m]; ring
  · intro k hk
    have hk' := mem_range.1 hk
    have : ∑ i ∈ range (m + 1), al k i / (i ! : ℝ) * y i = 0 := by
      rw [← hy k (by omega) hk', range_eq_Ico, ← sum_Ico_consecutive _ (Nat.zero_le k) (by omega),
        sum_eq_zero, zero_add]
      intro i hi; rw [al_eq_zero (mem_Ico.1 hi).2]; simp
    rw [this]; ring

open Polynomial

lemma run_scale {E : Type*} [AddCommGroup E] [Module ℝ E] (p : ℕ) (L : E →ₗ[ℝ] E) (τ : ℝ)
    (l : List ℝ) : ∀ u : E, run p L (l.map (τ * ·)) u = run p (τ • L) l u := by
  induction l with
  | nil => intro u; rfl
  | cons x l ih =>
    intro u
    have h : rkStep p L (τ * x) u = rkStep p (τ • L) x u := by
      unfold rkStep
      refine sum_congr rfl fun k _ => ?_
      rw [smul_pow, LinearMap.smul_apply, smul_smul]
      congr 1; ring
    change run p L (l.map (τ * ·)) (rkStep p L (τ * x) u) = run p (τ • L) l (rkStep p (τ • L) x u)
    rw [ih, h]

lemma run_expand {E : Type*} [AddCommGroup E] [Module ℝ E] (p : ℕ) (L : E →ₗ[ℝ] E)
    (l : List ℝ) (T : ℝ) (hT : 0 < T) (N : ℕ) (u : E) :
    run p L l u = ∑ k ∈ range ((listPoly p l).natDegree + (N + 1)),
      ((listPoly p l).coeff k / T ^ k) • ((T • L) ^ k) u := by
  rw [run_eq, aeval_eq_sum_range' (n := (listPoly p l).natDegree + (N + 1)) (by omega)]
  rw [LinearMap.sum_apply]
  refine sum_congr rfl fun k _ => ?_
  rw [smul_pow, LinearMap.smul_apply, LinearMap.smul_apply, smul_smul]
  congr 1
  have : T ^ k ≠ 0 := by positivity
  field_simp

lemma br_smul_J (t : ℝ) (p q : ℝ[X]) : br ip (t • J) p q = t * (p.coeff 0 * q.coeff 0) := by
  rw [← br_J, br_apply, br_apply]
  simp only [LinearMap.smul_apply, map_smul, smul_eq_mul]; ring

set_option maxHeartbeats 1000000 in
lemma sharp_aux (m : ℕ) (hm : Even m) (hm2 : 2 ≤ m) (l : List ℝ) (hpos : ∀ h ∈ l, 0 < h)
    (hcond : l.sum ^ (2 * m + 1)
      < (Nat.choose (2 * m) m : ℝ) * (l.map (· ^ (2 * m + 1))).sum) :
    ∃ τ₀ : ℝ, 0 < τ₀ ∧ ∀ τ, 0 < τ → τ < τ₀ → ∃ u : ℝ[X],
      ip u u < ip (run (2 * m) J (l.map (τ * ·)) u) (run (2 * m) J (l.map (τ * ·)) u) := by
  have hne : l ≠ [] := by rintro rfl; simp at hcond
  obtain ⟨H, hH, -⟩ := exists_max l hne
  have hT0 : 0 < l.sum :=
    lt_of_lt_of_le (hpos H hH) (List.single_le_sum (fun x hx => (hpos x hx).le) _ hH)
  obtain ⟨c0, c1, c2, c3⟩ := coeffs (2 * m) (by omega) l (fun x hx => (hpos x hx).le)
  set T := l.sum with hTdef
  set S1 := (l.map (· ^ (2 * m + 1))).sum with hS1
  set S2 := (l.map (· ^ (2 * m + 2))).sum with hS2
  have f1 : (0 : ℝ) < ((2 * m + 1)! : ℝ) := by positivity
  have f2 : (0 : ℝ) < ((2 * m + 2)! : ℝ) := by positivity
  have t1 : (0 : ℝ) < T ^ (2 * m + 1) := by positivity
  have t2 : (0 : ℝ) < T ^ (2 * m + 2) := by positivity
  set η : ℝ := S1 / ((2 * m + 1)! : ℝ) / T ^ (2 * m + 1) with hη
  set s : ℝ := S2 * (2 * (m : ℝ) + 1) / ((2 * m + 2)! : ℝ) / T ^ (2 * m + 2) with hs
  set r : ℕ → ℝ := fun k => (listPoly (2 * m) l).coeff k / T ^ k with hr
  have r0 : ∀ k, 0 ≤ r k := fun k => by have := (c0 k).1; simp only [hr]; positivity
  have r1 : ∀ k, r k ≤ 1 / (k ! : ℝ) := fun k => by
    simp only [hr]; rw [div_le_iff₀ (by positivity)]
    exact (c0 k).2.trans (le_of_eq (by ring))
  have r2 : ∀ k, k ≤ 2 * m → r k = 1 / (k ! : ℝ) := fun k hk => by
    simp only [hr, c1 k hk]
    have : T ^ k ≠ 0 := by positivity
    field_simp
  have r3 : r (2 * m + 1) = 1 / ((2 * m + 1)! : ℝ) - η := by
    simp only [hr, c2, hη]; field_simp
  have r4 : r (2 * m + 2) = 1 / ((2 * m + 2)! : ℝ) - (η - s) := by
    simp only [hr, c3, hη, hs]
    push_cast
    have : T ^ (2 * m + 2) = T * T ^ (2 * m + 1) := by ring
    rw [this]
    field_simp
    ring
  have hS2' : 0 ≤ S2 := List.sum_nonneg fun y hy => by
    obtain ⟨x, hx, rfl⟩ := List.mem_map.1 hy
    have := hpos x hx; positivity
  have hs0 : 0 ≤ s := by positivity
  have hC0 : (0 : ℝ) < (Nat.choose (2 * m) m : ℝ) := by exact_mod_cast Nat.choose_pos (by omega)
  set h₀ : ℝ := 1 / ((Nat.choose (2 * m) m : ℝ) * ((2 * m + 1)! : ℝ)) with hh₀
  have gap : 0 < η - h₀ := by
    rw [hη, hh₀, sub_pos, div_div, div_lt_div_iff₀ (by positivity) (by positivity)]
    have := mul_lt_mul_of_pos_right hcond f1
    linarith
  -- the data
  obtain ⟨y, ym, hy⟩ := exists_min m
  choose g hg using fun i : ℕ => exists_data (fun j => if j = i then 1 else 0) (m + 1)
  obtain ⟨K, hK, hKb⟩ := comb_bound (fun i => y i • (J ^ (m + 1)) (g i)) (m + 1)
  set Ym : ℝ := ∑ i ∈ range (m + 1), |y i| with hYm
  have hYm0 : 0 ≤ Ym := sum_nonneg fun _ _ => abs_nonneg _
  set X₀ : ℝ := Ym * (K + 1) with hX₀
  have hX₀0 : 0 ≤ X₀ := by positivity
  set W : ℝ := 2 * s * K + ((2 * (m : ℝ) + 2) ^ 2 + 6 * m + 2) * X₀ + 9 * ((m + 1) * X₀ + K) with hW
  have hW0 : 0 ≤ W := by positivity
  refine ⟨min (1 / 3) ((η - h₀) / (W + 1)) / T, by positivity, ?_⟩
  intro τ hτ hττ
  rw [lt_div_iff₀ hT0] at hττ
  set t : ℝ := T * τ with ht
  have ht0 : 0 < t := by positivity
  have ht3 : t < 1 / 3 := by
    rw [ht, mul_comm]; exact lt_of_lt_of_le hττ (min_le_left _ _)
  have htW : t * (W + 1) < η - h₀ := by
    have : t < (η - h₀) / (W + 1) := by
      rw [ht, mul_comm]; exact lt_of_lt_of_le hττ (min_le_right _ _)
    rwa [lt_div_iff₀ (by positivity)] at this
  clear_value t
  set u : ℝ[X] := ∑ i ∈ range (m + 1), (y i / t ^ i) • g i with hu
  refine ⟨u, ?_⟩
  rw [run_scale, run_expand (2 * m) (τ • J) l T hT0 (2 * m + 2) u, smul_smul, ← ht]
  set M := (listPoly (2 * m) l).natDegree + (2 * m + 2 + 1) with hM
  set w : ℕ → ℝ[X] := fun n => ((t • J) ^ n) u with hw
  have hLw : ∀ n, (t • J) (w n) = w (n + 1) := fun n => by
    change (t • J) (((t • J) ^ n) u) = ((t • J) ^ (n + 1)) u
    rw [_root_.pow_succ', Module.End.mul_apply]
  have w_coeff : ∀ j, j ≤ m → (w j).coeff 0 = y j := by
    intro j hj
    simp only [hw, smul_pow, LinearMap.smul_apply, hu, map_sum, map_smul]
    rw [finsetSum_coeff]
    simp only [coeff_smul, smul_eq_mul]
    rw [sum_eq_single j]
    · rw [hg j j (by omega), if_pos rfl]
      have : t ^ j ≠ 0 := by positivity
      field_simp
    · intro i _ hij; rw [hg i j (by omega), if_neg (Ne.symm hij)]; simp
    · intro h; exact absurd (mem_range.2 (by omega)) h
  have w_top : w (m + 1) = t • ∑ i ∈ range (m + 1), t ^ (m - i) • (y i • (J ^ (m + 1)) (g i)) := by
    simp only [hw, smul_pow, LinearMap.smul_apply, hu, map_sum, map_smul, smul_sum, smul_smul]
    refine sum_congr rfl fun i hi => ?_
    congr 1
    have hi' := mem_range.1 hi
    have e : t ^ (m + 1) = t * (t ^ (m - i) * t ^ i) := by
      rw [← pow_add, show m - i + i = m by omega, ← _root_.pow_succ']
    have : t ^ i ≠ 0 := by positivity
    rw [e]; field_simp
  have N0 : ip (w (m + 1)) (w (m + 1)) ≤ t ^ 2 * K := by
    have := hKb (fun i => t ^ (m - i)) (fun i => by
      rw [abs_of_nonneg (by positivity)]; exact pow_le_one₀ ht0.le (by linarith))
    rw [w_top]
    simp only [map_smul, LinearMap.smul_apply, smul_eq_mul]
    calc t * (t * _) = t ^ 2 * _ := by rw [← mul_assoc, ← pow_two]
      _ ≤ t ^ 2 * K := mul_le_mul_of_nonneg_left this (by positivity)
  have Nn : ∀ n, m + 1 ≤ n → ip (w n) (w n) ≤ t ^ 2 * K := by
    intro n hn
    induction n, hn using Nat.le_induction with
    | base => exact N0
    | succ n hn ih =>
      rw [← hLw]
      simp only [map_smul, LinearMap.smul_apply, smul_eq_mul]
      have b1 := J_diss.bdd (w n)
      have b2 := ip_nonneg (w n)
      have b3 : t * (t * ip (J (w n)) (J (w n))) ≤ t * (t * (3 ^ 2 * ip (w n) (w n))) := by
        gcongr
      have b4 : t * (t * 3 ^ 2) ≤ 1 := by nlinarith
      nlinarith
  set D := br ip (t • J) with hD
  have hd : ∀ i j, D (w i) (w j) = t * ((w i).coeff 0 * (w j).coeff 0) := fun i j => br_smul_J _ _ _
  have tail : ∀ n, m + 1 ≤ n → |(w n).coeff 0| ≤ t * (K + 1) := by
    intro n hn
    refine abs_le_of_sq_le_sq ?_ (by positivity)
    refine ((coeff_sq_le (w n) 0).trans (Nn n hn)).trans ?_
    rw [mul_pow]
    exact mul_le_mul_of_nonneg_left (by nlinarith) (by positivity)
  have hX : ∀ i j, i ≤ m → m + 1 ≤ j → |-(D (w i) (w j))| ≤ t ^ 2 * X₀ := by
    intro i j hi hj
    rw [abs_neg, hd, abs_mul, abs_mul, abs_of_pos ht0, w_coeff i hi]
    have a1 : |y i| ≤ Ym :=
      single_le_sum (f := fun i => |y i|) (fun _ _ => abs_nonneg _) (mem_range.2 (by omega))
    have a2 := mul_le_mul a1 (tail j hj) (abs_nonneg _) hYm0
    calc t * (|y i| * |(w j).coeff 0|) ≤ t * (Ym * (t * (K + 1))) :=
          mul_le_mul_of_nonneg_left a2 ht0.le
      _ = t ^ 2 * X₀ := by rw [hX₀]; ring
  have hZ : ∀ i j, m + 1 ≤ i → m + 2 ≤ j → |-(ip (w i) (w j))| ≤ t ^ 2 * K := by
    intro i j hi hj
    rw [abs_neg]
    refine (ip_psd.abs_le (show (0 : ℝ) < 1 / 2 by norm_num) _ _).trans ?_
    have := Nn i hi; have := Nn j (by omega)
    linarith
  have main := energy_real (fun i j => -(ip (w i) (w j))) (fun i j => -(D (w i) (w j)))
    (fun i j => by simp only [ip_symm (w i) (w j)])
    (fun i j => by simp only [hd]; ring)
    (fun i j => by simp only [hD, br_apply, hLw]; ring)
    m hm hm2 (t ^ 2 * X₀) (t ^ 2 * K) (by positivity) (by positivity) hX hZ r M (by omega) η s
    r0 r1 r2 r3 r4
  have expand : ip (∑ k ∈ range M, r k • ((t • J) ^ k) u) (∑ k ∈ range M, r k • ((t • J) ^ k) u)
      = -∑ i ∈ range M, ∑ j ∈ range M, r i * r j * -(ip (w i) (w j)) := by
    simp only [map_sum, LinearMap.sum_apply, map_smul, LinearMap.smul_apply, smul_eq_mul, hw]
    rw [sum_comm, ← sum_neg_distrib]
    refine sum_congr rfl fun i _ => ?_
    try rw [mul_sum]
    rw [← sum_neg_distrib]
    refine sum_congr rfl fun j _ => ?_
    rw [ip_symm (((t • J) ^ j) u) (((t • J) ^ i) u)]; ring
  have quad : ∑ i ∈ range (m + 1), ∑ j ∈ range (m + 1),
      -(D (w i) (w j)) / ((i ! : ℝ) * (j ! : ℝ) * ((i : ℝ) + j + 1)) = -(t * h₀) := by
    rw [hh₀, ← hy, mul_sum, ← sum_neg_distrib]
    refine sum_congr rfl fun i hi => ?_
    rw [mul_sum, ← sum_neg_distrib]
    refine sum_congr rfl fun j hj => ?_
    rw [hd, w_coeff i (by have := mem_range.1 hi; omega), w_coeff j (by have := mem_range.1 hj; omega)]
    ring
  have dm : D (w m) (w m) = t := by rw [hd, w_coeff m le_rfl, ym]; ring
  have w0 : ip (w 0) (w 0) = ip u u := by simp [hw]
  simp only [quad, dm, w0] at main
  change ip u u < ip (∑ k ∈ range M, r k • ((t • J) ^ k) u) (∑ k ∈ range M, r k • ((t • J) ^ k) u)
  rw [expand]
  have e1 : 2 * s * ip (w (m + 1)) (w (m + 1)) ≤ 2 * s * (t ^ 2 * K) :=
    mul_le_mul_of_nonneg_left N0 (by positivity)
  have e2 : t ^ 2 * W < t * (η - h₀) := by nlinarith
  have e3 : t ^ 2 * W = 2 * s * (t ^ 2 * K) + ((2 * (m : ℝ) + 2) ^ 2 + 6 * m + 2) * (t ^ 2 * X₀)
      + 9 * ((m + 1) * (t ^ 2 * X₀) + t ^ 2 * K) := by rw [hW]; ring
  linarith

/-- **Sharpness.** One bounded dissipative operator `J` serves for all orders: if
`binom(p, p/2) ∑ hᵢ^(p+1) > (∑ hᵢ)^(p+1)`, then for all small `τ` the steps `τ h₁, …, τ h_N`
together increase the energy of some vector. -/
theorem energy_sharp (p : ℕ) (hp : 4 ∣ p) (hp0 : 0 < p) (l : List ℝ) (hpos : ∀ h ∈ l, 0 < h)
    (hcond : l.sum ^ (p + 1) < (Nat.choose p (p / 2) : ℝ) * (l.map (· ^ (p + 1))).sum) :
    ∃ τ₀ : ℝ, 0 < τ₀ ∧ ∀ τ, 0 < τ → τ < τ₀ → ∃ u : ℝ[X],
      ip u u < ip (run p J (l.map (τ * ·)) u) (run p J (l.map (τ * ·)) u) := by
  obtain ⟨k, rfl⟩ := hp
  have e : 4 * k = 2 * (2 * k) := by ring
  have e2 : 2 * (2 * k) / 2 = 2 * k := by omega
  rw [e, e2] at hcond
  rw [e]
  exact sharp_aux (2 * k) (even_two_mul k) (by omega) l hpos hcond

/-! ## The optimal waiting time -/

lemma spread (a b H K : ℝ) (h1 : a + b = H + K) (hb : 0 ≤ b) (hbK : b ≤ K) (hKH : K ≤ H) (n : ℕ) :
    H ^ n + K ^ n ≤ a ^ n + b ^ n := by
  have key : ∀ n, K ^ n - b ^ n ≤ a ^ n - H ^ n := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      have ha : a = H + K - b := by linarith
      have q1 : K * (K ^ n - b ^ n) ≤ a * (a ^ n - H ^ n) := by
        have p0 : 0 ≤ K ^ n - b ^ n := sub_nonneg.2 (pow_le_pow_left₀ hb hbK n)
        exact mul_le_mul (by linarith) ih p0 (by linarith)
      have q2 : (K - b) * b ^ n ≤ (a - H) * H ^ n := by
        have : a - H = K - b := by linarith
        rw [this]
        exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hb (by linarith) n) (by linarith)
      have i1 : K ^ (n + 1) - b ^ (n + 1) = K * (K ^ n - b ^ n) + (K - b) * b ^ n := by ring
      have i2 : a ^ (n + 1) - H ^ (n + 1) = a * (a ^ n - H ^ n) + (a - H) * H ^ n := by ring
      rw [i1, i2]; linarith
  have := key n; linarith

lemma pow_add_sum (q : ℕ) (l : List ℝ) (h0 : ∀ x ∈ l, 0 < x) :
    (l.map (· ^ (q + 1))).sum ≤ l.sum ^ (q + 1) := by
  have h1 := pow_sum_le q l.sum l h0
    (fun x hx => List.single_le_sum (fun y hy => (h0 y hy).le) _ hx)
  rwa [← _root_.pow_succ] at h1

/-- Among lists with a given sum `T` and entries at most `T θ`, `1/2 ≤ θ ≤ 1`, the sum of powers
is at most that of the two entries `T θ, T (1 - θ)`. -/
lemma sum_pow_two (q : ℕ) (θ : ℝ) (h1 : 1 / 2 ≤ θ) (h2 : θ ≤ 1) (l : List ℝ)
    (h0 : ∀ x ∈ l, 0 < x) (hm : ∀ x ∈ l, x ≤ θ * l.sum) :
    (l.map (· ^ (q + 1))).sum ≤ (θ ^ (q + 1) + (1 - θ) ^ (q + 1)) * l.sum ^ (q + 1) := by
  by_cases hnil : l = []
  · subst hnil; simp
  obtain ⟨H, hH, hmax⟩ := exists_max l hnil
  have hH0 := h0 H hH
  have hT : 0 ≤ l.sum := sum_nonneg' l h0
  have hHm := hm H hH
  have e : (θ ^ (q + 1) + (1 - θ) ^ (q + 1)) * l.sum ^ (q + 1)
      = (θ * l.sum) ^ (q + 1) + ((1 - θ) * l.sum) ^ (q + 1) := by rw [mul_pow, mul_pow]; ring
  have hn : 0 ≤ (1 - θ) * l.sum := mul_nonneg (by linarith) hT
  rw [e]
  rcases le_or_gt (l.sum / 2) H with h | h
  · obtain ⟨l₁, l₂, rfl⟩ := List.append_of_mem hH
    have hs : (l₁ ++ H :: l₂).sum = H + (l₁ ++ l₂).sum := by
      simp [List.sum_append]; ring
    have hs' : ((l₁ ++ H :: l₂).map (· ^ (q + 1))).sum
        = H ^ (q + 1) + ((l₁ ++ l₂).map (· ^ (q + 1))).sum := by
      simp [List.sum_append]; ring
    have h3 := pow_add_sum q (l₁ ++ l₂) (fun x hx => h0 x (by
      rcases List.mem_append.1 hx with h | h <;> simp [h]))
    rw [hs']
    refine le_trans (add_le_add le_rfl h3) ?_
    exact spread _ _ H _ (by rw [← hs]; ring) hn (by linarith) (by linarith) _
  · have h3 := pow_sum_le q H l h0 hmax
    have h4 : H ^ q * l.sum ≤ (l.sum / 2) ^ q * l.sum :=
      mul_le_mul_of_nonneg_right (pow_le_pow_left₀ hH0.le h.le q) hT
    have h5 : (l.sum / 2) ^ q * l.sum = (l.sum / 2) ^ (q + 1) + (l.sum / 2) ^ (q + 1) := by ring
    have h6 := spread (θ * l.sum) ((1 - θ) * l.sum) (l.sum / 2) (l.sum / 2) (by ring) hn
      (by nlinarith) le_rfl (q + 1)
    linarith

/-- **Waiting rule with the optimal constant.** Let `1/2 ≤ θ ≤ 1` with
`binom(p, p/2) (θ^(p+1) + (1-θ)^(p+1)) < 1`.  If every step is at most `θ` times the elapsed time,
the energy is not larger than at the start. -/
theorem energy_wait.{u} (p : ℕ) (hp : 4 ∣ p) (hp0 : 0 < p) (θ : ℝ) (h1 : 1 / 2 ≤ θ) (h2 : θ ≤ 1)
    (hθ : (Nat.choose p (p / 2) : ℝ) * (θ ^ (p + 1) + (1 - θ) ^ (p + 1)) < 1) :
    ∃ lam : ℝ, 0 < lam ∧ ∀ (E : Type u) [AddCommGroup E] [Module ℝ E]
      (B : E →ₗ[ℝ] E →ₗ[ℝ] ℝ) (L : E →ₗ[ℝ] E) (c : ℝ), 0 ≤ c → Diss B L c →
      ∀ l : List ℝ, (∀ h ∈ l, 0 < h) → (∀ h ∈ l, h * c ≤ lam) → (∀ h ∈ l, h ≤ θ * l.sum) →
        ∀ u : E, B (run p L l u) (run p L l u) ≤ B u u := by
  obtain ⟨lam, hl, H⟩ := energy_variable_steps.{u} p hp hp0
    (1 - (Nat.choose p (p / 2) : ℝ) * (θ ^ (p + 1) + (1 - θ) ^ (p + 1))) (by linarith)
  refine ⟨lam, hl, fun E _ _ B L c hc hD l h0 hs hm u => H E B L c hc hD l h0 hs ?_ u⟩
  have := mul_le_mul_of_nonneg_left (sum_pow_two p θ h1 h2 l h0 hm)
    (show (0 : ℝ) ≤ (Nat.choose p (p / 2) : ℝ) by positivity)
  linarith

/-- The constant in `energy_wait` cannot be improved: if the sum exceeds `1`, the two steps
`τ θ, τ (1 - θ)` increase the energy of some vector, for all small `τ`. -/
theorem energy_wait_sharp (p : ℕ) (hp : 4 ∣ p) (hp0 : 0 < p) (θ : ℝ) (h1 : 1 / 2 ≤ θ) (h2 : θ < 1)
    (hθ : 1 < (Nat.choose p (p / 2) : ℝ) * (θ ^ (p + 1) + (1 - θ) ^ (p + 1))) :
    ∃ τ₀ : ℝ, 0 < τ₀ ∧ ∀ τ, 0 < τ → τ < τ₀ → ∃ u : ℝ[X],
      ip u u < ip (run p J [τ * θ, τ * (1 - θ)] u) (run p J [τ * θ, τ * (1 - θ)] u) := by
  have := energy_sharp p hp hp0 [θ, 1 - θ] (by
    intro h hh; simp at hh; rcases hh with rfl | rfl <;> linarith) (by simpa using hθ)
  simpa using this

/-! ## The constant `α_p`; the waiting time is `κ_p = 1 / α_p` -/

/-- `g p θ = θ^(p+1) + (1-θ)^(p+1)`. -/
noncomputable def g (p : ℕ) (θ : ℝ) : ℝ := θ ^ (p+1) + (1-θ)^(p+1)
theorem g_mono (p : ℕ) (hp : 0 < p) {s t : ℝ} (h1 : 1/2 ≤ s) (h : s < t) (h2 : t ≤ 1) : g p s < g p t := by
  have q := spread t (1-t) s (1-s) (by ring) (by linarith) (by linarith) (by linarith) p
  have q3 : (1-t)^p < s^p := pow_lt_pow_left₀ (by linarith) (by linarith) (by omega)
  have q4 : (1-t)^p ≤ (1-s)^p := pow_le_pow_left₀ (by linarith) (by linarith) p
  have i1 : g p t - g p s = t * (t^p - s^p) + (t-s)*s^p - ((1-s)*((1-s)^p-(1-t)^p) + (t-s)*(1-t)^p) := by
    unfold g; ring
  have a1 : (1-s)*((1-s)^p-(1-t)^p) ≤ t * (t^p - s^p) :=
    mul_le_mul (by linarith) (by linarith) (by linarith) (by linarith)
  have a2 : (t-s)*(1-t)^p < (t-s)*s^p := mul_lt_mul_of_pos_left q3 (by linarith)
  linarith
/-- Theorem 3 (a) in the paper's form, for any solution θp. -/
theorem thm3a.{u} (p : ℕ) (hp : 4 ∣ p) (hp0 : 0 < p) (θp : ℝ) (a : 1/2 < θp) (b : θp < 1)
   (e : (Nat.choose p (p/2) : ℝ) * g p θp = 1) (κ : ℝ) (hκ : 1/θp < κ) :
   ∃ lam : ℝ, 0 < lam ∧ ∀ (E : Type u) [AddCommGroup E] [Module ℝ E]
      (B : E →ₗ[ℝ] E →ₗ[ℝ] ℝ) (L : E →ₗ[ℝ] E) (c : ℝ), 0 ≤ c → Diss B L c →
      ∀ l : List ℝ, (∀ h ∈ l, 0 < h) → (∀ h ∈ l, h * c ≤ lam) → (∀ h ∈ l, κ * h ≤ l.sum) →
        ∀ u : E, B (run p L l u) (run p L l u) ≤ B u u := by
  have hp1 : 0 < 1/θp := by positivity
  have k0 : 0 < κ := by linarith
  have hk : 1/κ < θp := by
    rw [div_lt_iff₀ (by linarith)] at hκ; rw [div_lt_iff₀ k0]; linarith
  have C0 : (0:ℝ) < (Nat.choose p (p/2) : ℝ) := by exact_mod_cast Nat.choose_pos (by omega)
  have m1 : max (1/2) (1/κ) < θp := max_lt a hk
  have := g_mono p hp0 (le_max_left _ _) m1 b.le
  obtain ⟨lam, hl, H⟩ := energy_wait.{u} p hp hp0 (max (1/2) (1/κ)) (le_max_left _ _) (by linarith)
    (by have := mul_lt_mul_of_pos_left this C0; unfold g at this e; linarith)
  refine ⟨lam, hl, fun E _ _ B L c hc hD l h0 h1 h2 => H E B L c hc hD l h0 h1 fun h hh => ?_⟩
  have s0 := sum_nonneg' l h0
  have : h ≤ 1/κ * l.sum := by rw [one_div_mul_eq_div, le_div_iff₀ k0]; linarith [h2 h hh]
  exact this.trans (mul_le_mul_of_nonneg_right (le_max_right _ _) s0)
theorem thm3b (p : ℕ) (hp : 4 ∣ p) (hp0 : 0 < p) (θp : ℝ) (a : 1/2 < θp) (b : θp < 1)
   (e : (Nat.choose p (p/2) : ℝ) * g p θp = 1) (κ : ℝ) (k1 : 1 < κ) (hκ : κ < 1/θp) :
   ∃ τ₀ : ℝ, 0 < τ₀ ∧ ∀ τ, 0 < τ → τ < τ₀ → ∃ u : ℝ[X],
      ip u u < ip (run p J [τ * (1/κ), τ * (1 - 1/κ)] u) (run p J [τ * (1/κ), τ * (1 - 1/κ)] u) := by
  have hk : θp < 1/κ := by
    rw [lt_div_iff₀ (by linarith)] at hκ; rw [lt_div_iff₀ (by linarith)]; linarith
  have hk1 : 1/κ < 1 := by rw [div_lt_one (by linarith)]; exact k1
  have C0 : (0:ℝ) < (Nat.choose p (p/2) : ℝ) := by exact_mod_cast Nat.choose_pos (by omega)
  have := g_mono p hp0 a.le hk hk1.le
  exact energy_wait_sharp p hp hp0 (1/κ) (by linarith) hk1
    (by have := mul_lt_mul_of_pos_left this C0; unfold g at this e; linarith)
/-- uniqueness of θp -/
theorem uniq (p : ℕ) (hp0 : 0 < p) (s t : ℝ) (a : 1/2 ≤ s) (b : s ≤ 1) (a' : 1/2 ≤ t) (b' : t ≤ 1)
  (es : (Nat.choose p (p/2) : ℝ) * g p s = 1) (et : (Nat.choose p (p/2) : ℝ) * g p t = 1) : s = t := by
  have C0 : (0:ℝ) < (Nat.choose p (p/2) : ℝ) := by exact_mod_cast Nat.choose_pos (by omega)
  have h : g p s = g p t := mul_left_cancel₀ C0.ne' (es.trans et.symm)
  rcases lt_trichotomy s t with q | q | q
  · have := g_mono p hp0 a q b'; linarith
  · exact q
  · have := g_mono p hp0 a' q b; linarith

theorem exists_theta (p : ℕ) (hp : 4 ∣ p) (hp0 : 0 < p) :
    ∃ θ : ℝ, 1 / 2 < θ ∧ θ < 1 ∧ (Nat.choose p (p / 2) : ℝ) * g p θ = 1 := by
  obtain ⟨k, rfl⟩ := hp
  have e2 : 4 * k / 2 = 2 * k := by omega
  have e : 4 * k = 2 * (2 * k) := by ring
  have hC : (Nat.choose (4 * k) (4 * k / 2) : ℝ) < 2 ^ (4 * k) := by
    rw [e2, e]; exact choose_lt (2 * k) (by omega)
  have hC1 : (1 : ℝ) < (Nat.choose (4 * k) (4 * k / 2) : ℝ) := by
    rw [e2]
    have h1 : Nat.choose (4 * k) 1 ≤ Nat.choose (4 * k) (4 * k / 2) := Nat.choose_le_middle 1 _
    rw [Nat.choose_one_right, e2] at h1
    have : 1 < Nat.choose (4 * k) (2 * k) := by omega
    exact_mod_cast this
  set C : ℝ := (Nat.choose (4 * k) (4 * k / 2) : ℝ) with hCdef
  have cont : ContinuousOn (fun θ : ℝ => C * g (4 * k) θ) (Set.Icc (1 / 2) 1) := by
    unfold g; fun_prop
  have v0 : C * g (4 * k) (1 / 2) < 1 := by
    have : g (4 * k) (1 / 2) = 1 / 2 ^ (4 * k) := by
      unfold g; rw [show (1 : ℝ) - 1 / 2 = 1 / 2 by norm_num, pow_succ, one_div_pow]; ring
    rw [this, mul_one_div, div_lt_one (by positivity)]; exact hC
  have v1 : 1 < C * g (4 * k) 1 := by
    have : g (4 * k) 1 = 1 := by unfold g; simp
    rw [this, mul_one]; exact hC1
  obtain ⟨θ, hθ, h⟩ := intermediate_value_Icc (by norm_num : (1 : ℝ) / 2 ≤ 1) cont ⟨v0.le, v1.le⟩
  simp only at h
  refine ⟨θ, lt_of_le_of_ne hθ.1 ?_, lt_of_le_of_ne hθ.2 ?_, h⟩
  · rintro rfl; linarith
  · rintro rfl; linarith

/-- **The optimal waiting time.** There is exactly one `θ` in `(1/2, 1)` with
`binom(p, p/2) (θ^(p+1) + (1-θ)^(p+1)) = 1`; for `κ > 1/θ` the energy is not larger than at the
start once the elapsed time is at least `κ` times the largest step, and for `1 < κ < 1/θ` two steps
with elapsed time `κ` times the larger one can increase it. -/
theorem waiting_time.{u} (p : ℕ) (hp : 4 ∣ p) (hp0 : 0 < p) :
    ∃ θ : ℝ, (1 / 2 < θ ∧ θ < 1 ∧ (Nat.choose p (p / 2) : ℝ) * g p θ = 1) ∧
      (∀ θ' : ℝ, 1 / 2 < θ' → θ' < 1 → (Nat.choose p (p / 2) : ℝ) * g p θ' = 1 → θ' = θ) ∧
      (∀ κ : ℝ, 1 / θ < κ → ∃ lam : ℝ, 0 < lam ∧
        ∀ (E : Type u) [AddCommGroup E] [Module ℝ E]
          (B : E →ₗ[ℝ] E →ₗ[ℝ] ℝ) (L : E →ₗ[ℝ] E) (c : ℝ), 0 ≤ c → Diss B L c →
          ∀ l : List ℝ, (∀ h ∈ l, 0 < h) → (∀ h ∈ l, h * c ≤ lam) → (∀ h ∈ l, κ * h ≤ l.sum) →
            ∀ u : E, B (run p L l u) (run p L l u) ≤ B u u) ∧
      (∀ κ : ℝ, 1 < κ → κ < 1 / θ → ∃ τ₀ : ℝ, 0 < τ₀ ∧ ∀ τ, 0 < τ → τ < τ₀ → ∃ u : ℝ[X],
        ip u u < ip (run p J [τ * (1 / κ), τ * (1 - 1 / κ)] u)
          (run p J [τ * (1 / κ), τ * (1 - 1 / κ)] u)) := by
  obtain ⟨θ, h1, h2, h3⟩ := exists_theta p hp hp0
  exact ⟨θ, ⟨h1, h2, h3⟩,
    fun θ' a b e => uniq p hp0 θ' θ a.le b.le h1.le h2.le e h3,
    fun κ hκ => thm3a.{u} p hp hp0 θ h1 h2 h3 κ hκ,
    fun κ k1 hκ => thm3b p hp hp0 θ h1 h2 h3 κ k1 hκ⟩

/-! ## Checks that the definitions are the intended ones -/

lemma J_coeff_zero (p : ℝ[X]) : (J p).coeff 0 = p.coeff 1 - p.coeff 0 / 2 := by
  rw [J_apply]; simp [coeff_divX]

lemma J_coeff_succ (p : ℝ[X]) (i : ℕ) : (J p).coeff (i + 1) = p.coeff (i + 2) - p.coeff i := by
  rw [J_apply]; simp [coeff_divX]

lemma ip_X_pow (i j : ℕ) : ip (X ^ i) (X ^ j) = if i = j then 1 else 0 := by
  rw [ip_eq _ _ (i + 1) (by simp), sum_eq_single i]
  · simp [coeff_X_pow]
  · intro k _ hk; simp [coeff_X_pow, hk]
  · intro h; simp at h

end RKSteps

#print axioms RKSteps.energy_variable_steps
#print axioms RKSteps.energy_wait_two
#print axioms RKSteps.energy_wait
#print axioms RKSteps.J_diss
#print axioms RKSteps.energy_sharp
#print axioms RKSteps.energy_wait_sharp
#print axioms RKSteps.waiting_time
