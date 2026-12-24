/-
Maximal packings of the square grid by horizontal bars of a cells and vertical bars of b cells.
Theorems 1 and 2 of AMR-2026-050 (`../paper.md`, the report in the parent folder; Sections 2 and 3): the packings S and V, and
`d(2,b) = b/(2b-1)`, `d(a,2) = a/(2a-1)`.

Correspondence with Section 1 of the report:

* cells of `ℤ²`, row `r` counted downwards, column `c`  : `Cell := ℤ × ℤ`, `z = (r, c)`.
* horizontal bar: `a` consecutive cells of a row         : `hbar a p` (first cell `p`).
* vertical bar: `b` consecutive cells of a column        : `vbar b p` (top cell `p`).
* packing: a set of pairwise disjoint bars               : `Packing a b` (sets `H`, `V` of
  first/top cells, with the three disjointness conditions).
* maximal: no horizontal and no vertical bar can be added : `Packing.IsMaximal`, i.e. every
  possible bar contains a covered cell (a bar can be added iff none of its cells is covered).
* square of `N × N` cells                                : `square r0 c0 N`.
* number `X` of covered cells in the square              : `#((square r0 c0 N).filter P.covered)`.

The density `d(a,b)` itself (a lower density) is not defined here. Theorem 2 is stated in the
form used in its proof: bounds for the number of covered cells in every square.

* `lower_bound` : every maximal packing for `(2,b)`, every square: `(2b-1) X ≥ b (N² - 3N)`
  (the last display of Section 3).
* `upper_bound` : the packing V of Section 2 is a maximal packing for `(a,b)`, `a, b ≥ 2`, and
  every square has `(2b-1) X ≤ b N² + b (2b-1) N`.
* `d_two`, `d_two'` : both together, for `(2,b)` and, by transposition, for `(a,2)`
  (Theorem 2).
* `upper_bound_S` : the packing S of Section 2 (residue `c + a r` modulo `ab + 1`) is a maximal
  packing, and every square has `(ab+1) X ≤ (a+b) N² + (a+b)(ab+1) N`.
* `theorem1` : the packings S, V and the transpose of V for `(b,a)` (Theorem 1).

The proof of `lower_bound` follows Section 3 (each empty cell is mapped to its right
neighbour), with the count organized row by row (horizontal bars, last column) and column by
column (vertical bars; at most two bars of a column are cut by the square).
-/
import Mathlib

open Finset

set_option linter.unusedSectionVars false

namespace BarPackings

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

/-- The cell lies in a vertical bar. -/
def isV (z : Cell) : Prop := ∃ t, (t, z.2) ∈ P.V ∧ t ≤ z.1 ∧ z.1 < t + b

end Packing

/-- The square of `N × N` cells with the upper left corner `(r0, c0)`. -/
noncomputable def square (r0 c0 : ℤ) (N : ℕ) : Finset Cell := Ico r0 (r0 + N) ×ˢ Ico c0 (c0 + N)

open Classical

/-- Indicator of a proposition, as an integer. -/
noncomputable def ind (p : Prop) : ℤ := if p then 1 else 0

lemma ind_nonneg (p : Prop) : 0 ≤ ind p := by unfold ind; split_ifs <;> norm_num

lemma ind_le_one (p : Prop) : ind p ≤ 1 := by unfold ind; split_ifs <;> norm_num

lemma ind_pos {p : Prop} (h : p) : ind p = 1 := by unfold ind; rw [if_pos h]

lemma ind_neg {p : Prop} (h : ¬p) : ind p = 0 := by unfold ind; rw [if_neg h]

lemma mem_vbar' {b : ℕ} {r c t c' : ℤ} :
    (r, c) ∈ vbar b (t, c') ↔ c = c' ∧ t ≤ r ∧ r < t + b := Iff.rfl

lemma mem_hbar' {a : ℕ} {r c t c' : ℤ} :
    (r, c) ∈ hbar a (t, c') ↔ r = t ∧ c' ≤ c ∧ c < c' + a := Iff.rfl

lemma sum_ind_le_one {α : Type*} (s : Finset α) (p : α → Prop)
    (h : ∀ x ∈ s, ∀ y ∈ s, p x → p y → x = y) : ∑ x ∈ s, ind (p x) ≤ 1 := by
  by_cases hex : ∃ x ∈ s, p x
  · obtain ⟨x, hx, hpx⟩ := hex
    rw [sum_eq_single_of_mem x hx (fun y hy hne => ind_neg (fun hpy => hne (h y hy x hx hpy hpx)))]
    exact ind_le_one _
  · push_neg at hex
    rw [sum_eq_zero (fun x hx => ind_neg (hex x hx))]
    norm_num

variable {a b : ℕ}

lemma vsep (P : Packing a b) (hb : 1 ≤ b) {t t' c : ℤ} (ht : (t, c) ∈ P.V)
    (ht' : (t', c) ∈ P.V) (h1 : t ≤ t') (h2 : t' < t + b) : t = t' := by
  by_contra hne
  have hd := P.vv _ ht _ ht' (fun h => hne (Prod.mk.inj h).1)
  have m1 : (t', c) ∈ vbar b (t, c) := mem_vbar'.mpr ⟨rfl, h1, h2⟩
  have m2 : (t', c) ∈ vbar b (t', c) := mem_vbar'.mpr ⟨rfl, le_rfl, by omega⟩
  exact Set.disjoint_left.mp hd m1 m2

/-- In one column, the number of cells of vertical bars whose left neighbour is empty is at
most `(b-1)/b` of the number of cells of vertical bars, plus 2 (for the two bars cut by the
upper and the lower border). -/
lemma column_bound (P : Packing a b) (hb : 2 ≤ b) (hP : P.IsMaximal) (r0 c : ℤ) (N : ℕ) :
    (b : ℤ) * ∑ r ∈ Ico r0 (r0 + N), ind (P.isV (r, c) ∧ ¬P.covered (r, c - 1))
      ≤ (b - 1) * ∑ r ∈ Ico r0 (r0 + N), ind (P.isV (r, c)) + 2 * b := by
  have hb2 : (2 : ℤ) ≤ b := by exact_mod_cast hb
  set w : ℤ → ℤ := fun r => (b : ℤ) * ind (P.isV (r, c) ∧ ¬P.covered (r, c - 1))
    - (b - 1) * ind (P.isV (r, c)) with hw
  have hw1 : ∀ r, w r ≤ 1 := by
    intro r
    simp only [hw, ind]
    split_ifs with h1 h2 <;> first | linarith | (exfalso; tauto)
  suffices hs : ∑ r ∈ Ico r0 (r0 + N), w r ≤ 2 * b by
    simp only [hw, sum_sub_distrib, ← mul_sum] at hs; linarith
  have h1 : ∑ r ∈ Ico r0 (r0 + N), w r
      = ∑ r ∈ (Ico r0 (r0 + (N : ℤ))).filter (fun r => P.isV (r, c)), w r := by
    rw [sum_filter_of_ne]
    intro r _ hr
    by_contra hv
    apply hr
    simp only [hw, ind_neg hv,
      ind_neg (fun h : P.isV (r, c) ∧ ¬P.covered (r, c - 1) => hv h.1)]
    ring
  have h2 : (Ico r0 (r0 + (N : ℤ))).filter (fun r => P.isV (r, c))
      = ((Ico (r0 - b + 1) (r0 + N)).filter (fun t => (t, c) ∈ P.V)).biUnion
          (fun t => (Ico r0 (r0 + (N : ℤ))).filter (fun r => t ≤ r ∧ r < t + b)) := by
    ext r
    simp only [mem_filter, mem_biUnion, mem_Ico]
    constructor
    · rintro ⟨hr, t, ht, h3, h4⟩
      exact ⟨t, ⟨⟨by omega, by omega⟩, ht⟩, hr, h3, h4⟩
    · rintro ⟨t, ⟨_, ht⟩, hr, h3, h4⟩
      exact ⟨hr, t, ht, h3, h4⟩
  have hdisj : (((Ico (r0 - b + 1) (r0 + N)).filter (fun t => (t, c) ∈ P.V) : Finset ℤ) :
      Set ℤ).PairwiseDisjoint
        (fun t => (Ico r0 (r0 + (N : ℤ))).filter (fun r => t ≤ r ∧ r < t + b)) := by
    intro t ht t' ht' hne
    simp only [coe_filter, Set.mem_setOf_eq] at ht ht'
    refine disjoint_left.mpr fun r hr hr' => ?_
    simp only [mem_filter] at hr hr'
    rcases le_total t t' with h | h
    · exact hne (vsep P (by omega) ht.2 ht'.2 h (by omega))
    · exact hne (vsep P (by omega) ht'.2 ht.2 h (by omega)).symm
  rw [h1, h2, sum_biUnion hdisj]
  have hper : ∀ t ∈ (Ico (r0 - b + 1) (r0 + N)).filter (fun t => (t, c) ∈ P.V),
      ∑ r ∈ (Ico r0 (r0 + (N : ℤ))).filter (fun r => t ≤ r ∧ r < t + b), w r
        ≤ b * ind (¬(r0 ≤ t ∧ t + b ≤ r0 + N)) := by
    intro t ht
    have htV : (t, c) ∈ P.V := (mem_filter.mp ht).2
    by_cases hin : r0 ≤ t ∧ t + b ≤ r0 + N
    · rw [ind_neg (not_not.mpr hin), mul_zero]
      have hB : (Ico r0 (r0 + (N : ℤ))).filter (fun r => t ≤ r ∧ r < t + b) = Ico t (t + b) := by
        ext r; simp only [mem_filter, mem_Ico]; omega
      obtain ⟨z, hz, hzc⟩ := hP.2 (t, c - 1)
      simp only [vbar, Set.mem_setOf_eq] at hz
      obtain ⟨hz1, hz2, hz3⟩ := hz
      have hpt : ∀ r ∈ Ico t (t + b), w r ≤ 1 - b * ind (r = z.1) := by
        intro r hr
        have hv : P.isV (r, c) := ⟨t, htV, (mem_Ico.mp hr).1, (mem_Ico.mp hr).2⟩
        by_cases hrz : r = z.1
        · have hcov : P.covered (r, c - 1) := by
            have : (r, c - 1) = z := Prod.ext hrz hz1.symm
            rw [this]; exact hzc
          simp only [hw, ind_pos hv, ind_pos hrz,
            ind_neg (fun h : P.isV (r, c) ∧ ¬P.covered (r, c - 1) => h.2 hcov)]
          linarith
        · rw [ind_neg hrz]; linarith [hw1 r]
      have hc : ((Ico t (t + (b : ℤ))).card : ℤ) = b := by
        rw [Int.card_Ico]; simp
      calc ∑ r ∈ (Ico r0 (r0 + (N : ℤ))).filter (fun r => t ≤ r ∧ r < t + b), w r
          = ∑ r ∈ Ico t (t + (b : ℤ)), w r := by rw [hB]
        _ ≤ ∑ r ∈ Ico t (t + (b : ℤ)), (1 - b * ind (r = z.1)) := sum_le_sum hpt
        _ = 0 := by
          rw [sum_sub_distrib, ← mul_sum, sum_eq_single_of_mem z.1 (mem_Ico.mpr ⟨hz2, hz3⟩)
            (fun r _ hne => ind_neg hne), ind_pos rfl, sum_const, nsmul_eq_mul, mul_one, hc]
          ring
    · rw [ind_pos hin, mul_one]
      calc ∑ r ∈ (Ico r0 (r0 + (N : ℤ))).filter (fun r => t ≤ r ∧ r < t + b), w r
          ≤ ∑ r ∈ (Ico r0 (r0 + (N : ℤ))).filter (fun r => t ≤ r ∧ r < t + b), (1 : ℤ) :=
            sum_le_sum fun r _ => hw1 r
        _ = (((Ico r0 (r0 + (N : ℤ))).filter (fun r => t ≤ r ∧ r < t + b)).card : ℤ) := by
            simp
        _ ≤ ((Ico t (t + (b : ℤ))).card : ℤ) := by
            exact_mod_cast card_le_card fun r hr => by
              simp only [mem_filter, mem_Ico] at hr ⊢; omega
        _ = b := by rw [Int.card_Ico]; simp
  calc _ ≤ ∑ t ∈ (Ico (r0 - b + 1) (r0 + N)).filter (fun t => (t, c) ∈ P.V),
          (b : ℤ) * ind (¬(r0 ≤ t ∧ t + b ≤ r0 + N)) := sum_le_sum hper
    _ ≤ ∑ t ∈ (Ico (r0 - b + 1) (r0 + N)).filter (fun t => (t, c) ∈ P.V),
          (b : ℤ) * (ind (t < r0) + ind (r0 + N < t + b)) := by
        refine sum_le_sum fun t _ => mul_le_mul_of_nonneg_left ?_ (by linarith)
        by_cases h1 : t < r0
        · rw [ind_pos h1]; linarith [ind_le_one (¬(r0 ≤ t ∧ t + b ≤ r0 + N)),
            ind_nonneg (r0 + N < t + b)]
        by_cases h2 : r0 + N < t + b
        · rw [ind_pos h2]; linarith [ind_le_one (¬(r0 ≤ t ∧ t + b ≤ r0 + N)),
            ind_nonneg (t < r0)]
        rw [ind_neg (fun h => h ⟨by omega, by omega⟩)]
        linarith [ind_nonneg (t < r0), ind_nonneg (r0 + N < t + b)]
    _ ≤ b * (1 + 1) := by
        rw [← mul_sum, sum_add_distrib]
        apply mul_le_mul_of_nonneg_left _ (by linarith)
        apply add_le_add
        · refine sum_ind_le_one _ _ fun t ht t' ht' h h' => ?_
          simp only [mem_filter, mem_Ico] at ht ht'
          rcases le_total t t' with h | h
          · exact vsep P (by omega) ht.2 ht'.2 h (by omega)
          · exact (vsep P (by omega) ht'.2 ht.2 h (by omega)).symm
        · refine sum_ind_le_one _ _ fun t ht t' ht' h h' => ?_
          simp only [mem_filter, mem_Ico] at ht ht'
          rcases le_total t t' with h | h
          · exact vsep P (by omega) ht.2 ht'.2 h (by omega)
          · exact (vsep P (by omega) ht'.2 ht.2 h (by omega)).symm
    _ = 2 * b := by ring

section Transpose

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

lemma transpose_count (P : Packing a b) (r0 c0 : ℤ) (N : ℕ) :
    #((square r0 c0 N).filter P.transpose.covered) = #((square c0 r0 N).filter P.covered) := by
  refine card_nbij' Prod.swap Prod.swap ?_ ?_ (fun z _ => Prod.swap_swap z)
    (fun z _ => Prod.swap_swap z)
  · intro z hz
    simp only [coe_filter, square, mem_product, Set.mem_setOf_eq] at hz ⊢
    exact ⟨⟨hz.1.2, hz.1.1⟩, (transpose_covered P z).mp hz.2⟩
  · intro z hz
    simp only [coe_filter, square, mem_product, Set.mem_setOf_eq] at hz ⊢
    exact ⟨⟨hz.1.2, hz.1.1⟩, (transpose_covered P z.swap).mpr (by simpa using hz.2)⟩

end Transpose

section Two

variable (P : Packing 2 b)

lemma mem_hbar2 {p z : Cell} : z ∈ hbar 2 p ↔ z = p ∨ z = (p.1, p.2 + 1) := by
  obtain ⟨p1, p2⟩ := p
  obtain ⟨z1, z2⟩ := z
  simp only [hbar, Set.mem_setOf_eq, Prod.mk.injEq]
  push_cast
  constructor <;> intro h <;> omega

lemma covered_iff2 (r c : ℤ) :
    P.covered (r, c) ↔ (r, c) ∈ P.H ∨ (r, c - 1) ∈ P.H ∨ P.isV (r, c) := by
  unfold Packing.covered
  constructor
  · rintro (⟨p, hp, hz⟩ | ⟨p, hp, hz⟩)
    · rcases mem_hbar2.mp hz with h | h
      · exact Or.inl (h ▸ hp)
      · right; left
        have : (r, c - 1) = p := by
          obtain ⟨p1, p2⟩ := p
          simp only [Prod.mk.injEq] at h ⊢; omega
        rw [this]; exact hp
    · simp only [vbar, Set.mem_setOf_eq] at hz
      obtain ⟨h1, h2, h3⟩ := hz
      right; right
      refine ⟨p.1, ?_, h2, h3⟩
      have : (p.1, c) = p := Prod.ext rfl h1
      rw [this]; exact hp
  · rintro (h | h | ⟨t, ht, h2, h3⟩)
    · exact Or.inl ⟨_, h, mem_hbar2.mpr (Or.inl rfl)⟩
    · exact Or.inl ⟨_, h, mem_hbar2.mpr (Or.inr (by simp))⟩
    · exact Or.inr ⟨_, ht, mem_vbar'.mpr ⟨rfl, h2, h3⟩⟩

lemma excl (r c : ℤ) :
    ind ((r, c) ∈ P.H) + ind ((r, c - 1) ∈ P.H) + ind (P.isV (r, c))
      ≤ ind (P.covered (r, c)) := by
  have hc := covered_iff2 P r c
  have e1 : ¬((r, c) ∈ P.H ∧ (r, c - 1) ∈ P.H) := by
    rintro ⟨h1, h2⟩
    have hne : (r, c) ≠ (r, c - 1) := by
      intro h; simp only [Prod.mk.injEq] at h; omega
    exact Set.disjoint_left.mp (P.hh _ h1 _ h2 hne) (mem_hbar2.mpr (Or.inl rfl))
      (show (r, c) ∈ hbar 2 (r, c - 1) from mem_hbar2.mpr (Or.inr (by simp)))
  have e2 : ¬((r, c) ∈ P.H ∧ P.isV (r, c)) := by
    rintro ⟨h1, t, ht, h2, h3⟩
    dsimp only at ht h2 h3
    exact Set.disjoint_left.mp (P.hv _ h1 _ ht) (mem_hbar2.mpr (Or.inl rfl))
      (show (r, c) ∈ vbar b (t, c) from mem_vbar'.mpr ⟨rfl, h2, h3⟩)
  have e3 : ¬((r, c - 1) ∈ P.H ∧ P.isV (r, c)) := by
    rintro ⟨h1, t, ht, h2, h3⟩
    dsimp only at ht h2 h3
    exact Set.disjoint_left.mp (P.hv _ h1 _ ht)
      (show (r, c) ∈ hbar 2 (r, c - 1) from mem_hbar2.mpr (Or.inr (by simp)))
      (show (r, c) ∈ vbar b (t, c) from mem_vbar'.mpr ⟨rfl, h2, h3⟩)
  unfold ind
  split_ifs <;> first | (exfalso; tauto) | norm_num

lemma empty_next (hP : P.IsMaximal) {r c : ℤ} (h : ¬P.covered (r, c)) :
    (r, c + 1) ∈ P.H ∨ P.isV (r, c + 1) := by
  obtain ⟨z, hz, hcov⟩ := hP.1 (r, c)
  rcases mem_hbar2.mp hz with rfl | rfl
  · exact absurd hcov h
  · rcases (covered_iff2 P _ _).mp hcov with h1 | h1 | h1
    · exact Or.inl h1
    · exact absurd ((covered_iff2 P _ _).mpr (Or.inl (by simpa using h1))) h
    · exact Or.inr h1

lemma sum_split (f : ℤ → ℤ) (c0 : ℤ) (N : ℕ) (hN : 1 ≤ N) :
    ∑ c ∈ Ico c0 (c0 + N), f c
      = ∑ c ∈ Ico c0 (c0 + N - 1), f c + ∑ c ∈ Ico (c0 + N - 1) (c0 + N), f c := by
  rw [← sum_union (Ico_disjoint_Ico_consecutive _ _ _), Ico_union_Ico_eq_Ico (by omega) (by omega)]

lemma sum_shift (f : ℤ → ℤ) (c0 : ℤ) (N : ℕ) :
    ∑ c ∈ Ico c0 (c0 + N - 1), f (c + 1) = ∑ c ∈ Ico (c0 + 1) (c0 + N), f c := by
  rw [sum_Ico_add' f c0 (c0 + N - 1) 1, sub_add_cancel]

lemma sum_sub_le (f : ℤ → ℤ) (c0 : ℤ) (N : ℕ) (hf : ∀ c, 0 ≤ f c) :
    ∑ c ∈ Ico (c0 + 1) (c0 + N), f c ≤ ∑ c ∈ Ico c0 (c0 + N), f c :=
  sum_le_sum_of_subset_of_nonneg (Ico_subset_Ico (by omega) le_rfl) fun c _ _ => hf c

lemma row_bounds (hP : P.IsMaximal) (r c0 : ℤ) (N : ℕ) (hN : 1 ≤ N) :
    (∑ c ∈ Ico c0 (c0 + N), ind (¬P.covered (r, c))
      ≤ ∑ c ∈ Ico (c0 + N - 1) (c0 + N), ind (¬P.covered (r, c))
        + ∑ c ∈ Ico c0 (c0 + N), ind ((r, c) ∈ P.H)
        + ∑ c ∈ Ico (c0 + 1) (c0 + N), ind (P.isV (r, c) ∧ ¬P.covered (r, c - 1))) ∧
    (∑ c ∈ Ico c0 (c0 + N), ind ((r, c) ∈ P.H)
      ≤ ∑ c ∈ Ico c0 (c0 + N), ind ((r, c - 1) ∈ P.H)
        + ∑ c ∈ Ico (c0 + N - 1) (c0 + N), ind ((r, c) ∈ P.H)) ∧
    (∑ c ∈ Ico (c0 + N - 1) (c0 + N), ind (¬P.covered (r, c))
      + ∑ c ∈ Ico (c0 + N - 1) (c0 + N), ind ((r, c) ∈ P.H) ≤ 1) := by
  refine ⟨?_, ?_, ?_⟩
  · rw [sum_split (fun c => ind (¬P.covered (r, c))) c0 N hN]
    have hpt : ∀ c, ind (¬P.covered (r, c))
        ≤ (fun c => ind ((r, c) ∈ P.H) + ind (P.isV (r, c) ∧ ¬P.covered (r, c - 1))) (c + 1) := by
      intro c
      by_cases h : P.covered (r, c)
      · rw [ind_neg (not_not.mpr h)]
        exact add_nonneg (ind_nonneg _) (ind_nonneg _)
      · rw [ind_pos h]
        rcases empty_next P hP h with h1 | h1
        · simp only; rw [ind_pos h1]; linarith [ind_nonneg (P.isV (r, c + 1) ∧ ¬P.covered (r, c + 1 - 1))]
        · simp only
          rw [ind_pos (p := P.isV (r, c + 1) ∧ ¬P.covered (r, c + 1 - 1)) ⟨h1, by simpa using h⟩]; linarith [ind_nonneg ((r, c + 1) ∈ P.H)]
    have h1 := sum_le_sum (s := Ico c0 (c0 + N - 1)) fun c _ => hpt c
    rw [sum_shift (fun c => ind ((r, c) ∈ P.H) + ind (P.isV (r, c) ∧ ¬P.covered (r, c - 1)))
      c0 N, sum_add_distrib] at h1
    have h2 := sum_sub_le (fun c => ind ((r, c) ∈ P.H)) c0 N fun c => ind_nonneg _
    linarith
  · rw [sum_split (fun c => ind ((r, c) ∈ P.H)) c0 N hN]
    have h1 : ∑ c ∈ Ico c0 (c0 + N - 1), ind ((r, c) ∈ P.H)
        = ∑ c ∈ Ico c0 (c0 + N - 1), (fun c => ind ((r, c - 1) ∈ P.H)) (c + 1) := by
      refine sum_congr rfl fun c _ => ?_
      simp
    rw [h1, sum_shift (fun c => ind ((r, c - 1) ∈ P.H)) c0 N]
    have h2 := sum_sub_le (fun c => ind ((r, c - 1) ∈ P.H)) c0 N fun c => ind_nonneg _
    linarith
  · rw [← sum_add_distrib]
    have hpt : ∀ c, ind (¬P.covered (r, c)) + ind ((r, c) ∈ P.H) ≤ 1 := by
      intro c
      by_cases h : (r, c) ∈ P.H
      · rw [ind_pos h, ind_neg (not_not.mpr ((covered_iff2 P r c).mpr (Or.inl h)))]; norm_num
      · rw [ind_neg h]; linarith [ind_le_one (¬P.covered (r, c))]
    calc _ ≤ ∑ c ∈ Ico (c0 + N - 1) (c0 + (N : ℤ)), (1 : ℤ) := sum_le_sum fun c _ => hpt c
      _ = 1 := by simp [Int.card_Ico]

/-- **Theorem 2 of AMR-2026-050, lower bound (Section 3).** In a maximal packing with
horizontal bars of 2 cells and vertical bars of `b ≥ 2` cells, every square of `N × N` cells
contains `X` covered cells with `(2b - 1) X ≥ b (N² - 3N)`. -/
theorem lower_bound (hb : 2 ≤ b) (P : Packing 2 b) (hP : P.IsMaximal) (r0 c0 : ℤ) (N : ℕ) :
    (b : ℤ) * ((N : ℤ) ^ 2 - 3 * N) ≤ (2 * b - 1) * #((square r0 c0 N).filter P.covered) := by
  have hb2 : (2 : ℤ) ≤ b := by exact_mod_cast hb
  rcases Nat.eq_zero_or_pos N with rfl | hN
  · have h0 : (0 : ℤ) ≤ (2 * b - 1) * #((square r0 c0 0).filter P.covered) :=
      mul_nonneg (by linarith) (by positivity)
    simpa using h0
  have hX : (#((square r0 c0 N).filter P.covered) : ℤ)
      = ∑ r ∈ Ico r0 (r0 + N), ∑ c ∈ Ico c0 (c0 + N), ind (P.covered (r, c)) := by
    simp only [square, ind]
    rw [natCast_card_filter, sum_product]
  rw [hX]
  have hrow := fun r => row_bounds P hP r c0 N hN
  have hE := sum_le_sum (s := Ico r0 (r0 + (N : ℤ))) fun r _ => (hrow r).1
  have hL := sum_le_sum (s := Ico r0 (r0 + (N : ℤ))) fun r _ => (hrow r).2.1
  have he := sum_le_sum (s := Ico r0 (r0 + (N : ℤ))) fun r _ => (hrow r).2.2
  simp only [sum_add_distrib] at hE hL he
  have hcardR : ∑ _r ∈ Ico r0 (r0 + (N : ℤ)), (1 : ℤ) = N := by simp [Int.card_Ico]
  rw [hcardR] at he
  have hVR : (b : ℤ) * ∑ r ∈ Ico r0 (r0 + (N : ℤ)), ∑ c ∈ Ico (c0 + 1) (c0 + N),
        ind (P.isV (r, c) ∧ ¬P.covered (r, c - 1))
      ≤ (b - 1) * ∑ r ∈ Ico r0 (r0 + (N : ℤ)), ∑ c ∈ Ico c0 (c0 + N), ind (P.isV (r, c))
        + 2 * b * N := by
    rw [sum_comm, mul_sum, sum_comm (s := Ico r0 (r0 + (N : ℤ))), mul_sum]
    calc _ ≤ ∑ c ∈ Ico (c0 + 1) (c0 + (N : ℤ)),
          ((b - 1) * ∑ r ∈ Ico r0 (r0 + (N : ℤ)), ind (P.isV (r, c)) + 2 * b) :=
          sum_le_sum fun c _ => column_bound P hb hP r0 c N
      _ ≤ ∑ c ∈ Ico c0 (c0 + (N : ℤ)),
          ((b - 1) * ∑ r ∈ Ico r0 (r0 + (N : ℤ)), ind (P.isV (r, c)) + 2 * b) :=
          sum_sub_le _ c0 N fun c => add_nonneg
            (mul_nonneg (by linarith) (sum_nonneg fun r _ => ind_nonneg _)) (by linarith)
      _ = _ := by
          rw [sum_add_distrib, ← mul_sum, sum_const]
          simp [Int.card_Ico]
          ring
  have hXs : ∑ r ∈ Ico r0 (r0 + (N : ℤ)), ∑ c ∈ Ico c0 (c0 + N), ind ((r, c) ∈ P.H)
      + ∑ r ∈ Ico r0 (r0 + (N : ℤ)), ∑ c ∈ Ico c0 (c0 + N), ind ((r, c - 1) ∈ P.H)
      + ∑ r ∈ Ico r0 (r0 + (N : ℤ)), ∑ c ∈ Ico c0 (c0 + N), ind (P.isV (r, c))
      ≤ ∑ r ∈ Ico r0 (r0 + (N : ℤ)), ∑ c ∈ Ico c0 (c0 + N), ind (P.covered (r, c)) := by
    simp only [← sum_add_distrib]
    exact sum_le_sum fun r _ => sum_le_sum fun c _ => excl P r c
  have hEX : ∑ r ∈ Ico r0 (r0 + (N : ℤ)), ∑ c ∈ Ico c0 (c0 + N), ind (¬P.covered (r, c))
      + ∑ r ∈ Ico r0 (r0 + (N : ℤ)), ∑ c ∈ Ico c0 (c0 + N), ind (P.covered (r, c))
      = (N : ℤ) ^ 2 := by
    simp only [← sum_add_distrib]
    have : ∀ r c, ind (¬P.covered (r, c)) + ind (P.covered (r, c)) = 1 := by
      intro r c
      by_cases h : P.covered (r, c)
      · rw [ind_pos h, ind_neg (not_not.mpr h)]; norm_num
      · rw [ind_pos h, ind_neg h]; norm_num
    simp only [this]
    simp [Int.card_Ico]
    ring
  have hR0 : 0 ≤ ∑ r ∈ Ico r0 (r0 + (N : ℤ)), ∑ c ∈ Ico c0 (c0 + N), ind ((r, c - 1) ∈ P.H) :=
    sum_nonneg fun r _ => sum_nonneg fun c _ => ind_nonneg _
  have hl0 : 0 ≤ ∑ r ∈ Ico r0 (r0 + (N : ℤ)), ∑ c ∈ Ico (c0 + N - 1) (c0 + N),
      ind ((r, c) ∈ P.H) :=
    sum_nonneg fun r _ => sum_nonneg fun c _ => ind_nonneg _
  have hb0 : (0 : ℤ) ≤ b := by linarith
  have hb1 : (0 : ℤ) ≤ b - 1 := by linarith
  have hb2' : (0 : ℤ) ≤ b - 2 := by linarith
  nlinarith [mul_le_mul_of_nonneg_left hE hb0, mul_le_mul_of_nonneg_left he hb0,
    mul_le_mul_of_nonneg_left hXs hb1, mul_nonneg hb2' hR0, mul_nonneg hb1 hl0,
    congrArg (fun x => (b : ℤ) * x) hEX]

end Two

section Upper

/-- Shift of the column `c` in the packing V: rows `0, …, b-1` modulo `2b-1` are covered in even
columns and rows `b-1, …, 2b-2` in odd columns. -/
def sh (b : ℕ) (c : ℤ) : ℤ := if c % 2 = 0 then 0 else (b : ℤ) - 1

lemma sum_ind {α : Type*} (s : Finset α) (p : α → Prop) [DecidablePred p] :
    ∑ x ∈ s, ind (p x) = (#(s.filter p) : ℤ) := by
  rw [natCast_card_filter]
  refine sum_congr rfl fun x _ => ?_
  unfold ind
  by_cases h : p x <;> simp [h]

/-- The packing V of Section 2: vertical bars only. -/
def packV (a b : ℕ) (hb : 2 ≤ b) : Packing a b where
  H := ∅
  V := {z | (z.1 - sh b z.2) % (2 * b - 1 : ℤ) = 0}
  hh := by simp
  vv := by
    intro p hp q hq hne
    refine Set.disjoint_left.mpr fun z hzp hzq => hne ?_
    simp only [vbar, Set.mem_setOf_eq] at hzp hzq hp hq
    have h1 := Int.dvd_of_emod_eq_zero hp
    have h2 := Int.dvd_of_emod_eq_zero hq
    rw [← hzp.1, hzq.1] at h1
    have h3 := dvd_sub h1 h2
    have h4 : p.1 - sh b q.2 - (q.1 - sh b q.2) = 0 :=
      Int.eq_zero_of_abs_lt_dvd h3 (abs_lt.mpr ⟨by omega, by omega⟩)
    exact Prod.ext (by omega) (hzp.1.symm.trans hzq.1)
  hv := by simp

lemma packV_covered (a b : ℕ) (hb : 2 ≤ b) (r c : ℤ) :
    (packV a b hb).covered (r, c) ↔ (r - sh b c) % (2 * b - 1 : ℤ) < b := by
  have hm : (0 : ℤ) < 2 * b - 1 := by omega
  constructor
  · rintro (⟨p, hp, _⟩ | ⟨p, hp, hz⟩)
    · exact absurd hp (Set.notMem_empty p)
    · simp only [packV, vbar, Set.mem_setOf_eq] at hp hz
      obtain ⟨h1, h2, h3⟩ := hz
      obtain ⟨q, hq⟩ := Int.dvd_of_emod_eq_zero hp
      have : r - sh b c = (r - p.1) + (2 * b - 1) * q := by rw [h1]; linarith
      rw [this, Int.add_mul_emod_self_left, Int.emod_eq_of_lt (by omega) (by omega)]
      omega
  · intro h
    right
    refine ⟨(r - (r - sh b c) % (2 * b - 1), c), ?_, ?_⟩
    · simp only [packV, Set.mem_setOf_eq]
      have := Int.mul_ediv_add_emod (r - sh b c) (2 * b - 1)
      have e : r - (r - sh b c) % (2 * b - 1) - sh b c = (2 * b - 1) * ((r - sh b c) / (2 * b - 1)) := by
        linarith
      rw [e, Int.mul_emod_right]
    · have h0 := Int.emod_nonneg (r - sh b c) (ne_of_gt hm)
      exact mem_vbar'.mpr ⟨rfl, by omega, by omega⟩

/-- `b` consecutive cells of a column always contain a covered cell. -/
lemma window (b : ℕ) (hb : 2 ≤ b) (s t : ℤ) :
    ∃ r, t ≤ r ∧ r < t + b ∧ (r - s) % (2 * b - 1 : ℤ) < b := by
  have hm : (0 : ℤ) < 2 * b - 1 := by omega
  have h0 := Int.emod_nonneg (t - s) (ne_of_gt hm)
  have h1 := Int.emod_lt_of_pos (t - s) hm
  by_cases hk : (t - s) % (2 * b - 1 : ℤ) < b
  · exact ⟨t, le_rfl, by omega, hk⟩
  · refine ⟨t + (2 * b - 1) - (t - s) % (2 * b - 1), by omega, by omega, ?_⟩
    have := Int.mul_ediv_add_emod (t - s) (2 * b - 1)
    have e : t + (2 * b - 1) - (t - s) % (2 * b - 1) - s
        = (2 * b - 1) * ((t - s) / (2 * b - 1) + 1) := by linarith
    rw [e, Int.mul_emod_right]
    omega

lemma packV_maximal (a b : ℕ) (ha : 2 ≤ a) (hb : 2 ≤ b) : (packV a b hb).IsMaximal := by
  have hm : (0 : ℤ) < 2 * b - 1 := by omega
  constructor
  · intro p
    obtain ⟨r, c⟩ := p
    have m0 : (r, c) ∈ hbar a (r, c) := mem_hbar'.mpr ⟨rfl, le_rfl, by omega⟩
    have m1 : (r, c + 1) ∈ hbar a (r, c) := mem_hbar'.mpr ⟨rfl, by omega, by omega⟩
    have hx0 := Int.emod_nonneg r (ne_of_gt hm)
    have hx1 := Int.emod_lt_of_pos r hm
    -- the cell in the even column is covered if `r % (2b-1) < b`, else the one in the odd column
    have heven : ∀ c', c' % 2 = 0 → r % (2 * b - 1 : ℤ) < b → (packV a b hb).covered (r, c') := by
      intro c' hc' hr
      rw [packV_covered, sh, if_pos hc', sub_zero]; exact hr
    have hodd : ∀ c', c' % 2 = 1 → ¬ r % (2 * b - 1 : ℤ) < b → (packV a b hb).covered (r, c') := by
      intro c' hc' hr
      rw [packV_covered, sh, if_neg (by omega)]
      have := Int.mul_ediv_add_emod r (2 * b - 1)
      have e : r - ((b : ℤ) - 1) = (r % (2 * b - 1) - (b - 1)) + (2 * b - 1) * (r / (2 * b - 1)) := by
        linarith
      rw [e, Int.add_mul_emod_self_left, Int.emod_eq_of_lt (by omega) (by omega)]
      omega
    rcases Int.emod_two_eq_zero_or_one c with hc | hc <;>
      by_cases hr : r % (2 * b - 1 : ℤ) < b
    · exact ⟨_, m0, heven c hc hr⟩
    · exact ⟨_, m1, hodd (c + 1) (by omega) hr⟩
    · exact ⟨_, m1, heven (c + 1) (by omega) hr⟩
    · exact ⟨_, m0, hodd c hc hr⟩
  · intro p
    obtain ⟨t, c⟩ := p
    obtain ⟨r, h1, h2, h3⟩ := window b hb (sh b c) t
    exact ⟨(r, c), mem_vbar'.mpr ⟨rfl, h1, h2⟩, (packV_covered a b hb r c).mpr h3⟩

/-- In a column, `N` consecutive cells contain at most `b (N/(2b-1) + 1)` covered cells. -/
lemma column_count (b : ℕ) (hb : 2 ≤ b) (s : ℤ) (N : ℕ) : ∀ r0 : ℤ,
    (2 * b - 1 : ℤ) * ∑ r ∈ Ico r0 (r0 + N), ind ((r - s) % (2 * b - 1 : ℤ) < b)
      ≤ b * N + b * (2 * b - 1) := by
  have hm : (0 : ℤ) < 2 * b - 1 := by omega
  -- a window of at most `2b-1` cells contains at most `b` covered cells
  have hwin : ∀ (r0 : ℤ) (L : ℕ), (L : ℤ) ≤ 2 * b - 1 →
      ∑ r ∈ Ico r0 (r0 + L), ind ((r - s) % (2 * b - 1 : ℤ) < b) ≤ b := by
    intro r0 L hL
    rw [sum_ind]
    have : #((Ico r0 (r0 + L)).filter (fun r => (r - s) % (2 * b - 1 : ℤ) < b))
        ≤ #(Ico (0 : ℤ) b) := by
      refine card_le_card_of_injOn (fun r => (r - s) % (2 * b - 1 : ℤ)) ?_ ?_
      · intro r hr
        simp only [coe_filter, Set.mem_setOf_eq] at hr
        simp only [coe_Ico, Set.mem_Ico]
        exact ⟨Int.emod_nonneg _ (ne_of_gt hm), hr.2⟩
      · intro r hr r' hr' he
        simp only [coe_filter, Set.mem_setOf_eq, mem_Ico] at hr hr'
        have h1 := Int.ModEq.dvd (show (r - s) ≡ (r' - s) [ZMOD (2 * b - 1)] from he)
        have h2 : r' - s - (r - s) = 0 :=
          Int.eq_zero_of_abs_lt_dvd h1 (abs_lt.mpr ⟨by omega, by omega⟩)
        omega
    have hc : (#(Ico (0 : ℤ) b) : ℤ) = b := by rw [Int.card_Ico]; simp
    have := (Nat.cast_le (α := ℤ)).mpr this
    omega
  induction N using Nat.strong_induction_on with
  | _ N ih =>
    intro r0
    by_cases hN : (N : ℤ) ≤ 2 * b - 1
    · have := hwin r0 N hN
      nlinarith
    · obtain ⟨M, hM⟩ : ∃ M : ℕ, N = M + (2 * b - 1) := ⟨N - (2 * b - 1), by omega⟩
      have hsplit : Ico r0 (r0 + N) = Ico r0 (r0 + (2 * b - 1 : ℕ)) ∪ Ico (r0 + (2 * b - 1 : ℕ))
          (r0 + (2 * b - 1 : ℕ) + M) := by
        rw [Ico_union_Ico_eq_Ico (by omega) (by omega)]; congr 1; push_cast [hM]; ring
      rw [hsplit, sum_union (Ico_disjoint_Ico_consecutive _ _ _)]
      have h1 := hwin r0 (2 * b - 1) (by push_cast; omega)
      have h2 := ih M (by omega) (r0 + (2 * b - 1 : ℕ))
      have hcast : ((2 * b - 1 : ℕ) : ℤ) = 2 * b - 1 := by push_cast [Nat.cast_sub (by omega : 1 ≤ 2 * b)]; ring
      rw [hM]; push_cast
      rw [hcast] at h1 h2 ⊢
      have := mul_le_mul_of_nonneg_left h1 hm.le
      linarith

/-- **Theorem 2 of AMR-2026-050, upper bound (the packing V of Section 2).** For `a, b ≥ 2`
there is a maximal packing in which every square of `N × N` cells has
`(2b - 1) X ≤ b N² + b (2b - 1) N` covered cells. -/
theorem upper_bound (a b : ℕ) (ha : 2 ≤ a) (hb : 2 ≤ b) :
    ∃ P : Packing a b, P.IsMaximal ∧ ∀ (r0 c0 : ℤ) (N : ℕ),
      (2 * b - 1 : ℤ) * #((square r0 c0 N).filter P.covered)
        ≤ b * (N : ℤ) ^ 2 + b * (2 * b - 1) * N := by
  refine ⟨packV a b hb, packV_maximal a b ha hb, fun r0 c0 N => ?_⟩
  have hX : (#((square r0 c0 N).filter (packV a b hb).covered) : ℤ)
      = ∑ c ∈ Ico c0 (c0 + N), ∑ r ∈ Ico r0 (r0 + N),
          ind ((r - sh b c) % (2 * b - 1 : ℤ) < b) := by
    simp only [square]
    rw [← sum_ind, sum_product, sum_comm]
    refine sum_congr rfl fun c _ => sum_congr rfl fun r _ => ?_
    exact congrArg ind (propext (packV_covered a b hb r c))
  rw [hX, mul_sum]
  calc _ ≤ ∑ c ∈ Ico c0 (c0 + (N : ℤ)), ((b : ℤ) * N + b * (2 * b - 1)) :=
        sum_le_sum fun c _ => column_count b hb (sh b c) N r0
    _ = _ := by rw [sum_const]; simp [Int.card_Ico]; ring

end Upper

/-- **Theorem 2 of AMR-2026-050 for `a = 2`**, in the form of bounds for squares: every maximal
packing has at least `b N²/(2b-1) - O(N)` covered cells in every `N × N` square, and the packing V
has at most `b N²/(2b-1) + O(N)` in every square. So `d(2, b) = b/(2b-1)`. -/
theorem d_two (b : ℕ) (hb : 2 ≤ b) :
    (∀ P : Packing 2 b, P.IsMaximal → ∀ (r0 c0 : ℤ) (N : ℕ),
      (b : ℤ) * ((N : ℤ) ^ 2 - 3 * N) ≤ (2 * b - 1) * #((square r0 c0 N).filter P.covered)) ∧
    (∃ P : Packing 2 b, P.IsMaximal ∧ ∀ (r0 c0 : ℤ) (N : ℕ),
      (2 * b - 1 : ℤ) * #((square r0 c0 N).filter P.covered)
        ≤ b * (N : ℤ) ^ 2 + b * (2 * b - 1) * N) :=
  ⟨fun P hP => lower_bound hb P hP, upper_bound 2 b le_rfl hb⟩

/-- **Theorem 2 of AMR-2026-050 for `b = 2`**, by transposition: `d(a, 2) = a/(2a-1)`. -/
theorem d_two' (a : ℕ) (ha : 2 ≤ a) :
    (∀ P : Packing a 2, P.IsMaximal → ∀ (r0 c0 : ℤ) (N : ℕ),
      (a : ℤ) * ((N : ℤ) ^ 2 - 3 * N) ≤ (2 * a - 1) * #((square r0 c0 N).filter P.covered)) ∧
    (∃ P : Packing a 2, P.IsMaximal ∧ ∀ (r0 c0 : ℤ) (N : ℕ),
      (2 * a - 1 : ℤ) * #((square r0 c0 N).filter P.covered)
        ≤ a * (N : ℤ) ^ 2 + a * (2 * a - 1) * N) := by
  refine ⟨fun P hP r0 c0 N => ?_, ?_⟩
  · have := lower_bound ha P.transpose (transpose_maximal P hP) c0 r0 N
    rwa [transpose_count] at this
  · obtain ⟨Q, hQ, hc⟩ := upper_bound 2 a le_rfl ha
    refine ⟨Q.transpose, transpose_maximal Q hQ, fun r0 c0 N => ?_⟩
    rw [transpose_count]
    exact hc c0 r0 N

section PackingS

/-- The residue `c + a r` of the cell `(r, c)` (to be read modulo `ab + 1`). -/
def res (a : ℕ) (z : Cell) : ℤ := z.2 + a * z.1

/-- The covered residues `0, 1, …, a-1` and `a, 2a, …, ba`. -/
noncomputable def CovF (a b : ℕ) : Finset ℤ := Ico 0 (a : ℤ) ∪ (Icc 1 (b : ℤ)).image (fun k => k * a)

lemma card_CovF (a b : ℕ) : #(CovF a b) ≤ a + b := by
  unfold CovF
  calc _ ≤ #(Ico 0 (a : ℤ)) + #((Icc 1 (b : ℤ)).image (fun k => k * (a : ℤ))) :=
        card_union_le _ _
    _ ≤ #(Ico 0 (a : ℤ)) + #(Icc 1 (b : ℤ)) := Nat.add_le_add_left card_image_le _
    _ = a + b := by simp [Int.card_Ico, Int.card_Icc]

/-- The packing S of Section 2. -/
noncomputable def packS (a b : ℕ) (ha : 2 ≤ a) (hb : 2 ≤ b) : Packing a b where
  H := {p | res a p % (a * b + 1 : ℤ) = 0}
  V := {p | res a p % (a * b + 1 : ℤ) = a}
  hh := by
    intro p hp q hq hne
    refine Set.disjoint_left.mpr fun z h1 h2 => hne ?_
    simp only [hbar, Set.mem_setOf_eq, res] at h1 h2 hp hq
    have hab : (a : ℤ) ≤ a * b := by nlinarith
    have d := dvd_sub (Int.dvd_of_emod_eq_zero hp) (Int.dvd_of_emod_eq_zero hq)
    have e : p.2 + a * p.1 - (q.2 + a * q.1) = p.2 - q.2 := by rw [← h1.1, ← h2.1]; ring
    rw [e] at d
    have := Int.eq_zero_of_abs_lt_dvd d (abs_lt.mpr ⟨by linarith, by linarith⟩)
    exact Prod.ext (h1.1.symm.trans h2.1) (by linarith)
  vv := by
    intro p hp q hq hne
    refine Set.disjoint_left.mpr fun z h1 h2 => hne ?_
    simp only [vbar, Set.mem_setOf_eq, res] at h1 h2 hp hq
    have hab : (b : ℤ) ≤ a * b := by nlinarith
    have d : (a * b + 1 : ℤ) ∣ (q.2 + a * q.1) - (p.2 + a * p.1) :=
      Int.ModEq.dvd (hp.trans hq.symm)
    have e : q.2 + a * q.1 - (p.2 + a * p.1) = a * (q.1 - p.1) := by
      rw [← h1.1, ← h2.1]; ring
    rw [e] at d
    have hcop : IsCoprime (a * b + 1 : ℤ) a := ⟨1, -b, by ring⟩
    have d2 := hcop.dvd_of_dvd_mul_left d
    have := Int.eq_zero_of_abs_lt_dvd d2 (abs_lt.mpr ⟨by linarith, by linarith⟩)
    exact Prod.ext (by linarith) (h1.1.symm.trans h2.1)
  hv := by
    intro p hp q hq
    refine Set.disjoint_left.mpr fun z h1 h2 => ?_
    simp only [hbar, vbar, Set.mem_setOf_eq, res] at h1 h2 hp hq
    have hj0 : 0 ≤ (a : ℤ) * (z.1 - q.1) := mul_nonneg (by positivity) (by linarith)
    have hj1 : (a : ℤ) * (z.1 - q.1) ≤ a * b - a := by nlinarith
    have hq' := Int.mul_ediv_add_emod (q.2 + a * q.1) (a * b + 1)
    rw [hq] at hq'
    have d : (a * b + 1 : ℤ) ∣ (z.2 - p.2) - a - a * (z.1 - q.1) := by
      have d1 := Int.dvd_of_emod_eq_zero hp
      have e1 : (a : ℤ) * z.1 = a * p.1 := by rw [h1.1]
      have e : (z.2 - p.2) - a - a * (z.1 - q.1)
          = (a * b + 1) * ((q.2 + a * q.1) / (a * b + 1)) - (p.2 + a * p.1) := by
        linarith [h2.1]
      rw [e]
      exact dvd_sub (dvd_mul_right _ _) d1
    have := Int.eq_zero_of_abs_lt_dvd d (abs_lt.mpr ⟨by linarith, by linarith⟩)
    linarith

lemma packS_covered (a b : ℕ) (ha : 2 ≤ a) (hb : 2 ≤ b) (r c : ℤ) :
    (packS a b ha hb).covered (r, c) ↔ res a (r, c) % (a * b + 1 : ℤ) ∈ CovF a b := by
  have hq : (0 : ℤ) < a * b + 1 := by positivity
  have hab : (a : ℤ) ≤ a * b := by nlinarith
  constructor
  · rintro (⟨p, hp, hz⟩ | ⟨p, hp, hz⟩)
    · simp only [packS, res, Set.mem_setOf_eq] at hp
      obtain ⟨p1, p2⟩ := p
      obtain ⟨h1, h2, h3⟩ := mem_hbar'.mp hz
      obtain ⟨k, hk⟩ := Int.dvd_of_emod_eq_zero hp
      have e : res a (r, c) = (c - p2) + (a * b + 1) * k := by
        simp only [res]; simp only at hk; rw [h1]; linarith
      rw [e, Int.add_mul_emod_self_left, Int.emod_eq_of_lt (by linarith) (by linarith)]
      exact mem_union_left _ (mem_Ico.mpr ⟨by linarith, by linarith⟩)
    · simp only [packS, res, Set.mem_setOf_eq] at hp
      obtain ⟨p1, p2⟩ := p
      obtain ⟨h1, h2, h3⟩ := mem_vbar'.mp hz
      have hp' := Int.mul_ediv_add_emod (p2 + a * p1) (a * b + 1)
      simp only at hp
      rw [hp] at hp'
      have hj0 : 0 ≤ (a : ℤ) * (r - p1) := mul_nonneg (by positivity) (by linarith)
      have hj1 : (a : ℤ) * (r - p1) ≤ a * b - a := by nlinarith
      have e : res a (r, c) = (a + a * (r - p1)) + (a * b + 1) * ((p2 + a * p1) / (a * b + 1)) := by
        simp only [res]; rw [h1]; linarith
      rw [e, Int.add_mul_emod_self_left, Int.emod_eq_of_lt (by linarith) (by linarith)]
      refine mem_union_right _ (mem_image.mpr ⟨r - p1 + 1, mem_Icc.mpr ⟨by linarith, ?_⟩, by ring⟩)
      by_contra hc
      have : (a : ℤ) * (r - p1) ≥ a * b := by nlinarith
      linarith
  · intro h
    have hr := Int.mul_ediv_add_emod (res a (r, c)) (a * b + 1)
    rcases mem_union.mp h with h | h
    · obtain ⟨h0, h1⟩ := mem_Ico.mp h
      left
      refine ⟨(r, c - res a (r, c) % (a * b + 1)), ?_, mem_hbar'.mpr ⟨rfl, by linarith, by linarith⟩⟩
      simp only [packS, res, Set.mem_setOf_eq]
      have e : c - (c + a * r) % (a * b + 1) + a * r = (a * b + 1) * ((c + a * r) / (a * b + 1)) := by
        simp only [res] at hr; linarith
      rw [e, Int.mul_emod_right]
    · obtain ⟨k, hk, hke⟩ := mem_image.mp h
      obtain ⟨hk1, hk2⟩ := mem_Icc.mp hk
      right
      refine ⟨(r - (k - 1), c), ?_, mem_vbar'.mpr ⟨rfl, by linarith, by linarith⟩⟩
      simp only [packS, res, Set.mem_setOf_eq]
      have e : c + a * (r - (k - 1)) = a + (a * b + 1) * ((c + a * r) / (a * b + 1)) := by
        simp only [res] at hr hke; linarith
      rw [e, Int.add_mul_emod_self_left, Int.emod_eq_of_lt (by positivity) (by linarith)]

/-- Every `a` consecutive residues contain a covered one. -/
lemma row_gap (a b : ℕ) (ha : 2 ≤ a) (hb : 2 ≤ b) (y : ℤ) (hy0 : 0 ≤ y) (hy1 : y < a * b + 1) :
    ∃ d : ℤ, 0 ≤ d ∧ d < a ∧ (y + d) % (a * b + 1 : ℤ) ∈ CovF a b := by
  have ha0 : (0 : ℤ) < a := by omega
  have hy := Int.mul_ediv_add_emod y a
  have hi0 := Int.emod_nonneg y (ne_of_gt ha0)
  have hi1 := Int.emod_lt_of_pos y ha0
  have hs0 : 0 ≤ y / a := Int.ediv_nonneg hy0 ha0.le
  by_cases hi : y % (a : ℤ) = 0
  · refine ⟨0, le_rfl, ha0, ?_⟩
    rw [add_zero, Int.emod_eq_of_lt hy0 hy1]
    by_cases hs : y / (a : ℤ) = 0
    · exact mem_union_left _ (mem_Ico.mpr ⟨hy0, by rw [hs, hi] at hy; linarith⟩)
    · refine mem_union_right _ (mem_image.mpr ⟨y / a, mem_Icc.mpr ⟨by omega, ?_⟩, by linarith⟩)
      by_contra hc
      have : (a : ℤ) * (y / a) ≥ a * (b + 1) := by nlinarith
      linarith
  · by_cases hs : y / (a : ℤ) = 0
    · refine ⟨0, le_rfl, ha0, ?_⟩
      rw [add_zero, Int.emod_eq_of_lt hy0 hy1]
      exact mem_union_left _ (mem_Ico.mpr ⟨hy0, by rw [hs] at hy; linarith⟩)
    · have hsb : y / (a : ℤ) + 1 ≤ b := by
        by_contra hc
        have : (a : ℤ) * (y / a) ≥ a * b := by nlinarith
        omega
      have hle : (a : ℤ) * (y / a + 1) ≤ a * b := by nlinarith
      refine ⟨a - y % a, by omega, by omega, ?_⟩
      rw [Int.emod_eq_of_lt (by omega) (by linarith)]
      exact mem_union_right _ (mem_image.mpr ⟨y / a + 1, mem_Icc.mpr ⟨by omega, hsb⟩, by linarith⟩)

/-- Every `b` consecutive cells of a column contain a covered one. -/
lemma col_gap (a b : ℕ) (ha : 2 ≤ a) (hb : 2 ≤ b) (y : ℤ) (hy0 : 0 ≤ y) (hy1 : y < a * b + 1) :
    ∃ k : ℤ, 0 ≤ k ∧ k < b ∧ (y + a * k) % (a * b + 1 : ℤ) ∈ CovF a b := by
  have ha0 : (0 : ℤ) < a := by omega
  have hy := Int.mul_ediv_add_emod y a
  have hi0 := Int.emod_nonneg y (ne_of_gt ha0)
  have hi1 := Int.emod_lt_of_pos y ha0
  have hs0 : 0 ≤ y / a := Int.ediv_nonneg hy0 ha0.le
  obtain ⟨d, hd0, hd1, hd⟩ := row_gap a b ha hb y hy0 hy1
  by_cases hcase : y % (a : ℤ) = 0 ∨ y / (a : ℤ) = 0
  · refine ⟨0, le_rfl, by omega, ?_⟩
    rw [mul_zero, add_zero, Int.emod_eq_of_lt hy0 hy1]
    rcases hcase with hi | hs
    · by_cases hs : y / (a : ℤ) = 0
      · exact mem_union_left _ (mem_Ico.mpr ⟨hy0, by rw [hs, hi] at hy; linarith⟩)
      · refine mem_union_right _ (mem_image.mpr ⟨y / a, mem_Icc.mpr ⟨by omega, ?_⟩, by linarith⟩)
        by_contra hc
        have : (a : ℤ) * (y / a) ≥ a * (b + 1) := by nlinarith
        linarith
    · exact mem_union_left _ (mem_Ico.mpr ⟨hy0, by rw [hs] at hy; linarith⟩)
  · push_neg at hcase
    obtain ⟨hi, hs⟩ := hcase
    have hsb : y / (a : ℤ) + 1 ≤ b := by
      by_contra hc
      have : (a : ℤ) * (y / a) ≥ a * b := by nlinarith
      omega
    refine ⟨b - y / a, by omega, by omega, ?_⟩
    have e : y + a * (b - y / a) = (y % a - 1) + (a * b + 1) * 1 := by linarith
    rw [e, Int.add_mul_emod_self_left, Int.emod_eq_of_lt (by omega) (by nlinarith)]
    exact mem_union_left _ (mem_Ico.mpr ⟨by omega, by omega⟩)

lemma packS_maximal (a b : ℕ) (ha : 2 ≤ a) (hb : 2 ≤ b) : (packS a b ha hb).IsMaximal := by
  have hq : (0 : ℤ) < a * b + 1 := by positivity
  constructor
  · rintro ⟨r, c⟩
    have hy := Int.mul_ediv_add_emod (res a (r, c)) (a * b + 1)
    obtain ⟨d, hd0, hd1, hd⟩ := row_gap a b ha hb _ (Int.emod_nonneg _ (ne_of_gt hq))
      (Int.emod_lt_of_pos _ hq)
    refine ⟨(r, c + d), mem_hbar'.mpr ⟨rfl, by linarith, by linarith⟩, ?_⟩
    rw [packS_covered]
    have e : res a (r, c + d) = (res a (r, c) % (a * b + 1) + d)
        + (a * b + 1) * (res a (r, c) / (a * b + 1)) := by
      simp only [res] at hy ⊢; linarith
    rw [e, Int.add_mul_emod_self_left]; exact hd
  · rintro ⟨t, c⟩
    have hy := Int.mul_ediv_add_emod (res a (t, c)) (a * b + 1)
    obtain ⟨k, hk0, hk1, hk⟩ := col_gap a b ha hb _ (Int.emod_nonneg _ (ne_of_gt hq))
      (Int.emod_lt_of_pos _ hq)
    refine ⟨(t + k, c), mem_vbar'.mpr ⟨rfl, by linarith, by linarith⟩, ?_⟩
    rw [packS_covered]
    have e : res a (t + k, c) = (res a (t, c) % (a * b + 1) + a * k)
        + (a * b + 1) * (res a (t, c) / (a * b + 1)) := by
      simp only [res] at hy ⊢; linarith
    rw [e, Int.add_mul_emod_self_left]; exact hk

/-- Counting in blocks: if every window of at most `m` cells has weight at most `K`, then `N`
consecutive cells have weight at most `K (N/m + 1)`. -/
lemma block_count (f : ℤ → ℤ) (m : ℕ) (hm : 0 < m) (K : ℤ) (hK : 0 ≤ K)
    (hwin : ∀ (r0 : ℤ) (L : ℕ), L ≤ m → ∑ r ∈ Ico r0 (r0 + L), f r ≤ K) :
    ∀ (N : ℕ) (r0 : ℤ), (m : ℤ) * ∑ r ∈ Ico r0 (r0 + N), f r ≤ K * N + K * m := by
  intro N
  induction N using Nat.strong_induction_on with
  | _ N ih =>
    intro r0
    by_cases hN : N ≤ m
    · have := hwin r0 N hN
      have h1 : (m : ℤ) * ∑ r ∈ Ico r0 (r0 + N), f r ≤ m * K :=
        mul_le_mul_of_nonneg_left this (by positivity)
      have h2 : (0 : ℤ) ≤ K * N := mul_nonneg hK (by positivity)
      linarith
    · obtain ⟨M, hM⟩ : ∃ M : ℕ, N = M + m := ⟨N - m, by omega⟩
      have hsplit : Ico r0 (r0 + N) = Ico r0 (r0 + m) ∪ Ico (r0 + m) (r0 + m + M) := by
        rw [Ico_union_Ico_eq_Ico (by omega) (by omega)]; congr 1; push_cast [hM]; ring
      rw [hsplit, sum_union (Ico_disjoint_Ico_consecutive _ _ _)]
      have h1 := mul_le_mul_of_nonneg_left (hwin r0 m le_rfl) (by positivity : (0 : ℤ) ≤ m)
      have h2 := ih M (by omega) (r0 + m)
      rw [hM]; push_cast
      linarith

/-- **The packing S (Theorem 1 of AMR-2026-050).** For `a, b ≥ 2` there is a maximal packing in
which every square of `N × N` cells has `(ab + 1) X ≤ (a + b) N² + (a + b)(ab + 1) N`. -/
theorem upper_bound_S (a b : ℕ) (ha : 2 ≤ a) (hb : 2 ≤ b) :
    ∃ P : Packing a b, P.IsMaximal ∧ ∀ (r0 c0 : ℤ) (N : ℕ),
      (a * b + 1 : ℤ) * #((square r0 c0 N).filter P.covered)
        ≤ (a + b) * (N : ℤ) ^ 2 + (a + b) * (a * b + 1) * N := by
  refine ⟨packS a b ha hb, packS_maximal a b ha hb, fun r0 c0 N => ?_⟩
  have hq : (0 : ℤ) < a * b + 1 := by positivity
  have hX : (#((square r0 c0 N).filter (packS a b ha hb).covered) : ℤ)
      = ∑ r ∈ Ico r0 (r0 + N), ∑ c ∈ Ico c0 (c0 + N),
          ind (res a (r, c) % (a * b + 1 : ℤ) ∈ CovF a b) := by
    simp only [square]
    rw [← sum_ind, sum_product]
    refine sum_congr rfl fun r _ => sum_congr rfl fun c _ => ?_
    exact congrArg ind (propext (packS_covered a b ha hb r c))
  -- a window of at most `ab + 1` cells of a row contains at most `a + b` covered cells
  have hwin : ∀ r (c0 : ℤ) (L : ℕ), L ≤ a * b + 1 →
      ∑ c ∈ Ico c0 (c0 + L), ind (res a (r, c) % (a * b + 1 : ℤ) ∈ CovF a b) ≤ (a + b : ℤ) := by
    intro r c0 L hL
    rw [sum_ind]
    have : #((Ico c0 (c0 + L)).filter (fun c => res a (r, c) % (a * b + 1 : ℤ) ∈ CovF a b))
        ≤ #(CovF a b) := by
      refine card_le_card_of_injOn (fun c => res a (r, c) % (a * b + 1 : ℤ)) ?_ ?_
      · intro c hc
        simp only [coe_filter, Set.mem_setOf_eq] at hc
        exact hc.2
      · intro c hc c' hc' he
        simp only [coe_filter, Set.mem_setOf_eq, mem_Ico] at hc hc'
        have h1 := Int.ModEq.dvd (show res a (r, c) ≡ res a (r, c') [ZMOD (a * b + 1)] from he)
        have e : res a (r, c') - res a (r, c) = c' - c := by simp only [res]; ring
        rw [e] at h1
        have hL' : (L : ℤ) ≤ a * b + 1 := by exact_mod_cast hL
        have h2 := Int.eq_zero_of_abs_lt_dvd h1 (abs_lt.mpr ⟨by linarith, by linarith⟩)
        linarith
    have := (Nat.cast_le (α := ℤ)).mpr (this.trans (card_CovF a b))
    push_cast at this
    exact this
  rw [hX, mul_sum]
  calc _ ≤ ∑ r ∈ Ico r0 (r0 + (N : ℤ)), ((a + b : ℤ) * N + (a + b) * (a * b + 1)) := by
        refine sum_le_sum fun r _ => ?_
        have := block_count (fun c => ind (res a (r, c) % (a * b + 1 : ℤ) ∈ CovF a b))
          (a * b + 1) (by positivity) (a + b) (by positivity) (hwin r) N c0
        push_cast at this
        exact this
    _ = _ := by rw [sum_const]; simp [Int.card_Ico]; ring

end PackingS

/-- **Theorem 1 of AMR-2026-050**, in the form of bounds for squares: for `a, b ≥ 2` there are
maximal packings with at most `(a+b)/(ab+1)`, `b/(2b-1)` and `a/(2a-1)` of the cells of every
`N × N` square covered, up to `O(N)`. -/
theorem theorem1 (a b : ℕ) (ha : 2 ≤ a) (hb : 2 ≤ b) :
    (∃ P : Packing a b, P.IsMaximal ∧ ∀ (r0 c0 : ℤ) (N : ℕ),
      (a * b + 1 : ℤ) * #((square r0 c0 N).filter P.covered)
        ≤ (a + b) * (N : ℤ) ^ 2 + (a + b) * (a * b + 1) * N) ∧
    (∃ P : Packing a b, P.IsMaximal ∧ ∀ (r0 c0 : ℤ) (N : ℕ),
      (2 * b - 1 : ℤ) * #((square r0 c0 N).filter P.covered)
        ≤ b * (N : ℤ) ^ 2 + b * (2 * b - 1) * N) ∧
    (∃ P : Packing a b, P.IsMaximal ∧ ∀ (r0 c0 : ℤ) (N : ℕ),
      (2 * a - 1 : ℤ) * #((square r0 c0 N).filter P.covered)
        ≤ a * (N : ℤ) ^ 2 + a * (2 * a - 1) * N) := by
  refine ⟨upper_bound_S a b ha hb, upper_bound a b ha hb, ?_⟩
  obtain ⟨Q, hQ, hc⟩ := upper_bound b a hb ha
  refine ⟨Q.transpose, transpose_maximal Q hQ, fun r0 c0 N => ?_⟩
  rw [transpose_count]
  exact hc c0 r0 N

end BarPackings

#check @BarPackings.d_two
#check @BarPackings.d_two'
#check @BarPackings.theorem1
#print axioms BarPackings.lower_bound
#print axioms BarPackings.upper_bound_S
#print axioms BarPackings.upper_bound
#print axioms BarPackings.d_two
#print axioms BarPackings.d_two'
#print axioms BarPackings.theorem1
