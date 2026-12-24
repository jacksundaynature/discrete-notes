import Subtr035.Lemma5
import Subtr035.Lemma6O
import Subtr035.Lemma6SPlus
import Subtr035.Lemma6SMinus
import Subtr035.Lemma7Rows

/-!
# Lemmas 6 and 7 of AMR-2026-035

`Rec m G u A hi`: the recurrence (2) of the paper holds on the places `A ≤ y ≤ hi`.
All statements hold for the part `y ≤ hi` of a column if the input is known only for `y ≤ hi`.
-/

namespace Subtr035

/-- The recurrence (2): `G y = mex {G (y-1), G (y-k), u y}`, `k = 2m`. -/
def Rec (m : ℤ) (G u : ℤ → ℕ) (A hi : ℤ) : Prop :=
  ∀ y, A ≤ y → y ≤ hi → G y = mex3 (G (y - 1)) (G (y - 2 * m)) (u y)

/-- The new state in the table of Lemma 6 (`ε = 1` or `ε = -1`). -/
def next (m ε : ℤ) : St → St
  | .zero => .zero
  | .O i => if ε = 1 then (if i = 1 then .zero else .O (i - 1)) else .O i
  | .S i u => if ε = 1 then .S i (min (u + 1) (m - i)) else if i = m then .zero else .S (i + 1) (min u (m - i - 1))

/-- The shift `δ` in the table of Lemma 6 (for `0`, where the paper has no entry, `ε`). -/
def shift (m ε : ℤ) : St → ℤ
  | .zero => ε
  | .O _ => if ε = 1 then 2 * m + 2 else 2 * m
  | .S _ _ => if ε = 1 then 1 else 2 * m

/-- The type of the rows from row `m + 1` on. -/
def final : St → ℤ
  | .zero => 0
  | .O i => 2 * i
  | .S i _ => 2 * i - 1

/-- The change of the type of the input in Lemma 6: `-1` for class O, `1` for class S. -/
def change (ε : ℤ) : St → ℤ
  | .zero => ε
  | .O _ => -1
  | .S _ _ => 1

theorem next_valid {m ε : ℤ} {X : St} (hX : X.Valid m) : (next m ε X).Valid m := by
  cases X <;> simp only [next, St.Valid] at * <;> split_ifs <;> simp only <;> omega

theorem coords {m : ℤ} (hm : 0 ≤ m) (w : ℤ) : ∃ r x, w = (2 * m + 1) * r + x ∧ 0 ≤ x ∧ x ≤ 2 * m :=
  ⟨w / (2 * m + 1), w % (2 * m + 1), (Int.mul_ediv_add_emod _ _).symm, Int.emod_nonneg _ (by omega), by
    have := Int.emod_lt_of_pos w (show 0 < 2 * m + 1 by omega); omega⟩

theorem row_nonneg {m r x c : ℤ} (hm : 0 ≤ m) (hx : x ≤ 2 * m) (h : (2 * m + 1) * c ≤ (2 * m + 1) * r + x) :
    c ≤ r := by
  by_contra hc
  have := Int.mul_le_mul_of_nonneg_left (show r + 1 ≤ c by omega) (show 0 ≤ 2 * m + 1 by omega)
  rw [mul_add] at this; omega

theorem val_zero {m z : ℤ} (hm : 0 ≤ m) : val m .zero z = typ m 0 z := by
  obtain ⟨r, x, h, h0, h1⟩ := coords hm z
  rw [val_at r x hm h h0 h1, typ_at r x hm h h0 h1 le_rfl (by omega)]; rfl

/-- From row `m + 1` on every state has the constant type `final X`. -/
theorem val_final {m z : ℤ} {X : St} (hm : 2 ≤ m) (hX : X.Valid m) (hz : (2 * m + 1) * m ≤ z) :
    val m X z = typ m (final X) z := by
  obtain ⟨r, x, h, h0, h1⟩ := coords (show 0 ≤ m by omega) z
  have hr : m ≤ r := row_nonneg (by omega) h1 (h ▸ hz)
  cases X with
  | zero => exact val_zero (by omega)
  | O i =>
    simp only [St.Valid] at hX
    rw [val_at r x (by omega) h h0 h1, typ_at r x (by omega) h h0 h1 (by simp only [final]; omega) (by simp only [final]; omega)]
    simp only [cell, final]; rw [if_neg (by omega), if_neg (by omega)]
  | S i u =>
    simp only [St.Valid] at hX
    rw [val_at r x (by omega) h h0 h1, typ_at r x (by omega) h h0 h1 (by simp only [final]; omega) (by simp only [final]; omega)]
    simp only [cell, final]
    split_ifs <;> first | rfl | (exfalso; omega) | (congr 1; omega)

theorem val_step {m ε w : ℤ} {X : St} (hm : 2 ≤ m) (hX : X.Valid m) (hε : ε = 1 ∨ ε = -1) (hw : 0 ≤ w) :
    val m (next m ε X) (w - shift m ε X) = mex3 (val m (next m ε X) (w - shift m ε X - 1))
      (val m (next m ε X) (w - shift m ε X - 2 * m)) (val m X w) := by
  obtain ⟨r, x, h, h0, h1⟩ := coords (show 0 ≤ m by omega) w
  have hr : 0 ≤ r := row_nonneg (by omega) h1 (by rw [← h]; simpa using hw)
  cases X with
  | zero =>
    simp only [next, shift, val_zero (show 0 ≤ m by omega)]
    have e : ∀ v, typ m 0 (v - ε) = typ m ε v := fun v => typ_congr 0 (by ring)
    rw [show w - ε - 1 = w - 1 - ε by ring, show w - ε - 2 * m = w - 2 * m - ε by ring, e, e, e]
    refine lemma5_typ (by omega) ⟨0, ?_⟩
    rcases hε with rfl | rfl <;> simp
  | O i =>
    apply Ok.eq
    simp only [St.Valid] at hX
    rcases hε with rfl | rfl
    · rw [h]; simp only [next, shift, if_true]
      exact keyOp hm hX.1 hX.2 hr h0 h1 _ (by split_ifs <;> simp <;> omega)
    · rw [h]; simp only [next, shift, show (-1 : ℤ) ≠ 1 by decide, if_false]
      exact keyOm hm hX.1 hX.2 hr h0 h1
  | S i u =>
    apply Ok.eq
    simp only [St.Valid] at hX
    obtain ⟨a, b, c, d⟩ := hX
    rcases hε with rfl | rfl
    · rw [h]; simp only [next, shift, if_true]
      exact keySp hm a b c d (by omega) hr h0 h1
    · rw [h]; simp only [next, shift, show (-1 : ℤ) ≠ 1 by decide, if_false]
      refine keySm hm a b c d hr h0 h1 _ ?_
      split_ifs with hi
      · exact Or.inl ⟨hi, rfl⟩
      · exact Or.inr ⟨by omega, _, rfl, by omega⟩

theorem val_hist {m ε w : ℤ} {X : St} (hm : 2 ≤ m) (hε : ε = 1 ∨ ε = -1) (hw : w < 0) :
    val m (next m ε X) (w - shift m ε X) = typ m ε w := by
  cases X with
  | zero => rw [next, val_zero (by omega)]; exact typ_congr 0 (by simp [shift])
  | O i =>
    rcases hε with rfl | rfl
    · rw [val_neg (by omega) (by simp only [shift, if_true]; omega)]
      exact typ_congr (-1) (by simp only [shift, if_true]; ring)
    · rw [val_neg (by omega) (by simp only [shift, show (-1 : ℤ) ≠ 1 by decide, if_false]; omega)]
      exact typ_congr (-1) (by simp only [shift, show (-1 : ℤ) ≠ 1 by decide, if_false]; ring)
  | S i u =>
    rcases hε with rfl | rfl
    · rw [val_neg (by omega) (by simp only [shift, if_true]; omega)]
      exact typ_congr 0 (by simp only [shift, if_true]; ring)
    · rw [val_neg (by omega) (by simp only [shift, show (-1 : ℤ) ≠ 1 by decide, if_false]; omega)]
      exact typ_congr (-1) (by simp only [shift, show (-1 : ℤ) ≠ 1 by decide, if_false]; ring)

/-- **Lemma 6**, the table. The input is the state `X` with anchor `A`; the `k` letters of the column before `A`
have the type `ε = ±1` in the coordinates of `X`. Then the column is the state `next m ε X` with anchor
`A + shift m ε X`. -/
theorem lemma6 {m ε A hi : ℤ} {X : St} {G u : ℤ → ℕ} (hm : 2 ≤ m) (hX : X.Valid m) (hε : ε = 1 ∨ ε = -1)
    (hG : Rec m G u A hi) (hu : ∀ y, A ≤ y → y ≤ hi → u y = val m X (y - A))
    (hb : ∀ y, A - 2 * m ≤ y → y < A → G y = typ m ε (y - A)) :
    ∀ y, A - 2 * m ≤ y → y ≤ hi → G y = val m (next m ε X) (y - (A + shift m ε X)) := by
  have e : ∀ y, y - (A + shift m ε X) = y - A - shift m ε X := fun y => by ring
  refine unique (A := A) (u := u) (by omega) ?_ hG ?_
  · intro y h1 h2
    rw [hb y h1 h2, e, val_hist hm hε (by omega)]
  · intro y h1 h2
    rw [hu y h1 h2, e, e, e, show y - 1 - A = y - A - 1 by ring, show y - 2 * m - A = y - A - 2 * m by ring,
      show y - A - 1 - shift m ε X = y - A - shift m ε X - 1 by ring,
      show y - A - 2 * m - shift m ε X = y - A - shift m ε X - 2 * m by ring]
    exact val_step hm hX hε (by omega)

/-- **Lemma 6**, the last sentence: in the coordinates of `X` the final type of the column is the final type of the
input minus 1 for class O, plus 1 for class S. -/
theorem lemma6_type {m ε : ℤ} {X : St} (hm : 2 ≤ m) (hX : X.Valid m) (hε : ε = 1 ∨ ε = -1) (w : ℤ) :
    typ m (final (next m ε X)) (w - shift m ε X) = typ m (final X + change ε X) w := by
  cases X with
  | zero => exact typ_congr 0 (by simp [shift, change, final, next])
  | O i =>
    rcases hε with rfl | rfl
    · refine typ_congr (-1) ?_
      simp only [next, shift, change, final, if_true]; split_ifs with h <;> simp only [final] <;> [rw [h]; skip] <;> ring
    · refine typ_congr (-1) ?_
      simp only [next, shift, change, final, show (-1 : ℤ) ≠ 1 by decide, if_false]; ring
  | S i u =>
    rcases hε with rfl | rfl
    · refine typ_congr 0 ?_
      simp only [next, shift, change, final, if_true]; ring
    · simp only [next, shift, change, final, show (-1 : ℤ) ≠ 1 by decide, if_false]
      split_ifs with h
      · refine typ_congr 0 ?_
        simp only [final]; rw [h]; ring
      · refine typ_congr (-1) ?_
        simp only [final]; ring

/-- **Lemma 7**, `P = 0` and `P = k - 1`: the type stays the same. -/
theorem lemma7_zero {m P hi : ℤ} {G u : ℤ → ℕ} (hm : 2 ≤ m) (hP : P = 0 ∨ P = 2 * m - 1) (hG : Rec m G u 0 hi)
    (hu : ∀ y, 0 ≤ y → y ≤ hi → u y = typ m (2 * m) y) (hb : ∀ y, -(2 * m) ≤ y → y < 0 → G y = typ m P y) :
    ∀ y, -(2 * m) ≤ y → y ≤ hi → G y = val m .zero (y - P) := by
  have := unique (A := 0) (u := u) (H := typ m P) (by omega) (fun y h1 h2 => hb y (by omega) h2) hG (fun y h1 h2 => by
    rw [hu y h1 h2]
    refine lemma5_typ (by omega) ?_
    rcases hP with rfl | rfl
    · exact ⟨-1, Or.inl (by ring)⟩
    · exact ⟨0, Or.inr (by ring)⟩)
  intro y h1 h2
  rw [this y (by omega) h2, val_zero (by omega)]
  exact typ_congr 0 (by ring)

/-- The left and the upper right neighbour of `(r, z)`. -/
theorem val_nb {m w r z : ℤ} {X : St} (hm : 1 ≤ m) (h : w = (2 * m + 1) * r + z) (h0 : 0 ≤ z) (h1 : z ≤ 2 * m) :
    val m X (w - 1) = (if z = 0 then cell m X (r + 1 - 1) (2 * m) else cell m X (r + 1) (z - 1)) ∧
    val m X (w - 2 * m) = (if z = 2 * m then cell m X (r + 1) 0 else cell m X (r + 1 - 1) (z + 1)) := by
  constructor
  · split_ifs with hz
    · rw [val_at (r - 1) (2 * m) (by omega) (by rw [h, hz]; ring) (by omega) le_rfl, show r - 1 + 1 = r + 1 - 1 by ring]
    · rw [val_at r (z - 1) (by omega) (by rw [h]; ring) (by omega) (by omega)]
  · split_ifs with hz
    · rw [val_at r 0 (by omega) (by rw [h, hz]; ring) le_rfl (by omega)]
    · rw [val_at (r - 1) (z + 1) (by omega) (by rw [h]; ring) (by omega) (by omega), show r - 1 + 1 = r + 1 - 1 by ring]

/-- **Lemma 7**, `P = 2t + 1`, `0 ≤ t ≤ m - 2`: the state `O_{m-1-t}` with anchor `P`. -/
theorem lemma7_O {m t hi : ℤ} {G u : ℤ → ℕ} (hm : 2 ≤ m) (h1 : 0 ≤ t) (h2 : t ≤ m - 2) (hG : Rec m G u 0 hi)
    (hu : ∀ y, 0 ≤ y → y ≤ hi → u y = typ m (2 * m) y)
    (hb : ∀ y, -(2 * m) ≤ y → y < 0 → G y = typ m (2 * t + 1) y) :
    ∀ y, -(2 * m) ≤ y → y ≤ hi → G y = val m (.O (m - 1 - t)) (y - (2 * t + 1)) := by
  have := unique (A := 0) (u := u) (H := fun y => val m (.O (m - 1 - t)) (y - (2 * t + 1))) (by omega)
    (fun y a b => by
      rw [hb y (by omega) b, val_neg (by omega) (by omega)]; exact typ_congr 0 (by ring)) hG (fun y a b => by
    obtain ⟨r, z, h, h0, hz⟩ := coords (show 0 ≤ m by omega) (y - (2 * t + 1))
    have hr : -1 ≤ r := row_nonneg (by omega) hz (by rw [← h]; omega)
    have hr' : 1 ≤ r + 1 ∨ r + 1 = 0 ∧ 2 * m - 2 * t ≤ z := by
      rcases (show 0 ≤ r ∨ r = -1 by omega) with q | rfl
      · left; omega
      · right; constructor <;> omega
    obtain ⟨n1, n2⟩ := val_nb (X := .O (m - 1 - t)) (by omega) h h0 hz
    rw [hu y a b, show y - 1 - (2 * t + 1) = y - (2 * t + 1) - 1 by ring,
      show y - 2 * m - (2 * t + 1) = y - (2 * t + 1) - 2 * m by ring, n1, n2, val_at r z (by omega) h h0 hz,
      typ_congr (Q := 2 * m - (2 * t + 1)) (z := y - (2 * t + 1)) 0 (by ring),
      typ_at r z (by omega) h h0 hz (by omega) (by omega)]
    exact (keyStO hm h1 h2 h0 hz hr').eq)
  exact fun y a b => this y (by omega) b

/-- **Lemma 7**, `P = 2t`, `1 ≤ t ≤ m`: the state `S_{m+1-t,0}` with anchor `P - K`. -/
theorem lemma7_S {m t hi : ℤ} {G u : ℤ → ℕ} (hm : 2 ≤ m) (h1 : 1 ≤ t) (h2 : t ≤ m) (hG : Rec m G u 0 hi)
    (hu : ∀ y, 0 ≤ y → y ≤ hi → u y = typ m (2 * m) y)
    (hb : ∀ y, -(2 * m) ≤ y → y < 0 → G y = typ m (2 * t) y) :
    ∀ y, -(2 * m) ≤ y → y ≤ hi → G y = val m (.S (m + 1 - t) 0) (y - (2 * t - (2 * m + 1))) := by
  have := unique (A := 0) (u := u) (H := fun y => val m (.S (m + 1 - t) 0) (y - (2 * t - (2 * m + 1)))) (by omega)
    (fun y a b => by
      rw [hb y (by omega) b]
      rcases (show y - (2 * t - (2 * m + 1)) < 0 ∨ 0 ≤ y - (2 * t - (2 * m + 1)) by omega) with q | q
      · rw [val_neg (by omega) q]; exact typ_congr (-1) (by ring)
      · rw [val_at 0 (y - (2 * t - (2 * m + 1))) (by omega) (by ring) q (by omega),
          typ_zero (-1) (y - (2 * t - (2 * m + 1))) (by omega) (by ring) q (by omega)]
        simp only [cell]
        split_ifs <;> try (exfalso; omega)
        all_goals (repeat' (row1 <;> try (exfalso; omega)))
        all_goals omega) hG (fun y a b => by
    obtain ⟨r, z, h, h0, hz⟩ := coords (show 0 ≤ m by omega) (y - (2 * t - (2 * m + 1)))
    have hr : 0 ≤ r := row_nonneg (by omega) hz (by rw [← h]; omega)
    have hr' : 2 ≤ r + 1 ∨ r + 1 = 1 ∧ 2 * m + 1 - 2 * t ≤ z := by
      rcases (show 1 ≤ r ∨ r = 0 by omega) with q | rfl
      · left; omega
      · right; constructor <;> omega
    obtain ⟨n1, n2⟩ := val_nb (X := .S (m + 1 - t) 0) (by omega) h h0 hz
    rw [hu y a b, show y - 1 - (2 * t - (2 * m + 1)) = y - (2 * t - (2 * m + 1)) - 1 by ring,
      show y - 2 * m - (2 * t - (2 * m + 1)) = y - (2 * t - (2 * m + 1)) - 2 * m by ring, n1, n2,
      val_at r z (by omega) h h0 hz,
      typ_congr (Q := 2 * m - 2 * t) (z := y - (2 * t - (2 * m + 1))) (-1) (by ring),
      typ_at r z (by omega) h h0 hz (by omega) (by omega)]
    exact (keyStS hm h1 h2 h0 hz hr').eq)
  exact fun y a b => this y (by omega) b

/-- **Lemma 7**, the new types `k - 1` and `0`, in the coordinate `y` of the column. -/
theorem lemma7_type_O (m t y : ℤ) : typ m (final (.O (m - 1 - t))) (y - (2 * t + 1)) = typ m (2 * m - 1) y :=
  typ_congr 0 (by simp only [final]; ring)

theorem lemma7_type_S (m t y : ℤ) :
    typ m (final (.S (m + 1 - t) 0)) (y - (2 * t - (2 * m + 1))) = typ m 0 y :=
  typ_congr 0 (by simp only [final]; ring)

end Subtr035

#print axioms Subtr035.mex3_eq_sInf
#print axioms Subtr035.lemma5
#print axioms Subtr035.lemma6
#print axioms Subtr035.lemma6_type
#print axioms Subtr035.val_final
#print axioms Subtr035.next_valid
#print axioms Subtr035.lemma7_zero
#print axioms Subtr035.lemma7_O
#print axioms Subtr035.lemma7_S
#print axioms Subtr035.lemma7_type_O
#print axioms Subtr035.lemma7_type_S
