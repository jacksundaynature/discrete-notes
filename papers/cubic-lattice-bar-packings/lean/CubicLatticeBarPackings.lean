import Mathlib.Data.Set.Card
import Mathlib.Data.Int.Interval
import Mathlib.Tactic
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Order.LiminfLimsup

/-!
# Maximal packings of the cubic lattice by bars: Lean proofs for AMR-2026-044

"The paper" is AMR-2026-044, `papers/cubic-lattice-bar-packings/paper.md` in the repository `discrete-notes`. A cell is a
triple of integers. The definitions follow those of the Lean files of AMR-2026-037 (`Bars037/Defs.lean`) for the square grid,
with squares replaced by cubes and two directions by three.

Contents:
- Proposition 6: the four periodic packings (`prop6_three`, …, `prop6_six`).
- Section 5 for dominoes in `ℤ³` (`delta3_two`): a periodic maximal packing with density `2/3` (`domino_upper`), and the
  lower bound `2N³ - 8N² ≤ 3·count` in every cube for every maximal packing (`domino_lower`), hence lower density at least
  `2/3` (`lowerDensity_ge`).
- Proposition 1 for `d = 3` and every `m ≥ 2` (`prop1`): every maximal packing has lower density at least
  `3m / (2m² + 2m - 1)`.
- The upper bound `δ₃(m) ≤ 2m / (m² + 1)` for every `m ≥ 2` (`lift_upper`): the planar packings of AMR-2026-037, lifted as in
  Proposition 2. `bounds_m` states both bounds together.
-/

namespace Bars044

open Finset

/-! ## Definitions -/

/-- A cell of `ℤ³`. -/
abbrev Cell := ℤ × ℤ × ℤ

/-- The unit vectors of the three axis directions. -/
def e : Fin 3 → Cell
  | 0 => (1, 0, 0)
  | 1 => (0, 1, 0)
  | 2 => (0, 0, 1)

/-- The bar of `m` cells in direction `i` with the first cell `x`. -/
def bar (m : ℕ) (i : Fin 3) (x : Cell) : Set Cell := {z | ∃ t : ℕ, t < m ∧ z = x + (t : ℤ) • e i}

/-- A bar is a set of `m` consecutive cells in one of the three axis directions. -/
def IsBar (m : ℕ) (B : Set Cell) : Prop := ∃ i x, B = bar m i x

/-- A packing is a set of pairwise disjoint bars. -/
def IsPacking (m : ℕ) (P : Set (Set Cell)) : Prop := (∀ B ∈ P, IsBar m B) ∧ ∀ B ∈ P, ∀ B' ∈ P, B ≠ B' → Disjoint B B'

/-- A packing is maximal if no bar can be added: each bar that is not in it meets a bar of it. -/
def IsMaximal (m : ℕ) (P : Set (Set Cell)) : Prop := ∀ B, IsBar m B → B ∉ P → ∃ B' ∈ P, ¬ Disjoint B B'

/-- The covered cells. -/
def covered (P : Set (Set Cell)) : Set Cell := ⋃₀ P

/-- The cube of `N × N × N` cells with the corner `x`. -/
noncomputable def cube (x : Cell) (N : ℕ) : Finset Cell :=
  Finset.Ico x.1 (x.1 + N) ×ˢ Finset.Ico x.2.1 (x.2.1 + N) ×ˢ Finset.Ico x.2.2 (x.2.2 + N)

open Classical in
/-- The number of covered cells in a cube. -/
noncomputable def count (P : Set (Set Cell)) (x : Cell) (N : ℕ) : ℕ := ((cube x N).filter (· ∈ covered P)).card

/-- The set `B`, moved by `t`. -/
def shift (t : Cell) (B : Set Cell) : Set Cell := {z | z - t ∈ B}

/-- A packing is invariant under the translation by `t`. -/
def Inv (P : Set (Set Cell)) (t : Cell) : Prop := ∀ B, shift t B ∈ P ↔ B ∈ P

/-- The determinant of three vectors. -/
def det3 (a b c : Cell) : ℤ :=
  a.1 * (b.2.1 * c.2.2 - b.2.2 * c.2.1) - a.2.1 * (b.1 * c.2.2 - b.2.2 * c.1) + a.2.2 * (b.1 * c.2.1 - b.2.1 * c.1)

/-- A packing is periodic if it is invariant under three linearly independent translations. -/
def IsPeriodic (P : Set (Set Cell)) : Prop := ∃ a b c : Cell, det3 a b c ≠ 0 ∧ Inv P a ∧ Inv P b ∧ Inv P c

/-- The density is `d`: the proportion of covered cells in the cubes of `N × N × N` cells with a given corner tends to `d`. -/
def HasDensity (P : Set (Set Cell)) (d : ℝ) : Prop :=
  ∀ x, Filter.Tendsto (fun N : ℕ => (count P x N : ℝ) / (N : ℝ) ^ 3) Filter.atTop (nhds d)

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
    (count P x N : ℤ) = ∑ i ∈ range N, ∑ j ∈ range N, ∑ k ∈ range N,
      if (x.1 + i, x.2.1 + j, x.2.2 + k) ∈ covered P then 1 else 0 := by
  unfold count cube
  rw [card_filter]; push_cast
  rw [sum_product, sum_Ico_int]
  refine sum_congr rfl fun i _ => ?_
  rw [sum_product, sum_Ico_int]
  exact sum_congr rfl fun j _ => sum_Ico_int _ _ N

/-- The sum over a period of a periodic function does not depend on where it starts (as in `Bars037/Density.lean`). -/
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

/-- The sum over `N` consecutive places, compared with the mean over a period (as in `Bars037/Density.lean`). -/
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

theorem abs_sum_le {s : Finset ℕ} {f : ℕ → ℤ} {M : ℤ} (h : ∀ i, |f i| ≤ M) : |∑ i ∈ s, f i| ≤ s.card * M :=
  (abs_sum_le_sum_abs _ _).trans ((sum_le_sum fun i _ => h i).trans (by rw [sum_const, nsmul_eq_mul]))

section Cube

variable {n : ℕ} {F : ℤ → ℤ → ℤ → ℤ}

/-- The sum of a function on a cube of side `N`, if the function is periodic with period `n` in each coordinate, compared
with its sum over a period. -/
theorem cube_mean (hn : 0 < n) (p1 : ∀ x y z, F (x + n) y z = F x y z) (p2 : ∀ x y z, F x (y + n) z = F x y z)
    (p3 : ∀ x y z, F x y (z + n) = F x y z) (h0 : ∀ x y z, 0 ≤ F x y z) (h1 : ∀ x y z, F x y z ≤ 1) (x0 y0 z0 : ℤ) (N : ℕ) :
    |(n : ℤ) ^ 3 * (∑ i ∈ range N, ∑ j ∈ range N, ∑ k ∈ range N, F (x0 + i) (y0 + j) (z0 + k))
      - (N : ℤ) ^ 3 * (∑ i ∈ range n, ∑ j ∈ range n, ∑ k ∈ range n, F (0 + i) (0 + j) (0 + k))| ≤ 3 * n ^ 4 * N ^ 2 := by
  set G : ℤ → ℤ → ℤ := fun x y => ∑ k ∈ range n, F x y (0 + k) with hG
  set H : ℤ → ℤ := fun x => ∑ j ∈ range n, G x (0 + j) with hH
  have hn' : (0 : ℤ) ≤ n := by positivity
  have hN' : (0 : ℤ) ≤ N := by positivity
  -- bounds and periodicity of G and H
  have G0 : ∀ x y, 0 ≤ G x y := fun x y => sum_nonneg fun _ _ => h0 _ _ _
  have G1 : ∀ x y, G x y ≤ n := fun x y => (sum_le_sum fun _ _ => h1 _ _ _).trans (by simp)
  have Gp2 : ∀ x y, G x (y + n) = G x y := fun x y => by simp only [hG, p2]
  have Gp1 : ∀ x y, G (x + n) y = G x y := fun x y => by simp only [hG, p1]
  have H0 : ∀ x, 0 ≤ H x := fun x => sum_nonneg fun _ _ => G0 _ _
  have H1 : ∀ x, H x ≤ n * n := fun x => (sum_le_sum fun _ _ => G1 _ _).trans (by simp)
  have Hp : ∀ x, H (x + n) = H x := fun x => by simp only [hH, Gp1]
  -- the three steps
  have E1 : |(n : ℤ) * (∑ i ∈ range N, ∑ j ∈ range N, ∑ k ∈ range N, F (x0 + i) (y0 + j) (z0 + k))
      - N * (∑ i ∈ range N, ∑ j ∈ range N, G (x0 + i) (y0 + j))| ≤ N * (N * (1 * n ^ 2)) := by
    rw [mul_sum, mul_sum, ← sum_sub_distrib]
    refine (abs_sum_le_sum_abs _ _).trans ((sum_le_sum fun i _ => ?_).trans (by rw [sum_const, card_range, nsmul_eq_mul]))
    rw [mul_sum, mul_sum, ← sum_sub_distrib]
    refine (abs_sum_le_sum_abs _ _).trans ((sum_le_sum fun j _ => ?_).trans (by rw [sum_const, card_range, nsmul_eq_mul]))
    exact mean hn (fun z => p3 _ _ z) (fun _ => h0 _ _ _) (fun _ => h1 _ _ _) z0 N
  have E2 : |(n : ℤ) * (∑ i ∈ range N, ∑ j ∈ range N, G (x0 + i) (y0 + j)) - N * (∑ i ∈ range N, H (x0 + i))|
      ≤ N * (n * n ^ 2) := by
    rw [mul_sum, mul_sum, ← sum_sub_distrib]
    refine (abs_sum_le_sum_abs _ _).trans ((sum_le_sum fun i _ => ?_).trans (by rw [sum_const, card_range, nsmul_eq_mul]))
    exact mean hn (fun y => Gp2 (x0 + i) y) (fun _ => G0 _ _) (fun _ => G1 _ _) y0 N
  have E3 : |(n : ℤ) * (∑ i ∈ range N, H (x0 + i)) - N * (∑ i ∈ range n, H (0 + i))| ≤ (n * n) * n ^ 2 :=
    mean hn Hp H0 H1 x0 N
  have hB : (∑ i ∈ range n, ∑ j ∈ range n, ∑ k ∈ range n, F (0 + i) (0 + j) (0 + k)) = ∑ i ∈ range n, H (0 + i) := rfl
  rw [hB]
  set C := ∑ i ∈ range N, ∑ j ∈ range N, ∑ k ∈ range N, F (x0 + i) (y0 + j) (z0 + k)
  set SG := ∑ i ∈ range N, ∑ j ∈ range N, G (x0 + i) (y0 + j)
  set SH := ∑ i ∈ range N, H (x0 + i)
  set B := ∑ i ∈ range n, H (0 + i)
  have key : (n : ℤ) ^ 3 * C - N ^ 3 * B = n ^ 2 * (n * C - N * SG) + (n * N) * (n * SG - N * SH) + N ^ 2 * (n * SH - N * B) := by
    ring
  rw [key]
  have a1 := abs_le.1 E1; have a2 := abs_le.1 E2; have a3 := abs_le.1 E3
  have q1 : 0 ≤ (n : ℤ) ^ 2 := by positivity
  have q2 : 0 ≤ (n : ℤ) * N := by positivity
  have q3 : 0 ≤ (N : ℤ) ^ 2 := by positivity
  rw [abs_le]; constructor
  · nlinarith [mul_le_mul_of_nonneg_left a1.1 q1, mul_le_mul_of_nonneg_left a2.1 q2, mul_le_mul_of_nonneg_left a3.1 q3]
  · nlinarith [mul_le_mul_of_nonneg_left a1.2 q1, mul_le_mul_of_nonneg_left a2.2 q2, mul_le_mul_of_nonneg_left a3.2 q3]

/-- The sum over a period does not change if the period is moved. -/
theorem box_shift (p1 : ∀ x y z, F (x + n) y z = F x y z) (p2 : ∀ x y z, F x (y + n) z = F x y z)
    (p3 : ∀ x y z, F x y (z + n) = F x y z) (s1 s2 s3 : ℤ) :
    ∑ i ∈ range n, ∑ j ∈ range n, ∑ k ∈ range n, F (s1 + i) (s2 + j) (s3 + k)
      = ∑ i ∈ range n, ∑ j ∈ range n, ∑ k ∈ range n, F (0 + i) (0 + j) (0 + k) := by
  have e3 : ∀ x y, ∑ k ∈ range n, F x y (s3 + k) = ∑ k ∈ range n, F x y (0 + k) := fun x y =>
    block (g := F x y) (fun z => p3 x y z) s3
  simp only [e3]
  have e2 : ∀ x, ∑ j ∈ range n, ∑ k ∈ range n, F x (s2 + j) (0 + k) = ∑ j ∈ range n, ∑ k ∈ range n, F x (0 + j) (0 + k) :=
    fun x => block (g := fun y => ∑ k ∈ range n, F x y (0 + k)) (fun y => by simp only [p2]) s2
  simp only [e2]
  exact block (g := fun x => ∑ j ∈ range n, ∑ k ∈ range n, F x (0 + j) (0 + k)) (fun x => by simp only [p1]) s1

end Cube

/-- An error of order `N²` does not matter for the density. -/
theorem density_of_count {P : Set (Set Cell)} {q p K : ℤ} (hq : 0 < q)
    (h : ∀ x N, |q * count P x N - p * (N : ℤ) ^ 3| ≤ K * N ^ 2) : HasDensity P (p / q) := fun x => by
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  rw [tendsto_iff_norm_sub_tendsto_zero]
  have lim : Filter.Tendsto (fun N : ℕ => ((K : ℝ) / q) / N) Filter.atTop (nhds 0) := tendsto_const_div_atTop_nhds_zero_nat _
  refine squeeze_zero' (Filter.Eventually.of_forall fun N => norm_nonneg _) ?_ lim
  filter_upwards [Filter.eventually_gt_atTop 0] with N hN
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have h1 : |(q : ℝ) * count P x N - p * (N : ℝ) ^ 3| ≤ K * N ^ 2 := by exact_mod_cast h x N
  have h2 : (count P x N : ℝ) / (N : ℝ) ^ 3 - p / q = (q * count P x N - p * (N : ℝ) ^ 3) / (q * (N : ℝ) ^ 3) := by
    field_simp
  rw [h2, Real.norm_eq_abs, abs_div, abs_of_pos (show (0 : ℝ) < q * (N : ℝ) ^ 3 by positivity), div_le_iff₀ (by positivity)]
  refine h1.trans (le_of_eq ?_)
  field_simp

/-- If every bar contains a covered cell, the packing is maximal. -/
theorem maximal_of_meets {m : ℕ} {P : Set (Set Cell)} (h : ∀ B, IsBar m B → ∃ z ∈ B, z ∈ covered P) : IsMaximal m P := by
  intro B hB _
  obtain ⟨z, hz, B', hB', hzB'⟩ := h B hB
  exact ⟨B', hB', Set.not_disjoint_iff.2 ⟨z, hz, hzB'⟩⟩

/-! ## Packings given by residues

The cell `x` has the residue `a · x mod n`. Bars in direction `i` start at the cells whose residue lies in `S i`. -/

/-- The scalar product. -/
def dot (a x : Cell) : ℤ := a.1 * x.1 + a.2.1 * x.2.1 + a.2.2 * x.2.2

/-- The coordinate `i` of `a`. -/
def comp (a : Cell) : Fin 3 → ℤ
  | 0 => a.1
  | 1 => a.2.1
  | 2 => a.2.2

theorem dot_add (a x y : Cell) : dot a (x + y) = dot a x + dot a y := by
  simp only [dot, Prod.fst_add, Prod.snd_add]; ring

theorem dot_bar (a x : Cell) (t : ℤ) (i : Fin 3) : dot a (x + t • e i) = dot a x + t * comp a i := by
  fin_cases i <;> simp [dot, e, comp] <;> ring

section Res

variable (m n : ℕ) (a : Cell) (S : Fin 3 → Finset ℤ)

/-- The packing given by residues. -/
def resP : Set (Set Cell) := {B | ∃ i x, B = bar m i x ∧ dot a x % n ∈ S i}

/-- The covered residues: `s, s + a_i, …, s + (m-1) a_i` modulo `n` for `s ∈ S i`. -/
def cov : Finset ℤ := Finset.univ.biUnion fun i : Fin 3 => (S i ×ˢ range m).image fun p => (p.1 + p.2 * comp a i) % n

/-- The finite conditions of Proposition 6: the covered residues are all different, and for every residue `x` and every
direction `i` one of `x, x + a_i, …, x + (m-1) a_i` is covered. `unit` is a vector `u` with `a · u ≡ 1 (mod n)`. -/
structure Cond : Prop where
  two : 2 ≤ m
  pos : 0 < n
  red : ∀ i, ∀ s ∈ S i, s % n = s
  dist : ∀ i j, ∀ s ∈ S i, ∀ s' ∈ S j, ∀ t ∈ range m, ∀ t' ∈ range m,
    (s + t * comp a i) % n = (s' + t' * comp a j) % n → i = j ∧ s = s' ∧ t = t'
  line : ∀ i, ∀ x ∈ range n, ∃ t ∈ range m, ((x : ℤ) + t * comp a i) % n ∈ cov m n a S
  unit : ∃ u : Cell, (n : ℤ) ∣ dot a u - 1

variable {m n a S}

theorem mem_cov {i : Fin 3} {s : ℤ} (hs : s ∈ S i) {t : ℕ} (ht : t < m) : (s + t * comp a i) % n ∈ cov m n a S :=
  mem_biUnion.2 ⟨i, mem_univ _, mem_image.2 ⟨(s, t), mem_product.2 ⟨hs, mem_range.2 ht⟩, rfl⟩⟩

theorem res_packing (h : Cond m n a S) : IsPacking m (resP m n a S) := by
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
theorem res_covered (h : Cond m n a S) (z : Cell) : z ∈ covered (resP m n a S) ↔ dot a z % n ∈ cov m n a S := by
  constructor
  · rintro ⟨B, ⟨i, x, rfl, hs⟩, t, ht, rfl⟩
    have := mem_cov (a := a) (n := n) hs ht
    rwa [Int.emod_add_emod, ← dot_bar] at this
  · intro hz
    obtain ⟨i, -, hi⟩ := mem_biUnion.1 hz
    obtain ⟨⟨s, t⟩, hp, he⟩ := mem_image.1 hi
    obtain ⟨hs, ht⟩ := mem_product.1 hp
    simp only at hs ht he
    refine ⟨bar m i (z - (t : ℤ) • e i), ⟨i, _, rfl, ?_⟩, t, mem_range.1 ht, by abel⟩
    have e1 : dot a (z - (t : ℤ) • e i) = dot a z - t * comp a i := by
      have := dot_bar a (z - (t : ℤ) • e i) t i
      rw [sub_add_cancel] at this; linarith
    rw [e1, ← Int.emod_sub_emod, ← he, Int.emod_sub_emod, add_sub_cancel_right, h.red i s hs]; exact hs

theorem res_meets (h : Cond m n a S) : ∀ B, IsBar m B → ∃ z ∈ B, z ∈ covered (resP m n a S) := by
  rintro B ⟨i, x, rfl⟩
  have hn : (0 : ℤ) < n := by exact_mod_cast h.pos
  have hx0 : 0 ≤ dot a x % n := Int.emod_nonneg _ hn.ne'
  have hx1 : dot a x % n < n := Int.emod_lt_of_pos _ hn
  obtain ⟨t, ht, hc⟩ := h.line i (dot a x % n).toNat (mem_range.2 (by omega))
  refine ⟨x + (t : ℤ) • e i, ⟨t, mem_range.1 ht, rfl⟩, (res_covered h _).2 ?_⟩
  rw [Int.toNat_of_nonneg hx0, Int.emod_add_emod] at hc
  rwa [dot_bar]

theorem res_maximal (h : Cond m n a S) : IsMaximal m (resP m n a S) := maximal_of_meets (res_meets h)

theorem shift_bar (t : Cell) (i : Fin 3) (x : Cell) : shift t (bar m i x) = bar m i (x + t) := by
  ext z
  simp only [shift, bar, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨k, hk, h⟩; exact ⟨k, hk, by rw [sub_eq_iff_eq_add.1 h]; abel⟩
  · rintro ⟨k, hk, h⟩; exact ⟨k, hk, by rw [h]; abel⟩

theorem res_inv {t : Cell} (ht : (n : ℤ) ∣ dot a t) : Inv (resP m n a S) t := by
  have key : ∀ t : Cell, (n : ℤ) ∣ dot a t → ∀ B ∈ resP m n a S, shift t B ∈ resP m n a S := by
    rintro t ⟨k, hk⟩ B ⟨i, x, rfl, hs⟩
    refine ⟨i, x + t, shift_bar t i x, ?_⟩
    rw [dot_add, hk, Int.add_mul_emod_self_left]; exact hs
  refine fun B => ⟨fun hB => ?_, key t ht B⟩
  have := key (-t) (by obtain ⟨k, hk⟩ := ht; exact ⟨-k, by simp only [dot, Prod.fst_neg, Prod.snd_neg] at hk ⊢; linarith⟩) _ hB
  convert this using 1
  ext z; simp [shift]

theorem res_periodic (h : Cond m n a S) : IsPeriodic (resP m n a S) := by
  have hn : (0 : ℤ) < n := by exact_mod_cast h.pos
  refine ⟨((n : ℤ), 0, 0), (0, (n : ℤ), 0), (0, 0, (n : ℤ)), ?_, res_inv ⟨a.1, ?_⟩, res_inv ⟨a.2.1, ?_⟩,
    res_inv ⟨a.2.2, ?_⟩⟩
  · simp only [det3]; nlinarith [pow_pos hn 3]
  all_goals simp only [dot]; ring

/-- The indicator of the covered residues, as a function of the coordinates. -/
noncomputable def F (m n : ℕ) (a : Cell) (S : Fin 3 → Finset ℤ) (x y z : ℤ) : ℤ :=
  if dot a (x, y, z) % n ∈ cov m n a S then 1 else 0

theorem F_period (x y z : ℤ) :
    F m n a S (x + n) y z = F m n a S x y z ∧ F m n a S x (y + n) z = F m n a S x y z ∧
      F m n a S x y (z + n) = F m n a S x y z := by
  refine ⟨?_, ?_, ?_⟩ <;> unfold F <;> congr 2 <;> simp only [dot]
  · rw [show a.1 * (x + n) + a.2.1 * y + a.2.2 * z = a.1 * x + a.2.1 * y + a.2.2 * z + n * a.1 by ring,
      Int.add_mul_emod_self_left]
  · rw [show a.1 * x + a.2.1 * (y + n) + a.2.2 * z = a.1 * x + a.2.1 * y + a.2.2 * z + n * a.2.1 by ring,
      Int.add_mul_emod_self_left]
  · rw [show a.1 * x + a.2.1 * y + a.2.2 * (z + n) = a.1 * x + a.2.1 * y + a.2.2 * z + n * a.2.2 by ring,
      Int.add_mul_emod_self_left]

theorem cov_range {x : ℤ} (hn : 0 < n) (hx : x ∈ cov m n a S) : 0 ≤ x ∧ x < n := by
  obtain ⟨i, -, hi⟩ := mem_biUnion.1 hx
  obtain ⟨p, -, rfl⟩ := mem_image.1 hi
  have : (0 : ℤ) < n := by exact_mod_cast hn
  exact ⟨Int.emod_nonneg _ this.ne', Int.emod_lt_of_pos _ this⟩

/-- The sum over a period of the residues: every residue occurs `n²` times. -/
theorem box_sum (h : Cond m n a S) :
    ∑ i ∈ range n, ∑ j ∈ range n, ∑ k ∈ range n, F m n a S (0 + i) (0 + j) (0 + k) = (n : ℤ) ^ 2 * (cov m n a S).card := by
  classical
  obtain ⟨u, q, hq⟩ := h.unit
  have hn : (0 : ℤ) < n := by exact_mod_cast h.pos
  set B := ∑ i ∈ range n, ∑ j ∈ range n, ∑ k ∈ range n, F m n a S (0 + i) (0 + j) (0 + k)
  have p1 := fun x y z => (F_period (m := m) (n := n) (a := a) (S := S) x y z).1
  have p2 := fun x y z => (F_period (m := m) (n := n) (a := a) (S := S) x y z).2.1
  have p3 := fun x y z => (F_period (m := m) (n := n) (a := a) (S := S) x y z).2.2
  -- `g y` is the indicator of `y mod n ∈ cov`
  set g : ℤ → ℤ := fun y => if y % n ∈ cov m n a S then 1 else 0 with hg
  have gp : ∀ y, g (y + n) = g y := fun y => by simp only [hg, Int.add_emod_right]
  have gp' : ∀ y r, g (y + n * r) = g y := fun y r => by simp only [hg, Int.add_mul_emod_self_left]
  have gsum : ∀ c : ℤ, ∑ t ∈ range n, g (c + t) = (cov m n a S).card := fun c => by
    rw [block gp c]
    simp only [hg, zero_add]
    have : ∀ t ∈ range n, (if (t : ℤ) % n ∈ cov m n a S then (1 : ℤ) else 0) = if (t : ℤ) ∈ cov m n a S then 1 else 0 :=
      fun t ht => by rw [Int.emod_eq_of_lt (by positivity) (by exact_mod_cast mem_range.1 ht)]
    rw [sum_congr rfl this, sum_boole]
    norm_cast
    refine card_bij (fun t _ => (t : ℤ)) (fun t ht => (mem_filter.1 ht).2) (fun t1 _ t2 _ e => by exact_mod_cast e) ?_
    intro x hx
    have := cov_range h.pos hx
    exact ⟨x.toNat, mem_filter.2 ⟨mem_range.2 (by omega), by rwa [Int.toNat_of_nonneg this.1]⟩, Int.toNat_of_nonneg this.1⟩
  have hshift : ∀ t : ℕ, ∑ i ∈ range n, ∑ j ∈ range n, ∑ k ∈ range n,
      F m n a S (t * u.1 + i) (t * u.2.1 + j) (t * u.2.2 + k) = B := fun t => box_shift p1 p2 p3 _ _ _
  have hF : ∀ (t i j k : ℕ), F m n a S (t * u.1 + i) (t * u.2.1 + j) (t * u.2.2 + k)
      = g (dot a ((i : ℤ), (j : ℤ), (k : ℤ)) + t + n * (t * q)) := fun t i j k => by
    simp only [F, hg]
    congr 2
    have : dot a (t * u.1 + i, t * u.2.1 + j, t * u.2.2 + k) = dot a ((i : ℤ), (j : ℤ), (k : ℤ)) + t * dot a u := by
      simp only [dot]; ring
    rw [this, show dot a u = 1 + n * q by linarith]; ring_nf
  have e1 : (n : ℤ) * B = ∑ i ∈ range n, ∑ j ∈ range n, ∑ k ∈ range n, ∑ t ∈ range n,
      F m n a S (t * u.1 + i) (t * u.2.1 + j) (t * u.2.2 + k) := by
    rw [show (n : ℤ) * B = ∑ t ∈ range n, B by rw [sum_const, card_range, nsmul_eq_mul]]
    rw [← sum_congr rfl fun t _ => hshift t]
    rw [sum_comm]; refine sum_congr rfl fun i _ => ?_
    rw [sum_comm]; refine sum_congr rfl fun j _ => ?_
    rw [sum_comm]
  have e2 : ∀ i j k : ℕ, ∑ t ∈ range n, F m n a S (t * u.1 + i) (t * u.2.1 + j) (t * u.2.2 + k) = (cov m n a S).card :=
    fun i j k => by simp only [hF, gp', gsum]
  simp only [e2, sum_const, card_range, nsmul_eq_mul] at e1
  have : (n : ℤ) * B = n * (n ^ 2 * (cov m n a S).card) := by rw [e1]; ring
  exact mul_left_cancel₀ hn.ne' this

theorem res_count (h : Cond m n a S) (x : Cell) (N : ℕ) :
    |(n : ℤ) * count (resP m n a S) x N - (cov m n a S).card * (N : ℤ) ^ 3| ≤ (3 * n ^ 2) * N ^ 2 := by
  classical
  have hn : (0 : ℤ) < n := by exact_mod_cast h.pos
  have p := fun x y z => F_period (m := m) (n := n) (a := a) (S := S) x y z
  have hc : (count (resP m n a S) x N : ℤ) =
      ∑ i ∈ range N, ∑ j ∈ range N, ∑ k ∈ range N, F m n a S (x.1 + i) (x.2.1 + j) (x.2.2 + k) := by
    rw [count_eq]
    refine sum_congr rfl fun i _ => sum_congr rfl fun j _ => sum_congr rfl fun k _ => ?_
    unfold F
    by_cases hz : (x.1 + i, x.2.1 + j, x.2.2 + k) ∈ covered (resP m n a S)
    · rw [if_pos hz, if_pos ((res_covered h _).1 hz)]
    · rw [if_neg hz, if_neg (fun h' => hz ((res_covered h _).2 h'))]
  have hm := cube_mean h.pos (fun x y z => (p x y z).1) (fun x y z => (p x y z).2.1) (fun x y z => (p x y z).2.2)
    (fun x y z => by unfold F; split_ifs <;> norm_num) (fun x y z => by unfold F; split_ifs <;> norm_num) x.1 x.2.1 x.2.2 N
  rw [← hc, box_sum h] at hm
  have key : (n : ℤ) ^ 3 * count (resP m n a S) x N - N ^ 3 * (n ^ 2 * (cov m n a S).card)
      = n ^ 2 * (n * count (resP m n a S) x N - (cov m n a S).card * N ^ 3) := by ring
  rw [key, abs_mul, abs_of_pos (by positivity)] at hm
  have : (n : ℤ) ^ 2 * |(n : ℤ) * count (resP m n a S) x N - (cov m n a S).card * N ^ 3| ≤ n ^ 2 * (3 * n ^ 2 * N ^ 2) := by
    linarith
  exact le_of_mul_le_mul_left this (by positivity)

theorem res_density (h : Cond m n a S) : HasDensity (resP m n a S) ((cov m n a S).card / n) := by
  have := density_of_count (P := resP m n a S) (q := n) (p := (cov m n a S).card) (K := 3 * n ^ 2)
    (by exact_mod_cast h.pos) (res_count h)
  push_cast at this; exact this

/-- A packing given by residues that satisfies the finite conditions is a periodic maximal packing whose density is the
proportion of covered residues. -/
theorem res_main (h : Cond m n a S) :
    IsPacking m (resP m n a S) ∧ IsMaximal m (resP m n a S) ∧ IsPeriodic (resP m n a S) ∧
      HasDensity (resP m n a S) ((cov m n a S).card / n) :=
  ⟨res_packing h, res_maximal h, res_periodic h, res_density h⟩

end Res

/-! ## The four packings of Proposition 6 -/

/-- The residues of the table of Proposition 6, by direction. -/
def S3 : Fin 3 → Finset ℤ := ![{25, 27}, {2, 5, 8}, {34, 36}]
def S4 : Fin 3 → Finset ℤ := ![{6, 35}, {22}, {25, 37}]
def S5 : Fin 3 → Finset ℤ := ![{46}, {29, 58}, {14, 18}]
def S6 : Fin 3 → Finset ℤ := ![{77}, {5, 36}, {42, 87}]

theorem cond3 : Cond 3 40 (4, 5, 15) S3 where
  two := by norm_num
  pos := by norm_num
  red := by decide +kernel
  dist := by decide +kernel
  line := by decide +kernel
  unit := ⟨(4, 0, 7), by decide⟩

theorem cond4 : Cond 4 45 (24, 23, 2) S4 where
  two := by norm_num
  pos := by norm_num
  red := by decide +kernel
  dist := by decide +kernel
  line := by decide +kernel
  unit := ⟨(0, 0, 23), by decide⟩

theorem cond5 : Cond 5 67 (64, 15, 12) S5 where
  two := by norm_num
  pos := by norm_num
  red := by decide +kernel
  dist := by decide +kernel
  line := by decide +kernel
  unit := ⟨(0, 0, 28), by decide⟩

theorem cond6 : Cond 6 93 (1, 5, 6) S6 where
  two := by norm_num
  pos := by norm_num
  red := by decide +kernel
  dist := by decide +kernel
  line := by decide +kernel
  unit := ⟨(1, 0, 0), by decide⟩

theorem card3 : (cov 3 40 (4, 5, 15) S3).card = 21 := by decide +kernel
theorem card4 : (cov 4 45 (24, 23, 2) S4).card = 20 := by decide +kernel
theorem card5 : (cov 5 67 (64, 15, 12) S5).card = 25 := by decide +kernel
theorem card6 : (cov 6 93 (1, 5, 6) S6).card = 30 := by decide +kernel

/-- **Proposition 6 of AMR-2026-044**, `m = 3`: a periodic maximal packing of `ℤ³` by bars of three cells with density `21/40`. -/
theorem prop6_three : ∃ P, IsPacking 3 P ∧ IsMaximal 3 P ∧ IsPeriodic P ∧ HasDensity P (21 / 40) := by
  obtain ⟨h1, h2, h3, h4⟩ := res_main cond3
  refine ⟨_, h1, h2, h3, ?_⟩
  rw [card3] at h4; convert h4 using 1; norm_num

/-- **Proposition 6**, `m = 4`: density `4/9`. -/
theorem prop6_four : ∃ P, IsPacking 4 P ∧ IsMaximal 4 P ∧ IsPeriodic P ∧ HasDensity P (4 / 9) := by
  obtain ⟨h1, h2, h3, h4⟩ := res_main cond4
  refine ⟨_, h1, h2, h3, ?_⟩
  rw [card4] at h4; convert h4 using 1; norm_num

/-- **Proposition 6**, `m = 5`: density `25/67`. -/
theorem prop6_five : ∃ P, IsPacking 5 P ∧ IsMaximal 5 P ∧ IsPeriodic P ∧ HasDensity P (25 / 67) := by
  obtain ⟨h1, h2, h3, h4⟩ := res_main cond5
  refine ⟨_, h1, h2, h3, ?_⟩
  rw [card5] at h4; convert h4 using 1; norm_num

/-- **Proposition 6**, `m = 6`: density `10/31`. -/
theorem prop6_six : ∃ P, IsPacking 6 P ∧ IsMaximal 6 P ∧ IsPeriodic P ∧ HasDensity P (10 / 31) := by
  obtain ⟨h1, h2, h3, h4⟩ := res_main cond6
  refine ⟨_, h1, h2, h3, ?_⟩
  rw [card6] at h4; convert h4 using 1; norm_num


/-! ## Dominoes: `δ₃(2) = 2/3`

Section 5 of the paper: `δ_d(2) = 2/3` for all `d ≥ 2`. Here `d = 3`. The upper bound is the packing of the paper (cells with
`x₁ + x₂ + x₃ ≡ 0 (mod 3)` empty, dominoes in direction 1 starting at the cells with `x₁ + x₂ + x₃ ≡ 1`). The lower bound is the
counting argument of the paper, done in a cube with an error of order `N²`. -/

/-- The dominoes of the paper. -/
def S2 : Fin 3 → Finset ℤ := ![{1}, ∅, ∅]

theorem cond2 : Cond 2 3 (1, 1, 1) S2 where
  two := by norm_num
  pos := by norm_num
  red := by decide +kernel
  dist := by decide +kernel
  line := by decide +kernel
  unit := ⟨(1, 0, 0), by decide⟩

theorem card2 : (cov 2 3 (1, 1, 1) S2).card = 2 := by decide +kernel

/-- **Section 5 of AMR-2026-044**, upper bound for `d = 3`: a periodic maximal packing of `ℤ³` by dominoes with density `2/3`. -/
theorem domino_upper : ∃ P, IsPacking 2 P ∧ IsMaximal 2 P ∧ IsPeriodic P ∧ HasDensity P (2 / 3) := by
  obtain ⟨h1, h2, h3, h4⟩ := res_main cond2
  refine ⟨_, h1, h2, h3, ?_⟩
  rw [card2] at h4; convert h4 using 1; norm_num

theorem mem_bar2 {z x : Cell} {i : Fin 3} : z ∈ bar 2 i x ↔ z = x ∨ z = x + e i := by
  constructor
  · rintro ⟨t, ht, rfl⟩
    interval_cases t
    · left; simp
    · right; simp
  · rintro (rfl | rfl)
    · exact ⟨0, by norm_num, by simp⟩
    · exact ⟨1, by norm_num, by simp⟩

theorem bar2_inj {i j : Fin 3} {a b : Cell} (h : bar 2 i a = bar 2 j b) : i = j ∧ a = b := by
  have ha : a ∈ bar 2 j b := h ▸ mem_bar2.2 (Or.inl rfl)
  have ha' : a + e i ∈ bar 2 j b := h ▸ mem_bar2.2 (Or.inr rfl)
  have hb : b ∈ bar 2 i a := h.symm ▸ mem_bar2.2 (Or.inl rfl)
  rw [mem_bar2] at ha ha' hb
  obtain ⟨a1, a2, a3⟩ := a
  obtain ⟨b1, b2, b3⟩ := b
  fin_cases i <;> fin_cases j <;> simp [e, Prod.ext_iff] at ha ha' hb ⊢ <;> omega

/-- For a maximal packing every bar contains a covered cell. -/
theorem meets {m : ℕ} {P : Set (Set Cell)} (hm : 1 ≤ m) (h : IsMaximal m P) {B : Set Cell} (hB : IsBar m B) :
    ∃ z ∈ B, z ∈ covered P := by
  by_cases hP : B ∈ P
  · obtain ⟨i, x, rfl⟩ := hB
    exact ⟨x, ⟨0, by omega, by simp⟩, _, hP, ⟨0, by omega, by simp⟩⟩
  · obtain ⟨B', hB', hd⟩ := h B hB hP
    obtain ⟨z, h1, h2⟩ := Set.not_disjoint_iff.1 hd
    exact ⟨z, h1, B', hB', h2⟩

section Domino

variable {P : Set (Set Cell)}

open Classical in
/-- The indicator of the covered cells. -/
noncomputable def Cv (P : Set (Set Cell)) (x y z : ℤ) : ℤ := if (x, y, z) ∈ covered P then 1 else 0

open Classical in
/-- The indicator of the dominoes of the packing in direction `i` with the first cell `(x, y, z)`. -/
noncomputable def Dm (P : Set (Set Cell)) (i : Fin 3) (x y z : ℤ) : ℤ := if bar 2 i (x, y, z) ∈ P then 1 else 0

/-- The number of empty neighbours. -/
noncomputable def En (P : Set (Set Cell)) (x y z : ℤ) : ℤ :=
  (1 - Cv P (x + 1) y z) + (1 - Cv P (x - 1) y z) + (1 - Cv P x (y + 1) z) + (1 - Cv P x (y - 1) z)
    + (1 - Cv P x y (z + 1)) + (1 - Cv P x y (z - 1))

theorem Cv01 (x y z : ℤ) : 0 ≤ Cv P x y z ∧ Cv P x y z ≤ 1 := by unfold Cv; split_ifs <;> norm_num

theorem Dm01 (i : Fin 3) (x y z : ℤ) : 0 ≤ Dm P i x y z ∧ Dm P i x y z ≤ 1 := by unfold Dm; split_ifs <;> norm_num

theorem Cv_of_mem {x y z : ℤ} (h : (x, y, z) ∈ covered P) : Cv P x y z = 1 := by unfold Cv; rw [if_pos h]

theorem En01 (x y z : ℤ) : 0 ≤ En P x y z ∧ En P x y z ≤ 6 := by
  unfold En
  have := Cv01 (P := P) (x + 1) y z; have := Cv01 (P := P) (x - 1) y z; have := Cv01 (P := P) x (y + 1) z
  have := Cv01 (P := P) x (y - 1) z; have := Cv01 (P := P) x y (z + 1); have := Cv01 (P := P) x y (z - 1)
  constructor <;> linarith

/-- Two adjacent cells are not both empty. -/
theorem adjX (hmax : IsMaximal 2 P) (x y z : ℤ) : 1 ≤ Cv P x y z + Cv P (x + 1) y z := by
  obtain ⟨w, hw, hc⟩ := meets (by norm_num) hmax (B := bar 2 0 (x, y, z)) ⟨0, _, rfl⟩
  rw [mem_bar2] at hw
  have := Cv01 (P := P) x y z
  have := Cv01 (P := P) (x + 1) y z
  rcases hw with rfl | rfl
  · have := Cv_of_mem hc; linarith
  · simp only [e, Prod.mk_add_mk, add_zero] at hc; have := Cv_of_mem hc; linarith

theorem adjY (hmax : IsMaximal 2 P) (x y z : ℤ) : 1 ≤ Cv P x y z + Cv P x (y + 1) z := by
  obtain ⟨w, hw, hc⟩ := meets (by norm_num) hmax (B := bar 2 1 (x, y, z)) ⟨1, _, rfl⟩
  rw [mem_bar2] at hw
  have := Cv01 (P := P) x y z
  have := Cv01 (P := P) x (y + 1) z
  rcases hw with rfl | rfl
  · have := Cv_of_mem hc; linarith
  · simp only [e, Prod.mk_add_mk, add_zero] at hc; have := Cv_of_mem hc; linarith

theorem adjZ (hmax : IsMaximal 2 P) (x y z : ℤ) : 1 ≤ Cv P x y z + Cv P x y (z + 1) := by
  obtain ⟨w, hw, hc⟩ := meets (by norm_num) hmax (B := bar 2 2 (x, y, z)) ⟨2, _, rfl⟩
  rw [mem_bar2] at hw
  have := Cv01 (P := P) x y z
  have := Cv01 (P := P) x y (z + 1)
  rcases hw with rfl | rfl
  · have := Cv_of_mem hc; linarith
  · simp only [e, Prod.mk_add_mk, add_zero] at hc; have := Cv_of_mem hc; linarith

/-- Two bars of a packing that share a cell are equal. -/
theorem pair_eq (hP : IsPacking 2 P) {B1 B2 : Set Cell} (h1 : B1 ∈ P) (h2 : B2 ∈ P) {p : Cell} (p1 : p ∈ B1) (p2 : p ∈ B2) :
    B1 = B2 := by
  by_contra hne
  exact Set.disjoint_left.1 (hP.2 _ h1 _ h2 hne) p1 p2

open Classical in
theorem pair_le (hP : IsPacking 2 P) {B1 B2 : Set Cell} (hne : B1 ≠ B2) {p : Cell} (p1 : p ∈ B1) (p2 : p ∈ B2) :
    (if B1 ∈ P then (1 : ℤ) else 0) + (if B2 ∈ P then (1 : ℤ) else 0) ≤ 1 := by
  split_ifs with h1 h2
  · exact absurd (pair_eq hP h1 h2 p1 p2) hne
  all_goals norm_num

open Classical in
theorem dm_le (hB : (if B ∈ P then (1 : ℤ) else 0) = 1) {p : Cell} (hp : p ∈ B) : p ∈ covered P := by
  split_ifs at hB with h
  · exact ⟨B, h, hp⟩
  · norm_num at hB

/-- Every covered cell lies in exactly one domino of the packing: at most one, -/
theorem at_most (hP : IsPacking 2 P) (x y z : ℤ) :
    Dm P 0 x y z + Dm P 0 (x - 1) y z + Dm P 1 x y z + Dm P 1 x (y - 1) z + Dm P 2 x y z + Dm P 2 x y (z - 1) ≤ Cv P x y z := by
  classical
  have m0 : (x, y, z) ∈ bar 2 0 (x, y, z) := by rw [mem_bar2]; simp [e]
  have m1 : (x, y, z) ∈ bar 2 0 (x - 1, y, z) := by rw [mem_bar2]; simp [e]
  have m2 : (x, y, z) ∈ bar 2 1 (x, y, z) := by rw [mem_bar2]; simp [e]
  have m3 : (x, y, z) ∈ bar 2 1 (x, y - 1, z) := by rw [mem_bar2]; simp [e]
  have m4 : (x, y, z) ∈ bar 2 2 (x, y, z) := by rw [mem_bar2]; simp [e]
  have m5 : (x, y, z) ∈ bar 2 2 (x, y, z - 1) := by rw [mem_bar2]; simp [e]
  have q01 := pair_le hP (B1 := bar 2 0 (x, y, z)) (B2 := bar 2 0 (x - 1, y, z)) (fun h => by obtain ⟨h1, h2⟩ := bar2_inj h; (simp only [Prod.mk.injEq] at h2; omega)) (m0) (m1)
  have q02 := pair_le hP (B1 := bar 2 0 (x, y, z)) (B2 := bar 2 1 (x, y, z)) (fun h => by obtain ⟨h1, h2⟩ := bar2_inj h; exact absurd h1 (by decide)) (m0) (m2)
  have q03 := pair_le hP (B1 := bar 2 0 (x, y, z)) (B2 := bar 2 1 (x, y - 1, z)) (fun h => by obtain ⟨h1, h2⟩ := bar2_inj h; exact absurd h1 (by decide)) (m0) (m3)
  have q04 := pair_le hP (B1 := bar 2 0 (x, y, z)) (B2 := bar 2 2 (x, y, z)) (fun h => by obtain ⟨h1, h2⟩ := bar2_inj h; exact absurd h1 (by decide)) (m0) (m4)
  have q05 := pair_le hP (B1 := bar 2 0 (x, y, z)) (B2 := bar 2 2 (x, y, z - 1)) (fun h => by obtain ⟨h1, h2⟩ := bar2_inj h; exact absurd h1 (by decide)) (m0) (m5)
  have q12 := pair_le hP (B1 := bar 2 0 (x - 1, y, z)) (B2 := bar 2 1 (x, y, z)) (fun h => by obtain ⟨h1, h2⟩ := bar2_inj h; exact absurd h1 (by decide)) (m1) (m2)
  have q13 := pair_le hP (B1 := bar 2 0 (x - 1, y, z)) (B2 := bar 2 1 (x, y - 1, z)) (fun h => by obtain ⟨h1, h2⟩ := bar2_inj h; exact absurd h1 (by decide)) (m1) (m3)
  have q14 := pair_le hP (B1 := bar 2 0 (x - 1, y, z)) (B2 := bar 2 2 (x, y, z)) (fun h => by obtain ⟨h1, h2⟩ := bar2_inj h; exact absurd h1 (by decide)) (m1) (m4)
  have q15 := pair_le hP (B1 := bar 2 0 (x - 1, y, z)) (B2 := bar 2 2 (x, y, z - 1)) (fun h => by obtain ⟨h1, h2⟩ := bar2_inj h; exact absurd h1 (by decide)) (m1) (m5)
  have q23 := pair_le hP (B1 := bar 2 1 (x, y, z)) (B2 := bar 2 1 (x, y - 1, z)) (fun h => by obtain ⟨h1, h2⟩ := bar2_inj h; (simp only [Prod.mk.injEq] at h2; omega)) (m2) (m3)
  have q24 := pair_le hP (B1 := bar 2 1 (x, y, z)) (B2 := bar 2 2 (x, y, z)) (fun h => by obtain ⟨h1, h2⟩ := bar2_inj h; exact absurd h1 (by decide)) (m2) (m4)
  have q25 := pair_le hP (B1 := bar 2 1 (x, y, z)) (B2 := bar 2 2 (x, y, z - 1)) (fun h => by obtain ⟨h1, h2⟩ := bar2_inj h; exact absurd h1 (by decide)) (m2) (m5)
  have q34 := pair_le hP (B1 := bar 2 1 (x, y - 1, z)) (B2 := bar 2 2 (x, y, z)) (fun h => by obtain ⟨h1, h2⟩ := bar2_inj h; exact absurd h1 (by decide)) (m3) (m4)
  have q35 := pair_le hP (B1 := bar 2 1 (x, y - 1, z)) (B2 := bar 2 2 (x, y, z - 1)) (fun h => by obtain ⟨h1, h2⟩ := bar2_inj h; exact absurd h1 (by decide)) (m3) (m5)
  have q45 := pair_le hP (B1 := bar 2 2 (x, y, z)) (B2 := bar 2 2 (x, y, z - 1)) (fun h => by obtain ⟨h1, h2⟩ := bar2_inj h; (simp only [Prod.mk.injEq] at h2; omega)) (m4) (m5)
  unfold Dm
  by_cases hc : (x, y, z) ∈ covered P
  · rw [Cv_of_mem hc]
    have r0 := Dm01 (P := P) 0 x y z; have r1 := Dm01 (P := P) 0 (x - 1) y z; have r2 := Dm01 (P := P) 1 x y z
    have r3 := Dm01 (P := P) 1 x (y - 1) z; have r4 := Dm01 (P := P) 2 x y z; have r5 := Dm01 (P := P) 2 x y (z - 1)
    unfold Dm at r0 r1 r2 r3 r4 r5
    omega
  · have e0 : ∀ (i : Fin 3) (q : Cell), (x, y, z) ∈ bar 2 i q → (if bar 2 i q ∈ P then (1 : ℤ) else 0) = 0 := by
      intro i q hq
      split_ifs with h
      · exact absurd ⟨_, h, hq⟩ hc
      · rfl
    rw [e0 _ _ m0, e0 _ _ m1, e0 _ _ m2, e0 _ _ m3, e0 _ _ m4, e0 _ _ m5]
    have := Cv01 (P := P) x y z
    linarith

/-- and at least one. -/
theorem at_least (hP : IsPacking 2 P) (x y z : ℤ) :
    Cv P x y z ≤ Dm P 0 x y z + Dm P 0 (x - 1) y z + Dm P 1 x y z + Dm P 1 x (y - 1) z + Dm P 2 x y z + Dm P 2 x y (z - 1) := by
  have r0 := Dm01 (P := P) 0 x y z; have r1 := Dm01 (P := P) 0 (x - 1) y z; have r2 := Dm01 (P := P) 1 x y z
  have r3 := Dm01 (P := P) 1 x (y - 1) z; have r4 := Dm01 (P := P) 2 x y z; have r5 := Dm01 (P := P) 2 x y (z - 1)
  by_cases hc : (x, y, z) ∈ covered P
  · rw [Cv_of_mem hc]
    obtain ⟨X, hX, hpX⟩ := hc
    obtain ⟨i, w, rfl⟩ := hP.1 X hX
    rw [mem_bar2] at hpX
    obtain ⟨w1, w2, w3⟩ := w
    have key : ∀ (i : Fin 3) (a b c : ℤ), bar 2 i (a, b, c) ∈ P → Dm P i a b c = 1 := fun i a b c h => by
      unfold Dm; rw [if_pos h]
    rcases hpX with h | h <;> fin_cases i <;> simp [e, Prod.ext_iff] at h <;> obtain ⟨rfl, rfl, rfl⟩ := h
    · have := key 0 _ _ _ hX; linarith
    · have := key 1 _ _ _ hX; linarith
    · have := key 2 _ _ _ hX; linarith
    · have := key 0 _ _ _ hX; simp only [add_sub_cancel_right]; linarith
    · have := key 1 _ _ _ hX; simp only [add_sub_cancel_right]; linarith
    · have := key 2 _ _ _ hX; simp only [add_sub_cancel_right]; linarith
  · unfold Cv; rw [if_neg hc]; linarith

theorem dm_cells {i : Fin 3} {x y z : ℤ} (h : Dm P i x y z = 1) :
    Cv P x y z = 1 ∧ (match i with | 0 => Cv P (x + 1) y z | 1 => Cv P x (y + 1) z | 2 => Cv P x y (z + 1)) = 1 := by
  unfold Dm at h
  split_ifs at h with hB
  · refine ⟨Cv_of_mem ⟨_, hB, mem_bar2.2 (Or.inl rfl)⟩, ?_⟩
    have := (mem_bar2 (z := (x, y, z) + e i) (i := i) (x := (x, y, z))).2 (Or.inr rfl)
    fin_cases i <;> simp [e] at this ⊢ <;> exact Cv_of_mem ⟨_, hB, this⟩
  · norm_num at h

/-- A domino has at most six empty neighbours. -/
theorem domino_six (hmax : IsMaximal 2 P) (x y z : ℤ) :
    Dm P 0 x y z * (En P x y z + En P (x + 1) y z) ≤ 6 * Dm P 0 x y z ∧
    Dm P 1 x y z * (En P x y z + En P x (y + 1) z) ≤ 6 * Dm P 1 x y z ∧
    Dm P 2 x y z * (En P x y z + En P x y (z + 1)) ≤ 6 * Dm P 2 x y z := by
  have b := fun a b c => Cv01 (P := P) a b c
  refine ⟨?_, ?_, ?_⟩
  · rcases (show Dm P 0 x y z = 0 ∨ Dm P 0 x y z = 1 by have := Dm01 (P := P) 0 x y z; omega) with h | h
    · rw [h]; norm_num
    · obtain ⟨c1, c2⟩ := dm_cells h
      simp only at c2
      rw [h]; unfold En; simp only [add_sub_cancel_right]
      have := adjX hmax x (y + 1) z; have := adjX hmax x (y - 1) z; have := adjX hmax x y (z + 1); have := adjX hmax x y (z - 1)
      have := b (x - 1) y z; have := b (x + 1 + 1) y z
      linarith
  · rcases (show Dm P 1 x y z = 0 ∨ Dm P 1 x y z = 1 by have := Dm01 (P := P) 1 x y z; omega) with h | h
    · rw [h]; norm_num
    · obtain ⟨c1, c2⟩ := dm_cells h
      simp only at c2
      rw [h]; unfold En; simp only [add_sub_cancel_right]
      have := adjY hmax (x + 1) y z; have := adjY hmax (x - 1) y z; have := adjY hmax x y (z + 1); have := adjY hmax x y (z - 1)
      have := b x (y - 1) z; have := b x (y + 1 + 1) z
      linarith
  · rcases (show Dm P 2 x y z = 0 ∨ Dm P 2 x y z = 1 by have := Dm01 (P := P) 2 x y z; omega) with h | h
    · rw [h]; norm_num
    · obtain ⟨c1, c2⟩ := dm_cells h
      simp only at c2
      rw [h]; unfold En; simp only [add_sub_cancel_right]
      have := adjZ hmax (x + 1) y z; have := adjZ hmax (x - 1) y z; have := adjZ hmax x (y + 1) z; have := adjZ hmax x (y - 1) z
      have := b x y (z - 1); have := b x y (z + 1 + 1)
      linarith

/-- Every neighbour of an empty cell is covered. -/
theorem empty_six (hmax : IsMaximal 2 P) (x y z : ℤ) :
    6 * (1 - Cv P x y z) = (1 - Cv P x y z) * Cv P (x + 1) y z + (1 - Cv P x y z) * Cv P (x - 1) y z
      + (1 - Cv P x y z) * Cv P x (y + 1) z + (1 - Cv P x y z) * Cv P x (y - 1) z
      + (1 - Cv P x y z) * Cv P x y (z + 1) + (1 - Cv P x y z) * Cv P x y (z - 1) := by
  rcases (show Cv P x y z = 0 ∨ Cv P x y z = 1 by have := Cv01 (P := P) x y z; omega) with h | h
  · rw [h]
    have h1 := adjX hmax x y z; have h2 := adjX hmax (x - 1) y z; have h3 := adjY hmax x y z
    have h4 := adjY hmax x (y - 1) z; have h5 := adjZ hmax x y z; have h6 := adjZ hmax x y (z - 1)
    simp only [sub_add_cancel] at h2 h4 h6
    have := Cv01 (P := P) (x + 1) y z; have := Cv01 (P := P) (x - 1) y z; have := Cv01 (P := P) x (y + 1) z
    have := Cv01 (P := P) x (y - 1) z; have := Cv01 (P := P) x y (z + 1); have := Cv01 (P := P) x y (z - 1)
    rw [h] at h1 h2 h3 h4 h5 h6
    have e1 : Cv P (x + 1) y z = 1 := by linarith
    have e2 : Cv P (x - 1) y z = 1 := by linarith
    have e3 : Cv P x (y + 1) z = 1 := by linarith
    have e4 : Cv P x (y - 1) z = 1 := by linarith
    have e5 : Cv P x y (z + 1) = 1 := by linarith
    have e6 : Cv P x y (z - 1) = 1 := by linarith
    rw [e1, e2, e3, e4, e5, e6]; norm_num
  · rw [h]; ring

end Domino


/-! ### Summing over a cube -/

/-- The sum of `f` over the cube of `N × N × N` cells with the corner `x`. -/
def Q3 (x : Cell) (N : ℕ) (f : ℤ → ℤ → ℤ → ℤ) : ℤ :=
  ∑ i ∈ range N, ∑ j ∈ range N, ∑ k ∈ range N, f (x.1 + i) (x.2.1 + j) (x.2.2 + k)

section Sums

variable {x : Cell} {N : ℕ}

theorem Q3_add (f g : ℤ → ℤ → ℤ → ℤ) : Q3 x N (fun a b c => f a b c + g a b c) = Q3 x N f + Q3 x N g := by
  simp only [Q3, sum_add_distrib]

theorem Q3_sub (f g : ℤ → ℤ → ℤ → ℤ) : Q3 x N (fun a b c => f a b c - g a b c) = Q3 x N f - Q3 x N g := by
  simp only [Q3, sum_sub_distrib]

theorem Q3_mul (t : ℤ) (f : ℤ → ℤ → ℤ → ℤ) : Q3 x N (fun a b c => t * f a b c) = t * Q3 x N f := by
  simp only [Q3, mul_sum]

theorem Q3_const (t : ℤ) : Q3 x N (fun _ _ _ => t) = t * N ^ 3 := by
  simp only [Q3, sum_const, card_range, nsmul_eq_mul]; ring

theorem Q3_le {f g : ℤ → ℤ → ℤ → ℤ} (h : ∀ a b c, f a b c ≤ g a b c) : Q3 x N f ≤ Q3 x N g :=
  sum_le_sum fun _ _ => sum_le_sum fun _ _ => sum_le_sum fun _ _ => h _ _ _

theorem tele1 (g : ℤ → ℤ) (a : ℤ) (N : ℕ) : ∑ i ∈ range N, (g (a + i) - g (a + i - 1)) = g (a + N - 1) - g (a - 1) := by
  induction N with
  | zero => simp
  | succ n ih => rw [sum_range_succ, ih]; push_cast; ring_nf

theorem tele_abs {g : ℤ → ℤ} {M : ℤ} (hg : ∀ t, |g t| ≤ M) (a : ℤ) (N : ℕ) :
    |∑ i ∈ range N, (g (a + i) - g (a + i - 1))| ≤ 2 * M := by
  rw [tele1]
  have h1 := abs_le.1 (hg (a + N - 1)); have h2 := abs_le.1 (hg (a - 1))
  exact abs_le.2 ⟨by linarith, by linarith⟩

theorem N2 (M : ℤ) : (range N).card * ((range N).card * (2 * M)) = 2 * M * N ^ 2 := by
  rw [card_range]; ring

/-- A difference in the first coordinate sums to at most `2MN²`. -/
theorem Q3_tele1 {f : ℤ → ℤ → ℤ → ℤ} {M : ℤ} (hf : ∀ a b c, |f a b c| ≤ M) :
    |Q3 x N (fun a b c => f a b c - f (a - 1) b c)| ≤ 2 * M * N ^ 2 := by
  unfold Q3
  rw [sum_comm, ← N2]
  refine abs_sum_le fun j => ?_
  rw [sum_comm]
  exact abs_sum_le fun k => tele_abs (fun t => hf t _ _) _ _

theorem Q3_tele2 {f : ℤ → ℤ → ℤ → ℤ} {M : ℤ} (hf : ∀ a b c, |f a b c| ≤ M) :
    |Q3 x N (fun a b c => f a b c - f a (b - 1) c)| ≤ 2 * M * N ^ 2 := by
  unfold Q3
  rw [← N2]
  refine abs_sum_le fun i => ?_
  rw [sum_comm]
  exact abs_sum_le fun k => tele_abs (fun t => hf _ t _) _ _

theorem Q3_tele3 {f : ℤ → ℤ → ℤ → ℤ} {M : ℤ} (hf : ∀ a b c, |f a b c| ≤ M) :
    |Q3 x N (fun a b c => f a b c - f a b (c - 1))| ≤ 2 * M * N ^ 2 := by
  unfold Q3
  rw [← N2]
  exact abs_sum_le fun i => abs_sum_le fun j => tele_abs (fun t => hf _ _ t) _ _

end Sums

/-! ### The discharging -/

section Discharge

variable {P : Set (Set Cell)}

/-- The charge that moves from `p` to `p + e 0`: one unit from a covered cell to each empty neighbour, and the rest of the charge
of the first cell of a domino to its second cell. -/
noncomputable def G0 (P : Set (Set Cell)) (x y z : ℤ) : ℤ := Cv P x y z - Cv P (x + 1) y z + Dm P 0 x y z * (3 - En P x y z)
noncomputable def G1 (P : Set (Set Cell)) (x y z : ℤ) : ℤ := Cv P x y z - Cv P x (y + 1) z + Dm P 1 x y z * (3 - En P x y z)
noncomputable def G2 (P : Set (Set Cell)) (x y z : ℤ) : ℤ := Cv P x y z - Cv P x y (z + 1) + Dm P 2 x y z * (3 - En P x y z)

theorem dm_en (i : Fin 3) (x y z : ℤ) : |Dm P i x y z * (3 - En P x y z)| ≤ 3 := by
  have := En01 (P := P) x y z
  rcases (show Dm P i x y z = 0 ∨ Dm P i x y z = 1 by have := Dm01 (P := P) i x y z; omega) with h | h <;> rw [h]
  · norm_num
  · rw [one_mul, abs_le]; constructor <;> linarith

theorem G0_le (x y z : ℤ) : |G0 P x y z| ≤ 4 := by
  unfold G0; have := abs_le.1 (dm_en (P := P) 0 x y z); have := Cv01 (P := P) x y z; have := Cv01 (P := P) (x + 1) y z
  rw [abs_le]; constructor <;> linarith
theorem G1_le (x y z : ℤ) : |G1 P x y z| ≤ 4 := by
  unfold G1; have := abs_le.1 (dm_en (P := P) 1 x y z); have := Cv01 (P := P) x y z; have := Cv01 (P := P) x (y + 1) z
  rw [abs_le]; constructor <;> linarith
theorem G2_le (x y z : ℤ) : |G2 P x y z| ≤ 4 := by
  unfold G2; have := abs_le.1 (dm_en (P := P) 2 x y z); have := Cv01 (P := P) x y z; have := Cv01 (P := P) x y (z + 1)
  rw [abs_le]; constructor <;> linarith

/-- After the discharging, every cell has a nonnegative charge. A covered cell starts with `3`, an empty cell with `-6`. -/
theorem discharge (hP : IsPacking 2 P) (hmax : IsMaximal 2 P) (x y z : ℤ) :
    (G0 P x y z - G0 P (x - 1) y z) + (G1 P x y z - G1 P x (y - 1) z) + (G2 P x y z - G2 P x y (z - 1))
      ≤ 9 * Cv P x y z - 6 := by
  unfold G0 G1 G2
  simp only [sub_add_cancel]
  have lo := at_most hP x y z
  have hi := at_least hP x y z
  have r0 := Dm01 (P := P) 0 x y z; have r1 := Dm01 (P := P) 0 (x - 1) y z; have r2 := Dm01 (P := P) 1 x y z
  have r3 := Dm01 (P := P) 1 x (y - 1) z; have r4 := Dm01 (P := P) 2 x y z; have r5 := Dm01 (P := P) 2 x y (z - 1)
  have n1 := Cv01 (P := P) (x + 1) y z; have n2 := Cv01 (P := P) (x - 1) y z; have n3 := Cv01 (P := P) x (y + 1) z
  have n4 := Cv01 (P := P) x (y - 1) z; have n5 := Cv01 (P := P) x y (z + 1); have n6 := Cv01 (P := P) x y (z - 1)
  rcases (show Cv P x y z = 0 ∨ Cv P x y z = 1 by have := Cv01 (P := P) x y z; omega) with h | h
  · have a1 := adjX hmax x y z; have a2 := adjX hmax (x - 1) y z; have a3 := adjY hmax x y z
    have a4 := adjY hmax x (y - 1) z; have a5 := adjZ hmax x y z; have a6 := adjZ hmax x y (z - 1)
    simp only [sub_add_cancel] at a2 a4 a6
    have z0 : Dm P 0 x y z = 0 := by linarith
    have z1 : Dm P 0 (x - 1) y z = 0 := by linarith
    have z2 : Dm P 1 x y z = 0 := by linarith
    have z3 : Dm P 1 x (y - 1) z = 0 := by linarith
    have z4 : Dm P 2 x y z = 0 := by linarith
    have z5 : Dm P 2 x y (z - 1) = 0 := by linarith
    rw [z0, z1, z2, z3, z4, z5, h]
    linarith
  · have d0 := (domino_six hmax (x - 1) y z).1
    have d1 := (domino_six hmax x (y - 1) z).2.1
    have d2 := (domino_six hmax x y (z - 1)).2.2
    simp only [sub_add_cancel] at d0 d1 d2
    have hE : En P x y z = (1 - Cv P (x + 1) y z) + (1 - Cv P (x - 1) y z) + (1 - Cv P x (y + 1) z)
        + (1 - Cv P x (y - 1) z) + (1 - Cv P x y (z + 1)) + (1 - Cv P x y (z - 1)) := rfl
    have hst : Dm P 0 x y z + Dm P 0 (x - 1) y z + Dm P 1 x y z + Dm P 1 x (y - 1) z + Dm P 2 x y z
        + Dm P 2 x y (z - 1) = 1 := by linarith
    have key := congrArg (fun t => (3 - En P x y z) * t) hst
    rw [h]
    linarith

end Discharge

/-! ### The lower bound -/

theorem count_S3 (P : Set (Set Cell)) (x : Cell) (N : ℕ) : (count P x N : ℤ) = Q3 x N (Cv P) := by
  rw [count_eq]; rfl

/-- **Section 5 of AMR-2026-044**, lower bound for `d = 3`: in every maximal packing of `ℤ³` by dominoes, a cube of
`N × N × N` cells contains at least `(2N³ - 8N²)/3` covered cells. -/
theorem domino_lower {P : Set (Set Cell)} (hP : IsPacking 2 P) (hmax : IsMaximal 2 P) (x : Cell) (N : ℕ) :
    2 * (N : ℤ) ^ 3 - 8 * N ^ 2 ≤ 3 * count P x N := by
  have h := Q3_le (x := x) (N := N) (discharge hP hmax)
  have e1 : Q3 x N (fun a b c => 9 * Cv P a b c - 6) = 9 * count P x N - 6 * N ^ 3 := by
    rw [Q3_sub (fun a b c => 9 * Cv P a b c) (fun _ _ _ => 6), Q3_mul, Q3_const, ← count_S3]
  have e2 : Q3 x N (fun a b c => (G0 P a b c - G0 P (a - 1) b c) + (G1 P a b c - G1 P a (b - 1) c)
      + (G2 P a b c - G2 P a b (c - 1))) = Q3 x N (fun a b c => G0 P a b c - G0 P (a - 1) b c)
      + Q3 x N (fun a b c => G1 P a b c - G1 P a (b - 1) c) + Q3 x N (fun a b c => G2 P a b c - G2 P a b (c - 1)) := by
    simp only [Q3, sum_add_distrib]
  rw [e1, e2] at h
  have t0 := abs_le.1 (Q3_tele1 (x := x) (N := N) (G0_le (P := P)))
  have t1 := abs_le.1 (Q3_tele2 (x := x) (N := N) (G1_le (P := P)))
  have t2 := abs_le.1 (Q3_tele3 (x := x) (N := N) (G2_le (P := P)))
  linarith [t0.1, t1.1, t2.1]

/-! ### The lower density -/

open Filter

/-- The proportion of covered cells in the cube of `N × N × N` cells with the corner `x`. -/
noncomputable def ratio (P : Set (Set Cell)) (x : Cell) (N : ℕ) : ℝ := (count P x N : ℝ) / (N : ℝ) ^ 3

/-- The lower density: the lower limit of the proportion of covered cells. -/
noncomputable def lowerDensity (P : Set (Set Cell)) (x : Cell) : ℝ := liminf (ratio P x) atTop

section Lower

variable {P : Set (Set Cell)}

theorem ratio_le_one (x : Cell) (N : ℕ) : ratio P x N ≤ 1 := by
  have h : (count P x N : ℤ) ≤ N ^ 3 := by
    rw [count_S3, ← one_mul ((N : ℤ) ^ 3), ← Q3_const]
    exact Q3_le fun a b c => (Cv01 a b c).2
  have h' : (count P x N : ℝ) ≤ (N : ℝ) ^ 3 := by exact_mod_cast h
  exact div_le_one_of_le₀ h' (by positivity)

theorem ratio_bdd_above (x : Cell) : IsBoundedUnder (· ≤ ·) atTop (ratio P x) := isBoundedUnder_of ⟨1, ratio_le_one x⟩

theorem ratio_lower (hP : IsPacking 2 P) (hmax : IsMaximal 2 P) (x : Cell) {N : ℕ} (hN : 0 < N) :
    2 / 3 - (8 / 3 : ℝ) / N ≤ ratio P x N := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have h1 : 2 * (N : ℝ) ^ 3 - 8 * N ^ 2 ≤ 3 * count P x N := by exact_mod_cast domino_lower hP hmax x N
  have h2 : 2 / 3 - (8 / 3 : ℝ) / N = (2 * (N : ℝ) ^ 3 - 8 * N ^ 2) / (3 * (N : ℝ) ^ 3) := by
    field_simp
  unfold ratio
  rw [h2, div_le_div_iff₀ (by positivity) (by positivity)]
  nlinarith [mul_le_mul_of_nonneg_right h1 (show (0 : ℝ) ≤ (N : ℝ) ^ 3 by positivity)]

/-- **Section 5 of AMR-2026-044**, `δ₃(2) ≥ 2/3`: every maximal packing of `ℤ³` by dominoes has lower density at least `2/3`,
for every corner of the cubes. The packing need not be periodic, and need not have a density. -/
theorem lowerDensity_ge (hP : IsPacking 2 P) (hmax : IsMaximal 2 P) (x : Cell) : 2 / 3 ≤ lowerDensity P x := by
  have lim : Tendsto (fun N : ℕ => 2 / 3 - (8 / 3 : ℝ) / N) atTop (nhds (2 / 3 - 0)) :=
    tendsto_const_nhds.sub (tendsto_const_div_atTop_nhds_zero_nat _)
  rw [sub_zero] at lim
  rw [← lim.liminf_eq]
  refine liminf_le_liminf ?_ lim.isBoundedUnder_ge (ratio_bdd_above x).isCoboundedUnder_ge
  filter_upwards [eventually_gt_atTop 0] with N hN
  exact ratio_lower hP hmax x hN

/-- The same for packings that have a density. -/
theorem density_ge (hP : IsPacking 2 P) (hmax : IsMaximal 2 P) {d : ℝ} (hd : HasDensity P d) : 2 / 3 ≤ d := by
  have := lowerDensity_ge hP hmax 0
  unfold lowerDensity ratio at this
  rwa [(hd 0).liminf_eq] at this

end Lower

/-- **Section 5 of AMR-2026-044** for `d = 3`: `δ₃(2) = 2/3`. The least density of a maximal packing of `ℤ³` by dominoes is
`2/3`, and it is attained by a periodic packing. -/
theorem delta3_two : (∃ P, IsPacking 2 P ∧ IsMaximal 2 P ∧ IsPeriodic P ∧ HasDensity P (2 / 3)) ∧
    ∀ P, IsPacking 2 P → IsMaximal 2 P → ∀ x, 2 / 3 ≤ lowerDensity P x :=
  ⟨domino_upper, fun _ hP hmax x => lowerDensity_ge hP hmax x⟩

/-! ## Proposition 1 for `d = 3`

Proposition 1 of the paper: `δ_d(m) ≥ dm / (dm + (m - 1)(1 + (d - 1)m))`. Here `d = 3`, so the bound is `3m / (2m² + 2m - 1)`.
The paper counts on a torus; here the count is done in a cube, with an explicit error of order `N²`. -/

/-- The sum of `f` over the cube of `N × N × N` cells with the corner `x`. -/
def QC (x : Cell) (N : ℕ) (f : Cell → ℤ) : ℤ :=
  ∑ i ∈ range N, ∑ j ∈ range N, ∑ k ∈ range N, f (x.1 + i, x.2.1 + j, x.2.2 + k)

section QCSums

variable {x : Cell} {N : ℕ}

theorem QC_add (f g : Cell → ℤ) : QC x N (fun p => f p + g p) = QC x N f + QC x N g := by
  simp only [QC, sum_add_distrib]

theorem QC_sub (f g : Cell → ℤ) : QC x N (fun p => f p - g p) = QC x N f - QC x N g := by
  simp only [QC, sum_sub_distrib]

theorem QC_const (t : ℤ) : QC x N (fun _ => t) = t * N ^ 3 := by
  simp only [QC, sum_const, card_range, nsmul_eq_mul]; ring

theorem QC_le {f g : Cell → ℤ} (h : ∀ p, f p ≤ g p) : QC x N f ≤ QC x N g :=
  sum_le_sum fun _ _ => sum_le_sum fun _ _ => sum_le_sum fun _ _ => h _

theorem QC_sum {ι : Type*} (s : Finset ι) (f : ι → Cell → ℤ) :
    QC x N (fun p => ∑ k ∈ s, f k p) = ∑ k ∈ s, QC x N (f k) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [QC]
  | @insert a s h ih =>
    simp only [sum_insert h]
    rw [QC_add (f a) (fun p => ∑ k ∈ s, f k p), ih]

/-- Moving by `k` changes a sum along a line by at most `2kM`. -/
theorem shift1 {g : ℤ → ℤ} {M : ℤ} (hg : ∀ t, |g t| ≤ M) (a : ℤ) (N k : ℕ) :
    |∑ i ∈ range N, (g (a + i + k) - g (a + i))| ≤ 2 * k * M := by
  induction k with
  | zero => simp
  | succ k ih =>
    have e1 : ∑ i ∈ range N, (g (a + i + ((k + 1 : ℕ) : ℤ)) - g (a + i)) =
        ∑ i ∈ range N, (g (a + ((i + 1 : ℕ) : ℤ) + k) - g (a + i + k)) + ∑ i ∈ range N, (g (a + i + k) - g (a + i)) := by
      rw [← sum_add_distrib]
      refine sum_congr rfl fun i _ => ?_
      rw [show a + ((i + 1 : ℕ) : ℤ) + k = a + i + ((k + 1 : ℕ) : ℤ) by push_cast; ring]
      ring
    have e2 := sum_range_sub (fun i : ℕ => g (a + i + k)) N
    beta_reduce at e2
    rw [e1, e2]
    rw [abs_le]; push_cast
    have h1 := abs_le.1 (hg (a + N + k)); have h2 := abs_le.1 (hg (a + 0 + k)); have h3 := abs_le.1 ih
    constructor <;> linarith

theorem QC_shift0 (k : ℕ) {f : Cell → ℤ} {M : ℤ} (hf : ∀ p, |f p| ≤ M) :
    |QC x N (fun p => f (p + (k : ℤ) • e 0)) - QC x N f| ≤ 2 * k * M * N ^ 2 := by
  have hN : ((range N).card : ℤ) * ((range N).card * (2 * k * M)) = 2 * k * M * N ^ 2 := by rw [card_range]; ring
  unfold QC
  rw [← sum_sub_distrib]; simp_rw [← sum_sub_distrib]
  simp only [e, Prod.smul_mk, smul_eq_mul, mul_one, mul_zero, Prod.mk_add_mk, add_zero]
  rw [← hN, sum_comm]
  refine abs_sum_le fun j => ?_
  rw [sum_comm]
  exact abs_sum_le fun l => shift1 (fun t => hf (t, _, _)) _ _ _

theorem QC_shift1 (k : ℕ) {f : Cell → ℤ} {M : ℤ} (hf : ∀ p, |f p| ≤ M) :
    |QC x N (fun p => f (p + (k : ℤ) • e 1)) - QC x N f| ≤ 2 * k * M * N ^ 2 := by
  have hN : ((range N).card : ℤ) * ((range N).card * (2 * k * M)) = 2 * k * M * N ^ 2 := by rw [card_range]; ring
  unfold QC
  rw [← sum_sub_distrib]; simp_rw [← sum_sub_distrib]
  simp only [e, Prod.smul_mk, smul_eq_mul, mul_one, mul_zero, Prod.mk_add_mk, add_zero]
  rw [← hN]
  refine abs_sum_le fun i => ?_
  rw [sum_comm]
  exact abs_sum_le fun l => shift1 (fun t => hf (_, t, _)) _ _ _

theorem QC_shift2 (k : ℕ) {f : Cell → ℤ} {M : ℤ} (hf : ∀ p, |f p| ≤ M) :
    |QC x N (fun p => f (p + (k : ℤ) • e 2)) - QC x N f| ≤ 2 * k * M * N ^ 2 := by
  have hN : ((range N).card : ℤ) * ((range N).card * (2 * k * M)) = 2 * k * M * N ^ 2 := by rw [card_range]; ring
  unfold QC
  rw [← sum_sub_distrib]; simp_rw [← sum_sub_distrib]
  simp only [e, Prod.smul_mk, smul_eq_mul, mul_one, mul_zero, Prod.mk_add_mk, add_zero]
  rw [← hN]
  exact abs_sum_le fun i => abs_sum_le fun j => shift1 (fun t => hf (_, _, t)) _ _ _

/-- Moving by `k` cells in an axis direction changes a sum over a cube by at most `2kMN²`. -/
theorem QC_shift (i : Fin 3) (k : ℕ) {f : Cell → ℤ} {M : ℤ} (hf : ∀ p, |f p| ≤ M) :
    |QC x N (fun p => f (p + (k : ℤ) • e i)) - QC x N f| ≤ 2 * k * M * N ^ 2 := by
  fin_cases i
  · exact QC_shift0 k hf
  · exact QC_shift1 k hf
  · exact QC_shift2 k hf

theorem QC_shift_neg (i : Fin 3) (k : ℕ) {f : Cell → ℤ} {M : ℤ} (hf : ∀ p, |f p| ≤ M) :
    |QC x N (fun p => f (p - (k : ℤ) • e i)) - QC x N f| ≤ 2 * k * M * N ^ 2 := by
  have := QC_shift (x := x) (N := N) i k (f := fun p => f (p - (k : ℤ) • e i)) (fun p => hf _)
  simp only [add_sub_cancel_right] at this
  rw [abs_sub_comm]; exact this

end QCSums

section Prop1

variable {m : ℕ} {P : Set (Set Cell)}

open Classical in
/-- The indicator of the bars of the packing in direction `i` with the first cell `p`. -/
noncomputable def St (P : Set (Set Cell)) (m : ℕ) (i : Fin 3) (p : Cell) : ℤ := if bar m i p ∈ P then 1 else 0

/-- The indicator of the cells covered by a bar in direction `i`. -/
noncomputable def Ci (P : Set (Set Cell)) (m : ℕ) (i : Fin 3) (p : Cell) : ℤ :=
  ∑ t ∈ range m, St P m i (p - (t : ℤ) • e i)

open Classical in
/-- The indicator of the covered cells. -/
noncomputable def Cc (P : Set (Set Cell)) (p : Cell) : ℤ := if p ∈ covered P then 1 else 0

/-- The indicator of the obstacles on a line in direction `i`: the first cell of a bar in direction `i`, and every cell of a bar
in another direction. -/
noncomputable def Ob (P : Set (Set Cell)) (m : ℕ) (i : Fin 3) (p : Cell) : ℤ := St P m i p + Cc P p - Ci P m i p

theorem St01 (i : Fin 3) (p : Cell) : 0 ≤ St P m i p ∧ St P m i p ≤ 1 := by unfold St; split_ifs <;> norm_num

theorem Cc01 (p : Cell) : 0 ≤ Cc P p ∧ Cc P p ≤ 1 := by unfold Cc; split_ifs <;> norm_num

theorem Ci_nonneg (i : Fin 3) (p : Cell) : 0 ≤ Ci P m i p := sum_nonneg fun _ _ => (St01 _ _).1

theorem count_QC (P : Set (Set Cell)) (x : Cell) (N : ℕ) : (count P x N : ℤ) = QC x N (Cc P) := by
  rw [count_eq]; rfl

theorem barm_inj (hm : 2 ≤ m) {i j : Fin 3} {a b : Cell} (h : bar m i a = bar m j b) : i = j ∧ a = b := by
  have ha : a ∈ bar m i a := ⟨0, by omega, by simp⟩
  have ha' : a + e i ∈ bar m i a := ⟨1, by omega, by simp⟩
  have hb : b ∈ bar m j b := ⟨0, by omega, by simp⟩
  rw [h] at ha ha'
  rw [← h] at hb
  obtain ⟨s1, -, h1⟩ := ha
  obtain ⟨s2, -, h2⟩ := ha'
  obtain ⟨s3, -, h3⟩ := hb
  obtain ⟨a1, a2, a3⟩ := a
  obtain ⟨b1, b2, b3⟩ := b
  fin_cases i <;> fin_cases j <;> simp [e, Prod.ext_iff] at h1 h2 h3 ⊢ <;> omega

theorem pair_eqm (hP : IsPacking m P) {B1 B2 : Set Cell} (h1 : B1 ∈ P) (h2 : B2 ∈ P) {p : Cell} (p1 : p ∈ B1)
    (p2 : p ∈ B2) : B1 = B2 := by
  by_contra hne
  exact Set.disjoint_left.1 (hP.2 _ h1 _ h2 hne) p1 p2

theorem mem_start (i : Fin 3) (p : Cell) {t : ℕ} (ht : t < m) : p ∈ bar m i (p - (t : ℤ) • e i) :=
  ⟨t, ht, (sub_add_cancel _ _).symm⟩

/-- Every covered cell lies in exactly one bar of the packing. -/
theorem cover_eq (hm : 2 ≤ m) (hP : IsPacking m P) (p : Cell) : ∑ j : Fin 3, Ci P m j p = Cc P p := by
  classical
  simp only [Ci, St]
  rw [← sum_product', sum_boole]
  by_cases hp : p ∈ covered P
  · rw [show Cc P p = 1 by unfold Cc; rw [if_pos hp]]
    obtain ⟨B, hB, hpB⟩ := hp
    obtain ⟨j, b, rfl⟩ := hP.1 B hB
    obtain ⟨t, ht, hpt⟩ := hpB
    have hb : b = p - (t : ℤ) • e j := eq_sub_of_add_eq hpt.symm
    have hc : ((univ ×ˢ range m).filter (fun q : Fin 3 × ℕ => bar m q.1 (p - (q.2 : ℤ) • e q.1) ∈ P)).card = 1 := by
      apply le_antisymm
      · apply card_le_one.2
        rintro ⟨j1, t1⟩ h1 ⟨j2, t2⟩ h2
        simp only [mem_filter, mem_product, mem_univ, mem_range, true_and] at h1 h2
        have h3 := pair_eqm hP h1.2 h2.2 (mem_start j1 p h1.1) (mem_start j2 p h2.1)
        obtain ⟨rfl, h4⟩ := barm_inj hm h3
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

theorem Ci_le_Cc (hm : 2 ≤ m) (hP : IsPacking m P) (i : Fin 3) (p : Cell) : Ci P m i p ≤ Cc P p := by
  rw [← cover_eq hm hP p]
  exact single_le_sum (f := fun j => Ci P m j p) (fun j _ => Ci_nonneg j p) (mem_univ i)

theorem Ob01 (hm : 2 ≤ m) (hP : IsPacking m P) (i : Fin 3) (p : Cell) : 0 ≤ Ob P m i p ∧ Ob P m i p ≤ 2 := by
  unfold Ob
  have := St01 (P := P) (m := m) i p; have := Cc01 (P := P) p
  have := Ci_nonneg (P := P) (m := m) i p; have := Ci_le_Cc hm hP i p
  constructor <;> linarith

/-- On a line in direction `i`, an empty cell is followed within `m - 1` steps by an obstacle. -/
theorem point (hm : 2 ≤ m) (hP : IsPacking m P) (hmax : IsMaximal m P) (i : Fin 3) (p : Cell) :
    1 - Cc P p ≤ ∑ k ∈ Ico 1 m, Ob P m i (p + (k : ℤ) • e i) := by
  classical
  by_cases hp : p ∈ covered P
  · rw [show Cc P p = 1 by unfold Cc; rw [if_pos hp], sub_self]
    exact sum_nonneg fun k _ => (Ob01 hm hP i _).1
  · obtain ⟨z, ⟨t, ht, hz⟩, hzc⟩ := meets (by omega) hmax (B := bar m i p) ⟨i, p, rfl⟩
    have hex : ∃ k : ℕ, 1 ≤ k ∧ k < m ∧ p + (k : ℤ) • e i ∈ covered P := by
      refine ⟨t, ?_, ht, by rw [← hz]; exact hzc⟩
      rcases Nat.eq_zero_or_pos t with h0 | h0
      · subst h0; exfalso; apply hp; rw [hz] at hzc; simpa using hzc
      · exact h0
    obtain ⟨hk1, hkm, hkc⟩ := Nat.find_spec hex
    have hmin : ∀ j : ℕ, 1 ≤ j → j < Nat.find hex → p + (j : ℤ) • e i ∉ covered P :=
      fun j h1 h2 hc => Nat.find_min hex h2 ⟨h1, by omega, hc⟩
    have hCq : Cc P (p + (Nat.find hex : ℤ) • e i) = 1 := by unfold Cc; rw [if_pos hkc]
    have hle := Ci_le_Cc hm hP i (p + (Nat.find hex : ℤ) • e i)
    have h1 : 1 ≤ Ob P m i (p + (Nat.find hex : ℤ) • e i) := by
      unfold Ob
      rw [hCq]
      rcases (show Ci P m i (p + (Nat.find hex : ℤ) • e i) = 0 ∨ 0 < Ci P m i (p + (Nat.find hex : ℤ) • e i) by
        have := Ci_nonneg (P := P) (m := m) i (p + (Nat.find hex : ℤ) • e i); omega) with h0 | h0
      · have := (St01 (P := P) (m := m) i (p + (Nat.find hex : ℤ) • e i)).1; linarith
      · have hs : ∑ t ∈ range m, St P m i (p + (Nat.find hex : ℤ) • e i - (t : ℤ) • e i) ≠ 0 := ne_of_gt h0
        obtain ⟨s, hsm, hne⟩ := exists_ne_zero_of_sum_ne_zero hs
        have hB : bar m i (p + (Nat.find hex : ℤ) • e i - (s : ℤ) • e i) ∈ P := by
          unfold St at hne; split_ifs at hne with h
          · exact h
          · exact absurd rfl hne
        rcases Nat.eq_zero_or_pos s with hs0 | hs0
        · subst hs0
          have : St P m i (p + (Nat.find hex : ℤ) • e i) = 1 := by
            unfold St; rw [if_pos (by simpa using hB)]
          linarith
        · exfalso
          rw [mem_range] at hsm
          have hc : p + (Nat.find hex : ℤ) • e i - e i ∈ covered P := by
            refine ⟨_, hB, s - 1, by omega, ?_⟩
            rw [Nat.cast_sub (by omega : 1 ≤ s), Nat.cast_one, sub_smul, one_smul]; abel
          have hq : p + (Nat.find hex : ℤ) • e i - e i = p + ((Nat.find hex - 1 : ℕ) : ℤ) • e i := by
            rw [Nat.cast_sub hk1, Nat.cast_one, sub_smul, one_smul]; abel
          rw [hq] at hc
          rcases Nat.lt_or_ge 1 (Nat.find hex) with hk2 | hk2
          · exact hmin (Nat.find hex - 1) (by omega) (by omega) hc
          · rw [show Nat.find hex - 1 = 0 by omega] at hc
            simp at hc
            exact hp hc
    rw [show Cc P p = 0 by unfold Cc; rw [if_neg hp], sub_zero]
    exact h1.trans (single_le_sum (f := fun j : ℕ => Ob P m i (p + (j : ℤ) • e i)) (fun j _ => (Ob01 hm hP i _).1)
      (mem_Ico.2 ⟨hk1, hkm⟩))

/-- **Proposition 1 of AMR-2026-044** for `d = 3`, in a cube: in every maximal packing of `ℤ³` by bars of `m ≥ 2` cells, a
cube of `N × N × N` cells contains at least `(3mN³ - 18m³N²) / (2m² + 2m - 1)` covered cells. -/
theorem prop1_count (hm : 2 ≤ m) (hP : IsPacking m P) (hmax : IsMaximal m P) (x : Cell) (N : ℕ) :
    3 * (m : ℤ) * N ^ 3 - 18 * (m : ℤ) ^ 3 * N ^ 2 ≤ (2 * m ^ 2 + 2 * m - 1) * count P x N := by
  have hOb : ∀ i p, |Ob P m i p| ≤ 2 := fun i p => abs_le.2 ⟨by linarith [(Ob01 hm hP i p).1], (Ob01 hm hP i p).2⟩
  have hSt : ∀ i p, |St P m i p| ≤ 1 := fun i p =>
    abs_le.2 ⟨by linarith [(St01 (P := P) (m := m) i p).1], (St01 (P := P) (m := m) i p).2⟩
  have hm' : (2 : ℤ) ≤ m := by exact_mod_cast hm
  have hN2 : (0 : ℤ) ≤ (N : ℤ) ^ 2 := by positivity
  have step : ∀ i : Fin 3, (N : ℤ) ^ 3 - QC x N (Cc P) ≤
      ((m : ℤ) - 1) * (QC x N (St P m i) + QC x N (Cc P) - QC x N (Ci P m i) + 4 * m * N ^ 2) := by
    intro i
    have h1 := QC_le (x := x) (N := N) (point hm hP hmax i)
    rw [QC_sub (fun _ => (1 : ℤ)) (Cc P), QC_const,
      QC_sum (Ico 1 m) (fun k p => Ob P m i (p + (k : ℤ) • e i))] at h1
    have h2 : ∑ k ∈ Ico 1 m, QC x N (fun p => Ob P m i (p + (k : ℤ) • e i)) ≤
        ∑ _k ∈ Ico 1 m, (QC x N (Ob P m i) + 4 * m * N ^ 2) := by
      refine sum_le_sum fun k hk => ?_
      have h3 := (abs_le.1 (QC_shift (x := x) (N := N) i k (hOb i))).2
      have hk' : (k : ℤ) ≤ m := by have := (mem_Ico.1 hk).2; exact_mod_cast this.le
      have : 2 * (k : ℤ) * 2 * N ^ 2 ≤ 4 * m * N ^ 2 := by nlinarith
      linarith
    rw [sum_const, Nat.card_Ico, nsmul_eq_mul, Nat.cast_sub (by omega : 1 ≤ m), Nat.cast_one] at h2
    have hOb' : QC x N (Ob P m i) = QC x N (St P m i) + QC x N (Cc P) - QC x N (Ci P m i) := by
      rw [show Ob P m i = fun p => (St P m i p + Cc P p) - Ci P m i p from rfl,
        QC_sub (fun p => St P m i p + Cc P p) (Ci P m i), QC_add (St P m i) (Cc P)]
    rw [hOb'] at h2
    linarith
  have hCi : QC x N (Ci P m 0) + QC x N (Ci P m 1) + QC x N (Ci P m 2) = QC x N (Cc P) := by
    have h := QC_sum (x := x) (N := N) univ (Ci P m)
    rw [Fin.sum_univ_three] at h
    rw [← h]
    congr 1; funext p; exact cover_eq hm hP p
  have hS : ∀ i : Fin 3, (m : ℤ) * QC x N (St P m i) - 2 * m ^ 2 * N ^ 2 ≤ QC x N (Ci P m i) := by
    intro i
    have e1 : QC x N (Ci P m i) = ∑ t ∈ range m, QC x N (fun p => St P m i (p - (t : ℤ) • e i)) :=
      QC_sum (range m) (fun t p => St P m i (p - (t : ℤ) • e i))
    rw [e1]
    have h2 : ∑ _t ∈ range m, (QC x N (St P m i) - 2 * m * N ^ 2) ≤
        ∑ t ∈ range m, QC x N (fun p => St P m i (p - (t : ℤ) • e i)) := by
      refine sum_le_sum fun t ht => ?_
      have h3 := (abs_le.1 (QC_shift_neg (x := x) (N := N) i t (hSt i))).1
      have ht' : (t : ℤ) ≤ m := by have := mem_range.1 ht; exact_mod_cast this.le
      have : 2 * (t : ℤ) * 1 * N ^ 2 ≤ 2 * m * N ^ 2 := by nlinarith
      linarith
    rw [sum_const, card_range, nsmul_eq_mul] at h2
    linarith
  have hA : 3 * ((N : ℤ) ^ 3 - QC x N (Cc P)) ≤ ((m : ℤ) - 1) *
      (QC x N (St P m 0) + QC x N (St P m 1) + QC x N (St P m 2) + 2 * QC x N (Cc P) + 12 * m * N ^ 2) := by
    have s0 := step 0; have s1 := step 1; have s2 := step 2
    have k := congrArg (fun t => ((m : ℤ) - 1) * t) hCi
    linarith
  have hB : (m : ℤ) * (QC x N (St P m 0) + QC x N (St P m 1) + QC x N (St P m 2)) ≤
      QC x N (Cc P) + 6 * m ^ 2 * N ^ 2 := by
    have := hS 0; have := hS 1; have := hS 2; linarith
  have hA' := mul_le_mul_of_nonneg_left hA (by positivity : (0 : ℤ) ≤ m)
  have hB' := mul_le_mul_of_nonneg_left hB (by linarith : (0 : ℤ) ≤ m - 1)
  have h0 : 0 ≤ (m : ℤ) ^ 2 * N ^ 2 := by positivity
  rw [count_QC]
  linarith

theorem prop1_ratio (hm : 2 ≤ m) (hP : IsPacking m P) (hmax : IsMaximal m P) (x : Cell) {N : ℕ} (hN : 0 < N) :
    3 * m / (2 * m ^ 2 + 2 * m - 1 : ℝ) - (18 * m ^ 3 / (2 * m ^ 2 + 2 * m - 1) : ℝ) / N ≤ ratio P x N := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hm' : (2 : ℝ) ≤ m := by exact_mod_cast hm
  have hq : (0 : ℝ) < 2 * m ^ 2 + 2 * m - 1 := by nlinarith
  have h1 : 3 * (m : ℝ) * N ^ 3 - 18 * (m : ℝ) ^ 3 * N ^ 2 ≤ (2 * m ^ 2 + 2 * m - 1) * count P x N := by
    exact_mod_cast prop1_count hm hP hmax x N
  have h2 : 3 * m / (2 * m ^ 2 + 2 * m - 1 : ℝ) - (18 * m ^ 3 / (2 * m ^ 2 + 2 * m - 1) : ℝ) / N =
      (3 * (m : ℝ) * N ^ 3 - 18 * (m : ℝ) ^ 3 * N ^ 2) / ((2 * m ^ 2 + 2 * m - 1) * (N : ℝ) ^ 3) := by
    field_simp
  unfold ratio
  rw [h2, div_le_div_iff₀ (mul_pos hq (by positivity)) (by positivity)]
  nlinarith [mul_le_mul_of_nonneg_right h1 (show (0 : ℝ) ≤ (N : ℝ) ^ 3 by positivity)]

/-- **Proposition 1 of AMR-2026-044** for `d = 3`: every maximal packing of `ℤ³` by bars of `m ≥ 2` cells has lower density at
least `3m / (2m² + 2m - 1)`, for every corner of the cubes. The packing need not be periodic. -/
theorem prop1 (hm : 2 ≤ m) (hP : IsPacking m P) (hmax : IsMaximal m P) (x : Cell) :
    3 * m / (2 * m ^ 2 + 2 * m - 1 : ℝ) ≤ lowerDensity P x := by
  have lim : Filter.Tendsto (fun N : ℕ => 3 * m / (2 * m ^ 2 + 2 * m - 1 : ℝ) - (18 * m ^ 3 / (2 * m ^ 2 + 2 * m - 1) : ℝ) / N)
      Filter.atTop (nhds (3 * m / (2 * m ^ 2 + 2 * m - 1 : ℝ) - 0)) :=
    tendsto_const_nhds.sub (tendsto_const_div_atTop_nhds_zero_nat _)
  rw [sub_zero] at lim
  rw [← lim.liminf_eq]
  refine Filter.liminf_le_liminf ?_ lim.isBoundedUnder_ge (ratio_bdd_above x).isCoboundedUnder_ge
  filter_upwards [Filter.eventually_gt_atTop 0] with N hN
  exact prop1_ratio hm hP hmax x hN

/-- The same for packings that have a density. -/
theorem prop1_density (hm : 2 ≤ m) (hP : IsPacking m P) (hmax : IsMaximal m P) {d : ℝ} (hd : HasDensity P d) :
    3 * m / (2 * m ^ 2 + 2 * m - 1 : ℝ) ≤ d := by
  have := prop1 hm hP hmax 0
  unfold lowerDensity ratio at this
  rwa [(hd 0).liminf_eq] at this

end Prop1

/-! ## The upper bound `δ₃(m) ≤ 2m/(m² + 1)`

Proposition 2 of the paper lifts a planar packing to `ℤ³` along `(x₁, x₂, x₃) ↦ (x₁ + x₂, x₃)`. Applied to the packings of
density `2m/(m² + 1)` of AMR-2026-037, this gives packings given by residues modulo `n = m² + 1` with `a = (m, m, 1)`: bars in
direction 1 start at the cells with `a · x ≡ m`, bars in direction 3 at the cells with `a · x ≡ 0`, and there are no bars in
direction 2. The conditions of `Cond` are proved here for every `m ≥ 2`. -/

/-- The residues of the lifted packing, by direction. -/
def SL (m : ℕ) : Fin 3 → Finset ℤ := ![{(m : ℤ)}, ∅, {0}]

theorem emod_shift {A B : ℤ} {n : ℕ} (k : ℤ) (h : A = B + (n : ℤ) * k) : A % n = B % n := by
  rw [h, Int.add_mul_emod_self_left]

theorem fin3_cases (i : Fin 3) : i = 0 ∨ i = 1 ∨ i = 2 := by fin_cases i <;> simp

/-- The number of covered residues, when they are all different. -/
theorem card_cov {m n : ℕ} {a : Cell} {S : Fin 3 → Finset ℤ} (h : Cond m n a S) :
    (cov m n a S).card = ∑ i, (S i).card * m := by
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

section Lift

variable {m : ℕ}

theorem lift_line_m (hm : 2 ≤ m) {c : ℤ} (hc : c = m) {x : ℕ} (hx : x < m ^ 2 + 1) :
    ∃ t ∈ range m, ((x : ℤ) + t * c) % ((m ^ 2 + 1 : ℕ) : ℤ) ∈ cov m (m ^ 2 + 1) ((m : ℤ), (m : ℤ), 1) (SL m) := by
  subst hc
  have hxq := Nat.div_add_mod x m
  have hr := Nat.mod_lt x (by omega : 0 < m)
  have hq : x / m ≤ m := Nat.div_le_of_le_mul (by rw [sq] at hx; omega)
  generalize x / m = q at hxq hq
  generalize x % m = r at hxq hr
  have hxZ : (x : ℤ) = m * q + r := by exact_mod_cast hxq.symm
  rcases Nat.eq_zero_or_pos q with hq0 | hq0
  · refine ⟨0, mem_range.2 (by omega), ?_⟩
    have hq0Z : (q : ℤ) = 0 := by exact_mod_cast hq0
    rw [emod_shift (B := 0 + (r : ℤ) * comp ((m : ℤ), (m : ℤ), 1) 2) 0
      (by simp only [comp]; push_cast; linear_combination hxZ + (m : ℤ) * hq0Z)]
    exact mem_cov (by simp [SL]) hr
  · rcases Nat.eq_zero_or_pos r with hr0 | hr0
    · obtain ⟨q', hq'⟩ : ∃ q', q = q' + 1 := ⟨q - 1, by omega⟩
      have hqZ : (q : ℤ) = q' + 1 := by exact_mod_cast hq'
      have hr0Z : (r : ℤ) = 0 := by exact_mod_cast hr0
      refine ⟨0, mem_range.2 (by omega), ?_⟩
      rw [emod_shift (B := (m : ℤ) + (q' : ℤ) * comp ((m : ℤ), (m : ℤ), 1) 0) 0
        (by simp only [comp]; push_cast; linear_combination hxZ + (m : ℤ) * hqZ + hr0Z)]
      exact mem_cov (by simp [SL]) (by omega)
    · obtain ⟨r', hr'⟩ : ∃ r', r = r' + 1 := ⟨r - 1, by omega⟩
      obtain ⟨t, ht⟩ : ∃ t, m = q + t := ⟨m - q, by omega⟩
      have hrZ : (r : ℤ) = r' + 1 := by exact_mod_cast hr'
      have htZ : (m : ℤ) = q + t := by exact_mod_cast ht
      refine ⟨t, mem_range.2 (by omega), ?_⟩
      rw [emod_shift (B := 0 + (r' : ℤ) * comp ((m : ℤ), (m : ℤ), 1) 2) 1
        (by simp only [comp]; push_cast; linear_combination hxZ + hrZ - (m : ℤ) * htZ)]
      exact mem_cov (by simp [SL]) (by omega)

theorem lift_line_1 (hm : 2 ≤ m) {c : ℤ} (hc : c = 1) {x : ℕ} (hx : x < m ^ 2 + 1) :
    ∃ t ∈ range m, ((x : ℤ) + t * c) % ((m ^ 2 + 1 : ℕ) : ℤ) ∈ cov m (m ^ 2 + 1) ((m : ℤ), (m : ℤ), 1) (SL m) := by
  subst hc
  have hxq := Nat.div_add_mod x m
  have hr := Nat.mod_lt x (by omega : 0 < m)
  have hq : x / m ≤ m := Nat.div_le_of_le_mul (by rw [sq] at hx; omega)
  generalize x / m = q at hxq hq
  generalize x % m = r at hxq hr
  have hxZ : (x : ℤ) = m * q + r := by exact_mod_cast hxq.symm
  rcases Nat.eq_zero_or_pos q with hq0 | hq0
  · refine ⟨0, mem_range.2 (by omega), ?_⟩
    have hq0Z : (q : ℤ) = 0 := by exact_mod_cast hq0
    rw [emod_shift (B := 0 + (r : ℤ) * comp ((m : ℤ), (m : ℤ), 1) 2) 0
      (by simp only [comp]; push_cast; linear_combination hxZ + (m : ℤ) * hq0Z)]
    exact mem_cov (by simp [SL]) hr
  · rcases Nat.eq_zero_or_pos r with hr0 | hr0
    · obtain ⟨q', hq'⟩ : ∃ q', q = q' + 1 := ⟨q - 1, by omega⟩
      have hqZ : (q : ℤ) = q' + 1 := by exact_mod_cast hq'
      have hr0Z : (r : ℤ) = 0 := by exact_mod_cast hr0
      refine ⟨0, mem_range.2 (by omega), ?_⟩
      rw [emod_shift (B := (m : ℤ) + (q' : ℤ) * comp ((m : ℤ), (m : ℤ), 1) 0) 0
        (by simp only [comp]; push_cast; linear_combination hxZ + (m : ℤ) * hqZ + hr0Z)]
      exact mem_cov (by simp [SL]) (by omega)
    · have hqm : q < m := by
        by_contra hc
        have h1 := Nat.mul_le_mul_left m (not_lt.1 hc)
        rw [sq] at hx
        omega
      obtain ⟨t, ht⟩ : ∃ t, m = r + t := ⟨m - r, by omega⟩
      have htZ : (m : ℤ) = r + t := by exact_mod_cast ht
      refine ⟨t, mem_range.2 (by omega), ?_⟩
      rw [emod_shift (B := (m : ℤ) + (q : ℤ) * comp ((m : ℤ), (m : ℤ), 1) 0) 0
        (by simp only [comp]; push_cast; linear_combination hxZ - htZ)]
      exact mem_cov (by simp [SL]) hqm

theorem lift_val0 {t : ℕ} (ht : t < m) : ((m : ℤ) + t * m) % ((m ^ 2 + 1 : ℕ) : ℤ) = m + t * m := by
  have h1 : (t : ℤ) + 1 ≤ m := by exact_mod_cast ht
  have h2 := mul_le_mul_of_nonneg_right h1 (by positivity : (0 : ℤ) ≤ m)
  apply Int.emod_eq_of_lt (by positivity)
  push_cast; nlinarith

theorem lift_val2 {t : ℕ} (ht : t < m) : ((0 : ℤ) + t * 1) % ((m ^ 2 + 1 : ℕ) : ℤ) = t := by
  have h1 : (t : ℤ) + 1 ≤ m := by exact_mod_cast ht
  rw [zero_add, mul_one]
  apply Int.emod_eq_of_lt (by positivity)
  push_cast; nlinarith

theorem lift_dist (hm : 2 ≤ m) : ∀ i j, ∀ s ∈ SL m i, ∀ s' ∈ SL m j, ∀ t ∈ range m, ∀ t' ∈ range m,
    (s + t * comp ((m : ℤ), (m : ℤ), 1) i) % ((m ^ 2 + 1 : ℕ) : ℤ) =
      (s' + t' * comp ((m : ℤ), (m : ℤ), 1) j) % ((m ^ 2 + 1 : ℕ) : ℤ) → i = j ∧ s = s' ∧ t = t' := by
  intro i j s hs s' hs' t ht t' ht' h
  rw [mem_range] at ht ht'
  have hm0 : (0 : ℤ) < m := by exact_mod_cast (by omega : 0 < m)
  have h0 : (0 : ℤ) ≤ t * m := by positivity
  have h0' : (0 : ℤ) ≤ t' * m := by positivity
  have hlt : (t : ℤ) < m := by exact_mod_cast ht
  have hlt' : (t' : ℤ) < m := by exact_mod_cast ht'
  rcases fin3_cases i with rfl | rfl | rfl <;> rcases fin3_cases j with rfl | rfl | rfl <;>
    simp [SL] at hs hs' <;> subst hs hs' <;> simp only [comp] at h
  · rw [lift_val0 ht, lift_val0 ht'] at h
    have h3 : (t : ℤ) * m = t' * m := by linarith
    exact ⟨rfl, rfl, by exact_mod_cast mul_right_cancel₀ hm0.ne' h3⟩
  · rw [lift_val0 ht, lift_val2 ht'] at h
    exfalso; linarith
  · rw [lift_val2 ht, lift_val0 ht'] at h
    exfalso; linarith
  · rw [lift_val2 ht, lift_val2 ht'] at h
    exact ⟨rfl, rfl, by exact_mod_cast h⟩

theorem lift_cond (hm : 2 ≤ m) : Cond m (m ^ 2 + 1) ((m : ℤ), (m : ℤ), 1) (SL m) where
  two := hm
  pos := by positivity
  red := by
    intro i s hs
    rcases fin3_cases i with rfl | rfl | rfl <;> simp [SL] at hs <;> subst hs
    · apply Int.emod_eq_of_lt (by positivity)
      push_cast; nlinarith
    · simp
  dist := lift_dist hm
  line := by
    intro i x hx
    rw [mem_range] at hx
    rcases fin3_cases i with rfl | rfl | rfl
    · exact lift_line_m hm rfl hx
    · exact lift_line_m hm rfl hx
    · exact lift_line_1 hm rfl hx
  unit := ⟨(0, 0, 1), by simp [dot]⟩

/-- `δ₃(m) ≤ 2m/(m² + 1)` for every `m ≥ 2`: the planar packings of AMR-2026-037, lifted to `ℤ³` as in Proposition 2 of the
paper, are periodic maximal packings of `ℤ³` with density `2m/(m² + 1)`. -/
theorem lift_upper (hm : 2 ≤ m) :
    ∃ P, IsPacking m P ∧ IsMaximal m P ∧ IsPeriodic P ∧ HasDensity P (2 * m / (m ^ 2 + 1)) := by
  obtain ⟨h1, h2, h3, h4⟩ := res_main (lift_cond hm)
  refine ⟨_, h1, h2, h3, ?_⟩
  have hc : (cov m (m ^ 2 + 1) ((m : ℤ), (m : ℤ), 1) (SL m)).card = 2 * m := by
    rw [card_cov (lift_cond hm), Fin.sum_univ_three]
    simp [SL]; ring
  rw [hc] at h4
  convert h4 using 1
  push_cast; ring

/-- **Propositions 1 and 2 of AMR-2026-044** for `d = 3` and every `m ≥ 2`: there is a periodic maximal packing of `ℤ³` by bars
of `m` cells with density `2m/(m² + 1)`, and every maximal packing has lower density at least `3m/(2m² + 2m - 1)`. Multiplied
by `m`, the two bounds tend to `2` and to `3/2`. -/
theorem bounds_m (hm : 2 ≤ m) :
    (∃ P, IsPacking m P ∧ IsMaximal m P ∧ IsPeriodic P ∧ HasDensity P (2 * m / (m ^ 2 + 1))) ∧
      ∀ P, IsPacking m P → IsMaximal m P → ∀ x, 3 * m / (2 * m ^ 2 + 2 * m - 1 : ℝ) ≤ lowerDensity P x :=
  ⟨lift_upper hm, fun _ hP hmax x => prop1 hm hP hmax x⟩

end Lift

end Bars044

#print axioms Bars044.prop6_three
#print axioms Bars044.prop6_four
#print axioms Bars044.prop6_five
#print axioms Bars044.prop6_six
#print axioms Bars044.domino_upper
#print axioms Bars044.domino_lower
#print axioms Bars044.lowerDensity_ge
#print axioms Bars044.density_ge
#print axioms Bars044.delta3_two
#print axioms Bars044.prop1_count
#print axioms Bars044.prop1
#print axioms Bars044.prop1_density
#print axioms Bars044.lift_upper
#print axioms Bars044.bounds_m
