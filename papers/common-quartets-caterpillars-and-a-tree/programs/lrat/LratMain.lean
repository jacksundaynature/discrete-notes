import Std.Tactic.BVDecide.LRAT
/-! Runs the LRAT checker of the Lean standard library on a formula in DIMACS form and a proof.
`Std.Tactic.BVDecide.LRAT.check` is proved sound there; `verified` below repeats the statement for the function that this program calls.
The reader of the formula is not verified.  As a test of it, the formula that was read is written as text again and compared with the file. -/
open Std.Sat Std.Tactic.BVDecide

/-- What the answer "UNSAT" of this program means for the formula that was read. -/
theorem verified (proof : Array LRAT.IntAction) (cnf : CNF Nat) (h : LRAT.check proof cnf = true) :
    ∀ a : Nat → Bool, cnf.eval a = false :=
  LRAT.check_sound proof cnf h

/-- Index after the first line, which is the header `p cnf ...`. -/
partial def afterLine (b : ByteArray) (i : Nat) : Nat :=
  if i ≥ b.size then i else if b.get! i == 10 then i + 1 else afterLine b (i + 1)

/-- The variable v ≥ 1 of the file is the variable v - 1 of `CNF Nat`. -/
partial def readCNF (b : ByteArray) (start : Nat) : Except String (CNF Nat) :=
  go start.toUSize 0 false false [] (Array.emptyWithCapacity 4000000)
where
  go (i : USize) (x : Nat) (neg num : Bool) (cl : List (Nat × Bool)) (cs : Array (List (Nat × Bool))) : Except String (CNF Nat) :=
    if i.toNat ≥ b.size then (if num || !cl.isEmpty then .error "file ends inside a clause" else .ok ⟨cs⟩)
    else
      let c := b.get! i.toNat
      if 48 ≤ c && c ≤ 57 then go (i + 1) (10 * x + (c - 48).toNat) neg true cl cs
      else if c == 45 && !num && !neg then go (i + 1) 0 true false cl cs
      else if c == 32 || c == 10 then
        if !num then .error s!"no number before byte {i}"
        else if x == 0 then (if c == 10 && !neg then go (i + 1) 0 false false [] (cs.push cl.reverse) else .error s!"zero at byte {i}")
        else if c == 10 then .error s!"line without zero at byte {i}"
        else go (i + 1) 0 false false ((x - 1, !neg) :: cl) cs
      else .error s!"character at byte {i}"

def natBytes (b : ByteArray) (x : Nat) : ByteArray := (toString x).toUTF8.foldl (init := b) ByteArray.push

/-- Compares the text of the formula with the file, clause by clause. -/
def sameText (f : CNF Nat) (b : ByteArray) (start : Nat) : Bool := Id.run do
  let mut i := start
  for c in f.clauses do
    let mut l := ByteArray.empty
    for (v, s) in c do
      if !s then l := l.push 45
      l := natBytes l (v + 1)
      l := l.push 32
    l := (l.push 48).push 10
    for h in [0:l.size] do
      if i + h ≥ b.size || b.get! (i + h) != l.get! h then return false
    i := i + l.size
  return i == b.size

/-- The arrays of a step in their exact size (the parser leaves unused capacity). -/
def compact : LRAT.IntAction → LRAT.IntAction
  | .addEmpty id h => .addEmpty id (h.extract 0 h.size)
  | .addRup id c h => .addRup id (c.extract 0 c.size) (h.extract 0 h.size)
  | .del ids => .del (ids.extract 0 ids.size)
  | x => x

/-- Reads a binary LRAT proof step by step with the parser of the standard library.  This need not be trusted: `verified` holds for every proof. -/
partial def readProof (b : ByteArray) : Except String (Array LRAT.IntAction) :=
  go b.iter #[]
where
  go (it : ByteArray.Iterator) (acc : Array LRAT.IntAction) : Except String (Array LRAT.IntAction) :=
    if !it.hasNext then .ok acc
    else match LRAT.Parser.Binary.parseAction it with
      | .success it' a => go it' (acc.push (compact a))
      | .error _ _ => .error s!"proof, step {acc.size + 1}"

def main (args : List String) : IO UInt32 := do
  let [cnfFile, proofFile] := args | IO.eprintln "usage: lratmain FORMULA.cnf PROOF"; return 2
  let t0 ← IO.monoMsNow
  let b ← IO.FS.readBinFile cnfFile
  let start := afterLine b 0
  let cnf ← match readCNF b start with
    | .ok f => pure f
    | .error e => IO.eprintln e; return 2
  let same := sameText cnf b start
  let t1 ← IO.monoMsNow
  IO.println s!"clauses {cnf.clauses.size}, text of the formula read is the file: {same}, {t1 - t0} ms"
  if !same then return 2
  let proof ← match readProof (← IO.FS.readBinFile proofFile) with
    | .ok p => pure p
    | .error e => IO.eprintln e; return 2
  let t2 ← IO.monoMsNow
  IO.println s!"steps {proof.size}, {t2 - t1} ms"
  (← IO.getStdout).flush
  let ok := LRAT.check proof cnf
  IO.println s!"{if ok then "UNSAT (verified)" else "NOT VERIFIED"}"
  let t3 ← IO.monoMsNow
  IO.println s!"check {t3 - t2} ms"
  return if ok then 0 else 1

#print axioms verified
