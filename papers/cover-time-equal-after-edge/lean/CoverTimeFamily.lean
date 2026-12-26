import Mathlib.Combinatorics.SimpleGraph.Hasse
import Mathlib.Combinatorics.SimpleGraph.Operations
import Mathlib.Probability.Distributions.Uniform
import Mathlib.Probability.Kernel.IonescuTulcea.Traj
import Mathlib.Tactic

/-!
# Infinitely many graphs in which an added edge does not change an expected cover time

- `srw G s`: the law of simple random walk on a finite graph `G` with start `s`, a probability measure on the sequences of
  vertices. `isSRW_srw` shows that it has the right finite-dimensional probabilities.
- `tcov G s`: the expected value of the first time at which every vertex has been visited.
- `tcov_spider`, `tcov_spider_edge`, `tcov_diff`, `tcov_eq_iff`: the values for the trees `T_{R,ℓ}` with three legs, without and with
  the added edge, their difference, and the cases of equality.
- `infinitely_many_counterexamples`: Conjecture 6.2 of Si (arXiv:2608.27474) fails for arbitrarily large graphs.

The part up to the section "Solutions with real values" is the same as in `CoverTime.lean`, except for the name of the namespace and
Conjecture 6.3, which is not needed here.
-/

namespace CoverTimeFamily

open Finset MeasureTheory ProbabilityTheory Filter
open scoped ENNReal NNReal Topology

/-! ## Definitions -/

section
variable {V : Type*} [Fintype V] [DecidableEq V]

open Classical in
/-- The possible next vertices: the neighbours of `x`. A walk at an isolated vertex stays there. -/
noncomputable def nbrs (G : SimpleGraph V) (x : V) : Finset V :=
  if (univ.filter fun y => G.Adj x y).Nonempty then univ.filter fun y => G.Adj x y else {x}

omit [DecidableEq V] in
theorem nbrs_nonempty (G : SimpleGraph V) (x : V) : (nbrs G x).Nonempty := by
  unfold nbrs
  split_ifs with h
  · exact h
  · exact singleton_nonempty x

/-- One step of simple random walk: the uniform distribution on the neighbours. -/
noncomputable def stepP (G : SimpleGraph V) (x : V) : PMF V := PMF.uniformOfFinset (nbrs G x) (nbrs_nonempty G x)

variable [MeasurableSpace V] [MeasurableSingletonClass V]

/-- The transition kernel from the history up to time `n` to the vertex at time `n + 1`. -/
noncomputable def kern (G : SimpleGraph V) (n : ℕ) : Kernel (Π _ : Iic n, V) V where
  toFun x := (stepP G (x ⟨n, mem_Iic.2 le_rfl⟩)).toMeasure
  measurable' := measurable_of_countable _

instance (G : SimpleGraph V) (n : ℕ) : IsMarkovKernel (kern G n) :=
  ⟨fun x => PMF.toMeasure.isProbabilityMeasure (stepP G (x ⟨n, mem_Iic.2 le_rfl⟩))⟩

/-- The law of simple random walk with start `s`, on the space of all sequences of vertices. -/
noncomputable def srw (G : SimpleGraph V) (s : V) : Measure (ℕ → V) :=
  Kernel.traj (X := fun _ => V) (kern G) 0 fun _ => s

/-- The first time `n` such that every vertex occurs among `x 0, …, x n`; it is `∞` if there is none. -/
noncomputable def coverTime (x : ℕ → V) : ℝ≥0∞ := ⨅ (n : ℕ) (_ : ∀ v, ∃ k ≤ n, x k = v), (n : ℝ≥0∞)

/-- The expected cover time of simple random walk with start `s`. -/
noncomputable def tcov (G : SimpleGraph V) (s : V) : ℝ≥0∞ := ∫⁻ x, coverTime x ∂srw G s

/-- `X` is a simple random walk on `G` with start `s`, on a probability space `Ω`: given the first `n + 1` vertices, the next one
is uniformly distributed on the neighbours of the last one. -/
structure IsSRW (G : SimpleGraph V) (s : V) {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : ℕ → Ω → V) : Prop where
  prob : IsProbabilityMeasure P
  meas : ∀ n, Measurable (X n)
  start : ∀ᵐ ω ∂P, X 0 ω = s
  step : ∀ (n : ℕ) (q : Fin (n + 1) → V) (y : V), P {ω | (∀ i, X i.1 ω = q i) ∧ X (n + 1) ω = y} =
    P {ω | ∀ i, X i.1 ω = q i} * stepP G (q (Fin.last n)) y

end

/-- Conjecture 6.2: adding a missing edge changes the expected cover time from every start. -/
def Conjecture62 : Prop := ∀ (n : ℕ) (G : SimpleGraph (Fin n)), G.Connected → ∀ u v, u ≠ v → ¬ G.Adj u v →
  ∀ s, tcov (G ⊔ SimpleGraph.edge u v) s ≠ tcov G s

/-! ## The measure `srw G s` is the law of simple random walk -/

section
variable {V : Type*} [Fintype V] [DecidableEq V] [MeasurableSpace V] [MeasurableSingletonClass V]

omit [DecidableEq V] in
theorem isSRW_srw (G : SimpleGraph V) (s : V) : IsSRW G s (srw G s) fun n x => x n where
  prob := by unfold srw; infer_instance
  meas n := measurable_pi_apply n
  start := by
    have h := Kernel.traj_map_frestrictLe_apply (X := fun _ => V) (κ := kern G) 0 0 fun _ => s
    rw [Kernel.partialTraj_self, Kernel.id_apply] at h
    have h2 : ∀ᵐ y ∂(srw G s).map (Preorder.frestrictLe (π := fun _ => V) 0), y ⟨0, mem_Iic.2 le_rfl⟩ = s := by
      unfold srw
      rw [h, ae_dirac_iff (measurableSet_eq_fun (measurable_pi_apply _) measurable_const)]
    exact ae_of_ae_map (Preorder.measurable_frestrictLe 0).aemeasurable h2
  step n q y := by
    let q' : Π _ : Iic n, V := fun i => q ⟨i.1, Nat.lt_succ_of_le (mem_Iic.1 i.2)⟩
    have hm : Measurable fun x : ℕ → V => (Preorder.frestrictLe (π := fun _ => V) n x, x (n + 1)) := by fun_prop
    have e0 : ∀ x : ℕ → V, Preorder.frestrictLe (π := fun _ => V) n x = q' ↔ ∀ i : Fin (n + 1), x i.1 = q i := by
      intro x
      constructor
      · intro h i
        exact congrFun h ⟨i.1, mem_Iic.2 (Nat.le_of_lt_succ i.2)⟩
      · intro h
        funext i
        exact h ⟨i.1, Nat.lt_succ_of_le (mem_Iic.1 i.2)⟩
    have e1 : {x : ℕ → V | (∀ i : Fin (n + 1), x i.1 = q i) ∧ x (n + 1) = y} =
        (fun x : ℕ → V => (Preorder.frestrictLe (π := fun _ => V) n x, x (n + 1))) ⁻¹' ({q'} ×ˢ {y}) := by
      ext x
      exact and_congr_left' (e0 x).symm
    have e2 : {x : ℕ → V | ∀ i : Fin (n + 1), x i.1 = q i} = Preorder.frestrictLe (π := fun _ => V) n ⁻¹' {q'} := by
      ext x
      exact (e0 x).symm
    change srw G s {x : ℕ → V | (∀ i : Fin (n + 1), x i.1 = q i) ∧ x (n + 1) = y} =
      srw G s {x : ℕ → V | ∀ i : Fin (n + 1), x i.1 = q i} * _
    rw [e1, e2, ← Measure.map_apply hm ((measurableSet_singleton _).prod (measurableSet_singleton _)),
      ← Measure.map_apply (Preorder.measurable_frestrictLe n) (measurableSet_singleton _)]
    unfold srw
    rw [← Kernel.partialTraj_compProd_eq_map_traj (Nat.zero_le n), Kernel.traj_map_frestrictLe_apply,
      Measure.compProd_apply_prod (measurableSet_singleton _) (measurableSet_singleton _), lintegral_singleton, mul_comm]
    congr 1
    exact PMF.toMeasure_apply_singleton _ _ (measurableSet_singleton _)

/-! ## The cover time as a sum -/

theorem iInf_eq_tsum {c : ℕ → Prop} [DecidablePred c] (hc : ∀ m n, m ≤ n → c m → c n) :
    ⨅ (n : ℕ) (_ : c n), (n : ℝ≥0∞) = ∑' n, if c n then 0 else 1 := by
  by_cases h : ∃ n, c n
  · have h1 : ⨅ (n : ℕ) (_ : c n), (n : ℝ≥0∞) = (Nat.find h : ℕ) :=
      le_antisymm (iInf₂_le _ (Nat.find_spec h)) (le_iInf₂ fun n hn => Nat.cast_le.2 (Nat.find_min' h hn))
    rw [h1, tsum_eq_sum (s := range (Nat.find h)) fun n hn =>
      if_pos (hc _ _ (not_lt.1 fun h' => hn (mem_range.2 h')) (Nat.find_spec h)),
      sum_congr rfl fun n hn => if_neg (Nat.find_min h (mem_range.1 hn))]
    simp
  · have h' : ∀ n, ¬ c n := fun n hn => h ⟨n, hn⟩
    simp only [h', iInf_false, iInf_const, if_false]
    exact (ENNReal.tsum_const_eq_top_of_ne_zero one_ne_zero).symm

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X : ℕ → Ω → V}

/-- The first `n + 1` vertices of the walk. -/
def hist (X : ℕ → Ω → V) (n : ℕ) (ω : Ω) : Fin (n + 1) → V := fun i => X i.1 ω

omit [MeasurableSpace V] [MeasurableSingletonClass V] [MeasurableSpace Ω] in
theorem im_hist_eq_univ (n : ℕ) (ω : Ω) : univ.image (hist X n ω) = univ ↔ ∀ v, ∃ k ≤ n, X k ω = v := by
  rw [eq_univ_iff_forall]
  refine forall_congr' fun v => ?_
  rw [mem_image]
  constructor
  · rintro ⟨i, -, h⟩
    exact ⟨i.1, Nat.le_of_lt_succ i.2, h⟩
  · rintro ⟨k, hk, h⟩
    exact ⟨⟨k, Nat.lt_succ_of_le hk⟩, mem_univ _, h⟩

omit [Fintype V] [MeasurableSpace V] [MeasurableSingletonClass V] [MeasurableSpace Ω] in
theorem im_hist_succ (n : ℕ) (ω : Ω) :
    univ.image (hist X (n + 1) ω) = insert (X (n + 1) ω) (univ.image (hist X n ω)) := by
  ext v
  simp only [mem_insert, mem_image, mem_univ, true_and]
  constructor
  · rintro ⟨i, h⟩
    by_cases hi : i.1 = n + 1
    · left; rw [← h]; exact congrArg (fun k => X k ω) hi
    · exact Or.inr ⟨⟨i.1, by omega⟩, h⟩
  · rintro (h | ⟨i, h⟩)
    · exact ⟨Fin.last (n + 1), h.symm⟩
    · exact ⟨i.castSucc, h⟩

omit [MeasurableSpace V] [MeasurableSingletonClass V] [MeasurableSpace Ω] in
theorem coverTime_eq_tsum (ω : Ω) :
    coverTime (fun n => X n ω) = ∑' n, if univ.image (hist X n ω) = univ then 0 else 1 := by
  simp only [im_hist_eq_univ]
  unfold coverTime
  exact iInf_eq_tsum fun m n hmn h v => (h v).imp fun k hk => ⟨hk.1.trans hmn, hk.2⟩

/-! ## The equations over pairs (visited set, position) -/

/-- `h` solves the equations of one step on the pairs (visited set, position) that satisfy `I`, and `I` is preserved. -/
structure IsSol (G : SimpleGraph V) (I : Finset V → V → Prop) (h : Finset V → V → ℝ≥0∞) : Prop where
  bdd : ∃ M : ℝ≥0∞, M ≠ ∞ ∧ ∀ S x, h S x ≤ M
  done : ∀ x, h univ x = 0
  step : ∀ S x, I S x → S ≠ univ → h S x = 1 + ((nbrs G x).card : ℝ≥0∞)⁻¹ * ∑ y ∈ nbrs G x, h (insert y S) y
  inv : ∀ S x, I S x → S ≠ univ → ∀ y ∈ nbrs G x, I (insert y S) y

namespace IsSRW
variable {G : SimpleGraph V} {s : V}

omit [DecidableEq V] [MeasurableSingletonClass V] in
theorem measurable_hist (hX : IsSRW G s P X) (n : ℕ) : Measurable (hist X n) := measurable_pi_lambda _ fun i => hX.meas i.1

omit [DecidableEq V] in
theorem lintegral_hist (hX : IsSRW G s P X) (n : ℕ) (g : (Fin (n + 1) → V) → ℝ≥0∞) :
    ∫⁻ ω, g (hist X n ω) ∂P = ∑ q, g q * P {ω | ∀ i, X i.1 ω = q i} := by
  rw [← lintegral_map (measurable_of_finite g) (hX.measurable_hist n), lintegral_fintype]
  refine sum_congr rfl fun q _ => ?_
  rw [Measure.map_apply (hX.measurable_hist n) (measurableSet_singleton q)]
  congr 2
  ext ω
  exact funext_iff

omit [DecidableEq V] in
theorem lintegral_hist_succ (hX : IsSRW G s P X) (n : ℕ) (g : (Fin (n + 1) → V) → V → ℝ≥0∞) :
    ∫⁻ ω, g (hist X n ω) (X (n + 1) ω) ∂P =
      ∑ q, P {ω | ∀ i, X i.1 ω = q i} *
        (((nbrs G (q (Fin.last n))).card : ℝ≥0∞)⁻¹ * ∑ y ∈ nbrs G (q (Fin.last n)), g q y) := by
  have hm : Measurable fun ω => (hist X n ω, X (n + 1) ω) := (hX.measurable_hist n).prodMk (hX.meas (n + 1))
  have h1 := lintegral_map (μ := P) (measurable_of_finite fun p : (Fin (n + 1) → V) × V => g p.1 p.2) hm
  rw [← h1, lintegral_fintype, Fintype.sum_prod_type]
  refine sum_congr rfl fun q _ => ?_
  have h2 : ∀ y, P.map (fun ω => (hist X n ω, X (n + 1) ω)) {(q, y)} =
      P {ω | ∀ i, X i.1 ω = q i} * stepP G (q (Fin.last n)) y := by
    intro y
    rw [Measure.map_apply hm (measurableSet_singleton _), ← hX.step]
    congr 1
    ext ω
    exact Prod.ext_iff.trans (and_congr_left' funext_iff)
  simp only [h2]
  rw [mul_sum, mul_sum, ← sum_subset (subset_univ (nbrs G (q (Fin.last n))))]
  · refine sum_congr rfl fun y hy => ?_
    rw [stepP, PMF.uniformOfFinset_apply_of_mem _ hy]
    ring
  · intro y _ hy
    rw [stepP, PMF.uniformOfFinset_apply_of_notMem _ hy, mul_zero, mul_zero]

omit [MeasurableSingletonClass V] in
/-- The invariant holds for all histories with positive probability, until all vertices are visited. -/
theorem inv_hist (hX : IsSRW G s P X) {I : Finset V → V → Prop} {h : Finset V → V → ℝ≥0∞} (hh : IsSol G I h) (hs : I {s} s) :
    ∀ (n : ℕ) (q : Fin (n + 1) → V), P {ω | ∀ i, X i.1 ω = q i} ≠ 0 →
      univ.image q = univ ∨ I (univ.image q) (q (Fin.last n))
  | 0, q, hq => by
    right
    have h0 : q 0 = s := by
      by_contra hne
      refine hq (measure_mono_null (fun ω hω => ?_) (ae_iff.1 hX.start))
      exact fun h' => hne ((hω 0).symm.trans h')
    have h1 : univ.image q = {s} := by
      ext v
      rw [mem_image, mem_singleton]
      constructor
      · rintro ⟨i, -, h⟩
        have hi : i = 0 := Fin.ext (by omega)
        rw [← h, hi, h0]
      · intro h
        exact ⟨0, mem_univ _, h0.trans h.symm⟩
    rw [h1]
    exact h0.symm ▸ hs
  | n + 1, q, hq => by
    have e1 : {ω | ∀ i : Fin (n + 2), X i.1 ω = q i} =
        {ω | (∀ i : Fin (n + 1), X i.1 ω = q i.castSucc) ∧ X (n + 1) ω = q (Fin.last (n + 1))} := by
      ext ω
      exact Fin.forall_fin_succ'
    rw [e1, hX.step n (fun i => q i.castSucc)] at hq
    have h1 := inv_hist hX hh hs n (fun i => q i.castSucc) (left_ne_zero_of_mul hq)
    have h2 : q (Fin.last (n + 1)) ∈ nbrs G (q (Fin.last n).castSucc) := by
      by_contra hne
      exact right_ne_zero_of_mul hq (PMF.uniformOfFinset_apply_of_notMem _ hne)
    have h3 : univ.image q = insert (q (Fin.last (n + 1))) (univ.image fun i : Fin (n + 1) => q i.castSucc) := by
      ext v
      simp only [mem_insert, mem_image, mem_univ, true_and, Fin.exists_fin_succ']
      rw [or_comm, eq_comm]
    rw [h3]
    by_cases hu : (univ.image fun i : Fin (n + 1) => q i.castSucc) = univ
    · left; rw [hu]; exact insert_eq_of_mem (mem_univ _)
    · exact Or.inr (hh.inv _ _ (h1.resolve_left hu) hu _ h2)

/-- The expected cover time is the value of a bounded solution of the equations. -/
theorem expected_eq (hX : IsSRW G s P X) {I : Finset V → V → Prop} {h : Finset V → V → ℝ≥0∞} (hh : IsSol G I h)
    (hs : I {s} s) : ∫⁻ ω, coverTime (fun n => X n ω) ∂P = h {s} s := by
  have := hX.prob
  obtain ⟨M, hM, hbd⟩ := hh.bdd
  let a : ℕ → ℝ≥0∞ := fun n => ∫⁻ ω, (if univ.image (hist X n ω) = univ then 0 else 1) ∂P
  let b : ℕ → ℝ≥0∞ := fun n => ∫⁻ ω, h (univ.image (hist X n ω)) (hist X n ω (Fin.last n)) ∂P
  have hE : ∫⁻ ω, coverTime (fun n => X n ω) ∂P = ∑' n, a n := by
    simp only [coverTime_eq_tsum]
    exact lintegral_tsum fun n => ((measurable_of_finite fun q : Fin (n + 1) → V =>
      if univ.image q = univ then (0 : ℝ≥0∞) else 1).comp (hX.measurable_hist n)).aemeasurable
  have hrec : ∀ n, b n = a n + b (n + 1) := by
    intro n
    have e1 : b (n + 1) = ∫⁻ ω, h (insert (X (n + 1) ω) (univ.image (hist X n ω))) (X (n + 1) ω) ∂P := by
      refine lintegral_congr fun ω => ?_
      rw [im_hist_succ]
      rfl
    have e2 : b n = _ := hX.lintegral_hist n fun q => h (univ.image q) (q (Fin.last n))
    have e3 : a n = _ := hX.lintegral_hist n fun q => if univ.image q = univ then 0 else 1
    rw [e1, e2, e3, hX.lintegral_hist_succ n fun q y => h (insert y (univ.image q)) y, ← sum_add_distrib]
    refine sum_congr rfl fun q _ => ?_
    by_cases hq : P {ω | ∀ i, X i.1 ω = q i} = 0
    · simp [hq]
    by_cases hu : univ.image q = univ
    · simp [hu, hh.done]
    · rw [hh.step _ _ ((hX.inv_hist hh hs n q hq).resolve_left hu) hu, if_neg hu]
      ring
  have hb0 : b 0 = h {s} s := by
    have : ∀ᵐ ω ∂P, h (univ.image (hist X 0 ω)) (hist X 0 ω (Fin.last 0)) = h {s} s := by
      filter_upwards [hX.start] with ω hω
      have h1 : hist X 0 ω = fun _ => s := by
        funext i
        have : i.1 = 0 := by omega
        change X i.1 ω = s
        rw [this, hω]
      rw [h1, image_const univ_nonempty]
    calc b 0 = ∫⁻ _, h {s} s ∂P := lintegral_congr_ae this
      _ = h {s} s := by rw [lintegral_const, measure_univ, mul_one]
  have hsum : ∀ n, ∑ k ∈ range n, a k + b n = h {s} s := by
    intro n
    induction n with
    | zero => rw [range_zero, sum_empty, zero_add, hb0]
    | succ n ih => rw [sum_range_succ, add_assoc, ← hrec, ih]
  have hfin : ∑' n, a n ≠ ∞ := by
    refine ne_top_of_le_ne_top (ne_top_of_le_ne_top hM (hbd {s} s)) (ENNReal.tsum_le_of_sum_range_le fun n => ?_)
    rw [← hsum n]
    exact le_self_add
  have hb : ∀ n, b n ≤ M * a n := by
    intro n
    have hm : Measurable fun ω => if univ.image (hist X n ω) = univ then (0 : ℝ≥0∞) else 1 :=
      (measurable_of_finite fun q : Fin (n + 1) → V => if univ.image q = univ then (0 : ℝ≥0∞) else 1).comp
        (hX.measurable_hist n)
    change _ ≤ M * ∫⁻ ω, _ ∂P
    rw [← lintegral_const_mul M hm]
    refine lintegral_mono fun ω => ?_
    dsimp only
    split_ifs with hu
    · rw [hu, hh.done]; exact zero_le
    · rw [mul_one]; exact hbd _ _
  have hlim : Tendsto b atTop (𝓝 0) := by
    have h1 := ENNReal.Tendsto.const_mul (ENNReal.tendsto_atTop_zero_of_tsum_ne_top hfin) (Or.inr hM : (0 : ℝ≥0∞) ≠ 0 ∨ M ≠ ∞)
    rw [mul_zero] at h1
    exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds h1 (fun _ => zero_le) hb
  have h2 := (ENNReal.tendsto_nat_tsum a).add hlim
  simp only [hsum, add_zero] at h2
  rw [hE]
  exact tendsto_nhds_unique h2 tendsto_const_nhds

end IsSRW

end

/-! ## Solutions with real values -/

section
variable {V : Type*} [Fintype V] [DecidableEq V]

/-- A nonnegative real solution of the equations gives a solution in `ℝ≥0∞`. -/
theorem IsSol.of_real {G : SimpleGraph V} {I : Finset V → V → Prop} {F : Finset V → V → ℝ} (h0 : ∀ S x, I S x → 0 ≤ F S x)
    (h1 : ∀ x, F univ x = 0)
    (h2 : ∀ S x, I S x → S ≠ univ → ((nbrs G x).card : ℝ) * F S x = (nbrs G x).card + ∑ y ∈ nbrs G x, F (insert y S) y)
    (h3 : ∀ S x, I S x → S ≠ univ → ∀ y ∈ nbrs G x, I (insert y S) y) : IsSol G I fun S x => ENNReal.ofReal (F S x) where
  bdd := by
    refine ⟨∑ p : Finset V × V, ENNReal.ofReal (F p.1 p.2), ENNReal.sum_ne_top.2 fun _ _ => ENNReal.ofReal_ne_top, fun S x => ?_⟩
    exact single_le_sum (f := fun p : Finset V × V => ENNReal.ofReal (F p.1 p.2)) (fun _ _ => zero_le) (mem_univ (S, x))
  done x := by rw [h1, ENNReal.ofReal_zero]
  inv := h3
  step S x hS hne := by
    have hc : (0 : ℝ) < (nbrs G x).card := Nat.cast_pos.2 (card_pos.2 (nbrs_nonempty G x))
    have hn : ∀ y ∈ nbrs G x, 0 ≤ F (insert y S) y := fun y hy => h0 _ _ (h3 S x hS hne y hy)
    have e1 : F S x = 1 + ((nbrs G x).card : ℝ)⁻¹ * ∑ y ∈ nbrs G x, F (insert y S) y := by
      have := h2 S x hS hne
      field_simp
      linarith
    rw [e1, ENNReal.ofReal_add zero_le_one (mul_nonneg (inv_nonneg.2 hc.le) (sum_nonneg hn)), ENNReal.ofReal_one,
      ENNReal.ofReal_mul (inv_nonneg.2 hc.le), ENNReal.ofReal_inv_of_pos hc, ENNReal.ofReal_natCast, ENNReal.ofReal_sum_of_nonneg hn]

theorem nbrs_eq {G : SimpleGraph V} {x : V} {T : Finset V} (h : ∀ y, G.Adj x y ↔ y ∈ T) (hne : T.Nonempty) : nbrs G x = T := by
  classical
  have h1 : (univ.filter fun y => G.Adj x y) = T := by
    ext y
    simp [h]
  unfold nbrs
  rw [if_pos]
  · convert h1
  · convert hne

end

/-! ## The equation at a vertex with one, two or three neighbours -/

/-- The equation of one step at `x`, multiplied by the degree, for a function of the number of the vertex. -/
def Harm {n : ℕ} (G : SimpleGraph (Fin n)) (g : ℕ → ℝ) (x : Fin n) : Prop :=
  ((nbrs G x).card : ℝ) * g x.1 = (nbrs G x).card + ∑ y ∈ nbrs G x, g y.1

section
variable {n : ℕ} {G : SimpleGraph (Fin n)} {g : ℕ → ℝ} {x : Fin n}

theorem Harm.one {p : ℕ} (hp : p < n) (h : ∀ y, G.Adj x y ↔ y.1 = p) (hg : g x.1 = 1 + g p) : Harm G g x := by
  have e : nbrs G x = {⟨p, hp⟩} := nbrs_eq (fun y => by rw [h, mem_singleton, Fin.ext_iff]) (singleton_nonempty _)
  unfold Harm
  rw [e, card_singleton, sum_singleton, hg]
  push_cast
  ring

theorem Harm.two {p q : ℕ} (hp : p < n) (hq : q < n) (hpq : p ≠ q) (h : ∀ y, G.Adj x y ↔ y.1 = p ∨ y.1 = q)
    (hg : 2 * g x.1 = 2 + g p + g q) : Harm G g x := by
  have hne : (⟨p, hp⟩ : Fin n) ≠ ⟨q, hq⟩ := fun h => hpq (Fin.ext_iff.1 h)
  have e : nbrs G x = {⟨p, hp⟩, ⟨q, hq⟩} :=
    nbrs_eq (fun y => by rw [h, mem_insert, mem_singleton, Fin.ext_iff, Fin.ext_iff]) (insert_nonempty _ _)
  unfold Harm
  rw [e, card_pair hne, sum_pair hne]
  push_cast
  linarith

theorem Harm.three {p q r : ℕ} (hp : p < n) (hq : q < n) (hr : r < n) (hpq : p ≠ q) (hpr : p ≠ r) (hqr : q ≠ r)
    (h : ∀ y, G.Adj x y ↔ y.1 = p ∨ y.1 = q ∨ y.1 = r) (hg : 3 * g x.1 = 3 + g p + g q + g r) : Harm G g x := by
  have hne : (⟨q, hq⟩ : Fin n) ≠ ⟨r, hr⟩ := fun h => hqr (Fin.ext_iff.1 h)
  have hne' : (⟨p, hp⟩ : Fin n) ∉ ({⟨q, hq⟩, ⟨r, hr⟩} : Finset (Fin n)) := by
    rw [mem_insert, mem_singleton, Fin.ext_iff, Fin.ext_iff]
    exact not_or.2 ⟨hpq, hpr⟩
  have e : nbrs G x = {⟨p, hp⟩, ⟨q, hq⟩, ⟨r, hr⟩} :=
    nbrs_eq (fun y => by rw [h, mem_insert, mem_insert, mem_singleton, Fin.ext_iff, Fin.ext_iff, Fin.ext_iff]) (insert_nonempty _ _)
  unfold Harm
  rw [e, card_insert_of_notMem hne', card_pair hne, sum_insert hne', sum_pair hne]
  push_cast
  linarith

end

/-! ## The trees `T_{R,ℓ}` -/

/-- The edges of `T_{R,ℓ}` from the smaller to the larger number. -/
def Edge (R x y : ℕ) : Prop := (x + 1 = y ∧ y ≠ 2 * R + 1) ∨ (x = R ∧ y = 2 * R + 1)

/-- The tree `T_{R,ℓ}`: the centre is `R`, the leg `a_1, …, a_R` is `R - 1, …, 0`, the leg `b_1, …, b_R` is `R + 1, …, 2 R`, and the
leg `c_1, …, c_ℓ` is `2 R + 1, …, 2 R + ℓ`. -/
def spider (R ℓ : ℕ) : SimpleGraph (Fin (2 * R + ℓ + 1)) where
  Adj x y := Edge R x.1 y.1 ∨ Edge R y.1 x.1
  symm := ⟨fun _ _ h => h.symm⟩
  loopless := ⟨fun _ h => by unfold Edge at h; omega⟩

/-- The vertex `a_1`. -/
def vA (R ℓ : ℕ) : Fin (2 * R + ℓ + 1) := ⟨R - 1, by omega⟩

/-- The vertex `b_1`; for `R = 0` the definition is not used. -/
def vB (R ℓ : ℕ) : Fin (2 * R + ℓ + 1) := ⟨min (R + 1) (2 * R), by omega⟩

/-- The start: the end `c_ℓ` of the third leg, or the centre if `ℓ = 0`. -/
def start (R ℓ : ℕ) : Fin (2 * R + ℓ + 1) := ⟨if ℓ = 0 then R else 2 * R + ℓ, by split_ifs <;> omega⟩

/-- The adjacency of the tree (`e = 0`) and of the tree with the edge `a_1 b_1` (`e = 1`). -/
def IsT (R ℓ e : ℕ) (G : SimpleGraph (Fin (2 * R + ℓ + 1))) : Prop := ∀ x y, G.Adj x y ↔
  (((x.1 + 1 = y.1 ∧ y.1 ≠ 2 * R + 1) ∨ (x.1 = R ∧ y.1 = 2 * R + 1)) ∨ ((y.1 + 1 = x.1 ∧ x.1 ≠ 2 * R + 1) ∨ (y.1 = R ∧ x.1 = 2 * R + 1))) ∨
    (e = 1 ∧ ((x.1 + 1 = R ∧ y.1 = R + 1) ∨ (x.1 = R + 1 ∧ y.1 + 1 = R)))

theorem isT_spider (R ℓ : ℕ) : IsT R ℓ 0 (spider R ℓ) := fun x y => by
  change (Edge R x.1 y.1 ∨ Edge R y.1 x.1) ↔ _
  unfold Edge
  omega

theorem isT_edge {R ℓ : ℕ} (hR : 2 ≤ R) : IsT R ℓ 1 (spider R ℓ ⊔ SimpleGraph.edge (vA R ℓ) (vB R ℓ)) := fun x y => by
  have h1 : (vA R ℓ).1 = R - 1 := rfl
  have h2 : (vB R ℓ).1 = R + 1 := by
    change min (R + 1) (2 * R) = R + 1
    omega
  have k : ∀ u w : Fin (2 * R + ℓ + 1), u = w ↔ u.1 = w.1 := fun _ _ => Fin.ext_iff
  have hxy : x ≠ y ↔ x.1 ≠ y.1 := not_congr (k x y)
  rw [SimpleGraph.sup_adj, SimpleGraph.edge_adj, isT_spider R ℓ x y, hxy, k x (vA R ℓ), k y (vB R ℓ), k x (vB R ℓ), k y (vA R ℓ),
    h1, h2]
  omega

/-! ## Functions on the three legs -/

/-- The function on the vertices with the values `a j` at `a_j`, `b j` at `b_j`, `c i` at `c_i`, and `a 0` at the centre. -/
noncomputable def pos (R : ℕ) (a b c : ℕ → ℝ) (x : ℕ) : ℝ :=
  if x ≤ R then a (R - x) else if x ≤ 2 * R then b (x - R) else c (x - 2 * R)

section
variable {R ℓ e : ℕ} {a b c : ℕ → ℝ}

theorem pos_a {x j : ℕ} (h : x + j = R) : pos R a b c x = a j := by
  rw [pos, if_pos (by omega)]
  congr 1
  omega

theorem pos_b {x j : ℕ} (h : x = R + j) (h1 : 1 ≤ j) (h2 : j ≤ R) : pos R a b c x = b j := by
  rw [pos, if_neg (by omega), if_pos (by omega)]
  congr 1
  omega

theorem pos_c {x i : ℕ} (h : x = 2 * R + i) (h1 : 1 ≤ i) : pos R a b c x = c i := by
  rw [pos, if_neg (by omega), if_neg (by omega)]
  congr 1
  omega

/-- The equations of one step at all vertices except `a_R` and `b_R`. -/
structure Eqs (R ℓ e : ℕ) (a b c : ℕ → ℝ) : Prop where
  b0 : b 0 = a 0
  c0 : c 0 = a 0
  am : ∀ j, e ≤ j → j + 2 ≤ R → 2 * a (j + 1) = 2 + a j + a (j + 2)
  bm : ∀ j, e ≤ j → j + 2 ≤ R → 2 * b (j + 1) = 2 + b j + b (j + 2)
  cm : ∀ i, i + 2 ≤ ℓ → 2 * c (i + 1) = 2 + c i + c (i + 2)
  ce : ∀ i, i + 1 = ℓ → c (i + 1) = 1 + c i
  o0 : ℓ = 0 → 2 * a 0 = 2 + a 1 + b 1
  o1 : 0 < ℓ → 3 * a 0 = 3 + a 1 + b 1 + c 1
  a1 : e = 1 → 3 * a 1 = 3 + a 0 + b 1 + a 2
  b1 : e = 1 → 3 * b 1 = 3 + a 0 + a 1 + b 2

theorem Eqs.swap (h : Eqs R ℓ e a b c) : Eqs R ℓ e b a c where
  b0 := h.b0.symm
  c0 := h.c0.trans h.b0.symm
  am := h.bm
  bm := h.am
  cm := h.cm
  ce := h.ce
  o0 hl := by have := h.o0 hl; have := h.b0; linarith
  o1 hl := by have := h.o1 hl; have := h.b0; linarith
  a1 he := by have := h.b1 he; have := h.b0; linarith
  b1 he := by have := h.a1 he; have := h.b0; linarith

/-- The equations on the legs give the equations at the vertices. -/
theorem Eqs.harm (h : Eqs R ℓ e a b c) (hR : 2 ≤ R) (he : e ≤ 1) {G : SimpleGraph (Fin (2 * R + ℓ + 1))} (hG : IsT R ℓ e G)
    (x : Fin (2 * R + ℓ + 1)) (hA : x.1 = 0 → ∀ j, j + 1 = R → a (j + 1) = 1 + a j)
    (hB : x.1 = 2 * R → ∀ j, j + 1 = R → b (j + 1) = 1 + b j) : Harm G (pos R a b c) x := by
  have hx := x.2
  have p0 : pos R a b c R = a 0 := pos_a (by omega)
  rcases lt_trichotomy x.1 R with h1 | h1 | h1
  · -- the first leg
    obtain ⟨j, hj⟩ : ∃ j, x.1 + (j + 1) = R := ⟨R - x.1 - 1, by omega⟩
    by_cases hx0 : x.1 = 0
    · refine Harm.one (p := 1) (by omega) (fun y => (hG x y).trans (by have := y.2; omega)) ?_
      rw [pos_a hj, pos_a (show 1 + j = R by omega)]
      exact hA hx0 j (by omega)
    · by_cases he1 : e = 1 ∧ x.1 + 1 = R
      · refine Harm.three (p := R) (q := R + 1) (r := x.1 - 1) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
          (fun y => (hG x y).trans (by have := y.2; omega)) ?_
        rw [p0, pos_a (show x.1 + 1 = R by omega), pos_b (show R + 1 = R + 1 from rfl) le_rfl (by omega),
          pos_a (show x.1 - 1 + 2 = R by omega)]
        exact h.a1 he1.1
      · refine Harm.two (p := x.1 + 1) (q := x.1 - 1) (by omega) (by omega) (by omega) (fun y => (hG x y).trans (by have := y.2; omega)) ?_
        rw [pos_a hj, pos_a (show x.1 + 1 + j = R by omega), pos_a (show x.1 - 1 + (j + 2) = R by omega)]
        exact h.am j (by omega) (by omega)
  · -- the centre
    have pa : pos R a b c (R - 1) = a 1 := pos_a (by omega)
    have pb : pos R a b c (R + 1) = b 1 := pos_b rfl le_rfl (by omega)
    rcases Nat.eq_zero_or_pos ℓ with hl | hl
    · refine Harm.two (p := R - 1) (q := R + 1) (by omega) (by omega) (by omega) (fun y => (hG x y).trans (by have := y.2; omega)) ?_
      rw [h1, p0, pa, pb]
      exact h.o0 hl
    · refine Harm.three (p := R - 1) (q := R + 1) (r := 2 * R + 1) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
        (fun y => (hG x y).trans (by have := y.2; omega)) ?_
      rw [h1, p0, pa, pb, pos_c rfl le_rfl]
      exact h.o1 hl
  · by_cases h2 : x.1 ≤ 2 * R
    · -- the second leg
      obtain ⟨j, hj⟩ : ∃ j, x.1 = R + (j + 1) := ⟨x.1 - R - 1, by omega⟩
      have pj : pos R a b c (x.1 - 1) = b j := by
        rcases Nat.eq_zero_or_pos j with h0 | h0
        · subst h0
          rw [pos_a (show x.1 - 1 + 0 = R by omega), h.b0]
        · exact pos_b (by omega) h0 (by omega)
      by_cases hx0 : x.1 = 2 * R
      · refine Harm.one (p := x.1 - 1) (by omega) (fun y => (hG x y).trans (by have := y.2; omega)) ?_
        rw [pj, pos_b hj (by omega) (by omega)]
        exact hB hx0 j (by omega)
      · by_cases he1 : e = 1 ∧ x.1 = R + 1
        · refine Harm.three (p := R) (q := R - 1) (r := x.1 + 1) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
            (fun y => (hG x y).trans (by have := y.2; omega)) ?_
          rw [p0, pos_b he1.2 le_rfl (by omega), pos_a (show R - 1 + 1 = R by omega),
            pos_b (show x.1 + 1 = R + 2 by omega) (by omega) (by omega)]
          exact h.b1 he1.1
        · refine Harm.two (p := x.1 - 1) (q := x.1 + 1) (by omega) (by omega) (by omega) (fun y => (hG x y).trans (by have := y.2; omega)) ?_
          rw [pj, pos_b hj (by omega) (by omega), pos_b (show x.1 + 1 = R + (j + 2) by omega) (by omega) (by omega)]
          exact h.bm j (by omega) (by omega)
    · -- the third leg
      obtain ⟨i, hi⟩ : ∃ i, x.1 = 2 * R + (i + 1) := ⟨x.1 - 2 * R - 1, by omega⟩
      obtain ⟨p, hp⟩ : ∃ p, p = if i = 0 then R else 2 * R + i := ⟨_, rfl⟩
      have pi : pos R a b c p = c i := by
        by_cases h0 : i = 0
        · rw [if_pos h0] at hp
          rw [hp, p0, h0, h.c0]
        · rw [if_neg h0] at hp
          exact pos_c hp (by omega)
      have hp' : (i = 0 ∧ p = R) ∨ (0 < i ∧ p = 2 * R + i) := by
        by_cases h0 : i = 0
        · rw [if_pos h0] at hp; exact Or.inl ⟨h0, hp⟩
        · rw [if_neg h0] at hp; exact Or.inr ⟨by omega, hp⟩
      by_cases hl : i + 1 = ℓ
      · refine Harm.one (p := p) (by omega) (fun y => (hG x y).trans (by have := y.2; omega)) ?_
        rw [pi, pos_c hi (by omega)]
        exact h.ce i hl
      · refine Harm.two (p := p) (q := x.1 + 1) (by omega) (by omega) (by omega) (fun y => (hG x y).trans (by have := y.2; omega)) ?_
        rw [pi, pos_c hi (by omega), pos_c (show x.1 + 1 = 2 * R + (i + 2) by omega) (by omega)]
        exact h.cm i (by omega)

end

/-! ## The visited sets -/

/-- If the vertex `v` has been visited in a walk from `start R ℓ`, then `w` has been visited too. -/
def Forced (R v w : ℕ) : Prop :=
  (2 * R < v ∧ v ≤ w) ∨ (v ≤ 2 * R ∧ (2 * R < w ∨ w = R ∨ (v < R ∧ v ≤ w ∧ w < R) ∨ (R < v ∧ R < w ∧ w ≤ v)))

/-- The property of the pairs (visited set, position) that is preserved by the walk. -/
def Inv {R ℓ : ℕ} (S : Finset (Fin (2 * R + ℓ + 1))) (x : Fin (2 * R + ℓ + 1)) : Prop :=
  x ∈ S ∧ ∀ v ∈ S, ∀ w : Fin (2 * R + ℓ + 1), Forced R v.1 w.1 → w ∈ S

section
variable {R ℓ e : ℕ}

theorem inv_start : Inv {start R ℓ} (start R ℓ) := by
  refine ⟨mem_singleton_self _, fun v hv w hw => ?_⟩
  rw [mem_singleton] at hv ⊢
  subst hv
  have hw' := w.2
  have h1 : (start R ℓ).1 = if ℓ = 0 then R else 2 * R + ℓ := rfl
  refine Fin.ext ?_
  unfold Forced at hw
  rw [h1] at hw ⊢
  split_ifs at hw ⊢ <;> omega

theorem inv_insert {G : SimpleGraph (Fin (2 * R + ℓ + 1))} (hG : IsT R ℓ e G) {S : Finset (Fin (2 * R + ℓ + 1))}
    {x y : Fin (2 * R + ℓ + 1)} (h : Inv S x) (hxy : G.Adj x y) : Inv (insert y S) y := by
  refine ⟨mem_insert_self y S, fun v hv w hw => ?_⟩
  rcases mem_insert.1 hv with rfl | hv
  · have h1 := (hG x v).1 hxy
    have h2 : w.1 = v.1 ∨ Forced R x.1 w.1 := by
      unfold Forced at hw ⊢
      omega
    rcases h2 with h2 | h2
    · exact mem_insert.2 (Or.inl (Fin.ext h2))
    · exact mem_insert_of_mem (h.2 x h.1 w h2)
  · exact mem_insert_of_mem (h.2 v hv w hw)

/-- The end `a_R`. -/
def eA (R ℓ : ℕ) : Fin (2 * R + ℓ + 1) := ⟨0, by omega⟩

/-- The end `b_R`. -/
def eB (R ℓ : ℕ) : Fin (2 * R + ℓ + 1) := ⟨2 * R, by omega⟩

theorem Inv.eq_univ {S : Finset (Fin (2 * R + ℓ + 1))} {x : Fin (2 * R + ℓ + 1)} (h : Inv S x) (h1 : eA R ℓ ∈ S)
    (h2 : eB R ℓ ∈ S) : S = univ := by
  refine eq_univ_iff_forall.2 fun w => ?_
  have e1 : (eA R ℓ).1 = 0 := rfl
  have e2 : (eB R ℓ).1 = 2 * R := rfl
  have : Forced R (eA R ℓ).1 w.1 ∨ Forced R (eB R ℓ).1 w.1 := by
    unfold Forced
    rw [e1, e2]
    omega
  rcases this with h3 | h3
  · exact h.2 _ h1 w h3
  · exact h.2 _ h2 w h3

/-- The expected remaining time: until an end is reached, `p` on the first two legs and `q` on the third leg, and then the time `u R`
to the other end; if only `b_R` is not yet visited, `u`, `w`, `q'` on the three legs, and the mirror image if only `a_R` is not
yet visited. -/
noncomputable def solT (R ℓ : ℕ) (p q u w q' : ℕ → ℝ) (S : Finset (Fin (2 * R + ℓ + 1))) (x : Fin (2 * R + ℓ + 1)) : ℝ :=
  if eA R ℓ ∈ S then (if eB R ℓ ∈ S then 0 else pos R u w q' x.1)
  else if eB R ℓ ∈ S then pos R w u q' x.1 else pos R p p q x.1 + u R

theorem pos_nonneg {a b c : ℕ → ℝ} (ha : ∀ j ≤ R, 0 ≤ a j) (hb : ∀ j ≤ R, 0 ≤ b j) (hc : ∀ i ≤ ℓ, 0 ≤ c i)
    (x : Fin (2 * R + ℓ + 1)) : 0 ≤ pos R a b c x.1 := by
  have := x.2
  unfold pos
  split_ifs
  · exact ha _ (by omega)
  · exact hb _ (by omega)
  · exact hc _ (by omega)

/-- The expected cover time from solutions of the equations on the legs. -/
theorem tcov_eq {p q u w q' : ℕ → ℝ} (hR : 2 ≤ R) (he : e ≤ 1) {G : SimpleGraph (Fin (2 * R + ℓ + 1))} (hG : IsT R ℓ e G)
    (h1 : Eqs R ℓ e p p q) (hp : p R = 0) (h2 : Eqs R ℓ e u w q') (hw : w R = 0) (hu : ∀ j, j + 1 = R → u (j + 1) = 1 + u j)
    (np : ∀ j ≤ R, 0 ≤ p j) (nq : ∀ i ≤ ℓ, 0 ≤ q i) (nu : ∀ j ≤ R, 0 ≤ u j) (nw : ∀ j ≤ R, 0 ≤ w j) (nq' : ∀ i ≤ ℓ, 0 ≤ q' i) :
    tcov G (start R ℓ) = ENNReal.ofReal (q ℓ + u R) := by
  have vA0 : (eA R ℓ).1 = 0 := rfl
  have vB0 : (eB R ℓ).1 = 2 * R := rfl
  have hAB : eA R ℓ ≠ eB R ℓ := fun h => by have := Fin.ext_iff.1 h; omega
  have atA : ∀ a b c : ℕ → ℝ, pos R a b c (eA R ℓ).1 = a R := fun a b c => pos_a (by omega)
  have atB : ∀ a b c : ℕ → ℝ, pos R a b c (eB R ℓ).1 = b R := fun a b c => pos_b (by omega) (by omega) le_rfl
  have hadj : ∀ x y, y ∈ nbrs G x → G.Adj x y := by
    intro x y hy
    have : ∃ z, G.Adj x z := by
      have hx := x.2
      by_cases h : x.1 < R
      · exact ⟨⟨x.1 + 1, by omega⟩, (hG _ _).2 (by dsimp only; omega)⟩
      · by_cases h' : x.1 = 2 * R + 1
        · exact ⟨⟨R, by omega⟩, (hG _ _).2 (by dsimp only; omega)⟩
        · exact ⟨⟨x.1 - 1, by omega⟩, (hG _ _).2 (by dsimp only; omega)⟩
    obtain ⟨z, hz⟩ := this
    classical
    have e1 : nbrs G x = univ.filter fun y => G.Adj x y :=
      nbrs_eq (fun y => by simp) ⟨z, mem_filter.2 ⟨mem_univ z, hz⟩⟩
    rw [e1] at hy
    exact (mem_filter.1 hy).2
  have hsol : IsSol G Inv fun S x => ENNReal.ofReal (solT R ℓ p q u w q' S x) := by
    refine IsSol.of_real (fun S x _ => ?_) (fun x => ?_) (fun S x hS hne => ?_) fun S x hS _ y hy => inv_insert hG hS (hadj x y hy)
    · unfold solT
      split_ifs
      · exact le_rfl
      · exact pos_nonneg nu nw nq' x
      · exact pos_nonneg nw nu nq' x
      · exact add_nonneg (pos_nonneg np np nq x) (nu R le_rfl)
    · unfold solT
      rw [if_pos (mem_univ _), if_pos (mem_univ _)]
    · have key : ∀ (g : ℕ → ℝ) (k : ℝ), Harm G g x → solT R ℓ p q u w q' S x = g x.1 + k →
          (∀ y, solT R ℓ p q u w q' (insert y S) y = g y.1 + k) →
          ((nbrs G x).card : ℝ) * solT R ℓ p q u w q' S x =
            (nbrs G x).card + ∑ y ∈ nbrs G x, solT R ℓ p q u w q' (insert y S) y := by
        intro g k k1 k2 k3
        rw [k2, sum_congr rfl fun y _ => k3 y, sum_add_distrib, sum_const, nsmul_eq_mul, mul_add, k1]
        ring
      have hx := hS.1
      by_cases hA : eA R ℓ ∈ S <;> by_cases hB : eB R ℓ ∈ S
      · exact absurd (hS.eq_univ hA hB) hne
      · refine key (pos R u w q') 0 (h2.harm hR he hG x (fun _ => hu) fun h => ?_) ?_ fun y => ?_
        · exact absurd ((Fin.ext h : x = eB R ℓ) ▸ hx) hB
        · unfold solT
          rw [if_pos hA, if_neg hB, add_zero]
        · unfold solT
          rw [if_pos (mem_insert_of_mem hA), add_zero]
          by_cases hy : y = eB R ℓ
          · rw [hy, if_pos (mem_insert_self _ _), atB, hw]
          · rw [if_neg fun h => (mem_insert.1 h).elim (fun h => hy h.symm) hB]
      · refine key (pos R w u q') 0 (h2.swap.harm hR he hG x (fun h => ?_) fun _ => hu) ?_ fun y => ?_
        · exact absurd ((Fin.ext h : x = eA R ℓ) ▸ hx) hA
        · unfold solT
          rw [if_neg hA, if_pos hB, add_zero]
        · unfold solT
          rw [if_pos (mem_insert_of_mem hB), if_pos (mem_insert_of_mem hB), add_zero]
          by_cases hy : y = eA R ℓ
          · rw [hy, if_pos (mem_insert_self _ _), atA, hw]
          · rw [if_neg fun h => (mem_insert.1 h).elim (fun h => hy h.symm) hA]
      · refine key (pos R p p q) (u R) (h1.harm hR he hG x (fun h => ?_) fun h => ?_) ?_ fun y => ?_
        · exact absurd ((Fin.ext h : x = eA R ℓ) ▸ hx) hA
        · exact absurd ((Fin.ext h : x = eB R ℓ) ▸ hx) hB
        · unfold solT
          rw [if_neg hA, if_neg hB]
        · unfold solT
          by_cases hy : y = eA R ℓ
          · rw [hy, if_pos (mem_insert_self _ _), if_neg fun h => (mem_insert.1 h).elim (fun h => hAB h.symm) hB, atA, atA, hp, zero_add]
          · rw [if_neg fun h => (mem_insert.1 h).elim (fun h => hy h.symm) hA]
            by_cases hy' : y = eB R ℓ
            · rw [hy', if_pos (mem_insert_self _ _), atB, atB, hp, zero_add]
            · rw [if_neg fun h => (mem_insert.1 h).elim (fun h => hy' h.symm) hB]
  have hstart : solT R ℓ p q u w q' {start R ℓ} (start R ℓ) = q ℓ + u R := by
    have v0 : (start R ℓ).1 = if ℓ = 0 then R else 2 * R + ℓ := rfl
    have n1 : eA R ℓ ∉ ({start R ℓ} : Finset _) := by
      rw [mem_singleton, Fin.ext_iff, v0]
      split_ifs <;> omega
    have n2 : eB R ℓ ∉ ({start R ℓ} : Finset _) := by
      rw [mem_singleton, Fin.ext_iff, v0]
      split_ifs <;> omega
    unfold solT
    rw [if_neg n1, if_neg n2, v0]
    by_cases hl : ℓ = 0
    · rw [if_pos hl, pos_a (show R + 0 = R from rfl), hl, h1.c0]
    · rw [if_neg hl, pos_c rfl (by omega)]
  unfold tcov
  rw [(isSRW_srw G (start R ℓ)).expected_eq hsol inv_start, hstart]

end

/-! ## Theorem 1 -/

section
variable {R ℓ : ℕ}

theorem leg_nonneg {k : ℝ} (hk : 0 ≤ k) : ∀ i ≤ ℓ, 0 ≤ k + (i : ℝ) * (2 * ℓ - i) := by
  intro i hi
  have h1 : (i : ℝ) ≤ ℓ := Nat.cast_le.2 hi
  have h2 : (0 : ℝ) ≤ i := Nat.cast_nonneg i
  exact add_nonneg hk (mul_nonneg h2 (by linarith))

/-- Theorem 1, the tree: the expected cover time from the end of the third leg is `ℓ² + 3 ℓ R + 5 R²`. -/
theorem tcov_spider (hR : 2 ≤ R) : tcov (spider R ℓ) (start R ℓ) = ((ℓ ^ 2 + 3 * ℓ * R + 5 * R ^ 2 : ℕ) : ℝ≥0∞) := by
  have r0 : (0 : ℝ) ≤ R := Nat.cast_nonneg R
  have l0 : (0 : ℝ) ≤ ℓ := Nat.cast_nonneg ℓ
  have hj : ∀ j ≤ R, (0 : ℝ) ≤ j ∧ (j : ℝ) ≤ R := fun j hj => ⟨Nat.cast_nonneg j, Nat.cast_le.2 hj⟩
  have hc : ∀ (k : ℝ) (i : ℕ), i + 1 = ℓ → k + ((i + 1 : ℕ) : ℝ) * (2 * ℓ - (i + 1 : ℕ)) = 1 + (k + (i : ℝ) * (2 * ℓ - i)) := by
    intro k i hi
    rw [← hi]; push_cast; ring
  rw [tcov_eq (e := 0) (p := fun j => (R - j) * (R + ℓ + j)) (q := fun i => R * (R + ℓ) + i * (2 * ℓ - i))
    (u := fun j => R * (3 * R + 2 * ℓ) + j * (2 * R - j)) (w := fun j => (R - j) * (3 * R + 2 * ℓ + j))
    (q' := fun i => R * (3 * R + 2 * ℓ) + i * (2 * ℓ - i)) hR (Nat.zero_le _) (isT_spider R ℓ)]
  · rw [← ENNReal.ofReal_natCast]
    congr 1
    push_cast
    ring
  · constructor
    · rfl
    · push_cast; ring
    · intro j _ _; push_cast; ring
    · intro j _ _; push_cast; ring
    · intro i _; push_cast; ring
    · exact hc _
    · intro h; subst h; push_cast; ring
    · intro _; push_cast; ring
    · intro h; omega
    · intro h; omega
  · ring
  · constructor
    · push_cast; ring
    · push_cast; ring
    · intro j _ _; push_cast; ring
    · intro j _ _; push_cast; ring
    · intro i _; push_cast; ring
    · exact hc _
    · intro h; subst h; push_cast; ring
    · intro _; push_cast; ring
    · intro h; omega
    · intro h; omega
  · ring
  · intro j hj; rw [← hj]; push_cast; ring
  · intro j h; obtain ⟨h1, h2⟩ := hj j h; exact mul_nonneg (by linarith) (by linarith)
  · exact leg_nonneg (by positivity)
  · intro j h; obtain ⟨h1, h2⟩ := hj j h; exact add_nonneg (by positivity) (mul_nonneg h1 (by linarith))
  · intro j h; obtain ⟨h1, h2⟩ := hj j h; exact mul_nonneg (by linarith) (by linarith)
  · exact leg_nonneg (by positivity)

/-- Theorem 1, the tree with the added edge. -/
theorem tcov_spider_edge (hR : 2 ≤ R) : tcov (spider R ℓ ⊔ SimpleGraph.edge (vA R ℓ) (vB R ℓ)) (start R ℓ) =
    ENNReal.ofReal (ℓ ^ 2 + 3 * ℓ * R + 5 * R ^ 2 + (R - 7 - 4 * ℓ) / 3) := by
  have r2 : (2 : ℝ) ≤ R := by exact_mod_cast hR
  have l0 : (0 : ℝ) ≤ ℓ := Nat.cast_nonneg ℓ
  have hj : ∀ j ≤ R, (0 : ℝ) ≤ j ∧ (j : ℝ) ≤ R := fun j hj => ⟨Nat.cast_nonneg j, Nat.cast_le.2 hj⟩
  have hc : ∀ (k : ℝ) (i : ℕ), i + 1 = ℓ → k + ((i + 1 : ℕ) : ℝ) * (2 * ℓ - (i + 1 : ℕ)) = 1 + (k + (i : ℝ) * (2 * ℓ - i)) := by
    intro k i hi
    rw [← hi]; push_cast; ring
  obtain ⟨E, hE⟩ : ∃ E : ℝ, E = (R - 1) * (3 * R + 2 * ℓ + 3) := ⟨_, rfl⟩
  have hE0 : 0 ≤ E := by rw [hE]; exact mul_nonneg (by linarith) (by linarith)
  have hk0 : (0 : ℝ) ≤ R * (R + ℓ + 1) - 1 := by nlinarith
  have hk1 : (0 : ℝ) ≤ E + (2 * R + 4 * ℓ + 4) / 3 := by positivity
  have hR0 : R ≠ 0 := by omega
  rw [tcov_eq (e := 1) (p := fun j => if j = 0 then R * (R + ℓ + 1) - 1 else (R - j) * (R + ℓ + 1 + j))
    (q := fun i => R * (R + ℓ + 1) - 1 + i * (2 * ℓ - i))
    (u := fun j => if j = 0 then E + (2 * R + 4 * ℓ + 4) / 3 else E + (4 * R + 2 * ℓ + 2) / 3 + (j - 1) * (2 * R - 1 - j))
    (w := fun j => if j = 0 then E + (2 * R + 4 * ℓ + 4) / 3 else (R - j) * (3 * R + 2 * ℓ + 2 + j))
    (q' := fun i => E + (2 * R + 4 * ℓ + 4) / 3 + i * (2 * ℓ - i)) hR le_rfl (isT_edge hR)]
  · congr 1
    rw [if_neg hR0, hE]
    ring
  · constructor
    · rfl
    · simp
    · intro j h1 _
      simp only [show j ≠ 0 by omega, Nat.add_eq_zero_iff, false_and, if_false]
      push_cast; ring
    · intro j h1 _
      simp only [show j ≠ 0 by omega, Nat.add_eq_zero_iff, false_and, if_false]
      push_cast; ring
    · intro i _; push_cast; ring
    · exact hc _
    · intro h; subst h; simp; ring
    · intro _; simp; ring
    · intro _; simp; ring
    · intro _; simp; ring
  · rw [if_neg hR0]; ring
  · constructor
    · rfl
    · simp
    · intro j h1 _
      simp only [show j ≠ 0 by omega, Nat.add_eq_zero_iff, false_and, if_false]
      push_cast; ring
    · intro j h1 _
      simp only [show j ≠ 0 by omega, Nat.add_eq_zero_iff, false_and, if_false]
      push_cast; ring
    · intro i _; push_cast; ring
    · exact hc _
    · intro h; subst h; simp; rw [hE]; ring
    · intro _; simp; rw [hE]; ring
    · intro _; simp; rw [hE]; ring
    · intro _; simp; rw [hE]; ring
  · rw [if_neg hR0]; ring
  · intro j hj
    rw [if_neg (by omega), if_neg (by omega), ← hj]
    push_cast; ring
  · intro j h
    obtain ⟨h1, h2⟩ := hj j h
    split_ifs
    · exact hk0
    · exact mul_nonneg (by linarith) (by linarith)
  · exact leg_nonneg hk0
  · intro j h
    obtain ⟨h1, h2⟩ := hj j h
    split_ifs with h0
    · exact hk1
    · have : (1 : ℝ) ≤ j := by exact_mod_cast Nat.one_le_iff_ne_zero.2 h0
      exact add_nonneg (by positivity) (mul_nonneg (by linarith) (by linarith))
  · intro j h
    obtain ⟨h1, h2⟩ := hj j h
    split_ifs
    · exact hk1
    · exact mul_nonneg (by linarith) (by linarith)
  · exact leg_nonneg hk1

theorem value_nonneg (hR : 2 ≤ R) : (0 : ℝ) ≤ ℓ ^ 2 + 3 * ℓ * R + 5 * R ^ 2 + (R - 7 - 4 * ℓ) / 3 := by
  have r2 : (2 : ℝ) ≤ R := by exact_mod_cast hR
  have l0 : (0 : ℝ) ≤ ℓ := Nat.cast_nonneg ℓ
  nlinarith [mul_nonneg l0 (sub_nonneg.2 r2)]

/-- Theorem 1, the difference of the two expected cover times. -/
theorem tcov_diff (hR : 2 ≤ R) : (tcov (spider R ℓ ⊔ SimpleGraph.edge (vA R ℓ) (vB R ℓ)) (start R ℓ)).toReal -
    (tcov (spider R ℓ) (start R ℓ)).toReal = ((R : ℝ) - 7 - 4 * ℓ) / 3 := by
  rw [tcov_spider hR, tcov_spider_edge hR, ENNReal.toReal_ofReal (value_nonneg hR), ENNReal.toReal_natCast]
  push_cast
  ring

/-- The two expected cover times are equal exactly for `R = 4 ℓ + 7`. -/
theorem tcov_eq_iff (hR : 2 ≤ R) : tcov (spider R ℓ ⊔ SimpleGraph.edge (vA R ℓ) (vB R ℓ)) (start R ℓ) =
    tcov (spider R ℓ) (start R ℓ) ↔ R = 4 * ℓ + 7 := by
  have hd := tcov_diff (ℓ := ℓ) hR
  constructor
  · intro h
    rw [h, sub_self] at hd
    have : (R : ℝ) = 4 * ℓ + 7 := by linarith
    exact_mod_cast this
  · intro h
    have h1 : (R : ℝ) = 4 * ℓ + 7 := by exact_mod_cast h
    refine (ENNReal.toReal_eq_toReal_iff' ?_ ?_).1 ?_
    · rw [tcov_spider_edge hR]; exact ENNReal.ofReal_ne_top
    · rw [tcov_spider hR]; exact ENNReal.natCast_ne_top _
    · rw [h1] at hd
      linarith

theorem spider_connected (R ℓ : ℕ) : (spider R ℓ).Connected := by
  have hG := isT_spider R ℓ
  have key : ∀ (k : ℕ) (x : Fin (2 * R + ℓ + 1)), (x.1 ≤ R → R - x.1 ≤ k) → (R < x.1 → x.1 ≤ 2 * R → x.1 - R ≤ k) →
      (2 * R < x.1 → x.1 - 2 * R ≤ k) → (spider R ℓ).Reachable x ⟨R, by omega⟩ := by
    intro k
    induction k with
    | zero =>
      intro x h1 h2 h3
      have : x = ⟨R, by omega⟩ := Fin.ext (by dsimp only; omega)
      rw [this]
    | succ k ih =>
      intro x h1 h2 h3
      have hx := x.2
      rcases lt_trichotomy x.1 R with h | h | h
      · refine SimpleGraph.Reachable.trans (SimpleGraph.Adj.reachable ((hG x ⟨x.1 + 1, by omega⟩).2 (by dsimp only; omega))) (ih _ ?_ ?_ ?_) <;>
          dsimp only <;> omega
      · have : x = ⟨R, by omega⟩ := Fin.ext h
        rw [this]
      · by_cases h' : x.1 = 2 * R + 1
        · exact SimpleGraph.Adj.reachable ((hG x ⟨R, by omega⟩).2 (by dsimp only; omega))
        · refine SimpleGraph.Reachable.trans (SimpleGraph.Adj.reachable ((hG x ⟨x.1 - 1, by omega⟩).2 (by dsimp only; omega))) (ih _ ?_ ?_ ?_) <;>
            dsimp only <;> omega
  have : Nonempty (Fin (2 * R + ℓ + 1)) := ⟨⟨0, by omega⟩⟩
  have hr : ∀ x, (spider R ℓ).Reachable x ⟨R, by omega⟩ := fun x =>
    key (2 * R + ℓ) x (fun _ => by omega) (fun _ _ => by omega) fun _ => by have := x.2; omega
  exact ⟨fun x y => (hr x).trans (hr y).symm⟩

theorem vA_ne_vB (hR : 2 ≤ R) : vA R ℓ ≠ vB R ℓ := fun h => by
  have : R - 1 = min (R + 1) (2 * R) := Fin.ext_iff.1 h
  omega

theorem not_adj_vA_vB (hR : 2 ≤ R) : ¬ (spider R ℓ).Adj (vA R ℓ) (vB R ℓ) := fun h => by
  have h1 := (isT_spider R ℓ _ _).1 h
  have h2 : (vA R ℓ).1 = R - 1 := rfl
  have h3 : (vB R ℓ).1 = min (R + 1) (2 * R) := rfl
  omega

end

/-- A counterexample to Conjecture 6.2 with `n` vertices: a connected graph `G`, two different nonadjacent vertices `u`, `v` and a
start `s` such that the edge `u v` does not change the expected cover time from `s`. -/
def Counterexample (n : ℕ) : Prop := ∃ G : SimpleGraph (Fin n), G.Connected ∧ ∃ u v, u ≠ v ∧ ¬ G.Adj u v ∧
  ∃ s, tcov (G ⊔ SimpleGraph.edge u v) s = tcov G s

/-- For every `ℓ` there is a counterexample with `9 ℓ + 15` vertices. -/
theorem counterexample (ℓ : ℕ) : Counterexample (9 * ℓ + 15) := by
  have h : Counterexample (2 * (4 * ℓ + 7) + ℓ + 1) :=
    ⟨spider (4 * ℓ + 7) ℓ, spider_connected _ _, vA _ _, vB _ _, vA_ne_vB (by omega), not_adj_vA_vB (by omega), start _ _,
      (tcov_eq_iff (by omega)).2 rfl⟩
  have e : 2 * (4 * ℓ + 7) + ℓ + 1 = 9 * ℓ + 15 := by ring
  rwa [e] at h

/-- There are counterexamples to Conjecture 6.2 with arbitrarily many vertices. -/
theorem infinitely_many_counterexamples (N : ℕ) : ∃ n > N, Counterexample n := ⟨9 * N + 15, by omega, counterexample N⟩

/-- Conjecture 6.2 is false. -/
theorem not_conjecture_6_2 : ¬ Conjecture62 := fun h => by
  obtain ⟨G, h1, u, v, h2, h3, s, h4⟩ := counterexample 0
  exact h _ G h1 u v h2 h3 s h4

end CoverTimeFamily

#print axioms CoverTimeFamily.isSRW_srw
#print axioms CoverTimeFamily.tcov_spider
#print axioms CoverTimeFamily.tcov_spider_edge
#print axioms CoverTimeFamily.tcov_diff
#print axioms CoverTimeFamily.tcov_eq_iff
#print axioms CoverTimeFamily.infinitely_many_counterexamples
#print axioms CoverTimeFamily.not_conjecture_6_2
