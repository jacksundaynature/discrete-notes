import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Prod.Lex
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Tactic

/-!
# Every temporal election has an outcome that provides Core

The definitions are those of B. Phillips, E. Elkind, N. Teh and T. Wąs, *Strengthening Proportionality in Temporal Voting*,
arXiv:2505.22513v1, Definition 6.1. The voters are the elements of a finite type `N`, the rounds those of a finite type `ρ`
(in the source the numbers `1, …, ℓ`), and the candidates those of a finite non-empty type `C`. In round `r` voter `i` approves
the set `a i r` of candidates, which may be empty.

- `exists_core`: there is an outcome that provides Core; `exists_PAV_max_core`: there is one with the largest PAV score.
- `exists_wCore`: there is an outcome that provides wCore.
- `Stable.core`: an outcome provides Core if no change in a single round increases the PAV score, and no change in a single
  round keeps the PAV score and lowers the least satisfaction of a voter. In particular, among the outcomes with the largest
  PAV score, one whose least satisfaction is as small as possible provides Core.
-/

namespace TemporalCore

open Finset

variable {N ρ C : Type*} [Fintype N] [Fintype ρ] [DecidableEq ρ] [DecidableEq C]

/-! ## Definitions -/

/-- The satisfaction of voter `i` with a choice `o'` of candidates for the rounds in `R`: the number of the rounds `r ∈ R` in
which `i` approves `o' r`. -/
def sat (a : N → ρ → Finset C) (R : Finset ρ) (o' : {r // r ∈ R} → C) (i : N) : ℕ :=
  (univ.filter fun r : {r // r ∈ R} => o' r ∈ a i r).card

/-- The satisfaction of voter `i` with the outcome `o`: the number of rounds in which `i` approves the chosen candidate. -/
def util (a : N → ρ → Finset C) (o : ρ → C) (i : N) : ℕ := (univ.filter fun r => o r ∈ a i r).card

/-- The outcome `o` satisfies the condition of Core for the group `S` and the set `T` of rounds: there is a set `R ⊆ T` of
`⌊|T| |S| / n⌋` rounds such that for each choice of candidates for the rounds in `R`, some member of `S` is not better off than
with `o`. (`/` is the division of natural numbers, rounded down.) -/
def CoreFor (a : N → ρ → Finset C) (o : ρ → C) (S : Finset N) (T : Finset ρ) : Prop :=
  ∃ R ⊆ T, R.card = T.card * S.card / Fintype.card N ∧
    ∀ o' : {r // r ∈ R} → C, ∃ i ∈ S, sat a R o' i ≤ util a o i

/-- The outcome `o` provides Core. -/
def Core (a : N → ρ → Finset C) (o : ρ → C) : Prop := ∀ S : Finset N, S.Nonempty → ∀ T : Finset ρ, CoreFor a o S T

/-- The outcome `o` provides wCore: the condition for the set of all rounds. -/
def WCore (a : N → ρ → Finset C) (o : ρ → C) : Prop := ∀ S : Finset N, S.Nonempty → CoreFor a o S univ

/-- `∑ᵢ ∑_{v < uᵢ} w v`. -/
def score (w : ℕ → ℚ) (a : N → ρ → Finset C) (o : ρ → C) : ℚ := ∑ i, ∑ v ∈ range (util a o i), w v

/-- The weights `1/(v+1)` of PAV. -/
def w1 (v : ℕ) : ℚ := 1 / (v + 1)

/-- `PAV(o) = ∑ᵢ ∑_{v=1}^{uᵢ} 1/v`. -/
def PAV (a : N → ρ → Finset C) (o : ρ → C) : ℚ := score w1 a o

/-- The least satisfaction `minᵢ uᵢ` of a voter. -/
noncomputable def least (a : N → ρ → Finset C) (o : ρ → C) : ℕ := ⨅ i, util a o i

/-- No change of the candidate in a single round increases PAV, or keeps PAV and lowers the least satisfaction. -/
def Stable (a : N → ρ → Finset C) (o : ρ → C) : Prop :=
  ∀ r c, PAV a (Function.update o r c) ≤ PAV a o ∧
    (PAV a (Function.update o r c) = PAV a o → least a o ≤ least a (Function.update o r c))

/-! ## The change of a score in one round -/

/-- `1` if voter `i` approves `c` in round `r`, and `0` otherwise. -/
def ap (a : N → ρ → Finset C) (i : N) (r : ρ) (c : C) : ℚ := if c ∈ a i r then 1 else 0

/-- The sum of `w(uᵢ - 1)` over the voters who approve the candidate chosen in round `r`. -/
def Q (w : ℕ → ℚ) (a : N → ρ → Finset C) (o : ρ → C) (r : ρ) : ℚ := ∑ i, ap a i r (o r) * w (util a o i - 1)

/-- The sum of `w(uᵢ)` over the voters who approve `c` in round `r`. -/
def A (w : ℕ → ℚ) (a : N → ρ → Finset C) (o : ρ → C) (r : ρ) (c : C) : ℚ := ∑ i, ap a i r c * w (util a o i)

variable {a : N → ρ → Finset C} {o : ρ → C}

omit [Fintype N] [Fintype ρ] [DecidableEq ρ] in
theorem ap_nonneg (i : N) (r : ρ) (c : C) : 0 ≤ ap a i r c := by unfold ap; split_ifs <;> norm_num

omit [Fintype N] [Fintype ρ] [DecidableEq ρ] in
theorem sum_ap (R : Finset ρ) (f : ρ → C) (i : N) :
    ∑ r ∈ R, ap a i r (f r) = ((R.filter fun r => f r ∈ a i r).card : ℚ) := by
  simp only [ap, sum_boole]

omit [Fintype N] [DecidableEq ρ] in
theorem util_ap (i : N) : ∑ r, ap a i r (o r) = (util a o i : ℚ) := sum_ap univ o i

omit [Fintype N] [DecidableEq ρ] in
theorem util_pos {i : N} {r : ρ} (h : o r ∈ a i r) : 1 ≤ util a o i :=
  card_pos.2 ⟨r, mem_filter.2 ⟨mem_univ r, h⟩⟩

omit [Fintype N] in
theorem util_update (r : ρ) (c : C) (i : N) :
    util a (Function.update o r c) i + (if o r ∈ a i r then 1 else 0) = util a o i + (if c ∈ a i r then 1 else 0) := by
  unfold util
  rw [card_filter, card_filter, ← add_sum_erase univ _ (mem_univ r), ← add_sum_erase univ _ (mem_univ r),
    Function.update_self]
  have : ∑ x ∈ univ.erase r, (if Function.update o r c x ∈ a i x then 1 else 0) =
      ∑ x ∈ univ.erase r, (if o x ∈ a i x then 1 else 0) :=
    sum_congr rfl fun x hx => by rw [Function.update_of_ne (ne_of_mem_erase hx)]
  rw [this]; omega

/-- The change of a score, if the candidate of round `r` is replaced by `c`. -/
theorem score_update (w : ℕ → ℚ) (r : ρ) (c : C) :
    score w a (Function.update o r c) + Q w a o r = score w a o + A w a o r c +
      ∑ i, ap a i r (o r) * ap a i r c * (w (util a o i - 1) - w (util a o i)) := by
  unfold score Q A
  rw [← sum_add_distrib, ← sum_add_distrib, ← sum_add_distrib]
  refine sum_congr rfl fun i _ => ?_
  have h := util_update (a := a) (o := o) r c i
  unfold ap
  generalize util a (Function.update o r c) i = u' at h ⊢
  generalize util a o i = u at h ⊢
  by_cases h1 : o r ∈ a i r <;> by_cases h2 : c ∈ a i r <;> simp only [h1, h2, if_true, if_false, add_zero] at h ⊢
  · obtain rfl : u' = u := by omega
    ring
  · subst h; rw [sum_range_succ, Nat.add_sub_cancel]; ring
  · subst h; rw [sum_range_succ]; ring
  · subst h; ring

theorem w1_lt {u : ℕ} (hu : 1 ≤ u) : w1 u < w1 (u - 1) := by
  obtain ⟨v, rfl⟩ : ∃ v, u = v + 1 := ⟨u - 1, by omega⟩
  unfold w1
  rw [Nat.add_sub_cancel]
  apply one_div_lt_one_div_of_lt <;> push_cast <;> [positivity; linarith]

omit [Fintype N] [DecidableEq ρ] in
theorem D_nonneg (r : ρ) (c : C) (i : N) :
    0 ≤ ap a i r (o r) * ap a i r c * (w1 (util a o i - 1) - w1 (util a o i)) := by
  by_cases h : o r ∈ a i r
  · exact mul_nonneg (mul_nonneg (ap_nonneg _ _ _) (ap_nonneg _ _ _)) (sub_nonneg.2 (w1_lt (util_pos h)).le)
  · simp [ap, h]

/-- The change of PAV, if the candidate of round `r` is replaced by `c`. If PAV does not increase, the sum for `c` is at most the
one for the chosen candidate. -/
theorem step_le {r : ρ} {c : C} (ho : PAV a (Function.update o r c) ≤ PAV a o) : A w1 a o r c ≤ Q w1 a o r := by
  have h2 := score_update (a := a) (o := o) w1 r c
  have h3 := sum_nonneg fun i (_ : i ∈ univ) => D_nonneg (a := a) (o := o) r c i
  unfold PAV at ho
  linarith

/-- The case of equality in `step_le`: PAV does not change, and no voter approves both candidates. -/
theorem step_eq {r : ρ} {c : C} (ho : PAV a (Function.update o r c) ≤ PAV a o) (he : A w1 a o r c = Q w1 a o r) :
    PAV a (Function.update o r c) = PAV a o ∧ ∀ i, o r ∈ a i r → c ∉ a i r := by
  have h2 := score_update (a := a) (o := o) w1 r c
  have h3 := sum_nonneg fun i (_ : i ∈ univ) => D_nonneg (a := a) (o := o) r c i
  unfold PAV at ho ⊢
  refine ⟨by linarith, fun i h hc => ?_⟩
  have h4 := (sum_eq_zero_iff_of_nonneg fun i _ => D_nonneg (a := a) (o := o) r c i).1 (by linarith) i (mem_univ i)
  simp only [ap, if_pos h, if_pos hc, one_mul] at h4
  linarith [w1_lt (util_pos h)]

/-! ## Sums over rounds and over sets of rounds -/

omit [DecidableEq ρ] in
theorem sum_Q (w : ℕ → ℚ) : ∑ r, Q w a o r = ∑ i, (util a o i : ℚ) * w (util a o i - 1) := by
  unfold Q
  rw [sum_comm]
  exact sum_congr rfl fun i _ => by rw [← sum_mul, util_ap]

omit [DecidableEq ρ] in
theorem sum_A (w : ℕ → ℚ) (R : Finset ρ) (f : ρ → C) :
    ∑ r ∈ R, A w a o r (f r) = ∑ i, ((R.filter fun r => f r ∈ a i r).card : ℚ) * w (util a o i) := by
  unfold A
  rw [sum_comm]
  exact sum_congr rfl fun i _ => by rw [← sum_mul, sum_ap]

omit [Fintype ρ] in
/-- The number of the `k`-subsets of `T` that contain `r`. -/
theorem card_containing {T : Finset ρ} {r : ρ} (hr : r ∈ T) {k : ℕ} (hk : 1 ≤ k) :
    ((T.powersetCard k).filter fun R => r ∈ R).card = (T.card - 1).choose (k - 1) := by
  rw [← card_erase_of_mem hr, ← card_powersetCard]
  refine card_nbij' (fun R => R.erase r) (fun R => insert r R) ?_ ?_ ?_ ?_
  · intro R hR
    simp only [coe_filter, Set.mem_ofPred_eq, mem_powersetCard] at hR
    exact mem_coe.2 (mem_powersetCard.2 ⟨erase_subset_erase _ hR.1.1, by rw [card_erase_of_mem hR.2, hR.1.2]⟩)
  · intro R hR
    have hR := mem_powersetCard.1 (mem_coe.1 hR)
    have hn : r ∉ R := fun h => notMem_erase r T (hR.1 h)
    refine mem_coe.2 (mem_filter.2 ⟨mem_powersetCard.2 ⟨insert_subset hr (hR.1.trans (erase_subset _ _)), ?_⟩,
      mem_insert_self _ _⟩)
    rw [card_insert_of_notMem hn, hR.2]; omega
  · intro R hR
    exact insert_erase (mem_filter.1 (mem_coe.1 hR)).2
  · intro R hR
    exact erase_insert fun h => notMem_erase r T ((mem_powersetCard.1 (mem_coe.1 hR)).1 h)

omit [Fintype ρ] in
/-- The average over the `k`-subsets of `T`, without division. -/
theorem sum_subsets (T : Finset ρ) {k : ℕ} (hk : 1 ≤ k) (f : ρ → ℚ) :
    ∑ R ∈ T.powersetCard k, ∑ r ∈ R, f r = ((T.card - 1).choose (k - 1) : ℚ) * ∑ r ∈ T, f r := by
  have h1 : ∀ R ∈ T.powersetCard k, ∑ r ∈ R, f r = ∑ r ∈ T, if r ∈ R then f r else 0 := fun R hR => by
    rw [← sum_filter, filter_mem_eq_inter, inter_eq_right.2 (mem_powersetCard.1 hR).1]
  rw [sum_congr rfl h1, sum_comm, mul_sum]
  refine sum_congr rfl fun r hr => ?_
  rw [← sum_filter, sum_const, card_containing hr hk, nsmul_eq_mul]

omit [Fintype N] [Fintype ρ] [DecidableEq ρ] in
theorem sat_restrict (R : Finset ρ) (o' : {r // r ∈ R} → C) (f : ρ → C) (hf : ∀ r : {r // r ∈ R}, f r = o' r) (i : N) :
    sat a R o' i = (R.filter fun r => f r ∈ a i r).card := by
  unfold sat
  rw [card_filter, card_filter, ← sum_coe_sort R]
  exact sum_congr rfl fun r _ => by rw [hf]

/-! ## The theorem -/

/-- Every stable outcome provides Core. -/
theorem Stable.core (ho : Stable a o) : Core a o := by
  classical
  intro S hS T
  by_contra hcon
  set n := Fintype.card N with hn
  set k := T.card * S.card / n with hk
  set u := util a o with hu
  have hSpos : 0 < S.card := hS.card_pos
  have hnpos : 0 < n := hSpos.trans_le (card_le_univ S)
  have hnQ : (0 : ℚ) < n := by exact_mod_cast hnpos
  -- the violation: for each `R` a better choice `F R`
  have hF : ∀ R : Finset ρ, ∃ f : ρ → C, R ∈ T.powersetCard k → ∀ i ∈ S, u i + 1 ≤ (R.filter fun r => f r ∈ a i r).card := by
    intro R
    by_cases hR : R ∈ T.powersetCard k
    · by_contra hno
      apply hcon
      refine ⟨R, (mem_powersetCard.1 hR).1, (mem_powersetCard.1 hR).2, fun o' => ?_⟩
      by_contra hall
      push Not at hall
      refine hno ⟨fun r => if h : r ∈ R then o' ⟨r, h⟩ else o r, fun _ i hi => ?_⟩
      rw [← sat_restrict R o' _ (fun r => by simp) i]
      exact hall i hi
    · exact ⟨o, fun h => absurd h hR⟩
  choose F hF using hF
  have hkT : k ≤ T.card := by
    rw [hk]; apply Nat.div_le_of_le_mul; rw [mul_comm n]; exact Nat.mul_le_mul_left _ (card_le_univ S)
  have hk1 : 1 ≤ k := by
    by_contra h0
    have h0 : k = 0 := Nat.lt_one_iff.1 (not_le.1 h0)
    obtain ⟨i, hi⟩ := hS
    have := hF ∅ (by rw [h0]; simp) i hi
    simp at this
  -- the numbers of subsets
  set c := (T.card.choose k : ℚ) with hc
  set B := ((T.card - 1).choose (k - 1) : ℚ) with hB
  have hcB : (T.card : ℚ) * B = c * k := by
    have h := Nat.add_one_mul_choose_eq (T.card - 1) (k - 1)
    rw [Nat.sub_add_cancel (hk1.trans hkT), Nat.sub_add_cancel hk1] at h
    rw [hc, hB]; exact_mod_cast h
  have hBpos : 0 < B := by rw [hB]; exact_mod_cast Nat.choose_pos (Nat.sub_le_sub_right hkT 1)
  have hcpos : 0 < c := by rw [hc]; exact_mod_cast Nat.choose_pos hkT
  have hTpos : (0 : ℚ) < T.card := by exact_mod_cast (show 0 < T.card by omega)
  have hcard : ∀ x : ℚ, ∑ _R ∈ T.powersetCard k, x = c * x := fun x => by
    rw [sum_const, card_powersetCard, nsmul_eq_mul]
  -- `B n ≤ c s`
  have hBn : B * n ≤ c * S.card := by
    have h1 : (k : ℚ) * n ≤ T.card * S.card := by exact_mod_cast Nat.div_mul_le_self (T.card * S.card) n
    have h2 : (T.card : ℚ) * (B * n) ≤ T.card * (c * S.card) := by
      calc (T.card : ℚ) * (B * n) = c * (k * n) := by rw [← mul_assoc, hcB]; ring
        _ ≤ c * (T.card * S.card) := mul_le_mul_of_nonneg_left h1 hcpos.le
        _ = _ := by ring
    exact le_of_mul_le_mul_left h2 hTpos
  -- the sum over all rounds is at most `n`
  have w1u : ∀ i, (u i : ℚ) * w1 (u i - 1) = if 1 ≤ u i then 1 else 0 := by
    intro i
    split_ifs with h
    · obtain ⟨v, hv⟩ : ∃ v, u i = v + 1 := ⟨u i - 1, by omega⟩
      rw [hv, Nat.add_sub_cancel]; unfold w1; push_cast; field_simp
    · rw [show u i = 0 by omega]; simp
  have hq0 : ∀ w : ℕ → ℚ, (∀ v, 0 ≤ w v) → ∀ r, 0 ≤ Q w a o r := fun w hw r =>
    sum_nonneg fun i _ => mul_nonneg (ap_nonneg _ _ _) (hw _)
  have w1n : ∀ v, 0 ≤ w1 v := fun v => by unfold w1; positivity
  have w1p : ∀ v, 0 < w1 v := fun v => by unfold w1; positivity
  have hsumle : ∀ i ∈ (univ : Finset N), (if 1 ≤ u i then (1 : ℚ) else 0) ≤ 1 := fun i _ => by split_ifs <;> norm_num
  have hq1 : ∑ r, Q w1 a o r ≤ n := by
    rw [sum_Q, sum_congr rfl fun i _ => w1u i]
    exact (sum_le_sum hsumle).trans (by simp [hn])
  have hqT : ∑ r ∈ T, Q w1 a o r ≤ ∑ r, Q w1 a o r :=
    sum_le_sum_of_subset_of_nonneg (subset_univ T) fun r _ _ => hq0 w1 w1n r
  -- the inequalities for one `R`
  set σ : Finset ρ → N → ℚ := fun R i => ((R.filter fun r => F R r ∈ a i r).card : ℚ) with hσ
  have σ0 : ∀ R i, 0 ≤ σ R i * w1 (u i) := fun R i => mul_nonneg (by positivity) (w1n _)
  have σ1 : ∀ R ∈ T.powersetCard k, ∀ i ∈ S, 1 ≤ σ R i * w1 (u i) := by
    intro R hR i hi
    have h : (u i : ℚ) + 1 ≤ σ R i := by simp only [hσ]; exact_mod_cast hF R hR i hi
    have h' : (0 : ℚ) < u i + 1 := by positivity
    unfold w1
    rw [mul_one_div, le_div_iff₀ h', one_mul]; exact h
  have b1 : ∀ R ∈ T.powersetCard k, (S.card : ℚ) ≤ ∑ i ∈ S, σ R i * w1 (u i) := by
    intro R hR
    have := sum_le_sum (σ1 R hR)
    simpa using this
  have b2 : ∀ R, ∑ i ∈ S, σ R i * w1 (u i) ≤ ∑ i, σ R i * w1 (u i) := fun R =>
    sum_le_sum_of_subset_of_nonneg (subset_univ S) fun i _ _ => σ0 R i
  have b3 : ∀ R, ∑ i, σ R i * w1 (u i) = ∑ r ∈ R, A w1 a o r (F R r) := fun R => (sum_A w1 R (F R)).symm
  have b4 : ∀ R, ∑ r ∈ R, A w1 a o r (F R r) ≤ ∑ r ∈ R, Q w1 a o r := fun R => sum_le_sum fun r _ => step_le (ho r _).1
  have b5 : ∀ R ∈ T.powersetCard k, (S.card : ℚ) ≤ ∑ r ∈ R, Q w1 a o r := fun R hR =>
    (b1 R hR).trans ((b2 R).trans ((b3 R).le.trans (b4 R)))
  -- the sum over all `R`
  have d1 := sum_le_sum b5
  rw [hcard] at d1
  have d2 := sum_subsets T hk1 (Q w1 a o)
  have d3 := mul_le_mul_of_nonneg_left hqT hBpos.le
  have d4 := mul_le_mul_of_nonneg_left hq1 hBpos.le
  -- equality holds throughout
  have eBn : B * n = c * S.card := by linarith
  have eall : ∑ r, Q w1 a o r = n := mul_left_cancel₀ hBpos.ne' (by linarith)
  have eT : ∑ r ∈ T, Q w1 a o r = ∑ r, Q w1 a o r := mul_left_cancel₀ hBpos.ne' (by linarith)
  have eR : ∀ R ∈ T.powersetCard k, (S.card : ℚ) = ∑ r ∈ R, Q w1 a o r :=
    (sum_eq_sum_iff_of_le b5).1 (by rw [hcard]; linarith)
  have u1 : ∀ i, 1 ≤ u i := by
    rw [sum_Q, sum_congr rfl fun i _ => w1u i] at eall
    have h := (sum_eq_sum_iff_of_le hsumle).1 (by rw [eall]; simp [hn])
    intro i
    have := h i (mem_univ i)
    by_contra h0
    rw [if_neg h0] at this; norm_num at this
  have out : ∀ r ∉ T, ∀ i, ap a i r (o r) = 0 := by
    intro r hr i
    have h1 := sum_sdiff (f := Q w1 a o) (subset_univ T)
    have h2 : ∑ r ∈ univ \ T, Q w1 a o r = 0 := by linarith
    have h3 := (sum_eq_zero_iff_of_nonneg fun r _ => hq0 w1 w1n r).1 h2 r (mem_sdiff.2 ⟨mem_univ r, hr⟩)
    have h4 := (sum_eq_zero_iff_of_nonneg fun i _ => mul_nonneg (ap_nonneg i r (o r)) (w1n _)).1 h3 i (mem_univ i)
    exact (mul_eq_zero.1 h4).resolve_right (w1p _).ne'
  -- a voter `j` with the least satisfaction approves the chosen candidate in a round `r` of `T`
  have : Nonempty N := ⟨hS.choose⟩
  obtain ⟨j, hj⟩ := Finite.exists_min u
  obtain ⟨r, hr⟩ := card_pos.1 (u1 j)
  have hr : o r ∈ a j r := (mem_filter.1 hr).2
  have hrT : r ∈ T := by
    by_contra h
    have := out r h j
    rw [ap, if_pos hr] at this; norm_num at this
  -- a set `R` that contains `r`
  obtain ⟨R, hrR, hRT, hRk⟩ := exists_subsuperset_card_eq (singleton_subset_iff.2 hrT) (by rw [card_singleton]; exact hk1) hkT
  have hR : R ∈ T.powersetCard k := mem_powersetCard.2 ⟨hRT, hRk⟩
  have hrR : r ∈ R := singleton_subset_iff.1 hrR
  have e0 := eR R hR
  have hb1 := b1 R hR; have hb2 := b2 R; have hb3 := b3 R; have hb4 := b4 R
  have c1 : A w1 a o r (F R r) = Q w1 a o r :=
    (sum_eq_sum_iff_of_le fun r _ => step_le (ho r _).1).1 (by linarith) r hrR
  -- the change in round `r` keeps PAV and lowers the least satisfaction
  obtain ⟨p1, p2⟩ := step_eq (ho r _).1 c1
  have h1 := (ho r (F R r)).2 p1
  have h2 := util_update (a := a) (o := o) r (F R r) j
  rw [if_pos hr, if_neg (p2 j hr)] at h2
  have h3 : least a (Function.update o r (F R r)) ≤ util a (Function.update o r (F R r)) j := ciInf_le' _ j
  have h4 : util a o j ≤ least a o := le_ciInf hj
  omega

/-- Among the outcomes with the largest PAV score, each one with the smallest least satisfaction is stable. -/
theorem stable_of_PAV_max (h1 : ∀ o', PAV a o' ≤ PAV a o)
    (h2 : ∀ o', (∀ o'', PAV a o'' ≤ PAV a o') → least a o ≤ least a o') : Stable a o :=
  fun _ _ => ⟨h1 _, fun he => h2 _ fun o'' => (h1 o'').trans he.ge⟩

/-- Among the outcomes with the largest PAV score there is a stable one: one with the smallest least satisfaction. -/
theorem exists_stable [Finite C] [Nonempty C] (a : N → ρ → Finset C) : ∃ o, (∀ o', PAV a o' ≤ PAV a o) ∧ Stable a o := by
  obtain ⟨o, h⟩ := Finite.exists_max fun o : ρ → C => toLex (PAV a o, OrderDual.toDual (least a o))
  have h' : ∀ o', PAV a o' ≤ PAV a o ∧ (PAV a o' = PAV a o → least a o ≤ least a o') := fun o' => by
    rcases Prod.Lex.toLex_le_toLex.1 (h o') with h1 | h1
    · exact ⟨h1.le, fun h2 => absurd h2 h1.ne⟩
    · exact ⟨h1.1.le, fun _ => h1.2⟩
  exact ⟨o, fun o' => (h' o').1, fun r c => h' _⟩

/-- Among the outcomes with the largest PAV score there is one that provides Core. -/
theorem exists_PAV_max_core [Finite C] [Nonempty C] (a : N → ρ → Finset C) :
    ∃ o, (∀ o', PAV a o' ≤ PAV a o) ∧ Core a o :=
  (exists_stable a).imp fun _ h => ⟨h.1, h.2.core⟩

/-- Every temporal election has an outcome that provides Core. -/
theorem exists_core [Finite C] [Nonempty C] (a : N → ρ → Finset C) : ∃ o, Core a o :=
  (exists_PAV_max_core a).imp fun _ h => h.2

omit [DecidableEq ρ] in
theorem Core.wCore (h : Core a o) : WCore a o := fun S hS => h S hS univ

/-- Every temporal election has an outcome that provides wCore. -/
theorem exists_wCore [Finite C] [Nonempty C] (a : N → ρ → Finset C) : ∃ o, WCore a o :=
  (exists_core a).imp fun _ h => h.wCore

end TemporalCore

#print axioms TemporalCore.Stable.core
#print axioms TemporalCore.stable_of_PAV_max
#print axioms TemporalCore.exists_PAV_max_core
#print axioms TemporalCore.exists_core
#print axioms TemporalCore.exists_wCore
