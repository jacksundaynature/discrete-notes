import Subtr035.RowCases

/-!
# Lemma 5 of AMR-2026-035: two neighbouring types
-/

namespace Subtr035

theorem typ_zero {m P y : ℤ} (r i : ℤ) (hm : 0 ≤ m) (h : y - P = (2 * m + 1) * r + i) (h0 : 0 ≤ i)
    (h1 : i ≤ 2 * m) : typ m P y = T 0 i := by
  rw [typ_congr (Q := 0) (z := y - P) 0 (by ring), typ_at r i hm h h0 h1 le_rfl (by omega)]

theorem lemma5_typ {m P Q y : ℤ} (hm : 1 ≤ m) (h : ∃ t, P = Q + 1 + (2 * m + 1) * t ∨ P = Q - 1 + (2 * m + 1) * t) :
    typ m P y = mex3 (typ m P (y - 1)) (typ m P (y - 2 * m)) (typ m Q y) := by
  obtain ⟨t, h⟩ := h
  apply Ok.eq
  obtain ⟨r, i, e, h0, h1⟩ : ∃ r i, y - P = (2 * m + 1) * r + i ∧ 0 ≤ i ∧ i ≤ 2 * m :=
    ⟨(y - P) / (2 * m + 1), (y - P) % (2 * m + 1), (Int.mul_ediv_add_emod _ _).symm,
      Int.emod_nonneg _ (by omega), by have := Int.emod_lt_of_pos (y - P) (show 0 < 2 * m + 1 by omega); omega⟩
  have hL : typ m P (y - 1) = if i = 0 then T 0 (2 * m) else T 0 (i - 1) := by
    split_ifs with hi
    · exact typ_zero (r - 1) (2 * m) (by omega) (by rw [show y - 1 - P = y - P - 1 by ring, e, hi]; ring) (by omega) le_rfl
    · exact typ_zero r (i - 1) (by omega) (by rw [show y - 1 - P = y - P - 1 by ring, e]; ring) (by omega) (by omega)
  have hR : typ m P (y - 2 * m) = if i = 2 * m then T 0 0 else T 0 (i + 1) := by
    split_ifs with hi
    · exact typ_zero r 0 (by omega) (by rw [show y - 2 * m - P = y - P - 2 * m by ring, e, hi]; ring) le_rfl (by omega)
    · exact typ_zero (r - 1) (i + 1) (by omega) (by rw [show y - 2 * m - P = y - P - 2 * m by ring, e]; ring) (by omega) (by omega)
  have hu : typ m Q y = T 0 (i + 1) ∧ i ≠ 2 * m ∨ typ m Q y = T 0 0 ∧ i = 2 * m ∨ typ m Q y = T 0 (i - 1) ∧ i ≠ 0 ∨
      typ m Q y = T 0 (2 * m) ∧ i = 0 := by
    rcases h with h | h
    · have e' : y - Q = (2 * m + 1) * (r + t) + (i + 1) := by
        rw [show y - Q = y - P + (P - Q) by ring, e, h]; ring
      by_cases hi : i = 2 * m
      · exact Or.inr (Or.inl ⟨typ_zero (r + t + 1) 0 (by omega) (by rw [e', hi]; ring) le_rfl (by omega), hi⟩)
      · exact Or.inl ⟨typ_zero (r + t) (i + 1) (by omega) e' (by omega) (by omega), hi⟩
    · have e' : y - Q = (2 * m + 1) * (r + t) + (i - 1) := by
        rw [show y - Q = y - P + (P - Q) by ring, e, h]; ring
      by_cases hi : i = 0
      · exact Or.inr (Or.inr (Or.inr ⟨typ_zero (r + t - 1) (2 * m) (by omega) (by rw [e', hi]; ring) (by omega) le_rfl, hi⟩))
      · exact Or.inr (Or.inr (Or.inl ⟨typ_zero (r + t) (i - 1) (by omega) e' (by omega) (by omega), hi⟩))
  rw [hL, hR, typ_zero r i (by omega) e h0 h1]
  rcases hu with ⟨hu, hi⟩ | ⟨hu, hi⟩ | ⟨hu, hi⟩ | ⟨hu, hi⟩ <;> rw [hu]
  all_goals (repeat' (split <;> try (exfalso; omega)))
  all_goals (repeat' (row1 <;> try (exfalso; omega)))
  all_goals (unfold Ok; omega)

/-- **Lemma 5**: if the `k` letters before `y` have type `P` and `u y` is the letter of type `Q` at `y`, with `P ≡ Q ± 1`,
then `G y` is the letter of type `P`. -/
theorem lemma5 {m P Q y : ℤ} {G u : ℤ → ℕ} (hm : 1 ≤ m)
    (hPQ : ∃ t, P = Q + 1 + (2 * m + 1) * t ∨ P = Q - 1 + (2 * m + 1) * t)
    (hG : G y = mex3 (G (y - 1)) (G (y - 2 * m)) (u y)) (hb : ∀ z, y - 2 * m ≤ z → z < y → G z = typ m P z)
    (hu : u y = typ m Q y) : G y = typ m P y := by
  rw [hG, hb (y - 1) (by omega) (by omega), hb (y - 2 * m) le_rfl (by omega), hu, ← lemma5_typ hm hPQ]

end Subtr035
