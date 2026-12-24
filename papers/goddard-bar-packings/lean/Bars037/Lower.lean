import Bars037.Defs

/-!
# The density of a maximal packing is at least `2/(m+1)` (AMR-2026-037, Corollary 4; Goddard, Theorem 4)

The packing need not be periodic. The proof counts in a square: each vertical bar has a contact on its right side, and each
horizontal bar has one on its lower side, so there are at least as many contacts as bars; and the empty runs have at most `m - 1`
cells. All steps are inequalities for single cells, which are then summed over the square; a shift by `k` cells changes a sum by
at most `kN`.
-/

namespace Bars037

open Finset

/-- The sum of `f` over the square. -/
def S (r0 c0 : ℤ) (N : ℕ) (f : ℤ → ℤ → ℤ) : ℤ := ∑ i ∈ range N, ∑ j ∈ range N, f (r0 + i) (c0 + j)

theorem sum_up (g : ℤ → ℤ) (h0 : ∀ x, 0 ≤ g x) (h1 : ∀ x, g x ≤ 1) (a : ℤ) (N k : ℕ) :
    ∑ i ∈ range N, g (a + i + k) ≤ ∑ i ∈ range N, g (a + i) + k := by
  induction k with
  | zero => simp
  | succ k ih =>
    have h2 := sum_range_succ (fun i : ℕ => g (a + i + k)) N
    have h3 := sum_range_succ' (fun i : ℕ => g (a + i + k)) N
    have h4 : ∀ i : ℕ, g (a + ((i + 1 : ℕ) : ℤ) + k) = g (a + i + ((k + 1 : ℕ) : ℤ)) := fun i => by congr 1; push_cast; ring
    simp only [h4] at h3
    have := h0 (a + ((0 : ℕ) : ℤ) + k); have := h1 (a + N + k)
    push_cast at *; linarith

theorem sum_down (g : ℤ → ℤ) (h0 : ∀ x, 0 ≤ g x) (h1 : ∀ x, g x ≤ 1) (a : ℤ) (N k : ℕ) :
    ∑ i ∈ range N, g (a + i - k) ≤ ∑ i ∈ range N, g (a + i) + k := by
  induction k with
  | zero => simp
  | succ k ih =>
    have h2 := sum_range_succ (fun i : ℕ => g (a + i - ((k + 1 : ℕ) : ℤ))) N
    have h3 := sum_range_succ' (fun i : ℕ => g (a + i - ((k + 1 : ℕ) : ℤ))) N
    have h4 : ∀ i : ℕ, g (a + ((i + 1 : ℕ) : ℤ) - ((k + 1 : ℕ) : ℤ)) = g (a + i - k) := fun i => by congr 1; push_cast; ring
    simp only [h4] at h3
    have := h1 (a + ((0 : ℕ) : ℤ) - ((k + 1 : ℕ) : ℤ)); have := h0 (a + N - ((k + 1 : ℕ) : ℤ))
    push_cast at *; linarith

section
variable (r0 c0 : ℤ) (N : ℕ)

theorem S_mono {f g : ℤ → ℤ → ℤ} (h : ∀ r c, f r c ≤ g r c) : S r0 c0 N f ≤ S r0 c0 N g :=
  sum_le_sum fun _ _ => sum_le_sum fun _ _ => h _ _

theorem S_add (f g : ℤ → ℤ → ℤ) : S r0 c0 N (fun r c => f r c + g r c) = S r0 c0 N f + S r0 c0 N g := by
  simp only [S, sum_add_distrib]

theorem S_sub (f g : ℤ → ℤ → ℤ) : S r0 c0 N (fun r c => f r c - g r c) = S r0 c0 N f - S r0 c0 N g := by
  simp only [S, sum_sub_distrib]

theorem S_sum {ι : Type*} (s : Finset ι) (f : ι → ℤ → ℤ → ℤ) :
    S r0 c0 N (fun r c => ∑ k ∈ s, f k r c) = ∑ k ∈ s, S r0 c0 N (f k) := by
  simp only [S]
  exact (sum_congr rfl fun i _ => sum_comm).trans sum_comm

theorem S_swap (f : ℤ → ℤ → ℤ) : S c0 r0 N (fun r c => f c r) = S r0 c0 N f := sum_comm

theorem S_right {f : ℤ → ℤ → ℤ} (h0 : ∀ r c, 0 ≤ f r c) (h1 : ∀ r c, f r c ≤ 1) (k : ℕ) :
    S r0 c0 N (fun r c => f r (c + k)) ≤ S r0 c0 N f + k * N := by
  have : ∀ i ∈ range N, ∑ j ∈ range N, f (r0 + i) (c0 + j + k) ≤ ∑ j ∈ range N, f (r0 + i) (c0 + j) + k := fun i _ =>
    sum_up (f (r0 + i)) (h0 _) (h1 _) c0 N k
  refine (sum_le_sum this).trans (le_of_eq ?_)
  rw [sum_add_distrib]; simp [S, mul_comm]

theorem S_left {f : ℤ → ℤ → ℤ} (h0 : ∀ r c, 0 ≤ f r c) (h1 : ∀ r c, f r c ≤ 1) (k : ℕ) :
    S r0 c0 N (fun r c => f r (c - k)) ≤ S r0 c0 N f + k * N := by
  have : ∀ i ∈ range N, ∑ j ∈ range N, f (r0 + i) (c0 + j - k) ≤ ∑ j ∈ range N, f (r0 + i) (c0 + j) + k := fun i _ =>
    sum_down (f (r0 + i)) (h0 _) (h1 _) c0 N k
  refine (sum_le_sum this).trans (le_of_eq ?_)
  rw [sum_add_distrib]; simp [S, mul_comm]

theorem S_down {f : ℤ → ℤ → ℤ} (h0 : ∀ r c, 0 ≤ f r c) (h1 : ∀ r c, f r c ≤ 1) (k : ℕ) :
    S r0 c0 N (fun r c => f (r + k) c) ≤ S r0 c0 N f + k * N := by
  rw [← S_swap, ← S_swap r0 c0 N f]
  exact S_right c0 r0 N (f := fun r c => f c r) (fun r c => h0 c r) (fun r c => h1 c r) k

end

/-- The number of horizontal bars that cover `(r, c)`, if `hs` is the indicator of the first cells. -/
def hc (m : ℕ) (hs : ℤ → ℤ → ℤ) (r c : ℤ) : ℤ := ∑ i ∈ range m, hs r (c - i)

/-- The same for vertical bars, if `vs` is the indicator of the top cells. -/
def vc (m : ℕ) (vs : ℤ → ℤ → ℤ) (r c : ℤ) : ℤ := ∑ i ∈ range m, vs (r - i) c

/-- What is used of a maximal packing. -/
structure Pack (m : ℕ) (hs vs : ℤ → ℤ → ℤ) : Prop where
  h0 : ∀ r c, 0 ≤ hs r c
  v0 : ∀ r c, 0 ≤ vs r c
  one : ∀ r c, hc m hs r c + vc m vs r c ≤ 1
  row : ∀ r c, ∃ i < m, 1 ≤ hc m hs r (c + i) + vc m vs r (c + i)
  col : ∀ r c, ∃ i < m, 1 ≤ hc m hs (r + i) c + vc m vs (r + i) c

theorem Pack.swap {m : ℕ} {hs vs : ℤ → ℤ → ℤ} (H : Pack m hs vs) : Pack m (fun r c => vs c r) (fun r c => hs c r) where
  h0 r c := H.v0 c r
  v0 r c := H.h0 c r
  one r c := by have := H.one c r; unfold hc vc at *; linarith
  row r c := by obtain ⟨i, hi, h⟩ := H.col c r; exact ⟨i, hi, by unfold hc vc at *; linarith⟩
  col r c := by obtain ⟨i, hi, h⟩ := H.row c r; exact ⟨i, hi, by unfold hc vc at *; linarith⟩

section
variable {M : ℕ} {hs vs : ℤ → ℤ → ℤ} (H : Pack (M + 1) hs vs)
include H

/-- The two inequalities for the pairs of neighbours in a row. `q` is the number of contacts in the rows. -/
theorem Pack.rows (r0 c0 : ℤ) (N : ℕ) : ∃ q : ℤ,
    N * N - S r0 c0 N (fun r c => hc (M + 1) hs r c + vc (M + 1) vs r c) ≤
      M * (S r0 c0 N (vc (M + 1) vs) + S r0 c0 N hs + (M + 1) * N - q) + M * (M * N) ∧
    S r0 c0 N vs ≤ q + (M + 1) * (M * N) := by
  obtain ⟨cov, hcov⟩ : ∃ cov : ℤ → ℤ → ℤ, cov = fun r c => hc (M + 1) hs r c + vc (M + 1) vs r c := ⟨_, rfl⟩
  have hcv : ∀ r c, cov r c = hc (M + 1) hs r c + vc (M + 1) vs r c := fun r c => by rw [hcov]
  have hh0 : ∀ r c, 0 ≤ hc (M + 1) hs r c := fun r c => sum_nonneg fun i _ => H.h0 _ _
  have hv0 : ∀ r c, 0 ≤ vc (M + 1) vs r c := fun r c => sum_nonneg fun i _ => H.v0 _ _
  have c0' : ∀ r c, 0 ≤ cov r c := fun r c => by rw [hcv]; linarith [hh0 r c, hv0 r c]
  have c1' : ∀ r c, cov r c ≤ 1 := fun r c => by rw [hcv]; exact H.one r c
  have hs1 : ∀ r c, hs r c ≤ 1 := fun r c => by
    have h1 : hs r (c - ((0 : ℕ) : ℤ)) ≤ hc (M + 1) hs r c :=
      single_le_sum (f := fun i : ℕ => hs r (c - i)) (fun i _ => H.h0 _ _) (mem_range.2 (Nat.succ_pos M))
    simp only [Nat.cast_zero, sub_zero] at h1; linarith [H.one r c, hv0 r c]
  -- the pairs inside one horizontal bar
  obtain ⟨inn, hinn⟩ : ∃ inn : ℤ → ℤ → ℤ, inn = fun r c => ∑ i ∈ range M, hs r (c - i) := ⟨_, rfl⟩
  have i0 : ∀ r c, 0 ≤ inn r c := fun r c => by rw [hinn]; exact sum_nonneg fun i _ => H.h0 _ _
  have i1 : ∀ r c, hc (M + 1) hs r c = inn r c + hs r (c - M) := fun r c => by rw [hinn]; exact sum_range_succ _ _
  have i2 : ∀ r c, inn r c ≤ hc (M + 1) hs r (c + 1) := fun r c => by
    have h := sum_range_succ' (fun i : ℕ => hs r (c + 1 - i)) M
    have h' : ∀ i : ℕ, hs r (c + 1 - ((i + 1 : ℕ) : ℤ)) = hs r (c - i) := fun i => by congr 1; push_cast; ring
    simp only [h'] at h
    unfold hc; rw [h, hinn]; linarith [H.h0 r (c + 1 - ((0 : ℕ) : ℤ))]
  obtain ⟨rho, hrho⟩ : ∃ rho : ℤ → ℤ → ℤ, rho = fun r c => (1 - cov r c) * cov r (c + 1) := ⟨_, rfl⟩
  have rv : ∀ r c, rho r c = (1 - cov r c) * cov r (c + 1) := fun r c => by rw [hrho]
  have r0' : ∀ r c, 0 ≤ rho r c := fun r c => by rw [rv]; exact mul_nonneg (by linarith [c1' r c]) (c0' _ _)
  have r1' : ∀ r c, rho r c ≤ 1 := fun r c => by rw [rv]; nlinarith [c0' r c, c1' r c, c0' r (c + 1), c1' r (c + 1)]
  refine ⟨S r0 c0 N (fun r c => cov r c * cov r (c + 1) - inn r c), ?_, ?_⟩
  · -- an empty run has at most `M` cells
    have hA : ∀ r c, 1 - cov r c ≤ ∑ k ∈ range M, rho r (c + k) := fun r c => by
      rcases (show cov r c = 0 ∨ cov r c = 1 by have := c0' r c; have := c1' r c; omega) with h | h
      · classical
        have hex : ∃ i : ℕ, i < M + 1 ∧ 1 ≤ cov r (c + i) := by
          obtain ⟨i, hi, h⟩ := H.row r c; exact ⟨i, hi, by rw [hcv]; exact h⟩
        obtain ⟨f1, f2⟩ := Nat.find_spec hex
        have f3 := fun k => Nat.find_min hex (m := k)
        generalize Nat.find hex = i at *
        obtain ⟨j, rfl⟩ : ∃ j, i = j + 1 := ⟨i - 1, by
          rcases Nat.eq_zero_or_pos i with h' | h'
          · rw [h'] at f2; simp only [Nat.cast_zero, add_zero] at f2; omega
          · omega⟩
        have f4 := f3 j (by omega)
        have f5 : cov r (c + j) = 0 := by
          have := c0' r (c + j); have : ¬ 1 ≤ cov r (c + j) := fun h => f4 ⟨by omega, h⟩; omega
        have f6 : rho r (c + j) = 1 := by
          rw [rv, f5, show c + (j : ℤ) + 1 = c + ((j + 1 : ℕ) : ℤ) by push_cast; ring]; have := c1' r (c + ((j + 1 : ℕ) : ℤ)); omega
        have := single_le_sum (f := fun k : ℕ => rho r (c + k)) (fun k _ => r0' _ _) (mem_range.2 (show j < M by omega))
        simp only [f6] at this; linarith
      · rw [h]; exact le_trans (by norm_num) (sum_nonneg fun k _ => r0' _ _)
    have h1 := S_mono r0 c0 N hA
    rw [S_sum r0 c0 N (range M) (fun k r c => rho r (c + k)), S_sub r0 c0 N (fun _ _ => 1) cov] at h1
    have h2 : ∑ k ∈ range M, S r0 c0 N (fun r c => rho r (c + k)) ≤ ∑ k ∈ range M, (S r0 c0 N rho + M * N) :=
      sum_le_sum fun k hk => (S_right r0 c0 N r0' r1' k).trans (by
        have : (k : ℤ) * N ≤ M * N := mul_le_mul_of_nonneg_right (by exact_mod_cast (mem_range.1 hk).le) (by positivity)
        linarith)
    rw [sum_const, card_range, nsmul_eq_mul] at h2
    have h3 : S r0 c0 N (fun _ _ => 1) = N * N := by simp [S]
    have h4 : S r0 c0 N rho = S r0 c0 N (fun r c => cov r (c + 1)) - S r0 c0 N inn -
        S r0 c0 N (fun r c => cov r c * cov r (c + 1) - inn r c) := by
      rw [← S_sub, ← S_sub]; congr 1; funext r c; rw [rv]; ring
    have h5 := S_right r0 c0 N c0' c1' 1
    have h6 : S r0 c0 N (hc (M + 1) hs) = S r0 c0 N inn + S r0 c0 N (fun r c => hs r (c - M)) := by
      rw [← S_add]; congr 1; funext r c; exact i1 r c
    have h7 := S_left r0 c0 N H.h0 hs1 M
    have h8 : S r0 c0 N cov = S r0 c0 N (hc (M + 1) hs) + S r0 c0 N (vc (M + 1) vs) := by rw [← S_add, hcov]
    rw [← hcov]
    push_cast at h5
    have h9 : S r0 c0 N rho ≤ S r0 c0 N (vc (M + 1) vs) + S r0 c0 N hs + (M + 1) * N -
        S r0 c0 N (fun r c => cov r c * cov r (c + 1) - inn r c) := by linarith
    have h10 := mul_le_mul_of_nonneg_left h9 (show (0 : ℤ) ≤ M by positivity)
    linarith
  · -- each vertical bar has a contact on its right side
    have hC : ∀ r c, vs r c ≤ ∑ i ∈ range (M + 1), vs (r + i - i) c * cov (r + i) (c + 1) := fun r c => by
      obtain ⟨i, hi, h⟩ := H.col r (c + 1)
      rw [← hcv] at h
      have := single_le_sum (f := fun i : ℕ => vs (r + i - i) c * cov (r + i) (c + 1))
        (fun k _ => mul_nonneg (H.v0 _ _) (c0' _ _)) (mem_range.2 hi)
      refine le_trans ?_ this
      simp only [add_sub_cancel_right]; nlinarith [H.v0 r c]
    have v1 : ∀ r c, ∀ i ∈ range (M + 1), vs (r - (i : ℕ)) c ≤ vc (M + 1) vs r c := fun r c i hi =>
      single_le_sum (f := fun i : ℕ => vs (r - i) c) (fun i _ => H.v0 _ _) hi
    have h1 := S_mono r0 c0 N hC
    rw [S_sum r0 c0 N (range (M + 1)) (fun i r c => vs (r + i - i) c * cov (r + i) (c + 1))] at h1
    have h2 : ∑ i ∈ range (M + 1), S r0 c0 N (fun r c => vs (r + i - i) c * cov (r + i) (c + 1)) ≤
        ∑ i ∈ range (M + 1), (S r0 c0 N (fun r c => vs (r - i) c * cov r (c + 1)) + M * N) :=
      sum_le_sum fun i hi => (S_down r0 c0 N (f := fun r c => vs (r - i) c * cov r (c + 1))
        (fun r c => mul_nonneg (H.v0 _ _) (c0' _ _))
        (fun r c => by
          have a1 := v1 r c i hi; have a2 := H.one r c; have a3 := hh0 r c; have a4 := H.v0 (r - i) c
          nlinarith [c0' r (c + 1), c1' r (c + 1)]) i).trans (by
        have : (i : ℤ) * N ≤ M * N := mul_le_mul_of_nonneg_right (by exact_mod_cast Nat.lt_succ_iff.1 (mem_range.1 hi)) (by positivity)
        linarith)
    rw [sum_add_distrib, sum_const, card_range, nsmul_eq_mul, ← S_sum r0 c0 N (range (M + 1)) (fun i r c => vs (r - i) c * cov r (c + 1))] at h2
    have h3 : S r0 c0 N (fun r c => ∑ i ∈ range (M + 1), vs (r - i) c * cov r (c + 1)) ≤
        S r0 c0 N (fun r c => cov r c * cov r (c + 1) - inn r c) := S_mono r0 c0 N fun r c => by
      rw [← sum_mul]
      change vc (M + 1) vs r c * _ ≤ _
      have a1 := i0 r c; have a2 := i1 r c; have a3 := i2 r c; have a4 := H.h0 r (c - M)
      have a5 := hcv r c; have a6 := hcv r (c + 1); have a7 := hv0 r (c + 1); have a8 := hv0 r c; have a9 := c1' r c; have a10 := c1' r (c + 1)
      have a11 := c0' r (c + 1)
      rcases (show cov r (c + 1) = 0 ∨ cov r (c + 1) = 1 by omega) with h | h <;> rw [h] <;> omega
    push_cast at h2
    linarith

/-- The bound for the sums. -/
theorem Pack.bound (r0 c0 : ℤ) (N : ℕ) : 2 * (N * N : ℤ) ≤
    (M + 2) * S r0 c0 N (fun r c => hc (M + 1) hs r c + vc (M + 1) vs r c) + 2 * (M + 1) ^ 3 * N := by
  obtain ⟨q, h1, h2⟩ := H.rows r0 c0 N
  obtain ⟨q', h3, h4⟩ := H.swap.rows c0 r0 N
  have e1 : S c0 r0 N (fun r c => hc (M + 1) (fun r c => vs c r) r c + vc (M + 1) (fun r c => hs c r) r c) =
      S r0 c0 N (fun r c => hc (M + 1) hs r c + vc (M + 1) vs r c) := by
    rw [← S_swap r0 c0 N]; congr 1; funext r c; unfold hc vc; ring
  have e2 : S c0 r0 N (vc (M + 1) (fun r c => hs c r)) = S r0 c0 N (hc (M + 1) hs) := by rw [← S_swap r0 c0 N]; rfl
  rw [e1, e2, S_swap r0 c0 N vs] at h3
  rw [S_swap r0 c0 N hs] at h4
  have e3 := S_add r0 c0 N (hc (M + 1) hs) (vc (M + 1) vs)
  generalize S r0 c0 N (fun r c => hc (M + 1) hs r c + vc (M + 1) vs r c) = X at *
  have hM : (0 : ℤ) ≤ M := by positivity
  have hN : (0 : ℤ) ≤ N := by positivity
  have h5 := mul_le_mul_of_nonneg_left (show S r0 c0 N (vc (M + 1) vs) + S r0 c0 N hs + (M + 1) * N - q +
    (S r0 c0 N (hc (M + 1) hs) + S r0 c0 N vs + (M + 1) * N - q') ≤ X + 2 * ((M + 1) * N) + 2 * ((M + 1) * (M * N)) by linarith) hM
  have h6 : (0 : ℤ) ≤ (2 * M + 1) * N := by positivity
  nlinarith

end

/-! ### From sets of bars to the indicators -/

section
variable {m : ℕ} {P : Set (Set (ℤ × ℤ))}

open Classical in
theorem cover_eq (hm : 2 ≤ m) (hP : IsPacking m P) (r c : ℤ) :
    hc m (fun r c => if hbar m r c ∈ P then 1 else 0) r c + vc m (fun r c => if vbar m r c ∈ P then 1 else 0) r c =
      if (r, c) ∈ covered P then 1 else 0 := by
  have mh : ∀ i ∈ range m, (r, c) ∈ hbar m r (c - (i : ℕ)) := fun i hi =>
    ⟨rfl, by simp only; omega, by have := mem_range.1 hi; simp only; omega⟩
  have mv : ∀ i ∈ range m, (r, c) ∈ vbar m (r - (i : ℕ)) c := fun i hi =>
    ⟨rfl, by simp only; omega, by have := mem_range.1 hi; simp only; omega⟩
  have uniq : ∀ B ∈ P, ∀ B' ∈ P, (r, c) ∈ B → (r, c) ∈ B' → B = B' := fun B h B' h' z z' => by
    by_contra hne; exact Set.disjoint_left.1 (hP.2 B h B' h' hne) z z'
  unfold hc vc
  by_cases hz : (r, c) ∈ covered P
  · rw [if_pos hz]
    obtain ⟨B, hB, zB⟩ := hz
    obtain ⟨r1, c1, rfl | rfl⟩ := hP.1 B hB
    · obtain ⟨z1, z2, z3⟩ := id zB
      simp only at z1 z2 z3; subst z1
      have hv : ∑ i ∈ range m, (if vbar m (r - (i : ℕ)) c ∈ P then (1 : ℤ) else 0) = 0 := sum_eq_zero fun i hi =>
        if_neg fun h => hbar_ne_vbar hm (uniq _ hB _ h zB (mv i hi))
      rw [hv, add_zero, sum_eq_single_of_mem (c - c1).toNat (mem_range.2 (by omega))
        (fun i hi hne => if_neg fun h => hne (by have := (hbar_inj (by omega) (uniq _ hB _ h zB (mh i hi))).2; omega))]
      rw [if_pos (by rw [Int.toNat_of_nonneg (by omega)]; convert hB using 2; ring)]
    · obtain ⟨z1, z2, z3⟩ := id zB
      simp only at z1 z2 z3; subst z1
      have hv : ∑ i ∈ range m, (if hbar m r (c - (i : ℕ)) ∈ P then (1 : ℤ) else 0) = 0 := sum_eq_zero fun i hi =>
        if_neg fun h => hbar_ne_vbar hm (uniq _ h _ hB (mh i hi) zB)
      rw [hv, zero_add, sum_eq_single_of_mem (r - r1).toNat (mem_range.2 (by omega))
        (fun i hi hne => if_neg fun h => hne (by have := (vbar_inj (by omega) (uniq _ hB _ h zB (mv i hi))).1; omega))]
      rw [if_pos (by rw [Int.toNat_of_nonneg (by omega)]; convert hB using 2; ring)]
  · rw [if_neg hz, sum_eq_zero fun i hi => if_neg fun h => hz ⟨_, h, mh i hi⟩, sum_eq_zero fun i hi => if_neg fun h => hz ⟨_, h, mv i hi⟩]
    rfl

theorem sum_Ico_int (g : ℤ → ℤ) (a : ℤ) (N : ℕ) : ∑ x ∈ Ico a (a + N), g x = ∑ i ∈ range N, g (a + i) := by
  refine sum_nbij' (fun x => (x - a).toNat) (fun i => a + (i : ℕ)) ?_ ?_ ?_ ?_ ?_
  · intro x hx; rw [mem_Ico] at hx; exact mem_range.2 (by omega)
  · intro i hi; have := mem_range.1 hi; exact mem_Ico.2 (by omega)
  · intro x hx; rw [mem_Ico] at hx; omega
  · intro i _; simp
  · intro x hx; rw [mem_Ico] at hx; congr 1; omega

open Classical in
theorem count_eq (r c : ℤ) (N : ℕ) : (count P r c N : ℤ) = S r c N (fun r c => if (r, c) ∈ covered P then 1 else 0) := by
  unfold count S square
  rw [card_filter]; push_cast
  rw [sum_product, sum_Ico_int]
  exact sum_congr rfl fun i _ => sum_Ico_int _ c N

/-- **Corollary 4 of AMR-2026-037** (the bound is due to Goddard): in every maximal packing by bars of `m ≥ 2` cells, every square of
`N × N` cells contains at least `(2N² - 2m³N)/(m+1)` covered cells. So the lower density is at least `2/(m+1)`. -/
theorem lower_bound (hm : 2 ≤ m) (hP : IsPacking m P) (hmax : IsMaximal m P) (r c : ℤ) (N : ℕ) :
    2 * (N : ℤ) ^ 2 - 2 * m ^ 3 * N ≤ (m + 1) * count P r c N := by
  classical
  obtain ⟨M, rfl⟩ : ∃ M, m = M + 1 := ⟨m - 1, by omega⟩
  have hc' := cover_eq hm hP
  have key : Pack (M + 1) (fun r c => if hbar (M + 1) r c ∈ P then 1 else 0) (fun r c => if vbar (M + 1) r c ∈ P then 1 else 0) := by
    refine ⟨fun r c => ?_, fun r c => ?_, fun r c => ?_, fun r c => ?_, fun r c => ?_⟩
    · split_ifs <;> norm_num
    · split_ifs <;> norm_num
    · rw [hc']; split_ifs <;> norm_num
    · obtain ⟨⟨r', c'⟩, ⟨h1, h2, h3⟩, h⟩ := hmax.meets (by omega) ⟨r, c, Or.inl rfl⟩
      simp only at h1 h2 h3; subst h1
      refine ⟨(c' - c).toNat, by omega, ?_⟩
      rw [hc', Int.toNat_of_nonneg (by omega), add_sub_cancel, if_pos h]
    · obtain ⟨⟨r', c'⟩, ⟨h1, h2, h3⟩, h⟩ := hmax.meets (by omega) ⟨r, c, Or.inr rfl⟩
      simp only at h1 h2 h3; subst h1
      refine ⟨(r' - r).toNat, by omega, ?_⟩
      rw [hc', Int.toNat_of_nonneg (by omega), add_sub_cancel, if_pos h]
  have := key.bound r c N
  simp only [hc'] at this
  rw [← count_eq] at this
  push_cast; linarith [sq (N : ℤ)]

end

end Bars037

#print axioms Bars037.lower_bound
