import Mathlib.Data.Set.Card
import Mathlib.Data.Int.Interval
import Mathlib.Tactic
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Order.LiminfLimsup

/-!
# Maximal packings of the cubic lattice by bars: Proposition 6 and `δ₃(2) = 2/3` (AMR-2026-044)

"The paper" is AMR-2026-044, `papers/cubic-lattice-bar-packings/paper.md` in the repository `discrete-notes`. A cell is a
triple of integers. The definitions follow those of the Lean files of AMR-2026-037 (`Bars037/Defs.lean`) for the square grid,
with squares replaced by cubes and two directions by three.

Contents: the four periodic packings of Proposition 6 (`prop6_three`, …, `prop6_six`), and Section 5 for dominoes in `ℤ³`
(`delta3_two`): a periodic maximal packing with density `2/3` (`domino_upper`), and the lower bound `2N³ - 8N² ≤ 3·count` in
every cube for every maximal packing (`domino_lower`), hence lower density at least `2/3` (`lowerDensity_ge`).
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
