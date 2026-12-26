import Mathlib.Combinatorics.SimpleGraph.Hasse
import Mathlib.Combinatorics.SimpleGraph.Operations
import Mathlib.Probability.Distributions.Uniform
import Mathlib.Probability.Kernel.IonescuTulcea.Traj
import Mathlib.Tactic

/-!
# Adding an edge can leave the cover time unchanged

- `srw G s`: the law of simple random walk on a finite graph `G` with start `s`, a probability measure on the sequences of
  vertices. `isSRW_srw` shows that it has the right finite-dimensional probabilities.
- `tcov G s`: the expected value of the first time at which every vertex has been visited.
- `path_tcov`, `edge_tcov`: the values for the path with 15 vertices, and for this path with one added edge that joins the two
  neighbours of the middle vertex.
- `iSup_tcov_path`, `iSup_tcov_edge`: the maximum over the starts is 245 for both graphs, so two conjectures of Si
  (arXiv:2608.27474, Conjectures 6.2 and 6.3) are false: `not_conjecture_6_2`, `not_conjecture_6_3`.
-/

namespace CoverTime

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

/-- Conjecture 6.3: adding a missing edge changes the maximum of the expected cover time over the starts. -/
def Conjecture63 : Prop := ∀ (n : ℕ) (G : SimpleGraph (Fin n)), G.Connected → ∀ u v, u ≠ v → ¬ G.Adj u v →
  ⨆ s, tcov (G ⊔ SimpleGraph.edge u v) s ≠ ⨆ s, tcov G s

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

/-! ## The two graphs with 15 vertices -/

/-- The path with the vertices `0, …, 14`. -/
abbrev path15 : SimpleGraph (Fin 15) := SimpleGraph.pathGraph 15

/-- The path with the added edge `{6, 8}`. -/
abbrev edge15 : SimpleGraph (Fin 15) := path15 ⊔ SimpleGraph.edge 6 8

/-- The neighbours in the path. -/
def nb0 (x : Fin 15) : Finset (Fin 15) := univ.filter fun y => x.1 + 1 = y.1 ∨ y.1 + 1 = x.1

/-- The neighbours in the path with the added edge. -/
def nb1 (x : Fin 15) : Finset (Fin 15) :=
  univ.filter fun y => (x.1 + 1 = y.1 ∨ y.1 + 1 = x.1) ∨ (x.1 = 6 ∧ y.1 = 8) ∨ (x.1 = 8 ∧ y.1 = 6)

theorem nbrs_eq {G : SimpleGraph (Fin 15)} {nb : Fin 15 → Finset (Fin 15)} (h : ∀ x y, G.Adj x y ↔ y ∈ nb x)
    (hne : ∀ x, (nb x).Nonempty) (x : Fin 15) : nbrs G x = nb x := by
  classical
  have h1 : (univ.filter fun y => G.Adj x y) = nb x := by
    ext y
    simp [h]
  unfold nbrs
  rw [if_pos]
  · convert h1
  · convert hne x

theorem nbrs_path (x : Fin 15) : nbrs path15 x = nb0 x :=
  nbrs_eq (fun x y => by simp [nb0, SimpleGraph.pathGraph_adj]) (by decide) x

theorem nbrs_edge (x : Fin 15) : nbrs edge15 x = nb1 x := by
  refine nbrs_eq (fun x y => ?_) (by decide) x
  rw [SimpleGraph.sup_adj, SimpleGraph.pathGraph_adj, SimpleGraph.edge_adj]
  simp only [nb1, mem_filter, mem_univ, true_and, Fin.ext_iff, ne_eq]
  have e6 : ((6 : Fin 15) : ℕ) = 6 := rfl
  have e8 : ((8 : Fin 15) : ℕ) = 8 := rfl
  rw [e6, e8]
  omega

/-- 28 times the expected remaining time for the path. The rows belong to the triples (0 is visited, 14 is visited, 7 is visited)
in the order (no, no, no), (no, no, yes), …, (yes, yes, yes), the columns to the positions `0, …, 14`. -/
def table0 : List (List ℕ) := [
   [5880, 5852, 6160, 6412, 6608, 6748, 6832, 6860, 6832, 6748, 6608, 6412, 6160, 5852, 5880],
   [5880, 5852, 6160, 6412, 6608, 6748, 6832, 6860, 6832, 6748, 6608, 6412, 6160, 5852, 5880],
   [1960, 1932, 2436, 2884, 3276, 3612, 3892, 4214, 4480, 4788, 5040, 5236, 5376, 5460, 5488],
   [784, 756, 1456, 2100, 2688, 3220, 3696, 4116, 4480, 4788, 5040, 5236, 5376, 5460, 5488],
   [5488, 5460, 5376, 5236, 5040, 4788, 4480, 4214, 3892, 3612, 3276, 2884, 2436, 1932, 1960],
   [5488, 5460, 5376, 5236, 5040, 4788, 4480, 4116, 3696, 3220, 2688, 2100, 1456, 756, 784],
   [1372, 1344, 1260, 1120, 924, 672, 364, 392, 364, 672, 924, 1120, 1260, 1344, 1372],
   [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]]

/-- The same for the path with the added edge. -/
def table1 : List (List ℕ) := [
   [5800, 5772, 6098, 6368, 6582, 6740, 6842, 6870, 6842, 6740, 6582, 6368, 6098, 5772, 5800],
   [5740, 5712, 6048, 6328, 6552, 6720, 6832, 6860, 6832, 6720, 6552, 6328, 6048, 5712, 5740],
   [2030, 2002, 2548, 3038, 3472, 3850, 4172, 4305, 4382, 4690, 4942, 5138, 5278, 5362, 5390],
   [840, 812, 1568, 2268, 2912, 3500, 4032, 4200, 4312, 4620, 4872, 5068, 5208, 5292, 5320],
   [5390, 5362, 5278, 5138, 4942, 4690, 4382, 4305, 4172, 3850, 3472, 3038, 2548, 2002, 2030],
   [5320, 5292, 5208, 5068, 4872, 4620, 4312, 4200, 4032, 3500, 2912, 2268, 1568, 812, 840],
   [1400, 1372, 1288, 1148, 952, 700, 392, 420, 392, 700, 952, 1148, 1288, 1372, 1400],
   [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]]

/-- The entry of a table. -/
def entry (T : List (List ℕ)) (a b c : Bool) (x : Fin 15) : ℕ :=
  (T.getD (4 * a.toNat + 2 * b.toNat + c.toNat) []).getD x.1 0

/-- The equations for a table, in natural numbers. -/
def Good (T : List (List ℕ)) (nb : Fin 15 → Finset (Fin 15)) : Prop :=
  (∀ x, entry T true true true x = 0) ∧ (∀ a b c x, entry T a b c x ≤ 10000) ∧
  ∀ a b c x, (a && b && c) = false → (nb x).card * entry T a b c x =
    28 * (nb x).card + ∑ y ∈ nb x, entry T (a || decide (y = 0)) (b || decide (y = 14)) (c || decide (y = 7)) y

instance (T : List (List ℕ)) (nb : Fin 15 → Finset (Fin 15)) : Decidable (Good T nb) := by unfold Good; infer_instance

theorem good0 : Good table0 nb0 := by decide +kernel

theorem good1 : Good table1 nb1 := by decide +kernel

/-- The solution of the equations from a table. -/
noncomputable def sol (T : List (List ℕ)) (S : Finset (Fin 15)) (x : Fin 15) : ℝ≥0∞ :=
  (((entry T (decide (0 ∈ S)) (decide (14 ∈ S)) (decide (7 ∈ S)) x : ℝ≥0) / 28 : ℝ≥0) : ℝ≥0∞)

/-- The visited set `S` is an interval that contains the position `x`, or such an interval without the vertex 7. -/
def Inv (S : Finset (Fin 15)) (x : Fin 15) : Prop :=
  x ∈ S ∧ ∃ a b : ℕ, ∀ v : Fin 15, (v ∈ S → a ≤ v.1 ∧ v.1 ≤ b) ∧ (a ≤ v.1 → v.1 ≤ b → v.1 ≠ 7 → v ∈ S)

theorem inv_singleton (s : Fin 15) : Inv {s} s := by
  refine ⟨mem_singleton_self s, s.1, s.1, fun v => ⟨fun h => ?_, fun h1 h2 _ => ?_⟩⟩
  · rw [mem_singleton.1 h]; exact ⟨le_rfl, le_rfl⟩
  · exact mem_singleton.2 (Fin.ext (le_antisymm h2 h1))

theorem inv_insert {S : Finset (Fin 15)} {x y : Fin 15} (h : Inv S x) (hy : y ∈ nb1 x) : Inv (insert y S) y := by
  obtain ⟨hx, a, b, hab⟩ := h
  have hxab := (hab x).1 hx
  have hy' := (mem_filter.1 hy).2
  refine ⟨mem_insert_self y S, min a y.1, max b y.1, fun v => ⟨fun hv => ?_, fun h1 h2 h3 => ?_⟩⟩
  · rcases mem_insert.1 hv with rfl | hv
    · omega
    · have := (hab v).1 hv; omega
  · by_cases hvy : v.1 = y.1
    · exact mem_insert.2 (Or.inl (Fin.ext hvy))
    · refine mem_insert_of_mem ((hab v).2 ?_ ?_ h3) <;> omega

theorem Inv.eq_univ {S : Finset (Fin 15)} {x : Fin 15} (h : Inv S x) (h0 : 0 ∈ S) (h14 : 14 ∈ S) (h7 : 7 ∈ S) : S = univ := by
  obtain ⟨-, a, b, hab⟩ := h
  have h1 : a ≤ 0 := ((hab 0).1 h0).1
  have h2 : 14 ≤ b := ((hab 14).1 h14).2
  refine eq_univ_iff_forall.2 fun v => ?_
  by_cases hv : v.1 = 7
  · have : v = 7 := Fin.ext hv
    rw [this]; exact h7
  · exact (hab v).2 (by omega) (by omega) hv

theorem decide_mem_insert (v y : Fin 15) (S : Finset (Fin 15)) :
    decide (v ∈ insert y S) = (decide (v ∈ S) || decide (y = v)) := by
  rw [← Bool.decide_or]
  refine decide_eq_decide.2 ?_
  rw [mem_insert, or_comm, eq_comm (a := v)]

theorem isSol {T : List (List ℕ)} {nb : Fin 15 → Finset (Fin 15)} {G : SimpleGraph (Fin 15)} (hG : ∀ x, nbrs G x = nb x)
    (hnb : ∀ x, nb x ⊆ nb1 x) (hT : Good T nb) : IsSol G Inv (sol T) where
  bdd := by
    refine ⟨((10000 / 28 : ℝ≥0) : ℝ≥0∞), ENNReal.coe_ne_top, fun S x => ENNReal.coe_le_coe.2 ?_⟩
    gcongr
    exact_mod_cast hT.2.1 _ _ _ x
  done x := by simp [sol, hT.1]
  step S x hS hne := by
    have hflag : (decide (0 ∈ S) && decide (14 ∈ S) && decide (7 ∈ S)) = false := by
      by_contra hcon
      rw [Bool.not_eq_false, Bool.and_eq_true, Bool.and_eq_true, decide_eq_true_eq, decide_eq_true_eq, decide_eq_true_eq] at hcon
      exact hne (hS.eq_univ hcon.1.1 hcon.1.2 hcon.2)
    have key := hT.2.2 _ _ _ x hflag
    have hk : ((nb x).card : ℝ≥0) ≠ 0 := by
      have : (nb x).Nonempty := hG x ▸ nbrs_nonempty G x
      exact Nat.cast_ne_zero.2 (card_pos.2 this).ne'
    rw [hG x]
    simp only [sol, decide_mem_insert]
    rw [← ENNReal.coe_natCast, ← ENNReal.coe_inv hk, ← ENNReal.ofNNReal_finsetSum, ← ENNReal.coe_mul, ← ENNReal.coe_one,
      ← ENNReal.coe_add, ENNReal.coe_inj, ← sum_div, ← Nat.cast_sum]
    have key' : ((nb x).card : ℝ≥0) * (entry T (decide (0 ∈ S)) (decide (14 ∈ S)) (decide (7 ∈ S)) x : ℝ≥0) =
        28 * (nb x).card + ((∑ y ∈ nb x, entry T (decide (0 ∈ S) || decide (y = 0)) (decide (14 ∈ S) || decide (y = 14))
          (decide (7 ∈ S) || decide (y = 7)) y : ℕ) : ℝ≥0) := by exact_mod_cast key
    refine mul_left_cancel₀ hk ?_
    rw [← mul_div_assoc, key', mul_add, mul_one, ← mul_assoc, mul_inv_cancel₀ hk, one_mul, add_div, mul_div_cancel_left₀]
    norm_num
  inv S x hS _ y hy := inv_insert hS (hnb x (hG x ▸ hy))

theorem isSol_path : IsSol path15 Inv (sol table0) := isSol nbrs_path (by decide) good0

theorem isSol_edge : IsSol edge15 Inv (sol table1) := isSol nbrs_edge (fun _ => Subset.rfl) good1

theorem sol_singleton (T : List (List ℕ)) (s : Fin 15) :
    sol T {s} s = (((entry T (decide (s = 0)) (decide (s = 14)) (decide (s = 7)) s : ℝ≥0) / 28 : ℝ≥0) : ℝ≥0∞) := by
  unfold sol
  simp only [mem_singleton, eq_comm (a := s)]

/-! ## The results -/

/-- The expected cover times of the path with 15 vertices: `14² + s (14 - s)` from the start `s`. -/
theorem path_tcov (s : Fin 15) : tcov path15 s = ((14 ^ 2 + s.1 * (14 - s.1) : ℕ) : ℝ≥0∞) := by
  have h : ∀ s : Fin 15, entry table0 (decide (s = 0)) (decide (s = 14)) (decide (s = 7)) s =
    (14 ^ 2 + s.1 * (14 - s.1)) * 28 := by decide +kernel
  unfold tcov
  rw [(isSRW_srw path15 s).expected_eq isSol_path (inv_singleton s), sol_singleton, h, Nat.cast_mul, Nat.cast_ofNat,
    mul_div_cancel_right₀ _ (by norm_num), ENNReal.coe_natCast]

/-- 28 times the expected cover times of the path with the added edge. -/
def edgeValues : List ℕ := [5390, 5772, 6098, 6368, 6582, 6740, 6842, 6860, 6842, 6740, 6582, 6368, 6098, 5772, 5390]

/-- The expected cover times of the path with the added edge. -/
theorem edge_tcov (s : Fin 15) : tcov edge15 s = (((edgeValues.getD s.1 0 : ℝ≥0) / 28 : ℝ≥0) : ℝ≥0∞) := by
  have h : ∀ s : Fin 15, entry table1 (decide (s = 0)) (decide (s = 14)) (decide (s = 7)) s = edgeValues.getD s.1 0 := by
    decide +kernel
  unfold tcov
  rw [(isSRW_srw edge15 s).expected_eq isSol_edge (inv_singleton s), sol_singleton, h]

theorem path_tcov_seven : tcov path15 7 = 245 := by
  rw [path_tcov]
  have : (14 ^ 2 + (7 : Fin 15).1 * (14 - (7 : Fin 15).1) : ℕ) = 245 := by decide
  rw [this]; rfl

theorem edge_tcov_seven : tcov edge15 7 = 245 := by
  rw [edge_tcov]
  have h : edgeValues.getD (7 : Fin 15).1 0 = 245 * 28 := by decide
  rw [h, Nat.cast_mul, Nat.cast_ofNat, Nat.cast_ofNat, mul_div_cancel_right₀ _ (by norm_num)]; rfl

/-- The largest expected cover time of the path with 15 vertices is 245. -/
theorem iSup_tcov_path : ⨆ s, tcov path15 s = 245 := by
  refine le_antisymm (iSup_le fun s => ?_) (path_tcov_seven ▸ le_iSup (fun s => tcov path15 s) 7)
  have h : ∀ s : Fin 15, 14 ^ 2 + s.1 * (14 - s.1) ≤ 245 := by decide
  rw [path_tcov]
  exact_mod_cast h s

/-- With the added edge it is 245 too. -/
theorem iSup_tcov_edge : ⨆ s, tcov edge15 s = 245 := by
  refine le_antisymm (iSup_le fun s => ?_) (edge_tcov_seven ▸ le_iSup (fun s => tcov edge15 s) 7)
  have h : ∀ s : Fin 15, edgeValues.getD s.1 0 ≤ 245 * 28 := by decide
  rw [edge_tcov, show (245 : ℝ≥0∞) = ((245 : ℝ≥0) : ℝ≥0∞) from rfl, ENNReal.coe_le_coe, div_le_iff₀ (by norm_num)]
  exact_mod_cast h s

/-- Every simple random walk on these two graphs, on any probability space, has these expected cover times. -/
theorem expected_eq_tcov {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X : ℕ → Ω → Fin 15} {s : Fin 15} :
    (IsSRW path15 s P X → ∫⁻ ω, coverTime (fun n => X n ω) ∂P = tcov path15 s) ∧
    (IsSRW edge15 s P X → ∫⁻ ω, coverTime (fun n => X n ω) ∂P = tcov edge15 s) := by
  constructor <;> intro h
  · rw [h.expected_eq isSol_path (inv_singleton s)]
    exact ((isSRW_srw path15 s).expected_eq isSol_path (inv_singleton s)).symm
  · rw [h.expected_eq isSol_edge (inv_singleton s)]
    exact ((isSRW_srw edge15 s).expected_eq isSol_edge (inv_singleton s)).symm

theorem path15_connected : path15.Connected := SimpleGraph.pathGraph_connected 14

theorem not_adj_six_eight : ¬ path15.Adj 6 8 := by
  rw [SimpleGraph.pathGraph_adj]; decide

/-- Conjecture 6.2 is false. -/
theorem not_conjecture_6_2 : ¬ Conjecture62 := fun h =>
  h 15 path15 path15_connected 6 8 (by decide) not_adj_six_eight 7 (edge_tcov_seven.trans path_tcov_seven.symm)

/-- Conjecture 6.3 is false. -/
theorem not_conjecture_6_3 : ¬ Conjecture63 := fun h =>
  h 15 path15 path15_connected 6 8 (by decide) not_adj_six_eight (iSup_tcov_edge.trans iSup_tcov_path.symm)

end CoverTime

#print axioms CoverTime.isSRW_srw
#print axioms CoverTime.expected_eq_tcov
#print axioms CoverTime.path_tcov
#print axioms CoverTime.edge_tcov
#print axioms CoverTime.iSup_tcov_path
#print axioms CoverTime.iSup_tcov_edge
#print axioms CoverTime.not_conjecture_6_2
#print axioms CoverTime.not_conjecture_6_3
