import Mathlib.Data.Set.Card
import Mathlib.Data.Int.Interval
import Mathlib.Data.Set.Pairwise.Basic
import Mathlib.Tactic
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Order.LiminfLimsup

set_option Elab.async false

/-!
# Every maximal packing by bars of three cells has lower density at least 27/47 (AMR-2026-020, Section 7)

"The paper" is AMR-2026-020, `papers/maximal-bar-packings/paper.md` in the repository `discrete-notes`. A cell is a pair
`(r, c)`: the row `r`, counted downwards, and the column `c`.

The definitions of the first section, and the lower density, are copied without change from the Lean files of AMR-2026-037
(`Bars037/Defs.lean`, `Bars037/LowerDensity.lean`).
-/

namespace Bars020

open Finset

/-! ## Definitions (copied from `Bars037/Defs.lean`) -/

/-- The horizontal bar of `m` cells with the first cell `(r, c)`. -/
def hbar (m : ℕ) (r c : ℤ) : Set (ℤ × ℤ) := {z | z.1 = r ∧ c ≤ z.2 ∧ z.2 < c + m}

/-- The vertical bar of `m` cells with the top cell `(r, c)`. -/
def vbar (m : ℕ) (r c : ℤ) : Set (ℤ × ℤ) := {z | z.2 = c ∧ r ≤ z.1 ∧ z.1 < r + m}

/-- A bar is a set of `m` consecutive cells in a row or in a column. -/
def IsBar (m : ℕ) (B : Set (ℤ × ℤ)) : Prop := ∃ r c, B = hbar m r c ∨ B = vbar m r c

/-- A packing is a set of pairwise disjoint bars. -/
def IsPacking (m : ℕ) (P : Set (Set (ℤ × ℤ))) : Prop := (∀ B ∈ P, IsBar m B) ∧ ∀ B ∈ P, ∀ B' ∈ P, B ≠ B' → Disjoint B B'

/-- A packing is maximal if no bar can be added: each bar that is not in it meets a bar of it. -/
def IsMaximal (m : ℕ) (P : Set (Set (ℤ × ℤ))) : Prop := ∀ B, IsBar m B → B ∉ P → ∃ B' ∈ P, ¬ Disjoint B B'

/-- The covered cells. -/
def covered (P : Set (Set (ℤ × ℤ))) : Set (ℤ × ℤ) := ⋃₀ P

/-- The square of `N × N` cells with the upper left cell `(r, c)`. -/
noncomputable def square (r c : ℤ) (N : ℕ) : Finset (ℤ × ℤ) := Finset.Ico r (r + N) ×ˢ Finset.Ico c (c + N)

open Classical in
/-- The number of covered cells in a square. -/
noncomputable def count (P : Set (Set (ℤ × ℤ))) (r c : ℤ) (N : ℕ) : ℕ := ((square r c N).filter (· ∈ covered P)).card

/-- The set `B`, moved by `t`. -/
def shift (t : ℤ × ℤ) (B : Set (ℤ × ℤ)) : Set (ℤ × ℤ) := {z | (z.1 - t.1, z.2 - t.2) ∈ B}

/-- A packing is invariant under the translation by `t`. -/
def Inv (P : Set (Set (ℤ × ℤ))) (t : ℤ × ℤ) : Prop := ∀ B, shift t B ∈ P ↔ B ∈ P

/-- A packing is periodic if it is invariant under two linearly independent translations. -/
def IsPeriodic (P : Set (Set (ℤ × ℤ))) : Prop := ∃ a b : ℤ × ℤ, a.1 * b.2 - a.2 * b.1 ≠ 0 ∧ Inv P a ∧ Inv P b

/-- The density is `d`: the proportion of covered cells in the squares of `N × N` cells with a given corner tends to `d`. -/
def HasDensity (P : Set (Set (ℤ × ℤ))) (d : ℝ) : Prop :=
  ∀ r c, Filter.Tendsto (fun N : ℕ => (count P r c N : ℝ) / (N : ℝ) ^ 2) Filter.atTop (nhds d)

theorem shift_hbar (m : ℕ) (r c : ℤ) (t : ℤ × ℤ) : shift t (hbar m r c) = hbar m (r + t.1) (c + t.2) := by
  ext z; simp only [shift, hbar, Set.mem_ofPred_eq]; omega

theorem shift_vbar (m : ℕ) (r c : ℤ) (t : ℤ × ℤ) : shift t (vbar m r c) = vbar m (r + t.1) (c + t.2) := by
  ext z; simp only [shift, vbar, Set.mem_ofPred_eq]; omega

theorem shift_shift (s t : ℤ × ℤ) (B : Set (ℤ × ℤ)) : shift s (shift t B) = shift (s + t) B := by
  ext z; simp only [shift, Set.mem_ofPred_eq, Prod.fst_add, Prod.snd_add, sub_sub]

theorem hbar_inj {m : ℕ} (hm : 1 ≤ m) {r c r' c' : ℤ} (h : hbar m r c = hbar m r' c') : r = r' ∧ c = c' := by
  have h1 : (r, c) ∈ hbar m r' c' := by rw [← h]; exact ⟨rfl, le_rfl, by simp only; omega⟩
  have h2 : (r', c') ∈ hbar m r c := by rw [h]; exact ⟨rfl, le_rfl, by simp only; omega⟩
  obtain ⟨a1, a2, -⟩ := h1; obtain ⟨-, b2, -⟩ := h2
  exact ⟨a1, le_antisymm b2 a2⟩

theorem vbar_inj {m : ℕ} (hm : 1 ≤ m) {r c r' c' : ℤ} (h : vbar m r c = vbar m r' c') : r = r' ∧ c = c' := by
  have h1 : (r, c) ∈ vbar m r' c' := by rw [← h]; exact ⟨rfl, le_rfl, by simp only; omega⟩
  have h2 : (r', c') ∈ vbar m r c := by rw [h]; exact ⟨rfl, le_rfl, by simp only; omega⟩
  obtain ⟨a1, a2, -⟩ := h1; obtain ⟨-, b2, -⟩ := h2
  exact ⟨le_antisymm b2 a2, a1⟩

theorem hbar_ne_vbar {m : ℕ} (hm : 2 ≤ m) {r c r' c' : ℤ} : hbar m r c ≠ vbar m r' c' := fun h => by
  have h1 : (r, c) ∈ vbar m r' c' := by rw [← h]; exact ⟨rfl, le_rfl, by simp only; omega⟩
  have h2 : (r, c + 1) ∈ vbar m r' c' := by rw [← h]; exact ⟨rfl, by simp only; omega, by simp only; omega⟩
  obtain ⟨a1, -⟩ := h1; obtain ⟨a2, -⟩ := h2
  simp only at a1 a2; omega

/-! ## Tools for density and maximality -/

/-- Sums over a square (as in `Bars037/Lower.lean`). -/
def S (r0 c0 : ℤ) (N : ℕ) (f : ℤ → ℤ → ℤ) : ℤ := ∑ i ∈ range N, ∑ j ∈ range N, f (r0 + i) (c0 + j)

theorem S_sum {ι : Type*} (r0 c0 : ℤ) (N : ℕ) (s : Finset ι) (f : ι → ℤ → ℤ → ℤ) :
    S r0 c0 N (fun r c => ∑ k ∈ s, f k r c) = ∑ k ∈ s, S r0 c0 N (f k) := by
  simp only [S]
  exact (sum_congr rfl fun i _ => sum_comm).trans sum_comm

theorem sum_Ico_int (g : ℤ → ℤ) (a : ℤ) (N : ℕ) : ∑ x ∈ Ico a (a + N), g x = ∑ i ∈ range N, g (a + i) := by
  refine sum_nbij' (fun x => (x - a).toNat) (fun i => a + (i : ℕ)) ?_ ?_ ?_ ?_ ?_
  · intro x hx; rw [mem_Ico] at hx; exact mem_range.2 (by omega)
  · intro i hi; have := mem_range.1 hi; exact mem_Ico.2 (by omega)
  · intro x hx; rw [mem_Ico] at hx; omega
  · intro i _; simp
  · intro x hx; rw [mem_Ico] at hx; congr 1; omega

open Classical in
theorem count_eq (P : Set (Set (ℤ × ℤ))) (r c : ℤ) (N : ℕ) :
    (count P r c N : ℤ) = S r c N (fun r c => if (r, c) ∈ covered P then 1 else 0) := by
  unfold count S square
  rw [card_filter]; push_cast
  rw [sum_product, sum_Ico_int]
  exact sum_congr rfl fun i _ => sum_Ico_int _ c N


/-- For a maximal packing every bar contains a covered cell (as in `Bars037/Defs.lean`). -/
theorem IsMaximal.meets {m : ℕ} {P : Set (Set (ℤ × ℤ))} (hm : 1 ≤ m) (h : IsMaximal m P) {B : Set (ℤ × ℤ)} (hB : IsBar m B) :
    ∃ z ∈ B, z ∈ covered P := by
  by_cases hP : B ∈ P
  · obtain ⟨r, c, rfl | rfl⟩ := hB
    · exact ⟨(r, c), ⟨rfl, le_rfl, by simp only; omega⟩, _, hP, ⟨rfl, le_rfl, by simp only; omega⟩⟩
    · exact ⟨(r, c), ⟨rfl, le_rfl, by simp only; omega⟩, _, hP, ⟨rfl, le_rfl, by simp only; omega⟩⟩
  · obtain ⟨B', hB', hd⟩ := h B hB hP
    obtain ⟨z, h1, h2⟩ := Set.not_disjoint_iff.1 hd
    exact ⟨z, h1, B', hB', h2⟩

/-! ## Linear facts about sums over a square -/

section Sums

variable {r0 c0 : ℤ} {N : ℕ}

theorem S_sub (f g : ℤ → ℤ → ℤ) : S r0 c0 N (fun r c => f r c - g r c) = S r0 c0 N f - S r0 c0 N g := by
  simp only [S, sum_sub_distrib]

theorem S_mul (a : ℤ) (f : ℤ → ℤ → ℤ) : S r0 c0 N (fun r c => a * f r c) = a * S r0 c0 N f := by
  simp only [S, mul_sum]

theorem S_const (a : ℤ) : S r0 c0 N (fun _ _ => a) = a * N * N := by
  simp only [S, sum_const, card_range, nsmul_eq_mul]; ring

theorem S_nonneg {f : ℤ → ℤ → ℤ} (h : ∀ r c, 0 ≤ f r c) : 0 ≤ S r0 c0 N f :=
  sum_nonneg fun _ _ => sum_nonneg fun _ _ => h _ _

theorem tele (g : ℤ → ℤ) (a : ℤ) (N : ℕ) : ∑ i ∈ range N, (g (a + i + 1) - g (a + i)) = g (a + N) - g a := by
  induction N with
  | zero => simp
  | succ n ih => rw [sum_range_succ, ih]; push_cast; ring_nf

theorem abs_sum_bound {s : Finset ℕ} {u v : ℕ → ℤ} {M : ℤ} (hu : ∀ i, |u i| ≤ M) (hv : ∀ i, |v i| ≤ M) :
    |∑ i ∈ s, (u i - v i)| ≤ 2 * s.card * M := by
  calc |∑ i ∈ s, (u i - v i)| ≤ ∑ i ∈ s, |u i - v i| := abs_sum_le_sum_abs _ _
    _ ≤ ∑ _i ∈ s, 2 * M := sum_le_sum fun i _ => by
        have h1 := abs_le.1 (hu i); have h2 := abs_le.1 (hv i)
        exact abs_le.2 ⟨by linarith, by linarith⟩
    _ = 2 * s.card * M := by rw [sum_const, nsmul_eq_mul]; ring

/-- One step down changes a sum over a square by at most `2NM`. -/
theorem S_down1 {f : ℤ → ℤ → ℤ} {M : ℤ} (hf : ∀ r c, |f r c| ≤ M) :
    |S r0 c0 N (fun r c => f (r + 1) c) - S r0 c0 N f| ≤ 2 * N * M := by
  have e : S r0 c0 N (fun r c => f (r + 1) c) - S r0 c0 N f = ∑ j ∈ range N, (f (r0 + N) (c0 + j) - f r0 (c0 + j)) := by
    unfold S
    rw [← sum_sub_distrib]
    simp_rw [← sum_sub_distrib]
    rw [sum_comm]
    exact sum_congr rfl fun j _ => tele (fun r => f r (c0 + j)) r0 N
  rw [e]
  have := abs_sum_bound (s := range N) (u := fun j : ℕ => f (r0 + N) (c0 + j)) (v := fun j : ℕ => f r0 (c0 + j))
    (fun _ => hf _ _) (fun _ => hf _ _)
  simpa using this

/-- One step to the right changes a sum over a square by at most `2NM`. -/
theorem S_right1 {f : ℤ → ℤ → ℤ} {M : ℤ} (hf : ∀ r c, |f r c| ≤ M) :
    |S r0 c0 N (fun r c => f r (c + 1)) - S r0 c0 N f| ≤ 2 * N * M := by
  have e : S r0 c0 N (fun r c => f r (c + 1)) - S r0 c0 N f = ∑ i ∈ range N, (f (r0 + i) (c0 + N) - f (r0 + i) c0) := by
    unfold S
    rw [← sum_sub_distrib]
    exact sum_congr rfl fun i _ => by rw [← sum_sub_distrib]; exact tele (fun c => f (r0 + i) c) c0 N
  rw [e]
  have := abs_sum_bound (s := range N) (u := fun i : ℕ => f (r0 + i) (c0 + N)) (v := fun i : ℕ => f (r0 + i) c0)
    (fun _ => hf _ _) (fun _ => hf _ _)
  simpa using this

theorem S_down {f : ℤ → ℤ → ℤ} {M : ℤ} (hf : ∀ r c, |f r c| ≤ M) (k : ℕ) :
    |S r0 c0 N (fun r c => f (r + k) c) - S r0 c0 N f| ≤ 2 * k * N * M := by
  induction k with
  | zero => simp
  | succ k ih =>
    have h1 := S_down1 (r0 := r0) (c0 := c0) (N := N) (f := fun r c => f (r + k) c) (fun r c => hf _ _)
    have e : (fun r c => f (r + ((k + 1 : ℕ) : ℤ)) c) = (fun r c => (fun r c => f (r + k) c) (r + 1) c) := by
      funext r c; simp only; congr 1; push_cast; ring
    rw [e]
    have := abs_sub_le (S r0 c0 N (fun r c => (fun r c => f (r + k) c) (r + 1) c)) (S r0 c0 N (fun r c => f (r + k) c))
      (S r0 c0 N f)
    push_cast; linarith

theorem S_right {f : ℤ → ℤ → ℤ} {M : ℤ} (hf : ∀ r c, |f r c| ≤ M) (l : ℕ) :
    |S r0 c0 N (fun r c => f r (c + l)) - S r0 c0 N f| ≤ 2 * l * N * M := by
  induction l with
  | zero => simp
  | succ l ih =>
    have h1 := S_right1 (r0 := r0) (c0 := c0) (N := N) (f := fun r c => f r (c + l)) (fun r c => hf _ _)
    have e : (fun r c => f r (c + ((l + 1 : ℕ) : ℤ))) = (fun r c => (fun r c => f r (c + l)) r (c + 1)) := by
      funext r c; simp only; congr 1; push_cast; ring
    rw [e]
    have := abs_sub_le (S r0 c0 N (fun r c => (fun r c => f r (c + l)) r (c + 1))) (S r0 c0 N (fun r c => f r (c + l)))
      (S r0 c0 N f)
    push_cast; linarith

theorem S_shift {f : ℤ → ℤ → ℤ} {M : ℤ} (hf : ∀ r c, |f r c| ≤ M) (k l : ℕ) :
    |S r0 c0 N (fun r c => f (r + k) (c + l)) - S r0 c0 N f| ≤ 2 * (k + l) * N * M := by
  have h1 := S_right (r0 := r0) (c0 := c0) (N := N) (f := fun r c => f (r + k) c) (fun r c => hf _ _) l
  have h2 := S_down (r0 := r0) (c0 := c0) (N := N) hf k
  have := abs_sub_le (S r0 c0 N (fun r c => f (r + k) (c + l))) (S r0 c0 N (fun r c => f (r + k) c)) (S r0 c0 N f)
  linarith

end Sums

/-! ## The finite check of Section 7 -/

/-- Labels: `0` empty, `1 2 3` the cells `<`, `=`, `>` of a horizontal bar, `4 5 6` the cells `^`, `|`, `v` of a vertical bar. -/
def rowOk (a b c : ℕ) : Prop :=
  (a = 1 ↔ b = 2) ∧ (a = 2 ↔ b = 3) ∧ (b = 1 ↔ c = 2) ∧ (b = 2 ↔ c = 3) ∧ ¬(a = 0 ∧ b = 0 ∧ c = 0)

def colOk (a b c : ℕ) : Prop :=
  (a = 4 ↔ b = 5) ∧ (a = 5 ↔ b = 6) ∧ (b = 4 ↔ c = 5) ∧ (b = 5 ↔ c = 6) ∧ ¬(a = 0 ∧ b = 0 ∧ c = 0)

instance (a b c : ℕ) : Decidable (rowOk a b c) := by unfold rowOk; infer_instance
instance (a b c : ℕ) : Decidable (colOk a b c) := by unfold colOk; infer_instance

def rowB (a b c : ℕ) : Bool :=
  (Nat.beq a 1 == Nat.beq b 2) && (Nat.beq a 2 == Nat.beq b 3) && (Nat.beq b 1 == Nat.beq c 2) && (Nat.beq b 2 == Nat.beq c 3) &&
    !(Nat.beq a 0 && Nat.beq b 0 && Nat.beq c 0)

def colB (a b c : ℕ) : Bool :=
  (Nat.beq a 4 == Nat.beq b 5) && (Nat.beq a 5 == Nat.beq b 6) && (Nat.beq b 4 == Nat.beq c 5) && (Nat.beq b 5 == Nat.beq c 6) &&
    !(Nat.beq a 0 && Nat.beq b 0 && Nat.beq c 0)

def pB (a b : ℕ) : Bool := (Nat.beq a 4 == Nat.beq b 5) && (Nat.beq a 5 == Nat.beq b 6)

/-- The labels under the transposition TR. -/
def tl : ℕ → ℕ
  | 1 => 4 | 2 => 5 | 3 => 6 | 4 => 1 | 5 => 2 | 6 => 3 | _ => 0

def key (a b c d e f : ℕ) : ℕ := ((((a * 7 + b) * 7 + c) * 7 + d) * 7 + e) * 7 + f

/-- A binary search tree for the table. -/
inductive T where
  | leaf : T
  | node : T → ℕ → ℤ → T → T

def T.allB (M : ℤ) : T → Bool
  | .leaf => true
  | .node l _ v r => l.allB M && decide (|v| ≤ M) && r.allB M

def T.find : T → ℕ → ℤ
  | .leaf, _ => 0
  | .node l k v r, x => if Nat.blt x k then l.find x else if Nat.blt k x then r.find x else v

/-- The table `φ` of Section 7, extended by the symmetries LR and UD, keyed by `key`; the value is 0 for all other patterns. -/
def tbl : T := (T.node (T.node (T.node (T.node (T.node (T.node (T.node (T.node (T.node T.leaf 347 107 T.leaf) 371 108 T.leaf) 372 26 (T.node T.leaf 375 66 T.leaf)) 409 (-8) (T.node (T.node T.leaf 462 (-12) T.leaf) 466 (-41) (T.node T.leaf 518 16 T.leaf))) 539 42 (T.node (T.node (T.node (T.node T.leaf 567 55 T.leaf) 568 16 T.leaf) 1377 123 (T.node T.leaf 1405 110 T.leaf)) 1524 136 (T.node (T.node T.leaf 1552 58 T.leaf) 1573 178 (T.node T.leaf 1601 123 T.leaf)))) 1721 (-123) (T.node (T.node (T.node (T.node (T.node T.leaf 1749 (-16) T.leaf) 1840 66 T.leaf) 1868 (-2) (T.node T.leaf 1896 40 T.leaf)) 1917 40 (T.node (T.node T.leaf 1945 147 T.leaf) 2059 (-107) (T.node T.leaf 2067 (-120) T.leaf))) 2086 48 (T.node (T.node (T.node T.leaf 2087 (-13) T.leaf) 2124 (-50) (T.node T.leaf 2177 (-68) T.leaf)) 2181 (-48) (T.node (T.node T.leaf 2205 (-42) T.leaf) 2214 (-42) (T.node T.leaf 2233 (-4) T.leaf))))) 2282 (-1) (T.node (T.node (T.node (T.node (T.node (T.node T.leaf 3091 120 T.leaf) 3115 56 T.leaf) 3234 12 (T.node T.leaf 3238 34 T.leaf)) 3262 (-39) (T.node (T.node T.leaf 3283 68 T.leaf) 3287 94 (T.node T.leaf 9639 42 T.leaf))) 9640 138 (T.node (T.node (T.node T.leaf 9643 150 T.leaf) 9786 138 (T.node T.leaf 9787 18 T.leaf)) 9790 30 (T.node (T.node T.leaf 9835 150 T.leaf) 9836 30 (T.node T.leaf 9839 124 T.leaf)))) 9982 42 (T.node (T.node (T.node (T.node (T.node T.leaf 10129 (-78) T.leaf) 10178 42 T.leaf) 11016 3 (T.node T.leaf 11556 32 T.leaf)) 11844 (-120) (T.node (T.node T.leaf 12047 (-42) T.leaf) 12048 (-42) (T.node T.leaf 12194 (-42) T.leaf))) 12247 42 (T.node (T.node (T.node T.leaf 12390 (-138) T.leaf) 12537 78 (T.node T.leaf 12586 120 T.leaf)) 12587 38 (T.node (T.node T.leaf 12590 42 T.leaf) 13571 22 (T.node T.leaf 13620 64 T.leaf)))))) 13768 (-3) (T.node (T.node (T.node (T.node (T.node (T.node (T.node T.leaf 13964 (-69) T.leaf) 14105 (-150) T.leaf) 14252 (-42) (T.node T.leaf 14407 (-108) T.leaf)) 14410 (-48) (T.node (T.node T.leaf 14415 (-56) T.leaf) 14435 (-44) (T.node T.leaf 14472 (-26) T.leaf))) 14525 (-56) (T.node (T.node (T.node T.leaf 14526 (-8) T.leaf) 14529 (-1) (T.node T.leaf 14553 (-108) T.leaf)) 14554 (-28) (T.node (T.node T.leaf 14557 (-12) T.leaf) 14562 (-8) (T.node T.leaf 14581 (-44) T.leaf)))) 14602 (-48) (T.node (T.node (T.node (T.node (T.node T.leaf 14603 (-12) T.leaf) 14606 44 T.leaf) 14611 (-1) (T.node T.leaf 14750 (-26) T.leaf)) 14753 13 (T.node (T.node T.leaf 14777 44 T.leaf) 14815 (-10) (T.node T.leaf 14868 39 T.leaf))) 14896 (-16) (T.node (T.node (T.node T.leaf 14945 4 T.leaf) 14949 5 (T.node T.leaf 15783 16 T.leaf)) 15930 (-52) (T.node (T.node T.leaf 15979 8 T.leaf) 16127 (-110) (T.node T.leaf 16323 (-68) T.leaf))))) 16465 (-66) (T.node (T.node (T.node (T.node (T.node (T.node T.leaf 16530 (-14) T.leaf) 16611 (-55) T.leaf) 16660 1 (T.node T.leaf 22639 8 T.leaf)) 22642 50 (T.node (T.node T.leaf 22666 26 T.leaf) 22667 10 (T.node T.leaf 22670 14 T.leaf))) 22785 8 (T.node (T.node (T.node T.leaf 22813 10 T.leaf) 22834 50 (T.node T.leaf 22862 14 T.leaf)) 40818 12 (T.node (T.node T.leaf 40821 68 T.leaf) 40845 56 (T.node T.leaf 40846 (-39) T.leaf)))) 41013 120 (T.node (T.node (T.node (T.node (T.node T.leaf 41014 34 T.leaf) 41017 94 T.leaf) 41188 8 (T.node T.leaf 41356 42 T.leaf)) 42194 (-66) (T.node (T.node T.leaf 42734 (-82) T.leaf) 42876 41 (T.node T.leaf 42879 48 T.leaf))) 42903 1 (T.node (T.node (T.node T.leaf 50425 42 T.leaf) 50430 (-12) (T.node T.leaf 50449 108 T.leaf)) 50450 16 (T.node (T.node T.leaf 50453 55 T.leaf) 50487 (-8) (T.node T.leaf 50596 26 T.leaf))))))) 50600 16 (T.node (T.node (T.node (T.node (T.node (T.node (T.node (T.node T.leaf 50617 107 T.leaf) 50626 (-41) T.leaf) 50645 66 (T.node T.leaf 50792 28 T.leaf)) 51798 2 (T.node (T.node T.leaf 52142 (-136) T.leaf) 52170 52 (T.node T.leaf 52366 40 T.leaf))) 52488 (-34) (T.node (T.node (T.node T.leaf 52507 12 T.leaf) 53512 42 (T.node T.leaf 53536 8 T.leaf)) 60060 42 (T.node (T.node T.leaf 60061 (-78) T.leaf) 60064 42 (T.node T.leaf 61781 (-22) T.leaf)))) 62265 (-38) (T.node (T.node (T.node (T.node (T.node T.leaf 62468 (-138) T.leaf) 62469 78 T.leaf) 62472 120 (T.node T.leaf 62619 38 T.leaf)) 62668 42 (T.node (T.node T.leaf 62811 (-18) T.leaf) 64526 (-30) (T.node T.leaf 64828 (-16) T.leaf))) 64831 4 (T.node (T.node (T.node T.leaf 64836 39 T.leaf) 64855 44 (T.node T.leaf 64893 (-10) T.leaf)) 64974 (-26) (T.node (T.node T.leaf 65023 13 T.leaf) 65027 5 (T.node T.leaf 66204 (-40) T.leaf))))) 66548 (-58) (T.node (T.node (T.node (T.node (T.node (T.node T.leaf 66744 (-3) T.leaf) 67032 (-16) T.leaf) 67473 123 (T.node T.leaf 67474 136 T.leaf)) 67477 178 (T.node (T.node T.leaf 67501 110 T.leaf) 67502 58 (T.node T.leaf 67505 123 T.leaf))) 67816 2 (T.node (T.node (T.node T.leaf 68850 84 T.leaf) 69222 108 (T.node T.leaf 69531 (-40) T.leaf)) 69540 82 (T.node (T.node T.leaf 69559 68 T.leaf) 69560 3 (T.node T.leaf 70560 (-66) T.leaf)))) 77112 3 (T.node (T.node (T.node (T.node (T.node T.leaf 79170 69 T.leaf) 79521 22 T.leaf) 79524 64 (T.node T.leaf 81578 (-32) T.leaf)) 81879 16 (T.node (T.node T.leaf 81880 (-52) T.leaf) 81883 8 (T.node T.leaf 82222 (-40) T.leaf))) 83600 (-108) (T.node (T.node (T.node T.leaf 83937 (-147) T.leaf) 83938 (-40) (T.node T.leaf 84329 (-123) T.leaf)) 84330 (-2) (T.node (T.node T.leaf 84333 40 T.leaf) 84338 66 (T.node T.leaf 84357 (-16) T.leaf)))))) 84358 40 (T.node (T.node (T.node (T.node (T.node (T.node (T.node T.leaf 84361 147 T.leaf) 84672 (-136) T.leaf) 84700 52 (T.node T.leaf 84704 40 T.leaf)) 85734 108 (T.node (T.node T.leaf 86050 (-84) T.leaf) 86387 (-178) (T.node T.leaf 86415 (-8) T.leaf))) 87420 (-82) (T.node (T.node (T.node T.leaf 93972 32 T.leaf) 94311 (-22) (T.node T.leaf 96026 (-64) T.leaf)) 96376 (-3) (T.node (T.node T.leaf 96380 (-69) T.leaf) 98735 (-110) (T.node T.leaf 98739 (-68) T.leaf)))) 99078 (-58) (T.node (T.node (T.node (T.node (T.node T.leaf 99082 (-3) T.leaf) 100112 (-108) T.leaf) 100793 (-123) (T.node T.leaf 100843 (-42) T.leaf)) 100851 (-68) (T.node (T.node T.leaf 100870 48 T.leaf) 100871 (-4) (T.node T.leaf 100874 (-1) T.leaf))) 100908 (-50) (T.node (T.node (T.node T.leaf 100961 (-120) T.leaf) 100962 (-42) (T.node T.leaf 100989 (-107) T.leaf)) 101017 (-13) (T.node (T.node T.leaf 101047 (-48) T.leaf) 101213 12 (T.node T.leaf 101304 (-34) T.leaf))))) 102219 (-40) (T.node (T.node (T.node (T.node (T.node (T.node T.leaf 102247 68 T.leaf) 102338 82 T.leaf) 102394 3 (T.node T.leaf 102563 (-178) T.leaf)) 102591 (-8) (T.node (T.node T.leaf 102909 (-94) T.leaf) 102928 (-44) (T.node T.leaf 102929 (-5) T.leaf))) 103019 (-94) (T.node (T.node (T.node T.leaf 103075 (-5) T.leaf) 103957 1 (T.node T.leaf 104076 41 T.leaf)) 104125 48 (T.node (T.node T.leaf 110482 (-120) T.leaf) 110825 (-38) (T.node T.leaf 111858 69 T.leaf)))) 112202 (-64) (T.node (T.node (T.node (T.node (T.node T.leaf 112539 (-42) T.leaf) 112540 (-42) T.leaf) 112686 (-42) (T.node T.leaf 112889 (-150) T.leaf)) 112890 (-42) (T.node (T.node T.leaf 113232 (-30) T.leaf) 114266 (-32) (T.node T.leaf 114947 (-124) T.leaf))) 115249 (-55) (T.node (T.node (T.node T.leaf 115252 1 T.leaf) 115314 (-14) (T.node T.leaf 115395 (-66) T.leaf)) 115592 (-16) (T.node (T.node T.leaf 116625 (-147) T.leaf) 116772 (-40) (T.node T.leaf 116969 (-123) T.leaf))))))))

/-- `φ` of the 2 × 3 pattern with top row `a b c` and bottom row `d e f`. -/
def phi (a b c d e f : ℕ) : ℤ := tbl.find (key a b c d e f)

def cnt (x : ℕ) : ℤ := if Nat.beq x 0 then 0 else 1

/-- `J(v)` of Section 7 for the 3 × 3 window `v` with rows `a b c`, `d e f`, `g h i`. -/
def J (a b c d e f g h i : ℕ) : ℤ :=
  4 * (47 * (cnt a + cnt b + cnt c + cnt d + cnt e + cnt f + cnt g + cnt h + cnt i) - 243)
    - 2 * (phi a b c d e f - phi d e f g h i)
    - 2 * (phi (tl a) (tl d) (tl g) (tl b) (tl e) (tl h) - phi (tl b) (tl e) (tl h) (tl c) (tl f) (tl i))

/-- The 110 legal rows of three labels. -/
def rows : List (ℕ × ℕ × ℕ) := [(0, 0, 1), (0, 0, 4), (0, 0, 5), (0, 0, 6), (0, 1, 2), (0, 4, 0), (0, 4, 1), (0, 4, 4), (0, 4, 5), (0, 4, 6), (0, 5, 0), (0, 5, 1), (0, 5, 4), (0, 5, 5), (0, 5, 6), (0, 6, 0), (0, 6, 1), (0, 6, 4), (0, 6, 5), (0, 6, 6), (1, 2, 3), (2, 3, 0), (2, 3, 1), (2, 3, 4), (2, 3, 5), (2, 3, 6), (3, 0, 0), (3, 0, 1), (3, 0, 4), (3, 0, 5), (3, 0, 6), (3, 1, 2), (3, 4, 0), (3, 4, 1), (3, 4, 4), (3, 4, 5), (3, 4, 6), (3, 5, 0), (3, 5, 1), (3, 5, 4), (3, 5, 5), (3, 5, 6), (3, 6, 0), (3, 6, 1), (3, 6, 4), (3, 6, 5), (3, 6, 6), (4, 0, 0), (4, 0, 1), (4, 0, 4), (4, 0, 5), (4, 0, 6), (4, 1, 2), (4, 4, 0), (4, 4, 1), (4, 4, 4), (4, 4, 5), (4, 4, 6), (4, 5, 0), (4, 5, 1), (4, 5, 4), (4, 5, 5), (4, 5, 6), (4, 6, 0), (4, 6, 1), (4, 6, 4), (4, 6, 5), (4, 6, 6), (5, 0, 0), (5, 0, 1), (5, 0, 4), (5, 0, 5), (5, 0, 6), (5, 1, 2), (5, 4, 0), (5, 4, 1), (5, 4, 4), (5, 4, 5), (5, 4, 6), (5, 5, 0), (5, 5, 1), (5, 5, 4), (5, 5, 5), (5, 5, 6), (5, 6, 0), (5, 6, 1), (5, 6, 4), (5, 6, 5), (5, 6, 6), (6, 0, 0), (6, 0, 1), (6, 0, 4), (6, 0, 5), (6, 0, 6), (6, 1, 2), (6, 4, 0), (6, 4, 1), (6, 4, 4), (6, 4, 5), (6, 4, 6), (6, 5, 0), (6, 5, 1), (6, 5, 4), (6, 5, 5), (6, 5, 6), (6, 6, 0), (6, 6, 1), (6, 6, 4), (6, 6, 5), (6, 6, 6)]

def pairB (r s : ℕ × ℕ × ℕ) : Bool := pB r.1 s.1 && pB r.2.1 s.2.1 && pB r.2.2 s.2.2
def colsB (r s t : ℕ × ℕ × ℕ) : Bool := colB r.1 s.1 t.1 && colB r.2.1 s.2.1 t.2.1 && colB r.2.2 s.2.2 t.2.2
def chk (r : ℕ × ℕ × ℕ) : Bool :=
  rows.all fun s => !(pairB r s) || rows.all fun t => !(colsB r s t) ||
    decide (0 ≤ J r.1 r.2.1 r.2.2 s.1 s.2.1 s.2.2 t.1 t.2.1 t.2.2)

theorem chunk0 : ((rows.drop 0).take 10).all chk = true := by decide +kernel
theorem chunk1 : ((rows.drop 10).take 10).all chk = true := by decide +kernel
theorem chunk2 : ((rows.drop 20).take 10).all chk = true := by decide +kernel
theorem chunk3 : ((rows.drop 30).take 10).all chk = true := by decide +kernel
theorem chunk4 : ((rows.drop 40).take 10).all chk = true := by decide +kernel
theorem chunk5 : ((rows.drop 50).take 10).all chk = true := by decide +kernel
theorem chunk6 : ((rows.drop 60).take 10).all chk = true := by decide +kernel
theorem chunk7 : ((rows.drop 70).take 10).all chk = true := by decide +kernel
theorem chunk8 : ((rows.drop 80).take 10).all chk = true := by decide +kernel
theorem chunk9 : ((rows.drop 90).take 10).all chk = true := by decide +kernel
theorem chunk10 : ((rows.drop 100).take 10).all chk = true := by decide +kernel

theorem all_chk : rows.all chk = true := by
  have e : rows = (rows.drop 0).take 10 ++ (rows.drop 10).take 10 ++ (rows.drop 20).take 10 ++ (rows.drop 30).take 10 ++ (rows.drop 40).take 10 ++ (rows.drop 50).take 10 ++ (rows.drop 60).take 10 ++ (rows.drop 70).take 10 ++ (rows.drop 80).take 10 ++ (rows.drop 90).take 10 ++ (rows.drop 100).take 10 := rfl
  rw [e]
  simp only [List.all_append, chunk0, chunk1, chunk2, chunk3, chunk4, chunk5, chunk6, chunk7, chunk8, chunk9, chunk10, Bool.and_self]

theorem rows_complete : ∀ a ∈ range 7, ∀ b ∈ range 7, ∀ c ∈ range 7, rowOk a b c → (a, b, c) ∈ rows := by
  decide +kernel

theorem pB_complete : ∀ a ∈ range 7, ∀ b ∈ range 7, ((a = 4 ↔ b = 5) ∧ (a = 5 ↔ b = 6)) → pB a b = true := by
  decide +kernel

theorem colB_complete : ∀ a ∈ range 7, ∀ b ∈ range 7, ∀ c ∈ range 7, colOk a b c → colB a b c = true := by
  decide +kernel

/-- **The finite check of Section 7**: `J(v) ≥ 0` for every legal 3 × 3 window `v`. -/
theorem check_sound {a b c d e f g h i : ℕ} (ha : a < 7) (hb : b < 7) (hc : c < 7) (hd : d < 7) (he : e < 7) (hf : f < 7)
    (hg : g < 7) (hh : h < 7) (hi : i < 7) (r1 : rowOk a b c) (r2 : rowOk d e f) (r3 : rowOk g h i)
    (c1 : colOk a d g) (c2 : colOk b e h) (c3 : colOk c f i) : 0 ≤ J a b c d e f g h i := by
  have m1 := rows_complete a (mem_range.2 ha) b (mem_range.2 hb) c (mem_range.2 hc) r1
  have m2 := rows_complete d (mem_range.2 hd) e (mem_range.2 he) f (mem_range.2 hf) r2
  have m3 := rows_complete g (mem_range.2 hg) h (mem_range.2 hh) i (mem_range.2 hi) r3
  have pb : ∀ x y, x < 7 → y < 7 → colOk x y 0 ∨ True → (x = 4 ↔ y = 5) → (x = 5 ↔ y = 6) → pB x y = true :=
    fun x y hx hy _ h1 h2 => pB_complete x (mem_range.2 hx) y (mem_range.2 hy) ⟨h1, h2⟩
  have cb : ∀ x y z, x < 7 → y < 7 → z < 7 → colOk x y z → colB x y z = true :=
    fun x y z hx hy hz h => colB_complete x (mem_range.2 hx) y (mem_range.2 hy) z (mem_range.2 hz) h
  have hp : pairB (a, b, c) (d, e, f) = true := by
    simp only [pairB, pb a d ha hd (Or.inr trivial) c1.1 c1.2.1, pb b e hb he (Or.inr trivial) c2.1 c2.2.1,
      pb c f hc hf (Or.inr trivial) c3.1 c3.2.1, Bool.and_self]
  have hq : colsB (a, b, c) (d, e, f) (g, h, i) = true := by
    simp only [colsB, cb a d g ha hd hg c1, cb b e h hb he hh c2, cb c f i hc hf hi c3, Bool.and_self]
  have h1 := List.all_eq_true.1 all_chk _ m1
  unfold chk at h1
  have h2 := List.all_eq_true.1 h1 _ m2
  simp only [hp, Bool.not_true, Bool.false_or] at h2
  have h3 := List.all_eq_true.1 h2 _ m3
  simp only [hq, Bool.not_true, Bool.false_or] at h3
  exact of_decide_eq_true h3

theorem T.find_bound {M : ℤ} : ∀ t : T, t.allB M = true → ∀ x, |t.find x| ≤ M ∨ t.find x = 0
  | .leaf, _, _ => Or.inr rfl
  | .node l k v r, h, x => by
    simp only [T.allB, Bool.and_eq_true, decide_eq_true_eq] at h
    unfold T.find
    split_ifs
    · exact T.find_bound l h.1.1 x
    · exact T.find_bound r h.2 x
    · exact Or.inl h.1.2

theorem tbl_bound : tbl.allB 178 = true := by decide +kernel

theorem phi_bound (a b c d e f : ℕ) : |phi a b c d e f| ≤ 178 := by
  rcases T.find_bound tbl tbl_bound (key a b c d e f) with h | h
  · exact h
  · unfold phi; rw [h]; norm_num

/-! ## The labels of a packing -/

section Labels

variable {P : Set (Set (ℤ × ℤ))}

open Classical in
/-- The label of a cell (Section 3.1): `1 + i` for the cell number `i` of a horizontal bar, `4 + i` for the cell number `i` of a
vertical bar, and `0` for an empty cell. -/
noncomputable def lab (P : Set (Set (ℤ × ℤ))) (z : ℤ × ℤ) : ℕ :=
  if h : ∃ c, hbar 3 z.1 c ∈ P ∧ c ≤ z.2 ∧ z.2 < c + 3 then 1 + (z.2 - h.choose).toNat
  else if h' : ∃ r, vbar 3 r z.2 ∈ P ∧ r ≤ z.1 ∧ z.1 < r + 3 then 4 + (z.1 - h'.choose).toNat
  else 0

theorem mem_hbar3 {r c x y : ℤ} : (x, y) ∈ hbar 3 r c ↔ x = r ∧ c ≤ y ∧ y < c + 3 := by
  simp [hbar]

theorem mem_vbar3 {r c x y : ℤ} : (x, y) ∈ vbar 3 r c ↔ y = c ∧ r ≤ x ∧ x < r + 3 := by
  simp [vbar]

theorem lab_lt (z : ℤ × ℤ) : lab P z < 7 := by
  unfold lab
  split_ifs with h h'
  · have := h.choose_spec; omega
  · have := h'.choose_spec; omega
  · omega

theorem lab_h (hP : IsPacking 3 P) {r c x : ℤ} (hB : hbar 3 r c ∈ P) (h1 : c ≤ x) (h2 : x < c + 3) :
    lab P (r, x) = 1 + (x - c).toNat := by
  have hex : ∃ c', hbar 3 (r, x).1 c' ∈ P ∧ c' ≤ (r, x).2 ∧ (r, x).2 < c' + 3 := ⟨c, hB, h1, h2⟩
  unfold lab; rw [dif_pos hex]
  obtain ⟨hB', h1', h2'⟩ := hex.choose_spec
  have : hex.choose = c := by
    by_contra hne
    have hd := hP.2 _ hB' _ hB (fun e => hne (hbar_inj (by norm_num) e).2)
    exact Set.disjoint_left.1 hd (mem_hbar3.2 ⟨rfl, h1', h2'⟩) (mem_hbar3.2 ⟨rfl, h1, h2⟩)
  rw [this]

theorem lab_v (hP : IsPacking 3 P) {r c y : ℤ} (hB : vbar 3 r c ∈ P) (h1 : r ≤ y) (h2 : y < r + 3) :
    lab P (y, c) = 4 + (y - r).toNat := by
  have hn : ¬ ∃ c', hbar 3 (y, c).1 c' ∈ P ∧ c' ≤ (y, c).2 ∧ (y, c).2 < c' + 3 := by
    rintro ⟨c', hB', h1', h2'⟩
    have hd := hP.2 _ hB' _ hB (hbar_ne_vbar (by norm_num))
    exact Set.disjoint_left.1 hd (mem_hbar3.2 ⟨rfl, h1', h2'⟩) (mem_vbar3.2 ⟨rfl, h1, h2⟩)
  have hex : ∃ r', vbar 3 r' (y, c).2 ∈ P ∧ r' ≤ (y, c).1 ∧ (y, c).1 < r' + 3 := ⟨r, hB, h1, h2⟩
  unfold lab; rw [dif_neg hn, dif_pos hex]
  obtain ⟨hB', h1', h2'⟩ := hex.choose_spec
  have : hex.choose = r := by
    by_contra hne
    have hd := hP.2 _ hB' _ hB (fun e => hne (vbar_inj (by norm_num) e).1)
    exact Set.disjoint_left.1 hd (mem_vbar3.2 ⟨rfl, h1', h2'⟩) (mem_vbar3.2 ⟨rfl, h1, h2⟩)
  rw [this]

theorem lab_zero {z : ℤ × ℤ} (hz : z ∉ covered P) : lab P z = 0 := by
  have h1 : ¬ ∃ c, hbar 3 z.1 c ∈ P ∧ c ≤ z.2 ∧ z.2 < c + 3 := by
    rintro ⟨c, hB, h1, h2⟩; exact hz ⟨_, hB, rfl, h1, by simpa using h2⟩
  have h2 : ¬ ∃ r, vbar 3 r z.2 ∈ P ∧ r ≤ z.1 ∧ z.1 < r + 3 := by
    rintro ⟨r, hB, h1, h2⟩; exact hz ⟨_, hB, rfl, h1, by simpa using h2⟩
  unfold lab; rw [dif_neg h1, dif_neg h2]

theorem lab_cases (hP : IsPacking 3 P) (r c : ℤ) :
    ((r, c) ∉ covered P ∧ lab P (r, c) = 0) ∨
    (∃ c0, hbar 3 r c0 ∈ P ∧ c0 ≤ c ∧ c < c0 + 3 ∧ lab P (r, c) = 1 + (c - c0).toNat) ∨
    (∃ r0, vbar 3 r0 c ∈ P ∧ r0 ≤ r ∧ r < r0 + 3 ∧ lab P (r, c) = 4 + (r - r0).toNat) := by
  by_cases hz : (r, c) ∈ covered P
  · obtain ⟨X, hX, hzX⟩ := hz
    obtain ⟨r', c', rfl | rfl⟩ := hP.1 X hX
    · obtain ⟨e, h1, h2⟩ := mem_hbar3.1 hzX
      subst e
      exact Or.inr (Or.inl ⟨c', hX, h1, h2, lab_h hP hX h1 h2⟩)
    · obtain ⟨e, h1, h2⟩ := mem_vbar3.1 hzX
      subst e
      exact Or.inr (Or.inr ⟨r', hX, h1, h2, lab_v hP hX h1 h2⟩)
  · exact Or.inl ⟨hz, lab_zero hz⟩

theorem lab_ne_zero (hP : IsPacking 3 P) {r c : ℤ} (hz : (r, c) ∈ covered P) : lab P (r, c) ≠ 0 := by
  rcases lab_cases hP r c with ⟨h, -⟩ | ⟨c0, -, -, -, h⟩ | ⟨r0, -, -, -, h⟩
  · exact absurd hz h
  · omega
  · omega

open Classical in
theorem cnt_lab (hP : IsPacking 3 P) (r c : ℤ) : cnt (lab P (r, c)) = if (r, c) ∈ covered P then 1 else 0 := by
  by_cases hz : (r, c) ∈ covered P
  · rw [if_pos hz]; have := lab_ne_zero hP hz; simp [cnt, this]
  · rw [if_neg hz, lab_zero hz]; rfl

/-- Labels in a row: `<` is followed by `=`, and `=` by `>`, and conversely. -/
theorem h_step (hP : IsPacking 3 P) (r c : ℤ) :
    (lab P (r, c) = 1 ↔ lab P (r, c + 1) = 2) ∧ (lab P (r, c) = 2 ↔ lab P (r, c + 1) = 3) := by
  have A := lab_cases hP r c
  have B := lab_cases hP r (c + 1)
  refine ⟨⟨fun h => ?_, fun h => ?_⟩, ⟨fun h => ?_, fun h => ?_⟩⟩
  · rcases A with ⟨-, hA⟩ | ⟨c0, hB, h1, h2, hA⟩ | ⟨r0, hB, h1, h2, hA⟩ <;> rw [hA] at h <;>
      first | omega | (rw [lab_h hP hB (by omega) (by omega)]; omega)
  · rcases B with ⟨-, hA⟩ | ⟨c0, hB, h1, h2, hA⟩ | ⟨r0, hB, h1, h2, hA⟩ <;> rw [hA] at h <;>
      first | omega | (rw [lab_h hP hB (by omega) (by omega)]; omega)
  · rcases A with ⟨-, hA⟩ | ⟨c0, hB, h1, h2, hA⟩ | ⟨r0, hB, h1, h2, hA⟩ <;> rw [hA] at h <;>
      first | omega | (rw [lab_h hP hB (by omega) (by omega)]; omega)
  · rcases B with ⟨-, hA⟩ | ⟨c0, hB, h1, h2, hA⟩ | ⟨r0, hB, h1, h2, hA⟩ <;> rw [hA] at h <;>
      first | omega | (rw [lab_h hP hB (by omega) (by omega)]; omega)

/-- Labels in a column: `^` is followed by `|`, and `|` by `v`, and conversely. -/
theorem v_step (hP : IsPacking 3 P) (r c : ℤ) :
    (lab P (r, c) = 4 ↔ lab P (r + 1, c) = 5) ∧ (lab P (r, c) = 5 ↔ lab P (r + 1, c) = 6) := by
  have A := lab_cases hP r c
  have B := lab_cases hP (r + 1) c
  refine ⟨⟨fun h => ?_, fun h => ?_⟩, ⟨fun h => ?_, fun h => ?_⟩⟩
  · rcases A with ⟨-, hA⟩ | ⟨c0, hB, h1, h2, hA⟩ | ⟨r0, hB, h1, h2, hA⟩ <;> rw [hA] at h <;>
      first | omega | (rw [lab_v hP hB (by omega) (by omega)]; omega)
  · rcases B with ⟨-, hA⟩ | ⟨c0, hB, h1, h2, hA⟩ | ⟨r0, hB, h1, h2, hA⟩ <;> rw [hA] at h <;>
      first | omega | (rw [lab_v hP hB (by omega) (by omega)]; omega)
  · rcases A with ⟨-, hA⟩ | ⟨c0, hB, h1, h2, hA⟩ | ⟨r0, hB, h1, h2, hA⟩ <;> rw [hA] at h <;>
      first | omega | (rw [lab_v hP hB (by omega) (by omega)]; omega)
  · rcases B with ⟨-, hA⟩ | ⟨c0, hB, h1, h2, hA⟩ | ⟨r0, hB, h1, h2, hA⟩ <;> rw [hA] at h <;>
      first | omega | (rw [lab_v hP hB (by omega) (by omega)]; omega)

/-- No three consecutive empty cells in a row. -/
theorem h_three (hP : IsPacking 3 P) (hmax : IsMaximal 3 P) (r c : ℤ) :
    ¬ (lab P (r, c) = 0 ∧ lab P (r, c + 1) = 0 ∧ lab P (r, c + 2) = 0) := by
  rintro ⟨h0, h1, h2⟩
  obtain ⟨⟨x, y⟩, hz, hcov⟩ := hmax.meets (by norm_num) (B := hbar 3 r c) ⟨r, c, Or.inl rfl⟩
  obtain ⟨rfl, hy1, hy2⟩ := mem_hbar3.1 hz
  have := lab_ne_zero hP hcov
  rcases (show y = c ∨ y = c + 1 ∨ y = c + 2 by omega) with rfl | rfl | rfl <;> contradiction

/-- No three consecutive empty cells in a column. -/
theorem v_three (hP : IsPacking 3 P) (hmax : IsMaximal 3 P) (r c : ℤ) :
    ¬ (lab P (r, c) = 0 ∧ lab P (r + 1, c) = 0 ∧ lab P (r + 2, c) = 0) := by
  rintro ⟨h0, h1, h2⟩
  obtain ⟨⟨x, y⟩, hz, hcov⟩ := hmax.meets (by norm_num) (B := vbar 3 r c) ⟨r, c, Or.inr rfl⟩
  obtain ⟨rfl, hx1, hx2⟩ := mem_vbar3.1 hz
  have := lab_ne_zero hP hcov
  rcases (show x = r ∨ x = r + 1 ∨ x = r + 2 by omega) with rfl | rfl | rfl <;> contradiction

theorem row_ok (hP : IsPacking 3 P) (hmax : IsMaximal 3 P) (r c : ℤ) :
    rowOk (lab P (r, c)) (lab P (r, c + 1)) (lab P (r, c + 2)) := by
  have h1 := h_step hP r c
  have h2 := h_step hP r (c + 1)
  rw [show c + 1 + 1 = c + 2 by ring] at h2
  exact ⟨h1.1, h1.2, h2.1, h2.2, h_three hP hmax r c⟩

theorem col_ok (hP : IsPacking 3 P) (hmax : IsMaximal 3 P) (r c : ℤ) :
    colOk (lab P (r, c)) (lab P (r + 1, c)) (lab P (r + 2, c)) := by
  have h1 := v_step hP r c
  have h2 := v_step hP (r + 1) c
  rw [show r + 1 + 1 = r + 2 by ring] at h2
  exact ⟨h1.1, h1.2, h2.1, h2.2, v_three hP hmax r c⟩

/-- `J` on the window of the packing with the upper left cell `(r, c)`. -/
noncomputable def Jq (P : Set (Set (ℤ × ℤ))) (r c : ℤ) : ℤ :=
  J (lab P (r, c)) (lab P (r, c + 1)) (lab P (r, c + 2)) (lab P (r + 1, c)) (lab P (r + 1, c + 1)) (lab P (r + 1, c + 2))
    (lab P (r + 2, c)) (lab P (r + 2, c + 1)) (lab P (r + 2, c + 2))

/-- Every window of a maximal packing is legal, so `J ≥ 0` on it. -/
theorem Jq_nonneg (hP : IsPacking 3 P) (hmax : IsMaximal 3 P) (r c : ℤ) : 0 ≤ Jq P r c :=
  check_sound (lab_lt _) (lab_lt _) (lab_lt _) (lab_lt _) (lab_lt _) (lab_lt _) (lab_lt _) (lab_lt _) (lab_lt _)
    (row_ok hP hmax r c) (row_ok hP hmax (r + 1) c) (row_ok hP hmax (r + 2) c)
    (col_ok hP hmax r c) (col_ok hP hmax r (c + 1)) (col_ok hP hmax r (c + 2))

/-- `φ` on the 2 × 3 window with the upper left cell `(r, c)`. -/
noncomputable def phH (P : Set (Set (ℤ × ℤ))) (r c : ℤ) : ℤ :=
  phi (lab P (r, c)) (lab P (r, c + 1)) (lab P (r, c + 2)) (lab P (r + 1, c)) (lab P (r + 1, c + 1)) (lab P (r + 1, c + 2))

/-- `φ` on the transpose of the 3 × 2 window with the upper left cell `(r, c)`. -/
noncomputable def phT (P : Set (Set (ℤ × ℤ))) (r c : ℤ) : ℤ :=
  phi (tl (lab P (r, c))) (tl (lab P (r + 1, c))) (tl (lab P (r + 2, c))) (tl (lab P (r, c + 1))) (tl (lab P (r + 1, c + 1)))
    (tl (lab P (r + 2, c + 1)))

/-- The number of covered cells, `0` or `1`. -/
noncomputable def g (P : Set (Set (ℤ × ℤ))) (r c : ℤ) : ℤ := cnt (lab P (r, c))

theorem Jq_eq (r c : ℤ) : Jq P r c = 188 * (∑ i ∈ range 3, ∑ j ∈ range 3, g P (r + i) (c + j)) - 972
    - 2 * (phH P r c - phH P (r + 1) c) - 2 * (phT P r c - phT P r (c + 1)) := by
  have e1 : r + 1 + 1 = r + 2 := by ring
  have e2 : c + 1 + 1 = c + 2 := by ring
  simp only [Jq, J, phH, phT, g, sum_range_succ, sum_range_zero, Nat.cast_zero, Nat.cast_one, Nat.cast_ofNat, add_zero,
    zero_add, e1, e2]
  ring

/-- **Section 7 of AMR-2026-020.** In every maximal packing by bars of three cells, every square of `N × N` cells contains at
least `(972 N² − 8192 N) / 1692` covered cells. Note `972 / 1692 = 27 / 47`. -/
theorem bound_27_47 (hP : IsPacking 3 P) (hmax : IsMaximal 3 P) (r0 c0 : ℤ) (N : ℕ) :
    972 * (N : ℤ) ^ 2 - 8192 * N ≤ 1692 * count P r0 c0 N := by
  classical
  have hX : (count P r0 c0 N : ℤ) = S r0 c0 N (g P) := by
    rw [count_eq]; congr 1; funext r c; exact (cnt_lab hP r c).symm
  have hg : ∀ r c, |g P r c| ≤ 1 := fun r c => by
    unfold g cnt; split_ifs <;> norm_num
  have hH : ∀ r c, |phH P r c| ≤ 178 := fun r c => phi_bound _ _ _ _ _ _
  have hT : ∀ r c, |phT P r c| ≤ 178 := fun r c => phi_bound _ _ _ _ _ _
  have h0 : 0 ≤ S r0 c0 N (Jq P) := S_nonneg (Jq_nonneg hP hmax)
  have hS : S r0 c0 N (Jq P) = 188 * (∑ i ∈ range 3, ∑ j ∈ range 3, S r0 c0 N (fun r c => g P (r + i) (c + j)))
      - 972 * N * N - 2 * (S r0 c0 N (phH P) - S r0 c0 N (fun r c => phH P (r + 1) c))
      - 2 * (S r0 c0 N (phT P) - S r0 c0 N (fun r c => phT P r (c + 1))) := by
    rw [show Jq P = fun r c => 188 * (∑ i ∈ range 3, ∑ j ∈ range 3, g P (r + i) (c + j)) - 972
        - 2 * (phH P r c - phH P (r + 1) c) - 2 * (phT P r c - phT P r (c + 1)) from funext fun r => funext fun c => Jq_eq r c]
    rw [S_sub, S_sub, S_sub, S_mul, S_const, S_mul, S_mul, S_sub, S_sub, S_sum]
    simp only [S_sum]
  have hcov : ∑ i ∈ range 3, ∑ j ∈ range 3, S r0 c0 N (fun r c => g P (r + i) (c + j)) ≤ 9 * S r0 c0 N (g P) + 36 * N := by
    have : ∀ i j : ℕ, S r0 c0 N (fun r c => g P (r + i) (c + j)) ≤ S r0 c0 N (g P) + 2 * (i + j) * N := fun i j => by
      have := S_shift (r0 := r0) (c0 := c0) (N := N) hg i j
      have := (abs_le.1 this).2; linarith
    calc _ ≤ ∑ i ∈ range 3, ∑ j ∈ range 3, (S r0 c0 N (g P) + 2 * (i + j) * N) :=
          sum_le_sum fun i _ => sum_le_sum fun j _ => this i j
      _ = 9 * S r0 c0 N (g P) + 36 * N := by simp only [sum_range_succ, sum_range_zero]; push_cast; ring
  have hd := S_down1 (r0 := r0) (c0 := c0) (N := N) hH
  have hr := S_right1 (r0 := r0) (c0 := c0) (N := N) hT
  have hd' := abs_le.1 hd
  have hr' := abs_le.1 hr
  rw [hX, sq]
  nlinarith

end Labels

/-! ## The lower density (copied from `Bars037/LowerDensity.lean`) -/

open Filter

/-- The proportion of covered cells in the square of `N × N` cells with the corner `(r, c)`. -/
noncomputable def ratio (P : Set (Set (ℤ × ℤ))) (r c : ℤ) (N : ℕ) : ℝ := (count P r c N : ℝ) / (N : ℝ) ^ 2

/-- The lower density: the lower limit of the proportion of covered cells. -/
noncomputable def lowerDensity (P : Set (Set (ℤ × ℤ))) (r c : ℤ) : ℝ := liminf (ratio P r c) atTop

variable {P : Set (Set (ℤ × ℤ))}

theorem ratio_le_one (r c : ℤ) (N : ℕ) : ratio P r c N ≤ 1 := by
  classical
  have h : count P r c N ≤ N ^ 2 := by
    unfold count
    refine (Finset.card_filter_le _ _).trans (le_of_eq ?_)
    simp [square, sq]
  exact div_le_one_of_le₀ (by exact_mod_cast h) (by positivity)

theorem ratio_bdd_above (r c : ℤ) : IsBoundedUnder (· ≤ ·) atTop (ratio P r c) := isBoundedUnder_of ⟨1, ratio_le_one r c⟩

theorem ratio_lower (hP : IsPacking 3 P) (hmax : IsMaximal 3 P) (r c : ℤ) {N : ℕ} (hN : 0 < N) :
    27 / 47 - (8192 / 1692 : ℝ) / N ≤ ratio P r c N := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have h1 : 972 * (N : ℝ) ^ 2 - 8192 * N ≤ 1692 * count P r c N := by exact_mod_cast bound_27_47 hP hmax r c N
  have h2 : 27 / 47 - (8192 / 1692 : ℝ) / N = (972 * (N : ℝ) ^ 2 - 8192 * N) / (1692 * (N : ℝ) ^ 2) := by
    field_simp; ring
  unfold ratio
  rw [h2, div_le_div_iff₀ (by positivity) (by positivity)]
  nlinarith [mul_le_mul_of_nonneg_right h1 (show (0 : ℝ) ≤ (N : ℝ) ^ 2 by positivity)]

/-- **Section 7 of AMR-2026-020**: every maximal packing by bars of three cells has lower density at least `27/47`, for every
corner of the squares. The packing need not be periodic, and need not have a density. -/
theorem lowerDensity_ge (hP : IsPacking 3 P) (hmax : IsMaximal 3 P) (r c : ℤ) : 27 / 47 ≤ lowerDensity P r c := by
  have lim : Tendsto (fun N : ℕ => 27 / 47 - (8192 / 1692 : ℝ) / N) atTop (nhds (27 / 47 - 0)) :=
    tendsto_const_nhds.sub (tendsto_const_div_atTop_nhds_zero_nat _)
  rw [sub_zero] at lim
  rw [← lim.liminf_eq]
  refine liminf_le_liminf ?_ lim.isBoundedUnder_ge (ratio_bdd_above r c).isCoboundedUnder_ge
  filter_upwards [eventually_gt_atTop 0] with N hN
  exact ratio_lower hP hmax r c hN

/-- The same for packings that have a density. -/
theorem density_ge (hP : IsPacking 3 P) (hmax : IsMaximal 3 P) {d : ℝ} (hd : HasDensity P d) : 27 / 47 ≤ d := by
  have := lowerDensity_ge hP hmax 0 0
  unfold lowerDensity ratio at this
  rwa [(hd 0 0).liminf_eq] at this

end Bars020

#print axioms Bars020.bound_27_47
#print axioms Bars020.lowerDensity_ge
#print axioms Bars020.density_ge
