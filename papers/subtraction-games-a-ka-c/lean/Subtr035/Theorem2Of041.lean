import Subtr035.Theorem1

/-!
# Theorem 2 (first part) of AMR-2026-041, with the symbols of that text

`papers/subtraction-games-a-ka-c-preperiod/paper.md` in `discrete-notes`. A particle is a number `w`, `0 ≤ w < a`;
`w' = nx a s w = (w + s) mod a`. `dd`, `clO`, `life`, `B`, `loss` are `d`, "class O", `l_w`, `B_w(t)`, `f_w(t)`
of Section 1 there. Here `j = ⌊c/a⌋ mod K` and `s = c mod a`.
-/

namespace Subtr035

/-- `w' = (w + s) mod a`. -/
def nx (a s w : ℤ) : ℤ := (w + s) % a

/-- The number `d`. -/
def dd (m a j s w : ℤ) : ℤ :=
  if (if nx a s w < s then j + 1 else j) = 2 * m + 1 then 0 else if nx a s w < s then j + 1 else j

/-- `w` has class O (otherwise class S). -/
def clO (m a j s w : ℤ) : Prop := dd m a j s w % 2 = 1

instance (m a j s w : ℤ) : Decidable (clO m a j s w) := by unfold clO; infer_instance

/-- The life `l_w`. -/
def life (m a j s w : ℤ) : ℤ := if clO m a j s w then dd m a j s w / 2 else m - dd m a j s w / 2

/-- The recursion (2) of AMR-2026-041. -/
def B (m a j s : ℤ) : ℕ → ℤ → ℤ
  | 0, _ => 0
  | t + 1, w => if clO m a j s w then max 0 (B m a j s t (nx a s w) - life m a j s w)
      else min ((t : ℤ) + 1) (B m a j s t (nx a s w) + life m a j s w + 1)

/-- The loss `f_w(t)`. -/
def loss (m a j s : ℤ) (t : ℕ) (w : ℤ) : ℤ :=
  if clO m a j s w then min (life m a j s w) (B m a j s t (nx a s w))
  else min (life m a j s w) (t - B m a j s t (nx a s w))

/-- `w` is hit in turn `t`. -/
def Hit (m a j s : ℤ) (t : ℕ) (w : ℤ) : Prop := 1 ≤ t ∧ loss m a j s (t - 1) w < loss m a j s t w

/-- Class S survives. -/
def SurvS (m a j s : ℤ) : Prop :=
  ∃ w, 0 ≤ w ∧ w < a ∧ ¬ clO m a j s w ∧ ∀ t, loss m a j s t w < life m a j s w

/-- Class O survives. -/
def SurvO (m a j s : ℤ) : Prop :=
  ∃ w, 0 ≤ w ∧ w < a ∧ clO m a j s w ∧ ∀ t, loss m a j s t w < life m a j s w

/-- The column of `w` in turn `t`. -/
def vcol (a s : ℤ) : ℕ → ℤ → ℤ
  | 0, w => nx a s w
  | t + 1, w => nx a s (vcol a s t w)

section
variable {m a e s q j : ℤ}

theorem nx_mem (hs : 0 ≤ s) (hs' : s < a) (w : ℤ) : 0 ≤ nx a s w ∧ nx a s w < a :=
  ⟨Int.emod_nonneg _ (by omega), Int.emod_lt_of_pos _ (by omega)⟩

theorem nx_eq (hs : 0 ≤ s) (hs' : s < a) {w : ℤ} (h0 : 0 ≤ w) (h1 : w < a) :
    nx a s w = if w + s < a then w + s else w + s - a := by
  unfold nx
  split_ifs with h
  · exact Int.emod_eq_of_lt (by omega) h
  · rw [← Int.sub_emod_right]; exact Int.emod_eq_of_lt (by omega) (by omega)

theorem prv_nx (hs : 0 ≤ s) (hs' : s < a) {w : ℤ} (h0 : 0 ≤ w) (h1 : w < a) : prv a s (nx a s w) = w := by
  rw [nx_eq hs hs' h0 h1]; unfold prv; split_ifs <;> omega

theorem col_mem (hs : 0 ≤ s) (hs' : s < a) (t : ℕ) (w : ℤ) : 0 ≤ vcol a s t w ∧ vcol a s t w < a := by
  cases t with
  | zero => exact nx_mem hs hs' _
  | succ t => exact nx_mem hs hs' _

theorem col_nx (a s : ℤ) (t : ℕ) (w : ℤ) : vcol a s t (nx a s w) = vcol a s (t + 1) w := by
  induction t with
  | zero => rfl
  | succ t ih => rw [vcol, ih]; rfl

theorem prv_col (hs : 0 ≤ s) (hs' : s < a) (t : ℕ) (w : ℤ) : prv a s (vcol a s (t + 1) w) = vcol a s t w := by
  obtain ⟨h0, h1⟩ := col_mem hs hs' t w
  exact prv_nx hs hs' h0 h1

theorem org_col (hs : 0 ≤ s) (hs' : s < a) (t : ℕ) (w : ℤ) : org a s t (vcol a s t w) = nx a s w := by
  induction t with
  | zero => rfl
  | succ t ih => rw [org, prv_col hs hs', ih]

/-- Every column is visited in every turn. -/
theorem col_surj (hs : 0 ≤ s) (hs' : s < a) (t : ℕ) : ∀ x, 0 ≤ x → x < a → ∃ w, 0 ≤ w ∧ w < a ∧ vcol a s t w = x := by
  have key : ∀ x, 0 ≤ x → x < a → nx a s (prv a s x) = x := by
    intro x h0 h1
    obtain ⟨p0, p1⟩ := prv_mem hs hs' h0 h1
    rw [nx_eq hs hs' p0 p1]; unfold prv; split_ifs <;> omega
  induction t with
  | zero =>
    intro x h0 h1
    obtain ⟨p0, p1⟩ := prv_mem hs hs' h0 h1
    exact ⟨_, p0, p1, key x h0 h1⟩
  | succ t ih =>
    intro x h0 h1
    obtain ⟨p0, p1⟩ := prv_mem hs hs' h0 h1
    obtain ⟨w, w0, w1, h⟩ := ih _ p0 p1
    exact ⟨w, w0, w1, by rw [vcol, h, key x h0 h1]⟩

theorem ptyp_nx (hm : 2 ≤ m) (he : e = (2 * m + 1) * q + j) (h0 : 0 ≤ j) (h1 : j ≤ 2 * m) (w : ℤ) :
    ptyp m e s (nx a s w) = 2 * m - dd m a j s w := by
  rw [ptyp_eq hm he h0 h1]; unfold dd; split_ifs <;> omega

theorem dd_bd (h0 : 0 ≤ j) (h1 : j ≤ 2 * m) (w : ℤ) : 0 ≤ dd m a j s w ∧ dd m a j s w ≤ 2 * m := by
  unfold dd; split_ifs <;> omega

theorem lif_nx (hm : 2 ≤ m) (he : e = (2 * m + 1) * q + j) (h0 : 0 ≤ j) (h1 : j ≤ 2 * m) (w : ℤ) :
    lif m (ptyp m e s (nx a s w)) = life m a j s w := by
  rw [ptyp_nx hm he h0 h1]; unfold lif life clO; split_ifs <;> omega

theorem life_bd (_ : 2 ≤ m) (h0 : 0 ≤ j) (h1 : j ≤ 2 * m) (w : ℤ) : 0 ≤ life m a j s w ∧ life m a j s w ≤ m := by
  obtain ⟨b0, b1⟩ := dd_bd (a := a) (s := s) h0 h1 w
  unfold life clO; split_ifs <;> omega

variable (hm : 2 ≤ m) (hs : 0 ≤ s) (hs' : s < a) (he : e = (2 * m + 1) * q + j) (h0 : 0 ≤ j) (h1 : j ≤ 2 * m)
include hm hs hs' he h0 h1

/-- A restatement of Lemma 4: `B_{w'}(t)` is the number of signs `+1` that `w` has found up to turn `t`. In the paper the lemma
says that `B_w(t)` is the number of letters S among the first `t` signs that `w` leaves, and that `f_w(t)` is the loss of `w`.
The first is equivalent, since `w` finds in turn `t + 1` what `w'` has left in turn `t`. For the second see `state_w`, `alive_iff`
and `loss_succ`. -/
theorem lemma4 (t : ℕ) : ∀ w, sgG m a e s t (vcol a s t w) = B m a j s t (nx a s w) := by
  induction t with
  | zero => intro w; rfl
  | succ t ih =>
    intro w
    obtain ⟨x0, x1⟩ := col_mem hs hs' (t + 1) w
    rw [lemmaA_rec (e := e) hm hs hs' t x0 x1, ← col_nx, org_col hs hs', ih, lif_nx hm he h0 h1, B]
    have := ptyp_nx (a := a) (s := s) hm he h0 h1 (nx a s w)
    by_cases c : clO m a j s (nx a s w)
    · rw [if_pos c, if_pos (by unfold clO at c; omega)]
    · rw [if_neg c, if_neg (by unfold clO at c; omega)]

/-- The state of `w` after its visit in turn `t`. -/
theorem state_w (t : ℕ) (w : ℤ) : (run m a e s t (vcol a s t w)).st =
    if clO m a j s w then stO (life m a j s w) (B m a j s t (nx a s w))
    else stS m (life m a j s w) (t - B m a j s t (nx a s w)) t := by
  obtain ⟨x0, x1⟩ := col_mem hs hs' t w
  obtain ⟨-, iO, iS⟩ := lemmaA (e := e) hm hs hs' t _ x0 x1
  have hP := ptyp_nx (a := a) (s := s) hm he h0 h1 w
  rw [org_col hs hs', lif_nx hm he h0 h1, lemma4 hm hs hs' he h0 h1] at iO iS
  split_ifs with h <;> unfold clO at h
  · exact (iO (by omega)).1
  · exact (iS (by omega)).1

theorem alive_iff (t : ℕ) (w : ℤ) :
    (run m a e s t (vcol a s t w)).st ≠ .zero ↔ loss m a j s t w < life m a j s w := by
  rw [state_w hm hs hs' he h0 h1]; unfold loss stO stS
  split_ifs <;> simp <;> omega

/-- One turn: the loss grows by at most 1, and only by the sign of the other class. -/
theorem loss_succ (t : ℕ) (w : ℤ) :
    loss m a j s t w ≤ loss m a j s (t + 1) w ∧
    (loss m a j s t w < loss m a j s (t + 1) w → loss m a j s t w < life m a j s w ∧
      (clO m a j s w ↔ (run m a e s t (vcol a s (t + 1) w)).sg = 1)) := by
  have h := sgG_succ m a e s t (vcol a s (t + 1) w)
  rw [prv_col hs hs', lemma4 hm hs hs' he h0 h1, lemma4 hm hs hs' he h0 h1] at h
  unfold loss
  push_cast
  by_cases c : clO m a j s w <;> by_cases d : (run m a e s t (vcol a s (t + 1) w)).sg = 1 <;>
    simp only [c, d, if_true, if_false, iff_self, false_iff, true_iff, not_true_eq_false] at h ⊢ <;>
    refine ⟨by omega, fun h2 => ?_⟩ <;> first | exact ⟨by omega, trivial⟩ | (exfalso; omega)

theorem loss_mono {t u : ℕ} (h : t ≤ u) (w : ℤ) : loss m a j s t w ≤ loss m a j s u w := by
  induction u, h using Nat.le_induction with
  | base => exact le_rfl
  | succ u _ ih => exact ih.trans (loss_succ hm hs hs' he h0 h1 u w).1

/-- **Theorem 2, the bound for `D`**: no particle is hit after turn `k - 1`. -/
theorem hit_le {t : ℕ} {w : ℤ} (h : Hit m a j s t w) : (t : ℤ) ≤ 2 * m - 1 := by
  by_contra hc
  obtain ⟨t1, h⟩ := h
  obtain ⟨u, rfl⟩ : ∃ u, t = u + 1 := ⟨t - 1, by omega⟩
  rw [Nat.add_sub_cancel] at h
  push_cast at hc
  obtain ⟨al, sg⟩ := (loss_succ hm hs hs' he h0 h1 u w).2 h
  obtain ⟨x0, x1⟩ := col_mem hs hs' u w
  obtain ⟨y0, y1⟩ := col_mem hs hs' (u + 1) w
  have al' := (alive_iff hm hs hs' he h0 h1 u w).2 al
  have hst := state_w hm hs hs' he h0 h1 u w
  obtain ⟨rS, rO, rN⟩ := survivors hm hs hs' he h0 h1
  by_cases tS : tabS m a j s
  · obtain ⟨r, -⟩ := rS tS u (by omega)
    have cO := sg.2 (r _ y0 y1).1
    rcases (r _ x0 x1).2 with h | ⟨i, -, -, h⟩
    · exact al' h
    · rw [h, if_pos cO] at hst; unfold stO at hst; split_ifs at hst
  by_cases tO : tabO m a j s
  · obtain ⟨r, -⟩ := rO tO u (by omega)
    have cO : ¬ clO m a j s w := fun h => by have := sg.1 h; have := (r _ y0 y1).1; omega
    rcases (r _ x0 x1).2 with h | ⟨i, -, -, h⟩
    · exact al' h
    · rw [h, if_neg cO] at hst; unfold stS at hst; split_ifs at hst
  · exact al' (rN tS tO u (by omega) _ x0 x1)

/-- A particle that is alive after turn `k - 1` is alive for ever. -/
theorem forever {w : ℤ} {T : ℕ} (hT : (T : ℤ) = 2 * m - 1) (h : loss m a j s T w < life m a j s w) (t : ℕ) :
    loss m a j s t w < life m a j s w := by
  rcases le_total t T with ht | ht
  · exact (loss_mono hm hs hs' he h0 h1 ht w).trans_lt h
  · induction t, ht using Nat.le_induction with
    | base => exact h
    | succ u hu ih =>
      have h2 : ¬ Hit m a j s (u + 1) w := fun h => by
        have := hit_le hm hs hs' he h0 h1 h; push_cast at this; omega
      unfold Hit at h2; rw [Nat.add_sub_cancel] at h2
      have : ¬ loss m a j s u w < loss m a j s (u + 1) w := fun h => h2 ⟨by omega, h⟩
      omega

/-- The class that survives is the one of the table of Theorem 1 of AMR-2026-035. -/
theorem surv_iff : (SurvS m a j s ↔ tabS m a j s) ∧ (SurvO m a j s ↔ tabO m a j s) := by
  obtain ⟨T, hT⟩ : ∃ T : ℕ, (T : ℤ) = 2 * m - 1 := ⟨(2 * m - 1).toNat, by omega⟩
  obtain ⟨rS, rO, rN⟩ := survivors hm hs hs' he h0 h1
  -- a survivor of a class excludes the other cases
  have one : ∀ w, 0 ≤ w → w < a → (∀ t, loss m a j s t w < life m a j s w) →
      (clO m a j s w → tabO m a j s) ∧ (¬ clO m a j s w → tabS m a j s) := by
    intro w _ _ hw
    obtain ⟨x0, x1⟩ := col_mem hs hs' T w
    have al := (alive_iff hm hs hs' he h0 h1 T w).2 (hw T)
    have hst := state_w hm hs hs' he h0 h1 T w
    by_cases tS : tabS m a j s
    · refine ⟨fun cO => ?_, fun _ => tS⟩
      rcases ((rS tS T (by omega)).1 _ x0 x1).2 with h | ⟨i, -, -, h⟩
      · exact absurd h al
      · rw [h, if_pos cO] at hst; unfold stO at hst; split_ifs at hst
    by_cases tO : tabO m a j s
    · refine ⟨fun _ => tO, fun cO => ?_⟩
      rcases ((rO tO T (by omega)).1 _ x0 x1).2 with h | ⟨i, -, -, h⟩
      · exact absurd h al
      · rw [h, if_neg cO] at hst; unfold stS at hst; split_ifs at hst
    · exact absurd (rN tS tO T (by omega) _ x0 x1) al
  constructor
  · refine ⟨fun ⟨w, w0, w1, c, h⟩ => (one w w0 w1 h).2 c, fun tS => ?_⟩
    obtain ⟨r, x, x0, x1, hx⟩ := rS tS T (by omega)
    obtain ⟨w, w0, w1, rfl⟩ := col_surj hs hs' T x x0 x1
    refine ⟨w, w0, w1, fun cO => ?_, forever hm hs hs' he h0 h1 hT ((alive_iff hm hs hs' he h0 h1 T w).1 hx)⟩
    have hst := state_w hm hs hs' he h0 h1 T w
    rcases (r _ x0 x1).2 with h | ⟨i, -, -, h⟩
    · exact hx h
    · rw [h, if_pos cO] at hst; unfold stO at hst; split_ifs at hst
  · refine ⟨fun ⟨w, w0, w1, c, h⟩ => (one w w0 w1 h).1 c, fun tO => ?_⟩
    obtain ⟨r, x, x0, x1, hx⟩ := rO tO T (by omega)
    obtain ⟨w, w0, w1, rfl⟩ := col_surj hs hs' T x x0 x1
    refine ⟨w, w0, w1, ?_, forever hm hs hs' he h0 h1 hT ((alive_iff hm hs hs' he h0 h1 T w).1 hx)⟩
    by_contra cO
    have hst := state_w hm hs hs' he h0 h1 T w
    rcases (r _ x0 x1).2 with h | ⟨i, -, -, h⟩
    · exact hx h
    · rw [h, if_neg cO] at hst; unfold stS at hst; split_ifs at hst

end

/-- **Theorem 2 of AMR-2026-041, first part**, with its condition (1), `k = 2m`, `K = 2m + 1`: no particle is hit after
turn `k - 1`, all lives are at most `m`, and the preperiod is at most `(k+2)c`. The number `E` of the paper is not defined
here; `E ≤ k - 1` follows from the first two statements. The least period is `c + a` if class S
survives, `c + ka` if class O survives, and a divisor of `Ka` if none does; the classes do not both survive. -/
theorem theorem2_first {m a c : ℕ} {g : ℕ → ℕ} (hm : 2 ≤ m) (ha : 1 ≤ a) (hg : IsGrundy {a, 2 * m * a, c} g)
    (hc : 2 * (2 * m * (2 * m + 2) + (m + 8) * (2 * m + 1)) * a ≤ c) {j s : ℤ}
    (hj : j = ((c / a % (2 * m + 1) : ℕ) : ℤ)) (hs : s = ((c % a : ℕ) : ℤ)) :
    (∀ (t : ℕ) (w : ℤ), Hit m a j s t w → (t : ℤ) ≤ 2 * m - 1) ∧ (∀ w, life m a j s w ≤ m) ∧
    ¬ (SurvS m a j s ∧ SurvO m a j s) ∧
    ∃ p, IsLeast {q | EvPer g q} p ∧ (∀ n, (2 * m + 2) * c ≤ n → g (n + p) = g n) ∧
      (p = c + a ↔ SurvS m a j s) ∧ (p = c + 2 * m * a ↔ SurvO m a j s) ∧
      (¬ SurvS m a j s → ¬ SurvO m a j s → p ∣ (2 * m + 1) * a) := by
  have hm' : (2 : ℤ) ≤ m := by exact_mod_cast hm
  have s0 : 0 ≤ s := by rw [hs]; positivity
  have s1 : s < a := by rw [hs]; exact_mod_cast Nat.mod_lt c (by omega)
  have j0 : 0 ≤ j := by rw [hj]; positivity
  have j1 : j ≤ 2 * m := by have := Nat.mod_lt (c / a) (show 0 < 2 * m + 1 by omega); rw [hj]; omega
  have he : ((c / a : ℕ) : ℤ) = (2 * m + 1) * ((c / a / (2 * m + 1) : ℕ) : ℤ) + j := by
    rw [hj]; exact_mod_cast (Nat.div_add_mod (c / a) (2 * m + 1)).symm
  obtain ⟨iS, iO⟩ := surv_iff hm' s0 s1 he j0 j1
  obtain ⟨p, p1, p2, p3, p4, p5⟩ := theoremF hm ha hg (le_trans (Nat.mul_le_mul_right a (by nlinarith)) hc)
  rw [← hj, ← hs] at p3 p4
  refine ⟨fun t w h => hit_le hm' s0 s1 he j0 j1 h, fun w => (life_bd hm' j0 j1 w).2, fun ⟨h1, h2⟩ => ?_, p, p1,
    fun n hn => p2 n (le_trans (Nat.mul_le_mul_right c (by omega)) hn), p3.trans iS.symm, p4.trans iO.symm,
    fun h1 h2 => p5 (fun h => h1 (iS.2 (p3.1 h))) (fun h => h2 (iO.2 (p4.1 h)))⟩
  have e1 := p3.2 (iS.1 h1)
  have e2 := p4.2 (iO.1 h2)
  have : 2 * a ≤ 2 * m * a := Nat.mul_le_mul_right a (by omega)
  omega

end Subtr035

#print axioms Subtr035.lemma4
#print axioms Subtr035.hit_le
#print axioms Subtr035.surv_iff
#print axioms Subtr035.theorem2_first
