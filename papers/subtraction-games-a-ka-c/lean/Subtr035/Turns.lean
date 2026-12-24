import Subtr035.Columns

/-!
# Turns and particles (Section 5 of the paper)

The columns are the classes `x = 0, …, a-1`, and `c = ea + s`. The particle that is in the column `x` in turn `t+1`
was in the column `prv a s x` in turn `t`. We record the data by columns:
`(run m a e s t x).st`, `.an`, `.sg` are the state left in the column `x` in turn `t`, its anchor and the sign of the
column after this visit.
-/

namespace Subtr035

/-- The state of Lemma 7 for the type `P`, `0 ≤ P ≤ k`. -/
def startSt (m P : ℤ) : St :=
  if P = 0 ∨ P = 2 * m - 1 then .zero else if P % 2 = 1 then .O (m - 1 - P / 2) else .S (m + 1 - P / 2) 0

/-- The anchor of Lemma 7, in coordinates in which the input starts at 0. -/
def startAn (m P : ℤ) : ℤ := if P = 0 ∨ P % 2 = 1 then P else P - (2 * m + 1)

/-- The sign after turn 0. -/
def startSg (P : ℤ) : ℤ := if P % 2 = 1 then -1 else 1

/-- The shift `δ` of the table of Lemma 6. For the state `0` it is `1` for `ε = 1` and `k` for `ε = -1`. -/
def del (m ε : ℤ) : St → ℤ
  | .zero => if ε = 1 then 1 else 2 * m
  | X => shift m ε X

structure Vis where
  st : St
  an : ℤ
  sg : ℤ

def run (m a e s : ℤ) : ℕ → ℤ → Vis
  | 0, x =>
    let P := (2 * m - dly e s x) % (2 * m + 1)
    ⟨startSt m P, dly e s x + startAn m P, startSg P⟩
  | t + 1, x =>
    let w := run m a e s t (prv a s x)
    let ε := (run m a e s t x).sg
    ⟨next m ε w.st, w.an + dly e s x + del m ε w.st, change ε w.st⟩

/-- `E_t`: the sum of the delays of the particle that is in the column `x` in turn `t`, over the turns `0, …, t`. -/
def dsum (a e s : ℤ) : ℕ → ℤ → ℤ
  | 0, x => dly e s x
  | t + 1, x => dsum a e s t (prv a s x) + dly e s x

/-! ### Lemma 6 and Lemma 7 in the form in which they are used -/

theorem del_bd {m ε : ℤ} (hm : 2 ≤ m) (X : St) : 1 ≤ del m ε X ∧ del m ε X ≤ 2 * m + 2 := by
  cases X <;> simp only [del, shift] <;> split_ifs <;> omega

theorem del_mod {m ε : ℤ} (hε : ε = 1 ∨ ε = -1) (X : St) : ∃ z, del m ε X = ε + (2 * m + 1) * z := by
  rcases hε with rfl | rfl <;> cases X <;> simp only [del, shift, if_true, show (-1 : ℤ) ≠ 1 by decide, if_false]
  · exact ⟨0, by ring⟩
  · exact ⟨1, by ring⟩
  · exact ⟨0, by ring⟩
  all_goals exact ⟨1, by ring⟩

theorem final_mod {m ε : ℤ} (hε : ε = 1 ∨ ε = -1) (X : St) :
    ∃ z, final (next m ε X) + del m ε X = final X + change ε X + (2 * m + 1) * z := by
  rcases hε with rfl | rfl <;> cases X <;>
    simp only [del, shift, next, change, if_true, show (-1 : ℤ) ≠ 1 by decide, if_false]
  · exact ⟨0, by simp only [final]; ring⟩
  · refine ⟨1, ?_⟩; split_ifs with h <;> simp only [final] <;> omega
  · exact ⟨0, by simp only [final]; ring⟩
  · exact ⟨1, by simp only [final]; ring⟩
  · exact ⟨1, by simp only [final]; ring⟩
  · split_ifs with h
    · exact ⟨0, by simp only [final]; omega⟩
    · exact ⟨1, by simp only [final]; ring⟩

theorem change_sg {ε : ℤ} (hε : ε = 1 ∨ ε = -1) (X : St) : change ε X = 1 ∨ change ε X = -1 := by
  cases X <;> simp [change, hε]

theorem val_del {m ε w : ℤ} (hm : 2 ≤ m) (hε : ε = 1 ∨ ε = -1) (X : St) :
    val m (next m ε X) (w - del m ε X) = val m (next m ε X) (w - shift m ε X) := by
  cases X with
  | zero =>
    obtain ⟨z, hz⟩ := del_mod (m := m) hε .zero
    simp only [next, val_zero (show 0 ≤ m by omega), hz, shift]
    exact typ_congr (-z) (by ring)
  | O i => rfl
  | S i u => rfl

/-- Lemma 6 with a column that is known from `B ≤ A` on. -/
theorem lemma6' {m ε A B hi : ℤ} {X : St} {G u : ℤ → ℕ} (hm : 2 ≤ m) (hX : X.Valid m) (hε : ε = 1 ∨ ε = -1)
    (hBA : B ≤ A) (hG : Rec m G u B hi) (hu : ∀ y, B ≤ y → y ≤ hi → u y = val m X (y - A))
    (hb : ∀ y, B - 2 * m ≤ y → y < B → G y = typ m ε (y - A)) :
    ∀ y, B - 2 * m ≤ y → y ≤ hi → G y = val m (next m ε X) (y - (A + del m ε X)) := by
  have e : ∀ y, val m (next m ε X) (y - (A + del m ε X)) = val m (next m ε X) (y - A - shift m ε X) := fun y => by
    rw [show y - (A + del m ε X) = y - A - del m ε X by ring, val_del hm hε]
  refine unique (A := B) (u := u) (by omega) ?_ hG ?_
  · intro y h1 h2
    rw [hb y h1 h2, e, val_hist hm hε (by omega)]
  · intro y h1 h2
    rw [hu y h1 h2, e, e, e]
    by_cases hy : y < A
    · rw [val_hist hm hε (by omega), val_hist hm hε (by omega), val_hist hm hε (by omega), val_neg (by omega) (by omega),
        show y - 1 - A = y - A - 1 by ring, show y - 2 * m - A = y - A - 2 * m by ring]
      refine lemma5_typ (by omega) ⟨0, ?_⟩
      rcases hε with rfl | rfl <;> simp
    · rw [show y - 1 - A = y - A - 1 by ring, show y - 2 * m - A = y - A - 2 * m by ring,
        show y - A - 1 - shift m ε X = y - A - shift m ε X - 1 by ring,
        show y - A - 2 * m - shift m ε X = y - A - shift m ε X - 2 * m by ring]
      exact val_step hm hX hε (by omega)

/-- Lemma 7 in one statement. -/
theorem lemma7 {m P hi : ℤ} {G u : ℤ → ℕ} (hm : 2 ≤ m) (h0 : 0 ≤ P) (hP : P ≤ 2 * m) (hG : Rec m G u 0 hi)
    (hu : ∀ y, 0 ≤ y → y ≤ hi → u y = typ m (2 * m) y) (hb : ∀ y, -(2 * m) ≤ y → y < 0 → G y = typ m P y) :
    ∀ y, -(2 * m) ≤ y → y ≤ hi → G y = val m (startSt m P) (y - startAn m P) := by
  by_cases h : P = 0 ∨ P = 2 * m - 1
  · rw [startSt, if_pos h, startAn, if_pos (by omega)]
    exact lemma7_zero hm h hG hu hb
  rw [startSt, if_neg h]
  by_cases h1 : P % 2 = 1
  · obtain ⟨t, rfl⟩ : ∃ t, P = 2 * t + 1 := ⟨P / 2, by omega⟩
    rw [if_pos h1, startAn, if_pos (Or.inr h1), show (2 * t + 1) / 2 = t by omega]
    exact lemma7_O hm (by omega) (by omega) hG hu hb
  · obtain ⟨t, rfl⟩ : ∃ t, P = 2 * t := ⟨P / 2, by omega⟩
    rw [if_neg h1, startAn, if_neg (by omega), show 2 * t / 2 = t by omega]
    exact lemma7_S hm (by omega) (by omega) hG hu hb

theorem start_valid {m P : ℤ} (hm : 2 ≤ m) (h0 : 0 ≤ P) (hP : P ≤ 2 * m) : (startSt m P).Valid m := by
  unfold startSt; split_ifs <;> simp only [St.Valid] <;> omega

theorem startAn_bd {m P : ℤ} (h0 : 0 ≤ P) (hP : P ≤ 2 * m) : -(2 * m) ≤ startAn m P ∧ startAn m P ≤ 2 * m := by
  unfold startAn; split_ifs <;> omega

theorem startAn_mod (m P : ℤ) : ∃ z, startAn m P = P + (2 * m + 1) * z := by
  unfold startAn; split_ifs
  · exact ⟨0, by ring⟩
  · exact ⟨-1, by ring⟩

/-- After turn 0 the type of the column is the type of its input plus the sign. -/
theorem start_final {m P : ℤ} : ∃ z, startAn m P + final (startSt m P) = 2 * m + startSg P + (2 * m + 1) * z := by
  unfold startAn startSt startSg
  by_cases h : P = 0
  · subst h; exact ⟨-1, by simp [final]⟩
  · by_cases h1 : P % 2 = 1
    · refine ⟨0, ?_⟩
      split_ifs <;> simp only [final] <;> omega
    · refine ⟨-1 + 0, ?_⟩
      split_ifs <;> simp only [final] <;> omega

/-! ### The invariant -/

theorem dsum_eq {a e s : ℤ} (hs : 0 ≤ s) (hs' : s < a) : ∀ (t : ℕ) (x : ℤ), 0 ≤ x → x < a →
    ∃ r, dsum a e s t x * a + x = (t + 1) * (e * a + s) + r ∧ 0 ≤ r ∧ r < a := by
  intro t
  induction t with
  | zero =>
    intro x h0 h1
    exact ⟨prv a s x, by simp only [dsum]; rw [dly_eq]; push_cast; ring, prv_mem hs hs' h0 h1⟩
  | succ t ih =>
    intro x h0 h1
    obtain ⟨p0, p1⟩ := prv_mem hs hs' h0 h1
    obtain ⟨r, hr, h⟩ := ih (prv a s x) p0 p1
    refine ⟨r, ?_, h⟩
    simp only [dsum]; push_cast
    linear_combination hr + dly_eq a e s x

/-- In each column, consecutive visits start at a distance at least `e = ⌊c/a⌋`. -/
theorem dsum_gap {a e s : ℤ} (hs : 0 ≤ s) (hs' : s < a) (t : ℕ) {x : ℤ} (h0 : 0 ≤ x) (h1 : x < a) :
    dsum a e s t x + e ≤ dsum a e s (t + 1) x := by
  obtain ⟨r, hr, r0, r1⟩ := dsum_eq (e := e) hs hs' t x h0 h1
  obtain ⟨r', hr', r0', r1'⟩ := dsum_eq (e := e) hs hs' (t + 1) x h0 h1
  by_contra h
  have := Int.mul_le_mul_of_nonneg_right (show dsum a e s (t + 1) x + 1 ≤ dsum a e s t x + e by omega) (show 0 ≤ a by omega)
  push_cast at hr'
  have h3 : (dsum a e s t x + e) * a - (dsum a e s (t + 1) x + 1) * a = r - r' - s - a := by linear_combination hr - hr'
  omega

/-- States, signs and anchors, without the game. -/
theorem run_inv {m a e s : ℤ} (hm : 2 ≤ m) (hs : 0 ≤ s) (hs' : s < a) : ∀ (t : ℕ) (x : ℤ), 0 ≤ x → x < a →
    (run m a e s t x).st.Valid m ∧ ((run m a e s t x).sg = 1 ∨ (run m a e s t x).sg = -1) ∧
    dsum a e s t x - 2 * m ≤ (run m a e s t x).an ∧
    (run m a e s t x).an ≤ dsum a e s t x + 2 * m + (2 * m + 2) * t ∧
    ∃ z, (run m a e s t x).an + final (run m a e s t x).st =
      (run m a e s t (prv a s x)).an + dly e s x + (run m a e s t x).sg + (2 * m + 1) * z := by
  intro t
  induction t with
  | zero =>
    intro x h0 h1
    have key : ∀ x, 0 ≤ (2 * m - dly e s x) % (2 * m + 1) ∧ (2 * m - dly e s x) % (2 * m + 1) ≤ 2 * m := fun x =>
      ⟨Int.emod_nonneg _ (by omega), by
        have := Int.emod_lt_of_pos (2 * m - dly e s x) (show 0 < 2 * m + 1 by omega); omega⟩
    simp only [run, dsum]
    obtain ⟨p0, p1⟩ := key x
    obtain ⟨b0, b1⟩ := startAn_bd p0 p1
    refine ⟨start_valid hm p0 p1, by unfold startSg; split_ifs <;> simp, by omega, by push_cast; omega, ?_⟩
    obtain ⟨z1, h2⟩ := start_final (m := m) (P := (2 * m - dly e s x) % (2 * m + 1))
    obtain ⟨z2, h3⟩ := startAn_mod m ((2 * m - dly e s (prv a s x)) % (2 * m + 1))
    have h4 := Int.mul_ediv_add_emod (2 * m - dly e s (prv a s x)) (2 * m + 1)
    exact ⟨z1 - z2 + (2 * m - dly e s (prv a s x)) / (2 * m + 1), by linear_combination h2 - h3 - h4⟩
  | succ t ih =>
    intro x h0 h1
    obtain ⟨p0, p1⟩ := prv_mem hs hs' h0 h1
    obtain ⟨-, hε, -, -, z0, hz0⟩ := ih x h0 h1
    obtain ⟨v1, hε1, b1, b2, z1, hz1⟩ := ih (prv a s x) p0 p1
    have hd := del_bd (m := m) (ε := (run m a e s t x).sg) hm (run m a e s t (prv a s x)).st
    simp only [run, dsum]
    refine ⟨next_valid v1, change_sg hε _, by omega, ?_, ?_⟩
    · push_cast
      rw [show (2 * m + 2) * ((t : ℤ) + 1) = (2 * m + 2) * t + (2 * m + 2) by ring]; omega
    · obtain ⟨z2, hz2⟩ := final_mod (m := m) hε (run m a e s t (prv a s x)).st
      obtain ⟨z3, hz3⟩ := del_mod (m := m) hε1 (run m a e s t (prv a s (prv a s x))).st
      exact ⟨z2 - z3 + z1, by linear_combination hz2 - hz3 + hz1⟩

/-- **Section 5.** If `e = ⌊c/a⌋` is at least `(K+1)t + (m+3)K`, then from the `k` places before the start of turn `t`
up to the start of turn `t + 1` the column `x` is the state `(run t x).st` with the anchor `(run t x).an`. -/
theorem turns {m a e s : ℕ} {g : ℕ → ℕ} (hm : 2 ≤ m) (hs : s < a) (hg : IsGrundy {a, 2 * m * a, e * a + s} g) :
    ∀ t : ℕ, (2 * m + 2) * t + (m + 3) * (2 * m + 1) ≤ e → ∀ x : ℤ, 0 ≤ x → x < a → ∀ y : ℤ,
      dsum a e s t x - 2 * m ≤ y → y < dsum a e s (t + 1) x →
      col g a x y = val m (run m a e s t x).st (y - (run m a e s t x).an) := by
  have hm' : (2 : ℤ) ≤ m := by exact_mod_cast hm
  have hs0 : (0 : ℤ) ≤ s := by positivity
  have hs1 : (s : ℤ) < a := by exact_mod_cast hs
  have dl : ∀ x, (e : ℤ) ≤ dly e s x ∧ dly e s x ≤ e + 1 := fun x => by unfold dly; split_ifs <;> omega
  intro t
  induction t with
  | zero =>
    intro he x h0 h1 y hy1 hy2
    have he' : 2 * (m : ℤ) ≤ e := by
      have : (2 * m + 2) * 0 + (m + 3) * (2 * m + 1) = 2 * (m * m) + 7 * m + 3 := by ring
      rw [this] at he; push_cast at *; omega
    simp only [dsum] at hy1 hy2
    obtain ⟨p0, p1⟩ := prv_mem hs0 hs1 h0 h1
    have hP : 0 ≤ (2 * (m : ℤ) - dly e s x) % (2 * m + 1) ∧ (2 * (m : ℤ) - dly e s x) % (2 * m + 1) ≤ 2 * m :=
      ⟨Int.emod_nonneg _ (by omega), by
        have := Int.emod_lt_of_pos (2 * (m : ℤ) - dly e s x) (show 0 < 2 * (m : ℤ) + 1 by omega); omega⟩
    have hd := dl x
    have := lemma7 (m := m) (P := (2 * (m : ℤ) - dly e s x) % (2 * m + 1)) (hi := dly e s (prv a s x) - 1)
      (G := fun w => col g a x (dly e s x + w)) (u := fun w => col g a (prv a s x) w) hm' hP.1 hP.2
      (fun w w0 w1 => by
        have := col_rec hg h0 (show 0 ≤ dly e s x + w by omega)
        dsimp only; rw [this]; congr 1 <;> (congr 1; ring))
      (fun w w0 w1 => col_start (by omega) hg hs p0 p1 w w0 (by omega))
      (fun w w0 w1 => by
        show col g a x (dly e s x + w) = _
        rw [col_start (by omega) hg hs h0 h1 _ (by omega) (by omega)]
        have h4 := Int.mul_ediv_add_emod (2 * (m : ℤ) - dly e s x) (2 * m + 1)
        exact typ_congr (-((2 * (m : ℤ) - dly e s x) / (2 * m + 1))) (by linear_combination h4))
      (y - dly e s x) (by omega) (by omega)
    simp only [run]
    rw [show dly (e : ℤ) s x + (y - dly e s x) = y by ring] at this
    rw [this]; congr 1; ring
  | succ t ih =>
    intro he x h0 h1 y hy1 hy2
    have he0 : (2 * m + 2) * t + (m + 3) * (2 * m + 1) ≤ e := by
      rw [show (2 * m + 2) * (t + 1) = (2 * m + 2) * t + (2 * m + 2) by ring] at he; omega
    have he' : (2 * (m : ℤ) + 2) * t + (2 * m + 1) * m + 6 * m + 3 ≤ e := by
      have : (2 * m + 2) * t + (m + 3) * (2 * m + 1) = (2 * m + 2) * t + (2 * m + 1) * m + 6 * m + 3 := by ring
      rw [this] at he0; exact_mod_cast he0
    have n0 : 0 ≤ (2 * (m : ℤ) + 2) * t := by positivity
    have o0 : 0 ≤ (2 * (m : ℤ) + 1) * m := by positivity
    obtain ⟨p0, p1⟩ := prv_mem hs0 hs1 h0 h1
    obtain ⟨v0, hε, b0, b1, z0, hz0⟩ := run_inv (e := e) hm' hs0 hs1 t x h0 h1
    obtain ⟨v1, -, c0, c1, -⟩ := run_inv (e := e) hm' hs0 hs1 t (prv a s x) p0 p1
    have gap := dsum_gap (e := e) hs0 hs1 t h0 h1
    have pos : (e : ℤ) ≤ dsum a e s (t + 1) x := by
      obtain ⟨r, hr, r0, r1⟩ := dsum_eq (e := e) hs0 hs1 t x h0 h1
      have : 0 ≤ dsum a e s t x := by
        by_contra hneg
        have h5 := Int.mul_le_mul_of_nonneg_right (show dsum a e s t x ≤ -1 by omega) (show 0 ≤ (a : ℤ) by omega)
        have h6 : (0 : ℤ) ≤ (t + 1) * (e * a + s) := by positivity
        omega
      omega
    have hD : dsum a e s (t + 1) x = dsum a e s t (prv a s x) + dly e s x := rfl
    have hD2 : dsum a e s (t + 1 + 1) x = dsum a e s (t + 1) (prv a s x) + dly e s x := rfl
    have := lemma6' (m := m) (ε := (run m a e s t x).sg) (A := (run m a e s t (prv a s x)).an + dly e s x)
      (B := dsum a e s (t + 1) x - 2 * m) (hi := dsum a e s (t + 1 + 1) x - 1) (X := (run m a e s t (prv a s x)).st)
      (G := col g a x) (u := fun y => col g a (prv a s x) (y - dly e s x)) hm' v1 hε (by omega)
      (fun w w0 w1 => col_rec hg h0 (by omega))
      (fun w w0 w1 => by
        show col g a (prv a s x) (w - dly e s x) = _
        rw [ih he0 (prv a s x) p0 p1 _ (by omega) (by omega)]; congr 1; ring)
      (fun w w0 w1 => by
        rw [ih he0 x h0 h1 w (by omega) (by omega), val_final hm' v0 (by omega)]
        exact typ_congr (-z0) (by linear_combination -hz0))
      y (by omega) (by omega)
    rw [this]; rfl

end Subtr035

#print axioms Subtr035.turns
#print axioms Subtr035.run_inv
