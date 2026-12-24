import Subtr035.Theorem2Of041

set_option Elab.async false
set_option maxHeartbeats 4000000

/-!
# Parts of Lemmas 5 and 6 of AMR-2026-041: the last place where the output differs from the shifted input

AMR-2026-041 is `papers/subtraction-games-a-ka-c-preperiod/paper.md` in the repository `discrete-notes`; `k = 2m`,
`K = 2m + 1`, and `γ = m - i - u` for the state `S_{i,u}`. These are the parts that the proof of Theorem 1 needs, and not the
lemmas as they are stated there. `z` is the distance from the input anchor minus `δ` (`δ = 1` for class S, `δ = k` for class O). The
cases `γ ≥ 2` of part (1) are not treated; the proof does not need them. Part (3) is written with the
output state and its own anchor: `O_1` or `S_{m,0}`. In this form it also covers turn 0, that is Lemma 6.
-/

namespace Subtr041

open Subtr035

/-- Two states agree at the places `(R, x)` and `(R', x')`. -/
theorem val_cmp {m w v R x R' x' : ℤ} {X Y : St} (hm : 0 ≤ m) (h : w = (2 * m + 1) * R + x) (h0 : 0 ≤ x) (h1 : x ≤ 2 * m)
    (h' : v = (2 * m + 1) * R' + x') (h0' : 0 ≤ x') (h1' : x' ≤ 2 * m) :
    (val m X w = val m Y v ↔ cell m X (R + 1) x = cell m Y (R' + 1) x') := by
  rw [val_at R x hm h h0 h1, val_at R' x' hm h' h0' h1']

/-- Resolve the rows of `cell`, then all row values, and finish with `omega`. -/
macro "cells'" : tactic => `(tactic| (
  simp only [cell]
  repeat' (split <;> try (exfalso; omega))
  all_goals (repeat' (row1 <;> try (exfalso; omega)))
  all_goals omega))

/-- (1), `γ = 0`, sign `-1`: equal after the anchor. -/
theorem s0_eq {m i z : ℤ} (hm : 2 ≤ m) (h1 : 1 ≤ i) (h2 : i ≤ m) (hz : 1 ≤ z) :
    val m (next m (-1) (.S i (m - i))) (z + 1 - 2 * m) = val m (.S i (m - i)) z := by
  obtain ⟨R, x, h, x0, x1⟩ := coords (show 0 ≤ m by omega) z
  have hR : 0 ≤ R := row_nonneg (by omega) x1 (by rw [← h]; omega)
  have hx : R = 0 → 1 ≤ x := fun hR => by rw [hR] at h; omega
  simp only [next, show (-1 : ℤ) ≠ 1 by decide, if_false]
  rw [show min (m - i) (m - i - 1) = m - i - 1 by omega]
  rcases (show x ≤ 2 * m - 2 ∨ x = 2 * m - 1 ∨ x = 2 * m by omega) with q | rfl | rfl
  · rw [val_cmp (R := R - 1) (x := x + 2) (by omega) (by rw [h]; ring) (by omega) (by omega) h x0 x1]
    split_ifs with hi
    · subst hi; cells'
    · cells'
  · rw [val_cmp (R := R) (x := 0) (by omega) (by rw [h]; ring) (by omega) (by omega) h x0 x1]
    split_ifs with hi
    · subst hi; cells'
    · cells'
  · rw [val_cmp (R := R) (x := 1) (by omega) (by rw [h]; ring) (by omega) (by omega) h x0 x1]
    split_ifs with hi
    · subst hi; cells'
    · cells'

/-- (1), `γ = 0`, sign `-1`: different at the place 1 after the anchor. -/
theorem s0_ne {m : ℤ} {X : St} (hm : 2 ≤ m) (hX : X.Valid m) (Y : St) : val m Y (0 + 1 - 2 * m) ≠ val m X 0 := by
  rw [val_anchor hm hX, val_neg (by omega) (by omega), typ_at (-1) 2 (by omega) (by ring) (by omega) (by omega) le_rfl (by omega)]
  unfold T; split_ifs <;> omega

/-- (2), sign `1`: equal from the place `k + 2` on. -/
theorem o_eq {m i z : ℤ} (hm : 2 ≤ m) (h1 : 1 ≤ i) (h2 : i ≤ m - 1) (hz : 2 ≤ z) :
    val m (next m 1 (.O i)) (z - 2) = val m (.O i) z := by
  obtain ⟨R, x, h, x0, x1⟩ := coords (show 0 ≤ m by omega) z
  have hR : 0 ≤ R := row_nonneg (by omega) x1 (by rw [← h]; omega)
  have hx : R = 0 → 2 ≤ x := fun hR => by rw [hR] at h; omega
  simp only [next, if_true]
  rcases (show 2 ≤ x ∨ x = 0 ∨ x = 1 by omega) with q | rfl | rfl
  · rw [val_cmp (R := R) (x := x - 2) (by omega) (by rw [h]; ring) (by omega) (by omega) h x0 x1]
    split_ifs with hi
    · subst hi; cells'
    · cells'
  · rw [val_cmp (R := R - 1) (x := 2 * m - 1) (by omega) (by rw [h]; ring) (by omega) (by omega) h x0 x1]
    split_ifs with hi
    · subst hi; cells'
    · cells'
  · rw [val_cmp (R := R - 1) (x := 2 * m) (by omega) (by rw [h]; ring) (by omega) (by omega) h x0 x1]
    split_ifs with hi
    · subst hi; cells'
    · cells'

/-- (2), sign `1`: different at the place `k + 1`. -/
theorem o_ne {m i : ℤ} (hm : 2 ≤ m) (h1 : 1 ≤ i) (Y : St) : val m Y (1 - 2) ≠ val m (.O i) 1 := by
  rw [val_neg (by omega) (by omega), typ_at (-1) (2 * m) (by omega) (by ring) (by omega) (by omega) le_rfl (by omega),
    val_at 0 1 (by omega) (by ring) (by omega) (by omega)]
  simp only [cell, rO, T]; split_ifs <;> omega

/-- (1), `γ = 1`, sign `1`: equal after the place `uK + 2i`, `u = m - 1 - i`. For `m = 2` this place is `K + 1`. -/
theorem s1p_eq {m i z : ℤ} (hm : 2 ≤ m) (h1 : 1 ≤ i) (h2 : i ≤ m - 1)
    (hz : (if m = 2 then 2 * m + 2 else (2 * m + 1) * (m - 1 - i) + 2 * i) < z) :
    val m (.S i (m - i)) z = val m (.S i (m - 1 - i)) z := by
  obtain ⟨R, x, h, x0, x1⟩ := coords (show 0 ≤ m by omega) z
  rw [val_cmp (by omega) h x0 x1 h x0 x1]
  by_cases h22 : m = 2
  · subst h22; obtain rfl : i = 1 := by omega
    rw [if_pos rfl] at hz
    have : 1 ≤ R := by omega
    have hx : R = 1 → 2 ≤ x := fun hR => by rw [hR] at h; omega
    cells'
  · rw [if_neg h22] at hz
    have hR : m - 1 - i ≤ R := row_nonneg (by omega) x1 (by rw [← h]; omega)
    have hx : R = m - 1 - i → 2 * i < x := fun hR => by rw [hR] at h; omega
    cells'

/-- (1), `γ = 1`, sign `1`: different at that place. -/
theorem s1p_ne {m i z : ℤ} (hm : 2 ≤ m) (h1 : 1 ≤ i) (h2 : i ≤ m - 1)
    (hz : z = if m = 2 then 2 * m + 2 else (2 * m + 1) * (m - 1 - i) + 2 * i) :
    val m (.S i (m - i)) z ≠ val m (.S i (m - 1 - i)) z := by
  by_cases h22 : m = 2
  · subst h22; obtain rfl : i = 1 := by omega
    rw [if_pos rfl] at hz; subst hz
    decide +kernel
  · rw [if_neg h22] at hz
    rw [Ne, val_cmp (by omega) hz (by omega) (by omega) hz (by omega) (by omega)]
    cells'

/-- (1), `γ = 1`, sign `-1`: equal after the same place. -/
theorem s1m_eq {m i z : ℤ} (hm : 2 ≤ m) (h1 : 1 ≤ i) (h2 : i ≤ m - 1)
    (hz : (if m = 2 then 2 * m + 2 else (2 * m + 1) * (m - 1 - i) + 2 * i) < z) :
    val m (.S (i + 1) (m - 1 - i)) (z + 1 - 2 * m) = val m (.S i (m - 1 - i)) z := by
  obtain ⟨R, x, h, x0, x1⟩ := coords (show 0 ≤ m by omega) z
  have key : (m = 2 ∧ i = 1 ∧ 1 ≤ R ∧ (R = 1 → 2 ≤ x)) ∨ (m ≠ 2 ∧ m - 1 - i ≤ R ∧ (R = m - 1 - i → 2 * i < x)) := by
    by_cases h22 : m = 2
    · left; subst h22; rw [if_pos rfl] at hz
      exact ⟨rfl, by omega, by omega, fun hR => by rw [hR] at h; omega⟩
    · right; rw [if_neg h22] at hz
      exact ⟨h22, row_nonneg (by omega) x1 (by rw [← h]; omega), fun hR => by rw [hR] at h; omega⟩
  rcases (show x ≤ 2 * m - 2 ∨ x = 2 * m - 1 ∨ x = 2 * m by omega) with q | rfl | rfl
  · rw [val_cmp (R := R - 1) (x := x + 2) (by omega) (by rw [h]; ring) (by omega) (by omega) h x0 x1]
    rcases key with ⟨rfl, rfl, k1, k2⟩ | ⟨k0, k1, k2⟩ <;> cells'
  · rw [val_cmp (R := R) (x := 0) (by omega) (by rw [h]; ring) (by omega) (by omega) h x0 x1]
    rcases key with ⟨rfl, rfl, k1, k2⟩ | ⟨k0, k1, k2⟩ <;> cells'
  · rw [val_cmp (R := R) (x := 1) (by omega) (by rw [h]; ring) (by omega) (by omega) h x0 x1]
    rcases key with ⟨rfl, rfl, k1, k2⟩ | ⟨k0, k1, k2⟩ <;> cells'

/-- (1), `γ = 1`, sign `-1`: different at that place. -/
theorem s1m_ne {m i z : ℤ} (hm : 2 ≤ m) (h1 : 1 ≤ i) (h2 : i ≤ m - 1)
    (hz : z = if m = 2 then 2 * m + 2 else (2 * m + 1) * (m - 1 - i) + 2 * i) :
    val m (.S (i + 1) (m - 1 - i)) (z + 1 - 2 * m) ≠ val m (.S i (m - 1 - i)) z := by
  by_cases h22 : m = 2
  · subst h22; obtain rfl : i = 1 := by omega
    rw [if_pos rfl] at hz; subst hz
    decide +kernel
  · rw [if_neg h22] at hz
    rw [Ne, val_cmp (R := m - 1 - i - 1) (x := 2 * i + 2) (by omega) (by rw [hz]; ring) (by omega) (by omega) hz (by omega) (by omega)]
    cells'

/-- (3), the output `O_1`: rows are equal after the place `K + 1`, and differ there. -/
theorem n_O_eq {m z : ℤ} (hm : 2 ≤ m) (hz : 2 * m + 2 < z) : val m (.O 1) z = val m (.O 1) (z - (2 * m + 1)) := by
  obtain ⟨R, x, h, x0, x1⟩ := coords (show 0 ≤ m by omega) z
  have hR : 1 ≤ R := row_nonneg (by omega) x1 (by rw [← h]; omega)
  have hx : R = 1 → 2 ≤ x := fun hR => by rw [hR] at h; omega
  rw [val_cmp (by omega) h x0 x1 (R' := R - 1) (by rw [h]; ring) x0 x1]
  cells'

theorem n_O_ne {m : ℤ} (hm : 2 ≤ m) : val m (.O 1) (2 * m + 2) ≠ val m (.O 1) (2 * m + 2 - (2 * m + 1)) := by
  rw [Ne, val_cmp (R := 1) (x := 1) (R' := 0) (x' := 1) (by omega) (by ring) (by omega) (by omega) (by ring) (by omega) (by omega)]
  cells'

/-- (3), the output `S_{m,0}`: rows are equal after the place `K`, and differ there. -/
theorem n_S_eq {m z : ℤ} (hm : 2 ≤ m) (hz : 2 * m + 1 < z) : val m (.S m 0) z = val m (.S m 0) (z - (2 * m + 1)) := by
  obtain ⟨R, x, h, x0, x1⟩ := coords (show 0 ≤ m by omega) z
  have hR : 1 ≤ R := row_nonneg (by omega) x1 (by rw [← h]; omega)
  have hx : R = 1 → 1 ≤ x := fun hR => by rw [hR] at h; omega
  rw [val_cmp (by omega) h x0 x1 (R' := R - 1) (by rw [h]; ring) x0 x1]
  cells'

theorem n_S_ne {m : ℤ} (hm : 2 ≤ m) : val m (.S m 0) (2 * m + 1) ≠ val m (.S m 0) (2 * m + 1 - (2 * m + 1)) := by
  rw [Ne, val_cmp (R := 1) (x := 0) (R' := 0) (x' := 0) (by omega) (by ring) (by omega) (by omega) (by ring) (by omega) (by omega)]
  cells'

/-! ### Turn 0 -/

/-- `S_{m,0}` after turn 0: the row 0 and the later rows are those of the input moved by 1. -/
theorem start_S {m v : ℤ} (hm : 2 ≤ m) (hv : 0 ≤ v) : val m (.S m 0) (v + 2 * m) = typ m (2 * m) v := by
  obtain ⟨R, x, h, x0, x1⟩ := coords (show 0 ≤ m by omega) v
  have hR : 0 ≤ R := row_nonneg (by omega) x1 (by rw [← h]; omega)
  rw [typ_at R x (by omega) h x0 x1 (by omega) le_rfl]
  rcases (show x = 0 ∨ 1 ≤ x by omega) with rfl | q
  · rw [val_at R (2 * m) (by omega) (by rw [h]; ring) (by omega) le_rfl]; cells'
  · rw [val_at (R + 1) (x - 1) (by omega) (by rw [h]; ring) (by omega) (by omega)]; cells'

/-- `O_i` after turn 0: the last letter of row 0 and the later rows are those of the input moved by `k`. -/
theorem start_O {m i v : ℤ} (hm : 2 ≤ m) (h1 : 1 ≤ i) (h2 : i ≤ m - 1) (hv : 0 ≤ v) :
    val m (.O i) (v + 2 * i + 1) = typ m (2 * m) v := by
  obtain ⟨R, x, h, x0, x1⟩ := coords (show 0 ≤ m by omega) v
  have hR : 0 ≤ R := row_nonneg (by omega) x1 (by rw [← h]; omega)
  rw [typ_at R x (by omega) h x0 x1 (by omega) le_rfl]
  rcases (show x + 2 * i + 1 ≤ 2 * m ∨ 2 * m < x + 2 * i + 1 by omega) with q | q
  · rw [val_at R (x + 2 * i + 1) (by omega) (by rw [h]; ring) (by omega) q]; cells'
  · rw [val_at (R + 1) (x + 2 * i - 2 * m) (by omega) (by rw [h]; ring) (by omega) (by omega)]; cells'

end Subtr041
