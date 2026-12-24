import Subtr035.RowCases

/-!
# Lemma 6 of AMR-2026-035 on the rows: visitors of class S, sign -1 (Sections 4.3 and 4.4)
-/

set_option Elab.async false
set_option linter.unusedVariables false
set_option maxHeartbeats 4000000

namespace Subtr035

theorem sm0o {m i u r : ℤ} (hm : 2 ≤ m) (h1 : 1 ≤ i) (h2 : i ≤ m) (hu : 0 ≤ u) (hu' : u ≤ m - i)
    (hv : i = m) (hR : 1 ≤ r) :
    Ok (cell m .zero r 0) (cell m .zero (r - 1) (2 * m))
      (cell m .zero (r - 1) 1) (cell m (.S i u) r (2 * m)) := by
  cells

theorem sm1o {m i u r : ℤ} (hm : 2 ≤ m) (h1 : 1 ≤ i) (h2 : i ≤ m) (hu : 0 ≤ u) (hu' : u ≤ m - i)
    (hv : i = m) (hR : 1 ≤ r) :
    Ok (cell m .zero (r - 1) (2 * m)) (cell m .zero (r - 1) (2 * m - 1))
      (cell m .zero (r - 1) 0) (cell m (.S i u) r (2 * m - 1)) := by
  cells

theorem sm2o {m i u r x : ℤ} (hm : 2 ≤ m) (h1 : 1 ≤ i) (h2 : i ≤ m) (hu : 0 ≤ u) (hu' : u ≤ m - i)
    (hv : i = m) (hR : 1 ≤ r) (h0 : 0 ≤ x) (hx : x ≤ 2 * m - 2) :
    Ok (cell m .zero (r - 1) (x + 1)) (cell m .zero (r - 1) x)
      (cell m .zero (r - 2) (x + 2)) (cell m (.S i u) r x) := by
  cells

theorem sm0z {m i u v r : ℤ} (hm : 2 ≤ m) (h1 : 1 ≤ i) (h2 : i ≤ m) (hu : 0 ≤ u) (hu' : u ≤ m - i)
    (hi : i < m) (hv : u < m - i ∧ v = u ∨ u = m - i ∧ v = u - 1) (hz : u = 0) (hR : 1 ≤ r) :
    Ok (cell m (.S (i + 1) v) r 0) (cell m (.S (i + 1) v) (r - 1) (2 * m))
      (cell m (.S (i + 1) v) (r - 1) 1) (cell m (.S i u) r (2 * m)) := by
  cells

theorem sm1z {m i u v r : ℤ} (hm : 2 ≤ m) (h1 : 1 ≤ i) (h2 : i ≤ m) (hu : 0 ≤ u) (hu' : u ≤ m - i)
    (hi : i < m) (hv : u < m - i ∧ v = u ∨ u = m - i ∧ v = u - 1) (hz : u = 0) (hR : 1 ≤ r) :
    Ok (cell m (.S (i + 1) v) (r - 1) (2 * m)) (cell m (.S (i + 1) v) (r - 1) (2 * m - 1))
      (cell m (.S (i + 1) v) (r - 1) 0) (cell m (.S i u) r (2 * m - 1)) := by
  cells

theorem sm2z {m i u v r x : ℤ} (hm : 2 ≤ m) (h1 : 1 ≤ i) (h2 : i ≤ m) (hu : 0 ≤ u) (hu' : u ≤ m - i)
    (hi : i < m) (hv : u < m - i ∧ v = u ∨ u = m - i ∧ v = u - 1) (hz : u = 0) (hR : 1 ≤ r) (h0 : 0 ≤ x) (hx : x ≤ 2 * m - 2) :
    Ok (cell m (.S (i + 1) v) (r - 1) (x + 1)) (cell m (.S (i + 1) v) (r - 1) x)
      (cell m (.S (i + 1) v) (r - 2) (x + 2)) (cell m (.S i u) r x) := by
  cells

theorem sm0p {m i u v r : ℤ} (hm : 2 ≤ m) (h1 : 1 ≤ i) (h2 : i ≤ m) (hu : 0 ≤ u) (hu' : u ≤ m - i)
    (hi : i < m) (hv : u < m - i ∧ v = u ∨ u = m - i ∧ v = u - 1) (hz : 1 ≤ u) (hR : 1 ≤ r) :
    Ok (cell m (.S (i + 1) v) r 0) (cell m (.S (i + 1) v) (r - 1) (2 * m))
      (cell m (.S (i + 1) v) (r - 1) 1) (cell m (.S i u) r (2 * m)) := by
  cells

theorem sm1p {m i u v r : ℤ} (hm : 2 ≤ m) (h1 : 1 ≤ i) (h2 : i ≤ m) (hu : 0 ≤ u) (hu' : u ≤ m - i)
    (hi : i < m) (hv : u < m - i ∧ v = u ∨ u = m - i ∧ v = u - 1) (hz : 1 ≤ u) (hR : 1 ≤ r) :
    Ok (cell m (.S (i + 1) v) (r - 1) (2 * m)) (cell m (.S (i + 1) v) (r - 1) (2 * m - 1))
      (cell m (.S (i + 1) v) (r - 1) 0) (cell m (.S i u) r (2 * m - 1)) := by
  cells

theorem sm2p {m i u v r x : ℤ} (hm : 2 ≤ m) (h1 : 1 ≤ i) (h2 : i ≤ m) (hu : 0 ≤ u) (hu' : u ≤ m - i)
    (hi : i < m) (hv : u < m - i ∧ v = u ∨ u = m - i ∧ v = u - 1) (hz : 1 ≤ u) (hR : 1 ≤ r) (h0 : 0 ≤ x) (hx : x ≤ 2 * m - 2) :
    Ok (cell m (.S (i + 1) v) (r - 1) (x + 1)) (cell m (.S (i + 1) v) (r - 1) x)
      (cell m (.S (i + 1) v) (r - 2) (x + 2)) (cell m (.S i u) r x) := by
  cells

/-- Sections 4.3, 4.4: class S, sign -1. The column is `S_{i+1, min u (m-i-1)}` (`0` for `i = m`), moved by `k`. -/
theorem keySm {m i u R x : ℤ} (hm : 2 ≤ m) (h1 : 1 ≤ i) (h2 : i ≤ m) (hu : 0 ≤ u) (hu' : u ≤ m - i)
    (hR : 0 ≤ R) (h0 : 0 ≤ x) (hx : x ≤ 2 * m) (X' : St)
    (hX' : i = m ∧ X' = .zero ∨ i < m ∧ ∃ v, X' = .S (i + 1) v ∧ (u < m - i ∧ v = u ∨ u = m - i ∧ v = u - 1)) :
    Ok (val m X' ((2 * m + 1) * R + x - 2 * m)) (val m X' ((2 * m + 1) * R + x - 2 * m - 1))
      (val m X' ((2 * m + 1) * R + x - 2 * m - 2 * m)) (val m (.S i u) ((2 * m + 1) * R + x)) := by
  have hr : 1 ≤ R + 1 := by omega
  have e : R - 1 + 1 = R + 1 - 1 := by ring
  have e2 : R - 2 + 1 = R + 1 - 2 := by ring
  have hz : u = 0 ∨ 1 ≤ u := by omega
  rw [val_at (w := (2 * m + 1) * R + x) R x (by omega) (by ring) h0 hx,
    val_at (w := _ - 1) (R - 1) x (by omega) (by ring) (by omega) (by omega)]
  rcases (show x = 2 * m ∨ x = 2 * m - 1 ∨ x ≤ 2 * m - 2 by omega) with rfl | rfl | hx2
  · rw [val_at (w := _ - 2 * m - 2 * m) (R - 1) 1 (by omega) (by ring) (by omega) (by omega),
      val_at (w := _ - 2 * m) R 0 (by omega) (by ring) (by omega) (by omega), e]
    rcases hX' with ⟨h3, rfl⟩ | ⟨h3, v, rfl, hv⟩
    · exact sm0o hm h1 h2 hu hu' h3 hr
    · rcases hz with hz | hz
      · exact sm0z hm h1 h2 hu hu' h3 hv hz hr
      · exact sm0p hm h1 h2 hu hu' h3 hv hz hr
  · rw [val_at (w := _ - 2 * m - 2 * m) (R - 1) 0 (by omega) (by ring) (by omega) (by omega),
      val_at (w := _ - 2 * m) (R - 1) (2 * m) (by omega) (by ring) (by omega) (by omega), e]
    rcases hX' with ⟨h3, rfl⟩ | ⟨h3, v, rfl, hv⟩
    · exact sm1o hm h1 h2 hu hu' h3 hr
    · rcases hz with hz | hz
      · exact sm1z hm h1 h2 hu hu' h3 hv hz hr
      · exact sm1p hm h1 h2 hu hu' h3 hv hz hr
  · rw [val_at (w := _ - 2 * m - 2 * m) (R - 2) (x + 2) (by omega) (by ring) (by omega) (by omega),
      val_at (w := _ - 2 * m) (R - 1) (x + 1) (by omega) (by ring) (by omega) (by omega), e, e2]
    rcases hX' with ⟨h3, rfl⟩ | ⟨h3, v, rfl, hv⟩
    · exact sm2o hm h1 h2 hu hu' h3 hr h0 hx2
    · rcases hz with hz | hz
      · exact sm2z hm h1 h2 hu hu' h3 hv hz hr h0 hx2
      · exact sm2p hm h1 h2 hu hu' h3 hv hz hr h0 hx2

end Subtr035
