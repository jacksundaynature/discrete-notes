/-!
Leng and Roy, arXiv:2508.14194v1, Conjecture 1, for six agents and three rooms. No imports.
Agents a..f are 0..5, rooms 1,2,3 are 0,1,2.
-/
namespace SwapNotSP

abbrev Agent := Fin 6
abbrev Room := Fin 3
/-- An assignment lists the agent in each of six seats; seats `2r` and `2r+1` are room `r`. -/
abbrev Assignment := List Agent
/-- Binary room values. -/
abbrev RoomVal := Agent → Room → Bool

/-- Binary symmetric roommate values: the unordered pairs of value one. -/
def likes : List (Agent × Agent) := [(0,2), (0,5), (1,3), (2,3), (4,5)]
def h (x y : Agent) : Nat := if (x, y) ∈ likes ∨ (y, x) ∈ likes then 1 else 0

def seat (μ : Assignment) (x : Agent) : Nat := μ.idxOf x
def room (μ : Assignment) (x : Agent) : Nat := seat μ x / 2
def mate (μ : Assignment) (x : Agent) : Agent :=
  μ.getD (if seat μ x % 2 = 0 then seat μ x + 1 else seat μ x - 1) x
def util (v : RoomVal) (μ : Assignment) (x : Agent) : Nat :=
  h x (mate μ x) + (if (List.finRange 3).any (fun r => r.val == room μ x && v x r) then 1 else 0)

/-- Exchange the places of `x` and `y`. -/
def swap (μ : Assignment) (x y : Agent) : Assignment :=
  μ.map (fun z => if z = x then y else if z = y then x else z)

/-- The allowed swaps (each unordered pair once): different rooms, both strictly better off. -/
def allowed (v : RoomVal) (μ : Assignment) : List (Agent × Agent) :=
  ((List.finRange 6).flatMap fun x => (List.finRange 6).map fun y => (x, y)).filter fun p =>
    decide (p.1 < p.2 ∧ room μ p.1 ≠ room μ p.2 ∧
      util v μ p.1 < util v (swap μ p.1 p.2) p.1 ∧ util v μ p.2 < util v (swap μ p.1 p.2) p.2)

/-- A selection rule. It may look at the reported values and the whole history. -/
structure Rule where
  pick : RoomVal → List Assignment → List (Agent × Agent) → Agent × Agent
  mem : ∀ v hist l, l ≠ [] → pick v hist l ∈ l

/-- A rule exists, so the statements below are not vacuous. -/
def firstRule : Rule where
  pick _ _ l := l.headD (0, 0)
  mem _ _ l hl := by cases l with
    | nil => exact absurd rfl hl
    | cons a t => exact List.mem_cons_self

/-- The swapping algorithm with a bound on the number of rounds; `none` if the bound is reached. -/
def run (F : Rule) (v : RoomVal) : Nat → List Assignment → Assignment → Option Assignment
  | 0, _, _ => none
  | n+1, hist, μ =>
    if allowed v μ = [] then some μ
    else
      let p := F.pick v (μ :: hist) (allowed v μ)
      run F v n (μ :: hist) (swap μ p.1 p.2)

theorem run_stop (F : Rule) (v : RoomVal) (n hist μ) (e : allowed v μ = []) :
    run F v (n+1) hist μ = some μ := by
  simp [run, e]

/-- With exactly one allowed swap, every rule performs it. -/
theorem run_step (F : Rule) (v : RoomVal) (n hist μ) (p : Agent × Agent) (e : allowed v μ = [p]) :
    run F v (n+1) hist μ = run F v n (μ :: hist) (swap μ p.1 p.2) := by
  have hp : F.pick v (μ :: hist) [p] = p :=
    List.mem_singleton.mp (F.mem _ _ _ (List.cons_ne_nil _ _))
  simp [run, e, hp]

def init : Assignment := [0,1,2,3,4,5]

def truth : RoomVal := fun x r =>
  match x.val with
  | 0 => r.val == 1
  | 1 => r.val == 2
  | 2 => false
  | 3 => r.val == 2
  | 4 => true
  | _ => r.val == 0

/-- Agent `e` reports value zero for room 3; nothing else changes. -/
def lie : RoomVal := fun x r => if x = 4 ∧ r = 2 then false else truth x r

theorem lie_only_e : ∀ x, x ≠ (4 : Agent) → ∀ r, lie x r = truth x r := by
  intro x hx r
  simp [lie, hx]

theorem run_truth (F : Rule) : run F truth 10 [] init = some [0,5,2,3,4,1] := by
  rw [run_step F truth 9 _ _ (1,5) (by decide)]
  rw [run_stop F truth 8 _ _ (by decide)]
  decide

theorem run_lie (F : Rule) : run F lie 10 [] init = some [4,5,2,0,3,1] := by
  rw [run_step F lie 9 _ _ (1,5) (by decide)]
  rw [run_step F lie 8 _ _ (3,4) (by decide)]
  rw [run_step F lie 7 _ _ (0,4) (by decide)]
  rw [run_stop F lie 6 _ _ (by decide)]
  decide

/-- Under every selection rule both runs terminate and agent `e` gains, by its true values. -/
theorem not_strategy_proof (F : Rule) :
    ∃ μ μ', run F truth 10 [] init = some μ ∧ run F lie 10 [] init = some μ' ∧
      util truth μ 4 < util truth μ' 4 :=
  ⟨_, _, run_truth F, run_lie F, by decide⟩

theorem true_utilities :
    util truth [0,5,2,3,4,1] 4 = 1 ∧ util truth [4,5,2,0,3,1] 4 = 2 := by decide

/-- Control: after the first swap, at af|cd|eb, the true values allow no further swap. -/
theorem control_truth_stops : allowed truth [0,5,2,3,4,1] = [] ∧ allowed lie [0,5,2,3,4,1] = [(3,4)] := by decide

end SwapNotSP

#print axioms SwapNotSP.not_strategy_proof
#print axioms SwapNotSP.lie_only_e
#print axioms SwapNotSP.control_truth_stops
