import WMain

/-! Trees and Theorem E: weights `w` with `w` nonincreasing and `(n-1) w(n)` nondecreasing and
concave. -/

namespace TreeBalW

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

lemma Iso.cost_eq (w : ℕ → ℝ) {g t : BT} (H : Iso g t) : g.n = t.n ∧ cost w g = cost w t := by
  induction H with
  | leaf => exact ⟨rfl, rfl⟩
  | node _ _ i1 i2 => simp only [n, cost]; rw [i1.1, i1.2, i2.1, i2.2]; exact ⟨rfl, rfl⟩
  | swap _ _ i1 i2 =>
    simp only [n, cost]; rw [i1.1, i1.2, i2.1, i2.2, abs_sub_comm, add_comm (BT.n _) (BT.n _)]
    exact ⟨rfl, by ring⟩

/-- only the values of `w` on `{3,…,n}` matter -/
lemma cost_congr {w w' : ℕ → ℝ} : ∀ t : BT, (∀ j, 3 ≤ j → j ≤ t.n → w j = w' j) →
    cost w t = cost w' t
  | leaf, _ => rfl
  | node l r, H => by
    have h1 := n_pos l; have h2 := n_pos r
    simp only [n] at H
    simp only [cost]
    rw [cost_congr l (fun j a b => H j a (by omega)), cost_congr r (fun j a b => H j a (by omega))]
    by_cases c : 3 ≤ l.n + r.n
    · rw [H _ c le_rfl]
    · have e1 : l.n = 1 := by omega
      have e2 : r.n = 1 := by omega
      rw [e1, e2]; simp

lemma cost_lin (c s : ℝ) (u v : ℕ → ℝ) (I : Finset ℕ) (a : ℕ → ℝ) (x : ℕ → ℕ → ℝ) (t : BT) :
    cost (fun j => c * u j + s * v j + ∑ m ∈ I, a m * x m j) t
      = c * cost u t + s * cost v t + ∑ m ∈ I, a m * cost (x m) t := by
  induction t with
  | leaf => simp [cost]
  | node l r i1 i2 =>
    simp only [cost]
    rw [i1, i2]
    have : ∑ m ∈ I, a m * (cost (x m) l + cost (x m) r + |(l.n:ℝ) - r.n| * x m (l.n + r.n))
        = ∑ m ∈ I, a m * cost (x m) l + ∑ m ∈ I, a m * cost (x m) r
          + |(l.n:ℝ) - r.n| * ∑ m ∈ I, a m * x m (l.n + r.n) := by
      rw [Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl (fun m _ => by ring)
    rw [this]; ring

end BT

open BT

/-- the weight `V μ` on integers -/
noncomputable def vt (μ : ℝ) (j : ℕ) : ℝ := V μ j

variable {μ : ℝ}

lemma cost_node (l r : BT) :
    cost (vt μ) (node l r) = cost (vt μ) l + cost (vt μ) r + h μ l.n r.n := by
  simp only [cost, vt, h]; push_cast; rfl

/-- Lower bound for every tree. -/
theorem le_cost (hμ : 0 < μ) : ∀ t : BT, f μ t.n ≤ cost (vt μ) t
  | leaf => by simp [n, cost, f_one]
  | node l r => by
    rw [cost_node]
    have := (main hμ _ l.n r.n (n_pos l) (n_pos r) rfl).1
    have := le_cost hμ l; have := le_cost hμ r
    simp only [n]; linarith

theorem cost_gfb : ∀ t : BT, All GFB t → cost (vt μ) t = f μ t.n
  | leaf, _ => by simp [n, cost, f_one]
  | node l r, ⟨h1, h2, h3⟩ => by
    rw [cost_node, cost_gfb l h1, cost_gfb r h2]
    simp only [n]; rw [GFB.eq (n_pos l) (n_pos r) h3]

/-! ### GFB trees: existence and uniqueness -/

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

theorem gfb_iso : ∀ g t : BT, All GFB g → All GFB t → t.n = g.n → Iso g t
  | leaf, leaf, _, _, _ => Iso.leaf
  | leaf, node l r, _, _, e => by
    have := n_pos l; have := n_pos r; simp only [n] at e; omega
  | node l r, leaf, _, _, e => by
    have := n_pos l; have := n_pos r; simp only [n] at e; omega
  | node l r, node l' r', ⟨g1, g2, g3⟩, ⟨t1, t2, t3⟩, e => by
    simp only [n] at e
    rcases GFB_unique t3 g3 e with ⟨a, b⟩ | ⟨a, b⟩
    · exact Iso.node (gfb_iso l l' g1 t1 a) (gfb_iso r r' g2 t2 b)
    · exact Iso.swap (gfb_iso l r' g1 t2 b) (gfb_iso r l' g2 t1 a)

theorem exists_gfb : ∀ m : ℕ, 1 ≤ m → ∃ t : BT, t.n = m ∧ All GFB t := by
  intro m
  induction m using Nat.strong_induction_on with
  | _ m IH =>
  intro hm
  have mk : ∀ a b, 1 ≤ a → 1 ≤ b → a + b = m → GFB a b → ∃ t : BT, t.n = m ∧ All GFB t := by
    intro a b h1 h2 h3 h4
    obtain ⟨t1, e1, g1⟩ := IH a (by omega) h1
    obtain ⟨t2, e2, g2⟩ := IH b (by omega) h2
    exact ⟨node t1 t2, by simp only [n]; omega, g1, g2, by rw [e1, e2]; exact h4⟩
  rcases types hm with ⟨k, e⟩ | ⟨k, r, e, h1, h2⟩ | ⟨k, r, e, h1, h2⟩
  · rcases k with _ | k
    · exact ⟨leaf, by simp [n, e], trivial⟩
    · have pk := Nat.two_pow_pos k
      exact mk (2 ^ k) (2 ^ k) pk pk (by rw [e, pow_succ]; ring)
        ⟨k, 2 ^ k, Or.inl ⟨rfl, rfl⟩, by omega, by rw [pow_succ]; omega⟩
  · have pk := Nat.two_pow_pos k
    exact mk r (2 ^ (k + 1)) (by omega) (Nat.two_pow_pos _) e.symm
      ⟨k + 1, r, Or.inr ⟨rfl, rfl⟩, by rw [pow_succ]; omega, by rw [pow_succ 2 (k + 1)]; omega⟩
  · have pk := Nat.two_pow_pos k
    exact mk (2 ^ k + r) (2 ^ k) (by omega) pk e.symm
      ⟨k, _, Or.inr ⟨rfl, rfl⟩, by omega, by rw [pow_succ]; omega⟩

lemma gfb_small {a b : ℕ} (ha : 1 ≤ a) (hb : 1 ≤ b) (hab : a + b ≤ 3) : GFB a b := by
  have : (a = 1 ∧ b = 1) ∨ (a = 1 ∧ b = 2) ∨ (a = 2 ∧ b = 1) := by omega
  rcases this with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · exact ⟨0, 1, Or.inl ⟨rfl, rfl⟩, by norm_num, by norm_num⟩
  · exact ⟨0, 2, Or.inl ⟨rfl, rfl⟩, by norm_num, by norm_num⟩
  · exact ⟨0, 2, Or.inr ⟨rfl, rfl⟩, by norm_num, by norm_num⟩

lemma all_small : ∀ t : BT, t.n ≤ 3 → All GFB t
  | leaf, _ => trivial
  | node l r, H => by
    have h1 := n_pos l; have h2 := n_pos r
    simp only [n] at H
    exact ⟨all_small l (by omega), all_small r (by omega), gfb_small h1 h2 H⟩

/-! ### Equality for `m = 4, …, N-1` forces the GFB tree -/

lemma f_three (μ : ℝ) : f μ 3 = V μ 3 := by
  have := f_H (μ := μ) (k := 0) (r := 1) (by norm_num) (by norm_num)
  rw [show 2 ^ (0 + 1) + 1 = 3 by norm_num, f_one] at this
  rw [this]; norm_num [h]

lemma ne_31 (hμ : 0 < μ) : f μ (3 + 1) < f μ 3 + f μ 1 + h μ (3:ℕ) (1:ℕ) := by
  rw [show 3 + 1 = 2 ^ 2 by norm_num, f_pow, f_three, f_one]
  have a1 := V_pos hμ (x := 3) (by norm_num)
  have a2 : 0 ≤ h μ (3:ℕ) (1:ℕ) := by
    unfold h; exact mul_nonneg (abs_nonneg _) (V_pos hμ (by norm_num)).le
  linarith

lemma mu_pos {m : ℕ} (hm : 3 ≤ m) : (0:ℝ) < 1 / ((m:ℝ) - 1) := by
  have : (3:ℝ) ≤ m := by exact_mod_cast hm
  exact one_div_pos.2 (by linarith)

lemma all_of_eq {N : ℕ} (hN : 5 ≤ N) : ∀ t : BT, t.n ≤ N →
    (∀ m : ℕ, 4 ≤ m → m < N → cost (vt (1 / ((m:ℝ) - 1))) t = f (1 / ((m:ℝ) - 1)) t.n) →
    All GFB t
  | leaf, _, _ => trivial
  | node l r, ht, H => by
    have h1 := n_pos l; have h2 := n_pos r
    simp only [n] at ht
    have key : ∀ m : ℕ, 4 ≤ m → m < N →
        cost (vt (1 / ((m:ℝ) - 1))) l = f (1 / ((m:ℝ) - 1)) l.n ∧
        cost (vt (1 / ((m:ℝ) - 1))) r = f (1 / ((m:ℝ) - 1)) r.n ∧
        f (1 / ((m:ℝ) - 1)) (l.n + r.n) = f (1 / ((m:ℝ) - 1)) l.n + f (1 / ((m:ℝ) - 1)) r.n
          + h (1 / ((m:ℝ) - 1)) l.n r.n := by
      intro m m1 m2
      have hμ := mu_pos (m := m) (by omega)
      have e := H m m1 m2
      rw [cost_node] at e
      simp only [n] at e
      have a1 := (main hμ _ l.n r.n h1 h2 rfl).1
      have a2 := le_cost hμ l; have a3 := le_cost hμ r
      exact ⟨by linarith, by linarith, by linarith⟩
    refine ⟨all_of_eq hN l (by omega) (fun m a b => (key m a b).1),
      all_of_eq hN r (by omega) (fun m a b => (key m a b).2.1), ?_⟩
    rcases Nat.lt_or_ge (l.n + r.n) 4 with c | c
    · exact gfb_small h1 h2 (by omega)
    rcases c.eq_or_lt with c | c
    · have e := (key 4 le_rfl (by omega)).2.2
      have hμ := mu_pos (m := 4) (by omega)
      have : (l.n = 2 ∧ r.n = 2) ∨ (l.n = 3 ∧ r.n = 1) ∨ (l.n = 1 ∧ r.n = 3) := by omega
      rcases this with ⟨a, b⟩ | ⟨a, b⟩ | ⟨a, b⟩
      · rw [a, b]; exact ⟨1, 2, Or.inl ⟨rfl, rfl⟩, by norm_num, by norm_num⟩
      · rw [a, b] at e; exact absurd e (ne_31 hμ).ne
      · rw [a, b, add_comm 1 3, h_comm, add_comm (f _ 1)] at e; exact absurd e (ne_31 hμ).ne
    · -- `m = s - 1`
      obtain ⟨m, hm⟩ : ∃ m, l.n + r.n = m + 1 := ⟨l.n + r.n - 1, by omega⟩
      have e := (key m (by omega) (by omega)).2.2
      have hμ := mu_pos (m := m) (by omega)
      refine (main hμ _ l.n r.n h1 h2 rfl).2 ?_ e
      have M : (4:ℝ) ≤ m := by exact_mod_cast (by omega : 4 ≤ m)
      have s : (l.n:ℝ) + r.n = m + 1 := by exact_mod_cast hm
      rw [s]
      constructor
      · rw [one_div_mul_eq_div, lt_div_iff₀ (by linarith)]; linarith
      · rw [one_div_mul_eq_div, div_le_iff₀ (by linarith)]; linarith

/-! ### Reduction to the family -/

/-- `g(j) = (j-1) w(j)` -/
def gg (w : ℕ → ℝ) (j : ℕ) : ℝ := ((j:ℝ) - 1) * w j

/-- the second difference `2g(m) - g(m-1) - g(m+1)` -/
def dd (w : ℕ → ℝ) (m : ℕ) : ℝ := 2 * gg w m - gg w (m - 1) - gg w (m + 1)

lemma tele (w : ℕ → ℝ) {a N : ℕ} (h : a ≤ N) :
    ∑ m ∈ Finset.Ico a N, dd w m = (gg w a - gg w (a - 1)) - (gg w N - gg w (N - 1)) := by
  induction N, h using Nat.le_induction with
  | base => simp
  | succ k hk ih =>
    rw [Finset.sum_Ico_succ_top hk, ih, dd, Nat.add_sub_cancel]; ring

lemma gg_eq (w : ℕ → ℝ) {N : ℕ} (hN : 4 ≤ N) {j : ℕ} (h3 : 3 ≤ j) : j ≤ N →
    gg w j = (3 * gg w 3 - 2 * gg w 4) + (gg w N - gg w (N - 1)) * ((j:ℝ) - 1)
      + ∑ m ∈ Finset.Ico 4 N, dd w m * min ((j:ℝ) - 1) ((m:ℝ) - 1) := by
  induction j, h3 using Nat.le_induction with
  | base =>
    intro _
    have : ∑ m ∈ Finset.Ico 4 N, dd w m * min (((3:ℕ):ℝ) - 1) ((m:ℝ) - 1)
        = (∑ m ∈ Finset.Ico 4 N, dd w m) * 2 := by
      rw [Finset.sum_mul]
      refine Finset.sum_congr rfl (fun m hm => ?_)
      have : (4:ℝ) ≤ m := by exact_mod_cast (Finset.mem_Ico.1 hm).1
      rw [min_eq_left (by push_cast; linarith)]; norm_num
    rw [this, tele w hN]; push_cast; ring
  | succ j hj ih =>
    intro hjN
    have ih := ih (by omega)
    have split : ∀ x : ℝ, ∑ m ∈ Finset.Ico 4 N, dd w m * min x ((m:ℝ) - 1)
        = ∑ m ∈ Finset.Ico 4 (j + 1), dd w m * min x ((m:ℝ) - 1)
          + ∑ m ∈ Finset.Ico (j + 1) N, dd w m * min x ((m:ℝ) - 1) :=
      fun x => (Finset.sum_Ico_consecutive _ (by omega) hjN).symm
    rw [split] at ih ⊢
    have s1 : ∑ m ∈ Finset.Ico 4 (j + 1), dd w m * min (((j + 1 : ℕ):ℝ) - 1) ((m:ℝ) - 1)
        = ∑ m ∈ Finset.Ico 4 (j + 1), dd w m * min ((j:ℝ) - 1) ((m:ℝ) - 1) := by
      refine Finset.sum_congr rfl (fun m hm => ?_)
      have : (m:ℝ) ≤ j := by
        exact_mod_cast (by have := (Finset.mem_Ico.1 hm).2; omega : m ≤ j)
      rw [min_eq_right (by push_cast; linarith), min_eq_right (by linarith)]
    have s2 : ∑ m ∈ Finset.Ico (j + 1) N, dd w m * min (((j + 1 : ℕ):ℝ) - 1) ((m:ℝ) - 1)
        = ∑ m ∈ Finset.Ico (j + 1) N, dd w m * min ((j:ℝ) - 1) ((m:ℝ) - 1)
          + ∑ m ∈ Finset.Ico (j + 1) N, dd w m := by
      rw [← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl (fun m hm => ?_)
      have : (j:ℝ) + 1 ≤ m := by exact_mod_cast (Finset.mem_Ico.1 hm).1
      rw [min_eq_left (by push_cast; linarith), min_eq_left (by linarith)]; push_cast; ring
    rw [s1, s2, tele w hjN, Nat.add_sub_cancel]
    push_cast; linarith

lemma vt_min {m j : ℕ} (hm : 3 ≤ m) (hj : 3 ≤ j) :
    ((j:ℝ) - 1) * (((m:ℝ) - 1) * vt (1 / ((m:ℝ) - 1)) j) = min ((j:ℝ) - 1) ((m:ℝ) - 1) := by
  have M : (3:ℝ) ≤ m := by exact_mod_cast hm
  have J : (3:ℝ) ≤ j := by exact_mod_cast hj
  have m0 : (m:ℝ) - 1 ≠ 0 := by linarith
  have j0 : (j:ℝ) - 1 ≠ 0 := by linarith
  unfold vt V
  rcases le_total (j:ℝ) m with c | c
  · rw [min_eq_left (one_div_le_one_div_of_le (by linarith) (by linarith)),
      min_eq_left (by linarith)]
    field_simp
  · rw [min_eq_right (one_div_le_one_div_of_le (by linarith) (by linarith)),
      min_eq_right (by linarith)]
    field_simp

/-- **Lemma 1.** The weight as a combination of `v_3, v_N` and `v_m`, `4 ≤ m < N`. -/
lemma decomp (w : ℕ → ℝ) {N : ℕ} (hN : 4 ≤ N) {j : ℕ} (h3 : 3 ≤ j) (hj : j ≤ N) :
    w j = (6 * (w 3 - w 4)) * vt (1 / (((3:ℕ):ℝ) - 1)) j
      + ((gg w N - gg w (N - 1)) * ((N:ℝ) - 1)) * vt (1 / ((N:ℝ) - 1)) j
      + ∑ m ∈ Finset.Ico 4 N, (dd w m * ((m:ℝ) - 1)) * vt (1 / ((m:ℝ) - 1)) j := by
  have J : (3:ℝ) ≤ j := by exact_mod_cast h3
  have JN : (j:ℝ) ≤ N := by exact_mod_cast hj
  have j0 : (j:ℝ) - 1 ≠ 0 := by linarith
  apply mul_left_cancel₀ j0
  have e := gg_eq w hN h3 hj
  rw [show ((j:ℝ) - 1) * w j = gg w j from rfl, e, mul_add, mul_add, Finset.mul_sum]
  have a1 := vt_min (m := 3) le_rfl h3
  rw [min_eq_right (by push_cast; linarith)] at a1
  have a2 := vt_min (m := N) (by omega) h3
  rw [min_eq_left (by linarith)] at a2
  congr 1
  · congr 1
    · have : 3 * gg w 3 - 2 * gg w 4 = 6 * (w 3 - w 4) := by unfold gg; push_cast; ring
      rw [this]
      have a3 : ((j:ℝ) - 1) * vt (1 / (((3:ℕ):ℝ) - 1)) j = 1 := by
        push_cast at a1 ⊢; linarith
      linear_combination (-6 * (w 3 - w 4)) * a3
    · linear_combination (-(gg w N - gg w (N - 1))) * a2
  · refine Finset.sum_congr rfl (fun m hm => ?_)
    have a4 := vt_min (m := m) (by have := (Finset.mem_Ico.1 hm).1; omega) h3
    linear_combination (-(dd w m)) * a4

/-! ### Theorem E -/

/-- The hypotheses of Theorem E on `{3,…,N}`: `w` nonincreasing, `(j-1) w(j)` nondecreasing and
concave. -/
structure Hyp (w : ℕ → ℝ) (N : ℕ) : Prop where
  anti : ∀ j, 3 ≤ j → j + 1 ≤ N → w (j + 1) ≤ w j
  mono : ∀ j, 3 ≤ j → j + 1 ≤ N → ((j:ℝ) - 1) * w j ≤ (((j + 1 : ℕ):ℝ) - 1) * w (j + 1)
  conc : ∀ j, 3 ≤ j → j + 2 ≤ N →
    ((j:ℝ) - 1) * w j + (((j + 2 : ℕ):ℝ) - 1) * w (j + 2) ≤ 2 * ((((j + 1 : ℕ):ℝ) - 1) * w (j + 1))

lemma cost_decomp (w : ℕ → ℝ) {N : ℕ} (hN : 4 ≤ N) {t : BT} (ht : t.n = N) :
    cost w t = (6 * (w 3 - w 4)) * cost (vt (1 / (((3:ℕ):ℝ) - 1))) t
      + ((gg w N - gg w (N - 1)) * ((N:ℝ) - 1)) * cost (vt (1 / ((N:ℝ) - 1))) t
      + ∑ m ∈ Finset.Ico 4 N, (dd w m * ((m:ℝ) - 1)) * cost (vt (1 / ((m:ℝ) - 1))) t := by
  rw [← cost_lin _ _ _ _ _ (fun m => dd w m * ((m:ℝ) - 1)) (fun m => vt (1 / ((m:ℝ) - 1)))]
  exact cost_congr t (fun j h3 hj => decomp w hN h3 (by omega))

lemma gfb_le_vt (hμ : 0 < μ) {g t : BT} (hg : All GFB g) (e : t.n = g.n) :
    cost (vt μ) g ≤ cost (vt μ) t := by
  rw [cost_gfb g hg, ← e]; exact le_cost hμ t

variable {w : ℕ → ℝ} {N : ℕ}

lemma Hyp.dd_nonneg (H : Hyp w N) {m : ℕ} (hm : m ∈ Finset.Ico 4 N) :
    0 ≤ dd w m * ((m:ℝ) - 1) := by
  obtain ⟨m1, m2⟩ := Finset.mem_Ico.1 hm
  obtain ⟨j, rfl⟩ : ∃ j, m = j + 1 := ⟨m - 1, by omega⟩
  have := H.conc j (by omega) (by omega)
  have M : (4:ℝ) ≤ ((j + 1 : ℕ):ℝ) := by exact_mod_cast m1
  refine mul_nonneg ?_ (by linarith)
  unfold dd gg; rw [Nat.add_sub_cancel]; linarith

/-- **Theorem E**, optimality: a GFB tree has the least cost among trees with the same number of
leaves. -/
theorem thmE (H : Hyp w N) {g t : BT} (hg : All GFB g) (gN : g.n = N) (tN : t.n = N) :
    cost w g ≤ cost w t := by
  have e : t.n = g.n := by omega
  rcases Nat.lt_or_ge N 4 with c | c
  · exact ((gfb_iso g t hg (all_small t (by omega)) e).cost_eq w).2.le
  · have NR : (4:ℝ) ≤ N := by exact_mod_cast c
    rw [cost_decomp w c gN, cost_decomp w c tN]
    refine add_le_add (add_le_add ?_ ?_) (Finset.sum_le_sum (fun m hm => ?_))
    · have := H.anti 3 le_rfl (by omega)
      exact mul_le_mul_of_nonneg_left (gfb_le_vt (mu_pos le_rfl) hg e) (by linarith)
    · have := H.mono (N - 1) (by omega) (by omega)
      rw [show N - 1 + 1 = N by omega] at this
      refine mul_le_mul_of_nonneg_left (gfb_le_vt (mu_pos (by omega)) hg e)
        (mul_nonneg ?_ (by linarith))
      unfold gg; linarith
    · exact mul_le_mul_of_nonneg_left
        (gfb_le_vt (mu_pos (by have := (Finset.mem_Ico.1 hm).1; omega)) hg e) (H.dd_nonneg hm)

/-- **Theorem E**, uniqueness: if `n ≥ 5` and `(j-1) w(j)` is strictly concave, a tree with the
least cost is the GFB tree up to exchanging children. -/
theorem thmE_unique (H : Hyp w N) (hN : 5 ≤ N)
    (S : ∀ j, 3 ≤ j → j + 2 ≤ N → ((j:ℝ) - 1) * w j + (((j + 2 : ℕ):ℝ) - 1) * w (j + 2)
      < 2 * ((((j + 1 : ℕ):ℝ) - 1) * w (j + 1)))
    {g t : BT} (hg : All GFB g) (gN : g.n = N) (tN : t.n = N) :
    cost w t = cost w g ↔ Iso g t := by
  refine ⟨fun heq => ?_, fun i => ((i.cost_eq w).2).symm⟩
  have e : t.n = g.n := by omega
  refine gfb_iso g t hg (all_of_eq hN t tN.le (fun m m1 m2 => ?_)) e
  by_contra hne
  have hμ := mu_pos (m := m) (by omega)
  have lt : cost (vt (1 / ((m:ℝ) - 1))) g < cost (vt (1 / ((m:ℝ) - 1))) t := by
    rw [cost_gfb g hg, ← e]; exact lt_of_le_of_ne (le_cost hμ t) (Ne.symm hne)
  have hm : m ∈ Finset.Ico 4 N := Finset.mem_Ico.2 ⟨m1, m2⟩
  have pos : 0 < dd w m * ((m:ℝ) - 1) := by
    obtain ⟨j, rfl⟩ : ∃ j, m = j + 1 := ⟨m - 1, by omega⟩
    have := S j (by omega) (by omega)
    have M : (4:ℝ) ≤ ((j + 1 : ℕ):ℝ) := by exact_mod_cast m1
    refine mul_pos ?_ (by linarith)
    unfold dd gg; rw [Nat.add_sub_cancel]; linarith
  have NR : (5:ℝ) ≤ N := by exact_mod_cast hN
  have s1 : ∑ m ∈ Finset.Ico 4 N, (dd w m * ((m:ℝ) - 1)) * cost (vt (1 / ((m:ℝ) - 1))) g
      < ∑ m ∈ Finset.Ico 4 N, (dd w m * ((m:ℝ) - 1)) * cost (vt (1 / ((m:ℝ) - 1))) t :=
    Finset.sum_lt_sum (fun k hk => mul_le_mul_of_nonneg_left
      (gfb_le_vt (mu_pos (by have := (Finset.mem_Ico.1 hk).1; omega)) hg e) (H.dd_nonneg hk))
      ⟨m, hm, mul_lt_mul_of_pos_left lt pos⟩
  have a1 := H.anti 3 le_rfl (by omega)
  have a2 := H.mono (N - 1) (by omega) (by omega)
  rw [show N - 1 + 1 = N by omega] at a2
  have b1 := mul_le_mul_of_nonneg_left (gfb_le_vt (mu_pos (m := 3) le_rfl) hg e)
    (by linarith : 0 ≤ 6 * (w 3 - w 4))
  have b2 := mul_le_mul_of_nonneg_left (gfb_le_vt (mu_pos (m := N) (by omega)) hg e)
    (mul_nonneg (by unfold gg; linarith) (by linarith) :
      0 ≤ (gg w N - gg w (N - 1)) * ((N:ℝ) - 1))
  rw [cost_decomp w (by omega) gN, cost_decomp w (by omega) tN] at heq
  linarith

/-- On `{3,4,…}` a nonnegative weight with `(j-1) w(j)` concave has `(j-1) w(j)` nondecreasing. -/
lemma mono_of_nonneg (h0 : ∀ j, 3 ≤ j → 0 ≤ w j)
    (conc : ∀ j, 3 ≤ j → gg w j + gg w (j + 2) ≤ 2 * gg w (j + 1)) {j : ℕ} (hj : 3 ≤ j) :
    gg w j ≤ gg w (j + 1) := by
  by_contra hlt
  rw [not_le] at hlt
  have step : ∀ k : ℕ, gg w (j + k + 1) ≤ gg w (j + k) - (gg w j - gg w (j + 1)) := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      have := conc (j + k) (by omega)
      rw [show j + (k + 1) + 1 = j + k + 2 by ring, show j + (k + 1) = j + k + 1 by ring]; linarith
  have lin : ∀ k : ℕ, gg w (j + k) ≤ gg w j - k * (gg w j - gg w (j + 1)) := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      have := step k
      rw [show j + (k + 1) = j + k + 1 by ring]; push_cast; linarith
  obtain ⟨k, hk⟩ := exists_nat_gt (gg w j / (gg w j - gg w (j + 1)))
  rw [div_lt_iff₀ (by linarith)] at hk
  have a1 := lin k
  have a2 : 0 ≤ gg w (j + k) := by
    have : (3:ℝ) ≤ ((j + k : ℕ):ℝ) := by exact_mod_cast (by omega : 3 ≤ j + k)
    exact mul_nonneg (by linarith) (h0 _ (by omega))
  linarith

/-- **Corollary.** `w ≥ 0` nonincreasing on `{3,4,…}` with `(j-1) w(j)` concave: GFB trees are
optimal for every number of leaves; in the strictly concave case they are the only optimal trees
with at least five leaves. -/
theorem corE (h0 : ∀ j, 3 ≤ j → 0 ≤ w j) (anti : ∀ j, 3 ≤ j → w (j + 1) ≤ w j)
    (conc : ∀ j, 3 ≤ j → gg w j + gg w (j + 2) ≤ 2 * gg w (j + 1))
    {g : BT} (hg : All GFB g) :
    (∀ t : BT, t.n = g.n → cost w g ≤ cost w t) ∧
    ((∀ j, 3 ≤ j → gg w j + gg w (j + 2) < 2 * gg w (j + 1)) → 5 ≤ g.n →
      ∀ t : BT, t.n = g.n → (cost w t = cost w g ↔ Iso g t)) := by
  have H : Hyp w g.n := ⟨fun j h _ => anti j h, fun j h _ => mono_of_nonneg h0 conc h,
    fun j h _ => conc j h⟩
  exact ⟨fun t e => thmE H hg rfl e, fun S hN t e => thmE_unique H hN (fun j h _ => S j h) hg rfl e⟩

end TreeBalW
