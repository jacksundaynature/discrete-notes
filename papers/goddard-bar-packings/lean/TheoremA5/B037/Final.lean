import B037.Main
import B037.Prop5
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Theorem A (b) of AMR-2026-037 for `m ≥ 5`, for packings as sets of bars

The definitions from `hbar` to `HasDensity` are copied from `Bars037/Defs.lean` (Section 1 of the paper). A packing
that is a set of bars is turned into a `Packing m m` (the first cells of its horizontal and vertical bars), and
`bound_int` gives `theoremA_b`. `lowerDensity_ge` and `density_ge` follow as for `m = 4` in `TheoremB4`.
-/

namespace Bars037ge5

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

/-- The density is `d`: the proportion of covered cells in the squares of `N × N` cells with a given corner tends to `d`. -/
def HasDensity (P : Set (Set (ℤ × ℤ))) (d : ℝ) : Prop :=
  ∀ r c, Filter.Tendsto (fun N : ℕ => (count P r c N : ℝ) / (N : ℝ) ^ 2) Filter.atTop (nhds d)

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

/-! ## From sets of bars to `Packing m m` -/

variable {m : ℕ} {P : Set (Set (ℤ × ℤ))}

/-- The first cells of the horizontal and of the vertical bars of a packing. -/
def toPk (hm : 2 ≤ m) (hP : IsPacking m P) : Bars037B.Packing m m where
  H := {p | hbar m p.1 p.2 ∈ P}
  V := {p | vbar m p.1 p.2 ∈ P}
  hh := fun p hp q hq hne => hP.2 _ hp _ hq fun h => hne (Prod.ext (hbar_inj (by omega) h).1 (hbar_inj (by omega) h).2)
  vv := fun p hp q hq hne => hP.2 _ hp _ hq fun h => hne (Prod.ext (vbar_inj (by omega) h).1 (vbar_inj (by omega) h).2)
  hv := fun p hp q hq => hP.2 _ hp _ hq (hbar_ne_vbar hm)

theorem toPk_covered (hm : 2 ≤ m) (hP : IsPacking m P) (z : ℤ × ℤ) : (toPk hm hP).covered z ↔ z ∈ covered P := by
  constructor
  · rintro (⟨p, hp, hz⟩ | ⟨p, hp, hz⟩)
    · exact ⟨_, hp, hz⟩
    · exact ⟨_, hp, hz⟩
  · rintro ⟨B, hB, hz⟩
    obtain ⟨r, c, rfl | rfl⟩ := hP.1 B hB
    · exact Or.inl ⟨(r, c), hB, hz⟩
    · exact Or.inr ⟨(r, c), hB, hz⟩

theorem toPk_maximal (hm : 2 ≤ m) (hP : IsPacking m P) (hmax : IsMaximal m P) : (toPk hm hP).IsMaximal := by
  constructor
  · intro p
    by_cases h : hbar m p.1 p.2 ∈ P
    · exact ⟨p, ⟨rfl, le_rfl, by omega⟩, (toPk_covered hm hP p).2 ⟨_, h, rfl, le_rfl, by omega⟩⟩
    · obtain ⟨B', hB', hd⟩ := hmax _ ⟨p.1, p.2, Or.inl rfl⟩ h
      obtain ⟨z, hz1, hz2⟩ := Set.not_disjoint_iff.1 hd
      exact ⟨z, hz1, (toPk_covered hm hP z).2 ⟨B', hB', hz2⟩⟩
  · intro p
    by_cases h : vbar m p.1 p.2 ∈ P
    · exact ⟨p, ⟨rfl, le_rfl, by omega⟩, (toPk_covered hm hP p).2 ⟨_, h, rfl, le_rfl, by omega⟩⟩
    · obtain ⟨B', hB', hd⟩ := hmax _ ⟨p.1, p.2, Or.inr rfl⟩ h
      obtain ⟨z, hz1, hz2⟩ := Set.not_disjoint_iff.1 hd
      exact ⟨z, hz1, (toPk_covered hm hP z).2 ⟨B', hB', hz2⟩⟩

open Classical in
theorem count_toPk (hm : 2 ≤ m) (hP : IsPacking m P) (r0 c0 : ℤ) (N : ℕ) :
    count P r0 c0 N = ((Bars037B.square r0 c0 N).filter (toPk hm hP).covered).card := by
  unfold count
  congr 1
  ext z
  simp only [Finset.mem_filter, square, Bars037B.square, toPk_covered]

/-- **Theorem A (b) of AMR-2026-037 for `m ≥ 5`**: in every maximal packing by bars of `m` cells, every square of
`N × N` cells contains at least `2m/(m²+1) N² - 2864 N` covered cells. -/
theorem theoremA_b (hm : 5 ≤ m) (hP : IsPacking m P) (hmax : IsMaximal m P) (r0 c0 : ℤ) (N : ℕ) :
    (2 * m / (m ^ 2 + 1) : ℝ) * N ^ 2 - 2864 * N ≤ count P r0 c0 N := by
  classical
  have h := Bars037B.bound_int (r0 := r0) (c0 := c0) (N := N) Bars037B.prop6_cert (toPk_maximal (by omega) hP hmax) hm
  rw [← Bars037B.count_S, ← count_toPk (by omega) hP] at h
  have hR : (2 * m * N ^ 2 - 2864 * (m ^ 2 + 1) * N : ℝ) ≤ (m ^ 2 + 1) * count P r0 c0 N := by exact_mod_cast h
  have hq : (0 : ℝ) < m ^ 2 + 1 := by positivity
  have e : (2 * m / (m ^ 2 + 1) : ℝ) * N ^ 2 - 2864 * N = (2 * m * N ^ 2 - 2864 * (m ^ 2 + 1) * N) / (m ^ 2 + 1) := by
    field_simp
  rw [e, div_le_iff₀ hq]
  linarith

/-! ## The lower density (as in `Bars037/LowerDensity.lean`) -/

open Filter

/-- The proportion of covered cells in the square of `N × N` cells with the corner `(r, c)`. -/
noncomputable def ratio (P : Set (Set (ℤ × ℤ))) (r c : ℤ) (N : ℕ) : ℝ := (count P r c N : ℝ) / (N : ℝ) ^ 2

/-- The lower density: the lower limit of the proportion of covered cells. -/
noncomputable def lowerDensity (P : Set (Set (ℤ × ℤ))) (r c : ℤ) : ℝ := liminf (ratio P r c) atTop

theorem ratio_le_one (r c : ℤ) (N : ℕ) : ratio P r c N ≤ 1 := by
  classical
  have h : count P r c N ≤ N ^ 2 := by
    unfold count
    refine (Finset.card_filter_le _ _).trans (le_of_eq ?_)
    simp [square, sq]
  exact div_le_one_of_le₀ (by exact_mod_cast h) (by positivity)

theorem ratio_bdd_above (r c : ℤ) : IsBoundedUnder (· ≤ ·) atTop (ratio P r c) := isBoundedUnder_of ⟨1, ratio_le_one r c⟩

theorem ratio_lower (hm : 5 ≤ m) (hP : IsPacking m P) (hmax : IsMaximal m P) (r c : ℤ) {N : ℕ} (hN : 0 < N) :
    (2 * m / (m ^ 2 + 1) : ℝ) - 2864 / N ≤ ratio P r c N := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have h1 := theoremA_b hm hP hmax r c N
  have h2 : (2 * m / (m ^ 2 + 1) : ℝ) - 2864 / N = ((2 * m / (m ^ 2 + 1) : ℝ) * (N : ℝ) ^ 2 - 2864 * N) / (N : ℝ) ^ 2 := by
    field_simp
  unfold ratio
  rw [h2]
  exact div_le_div_of_nonneg_right h1 (by positivity)

/-- **Theorem A (b) for `m ≥ 5`, as a lower density**: every maximal packing by bars of `m` cells has lower density at
least `2m/(m²+1)`, for every corner of the squares. The packing need not be periodic, and need not have a density. -/
theorem lowerDensity_ge (hm : 5 ≤ m) (hP : IsPacking m P) (hmax : IsMaximal m P) (r c : ℤ) :
    (2 * m / (m ^ 2 + 1) : ℝ) ≤ lowerDensity P r c := by
  have lim : Tendsto (fun N : ℕ => (2 * m / (m ^ 2 + 1) : ℝ) - 2864 / N) atTop (nhds (2 * m / (m ^ 2 + 1) - 0)) :=
    tendsto_const_nhds.sub (tendsto_const_div_atTop_nhds_zero_nat _)
  rw [sub_zero] at lim
  rw [← lim.liminf_eq]
  refine liminf_le_liminf ?_ lim.isBoundedUnder_ge (ratio_bdd_above r c).isCoboundedUnder_ge
  filter_upwards [eventually_gt_atTop 0] with N hN
  exact ratio_lower hm hP hmax r c hN

/-- The same for packings that have a density. -/
theorem density_ge (hm : 5 ≤ m) (hP : IsPacking m P) (hmax : IsMaximal m P) {d : ℝ} (hd : HasDensity P d) :
    (2 * m / (m ^ 2 + 1) : ℝ) ≤ d := by
  have := lowerDensity_ge hm hP hmax 0 0
  unfold lowerDensity ratio at this
  rwa [(hd 0 0).liminf_eq] at this

#print axioms theoremA_b
#print axioms lowerDensity_ge

end Bars037ge5
