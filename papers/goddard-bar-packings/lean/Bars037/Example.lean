import Bars037.Lower
import Mathlib.Data.Int.CardIntervalMod

/-!
# The packings of density `2m/(m²+1)` (AMR-2026-037, Section 2, Theorem A (a))
-/

namespace Bars037

open Finset

/-- The packing of Section 2. The cell `(r, c)` has the residue `c + mr` modulo `m² + 1`; the first cells of the horizontal bars have
the residue `0`, and the top cells of the vertical bars have the residue `m`. -/
def exP (m : ℕ) : Set (Set (ℤ × ℤ)) :=
  {B | ∃ r c, (B = hbar m r c ∧ (m ^ 2 + 1 : ℤ) ∣ c + m * r) ∨ (B = vbar m r c ∧ (m ^ 2 + 1 : ℤ) ∣ c + m * r - m)}

variable {m : ℕ}

theorem hbar_mem (hm : 2 ≤ m) (r c : ℤ) : hbar m r c ∈ exP m ↔ (m ^ 2 + 1 : ℤ) ∣ c + m * r := by
  constructor
  · rintro ⟨r', c', ⟨h, h'⟩ | ⟨h, -⟩⟩
    · obtain ⟨rfl, rfl⟩ := hbar_inj (by omega) h; exact h'
    · exact absurd h (hbar_ne_vbar hm)
  · exact fun h => ⟨r, c, Or.inl ⟨rfl, h⟩⟩

theorem vbar_mem (hm : 2 ≤ m) (r c : ℤ) : vbar m r c ∈ exP m ↔ (m ^ 2 + 1 : ℤ) ∣ c + m * r - m := by
  constructor
  · rintro ⟨r', c', ⟨h, -⟩ | ⟨h, h'⟩⟩
    · exact absurd h.symm (hbar_ne_vbar hm)
    · obtain ⟨rfl, rfl⟩ := vbar_inj (by omega) h; exact h'
  · exact fun h => ⟨r, c, Or.inr ⟨rfl, h⟩⟩

theorem ex_packing (hm : 2 ≤ m) : IsPacking m (exP m) := by
  have hm' : (2 : ℤ) ≤ m := by exact_mod_cast hm
  have small : ∀ x : ℤ, (m ^ 2 + 1 : ℤ) ∣ x → -(m ^ 2 + 1 : ℤ) < x → x < m ^ 2 + 1 → x = 0 := fun x h h1 h2 =>
    Int.eq_zero_of_abs_lt_dvd h (abs_lt.2 ⟨h1, h2⟩)
  have hv : ∀ {r c r' c' : ℤ} {z : ℤ × ℤ}, (m ^ 2 + 1 : ℤ) ∣ c + m * r → (m ^ 2 + 1 : ℤ) ∣ c' + m * r' - m →
      z ∈ hbar m r c → z ∈ vbar m r' c' → False := by
    rintro r c r' c' ⟨x, y⟩ h h' ⟨a1, a2, a3⟩ ⟨b1, b2, b3⟩
    simp only at *; subst a1; subst b1
    have := small _ ((dvd_sub h h')) (by nlinarith) (by nlinarith)
    nlinarith
  refine ⟨fun B => ?_, ?_⟩
  · rintro ⟨r, c, ⟨h, -⟩ | ⟨h, -⟩⟩
    · exact ⟨r, c, Or.inl h⟩
    · exact ⟨r, c, Or.inr h⟩
  · rintro B ⟨r, c, ⟨rfl, h⟩ | ⟨rfl, h⟩⟩ B' ⟨r', c', ⟨rfl, h'⟩ | ⟨rfl, h'⟩⟩ hne
    · refine Set.disjoint_left.2 fun z z1 z2 => hne ?_
      obtain ⟨a1, a2, a3⟩ := z1; obtain ⟨b1, b2, b3⟩ := z2
      obtain rfl : r = r' := by omega
      have := small _ (dvd_sub h h') (by nlinarith) (by nlinarith)
      obtain rfl : c = c' := by linarith
      rfl
    · exact Set.disjoint_left.2 fun z z1 z2 => hv h h' z1 z2
    · exact Set.disjoint_left.2 fun z z1 z2 => hv h' h z2 z1
    · refine Set.disjoint_left.2 fun z z1 z2 => hne ?_
      obtain ⟨a1, a2, a3⟩ := z1; obtain ⟨b1, b2, b3⟩ := z2
      obtain rfl : c = c' := by omega
      have := small _ (dvd_sub h h') (by nlinarith) (by nlinarith)
      obtain rfl : r = r' := by
        have h3 : (m : ℤ) * (r - r') = 0 := by linarith
        rcases mul_eq_zero.1 h3 with h4 | h4 <;> omega
      rfl

theorem ex_maximal (hm : 2 ≤ m) : IsMaximal m (exP m) := by
  have hm' : (2 : ℤ) ≤ m := by exact_mod_cast hm
  have hq : (0 : ℤ) < m ^ 2 + 1 := by positivity
  -- a multiple of `m` among `m` consecutive integers
  have mult : ∀ x : ℤ, ∃ k : ℤ, x ≤ m * k ∧ m * k < x + m := fun x => by
    refine ⟨(x + m - 1) / m, ?_, ?_⟩
    · have := Int.emod_add_mul_ediv (x + m - 1) m; have := Int.emod_lt_of_pos (x + m - 1) (show (0 : ℤ) < m by omega); linarith
    · have := Int.emod_add_mul_ediv (x + m - 1) m; have := Int.emod_nonneg (x + m - 1) (show (m : ℤ) ≠ 0 by omega); linarith
  rintro B ⟨r, c, rfl | rfl⟩ -
  · obtain ⟨x, t, h0, h1, hx⟩ : ∃ x t : ℤ, 0 ≤ x ∧ x < m ^ 2 + 1 ∧ c + m * r = x + (m ^ 2 + 1) * t :=
      ⟨_, _, Int.emod_nonneg _ hq.ne', Int.emod_lt_of_pos _ hq, (Int.emod_add_mul_ediv (c + m * r) (m ^ 2 + 1)).symm⟩
    rcases lt_or_ge x m with h | h
    · refine ⟨hbar m r (c - x), ⟨r, c - x, Or.inl ⟨rfl, t, by linarith⟩⟩, Set.not_disjoint_iff.2 ⟨(r, c), ⟨rfl, ?_, ?_⟩, rfl, ?_, ?_⟩⟩ <;>
        simp only <;> omega
    · obtain ⟨k, k1, k2⟩ := mult x
      have k3 : 1 ≤ k := by by_contra hk; nlinarith
      have k4 : k ≤ m := by by_contra hk; nlinarith
      refine ⟨vbar m (r - (k - 1)) (c + (m * k - x)), ⟨_, _, Or.inr ⟨rfl, t, by linear_combination hx⟩⟩,
        Set.not_disjoint_iff.2 ⟨(r, c + (m * k - x)), ⟨rfl, ?_, ?_⟩, rfl, ?_, ?_⟩⟩ <;> simp only <;> linarith
  · obtain ⟨x, t, h0, h1, hx⟩ : ∃ x t : ℤ, 0 ≤ x ∧ x < m ^ 2 + 1 ∧ -m * (c + m * r) = x + (m ^ 2 + 1) * t :=
      ⟨_, _, Int.emod_nonneg _ hq.ne', Int.emod_lt_of_pos _ hq, (Int.emod_add_mul_ediv (-m * (c + m * r)) (m ^ 2 + 1)).symm⟩
    rcases (show x = 0 ∨ (1 ≤ x ∧ x ≤ m) ∨ m < x by omega) with h | ⟨h, h'⟩ | h
    · refine ⟨hbar m r c, ⟨_, _, Or.inl ⟨rfl, c + m * r + m * t, ?_⟩⟩,
        Set.not_disjoint_iff.2 ⟨(r, c), ⟨rfl, ?_, ?_⟩, rfl, ?_, ?_⟩⟩
      · subst h; linear_combination (m : ℤ) * hx
      all_goals simp only; omega
    · refine ⟨vbar m (r - (x - 1)) c, ⟨_, _, Or.inr ⟨rfl, c + m * r + m * t, ?_⟩⟩,
        Set.not_disjoint_iff.2 ⟨(r, c), ⟨rfl, ?_, ?_⟩, rfl, ?_, ?_⟩⟩
      · linear_combination (m : ℤ) * hx
      all_goals simp only; omega
    · obtain ⟨k, k1, k2⟩ := mult (x - 1)
      have k3 : 1 ≤ k := by by_contra hk; nlinarith
      have k4 : k ≤ m := by by_contra hk; nlinarith
      refine ⟨hbar m (r + (m * k + 1 - x)) (c - (m - k)), ⟨_, _, Or.inl ⟨rfl, c + m * r + k + m * t, ?_⟩⟩,
        Set.not_disjoint_iff.2 ⟨(r + (m * k + 1 - x), c), ⟨rfl, ?_, ?_⟩, rfl, ?_, ?_⟩⟩
      · linear_combination (m : ℤ) * hx
      all_goals simp only; linarith

theorem ex_inv (hm : 2 ≤ m) {a b : ℤ} (h : (m ^ 2 + 1 : ℤ) ∣ b + m * a) : Inv (exP m) (a, b) := by
  have key : ∀ (a b : ℤ), (m ^ 2 + 1 : ℤ) ∣ b + m * a → ∀ B ∈ exP m, shift (a, b) B ∈ exP m := by
    rintro a b h B ⟨r, c, ⟨rfl, h'⟩ | ⟨rfl, h'⟩⟩
    · rw [shift_hbar, hbar_mem hm]; exact (show c + b + m * (r + a) = c + m * r + (b + m * a) by ring) ▸ dvd_add h' h
    · rw [shift_vbar, vbar_mem hm]; exact (show c + b + m * (r + a) - m = c + m * r - m + (b + m * a) by ring) ▸ dvd_add h' h
  refine fun B => ⟨fun hB => ?_, key a b h B⟩
  have := key (-a) (-b) ((show -b + m * -a = -(b + m * a) by ring) ▸ dvd_neg.2 h) _ hB
  rw [shift_shift] at this
  convert this using 1
  ext z; simp [shift]

theorem ex_periodic (hm : 2 ≤ m) : IsPeriodic (exP m) :=
  ⟨(1, -m), (0, m ^ 2 + 1), (show (1 : ℤ) * (m ^ 2 + 1) - -m * 0 ≠ 0 by rw [mul_zero, sub_zero, one_mul]; positivity), ex_inv hm ⟨0, by ring⟩, ex_inv hm ⟨1, by ring⟩⟩

/-- The multiples of `q` among `N` consecutive integers. -/
theorem mult_card (q : ℤ) (hq : 0 < q) (a : ℤ) (N : ℕ) :
    |q * (∑ j ∈ range N, if q ∣ a + j then (1 : ℤ) else 0) - N| ≤ q := by
  rw [← sum_Ico_int (fun x => if q ∣ x then (1 : ℤ) else 0) a N, sum_boole, Int.Ico_filter_dvd_card _ _ hq]
  have hq' : (0 : ℚ) < q := by exact_mod_cast hq
  have h1 := Int.le_ceil (((a + N : ℤ) : ℚ) / q); have h2 := Int.ceil_lt_add_one (((a + N : ℤ) : ℚ) / q)
  have h3 := Int.le_ceil ((a : ℚ) / q); have h4 := Int.ceil_lt_add_one ((a : ℚ) / q)
  have h5 : ⌈(a : ℚ) / q⌉ ≤ ⌈((a + N : ℤ) : ℚ) / q⌉ := Int.ceil_mono (by gcongr; linarith [(Nat.cast_nonneg N : (0 : ℚ) ≤ N)])
  rw [max_eq_left (by linarith)]
  rw [div_le_iff₀ hq'] at h1 h3
  rw [← sub_lt_iff_lt_add, lt_div_iff₀ hq'] at h2 h4
  push_cast at h1 h2
  have : |((q * (⌈((a + N : ℤ) : ℚ) / q⌉ - ⌈(a : ℚ) / q⌉) - N : ℤ) : ℚ)| ≤ q := by
    push_cast; rw [abs_le]; constructor <;> nlinarith
  exact_mod_cast this

/-- In every square of `N × N` cells the number of covered cells differs from `2m/(m²+1) N²` by at most `2mN`. -/
theorem ex_count (hm : 2 ≤ m) (r c : ℤ) (N : ℕ) :
    |(m ^ 2 + 1 : ℤ) * count (exP m) r c N - 2 * m * (N : ℤ) ^ 2| ≤ 2 * m * (m ^ 2 + 1 : ℤ) * N := by
  classical
  have hq : (0 : ℤ) < m ^ 2 + 1 := by positivity
  rw [count_eq, ← (show S r c N _ = _ from congrArg _ (funext fun r => funext fun c => cover_eq hm (ex_packing hm) r c)), S_add]
  unfold hc vc
  rw [S_sum r c N (range m) (fun i r c => if hbar m r (c - (i : ℕ)) ∈ exP m then (1 : ℤ) else 0),
    S_sum r c N (range m) (fun i r c => if vbar m (r - (i : ℕ)) c ∈ exP m then (1 : ℤ) else 0)]
  simp only [hbar_mem hm, vbar_mem hm]
  have one : ∀ g : ℤ → ℤ, |(m ^ 2 + 1 : ℤ) * S r c N (fun r c => if (m ^ 2 + 1 : ℤ) ∣ g r + c then 1 else 0) - N * N| ≤ N * (m ^ 2 + 1) :=
    fun g => by
    have : (m ^ 2 + 1 : ℤ) * S r c N (fun r c => if (m ^ 2 + 1 : ℤ) ∣ g r + c then 1 else 0) - N * N =
        ∑ i ∈ range N, ((m ^ 2 + 1 : ℤ) * (∑ j ∈ range N, if (m ^ 2 + 1 : ℤ) ∣ (g (r + i) + c) + j then (1 : ℤ) else 0) - N) := by
      rw [sum_sub_distrib, ← mul_sum]; simp [S, add_assoc]
    rw [this]
    refine (abs_sum_le_sum_abs _ _).trans ((sum_le_sum fun i _ => mult_card _ hq _ N).trans ?_)
    simp
  have e1 : ∀ i : ℕ, |(m ^ 2 + 1 : ℤ) * S r c N (fun r c => if (m ^ 2 + 1 : ℤ) ∣ c - i + m * r then 1 else 0) - N * N| ≤ N * (m ^ 2 + 1) :=
    fun i => by convert one (fun r => m * r - i) using 9; ring
  have e2 : ∀ i : ℕ, |(m ^ 2 + 1 : ℤ) * S r c N (fun r c => if (m ^ 2 + 1 : ℤ) ∣ c + m * (r - i) - m then 1 else 0) - N * N| ≤ N * (m ^ 2 + 1) :=
    fun i => by convert one (fun r => m * (r - i) - m) using 9; ring
  have h1 := (abs_sum_le_sum_abs (fun i : ℕ => (m ^ 2 + 1 : ℤ) * S r c N (fun r c => if (m ^ 2 + 1 : ℤ) ∣ c - i + m * r then 1 else 0) - N * N)
    (range m)).trans (sum_le_sum fun i _ => e1 i)
  have h2 := (abs_sum_le_sum_abs (fun i : ℕ => (m ^ 2 + 1 : ℤ) * S r c N (fun r c => if (m ^ 2 + 1 : ℤ) ∣ c + m * (r - i) - m then 1 else 0) - N * N)
    (range m)).trans (sum_le_sum fun i _ => e2 i)
  rw [sum_sub_distrib, ← mul_sum, sum_const, sum_const, card_range, nsmul_eq_mul, nsmul_eq_mul] at h1 h2
  rw [abs_le] at *
  constructor <;> nlinarith

/-- An error of order `N` does not matter for the density. -/
theorem density_of_count {P : Set (Set (ℤ × ℤ))} {q p K : ℤ} (hq : 0 < q)
    (h : ∀ r c N, |q * count P r c N - p * (N : ℤ) ^ 2| ≤ K * N) : HasDensity P (p / q) := fun r c => by
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  rw [tendsto_iff_norm_sub_tendsto_zero]
  have lim : Filter.Tendsto (fun N : ℕ => ((K : ℝ) / q) / N) Filter.atTop (nhds 0) := tendsto_const_div_atTop_nhds_zero_nat _
  refine squeeze_zero' (Filter.Eventually.of_forall fun N => norm_nonneg _) ?_ lim
  filter_upwards [Filter.eventually_gt_atTop 0] with N hN
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have h1 : |(q : ℝ) * count P r c N - p * (N : ℝ) ^ 2| ≤ K * N := by exact_mod_cast h r c N
  have h2 : (count P r c N : ℝ) / (N : ℝ) ^ 2 - p / q = (q * count P r c N - p * (N : ℝ) ^ 2) / (q * (N : ℝ) ^ 2) := by
    field_simp
  rw [h2, Real.norm_eq_abs, abs_div, abs_of_pos (show (0 : ℝ) < q * (N : ℝ) ^ 2 by positivity), div_le_iff₀ (by positivity)]
  refine h1.trans (le_of_eq ?_)
  field_simp

/-- **Theorem A (a) of AMR-2026-037**, for every `m ≥ 2`: there is a periodic maximal packing by bars of `m` cells with density
`2m/(m²+1)`. -/
theorem theoremA_a (hm : 2 ≤ m) : ∃ P, IsPacking m P ∧ IsMaximal m P ∧ IsPeriodic P ∧ HasDensity P (2 * m / (m ^ 2 + 1)) := by
  refine ⟨exP m, ex_packing hm, ex_maximal hm, ex_periodic hm, ?_⟩
  have := density_of_count (P := exP m) (q := m ^ 2 + 1) (p := 2 * m) (K := 2 * m * (m ^ 2 + 1)) (by positivity) (ex_count hm)
  push_cast at this; exact this

/-- Corollary 4 for packings that have a density. -/
theorem density_lower {P : Set (Set (ℤ × ℤ))} (hm : 2 ≤ m) (hP : IsPacking m P) (hmax : IsMaximal m P) {d : ℝ} (hd : HasDensity P d) :
    2 / (m + 1) ≤ d := by
  have lim : Filter.Tendsto (fun N : ℕ => (2 - (2 * m ^ 3 : ℝ) / N) / (m + 1)) Filter.atTop (nhds ((2 - 0) / (m + 1))) :=
    (tendsto_const_nhds.sub (tendsto_const_div_atTop_nhds_zero_nat _)).div_const _
  rw [sub_zero] at lim
  refine le_of_tendsto_of_tendsto lim (hd 0 0) ?_
  filter_upwards [Filter.eventually_gt_atTop 0] with N hN
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have h1 : 2 * (N : ℝ) ^ 2 - 2 * m ^ 3 * N ≤ (m + 1) * count P 0 0 N := by exact_mod_cast lower_bound hm hP hmax 0 0 N
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  have : (2 - (2 * m ^ 3 : ℝ) / N) * (N : ℝ) ^ 2 = 2 * (N : ℝ) ^ 2 - 2 * m ^ 3 * N := by field_simp
  rw [this]; linarith

end Bars037

#print axioms Bars037.theoremA_a
#print axioms Bars037.density_lower
