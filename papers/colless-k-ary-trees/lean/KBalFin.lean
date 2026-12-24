import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fin.VecNotation

/-! The finite statements behind the induction, checked by evaluation in the kernel. -/

set_option Elab.async false
namespace KBal

/-- offset of row `i`: the rows are filled cyclically -/
def off {k : ℕ} (r : Fin k → Fin k) (i : Fin k) : ℕ := ∑ l : Fin k, if l < i then (r l : ℕ) else 0

/-- row `i` has its `r i` ones in the columns `off i, off i + 1, …` (mod `k`) -/
def E {k : ℕ} (r : Fin k → Fin k) (i j : Fin k) : Bool :=
  decide ((j + k * k - off r i) % k < (r i : ℕ))

/-- the finite statement behind the induction, for the remainders `r` -/
def P {k : ℕ} (r : Fin k → Fin k) : Prop := ∀ t b : Fin k → Bool, (∃ i, t i = true) →
  (∃ i, b i = true) → ((∀ i, ¬ (t i = true ∧ b i = true)) ∨ ∀ i, t i = true ∧ b i = true) →
  ∃ i i', t i = true ∧ b i' = true ∧
    (∑ j, if ∃ l, t l = true ∧ E r l j = true then 1 else 0) +
      (if (∑ l, (r l : ℕ)) % k = 0 then 0 else 1) + (r i' : ℕ) ≤
    (r i : ℕ) + (∑ l, if (r l : ℕ) = 0 then 0 else 1) +
      ∑ j, if ∀ l, b l = true → E r l j = true then 1 else 0

set_option synthInstance.maxSize 2000 in
instance {k : ℕ} (r : Fin k → Fin k) : Decidable (P r) := by unfold P; infer_instance

def Good (k : ℕ) : Prop := ∀ r : Fin k → Fin k, P r

instance (k : ℕ) : Decidable (Good k) := by unfold Good; infer_instance

/-- row and column sums of the arrangement -/
def Good' (k : ℕ) : Prop := ∀ r : Fin k → Fin k,
  (∀ i, (∑ j, if E r i j = true then 1 else 0) = (r i : ℕ)) ∧
  ∀ j, (∑ i, if E r i j = true then 1 else 0) =
    (∑ l, (r l : ℕ)) / k + if (j : ℕ) < (∑ l, (r l : ℕ)) % k then 1 else 0

instance (k : ℕ) : Decidable (Good' k) := by unfold Good'; infer_instance

theorem good3 : ∀ r : Fin 3 → Fin 3, P r := by decide +kernel
theorem good3' : Good' 3 := by decide +kernel
theorem good4' : Good' 4 := by decide +kernel

-- `k = 4`, in 16 parts to save memory
theorem g4_00 : ∀ c d : Fin 4, P ![(0 : Fin 4), 0, c, d] := by decide +kernel
theorem g4_01 : ∀ c d : Fin 4, P ![(0 : Fin 4), 1, c, d] := by decide +kernel
theorem g4_02 : ∀ c d : Fin 4, P ![(0 : Fin 4), 2, c, d] := by decide +kernel
theorem g4_03 : ∀ c d : Fin 4, P ![(0 : Fin 4), 3, c, d] := by decide +kernel
theorem g4_10 : ∀ c d : Fin 4, P ![(1 : Fin 4), 0, c, d] := by decide +kernel
theorem g4_11 : ∀ c d : Fin 4, P ![(1 : Fin 4), 1, c, d] := by decide +kernel
theorem g4_12 : ∀ c d : Fin 4, P ![(1 : Fin 4), 2, c, d] := by decide +kernel
theorem g4_13 : ∀ c d : Fin 4, P ![(1 : Fin 4), 3, c, d] := by decide +kernel
theorem g4_20 : ∀ c d : Fin 4, P ![(2 : Fin 4), 0, c, d] := by decide +kernel
theorem g4_21 : ∀ c d : Fin 4, P ![(2 : Fin 4), 1, c, d] := by decide +kernel
theorem g4_22 : ∀ c d : Fin 4, P ![(2 : Fin 4), 2, c, d] := by decide +kernel
theorem g4_23 : ∀ c d : Fin 4, P ![(2 : Fin 4), 3, c, d] := by decide +kernel
theorem g4_30 : ∀ c d : Fin 4, P ![(3 : Fin 4), 0, c, d] := by decide +kernel
theorem g4_31 : ∀ c d : Fin 4, P ![(3 : Fin 4), 1, c, d] := by decide +kernel
theorem g4_32 : ∀ c d : Fin 4, P ![(3 : Fin 4), 2, c, d] := by decide +kernel
theorem g4_33 : ∀ c d : Fin 4, P ![(3 : Fin 4), 3, c, d] := by decide +kernel

theorem good4 (r : Fin 4 → Fin 4) : P r := by
  have h : r = ![r 0, r 1, r 2, r 3] := by
    funext i
    match i with
    | 0 => rfl
    | 1 => rfl
    | 2 => rfl
    | 3 => rfl
  rw [h]
  generalize r 0 = a, r 1 = b, r 2 = c, r 3 = d
  match a, b with
  | 0, 0 => exact g4_00 c d
  | 0, 1 => exact g4_01 c d
  | 0, 2 => exact g4_02 c d
  | 0, 3 => exact g4_03 c d
  | 1, 0 => exact g4_10 c d
  | 1, 1 => exact g4_11 c d
  | 1, 2 => exact g4_12 c d
  | 1, 3 => exact g4_13 c d
  | 2, 0 => exact g4_20 c d
  | 2, 1 => exact g4_21 c d
  | 2, 2 => exact g4_22 c d
  | 2, 3 => exact g4_23 c d
  | 3, 0 => exact g4_30 c d
  | 3, 1 => exact g4_31 c d
  | 3, 2 => exact g4_32 c d
  | 3, 3 => exact g4_33 c d

end KBal
