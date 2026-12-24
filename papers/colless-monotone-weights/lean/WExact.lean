import WTree

/-! For which numbers `N` of leaves is the GFB tree optimal for *every* nonnegative nonincreasing
weight?  Exactly for `N = 2^k` and `N = 3 * 2^k`. -/

namespace TreeBalW
open BT

variable {w : ℕ → ℝ}

lemma cost_nonneg : ∀ t : BT, (∀ j, 3 ≤ j → j ≤ t.n → 0 ≤ w j) → 0 ≤ cost w t
  | leaf, _ => le_rfl
  | node l r, H => by
    have h1 := n_pos l; have h2 := n_pos r
    simp only [n] at H
    have a1 := cost_nonneg l (fun j a b => H j a (by omega))
    have a2 := cost_nonneg r (fun j a b => H j a (by omega))
    simp only [cost]
    by_cases c : 3 ≤ l.n + r.n
    · have := mul_nonneg (abs_nonneg ((l.n:ℝ) - r.n)) (H _ c le_rfl)
      linarith
    · have e1 : l.n = 1 := by omega
      have e2 : r.n = 1 := by omega
      rw [e1, e2]; simpa using add_nonneg a1 a2

/-- (a) the GFB tree with `2^k` leaves has cost 0, for every weight -/
lemma cost_pow (w : ℕ → ℝ) : ∀ (k : ℕ) (g : BT), All GFB g → g.n = 2 ^ k → cost w g = 0
  | _, leaf, _, _ => rfl
  | 0, node l r, _, e => by
    have := n_pos l; have := n_pos r; simp only [n, pow_zero] at e; omega
  | k + 1, node l r, ⟨g1, g2, g3⟩, e => by
    simp only [n] at e
    have G : GFB (2 ^ k) (2 ^ k) :=
      ⟨k, 2 ^ k, Or.inl ⟨rfl, rfl⟩, by omega, by rw [pow_succ]; omega⟩
    have E : l.n = 2 ^ k ∧ r.n = 2 ^ k := by
      rcases GFB_unique g3 G (by rw [e, pow_succ]; ring) with h | h <;> exact h
    simp only [cost]
    rw [cost_pow w k l g1 E.1, cost_pow w k r g2 E.2, E.1, E.2]; simp

/-- the GFB tree with `3 * 2^k` leaves has cost `2^k * w(3 * 2^k)` -/
lemma cost_three (w : ℕ → ℝ) (k : ℕ) {g : BT} (hg : All GFB g) (e : g.n = 3 * 2 ^ k) :
    cost w g = 2 ^ k * w (3 * 2 ^ k) := by
  have pk := Nat.two_pow_pos k
  cases g with
  | leaf => simp only [n] at e; omega
  | node l r =>
    obtain ⟨g1, g2, g3⟩ := hg
    simp only [n] at e
    have G : GFB (2 ^ (k + 1)) (2 ^ k) :=
      ⟨k + 1, 2 ^ k, Or.inl ⟨rfl, rfl⟩, by rw [pow_succ]; omega, by
        rw [pow_succ 2 (k + 1), pow_succ]; omega⟩
    have pR : (0:ℝ) < 2 ^ k := by positivity
    simp only [cost]
    rcases GFB_unique g3 G (by rw [e, pow_succ]; ring) with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · rw [cost_pow w _ l g1 h1, cost_pow w _ r g2 h2, e, h1, h2]
      push_cast
      rw [show (2:ℝ) ^ (k + 1) - 2 ^ k = 2 ^ k by ring, abs_of_pos pR]; ring
    · rw [cost_pow w _ l g1 h1, cost_pow w _ r g2 h2, e, h1, h2]
      push_cast
      rw [show (2:ℝ) ^ k - 2 ^ (k + 1) = -2 ^ k by ring, abs_neg, abs_of_pos pR]; ring

/-- the constant weight 1 gives the Colless index -/
lemma hyp_one (N : ℕ) : Hyp (fun _ => (1:ℝ)) N :=
  ⟨fun _ _ _ => le_rfl, fun j _ _ => by push_cast; linarith, fun j _ _ => by push_cast; linarith⟩

lemma ge_colless {c : ℝ} : ∀ t : BT, (∀ j, 3 ≤ j → j ≤ t.n → c ≤ w j) →
    c * cost (fun _ => (1:ℝ)) t ≤ cost w t
  | leaf, _ => by simp [cost]
  | node l r, H => by
    have h1 := n_pos l; have h2 := n_pos r
    simp only [n] at H
    have a1 := ge_colless l (fun j a b => H j a (by omega))
    have a2 := ge_colless r (fun j a b => H j a (by omega))
    simp only [cost]
    by_cases d : 3 ≤ l.n + r.n
    · have := mul_le_mul_of_nonneg_left (H _ d le_rfl) (abs_nonneg ((l.n:ℝ) - r.n))
      linarith
    · have e1 : l.n = 1 := by omega
      have e2 : r.n = 1 := by omega
      rw [e1, e2]; simp only [sub_self, abs_zero, zero_mul, add_zero]; linarith

/-- (a) `N = 2^k`: only `w ≥ 0` is needed. -/
theorem opt_pow {k : ℕ} (h0 : ∀ j, 3 ≤ j → j ≤ 2 ^ k → 0 ≤ w j) {g t : BT} (hg : All GFB g)
    (gN : g.n = 2 ^ k) (tN : t.n = 2 ^ k) : cost w g ≤ cost w t := by
  rw [cost_pow w k g hg gN]; exact cost_nonneg t (by rw [tN]; exact h0)

/-- (b) `N = 3 * 2^k`: it is enough that `0 ≤ w(N) ≤ w(j)` for `3 ≤ j ≤ N`. -/
theorem opt_three {k : ℕ} (h : ∀ j, 3 ≤ j → j ≤ 3 * 2 ^ k → w (3 * 2 ^ k) ≤ w j)
    (h0 : 0 ≤ w (3 * 2 ^ k)) {g t : BT} (hg : All GFB g)
    (gN : g.n = 3 * 2 ^ k) (tN : t.n = 3 * 2 ^ k) : cost w g ≤ cost w t := by
  have a := thmE (hyp_one _) hg gN tN
  rw [cost_three _ k hg gN, mul_one] at a
  have b := ge_colless t (by rw [tN]; exact h)
  have c := mul_le_mul_of_nonneg_left a h0
  rw [cost_three w k hg gN]; linarith

/-- the weight of (c): 1 up to `M`, then 0 -/
def step (M : ℕ) (j : ℕ) : ℝ := if j ≤ M then 1 else 0

lemma step_nonneg (M j : ℕ) : 0 ≤ step M j := by unfold step; split_ifs <;> norm_num

lemma step_anti (M j : ℕ) : step M (j + 1) ≤ step M j := by
  unfold step; split_ifs <;> first | omega | norm_num

/-- removing single leaves down to `2^k` leaves gives a tree of cost 0 -/
lemma exists_zero (k d : ℕ) : ∃ t : BT, t.n = 2 ^ k + d ∧ cost (step (2 ^ k)) t = 0 := by
  induction d with
  | zero =>
    obtain ⟨t, e, h⟩ := exists_gfb (2 ^ k) (Nat.two_pow_pos k)
    exact ⟨t, e, cost_pow _ k t h e⟩
  | succ d ih =>
    obtain ⟨t, e, h⟩ := ih
    refine ⟨node t leaf, by simp only [n]; omega, ?_⟩
    simp only [cost, n]
    rw [h, e, step, if_neg (by omega)]; simp

/-- a tree of cost 0 with at most `M` leaves has a power of 2 as its number of leaves -/
lemma pow_of_zero (M : ℕ) : ∀ t : BT, t.n ≤ M → cost (step M) t = 0 → ∃ s, t.n = 2 ^ s
  | leaf, _, _ => ⟨0, rfl⟩
  | node l r, h, e => by
    have h1 := n_pos l; have h2 := n_pos r
    simp only [n] at h ⊢
    have a1 := cost_nonneg (w := step M) l (fun j _ _ => step_nonneg M j)
    have a2 := cost_nonneg (w := step M) r (fun j _ _ => step_nonneg M j)
    simp only [cost] at e
    rw [step, if_pos h, mul_one] at e
    have a3 := abs_nonneg ((l.n:ℝ) - r.n)
    obtain ⟨s, hs⟩ := pow_of_zero M l (by omega) (by linarith)
    have a4 : |(l.n:ℝ) - r.n| = 0 := by linarith
    have a5 : l.n = r.n := by exact_mod_cast sub_eq_zero.1 (abs_eq_zero.1 a4)
    exact ⟨s + 1, by rw [← a5, hs, pow_succ]; ring⟩

/-- (c) if the GFB tree has cost 0 for the step weight, then `N = 2^k` or `N = 3 * 2^k` -/
lemma shape_of_zero {k : ℕ} {g : BT} (hg : All GFB g) (h1 : g.n < 2 ^ (k + 1))
    (e : cost (step (2 ^ k)) g = 0) : ∃ s, g.n = 2 ^ s ∨ g.n = 3 * 2 ^ s := by
  cases g with
  | leaf => exact ⟨0, Or.inl rfl⟩
  | node l r =>
    obtain ⟨g1, g2, g3⟩ := hg
    simp only [n] at h1 ⊢
    simp only [cost] at e
    have p1 := n_pos l; have p2 := n_pos r
    have a1 := cost_nonneg (w := step (2 ^ k)) l (fun j _ _ => step_nonneg _ j)
    have a2 := cost_nonneg (w := step (2 ^ k)) r (fun j _ _ => step_nonneg _ j)
    have a3 := mul_nonneg (abs_nonneg ((l.n:ℝ) - r.n)) (step_nonneg (2 ^ k) (l.n + r.n))
    -- both parts are at most `2^k`
    have B : l.n ≤ 2 ^ k ∧ r.n ≤ 2 ^ k := by
      obtain ⟨s, x, h, h3, h4⟩ := g3
      rw [pow_succ] at h1 h4
      rcases pow_cmp (s := s) (t := k) with c | c | c
      · subst c; omega
      · omega
      · omega
    obtain ⟨s, hs⟩ := pow_of_zero _ l B.1 (by linarith)
    obtain ⟨t, ht⟩ := pow_of_zero _ r B.2 (by linarith)
    -- the two powers differ by a factor of at most 2
    have D : 2 ^ s ≤ 2 * 2 ^ t ∧ 2 ^ t ≤ 2 * 2 ^ s := by
      obtain ⟨u, x, h, h3, h4⟩ := g3
      rw [pow_succ] at h4
      rw [hs, ht] at h
      omega
    rw [hs, ht]
    have key : s = t ∨ s = t + 1 ∨ t = s + 1 := by
      by_contra hne
      rcases Nat.lt_or_ge s t with c | c
      · have := Nat.pow_le_pow_right (n := 2) (by norm_num) (by omega : s + 2 ≤ t)
        have := Nat.two_pow_pos s
        rw [pow_add] at *; omega
      · have := Nat.pow_le_pow_right (n := 2) (by norm_num) (by omega : t + 2 ≤ s)
        have := Nat.two_pow_pos t
        rw [pow_add] at *; omega
    rcases key with rfl | rfl | rfl
    · exact ⟨s + 1, Or.inl (by rw [pow_succ]; ring)⟩
    · exact ⟨t, Or.inr (by rw [pow_succ]; ring)⟩
    · exact ⟨s, Or.inr (by rw [pow_succ]; ring)⟩

/-- **Proposition.** The GFB tree with `N` leaves is optimal for every nonnegative nonincreasing
weight if and only if `N = 2^k` or `N = 3 * 2^k`. -/
theorem exact_iff {N : ℕ} (hN : 1 ≤ N) :
    (∀ w : ℕ → ℝ, (∀ j, 3 ≤ j → 0 ≤ w j) → (∀ j, 3 ≤ j → w (j + 1) ≤ w j) →
      ∀ g t : BT, All GFB g → g.n = N → t.n = N → cost w g ≤ cost w t)
    ↔ ∃ k, N = 2 ^ k ∨ N = 3 * 2 ^ k := by
  constructor
  · intro H
    obtain ⟨k, k1, k2⟩ : ∃ k, 2 ^ k ≤ N ∧ N < 2 ^ (k + 1) :=
      ⟨Nat.log 2 N, Nat.pow_log_le_self 2 (by omega), Nat.lt_pow_succ_log_self (by norm_num) N⟩
    obtain ⟨g, gN, hg⟩ := exists_gfb N hN
    obtain ⟨t, tN, ht⟩ := exists_zero k (N - 2 ^ k)
    have le := H (step (2 ^ k)) (fun j _ => step_nonneg _ j) (fun j _ => step_anti _ j) g t hg gN
      (by omega)
    have ge := cost_nonneg (w := step (2 ^ k)) g (fun j _ _ => step_nonneg _ j)
    have := shape_of_zero (k := k) hg (by omega) (by linarith)
    rwa [gN] at this
  · rintro ⟨k, rfl | rfl⟩ w h0 anti g t hg gN tN
    · exact opt_pow (fun j h _ => h0 j h) hg gN tN
    · have pk := Nat.two_pow_pos k
      have mono : ∀ d j, 3 ≤ j → w (j + d) ≤ w j := by
        intro d
        induction d with
        | zero => intro j _; exact le_rfl
        | succ d ih => intro j h; exact (anti (j + d) (by omega)).trans (ih j h)
      refine opt_three (fun j h1 h2 => ?_) (h0 _ (by omega)) hg gN tN
      have := mono (3 * 2 ^ k - j) j h1
      rwa [Nat.add_sub_cancel' h2] at this

end TreeBalW

#print axioms TreeBalW.exact_iff
#print axioms TreeBalW.opt_pow
#print axioms TreeBalW.opt_three
