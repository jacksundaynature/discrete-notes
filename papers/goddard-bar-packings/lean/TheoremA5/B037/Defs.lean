import Mathlib.Data.Nat.Notation
import Mathlib.Data.Int.Notation

/-! The definitions of the kernel check of Proposition 5 of AMR-2026-037 (`programs/check_all_m.py`). -/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Bars037B

/-- A search tree with keys in `ℕ` and lists of integers as values. -/
inductive TL where
  | leaf : TL
  | node : TL → ℕ → List ℤ → TL → TL

noncomputable def TL.find : TL → ℕ → Option (List ℤ)
  | .leaf, _ => none
  | .node l k v r, x => if Nat.blt x k then l.find x else if Nat.blt k x then r.find x else some v

/-- Types: `0` `.`, `1` `<`, `2` `=`, `3` `>`, `4` `^`, `5` `|`, `6` `v`. -/
noncomputable def key3 (a b c : ℕ) : ℕ := (a * 7 + b) * 7 + c

/-- The difference of two clocks, cut off at `±K`. -/
noncomputable def cl (K : ℕ) (d : ℤ) : ℤ := if d ≤ -(K : ℤ) then -(K : ℤ) else if (K : ℤ) ≤ d then K else d

/-- The class of the difference of two clocks, `0` if one of them is absent. -/
noncomputable def pc (K : ℕ) : Option ℕ → Option ℕ → ℕ
  | some a, some b => (cl K ((a : ℤ) - b) + K + 1).toNat
  | _, _ => 0

noncomputable def ccode (K : ℕ) (x0 x1 x2 : Option ℕ) : ℕ := pc K x0 x1 + 6 * pc K x0 x2 + 36 * pc K x1 x2

/-- A clock is free if the previous and the present type are both `.` or both `=`. -/
noncomputable def free (p c : ℕ) : Bool := (Nat.beq p 0 && Nat.beq c 0) || (Nat.beq p 2 && Nat.beq c 2)

noncomputable def fx (fr : Bool) (x : Option ℕ) (co : ℤ) : ℤ := if fr then co * ((x.getD 0 : ℕ) : ℤ) else 0

/-- `Φ` of a state: `c₀ + c_M M + Σ c_r x_r` over the free clocks; `none` if the state type is not in the table. -/
noncomputable def pot (F : TL) (K M p0 p1 p2 c0 c1 c2 : ℕ) (x0 x1 x2 : Option ℕ) : Option ℤ :=
  match F.find ((key3 p0 p1 p2 * 343 + key3 c0 c1 c2) * 216 + ccode K x0 x1 x2) with
  | some [v0, vM, v1, v2, v3] => some (v0 + vM * M + fx (free p0 c0) x0 v1 + fx (free p1 c1) x1 v2 + fx (free p2 c2) x2 v3)
  | _ => none

noncomputable def TRt (t : ℕ) : ℕ := if Nat.beq t 0 then 0 else if Nat.blt t 4 then t + 3 else t - 3

noncomputable def key9 (l : List ℕ) : ℕ := l.foldl (fun acc x => acc * 7 + x) 0

noncomputable def LRt (t : ℕ) : ℕ := if Nat.beq t 1 then 3 else if Nat.beq t 3 then 1 else t
noncomputable def UDt (t : ℕ) : ℕ := if Nat.beq t 4 then 6 else if Nat.beq t 6 then 4 else t

/-- Patterns of `3 × 3` types, row by row: the reflections left-right and up-down and the transposition. -/
noncomputable def lrP : List ℕ → List ℕ
  | [a0, a1, a2, a3, a4, a5, a6, a7, a8] => [LRt a2, LRt a1, LRt a0, LRt a5, LRt a4, LRt a3, LRt a8, LRt a7, LRt a6]
  | l => l
noncomputable def udP : List ℕ → List ℕ
  | [a0, a1, a2, a3, a4, a5, a6, a7, a8] => [UDt a6, UDt a7, UDt a8, UDt a3, UDt a4, UDt a5, UDt a0, UDt a1, UDt a2]
  | l => l
noncomputable def trP : List ℕ → List ℕ
  | [a0, a1, a2, a3, a4, a5, a6, a7, a8] => [TRt a0, TRt a3, TRt a6, TRt a1, TRt a4, TRt a7, TRt a2, TRt a5, TRt a8]
  | l => l

/-- A value of the table `φ` given up to the two reflections. -/
noncomputable def findR (P : TL) (q : List ℕ) : Option (List ℤ) :=
  match P.find (key9 q) with
  | some v => some v
  | none => match P.find (key9 (lrP q)) with
    | some v => some v
    | none => match P.find (key9 (udP q)) with
      | some v => some v
      | none => P.find (key9 (lrP (udP q)))

/-- The pair `(α, β)` of `φ = α M + β`, with a change of sign under the transposition; `(0, 0)` if absent. -/
noncomputable def phiAB (P : TL) (q : List ℕ) : ℤ × ℤ :=
  match findR P q with
  | some [a, b] => (a, b)
  | some _ => (0, 0)
  | none => match findR P (trP q) with
    | some [a, b] => (-a, -b)
    | _ => (0, 0)

noncomputable def phi (P : TL) (M : ℕ) (q : List ℕ) : ℤ := (phiAB P q).1 * M + (phiAB P q).2

/-- The value `f` of a step (`check_all_m.py`, `Check.f`). -/
noncomputable def fval (F P : TL) (D K M : ℕ) (p0 p1 p2 c0 c1 c2 n0 n1 n2 : ℕ)
    (x0 x1 x2 y0 y1 y2 : Option ℕ) (cost : ℤ) : Option ℤ :=
  match pot F K M p0 p1 p2 c0 c1 c2 x0 x1 x2, pot F K M c0 c1 c2 n0 n1 n2 y0 y1 y2 with
  | some a, some b => some ((D : ℤ) * cost + phi P M [p0, c0, n0, p1, c1, n1, p2, c2, n2] + a - b)
  | _, _ => none

/-- The steps of one row (`check_all_m.py`, `row_next`): next type, next clock, cost. -/
noncomputable def rowNext (M c : ℕ) (x : Option ℕ) : List (ℕ × Option ℕ × ℤ) :=
  if Nat.beq c 1 || Nat.beq c 2 then
    match x with
    | some v => [(if Nat.ble 2 v then 2 else 3, some (v - 1), 0)]
    | none => []
  else if Nat.beq c 0 then
    match x with
    | some v => (if Nat.ble 1 v then [(0, some (v - 1), 0)] else []) ++
        [(1, some M, 2 * (v : ℤ) - 2 * M), (4, none, 2 * (v : ℤ) - M), (5, none, 2 * (v : ℤ)), (6, none, 2 * (v : ℤ) - M)]
    | none => []
  else [(0, some (M - 1), 0), (1, some M, 0), (4, none, (M : ℤ)), (5, none, 2 * (M : ℤ)), (6, none, (M : ℤ))]

noncomputable def pairOK (a b : ℕ) : Bool := (Nat.beq a 4 || Nat.beq a 5) == (Nat.beq b 5 || Nat.beq b 6)

/-- Three cells below each other fit (`column_ok`). -/
noncomputable def colOK (a b c : ℕ) : Bool := pairOK a b && pairOK b c && !(Nat.beq a 4 && Nat.beq b 5 && Nat.beq c 6)

noncomputable def chk (v : Option ℤ) : Bool := match v with | some v => decide (0 ≤ v) | none => false

end Bars037B
