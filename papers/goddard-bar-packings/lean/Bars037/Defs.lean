import Mathlib.Data.Set.Card
import Mathlib.Data.Int.Interval
import Mathlib.Data.Set.Pairwise.Basic
import Mathlib.Tactic
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Maximal packings of the square grid by bars (AMR-2026-037, Section 1)

"The paper" is AMR-2026-037, `papers/goddard-bar-packings/paper.md` in the repository `discrete-notes`. A cell is a pair
`(r, c)`: the row `r`, counted downwards, and the column `c`.
-/

namespace Bars037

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

/-- For a maximal packing every bar contains a covered cell: there are no `m` consecutive empty cells in a row or column. -/
theorem IsMaximal.meets {m : ℕ} {P : Set (Set (ℤ × ℤ))} (hm : 1 ≤ m) (h : IsMaximal m P) {B : Set (ℤ × ℤ)} (hB : IsBar m B) :
    ∃ z ∈ B, z ∈ covered P := by
  by_cases hP : B ∈ P
  · obtain ⟨r, c, rfl | rfl⟩ := hB
    · exact ⟨(r, c), ⟨rfl, le_rfl, by simp only; omega⟩, _, hP, ⟨rfl, le_rfl, by simp only; omega⟩⟩
    · exact ⟨(r, c), ⟨rfl, le_rfl, by simp only; omega⟩, _, hP, ⟨rfl, le_rfl, by simp only; omega⟩⟩
  · obtain ⟨B', hB', hd⟩ := h B hB hP
    obtain ⟨z, h1, h2⟩ := Set.not_disjoint_iff.1 hd
    exact ⟨z, h1, B', hB', h2⟩

end Bars037
