import Subtr035.States

/-!
# Case analysis on rows

The value of each row at a place, and a tactic that splits and prunes with `omega`.
-/

namespace Subtr035

theorem T_spec (h x : ℤ) : (x = h ∧ T h x = 2) ∨ (x < h ∧ (x + h) % 2 = 0 ∧ T h x = 0) ∨
    (x < h ∧ (x + h) % 2 = 1 ∧ T h x = 1) ∨ (h < x ∧ (x + h) % 2 = 0 ∧ T h x = 1) ∨
    (h < x ∧ (x + h) % 2 = 1 ∧ T h x = 0) := by unfold T; split_ifs <;> omega

theorem rO_spec (i x : ℤ) : (x ≤ 2 * i ∧ x % 2 = 0 ∧ rO i x = 2) ∨ (x ≤ 2 * i ∧ x % 2 = 1 ∧ rO i x = 3) ∨
    (2 * i < x ∧ x % 2 = 0 ∧ rO i x = 1) ∨ (2 * i < x ∧ x % 2 = 1 ∧ rO i x = 0) := by
  unfold rO; split_ifs <;> omega

theorem rB_spec (m x : ℤ) : (x = 2 * m ∧ rB m x = 0) ∨ (x ≠ 2 * m ∧ x % 2 = 0 ∧ rB m x = 2) ∨
    (x ≠ 2 * m ∧ x % 2 = 1 ∧ rB m x = 3) := by unfold rB; split_ifs <;> omega

theorem rD_spec (x : ℤ) : (x = 0 ∧ rD x = 1) ∨ (x = 1 ∧ rD x = 3) ∨
    (x ≠ 0 ∧ x ≠ 1 ∧ x % 2 = 0 ∧ rD x = 0) ∨ (x ≠ 0 ∧ x ≠ 1 ∧ x % 2 = 1 ∧ rD x = 1) := by
  unfold rD; split_ifs <;> omega

theorem rA_spec (m i x : ℤ) : (x = 0 ∧ rA m i x = 2) ∨ (x ≠ 0 ∧ x = 2 * m ∧ rA m i x = 0) ∨
    (x ≠ 0 ∧ x ≠ 2 * m ∧ x ≤ 2 * i - 2 ∧ x % 2 = 0 ∧ rA m i x = 1) ∨
    (x ≠ 0 ∧ x ≠ 2 * m ∧ x ≤ 2 * i - 2 ∧ x % 2 = 1 ∧ rA m i x = 0) ∨
    (x ≠ 0 ∧ x ≠ 2 * m ∧ 2 * i - 2 < x ∧ x % 2 = 0 ∧ rA m i x = 3) ∨
    (x ≠ 0 ∧ x ≠ 2 * m ∧ 2 * i - 2 < x ∧ x % 2 = 1 ∧ rA m i x = 2) := by
  unfold rA; split_ifs <;> norm_num <;> omega

theorem rW_spec (m i u x : ℤ) : (x ≤ 2 * i - 2 ∧ x % 2 = 0 ∧ rW m i u x = 1) ∨
    (x ≤ 2 * i - 2 ∧ x % 2 = 1 ∧ rW m i u x = 0) ∨
    (2 * i - 2 < x ∧ x < 2 * (m - u) ∧ x % 2 = 0 ∧ rW m i u x = 3) ∨
    (2 * i - 2 < x ∧ x < 2 * (m - u) ∧ x % 2 = 1 ∧ rW m i u x = 2) ∨
    (2 * i - 2 < x ∧ 2 * (m - u) ≤ x ∧ x % 2 = 0 ∧ rW m i u x = 0) ∨
    (2 * i - 2 < x ∧ 2 * (m - u) ≤ x ∧ x % 2 = 1 ∧ rW m i u x = 1) := by
  unfold rW; split_ifs <;> norm_num <;> omega

open Lean Elab Tactic Meta in
/-- Take the first row value in the goal, split by its specification, drop the impossible cases. -/
elab "row1" : tactic => withMainContext do
  let t ← instantiateMVars (← getMainTarget)
  let ns : List (Name × Name × Nat) := [(``T, ``T_spec, 2), (``rO, ``rO_spec, 2), (``rB, ``rB_spec, 2),
    (``rD, ``rD_spec, 1), (``rA, ``rA_spec, 3), (``rW, ``rW_spec, 4)]
  let some e := t.find? (fun e => ns.any fun n => e.isAppOfArity n.1 n.2.2) | throwError "no row"
  let some n := ns.find? (fun n => e.isAppOfArity n.1 n.2.2) | throwError "no row"
  let p ← Term.exprToSyntax (mkAppN (mkConst n.2.1) e.getAppArgs)
  let s ← Term.exprToSyntax e
  evalTactic (← `(tactic| (have hs := $p; generalize $s = v at hs ⊢)))
  match n.2.2, n.1 with
  | 2, ``T => evalTactic (← `(tactic| rcases hs with hs | hs | hs | hs | hs))
  | 2, ``rO => evalTactic (← `(tactic| rcases hs with hs | hs | hs | hs))
  | 2, _ => evalTactic (← `(tactic| rcases hs with hs | hs | hs))
  | 1, _ => evalTactic (← `(tactic| rcases hs with hs | hs | hs | hs))
  | _, _ => evalTactic (← `(tactic| rcases hs with hs | hs | hs | hs | hs | hs))

/-- Resolve the rows of `cell`, then all row values, and finish with `omega`. -/
macro "cells" : tactic => `(tactic| (
  simp only [cell]
  repeat' (split <;> try (exfalso; omega))
  all_goals (repeat' (row1 <;> try (exfalso; omega)))
  all_goals (unfold Ok; omega)))

end Subtr035
