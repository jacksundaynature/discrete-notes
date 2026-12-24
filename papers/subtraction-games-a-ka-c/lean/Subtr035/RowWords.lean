import Subtr035.Lemmas6And7

/-!
# The rows of the paper as words

`row m X r` is the row `r ≥ 0` of the state `X`, written with the words of Section 3 of the paper. The check
`rows_ok` compares it with `cell` for `2 ≤ m ≤ 6`, all states, the rows `0, …, m + 2` and all places `0, …, 2m`.
-/

namespace Subtr035

/-- `w ^ n` -/
def pw (w : List ℕ) (n : ℕ) : List ℕ := (List.replicate n w).flatten

/-- `T_0 = 2(01)^m`, `T_{2j} = (01)^j 2 (01)^{m-j}`, `T_{2j-1} = (10)^{j-1} 12 (01)^{m-j} 0`. -/
def Tw (m P : ℕ) : List ℕ :=
  if P % 2 = 0 then pw [0, 1] (P / 2) ++ [2] ++ pw [0, 1] (m - P / 2)
  else pw [1, 0] ((P + 1) / 2 - 1) ++ [1, 2] ++ pw [0, 1] (m - (P + 1) / 2) ++ [0]

def rowO (m i r : ℕ) : List ℕ :=
  if r = 0 then Tw m 0 else if r = 1 then [2] ++ pw [3, 2] i ++ pw [0, 1] (m - i) else Tw m (2 * i)

def rowS (m i u r : ℕ) : List ℕ :=
  if r = 0 then Tw m 0
  else if u = 0 then
    if i = 1 then
      if r = 1 then [2] ++ pw [3, 2] (m - 1) ++ [3, 0]
      else if r = 2 then [1, 3] ++ pw [0, 1] (m - 1) ++ [0] else Tw m 1
    else if r = 1 then [2] ++ pw [0, 1] (i - 1) ++ pw [2, 3] (m - i) ++ [2, 0] else Tw m (2 * i - 1)
  else if r = 1 then [2] ++ pw [0, 1] (m - 1) ++ [2, 0]
  else if r ≤ u then Tw m (2 * (m - r) + 1)
  else if r = u + 1 then pw [1, 0] (i - 1) ++ [1] ++ pw [2, 3] (m - u - i) ++ [2] ++ pw [0, 1] u ++ [0]
  else Tw m (2 * i - 1)

def cells' (m : ℕ) (X : St) (r : ℕ) : List ℕ := (List.range (2 * m + 1)).map fun x => cell m X r x

/-- The letter of type `P` at `y`, as in Section 2. -/
def typOk (m : ℕ) : Bool := (List.range (2 * m + 1)).all fun P =>
  Tw m P == (List.range (2 * m + 1)).map fun y => typ m P y

def rowsOk (m : ℕ) : Bool := (List.range (m + 3)).all fun r =>
  cells' m .zero r == Tw m 0 &&
  ((List.range m).all fun i => i == 0 || cells' m (.O i) r == rowO m i r) &&
  ((List.range (m + 1)).all fun i => i == 0 || (List.range (m - i + 1)).all fun u =>
    cells' m (.S i u) r == rowS m i u r)

theorem rows_ok : ∀ m ∈ [2, 3, 4, 5, 6], rowsOk m = true ∧ typOk m = true := by decide +kernel

/-- Control: a wrong row (`O_{i+1}` in the place of `O_i`) is found. -/
theorem rows_ctl : cells' 3 (.O 2) 1 ≠ rowO 3 1 1 ∧ cells' 3 (.S 1 1) 2 ≠ rowS 3 1 2 2 := by decide +kernel

end Subtr035

#print axioms Subtr035.rows_ok
#print axioms Subtr035.rows_ctl
