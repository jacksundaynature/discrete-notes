import B037.TabK
import Mathlib.Tactic

/-!
# Properties of the tables of the certificate

* `phi_bound`: `4 |φ| ≤ 99487401 M` for `M ≥ 4` (the constant `a = 99487401/4` of Section 6).
* `pot_bound`: `4 |Φ| ≤ 242754736 M` if the clocks are at most `M` (the constant `b = 60688684`).
* `phi_tr`: `φ` changes its sign under the transposition `TR`, for every pattern of types. The extension of the table by
  the symmetries is consistent: this is checked in the kernel for the images under `K` of all listed patterns.
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Bars037B

theorem TL.find_allP {pr : List ℤ → Bool} : ∀ {t : TL}, t.allP pr = true → ∀ {x : ℕ} {v : List ℤ}, t.find x = some v →
    pr v = true
  | .leaf, _, _, _, h => by simp [TL.find] at h
  | .node l k w r, hA, x, v, h => by
    simp only [TL.allP, Bool.and_eq_true] at hA
    simp only [TL.find] at h
    split_ifs at h with h1 h2
    · exact TL.find_allP hA.1.2 h
    · exact TL.find_allP hA.2 h
    · cases h; exact hA.1.1

theorem TL.find_allK {pr : ℕ → Bool} : ∀ {t : TL}, t.allK pr = true → ∀ {x : ℕ} {v : List ℤ}, t.find x = some v →
    pr x = true
  | .leaf, _, _, _, h => by simp [TL.find] at h
  | .node l k w r, hA, x, v, h => by
    simp only [TL.allK, Bool.and_eq_true] at hA
    simp only [TL.find] at h
    split_ifs at h with h1 h2
    · exact TL.find_allK hA.1.2 h
    · exact TL.find_allK hA.2 h
    · simp only [Nat.blt_eq, not_lt] at h1 h2
      have : x = k := le_antisymm h2 h1
      subst this; exact hA.1.1

theorem findR_allP {pr : List ℤ → Bool} {t : TL} (hA : t.allP pr = true) {q : List ℕ} {l : List ℤ}
    (h : findR t q = some l) : pr l = true := by
  unfold findR at h
  split at h
  · cases h; exact TL.find_allP hA (by assumption)
  · split at h
    · cases h; exact TL.find_allP hA (by assumption)
    · split at h
      · cases h; exact TL.find_allP hA (by assumption)
      · exact TL.find_allP hA h

theorem phiOK_le {a b : ℤ} (h : phiOK [a, b] = true) : 4 * |a| + |b| ≤ 99487401 := by
  simp only [phiOK, Nat.ble_eq] at h
  have h' : ((4 * a.natAbs + b.natAbs : ℕ) : ℤ) ≤ 99487401 := by exact_mod_cast h
  push_cast at h'
  exact h'

theorem potOK_le {v0 vM v1 v2 v3 : ℤ} (h : potOK [v0, vM, v1, v2, v3] = true) :
    |v0| + 4 * (|vM| + |v1| + |v2| + |v3|) ≤ 242754736 := by
  simp only [potOK, Nat.ble_eq] at h
  have h' : ((v0.natAbs + 4 * (vM.natAbs + v1.natAbs + v2.natAbs + v3.natAbs) : ℕ) : ℤ) ≤ 242754736 := by
    exact_mod_cast h
  push_cast at h'
  exact h'

theorem phiAB_bound (q : List ℕ) : 4 * |(phiAB Pt q).1| + |(phiAB Pt q).2| ≤ 99487401 := by
  unfold phiAB
  split
  · rename_i a b h
    exact phiOK_le (findR_allP Pt_ok h)
  · simp
  · split
    · rename_i a b h
      simpa [abs_neg] using phiOK_le (findR_allP Pt_ok h)
    · simp

theorem phi_bound {M : ℕ} (hM : 4 ≤ M) (q : List ℕ) : 4 * |phi Pt M q| ≤ 99487401 * M := by
  have h := phiAB_bound q
  unfold phi
  generalize (phiAB Pt q).1 = a at h ⊢
  generalize (phiAB Pt q).2 = b at h ⊢
  have hM' : (4 : ℤ) ≤ M := by exact_mod_cast hM
  calc 4 * |a * M + b| ≤ 4 * (|a| * M + |b|) := by
        have := abs_add_le (a * M) b
        rw [abs_mul, abs_of_nonneg (by positivity : (0 : ℤ) ≤ M)] at this
        linarith
    _ ≤ (4 * |a| + |b|) * M := by nlinarith [abs_nonneg b, abs_nonneg a]
    _ ≤ 99487401 * M := by nlinarith

theorem fx_bound {M : ℕ} {fr : Bool} {x : Option ℕ} (hx : x.getD 0 ≤ M) (v : ℤ) : |fx fr x v| ≤ |v| * M := by
  unfold fx
  split_ifs
  · rw [abs_mul, Nat.abs_cast]
    exact mul_le_mul_of_nonneg_left (by exact_mod_cast hx) (abs_nonneg v)
  · simp; positivity

theorem pot_bound {K M p0 p1 p2 c0 c1 c2 : ℕ} {x0 x1 x2 : Option ℕ} (hM : 4 ≤ M) (h0 : x0.getD 0 ≤ M)
    (h1 : x1.getD 0 ≤ M) (h2 : x2.getD 0 ≤ M) :
    4 * |(pot Ft K M p0 p1 p2 c0 c1 c2 x0 x1 x2).getD 0| ≤ 242754736 * M := by
  have hM' : (4 : ℤ) ≤ M := by exact_mod_cast hM
  unfold pot
  split
  · rename_i v0 vM v1 v2 v3 h
    have hb := potOK_le (TL.find_allP Ft_ok h)
    simp only [Option.getD_some]
    have e1 := fx_bound (fr := free p0 c0) h0 v1
    have e2 := fx_bound (fr := free p1 c1) h1 v2
    have e3 := fx_bound (fr := free p2 c2) h2 v3
    have eM : |vM * M| = |vM| * M := by rw [abs_mul, Nat.abs_cast]
    have t := abs_add_le (v0 + vM * M + fx (free p0 c0) x0 v1 + fx (free p1 c1) x1 v2) (fx (free p2 c2) x2 v3)
    have t2 := abs_add_le (v0 + vM * M + fx (free p0 c0) x0 v1) (fx (free p1 c1) x1 v2)
    have t3 := abs_add_le (v0 + vM * M) (fx (free p0 c0) x0 v1)
    have t4 := abs_add_le v0 (vM * M)
    nlinarith [abs_nonneg v0, abs_nonneg vM, abs_nonneg v1, abs_nonneg v2, abs_nonneg v3]
  · simp

/-! ## The sign change under the transposition -/

/-- A pattern of nine types. -/
def Pat (q : List ℕ) : Prop := ∃ a0 a1 a2 a3 a4 a5 a6 a7 a8 : ℕ, q = [a0, a1, a2, a3, a4, a5, a6, a7, a8] ∧
  a0 < 7 ∧ a1 < 7 ∧ a2 < 7 ∧ a3 < 7 ∧ a4 < 7 ∧ a5 < 7 ∧ a6 < 7 ∧ a7 < 7 ∧ a8 < 7

theorem LRt_lt {a : ℕ} (h : a < 7) : LRt a < 7 := by unfold LRt; split_ifs <;> omega
theorem UDt_lt {a : ℕ} (h : a < 7) : UDt a < 7 := by unfold UDt; split_ifs <;> omega
theorem TRt_lt {a : ℕ} (h : a < 7) : TRt a < 7 := by unfold TRt; split_ifs <;> simp_all [Nat.blt_eq] <;> omega
theorem LRt_LRt (a : ℕ) : LRt (LRt a) = a := by unfold LRt; split_ifs <;> simp_all [Nat.beq_eq]
theorem UDt_UDt (a : ℕ) : UDt (UDt a) = a := by unfold UDt; split_ifs <;> simp_all [Nat.beq_eq]
theorem TRt_TRt {a : ℕ} (h : a < 7) : TRt (TRt a) = a := by interval_cases a <;> rfl
theorem LRt_UDt (a : ℕ) : LRt (UDt a) = UDt (LRt a) := by
  unfold LRt UDt; split_ifs <;> simp_all [Nat.beq_eq]

theorem dec9_key9 {q : List ℕ} (h : Pat q) : dec9 (key9 q) = q := by
  obtain ⟨a0, a1, a2, a3, a4, a5, a6, a7, a8, rfl, h0, h1, h2, h3, h4, h5, h6, h7, h8⟩ := h
  simp only [key9, List.foldl, dec9, List.cons.injEq, and_true]
  omega

theorem Pat.lr {q : List ℕ} (h : Pat q) : Pat (lrP q) := by
  obtain ⟨a0, a1, a2, a3, a4, a5, a6, a7, a8, rfl, h0, h1, h2, h3, h4, h5, h6, h7, h8⟩ := h
  exact ⟨_, _, _, _, _, _, _, _, _, rfl, LRt_lt h2, LRt_lt h1, LRt_lt h0, LRt_lt h5, LRt_lt h4, LRt_lt h3, LRt_lt h8,
    LRt_lt h7, LRt_lt h6⟩

theorem Pat.ud {q : List ℕ} (h : Pat q) : Pat (udP q) := by
  obtain ⟨a0, a1, a2, a3, a4, a5, a6, a7, a8, rfl, h0, h1, h2, h3, h4, h5, h6, h7, h8⟩ := h
  exact ⟨_, _, _, _, _, _, _, _, _, rfl, UDt_lt h6, UDt_lt h7, UDt_lt h8, UDt_lt h3, UDt_lt h4, UDt_lt h5, UDt_lt h0,
    UDt_lt h1, UDt_lt h2⟩

theorem lr_lr {q : List ℕ} (h : Pat q) : lrP (lrP q) = q := by
  obtain ⟨a0, a1, a2, a3, a4, a5, a6, a7, a8, rfl, -⟩ := h
  simp [lrP, LRt_LRt]

theorem ud_ud {q : List ℕ} (h : Pat q) : udP (udP q) = q := by
  obtain ⟨a0, a1, a2, a3, a4, a5, a6, a7, a8, rfl, -⟩ := h
  simp [udP, UDt_UDt]

theorem lrud_lrud {q : List ℕ} (h : Pat q) : lrP (udP (lrP (udP q))) = q := by
  obtain ⟨a0, a1, a2, a3, a4, a5, a6, a7, a8, rfl, -⟩ := h
  simp [lrP, udP, LRt_UDt, LRt_LRt, UDt_UDt]

theorem tr_tr {q : List ℕ} (h : Pat q) : trP (trP q) = q := by
  obtain ⟨a0, a1, a2, a3, a4, a5, a6, a7, a8, rfl, h0, h1, h2, h3, h4, h5, h6, h7, h8⟩ := h
  simp [trP, TRt_TRt, *]

/-- Every key of `Pt` passes `okK` (from the checks `Pt_tr_j` of `TabK.lean`). -/
theorem okKr_spec {lo hi x : ℕ} {v : List ℤ} (hc : Pt.allK (okKr lo hi) = true) (h : Pt.find x = some v)
    (h1 : lo ≤ x) (h2 : x < hi) : okK x = true := by
  have := TL.find_allK hc h
  unfold okKr at this
  rwa [if_neg (by rw [Nat.blt_eq]; omega), if_pos (by rw [Nat.blt_eq]; omega)] at this

theorem okK_of_find {x : ℕ} {v : List ℤ} (h : Pt.find x = some v) : okK x = true := by
  have hx := TL.find_allK Pt_keys h
  simp only [Nat.blt_eq] at hx
  by_cases h0 : x < 120806
  · exact okKr_spec Pt_tr_0 h (by omega) h0
  by_cases h1 : x < 482301
  · exact okKr_spec Pt_tr_1 h (by omega) h1
  by_cases h2 : x < 709352
  · exact okKr_spec Pt_tr_2 h (by omega) h2
  by_cases h3 : x < 1060414
  · exact okKr_spec Pt_tr_3 h (by omega) h3
  by_cases h4 : x < 1070011
  · exact okKr_spec Pt_tr_4 h (by omega) h4
  by_cases h5 : x < 1098017
  · exact okKr_spec Pt_tr_5 h (by omega) h5
  by_cases h6 : x < 1101211
  · exact okKr_spec Pt_tr_6 h (by omega) h6
  by_cases h7 : x < 1112815
  · exact okKr_spec Pt_tr_7 h (by omega) h7
  by_cases h8 : x < 1177009
  · exact okKr_spec Pt_tr_8 h (by omega) h8
  by_cases h9 : x < 1198900
  · exact okKr_spec Pt_tr_9 h (by omega) h9
  by_cases h10 : x < 1215967
  · exact okKr_spec Pt_tr_10 h (by omega) h10
  by_cases h11 : x < 1227283
  · exact okKr_spec Pt_tr_11 h (by omega) h11
  by_cases h12 : x < 1247060
  · exact okKr_spec Pt_tr_12 h (by omega) h12
  by_cases h13 : x < 3425239
  · exact okKr_spec Pt_tr_13 h (by omega) h13
  by_cases h14 : x < 3896178
  · exact okKr_spec Pt_tr_14 h (by omega) h14
  by_cases h15 : x < 4014934
  · exact okKr_spec Pt_tr_15 h (by omega) h15
  by_cases h16 : x < 4132670
  · exact okKr_spec Pt_tr_16 h (by omega) h16
  by_cases h17 : x < 4250319
  · exact okKr_spec Pt_tr_17 h (by omega) h17
  by_cases h18 : x < 4722452
  · exact okKr_spec Pt_tr_18 h (by omega) h18
  by_cases h19 : x < 4838506
  · exact okKr_spec Pt_tr_19 h (by omega) h19
  by_cases h20 : x < 4944521
  · exact okKr_spec Pt_tr_20 h (by omega) h20
  by_cases h21 : x < 4965759
  · exact okKr_spec Pt_tr_21 h (by omega) h21
  by_cases h22 : x < 5059279
  · exact okKr_spec Pt_tr_22 h (by omega) h22
  by_cases h23 : x < 5069037
  · exact okKr_spec Pt_tr_23 h (by omega) h23
  by_cases h24 : x < 5098079
  · exact okKr_spec Pt_tr_24 h (by omega) h24
  by_cases h25 : x < 5101326
  · exact okKr_spec Pt_tr_25 h (by omega) h25
  by_cases h26 : x < 5119468
  · exact okKr_spec Pt_tr_26 h (by omega) h26
  by_cases h27 : x < 5531632
  · exact okKr_spec Pt_tr_27 h (by omega) h27
  by_cases h28 : x < 5572498
  · exact okKr_spec Pt_tr_28 h (by omega) h28
  by_cases h29 : x < 5650390
  · exact okKr_spec Pt_tr_29 h (by omega) h29
  by_cases h30 : x < 5671310
  · exact okKr_spec Pt_tr_30 h (by omega) h30
  by_cases h31 : x < 5688166
  · exact okKr_spec Pt_tr_31 h (by omega) h31
  by_cases h32 : x < 7647259
  · exact okKr_spec Pt_tr_32 h (by omega) h32
  by_cases h33 : x < 7658355
  · exact okKr_spec Pt_tr_33 h (by omega) h33
  by_cases h34 : x < 7688073
  · exact okKr_spec Pt_tr_34 h (by omega) h34
  by_cases h35 : x < 7701101
  · exact okKr_spec Pt_tr_35 h (by omega) h35
  by_cases h36 : x < 8353628
  · exact okKr_spec Pt_tr_36 h (by omega) h36
  by_cases h37 : x < 8377629
  · exact okKr_spec Pt_tr_37 h (by omega) h37
  by_cases h38 : x < 8403957
  · exact okKr_spec Pt_tr_38 h (by omega) h38
  by_cases h39 : x < 8731952
  · exact okKr_spec Pt_tr_39 h (by omega) h39
  by_cases h40 : x < 8866747
  · exact okKr_spec Pt_tr_40 h (by omega) h40
  by_cases h41 : x < 8944616
  · exact okKr_spec Pt_tr_41 h (by omega) h41
  by_cases h42 : x < 8980654
  · exact okKr_spec Pt_tr_42 h (by omega) h42
  by_cases h43 : x < 8995060
  · exact okKr_spec Pt_tr_43 h (by omega) h43
  by_cases h44 : x < 13415616
  · exact okKr_spec Pt_tr_44 h (by omega) h44
  by_cases h45 : x < 14118077
  · exact okKr_spec Pt_tr_45 h (by omega) h45
  by_cases h46 : x < 14143491
  · exact okKr_spec Pt_tr_46 h (by omega) h46
  by_cases h47 : x < 14178438
  · exact okKr_spec Pt_tr_47 h (by omega) h47
  by_cases h48 : x < 14706668
  · exact okKr_spec Pt_tr_48 h (by omega) h48
  by_cases h49 : x < 14745795
  · exact okKr_spec Pt_tr_49 h (by omega) h49
  by_cases h50 : x < 17415658
  · exact okKr_spec Pt_tr_50 h (by omega) h50
  by_cases h51 : x < 21307052
  · exact okKr_spec Pt_tr_51 h (by omega) h51
  by_cases h52 : x < 22951741
  · exact okKr_spec Pt_tr_52 h (by omega) h52
  exact okKr_spec Pt_tr_53 h (by omega) hx


/-- If the table has an entry for a pattern, the pattern is checked by `okK`. -/
theorem okq_of_found {q : List ℕ} (hq : Pat q) {l : List ℤ} (h : findR Pt q = some l) : okq q = true := by
  have key : ∀ g : List ℕ → List ℕ, Pat (g q) → (∀ x, Pat x → g (g x) = x) → (∀ x, Pat x → Pat (g x)) →
      (∃ v, Pt.find (key9 (g q)) = some v) → (okK (key9 (g q)) = true → okq q = true) → okq q = true :=
    fun g _ _ _ ⟨v, hv⟩ hk => hk (okK_of_find hv)
  unfold findR at h
  split at h
  · rename_i v hv
    refine key id hq (fun x _ => rfl) (fun x hx => hx) ⟨v, hv⟩ fun hk => ?_
    simp only [id, okK, dec9_key9 hq, Bool.and_eq_true] at hk
    exact hk.1.1.1
  · split at h
    · rename_i v hv
      refine key lrP hq.lr (fun x hx => lr_lr hx) (fun x hx => hx.lr) ⟨v, hv⟩ fun hk => ?_
      simp only [okK, dec9_key9 hq.lr, lr_lr hq, Bool.and_eq_true] at hk
      exact hk.1.1.2
    · split at h
      · rename_i v hv
        refine key udP hq.ud (fun x hx => ud_ud hx) (fun x hx => hx.ud) ⟨v, hv⟩ fun hk => ?_
        simp only [okK, dec9_key9 hq.ud, ud_ud hq, Bool.and_eq_true] at hk
        exact hk.1.2
      · have hk := okK_of_find h
        simp only [okK, dec9_key9 hq.ud.lr, Bool.and_eq_true] at hk
        have e : lrP (udP (lrP (udP q))) = q := lrud_lrud hq
        rw [e] at hk
        exact hk.2

theorem phiAB_tr {q : List ℕ} (hq : Pat q) : phiAB Pt (trP q) = ((phiAB Pt q).1 * -1, (phiAB Pt q).2 * -1) := by
  have htr := tr_tr hq
  cases h1 : findR Pt q with
  | none =>
    cases h2 : findR Pt (trP q) with
    | none => simp [phiAB, h1, h2, htr]
    | some l =>
      have hl := findR_allP Pt_ok h2
      match l, hl with
      | [a, b], _ => simp [phiAB, h1, h2]
  | some l =>
    have hl := findR_allP Pt_ok h1
    match l, hl with
    | [a, b], _ =>
      cases h2 : findR Pt (trP q) with
      | none => simp [phiAB, h1, h2, htr]
      | some l' =>
        have hl' := findR_allP Pt_ok h2
        have hok := okq_of_found hq h1
        match l', hl' with
        | [a', b'], _ =>
          simp only [okq, h1, h2, decide_eq_true_eq] at hok
          simp [phiAB, h1, h2, hok.1, hok.2]

/-- `φ` changes its sign under the transposition. -/
theorem phi_tr (M : ℕ) {q : List ℕ} (hq : Pat q) : phi Pt M (trP q) = - phi Pt M q := by
  unfold phi; rw [phiAB_tr hq]; ring

end Bars037B
