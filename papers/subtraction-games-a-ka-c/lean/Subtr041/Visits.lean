import Subtr041.LastHit

/-!
# The last difference of one visit

The visit of `w` in turn `t + 1`, `E = t + 1`. `X` is the state before the visit, `ε` the sign of the column. The place
`z` is measured from the input anchor plus `δ`. For each survivor: the particles in the table of Theorem 1, and the
numbers `C_w` of the table.
-/

namespace Subtr041

open Subtr035

/-- Row 1 and row 2 of the table: class S survives. `l` is the largest life in class S. -/
def selS (m a j s : ℤ) (E l : ℕ) (w : ℤ) : Prop :=
  ¬ clO m a j s w ∧ if l ≤ E then Hit m a j s E w else life m a j s w = l

def cS (m a j s : ℤ) (E l : ℕ) (w : ℤ) : ℤ :=
  if l ≤ E then 2 * l - 2 * m - 2 + E + loss m a j s (E - 1) w * (2 * m - 1)
  else E * (2 * m + 2) - 2 * m - 1 + if m = 2 then 4 else 0

/-- Row 3: class O survives. -/
def selO (m a j s : ℤ) (E : ℕ) (w : ℤ) : Prop := clO m a j s w ∧ Hit m a j s E w

def cO (m a j s : ℤ) (E : ℕ) (w : ℤ) : ℤ := E * (2 * m) - 2 * (life m a j s w - loss m a j s (E - 1) w)

/-- Row 4: no class survives. -/
def cN (m a j s : ℤ) (E : ℕ) (w : ℤ) : ℤ :=
  if clO m a j s w then E * (2 * m) - 2 else life m a j s w * (2 * m + 1) + E - 2 * (2 * m) - 1

section
variable {m a e s q j : ℤ}

/-- All particles of class S with a positive life have the same life. -/
theorem life_S_eq (_ : 0 ≤ j) (h1 : j ≤ 2 * m) {w w' : ℤ} (c : ¬ clO m a j s w) (c' : ¬ clO m a j s w')
    (h : 0 < life m a j s w) (h' : 0 < life m a j s w') : life m a j s w = life m a j s w' := by
  unfold life at *
  rw [if_neg c] at *; rw [if_neg c'] at *
  unfold clO dd at *
  split_ifs at * <;> omega

variable (hm : 2 ≤ m) (hs : 0 ≤ s) (hs' : s < a) (he : e = (2 * m + 1) * q + j) (h0 : 0 ≤ j) (h1 : j ≤ 2 * m)
include hm hs hs' he h0 h1

theorem loss_bd (t : ℕ) (w : ℤ) (al : loss m a j s t w < life m a j s w) : 0 ≤ loss m a j s t w ∧ loss m a j s t w ≤ t := by
  obtain ⟨x0, x1⟩ := col_mem hs hs' t w
  obtain ⟨⟨b0, b1⟩, -⟩ := lemmaA (e := e) hm hs hs' t _ x0 x1
  rw [lemma4 hm hs hs' he h0 h1] at b0 b1
  unfold loss at al ⊢; split_ifs at al ⊢ <;> omega

theorem dead_iff (t : ℕ) (w : ℤ) : (run m a e s t (vcol a s t w)).st = .zero ↔ ¬ loss m a j s t w < life m a j s w := by
  rw [← alive_iff hm hs hs' he h0 h1]; simp

theorem hit_iff {t : ℕ} {w : ℤ} (al : loss m a j s t w < life m a j s w) :
    Hit m a j s (t + 1) w ↔ (clO m a j s w ↔ (run m a e s t (vcol a s (t + 1) w)).sg = 1) := by
  have := loss_step hm hs hs' he h0 h1 al
  unfold Hit; rw [Nat.add_sub_cancel, this]
  split_ifs with h <;> simp [h]

omit hm he h0 h1 in
/-- The sign after the visit. -/
theorem sg_visit (t : ℕ) (w : ℤ) : (run m a e s (t + 1) (vcol a s (t + 1) w)).sg =
    change (run m a e s t (vcol a s (t + 1) w)).sg (run m a e s t (vcol a s t w)).st := by
  simp only [run]; rw [prv_col hs hs']

/-! ### Class S survives -/

section
variable {t l : ℕ} (hl : ∀ w, ¬ clO m a j s w → life m a j s w ≤ l) (hl' : ∃ w, ¬ clO m a j s w ∧ life m a j s w = l)
  (hlt : l ≤ t + 2) {w : ℤ} (hsg : (run m a e s (t + 1) (vcol a s (t + 1) w)).sg = 1)
include hl hl' hlt hsg

theorem S_visit (z : ℤ) :
    (val m (next m (run m a e s t (vcol a s (t + 1) w)).sg (run m a e s t (vcol a s t w)).st)
        (z + 1 - del m (run m a e s t (vcol a s (t + 1) w)).sg (run m a e s t (vcol a s t w)).st) ≠
      val m (run m a e s t (vcol a s t w)).st z →
      loss m a j s t w < life m a j s w ∧ selS m a j s (t + 1) l w ∧ Dlt m a j s t w + z ≤ cS m a j s (t + 1) l w) := by
  intro hne
  rw [sg_visit hs hs'] at hsg
  by_cases al : loss m a j s t w < life m a j s w
  swap
  · rw [(dead_iff hm hs hs' he h0 h1 t w).2 al] at hne hsg
    simp only [change] at hsg
    simp [hsg, next, del] at hne
  refine ⟨al, ?_⟩
  have hst := state_alive hm hs hs' he h0 h1 al
  have hh := hit_iff hm hs hs' he h0 h1 al
  obtain ⟨f0, f1⟩ := loss_bd hm hs hs' he h0 h1 t w al
  by_cases c : clO m a j s w
  · rw [hst, if_pos c] at hsg; simp [change] at hsg
  rw [if_neg c] at hst
  have hlw := hl w c
  obtain ⟨w', c', hw'⟩ := hl'
  have hll : life m a j s w = l := by rw [← hw']; exact life_S_eq h0 h1 c c' (by omega) (by omega)
  obtain ⟨-, hε, -⟩ := run_inv (e := e) hm hs hs' t _ (col_mem hs hs' (t + 1) w).1 (col_mem hs hs' (t + 1) w).2
  obtain ⟨-, hlm⟩ := life_bd (a := a) (s := s) hm h0 h1 w
  unfold selS cS Dlt
  rw [if_neg c, Nat.add_sub_cancel, hll]
  rw [hst, hll] at hne
  rw [hll] at al hlm
  by_cases hE : l ≤ t + 1
  · rw [show min m (m + 1 - (l : ℤ) + t) = m by omega] at hne
    rw [if_pos hE, if_pos hE]
    rcases hε with hε | hε
    · exfalso; rw [hε] at hne
      simp only [next, del, shift, if_true] at hne
      rw [show min (m - (m + 1 - (l : ℤ) + loss m a j s t w) + 1) (m - (m + 1 - (l : ℤ) + loss m a j s t w)) =
        m - (m + 1 - (l : ℤ) + loss m a j s t w) by omega, show z + 1 - 1 = z by ring] at hne
      exact hne rfl
    · refine ⟨⟨c, hh.2 (by rw [hε]; simp [c])⟩, ?_⟩
      rw [hε] at hne
      have hz : z ≤ 0 := by
        by_contra hz
        refine hne ?_
        have := s0_eq (i := m + 1 - (l : ℤ) + loss m a j s t w) (z := z) hm (by omega) (by omega) (by omega)
        simpa only [del, shift, show (-1 : ℤ) ≠ 1 by decide, if_false] using this
      push_cast; linarith
  · have hlt' : (l : ℤ) = t + 2 := by omega
    rw [show min m (m + 1 - (l : ℤ) + t) = m - 1 by omega] at hne
    rw [if_neg hE, if_neg hE]
    refine ⟨⟨c, rfl⟩, ?_⟩
    have hz : z ≤ if m = 2 then 2 * m + 2 else (2 * m + 1) * (m - 1 - (m + 1 - (l : ℤ) + loss m a j s t w)) +
        2 * (m + 1 - (l : ℤ) + loss m a j s t w) := by
      by_contra hz
      refine hne ?_
      rcases hε with hε | hε <;> rw [hε]
      · have := s1p_eq (i := m + 1 - (l : ℤ) + loss m a j s t w) (z := z) hm (by omega) (by omega) (by omega)
        simp only [next, del, shift, if_true]
        rw [show min (m - 1 - (m + 1 - (l : ℤ) + loss m a j s t w) + 1) (m - (m + 1 - (l : ℤ) + loss m a j s t w)) =
          m - (m + 1 - (l : ℤ) + loss m a j s t w) by omega, show z + 1 - 1 = z by ring]
        exact this
      · have := s1m_eq (i := m + 1 - (l : ℤ) + loss m a j s t w) (z := z) hm (by omega) (by omega) (by omega)
        simp only [next, del, shift, show (-1 : ℤ) ≠ 1 by decide, if_false]
        rw [if_neg (by omega), show min (m - 1 - (m + 1 - (l : ℤ) + loss m a j s t w)) (m - (m + 1 - (l : ℤ) + loss m a j s t w) - 1) =
          m - 1 - (m + 1 - (l : ℤ) + loss m a j s t w) by omega]
        exact this
    rw [hlt'] at hz ⊢
    push_cast
    split_ifs at hz ⊢ with h2
    · subst h2
      have t0 : (t : ℤ) = 0 := by omega
      rw [show loss 2 a j s t w = 0 by omega, t0]; omega
    · linarith [show (2 * m + 1) * (m - 1 - (m + 1 - ((t : ℤ) + 2) + loss m a j s t w)) =
        (2 * m + 1) * t - (2 * m + 1) * loss m a j s t w by ring,
        show loss m a j s t w * (2 * m - 1) = (2 * m + 1) * loss m a j s t w - 2 * loss m a j s t w by ring,
        show ((t : ℤ) + 1) * (2 * m + 2) = (2 * m + 1) * t + t + 2 * m + 2 by ring]

/-- The converse: at the place given by the table there is a difference. -/
theorem S_sel (h : selS m a j s (t + 1) l w) (hpos : 1 ≤ l) :
    loss m a j s t w < life m a j s w ∧ ∃ z, 0 ≤ z ∧ z ≤ (2 * m + 1) * m + 2 * m + 2 ∧
      cS m a j s (t + 1) l w = Dlt m a j s t w + z ∧
      val m (next m (run m a e s t (vcol a s (t + 1) w)).sg (run m a e s t (vcol a s t w)).st)
        (z + 1 - del m (run m a e s t (vcol a s (t + 1) w)).sg (run m a e s t (vcol a s t w)).st) ≠
      val m (run m a e s t (vcol a s t w)).st z := by
  obtain ⟨c, h⟩ := h
  have o0 : 0 ≤ (2 * m + 1) * m := by positivity
  have hlw := hl w c
  obtain ⟨-, hlm⟩ := life_bd (a := a) (s := s) hm h0 h1 w
  have hε := (run_inv (e := e) hm hs hs' t _ (col_mem hs hs' (t + 1) w).1 (col_mem hs hs' (t + 1) w).2).2.1
  by_cases hE : l ≤ t + 1
  · rw [if_pos hE] at h
    have h' := h; obtain ⟨-, h'⟩ := h'; rw [Nat.add_sub_cancel] at h'
    have al := ((loss_succ hm hs hs' he h0 h1 t w).2 h').1
    refine ⟨al, 0, le_rfl, by omega, ?_⟩
    obtain ⟨f0, f1⟩ := loss_bd hm hs hs' he h0 h1 t w al
    obtain ⟨w', c', hw'⟩ := hl'
    have hll : life m a j s w = l := by rw [← hw']; exact life_S_eq h0 h1 c c' (by omega) (by omega)
    have hst := state_alive hm hs hs' he h0 h1 al
    have hs2 := (hit_iff hm hs hs' he h0 h1 al).1 h
    simp only [c, false_iff] at hs2
    rw [if_neg c, hll, show min m (m + 1 - (l : ℤ) + t) = m by omega] at hst
    constructor
    · unfold cS Dlt; rw [if_pos hE, if_neg c, Nat.add_sub_cancel, hll]; push_cast; ring
    · rw [show (run m a e s t (vcol a s (t + 1) w)).sg = -1 by omega, hst]
      rw [hll] at al
      have := s0_ne (m := m) (X := .S (m + 1 - (l : ℤ) + loss m a j s t w) (m - (m + 1 - (l : ℤ) + loss m a j s t w))) hm
        (by simp only [St.Valid]; omega) (next m (-1) (.S (m + 1 - (l : ℤ) + loss m a j s t w) (m - (m + 1 - (l : ℤ) + loss m a j s t w))))
      simpa only [del, shift, show (-1 : ℤ) ≠ 1 by decide, if_false] using this
  · rw [if_neg hE] at h
    have hlt' : (l : ℤ) = t + 2 := by omega
    have fb : 0 ≤ loss m a j s t w ∧ loss m a j s t w ≤ t := by
      obtain ⟨x0, x1⟩ := col_mem hs hs' t w
      obtain ⟨⟨b0, b1⟩, -⟩ := lemmaA (e := e) hm hs hs' t _ x0 x1
      rw [lemma4 hm hs hs' he h0 h1] at b0 b1
      unfold loss; rw [if_neg c]; omega
    obtain ⟨f0, f1⟩ := fb
    have al : loss m a j s t w < life m a j s w := by omega
    have hst := state_alive hm hs hs' he h0 h1 al
    rw [if_neg c, h, show min m (m + 1 - (l : ℤ) + t) = m - 1 by omega] at hst
    refine ⟨al, if m = 2 then 2 * m + 2 else (2 * m + 1) * (m - 1 - (m + 1 - (l : ℤ) + loss m a j s t w)) +
        2 * (m + 1 - (l : ℤ) + loss m a j s t w), ?_, ?_, ?_, ?_⟩
    · split_ifs
      · omega
      · have : 0 ≤ (2 * m + 1) * (m - 1 - (m + 1 - (l : ℤ) + loss m a j s t w)) := mul_nonneg (by omega) (by omega)
        omega
    · split_ifs
      · omega
      · have : (2 * m + 1) * (m - 1 - (m + 1 - (l : ℤ) + loss m a j s t w)) ≤ (2 * m + 1) * m :=
          mul_le_mul_of_nonneg_left (by omega) (by omega)
        omega
    · unfold cS Dlt; rw [if_neg hE, if_neg c, h, hlt']; push_cast
      split_ifs with h2
      · subst h2
        have t0 : (t : ℤ) = 0 := by omega
        rw [show loss 2 a j s t w = 0 by omega, t0]; ring
      · ring
    · rw [hst]
      rcases hε with hε | hε <;> rw [hε]
      · have := s1p_ne (i := m + 1 - (l : ℤ) + loss m a j s t w) hm (by omega) (by omega) rfl
        simp only [next, del, shift, if_true]
        rw [show min (m - 1 - (m + 1 - (l : ℤ) + loss m a j s t w) + 1) (m - (m + 1 - (l : ℤ) + loss m a j s t w)) =
          m - (m + 1 - (l : ℤ) + loss m a j s t w) by omega, add_sub_cancel_right]
        exact this
      · have := s1m_ne (i := m + 1 - (l : ℤ) + loss m a j s t w) hm (by omega) (by omega) rfl
        simp only [next, del, shift, show (-1 : ℤ) ≠ 1 by decide, if_false]
        rw [if_neg (by omega), show min (m - 1 - (m + 1 - (l : ℤ) + loss m a j s t w)) (m - (m + 1 - (l : ℤ) + loss m a j s t w) - 1) =
          m - 1 - (m + 1 - (l : ℤ) + loss m a j s t w) by omega]
        exact this

end

/-! ### Class O survives -/

theorem O_visit {t : ℕ} {w : ℤ} (hsg : (run m a e s (t + 1) (vcol a s (t + 1) w)).sg = -1) (z : ℤ)
    (hne : val m (next m (run m a e s t (vcol a s (t + 1) w)).sg (run m a e s t (vcol a s t w)).st)
        (z + 2 * m - del m (run m a e s t (vcol a s (t + 1) w)).sg (run m a e s t (vcol a s t w)).st) ≠
      val m (run m a e s t (vcol a s t w)).st z) :
    loss m a j s t w < life m a j s w ∧ selO m a j s (t + 1) w ∧ Dlt m a j s t w + z ≤ cO m a j s (t + 1) w := by
  rw [sg_visit hs hs'] at hsg
  by_cases al : loss m a j s t w < life m a j s w
  swap
  · rw [(dead_iff hm hs hs' he h0 h1 t w).2 al] at hne hsg
    simp only [change] at hsg
    simp [hsg, next, del] at hne
  refine ⟨al, ?_⟩
  have hst := state_alive hm hs hs' he h0 h1 al
  have hh := hit_iff hm hs hs' he h0 h1 al
  obtain ⟨f0, f1⟩ := loss_bd hm hs hs' he h0 h1 t w al
  by_cases c : clO m a j s w
  swap
  · rw [hst, if_neg c] at hsg; simp [change] at hsg
  rw [if_pos c] at hst
  have v := (run_inv (e := e) hm hs hs' t _ (col_mem hs hs' t w).1 (col_mem hs hs' t w).2).1
  have hε := (run_inv (e := e) hm hs hs' t _ (col_mem hs hs' (t + 1) w).1 (col_mem hs hs' (t + 1) w).2).2.1
  rw [hst] at hne v
  simp only [St.Valid] at v
  rcases hε with hε | hε
  · refine ⟨⟨c, hh.2 (by simp [c, hε])⟩, ?_⟩
    have hz : z ≤ 1 := by
      by_contra hz
      refine hne ?_
      rw [hε, ← o_eq (i := life m a j s w - loss m a j s t w) (z := z) hm v.1 v.2 (by omega)]
      simp only [del, shift, if_true]; congr 1; ring
    unfold cO Dlt; rw [if_pos c, Nat.add_sub_cancel]; push_cast; linarith
  · exfalso; rw [hε] at hne
    simp only [next, del, shift, show (-1 : ℤ) ≠ 1 by decide, if_false] at hne
    exact hne (by congr 1; ring)

theorem O_sel {t : ℕ} {w : ℤ} (h : selO m a j s (t + 1) w) :
    loss m a j s t w < life m a j s w ∧ cO m a j s (t + 1) w = Dlt m a j s t w + 1 ∧
      val m (next m (run m a e s t (vcol a s (t + 1) w)).sg (run m a e s t (vcol a s t w)).st)
        (1 + 2 * m - del m (run m a e s t (vcol a s (t + 1) w)).sg (run m a e s t (vcol a s t w)).st) ≠
      val m (run m a e s t (vcol a s t w)).st 1 := by
  obtain ⟨c, h⟩ := h
  have h' := h; obtain ⟨-, h'⟩ := h'; rw [Nat.add_sub_cancel] at h'
  have al := ((loss_succ hm hs hs' he h0 h1 t w).2 h').1
  have hst := state_alive hm hs hs' he h0 h1 al
  have hs2 := ((hit_iff hm hs hs' he h0 h1 al).1 h).1 c
  rw [if_pos c] at hst
  refine ⟨al, by unfold cO Dlt; rw [if_pos c, Nat.add_sub_cancel]; push_cast; ring, ?_⟩
  rw [hs2, hst]
  have := o_ne (m := m) (i := life m a j s w - loss m a j s t w) hm (by omega) (next m 1 (.O (life m a j s w - loss m a j s t w)))
  simp only [del, shift, if_true]
  rwa [show 1 + 2 * m - (2 * m + 2) = 1 - 2 by ring]

/-! ### No class survives: the visit in turn `t = E - 1` of a particle that dies in turn `E` -/

theorem N_state {t : ℕ} {w : ℤ} (al : loss m a j s t w < life m a j s w) (dd : ¬ loss m a j s (t + 1) w < life m a j s w) :
    loss m a j s t w = life m a j s w - 1 ∧
    (run m a e s t (vcol a s t w)).st = if clO m a j s w then .O 1 else .S m 0 := by
  have h2 := loss_step hm hs hs' he h0 h1 al
  have hf : loss m a j s t w = life m a j s w - 1 := by split_ifs at h2 <;> omega
  obtain ⟨f0, f1⟩ := loss_bd hm hs hs' he h0 h1 t w al
  refine ⟨hf, ?_⟩
  rw [state_alive hm hs hs' he h0 h1 al, hf]
  split_ifs
  · congr 1; ring
  · congr 1 <;> omega

theorem N_visit {t : ℕ} {w : ℤ} (dd : ¬ loss m a j s (t + 1) w < life m a j s w) (z : ℤ)
    (hne : val m (run m a e s t (vcol a s t w)).st z ≠ val m (run m a e s t (vcol a s t w)).st (z - (2 * m + 1))) :
    loss m a j s t w < life m a j s w ∧ Hit m a j s (t + 1) w ∧
      Dlt m a j s t w + (z - (2 * m + 1)) ≤ cN m a j s (t + 1) w := by
  by_cases al : loss m a j s t w < life m a j s w
  swap
  · rw [(dead_iff hm hs hs' he h0 h1 t w).2 al, val_zero (by omega), val_zero (by omega)] at hne
    exact absurd (typ_congr 1 (by ring)) hne
  refine ⟨al, ⟨by omega, by rw [Nat.add_sub_cancel]; omega⟩, ?_⟩
  obtain ⟨hf, hst⟩ := N_state hm hs hs' he h0 h1 al dd
  rw [hst] at hne
  unfold Dlt cN; rw [hf]
  by_cases c : clO m a j s w
  · rw [if_pos c] at hne; rw [if_pos c, if_pos c]
    have : z ≤ 2 * m + 2 := by by_contra hz; exact hne (n_O_eq hm (by omega))
    push_cast; linarith
  · rw [if_neg c] at hne; rw [if_neg c, if_neg c]
    have : z ≤ 2 * m + 1 := by by_contra hz; exact hne (n_S_eq hm (by omega))
    push_cast
    linarith [show (life m a j s w - 1) * (2 * m - 1) = life m a j s w * (2 * m + 1) - 2 * life m a j s w - 2 * m + 1 by ring]

theorem N_sel {t : ℕ} {w : ℤ} (dd : ¬ loss m a j s (t + 1) w < life m a j s w) (h : Hit m a j s (t + 1) w) :
    loss m a j s t w < life m a j s w ∧ ∃ z, 2 * m + 1 ≤ z ∧ z ≤ 2 * m + 2 ∧
      cN m a j s (t + 1) w = Dlt m a j s t w + (z - (2 * m + 1)) ∧
      val m (run m a e s t (vcol a s t w)).st z ≠ val m (run m a e s t (vcol a s t w)).st (z - (2 * m + 1)) := by
  obtain ⟨-, h⟩ := h; rw [Nat.add_sub_cancel] at h
  have al := ((loss_succ hm hs hs' he h0 h1 t w).2 h).1
  obtain ⟨hf, hst⟩ := N_state hm hs hs' he h0 h1 al dd
  refine ⟨al, ?_⟩
  rw [hst]; unfold Dlt cN; rw [hf]
  by_cases c : clO m a j s w
  · simp only [if_pos c]
    exact ⟨2 * m + 2, by omega, le_rfl, by push_cast; ring, n_O_ne hm⟩
  · simp only [if_neg c]
    exact ⟨2 * m + 1, le_rfl, by omega, by push_cast; ring, n_S_ne hm⟩

end

end Subtr041
