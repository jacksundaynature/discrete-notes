import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.SplitIfs
import Mathlib.Order.Lattice.Nat

/-!
# Subtraction games {a, 2ma, c}: letters, types and states

"The paper" is AMR-2026-035, `papers/subtraction-games-a-ka-c/paper.md` in the repository `discrete-notes`; this file is
about its Sections 2 and 3. `k = 2m`, `K = 2m + 1`. All places are integers.
* `mex3`: the mex of three letters.
* `typ m P y`: the letter at `y` of the sequence of type `P`.
* `cell m X r x`: the letter at the place `x` (`0 ≤ x ≤ 2m`) of row `r` of the state `X`.
* `val m X z`: the letter of `X` at the distance `z` from the anchor (the first place of row 1).
-/

namespace Subtr035

/-- The least natural number different from `a`, `b`, `c`. -/
def mex3 (a b c : ℕ) : ℕ :=
  if a ≠ 0 ∧ b ≠ 0 ∧ c ≠ 0 then 0 else if a ≠ 1 ∧ b ≠ 1 ∧ c ≠ 1 then 1 else
    if a ≠ 2 ∧ b ≠ 2 ∧ c ≠ 2 then 2 else 3

theorem mex3_eq_sInf (a b c : ℕ) : mex3 a b c = sInf {n | n ≠ a ∧ n ≠ b ∧ n ≠ c} := by
  have h : mex3 a b c ∈ {n | n ≠ a ∧ n ≠ b ∧ n ≠ c} := by
    simp only [Set.mem_ofPred_eq]; unfold mex3; split_ifs <;> omega
  refine le_antisymm ?_ (Nat.sInf_le h)
  have h2 : sInf {n | n ≠ a ∧ n ≠ b ∧ n ≠ c} ∈ {n | n ≠ a ∧ n ≠ b ∧ n ≠ c} := Nat.sInf_mem ⟨_, h⟩
  simp only [Set.mem_ofPred_eq] at h2
  generalize sInf {n | n ≠ a ∧ n ≠ b ∧ n ≠ c} = s at *
  unfold mex3; split_ifs <;> omega

/-- The value `v` is the mex of `a, b, c`, in a form for `omega`. -/
def Ok (v a b c : ℕ) : Prop :=
  (a ≠ v ∧ b ≠ v ∧ c ≠ v) ∧ v ≤ 3 ∧ (0 < v → a = 0 ∨ b = 0 ∨ c = 0) ∧ (1 < v → a = 1 ∨ b = 1 ∨ c = 1) ∧
    (2 < v → a = 2 ∨ b = 2 ∨ c = 2)

theorem Ok.eq {v a b c : ℕ} (h : Ok v a b c) : v = mex3 a b c := by
  unfold Ok at h; unfold mex3; split_ifs <;> omega

/-! ### Rows -/

/-- `T_h`: the row of type `h`. -/
def T (h x : ℤ) : ℕ :=
  if x = h then 2 else if x < h then (if (x + h) % 2 = 0 then 0 else 1) else if (x + h) % 2 = 0 then 1 else 0

/-- `2 (32)^i (01)^(m-i)` -/
def rO (i x : ℤ) : ℕ :=
  if x ≤ 2 * i then (if x % 2 = 0 then 2 else 3) else if x % 2 = 0 then 1 else 0

/-- `2 (32)^(m-1) 30` -/
def rB (m x : ℤ) : ℕ := if x = 2 * m then 0 else if x % 2 = 0 then 2 else 3

/-- `13 (01)^(m-1) 0` -/
def rD (x : ℤ) : ℕ := if x = 0 then 1 else if x = 1 then 3 else if x % 2 = 0 then 0 else 1

/-- `2 (01)^(i-1) (23)^(m-i) 20` -/
def rA (m i x : ℤ) : ℕ :=
  if x = 0 then 2 else if x = 2 * m then 0 else if x ≤ 2 * i - 2 then (if x % 2 = 0 then 1 else 0) else
    if x % 2 = 0 then 3 else 2

/-- `(10)^(i-1) 1 (23)^(m-u-i) 2 (01)^u 0` -/
def rW (m i u x : ℤ) : ℕ :=
  if x ≤ 2 * i - 2 then (if x % 2 = 0 then 1 else 0) else if x < 2 * (m - u) then (if x % 2 = 0 then 3 else 2)
    else if x % 2 = 0 then 0 else 1

/-- The states of Section 3. -/
inductive St
  | zero
  | O (i : ℤ)
  | S (i u : ℤ)

/-- The states of the paper: `O_i` for `1 ≤ i ≤ m - 1`, `S_{i,u}` for `1 ≤ i ≤ m`, `0 ≤ u ≤ m - i`. -/
def St.Valid (m : ℤ) : St → Prop
  | zero => True
  | O i => 1 ≤ i ∧ i ≤ m - 1
  | S i u => 1 ≤ i ∧ i ≤ m ∧ 0 ≤ u ∧ u ≤ m - i

def cell (m : ℤ) : St → ℤ → ℤ → ℕ
  | .zero, _, x => T 0 x
  | .O i, r, x => if r ≤ 0 then T 0 x else if r = 1 then rO i x else T (2 * i) x
  | .S i u, r, x =>
    if r ≤ 0 then T 0 x else if u = 0 then
      (if i = 1 then (if r = 1 then rB m x else if r = 2 then rD x else T 1 x) else
        if r = 1 then rA m i x else T (2 * i - 1) x)
    else if r = 1 then rA m m x else if r ≤ u then T (2 * (m - r) + 1) x else if r = u + 1 then rW m i u x else
      T (2 * i - 1) x

def val (m : ℤ) (X : St) (z : ℤ) : ℕ := cell m X (z / (2 * m + 1) + 1) (z % (2 * m + 1))

/-- The letter at `y` of the sequence of type `P`. -/
def typ (m P y : ℤ) : ℕ :=
  if (y - P) % (2 * m + 1) = 0 then 2 else if ((y - P) % (2 * m + 1) - 1) % 2 = 0 then 0 else 1

theorem coord {m w r x : ℤ} (hm : 0 ≤ m) (h : w = (2 * m + 1) * r + x) (h0 : 0 ≤ x) (h1 : x ≤ 2 * m) :
    w / (2 * m + 1) = r ∧ w % (2 * m + 1) = x := by
  rw [Int.ediv_emod_unique (by omega)]
  exact ⟨by rw [h]; ring, h0, by omega⟩

theorem val_at {m w : ℤ} {X : St} (r x : ℤ) (hm : 0 ≤ m) (h : w = (2 * m + 1) * r + x) (h0 : 0 ≤ x)
    (h1 : x ≤ 2 * m) : val m X w = cell m X (r + 1) x := by
  obtain ⟨a, b⟩ := coord hm h h0 h1
  unfold val; rw [a, b]

theorem typ_at {m P w : ℤ} (r x : ℤ) (hm : 0 ≤ m) (h : w = (2 * m + 1) * r + x) (h0 : 0 ≤ x)
    (h1 : x ≤ 2 * m) (hP : 0 ≤ P) (hP' : P ≤ 2 * m) : typ m P w = T P x := by
  unfold typ T
  by_cases hx : P ≤ x
  · obtain ⟨-, b⟩ := coord (w := w - P) (r := r) (x := x - P) hm (by rw [h]; ring) (by omega) (by omega)
    rw [b]; split_ifs <;> omega
  · obtain ⟨-, b⟩ := coord (w := w - P) (r := r - 1) (x := x - P + (2 * m + 1)) hm (by rw [h]; ring)
      (by omega) (by omega)
    rw [b]; split_ifs <;> omega

theorem typ_congr {m P Q y z : ℤ} (t : ℤ) (h : y - P = z - Q + (2 * m + 1) * t) : typ m P y = typ m Q z := by
  unfold typ; rw [h, Int.add_mul_emod_self_left]

theorem val_neg {m z : ℤ} {X : St} (hm : 0 ≤ m) (hz : z < 0) : val m X z = typ m 0 z := by
  have h0 := Int.emod_nonneg z (show (2 * m + 1) ≠ 0 by omega)
  have h1 := Int.emod_lt_of_pos z (show 0 < 2 * m + 1 by omega)
  have h2 := Int.mul_ediv_add_emod z (2 * m + 1)
  have h3 : z / (2 * m + 1) < 0 := Int.ediv_neg_of_neg_of_pos hz (by omega)
  rw [typ_at (z / (2 * m + 1)) (z % (2 * m + 1)) hm h2.symm h0 (by omega) le_rfl (by omega)]
  unfold val
  cases X
  · rfl
  all_goals · simp only [cell]; rw [if_pos (by omega)]

/-- Two sequences with the same `k` letters before `A` and the same recurrence on `[A, hi]` are equal there. -/
theorem unique {m A hi : ℤ} {G H u : ℤ → ℕ} (hm : 1 ≤ m) (h0 : ∀ y, A - 2 * m ≤ y → y < A → G y = H y)
    (hG : ∀ y, A ≤ y → y ≤ hi → G y = mex3 (G (y - 1)) (G (y - 2 * m)) (u y))
    (hH : ∀ y, A ≤ y → y ≤ hi → H y = mex3 (H (y - 1)) (H (y - 2 * m)) (u y)) :
    ∀ y, A - 2 * m ≤ y → y ≤ hi → G y = H y := by
  have : ∀ n : ℕ, ∀ y, A - 2 * m ≤ y → y ≤ hi → y < A + n → G y = H y := by
    intro n
    induction n with
    | zero => intro y a b c; exact h0 y a (by simpa using c)
    | succ n ih =>
      intro y a b c
      push_cast at c
      by_cases hy : y < A
      · exact h0 y a hy
      · rw [hG y (by omega) b, hH y (by omega) b, ih (y - 1) (by omega) (by omega) (by omega),
          ih (y - 2 * m) (by omega) (by omega) (by omega)]
  intro y a b
  exact this (y - A + 1).toNat y a b (by omega)

end Subtr035
