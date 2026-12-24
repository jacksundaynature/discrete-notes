import TBMain

/-! Trees, the index `I₂`, and general weights. -/

namespace TreeBal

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

/-- `∑_{v : n_v > 2} |a_v - b_v| / (n_v - 2)`. -/
noncomputable def I2sum : BT → ℝ
  | leaf => 0
  | node l r => I2sum l + I2sum r +
      if 2 < l.n + r.n then |(l.n : ℝ) - r.n| / ((l.n : ℝ) + r.n - 2) else 0

/-- The `I₂` (equal weights Colless) index. -/
noncomputable def I2 (t : BT) : ℝ := 1 / ((t.n : ℝ) - 2) * I2sum t

/-- every inner vertex is split according to `S` -/
def All (S : ℕ → ℕ → Prop) : BT → Prop
  | leaf => True
  | node l r => All S l ∧ All S r ∧ S l.n r.n

end BT

open BT

/-- The split of the "greedy from the bottom" tree: `{2^s, x}` with `2^(s-1) ≤ x ≤ 2^(s+1)`. -/
def GFB (a b : ℕ) : Prop := ∃ s x : ℕ, ((a = 2 ^ s ∧ b = x) ∨ (a = x ∧ b = 2 ^ s)) ∧
  2 ^ s ≤ 2 * x ∧ x ≤ 2 ^ (s + 1)

/-- weight `1/(n-θ)` -/
noncomputable def wt (θ : ℝ) (n : ℕ) : ℝ := 1 / ((n : ℝ) - θ)

variable {θ : ℝ}

lemma cost_node (θ : ℝ) (l r : BT) :
    cost (wt θ) (node l r) = cost (wt θ) l + cost (wt θ) r + h θ l.n r.n := by
  simp only [cost, wt, h]; push_cast; rw [mul_one_div]

lemma I2sum_eq : ∀ t : BT, I2sum t = cost (wt 2) t
  | leaf => rfl
  | node l r => by
    rw [cost_node, I2sum, I2sum_eq l, I2sum_eq r]
    congr 1
    split_ifs with c
    · rfl
    · have h1 := n_pos l; have h2 := n_pos r
      have e1 : l.n = 1 := by omega
      have e2 : r.n = 1 := by omega
      rw [e1, e2]; simp [h]

/-- Lower bound for every tree. -/
theorem le_cost (hθ : θ = 2 ∨ θ ≤ 1) : ∀ t : BT, f θ t.n ≤ cost (wt θ) t
  | leaf => by simp [n, cost, f_one]
  | node l r => by
    rw [cost_node]
    have := (main hθ _ l.n r.n (n_pos l) (n_pos r) rfl).1
    have := le_cost hθ l; have := le_cost hθ r
    simp only [n]; linarith

/-- The trees that attain the bound. -/
theorem cost_eq_iff (hθ : θ = 2 ∨ θ ≤ 1) : ∀ t : BT,
    cost (wt θ) t = f θ t.n ↔ All (Good θ) t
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

lemma exists_good (hθ : θ = 2 ∨ θ ≤ 1) : ∀ m : ℕ, 1 ≤ m → ∃ t : BT, t.n = m ∧ All (Good θ) t := by
  intro m
  induction m using Nat.strong_induction_on with
  | _ m IH =>
  intro hm
  have mk : ∀ a b, 1 ≤ a → 1 ≤ b → a + b = m → Good θ a b → ∃ t : BT, t.n = m ∧ All (Good θ) t := by
    intro a b h1 h2 h3 h4
    obtain ⟨t1, e1, g1⟩ := IH a (by omega) h1
    obtain ⟨t2, e2, g2⟩ := IH b (by omega) h2
    exact ⟨node t1 t2, by simp only [n]; omega, g1, g2, by rw [e1, e2]; exact h4⟩
  rcases types (θ := θ) hm with ⟨k, e⟩ | ⟨ht, p, hp, e⟩ | ⟨k, r, e, h1, h2, h3⟩ | ⟨k, r, e, h1, h2, h3⟩
  · rcases k with _ | k
    · exact ⟨leaf, by simp [n, e], trivial⟩
    · have pk := Nat.two_pow_pos k
      exact mk (2 ^ k) (2 ^ k) pk pk (by rw [e, pow_succ]; ring)
        ⟨k, 2 ^ k, Or.inl ⟨rfl, rfl⟩, Or.inl ⟨by omega, by rw [pow_succ]; omega, by
          rintro ⟨-, h, -⟩; omega⟩⟩
  · exact mk (2 ^ p) 1 (Nat.two_pow_pos p) le_rfl e.symm
      ⟨p, 1, Or.inl ⟨rfl, rfl⟩, Or.inr (Or.inl ⟨ht, Or.inl rfl⟩)⟩
  · have pk := Nat.two_pow_pos k
    exact mk r (2 ^ (k + 1)) (by omega) (Nat.two_pow_pos _) e.symm
      ⟨k + 1, r, Or.inr ⟨rfl, rfl⟩, Or.inl ⟨by rw [pow_succ]; omega, by
        rw [pow_succ 2 (k + 1)]; omega, by rintro ⟨-, h, -⟩; omega⟩⟩
  · have pk := Nat.two_pow_pos k
    exact mk (2 ^ k + r) (2 ^ k) (by omega) pk e.symm
      ⟨k, _, Or.inr ⟨rfl, rfl⟩, Or.inl ⟨by omega, by rw [pow_succ]; omega, by
        rintro ⟨t, h, -⟩; have := h3 t; omega⟩⟩

/-! ### Theorem A -/

/-- binary-digit formula for the minimum -/
theorem f_formula {j i r : ℕ} (hj : 2 ^ j ≤ r) (hj2 : r ≤ 2 ^ (j + 1)) (h2 : θ = 2 → 2 ≤ r) :
    f θ (2 ^ (j + 1 + i) + r) = f θ r + (2 ^ (j + 1) - r) / (2 ^ (j + 1) + r - θ)
      + ∑ m ∈ Finset.range i, (r : ℝ) / (2 ^ (j + 2 + m) + r - θ) := by
  have hr : 1 ≤ r := (Nat.two_pow_pos j).trans_le hj
  induction i with
  | zero =>
    rw [add_zero, f_H hj hj2 h2, h_of_ge (by exact_mod_cast hj2)]
    push_cast
    rw [Finset.sum_range_zero, add_zero, add_comm (r:ℝ)]
  | succ i ih =>
    have JP : 2 ^ (j + 1) ≤ 2 ^ (j + 1 + i) := Nat.pow_le_pow_right (by norm_num) (by omega)
    rw [show j + 1 + (i + 1) = j + 1 + i + 1 by ring, f_step hr (hj2.trans JP) h2, ih,
      Finset.sum_range_succ, show (2:ℝ) ^ (j + 2 + i) = 2 * 2 ^ (j + 1 + i) by ring]
    ring

/-- `f 2 n / (n-2)` is the least value of `I₂` on trees with `n ≥ 3` leaves, and the minimizing
trees are exactly those in which every inner vertex has a split listed in `Good 2`. -/
theorem thmA (m : ℕ) (hm : 3 ≤ m) :
    (∀ t : BT, t.n = m → 1 / ((m : ℝ) - 2) * f 2 m ≤ I2 t) ∧
    (∀ t : BT, t.n = m → (I2 t = 1 / ((m : ℝ) - 2) * f 2 m ↔ All (Good 2) t)) ∧
    (∃ t : BT, t.n = m ∧ All (Good 2) t) := by
  have h3 : (3:ℝ) ≤ m := by exact_mod_cast hm
  have pos : 0 < 1 / ((m : ℝ) - 2) := one_div_pos.2 (by linarith)
  refine ⟨?_, ?_, exists_good (Or.inl rfl) m (by omega)⟩
  · rintro t rfl
    unfold I2; rw [I2sum_eq]
    exact mul_le_mul_of_nonneg_left (le_cost (Or.inl rfl) t) pos.le
  · rintro t rfl
    unfold I2; rw [I2sum_eq, ← cost_eq_iff (Or.inl rfl) t]
    exact ⟨fun e => mul_left_cancel₀ pos.ne' e, fun e => by rw [e]⟩

lemma pow_cmp {s t : ℕ} : s = t ∨ 2 * 2 ^ s ≤ 2 ^ t ∨ 2 * 2 ^ t ≤ 2 ^ s := by
  rcases lt_trichotomy s t with c | c | c
  · right; left; rw [← pow_succ']; exact Nat.pow_le_pow_right (by norm_num) c
  · exact Or.inl c
  · right; right; rw [← pow_succ']; exact Nat.pow_le_pow_right (by norm_num) c

/-- A GFB split is determined by the number of leaves. -/
theorem GFB_unique {a b c d : ℕ} (h1 : GFB a b) (h2 : GFB c d) (e : a + b = c + d) :
    (a = c ∧ b = d) ∨ (a = d ∧ b = c) := by
  obtain ⟨s, x, h1, h3, h4⟩ := h1
  obtain ⟨t, y, h2, h5, h6⟩ := h2
  rw [pow_succ] at h4 h6
  rcases pow_cmp (s := s) (t := t) with r | r | r
  · subst r; omega
  · omega
  · omega

/-- Splits at a vertex with `2^k + 1` leaves. -/
theorem good_succ {k a b : ℕ} (hk : 2 ≤ k) (e : a + b = 2 ^ k + 1) (ha : 1 ≤ a) (hb : 1 ≤ b) :
    Good 2 a b ↔ (a = 2 ^ k ∧ b = 1) ∨ (a = 1 ∧ b = 2 ^ k) := by
  have k4 : 4 ≤ 2 ^ k := by
    calc 4 = 2 ^ 2 := rfl
      _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) hk
  constructor
  · rintro ⟨s, x, h1, h2⟩
    have ps := Nat.two_pow_pos s
    have hx : x ≠ 2 → (s = 0 ↔ 2 ^ s = 1) := fun _ => by
      constructor
      · rintro rfl; rfl
      · intro h; by_contra h0; have := two_le_pow (Nat.pos_of_ne_zero h0); omega
    have hs : s = 0 ∨ 2 ∣ 2 ^ s := by
      rcases s with _ | s
      · left; rfl
      · right; exact dvd_pow_self 2 (by omega)
    have hk2 : 4 ∣ 2 ^ k := by
      rw [show 4 = 2 ^ 2 by rfl]; exact pow_dvd_pow 2 hk
    rcases h2 with ⟨h3, h4, h5⟩ | ⟨-, h | h⟩ | ⟨h, -⟩
    · rw [pow_succ] at h4
      have : ¬ (x = 2 ^ s + 1 ∧ 1 ≤ s) := fun h => h5 ⟨rfl, h⟩
      rcases pow_cmp (s := s + 1) (t := k) with r | r | r
      · rw [← r, pow_succ] at e k4
        exfalso
        rcases hs with rfl | hs
        · simp at k4
        · exact this ⟨by omega, by by_contra h0; have : s = 0 := by omega
                                   subst this; simp at k4⟩
      · rw [pow_succ] at r; omega
      · rw [pow_succ] at r
        have : 2 ^ k ≠ 2 ^ s ∨ True := Or.inr trivial
        omega
    · omega
    · subst h; rcases hs with rfl | hs <;> [(simp at h1; omega); omega]
    · norm_num at h
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
    · exact ⟨k, 1, Or.inl ⟨rfl, rfl⟩, Or.inr (Or.inl ⟨rfl, Or.inl rfl⟩)⟩
    · exact ⟨k, 1, Or.inr ⟨rfl, rfl⟩, Or.inr (Or.inl ⟨rfl, Or.inl rfl⟩)⟩

/-- Splits at a vertex whose number of leaves is not `2^k + 1`, `k ≥ 2`. -/
theorem good_other {a b : ℕ} (ha : 1 ≤ a) (hb : 1 ≤ b)
    (hne : ∀ k, 2 ≤ k → a + b ≠ 2 ^ k + 1) :
    Good 2 a b ↔ GFB a b ∨ ∃ k, 3 ≤ k ∧ ((a = 2 ^ k ∧ b = 2) ∨ (a = 2 ∧ b = 2 ^ k)) := by
  have small : ∀ s x : ℕ, 1 ≤ x → x ≤ 2 → (s ≤ 1 ∨ (s = 2 ∧ x = 2)) →
      ((a = 2 ^ s ∧ b = x) ∨ (a = x ∧ b = 2 ^ s)) → GFB a b := by
    intro s x h1 h2 h3 h4
    by_cases hsx : 2 ^ s ≤ 2 * x ∧ x ≤ 2 ^ (s + 1)
    · exact ⟨s, x, h4, hsx⟩
    · exfalso; apply hsx
      rcases h3 with h3 | ⟨rfl, rfl⟩
      · interval_cases s <;> norm_num <;> omega
      · norm_num
  constructor
  · rintro ⟨s, x, h1, h2⟩
    rcases h2 with ⟨h3, h4, -⟩ | ⟨-, h⟩ | ⟨h, -⟩
    · exact Or.inl ⟨s, x, h1, h3, h4⟩
    · rcases h with h | h
      · subst h
        by_cases hs : 2 ≤ s
        · exact absurd (by omega) (hne s hs)
        · exact Or.inl (small s 1 le_rfl (by norm_num) (by omega) h1)
      · subst h
        by_cases hs : 3 ≤ s
        · exact Or.inr ⟨s, hs, h1⟩
        · exact Or.inl (small s 2 (by norm_num) le_rfl (by omega) h1)
    · norm_num at h
  · rintro (⟨s, x, h1, h3, h4⟩ | ⟨k, -, h1⟩)
    · refine ⟨s, x, h1, Or.inl ⟨h3, h4, ?_⟩⟩
      rintro ⟨-, h, hs⟩
      exact hne (s + 1) (by omega) (by rw [pow_succ]; omega)
    · exact ⟨k, 2, h1, Or.inr (Or.inl ⟨rfl, Or.inr rfl⟩)⟩

/-! ### Theorem B -/

lemma GFB.good (hθ : θ ≤ 1) {a b : ℕ} (H : GFB a b) : Good θ a b := by
  obtain ⟨s, x, h1, h3, h4⟩ := H
  exact ⟨s, x, h1, Or.inl ⟨h3, h4, fun h => by linarith [h.1]⟩⟩

lemma Good.gfb (hθ : θ < 1) {a b : ℕ} (H : Good θ a b) : GFB a b := by
  obtain ⟨s, x, h1, ⟨h3, h4, -⟩ | ⟨h, -⟩ | ⟨h, -⟩⟩ := H
  · exact ⟨s, x, h1, h3, h4⟩
  · linarith
  · linarith

lemma All.mono {S T : ℕ → ℕ → Prop} (H : ∀ a b, S a b → T a b) : ∀ t : BT, All S t → All T t
  | leaf, _ => trivial
  | node l r, ⟨h1, h2, h3⟩ => ⟨All.mono H l h1, All.mono H r h2, H _ _ h3⟩

/-- A GFB tree is optimal for the weight `1/(n-θ)`, `θ ≤ 1`. -/
theorem gfb_le (hθ : θ ≤ 1) {g t : BT} (hg : All GFB g) (e : t.n = g.n) :
    cost (wt θ) g ≤ cost (wt θ) t := by
  rw [(cost_eq_iff (Or.inr hθ) g).2 (All.mono (fun _ _ => GFB.good hθ) g hg), ← e]
  exact le_cost (Or.inr hθ) t

/-- For `θ < 1` only GFB trees are optimal. -/
theorem gfb_unique (hθ : θ < 1) {g t : BT} (hg : All GFB g) (e : t.n = g.n)
    (h : cost (wt θ) t ≤ cost (wt θ) g) : All GFB t := by
  have h0 := (cost_eq_iff (Or.inr hθ.le) g).2 (All.mono (fun _ _ => GFB.good hθ.le) g hg)
  have h1 := le_cost (Or.inr hθ.le) t
  exact All.mono (fun _ _ => Good.gfb hθ) t
    ((cost_eq_iff (Or.inr hθ.le) t).1 (le_antisymm (by rw [e, ← h0]; exact h) h1))

open Filter Topology MeasureTheory

/-- The Colless index (`w = 1`), as a limit. -/
theorem colless_le {g t : BT} (hg : All GFB g) (e : t.n = g.n) :
    cost (fun _ => 1) g ≤ cost (fun _ => 1) t := by
  have lim : ∀ t : BT, Tendsto (fun N : ℕ => (N : ℝ) * cost (wt (-(N:ℝ))) t) atTop
      (𝓝 (cost (fun _ => 1) t)) := by
    intro t
    induction t with
    | leaf => simp [cost]
    | node l r i1 i2 =>
      have l3 : Tendsto (fun N : ℕ => |(l.n : ℝ) - r.n| * ((N:ℝ) / (N + ((l.n : ℝ) + r.n))))
          atTop (𝓝 (|(l.n : ℝ) - r.n| * 1)) :=
        (tendsto_natCast_div_add_atTop _).const_mul _
      have := (i1.add i2).add l3
      simp only [cost]
      refine this.congr (fun N => ?_)
      simp only [wt]; push_cast
      rw [sub_neg_eq_add, add_comm (N:ℝ) ((l.n:ℝ) + r.n)]; ring
  refine le_of_tendsto_of_tendsto' (lim g) (lim t) (fun N => ?_)
  have hN : (0:ℝ) ≤ N := Nat.cast_nonneg N
  exact mul_le_mul_of_nonneg_left (gfb_le (by linarith) hg e) hN

section mixture

variable {Ω : Type*} [MeasurableSpace Ω] {ν : Measure Ω} {φ c : Ω → ℝ} {κ : ℝ} {w : ℕ → ℝ}

lemma cost_mixture (hint : ∀ n : ℕ, 3 ≤ n → Integrable (fun ω => c ω * wt (φ ω) n) ν)
    (hw : ∀ n : ℕ, 3 ≤ n → w n = κ + ∫ ω, c ω * wt (φ ω) n ∂ν) (t : BT) :
    Integrable (fun ω => c ω * cost (wt (φ ω)) t) ν ∧
    cost w t = κ * cost (fun _ => 1) t + ∫ ω, c ω * cost (wt (φ ω)) t ∂ν := by
  induction t with
  | leaf => simp [cost]
  | node l r i1 i2 =>
    have key : Integrable (fun ω => c ω * (|(l.n:ℝ) - r.n| * wt (φ ω) (l.n + r.n))) ν ∧
        |(l.n:ℝ) - r.n| * w (l.n + r.n) = κ * |(l.n:ℝ) - r.n|
          + ∫ ω, c ω * (|(l.n:ℝ) - r.n| * wt (φ ω) (l.n + r.n)) ∂ν := by
      by_cases c3 : 3 ≤ l.n + r.n
      · have e : (fun ω => c ω * (|(l.n:ℝ) - r.n| * wt (φ ω) (l.n + r.n)))
            = fun ω => |(l.n:ℝ) - r.n| * (c ω * wt (φ ω) (l.n + r.n)) := by
          funext ω; ring
        rw [e]
        refine ⟨(hint _ c3).const_mul _, ?_⟩
        rw [integral_const_mul, hw _ c3]; ring
      · have h1 := n_pos l; have h2 := n_pos r
        have e1 : l.n = 1 := by omega
        have e2 : r.n = 1 := by omega
        rw [e1, e2]; simp
    have e : (fun ω => c ω * cost (wt (φ ω)) (node l r)) = fun ω =>
        (c ω * cost (wt (φ ω)) l + c ω * cost (wt (φ ω)) r)
          + c ω * (|(l.n:ℝ) - r.n| * wt (φ ω) (l.n + r.n)) := by
      funext ω; simp only [cost]; ring
    rw [e]
    refine ⟨(i1.1.add i2.1).add key.1, ?_⟩
    have j1 := integral_add (i1.1.add i2.1) key.1
    simp only [Pi.add_apply] at j1
    rw [j1, integral_add i1.1 i2.1]
    simp only [cost]
    rw [key.2, i1.2, i2.2]; ring

/-- **Theorem B.** `w(n) = κ + ∫ c(ω)/(n-φ(ω)) dν(ω)` with `κ ≥ 0`, `c ≥ 0`, `φ ≤ 1`. -/
theorem thmB (hκ : 0 ≤ κ) (hφ : ∀ᵐ ω ∂ν, φ ω ≤ 1) (hc : ∀ᵐ ω ∂ν, 0 ≤ c ω)
    (hint : ∀ n : ℕ, 3 ≤ n → Integrable (fun ω => c ω * wt (φ ω) n) ν)
    (hw : ∀ n : ℕ, 3 ≤ n → w n = κ + ∫ ω, c ω * wt (φ ω) n ∂ν)
    {g t : BT} (hg : All GFB g) (e : t.n = g.n) :
    cost w g ≤ cost w t ∧
    ((¬ ∀ᵐ ω ∂ν, φ ω = 1 ∨ c ω = 0) → cost w t = cost w g → All GFB t) := by
  obtain ⟨a1, a2⟩ := cost_mixture hint hw g
  obtain ⟨b1, b2⟩ := cost_mixture hint hw t
  have k := mul_le_mul_of_nonneg_left (colless_le hg e) hκ
  have hle : ∀ᵐ ω ∂ν, c ω * cost (wt (φ ω)) g ≤ c ω * cost (wt (φ ω)) t := by
    filter_upwards [hφ, hc] with ω h1 h2
    exact mul_le_mul_of_nonneg_left (gfb_le h1 hg e) h2
  have i := integral_mono_ae a1 b1 hle
  refine ⟨by rw [a2, b2]; linarith, fun hne heq => ?_⟩
  have z : ∫ ω, (c ω * cost (wt (φ ω)) t - c ω * cost (wt (φ ω)) g) ∂ν = 0 := by
    rw [integral_sub b1 a1]; linarith
  have z' := (integral_eq_zero_iff_of_nonneg_ae
    (by filter_upwards [hle] with ω h; simpa using h) (b1.sub a1)).1 z
  by_contra hno
  apply hne
  filter_upwards [hφ, hc, z'] with ω h1 h2 h3
  by_contra h4
  push_neg at h4
  have h5 : φ ω < 1 := lt_of_le_of_ne h1 h4.1
  have h6 : 0 < c ω := lt_of_le_of_ne h2 (Ne.symm h4.2)
  apply hno
  apply gfb_unique h5 hg e
  simp only [Pi.zero_apply, Pi.sub_apply] at h3
  exact le_of_mul_le_mul_left (by linarith) h6

end mixture

end TreeBal
