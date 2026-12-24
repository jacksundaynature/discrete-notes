import Subtr041.Visits

/-!
# From the visits to the Grundy sequence

`c = ea + s`. A heap `n` is written as `n = (t+1)c + w + a(A_w - E_w + z)`, where `A_w - E_w` is the distance of the anchor
of `w` after turn `t` from the start of the turn. Then `g(n + c + δa)` is read in the visit of `w` in turn `t + 1`, and
`g(n)` in its input.
-/

namespace Subtr041

open Subtr035

section
variable {m a e s : ℕ} {g : ℕ → ℕ}

/-- The anchor after turn `t`, from the start of the turn. -/
def off (m a e s : ℤ) (t : ℕ) (w : ℤ) : ℤ := (run m a e s t (vcol a s t w)).an - dsum a e s t (vcol a s t w)

theorem off_bd {m a e s : ℤ} (hm : 2 ≤ m) (hs : 0 ≤ s) (hs' : s < a) (t : ℕ) (w : ℤ) :
    -(2 * m) ≤ off m a e s t w ∧ off m a e s t w ≤ 2 * m + (2 * m + 2) * t := by
  obtain ⟨-, -, b0, b1, -⟩ := run_inv (e := e) hm hs hs' t _ (col_mem hs hs' t w).1 (col_mem hs hs' t w).2
  unfold off; constructor <;> linarith

theorem place (a b : ℤ) (ha : 0 < a) (f : ℤ → ℤ) (n : ℤ) : ∃ w z, 0 ≤ w ∧ w < a ∧ n = b + w + a * (f w + z) :=
  ⟨(n - b) % a, (n - b) / a - f ((n - b) % a), Int.emod_nonneg _ (by omega), Int.emod_lt_of_pos _ ha, by
    have := Int.mul_ediv_add_emod (n - b) a; linear_combination -this⟩

/-- `g(n + c + δa)` and `g(n)` for a visit in turn `t + 1`. -/
theorem g_pair (hm : 2 ≤ m) (hs : s < a) (hg : IsGrundy {a, 2 * m * a, e * a + s} g) {t δ : ℕ} (hδ : δ ≤ 2 * m)
    (he : (2 * m + 2) * (t + 1) + (m + 3) * (2 * m + 1) ≤ e) {w z : ℤ} (w0 : 0 ≤ w) (w1 : w < a) {n : ℕ}
    (hn : (n : ℤ) = (t + 1) * (e * a + s) + w + a * (off m a e s t w + z))
    (hlo : (t + 1) * (e * a + s) ≤ n + (2 * m + 1) * a) (hhi : n + (e * a + s + δ * a) < (t + 3) * (e * a + s)) :
    g (n + (e * a + s + δ * a)) =
      val m (next m (run m a e s t (vcol a s (t + 1) w)).sg (run m a e s t (vcol a s t w)).st)
        (z + δ - del m (run m a e s t (vcol a s (t + 1) w)).sg (run m a e s t (vcol a s t w)).st) ∧
    g n = val m (run m a e s t (vcol a s t w)).st z := by
  have hs0 : (0 : ℤ) ≤ s := by positivity
  have hs1 : (s : ℤ) < a := by exact_mod_cast hs
  have he0 : (2 * m + 2) * t + (m + 3) * (2 * m + 1) ≤ e := le_trans (by gcongr; omega) he
  obtain ⟨x0, x1⟩ := col_mem (a := (a : ℤ)) hs0 hs1 (t + 1) w
  obtain ⟨p0, p1⟩ := col_mem (a := (a : ℤ)) hs0 hs1 t w
  have hprv := prv_col (a := (a : ℤ)) hs0 hs1 t w
  have hd := dsum_w (e := (e : ℤ)) hs0 hs1 w0 w1 t
  have hdl := dly_eq (a : ℤ) e s (vcol a s (t + 1) w)
  rw [hprv] at hdl
  have hD : dsum a e s (t + 1) (vcol a s (t + 1) w) = dsum a e s t (vcol a s t w) + dly e s (vcol a s (t + 1) w) := by
    simp only [dsum]; rw [hprv]
  have hD2 : dsum a e s (t + 1 + 1) (vcol a s (t + 1) w) = dsum a e s (t + 1) (vcol a s t w) + dly e s (vcol a s (t + 1) w) := by
    rw [dsum, hprv]
  unfold off at hn
  obtain ⟨y, hy⟩ : ∃ y, y = (run m a e s t (vcol a s t w)).an + dly e s (vcol a s (t + 1) w) + z + δ := ⟨_, rfl⟩
  have hyn : y * a + vcol a s (t + 1) w = n + (e * a + s + δ * a) := by rw [hy]; linear_combination hdl + hd - hn
  have lo : dsum a e s (t + 1) (vcol a s (t + 1) w) ≤ y + (2 * m + 1) - δ := by
    rw [dsum_le_iff hs0 hs1 (t + 1) x0 x1]
    have hlo' : ((t : ℤ) + 1) * (e * a + s) ≤ n + (2 * m + 1) * a := by exact_mod_cast hlo
    push_cast; linarith [show (y + (2 * m + 1) - δ) * (a : ℤ) = y * a + (2 * m + 1) * a - δ * a by ring]
  have hi : y < dsum a e s (t + 1 + 1) (vcol a s (t + 1) w) := by
    by_contra hc
    have h3 := (dsum_le_iff hs0 hs1 (t + 1 + 1) x0 x1).1 (not_lt.1 hc)
    have hhi' : (n : ℤ) + (e * a + s + δ * a) < (t + 3) * (e * a + s) := by exact_mod_cast hhi
    rw [hyn] at h3; push_cast at h3; linarith
  have hδ' : (δ : ℤ) ≤ 2 * m := by exact_mod_cast hδ
  constructor
  · rw [← col_g (g := g) (a := a) (n := n + (e * a + s + δ * a)) (x := vcol a s (t + 1) w) (y := y) (by rw [hyn]; push_cast; ring),
      turns_ext hm hs hg (t + 1) he x0 x1 (by omega) hi]
    simp only [run]; rw [hprv, hy]; congr 1; ring
  · rw [← col_g' (g := g) (a := a) (e := e) (s := s) (δ := δ) hyn, hprv, turns_ext hm hs hg t he0 p0 p1 (by omega) (by omega), hy]
    congr 1; ring

/-- `g(n + Ka)` and `g(n)` for a visit in turn `t`. -/
theorem g_pairN (hm : 2 ≤ m) (hs : s < a) (hg : IsGrundy {a, 2 * m * a, e * a + s} g) {t : ℕ}
    (he : (2 * m + 2) * t + (m + 3) * (2 * m + 1) ≤ e) {w z : ℤ} (w0 : 0 ≤ w) (w1 : w < a) {n : ℕ}
    (hn : (n : ℤ) = (t + 1) * (e * a + s) + w + a * (off m a e s t w + (z - (2 * m + 1))))
    (hlo : (t + 1) * (e * a + s) ≤ n + (2 * m + 1) * a) (hhi : n + (2 * m + 1) * a < (t + 2) * (e * a + s)) :
    g (n + (2 * m + 1) * a) = val m (run m a e s t (vcol a s t w)).st z ∧
    g n = val m (run m a e s t (vcol a s t w)).st (z - (2 * m + 1)) := by
  have hs0 : (0 : ℤ) ≤ s := by positivity
  have hs1 : (s : ℤ) < a := by exact_mod_cast hs
  obtain ⟨p0, p1⟩ := col_mem (a := (a : ℤ)) hs0 hs1 t w
  have hd := dsum_w (e := (e : ℤ)) hs0 hs1 w0 w1 t
  unfold off at hn
  obtain ⟨y, hy⟩ : ∃ y, y = (run m a e s t (vcol a s t w)).an + z := ⟨_, rfl⟩
  have hyn : y * a + vcol a s t w = n + (2 * m + 1) * a := by rw [hy]; linear_combination hd - hn
  have lo : dsum a e s t (vcol a s t w) ≤ y := by
    rw [dsum_le_iff hs0 hs1 t p0 p1, hyn]; exact_mod_cast hlo
  have hi : y < dsum a e s (t + 1) (vcol a s t w) := by
    by_contra hc
    have h3 := (dsum_le_iff hs0 hs1 (t + 1) p0 p1).1 (not_lt.1 hc)
    have hhi' : (n : ℤ) + (2 * m + 1) * a < (t + 2) * (e * a + s) := by exact_mod_cast hhi
    rw [hyn] at h3; push_cast at h3; linarith
  constructor
  · rw [← col_g (g := g) (a := a) (n := n + (2 * m + 1) * a) (x := vcol a s t w) (y := y) (by rw [hyn]; push_cast; ring),
      turns_ext hm hs hg t he p0 p1 (by omega) hi, hy]
    congr 1; ring
  · rw [← col_g (g := g) (a := a) (n := n) (x := vcol a s t w) (y := y - (2 * m + 1)) (by linear_combination hyn),
      turns_ext hm hs hg t he p0 p1 (by omega) (by omega), hy]
    congr 1; ring

/-- If all particles are dead after turn `t`, there is no difference of `g(n + Ka)` and `g(n)` in turn `t`. -/
theorem g_dead (hm : 2 ≤ m) (hs : s < a) (hg : IsGrundy {a, 2 * m * a, e * a + s} g) {t : ℕ}
    (he : (2 * m + 2) * t + (m + 3) * (2 * m + 1) ≤ e)
    (hd : ∀ x : ℤ, 0 ≤ x → x < a → (run m a e s t x).st = .zero) {n : ℕ}
    (hlo : (t + 1) * (e * a + s) ≤ n + (2 * m + 1) * a) (hhi : n + (2 * m + 1) * a < (t + 2) * (e * a + s)) :
    g (n + (2 * m + 1) * a) = g n := by
  have hs0 : (0 : ℤ) ≤ s := by positivity
  have hs1 : (s : ℤ) < a := by exact_mod_cast hs
  obtain ⟨w, z, w0, w1, hn⟩ := place a ((t + 1) * (e * a + s)) (by omega) (fun w => off m a e s t w - (2 * m + 1)) n
  obtain ⟨h1, h2⟩ := g_pairN hm hs hg he w0 w1 (z := z) (by rw [hn]; ring) hlo hhi
  obtain ⟨p0, p1⟩ := col_mem (a := (a : ℤ)) hs0 hs1 t w
  rw [h1, h2, hd _ p0 p1, val_zero (by omega), val_zero (by omega)]
  exact typ_congr 1 (by ring)

/-- Before turn 0 each column has the period `K`. -/
theorem g_start (hm : 2 ≤ m) (hs : s < a) (hg : IsGrundy {a, 2 * m * a, e * a + s} g) {n : ℕ}
    (hhi : n + (2 * m + 1) * a < e * a + s) : g (n + (2 * m + 1) * a) = g n := by
  have hs0 : (0 : ℤ) ≤ s := by positivity
  have hs1 : (s : ℤ) < a := by exact_mod_cast hs
  have x0 : (0 : ℤ) ≤ ((n % a : ℕ) : ℤ) := by positivity
  have x1 : ((n % a : ℕ) : ℤ) < a := by exact_mod_cast Nat.mod_lt n (by omega)
  have hn : ((n / a : ℕ) : ℤ) * a + ((n % a : ℕ) : ℤ) = n := by exact_mod_cast Nat.div_add_mod' n a
  have y0 : (0 : ℤ) ≤ ((n / a : ℕ) : ℤ) := by positivity
  generalize ((n % a : ℕ) : ℤ) = x at *
  generalize ((n / a : ℕ) : ℤ) = y at *
  have hi : y + (2 * m + 1) < dly e s x := by
    by_contra hc
    have h3 := (dsum_le_iff (e := (e : ℤ)) hs0 hs1 0 x0 x1).1 (not_lt.1 hc)
    have hhi' : (n : ℤ) + (2 * m + 1) * a < e * a + s := by exact_mod_cast hhi
    push_cast at h3; linarith [show (y + (2 * m + 1)) * (a : ℤ) = y * a + (2 * m + 1) * a by ring]
  rw [← col_g (g := g) (a := a) (n := n + (2 * m + 1) * a) (x := x) (y := y + (2 * m + 1)) (by push_cast; linear_combination hn),
    ← col_g (g := g) (a := a) hn, col_start (by omega) hg hs x0 x1 _ (by omega) hi, col_start (by omega) hg hs x0 x1 _ y0 (by omega)]
  exact typ_congr 1 (by ring)

/-- Turn 0 if class S has lives at most 1, or for class O: the column is the shifted input from the start of the input on. -/
theorem g_zero {q j : ℤ} (hm : 2 ≤ m) (hs : s < a) (hg : IsGrundy {a, 2 * m * a, e * a + s} g)
    (he' : (e : ℤ) = (2 * m + 1) * q + j) (h0 : 0 ≤ j) (h1 : j ≤ 2 * m)
    (he : (m + 3) * (2 * m + 1) ≤ e) {δ : ℕ}
    (hc : (δ = 1 ∧ ∀ w : ℤ, 0 ≤ w → w < a → ¬ clO m a j s w ∧ life m a j s w ≤ 1) ∨
      (δ = 2 * m ∧ ∀ w : ℤ, 0 ≤ w → w < a → clO m a j s w)) {n : ℕ}
    (hhi : n + (e * a + s + δ * a) < 2 * (e * a + s)) : g (n + (e * a + s + δ * a)) = g n := by
  have hm' : (2 : ℤ) ≤ m := by exact_mod_cast hm
  have hs0 : (0 : ℤ) ≤ s := by positivity
  have hs1 : (s : ℤ) < a := by exact_mod_cast hs
  have w0 : (0 : ℤ) ≤ ((n % a : ℕ) : ℤ) := by positivity
  have w1 : ((n % a : ℕ) : ℤ) < a := by exact_mod_cast Nat.mod_lt n (by omega)
  have hn : ((n / a : ℕ) : ℤ) * a + ((n % a : ℕ) : ℤ) = n := by exact_mod_cast Nat.div_add_mod' n a
  have v0 : (0 : ℤ) ≤ ((n / a : ℕ) : ℤ) := by positivity
  generalize ((n % a : ℕ) : ℤ) = w at *
  generalize ((n / a : ℕ) : ℤ) = v at *
  obtain ⟨x0, x1⟩ := nx_mem hs0 hs1 w
  have hprv := prv_nx hs0 hs1 w0 w1
  have hdl := dly_eq (a : ℤ) e s (nx a s w)
  rw [hprv] at hdl
  have hyn : (v + δ + dly e s (nx a s w)) * a + nx a s w = n + (e * a + s + δ * a) := by linear_combination hdl + hn
  have hi : v + δ + dly e s (nx a s w) < dsum a e s 1 (nx a s w) := by
    by_contra hc
    have h3 := (dsum_le_iff hs0 hs1 1 x0 x1).1 (not_lt.1 hc)
    have hhi' : (n : ℤ) + (e * a + s + δ * a) < 2 * (e * a + s) := by exact_mod_cast hhi
    rw [hyn] at h3; push_cast at h3; linarith
  have hi' : v + δ < dly e s w := by simp only [dsum] at hi; rw [hprv] at hi; omega
  have hd0 : (0 : ℤ) ≤ δ := by positivity
  rw [← col_g (g := g) (a := a) hn, col_start (by omega) hg hs w0 w1 v v0 (by omega),
    ← col_g (g := g) (a := a) (n := n + (e * a + s + δ * a)) (x := nx a s w) (y := v + δ + dly e s (nx a s w)) (by rw [hyn]; push_cast; ring),
    turns_ext hm hs hg 0 (by omega) x0 x1 (by simp only [dsum]; omega) hi]
  have hP := ptyp_nx (a := (a : ℤ)) (s := s) hm' he' h0 h1 w
  obtain ⟨b0, b1⟩ := dd_bd (m := (m : ℤ)) (a := a) (s := s) h0 h1 w
  unfold ptyp at hP
  simp only [run, hP]
  rcases hc with ⟨rfl, hc⟩ | ⟨rfl, hc⟩
  · obtain ⟨c, hl⟩ := hc w w0 w1
    unfold life at hl; rw [if_neg c] at hl; unfold clO at c
    rcases (show dd m a j s w = 2 * m ∨ dd m a j s w = 2 * m - 2 by omega) with hd | hd <;> rw [hd]
    · rw [startSt, if_pos (by omega), startAn, if_pos (by omega), val_zero (by omega)]
      exact typ_congr 1 (by push_cast; ring)
    · rw [startSt, if_neg (by omega), if_neg (by omega), startAn, if_neg (by omega),
        show (m : ℤ) + 1 - (2 * m - (2 * m - 2)) / 2 = m by omega, ← start_S hm' v0]
      congr 1; push_cast; ring
  · have c := hc w w0 w1
    unfold clO at c
    obtain ⟨i, hi⟩ : ∃ i, dd m a j s w = 2 * i + 1 := ⟨dd m a j s w / 2, by omega⟩
    rw [hi]
    rcases (show i = 0 ∨ 1 ≤ i by omega) with rfl | hi0
    · rw [startSt, if_pos (by omega), startAn, if_pos (by omega), val_zero (by omega)]
      exact typ_congr 1 (by push_cast; ring)
    · rw [startSt, if_neg (by omega), if_pos (by omega), startAn, if_pos (by omega),
        show (m : ℤ) - 1 - (2 * m - (2 * i + 1)) / 2 = i by omega, ← start_O (i := i) hm' hi0 (by omega) v0]
      congr 1; push_cast; ring

end

end Subtr041
