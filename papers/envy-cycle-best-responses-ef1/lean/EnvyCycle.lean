import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Data.Real.Basic
import Mathlib.Dynamics.PeriodicPts.Lemmas
import Mathlib.GroupTheory.Perm.Cycle.Factors
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# Envy-cycle elimination: best responses need not be approximately EF1

The mechanism, the notions of best response and of `α`-EF1 from an agent's perspective,
and three instances in which no best response of one agent is `α`-EF1 from her perspective.
Agents and items are numbered from `0`.
-/

namespace EnvyCycle

open Finset

variable {n m : ℕ}

/-! ## Definitions -/

/-- A monotone subadditive valuation with value `0` on the empty set. -/
structure Valuation (m : ℕ) where
  val : Finset (Fin m) → ℝ
  empty : val ∅ = 0
  mono : ∀ S T, S ⊆ T → val S ≤ val T
  subadd : ∀ S T, val (S ∪ T) ≤ val S + val T

/-- A report: a valuation and a preference list; `pref k` is the `k`-th item of the list. -/
structure Report (m : ℕ) extends Valuation m where
  pref : Equiv.Perm (Fin m)

/-- An allocation gives a bundle to each agent. -/
abbrev Alloc (n m : ℕ) := Fin n → Finset (Fin m)

/-- A profile of reports. -/
abbrev Profile (n m : ℕ) := Fin n → Report m

/-- Agent `i` has an edge towards agent `j` in the envy graph of the reported values. -/
def Envies (b : Profile n m) (A : Alloc n m) (i j : Fin n) : Prop :=
  (b i).val (A i) < (b i).val (A j)

/-- An agent without incoming edges. -/
def IsSource (b : Profile n m) (A : Alloc n m) (j : Fin n) : Prop := ∀ i, ¬ Envies b A i j

/-- An agent with an outgoing edge. -/
def IsEnvious (b : Profile n m) (A : Alloc n m) (i : Fin n) : Prop := ∃ j, Envies b A i j

/-- A cycle of the envy graph, written as a cyclic permutation: `c i` is the agent after `i`. -/
def IsEnvyCycle (b : Profile n m) (A : Alloc n m) (c : Equiv.Perm (Fin n)) : Prop :=
  c.IsCycle ∧ ∀ i, c i ≠ i → Envies b A i (c i)

/-- Each agent on the cycle takes the bundle of the next one. -/
def rotate (A : Alloc n m) (c : Equiv.Perm (Fin n)) : Alloc n m := fun i => A (c i)

/-- Agent `i` receives the item `g`. -/
def give (A : Alloc n m) (i : Fin n) (g : Fin m) : Alloc n m :=
  Function.update A i (insert g (A i))

/-- The item `g` is still available. -/
def Available (A : Alloc n m) (g : Fin m) : Prop := ∀ i, g ∉ A i

/-- The three variants of the algorithm that are treated here. -/
inductive Variant
  | standard
  | priority
  | preferredItem

/-- Agent `i` is the next agent. Standard: the first source. Otherwise: the first source among
those with an outgoing edge, and the first source if no source has an outgoing edge. -/
def Selects : Variant → Profile n m → Alloc n m → Fin n → Prop
  | .standard, b, A, i => IsSource b A i ∧ ∀ j, IsSource b A j → i ≤ j
  | _, b, A, i => IsSource b A i ∧
      (∀ j, IsSource b A j → IsEnvious b A j → IsEnvious b A i) ∧
      ∀ j, IsSource b A j → (IsEnvious b A i → IsEnvious b A j) → i ≤ j

/-- Item `g` is the next item for agent `i`. Preferred-Item: the first available item in the
reported list of `i`. Otherwise: the first available item. -/
def NextItem : Variant → Profile n m → Alloc n m → Fin n → Fin m → Prop
  | .preferredItem, b, A, i, g => Available A g ∧
      ∃ k, (b i).pref k = g ∧ ∀ l, l < k → ¬ Available A ((b i).pref l)
  | _, _, A, _, g => Available A g ∧ ∀ g', Available A g' → g ≤ g'

/-- As long as there are envy cycles, the first one in the order given by `rk` is rotated. -/
inductive Resolves (b : Profile n m) (rk : Equiv.Perm (Fin n) ↪ ℕ) :
    Alloc n m → Alloc n m → Prop
  | done (A) : (∀ c, ¬ IsEnvyCycle b A c) → Resolves b rk A A
  | step (A B c) : IsEnvyCycle b A c → (∀ c', IsEnvyCycle b A c' → rk c ≤ rk c') →
      Resolves b rk (rotate A c) B → Resolves b rk A B

/-- The run of the algorithm from an allocation to the final one. -/
inductive Runs (V : Variant) (b : Profile n m) (rk : Equiv.Perm (Fin n) ↪ ℕ) :
    Alloc n m → Alloc n m → Prop
  | done (A) : (∀ g, ¬ Available A g) → Runs V b rk A A
  | step (A B C i g) : Selects V b A i → NextItem V b A i g → Resolves b rk (give A i g) B →
      Runs V b rk B C → Runs V b rk A C

/-- `A` is the output of the algorithm, started from empty bundles. -/
def IsOutput (V : Variant) (rk : Equiv.Perm (Fin n) ↪ ℕ) (b : Profile n m)
    (A : Alloc n m) : Prop := Runs V b rk (fun _ => ∅) A

open Classical in
/-- The mechanism (see `isOutput_iff`: for `0 < n` it is the unique output). -/
noncomputable def mechanism (V : Variant) (rk : Equiv.Perm (Fin n) ↪ ℕ) (b : Profile n m) :
    Alloc n m := if h : ∃ A, IsOutput V rk b A then h.choose else fun _ => ∅

/-- The report `b i` is a best response of agent `i`, whose true valuation is `v`, to the other
reports in `b`. -/
def IsBestResponse (V : Variant) (rk : Equiv.Perm (Fin n) ↪ ℕ) (v : Valuation m) (i : Fin n)
    (b : Profile n m) : Prop :=
  ∀ r : Report m, v.val (mechanism V rk (Function.update b i r) i) ≤ v.val (mechanism V rk b i)

/-- `A` is `α`-EF1 from the perspective of agent `i` with valuation `v`. -/
def IsEF1From (v : Valuation m) (α : ℝ) (A : Alloc n m) (i : Fin n) : Prop :=
  ∀ j, (A j).Nonempty → ∃ g ∈ A j, α * v.val (A j \ {g}) ≤ v.val (A i)

/-- The additive valuation with item values `w`. -/
def additive (w : Fin m → ℝ) (hw : ∀ g, 0 ≤ w g) : Valuation m where
  val S := ∑ g ∈ S, w g
  empty := sum_empty
  mono _ _ h := sum_le_sum_of_subset_of_nonneg h fun g _ _ => hw g
  subadd S T := by
    have h := sum_union_inter (s₁ := S) (s₂ := T) (f := w)
    have h' : 0 ≤ ∑ g ∈ S ∩ T, w g := sum_nonneg fun g _ => hw g
    linarith

/-- The additive report with natural item values `w` and the list `0, 1, 2, …`. -/
def natReport (w : Fin m → ℕ) : Report m where
  toValuation := additive (fun g => (w g : ℝ)) fun _ => Nat.cast_nonneg _
  pref := 1

/-! ## The mechanism is well defined -/

theorem Valuation.nonneg (v : Valuation m) (S : Finset (Fin m)) : 0 ≤ v.val S := by
  have h := v.mono ∅ S (empty_subset S)
  rwa [v.empty] at h

theorem apply_inv (c : Equiv.Perm (Fin n)) (i : Fin n) : c (c⁻¹ i) = i := by simp

theorem inv_apply (c : Equiv.Perm (Fin n)) (i : Fin n) : c⁻¹ (c i) = i := by simp

theorem not_envies_self (b : Profile n m) (A : Alloc n m) (i : Fin n) : ¬ Envies b A i i :=
  lt_irrefl _

/-- An envy graph without cycles has a source. -/
theorem exists_source (hn : 0 < n) (b : Profile n m) (A : Alloc n m)
    (h : ∀ c, ¬ IsEnvyCycle b A c) : ∃ j, IsSource b A j := by
  classical
  by_contra hs
  simp only [IsSource, not_exists, not_forall, not_not] at hs
  choose p hp using hs
  obtain ⟨k, l, hkl, he⟩ := Finite.exists_ne_map_eq_of_infinite
    (fun k : ℕ => p^[k] (⟨0, hn⟩ : Fin n))
  have key : ∃ y, y ∈ Function.periodicPts p := by
    rcases lt_or_gt_of_ne hkl with hlt | hlt
    · refine ⟨p^[k] ⟨0, hn⟩, Function.mk_mem_periodicPts (n := l - k) (by omega) ?_⟩
      change p^[l - k] (p^[k] _) = _
      rw [← Function.iterate_add_apply, Nat.sub_add_cancel hlt.le]
      exact he.symm
    · refine ⟨p^[l] ⟨0, hn⟩, Function.mk_mem_periodicPts (n := k - l) (by omega) ?_⟩
      change p^[k - l] (p^[l] _) = _
      rw [← Function.iterate_add_apply, Nat.sub_add_cancel hlt.le]
      exact he
  obtain ⟨y, hy⟩ := key
  let e : Equiv.Perm (Function.periodicPts p) := (Function.bijOn_periodicPts p).equiv
  let E : Equiv.Perm (Fin n) := Equiv.Perm.ofSubtype e
  have hE : ∀ z, z ∈ Function.periodicPts p → E z = p z := fun z hz => by
    simp only [E, Equiv.Perm.ofSubtype_apply_of_mem e hz]
    rfl
  have hE' : ∀ z, z ∉ Function.periodicPts p → E z = z := fun z hz =>
    Equiv.Perm.ofSubtype_apply_of_not_mem e hz
  have hpne : ∀ z, p z ≠ z := fun z hz => not_envies_self b A z (by simpa [hz] using hp z)
  have henv : ∀ i, E⁻¹ i ≠ i → Envies b A i (E⁻¹ i) := by
    intro i hi
    have h1 : E (E⁻¹ i) = i := apply_inv E i
    by_cases hz : E⁻¹ i ∈ Function.periodicPts p
    · have h2 := hE _ hz
      rw [h1] at h2
      have h3 := hp (E⁻¹ i)
      rwa [← h2] at h3
    · have h2 := hE' _ hz
      rw [h1] at h2
      exact absurd h2.symm hi
  have hy1 : E⁻¹ y ≠ y := by
    intro h1
    have h2 : E y = y := by
      conv_lhs => rw [← h1]
      exact apply_inv E y
    rw [hE y hy] at h2
    exact hpne y h2
  refine h (E⁻¹.cycleOf y) ⟨Equiv.Perm.isCycle_cycleOf _ hy1, fun i hi => ?_⟩
  rw [Equiv.Perm.cycleOf_apply] at hi ⊢
  split_ifs at hi ⊢ with hc
  · exact henv i hi
  · exact absurd rfl hi

/-- The sum of the reported values of the own bundles. -/
def potential (b : Profile n m) (A : Alloc n m) : ℝ := ∑ i, (b i).val (A i)

theorem potential_lt (b : Profile n m) (A : Alloc n m) (c : Equiv.Perm (Fin n))
    (hc : IsEnvyCycle b A c) : potential b A < potential b (rotate A c) := by
  obtain ⟨x, hx, -⟩ := hc.1
  refine sum_lt_sum (fun i _ => ?_) ⟨x, mem_univ x, hc.2 x hx⟩
  by_cases hi : c i = i
  · simp [rotate, hi]
  · exact (hc.2 i hi).le

theorem exists_first (b : Profile n m) (rk : Equiv.Perm (Fin n) ↪ ℕ) (A : Alloc n m)
    (h : ∃ c, IsEnvyCycle b A c) :
    ∃ c, IsEnvyCycle b A c ∧ ∀ c', IsEnvyCycle b A c' → rk c ≤ rk c' := by
  classical
  obtain ⟨c, hc, h1⟩ := exists_min_image (univ.filter fun c => IsEnvyCycle b A c) rk
    (by obtain ⟨c, hc⟩ := h; exact ⟨c, by simpa using hc⟩)
  exact ⟨c, by simpa using hc, fun c' hc' => h1 c' (by simpa using hc')⟩

theorem exists_resolves (b : Profile n m) (rk : Equiv.Perm (Fin n) ↪ ℕ) (A : Alloc n m) :
    ∃ B, Resolves b rk A B := by
  let r : Alloc n m → Alloc n m → Prop := fun A B => potential b B < potential b A
  have : IsTrans (Alloc n m) r := ⟨fun _ _ _ h1 h2 => lt_trans h2 h1⟩
  have : Std.Irrefl r := ⟨fun _ => lt_irrefl _⟩
  have wf : WellFounded r := Finite.wellFounded_of_trans_of_irrefl r
  induction A using wf.induction with
  | _ A ih =>
    by_cases h : ∃ c, IsEnvyCycle b A c
    · obtain ⟨c, hc, h1⟩ := exists_first b rk A h
      obtain ⟨B, hB⟩ := ih (rotate A c) (potential_lt b A c hc)
      exact ⟨B, .step A B c hc h1 hB⟩
    · exact ⟨A, .done A (not_exists.mp h)⟩

theorem Resolves.acyclic {b : Profile n m} {rk : Equiv.Perm (Fin n) ↪ ℕ} {A B : Alloc n m}
    (h : Resolves b rk A B) : ∀ c, ¬ IsEnvyCycle b B c := by
  induction h with
  | done A h => exact h
  | step A B c _ _ _ ih => exact ih

theorem Resolves.available {b : Profile n m} {rk : Equiv.Perm (Fin n) ↪ ℕ} {A B : Alloc n m}
    (h : Resolves b rk A B) (g : Fin m) : Available B g ↔ Available A g := by
  induction h with
  | done A h => rfl
  | step A B c _ _ _ ih =>
    rw [ih]
    exact ⟨fun h i => by simpa [rotate] using h (c⁻¹ i), fun h i => h (c i)⟩

theorem Resolves.unique {b : Profile n m} {rk : Equiv.Perm (Fin n) ↪ ℕ} {A B B' : Alloc n m}
    (h : Resolves b rk A B) (h' : Resolves b rk A B') : B = B' := by
  induction h with
  | done A h =>
    cases h' with
    | done _ _ => rfl
    | step _ _ c hc _ _ => exact absurd hc (h c)
  | step A B c hc h1 _ ih =>
    cases h' with
    | done _ h => exact absurd hc (h c)
    | step _ _ c' hc' h1' h2 =>
      have : c = c' := rk.injective (le_antisymm (h1 c' hc') (h1' c hc))
      subst this
      exact ih h2

theorem exists_selects (V : Variant) (b : Profile n m) (A : Alloc n m)
    (h : ∃ j, IsSource b A j) : ∃ i, Selects V b A i := by
  classical
  have first : ∀ P : Fin n → Prop, (∃ j, P j) → ∃ i, P i ∧ ∀ j, P j → i ≤ j := by
    intro P hP
    obtain ⟨i, hi, h1⟩ := exists_min_image (univ.filter P) id
      (by obtain ⟨c, hc⟩ := hP; exact ⟨c, by simpa using hc⟩)
    exact ⟨i, by simpa using hi, fun j hj => h1 j (by simpa using hj)⟩
  have pri : ∃ i, IsSource b A i ∧
      (∀ j, IsSource b A j → IsEnvious b A j → IsEnvious b A i) ∧
      ∀ j, IsSource b A j → (IsEnvious b A i → IsEnvious b A j) → i ≤ j := by
    by_cases he : ∃ j, IsSource b A j ∧ IsEnvious b A j
    · obtain ⟨i, hi, h1⟩ := first _ he
      exact ⟨i, hi.1, fun _ _ _ => hi.2, fun j hj h2 => h1 j ⟨hj, h2 hi.2⟩⟩
    · obtain ⟨i, hi, h1⟩ := first _ h
      exact ⟨i, hi, fun j hj h2 => absurd ⟨j, hj, h2⟩ he, fun j hj _ => h1 j hj⟩
  cases V
  · exact first _ h
  · exact pri
  · exact pri

theorem Selects.unique {V : Variant} {b : Profile n m} {A : Alloc n m} {i j : Fin n}
    (hi : Selects V b A i) (hj : Selects V b A j) : i = j := by
  cases V
  · exact le_antisymm (hi.2 j hj.1) (hj.2 i hi.1)
  · exact le_antisymm (hi.2.2 j hj.1 (hj.2.1 i hi.1)) (hj.2.2 i hi.1 (hi.2.1 j hj.1))
  · exact le_antisymm (hi.2.2 j hj.1 (hj.2.1 i hi.1)) (hj.2.2 i hi.1 (hi.2.1 j hj.1))

theorem exists_nextItem (V : Variant) (b : Profile n m) (A : Alloc n m) (i : Fin n)
    (h : ∃ g, Available A g) : ∃ g, NextItem V b A i g := by
  classical
  have first : ∀ P : Fin m → Prop, (∃ j, P j) → ∃ i, P i ∧ ∀ j, P j → i ≤ j := by
    intro P hP
    obtain ⟨i, hi, h1⟩ := exists_min_image (univ.filter P) id
      (by obtain ⟨c, hc⟩ := hP; exact ⟨c, by simpa using hc⟩)
    exact ⟨i, by simpa using hi, fun j hj => h1 j (by simpa using hj)⟩
  cases V
  · exact first _ h
  · exact first _ h
  · obtain ⟨k, hk, h1⟩ := first (fun k => Available A ((b i).pref k))
      (by obtain ⟨g, hg⟩ := h; exact ⟨(b i).pref⁻¹ g, by simpa using hg⟩)
    exact ⟨_, hk, k, rfl, fun l hl h2 => absurd (h1 l h2) (not_le.mpr hl)⟩

theorem NextItem.available {V : Variant} {b : Profile n m} {A : Alloc n m} {i : Fin n}
    {g : Fin m} (h : NextItem V b A i g) : Available A g := by
  cases V
  · exact h.1
  · exact h.1
  · exact h.1

theorem NextItem.unique {V : Variant} {b : Profile n m} {A : Alloc n m} {i : Fin n}
    {g g' : Fin m} (h : NextItem V b A i g) (h' : NextItem V b A i g') : g = g' := by
  cases V
  · exact le_antisymm (h.2 g' h'.1) (h'.2 g h.1)
  · exact le_antisymm (h.2 g' h'.1) (h'.2 g h.1)
  · obtain ⟨h1, k, rfl, h2⟩ := h
    obtain ⟨h1', k', rfl, h2'⟩ := h'
    rcases lt_trichotomy k k' with hk | hk | hk
    · exact absurd h1 (h2' k hk)
    · rw [hk]
    · exact absurd h1' (h2 k' hk)

theorem available_give (A : Alloc n m) (i : Fin n) (g g' : Fin m) :
    Available (give A i g) g' ↔ Available A g' ∧ g' ≠ g := by
  constructor
  · intro h
    refine ⟨fun j => ?_, ?_⟩
    · have := h j
      by_cases hj : j = i
      · subst hj
        simp only [give, Function.update_self, mem_insert, not_or] at this
        exact this.2
      · simpa [give, Function.update_of_ne hj] using this
    · have := h i
      simp only [give, Function.update_self, mem_insert, not_or] at this
      exact this.1
  · rintro ⟨h1, h2⟩ j
    by_cases hj : j = i
    · subst hj
      simp [give, h1 j, h2]
    · simpa [give, Function.update_of_ne hj] using h1 j

theorem exists_runs (V : Variant) (hn : 0 < n) (b : Profile n m)
    (rk : Equiv.Perm (Fin n) ↪ ℕ) (A : Alloc n m) (hA : ∀ c, ¬ IsEnvyCycle b A c) :
    ∃ C, Runs V b rk A C := by
  classical
  induction hk : (univ.filter fun g => Available A g).card using Nat.strong_induction_on
    generalizing A with
  | _ k ih =>
    by_cases h : ∃ g, Available A g
    · obtain ⟨i, hi⟩ := exists_selects V b A (exists_source hn b A hA)
      obtain ⟨g, hg⟩ := exists_nextItem V b A i h
      obtain ⟨B, hB⟩ := exists_resolves b rk (give A i g)
      have hlt : (univ.filter fun g => Available B g).card < k := by
        rw [← hk]
        refine card_lt_card ⟨fun g' hg' => ?_, fun hsub => ?_⟩
        · simp only [mem_filter, mem_univ, true_and, hB.available, available_give] at hg' ⊢
          exact hg'.1
        · have h1 := hsub (mem_filter.mpr ⟨mem_univ g, hg.available⟩)
          simp [hB.available, available_give] at h1
      obtain ⟨C, hC⟩ := ih _ hlt B hB.acyclic rfl
      exact ⟨C, .step A B C i g hi hg hB hC⟩
    · exact ⟨A, .done A (not_exists.mp h)⟩

theorem Runs.unique {V : Variant} {b : Profile n m} {rk : Equiv.Perm (Fin n) ↪ ℕ}
    {A C C' : Alloc n m} (h : Runs V b rk A C) (h' : Runs V b rk A C') : C = C' := by
  induction h with
  | done A h =>
    cases h' with
    | done _ _ => rfl
    | step _ _ _ i g _ hg _ _ => exact absurd hg.available (h g)
  | step A B C i g hi hg hB _ ih =>
    cases h' with
    | done _ h => exact absurd hg.available (h g)
    | step _ B' _ i' g' hi' hg' hB' hC' =>
      obtain rfl := hi.unique hi'
      obtain rfl := hg.unique hg'
      obtain rfl := hB.unique hB'
      exact ih hC'

theorem acyclic_empty (b : Profile n m) (c : Equiv.Perm (Fin n)) :
    ¬ IsEnvyCycle b (fun _ => ∅) c := by
  rintro ⟨⟨x, hx, -⟩, h⟩
  exact lt_irrefl _ (h x hx)

/-- For every profile the algorithm has exactly one output, namely `mechanism V rk b`. -/
theorem isOutput_iff (V : Variant) (hn : 0 < n) (rk : Equiv.Perm (Fin n) ↪ ℕ)
    (b : Profile n m) (A : Alloc n m) : IsOutput V rk b A ↔ A = mechanism V rk b := by
  have h : ∃ A, IsOutput V rk b A := exists_runs V hn b rk _ (acyclic_empty b)
  have h1 : IsOutput V rk b (mechanism V rk b) := by
    rw [mechanism, dif_pos h]
    exact h.choose_spec
  exact ⟨fun h2 => h2.unique h1, fun h2 => h2 ▸ h1⟩

/-- A property that is kept by rotations and by the selection step holds for the output. -/
theorem output_induction (V : Variant) (hn : 0 < n) (rk : Equiv.Perm (Fin n) ↪ ℕ)
    (b : Profile n m) (P : Alloc n m → Prop) (h0 : P fun _ => ∅)
    (hrot : ∀ A c, P A → IsEnvyCycle b A c → P (rotate A c))
    (hsel : ∀ A i g, P A → (∀ c, ¬ IsEnvyCycle b A c) → Selects V b A i →
      NextItem V b A i g → P (give A i g)) :
    P (mechanism V rk b) ∧ (∀ g, ¬ Available (mechanism V rk b) g) ∧
      ∀ c, ¬ IsEnvyCycle b (mechanism V rk b) c := by
  have hres : ∀ A B, Resolves b rk A B → P A → P B := by
    intro A B h
    induction h with
    | done A _ => exact id
    | step A B c hc _ _ ih => exact fun hA => ih (hrot A c hA hc)
  have hrun : ∀ A C, Runs V b rk A C → P A → (∀ c, ¬ IsEnvyCycle b A c) →
      P C ∧ (∀ g, ¬ Available C g) ∧ ∀ c, ¬ IsEnvyCycle b C c := by
    intro A C h
    induction h with
    | done A h => exact fun hA hc => ⟨hA, h, hc⟩
    | step A B C i g hi hg hB _ ih =>
      exact fun hA hc => ih (hres _ _ hB (hsel A i g hA hc hi hg)) hB.acyclic
  exact hrun _ _ ((isOutput_iff V hn rk b _).mpr rfl) h0 (acyclic_empty b)

/-! ## A finite description of the runs

`a` agents hold items; the others report zero for everything. An allocation is described by the
owner of each item: `o g = 0` if `g` is available and `o g = i + 1` if agent `i` holds `g`. The
report of agent `x` enters only through the set `E` of the agents whom she envies. -/

variable {a : ℕ}

/-- `o` describes the allocation `A`. -/
def Describes (o : Fin m → Fin (a + 1)) (A : Alloc n m) : Prop :=
  ∀ i g, g ∈ A i ↔ (o g).val = i.val + 1

/-- The value of the bundle of `j` for the item values `w`. -/
def worth (w : Fin m → ℕ) (o : Fin m → Fin (a + 1)) (j : Fin a) : ℕ :=
  ∑ g, if (o g).val = j.val + 1 then w g else 0

/-- The edges among the first `a` agents. -/
def edge (x : Fin a) (row : ℕ → Fin m → ℕ) (E : Fin a → Bool) (o : Fin m → Fin (a + 1))
    (i j : Fin a) : Bool :=
  if i = x then E j else decide (worth (row i) o i < worth (row i) o j)

/-- A source among the first `a` agents. -/
def src (e : Fin a → Fin a → Bool) (j : Fin a) : Bool := decide (∀ i, e i j = false)

/-- An agent with an outgoing edge. -/
def env (e : Fin a → Fin a → Bool) (i : Fin a) : Bool := decide (∃ j, e i j = true)

/-- The next agent; `pr` tells whether sources with an outgoing edge go first. -/
def sel (pr : Bool) (e : Fin a → Fin a → Bool) (i : Fin a) : Bool :=
  src e i && decide (pr = true → ∀ j, src e j = true → env e j = true → env e i = true) &&
    decide (∀ j, src e j = true → (pr = true → env e i = true → env e j = true) → i ≤ j)

/-- The owners after a rotation; `t j` is the agent who takes the bundle of `j`. -/
def rot (o : Fin m → Fin (a + 1)) (t : Fin a → Fin a) : Fin m → Fin (a + 1) :=
  fun g => Fin.cases 0 (fun k => (t k).succ) (o g)

/-- The possible edges of agent `x`: she envies no empty bundle and not herself. -/
def anyEdges (x : Fin a) (o : Fin m → Fin (a + 1)) (E : Fin a → Bool) : Prop :=
  ∀ j, E j = true → j ≠ x ∧ ∃ g, (o g).val = j.val + 1

/-- The edges of agent `x` if she reports the values `row x`. -/
def rowEdges (x : Fin a) (row : ℕ → Fin m → ℕ) (o : Fin m → Fin (a + 1))
    (E : Fin a → Bool) : Prop :=
  ∀ j, E j = decide (worth (row x) o x < worth (row x) o j)

/-- The set `L` is closed under rotations. -/
def RotClosed (x : Fin a) (row : ℕ → Fin m → ℕ)
    (adm : (Fin m → Fin (a + 1)) → (Fin a → Bool) → Prop)
    (L : (Fin m → Fin (a + 1)) → Prop) : Prop :=
  ∀ o, L o → ∀ E, adm o E → ∀ t : Fin a → Fin a, Function.Injective t →
    (∀ j, t j = j ∨ edge x row E o (t j) j = true) → L (rot o t)

/-- The set `L` is closed under the selection step. If `anyItem` holds, agent `x` may take any
available item. Only the absence of envy cycles of length two is used. -/
def SelClosed (x : Fin a) (row : ℕ → Fin m → ℕ) (pr anyItem : Bool)
    (adm : (Fin m → Fin (a + 1)) → (Fin a → Bool) → Prop)
    (L : (Fin m → Fin (a + 1)) → Prop) : Prop :=
  ∀ o, L o → (∃ g, o g = 0) → ∀ E, adm o E →
    (∀ i j, ¬ (edge x row E o i j = true ∧ edge x row E o j i = true)) →
    (∃ i, src (edge x row E o) i = true) ∧
    ∀ i, sel pr (edge x row E o) i = true → ∀ g, o g = 0 →
      ((anyItem = true ∧ i = x) ∨ ∀ g', o g' = 0 → g ≤ g') →
      L (Function.update o g i.succ)

/-- The profile `b` has the item values `row i` and the list `0, 1, …` for every agent other than
`x`, and `row i = 0` from `a` on. -/
structure Fits (x : Fin a) (row : ℕ → Fin m → ℕ) (b : Profile n m) : Prop where
  le : a ≤ n
  zero : ∀ i, a ≤ i → ∀ g, row i g = 0
  others : ∀ i : Fin n, i.val ≠ x.val → b i = natReport (row i.val)

section Fits

variable {x : Fin a} {row : ℕ → Fin m → ℕ} {b : Profile n m} {o : Fin m → Fin (a + 1)}
  {A : Alloc n m}

theorem natReport_val (w : Fin m → ℕ) (hA : Describes o A) (h : a ≤ n) (j : Fin a) :
    (natReport w).val (A (Fin.castLE h j)) = (worth w o j : ℝ) := by
  classical
  have : A (Fin.castLE h j) = univ.filter fun g => (o g).val = j.val + 1 := by
    ext g
    simp [hA (Fin.castLE h j) g]
  rw [this, worth, ← sum_filter]
  simp [natReport, additive]

theorem Fits.outer_empty (hA : Describes o A) {i : Fin n} (hi : a ≤ i.val) : A i = ∅ := by
  ext g
  have := (o g).isLt
  simp only [hA i g, notMem_empty, iff_false]
  omega

theorem Fits.not_envies_outer (hA : Describes o A) (i : Fin n) {j : Fin n} (hj : a ≤ j.val) :
    ¬ Envies b A i j := by
  rw [Envies, Fits.outer_empty hA hj, (b i).empty]
  exact not_lt.mpr ((b i).nonneg _)

theorem Fits.outer_not_envies (hb : Fits x row b) {i : Fin n} (hi : a ≤ i.val) (j : Fin n) :
    ¬ Envies b A i j := by
  have hx := x.isLt
  rw [Envies, hb.others i (by omega)]
  simp [natReport, additive, hb.zero i.val hi]

open Classical in
/-- The set of the agents whom `x` envies. -/
noncomputable def Fits.edges (hb : Fits x row b) (A : Alloc n m) : Fin a → Bool :=
  fun j => decide (Envies b A (Fin.castLE hb.le x) (Fin.castLE hb.le j))

theorem Fits.envies_iff (hb : Fits x row b) (hA : Describes o A) (i j : Fin a) :
    Envies b A (Fin.castLE hb.le i) (Fin.castLE hb.le j) ↔
      edge x row (hb.edges A) o i j = true := by
  unfold edge
  split_ifs with hi
  · subst hi
    simp [Fits.edges]
  · rw [Envies, hb.others (Fin.castLE hb.le i) (by simpa [Fin.ext_iff] using hi),
      natReport_val _ hA hb.le, natReport_val _ hA hb.le]
    simp

theorem Fits.isSource_iff (hb : Fits x row b) (hA : Describes o A) (j : Fin a) :
    IsSource b A (Fin.castLE hb.le j) ↔ src (edge x row (hb.edges A) o) j = true := by
  simp only [IsSource, src, decide_eq_true_eq, ← Bool.not_eq_true, ← hb.envies_iff hA]
  refine ⟨fun h i => h _, fun h i => ?_⟩
  by_cases hi : i.val < a
  · exact h ⟨i.val, hi⟩
  · exact hb.outer_not_envies (not_lt.mp hi) _

theorem Fits.isEnvious_iff (hb : Fits x row b) (hA : Describes o A) (i : Fin a) :
    IsEnvious b A (Fin.castLE hb.le i) ↔ env (edge x row (hb.edges A) o) i = true := by
  simp only [IsEnvious, env, decide_eq_true_eq, ← hb.envies_iff hA]
  refine ⟨fun ⟨j, hj⟩ => ?_, fun ⟨j, hj⟩ => ⟨_, hj⟩⟩
  by_cases h : j.val < a
  · exact ⟨⟨j.val, h⟩, hj⟩
  · exact absurd hj (Fits.not_envies_outer hA _ (not_lt.mp h))

theorem Fits.available_iff (hb : Fits x row b) (hA : Describes o A) (g : Fin m) :
    Available A g ↔ o g = 0 := by
  constructor
  · intro h
    by_contra h0
    have h1 : (o g).val ≠ 0 := fun h2 => h0 (Fin.ext h2)
    have h2 := (o g).isLt
    have h3 := hb.le
    refine h ⟨(o g).val - 1, by omega⟩ ((hA _ g).mpr ?_)
    change (o g).val = (o g).val - 1 + 1
    omega
  · intro h i hi
    have := (hA i g).mp hi
    simp [h] at this

theorem Fits.describes_rotate (hb : Fits x row b) (hA : Describes o A)
    {c : Equiv.Perm (Fin n)} (hc : IsEnvyCycle b A c) :
    ∃ t : Fin a → Fin a, Function.Injective t ∧
      (∀ j, t j = j ∨ edge x row (hb.edges A) o (t j) j = true) ∧
      Describes (rot o t) (rotate A c) := by
  have h1 : ∀ i, c⁻¹ i = i ∨ Envies b A (c⁻¹ i) i := by
    intro i
    by_cases h : c⁻¹ i = i
    · exact .inl h
    · refine .inr ?_
      have := hc.2 (c⁻¹ i) (by rw [apply_inv]; exact fun h' => h h'.symm)
      rwa [apply_inv] at this
  have h2 : ∀ j : Fin a, (c⁻¹ (Fin.castLE hb.le j)).val < a := by
    intro j
    rcases h1 (Fin.castLE hb.le j) with h | h
    · rw [h]
      exact j.isLt
    · by_contra h3
      exact hb.outer_not_envies (not_lt.mp h3) _ h
  refine ⟨fun j => ⟨_, h2 j⟩, fun j k hjk => ?_, fun j => ?_, fun i g => ?_⟩
  · have h3 := c⁻¹.injective (Fin.ext (Fin.mk.inj_iff.mp hjk))
    exact Fin.ext (congrArg Fin.val h3 :)
  · rcases h1 (Fin.castLE hb.le j) with h | h
    · exact .inl (Fin.ext (congrArg Fin.val h :))
    · exact .inr ((hb.envies_iff hA _ _).mp h)
  · have h3 := hA (c i) g
    rw [rotate, h3, rot]
    refine Fin.cases ?_ (fun k => ?_) (o g)
    · simp
    · simp only [Fin.cases_succ, Fin.val_succ, Nat.add_right_cancel_iff]
      constructor
      · intro h
        have h4 : Fin.castLE hb.le k = c i := Fin.ext h
        rw [h4, inv_apply]
      · intro h
        have h4 : c⁻¹ (Fin.castLE hb.le k) = i := Fin.ext h
        rw [← h4, apply_inv]
        rfl

theorem Fits.describes_give (hA : Describes o A) (i : Fin a) (h : a ≤ n) {g : Fin m}
    (hg : o g = 0) :
    Describes (Function.update o g i.succ) (give A (Fin.castLE h i) g) := by
  intro j g'
  have h0 := hA j g'
  by_cases hj : j = Fin.castLE h i
  · subst hj
    by_cases hg' : g' = g
    · subst hg'
      simp [give]
    · simp [give, hg', h0]
  · have hj' : i.val ≠ j.val := fun h' => hj (Fin.ext h'.symm)
    by_cases hg' : g' = g
    · subst hg'
      rw [give, Function.update_of_ne hj, h0, hg]
      simp [hj']
    · rw [give, Function.update_of_ne hj, h0, Function.update_of_ne hg']

/-- An envy graph without cycles has no cycle of length two. -/
theorem no_two_cycle (h : ∀ c, ¬ IsEnvyCycle b A c) (i j : Fin n) :
    ¬ (Envies b A i j ∧ Envies b A j i) := by
  rintro ⟨h1, h2⟩
  have hij : i ≠ j := fun h3 => not_envies_self b A i (by simpa [← h3] using h1)
  refine h (Equiv.swap i j) ⟨Equiv.Perm.isCycle_swap hij, fun k hk => ?_⟩
  rcases Equiv.swap_apply_ne_self_iff.mp hk with ⟨-, rfl | rfl⟩
  · rwa [Equiv.swap_apply_left]
  · rwa [Equiv.swap_apply_right]

/-- The order of selection of a variant. -/
def Variant.pr : Variant → Bool
  | .standard => false
  | _ => true

theorem Fits.sel_of_selects (hb : Fits x row b) (hA : Describes o A) {V : Variant}
    (hs : ∃ j, src (edge x row (hb.edges A) o) j = true) {i : Fin n}
    (hi : Selects V b A i) :
    ∃ k : Fin a, i = Fin.castLE hb.le k ∧ sel V.pr (edge x row (hb.edges A) o) k = true := by
  obtain ⟨s, hs⟩ := hs
  have hs' := (hb.isSource_iff hA s).mpr hs
  have hia : i.val < a := by
    by_contra h
    have h1 : ¬ i ≤ Fin.castLE hb.le s := by
      have := s.isLt
      rw [Fin.le_def, Fin.val_castLE]
      omega
    have h2 : ¬ IsEnvious b A i := fun ⟨j, hj⟩ => hb.outer_not_envies (not_lt.mp h) j hj
    cases V
    · exact h1 (hi.2 _ hs')
    · exact h1 (hi.2.2 _ hs' fun h3 => absurd h3 h2)
    · exact h1 (hi.2.2 _ hs' fun h3 => absurd h3 h2)
  obtain ⟨k, rfl⟩ : ∃ k : Fin a, i = Fin.castLE hb.le k := ⟨⟨i.val, hia⟩, rfl⟩
  refine ⟨k, rfl, ?_⟩
  simp only [sel, Bool.and_eq_true, decide_eq_true_eq, ← hb.isSource_iff hA,
    ← hb.isEnvious_iff hA]
  cases V
  · exact ⟨⟨hi.1, fun h => absurd h (by simp [Variant.pr])⟩, fun j hj _ => hi.2 _ hj⟩
  · exact ⟨⟨hi.1, fun _ j hj => hi.2.1 _ hj⟩, fun j hj h => hi.2.2 _ hj (h rfl)⟩
  · exact ⟨⟨hi.1, fun _ j hj => hi.2.1 _ hj⟩, fun j hj h => hi.2.2 _ hj (h rfl)⟩

theorem Fits.item (hb : Fits x row b) (hA : Describes o A) {V : Variant} {anyItem : Bool}
    (hV : anyItem = true ∨ V ≠ .preferredItem ∨ (b (Fin.castLE hb.le x)).pref = 1)
    {i : Fin a} {g : Fin m} (hg : NextItem V b A (Fin.castLE hb.le i) g) :
    (anyItem = true ∧ i = x) ∨ ∀ g', o g' = 0 → g ≤ g' := by
  have list : (b (Fin.castLE hb.le i)).pref = 1 → V = .preferredItem →
      ∀ g', o g' = 0 → g ≤ g' := by
    rintro hp rfl g' hg'
    obtain ⟨-, k, hk, h1⟩ := hg
    rw [hp] at hk h1
    by_contra h2
    subst hk
    exact h1 g' (not_le.mp h2) ((hb.available_iff hA g').mpr hg')
  cases V
  · exact .inr fun g' hg' => hg.2 g' ((hb.available_iff hA g').mpr hg')
  · exact .inr fun g' hg' => hg.2 g' ((hb.available_iff hA g').mpr hg')
  · by_cases hi : i = x
    · subst hi
      rcases hV with h | h | h
      · exact .inl ⟨h, rfl⟩
      · exact absurd rfl h
      · exact .inr (list h rfl)
    · refine .inr (list ?_ rfl)
      rw [hb.others (Fin.castLE hb.le i) (by simpa [Fin.ext_iff] using hi)]
      rfl

/-- If a set of descriptions contains the start and is closed, it contains the output. -/
theorem Fits.output_mem (hb : Fits x row b) (V : Variant) (rk : Equiv.Perm (Fin n) ↪ ℕ)
    (anyItem : Bool)
    (hV : anyItem = true ∨ V ≠ .preferredItem ∨ (b (Fin.castLE hb.le x)).pref = 1)
    (adm : (Fin m → Fin (a + 1)) → (Fin a → Bool) → Prop)
    (L : (Fin m → Fin (a + 1)) → Prop) (h0 : L fun _ => 0)
    (hrot : RotClosed x row adm L) (hsel : SelClosed x row V.pr anyItem adm L)
    (hadm : ∀ (A : Alloc n m) (o : Fin m → Fin (a + 1)), Describes o A → L o →
      adm o (hb.edges A)) :
    ∃ o, L o ∧ Describes o (mechanism V rk b) ∧ (∀ g, o g ≠ 0) ∧ ∃ E, adm o E ∧
      ∀ i j, ¬ (edge x row E o i j = true ∧ edge x row E o j i = true) := by
  have hn : 0 < n := lt_of_lt_of_le (Nat.zero_lt_of_lt x.isLt) hb.le
  have two : ∀ (A : Alloc n m) (o : Fin m → Fin (a + 1)), Describes o A →
      (∀ c, ¬ IsEnvyCycle b A c) → ∀ i j, ¬ (edge x row (hb.edges A) o i j = true ∧
        edge x row (hb.edges A) o j i = true) := by
    intro A o hA hc i j h
    rw [← hb.envies_iff hA, ← hb.envies_iff hA] at h
    exact no_two_cycle hc _ _ h
  obtain ⟨⟨o, ho, hA⟩, h1, h2⟩ := output_induction V hn rk b
    (fun A => ∃ o, L o ∧ Describes o A)
    ⟨_, h0, fun i g => by simp⟩
    (fun A c ⟨o, ho, hA⟩ hc => by
      obtain ⟨t, ht, h1, h2⟩ := hb.describes_rotate hA hc
      exact ⟨_, hrot o ho _ (hadm A o hA ho) t ht h1, h2⟩)
    (fun A i g ⟨o, ho, hA⟩ hc hi hg => by
      have hg0 := (hb.available_iff hA g).mp hg.available
      obtain ⟨h1, h2⟩ := hsel o ho ⟨g, hg0⟩ _ (hadm A o hA ho) (two A o hA hc)
      obtain ⟨k, rfl, hk⟩ := hb.sel_of_selects hA h1 hi
      exact ⟨_, h2 k hk g hg0 (hb.item hA hV hg), Fits.describes_give hA k hb.le hg0⟩)
  exact ⟨o, ho, hA, fun g hg => h1 g ((hb.available_iff hA g).mpr hg), _, hadm _ o hA ho,
    two _ o hA h2⟩

theorem Fits.anyEdges (hb : Fits x row b) (hA : Describes o A) :
    anyEdges x o (hb.edges A) := by
  intro j hj
  have h : Envies b A (Fin.castLE hb.le x) (Fin.castLE hb.le j) := by
    simpa [Fits.edges] using hj
  refine ⟨?_, ?_⟩
  · rintro rfl
    exact not_envies_self b A _ h
  · by_contra h1
    have h2 : A (Fin.castLE hb.le j) = ∅ := by
      ext g
      simp only [hA _ g, notMem_empty, iff_false]
      exact fun h3 => h1 ⟨g, h3⟩
    rw [Envies, h2, (b _).empty] at h
    exact absurd h (not_lt.mpr ((b _).nonneg _))

theorem Fits.rowEdges (hb : Fits x row b)
    (hx : b (Fin.castLE hb.le x) = natReport (row x.val)) (hA : Describes o A) :
    rowEdges x row o (hb.edges A) := by
  intro j
  simp only [Fits.edges, Envies, hx, natReport_val _ hA hb.le, Nat.cast_lt]

end Fits

/-! ## Codes

For the evaluation by the kernel, a description `o` is coded by the number with the octal digits
`o 0, o 1, …`, and the comparisons of all bundles by the bits of a second number: bit `8 * i + j`
tells whether the values `row i` prefer the bundle of `j` to that of `i`, and bit `56 + j` whether
the bundle of `j` is nonempty. -/

/-- The number with the octal digits `o 0, o 1, …`. -/
def code (o : Fin m → Fin (a + 1)) : ℕ := ∑ g, (o g).val * 8 ^ g.val

/-- The octal digit number `g`. -/
def digit (s g : ℕ) : ℕ := s / 8 ^ g % 8

/-- `worth` computed from the code. -/
def worthCode : List ℕ → ℕ → ℕ → ℕ
  | [], _, _ => 0
  | w :: l, s, j => (bif s % 8 == j + 1 then w else 0) + worthCode l (s / 8) j

/-- `rot` computed from the code. -/
def rotCode : ℕ → ℕ → (Fin a → Fin a) → ℕ
  | 0, _, _ => 0
  | m + 1, s, t => (if h : s % 8 - 1 < a then (bif s % 8 == 0 then 0 else (t ⟨_, h⟩).val + 1)
      else 0) + 8 * rotCode m (s / 8) t

/-- `edge` read from the table of bits. -/
def bitEdge (x : Fin a) (T : ℕ) (E : Fin a → Bool) (i j : Fin a) : Bool :=
  if i = x then E j else T.testBit (8 * i.val + j.val)

/-- The second components of `L` are the tables of the first components. -/
def Tabulates (a : ℕ) (row : ℕ → Fin m → ℕ) (L : List (ℕ × ℕ)) : Prop :=
  ∀ p ∈ L, (∀ i j : Fin a, p.2.testBit (8 * i.val + j.val) =
      Nat.blt (worthCode (List.ofFn (row i)) p.1 i) (worthCode (List.ofFn (row i)) p.1 j)) ∧
    ∀ j : Fin a, p.2.testBit (56 + j.val) =
      Nat.blt 0 (worthCode (List.replicate m 1) p.1 j)

/-- The code of `o` occurs in `L`. -/
def Listed (L : List (ℕ × ℕ)) (o : Fin m → Fin (a + 1)) : Prop := code o ∈ L.map Prod.fst

instance (L : List (ℕ × ℕ)) (o : Fin m → Fin (a + 1)) : Decidable (Listed L o) := by
  unfold Listed; infer_instance

theorem code_succ (o : Fin (m + 1) → Fin (a + 1)) :
    code o = (o 0).val + 8 * code (fun g => o g.succ) := by
  rw [code, Fin.sum_univ_succ, code, mul_sum]
  simp only [Fin.val_zero, pow_zero, mul_one, Fin.val_succ, pow_succ]
  congr 1
  exact sum_congr rfl fun g _ => by ring

theorem code_mod (ha : a < 8) (o : Fin (m + 1) → Fin (a + 1)) : code o % 8 = (o 0).val := by
  have := (o 0).isLt
  rw [code_succ]
  omega

theorem code_div (ha : a < 8) (o : Fin (m + 1) → Fin (a + 1)) :
    code o / 8 = code fun g => o g.succ := by
  have := (o 0).isLt
  rw [code_succ]
  omega

theorem digit_code (ha : a < 8) (o : Fin m → Fin (a + 1)) (g : Fin m) :
    digit (code o) g = (o g).val := by
  induction m with
  | zero => exact g.elim0
  | succ m ih =>
    refine Fin.cases ?_ (fun g => ?_) g
    · simp [digit, code_mod ha]
    · rw [← ih (fun g => o g.succ) g, digit, digit, ← code_div ha, Nat.div_div_eq_div_mul,
        Fin.val_succ, pow_succ']

theorem code_injective (ha : a < 8) {o o' : Fin m → Fin (a + 1)} (h : code o = code o') :
    o = o' := by
  ext g
  rw [← digit_code ha, ← digit_code ha, h]

theorem worthCode_code (ha : a < 8) (w : Fin m → ℕ) (o : Fin m → Fin (a + 1)) (j : Fin a) :
    worthCode (List.ofFn w) (code o) j = worth w o j := by
  induction m with
  | zero => simp [worthCode, worth]
  | succ m ih =>
    rw [List.ofFn_succ, worthCode, code_mod ha, code_div ha, ih, worth, worth,
      Fin.sum_univ_succ]
    by_cases h : (o 0).val = j.val + 1 <;> simp [h, Bool.cond_eq_ite]

theorem rotDigit (v : Fin (a + 1)) (t : Fin a → Fin a) :
    (if h : v.val - 1 < a then (bif v.val == 0 then 0 else (t ⟨_, h⟩).val + 1) else 0) =
      (Fin.cases (motive := fun _ => Fin (a + 1)) 0 (fun k => (t k).succ) v).val := by
  rcases v with ⟨_ | k, hk⟩
  · by_cases h : 0 - 1 < a <;> simp
  · have h : k < a := by omega
    simp only [Nat.add_sub_cancel, h, dite_true]
    rfl

theorem rotCode_code (ha : a < 8) (o : Fin m → Fin (a + 1)) (t : Fin a → Fin a) :
    rotCode m (code o) t = code (rot o t) := by
  induction m with
  | zero => simp [rotCode, code]
  | succ m ih =>
    rw [rotCode, code_div ha, ih, code_succ (rot o t)]
    simp only [code_mod ha]
    exact congrArg (· + _) (rotDigit (o 0) t)

theorem code_update (o : Fin m → Fin (a + 1)) (g : Fin m) (v : Fin (a + 1)) (h : o g = 0) :
    code (Function.update o g v) = code o + v.val * 8 ^ g.val := by
  classical
  rw [code, code, ← add_sum_erase _ _ (mem_univ g), ← add_sum_erase univ
    (fun g => (o g).val * 8 ^ g.val) (mem_univ g)]
  have h1 : ∑ k ∈ univ.erase g, (Function.update o g v k).val * 8 ^ k.val =
      ∑ k ∈ univ.erase g, (o k).val * 8 ^ k.val :=
    sum_congr rfl fun k hk => by rw [Function.update_of_ne (ne_of_mem_erase hk)]
  rw [h1]
  simp [h]
  ring

section Tables

variable {x : Fin a} {row : ℕ → Fin m → ℕ} {L : List (ℕ × ℕ)}

theorem Tabulates.bit (ha : a < 8) (hL : Tabulates a row L) {o : Fin m → Fin (a + 1)} {T : ℕ}
    (h : (code o, T) ∈ L) (i j : Fin a) :
    T.testBit (8 * i.val + j.val) = decide (worth (row i) o i < worth (row i) o j) := by
  rw [(hL _ h).1 i j, worthCode_code ha, worthCode_code ha, Bool.eq_iff_iff]
  simp [Nat.blt_eq]

theorem Tabulates.nonempty (ha : a < 8) (hL : Tabulates a row L) {o : Fin m → Fin (a + 1)}
    {T : ℕ} (h : (code o, T) ∈ L) {j : Fin a} {g : Fin m} (hg : (o g).val = j.val + 1) :
    T.testBit (56 + j.val) = true := by
  have h1 : List.replicate m 1 = List.ofFn fun _ : Fin m => 1 := by simp
  rw [(hL _ h).2 j, h1, worthCode_code ha, Nat.blt_eq]
  have h2 := single_le_sum (f := fun g => if (o g).val = j.val + 1 then 1 else 0)
    (fun _ _ => Nat.zero_le _) (mem_univ g)
  simp only [hg, if_true] at h2
  exact h2

theorem Tabulates.edge_eq (ha : a < 8) (hL : Tabulates a row L) {o : Fin m → Fin (a + 1)}
    {T : ℕ} (h : (code o, T) ∈ L) (E : Fin a → Bool) : edge x row E o = bitEdge x T E := by
  ext i j
  rw [edge, bitEdge, hL.bit ha h]

theorem Listed.table {o : Fin m → Fin (a + 1)} (ho : Listed L o) :
    ∃ T, (code o, T) ∈ L := by
  obtain ⟨p, hp, h⟩ := List.mem_map.mp ho
  exact ⟨p.2, h ▸ hp⟩

theorem closed_of_rotCheck (ha : a < 8) (hL : Tabulates a row L)
    {adm : ℕ → (Fin a → Bool) → Prop}
    (h : ∀ p ∈ L, ∀ E, adm p.2 E → ∀ t : Fin a → Fin a, Function.Injective t →
      (∀ j, t j = j ∨ bitEdge x p.2 E (t j) j = true) → rotCode m p.1 t ∈ L.map Prod.fst) :
    RotClosed x row (fun o E => ∃ T, (code o, T) ∈ L ∧ adm T E) (Listed L) := by
  rintro o - E ⟨T, hT, hE⟩ t ht h1
  rw [hL.edge_eq ha hT] at h1
  have h2 := h _ hT E hE t ht h1
  rwa [rotCode_code ha] at h2

/-- The check for the selection step, in terms of the codes. -/
def SelCheck (m : ℕ) (x : Fin a) (pr anyItem : Bool) (T s : ℕ) (E : Fin a → Bool)
    (C : List ℕ) : Prop :=
  (∃ i j, bitEdge x T E i j = true ∧ bitEdge x T E j i = true) ∨
    (∃ i, src (bitEdge x T E) i = true) ∧
    ∀ i, sel pr (bitEdge x T E) i = true → ∀ g : Fin m, digit s g = 0 →
      ((anyItem = true ∧ i = x) ∨ ∀ g' : Fin m, digit s g' = 0 → g ≤ g') →
      s + (i.val + 1) * 8 ^ g.val ∈ C

instance (m : ℕ) (x : Fin a) (pr anyItem : Bool) (T s : ℕ) (E : Fin a → Bool) (C : List ℕ) :
    Decidable (SelCheck m x pr anyItem T s E C) := by
  unfold SelCheck; infer_instance

theorem closed_of_selCheck (ha : a < 8) (hL : Tabulates a row L) {pr anyItem : Bool}
    {adm : ℕ → (Fin a → Bool) → Prop}
    (h : ∀ p ∈ L, (∃ g : Fin m, digit p.1 g = 0) → ∀ E, adm p.2 E →
      SelCheck m x pr anyItem p.2 p.1 E (L.map Prod.fst)) :
    SelClosed x row pr anyItem (fun o E => ∃ T, (code o, T) ∈ L ∧ adm T E) (Listed L) := by
  rintro o - ⟨g, hg⟩ E ⟨T, hT, hE⟩ h1
  rw [hL.edge_eq ha hT] at h1 ⊢
  have hd : ∀ g : Fin m, digit (code o) g = 0 ↔ o g = 0 := fun g => by
    rw [digit_code ha, Fin.ext_iff]
    rfl
  rcases h _ hT ⟨g, (hd g).mpr hg⟩ E hE with ⟨i, j, h2⟩ | ⟨h2, h3⟩
  · exact absurd h2 (h1 i j)
  · refine ⟨h2, fun i hi g hg h4 => ?_⟩
    have h5 := h3 i hi g ((hd g).mpr hg)
      (h4.imp_right fun h5 g' hg' => h5 g' ((hd g').mp hg'))
    rw [Listed, code_update o g _ hg]
    exact h5

end Tables

/-- The possible edges of agent `x`, in terms of the bits. -/
def anyBits (x : Fin a) (T : ℕ) (E : Fin a → Bool) : Prop :=
  ∀ j, E j = true → j ≠ x ∧ T.testBit (56 + j.val) = true

/-- The edges of agent `x` with the values `row x`, in terms of the bits. -/
def rowBits (x : Fin a) (T : ℕ) (E : Fin a → Bool) : Prop :=
  ∀ j, E j = T.testBit (8 * x.val + j.val)

instance (x : Fin a) (T : ℕ) : DecidablePred (anyBits x T) :=
  fun E => by unfold anyBits; infer_instance

instance (x : Fin a) (T : ℕ) : DecidablePred (rowBits x T) :=
  fun E => by unfold rowBits; infer_instance

theorem forall_vec4 {β : Type*} {P : (Fin 4 → β) → Prop}
    (h : ∀ e0 e1 e2 e3, P ![e0, e1, e2, e3]) (f : Fin 4 → β) : P f := by
  have h1 := h (f 0) (f 1) (f 2) (f 3)
  have h2 : ![f 0, f 1, f 2, f 3] = f := by
    ext i
    fin_cases i <;> rfl
  rwa [h2] at h1

/-- A form of the check for rotations with 4 agents that is quick to evaluate. -/
def RotCheck4 (m : ℕ) (x : Fin 4) (adm : ℕ → (Fin 4 → Bool) → Prop)
    (L : List (ℕ × ℕ)) : Prop :=
  ∀ p ∈ L, ∀ e0 e1 e2 e3, adm p.2 ![e0, e1, e2, e3] →
    ∀ t0, (t0 = 0 ∨ bitEdge x p.2 ![e0, e1, e2, e3] t0 0 = true) →
    ∀ t1, (t1 = 1 ∨ bitEdge x p.2 ![e0, e1, e2, e3] t1 1 = true) ∧
      t0 ≠ t1 →
    ∀ t2, (t2 = 2 ∨ bitEdge x p.2 ![e0, e1, e2, e3] t2 2 = true) ∧
      t0 ≠ t2 ∧ t1 ≠ t2 →
    ∀ t3, (t3 = 3 ∨ bitEdge x p.2 ![e0, e1, e2, e3] t3 3 = true) ∧
      t0 ≠ t3 ∧ t1 ≠ t3 ∧ t2 ≠ t3 →
      rotCode m p.1 ![t0, t1, t2, t3] ∈ L.map Prod.fst

theorem RotCheck4.closed {x : Fin 4} {row : ℕ → Fin m → ℕ}
    {adm : ℕ → (Fin 4 → Bool) → Prop} {L : List (ℕ × ℕ)} (hL : Tabulates 4 row L)
    (h : RotCheck4 m x adm L) :
    RotClosed x row (fun o E => ∃ T, (code o, T) ∈ L ∧ adm T E) (Listed L) := by
  refine closed_of_rotCheck (by decide) hL fun p hp => ?_
  refine forall_vec4 fun e0 e1 e2 e3 hE => ?_
  refine forall_vec4 fun t0 t1 t2 t3 ht h1 => ?_
  have ne : ∀ i j, i ≠ j → ![t0, t1, t2, t3] i ≠ ![t0, t1, t2, t3] j :=
    fun i j hij h2 => hij (ht h2)
  exact h p hp e0 e1 e2 e3 hE t0 (h1 0)
    t1 ⟨h1 1, ne 0 1 (by decide)⟩
    t2 ⟨h1 2, ne 0 2 (by decide), ne 1 2 (by decide)⟩
    t3 ⟨h1 3, ne 0 3 (by decide), ne 1 3 (by decide), ne 2 3 (by decide)⟩

theorem forall_vec5 {β : Type*} {P : (Fin 5 → β) → Prop}
    (h : ∀ e0 e1 e2 e3 e4, P ![e0, e1, e2, e3, e4]) (f : Fin 5 → β) : P f := by
  have h1 := h (f 0) (f 1) (f 2) (f 3) (f 4)
  have h2 : ![f 0, f 1, f 2, f 3, f 4] = f := by
    ext i
    fin_cases i <;> rfl
  rwa [h2] at h1

/-- A form of the check for rotations with 5 agents that is quick to evaluate. -/
def RotCheck5 (m : ℕ) (x : Fin 5) (adm : ℕ → (Fin 5 → Bool) → Prop)
    (L : List (ℕ × ℕ)) : Prop :=
  ∀ p ∈ L, ∀ e0 e1 e2 e3 e4, adm p.2 ![e0, e1, e2, e3, e4] →
    ∀ t0, (t0 = 0 ∨ bitEdge x p.2 ![e0, e1, e2, e3, e4] t0 0 = true) →
    ∀ t1, (t1 = 1 ∨ bitEdge x p.2 ![e0, e1, e2, e3, e4] t1 1 = true) ∧
      t0 ≠ t1 →
    ∀ t2, (t2 = 2 ∨ bitEdge x p.2 ![e0, e1, e2, e3, e4] t2 2 = true) ∧
      t0 ≠ t2 ∧ t1 ≠ t2 →
    ∀ t3, (t3 = 3 ∨ bitEdge x p.2 ![e0, e1, e2, e3, e4] t3 3 = true) ∧
      t0 ≠ t3 ∧ t1 ≠ t3 ∧ t2 ≠ t3 →
    ∀ t4, (t4 = 4 ∨ bitEdge x p.2 ![e0, e1, e2, e3, e4] t4 4 = true) ∧
      t0 ≠ t4 ∧ t1 ≠ t4 ∧ t2 ≠ t4 ∧ t3 ≠ t4 →
      rotCode m p.1 ![t0, t1, t2, t3, t4] ∈ L.map Prod.fst

theorem RotCheck5.closed {x : Fin 5} {row : ℕ → Fin m → ℕ}
    {adm : ℕ → (Fin 5 → Bool) → Prop} {L : List (ℕ × ℕ)} (hL : Tabulates 5 row L)
    (h : RotCheck5 m x adm L) :
    RotClosed x row (fun o E => ∃ T, (code o, T) ∈ L ∧ adm T E) (Listed L) := by
  refine closed_of_rotCheck (by decide) hL fun p hp => ?_
  refine forall_vec5 fun e0 e1 e2 e3 e4 hE => ?_
  refine forall_vec5 fun t0 t1 t2 t3 t4 ht h1 => ?_
  have ne : ∀ i j, i ≠ j → ![t0, t1, t2, t3, t4] i ≠ ![t0, t1, t2, t3, t4] j :=
    fun i j hij h2 => hij (ht h2)
  exact h p hp e0 e1 e2 e3 e4 hE t0 (h1 0)
    t1 ⟨h1 1, ne 0 1 (by decide)⟩
    t2 ⟨h1 2, ne 0 2 (by decide), ne 1 2 (by decide)⟩
    t3 ⟨h1 3, ne 0 3 (by decide), ne 1 3 (by decide), ne 2 3 (by decide)⟩
    t4 ⟨h1 4, ne 0 4 (by decide), ne 1 4 (by decide), ne 2 4 (by decide), ne 3 4 (by decide)⟩

/-! ## Instance S -/

/-- Instance S (Standard). The rows 0 to 2 are the item values
reported by the first 3 agents; row 3 is the report with which agent 3 attains her best value;
further agents report zero. -/
def rowS : ℕ → Fin 5 → ℕ
  | 0 => ![2, 1, 5, 0, 3]
  | 1 => ![1, 5, 0, 0, 1]
  | 2 => ![5, 0, 0, 1, 0]
  | 3 => ![2, 0, 0, 1, 1]
  | _ => fun _ => 0

/-- The profile of instance S with `n` agents. -/
def profileS (n : ℕ) : Profile n 5 := fun i => natReport (rowS i.val)

/-- The true valuation of agent 3 in instance S. -/
def trueS (H : ℝ) (hH : 3 < H) : Valuation 5 :=
  additive ![3, H, H, 1, 1] fun g => by
    fin_cases g <;> simp <;> linarith

/-- The bundles of agent `i` in the allocation that every best response produces. -/
def bundleS : ℕ → Finset (Fin 5)
  | 0 => {4}
  | 1 => {1, 2}
  | 2 => {3}
  | 3 => {0}
  | _ => ∅

/-- The allocation that every best response of agent 3 produces. -/
def finalS (n : ℕ) : Alloc n 5 := fun i => bundleS i.val

/-- The codes and tables of all descriptions that can occur when agent 3 may envy any set of
nonempty bundles. -/
def allS : List (ℕ × ℕ) := [
   (0, 0), (1, 72057594054770944), (17, 216172782130626560), (145, 216172782130626562),
   (1681, 504403158349447170), (13969, 504403158349447174), (18065, 1080863910585761802),
   (209, 504403158282338308), (83, 504403158332604416), (595, 504403158349381632),
   (4691, 504403158349381632), (8787, 504403158382936064), (12883, 504403158349381632),
   (16979, 1080863910636027904), (1107, 504403158366158848), (5203, 504403158382936064),
   (9299, 504403158366158848), (13395, 504403158366158848), (17491, 1080863910636027904),
   (1619, 504403158332604416), (5715, 504403158349381632), (9811, 504403158366158848),
   (13907, 504403158332604416), (18003, 1080863910636027904), (2131, 1080863910636027904),
   (6227, 1080863910636027904), (10323, 1080863910636027904), (14419, 1080863910636027904),
   (18515, 1080863910568919040), (4755, 504403158349381634), (6291, 1080863910636027906),
   (5780, 1080863910569443330)]

/-- The codes and tables of all descriptions that can occur when agent 3 reports row 3. -/
def bestS : List (ℕ × ℕ) := [
   (0, 0), (1, 72057594054770944), (17, 216172782130626560), (145, 216172782130626562),
   (1681, 504403158349447170), (18065, 1080863910585761802), (5780, 1080863910569443330)]

instance : Decidable (RotCheck4 5 3 (anyBits 3) allS) := by
  unfold RotCheck4; infer_instance

instance : Decidable (RotCheck4 5 3 (rowBits 3) bestS) := by
  unfold RotCheck4; infer_instance

instance (L : List (ℕ × ℕ)) : Decidable (Tabulates 4 rowS L) := by
  unfold Tabulates; infer_instance

theorem allS_tab : Tabulates 4 rowS allS := by decide +kernel

theorem bestS_tab : Tabulates 4 rowS bestS := by decide +kernel

theorem allS_rot : RotCheck4 5 3 (anyBits 3) allS := by decide +kernel

theorem bestS_rot : RotCheck4 5 3 (rowBits 3) bestS := by decide +kernel

theorem allS_sel : ∀ p ∈ allS, (∃ g : Fin 5, digit p.1 g = 0) → ∀ e0 e1 e2 e3,
    anyBits 3 p.2 ![e0, e1, e2, e3] →
      SelCheck 5 3 false false p.2 p.1 ![e0, e1, e2, e3] (allS.map Prod.fst) := by
  decide +kernel

theorem bestS_sel : ∀ p ∈ bestS, (∃ g : Fin 5, digit p.1 g = 0) → ∀ e0 e1 e2 e3,
    rowBits 3 p.2 ![e0, e1, e2, e3] →
      SelCheck 5 3 false false p.2 p.1 ![e0, e1, e2, e3] (bestS.map Prod.fst) := by
  decide +kernel

theorem allS_final : ∀ s ∈ allS.map Prod.fst, (∀ g : Fin 5, digit s g ≠ 0) →
    digit s 1 ≠ 4 ∧ digit s 2 ≠ 4 ∧ (digit s 0 = 4 → s = 5780) := by
  decide +kernel

theorem bestS_final : ∀ p ∈ bestS, (∀ g : Fin 5, digit p.1 g ≠ 0) → ∀ e0 e1 e2 e3,
    rowBits 3 p.2 ![e0, e1, e2, e3] →
      (∃ i j, bitEdge 3 p.2 ![e0, e1, e2, e3] i j = true ∧
        bitEdge 3 p.2 ![e0, e1, e2, e3] j i = true) ∨ p.1 = 5780 := by
  decide +kernel

theorem fitsS {n : ℕ} (hn : 4 ≤ n) (r : Report 5) :
    Fits (3 : Fin 4) rowS (Function.update (profileS n) ⟨3, by omega⟩ r) where
  le := hn
  zero i hi g := by
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hi
    rfl
  others i hi := by
    rw [Function.update_of_ne fun h => hi (by rw [h]; rfl)]
    rfl

theorem finalS_of_describes {n : ℕ} {A : Alloc n 5}
    (h : Describes (a := 4) ![4, 2, 2, 3, 1] A) : A = finalS n := by
  ext ⟨i, hi⟩ g
  rw [h]
  rcases i with _ | _ | _ | _ | i <;> fin_cases g <;> simp [finalS, bundleS]

/-- Whatever agent 3 reports, she ends with a subset of `{3, 4}`, or the final allocation is
`finalS n`, in which she has the item 0 alone. -/
theorem outcomeS {n : ℕ} (hn : 4 ≤ n)
    (rk : Equiv.Perm (Fin n) ↪ ℕ) (r : Report 5) :
    mechanism .standard rk (Function.update (profileS n) ⟨3, by omega⟩ r) ⟨3, by omega⟩
        ⊆ {3, 4} ∨
      mechanism .standard rk (Function.update (profileS n) ⟨3, by omega⟩ r) = finalS n := by
  obtain ⟨o, ho, hA, h0, -⟩ :=
    (fitsS hn r).output_mem .standard rk false (.inr (.inl (by simp)))
    _ (Listed allS) (by decide) (allS_rot.closed allS_tab)
    (closed_of_selCheck (by decide) allS_tab fun p hp h0 =>
      forall_vec4 (allS_sel p hp h0))
    (fun A o hA ho => by
      obtain ⟨T, hT⟩ := ho.table
      refine ⟨T, hT, fun j hj => ?_⟩
      obtain ⟨h1, g, hg⟩ := (fitsS hn r).anyEdges hA j hj
      exact ⟨h1, allS_tab.nonempty (by decide) hT hg⟩)
  obtain ⟨h1, h2, h⟩ := allS_final _ ho fun g => by
    rw [digit_code (by decide)]
    exact fun h1 => h0 g (Fin.ext h1)
  have hd := fun g => digit_code (by decide) o g
  have hc : code (![4, 2, 2, 3, 1] : Fin 5 → Fin (4 + 1)) = 5780 := by decide
  by_cases hp : o 0 = 4
  · have e1 := h ((hd 0).trans (by rw [hp]; rfl))
    rw [code_injective (by decide) (e1.trans hc.symm)] at hA
    exact .inr (finalS_of_describes hA)
  · refine .inl fun g hg => ?_
    have e1 : o g = 4 := Fin.ext ((hA _ g).mp hg)
    have e2 := (hd g).trans (by rw [e1]; rfl : (o g).val = 4)
    fin_cases g
    · exact absurd e1 hp
    · exact absurd e2 h1
    · exact absurd e2 h2
    · simp
    · simp

/-- With the report in row 3 the final allocation is `finalS n`. -/
theorem attainedS {n : ℕ} (hn : 4 ≤ n)
    (rk : Equiv.Perm (Fin n) ↪ ℕ) : mechanism .standard rk (profileS n) = finalS n := by
  have hu : Function.update (profileS n) ⟨3, by omega⟩ (natReport (rowS 3)) = profileS n :=
    Function.update_eq_self (⟨3, by omega⟩ : Fin n) (profileS n)
  have hf := fitsS hn (natReport (rowS 3))
  rw [hu] at hf
  obtain ⟨o, ho, hA, h0, E, ⟨T, hT, hE⟩, h2⟩ :=
    hf.output_mem .standard rk false (.inr (.inr rfl))
    _ (Listed bestS) (by decide) (bestS_rot.closed bestS_tab)
    (closed_of_selCheck (by decide) bestS_tab fun p hp h0 =>
      forall_vec4 (bestS_sel p hp h0))
    (fun A o hA ho => by
      obtain ⟨T, hT⟩ := ho.table
      refine ⟨T, hT, fun j => ?_⟩
      rw [hf.rowEdges rfl hA j, bestS_tab.bit (by decide) hT])
  rw [bestS_tab.edge_eq (by decide) hT] at h2
  have h3 : code o = 5780 := by
    refine (forall_vec4 (P := fun E => rowBits 3 T E → (∃ i j, bitEdge 3 T E i j = true ∧
      bitEdge 3 T E j i = true) ∨ code o = 5780) (bestS_final _ hT fun g => ?_)
      E hE).resolve_left fun ⟨i, j, h3⟩ => h2 i j h3
    rw [digit_code (by decide)]
    exact fun h1 => h0 g (Fin.ext h1)
  have hc : code (![4, 2, 2, 3, 1] : Fin 5 → Fin (4 + 1)) = 5780 := by decide
  rw [code_injective (by decide) (h3.trans hc.symm)] at hA
  exact finalS_of_describes hA

theorem valueS (H : ℝ) (hH : 3 < H) {n : ℕ} (hn : 4 ≤ n) :
    (trueS H hH).val (finalS n ⟨3, by omega⟩) = 3 := by
  simp [trueS, additive, finalS, bundleS]

theorem valueS_lt (H : ℝ) (hH : 3 < H) {S : Finset (Fin 5)} (hS : S ⊆ {3, 4}) :
    (trueS H hH).val S < 3 := by
  refine lt_of_le_of_lt ((trueS H hH).mono _ _ hS) ?_
  simp [trueS, additive]
  norm_num

/-- **The result for instance S.** For every order of the envy cycles, row 3 is a best response of
agent 3, its value is 3, and every best response produces the allocation `finalS n`. -/
theorem best_responseS {n : ℕ} (hn : 4 ≤ n)
    (rk : Equiv.Perm (Fin n) ↪ ℕ) (H : ℝ) (hH : 3 < H) :
    IsBestResponse .standard rk (trueS H hH) ⟨3, by omega⟩ (profileS n) ∧
    (trueS H hH).val (mechanism .standard rk (profileS n) ⟨3, by omega⟩) = 3 ∧
    ∀ r, IsBestResponse .standard rk (trueS H hH) ⟨3, by omega⟩
        (Function.update (profileS n) ⟨3, by omega⟩ r) →
      mechanism .standard rk (Function.update (profileS n) ⟨3, by omega⟩ r) = finalS n := by
  have h3 : (trueS H hH).val (mechanism .standard rk (profileS n) ⟨3, by omega⟩) = 3 := by
    rw [attainedS hn rk, valueS H hH hn]
  refine ⟨fun r => ?_, h3, fun r hr => ?_⟩
  · rw [h3]
    rcases outcomeS hn rk r with h | h
    · exact (valueS_lt H hH h).le
    · rw [h, valueS H hH hn]
  · rcases outcomeS hn rk r with h | h
    · have h1 := hr (profileS n ⟨3, by omega⟩)
      rw [Function.update_idem, Function.update_eq_self, h3] at h1
      exact absurd h1 (not_le.mpr (valueS_lt H hH h))
    · exact h

/-- The allocation `finalS n` is not `α`-EF1 from the perspective of agent 3 if `H > 3 / α`. -/
theorem not_ef1S (H : ℝ) (hH : 3 < H) {α : ℝ} (hα : 0 < α) (h : 3 / α < H) {n : ℕ}
    (hn : 4 ≤ n) : ¬ IsEF1From (trueS H hH) α (finalS n) ⟨3, by omega⟩ := by
  intro h1
  have h2 : 3 < α * H := by rwa [div_lt_iff₀' hα] at h
  obtain ⟨g, hg, h3⟩ := h1 ⟨1, by omega⟩ (by simp [finalS, bundleS])
  rw [valueS H hH hn] at h3
  have h4 : (trueS H hH).val (bundleS 1 \ {g}) = H := by
    have h5 : g = 1 ∨ g = 2 := by simpa [finalS, bundleS] using hg
    have e1 : ({1, 2} : Finset (Fin 5)) \ {1} = {2} := by decide
    have e2 : ({1, 2} : Finset (Fin 5)) \ {2} = {1} := by decide
    rcases h5 with rfl | rfl
    · simp [bundleS, e1, trueS, additive]
    · simp [bundleS, e2, trueS, additive]
  change α * (trueS H hH).val (bundleS _ \ {g}) ≤ 3 at h3
  rw [h4] at h3
  linarith

/-- **Standard, 4 or more agents.** For every `α > 0` there are a
true valuation of some agent and a profile such that, for every order of the envy cycles, she has a
best response, its value is positive, and no best response is `α`-EF1 from her perspective. -/
theorem no_guaranteeS {n : ℕ} (hn : 4 ≤ n) {α : ℝ}
    (hα : 0 < α) : ∃ (v : Valuation 5) (i : Fin n) (b : Profile n 5),
      ∀ rk : Equiv.Perm (Fin n) ↪ ℕ,
        IsBestResponse .standard rk v i b ∧ 0 < v.val (mechanism .standard rk b i) ∧
        ∀ r, IsBestResponse .standard rk v i (Function.update b i r) →
          ¬ IsEF1From v α (mechanism .standard rk (Function.update b i r)) i := by
  have hH : 3 < max 3 (3 / α) + 1 := lt_of_le_of_lt (le_max_left _ _) (lt_add_one _)
  have hH' : 3 / α < max 3 (3 / α) + 1 := lt_of_le_of_lt (le_max_right _ _) (lt_add_one _)
  refine ⟨trueS _ hH, ⟨3, by omega⟩, profileS n, fun rk => ?_⟩
  obtain ⟨h1, h2, h3⟩ := best_responseS hn rk _ hH
  refine ⟨h1, by rw [h2]; norm_num, fun r hr => ?_⟩
  rw [h3 r hr]
  exact not_ef1S _ hH hα hH' hn

/-! ## Instance P -/

/-- Instance P (Priority and Preferred-Item). The rows 0 to 3 are the item values
reported by the first 4 agents; row 4 is the report with which agent 4 attains her best value;
further agents report zero. -/
def rowP : ℕ → Fin 6 → ℕ
  | 0 => ![10, 1, 2, 3, 4, 5]
  | 1 => ![1, 2, 1, 5, 0, 3]
  | 2 => ![5, 1, 2, 0, 0, 0]
  | 3 => ![0, 5, 0, 0, 1, 0]
  | 4 => ![0, 2, 0, 0, 1, 1]
  | _ => fun _ => 0

/-- The profile of instance P with `n` agents. -/
def profileP (n : ℕ) : Profile n 6 := fun i => natReport (rowP i.val)

/-- The true valuation of agent 4 in instance P. -/
def trueP (H : ℝ) (hH : 3 < H) : Valuation 6 :=
  additive ![1, 3, H, H, 1, 1] fun g => by
    fin_cases g <;> simp <;> linarith

/-- The bundles of agent `i` in the allocation that every best response produces. -/
def bundleP : ℕ → Finset (Fin 6)
  | 0 => {0}
  | 1 => {5}
  | 2 => {2, 3}
  | 3 => {4}
  | 4 => {1}
  | _ => ∅

/-- The allocation that every best response of agent 4 produces. -/
def finalP (n : ℕ) : Alloc n 6 := fun i => bundleP i.val

/-- The codes and tables of all descriptions that can occur when agent 4 may envy any set of
nonempty bundles and take any available item. -/
def allP : List (ℕ × ℕ) := [
   (0, 0), (1, 72057594037993728), (17, 216172790737469440), (209, 504403166889050112),
   (1745, 504403166889051136), (18129, 1080863953552212992), (149201, 1080863953552215040),
   (181969, 2233785423799325696), (2257, 1080863919192475648), (1249, 1080863944928722944),
   (165089, 2233785449535569920), (13537, 1080863962108592128), (111841, 1080863962108592132),
   (177377, 2233785449535569920), (21729, 2233785449535569920), (120033, 2233785449535569920),
   (185569, 2233785415175831552), (75489, 1080863953518658560), (87777, 2233785449535570944),
   (83689, 2233785415444268032), (37987, 1080863949223624704)]

/-- The codes and tables of all descriptions that can occur when agent 4 reports row 4. -/
def bestP : List (ℕ × ℕ) := [
   (0, 0), (1, 72057594037993728), (17, 216172790737469440), (209, 504403166889050112),
   (1745, 504403166889051136), (18129, 1080863953552212992), (181969, 2233785423799325696),
   (83689, 2233785415444268032)]

set_option synthInstance.maxSize 1000 in
instance : Decidable (RotCheck5 6 4 (anyBits 4) allP) := by
  unfold RotCheck5; infer_instance

set_option synthInstance.maxSize 1000 in
instance : Decidable (RotCheck5 6 4 (rowBits 4) bestP) := by
  unfold RotCheck5; infer_instance

instance (L : List (ℕ × ℕ)) : Decidable (Tabulates 5 rowP L) := by
  unfold Tabulates; infer_instance

theorem allP_tab : Tabulates 5 rowP allP := by decide +kernel

theorem bestP_tab : Tabulates 5 rowP bestP := by decide +kernel

theorem allP_rot : RotCheck5 6 4 (anyBits 4) allP := by decide +kernel

theorem bestP_rot : RotCheck5 6 4 (rowBits 4) bestP := by decide +kernel

theorem allP_sel : ∀ p ∈ allP, (∃ g : Fin 6, digit p.1 g = 0) → ∀ e0 e1 e2 e3 e4,
    anyBits 4 p.2 ![e0, e1, e2, e3, e4] →
      SelCheck 6 4 true true p.2 p.1 ![e0, e1, e2, e3, e4] (allP.map Prod.fst) := by
  decide +kernel

theorem bestP_sel : ∀ p ∈ bestP, (∃ g : Fin 6, digit p.1 g = 0) → ∀ e0 e1 e2 e3 e4,
    rowBits 4 p.2 ![e0, e1, e2, e3, e4] →
      SelCheck 6 4 true false p.2 p.1 ![e0, e1, e2, e3, e4] (bestP.map Prod.fst) := by
  decide +kernel

theorem allP_final : ∀ s ∈ allP.map Prod.fst, (∀ g : Fin 6, digit s g ≠ 0) →
    digit s 0 ≠ 5 ∧ digit s 2 ≠ 5 ∧ digit s 3 ≠ 5 ∧ (digit s 1 = 5 → s = 83689) := by
  decide +kernel

theorem bestP_final : ∀ p ∈ bestP, (∀ g : Fin 6, digit p.1 g ≠ 0) → ∀ e0 e1 e2 e3 e4,
    rowBits 4 p.2 ![e0, e1, e2, e3, e4] →
      (∃ i j, bitEdge 4 p.2 ![e0, e1, e2, e3, e4] i j = true ∧
        bitEdge 4 p.2 ![e0, e1, e2, e3, e4] j i = true) ∨ p.1 = 83689 := by
  decide +kernel

theorem fitsP {n : ℕ} (hn : 5 ≤ n) (r : Report 6) :
    Fits (4 : Fin 5) rowP (Function.update (profileP n) ⟨4, by omega⟩ r) where
  le := hn
  zero i hi g := by
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hi
    rfl
  others i hi := by
    rw [Function.update_of_ne fun h => hi (by rw [h]; rfl)]
    rfl

theorem finalP_of_describes {n : ℕ} {A : Alloc n 6}
    (h : Describes (a := 5) ![1, 5, 3, 3, 4, 2] A) : A = finalP n := by
  ext ⟨i, hi⟩ g
  rw [h]
  rcases i with _ | _ | _ | _ | _ | i <;> fin_cases g <;> simp [finalP, bundleP]

/-- Whatever agent 4 reports, she ends with a subset of `{4, 5}`, or the final allocation is
`finalP n`, in which she has the item 1 alone. -/
theorem outcomeP (V : Variant) (hV : V ≠ .standard) {n : ℕ} (hn : 5 ≤ n)
    (rk : Equiv.Perm (Fin n) ↪ ℕ) (r : Report 6) :
    mechanism V rk (Function.update (profileP n) ⟨4, by omega⟩ r) ⟨4, by omega⟩
        ⊆ {4, 5} ∨
      mechanism V rk (Function.update (profileP n) ⟨4, by omega⟩ r) = finalP n := by
  have hpr : V.pr = true := by
    cases V
    · exact absurd rfl hV
    · rfl
    · rfl
  obtain ⟨o, ho, hA, h0, -⟩ :=
    (fitsP hn r).output_mem V rk true (.inl rfl)
    _ (Listed allP) (by decide) (allP_rot.closed allP_tab)
    (closed_of_selCheck (by decide) allP_tab fun p hp h0 =>
      forall_vec5 (hpr ▸ allP_sel p hp h0))
    (fun A o hA ho => by
      obtain ⟨T, hT⟩ := ho.table
      refine ⟨T, hT, fun j hj => ?_⟩
      obtain ⟨h1, g, hg⟩ := (fitsP hn r).anyEdges hA j hj
      exact ⟨h1, allP_tab.nonempty (by decide) hT hg⟩)
  obtain ⟨h0, h2, h3, h⟩ := allP_final _ ho fun g => by
    rw [digit_code (by decide)]
    exact fun h1 => h0 g (Fin.ext h1)
  have hd := fun g => digit_code (by decide) o g
  have hc : code (![1, 5, 3, 3, 4, 2] : Fin 6 → Fin (5 + 1)) = 83689 := by decide
  by_cases hp : o 1 = 5
  · have e1 := h ((hd 1).trans (by rw [hp]; rfl))
    rw [code_injective (by decide) (e1.trans hc.symm)] at hA
    exact .inr (finalP_of_describes hA)
  · refine .inl fun g hg => ?_
    have e1 : o g = 5 := Fin.ext ((hA _ g).mp hg)
    have e2 := (hd g).trans (by rw [e1]; rfl : (o g).val = 5)
    fin_cases g
    · exact absurd e2 h0
    · exact absurd e1 hp
    · exact absurd e2 h2
    · exact absurd e2 h3
    · simp
    · simp

/-- With the report in row 4 the final allocation is `finalP n`. -/
theorem attainedP (V : Variant) (hV : V ≠ .standard) {n : ℕ} (hn : 5 ≤ n)
    (rk : Equiv.Perm (Fin n) ↪ ℕ) : mechanism V rk (profileP n) = finalP n := by
  have hpr : V.pr = true := by
    cases V
    · exact absurd rfl hV
    · rfl
    · rfl
  have hu : Function.update (profileP n) ⟨4, by omega⟩ (natReport (rowP 4)) = profileP n :=
    Function.update_eq_self (⟨4, by omega⟩ : Fin n) (profileP n)
  have hf := fitsP hn (natReport (rowP 4))
  rw [hu] at hf
  obtain ⟨o, ho, hA, h0, E, ⟨T, hT, hE⟩, h2⟩ :=
    hf.output_mem V rk false (.inr (.inr rfl))
    _ (Listed bestP) (by decide) (bestP_rot.closed bestP_tab)
    (closed_of_selCheck (by decide) bestP_tab fun p hp h0 =>
      forall_vec5 (hpr ▸ bestP_sel p hp h0))
    (fun A o hA ho => by
      obtain ⟨T, hT⟩ := ho.table
      refine ⟨T, hT, fun j => ?_⟩
      rw [hf.rowEdges rfl hA j, bestP_tab.bit (by decide) hT])
  rw [bestP_tab.edge_eq (by decide) hT] at h2
  have h3 : code o = 83689 := by
    refine (forall_vec5 (P := fun E => rowBits 4 T E → (∃ i j, bitEdge 4 T E i j = true ∧
      bitEdge 4 T E j i = true) ∨ code o = 83689) (bestP_final _ hT fun g => ?_)
      E hE).resolve_left fun ⟨i, j, h3⟩ => h2 i j h3
    rw [digit_code (by decide)]
    exact fun h1 => h0 g (Fin.ext h1)
  have hc : code (![1, 5, 3, 3, 4, 2] : Fin 6 → Fin (5 + 1)) = 83689 := by decide
  rw [code_injective (by decide) (h3.trans hc.symm)] at hA
  exact finalP_of_describes hA

theorem valueP (H : ℝ) (hH : 3 < H) {n : ℕ} (hn : 5 ≤ n) :
    (trueP H hH).val (finalP n ⟨4, by omega⟩) = 3 := by
  simp [trueP, additive, finalP, bundleP]

theorem valueP_lt (H : ℝ) (hH : 3 < H) {S : Finset (Fin 6)} (hS : S ⊆ {4, 5}) :
    (trueP H hH).val S < 3 := by
  refine lt_of_le_of_lt ((trueP H hH).mono _ _ hS) ?_
  simp [trueP, additive]
  norm_num

/-- **The result for instance P.** For every order of the envy cycles, row 4 is a best response of
agent 4, its value is 3, and every best response produces the allocation `finalP n`. -/
theorem best_responseP (V : Variant) (hV : V ≠ .standard) {n : ℕ} (hn : 5 ≤ n)
    (rk : Equiv.Perm (Fin n) ↪ ℕ) (H : ℝ) (hH : 3 < H) :
    IsBestResponse V rk (trueP H hH) ⟨4, by omega⟩ (profileP n) ∧
    (trueP H hH).val (mechanism V rk (profileP n) ⟨4, by omega⟩) = 3 ∧
    ∀ r, IsBestResponse V rk (trueP H hH) ⟨4, by omega⟩
        (Function.update (profileP n) ⟨4, by omega⟩ r) →
      mechanism V rk (Function.update (profileP n) ⟨4, by omega⟩ r) = finalP n := by
  have h3 : (trueP H hH).val (mechanism V rk (profileP n) ⟨4, by omega⟩) = 3 := by
    rw [attainedP V hV hn rk, valueP H hH hn]
  refine ⟨fun r => ?_, h3, fun r hr => ?_⟩
  · rw [h3]
    rcases outcomeP V hV hn rk r with h | h
    · exact (valueP_lt H hH h).le
    · rw [h, valueP H hH hn]
  · rcases outcomeP V hV hn rk r with h | h
    · have h1 := hr (profileP n ⟨4, by omega⟩)
      rw [Function.update_idem, Function.update_eq_self, h3] at h1
      exact absurd h1 (not_le.mpr (valueP_lt H hH h))
    · exact h

/-- The allocation `finalP n` is not `α`-EF1 from the perspective of agent 4 if `H > 3 / α`. -/
theorem not_ef1P (H : ℝ) (hH : 3 < H) {α : ℝ} (hα : 0 < α) (h : 3 / α < H) {n : ℕ}
    (hn : 5 ≤ n) : ¬ IsEF1From (trueP H hH) α (finalP n) ⟨4, by omega⟩ := by
  intro h1
  have h2 : 3 < α * H := by rwa [div_lt_iff₀' hα] at h
  obtain ⟨g, hg, h3⟩ := h1 ⟨2, by omega⟩ (by simp [finalP, bundleP])
  rw [valueP H hH hn] at h3
  have h4 : (trueP H hH).val (bundleP 2 \ {g}) = H := by
    have h5 : g = 2 ∨ g = 3 := by simpa [finalP, bundleP] using hg
    have e1 : ({2, 3} : Finset (Fin 6)) \ {2} = {3} := by decide
    have e2 : ({2, 3} : Finset (Fin 6)) \ {3} = {2} := by decide
    rcases h5 with rfl | rfl
    · simp [bundleP, e1, trueP, additive]
    · simp [bundleP, e2, trueP, additive]
  change α * (trueP H hH).val (bundleP _ \ {g}) ≤ 3 at h3
  rw [h4] at h3
  linarith

/-- **Priority and Preferred-Item, 5 or more agents.** For every `α > 0` there are a
true valuation of some agent and a profile such that, for every order of the envy cycles, she has a
best response, its value is positive, and no best response is `α`-EF1 from her perspective. -/
theorem no_guaranteeP (V : Variant) (hV : V ≠ .standard) {n : ℕ} (hn : 5 ≤ n) {α : ℝ}
    (hα : 0 < α) : ∃ (v : Valuation 6) (i : Fin n) (b : Profile n 6),
      ∀ rk : Equiv.Perm (Fin n) ↪ ℕ,
        IsBestResponse V rk v i b ∧ 0 < v.val (mechanism V rk b i) ∧
        ∀ r, IsBestResponse V rk v i (Function.update b i r) →
          ¬ IsEF1From v α (mechanism V rk (Function.update b i r)) i := by
  have hH : 3 < max 3 (3 / α) + 1 := lt_of_le_of_lt (le_max_left _ _) (lt_add_one _)
  have hH' : 3 / α < max 3 (3 / α) + 1 := lt_of_le_of_lt (le_max_right _ _) (lt_add_one _)
  refine ⟨trueP _ hH, ⟨4, by omega⟩, profileP n, fun rk => ?_⟩
  obtain ⟨h1, h2, h3⟩ := best_responseP V hV hn rk _ hH
  refine ⟨h1, by rw [h2]; norm_num, fun r hr => ?_⟩
  rw [h3 r hr]
  exact not_ef1P _ hH hα hH' hn

/-! ## Instance F -/

/-- Instance F (Priority and Preferred-Item). The rows 0 to 2 are the item values
reported by the first 3 agents; row 3 is the report with which agent 3 attains her best value;
further agents report zero. -/
def rowF : ℕ → Fin 5 → ℕ
  | 0 => ![0, 1, 1, 0, 0]
  | 1 => ![0, 1, 0, 0, 0]
  | 2 => ![1, 1, 2, 0, 2]
  | 3 => ![0, 2, 0, 1, 1]
  | _ => fun _ => 0

/-- The profile of instance F with `n` agents. -/
def profileF (n : ℕ) : Profile n 5 := fun i => natReport (rowF i.val)

/-- The true valuation of agent 3 in instance F. -/
def trueF (H : ℝ) (hH : 3 < H) : Valuation 5 :=
  additive ![H, 3, H, 1, 1] fun g => by
    fin_cases g <;> simp <;> linarith

/-- The bundles of agent `i` in the allocation that every best response produces. -/
def bundleF : ℕ → Finset (Fin 5)
  | 0 => {0, 2}
  | 1 => {3}
  | 2 => {4}
  | 3 => {1}
  | _ => ∅

/-- The allocation that every best response of agent 3 produces. -/
def finalF (n : ℕ) : Alloc n 5 := fun i => bundleF i.val

/-- The codes and tables of all descriptions that can occur when agent 3 may envy any set of
nonempty bundles and take any available item. -/
def allF : List (ℕ × ℕ) := [
   (0, 0), (1, 72057594037993472), (13905, 504403158366224384), (14417, 1080863910602539008),
   (209, 504403158299049990), (16593, 1080863910602473478), (721, 504403158315827206),
   (4817, 504403158315892742), (17105, 1080863910602473478), (2257, 1080863910602473478),
   (6353, 1080863910602539014), (18641, 1080863910568919046), (25, 360287970256749572),
   (89, 360287970256815104), (1113, 504403158366225408), (9305, 504403158366356480),
   (17497, 1080863910636618752), (153, 504403158332736518), (13409, 1080863910568986624),
   (13907, 504403158366158848), (14419, 1080863910602473472)]

/-- The codes and tables of all descriptions that can occur when agent 3 reports row 3. -/
def bestF : List (ℕ × ℕ) := [
   (0, 0), (1, 72057594037993472), (25, 360287970256749572), (89, 360287970256815104),
   (1113, 504403158366225408), (17497, 1080863910636618752), (13409, 1080863910568986624)]

instance : Decidable (RotCheck4 5 3 (anyBits 3) allF) := by
  unfold RotCheck4; infer_instance

instance : Decidable (RotCheck4 5 3 (rowBits 3) bestF) := by
  unfold RotCheck4; infer_instance

instance (L : List (ℕ × ℕ)) : Decidable (Tabulates 4 rowF L) := by
  unfold Tabulates; infer_instance

theorem allF_tab : Tabulates 4 rowF allF := by decide +kernel

theorem bestF_tab : Tabulates 4 rowF bestF := by decide +kernel

theorem allF_rot : RotCheck4 5 3 (anyBits 3) allF := by decide +kernel

theorem bestF_rot : RotCheck4 5 3 (rowBits 3) bestF := by decide +kernel

theorem allF_sel : ∀ p ∈ allF, (∃ g : Fin 5, digit p.1 g = 0) → ∀ e0 e1 e2 e3,
    anyBits 3 p.2 ![e0, e1, e2, e3] →
      SelCheck 5 3 true true p.2 p.1 ![e0, e1, e2, e3] (allF.map Prod.fst) := by
  decide +kernel

theorem bestF_sel : ∀ p ∈ bestF, (∃ g : Fin 5, digit p.1 g = 0) → ∀ e0 e1 e2 e3,
    rowBits 3 p.2 ![e0, e1, e2, e3] →
      SelCheck 5 3 true false p.2 p.1 ![e0, e1, e2, e3] (bestF.map Prod.fst) := by
  decide +kernel

theorem allF_final : ∀ s ∈ allF.map Prod.fst, (∀ g : Fin 5, digit s g ≠ 0) →
    digit s 0 ≠ 4 ∧ digit s 2 ≠ 4 ∧ (digit s 1 = 4 → s = 13409) := by
  decide +kernel

theorem bestF_final : ∀ p ∈ bestF, (∀ g : Fin 5, digit p.1 g ≠ 0) → ∀ e0 e1 e2 e3,
    rowBits 3 p.2 ![e0, e1, e2, e3] →
      (∃ i j, bitEdge 3 p.2 ![e0, e1, e2, e3] i j = true ∧
        bitEdge 3 p.2 ![e0, e1, e2, e3] j i = true) ∨ p.1 = 13409 := by
  decide +kernel

theorem fitsF {n : ℕ} (hn : 4 ≤ n) (r : Report 5) :
    Fits (3 : Fin 4) rowF (Function.update (profileF n) ⟨3, by omega⟩ r) where
  le := hn
  zero i hi g := by
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hi
    rfl
  others i hi := by
    rw [Function.update_of_ne fun h => hi (by rw [h]; rfl)]
    rfl

theorem finalF_of_describes {n : ℕ} {A : Alloc n 5}
    (h : Describes (a := 4) ![1, 4, 1, 2, 3] A) : A = finalF n := by
  ext ⟨i, hi⟩ g
  rw [h]
  rcases i with _ | _ | _ | _ | i <;> fin_cases g <;> simp [finalF, bundleF]

/-- Whatever agent 3 reports, she ends with a subset of `{3, 4}`, or the final allocation is
`finalF n`, in which she has the item 1 alone. -/
theorem outcomeF (V : Variant) (hV : V ≠ .standard) {n : ℕ} (hn : 4 ≤ n)
    (rk : Equiv.Perm (Fin n) ↪ ℕ) (r : Report 5) :
    mechanism V rk (Function.update (profileF n) ⟨3, by omega⟩ r) ⟨3, by omega⟩
        ⊆ {3, 4} ∨
      mechanism V rk (Function.update (profileF n) ⟨3, by omega⟩ r) = finalF n := by
  have hpr : V.pr = true := by
    cases V
    · exact absurd rfl hV
    · rfl
    · rfl
  obtain ⟨o, ho, hA, h0, -⟩ :=
    (fitsF hn r).output_mem V rk true (.inl rfl)
    _ (Listed allF) (by decide) (allF_rot.closed allF_tab)
    (closed_of_selCheck (by decide) allF_tab fun p hp h0 =>
      forall_vec4 (hpr ▸ allF_sel p hp h0))
    (fun A o hA ho => by
      obtain ⟨T, hT⟩ := ho.table
      refine ⟨T, hT, fun j hj => ?_⟩
      obtain ⟨h1, g, hg⟩ := (fitsF hn r).anyEdges hA j hj
      exact ⟨h1, allF_tab.nonempty (by decide) hT hg⟩)
  obtain ⟨h0, h2, h⟩ := allF_final _ ho fun g => by
    rw [digit_code (by decide)]
    exact fun h1 => h0 g (Fin.ext h1)
  have hd := fun g => digit_code (by decide) o g
  have hc : code (![1, 4, 1, 2, 3] : Fin 5 → Fin (4 + 1)) = 13409 := by decide
  by_cases hp : o 1 = 4
  · have e1 := h ((hd 1).trans (by rw [hp]; rfl))
    rw [code_injective (by decide) (e1.trans hc.symm)] at hA
    exact .inr (finalF_of_describes hA)
  · refine .inl fun g hg => ?_
    have e1 : o g = 4 := Fin.ext ((hA _ g).mp hg)
    have e2 := (hd g).trans (by rw [e1]; rfl : (o g).val = 4)
    fin_cases g
    · exact absurd e2 h0
    · exact absurd e1 hp
    · exact absurd e2 h2
    · simp
    · simp

/-- With the report in row 3 the final allocation is `finalF n`. -/
theorem attainedF (V : Variant) (hV : V ≠ .standard) {n : ℕ} (hn : 4 ≤ n)
    (rk : Equiv.Perm (Fin n) ↪ ℕ) : mechanism V rk (profileF n) = finalF n := by
  have hpr : V.pr = true := by
    cases V
    · exact absurd rfl hV
    · rfl
    · rfl
  have hu : Function.update (profileF n) ⟨3, by omega⟩ (natReport (rowF 3)) = profileF n :=
    Function.update_eq_self (⟨3, by omega⟩ : Fin n) (profileF n)
  have hf := fitsF hn (natReport (rowF 3))
  rw [hu] at hf
  obtain ⟨o, ho, hA, h0, E, ⟨T, hT, hE⟩, h2⟩ :=
    hf.output_mem V rk false (.inr (.inr rfl))
    _ (Listed bestF) (by decide) (bestF_rot.closed bestF_tab)
    (closed_of_selCheck (by decide) bestF_tab fun p hp h0 =>
      forall_vec4 (hpr ▸ bestF_sel p hp h0))
    (fun A o hA ho => by
      obtain ⟨T, hT⟩ := ho.table
      refine ⟨T, hT, fun j => ?_⟩
      rw [hf.rowEdges rfl hA j, bestF_tab.bit (by decide) hT])
  rw [bestF_tab.edge_eq (by decide) hT] at h2
  have h3 : code o = 13409 := by
    refine (forall_vec4 (P := fun E => rowBits 3 T E → (∃ i j, bitEdge 3 T E i j = true ∧
      bitEdge 3 T E j i = true) ∨ code o = 13409) (bestF_final _ hT fun g => ?_)
      E hE).resolve_left fun ⟨i, j, h3⟩ => h2 i j h3
    rw [digit_code (by decide)]
    exact fun h1 => h0 g (Fin.ext h1)
  have hc : code (![1, 4, 1, 2, 3] : Fin 5 → Fin (4 + 1)) = 13409 := by decide
  rw [code_injective (by decide) (h3.trans hc.symm)] at hA
  exact finalF_of_describes hA

theorem valueF (H : ℝ) (hH : 3 < H) {n : ℕ} (hn : 4 ≤ n) :
    (trueF H hH).val (finalF n ⟨3, by omega⟩) = 3 := by
  simp [trueF, additive, finalF, bundleF]

theorem valueF_lt (H : ℝ) (hH : 3 < H) {S : Finset (Fin 5)} (hS : S ⊆ {3, 4}) :
    (trueF H hH).val S < 3 := by
  refine lt_of_le_of_lt ((trueF H hH).mono _ _ hS) ?_
  simp [trueF, additive]
  norm_num

/-- **The result for instance F.** For every order of the envy cycles, row 3 is a best response of
agent 3, its value is 3, and every best response produces the allocation `finalF n`. -/
theorem best_responseF (V : Variant) (hV : V ≠ .standard) {n : ℕ} (hn : 4 ≤ n)
    (rk : Equiv.Perm (Fin n) ↪ ℕ) (H : ℝ) (hH : 3 < H) :
    IsBestResponse V rk (trueF H hH) ⟨3, by omega⟩ (profileF n) ∧
    (trueF H hH).val (mechanism V rk (profileF n) ⟨3, by omega⟩) = 3 ∧
    ∀ r, IsBestResponse V rk (trueF H hH) ⟨3, by omega⟩
        (Function.update (profileF n) ⟨3, by omega⟩ r) →
      mechanism V rk (Function.update (profileF n) ⟨3, by omega⟩ r) = finalF n := by
  have h3 : (trueF H hH).val (mechanism V rk (profileF n) ⟨3, by omega⟩) = 3 := by
    rw [attainedF V hV hn rk, valueF H hH hn]
  refine ⟨fun r => ?_, h3, fun r hr => ?_⟩
  · rw [h3]
    rcases outcomeF V hV hn rk r with h | h
    · exact (valueF_lt H hH h).le
    · rw [h, valueF H hH hn]
  · rcases outcomeF V hV hn rk r with h | h
    · have h1 := hr (profileF n ⟨3, by omega⟩)
      rw [Function.update_idem, Function.update_eq_self, h3] at h1
      exact absurd h1 (not_le.mpr (valueF_lt H hH h))
    · exact h

/-- The allocation `finalF n` is not `α`-EF1 from the perspective of agent 3 if `H > 3 / α`. -/
theorem not_ef1F (H : ℝ) (hH : 3 < H) {α : ℝ} (hα : 0 < α) (h : 3 / α < H) {n : ℕ}
    (hn : 4 ≤ n) : ¬ IsEF1From (trueF H hH) α (finalF n) ⟨3, by omega⟩ := by
  intro h1
  have h2 : 3 < α * H := by rwa [div_lt_iff₀' hα] at h
  obtain ⟨g, hg, h3⟩ := h1 ⟨0, by omega⟩ (by simp [finalF, bundleF])
  rw [valueF H hH hn] at h3
  have h4 : (trueF H hH).val (bundleF 0 \ {g}) = H := by
    have h5 : g = 0 ∨ g = 2 := by simpa [finalF, bundleF] using hg
    have e1 : ({0, 2} : Finset (Fin 5)) \ {0} = {2} := by decide
    have e2 : ({0, 2} : Finset (Fin 5)) \ {2} = {0} := by decide
    rcases h5 with rfl | rfl
    · simp [bundleF, e1, trueF, additive]
    · simp [bundleF, e2, trueF, additive]
  change α * (trueF H hH).val (bundleF _ \ {g}) ≤ 3 at h3
  rw [h4] at h3
  linarith

/-- **Priority and Preferred-Item, 4 or more agents.** For every `α > 0` there are a
true valuation of some agent and a profile such that, for every order of the envy cycles, she has a
best response, its value is positive, and no best response is `α`-EF1 from her perspective. -/
theorem no_guaranteeF (V : Variant) (hV : V ≠ .standard) {n : ℕ} (hn : 4 ≤ n) {α : ℝ}
    (hα : 0 < α) : ∃ (v : Valuation 5) (i : Fin n) (b : Profile n 5),
      ∀ rk : Equiv.Perm (Fin n) ↪ ℕ,
        IsBestResponse V rk v i b ∧ 0 < v.val (mechanism V rk b i) ∧
        ∀ r, IsBestResponse V rk v i (Function.update b i r) →
          ¬ IsEF1From v α (mechanism V rk (Function.update b i r)) i := by
  have hH : 3 < max 3 (3 / α) + 1 := lt_of_le_of_lt (le_max_left _ _) (lt_add_one _)
  have hH' : 3 / α < max 3 (3 / α) + 1 := lt_of_le_of_lt (le_max_right _ _) (lt_add_one _)
  refine ⟨trueF _ hH, ⟨3, by omega⟩, profileF n, fun rk => ?_⟩
  obtain ⟨h1, h2, h3⟩ := best_responseF V hV hn rk _ hH
  refine ⟨h1, by rw [h2]; norm_num, fun r hr => ?_⟩
  rw [h3 r hr]
  exact not_ef1F _ hH hα hH' hn

end EnvyCycle

#print axioms EnvyCycle.isOutput_iff
#print axioms EnvyCycle.best_responseS
#print axioms EnvyCycle.best_responseP
#print axioms EnvyCycle.no_guaranteeS
#print axioms EnvyCycle.no_guaranteeP
#print axioms EnvyCycle.best_responseF
#print axioms EnvyCycle.no_guaranteeF
