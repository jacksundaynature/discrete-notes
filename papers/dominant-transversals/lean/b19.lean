-- Restrictions on dominant transversals at orders 3 modulo 4 — Theorem 1.
import Mathlib

def integerMate {n : ℕ} (L : Fin n → Fin n → Fin n) : Prop :=
  ∃ w : Fin n → Fin n → ℤ, (∀ i, w i i = 0) ∧
    (∀ i, ∑ j, w i j = 1) ∧ (∀ j, ∑ i, w i j = 1) ∧
    ∀ k, (∑ i, ∑ j, if L i j = k then w i j else 0) = 1

private lemma circleWord {n q : ℕ} [NeZero q] {L : Fin n → Fin n → Fin n}
    (e : Fin n → AddCircle (1 : ℚ)) (he : ∀ i, q • e i = 0)
    (h : ∀ i j, i ≠ j → e i + e j + e (L i j) = 0) :
    ∃ b : Fin n → ZMod q, (∀ i j, i ≠ j → b i + b j + b (L i j) = 0) ∧
      ∃ f : ZMod q →+ AddCircle (1 : ℚ), ∀ i, f (b i) = e i := by
  have hq := Nat.pos_of_ne_zero (NeZero.ne q)
  let u : AddCircle (1 : ℚ) := ↑((1 : ℚ) / q)
  have hu (m : ℕ) : m • u = (↑((m : ℚ) / q * 1) : AddCircle (1 : ℚ)) := by
    unfold u
    rw [← AddCircle.coe_nsmul, nsmul_eq_mul, ← mul_div_assoc, mul_one, mul_one]
  have hqu : q • u = 0 := by
    rw [hu, div_self (by positivity), one_mul, AddCircle.coe_period]
  let f : ZMod q →+ AddCircle (1 : ℚ) :=
    ZMod.lift q ⟨zmultiplesHom _ u, by simpa using hqu⟩
  have hf (m : ℕ) : f m = m • u := by
    rw [← Int.cast_natCast]
    unfold f
    rw [ZMod.lift_coe]
    change (m : ℤ) • u = _
    simp
  have hinj : Function.Injective f := by
    apply (injective_iff_map_eq_zero f).2
    intro a ha
    rw [← ZMod.natCast_zmod_val a, hf, hu, AddCircle.coe_eq_zero_iff] at ha
    obtain ⟨z,hz⟩ := ha
    rw [zsmul_one, mul_one, eq_div_iff (by positivity)] at hz
    have hz' : z * (q : ℤ) = a.val := by exact_mod_cast hz
    rw [← ZMod.natCast_zmod_val a, ZMod.natCast_eq_zero_iff]
    exact_mod_cast (show (q : ℤ) ∣ (a.val : ℤ) from ⟨z, by rw [mul_comm, hz']⟩)
  choose m _ hm using fun i => (AddCircle.nsmul_eq_zero_iff hq).mp (he i)
  have em (i) : f (m i) = e i := (hf _).trans ((hu _).trans (hm i))
  refine ⟨fun i => m i, ?_, f, em⟩
  intro i j hij
  apply hinj
  simp only [map_add, em, map_zero, h i j hij]

private lemma fourEven {n : ℕ} (hn : 5 ≤ n) {L : Fin n → Fin n → Fin n}
    (hr : ∀ i, Function.Bijective (L i)) (hd : ∀ i, L i i = i)
    (b : Fin n → ZMod 4) (h : ∀ i j, i ≠ j → b i + b j + b (L i j) = 0) :
    ∀ i, 2 • b i = 0 := by
  classical
  let C := fun v : ZMod 4 => (Finset.univ.filter fun j => b j = v).card
  have balance (t v : ZMod 4) (ht : 0 < C t) :
      C v + (if -t-v = t then 1 else 0) = C (-t-v) + (if v = t then 1 else 0) := by
    obtain ⟨i,hi⟩ := Finset.card_pos.mp ht
    have hit := (Finset.mem_filter.mp hi).2
    have he (j) : (if b (L i j) = -t-v then 1 else 0 : ℕ) + (if j = i ∧ v = t then 1 else 0) =
        (if b j = v then 1 else 0) + (if j = i ∧ -t-v = t then 1 else 0) := by
      by_cases hij : i = j
      · subst j
        simp [hd, hit, eq_comm, add_comm]
      · have eq : b (L i j) = -t-v ↔ b j = v := by
          have hh := h i j hij
          rw [hit] at hh
          constructor
          · intro hh'
            rw [hh'] at hh
            exact sub_eq_zero.mp (by rw [← hh]; abel)
          · intro hh'
            rw [hh'] at hh
            exact sub_eq_zero.mp (by rw [← hh]; abel)
        simp [Ne.symm hij, eq]
    have es := Finset.sum_congr (s₁ := Finset.univ) rfl (fun j _ => he j)
    have perm := Fintype.sum_bijective (L i) (hr i)
      (fun j => if b (L i j) = -t-v then 1 else 0 : Fin n → ℕ)
      (fun j => if b j = -t-v then 1 else 0 : Fin n → ℕ) (fun _ => rfl)
    rw [Finset.sum_add_distrib, Finset.sum_add_distrib, perm] at es
    have aux (p : Prop) [Decidable p] : (∑ j : Fin n, if j = i ∧ p then 1 else 0 : ℕ) =
        if p then 1 else 0 := by by_cases hp : p <;> simp [hp]
    rw [aux, aux] at es
    simpa only [C, Finset.card_filter] using es.symm
  have total : C 0 + C 1 + C 2 + C 3 = n := by
    have hh := Finset.sum_fiberwise Finset.univ b (fun _ => (1 : ℕ))
    rw [show (Finset.univ : Finset (ZMod 4)) = {0,1,2,3} by decide] at hh
    simp [C, show (0 : ZMod 4) ≠ 1 by decide, show (0 : ZMod 4) ≠ 2 by decide,
      show (0 : ZMod 4) ≠ 3 by decide, show (1 : ZMod 4) ≠ 2 by decide,
      show (1 : ZMod 4) ≠ 3 by decide, show (2 : ZMod 4) ≠ 3 by decide, add_assoc] at hh ⊢
    exact hh
  have e1 : -(1 : ZMod 4) - 1 = 2 := by decide
  have e2 : -(2 : ZMod 4) - 2 = 0 := by decide
  have e3 : -(3 : ZMod 4) - 3 = 2 := by decide
  have e4 : -(1 : ZMod 4) - 0 = 3 := by decide
  have e5 : -(3 : ZMod 4) - 0 = 1 := by decide
  have h1 (p : 0 < C 1) : False := by
    have a := balance 1 1 p
    have b' := balance 1 0 p
    have c : 0 < C 3 → C 3 = C 2 + 1 := by
      intro e
      simpa only [e2,e3, if_true,eq_self, if_neg (show (2 : ZMod 4) ≠ 3 by decide),
        if_neg (show (0 : ZMod 4) ≠ 2 by decide), add_zero] using balance 3 3 e
    have d : 0 < C 2 → C 2 = C 0 + 1 := by
      intro e
      simpa only [e2,e3, if_true,eq_self, if_neg (show (2 : ZMod 4) ≠ 3 by decide),
        if_neg (show (0 : ZMod 4) ≠ 2 by decide), add_zero] using balance 2 2 e
    simp only [e1,e4, if_true,eq_self, if_neg (show (2 : ZMod 4) ≠ 1 by decide),
      if_neg (show (3 : ZMod 4) ≠ 1 by decide), if_neg (show (0 : ZMod 4) ≠ 1 by decide), add_zero] at a b'
    omega
  have hc1 : C 1 = 0 := Nat.eq_zero_of_not_pos h1
  have h3 (p : 0 < C 3) : False := by
    have a := balance 3 3 p
    have b' := balance 3 0 p
    have d : 0 < C 2 → C 2 = C 0 + 1 := by
      intro e
      simpa only [e2,e3, if_true,eq_self, if_neg (show (2 : ZMod 4) ≠ 3 by decide),
        if_neg (show (0 : ZMod 4) ≠ 2 by decide), add_zero] using balance 2 2 e
    simp only [e3,e5, if_true,eq_self, if_neg (show (2 : ZMod 4) ≠ 3 by decide),
      if_neg (show (1 : ZMod 4) ≠ 3 by decide), if_neg (show (0 : ZMod 4) ≠ 3 by decide), add_zero] at a b'
    omega
  intro i
  have pos : 0 < C (b i) := Finset.card_pos.mpr ⟨i, by simp⟩
  have cases4 : ∀ v : ZMod 4, v = 1 ∨ v = 3 ∨ 2 • v = 0 := by decide
  rcases cases4 (b i) with hi | hi | hi
  · exact (h1 (hi ▸ pos)).elim
  · exact (h3 (hi ▸ pos)).elim
  · exact hi

private lemma reduceLabels {n : ℕ} (hn : 5 ≤ n) {L : Fin n → Fin n → Fin n}
    (hr : ∀ i, Function.Bijective (L i)) (hd : ∀ i, L i i = i)
    {H : Type} [AddCommGroup H] (d : Fin n → H)
    (hd0 : (∑ i, d i) ≠ 0) (h2 : 2 • (∑ i, d i) = 0)
    (ht : ∀ i, (n-3) • d i = 0)
    (h : ∀ i j, i ≠ j → d i + d j + d (L i j) = 0) :
    ∃ b : Fin n → ZMod 2, (∀ i j, i ≠ j → b i + b j + b (L i j) = 0) ∧
      (∑ i, b i) ≠ 0 := by
  classical
  obtain ⟨χ,hχ⟩ := CharacterModule.exists_character_apply_ne_zero_of_ne_zero hd0
  let f : H →+ AddCircle (1 : ℚ) := χ
  let e := fun i => f (d i)
  have eh (r : ℕ) (i j) (hij : i ≠ j) :
      r • e i + r • e j + r • e (L i j) = 0 := by
    rw [← smul_add, ← smul_add]
    simp [e, ← map_add, h i j hij]
  have es : ∑ i, e i ≠ 0 := by
    rw [show ∑ i, e i = f (∑ i, d i) by simp [e]]
    exact hχ
  have es2 : 2 • ∑ i, e i = 0 := by
    simp only [e, ← map_sum, ← map_nsmul, h2, map_zero]
  have hex : ∃ m : ℕ, 0 < m ∧ ∀ i, m • e i = 0 :=
    ⟨n-3, by omega, fun i => by simp only [e, ← map_nsmul, ht, map_zero]⟩
  let m := Nat.find hex
  have hm : 0 < m ∧ ∀ i, m • e i = 0 := Nat.find_spec hex
  have hm4 : ¬ 4 ∣ m := by
    rintro ⟨r,hr'⟩
    have he4 (i) : 4 • r • e i = 0 := by rw [← mul_smul, ← hr', hm.2]
    obtain ⟨b,hb,g,hg⟩ := circleWord (fun i => r • e i) he4 (eh r)
    have ev := fourEven hn hr hd b hb
    have le : m ≤ 2*r := Nat.find_min' hex ⟨by omega, fun i => by
      rw [mul_smul, ← hg, ← map_nsmul, ev, map_zero]⟩
    omega
  have hme : Even m := by
    have hms : m • ∑ i, e i = 0 := by simp [Finset.smul_sum, hm.2]
    rcases Nat.even_or_odd m with he | ⟨k,hk⟩
    · exact he
    rw [hk, add_smul, mul_comm, mul_smul, es2, smul_zero, one_smul, zero_add] at hms
    contradiction
  obtain ⟨r,hr'⟩ := hme
  have hor : Odd r := by rw [Nat.odd_iff]; omega
  have he2 (i) : 2 • r • e i = 0 := by rw [← mul_smul, two_mul, ← hr', hm.2]
  obtain ⟨b,hb,g,hg⟩ := circleWord (fun i => r • e i) he2 (eh r)
  refine ⟨b,hb,fun hz => es ?_⟩
  have hz' := congrArg g hz
  rw [map_sum, map_zero] at hz'
  simp_rw [hg, ← Finset.smul_sum] at hz'
  obtain ⟨k,hk⟩ := hor
  rw [hk, add_smul, mul_comm, mul_smul, es2, smul_zero, one_smul, zero_add] at hz'
  exact hz'

private lemma labelSums {n : ℕ} (hn : 5 ≤ n) {L : Fin n → Fin n → Fin n}
    (hr : ∀ i, Function.Bijective (L i)) (hc : ∀ j, Function.Bijective fun i => L i j)
    (hd : ∀ i, L i i = i) {H : Type} [AddCommGroup H] (x y z : Fin n → H)
    (h : ∀ i j, i ≠ j → x i + y j + z (L i j) = 0)
    (hne : (∑ i, (x i + y i + z i)) ≠ 0) :
    ∃ b : Fin n → ZMod 2, (∀ i j, i ≠ j → b i + b j + b (L i j) = 0) ∧
      (∑ i, b i) ≠ 0 := by
  let d := fun i => x i + y i + z i
  let D := ∑ i, d i
  let X := ∑ i, x i
  let Y := ∑ i, y i
  let Z := ∑ i, z i
  have tot : X + Y + Z = D := by simp [D,d,X,Y,Z,Finset.sum_add_distrib]
  have cell (i j) : x i + y j + z (L i j) = if i = j then d i else 0 := by
    split
    · subst j; rw [hd]
    · exact h i j ‹_›
  have row (i) : n • x i + Y + Z = d i := by
    have e := Finset.sum_congr (s₁ := Finset.univ) rfl (fun j _ => cell i j)
    simp only [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
      Finset.sum_ite_eq, Finset.mem_univ, if_true,
      Fintype.sum_bijective (L i) (hr i) (fun j => z (L i j)) z (fun _ => rfl)] at e
    exact e
  have col (j) : X + n • y j + Z = d j := by
    have e := Finset.sum_congr (s₁ := Finset.univ) rfl (fun i _ => cell i j)
    simp only [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
      Finset.sum_ite_eq', Finset.mem_univ, if_true,
      Fintype.sum_bijective (fun i => L i j) (hc j) (fun i => z (L i j)) z (fun _ => rfl)] at e
    exact e
  have symb (k) : X + Y + n • z k = d k := by
    let a := fun i j => if L i j = k then x i else 0
    let b := fun i j => if L i j = k then y j else 0
    have aux (i j) : a i j + b i j + (if L i j = k then z k else 0) =
        if i = k then (if i = j then d k else 0) else 0 := by
      by_cases hij : i = j
      · subst j
        by_cases hi : i = k
        · subst i; simp [a,b,hd,d]
        · simp [a,b,hd,hi]
      · by_cases hl : L i j = k
        · subst k; simp [a,b,hij,h i j hij]
        · simp [a,b,hij,hl]
    have ea (i) : ∑ j, a i j = x i := by
      simpa using Fintype.sum_bijective (L i) (hr i) (a i)
        (fun v => if v = k then x i else 0) (fun _ => rfl)
    have eb (j) : ∑ i, b i j = y j := by
      simpa using Fintype.sum_bijective (fun i => L i j) (hc j) (fun i => b i j)
        (fun v => if v = k then y j else 0) (fun _ => rfl)
    have ez (i) : ∑ j, (if L i j = k then z k else 0) = z k := by
      simpa using Fintype.sum_bijective (L i) (hr i) (fun j => if L i j = k then z k else 0)
        (fun v => if v = k then z k else 0) (fun _ => rfl)
    have e := Finset.sum_congr (s₁ := Finset.univ) rfl fun i _ =>
      Finset.sum_congr (s₁ := Finset.univ) rfl fun j _ => aux i j
    simp only [Finset.sum_add_distrib, ea, ez, Finset.sum_const, Finset.card_univ,
      Fintype.card_fin, Finset.sum_ite_irrel, Finset.sum_ite_eq, Finset.mem_univ,
      if_true, smul_zero] at e
    rw [Finset.sum_comm (f := b), show (∑ j, ∑ i, b i j) = Y by simp [eb,Y]] at e
    simpa using e
  have diag (i) : (n-3) • d i = -(D + D) := by
    have e : n • d i + (D+D) = 3 • d i := by
      calc
        _ = (n • x i + Y + Z) + (X + n • y i + Z) + (X + Y + n • z i) := by
          unfold d
          rw [← tot, smul_add, smul_add]; abel
        _ = _ := by rw [row, col, symb]; abel
    rw [show n = n-3+3 by omega, add_smul] at e
    apply eq_neg_of_add_eq_zero_left
    apply add_right_cancel (b := (3 : ℕ) • d i)
    rw [zero_add, add_right_comm, e]
  have triple (i j) (hij : i ≠ j) : d i + d j + d (L i j) = D + D := by
    rw [← row i, ← col j, ← symb (L i j), ← tot]
    calc
      _ = n • (x i + y j + z (L i j)) + ((X + Y + Z) + (X + Y + Z)) := by
        rw [smul_add, smul_add]; abel
      _ = _ := by rw [h i j hij, smul_zero, zero_add]
  have hnd : n • D = D := by
    have r := Finset.sum_congr (s₁ := Finset.univ) rfl (fun i _ => row i)
    simp only [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
      ← Finset.smul_sum] at r
    rw [← tot, smul_add, smul_add]
    exact r.trans tot.symm
  have h2 : 2 • D = 0 := by
    have e := congrArg (fun a => (n-3) • a) (triple ⟨0,by omega⟩ ⟨1,by omega⟩ (by simp))
    rw [smul_add, smul_add, diag, diag, diag] at e
    have hnd' : n • (D+D) = D+D := by rw [smul_add,hnd]
    rw [show n = n-3+3 by omega, add_smul, ← e] at hnd'
    rw [two_smul, ← hnd']
    abel
  rw [two_smul] at h2
  exact reduceLabels hn hr hd d hne (by rw [two_smul]; exact h2)
    (fun i => by rw [diag,h2,neg_zero]) (fun i j hij => (triple i j hij).trans h2)

private lemma noMateLabels {n : ℕ} (L : Fin n → Fin n → Fin n) (h : ¬ integerMate L) :
    ∃ (H : Type) (_ : AddCommGroup H) (x y z : Fin n → H),
      (∀ i j, i ≠ j → x i + y j + z (L i j) = 0) ∧ (∑ i : Fin n, (x i + y i + z i)) ≠ 0 := by
  classical
  let V := (Fin n → ℤ) × (Fin n → ℤ) × (Fin n → ℤ)
  let T : (Fin n → Fin n → ℤ) →+ ((Fin n → ℤ) × (Fin n → ℤ) × (Fin n → ℤ)) := AddMonoidHom.mk'
    (fun w => (fun i => ∑ j, if i = j then 0 else w i j,
      (fun j => ∑ i, if i = j then 0 else w i j),
      fun k => ∑ i, ∑ j, if i ≠ j ∧ L i j = k then w i j else 0))
    (by
      intro a b
      ext <;> simp only [Prod.mk_add_mk,Pi.add_apply,← Finset.sum_add_distrib]
      · apply Finset.sum_congr rfl; intro u _; split <;> simp
      · apply Finset.sum_congr rfl; intro u _; split <;> simp
      · apply Finset.sum_congr rfl; intro u _
        apply Finset.sum_congr rfl; intro v _; split <;> simp)
  let Q := QuotientAddGroup.mk' T.range
  let v := fun (i j : Fin n) => if i = j then (1 : ℤ) else 0
  let X : Fin n → V := fun i => (v i,0,0)
  let Y : Fin n → V := fun i => (0,v i,0)
  let Z : Fin n → V := fun i => (0,0,v i)
  refine ⟨V ⧸ T.range, inferInstance, fun i => Q (X i), fun i => Q (Y i), fun i => Q (Z i), ?_, ?_⟩
  · intro i j hij
    rw [← map_add, ← map_add]
    apply (QuotientAddGroup.eq_zero_iff _).mpr
    refine ⟨fun a b => if a = i then v j b else 0, ?_⟩
    ext k
    · change (∑ a, if k = a then 0 else if k = i then v j a else 0) = v i k + 0 + 0
      by_cases hk : k = i
      · subst k
        simp [v, show ∀ a, (if i = a then 0 else if j = a then (1 : ℤ) else 0) =
          (if j = a then 1 else 0) by intro a; split_ifs <;> grind]
      · simp [v,hk,Ne.symm hk]
    · change (∑ a, if a = k then 0 else if a = i then v j k else 0) = 0 + v j k + 0
      by_cases hk : j = k
      · subst k
        have eu (a) : (if a = j then (0 : ℤ) else if a = i then v j j else 0) =
            if a = i then 1 else 0 := by simp [v]; grind
        simp only [eu]; simp [v]
      · simp [v,hk]
    · change (∑ a, ∑ b, if a ≠ b ∧ L a b = k then (if a = i then v j b else 0) else 0) =
        0 + 0 + v (L i j) k
      have eu (a b) : (if a ≠ b ∧ L a b = k then (if a = i then v j b else 0) else 0) =
          if a = i then (if b = j then v (L i j) k else 0) else 0 := by
        simp only [v]; split_ifs <;> grind
      simp [eu, Finset.sum_ite_irrel]
  · intro hh
    simp only [← map_add, ← map_sum] at hh
    obtain ⟨w,hw⟩ := (QuotientAddGroup.eq_zero_iff _).mp hh
    refine h ⟨fun i j => if i = j then 0 else w i j, by simp, ?_, ?_, ?_⟩
    · intro i
      have e := congrArg (fun a : V => a.1 i) hw
      simpa [T,AddMonoidHom.mk',X,Y,Z,v,Prod.fst_sum,Prod.snd_sum, Prod.mk_add_mk,Finset.sum_apply] using e
    · intro j
      have e := congrArg (fun a : V => a.2.1 j) hw
      simpa [T,AddMonoidHom.mk',X,Y,Z,v,Prod.fst_sum,Prod.snd_sum, Prod.mk_add_mk,Finset.sum_apply] using e
    · intro k
      have e := congrArg (fun a : V => a.2.2 k) hw
      have eu (i j) : (if L i j = k then if i = j then 0 else w i j else 0) =
          if i ≠ j ∧ L i j = k then w i j else 0 := by split_ifs <;> grind
      simp only [eu]
      simpa [T,AddMonoidHom.mk',X,Y,Z,v,Prod.fst_sum,Prod.snd_sum, Prod.mk_add_mk,Finset.sum_apply] using e

private lemma wordParity {n : ℕ} (b : Fin n → ZMod 2) :
    Odd (Finset.univ.filter fun i => b i ≠ 0).card ↔ (∑ i, b i) ≠ 0 := by
  have e : ∑ i, b i = ((Finset.univ.filter fun i => b i ≠ 0).card : ZMod 2) := by
    rw [Finset.card_filter, Nat.cast_sum]
    apply Finset.sum_congr rfl
    intro i _
    have h : ∀ x : ZMod 2, x = ↑(if x ≠ 0 then 1 else 0 : ℕ) := by decide
    exact h _
  rw [e, Ne, ZMod.natCast_eq_zero_iff, Nat.dvd_iff_mod_eq_zero, Nat.odd_iff]
  omega

private lemma wordClosed {n : ℕ} {L : Fin n → Fin n → Fin n}
    (hr : ∀ i, Function.Bijective (L i)) (hc : ∀ j, Function.Bijective fun i => L i j)
    (hd : ∀ i, L i i = i) :
    (∃ b : Fin n → ZMod 2,
      (∀ i j, i ≠ j → b i + b j + b (L i j) = 0) ∧
      Odd (Finset.univ.filter fun i => b i ≠ 0).card) ↔
    n % 4 = 1 ∧ ∃ A : Finset (Fin n), A.card = (n-1)/2 ∧
      ∀ i ∈ A, ∀ j ∈ A, L i j ∈ A := by
  classical
  constructor
  · rintro ⟨b,h,ho⟩
    let A := Finset.univ.filter fun i => b i = 0
    let B := Finset.univ.filter fun i => b i ≠ 0
    have ht : A.card + B.card = n := by
      simpa using (Finset.card_filter_add_card_filter_not (s := Finset.univ) (fun i => b i = 0))
    rw [Nat.odd_iff] at ho
    change B.card % 2 = 1 at ho
    obtain ⟨i,hi⟩ := Finset.card_pos.mp (show 0 < B.card by omega)
    have hbi := (Finset.mem_filter.mp hi).2
    have hj (j) : L i j ∈ A ↔ j ∈ B.erase i := by
      by_cases he : i = j
      · subst j; simp [A,hd,hbi]
      · have aux : ∀ a b c : ZMod 2, a ≠ 0 → a+b+c = 0 → (c = 0 ↔ b ≠ 0) := by decide
        simp [A,B,Ne.symm he,aux _ _ _ hbi (h i j he)]
    have eq : (B.erase i).card = A.card := by
      apply Finset.card_bij (fun j _ => L i j)
      · exact fun j hj' => (hj j).2 hj'
      · exact fun j _ k _ hjk => (hr i).1 hjk
      · intro k hk
        obtain ⟨j,rfl⟩ := (hr i).2 k
        exact ⟨j,(hj j).1 hk,rfl⟩
    rw [Finset.card_erase_of_mem hi] at eq
    refine ⟨by omega,A,by omega,?_⟩
    intro u hu v hv
    by_cases he : u = v
    · subst v; rwa [hd]
    have hz := h u v he
    rw [(Finset.mem_filter.mp hu).2,(Finset.mem_filter.mp hv).2,zero_add,zero_add] at hz
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,hz⟩
  · rintro ⟨hn,A,ha,closed⟩
    let b := fun i => if i ∈ A then (0 : ZMod 2) else 1
    refine ⟨b,?_,?_⟩
    · intro i j hij
      have mix (u v) (hu : u ∈ A) (hv : v ∉ A) : L u v ∉ A := by
        have sub : A.image (L u) ⊆ A := Finset.image_subset_iff.mpr (closed u hu)
        have eq := Finset.eq_of_subset_of_card_le sub
          (by rw [Finset.card_image_of_injective _ (hr u).1])
        intro hh
        obtain ⟨w,hw,hw'⟩ := Finset.mem_image.mp (eq.symm ▸ hh : L u v ∈ A.image (L u))
        exact hv ((hr u).1 hw' ▸ hw)
      have mix' (u v) (hu : u ∉ A) (hv : v ∈ A) : L u v ∉ A := by
        have sub : A.image (fun w => L w v) ⊆ A :=
          Finset.image_subset_iff.mpr (fun w hw => closed w hw v hv)
        have eq := Finset.eq_of_subset_of_card_le sub
          (by rw [Finset.card_image_of_injective _ (hc v).1])
        intro hh
        rw [← eq] at hh
        obtain ⟨w,hw,hw'⟩ := Finset.mem_image.mp hh
        exact hu (by rwa [← (hc v).1 hw'])
      have two : (1 : ZMod 2) + 1 = 0 := by decide
      by_cases hi : i ∈ A
      · by_cases hj : j ∈ A
        · simp [b,hi,hj,closed i hi j hj]
        · simp [b,hi,hj,mix i j hi hj,two]
      · by_cases hj : j ∈ A
        · simp [b,hi,hj,mix' i j hi hj,two]
        · have sub : A.image (L i) ⊆ Aᶜ.erase i := by
            apply Finset.image_subset_iff.mpr
            intro v hv
            exact Finset.mem_erase.mpr ⟨fun hh => hij (by
              have hv' := (hr i).1 (hh.trans (hd i).symm)
              exact (hi (hv' ▸ hv)).elim), Finset.mem_compl.mpr (mix' i v hi hv)⟩
          have eq := Finset.eq_of_subset_of_card_le sub (by
            rw [Finset.card_image_of_injective _ (hr i).1,
              Finset.card_erase_of_mem (Finset.mem_compl.mpr hi), Finset.card_compl,
              Fintype.card_fin]; omega)
          have hin : L i j ∈ A := by
            by_contra hu
            have hh : L i j ∈ Aᶜ.erase i := Finset.mem_erase.mpr
              ⟨fun hh => hij ((hr i).1 ((hd i).trans hh.symm)), Finset.mem_compl.mpr hu⟩
            rw [← eq] at hh
            obtain ⟨w,hw,hw'⟩ := Finset.mem_image.mp hh
            exact hj ((hr i).1 hw' ▸ hw)
          simp [b,hi,hj,hin,two]
    · have eq : (Finset.univ.filter fun i => b i ≠ 0) = Aᶜ := by
        ext i; simp [b]
      rw [eq,Finset.card_compl,Fintype.card_fin,Nat.odd_iff]
      omega


theorem diagonalObstruction (n : ℕ) (hn : 5 ≤ n) (L : Fin n → Fin n → Fin n)
    (hr : ∀ i, Function.Bijective (L i)) (hc : ∀ j, Function.Bijective fun i => L i j)
    (hd : ∀ i, L i i = i) :
    let oddWord := ∃ b : Fin n → ZMod 2,
      (∀ i j, i ≠ j → b i + b j + b (L i j) = 0) ∧
      Odd (Finset.univ.filter fun i => b i ≠ 0).card
    let labels := ∃ (H : Type) (_ : AddCommGroup H) (x y z : Fin n → H),
      (∀ i j, i ≠ j → x i + y j + z (L i j) = 0) ∧ (∑ i : Fin n, (x i + y i + z i)) ≠ 0
    (¬ integerMate L ↔ labels) ∧ (labels ↔ oddWord) ∧
    (oddWord ↔ n % 4 = 1 ∧ ∃ A : Finset (Fin n), A.card = (n-1)/2 ∧
      ∀ i ∈ A, ∀ j ∈ A, L i j ∈ A) ∧
    (oddWord → ∀ σ : Equiv.Perm (Fin n), Function.Bijective (fun i => L i (σ i)) →
      ∃ i, σ i = i) := by
  classical
  dsimp only
  have obs (b : Fin n → ZMod 2) (_hb : ∀ i j, i ≠ j → b i + b j + b (L i j) = 0)
      (ho : Odd (Finset.univ.filter fun i => b i ≠ 0).card) :
      (∑ i, (b i + b i + b i)) ≠ 0 := by
    have ht : ∀ t : ZMod 2, t+t+t = t := by decide
    simpa only [ht] using (wordParity b).mp ho
  have via (h : ¬ integerMate L) := noMateLabels L h
  have toWord {H : Type} [AddCommGroup H] (x y z : Fin n → H)
      (h : ∀ i j, i ≠ j → x i + y j + z (L i j) = 0)
      (hne : (∑ i, (x i + y i + z i)) ≠ 0) :
      ∃ b : Fin n → ZMod 2, (∀ i j, i ≠ j → b i + b j + b (L i j) = 0) ∧
        Odd (Finset.univ.filter fun i => b i ≠ 0).card := by
    obtain ⟨b,hb,hs⟩ := labelSums hn hr hc hd x y z h hne
    exact ⟨b,hb,(wordParity b).mpr hs⟩
  refine ⟨⟨via,?_⟩,⟨?_,?_⟩,wordClosed hr hc hd,?_⟩
  · rintro ⟨H,inst,x,y,z,h,hne⟩ ⟨w,hw,hwx,hwy,hwz⟩
    apply hne
    have zero (i j) : w i j • (x i + y j + z (L i j)) = 0 := by
      by_cases hij : i = j
      · subst j; rw [hw, zero_smul]
      · rw [h i j hij, smul_zero]
    have sx (i) : ∑ j, w i j • x i = x i := by rw [← Finset.sum_smul,hwx,one_smul]
    have sy (j) : ∑ i, w i j • y j = y j := by rw [← Finset.sum_smul,hwy,one_smul]
    have sz : ∑ i, ∑ j, w i j • z (L i j) = ∑ k, z k := by
      calc
        _ = ∑ i, ∑ j, ∑ k, (if L i j = k then w i j else 0) • z k := by
          simp [ite_smul]
        _ = ∑ k, ∑ i, ∑ j, (if L i j = k then w i j else 0) • z k := by
          have perm (i) : ∑ j, ∑ k, (if L i j = k then w i j else 0) • z k =
              ∑ k, ∑ j, (if L i j = k then w i j else 0) • z k := Finset.sum_comm
          simp_rw [perm]
          rw [Finset.sum_comm]
        _ = _ := by simp_rw [← Finset.sum_smul,hwz,one_smul]
    have e : (∑ i, ∑ j, w i j • (x i + y j + z (L i j))) = 0 := by simp [zero]
    simp only [smul_add,Finset.sum_add_distrib,sx,sz] at e
    rw [Finset.sum_comm (f := fun i j => w i j • y j)] at e
    simpa only [Finset.sum_add_distrib,sy] using e
  · rintro ⟨H,inst,x,y,z,h,hne⟩
    exact toWord x y z h hne
  · rintro ⟨b,hb,ho⟩
    exact ⟨ZMod 2,inferInstance,b,b,b,hb,obs b hb ho⟩
  · rintro ⟨b,hb,ho⟩ σ hs
    by_contra! hf
    have e := Finset.sum_congr (s₁ := Finset.univ) rfl (fun i _ => hb i (σ i) (Ne.symm (hf i)))
    rw [Finset.sum_add_distrib,Finset.sum_add_distrib,Equiv.sum_comp σ b,
      Fintype.sum_bijective (fun i => L i (σ i)) hs (fun i => b (L i (σ i))) b (fun _ => rfl),
      Finset.sum_const_zero] at e
    exact obs b hb ho (by rw [Finset.sum_add_distrib,Finset.sum_add_distrib]; exact e)

#print axioms diagonalObstruction
