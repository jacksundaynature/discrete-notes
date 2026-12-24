import MidMain
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Topology.Order.DenselyOrdered

/-! Trees: the optimal tree for `w(n) = 1/(n-θ)`, `1 < θ < 2`, and mixtures over `[1,2]`. -/

namespace TreeBalMid

/-- Rooted binary trees (ordered; the order of the two children does not matter below). -/
inductive BT where
  | leaf : BT
  | node : BT → BT → BT

namespace BT

/-- number of leaves -/
def n : BT → ℕ
  | leaf => 1
  | node l r => l.n + r.n

lemma n_pos : ∀ t : BT, 1 ≤ t.n
  | leaf => le_rfl
  | node l r => by have := n_pos l; simp only [n]; omega

/-- `∑_v |a_v - b_v| w(n_v)` over the inner vertices `v`. -/
noncomputable def cost (w : ℕ → ℝ) : BT → ℝ
  | leaf => 0
  | node l r => cost w l + cost w r + |(l.n : ℝ) - r.n| * w (l.n + r.n)

/-- every inner vertex is split according to `S` -/
def All (S : ℕ → ℕ → Prop) : BT → Prop
  | leaf => True
  | node l r => All S l ∧ All S r ∧ S l.n r.n

/-- equality of trees up to exchanging the two children at inner vertices -/
inductive Iso : BT → BT → Prop
  | leaf : Iso leaf leaf
  | node {l r l' r' : BT} : Iso l l' → Iso r r' → Iso (node l r) (node l' r')
  | swap {l r l' r' : BT} : Iso l r' → Iso r l' → Iso (node l r) (node l' r')

end BT

open BT

/-- weight `1/(n-θ)` -/
noncomputable def wt (θ : ℝ) (n : ℕ) : ℝ := 1 / ((n : ℝ) - θ)

variable {θ : ℝ}

lemma cost_node (θ : ℝ) (l r : BT) :
    cost (wt θ) (node l r) = cost (wt θ) l + cost (wt θ) r + h θ l.n r.n := by
  simp only [cost, wt, h]; push_cast; rw [mul_one_div]

theorem le_cost (hθ : 1 < θ ∧ θ < 2) : ∀ t : BT, f θ t.n ≤ cost (wt θ) t
  | leaf => by simp [n, cost, f_one]
  | node l r => by
    rw [cost_node]
    have := (main hθ _ l.n r.n (n_pos l) (n_pos r) rfl).1
    have := le_cost hθ l; have := le_cost hθ r
    simp only [n]; linarith

theorem cost_eq_iff (hθ : 1 < θ ∧ θ < 2) : ∀ t : BT, cost (wt θ) t = f θ t.n ↔ All Good t
  | leaf => by simp [n, cost, f_one, All]
  | node l r => by
    rw [cost_node]
    have m := main hθ _ l.n r.n (n_pos l) (n_pos r) rfl
    have h1 := le_cost hθ l; have h2 := le_cost hθ r
    have i1 := cost_eq_iff hθ l; have i2 := cost_eq_iff hθ r
    simp only [n, All]
    rw [← i1, ← i2]
    constructor
    · intro e
      have m1 := m.1
      exact ⟨by linarith, by linarith, m.2 (by linarith)⟩
    · rintro ⟨e1, e2, g⟩
      rw [e1, e2, Good.eq hθ (n_pos l) (n_pos r) g]

/-- For every `m ≥ 1` there is a tree with `m` leaves and only `Good` splits. -/
theorem exists_good : ∀ m : ℕ, 1 ≤ m → ∃ t : BT, t.n = m ∧ All Good t := by
  intro m
  induction m using Nat.strong_induction_on with
  | _ m IH =>
  intro hm
  have mk : ∀ a b, 1 ≤ a → 1 ≤ b → a + b = m → Good a b → ∃ t : BT, t.n = m ∧ All Good t := by
    intro a b h1 h2 h3 h4
    obtain ⟨t1, e1, g1⟩ := IH a (by omega) h1
    obtain ⟨t2, e2, g2⟩ := IH b (by omega) h2
    exact ⟨node t1 t2, by simp only [n]; omega, g1, g2, by rw [e1, e2]; exact h4⟩
  have h32 : (1:ℝ) < 3 / 2 := by norm_num
  rcases types (θ := 3 / 2) hm with ⟨k, e⟩ | ⟨-, p, hp, e⟩ | ⟨k, r, e, h1, h2, h3⟩ | ⟨k, r, e, h1, h2, h3⟩
  · rcases k with _ | k
    · exact ⟨leaf, by simp [n, e], trivial⟩
    · have pk := Nat.two_pow_pos k
      exact mk (2 ^ k) (2 ^ k) pk pk (by rw [e, pow_succ]; ring)
        ⟨k, 2 ^ k, Or.inl ⟨rfl, rfl⟩, Or.inr ⟨by omega, by rw [pow_succ]; omega, by
          rintro ⟨h, -⟩; omega⟩⟩
  · exact mk (2 ^ p) 1 (Nat.two_pow_pos p) le_rfl e.symm ⟨p, 1, Or.inl ⟨rfl, rfl⟩, Or.inl rfl⟩
  · have pk := Nat.two_pow_pos k
    exact mk r (2 ^ (k + 1)) (by omega) (Nat.two_pow_pos _) e.symm
      ⟨k + 1, r, Or.inr ⟨rfl, rfl⟩, Or.inr ⟨by rw [pow_succ]; omega, by
        rw [pow_succ 2 (k + 1)]; omega, by rintro ⟨h, -⟩; omega⟩⟩
  · have pk := Nat.two_pow_pos k
    exact mk (2 ^ k + r) (2 ^ k) (by omega) pk e.symm
      ⟨k, _, Or.inr ⟨rfl, rfl⟩, Or.inr ⟨by omega, by rw [pow_succ]; omega, by
        rintro ⟨h, -⟩; have := h3 h32; omega⟩⟩

/-- There is only one such tree. -/
theorem good_iso : ∀ g t : BT, All Good g → All Good t → t.n = g.n → Iso g t
  | leaf, leaf, _, _, _ => Iso.leaf
  | leaf, node l r, _, _, e => by
    have := n_pos l; have := n_pos r; simp only [n] at e; omega
  | node l r, leaf, _, _, e => by
    have := n_pos l; have := n_pos r; simp only [n] at e; omega
  | node l r, node l' r', ⟨g1, g2, g3⟩, ⟨t1, t2, t3⟩, e => by
    simp only [n] at e
    rcases Good_unique t3 g3 e with ⟨a, b⟩ | ⟨a, b⟩
    · exact Iso.node (good_iso l l' g1 t1 a) (good_iso r r' g2 t2 b)
    · exact Iso.swap (good_iso l r' g1 t2 b) (good_iso r l' g2 t1 a)

/-- **Theorem D.** For `1 < θ < 2` and `w(n) = 1/(n-θ)` the tree `g` whose splits are all `Good`
is optimal, and it is the only optimal tree with the same number of leaves. -/
theorem thmD (hθ : 1 < θ ∧ θ < 2) {g t : BT} (hg : All Good g) (e : t.n = g.n) :
    cost (wt θ) g ≤ cost (wt θ) t ∧ (cost (wt θ) t = cost (wt θ) g → Iso g t) := by
  have h0 := (cost_eq_iff hθ g).2 hg
  have h1 := le_cost hθ t
  rw [e, ← h0] at h1
  exact ⟨h1, fun h2 => good_iso g t hg ((cost_eq_iff hθ t).1 (by rw [h2, h0, e])) e⟩

/-- The splits of the optimal tree: `(2^k,1)` at `2^k+1` leaves, and otherwise the split of the
"greedy from the bottom" tree. -/
theorem good_iff {a b : ℕ} (ha : 1 ≤ a) (hb : 1 ≤ b) : Good a b ↔
    ((∃ k, 1 ≤ k ∧ a + b = 2 ^ k + 1) ∧ (a = 1 ∨ b = 1)) ∨
    ((¬ ∃ k, 1 ≤ k ∧ a + b = 2 ^ k + 1) ∧ ∃ s x : ℕ, ((a = 2 ^ s ∧ b = x) ∨ (a = x ∧ b = 2 ^ s)) ∧
      2 ^ s ≤ 2 * x ∧ x ≤ 2 ^ (s + 1)) := by
  by_cases c : ∃ k, 1 ≤ k ∧ a + b = 2 ^ k + 1
  · have : ((∃ k, 1 ≤ k ∧ a + b = 2 ^ k + 1) ∧ (a = 1 ∨ b = 1)) ∨
      ((¬ ∃ k, 1 ≤ k ∧ a + b = 2 ^ k + 1) ∧ ∃ s x : ℕ, ((a = 2 ^ s ∧ b = x) ∨ (a = x ∧ b = 2 ^ s)) ∧
      2 ^ s ≤ 2 * x ∧ x ≤ 2 ^ (s + 1)) ↔ (a = 1 ∨ b = 1) :=
      ⟨fun H => H.elim And.right (fun H => absurd c H.1), fun H => Or.inl ⟨c, H⟩⟩
    rw [this]
    obtain ⟨k, hk, e⟩ := c
    have pk := Nat.two_pow_pos k
    constructor
    · intro H
      have := Good_unique H (⟨k, 1, Or.inl ⟨rfl, rfl⟩, Or.inl rfl⟩ : Good (2 ^ k) 1) e
      omega
    · rintro (h | h)
      · exact ⟨k, 1, Or.inr ⟨h, by omega⟩, Or.inl rfl⟩
      · exact ⟨k, 1, Or.inl ⟨by omega, h⟩, Or.inl rfl⟩
  · constructor
    · rintro ⟨s, x, h1, h2⟩
      refine Or.inr ⟨c, s, x, h1, ?_⟩
      rcases h2 with h2 | ⟨h2, h3, -⟩
      · have s0 : s = 0 := by
          by_contra h0
          exact c ⟨s, by omega, by omega⟩
        subst s0; subst h2; norm_num
      · exact ⟨h2, h3⟩
    · rintro (⟨h, -⟩ | ⟨-, s, x, h1, h2, h3⟩)
      · exact absurd h c
      · refine ⟨s, x, h1, Or.inr ⟨h2, h3, ?_⟩⟩
        rintro ⟨h4, h5⟩
        exact c ⟨s + 1, by omega, by rw [pow_succ]; omega⟩

/-! ### The closed interval and mixtures -/

open Filter Topology MeasureTheory

lemma cost_cont (t : BT) : ContinuousOn (fun θ : ℝ => cost (wt θ) t) (Set.Icc 1 2) := by
  induction t with
  | leaf => simpa [cost] using continuousOn_const
  | node l r i1 i2 =>
    simp only [cost_node]
    refine (i1.add i2).add ?_
    have h1 := n_pos l; have h2 := n_pos r
    by_cases c : 3 ≤ l.n + r.n
    · have c' : (3:ℝ) ≤ (l.n:ℝ) + r.n := by exact_mod_cast c
      unfold h
      refine continuousOn_const.div (continuousOn_const.sub continuousOn_id) ?_
      intro x hx
      have := hx.2
      exact (by linarith : (0:ℝ) < (l.n:ℝ) + r.n - x).ne'
    · have e1 : l.n = 1 := by omega
      have e2 : r.n = 1 := by omega
      rw [e1, e2]; simpa [h] using continuousOn_const

/-- The same tree is optimal (possibly not alone) for `θ = 1` and `θ = 2`. -/
theorem le_closed (hθ : θ ∈ Set.Icc (1:ℝ) 2) {g t : BT} (hg : All Good g) (e : t.n = g.n) :
    cost (wt θ) g ≤ cost (wt θ) t := by
  have cl : closure (Set.Ioo (1:ℝ) 2) = Set.Icc 1 2 := closure_Ioo (by norm_num)
  exact le_on_closure (s := Set.Ioo (1:ℝ) 2) (fun x hx => (thmD ⟨hx.1, hx.2⟩ hg e).1)
    (by rw [cl]; exact cost_cont g) (by rw [cl]; exact cost_cont t) (by rw [cl]; exact hθ)

/-- **Corollary.** `w(n) = ∫ dμ(θ)/(n-θ)` with a finite measure `μ` concentrated on `[1,2]`. -/
theorem corD {μ : Measure ℝ} [IsFiniteMeasure μ] (hμ : ∀ᵐ x ∂μ, x ∈ Set.Icc (1:ℝ) 2) {w : ℕ → ℝ}
    (hw : ∀ n : ℕ, 3 ≤ n → w n = ∫ x, wt x n ∂μ) {g t : BT} (hg : All Good g) (e : t.n = g.n) :
    cost w g ≤ cost w t ∧ (μ (Set.Ioo 1 2) ≠ 0 → cost w t = cost w g → Iso g t) := by
  have int : ∀ n : ℕ, 3 ≤ n → Integrable (fun x => wt x n) μ := by
    intro n hn
    have hn' : (3:ℝ) ≤ n := by exact_mod_cast hn
    refine ⟨?_, HasFiniteIntegral.of_bounded (C := 1) ?_⟩
    · unfold wt
      exact ((measurable_const.sub measurable_id).const_div 1).aestronglyMeasurable
    · filter_upwards [hμ] with x hx
      have := hx.2
      unfold wt
      rw [Real.norm_eq_abs, abs_of_nonneg (by apply one_div_nonneg.2; linarith),
        div_le_one (by linarith)]
      linarith
  have mix : ∀ t : BT, Integrable (fun x => cost (wt x) t) μ ∧
      cost w t = ∫ x, cost (wt x) t ∂μ := by
    intro t
    induction t with
    | leaf => simp [cost]
    | node l r i1 i2 =>
      have key : Integrable (fun x => |(l.n:ℝ) - r.n| * wt x (l.n + r.n)) μ ∧
          |(l.n:ℝ) - r.n| * w (l.n + r.n) = ∫ x, |(l.n:ℝ) - r.n| * wt x (l.n + r.n) ∂μ := by
        by_cases c3 : 3 ≤ l.n + r.n
        · exact ⟨(int _ c3).const_mul _, by rw [integral_const_mul, hw _ c3]⟩
        · have h1 := n_pos l; have h2 := n_pos r
          have e1 : l.n = 1 := by omega
          have e2 : r.n = 1 := by omega
          rw [e1, e2]; simp
      simp only [cost]
      refine ⟨(i1.1.add i2.1).add key.1, ?_⟩
      have j1 := integral_add (i1.1.add i2.1) key.1
      simp only [Pi.add_apply] at j1
      rw [j1, integral_add i1.1 i2.1, key.2, i1.2, i2.2]
  obtain ⟨a1, a2⟩ := mix g
  obtain ⟨b1, b2⟩ := mix t
  have hle : ∀ᵐ x ∂μ, cost (wt x) g ≤ cost (wt x) t := by
    filter_upwards [hμ] with x hx
    exact le_closed hx hg e
  refine ⟨by rw [a2, b2]; exact integral_mono_ae a1 b1 hle, fun hne heq => ?_⟩
  have z : ∫ x, (cost (wt x) t - cost (wt x) g) ∂μ = 0 := by
    rw [integral_sub b1 a1]; linarith
  have z' := (integral_eq_zero_iff_of_nonneg_ae
    (by filter_upwards [hle] with x h; simpa using h) (b1.sub a1)).1 z
  by_contra hno
  apply hne
  have : ∀ᵐ x ∂μ, x ∉ Set.Ioo (1:ℝ) 2 := by
    filter_upwards [z'] with x h3 h4
    apply hno
    simp only [Pi.zero_apply, Pi.sub_apply] at h3
    exact (thmD ⟨h4.1, h4.2⟩ hg e).2 (by linarith)
  rw [ae_iff] at this
  refine (congrArg μ ?_).trans this
  ext x; simp

end TreeBalMid

#print axioms TreeBalMid.thmD
#print axioms TreeBalMid.exists_good
#print axioms TreeBalMid.good_iff
#print axioms TreeBalMid.corD
