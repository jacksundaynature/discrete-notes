import Mathlib
import Bars050T4.Cert45

/-!
# Theorem 4 of AMR-2026-050 for (4,5): the labels of a packing and the summation

"The paper" is AMR-2026-050, `papers/two-length-bar-packings/paper.md` in the repository `discrete-notes`. A cell is a
pair `(r, c)`: the row `r`, counted downwards, and the column `c`.

The definitions of the first section (from `Cell` to `square`) and the transposed packing with its three lemmas are copied
without change from `../BarPackings.lean`.

* `Good`: rules for a labelling of the plane (a label follows the label left of it; the types of three cells one below the
  other form a legal column). `Good.mem_alist`, `Good.mem_next`: the state at every position is one of the states allowed by
  the rules, and the next column is one of its steps. `Good.step1`, `Good.step2`: `f₁ ≥ 0` and `f₂ ≥ 0` at every position,
  from the checks of `Cert45.lean`.
* `sum_bound`: the summation in the proof of Theorem 4 (Section 6).
* `lab`, `ty`: the labels and types of the cells of a packing; `good_lab`: for a maximal packing they satisfy the rules;
  `ty_transpose`: the types of the transposed packing.
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Bars050

open Finset

/-! ## Definitions (copied from `BarPackings.lean` of the paper) -/

/-- Cells are pairs (row, column); rows are counted downwards. -/
abbrev Cell := ℤ × ℤ

/-- The horizontal bar of `a` cells whose first (left) cell is `p`. -/
def hbar (a : ℕ) (p : Cell) : Set Cell := {z | z.1 = p.1 ∧ p.2 ≤ z.2 ∧ z.2 < p.2 + a}

/-- The vertical bar of `b` cells whose top cell is `p`. -/
def vbar (b : ℕ) (p : Cell) : Set Cell := {z | z.2 = p.2 ∧ p.1 ≤ z.1 ∧ z.1 < p.1 + b}

/-- A packing: horizontal bars of `a` cells (given by their first cells) and vertical bars
of `b` cells (given by their top cells), pairwise disjoint. -/
structure Packing (a b : ℕ) where
  H : Set Cell
  V : Set Cell
  hh : ∀ p ∈ H, ∀ q ∈ H, p ≠ q → Disjoint (hbar a p) (hbar a q)
  vv : ∀ p ∈ V, ∀ q ∈ V, p ≠ q → Disjoint (vbar b p) (vbar b q)
  hv : ∀ p ∈ H, ∀ q ∈ V, Disjoint (hbar a p) (vbar b q)

namespace Packing

variable {a b : ℕ} (P : Packing a b)

/-- A cell is covered if it lies in one of the bars. -/
def covered (z : Cell) : Prop := (∃ p ∈ P.H, z ∈ hbar a p) ∨ (∃ p ∈ P.V, z ∈ vbar b p)

/-- Maximal: no horizontal and no vertical bar can be added, that is, every possible bar
contains a covered cell. -/
def IsMaximal : Prop :=
  (∀ p, ∃ z ∈ hbar a p, P.covered z) ∧ (∀ p, ∃ z ∈ vbar b p, P.covered z)

end Packing

/-- The square of `N × N` cells with the upper left corner `(r0, c0)`. -/
noncomputable def square (r0 c0 : ℤ) (N : ℕ) : Finset Cell := Ico r0 (r0 + N) ×ˢ Ico c0 (c0 + N)

section Transpose

variable {a b : ℕ}

/-- The transposed packing: rows and columns exchanged. -/
def Packing.transpose (P : Packing a b) : Packing b a where
  H := {p | p.swap ∈ P.V}
  V := {p | p.swap ∈ P.H}
  hh := fun p hp q hq hne => Set.disjoint_left.mpr fun z h1 h2 =>
    Set.disjoint_left.mp (P.vv _ hp _ hq (fun h => hne (Prod.swap_injective h)))
      (show z.swap ∈ vbar b p.swap from h1) (show z.swap ∈ vbar b q.swap from h2)
  vv := fun p hp q hq hne => Set.disjoint_left.mpr fun z h1 h2 =>
    Set.disjoint_left.mp (P.hh _ hp _ hq (fun h => hne (Prod.swap_injective h)))
      (show z.swap ∈ hbar a p.swap from h1) (show z.swap ∈ hbar a q.swap from h2)
  hv := fun p hp q hq => Set.disjoint_left.mpr fun z h1 h2 =>
    Set.disjoint_left.mp (P.hv _ hq _ hp)
      (show z.swap ∈ hbar a q.swap from h2) (show z.swap ∈ vbar b p.swap from h1)

lemma transpose_covered (P : Packing a b) (z : Cell) :
    P.transpose.covered z ↔ P.covered z.swap := by
  unfold Packing.covered
  constructor
  · rintro (⟨p, hp, h⟩ | ⟨p, hp, h⟩)
    · exact Or.inr ⟨p.swap, hp, h⟩
    · exact Or.inl ⟨p.swap, hp, h⟩
  · rintro (⟨p, hp, h⟩ | ⟨p, hp, h⟩)
    · exact Or.inr ⟨p.swap, by simpa [Packing.transpose] using hp, h⟩
    · exact Or.inl ⟨p.swap, by simpa [Packing.transpose] using hp, h⟩

lemma transpose_maximal (P : Packing a b) (hP : P.IsMaximal) : P.transpose.IsMaximal := by
  constructor
  · intro p
    obtain ⟨z, hz, hc⟩ := hP.2 p.swap
    exact ⟨z.swap, hz, (transpose_covered P _).mpr (by simpa using hc)⟩
  · intro p
    obtain ⟨z, hz, hc⟩ := hP.1 p.swap
    exact ⟨z.swap, hz, (transpose_covered P _).mpr (by simpa using hc)⟩

open Classical in
lemma transpose_count (P : Packing a b) (r0 c0 : ℤ) (N : ℕ) :
    #((square r0 c0 N).filter P.transpose.covered) = #((square c0 r0 N).filter P.covered) := by
  refine card_nbij' Prod.swap Prod.swap ?_ ?_ (fun z _ => Prod.swap_swap z)
    (fun z _ => Prod.swap_swap z)
  · intro z hz
    simp only [coe_filter, square, mem_product, Set.mem_setOf_eq] at hz ⊢
    exact ⟨⟨hz.1.2, hz.1.1⟩, (transpose_covered P z).mp hz.2⟩
  · intro z hz
    simp only [coe_filter, square, mem_product, Set.mem_setOf_eq] at hz ⊢
    exact ⟨⟨hz.1.2, hz.1.1⟩, (transpose_covered P z.swap).mpr (by simpa using hz.2)⟩

end Transpose



/-! ## Labellings of the plane and the states of the strips -/

theorem after_lt {L x y : ℕ} (hL : L ≤ 10) (h : y ∈ after L x) : y < 23 := by
  unfold after at h
  split_ifs at h <;>
    simp only [Bool.and_eq_true, Nat.blt_eq, List.mem_cons, List.not_mem_nil, or_false] at * <;>
    omega

theorem typL_lt (L x : ℕ) : typL L x < 7 := by
  unfold typL; split_ifs <;> omega

/-- A labelling of the cells: `lab r c` is the label of the cell in row `r` and column `c`. The rules: a label
follows the label left of it, and the types of three cells one below the other form a legal column. -/
structure Good (Gd : G) (L : ℕ) (lab : ℤ → ℤ → ℕ) : Prop where
  row : ∀ r c, lab r (c + 1) ∈ after L (lab r c)
  col : ∀ r c, Gd.mem (key7 [typL L (lab r c), typL L (lab (r + 1) c), typL L (lab (r + 2) c)]) = true

/-- The labels of the column `c` in the rows `r, r+1, r+2`. -/
noncomputable def lcol (lab : ℤ → ℤ → ℕ) (r c : ℤ) : List ℕ := [lab r c, lab (r + 1) c, lab (r + 2) c]

theorem Good.lt {Gd : G} {L : ℕ} {lab : ℤ → ℤ → ℕ} (hg : Good Gd L lab) (hL : L ≤ 10) (r c : ℤ) : lab r c < 23 := by
  have := hg.row r (c - 1)
  rw [sub_add_cancel] at this
  exact after_lt hL this

theorem Good.left {Gd : G} {L : ℕ} {lab : ℤ → ℤ → ℕ} (hg : Good Gd L lab) (hL : L ≤ 10) (hR : RulesOK L) (r c : ℤ) :
    lab r c ∈ byT L (typL L (lab r c)) ∧ typL L (lab r (c - 1)) ∈ leftT (lab r c) := by
  have h := hg.row r (c - 1)
  rw [sub_add_cancel] at h
  have h' := hg.row r (c - 1 - 1)
  rw [sub_add_cancel] at h'
  exact hR _ (hg.lt hL r (c - 1 - 1)) _ h' _ h

/-- The state at row `r`, column `c` is one of the states allowed by the rules. -/
theorem Good.mem_alist {Gd : G} {L : ℕ} {lab : ℤ → ℤ → ℕ} (hg : Good Gd L lab) (hL : L ≤ 10) (hR : RulesOK L)
    (r c : ℤ) : ((lcol lab r (c - 1)).map (typL L), lcol lab r c) ∈ Alist Gd L 3 := by
  have h0 := hg.left hL hR r c
  have h1 := hg.left hL hR (r + 1) c
  have h2 := hg.left hL hR (r + 2) c
  unfold Alist
  refine List.mem_flatMap.2 ⟨[typL L (lab r c), typL L (lab (r + 1) c), typL L (lab (r + 2) c)],
    List.mem_filter.2 ⟨List.mem_sections.2 ?_, hg.col r c⟩,
    List.mem_flatMap.2 ⟨lcol lab r c, List.mem_sections.2 ?_,
      List.mem_map.2 ⟨(lcol lab r (c - 1)).map (typL L), List.mem_filter.2 ⟨List.mem_sections.2 ?_, hg.col r (c - 1)⟩,
        rfl⟩⟩⟩
  · exact List.Forall₂.cons (List.mem_range.2 (typL_lt _ _)) (List.Forall₂.cons (List.mem_range.2 (typL_lt _ _))
      (List.Forall₂.cons (List.mem_range.2 (typL_lt _ _)) List.Forall₂.nil))
  · exact List.Forall₂.cons h0.1 (List.Forall₂.cons h1.1 (List.Forall₂.cons h2.1 List.Forall₂.nil))
  · exact List.Forall₂.cons h0.2 (List.Forall₂.cons h1.2 (List.Forall₂.cons h2.2 List.Forall₂.nil))

/-- The column `c + 1` is one of the next columns of the state at column `c`. -/
theorem Good.mem_next {Gd : G} {L : ℕ} {lab : ℤ → ℤ → ℕ} (hg : Good Gd L lab) (r c : ℤ) :
    lcol lab r (c + 1) ∈ next Gd L (lcol lab r c) :=
  List.mem_filter.2 ⟨List.mem_sections.2 (List.Forall₂.cons (hg.row r c) (List.Forall₂.cons (hg.row (r + 1) c)
    (List.Forall₂.cons (hg.row (r + 2) c) List.Forall₂.nil))), hg.col r (c + 1)⟩

theorem mem_flat {SG : List (List ℕ × List (List ℕ))} {p cur : List ℕ} (h : (p, cur) ∈ flat SG) :
    ∃ g ∈ SG, g.1 = cur ∧ p ∈ g.2 := by
  simp only [flat, List.mem_flatMap, List.mem_map, Prod.mk.injEq] at h
  obtain ⟨g, hg, q, hq, rfl, rfl⟩ := h
  exact ⟨g, hg, rfl, hq⟩

theorem chk1_spec {F Phi : T} {L h D P Q : ℕ} {cur : List ℕ} {ns : List (List ℕ)} {p : List ℕ}
    (H : chk1 F Phi L h D P Q cur ns p = true) {n : List ℕ} (hn : n ∈ ns) :
    ∃ v v', F.find (skey h p cur) = some v ∧ F.find (skey h (cur.map (typL L)) n) = some v' ∧
      0 ≤ (D : ℤ) * (Q * cov (cur.map (typL L)) - h * P) + v - v'
        - phiSum Phi p (cur.map (typL L)) (n.map (typL L)) h := by
  unfold chk1 at H
  cases e : F.find (skey h p cur) with
  | none => rw [e] at H; exact absurd H (by simp)
  | some v =>
    rw [e] at H
    have H2 := List.all_eq_true.1 H n hn
    cases e' : F.find (skey h (cur.map (typL L)) n) with
    | none => rw [e'] at H2; exact absurd H2 (by simp)
    | some v' =>
      rw [e'] at H2
      exact ⟨v, v', rfl, rfl, of_decide_eq_true H2⟩

theorem chk2_spec {F Phi : T} {L h : ℕ} {cur : List ℕ} {ns : List (List ℕ)} {p : List ℕ}
    (H : chk2 F Phi L h cur ns p = true) {n : List ℕ} (hn : n ∈ ns) :
    ∃ v v', F.find (skey h p cur) = some v ∧ F.find (skey h (cur.map (typL L)) n) = some v' ∧
      0 ≤ v - v' + phiSumTr Phi p (cur.map (typL L)) (n.map (typL L)) h := by
  unfold chk2 at H
  cases e : F.find (skey h p cur) with
  | none => rw [e] at H; exact absurd H (by simp)
  | some v =>
    rw [e] at H
    have H2 := List.all_eq_true.1 H n hn
    cases e' : F.find (skey h (cur.map (typL L)) n) with
    | none => rw [e'] at H2; exact absurd H2 (by simp)
    | some v' =>
      rw [e'] at H2
      exact ⟨v, v', rfl, rfl, of_decide_eq_true H2⟩

/-- The value of the table at the state of row `r`, column `c`. -/
noncomputable def Fv (F : T) (L : ℕ) (lab : ℤ → ℤ → ℕ) (r c : ℤ) : ℤ :=
  (F.find (skey 3 ((lcol lab r (c - 1)).map (typL L)) (lcol lab r c))).getD 0

/-- The types of the 3 × 3 cells with the upper middle cell `(r, c)`, row by row. -/
noncomputable def pat3 (ty : ℤ → ℤ → ℕ) (r c : ℤ) : List ℕ :=
  [ty r (c - 1), ty r c, ty r (c + 1), ty (r + 1) (c - 1), ty (r + 1) c, ty (r + 1) (c + 1),
    ty (r + 2) (c - 1), ty (r + 2) c, ty (r + 2) (c + 1)]

theorem pat_lcol (L : ℕ) (lab : ℤ → ℤ → ℕ) (r c : ℤ) :
    pat ((lcol lab r (c - 1)).map (typL L)) ((lcol lab r c).map (typL L)) ((lcol lab r (c + 1)).map (typL L)) 0 =
      pat3 (fun r c => typL L (lab r c)) r c := by
  simp [pat, lcol, pat3]

theorem cov_lcol (L : ℕ) (lab : ℤ → ℤ → ℕ) (r c : ℤ) :
    cov ((lcol lab r c).map (typL L)) = (if typL L (lab r c) ≠ 0 then 1 else 0) +
      (if typL L (lab (r + 1) c) ≠ 0 then 1 else 0) + (if typL L (lab (r + 2) c) ≠ 0 then 1 else 0) := by
  simp only [cov, lcol, List.map_cons, List.map_nil, List.filter_cons, List.filter_nil]
  split_ifs <;> simp_all

theorem phiSum3 (Phi : T) (p c t : List ℕ) : phiSum Phi p c t 3 = phiAt Phi (pat p c t 0) := by
  simp [phiSum]

theorem phiSumTr3 (Phi : T) (p c t : List ℕ) : phiSumTr Phi p c t 3 = phiAt Phi (trPat (pat p c t 0)) := by
  simp [phiSumTr]

/-- The inequality of the first kind at every position. -/
theorem Good.step1 {Gd : G} {L : ℕ} {lab : ℤ → ℤ → ℕ} (hg : Good Gd L lab) (hL : L ≤ 10) (hR : RulesOK L)
    {F Phi : T} {D P Q : ℕ} {SG : List (List ℕ × List (List ℕ))} (hA : Alist Gd L 3 = flat SG)
    (hC : ∀ g ∈ SG, ∀ p ∈ g.2, chk1 F Phi L 3 D P Q g.1 (next Gd L g.1) p = true) (r c : ℤ) :
    0 ≤ (D : ℤ) * (Q * cov ((lcol lab r c).map (typL L)) - 3 * P) + Fv F L lab r c - Fv F L lab r (c + 1)
      - phiAt Phi (pat3 (fun r c => typL L (lab r c)) r c) := by
  have hm := hg.mem_alist hL hR r c
  rw [hA] at hm
  obtain ⟨g, hgS, hcur, hp⟩ := mem_flat hm
  have H := hC g hgS _ hp
  rw [hcur] at H
  obtain ⟨v, v', e1, e2, hv⟩ := chk1_spec H (hg.mem_next r c)
  have f1 : Fv F L lab r c = v := by unfold Fv; rw [e1]; rfl
  have f2 : Fv F L lab r (c + 1) = v' := by unfold Fv; rw [add_sub_cancel_right, e2]; rfl
  rw [phiSum3, pat_lcol] at hv
  push_cast at hv
  rw [f1, f2]
  linarith

/-- The inequality of the second kind at every position. -/
theorem Good.step2 {Gd : G} {L : ℕ} {lab : ℤ → ℤ → ℕ} (hg : Good Gd L lab) (hL : L ≤ 10) (hR : RulesOK L)
    {F Phi : T} {SG : List (List ℕ × List (List ℕ))} (hA : Alist Gd L 3 = flat SG)
    (hC : ∀ g ∈ SG, ∀ p ∈ g.2, chk2 F Phi L 3 g.1 (next Gd L g.1) p = true) (r c : ℤ) :
    0 ≤ Fv F L lab r c - Fv F L lab r (c + 1) + phiAt Phi (trPat (pat3 (fun r c => typL L (lab r c)) r c)) := by
  have hm := hg.mem_alist hL hR r c
  rw [hA] at hm
  obtain ⟨g, hgS, hcur, hp⟩ := mem_flat hm
  have H := hC g hgS _ hp
  rw [hcur] at H
  obtain ⟨v, v', e1, e2, hv⟩ := chk2_spec H (hg.mem_next r c)
  have f1 : Fv F L lab r c = v := by unfold Fv; rw [e1]; rfl
  have f2 : Fv F L lab r (c + 1) = v' := by unfold Fv; rw [add_sub_cancel_right, e2]; rfl
  rw [phiSumTr3, pat_lcol] at hv
  rw [f1, f2]
  linarith


/-- The sum of `f` over the square of `N × N` cells with the upper left cell `(r0, c0)`. -/
def S (r0 c0 : ℤ) (N : ℕ) (f : ℤ → ℤ → ℤ) : ℤ := ∑ i ∈ range N, ∑ j ∈ range N, f (r0 + i) (c0 + j)

theorem sum_Ico_int (g : ℤ → ℤ) (a : ℤ) (N : ℕ) : ∑ x ∈ Ico a (a + N), g x = ∑ i ∈ range N, g (a + i) := by
  refine sum_nbij' (fun x => (x - a).toNat) (fun i => a + (i : ℕ)) ?_ ?_ ?_ ?_ ?_
  · intro x hx; rw [mem_Ico] at hx; exact mem_range.2 (by omega)
  · intro i hi; have := mem_range.1 hi; exact mem_Ico.2 (by omega)
  · intro x hx; rw [mem_Ico] at hx; omega
  · intro i _; simp
  · intro x hx; rw [mem_Ico] at hx; congr 1; omega

section Sums

variable {r0 c0 : ℤ} {N : ℕ}

theorem S_sum {ι : Type*} (s : Finset ι) (f : ι → ℤ → ℤ → ℤ) :
    S r0 c0 N (fun r c => ∑ k ∈ s, f k r c) = ∑ k ∈ s, S r0 c0 N (f k) := by
  simp only [S]
  exact (sum_congr rfl fun i _ => sum_comm).trans sum_comm

theorem S_add (f g : ℤ → ℤ → ℤ) : S r0 c0 N (fun r c => f r c + g r c) = S r0 c0 N f + S r0 c0 N g := by
  simp only [S, sum_add_distrib]

theorem S_sub (f g : ℤ → ℤ → ℤ) : S r0 c0 N (fun r c => f r c - g r c) = S r0 c0 N f - S r0 c0 N g := by
  simp only [S, sum_sub_distrib]

theorem S_mul (a : ℤ) (f : ℤ → ℤ → ℤ) : S r0 c0 N (fun r c => a * f r c) = a * S r0 c0 N f := by
  simp only [S, mul_sum]

theorem S_neg (f : ℤ → ℤ → ℤ) : S r0 c0 N (fun r c => - f r c) = - S r0 c0 N f := by
  simp only [S, sum_neg_distrib]

theorem S_const (a : ℤ) : S r0 c0 N (fun _ _ => a) = a * N * N := by
  simp only [S, sum_const, card_range, nsmul_eq_mul]; ring

theorem S_nonneg {f : ℤ → ℤ → ℤ} (h : ∀ r c, 0 ≤ f r c) : 0 ≤ S r0 c0 N f :=
  sum_nonneg fun _ _ => sum_nonneg fun _ _ => h _ _

/-- Summing `f` with the two coordinates exchanged over the reflected square. -/
theorem S_swap (f : ℤ → ℤ → ℤ) : S c0 r0 N (fun r c => f c r) = S r0 c0 N f := by
  simp only [S]; exact sum_comm

theorem tele (g : ℤ → ℤ) (a : ℤ) (N : ℕ) : ∑ i ∈ range N, (g (a + i + 1) - g (a + i)) = g (a + N) - g a := by
  induction N with
  | zero => simp
  | succ n ih => rw [sum_range_succ, ih]; push_cast; ring_nf

theorem abs_sum_bound {s : Finset ℕ} {u v : ℕ → ℤ} {M : ℤ} (hu : ∀ i, |u i| ≤ M) (hv : ∀ i, |v i| ≤ M) :
    |∑ i ∈ s, (u i - v i)| ≤ 2 * s.card * M := by
  calc |∑ i ∈ s, (u i - v i)| ≤ ∑ i ∈ s, |u i - v i| := abs_sum_le_sum_abs _ _
    _ ≤ ∑ _i ∈ s, 2 * M := sum_le_sum fun i _ => by
        have h1 := abs_le.1 (hu i); have h2 := abs_le.1 (hv i)
        exact abs_le.2 ⟨by linarith, by linarith⟩
    _ = 2 * s.card * M := by rw [sum_const, nsmul_eq_mul]; ring

/-- One step down changes a sum over a square by at most `2NM` (as in the proof of Theorem 4). -/
theorem S_down1 {f : ℤ → ℤ → ℤ} {M : ℤ} (hf : ∀ r c, |f r c| ≤ M) :
    |S r0 c0 N (fun r c => f (r + 1) c) - S r0 c0 N f| ≤ 2 * N * M := by
  have e : S r0 c0 N (fun r c => f (r + 1) c) - S r0 c0 N f = ∑ j ∈ range N, (f (r0 + N) (c0 + j) - f r0 (c0 + j)) := by
    unfold S
    rw [← sum_sub_distrib]
    simp_rw [← sum_sub_distrib]
    rw [sum_comm]
    exact sum_congr rfl fun j _ => tele (fun r => f r (c0 + j)) r0 N
  rw [e]
  have := abs_sum_bound (s := range N) (u := fun j : ℕ => f (r0 + N) (c0 + j)) (v := fun j : ℕ => f r0 (c0 + j))
    (fun _ => hf _ _) (fun _ => hf _ _)
  simpa using this

/-- One step to the right changes a sum over a square by at most `2NM` (as in the proof of Theorem 4). -/
theorem S_right1 {f : ℤ → ℤ → ℤ} {M : ℤ} (hf : ∀ r c, |f r c| ≤ M) :
    |S r0 c0 N (fun r c => f r (c + 1)) - S r0 c0 N f| ≤ 2 * N * M := by
  have e : S r0 c0 N (fun r c => f r (c + 1)) - S r0 c0 N f = ∑ i ∈ range N, (f (r0 + i) (c0 + N) - f (r0 + i) c0) := by
    unfold S
    rw [← sum_sub_distrib]
    exact sum_congr rfl fun i _ => by rw [← sum_sub_distrib]; exact tele (fun c => f (r0 + i) c) c0 N
  rw [e]
  have := abs_sum_bound (s := range N) (u := fun i : ℕ => f (r0 + i) (c0 + N)) (v := fun i : ℕ => f (r0 + i) c0)
    (fun _ => hf _ _) (fun _ => hf _ _)
  simpa using this

theorem S_down {f : ℤ → ℤ → ℤ} {M : ℤ} (hf : ∀ r c, |f r c| ≤ M) (k : ℕ) :
    |S r0 c0 N (fun r c => f (r + k) c) - S r0 c0 N f| ≤ 2 * k * N * M := by
  induction k with
  | zero => simp
  | succ k ih =>
    have h1 := S_down1 (r0 := r0) (c0 := c0) (N := N) (f := fun r c => f (r + k) c) (fun r c => hf _ _)
    have e : (fun r c => f (r + ((k + 1 : ℕ) : ℤ)) c) = (fun r c => (fun r c => f (r + k) c) (r + 1) c) := by
      funext r c; simp only; congr 1; push_cast; ring
    rw [e]
    have := abs_sub_le (S r0 c0 N (fun r c => (fun r c => f (r + k) c) (r + 1) c)) (S r0 c0 N (fun r c => f (r + k) c))
      (S r0 c0 N f)
    push_cast; linarith

theorem S_right {f : ℤ → ℤ → ℤ} {M : ℤ} (hf : ∀ r c, |f r c| ≤ M) (l : ℕ) :
    |S r0 c0 N (fun r c => f r (c + l)) - S r0 c0 N f| ≤ 2 * l * N * M := by
  induction l with
  | zero => simp
  | succ l ih =>
    have h1 := S_right1 (r0 := r0) (c0 := c0) (N := N) (f := fun r c => f r (c + l)) (fun r c => hf _ _)
    have e : (fun r c => f r (c + ((l + 1 : ℕ) : ℤ))) = (fun r c => (fun r c => f r (c + l)) r (c + 1)) := by
      funext r c; simp only; congr 1; push_cast; ring
    rw [e]
    have := abs_sub_le (S r0 c0 N (fun r c => (fun r c => f r (c + l)) r (c + 1))) (S r0 c0 N (fun r c => f r (c + l)))
      (S r0 c0 N f)
    push_cast; linarith

theorem S_shift {f : ℤ → ℤ → ℤ} {M : ℤ} (hf : ∀ r c, |f r c| ≤ M) (k l : ℕ) :
    |S r0 c0 N (fun r c => f (r + k) (c + l)) - S r0 c0 N f| ≤ 2 * (k + l) * N * M := by
  have h1 := S_right (r0 := r0) (c0 := c0) (N := N) (f := fun r c => f (r + k) c) (fun r c => hf _ _) l
  have h2 := S_down (r0 := r0) (c0 := c0) (N := N) hf k
  have := abs_sub_le (S r0 c0 N (fun r c => f (r + k) (c + l))) (S r0 c0 N (fun r c => f (r + k) c)) (S r0 c0 N f)
  linarith
theorem S_congr {f g : ℤ → ℤ → ℤ} (h : ∀ r c, f r c = g r c) : S r0 c0 N f = S r0 c0 N g := by
  simp only [S, h]

/-- The sum of a difference along the rows. -/
theorem S_tele (g : ℤ → ℤ → ℤ) :
    S r0 c0 N (fun r c => g r c - g r (c + 1)) = ∑ i ∈ range N, (g (r0 + i) c0 - g (r0 + i) (c0 + N)) := by
  unfold S
  refine sum_congr rfl fun i _ => ?_
  have := tele (fun c => g (r0 + i) c) c0 N
  rw [← neg_sub, ← this, ← sum_neg_distrib]
  refine sum_congr rfl fun j _ => ?_
  simp only [neg_sub]

theorem S_tele_le (g : ℤ → ℤ → ℤ) {lo hi : ℤ} (hg : ∀ r c, lo ≤ g r c ∧ g r c ≤ hi) :
    S r0 c0 N (fun r c => g r c - g r (c + 1)) ≤ N * (hi - lo) := by
  rw [S_tele]
  calc ∑ i ∈ range N, (g (r0 + i) c0 - g (r0 + i) (c0 + N)) ≤ ∑ _i ∈ range N, (hi - lo) :=
        sum_le_sum fun i _ => by have := hg (r0 + i) c0; have := hg (r0 + i) (c0 + N); linarith
    _ = N * (hi - lo) := by rw [sum_const, card_range, nsmul_eq_mul]

/-- The sums of both kinds together (the proof of Theorem 4). `I` is the indicator of the covered cells, `A` the
value of `φ` at the pattern with the upper middle cell `(r, c)`, `F1v` and `F2v` the values of the tables along
the strips of the packing and of the transposed packing. -/
theorem sum_bound (I A F1v F2v : ℤ → ℤ → ℤ) {D Q P lo1 hi1 lo2 hi2 M : ℤ} (hDQ : 0 ≤ D * Q)
    (h1 : ∀ r c, 0 ≤ D * (Q * (I r c + I (r + 1) c + I (r + 2) c) - 3 * P) + F1v r c - F1v r (c + 1) - A r c)
    (h2 : ∀ r c, 0 ≤ F2v r c - F2v r (c + 1) + A (c - 1) (r + 1))
    (hI : ∀ r c, |I r c| ≤ 1) (hA : ∀ r c, |A r c| ≤ M)
    (hF1 : ∀ r c, lo1 ≤ F1v r c ∧ F1v r c ≤ hi1) (hF2 : ∀ r c, lo2 ≤ F2v r c ∧ F2v r c ≤ hi2) :
    3 * D * P * N * N - N * ((hi1 - lo1) + (hi2 - lo2) + 4 * M + 6 * D * Q) ≤ 3 * D * Q * S r0 c0 N I := by
  -- the first kind, summed over the square
  have s1 := S_nonneg (r0 := r0) (c0 := c0) (N := N) h1
  have e1 : S r0 c0 N (fun r c => D * (Q * (I r c + I (r + 1) c + I (r + 2) c) - 3 * P) + F1v r c - F1v r (c + 1)
      - A r c) = D * Q * (S r0 c0 N I + S r0 c0 N (fun r c => I (r + 1) c) + S r0 c0 N (fun r c => I (r + 2) c))
      - 3 * D * P * N * N + S r0 c0 N (fun r c => F1v r c - F1v r (c + 1)) - S r0 c0 N A := by
    have : (fun r c => D * (Q * (I r c + I (r + 1) c + I (r + 2) c) - 3 * P) + F1v r c - F1v r (c + 1) - A r c) =
        fun r c => (D * Q) * I r c + (D * Q) * I (r + 1) c + (D * Q) * I (r + 2) c + (-(3 * D * P))
          + (F1v r c - F1v r (c + 1)) - A r c := by funext r c; ring
    rw [this, S_sub, S_add, S_add, S_add, S_add, S_mul, S_mul, S_mul, S_const]
    ring
  rw [e1] at s1
  -- the second kind, summed over the reflected square
  have s2 := S_nonneg (r0 := c0) (c0 := r0) (N := N) h2
  rw [S_add, S_swap (fun r c => A (r - 1) (c + 1))] at s2
  -- the bounds
  have t1 := S_tele_le (r0 := r0) (c0 := c0) (N := N) F1v hF1
  have t2 := S_tele_le (r0 := c0) (c0 := r0) (N := N) F2v hF2
  have d1 := S_down (r0 := r0) (c0 := c0) (N := N) hI 1
  have d2 := S_down (r0 := r0) (c0 := c0) (N := N) hI 2
  rw [S_congr (g := fun r c => I (r + 1) c) (fun r c => by push_cast; ring_nf)] at d1
  rw [S_congr (g := fun r c => I (r + 2) c) (fun r c => by push_cast; ring_nf)] at d2
  have a1 := S_right (r0 := r0) (c0 := c0) (N := N) (f := fun r c => A (r - 1) c) (fun r c => hA _ _) 1
  have a2 := S_down (r0 := r0) (c0 := c0) (N := N) (f := fun r c => A (r - 1) c) (fun r c => hA _ _) 1
  rw [S_congr (g := fun r c => A (r - 1) (c + 1)) (fun r c => by push_cast; ring_nf)] at a1
  rw [S_congr (g := A) (fun r c => by push_cast; ring_nf)] at a2
  have hN : (0 : ℤ) ≤ N := Nat.cast_nonneg N
  have b1 := abs_le.1 d1
  have b2 := abs_le.1 d2
  have b3 := abs_le.1 a1
  have b4 := abs_le.1 a2
  have p1 := mul_le_mul_of_nonneg_left b1.2 hDQ
  have p2 := mul_le_mul_of_nonneg_left b2.2 hDQ
  push_cast at b3 b4 p1 p2
  nlinarith

end Sums


/-! ## The labels of a maximal packing -/

section Labels

open Classical

variable {a b : ℕ} (P : Packing a b)

/-- The cell `(r, c)` is the cell number `i` (from `0`) of a horizontal bar. -/
def hoff (r c : ℤ) (i : ℕ) : Prop := i < a ∧ (r, c - i) ∈ P.H

/-- The cell `(r, c)` is the cell number `k` (from `0`) of a vertical bar. -/
def voff (r c : ℤ) (k : ℕ) : Prop := k < b ∧ (r - k, c) ∈ P.V

variable {P}

theorem mem_hbar_self {r c : ℤ} {i : ℕ} (hi : i < a) : (r, c) ∈ hbar a (r, c - i) :=
  ⟨rfl, show c - (i : ℤ) ≤ c by omega, show c < c - (i : ℤ) + a by omega⟩

theorem mem_vbar_self {r c : ℤ} {k : ℕ} (hk : k < b) : (r, c) ∈ vbar b (r - k, c) :=
  ⟨rfl, show r - (k : ℤ) ≤ r by omega, show r < r - (k : ℤ) + b by omega⟩

theorem hoff_unique {r c : ℤ} {i j : ℕ} (h1 : hoff P r c i) (h2 : hoff P r c j) : i = j := by
  by_contra hne
  have hd := P.hh _ h1.2 _ h2.2 (fun h => hne (by have := (Prod.mk.inj h).2; omega))
  exact Set.disjoint_left.mp hd (mem_hbar_self h1.1) (mem_hbar_self h2.1)

theorem voff_unique {r c : ℤ} {i j : ℕ} (h1 : voff P r c i) (h2 : voff P r c j) : i = j := by
  by_contra hne
  have hd := P.vv _ h1.2 _ h2.2 (fun h => hne (by have := (Prod.mk.inj h).1; omega))
  exact Set.disjoint_left.mp hd (mem_vbar_self h1.1) (mem_vbar_self h2.1)

theorem hv_excl {r c : ℤ} {i k : ℕ} (h1 : hoff P r c i) (h2 : voff P r c k) : False := by
  have hd := P.hv _ h1.2 _ h2.2
  exact Set.disjoint_left.mp hd (mem_hbar_self h1.1) (mem_vbar_self h2.1)

theorem covered_iff' (r c : ℤ) : P.covered (r, c) ↔ (∃ i, hoff P r c i) ∨ (∃ k, voff P r c k) := by
  constructor
  · rintro (⟨p, hp, h1, h2, h3⟩ | ⟨p, hp, h1, h2, h3⟩)
    · left
      refine ⟨(c - p.2).toNat, by simp only at h2 h3; omega, ?_⟩
      have : (r, c - ((c - p.2).toNat : ℕ)) = p := by
        simp only at h1 h2; ext <;> simp only <;> omega
      rw [this]; exact hp
    · right
      refine ⟨(r - p.1).toNat, by simp only at h2 h3; omega, ?_⟩
      have : (r - ((r - p.1).toNat : ℕ), c) = p := by
        simp only at h1 h2; ext <;> simp only <;> omega
      rw [this]; exact hp
  · rintro (⟨i, hi, hp⟩ | ⟨k, hk, hp⟩)
    · exact Or.inl ⟨_, hp, mem_hbar_self hi⟩
    · exact Or.inr ⟨_, hp, mem_vbar_self hk⟩

/-- The type of a cell: `0` empty, `1 2 3` first, inner and last cell of a horizontal bar, `4 5 6` top, inner and bottom
cell of a vertical bar. -/
noncomputable def ty (P : Packing a b) (r c : ℤ) : ℕ :=
  if h : ∃ i, hoff P r c i then (if Nat.find h = 0 then 1 else if Nat.find h + 1 = a then 3 else 2)
  else if h' : ∃ k, voff P r c k then (if Nat.find h' = 0 then 4 else if Nat.find h' + 1 = b then 6 else 5)
  else 0

/-- The label of a cell for the strips of rows (Section 6 of the paper): `10 + i` for the cell number `i` of a horizontal
bar, `20 21 22` for the top, an inner and the bottom cell of a vertical bar, and `k` for the `k`-th empty cell of a run of
empty cells in a row. -/
noncomputable def lab (P : Packing a b) (r c : ℤ) : ℕ :=
  if h : ∃ i, hoff P r c i then 10 + Nat.find h
  else if h' : ∃ k, voff P r c k then (if Nat.find h' = 0 then 20 else if Nat.find h' + 1 = b then 22 else 21)
  else if h'' : ∃ j : ℕ, P.covered (r, c - 1 - j) then Nat.find h'' + 1 else 1

theorem find_eq_of_hoff {r c : ℤ} {i : ℕ} (hi : hoff P r c i) (h : ∃ i, hoff P r c i) : Nat.find h = i :=
  hoff_unique (Nat.find_spec h) hi

theorem find_eq_of_voff {r c : ℤ} {k : ℕ} (hk : voff P r c k) (h : ∃ k, voff P r c k) : Nat.find h = k :=
  voff_unique (Nat.find_spec h) hk

theorem ty_h {r c : ℤ} {i : ℕ} (hi : hoff P r c i) : ty P r c = if i = 0 then 1 else if i + 1 = a then 3 else 2 := by
  unfold ty; rw [dif_pos ⟨i, hi⟩, find_eq_of_hoff hi]

theorem ty_v {r c : ℤ} {k : ℕ} (hk : voff P r c k) : ty P r c = if k = 0 then 4 else if k + 1 = b then 6 else 5 := by
  unfold ty; rw [dif_neg (fun ⟨i, hi⟩ => hv_excl hi hk), dif_pos ⟨k, hk⟩, find_eq_of_voff hk]

theorem ty_e {r c : ℤ} (h : ¬ P.covered (r, c)) : ty P r c = 0 := by
  rw [covered_iff', not_or] at h
  unfold ty; rw [dif_neg h.1, dif_neg h.2]

theorem lab_h {r c : ℤ} {i : ℕ} (hi : hoff P r c i) : lab P r c = 10 + i := by
  unfold lab; rw [dif_pos ⟨i, hi⟩, find_eq_of_hoff hi]

theorem lab_v {r c : ℤ} {k : ℕ} (hk : voff P r c k) :
    lab P r c = if k = 0 then 20 else if k + 1 = b then 22 else 21 := by
  unfold lab; rw [dif_neg (fun ⟨i, hi⟩ => hv_excl hi hk), dif_pos ⟨k, hk⟩, find_eq_of_voff hk]

/-- The label of an empty cell: the empty run ends after `m + 1` cells. -/
theorem lab_e {r c : ℤ} (h : ¬ P.covered (r, c)) {m : ℕ} (hm : P.covered (r, c - 1 - m))
    (hlt : ∀ j < m, ¬ P.covered (r, c - 1 - j)) : lab P r c = m + 1 := by
  have h' := h
  rw [covered_iff', not_or] at h'
  unfold lab; rw [dif_neg h'.1, dif_neg h'.2, dif_pos ⟨m, hm⟩]
  congr 1
  exact (Nat.find_eq_iff _).2 ⟨hm, hlt⟩

theorem ty_ne_zero_iff (r c : ℤ) : ty P r c ≠ 0 ↔ P.covered (r, c) := by
  constructor
  · intro h; by_contra hc; exact h (ty_e hc)
  · intro h
    rcases (covered_iff' r c).1 h with ⟨i, hi⟩ | ⟨k, hk⟩
    · rw [ty_h hi]; split_ifs <;> omega
    · rw [ty_v hk]; split_ifs <;> omega

theorem ty_lt (r c : ℤ) : ty P r c < 7 := by
  unfold ty; split_ifs <;> omega

/-- A maximal packing: every horizontal bar position meets a covered cell. -/
theorem row_meet (hP : P.IsMaximal) (r c : ℤ) : ∃ t < a, P.covered (r, c + t) := by
  obtain ⟨z, ⟨h1, h2, h3⟩, hz⟩ := hP.1 (r, c)
  refine ⟨(z.2 - c).toNat, by simp only at h2 h3; omega, ?_⟩
  have : (r, c + ((z.2 - c).toNat : ℕ)) = z := by
    simp only at h1 h2; ext <;> simp only <;> omega
  rw [this]; exact hz

/-- An empty cell of a maximal packing: the run of empty cells ending there has at most `a - 1` cells. -/
theorem empty_run (hP : P.IsMaximal) (ha : 2 ≤ a) {r c : ℤ} (h : ¬ P.covered (r, c)) :
    ∃ m, m + 2 ≤ a ∧ P.covered (r, c - 1 - m) ∧ ∀ j < m, ¬ P.covered (r, c - 1 - j) := by
  obtain ⟨t, ht, hc⟩ := row_meet hP r (c - a + 1)
  have hex : ∃ j : ℕ, P.covered (r, c - 1 - j) := by
    refine ⟨a - 2 - t, ?_⟩
    have ht' : t + 1 ≠ a := by
      intro e; apply h; convert hc using 2; omega
    convert hc using 2; omega
  refine ⟨Nat.find hex, ?_, Nat.find_spec hex, fun j hj => Nat.find_min hex hj⟩
  have ht' : t + 1 ≠ a := by
    intro e; apply h; convert hc using 2; omega
  have : Nat.find hex ≤ a - 2 - t := Nat.find_min' hex (by convert hc using 2; omega)
  omega

theorem lab_e' (hP : P.IsMaximal) (ha : 2 ≤ a) {r c : ℤ} (h : ¬ P.covered (r, c)) :
    1 ≤ lab P r c ∧ lab P r c + 1 ≤ a := by
  obtain ⟨m, hm, hc, hlt⟩ := empty_run hP ha h
  rw [lab_e h hc hlt]; omega

/-- The type is the type of the label. -/
theorem typL_lab (hP : P.IsMaximal) (ha : 2 ≤ a) (ha' : a ≤ 10) (r c : ℤ) :
    typL a (lab P r c) = ty P r c := by
  by_cases hc : P.covered (r, c)
  · rcases (covered_iff' r c).1 hc with ⟨i, hi⟩ | ⟨k, hk⟩
    · rw [lab_h hi, ty_h hi]
      have := hi.1
      unfold typL
      split_ifs <;> simp_all [Nat.blt_eq, Nat.beq_eq] <;> omega
    · rw [lab_v hk, ty_v hk]
      unfold typL
      split_ifs <;> simp_all [Nat.blt_eq, Nat.beq_eq] <;> omega
  · rw [ty_e hc]
    have := lab_e' hP ha hc
    unfold typL
    have : Nat.blt (lab P r c) 10 = true := by rw [Nat.blt_eq]; omega
    rw [if_pos this]

theorem after_big {L x : ℕ} (hx : 9 + L ≤ x) (hx' : 10 ≤ x) : after L x = [10, 20, 21, 22, 1] := by
  unfold after
  rw [if_neg (by simp only [Bool.and_eq_true, Nat.blt_eq]; omega), if_neg (by simp only [Nat.blt_eq]; omega)]

theorem after_small {L x : ℕ} (hx : x < 10) :
    after L x = if Nat.blt (x + 1) L then [10, 20, 21, 22, x + 1] else [10, 20, 21, 22] := by
  unfold after
  rw [if_neg (by simp only [Bool.and_eq_true, Nat.blt_eq]; omega), if_pos (by simp only [Nat.blt_eq]; omega)]

/-- The rule along a row. -/
theorem lab_row (hP : P.IsMaximal) (ha : 2 ≤ a) (ha' : a ≤ 10) (r c : ℤ) :
    lab P r (c + 1) ∈ after a (lab P r c) := by
  -- the cell `(r, c + 1)` is not an inner cell of a horizontal bar unless `(r, c)` is in the same bar
  have hnext : ∀ j, hoff P r (c + 1) j → j = 0 ∨ hoff P r c (j - 1) := by
    intro j hj
    rcases Nat.eq_zero_or_pos j with h0 | hpos
    · exact Or.inl h0
    · right
      refine ⟨by have := hj.1; omega, ?_⟩
      have : (r, c - ((j - 1 : ℕ) : ℤ)) = (r, c + 1 - j) := by
        ext <;> simp only; push_cast [Nat.cast_sub hpos]; ring
      rw [this]; exact hj.2
  -- the label of `(r, c + 1)` when `(r, c)` is covered and is not followed by a cell of its horizontal bar
  have hrest : P.covered (r, c) → (∀ j, hoff P r (c + 1) j → j = 0) →
      lab P r (c + 1) ∈ [10, 20, 21, 22, 1] := by
    intro hc hj
    by_cases hc' : P.covered (r, c + 1)
    · rcases (covered_iff' r (c + 1)).1 hc' with ⟨i, hi⟩ | ⟨k, hk⟩
      · rw [lab_h hi, hj i hi]; simp
      · rw [lab_v hk]; split_ifs <;> simp
    · rw [lab_e hc' (m := 0) (by simpa using hc) (fun j hj => absurd hj (Nat.not_lt_zero _))]; simp
  by_cases hc : P.covered (r, c)
  · rcases (covered_iff' r c).1 hc with ⟨i, hi⟩ | ⟨k, hk⟩
    · rw [lab_h hi]
      by_cases hlast : i + 1 < a
      · have hi' : hoff P r (c + 1) (i + 1) := ⟨hlast, by
          have : (r, c + 1 - ((i + 1 : ℕ) : ℤ)) = (r, c - i) := by ext <;> simp only; push_cast; ring
          rw [this]; exact hi.2⟩
        rw [lab_h hi']
        unfold after
        rw [if_pos (by simp only [Bool.and_eq_true, Nat.blt_eq]; omega)]
        simp only [List.mem_singleton]; omega
      · rw [after_big (by omega) (by omega)]
        refine hrest hc fun j hj => ?_
        rcases hnext j hj with h0 | h1
        · exact h0
        · have := hoff_unique h1 hi; have := hj.1; omega
    · have : 20 ≤ lab P r c := by rw [lab_v hk]; split_ifs <;> omega
      rw [after_big (by omega) (by omega)]
      refine hrest hc fun j hj => ?_
      rcases hnext j hj with h0 | h1
      · exact h0
      · exact absurd (hv_excl h1 hk) id
  · obtain ⟨m, hm, hcm, hlt⟩ := empty_run hP ha hc
    rw [lab_e hc hcm hlt]
    by_cases hc' : P.covered (r, c + 1)
    · have e : ∀ y ∈ [10, 20, 21, 22], y ∈ after a (m + 1) := by
        intro y hy
        rw [after_small (by omega)]
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
        split_ifs <;> simp only [List.mem_cons, List.not_mem_nil, or_false] <;> omega
      apply e
      rcases (covered_iff' r (c + 1)).1 hc' with ⟨i, hi⟩ | ⟨k, hk⟩
      · rcases hnext i hi with h0 | h1
        · rw [lab_h hi, h0]; simp
        · exact absurd ((covered_iff' r c).2 (Or.inl ⟨_, h1⟩)) hc
      · rw [lab_v hk]; split_ifs <;> simp
    · -- the run goes on: the label grows by one
      have hm2 : m + 3 ≤ a := by
        obtain ⟨m', hm', hcm', hlt'⟩ := empty_run hP ha hc'
        rcases Nat.lt_or_ge m' 1 with h0 | h1
        · have : m' = 0 := by omega
          subst this; exact absurd (by simpa using hcm') hc
        · have hm'eq : m' = m + 1 := by
            rcases Nat.lt_trichotomy m' (m + 1) with h | h | h
            · exfalso
              exact hlt (m' - 1) (by omega) (by convert hcm' using 2; push_cast [Nat.cast_sub h1]; ring)
            · exact h
            · exfalso
              exact hlt' (m + 1) h (by convert hcm using 2; push_cast; ring)
          omega
      rw [lab_e hc' (m := m + 1) (by convert hcm using 2; push_cast; ring) (fun j hj => by
        rcases Nat.eq_zero_or_pos j with h0 | hpos
        · subst h0; simpa using hc
        · have := hlt (j - 1) (by omega)
          convert this using 2; push_cast [Nat.cast_sub hpos]; ring)]
      rw [after_small (by omega), if_pos (by simp only [Nat.blt_eq]; omega)]
      simp

end Labels


/-! ## The columns of a maximal packing -/

section Columns

open Classical

variable {a b : ℕ} {P : Packing a b}

/-- A finer label for the columns: `10 + k` for the cell number `k` of a vertical bar, otherwise the type. -/
noncomputable def vf (P : Packing a b) (r c : ℤ) : ℕ := if h : ∃ k, voff P r c k then 10 + Nat.find h else ty P r c

theorem vf_v {r c : ℤ} {k : ℕ} (hk : voff P r c k) : vf P r c = 10 + k := by
  unfold vf; rw [dif_pos ⟨k, hk⟩, find_eq_of_voff hk]

theorem vf_nv {r c : ℤ} (hk : ¬ ∃ k, voff P r c k) : vf P r c = ty P r c ∧ ty P r c < 4 := by
  unfold vf; rw [dif_neg hk]
  refine ⟨rfl, ?_⟩
  by_cases hc : P.covered (r, c)
  · rcases (covered_iff' r c).1 hc with ⟨i, hi⟩ | h
    · rw [ty_h hi]; split_ifs <;> omega
    · exact absurd h hk
  · rw [ty_e hc]; omega

theorem vf_lt (r c : ℤ) : vf P r c < 10 + b := by
  by_cases hk : ∃ k, voff P r c k
  · obtain ⟨k, hk⟩ := hk; rw [vf_v hk]; have := hk.1; omega
  · have := vf_nv hk; omega

theorem vf_valid (r c : ℤ) : valid b (vf P r c) = true := by
  unfold valid; rw [decide_eq_true_eq]
  by_cases hk : ∃ k, voff P r c k
  · obtain ⟨k, hk⟩ := hk; rw [vf_v hk]; have := hk.1; omega
  · have := vf_nv hk; omega

theorem cty_vf (r c : ℤ) : cty b (vf P r c) = ty P r c := by
  by_cases hk : ∃ k, voff P r c k
  · obtain ⟨k, hk⟩ := hk; rw [vf_v hk, ty_v hk]; unfold cty; split_ifs <;> omega
  · have := vf_nv hk; rw [this.1]; unfold cty; rw [if_pos (by omega)]

theorem vok_vf (r c : ℤ) : vok b (vf P r c) (vf P (r + 1) c) = true := by
  unfold vok; rw [decide_eq_true_eq]
  constructor
  · intro hx
    by_cases hk : ∃ k, voff P r c k
    · obtain ⟨k, hk⟩ := hk
      rw [vf_v hk] at hx ⊢
      have hk' : voff P (r + 1) c (k + 1) := ⟨by omega, by
        have : (r + 1 - ((k + 1 : ℕ) : ℤ), c) = (r - k, c) := by ext <;> simp only; push_cast; ring
        rw [this]; exact hk.2⟩
      rw [vf_v hk']; omega
    · have := vf_nv hk; omega
  · intro hy
    by_cases hk : ∃ k, voff P (r + 1) c k
    · obtain ⟨k, hk⟩ := hk
      rw [vf_v hk] at hy ⊢
      have hk' : voff P r c (k - 1) := ⟨by have := hk.1; omega, by
        have : (r - ((k - 1 : ℕ) : ℤ), c) = (r + 1 - k, c) := by
          ext <;> simp only; push_cast [Nat.cast_sub (show 1 ≤ k by omega)]; ring
        rw [this]; exact hk.2⟩
      rw [vf_v hk']; omega
    · have := vf_nv hk; omega

/-- The labels of a maximal packing satisfy the rules. -/
theorem good_lab (hP : P.IsMaximal) (ha : 2 ≤ a) (ha' : a ≤ 10) {Gd : G} (hG : ColOK b Gd) :
    Good Gd a (lab P) where
  row := lab_row hP ha ha'
  col := fun r c => by
    rw [typL_lab hP ha ha', typL_lab hP ha ha', typL_lab hP ha ha', ← cty_vf r c, ← cty_vf (r + 1) c,
      ← cty_vf (r + 2) c]
    have e : r + 2 = r + 1 + 1 := by ring
    refine hG _ (List.mem_range.2 (vf_lt _ _)) _ (List.mem_range.2 (vf_lt _ _)) _ (List.mem_range.2 (vf_lt _ _)) (vf_valid _ _) (vf_valid _ _) (vf_valid _ _) (vok_vf _ _) ?_
    rw [e]; exact vok_vf _ _

/-- The types of the transposed packing. -/
theorem ty_transpose (r c : ℤ) : ty P.transpose r c = TRt (ty P c r) := by
  have eh : ∀ i, hoff P.transpose r c i ↔ voff P c r i := fun i => Iff.rfl
  have ev : ∀ k, voff P.transpose r c k ↔ hoff P c r k := fun k => Iff.rfl
  by_cases hc : P.covered (c, r)
  · rcases (covered_iff' c r).1 hc with ⟨i, hi⟩ | ⟨k, hk⟩
    · rw [ty_v ((ev i).2 hi), ty_h hi]; split_ifs <;> rfl
    · rw [ty_h ((eh k).2 hk), ty_v hk]; split_ifs <;> rfl
  · have hc' : ¬ P.transpose.covered (r, c) := by rw [transpose_covered]; exact hc
    rw [ty_e hc', ty_e hc]; rfl

end Columns

/-! ## The bounds of the tables -/

theorem T.find_bound {lo hi : ℤ} : ∀ {t : T}, t.allB lo hi = true → ∀ {x : ℕ} {v : ℤ}, t.find x = some v →
    lo ≤ v ∧ v ≤ hi
  | .leaf, _, _, _, h => by simp [T.find] at h
  | .node l k w r, hA, x, v, h => by
    simp only [T.allB, Bool.and_eq_true, decide_eq_true_eq] at hA
    simp only [T.find] at h
    split_ifs at h with h1 h2
    · exact T.find_bound hA.1.1 h
    · exact T.find_bound hA.2 h
    · cases h; exact hA.1.2

theorem T.getD_bound {t : T} {lo hi : ℤ} (hA : t.allB lo hi = true) (h0 : lo ≤ 0 ∧ 0 ≤ hi) (x : ℕ) :
    lo ≤ (t.find x).getD 0 ∧ (t.find x).getD 0 ≤ hi := by
  cases e : t.find x with
  | none => simpa using h0
  | some v => simpa using T.find_bound hA e

theorem TRt_TRt {x : ℕ} (hx : x < 7) : TRt (TRt x) = x := by
  interval_cases x <;> rfl

theorem trPat_pat3 (ty : ℤ → ℤ → ℕ) (hty : ∀ r c, ty r c < 7) (r c : ℤ) :
    trPat (pat3 (fun r c => TRt (ty c r)) r c) = pat3 ty (c - 1) (r + 1) := by
  have h : ∀ x y, TRt (TRt (ty x y)) = ty x y := fun x y => TRt_TRt (hty x y)
  simp only [trPat, pat3, List.getD_cons_succ, List.getD_cons_zero, h]
  ring_nf

open Classical in
/-- The number of covered cells as a sum over the square. -/
theorem count_S {a b : ℕ} (P : Packing a b) (r0 c0 : ℤ) (N : ℕ) :
    (#((square r0 c0 N).filter P.covered) : ℤ) = S r0 c0 N (fun r c => if P.covered (r, c) then 1 else 0) := by
  unfold S square
  rw [card_filter]; push_cast
  rw [sum_product, sum_Ico_int]
  exact sum_congr rfl fun i _ => sum_Ico_int _ c0 N

end Bars050
