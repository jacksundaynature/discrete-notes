import Mathlib.Combinatorics.SimpleGraph.Finite
import Mathlib.Data.Finset.SymmDiff
import Mathlib.Data.Finset.Card
import Mathlib.Order.Interval.Finset.Nat

/-! # Lemma 1 on every locally finite simple graph -/

namespace ErrLD
namespace Graph

open Finset
open scoped symmDiff

variable {V : Type*} [DecidableEq V] (G : SimpleGraph V) [G.LocallyFinite] [DecidableRel G.Adj]

/-- the detectors among `s` -/
def det (S : V → Bool) (s : Finset V) : Finset V := s.filter (fun w => S w = true)

/-- condition i -/
def CondI (S : V → Bool) : Prop := ∀ v, 3 ≤ (det S (insert v (G.neighborFinset v))).card

/-- condition ii -/
def CondII (S : V → Bool) : Prop := ∀ u v, u ≠ v →
  3 - (det S {u, v}).card
    ≤ ((det S (G.neighborFinset u) ∆ det S (G.neighborFinset v)) \ {u, v}).card

/-- what the detector at `w` should report; `none` means that there is no intruder -/
def tau : Option V → V → Fin 3
  | none, _ => 0
  | some v, w => if w = v then 2 else if G.Adj v w then 1 else 0

/-- the reports `r` are those of `x`, with at most one detector wrong -/
def Near (S : V → Bool) (r : V → Fin 3) (x : Option V) : Prop :=
  ∃ w₀ : Option V, ∀ w, S w = true → some w ≠ w₀ → r w = tau G x w

/-- the position of the intruder, or its absence, is determined by the reports -/
def Correcting (S : V → Bool) : Prop := ∀ r x y, Near G S r x → Near G S r y → x = y

def cl : Option V → Finset V
  | none => ∅
  | some v => insert v (G.neighborFinset v)

lemma tau_eq_zero (x : Option V) (w : V) (h : w ∉ cl G x) : tau G x w = 0 := by
  cases x with
  | none => rfl
  | some v =>
    simp only [cl, mem_insert, not_or, SimpleGraph.mem_neighborFinset] at h
    simp [tau, h.1, h.2]

/-- the detectors whose correct reports differ -/
def diff (S : V → Bool) (x y : Option V) : Finset V :=
  (det S (cl G x ∪ cl G y)).filter (fun w => tau G x w ≠ tau G y w)

lemma mem_diff (S : V → Bool) (x y : Option V) (w : V) :
    w ∈ diff G S x y ↔ S w = true ∧ tau G x w ≠ tau G y w := by
  simp only [diff, det, mem_filter, mem_union]
  refine ⟨fun h => ⟨h.1.2, h.2⟩, fun h => ⟨⟨?_, h.1⟩, h.2⟩⟩
  by_contra hc
  rw [not_or] at hc
  exact h.2 (by rw [tau_eq_zero G x w hc.1, tau_eq_zero G y w hc.2])

lemma correcting_iff_diff (S : V → Bool) :
    Correcting G S ↔ ∀ x y, x ≠ y → 3 ≤ (diff G S x y).card := by
  constructor
  · intro h x y hxy
    by_contra hc
    have h2 : (diff G S x y).card ≤ 2 := by omega
    have : ∃ w₀ w₁ : Option V, ∀ w ∈ diff G S x y, some w = w₀ ∨ some w = w₁ := by
      rcases (diff G S x y).eq_empty_or_nonempty with he | ⟨w₀, hw₀⟩
      · exact ⟨none, none, by simp [he]⟩
      have h1 : ((diff G S x y).erase w₀).card ≤ 1 := by
        rw [card_erase_of_mem hw₀]; omega
      rcases ((diff G S x y).erase w₀).eq_empty_or_nonempty with he | ⟨w₁, hw₁⟩
      · refine ⟨some w₀, some w₀, fun w hw => ?_⟩
        by_contra hne
        rw [not_or] at hne
        have : w ∈ (diff G S x y).erase w₀ := mem_erase.2 ⟨fun c => hne.1 (by rw [c]), hw⟩
        simp [he] at this
      · refine ⟨some w₀, some w₁, fun w hw => ?_⟩
        by_cases hw0 : w = w₀
        · exact Or.inl (by rw [hw0])
        · exact Or.inr (by rw [card_le_one.1 h1 w (mem_erase.2 ⟨hw0, hw⟩) w₁ hw₁])
    obtain ⟨w₀, w₁, hw⟩ := this
    apply hxy
    apply h (fun w => if some w = w₀ then tau G y w else tau G x w) x y
    · exact ⟨w₀, fun w _ hne => by simp [hne]⟩
    · refine ⟨w₁, fun w hS hne => ?_⟩
      by_cases h0 : some w = w₀
      · simp [h0]
      · simp only [h0, if_false]
        by_contra hd
        rcases hw w ((mem_diff G S x y w).2 ⟨hS, hd⟩) with h' | h'
        exacts [h0 h', hne h']
  · rintro h r x y ⟨w₀, h0⟩ ⟨w₁, h1⟩
    by_contra hxy
    have hsub : (diff G S x y).image some ⊆ {w₀, w₁} := by
      intro z hz
      obtain ⟨w, hw, rfl⟩ := mem_image.1 hz
      rw [mem_diff] at hw
      rw [mem_insert, mem_singleton]
      by_contra hc
      rw [not_or] at hc
      exact hw.2 ((h0 w hw.1 hc.1).symm.trans (h1 w hw.1 hc.2))
    have := (card_le_card hsub).trans card_le_two
    rw [card_image_of_injective _ (Option.some_injective V)] at this
    have := h x y hxy
    omega

lemma diff_none (S : V → Bool) (v : V) :
    diff G S (some v) none = det S (insert v (G.neighborFinset v)) := by
  ext w
  rw [mem_diff]
  simp only [det, mem_filter, mem_insert, tau, SimpleGraph.mem_neighborFinset]
  by_cases h1 : w = v
  · simp [h1]
  · by_cases h2 : G.Adj v w <;> simp [h1, h2]

/-- the vertices at which a detector distinguishes `u` and `v` -/
def sep (u v : V) : Finset V :=
  {u, v} ∪ ((G.neighborFinset u ∆ G.neighborFinset v) \ {u, v})

lemma diff_some (S : V → Bool) (u v : V) (huv : u ≠ v) :
    diff G S (some u) (some v) = det S (sep G u v) := by
  ext w
  rw [mem_diff]
  simp only [sep, det, mem_filter, mem_union, mem_insert, mem_singleton, mem_sdiff,
    mem_symmDiff, tau, SimpleGraph.mem_neighborFinset]
  rw [and_comm]
  refine and_congr_left' ?_
  by_cases h1 : w = u
  · subst h1
    by_cases h3 : G.Adj v w <;> simp [huv, h3]
  by_cases h2 : w = v
  · subst h2
    by_cases h3 : G.Adj u w <;> simp [Ne.symm huv, h3]
  by_cases h3 : G.Adj u w <;> by_cases h4 : G.Adj v w <;> simp [h1, h2, h3, h4]

omit [DecidableRel G.Adj] in
lemma card_det_sep (S : V → Bool) (u v : V) :
    (det S (sep G u v)).card = (det S {u, v}).card
      + ((det S (G.neighborFinset u) ∆ det S (G.neighborFinset v)) \ {u, v}).card := by
  have h1 : det S (sep G u v) = det S {u, v}
      ∪ ((det S (G.neighborFinset u) ∆ det S (G.neighborFinset v)) \ {u, v}) := by
    ext w
    simp only [sep, det, mem_filter, mem_union, mem_sdiff, mem_symmDiff]
    tauto
  rw [h1, card_union_of_disjoint]
  rw [Finset.disjoint_left]
  intro w hw hw'
  exact (mem_sdiff.1 hw').2 (mem_filter.1 hw).1

/-- **Lemma 1**: the definition by reports is equivalent to conditions i and ii -/
theorem correcting_iff (S : V → Bool) : Correcting G S ↔ CondI G S ∧ CondII G S := by
  rw [correcting_iff_diff]
  constructor
  · intro h
    refine ⟨fun v => ?_, fun u v huv => ?_⟩
    · have := h (some v) none (by simp)
      rwa [diff_none] at this
    · have := h (some u) (some v) (by simpa using huv)
      rw [diff_some G S u v huv, card_det_sep] at this
      omega
  · rintro ⟨h1, h2⟩ x y hxy
    have hsym : ∀ x y, diff G S x y = diff G S y x := by
      intro x y; ext w; simp only [mem_diff, ne_comm]
    cases x with
    | none =>
      cases y with
      | none => exact absurd rfl hxy
      | some v => rw [hsym, diff_none]; exact h1 v
    | some u =>
      cases y with
      | none => rw [diff_none]; exact h1 u
      | some v =>
        have huv : u ≠ v := by simpa using hxy
        rw [diff_some G S u v huv, card_det_sep]
        have := h2 u v huv
        omega

end Graph
end ErrLD

#print axioms ErrLD.Graph.correcting_iff
