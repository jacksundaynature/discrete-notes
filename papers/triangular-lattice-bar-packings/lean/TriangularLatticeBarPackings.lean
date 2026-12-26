import Mathlib.Data.Set.Card
import Mathlib.Data.Int.Interval
import Mathlib.Tactic
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Order.LiminfLimsup

/-!
# Maximal packings of bars on the triangular lattice: Lean proofs for AMR-2026-070

"The paper" is AMR-2026-070, `papers/triangular-lattice-bar-packings/paper.md` in the repository `discrete-notes`. As in the
paper, the cells are the points of `ℤ²` and the three directions are `v₁ = (1, 0)`, `v₂ = (0, 1)`, `v₃ = (1, 1)`. A window is a
set of `k` consecutive cells in one of the three directions (`bar k i x`). The definitions follow those of the Lean files of
AMR-2026-044 (`CubicLatticeBarPackings.lean`), with cubes replaced by squares and the three axis directions of `ℤ³` by the three
directions above.

Contents:
- Theorem 1 (a) of the paper (`theorem1_a`): `3k/(2k² + 1) ≤ t(k) ≤ 2k/(k² + 1)` for every `k ≥ 2`, and `t(2) = 2/3`
  (`t_two`). Here `t k` is the infimum of the densities of the periodic maximal packings (`t`); every periodic packing has a
  density (`periodic_density`).
- The lower bound holds for every maximal packing, periodic or not, as a lower density along squares with any fixed corner
  (`lower_bound`); in a square of `N × N` cells, `3kN² - 72k⁴N ≤ (2k² + 1) · count` (`lower_count`).
- The upper bound: a periodic maximal packing of density `2k/(k² + 1)` for every `k ≥ 2` (`prop9`), and the packings of the
  table of Section 7 for `k = 2, …, 6` (`table_two`, …, `table_six`), hence `t(3) ≤ 5/9`, `t(4) ≤ 4/9`, `t(5) ≤ 25/67` and
  `t(6) ≤ 10/31` (`table_bounds`).
- Corollary 4 for `k = 3` (`t_three`): `1/2 ≤ t(3) ≤ 5/9`; the lower bound again for every maximal packing (`lower_bound3`).
-/

namespace Bars070

open Finset

/-! ## Definitions -/

/-- A cell: a point of `ℤ²`. -/
abbrev Cell := ℤ × ℤ

/-- The three directions `v₁ = (1, 0)`, `v₂ = (0, 1)`, `v₃ = (1, 1)`. -/
def e : Fin 3 → Cell
  | 0 => (1, 0)
  | 1 => (0, 1)
  | 2 => (1, 1)

/-- The window of `k` cells in direction `i` with the first cell `x`. -/
def bar (k : ℕ) (i : Fin 3) (x : Cell) : Set Cell := {z | ∃ t : ℕ, t < k ∧ z = x + (t : ℤ) • e i}

/-- A window: a set of `k` consecutive cells in one of the three directions. -/
def IsBar (k : ℕ) (B : Set Cell) : Prop := ∃ i x, B = bar k i x

/-- A packing is a set of pairwise disjoint windows (its bars). -/
def IsPacking (k : ℕ) (P : Set (Set Cell)) : Prop := (∀ B ∈ P, IsBar k B) ∧ ∀ B ∈ P, ∀ B' ∈ P, B ≠ B' → Disjoint B B'

/-- A packing is maximal if every window meets a bar: each window that is not a bar meets a bar. -/
def IsMaximal (k : ℕ) (P : Set (Set Cell)) : Prop := ∀ B, IsBar k B → B ∉ P → ∃ B' ∈ P, ¬ Disjoint B B'

/-- The covered cells. -/
def covered (P : Set (Set Cell)) : Set Cell := ⋃₀ P

/-- The square of `N × N` cells with the corner `x`. -/
noncomputable def square (x : Cell) (N : ℕ) : Finset Cell := Finset.Ico x.1 (x.1 + N) ×ˢ Finset.Ico x.2 (x.2 + N)

open Classical in
/-- The number of covered cells in a square. -/
noncomputable def count (P : Set (Set Cell)) (x : Cell) (N : ℕ) : ℕ := ((square x N).filter (· ∈ covered P)).card

/-- The set `B`, moved by `t`. -/
def shift (t : Cell) (B : Set Cell) : Set Cell := {z | z - t ∈ B}

/-- A packing is invariant under the translation by `t`. -/
def Inv (P : Set (Set Cell)) (t : Cell) : Prop := ∀ B, shift t B ∈ P ↔ B ∈ P

/-- The determinant of two vectors. -/
def det2 (a b : Cell) : ℤ := a.1 * b.2 - a.2 * b.1

/-- A packing is periodic if it is invariant under two linearly independent translations. -/
def IsPeriodic (P : Set (Set Cell)) : Prop := ∃ a b : Cell, det2 a b ≠ 0 ∧ Inv P a ∧ Inv P b

/-- The density is `d`: the proportion of covered cells in the squares of `N × N` cells with a given corner tends to `d`. -/
def HasDensity (P : Set (Set Cell)) (d : ℝ) : Prop :=
  ∀ x, Filter.Tendsto (fun N : ℕ => (count P x N : ℝ) / (N : ℝ) ^ 2) Filter.atTop (nhds d)

/-- The proportion of covered cells in the square of `N × N` cells with the corner `x`. -/
noncomputable def ratio (P : Set (Set Cell)) (x : Cell) (N : ℕ) : ℝ := (count P x N : ℝ) / (N : ℝ) ^ 2

/-- The lower density: the lower limit of the proportion of covered cells. -/
noncomputable def lowerDensity (P : Set (Set Cell)) (x : Cell) : ℝ := Filter.liminf (ratio P x) Filter.atTop

/-! ## Tools -/

theorem sum_Ico_int (g : ℤ → ℤ) (a : ℤ) (N : ℕ) : ∑ x ∈ Ico a (a + N), g x = ∑ i ∈ range N, g (a + i) := by
  refine sum_nbij' (fun x => (x - a).toNat) (fun i => a + (i : ℕ)) ?_ ?_ ?_ ?_ ?_
  · intro x hx; rw [mem_Ico] at hx; exact mem_range.2 (by omega)
  · intro i hi; have := mem_range.1 hi; exact mem_Ico.2 (by omega)
  · intro x hx; rw [mem_Ico] at hx; omega
  · intro i _; simp
  · intro x hx; rw [mem_Ico] at hx; congr 1; omega

open Classical in
theorem count_eq (P : Set (Set Cell)) (x : Cell) (N : ℕ) :
    (count P x N : ℤ) = ∑ i ∈ range N, ∑ j ∈ range N, if (x.1 + i, x.2 + j) ∈ covered P then 1 else 0 := by
  unfold count square
  rw [card_filter]; push_cast
  rw [sum_product, sum_Ico_int]
  exact sum_congr rfl fun i _ => sum_Ico_int _ _ N

/-- The sum over a period of a periodic function does not depend on where it starts. -/
theorem block {L : ℕ} {g : ℤ → ℤ} (h : ∀ x, g (x + L) = g x) (a : ℤ) : ∑ j ∈ range L, g (a + j) = ∑ j ∈ range L, g (0 + j) := by
  have step : ∀ a : ℤ, ∑ j ∈ range L, g (a + 1 + j) = ∑ j ∈ range L, g (a + j) := fun a => by
    have h2 := sum_range_succ (fun j : ℕ => g (a + j)) L
    have h3 := sum_range_succ' (fun j : ℕ => g (a + j)) L
    have h4 : ∀ j : ℕ, g (a + ((j + 1 : ℕ) : ℤ)) = g (a + 1 + j) := fun j => by congr 1; push_cast; ring
    simp only [h4] at h3
    have h5 := h a
    simp only [Nat.cast_zero, add_zero] at h3
    linarith
  induction a using Int.induction_on with
  | zero => rfl
  | succ i ih => rw [step, ih]
  | pred i ih => rw [← ih, ← step (-(i : ℤ) - 1), sub_add_cancel]

/-- The sum over `N` consecutive places, compared with the mean over a period. -/
theorem mean {L : ℕ} {g : ℤ → ℤ} (hL : 0 < L) (h : ∀ x, g (x + L) = g x) {K : ℤ} (h0 : ∀ x, 0 ≤ g x) (h1 : ∀ x, g x ≤ K)
    (a : ℤ) (N : ℕ) : |(L : ℤ) * ∑ j ∈ range N, g (a + j) - N * ∑ j ∈ range L, g (0 + j)| ≤ K * L ^ 2 := by
  induction N using Nat.strong_induction_on with
  | _ N ih =>
    have bd : ∀ (b : ℤ) (n : ℕ), 0 ≤ ∑ j ∈ range n, g (b + j) ∧ ∑ j ∈ range n, g (b + j) ≤ n * K := fun b n =>
      ⟨sum_nonneg fun _ _ => h0 _, (sum_le_sum fun _ _ => h1 _).trans (by simp)⟩
    rcases lt_or_ge N L with hN | hN
    · have a1 := bd a N; have a2 := bd 0 L
      have hN' : (N : ℤ) ≤ L := by exact_mod_cast hN.le
      have hK : 0 ≤ K := (h0 0).trans (h1 0)
      have hL' : (0 : ℤ) ≤ L := by positivity
      have hN0 : (0 : ℤ) ≤ N := by positivity
      have b1 := mul_le_mul_of_nonneg_left a1.2 hL'
      have b2 := mul_le_mul_of_nonneg_left a2.2 hN0
      have b3 : (L : ℤ) * (N * K) ≤ K * L ^ 2 := by nlinarith [mul_nonneg hL' hK]
      have b4 := mul_nonneg hL' a1.1; have b5 := mul_nonneg hN0 a2.1
      rw [abs_le]; constructor <;> nlinarith
    · obtain ⟨n, rfl⟩ : ∃ n, N = n + L := ⟨N - L, by omega⟩
      have := ih n (by omega)
      rw [sum_range_add]
      have h3 : ∑ x ∈ range L, g (a + ((n + x : ℕ) : ℤ)) = ∑ j ∈ range L, g (0 + j) := by
        rw [← block h (a + n)]; exact sum_congr rfl fun j _ => by congr 1; push_cast; ring
      rw [h3]
      convert this using 2
      push_cast; ring

section Sq

variable {n : ℕ} {F : ℤ → ℤ → ℤ}

/-- The sum of a function on a square of side `N`, if the function is periodic with period `n` in each coordinate, compared
with its sum over a period. -/
theorem square_mean (hn : 0 < n) (p1 : ∀ x y, F (x + n) y = F x y) (p2 : ∀ x y, F x (y + n) = F x y)
    (h0 : ∀ x y, 0 ≤ F x y) (h1 : ∀ x y, F x y ≤ 1) (x0 y0 : ℤ) (N : ℕ) :
    |(n : ℤ) ^ 2 * (∑ i ∈ range N, ∑ j ∈ range N, F (x0 + i) (y0 + j))
      - (N : ℤ) ^ 2 * (∑ i ∈ range n, ∑ j ∈ range n, F (0 + i) (0 + j))| ≤ 2 * n ^ 3 * N := by
  set G : ℤ → ℤ := fun x => ∑ j ∈ range n, F x (0 + j) with hG
  have hn' : (0 : ℤ) ≤ n := by positivity
  have hN' : (0 : ℤ) ≤ N := by positivity
  have G0 : ∀ x, 0 ≤ G x := fun x => sum_nonneg fun _ _ => h0 _ _
  have G1 : ∀ x, G x ≤ n := fun x => (sum_le_sum fun _ _ => h1 _ _).trans (by simp)
  have Gp : ∀ x, G (x + n) = G x := fun x => by simp only [hG, p1]
  have E1 : |(n : ℤ) * (∑ i ∈ range N, ∑ j ∈ range N, F (x0 + i) (y0 + j)) - N * (∑ i ∈ range N, G (x0 + i))|
      ≤ N * (1 * n ^ 2) := by
    rw [mul_sum, mul_sum, ← sum_sub_distrib]
    refine (abs_sum_le_sum_abs _ _).trans ((sum_le_sum fun i _ => ?_).trans (by rw [sum_const, card_range, nsmul_eq_mul]))
    exact mean hn (fun y => p2 _ y) (fun _ => h0 _ _) (fun _ => h1 _ _) y0 N
  have E2 : |(n : ℤ) * (∑ i ∈ range N, G (x0 + i)) - N * (∑ i ∈ range n, G (0 + i))| ≤ n * n ^ 2 :=
    mean hn Gp G0 G1 x0 N
  have hB : (∑ i ∈ range n, ∑ j ∈ range n, F (0 + i) (0 + j)) = ∑ i ∈ range n, G (0 + i) := rfl
  rw [hB]
  set C := ∑ i ∈ range N, ∑ j ∈ range N, F (x0 + i) (y0 + j)
  set SG := ∑ i ∈ range N, G (x0 + i)
  set B := ∑ i ∈ range n, G (0 + i)
  have key : (n : ℤ) ^ 2 * C - N ^ 2 * B = n * (n * C - N * SG) + N * (n * SG - N * B) := by ring
  rw [key]
  have a1 := abs_le.1 E1; have a2 := abs_le.1 E2
  rw [abs_le]; constructor
  · nlinarith [mul_le_mul_of_nonneg_left a1.1 hn', mul_le_mul_of_nonneg_left a2.1 hN']
  · nlinarith [mul_le_mul_of_nonneg_left a1.2 hn', mul_le_mul_of_nonneg_left a2.2 hN']

/-- The sum over a period does not change if the period is moved. -/
theorem box_shift (p1 : ∀ x y, F (x + n) y = F x y) (p2 : ∀ x y, F x (y + n) = F x y) (s1 s2 : ℤ) :
    ∑ i ∈ range n, ∑ j ∈ range n, F (s1 + i) (s2 + j) = ∑ i ∈ range n, ∑ j ∈ range n, F (0 + i) (0 + j) := by
  have e2 : ∀ x, ∑ j ∈ range n, F x (s2 + j) = ∑ j ∈ range n, F x (0 + j) := fun x =>
    block (g := F x) (fun y => p2 x y) s2
  simp only [e2]
  exact block (g := fun x => ∑ j ∈ range n, F x (0 + j)) (fun x => by simp only [p1]) s1

end Sq

/-- An error of order `N` does not matter for the density. -/
theorem density_of_count {P : Set (Set Cell)} {q p K : ℤ} (hq : 0 < q)
    (h : ∀ x N, |q * count P x N - p * (N : ℤ) ^ 2| ≤ K * N) : HasDensity P (p / q) := fun x => by
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  rw [tendsto_iff_norm_sub_tendsto_zero]
  have lim : Filter.Tendsto (fun N : ℕ => ((K : ℝ) / q) / N) Filter.atTop (nhds 0) := tendsto_const_div_atTop_nhds_zero_nat _
  refine squeeze_zero' (Filter.Eventually.of_forall fun N => norm_nonneg _) ?_ lim
  filter_upwards [Filter.eventually_gt_atTop 0] with N hN
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have h1 : |(q : ℝ) * count P x N - p * (N : ℝ) ^ 2| ≤ K * N := by exact_mod_cast h x N
  have h2 : (count P x N : ℝ) / (N : ℝ) ^ 2 - p / q = (q * count P x N - p * (N : ℝ) ^ 2) / (q * (N : ℝ) ^ 2) := by
    field_simp
  rw [h2, Real.norm_eq_abs, abs_div, abs_of_pos (show (0 : ℝ) < q * (N : ℝ) ^ 2 by positivity), div_le_iff₀ (by positivity)]
  refine h1.trans (le_of_eq ?_)
  field_simp

/-- If every window contains a covered cell, the packing is maximal. -/
theorem maximal_of_meets {k : ℕ} {P : Set (Set Cell)} (h : ∀ B, IsBar k B → ∃ z ∈ B, z ∈ covered P) : IsMaximal k P := by
  intro B hB _
  obtain ⟨z, hz, B', hB', hzB'⟩ := h B hB
  exact ⟨B', hB', Set.not_disjoint_iff.2 ⟨z, hz, hzB'⟩⟩

/-- For a maximal packing every window contains a covered cell. -/
theorem meets {k : ℕ} {P : Set (Set Cell)} (hk : 1 ≤ k) (h : IsMaximal k P) {B : Set Cell} (hB : IsBar k B) :
    ∃ z ∈ B, z ∈ covered P := by
  by_cases hP : B ∈ P
  · obtain ⟨i, x, rfl⟩ := hB
    exact ⟨x, ⟨0, by omega, by simp⟩, _, hP, ⟨0, by omega, by simp⟩⟩
  · obtain ⟨B', hB', hd⟩ := h B hB hP
    obtain ⟨z, h1, h2⟩ := Set.not_disjoint_iff.1 hd
    exact ⟨z, h1, B', hB', h2⟩

/-! ## Packings given by residues

The cell `x` has the residue `a · x mod n`. Bars in direction `i` start at the cells whose residue lies in `S i`. -/

/-- The scalar product. -/
def dot (a x : Cell) : ℤ := a.1 * x.1 + a.2 * x.2

/-- The step of the residue along direction `i`: `a · vᵢ`. -/
def comp (a : Cell) : Fin 3 → ℤ
  | 0 => a.1
  | 1 => a.2
  | 2 => a.1 + a.2

theorem dot_add (a x y : Cell) : dot a (x + y) = dot a x + dot a y := by
  simp only [dot, Prod.fst_add, Prod.snd_add]; ring

theorem dot_bar (a x : Cell) (t : ℤ) (i : Fin 3) : dot a (x + t • e i) = dot a x + t * comp a i := by
  fin_cases i <;> simp [dot, e, comp] <;> ring

section Res

variable (k n : ℕ) (a : Cell) (S : Fin 3 → Finset ℤ)

/-- The packing given by residues. -/
def resP : Set (Set Cell) := {B | ∃ i x, B = bar k i x ∧ dot a x % n ∈ S i}

/-- The covered residues: `s, s + a_i, …, s + (k-1) a_i` modulo `n` for `s ∈ S i`. -/
def cov : Finset ℤ := Finset.univ.biUnion fun i : Fin 3 => (S i ×ˢ range k).image fun p => (p.1 + p.2 * comp a i) % n

/-- The finite conditions: the covered residues are all different, and for every residue `x` and every direction `i` one of
`x, x + a_i, …, x + (k-1) a_i` is covered. `unit` is a vector `u` with `a · u ≡ 1 (mod n)`. -/
structure Cond : Prop where
  two : 2 ≤ k
  pos : 0 < n
  red : ∀ i, ∀ s ∈ S i, s % n = s
  dist : ∀ i j, ∀ s ∈ S i, ∀ s' ∈ S j, ∀ t ∈ range k, ∀ t' ∈ range k,
    (s + t * comp a i) % n = (s' + t' * comp a j) % n → i = j ∧ s = s' ∧ t = t'
  line : ∀ i, ∀ x ∈ range n, ∃ t ∈ range k, ((x : ℤ) + t * comp a i) % n ∈ cov k n a S
  unit : ∃ u : Cell, (n : ℤ) ∣ dot a u - 1

variable {k n a S}

theorem mem_cov {i : Fin 3} {s : ℤ} (hs : s ∈ S i) {t : ℕ} (ht : t < k) : (s + t * comp a i) % n ∈ cov k n a S :=
  mem_biUnion.2 ⟨i, mem_univ _, mem_image.2 ⟨(s, t), mem_product.2 ⟨hs, mem_range.2 ht⟩, rfl⟩⟩

theorem cov_of_eq {i : Fin 3} {s : ℤ} (hs : s ∈ S i) {t : ℕ} (ht : t < k) {X : ℤ} (q : ℤ)
    (hX : X = s + t * comp a i + n * q) : X % n ∈ cov k n a S := by
  rw [hX, Int.add_mul_emod_self_left]; exact mem_cov hs ht

theorem res_packing (h : Cond k n a S) : IsPacking k (resP k n a S) := by
  refine ⟨?_, ?_⟩
  · rintro B ⟨i, x, rfl, -⟩; exact ⟨i, x, rfl⟩
  · rintro B ⟨i, x, rfl, hs⟩ B' ⟨j, y, rfl, hs'⟩ hne
    refine Set.disjoint_left.2 fun z ⟨t, ht, hz⟩ ⟨t', ht', hz'⟩ => hne ?_
    have e1 : (dot a x % n + t * comp a i) % n = (dot a y % n + t' * comp a j) % n := by
      rw [Int.emod_add_emod, Int.emod_add_emod, ← dot_bar, ← dot_bar, ← hz, ← hz']
    obtain ⟨rfl, -, rfl⟩ := h.dist i j _ hs _ hs' t (mem_range.2 ht) t' (mem_range.2 ht') e1
    have : x = y := by
      have := hz.symm.trans hz'
      exact add_right_cancel this
    rw [this]

/-- A cell is covered exactly if its residue is a covered residue. -/
theorem res_covered (h : Cond k n a S) (z : Cell) : z ∈ covered (resP k n a S) ↔ dot a z % n ∈ cov k n a S := by
  constructor
  · rintro ⟨B, ⟨i, x, rfl, hs⟩, t, ht, rfl⟩
    have := mem_cov (a := a) (n := n) hs ht
    rwa [Int.emod_add_emod, ← dot_bar] at this
  · intro hz
    obtain ⟨i, -, hi⟩ := mem_biUnion.1 hz
    obtain ⟨⟨s, t⟩, hp, he⟩ := mem_image.1 hi
    obtain ⟨hs, ht⟩ := mem_product.1 hp
    simp only at hs ht he
    refine ⟨bar k i (z - (t : ℤ) • e i), ⟨i, _, rfl, ?_⟩, t, mem_range.1 ht, by abel⟩
    have e1 : dot a (z - (t : ℤ) • e i) = dot a z - t * comp a i := by
      have := dot_bar a (z - (t : ℤ) • e i) t i
      rw [sub_add_cancel] at this; linarith
    rw [e1, ← Int.emod_sub_emod, ← he, Int.emod_sub_emod, add_sub_cancel_right, h.red i s hs]; exact hs

theorem res_meets (h : Cond k n a S) : ∀ B, IsBar k B → ∃ z ∈ B, z ∈ covered (resP k n a S) := by
  rintro B ⟨i, x, rfl⟩
  have hn : (0 : ℤ) < n := by exact_mod_cast h.pos
  have hx0 : 0 ≤ dot a x % n := Int.emod_nonneg _ hn.ne'
  have hx1 : dot a x % n < n := Int.emod_lt_of_pos _ hn
  obtain ⟨t, ht, hc⟩ := h.line i (dot a x % n).toNat (mem_range.2 (by omega))
  refine ⟨x + (t : ℤ) • e i, ⟨t, mem_range.1 ht, rfl⟩, (res_covered h _).2 ?_⟩
  rw [Int.toNat_of_nonneg hx0, Int.emod_add_emod] at hc
  rwa [dot_bar]

theorem res_maximal (h : Cond k n a S) : IsMaximal k (resP k n a S) := maximal_of_meets (res_meets h)

theorem shift_bar (t : Cell) (i : Fin 3) (x : Cell) : shift t (bar k i x) = bar k i (x + t) := by
  ext z
  simp only [shift, bar, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨j, hj, h⟩; exact ⟨j, hj, by rw [sub_eq_iff_eq_add.1 h]; abel⟩
  · rintro ⟨j, hj, h⟩; exact ⟨j, hj, by rw [h]; abel⟩

theorem res_inv {t : Cell} (ht : (n : ℤ) ∣ dot a t) : Inv (resP k n a S) t := by
  have key : ∀ t : Cell, (n : ℤ) ∣ dot a t → ∀ B ∈ resP k n a S, shift t B ∈ resP k n a S := by
    rintro t ⟨q, hq⟩ B ⟨i, x, rfl, hs⟩
    refine ⟨i, x + t, shift_bar t i x, ?_⟩
    rw [dot_add, hq, Int.add_mul_emod_self_left]; exact hs
  refine fun B => ⟨fun hB => ?_, key t ht B⟩
  have := key (-t) (by obtain ⟨q, hq⟩ := ht; exact ⟨-q, by simp only [dot, Prod.fst_neg, Prod.snd_neg] at hq ⊢; linarith⟩) _ hB
  convert this using 1
  ext z; simp [shift]

theorem res_periodic (h : Cond k n a S) : IsPeriodic (resP k n a S) := by
  have hn : (0 : ℤ) < n := by exact_mod_cast h.pos
  refine ⟨((n : ℤ), 0), (0, (n : ℤ)), ?_, res_inv ⟨a.1, ?_⟩, res_inv ⟨a.2, ?_⟩⟩
  · simp only [det2, mul_zero, sub_zero]; exact mul_ne_zero hn.ne' hn.ne'
  all_goals simp only [dot]; ring

/-- The indicator of the covered residues, as a function of the coordinates. -/
noncomputable def F (k n : ℕ) (a : Cell) (S : Fin 3 → Finset ℤ) (x y : ℤ) : ℤ :=
  if dot a (x, y) % n ∈ cov k n a S then 1 else 0

theorem F_period (x y : ℤ) : F k n a S (x + n) y = F k n a S x y ∧ F k n a S x (y + n) = F k n a S x y := by
  refine ⟨?_, ?_⟩ <;> unfold F <;> congr 2 <;> simp only [dot]
  · rw [show a.1 * (x + n) + a.2 * y = a.1 * x + a.2 * y + n * a.1 by ring, Int.add_mul_emod_self_left]
  · rw [show a.1 * x + a.2 * (y + n) = a.1 * x + a.2 * y + n * a.2 by ring, Int.add_mul_emod_self_left]

theorem cov_range {x : ℤ} (hn : 0 < n) (hx : x ∈ cov k n a S) : 0 ≤ x ∧ x < n := by
  obtain ⟨i, -, hi⟩ := mem_biUnion.1 hx
  obtain ⟨p, -, rfl⟩ := mem_image.1 hi
  have : (0 : ℤ) < n := by exact_mod_cast hn
  exact ⟨Int.emod_nonneg _ this.ne', Int.emod_lt_of_pos _ this⟩

/-- The sum over a period of the residues: every residue occurs `n` times. -/
theorem box_sum (h : Cond k n a S) :
    ∑ i ∈ range n, ∑ j ∈ range n, F k n a S (0 + i) (0 + j) = (n : ℤ) * (cov k n a S).card := by
  classical
  obtain ⟨u, q, hq⟩ := h.unit
  have hn : (0 : ℤ) < n := by exact_mod_cast h.pos
  set B := ∑ i ∈ range n, ∑ j ∈ range n, F k n a S (0 + i) (0 + j)
  have p1 := fun x y => (F_period (k := k) (n := n) (a := a) (S := S) x y).1
  have p2 := fun x y => (F_period (k := k) (n := n) (a := a) (S := S) x y).2
  set g : ℤ → ℤ := fun y => if y % n ∈ cov k n a S then 1 else 0 with hg
  have gp : ∀ y, g (y + n) = g y := fun y => by simp only [hg, Int.add_emod_right]
  have gp' : ∀ y r, g (y + n * r) = g y := fun y r => by simp only [hg, Int.add_mul_emod_self_left]
  have gsum : ∀ c : ℤ, ∑ t ∈ range n, g (c + t) = (cov k n a S).card := fun c => by
    rw [block gp c]
    simp only [hg, zero_add]
    have : ∀ t ∈ range n, (if (t : ℤ) % n ∈ cov k n a S then (1 : ℤ) else 0) = if (t : ℤ) ∈ cov k n a S then 1 else 0 :=
      fun t ht => by rw [Int.emod_eq_of_lt (by positivity) (by exact_mod_cast mem_range.1 ht)]
    rw [sum_congr rfl this, sum_boole]
    norm_cast
    refine card_bij (fun t _ => (t : ℤ)) (fun t ht => (mem_filter.1 ht).2) (fun t1 _ t2 _ e => by exact_mod_cast e) ?_
    intro x hx
    have := cov_range h.pos hx
    exact ⟨x.toNat, mem_filter.2 ⟨mem_range.2 (by omega), by rwa [Int.toNat_of_nonneg this.1]⟩, Int.toNat_of_nonneg this.1⟩
  have hshift : ∀ t : ℕ, ∑ i ∈ range n, ∑ j ∈ range n, F k n a S (t * u.1 + i) (t * u.2 + j) = B := fun t =>
    box_shift p1 p2 _ _
  have hF : ∀ (t i j : ℕ), F k n a S (t * u.1 + i) (t * u.2 + j) = g (dot a ((i : ℤ), (j : ℤ)) + t + n * (t * q)) :=
    fun t i j => by
      simp only [F, hg]
      congr 2
      have : dot a (t * u.1 + i, t * u.2 + j) = dot a ((i : ℤ), (j : ℤ)) + t * dot a u := by
        simp only [dot]; ring
      rw [this, show dot a u = 1 + n * q by linarith]; ring_nf
  have e1 : (n : ℤ) * B = ∑ i ∈ range n, ∑ j ∈ range n, ∑ t ∈ range n, F k n a S (t * u.1 + i) (t * u.2 + j) := by
    rw [show (n : ℤ) * B = ∑ t ∈ range n, B by rw [sum_const, card_range, nsmul_eq_mul]]
    rw [← sum_congr rfl fun t _ => hshift t]
    rw [sum_comm]; refine sum_congr rfl fun i _ => ?_
    rw [sum_comm]
  have e2 : ∀ i j : ℕ, ∑ t ∈ range n, F k n a S (t * u.1 + i) (t * u.2 + j) = (cov k n a S).card :=
    fun i j => by simp only [hF, gp', gsum]
  simp only [e2, sum_const, card_range, nsmul_eq_mul] at e1
  exact mul_left_cancel₀ hn.ne' (e1.trans (by ring))

theorem res_count (h : Cond k n a S) (x : Cell) (N : ℕ) :
    |(n : ℤ) * count (resP k n a S) x N - (cov k n a S).card * (N : ℤ) ^ 2| ≤ (2 * n ^ 2) * N := by
  classical
  have hn : (0 : ℤ) < n := by exact_mod_cast h.pos
  have p := fun x y => F_period (k := k) (n := n) (a := a) (S := S) x y
  have hc : (count (resP k n a S) x N : ℤ) = ∑ i ∈ range N, ∑ j ∈ range N, F k n a S (x.1 + i) (x.2 + j) := by
    rw [count_eq]
    refine sum_congr rfl fun i _ => sum_congr rfl fun j _ => ?_
    unfold F
    by_cases hz : (x.1 + i, x.2 + j) ∈ covered (resP k n a S)
    · rw [if_pos hz, if_pos ((res_covered h _).1 hz)]
    · rw [if_neg hz, if_neg (fun h' => hz ((res_covered h _).2 h'))]
  have hm := square_mean h.pos (fun x y => (p x y).1) (fun x y => (p x y).2)
    (fun x y => by unfold F; split_ifs <;> norm_num) (fun x y => by unfold F; split_ifs <;> norm_num) x.1 x.2 N
  rw [← hc, box_sum h] at hm
  have key : (n : ℤ) ^ 2 * count (resP k n a S) x N - N ^ 2 * (n * (cov k n a S).card)
      = n * (n * count (resP k n a S) x N - (cov k n a S).card * N ^ 2) := by ring
  rw [key, abs_mul, abs_of_pos hn] at hm
  have : (n : ℤ) * |(n : ℤ) * count (resP k n a S) x N - (cov k n a S).card * N ^ 2| ≤ n * (2 * n ^ 2 * N) := by
    linarith
  exact le_of_mul_le_mul_left this hn

theorem res_density (h : Cond k n a S) : HasDensity (resP k n a S) ((cov k n a S).card / n) := by
  have := density_of_count (P := resP k n a S) (q := n) (p := (cov k n a S).card) (K := 2 * n ^ 2)
    (by exact_mod_cast h.pos) (res_count h)
  push_cast at this; exact this

/-- A packing given by residues that satisfies the finite conditions is a periodic maximal packing whose density is the
proportion of covered residues. -/
theorem res_main (h : Cond k n a S) :
    IsPacking k (resP k n a S) ∧ IsMaximal k (resP k n a S) ∧ IsPeriodic (resP k n a S) ∧
      HasDensity (resP k n a S) ((cov k n a S).card / n) :=
  ⟨res_packing h, res_maximal h, res_periodic h, res_density h⟩

/-- The number of covered residues, when they are all different. -/
theorem card_cov (h : Cond k n a S) : (cov k n a S).card = ∑ i, (S i).card * k := by
  classical
  unfold cov
  rw [card_biUnion]
  · refine sum_congr rfl fun i _ => ?_
    rw [card_image_of_injOn, card_product, card_range]
    rintro ⟨s, t⟩ hst ⟨s', t'⟩ hst' heq
    simp only [coe_product, Set.mem_prod, mem_coe, mem_range] at hst hst'
    obtain ⟨-, rfl, rfl⟩ := h.dist i i s hst.1 s' hst'.1 t (mem_range.2 hst.2) t' (mem_range.2 hst'.2) heq
    rfl
  · intro i _ j _ hij
    apply Finset.disjoint_left.2
    intro v hv hv'
    obtain ⟨⟨s, t⟩, hst, rfl⟩ := mem_image.1 hv
    obtain ⟨⟨s', t'⟩, hst', he⟩ := mem_image.1 hv'
    rw [mem_product, mem_range] at hst hst'
    exact hij (h.dist j i s' hst'.1 s hst.1 t' (mem_range.2 hst'.2) t (mem_range.2 hst.2) he).1.symm

end Res

/-! ## The packings of the table of Section 7

The cell `(x, y)` has the residue `x + a y` modulo `n`; a bar is given by the residue of its first cell. -/

def S2 : Fin 3 → Finset ℤ := ![∅, {1, 4}, ∅]
def S3 : Fin 3 → Finset ℤ := ![{14}, {3, 23}, {6, 18}]
def S4 : Fin 3 → Finset ℤ := ![{22}, {3, 35}, {7, 28}]
def S5 : Fin 3 → Finset ℤ := ![{58}, {8, 29}, {34, 66}]
def S6 : Fin 3 → Finset ℤ := ![{77}, {5, 36}, {42, 87}]

theorem cond2 : Cond 2 6 (1, 4) S2 where
  two := by norm_num
  pos := by norm_num
  red := by decide +kernel
  dist := by decide +kernel
  line := by decide +kernel
  unit := ⟨(1, 0), by decide⟩

theorem cond3 : Cond 3 27 (1, 2) S3 where
  two := by norm_num
  pos := by norm_num
  red := by decide +kernel
  dist := by decide +kernel
  line := by decide +kernel
  unit := ⟨(1, 0), by decide⟩

theorem cond4 : Cond 4 45 (1, 3) S4 where
  two := by norm_num
  pos := by norm_num
  red := by decide +kernel
  dist := by decide +kernel
  line := by decide +kernel
  unit := ⟨(1, 0), by decide⟩

theorem cond5 : Cond 5 67 (1, 4) S5 where
  two := by norm_num
  pos := by norm_num
  red := by decide +kernel
  dist := by decide +kernel
  line := by decide +kernel
  unit := ⟨(1, 0), by decide⟩

theorem cond6 : Cond 6 93 (1, 5) S6 where
  two := by norm_num
  pos := by norm_num
  red := by decide +kernel
  dist := by decide +kernel
  line := by decide +kernel
  unit := ⟨(1, 0), by decide⟩

theorem card2 : (cov 2 6 (1, 4) S2).card = 4 := by decide +kernel
theorem card3 : (cov 3 27 (1, 2) S3).card = 15 := by decide +kernel
theorem card4 : (cov 4 45 (1, 3) S4).card = 20 := by decide +kernel
theorem card5 : (cov 5 67 (1, 4) S5).card = 25 := by decide +kernel
theorem card6 : (cov 6 93 (1, 5) S6).card = 30 := by decide +kernel

/-- The table of Section 7, `k = 2`: a periodic maximal packing with density `2/3`. -/
theorem table_two : ∃ P, IsPacking 2 P ∧ IsMaximal 2 P ∧ IsPeriodic P ∧ HasDensity P (2 / 3) := by
  obtain ⟨h1, h2, h3, h4⟩ := res_main cond2
  refine ⟨_, h1, h2, h3, ?_⟩
  rw [card2] at h4; convert h4 using 1; norm_num

/-- The table of Section 7, `k = 3`: density `5/9`. -/
theorem table_three : ∃ P, IsPacking 3 P ∧ IsMaximal 3 P ∧ IsPeriodic P ∧ HasDensity P (5 / 9) := by
  obtain ⟨h1, h2, h3, h4⟩ := res_main cond3
  refine ⟨_, h1, h2, h3, ?_⟩
  rw [card3] at h4; convert h4 using 1; norm_num

/-- The table of Section 7, `k = 4`: density `4/9`. -/
theorem table_four : ∃ P, IsPacking 4 P ∧ IsMaximal 4 P ∧ IsPeriodic P ∧ HasDensity P (4 / 9) := by
  obtain ⟨h1, h2, h3, h4⟩ := res_main cond4
  refine ⟨_, h1, h2, h3, ?_⟩
  rw [card4] at h4; convert h4 using 1; norm_num

/-- The table of Section 7, `k = 5`: density `25/67`. -/
theorem table_five : ∃ P, IsPacking 5 P ∧ IsMaximal 5 P ∧ IsPeriodic P ∧ HasDensity P (25 / 67) := by
  obtain ⟨h1, h2, h3, h4⟩ := res_main cond5
  refine ⟨_, h1, h2, h3, ?_⟩
  rw [card5] at h4; convert h4 using 1; norm_num

/-- The table of Section 7, `k = 6`: density `10/31`. -/
theorem table_six : ∃ P, IsPacking 6 P ∧ IsMaximal 6 P ∧ IsPeriodic P ∧ HasDensity P (10 / 31) := by
  obtain ⟨h1, h2, h3, h4⟩ := res_main cond6
  refine ⟨_, h1, h2, h3, ?_⟩
  rw [card6] at h4; convert h4 using 1; norm_num

/-! ## Proposition 9: a packing of density `2k/(k² + 1)` for every `k`

The cell `(x, y)` has the residue `x + k y` modulo `n = k² + 1`, so the three directions have the steps `1`, `k` and `k + 1`.
Bars in direction `v₁` start at the residue `0` and cover `0, …, k - 1`; bars in direction `v₂` start at the residue `k` and cover
`k, 2k, …, k²`. These are the two residue bars of the proof of Proposition 9, read with another linear map (there the steps are
`1, k - 1, k`). -/

/-- The residues of the general packing, by direction. -/
def SG (k : ℕ) : Fin 3 → Finset ℤ := ![{0}, {(k : ℤ)}, ∅]

theorem fin3_cases (i : Fin 3) : i = 0 ∨ i = 1 ∨ i = 2 := by fin_cases i <;> simp

section General

variable {k : ℕ}

theorem gen_line (hk : 2 ≤ k) (i : Fin 3) {x : ℕ} (hx : x < k ^ 2 + 1) :
    ∃ t ∈ range k, ((x : ℤ) + t * comp ((1 : ℤ), (k : ℤ)) i) % ((k ^ 2 + 1 : ℕ) : ℤ) ∈
      cov k (k ^ 2 + 1) ((1 : ℤ), (k : ℤ)) (SG k) := by
  have hxq := Nat.div_add_mod x k
  have hr := Nat.mod_lt x (by omega : 0 < k)
  have hq : x / k ≤ k := Nat.div_le_of_le_mul (by rw [sq] at hx; omega)
  generalize x / k = q at hxq hq
  generalize x % k = r at hxq hr
  have hxZ : (x : ℤ) = k * q + r := by exact_mod_cast hxq.symm
  have m0 : (0 : ℤ) ∈ SG k 0 := by simp [SG]
  have m1 : (k : ℤ) ∈ SG k 1 := by simp [SG]
  rcases Nat.eq_zero_or_pos q with hq0 | hq0
  · -- `x = r < k` is covered
    refine ⟨0, mem_range.2 (by omega), cov_of_eq m0 hr 0 ?_⟩
    have : (q : ℤ) = 0 := by exact_mod_cast hq0
    rcases fin3_cases i with rfl | rfl | rfl <;> simp only [comp] <;> push_cast <;>
      linear_combination hxZ + (k : ℤ) * this
  · rcases Nat.eq_zero_or_pos r with hr0 | hr0
    · -- `x = qk` with `1 ≤ q ≤ k` is covered
      obtain ⟨q', hq'⟩ : ∃ q', q = q' + 1 := ⟨q - 1, by omega⟩
      have hqZ : (q : ℤ) = q' + 1 := by exact_mod_cast hq'
      have hr0Z : (r : ℤ) = 0 := by exact_mod_cast hr0
      refine ⟨0, mem_range.2 (by omega), cov_of_eq m1 (t := q') (by omega) 0 ?_⟩
      rcases fin3_cases i with rfl | rfl | rfl <;> simp only [comp] <;> push_cast <;>
        linear_combination hxZ + (k : ℤ) * hqZ + hr0Z
    · -- `x = qk + r` with `1 ≤ q, r ≤ k - 1`
      have hqk : q < k := by
        by_contra hc
        have h1 := Nat.mul_le_mul_left k (not_lt.1 hc)
        rw [sq] at hx
        omega
      rcases fin3_cases i with rfl | rfl | rfl
      · -- step `1`: after `k - r` steps the residue is `(q + 1) k`
        obtain ⟨t, ht⟩ : ∃ t, k = r + t := ⟨k - r, by omega⟩
        have htZ : (k : ℤ) = r + t := by exact_mod_cast ht
        refine ⟨t, mem_range.2 (by omega), cov_of_eq m1 (t := q) hqk 0 ?_⟩
        simp only [comp]; push_cast; linear_combination hxZ - htZ
      · -- step `k`: after `k - q` steps the residue is `k² + r ≡ r - 1`
        obtain ⟨t, ht⟩ : ∃ t, k = q + t := ⟨k - q, by omega⟩
        obtain ⟨r', hr'⟩ : ∃ r', r = r' + 1 := ⟨r - 1, by omega⟩
        have htZ : (k : ℤ) = q + t := by exact_mod_cast ht
        have hrZ : (r : ℤ) = r' + 1 := by exact_mod_cast hr'
        refine ⟨t, mem_range.2 (by omega), cov_of_eq m0 (t := r') (by omega) 1 ?_⟩
        simp only [comp]; push_cast; linear_combination hxZ + hrZ - (k : ℤ) * htZ
      · -- step `k + 1`
        rcases le_or_gt r q with hrq | hrq
        · -- after `k - q` steps the residue is `k² + r + k - q ≡ r + k - q - 1`
          obtain ⟨t, ht⟩ : ∃ t, k = q + t := ⟨k - q, by omega⟩
          obtain ⟨w, hw⟩ : ∃ w, r + t = w + 1 := ⟨r + t - 1, by omega⟩
          have htZ : (k : ℤ) = q + t := by exact_mod_cast ht
          have hwZ : (r : ℤ) + t = w + 1 := by exact_mod_cast hw
          refine ⟨t, mem_range.2 (by omega), cov_of_eq m0 (t := w) (by omega) 1 ?_⟩
          simp only [comp]; push_cast; linear_combination hxZ + hwZ - (k : ℤ) * htZ
        · -- after `k - r` steps the residue is `(q + k - r + 1) k`
          obtain ⟨t, ht⟩ : ∃ t, k = r + t := ⟨k - r, by omega⟩
          have htZ : (k : ℤ) = r + t := by exact_mod_cast ht
          refine ⟨t, mem_range.2 (by omega), cov_of_eq m1 (t := q + t) (by omega) 0 ?_⟩
          simp only [comp]; push_cast; linear_combination hxZ - htZ

theorem gen_val0 {t : ℕ} (ht : t < k) : ((0 : ℤ) + t * 1) % ((k ^ 2 + 1 : ℕ) : ℤ) = t := by
  have h1 : (t : ℤ) + 1 ≤ k := by exact_mod_cast ht
  rw [zero_add, mul_one]
  apply Int.emod_eq_of_lt (by positivity)
  push_cast; nlinarith

theorem gen_val1 {t : ℕ} (ht : t < k) : ((k : ℤ) + t * k) % ((k ^ 2 + 1 : ℕ) : ℤ) = k + t * k := by
  have h1 : (t : ℤ) + 1 ≤ k := by exact_mod_cast ht
  have h2 := mul_le_mul_of_nonneg_right h1 (by positivity : (0 : ℤ) ≤ k)
  apply Int.emod_eq_of_lt (by positivity)
  push_cast; nlinarith

theorem gen_dist (hk : 2 ≤ k) : ∀ i j, ∀ s ∈ SG k i, ∀ s' ∈ SG k j, ∀ t ∈ range k, ∀ t' ∈ range k,
    (s + t * comp ((1 : ℤ), (k : ℤ)) i) % ((k ^ 2 + 1 : ℕ) : ℤ) =
      (s' + t' * comp ((1 : ℤ), (k : ℤ)) j) % ((k ^ 2 + 1 : ℕ) : ℤ) → i = j ∧ s = s' ∧ t = t' := by
  intro i j s hs s' hs' t ht t' ht' h
  rw [mem_range] at ht ht'
  have hk0 : (0 : ℤ) < k := by exact_mod_cast (by omega : 0 < k)
  have h0 : (0 : ℤ) ≤ t * k := by positivity
  have h0' : (0 : ℤ) ≤ t' * k := by positivity
  have hlt : (t : ℤ) < k := by exact_mod_cast ht
  have hlt' : (t' : ℤ) < k := by exact_mod_cast ht'
  rcases fin3_cases i with rfl | rfl | rfl <;> rcases fin3_cases j with rfl | rfl | rfl <;>
    simp [SG] at hs hs' <;> subst hs hs' <;> simp only [comp] at h
  · rw [gen_val0 ht, gen_val0 ht'] at h
    exact ⟨rfl, rfl, by exact_mod_cast h⟩
  · rw [gen_val0 ht, gen_val1 ht'] at h
    exfalso; linarith
  · rw [gen_val1 ht, gen_val0 ht'] at h
    exfalso; linarith
  · rw [gen_val1 ht, gen_val1 ht'] at h
    have h3 : (t : ℤ) * k = t' * k := by linarith
    exact ⟨rfl, rfl, by exact_mod_cast mul_right_cancel₀ hk0.ne' h3⟩

theorem gen_cond (hk : 2 ≤ k) : Cond k (k ^ 2 + 1) ((1 : ℤ), (k : ℤ)) (SG k) where
  two := hk
  pos := by positivity
  red := by
    intro i s hs
    rcases fin3_cases i with rfl | rfl | rfl <;> simp [SG] at hs <;> subst hs
    · simp
    · apply Int.emod_eq_of_lt (by positivity)
      push_cast; nlinarith
  dist := gen_dist hk
  line := fun i x hx => gen_line hk i (mem_range.1 hx)
  unit := ⟨(1, 0), by simp [dot]⟩

/-- **Proposition 9 of AMR-2026-070**: for every `k ≥ 2` there is a periodic maximal packing of density `2k/(k² + 1)`. -/
theorem prop9 (hk : 2 ≤ k) :
    ∃ P, IsPacking k P ∧ IsMaximal k P ∧ IsPeriodic P ∧ HasDensity P (2 * k / (k ^ 2 + 1)) := by
  obtain ⟨h1, h2, h3, h4⟩ := res_main (gen_cond hk)
  refine ⟨_, h1, h2, h3, ?_⟩
  have hc : (cov k (k ^ 2 + 1) ((1 : ℤ), (k : ℤ)) (SG k)).card = 2 * k := by
    rw [card_cov (gen_cond hk), Fin.sum_univ_three]
    simp [SG]; ring
  rw [hc] at h4
  convert h4 using 1
  push_cast; ring

end General

/-! ## The lower bound `3k/(2k² + 1)`

The paper proves it with Lemma 2 and Corollary 4: in a periodic maximal packing, every side of every bar has at least two
contacts, each of deficiency `k - 1`. Here the same counting is done in a square of `N × N` cells, with an error of order `N`,
and for every maximal packing.

For a direction `i`, an *obstacle* (`Ob`) is the first cell of a bar in direction `i` or a cell of a bar in another direction.
Every empty cell is followed in direction `i`, within `k - 1` steps, by an obstacle whose preceding cell is empty (`point`). An
obstacle whose preceding cell is covered is a *contact* (`Ct`). A bar in direction `u` has, on its two sides, at least four
exits that are contacts (`bar_four`): this is the argument of Corollary 4. Each contact is counted at most twice in this way. -/

/-- The sum of `f` over the square of `N × N` cells with the corner `x`. -/
def QS (x : Cell) (N : ℕ) (f : Cell → ℤ) : ℤ := ∑ i ∈ range N, ∑ j ∈ range N, f (x.1 + i, x.2 + j)

section QSSums

variable {x : Cell} {N : ℕ}

theorem QS_add (f g : Cell → ℤ) : QS x N (fun p => f p + g p) = QS x N f + QS x N g := by
  simp only [QS, sum_add_distrib]

theorem QS_sub (f g : Cell → ℤ) : QS x N (fun p => f p - g p) = QS x N f - QS x N g := by
  simp only [QS, sum_sub_distrib]

theorem QS_mul (c : ℤ) (f : Cell → ℤ) : QS x N (fun p => c * f p) = c * QS x N f := by
  simp only [QS, mul_sum]

theorem QS_const (c : ℤ) : QS x N (fun _ => c) = c * N ^ 2 := by
  simp only [QS, sum_const, card_range, nsmul_eq_mul]; ring

theorem QS_le {f g : Cell → ℤ} (h : ∀ p, f p ≤ g p) : QS x N f ≤ QS x N g :=
  sum_le_sum fun _ _ => sum_le_sum fun _ _ => h _

theorem QS_sum {ι : Type*} (s : Finset ι) (f : ι → Cell → ℤ) :
    QS x N (fun p => ∑ j ∈ s, f j p) = ∑ j ∈ s, QS x N (f j) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [QS]
  | @insert a s h ih =>
    simp only [sum_insert h]
    rw [QS_add (f a) (fun p => ∑ j ∈ s, f j p), ih]

theorem abs_sum_le {s : Finset ℕ} {f : ℕ → ℤ} {M : ℤ} (h : ∀ i, |f i| ≤ M) : |∑ i ∈ s, f i| ≤ s.card * M :=
  (abs_sum_le_sum_abs _ _).trans ((sum_le_sum fun i _ => h i).trans (by rw [sum_const, nsmul_eq_mul]))

/-- Moving by `s` changes a sum along a line by at most `2sM`. -/
theorem shift1 {g : ℤ → ℤ} {M : ℤ} (hg : ∀ t, |g t| ≤ M) (a : ℤ) (N s : ℕ) :
    |∑ i ∈ range N, (g (a + i + s) - g (a + i))| ≤ 2 * s * M := by
  induction s with
  | zero => simp
  | succ s ih =>
    have e1 : ∑ i ∈ range N, (g (a + i + ((s + 1 : ℕ) : ℤ)) - g (a + i)) =
        ∑ i ∈ range N, (g (a + ((i + 1 : ℕ) : ℤ) + s) - g (a + i + s)) + ∑ i ∈ range N, (g (a + i + s) - g (a + i)) := by
      rw [← sum_add_distrib]
      refine sum_congr rfl fun i _ => ?_
      rw [show a + ((i + 1 : ℕ) : ℤ) + s = a + i + ((s + 1 : ℕ) : ℤ) by push_cast; ring]
      ring
    have e2 := sum_range_sub (fun i : ℕ => g (a + i + s)) N
    beta_reduce at e2
    rw [e1, e2]
    rw [abs_le]; push_cast
    have h1 := abs_le.1 (hg (a + N + s)); have h2 := abs_le.1 (hg (a + 0 + s)); have h3 := abs_le.1 ih
    constructor <;> linarith

theorem QS_shift0 (s : ℕ) {f : Cell → ℤ} {M : ℤ} (hf : ∀ p, |f p| ≤ M) :
    |QS x N (fun p => f (p + (s : ℤ) • e 0)) - QS x N f| ≤ 2 * s * M * N := by
  have hN : ((range N).card : ℤ) * (2 * s * M) = 2 * s * M * N := by rw [card_range]; ring
  unfold QS
  rw [← sum_sub_distrib]; simp_rw [← sum_sub_distrib]
  simp only [e, Prod.smul_mk, smul_eq_mul, mul_one, mul_zero, Prod.mk_add_mk, add_zero]
  rw [← hN, sum_comm]
  exact abs_sum_le fun j => shift1 (fun t => hf (t, _)) _ _ _

theorem QS_shift1 (s : ℕ) {f : Cell → ℤ} {M : ℤ} (hf : ∀ p, |f p| ≤ M) :
    |QS x N (fun p => f (p + (s : ℤ) • e 1)) - QS x N f| ≤ 2 * s * M * N := by
  have hN : ((range N).card : ℤ) * (2 * s * M) = 2 * s * M * N := by rw [card_range]; ring
  unfold QS
  rw [← sum_sub_distrib]; simp_rw [← sum_sub_distrib]
  simp only [e, Prod.smul_mk, smul_eq_mul, mul_one, mul_zero, Prod.mk_add_mk, add_zero]
  rw [← hN]
  exact abs_sum_le fun i => shift1 (fun t => hf (_, t)) _ _ _

theorem QS_shift2 (s : ℕ) {f : Cell → ℤ} {M : ℤ} (hf : ∀ p, |f p| ≤ M) :
    |QS x N (fun p => f (p + (s : ℤ) • e 2)) - QS x N f| ≤ 4 * s * M * N := by
  have h1 := QS_shift0 (x := x) (N := N) s (f := fun p => f (p + (s : ℤ) • e 1)) (fun p => hf _)
  have h2 := QS_shift1 (x := x) (N := N) s hf
  beta_reduce at h1
  have e3 : (fun p => f (p + (s : ℤ) • e 2)) = (fun p => f (p + (s : ℤ) • e 0 + (s : ℤ) • e 1)) := by
    funext p; congr 1; ext <;> simp [e]
  rw [e3]
  have a1 := abs_le.1 h1; have a2 := abs_le.1 h2
  rw [abs_le]; constructor <;> linarith

/-- Moving by `s` cells in one of the three directions changes a sum over a square by at most `4sMN`. -/
theorem QS_shift (i : Fin 3) (s : ℕ) {f : Cell → ℤ} {M : ℤ} (hf : ∀ p, |f p| ≤ M) :
    |QS x N (fun p => f (p + (s : ℤ) • e i)) - QS x N f| ≤ 4 * s * M * N := by
  have hM : 0 ≤ M := (abs_nonneg _).trans (hf 0)
  have hsMN : 0 ≤ 2 * (s : ℤ) * M * N := mul_nonneg (mul_nonneg (by positivity) hM) (by positivity)
  fin_cases i
  · exact (QS_shift0 s hf).trans (by linarith)
  · exact (QS_shift1 s hf).trans (by linarith)
  · exact QS_shift2 s hf

theorem QS_shift_neg (i : Fin 3) (s : ℕ) {f : Cell → ℤ} {M : ℤ} (hf : ∀ p, |f p| ≤ M) :
    |QS x N (fun p => f (p - (s : ℤ) • e i)) - QS x N f| ≤ 4 * s * M * N := by
  have := QS_shift (x := x) (N := N) i s (f := fun p => f (p - (s : ℤ) • e i)) (fun p => hf _)
  simp only [add_sub_cancel_right] at this
  rw [abs_sub_comm]; exact this

end QSSums

section Lower

variable {k : ℕ} {P : Set (Set Cell)}

open Classical in
/-- The indicator of the bars of the packing in direction `i` with the first cell `p`. -/
noncomputable def St (P : Set (Set Cell)) (k : ℕ) (i : Fin 3) (p : Cell) : ℤ := if bar k i p ∈ P then 1 else 0

/-- The indicator of the cells covered by a bar in direction `i`. -/
noncomputable def Ci (P : Set (Set Cell)) (k : ℕ) (i : Fin 3) (p : Cell) : ℤ :=
  ∑ t ∈ range k, St P k i (p - (t : ℤ) • e i)

open Classical in
/-- The indicator of the covered cells. -/
noncomputable def Cc (P : Set (Set Cell)) (p : Cell) : ℤ := if p ∈ covered P then 1 else 0

/-- The indicator of the obstacles on a line in direction `i`: the first cell of a bar in direction `i`, and every cell of a bar
in another direction. -/
noncomputable def Ob (P : Set (Set Cell)) (k : ℕ) (i : Fin 3) (p : Cell) : ℤ := St P k i p + Cc P p - Ci P k i p

/-- An obstacle whose preceding cell in direction `i` is empty: the end of a gap. -/
noncomputable def Gp (P : Set (Set Cell)) (k : ℕ) (i : Fin 3) (p : Cell) : ℤ := Ob P k i p * (1 - Cc P (p - e i))

/-- An obstacle whose preceding cell in direction `i` is covered: a contact of two bars. -/
noncomputable def Ct (P : Set (Set Cell)) (k : ℕ) (i : Fin 3) (p : Cell) : ℤ := Ob P k i p * Cc P (p - e i)

/-- The contacts at the cell `p`, in the six directions `±vᵢ`. -/
noncomputable def W (P : Set (Set Cell)) (k : ℕ) (p : Cell) : ℤ := ∑ i : Fin 3, (Ct P k i (p + e i) + Ct P k i p)

/-- The contacts at the cell `p` in the four directions other than `±u`: for a cell of a bar in direction `u`, the contacts
of the exits on the two sides of the bar. -/
noncomputable def Z (P : Set (Set Cell)) (k : ℕ) (u : Fin 3) (p : Cell) : ℤ := W P k p - (Ct P k u (p + e u) + Ct P k u p)

theorem St01 (i : Fin 3) (p : Cell) : 0 ≤ St P k i p ∧ St P k i p ≤ 1 := by unfold St; split_ifs <;> norm_num

theorem Cc01 (p : Cell) : 0 ≤ Cc P p ∧ Cc P p ≤ 1 := by unfold Cc; split_ifs <;> norm_num

theorem Ci_nonneg (i : Fin 3) (p : Cell) : 0 ≤ Ci P k i p := sum_nonneg fun _ _ => (St01 _ _).1

theorem count_QS (P : Set (Set Cell)) (x : Cell) (N : ℕ) : (count P x N : ℤ) = QS x N (Cc P) := by
  rw [count_eq]; rfl

theorem barm_inj (hk : 2 ≤ k) {i j : Fin 3} {a b : Cell} (h : bar k i a = bar k j b) : i = j ∧ a = b := by
  have ha : a ∈ bar k i a := ⟨0, by omega, by simp⟩
  have ha' : a + e i ∈ bar k i a := ⟨1, by omega, by simp⟩
  have hb : b ∈ bar k j b := ⟨0, by omega, by simp⟩
  rw [h] at ha ha'
  rw [← h] at hb
  obtain ⟨s1, -, h1⟩ := ha
  obtain ⟨s2, -, h2⟩ := ha'
  obtain ⟨s3, -, h3⟩ := hb
  obtain ⟨a1, a2⟩ := a
  obtain ⟨b1, b2⟩ := b
  fin_cases i <;> fin_cases j <;> simp [e, Prod.ext_iff] at h1 h2 h3 ⊢ <;> omega

theorem pair_eqm (hP : IsPacking k P) {B1 B2 : Set Cell} (h1 : B1 ∈ P) (h2 : B2 ∈ P) {p : Cell} (p1 : p ∈ B1)
    (p2 : p ∈ B2) : B1 = B2 := by
  by_contra hne
  exact Set.disjoint_left.1 (hP.2 _ h1 _ h2 hne) p1 p2

theorem mem_start (i : Fin 3) (p : Cell) {t : ℕ} (ht : t < k) : p ∈ bar k i (p - (t : ℤ) • e i) :=
  ⟨t, ht, (sub_add_cancel _ _).symm⟩

/-- Every covered cell lies in exactly one bar of the packing. -/
theorem cover_eq (hk : 2 ≤ k) (hP : IsPacking k P) (p : Cell) : ∑ j : Fin 3, Ci P k j p = Cc P p := by
  classical
  simp only [Ci, St]
  rw [← sum_product', sum_boole]
  by_cases hp : p ∈ covered P
  · rw [show Cc P p = 1 by unfold Cc; rw [if_pos hp]]
    obtain ⟨B, hB, hpB⟩ := hp
    obtain ⟨j, b, rfl⟩ := hP.1 B hB
    obtain ⟨t, ht, hpt⟩ := hpB
    have hb : b = p - (t : ℤ) • e j := eq_sub_of_add_eq hpt.symm
    have hc : ((univ ×ˢ range k).filter (fun q : Fin 3 × ℕ => bar k q.1 (p - (q.2 : ℤ) • e q.1) ∈ P)).card = 1 := by
      apply le_antisymm
      · apply card_le_one.2
        rintro ⟨j1, t1⟩ h1 ⟨j2, t2⟩ h2
        simp only [mem_filter, mem_product, mem_univ, mem_range, true_and] at h1 h2
        have h3 := pair_eqm hP h1.2 h2.2 (mem_start j1 p h1.1) (mem_start j2 p h2.1)
        obtain ⟨rfl, h4⟩ := barm_inj hk h3
        have h5 : (t1 : ℤ) • e j1 = (t2 : ℤ) • e j1 := sub_right_injective h4
        have h6 : t1 = t2 := by fin_cases j1 <;> simp [e] at h5 <;> omega
        rw [h6]
      · apply card_pos.2
        refine ⟨(j, t), ?_⟩
        simp only [mem_filter, mem_product, mem_univ, mem_range, true_and]
        exact ⟨ht, by rw [← hb]; exact hB⟩
    rw [hc]; norm_num
  · rw [show Cc P p = 0 by unfold Cc; rw [if_neg hp]]
    rw [Nat.cast_eq_zero, card_eq_zero, filter_eq_empty_iff]
    rintro ⟨j, t⟩ h h'
    simp only [mem_product, mem_univ, mem_range, true_and] at h
    exact hp ⟨_, h', mem_start j p h⟩

theorem Ci_le_Cc (hk : 2 ≤ k) (hP : IsPacking k P) (i : Fin 3) (p : Cell) : Ci P k i p ≤ Cc P p := by
  rw [← cover_eq hk hP p]
  exact single_le_sum (f := fun j => Ci P k j p) (fun j _ => Ci_nonneg j p) (mem_univ i)

theorem Ob01 (hk : 2 ≤ k) (hP : IsPacking k P) (i : Fin 3) (p : Cell) : 0 ≤ Ob P k i p ∧ Ob P k i p ≤ 2 := by
  unfold Ob
  have := St01 (P := P) (k := k) i p; have := Cc01 (P := P) p
  have := Ci_nonneg (P := P) (k := k) i p; have := Ci_le_Cc hk hP i p
  constructor <;> linarith

theorem Gp_bounds (hk : 2 ≤ k) (hP : IsPacking k P) (i : Fin 3) (p : Cell) : 0 ≤ Gp P k i p ∧ Gp P k i p ≤ 2 := by
  have h1 := Ob01 hk hP i p; have h2 := Cc01 (P := P) (p - e i)
  unfold Gp; constructor <;> nlinarith

theorem Ct_bounds (hk : 2 ≤ k) (hP : IsPacking k P) (i : Fin 3) (p : Cell) : 0 ≤ Ct P k i p ∧ Ct P k i p ≤ 2 := by
  have h1 := Ob01 hk hP i p; have h2 := Cc01 (P := P) (p - e i)
  unfold Ct; constructor <;> nlinarith

/-- On a line in direction `i`, an empty cell is followed within `k - 1` steps by an obstacle whose preceding cell is empty. -/
theorem point (hk : 2 ≤ k) (hP : IsPacking k P) (hmax : IsMaximal k P) (i : Fin 3) (p : Cell) :
    1 - Cc P p ≤ ∑ j ∈ Ico 1 k, Gp P k i (p + (j : ℤ) • e i) := by
  classical
  by_cases hp : p ∈ covered P
  · rw [show Cc P p = 1 by unfold Cc; rw [if_pos hp], sub_self]
    exact sum_nonneg fun j _ => (Gp_bounds hk hP i _).1
  · obtain ⟨z, ⟨t, ht, hz⟩, hzc⟩ := meets (by omega) hmax (B := bar k i p) ⟨i, p, rfl⟩
    have hex : ∃ j : ℕ, 1 ≤ j ∧ j < k ∧ p + (j : ℤ) • e i ∈ covered P := by
      refine ⟨t, ?_, ht, by rw [← hz]; exact hzc⟩
      rcases Nat.eq_zero_or_pos t with h0 | h0
      · subst h0; exfalso; apply hp; rw [hz] at hzc; simpa using hzc
      · exact h0
    obtain ⟨hk1, hkm, hkc⟩ := Nat.find_spec hex
    have hmin : ∀ j : ℕ, 1 ≤ j → j < Nat.find hex → p + (j : ℤ) • e i ∉ covered P :=
      fun j h1 h2 hc => Nat.find_min hex h2 ⟨h1, by omega, hc⟩
    have hprev : p + (Nat.find hex : ℤ) • e i - e i ∉ covered P := by
      have hq : p + (Nat.find hex : ℤ) • e i - e i = p + ((Nat.find hex - 1 : ℕ) : ℤ) • e i := by
        rw [Nat.cast_sub hk1, Nat.cast_one, sub_smul, one_smul]; abel
      rw [hq]
      rcases Nat.lt_or_ge 1 (Nat.find hex) with hk2 | hk2
      · exact hmin (Nat.find hex - 1) (by omega) (by omega)
      · rw [show Nat.find hex - 1 = 0 by omega]; simpa using hp
    have hCq : Cc P (p + (Nat.find hex : ℤ) • e i) = 1 := by unfold Cc; rw [if_pos hkc]
    have h1 : 1 ≤ Ob P k i (p + (Nat.find hex : ℤ) • e i) := by
      unfold Ob
      rw [hCq]
      rcases (show Ci P k i (p + (Nat.find hex : ℤ) • e i) = 0 ∨ 0 < Ci P k i (p + (Nat.find hex : ℤ) • e i) by
        have := Ci_nonneg (P := P) (k := k) i (p + (Nat.find hex : ℤ) • e i); omega) with h0 | h0
      · have := (St01 (P := P) (k := k) i (p + (Nat.find hex : ℤ) • e i)).1; linarith
      · have hs : ∑ t ∈ range k, St P k i (p + (Nat.find hex : ℤ) • e i - (t : ℤ) • e i) ≠ 0 := ne_of_gt h0
        obtain ⟨s, hsm, hne⟩ := exists_ne_zero_of_sum_ne_zero hs
        have hB : bar k i (p + (Nat.find hex : ℤ) • e i - (s : ℤ) • e i) ∈ P := by
          unfold St at hne; split_ifs at hne with h
          · exact h
          · exact absurd rfl hne
        rcases Nat.eq_zero_or_pos s with hs0 | hs0
        · subst hs0
          have : St P k i (p + (Nat.find hex : ℤ) • e i) = 1 := by
            unfold St; rw [if_pos (by simpa using hB)]
          have := (Ci_le_Cc hk hP i (p + (Nat.find hex : ℤ) • e i)).trans (Cc01 _).2; linarith
        · exfalso
          rw [mem_range] at hsm
          apply hprev
          refine ⟨_, hB, s - 1, by omega, ?_⟩
          rw [Nat.cast_sub (by omega : 1 ≤ s), Nat.cast_one, sub_smul, one_smul]; abel
    have hG : 1 ≤ Gp P k i (p + (Nat.find hex : ℤ) • e i) := by
      unfold Gp
      rw [show Cc P (p + (Nat.find hex : ℤ) • e i - e i) = 0 by unfold Cc; rw [if_neg hprev], sub_zero, mul_one]
      exact h1
    rw [show Cc P p = 0 by unfold Cc; rw [if_neg hp], sub_zero]
    exact hG.trans (single_le_sum (f := fun j : ℕ => Gp P k i (p + (j : ℤ) • e i)) (fun j _ => (Gp_bounds hk hP i _).1)
      (mem_Ico.2 ⟨hk1, hkm⟩))

/-- If no bar in direction `i` contains `q` except perhaps as its first cell, the cell `q` is an obstacle exactly if it is
covered. -/
theorem ob_eq_cc (hk : 2 ≤ k) (i : Fin 3) (q : Cell)
    (h : ∀ t : ℕ, 1 ≤ t → t < k → bar k i (q - (t : ℤ) • e i) ∉ P) : Ob P k i q = Cc P q := by
  obtain ⟨k', rfl⟩ : ∃ k', k = k' + 1 := ⟨k - 1, by omega⟩
  unfold Ob Ci
  rw [sum_range_succ']
  have h0 : ∑ t ∈ range k', St P (k' + 1) i (q - ((t + 1 : ℕ) : ℤ) • e i) = 0 :=
    sum_eq_zero fun t ht => by
      unfold St; rw [if_neg (h (t + 1) (by omega) (by have := mem_range.1 ht; omega))]
  rw [h0]; simp

theorem not_other (hk : 2 ≤ k) (hP : IsPacking k P) {u : Fin 3} {s : Cell} (hB : bar k u s ∈ P) {i : Fin 3}
    (hiu : i ≠ u) {c : Cell} (hc : c ∈ bar k u s) {b : Cell} (hcb : c ∈ bar k i b) : bar k i b ∉ P := fun hb =>
  hiu (barm_inj hk (pair_eqm hP hb hB hcb hc)).1

/-- An exit in direction `+vᵢ` from a cell `c` of a bar in another direction is a contact exactly if the next cell is
covered. -/
theorem ct_plus (hk : 2 ≤ k) (hP : IsPacking k P) {u : Fin 3} {s : Cell} (hB : bar k u s ∈ P) {i : Fin 3}
    (hiu : i ≠ u) {c : Cell} (hc : c ∈ bar k u s) : Ct P k i (c + e i) = Cc P (c + e i) := by
  have hcc : Cc P c = 1 := by unfold Cc; rw [if_pos ⟨_, hB, hc⟩]
  have hob : Ob P k i (c + e i) = Cc P (c + e i) := by
    refine ob_eq_cc hk i _ fun t ht1 htk => not_other hk hP hB hiu hc ⟨t - 1, by omega, ?_⟩
    rw [Nat.cast_sub ht1, Nat.cast_one, sub_smul, one_smul]; abel
  unfold Ct; rw [hob, add_sub_cancel_right, hcc, mul_one]

/-- An exit in direction `-vᵢ` from a cell `c` of a bar in another direction is a contact exactly if the next cell is
covered. -/
theorem ct_minus (hk : 2 ≤ k) (hP : IsPacking k P) {u : Fin 3} {s : Cell} (hB : bar k u s ∈ P) {i : Fin 3}
    (hiu : i ≠ u) {c : Cell} (hc : c ∈ bar k u s) : Ct P k i c = Cc P (c - e i) := by
  have hcc : Cc P c = 1 := by unfold Cc; rw [if_pos ⟨_, hB, hc⟩]
  have hob : Ob P k i c = Cc P c :=
    ob_eq_cc hk i _ fun t _ htk => not_other hk hP hB hiu hc ⟨t, htk, by abel⟩
  unfold Ct; rw [hob, hcc, one_mul]

/-- Of the `k + 1` cells `r, r + u, …, r + k u` of a row, the first `k` and the last `k` are windows. So, counted with the
multiplicities `1, 2, …, 2, 1`, at least two of them are covered. -/
theorem row_two (hk : 2 ≤ k) (hmax : IsMaximal k P) (r : Cell) (u : Fin 3) :
    2 ≤ ∑ t ∈ range k, Cc P (r + (t : ℤ) • e u) + ∑ t ∈ range k, Cc P (r + ((t + 1 : ℕ) : ℤ) • e u) := by
  classical
  obtain ⟨z1, ⟨t1, ht1, rfl⟩, hz1⟩ := meets (by omega) hmax (B := bar k u r) ⟨u, r, rfl⟩
  obtain ⟨z2, ⟨t2, ht2, rfl⟩, hz2⟩ := meets (by omega) hmax (B := bar k u (r + e u)) ⟨u, _, rfl⟩
  have a1 : 1 ≤ ∑ t ∈ range k, Cc P (r + (t : ℤ) • e u) := by
    have : Cc P (r + (t1 : ℤ) • e u) = 1 := by unfold Cc; rw [if_pos hz1]
    rw [← this]
    exact single_le_sum (f := fun t : ℕ => Cc P (r + (t : ℤ) • e u)) (fun t _ => (Cc01 _).1) (mem_range.2 ht1)
  have a2 : 1 ≤ ∑ t ∈ range k, Cc P (r + ((t + 1 : ℕ) : ℤ) • e u) := by
    have hz : r + ((t2 + 1 : ℕ) : ℤ) • e u = r + e u + (t2 : ℤ) • e u := by
      push_cast; rw [add_smul, one_smul]; abel
    have : Cc P (r + ((t2 + 1 : ℕ) : ℤ) • e u) = 1 := by
      unfold Cc; rw [if_pos (by rw [hz]; exact hz2)]
    rw [← this]
    exact single_le_sum (f := fun t : ℕ => Cc P (r + ((t + 1 : ℕ) : ℤ) • e u)) (fun t _ => (Cc01 _).1)
      (mem_range.2 ht2)
  linarith

theorem W_eq (p : Cell) : W P k p = (Ct P k 0 (p + e 0) + Ct P k 0 p) + (Ct P k 1 (p + e 1) + Ct P k 1 p) +
    (Ct P k 2 (p + e 2) + Ct P k 2 p) := by
  unfold W; rw [Fin.sum_univ_three]

theorem Z_bounds (hk : 2 ≤ k) (hP : IsPacking k P) (u : Fin 3) (p : Cell) :
    0 ≤ Z P k u p ∧ Z P k u p ≤ W P k p ∧ Z P k u p ≤ 12 := by
  have a0 := Ct_bounds hk hP 0 (p + e 0); have b0 := Ct_bounds hk hP 0 p
  have a1 := Ct_bounds hk hP 1 (p + e 1); have b1 := Ct_bounds hk hP 1 p
  have a2 := Ct_bounds hk hP 2 (p + e 2); have b2 := Ct_bounds hk hP 2 p
  unfold Z; rw [W_eq]
  rcases fin3_cases u with rfl | rfl | rfl <;> refine ⟨?_, ?_, ?_⟩ <;> linarith

/-- **Corollary 4 of the paper**, in the form used here: a bar has at least four contacts on its two sides, at least two on
each side. -/
theorem bar_four (hk : 2 ≤ k) (hP : IsPacking k P) (hmax : IsMaximal k P) {u : Fin 3} {s : Cell} (hB : bar k u s ∈ P) :
    4 ≤ ∑ t ∈ range k, Z P k u (s + (t : ℤ) • e u) := by
  have mem : ∀ t ∈ range k, s + (t : ℤ) • e u ∈ bar k u s := fun t ht => ⟨t, mem_range.1 ht, rfl⟩
  rcases fin3_cases u with rfl | rfl | rfl
  · have r1 := row_two hk hmax (s + e 1) 0
    have r2 := row_two hk hmax (s - e 2) 0
    have key : ∀ t ∈ range k, Z P k 0 (s + (t : ℤ) • e 0) =
        (Cc P (s + e 1 + (t : ℤ) • e 0) + Cc P (s + e 1 + ((t + 1 : ℕ) : ℤ) • e 0)) +
        (Cc P (s - e 2 + (t : ℤ) • e 0) + Cc P (s - e 2 + ((t + 1 : ℕ) : ℤ) • e 0)) := by
      intro t ht
      have q1 : s + e 1 + (t : ℤ) • e 0 = s + (t : ℤ) • e 0 + e 1 := by abel
      have q2 : s + e 1 + ((t + 1 : ℕ) : ℤ) • e 0 = s + (t : ℤ) • e 0 + e 2 := by ext <;> simp [e]; ring
      have q3 : s - e 2 + (t : ℤ) • e 0 = s + (t : ℤ) • e 0 - e 2 := by abel
      have q4 : s - e 2 + ((t + 1 : ℕ) : ℤ) • e 0 = s + (t : ℤ) • e 0 - e 1 := by ext <;> simp [e]
      rw [q1, q2, q3, q4]
      unfold Z; rw [W_eq]
      rw [ct_plus (i := 1) hk hP hB (by decide) (mem t ht), ct_minus (i := 1) hk hP hB (by decide) (mem t ht),
        ct_plus (i := 2) hk hP hB (by decide) (mem t ht), ct_minus (i := 2) hk hP hB (by decide) (mem t ht)]
      ring
    rw [sum_congr rfl key, sum_add_distrib, sum_add_distrib, sum_add_distrib]
    linarith
  · have r1 := row_two hk hmax (s + e 0) 1
    have r2 := row_two hk hmax (s - e 2) 1
    have key : ∀ t ∈ range k, Z P k 1 (s + (t : ℤ) • e 1) =
        (Cc P (s + e 0 + (t : ℤ) • e 1) + Cc P (s + e 0 + ((t + 1 : ℕ) : ℤ) • e 1)) +
        (Cc P (s - e 2 + (t : ℤ) • e 1) + Cc P (s - e 2 + ((t + 1 : ℕ) : ℤ) • e 1)) := by
      intro t ht
      have q1 : s + e 0 + (t : ℤ) • e 1 = s + (t : ℤ) • e 1 + e 0 := by abel
      have q2 : s + e 0 + ((t + 1 : ℕ) : ℤ) • e 1 = s + (t : ℤ) • e 1 + e 2 := by ext <;> simp [e]; ring
      have q3 : s - e 2 + (t : ℤ) • e 1 = s + (t : ℤ) • e 1 - e 2 := by abel
      have q4 : s - e 2 + ((t + 1 : ℕ) : ℤ) • e 1 = s + (t : ℤ) • e 1 - e 0 := by ext <;> simp [e]
      rw [q1, q2, q3, q4]
      unfold Z; rw [W_eq]
      rw [ct_plus (i := 0) hk hP hB (by decide) (mem t ht), ct_minus (i := 0) hk hP hB (by decide) (mem t ht),
        ct_plus (i := 2) hk hP hB (by decide) (mem t ht), ct_minus (i := 2) hk hP hB (by decide) (mem t ht)]
      ring
    rw [sum_congr rfl key, sum_add_distrib, sum_add_distrib, sum_add_distrib]
    linarith
  · have r1 := row_two hk hmax (s - e 0) 2
    have r2 := row_two hk hmax (s - e 1) 2
    have key : ∀ t ∈ range k, Z P k 2 (s + (t : ℤ) • e 2) =
        (Cc P (s - e 0 + (t : ℤ) • e 2) + Cc P (s - e 0 + ((t + 1 : ℕ) : ℤ) • e 2)) +
        (Cc P (s - e 1 + (t : ℤ) • e 2) + Cc P (s - e 1 + ((t + 1 : ℕ) : ℤ) • e 2)) := by
      intro t ht
      have q1 : s - e 0 + (t : ℤ) • e 2 = s + (t : ℤ) • e 2 - e 0 := by abel
      have q2 : s - e 0 + ((t + 1 : ℕ) : ℤ) • e 2 = s + (t : ℤ) • e 2 + e 1 := by ext <;> simp [e]; ring
      have q3 : s - e 1 + (t : ℤ) • e 2 = s + (t : ℤ) • e 2 - e 1 := by abel
      have q4 : s - e 1 + ((t + 1 : ℕ) : ℤ) • e 2 = s + (t : ℤ) • e 2 + e 0 := by ext <;> simp [e]; ring
      rw [q1, q2, q3, q4]
      unfold Z; rw [W_eq]
      rw [ct_plus (i := 0) hk hP hB (by decide) (mem t ht), ct_minus (i := 0) hk hP hB (by decide) (mem t ht),
        ct_plus (i := 1) hk hP hB (by decide) (mem t ht), ct_minus (i := 1) hk hP hB (by decide) (mem t ht)]
      ring
    rw [sum_congr rfl key, sum_add_distrib, sum_add_distrib, sum_add_distrib]
    linarith

/-- **The lower bound of Theorem 1 (a)** in a square: in every maximal packing by bars of `k ≥ 2` cells, a square of `N × N`
cells contains at least `(3kN² - 72k⁴N) / (2k² + 1)` covered cells. -/
theorem lower_count (hk : 2 ≤ k) (hP : IsPacking k P) (hmax : IsMaximal k P) (x : Cell) (N : ℕ) :
    3 * (k : ℤ) * N ^ 2 - 72 * (k : ℤ) ^ 4 * N ≤ (2 * k ^ 2 + 1) * count P x N := by
  rw [count_QS]
  have hk' : (2 : ℤ) ≤ k := by exact_mod_cast hk
  have hN0 : (0 : ℤ) ≤ N := by positivity
  have hSt : ∀ i p, |St P k i p| ≤ 1 := fun i p =>
    abs_le.2 ⟨by linarith [(St01 (P := P) (k := k) i p).1], (St01 (P := P) (k := k) i p).2⟩
  have hGp : ∀ i p, |Gp P k i p| ≤ 2 := fun i p =>
    abs_le.2 ⟨by linarith [(Gp_bounds hk hP i p).1], (Gp_bounds hk hP i p).2⟩
  have hCt : ∀ i p, |Ct P k i p| ≤ 2 := fun i p =>
    abs_le.2 ⟨by linarith [(Ct_bounds hk hP i p).1], (Ct_bounds hk hP i p).2⟩
  -- the gaps in direction `i`
  have step : ∀ i : Fin 3, (N : ℤ) ^ 2 - QS x N (Cc P) ≤ ((k : ℤ) - 1) *
      (QS x N (St P k i) + QS x N (Cc P) - QS x N (Ci P k i) - QS x N (Ct P k i) + 8 * k * N) := by
    intro i
    have h1 := QS_le (x := x) (N := N) (point hk hP hmax i)
    rw [QS_sub (fun _ => (1 : ℤ)) (Cc P), QS_const,
      QS_sum (Ico 1 k) (fun j p => Gp P k i (p + (j : ℤ) • e i))] at h1
    have h2 : ∑ j ∈ Ico 1 k, QS x N (fun p => Gp P k i (p + (j : ℤ) • e i)) ≤
        ∑ _j ∈ Ico 1 k, (QS x N (Gp P k i) + 8 * k * N) := by
      refine sum_le_sum fun j hj => ?_
      have h3 := (abs_le.1 (QS_shift (x := x) (N := N) i j (hGp i))).2
      have hj' : (j : ℤ) ≤ k := by have := (mem_Ico.1 hj).2; exact_mod_cast this.le
      have : 4 * (j : ℤ) * 2 * N ≤ 8 * k * N := by nlinarith
      linarith
    rw [sum_const, Nat.card_Ico, nsmul_eq_mul, Nat.cast_sub (by omega : 1 ≤ k), Nat.cast_one] at h2
    have hG : QS x N (Gp P k i) =
        QS x N (St P k i) + QS x N (Cc P) - QS x N (Ci P k i) - QS x N (Ct P k i) := by
      have : Gp P k i = fun p => (St P k i p + Cc P p - Ci P k i p) - Ct P k i p := by
        funext p; unfold Gp Ct Ob; ring
      rw [this, QS_sub (fun p => St P k i p + Cc P p - Ci P k i p) (Ct P k i),
        QS_sub (fun p => St P k i p + Cc P p) (Ci P k i), QS_add (St P k i) (Cc P)]
    rw [hG] at h2
    linarith
  -- every covered cell lies in one bar
  have hCi : QS x N (Ci P k 0) + QS x N (Ci P k 1) + QS x N (Ci P k 2) = QS x N (Cc P) := by
    have h := QS_sum (x := x) (N := N) univ (Ci P k)
    rw [Fin.sum_univ_three] at h
    rw [← h]
    congr 1; funext p; exact cover_eq hk hP p
  -- a bar has `k` cells
  have hS : ∀ i : Fin 3, QS x N (Ci P k i) ≤ k * QS x N (St P k i) + 4 * k ^ 2 * N := by
    intro i
    have e1 : QS x N (Ci P k i) = ∑ t ∈ range k, QS x N (fun p => St P k i (p - (t : ℤ) • e i)) :=
      QS_sum (range k) (fun t p => St P k i (p - (t : ℤ) • e i))
    rw [e1]
    have h2 : ∑ t ∈ range k, QS x N (fun p => St P k i (p - (t : ℤ) • e i)) ≤
        ∑ _t ∈ range k, (QS x N (St P k i) + 4 * k * N) := by
      refine sum_le_sum fun t ht => ?_
      have h3 := (abs_le.1 (QS_shift_neg (x := x) (N := N) i t (hSt i))).2
      have ht' : (t : ℤ) ≤ k := by have := mem_range.1 ht; exact_mod_cast this.le
      have : 4 * (t : ℤ) * 1 * N ≤ 4 * k * N := by nlinarith
      linarith
    rw [sum_const, card_range, nsmul_eq_mul] at h2
    linarith
  -- every bar has four contacts on its sides
  have hZ4 : ∀ u : Fin 3, 4 * QS x N (St P k u) ≤ QS x N (fun p => Ci P k u p * Z P k u p) + 48 * k ^ 2 * N := by
    intro u
    have pw : ∀ p, 4 * St P k u p ≤ ∑ t ∈ range k, St P k u p * Z P k u (p + (t : ℤ) • e u) := by
      intro p
      unfold St
      split_ifs with h
      · simp only [one_mul, mul_one]; exact bar_four hk hP hmax h
      · simp
    have h1 := QS_le (x := x) (N := N) pw
    rw [QS_mul, QS_sum (range k) (fun t p => St P k u p * Z P k u (p + (t : ℤ) • e u))] at h1
    have hr : QS x N (fun p => Ci P k u p * Z P k u p) =
        ∑ t ∈ range k, QS x N (fun p => St P k u (p - (t : ℤ) • e u) * Z P k u p) := by
      rw [← QS_sum (range k) (fun t p => St P k u (p - (t : ℤ) • e u) * Z P k u p)]
      unfold Ci; simp only [sum_mul]
    have h2 : ∑ t ∈ range k, QS x N (fun p => St P k u p * Z P k u (p + (t : ℤ) • e u)) ≤
        ∑ t ∈ range k, (QS x N (fun p => St P k u (p - (t : ℤ) • e u) * Z P k u p) + 48 * k * N) := by
      refine sum_le_sum fun t ht => ?_
      have hf : ∀ p, |St P k u p * Z P k u (p + (t : ℤ) • e u)| ≤ 12 := fun p => by
        have a := St01 (P := P) (k := k) u p
        have b := Z_bounds hk hP u (p + (t : ℤ) • e u)
        rw [abs_le]; constructor <;> nlinarith
      have h3 := QS_shift_neg (x := x) (N := N) u t hf
      simp only [sub_add_cancel] at h3
      have h4 := (abs_le.1 h3).1
      have ht' : (t : ℤ) ≤ k := by have := mem_range.1 ht; exact_mod_cast this.le
      have : 4 * (t : ℤ) * 12 * N ≤ 48 * k * N := by nlinarith
      linarith
    rw [sum_add_distrib, sum_const, card_range, nsmul_eq_mul] at h2
    rw [hr]
    linarith
  -- each contact is counted at most twice
  have hCW : QS x N (fun p => Ci P k 0 p * Z P k 0 p) + QS x N (fun p => Ci P k 1 p * Z P k 1 p) +
      QS x N (fun p => Ci P k 2 p * Z P k 2 p) ≤ QS x N (W P k) := by
    have pw : ∀ p, (Ci P k 0 p * Z P k 0 p + Ci P k 1 p * Z P k 1 p) + Ci P k 2 p * Z P k 2 p ≤ W P k p := by
      intro p
      have hZ := fun u => Z_bounds hk hP (P := P) u p
      have hW0 : 0 ≤ W P k p := (hZ 0).1.trans (hZ 0).2.1
      have hc := cover_eq hk hP p
      rw [Fin.sum_univ_three] at hc
      have m0 := mul_le_mul_of_nonneg_left (hZ 0).2.1 (Ci_nonneg (P := P) (k := k) 0 p)
      have m1 := mul_le_mul_of_nonneg_left (hZ 1).2.1 (Ci_nonneg (P := P) (k := k) 1 p)
      have m2 := mul_le_mul_of_nonneg_left (hZ 2).2.1 (Ci_nonneg (P := P) (k := k) 2 p)
      have m3 := mul_le_mul_of_nonneg_right (Cc01 (P := P) p).2 hW0
      have e3 : Ci P k 0 p * W P k p + Ci P k 1 p * W P k p + Ci P k 2 p * W P k p = Cc P p * W P k p := by
        rw [← hc]; ring
      linarith
    have h := QS_le (x := x) (N := N) pw
    rw [QS_add (fun p => Ci P k 0 p * Z P k 0 p + Ci P k 1 p * Z P k 1 p) (fun p => Ci P k 2 p * Z P k 2 p),
      QS_add (fun p => Ci P k 0 p * Z P k 0 p) (fun p => Ci P k 1 p * Z P k 1 p)] at h
    exact h
  have hWb : QS x N (W P k) ≤ 2 * (QS x N (Ct P k 0) + QS x N (Ct P k 1) + QS x N (Ct P k 2)) + 24 * N := by
    have hw : QS x N (W P k) = ∑ i : Fin 3, (QS x N (fun p => Ct P k i (p + e i)) + QS x N (Ct P k i)) := by
      rw [show W P k = fun p => ∑ i : Fin 3, (Ct P k i (p + e i) + Ct P k i p) from rfl,
        QS_sum univ (fun i p => Ct P k i (p + e i) + Ct P k i p)]
      exact sum_congr rfl fun i _ => QS_add _ _
    have hsh : ∀ i : Fin 3, QS x N (fun p => Ct P k i (p + e i)) ≤ QS x N (Ct P k i) + 8 * N := by
      intro i
      have h := QS_shift (x := x) (N := N) i 1 (hCt i)
      simp only [Nat.cast_one, one_smul] at h
      have := (abs_le.1 h).2; linarith
    rw [hw, Fin.sum_univ_three]
    have := hsh 0; have := hsh 1; have := hsh 2
    linarith
  -- the counting
  have hA : 3 * ((N : ℤ) ^ 2 - QS x N (Cc P)) ≤ ((k : ℤ) - 1) *
      ((QS x N (St P k 0) + QS x N (St P k 1) + QS x N (St P k 2)) + 2 * QS x N (Cc P)
        - (QS x N (Ct P k 0) + QS x N (Ct P k 1) + QS x N (Ct P k 2)) + 24 * k * N) := by
    have s0 := step 0; have s1 := step 1; have s2 := step 2
    have kk := congrArg (fun t => ((k : ℤ) - 1) * t) hCi
    linarith
  have hB : 4 * (QS x N (St P k 0) + QS x N (St P k 1) + QS x N (St P k 2)) ≤
      2 * (QS x N (Ct P k 0) + QS x N (Ct P k 1) + QS x N (Ct P k 2)) + 24 * N + 144 * k ^ 2 * N := by
    have := hZ4 0; have := hZ4 1; have := hZ4 2
    linarith
  have hC : QS x N (Cc P) ≤ k * (QS x N (St P k 0) + QS x N (St P k 1) + QS x N (St P k 2)) + 12 * k ^ 2 * N := by
    have := hS 0; have := hS 1; have := hS 2
    linarith
  have hk0 : (0 : ℤ) ≤ k := by linarith
  have hk1 : (0 : ℤ) ≤ k - 1 := by linarith
  have hA' := mul_le_mul_of_nonneg_left hA hk0
  have hB' := mul_le_mul_of_nonneg_left hB (mul_nonneg hk0 hk1)
  have hC' := mul_le_mul_of_nonneg_left hC hk1
  have hpoly : 0 ≤ (36 * (k : ℤ) ^ 3 + 24 * k ^ 2 + 12 * k) * N := by positivity
  linarith

theorem ratio_le_one (x : Cell) (N : ℕ) : ratio P x N ≤ 1 := by
  have h : (count P x N : ℤ) ≤ N ^ 2 := by
    rw [count_QS, ← one_mul ((N : ℤ) ^ 2), ← QS_const (x := x)]
    exact QS_le fun p => (Cc01 p).2
  have h' : (count P x N : ℝ) ≤ (N : ℝ) ^ 2 := by exact_mod_cast h
  exact div_le_one_of_le₀ h' (by positivity)

theorem ratio_bdd_above (x : Cell) : Filter.IsBoundedUnder (· ≤ ·) Filter.atTop (ratio P x) :=
  Filter.isBoundedUnder_of ⟨1, ratio_le_one x⟩

theorem ratio_lower (hk : 2 ≤ k) (hP : IsPacking k P) (hmax : IsMaximal k P) (x : Cell) {N : ℕ} (hN : 0 < N) :
    3 * k / (2 * k ^ 2 + 1 : ℝ) - (72 * k ^ 4 / (2 * k ^ 2 + 1) : ℝ) / N ≤ ratio P x N := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hq : (0 : ℝ) < 2 * k ^ 2 + 1 := by positivity
  have h1 : 3 * (k : ℝ) * N ^ 2 - 72 * (k : ℝ) ^ 4 * N ≤ (2 * k ^ 2 + 1) * count P x N := by
    exact_mod_cast lower_count hk hP hmax x N
  have h2 : 3 * k / (2 * k ^ 2 + 1 : ℝ) - (72 * k ^ 4 / (2 * k ^ 2 + 1) : ℝ) / N =
      (3 * (k : ℝ) * N ^ 2 - 72 * (k : ℝ) ^ 4 * N) / ((2 * k ^ 2 + 1) * (N : ℝ) ^ 2) := by
    field_simp
  unfold ratio
  rw [h2, div_le_div_iff₀ (mul_pos hq (by positivity)) (by positivity)]
  nlinarith [mul_le_mul_of_nonneg_right h1 (show (0 : ℝ) ≤ (N : ℝ) ^ 2 by positivity)]

/-- **The lower bound of Theorem 1 (a)** (Corollary 4 of the paper): every maximal packing by bars of `k ≥ 2` cells has lower
density at least `3k/(2k² + 1)`, for every corner of the squares. The packing need not be periodic. -/
theorem lower_bound (hk : 2 ≤ k) (hP : IsPacking k P) (hmax : IsMaximal k P) (x : Cell) :
    3 * k / (2 * k ^ 2 + 1 : ℝ) ≤ lowerDensity P x := by
  have lim : Filter.Tendsto (fun N : ℕ => 3 * k / (2 * k ^ 2 + 1 : ℝ) - (72 * k ^ 4 / (2 * k ^ 2 + 1) : ℝ) / N)
      Filter.atTop (nhds (3 * k / (2 * k ^ 2 + 1 : ℝ) - 0)) :=
    tendsto_const_nhds.sub (tendsto_const_div_atTop_nhds_zero_nat _)
  rw [sub_zero] at lim
  rw [← lim.liminf_eq]
  refine Filter.liminf_le_liminf ?_ lim.isBoundedUnder_ge (ratio_bdd_above x).isCoboundedUnder_ge
  filter_upwards [Filter.eventually_gt_atTop 0] with N hN
  exact ratio_lower hk hP hmax x hN

/-- The same for packings that have a density. -/
theorem density_ge (hk : 2 ≤ k) (hP : IsPacking k P) (hmax : IsMaximal k P) {d : ℝ} (hd : HasDensity P d) :
    3 * k / (2 * k ^ 2 + 1 : ℝ) ≤ d := by
  have := lower_bound hk hP hmax 0
  unfold lowerDensity ratio at this
  rwa [(hd 0).liminf_eq] at this

end Lower

/-! ## `t(3) ≥ 1/2`

Corollary 4 of the paper: `d₃ ≥ 5`, so Proposition 3 gives `t(3) ≥ 9/18`. Here the deficiencies of the gaps of length `1` are
counted as well. For `k = 3` a gap has length `0` (a contact, deficiency `2`), `1` (deficiency `1`) or `2` (deficiency `0`). An
exit from a covered cell `c` in a direction `w` has the deficiency `2·[c + w covered] + [c + w empty]·[c + 2w covered]` (`ex`),
and each side of a bar of three cells has deficiency at least `5` (`side_five`); this is the case analysis of the paper, done by
`decide` over the cells of the two rows next to the side. -/

section Three

variable {P : Set (Set Cell)}

theorem Cc_cases (p : Cell) : Cc P p = 0 ∨ Cc P p = 1 := by unfold Cc; split_ifs <;> simp

/-- A gap of length `1` in direction `i`, seen from its far end `q`. -/
noncomputable def D2 (P : Set (Set Cell)) (i : Fin 3) (q : Cell) : ℤ := Cc P q * (1 - Cc P (q - e i)) * Cc P (q - e i - e i)

/-- The deficiencies of the gaps at the cell `c` in the directions `±vᵢ`, contacts counted twice. -/
noncomputable def T (P : Set (Set Cell)) (k : ℕ) (i : Fin 3) (c : Cell) : ℤ :=
  2 * Ct P k i (c + e i) + 2 * Ct P k i c + D2 P i (c + e i + e i) + D2 P i c

/-- The same in all six directions. -/
noncomputable def V (P : Set (Set Cell)) (k : ℕ) (c : Cell) : ℤ := ∑ i : Fin 3, T P k i c

/-- The same in the four directions other than `±vᵤ`. -/
noncomputable def Y (P : Set (Set Cell)) (u : Fin 3) (c : Cell) : ℤ := V P 3 c - T P 3 u c

/-- The deficiency of the exit from `c` in the direction `w` (for `k = 3`). -/
noncomputable def ex (P : Set (Set Cell)) (c w : Cell) : ℤ := 2 * Cc P (c + w) + (1 - Cc P (c + w)) * Cc P (c + w + w)

/-- The covered cells of the row `r, r + vᵤ, r + 2vᵤ, …`. -/
noncomputable def rowc (P : Set (Set Cell)) (r : Cell) (u : Fin 3) (x : ℕ) : ℤ := Cc P (r + (x : ℤ) • e u)

def Fx (A B : ℤ) : ℤ := 2 * A + (1 - A) * B

def bz (b : Bool) : ℤ := if b then 1 else 0

/-- An obstacle whose preceding cell is empty is a covered cell whose preceding cell is empty. -/
theorem gp_eq {k : ℕ} (hk : 2 ≤ k) (i : Fin 3) (q : Cell) : Gp P k i q = Cc P q * (1 - Cc P (q - e i)) := by
  unfold Gp
  by_cases hq : q - e i ∈ covered P
  · rw [show Cc P (q - e i) = 1 by unfold Cc; rw [if_pos hq]]; ring
  · have hob : Ob P k i q = Cc P q := by
      refine ob_eq_cc hk i q fun t ht1 htk hb => hq ⟨_, hb, t - 1, by omega, ?_⟩
      rw [Nat.cast_sub ht1, Nat.cast_one, sub_smul, one_smul]; abel
    rw [hob]

theorem QS_Gp {k : ℕ} {x : Cell} {N : ℕ} (i : Fin 3) :
    QS x N (Gp P k i) = QS x N (St P k i) + QS x N (Cc P) - QS x N (Ci P k i) - QS x N (Ct P k i) := by
  have : Gp P k i = fun p => (St P k i p + Cc P p - Ci P k i p) - Ct P k i p := by
    funext p; unfold Gp Ct Ob; ring
  rw [this, QS_sub (fun p => St P k i p + Cc P p - Ci P k i p) (Ct P k i),
    QS_sub (fun p => St P k i p + Cc P p) (Ci P k i), QS_add (St P k i) (Cc P)]

/-- Every window of three cells of a row contains a covered cell. -/
theorem win3 (hmax : IsMaximal 3 P) (r : Cell) (u : Fin 3) (y : ℕ) :
    1 ≤ rowc P r u y + rowc P r u (y + 1) + rowc P r u (y + 2) := by
  classical
  obtain ⟨z, ⟨t, ht, rfl⟩, hz⟩ := meets (by norm_num) hmax (B := bar 3 u (r + (y : ℤ) • e u)) ⟨u, _, rfl⟩
  have h : rowc P r u (y + t) = 1 := by
    unfold rowc Cc
    rw [if_pos (by rw [show r + ((y + t : ℕ) : ℤ) • e u = r + (y : ℤ) • e u + (t : ℤ) • e u by
      push_cast; rw [add_smul]; abel]; exact hz)]
  have n0 : 0 ≤ rowc P r u y := (Cc01 _).1
  have n1 : 0 ≤ rowc P r u (y + 1) := (Cc01 _).1
  have n2 : 0 ≤ rowc P r u (y + 2) := (Cc01 _).1
  interval_cases t <;> (try simp only [add_zero] at h) <;> linarith

/-- The case analysis of Corollary 4 for `k = 3`: `aₓ` are the cells of the first row next to a side of a bar, `b_y` those of
the second row. -/
theorem side_bool : ∀ a0 a1 a2 a3 b0 b1 b2 b3 b4 : Bool,
    1 ≤ bz a0 + bz a1 + bz a2 → 1 ≤ bz a1 + bz a2 + bz a3 → 1 ≤ bz b0 + bz b1 + bz b2 →
    1 ≤ bz b1 + bz b2 + bz b3 → 1 ≤ bz b2 + bz b3 + bz b4 →
    5 ≤ Fx (bz a0) (bz b0) + Fx (bz a1) (bz b1) + Fx (bz a2) (bz b2) + Fx (bz a1) (bz b2) + Fx (bz a2) (bz b3) +
      Fx (bz a3) (bz b4) := by
  decide +kernel

/-- **Corollary 4 of the paper**, `d₃ ≥ 5`: the side of a bar of three cells in direction `u` given by the exits in the
directions `w` and `w + vᵤ` has deficiency at least `5`. -/
theorem side_five (hmax : IsMaximal 3 P) (s W : Cell) (u : Fin 3) :
    5 ≤ ∑ t ∈ range 3, (ex P (s + (t : ℤ) • e u) W + ex P (s + (t : ℤ) • e u) (W + e u)) := by
  classical
  have rows : ∀ t : ℕ, ex P (s + (t : ℤ) • e u) W + ex P (s + (t : ℤ) • e u) (W + e u) =
      Fx (rowc P (s + W) u t) (rowc P (s + W + W) u t) +
        Fx (rowc P (s + W) u (t + 1)) (rowc P (s + W + W) u (t + 2)) := by
    intro t
    unfold ex Fx rowc
    have q1 : s + (t : ℤ) • e u + W = s + W + (t : ℤ) • e u := by abel
    have q2 : s + (t : ℤ) • e u + W + W = s + W + W + (t : ℤ) • e u := by abel
    have q3 : s + (t : ℤ) • e u + (W + e u) = s + W + ((t + 1 : ℕ) : ℤ) • e u := by
      push_cast; rw [add_smul, one_smul]; abel
    have q4 : s + (t : ℤ) • e u + (W + e u) + (W + e u) = s + W + W + ((t + 2 : ℕ) : ℤ) • e u := by
      push_cast; rw [add_smul, two_smul]; abel
    rw [q2, q1, q4, q3]
  rw [sum_congr rfl fun t _ => rows t]
  simp only [sum_range_succ, sum_range_zero, zero_add, Nat.reduceAdd]
  have hb : ∀ r x, ∃ β : Bool, rowc P r u x = bz β := fun r x => by
    unfold rowc Cc bz
    by_cases h : r + (x : ℤ) • e u ∈ covered P
    · exact ⟨true, by rw [if_pos h]; rfl⟩
    · exact ⟨false, by rw [if_neg h]; rfl⟩
  have w1 := win3 hmax (s + W) u 0
  have w2 := win3 hmax (s + W) u 1
  have w3 := win3 hmax (s + W + W) u 0
  have w4 := win3 hmax (s + W + W) u 1
  have w5 := win3 hmax (s + W + W) u 2
  simp only [zero_add, Nat.reduceAdd] at w1 w2 w3 w4 w5
  obtain ⟨a0, ha0⟩ := hb (s + W) 0
  obtain ⟨a1, ha1⟩ := hb (s + W) 1
  obtain ⟨a2, ha2⟩ := hb (s + W) 2
  obtain ⟨a3, ha3⟩ := hb (s + W) 3
  obtain ⟨b0, hb0⟩ := hb (s + W + W) 0
  obtain ⟨b1, hb1⟩ := hb (s + W + W) 1
  obtain ⟨b2, hb2⟩ := hb (s + W + W) 2
  obtain ⟨b3, hb3⟩ := hb (s + W + W) 3
  obtain ⟨b4, hb4⟩ := hb (s + W + W) 4
  simp only [ha0, ha1, ha2, ha3, hb0, hb1, hb2, hb3, hb4] at w1 w2 w3 w4 w5 ⊢
  have := side_bool a0 a1 a2 a3 b0 b1 b2 b3 b4 w1 w2 w3 w4 w5
  linarith

theorem T_eq {k : ℕ} (hk : 2 ≤ k) (hP : IsPacking k P) {u : Fin 3} {s : Cell} (hB : bar k u s ∈ P) {i : Fin 3}
    (hiu : i ≠ u) {c : Cell} (hc : c ∈ bar k u s) : T P k i c = ex P c (e i) + ex P c (-e i) := by
  have hcc : Cc P c = 1 := by unfold Cc; rw [if_pos ⟨_, hB, hc⟩]
  unfold T D2 ex
  rw [ct_plus hk hP hB hiu hc, ct_minus hk hP hB hiu hc]
  simp only [add_sub_cancel_right, ← sub_eq_add_neg]
  rw [hcc]; ring

theorem V_eq {k : ℕ} (c : Cell) : V P k c = T P k 0 c + T P k 1 c + T P k 2 c := by
  unfold V; rw [Fin.sum_univ_three]

theorem D2_bounds (i : Fin 3) (q : Cell) : 0 ≤ D2 P i q ∧ D2 P i q ≤ 1 := by
  unfold D2
  rcases Cc_cases (P := P) q with h1 | h1 <;> rcases Cc_cases (P := P) (q - e i) with h2 | h2 <;>
    rcases Cc_cases (P := P) (q - e i - e i) with h3 | h3 <;> simp [h1, h2, h3]

theorem T_bounds (hP : IsPacking 3 P) (i : Fin 3) (c : Cell) : 0 ≤ T P 3 i c ∧ T P 3 i c ≤ 10 := by
  have a := Ct_bounds (by norm_num) hP i (c + e i); have b := Ct_bounds (by norm_num) hP i c
  have d1 := D2_bounds (P := P) i (c + e i + e i); have d2 := D2_bounds (P := P) i c
  unfold T; constructor <;> linarith

theorem Y_bounds (hP : IsPacking 3 P) (u : Fin 3) (p : Cell) :
    0 ≤ Y P u p ∧ Y P u p ≤ V P 3 p ∧ Y P u p ≤ 30 := by
  have a0 := T_bounds hP 0 p; have a1 := T_bounds hP 1 p; have a2 := T_bounds hP 2 p
  unfold Y; rw [V_eq]
  rcases fin3_cases u with rfl | rfl | rfl <;> refine ⟨?_, ?_, ?_⟩ <;> linarith

/-- A bar of three cells has deficiency at least `10` on its two sides. -/
theorem bar_ten (hP : IsPacking 3 P) (hmax : IsMaximal 3 P) {u : Fin 3} {s : Cell} (hB : bar 3 u s ∈ P) :
    10 ≤ ∑ t ∈ range 3, Y P u (s + (t : ℤ) • e u) := by
  have mem : ∀ t ∈ range 3, s + (t : ℤ) • e u ∈ bar 3 u s := fun t ht => ⟨t, mem_range.1 ht, rfl⟩
  have hk : 2 ≤ 3 := by norm_num
  rcases fin3_cases u with rfl | rfl | rfl
  · have r1 := side_five hmax s (e 1) 0
    have r2 := side_five hmax s (-e 2) 0
    rw [show e 1 + e 0 = e 2 by simp [e]] at r1
    rw [show -e 2 + e 0 = -e 1 by simp [e]] at r2
    have key : ∀ t ∈ range 3, Y P 0 (s + (t : ℤ) • e 0) =
        (ex P (s + (t : ℤ) • e 0) (e 1) + ex P (s + (t : ℤ) • e 0) (e 2)) +
        (ex P (s + (t : ℤ) • e 0) (-e 2) + ex P (s + (t : ℤ) • e 0) (-e 1)) := by
      intro t ht
      unfold Y; rw [V_eq, T_eq (i := 1) hk hP hB (by decide) (mem t ht), T_eq (i := 2) hk hP hB (by decide) (mem t ht)]
      ring
    rw [sum_congr rfl key, sum_add_distrib]
    linarith
  · have r1 := side_five hmax s (e 0) 1
    have r2 := side_five hmax s (-e 2) 1
    rw [show e 0 + e 1 = e 2 by simp [e]] at r1
    rw [show -e 2 + e 1 = -e 0 by simp [e]] at r2
    have key : ∀ t ∈ range 3, Y P 1 (s + (t : ℤ) • e 1) =
        (ex P (s + (t : ℤ) • e 1) (e 0) + ex P (s + (t : ℤ) • e 1) (e 2)) +
        (ex P (s + (t : ℤ) • e 1) (-e 2) + ex P (s + (t : ℤ) • e 1) (-e 0)) := by
      intro t ht
      unfold Y; rw [V_eq, T_eq (i := 0) hk hP hB (by decide) (mem t ht), T_eq (i := 2) hk hP hB (by decide) (mem t ht)]
      ring
    rw [sum_congr rfl key, sum_add_distrib]
    linarith
  · have r1 := side_five hmax s (-e 0) 2
    have r2 := side_five hmax s (-e 1) 2
    rw [show -e 0 + e 2 = e 1 by simp [e]] at r1
    rw [show -e 1 + e 2 = e 0 by simp [e]] at r2
    have key : ∀ t ∈ range 3, Y P 2 (s + (t : ℤ) • e 2) =
        (ex P (s + (t : ℤ) • e 2) (-e 0) + ex P (s + (t : ℤ) • e 2) (e 1)) +
        (ex P (s + (t : ℤ) • e 2) (-e 1) + ex P (s + (t : ℤ) • e 2) (e 0)) := by
      intro t ht
      unfold Y; rw [V_eq, T_eq (i := 0) hk hP hB (by decide) (mem t ht), T_eq (i := 1) hk hP hB (by decide) (mem t ht)]
      ring
    rw [sum_congr rfl key, sum_add_distrib]
    linarith

/-- For `k = 3`, an empty cell is followed in direction `i` by a covered cell after one or two steps; the gap is counted with
its length. -/
theorem point3 (hmax : IsMaximal 3 P) (i : Fin 3) (p : Cell) :
    1 - Cc P p ≤ Gp P 3 i (p + e i) + (Gp P 3 i (p + e i + e i) - D2 P i (p + e i + e i)) := by
  classical
  rw [gp_eq (by norm_num), gp_eq (by norm_num)]
  unfold D2
  simp only [add_sub_cancel_right]
  have hw : 1 ≤ Cc P p + Cc P (p + e i) + Cc P (p + e i + e i) := by
    have := win3 hmax p i 0
    unfold rowc at this
    have c0 : p + ((0 : ℕ) : ℤ) • e i = p := by simp
    have c1 : p + ((0 + 1 : ℕ) : ℤ) • e i = p + e i := by simp
    have c2 : p + ((0 + 2 : ℕ) : ℤ) • e i = p + e i + e i := by simp [two_smul, add_assoc]
    rw [c0, c1, c2] at this
    exact this
  rcases Cc_cases (P := P) p with h0 | h0 <;> rcases Cc_cases (P := P) (p + e i) with h1 | h1 <;>
    rcases Cc_cases (P := P) (p + e i + e i) with h2 | h2 <;> simp only [h0, h1, h2] at hw ⊢ <;> linarith

/-- In every maximal packing by bars of three cells, a square of `N × N` cells contains at least `(N² - 1000N)/2` covered
cells. -/
theorem lower_count3 (hP : IsPacking 3 P) (hmax : IsMaximal 3 P) (x : Cell) (N : ℕ) :
    (N : ℤ) ^ 2 - 1000 * N ≤ 2 * count P x N := by
  rw [count_QS]
  have hk : 2 ≤ 3 := by norm_num
  have hN0 : (0 : ℤ) ≤ N := by positivity
  have hSt : ∀ i p, |St P 3 i p| ≤ 1 := fun i p =>
    abs_le.2 ⟨by linarith [(St01 (P := P) (k := 3) i p).1], (St01 (P := P) (k := 3) i p).2⟩
  have hGp : ∀ i p, |Gp P 3 i p| ≤ 2 := fun i p =>
    abs_le.2 ⟨by linarith [(Gp_bounds hk hP i p).1], (Gp_bounds hk hP i p).2⟩
  have hCt : ∀ i p, |Ct P 3 i p| ≤ 2 := fun i p =>
    abs_le.2 ⟨by linarith [(Ct_bounds hk hP i p).1], (Ct_bounds hk hP i p).2⟩
  have hD2 : ∀ i p, |D2 P i p| ≤ 1 := fun i p =>
    abs_le.2 ⟨by linarith [(D2_bounds (P := P) i p).1], (D2_bounds (P := P) i p).2⟩
  -- the gaps in direction `i`, with their lengths
  have step : ∀ i : Fin 3, (N : ℤ) ^ 2 - QS x N (Cc P) ≤
      2 * (QS x N (St P 3 i) + QS x N (Cc P) - QS x N (Ci P 3 i) - QS x N (Ct P 3 i)) - QS x N (D2 P i) + 32 * N := by
    intro i
    have h1 := QS_le (x := x) (N := N) (point3 hmax i)
    rw [QS_sub (fun _ => (1 : ℤ)) (Cc P), QS_const,
      QS_add (fun p => Gp P 3 i (p + e i)) (fun p => Gp P 3 i (p + e i + e i) - D2 P i (p + e i + e i)),
      QS_sub (fun p => Gp P 3 i (p + e i + e i)) (fun p => D2 P i (p + e i + e i))] at h1
    have s1 : QS x N (fun p => Gp P 3 i (p + e i)) ≤ QS x N (Gp P 3 i) + 8 * N := by
      have h := QS_shift (x := x) (N := N) i 1 (hGp i)
      simp only [Nat.cast_one, one_smul] at h
      have := (abs_le.1 h).2; linarith
    have s2 : QS x N (fun p => Gp P 3 i (p + e i + e i)) ≤ QS x N (Gp P 3 i) + 16 * N := by
      have h := QS_shift (x := x) (N := N) i 2 (hGp i)
      simp only [Nat.cast_ofNat, two_smul, ← add_assoc] at h
      have := (abs_le.1 h).2; linarith
    have s3 : QS x N (D2 P i) - 8 * N ≤ QS x N (fun p => D2 P i (p + e i + e i)) := by
      have h := QS_shift (x := x) (N := N) i 2 (hD2 i)
      simp only [Nat.cast_ofNat, two_smul, ← add_assoc] at h
      have := (abs_le.1 h).1; linarith
    have hG := QS_Gp (P := P) (k := 3) (x := x) (N := N) i
    linarith
  have hCi : QS x N (Ci P 3 0) + QS x N (Ci P 3 1) + QS x N (Ci P 3 2) = QS x N (Cc P) := by
    have h := QS_sum (x := x) (N := N) univ (Ci P 3)
    rw [Fin.sum_univ_three] at h
    rw [← h]
    congr 1; funext p; exact cover_eq hk hP p
  have hS : ∀ i : Fin 3, QS x N (Ci P 3 i) ≤ 3 * QS x N (St P 3 i) + 36 * N := by
    intro i
    have e1 : QS x N (Ci P 3 i) = ∑ t ∈ range 3, QS x N (fun p => St P 3 i (p - (t : ℤ) • e i)) :=
      QS_sum (range 3) (fun t p => St P 3 i (p - (t : ℤ) • e i))
    rw [e1]
    have h2 : ∑ t ∈ range 3, QS x N (fun p => St P 3 i (p - (t : ℤ) • e i)) ≤
        ∑ _t ∈ range 3, (QS x N (St P 3 i) + 12 * N) := by
      refine sum_le_sum fun t ht => ?_
      have h3 := (abs_le.1 (QS_shift_neg (x := x) (N := N) i t (hSt i))).2
      have ht' : (t : ℤ) ≤ 3 := by have := mem_range.1 ht; exact_mod_cast this.le
      have : 4 * (t : ℤ) * 1 * N ≤ 12 * N := by nlinarith
      linarith
    rw [sum_const, card_range, nsmul_eq_mul] at h2
    push_cast at h2
    linarith
  -- every bar has deficiency at least `10` on its sides
  have hY10 : ∀ u : Fin 3, 10 * QS x N (St P 3 u) ≤ QS x N (fun p => Ci P 3 u p * Y P u p) + 1080 * N := by
    intro u
    have pw : ∀ p, 10 * St P 3 u p ≤ ∑ t ∈ range 3, St P 3 u p * Y P u (p + (t : ℤ) • e u) := by
      intro p
      unfold St
      split_ifs with h
      · simp only [one_mul, mul_one]; exact bar_ten hP hmax h
      · simp
    have h1 := QS_le (x := x) (N := N) pw
    rw [QS_mul, QS_sum (range 3) (fun t p => St P 3 u p * Y P u (p + (t : ℤ) • e u))] at h1
    have hr : QS x N (fun p => Ci P 3 u p * Y P u p) =
        ∑ t ∈ range 3, QS x N (fun p => St P 3 u (p - (t : ℤ) • e u) * Y P u p) := by
      rw [← QS_sum (range 3) (fun t p => St P 3 u (p - (t : ℤ) • e u) * Y P u p)]
      unfold Ci; simp only [sum_mul]
    have h2 : ∑ t ∈ range 3, QS x N (fun p => St P 3 u p * Y P u (p + (t : ℤ) • e u)) ≤
        ∑ t ∈ range 3, (QS x N (fun p => St P 3 u (p - (t : ℤ) • e u) * Y P u p) + 360 * N) := by
      refine sum_le_sum fun t ht => ?_
      have hf : ∀ p, |St P 3 u p * Y P u (p + (t : ℤ) • e u)| ≤ 30 := fun p => by
        have a := St01 (P := P) (k := 3) u p
        have b := Y_bounds hP u (p + (t : ℤ) • e u)
        rw [abs_le]; constructor <;> nlinarith
      have h3 := QS_shift_neg (x := x) (N := N) u t hf
      simp only [sub_add_cancel] at h3
      have h4 := (abs_le.1 h3).1
      have ht' : (t : ℤ) ≤ 3 := by have := mem_range.1 ht; exact_mod_cast this.le
      have : 4 * (t : ℤ) * 30 * N ≤ 360 * N := by nlinarith
      linarith
    rw [sum_add_distrib, sum_const, card_range, nsmul_eq_mul] at h2
    push_cast at h2
    rw [hr]
    linarith
  -- each gap is counted at most twice
  have hCW : QS x N (fun p => Ci P 3 0 p * Y P 0 p) + QS x N (fun p => Ci P 3 1 p * Y P 1 p) +
      QS x N (fun p => Ci P 3 2 p * Y P 2 p) ≤ QS x N (V P 3) := by
    have pw : ∀ p, (Ci P 3 0 p * Y P 0 p + Ci P 3 1 p * Y P 1 p) + Ci P 3 2 p * Y P 2 p ≤ V P 3 p := by
      intro p
      have hY := fun u => Y_bounds hP u p
      have hV0 : 0 ≤ V P 3 p := (hY 0).1.trans (hY 0).2.1
      have hc := cover_eq hk hP p
      rw [Fin.sum_univ_three] at hc
      have m0 := mul_le_mul_of_nonneg_left (hY 0).2.1 (Ci_nonneg (P := P) (k := 3) 0 p)
      have m1 := mul_le_mul_of_nonneg_left (hY 1).2.1 (Ci_nonneg (P := P) (k := 3) 1 p)
      have m2 := mul_le_mul_of_nonneg_left (hY 2).2.1 (Ci_nonneg (P := P) (k := 3) 2 p)
      have m3 := mul_le_mul_of_nonneg_right (Cc01 (P := P) p).2 hV0
      have e3 : Ci P 3 0 p * V P 3 p + Ci P 3 1 p * V P 3 p + Ci P 3 2 p * V P 3 p = Cc P p * V P 3 p := by
        rw [← hc]; ring
      linarith
    have h := QS_le (x := x) (N := N) pw
    rw [QS_add (fun p => Ci P 3 0 p * Y P 0 p + Ci P 3 1 p * Y P 1 p) (fun p => Ci P 3 2 p * Y P 2 p),
      QS_add (fun p => Ci P 3 0 p * Y P 0 p) (fun p => Ci P 3 1 p * Y P 1 p)] at h
    exact h
  have hT : ∀ i : Fin 3, QS x N (T P 3 i) ≤ 4 * QS x N (Ct P 3 i) + 2 * QS x N (D2 P i) + 24 * N := by
    intro i
    have hsplit : QS x N (T P 3 i) = 2 * QS x N (fun p => Ct P 3 i (p + e i)) + 2 * QS x N (Ct P 3 i) +
        QS x N (fun p => D2 P i (p + e i + e i)) + QS x N (D2 P i) := by
      simp only [QS, T, sum_add_distrib, mul_sum]
    have s1 : QS x N (fun p => Ct P 3 i (p + e i)) ≤ QS x N (Ct P 3 i) + 8 * N := by
      have h := QS_shift (x := x) (N := N) i 1 (hCt i)
      simp only [Nat.cast_one, one_smul] at h
      have := (abs_le.1 h).2; linarith
    have s2 : QS x N (fun p => D2 P i (p + e i + e i)) ≤ QS x N (D2 P i) + 8 * N := by
      have h := QS_shift (x := x) (N := N) i 2 (hD2 i)
      simp only [Nat.cast_ofNat, two_smul, ← add_assoc] at h
      have := (abs_le.1 h).2; linarith
    rw [hsplit]; linarith
  have hV : QS x N (V P 3) = QS x N (T P 3 0) + QS x N (T P 3 1) + QS x N (T P 3 2) := by
    rw [show V P 3 = fun p => ∑ i : Fin 3, T P 3 i p from rfl, QS_sum univ (fun i p => T P 3 i p), Fin.sum_univ_three]
  have s0 := step 0; have s1 := step 1; have s2 := step 2
  have y0 := hY10 0; have y1 := hY10 1; have y2 := hY10 2
  have t0 := hT 0; have t1 := hT 1; have t2 := hT 2
  have c0 := hS 0; have c1 := hS 1; have c2 := hS 2
  linarith

theorem ratio_lower3 (hP : IsPacking 3 P) (hmax : IsMaximal 3 P) (x : Cell) {N : ℕ} (hN : 0 < N) :
    1 / 2 - (500 : ℝ) / N ≤ ratio P x N := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have h1 : (N : ℝ) ^ 2 - 1000 * N ≤ 2 * count P x N := by exact_mod_cast lower_count3 hP hmax x N
  have h2 : 1 / 2 - (500 : ℝ) / N = ((N : ℝ) ^ 2 - 1000 * N) / (2 * (N : ℝ) ^ 2) := by
    field_simp
    ring
  unfold ratio
  rw [h2, div_le_div_iff₀ (by positivity) (by positivity)]
  nlinarith [mul_le_mul_of_nonneg_right h1 (show (0 : ℝ) ≤ (N : ℝ) ^ 2 by positivity)]

/-- **Corollary 4 of the paper**, `t(3) ≥ 1/2`, for every maximal packing by bars of three cells: the lower density is at least
`1/2` for every corner of the squares. The packing need not be periodic. -/
theorem lower_bound3 (hP : IsPacking 3 P) (hmax : IsMaximal 3 P) (x : Cell) : 1 / 2 ≤ lowerDensity P x := by
  have lim : Filter.Tendsto (fun N : ℕ => 1 / 2 - (500 : ℝ) / N) Filter.atTop (nhds (1 / 2 - 0)) :=
    tendsto_const_nhds.sub (tendsto_const_div_atTop_nhds_zero_nat _)
  rw [sub_zero] at lim
  rw [← lim.liminf_eq]
  refine Filter.liminf_le_liminf ?_ lim.isBoundedUnder_ge (ratio_bdd_above x).isCoboundedUnder_ge
  filter_upwards [Filter.eventually_gt_atTop 0] with N hN
  exact ratio_lower3 hP hmax x hN

end Three

/-! ## The number `t(k)` and Theorem 1 (a) -/

theorem covered_shift {P : Set (Set Cell)} {a : Cell} (h : Inv P a) (z : Cell) : z + a ∈ covered P ↔ z ∈ covered P := by
  constructor
  · rintro ⟨B, hB, hz⟩
    refine ⟨shift (-a) B, (h _).1 ?_, ?_⟩
    · convert hB using 1; ext w; simp [shift]
    · simpa [shift] using hz
  · rintro ⟨B, hB, hz⟩
    exact ⟨shift a B, (h B).2 hB, by simpa [shift] using hz⟩

theorem covered_mul {P : Set (Set Cell)} {a : Cell} (h : Inv P a) (m : ℤ) (z : Cell) :
    z + m • a ∈ covered P ↔ z ∈ covered P := by
  induction m using Int.induction_on with
  | zero => simp
  | succ i ih => rw [add_smul, one_smul, ← add_assoc, covered_shift h, ih]
  | pred i ih =>
    have h1 := covered_shift h (z + (-(i : ℤ) - 1) • a)
    rw [show z + (-(i : ℤ) - 1) • a + a = z + (-(i : ℤ)) • a by rw [sub_smul, one_smul]; abel] at h1
    exact h1.symm.trans ih

/-- Every periodic packing has a density. So the infimum in the definition of `t` is over all periodic maximal packings. -/
theorem periodic_density {P : Set (Set Cell)} (h : IsPeriodic P) : ∃ d, HasDensity P d := by
  classical
  obtain ⟨a, b, hd, ha, hb⟩ := h
  set n := (det2 a b).natAbs with hn
  have hn0 : 0 < n := Int.natAbs_pos.2 hd
  have hs : (n : ℤ) = (det2 a b).sign * det2 a b := by rw [hn, Int.natCast_natAbs, Int.sign_mul_self_eq_abs]
  have key : ∀ (u v : ℤ) (z : Cell), z + u • a + v • b ∈ covered P ↔ z ∈ covered P := fun u v z => by
    rw [covered_mul hb, covered_mul ha]
  have p1 : ∀ x y : ℤ, (x + n, y) ∈ covered P ↔ (x, y) ∈ covered P := fun x y => by
    rw [← key ((det2 a b).sign * b.2) (-((det2 a b).sign * a.2)) (x, y)]
    refine iff_of_eq (congrArg (· ∈ covered P) ?_)
    ext
    · simp only [Prod.fst_add, Prod.smul_fst, smul_eq_mul]; rw [hs]; unfold det2; ring
    · simp only [Prod.snd_add, Prod.smul_snd, smul_eq_mul]; ring
  have p2 : ∀ x y : ℤ, (x, y + n) ∈ covered P ↔ (x, y) ∈ covered P := fun x y => by
    rw [← key (-((det2 a b).sign * b.1)) ((det2 a b).sign * a.1) (x, y)]
    refine iff_of_eq (congrArg (· ∈ covered P) ?_)
    ext
    · simp only [Prod.fst_add, Prod.smul_fst, smul_eq_mul]; ring
    · simp only [Prod.snd_add, Prod.smul_snd, smul_eq_mul]; rw [hs]; unfold det2; ring
  set G : ℤ → ℤ → ℤ := fun x y => if (x, y) ∈ covered P then 1 else 0 with hG
  refine ⟨_, density_of_count (q := (n : ℤ) ^ 2) (p := ∑ i ∈ range n, ∑ j ∈ range n, G (0 + i) (0 + j))
    (K := 2 * n ^ 3) (by positivity) fun x N => ?_⟩
  have hm := square_mean (F := G) hn0 (fun x y => by simp only [hG, p1]) (fun x y => by simp only [hG, p2])
    (fun x y => by simp only [hG]; split_ifs <;> norm_num) (fun x y => by simp only [hG]; split_ifs <;> norm_num) x.1 x.2 N
  have hc : (count P x N : ℤ) = ∑ i ∈ range N, ∑ j ∈ range N, G (x.1 + i) (x.2 + j) := count_eq P x N
  rw [hc, mul_comm (∑ i ∈ range n, ∑ j ∈ range n, G (0 + i) (0 + j))]
  exact hm

/-- The densities of the periodic maximal packings. -/
def DensSet (k : ℕ) : Set ℝ := {d | ∃ P, IsPacking k P ∧ IsMaximal k P ∧ IsPeriodic P ∧ HasDensity P d}

/-- `t(k)`: the infimum of the densities of the periodic maximal packings by bars of `k` cells. -/
noncomputable def t (k : ℕ) : ℝ := sInf (DensSet k)

theorem mem_densSet {k : ℕ} {P : Set (Set Cell)} {d : ℝ} (h1 : IsPacking k P) (h2 : IsMaximal k P) (h3 : IsPeriodic P)
    (h4 : HasDensity P d) : d ∈ DensSet k :=
  ⟨P, h1, h2, h3, h4⟩

theorem densSet_lower {k : ℕ} (hk : 2 ≤ k) : ∀ d ∈ DensSet k, 3 * k / (2 * k ^ 2 + 1 : ℝ) ≤ d := by
  rintro d ⟨P, h1, h2, -, h4⟩; exact density_ge hk h1 h2 h4

theorem t_le {k : ℕ} (hk : 2 ≤ k) {d : ℝ} (hd : d ∈ DensSet k) : t k ≤ d :=
  csInf_le ⟨3 * k / (2 * k ^ 2 + 1 : ℝ), fun d hd => densSet_lower hk d hd⟩ hd

theorem le_t {k : ℕ} (hk : 2 ≤ k) : 3 * k / (2 * k ^ 2 + 1 : ℝ) ≤ t k := by
  obtain ⟨P, h1, h2, h3, h4⟩ := prop9 hk
  exact le_csInf ⟨_, mem_densSet h1 h2 h3 h4⟩ (densSet_lower hk)

/-- **Theorem 1 (a) of AMR-2026-070**, the bounds: `3k/(2k² + 1) ≤ t(k) ≤ 2k/(k² + 1)` for every `k ≥ 2`. -/
theorem theorem1_a {k : ℕ} (hk : 2 ≤ k) : 3 * k / (2 * k ^ 2 + 1 : ℝ) ≤ t k ∧ t k ≤ 2 * k / (k ^ 2 + 1) := by
  obtain ⟨P, h1, h2, h3, h4⟩ := prop9 hk
  exact ⟨le_t hk, t_le hk (mem_densSet h1 h2 h3 h4)⟩

/-- **Theorem 1 (a) of AMR-2026-070**, the value for dominoes: `t(2) = 2/3`. -/
theorem t_two : t 2 = 2 / 3 := by
  obtain ⟨P, h1, h2, h3, h4⟩ := table_two
  apply le_antisymm (t_le (by norm_num) (mem_densSet h1 h2 h3 h4))
  have := le_t (k := 2) (by norm_num)
  norm_num at this; exact this

/-- The upper bounds of the table of Theorem 1 (c) that come from Section 7. -/
theorem table_bounds : t 3 ≤ 5 / 9 ∧ t 4 ≤ 4 / 9 ∧ t 5 ≤ 25 / 67 ∧ t 6 ≤ 10 / 31 := by
  obtain ⟨P3, a1, a2, a3, a4⟩ := table_three
  obtain ⟨P4, b1, b2, b3, b4⟩ := table_four
  obtain ⟨P5, c1, c2, c3, c4⟩ := table_five
  obtain ⟨P6, d1, d2, d3, d4⟩ := table_six
  exact ⟨t_le (by norm_num) (mem_densSet a1 a2 a3 a4), t_le (by norm_num) (mem_densSet b1 b2 b3 b4),
    t_le (by norm_num) (mem_densSet c1 c2 c3 c4), t_le (by norm_num) (mem_densSet d1 d2 d3 d4)⟩

/-- **Corollary 4 of AMR-2026-070** for `k = 3`: `1/2 ≤ t(3) ≤ 5/9`. -/
theorem t_three : 1 / 2 ≤ t 3 ∧ t 3 ≤ 5 / 9 := by
  obtain ⟨P, h1, h2, h3, h4⟩ := table_three
  refine ⟨le_csInf ⟨_, mem_densSet h1 h2 h3 h4⟩ ?_, table_bounds.1⟩
  rintro d ⟨Q, q1, q2, -, q4⟩
  have := lower_bound3 q1 q2 0
  unfold lowerDensity ratio at this
  rwa [(q4 0).liminf_eq] at this

end Bars070

#print axioms Bars070.theorem1_a
#print axioms Bars070.t_two
#print axioms Bars070.table_bounds
#print axioms Bars070.t_three
#print axioms Bars070.lower_bound3
#print axioms Bars070.lower_bound
#print axioms Bars070.lower_count
#print axioms Bars070.prop9
#print axioms Bars070.periodic_density
