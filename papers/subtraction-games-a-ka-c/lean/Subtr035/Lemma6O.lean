import Subtr035.RowCases

/-!
# Lemma 6 of AMR-2026-035 on the rows: visitors of class O (Sections 4.1 and 4.2)
-/

namespace Subtr035

/-- Section 4.1: class O, sign 1. The column is `O_{i-1}` (`0` for `i = 1`), moved by `K + 1`. -/
theorem keyOp {m i R x : ℤ} (hm : 2 ≤ m) (h1 : 1 ≤ i) (h2 : i ≤ m - 1) (hR : 0 ≤ R) (h0 : 0 ≤ x)
    (hx : x ≤ 2 * m) (X' : St) (hX' : i = 1 ∧ X' = .zero ∨ 2 ≤ i ∧ X' = .O (i - 1)) :
    Ok (val m X' ((2 * m + 1) * R + x - (2 * m + 2))) (val m X' ((2 * m + 1) * R + x - (2 * m + 2) - 1))
      (val m X' ((2 * m + 1) * R + x - (2 * m + 2) - 2 * m)) (val m (.O i) ((2 * m + 1) * R + x)) := by
  rw [val_at (X := .O i) R x (by omega) (by ring) h0 hx]
  rcases (show x = 0 ∨ x = 1 ∨ 2 ≤ x by omega) with rfl | rfl | hx2
  · rw [val_at (w := _ - 1) (R - 2) (2 * m - 1) (by omega) (by ring) (by omega) (by omega),
      val_at (w := _ - 2 * m) (R - 3 + 1) 0 (by omega) (by ring) (by omega) (by omega),
      val_at (R - 2) (2 * m) (by omega) (by ring) (by omega) (by omega)]
    rcases hX' with ⟨rfl, rfl⟩ | ⟨h3, rfl⟩ <;> cells
  · rw [val_at (w := _ - 1) (R - 2) (2 * m) (by omega) (by ring) (by omega) (by omega),
      val_at (w := _ - 2 * m) (R - 2) 1 (by omega) (by ring) (by omega) (by omega),
      val_at (R - 1) 0 (by omega) (by ring) (by omega) (by omega)]
    rcases hX' with ⟨rfl, rfl⟩ | ⟨h3, rfl⟩ <;> cells
  · rw [val_at (w := _ - 1) (R - 1) (x - 2) (by omega) (by ring) (by omega) (by omega),
      val_at (w := _ - 2 * m) (R - 2) x (by omega) (by ring) (by omega) (by omega),
      val_at (R - 1) (x - 1) (by omega) (by ring) (by omega) (by omega)]
    rcases hX' with ⟨rfl, rfl⟩ | ⟨h3, rfl⟩ <;> cells

/-- Section 4.2: class O, sign -1. The column is `O_i`, moved by `k`. -/
theorem keyOm {m i R x : ℤ} (hm : 2 ≤ m) (h1 : 1 ≤ i) (h2 : i ≤ m - 1) (hR : 0 ≤ R) (h0 : 0 ≤ x)
    (hx : x ≤ 2 * m) :
    Ok (val m (.O i) ((2 * m + 1) * R + x - 2 * m)) (val m (.O i) ((2 * m + 1) * R + x - 2 * m - 1))
      (val m (.O i) ((2 * m + 1) * R + x - 2 * m - 2 * m)) (val m (.O i) ((2 * m + 1) * R + x)) := by
  rw [val_at (w := (2 * m + 1) * R + x) R x (by omega) (by ring) h0 hx,
    val_at (w := _ - 1) (R - 1) x (by omega) (by ring) (by omega) (by omega)]
  rcases (show x = 2 * m ∨ x = 2 * m - 1 ∨ x ≤ 2 * m - 2 by omega) with rfl | rfl | hx2
  · rw [val_at (w := _ - 2 * m - 2 * m) (R - 1) 1 (by omega) (by ring) (by omega) (by omega),
      val_at (w := _ - 2 * m) R 0 (by omega) (by ring) (by omega) (by omega)]
    cells
  · rw [val_at (w := _ - 2 * m - 2 * m) (R - 1) 0 (by omega) (by ring) (by omega) (by omega),
      val_at (w := _ - 2 * m) (R - 1) (2 * m) (by omega) (by ring) (by omega) (by omega)]
    cells
  · rw [val_at (w := _ - 2 * m - 2 * m) (R - 2) (x + 2) (by omega) (by ring) (by omega) (by omega),
      val_at (w := _ - 2 * m) (R - 1) (x + 1) (by omega) (by ring) (by omega) (by omega)]
    cells

end Subtr035
