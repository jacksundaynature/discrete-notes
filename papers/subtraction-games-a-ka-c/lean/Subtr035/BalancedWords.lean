import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Balanced words and the recursion (2) of AMR-2026-041

Sections 3 and 4 of AMR-2026-041, for one fixed column. `σ t`: the letter `t` is S. `C t`: the number of
letters S before `t`. Each block of `L` letters has between `Lr/a - 1` and `Lr/a + 1` letters S (strictly).
`l` is the life of the letters O, and `W - 1 - l` that of the letters S.
-/

namespace Subtr035

structure Stream (a r W l : ℤ) (σ : ℕ → Prop) (C b : ℕ → ℤ) : Prop where
  ha : 0 < a
  hW : 2 ≤ W
  hl : 0 ≤ l
  hl' : l ≤ W - 1
  b0 : b 0 = 0
  step : ∀ t : ℕ, (σ t ∧ C (t + 1) = C t + 1 ∧ b (t + 1) = min ((t : ℤ) + 1) (b t + (W - l))) ∨
    (¬ σ t ∧ C (t + 1) = C t ∧ b (t + 1) = max 0 (b t - l))
  lo : ∀ p n : ℕ, p ≤ n → ((n : ℤ) - p) * r - a < a * (C n - C p)
  hi : ∀ p n : ℕ, p ≤ n → a * (C n - C p) < ((n : ℤ) - p) * r + a

namespace Stream

variable {a r W l : ℤ} {σ : ℕ → Prop} {C b : ℕ → ℤ}

/-- Exchange of O and S. -/
theorem dual (H : Stream a r W l σ C b) :
    Stream a (a - r) W (W - 1 - l) (fun t => ¬ σ t) (fun t => t - C t) (fun t => t - b t) where
  ha := H.ha
  hW := H.hW
  hl := by have := H.hl'; omega
  hl' := by have := H.hl; omega
  b0 := by simp [H.b0]
  step t := by
    rcases H.step t with ⟨h, h1, h2⟩ | ⟨h, h1, h2⟩
    · right; push_cast; exact ⟨not_not.2 h, by omega, by omega⟩
    · left; push_cast; exact ⟨h, by omega, by omega⟩
  lo p n h := by have := H.hi p n h; linarith
  hi p n h := by have := H.lo p n h; linarith

theorem bd (H : Stream a r W l σ C b) (t : ℕ) : 0 ≤ b t ∧ b t ≤ t := by
  have h1 := H.hl; have h2 := H.hl'
  induction t with
  | zero => simp [H.b0]
  | succ t ih => push_cast; rcases H.step t with ⟨-, -, h⟩ | ⟨-, -, h⟩ <;> omega

/-- The sum of the weights `W - l` (for S) and `-l` (for O) before `t`. -/
def D (W l : ℤ) (C : ℕ → ℤ) (t : ℕ) : ℤ := W * C t - l * t

theorem D_step (H : Stream a r W l σ C b) (t : ℕ) :
    (σ t ∧ D W l C (t + 1) = D W l C t + (W - l) ∧ b (t + 1) = min ((t : ℤ) + 1) (b t + (W - l))) ∨
    (¬ σ t ∧ D W l C (t + 1) = D W l C t - l ∧ b (t + 1) = max 0 (b t - l)) := by
  unfold D
  rcases H.step t with ⟨h, h1, h2⟩ | ⟨h, h1, h2⟩
  · left; exact ⟨h, by rw [h1]; push_cast; ring, h2⟩
  · right; exact ⟨h, by rw [h1]; push_cast; ring, h2⟩

theorem unroll_lo (H : Stream a r W l σ C b) {p n : ℕ} (h : p ≤ n) :
    b p + (D W l C n - D W l C p) ≤ b n ∨ ∃ v : ℕ, p < v ∧ v ≤ n ∧ v + (D W l C n - D W l C v) ≤ b n := by
  induction n, h using Nat.le_induction with
  | base => left; omega
  | succ n hn ih =>
    rcases H.D_step n with ⟨-, h1, h2⟩ | ⟨-, h1, h2⟩
    · by_cases hc : (n : ℤ) + 1 ≤ b n + (W - l)
      · right; exact ⟨n + 1, by omega, le_rfl, by push_cast; omega⟩
      · rcases ih with ih | ⟨v, v1, v2, ih⟩
        · left; omega
        · right; exact ⟨v, v1, by omega, by omega⟩
    · rcases ih with ih | ⟨v, v1, v2, ih⟩
      · left; omega
      · right; exact ⟨v, v1, by omega, by omega⟩

theorem unroll_hi (H : Stream a r W l σ C b) (n : ℕ) : b n ≤ 0 ∨ ∃ p : ℕ, p < n ∧ b n ≤ D W l C n - D W l C p := by
  induction n with
  | zero => left; rw [H.b0]
  | succ n ih =>
    rcases H.D_step n with ⟨-, h1, h2⟩ | ⟨-, h1, h2⟩
    · right
      rcases ih with ih | ⟨p, p1, ih⟩
      · exact ⟨n, by omega, by omega⟩
      · exact ⟨p, by omega, by omega⟩
    · rcases ih with ih | ⟨p, p1, ih⟩
      · left; have := H.hl; omega
      · by_cases hc : b n - l ≤ 0
        · left; omega
        · right; exact ⟨p, by omega, by omega⟩

theorem D_sub (p n : ℕ) : D W l C n - D W l C p = W * (C n - C p) - l * ((n : ℤ) - p) := by unfold D; ring

theorem D_lo (H : Stream a r W l σ C b) (hr : l * a ≤ W * r) {p n : ℕ} (h : p ≤ n) :
    -W < D W l C n - D W l C p := by
  have h1 := mul_lt_mul_of_pos_left (H.lo p n h) (show 0 < W by linarith [H.hW])
  have h2 := mul_le_mul_of_nonneg_left hr (show (0 : ℤ) ≤ (n : ℤ) - p by omega)
  rw [D_sub]
  refine lt_of_mul_lt_mul_left ?_ H.ha.le
  linarith [show a * (W * (C n - C p) - l * ((n : ℤ) - p)) = W * (a * (C n - C p)) - ((n : ℤ) - p) * (l * a) by ring,
    show W * (((n : ℤ) - p) * r - a) = ((n : ℤ) - p) * (W * r) - a * W by ring]

theorem D_hi' (H : Stream a r W l σ C b) {p n : ℕ} (h : p ≤ n) :
    a * (D W l C n - D W l C p) < ((n : ℤ) - p) * (W * r - l * a) + a * W := by
  have h1 := mul_lt_mul_of_pos_left (H.hi p n h) (show 0 < W by linarith [H.hW])
  rw [D_sub]
  linarith [show a * (W * (C n - C p) - l * ((n : ℤ) - p)) = W * (a * (C n - C p)) - ((n : ℤ) - p) * (l * a) by ring,
    show W * (((n : ℤ) - p) * r + a) = ((n : ℤ) - p) * (W * r - l * a) + ((n : ℤ) - p) * (l * a) + a * W by ring]

theorem D_hi (H : Stream a r W l σ C b) (hr : W * r ≤ l * a) {p n : ℕ} (h : p ≤ n) :
    D W l C n - D W l C p < W := by
  have h1 := H.D_hi' h
  have h2 := mul_nonneg (show (0 : ℤ) ≤ (n : ℤ) - p by omega) (show 0 ≤ l * a - W * r by linarith)
  refine lt_of_mul_lt_mul_left ?_ H.ha.le
  linarith [show ((n : ℤ) - p) * (l * a - W * r) = -(((n : ℤ) - p) * (W * r - l * a)) by ring]

theorem D_loW (H : Stream a r W l σ C b) (hr : l * a ≤ W * r) {p n : ℕ} (h : (n : ℤ) = p + W) :
    0 ≤ D W l C n - D W l C p := by
  have hW := H.hW
  have h1 := H.D_lo hr (show p ≤ n by omega)
  rw [D_sub, show (n : ℤ) - p = W by omega, show W * (C n - C p) - l * W = W * (C n - C p - l) by ring] at h1 ⊢
  have : -1 < C n - C p - l := lt_of_mul_lt_mul_left (by linarith) (show 0 ≤ W by omega)
  exact mul_nonneg (by omega) (by omega)

theorem D_hiW (H : Stream a r W l σ C b) (hr : W * r ≤ l * a) {p n : ℕ} (h : (n : ℤ) = p + W) :
    D W l C n - D W l C p ≤ 0 := by
  have hW := H.hW
  have h1 := H.D_hi hr (show p ≤ n by omega)
  rw [D_sub, show (n : ℤ) - p = W by omega, show W * (C n - C p) - l * W = W * (C n - C p - l) by ring] at h1 ⊢
  have : C n - C p - l < 1 := lt_of_mul_lt_mul_left (by linarith) (show 0 ≤ W by omega)
  exact mul_nonpos_of_nonneg_of_nonpos (by omega) (by omega)

/-- Section 4 (a) of AMR-2026-041: if `W r ≥ l a`, a particle O that visits in turn `t ≥ 2W - 3` is dead after the visit. -/
theorem ext_O (H : Stream a r W l σ C b) (hr : l * a ≤ W * r) {t : ℕ} (ht : 2 * W - 3 ≤ t) (hσ : ¬ σ t) : l ≤ b t := by
  have hW := H.hW
  have h1 : D W l C (t + 1) = D W l C t - l := by
    rcases H.D_step t with ⟨h, -⟩ | ⟨-, h, -⟩
    · exact absurd h hσ
    · exact h
  obtain ⟨p, hp⟩ : ∃ p : ℕ, (p : ℤ) = t + 1 - W := ⟨(t + 1 - W).toNat, by omega⟩
  have h2 := H.D_loW hr (p := p) (n := t + 1) (by push_cast; omega)
  have h3 := (H.bd p).1
  rcases H.unroll_lo (show p ≤ t by omega) with h | ⟨v, v1, v2, h⟩
  · omega
  · have := H.D_lo hr (show v ≤ t + 1 by omega)
    omega

/-- A sum over a long interval is at most a sum over an interval of length at most `W - 1`, or at most 0. -/
theorem short (H : Stream a r W l σ C b) (hr : W * r ≤ l * a) (n : ℕ) : ∀ k p : ℕ, n = p + k →
    D W l C n - D W l C p ≤ 0 ∨ ∃ q : ℕ, q < n ∧ (n : ℤ) - q ≤ W - 1 ∧ D W l C n - D W l C p ≤ D W l C n - D W l C q := by
  have hW := H.hW
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    intro p hp
    by_cases h0 : k = 0
    · left; subst h0; rw [show n = p by omega]; omega
    by_cases h1 : (k : ℤ) ≤ W - 1
    · right; exact ⟨p, by omega, by omega, le_rfl⟩
    · obtain ⟨w, hw⟩ : ∃ w : ℕ, (w : ℤ) = W := ⟨W.toNat, by omega⟩
      have h2 := H.D_hiW hr (p := p) (n := p + w) (by push_cast; omega)
      rcases ih (k - w) (by omega) (p + w) (by omega) with h | ⟨q, q1, q2, h⟩
      · left; omega
      · right; exact ⟨q, q1, q2, by omega⟩

/-- For Section 4 (c) of AMR-2026-041: let the second stream be the first one with one more letter at the beginning.
If `W r ≤ l a`, the two sequences agree from `t = 2W - 3` on. -/
theorem shift_eq (H : Stream a r W l σ C b) {σ' : ℕ → Prop} {C' b' : ℕ → ℤ} (H' : Stream a r W l σ' C' b')
    (hσ : ∀ t, σ' (t + 1) ↔ σ t) (hr : W * r ≤ l * a) {t : ℕ} (ht : 2 * W - 3 ≤ t) : b' (t + 1) = b t := by
  have hW := H.hW
  have hl := H.hl
  have hl' := H.hl'
  have hD : ∀ n : ℕ, D W l C' (n + 1) - D W l C n = D W l C' 1 - D W l C 0 := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih =>
      rcases H.D_step n with ⟨h1, h2, -⟩ | ⟨h1, h2, -⟩ <;> rcases H'.D_step (n + 1) with ⟨h3, h4, -⟩ | ⟨h3, h4, -⟩
      · omega
      · exact absurd ((hσ n).2 h1) h3
      · exact absurd ((hσ n).1 h3) h1
      · omega
  have ge : ∀ n : ℕ, b n ≤ b' (n + 1) := by
    intro n
    induction n with
    | zero => rw [H.b0]; exact (H'.bd 1).1
    | succ n ih =>
      rcases H.D_step n with ⟨h1, -, h2⟩ | ⟨h1, -, h2⟩ <;> rcases H'.D_step (n + 1) with ⟨h3, -, h4⟩ | ⟨h3, -, h4⟩
      · push_cast at h4; omega
      · exact absurd ((hσ n).2 h1) h3
      · exact absurd ((hσ n).1 h3) h1
      · omega
  refine le_antisymm ?_ (ge t)
  have b0 := (H.bd t).1
  rcases H'.unroll_hi (t + 1) with h | ⟨p, p1, h⟩
  · omega
  rcases H'.short hr (t + 1) (t + 1 - p) p (by omega) with h5 | ⟨q, q1, q2, h5⟩
  · omega
  push_cast at q2
  obtain ⟨q, rfl⟩ : ∃ q', q = q' + 1 := ⟨q - 1, by omega⟩
  push_cast at q2
  have e1 := hD t
  have e2 := hD q
  have b1 := (H.bd q).1
  rcases H.unroll_lo (show q ≤ t by omega) with h6 | ⟨v, v1, v2, h6⟩
  · omega
  · have := H.D_hi hr (show q ≤ v by omega)
    omega

/-- For the conclusion of Section 4 of AMR-2026-041: if `W r < l a`, then in every column
some O is alive after some late turn. -/
theorem alive_O (H : Stream a r W l σ C b) (hr : W * r < l * a) {T : ℕ} (hT : 2 * W - 3 ≤ T) :
    ∃ t : ℕ, T ≤ t ∧ ¬ σ t ∧ b t < l := by
  by_contra hcon
  push Not at hcon
  have hW := H.hW
  have ha := H.ha
  have top : ∀ n : ℕ, b n ≤ W - 1 := by
    intro n
    rcases H.unroll_hi n with h | ⟨p, p1, h⟩
    · omega
    · have := H.D_hi hr.le (show p ≤ n by omega); omega
  have lin : ∀ n : ℕ, b (T + n) = b T + (D W l C (T + n) - D W l C T) := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      have h1 := top (T + n + 1)
      rcases H.D_step (T + n) with ⟨-, h2, h3⟩ | ⟨h0, h2, h3⟩
      · rw [← add_assoc]; push_cast at h3; omega
      · have := hcon (T + n) (by omega) h0
        rw [← add_assoc]; omega
  obtain ⟨n, hn⟩ : ∃ n : ℕ, (n : ℤ) = 2 * (a * W) := ⟨(2 * (a * W)).toNat, Int.toNat_of_nonneg (by positivity)⟩
  have h1 := H.D_hi' (show T ≤ T + n by omega)
  have h2 := lin n
  have h3 := (H.bd (T + n)).1
  have h4 := top T
  have h5 : (n : ℤ) ≤ n * (l * a - W * r) := le_mul_of_one_le_right (by omega) (by omega)
  have h6 : D W l C (T + n) - D W l C T < -W := by
    refine lt_of_mul_lt_mul_left ?_ ha.le
    push_cast at h1
    linarith [show ((T : ℤ) + n - T) * (W * r - l * a) = -(n * (l * a - W * r)) by ring]
  omega

end Stream

end Subtr035

#print axioms Subtr035.Stream.ext_O
#print axioms Subtr035.Stream.shift_eq
#print axioms Subtr035.Stream.alive_O
