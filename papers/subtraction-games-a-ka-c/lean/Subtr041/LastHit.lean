import Subtr041.Anchor

/-!
# After the last hit

`D`: no particle is hit after turn `D`. Then the losses and the signs do not change after turn `D`.
-/

namespace Subtr041

open Subtr035

section
variable {m a e s q j : ℤ}
variable (hm : 2 ≤ m) (hs : 0 ≤ s) (hs' : s < a) (he : e = (2 * m + 1) * q + j) (h0 : 0 ≤ j) (h1 : j ≤ 2 * m)
variable {D : ℕ} (hD : ∀ t w, 0 ≤ w → w < a → Hit m a j s t w → t ≤ D)
include hm hs hs' he h0 h1 hD

theorem loss_const {t : ℕ} (ht : D ≤ t) {w : ℤ} (w0 : 0 ≤ w) (w1 : w < a) : ∀ u, t ≤ u → loss m a j s u w = loss m a j s t w := by
  intro u hu
  induction u, hu using Nat.le_induction with
  | base => rfl
  | succ u hu ih =>
    have := (loss_succ hm hs hs' he h0 h1 u w).1
    have h2 : ¬ Hit m a j s (u + 1) w := fun h => by have := hD _ _ w0 w1 h; omega
    unfold Hit at h2; rw [Nat.add_sub_cancel] at h2
    have : ¬ loss m a j s u w < loss m a j s (u + 1) w := fun h => h2 ⟨by omega, h⟩
    omega

/-- Alive after turn `t ≥ D` means alive for ever. -/
theorem alive_ever {t : ℕ} (ht : D ≤ t) {w : ℤ} (w0 : 0 ≤ w) (w1 : w < a) (al : loss m a j s t w < life m a j s w) :
    ∀ u, loss m a j s u w < life m a j s w := by
  intro u
  rcases le_total t u with h | h
  · rw [loss_const hm hs hs' he h0 h1 hD ht w0 w1 u h]; exact al
  · exact (loss_mono hm hs hs' he h0 h1 h w).trans_lt al

theorem sg_const {t : ℕ} (ht : D ≤ t) {x : ℤ} (x0 : 0 ≤ x) (x1 : x < a) : ∀ u, t ≤ u →
    (run m a e s u x).sg = (run m a e s t x).sg := by
  intro u hu
  induction u, hu using Nat.le_induction with
  | base => rfl
  | succ u hu ih =>
    rw [← ih]
    obtain ⟨w, w0, w1, rfl⟩ := col_surj hs hs' (u + 1) x x0 x1
    obtain ⟨v0, vO, vS⟩ := visit_sg m a e s u (vcol a s (u + 1) w)
    rw [prv_col hs hs'] at v0 vO vS
    obtain ⟨-, hε, -⟩ := run_inv (e := e) hm hs hs' u _ x0 x1
    by_cases al : loss m a j s u w < life m a j s w
    · have hst := state_alive hm hs hs' he h0 h1 al
      have h2 := loss_step hm hs hs' he h0 h1 al
      rw [loss_const hm hs hs' he h0 h1 hD (ht.trans hu) w0 w1 (u + 1) (by omega)] at h2
      split_ifs at h2 with h3
      · omega
      by_cases c : clO m a j s w
      · rw [if_pos c] at hst
        rw [vO _ hst]; simp only [c, true_iff] at h3; omega
      · rw [if_neg c] at hst
        rw [vS _ _ hst]; simp only [c, false_iff, not_not] at h3; omega
    · have : (run m a e s u (vcol a s u w)).st = .zero := by
        by_contra hz; exact al ((alive_iff hm hs hs' he h0 h1 u w).1 hz)
      exact (v0 this).2

/-- The signs after turn `t ≥ D`. -/
theorem sg_of_S (h : SurvS m a j s) {t : ℕ} (ht : D ≤ t) {x : ℤ} (x0 : 0 ≤ x) (x1 : x < a) : (run m a e s t x).sg = 1 := by
  have r := (survivors hm hs hs' he h0 h1).1 ((surv_iff hm hs hs' he h0 h1).1.1 h) (t + (2 * m).toNat) (by push_cast; omega)
  rw [← sg_const hm hs hs' he h0 h1 hD ht x0 x1 (t + (2 * m).toNat) (by omega)]
  exact (r.1 x x0 x1).1

theorem sg_of_O (h : SurvO m a j s) {t : ℕ} (ht : D ≤ t) {x : ℤ} (x0 : 0 ≤ x) (x1 : x < a) : (run m a e s t x).sg = -1 := by
  have r := (survivors hm hs hs' he h0 h1).2.1 ((surv_iff hm hs hs' he h0 h1).2.1 h) (t + (2 * m).toNat) (by push_cast; omega)
  rw [← sg_const hm hs hs' he h0 h1 hD ht x0 x1 (t + (2 * m).toNat) (by omega)]
  exact (r.1 x x0 x1).1

theorem not_both (hS : SurvS m a j s) (hO : SurvO m a j s) : False := by
  have h2 := sg_of_S hm hs hs' he h0 h1 hD hS le_rfl (x := 0) le_rfl (by omega)
  have h3 := sg_of_O hm hs hs' he h0 h1 hD hO le_rfl (x := 0) le_rfl (by omega)
  omega

/-- The class of a particle that is alive after turn `t ≥ D`. -/
theorem cls_of_alive {t : ℕ} (ht : D ≤ t) {w : ℤ} (w0 : 0 ≤ w) (w1 : w < a) (al : loss m a j s t w < life m a j s w) :
    (clO m a j s w → SurvO m a j s) ∧ (¬ clO m a j s w → SurvS m a j s) :=
  ⟨fun c => ⟨w, w0, w1, c, alive_ever hm hs hs' he h0 h1 hD ht w0 w1 al⟩,
   fun c => ⟨w, w0, w1, c, alive_ever hm hs hs' he h0 h1 hD ht w0 w1 al⟩⟩

end

end Subtr041
