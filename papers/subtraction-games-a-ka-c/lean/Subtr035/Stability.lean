import Subtr035.SignCounts
import Subtr035.BalancedWords

/-!
# After turn `k - 1` the states are constant, and the class that survives

`e = ⌊c/a⌋ = Kq + j`, `0 ≤ j ≤ k = 2m`, so `c = Kaq + ja + s`. This is the part of Section 4 of
AMR-2026-041 that does not use the game. The three cases after turn `T = 2m - 1 = k - 1` are `RegS`, `RegO`, `RegN`.
-/

namespace Subtr035

/-- Only class S is alive: all signs are `1`, all states are `0` or `S_{i,m-i}`, and some state is not `0`. -/
def RegS (m a e s : ℤ) : Prop := ∀ t : ℕ, 2 * m - 1 ≤ t →
  (∀ x, 0 ≤ x → x < a → (run m a e s t x).sg = 1 ∧ ((run m a e s t x).st = .zero ∨
    ∃ i, 1 ≤ i ∧ i ≤ m ∧ (run m a e s t x).st = .S i (m - i))) ∧
  ∃ x, 0 ≤ x ∧ x < a ∧ (run m a e s t x).st ≠ .zero

/-- Only class O is alive: all signs are `-1`, all states are `0` or `O_i`, and some state is not `0`. -/
def RegO (m a e s : ℤ) : Prop := ∀ t : ℕ, 2 * m - 1 ≤ t →
  (∀ x, 0 ≤ x → x < a → (run m a e s t x).sg = -1 ∧ ((run m a e s t x).st = .zero ∨
    ∃ i, 1 ≤ i ∧ i ≤ m - 1 ∧ (run m a e s t x).st = .O i)) ∧
  ∃ x, 0 ≤ x ∧ x < a ∧ (run m a e s t x).st ≠ .zero

/-- No particle is alive. -/
def RegN (m a e s : ℤ) : Prop := ∀ t : ℕ, 2 * m - 1 ≤ t → ∀ x, 0 ≤ x → x < a → (run m a e s t x).st = .zero

/-- The condition of the table of Theorem 1 for `p = c + a`. -/
def tabS (m a j s : ℤ) : Prop :=
  if j = 2 * m then 0 < s else if j % 2 = 0 then (m + 1) * s < (m - j / 2) * a else (j / 2 + 1) * a < m * s

/-- The condition of the table of Theorem 1 for `p = c + ka`. -/
def tabO (m a j s : ℤ) : Prop :=
  j ≠ 2 * m ∧ if j % 2 = 0 then (m + 1 - j / 2) * a < (m + 1) * s else m * s < j / 2 * a

theorem org_succ (a s : ℤ) (t : ℕ) : ∀ x, org a s (t + 1) x = prv a s (org a s t x) := by
  induction t with
  | zero => intro x; rfl
  | succ t ih => intro x; rw [org, ih]; rfl

theorem org_mem {a s : ℤ} (hs : 0 ≤ s) (hs' : s < a) (t : ℕ) : ∀ x, 0 ≤ x → x < a →
    0 ≤ org a s t x ∧ org a s t x < a := by
  induction t with
  | zero => intro x h0 h1; exact ⟨h0, h1⟩
  | succ t ih => intro x h0 h1; obtain ⟨p0, p1⟩ := prv_mem hs hs' h0 h1; exact ih _ p0 p1

/-- The number of turns before `t` in which the origin is less than `s`. -/
def cnt (a s x : ℤ) : ℕ → ℤ
  | 0 => 0
  | t + 1 => cnt a s x t + if org a s t x < s then 1 else 0

/-- The balance of the word: the letters are given by a rotation. -/
theorem cnt_eq (a s x : ℤ) (t : ℕ) : a * cnt a s x t = org a s t x - x + t * s := by
  induction t with
  | zero => simp [cnt, org]
  | succ t ih =>
    rw [org_succ, cnt, prv, mul_add, ih]; push_cast
    split_ifs <;> ring

theorem cnt_bal {a s x : ℤ} (hs : 0 ≤ s) (hs' : s < a) (h0 : 0 ≤ x) (h1 : x < a) (p n : ℕ) :
    ((n : ℤ) - p) * s - a < a * (cnt a s x n - cnt a s x p) ∧ a * (cnt a s x n - cnt a s x p) < ((n : ℤ) - p) * s + a := by
  have a1 := cnt_eq a s x n
  have a2 := cnt_eq a s x p
  obtain ⟨b1, b2⟩ := org_mem hs hs' n x h0 h1
  obtain ⟨b3, b4⟩ := org_mem hs hs' p x h0 h1
  constructor <;> linarith [show a * (cnt a s x n - cnt a s x p) = a * cnt a s x n - a * cnt a s x p by ring,
    show ((n : ℤ) - p) * s = n * s - p * s by ring]

theorem ptyp_eq {m e s q j x : ℤ} (hm : 2 ≤ m) (he : e = (2 * m + 1) * q + j) (h0 : 0 ≤ j) (h1 : j ≤ 2 * m) :
    ptyp m e s x = if x < s then (if j = 2 * m then 2 * m else 2 * m - j - 1) else 2 * m - j := by
  unfold ptyp dly
  split_ifs with h h2
  · exact (coord (r := -q - 1) (by omega) (by rw [he, h2]; ring) (by omega) (by omega)).2
  · exact (coord (r := -q) (by omega) (by rw [he]; ring) (by omega) (by omega)).2
  · exact (coord (r := -q) (by omega) (by rw [he]; ring) (by omega) (by omega)).2

/-- The columns follow streams with the weights `W`, `l` and the rate `r / a`. -/
def Fam (m a e s r W l : ℤ) : Prop := W ≤ m + 1 ∧ ∀ x, 0 ≤ x → x < a →
  (∃ C, Stream a r W l (fun t => ptyp m e s (org a s t x) % 2 = 0) C fun t => sgG m a e s t x) ∧
  ∀ t, lif m (ptyp m e s (org a s t x)) = if ptyp m e s (org a s t x) % 2 = 0 then W - 1 - l else l

theorem fam_even {m a e s q i : ℤ} (hm : 2 ≤ m) (hs : 0 ≤ s) (hs' : s < a) (he : e = (2 * m + 1) * q + 2 * i)
    (h0 : 0 ≤ i) (h1 : i < m) : Fam m a e s (a - s) (m + 1) i := by
  refine ⟨le_rfl, fun x x0 x1 => ?_⟩
  have hP : ∀ t, ptyp m e s (org a s t x) = if org a s t x < s then 2 * m - 2 * i - 1 else 2 * m - 2 * i := fun t => by
    rw [ptyp_eq hm he (by omega) (by omega), if_neg (show ¬ 2 * i = 2 * m by omega)]
  have hL : ∀ t, lif m (ptyp m e s (org a s t x)) = if ptyp m e s (org a s t x) % 2 = 0 then m + 1 - 1 - i else i := fun t => by
    rw [hP]; unfold lif; split_ifs <;> omega
  refine ⟨⟨fun t => t - cnt a s x t, ⟨by omega, by omega, h0, by omega, rfl, fun t => ?_, fun p n _ => ?_, fun p n _ => ?_⟩⟩, hL⟩
  · have h2 := lemmaA_rec (e := e) hm hs hs' t x0 x1
    rw [hL t] at h2
    have h3 := hP t
    simp only [cnt]; push_cast
    by_cases hz : org a s t x < s
    · rw [if_pos hz] at h3 ⊢
      right; rw [if_pos (by omega), if_neg (by omega)] at h2; exact ⟨by omega, by omega, h2⟩
    · rw [if_neg hz] at h3 ⊢
      left; rw [if_neg (by omega), if_pos (by omega)] at h2; exact ⟨by omega, by omega, by omega⟩
  · have := (cnt_bal hs hs' x0 x1 p n).2; linarith
  · have := (cnt_bal hs hs' x0 x1 p n).1; linarith

theorem fam_odd {m a e s q i : ℤ} (hm : 2 ≤ m) (hs : 0 ≤ s) (hs' : s < a) (he : e = (2 * m + 1) * q + (2 * i + 1))
    (h0 : 0 ≤ i) (h1 : i < m) : Fam m a e s s m i := by
  refine ⟨by omega, fun x x0 x1 => ?_⟩
  have hP : ∀ t, ptyp m e s (org a s t x) = if org a s t x < s then 2 * m - 2 * i - 2 else 2 * m - 2 * i - 1 := fun t => by
    rw [ptyp_eq hm he (by omega) (by omega), if_neg (show ¬ 2 * i + 1 = 2 * m by omega)]; split_ifs <;> omega
  have hL : ∀ t, lif m (ptyp m e s (org a s t x)) = if ptyp m e s (org a s t x) % 2 = 0 then m - 1 - i else i := fun t => by
    rw [hP]; unfold lif; split_ifs <;> omega
  refine ⟨⟨fun t => cnt a s x t, ⟨by omega, by omega, h0, by omega, rfl, fun t => ?_, fun p n _ => ?_, fun p n _ => ?_⟩⟩, hL⟩
  · have h2 := lemmaA_rec (e := e) hm hs hs' t x0 x1
    rw [hL t] at h2
    have h3 := hP t
    simp only [cnt]
    by_cases hz : org a s t x < s
    · rw [if_pos hz] at h3 ⊢
      left; rw [if_neg (by omega), if_pos (by omega)] at h2; exact ⟨by omega, by omega, by omega⟩
    · rw [if_neg hz] at h3 ⊢
      right; rw [if_pos (by omega), if_neg (by omega)] at h2; exact ⟨by omega, by omega, h2⟩
  · exact (cnt_bal hs hs' x0 x1 p n).1
  · exact (cnt_bal hs hs' x0 x1 p n).2

section
variable {m a e s r W l : ℤ} (hm : 2 ≤ m) (hs : 0 ≤ s) (hs' : s < a) (H : Fam m a e s r W l)
include hm hs hs' H

theorem dead_O (hr : l * a ≤ W * r) {t : ℕ} (ht : 2 * m - 1 ≤ t) {x : ℤ} (h0 : 0 ≤ x) (h1 : x < a)
    (hP : ptyp m e s (org a s t x) % 2 = 1) : (run m a e s t x).st = .zero := by
  obtain ⟨hW, H⟩ := H
  obtain ⟨⟨C, hC⟩, hL⟩ := H x h0 h1
  have h2 := hC.ext_O hr (t := t) (by omega) (by omega)
  rw [((lemmaA (e := e) hm hs hs' t x h0 h1).2.1 hP).1, hL t, if_neg (by omega), stO, if_neg (by omega)]

theorem dead_S (hr : W * r ≤ (l + 1) * a) {t : ℕ} (ht : 2 * m - 1 ≤ t) {x : ℤ} (h0 : 0 ≤ x) (h1 : x < a)
    (hP : ptyp m e s (org a s t x) % 2 = 0) : (run m a e s t x).st = .zero := by
  obtain ⟨hW, H⟩ := H
  obtain ⟨⟨C, hC⟩, hL⟩ := H x h0 h1
  have h2 := hC.dual.ext_O (by linarith) (t := t) (by omega) (not_not.2 hP)
  rw [((lemmaA (e := e) hm hs hs' t x h0 h1).2.2 hP).1, hL t, if_pos hP, stS, if_neg (by omega)]

theorem sg_O (hr : W * r ≤ l * a) {t : ℕ} (ht : 2 * m - 1 ≤ t) {x : ℤ} (h0 : 0 ≤ x) (h1 : x < a) :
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

theorem sg_S (hr : (l + 1) * a ≤ W * r) {t : ℕ} (ht : 2 * m - 1 ≤ t) {x : ℤ} (h0 : 0 ≤ x) (h1 : x < a) :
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

omit H hm in
/-- If all particles are dead, they stay dead. -/
theorem all_dead {t : ℕ} (h : ∀ x, 0 ≤ x → x < a → (run m a e s t x).st = .zero) (n : ℕ) :
    ∀ x, 0 ≤ x → x < a → (run m a e s (t + n) x).st = .zero := by
  induction n with
  | zero => exact h
  | succ n ih =>
    intro x h0 h1
    obtain ⟨p0, p1⟩ := prv_mem hs hs' h0 h1
    exact ((visit_sg m a e s (t + n) x).1 (ih _ p0 p1)).1

theorem reg_O (hr : W * r < l * a) : RegO m a e s := by
  have hW := H.1
  have hl : (l + 1) * a = l * a + a := by ring
  intro t ht
  constructor
  · intro x h0 h1
    refine ⟨sg_O hm hs hs' H hr.le ht h0 h1, ?_⟩
    rcases (show ptyp m e s (org a s t x) % 2 = 0 ∨ ptyp m e s (org a s t x) % 2 = 1 by omega) with hP | hP
    · left; exact dead_S hm hs hs' H (by omega) ht h0 h1 hP
    · obtain ⟨v, -⟩ := run_inv (e := e) hm hs hs' t x h0 h1
      rw [((lemmaA (e := e) hm hs hs' t x h0 h1).2.1 hP).1] at v ⊢
      unfold stO at v ⊢
      split_ifs at v ⊢
      · right; exact ⟨_, v.1, v.2, rfl⟩
      · left; rfl
  · by_contra hcon
    push Not at hcon
    obtain ⟨⟨C, hC⟩, hL⟩ := H.2 0 le_rfl (by omega)
    obtain ⟨t', t1, t2, t3⟩ := hC.alive_O hr (T := t) (by omega)
    have h1 := all_dead hs hs' (t := t) (fun x h0 h1 => hcon x h0 h1) (t' - t) 0 le_rfl (by omega)
    rw [show t + (t' - t) = t' by omega,
      ((lemmaA (e := e) hm hs hs' t' 0 le_rfl (by omega)).2.1 (by omega)).1, hL t', if_neg t2, stO,
      if_pos t3] at h1
    exact absurd h1 (by simp)

theorem reg_S (hr : (l + 1) * a < W * r) : RegS m a e s := by
  have hW := H.1
  have hl : (l + 1) * a = l * a + a := by ring
  intro t ht
  constructor
  · intro x h0 h1
    refine ⟨sg_S hm hs hs' H hr.le ht h0 h1, ?_⟩
    rcases (show ptyp m e s (org a s t x) % 2 = 1 ∨ ptyp m e s (org a s t x) % 2 = 0 by omega) with hP | hP
    · left; exact dead_O hm hs hs' H (by omega) ht h0 h1 hP
    · obtain ⟨⟨C, hC⟩, hL⟩ := H.2 x h0 h1
      have b := hC.bd t
      have l1 := hC.hl
      have l2 := hC.hl'
      rw [((lemmaA (e := e) hm hs hs' t x h0 h1).2.2 hP).1, hL t, if_pos hP]
      unfold stS
      split_ifs
      · right; exact ⟨m + 1 - (W - 1 - l) + (t - sgG m a e s t x), by omega, by omega, by congr 1; omega⟩
      · left; rfl
  · by_contra hcon
    push Not at hcon
    obtain ⟨⟨C, hC⟩, hL⟩ := H.2 0 le_rfl (by omega)
    obtain ⟨t', t1, t2, t3⟩ := hC.dual.alive_O (by linarith) (T := t) (by omega)
    have h1 := all_dead hs hs' (t := t) (fun x h0 h1 => hcon x h0 h1) (t' - t) 0 le_rfl (by omega)
    have hP := not_not.1 t2
    rw [show t + (t' - t) = t' by omega,
      ((lemmaA (e := e) hm hs hs' t' 0 le_rfl (by omega)).2.2 hP).1, hL t', if_pos hP, stS, if_pos t3] at h1
    exact absurd h1 (by simp)

theorem reg_N (h1 : l * a ≤ W * r) (h2 : W * r ≤ (l + 1) * a) : RegN m a e s := by
  intro t ht x x0 x1
  rcases (show ptyp m e s (org a s t x) % 2 = 1 ∨ ptyp m e s (org a s t x) % 2 = 0 by omega) with hP | hP
  · exact dead_O hm hs hs' H h1 ht x0 x1 hP
  · exact dead_S hm hs hs' H h2 ht x0 x1 hP

end

/-- The residues `j = k`: all signs are `1`. -/
theorem last_G {m a e s q : ℤ} (hm : 2 ≤ m) (hs : 0 ≤ s) (hs' : s < a) (he : e = (2 * m + 1) * q + 2 * m) (t : ℕ) :
    ∀ x, 0 ≤ x → x < a → sgG m a e s t x = t := by
  induction t with
  | zero => intro x _ _; rfl
  | succ t ih =>
    intro x h0 h1
    have hP := ptyp_eq (s := s) (x := org a s t x) hm he (by omega) le_rfl
    rw [if_pos rfl] at hP
    rw [lemmaA_rec hm hs hs' t h0 h1, ih x h0 h1, if_neg (by split_ifs at hP <;> omega)]
    have : 0 ≤ lif m (ptyp m e s (org a s t x)) := by unfold lif; split_ifs at hP ⊢ <;> omega
    push_cast; omega

theorem last_st {m a e s q : ℤ} (hm : 2 ≤ m) (hs : 0 ≤ s) (hs' : s < a) (he : e = (2 * m + 1) * q + 2 * m) {t : ℕ}
    (ht : 2 * m - 1 ≤ t) {x : ℤ} (h0 : 0 ≤ x) (h1 : x < a) : (run m a e s t x).sg = 1 ∧
    (run m a e s t x).st = if org a s t x < s then .S 1 (m - 1) else .zero := by
  have hP := ptyp_eq (s := s) (x := org a s t x) hm he (by omega) le_rfl
  rw [if_pos rfl] at hP
  constructor
  · obtain ⟨p0, p1⟩ := prv_mem hs hs' h0 h1
    have h3 := sgG_succ m a e s t x
    rw [last_G hm hs hs' he _ x h0 h1, last_G hm hs hs' he _ _ p0 p1] at h3
    obtain ⟨-, h4 | h4, -⟩ := run_inv (e := e) hm hs hs' t x h0 h1
    · exact h4
    · rw [if_neg (by omega)] at h3; push_cast at h3; omega
  · rw [((lemmaA (e := e) hm hs hs' t x h0 h1).2.2 (by split_ifs at hP <;> omega)).1, last_G hm hs hs' he _ x h0 h1]
    unfold stS lif
    split_ifs at hP ⊢ <;> first | rfl | (exfalso; omega) | (congr 1 <;> omega)

theorem org_surj {a s : ℤ} (hs : 0 ≤ s) (hs' : s < a) (t : ℕ) : ∃ x, 0 ≤ x ∧ x < a ∧ org a s t x = 0 := by
  induction t with
  | zero => exact ⟨0, le_rfl, by omega, rfl⟩
  | succ t ih =>
    obtain ⟨x, h0, h1, h⟩ := ih
    refine ⟨if x + s < a then x + s else x + s - a, by split_ifs <;> omega, by split_ifs <;> omega, ?_⟩
    rw [org, ← h]; congr 1; unfold prv; split_ifs <;> omega

/-- **The surviving class** (the conditions of the table of Theorem 1 of AMR-2026-035), and constancy after
turn `k - 1` (Section 4 of AMR-2026-041). -/
theorem survivors {m a e s q j : ℤ} (hm : 2 ≤ m) (hs : 0 ≤ s) (hs' : s < a) (he : e = (2 * m + 1) * q + j)
    (h0 : 0 ≤ j) (h1 : j ≤ 2 * m) : (tabS m a j s → RegS m a e s) ∧ (tabO m a j s → RegO m a e s) ∧
      (¬ tabS m a j s → ¬ tabO m a j s → RegN m a e s) := by
  unfold tabS tabO
  by_cases hj : j = 2 * m
  · subst hj
    simp only [if_true, ne_eq, not_true_eq_false, false_and, false_imp_iff, true_and, not_false_eq_true, true_imp_iff]
    constructor
    · intro h t ht
      constructor
      · intro x x0 x1
        obtain ⟨a1, a2⟩ := last_st hm hs hs' he ht x0 x1
        refine ⟨a1, ?_⟩
        rw [a2]; split_ifs
        · right; exact ⟨1, le_rfl, by omega, rfl⟩
        · left; rfl
      · obtain ⟨x, x0, x1, hx⟩ := org_surj hs hs' t
        refine ⟨x, x0, x1, ?_⟩
        rw [(last_st hm hs hs' he ht x0 x1).2, hx, if_pos h]; simp
    · intro h t ht x x0 x1
      rw [(last_st hm hs hs' he ht x0 x1).2, if_neg]
      have := (org_mem hs hs' t x x0 x1).1; omega
  · simp only [ne_eq, hj, not_false_eq_true, true_and, if_false]
    by_cases h2 : j % 2 = 0
    · obtain ⟨i, rfl⟩ : ∃ i, j = 2 * i := ⟨j / 2, by omega⟩
      simp only [if_pos h2, show 2 * i / 2 = i by omega, not_lt]
      have F := fam_even hm hs hs' he (by omega) (by omega)
      exact ⟨fun h => reg_S hm hs hs' F (by linarith), fun h => reg_O hm hs hs' F (by linarith),
        fun h h' => reg_N hm hs hs' F (by linarith) (by linarith)⟩
    · obtain ⟨i, rfl⟩ : ∃ i, j = 2 * i + 1 := ⟨j / 2, by omega⟩
      simp only [if_neg h2, show (2 * i + 1) / 2 = i by omega, not_lt]
      have F := fam_odd hm hs hs' he (by omega) (by omega)
      exact ⟨fun h => reg_S hm hs hs' F h, fun h => reg_O hm hs hs' F h, fun h h' => reg_N hm hs hs' F h' h⟩

end Subtr035

#print axioms Subtr035.survivors
