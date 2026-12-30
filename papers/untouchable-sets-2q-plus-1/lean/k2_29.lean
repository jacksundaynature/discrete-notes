-- Untouchable sets of size 2q+1 in PG(2,q) for q ≡ 1 (mod 4): partial results — a family of three half-conics, sets on three lines, and Dover's conic question — Theorem 1.
import Mathlib

open scoped Classical

noncomputable def quadSign {F : Type} [Field F] (x : F) : ℤ :=
  if x = 0 then 0 else if IsSquare x then 1 else -1

def conicFamily {F : Type} [Field F] (c : Fin 3 → F) (e : Fin 3 → ℤ) :
    Set (F × F × F) :=
  {p | p = (0,1,0) ∨ p = (1,0,0) ∨ p = (0,0,1) ∨
    (∃ t, quadSign t = -1 ∧ p = (1,0,t)) ∨
    ∃ i y, quadSign y = e i ∧ p = (1,y,c i * y^2)}

def noTangent {F : Type} [Field F] (S : Set (F × F × F)) : Prop :=
  ∀ a b d : F, (a,b,d) ≠ (0,0,0) →
    ¬ ∃! p ∈ S, a * p.1 + b * p.2.1 + d * p.2.2 = 0

section
variable {F : Type} [Field F] [Fintype F] {c : Fin 3 → F} {e : Fin 3 → ℤ}

private lemma qs (x : F) : quadSign x = quadraticChar F x := by
  classical
  by_cases h : x = 0
  · simp [h,quadSign]
  rw [quadSign, if_neg h, ← quadraticChar_one_iff_isSquare h]
  rcases quadraticChar_dichotomy h with ha|ha <;> simp [ha]

private lemma qzero {x : F} (h : quadSign x = 1 ∨ quadSign x = -1) : x ≠ 0 := by
  rintro rfl
  simp [qs] at h

private lemma qmul (x y : F) : quadSign (x*y) = quadSign x * quadSign y := by
  simp only [qs, map_mul]

private lemma qsq {x : F} (h : x ≠ 0) : quadSign (x^2) = 1 := by
  rw [qs,quadraticChar_sq_one' h]

private lemma qneg (hq : Fintype.card F % 4 = 1) (x : F) : quadSign (-x) = quadSign x := by
  have h : quadSign (-1 : F) = 1 := by
    rw [qs, quadraticChar_one_iff_isSquare (by simp), FiniteField.isSquare_neg_one_iff, hq]
    decide
  rw [← neg_one_mul x, qmul, h, one_mul]

private lemma qdiv {x y : F} (h : quadSign y = 1) : quadSign (x/y) = quadSign x := by
  have hy := qzero (Or.inl h)
  simpa [qmul,h] using congrArg quadSign (div_mul_cancel₀ x hy)

private lemma otherPoint {S : Set (F × F × F)} (h : noTangent S)
    (a b d : F) (hn : (a,b,d) ≠ (0,0,0)) (p : F × F × F) (hp : p ∈ S)
    (hl : a*p.1 + b*p.2.1 + d*p.2.2 = 0) :
    ∃ q ∈ S, a*q.1 + b*q.2.1 + d*q.2.2 = 0 ∧ q ≠ p := by
  by_contra! hh
  exact h a b d hn ⟨p, ⟨hp,hl⟩, fun q hq => hh q hq.1 hq.2⟩

private lemma conicHit (h : noTangent (conicFamily c e))
    (m t : F) (p : F × F × F) (hp : p ∈ conicFamily c e)
    (hl : p.2.2 = m*p.2.1 + t*p.1)
    (hY : m = 0 → (0,1,0) = p) (hO : t = 0 → (1,0,0) = p)
    (hX : quadSign t = -1 → (1,0,t) = p) :
    ∃ i y, quadSign y = e i ∧ c i*y^2 = m*y+t ∧ (1,y,c i*y^2) ≠ p := by
  obtain ⟨q,hq,l,ne⟩ := otherPoint h (-t) (-m) 1 (by simp) p hp (by linear_combination hl)
  rcases hq with rfl | rfl | rfl | ⟨x,hx,rfl⟩ | ⟨i,y,hy,rfl⟩ <;> simp only at l
  · exact (ne (hY (by linear_combination -l))).elim
  · exact (ne (hO (by linear_combination -l))).elim
  · simp at l
  · have : x = t := by linear_combination l
    subst x
    exact (ne (hX hx)).elim
  · exact ⟨i,y,hy,by linear_combination l,ne⟩

end

theorem untouchableCriterion (F : Type) [Field F] [Fintype F]
    (hq : Fintype.card F % 4 = 1) (c : Fin 3 → F) (e : Fin 3 → ℤ)
    (hc : Function.Injective c) (hs : ∀ i, quadSign (c i) = 1)
    (he : ∀ i, e i = 1 ∨ e i = -1) :
    noTangent (conicFamily c e) ↔
      ((∃ i, e i = 1) ∧ (∃ j, e j = -1)) ∧
      (∀ z : F, quadSign z = 1 → ∃ i r, r^2 = z / c i ∧ quadSign r = e i) ∧
      (∀ u : F, quadSign u = -1 → ∃ i, quadSign (u + c i) = -1) ∧
      ∀ i, ∃ j, j ≠ i ∧ ∃ s : F, s^2 = c i * (c i - c j) ∧
        quadSign ((c i + s) / c j) = e i * e j := by
  classical
  have hchar : ringChar F ≠ 2 := by
    intro h
    have ha := FiniteField.even_card_of_char_two h
    omega
  have ht : (2 : F) ≠ 0 := by
    exact Ring.two_ne_zero hchar
  have cn (i) := qzero (Or.inl (hs i))
  have en (i) : e i ≠ 0 := by rcases he i with h|h <;> omega
  have yn (i) {y : F} (hy : quadSign y = e i) : y ≠ 0 :=
    qzero (hy.symm ▸ he i)
  have yz (i) {y : F} (hy : quadSign y = e i) : quadSign (c i * y^2) = 1 := by
    rw [qmul, hs, qsq (yn i hy), one_mul]
  constructor
  · intro h
    have vert (y : F) (hy : y ≠ 0) : ∃ i, e i = quadSign y := by
      obtain ⟨p,hp,hl,ne⟩ := otherPoint h (-y) 1 0 (by simp) (0,0,1)
        (Or.inr (Or.inr (Or.inl rfl))) (by simp)
      rcases hp with rfl | rfl | rfl | ⟨x,hx,rfl⟩ | ⟨i,r,hr,rfl⟩ <;> simp [hy] at hl ne
      exact ⟨i,hr.symm.trans (congrArg quadSign (by linear_combination hl))⟩
    refine ⟨⟨?_,?_⟩,?_,?_,?_⟩
    · simpa [qs] using vert 1 one_ne_zero
    · obtain ⟨x,hx⟩ := quadraticChar_exists_neg_one hchar
      rw [← qs] at hx
      simpa only [hx] using vert x (qzero (Or.inr hx))
    · intro z hz
      obtain ⟨i,r,hr,hl,_⟩ := conicHit h 0 z (0,1,0) (Or.inl rfl) (by simp)
        (fun _ => rfl) (fun h => (qzero (Or.inl hz) h).elim) (by omega)
      exact ⟨i,r,(eq_div_iff (cn i)).mpr (by linear_combination hl),hr⟩
    · intro u hu
      have un := qzero (Or.inr hu)
      obtain ⟨i,y,hy,hl,_⟩ := conicHit h (2*u) u (1,0,u)
        (Or.inr (Or.inr (Or.inr (Or.inl ⟨u,hu,rfl⟩)))) (by simp)
        (fun h => (mul_ne_zero ht un h).elim) (fun h => (un h).elim) (fun _ => rfl)
      have hh : (c i*y-u)^2 = u*(u+c i) := by linear_combination c i * hl
      have hn : u+c i ≠ 0 := by
        intro hh'
        have hu' : u = -c i := by linear_combination hh'
        rw [hu',qneg hq,hs] at hu
        omega
      have hne : c i*y-u ≠ 0 := fun h0 => mul_ne_zero un hn (by simpa [h0] using hh.symm)
      have ha := qsq hne
      rw [hh,qmul,hu] at ha
      exact ⟨i,by omega⟩
    · intro i
      obtain ⟨x,hx⟩ : ∃ x : F, quadSign x = e i := by
        rcases he i with hi|hi
        · exact ⟨1,by simp [qs,hi]⟩
        · rw [hi]
          simpa only [qs] using quadraticChar_exists_neg_one hchar
      have xn := yn i hx
      have ez : quadSign (-(c i*x^2)) = 1 := by rw [qneg hq,yz i hx]
      obtain ⟨j,y,hy,hl,ne⟩ := conicHit h (2*c i*x) (-(c i*x^2)) (1,x,c i*x^2)
        (Or.inr (Or.inr (Or.inr (Or.inr ⟨i,x,hx,rfl⟩)))) (by dsimp; ring)
        (fun h => (mul_ne_zero (mul_ne_zero ht (cn i)) xn h).elim)
        (fun h => (qzero (Or.inl ez) h).elim) (by omega)
      have ji : j ≠ i := by
        rintro rfl
        have heq : c j * (y-x)^2 = 0 := by linear_combination hl
        have he' := sub_eq_zero.mp (sq_eq_zero_iff.mp ((mul_eq_zero.mp heq).resolve_left (cn j)))
        exact ne (by rw [he'])
      refine ⟨j,ji,c j*(y/x)-c i,?_,?_⟩
      · field_simp
        linear_combination c j * hl
      · rw [add_sub_cancel, mul_div_cancel_left₀ _ (cn j)]
        have hmul := qmul (y/x) x
        rw [div_mul_cancel₀ _ xn,hy,hx] at hmul
        rcases he i with hi|hi <;> rw [hi] at hmul ⊢ <;> linarith
  · rintro ⟨⟨hplus,hminus⟩,hB,hC,hD⟩
    have pick (x : F) (hx : x ≠ 0) : ∃ i, e i = quadSign x := by
      rcases quadraticChar_dichotomy hx with ha|ha
      · rwa [qs,ha]
      · rwa [qs,ha]
    have axis (t : F) (ht' : quadSign t = -1) :
        (1,0,t) ∈ conicFamily c e :=
      Or.inr (Or.inr (Or.inr (Or.inl ⟨t,ht',rfl⟩)))
    have pt (i) (x : F) (hx : quadSign x = e i) :
        (1,x,c i*x^2) ∈ conicFamily c e :=
      Or.inr (Or.inr (Or.inr (Or.inr ⟨i,x,hx,rfl⟩)))
    have cross (m t : F) (mn : m ≠ 0) (tn : quadSign t = -1) :
        ∃ i y, quadSign y = e i ∧ c i*y^2 = m*y+t := by
      have nz := qzero (Or.inr tn)
      let u := (m/2)^2 / t
      have un : quadSign u = -1 := by
        have a := qmul u t
        rw [show u*t = (m/2)^2 from div_mul_cancel₀ _ nz, qsq (div_ne_zero mn ht),tn] at a
        omega
      obtain ⟨i,hi⟩ := hC u un
      have pos : quadSign (t*(u+c i)) = 1 := by rw [qmul,tn,hi]; norm_num
      obtain ⟨s,hs'⟩ := (quadraticChar_one_iff_isSquare (qzero (Or.inl pos))).mp
        ((qs _).symm.trans pos)
      have eq : s^2 = (m/2)^2 + t*c i := by
        rw [pow_two,← hs',mul_add,mul_comm t u,show u*t = (m/2)^2 from div_mul_cancel₀ _ nz]
      let x := (m/2+s)/c i
      let y := (m/2-s)/c i
      have cx : x*c i = m/2+s := div_mul_cancel₀ _ (cn i)
      have cy : y*c i = m/2-s := div_mul_cancel₀ _ (cn i)
      have prod : c i*(x*y) = -t := by
        apply mul_right_cancel₀ (cn i)
        rw [show c i*(x*y)*c i = (x*c i)*(y*c i) by ring,cx,cy]
        linear_combination -eq
      have signs := congrArg quadSign prod
      rw [qmul,hs,one_mul,qmul,qneg hq,tn] at signs
      have xn : x ≠ 0 := by intro h; simp [h,qs] at signs
      have yn' : y ≠ 0 := by intro h; simp [h,qs] at signs
      have both : quadSign x = e i ∨ quadSign y = e i := by
        have a := quadraticChar_dichotomy xn
        have b := quadraticChar_dichotomy yn'
        rw [← qs] at a b
        rcases he i with hI|hI <;> rcases a with ha|ha <;> rcases b with hb|hb <;>
          simp [ha,hb,hI] at signs ⊢
      rcases both with hx|hy
      · refine ⟨i,x,hx,?_⟩
        apply mul_right_cancel₀ (cn i)
        rw [show c i*x^2*c i = (x*c i)^2 by ring,add_mul,mul_assoc,cx]
        have hm2 : m/2 * 2 = m := div_mul_cancel₀ _ ht
        linear_combination eq + (m/2+s) * hm2
      · refine ⟨i,y,hy,?_⟩
        apply mul_right_cancel₀ (cn i)
        rw [show c i*y^2*c i = (y*c i)^2 by ring,add_mul,mul_assoc,cy]
        have hm2 : m/2 * 2 = m := div_mul_cancel₀ _ ht
        linear_combination eq + (m/2-s) * hm2
    intro a b d hn hu
    obtain ⟨p,⟨hp,hl⟩,uniq⟩ := hu
    have same (q r : F × F × F) (hq' : q ∈ conicFamily c e) (hr : r ∈ conicFamily c e)
        (lq : a*q.1 + b*q.2.1 + d*q.2.2 = 0) (lr : a*r.1 + b*r.2.1 + d*r.2.2 = 0) :
        q = r := (uniq q ⟨hq',lq⟩).trans (uniq r ⟨hr,lr⟩).symm
    have Y : (0,1,0) ∈ conicFamily c e := Or.inl rfl
    have O : (1,0,0) ∈ conicFamily c e := Or.inr (Or.inl rfl)
    have Z : (0,0,1) ∈ conicFamily c e := Or.inr (Or.inr (Or.inl rfl))
    by_cases hd : d = 0
    · subst d
      by_cases hb : b = 0
      · exact (by simpa using same _ _ Y Z (by simp [hb]) (by simp))
      by_cases ha : a = 0
      · exact (by simpa using same _ _ O Z (by simp [ha]) (by simp))
      obtain ⟨i,hi⟩ := pick (-a/b) (div_ne_zero (neg_ne_zero.mpr ha) hb)
      simpa using same _ _ Z (pt i _ hi.symm) (by simp) (by dsimp; field_simp; ring)
    let m := -b/d
    let t := -a/d
    have line (q : F × F × F) :
        a*q.1 + b*q.2.1 + d*q.2.2 = 0 ↔ q.2.2 = m*q.2.1+t*q.1 := by
      dsimp [m,t]
      field_simp
      constructor <;> intro hh <;> linear_combination hh
    rw [line] at hl
    have eqp (q : F × F × F) (hq' : q ∈ conicFamily c e)
        (lq : q.2.2 = m*q.2.1+t*q.1) : q = p := uniq q ⟨hq',(line q).mpr lq⟩
    have onC (i) (x : F) (hx : quadSign x = e i) (l : c i*x^2 = m*x+t) :
        (1,x,c i*x^2) = p := eqp _ (pt i x hx) (by simpa using l)
    by_cases hm : m = 0
    · have ep := eqp _ Y (by simp [hm])
      by_cases tz : t = 0
      · simpa using ep.trans (eqp _ O (by simp [tz])).symm
      rcases quadraticChar_dichotomy tz with h1|h1 <;> rw [← qs] at h1
      · obtain ⟨i,x,hx,hx'⟩ := hB t h1
        simpa using ep.trans (onC i x hx' (by rw [hm,hx,mul_div_cancel₀ _ (cn i)]; ring)).symm
      · simpa using ep.trans (eqp _ (axis t h1) (by simp)).symm
    by_cases tz : t = 0
    · obtain ⟨i,hi⟩ := pick m hm
      have hi' : quadSign (m/c i) = e i := (qdiv (hs i)).trans hi.symm
      have ec := onC i _ hi' (by rw [tz]; field_simp; ring)
      exact yn i hi' (congrArg Prod.fst (congrArg Prod.snd (ec.trans (eqp _ O (by simp [tz])).symm)))
    rcases quadraticChar_dichotomy tz with ht'|ht' <;> rw [← qs] at ht'
    · rcases hp with rfl | rfl | rfl | ⟨u,hu,rfl⟩ | ⟨i,x,hx,rfl⟩ <;> simp [hm,tz,eq_comm (a := (0 : F))] at hl
      · rw [hl] at hu
        omega
      have xn := yn i hx
      have ci := cn i
      let y := m/c i - x
      have ly : c i*y^2 = m*y+t := by
        dsimp [y]
        field_simp
        linear_combination c i * hl
      have prod : c i*(x*y) = -t := by
        dsimp [y]
        field_simp
        linear_combination -hl
      have sign := congrArg quadSign prod
      rw [qmul,hs,one_mul,qmul,hx,qneg hq,ht'] at sign
      have hy : quadSign y = e i := by
        rcases he i with hi|hi <;> rw [hi] at sign ⊢ <;> omega
      have yx : y = x := congrArg Prod.fst (congrArg Prod.snd (onC i y hy ly))
      have tang : m = 2*c i*x := by
        have h := (eq_div_iff (cn i)).mp (show x+x = m/c i by exact (sub_eq_iff_eq_add.mp yx).symm)
        linear_combination -h
      obtain ⟨j,ji,s,hs',sign'⟩ := hD i
      let z := (c i+s)/c j
      have hz : quadSign (x*z) = e j := by
        rw [qmul,hx,show quadSign z = e i * e j from sign']
        rcases he i with hi|hi <;> rw [hi] <;> ring
      have lz : c j*(x*z)^2 = m*(x*z)+t := by
        rw [tang] at hl ⊢
        have cj := cn j
        dsimp [z]
        field_simp
        linear_combination x^2 * hs' + c j * hl
      have hh := onC j _ hz lz
      simp only [Prod.mk.injEq] at hh
      obtain ⟨_,hxz,hc'⟩ := hh
      rw [hxz] at hc'
      exact ji (hc (mul_right_cancel₀ (pow_ne_zero 2 xn) hc'))
    · obtain ⟨i,x,hx,lx⟩ := cross m t hm ht'
      have hh := (onC i x hx lx).trans (eqp _ (axis t ht') (by simp)).symm
      exact yn i hx (congrArg Prod.fst (congrArg Prod.snd hh))

#print axioms untouchableCriterion
