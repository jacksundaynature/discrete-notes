import Subtr035.Lemmas6And7
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

/-!
# From the game to the columns (Section 2 of the paper)

`IsGrundy S g`: `g` is the Grundy sequence of the subtraction game with the moves `S`.
`ext g`: `g` on `ℤ`, with the letter 4 at negative places. The letter 4 never changes a mex of three letters, so
this is the same as leaving out the terms with negative arguments.
`col g a x y = g (y a + x)`: the column `x`.
-/

namespace Subtr035

/-- `g(n) = mex {g(n-s) : s ∈ S, s ≤ n}`. -/
def IsGrundy (S : Finset ℕ) (g : ℕ → ℕ) : Prop := ∀ n, g n = sInf {v | ∀ s ∈ S, s ≤ n → v ≠ g (n - s)}

theorem IsGrundy.unique {S : Finset ℕ} {g h : ℕ → ℕ} (hS : ∀ s ∈ S, 0 < s) (hg : IsGrundy S g) (hh : IsGrundy S h) :
    g = h := by
  funext n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    rw [hg n, hh n]
    congr 1; ext v
    simp only [Set.mem_ofPred_eq]
    refine forall_congr' fun s => forall_congr' fun hs => forall_congr' fun hn => ?_
    rw [ih (n - s) (by have := hS s hs; omega)]

theorem exists_isGrundy {S : Finset ℕ} (hS : ∀ s ∈ S, 0 < s) : ∃ g, IsGrundy S g := by
  let F : (n : ℕ) → ((k : ℕ) → k < n → ℕ) → ℕ := fun n f =>
    sInf {v | ∀ s ∈ S, ∀ _ : s ≤ n, ∀ h : n - s < n, v ≠ f (n - s) h}
  refine ⟨fun n => Nat.strongRec (motive := fun _ => ℕ) F n, fun n => ?_⟩
  dsimp only
  rw [Nat.strongRec_eq]
  show sInf _ = sInf _
  congr 1; ext v
  simp only [Set.mem_ofPred_eq]
  refine forall_congr' fun s => forall_congr' fun hs => forall_congr' fun hn => ?_
  have := hS s hs
  exact ⟨fun h => h (by omega), fun h _ => h⟩

def ext (g : ℕ → ℕ) (n : ℤ) : ℕ := if n < 0 then 4 else g n.toNat

theorem mex3_le (a b c : ℕ) : mex3 a b c ≤ 3 := by unfold mex3; split_ifs <;> omega

theorem mex3_ne (a b c : ℕ) : mex3 a b c ≠ a ∧ mex3 a b c ≠ b ∧ mex3 a b c ≠ c := by
  unfold mex3; split_ifs <;> omega

theorem mex3_min {a b c v : ℕ} (h : v ≠ a ∧ v ≠ b ∧ v ≠ c) : mex3 a b c ≤ v := by
  unfold mex3; split_ifs <;> omega

theorem ext_rec {a b c : ℕ} {g : ℕ → ℕ} (hg : IsGrundy {a, b, c} g) {n : ℤ} (hn : 0 ≤ n) :
    ext g n = mex3 (ext g (n - a)) (ext g (n - b)) (ext g (n - c)) := by
  obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hn
  have key : ∀ (s v : ℕ), v ≤ 3 → ((s ≤ n → v ≠ g (n - s)) ↔ v ≠ ext g ((n : ℤ) - s)) := by
    intro s v hv
    unfold ext
    split_ifs with h
    · exact ⟨fun _ => by omega, fun _ h' => by omega⟩
    · rw [show ((n : ℤ) - s).toNat = n - s by omega]
      exact ⟨fun h' => h' (by omega), fun h' _ => h'⟩
  have e : ext g (n : ℤ) = sInf {v | ∀ s ∈ ({a, b, c} : Finset ℕ), s ≤ n → v ≠ g (n - s)} := by
    rw [← hg n]; unfold ext; rw [if_neg (by omega)]; rfl
  have hM := mex3_ne (ext g ((n : ℤ) - a)) (ext g ((n : ℤ) - b)) (ext g ((n : ℤ) - c))
  have hM3 := mex3_le (ext g ((n : ℤ) - a)) (ext g ((n : ℤ) - b)) (ext g ((n : ℤ) - c))
  have mem : mex3 (ext g ((n : ℤ) - a)) (ext g ((n : ℤ) - b)) (ext g ((n : ℤ) - c)) ∈
      {v | ∀ s ∈ ({a, b, c} : Finset ℕ), s ≤ n → v ≠ g (n - s)} := by
    simp only [Set.mem_ofPred_eq, Finset.mem_insert, Finset.mem_singleton]
    rintro s (rfl | rfl | rfl)
    · exact (key _ _ hM3).2 hM.1
    · exact (key _ _ hM3).2 hM.2.1
    · exact (key _ _ hM3).2 hM.2.2
  rw [e]
  refine le_antisymm (Nat.sInf_le mem) ?_
  have h1 := Nat.sInf_le mem
  have h2 := Nat.sInf_mem ⟨_, mem⟩
  rw [Set.mem_ofPred_eq] at h2
  exact mex3_min ⟨(key _ _ (h1.trans hM3)).1 (h2 a (by simp)), (key _ _ (h1.trans hM3)).1 (h2 b (by simp)),
    (key _ _ (h1.trans hM3)).1 (h2 c (by simp))⟩

/-- The column `x`: `G_x(y) = g(ya + x)`. -/
def col (g : ℕ → ℕ) (a x y : ℤ) : ℕ := ext g (y * a + x)

/-- `e_x` for `c = ea + s`: the delay of the move `c` into the column `x`. -/
def dly (e s x : ℤ) : ℤ := if x < s then e + 1 else e

/-- `x' = (x - s) mod a`: the column that the move `c` reads. -/
def prv (a s x : ℤ) : ℤ := if x < s then x - s + a else x - s

theorem prv_mem {a s x : ℤ} (hs : 0 ≤ s) (hs' : s < a) (hx : 0 ≤ x) (hx' : x < a) :
    0 ≤ prv a s x ∧ prv a s x < a := by unfold prv; split_ifs <;> omega

theorem prv_eq {a s x : ℤ} (hs : 0 ≤ s) (hs' : s < a) (hx : 0 ≤ x) (hx' : x < a) : prv a s x = (x - s) % a := by
  unfold prv; split_ifs
  · rw [← Int.add_emod_right, Int.emod_eq_of_lt (by omega) (by omega)]
  · rw [Int.emod_eq_of_lt (by omega) (by omega)]

theorem dly_eq (a e s x : ℤ) : dly e s x * a + x = e * a + s + prv a s x := by
  unfold dly prv; split_ifs <;> ring

/-- The recurrence (2) of the paper, for the game `{a, 2ma, ea + s}`. -/
theorem col_rec {m a e s : ℕ} {g : ℕ → ℕ} (hg : IsGrundy {a, 2 * m * a, e * a + s} g) {x y : ℤ} (hx : 0 ≤ x)
    (hy : 0 ≤ y) : col g a x y =
      mex3 (col g a x (y - 1)) (col g a x (y - 2 * m)) (col g a (prv a s x) (y - dly e s x)) := by
  unfold col
  have h := dly_eq a e s x
  rw [ext_rec hg (by positivity)]
  push_cast
  rw [show y * (a : ℤ) + x - a = (y - 1) * a + x by ring, show y * (a : ℤ) + x - 2 * m * a = (y - 2 * m) * a + x by ring,
    show y * (a : ℤ) + x - (e * a + s) = (y - dly e s x) * a + prv a s x by linear_combination h]

theorem col_neg {g : ℕ → ℕ} {a x y : ℤ} (hx : x < a) (hx0 : 0 ≤ x) (hy : y < 0) : col g a x y = 4 := by
  unfold col ext
  rw [if_pos]
  have := Int.mul_le_mul_of_nonneg_right (show y ≤ -1 by omega) (show 0 ≤ a by omega)
  omega

/-- The sequence of type `P` is a solution of the recurrence without input. -/
theorem typ_free {m P y : ℤ} (hm : 1 ≤ m) : typ m P y = mex3 (typ m P (y - 1)) (typ m P (y - 2 * m)) 4 := by
  apply Ok.eq
  obtain ⟨r, i, e, h0, h1⟩ := coords (show 0 ≤ m by omega) (y - P)
  have hL : typ m P (y - 1) = if i = 0 then T 0 (2 * m) else T 0 (i - 1) := by
    split_ifs with hi
    · exact typ_zero (r - 1) (2 * m) (by omega) (by linear_combination e + hi) (by omega) le_rfl
    · exact typ_zero r (i - 1) (by omega) (by linear_combination e) (by omega) (by omega)
  have hR : typ m P (y - 2 * m) = if i = 2 * m then T 0 0 else T 0 (i + 1) := by
    split_ifs with hi
    · exact typ_zero r 0 (by omega) (by linear_combination e + hi) le_rfl (by omega)
    · exact typ_zero (r - 1) (i + 1) (by omega) (by linear_combination e) (by omega) (by omega)
  rw [hL, hR, typ_zero r i (by omega) e h0 h1]
  all_goals (repeat' (split <;> try (exfalso; omega)))
  all_goals (repeat' (row1 <;> try (exfalso; omega)))
  all_goals (unfold Ok; omega)

/-- Before its input starts, each column has the type `k` from `y = 0` on. -/
theorem col_start {m a e s : ℕ} {g : ℕ → ℕ} (hm : 1 ≤ m) (hg : IsGrundy {a, 2 * m * a, e * a + s} g) (hs : s < a)
    {x : ℤ} (hx : 0 ≤ x) (hx' : x < a) : ∀ y : ℤ, 0 ≤ y → y < dly e s x → col g a x y = typ m (2 * m) y := by
  have : ∀ n : ℕ, ∀ y : ℤ, 0 ≤ y → y < dly e s x → y < n → col g a x y = typ m (2 * m) y := by
    intro n
    induction n with
    | zero => intro y h0 _ h; push_cast at h; omega
    | succ n ih =>
      intro y h0 h1 h2
      push_cast at h2
      have hp := prv_mem (a := a) (s := s) (x := x) (by omega) (by omega) hx hx'
      rw [col_rec hg hx h0, col_neg (y := y - dly e s x) hp.2 hp.1 (by omega)]
      by_cases hk : 2 * (m : ℤ) ≤ y
      · rw [ih (y - 1) (by omega) (by omega) (by omega), ih (y - 2 * m) (by omega) (by omega) (by omega),
          ← typ_free (by omega)]
      · rw [col_neg (y := y - 2 * m) hx' hx (by omega), typ_at 0 y (by omega) (by ring) h0 (by omega) (by omega) le_rfl]
        rcases (show y = 0 ∨ 1 ≤ y by omega) with rfl | h
        · rw [col_neg (y := (0 : ℤ) - 1) hx' hx (by omega)]
          symm; apply Ok.eq
          repeat' (row1 <;> try (exfalso; omega))
          all_goals (unfold Ok; omega)
        · rw [ih (y - 1) (by omega) (by omega) (by omega),
            typ_at 0 (y - 1) (by omega) (by ring) (by omega) (by omega) (by omega) le_rfl]
          symm; apply Ok.eq
          repeat' (row1 <;> try (exfalso; omega))
          all_goals (unfold Ok; omega)
  intro y h0 h1
  exact this (y.toNat + 1) y h0 h1 (by push_cast; omega)

end Subtr035
