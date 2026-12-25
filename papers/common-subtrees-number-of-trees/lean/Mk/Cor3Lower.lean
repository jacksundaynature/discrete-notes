import Theorem1Mk

/-!
# Lower bounds for `log log M_k(m)` (AMR-2026-053, Corollary 3(b), lower half)
-/

open Finset

namespace OneCat

namespace S052

open BT

/-- `|V_r(h)| ≥ 2 ^ (h ^ ⌈r/2⌉)` for `h ≥ 2`. -/
lemma nV_ge {h : ℕ} (hh : 2 ≤ h) (r : ℕ) : 2 ^ (h ^ ((r + 1) / 2)) ≤ nV h r := by
  obtain ⟨p, rfl | rfl⟩ := Nat.even_or_odd' r
  · rw [nV_even, show (2 * p + 1) / 2 = p by omega]
    exact Nat.pow_le_pow_left hh _
  · rw [nV_odd, show (2 * p + 1 + 1) / 2 = p + 1 by omega]

/-- **The lower bound from `V_(k-1)(h)`.** If `k (h + 1) < m`, then `|V_(k-1)(h)| < M_k(m)`. -/
theorem lt_mk_V {k m h : ℕ} (hk : 2 ≤ k) (hm : 2 ≤ m) (hh : 1 ≤ h) (hkm : k * (h + 1) < m) :
    nV h (k - 1) < Mk k m := by
  by_contra hlt
  have hle := not_lt.mp hlt
  have hn := nV_pos hh (k - 1)
  have h1 := (mk_le_iff_mast hk hm hn).mp hle
  have h2 := mast_le_Gc (by omega : 1 ≤ k) (nV h (k - 1))
  rw [Gc_eq] at h2
  have h3 := G_upper hh (by omega : 1 ≤ k - 1) hn le_rfl
  rw [show k - 1 + 1 = k by omega] at h3
  omega

lemma le_logb_of_pow_le {E n : ℕ} (h : 2 ^ E ≤ n) : (E : ℝ) ≤ Real.logb 2 n := by
  have hn : (0 : ℝ) < n := by exact_mod_cast lt_of_lt_of_le (Nat.two_pow_pos E) h
  rw [Real.le_logb_iff_rpow_le one_lt_two hn, Real.rpow_natCast]
  exact_mod_cast h

/-- **`log log M_k(m) ≥ k - 1`** for `k ≥ 2` and `m ≥ 5` (from Theorem 1). -/
theorem loglog_ge_k {k m : ℕ} (hk : 2 ≤ k) (hm : 5 ≤ m) :
    (k : ℝ) - 1 ≤ Real.logb 2 (Real.logb 2 (Mk k m)) := by
  have hM := thm1_Mk hk (by omega : 4 ≤ m)
  have h2 : 2 ^ (2 ^ (k - 1)) ≤ Mk k m :=
    le_trans (Nat.pow_le_pow_left (by omega : 2 ≤ m - 3) _) hM.le
  have hL := le_logb_of_pow_le h2
  have hpos : (0 : ℝ) < ((2 ^ (k - 1) : ℕ) : ℝ) := by positivity
  have hLL := Real.logb_le_logb_of_le one_lt_two hpos hL
  have e1 : Real.logb 2 ((2 ^ (k - 1) : ℕ) : ℝ) = ((k - 1 : ℕ) : ℝ) := by
    rw [Nat.cast_pow, Nat.cast_ofNat, Real.logb_pow, Real.logb_self_eq_one one_lt_two, mul_one]
  have hk1 : ((k - 1 : ℕ) : ℝ) = k - 1 := by rw [Nat.cast_sub (by omega)]; simp
  rw [e1, hk1] at hLL
  exact hLL

/-- **Corollary 3(b) of AMR-2026-053, lower bound**, with the constant `1/8`: for `k ≥ 2` and
`m ≥ 5`, `(1/8) k log(2 + m/k) ≤ log log M_k(m)` (logarithms to base 2). -/
theorem cor3b_lower {k m : ℕ} (hk : 2 ≤ k) (hm : 5 ≤ m) :
    1 / 8 * (k : ℝ) * Real.logb 2 (2 + (m : ℝ) / k) ≤ Real.logb 2 (Real.logb 2 (Mk k m)) := by
  have hk0 : (0 : ℝ) < k := by exact_mod_cast (by omega : 0 < k)
  have hk2r : (2 : ℝ) ≤ k := by exact_mod_cast hk
  have hx0 : (0 : ℝ) ≤ (m : ℝ) / k := by positivity
  have hlx : 0 ≤ Real.logb 2 (2 + (m : ℝ) / k) :=
    Real.logb_nonneg one_lt_two (by linarith)
  rcases Nat.lt_or_ge m (12 * k) with hsmall | hbig
  · -- `m < 12 k`: Theorem 1 suffices
    have hA := loglog_ge_k hk hm
    have hx : (m : ℝ) / k < 12 := by
      rw [div_lt_iff₀ hk0]; exact_mod_cast hsmall
    have hl4 : Real.logb 2 (2 + (m : ℝ) / k) ≤ 4 := by
      rw [Real.logb_le_iff_le_rpow one_lt_two (by positivity),
        show (4 : ℝ) = ((4 : ℕ) : ℝ) by norm_num, Real.rpow_natCast]
      norm_num
      linarith
    nlinarith
  · -- `m ≥ 12 k`: the tuple `V_(k-1)(h)` with `h = ⌊(m-1)/k⌋ - 1`
    obtain ⟨m', hm'⟩ : ∃ m', m = m' + 1 := ⟨m - 1, by omega⟩
    have hkpos : 0 < k := by omega
    have hq1 : m' / k * k ≤ m' := Nat.div_mul_le_self m' k
    have hq2 : m' < k * (m' / k + 1) := Nat.lt_mul_div_succ m' hkpos
    generalize m' / k = q at hq1 hq2
    have hq11 : 11 ≤ q := by
      by_contra hlt
      have : q ≤ 10 := by omega
      have : k * (q + 1) ≤ k * 11 := Nat.mul_le_mul_left k (by omega)
      omega
    obtain ⟨h, rfl⟩ : ∃ h, q = h + 1 := ⟨q - 1, by omega⟩
    have hkh : k * (h + 1) < m := by
      have : k * (h + 1) = (h + 1) * k := Nat.mul_comm _ _
      omega
    have h3 : 3 * m ≤ 4 * (k * h) := by
      have e : k * (h + 1 + 1) = k * h + 2 * k := by ring
      omega
    have hV := lt_mk_V hk (by omega) (by omega : 1 ≤ h) hkh
    have hnV := nV_ge (by omega : 2 ≤ h) (k - 1)
    rw [show (k - 1 + 1) / 2 = k / 2 by omega] at hnV
    have hL := le_logb_of_pow_le (le_trans hnV hV.le)
    have hpos : (0 : ℝ) < ((h ^ (k / 2) : ℕ) : ℝ) := by
      have : 0 < h ^ (k / 2) := pow_pos (by omega) _
      exact_mod_cast this
    have hLL := Real.logb_le_logb_of_le one_lt_two hpos hL
    rw [Nat.cast_pow, Real.logb_pow] at hLL
    set x : ℝ := (m : ℝ) / k with hxdef
    have hxk : x * k = m := div_mul_cancel₀ _ (ne_of_gt hk0)
    have hx12 : (12 : ℝ) ≤ x := by
      rw [hxdef, le_div_iff₀ hk0]; exact_mod_cast hbig
    have h3r : (3 : ℝ) * m ≤ 4 * (k * h) := by exact_mod_cast h3
    have hhx : 3 / 4 * x ≤ h := by nlinarith
    have hlogh := Real.logb_le_logb_of_le one_lt_two (by positivity) hhx
    have hsq : 2 + x ≤ (3 / 4 * x) ^ 2 := by nlinarith
    have hhalf := Real.logb_le_logb_of_le one_lt_two (by positivity) hsq
    rw [Real.logb_pow] at hhalf
    push_cast at hhalf
    have hK : (k : ℝ) ≤ 3 * ((k / 2 : ℕ) : ℝ) := by exact_mod_cast (by omega : k ≤ 3 * (k / 2))
    have hK0 : (0 : ℝ) ≤ ((k / 2 : ℕ) : ℝ) := Nat.cast_nonneg _
    have hkl : 0 ≤ (k : ℝ) * Real.logb 2 (2 + x) := mul_nonneg hk0.le hlx
    calc 1 / 8 * (k : ℝ) * Real.logb 2 (2 + x)
        ≤ (k : ℝ) / 3 / 2 * Real.logb 2 (2 + x) := by nlinarith
      _ ≤ ((k / 2 : ℕ) : ℝ) / 2 * Real.logb 2 (2 + x) := by nlinarith
      _ ≤ ((k / 2 : ℕ) : ℝ) * Real.logb 2 (h : ℝ) := by nlinarith
      _ ≤ Real.logb 2 (Real.logb 2 (Mk k m)) := hLL

end S052

end OneCat

#print axioms OneCat.S052.lt_mk_V
#print axioms OneCat.S052.loglog_ge_k
#print axioms OneCat.S052.cor3b_lower
