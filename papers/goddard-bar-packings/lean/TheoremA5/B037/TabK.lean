import B037.Data

/-! Kernel checks of the tables of AMR-2026-037: bounds of `φ` and `Φ`, and the signs of `φ` under the transposition. -/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Bars037B

noncomputable def TL.allP (pr : List ℤ → Bool) : TL → Bool
  | .leaf => true
  | .node l _ v r => pr v && l.allP pr && r.allP pr

noncomputable def TL.allK (pr : ℕ → Bool) : TL → Bool
  | .leaf => true
  | .node l k _ r => pr k && l.allK pr && r.allK pr

/-! ## The bounds -/

noncomputable def phiOK (l : List ℤ) : Bool :=
  match l with
  | [a, b] => Nat.ble (4 * a.natAbs + b.natAbs) 99487401
  | _ => false

noncomputable def potOK (l : List ℤ) : Bool :=
  match l with
  | [v0, vM, v1, v2, v3] => Nat.ble (v0.natAbs + 4 * (vM.natAbs + v1.natAbs + v2.natAbs + v3.natAbs)) 242754736
  | _ => false

theorem Pt_ok0 : Pt_0.allP phiOK = true := by decide +kernel

theorem Pt_ok1 : Pt_1.allP phiOK = true := by decide +kernel

theorem Pt_ok2 : Pt_2.allP phiOK = true := by decide +kernel

theorem Pt_ok3 : Pt_3.allP phiOK = true := by decide +kernel

theorem Pt_ok : Pt.allP phiOK = true := by
  unfold Pt
  simp only [TL.allP, Pt_ok0, Pt_ok1, Pt_ok2, Pt_ok3, Bool.and_true]
  decide +kernel

theorem Ft_ok0 : Ft_0.allP potOK = true := by decide +kernel

theorem Ft_ok1 : Ft_1.allP potOK = true := by decide +kernel

theorem Ft_ok2 : Ft_2.allP potOK = true := by decide +kernel

theorem Ft_ok3 : Ft_3.allP potOK = true := by decide +kernel

theorem Ft_ok : Ft.allP potOK = true := by
  unfold Ft
  simp only [TL.allP, Ft_ok0, Ft_ok1, Ft_ok2, Ft_ok3, Bool.and_true]
  decide +kernel


/-- The pattern with the key `k` (base 7, nine digits). -/
noncomputable def dec9 (k : ℕ) : List ℕ :=
  [k / 7 ^ 8 % 7, k / 7 ^ 7 % 7, k / 7 ^ 6 % 7, k / 7 ^ 5 % 7, k / 7 ^ 4 % 7, k / 7 ^ 3 % 7, k / 7 ^ 2 % 7, k / 7 % 7,
    k % 7]

/-- Both a pattern and its transpose have an entry: the two entries have opposite signs. -/
noncomputable def okq (q : List ℕ) : Bool :=
  match findR Pt q, findR Pt (trP q) with
  | some [a, b], some [a', b'] => decide (a' = -a ∧ b' = -b)
  | _, _ => true

noncomputable def okK (k : ℕ) : Bool :=
  okq (dec9 k) && okq (lrP (dec9 k)) && okq (udP (dec9 k)) && okq (lrP (udP (dec9 k)))

/-- `okK` for the keys in `[lo, hi)`. -/
noncomputable def okKr (lo hi k : ℕ) : Bool := if Nat.blt k lo then true else if Nat.blt k hi then okK k else true

/-- All keys of `Pt` are less than 22995586. -/
theorem Pt_keys : Pt.allK (fun k => Nat.blt k 22995586) = true := by decide +kernel

/-- The checks of `okK`, in 54 parts of at most 100 keys. -/
theorem Pt_tr_0 : Pt.allK (okKr 0 120806) = true := by decide +kernel
theorem Pt_tr_1 : Pt.allK (okKr 120806 482301) = true := by decide +kernel
theorem Pt_tr_2 : Pt.allK (okKr 482301 709352) = true := by decide +kernel
theorem Pt_tr_3 : Pt.allK (okKr 709352 1060414) = true := by decide +kernel
theorem Pt_tr_4 : Pt.allK (okKr 1060414 1070011) = true := by decide +kernel
theorem Pt_tr_5 : Pt.allK (okKr 1070011 1098017) = true := by decide +kernel
theorem Pt_tr_6 : Pt.allK (okKr 1098017 1101211) = true := by decide +kernel
theorem Pt_tr_7 : Pt.allK (okKr 1101211 1112815) = true := by decide +kernel
theorem Pt_tr_8 : Pt.allK (okKr 1112815 1177009) = true := by decide +kernel
theorem Pt_tr_9 : Pt.allK (okKr 1177009 1198900) = true := by decide +kernel
theorem Pt_tr_10 : Pt.allK (okKr 1198900 1215967) = true := by decide +kernel
theorem Pt_tr_11 : Pt.allK (okKr 1215967 1227283) = true := by decide +kernel
theorem Pt_tr_12 : Pt.allK (okKr 1227283 1247060) = true := by decide +kernel
theorem Pt_tr_13 : Pt.allK (okKr 1247060 3425239) = true := by decide +kernel
theorem Pt_tr_14 : Pt.allK (okKr 3425239 3896178) = true := by decide +kernel
theorem Pt_tr_15 : Pt.allK (okKr 3896178 4014934) = true := by decide +kernel
theorem Pt_tr_16 : Pt.allK (okKr 4014934 4132670) = true := by decide +kernel
theorem Pt_tr_17 : Pt.allK (okKr 4132670 4250319) = true := by decide +kernel
theorem Pt_tr_18 : Pt.allK (okKr 4250319 4722452) = true := by decide +kernel
theorem Pt_tr_19 : Pt.allK (okKr 4722452 4838506) = true := by decide +kernel
theorem Pt_tr_20 : Pt.allK (okKr 4838506 4944521) = true := by decide +kernel
theorem Pt_tr_21 : Pt.allK (okKr 4944521 4965759) = true := by decide +kernel
theorem Pt_tr_22 : Pt.allK (okKr 4965759 5059279) = true := by decide +kernel
theorem Pt_tr_23 : Pt.allK (okKr 5059279 5069037) = true := by decide +kernel
theorem Pt_tr_24 : Pt.allK (okKr 5069037 5098079) = true := by decide +kernel
theorem Pt_tr_25 : Pt.allK (okKr 5098079 5101326) = true := by decide +kernel
theorem Pt_tr_26 : Pt.allK (okKr 5101326 5119468) = true := by decide +kernel
theorem Pt_tr_27 : Pt.allK (okKr 5119468 5531632) = true := by decide +kernel
theorem Pt_tr_28 : Pt.allK (okKr 5531632 5572498) = true := by decide +kernel
theorem Pt_tr_29 : Pt.allK (okKr 5572498 5650390) = true := by decide +kernel
theorem Pt_tr_30 : Pt.allK (okKr 5650390 5671310) = true := by decide +kernel
theorem Pt_tr_31 : Pt.allK (okKr 5671310 5688166) = true := by decide +kernel
theorem Pt_tr_32 : Pt.allK (okKr 5688166 7647259) = true := by decide +kernel
theorem Pt_tr_33 : Pt.allK (okKr 7647259 7658355) = true := by decide +kernel
theorem Pt_tr_34 : Pt.allK (okKr 7658355 7688073) = true := by decide +kernel
theorem Pt_tr_35 : Pt.allK (okKr 7688073 7701101) = true := by decide +kernel
theorem Pt_tr_36 : Pt.allK (okKr 7701101 8353628) = true := by decide +kernel
theorem Pt_tr_37 : Pt.allK (okKr 8353628 8377629) = true := by decide +kernel
theorem Pt_tr_38 : Pt.allK (okKr 8377629 8403957) = true := by decide +kernel
theorem Pt_tr_39 : Pt.allK (okKr 8403957 8731952) = true := by decide +kernel
theorem Pt_tr_40 : Pt.allK (okKr 8731952 8866747) = true := by decide +kernel
theorem Pt_tr_41 : Pt.allK (okKr 8866747 8944616) = true := by decide +kernel
theorem Pt_tr_42 : Pt.allK (okKr 8944616 8980654) = true := by decide +kernel
theorem Pt_tr_43 : Pt.allK (okKr 8980654 8995060) = true := by decide +kernel
theorem Pt_tr_44 : Pt.allK (okKr 8995060 13415616) = true := by decide +kernel
theorem Pt_tr_45 : Pt.allK (okKr 13415616 14118077) = true := by decide +kernel
theorem Pt_tr_46 : Pt.allK (okKr 14118077 14143491) = true := by decide +kernel
theorem Pt_tr_47 : Pt.allK (okKr 14143491 14178438) = true := by decide +kernel
theorem Pt_tr_48 : Pt.allK (okKr 14178438 14706668) = true := by decide +kernel
theorem Pt_tr_49 : Pt.allK (okKr 14706668 14745795) = true := by decide +kernel
theorem Pt_tr_50 : Pt.allK (okKr 14745795 17415658) = true := by decide +kernel
theorem Pt_tr_51 : Pt.allK (okKr 17415658 21307052) = true := by decide +kernel
theorem Pt_tr_52 : Pt.allK (okKr 21307052 22951741) = true := by decide +kernel
theorem Pt_tr_53 : Pt.allK (okKr 22951741 22995586) = true := by decide +kernel

