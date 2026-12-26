import SeveralTrees
import MkBasic

/-!
# The order of `log M_k(m)` (Theorem 2 of AMR-2026-052, last sentence)

For `k = 2p`, `log M_k(m) = Θ(m^p)`; for `k = 2p + 1`, `log M_k(m) = Θ(m^p log m)`
(logarithms to base 2). The upper bounds come from Theorem 3 (`thm3`); the lower bounds come from
the trees of Section 6 (`G_upper`), with explicit constants.
-/

open Finset

namespace OneCat

namespace S052

/-- If `k (h + 1) < m`, the `k` trees on `nV h (k - 1)` leaves of Section 6 show
`nV h (k - 1) < M_k(m)`. -/
lemma lower_mk {k h m : ℕ} (hk : 2 ≤ k) (hh : 1 ≤ h) (hkm : k * (h + 1) < m) :
    nV h (k - 1) < Mk k m := by
  have h2 : 2 ≤ k * (h + 1) := le_trans hk (Nat.le_mul_of_pos_right _ (by omega))
  have hm : 2 ≤ m := by omega
  have hn : 1 ≤ nV h (k - 1) := nV_pos hh _
  apply lt_mk hk hm
  rw [mkprop_iff_mast hn]
  intro hle
  have h1 : mast k (nV h (k - 1)) ≤ Gc (k - 1) (nV h (k - 1)) := mast_le_Gc (by omega) _
  rw [Gc_eq] at h1
  have h3 := G_upper hh (by omega : 1 ≤ k - 1) hn le_rfl
  rw [show k - 1 + 1 = k by omega] at h3
  exact absurd (le_trans hle (le_trans h1 h3)) (not_le.mpr hkm)

/-- The choice `h = ⌊m / (2k)⌋`. -/
lemma pick_h {k m : ℕ} (hk : 2 ≤ k) (hm : 4 * k ≤ m) :
    2 ≤ m / (2 * k) ∧ k * (m / (2 * k) + 1) < m ∧ (m : ℝ) ≤ 4 * (k : ℝ) * ((m / (2 * k) : ℕ) : ℝ) := by
  have hk0 : 0 < 2 * k := by omega
  have a1 : 2 * k * (m / (2 * k)) ≤ m := Nat.mul_div_le m (2 * k)
  have a2 : m < 2 * k * (m / (2 * k) + 1) := Nat.lt_mul_div_succ m hk0
  refine ⟨(Nat.le_div_iff_mul_le hk0).mpr (by omega), ?_, ?_⟩
  · have e1 : 2 * k * (m / (2 * k)) = 2 * (k * (m / (2 * k))) := by ring
    have e2 : k * (m / (2 * k) + 1) = k * (m / (2 * k)) + k := by ring
    omega
  · have a2' : (m : ℝ) < 2 * k * (((m / (2 * k) : ℕ) : ℝ) + 1) := by exact_mod_cast a2
    have hm' : 4 * (k : ℝ) ≤ m := by exact_mod_cast hm
    nlinarith

/-- **Lower bound, even `k = 2p`.** For `m ≥ 8p`, `m^p ≤ (8p)^p log M_{2p}(m)`. -/
theorem lower_even {p m : ℕ} (hp : 1 ≤ p) (hm : 8 * p ≤ m) :
    (m : ℝ) ^ p ≤ (8 * p : ℝ) ^ p * Real.logb 2 (Mk (2 * p) m) := by
  have hk : 2 ≤ 2 * p := by omega
  obtain ⟨h2, hkm, hreal⟩ := pick_h hk (by omega : 4 * (2 * p) ≤ m)
  set h := m / (2 * (2 * p)) with hh
  have hlt := lower_mk hk (by omega : 1 ≤ h) hkm
  rw [show 2 * p - 1 = 2 * (p - 1) + 1 by omega, nV_odd, show p - 1 + 1 = p by omega] at hlt
  have hlog : (h : ℝ) ^ p ≤ Real.logb 2 (Mk (2 * p) m) := by
    have h4 : ((2 ^ (h ^ p) : ℕ) : ℝ) ≤ (Mk (2 * p) m : ℝ) := by exact_mod_cast hlt.le
    have h3 := Real.logb_le_logb_of_le one_lt_two (by positivity) h4
    rw [Nat.cast_pow, Nat.cast_ofNat, Real.logb_pow, Real.logb_self_eq_one one_lt_two,
      mul_one] at h3
    push_cast at h3
    exact h3
  push_cast at hreal
  calc (m : ℝ) ^ p ≤ (8 * p * (h : ℝ)) ^ p :=
        pow_le_pow_left₀ (by positivity) (by linarith) p
    _ = (8 * p : ℝ) ^ p * (h : ℝ) ^ p := by rw [mul_pow]
    _ ≤ (8 * p : ℝ) ^ p * Real.logb 2 (Mk (2 * p) m) :=
        mul_le_mul_of_nonneg_left hlog (by positivity)

/-- **Lower bound, odd `k = 2p + 1`.** For `m ≥ (8p + 4)^2`,
`m^p log m ≤ 2 (8p + 4)^p log M_{2p+1}(m)`. -/
theorem lower_odd {p m : ℕ} (hp : 1 ≤ p) (hm : (8 * p + 4) ^ 2 ≤ m) :
    (m : ℝ) ^ p * Real.logb 2 m ≤ 2 * (8 * p + 4 : ℝ) ^ p * Real.logb 2 (Mk (2 * p + 1) m) := by
  have hk : 2 ≤ 2 * p + 1 := by omega
  have hsq : 8 * p + 4 ≤ (8 * p + 4) ^ 2 := Nat.le_self_pow (by norm_num) _
  obtain ⟨h2, hkm, hreal⟩ := pick_h hk (by omega : 4 * (2 * p + 1) ≤ m)
  set h := m / (2 * (2 * p + 1)) with hh
  have hlt := lower_mk hk (by omega : 1 ≤ h) hkm
  rw [show 2 * p + 1 - 1 = 2 * p by omega, nV_even] at hlt
  have hh2 : (2 : ℝ) ≤ h := by exact_mod_cast h2
  have hlog : (h : ℝ) ^ p * Real.logb 2 h ≤ Real.logb 2 (Mk (2 * p + 1) m) := by
    have h4 : ((h ^ (h ^ p) : ℕ) : ℝ) ≤ (Mk (2 * p + 1) m : ℝ) := by exact_mod_cast hlt.le
    have h5 : (0 : ℝ) < ((h ^ (h ^ p) : ℕ) : ℝ) := by
      have : 0 < h ^ (h ^ p) := pow_pos (by omega) _
      exact_mod_cast this
    have h3 := Real.logb_le_logb_of_le one_lt_two h5 h4
    rw [Nat.cast_pow, Real.logb_pow] at h3
    push_cast at h3
    exact h3
  push_cast at hreal
  have hm1 : (1 : ℝ) ≤ m := by exact_mod_cast (by omega : 1 ≤ m)
  have hm2 : (0 : ℝ) < m := by linarith
  have hA : (0 : ℝ) < 8 * p + 4 := by positivity
  -- `log m ≤ 2 log h`
  have hlh : Real.logb 2 m ≤ 2 * Real.logb 2 h := by
    have e1 : (m : ℝ) ≤ (8 * p + 4) * h := by linarith
    have l1 := Real.logb_le_logb_of_le one_lt_two hm2 e1
    rw [Real.logb_mul hA.ne' (by linarith : (0 : ℝ) < h).ne'] at l1
    have e2 : ((8 * p + 4 : ℝ)) ^ 2 ≤ m := by exact_mod_cast hm
    have l2 := Real.logb_le_logb_of_le one_lt_two (by positivity) e2
    rw [Real.logb_pow] at l2
    push_cast at l2
    linarith
  have hlm0 : 0 ≤ Real.logb 2 (m : ℝ) := Real.logb_nonneg one_lt_two (by linarith)
  have hlh0 : 0 ≤ Real.logb 2 (h : ℝ) := Real.logb_nonneg one_lt_two (by linarith)
  calc (m : ℝ) ^ p * Real.logb 2 m ≤ ((8 * p + 4) * (h : ℝ)) ^ p * (2 * Real.logb 2 h) :=
        mul_le_mul (pow_le_pow_left₀ (by positivity) (by linarith) p) hlh hlm0 (by positivity)
    _ = 2 * (8 * p + 4 : ℝ) ^ p * ((h : ℝ) ^ p * Real.logb 2 h) := by rw [mul_pow]; ring
    _ ≤ 2 * (8 * p + 4 : ℝ) ^ p * Real.logb 2 (Mk (2 * p + 1) m) :=
        mul_le_mul_of_nonneg_left hlog (by positivity)

/-- **Upper bound, even `k = 2p`.** `log M_{2p}(m) ≤ C m^p` for all `m ≥ 2`. -/
theorem upper_even (p : ℕ) (hp : 1 ≤ p) :
    ∃ C : ℝ, 0 < C ∧ ∀ m : ℕ, 2 ≤ m → Real.logb 2 (Mk (2 * p) m) ≤ C * (m : ℝ) ^ p := by
  obtain ⟨D, hD, hB⟩ := B7_even p hp
  have h2 : (0 : ℝ) ≤ 2 ^ (2 * p - 1) := by positivity
  refine ⟨1 + 2 ^ (2 * p - 1) * D, by nlinarith, fun m hm => ?_⟩
  have h := thm3 (2 * p) m (by omega) hm
  have hb := mul_le_mul_of_nonneg_left (hB m hm) h2
  have h1 : (1 : ℝ) ≤ (m : ℝ) ^ p := one_le_pow₀ (by exact_mod_cast (by omega : 1 ≤ m))
  have h3 : (0 : ℝ) ≤ 2 ^ (2 * p - 1) * D := by nlinarith
  nlinarith

/-- **Upper bound, odd `k = 2p + 1`.** `log M_{2p+1}(m) ≤ C m^p log m` for all `m ≥ 2`. -/
theorem upper_odd (p : ℕ) (hp : 1 ≤ p) :
    ∃ C : ℝ, 0 < C ∧ ∀ m : ℕ, 2 ≤ m →
      Real.logb 2 (Mk (2 * p + 1) m) ≤ C * ((m : ℝ) ^ p * Real.logb 2 m) := by
  obtain ⟨D, hD, hB⟩ := B7_odd p hp
  have h2 : (0 : ℝ) ≤ 2 ^ (2 * p) := by positivity
  refine ⟨1 + 2 ^ (2 * p) * D, by nlinarith, fun m hm => ?_⟩
  have h := thm3 (2 * p + 1) m (by omega) hm
  rw [show 2 * p + 1 - 1 = 2 * p by omega] at h
  have hb := mul_le_mul_of_nonneg_left (hB m hm) h2
  have hm2 : (2 : ℝ) ≤ m := by exact_mod_cast hm
  have h1 : (1 : ℝ) ≤ (m : ℝ) ^ p := one_le_pow₀ (by linarith)
  have hlm : 1 ≤ Real.logb 2 (m : ℝ) := by
    rw [Real.le_logb_iff_rpow_le one_lt_two (by linarith), Real.rpow_one]; exact hm2
  have h4 : (1 : ℝ) ≤ (m : ℝ) ^ p * Real.logb 2 m := one_le_mul_of_one_le_of_one_le h1 hlm
  have h3 : (0 : ℝ) ≤ 2 ^ (2 * p) * D := by nlinarith
  have e : (2 : ℝ) ^ (2 * p) * (D * (m : ℝ) ^ p * Real.logb 2 m) =
      2 ^ (2 * p) * D * ((m : ℝ) ^ p * Real.logb 2 m) := by ring
  rw [e] at hb
  nlinarith

/-- **Theorem 2, last sentence, even `k = 2p`.** `log M_{2p}(m) = Θ(m^p)`: with
`c = (8p)^{-p}`, `c m^p ≤ log M_{2p}(m) ≤ C m^p` for all `m ≥ 8p`. -/
theorem thm2_order_even (p : ℕ) (hp : 1 ≤ p) :
    ∃ c : ℝ, 0 < c ∧ ∃ C : ℝ, 0 < C ∧ ∃ m0 : ℕ, ∀ m : ℕ, m0 ≤ m →
      c * (m : ℝ) ^ p ≤ Real.logb 2 (Mk (2 * p) m) ∧
      Real.logb 2 (Mk (2 * p) m) ≤ C * (m : ℝ) ^ p := by
  obtain ⟨C, hC, hup⟩ := upper_even p hp
  have hp1 : (1 : ℝ) ≤ p := by exact_mod_cast hp
  have hA : (0 : ℝ) < (8 * p : ℝ) ^ p := pow_pos (by linarith) _
  refine ⟨((8 * p : ℝ) ^ p)⁻¹, inv_pos.mpr hA, C, hC, 8 * p, fun m hm => ⟨?_, hup m (by omega)⟩⟩
  rw [inv_mul_le_iff₀ hA]
  exact lower_even hp hm

/-- **Theorem 2, last sentence, odd `k = 2p + 1`.** `log M_{2p+1}(m) = Θ(m^p log m)`: with
`c = (2 (8p + 4)^p)^{-1}`, `c m^p log m ≤ log M_{2p+1}(m) ≤ C m^p log m` for all `m ≥ (8p + 4)^2`. -/
theorem thm2_order_odd (p : ℕ) (hp : 1 ≤ p) :
    ∃ c : ℝ, 0 < c ∧ ∃ C : ℝ, 0 < C ∧ ∃ m0 : ℕ, ∀ m : ℕ, m0 ≤ m →
      c * ((m : ℝ) ^ p * Real.logb 2 m) ≤ Real.logb 2 (Mk (2 * p + 1) m) ∧
      Real.logb 2 (Mk (2 * p + 1) m) ≤ C * ((m : ℝ) ^ p * Real.logb 2 m) := by
  obtain ⟨C, hC, hup⟩ := upper_odd p hp
  have hA : (0 : ℝ) < 2 * (8 * p + 4 : ℝ) ^ p := by positivity
  have hsq : 8 * p + 4 ≤ (8 * p + 4) ^ 2 := Nat.le_self_pow (by norm_num) _
  refine ⟨(2 * (8 * p + 4 : ℝ) ^ p)⁻¹, inv_pos.mpr hA, C, hC, (8 * p + 4) ^ 2,
    fun m hm => ⟨?_, hup m (by omega)⟩⟩
  rw [inv_mul_le_iff₀ hA]
  exact lower_odd hp hm

end S052

end OneCat

#print axioms OneCat.S052.lower_even
#print axioms OneCat.S052.lower_odd
#print axioms OneCat.S052.thm2_order_even
#print axioms OneCat.S052.thm2_order_odd
