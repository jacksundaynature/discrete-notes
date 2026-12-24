import Bars050T4.Basic
import Bars050T4.Cert34

/-!
# Theorem 4 of AMR-2026-050 for (3,4)

Strips of 4 rows (Section 6 of the paper, `h = 4`). The labels and types of a packing, the rules and the sums are those of
`Basic.lean`; here the states have columns of 4 cells, a step has two patterns one below the other, and `f₁` has the terms
of the table `S`.

`bound34`: in every maximal packing by horizontal bars of 3 cells and vertical bars of 4 cells, the number `X` of covered
cells in a square of `N × N` cells satisfies `6240000 X ≥ 3360000 N² - 137294400 N`. `theorem4_34`: the same as
`X ≥ (7/13) N² - (28603/1300) N`, with the constant `C = 28603/1300 < 23` of the paper. The upper bound `d(3,4) ≤ 7/13` is
Theorem 1, `theorem1` in `../BarPackings.lean`.
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Bars050

open Finset

/-! ## Strips of four rows -/

/-- The rules for strips of 4 rows. -/
structure Good4 (Gd : G) (L : ℕ) (lab : ℤ → ℤ → ℕ) : Prop where
  row : ∀ r c, lab r (c + 1) ∈ after L (lab r c)
  col : ∀ r c, Gd.mem (key7 [typL L (lab r c), typL L (lab (r + 1) c), typL L (lab (r + 2) c),
    typL L (lab (r + 3) c)]) = true

/-- The labels of the column `c` in the rows `r, …, r+3`. -/
noncomputable def lcol4 (lab : ℤ → ℤ → ℕ) (r c : ℤ) : List ℕ := [lab r c, lab (r + 1) c, lab (r + 2) c, lab (r + 3) c]

section Four

variable {Gd : G} {L : ℕ} {lab : ℤ → ℤ → ℕ}

theorem Good4.lt (hg : Good4 Gd L lab) (hL : L ≤ 10) (r c : ℤ) : lab r c < 23 := by
  have := hg.row r (c - 1)
  rw [sub_add_cancel] at this
  exact after_lt hL this

theorem Good4.left (hg : Good4 Gd L lab) (hL : L ≤ 10) (hR : RulesOK L) (r c : ℤ) :
    lab r c ∈ byT L (typL L (lab r c)) ∧ typL L (lab r (c - 1)) ∈ leftT (lab r c) := by
  have h := hg.row r (c - 1)
  rw [sub_add_cancel] at h
  have h' := hg.row r (c - 1 - 1)
  rw [sub_add_cancel] at h'
  exact hR _ (hg.lt hL r (c - 1 - 1)) _ h' _ h

theorem Good4.mem_alist (hg : Good4 Gd L lab) (hL : L ≤ 10) (hR : RulesOK L) (r c : ℤ) :
    ((lcol4 lab r (c - 1)).map (typL L), lcol4 lab r c) ∈ Alist Gd L 4 := by
  have h0 := hg.left hL hR r c
  have h1 := hg.left hL hR (r + 1) c
  have h2 := hg.left hL hR (r + 2) c
  have h3 := hg.left hL hR (r + 3) c
  unfold Alist
  refine List.mem_flatMap.2 ⟨[typL L (lab r c), typL L (lab (r + 1) c), typL L (lab (r + 2) c), typL L (lab (r + 3) c)],
    List.mem_filter.2 ⟨List.mem_sections.2 ?_, hg.col r c⟩,
    List.mem_flatMap.2 ⟨lcol4 lab r c, List.mem_sections.2 ?_,
      List.mem_map.2 ⟨(lcol4 lab r (c - 1)).map (typL L), List.mem_filter.2 ⟨List.mem_sections.2 ?_, hg.col r (c - 1)⟩,
        rfl⟩⟩⟩
  · exact List.Forall₂.cons (List.mem_range.2 (typL_lt _ _)) (List.Forall₂.cons (List.mem_range.2 (typL_lt _ _))
      (List.Forall₂.cons (List.mem_range.2 (typL_lt _ _)) (List.Forall₂.cons (List.mem_range.2 (typL_lt _ _))
        List.Forall₂.nil)))
  · exact List.Forall₂.cons h0.1 (List.Forall₂.cons h1.1 (List.Forall₂.cons h2.1 (List.Forall₂.cons h3.1
      List.Forall₂.nil)))
  · exact List.Forall₂.cons h0.2 (List.Forall₂.cons h1.2 (List.Forall₂.cons h2.2 (List.Forall₂.cons h3.2
      List.Forall₂.nil)))

theorem Good4.mem_next (hg : Good4 Gd L lab) (r c : ℤ) : lcol4 lab r (c + 1) ∈ next Gd L (lcol4 lab r c) :=
  List.mem_filter.2 ⟨List.mem_sections.2 (List.Forall₂.cons (hg.row r c) (List.Forall₂.cons (hg.row (r + 1) c)
    (List.Forall₂.cons (hg.row (r + 2) c) (List.Forall₂.cons (hg.row (r + 3) c) List.Forall₂.nil)))),
    hg.col r (c + 1)⟩

end Four

theorem chk1S_spec {F Phi St : T} {L h D P Q : ℕ} {cur : List ℕ} {ns : List (List ℕ)} {p : List ℕ}
    (H : chk1S F Phi St L h D P Q cur ns p = true) {n : List ℕ} (hn : n ∈ ns) :
    ∃ v v', F.find (skey h p cur) = some v ∧ F.find (skey h (cur.map (typL L)) n) = some v' ∧
      0 ≤ (D : ℤ) * (Q * cov (cur.map (typL L)) - h * P) + v - v'
        - phiSum Phi p (cur.map (typL L)) (n.map (typL L)) h
        + Sv St p.tail cur.tail (n.map (typL L)).tail - Sv St p.dropLast cur.dropLast (n.map (typL L)).dropLast := by
  unfold chk1S at H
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

/-- The value of the table at the state of row `r`, column `c` (strips of 4 rows). -/
noncomputable def Fv4 (F : T) (L : ℕ) (lab : ℤ → ℤ → ℕ) (r c : ℤ) : ℤ :=
  (F.find (skey 4 ((lcol4 lab r (c - 1)).map (typL L)) (lcol4 lab r c))).getD 0

/-- The value of the table `S` at the step of the strip of 3 rows from row `r`, at column `c`. -/
noncomputable def Sf (St : T) (L : ℕ) (lab : ℤ → ℤ → ℕ) (r c : ℤ) : ℤ :=
  Sv St ((lcol lab r (c - 1)).map (typL L)) (lcol lab r c) ((lcol lab r (c + 1)).map (typL L))

theorem phiSum4 (Phi : T) (p c t : List ℕ) :
    phiSum Phi p c t 4 = phiAt Phi (pat p c t 0) + phiAt Phi (pat p c t 1) := by
  simp [phiSum, List.range_succ]

theorem phiSumTr4 (Phi : T) (p c t : List ℕ) :
    phiSumTr Phi p c t 4 = phiAt Phi (trPat (pat p c t 0)) + phiAt Phi (trPat (pat p c t 1)) := by
  simp [phiSumTr, List.range_succ]

theorem pat_lcol4_0 (L : ℕ) (lab : ℤ → ℤ → ℕ) (r c : ℤ) :
    pat ((lcol4 lab r (c - 1)).map (typL L)) ((lcol4 lab r c).map (typL L)) ((lcol4 lab r (c + 1)).map (typL L)) 0 =
      pat3 (fun r c => typL L (lab r c)) r c := rfl

theorem pat_lcol4_1 (L : ℕ) (lab : ℤ → ℤ → ℕ) (r c : ℤ) :
    pat ((lcol4 lab r (c - 1)).map (typL L)) ((lcol4 lab r c).map (typL L)) ((lcol4 lab r (c + 1)).map (typL L)) 1 =
      pat3 (fun r c => typL L (lab r c)) (r + 1) c := by
  simp only [pat3]
  rw [show r + 1 + 1 = r + 2 by ring, show r + 1 + 2 = r + 3 by ring]
  rfl

theorem tail_lcol4 (f : ℕ → ℕ) (lab : ℤ → ℤ → ℕ) (r c : ℤ) :
    ((lcol4 lab r c).map f).tail = (lcol lab (r + 1) c).map f := by
  simp only [lcol4, lcol, List.map_cons, List.map_nil, List.tail_cons]
  rw [show r + 1 + 1 = r + 2 by ring, show r + 1 + 2 = r + 3 by ring]

theorem tail_lcol4' (lab : ℤ → ℤ → ℕ) (r c : ℤ) : (lcol4 lab r c).tail = lcol lab (r + 1) c := by
  simpa using tail_lcol4 id lab r c

theorem dropLast_lcol4 (f : ℕ → ℕ) (lab : ℤ → ℤ → ℕ) (r c : ℤ) :
    ((lcol4 lab r c).map f).dropLast = (lcol lab r c).map f := rfl

theorem dropLast_lcol4' (lab : ℤ → ℤ → ℕ) (r c : ℤ) : (lcol4 lab r c).dropLast = lcol lab r c := rfl

theorem cov_lcol4 (L : ℕ) (lab : ℤ → ℤ → ℕ) (r c : ℤ) :
    cov ((lcol4 lab r c).map (typL L)) = (if typL L (lab r c) ≠ 0 then 1 else 0) +
      (if typL L (lab (r + 1) c) ≠ 0 then 1 else 0) + (if typL L (lab (r + 2) c) ≠ 0 then 1 else 0) +
      (if typL L (lab (r + 3) c) ≠ 0 then 1 else 0) := by
  simp only [cov, lcol4, List.map_cons, List.map_nil, List.filter_cons, List.filter_nil]
  split_ifs <;> simp_all

/-- The inequality of the first kind at every position (strips of 4 rows). -/
theorem Good4.step1 {Gd : G} {L : ℕ} {lab : ℤ → ℤ → ℕ} (hg : Good4 Gd L lab) (hL : L ≤ 10) (hR : RulesOK L)
    {F Phi St : T} {D P Q : ℕ} {SG : List (List ℕ × List (List ℕ))} (hA : Alist Gd L 4 = flat SG)
    (hC : ∀ g ∈ SG, ∀ p ∈ g.2, chk1S F Phi St L 4 D P Q g.1 (next Gd L g.1) p = true) (r c : ℤ) :
    0 ≤ (D : ℤ) * (Q * cov ((lcol4 lab r c).map (typL L)) - 4 * P) + Fv4 F L lab r c - Fv4 F L lab r (c + 1)
      - phiAt Phi (pat3 (fun r c => typL L (lab r c)) r c) - phiAt Phi (pat3 (fun r c => typL L (lab r c)) (r + 1) c)
      + Sf St L lab (r + 1) c - Sf St L lab r c := by
  have hm := hg.mem_alist hL hR r c
  rw [hA] at hm
  obtain ⟨g, hgS, hcur, hp⟩ := mem_flat hm
  have H := hC g hgS _ hp
  rw [hcur] at H
  obtain ⟨v, v', e1, e2, hv⟩ := chk1S_spec H (hg.mem_next r c)
  have f1 : Fv4 F L lab r c = v := by unfold Fv4; rw [e1]; rfl
  have f2 : Fv4 F L lab r (c + 1) = v' := by unfold Fv4; rw [add_sub_cancel_right, e2]; rfl
  rw [phiSum4, pat_lcol4_0, pat_lcol4_1, tail_lcol4, tail_lcol4', tail_lcol4, dropLast_lcol4, dropLast_lcol4',
    dropLast_lcol4] at hv
  push_cast at hv
  rw [f1, f2]
  unfold Sf
  linarith

/-- The inequality of the second kind at every position (strips of 4 rows). -/
theorem Good4.step2 {Gd : G} {L : ℕ} {lab : ℤ → ℤ → ℕ} (hg : Good4 Gd L lab) (hL : L ≤ 10) (hR : RulesOK L)
    {F Phi : T} {SG : List (List ℕ × List (List ℕ))} (hA : Alist Gd L 4 = flat SG)
    (hC : ∀ g ∈ SG, ∀ p ∈ g.2, chk2 F Phi L 4 g.1 (next Gd L g.1) p = true) (r c : ℤ) :
    0 ≤ Fv4 F L lab r c - Fv4 F L lab r (c + 1) + phiAt Phi (trPat (pat3 (fun r c => typL L (lab r c)) r c))
      + phiAt Phi (trPat (pat3 (fun r c => typL L (lab r c)) (r + 1) c)) := by
  have hm := hg.mem_alist hL hR r c
  rw [hA] at hm
  obtain ⟨g, hgS, hcur, hp⟩ := mem_flat hm
  have H := hC g hgS _ hp
  rw [hcur] at H
  obtain ⟨v, v', e1, e2, hv⟩ := chk2_spec H (hg.mem_next r c)
  have f1 : Fv4 F L lab r c = v := by unfold Fv4; rw [e1]; rfl
  have f2 : Fv4 F L lab r (c + 1) = v' := by unfold Fv4; rw [add_sub_cancel_right, e2]; rfl
  rw [phiSumTr4, pat_lcol4_0, pat_lcol4_1] at hv
  rw [f1, f2]
  linarith

/-! ## The sums for strips of four rows -/

section Sums4

variable {r0 c0 : ℤ} {N : ℕ}

/-- The sums of both kinds together for strips of 4 rows (the proof of Theorem 4). -/
theorem sum_bound4 (I A Sg F1v F2v : ℤ → ℤ → ℤ) {D Q P lo1 hi1 lo2 hi2 M MS : ℤ} (hDQ : 0 ≤ D * Q)
    (h1 : ∀ r c, 0 ≤ D * (Q * (I r c + I (r + 1) c + I (r + 2) c + I (r + 3) c) - 4 * P) + F1v r c - F1v r (c + 1)
      - A r c - A (r + 1) c + Sg (r + 1) c - Sg r c)
    (h2 : ∀ r c, 0 ≤ F2v r c - F2v r (c + 1) + A (c - 1) (r + 1) + A (c - 1) (r + 2))
    (hI : ∀ r c, |I r c| ≤ 1) (hA : ∀ r c, |A r c| ≤ M) (hS : ∀ r c, |Sg r c| ≤ MS)
    (hF1 : ∀ r c, lo1 ≤ F1v r c ∧ F1v r c ≤ hi1) (hF2 : ∀ r c, lo2 ≤ F2v r c ∧ F2v r c ≤ hi2) :
    4 * D * P * N * N - N * ((hi1 - lo1) + (hi2 - lo2) + 12 * M + 2 * MS + 12 * D * Q) ≤ 4 * D * Q * S r0 c0 N I := by
  have s1 := S_nonneg (r0 := r0) (c0 := c0) (N := N) h1
  have e1 : S r0 c0 N (fun r c => D * (Q * (I r c + I (r + 1) c + I (r + 2) c + I (r + 3) c) - 4 * P) + F1v r c
      - F1v r (c + 1) - A r c - A (r + 1) c + Sg (r + 1) c - Sg r c) =
      D * Q * (S r0 c0 N I + S r0 c0 N (fun r c => I (r + 1) c) + S r0 c0 N (fun r c => I (r + 2) c)
        + S r0 c0 N (fun r c => I (r + 3) c)) - 4 * D * P * N * N + S r0 c0 N (fun r c => F1v r c - F1v r (c + 1))
      - S r0 c0 N A - S r0 c0 N (fun r c => A (r + 1) c) + S r0 c0 N (fun r c => Sg (r + 1) c) - S r0 c0 N Sg := by
    have : (fun r c => D * (Q * (I r c + I (r + 1) c + I (r + 2) c + I (r + 3) c) - 4 * P) + F1v r c - F1v r (c + 1)
        - A r c - A (r + 1) c + Sg (r + 1) c - Sg r c) =
        fun r c => (D * Q) * I r c + (D * Q) * I (r + 1) c + (D * Q) * I (r + 2) c + (D * Q) * I (r + 3) c
          + (-(4 * D * P)) + (F1v r c - F1v r (c + 1)) - A r c - A (r + 1) c + Sg (r + 1) c - Sg r c := by
      funext r c; ring
    rw [this, S_sub, S_add, S_sub, S_sub, S_add, S_add, S_add, S_add, S_add, S_mul, S_mul, S_mul, S_mul, S_const]
    ring
  rw [e1] at s1
  have s2 := S_nonneg (r0 := c0) (c0 := r0) (N := N) h2
  rw [S_add, S_add, S_swap (fun r c => A (r - 1) (c + 1)), S_swap (fun r c => A (r - 1) (c + 2))] at s2
  have t1 := S_tele_le (r0 := r0) (c0 := c0) (N := N) F1v hF1
  have t2 := S_tele_le (r0 := c0) (c0 := r0) (N := N) F2v hF2
  have d1 := S_down (r0 := r0) (c0 := c0) (N := N) hI 1
  have d2 := S_down (r0 := r0) (c0 := c0) (N := N) hI 2
  have d3 := S_down (r0 := r0) (c0 := c0) (N := N) hI 3
  rw [S_congr (g := fun r c => I (r + 1) c) (fun r c => by push_cast; ring_nf)] at d1
  rw [S_congr (g := fun r c => I (r + 2) c) (fun r c => by push_cast; ring_nf)] at d2
  rw [S_congr (g := fun r c => I (r + 3) c) (fun r c => by push_cast; ring_nf)] at d3
  have sd := S_down (r0 := r0) (c0 := c0) (N := N) hS 1
  rw [S_congr (g := fun r c => Sg (r + 1) c) (fun r c => by push_cast; ring_nf)] at sd
  -- the patterns, compared with the sum of `A (r - 1) c`
  have a1 := S_right (r0 := r0) (c0 := c0) (N := N) (f := fun r c => A (r - 1) c) (fun r c => hA _ _) 1
  have a2 := S_right (r0 := r0) (c0 := c0) (N := N) (f := fun r c => A (r - 1) c) (fun r c => hA _ _) 2
  have a3 := S_down (r0 := r0) (c0 := c0) (N := N) (f := fun r c => A (r - 1) c) (fun r c => hA _ _) 1
  have a4 := S_down (r0 := r0) (c0 := c0) (N := N) (f := fun r c => A (r - 1) c) (fun r c => hA _ _) 2
  rw [S_congr (g := fun r c => A (r - 1) (c + 1)) (fun r c => by push_cast; ring_nf)] at a1
  rw [S_congr (g := fun r c => A (r - 1) (c + 2)) (fun r c => by push_cast; ring_nf)] at a2
  rw [S_congr (g := A) (fun r c => by push_cast; ring_nf)] at a3
  rw [S_congr (g := fun r c => A (r + 1) c) (fun r c => by push_cast; ring_nf)] at a4
  have hN : (0 : ℤ) ≤ N := Nat.cast_nonneg N
  have b1 := abs_le.1 d1
  have b2 := abs_le.1 d2
  have b3 := abs_le.1 d3
  have b4 := abs_le.1 a1
  have b5 := abs_le.1 a2
  have b6 := abs_le.1 a3
  have b7 := abs_le.1 a4
  have b8 := abs_le.1 sd
  have p1 := mul_le_mul_of_nonneg_left b1.2 hDQ
  have p2 := mul_le_mul_of_nonneg_left b2.2 hDQ
  have p3 := mul_le_mul_of_nonneg_left b3.2 hDQ
  push_cast at b4 b5 b6 b7 b8 p1 p2 p3
  nlinarith

end Sums4

/-! ## The columns of four cells of a maximal packing -/

section Columns4

open Classical

variable {a b : ℕ} {P : Packing a b}

theorem vf_zero {r c : ℤ} (h : vf P r c = 0) : ¬ P.covered (r, c) := by
  by_cases hk : ∃ k, voff P r c k
  · obtain ⟨k, hk⟩ := hk; rw [vf_v hk] at h; omega
  · intro hc
    have := vf_nv hk
    rw [this.1] at h
    exact (ty_ne_zero_iff r c).2 hc h

/-- A maximal packing: every vertical bar position meets a covered cell. -/
theorem col_meet (hP : P.IsMaximal) (r c : ℤ) : ∃ t < b, P.covered (r + t, c) := by
  obtain ⟨z, ⟨h1, h2, h3⟩, hz⟩ := hP.2 (r, c)
  refine ⟨(z.1 - r).toNat, by simp only at h2 h3; omega, ?_⟩
  have : (r + ((z.1 - r).toNat : ℕ), c) = z := by
    simp only at h1 h2; ext <;> simp only <;> omega
  rw [this]; exact hz

theorem zr_vf (hP : P.IsMaximal) (r c : ℤ) :
    zr b (vf P r c) (vf P (r + 1) c) (vf P (r + 2) c) (vf P (r + 3) c) = true := by
  unfold zr
  rw [decide_eq_true_eq]
  refine ⟨?_, ?_, ?_⟩
  · rintro ⟨hb, h0, h1, h2⟩
    obtain ⟨t, ht, hc⟩ := col_meet hP r c
    rcases (by omega : t = 0 ∨ t = 1 ∨ t = 2) with rfl | rfl | rfl
    · exact vf_zero h0 (by convert hc using 2; push_cast; ring)
    · exact vf_zero h1 (by convert hc using 2; push_cast; ring)
    · exact vf_zero h2 (by convert hc using 2; push_cast; ring)
  · rintro ⟨hb, h1, h2, h3⟩
    obtain ⟨t, ht, hc⟩ := col_meet hP (r + 1) c
    rcases (by omega : t = 0 ∨ t = 1 ∨ t = 2) with rfl | rfl | rfl
    · exact vf_zero h1 (by convert hc using 2; push_cast; ring)
    · exact vf_zero h2 (by convert hc using 2; push_cast; ring)
    · exact vf_zero h3 (by convert hc using 2; push_cast; ring)
  · rintro ⟨hb, h0, h1, h2, h3⟩
    obtain ⟨t, ht, hc⟩ := col_meet hP r c
    rcases (by omega : t = 0 ∨ t = 1 ∨ t = 2 ∨ t = 3) with rfl | rfl | rfl | rfl
    · exact vf_zero h0 (by convert hc using 2; push_cast; ring)
    · exact vf_zero h1 (by convert hc using 2; push_cast; ring)
    · exact vf_zero h2 (by convert hc using 2; push_cast; ring)
    · exact vf_zero h3 (by convert hc using 2; push_cast; ring)

/-- The labels of a maximal packing satisfy the rules for strips of 4 rows. -/
theorem good4_lab (hP : P.IsMaximal) (ha : 2 ≤ a) (ha' : a ≤ 10) {Gd : G} (hG : ColOK4 b Gd) :
    Good4 Gd a (lab P) where
  row := lab_row hP ha ha'
  col := fun r c => by
    rw [typL_lab hP ha ha', typL_lab hP ha ha', typL_lab hP ha ha', typL_lab hP ha ha', ← cty_vf r c,
      ← cty_vf (r + 1) c, ← cty_vf (r + 2) c, ← cty_vf (r + 3) c]
    have v1 := vok_vf (P := P) (r + 1) c
    have v2 := vok_vf (P := P) (r + 2) c
    rw [show r + 1 + 1 = r + 2 by ring] at v1
    rw [show r + 2 + 1 = r + 3 by ring] at v2
    exact hG _ (List.mem_range.2 (vf_lt _ _)) _ (List.mem_range.2 (vf_lt _ _)) _ (List.mem_range.2 (vf_lt _ _)) _
      (List.mem_range.2 (vf_lt _ _)) (vf_valid _ _) (vf_valid _ _) (vf_valid _ _) (vf_valid _ _) (vok_vf _ _) v1 v2
      (zr_vf hP r c)

end Columns4

/-! ## Theorem 4 for (3,4) -/

theorem hC1_34 : ∀ g ∈ SG1_34, ∀ p ∈ g.2, chk1S F1_34 Phi_34 St_34 3 4 120000 7 13 g.1 (next G1_34 3 g.1) p = true :=
  fun g hg p hp => List.all_eq_true.1 (List.all_eq_true.1 SG1_34_all g hg) p hp

theorem hC2_34 : ∀ g ∈ SG2_34, ∀ p ∈ g.2, chk2 F2_34 Phi_34 4 4 g.1 (next G2_34 4 g.1) p = true :=
  fun g hg p hp => List.all_eq_true.1 (List.all_eq_true.1 SG2_34_all g hg) p hp

open Classical in
/-- The bound in integers: `6240000 X ≥ 3360000 N² - 137294400 N` for the number `X` of covered cells in a square of
`N × N` cells. -/
theorem bound34 (P : Packing 3 4) (hP : P.IsMaximal) (r0 c0 : ℤ) (N : ℕ) :
    3360000 * (N : ℤ) * N - N * 137294400 ≤ 6240000 * (#((square r0 c0 N).filter P.covered) : ℤ) := by
  have hg1 : Good4 G1_34 3 (lab P) := good4_lab hP (by norm_num) (by norm_num) colOK1_34
  have hg2 : Good4 G2_34 4 (lab P.transpose) :=
    good4_lab (transpose_maximal P hP) (by norm_num) (by norm_num) colOK2_34
  have et1 : ∀ r c, typL 3 (lab P r c) = ty P r c := typL_lab hP (by norm_num) (by norm_num)
  have et2 : ∀ r c, typL 4 (lab P.transpose r c) = TRt (ty P c r) := fun r c => by
    rw [typL_lab (transpose_maximal P hP) (by norm_num) (by norm_num), ty_transpose]
  have h1 : ∀ r c, 0 ≤ 120000 * (13 * ((fun r c => if ty P r c ≠ 0 then (1 : ℤ) else 0) r c +
      (fun r c => if ty P r c ≠ 0 then (1 : ℤ) else 0) (r + 1) c + (fun r c => if ty P r c ≠ 0 then (1 : ℤ) else 0) (r + 2) c
      + (fun r c => if ty P r c ≠ 0 then (1 : ℤ) else 0) (r + 3) c) - 4 * 7) + Fv4 F1_34 3 (lab P) r c
      - Fv4 F1_34 3 (lab P) r (c + 1) - (fun r c => phiAt Phi_34 (pat3 (ty P) r c)) r c
      - (fun r c => phiAt Phi_34 (pat3 (ty P) r c)) (r + 1) c + Sf St_34 3 (lab P) (r + 1) c - Sf St_34 3 (lab P) r c := by
    intro r c
    have := hg1.step1 (by norm_num) rulesOK_3 alist1_34 hC1_34 r c
    rw [cov_lcol4] at this
    simp only [et1] at this
    push_cast at this
    exact this
  have h2 : ∀ r c, 0 ≤ Fv4 F2_34 4 (lab P.transpose) r c - Fv4 F2_34 4 (lab P.transpose) r (c + 1) +
      (fun r c => phiAt Phi_34 (pat3 (ty P) r c)) (c - 1) (r + 1) +
      (fun r c => phiAt Phi_34 (pat3 (ty P) r c)) (c - 1) (r + 2) := by
    intro r c
    have := hg2.step2 (by norm_num) rulesOK_4 alist2_34 hC2_34 r c
    simp only [et2] at this
    rw [trPat_pat3 (ty P) (fun r c => ty_lt r c), trPat_pat3 (ty P) (fun r c => ty_lt r c),
      show r + 1 + 1 = r + 2 by ring] at this
    exact this
  have hI : ∀ r c, |(fun r c => if ty P r c ≠ 0 then (1 : ℤ) else 0) r c| ≤ 1 := fun r c => by
    simp only; split_ifs <;> norm_num
  have hA : ∀ r c, |(fun r c => phiAt Phi_34 (pat3 (ty P) r c)) r c| ≤ 6233964 := fun r c => by
    have := T.getD_bound Phi_34_bounds (by norm_num) (key7 (pat3 (ty P) r c))
    simp only [phiAt]
    exact abs_le.2 ⟨by linarith [this.1], this.2⟩
  have hS : ∀ r c, |Sf St_34 3 (lab P) r c| ≤ 9197232 := fun r c => by
    have := T.getD_bound St_34_bounds (by norm_num)
      (sk ((lcol (lab P) r (c - 1)).map (typL 3)) (lcol (lab P) r c) ((lcol (lab P) r (c + 1)).map (typL 3)))
    simp only [Sf, Sv]
    exact abs_le.2 ⟨by linarith [this.1], this.2⟩
  have hF1 : ∀ r c, -7377570 ≤ Fv4 F1_34 3 (lab P) r c ∧ Fv4 F1_34 3 (lab P) r c ≤ 7350612 :=
    fun r c => T.getD_bound F1_34_bounds (by norm_num) _
  have hF2 : ∀ r c, -6124524 ≤ Fv4 F2_34 4 (lab P.transpose) r c ∧ Fv4 F2_34 4 (lab P.transpose) r c ≤ 4519662 :=
    fun r c => T.getD_bound F2_34_bounds (by norm_num) _
  have key := sum_bound4 (r0 := r0) (c0 := c0) (N := N) _ _ _ _ _ (by norm_num) h1 h2 hI hA hS hF1 hF2
  have hX : S r0 c0 N (fun r c => if ty P r c ≠ 0 then (1 : ℤ) else 0) = #((square r0 c0 N).filter P.covered) := by
    rw [count_S]
    exact S_congr fun r c => by
      have := ty_ne_zero_iff (P := P) r c
      by_cases h : P.covered (r, c)
      · rw [if_pos (this.2 h), if_pos h]
      · rw [if_neg (fun h' => h (this.1 h')), if_neg h]
  rw [hX] at key
  linarith

open Classical in
/-- **Theorem 4 for (3,4)** (AMR-2026-050, Section 6): in every maximal packing by horizontal bars of 3 cells and
vertical bars of 4 cells, every square of `N × N` cells has at least `(7/13) N² - (28603/1300) N` covered cells. -/
theorem theorem4_34 (P : Packing 3 4) (hP : P.IsMaximal) (r0 c0 : ℤ) (N : ℕ) :
    (7 / 13 : ℝ) * N ^ 2 - 28603 / 1300 * N ≤ #((square r0 c0 N).filter P.covered) := by
  have h := bound34 P hP r0 c0 N
  have h' := (Int.cast_le (R := ℝ)).2 h
  push_cast at h'
  rw [sq]
  linarith

#print axioms bound34
#print axioms theorem4_34

end Bars050
