import Subtr035.Stability

/-!
# The relations `g(n) = g(n - c - δa)` (Section 6 of the paper)

`Reg X T`: from turn `T` on the surviving class is `X`. The turns after `T + 1` are not used: the relation holds on
`c` consecutive places, and the recurrence of the game extends it.
-/

namespace Subtr035

/-! ### Eventual periods -/

/-- `p` is an eventual period of `g`. -/
def EvPer (g : ℕ → ℕ) (p : ℕ) : Prop := 0 < p ∧ ∃ N, ∀ n, N ≤ n → g (n + p) = g n

theorem iter {g : ℕ → ℕ} {p N : ℕ} (h : ∀ n, N ≤ n → g (n + p) = g n) (k n : ℕ) (hn : N ≤ n) : g (n + k * p) = g n := by
  induction k with
  | zero => simp
  | succ k ih => rw [show n + (k + 1) * p = n + k * p + p by ring, h _ (by omega), ih]

/-- An eventual period holds from every place on from which some period holds. -/
theorem EvPer.from {g : ℕ → ℕ} {p P N : ℕ} (hp : EvPer g p) (hP : 0 < P) (h : ∀ n, N ≤ n → g (n + P) = g n) :
    ∀ n, N ≤ n → g (n + p) = g n := by
  obtain ⟨-, M, hM⟩ := hp
  intro n hn
  have h1 : M ≤ n + M * P := by have := Nat.le_mul_of_pos_right M hP; omega
  rw [← iter h M n hn, ← iter h M (n + p) (by omega), show n + p + M * P = n + M * P + p by ring, hM _ h1]

/-- The least eventual period divides every eventual period. -/
theorem least_dvd {g : ℕ → ℕ} {p P : ℕ} (hp : IsLeast {q | EvPer g q} p) (hP : EvPer g P) : p ∣ P := by
  by_contra hd
  have h0 : 0 < p := hp.1.1
  have h1 : 0 < P % p := Nat.pos_of_ne_zero fun h => hd (Nat.dvd_of_mod_eq_zero h)
  obtain ⟨-, M, hM⟩ := hP
  obtain ⟨-, N, hN⟩ := hp.1
  have : EvPer g (P % p) := ⟨h1, M + N, fun n hn => by
    rw [← iter hN (P / p) (n + P % p) (by omega), show n + P % p + P / p * p = n + (P / p * p + P % p) by ring,
      Nat.div_add_mod', hM n (by omega)]⟩
  exact absurd (hp.2 this) (by have := Nat.mod_lt P h0; omega)

theorem exists_least {g : ℕ → ℕ} {P : ℕ} (hP : EvPer g P) : ∃ p, IsLeast {q | EvPer g q} p := by
  classical
  exact ⟨Nat.find ⟨P, hP⟩, Nat.find_spec ⟨P, hP⟩, fun q hq => Nat.find_min' ⟨P, hP⟩ hq⟩

/-! ### From the columns to `g` -/

theorem col_nat (g : ℕ → ℕ) (a n : ℕ) : col g a ((n % a : ℕ) : ℤ) ((n / a : ℕ) : ℤ) = g n := by
  unfold col ext
  have h : ((n / a : ℕ) : ℤ) * a + ((n % a : ℕ) : ℤ) = n := by exact_mod_cast Nat.div_add_mod' n a
  rw [h, if_neg (by omega)]; rfl

/-- `n ≥ (t+1)c` if and only if `y ≥ E_t`, for `n = ya + x`. -/
theorem dsum_le_iff {a e s : ℤ} (hs : 0 ≤ s) (hs' : s < a) (t : ℕ) {x y : ℤ} (h0 : 0 ≤ x) (h1 : x < a) :
    dsum a e s t x ≤ y ↔ (t + 1) * (e * a + s) ≤ y * a + x := by
  obtain ⟨r, hr, r0, r1⟩ := dsum_eq (e := e) hs hs' t x h0 h1
  constructor
  · intro h
    have := Int.mul_le_mul_of_nonneg_right h (show 0 ≤ a by omega); omega
  · intro h
    by_contra hc
    have := Int.mul_le_mul_of_nonneg_right (show y + 1 ≤ dsum a e s t x by omega) (show 0 ≤ a by omega)
    rw [add_mul] at this; omega

/-- A relation on `c` consecutive places holds from there on. -/
theorem extend {A B c P N : ℕ} {g : ℕ → ℕ} (hg : IsGrundy {A, B, c} g) (hA : 0 < A) (hB : 0 < B) (hAc : A ≤ c)
    (hBc : B ≤ c) (hP : P ≤ N) (h : ∀ n, N ≤ n → n < N + c → g n = g (n - P)) : ∀ n, N ≤ n → g n = g (n - P) := by
  have hz : ∀ n : ℕ, ext g n = g n := fun n => by unfold ext; rw [if_neg (by omega)]; rfl
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro hn
    by_cases hc : n < N + c
    · exact h n hn hc
    have key : ∀ d : ℕ, 0 < d → d ≤ c → ext g ((n : ℤ) - d) = ext g (((n - P : ℕ) : ℤ) - d) := fun d d0 d1 => by
      rw [show (n : ℤ) - d = ((n - d : ℕ) : ℤ) by omega, show ((n - P : ℕ) : ℤ) - d = ((n - d - P : ℕ) : ℤ) by omega, hz, hz]
      exact ih (n - d) (by omega) (by omega)
    rw [← hz n, ← hz (n - P), ext_rec (n := (n : ℤ)) hg (by omega), ext_rec (n := ((n - P : ℕ) : ℤ)) hg (by omega), key A hA hAc, key B hB hBc,
      key c (by omega) le_rfl]

section
variable {m a e s : ℕ} {g : ℕ → ℕ}

/-- If in turn `T` all signs are `ε` and no state changes under `ε`, with the shift `δ`, then
`g(n) = g(n - c - δa)` for `n ≥ (T+2)c`. -/
theorem relation (hm : 2 ≤ m) (hs : s < a) (hg : IsGrundy {a, 2 * m * a, e * a + s} g) {T δ : ℕ} {ε : ℤ}
    (he : (2 * m + 2) * (T + 1) + (m + 3) * (2 * m + 1) ≤ e) (hδ : δ ≤ 2 * m)
    (hsg : ∀ x : ℤ, 0 ≤ x → x < a → (run m a e s T x).sg = ε)
    (hst : ∀ x : ℤ, 0 ≤ x → x < a → next m ε (run m a e s T x).st = (run m a e s T x).st ∧
      (∀ w, val m (run m a e s T x).st (w - del m ε (run m a e s T x).st) = val m (run m a e s T x).st (w - δ))) :
    ∀ n, (T + 2) * (e * a + s) ≤ n → g n = g (n - (e * a + s + δ * a)) := by
  have hs0 : (0 : ℤ) ≤ s := by positivity
  have hs1 : (s : ℤ) < a := by exact_mod_cast hs
  have he1 : 2 * m + 1 ≤ e := by nlinarith
  have ha2 : 2 * m * a ≤ e * a := Nat.mul_le_mul_right _ (by omega)
  have ha3 : a ≤ e * a := Nat.le_mul_of_pos_left _ (by omega)
  have hP : e * a + s + δ * a ≤ (T + 2) * (e * a + s) := by
    have h1 : δ * a ≤ 2 * m * a := Nat.mul_le_mul_right _ hδ
    have h2 : 2 * (e * a + s) ≤ (T + 2) * (e * a + s) := Nat.mul_le_mul_right _ (by omega)
    omega
  refine extend hg (by omega) (Nat.mul_pos (by omega) (by omega)) (by omega) (by omega) hP fun n n0 n1 => ?_
  have he0 : (2 * m + 2) * T + (m + 3) * (2 * m + 1) ≤ e := le_trans (by gcongr; omega) he
  have x0 : (0 : ℤ) ≤ ((n % a : ℕ) : ℤ) := by positivity
  have x1 : ((n % a : ℕ) : ℤ) < a := by exact_mod_cast Nat.mod_lt n (by omega)
  have hn : ((n / a : ℕ) : ℤ) * a + ((n % a : ℕ) : ℤ) = n := by exact_mod_cast Nat.div_add_mod' n a
  rw [← col_nat g a n]
  generalize ((n % a : ℕ) : ℤ) = x at *
  generalize ((n / a : ℕ) : ℤ) = y at *
  obtain ⟨p0, p1⟩ := prv_mem hs0 hs1 x0 x1
  have y0 : dsum a e s (T + 1) x ≤ y := (dsum_le_iff hs0 hs1 _ x0 x1).2 (by rw [hn]; exact_mod_cast (by linarith : (T + 1 + 1) * (e * a + s) ≤ n))
  have y1 : y < dsum a e s (T + 1 + 1) x := by
    by_contra hc
    have := (dsum_le_iff hs0 hs1 _ x0 x1).1 (not_lt.1 hc)
    rw [hn] at this
    have h2 : (T + 1 + 1 + 1) * (e * a + s) ≤ n := by exact_mod_cast this
    have h3 : (T + 1 + 1 + 1) * (e * a + s) = (T + 2) * (e * a + s) + (e * a + s) := by ring
    omega
  have hD : dsum a e s (T + 1) x = dsum a e s T (prv a s x) + dly e s x := rfl
  have hD2 : dsum a e s (T + 1 + 1) x = dsum a e s (T + 1) (prv a s x) + dly e s x := rfl
  have h1 := turns hm hs hg (T + 1) he x x0 x1 y (by omega) y1
  have h2 := turns hm hs hg T he0 _ p0 p1 (y - dly e s x - δ) (by omega) (by omega)
  obtain ⟨c1, c2⟩ := hst _ p0 p1
  have hr : (run m a e s (T + 1) x).st = next m (run m a e s T x).sg (run m a e s T (prv a s x)).st := rfl
  have hr' : (run m a e s (T + 1) x).an =
    (run m a e s T (prv a s x)).an + dly e s x + del m (run m a e s T x).sg (run m a e s T (prv a s x)).st := rfl
  rw [h1, hr, hr', hsg x x0 x1, c1,
    show y - ((run m a e s T (prv a s x)).an + dly e s x + del m ε (run m a e s T (prv a s x)).st) =
      y - (run m a e s T (prv a s x)).an - dly e s x - del m ε (run m a e s T (prv a s x)).st by ring, c2,
    show y - (run m a e s T (prv a s x)).an - dly e s x - δ = y - dly e s x - δ - (run m a e s T (prv a s x)).an by ring,
    ← h2]
  unfold col ext
  have h3 := dly_eq a e s x
  have h4 : (y - dly e s x - δ) * a + prv a s x = ((n - (e * a + s + δ * a) : ℕ) : ℤ) := by
    rw [Nat.cast_sub (by omega)]; push_cast; linear_combination hn - h3
  rw [h4, if_neg (by omega)]; rfl

/-- If all particles are dead in turn `T`, then `g(n) = g(n - Ka)` for `n ≥ (T+2)c`. -/
theorem relation_N (hm : 2 ≤ m) (hs : s < a) (hg : IsGrundy {a, 2 * m * a, e * a + s} g) {T : ℕ}
    (he : (2 * m + 2) * (T + 1) + (m + 3) * (2 * m + 1) ≤ e)
    (hst : ∀ x : ℤ, 0 ≤ x → x < a → (run m a e s T x).st = .zero) :
    ∀ n, (T + 2) * (e * a + s) ≤ n → g n = g (n - (2 * m + 1) * a) := by
  have hm' : (2 : ℤ) ≤ m := by exact_mod_cast hm
  have hs0 : (0 : ℤ) ≤ s := by positivity
  have hs1 : (s : ℤ) < a := by exact_mod_cast hs
  have he1 : 2 * m + 1 ≤ e := by nlinarith
  have ha2 : 2 * m * a ≤ e * a := Nat.mul_le_mul_right _ (by omega)
  have ha3 : a ≤ e * a := Nat.le_mul_of_pos_left _ (by omega)
  have ha4 : (2 * m + 1) * a ≤ e * a := Nat.mul_le_mul_right _ he1
  have hP : (2 * m + 1) * a ≤ (T + 2) * (e * a + s) := by
    have h2 : 2 * (e * a + s) ≤ (T + 2) * (e * a + s) := Nat.mul_le_mul_right _ (by omega)
    omega
  refine extend hg (by omega) (Nat.mul_pos (by omega) (by omega)) (by omega) (by omega) hP fun n n0 n1 => ?_
  have he0 : (2 * m + 2) * T + (m + 3) * (2 * m + 1) ≤ e := le_trans (by gcongr; omega) he
  have x0 : (0 : ℤ) ≤ ((n % a : ℕ) : ℤ) := by positivity
  have x1 : ((n % a : ℕ) : ℤ) < a := by exact_mod_cast Nat.mod_lt n (by omega)
  have hn : ((n / a : ℕ) : ℤ) * a + ((n % a : ℕ) : ℤ) = n := by exact_mod_cast Nat.div_add_mod' n a
  rw [← col_nat g a n]
  generalize ((n % a : ℕ) : ℤ) = x at *
  generalize ((n / a : ℕ) : ℤ) = y at *
  have y0 : dsum a e s (T + 1) x ≤ y := (dsum_le_iff hs0 hs1 _ x0 x1).2 (by rw [hn]; exact_mod_cast (by linarith : (T + 1 + 1) * (e * a + s) ≤ n))
  have y1 : y < dsum a e s (T + 1 + 1) x := by
    by_contra hc
    have := (dsum_le_iff hs0 hs1 _ x0 x1).1 (not_lt.1 hc)
    rw [hn] at this
    have h2 : (T + 1 + 1 + 1) * (e * a + s) ≤ n := by exact_mod_cast this
    have h3 : (T + 1 + 1 + 1) * (e * a + s) = (T + 2) * (e * a + s) + (e * a + s) := by ring
    omega
  have gap := dsum_gap (e := e) hs0 hs1 T x0 x1
  have d1 := all_dead hs0 hs1 hst 1 x x0 x1
  obtain ⟨z, hz⟩ := type_kept (e := e) hm' hs0 hs1 T x0 x1
  rw [hst x x0 x1] at hz
  have h1 := turns hm hs hg (T + 1) he x x0 x1 y (by omega) y1
  rw [d1, val_zero (by omega)] at h1
  have h2 : col g a x (y - (2 * m + 1)) = typ m 0 (y - (2 * m + 1) - (run m a e s T x).an) := by
    by_cases hc : y - (2 * m + 1) < dsum a e s (T + 1) x
    · rw [turns hm hs hg T he0 x x0 x1 _ (by omega) hc, hst x x0 x1, val_zero (by omega)]
    · rw [turns hm hs hg (T + 1) he x x0 x1 _ (by omega) (by omega), d1, val_zero (by omega)]
      exact typ_congr (-z) (by simp only [final] at hz; linear_combination -hz)
  have h5 : col g a x y = col g a x (y - (2 * m + 1)) := by
    rw [h1, h2]; exact typ_congr (1 - z) (by simp only [final] at hz; linear_combination -hz)
  rw [h5]
  unfold col ext
  have h4 : (y - (2 * m + 1)) * a + x = ((n - (2 * m + 1) * a : ℕ) : ℤ) := by
    rw [Nat.cast_sub (by omega)]; push_cast; linear_combination hn
  rw [h4, if_neg (by omega)]; rfl

end

end Subtr035

#print axioms Subtr035.relation
#print axioms Subtr035.relation_N
#print axioms Subtr035.least_dvd
