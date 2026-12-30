-- Reversing the order of environments: when does the fixation probability change? — Theorem 2.
import Mathlib

open Filter Topology Asymptotics
noncomputable section
abbrev PopMatrix (N : ℕ) := Matrix (Fin (N + 1)) (Fin (N + 1)) ℝ

def populationStep {N : ℕ} (P : PopMatrix N) : Prop :=
  (∀ i j, 0 ≤ P i j) ∧ (∀ i, ∑ j, P i j = 1) ∧
    P 0 0 = 1 ∧ P (Fin.last N) (Fin.last N) = 1

def fixes {N L : ℕ} [NeZero L] (P : Fin L → PopMatrix N)
    (u : Fin L → Fin (N + 1) → ℝ) : Prop :=
  ∀ t, u t 0 = 0 ∧ u t (Fin.last N) = 1 ∧
    ∀ i, u t i = ∑ j, P t i j * u (t + 1) j

def phaseAverage {N L : ℕ} (h : 2 ≤ N) (u : Fin L → Fin (N + 1) → ℝ) : ℝ :=
  (∑ t, u t ⟨1, by omega⟩) / (L : ℝ)

open Asymptotics Filter Topology Matrix

theorem selectionTaylor {f : ℝ → ℝ} {c d : ℝ} (hf : AnalyticAt ℝ f 0)
    (h0 : f 0 = c) (hd : HasDerivAt f d 0) :
    (fun s => f s - (c + s*d)) =O[𝓝 (0 : ℝ)] (fun s => s^2) := by
  obtain ⟨p, hp⟩ := hf
  have h1 : p.coeff 1 = d := hp.hasDerivAt.unique hd
  have hp' (s : ℝ) : p.partialSum 2 s = c + s*d := by
    unfold FormalMultilinearSeries.partialSum
    rw [Finset.sum_range_succ, Finset.sum_range_one, hp.coeff_zero, h0,
      FormalMultilinearSeries.apply_eq_pow_smul_coeff, h1, pow_one, smul_eq_mul]
  apply isBigO_norm_right.mp
  simpa only [zero_add, hp', norm_pow] using hp.isBigO_sub_partialSum_pow 2

open Fin.NatCast in
theorem selectionKernel {N L : ℕ} [NeZero L] (P : PopMatrix N) (hs : populationStep P)
    (habs : ∀ i j : Fin (N + 1), i ≠ 0 → i ≠ Fin.last N → j ≠ 0 → j ≠ Fin.last N →
      Tendsto (fun n : ℕ => (P ^ n) i j) atTop (𝓝 0))
    (x : Fin L → Fin (N+1) → ℝ)
    (hb : ∀ t, x t 0 = 0 ∧ x t (Fin.last N) = 0)
    (he : ∀ t i, i ≠ 0 → i ≠ Fin.last N → x t i = ∑ j, P i j * x (t+1) j) :
    x = 0 := by
  have fix (t) : x t = P *ᵥ x (t+1) := by
    ext i
    by_cases hi : i = 0 ∨ i = Fin.last N
    · have hdiag : P i i = 1 := by rcases hi with rfl|rfl <;> first | exact hs.2.2.1 | exact hs.2.2.2
      have hz (t) : x t i = 0 := by rcases hi with rfl|rfl <;> first | exact (hb t).1 | exact (hb t).2
      have off : ∑ j ∈ Finset.univ.erase i, P i j = 0 := by
        have hsum := Finset.add_sum_erase Finset.univ (fun j => P i j) (Finset.mem_univ i)
        rw [hdiag, hs.2.1] at hsum
        linarith
      have ho := (Finset.sum_eq_zero_iff_of_nonneg (fun j _ => hs.1 i j)).mp off
      rw [hz, mulVec, dotProduct, Finset.sum_eq_single i]
      · simp [hz]
      · intro j hj hji
        rw [ho j (Finset.mem_erase.mpr ⟨hji, hj⟩), zero_mul]
      · simp
    exact he t i (not_or.mp hi).1 (not_or.mp hi).2
  have iter (n : ℕ) (t : Fin L) : x t = P ^ n *ᵥ x (t + (n : Fin L)) := by
    induction n generalizing t with
    | zero => simp
    | succ n ih =>
      rw [pow_succ', ← Matrix.mulVec_mulVec, Nat.cast_succ, add_comm (n : Fin L), ← add_assoc,
        ← ih]
      exact fix t
  funext t i
  by_cases hi : i = 0 ∨ i = Fin.last N
  · rcases hi with rfl|rfl <;> first | exact (hb t).1 | exact (hb t).2
  have hL := NeZero.pos L
  have ht : Tendsto (fun m : ℕ => m * L) atTop atTop :=
    tendsto_atTop_mono (fun m => Nat.le_mul_of_pos_right m hL) tendsto_id
  have lim (j) : Tendsto (fun m : ℕ => (P ^ (m*L)) i j * x t j) atTop (𝓝 0) := by
    by_cases hj : j = 0 ∨ j = Fin.last N
    · rcases hj with rfl|rfl <;> simp [(hb t).1, (hb t).2]
    simpa using ((habs i j (not_or.mp hi).1 (not_or.mp hi).2
      (not_or.mp hj).1 (not_or.mp hj).2).comp ht).mul_const (x t j)
  have hl := tendsto_finsetSum Finset.univ (fun j _ => lim j)
  have hi' (m : ℕ) : ∑ j, (P ^ (m*L)) i j * x t j = x t i := by
    have hc : (↑(m * L) : Fin L) = 0 := Fin.ext (by change (m * L) % L = 0; exact Nat.mul_mod_left _ _)
    simpa [mulVec, dotProduct, hc] using congrFun (iter (m*L) t).symm i
  simp only [hi', Finset.sum_const_zero] at hl
  exact tendsto_nhds_unique tendsto_const_nhds hl

theorem selectionEstimate {N L : ℕ} [NeZero L] (P : PopMatrix N) (hs : populationStep P)
    (habs : ∀ i j : Fin (N + 1), i ≠ 0 → i ≠ Fin.last N → j ≠ 0 → j ≠ Fin.last N →
      Tendsto (fun n : ℕ => (P ^ n) i j) atTop (𝓝 0))
    (M : ℝ → Fin L → PopMatrix N) (hm : ∀ t, M 0 t = P)
    (hc : ∀ t i j, ContinuousAt (fun s => M s t i j) 0)
    (x : ℝ → Fin L → Fin (N+1) → ℝ) (g : ℝ → ℝ)
    (hb : ∀ᶠ s in 𝓝 (0 : ℝ), ∀ t, x s t 0 = 0 ∧ x s t (Fin.last N) = 0)
    (hr : ∀ t i, (fun s => x s t i - ∑ j, M s t i j * x s (t+1) j) =O[𝓝 (0 : ℝ)] g) :
    ∀ t i, (fun s => x s t i) =O[𝓝 (0 : ℝ)] g := by
  classical
  let D := fun s : ℝ => (1 : Matrix (Fin L × Fin (N+1)) (Fin L × Fin (N+1)) ℝ) -
    Matrix.of (fun z w => if z.2 = 0 ∨ z.2 = Fin.last N then 0 else
      if z.1 + 1 = w.1 then M s z.1 z.2 w.2 else 0)
  have act (s) (y : Fin L × Fin (N+1) → ℝ) (t i) :
      (D s *ᵥ y) (t,i) = y (t,i) - (if i = 0 ∨ i = Fin.last N then 0 else
        ∑ j, M s t i j * y (t+1,j)) := by
    unfold D
    rw [Matrix.sub_mulVec, Matrix.one_mulVec, Pi.sub_apply, Matrix.mulVec, dotProduct,
      Fintype.sum_prod_type]
    by_cases hi : i = 0 ∨ i = Fin.last N
    · simp [hi]
    · simp [hi, ite_mul]
  have hu : IsUnit (D 0).det := by
    rw [← Matrix.isUnit_iff_isUnit_det, ← Matrix.mulVec_injective_iff_isUnit]
    change Function.Injective (D 0).mulVecLin
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro y hy
    have eq (t i) := congrFun hy (t,i)
    simp only [Matrix.mulVecLin_apply, act, Pi.zero_apply, sub_eq_zero, hm] at eq
    have hz := selectionKernel P hs habs (fun t i => y (t,i))
      (fun t => ⟨by simpa using eq t 0, by simpa using eq t (Fin.last N)⟩)
      (fun t i hi hj => by simpa [hi, hj] using eq t i)
    funext z
    exact congrFun (congrFun hz z.1) z.2
  have hD : ContinuousAt D 0 := by
    apply continuousAt_pi.mpr
    intro z
    apply continuousAt_pi.mpr
    intro w
    simp only [D, Matrix.sub_apply, Matrix.of_apply]
    split_ifs <;> first | exact continuousAt_const.sub continuousAt_const | exact continuousAt_const.sub (hc _ _ _)
  have hn : (D 0).det ≠ 0 := hu.ne_zero
  have he : ∀ᶠ s in 𝓝 (0 : ℝ), (D s).det ≠ 0 :=
    (continuous_id.matrix_det.continuousAt.comp hD).eventually_ne hn
  have hi : ContinuousAt (fun s => (D s)⁻¹) 0 :=
    (continuousAt_matrix_inv _ (by rw [Ring.inverse_eq_inv']; exact continuousAt_inv₀ hn)).comp hD
  let y := fun s (z : Fin L × Fin (N+1)) => x s z.1 z.2
  have bound (z : Fin L × Fin (N+1)) : (fun s => (D s *ᵥ y s) z) =O[𝓝 (0 : ℝ)] g := by
    rcases z with ⟨t,i⟩
    simp only [act, y]
    split_ifs with hi'
    · apply (isBigO_zero g (𝓝 0)).congr' _ (EventuallyEq.refl _ _)
      filter_upwards [hb] with s hs'
      rcases hi' with rfl|rfl <;> simp [hs' t]
    exact hr t i
  intro t i
  have aux (z : Fin L × Fin (N+1)) :
      (fun s => (D s)⁻¹ (t,i) z * (D s *ᵥ y s) z) =O[𝓝 (0 : ℝ)] g := by
    have hentry := continuousAt_pi.mp (continuousAt_pi.mp hi (t,i)) z
    simpa only [one_mul] using (hentry.isBigO (F := ℝ)).mul (bound z)
  refine (IsBigO.fun_sum (s := Finset.univ) (fun z _ => aux z)).congr' ?_ (EventuallyEq.refl _ _)
  filter_upwards [he] with s hs'
  change ((D s)⁻¹ *ᵥ D s *ᵥ y s) (t,i) = y s (t,i)
  rw [Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hs'), Matrix.one_mulVec]


theorem selectionExpansion {N L : ℕ} [NeZero L] (P : PopMatrix N) (hs : populationStep P)
    (habs : ∀ i j : Fin (N + 1), i ≠ 0 → i ≠ Fin.last N → j ≠ 0 → j ≠ Fin.last N →
      Tendsto (fun n : ℕ => (P ^ n) i j) atTop (𝓝 0))
    (M : ℝ → Fin L → PopMatrix N) (B : Fin L → PopMatrix N)
    (hm : ∀ t, M 0 t = P)
    (hc : ∀ t i j, AnalyticAt ℝ (fun s => M s t i j) 0 ∧
      HasDerivAt (fun s => M s t i j) (B t i j) 0)
    (c : Fin (N+1) → ℝ) (hc0 : c 0 = 0) (hcN : c (Fin.last N) = 1)
    (hfix : ∀ i, c i = ∑ j, P i j * c j)
    (x : ℝ → Fin L → Fin (N+1) → ℝ)
    (hx : ∀ᶠ s in 𝓝 (0 : ℝ), fixes (M s) (x s)) :
    (∀ t i, (fun s => x s t i - c i) =O[𝓝 (0 : ℝ)] fun s => s) ∧
    ∀ t i, (fun s => x s t i - ∑ j, (P i j * x s (t+1) j + s * B t i j * c j))
      =O[𝓝 (0 : ℝ)] fun s => s^2 := by
  have d (t i j) : (fun s => M s t i j - P i j) =O[𝓝 (0 : ℝ)] (fun s => s) := by
    simpa only [hm, sub_zero] using (hc t i j).2.isBigO_sub
  have first : ∀ t i, (fun s => x s t i - c i) =O[𝓝 (0 : ℝ)] fun s => s := by
    apply selectionEstimate P hs habs M hm (fun t i j => (hc t i j).1.continuousAt)
      (fun s t i => x s t i - c i) (fun s => s)
    · filter_upwards [hx] with s h
      intro t
      simp [(h t).1, (h t).2.1, hc0, hcN]
    intro t i
    refine (IsBigO.fun_sum (s := Finset.univ) (fun j _ =>
      (d t i j).const_mul_left (c j))).congr' ?_ (EventuallyEq.refl _ _)
    filter_upwards [hx] with s h
    rw [(h t).2.2 i, hfix i]
    simp only [mul_sub, sub_mul, Finset.sum_sub_distrib, mul_comm (c _) ]
    ring
  refine ⟨first, ?_⟩
  intro t i
  have est (j) : (fun s => M s t i j * x s (t+1) j -
      (P i j * x s (t+1) j + s * B t i j * c j)) =O[𝓝 (0 : ℝ)] fun s => s^2 := by
    have ht := selectionTaylor (hc t i j).1 (congrArg (fun A : PopMatrix N => A i j) (hm t))
      (hc t i j).2
    have h1 := (d t i j).mul (first (t+1) j)
    simp only [← pow_two] at h1
    exact (h1.add (ht.const_mul_left (c j))).congr (fun s => by ring) (fun _ => rfl)
  refine (IsBigO.fun_sum (s := Finset.univ) (fun j _ => est j)).congr' ?_ (EventuallyEq.refl _ _)
  filter_upwards [hx] with s h
  rw [Finset.sum_sub_distrib, ← (h t).2.2 i]

theorem selectionCorrelation {N L : ℕ} [NeZero L] (P : PopMatrix N) (hs : populationStep P)
    (habs : ∀ i j : Fin (N + 1), i ≠ 0 → i ≠ Fin.last N → j ≠ 0 → j ≠ Fin.last N →
      Tendsto (fun n : ℕ => (P ^ n) i j) atTop (𝓝 0))
    (U V : PopMatrix N) (a b : Fin L → ℝ)
    (hab : ∀ r, ∑ t, b t * a (t-r) = ∑ t, b t * a (t+r))
    (c : Fin (N+1) → ℝ) (u v : ℝ → Fin L → Fin (N+1) → ℝ)
    (hb : ∀ᶠ s in 𝓝 (0 : ℝ), ∀ t, v s t.rev 0 = 0 ∧ u s t 0 = 0 ∧
      v s t.rev (Fin.last N) = 1 ∧ u s t (Fin.last N) = 1)
    (hu : ∀ t i, (fun s => u s t i - ∑ j, (P i j * u s (t+1) j +
      s * (U i j + a t * V i j) * c j)) =O[𝓝 (0 : ℝ)] fun s => s^2)
    (hv : ∀ t i, (fun s => v s t i - ∑ j, (P i j * v s (t+1) j +
      s * (U i j + a t.rev * V i j) * c j)) =O[𝓝 (0 : ℝ)] fun s => s^2) :
    ∀ r i, (fun s => ∑ t, b t * (v s (t-r).rev i - u s (t+r) i))
      =O[𝓝 (0 : ℝ)] fun s => s^2 := by
  let x := fun (s : ℝ) (r : Fin L) (i : Fin (N+1)) =>
    ∑ t, b t * (v s (t-r).rev i - u s (t+r) i)
  apply selectionEstimate P hs habs (fun _ _ => P) (fun _ => rfl)
    (fun _ _ _ => continuousAt_const) x (fun s => s^2)
  · filter_upwards [hb] with s h
    intro r
    simp [x, (fun t => (h t).1), (fun t => (h t).2.1), (fun t => (h t).2.2.1), (fun t => (h t).2.2.2)]
  intro r i
  have alt (s : ℝ) (j : Fin (N+1)) :
      ∑ t, b t * ((P i j * v s ((t-r).rev+1) j + s * (U i j + a (t-r).rev.rev * V i j) * c j) -
        (P i j * u s (t+r+1) j + s * (U i j + a (t+r) * V i j) * c j)) =
      P i j * x s (r+1) j := by
    simp only [Fin.rev_rev, ← Fin.rev_sub, ← sub_add_eq_sub_sub, add_assoc, x]
    have aux (t : Fin L) :
        b t * ((P i j * v s (t-(r+1)).rev j + s * (U i j + a (t-r) * V i j) * c j) -
          (P i j * u s (t+(r+1)) j + s * (U i j + a (t+r) * V i j) * c j)) =
        P i j * (b t * (v s (t-(r+1)).rev j - u s (t+(r+1)) j)) +
          (b t * a (t-r) - b t * a (t+r)) * (s * V i j * c j) := by ring
    simp only [aux, Finset.sum_add_distrib, ← Finset.sum_mul, Finset.sum_sub_distrib,
      hab r, sub_self, zero_mul, add_zero, ← Finset.mul_sum]
  refine (IsBigO.fun_sum (s := Finset.univ) (fun t _ =>
    ((hv (t-r).rev i).sub (hu (t+r) i)).const_mul_left (b t))).congr ?_ (fun _ => rfl)
  intro s
  have rearr (a b c d : ℝ) : a - b - (c - d) = (a - c) - (b - d) := by ring
  simp only [rearr (v s _ _) _ (u s _ _), mul_sub (b _) (v s _ _ - u s _ _),
    Finset.sum_sub_distrib]
  apply congrArg (fun z => x s r i - z)
  simp only [← Finset.sum_sub_distrib, Finset.mul_sum]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl (fun j _ => alt s j)


theorem selectionCubic {N L : ℕ} [NeZero L] (P : PopMatrix N) (hs : populationStep P)
    (habs : ∀ i j : Fin (N + 1), i ≠ 0 → i ≠ Fin.last N → j ≠ 0 → j ≠ Fin.last N →
      Tendsto (fun n : ℕ => (P ^ n) i j) atTop (𝓝 0))
    (U V : PopMatrix N) (a : Fin L → ℝ) (M : ℝ → Fin L → PopMatrix N)
    (u v : ℝ → Fin L → Fin (N+1) → ℝ)
    (hu : ∀ᶠ s in 𝓝 (0 : ℝ), fixes (M s) (u s))
    (hv : ∀ᶠ s in 𝓝 (0 : ℝ), fixes (fun t => M s t.rev) (v s))
    (hM : ∀ t i j, (fun s => M s t i j - (P i j + s * (U i j + a t * V i j)))
      =O[𝓝 (0 : ℝ)] fun s => s^2)
    (hd : ∀ t j, (fun s => v s (t.rev+1) j - u s (t+1) j) =O[𝓝 (0 : ℝ)] fun s => s)
    (hc : ∀ j, (fun s => ∑ t, (v s (t.rev+1) j - u s (t+1) j))
      =O[𝓝 (0 : ℝ)] fun s => s^2)
    (hw : ∀ j, (fun s => ∑ t, a t * (v s (t.rev+1) j - u s (t+1) j))
      =O[𝓝 (0 : ℝ)] fun s => s^2) :
    ∀ i, (fun s => (∑ t, v s t i) - ∑ t, u s t i) =O[𝓝 (0 : ℝ)] fun s => s^3 := by
  let D := fun s (t : Fin L) j => v s (t.rev+1) j - u s (t+1) j
  let X := fun s (j : Fin (N+1)) => (∑ t, v s t j) - ∑ t, u s t j
  have total (s j) : ∑ t, D s t j = X s j := by
    unfold D X
    rw [Finset.sum_sub_distrib]
    have rev := Equiv.sum_comp Fin.revPerm (fun t : Fin L => v s (t+1) j)
    change ∑ t : Fin L, v s (t.rev+1) j = _ at rev
    rw [rev]
    exact congrArg₂ (· - ·) (Equiv.sum_comp (Equiv.addRight (1 : Fin L)) (fun t => v s t j))
      (Equiv.sum_comp (Equiv.addRight (1 : Fin L)) (fun t => u s t j))
  have bound (i j : Fin (N+1)) :
      (fun s => (∑ t, M s t i j * D s t j) - P i j * X s j)
        =O[𝓝 (0 : ℝ)] fun s => s^3 := by
    have err (t) : (fun s => (M s t i j - (P i j + s * (U i j + a t * V i j))) * D s t j)
        =O[𝓝 (0 : ℝ)] fun s => s^3 := by
      simpa only [pow_succ, D] using (hM t i j).mul (hd t j)
    have corr := ((hc j).const_mul_left (U i j)).add ((hw j).const_mul_left (V i j))
    have lin := (isBigO_refl (fun s : ℝ => s) (𝓝 0)).mul corr
    simp only [← pow_succ'] at lin
    refine ((IsBigO.fun_sum (s := Finset.univ) (fun t _ => err t)).add lin).congr ?_ (fun _ => rfl)
    intro s
    rw [← total]
    change _ + s * (U i j * (∑ t, D s t j) + V i j * (∑ t, a t * D s t j)) = _
    simp only [Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro t _
    ring
  have recX : ∀ t : Fin L, ∀ i, (fun s => X s i - ∑ j, P i j * X s j)
      =O[𝓝 (0 : ℝ)] fun s => s^3 := by
    intro t i
    refine (IsBigO.fun_sum (s := Finset.univ) (fun j _ => bound i j)).congr' ?_ (EventuallyEq.refl _ _)
    filter_upwards [hu,hv] with s h1 h2
    rw [Finset.sum_sub_distrib, Finset.sum_comm]
    apply congrArg (fun z => z - ∑ j, P i j * X s j)
    unfold X
    rw [← Equiv.sum_comp Fin.revPerm (fun t => v s t i), ← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro t _
    change _ = v s t.rev i - u s t i
    rw [(h2 t.rev).2.2 i, (h1 t).2.2 i, ← Finset.sum_sub_distrib]
    simp only [D, mul_sub, Fin.rev_rev]
  have est := selectionEstimate P hs habs (fun (_ : ℝ) (_ : Fin L) => P) (fun _ => rfl)
    (fun _ _ _ => continuousAt_const) (fun s _ i => X s i) (fun s => s^3)
    (by
      filter_upwards [hu,hv] with s h1 h2
      intro t
      simp [X, (fun r => (h1 r).1), (fun r => (h1 r).2.1), (fun r => (h2 r).1),
        (fun r => (h2 r).2.1)]) recX
  exact est 0


theorem weakSelectionReversal {N L : ℕ} [NeZero L] (h : 2 ≤ N) {E : Type}
    (w : Fin L → E) (M : E → ℝ → PopMatrix N) (P U V : PopMatrix N) (a : E → ℝ)
    (habs : ∀ i j : Fin (N + 1), i ≠ 0 → i ≠ Fin.last N → j ≠ 0 → j ≠ Fin.last N →
      Tendsto (fun n : ℕ => (P ^ n) i j) atTop (𝓝 0))
    (hM : ∀ e, (∀ᶠ s in 𝓝 (0 : ℝ), populationStep (M e s)) ∧ M e 0 = P ∧
      ∀ i j, AnalyticAt ℝ (fun s => M e s i j) 0 ∧
        HasDerivAt (fun s => M e s i j) (U i j + a e * V i j) 0)
    (u v : ℝ → Fin L → Fin (N + 1) → ℝ)
    (hu : ∀ᶠ s in 𝓝 (0 : ℝ), fixes (fun t => M (w t) s) (u s))
    (hv : ∀ᶠ s in 𝓝 (0 : ℝ), fixes (fun t => M (w t.rev) s) (v s)) :
    (fun s => phaseAverage h (v s) - phaseAverage h (u s)) =O[𝓝 (0 : ℝ)]
      (fun s => s ^ 3) := by
  have hs : populationStep P := by rw [← (hM (w 0)).2.1]; exact (hM (w 0)).1.self_of_nhds
  have hneut : fixes (fun _ => P) (u 0) := by
    simpa only [(fun t => (hM (w t)).2.1)] using hu.self_of_nhds
  let c := u 0 0
  have const (r : Fin L) : u 0 r = c := by
    have hh := selectionKernel P hs habs (fun t => u 0 (r+t) - u 0 t)
      (by
        intro t
        simp [(fun k => (hneut k).1), (fun k => (hneut k).2.1)])
      (by
        intro t i _ _
        simp only [Pi.sub_apply, mul_sub, Finset.sum_sub_distrib, ← add_assoc]
        rw [← (hneut (r+t)).2.2 i, ← (hneut t).2.2 i])
    simpa only [add_zero, sub_eq_zero, Pi.zero_apply] using congrFun hh 0
  have hfix : ∀ i, c i = ∑ j, P i j * c j := by
    intro i
    simpa only [zero_add, const (1 : Fin L)] using (hneut 0).2.2 i
  let A := fun t => a (w t)
  let Q := fun (s : ℝ) (t : Fin L) => M (w t) s
  have forward := selectionExpansion P hs habs Q (fun t => Matrix.of fun i j =>
      U i j + A t * V i j) (fun t => (hM (w t)).2.1)
    (fun t i j => (hM (w t)).2.2 i j) c (hneut 0).1 (hneut 0).2.1 hfix u hu
  have backward := selectionExpansion P hs habs (fun s t => Q s t.rev)
    (fun t => Matrix.of fun i j => U i j + A t.rev * V i j) (fun t => (hM (w t.rev)).2.1)
    (fun t i j => (hM (w t.rev)).2.2 i j) c (hneut 0).1 (hneut 0).2.1 hfix v hv
  have corr (b : Fin L → ℝ)
      (hb : ∀ r, ∑ t, b t * A (t-r) = ∑ t, b t * A (t+r)) (j) :
      (fun s => ∑ t, b t * (v s (t.rev+1) j - u s (t+1) j)) =O[𝓝 (0 : ℝ)] fun s => s^2 := by
    have hbdy : ∀ᶠ s in 𝓝 (0 : ℝ), ∀ t : Fin L, v s t.rev 0 = 0 ∧ u s t 0 = 0 ∧
        v s t.rev (Fin.last N) = 1 ∧ u s t (Fin.last N) = 1 := by
      filter_upwards [hu,hv] with s h1 h2
      exact fun t => ⟨(h2 t.rev).1, (h1 t).1, (h2 t.rev).2.1, (h1 t).2.1⟩
    simpa only [Fin.rev_sub] using selectionCorrelation P hs habs U V A b hb c u v hbdy
      forward.2 backward.2 1 j
  have flat (r : Fin L) : ∑ t, (1 : ℝ) * A (t-r) = ∑ t, (1 : ℝ) * A (t+r) := by
    simp only [one_mul, sub_eq_add_neg]
    exact (Equiv.sum_comp (Equiv.addRight (-r)) A).trans (Equiv.sum_comp (Equiv.addRight r) A).symm
  have auto (r : Fin L) : ∑ t, A t * A (t-r) = ∑ t, A t * A (t+r) := by
    rw [← Equiv.sum_comp (Equiv.addRight r) (fun t => A t * A (t-r))]
    apply Finset.sum_congr rfl
    intro t _
    change A (t+r) * A (t+r-r) = A t * A (t+r)
    rw [add_sub_cancel_right, mul_comm]
  have rem (t i j) : (fun s => Q s t i j - (P i j + s * (U i j + A t * V i j)))
      =O[𝓝 (0 : ℝ)] fun s => s^2 :=
    selectionTaylor ((hM (w t)).2.2 i j).1
      (congrArg (fun R : PopMatrix N => R i j) (hM (w t)).2.1) ((hM (w t)).2.2 i j).2
  have dif (t : Fin L) (j) : (fun s => v s (t.rev+1) j - u s (t+1) j)
      =O[𝓝 (0 : ℝ)] fun s => s :=
    ((backward.1 (t.rev+1) j).sub (forward.1 (t+1) j)).congr
      (fun _ => by ring) (fun _ => rfl)
  have avg := selectionCubic P hs habs U V A Q u v hu hv rem dif
    (fun j => by simpa only [one_mul] using corr (fun _ => 1) flat j) (corr A auto)
  simpa only [phaseAverage, div_eq_inv_mul, mul_sub] using
    (avg ⟨1, by omega⟩).const_mul_left (L : ℝ)⁻¹

#print axioms weakSelectionReversal
