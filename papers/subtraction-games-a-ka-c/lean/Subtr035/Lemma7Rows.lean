import Subtr035.RowCases

set_option Elab.async false
set_option maxHeartbeats 4000000

/-!
# Lemma 7 of AMR-2026-035 on the rows

Section 4.5 in the coordinates `(r, z)` of the new state. The input has type `2m - P` there.
-/

namespace Subtr035

/-- `P = 2t + 1`: the state `O_{m-1-t}`; the input exists from the place `K - P` of row 0 on. -/
theorem keyStO {m t r z : ℤ} (hm : 2 ≤ m) (h1 : 0 ≤ t) (h2 : t ≤ m - 2) (h0 : 0 ≤ z) (hz : z ≤ 2 * m)
    (hr : 1 ≤ r ∨ r = 0 ∧ 2 * m - 2 * t ≤ z) :
    Ok (cell m (.O (m - 1 - t)) r z)
      (if z = 0 then cell m (.O (m - 1 - t)) (r - 1) (2 * m) else cell m (.O (m - 1 - t)) r (z - 1))
      (if z = 2 * m then cell m (.O (m - 1 - t)) r 0 else cell m (.O (m - 1 - t)) (r - 1) (z + 1))
      (T (2 * m - (2 * t + 1)) z) := by
  split_ifs <;> cells

/-- `P = 2t`: the state `S_{m+1-t,0}`; the input exists from the place `K - P` of row 1 on. -/
theorem keyStS {m t r z : ℤ} (hm : 2 ≤ m) (h1 : 1 ≤ t) (h2 : t ≤ m) (h0 : 0 ≤ z) (hz : z ≤ 2 * m)
    (hr : 2 ≤ r ∨ r = 1 ∧ 2 * m + 1 - 2 * t ≤ z) :
    Ok (cell m (.S (m + 1 - t) 0) r z)
      (if z = 0 then cell m (.S (m + 1 - t) 0) (r - 1) (2 * m) else cell m (.S (m + 1 - t) 0) r (z - 1))
      (if z = 2 * m then cell m (.S (m + 1 - t) 0) r 0 else cell m (.S (m + 1 - t) 0) (r - 1) (z + 1))
      (T (2 * m - 2 * t) z) := by
  simp only [cell]
  split_ifs <;> try (exfalso; omega)
  all_goals (repeat' (row1 <;> try (exfalso; omega)))
  all_goals (unfold Ok; omega)

end Subtr035
