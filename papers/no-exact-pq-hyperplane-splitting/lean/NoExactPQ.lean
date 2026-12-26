import Mathlib

/-!
# No exact (p,q)-theorem for bisecting point sets with hyperplanes

`no_exact_pq`: for `d ≥ 2` and `p ≥ q ≥ d + 1`, Theorem 1.3 of L. Portal and N. Rubin, *Helly-Type Theorems for Splitting Point Sets*,
arXiv:2609.02180, does not hold with `β = α` at `α = 1/2`, even for pairwise disjoint sets whose union is in general position.
-/

namespace NoExactPQ

open Finset

/-! ## The statement -/

/-- The hyperplane `{x | ∑ i, a i * x i = c}` `α`-splits the finite set `P`: each of the two closed half-spaces contains at least
`α |P|` points of `P`. -/
def Splits {d : ℕ} (α : ℝ) (a : Fin d → ℝ) (c : ℝ) (P : Finset (Fin d → ℝ)) : Prop :=
  α * P.card ≤ (P.filter fun x => ∑ i, a i * x i ≤ c).card ∧ α * P.card ≤ (P.filter fun x => c ≤ ∑ i, a i * x i).card

/-- Among any `p` members of the family some `q` are `α`-split by one hyperplane. -/
def PQProperty {d n : ℕ} (p q : ℕ) (α : ℝ) (P : Fin n → Finset (Fin d → ℝ)) : Prop :=
  ∀ S : Finset (Fin n), S.card = p → ∃ T ⊆ S, T.card = q ∧ ∃ (a : Fin d → ℝ) (c : ℝ), a ≠ 0 ∧ ∀ i ∈ T, Splits α a c (P i)

/-- There are at most `C` hyperplanes such that each member of the family is `β`-split by one of them. -/
def SplitBy {d n : ℕ} (C : ℕ) (β : ℝ) (P : Fin n → Finset (Fin d → ℝ)) : Prop :=
  ∃ H : Finset ((Fin d → ℝ) × ℝ), H.card ≤ C ∧ (∀ h ∈ H, h.1 ≠ 0) ∧ ∀ i, ∃ h ∈ H, Splits β h.1 h.2 (P i)

/-- No hyperplane contains more than `d` points of the union of the sets. -/
def GeneralPosition {d n : ℕ} (P : Fin n → Finset (Fin d → ℝ)) : Prop :=
  ∀ (a : Fin d → ℝ) (c : ℝ), a ≠ 0 → {x | (∃ i, x ∈ P i) ∧ ∑ m, a m * x m = c}.encard ≤ d

/-- `f` is a smooth probability density with compact support. -/
structure IsSmoothDensity {d : ℕ} (f : (Fin d → ℝ) → ℝ) : Prop where
  smooth : ContDiff ℝ (⊤ : ℕ∞) f
  compact : HasCompactSupport f
  nonneg : ∀ x, 0 ≤ f x
  integral : ∫ x, f x = 1

/-- The measure with the density `f`. -/
noncomputable def dens {d : ℕ} (f : (Fin d → ℝ) → ℝ) : MeasureTheory.Measure (Fin d → ℝ) :=
  MeasureTheory.volume.withDensity fun x => ENNReal.ofReal (f x)

/-- The hyperplane `{x | ∑ i, a i * x i = c}` `α`-splits the measure `μ`: each of the two closed half-spaces has measure at least `α`. -/
def MSplits {d : ℕ} (α : ℝ) (a : Fin d → ℝ) (c : ℝ) (μ : MeasureTheory.Measure (Fin d → ℝ)) : Prop :=
  ENNReal.ofReal α ≤ μ {x | ∑ i, a i * x i ≤ c} ∧ ENNReal.ofReal α ≤ μ {x | c ≤ ∑ i, a i * x i}

/-- Among any `p` measures of the family some `q` are `α`-split by one hyperplane. -/
def MPQProperty {d n : ℕ} (p q : ℕ) (α : ℝ) (μ : Fin n → MeasureTheory.Measure (Fin d → ℝ)) : Prop :=
  ∀ S : Finset (Fin n), S.card = p → ∃ T ⊆ S, T.card = q ∧ ∃ (a : Fin d → ℝ) (c : ℝ), a ≠ 0 ∧ ∀ i ∈ T, MSplits α a c (μ i)

/-- There are at most `C` hyperplanes such that each measure of the family is `β`-split by one of them. -/
def MSplitBy {d n : ℕ} (C : ℕ) (β : ℝ) (μ : Fin n → MeasureTheory.Measure (Fin d → ℝ)) : Prop :=
  ∃ H : Finset ((Fin d → ℝ) × ℝ), H.card ≤ C ∧ (∀ h ∈ H, h.1 ≠ 0) ∧ ∀ i, ∃ h ∈ H, MSplits β h.1 h.2 (μ i)

/-! ## Points on the hyperplanes -/

section Position
variable {d : ℕ}

/-- The parametrization of the homogenized hyperplane with label `j`. -/
def lft (hd : 2 ≤ d) (j : ℝ) : (Fin d → ℝ) →ₗ[ℝ] (Fin (d + 1) → ℝ) where
  toFun y i := if h : i.1 < d then y ⟨i.1, h⟩ else j * y ⟨1, by omega⟩ + j ^ 2 * y ⟨0, by omega⟩
  map_add' y z := by
    funext i
    simp only [Pi.add_apply]
    split_ifs
    · rfl
    · ring
  map_smul' r y := by
    funext i
    simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]
    split_ifs
    · rfl
    · ring

/-- The point `(1, t, …, t ^ (d - 1), j t + j ^ 2)`. -/
def cv (hd : 2 ≤ d) (j t : ℝ) : Fin (d + 1) → ℝ := lft hd j fun i => t ^ i.1

theorem cv_lt (hd : 2 ≤ d) (j t : ℝ) (i : ℕ) (h : i < d) : cv hd j t ⟨i, by omega⟩ = t ^ i := dif_pos h

theorem cv_last (hd : 2 ≤ d) (j t : ℝ) : cv hd j t (Fin.last d) = j * t + j ^ 2 := by
  refine (dif_neg (lt_irrefl d)).trans ?_
  simp

theorem lft_inj (hd : 2 ≤ d) (j : ℝ) : Function.Injective (lft hd j) := by
  intro y z h
  funext i
  have := congrFun h ⟨i.1, by omega⟩
  simpa [lft, i.2] using this

theorem finrank_lft (hd : 2 ≤ d) (j : ℝ) : Module.finrank ℝ (LinearMap.range (lft hd j)) = d := by
  rw [LinearMap.finrank_range_of_inj (lft_inj hd j), Module.finrank_fin_fun]

theorem finite_bad (hd : 2 ≤ d) (j : ℝ) (U : Submodule ℝ (Fin (d + 1) → ℝ)) (hU : ¬ LinearMap.range (lft hd j) ≤ U) :
    {t | cv hd j t ∈ U}.Finite := by
  obtain ⟨z, ⟨y, rfl⟩, hz⟩ := SetLike.not_le_iff_exists.1 hU
  obtain ⟨g, hg, hgU⟩ := Submodule.exists_le_ker_of_notMem hz
  let G : (Fin d → ℝ) →ₗ[ℝ] ℝ := g ∘ₗ lft hd j
  let c : Fin d → ℝ := fun i => G fun j => if i = j then 1 else 0
  have hG : ∀ y, G y = ∑ i, y i * c i := fun y => LinearMap.pi_apply_eq_sum_univ G y
  let p : Polynomial ℝ := ∑ i : Fin d, Polynomial.C (c i) * Polynomial.X ^ i.1
  have hc : ∀ i : Fin d, p.coeff i.1 = c i := by
    intro i
    simp only [p, Polynomial.finsetSum_coeff, Polynomial.coeff_C_mul, Polynomial.coeff_X_pow]
    rw [sum_eq_single i]
    · simp
    · intro b _ hb
      rw [if_neg fun h => hb (Fin.ext h.symm), mul_zero]
    · exact fun h => absurd (mem_univ i) h
  have hp : p ≠ 0 := by
    intro h
    refine hg ((hG y).trans (sum_eq_zero fun i _ => ?_))
    rw [← hc i, h, Polynomial.coeff_zero, mul_zero]
  refine (Polynomial.finite_setOfPred_isRoot hp).subset fun t ht => ?_
  have h1 : G (fun i => t ^ i.1) = 0 := hgU ht
  rw [hG] at h1
  change p.eval t = 0
  rw [← h1]
  simp only [p, Polynomial.eval_finsetSum, Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_pow, Polynomial.eval_X]
  exact sum_congr rfl fun i _ => mul_comm _ _

theorem infinite_ray {s M : ℝ} (hs : s = 1 ∨ s = -1) : {t : ℝ | M < s * t}.Infinite := by
  rcases hs with rfl | rfl
  · have : {t : ℝ | M < 1 * t} = Set.Ioi M := by ext t; simp
    rw [this]
    exact Set.Ioi_infinite _
  · have : {t : ℝ | M < -1 * t} = Set.Iio (-M) := by ext t; simp [lt_neg]
    rw [this]
    exact Set.Iio_infinite _

variable {I : Type*} [DecidableEq I]

/-- General position: only `d + 1` points with the same label can be dependent. -/
theorem exists_position (hd : 2 ≤ d) (lab : I → ℕ) (s : I → ℝ) (hs : ∀ p, s p = 1 ∨ s p = -1) (M : ℝ)
    (hM : ∀ p q, (lab p : ℝ) + lab q ≤ M) (F : Finset I) : ∃ t : I → ℝ, (∀ p ∈ F, M < s p * t p) ∧
      ∀ T ⊆ F, T.card ≤ d + 1 → (T.card = d + 1 → ¬ ∃ j, ∀ p ∈ T, lab p = j) →
        LinearIndepOn ℝ (fun p => cv hd (lab p) (t p)) (T : Set I) := by
  induction F using Finset.induction_on with
  | empty =>
    refine ⟨0, by simp, fun T hT _ _ => ?_⟩
    rw [subset_empty.1 hT, coe_empty]
    exact linearIndepOn_empty _ _
  | insert a F ha ih =>
    obtain ⟨t, h1, h2⟩ := ih
    let v : I → Fin (d + 1) → ℝ := fun p => cv hd (lab p) (t p)
    let U : Finset I → Submodule ℝ (Fin (d + 1) → ℝ) := fun T => Submodule.span ℝ (v '' (T : Set I))
    let W := LinearMap.range (lft hd (lab a : ℝ))
    have hfin : (⋃ T ∈ (F.powerset : Set (Finset I)), {τ | ¬ W ≤ U T ∧ cv hd (lab a) τ ∈ U T}).Finite := by
      refine Set.Finite.biUnion (finite_toSet _) fun T _ => ?_
      by_cases hT : W ≤ U T
      · simp [hT]
      · exact (finite_bad hd _ _ hT).subset fun τ h => h.2
    obtain ⟨τ, hτ1, hτ2⟩ := ((infinite_ray (M := M) (hs a)).sdiff hfin).nonempty
    have hτ : ∀ T ⊆ F, cv hd (lab a) τ ∈ U T → W ≤ U T := by
      intro T hT h
      by_contra h'
      exact hτ2 (Set.mem_biUnion (mem_coe.2 (mem_powerset.2 hT)) ⟨h', h⟩)
    have hne : ∀ p ∈ F, p ≠ a := fun p hp h => ha (h ▸ hp)
    refine ⟨Function.update t a τ, fun p hp => ?_, fun T hT hc hl => ?_⟩
    · rcases mem_insert.1 hp with rfl | hp
      · rw [Function.update_self]; exact hτ1
      · rw [Function.update_of_ne (hne p hp)]; exact h1 p hp
    · have hcong : ∀ T' ⊆ F, Set.EqOn v (fun p => cv hd (lab p) (Function.update t a τ p)) (T' : Set I) := by
        intro T' hT' p hp
        simp only [v]
        rw [Function.update_of_ne (hne p (hT' (mem_coe.1 hp)))]
      by_cases haT : a ∈ T
      · have hT' : T.erase a ⊆ F := fun p hp => (mem_insert.1 (hT (mem_of_mem_erase hp))).resolve_left (ne_of_mem_erase hp)
        have hcard := card_erase_add_one haT
        rw [← insert_erase haT, coe_insert, linearIndepOn_insert (by simp)]
        refine ⟨(h2 _ hT' (by omega) fun h => by omega).congr (hcong _ hT'), ?_⟩
        rw [← (hcong _ hT').image_eq]
        simp only [Function.update_self]
        intro hmem
        have hle := hτ _ hT' hmem
        have hr : Module.finrank ℝ (U (T.erase a)) ≤ (T.erase a).card := by
          have := finrank_span_finset_le_card (R := ℝ) ((T.erase a).image v)
          rw [coe_image] at this
          exact this.trans card_image_le
        have hd' : d ≤ (T.erase a).card := by
          have := Submodule.finrank_mono hle
          rw [finrank_lft] at this
          exact this.trans hr
        have heq : W = U (T.erase a) := Submodule.eq_of_le_of_finrank_le hle (by rw [finrank_lft]; omega)
        refine hl (by omega) ⟨lab a, fun p hp => ?_⟩
        by_cases hpa : p = a
        · rw [hpa]
        have hp' := mem_erase.2 ⟨hpa, hp⟩
        have hpW : v p ∈ W := heq ▸ Submodule.subset_span (Set.mem_image_of_mem v (mem_coe.2 hp'))
        obtain ⟨y, hy⟩ := hpW
        have e0 := (congrFun hy ⟨0, by omega⟩).trans (cv_lt hd _ _ 0 (by omega))
        have e1 := (congrFun hy ⟨1, by omega⟩).trans (cv_lt hd _ _ 1 (by omega))
        have el := (congrFun hy (Fin.last d)).trans (cv_last hd _ _)
        have f0 : lft hd (lab a) y ⟨0, by omega⟩ = y ⟨0, by omega⟩ := dif_pos (show 0 < d by omega)
        have f1 : lft hd (lab a) y ⟨1, by omega⟩ = y ⟨1, by omega⟩ := dif_pos (show 1 < d by omega)
        have fl : lft hd (lab a) y (Fin.last d) = lab a * y ⟨1, by omega⟩ + (lab a : ℝ) ^ 2 * y ⟨0, by omega⟩ := dif_neg (lt_irrefl d)
        rw [f0] at e0
        rw [f1] at e1
        rw [fl, e0, e1] at el
        have hz : ((lab p : ℝ) - lab a) * (t p + lab p + lab a) = 0 := by linear_combination -el
        have hbig := h1 p (hT' hp')
        have hMp := hM p a
        have n1 : (0 : ℝ) ≤ lab p := Nat.cast_nonneg _
        have n2 : (0 : ℝ) ≤ lab a := Nat.cast_nonneg _
        rcases mul_eq_zero.1 hz with h | h
        · exact_mod_cast sub_eq_zero.1 h
        · exfalso
          rcases hs p with h' | h' <;> rw [h'] at hbig <;> linarith
      · have hT' : T ⊆ F := fun p hp => (mem_insert.1 (hT hp)).resolve_left fun h => haT (h ▸ hp)
        exact (h2 T hT' hc hl).congr (hcong T hT')

/-- The points on a hyperplane are at most `d`, or they have the same label. -/
theorem on_hyperplane [Fintype I] (hd : 2 ≤ d) {lab : I → ℕ} {t : I → ℝ}
    (h : ∀ T ⊆ (univ : Finset I), T.card ≤ d + 1 → (T.card = d + 1 → ¬ ∃ j, ∀ p ∈ T, lab p = j) →
        LinearIndepOn ℝ (fun p => cv hd (lab p) (t p)) (T : Set I))
    {φ : (Fin (d + 1) → ℝ) →ₗ[ℝ] ℝ} (hφ : φ ≠ 0) (S : Finset I) (hS : ∀ p ∈ S, φ (cv hd (lab p) (t p)) = 0) :
    S.card ≤ d ∨ ∀ p ∈ S, ∀ q ∈ S, lab p = lab q := by
  by_contra hcon
  push Not at hcon
  obtain ⟨h1, p, hp, q, hq, hpq⟩ := hcon
  obtain ⟨T, hT1, hT2, hT3⟩ := exists_subsuperset_card_eq (s := {p, q}) (t := S) (n := d + 1)
    (insert_subset hp (singleton_subset_iff.2 hq)) (card_le_two.trans (by omega)) h1
  have hli := h T (subset_univ _) hT3.le fun _ ⟨j, hj⟩ =>
    hpq ((hj p (hT1 (by simp))).trans (hj q (hT1 (by simp))).symm)
  have : Nonempty (T : Set I) := ⟨⟨p, hT1 (by simp)⟩⟩
  have hspan := LinearIndependent.span_eq_top_of_card_eq_finrank hli (by simp [hT3])
  exact hφ (LinearMap.ext_on_range hspan fun x => hS x.1 (hT2 x.2))

end Position

/-! ## Alternating signs -/

section Signs
variable {γ : Type*} [LinearOrder γ]

theorem alt_sum (S : Finset γ) : ∑ j ∈ S, (-1 : ℤ) ^ (S.filter (· < j)).card = if Odd S.card then 1 else 0 := by
  induction S using Finset.induction_on_max with
  | empty => simp
  | insert a S hlt ih =>
    have ha : a ∉ S := fun h => lt_irrefl _ (hlt a h)
    have e1 : (insert a S).filter (· < a) = S := by
      ext x
      simp only [mem_filter, mem_insert]
      exact ⟨fun h => h.1.resolve_left h.2.ne, fun h => ⟨Or.inr h, hlt x h⟩⟩
    have e2 : ∀ j ∈ S, (insert a S).filter (· < j) = S.filter (· < j) := by
      intro j hj
      rw [filter_insert, if_neg (lt_asymm (hlt j hj))]
    rw [sum_insert ha, e1, sum_congr rfl fun j hj => by rw [e2 j hj], ih, card_insert_of_notMem ha]
    rcases Nat.even_or_odd S.card with h | h
    · simp [h.neg_one_pow, h.add_one, Nat.not_odd_iff_even.2 h]
    · simp [h.neg_one_pow, h, Nat.not_odd_iff_even.2 h.add_one]

/-- The signs relative to the hyperplane with label `b`. -/
theorem alt_split (S : Finset γ) (hS : Odd S.card) {b : γ} (hb : b ∈ S) :
    ∑ j ∈ S, (if j < b then -(-1 : ℤ) ^ (S.filter (· < j)).card else if j = b then 0 else (-1) ^ (S.filter (· < j)).card) = 0 := by
  have h1 := alt_sum S
  have h2 := alt_sum (S.filter (· < b))
  rw [if_pos hS] at h1
  have e : ∑ j ∈ S.filter (· < b), (-1 : ℤ) ^ ((S.filter (· < b)).filter (· < j)).card =
      ∑ j ∈ S, if j < b then (-1 : ℤ) ^ (S.filter (· < j)).card else 0 := by
    rw [sum_filter]
    refine sum_congr rfl fun j _ => ?_
    split_ifs with hj
    · congr 2
      ext x
      simp only [mem_filter]
      exact ⟨fun h => ⟨h.1.1, h.2⟩, fun h => ⟨⟨h.1, h.2.trans hj⟩, h.2⟩⟩
    · rfl
  rw [e] at h2
  have h3 : ∑ j ∈ S, (if j = b then (-1 : ℤ) ^ (S.filter (· < j)).card else 0) = (-1) ^ (S.filter (· < b)).card := by
    rw [sum_ite_eq' S b, if_pos hb]
  have h4 : ∑ j ∈ S, (if j < b then -(-1 : ℤ) ^ (S.filter (· < j)).card else if j = b then 0 else (-1) ^ (S.filter (· < j)).card) =
      ∑ j ∈ S, (-1 : ℤ) ^ (S.filter (· < j)).card - 2 * ∑ j ∈ S, (if j < b then (-1 : ℤ) ^ (S.filter (· < j)).card else 0) -
        ∑ j ∈ S, (if j = b then (-1 : ℤ) ^ (S.filter (· < j)).card else 0) := by
    rw [mul_sum, ← sum_sub_distrib, ← sum_sub_distrib]
    refine sum_congr rfl fun j _ => ?_
    by_cases h : j < b
    · simp only [h, h.ne, if_true, if_false]; ring
    · by_cases h' : j = b <;> simp [h, h']
  rw [h4, h1, h2, h3]
  rcases Nat.even_or_odd (S.filter (· < b)).card with h | h
  · simp [h.neg_one_pow, Nat.not_odd_iff_even.2 h]
  · simp [h.neg_one_pow, h]

theorem half_count (S : Finset γ) (hS : Odd S.card) {b : γ} (hb : b ∈ S) (g : γ → ℝ) (hg : ∀ j ∈ S,
      (j < b → 0 < -(-1 : ℝ) ^ (S.filter (· < j)).card * g j) ∧ (j = b → g j = 0) ∧ (b < j → 0 < (-1 : ℝ) ^ (S.filter (· < j)).card * g j)) :
    (1 / 2 : ℝ) * S.card ≤ (S.filter fun j => g j ≤ 0).card ∧ (1 / 2 : ℝ) * S.card ≤ (S.filter fun j => 0 ≤ g j).card := by
  have h0 := alt_split S hS hb
  have h1 : ∑ j ∈ S, (if j = b then (1 : ℤ) else 0) = 1 := by rw [sum_ite_eq' S b, if_pos hb]
  have key : ∀ j ∈ S, ∀ σ : ℤ, σ = (if j < b then -(-1 : ℤ) ^ (S.filter (· < j)).card else if j = b then 0 else (-1) ^ (S.filter (· < j)).card) →
      2 * (if 0 ≤ g j then (1 : ℤ) else 0) = 1 + σ + (if j = b then 1 else 0) ∧
      2 * (if g j ≤ 0 then (1 : ℤ) else 0) = 1 - σ + (if j = b then 1 else 0) := by
    intro j hj σ hσ
    obtain ⟨g1, g2, g3⟩ := hg j hj
    rcases lt_trichotomy j b with h | h | h
    · have g1 := g1 h
      rw [if_pos h] at hσ
      rw [if_neg h.ne]
      rcases Nat.even_or_odd (S.filter (· < j)).card with h' | h' <;> rw [h'.neg_one_pow] at hσ g1
      · have : g j < 0 := by linarith
        rw [if_neg (not_le.2 this), if_pos this.le, hσ]; norm_num
      · have : 0 < g j := by linarith
        rw [if_pos this.le, if_neg (not_le.2 this), hσ]; norm_num
    · have g2 := g2 h
      rw [if_neg (by rw [h]; exact lt_irrefl _), if_pos h] at hσ
      rw [if_pos h, if_pos g2.ge, if_pos g2.le, hσ]; norm_num
    · have g3 := g3 h
      rw [if_neg (lt_asymm h), if_neg h.ne'] at hσ
      rw [if_neg h.ne']
      rcases Nat.even_or_odd (S.filter (· < j)).card with h' | h' <;> rw [h'.neg_one_pow] at hσ g3
      · have : 0 < g j := by linarith
        rw [if_pos this.le, if_neg (not_le.2 this), hσ]; norm_num
      · have : g j < 0 := by linarith
        rw [if_neg (not_le.2 this), if_pos this.le, hσ]; norm_num
  have s1 := sum_congr rfl fun j hj => (key j hj _ rfl).1
  have s2 := sum_congr rfl fun j hj => (key j hj _ rfl).2
  rw [← mul_sum, sum_add_distrib, sum_add_distrib, h0, h1, sum_boole] at s1
  rw [← mul_sum, sum_add_distrib, sum_sub_distrib, h0, h1, sum_boole] at s2
  simp only [sum_const, nsmul_eq_mul, mul_one] at s1 s2
  have r1 : (2 : ℝ) * (S.filter fun j => 0 ≤ g j).card = S.card + 0 + 1 := by exact_mod_cast s1
  have r2 : (2 : ℝ) * (S.filter fun j => g j ≤ 0).card = S.card - 0 + 1 := by exact_mod_cast s2
  constructor <;> linarith

end Signs

/-! ## Labels -/

/-- There are sets of indices, among them all sets with `k` elements and none with more, such that each index lies in an odd number
of them. -/
theorem exists_labels {n k : ℕ} (hk : 2 ≤ k) : ∃ L : Finset (Finset (Fin n)), (∀ A : Finset (Fin n), A.card = k → A ∈ L) ∧
    (∀ A ∈ L, A.card ≤ k) ∧ ∀ i, Odd (L.filter (i ∈ ·)).card := by
  let B : Finset (Finset (Fin n)) := powersetCard k univ
  let E : Finset (Fin n) := univ.filter fun i => Even (B.filter (i ∈ ·)).card
  have hB : ∀ A, A ∈ B ↔ A.card = k := fun A => by simp [B, mem_powersetCard]
  refine ⟨B ∪ E.image singleton, fun A hA => mem_union_left _ ((hB A).2 hA), fun A hA => ?_, fun i => ?_⟩
  · rcases mem_union.1 hA with h | h
    · exact ((hB A).1 h).le
    · obtain ⟨i, -, rfl⟩ := mem_image.1 h
      rw [card_singleton]; omega
  · have hd : Disjoint (B.filter (i ∈ ·)) ((E.image singleton).filter (i ∈ ·)) := by
      refine disjoint_left.2 fun A h1 h2 => ?_
      obtain ⟨i', -, rfl⟩ := mem_image.1 (mem_filter.1 h2).1
      have := (hB _).1 (mem_filter.1 h1).1
      rw [card_singleton] at this
      omega
    rw [filter_union, card_union_of_disjoint hd]
    have he : (E.image singleton).filter (i ∈ ·) = if i ∈ E then ({{i}} : Finset (Finset (Fin n))) else ∅ := by
      ext A
      split_ifs with h
      · simp only [mem_filter, mem_image, mem_singleton]
        constructor
        · rintro ⟨⟨i', -, rfl⟩, h2⟩
          rw [mem_singleton.1 h2]
        · rintro rfl
          exact ⟨⟨i, h, rfl⟩, mem_singleton_self i⟩
      · simp only [mem_filter, mem_image, notMem_empty, iff_false]
        rintro ⟨⟨i', h1, rfl⟩, h2⟩
        exact h (mem_singleton.1 h2 ▸ h1)
    rw [he]
    split_ifs with h
    · exact (mem_filter.1 h).2.add_one
    · rw [card_empty, add_zero]
      exact Nat.not_even_iff_odd.1 fun h' => h (mem_filter.2 ⟨mem_univ _, h'⟩)

/-! ## The basic construction -/

section Base
variable {d k n : ℕ}

/-- The points of Theorem 1. The hyperplane with label `j` is `x_d = (j + 1) x_1 + (j + 1) ^ 2`; the index `i` has a point on it if
`i ∈ A j`. -/
theorem exists_base (hd : 2 ≤ d) (hk : d + 1 ≤ k) : ∃ (N : ℕ) (A : Fin N → Finset (Fin n)) (T : Fin N → Fin n → ℝ),
    (∀ B : Finset (Fin n), B.card = k → ∃ j, A j = B) ∧ (∀ i, Odd (univ.filter fun j => i ∈ A j).card) ∧
    (∀ i j, i ∈ A j → 3 * (N : ℝ) + 1 < (-1) ^ ((univ.filter fun j => i ∈ A j).filter (· < j)).card * T j i) ∧
    (∀ φ : (Fin (d + 1) → ℝ) →ₗ[ℝ] ℝ, φ ≠ 0 → ∀ G : Finset (Fin N × Fin n),
      (∀ p ∈ G, p.2 ∈ A p.1 ∧ φ (cv hd ((p.1.1 + 1 : ℕ) : ℝ) (T p.1 p.2)) = 0) → G.card ≤ k) ∧
    ∀ p q : Fin N × Fin n, p.2 ∈ A p.1 → q.2 ∈ A q.1 →
      cv hd ((p.1.1 + 1 : ℕ) : ℝ) (T p.1 p.2) = cv hd ((q.1.1 + 1 : ℕ) : ℝ) (T q.1 q.2) → p = q := by
  classical
  obtain ⟨L, hL1, hL2, hL3⟩ := exists_labels (n := n) (k := k) (by omega)
  let e := L.equivFin
  let A : Fin L.card → Finset (Fin n) := fun j => (e.symm j).1
  have hA : ∀ j, A j ∈ L := fun j => (e.symm j).2
  have hAi : Function.Injective A := fun j j' h => e.symm.injective (Subtype.ext h)
  have hAs : ∀ B ∈ L, ∃ j, A j = B := fun B hB => ⟨e ⟨B, hB⟩, by simp [A]⟩
  let I := {p : Fin L.card × Fin n // p.2 ∈ A p.1}
  let ε : Fin L.card → Fin n → ℝ := fun j i => (-1) ^ ((univ.filter fun j => i ∈ A j).filter (· < j)).card
  obtain ⟨t, ht1, ht2⟩ := exists_position (I := I) hd (fun p => p.1.1.1 + 1) (fun p => ε p.1.1 p.1.2) (fun p => neg_one_pow_eq_or ℝ _)
    (3 * L.card + 1) (fun p q => by
      have h1 : ((p.1.1.1 + 1 : ℕ) : ℝ) ≤ L.card := by exact_mod_cast p.1.1.2
      have h2 : ((q.1.1.1 + 1 : ℕ) : ℝ) ≤ L.card := by exact_mod_cast q.1.1.2
      have h3 : (0 : ℝ) ≤ L.card := Nat.cast_nonneg _
      linarith) univ
  let T : Fin L.card → Fin n → ℝ := fun j i => if h : i ∈ A j then t ⟨(j, i), h⟩ else 0
  have hT : ∀ p : I, T p.1.1 p.1.2 = t p := fun p => dif_pos p.2
  refine ⟨L.card, A, T, fun B hB => hAs B (hL1 B hB), fun i => ?_, fun i j hj => ?_, fun φ hφ G hG => ?_, fun p q hp hq h => ?_⟩
  · have : (univ.filter fun j => i ∈ A j).image A = L.filter (i ∈ ·) := by
      ext B
      simp only [mem_image, mem_filter, mem_univ, true_and]
      constructor
      · rintro ⟨j, h, rfl⟩; exact ⟨hA j, h⟩
      · rintro ⟨h1, h2⟩; obtain ⟨j, rfl⟩ := hAs B h1; exact ⟨j, h2, rfl⟩
    rw [← card_image_of_injective _ hAi, this]
    exact hL3 i
  · have := ht1 ⟨(j, i), hj⟩ (mem_univ _)
    rwa [← hT] at this
  · let G' : Finset I := univ.filter fun p => p.1 ∈ G
    have hGG : G = G'.image Subtype.val := by
      ext p
      simp only [mem_image, G', mem_filter, mem_univ, true_and]
      constructor
      · intro hp; exact ⟨⟨p, (hG p hp).1⟩, hp, rfl⟩
      · rintro ⟨q, hq, rfl⟩; exact hq
    have hc : G.card = G'.card := by rw [hGG, card_image_of_injective _ Subtype.val_injective]
    rcases on_hyperplane hd ht2 hφ G' (fun p hp => by
      have := (hG p.1 (mem_filter.1 hp).2).2
      rwa [hT] at this) with h | h
    · omega
    · rcases G.eq_empty_or_nonempty with h0 | ⟨p₀, hp₀⟩
      · rw [h0]; simp
      · have hlab : ∀ p ∈ G, p.1 = p₀.1 := by
          intro p hp
          have := h ⟨p, (hG p hp).1⟩ (mem_filter.2 ⟨mem_univ _, hp⟩) ⟨p₀, (hG p₀ hp₀).1⟩ (mem_filter.2 ⟨mem_univ _, hp₀⟩)
          exact Fin.ext (by simpa using this)
        refine (card_le_card_of_injOn (t := A p₀.1) Prod.snd (fun p hp => ?_) fun p hp q hq h => ?_).trans (hL2 _ (hA p₀.1))
        · have := (hG p hp).1
          rw [hlab p hp] at this
          exact this
        · exact Prod.ext ((hlab p hp).trans (hlab q hq).symm) h
  · by_contra hne
    let p' : I := ⟨p, hp⟩
    let q' : I := ⟨q, hq⟩
    have hpq : p' ≠ q' := fun h => hne (congrArg Subtype.val h)
    have hc : ({p', q'} : Finset I).card = 2 := card_pair hpq
    exact hpq ((ht2 {p', q'} (subset_univ _) (by omega) fun h => by omega).injOn (show p' ∈ _ by simp) (show q' ∈ _ by simp) (by
      simp only [← hT]
      exact h))

/-- The linear functional `w ↦ ∑ a_m w_m - c w_0`. -/
def fn (a : Fin d → ℝ) (c : ℝ) : (Fin (d + 1) → ℝ) →ₗ[ℝ] ℝ :=
  (∑ m, a m • LinearMap.proj (R := ℝ) (φ := fun _ : Fin (d + 1) => ℝ) m.succ) -
    c • LinearMap.proj (R := ℝ) (φ := fun _ : Fin (d + 1) => ℝ) 0

theorem fn_apply (a : Fin d → ℝ) (c : ℝ) (w : Fin (d + 1) → ℝ) : fn a c w = ∑ m, a m * w m.succ - c * w 0 := by simp [fn]

theorem fn_ne_zero {a : Fin d → ℝ} (c : ℝ) (ha : a ≠ 0) : fn a c ≠ 0 := by
  intro h
  refine ha (funext fun m => ?_)
  have h1 := fn_apply a c (Pi.single m.succ 1)
  rw [h] at h1
  simpa [Pi.single_apply, Fin.succ_inj, (Fin.succ_ne_zero m).symm] using h1.symm

theorem fn_point (a : Fin d → ℝ) (c : ℝ) {w : Fin (d + 1) → ℝ} (h : w 0 = 1) : fn a c w = ∑ m, a m * w m.succ - c := by
  rw [fn_apply, h, mul_one]

theorem cv_zero (hd : 2 ≤ d) (j t : ℝ) : cv hd j t 0 = 1 := (cv_lt hd _ _ 0 (by omega)).trans (pow_zero _)

/-- The coefficients of the hyperplane `x_d = b x_1 + b ^ 2`. -/
def nrm (hd : 2 ≤ d) (b : ℝ) : Fin d → ℝ := fun m => (if m = ⟨d - 1, by omega⟩ then 1 else 0) - (if m = ⟨0, by omega⟩ then b else 0)

theorem nrm_ne_zero (hd : 2 ≤ d) (b : ℝ) : nrm hd b ≠ 0 := by
  intro h
  have := congrFun h ⟨d - 1, by omega⟩
  have hne : d - 1 ≠ 0 := by omega
  simp [nrm, hne] at this

theorem fn_nrm (hd : 2 ≤ d) (b : ℝ) (w : Fin (d + 1) → ℝ) :
    fn (nrm hd b) (b ^ 2) w = w (Fin.last d) - b * w ⟨1, by omega⟩ - b ^ 2 * w 0 := by
  have e1 : (⟨d - 1, by omega⟩ : Fin d).succ = Fin.last d := Fin.ext (by simp only [Fin.val_succ, Fin.val_last]; omega)
  have e2 : (⟨0, by omega⟩ : Fin d).succ = ⟨1, by omega⟩ := rfl
  rw [fn_apply]
  simp only [nrm, sub_mul, ite_mul, one_mul, zero_mul, sum_sub_distrib, sum_ite_eq', mem_univ, if_true, e1, e2]

theorem fn_nrm_cv (hd : 2 ≤ d) (b j t : ℝ) : fn (nrm hd b) (b ^ 2) (cv hd j t) = (j - b) * (t + j + b) := by
  rw [fn_nrm, cv_last, cv_zero, cv_lt hd _ _ 1 (by omega)]
  ring

/-- The signs of the points of one index relative to the hyperplane with label `b`. -/
theorem base_signs {N : ℕ} {S : Finset (Fin N)} {T : Fin N → ℝ}
    (hT : ∀ j ∈ S, 3 * (N : ℝ) + 1 < (-1) ^ (S.filter (· < j)).card * T j) (b : Fin N) : ∀ j ∈ S,
    (j < b → 0 < -(-1 : ℝ) ^ (S.filter (· < j)).card * ((((j.1 + 1 : ℕ) : ℝ) - (b.1 + 1 : ℕ)) * (T j + (j.1 + 1 : ℕ) + (b.1 + 1 : ℕ)))) ∧
    (j = b → (((j.1 + 1 : ℕ) : ℝ) - (b.1 + 1 : ℕ)) * (T j + (j.1 + 1 : ℕ) + (b.1 + 1 : ℕ)) = 0) ∧
    (b < j → 0 < (-1 : ℝ) ^ (S.filter (· < j)).card * ((((j.1 + 1 : ℕ) : ℝ) - (b.1 + 1 : ℕ)) * (T j + (j.1 + 1 : ℕ) + (b.1 + 1 : ℕ)))) ∧
    (j ≠ b → (N : ℝ) + 1 < |(((j.1 + 1 : ℕ) : ℝ) - (b.1 + 1 : ℕ)) * (T j + (j.1 + 1 : ℕ) + (b.1 + 1 : ℕ))|) := by
  intro j hj
  have hbig := hT j hj
  have b1 : ((j.1 + 1 : ℕ) : ℝ) ≤ N := by exact_mod_cast j.2
  have b2 : ((b.1 + 1 : ℕ) : ℝ) ≤ N := by exact_mod_cast b.2
  have b3 : (0 : ℝ) ≤ (j.1 + 1 : ℕ) := Nat.cast_nonneg _
  have b4 : (0 : ℝ) ≤ (b.1 + 1 : ℕ) := Nat.cast_nonneg _
  have hpos : (N : ℝ) + 1 < (-1) ^ (S.filter (· < j)).card * (T j + (j.1 + 1 : ℕ) + (b.1 + 1 : ℕ)) := by
    rcases neg_one_pow_eq_or ℝ (S.filter (· < j)).card with h | h <;> rw [h] at hbig ⊢ <;> linarith
  have hN : (0 : ℝ) ≤ N := Nat.cast_nonneg _
  refine ⟨fun h => ?_, fun h => ?_, fun h => ?_, fun h => ?_⟩
  · have h' : ((j.1 + 1 : ℕ) : ℝ) < (b.1 + 1 : ℕ) := by exact_mod_cast Nat.succ_lt_succ h
    have := mul_pos (sub_pos.2 h') (lt_trans (by linarith) hpos)
    linarith
  · rw [h, sub_self, zero_mul]
  · have h' : ((b.1 + 1 : ℕ) : ℝ) < (j.1 + 1 : ℕ) := by exact_mod_cast Nat.succ_lt_succ h
    have := mul_pos (sub_pos.2 h') (lt_trans (by linarith) hpos)
    linarith
  · have h1 : (1 : ℝ) ≤ |((j.1 + 1 : ℕ) : ℝ) - (b.1 + 1 : ℕ)| := by
      have h0 : ((j.1 + 1 : ℕ) : ℤ) - (b.1 + 1 : ℕ) ≠ 0 := by
        have : j.1 ≠ b.1 := fun h' => h (Fin.ext h')
        omega
      exact_mod_cast Int.one_le_abs h0
    have h2 : (N : ℝ) + 1 < |T j + (j.1 + 1 : ℕ) + (b.1 + 1 : ℕ)| := by
      refine hpos.trans_le ((le_abs_self _).trans ?_)
      rw [abs_mul, abs_neg_one_pow, one_mul]
    rw [abs_mul]
    calc (N : ℝ) + 1 < 1 * |T j + (j.1 + 1 : ℕ) + (b.1 + 1 : ℕ)| := by rw [one_mul]; exact h2
      _ ≤ _ := mul_le_mul_of_nonneg_right h1 (abs_nonneg _)

/-- The number of hyperplanes that are needed. -/
theorem cover_iff (hk : 1 ≤ k) (hn : k ≤ n) {R : (Fin d → ℝ) → ℝ → Fin n → Prop}
    (h3 : ∀ A : Finset (Fin n), A.card = k → ∃ (a : Fin d → ℝ) (c : ℝ), a ≠ 0 ∧ ∀ i ∈ A, R a c i)
    (h4 : ∀ (a : Fin d → ℝ) (c : ℝ), a ≠ 0 → ∀ A : Finset (Fin n), (∀ i ∈ A, R a c i) → A.card ≤ k) (C : ℕ) :
    (∃ H : Finset ((Fin d → ℝ) × ℝ), H.card ≤ C ∧ (∀ h ∈ H, h.1 ≠ 0) ∧ ∀ i, ∃ h ∈ H, R h.1 h.2 i) ↔ ⌈(n : ℚ) / k⌉₊ ≤ C := by
  classical
  have hk0 : (0 : ℚ) < k := by exact_mod_cast hk
  rw [Nat.ceil_le, div_le_iff₀ hk0]
  constructor
  · rintro ⟨H, hc, h0, hH⟩
    have hsub : (univ : Finset (Fin n)) ⊆ H.biUnion fun h => univ.filter fun i => R h.1 h.2 i := by
      intro i _
      obtain ⟨h, hh, hs⟩ := hH i
      exact mem_biUnion.2 ⟨h, hh, mem_filter.2 ⟨mem_univ _, hs⟩⟩
    have := (card_le_card hsub).trans (card_biUnion_le_card_mul _ _ k fun h hh => h4 h.1 h.2 (h0 h hh) _ fun i hi => (mem_filter.1 hi).2)
    rw [card_univ, Fintype.card_fin] at this
    exact_mod_cast this.trans (Nat.mul_le_mul_right k hc)
  · intro hC
    have hC' : n ≤ C * k := by exact_mod_cast hC
    have hblock : ∀ b : ℕ, ∃ h : (Fin d → ℝ) × ℝ, h.1 ≠ 0 ∧ ∀ i : Fin n, i.1 / k = b → R h.1 h.2 i := by
      intro b
      have hcard : (univ.filter fun i : Fin n => i.1 / k = b).card ≤ k := by
        have : ((univ.filter fun i : Fin n => i.1 / k = b).image Fin.val) ⊆ Finset.Ico (b * k) (b * k + k) := by
          intro x hx
          obtain ⟨i, hi, rfl⟩ := mem_image.1 hx
          have hi := (mem_filter.1 hi).2
          have := (Nat.div_eq_iff (by omega)).1 hi
          rw [mem_Ico]
          omega
        have := card_le_card this
        rw [card_image_of_injective _ Fin.val_injective, Nat.card_Ico] at this
        omega
      obtain ⟨A, hA1, -, hA2⟩ := exists_subsuperset_card_eq (subset_univ (univ.filter fun i : Fin n => i.1 / k = b)) hcard (by simpa using hn)
      obtain ⟨a, c, ha, hs⟩ := h3 A hA2
      exact ⟨(a, c), ha, fun i hi => hs i (hA1 (mem_filter.2 ⟨mem_univ _, hi⟩))⟩
    choose g hg1 hg2 using hblock
    refine ⟨(range C).image g, card_image_le.trans (by simp), fun h hh => ?_, fun i => ?_⟩
    · obtain ⟨b, -, rfl⟩ := mem_image.1 hh
      exact hg1 b
    · refine ⟨g (i.1 / k), mem_image_of_mem _ (mem_range.2 ?_), hg2 _ i rfl⟩
      exact Nat.div_lt_of_lt_mul (by rw [mul_comm]; exact i.2.trans_le hC')

theorem splitBy_iff (hk : 1 ≤ k) (hn : k ≤ n) {α : ℝ} {P : Fin n → Finset (Fin d → ℝ)}
    (h3 : ∀ A : Finset (Fin n), A.card = k → ∃ (a : Fin d → ℝ) (c : ℝ), a ≠ 0 ∧ ∀ i ∈ A, Splits α a c (P i))
    (h4 : ∀ (a : Fin d → ℝ) (c : ℝ), a ≠ 0 → ∀ A : Finset (Fin n), (∀ i ∈ A, Splits α a c (P i)) → A.card ≤ k) (C : ℕ) :
    SplitBy C α P ↔ ⌈(n : ℚ) / k⌉₊ ≤ C :=
  cover_iff (R := fun a c i => Splits α a c (P i)) hk hn h3 h4 C

end Base

/-! ## Theorem 1 -/

section One
variable {d k n : ℕ}

/-- Theorem 1 of the report. -/
theorem theorem_1 (hd : 2 ≤ d) (hk : d + 1 ≤ k) (hn : k ≤ n) : ∃ P : Fin n → Finset (Fin d → ℝ),
    (∀ i i', i ≠ i' → Disjoint (P i) (P i')) ∧ (∀ i, Odd (P i).card) ∧
    (∀ A : Finset (Fin n), A.card = k → ∃ (a : Fin d → ℝ) (c : ℝ), a ≠ 0 ∧ ∀ i ∈ A, Splits (1 / 2) a c (P i)) ∧
    (∀ (a : Fin d → ℝ) (c : ℝ), a ≠ 0 → ∀ A : Finset (Fin n), (∀ i ∈ A, Splits (1 / 2) a c (P i)) → A.card ≤ k) ∧
    ∀ C : ℕ, SplitBy C (1 / 2) P ↔ ⌈(n : ℚ) / k⌉₊ ≤ C := by
  classical
  obtain ⟨N, A, T, a1, a2, a3, a4, a5⟩ := exists_base (n := n) hd hk
  let S : Fin n → Finset (Fin N) := fun i => univ.filter fun j => i ∈ A j
  have hS : ∀ i j, j ∈ S i ↔ i ∈ A j := fun i j => by simp [S]
  let v : Fin N → Fin n → Fin (d + 1) → ℝ := fun j i => cv hd ((j.1 + 1 : ℕ) : ℝ) (T j i)
  let X : Fin N → Fin n → Fin d → ℝ := fun j i m => v j i m.succ
  have v0 : ∀ j i, v j i 0 = 1 := fun j i => cv_zero hd _ _
  have hval : ∀ a c j i, ∑ m, a m * X j i m = fn a c (v j i) + c := fun a c j i => by rw [fn_point a c (v0 j i)]; simp [X]
  have hXinj : ∀ i, ∀ j ∈ S i, ∀ i', ∀ j' ∈ S i', X j i = X j' i' → j = j' ∧ i = i' := by
    intro i j hj i' j' hj' h
    have : v j i = v j' i' := by
      funext m
      refine Fin.cases ?_ (fun m => congrFun h m) m
      rw [v0, v0]
    exact Prod.mk.inj (a5 (j, i) (j', i') ((hS i j).1 hj) ((hS i' j').1 hj') this)
  have hinj : ∀ i, Set.InjOn (fun j => X j i) (S i) := fun i j hj j' hj' h => (hXinj i j hj i j' hj' h).1
  let P : Fin n → Finset (Fin d → ℝ) := fun i => (S i).image fun j => X j i
  have hodd : ∀ i, Odd (P i).card := fun i => by
    simp only [P]
    rw [card_image_of_injOn (hinj i)]
    exact a2 i
  have h3 : ∀ B : Finset (Fin n), B.card = k → ∃ (a : Fin d → ℝ) (c : ℝ), a ≠ 0 ∧ ∀ i ∈ B, Splits (1 / 2) a c (P i) := by
    intro B hB
    obtain ⟨b, rfl⟩ := a1 B hB
    refine ⟨nrm hd (b.1 + 1 : ℕ), ((b.1 + 1 : ℕ) : ℝ) ^ 2, nrm_ne_zero hd _, fun i hi => ?_⟩
    have hsig := base_signs (S := S i) (T := fun j => T j i) (fun j hj => a3 i j ((hS i j).1 hj)) b
    obtain ⟨h1, h2⟩ := half_count (S i) (a2 i) ((hS i b).2 hi) _ fun j hj => ⟨(hsig j hj).1, (hsig j hj).2.1, (hsig j hj).2.2.1⟩
    simp only [P]
    unfold Splits
    rw [filter_image, filter_image, card_image_of_injOn (hinj i), card_image_of_injOn ((hinj i).mono (coe_subset.2 (filter_subset _ _))),
      card_image_of_injOn ((hinj i).mono (coe_subset.2 (filter_subset _ _)))]
    simp only [hval _ (((b.1 + 1 : ℕ) : ℝ) ^ 2), v, fn_nrm_cv, add_le_iff_nonpos_left, le_add_iff_nonneg_left]
    exact ⟨h1, h2⟩
  have h4 : ∀ (a : Fin d → ℝ) (c : ℝ), a ≠ 0 → ∀ B : Finset (Fin n), (∀ i ∈ B, Splits (1 / 2) a c (P i)) → B.card ≤ k := by
    intro a c ha B hB
    have hpt : ∀ i ∈ B, ∃ j ∈ S i, fn a c (v j i) = 0 := by
      intro i hi
      by_contra hno
      push Not at hno
      obtain ⟨h1, h2⟩ := hB i hi
      have hdis : Disjoint ((P i).filter fun x => ∑ m, a m * x m ≤ c) ((P i).filter fun x => c ≤ ∑ m, a m * x m) := by
        refine disjoint_left.2 fun x h3 h4 => ?_
        obtain ⟨j, hj, rfl⟩ := mem_image.1 (mem_filter.1 h3).1
        have h5 := (mem_filter.1 h3).2
        have h6 := (mem_filter.1 h4).2
        rw [hval a c] at h5 h6
        exact hno j hj (by linarith)
      have hle := card_le_card (union_subset (filter_subset (fun x => ∑ m, a m * x m ≤ c) (P i)) (filter_subset (fun x => c ≤ ∑ m, a m * x m) (P i)))
      rw [card_union_of_disjoint hdis] at hle
      obtain ⟨r, hr⟩ := hodd i
      have g1 : ((P i).card : ℝ) ≤ 2 * ((P i).filter fun x => ∑ m, a m * x m ≤ c).card := by linarith
      have g2 : ((P i).card : ℝ) ≤ 2 * ((P i).filter fun x => c ≤ ∑ m, a m * x m).card := by linarith
      have g1' : (P i).card ≤ 2 * ((P i).filter fun x => ∑ m, a m * x m ≤ c).card := by exact_mod_cast g1
      have g2' : (P i).card ≤ 2 * ((P i).filter fun x => c ≤ ∑ m, a m * x m).card := by exact_mod_cast g2
      omega
    choose f hf1 hf2 using hpt
    have := a4 _ (fn_ne_zero c ha) (B.attach.image fun i => (f i.1 i.2, i.1)) (by
      intro p hp
      obtain ⟨i, -, rfl⟩ := mem_image.1 hp
      exact ⟨(hS _ _).1 (hf1 i.1 i.2), hf2 i.1 i.2⟩)
    rwa [card_image_of_injective _ fun i i' h => Subtype.ext (Prod.mk.inj h).2, card_attach] at this
  refine ⟨P, fun i i' hii => ?_, hodd, h3, h4, splitBy_iff (by omega) hn h3 h4⟩
  refine disjoint_left.2 fun x h1 h2 => ?_
  obtain ⟨j, hj, rfl⟩ := mem_image.1 h1
  obtain ⟨j', hj', h⟩ := mem_image.1 h2
  exact hii (hXinj i' j' hj' i j hj h).2.symm

end One

/-! ## Doubling the points -/

section Double
variable {d : ℕ}

/-- The displacement `(0, τ, τ ^ 2, …, τ ^ d)`. -/
def dv (d : ℕ) (τ : ℝ) : Fin (d + 1) → ℝ := Fin.cons 0 fun m : Fin d => τ ^ (m.1 + 1)

theorem finite_bad' {w : Fin (d + 1) → ℝ} (hw : w 0 = 1) {U : Submodule ℝ (Fin (d + 1) → ℝ)} (hU : U ≠ ⊤) :
    {τ | w + dv d τ ∈ U}.Finite := by
  obtain ⟨z, hz⟩ : ∃ z, z ∉ U := by
    by_contra h
    push Not at h
    exact hU (Submodule.eq_top_iff'.2 h)
  obtain ⟨g, hg, hgU⟩ := Submodule.exists_le_ker_of_notMem hz
  let c : Fin (d + 1) → ℝ := fun i => g fun j => if i = j then 1 else 0
  have hG : ∀ y, g y = y 0 * c 0 + ∑ i : Fin d, y i.succ * c i.succ := fun y => by
    rw [LinearMap.pi_apply_eq_sum_univ g y, Fin.sum_univ_succ]
    rfl
  let p : Polynomial ℝ := Polynomial.X * ∑ i : Fin d, Polynomial.C (c i.succ) * Polynomial.X ^ i.1 + Polynomial.C (g w)
  have hc : ∀ i : Fin d, p.coeff (i.1 + 1) = c i.succ := by
    intro i
    simp only [p, Polynomial.coeff_add, Polynomial.coeff_X_mul, Polynomial.finsetSum_coeff, Polynomial.coeff_C_mul, Polynomial.coeff_X_pow,
      Polynomial.coeff_C_succ, add_zero]
    rw [sum_eq_single i]
    · simp
    · intro b _ hb
      rw [if_neg fun h => hb (Fin.ext h.symm), mul_zero]
    · exact fun h => absurd (mem_univ i) h
  have hc0 : p.coeff 0 = g w := by simp [p]
  have hp : p ≠ 0 := by
    intro h
    have h1 : ∀ i : Fin d, c i.succ = 0 := fun i => by rw [← hc i, h, Polynomial.coeff_zero]
    have h2 : g w = 0 := by rw [← hc0, h, Polynomial.coeff_zero]
    rw [hG] at h2
    simp only [h1, mul_zero, sum_const_zero, add_zero, hw, one_mul] at h2
    refine hg ((hG z).trans ?_)
    simp [h1, h2]
  refine (Polynomial.finite_setOfPred_isRoot hp).subset fun τ hτ => ?_
  have h1 : g (w + dv d τ) = 0 := hgU hτ
  rw [map_add, hG (dv d τ)] at h1
  change p.eval τ = 0
  rw [← h1]
  simp only [p, Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_finsetSum, Polynomial.eval_C, Polynomial.eval_pow, Polynomial.eval_X,
    dv, Fin.cons_zero, Fin.cons_succ, zero_mul, zero_add, mul_sum]
  rw [add_comm]
  congr 1
  exact sum_congr rfl fun i _ => by ring

theorem infinite_interval {s ρ : ℝ} (hs : s = 1 ∨ s = -1) (hρ : 0 < ρ) : {τ : ℝ | 0 < s * τ ∧ s * τ < ρ}.Infinite := by
  rcases hs with rfl | rfl
  · have : {τ : ℝ | 0 < 1 * τ ∧ 1 * τ < ρ} = Set.Ioo 0 ρ := by ext τ; simp
    rw [this]
    exact Set.Ioo_infinite hρ
  · have : {τ : ℝ | 0 < -1 * τ ∧ -1 * τ < ρ} = Set.Ioo (-ρ) 0 := by
      ext τ
      simp only [Set.mem_ofPred_eq, Set.mem_Ioo]
      constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith
    rw [this]
    exact Set.Ioo_infinite (by linarith)

/-- Displacing the points into general position, by prescribed signs. -/
theorem exists_displacement {I : Type*} [DecidableEq I] (w : I → Fin (d + 1) → ℝ) (hw : ∀ p, w p 0 = 1) (s : I → ℝ)
    (hs : ∀ p, s p = 1 ∨ s p = -1) {ρ : ℝ} (hρ : 0 < ρ) (F : Finset I) : ∃ τ : I → ℝ, (∀ p ∈ F, 0 < s p * τ p ∧ s p * τ p < ρ) ∧
      ∀ T ⊆ F, T.card ≤ d + 1 → LinearIndepOn ℝ (fun p => w p + dv d (τ p)) (T : Set I) := by
  induction F using Finset.induction_on with
  | empty =>
    refine ⟨0, by simp, fun T hT _ => ?_⟩
    rw [subset_empty.1 hT, coe_empty]
    exact linearIndepOn_empty _ _
  | insert a F ha ih =>
    obtain ⟨τ, h1, h2⟩ := ih
    let v : I → Fin (d + 1) → ℝ := fun p => w p + dv d (τ p)
    let U : Finset I → Submodule ℝ (Fin (d + 1) → ℝ) := fun T => Submodule.span ℝ (v '' (T : Set I))
    have hfin : (⋃ T ∈ (F.powerset : Set (Finset I)), {x | U T ≠ ⊤ ∧ w a + dv d x ∈ U T}).Finite := by
      refine Set.Finite.biUnion (finite_toSet _) fun T _ => ?_
      by_cases hT : U T = ⊤
      · simp [hT]
      · exact (finite_bad' (hw a) hT).subset fun x h => h.2
    obtain ⟨x, hx1, hx2⟩ := ((infinite_interval (hs a) hρ).sdiff hfin).nonempty
    have hx : ∀ T ⊆ F, w a + dv d x ∈ U T → U T = ⊤ := by
      intro T hT h
      by_contra h'
      exact hx2 (Set.mem_biUnion (mem_coe.2 (mem_powerset.2 hT)) ⟨h', h⟩)
    have hne : ∀ p ∈ F, p ≠ a := fun p hp h => ha (h ▸ hp)
    refine ⟨Function.update τ a x, fun p hp => ?_, fun T hT hc => ?_⟩
    · rcases mem_insert.1 hp with rfl | hp
      · rw [Function.update_self]; exact hx1
      · rw [Function.update_of_ne (hne p hp)]; exact h1 p hp
    · have hcong : ∀ T' ⊆ F, Set.EqOn v (fun p => w p + dv d (Function.update τ a x p)) (T' : Set I) := by
        intro T' hT' p hp
        simp only [v]
        rw [Function.update_of_ne (hne p (hT' (mem_coe.1 hp)))]
      by_cases haT : a ∈ T
      · have hT' : T.erase a ⊆ F := fun p hp => (mem_insert.1 (hT (mem_of_mem_erase hp))).resolve_left (ne_of_mem_erase hp)
        have hcard := card_erase_add_one haT
        rw [← insert_erase haT, coe_insert, linearIndepOn_insert (by simp)]
        refine ⟨(h2 _ hT' (by omega)).congr (hcong _ hT'), ?_⟩
        rw [← (hcong _ hT').image_eq]
        simp only [Function.update_self]
        intro hmem
        have htop := hx _ hT' hmem
        have hr : Module.finrank ℝ (U (T.erase a)) ≤ (T.erase a).card := by
          have := finrank_span_finset_le_card (R := ℝ) ((T.erase a).image v)
          rw [coe_image] at this
          exact this.trans card_image_le
        rw [htop, finrank_top, Module.finrank_fin_fun] at hr
        omega
      · have hT' : T ⊆ F := fun p hp => (mem_insert.1 (hT hp)).resolve_left fun h => haT (h ▸ hp)
        exact (h2 T hT' hc).congr (hcong T hT')

/-- The linear functional with the coefficients `u`. -/
def lf (u w : Fin (d + 1) → ℝ) : ℝ := ∑ m, u m * w m

/-- If no hyperplane contains `k + 1` of the points, then none comes close to `k + 1` of them. -/
theorem exists_radius {I : Type*} [Fintype I] {k : ℕ} (w : I → Fin (d + 1) → ℝ)
    (h : ∀ u : Fin (d + 1) → ℝ, u ≠ 0 → ∀ G : Finset I, (∀ p ∈ G, lf u (w p) = 0) → G.card ≤ k) :
    ∃ ρ : ℝ, 0 < ρ ∧ ρ ≤ 1 ∧ ∀ u : Fin (d + 1) → ℝ, u ≠ 0 → ∀ G : Finset I, (∀ p ∈ G, |lf u (w p)| ≤ ‖u‖ * ρ) → G.card ≤ k := by
  classical
  have key : ∀ G : Finset I, ∃ ε : ℝ, 0 < ε ∧ (k < G.card → ∀ u : Fin (d + 1) → ℝ, ‖u‖ = 1 → ε ≤ ∑ p ∈ G, |lf u (w p)|) := by
    intro G
    by_cases hG : k < G.card
    · have hcont : Continuous fun u : Fin (d + 1) → ℝ => ∑ p ∈ G, |lf u (w p)| := by unfold lf; fun_prop
      have hne : (Metric.sphere (0 : Fin (d + 1) → ℝ) 1).Nonempty := NormedSpace.sphere_nonempty.2 zero_le_one
      obtain ⟨u₀, hu₀, hmin⟩ := (isCompact_sphere (0 : Fin (d + 1) → ℝ) 1).exists_isMinOn hne hcont.continuousOn
      have hu1 : ‖u₀‖ = 1 := by simpa using hu₀
      refine ⟨_, ?_, fun _ u hu => hmin (by simpa using hu)⟩
      refine lt_of_le_of_ne (sum_nonneg fun p _ => abs_nonneg _) fun h0 => ?_
      have h1 := (sum_eq_zero_iff_of_nonneg fun p _ => abs_nonneg (lf u₀ (w p))).1 h0.symm
      have h2 := h u₀ (fun h => by rw [h, norm_zero] at hu1; exact zero_ne_one hu1) G fun p hp => abs_eq_zero.1 (h1 p hp)
      omega
    · exact ⟨1, one_pos, fun h => absurd h hG⟩
  choose ε hε1 hε2 using key
  obtain ⟨G₀, -, hG₀⟩ := exists_min_image (univ : Finset (Finset I)) ε univ_nonempty
  have hc : (0 : ℝ) < Fintype.card I + 1 := by positivity
  refine ⟨min 1 (ε G₀ / (Fintype.card I + 1)), lt_min one_pos (div_pos (hε1 _) hc), min_le_left _ _, fun u hu G hG => ?_⟩
  by_contra hcard
  have hn : 0 < ‖u‖ := norm_pos_iff.2 hu
  have h1 := hε2 G (not_le.1 hcard) (‖u‖⁻¹ • u) (by rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ hn.ne'])
  have h2 : ∀ p ∈ G, |lf (‖u‖⁻¹ • u) (w p)| ≤ ε G₀ / (Fintype.card I + 1) := by
    intro p hp
    have e : lf (‖u‖⁻¹ • u) (w p) = ‖u‖⁻¹ * lf u (w p) := by
      simp only [lf, Pi.smul_apply, smul_eq_mul, mul_sum, mul_assoc]
    rw [e, abs_mul, abs_of_pos (inv_pos.2 hn), inv_mul_le_iff₀ hn]
    exact (hG p hp).trans (mul_le_mul_of_nonneg_left (min_le_right _ _) hn.le)
  have h3 := h1.trans (sum_le_sum h2)
  rw [sum_const, nsmul_eq_mul] at h3
  have h4 : (G.card : ℝ) ≤ Fintype.card I := by exact_mod_cast card_le_univ G
  have h5 : (G.card : ℝ) * (ε G₀ / (Fintype.card I + 1)) ≤ Fintype.card I * (ε G₀ / (Fintype.card I + 1)) :=
    mul_le_mul_of_nonneg_right h4 (div_pos (hε1 _) hc).le
  have h6 : (Fintype.card I : ℝ) * (ε G₀ / (Fintype.card I + 1)) < ε G₀ := by
    rw [mul_div_assoc', div_lt_iff₀ hc]
    have := hε1 G₀
    linarith
  linarith [hG₀ G (mem_univ _)]

theorem abs_dv_le {τ : ℝ} (h : |τ| ≤ 1) (m : Fin (d + 1)) : |dv d τ m| ≤ |τ| := by
  refine Fin.cases ?_ (fun m => ?_) m
  · simp [dv]
  · simp only [dv, Fin.cons_succ, abs_pow]
    exact pow_le_of_le_one (abs_nonneg _) h (by omega)

theorem abs_lf_dv_le {τ : ℝ} (h : |τ| ≤ 1) (u : Fin (d + 1) → ℝ) : |lf u (dv d τ)| ≤ (d + 1) * (‖u‖ * |τ|) := by
  refine (abs_sum_le_sum_abs _ _).trans ((sum_le_sum fun m _ => ?_).trans (by
    rw [sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul]; push_cast; exact le_rfl))
  rw [abs_mul]
  exact mul_le_mul (norm_le_pi_norm u m) (abs_dv_le h m) (abs_nonneg _) (norm_nonneg _)

theorem fn_eq_lf (a : Fin d → ℝ) (c : ℝ) (w : Fin (d + 1) → ℝ) : fn a c w = lf (Fin.cons (-c) a) w := by
  rw [fn_apply, lf, Fin.sum_univ_succ]
  simp only [Fin.cons_zero, Fin.cons_succ]
  ring

theorem cons_ne_zero {a : Fin d → ℝ} (c : ℝ) (ha : a ≠ 0) : (Fin.cons (-c) a : Fin (d + 1) → ℝ) ≠ 0 := by
  intro h
  exact ha (funext fun m => by simpa using congrFun h m.succ)

/-- The linear functional `lf u` as a linear map. -/
def lfL (u : Fin (d + 1) → ℝ) : (Fin (d + 1) → ℝ) →ₗ[ℝ] ℝ := ∑ m, u m • LinearMap.proj (R := ℝ) (φ := fun _ : Fin (d + 1) => ℝ) m

theorem lfL_apply (u w : Fin (d + 1) → ℝ) : lfL u w = lf u w := by simp [lfL, lf]

theorem lfL_ne_zero {u : Fin (d + 1) → ℝ} (hu : u ≠ 0) : lfL u ≠ 0 := by
  intro h
  refine hu (funext fun m => ?_)
  have h1 := lfL_apply u (Pi.single m 1)
  rw [h] at h1
  simpa [lf, Pi.single_apply] using h1.symm

end Double

/-! ## Theorem 2 -/

/-- The part of Theorem 2 of the report on finite sets. -/
theorem theorem_2 {d k n : ℕ} (hd : 2 ≤ d) (hk : d + 1 ≤ k) (hn : k ≤ n) : ∃ P : Fin n → Finset (Fin d → ℝ),
    (∀ i i', i ≠ i' → Disjoint (P i) (P i')) ∧ (∀ i, Even (P i).card ∧ (P i).Nonempty) ∧ GeneralPosition P ∧
    (∀ A : Finset (Fin n), A.card = k → ∃ (a : Fin d → ℝ) (c : ℝ), a ≠ 0 ∧ ∀ i ∈ A, Splits (1 / 2) a c (P i)) ∧
    (∀ (a : Fin d → ℝ) (c : ℝ), a ≠ 0 → ∀ A : Finset (Fin n), (∀ i ∈ A, Splits (1 / 2) a c (P i)) → A.card ≤ k) ∧
    ∀ C : ℕ, SplitBy C (1 / 2) P ↔ ⌈(n : ℚ) / k⌉₊ ≤ C := by
  classical
  obtain ⟨N, A, T, a1, a2, a3, a4, -⟩ := exists_base (n := n) hd hk
  let S : Fin n → Finset (Fin N) := fun i => univ.filter fun j => i ∈ A j
  have hS : ∀ i j, j ∈ S i ↔ i ∈ A j := fun i j => by simp [S]
  let v : Fin N → Fin n → Fin (d + 1) → ℝ := fun j i => cv hd ((j.1 + 1 : ℕ) : ℝ) (T j i)
  let I := {p : Fin N × Fin n // p.2 ∈ A p.1}
  obtain ⟨ρ₀, hρ0, hρ1, hρ⟩ := exists_radius (I := I) (k := k) (fun p => v p.1.1 p.1.2) (by
    intro u hu G hG
    have := a4 _ (lfL_ne_zero hu) (G.image Subtype.val) (by
      intro p hp
      obtain ⟨q, hq, rfl⟩ := mem_image.1 hp
      exact ⟨q.2, (lfL_apply _ _).trans (hG q hq)⟩)
    rwa [card_image_of_injective _ Subtype.val_injective] at this)
  have hd1 : (1 : ℝ) ≤ d + 1 := by have : (0 : ℝ) ≤ d := Nat.cast_nonneg _; linarith
  have hd0 : (0 : ℝ) < d + 1 := by linarith
  let sg : (Fin N × Fin n) × Bool → ℝ := fun q => if q.2 then 1 else -1
  obtain ⟨τ, hτ1, hτ2⟩ := exists_displacement (fun q : (Fin N × Fin n) × Bool => v q.1.1 q.1.2) (fun q => cv_zero hd _ _) sg
    (fun q => by simp only [sg]; split_ifs <;> simp) (div_pos hρ0 hd0) univ
  let w : Fin N → Fin n → Bool → Fin (d + 1) → ℝ := fun j i β => v j i + dv d (τ ((j, i), β))
  have hτt : ∀ j i, 0 < τ ((j, i), true) := fun j i => by simpa [sg] using (hτ1 ((j, i), true) (mem_univ _)).1
  have hτf : ∀ j i, τ ((j, i), false) < 0 := fun j i => by simpa [sg] using (hτ1 ((j, i), false) (mem_univ _)).1
  have hτa : ∀ q, |τ q| < ρ₀ / (d + 1) := by
    rintro ⟨⟨j, i⟩, β⟩
    have := (hτ1 ((j, i), β) (mem_univ _)).2
    cases β
    · rw [abs_of_neg (hτf j i)]; simpa [sg] using this
    · rw [abs_of_pos (hτt j i)]; simpa [sg] using this
  have hτs : ∀ q, |τ q| < 1 := fun q => (hτa q).trans_le ((div_le_self hρ0.le hd1).trans hρ1)
  have w0 : ∀ j i β, w j i β 0 = 1 := fun j i β => by
    have : v j i 0 = 1 := cv_zero hd _ _
    simp [w, dv, this]
  let X : (Fin N × Bool) → Fin n → Fin d → ℝ := fun q i m => w q.1 i q.2 m.succ
  have hval : ∀ a c q i, ∑ m, a m * X q i m = fn a c (w q.1 i q.2) + c := fun a c q i => by rw [fn_point a c (w0 _ _ _)]; simp [X]
  have hXinj : ∀ q i q' i', X q i = X q' i' → q = q' ∧ i = i' := by
    intro q i q' i' h
    by_contra hne
    let p : (Fin N × Fin n) × Bool := ((q.1, i), q.2)
    let p' : (Fin N × Fin n) × Bool := ((q'.1, i'), q'.2)
    have hpq : p ≠ p' := fun h => hne (by
      simp only [p, p', Prod.mk.injEq] at h
      exact ⟨Prod.ext h.1.1 h.2, h.1.2⟩)
    have hc : ({p, p'} : Finset _).card = 2 := card_pair hpq
    refine hpq ((hτ2 {p, p'} (subset_univ _) (by omega)).injOn (show p ∈ _ by simp) (show p' ∈ _ by simp) ?_)
    funext m
    refine Fin.cases ?_ (fun m => congrFun h m) m
    exact (w0 _ _ _).trans (w0 _ _ _).symm
  have hinj : ∀ i, Function.Injective fun q => X q i := fun i q q' h => (hXinj q i q' i h).1
  let P : Fin n → Finset (Fin d → ℝ) := fun i => (S i ×ˢ (univ : Finset Bool)).image fun q => X q i
  have hcard : ∀ i, (P i).card = 2 * (S i).card := fun i => by
    simp only [P]
    rw [card_image_of_injective _ (hinj i), card_product, card_univ, Fintype.card_bool, mul_comm]
  have h3 : ∀ B : Finset (Fin n), B.card = k → ∃ (a : Fin d → ℝ) (c : ℝ), a ≠ 0 ∧ ∀ i ∈ B, Splits (1 / 2) a c (P i) := by
    intro B hB
    obtain ⟨b, rfl⟩ := a1 B hB
    refine ⟨nrm hd (b.1 + 1 : ℕ), ((b.1 + 1 : ℕ) : ℝ) ^ 2, nrm_ne_zero hd _, fun i hi => ?_⟩
    have hb : b ∈ S i := (hS i b).2 hi
    have hsig := base_signs (S := S i) (T := fun j => T j i) (fun j hj => a3 i j ((hS i j).1 hj)) b
    obtain ⟨h1, h2⟩ := half_count (S i) (a2 i) hb _ fun j hj => ⟨(hsig j hj).1, (hsig j hj).2.1, (hsig j hj).2.2.1⟩
    let g : Fin N → ℝ := fun j => (((j.1 + 1 : ℕ) : ℝ) - (b.1 + 1 : ℕ)) * (T j i + (j.1 + 1 : ℕ) + (b.1 + 1 : ℕ))
    let ψ : Fin N × Bool → ℝ := fun q => fn (nrm hd (b.1 + 1 : ℕ)) (((b.1 + 1 : ℕ) : ℝ) ^ 2) (w q.1 i q.2)
    have hb1 : (1 : ℝ) ≤ (b.1 + 1 : ℕ) := by exact_mod_cast Nat.succ_le_succ (Nat.zero_le _)
    have hbN : ((b.1 + 1 : ℕ) : ℝ) ≤ N := by exact_mod_cast b.2
    have hψ : ∀ q, ψ q = g q.1 + (τ ((q.1, i), q.2) ^ d - (b.1 + 1 : ℕ) * τ ((q.1, i), q.2)) := by
      intro q
      have e1 : dv d (τ ((q.1, i), q.2)) (Fin.last d) = τ ((q.1, i), q.2) ^ d := by
        have : Fin.last d = Fin.succ ⟨d - 1, by omega⟩ := Fin.ext (by simp only [Fin.val_succ, Fin.val_last]; omega)
        rw [this]
        simp only [dv, Fin.cons_succ]
        congr 1
        omega
      have e2 : dv d (τ ((q.1, i), q.2)) ⟨1, by omega⟩ = τ ((q.1, i), q.2) := by
        have : (⟨1, by omega⟩ : Fin (d + 1)) = Fin.succ ⟨0, by omega⟩ := rfl
        rw [this]
        simp only [dv, Fin.cons_succ, zero_add, pow_one]
      have e3 : dv d (τ ((q.1, i), q.2)) 0 = 0 := by simp [dv]
      simp only [ψ, w, map_add]
      rw [fn_nrm_cv, fn_nrm, e1, e2, e3, mul_zero, sub_zero]
    have hsmall : ∀ q, |τ q ^ d - (b.1 + 1 : ℕ) * τ q| ≤ (N : ℝ) + 1 := by
      intro q
      have t1 := (hτs q).le
      have t2 : |τ q ^ d| ≤ 1 := by rw [abs_pow]; exact pow_le_one₀ (abs_nonneg _) t1
      have t3 : |((b.1 + 1 : ℕ) : ℝ) * τ q| ≤ N * 1 := by
        rw [abs_mul, abs_of_nonneg (by linarith : (0 : ℝ) ≤ (b.1 + 1 : ℕ))]
        exact mul_le_mul hbN t1 (abs_nonneg _) (by linarith)
      have := abs_sub (τ q ^ d) (((b.1 + 1 : ℕ) : ℝ) * τ q)
      linarith
    have hneg : ∀ j ∈ S i, j ≠ b → ∀ β, (g j ≤ 0 → ψ (j, β) ≤ 0) ∧ (0 ≤ g j → 0 ≤ ψ (j, β)) := by
      intro j hj hjb β
      have t1 := (hsig j hj).2.2.2 hjb
      have t2 := abs_le.1 (hsmall ((j, i), β))
      rw [hψ]
      constructor <;> intro h
      · rw [abs_of_nonpos h] at t1; simp only [g] at h ⊢; linarith
      · rw [abs_of_nonneg h] at t1; simp only [g] at h ⊢; linarith
    have hgb : g b = 0 := (hsig b hb).2.1 rfl
    have hpow : ∀ q, |τ q ^ d| ≤ |τ q| := fun q => by rw [abs_pow]; exact pow_le_of_le_one (abs_nonneg _) (hτs q).le (by omega)
    have hbt : ψ (b, true) ≤ 0 := by
      rw [hψ, hgb]
      have t1 := (abs_le.1 (hpow ((b, i), true))).2
      rw [abs_of_pos (hτt b i)] at t1
      have t2 := mul_le_mul_of_nonneg_right hb1 (hτt b i).le
      simp only at t1 t2 ⊢
      linarith
    have hbf : 0 ≤ ψ (b, false) := by
      rw [hψ, hgb]
      have t1 := (abs_le.1 (hpow ((b, i), false))).1
      rw [abs_of_neg (hτf b i)] at t1
      have t2 := mul_le_mul_of_nonpos_right hb1 (hτf b i).le
      simp only at t1 t2 ⊢
      linarith
    -- one side contains the doubled points with `R j`, `j ≠ b`, and one of the two points with label `b`
    have count : ∀ (R : ℝ → Prop) (β₀ : Bool), (1 / 2 : ℝ) * (S i).card ≤ ((S i).filter fun j => R (g j)).card → R (g b) →
        (∀ j ∈ S i, j ≠ b → ∀ β, R (g j) → R (ψ (j, β))) → R (ψ (b, β₀)) →
        (1 / 2 : ℝ) * (2 * (S i).card : ℕ) ≤ ((S i ×ˢ (univ : Finset Bool)).filter fun q => R (ψ q)).card := by
      intro R β₀ c1 c2 c3 c4
      have c1' : (S i).card ≤ 2 * ((S i).filter fun j => R (g j)).card := by
        have : ((S i).card : ℝ) ≤ 2 * ((S i).filter fun j => R (g j)).card := by linarith
        exact_mod_cast this
      have hbR : b ∈ (S i).filter fun j => R (g j) := mem_filter.2 ⟨hb, c2⟩
      have hsub : insert (b, β₀) (((S i).filter fun j => R (g j)).erase b ×ˢ (univ : Finset Bool)) ⊆
          (S i ×ˢ (univ : Finset Bool)).filter fun q => R (ψ q) := by
        intro q hq
        rcases mem_insert.1 hq with rfl | hq
        · exact mem_filter.2 ⟨mem_product.2 ⟨hb, mem_univ _⟩, c4⟩
        · obtain ⟨h5, h6⟩ := mem_erase.1 (mem_product.1 hq).1
          obtain ⟨h7, h8⟩ := mem_filter.1 h6
          exact mem_filter.2 ⟨mem_product.2 ⟨h7, mem_univ _⟩, c3 q.1 h7 h5 q.2 h8⟩
      have hle := card_le_card hsub
      rw [card_insert_of_notMem (by simp), card_product, card_univ, Fintype.card_bool] at hle
      have := card_erase_add_one hbR
      obtain ⟨r, hr⟩ := a2 i
      have hr' : (S i).card = 2 * r + 1 := hr
      have : (S i).card ≤ ((S i ×ˢ (univ : Finset Bool)).filter fun q => R (ψ q)).card := by omega
      have : ((S i).card : ℝ) ≤ ((S i ×ˢ (univ : Finset Bool)).filter fun q => R (ψ q)).card := by exact_mod_cast this
      push_cast
      linarith
    unfold Splits
    rw [hcard]
    simp only [P]
    rw [filter_image, filter_image, card_image_of_injective _ (hinj i), card_image_of_injective _ (hinj i)]
    simp only [hval _ (((b.1 + 1 : ℕ) : ℝ) ^ 2), add_le_iff_nonpos_left, le_add_iff_nonneg_left]
    exact ⟨count (· ≤ 0) true h1 hgb.le (fun j hj hjb β => (hneg j hj hjb β).1) hbt,
      count (0 ≤ ·) false h2 hgb.ge (fun j hj hjb β => (hneg j hj hjb β).2) hbf⟩
  have h4 : ∀ (a : Fin d → ℝ) (c : ℝ), a ≠ 0 → ∀ B : Finset (Fin n), (∀ i ∈ B, Splits (1 / 2) a c (P i)) → B.card ≤ k := by
    intro a c ha B hB
    let u : Fin (d + 1) → ℝ := Fin.cons (-c) a
    -- some pair of points is not strictly on one side
    have hpt : ∀ i ∈ B, ∃ j ∈ S i, |lf u (v j i)| ≤ ‖u‖ * ρ₀ := by
      intro i hi
      by_contra hno
      push Not at hno
      obtain ⟨h1, h2⟩ := hB i hi
      have hside : ∀ j ∈ S i, ∀ β, (lf u (v j i) < 0 → fn a c (w j i β) < 0) ∧ (0 < lf u (v j i) → 0 < fn a c (w j i β)) := by
        intro j hj β
        have t1 := hno j hj
        have t2 := abs_le.1 (abs_lf_dv_le (hτs ((j, i), β)).le u)
        have t3 : (d + 1) * (‖u‖ * |τ ((j, i), β)|) ≤ ‖u‖ * ρ₀ := by
          have := mul_le_mul_of_nonneg_left (hτa ((j, i), β)).le (norm_nonneg u)
          calc (d + 1) * (‖u‖ * |τ ((j, i), β)|) ≤ (d + 1) * (‖u‖ * (ρ₀ / (d + 1))) := mul_le_mul_of_nonneg_left this hd0.le
            _ = ‖u‖ * ρ₀ := by field_simp
        have t4 : fn a c (w j i β) = lf u (v j i) + lf u (dv d (τ ((j, i), β))) := by
          simp only [w, map_add, fn_eq_lf, u]
        rw [t4]
        constructor <;> intro h
        · rw [abs_of_neg h] at t1; linarith
        · rw [abs_of_pos h] at t1; linarith
      have hne : ∀ j ∈ S i, lf u (v j i) ≠ 0 := fun j hj h => by
        have := hno j hj
        rw [h, abs_zero] at this
        exact absurd this (not_lt.2 (mul_nonneg (norm_nonneg _) hρ0.le))
      have hle : ∀ (F : Finset (Fin d → ℝ)) (K : Finset (Fin N)), F ⊆ (K ×ˢ (univ : Finset Bool)).image (fun q => X q i) → F.card ≤ 2 * K.card := by
        intro F K h
        refine (card_le_card h).trans (card_image_le.trans ?_)
        rw [card_product, card_univ, Fintype.card_bool, mul_comm]
      have k1 := hle _ ((S i).filter fun j => lf u (v j i) < 0) (show (P i).filter (fun x => ∑ m, a m * x m ≤ c) ⊆ _ from by
        intro x hx
        obtain ⟨q, hq, rfl⟩ := mem_image.1 (mem_filter.1 hx).1
        have hq1 := (mem_product.1 hq).1
        have h5 := (mem_filter.1 hx).2
        rw [hval a c] at h5
        refine mem_image_of_mem _ (mem_product.2 ⟨mem_filter.2 ⟨hq1, ?_⟩, mem_univ _⟩)
        refine (lt_or_gt_of_ne (hne _ hq1)).resolve_right fun h => ?_
        have := (hside _ hq1 q.2).2 h
        linarith)
      have k2 := hle _ ((S i).filter fun j => ¬ lf u (v j i) < 0) (show (P i).filter (fun x => c ≤ ∑ m, a m * x m) ⊆ _ from by
        intro x hx
        obtain ⟨q, hq, rfl⟩ := mem_image.1 (mem_filter.1 hx).1
        have hq1 := (mem_product.1 hq).1
        have h5 := (mem_filter.1 hx).2
        rw [hval a c] at h5
        refine mem_image_of_mem _ (mem_product.2 ⟨mem_filter.2 ⟨hq1, fun h => ?_⟩, mem_univ _⟩)
        have := (hside _ hq1 q.2).1 h
        linarith)
      have k3 := card_filter_add_card_filter_not (s := S i) fun j => lf u (v j i) < 0
      rw [hcard] at h1 h2
      push_cast at h1 h2
      have g1 : ((S i).card : ℝ) ≤ ((P i).filter fun x => ∑ m, a m * x m ≤ c).card := by linarith
      have g2 : ((S i).card : ℝ) ≤ ((P i).filter fun x => c ≤ ∑ m, a m * x m).card := by linarith
      have g1' := Nat.cast_le.1 g1
      have g2' := Nat.cast_le.1 g2
      obtain ⟨r, hr⟩ := a2 i
      have hr' : (S i).card = 2 * r + 1 := hr
      omega
    choose f hf1 hf2 using hpt
    have := hρ u (cons_ne_zero c ha) (B.attach.image fun i => (⟨(f i.1 i.2, i.1), (hS _ _).1 (hf1 i.1 i.2)⟩ : I)) (by
      intro p hp
      obtain ⟨i, -, rfl⟩ := mem_image.1 hp
      exact hf2 i.1 i.2)
    rwa [card_image_of_injective _ fun i i' h => Subtype.ext (Prod.mk.inj (Subtype.mk.inj h)).2, card_attach] at this
  refine ⟨P, fun i i' hii => ?_, fun i => ⟨?_, ?_⟩, fun a c ha => ?_, h3, h4, splitBy_iff (by omega) hn h3 h4⟩
  · refine disjoint_left.2 fun x h1 h2 => ?_
    obtain ⟨q, -, rfl⟩ := mem_image.1 h1
    obtain ⟨q', -, h⟩ := mem_image.1 h2
    exact hii (hXinj _ _ _ _ h).2.symm
  · rw [hcard]; exact even_two_mul _
  · rw [← card_pos, hcard]
    have : 0 < (S i).card := (a2 i).pos
    omega
  · let G : Finset ((Fin N × Fin n) × Bool) := univ.filter fun p => fn a c (w p.1.1 p.1.2 p.2) = 0
    have hG : G.card ≤ d := by
      by_contra hcon
      obtain ⟨F, hF1, hF2⟩ := exists_subset_card_eq (s := G) (n := d + 1) (by omega)
      have : Nonempty (F : Set ((Fin N × Fin n) × Bool)) := by
        obtain ⟨p, hp⟩ := card_pos.1 (by omega : 0 < F.card)
        exact ⟨⟨p, hp⟩⟩
      have hspan := LinearIndependent.span_eq_top_of_card_eq_finrank (hτ2 F (subset_univ _) hF2.le) (by simp [hF2])
      exact fn_ne_zero c ha (LinearMap.ext_on_range hspan fun p => (mem_filter.1 (hF1 p.2)).2)
    have hsub : {x | (∃ i, x ∈ P i) ∧ ∑ m, a m * x m = c} ⊆ (G.image fun p => X (p.1.1, p.2) p.1.2 : Finset (Fin d → ℝ)) := by
      rintro x ⟨⟨i, hx⟩, h5⟩
      obtain ⟨q, -, rfl⟩ := mem_image.1 hx
      rw [hval a c] at h5
      exact mem_coe.2 (mem_image.2 ⟨((q.1, i), q.2), mem_filter.2 ⟨mem_univ _, by linarith⟩, rfl⟩)
    refine (Set.encard_le_encard hsub).trans ?_
    rw [Set.encard_coe_eq_coe_finsetCard]
    exact_mod_cast card_image_le.trans hG

/-- For `d ≥ 2` and `p ≥ q ≥ d + 1` there is no number `C` such that every family of at least `p` finite sets with the
`(p, q, 1/2)`-property is `1/2`-split by `C` hyperplanes. This holds even if only families of pairwise disjoint nonempty sets whose union
is in general position are considered. -/
theorem no_exact_pq {d p q : ℕ} (hd : 2 ≤ d) (hq : d + 1 ≤ q) (hpq : q ≤ p) :
    ¬ ∃ C : ℕ, ∀ n, p ≤ n → ∀ P : Fin n → Finset (Fin d → ℝ), (∀ i i', i ≠ i' → Disjoint (P i) (P i')) → (∀ i, (P i).Nonempty) →
      GeneralPosition P → PQProperty p q (1 / 2) P → SplitBy C (1 / 2) P := by
  rintro ⟨C, hC⟩
  obtain ⟨P, h1, h2, hG, h3, -, h5⟩ := theorem_2 (n := p + q * (C + 1)) hd hq (by omega)
  have h := (h5 C).1 (hC _ (Nat.le_add_right _ _) P h1 (fun i => (h2 i).2) hG fun S hS => by
    obtain ⟨T, hT1, hT2⟩ := exists_subset_card_eq (s := S) (n := q) (by omega)
    exact ⟨T, hT1, hT2, h3 T hT2⟩)
  rw [Nat.ceil_le, div_le_iff₀ (by exact_mod_cast (by omega : 0 < q))] at h
  have h' : p + q * (C + 1) ≤ C * q := by exact_mod_cast h
  have : q * (C + 1) = C * q + q := by ring
  omega

/-! ## The measure version of Theorem 2 -/

section Measures
variable {d : ℕ}
open MeasureTheory

theorem dens_apply {f : (Fin d → ℝ) → ℝ} (hf : Integrable f) (h0 : ∀ x, 0 ≤ f x) {s : Set (Fin d → ℝ)} (hs : MeasurableSet s) :
    dens f s = ENNReal.ofReal (∫ x in s, f x) := by
  rw [dens, withDensity_apply _ hs, ofReal_integral_eq_lintegral_ofReal hf.integrableOn (Filter.Eventually.of_forall h0)]

theorem IsSmoothDensity.integrable {f : (Fin d → ℝ) → ℝ} (h : IsSmoothDensity f) : Integrable f :=
  h.smooth.continuous.integrable_of_hasCompactSupport h.compact

theorem IsSmoothDensity.isProbabilityMeasure {f : (Fin d → ℝ) → ℝ} (h : IsSmoothDensity f) : IsProbabilityMeasure (dens f) :=
  ⟨by rw [dens_apply h.integrable h.nonneg MeasurableSet.univ, setIntegral_univ, h.integral, ENNReal.ofReal_one]⟩

theorem measurable_le (a : Fin d → ℝ) (c : ℝ) : MeasurableSet {x : Fin d → ℝ | ∑ i, a i * x i ≤ c} :=
  (isClosed_le (by fun_prop) continuous_const).measurableSet

theorem measurable_ge (a : Fin d → ℝ) (c : ℝ) : MeasurableSet {x : Fin d → ℝ | c ≤ ∑ i, a i * x i} :=
  (isClosed_le continuous_const (by fun_prop)).measurableSet

theorem mSplits_iff {f : (Fin d → ℝ) → ℝ} (h : IsSmoothDensity f) (a : Fin d → ℝ) (c : ℝ) : MSplits (1 / 2) a c (dens f) ↔
    1 / 2 ≤ ∫ x in {x | ∑ i, a i * x i ≤ c}, f x ∧ 1 / 2 ≤ ∫ x in {x | c ≤ ∑ i, a i * x i}, f x := by
  unfold MSplits
  rw [dens_apply h.integrable h.nonneg (measurable_le a c), dens_apply h.integrable h.nonneg (measurable_ge a c),
    ENNReal.ofReal_le_ofReal_iff (integral_nonneg h.nonneg), ENNReal.ofReal_le_ofReal_iff (integral_nonneg h.nonneg)]

/-- A smooth density that is symmetric about `z` and vanishes outside the ball of radius `r`. -/
theorem exists_bump (z : Fin d → ℝ) {r : ℝ} (hr : 0 < r) : ∃ g : (Fin d → ℝ) → ℝ, IsSmoothDensity g ∧
    (∀ x, g (z + z - x) = g x) ∧ ∀ x, x ∉ Metric.closedBall z r → g x = 0 := by
  let f : ContDiffBump z := ⟨r / 2, r, half_pos hr, half_lt_self hr⟩
  refine ⟨f.normed volume, ⟨f.contDiff_normed, f.hasCompactSupport_normed, f.nonneg_normed, f.integral_normed⟩, fun x => ?_, fun x hx => ?_⟩
  · have := f.normed_sub (μ := volume) (x - z)
    rw [show z - (x - z) = z + z - x by abel, show z + (x - z) = x by abel] at this
    exact this
  · by_contra h
    have : x ∈ Function.support (f.normed volume) := h
    rw [f.support_normed_eq] at this
    exact hx (Metric.ball_subset_closedBall this)

theorem setIntegral_one {g : (Fin d → ℝ) → ℝ} (h : IsSmoothDensity g) {s : Set (Fin d → ℝ)} (hs : ∀ x ∉ s, g x = 0) : ∫ x in s, g x = 1 := by
  rw [setIntegral_eq_integral_of_forall_compl_eq_zero hs, h.integral]

/-- A hyperplane through the centre of symmetry leaves at least half of the mass on each closed side. -/
theorem half_mass {g : (Fin d → ℝ) → ℝ} (h : IsSmoothDensity g) {z : Fin d → ℝ} (hz : ∀ x, g (z + z - x) = g x) {a : Fin d → ℝ} {c : ℝ}
    (hc : ∑ i, a i * z i = c) : 1 / 2 ≤ ∫ x in {x | ∑ i, a i * x i ≤ c}, g x ∧ 1 / 2 ≤ ∫ x in {x | c ≤ ∑ i, a i * x i}, g x := by
  have hmp : MeasurePreserving (fun x : Fin d → ℝ => z + z - x) volume volume := Measure.measurePreserving_sub_left volume (z + z)
  have hemb : MeasurableEmbedding (fun x : Fin d → ℝ => z + z - x) := (MeasurableEquiv.subLeft (z + z)).measurableEmbedding
  have hsum : ∀ x : Fin d → ℝ, ∑ i, a i * (z + z - x) i = c + c - ∑ i, a i * x i := fun x => by
    simp only [Pi.sub_apply, Pi.add_apply, mul_sub, mul_add, sum_sub_distrib, sum_add_distrib, hc]
  have hpre : (fun x : Fin d → ℝ => z + z - x) ⁻¹' {x | ∑ i, a i * x i ≤ c} = {x | c ≤ ∑ i, a i * x i} := by
    ext x
    simp only [Set.mem_preimage, Set.mem_ofPred_eq, hsum]
    constructor <;> intro h <;> linarith
  have e := hmp.setIntegral_preimage_emb hemb g {x | ∑ i, a i * x i ≤ c}
  rw [hpre] at e
  simp only [hz] at e
  have t := integral_add_compl (measurable_le a c) h.integrable
  rw [h.integral] at t
  have u : ∫ x in {x | ∑ i, a i * x i ≤ c}ᶜ, g x ≤ ∫ x in {x | c ≤ ∑ i, a i * x i}, g x :=
    setIntegral_mono_set h.integrable.integrableOn (Filter.Eventually.of_forall h.nonneg)
      (Filter.Eventually.of_forall fun x hx => (not_le.1 (show ¬ ∑ i, a i * x i ≤ c from hx)).le)
  constructor <;> linarith

theorem abs_lf_le (u w : Fin (d + 1) → ℝ) : |lf u w| ≤ (d + 1) * (‖u‖ * ‖w‖) := by
  refine (abs_sum_le_sum_abs _ _).trans ((sum_le_sum fun m _ => ?_).trans (by
    rw [sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul]; push_cast; exact le_rfl))
  rw [abs_mul]
  exact mul_le_mul (norm_le_pi_norm u m) (norm_le_pi_norm w m) (abs_nonneg _) (norm_nonneg _)

theorem exists_pos_le {J : Type*} [Finite J] (f : J → ℝ) (hf : ∀ p, 0 < f p) : ∃ ε : ℝ, 0 < ε ∧ ∀ p, ε ≤ f p := by
  rcases isEmpty_or_nonempty J with h | h
  · exact ⟨1, one_pos, fun p => h.elim p⟩
  · obtain ⟨p, hp⟩ := Finite.exists_min f
    exact ⟨f p, hf p, hp⟩

/-- The part of Theorem 2 of the report on measures. -/
theorem theorem_2_measures {k n : ℕ} (hd : 2 ≤ d) (hk : d + 1 ≤ k) (hn : k ≤ n) : ∃ f : Fin n → (Fin d → ℝ) → ℝ,
    (∀ i, IsSmoothDensity (f i)) ∧ (∀ i i', i ≠ i' → Disjoint (tsupport (f i)) (tsupport (f i'))) ∧
    (∀ A : Finset (Fin n), A.card = k → ∃ (a : Fin d → ℝ) (c : ℝ), a ≠ 0 ∧ ∀ i ∈ A, MSplits (1 / 2) a c (dens (f i))) ∧
    (∀ (a : Fin d → ℝ) (c : ℝ), a ≠ 0 → ∀ A : Finset (Fin n), (∀ i ∈ A, MSplits (1 / 2) a c (dens (f i))) → A.card ≤ k) ∧
    ∀ C : ℕ, MSplitBy C (1 / 2) (fun i => dens (f i)) ↔ ⌈(n : ℚ) / k⌉₊ ≤ C := by
  classical
  obtain ⟨N, A, T, a1, a2, a3, a4, a5⟩ := exists_base (n := n) hd hk
  let S : Fin n → Finset (Fin N) := fun i => univ.filter fun j => i ∈ A j
  have hS : ∀ i j, j ∈ S i ↔ i ∈ A j := fun i j => by simp [S]
  let v : Fin N → Fin n → Fin (d + 1) → ℝ := fun j i => cv hd ((j.1 + 1 : ℕ) : ℝ) (T j i)
  let X : Fin N → Fin n → Fin d → ℝ := fun j i m => v j i m.succ
  have v0 : ∀ j i, v j i 0 = 1 := fun j i => cv_zero hd _ _
  let I := {p : Fin N × Fin n // p.2 ∈ A p.1}
  obtain ⟨ρ₀, hρ0, hρ1, hρ⟩ := exists_radius (I := I) (k := k) (fun p => v p.1.1 p.1.2) (by
    intro u hu G hG
    have := a4 _ (lfL_ne_zero hu) (G.image Subtype.val) (by
      intro p hp
      obtain ⟨q, hq, rfl⟩ := mem_image.1 hp
      exact ⟨q.2, (lfL_apply _ _).trans (hG q hq)⟩)
    rwa [card_image_of_injective _ Subtype.val_injective] at this)
  have hXinj : ∀ p q : I, X p.1.1 p.1.2 = X q.1.1 q.1.2 → p = q := by
    intro p q h
    refine Subtype.ext (a5 p.1 q.1 p.2 q.2 ?_)
    funext m
    refine Fin.cases ?_ (fun m => congrFun h m) m
    exact (v0 _ _).trans (v0 _ _).symm
  obtain ⟨δ, hδ0, hδ⟩ := exists_pos_le (J := {pq : I × I // pq.1 ≠ pq.2})
    (fun pq => dist (X pq.1.1.1.1 pq.1.1.1.2) (X pq.1.2.1.1 pq.1.2.1.2)) fun pq => dist_pos.2 fun h => pq.2 (hXinj _ _ h)
  have hd1 : (1 : ℝ) ≤ d + 1 := by have : (0 : ℝ) ≤ d := Nat.cast_nonneg _; linarith
  have hd0 : (0 : ℝ) < d + 1 := by linarith
  let r : ℝ := min (ρ₀ / (d + 1)) (δ / 3)
  have hr0 : 0 < r := lt_min (div_pos hρ0 hd0) (by linarith)
  have hr1 : r ≤ ρ₀ / (d + 1) := min_le_left _ _
  have hr2 : r ≤ δ / 3 := min_le_right _ _
  have hr3 : r ≤ 1 := hr1.trans ((div_le_self hρ0.le hd1).trans hρ1)
  choose g g1 g2 g3 using fun (j : Fin N) (i : Fin n) => exists_bump (X j i) hr0
  have hm0 : ∀ i, (0 : ℝ) < (S i).card := fun i => by exact_mod_cast (a2 i).pos
  let f : Fin n → (Fin d → ℝ) → ℝ := fun i x => ∑ j ∈ S i, ((S i).card : ℝ)⁻¹ * g j i x
  let K : Fin n → Set (Fin d → ℝ) := fun i => ⋃ j ∈ S i, Metric.closedBall (X j i) r
  have hK : ∀ i, IsCompact (K i) := fun i => (S i).isCompact_biUnion fun j _ => isCompact_closedBall _ _
  have hfK : ∀ i, Function.support (f i) ⊆ K i := by
    intro i x hx
    by_contra hxK
    refine hx (sum_eq_zero fun j hj => ?_)
    rw [g3 j i x fun h => hxK (Set.mem_biUnion (mem_coe.2 hj) h), mul_zero]
  have hset : ∀ i (s : Set (Fin d → ℝ)), ∫ x in s, f i x = ((S i).card : ℝ)⁻¹ * ∑ j ∈ S i, ∫ x in s, g j i x := by
    intro i s
    simp only [f]
    rw [integral_finsetSum _ fun j _ => ((g1 j i).integrable.integrableOn).const_mul _, mul_sum]
    exact sum_congr rfl fun j _ => integral_const_mul _ _
  have hf : ∀ i, IsSmoothDensity (f i) := by
    intro i
    refine ⟨ContDiff.sum fun j _ => contDiff_const.mul (g1 j i).smooth, HasCompactSupport.of_support_subset_isCompact (hK i) (hfK i),
      fun x => sum_nonneg fun j _ => mul_nonneg (inv_nonneg.2 (hm0 i).le) ((g1 j i).nonneg x), ?_⟩
    have := hset i Set.univ
    simp only [setIntegral_univ, (g1 _ i).integral, sum_const, nsmul_eq_mul, mul_one] at this
    rw [this, inv_mul_cancel₀ (hm0 i).ne']
  -- the value of a functional at a point of a ball
  have hball : ∀ a c j i, ∀ y ∈ Metric.closedBall (X j i) r, ∃ z : Fin (d + 1) → ℝ, ‖z‖ ≤ r ∧ z 0 = 0 ∧
      ∑ m, a m * y m - c = fn a c (v j i) + fn a c z := by
    intro a c j i y hy
    refine ⟨Fin.cons 0 (y - X j i), ?_, rfl, ?_⟩
    · refine (pi_norm_le_iff_of_nonneg hr0.le).2 fun m => ?_
      refine Fin.cases ?_ (fun m => ?_) m
      · simpa using hr0.le
      · rw [Fin.cons_succ]
        exact (norm_le_pi_norm _ m).trans (by simpa [dist_eq_norm] using hy)
    · rw [fn_point a c (v0 j i), fn_apply]
      simp only [Fin.cons_zero, Fin.cons_succ, Pi.sub_apply, mul_sub, sum_sub_distrib, mul_zero, sub_zero, X]
      ring
  have mass : ∀ (a : Fin d → ℝ) (c : ℝ) j i, ((∀ y ∈ Metric.closedBall (X j i) r, ∑ m, a m * y m < c) →
        ∫ x in {x | ∑ m, a m * x m ≤ c}, g j i x = 1 ∧ ∫ x in {x | c ≤ ∑ m, a m * x m}, g j i x = 0) ∧
      ((∀ y ∈ Metric.closedBall (X j i) r, c < ∑ m, a m * y m) →
        ∫ x in {x | ∑ m, a m * x m ≤ c}, g j i x = 0 ∧ ∫ x in {x | c ≤ ∑ m, a m * x m}, g j i x = 1) := by
    intro a c j i
    refine ⟨fun h => ⟨setIntegral_one (g1 j i) fun x hx => g3 j i x fun hb => hx (h x hb).le, ?_⟩,
      fun h => ⟨?_, setIntegral_one (g1 j i) fun x hx => g3 j i x fun hb => hx (h x hb).le⟩⟩
    · exact setIntegral_eq_zero_of_forall_eq_zero fun x hx => g3 j i x fun hb => absurd (h x hb) (not_lt.2 hx)
    · exact setIntegral_eq_zero_of_forall_eq_zero fun x hx => g3 j i x fun hb => absurd (h x hb) (not_lt.2 hx)
  have h3 : ∀ B : Finset (Fin n), B.card = k → ∃ (a : Fin d → ℝ) (c : ℝ), a ≠ 0 ∧ ∀ i ∈ B, MSplits (1 / 2) a c (dens (f i)) := by
    intro B hB
    obtain ⟨b, rfl⟩ := a1 B hB
    refine ⟨nrm hd (b.1 + 1 : ℕ), ((b.1 + 1 : ℕ) : ℝ) ^ 2, nrm_ne_zero hd _, fun i hi => (mSplits_iff (hf i) _ _).2 ?_⟩
    have hb : b ∈ S i := (hS i b).2 hi
    have hsig := base_signs (S := S i) (T := fun j => T j i) (fun j hj => a3 i j ((hS i j).1 hj)) b
    obtain ⟨h1, h2⟩ := half_count (S i) (a2 i) hb _ fun j hj => ⟨(hsig j hj).1, (hsig j hj).2.1, (hsig j hj).2.2.1⟩
    let h : Fin N → ℝ := fun j => (((j.1 + 1 : ℕ) : ℝ) - (b.1 + 1 : ℕ)) * (T j i + (j.1 + 1 : ℕ) + (b.1 + 1 : ℕ))
    have hbN : ((b.1 + 1 : ℕ) : ℝ) ≤ N := by exact_mod_cast b.2
    have hb0 : (0 : ℝ) ≤ (b.1 + 1 : ℕ) := Nat.cast_nonneg _
    have hv : ∀ j, fn (nrm hd (b.1 + 1 : ℕ)) (((b.1 + 1 : ℕ) : ℝ) ^ 2) (v j i) = h j := fun j => fn_nrm_cv hd _ _ _
    have hsmall : ∀ z : Fin (d + 1) → ℝ, ‖z‖ ≤ r → z 0 = 0 → |fn (nrm hd (b.1 + 1 : ℕ)) (((b.1 + 1 : ℕ) : ℝ) ^ 2) z| ≤ (N : ℝ) + 1 := by
      intro z hz hz0
      rw [fn_nrm, hz0, mul_zero, sub_zero]
      have t1 : |z (Fin.last d)| ≤ 1 := ((norm_le_pi_norm z _).trans hz).trans hr3
      have t2 : |z ⟨1, by omega⟩| ≤ 1 := ((norm_le_pi_norm z _).trans hz).trans hr3
      have t3 : |((b.1 + 1 : ℕ) : ℝ) * z ⟨1, by omega⟩| ≤ N * 1 := by
        rw [abs_mul, abs_of_nonneg hb0]
        exact mul_le_mul hbN t2 (abs_nonneg _) (by linarith)
      have := abs_sub (z (Fin.last d)) (((b.1 + 1 : ℕ) : ℝ) * z ⟨1, by omega⟩)
      linarith
    have hside : ∀ j ∈ S i, j ≠ b →
        (h j ≤ 0 → ∀ y ∈ Metric.closedBall (X j i) r, ∑ m, nrm hd (b.1 + 1 : ℕ) m * y m < ((b.1 + 1 : ℕ) : ℝ) ^ 2) ∧
        (0 ≤ h j → ∀ y ∈ Metric.closedBall (X j i) r, ((b.1 + 1 : ℕ) : ℝ) ^ 2 < ∑ m, nrm hd (b.1 + 1 : ℕ) m * y m) := by
      intro j hj hjb
      have t1 : (N : ℝ) + 1 < |h j| := (hsig j hj).2.2.2 hjb
      constructor <;> intro hs y hy <;> obtain ⟨z, z1, z2, z3⟩ := hball (nrm hd (b.1 + 1 : ℕ)) (((b.1 + 1 : ℕ) : ℝ) ^ 2) j i y hy <;>
        have t2 := abs_le.1 (hsmall z z1 z2) <;> rw [hv] at z3
      · rw [abs_of_nonpos hs] at t1; linarith
      · rw [abs_of_nonneg hs] at t1; linarith
    have hgb : h b = 0 := (hsig b hb).2.1 rfl
    have hmid := half_mass (g1 b i) (g2 b i) (a := nrm hd (b.1 + 1 : ℕ)) (c := ((b.1 + 1 : ℕ) : ℝ) ^ 2) (by
      have := fn_point (nrm hd (b.1 + 1 : ℕ)) (((b.1 + 1 : ℕ) : ℝ) ^ 2) (v0 b i)
      rw [hv, hgb] at this
      simp only [X]
      linarith)
    have count : ∀ (R : ℝ → Prop) (s : Set (Fin d → ℝ)), (1 / 2 : ℝ) * (S i).card ≤ ((S i).filter fun j => R (h j)).card → R (h b) →
        (∀ j ∈ S i, j ≠ b → R (h j) → ∫ x in s, g j i x = 1) → 1 / 2 ≤ ∫ x in s, g b i x → 1 / 2 ≤ ∫ x in s, f i x := by
      intro R s c1 c2 c3 c4
      have hbR : b ∈ (S i).filter fun j => R (h j) := mem_filter.2 ⟨hb, c2⟩
      have c1' : (S i).card ≤ 2 * ((S i).filter fun j => R (h j)).card := by
        have : ((S i).card : ℝ) ≤ 2 * ((S i).filter fun j => R (h j)).card := by linarith
        exact_mod_cast this
      have e1 := card_erase_add_one hbR
      obtain ⟨t, ht⟩ := a2 i
      have ht' : (S i).card = 2 * t + 1 := ht
      have e2 : (S i).card ≤ 2 * (((S i).filter fun j => R (h j)).erase b).card + 1 := by omega
      have e2' : ((S i).card : ℝ) ≤ 2 * (((S i).filter fun j => R (h j)).erase b).card + 1 := by exact_mod_cast e2
      have e3 : (((S i).filter fun j => R (h j)).erase b).card + 1 / 2 ≤ ∑ j ∈ S i, ∫ x in s, g j i x := by
        calc _ ≤ ∑ j ∈ ((S i).filter fun j => R (h j)).erase b, (∫ x in s, g j i x) + ∫ x in s, g b i x := by
              refine add_le_add (le_of_eq ?_) c4
              rw [sum_congr rfl fun j hj => c3 j (mem_filter.1 (mem_erase.1 hj).2).1 (mem_erase.1 hj).1 (mem_filter.1 (mem_erase.1 hj).2).2]
              simp
          _ = ∑ j ∈ (S i).filter fun j => R (h j), ∫ x in s, g j i x := sum_erase_add _ _ hbR
          _ ≤ _ := sum_le_sum_of_subset_of_nonneg (filter_subset _ _) fun j _ _ => integral_nonneg (g1 j i).nonneg
      rw [hset, ← div_eq_inv_mul, le_div_iff₀ (hm0 i)]
      linarith
    exact ⟨count (· ≤ 0) _ h1 hgb.le (fun j hj hjb hs => ((mass _ _ j i).1 ((hside j hj hjb).1 hs)).1) hmid.1,
      count (0 ≤ ·) _ h2 hgb.ge (fun j hj hjb hs => ((mass _ _ j i).2 ((hside j hj hjb).2 hs)).2) hmid.2⟩
  have h4 : ∀ (a : Fin d → ℝ) (c : ℝ), a ≠ 0 → ∀ B : Finset (Fin n), (∀ i ∈ B, MSplits (1 / 2) a c (dens (f i))) → B.card ≤ k := by
    intro a c ha B hB
    let u : Fin (d + 1) → ℝ := Fin.cons (-c) a
    have hpt : ∀ i ∈ B, ∃ j ∈ S i, |lf u (v j i)| ≤ ‖u‖ * ρ₀ := by
      intro i hi
      by_contra hno
      push Not at hno
      obtain ⟨h1, h2⟩ := (mSplits_iff (hf i) a c).1 (hB i hi)
      have hside : ∀ j ∈ S i, (lf u (v j i) < 0 → ∀ y ∈ Metric.closedBall (X j i) r, ∑ m, a m * y m < c) ∧
          (¬ lf u (v j i) < 0 → ∀ y ∈ Metric.closedBall (X j i) r, c < ∑ m, a m * y m) := by
        intro j hj
        have t1 := hno j hj
        have t3 : ∀ z : Fin (d + 1) → ℝ, ‖z‖ ≤ r → |lf u z| ≤ ‖u‖ * ρ₀ := fun z hz => by
          refine (abs_lf_le u z).trans ?_
          calc (d + 1) * (‖u‖ * ‖z‖) ≤ (d + 1) * (‖u‖ * (ρ₀ / (d + 1))) :=
                mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left (hz.trans hr1) (norm_nonneg u)) hd0.le
            _ = ‖u‖ * ρ₀ := by field_simp
        constructor <;> intro hs y hy <;> obtain ⟨z, z1, -, z3⟩ := hball a c j i y hy <;> have t2 := abs_le.1 (t3 z z1) <;>
          rw [fn_eq_lf, fn_eq_lf] at z3 <;> change _ = lf u (v j i) + lf u z at z3
        · rw [abs_of_neg hs] at t1; linarith
        · rw [abs_of_nonneg (not_lt.1 hs)] at t1; linarith
      have k1 : ∑ j ∈ S i, ∫ x in {x | ∑ m, a m * x m ≤ c}, g j i x = ((S i).filter fun j => lf u (v j i) < 0).card := by
        rw [card_filter, Nat.cast_sum]
        refine sum_congr rfl fun j hj => ?_
        split_ifs with hs
        · rw [((mass a c j i).1 ((hside j hj).1 hs)).1, Nat.cast_one]
        · rw [((mass a c j i).2 ((hside j hj).2 hs)).1, Nat.cast_zero]
      have k2 : ∑ j ∈ S i, ∫ x in {x | c ≤ ∑ m, a m * x m}, g j i x = ((S i).filter fun j => ¬ lf u (v j i) < 0).card := by
        rw [card_filter, Nat.cast_sum]
        refine sum_congr rfl fun j hj => ?_
        by_cases hs : lf u (v j i) < 0
        · rw [((mass a c j i).1 ((hside j hj).1 hs)).2, if_neg (not_not.2 hs), Nat.cast_zero]
        · rw [((mass a c j i).2 ((hside j hj).2 hs)).2, if_pos hs, Nat.cast_one]
      rw [hset, ← div_eq_inv_mul, le_div_iff₀ (hm0 i)] at h1 h2
      rw [k1] at h1
      rw [k2] at h2
      have k3 := card_filter_add_card_filter_not (s := S i) fun j => lf u (v j i) < 0
      have g1' : ((S i).card : ℝ) ≤ 2 * ((S i).filter fun j => lf u (v j i) < 0).card := by linarith
      have g2' : ((S i).card : ℝ) ≤ 2 * ((S i).filter fun j => ¬ lf u (v j i) < 0).card := by linarith
      have g1'' : (S i).card ≤ 2 * ((S i).filter fun j => lf u (v j i) < 0).card := by exact_mod_cast g1'
      have g2'' : (S i).card ≤ 2 * ((S i).filter fun j => ¬ lf u (v j i) < 0).card := by exact_mod_cast g2'
      obtain ⟨t, ht⟩ := a2 i
      have ht' : (S i).card = 2 * t + 1 := ht
      omega
    choose φ hφ1 hφ2 using hpt
    have := hρ u (cons_ne_zero c ha) (B.attach.image fun i => (⟨(φ i.1 i.2, i.1), (hS _ _).1 (hφ1 i.1 i.2)⟩ : I)) (by
      intro p hp
      obtain ⟨i, -, rfl⟩ := mem_image.1 hp
      exact hφ2 i.1 i.2)
    rwa [card_image_of_injective _ fun i i' h => Subtype.ext (Prod.mk.inj (Subtype.mk.inj h)).2, card_attach] at this
  refine ⟨f, hf, fun i i' hii => ?_, h3, h4, cover_iff (R := fun a c i => MSplits (1 / 2) a c (dens (f i))) (by omega) hn h3 h4⟩
  refine Disjoint.mono (closure_minimal (hfK i) (hK i).isClosed) (closure_minimal (hfK i') (hK i').isClosed) ?_
  refine Set.disjoint_left.2 fun x hx hx' => ?_
  obtain ⟨j, hj, h1⟩ := Set.mem_iUnion₂.1 hx
  obtain ⟨j', hj', h2⟩ := Set.mem_iUnion₂.1 hx'
  have h5 := hδ ⟨(⟨(j, i), (hS _ _).1 hj⟩, ⟨(j', i'), (hS _ _).1 hj'⟩), fun h => hii (Prod.mk.inj (Subtype.mk.inj h)).2⟩
  have h6 := dist_triangle_left (X j i) (X j' i') x
  rw [Metric.mem_closedBall] at h1 h2
  simp only at h5
  linarith

/-- The statement of `no_exact_pq` for probability measures with smooth compactly supported densities and pairwise disjoint supports. -/
theorem no_exact_pq_measures {p q : ℕ} (hd : 2 ≤ d) (hq : d + 1 ≤ q) (hpq : q ≤ p) :
    ¬ ∃ C : ℕ, ∀ n, p ≤ n → ∀ f : Fin n → (Fin d → ℝ) → ℝ, (∀ i, IsSmoothDensity (f i)) →
      (∀ i i', i ≠ i' → Disjoint (tsupport (f i)) (tsupport (f i'))) → MPQProperty p q (1 / 2) (fun i => dens (f i)) →
        MSplitBy C (1 / 2) fun i => dens (f i) := by
  rintro ⟨C, hC⟩
  obtain ⟨f, h1, h2, h3, -, h5⟩ := theorem_2_measures (n := p + q * (C + 1)) hd hq (by omega)
  have h := (h5 C).1 (hC _ (Nat.le_add_right _ _) f h1 h2 fun S hS => by
    obtain ⟨T, hT1, hT2⟩ := exists_subset_card_eq (s := S) (n := q) (by omega)
    exact ⟨T, hT1, hT2, h3 T hT2⟩)
  rw [Nat.ceil_le, div_le_iff₀ (by exact_mod_cast (by omega : 0 < q))] at h
  have h' : p + q * (C + 1) ≤ C * q := by exact_mod_cast h
  have : q * (C + 1) = C * q + q := by ring
  omega

end Measures

end NoExactPQ

#print axioms NoExactPQ.theorem_1
#print axioms NoExactPQ.theorem_2
#print axioms NoExactPQ.no_exact_pq
#print axioms NoExactPQ.IsSmoothDensity.isProbabilityMeasure
#print axioms NoExactPQ.theorem_2_measures
#print axioms NoExactPQ.no_exact_pq_measures
