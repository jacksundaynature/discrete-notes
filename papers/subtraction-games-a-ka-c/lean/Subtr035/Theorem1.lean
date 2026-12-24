import Subtr035.Relations

/-!
# Theorem 1 of AMR-2026-035

`theoremF`: the table of Theorem 1 if `c/a ≥ 4m(3m+4)`, a bound that does not depend on `a`. The papers have no
theorem with this name. It is used for the first part of Theorem 2 of AMR-2026-041, but it is not a formalization of that
report: it contains neither the formula for the preperiod nor the statements about the turns.
`theorem1`: Theorem 1 with the condition (1) and the bound `(T+3)c` of the paper.
-/

namespace Subtr035

/-- The first letter of row 1 of an alive state is 2. -/
theorem val_anchor {m : ℤ} {X : St} (hm : 2 ≤ m) (hX : X.Valid m) : val m X 0 = 2 := by
  rw [val_at 0 0 (by omega) (by ring) le_rfl (by omega)]
  cases X with
  | zero => rfl
  | O i => simp only [St.Valid] at hX; simp only [cell, rO]; split_ifs <;> first | rfl | (exfalso; omega)
  | S i u =>
    simp only [St.Valid] at hX
    simp only [cell, rA, rB, rD, T, rW]; split_ifs <;> first | rfl | (exfalso; omega)

theorem final_ne {m : ℤ} {X : St} (hX : X.Valid m) (h : X ≠ .zero) : 0 < final X ∧ final X < 2 * m + 1 := by
  cases X with
  | zero => exact absurd rfl h
  | O i => simp only [St.Valid] at hX; simp only [final]; omega
  | S i u => simp only [St.Valid] at hX; simp only [final]; omega

theorem typ_two {m P y : ℤ} (h : typ m P y = 2) : (y - P) % (2 * m + 1) = 0 := by
  by_contra hc
  unfold typ at h; rw [if_neg hc] at h; split_ifs at h <;> omega

section
variable {m a e s : ℕ} {g : ℕ → ℕ}

/-- The period `P` is the least one (Section 6, "The period is not a proper divisor"). -/
theorem least_per (hm : 2 ≤ m) (hs : s < a) (hg : IsGrundy {a, 2 * m * a, e * a + s} g) {T P : ℕ} (hT : 1 ≤ T)
    (he : 2 * ((2 * m + 2) * T + (2 * m + 1) * m + 5 * m + 2) ≤ e) (hP : e * a + s ≤ P)
    (hP' : P ≤ e * a + s + 2 * m * a) (hr : ∀ n, (T + 2) * (e * a + s) ≤ n → g n = g (n - P))
    (hal : ∃ x : ℤ, 0 ≤ x ∧ x < a ∧ (run m a e s (T + 1) x).st ≠ .zero) :
    IsLeast {q | EvPer g q} P := by
  have hm' : (2 : ℤ) ≤ m := by exact_mod_cast hm
  have hs0 : (0 : ℤ) ≤ s := by positivity
  have hs1 : (s : ℤ) < a := by exact_mod_cast hs
  obtain ⟨F, hF⟩ : ∃ F, F = (2 * m + 2) * T := ⟨_, rfl⟩
  obtain ⟨M, hM⟩ : ∃ M, M = (2 * m + 1) * m := ⟨_, rfl⟩
  have F1 : 2 * m + 2 ≤ F := by rw [hF]; exact Nat.le_mul_of_pos_right _ hT
  have M1 : 2 * m + 1 ≤ M := by rw [hM]; exact Nat.le_mul_of_pos_right _ (by omega)
  have hFZ : ((2 : ℤ) * m + 2) * T = F := by rw [hF]; push_cast; ring
  have hFZ1 : ((2 : ℤ) * m + 2) * ((T + 1 : ℕ) : ℤ) = F + 2 * m + 2 := by rw [hF]; push_cast; ring
  have hMZ : ((2 : ℤ) * m + 1) * m = M := by rw [hM]; push_cast; ring
  rw [← hF, ← hM] at he
  have e0 : (2 * m + 2) * T + (m + 3) * (2 * m + 1) ≤ e := by
    rw [← hF, show (m + 3) * (2 * m + 1) = (2 * m + 1) * m + 6 * m + 3 by ring, ← hM]; omega
  have e1 : (2 * m + 2) * (T + 1) + (m + 3) * (2 * m + 1) ≤ e := by
    rw [show (2 * m + 2) * (T + 1) = (2 * m + 2) * T + 2 * m + 2 by ring, ← hF,
      show (m + 3) * (2 * m + 1) = (2 * m + 1) * m + 6 * m + 3 by ring, ← hM]; omega
  obtain ⟨c, hc⟩ : ∃ c, c = e * a + s := ⟨_, rfl⟩
  obtain ⟨A, hA⟩ : ∃ A, A = (T + 1) * c + (2 * m + F + M + 1) * a := ⟨_, rfl⟩
  have hbig : 2 * (F + M + 5 * m + 2) * a ≤ c := by
    rw [hc]; exact le_trans (Nat.mul_le_mul_right _ he) (by omega)
  have hAc : 2 * A + 2 * ((2 * m + 1) * a) + 2 * m * a + c ≤ 2 * ((T + 2) * c) := by
    rw [hA]; linarith [show 2 * ((T + 1) * c + (2 * m + F + M + 1) * a) + 2 * ((2 * m + 1) * a) + 2 * m * a + c =
      2 * ((T + 1) * c) + 2 * (F + M + 5 * m + 2) * a + c by ring, show 2 * ((T + 2) * c) = 2 * ((T + 1) * c) + c + c by ring]
  have h2c : (T + 2) * c = (T + 1) * c + c := by ring
  have hc0 : 0 < c := by have := Nat.le_mul_of_pos_left a (show 0 < 2 * (F + M + 5 * m + 2) by omega); omega
  rw [← hc] at hP hP' hr
  have hPN : P ≤ (T + 2) * c := by
    have : 2 * m * a ≤ (T + 2) * c := by omega
    have h3 : c ≤ (T + 1) * c := Nat.le_mul_of_pos_left _ (by omega)
    have h4 : 2 * m * a ≤ 2 * (F + M + 5 * m + 2) * a := Nat.mul_le_mul_right _ (by omega)
    omega
  have hrP : ∀ n, (T + 2) * c - P ≤ n → g (n + P) = g n := fun n hn => by
    rw [hr (n + P) (by omega), Nat.add_sub_cancel]
  have hEv : EvPer g P := ⟨by omega, _, hrP⟩
  obtain ⟨p, hp⟩ := exists_least hEv
  suffices p = P by rw [← this]; exact hp
  by_contra hne
  obtain ⟨k, hk⟩ := least_dvd hp hEv
  have p0 : 0 < p := hp.1.1
  have h2p : 2 * p ≤ P := by
    have : 2 ≤ k := by
      rcases k with _ | _ | k
      · simp at hk; omega
      · simp at hk; omega
      · omega
    rw [hk, mul_comm]; exact Nat.mul_le_mul_left _ this
  have hp1 := hp.1.from (show 0 < P by omega) hrP
  -- in the window between two turns all columns have the period `K`
  have win : ∀ n, A ≤ n → n + (2 * m + 1) * a < (T + 2) * c → g (n + (2 * m + 1) * a) = g n := by
    intro n n0 n1
    have x0 : (0 : ℤ) ≤ ((n % a : ℕ) : ℤ) := by positivity
    have x1 : ((n % a : ℕ) : ℤ) < a := by exact_mod_cast Nat.mod_lt n (by omega)
    have hn : ((n / a : ℕ) : ℤ) * a + ((n % a : ℕ) : ℤ) = n := by exact_mod_cast Nat.div_add_mod' n a
    have h1 := col_nat g a (n + (2 * m + 1) * a)
    rw [Nat.add_mul_mod_self_right, Nat.add_mul_div_right _ _ (show 0 < a by omega)] at h1
    rw [← h1, ← col_nat g a n]
    push_cast
    push_cast at hn x0 x1
    generalize ((n : ℤ) % a) = x at *
    generalize ((n : ℤ) / a) = y at *
    obtain ⟨v, -, b0, b1, -⟩ := run_inv (e := e) hm' hs0 hs1 T x x0 x1
    obtain ⟨r, hr1, r0, r1⟩ := dsum_eq (e := e) hs0 hs1 T x x0 x1
    have hcZ : ((e : ℤ) * a + s) = c := by rw [hc]; push_cast; ring
    have y0 : dsum a e s T x + (2 * m + F + M) ≤ y := by
      by_contra hcon
      have h5 := Int.mul_le_mul_of_nonneg_right (show y + 1 ≤ dsum a e s T x + (2 * m + F + M) by omega) (show (0 : ℤ) ≤ a by omega)
      have h6 : ((T : ℤ) + 1) * c + (2 * m + F + M + 1) * a ≤ n := by rw [hA] at n0; exact_mod_cast n0
      rw [hcZ] at hr1
      linarith [show (y + 1) * (a : ℤ) = y * a + a by ring, show (dsum a e s T x + (2 * m + F + M)) * (a : ℤ) =
        dsum a e s T x * a + (2 * m + F + M + 1) * a - a by ring]
    have y1 : y + (2 * m + 1) < dsum a e s (T + 1) x := by
      by_contra hcon
      have h5 := (dsum_le_iff hs0 hs1 _ x0 x1).1 (not_lt.1 hcon)
      rw [hcZ] at h5
      have h6 : (n : ℤ) + (2 * m + 1) * a < (T + 2) * c := by exact_mod_cast n1
      push_cast at h5
      linarith [show (y + (2 * (m : ℤ) + 1)) * a = y * a + (2 * m + 1) * a by ring,
        show ((T : ℤ) + 1 + 1) * c = (T + 2) * c by ring]
    rw [hFZ] at b1
    have V := fun w => visit_types hm hs hg T e0 (y := w) x0 x1
    rw [(V _ (by omega) (by omega)).2 (by rw [hMZ]; omega), (V _ (by omega) (by omega)).2 (by rw [hMZ]; omega)]
    exact typ_congr 1 (by ring)
  have all : ∀ n, A ≤ n → g (n + (2 * m + 1) * a) = g n := by
    intro n n0
    have h1 := Nat.div_add_mod' (n - A) p
    have h2 := Nat.mod_lt (n - A) p0
    have h3 : (T + 2) * c - P ≤ A := by omega
    have h4 := iter hp1 ((n - A) / p) (A + (n - A) % p) (by omega)
    have h5 := iter hp1 ((n - A) / p) (A + (n - A) % p + (2 * m + 1) * a) (by omega)
    rw [show A + (n - A) % p + (n - A) / p * p = n by omega] at h4
    rw [show A + (n - A) % p + (2 * m + 1) * a + (n - A) / p * p = n + (2 * m + 1) * a by omega] at h5
    rw [h4, h5]
    exact win _ (by omega) (by omega)
  -- an alive visitor changes the type of its column
  obtain ⟨x, x0, x1, hx⟩ := hal
  obtain ⟨v, -, b0, b1, -⟩ := run_inv (e := e) hm' hs0 hs1 (T + 1) x x0 x1
  rw [hFZ1] at b1
  have gap := dsum_gap (e := e) hs0 hs1 (T + 1) x0 x1
  obtain ⟨f0, f1⟩ := final_ne v hx
  have l1 := turns hm hs hg (T + 1) e1 x x0 x1 (run m a e s (T + 1) x).an (by omega) (by omega)
  rw [sub_self, val_anchor hm' v] at l1
  have l2 := (visit_types hm hs hg (T + 1) e1 (y := (run m a e s (T + 1) x).an + (2 * m + 1) * m) x0 x1
    (by rw [hMZ]; omega) (by rw [hMZ]; omega)).2 le_rfl
  generalize (run m a e s (T + 1) x).an = y at *
  have y0 : (A : ℤ) ≤ y * a + x := by
    have h5 := (dsum_le_iff (e := e) hs0 hs1 (T + 1) x0 x1).1 (show dsum a e s (T + 1) x ≤ y + 2 * m by omega)
    have hcZ : ((e : ℤ) * a + s) = c := by rw [hc]; push_cast; ring
    rw [hcZ] at h5; push_cast at h5
    have h6 : (2 * (A : ℤ)) + 2 * ((2 * m + 1) * a) + 2 * m * a + c ≤ 2 * ((T + 2) * c) := by exact_mod_cast hAc
    have h7 : 2 * (m : ℤ) * a ≤ c := by
      have : 2 * m * a ≤ 2 * (F + M + 5 * m + 2) * a := Nat.mul_le_mul_right _ (by omega)
      exact_mod_cast this.trans hbig
    have h8 : (0 : ℤ) ≤ (2 * m + 1) * a := by positivity
    linarith [show (y + 2 * (m : ℤ)) * a = y * a + 2 * m * a by ring, show ((T : ℤ) + 1 + 1) * c = (T + 2) * c by ring]
  obtain ⟨n, hn⟩ := Int.eq_ofNat_of_zero_le (show 0 ≤ y * a + x by omega)
  have h3 := iter all m n (by omega)
  have t1 : col g a x y = g n := by unfold col ext; rw [hn, if_neg (by omega)]; rfl
  have t2 : col g a x (y + (2 * m + 1) * m) = g (n + m * ((2 * m + 1) * a)) := by
    unfold col ext
    rw [show (y + (2 * (m : ℤ) + 1) * m) * a + x = ((n + m * ((2 * m + 1) * a) : ℕ) : ℤ) by push_cast; linear_combination hn,
      if_neg (by omega)]; rfl
  rw [t2, h3, ← t1, l1] at l2
  have h4 := typ_two l2.symm
  rw [show y + (2 * (m : ℤ) + 1) * m - (y + final (run m a e s (T + 1) x).st) =
    (2 * m + 1 - final (run m a e s (T + 1) x).st) + (2 * m + 1) * (m - 1) by ring, Int.add_mul_emod_self_left,
    Int.emod_eq_of_lt (by omega) (by omega)] at h4
  omega

end

/-! ### The three cases -/

/-- The surviving classes in turn `T`, in the form that the theorems about `g` use. -/
def Tri (m a e s j : ℤ) (T : ℕ) : Prop :=
  (tabS m a j s → (∀ x, 0 ≤ x → x < a → (run m a e s T x).sg = 1 ∧
      ((run m a e s T x).st = .zero ∨ ∃ i, 1 ≤ i ∧ i ≤ m ∧ (run m a e s T x).st = .S i (m - i))) ∧
    ∃ x, 0 ≤ x ∧ x < a ∧ (run m a e s (T + 1) x).st ≠ .zero) ∧
  (tabO m a j s → (∀ x, 0 ≤ x → x < a → (run m a e s T x).sg = -1 ∧
      ((run m a e s T x).st = .zero ∨ ∃ i, 1 ≤ i ∧ i ≤ m - 1 ∧ (run m a e s T x).st = .O i)) ∧
    ∃ x, 0 ≤ x ∧ x < a ∧ (run m a e s (T + 1) x).st ≠ .zero) ∧
  (¬ tabS m a j s → ¬ tabO m a j s → ∀ x, 0 ≤ x → x < a → (run m a e s T x).st = .zero)

theorem tri_gen {m a e s q j : ℤ} (hm : 2 ≤ m) (hs : 0 ≤ s) (hs' : s < a) (he : e = (2 * m + 1) * q + j) (h0 : 0 ≤ j)
    (h1 : j ≤ 2 * m) {T : ℕ} (hT : 2 * m - 1 ≤ T) : Tri m a e s j T := by
  obtain ⟨A, B, C⟩ := survivors hm hs hs' he h0 h1
  exact ⟨fun h => ⟨(A h T hT).1, (A h (T + 1) (by push_cast; omega)).2⟩,
    fun h => ⟨(B h T hT).1, (B h (T + 1) (by push_cast; omega)).2⟩, fun h h' => C h h' T hT⟩

/-- For `s = 0` all particles have the same class and the same life, and no life is lost. Turn `m` is late enough. -/
theorem tri_zero {m a e q j : ℤ} (hm : 2 ≤ m) (ha : 0 < a) (he : e = (2 * m + 1) * q + j) (h0 : 0 ≤ j)
    (h1 : j ≤ 2 * m) {T : ℕ} (hT : m ≤ T) : Tri m a e 0 j T := by
  have hP : ∀ (t : ℕ) (x : ℤ), 0 ≤ x → x < a → ptyp m e 0 (org a 0 t x) = 2 * m - j := fun t x x0 x1 => by
    rw [ptyp_eq hm he h0 h1, if_neg (by have := (org_mem le_rfl ha t x x0 x1).1; omega)]
  have sgn := fun (t : ℕ) (x : ℤ) (x0 : 0 ≤ x) (x1 : x < a) => (run_inv (e := e) hm le_rfl ha t x x0 x1).2.1
  have hst := fun (t : ℕ) (x : ℤ) (x0 : 0 ≤ x) (x1 : x < a) => lemmaA (e := e) hm le_rfl ha t x x0 x1
  rcases (show j % 2 = 0 ∨ j % 2 = 1 by omega) with hj | hj
  · have hl : lif m (2 * m - j) = m - j / 2 := by unfold lif; rw [if_neg (by omega)]; omega
    have hG : ∀ (t : ℕ) (x : ℤ), 0 ≤ x → x < a → sgG m a e 0 t x = t := by
      intro t
      induction t with
      | zero => intro x _ _; rfl
      | succ t ih =>
        intro x x0 x1
        rw [lemmaA_rec hm le_rfl ha t x0 x1, hP t x x0 x1, ih x x0 x1, if_neg (by omega), hl]; push_cast; omega
    have hsg : ∀ (t : ℕ) (x : ℤ), 0 ≤ x → x < a → (run m a e 0 t x).sg = 1 := fun t x x0 x1 => by
      obtain ⟨p0, p1⟩ := prv_mem le_rfl ha x0 x1
      have h3 := sgG_succ m a e 0 t x
      rw [hG _ x x0 x1, hG _ _ p0 p1] at h3
      rcases sgn t x x0 x1 with h | h
      · exact h
      · rw [if_neg (by omega)] at h3; push_cast at h3; omega
    have hS : ∀ (t : ℕ) (x : ℤ), 0 ≤ x → x < a → m ≤ t →
        (run m a e 0 t x).st = if j = 2 * m then .zero else .S (j / 2 + 1) (m - (j / 2 + 1)) := fun t x x0 x1 ht => by
      have h4 := ((hst t x x0 x1).2.2 (by rw [hP t x x0 x1]; omega)).1
      rw [hP t x x0 x1, hl, hG t x x0 x1] at h4
      rw [h4]; unfold stS; split_ifs <;> first | rfl | (exfalso; omega) | (congr 1 <;> omega)
    refine ⟨fun h => ⟨fun x x0 x1 => ⟨hsg T x x0 x1, ?_⟩, 0, le_rfl, ha, ?_⟩, fun h => ?_, fun h _ x x0 x1 => ?_⟩
    · have hj2 : j ≠ 2 * m := by rintro rfl; simp [tabS] at h
      right; exact ⟨j / 2 + 1, by omega, by omega, by rw [hS T x x0 x1 hT, if_neg hj2]⟩
    · have hj2 : j ≠ 2 * m := by rintro rfl; simp [tabS] at h
      rw [hS (T + 1) 0 le_rfl ha (by push_cast; omega), if_neg hj2]; simp
    · obtain ⟨hj2, h⟩ := h
      rw [if_pos hj] at h
      have := Int.mul_nonneg (show 0 ≤ m + 1 - j / 2 by omega) ha.le
      omega
    · rw [hS T x x0 x1 hT, if_pos]
      by_contra hj2
      refine h ?_
      rw [tabS, if_neg hj2, if_pos hj, mul_zero]
      exact Int.mul_pos (by omega) ha
  · have hl : lif m (2 * m - j) = j / 2 := by unfold lif; rw [if_pos (by omega)]; omega
    have hG : ∀ (t : ℕ) (x : ℤ), 0 ≤ x → x < a → sgG m a e 0 t x = 0 := by
      intro t
      induction t with
      | zero => intro x _ _; rfl
      | succ t ih =>
        intro x x0 x1
        rw [lemmaA_rec hm le_rfl ha t x0 x1, hP t x x0 x1, ih x x0 x1, if_pos (by omega), hl]; omega
    have hsg : ∀ (t : ℕ) (x : ℤ), 0 ≤ x → x < a → (run m a e 0 t x).sg = -1 := fun t x x0 x1 => by
      obtain ⟨p0, p1⟩ := prv_mem le_rfl ha x0 x1
      have h3 := sgG_succ m a e 0 t x
      rw [hG _ x x0 x1, hG _ _ p0 p1] at h3
      rcases sgn t x x0 x1 with h | h
      · rw [if_pos h] at h3; omega
      · exact h
    have hS : ∀ (t : ℕ) (x : ℤ), 0 ≤ x → x < a →
        (run m a e 0 t x).st = if j / 2 = 0 then .zero else .O (j / 2) := fun t x x0 x1 => by
      have h4 := ((hst t x x0 x1).2.1 (by rw [hP t x x0 x1]; omega)).1
      rw [hP t x x0 x1, hl, hG t x x0 x1] at h4
      rw [h4]; unfold stO; split_ifs <;> first | rfl | (exfalso; omega) | (congr 1; omega)
    have hj1 : j ≠ 2 * m := by omega
    refine ⟨fun h => ?_, fun h => ?_, fun _ h x x0 x1 => ?_⟩
    · rw [tabS, if_neg hj1, if_neg (by omega), mul_zero] at h
      have := Int.mul_pos (show 0 < j / 2 + 1 by omega) ha
      omega
    · obtain ⟨-, h⟩ := h
      rw [if_neg (by omega), mul_zero] at h
      have hj2 : j / 2 ≠ 0 := by intro h2; rw [h2, zero_mul] at h; omega
      refine ⟨fun x x0 x1 => ⟨hsg T x x0 x1, Or.inr ⟨j / 2, by omega, by omega, by rw [hS T x x0 x1, if_neg hj2]⟩⟩,
        0, le_rfl, ha, ?_⟩
      rw [hS (T + 1) 0 le_rfl ha, if_neg hj2]; simp
    · rw [hS T x x0 x1, if_pos]
      by_contra hj2
      refine h ⟨hj1, ?_⟩
      rw [if_neg (by omega), mul_zero]
      exact Int.mul_pos (by omega) ha

/-! ### The theorem -/

/-- The table of Theorem 1, for the least eventual period `p`, with a bound `B` for the preperiod. -/
def Table (m a c : ℕ) (g : ℕ → ℕ) (B : ℕ) : Prop :=
  ∃ p, IsLeast {q | EvPer g q} p ∧ (∀ n, B ≤ n → g (n + p) = g n) ∧
    (p = c + a ↔ tabS m a ((c / a % (2 * m + 1) : ℕ) : ℤ) ((c % a : ℕ) : ℤ)) ∧
    (p = c + 2 * m * a ↔ tabO m a ((c / a % (2 * m + 1) : ℕ) : ℤ) ((c % a : ℕ) : ℤ)) ∧
    (p ≠ c + a → p ≠ c + 2 * m * a → p ∣ (2 * m + 1) * a)

theorem table_of_tri {m a c : ℕ} {g : ℕ → ℕ} (hm : 2 ≤ m) (ha : 1 ≤ a) (hg : IsGrundy {a, 2 * m * a, c} g) {T : ℕ}
    (hT : 1 ≤ T) (he : 2 * ((2 * m + 2) * T + (2 * m + 1) * m + 5 * m + 2) ≤ c / a)
    (H : Tri m a ((c / a : ℕ) : ℤ) ((c % a : ℕ) : ℤ) ((c / a % (2 * m + 1) : ℕ) : ℤ) T) : Table m a c g ((T + 2) * c) := by
  have hs : c % a < a := Nat.mod_lt _ (by omega)
  have hc : c = c / a * a + c % a := (Nat.div_add_mod' c a).symm
  unfold Table
  generalize ((c / a % (2 * m + 1) : ℕ) : ℤ) = j at *
  generalize c / a = e at *
  generalize c % a = s at *
  subst hc
  obtain ⟨H1, H2, H3⟩ := H
  have e1 : (2 * m + 2) * (T + 1) + (m + 3) * (2 * m + 1) ≤ e := by
    have h1 : 2 * m + 2 ≤ (2 * m + 2) * T := Nat.le_mul_of_pos_right _ hT
    have h2 : 2 * m + 1 ≤ (2 * m + 1) * m := Nat.le_mul_of_pos_right _ (by omega)
    rw [show (2 * m + 2) * (T + 1) + (m + 3) * (2 * m + 1) = (2 * m + 2) * T + (2 * m + 1) * m + 8 * m + 5 by ring]
    omega
  have hKe : (2 * m + 1) * a < e * a + s := by
    have h2 : 2 * m + 1 ≤ (2 * m + 1) * m := Nat.le_mul_of_pos_right _ (by omega)
    have := Nat.mul_le_mul_right a (show 2 * m + 2 ≤ e by omega)
    linarith [show (2 * m + 2) * a = (2 * m + 1) * a + a by ring]
  have hma : a < 2 * m * a := by
    have := Nat.mul_le_mul_right a (show 2 ≤ 2 * m by omega); omega
  have hB : e * a + s + 2 * m * a ≤ (T + 2) * (e * a + s) := by
    have := Nat.mul_le_mul_right (e * a + s) (show 2 ≤ T + 2 by omega)
    linarith [show (2 * m + 1) * a = 2 * m * a + a by ring]
  -- a relation gives the period from `(T+2)c` on
  have up : ∀ P, P ≤ (T + 2) * (e * a + s) → (∀ n, (T + 2) * (e * a + s) ≤ n → g n = g (n - P)) →
      ∀ n, (T + 2) * (e * a + s) ≤ n → g (n + P) = g n := fun P _ h n hn => by rw [h (n + P) (by omega), Nat.add_sub_cancel]
  by_cases hS : tabS m a j s
  · obtain ⟨A, al⟩ := H1 hS
    have R := relation hm hs hg (T := T) (δ := 1) (ε := 1) e1 (by omega) (fun x x0 x1 => (A x x0 x1).1)
      (fun x x0 x1 => by
        rcases (A x x0 x1).2 with h | ⟨i, i1, i2, h⟩ <;> rw [h]
        · exact ⟨rfl, fun w => rfl⟩
        · exact ⟨by simp only [next, if_true]; congr 1; omega, fun w => rfl⟩)
    rw [one_mul] at R
    have L := least_per hm hs hg hT he (by omega) (by omega) R al
    exact ⟨_, L, up _ (by omega) R, ⟨fun _ => hS, fun _ => rfl⟩, ⟨fun h => by omega, fun h => by
      obtain ⟨B1, -⟩ := H2 h
      have h1 := (A 0 le_rfl (by omega)).1
      rw [(B1 0 le_rfl (by omega)).1] at h1; omega⟩, fun h => absurd rfl h⟩
  by_cases hO : tabO m a j s
  · obtain ⟨A, al⟩ := H2 hO
    have R := relation hm hs hg (T := T) (δ := 2 * m) (ε := -1) e1 le_rfl (fun x x0 x1 => (A x x0 x1).1)
      (fun x x0 x1 => by
        rcases (A x x0 x1).2 with h | ⟨i, i1, i2, h⟩ <;> rw [h]
        · exact ⟨rfl, fun w => by push_cast; rfl⟩
        · exact ⟨rfl, fun w => by push_cast; rfl⟩)
    have L := least_per hm hs hg hT he (by omega) le_rfl R al
    exact ⟨_, L, up _ (by omega) R, ⟨fun h => by omega, fun h => absurd h hS⟩, ⟨fun _ => hO, fun _ => rfl⟩,
      fun _ h => absurd rfl h⟩
  · have R := up _ (by omega) (relation_N hm hs hg (T := T) e1 (H3 hS hO))
    have hEv : EvPer g ((2 * m + 1) * a) := ⟨Nat.mul_pos (by omega) (by omega), _, R⟩
    obtain ⟨p, hp⟩ := exists_least hEv
    have hd := least_dvd hp hEv
    have hle := Nat.le_of_dvd hEv.1 hd
    exact ⟨p, hp, hp.1.from hEv.1 R, ⟨fun h => by omega, fun h => absurd h hS⟩, ⟨fun h => by omega, fun h => absurd h hO⟩,
      fun _ _ => hd⟩

theorem ej (m c a : ℕ) : ((c / a : ℕ) : ℤ) = (2 * m + 1) * ((c / a / (2 * m + 1) : ℕ) : ℤ) + ((c / a % (2 * m + 1) : ℕ) : ℤ) := by
  exact_mod_cast (Nat.div_add_mod (c / a) (2 * m + 1)).symm

/-- **The table of Theorem 1 with a bound for `c/a` that does not depend on `a`**. The least period is
determined, and the preperiod is at most `(2m+1)c = (k+1)c`. The condition is weaker than (1) of AMR-2026-041. -/
theorem theoremF {m a c : ℕ} {g : ℕ → ℕ} (hm : 2 ≤ m) (ha : 1 ≤ a) (hg : IsGrundy {a, 2 * m * a, c} g)
    (hc : 4 * m * (3 * m + 4) * a ≤ c) : Table m a c g ((2 * m + 1) * c) := by
  have he : 4 * m * (3 * m + 4) ≤ c / a := (Nat.le_div_iff_mul_le (by omega)).2 hc
  have hj := Nat.mod_lt (c / a) (show 0 < 2 * m + 1 by omega)
  have H := table_of_tri hm ha hg (T := 2 * m - 1) (by omega) (by
      obtain ⟨n, rfl⟩ : ∃ n, m = n + 1 := ⟨m - 1, by omega⟩
      rw [show 2 * (n + 1) - 1 = 2 * n + 1 by omega]
      linarith [show 2 * ((2 * (n + 1) + 2) * (2 * n + 1) + (2 * (n + 1) + 1) * (n + 1) + 5 * (n + 1) + 2) =
        4 * (n + 1) * (3 * (n + 1) + 4) by ring])
    (tri_gen (by exact_mod_cast hm) (by positivity) (by exact_mod_cast Nat.mod_lt c (by omega)) (ej m c a) (by positivity)
      (by omega) (by omega))
  rwa [show 2 * m - 1 + 2 = 2 * m + 1 by omega] at H

/-- **Theorem 1** of the paper, with its condition (1) and its bound for the preperiod. -/
theorem theorem1 {m a c N T : ℕ} {g : ℕ → ℕ} (hm : 2 ≤ m) (ha : 1 ≤ a) (hg : IsGrundy {a, 2 * m * a, c} g)
    (hN : N = a / Nat.gcd a (c % a)) (hT : T = N * (N + m))
    (hc : 2 * ((T + 1) * (2 * m + 2) + (m + 8) * (2 * m + 1)) * a ≤ c) : Table m a c g ((T + 3) * c) := by
  have he : 2 * ((T + 1) * (2 * m + 2) + (m + 8) * (2 * m + 1)) ≤ c / a := (Nat.le_div_iff_mul_le (by omega)).2 hc
  have hj := Nat.mod_lt (c / a) (show 0 < 2 * m + 1 by omega)
  have mono : ∀ {B B' : ℕ}, B ≤ B' → Table m a c g B → Table m a c g B' := by
    rintro B B' h ⟨p, h1, h2, h3⟩
    exact ⟨p, h1, fun n hn => h2 n (h.trans hn), h3⟩
  by_cases hs : c % a = 0
  · have hN1 : N = 1 := by rw [hN, hs, Nat.gcd_zero_right, Nat.div_self (by omega)]
    have hT1 : T = m + 1 := by rw [hT, hN1]; ring
    refine mono (Nat.mul_le_mul_right c (show m + 2 ≤ T + 3 by omega)) (table_of_tri hm ha hg (T := m) (by omega) ?_ ?_)
    · rw [hT1] at he; nlinarith
    · rw [hs]
      exact_mod_cast tri_zero (a := a) (by exact_mod_cast hm) (by exact_mod_cast ha) (ej m c a) (by positivity) (by omega) le_rfl
  · have hN2 : 2 ≤ N := by
      have h1 : Nat.gcd a (c % a) ≤ c % a := Nat.gcd_le_right _ (by omega)
      have h2 := Nat.mod_lt c (show 0 < a by omega)
      obtain ⟨k, hk⟩ := Nat.gcd_dvd_left a (c % a)
      have h0 : 0 < Nat.gcd a (c % a) := Nat.gcd_pos_of_pos_left _ (by omega)
      have h3 : N = k := by rw [hN]; exact Nat.div_eq_of_eq_mul_right h0 hk
      rw [h3]
      by_contra hk2
      have := Nat.mul_le_mul_left (Nat.gcd a (c % a)) (show k ≤ 1 by omega)
      omega
    have hT2 : 2 * m + 4 ≤ T := by
      rw [hT]; have := Nat.mul_le_mul hN2 (show 2 + m ≤ N + m by omega); omega
    refine mono (Nat.mul_le_mul_right c (show 2 * m + 1 ≤ T + 3 by omega)) (theoremF hm ha hg ?_)
    refine le_trans (Nat.mul_le_mul_right a ?_) hc
    have := Nat.mul_le_mul_right (2 * m + 2) (show 2 * m + 5 ≤ T + 1 by omega)
    nlinarith

/-! ### The table in the form of the paper -/

theorem tabS_even {m a i s : ℤ} (h : 2 * i < 2 * m) : tabS m a (2 * i) s ↔ (m + 1) * s < (m - i) * a := by
  unfold tabS; rw [if_neg (by omega), if_pos (by omega), show 2 * i / 2 = i by omega]

theorem tabO_even {m a i s : ℤ} (h : 2 * i < 2 * m) : tabO m a (2 * i) s ↔ (m + 1 - i) * a < (m + 1) * s := by
  unfold tabO; rw [if_pos (by omega), show 2 * i / 2 = i by omega]; exact ⟨fun h => h.2, fun h' => ⟨by omega, h'⟩⟩

theorem tabS_last {m a s : ℤ} : tabS m a (2 * m) s ↔ 0 < s := by unfold tabS; rw [if_pos rfl]

theorem tabO_last {m a s : ℤ} : ¬ tabO m a (2 * m) s := fun h => h.1 rfl

theorem tabS_odd {m a i s : ℤ} : tabS m a (2 * i + 1) s ↔ (i + 1) * a < m * s := by
  unfold tabS; rw [if_neg (by omega), if_neg (by omega), show (2 * i + 1) / 2 = i by omega]

theorem tabO_odd {m a i s : ℤ} : tabO m a (2 * i + 1) s ↔ m * s < i * a := by
  unfold tabO; rw [if_neg (by omega), show (2 * i + 1) / 2 = i by omega]; exact ⟨fun h => h.2, fun h' => ⟨by omega, h'⟩⟩

end Subtr035

#print axioms Subtr035.theoremF
#print axioms Subtr035.theorem1
