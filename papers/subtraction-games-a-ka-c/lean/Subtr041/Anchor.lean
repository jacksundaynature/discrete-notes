import Subtr041.Rows

/-!
# The anchors: formula (3) of AMR-2026-041, and the columns a little before each turn
-/

namespace Subtr041

open Subtr035

section
variable {m a e s q j : ℤ}

/-- In turn `t` the particle `w` is in the column `vcol a s t w`; the sum of its delays. -/
theorem dsum_w (hs : 0 ≤ s) (hs' : s < a) {w : ℤ} (w0 : 0 ≤ w) (w1 : w < a) (t : ℕ) :
    dsum a e s t (vcol a s t w) * a + vcol a s t w = (t + 1) * (e * a + s) + w := by
  induction t with
  | zero =>
    have h := dly_eq a e s (nx a s w)
    rw [prv_nx hs hs' w0 w1] at h
    simp only [dsum, vcol]; push_cast; linear_combination h
  | succ t ih =>
    have h := dly_eq a e s (vcol a s (t + 1) w)
    rw [prv_col hs hs'] at h
    simp only [dsum]; rw [prv_col hs hs']; push_cast
    linear_combination ih + h

/-- `Δ` in formula (3). -/
def Dlt (m a j s : ℤ) (t : ℕ) (w : ℤ) : ℤ :=
  if clO m a j s w then 2 * m - 1 - 2 * life m a j s w + 2 * m * t + 2 * loss m a j s t w
  else 2 * life m a j s w - (2 * m + 1) + t + loss m a j s t w * (2 * m - 1)

variable (hm : 2 ≤ m) (hs : 0 ≤ s) (hs' : s < a) (he : e = (2 * m + 1) * q + j) (h0 : 0 ≤ j) (h1 : j ≤ 2 * m)
include hm hs hs' he h0 h1

/-- An alive particle loses one life if the sign is that of the other class, and none otherwise. -/
theorem loss_step {t : ℕ} {w : ℤ} (al : loss m a j s t w < life m a j s w) :
    loss m a j s (t + 1) w = loss m a j s t w +
      if (clO m a j s w ↔ (run m a e s t (vcol a s (t + 1) w)).sg = 1) then 1 else 0 := by
  have h := sgG_succ m a e s t (vcol a s (t + 1) w)
  rw [prv_col hs hs', lemma4 hm hs hs' he h0 h1, lemma4 hm hs hs' he h0 h1] at h
  unfold loss at al ⊢
  push_cast
  by_cases c : clO m a j s w <;> by_cases d : (run m a e s t (vcol a s (t + 1) w)).sg = 1 <;>
    simp only [c, d, if_true, if_false, iff_self, false_iff, true_iff, not_true_eq_false] at h al ⊢ <;> omega

/-- The state of an alive particle. -/
theorem state_alive {t : ℕ} {w : ℤ} (al : loss m a j s t w < life m a j s w) :
    (run m a e s t (vcol a s t w)).st = if clO m a j s w then .O (life m a j s w - loss m a j s t w)
      else .S (m + 1 - life m a j s w + loss m a j s t w)
        (min m (m + 1 - life m a j s w + t) - (m + 1 - life m a j s w + loss m a j s t w)) := by
  rw [state_w hm hs hs' he h0 h1]
  unfold loss at al ⊢
  split_ifs at al ⊢ with c
  · rw [stO, if_pos (by omega), min_eq_right (by omega)]
  · rw [stS, if_pos (by omega), min_eq_right (a := life m a j s w) (by omega)]

/-- **Formula (3)**: the anchor after turn `t`. -/
theorem anchor {w : ℤ} (t : ℕ) (al : loss m a j s t w < life m a j s w) :
    (run m a e s t (vcol a s t w)).an = dsum a e s t (vcol a s t w) + Dlt m a j s t w := by
  induction t with
  | zero =>
    have hP := ptyp_nx (a := a) (s := s) hm he h0 h1 w
    obtain ⟨b0, b1⟩ := dd_bd (m := m) (a := a) (s := s) h0 h1 w
    unfold ptyp at hP
    simp only [run, vcol, dsum, hP]
    have hl : loss m a j s 0 w = 0 := by
      have := (life_bd (a := a) (s := s) hm h0 h1 w).1
      unfold loss; simp only [B]; split_ifs <;> simp [this]
    unfold Dlt; rw [hl] at al ⊢
    unfold startAn; unfold life at al ⊢; unfold clO at *
    push_cast
    split_ifs at al ⊢ <;> omega
  | succ t ih =>
    have al0 := (loss_mono hm hs hs' he h0 h1 (Nat.le_succ t) w).trans_lt al
    have hst := state_alive hm hs hs' he h0 h1 al0
    have hl := loss_step hm hs hs' he h0 h1 al0
    have ih := ih al0
    simp only [run, dsum]
    rw [prv_col hs hs', ih, hst]
    unfold Dlt; rw [hl]; push_cast
    by_cases c : clO m a j s w <;> by_cases d : (run m a e s t (vcol a s (t + 1) w)).sg = 1 <;>
      simp only [c, d, if_true, if_false, iff_self, false_iff, true_iff, not_true_eq_false, del, shift] <;> ring

end

section
variable {m a e s : ℕ} {g : ℕ → ℕ}

/-- The state after turn `t` describes the column already from `2K + 1` places before the start of the turn on. -/
theorem turns_ext (hm : 2 ≤ m) (hs : s < a) (hg : IsGrundy {a, 2 * m * a, e * a + s} g) (t : ℕ)
    (he : (2 * m + 2) * t + (m + 3) * (2 * m + 1) ≤ e) {x y : ℤ} (h0 : 0 ≤ x) (h1 : x < a)
    (hy : dsum a e s t x - (4 * m + 3) ≤ y) (hy' : y < dsum a e s (t + 1) x) :
    col g a x y = val m (run m a e s t x).st (y - (run m a e s t x).an) := by
  by_cases hc : dsum a e s t x - 2 * m ≤ y
  · exact turns hm hs hg t he x h0 h1 y hc hy'
  have hm' : (2 : ℤ) ≤ m := by exact_mod_cast hm
  have hs0 : (0 : ℤ) ≤ s := by positivity
  have hs1 : (s : ℤ) < a := by exact_mod_cast hs
  have he' : (2 * (m : ℤ) + 2) * t + (2 * m + 1) * m + 6 * m + 3 ≤ e := by
    have : (2 * m + 2) * t + (m + 3) * (2 * m + 1) = (2 * m + 2) * t + (2 * m + 1) * m + 6 * m + 3 := by ring
    rw [this] at he; exact_mod_cast he
  have o0 : 0 ≤ (2 * (m : ℤ) + 1) * m := by positivity
  obtain ⟨-, -, b0, -, -⟩ := run_inv (e := e) hm' hs0 hs1 t x h0 h1
  rw [val_neg (by omega) (by omega)]
  cases t with
  | zero =>
    have hd : (e : ℤ) ≤ dly e s x ∧ dly e s x ≤ e + 1 := by unfold dly; split_ifs <;> omega
    simp only [dsum] at hy hc
    push_cast at he'
    rw [col_start (by omega) hg hs h0 h1 y (by omega) (by omega)]
    obtain ⟨z, hz⟩ := startAn_mod m ((2 * m - dly e s x) % (2 * m + 1))
    have h4 := Int.mul_ediv_add_emod (2 * (m : ℤ) - dly e s x) (2 * m + 1)
    simp only [run]
    exact typ_congr (z - (2 * (m : ℤ) - dly e s x) / (2 * m + 1)) (by linear_combination hz + h4)
  | succ t =>
    have he0 : (2 * m + 2) * t + (m + 3) * (2 * m + 1) ≤ e := by
      rw [show (2 * m + 2) * (t + 1) = (2 * m + 2) * t + (2 * m + 2) by ring] at he; omega
    push_cast at he'
    rw [mul_add] at he'
    obtain ⟨v, -, -, c1, -⟩ := run_inv (e := e) hm' hs0 hs1 t x h0 h1
    have gap := dsum_gap (e := e) hs0 hs1 t h0 h1
    have n0 : 0 ≤ (2 * (m : ℤ) + 2) * t := by positivity
    rw [turns hm hs hg t he0 x h0 h1 y (by omega) (by omega), val_final hm' v (by omega)]
    obtain ⟨z, hz⟩ := type_kept (e := e) hm' hs0 hs1 t h0 h1
    exact typ_congr z (by linear_combination hz)

/-- From a place of a column to `g`. -/
theorem col_g {n : ℕ} {x y : ℤ} (h : y * a + x = n) : col g a x y = g n := by
  unfold col ext; rw [h, if_neg (by omega)]; rfl

/-- The place `n - c - δa` lies in the column that the move `c` reads. -/
theorem col_g' {n : ℕ} {x y : ℤ} {δ : ℕ} (h : y * a + x = n + (e * a + s + δ * a)) :
    col g a (prv a s x) (y - dly e s x - δ) = g n := by
  have h3 := dly_eq a e s x
  exact col_g (by linear_combination h - h3)

end

end Subtr041
