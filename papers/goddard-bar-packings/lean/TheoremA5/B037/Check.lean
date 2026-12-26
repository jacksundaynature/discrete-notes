import B037.Defs

/-! The functions of the kernel check of Proposition 5: the steps are enumerated by an index, block by block. -/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Bars037B

/-- The previous types `p` for which `(p, c, x)` is a state of a row (`row_states`). -/
noncomputable def rowPs (M c : ℕ) (x : Option ℕ) : List ℕ :=
  if Nat.beq c 0 then
    match x with
    | some v => if Nat.ble (v + 2) M then [0] else if Nat.beq (v + 1) M then [3, 4, 5, 6] else []
    | none => []
  else if Nat.beq c 1 then
    match x with
    | some v => if Nat.beq v M then [0, 3, 4, 5, 6] else []
    | none => []
  else if Nat.beq c 2 then
    match x with
    | some v => if Nat.beq (v + 1) M then [1] else if Nat.ble 1 v && Nat.ble (v + 2) M then [2] else []
    | none => []
  else if Nat.beq c 3 then
    match x with
    | some v => if Nat.beq v 0 then [2] else []
    | none => []
  else if Nat.ble c 6 then
    match x with
    | some _ => []
    | none => [0, 3, 4, 5, 6]
  else []

/-- The clock with the code `e`: `none` for `0`, `some (e - 1)` otherwise. -/
noncomputable def dcl (e : ℕ) : Option ℕ := if Nat.beq e 0 then none else some (e - 1)

/-- All steps from the present column `c` with the clocks `x` and the previous type `j` in the first row,
as `(p, n, y, cost)`. -/
noncomputable def stepsOf (M c0 c1 c2 : ℕ) (x0 x1 x2 : Option ℕ) (j : ℕ) :
    List ((ℕ × ℕ × ℕ) × (ℕ × Option ℕ × ℤ) × (ℕ × Option ℕ × ℤ) × (ℕ × Option ℕ × ℤ)) :=
  if colOK c0 c1 c2 then
    let ps := ((rowPs M c0 x0).filter fun a => Nat.beq a j).flatMap fun a => (rowPs M c1 x1).flatMap fun b =>
      ((rowPs M c2 x2).filter fun d => colOK a b d).map fun d => (a, b, d)
    let ns := (rowNext M c0 x0).flatMap fun a => (rowNext M c1 x1).flatMap fun b =>
      ((rowNext M c2 x2).filter fun d => colOK a.1 b.1 d.1).map fun d => (a, b, d)
    ps.flatMap fun p => ns.map fun n => (p, n)
  else []

/-- The check of Proposition 5 (a) at the index `g` and the previous type `j` of the first row: `g` codes `c` and
the clocks in base `7` and `M + 2`. -/
noncomputable def okIdxP (F P : TL) (D K M g j : ℕ) : Bool :=
  let B := M + 2
  let e2 := g % B
  let e1 := g / B % B
  let e0 := g / B / B % B
  let h := g / B / B / B
  let c2 := h % 7
  let c1 := h / 7 % 7
  let c0 := h / 7 / 7
  (stepsOf M c0 c1 c2 (dcl e0) (dcl e1) (dcl e2) j).all fun ((p0, p1, p2), a, b, d) =>
    chk (fval F P D K M p0 p1 p2 c0 c1 c2 a.1 b.1 d.1 (dcl e0) (dcl e1) (dcl e2) a.2.1 b.2.1 d.2.1
      (a.2.2 + b.2.2 + d.2.2))

/-- The clock of a row if it is free. -/
noncomputable def fcl (p c : ℕ) (x : Option ℕ) : Option ℕ := if free p c then x else none

noncomputable def okvB (b : ℕ) : Option ℕ → Bool
  | some v => Nat.ble (v + 3) b || Nat.ble b v
  | none => true

noncomputable def isPt (b : ℕ) : Option ℕ → Bool
  | some v => Nat.beq v b
  | none => false

/-- `b` is a cut (`Step.cutP`). -/
noncomputable def cutB (M b : ℕ) (f0 f1 f2 : Option ℕ) : Bool :=
  (Nat.beq (b + 1) M || isPt b f0 || isPt b f1 || isPt b f2) && Nat.ble 3 b && Nat.ble (b + 1) M &&
    okvB b f0 && okvB b f1 && okvB b f2

noncomputable def lowB (b : ℕ) (x : Option ℕ) : Option ℕ := x.map fun v => if Nat.ble b v then v - 1 else v

noncomputable def lamB (b : ℕ) : Option ℕ → ℤ
  | some v => if Nat.ble b v then 1 else 0
  | none => 0

noncomputable def dpayB (c n : ℕ) (l : ℤ) : ℤ :=
  if Nat.beq c 0 then (if Nat.beq n 1 then 2 * l - 2 else if Nat.beq n 4 || Nat.beq n 6 then 2 * l - 1
    else if Nat.beq n 5 then 2 * l else 0)
  else if Nat.beq c 1 || Nat.beq c 2 then 0 else (if Nat.beq n 4 || Nat.beq n 6 then 1 else if Nat.beq n 5 then 2 else 0)

noncomputable def cmp (v w : Option ℤ) : Bool :=
  match v, w with
  | some v, some w => decide (0 ≤ v - w)
  | _, _ => false

/-- The check of Proposition 5 (b) at the index `g` (`M = 10`) and the previous type `j` of the first row: every cut
`b` of every step. -/
noncomputable def okIdxBP (F P : TL) (D K g j : ℕ) : Bool :=
  let B := 12
  let e2 := g % B
  let e1 := g / B % B
  let e0 := g / B / B % B
  let h := g / B / B / B
  let c2 := h % 7
  let c1 := h / 7 % 7
  let c0 := h / 7 / 7
  let x0 := dcl e0
  let x1 := dcl e1
  let x2 := dcl e2
  (stepsOf 10 c0 c1 c2 x0 x1 x2 j).all fun ((p0, p1, p2), a, b, d) =>
    (List.range' 3 7).all fun t =>
      !(cutB 10 t (fcl p0 c0 x0) (fcl p1 c1 x1) (fcl p2 c2 x2)) ||
      cmp (fval F P D K 10 p0 p1 p2 c0 c1 c2 a.1 b.1 d.1 x0 x1 x2 a.2.1 b.2.1 d.2.1 (a.2.2 + b.2.2 + d.2.2))
        (fval F P D K 9 p0 p1 p2 c0 c1 c2 a.1 b.1 d.1 (lowB t x0) (lowB t x1) (lowB t x2)
          (lowB (t - 1) a.2.1) (lowB (t - 1) b.2.1) (lowB (t - 1) d.2.1)
          ((a.2.2 - dpayB c0 a.1 (lamB t x0)) + (b.2.2 - dpayB c1 b.1 (lamB t x1)) + (d.2.2 - dpayB c2 d.1 (lamB t x2))))

noncomputable def okIdx (F P : TL) (D K M g : ℕ) : Bool := (List.range' 0 7).all (okIdxP F P D K M g)

noncomputable def okIdxB (F P : TL) (D K g : ℕ) : Bool := (List.range' 0 7).all (okIdxBP F P D K g)

/-- The number of indices for `M`. -/
noncomputable def nidx (M : ℕ) : ℕ := (M + 2) * ((M + 2) * ((M + 2) * 343))

end Bars037B
