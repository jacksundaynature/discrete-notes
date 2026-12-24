import Subtr035.RowCases

/-!
# Lemma 6 of AMR-2026-035 on the rows: visitors of class S, sign 1 (Sections 4.3 and 4.4)
-/

set_option Elab.async false
set_option linter.unusedVariables false
set_option maxHeartbeats 4000000

namespace Subtr035

theorem sp0z {m i u v r : ℤ} (hm : 2 ≤ m) (h1 : 1 ≤ i) (h2 : i ≤ m) (hu : 0 ≤ u) (hu' : u ≤ m - i)
    (hv : u < m - i ∧ v = u + 1 ∨ u = m - i ∧ v = u) (hR : 1 ≤ r)
    (hz : u = 0) :
    Ok (cell m (.S i v) (r - 1) (2 * m)) (cell m (.S i v) (r - 1) (2 * m - 1))
      (cell m (.S i v) (r - 1) 0) (cell m (.S i u) r 0) := by
  cells

theorem sp1z {m i u v r : ℤ} (hm : 2 ≤ m) (h1 : 1 ≤ i) (h2 : i ≤ m) (hu : 0 ≤ u) (hu' : u ≤ m - i)
    (hv : u < m - i ∧ v = u + 1 ∨ u = m - i ∧ v = u) (hR : 1 ≤ r)
    (hz : u = 0) :
    Ok (cell m (.S i v) r 0) (cell m (.S i v) (r - 1) (2 * m))
      (cell m (.S i v) (r - 1) 1) (cell m (.S i u) r 1) := by
  cells

theorem sp2z {m i u v r x : ℤ} (hm : 2 ≤ m) (h1 : 1 ≤ i) (h2 : i ≤ m) (hu : 0 ≤ u) (hu' : u ≤ m - i)
    (hv : u < m - i ∧ v = u + 1 ∨ u = m - i ∧ v = u) (hR : 1 ≤ r) (h0 : 2 ≤ x) (hx : x ≤ 2 * m)
    (hz : u = 0) :
    Ok (cell m (.S i v) r (x - 1)) (cell m (.S i v) r (x - 2))
      (cell m (.S i v) (r - 1) x) (cell m (.S i u) r x) := by
  cells

theorem sp0p {m i u v r : ℤ} (hm : 2 ≤ m) (h1 : 1 ≤ i) (h2 : i ≤ m) (hu : 0 ≤ u) (hu' : u ≤ m - i)
    (hv : u < m - i ∧ v = u + 1 ∨ u = m - i ∧ v = u) (hR : 1 ≤ r)
    (hz : 1 ≤ u) :
    Ok (cell m (.S i v) (r - 1) (2 * m)) (cell m (.S i v) (r - 1) (2 * m - 1))
      (cell m (.S i v) (r - 1) 0) (cell m (.S i u) r 0) := by
  cells

theorem sp1p {m i u v r : ℤ} (hm : 2 ≤ m) (h1 : 1 ≤ i) (h2 : i ≤ m) (hu : 0 ≤ u) (hu' : u ≤ m - i)
    (hv : u < m - i ∧ v = u + 1 ∨ u = m - i ∧ v = u) (hR : 1 ≤ r)
    (hz : 1 ≤ u) :
    Ok (cell m (.S i v) r 0) (cell m (.S i v) (r - 1) (2 * m))
      (cell m (.S i v) (r - 1) 1) (cell m (.S i u) r 1) := by
  cells

theorem sp2p {m i u v r x : ℤ} (hm : 2 ≤ m) (h1 : 1 ≤ i) (h2 : i ≤ m) (hu : 0 ≤ u) (hu' : u ≤ m - i)
    (hv : u < m - i ∧ v = u + 1 ∨ u = m - i ∧ v = u) (hR : 1 ≤ r) (h0 : 2 ≤ x) (hx : x ≤ 2 * m)
    (hz : 1 ≤ u) :
    Ok (cell m (.S i v) r (x - 1)) (cell m (.S i v) r (x - 2))
      (cell m (.S i v) (r - 1) x) (cell m (.S i u) r x) := by
  cells

/-- Sections 4.3, 4.4: class S, sign 1. The column is `S_{i, min (u+1) (m-i)}`, moved by `1`. -/
theorem keySp {m i u v R x : ℤ} (hm : 2 ≤ m) (h1 : 1 ≤ i) (h2 : i ≤ m) (hu : 0 ≤ u) (hu' : u ≤ m - i)
    (hv : u < m - i ∧ v = u + 1 ∨ u = m - i ∧ v = u) (hR : 0 ≤ R) (h0 : 0 ≤ x) (hx : x ≤ 2 * m) :
    Ok (val m (.S i v) ((2 * m + 1) * R + x - 1)) (val m (.S i v) ((2 * m + 1) * R + x - 1 - 1))
      (val m (.S i v) ((2 * m + 1) * R + x - 1 - 2 * m)) (val m (.S i u) ((2 * m + 1) * R + x)) := by
  have hr : 1 ≤ R + 1 := by omega
  have e : R - 1 + 1 = R + 1 - 1 := by ring
  rw [val_at (X := .S i u) R x (by omega) (by ring) h0 hx,
    val_at (w := _ - 2 * m) (R - 1) x (by omega) (by ring) (by omega) (by omega)]
  rcases (show x = 0 ∨ x = 1 ∨ 2 ≤ x by omega) with rfl | rfl | hx2
  · rw [val_at (w := _ - 1 - 1) (R - 1) (2 * m - 1) (by omega) (by ring) (by omega) (by omega),
      val_at (w := _ - 1) (R - 1) (2 * m) (by omega) (by ring) (by omega) (by omega), e]
    rcases (show u = 0 ∨ 1 ≤ u by omega) with hz | hz
    · exact sp0z hm h1 h2 hu hu' hv hr hz
    · exact sp0p hm h1 h2 hu hu' hv hr hz
  · rw [val_at (w := _ - 1 - 1) (R - 1) (2 * m) (by omega) (by ring) (by omega) (by omega),
      val_at (w := _ - 1) R 0 (by omega) (by ring) (by omega) (by omega), e]
    rcases (show u = 0 ∨ 1 ≤ u by omega) with hz | hz
    · exact sp1z hm h1 h2 hu hu' hv hr hz
    · exact sp1p hm h1 h2 hu hu' hv hr hz
  · rw [val_at (w := _ - 1 - 1) R (x - 2) (by omega) (by ring) (by omega) (by omega),
      val_at (w := _ - 1) R (x - 1) (by omega) (by ring) (by omega) (by omega), e]
    rcases (show u = 0 ∨ 1 ≤ u by omega) with hz | hz
    · exact sp2z hm h1 h2 hu hu' hv hr hx2 hx hz
    · exact sp2p hm h1 h2 hu hu' hv hr hx2 hx hz

end Subtr035
