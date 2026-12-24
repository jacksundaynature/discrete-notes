import Bars037.Periodic
import Bars037.Example

/-!
# The density of a periodic packing (AMR-2026-037, Section 3)

A periodic packing has the density `mn/C`, and this is at least `2m/(m²+1)` exactly if `T ≥ 0`.
-/

namespace Bars037

open Finset

section
variable {L : ℕ} {g : ℤ → ℤ}

theorem block (h : ∀ x, g (x + L) = g x) (a : ℤ) : ∑ j ∈ range L, g (a + j) = ∑ j ∈ range L, g (0 + j) := by
  have step : ∀ a : ℤ, ∑ j ∈ range L, g (a + 1 + j) = ∑ j ∈ range L, g (a + j) := fun a => by
    have h2 := sum_range_succ (fun j : ℕ => g (a + j)) L
    have h3 := sum_range_succ' (fun j : ℕ => g (a + j)) L
    have h4 : ∀ j : ℕ, g (a + ((j + 1 : ℕ) : ℤ)) = g (a + 1 + j) := fun j => by congr 1; push_cast; ring
    simp only [h4] at h3
    have h5 := h a
    simp only [Nat.cast_zero, add_zero] at h3
    linarith
  induction a using Int.induction_on with
  | zero => rfl
  | succ i ih => rw [step, ih]
  | pred i ih => rw [← ih, ← step (-(i : ℤ) - 1), sub_add_cancel]

/-- The sum over `N` consecutive places, compared with the mean over a period. -/
theorem mean (hL : 0 < L) (h : ∀ x, g (x + L) = g x) {K : ℤ} (h0 : ∀ x, 0 ≤ g x) (h1 : ∀ x, g x ≤ K) (a : ℤ) (N : ℕ) :
    |(L : ℤ) * ∑ j ∈ range N, g (a + j) - N * ∑ j ∈ range L, g (0 + j)| ≤ K * L ^ 2 := by
  induction N using Nat.strong_induction_on with
  | _ N ih =>
    have bd : ∀ (b : ℤ) (n : ℕ), 0 ≤ ∑ j ∈ range n, g (b + j) ∧ ∑ j ∈ range n, g (b + j) ≤ n * K := fun b n =>
      ⟨sum_nonneg fun _ _ => h0 _, (sum_le_sum fun _ _ => h1 _).trans (by simp)⟩
    rcases lt_or_ge N L with hN | hN
    · have a1 := bd a N; have a2 := bd 0 L
      have hN' : (N : ℤ) ≤ L := by exact_mod_cast hN.le
      have hK : 0 ≤ K := (h0 0).trans (h1 0)
      have hL' : (0 : ℤ) ≤ L := by positivity
      have hN0 : (0 : ℤ) ≤ N := by positivity
      have b1 := mul_le_mul_of_nonneg_left a1.2 hL'
      have b2 := mul_le_mul_of_nonneg_left a2.2 hN0
      have b3 : (L : ℤ) * (N * K) ≤ K * L ^ 2 := by nlinarith [mul_nonneg hL' hK]
      have b4 := mul_nonneg hL' a1.1; have b5 := mul_nonneg hN0 a2.1
      rw [abs_le]; constructor <;> nlinarith
    · obtain ⟨n, rfl⟩ : ∃ n, N = n + L := ⟨N - L, by omega⟩
      have := ih n (by omega)
      rw [sum_range_add]
      have h3 : ∑ x ∈ range L, g (a + ((n + x : ℕ) : ℤ)) = ∑ j ∈ range L, g (0 + j) := by
        rw [← block h (a + n)]; exact sum_congr rfl fun j _ => by congr 1; push_cast; ring
      rw [h3]
      convert this using 2
      push_cast; ring

end

section
variable {m L : ℕ} {P : Set (Set (ℤ × ℤ))}

/-- A periodic packing has the density `mn/C`, where `C = L²`. -/
theorem density_periodic (hm : 2 ≤ m) (hP : IsPacking m P) (h1 : Inv P (L, 0)) (h2 : Inv P (0, L)) (hL : 0 < L) :
    HasDensity P (m * nBars m P L / (L : ℝ) ^ 2) := by
  classical
  obtain ⟨M, rfl⟩ : ∃ M, m = M + 1 := ⟨m - 1, by omega⟩
  have hC := covered_sum hm hP h1 h2
  obtain ⟨f, hf⟩ : ∃ f : ℤ → ℤ → ℤ, f = fun r c => if (r, c) ∈ covered P then 1 else 0 := ⟨_, rfl⟩
  have f0 : ∀ r c, 0 ≤ f r c := fun r c => by rw [hf]; simp only; split_ifs <;> norm_num
  have f1 : ∀ r c, f r c ≤ 1 := fun r c => by rw [hf]; simp only; split_ifs <;> norm_num
  have p1 : ∀ r x, f r (x + L) = f r x := fun r x => by
    rw [hf]; exact if_congr (by have := h2.cov (r, x); simpa using this) rfl rfl
  have p2 : ∀ r x, f (r + L) x = f r x := fun r x => by
    rw [hf]; exact if_congr (by have := h1.cov (r, x); simpa using this) rfl rfl
  have key : ∀ r c N, |((L : ℤ) ^ 2) * count P r c N - ((M + 1 : ℤ) * nBars (M + 1) P L) * (N : ℤ) ^ 2| ≤ (2 * L ^ 3) * N := by
    intro r c N
    rw [count_eq, ← hC, ← hf]
    -- the rows
    have a1 : |∑ i ∈ range N, ((L : ℤ) * ∑ j ∈ range N, f (r + i) (c + j) - N * ∑ j ∈ range L, f (r + i) (0 + j))| ≤ N * (1 * L ^ 2) := by
      refine (abs_sum_le_sum_abs _ _).trans ((sum_le_sum fun (i : ℕ) _ => mean hL (p1 (r + i)) (f0 _) (f1 _) c N).trans ?_)
      simp
    -- the columns
    have a2 := mean hL (g := fun x => ∑ j ∈ range L, f x (0 + j)) (K := L) (fun x => by simp only [p2]) (fun x => sum_nonneg fun _ _ => f0 _ _)
      (fun x => (sum_le_sum fun _ _ => f1 _ _).trans (by simp)) r N
    rw [sum_sub_distrib, ← mul_sum, ← mul_sum] at a1
    change |(L : ℤ) * S r c N f - _| ≤ _ at a1
    change |_ - (N : ℤ) * S 0 0 L f| ≤ _ at a2
    generalize S r c N f = A at *; generalize S 0 0 L f = B at *
    generalize ∑ i ∈ range N, ∑ j ∈ range L, f (r + i) (0 + j) = D at *
    rw [abs_le] at *
    have hL' : (0 : ℤ) ≤ L := by positivity
    have hN : (0 : ℤ) ≤ N := by positivity
    have b1 := mul_le_mul_of_nonneg_left a1.1 hL'; have b2 := mul_le_mul_of_nonneg_left a1.2 hL'
    have b3 := mul_le_mul_of_nonneg_left a2.1 hN; have b4 := mul_le_mul_of_nonneg_left a2.2 hN
    constructor <;> nlinarith
  have := density_of_count (P := P) (q := (L : ℤ) ^ 2) (p := (M + 1 : ℤ) * nBars (M + 1) P L) (K := 2 * L ^ 3) (by positivity) key
  push_cast at this ⊢; exact this

/-- The conjectured bound holds for a periodic maximal packing exactly if `T ≥ 0`, with equality on one side exactly if there is
equality on the other. -/
theorem T_iff (hm : 2 ≤ m) (hP : IsPacking m P) (hmax : IsMaximal m P) (h1 : Inv P (L, 0)) (h2 : Inv P (0, L)) (hL : 0 < L)
    {d : ℝ} (hd : HasDensity P d) :
    (2 * m / (m ^ 2 + 1) ≤ d ↔ 0 ≤ T m P L) ∧ (2 * m / (m ^ 2 + 1) = d ↔ T m P L = 0) := by
  obtain rfl := tendsto_nhds_unique (hd 0 0) (density_periodic hm hP h1 h2 hL 0 0)
  have e1 : (T m P L : ℝ) = (m ^ 2 + 1) * nBars m P L - 2 * (L : ℝ) ^ 2 := by exact_mod_cast prop1 hm hP hmax h1 h2
  have hL' : (0 : ℝ) < (L : ℝ) ^ 2 := by positivity
  have hm' : (0 : ℝ) < m := by positivity
  have e2 : (m : ℝ) * nBars m P L / (L : ℝ) ^ 2 - 2 * m / (m ^ 2 + 1) = m / ((L : ℝ) ^ 2 * (m ^ 2 + 1)) * T m P L := by
    rw [e1]; field_simp
  have hk : (0 : ℝ) < m / ((L : ℝ) ^ 2 * (m ^ 2 + 1)) := by positivity
  constructor
  · rw [← sub_nonneg, e2, mul_nonneg_iff_of_pos_left hk]; exact Int.cast_nonneg_iff
  · rw [eq_comm, ← sub_eq_zero, e2, mul_eq_zero, or_iff_right hk.ne']; exact Int.cast_eq_zero

end

end Bars037

#print axioms Bars037.density_periodic
#print axioms Bars037.T_iff
