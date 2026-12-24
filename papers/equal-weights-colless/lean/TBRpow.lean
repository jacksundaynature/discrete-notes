import TBTree

/-! The weights `n^(-α)`: GFB trees are optimal for every `n` iff `0 ≤ α ≤ 1`. -/

namespace TreeBal

open BT Filter Topology MeasureTheory Set Real

/-- fully balanced tree with `2^k` leaves -/
def full : ℕ → BT
  | 0 => leaf
  | k + 1 => node (full k) (full k)

lemma full_n (k : ℕ) : (full k).n = 2 ^ k := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [full, n, ih]; rw [pow_succ]; ring

lemma full_cost (w : ℕ → ℝ) (k : ℕ) : cost w (full k) = 0 := by
  induction k with
  | zero => rfl
  | succ k ih => simp [full, cost, ih]

lemma full_gfb (k : ℕ) : All GFB (full k) := by
  induction k with
  | zero => trivial
  | succ k ih =>
    refine ⟨ih, ih, k, 2 ^ k, Or.inl ⟨full_n k, full_n k⟩, by omega, by rw [pow_succ]; omega⟩

/-- GFB tree with `2^(k+1) + 1` leaves -/
def gs : ℕ → BT
  | 0 => node (full 1) leaf
  | k + 1 => node (gs k) (full (k + 1))

lemma gs_n (k : ℕ) : (gs k).n = 2 ^ (k + 1) + 1 := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [gs, n, ih, full_n]; rw [pow_succ 2 (k + 1)]; ring

lemma gs_gfb (k : ℕ) : All GFB (gs k) := by
  induction k with
  | zero => exact ⟨full_gfb 1, trivial, 1, 1, Or.inl ⟨rfl, rfl⟩, by norm_num, by norm_num⟩
  | succ k ih =>
    have := Nat.two_pow_pos (k + 1)
    exact ⟨ih, full_gfb _, k + 1, _, Or.inr ⟨gs_n k, full_n _⟩, by omega, by
      rw [pow_succ 2 (k + 1)]; omega⟩

lemma gs_cost {w : ℕ → ℝ} (hw : ∀ n, 0 ≤ w n) (k : ℕ) : w 3 ≤ cost w (gs k) := by
  induction k with
  | zero =>
    have : cost w (gs 0) = w 3 := by
      simp only [gs, cost, full_cost, full_n, n]; norm_num
    exact this.ge
  | succ k ih =>
    simp only [gs, cost, full_cost]
    have := mul_nonneg (abs_nonneg (((gs k).n : ℝ) - (full (k + 1)).n))
      (hw ((gs k).n + (full (k + 1)).n))
    linarith

lemma wrep {α : ℝ} (h0 : 0 < α) (h1 : α < 1) : ∃ c : ℝ → ℝ, (∀ t ∈ Ioi (0:ℝ), 0 < c t) ∧
    ∀ m : ℕ, 1 ≤ m → Integrable (fun t => c t * wt (-t) m) (volume.restrict (Ioi 0)) ∧
      (m : ℝ) ^ (-α) = ∫ t in Ioi 0, c t * wt (-t) m := by
  have hp : 1 - α ∈ Ioo (0:ℝ) 1 := ⟨by linarith, by linarith⟩
  have hC := integral_rpowIntegrand₀₁_one_pos hp
  obtain ⟨C, hCd⟩ : ∃ C, C = (∫ t in Ioi 0, rpowIntegrand₀₁ (1 - α) t 1)⁻¹ := ⟨_, rfl⟩
  have Cpos : 0 < C := by rw [hCd]; exact inv_pos.2 hC
  refine ⟨fun t => C * (t ^ (1 - α) * t⁻¹), fun t ht => ?_, fun m hm => ?_⟩
  · have : (0:ℝ) < t := ht
    positivity
  have M : (0:ℝ) < m := by exact_mod_cast hm
  have e : EqOn (fun t => C * (m:ℝ)⁻¹ * rpowIntegrand₀₁ (1 - α) t m)
      (fun t => C * (t ^ (1 - α) * t⁻¹) * wt (-t) m) (Ioi 0) := by
    intro t ht
    have ht' : (0:ℝ) < t := ht
    simp only [rpowIntegrand₀₁, wt]
    have : t + m ≠ 0 := by positivity
    have : (m:ℝ) - -t ≠ 0 := by rw [sub_neg_eq_add]; positivity
    rw [show (m:ℝ) - -t = t + m by ring]
    field_simp; ring
  have I := (integrableOn_rpowIntegrand₀₁_Ioi hp M.le).const_mul (C * (m:ℝ)⁻¹)
  refine ⟨(integrableOn_congr_fun e measurableSet_Ioi).1 I, ?_⟩
  rw [← setIntegral_congr_fun measurableSet_Ioi e, integral_const_mul, mul_comm C, mul_assoc, hCd,
    ← rpow_eq_const_mul_integral hp M.le, show 1 - α = -α + 1 by ring, rpow_add_one M.ne']
  field_simp

/-- For `0 < α ≤ 1`, GFB trees are the only optimal trees for `w(n) = n^(-α)`. -/
theorem thmC_unique {α : ℝ} (h0 : 0 < α) (h1 : α ≤ 1) {g t : BT} (hg : All GFB g)
    (e : t.n = g.n) :
    cost (fun m => (m:ℝ) ^ (-α)) g ≤ cost (fun m => (m:ℝ) ^ (-α)) t ∧
    (cost (fun m => (m:ℝ) ^ (-α)) t = cost (fun m => (m:ℝ) ^ (-α)) g → All GFB t) := by
  rcases h1.lt_or_eq with h | h
  · obtain ⟨c, c1, c2⟩ := wrep h0 h
    have B := thmB (ν := volume.restrict (Ioi (0:ℝ))) (φ := fun t => -t) (c := c) (κ := 0)
      (w := fun m => (m:ℝ) ^ (-α)) le_rfl
      ((ae_restrict_iff' measurableSet_Ioi).2 (Eventually.of_forall fun t ht => by
        have : (0:ℝ) < t := ht
        linarith))
      ((ae_restrict_iff' measurableSet_Ioi).2 (Eventually.of_forall fun t ht => (c1 t ht).le))
      (fun m hm => (c2 m (by omega)).1)
      (fun m hm => by rw [zero_add]; exact (c2 m (by omega)).2) hg e
    refine ⟨B.1, B.2 ?_⟩
    intro H
    rw [ae_restrict_iff' measurableSet_Ioi] at H
    have : ∀ᵐ t : ℝ, t ∉ Ioi (0:ℝ) := by
      filter_upwards [H] with t ht h'
      have p : (0:ℝ) < t := h'
      rcases ht h' with q | q
      · linarith
      · exact (c1 t h').ne' q
    have z : volume (Ioi (0:ℝ)) = 0 := by
      have := ae_iff.1 this
      simp only [not_not] at this
      exact this
    rw [Real.volume_Ioi] at z
    exact ENNReal.top_ne_zero z
  · subst h
    have e1 : (fun m : ℕ => (m:ℝ) ^ (-1:ℝ)) = wt 0 := by
      funext m; rw [rpow_neg_one, wt, sub_zero, one_div]
    rw [e1]
    exact ⟨gfb_le (by norm_num) hg e, fun h => gfb_unique (by norm_num) hg e h.le⟩

/-- **Theorem C.** -/
theorem thmC (α : ℝ) :
    (∀ g t : BT, All GFB g → t.n = g.n →
      cost (fun m => (m:ℝ) ^ (-α)) g ≤ cost (fun m => (m:ℝ) ^ (-α)) t) ↔ 0 ≤ α ∧ α ≤ 1 := by
  constructor
  · intro H
    constructor
    · by_contra hα
      push_neg at hα
      have g6 : All GFB (node (full 2) (full 1)) :=
        ⟨full_gfb 2, full_gfb 1, 2, 2, Or.inl ⟨rfl, rfl⟩, by norm_num, by norm_num⟩
      have := H (node (full 2) (full 1)) (node (gs 0) (gs 0)) g6 rfl
      simp only [cost, gs, full_cost, full_n, n] at this
      norm_num at this
      have lt : (3:ℝ) ^ (-α) < 6 ^ (-α) := rpow_lt_rpow (by norm_num) (by norm_num) (by linarith)
      linarith
    · by_contra hα
      push_neg at hα
      have l1 : Tendsto (fun k : ℕ => (2:ℝ) ^ (k + 1) + 1) atTop atTop :=
        tendsto_atTop_add_const_right _ _
          ((tendsto_pow_atTop_atTop_of_one_lt (by norm_num)).comp (tendsto_add_atTop_nat 1))
      have l2 : Tendsto (fun k : ℕ => ((2:ℝ) ^ (k + 1) + 1) ^ (-(α - 1))) atTop (𝓝 0) :=
        (tendsto_rpow_neg_atTop (by linarith)).comp l1
      have p3 : (0:ℝ) < (3:ℝ) ^ (-α) := by positivity
      obtain ⟨k, hk⟩ := (l2.eventually (gt_mem_nhds p3)).exists
      have := H (gs k) (node (full (k + 1)) leaf) (gs_gfb k) (by
        rw [gs_n]; simp only [n, full_n])
      have lo := gs_cost (w := fun m => (m:ℝ) ^ (-α)) (fun m => by positivity) k
      simp only [cost, full_cost, full_n, n] at this
      push_cast at this lo
      have X : (0:ℝ) < 2 ^ (k + 1) + 1 := by positivity
      have P1 : (1:ℝ) ≤ 2 ^ (k + 1) := one_le_pow₀ (by norm_num)
      rw [abs_of_nonneg (by linarith)] at this
      have q : ((2:ℝ) ^ (k + 1) - 1) * (2 ^ (k + 1) + 1) ^ (-α)
          ≤ (2 ^ (k + 1) + 1) ^ (-(α - 1)) := by
        rw [show -(α - 1) = -α + 1 by ring, rpow_add_one X.ne', mul_comm]
        exact mul_le_mul_of_nonneg_left (by linarith) (by positivity)
      linarith
  · rintro ⟨h0, h1⟩ g t hg e
    rcases h0.eq_or_lt with h | h
    · subst h
      simpa using colless_le hg e
    · exact (thmC_unique h h1 hg e).1

end TreeBal

#print axioms TreeBal.thmA
#print axioms TreeBal.f_formula
#print axioms TreeBal.good_succ
#print axioms TreeBal.good_other
#print axioms TreeBal.GFB_unique
#print axioms TreeBal.thmB
#print axioms TreeBal.thmC
#print axioms TreeBal.thmC_unique
