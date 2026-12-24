import Subtr041.Preperiod

/-!
# The preperiod and the period are linear in `c` on each residue class (`k ≥ 4` even)

This is the part of Corollary 2 of AMR-2026-035 (Zhang's linearity conjecture for the bases `{a, ka}`) with even `k ≥ 4`.
The cases `k = 2` and odd `k` are not treated here. The paper uses a theorem of Pan; the proof here uses the formula of
Theorem 1 of AMR-2026-041 for the preperiod. For the period, if no class survives: the last types of the columns depend
only on `c mod Ka`.
-/

namespace Subtr041

open Subtr035

/-- If `e` changes by a multiple of `K`, the states and the signs stay the same, and the anchors change by multiples of `K`. -/
theorem run_shift {m a e e' s i : ℤ} (h : e' = e + (2 * m + 1) * i) (t : ℕ) : ∀ x : ℤ,
    (run m a e' s t x).st = (run m a e s t x).st ∧ (run m a e' s t x).sg = (run m a e s t x).sg ∧
    (run m a e' s t x).an = (run m a e s t x).an + (2 * m + 1) * (i * (t + 1)) := by
  have hd : ∀ x, dly e' s x = dly e s x + (2 * m + 1) * i := fun x => by unfold dly; split_ifs <;> rw [h]; ring
  induction t with
  | zero =>
    intro x
    have hP : (2 * m - dly e' s x) % (2 * m + 1) = (2 * m - dly e s x) % (2 * m + 1) := by
      rw [hd, show 2 * m - (dly e s x + (2 * m + 1) * i) = 2 * m - dly e s x + (2 * m + 1) * (-i) by ring,
        Int.add_mul_emod_self_left]
    simp only [run, hP]
    refine ⟨trivial, trivial, ?_⟩
    rw [hd]; push_cast; ring
  | succ t ih =>
    intro x
    obtain ⟨a1, -, a3⟩ := ih (prv a s x)
    obtain ⟨-, b2, -⟩ := ih x
    simp only [run, a1, b2, a3]
    refine ⟨trivial, trivial, ?_⟩
    rw [hd]; push_cast; ring

section
variable {m a e s : ℕ} {g : ℕ → ℕ}

/-- If all particles are dead after turn `T`, then `g` is given by one type for each column from turn `T + 1` on. -/
theorem tail_form (hm : 2 ≤ m) (hs : s < a) (hg : IsGrundy {a, 2 * m * a, e * a + s} g) {T : ℕ}
    (he : (2 * m + 2) * (T + 1) + (m + 3) * (2 * m + 1) ≤ e)
    (hst : ∀ x : ℤ, 0 ≤ x → x < a → (run m a e s T x).st = .zero) {n : ℕ} (hn : (T + 2) * (e * a + s) ≤ n) :
    g n = typ m 0 (((n / a : ℕ) : ℤ) - (run m a e s (T + 1) ((n % a : ℕ) : ℤ)).an) := by
  have hm' : (2 : ℤ) ≤ m := by exact_mod_cast hm
  have hs0 : (0 : ℤ) ≤ s := by positivity
  have hs1 : (s : ℤ) < a := by exact_mod_cast hs
  have x0 : (0 : ℤ) ≤ ((n % a : ℕ) : ℤ) := by positivity
  have x1 : ((n % a : ℕ) : ℤ) < a := by exact_mod_cast Nat.mod_lt n (by omega)
  have hxy : ((n / a : ℕ) : ℤ) * a + ((n % a : ℕ) : ℤ) = n := by exact_mod_cast Nat.div_add_mod' n a
  generalize ((n % a : ℕ) : ℤ) = x at *
  generalize ((n / a : ℕ) : ℤ) = y at *
  have hn' : ((T : ℤ) + 2) * (e * a + s) ≤ n := by exact_mod_cast hn
  have hy : dsum a e s (T + 1) x ≤ y := by
    rw [dsum_le_iff hs0 hs1 (T + 1) x0 x1, hxy]; push_cast; linarith
  obtain ⟨d, hd⟩ : ∃ d, d = dsum a e s (T + 1) x := ⟨_, rfl⟩
  rw [← hd] at hy
  have r0 := Int.emod_nonneg (y - d) (show (2 * (m : ℤ) + 1) ≠ 0 by omega)
  have r1 := Int.emod_lt_of_pos (y - d) (show 0 < 2 * (m : ℤ) + 1 by omega)
  have hq := Int.mul_ediv_add_emod (y - d) (2 * m + 1)
  have q0 : 0 ≤ (y - d) / (2 * m + 1) := Int.ediv_nonneg (by omega) (by omega)
  obtain ⟨u, hu⟩ : ∃ u : ℕ, (u : ℤ) = (y - d) / (2 * m + 1) := ⟨_, Int.toNat_of_nonneg q0⟩
  rw [← hu] at hq
  generalize (y - d) % (2 * m + 1) = r at *
  have hlow : ((T : ℤ) + 2) * (e * a + s) ≤ (d + r) * a + x := by
    have := (dsum_le_iff (e := (e : ℤ)) hs0 hs1 (T + 1) x0 x1 (y := d + r)).1 (by omega)
    push_cast at this; linarith
  obtain ⟨n0, hn0⟩ : ∃ n0 : ℕ, (n0 : ℤ) = (d + r) * a + x :=
    ⟨_, Int.toNat_of_nonneg (le_trans (by positivity) hlow)⟩
  have hnn : n = n0 + u * ((2 * m + 1) * a) := by
    have : (n : ℤ) = n0 + u * ((2 * m + 1) * a) := by rw [hn0, ← hxy]; linear_combination (-(a : ℤ)) * hq
    exact_mod_cast this
  have hR : ∀ k, (T + 2) * (e * a + s) ≤ k → g (k + (2 * m + 1) * a) = g k := fun k hk => by
    have := relation_N hm hs hg he hst (k + (2 * m + 1) * a) (by omega)
    rwa [Nat.add_sub_cancel] at this
  have hge : (T + 2) * (e * a + s) ≤ n0 := by rw [← hn0] at hlow; exact_mod_cast hlow
  have hhi : d + r < dsum a e s (T + 1 + 1) x := by
    by_contra hc
    have h1 := (dsum_le_iff (e := (e : ℤ)) hs0 hs1 (T + 1 + 1) x0 x1).1 (not_lt.1 hc)
    have h2 : ¬ ((((T + 1 : ℕ) : ℤ) + 1) * (e * a + s) ≤ (d - 1) * a + x) := fun h => by
      have := (dsum_le_iff (e := (e : ℤ)) hs0 hs1 (T + 1) x0 x1).2 h; omega
    have h3 : r * a ≤ 2 * m * a := mul_le_mul_of_nonneg_right (by omega) (by omega)
    have h4 : (2 * m + 1) * a ≤ e * a := Nat.mul_le_mul_right _ (by nlinarith)
    have h5 : (2 * (m : ℤ) + 1) * a ≤ e * a := by exact_mod_cast h4
    push_cast at h1 h2; rw [not_le] at h2
    linarith
  have hz : (run m a e s (T + 1) x).st = .zero := by
    obtain ⟨p0, p1⟩ := prv_mem hs0 hs1 x0 x1
    simp only [run]; rw [hst _ p0 p1]; rfl
  rw [hnn, iter hR u n0 hge, ← col_g (g := g) (a := a) hn0.symm,
    turns_ext hm hs hg (T + 1) he x0 x1 (by omega) hhi, hz, val_zero (by omega)]
  exact typ_congr (-u) (by linear_combination hq)

/-- Two values of `c` in the same class modulo `Ka`, no class survives: the two sequences are equal from some place on. -/
theorem same_tail (hm : 2 ≤ m) (hs : s < a) {e' : ℕ} {g' : ℕ → ℕ} (hg : IsGrundy {a, 2 * m * a, e * a + s} g)
    (hg' : IsGrundy {a, 2 * m * a, e' * a + s} g') {i : ℤ} (h : (e' : ℤ) = e + (2 * m + 1) * i) {T : ℕ}
    (he : (2 * m + 2) * (T + 1) + (m + 3) * (2 * m + 1) ≤ e) (he' : (2 * m + 2) * (T + 1) + (m + 3) * (2 * m + 1) ≤ e')
    (hst : ∀ x : ℤ, 0 ≤ x → x < a → (run m a e s T x).st = .zero) : ∃ N, ∀ n, N ≤ n → g n = g' n := by
  refine ⟨max ((T + 2) * (e * a + s)) ((T + 2) * (e' * a + s)), fun n hn => ?_⟩
  rw [tail_form hm hs hg he hst (le_trans (le_max_left _ _) hn),
    tail_form hm hs hg' he' (fun x x0 x1 => by rw [(run_shift h T x).1]; exact hst x x0 x1) (le_trans (le_max_right _ _) hn),
    (run_shift h (T + 1) _).2.2]
  exact typ_congr (i * (((T + 1 : ℕ) : ℤ) + 1)) (by ring)

end

theorem evPer_congr {g g' : ℕ → ℕ} (h : ∃ N, ∀ n, N ≤ n → g n = g' n) (p : ℕ) (hp : EvPer g p) : EvPer g' p := by
  obtain ⟨N, hN⟩ := h
  obtain ⟨p0, M, hM⟩ := hp
  exact ⟨p0, N + M, fun n hn => by rw [← hN n (by omega), ← hN (n + p) (by omega), hM n (by omega)]⟩

theorem LeastPre.unique {g : ℕ → ℕ} {L L' : ℕ} (h : LeastPre g L) (h' : LeastPre g L') : L = L' := by
  obtain ⟨p, hp, hL⟩ := h
  obtain ⟨p', hp', hL'⟩ := h'
  obtain rfl := hp.unique hp'
  exact hL.unique hL'

/-- `c` lies in the class `r` modulo `Ka`, and satisfies condition (1) of AMR-2026-041. -/
def InClass (m a r c : ℕ) : Prop :=
  c % ((2 * m + 1) * a) = r ∧ 2 * (2 * m * (2 * m + 2) + (m + 8) * (2 * m + 1)) * a ≤ c

theorem InClass.js {m a r c : ℕ} (h : InClass m a r c) : r / a = c / a % (2 * m + 1) ∧ r % a = c % a := by
  rw [← h.1]
  exact ⟨by rw [mul_comm, Nat.mod_mul_right_div_self], Nat.mod_mod_of_dvd _ (Dvd.intro_left _ rfl)⟩

/-- The preperiod is linear on each class. -/
theorem preperiod_linear {m a : ℕ} (hm : 2 ≤ m) (ha : 1 ≤ a) (r : ℕ) : ∃ A B : ℤ, ∀ (c : ℕ) (g : ℕ → ℕ),
    InClass m a r c → IsGrundy {a, 2 * m * a, c} g → ∀ L, LeastPre g L → (L : ℤ) = A * c + B := by
  obtain ⟨j, hj⟩ : ∃ j : ℤ, j = ((r / a : ℕ) : ℤ) := ⟨_, rfl⟩
  obtain ⟨s, hs⟩ : ∃ s : ℤ, s = ((r % a : ℕ) : ℤ) := ⟨_, rfl⟩
  have key := fun (c : ℕ) (g : ℕ → ℕ) (hc : InClass m a r c) (hg : IsGrundy {a, 2 * m * a, c} g) =>
    theorem1_041 hm ha hg hc.2 (j := j) (s := s) (by rw [hj, hc.js.1]) (by rw [hs, hc.js.2])
  rcases Nat.eq_zero_or_pos (lastTurn m a j s) with h0 | h0
  · refine ⟨0, 0, fun c g hc hg L hL => ?_⟩
    rw [hL.unique ((key c g hc hg).1 h0)]; simp
  · by_cases hM : ∃ M : ℤ, IsGreatest {v | ∃ w : ℤ, 0 ≤ w ∧ w < a ∧ Sel m a j s w ∧ v = w + 1 + a * Cw m a j s w} M
    · obtain ⟨M, hM⟩ := hM
      refine ⟨lastTurn m a j s, M, fun c g hc hg L hL => ?_⟩
      obtain ⟨M', hM', L', h1, h2⟩ := (key c g hc hg).2 h0
      rw [hL.unique h2, h1, hM.unique hM']
    · exact ⟨0, 0, fun c g hc hg L hL => absurd (let ⟨M, h, _⟩ := (key c g hc hg).2 h0; ⟨M, h⟩) hM⟩

/-- The period is linear on each class. -/
theorem period_linear {m a : ℕ} (hm : 2 ≤ m) (ha : 1 ≤ a) (r : ℕ) : ∃ A B : ℤ, ∀ (c : ℕ) (g : ℕ → ℕ),
    InClass m a r c → IsGrundy {a, 2 * m * a, c} g → ∀ p, IsLeast {q | EvPer g q} p → (p : ℤ) = A * c + B := by
  have hm' : (2 : ℤ) ≤ m := by exact_mod_cast hm
  obtain ⟨j, hj⟩ : ∃ j : ℤ, j = ((r / a : ℕ) : ℤ) := ⟨_, rfl⟩
  obtain ⟨s, hs⟩ : ∃ s : ℤ, s = ((r % a : ℕ) : ℤ) := ⟨_, rfl⟩
  have key : ∀ (c : ℕ) (g : ℕ → ℕ), InClass m a r c → IsGrundy {a, 2 * m * a, c} g → ∀ p, IsLeast {q | EvPer g q} p →
      (p = c + a ↔ SurvS m a j s) ∧ (p = c + 2 * m * a ↔ SurvO m a j s) := fun c g hc hg p hp => by
    obtain ⟨-, -, -, p', hp', -, h1, h2, -⟩ :=
      theorem2_first hm ha hg hc.2 (j := j) (s := s) (by rw [hj, hc.js.1]) (by rw [hs, hc.js.2])
    obtain rfl := hp.unique hp'
    exact ⟨h1, h2⟩
  by_cases hS : SurvS m a j s
  · exact ⟨1, a, fun c g hc hg p hp => by rw [(key c g hc hg p hp).1.2 hS]; push_cast; ring⟩
  by_cases hO : SurvO m a j s
  · exact ⟨1, 2 * m * a, fun c g hc hg p hp => by rw [(key c g hc hg p hp).2.2 hO]; push_cast; ring⟩
  by_cases hex : ∃ (c : ℕ) (g : ℕ → ℕ) (p : ℕ), InClass m a r c ∧ IsGrundy {a, 2 * m * a, c} g ∧ IsLeast {q | EvPer g q} p
  · obtain ⟨c, g, p, hc, hg, hp⟩ := hex
    refine ⟨0, p, fun c' g' hc' hg' p' hp' => ?_⟩
    have hs1 : r % a < a := Nat.mod_lt _ (by omega)
    have form : ∀ {c}, InClass m a r c → c = c / a * a + r % a ∧ ((c / a : ℕ) : ℤ) = (2 * m + 1) * ((c / a / (2 * m + 1) : ℕ) : ℤ) + j ∧
        (2 * m + 2) * (2 * m - 1 + 1) + (m + 3) * (2 * m + 1) ≤ c / a := fun {c} hc => by
      have he : 2 * (2 * m * (2 * m + 2) + (m + 8) * (2 * m + 1)) ≤ c / a := (Nat.le_div_iff_mul_le (by omega)).2 hc.2
      refine ⟨by rw [hc.js.2]; exact (Nat.div_add_mod' c a).symm, ?_, by rw [Nat.sub_add_cancel (by omega)]; nlinarith⟩
      rw [hj, hc.js.1]; exact_mod_cast (Nat.div_add_mod (c / a) (2 * m + 1)).symm
    obtain ⟨f1, f2, f3⟩ := form hc
    obtain ⟨f1', f2', f3'⟩ := form hc'
    have j0 : 0 ≤ j := by rw [hj]; positivity
    have j1 : j ≤ 2 * m := by have := Nat.mod_lt (c / a) (show 0 < 2 * m + 1 by omega); rw [hj, hc.js.1]; omega
    have hs0' : (0 : ℤ) ≤ ((r % a : ℕ) : ℤ) := by positivity
    have hs1' : ((r % a : ℕ) : ℤ) < a := by exact_mod_cast hs1
    rw [hs] at hS hO
    have hst : ∀ x : ℤ, 0 ≤ x → x < a → (run m a ((c / a : ℕ) : ℤ) ((r % a : ℕ) : ℤ) (2 * m - 1) x).st = .zero := fun x x0 x1 => by
      obtain ⟨w, w0, w1, rfl⟩ := col_surj hs0' hs1' (2 * m - 1) x x0 x1
      exact (dead_iff hm' hs0' hs1' f2 j0 j1 _ w).2 (dead_of_N hm hs1 f2 j0 j1
        (fun t w _ _ h => by have := hit_le hm' hs0' hs1' f2 j0 j1 h; omega) hS hO w w0 w1)
    rw [f1] at hg; rw [f1'] at hg'
    have hsame := same_tail hm hs1 hg hg' (i := ((c' / a / (2 * m + 1) : ℕ) : ℤ) - ((c / a / (2 * m + 1) : ℕ) : ℤ))
      (by rw [f2, f2']; ring) f3 f3' hst
    have hset : {q | EvPer g q} = {q | EvPer g' q} := Set.ext fun q =>
      ⟨evPer_congr hsame q, evPer_congr (let ⟨N, h⟩ := hsame; ⟨N, fun n hn => (h n hn).symm⟩) q⟩
    rw [hset] at hp
    rw [hp'.unique hp]; simp
  · exact ⟨0, 0, fun c g hc hg p hp => absurd ⟨c, g, p, hc, hg, hp⟩ hex⟩

/-- **The part of Corollary 2 of AMR-2026-035 with even `k = 2m ≥ 4`**: for `a ≥ 1` and each class `r` modulo `Ka`, the least
preperiod `L` and the least eventual period `p` of the game `{a, ka, c}` are linear functions of `c`, for all `c` in the class
that satisfy condition (1) of AMR-2026-041. The numbers `A`, `B`, `A'`, `B'` depend only on `m`, `a` and `r`. -/
theorem linear_even {m a : ℕ} (hm : 2 ≤ m) (ha : 1 ≤ a) (r : ℕ) : ∃ A B A' B' : ℤ, ∀ (c : ℕ) (g : ℕ → ℕ),
    c % ((2 * m + 1) * a) = r → 2 * (2 * m * (2 * m + 2) + (m + 8) * (2 * m + 1)) * a ≤ c → IsGrundy {a, 2 * m * a, c} g →
    ∃ p L : ℕ, IsLeast {q | EvPer g q} p ∧ IsLeast {N | ∀ n, N ≤ n → g (n + p) = g n} L ∧
      (L : ℤ) = A * c + B ∧ (p : ℤ) = A' * c + B' := by
  obtain ⟨A, B, h1⟩ := preperiod_linear hm ha r
  obtain ⟨A', B', h2⟩ := period_linear hm ha r
  refine ⟨A, B, A', B', fun c g hr hc hg => ?_⟩
  obtain ⟨-, -, -, p, hp, hN, -⟩ := theorem2_first hm ha hg hc rfl rfl
  have hne : ∃ N, ∀ n, N ≤ n → g (n + p) = g n := ⟨_, hN⟩
  classical
  have hL : IsLeast {N | ∀ n, N ≤ n → g (n + p) = g n} (Nat.find hne) :=
    ⟨Nat.find_spec hne, fun N h => Nat.find_min' hne h⟩
  exact ⟨p, _, hp, hL, h1 c g ⟨hr, hc⟩ hg _ ⟨p, hp, hL⟩, h2 c g ⟨hr, hc⟩ hg p hp⟩

end Subtr041

#print axioms Subtr041.linear_even
