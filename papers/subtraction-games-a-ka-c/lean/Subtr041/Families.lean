import Subtr041.Preperiod

/-!
# Two families with an explicit preperiod

* `slope_family`: `j = k - 2`, `s = 1`, `a ≥ m + 2`. Then `E = k - 1` and `ℓ = (k - 1)c - m` (the last statement of Theorem 2 of
  AMR-2026-041).
* `last_family`: `j = k`, `0 < s < a`. Then `p = c + a`, and `ℓ = c + 6a` for `m = 2`, `ℓ = (m - 1)(c + ka) - 2a` for `m ≥ 3`. This
  is Theorem 3 of AMR-2026-035, but under condition (1) of AMR-2026-041, and not for all `q ≥ m - 1` as there.

Both follow from Theorem 1 of AMR-2026-041 with a solution of the recursion (2).
-/

namespace Subtr041

open Subtr035

/-- Theorem 1 of AMR-2026-041 for a known `E ≥ 1` and a known maximum. -/
theorem leastPre_of_max {m a c : ℕ} {g : ℕ → ℕ} (hm : 2 ≤ m) (ha : 1 ≤ a) (hg : IsGrundy {a, 2 * m * a, c} g)
    (hc : 2 * (2 * m * (2 * m + 2) + (m + 8) * (2 * m + 1)) * a ≤ c) {j s : ℤ}
    (hj : j = ((c / a % (2 * m + 1) : ℕ) : ℤ)) (hs : s = ((c % a : ℕ) : ℤ)) (hE : 1 ≤ lastTurn m a j s) {M : ℤ}
    (hM : IsGreatest {v | ∃ w : ℤ, 0 ≤ w ∧ w < a ∧ Sel m a j s w ∧ v = w + 1 + a * Cw m a j s w} M) {L : ℕ}
    (hL : (L : ℤ) = lastTurn m a j s * c + M) : LeastPre g L := by
  obtain ⟨M', hM', L', h1, h2⟩ := (theorem1_041 hm ha hg hc hj hs).2 hE
  rw [hM'.unique hM, ← hL] at h1
  rwa [show L = L' by exact_mod_cast h1.symm]

/-! ### `j = k - 2`, `s = 1` -/

section
variable {m a : ℤ} (hm : 2 ≤ m) (ha : m + 2 ≤ a)
include hm ha

omit hm ha in
theorem fam_nx {w : ℤ} (w0 : 0 ≤ w) (w1 : w < a) : nx a 1 w = if w = a - 1 then 0 else w + 1 := by
  unfold nx
  split_ifs with h
  · rw [h, Int.sub_add_cancel, Int.emod_self]
  · exact Int.emod_eq_of_lt (by omega) (by omega)

omit hm ha in
theorem fam_cl {w : ℤ} (w0 : 0 ≤ w) (w1 : w < a) : (clO m a (2 * m - 2) 1 w ↔ w = a - 1) ∧
    life m a (2 * m - 2) 1 w = if w = a - 1 then m - 1 else 1 := by
  have h : dd m a (2 * m - 2) 1 w = if w = a - 1 then 2 * m - 1 else 2 * m - 2 := by
    unfold dd; rw [fam_nx w0 w1]; split_ifs <;> omega
  have hc : clO m a (2 * m - 2) 1 w ↔ w = a - 1 := by unfold clO; rw [h]; split_ifs <;> omega
  refine ⟨hc, ?_⟩
  unfold life; simp only [hc, h]; split_ifs <;> omega

/-- The solution of the recursion (2): with `h = a - 1 - w`, the word is `S^{2h} O^{m-h} S^∞` for `h ≤ m`, and `S^∞` for `h ≥ m`. -/
theorem fam_B (t : ℕ) : ∀ w : ℤ, 0 ≤ w → w < a → B m a (2 * m - 2) 1 t w =
    if m ≤ a - 1 - w then (t : ℤ) else min (t : ℤ) (2 * (a - 1 - w)) + max 0 (t - m - (a - 1 - w)) := by
  induction t with
  | zero => intro w w0 w1; simp only [B]; push_cast; split_ifs <;> omega
  | succ t ih =>
    intro w w0 w1
    obtain ⟨hc, hl⟩ := fam_cl (m := m) w0 w1
    simp only [B, hc, hl, fam_nx w0 w1]
    by_cases h : w = a - 1
    · simp only [h, if_true]
      rw [ih 0 le_rfl (by omega), if_pos (by omega), if_neg (by omega)]; push_cast; omega
    · simp only [h, if_false]
      rw [ih (w + 1) (by omega) (by omega)]; push_cast; split_ifs <;> omega

theorem fam_loss (t : ℕ) {w : ℤ} (w0 : 0 ≤ w) (w1 : w < a - 1) : loss m a (2 * m - 2) 1 t w =
    if m ≤ a - 2 - w then 0 else if (t : ℤ) ≤ 2 * (a - 2 - w) then 0 else 1 := by
  obtain ⟨hc, hl⟩ := fam_cl (m := m) (a := a) w0 (by omega)
  unfold loss
  rw [if_neg (by rw [hc]; omega), hl, if_neg (by omega), fam_nx w0 (by omega), if_neg (by omega),
    fam_B hm ha t (w + 1) (by omega) (by omega)]
  split_ifs <;> omega

end

/-- `E = k - 1` for `j = k - 2`, `s = 1`, `a ≥ m + 2`. -/
theorem slope_lastTurn {m a : ℕ} (hm : 2 ≤ m) (ha : m + 2 ≤ a) : lastTurn m a (2 * m - 2) 1 = 2 * m - 1 ∧
    SurvS m a (2 * m - 2) 1 ∧ topLife m a (2 * m - 2) 1 = 1 := by
  have hm' : (2 : ℤ) ≤ m := by exact_mod_cast hm
  have ha' : (m : ℤ) + 2 ≤ a := by exact_mod_cast ha
  have hspec := lastHit_spec (a := a) (s := 1) (j := 2 * m - 2) (e := 2 * m - 2) (q := 0) hm (by omega) (by omega) (by omega) (by omega)
  rw [Nat.cast_one] at hspec
  obtain ⟨D1, D2, -⟩ := hspec
  have hD : 2 * m - 1 ≤ lastHit m a (2 * m - 2) 1 := by
    refine D1 (2 * m - 1) (a - 1 - m) (by omega) (by omega) ⟨by omega, ?_⟩
    rw [fam_loss hm' ha' _ (by omega) (by omega), fam_loss hm' ha' _ (by omega) (by omega), if_neg (by omega),
      if_pos (by omega), if_neg (by omega), if_neg (by omega)]
    norm_num
  have hS : SurvS m a (2 * m - 2) 1 := by
    obtain ⟨hc, hl⟩ := fam_cl (m := (m : ℤ)) (a := a) (w := 0) le_rfl (by omega)
    refine ⟨0, le_rfl, by omega, by rw [hc]; omega, fun t => ?_⟩
    rw [fam_loss hm' ha' t le_rfl (by omega), hl, if_pos (by omega), if_neg (by omega)]; norm_num
  have ht := topLife_spec (a := a) (s := 1) (j := 2 * m - 2) hm (by omega) (by omega) (by rw [Nat.cast_one]; exact hS)
  rw [Nat.cast_one] at ht
  obtain ⟨-, -, -, w, w0, w1, c, hw⟩ := ht
  obtain ⟨hc, hl⟩ := fam_cl (m := (m : ℤ)) w0 w1
  rw [hc] at c; rw [hl, if_neg c] at hw
  have h1 : topLife m a (2 * m - 2) 1 = 1 := by exact_mod_cast hw.symm
  exact ⟨by rw [lastTurn, if_pos hS, h1]; omega, hS, h1⟩

/-- **The last statement of Theorem 2 of AMR-2026-041**: `E = k - 1` occurs, with `ℓ = (k - 1)c - m`. -/
theorem slope_family {m a c : ℕ} {g : ℕ → ℕ} (hm : 2 ≤ m) (ha : m + 2 ≤ a) (hg : IsGrundy {a, 2 * m * a, c} g)
    (hc : 2 * (2 * m * (2 * m + 2) + (m + 8) * (2 * m + 1)) * a ≤ c) (hj : c / a % (2 * m + 1) = 2 * m - 2) (hs : c % a = 1) :
    lastTurn m a (2 * m - 2) 1 = 2 * m - 1 ∧ LeastPre g ((2 * m - 1) * c - m) := by
  have hm' : (2 : ℤ) ≤ m := by exact_mod_cast hm
  have ha' : (m : ℤ) + 2 ≤ a := by exact_mod_cast ha
  obtain ⟨hE, hS, hl⟩ := slope_lastTurn hm ha
  refine ⟨hE, ?_⟩
  have hE' : ((2 * m - 1 : ℕ) : ℤ) = 2 * m - 1 := by omega
  refine leastPre_of_max hm (by omega) hg hc (j := 2 * m - 2) (s := 1) (by rw [hj]; omega) (by rw [hs]; rfl) (by omega) (M := -m) ?_ ?_
  · have hSel : ∀ w : ℤ, 0 ≤ w → w < a → (Sel m a (2 * m - 2) 1 w ↔ w = a - 1 - m) := fun w w0 w1 => by
      rw [Sel, if_pos hS, hE, hl, selS, if_pos (by omega), (fam_cl (m := (m : ℤ)) w0 w1).1]
      constructor
      · rintro ⟨c, -, h⟩
        rw [fam_loss hm' ha' _ w0 (by omega), fam_loss hm' ha' _ w0 (by omega)] at h
        split_ifs at h <;> omega
      · rintro rfl
        refine ⟨by omega, by omega, ?_⟩
        rw [fam_loss hm' ha' _ (by omega) (by omega), fam_loss hm' ha' _ (by omega) (by omega), if_neg (by omega),
          if_pos (by omega), if_neg (by omega), if_neg (by omega)]
        norm_num
    have hC : Cw m a (2 * m - 2) 1 (a - 1 - m) = -1 := by
      rw [Cw, if_pos hS, hE, hl, cS, if_pos (by omega), fam_loss hm' ha' _ (by omega) (by omega), if_neg (by omega), if_pos (by omega), hE']
      push_cast; ring
    refine ⟨⟨a - 1 - m, by omega, by omega, (hSel _ (by omega) (by omega)).2 rfl, by rw [hC]; ring⟩, ?_⟩
    rintro v ⟨w, w0, w1, hw, rfl⟩
    rw [(hSel w w0 w1).1 hw, hC]; linarith
  · have h1 : m ≤ (2 * m - 1) * c := by
      have hac := (Nat.le_mul_of_pos_left a (show 0 < 2 * (2 * m * (2 * m + 2) + (m + 8) * (2 * m + 1)) by positivity)).trans hc
      have : 1 * m ≤ (2 * m - 1) * c := Nat.mul_le_mul (by omega) (by omega)
      omega
    rw [Nat.cast_sub h1, hE]; push_cast; ring

/-! ### `j = k`, `0 < s < a` -/

section
variable {m a s : ℤ} (hm : 2 ≤ m)
include hm

theorem last_cl (w : ℤ) : ¬ clO m a (2 * m) s w ∧ life m a (2 * m) s w = if nx a s w < s then m else 0 := by
  have h : dd m a (2 * m) s w = if nx a s w < s then 0 else 2 * m := by unfold dd; split_ifs <;> omega
  have hc : ¬ clO m a (2 * m) s w := by unfold clO; rw [h]; split_ifs <;> omega
  refine ⟨hc, ?_⟩
  unfold life; rw [if_neg hc, h]; split_ifs <;> omega

theorem last_B (t : ℕ) : ∀ w : ℤ, B m a (2 * m) s t w = t := by
  induction t with
  | zero => intro w; rfl
  | succ t ih =>
    intro w
    obtain ⟨hc, hl⟩ := last_cl (a := a) (s := s) hm w
    simp only [B, if_neg hc, hl, ih]; push_cast; split_ifs <;> omega

theorem last_loss (t : ℕ) (w : ℤ) : loss m a (2 * m) s t w = 0 := by
  obtain ⟨hc, hl⟩ := last_cl (a := a) (s := s) hm w
  unfold loss; rw [if_neg hc, hl, last_B hm]; split_ifs <;> omega

end

/-- **Theorem 3 of AMR-2026-035 for large `c`**, that is under condition (1) of AMR-2026-041. -/
theorem last_family {m a c : ℕ} {g : ℕ → ℕ} (hm : 2 ≤ m) (hg : IsGrundy {a, 2 * m * a, c} g) (ha : 1 ≤ a)
    (hc : 2 * (2 * m * (2 * m + 2) + (m + 8) * (2 * m + 1)) * a ≤ c) (hj : c / a % (2 * m + 1) = 2 * m) (hs : 0 < c % a) :
    IsLeast {q | EvPer g q} (c + a) ∧ LeastPre g (if m = 2 then c + 6 * a else (m - 1) * (c + 2 * m * a) - 2 * a) := by
  have hm' : (2 : ℤ) ≤ m := by exact_mod_cast hm
  have hs2 : c % a < a := Nat.mod_lt _ (by omega)
  obtain ⟨s, hs'⟩ : ∃ s, s = c % a := ⟨_, rfl⟩
  rw [← hs'] at hs hs2
  have s0 : (0 : ℤ) < s := by exact_mod_cast hs
  have s1 : (s : ℤ) < a := by exact_mod_cast hs2
  have hcl := last_cl (m := (m : ℤ)) (a := a) (s := s) hm'
  have hlo := last_loss (m := (m : ℤ)) (a := a) (s := s) hm'
  have hw0 : nx (a : ℤ) s (a - 1) < s := by
    unfold nx
    rw [show (a : ℤ) - 1 + s = s - 1 + a by ring, Int.add_emod_right, Int.emod_eq_of_lt (by omega) (by omega)]; omega
  have hS : SurvS m a (2 * m) s := ⟨a - 1, by omega, by omega, (hcl _).1, fun t => by rw [hlo, (hcl _).2, if_pos hw0]; omega⟩
  obtain ⟨t1, -, t3, -⟩ := topLife_spec hm (by omega) le_rfl hS
  have ht : topLife m a (2 * m) s = m := by
    have := t1 (a - 1) (by omega) (by omega) (hcl _).1
    rw [(hcl _).2, if_pos hw0] at this; omega
  have hnoHit : ∀ t w, ¬ Hit m a (2 * m) s t w := fun t w h => by
    obtain ⟨-, h⟩ := h; rw [hlo, hlo] at h; omega
  have hD : lastHit m a (2 * m) s = 0 := by
    obtain ⟨-, -, D3⟩ := lastHit_spec (a := a) (s := s) (j := 2 * m) (e := 2 * m) (q := 0) hm hs2 (by push_cast; ring) (by omega) le_rfl
    by_contra h
    obtain ⟨w, -, -, hw⟩ := D3 (by omega)
    exact hnoHit _ _ hw
  have hE : lastTurn m a (2 * m) s = m - 1 := by rw [lastTurn, if_pos hS, ht, hD]; omega
  have hj' : (2 * m : ℤ) = ((c / a % (2 * m + 1) : ℕ) : ℤ) := by rw [hj]; push_cast; ring
  constructor
  · obtain ⟨-, -, -, p, hp, -, h1, -⟩ := theorem2_first hm ha hg hc hj' (show (s : ℤ) = ((c % a : ℕ) : ℤ) by rw [hs'])
    rwa [h1.2 hS] at hp
  · have hE' : ((m - 1 : ℕ) : ℤ) = m - 1 := by omega
    have hC : ∀ w, Cw m a (2 * m) s w = (m - 1) * (2 * m + 2) - 2 * m - 1 + if m = 2 then 4 else 0 := fun w => by
      rw [Cw, if_pos hS, hE, ht, cS, if_neg (by omega), hE']; norm_cast
    refine leastPre_of_max hm ha hg hc hj' (s := s) (by rw [hs']) (by omega)
      (M := a + a * ((m - 1) * (2 * m + 2) - 2 * m - 1 + if m = 2 then 4 else 0)) ?_ ?_
    · refine ⟨⟨a - 1, by omega, by omega, ?_, by rw [hC]; ring⟩, ?_⟩
      · rw [Sel, if_pos hS, hE, ht, selS, if_neg (by omega), (hcl _).2, if_pos hw0]; exact ⟨(hcl _).1, rfl⟩
      · rintro v ⟨w, w0, w1, -, rfl⟩
        rw [hC]; linarith
    · rw [hE, hE']
      split_ifs with h
      · subst h; push_cast; ring
      · have h1 : 2 * a ≤ (m - 1) * (c + 2 * m * a) := by
          have : 2 * a ≤ 2 * m * a := Nat.mul_le_mul_right _ (by omega)
          have := Nat.mul_le_mul (show 1 ≤ m - 1 by omega) (show 2 * a ≤ c + 2 * m * a by omega)
          omega
        rw [Nat.cast_sub h1]; push_cast [hE']; ring

end Subtr041

#print axioms Subtr041.slope_family
#print axioms Subtr041.last_family
