import Mathlib.Data.Set.Card
import Mathlib.Data.Int.Interval
import Mathlib.Data.Set.Pairwise.Basic
import Mathlib.Tactic
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Data.Countable.Basic
import Mathlib.Data.Set.Countable
import Mathlib.Data.Int.CardIntervalMod

/-!
# Maximal packings of the square grid by bars of three and of four cells (AMR-2026-020, Theorem 1 and Theorem 4 (b))

"The paper" is AMR-2026-020, `papers/maximal-bar-packings/paper.md` in the repository `discrete-notes`. A cell is a pair
`(r, c)`: the row `r`, counted downwards, and the column `c`.

The definitions of the first section are copied without change from the Lean files of AMR-2026-037 (`Bars037/Defs.lean`),
so that the statements here have the same form as `Bars037.theoremA_a`.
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

/-- The multiples of `q` among `N` consecutive integers (as in `Bars037/Example.lean`). -/
theorem mult_card (q : ℤ) (hq : 0 < q) (a : ℤ) (N : ℕ) :
    |q * (∑ j ∈ range N, if q ∣ a + j then (1 : ℤ) else 0) - N| ≤ q := by
  rw [← sum_Ico_int (fun x => if q ∣ x then (1 : ℤ) else 0) a N, sum_boole, Int.Ico_filter_dvd_card _ _ hq]
  have hq' : (0 : ℚ) < q := by exact_mod_cast hq
  have h1 := Int.le_ceil (((a + N : ℤ) : ℚ) / q); have h2 := Int.ceil_lt_add_one (((a + N : ℤ) : ℚ) / q)
  have h3 := Int.le_ceil ((a : ℚ) / q); have h4 := Int.ceil_lt_add_one ((a : ℚ) / q)
  have h5 : ⌈(a : ℚ) / q⌉ ≤ ⌈((a + N : ℤ) : ℚ) / q⌉ := Int.ceil_mono (by gcongr; linarith [(Nat.cast_nonneg N : (0 : ℚ) ≤ N)])
  rw [max_eq_left (by linarith)]
  rw [div_le_iff₀ hq'] at h1 h3
  rw [← sub_lt_iff_lt_add, lt_div_iff₀ hq'] at h2 h4
  push_cast at h1 h2
  have : |((q * (⌈((a + N : ℤ) : ℚ) / q⌉ - ⌈(a : ℚ) / q⌉) - N : ℤ) : ℚ)| ≤ q := by
    push_cast; rw [abs_le]; constructor <;> nlinarith
  exact_mod_cast this

/-- An error of order `N` does not matter for the density (as in `Bars037/Example.lean`). -/
theorem density_of_count {P : Set (Set (ℤ × ℤ))} {q p K : ℤ} (hq : 0 < q)
    (h : ∀ r c N, |q * count P r c N - p * (N : ℤ) ^ 2| ≤ K * N) : HasDensity P (p / q) := fun r c => by
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  rw [tendsto_iff_norm_sub_tendsto_zero]
  have lim : Filter.Tendsto (fun N : ℕ => ((K : ℝ) / q) / N) Filter.atTop (nhds 0) := tendsto_const_div_atTop_nhds_zero_nat _
  refine squeeze_zero' (Filter.Eventually.of_forall fun N => norm_nonneg _) ?_ lim
  filter_upwards [Filter.eventually_gt_atTop 0] with N hN
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have h1 : |(q : ℝ) * count P r c N - p * (N : ℝ) ^ 2| ≤ K * N := by exact_mod_cast h r c N
  have h2 : (count P r c N : ℝ) / (N : ℝ) ^ 2 - p / q = (q * count P r c N - p * (N : ℝ) ^ 2) / (q * (N : ℝ) ^ 2) := by
    field_simp
  rw [h2, Real.norm_eq_abs, abs_div, abs_of_pos (show (0 : ℝ) < q * (N : ℝ) ^ 2 by positivity), div_le_iff₀ (by positivity)]
  refine h1.trans (le_of_eq ?_)
  field_simp

/-- If every bar contains a covered cell, the packing is maximal. -/
theorem maximal_of_meets {m : ℕ} {P : Set (Set (ℤ × ℤ))} (h : ∀ B, IsBar m B → ∃ z ∈ B, z ∈ covered P) : IsMaximal m P := by
  intro B hB _
  obtain ⟨z, hz, B', hB', hzB'⟩ := h B hB
  exact ⟨B', hB', Set.not_disjoint_iff.2 ⟨z, hz, hzB'⟩⟩

/-- The number of covered cells depends only on the covered set. -/
theorem count_congr {P Q : Set (Set (ℤ × ℤ))} (h : covered P = covered Q) : count P = count Q := by
  unfold count; rw [h]

/-! ## Packings given by residues

The cell `(r, c)` has the residue `(c + s r) mod n`. Horizontal bars start at the cells whose residue lies in `A`, vertical bars
at the cells whose residue lies in `B`. The conditions `Cond` are finite; for the two packings of the paper they are checked
by `decide`. -/

section Res

variable (m n : ℕ) (s : ℤ) (A B : Finset ℤ)

/-- The packing given by residues. -/
def resP : Set (Set (ℤ × ℤ)) :=
  {X | ∃ r c, (X = hbar m r c ∧ (c + s * r) % n ∈ A) ∨ (X = vbar m r c ∧ (c + s * r) % n ∈ B)}

/-- The covered residues: `a, a + 1, …, a + m - 1` for `a ∈ A`, and `b, b + s, …, b + (m-1)s` for `b ∈ B`, modulo `n`. -/
def cov : Finset ℤ :=
  (A ×ˢ range m).image (fun p => (p.1 + p.2) % n) ∪ (B ×ˢ range m).image (fun p => (p.1 + s * p.2) % n)

/-- The finite conditions: the residues of `A` and `B` are reduced, the covered residues are all different, and among `m`
consecutive residues in a row (steps `1`) and in a column (steps `s`) one is covered. -/
structure Cond : Prop where
  two : 2 ≤ m
  pos : 0 < n
  redA : ∀ a ∈ A, a % n = a
  redB : ∀ b ∈ B, b % n = b
  hh : ∀ a ∈ A, ∀ a' ∈ A, ∀ i ∈ range m, ∀ i' ∈ range m, (a + i) % n = (a' + i') % n → a = a' ∧ i = i'
  vv : ∀ b ∈ B, ∀ b' ∈ B, ∀ i ∈ range m, ∀ i' ∈ range m, (b + s * i) % n = (b' + s * i') % n → b = b' ∧ i = i'
  hv : ∀ a ∈ A, ∀ b ∈ B, ∀ i ∈ range m, ∀ i' ∈ range m, (a + i) % n ≠ (b + s * i') % n
  row : ∀ x ∈ range n, ∃ t ∈ range m, ((x : ℤ) + t) % n ∈ cov m n s A B
  col : ∀ x ∈ range n, ∃ t ∈ range m, ((x : ℤ) + s * t) % n ∈ cov m n s A B

variable {m n s A B}

theorem res_hbar_mem (h : Cond m n s A B) (r c : ℤ) : hbar m r c ∈ resP m n s A B ↔ (c + s * r) % n ∈ A := by
  constructor
  · rintro ⟨r', c', ⟨e, h'⟩ | ⟨e, -⟩⟩
    · obtain ⟨rfl, rfl⟩ := hbar_inj (by have := h.two; omega) e; exact h'
    · exact absurd e (hbar_ne_vbar h.two)
  · exact fun h' => ⟨r, c, Or.inl ⟨rfl, h'⟩⟩

theorem res_vbar_mem (h : Cond m n s A B) (r c : ℤ) : vbar m r c ∈ resP m n s A B ↔ (c + s * r) % n ∈ B := by
  constructor
  · rintro ⟨r', c', ⟨e, -⟩ | ⟨e, h'⟩⟩
    · exact absurd e.symm (hbar_ne_vbar h.two)
    · obtain ⟨rfl, rfl⟩ := vbar_inj (by have := h.two; omega) e; exact h'
  · exact fun h' => ⟨r, c, Or.inr ⟨rfl, h'⟩⟩

theorem res_packing (h : Cond m n s A B) : IsPacking m (resP m n s A B) := by
  refine ⟨?_, ?_⟩
  · rintro X ⟨r, c, ⟨rfl, -⟩ | ⟨rfl, -⟩⟩
    · exact ⟨r, c, Or.inl rfl⟩
    · exact ⟨r, c, Or.inr rfl⟩
  · rintro X ⟨r, c, ⟨rfl, ha⟩ | ⟨rfl, ha⟩⟩ Y ⟨r', c', ⟨rfl, ha'⟩ | ⟨rfl, ha'⟩⟩ hne <;>
      refine Set.disjoint_left.2 fun z z1 z2 => ?_ <;>
      obtain ⟨a1, a2, a3⟩ := z1 <;> obtain ⟨b1, b2, b3⟩ := z2
    · obtain rfl : r = r' := a1.symm.trans b1
      have key := h.hh _ ha _ ha' (z.2 - c).toNat (mem_range.2 (by omega)) (z.2 - c').toNat (mem_range.2 (by omega))
        (by rw [Int.toNat_of_nonneg (by omega), Int.toNat_of_nonneg (by omega), Int.emod_add_emod, Int.emod_add_emod]
            congr 1; ring)
      have : c = c' := by have := key.2; omega
      exact hne (by rw [this])
    · have := h.hv _ ha _ ha' (z.2 - c).toNat (mem_range.2 (by omega)) (z.1 - r').toNat (mem_range.2 (by omega))
      apply this
      rw [Int.toNat_of_nonneg (by omega), Int.toNat_of_nonneg (by omega), Int.emod_add_emod, Int.emod_add_emod]
      congr 1; rw [← a1, ← b1]; ring
    · have := h.hv _ ha' _ ha (z.2 - c').toNat (mem_range.2 (by omega)) (z.1 - r).toNat (mem_range.2 (by omega))
      apply this
      rw [Int.toNat_of_nonneg (by omega), Int.toNat_of_nonneg (by omega), Int.emod_add_emod, Int.emod_add_emod]
      congr 1; rw [← a1, ← b1]; ring
    · obtain rfl : c = c' := a1.symm.trans b1
      have key := h.vv _ ha _ ha' (z.1 - r).toNat (mem_range.2 (by omega)) (z.1 - r').toNat (mem_range.2 (by omega))
        (by rw [Int.toNat_of_nonneg (by omega), Int.toNat_of_nonneg (by omega), Int.emod_add_emod, Int.emod_add_emod]
            congr 1; ring)
      have : r = r' := by have := key.2; omega
      exact hne (by rw [this])

/-- A cell is covered exactly if its residue is a covered residue. -/
theorem res_covered (h : Cond m n s A B) (z : ℤ × ℤ) : z ∈ covered (resP m n s A B) ↔ (z.2 + s * z.1) % n ∈ cov m n s A B := by
  constructor
  · rintro ⟨X, ⟨r, c, ⟨rfl, ha⟩ | ⟨rfl, ha⟩⟩, hz⟩ <;> obtain ⟨a1, a2, a3⟩ := hz
    · refine mem_union_left _ (mem_image.2 ⟨((c + s * r) % n, (z.2 - c).toNat), mem_product.2 ⟨ha, mem_range.2 (by omega)⟩, ?_⟩)
      simp only
      rw [Int.toNat_of_nonneg (by omega), Int.emod_add_emod]; congr 1; rw [a1]; ring
    · refine mem_union_right _ (mem_image.2 ⟨((c + s * r) % n, (z.1 - r).toNat), mem_product.2 ⟨ha, mem_range.2 (by omega)⟩, ?_⟩)
      simp only
      rw [Int.toNat_of_nonneg (by omega), Int.emod_add_emod]; congr 1; rw [a1]; ring
  · intro hz
    rcases mem_union.1 hz with hz | hz <;> obtain ⟨⟨a, i⟩, hp, he⟩ := mem_image.1 hz <;>
      obtain ⟨ha, hi⟩ := mem_product.1 hp <;> simp only at ha hi he <;> have hi' := mem_range.1 hi
    · refine ⟨hbar m z.1 (z.2 - i), ⟨z.1, z.2 - i, Or.inl ⟨rfl, ?_⟩⟩, rfl, by omega, by omega⟩
      have e1 : (z.2 - i + s * z.1) % n = ((z.2 + s * z.1) % n - i) % n := by
        rw [Int.emod_sub_emod]; congr 1; ring
      rw [e1, ← he, Int.emod_sub_emod, add_sub_cancel_right, h.redA a ha]; exact ha
    · refine ⟨vbar m (z.1 - i) z.2, ⟨z.1 - i, z.2, Or.inr ⟨rfl, ?_⟩⟩, rfl, by omega, by omega⟩
      have e1 : (z.2 + s * (z.1 - i)) % n = ((z.2 + s * z.1) % n - s * i) % n := by
        rw [Int.emod_sub_emod]; congr 1; ring
      rw [e1, ← he, Int.emod_sub_emod, add_sub_cancel_right, h.redB a ha]; exact ha

/-- Every bar contains a covered cell. -/
theorem res_meets (h : Cond m n s A B) : ∀ X, IsBar m X → ∃ z ∈ X, z ∈ covered (resP m n s A B) := by
  rintro X ⟨r, c, hX⟩
  have hn : (0 : ℤ) < n := by exact_mod_cast h.pos
  have hx0 : 0 ≤ (c + s * r) % n := Int.emod_nonneg _ hn.ne'
  have hx1 : (c + s * r) % n < n := Int.emod_lt_of_pos _ hn
  rcases hX with rfl | rfl
  · obtain ⟨t, ht, hc⟩ := h.row ((c + s * r) % n).toNat (mem_range.2 (by omega))
    have ht' := mem_range.1 ht
    refine ⟨(r, c + t), ⟨rfl, by simp only; omega, by simp only; omega⟩, (res_covered h _).2 ?_⟩
    rw [Int.toNat_of_nonneg hx0, Int.emod_add_emod] at hc
    convert hc using 2; simp only; ring
  · obtain ⟨t, ht, hc⟩ := h.col ((c + s * r) % n).toNat (mem_range.2 (by omega))
    have ht' := mem_range.1 ht
    refine ⟨(r + t, c), ⟨rfl, by simp only; omega, by simp only; omega⟩, (res_covered h _).2 ?_⟩
    rw [Int.toNat_of_nonneg hx0, Int.emod_add_emod] at hc
    convert hc using 2; simp only; ring

theorem res_maximal (h : Cond m n s A B) : IsMaximal m (resP m n s A B) := maximal_of_meets (res_meets h)

theorem res_inv (h : Cond m n s A B) {t : ℤ × ℤ} (ht : (n : ℤ) ∣ t.2 + s * t.1) : Inv (resP m n s A B) t := by
  have key : ∀ t : ℤ × ℤ, (n : ℤ) ∣ t.2 + s * t.1 → ∀ X ∈ resP m n s A B, shift t X ∈ resP m n s A B := by
    rintro t ⟨k, hk⟩ X ⟨r, c, ⟨rfl, h'⟩ | ⟨rfl, h'⟩⟩
    · rw [shift_hbar, res_hbar_mem h]
      rw [show c + t.2 + s * (r + t.1) = (c + s * r) + n * k by rw [← hk]; ring, Int.add_mul_emod_self_left]; exact h'
    · rw [shift_vbar, res_vbar_mem h]
      rw [show c + t.2 + s * (r + t.1) = (c + s * r) + n * k by rw [← hk]; ring, Int.add_mul_emod_self_left]; exact h'
  refine fun X => ⟨fun hX => ?_, key t ht X⟩
  have := key (-t) (by obtain ⟨k, hk⟩ := ht; exact ⟨-k, by simp only [Prod.fst_neg, Prod.snd_neg]; linear_combination -hk⟩) _ hX
  rw [shift_shift] at this
  convert this using 1
  ext z; simp [shift]

theorem res_periodic (h : Cond m n s A B) : IsPeriodic (resP m n s A B) := by
  have hn : (0 : ℤ) < n := by exact_mod_cast h.pos
  refine ⟨((n : ℤ), 0), (0, (n : ℤ)), by simp only; nlinarith, res_inv h ⟨s, by simp only; ring⟩, res_inv h ⟨1, by simp only; ring⟩⟩

theorem cov_red {x : ℤ} (hx : x ∈ cov m n s A B) : x % n = x := by
  rcases mem_union.1 hx with hx | hx <;> obtain ⟨p, -, rfl⟩ := mem_image.1 hx <;> exact Int.emod_emod _ _

/-- The number of covered cells in a square of `N × N` cells differs from `|cov| N² / n` by at most `|cov| N`. -/
theorem res_count (h : Cond m n s A B) (r c : ℤ) (N : ℕ) :
    |(n : ℤ) * count (resP m n s A B) r c N - ((cov m n s A B).card : ℤ) * (N : ℤ) ^ 2| ≤ ((n : ℤ) * (cov m n s A B).card) * N := by
  classical
  have hq : (0 : ℤ) < n := by exact_mod_cast h.pos
  set C := cov m n s A B
  have ind : ∀ y : ℤ, (if y % n ∈ C then (1 : ℤ) else 0) = ∑ x ∈ C, if (n : ℤ) ∣ y - x then (1 : ℤ) else 0 := fun y => by
    rw [← sum_ite_eq C (y % n) (fun _ => (1 : ℤ))]
    refine sum_congr rfl fun x hx => ?_
    have hx' := cov_red hx
    have : y % n = x ↔ (n : ℤ) ∣ y - x := by
      constructor
      · intro e
        exact dvd_sub_comm.1 (Int.ModEq.dvd (show y ≡ x [ZMOD n] by unfold Int.ModEq; rw [e, hx']))
      · intro d
        have := Int.modEq_of_dvd d
        unfold Int.ModEq at this
        rw [← hx']; exact this.symm
    simp only [this]
  have e : (count (resP m n s A B) r c N : ℤ) =
      ∑ x ∈ C, S r c N (fun r' c' => if (n : ℤ) ∣ (c' + s * r') - x then 1 else 0) := by
    rw [count_eq, ← S_sum]
    unfold S
    refine sum_congr rfl fun i _ => sum_congr rfl fun j _ => ?_
    beta_reduce
    rw [← ind]
    have := res_covered h (r + i, c + j)
    simp only at this
    by_cases hc : (r + (i : ℤ), c + (j : ℤ)) ∈ covered (resP m n s A B)
    · rw [if_pos hc, if_pos (this.1 hc)]
    · rw [if_neg hc, if_neg (fun h' => hc (this.2 h'))]
  have row : ∀ x : ℤ, |(n : ℤ) * S r c N (fun r' c' => if (n : ℤ) ∣ (c' + s * r') - x then 1 else 0) - N * N| ≤ N * n :=
    fun x => by
    unfold S
    have e2 : ∀ i j : ℕ, (c + (j : ℤ) + s * (r + i) - x) = (c + s * (r + i) - x) + j := fun i j => by ring
    simp only [e2]
    calc _ = |∑ i ∈ range N, ((n : ℤ) * (∑ j ∈ range N, if (n : ℤ) ∣ (c + s * (r + i) - x) + j then (1 : ℤ) else 0) - N)| := by
          rw [sum_sub_distrib, mul_sum, sum_const, card_range, nsmul_eq_mul]
      _ ≤ ∑ i ∈ range N, |(n : ℤ) * (∑ j ∈ range N, if (n : ℤ) ∣ (c + s * (r + i) - x) + j then (1 : ℤ) else 0) - N| :=
          abs_sum_le_sum_abs _ _
      _ ≤ ∑ i ∈ range N, (n : ℤ) := sum_le_sum fun i _ => mult_card _ hq _ _
      _ = N * n := by rw [sum_const, card_range, nsmul_eq_mul]
  rw [e, mul_sum]
  have e3 : ∑ x ∈ C, (n : ℤ) * S r c N (fun r' c' => if (n : ℤ) ∣ (c' + s * r') - x then 1 else 0) - (C.card : ℤ) * N ^ 2 =
      ∑ x ∈ C, ((n : ℤ) * S r c N (fun r' c' => if (n : ℤ) ∣ (c' + s * r') - x then 1 else 0) - N * N) := by
    rw [sum_sub_distrib, sum_const, nsmul_eq_mul]; ring
  rw [e3]
  calc _ ≤ ∑ x ∈ C, |(n : ℤ) * S r c N (fun r' c' => if (n : ℤ) ∣ (c' + s * r') - x then 1 else 0) - N * N| :=
        abs_sum_le_sum_abs _ _
    _ ≤ ∑ x ∈ C, ((N : ℤ) * n) := sum_le_sum fun x _ => row x
    _ = _ := by rw [sum_const, nsmul_eq_mul]; ring

theorem res_density (h : Cond m n s A B) : HasDensity (resP m n s A B) ((cov m n s A B).card / n) := by
  have := density_of_count (P := resP m n s A B) (q := n) (p := (cov m n s A B).card) (K := n * (cov m n s A B).card)
    (by exact_mod_cast h.pos) (res_count h)
  push_cast at this; exact this

/-- Everything together: a packing given by residues that satisfies the finite conditions is a periodic maximal packing whose
density is the proportion of covered residues. -/
theorem res_main (h : Cond m n s A B) :
    IsPacking m (resP m n s A B) ∧ IsMaximal m (resP m n s A B) ∧ IsPeriodic (resP m n s A B) ∧
      HasDensity (resP m n s A B) ((cov m n s A B).card / n) :=
  ⟨res_packing h, res_maximal h, res_periodic h, res_density h⟩

end Res

/-! ## Theorem 1 -/

/-- Bars of three cells (Section 2 of the paper). The residue of the cell `(r, c)` is `c + 59 r` modulo 82; horizontal bars start
at the residues of `A3`, vertical bars at those of `B3`. -/
def A3 : Finset ℤ := {3, 9, 15, 21, 28, 36, 50, 64, 72, 79}
def B3 : Finset ℤ := {8, 25, 41, 58, 70, 78}
def P3 : Set (Set (ℤ × ℤ)) := resP 3 82 59 A3 B3

theorem cond3 : Cond 3 82 59 A3 B3 where
  two := by norm_num
  pos := by norm_num
  redA := by decide +kernel
  redB := by decide +kernel
  hh := by decide +kernel
  vv := by decide +kernel
  hv := by decide +kernel
  row := by decide +kernel
  col := by decide +kernel

theorem card3 : (cov 3 82 59 A3 B3).card = 48 := by decide +kernel

/-- Bars of four cells (Section 5 of the paper): residue `c + 4 r` modulo 17, horizontal bars at residue 0, vertical bars at
residue 4. -/
def P4 : Set (Set (ℤ × ℤ)) := resP 4 17 4 {0} {4}

theorem cond4 : Cond 4 17 4 {0} {4} where
  two := by norm_num
  pos := by norm_num
  redA := by decide +kernel
  redB := by decide +kernel
  hh := by decide +kernel
  vv := by decide +kernel
  hv := by decide +kernel
  row := by decide +kernel
  col := by decide +kernel

theorem card4 : (cov 4 17 4 {0} {4}).card = 8 := by decide +kernel

theorem P3_density : HasDensity P3 (24 / 41) := by
  have h := res_density cond3
  unfold P3; rw [card3] at h; convert h using 1; norm_num

theorem P4_density : HasDensity P4 (8 / 17) := by
  have h := res_density cond4
  unfold P4; rw [card4] at h; convert h using 1; norm_num

/-- **Theorem 1 of AMR-2026-020**, bars of three cells: a periodic maximal packing of density `24/41`. -/
theorem theorem1_three : ∃ P, IsPacking 3 P ∧ IsMaximal 3 P ∧ IsPeriodic P ∧ HasDensity P (24 / 41) :=
  ⟨P3, res_packing cond3, res_maximal cond3, res_periodic cond3, P3_density⟩

/-- **Theorem 1 of AMR-2026-020**, bars of four cells: a periodic maximal packing of density `8/17`. -/
theorem theorem1_four : ∃ P, IsPacking 4 P ∧ IsMaximal 4 P ∧ IsPeriodic P ∧ HasDensity P (8 / 17) :=
  ⟨P4, res_packing cond4, res_maximal cond4, res_periodic cond4, P4_density⟩

/-- The word `w` of Section 2, read cyclically. -/
def word3 : List Char := ['.', '.', 'V', 'H', 'H', 'H', '.', '.', 'V', 'H', 'H', 'H', 'V', '.', '.', 'H', 'H', 'H', 'V', '.', '.', 'H', 'H', 'H', 'V', 'V', '.', '.', 'H', 'H', 'H', '.', 'V', '.', '.', 'V', 'H', 'H', 'H', '.', '.', 'V', '.', '.', 'V', '.', '.', 'V', '.', '.', 'H', 'H', 'H', '.', '.', 'V', '.', '.', 'V', '.', '.', 'V', '.', '.', 'H', 'H', 'H', 'V', '.', '.', 'V', '.', 'H', 'H', 'H', '.', '.', 'V', 'V', 'H', 'H', 'H']

theorem word3_cov : ∀ x ∈ range 82, ((x : ℤ) ∈ cov 3 82 59 A3 B3 ↔ word3.getD x '.' ≠ '.') := by decide +kernel

/-- The covered set `X` of `P3` is the one of formula (1) of the paper: the cell `(r, c)` is covered exactly if the letter
`w_(c + 59r mod 82)` is not a dot. -/
theorem covered3_iff (z : ℤ × ℤ) : z ∈ covered P3 ↔ word3.getD ((z.2 + 59 * z.1) % 82).toNat '.' ≠ '.' := by
  have h0 : 0 ≤ (z.2 + 59 * z.1) % 82 := Int.emod_nonneg _ (by norm_num)
  have h1 : (z.2 + 59 * z.1) % 82 < 82 := Int.emod_lt_of_pos _ (by norm_num)
  have := word3_cov ((z.2 + 59 * z.1) % 82).toNat (mem_range.2 (by omega))
  rw [Int.toNat_of_nonneg h0] at this
  unfold P3; rw [res_covered cond3, ← this]; norm_num

/-! ## Theorem 4 (b) -/

/-- The four bars of the second way (`ABBB / A..C / A..C / DDDC`) in the 4 × 4 square with the upper left cell `(0, c)`. -/
def oldB (c : ℤ) : Set (Set (ℤ × ℤ)) := {vbar 3 0 c, hbar 3 0 (c + 1), vbar 3 1 (c + 3), hbar 3 3 c}

/-- The four bars of the first way (`AAAB / D..B / D..B / DCCC`) in the same square. -/
def newB (c : ℤ) : Set (Set (ℤ × ℤ)) := {hbar 3 0 c, vbar 3 0 (c + 3), hbar 3 3 (c + 1), vbar 3 1 c}

/-- The upper left cells `(0, 8 + 82 k)`; they have the residue 8. -/
def col (k : ℕ) : ℤ := 8 + 82 * k

/-- The packing `F f`: in the squares `k` with `f k = true`, the bars of the second way are replaced by those of the first way. -/
def F (f : ℕ → Bool) : Set (Set (ℤ × ℤ)) :=
  {X | X ∈ P3 ∧ ∀ k, f k = true → X ∉ oldB (col k)} ∪ {X | ∃ k, f k = true ∧ X ∈ newB (col k)}

theorem same_cells (c : ℤ) (z : ℤ × ℤ) : (∃ X ∈ oldB c, z ∈ X) ↔ (∃ X ∈ newB c, z ∈ X) := by
  obtain ⟨a, b⟩ := z
  simp only [oldB, newB, Set.mem_insert_iff, Set.mem_singleton_iff, exists_eq_or_imp, exists_eq_left, hbar, vbar,
    Set.mem_ofPred_eq, Nat.cast_ofNat]
  constructor <;> intro h <;> omega

theorem old_sub (k : ℕ) : oldB (col k) ⊆ P3 := by
  intro X hX
  simp only [oldB, Set.mem_insert_iff, Set.mem_singleton_iff] at hX
  unfold P3
  rcases hX with rfl | rfl | rfl | rfl
  · rw [res_vbar_mem cond3]; convert (show (8 : ℤ) ∈ B3 by decide) using 2; unfold col; push_cast; omega
  · rw [res_hbar_mem cond3]; convert (show (9 : ℤ) ∈ A3 by decide) using 2; unfold col; push_cast; omega
  · rw [res_vbar_mem cond3]; convert (show (70 : ℤ) ∈ B3 by decide) using 2; unfold col; push_cast; omega
  · rw [res_hbar_mem cond3]; convert (show (21 : ℤ) ∈ A3 by decide) using 2; unfold col; push_cast; omega

theorem F_inj : Function.Injective F := by
  have key : ∀ f g : ℕ → Bool, F f = F g → ∀ k, f k = true → g k = true := by
    intro f g hfg k hk
    have hm : hbar 3 0 (col k) ∈ F f := Or.inr ⟨k, hk, by simp [newB]⟩
    rw [hfg] at hm
    rcases (Set.mem_union _ _ _).1 hm with ⟨hP, -⟩ | ⟨j, hj, hX⟩
    · exfalso; unfold P3 at hP; rw [res_hbar_mem cond3] at hP
      have : (col k + 59 * 0) % ((82 : ℕ) : ℤ) = 8 := by unfold col; push_cast; omega
      rw [this] at hP; exact absurd hP (by decide)
    · simp only [newB, Set.mem_insert_iff, Set.mem_singleton_iff] at hX
      rcases hX with e | e | e | e
      · obtain ⟨-, e2⟩ := hbar_inj (by norm_num) e; unfold col at e2
        have : k = j := by omega
        exact this ▸ hj
      · exact absurd e (hbar_ne_vbar (by norm_num))
      · obtain ⟨e1, -⟩ := hbar_inj (by norm_num) e; norm_num at e1
      · exact absurd e (hbar_ne_vbar (by norm_num))
  intro f g hfg
  funext k
  cases hf : f k <;> cases hg : g k
  · rfl
  · have := key g f hfg.symm k hg; rw [hf] at this; exact absurd this (by decide)
  · have := key f g hfg k hf; rw [hg] at this; exact absurd this (by decide)
  · rfl

theorem new_bar {c : ℤ} {X : Set (ℤ × ℤ)} (hX : X ∈ newB c) : IsBar 3 X := by
  simp only [newB, Set.mem_insert_iff, Set.mem_singleton_iff] at hX
  rcases hX with rfl | rfl | rfl | rfl
  exacts [⟨_, _, Or.inl rfl⟩, ⟨_, _, Or.inr rfl⟩, ⟨_, _, Or.inl rfl⟩, ⟨_, _, Or.inr rfl⟩]

theorem new_cols {c : ℤ} {X : Set (ℤ × ℤ)} (hX : X ∈ newB c) {z : ℤ × ℤ} (hz : z ∈ X) : c ≤ z.2 ∧ z.2 ≤ c + 3 := by
  simp only [newB, Set.mem_insert_iff, Set.mem_singleton_iff] at hX
  rcases hX with rfl | rfl | rfl | rfl <;> simp only [hbar, vbar, Set.mem_ofPred_eq, Nat.cast_ofNat] at hz <;> omega

theorem new_disj (c : ℤ) {X Y : Set (ℤ × ℤ)} (hX : X ∈ newB c) (hY : Y ∈ newB c) (hne : X ≠ Y) : Disjoint X Y := by
  simp only [newB, Set.mem_insert_iff, Set.mem_singleton_iff] at hX hY
  rcases hX with rfl | rfl | rfl | rfl <;> rcases hY with rfl | rfl | rfl | rfl <;>
    first
    | exact absurd rfl hne
    | exact Set.disjoint_left.2 fun z h1 h2 => by
        simp only [hbar, vbar, Set.mem_ofPred_eq, Nat.cast_ofNat] at h1 h2; omega

theorem F_packing (f : ℕ → Bool) : IsPacking 3 (F f) := by
  have hP := res_packing cond3
  have mixed : ∀ X, (X ∈ P3 ∧ ∀ k, f k = true → X ∉ oldB (col k)) → ∀ k, f k = true → ∀ Y ∈ newB (col k), Disjoint X Y := by
    rintro X ⟨hX, hX'⟩ k hk Y hY
    refine Set.disjoint_left.2 fun z hzX hzY => ?_
    obtain ⟨O, hO, hzO⟩ := (same_cells _ z).2 ⟨Y, hY, hzY⟩
    have hne : X ≠ O := fun e => hX' k hk (e ▸ hO)
    exact Set.disjoint_left.1 (hP.2 X hX O (old_sub k hO) hne) hzX hzO
  refine ⟨?_, ?_⟩
  · intro X hX
    rcases (Set.mem_union _ _ _).1 hX with ⟨hX, -⟩ | ⟨k, -, hX⟩
    · exact hP.1 X hX
    · exact new_bar hX
  · intro X hX Y hY hne
    rcases (Set.mem_union _ _ _).1 hX with hX | ⟨k, hk, hX⟩ <;> rcases (Set.mem_union _ _ _).1 hY with hY | ⟨j, hj, hY⟩
    · exact hP.2 X hX.1 Y hY.1 hne
    · exact mixed X hX j hj Y hY
    · exact (mixed Y hY k hk X hX).symm
    · by_cases hkj : k = j
      · subst hkj; exact new_disj _ hX hY hne
      · refine Set.disjoint_left.2 fun z h1 h2 => ?_
        have := new_cols hX h1; have := new_cols hY h2
        unfold col at *; omega

theorem F_covered (f : ℕ → Bool) : covered (F f) = covered P3 := by
  ext z; constructor
  · rintro ⟨X, hX, hz⟩
    rcases (Set.mem_union _ _ _).1 hX with ⟨hX, -⟩ | ⟨k, -, hX⟩
    · exact ⟨X, hX, hz⟩
    · obtain ⟨O, hO, hzO⟩ := (same_cells _ z).2 ⟨X, hX, hz⟩
      exact ⟨O, old_sub k hO, hzO⟩
  · rintro ⟨X, hX, hz⟩
    by_cases hk : ∃ k, f k = true ∧ X ∈ oldB (col k)
    · obtain ⟨k, hk, hO⟩ := hk
      obtain ⟨Y, hY, hzY⟩ := (same_cells _ z).1 ⟨X, hO, hz⟩
      exact ⟨Y, Or.inr ⟨k, hk, hY⟩, hzY⟩
    · have hk' : ∀ k, f k = true → X ∉ oldB (col k) := fun k h1 h2 => hk ⟨k, h1, h2⟩
      exact ⟨X, Or.inl ⟨hX, hk'⟩, hz⟩

theorem not_countable_bool : ¬ Countable (ℕ → Bool) := fun h => by
  obtain ⟨e, he⟩ := exists_surjective_nat (ℕ → Bool)
  obtain ⟨k, hk⟩ := he (fun n => !(e n n))
  have := congrFun hk k
  cases h' : e k k <;> simp [h'] at this

/-- **Theorem 4 (b) of AMR-2026-020.** Let `X = covered P3` be the covered set of the packing of Section 2 (see `covered3_iff`).
(i) There is an injective map `f ↦ F f` from the sequences `ℕ → Bool` to packings by bars of three cells with covered set `X`.
(ii) Hence the set of these packings is uncountable. (iii) Every packing by bars of three cells with covered set `X` is maximal
and has density `24/41`. -/
theorem theorem4b :
    (∃ F : (ℕ → Bool) → Set (Set (ℤ × ℤ)), Function.Injective F ∧ ∀ f, IsPacking 3 (F f) ∧ covered (F f) = covered P3) ∧
    ¬ {P | IsPacking 3 P ∧ covered P = covered P3}.Countable ∧
    ∀ P, IsPacking 3 P → covered P = covered P3 → IsMaximal 3 P ∧ HasDensity P (24 / 41) := by
  refine ⟨⟨F, F_inj, fun f => ⟨F_packing f, F_covered f⟩⟩, fun hc => ?_, fun P _ hcov => ⟨?_, ?_⟩⟩
  · have : Countable {P | IsPacking 3 P ∧ covered P = covered P3} := hc.to_subtype
    exact not_countable_bool (Function.Injective.countable
      (f := fun f => (⟨F f, F_packing f, F_covered f⟩ : {P | IsPacking 3 P ∧ covered P = covered P3}))
      fun f g e => F_inj (congrArg Subtype.val e))
  · exact maximal_of_meets (by rw [hcov]; exact res_meets cond3)
  · intro r c; rw [count_congr hcov]; exact P3_density r c

end Bars020

#print axioms Bars020.theorem1_three
#print axioms Bars020.theorem1_four
#print axioms Bars020.covered3_iff
#print axioms Bars020.theorem4b
