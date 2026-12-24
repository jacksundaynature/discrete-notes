import Subtr035.Bands

/-!
# The signs that a particle finds (a restatement of Lemma 4 of AMR-2026-041)

AMR-2026-041 is `papers/subtraction-games-a-ka-c-preperiod/paper.md` in `discrete-notes`; see its Section 2.
For the particle that is in the column `x` in turn `t`:
* `org t x`: its column in turn 0; `ptyp`: the type `P` of Lemma 7 of AMR-2026-035; `lif m P`: its initial life;
* `sgH t x`: the number of signs `+1` that it left in the turns `0, …, t`;
* `sgG t x`: the number of signs `+1` that it found in the turns `1, …, t`.
The particle found in the column `x` in turn `t+1` what the particle in `x` in turn `t` had left, so
`sgG (t+1) x = sgH t x`.
-/

namespace Subtr035

def org (a s : ℤ) : ℕ → ℤ → ℤ
  | 0, x => x
  | t + 1, x => org a s t (prv a s x)

/-- The type `P` in turn 0, in coordinates in which the input starts at 0. -/
def ptyp (m e s x : ℤ) : ℤ := (2 * m - dly e s x) % (2 * m + 1)

/-- The initial life: `q` for `P = 2q` (class S), `m - 1 - q` for `P = 2q + 1` (class O). -/
def lif (m P : ℤ) : ℤ := if P % 2 = 1 then m - 1 - P / 2 else P / 2

def sgH (m a e s : ℤ) : ℕ → ℤ → ℤ
  | 0, x => if (run m a e s 0 x).sg = 1 then 1 else 0
  | t + 1, x => sgH m a e s t (prv a s x) + if (run m a e s (t + 1) x).sg = 1 then 1 else 0

def sgG (m a e s : ℤ) : ℕ → ℤ → ℤ
  | 0, _ => 0
  | t + 1, x => sgH m a e s t x

/-- The state of a particle of class O with the initial life `l` that has found `G` signs `+1`. -/
def stO (l G : ℤ) : St := if G < l then .O (l - G) else .zero

/-- The state of a particle of class S with the initial life `l` that has found `F` signs `-1` in `t` turns. -/
def stS (m l F t : ℤ) : St :=
  if F < l then .S (m + 1 - l + F) (min m (m + 1 - l + t) - (m + 1 - l + F)) else .zero

theorem sgG_succ (m a e s : ℤ) (t : ℕ) (x : ℤ) :
    sgG m a e s (t + 1) x = sgG m a e s t (prv a s x) + if (run m a e s t x).sg = 1 then 1 else 0 := by
  cases t with
  | zero => simp only [sgG, sgH]; ring
  | succ t => rfl

theorem ptyp_bd {m e s x : ℤ} (hm : 2 ≤ m) : 0 ≤ ptyp m e s x ∧ ptyp m e s x ≤ 2 * m := by
  unfold ptyp
  have h1 := Int.emod_nonneg (2 * m - dly e s x) (show 2 * m + 1 ≠ 0 by omega)
  have h2 := Int.emod_lt_of_pos (2 * m - dly e s x) (show 0 < 2 * m + 1 by omega)
  omega

/-- A restatement of Lemma 4 of AMR-2026-041, with the states: everything about a particle is a function of its class,
its initial life and the number of signs `+1` that it has found. -/
theorem lemmaA {m a e s : ℤ} (hm : 2 ≤ m) (hs : 0 ≤ s) (hs' : s < a) : ∀ (t : ℕ) (x : ℤ), 0 ≤ x → x < a →
    (0 ≤ sgG m a e s t x ∧ sgG m a e s t x ≤ t) ∧
    (ptyp m e s (org a s t x) % 2 = 1 →
      (run m a e s t x).st = stO (lif m (ptyp m e s (org a s t x))) (sgG m a e s t x) ∧
      sgH m a e s t x = max 0 (sgG m a e s t x - lif m (ptyp m e s (org a s t x)))) ∧
    (ptyp m e s (org a s t x) % 2 = 0 →
      (run m a e s t x).st = stS m (lif m (ptyp m e s (org a s t x))) (t - sgG m a e s t x) t ∧
      sgH m a e s t x = min ((t : ℤ) + 1) (sgG m a e s t x + lif m (ptyp m e s (org a s t x)) + 1)) := by
  intro t
  induction t with
  | zero =>
    intro x h0 h1
    obtain ⟨b0, b1⟩ := ptyp_bd (m := m) (e := e) (s := s) (x := x) hm
    simp only [org, sgG, sgH, run]
    change _ ∧ (_ → startSt m (ptyp m e s x) = _ ∧ (if startSg (ptyp m e s x) = 1 then (1 : ℤ) else 0) = _) ∧
      (_ → startSt m (ptyp m e s x) = _ ∧ (if startSg (ptyp m e s x) = 1 then (1 : ℤ) else 0) = _)
    generalize ptyp m e s x = P at *
    refine ⟨by simp, fun h => ⟨?_, ?_⟩, fun h => ⟨?_, ?_⟩⟩
    · unfold startSt stO lif
      split_ifs <;> first | rfl | (exfalso; omega) | (congr 1; omega)
    · unfold startSg lif; simp only [h, if_true]; norm_num; omega
    · unfold startSt stS lif
      push_cast
      split_ifs <;> first | rfl | (exfalso; omega) | (congr 1 <;> omega)
    · unfold startSg lif; simp only [h]; norm_num; omega
  | succ t ih =>
    intro x h0 h1
    obtain ⟨p0, p1⟩ := prv_mem hs hs' h0 h1
    obtain ⟨b0, b1⟩ := ptyp_bd (m := m) (e := e) (s := s) (x := org a s t (prv a s x)) hm
    obtain ⟨-, hε, -⟩ := run_inv (e := e) hm hs hs' t x h0 h1
    obtain ⟨⟨g0, g1⟩, iO, iS⟩ := ih (prv a s x) p0 p1
    have hG := sgG_succ m a e s t x
    have hH : sgH m a e s (t + 1) x = sgH m a e s t (prv a s x) +
      if change (run m a e s t x).sg (run m a e s t (prv a s x)).st = 1 then 1 else 0 := rfl
    have hst : (run m a e s (t + 1) x).st = next m (run m a e s t x).sg (run m a e s t (prv a s x)).st := rfl
    have horg : org a s (t + 1) x = org a s t (prv a s x) := rfl
    rw [hH, hst, horg, hG]
    generalize ptyp m e s (org a s t (prv a s x)) = P at *
    generalize sgG m a e s t (prv a s x) = G at *
    generalize sgH m a e s t (prv a s x) = H at *
    generalize (run m a e s t (prv a s x)).st = X at *
    generalize (run m a e s t x).sg = ε at *
    push_cast
    refine ⟨by split_ifs <;> omega, fun h => ?_, fun h => ?_⟩
    · obtain ⟨rfl, rfl⟩ := iO h
      have hl : 0 ≤ lif m P := by unfold lif; split_ifs <;> omega
      generalize lif m P = l at *
      unfold stO
      rcases hε with rfl | rfl <;> by_cases hc : G < l
      · simp only [if_pos hc, next, change, if_true, show (-1 : ℤ) ≠ 1 by decide, if_false]
        refine ⟨?_, by omega⟩
        split_ifs <;> first | rfl | (exfalso; omega) | (congr 1; omega)
      · simp only [if_neg hc, next, change, if_true]
        exact ⟨by rw [if_neg (by omega)], by omega⟩
      · simp only [if_pos hc, next, change, show (-1 : ℤ) ≠ 1 by decide, if_false]
        exact ⟨by rw [if_pos (by omega)]; congr 1; omega, by omega⟩
      · simp only [if_neg hc, next, change, show (-1 : ℤ) ≠ 1 by decide, if_false]
        exact ⟨by rw [if_neg (by omega)], by omega⟩
    · obtain ⟨rfl, rfl⟩ := iS h
      have hl : 0 ≤ lif m P ∧ lif m P ≤ m := by unfold lif; split_ifs <;> omega
      generalize lif m P = l at *
      unfold stS
      rcases hε with rfl | rfl <;> by_cases hc : t - G < l
      · simp only [if_pos hc, next, change, if_true]
        refine ⟨?_, by omega⟩
        rw [if_pos (by omega)]; congr 1 <;> omega
      · simp only [if_neg hc, next, change, if_true]
        exact ⟨by rw [if_neg (by omega)], by omega⟩
      · simp only [if_pos hc, next, change, show (-1 : ℤ) ≠ 1 by decide, if_false, if_true]
        refine ⟨?_, by omega⟩
        split_ifs <;> first | rfl | (exfalso; omega) | (congr 1 <;> omega)
      · simp only [if_neg hc, next, change, show (-1 : ℤ) ≠ 1 by decide, if_false]
        exact ⟨by rw [if_neg (by omega)], by omega⟩

/-- The recursion (2) of AMR-2026-041, for a fixed column. -/
theorem lemmaA_rec {m a e s : ℤ} (hm : 2 ≤ m) (hs : 0 ≤ s) (hs' : s < a) (t : ℕ) {x : ℤ} (h0 : 0 ≤ x) (h1 : x < a) :
    sgG m a e s (t + 1) x =
      if ptyp m e s (org a s t x) % 2 = 1 then max 0 (sgG m a e s t x - lif m (ptyp m e s (org a s t x)))
      else min ((t : ℤ) + 1) (sgG m a e s t x + lif m (ptyp m e s (org a s t x)) + 1) := by
  obtain ⟨-, iO, iS⟩ := lemmaA (e := e) hm hs hs' t x h0 h1
  split_ifs with h
  · exact (iO h).2
  · exact (iS (by omega)).2

end Subtr035

#print axioms Subtr035.lemmaA
#print axioms Subtr035.lemmaA_rec
