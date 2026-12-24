import Subtr035.Turns
import Mathlib.Tactic.Linarith

/-!
# The visits do not overlap (Section 5 of the paper)

`K = 2m + 1`. The bands of the paper are `J_t = [(t+1)c - aK, (t+1)c + a(t(K+1) + (m+3)K + 1)]`.
-/

namespace Subtr035

section
variable {m a e s : ℕ} {g : ℕ → ℕ}

/-- The change by the visit in turn `t` lies in rows `1, …, m` of the state: before the anchor the column has the type
`an`, and from the place `an + mK` on it has the type `an + final`. -/
theorem visit_types (hm : 2 ≤ m) (hs : s < a) (hg : IsGrundy {a, 2 * m * a, e * a + s} g) (t : ℕ)
    (he : (2 * m + 2) * t + (m + 3) * (2 * m + 1) ≤ e) {x y : ℤ} (h0 : 0 ≤ x) (h1 : x < a)
    (hy : dsum a e s t x - 2 * m ≤ y) (hy' : y < dsum a e s (t + 1) x) :
    (y < (run m a e s t x).an → col g a x y = typ m (run m a e s t x).an y) ∧
    ((run m a e s t x).an + (2 * m + 1) * m ≤ y →
      col g a x y = typ m ((run m a e s t x).an + final (run m a e s t x).st) y) := by
  have hm' : (2 : ℤ) ≤ m := by exact_mod_cast hm
  obtain ⟨v, -⟩ := run_inv (e := e) (s := s) hm' (by positivity) (by exact_mod_cast hs) t x h0 h1
  rw [turns hm hs hg t he x h0 h1 y hy hy']
  constructor
  · intro h
    rw [val_neg (by omega) (by omega)]; exact typ_congr 0 (by ring)
  · intro h
    rw [val_final hm' v (by omega)]; exact typ_congr 0 (by ring)

/-- In terms of `n = ya + x`: the places `an ≤ y ≤ an + mK` lie in the band `J_t`. -/
theorem visit_band {m a e s : ℤ} (hm : 2 ≤ m) (hs : 0 ≤ s) (hs' : s < a) (t : ℕ) {x : ℤ} (h0 : 0 ≤ x) (h1 : x < a) :
    (t + 1) * (e * a + s) - a * (2 * m + 1) ≤ (run m a e s t x).an * a + x ∧
    ((run m a e s t x).an + (2 * m + 1) * m) * a + x ≤
      (t + 1) * (e * a + s) + a * (t * (2 * m + 2) + (m + 3) * (2 * m + 1) + 1) := by
  obtain ⟨-, -, b0, b1, -⟩ := run_inv (e := e) hm hs hs' t x h0 h1
  obtain ⟨r, hr, r0, r1⟩ := dsum_eq (e := e) hs hs' t x h0 h1
  constructor
  · have := Int.mul_le_mul_of_nonneg_right b0 (show 0 ≤ a by omega)
    linarith [show (dsum a e s t x - 2 * m) * a = dsum a e s t x * a - a * (2 * m + 1) + a by ring]
  · have := Int.mul_le_mul_of_nonneg_right b1 (show 0 ≤ a by omega)
    have h2 : 0 ≤ a * (4 * m + 3) := Int.mul_nonneg (by omega) (by omega)
    linarith [show (dsum a e s t x + 2 * m + (2 * m + 2) * t) * a + a * (4 * m + 3) + (2 * m + 1) * m * a =
      dsum a e s t x * a + a * (t * (2 * m + 2) + (m + 3) * (2 * m + 1)) by ring,
      show ((run m a e s t x).an + (2 * m + 1) * m) * a = (run m a e s t x).an * a + (2 * m + 1) * m * a by ring]

/-- The bands `J_t` and `J_{t+1}` have more than `Ka` places between them if `⌊c/a⌋ > (K+1)t + (m+5)K`. -/
theorem bands_apart {m a e s : ℤ} (hs : 0 ≤ s) (ha : 0 < a) (t : ℕ)
    (he : (2 * m + 2) * t + (m + 5) * (2 * m + 1) + 1 < e) :
    (t + 1) * (e * a + s) + a * (t * (2 * m + 2) + (m + 3) * (2 * m + 1) + 1) + (2 * m + 1) * a <
      (t + 2) * (e * a + s) - a * (2 * m + 1) := by
  have := Int.mul_lt_mul_of_pos_right he ha
  linarith [show ((2 * m + 2) * t + (m + 5) * (2 * m + 1) + 1) * a =
    a * (t * (2 * m + 2) + (m + 3) * (2 * m + 1) + 1) + (2 * m + 1) * a + a * (2 * m + 1) by ring,
    show ((t : ℤ) + 2) * (e * a + s) = (t + 1) * (e * a + s) + e * a + s by ring]

/-- **The visits do not overlap**: in each column, the change by turn `t` ends more than `K` places before the anchor
of turn `t + 1`. -/
theorem no_overlap {m a e s : ℤ} (hm : 2 ≤ m) (hs : 0 ≤ s) (hs' : s < a) (t : ℕ)
    (he : (2 * m + 2) * t + (m + 3) * (2 * m + 1) ≤ e) {x : ℤ} (h0 : 0 ≤ x) (h1 : x < a) :
    (run m a e s t x).an + (2 * m + 1) * m + (2 * m + 1) < (run m a e s (t + 1) x).an := by
  obtain ⟨-, -, -, b1, -⟩ := run_inv (e := e) hm hs hs' t x h0 h1
  obtain ⟨-, -, c0, -⟩ := run_inv (e := e) hm hs hs' (t + 1) x h0 h1
  have := dsum_gap (e := e) hs hs' t h0 h1
  rw [show (m + 3) * (2 * m + 1) = (2 * m + 1) * m + 6 * m + 3 by ring] at he
  omega

/-- The type that turn `t` leaves is the type before turn `t + 1`. -/
theorem type_kept {m a e s : ℤ} (hm : 2 ≤ m) (hs : 0 ≤ s) (hs' : s < a) (t : ℕ) {x : ℤ} (h0 : 0 ≤ x) (h1 : x < a) :
    ∃ z, (run m a e s (t + 1) x).an = (run m a e s t x).an + final (run m a e s t x).st + (2 * m + 1) * z := by
  obtain ⟨-, hε, -, -, z, hz⟩ := run_inv (e := e) hm hs hs' t x h0 h1
  obtain ⟨z', hz'⟩ := del_mod (m := m) hε (run m a e s t (prv a s x)).st
  exact ⟨z' - z, by simp only [run]; linear_combination hz' - hz⟩

/-- A dead particle stays dead and does not change the sign. An alive visitor of class O leaves the sign `-1`,
one of class S leaves the sign `1`. -/
theorem visit_sg (m a e s : ℤ) (t : ℕ) (x : ℤ) :
    ((run m a e s t (prv a s x)).st = .zero →
      (run m a e s (t + 1) x).st = .zero ∧ (run m a e s (t + 1) x).sg = (run m a e s t x).sg) ∧
    (∀ i, (run m a e s t (prv a s x)).st = .O i → (run m a e s (t + 1) x).sg = -1) ∧
    (∀ i u, (run m a e s t (prv a s x)).st = .S i u → (run m a e s (t + 1) x).sg = 1) := by
  refine ⟨fun h => ?_, fun i h => ?_, fun i u h => ?_⟩ <;> simp only [run, h, next, change]
  exact ⟨trivial, trivial⟩

/-- **The orbits behave in the same way**: columns in the same block of length `d`, `d ∣ a`, `d ∣ s`, have the same
states, anchors and signs. -/
theorem run_block {m a e s d : ℤ} (hd : 0 < d) (ha : d ∣ a) (hs : d ∣ s) : ∀ (t : ℕ) (x x' : ℤ), x / d = x' / d →
    run m a e s t x = run m a e s t x' := by
  obtain ⟨A, rfl⟩ := ha
  obtain ⟨S, rfl⟩ := hs
  have lt : ∀ x, x < d * S ↔ x / d < S := fun x => by rw [Int.ediv_lt_iff_lt_mul hd, mul_comm]
  have dl : ∀ x x', x / d = x' / d → dly e (d * S) x = dly e (d * S) x' := fun x x' h => by
    unfold dly; simp only [lt, h]
  have pr : ∀ x x', x / d = x' / d → prv (d * A) (d * S) x / d = prv (d * A) (d * S) x' / d := fun x x' h => by
    unfold prv; simp only [lt, h]
    split_ifs
    · rw [show x - d * S + d * A = x + d * (A - S) by ring, show x' - d * S + d * A = x' + d * (A - S) by ring,
        Int.add_mul_ediv_left _ _ (by omega), Int.add_mul_ediv_left _ _ (by omega), h]
    · rw [show x - d * S = x + d * (-S) by ring, show x' - d * S = x' + d * (-S) by ring,
        Int.add_mul_ediv_left _ _ (by omega), Int.add_mul_ediv_left _ _ (by omega), h]
  intro t
  induction t with
  | zero => intro x x' h; simp only [run, dl x x' h]
  | succ t ih => intro x x' h; simp only [run, dl x x' h, ih x x' h, ih _ _ (pr x x' h)]

end

end Subtr035

#print axioms Subtr035.visit_types
#print axioms Subtr035.visit_band
#print axioms Subtr035.bands_apart
#print axioms Subtr035.no_overlap
#print axioms Subtr035.type_kept
#print axioms Subtr035.visit_sg
#print axioms Subtr035.run_block
