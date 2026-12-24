import Mathlib.Analysis.SpecialFunctions.ContinuousFunctionalCalculus.Rpow.IntegralRepresentation
import PBalCore

/-! For `1 ≤ p ≤ 2` and `n^(p-1) w(n)` nondecreasing, `∑ |a_v - b_v|^p w(n_v)` is least at the
maximally balanced tree. The induction is in `PBalCore.lean`. -/

set_option Elab.async false

open MeasureTheory Set

namespace PBal
namespace BT

/-! ### From `d^2 / (d + u n)` to `d^p n^(1-p)` -/

/-- the cost `d^p n^(1-p)` for the vertices with at least `s` leaves -/
noncomputable def Fc (p : ℝ) (s d j : ℕ) : ℝ := if s ≤ j then (d : ℝ) ^ p * (j : ℝ) ^ (1 - p) else 0

lemma Fc_one (s d j : ℕ) : Fc 1 s d j = Kc 1 0 s d j := by
  unfold Fc Kc K; split_ifs
  · rw [Real.rpow_one, sub_self, Real.rpow_zero, mul_one, one_mul, zero_mul, add_zero]
    by_cases h : (d : ℝ) = 0
    · rw [h]; simp
    · field_simp
  · rfl

lemma Fc_two (s d j : ℕ) : Fc 2 s d j = Kc 0 1 s d j := by
  unfold Fc Kc K; split_ifs
  · rw [show (1 : ℝ) - 2 = -1 by norm_num, Real.rpow_neg_one, Real.rpow_two, zero_mul, zero_add,
      one_mul, div_eq_mul_inv]
  · rfl

/-- one vertex: `d^p n^(1-p)` is an integral of `t^(p-2) d^2 / (d + t n)` -/
lemma Fc_integral {p : ℝ} {μ : Measure ℝ} (hp : p ∈ Ioo 1 2)
    (H : ∀ x ∈ Ici (0 : ℝ), IntegrableOn (fun t => Real.rpowIntegrand₀₁ (p - 1) t x) (Ioi 0) μ ∧
      x ^ (p - 1) = ∫ t in Ioi 0, Real.rpowIntegrand₀₁ (p - 1) t x ∂μ) (s d j : ℕ) (hj : 1 ≤ j) :
    IntegrableOn (fun t => t ^ (p - 2) * Kc 1 t s d j) (Ioi 0) μ ∧
      Fc p s d j = ∫ t in Ioi 0, t ^ (p - 2) * Kc 1 t s d j ∂μ := by
  unfold Fc Kc
  split_ifs with c
  · have j0 : (0 : ℝ) < j := by exact_mod_cast hj
    have d0 : (0 : ℝ) ≤ d := Nat.cast_nonneg d
    obtain ⟨h1, h2⟩ := H ((d : ℝ) / j) (by positivity : (0 : ℝ) ≤ (d : ℝ) / j)
    have E : EqOn (fun t => (d : ℝ) * Real.rpowIntegrand₀₁ (p - 1) t (d / j))
        (fun t => t ^ (p - 2) * K 1 t d j) (Ioi 0) := by
      intro t ht
      have t0 : (0 : ℝ) < t := ht
      simp only
      rw [Real.rpowIntegrand₀₁_eq_pow_div ⟨by linarith [hp.1], by linarith [hp.2]⟩ t0.le
        (by positivity), show p - 1 - 1 = p - 2 by ring]
      unfold K
      have : (0 : ℝ) < d + t * j := by positivity
      have : (0 : ℝ) < t + d / j := by positivity
      field_simp
      ring
    refine ⟨(integrableOn_congr_fun E measurableSet_Ioi).1 (h1.const_mul (d : ℝ)), ?_⟩
    rw [← setIntegral_congr_fun measurableSet_Ioi E, integral_const_mul, ← h2,
      Real.div_rpow d0 j0.le, show (1 : ℝ) - p = -(p - 1) by ring, Real.rpow_neg j0.le]
    by_cases h : (d : ℝ) = 0
    · rw [h, Real.zero_rpow (by linarith [hp.1])]; simp
    · have : (d : ℝ) ^ p = d * (d : ℝ) ^ (p - 1) := by
        rw [Real.rpow_sub_one h]; field_simp
      rw [this]; ring
  · simp

lemma cost_integral {p : ℝ} {μ : Measure ℝ} (hp : p ∈ Ioo 1 2)
    (H : ∀ x ∈ Ici (0 : ℝ), IntegrableOn (fun t => Real.rpowIntegrand₀₁ (p - 1) t x) (Ioi 0) μ ∧
      x ^ (p - 1) = ∫ t in Ioi 0, Real.rpowIntegrand₀₁ (p - 1) t x ∂μ) (s : ℕ) : ∀ T : BT,
    IntegrableOn (fun t => t ^ (p - 2) * cost (Kc 1 t s) T) (Ioi 0) μ ∧
      cost (Fc p s) T = ∫ t in Ioi 0, t ^ (p - 2) * cost (Kc 1 t s) T ∂μ
  | leaf => by simp [cost]
  | node l r => by
    obtain ⟨a1, a2⟩ := cost_integral hp H s l
    obtain ⟨b1, b2⟩ := cost_integral hp H s r
    obtain ⟨c1, c2⟩ := Fc_integral hp H s (dif l.n r.n) (l.n + r.n) (by have := n_pos l; omega)
    simp only [cost, mul_add]
    refine ⟨(a1.add b1).add c1, ?_⟩
    have k := integral_add (a1.add b1) c1
    simp only [Pi.add_apply] at k
    rw [k, integral_add a1 b1, a2, b2, c2]

/-- For the cost `d^p n^(1-p)` with `1 ≤ p ≤ 2`, restricted to the vertices with at least `s`
leaves, the maximally balanced tree is optimal. -/
theorem F_opt {p : ℝ} (h1 : 1 ≤ p) (h2 : p ≤ 2) {s : ℕ} (hs : 3 ≤ s) {g t : BT} (hg : IsMB g)
    (e : t.n = g.n) : cost (Fc p s) g ≤ cost (Fc p s) t := by
  rcases h1.eq_or_lt with rfl | h1
  · rw [show Fc 1 s = Kc 1 0 s by funext d j; exact Fc_one s d j]
    exact K_opt zero_le_one le_rfl (Or.inl one_pos) hs hg e
  rcases h2.eq_or_lt with rfl | h2
  · rw [show Fc 2 s = Kc 0 1 s by funext d j; exact Fc_two s d j]
    exact K_opt le_rfl zero_le_one (Or.inr one_pos) hs hg e
  obtain ⟨μ, H⟩ := Real.exists_measure_rpow_eq_integral_rpowIntegrand₀₁ (p := p - 1)
    ⟨by linarith, by linarith⟩
  obtain ⟨a1, a2⟩ := cost_integral ⟨h1, h2⟩ H s g
  obtain ⟨b1, b2⟩ := cost_integral ⟨h1, h2⟩ H s t
  rw [a2, b2]
  refine setIntegral_mono_on a1 b1 measurableSet_Ioi (fun u hu => ?_)
  have u0 : (0 : ℝ) < u := hu
  exact mul_le_mul_of_nonneg_left (K_opt zero_le_one u0.le (Or.inl one_pos) hs hg e)
    (Real.rpow_nonneg u0.le _)

/-- A tree that is not maximally balanced is worse for some threshold `s ≥ 4`. -/
theorem F_lt {p : ℝ} (h1 : 1 ≤ p) (h2 : p ≤ 2) : ∀ t : BT, ¬ IsMB t →
    ∃ s, 4 ≤ s ∧ s ≤ t.n ∧ ∀ g : BT, IsMB g → t.n = g.n → cost (Fc p s) g < cost (Fc p s) t
  | leaf, h => absurd trivial h
  | node l r, h => by
    have p1 := n_pos l; have p2 := n_pos r
    obtain ⟨l', el, gl⟩ := exists_mb l.n p1
    obtain ⟨r', er, gr⟩ := exists_mb r.n p2
    by_cases hl : IsMB l
    · by_cases hr : IsMB r
      · have h3 : 2 ≤ dif l.n r.n := by
          by_contra c; exact h ⟨hl, hr, by omega⟩
        have h4 : 4 ≤ l.n + r.n := by unfold dif at h3; omega
        refine ⟨l.n + r.n, h4, le_rfl, fun g hg e => ?_⟩
        -- below the root all costs vanish
        have small : ∀ t : BT, t.n < l.n + r.n → cost (Fc p (l.n + r.n)) t = 0 := by
          intro t
          induction t with
          | leaf => intro _; rfl
          | node a b ia ib =>
            intro k; simp only [n] at k
            simp only [cost, Fc]; rw [ia (by omega), ib (by omega), if_neg (by omega)]; ring
        have j0 : (0 : ℝ) < (((l.n + r.n : ℕ) : ℝ)) ^ (1 - p) :=
          Real.rpow_pos_of_pos (by exact_mod_cast (by omega : 0 < l.n + r.n)) _
        have t1 : (1 : ℝ) < ((dif l.n r.n : ℕ) : ℝ) ^ p :=
          Real.one_lt_rpow (by exact_mod_cast (by omega : 1 < dif l.n r.n)) (by linarith)
        cases g with
        | leaf => simp only [n] at e; omega
        | node a b =>
          simp only [n] at e
          have q1 := n_pos a; have q2 := n_pos b
          have hd := hg.2.2
          have t2 : ((dif a.n b.n : ℕ) : ℝ) ^ p ≤ 1 :=
            Real.rpow_le_one (Nat.cast_nonneg _) (by exact_mod_cast hd) (by linarith)
          simp only [cost, Fc]
          rw [small a (by omega), small b (by omega), small l (by omega), small r (by omega),
            ← e, if_pos le_rfl, if_pos le_rfl]
          have := mul_lt_mul_of_pos_right (t2.trans_lt t1) j0
          linarith
      · obtain ⟨s, s4, hs, H⟩ := F_lt h1 h2 r hr
        refine ⟨s, s4, by simp only [n]; omega, fun g hg e => ?_⟩
        have k1 := H r' gr er.symm
        have k2 := F_opt h1 h2 (by omega : 3 ≤ s) (t := node l r') hg
          (by rw [← e]; simp only [n]; rw [er])
        simp only [cost] at k2 ⊢; rw [er] at k2; linarith
    · obtain ⟨s, s4, hs, H⟩ := F_lt h1 h2 l hl
      refine ⟨s, s4, by simp only [n]; omega, fun g hg e => ?_⟩
      have k1 := H l' gl el.symm
      have k2 := F_opt h1 h2 (by omega : 3 ≤ s) (t := node l' r) hg
        (by rw [← e]; simp only [n]; rw [el])
      simp only [cost] at k2 ⊢; rw [el] at k2; linarith

/-! ### From thresholds to weights with `j^(p-1) w(j)` nondecreasing -/

/-- the coefficients of `w` with respect to the thresholds -/
def co (w : ℕ → ℝ) (s : ℕ) : ℝ := if s = 3 then w 3 else w s - w (s - 1)

lemma sum_co (w : ℕ → ℝ) {j : ℕ} (h : 3 ≤ j) : ∑ s ∈ Finset.Ico 3 (j + 1), co w s = w j := by
  induction j, h using Nat.le_induction with
  | base => simp [co]
  | succ j h ih => rw [Finset.sum_Ico_succ_top (by omega), ih, co, if_neg (by omega)]; simp

lemma sum_co' (w : ℕ → ℝ) {j N : ℕ} (h : 3 ≤ j) (hN : j ≤ N) :
    ∑ s ∈ Finset.Ico 3 (N + 1), co w s * (if s ≤ j then 1 else 0) = w j := by
  rw [← sum_co w h]
  symm
  apply Finset.sum_subset_zero_on_sdiff (Finset.Ico_subset_Ico_right (by omega))
  · intro x hx
    simp only [Finset.mem_sdiff, Finset.mem_Ico] at hx
    rw [if_neg (by omega), mul_zero]
  · intro x hx
    simp only [Finset.mem_Ico] at hx
    rw [if_pos (by omega), mul_one]

variable {N : ℕ} {p : ℝ}

lemma cost_eq_sum (hp : 0 < p) (w : ℕ → ℝ) (N : ℕ) : ∀ t : BT, t.n ≤ N →
    cost (fun d j => (d : ℝ) ^ p * w j) t =
      ∑ s ∈ Finset.Ico 3 (N + 1), co (fun j => (j : ℝ) ^ (p - 1) * w j) s * cost (Fc p s) t
  | leaf, _ => by simp [cost]
  | node l r, H => by
    have p1 := n_pos l; have p2 := n_pos r
    simp only [n] at H
    simp only [cost]
    rw [cost_eq_sum hp w N l (by omega), cost_eq_sum hp w N r (by omega),
      ← Finset.sum_add_distrib]
    by_cases c : 3 ≤ l.n + r.n
    · have h0 : (0 : ℝ) < ((l.n + r.n : ℕ) : ℝ) := by exact_mod_cast (by omega : 0 < l.n + r.n)
      have h1 : ((dif l.n r.n : ℕ) : ℝ) ^ p * w (l.n + r.n) =
          ((dif l.n r.n : ℕ) : ℝ) ^ p * ((l.n + r.n : ℕ) : ℝ) ^ (1 - p) *
            (((l.n + r.n : ℕ) : ℝ) ^ (p - 1) * w (l.n + r.n)) := by
        have : ((l.n + r.n : ℕ) : ℝ) ^ (1 - p) * ((l.n + r.n : ℕ) : ℝ) ^ (p - 1) = 1 := by
          rw [← Real.rpow_add h0]; simp
        linear_combination (-((dif l.n r.n : ℕ) : ℝ) ^ p * w (l.n + r.n)) * this
      rw [h1, ← sum_co' (fun j => (j : ℝ) ^ (p - 1) * w j) c H, Finset.mul_sum,
        ← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl (fun s _ => ?_)
      unfold Fc; split_ifs <;> ring
    · have e : dif l.n r.n = 0 := by unfold dif; omega
      rw [e, Nat.cast_zero, Real.zero_rpow hp.ne', zero_mul, add_zero]
      refine Finset.sum_congr rfl (fun s _ => ?_)
      unfold Fc; rw [Nat.cast_zero, Real.zero_rpow hp.ne']; simp; ring

lemma co_nonneg {u : ℕ → ℝ} (h0 : 3 ≤ N → 0 ≤ u 3)
    (mono : ∀ j, 3 ≤ j → j + 1 ≤ N → u j ≤ u (j + 1)) {s : ℕ} (hs : s ∈ Finset.Ico 3 (N + 1)) :
    0 ≤ co u s := by
  obtain ⟨s1, s2⟩ := Finset.mem_Ico.1 hs
  unfold co; split_ifs with c
  · exact h0 (by omega)
  · have := mono (s - 1) (by omega) (by omega)
    rw [show s - 1 + 1 = s by omega] at this; linarith

/-- **Theorem 1.** Let `1 ≤ p ≤ 2`. If `w(3) ≥ 0` and `j^(p-1) w(j)` is nondecreasing on
`{3,…,N}`, the maximally balanced tree has the least `∑ |a_v - b_v|^p w(n_v)` among the trees with
`N` leaves. -/
theorem thm1 (h1 : 1 ≤ p) (h2 : p ≤ 2) {w : ℕ → ℝ} (h0 : 3 ≤ N → 0 ≤ w 3)
    (mono : ∀ j : ℕ, 3 ≤ j → j + 1 ≤ N →
      (j : ℝ) ^ (p - 1) * w j ≤ ((j + 1 : ℕ) : ℝ) ^ (p - 1) * w (j + 1)) {g t : BT}
    (hg : IsMB g) (gN : g.n = N) (tN : t.n = N) :
    cost (fun d j => (d : ℝ) ^ p * w j) g ≤ cost (fun d j => (d : ℝ) ^ p * w j) t := by
  rw [cost_eq_sum (by linarith) w N g gN.le, cost_eq_sum (by linarith) w N t tN.le]
  exact Finset.sum_le_sum (fun s hs => mul_le_mul_of_nonneg_left
    (F_opt h1 h2 (Finset.mem_Ico.1 hs).1 hg (by omega))
    (co_nonneg (u := fun j => (j : ℝ) ^ (p - 1) * w j)
      (fun h => mul_nonneg (by positivity) (h0 h)) mono hs))

/-- **Theorem 1**, uniqueness: if `j^(p-1) w(j)` is strictly increasing on `{3,…,N}`, only the
maximally balanced tree has the least cost (up to exchanging children). -/
theorem thm1_unique (h1 : 1 ≤ p) (h2 : p ≤ 2) {w : ℕ → ℝ} (h0 : 3 ≤ N → 0 ≤ w 3)
    (mono : ∀ j : ℕ, 3 ≤ j → j + 1 ≤ N →
      (j : ℝ) ^ (p - 1) * w j < ((j + 1 : ℕ) : ℝ) ^ (p - 1) * w (j + 1)) {g t : BT}
    (hg : IsMB g) (gN : g.n = N) (tN : t.n = N) :
    cost (fun d j => (d : ℝ) ^ p * w j) t = cost (fun d j => (d : ℝ) ^ p * w j) g ↔ Iso g t := by
  have mono' := fun j a b => (mono j a b).le
  constructor
  · intro q
    refine mb_iso g t hg ?_ (by omega)
    by_contra c
    obtain ⟨s, s4, hs, hlt⟩ := F_lt h1 h2 t c
    have : cost (fun d j => (d : ℝ) ^ p * w j) g < cost (fun d j => (d : ℝ) ^ p * w j) t := by
      rw [cost_eq_sum (by linarith) w N g gN.le, cost_eq_sum (by linarith) w N t tN.le]
      refine Finset.sum_lt_sum (fun s hs => mul_le_mul_of_nonneg_left
        (F_opt h1 h2 (Finset.mem_Ico.1 hs).1 hg (by omega))
        (co_nonneg (u := fun j => (j : ℝ) ^ (p - 1) * w j)
          (fun h => mul_nonneg (by positivity) (h0 h)) mono' hs))
        ⟨s, Finset.mem_Ico.2 ⟨by omega, by omega⟩,
          mul_lt_mul_of_pos_left (hlt g hg (by omega)) ?_⟩
      unfold co; rw [if_neg (by omega)]
      have := mono (s - 1) (by omega) (by omega)
      rw [show s - 1 + 1 = s by omega] at this; linarith
    linarith
  · intro i
    exact le_antisymm (thm1 h1 h2 h0 mono' (i.mb.2 hg) tN gN) (thm1 h1 h2 h0 mono' hg gN tN)

/-! ### General costs -/

/-- hypotheses of Theorem 2 -/
structure Hyp (p : ℝ) (h : ℕ → ℕ → ℝ) (N : ℕ) : Prop where
  zero : ∀ j, 2 ≤ j → j ≤ N → h 0 j = 0
  nonneg : 3 ≤ N → 0 ≤ h 1 3
  mono : ∀ j : ℕ, 3 ≤ j → j + 1 ≤ N →
    (j : ℝ) ^ (p - 1) * h 1 j ≤ ((j + 1 : ℕ) : ℝ) ^ (p - 1) * h 1 (j + 1)
  pow : ∀ d j : ℕ, 2 ≤ d → d + 2 ≤ j → j ≤ N → (d : ℝ) ^ p * h 1 j ≤ h d j

variable {h : ℕ → ℕ → ℝ}

lemma vertex_le (hp : 0 < p) (H : Hyp p h N) {a b : ℕ} (ha : 1 ≤ a) (hb : 1 ≤ b) (e : a + b ≤ N) :
    ((dif a b : ℕ) : ℝ) ^ p * h 1 (a + b) ≤ h (dif a b) (a + b) := by
  rcases Nat.lt_or_ge (dif a b) 2 with c | c
  · interval_cases k : dif a b
    · rw [H.zero _ (by omega) e, Nat.cast_zero, Real.zero_rpow hp.ne', zero_mul]
    · simp
  · exact H.pow _ _ c (by unfold dif; omega) e

lemma cost_ge (hp : 0 < p) (H : Hyp p h N) : ∀ t : BT, t.n ≤ N → cost (fun d j => (d : ℝ) ^ p * h 1 j) t ≤ cost h t
  | leaf, _ => le_rfl
  | node l r, e => by
    have p1 := n_pos l; have p2 := n_pos r
    simp only [n] at e
    have := cost_ge hp H l (by omega); have := cost_ge hp H r (by omega)
    have := vertex_le hp H p1 p2 e
    simp only [cost]; linarith

lemma cost_mb (hp : 0 < p) (H : Hyp p h N) : ∀ t : BT, IsMB t → t.n ≤ N →
    cost h t = cost (fun d j => (d : ℝ) ^ p * h 1 j) t
  | leaf, _, _ => rfl
  | node l r, ⟨h1, h2, h3⟩, e => by
    have p1 := n_pos l; have p2 := n_pos r
    simp only [n] at e
    simp only [cost]
    rw [cost_mb hp H l h1 (by omega), cost_mb hp H r h2 (by omega)]
    interval_cases k : dif l.n r.n
    · rw [H.zero _ (by omega) e, Nat.cast_zero, Real.zero_rpow hp.ne', zero_mul]
    · simp

/-- **Theorem 2.** Costs `h(|a_v - b_v|, n_v)`. -/
theorem thm2 (h1 : 1 ≤ p) (h2 : p ≤ 2) (H : Hyp p h N) {g t : BT} (hg : IsMB g) (gN : g.n = N)
    (tN : t.n = N) : cost h g ≤ cost h t := by
  have hp : 0 < p := by linarith
  rw [cost_mb hp H g hg gN.le]
  exact (thm1 h1 h2 (w := fun j => h 1 j) H.nonneg H.mono hg gN tN).trans (cost_ge hp H t tN.le)

lemma mb_of_eq (hp : 0 < p) (H : Hyp p h N) (S : ∀ d j : ℕ, 2 ≤ d → d + 2 ≤ j → j ≤ N → (d : ℝ) ^ p * h 1 j < h d j) :
    ∀ t : BT, t.n ≤ N → cost h t = cost (fun d j => (d : ℝ) ^ p * h 1 j) t → IsMB t
  | leaf, _, _ => trivial
  | node l r, e, q => by
    have p1 := n_pos l; have p2 := n_pos r
    simp only [n] at e
    have a1 := cost_ge hp H l (by omega); have a2 := cost_ge hp H r (by omega)
    have a3 := vertex_le hp H p1 p2 e
    simp only [cost] at q
    refine ⟨mb_of_eq hp H S l (by omega) (by linarith), mb_of_eq hp H S r (by omega) (by linarith), ?_⟩
    by_contra c
    have := S (dif l.n r.n) (l.n + r.n) (by omega) (by unfold dif; omega) e
    linarith

/-- **Theorem 2**, uniqueness: if `h(d,n) > d^p h(1,n)` for `d ≥ 2`, only the maximally balanced
tree has the least cost (up to exchanging children). -/
theorem thm2_unique (h1 : 1 ≤ p) (h2 : p ≤ 2) (H : Hyp p h N)
    (S : ∀ d j : ℕ, 2 ≤ d → d + 2 ≤ j → j ≤ N → (d : ℝ) ^ p * h 1 j < h d j)
    {g t : BT} (hg : IsMB g) (gN : g.n = N) (tN : t.n = N) :
    cost h t = cost h g ↔ Iso g t := by
  have hp : 0 < p := by linarith
  constructor
  · intro e
    refine mb_iso g t hg (mb_of_eq hp H S t tN.le (le_antisymm ?_ (cost_ge hp H t tN.le)))
      (by omega)
    rw [e, cost_mb hp H g hg gN.le]
    exact thm1 h1 h2 (w := fun j => h 1 j) H.nonneg H.mono hg gN tN
  · intro i
    exact le_antisymm (thm2 h1 h2 H (i.mb.2 hg) tN gN) (thm2 h1 h2 H hg gN tN)

end BT
end PBal

#print axioms PBal.BT.thm1
#print axioms PBal.BT.thm1_unique
#print axioms PBal.BT.thm2
#print axioms PBal.BT.thm2_unique
