import B037.Shrink
import Mathlib.Tactic
import Mathlib.Data.Int.Interval
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# The plane: packings, types, clocks, and the steps of the strips (AMR-2026-037, Sections 4 and 6)

The definitions from `Cell` to `square`, the transposed packing, the sums over squares and the offsets of the cells in
the bars are copied from the Lean proof of Theorem 4 of AMR-2026-050 (`Bars050T4/Basic.lean`), with both lengths equal
to `m` here. `clk` is the clock of Section 4, `rowAt` and `stepAt` the row and the step of a strip at a position, and
`stepAt_ok`: for a maximal packing every step obeys the rules.
-/

set_option maxRecDepth 100000

namespace Bars037B

open Finset
/-- Cells are pairs (row, column); rows are counted downwards. -/
abbrev Cell := ℤ × ℤ

/-- The horizontal bar of `a` cells whose first (left) cell is `p`. -/
def hbar (a : ℕ) (p : Cell) : Set Cell := {z | z.1 = p.1 ∧ p.2 ≤ z.2 ∧ z.2 < p.2 + a}

/-- The vertical bar of `b` cells whose top cell is `p`. -/
def vbar (b : ℕ) (p : Cell) : Set Cell := {z | z.2 = p.2 ∧ p.1 ≤ z.1 ∧ z.1 < p.1 + b}

/-- A packing: horizontal bars of `a` cells (given by their first cells) and vertical bars
of `b` cells (given by their top cells), pairwise disjoint. -/
structure Packing (a b : ℕ) where
  H : Set Cell
  V : Set Cell
  hh : ∀ p ∈ H, ∀ q ∈ H, p ≠ q → Disjoint (hbar a p) (hbar a q)
  vv : ∀ p ∈ V, ∀ q ∈ V, p ≠ q → Disjoint (vbar b p) (vbar b q)
  hv : ∀ p ∈ H, ∀ q ∈ V, Disjoint (hbar a p) (vbar b q)

namespace Packing

variable {a b : ℕ} (P : Packing a b)

/-- A cell is covered if it lies in one of the bars. -/
def covered (z : Cell) : Prop := (∃ p ∈ P.H, z ∈ hbar a p) ∨ (∃ p ∈ P.V, z ∈ vbar b p)

/-- Maximal: no horizontal and no vertical bar can be added, that is, every possible bar
contains a covered cell. -/
def IsMaximal : Prop :=
  (∀ p, ∃ z ∈ hbar a p, P.covered z) ∧ (∀ p, ∃ z ∈ vbar b p, P.covered z)

end Packing

/-- The square of `N × N` cells with the upper left corner `(r0, c0)`. -/
noncomputable def square (r0 c0 : ℤ) (N : ℕ) : Finset Cell := Ico r0 (r0 + N) ×ˢ Ico c0 (c0 + N)

section Transpose

variable {a b : ℕ}

/-- The transposed packing: rows and columns exchanged. -/
def Packing.transpose (P : Packing a b) : Packing b a where
  H := {p | p.swap ∈ P.V}
  V := {p | p.swap ∈ P.H}
  hh := fun p hp q hq hne => Set.disjoint_left.mpr fun z h1 h2 =>
    Set.disjoint_left.mp (P.vv _ hp _ hq (fun h => hne (Prod.swap_injective h)))
      (show z.swap ∈ vbar b p.swap from h1) (show z.swap ∈ vbar b q.swap from h2)
  vv := fun p hp q hq hne => Set.disjoint_left.mpr fun z h1 h2 =>
    Set.disjoint_left.mp (P.hh _ hp _ hq (fun h => hne (Prod.swap_injective h)))
      (show z.swap ∈ hbar a p.swap from h1) (show z.swap ∈ hbar a q.swap from h2)
  hv := fun p hp q hq => Set.disjoint_left.mpr fun z h1 h2 =>
    Set.disjoint_left.mp (P.hv _ hq _ hp)
      (show z.swap ∈ hbar a q.swap from h2) (show z.swap ∈ vbar b p.swap from h1)

lemma transpose_covered (P : Packing a b) (z : Cell) :
    P.transpose.covered z ↔ P.covered z.swap := by
  unfold Packing.covered
  constructor
  · rintro (⟨p, hp, h⟩ | ⟨p, hp, h⟩)
    · exact Or.inr ⟨p.swap, hp, h⟩
    · exact Or.inl ⟨p.swap, hp, h⟩
  · rintro (⟨p, hp, h⟩ | ⟨p, hp, h⟩)
    · exact Or.inr ⟨p.swap, by simpa [Packing.transpose] using hp, h⟩
    · exact Or.inl ⟨p.swap, by simpa [Packing.transpose] using hp, h⟩

lemma transpose_maximal (P : Packing a b) (hP : P.IsMaximal) : P.transpose.IsMaximal := by
  constructor
  · intro p
    obtain ⟨z, hz, hc⟩ := hP.2 p.swap
    exact ⟨z.swap, hz, (transpose_covered P _).mpr (by simpa using hc)⟩
  · intro p
    obtain ⟨z, hz, hc⟩ := hP.1 p.swap
    exact ⟨z.swap, hz, (transpose_covered P _).mpr (by simpa using hc)⟩

open Classical in
lemma transpose_count (P : Packing a b) (r0 c0 : ℤ) (N : ℕ) :
    #((square r0 c0 N).filter P.transpose.covered) = #((square c0 r0 N).filter P.covered) := by
  refine card_nbij' Prod.swap Prod.swap ?_ ?_ (fun z _ => Prod.swap_swap z)
    (fun z _ => Prod.swap_swap z)
  · intro z hz
    simp only [coe_filter, square, mem_product, Set.mem_ofPred_eq] at hz ⊢
    exact ⟨⟨hz.1.2, hz.1.1⟩, (transpose_covered P z).mp hz.2⟩
  · intro z hz
    simp only [coe_filter, square, mem_product, Set.mem_ofPred_eq] at hz ⊢
    exact ⟨⟨hz.1.2, hz.1.1⟩, (transpose_covered P z.swap).mpr (by simpa using hz.2)⟩

end Transpose


/-- The sum of `f` over the square of `N × N` cells with the upper left cell `(r0, c0)`. -/
def S (r0 c0 : ℤ) (N : ℕ) (f : ℤ → ℤ → ℤ) : ℤ := ∑ i ∈ range N, ∑ j ∈ range N, f (r0 + i) (c0 + j)

theorem sum_Ico_int (g : ℤ → ℤ) (a : ℤ) (N : ℕ) : ∑ x ∈ Ico a (a + N), g x = ∑ i ∈ range N, g (a + i) := by
  refine sum_nbij' (fun x => (x - a).toNat) (fun i => a + (i : ℕ)) ?_ ?_ ?_ ?_ ?_
  · intro x hx; rw [mem_Ico] at hx; exact mem_range.2 (by omega)
  · intro i hi; have := mem_range.1 hi; exact mem_Ico.2 (by omega)
  · intro x hx; rw [mem_Ico] at hx; omega
  · intro i _; simp
  · intro x hx; rw [mem_Ico] at hx; congr 1; omega

section Sums

variable {r0 c0 : ℤ} {N : ℕ}

theorem S_sum {ι : Type*} (s : Finset ι) (f : ι → ℤ → ℤ → ℤ) :
    S r0 c0 N (fun r c => ∑ k ∈ s, f k r c) = ∑ k ∈ s, S r0 c0 N (f k) := by
  simp only [S]
  exact (sum_congr rfl fun i _ => sum_comm).trans sum_comm

theorem S_add (f g : ℤ → ℤ → ℤ) : S r0 c0 N (fun r c => f r c + g r c) = S r0 c0 N f + S r0 c0 N g := by
  simp only [S, sum_add_distrib]

theorem S_sub (f g : ℤ → ℤ → ℤ) : S r0 c0 N (fun r c => f r c - g r c) = S r0 c0 N f - S r0 c0 N g := by
  simp only [S, sum_sub_distrib]

theorem S_mul (a : ℤ) (f : ℤ → ℤ → ℤ) : S r0 c0 N (fun r c => a * f r c) = a * S r0 c0 N f := by
  simp only [S, mul_sum]

theorem S_neg (f : ℤ → ℤ → ℤ) : S r0 c0 N (fun r c => - f r c) = - S r0 c0 N f := by
  simp only [S, sum_neg_distrib]

theorem S_const (a : ℤ) : S r0 c0 N (fun _ _ => a) = a * N * N := by
  simp only [S, sum_const, card_range, nsmul_eq_mul]; ring

theorem S_nonneg {f : ℤ → ℤ → ℤ} (h : ∀ r c, 0 ≤ f r c) : 0 ≤ S r0 c0 N f :=
  sum_nonneg fun _ _ => sum_nonneg fun _ _ => h _ _

/-- Summing `f` with the two coordinates exchanged over the reflected square. -/
theorem S_swap (f : ℤ → ℤ → ℤ) : S c0 r0 N (fun r c => f c r) = S r0 c0 N f := by
  simp only [S]; exact sum_comm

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

/-- One step down changes a sum over a square by at most `2NM` (as in the proof of Theorem 4). -/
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

/-- One step to the right changes a sum over a square by at most `2NM` (as in the proof of Theorem 4). -/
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
theorem S_congr {f g : ℤ → ℤ → ℤ} (h : ∀ r c, f r c = g r c) : S r0 c0 N f = S r0 c0 N g := by
  simp only [S, h]

/-- The sum of a difference along the rows. -/
theorem S_tele (g : ℤ → ℤ → ℤ) :
    S r0 c0 N (fun r c => g r c - g r (c + 1)) = ∑ i ∈ range N, (g (r0 + i) c0 - g (r0 + i) (c0 + N)) := by
  unfold S
  refine sum_congr rfl fun i _ => ?_
  have := tele (fun c => g (r0 + i) c) c0 N
  rw [← neg_sub, ← this, ← sum_neg_distrib]
  refine sum_congr rfl fun j _ => ?_
  simp only [neg_sub]

theorem S_tele_le (g : ℤ → ℤ → ℤ) {lo hi : ℤ} (hg : ∀ r c, lo ≤ g r c ∧ g r c ≤ hi) :
    S r0 c0 N (fun r c => g r c - g r (c + 1)) ≤ N * (hi - lo) := by
  rw [S_tele]
  calc ∑ i ∈ range N, (g (r0 + i) c0 - g (r0 + i) (c0 + N)) ≤ ∑ _i ∈ range N, (hi - lo) :=
        sum_le_sum fun i _ => by have := hg (r0 + i) c0; have := hg (r0 + i) (c0 + N); linarith
    _ = N * (hi - lo) := by rw [sum_const, card_range, nsmul_eq_mul]

end Sums

/-! ## The labels of a maximal packing -/

section Labels

open Classical

variable {a b : ℕ} (P : Packing a b)

/-- The cell `(r, c)` is the cell number `i` (from `0`) of a horizontal bar. -/
def hoff (r c : ℤ) (i : ℕ) : Prop := i < a ∧ (r, c - i) ∈ P.H

/-- The cell `(r, c)` is the cell number `k` (from `0`) of a vertical bar. -/
def voff (r c : ℤ) (k : ℕ) : Prop := k < b ∧ (r - k, c) ∈ P.V

variable {P}

theorem mem_hbar_self {r c : ℤ} {i : ℕ} (hi : i < a) : (r, c) ∈ hbar a (r, c - i) :=
  ⟨rfl, show c - (i : ℤ) ≤ c by omega, show c < c - (i : ℤ) + a by omega⟩

theorem mem_vbar_self {r c : ℤ} {k : ℕ} (hk : k < b) : (r, c) ∈ vbar b (r - k, c) :=
  ⟨rfl, show r - (k : ℤ) ≤ r by omega, show r < r - (k : ℤ) + b by omega⟩

theorem hoff_unique {r c : ℤ} {i j : ℕ} (h1 : hoff P r c i) (h2 : hoff P r c j) : i = j := by
  by_contra hne
  have hd := P.hh _ h1.2 _ h2.2 (fun h => hne (by have := (Prod.mk.inj h).2; omega))
  exact Set.disjoint_left.mp hd (mem_hbar_self h1.1) (mem_hbar_self h2.1)

theorem voff_unique {r c : ℤ} {i j : ℕ} (h1 : voff P r c i) (h2 : voff P r c j) : i = j := by
  by_contra hne
  have hd := P.vv _ h1.2 _ h2.2 (fun h => hne (by have := (Prod.mk.inj h).1; omega))
  exact Set.disjoint_left.mp hd (mem_vbar_self h1.1) (mem_vbar_self h2.1)

theorem hv_excl {r c : ℤ} {i k : ℕ} (h1 : hoff P r c i) (h2 : voff P r c k) : False := by
  have hd := P.hv _ h1.2 _ h2.2
  exact Set.disjoint_left.mp hd (mem_hbar_self h1.1) (mem_vbar_self h2.1)

theorem covered_iff' (r c : ℤ) : P.covered (r, c) ↔ (∃ i, hoff P r c i) ∨ (∃ k, voff P r c k) := by
  constructor
  · rintro (⟨p, hp, h1, h2, h3⟩ | ⟨p, hp, h1, h2, h3⟩)
    · left
      refine ⟨(c - p.2).toNat, by simp only at h2 h3; omega, ?_⟩
      have : (r, c - ((c - p.2).toNat : ℕ)) = p := by
        simp only at h1 h2; ext <;> simp only <;> omega
      rw [this]; exact hp
    · right
      refine ⟨(r - p.1).toNat, by simp only at h2 h3; omega, ?_⟩
      have : (r - ((r - p.1).toNat : ℕ), c) = p := by
        simp only at h1 h2; ext <;> simp only <;> omega
      rw [this]; exact hp
  · rintro (⟨i, hi, hp⟩ | ⟨k, hk, hp⟩)
    · exact Or.inl ⟨_, hp, mem_hbar_self hi⟩
    · exact Or.inr ⟨_, hp, mem_vbar_self hk⟩

/-- The type of a cell: `0` empty, `1 2 3` first, inner and last cell of a horizontal bar, `4 5 6` top, inner and bottom
cell of a vertical bar. -/
noncomputable def ty (P : Packing a b) (r c : ℤ) : ℕ :=
  if h : ∃ i, hoff P r c i then (if Nat.find h = 0 then 1 else if Nat.find h + 1 = a then 3 else 2)
  else if h' : ∃ k, voff P r c k then (if Nat.find h' = 0 then 4 else if Nat.find h' + 1 = b then 6 else 5)
  else 0

theorem find_eq_of_hoff {r c : ℤ} {i : ℕ} (hi : hoff P r c i) (h : ∃ i, hoff P r c i) : Nat.find h = i :=
  hoff_unique (Nat.find_spec h) hi

theorem find_eq_of_voff {r c : ℤ} {k : ℕ} (hk : voff P r c k) (h : ∃ k, voff P r c k) : Nat.find h = k :=
  voff_unique (Nat.find_spec h) hk

theorem ty_h {r c : ℤ} {i : ℕ} (hi : hoff P r c i) : ty P r c = if i = 0 then 1 else if i + 1 = a then 3 else 2 := by
  unfold ty; rw [dif_pos ⟨i, hi⟩, find_eq_of_hoff hi]

theorem ty_v {r c : ℤ} {k : ℕ} (hk : voff P r c k) : ty P r c = if k = 0 then 4 else if k + 1 = b then 6 else 5 := by
  unfold ty; rw [dif_neg (fun ⟨i, hi⟩ => hv_excl hi hk), dif_pos ⟨k, hk⟩, find_eq_of_voff hk]

theorem ty_e {r c : ℤ} (h : ¬ P.covered (r, c)) : ty P r c = 0 := by
  rw [covered_iff', not_or] at h
  unfold ty; rw [dif_neg h.1, dif_neg h.2]

theorem ty_ne_zero_iff (r c : ℤ) : ty P r c ≠ 0 ↔ P.covered (r, c) := by
  constructor
  · intro h; by_contra hc; exact h (ty_e hc)
  · intro h
    rcases (covered_iff' r c).1 h with ⟨i, hi⟩ | ⟨k, hk⟩
    · rw [ty_h hi]; split_ifs <;> omega
    · rw [ty_v hk]; split_ifs <;> omega

theorem ty_lt (r c : ℤ) : ty P r c < 7 := by
  unfold ty; split_ifs <;> omega

/-- A maximal packing: every horizontal bar position meets a covered cell. -/
theorem row_meet (hP : P.IsMaximal) (r c : ℤ) : ∃ t < a, P.covered (r, c + t) := by
  obtain ⟨z, ⟨h1, h2, h3⟩, hz⟩ := hP.1 (r, c)
  refine ⟨(z.2 - c).toNat, by simp only at h2 h3; omega, ?_⟩
  have : (r, c + ((z.2 - c).toNat : ℕ)) = z := by
    simp only at h1 h2; ext <;> simp only <;> omega
  rw [this]; exact hz

/-- An empty cell of a maximal packing: the run of empty cells ending there has at most `a - 1` cells. -/
theorem empty_run (hP : P.IsMaximal) (ha : 2 ≤ a) {r c : ℤ} (h : ¬ P.covered (r, c)) :
    ∃ m, m + 2 ≤ a ∧ P.covered (r, c - 1 - m) ∧ ∀ j < m, ¬ P.covered (r, c - 1 - j) := by
  obtain ⟨t, ht, hc⟩ := row_meet hP r (c - a + 1)
  have hex : ∃ j : ℕ, P.covered (r, c - 1 - j) := by
    refine ⟨a - 2 - t, ?_⟩
    have ht' : t + 1 ≠ a := by
      intro e; apply h; convert hc using 2; omega
    convert hc using 2; omega
  refine ⟨Nat.find hex, ?_, Nat.find_spec hex, fun j hj => Nat.find_min hex hj⟩
  have ht' : t + 1 ≠ a := by
    intro e; apply h; convert hc using 2; omega
  have : Nat.find hex ≤ a - 2 - t := Nat.find_min' hex (by convert hc using 2; omega)
  omega

/-- The types of the transposed packing. -/
theorem ty_transpose (r c : ℤ) : ty P.transpose r c = TRt (ty P c r) := by
  have eh : ∀ i, hoff P.transpose r c i ↔ voff P c r i := fun i => Iff.rfl
  have ev : ∀ k, voff P.transpose r c k ↔ hoff P c r k := fun k => Iff.rfl
  by_cases hc : P.covered (c, r)
  · rcases (covered_iff' c r).1 hc with ⟨i, hi⟩ | ⟨k, hk⟩
    · rw [ty_v ((ev i).2 hi), ty_h hi]; split_ifs <;> rfl
    · rw [ty_h ((eh k).2 hk), ty_v hk]; split_ifs <;> rfl
  · have hc' : ¬ P.transpose.covered (r, c) := by rw [transpose_covered]; exact hc
    rw [ty_e hc', ty_e hc]; rfl

end Labels

open Classical in
/-- The number of covered cells as a sum over the square. -/
theorem count_S {a b : ℕ} (P : Packing a b) (r0 c0 : ℤ) (N : ℕ) :
    (#((square r0 c0 N).filter P.covered) : ℤ) = S r0 c0 N (fun r c => if P.covered (r, c) then 1 else 0) := by
  unfold S square
  rw [card_filter]; push_cast
  rw [sum_product, sum_Ico_int]
  exact sum_congr rfl fun i _ => sum_Ico_int _ c0 N

theorem pairOK_iff : ∀ a, a < 7 → ∀ b, b < 7 → (pairOK a b = true ↔ ((a = 4 ∨ a = 5) ↔ (b = 5 ∨ b = 6))) := by
  decide +kernel

theorem colOK_iff (a b c : ℕ) :
    colOK a b c = true ↔ (pairOK a b = true ∧ pairOK b c = true ∧ ¬ (a = 4 ∧ b = 5 ∧ c = 6)) := by
  have h : ∀ x y : ℕ, Nat.beq x y = false ↔ x ≠ y := fun x y => by rw [← Bool.not_eq_true, Nat.beq_eq]
  simp [colOK, h]
  tauto

/-! ## The clocks and the steps of a packing by bars of `m` cells (Section 4) -/

section Clocks

open Classical

variable {m : ℕ} (P : Packing m m)

/-- The clock of a cell: `m - 1 - i` for the cell number `i` of a horizontal bar, none for a vertical bar, and
`M - k` for an empty cell at which `k` empty cells end. -/
noncomputable def clk (r c : ℤ) : Option ℕ :=
  if h : ∃ i, hoff P r c i then some (m - 1 - Nat.find h)
  else if ∃ k, voff P r c k then none
  else if h'' : ∃ j : ℕ, P.covered (r, c - 1 - j) then some (m - 2 - Nat.find h'') else some 0

/-- The part of the cost of a step that comes from one row (`row_next`). -/
def payF (M t n : ℕ) (x : Option ℕ) : ℤ :=
  if t = 1 ∨ t = 2 then 0
  else if t = 0 then
    (if n = 1 then 2 * ((x.getD 0 : ℕ) : ℤ) - 2 * M else if n = 4 ∨ n = 6 then 2 * ((x.getD 0 : ℕ) : ℤ) - M
      else if n = 5 then 2 * ((x.getD 0 : ℕ) : ℤ) else 0)
  else (if n = 4 ∨ n = 6 then (M : ℤ) else if n = 5 then 2 * (M : ℤ) else 0)

/-- The row `r` of a strip at the column `c`. -/
noncomputable def rowAt (r c : ℤ) : Row :=
  ⟨ty P r (c - 1), ty P r c, ty P r (c + 1), clk P r c, clk P r (c + 1), payF (m - 1) (ty P r c) (ty P r (c + 1)) (clk P r c)⟩

/-- The step of the strip of the rows `r, r + 1, r + 2` from the column `c` to the column `c + 1`. -/
noncomputable def stepAt (r c : ℤ) : Step := ⟨rowAt P r c, rowAt P (r + 1) c, rowAt P (r + 2) c⟩

variable {P}

theorem clk_h {r c : ℤ} {i : ℕ} (hi : hoff P r c i) : clk P r c = some (m - 1 - i) := by
  unfold clk; rw [dif_pos ⟨i, hi⟩, find_eq_of_hoff hi]

theorem clk_v {r c : ℤ} {k : ℕ} (hk : voff P r c k) : clk P r c = none := by
  unfold clk; rw [dif_neg (fun ⟨i, hi⟩ => hv_excl hi hk), if_pos ⟨k, hk⟩]

theorem clk_e {r c : ℤ} (h : ¬ P.covered (r, c)) {j : ℕ} (hj : P.covered (r, c - 1 - j))
    (hlt : ∀ j' < j, ¬ P.covered (r, c - 1 - j')) : clk P r c = some (m - 2 - j) := by
  have h' := h
  rw [covered_iff', not_or] at h'
  unfold clk; rw [dif_neg h'.1, if_neg h'.2, dif_pos ⟨j, hj⟩]
  congr 2
  exact (Nat.find_eq_iff _).2 ⟨hj, hlt⟩

theorem hoff_succ {r c : ℤ} {i : ℕ} (hi : hoff P r c i) (h : i + 1 < m) : hoff P r (c + 1) (i + 1) :=
  ⟨h, by have := hi.2; convert this using 2; push_cast; ring⟩

theorem hoff_pred {r c : ℤ} {i : ℕ} (hi : hoff P r c (i + 1)) : hoff P r (c - 1) i :=
  ⟨by have := hi.1; omega, by have := hi.2; convert this using 2; push_cast; ring⟩

theorem voff_succ {r c : ℤ} {k : ℕ} (hk : voff P r c k) (h : k + 1 < m) : voff P (r + 1) c (k + 1) :=
  ⟨h, by have := hk.2; convert this using 2; push_cast; ring⟩

theorem voff_pred {r c : ℤ} {k : ℕ} (hk : voff P r c (k + 1)) : voff P (r - 1) c k :=
  ⟨by have := hk.1; omega, by have := hk.2; convert this using 2; push_cast; ring⟩

theorem covered_of_hoff {r c : ℤ} {i : ℕ} (hi : hoff P r c i) : P.covered (r, c) :=
  (covered_iff' r c).2 (Or.inl ⟨i, hi⟩)

theorem covered_of_voff {r c : ℤ} {k : ℕ} (hk : voff P r c k) : P.covered (r, c) :=
  (covered_iff' r c).2 (Or.inr ⟨k, hk⟩)

/-- What lies left of a cell that is not inside a horizontal bar: an empty cell, the last cell of a horizontal bar,
or a cell of a vertical bar. -/
theorem left_of_start {r c : ℤ} (h : ∀ i, hoff P r c i → i = 0) :
    ¬ P.covered (r, c - 1) ∨ hoff P r (c - 1) (m - 1) ∨ ∃ k, voff P r (c - 1) k := by
  by_cases hc : P.covered (r, c - 1)
  · rcases (covered_iff' r (c - 1)).1 hc with ⟨i, hi⟩ | hk
    · by_cases hlt : i + 1 < m
      · have h2 := hoff_succ hi hlt
        rw [sub_add_cancel] at h2
        have := h _ h2
        omega
      · right; left
        have : i = m - 1 := by have := hi.1; omega
        rw [← this]; exact hi
    · right; right; exact hk
  · left; exact hc

theorem ty_left {r c : ℤ} (h : ∀ i, hoff P r c i → i = 0) (hm : 2 ≤ m) :
    ty P r (c - 1) = 0 ∨ afterBar (ty P r (c - 1)) := by
  unfold afterBar
  rcases left_of_start h with hc | hi | ⟨k, hk⟩
  · left; exact ty_e hc
  · right; left; rw [ty_h hi]; split_ifs <;> omega
  · right; right; rw [ty_v hk]; split_ifs <;> simp

/-- What lies right of a cell that is not followed by a cell of the same horizontal bar. -/
theorem right_of_end {r c : ℤ} (h : ∀ i, hoff P r c i → i + 1 = m) :
    ¬ P.covered (r, c + 1) ∨ hoff P r (c + 1) 0 ∨ ∃ k, voff P r (c + 1) k := by
  by_cases hc : P.covered (r, c + 1)
  · rcases (covered_iff' r (c + 1)).1 hc with ⟨i, hi⟩ | hk
    · rcases i with _ | i
      · right; left; exact hi
      · have h2 := hoff_pred hi
        rw [add_sub_cancel_right] at h2
        have := h _ h2
        have := hi.1
        omega
    · right; right; exact hk
  · left; exact hc

theorem ty_hval {r c : ℤ} {i : ℕ} (hi : hoff P r c i) :
    (i = 0 → ty P r c = 1) ∧ (0 < i → i + 1 < m → ty P r c = 2) ∧ (0 < i → i + 1 = m → ty P r c = 3) := by
  rw [ty_h hi]
  refine ⟨fun h => by simp [h], fun h1 h2 => ?_, fun h1 h2 => ?_⟩
  · rw [if_neg (by omega), if_neg (by omega)]
  · rw [if_neg (by omega), if_pos h2]

theorem ty_vval {r c : ℤ} {k : ℕ} (hk : voff P r c k) : ty P r c = 4 ∨ ty P r c = 5 ∨ ty P r c = 6 := by
  rw [ty_v hk]; split_ifs <;> simp

/-- A run of empty cells that is continued by an empty cell. -/
theorem clk_e_succ {r c : ℤ} (h : ¬ P.covered (r, c)) (h' : ¬ P.covered (r, c + 1)) {j : ℕ}
    (hj : P.covered (r, c - 1 - j)) (hlt : ∀ j' < j, ¬ P.covered (r, c - 1 - j')) :
    clk P r (c + 1) = some (m - 2 - (j + 1)) := by
  refine clk_e h' (j := j + 1) (by convert hj using 2; push_cast; ring) ?_
  intro j' hj'
  rcases j' with _ | j'
  · simpa using h
  · have := hlt j' (by omega)
    convert this using 2; push_cast; ring

/-- In a maximal packing with `m ≥ 5`, every row of a strip obeys the rules (Section 4). -/
theorem rowAt_ok (hP : P.IsMaximal) (hm : 5 ≤ m) (r c : ℤ) : (rowAt P r c).ok (m - 1) := by
  unfold Row.ok rowAt
  dsimp only
  by_cases hcov : P.covered (r, c)
  · rcases (covered_iff' r c).1 hcov with ⟨i, hi⟩ | ⟨k, hk⟩
    · have hi1 := hi.1
      obtain ⟨t0, t1, t2⟩ := ty_hval hi
      rw [clk_h hi]
      by_cases hlast : i + 1 = m
      · -- the last cell of a horizontal bar
        have hl : hoff P r (c - 1) (i - 1) := hoff_pred (by rw [show i - 1 + 1 = i by omega]; exact hi)
        have hl2 : ty P r (c - 1) = 2 := (ty_hval hl).2.1 (by omega) (by omega)
        rw [t2 (by omega) hlast, hl2]
        refine ⟨?_, ?_⟩
        · unfold rowState
          iterate 5 right
          left
          exact ⟨rfl, rfl, by congr 1; omega⟩
        · rcases right_of_end (P := P) (r := r) (c := c) (fun i' hi' => by rw [← hoff_unique hi hi']; exact hlast)
            with he | h0 | ⟨k, hk⟩
          · rw [ty_e he, clk_e he (j := 0) (by simpa using hcov) (by intro j' hj'; omega)]
            simp [rowNext, payF]; omega
          · rw [(ty_hval h0).1 rfl, clk_h h0]
            simp [rowNext, payF]
          · rw [clk_v hk]
            rcases ty_vval hk with e | e | e <;> rw [e] <;> simp [rowNext, payF]
      · -- the first or an inner cell
        have hn : hoff P r (c + 1) (i + 1) := hoff_succ hi (by omega)
        rw [clk_h hn]
        rcases i with _ | i
        · rw [t0 rfl, (ty_hval hn).2.1 (by omega) (by omega)]
          refine ⟨?_, ?_⟩
          · unfold rowState
            right; right; left
            refine ⟨rfl, ty_left (fun i' hi' => (hoff_unique hi hi').symm) (by omega), by congr 1⟩
          · simp only [rowNext]
            simp [payF]
            omega
        · have hl : hoff P r (c - 1) i := hoff_pred hi
          rw [t1 (by omega) (by omega)]
          refine ⟨?_, ?_⟩
          · unfold rowState
            rcases i with _ | i
            · rw [(ty_hval hl).1 rfl]
              right; right; right; left
              exact ⟨rfl, rfl, by congr 1⟩
            · rw [(ty_hval hl).2.1 (by omega) (by omega)]
              right; right; right; right; left
              exact ⟨rfl, rfl, _, rfl, by omega, by omega⟩
          · by_cases h2 : i + 1 + 1 + 1 = m
            · rw [(ty_hval hn).2.2 (by omega) h2]
              simp only [rowNext]
              simp [payF]
              omega
            · rw [(ty_hval hn).2.1 (by omega) (by omega)]
              simp only [rowNext]
              simp [payF]
              omega
    · -- a cell of a vertical bar
      rw [clk_v hk]
      have hnoh : ∀ i, hoff P r c i → False := fun i hi => hv_excl hi hk
      refine ⟨?_, ?_⟩
      · unfold rowState
        iterate 6 right
        exact ⟨ty_vval hk, ty_left (fun i hi => (hnoh i hi).elim) (by omega), rfl⟩
      · rcases right_of_end (P := P) (r := r) (c := c) (fun i hi => (hnoh i hi).elim) with he | h0 | ⟨k', hk'⟩
        · rw [ty_e he, clk_e he (j := 0) (by simpa using hcov) (by intro j' hj'; omega)]
          rcases ty_vval hk with e | e | e <;> rw [e] <;> simp [rowNext, payF] <;> omega
        · rw [(ty_hval h0).1 rfl, clk_h h0]
          rcases ty_vval hk with e | e | e <;> rw [e] <;> simp [rowNext, payF]
        · rw [clk_v hk']
          rcases ty_vval hk with e | e | e <;> rw [e] <;> rcases ty_vval hk' with e' | e' | e' <;> rw [e'] <;>
            simp [rowNext, payF]
  · -- an empty cell
    obtain ⟨j, hj2, hj, hlt⟩ := empty_run hP (by omega) hcov
    rw [ty_e hcov, clk_e hcov hj hlt]
    have hnoh : ∀ i, hoff P r c i → False := fun i hi => hcov (covered_of_hoff hi)
    refine ⟨?_, ?_⟩
    · unfold rowState
      rcases j with _ | j
      · right; left
        refine ⟨rfl, ?_, by congr 1⟩
        rcases ty_left (P := P) (r := r) (c := c) (fun i hi => (hnoh i hi).elim) (by omega) with h0 | h0
        · exact absurd h0 ((ty_ne_zero_iff r (c - 1)).2 (by simpa using hj))
        · exact h0
      · left
        refine ⟨rfl, ty_e (by simpa using hlt 0 (by omega)), _, rfl, by omega⟩
    · rcases right_of_end (P := P) (r := r) (c := c) (fun i hi => (hnoh i hi).elim) with he | h0 | ⟨k', hk'⟩
      · obtain ⟨j2, hj22, hj2c, -⟩ := empty_run hP (by omega) he
        have hj2 : j + 1 ≤ j2 := by
          by_contra hcon
          rcases j2 with _ | k
          · exact hcov (by simpa using hj2c)
          · exact hlt k (by omega) (by convert hj2c using 2; push_cast; ring_nf)
        rw [ty_e he, clk_e_succ hcov he hj hlt]
        simp only [rowNext]
        simp [payF]
        omega
      · rw [(ty_hval h0).1 rfl, clk_h h0]
        simp only [rowNext]
        simp [payF]
      · rw [clk_v hk']
        rcases ty_vval hk' with e' | e' | e' <;> rw [e'] <;> simp only [rowNext] <;> simp [payF]

theorem ty45 (hm : 2 ≤ m) (r c : ℤ) : (ty P r c = 4 ∨ ty P r c = 5) ↔ ∃ k, voff P r c k ∧ k + 1 < m := by
  by_cases hcov : P.covered (r, c)
  · rcases (covered_iff' r c).1 hcov with ⟨i, hi⟩ | ⟨k, hk⟩
    · rw [ty_h hi]
      constructor
      · intro h; split_ifs at h <;> omega
      · rintro ⟨k, hk, -⟩; exact (hv_excl hi hk).elim
    · rw [ty_v hk]
      constructor
      · intro h; refine ⟨k, hk, ?_⟩; have := hk.1; split_ifs at h <;> omega
      · rintro ⟨k', hk', hlt⟩
        have := voff_unique hk hk'; subst this
        split_ifs <;> omega
  · rw [ty_e hcov]
    constructor
    · intro h; omega
    · rintro ⟨k, hk, -⟩; exact (hcov (covered_of_voff hk)).elim

theorem ty56 (hm : 2 ≤ m) (r c : ℤ) : (ty P r c = 5 ∨ ty P r c = 6) ↔ ∃ k, voff P r c k ∧ 1 ≤ k := by
  by_cases hcov : P.covered (r, c)
  · rcases (covered_iff' r c).1 hcov with ⟨i, hi⟩ | ⟨k, hk⟩
    · rw [ty_h hi]
      constructor
      · intro h; split_ifs at h <;> omega
      · rintro ⟨k, hk, -⟩; exact (hv_excl hi hk).elim
    · rw [ty_v hk]
      constructor
      · intro h; refine ⟨k, hk, ?_⟩; split_ifs at h <;> omega
      · rintro ⟨k', hk', hlt⟩
        have := voff_unique hk hk'; subst this
        split_ifs <;> omega
  · rw [ty_e hcov]
    constructor
    · intro h; omega
    · rintro ⟨k, hk, -⟩; exact (hcov (covered_of_voff hk)).elim

theorem pair_ty (hm : 2 ≤ m) (r c : ℤ) : pairOK (ty P r c) (ty P (r + 1) c) = true := by
  rw [pairOK_iff _ (ty_lt r c) _ (ty_lt (r + 1) c), ty45 hm, ty56 hm]
  constructor
  · rintro ⟨k, hk, hlt⟩; exact ⟨k + 1, voff_succ hk hlt, by omega⟩
  · rintro ⟨k, hk, h1⟩
    obtain ⟨k', rfl⟩ : ∃ k', k = k' + 1 := ⟨k - 1, by omega⟩
    have := voff_pred hk
    rw [add_sub_cancel_right] at this
    exact ⟨k', this, hk.1⟩

theorem col_ty (hm : 5 ≤ m) (r c : ℤ) : colOK (ty P r c) (ty P (r + 1) c) (ty P (r + 2) c) = true := by
  rw [colOK_iff]
  have e : r + 2 = r + 1 + 1 := by ring
  refine ⟨pair_ty (by omega) r c, by rw [e]; exact pair_ty (by omega) (r + 1) c, ?_⟩
  rintro ⟨h4, h5, h6⟩
  obtain ⟨k, hk, hlt⟩ := (ty45 (P := P) (by omega) r c).1 (Or.inl h4)
  have hk0 : k = 0 := by rw [ty_v hk] at h4; split_ifs at h4 <;> omega
  subst hk0
  have h1 := voff_succ hk hlt
  have h2 := voff_succ h1 (by omega)
  rw [← e] at h2
  rw [ty_v h2] at h6
  split_ifs at h6 <;> omega

/-- In a maximal packing with `m ≥ 5`, every step of every strip obeys the rules. -/
theorem stepAt_ok (hP : P.IsMaximal) (hm : 5 ≤ m) (r c : ℤ) : (stepAt P r c).ok (m - 1) :=
  ⟨rowAt_ok hP hm r c, rowAt_ok hP hm (r + 1) c, rowAt_ok hP hm (r + 2) c, col_ty hm r (c - 1), col_ty hm r c,
    col_ty hm r (c + 1)⟩

end Clocks

end Bars037B
