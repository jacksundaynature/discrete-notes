import B037.Defs
import Mathlib.Tactic.CasesM
import Mathlib.Tactic.SplitIfs
import Mathlib.Tactic.Ring

/-!
# The shrinking argument of Proposition 6 (AMR-2026-037, Section 5), with `m = M + 1` general

The definitions of a step are those of the kernel check (`Defs.lean`, taken from `programs/check_all_m.py`). `prop6`
derives Proposition 6 for every `m ≥ L` from the two finite checks of Proposition 5, for arbitrary tables: (a) `f ≥ 0` for
all steps with `L ≤ m ≤ 10`, and (b) `f(e) - f(e') ≥ 0` for every step `e` for `m = 11` and every cut. The finite checks
themselves are not done here.

Difference from the paper: to bring a step for `m ≥ 12` to `m = 11` with the same types, classes and set of lowered clocks,
the paper shortens the other gaps and then lets the chosen gap grow or shrink. Here only shrinking is used: while `m > 11`,
shrink at another gap of at least 3 if there is one, and otherwise at the chosen gap, which then has at least 4 cells
(`gap_other`, `realize`).
-/

namespace Bars037B

/-- A row of a step: previous, present and next type, present and next clock, and the payment. -/
structure Row where
  p : ℕ
  c : ℕ
  n : ℕ
  x : Option ℕ
  y : Option ℕ
  pay : ℤ

/-- Types after which a new bar or an empty run may begin: `>`, `^`, `|`, `v`. -/
def afterBar (p : ℕ) : Prop := p = 3 ∨ p = 4 ∨ p = 5 ∨ p = 6

/-- The states of one row (`row_states` of `check_all_m.py`). -/
def rowState (M p c : ℕ) (x : Option ℕ) : Prop :=
  (c = 0 ∧ p = 0 ∧ ∃ v, x = some v ∧ v + 2 ≤ M) ∨
  (c = 0 ∧ afterBar p ∧ x = some (M - 1)) ∨
  (c = 1 ∧ (p = 0 ∨ afterBar p) ∧ x = some M) ∨
  (c = 2 ∧ p = 1 ∧ x = some (M - 1)) ∨
  (c = 2 ∧ p = 2 ∧ ∃ v, x = some v ∧ 1 ≤ v ∧ v + 2 ≤ M) ∨
  (c = 3 ∧ p = 2 ∧ x = some 0) ∨
  ((c = 4 ∨ c = 5 ∨ c = 6) ∧ (p = 0 ∨ afterBar p) ∧ x = none)

/-- A row of a step for bars of `M + 1` cells. -/
def Row.ok (M : ℕ) (w : Row) : Prop := rowState M w.p w.c w.x ∧ (w.n, w.y, w.pay) ∈ rowNext M w.c w.x

/-- Lowering the clocks that are at least `b` by one. -/
def low (b : ℕ) (x : Option ℕ) : Option ℕ := x.map fun v => if b ≤ v then v - 1 else v

/-- `1` if the clock is lowered, else `0`. -/
def lam (b : ℕ) : Option ℕ → ℤ
  | some v => if b ≤ v then 1 else 0
  | none => 0

/-- The change of the payment of a row when the clocks are lowered and `M` becomes `M - 1`. -/
def dpay (c n : ℕ) (l : ℤ) : ℤ :=
  if c = 0 then (if n = 1 then 2 * l - 2 else if n = 4 ∨ n = 6 then 2 * l - 1 else if n = 5 then 2 * l else 0)
  else if c = 1 ∨ c = 2 then 0 else (if n = 4 ∨ n = 6 then 1 else if n = 5 then 2 else 0)

/-- The row after shrinking at `b`. -/
def Row.sh (b : ℕ) (w : Row) : Row :=
  ⟨w.p, w.c, w.n, low b w.x, low (b - 1) w.y, w.pay - dpay w.c w.n (lam b w.x)⟩

/-- A free clock of the row is not in the gap below `b`. -/
def Row.cutOK (b : ℕ) (w : Row) : Prop := free w.p w.c = true → ∀ v, w.x = some v → v + 3 ≤ b ∨ b ≤ v

theorem free_iff (p c : ℕ) : free p c = true ↔ (p = 0 ∧ c = 0) ∨ (p = 2 ∧ c = 2) := by
  simp [free, Nat.beq_eq]

/-- Shrinking keeps the rules (the first three items of the shrinking argument). -/
theorem Row.sh_ok {M b : ℕ} {w : Row} (h : w.ok M) (hc : w.cutOK b) (hb : 3 ≤ b) (hbM : b + 1 ≤ M) :
    (w.sh b).ok (M - 1) := by
  obtain ⟨p, c, n, x, y, pay⟩ := w
  obtain ⟨hs, hn⟩ := h
  simp only [Row.cutOK, free_iff] at hc
  simp only [Row.sh, Row.ok, rowState, afterBar] at hs hn ⊢
  rcases hs with ⟨rfl, rfl, v, rfl, hv⟩ | ⟨rfl, hp, rfl⟩ | ⟨rfl, hp, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, v, rfl, hv⟩ |
    ⟨rfl, rfl, rfl⟩ | ⟨hc', hp, rfl⟩
  rotate_left 6
  · rcases hc' with rfl | rfl | rfl
    all_goals
      simp (config := { decide := true }) [rowNext] at hn
      (try casesm* _ ∨ _) <;> (try casesm* _ ∧ _) <;> (try subst_vars)
    all_goals simp (config := { decide := true }) [rowNext, low, dpay]
    all_goals omega
  all_goals
    simp (config := { decide := true }) [rowNext, Nat.ble_eq] at hn
    (try casesm* _ ∨ _) <;> (try casesm* _ ∧ _) <;> (try subst_vars)
  all_goals (first | have := hc (Or.inl ⟨rfl, rfl⟩) _ rfl | have := hc (Or.inr ⟨rfl, rfl⟩) _ rfl | skip)
  all_goals simp (config := { decide := true }) [rowNext, Nat.ble_eq, low, lam, dpay]
  all_goals ((try split_ifs) <;> omega)


/-! ## The clocks before and after shrinking -/

/-- Every clock of the present column is either lowered or at least 3 below `b`. -/
theorem Row.xsep {M b : ℕ} {w : Row} (h : w.ok M) (hc : w.cutOK b) (hb : 3 ≤ b) (hbM : b + 1 ≤ M) :
    ∀ v, w.x = some v → v + 3 ≤ b ∨ b ≤ v := by
  obtain ⟨p, c, n, x, y, pay⟩ := w
  obtain ⟨hs, -⟩ := h
  simp only [Row.cutOK, free_iff] at hc
  simp only [rowState] at hs
  intro u hu
  simp only at hu
  rcases hs with ⟨rfl, rfl, v, rfl, hv⟩ | ⟨rfl, hp, rfl⟩ | ⟨rfl, hp, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, v, rfl, hv⟩ |
    ⟨rfl, rfl, rfl⟩ | ⟨hc', hp, rfl⟩
  · exact hc (Or.inl ⟨rfl, rfl⟩) u hu
  · cases hu; omega
  · cases hu; omega
  · cases hu; omega
  · exact hc (Or.inr ⟨rfl, rfl⟩) u hu
  · cases hu; omega
  · cases hu

/-- Every clock of the next column is either lowered (at `b - 1`) or at least 3 below `b - 1`. -/
theorem Row.ysep {M b : ℕ} {w : Row} (h : w.ok M) (hc : w.cutOK b) (hb : 3 ≤ b) (hbM : b + 1 ≤ M) :
    ∀ u, w.y = some u → u + 4 ≤ b ∨ b ≤ u + 1 := by
  have hx := Row.xsep h hc hb hbM
  obtain ⟨p, c, n, x, y, pay⟩ := w
  obtain ⟨hs, hn⟩ := h
  simp only at hx hn ⊢
  intro u hu
  subst hu
  simp only [rowState] at hs
  rcases hs with ⟨rfl, rfl, v, rfl, hv⟩ | ⟨rfl, hp, rfl⟩ | ⟨rfl, hp, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, v, rfl, hv⟩ |
    ⟨rfl, rfl, rfl⟩ | ⟨hc', hp, rfl⟩
  rotate_left 6
  · rcases hc' with rfl | rfl | rfl
    all_goals
      simp (config := { decide := true }) [rowNext] at hn
      (try casesm* _ ∨ _) <;> (try casesm* _ ∧ _) <;> (try subst_vars)
    all_goals (simp_all; omega)
  all_goals
    simp (config := { decide := true }) [rowNext, Nat.ble_eq] at hn
    (try casesm* _ ∨ _) <;> (try casesm* _ ∧ _) <;> (try subst_vars)
  all_goals (have := hx _ rfl; omega)

/-- For a free clock of the next column, it is lowered exactly when the clock before it is lowered. -/
theorem Row.lam_y {M b : ℕ} {w : Row} (h : w.ok M) (hf : free w.c w.n = true) (_hb : 1 ≤ b) :
    lam (b - 1) w.y = lam b w.x := by
  obtain ⟨p, c, n, x, y, pay⟩ := w
  obtain ⟨hs, hn⟩ := h
  simp only [free_iff] at hf hs hn ⊢
  simp only [rowState] at hs
  rcases hf with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · rcases hs with ⟨-, -, v, rfl, hv⟩ | ⟨-, hp, rfl⟩ | ⟨h1, -⟩ | ⟨h1, -⟩ | ⟨h1, -⟩ | ⟨h1, -⟩ | ⟨h1, -⟩
    all_goals (try omega)
    all_goals
      simp (config := { decide := true }) [rowNext, Nat.ble_eq] at hn
      try casesm* _ ∧ _
      try subst_vars
    all_goals (simp [lam]; (try split_ifs) <;> omega)
  · rcases hs with ⟨h1, -⟩ | ⟨h1, -⟩ | ⟨h1, -⟩ | ⟨-, -, rfl⟩ | ⟨-, -, v, rfl, hv⟩ | ⟨h1, -⟩ | ⟨h1, -⟩
    all_goals (try omega)
    all_goals
      simp (config := { decide := true }) [rowNext, Nat.ble_eq] at hn
      try casesm* _ ∧ _
      try subst_vars
    all_goals (simp [lam] at *; (try split_ifs) <;> omega)

theorem cl_eq {K : ℕ} (hK : K ≤ 2) {d d' : ℤ} (h : d = d' ∨ (3 ≤ d ∧ 2 ≤ d') ∨ (d ≤ -3 ∧ d' ≤ -2)) :
    cl K d' = cl K d := by
  simp only [cl]; split_ifs <;> omega

/-- The class of the difference of two clocks does not change. -/
theorem pc_low {K b : ℕ} (hK : K ≤ 2) (hb : 1 ≤ b) {x0 x1 : Option ℕ} (h0 : ∀ u, x0 = some u → u + 3 ≤ b ∨ b ≤ u)
    (h1 : ∀ u, x1 = some u → u + 3 ≤ b ∨ b ≤ u) : pc K (low b x0) (low b x1) = pc K x0 x1 := by
  cases x0 with
  | none => simp [pc, low]
  | some u =>
    cases x1 with
    | none => simp [pc, low]
    | some v =>
      have hu := h0 u rfl
      have hv := h1 v rfl
      simp only [pc, low, Option.map_some]
      have e := cl_eq hK (K := K) (d := (u : ℤ) - v)
        (d' := ((if b ≤ u then u - 1 else u : ℕ) : ℤ) - ((if b ≤ v then v - 1 else v : ℕ) : ℤ))
        (by by_cases h1 : b ≤ u <;> by_cases h2 : b ≤ v <;> simp only [h1, h2, if_true, if_false] <;> first | omega | simp)
      rw [e]

theorem ccode_low {K b : ℕ} (hK : K ≤ 2) (hb : 1 ≤ b) {x0 x1 x2 : Option ℕ} (h0 : ∀ u, x0 = some u → u + 3 ≤ b ∨ b ≤ u)
    (h1 : ∀ u, x1 = some u → u + 3 ≤ b ∨ b ≤ u) (h2 : ∀ u, x2 = some u → u + 3 ≤ b ∨ b ≤ u) :
    ccode K (low b x0) (low b x1) (low b x2) = ccode K x0 x1 x2 := by
  simp only [ccode, pc_low hK hb h0 h1, pc_low hK hb h0 h2, pc_low hK hb h1 h2]

theorem fx_low (fr : Bool) (b : ℕ) (hb : 1 ≤ b) (x : Option ℕ) (co : ℤ) :
    fx fr x co = fx fr (low b x) co + (if fr = true then co * lam b x else 0) := by
  cases fr <;> cases x <;> simp [fx, low, lam]
  rename_i v
  split_ifs with h
  · have : ((v - 1 : ℕ) : ℤ) = (v : ℤ) - 1 := by omega
    rw [this]; ring
  · simp


/-! ## The difference of `f` before and after shrinking -/

/-- The part of `Φ` that changes when `M` and the lowered clocks go down by one. -/
noncomputable def potC (F : TL) (p0 p1 p2 c0 c1 c2 kx : ℕ) (l0 l1 l2 : ℤ) : ℤ :=
  match F.find ((key3 p0 p1 p2 * 343 + key3 c0 c1 c2) * 216 + kx) with
  | some [_, vM, v1, v2, v3] => vM + (if free p0 c0 = true then v1 * l0 else 0) + (if free p1 c1 = true then v2 * l1 else 0)
      + (if free p2 c2 = true then v3 * l2 else 0)
  | _ => 0

theorem cast_pred {M : ℕ} (hM : 1 ≤ M) : ((M - 1 : ℕ) : ℤ) = (M : ℤ) - 1 := by omega

theorem pot_low {F : TL} {K M b p0 p1 p2 c0 c1 c2 : ℕ} {x0 x1 x2 : Option ℕ} (hM : 1 ≤ M) (hb : 1 ≤ b)
    (hk : ccode K (low b x0) (low b x1) (low b x2) = ccode K x0 x1 x2) :
    pot F K (M - 1) p0 p1 p2 c0 c1 c2 (low b x0) (low b x1) (low b x2) =
      (pot F K M p0 p1 p2 c0 c1 c2 x0 x1 x2).map
        (fun a => a - potC F p0 p1 p2 c0 c1 c2 (ccode K x0 x1 x2) (lam b x0) (lam b x1) (lam b x2)) := by
  unfold pot potC
  rw [hk]
  generalize F.find _ = o
  rcases o with _ | l
  · rfl
  rcases l with _ | ⟨v0, _ | ⟨vM, _ | ⟨v1, _ | ⟨v2, _ | ⟨v3, _ | ⟨_, _⟩⟩⟩⟩⟩⟩
  all_goals (try rfl)
  simp only [Option.map_some]
  rw [fx_low (free p0 c0) b hb x0 v1, fx_low (free p1 c1) b hb x1 v2, fx_low (free p2 c2) b hb x2 v3, cast_pred hM]
  congr 1
  ring

theorem potC_congr {F : TL} {p0 p1 p2 c0 c1 c2 kx : ℕ} {l0 l1 l2 l0' l1' l2' : ℤ}
    (h0 : free p0 c0 = true → l0 = l0') (h1 : free p1 c1 = true → l1 = l1') (h2 : free p2 c2 = true → l2 = l2') :
    potC F p0 p1 p2 c0 c1 c2 kx l0 l1 l2 = potC F p0 p1 p2 c0 c1 c2 kx l0' l1' l2' := by
  unfold potC
  generalize F.find _ = o
  rcases o with _ | l
  · rfl
  rcases l with _ | ⟨v0, _ | ⟨vM, _ | ⟨v1, _ | ⟨v2, _ | ⟨v3, _ | ⟨_, _⟩⟩⟩⟩⟩⟩
  all_goals (try rfl)
  simp only
  by_cases f0 : free p0 c0 = true <;> by_cases f1 : free p1 c1 = true <;> by_cases f2 : free p2 c2 = true <;>
    simp [f0, f1, f2, h0, h1, h2]

theorem phi_low {P : TL} {M : ℕ} (hM : 1 ≤ M) (q : List ℕ) : phi P (M - 1) q = phi P M q - (phiAB P q).1 := by
  unfold phi; rw [cast_pred hM]; ring

/-! ## Steps -/

/-- A step of a strip of three rows. -/
structure Step where
  r0 : Row
  r1 : Row
  r2 : Row

/-- A step that obeys the rules for bars of `M + 1` cells. -/
def Step.ok (M : ℕ) (e : Step) : Prop :=
  e.r0.ok M ∧ e.r1.ok M ∧ e.r2.ok M ∧ colOK e.r0.p e.r1.p e.r2.p = true ∧ colOK e.r0.c e.r1.c e.r2.c = true ∧
    colOK e.r0.n e.r1.n e.r2.n = true

def Step.sh (b : ℕ) (e : Step) : Step := ⟨e.r0.sh b, e.r1.sh b, e.r2.sh b⟩

/-- `b` is the upper end of a gap of at least 3 (the free clocks are not in the gap). -/
def Step.cut (M b : ℕ) (e : Step) : Prop := 3 ≤ b ∧ b + 1 ≤ M ∧ e.r0.cutOK b ∧ e.r1.cutOK b ∧ e.r2.cutOK b


section Tables

variable (F P : TL) (D K : ℕ)

/-- `f` of a step. -/
noncomputable def Step.fv (M : ℕ) (e : Step) : Option ℤ :=
  fval F P D K M e.r0.p e.r1.p e.r2.p e.r0.c e.r1.c e.r2.c e.r0.n e.r1.n e.r2.n e.r0.x e.r1.x e.r2.x
    e.r0.y e.r1.y e.r2.y (e.r0.pay + e.r1.pay + e.r2.pay)

/-- The difference `f(e) - f(e')` for the step `e'` shrunk at `b`. It depends only on the types, the classes of the
clocks, and which clocks are lowered. -/
noncomputable def Step.delta (b : ℕ) (e : Step) : ℤ :=
  (D : ℤ) * (dpay e.r0.c e.r0.n (lam b e.r0.x) + dpay e.r1.c e.r1.n (lam b e.r1.x) + dpay e.r2.c e.r2.n (lam b e.r2.x))
  + (phiAB P [e.r0.p, e.r0.c, e.r0.n, e.r1.p, e.r1.c, e.r1.n, e.r2.p, e.r2.c, e.r2.n]).1
  + potC F e.r0.p e.r1.p e.r2.p e.r0.c e.r1.c e.r2.c (ccode K e.r0.x e.r1.x e.r2.x)
      (lam b e.r0.x) (lam b e.r1.x) (lam b e.r2.x)
  - potC F e.r0.c e.r1.c e.r2.c e.r0.n e.r1.n e.r2.n (ccode K e.r0.y e.r1.y e.r2.y)
      (lam b e.r0.x) (lam b e.r1.x) (lam b e.r2.x)

theorem ysep' {b : ℕ} {y : Option ℕ} (h : ∀ u, y = some u → u + 4 ≤ b ∨ b ≤ u + 1) :
    ∀ u, y = some u → u + 3 ≤ b - 1 ∨ b - 1 ≤ u := fun u hu => by have := h u hu; omega

/-- Shrinking changes `f` by `delta`. -/
theorem Step.fv_sh {M b : ℕ} {e : Step} (h : e.ok M) (hc : e.cut M b) (hK : K ≤ 2) :
    (e.sh b).fv F P D K (M - 1) = (e.fv F P D K M).map (fun v => v - e.delta F P D K b) := by
  obtain ⟨h0, h1, h2, -, -, -⟩ := h
  obtain ⟨hb, hbM, c0, c1, c2⟩ := hc
  have x0 := Row.xsep h0 c0 hb hbM
  have x1 := Row.xsep h1 c1 hb hbM
  have x2 := Row.xsep h2 c2 hb hbM
  have y0 := ysep' (Row.ysep h0 c0 hb hbM)
  have y1 := ysep' (Row.ysep h1 c1 hb hbM)
  have y2 := ysep' (Row.ysep h2 c2 hb hbM)
  have hM : 1 ≤ M := by omega
  have hb1 : 1 ≤ b := by omega
  have hb1' : 1 ≤ b - 1 := by omega
  have l0 := fun hf => Row.lam_y h0 hf hb1
  have l1 := fun hf => Row.lam_y h1 hf hb1
  have l2 := fun hf => Row.lam_y h2 hf hb1
  unfold Step.fv Step.sh fval
  simp only [Row.sh]
  rw [pot_low hM hb1 (ccode_low hK hb1 x0 x1 x2), pot_low hM hb1' (ccode_low hK hb1' y0 y1 y2),
    potC_congr (F := F) (kx := ccode K e.r0.y e.r1.y e.r2.y) l0 l1 l2, phi_low hM]
  generalize pot F K M e.r0.p e.r1.p e.r2.p e.r0.c e.r1.c e.r2.c e.r0.x e.r1.x e.r2.x = C
  generalize pot F K M e.r0.c e.r1.c e.r2.c e.r0.n e.r1.n e.r2.n e.r0.y e.r1.y e.r2.y = E
  rcases C with _ | C <;> rcases E with _ | E <;> simp only [Option.map_some, Option.map_none]
  congr 1
  unfold Step.delta
  ring

end Tables

theorem Step.sh_ok {M b : ℕ} {e : Step} (h : e.ok M) (hc : e.cut M b) : (e.sh b).ok (M - 1) := by
  obtain ⟨h0, h1, h2, hp, hcc, hn⟩ := h
  obtain ⟨hb, hbM, c0, c1, c2⟩ := hc
  exact ⟨Row.sh_ok h0 c0 hb hbM, Row.sh_ok h1 c1 hb hbM, Row.sh_ok h2 c2 hb hbM, hp, hcc, hn⟩

/-! ## Gaps between the points -/

/-- The free clock of a row, if any. -/
noncomputable def Row.fc (w : Row) : Option ℕ := if free w.p w.c = true then w.x else none

/-- `v` is not in the gap of size `g` below `b`. -/
def okv (g b : ℕ) : Option ℕ → Prop
  | some v => v + g ≤ b ∨ b ≤ v
  | none => True

theorem Row.cutOK_iff (b : ℕ) (w : Row) : w.cutOK b ↔ okv 3 b w.fc := by
  unfold Row.cutOK Row.fc
  by_cases hf : free w.p w.c = true
  · simp only [hf, if_true, true_implies]
    cases w.x <;> simp [okv]
  · simp [hf, okv]

theorem Row.fc_le {M : ℕ} {w : Row} (h : w.ok M) : ∀ v, w.fc = some v → v + 2 ≤ M := by
  obtain ⟨p, c, n, x, y, pay⟩ := w
  obtain ⟨hs, -⟩ := h
  unfold Row.fc
  simp only [free_iff, rowState] at hs ⊢
  intro v hv
  split_ifs at hv with hf
  · rcases hs with ⟨-, -, u, rfl, hu⟩ | ⟨h1, h2, -⟩ | ⟨h1, h2, -⟩ | ⟨h1, h2, -⟩ | ⟨-, -, u, rfl, hu⟩ | ⟨h1, h2, -⟩ |
      ⟨h1, h2, -⟩
    · cases hv; omega
    all_goals (try (cases hv; omega))
    all_goals (simp only [afterBar] at *; omega)

/-- A cut: a point (the clock `M - 1` or a free clock) with a gap of at least 3 below it. -/
def Step.cutP (M b : ℕ) (e : Step) : Prop :=
  (b + 1 = M ∨ e.r0.fc = some b ∨ e.r1.fc = some b ∨ e.r2.fc = some b) ∧ 3 ≤ b ∧ b + 1 ≤ M ∧
    okv 3 b e.r0.fc ∧ okv 3 b e.r1.fc ∧ okv 3 b e.r2.fc

theorem Step.cutP.cut {M b : ℕ} {e : Step} (h : e.cutP M b) : e.cut M b :=
  ⟨h.2.1, h.2.2.1, (Row.cutOK_iff b _).2 h.2.2.2.1, (Row.cutOK_iff b _).2 h.2.2.2.2.1, (Row.cutOK_iff b _).2 h.2.2.2.2.2⟩

/-- Five points in `[0, M - 1]` with `M ≥ 10` have a gap of at least 3. -/
theorem gap_exists {M : ℕ} (hM : 10 ≤ M) (a0 a1 a2 : Option ℕ) (h0 : ∀ v, a0 = some v → v + 2 ≤ M)
    (h1 : ∀ v, a1 = some v → v + 2 ≤ M) (h2 : ∀ v, a2 = some v → v + 2 ≤ M) :
    ∃ b, (b + 1 = M ∨ a0 = some b ∨ a1 = some b ∨ a2 = some b) ∧ 3 ≤ b ∧ b + 1 ≤ M ∧
      okv 3 b a0 ∧ okv 3 b a1 ∧ okv 3 b a2 := by
  by_cases hA : okv 3 (M - 1) a0 ∧ okv 3 (M - 1) a1 ∧ okv 3 (M - 1) a2
  · exact ⟨M - 1, Or.inl (by omega), by omega, by omega, hA⟩
  by_cases hB : ∃ v, a0 = some v ∧ 3 ≤ v ∧ okv 3 v a1 ∧ okv 3 v a2
  · obtain ⟨v, hv, h3, h⟩ := hB
    exact ⟨v, Or.inr (Or.inl hv), h3, by have := h0 v hv; omega, by simp [hv, okv], h⟩
  by_cases hC : ∃ v, a1 = some v ∧ 3 ≤ v ∧ okv 3 v a0 ∧ okv 3 v a2
  · obtain ⟨v, hv, h3, h, h'⟩ := hC
    exact ⟨v, Or.inr (Or.inr (Or.inl hv)), h3, by have := h1 v hv; omega, h, by simp [hv, okv], h'⟩
  by_cases hD : ∃ v, a2 = some v ∧ 3 ≤ v ∧ okv 3 v a0 ∧ okv 3 v a1
  · obtain ⟨v, hv, h3, h, h'⟩ := hD
    exact ⟨v, Or.inr (Or.inr (Or.inr hv)), h3, by have := h2 v hv; omega, h, h', by simp [hv, okv]⟩
  exfalso
  rcases a0 with _ | v0 <;> rcases a1 with _ | v1 <;> rcases a2 with _ | v2 <;>
    simp only [okv, reduceCtorEq, false_and, exists_false, Option.some.injEq, exists_eq_left', true_and, and_true,
      not_and, not_or, not_le, forall_eq', and_self, not_true_eq_false] at hA hB hC hD h0 h1 h2 <;> omega

/-- If `M ≥ 11`, there is a second cut, or the gap below the cut is at least 4. -/
theorem gap_other {M b : ℕ} (hM : 11 ≤ M) (a0 a1 a2 : Option ℕ) (h0 : ∀ v, a0 = some v → v + 2 ≤ M)
    (h1 : ∀ v, a1 = some v → v + 2 ≤ M) (h2 : ∀ v, a2 = some v → v + 2 ≤ M) (hb : 3 ≤ b) (_hbM : b + 1 ≤ M)
    (k0 : okv 3 b a0) (k1 : okv 3 b a1) (k2 : okv 3 b a2) :
    (∃ b', b' ≠ b ∧ (b' + 1 = M ∨ a0 = some b' ∨ a1 = some b' ∨ a2 = some b') ∧ 3 ≤ b' ∧ b' + 1 ≤ M ∧
      okv 3 b' a0 ∧ okv 3 b' a1 ∧ okv 3 b' a2) ∨ (4 ≤ b ∧ okv 4 b a0 ∧ okv 4 b a1 ∧ okv 4 b a2) := by
  by_cases hA : M - 1 ≠ b ∧ okv 3 (M - 1) a0 ∧ okv 3 (M - 1) a1 ∧ okv 3 (M - 1) a2
  · exact Or.inl ⟨M - 1, hA.1, Or.inl (by omega), by omega, by omega, hA.2⟩
  by_cases hB : ∃ v, a0 = some v ∧ v ≠ b ∧ 3 ≤ v ∧ okv 3 v a1 ∧ okv 3 v a2
  · obtain ⟨v, hv, hne, h3, h⟩ := hB
    exact Or.inl ⟨v, hne, Or.inr (Or.inl hv), h3, by have := h0 v hv; omega, by simp [hv, okv], h⟩
  by_cases hC : ∃ v, a1 = some v ∧ v ≠ b ∧ 3 ≤ v ∧ okv 3 v a0 ∧ okv 3 v a2
  · obtain ⟨v, hv, hne, h3, h, h'⟩ := hC
    exact Or.inl ⟨v, hne, Or.inr (Or.inr (Or.inl hv)), h3, by have := h1 v hv; omega, h, by simp [hv, okv], h'⟩
  by_cases hD : ∃ v, a2 = some v ∧ v ≠ b ∧ 3 ≤ v ∧ okv 3 v a0 ∧ okv 3 v a1
  · obtain ⟨v, hv, hne, h3, h, h'⟩ := hD
    exact Or.inl ⟨v, hne, Or.inr (Or.inr (Or.inr hv)), h3, by have := h2 v hv; omega, h, h', by simp [hv, okv]⟩
  right
  rcases a0 with _ | v0 <;> rcases a1 with _ | v1 <;> rcases a2 with _ | v2 <;>
    simp only [okv, reduceCtorEq, false_and, exists_false, Option.some.injEq, exists_eq_left', true_and, and_true,
      not_and, not_or, not_le, forall_eq', ne_eq, and_self] at hA hB hC hD h0 h1 h2 k0 k1 k2 ⊢ <;> omega


/-! ## Shrinking at a second cut keeps the difference -/

section Tables2

variable (F P : TL) (D K : ℕ)

theorem Row.fc_sh (b : ℕ) (w : Row) : (w.sh b).fc = low b w.fc := by
  unfold Row.fc Row.sh
  by_cases hf : free w.p w.c = true <;> simp [hf, low]

/-- The cut `b` after shrinking at `b'`. -/
def newb (b b' : ℕ) : ℕ := if b' ≤ b then b - 1 else b

theorem lam_shift {b b' : ℕ} {x : Option ℕ} (hb : 3 ≤ b) (hb' : 3 ≤ b')
    (h : ∀ v, x = some v → v + 3 ≤ b ∨ b ≤ v) (h' : ∀ v, x = some v → v + 3 ≤ b' ∨ b' ≤ v)
    (_hbb : b' + 3 ≤ b ∨ b ≤ b') : lam (newb b b') (low b' x) = lam b x := by
  cases x with
  | none => rfl
  | some v =>
    have h1 := h v rfl
    have h2 := h' v rfl
    simp only [lam, low, newb, Option.map_some]
    split_ifs <;> omega

/-- Two points do not lie in each other's gaps. -/
theorem Step.cutP.sep {M b b' : ℕ} {e : Step} (hc : e.cutP M b)
    (hp : b' + 1 = M ∨ e.r0.fc = some b' ∨ e.r1.fc = some b' ∨ e.r2.fc = some b') : b' + 3 ≤ b ∨ b ≤ b' := by
  obtain ⟨-, -, hbM, k0, k1, k2⟩ := hc
  rcases hp with hp | hp | hp | hp
  · omega
  · rw [hp] at k0; simp only [okv] at k0; omega
  · rw [hp] at k1; simp only [okv] at k1; omega
  · rw [hp] at k2; simp only [okv] at k2; omega

theorem Step.delta_sh {M b b' : ℕ} {e : Step} (h : e.ok M) (hc : e.cutP M b) (hc' : e.cutP M b') (hK : K ≤ 2) :
    (e.sh b').delta F P D K (newb b b') = e.delta F P D K b := by
  have hbb := hc.sep hc'.1
  have hcb := hc.cut
  have hcb' := hc'.cut
  obtain ⟨h0, h1, h2, -, -, -⟩ := h
  obtain ⟨hb, hbM, c0, c1, c2⟩ := hcb
  obtain ⟨hb', hbM', c0', c1', c2'⟩ := hcb'
  have x0 := Row.xsep h0 c0 hb hbM
  have x1 := Row.xsep h1 c1 hb hbM
  have x2 := Row.xsep h2 c2 hb hbM
  have x0' := Row.xsep h0 c0' hb' hbM'
  have x1' := Row.xsep h1 c1' hb' hbM'
  have x2' := Row.xsep h2 c2' hb' hbM'
  have y0 := ysep' (Row.ysep h0 c0' hb' hbM')
  have y1 := ysep' (Row.ysep h1 c1' hb' hbM')
  have y2 := ysep' (Row.ysep h2 c2' hb' hbM')
  have hb1 : 1 ≤ b' := by omega
  have hb1' : 1 ≤ b' - 1 := by omega
  unfold Step.delta Step.sh
  simp only [Row.sh]
  rw [ccode_low hK hb1 x0' x1' x2', ccode_low hK hb1' y0 y1 y2,
    lam_shift hb hb' x0 x0' hbb, lam_shift hb hb' x1 x1' hbb, lam_shift hb hb' x2 x2' hbb]

theorem Step.cutP_sh {M b b' : ℕ} {e : Step} (h : e.ok M) (hc : e.cutP M b) (hc' : e.cutP M b')
    (hne : b' ≠ b ∨ (4 ≤ b ∧ okv 4 b e.r0.fc ∧ okv 4 b e.r1.fc ∧ okv 4 b e.r2.fc)) :
    (e.sh b').cutP (M - 1) (newb b b') := by
  have hbb := hc.sep hc'.1
  have hbb' := hc'.sep hc.1
  have f0 := Row.fc_le h.1
  have f1 := Row.fc_le h.2.1
  have f2 := Row.fc_le h.2.2.1
  obtain ⟨p, hb, hbM, k0, k1, k2⟩ := hc
  obtain ⟨-, hb', hbM', k0', k1', k2'⟩ := hc'
  unfold Step.cutP Step.sh
  simp only [Row.fc_sh]
  revert p k0 k1 k2 k0' k1' k2' hne f0 f1 f2
  generalize e.r0.fc = a0
  generalize e.r1.fc = a1
  generalize e.r2.fc = a2
  intro p k0 k1 k2 k0' k1' k2' hne f0 f1 f2
  rcases a0 with _ | v0 <;> rcases a1 with _ | v1 <;> rcases a2 with _ | v2 <;>
    simp only [okv, low, newb, Option.map_some, Option.map_none, reduceCtorEq, Option.some.injEq, true_and,
      false_or, or_false, and_true, forall_eq'] at * <;>
    split_ifs at * <;> omega

/-- Every step with a cut for `M ≥ 10` has a step for `M = 10` with a cut and the same difference. -/
theorem realize (hK : K ≤ 2) :
    ∀ n M (e : Step) b, M = n + 10 → e.ok M → e.cutP M b →
      ∃ (e₀ : Step) (b₀ : ℕ), e₀.ok 10 ∧ e₀.cutP 10 b₀ ∧ e₀.delta F P D K b₀ = e.delta F P D K b := by
  intro n
  induction n with
  | zero => intro M e b hM h hc; subst hM; exact ⟨e, b, h, hc, rfl⟩
  | succ n ih =>
    intro M e b hM h hc
    have f0 := Row.fc_le h.1
    have f1 := Row.fc_le h.2.1
    have f2 := Row.fc_le h.2.2.1
    obtain ⟨p, hb, hbM, k0, k1, k2⟩ := hc
    have hc : e.cutP M b := ⟨p, hb, hbM, k0, k1, k2⟩
    rcases gap_other (by omega) _ _ _ f0 f1 f2 hb hbM k0 k1 k2 with ⟨b', hne, hp', hb', hbM', k0', k1', k2'⟩ | hg
    · have hc' : e.cutP M b' := ⟨hp', hb', hbM', k0', k1', k2'⟩
      obtain ⟨e₀, b₀, h₀, hc₀, hd⟩ := ih (M - 1) (e.sh b') (newb b b') (by omega) (Step.sh_ok h hc'.cut)
        (Step.cutP_sh h hc hc' (Or.inl hne))
      exact ⟨e₀, b₀, h₀, hc₀, hd.trans (Step.delta_sh F P D K h hc hc' hK)⟩
    · obtain ⟨e₀, b₀, h₀, hc₀, hd⟩ := ih (M - 1) (e.sh b) (newb b b) (by omega) (Step.sh_ok h hc.cut)
        (Step.cutP_sh h hc hc (Or.inr hg))
      exact ⟨e₀, b₀, h₀, hc₀, hd.trans (Step.delta_sh F P D K h hc hc hK)⟩

/-! ## Proposition 6 from the finite checks -/

/-- **Proposition 6**, from Proposition 5: if `f ≥ 0` for all steps with `L ≤ m ≤ 10` (`M = m - 1`), and if
`f(e) - f(e') ≥ 0` for every step `e` for `m = 11` and every cut, then `f ≥ 0` for every step for every `m ≥ L`. -/
theorem prop6 (hK : K ≤ 2) (L : ℕ) (hL10 : L ≤ 10)
    (hbase : ∀ M (e : Step), L ≤ M + 1 → M ≤ 9 → e.ok M → ∃ v, e.fv F P D K M = some v ∧ 0 ≤ v)
    (hstep : ∀ (e : Step) b, e.ok 10 → e.cutP 10 b →
      ∃ v v', e.fv F P D K 10 = some v ∧ (e.sh b).fv F P D K 9 = some v' ∧ 0 ≤ v - v') :
    ∀ M (e : Step), L ≤ M + 1 → e.ok M → ∃ v, e.fv F P D K M = some v ∧ 0 ≤ v := by
  intro M
  induction M using Nat.strong_induction_on with
  | _ M ih =>
    intro e hL h
    by_cases hM : M ≤ 9
    · exact hbase M e hL hM h
    obtain ⟨b, hp, hb, hbM, k0, k1, k2⟩ :=
      gap_exists (by omega) _ _ _ (Row.fc_le h.1) (Row.fc_le h.2.1) (Row.fc_le h.2.2.1)
    have hc : e.cutP M b := ⟨hp, hb, hbM, k0, k1, k2⟩
    obtain ⟨v', hv', hv'0⟩ := ih (M - 1) (by omega) (e.sh b) (by omega) (Step.sh_ok h hc.cut)
    have e1 := Step.fv_sh F P D K h hc.cut hK
    rw [hv'] at e1
    cases hfe : e.fv F P D K M with
    | none => rw [hfe] at e1; exact absurd e1 (by simp)
    | some v =>
      rw [hfe] at e1
      simp only [Option.map_some, Option.some.injEq] at e1
      obtain ⟨e₀, b₀, h₀, hc₀, hd⟩ := realize F P D K hK (M - 10) M e b (by omega) h hc
      obtain ⟨w, w', hw, hw', hww⟩ := hstep e₀ b₀ h₀ hc₀
      have e2 := Step.fv_sh F P D K h₀ hc₀.cut hK
      rw [hw, hw'] at e2
      simp only [Option.map_some, Option.some.injEq] at e2
      refine ⟨v, rfl, ?_⟩
      omega

end Tables2

#print axioms prop6

end Bars037B
