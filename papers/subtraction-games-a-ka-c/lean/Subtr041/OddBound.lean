import Subtr041.Preperiod

/-!
# Theorem 2 of AMR-2026-041: `E ≤ k - 3` for odd `j`

For odd `j` the words of Section 3 have the weight `W = m`, and nothing changes after turn `2W - 3 = k - 3` (Section 4).
-/

namespace Subtr041

open Subtr035

section
variable {m a e s r W l : ℤ} (hm : 2 ≤ m) (hs : 0 ≤ s) (hs' : s < a) (H : Fam m a e s r W l)
include hm hs hs' H

theorem dead_O' (hr : l * a ≤ W * r) {t : ℕ} (ht : 2 * W - 3 ≤ t) {x : ℤ} (h0 : 0 ≤ x) (h1 : x < a)
    (hP : ptyp m e s (org a s t x) % 2 = 1) : (run m a e s t x).st = .zero := by
  obtain ⟨hW, H⟩ := H
  obtain ⟨⟨C, hC⟩, hL⟩ := H x h0 h1
  have h2 := hC.ext_O hr (t := t) (by omega) (by omega)
  rw [((lemmaA (e := e) hm hs hs' t x h0 h1).2.1 hP).1, hL t, if_neg (by omega), stO, if_neg (by omega)]

theorem dead_S' (hr : W * r ≤ (l + 1) * a) {t : ℕ} (ht : 2 * W - 3 ≤ t) {x : ℤ} (h0 : 0 ≤ x) (h1 : x < a)
    (hP : ptyp m e s (org a s t x) % 2 = 0) : (run m a e s t x).st = .zero := by
  obtain ⟨hW, H⟩ := H
  obtain ⟨⟨C, hC⟩, hL⟩ := H x h0 h1
  have h2 := hC.dual.ext_O (by linarith) (t := t) (by omega) (not_not.2 hP)
  rw [((lemmaA (e := e) hm hs hs' t x h0 h1).2.2 hP).1, hL t, if_pos hP, stS, if_neg (by omega)]

theorem sg_O' (hr : W * r ≤ l * a) {t : ℕ} (ht : 2 * W - 3 ≤ t) {x : ℤ} (h0 : 0 ≤ x) (h1 : x < a) :
    (run m a e s t x).sg = -1 := by
  obtain ⟨hW, H⟩ := H
  obtain ⟨p0, p1⟩ := prv_mem hs hs' h0 h1
  obtain ⟨⟨C, hC⟩, -⟩ := H _ p0 p1
  obtain ⟨⟨C', hC'⟩, -⟩ := H x h0 h1
  have h2 := hC.shift_eq hC' (fun _ => Iff.rfl) hr (t := t) (by omega)
  have h3 := sgG_succ m a e s t x
  obtain ⟨-, h4 | h4, -⟩ := run_inv (e := e) hm hs hs' t x h0 h1
  · rw [if_pos h4] at h3; omega
  · exact h4

theorem sg_S' (hr : (l + 1) * a ≤ W * r) {t : ℕ} (ht : 2 * W - 3 ≤ t) {x : ℤ} (h0 : 0 ≤ x) (h1 : x < a) :
    (run m a e s t x).sg = 1 := by
  obtain ⟨hW, H⟩ := H
  obtain ⟨p0, p1⟩ := prv_mem hs hs' h0 h1
  obtain ⟨⟨C, hC⟩, -⟩ := H _ p0 p1
  obtain ⟨⟨C', hC'⟩, -⟩ := H x h0 h1
  have h2 := hC.dual.shift_eq hC'.dual (fun _ => Iff.rfl) (by linarith) (t := t) (by omega)
  have h3 := sgG_succ m a e s t x
  obtain ⟨-, h4 | h4, -⟩ := run_inv (e := e) hm hs hs' t x h0 h1
  · exact h4
  · rw [if_neg (by omega)] at h3; push_cast at h2; omega

end

/-- For odd `j` no particle is hit after turn `k - 3`. -/
theorem hit_le_odd {m a e s q j : ℤ} (hm : 2 ≤ m) (hs : 0 ≤ s) (hs' : s < a) (he : e = (2 * m + 1) * q + j) (h0 : 0 ≤ j)
    (h1 : j ≤ 2 * m) (hj : j % 2 = 1) {t : ℕ} {w : ℤ} (h : Hit m a j s t w) : (t : ℤ) ≤ 2 * m - 3 := by
  by_contra hc
  obtain ⟨t1, h⟩ := h
  obtain ⟨u, rfl⟩ : ∃ u, t = u + 1 := ⟨t - 1, by omega⟩
  rw [Nat.add_sub_cancel] at h
  push_cast at hc
  obtain ⟨al, sg⟩ := (loss_succ hm hs hs' he h0 h1 u w).2 h
  obtain ⟨x0, x1⟩ := col_mem hs hs' u w
  obtain ⟨y0, y1⟩ := col_mem hs hs' (u + 1) w
  have al' := (alive_iff hm hs hs' he h0 h1 u w).2 al
  have hst := state_w hm hs hs' he h0 h1 u w
  obtain ⟨i, rfl⟩ : ∃ i, j = 2 * i + 1 := ⟨j / 2, by omega⟩
  have F := fam_odd hm hs hs' he (by omega) (by omega)
  have ht : 2 * m - 3 ≤ (u : ℤ) := by omega
  have hA := lemmaA (e := e) hm hs hs' u _ x0 x1
  have odd : ptyp m e s (org a s u (vcol a s u w)) % 2 = 1 → clO m a (2 * i + 1) s w := fun hP => by
    by_contra c
    rw [(hA.2.1 hP).1] at al'
    rw [(hA.2.1 hP).1, if_neg c] at hst
    unfold stO at al' hst; unfold stS at hst
    split_ifs at al' hst
    all_goals simp_all
  have even : ptyp m e s (org a s u (vcol a s u w)) % 2 = 0 → ¬ clO m a (2 * i + 1) s w := fun hP c => by
    rw [(hA.2.2 hP).1] at al'
    rw [(hA.2.2 hP).1, if_pos c] at hst
    unfold stS at al' hst; unfold stO at hst
    split_ifs at al' hst
    all_goals simp_all
  have hl : (i + 1) * a = i * a + a := by ring
  rcases (show ptyp m e s (org a s u (vcol a s u w)) % 2 = 1 ∨ ptyp m e s (org a s u (vcol a s u w)) % 2 = 0 by omega) with hP | hP
  · rcases le_or_gt (i * a) (m * s) with hr | hr
    · exact al' (dead_O' hm hs hs' F hr ht x0 x1 hP)
    · have h2 := sg_O' hm hs hs' F hr.le ht y0 y1
      have := sg.1 (odd hP); omega
  · rcases le_or_gt (m * s) ((i + 1) * a) with hr | hr
    · exact al' (dead_S' hm hs hs' F hr ht x0 x1 hP)
    · exact even hP (sg.2 (sg_S' hm hs hs' F hr.le ht y0 y1))

/-- `E ≤ k - 3` for odd `j`, from Theorem 2 of AMR-2026-041. -/
theorem lastTurn_le_odd {m a s : ℕ} {j : ℤ} (hm : 2 ≤ m) (hs : s < a) (h0 : 0 ≤ j) (h1 : j ≤ 2 * m) (hj : j % 2 = 1) :
    lastTurn m a j s ≤ 2 * m - 3 := by
  have hm' : (2 : ℤ) ≤ m := by exact_mod_cast hm
  have hs0 : (0 : ℤ) ≤ s := by positivity
  have hs1 : (s : ℤ) < a := by exact_mod_cast hs
  obtain ⟨-, -, D3⟩ := lastHit_spec (e := (2 * m + 1) * 0 + j.toNat) (q := 0) hm hs (by push_cast; omega) h0 h1
  have hD : lastHit m a j s ≤ 2 * m - 3 := by
    rcases Nat.eq_zero_or_pos (lastHit m a j s) with h | h
    · omega
    · obtain ⟨w, -, -, hw⟩ := D3 h
      have := hit_le_odd (e := (2 * m + 1) * 0 + j) (q := 0) hm' hs0 hs1 rfl h0 h1 hj hw; omega
  unfold lastTurn
  split_ifs with h
  · obtain ⟨-, l1, -, w, -, -, c, hw⟩ := topLife_spec hm h0 h1 h
    have : life m a j s w ≤ m - 1 := by
      unfold life; rw [if_neg c]; unfold clO at c; unfold dd at c ⊢; split_ifs at c ⊢ <;> omega
    omega
  · exact hD

end Subtr041

#print axioms Subtr041.lastTurn_le_odd
