-- Two inequivalent minimum arc colorings of the affine plane in even order — Theorem.
import Mathlib

namespace ArcColoring
noncomputable section
open scoped Classical

abbrev Pt (K : Type) := K × K

variable {K : Type} [Field K] [Fintype K]

def proper {α : Type} (f : Pt K → α) : Prop :=
  ∀ (p v : Pt K), v ≠ 0 → ∀ a : α,
    (Finset.univ.filter fun t : K => f (p + t • v) = a).card ≤ 2

def hyperoval (e : K) (x : Pt K) : Prop :=
  x = 0 ∨ x.1 ^ 2 + x.1 * x.2 + e * x.2 ^ 2 = 1

def fromMark (e : K) (p : Pt K) (f : Pt K → Kˣ) : Prop :=
  ∀ x b, f x = b ↔ if b = 1 then hyperoval e x else
    ∃ y, hyperoval e y ∧ y ≠ p ∧ x = p + (b : K) • (y - p)

def optimal (f : Pt K → Kˣ) : Prop :=
  proper f ∧ (∀ b, (Finset.univ.filter fun x => f x = b).card =
    Fintype.card K + (if b = 1 then 2 else 1)) ∧
  ∀ n : ℕ, ∀ g : Pt K → Fin n, proper g → Fintype.card K - 1 ≤ n

def affineMatch (f g : Pt K → Kˣ) : Prop :=
  ∃ (A : Pt K ≃ᵃ[K] Pt K) (π : Equiv.Perm Kˣ), ∀ x, g (A x) = π (f x)

def equivalent (f g : Pt K → Kˣ) : Prop :=
  ∃ (σ : K ≃+* K) (A : Pt K ≃ᵃ[K] Pt K) (π : Equiv.Perm Kˣ),
    ∀ x, g (A (σ x.1, σ x.2)) = π (f x)


private theorem radial {S : Pt K → Prop}
    (h : ∀ p v : Pt K, v ≠ 0 → (Finset.univ.filter fun t : K => S (p + t • v)).card ≤ 2)
    (p : Pt K) (hp : S p) (v : Pt K) (hv : v ≠ 0)
    (a b : K) (ha : a ≠ 0) (hb : b ≠ 0) (h1 : S (p+a • v)) (h2 : S (p+b • v)) :
    a = b := by
  by_contra hab
  have hs : ({0,a,b} : Finset K) ⊆ Finset.univ.filter fun t : K => S (p+t • v) := by
    intro x hx
    simp only [Finset.mem_insert,Finset.mem_singleton] at hx
    rcases hx with rfl | rfl | rfl <;> simp [hp,h1,h2]
  have ht := (Finset.card_le_card hs).trans (h p v hv)
  simp [Ne.symm ha, Ne.symm hb, hab] at ht

private theorem dilInj (S : Finset (Pt K))
    (h : ∀ p v : Pt K, v ≠ 0 → (Finset.univ.filter fun t : K => p+t • v ∈ S).card ≤ 2)
    (p : Pt K) (hp : p ∈ S) :
    Set.InjOn (fun z : Kˣ × Pt K => p + (z.1 : K) • (z.2 - p))
      (↑((Finset.univ : Finset Kˣ) ×ˢ S.erase p) : Set (Kˣ × Pt K)) := by
  rintro ⟨a,x⟩ hx ⟨b,y⟩ hy he
  simp only [Finset.mem_coe,Finset.mem_product, Finset.mem_univ, true_and,Finset.mem_erase] at hx hy
  have e : (a : K) • (x-p) = (b : K) • (y-p) := add_left_cancel he
  have e' : p + ((b : K)⁻¹ * (a : K)) • (x-p) = y := by
    rw [mul_smul,e,inv_smul_smul₀ b.ne_zero,add_sub_cancel]
  have H := radial (S := fun z => z ∈ S) (by
    intro u v hv
    apply le_trans _ (h u v hv)
    apply Finset.card_le_card
    intro i hi
    simp at hi ⊢; exact hi) p hp (x-p) (sub_ne_zero.mpr hx.1)
    1 ((b : K)⁻¹ * (a : K)) one_ne_zero (mul_ne_zero (inv_ne_zero b.ne_zero) a.ne_zero)
    (by simp only [one_smul, add_sub_cancel]; exact hx.2) (by rw [e']; exact hy.2)
  rw [← H, one_smul,add_sub_cancel] at e'
  subst y
  have hab : a = b := Units.ext ((inv_mul_eq_one₀ b.ne_zero).mp H.symm).symm
  rw [hab]
private theorem arcBound (S : Finset (Pt K))
    (h : ∀ p v : Pt K, v ≠ 0 → (Finset.univ.filter fun t : K => p+t • v ∈ S).card ≤ 2) :
    S.card ≤ Fintype.card K + 2 := by
  by_cases hn : S.Nonempty
  · obtain ⟨p,hp⟩ := hn
    have hh : ((Finset.univ : Finset Kˣ) ×ˢ S.erase p).card ≤
        ((Finset.univ : Finset (Pt K)).erase p).card := by
      apply Finset.card_le_card_of_injOn _ _ (dilInj S h p hp)
      rintro ⟨b,x⟩ hx
      simp only [Finset.mem_coe,Finset.mem_product,Finset.mem_erase] at hx ⊢
      exact ⟨by simpa using smul_ne_zero b.ne_zero (sub_ne_zero.mpr hx.2.1), Finset.mem_univ _⟩
    rw [Finset.card_product,Finset.card_univ,Fintype.card_units,Finset.card_erase_of_mem hp,
      Finset.card_erase_of_mem (Finset.mem_univ _),Finset.card_univ,Fintype.card_prod] at hh
    have hq := Fintype.one_lt_card (α := K)
    by_contra! hc
    have hi := Nat.mul_le_mul_left (Fintype.card K - 1) (show Fintype.card K+2 ≤ S.card-1 by omega)
    have he : (Fintype.card K - 1) * (Fintype.card K+2) + 2 =
        Fintype.card K * Fintype.card K + Fintype.card K := by
      rw [Nat.sub_mul]; have := Nat.mul_le_mul_right (Fintype.card K+2) (show 1 ≤ Fintype.card K by omega)
      simp only [Nat.mul_add, Nat.one_mul] at *
      omega
    rw [show (Fintype.card K - 1) * (Fintype.card K+2) = Fintype.card K * Fintype.card K + Fintype.card K - 2 by omega] at hi
    have h2 := Nat.mul_le_mul (show 2 ≤ Fintype.card K by omega) (show 2 ≤ Fintype.card K by omega)
    omega
  · simp [Finset.not_nonempty_iff_eq_empty.mp hn]

private theorem minColors (n : ℕ) (g : Pt K → Fin n) (h : proper g) :
    Fintype.card K - 1 ≤ n := by
  have hs := Finset.sum_card_fiberwise_eq_card_filter (Finset.univ : Finset (Pt K)) Finset.univ g
  have hl : ∑ j : Fin n, (Finset.univ.filter fun x => g x = j).card ≤
      ∑ _j : Fin n, (Fintype.card K + 2) := by
    apply Finset.sum_le_sum
    intro j _
    apply arcBound
    intro p v hv
    apply le_trans _ (h p v hv j)
    apply Finset.card_le_card
    intro i hi
    simp at hi ⊢
    exact hi
  rw [hs] at hl
  simp [Pt] at hl
  by_contra! hc
  have hn : n+2 ≤ Fintype.card K := by omega
  have hi := Nat.mul_le_mul_right (Fintype.card K+2) hn
  rw [Nat.add_mul,Nat.mul_add (Fintype.card K)] at hi
  nlinarith

omit [Fintype K] in
private theorem sumZero [CharP K 2] {a b : K} : a + b = 0 ↔ a = b := by
  rw [← eq_neg_iff_add_eq_zero, CharTwo.neg_eq]

private theorem anis [CharP K 2] (e : K) (he : ∀ t : K, t^2+t ≠ e)
    (v : Pt K) (hv : v ≠ 0) : v.1^2 + v.1*v.2 + e*v.2^2 ≠ 0 := by
  intro h
  by_cases h2 : v.2 = 0
  · simp [h2] at h
    exact hv (Prod.ext h h2)
  · apply he (v.1/v.2)
    apply (mul_right_cancel₀ (pow_ne_zero 2 h2))
    rw [sumZero.mp h |>.symm]
    field_simp

private theorem arcH [CharP K 2] (e : K) (he : ∀ t : K, t^2+t ≠ e)
    (p v : Pt K) (hv : v ≠ 0) :
    (Finset.univ.filter fun t : K => hyperoval e (p+t • v)).card ≤ 2 := by
  by_contra! h
  obtain ⟨a,ha,b,hb,c,hc,hab,hac,hbc⟩ := Finset.two_lt_card.mp h
  replace ha := (Finset.mem_filter.mp ha).2
  replace hb := (Finset.mem_filter.mp hb).2
  replace hc := (Finset.mem_filter.mp hc).2
  have inj (i j : K) (h : p+i • v = p+j • v) : i = j :=
    smul_left_injective K hv (add_left_cancel h)
  have hz (i j k : K) (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k)
      (hi : p+i • v = 0) (hj : hyperoval e (p+j • v)) (hk : hyperoval e (p+k • v)) : False := by
    have hj' := hj.resolve_left (fun hh => hij (inj _ _ (hi.trans hh.symm)))
    have hk' := hk.resolve_left (fun hh => hik (inj _ _ (hi.trans hh.symm)))
    have hu : p = -(i • v) := eq_neg_of_add_eq_zero_left hi
    rw [hu,add_comm (-(i • v)), ← sub_eq_add_neg,← sub_smul] at hj' hk'
    simp only [Prod.smul_fst,Prod.smul_snd,smul_eq_mul] at hj' hk'
    have hsq : (j-i)^2 = (k-i)^2 := by
      apply mul_right_cancel₀ (anis e he v hv)
      linear_combination hj' - hk'
    have hz' : (j-i + (k-i))^2 = 0 := by rw [CharTwo.add_sq,hsq,CharTwo.add_self_eq_zero]
    exact hjk (sub_left_inj.mp (sumZero.mp (sq_eq_zero_iff.mp hz')))
  rcases ha with h | ha
  · exact hz a b c hab hac hbc h hb hc
  rcases hb with h | hb
  · exact hz b a c hab.symm hbc hac h (.inr ha) hc
  rcases hc with h | hc
  · exact hz c a b hac.symm hbc.symm hab h (.inr ha) (.inr hb)
  simp only [Prod.fst_add,Prod.snd_add,Prod.smul_fst,Prod.smul_snd,smul_eq_mul] at ha hb hc
  apply mul_ne_zero (mul_ne_zero (mul_ne_zero (sub_ne_zero.mpr hab)
    (sub_ne_zero.mpr hac)) (sub_ne_zero.mpr hbc)) (anis e he v hv)
  linear_combination (b-c)*ha - (a-c)*hb + (a-b)*hc
private theorem covers [CharP K 2] (e : K) (he : ∀ t : K, t^2+t ≠ e)
    (p : Pt K) (hp : hyperoval e p) (x : Pt K) (hx : x ≠ p) :
    ∃ b : Kˣ, ∃ y, hyperoval e y ∧ y ≠ p ∧ x = p + (b : K) • (y-p) := by
  let v := x-p
  have hv : v ≠ 0 := sub_ne_zero.mpr hx
  let a := v.1^2 + v.1*v.2 + e*v.2^2
  have ha : a ≠ 0 := anis e he v hv
  suffices ∃ u : K, u ≠ 0 ∧ hyperoval e (p + u • v) by
    obtain ⟨u,hu,hy⟩ := this
    refine ⟨(Units.mk0 u hu)⁻¹,p+u • v,hy,by simpa using smul_ne_zero hu hv,?_⟩
    simp [hu,v]
  rcases hp with hp|hp
  · subst p
    have hinj : Function.Injective (fun z : K => z^2) := by
      intro x y h
      exact sumZero.mp (sq_eq_zero_iff.mp (by rw [CharTwo.add_sq]; exact sumZero.mpr h))
    obtain ⟨u, hu⟩ := Finite.surjective_of_injective hinj a⁻¹
    change u^2 = a⁻¹ at hu
    refine ⟨u,fun h => by rw [h,zero_pow (by decide : 2 ≠ 0)] at hu; exact inv_ne_zero ha hu.symm, .inr ?_⟩
    simp only [zero_add,Prod.smul_fst,Prod.smul_snd,smul_eq_mul]
    convert inv_mul_cancel₀ ha using 1
    rw [← hu]
    dsimp [a]
    ring
  · let l := p.1*v.2 + v.1*p.2
    by_cases hl : l = 0
    · have hh : p.1*v.2 = v.1*p.2 := sumZero.mp hl
      by_cases h2 : v.2 = 0
      · have h1 : v.1 ≠ 0 := fun h => hv (Prod.ext h h2)
        have hp2 : p.2 = 0 := (mul_eq_zero.mp (by rw [← hh,h2,mul_zero])).resolve_left h1
        have hp1 : p.1 ≠ 0 := by intro h; simp [hp2,h] at hp
        refine ⟨-p.1/v.1,div_ne_zero (neg_ne_zero.mpr hp1) h1,.inl ?_⟩
        ext <;> simp [h2,hp2,h1]
      · have hp2 : p.2 ≠ 0 := by
          intro h
          have h1 : p.1 = 0 := (mul_eq_zero.mp (by rw [hh,h,mul_zero])).resolve_right h2
          simp [h,h1] at hp
        refine ⟨-p.2/v.2,div_ne_zero (neg_ne_zero.mpr hp2) h2,.inl ?_⟩
        ext
        · simp only [Prod.fst_add,Prod.smul_fst,smul_eq_mul,Prod.fst_zero]
          field_simp
          linear_combination hh
        · simp [h2]
    · refine ⟨l/a,div_ne_zero hl ha,.inr ?_⟩
      simp only [Prod.fst_add,Prod.snd_add,Prod.smul_fst,Prod.smul_snd,smul_eq_mul,CharTwo.add_sq]
      calc
        _ = (p.1^2 + p.1*p.2 + e*p.2^2) + (l/a)*l + (l/a)^2*a := by dsimp [l,a]; ring
        _ = 1 := by rw [hp,add_assoc, sumZero.mpr (show l/a*l = (l/a)^2*a by field_simp), add_zero]
private theorem makeMark [CharP K 2] (e : K) (he : ∀ t : K, t^2+t ≠ e)
    (p : Pt K) (hp : hyperoval e p) :
    ∃ f, fromMark e p f ∧ optimal f := by
  have ex (x : Pt K) : ∃ b : Kˣ, x ≠ p →
      ∃ y, hyperoval e y ∧ y ≠ p ∧ x = p + (b : K) • (y-p) := by
    by_cases hx : x = p
    · exact ⟨1, fun h => (h hx).elim⟩
    obtain ⟨b,h⟩ := covers e he p hp x hx
    exact ⟨b,fun _ => h⟩
  choose B hB using ex
  let f : Pt K → Kˣ := fun x => if x = p then 1 else B x
  have eqB (x : Pt K) (b : Kˣ) :
      f x = b ↔ (x = p ∧ b = 1) ∨ ∃ y, hyperoval e y ∧ y ≠ p ∧ x = p + (b : K) • (y-p) := by
    constructor
    · rintro rfl
      by_cases h : x = p
      · exact .inl ⟨h,by simp [f,h]⟩
      · simp only [f, if_neg h]
        exact .inr (hB x h)
    · rintro (⟨rfl,rfl⟩ | ⟨y,hy,hy',rfl⟩)
      · simp [f]
      have hx : p + (b : K) • (y-p) ≠ p := by
        simpa using smul_ne_zero b.ne_zero (sub_ne_zero.mpr hy')
      rw [show f _ = _ from if_neg hx]
      obtain ⟨z,hz,hz',hzx⟩ := hB _ hx
      let S := Finset.univ.filter (hyperoval e)
      have hh : ∀ u v : Pt K, v ≠ 0 → (Finset.univ.filter fun i : K => u+i • v ∈ S).card ≤ 2 := by
        intro u v hv
        apply le_trans _ (arcH e he u v hv)
        apply Finset.card_le_card
        intro i hi
        simpa [S] using hi
      have h := dilInj S hh p (by simp [S,hp])
        (x₁ := (b,y)) (x₂ := (B (p+(b : K) • (y-p)),z))
        (by simp [S,hy,hy']) (by simp [S,hz,hz']) hzx
      exact (congrArg Prod.fst h).symm
  have hf : fromMark e p f := by
    intro x b
    rw [eqB]
    split
    · subst b
      simp only [Units.val_one,one_smul,add_sub_cancel]
      constructor
      · rintro (⟨rfl,_⟩ | ⟨y,h,_,rfl⟩) <;> assumption
      · intro h
        by_cases hx : x = p
        · exact .inl ⟨hx,trivial⟩
        · exact .inr ⟨x,h,hx,rfl⟩
    · simp_all only [and_false,false_or]
  refine ⟨f,hf,?_,?_,minColors⟩
  all_goals unfold fromMark at hf
  · intro u v hv b
    by_cases hb : b = 1
    · subst b
      apply le_trans _ (arcH e he u v hv)
      apply Finset.card_le_card
      intro i hi
      simp at hi ⊢
      simpa using (hf _ 1).mp hi
    · apply le_trans _ (arcH e he (p + (b : K)⁻¹ • (u-p)) ((b : K)⁻¹ • v)
        (smul_ne_zero (inv_ne_zero b.ne_zero) hv))
      apply Finset.card_le_card
      intro i hi
      simp at hi
      have hi' := (hf _ b).mp hi
      rw [if_neg hb] at hi'
      obtain ⟨y,hy,_,hyx⟩ := hi'
      have hc : p + (b : K)⁻¹ • (u-p) + i • (b : K)⁻¹ • v = y := by
        rw [add_assoc, smul_comm i, ← smul_add, sub_add_eq_add_sub,hyx,add_sub_cancel_left,
          inv_smul_smul₀ b.ne_zero,add_sub_cancel]
      simp [hc,hy]
  · let S := Finset.univ.filter (hyperoval e)
    have hpS : p ∈ S := by simp [S,hp]
    have hc (b : Kˣ) : (Finset.univ.filter fun x => f x = b).card =
        (S.erase p).card + (if b = 1 then 1 else 0) := by
      let u : Pt K → Pt K := fun y => p + (b : K) • (y-p)
      have hin : Function.Injective u := by
        intro y z h
        exact sub_left_inj.mp (smul_right_injective _ b.ne_zero (add_left_cancel h))
      have heq : (Finset.univ.filter fun x => f x = b) =
          if b = 1 then S else (S.erase p).image u := by
        ext x
        by_cases hb : b = 1
        · simp [S,hf,hb]
        · simp only [S,Finset.mem_filter, Finset.mem_univ,true_and,hf,if_neg hb,Finset.mem_image,
            Finset.mem_erase,u]
          constructor
          · rintro ⟨y,h,h',rfl⟩
            exact ⟨y,⟨h',h⟩,rfl⟩
          · rintro ⟨y,⟨h',h⟩,rfl⟩
            exact ⟨y,h,h',rfl⟩
      rw [heq]
      split
      · have := Finset.card_pos.mpr (show S.Nonempty from ⟨p,hpS⟩)
        rw [Finset.card_erase_of_mem hpS]
        omega
      · rw [Finset.card_image_of_injective _ hin,Nat.add_zero]
    have hs := Finset.sum_card_fiberwise_eq_card_filter (Finset.univ : Finset (Pt K)) Finset.univ f
    simp_rw [hc] at hs
    rw [Finset.sum_add_distrib] at hs
    simp [Pt,Fintype.card_units] at hs
    have ht : (S.erase p).card = Fintype.card K + 1 := by
      apply Nat.eq_of_mul_eq_mul_left (show 0 < Fintype.card K-1 by have := Fintype.one_lt_card (α := K); omega)
      simp only [Nat.mul_add, Nat.sub_mul,Nat.one_mul,Nat.mul_one] at *
      have := Fintype.one_lt_card (α := K)
      apply Nat.succ.inj
      rw [Nat.succ_eq_add_one,hs,Nat.succ_eq_add_one,add_assoc,Nat.sub_add_cancel (by omega),
          Nat.sub_add_cancel (Nat.le_mul_of_pos_right _ (by omega))]
    intro b
    rw [hc,ht]
    split <;> omega
private theorem transitiveH [CharP K 2] (e : K) (p : Pt K)
    (hp : p.1^2 + p.1*p.2 + e*p.2^2 = 1) :
    ∃ A : Pt K ≃ₗ[K] Pt K, A (1,0) = p ∧ ∀ x, hyperoval e (A x) ↔ hyperoval e x := by
  let L : Pt K →ₗ[K] Pt K := {
    toFun := fun x => (p.1*x.1+e*p.2*x.2,p.2*x.1+(p.1+p.2)*x.2)
    map_add' := by intros; ext <;> simp <;> ring
    map_smul' := by intros; ext <;> simp <;> ring }
  have hL : Function.Injective L := by
    intro x y h
    have h1 := congrArg Prod.fst h
    have h2 := congrArg Prod.snd h
    simp [L] at h1 h2
    have hdet : p.1*(p.1+p.2)-e*p.2*p.2 = 1 := by
      rw [sub_eq_add_neg,CharTwo.neg_eq]
      convert hp using 1
      ring
    ext
    · apply mul_left_cancel₀ (show p.1*(p.1+p.2)-e*p.2*p.2 ≠ 0 by rw [hdet]; exact one_ne_zero)
      linear_combination (p.1+p.2)*h1 - e*p.2*h2
    · apply mul_left_cancel₀ (show p.1*(p.1+p.2)-e*p.2*p.2 ≠ 0 by rw [hdet]; exact one_ne_zero)
      linear_combination p.1*h2 - p.2*h1
  refine ⟨LinearEquiv.ofInjectiveEndo L hL,?_,?_⟩
  · change L (1,0) = p
    simp [L]
  · intro x
    change hyperoval e (L x) ↔ _
    have hh : (L x).1^2 + (L x).1*(L x).2 + e*(L x).2^2 =
        x.1^2 + x.1*x.2 + e*x.2^2 := by
      simp only [L,LinearMap.coe_mk,AddHom.coe_mk,CharTwo.add_sq]
      have htwo : (2 : K) = 0 := by simpa using CharP.cast_eq_zero K 2
      linear_combination (x.1^2+x.1*x.2+e*x.2^2)*hp + (p.1*e*p.2*x.2^2 + e*p.2^2*x.2^2)*htwo
    simp only [hyperoval,hh,show L x = 0 ↔ x = 0 from by simp [map_eq_zero_iff L hL]]

private theorem markMatch (e : K) (p : Pt K) (h g : Pt K → Kˣ)
    (hh : fromMark e p h) (hg : fromMark e (1,0) g)
    (A : Pt K ≃ₗ[K] Pt K) (hA : A (1,0) = p)
    (hhyp : ∀ x, hyperoval e (A x) ↔ hyperoval e x) : affineMatch h g := by
  refine ⟨A.symm.toAffineEquiv,Equiv.refl _,?_⟩
  intro x
  obtain ⟨z,rfl⟩ := A.surjective x
  change g (A.symm (A z)) = h (A z)
  rw [A.symm_apply_apply]
  have hx := (hh (A z) (h (A z))).mp rfl
  apply (hg z _).mpr
  by_cases hb : h (A z) = 1
  · rw [if_pos hb] at hx ⊢
    exact (hhyp z).mp hx
  · rw [if_neg hb] at hx ⊢
    obtain ⟨y,hy,hy',he⟩ := hx
    obtain ⟨v,rfl⟩ := A.surjective y
    refine ⟨v,(hhyp v).mp hy,fun hv => hy' (by rw [hv,hA]),A.injective ?_⟩
    rw [map_add,map_smul,map_sub,hA,← he]
open Polynomial in
private theorem quadraticTest (e a c : K) (u v w : Pt K)
    (hq : 8 ≤ Fintype.card K)
    (h : ∀ t : K, let d := t^2+t+e
                  (d*u.1 + (t*v.1+w.1))^2 +
                    (d*u.1+(t*v.1+w.1))*(d*u.2+(t*v.2+w.2)) +
                    a*(d*u.2+(t*v.2+w.2))^2 = c*d^2) :
    u.1^2 + u.1*u.2 + a*u.2^2 = c := by
  let D : K[X] := X^2+X+C e
  let U := D*C u.1 + (X*C v.1+C w.1)
  let V := D*C u.2 + (X*C v.2+C w.2)
  let R := U^2 + U*V + C a*V^2 - C c*D^2
  have hz : R = 0 := by
    apply Polynomial.eq_zero_of_natDegree_lt_card_of_eval_eq_zero R (f := id) Function.injective_id
    · intro t
      simp only [R,U,V,D,id_eq,eval_sub,eval_add,eval_mul,eval_pow,eval_X,eval_C,sub_eq_zero]
      exact h t
    · apply lt_of_le_of_lt _ hq
      dsimp [R,U,V,D]
      compute_degree!
  have hh := congrArg (fun z : K[X] => z.coeff 4) hz
  simp only [R,U,V,D,pow_two] at hh
  simp [Polynomial.coeff_mul,Finset.Nat.antidiagonal_succ,Polynomial.coeff_X] at hh
  simpa [pow_two] using sub_eq_zero.mp hh
private theorem apartH [CharP K 2] (e : K) (he : ∀ t : K, t^2+t ≠ e)
    (hq : 8 ≤ Fintype.card K) (f g : Pt K → Kˣ)
    (hf : fromMark e 0 f) (hg : fromMark e (1,0) g) : ¬ equivalent f g := by
  rintro ⟨σ,A,π,hm⟩
  obtain ⟨b,hb⟩ : ∃ b : Kˣ, b ∉ ({1,π 1} : Finset Kˣ) := by
    by_contra! h
    have hh := Finset.card_le_card (show (Finset.univ : Finset Kˣ) ⊆ {1,π 1} from fun b _ => h b)
    rw [Finset.card_univ,Fintype.card_units] at hh
    have := Finset.card_le_two (a := (1 : Kˣ)) (b := π 1)
    omega
  simp only [Finset.mem_insert,Finset.mem_singleton,not_or] at hb
  let a := π.symm b
  have ha : a ≠ 1 := fun h => hb.2 (by rw [← h]; exact (π.apply_symm_apply b).symm)
  let E : Pt K := (1,0)
  have level (z : Pt K) : g z = b ↔
      (A.symm z).1^2 + (A.symm z).1*(A.symm z).2 + σ e*(A.symm z).2^2 = (σ (a : K))^2 := by
    let x : Pt K := (σ.symm (A.symm z).1,σ.symm (A.symm z).2)
    have hmatch : g z = π (f x) := by simpa [x] using hm x
    rw [hmatch,← Equiv.eq_symm_apply, hf, if_neg ha]
    have hh : (A.symm z).1^2 + (A.symm z).1*(A.symm z).2 + σ e*(A.symm z).2^2 = (σ (a : K))^2 ↔
        x.1^2+x.1*x.2+e*x.2^2 = (a : K)^2 := by
      rw [← σ.injective.eq_iff (a := x.1^2+x.1*x.2+e*x.2^2)]
      simp [x]
    rw [hh]
    change (∃ y, hyperoval e y ∧ y ≠ 0 ∧ x = 0 + (a : K) • (y-0)) ↔ _
    simp only [sub_zero, zero_add]
    constructor
    · rintro ⟨y,hy,hy',hyx⟩
      rw [hyx]
      simp only [Prod.smul_fst,Prod.smul_snd,smul_eq_mul]
      linear_combination (a : K)^2 * (hy.resolve_left hy')
    · intro h
      have hx : x ≠ 0 := by
        intro h0
        simp [h0] at h
        exact pow_ne_zero 2 a.ne_zero h.symm
      refine ⟨(a : K)⁻¹ • x,.inr ?_,smul_ne_zero (inv_ne_zero a.ne_zero) hx,
        (smul_inv_smul₀ a.ne_zero x).symm⟩
      simp only [Prod.smul_fst,Prod.smul_snd,smul_eq_mul]
      have han := a.ne_zero
      field_simp
      linear_combination h
  let u := A.symm E
  let v := A.symm.linear ((b : K) • ((1,0) : Pt K))
  let w := A.symm.linear ((b : K) • ((0,1) : Pt K))
  have hgoal : g E = b := by
    apply (level E).mpr
    apply quadraticTest e (σ e) ((σ (a : K))^2) u v w hq
    intro t
    let d := t^2+t+e
    have hd : d ≠ 0 := fun h => he t (sumZero.mp h)
    let y := E + d⁻¹ • ((t,1) : Pt K)
    have hy : hyperoval e y := by
      right
      simp only [y,E,Prod.fst_add,Prod.snd_add,Prod.smul_fst,Prod.smul_snd,smul_eq_mul,
        zero_add,mul_one,CharTwo.add_sq,one_pow]
      calc
        _ = 1 + (d⁻¹ + (d⁻¹)^2*d) := by dsimp [d]; ring
        _ = 1 := by rw [sumZero.mpr (show d⁻¹ = (d⁻¹)^2*d by field_simp),add_zero]
    have hne : y ≠ E := by
      simpa [y] using smul_ne_zero (inv_ne_zero hd) (show ((t,1) : Pt K) ≠ 0 by simp)
    have hx := (level (E + (b : K) • (y-E))).mp
      ((hg _ b).mpr (by rw [if_neg hb.1]; exact ⟨y,hy,hne,rfl⟩))
    have heq : A.symm (E + (b : K) • (y-E)) = u + d⁻¹ • (t • v + w) := by
      have hm' : ∀ z : Pt K, A.symm (E + z) = u + A.symm.linear z := by
        intro z
        rw [add_comm,add_comm u]
        exact A.symm.map_vadd E z
      rw [hm',show y-E = d⁻¹ • ((t,1) : Pt K) by simp [y], smul_comm (b : K),
        map_smul,show ((t,1) : Pt K) = t • ((1,0) : Pt K) + (0,1) by ext <;> simp,
        smul_add,smul_comm (b : K) t,map_add,map_smul]
    rw [heq] at hx
    simp only [Prod.fst_add,Prod.snd_add,Prod.smul_fst,Prod.smul_snd,smul_eq_mul] at hx
    change (d*u.1 + (t*v.1+w.1))^2 + (d*u.1+(t*v.1+w.1))*(d*u.2+(t*v.2+w.2)) +
      σ e*(d*u.2+(t*v.2+w.2))^2 = (σ (a : K))^2*d^2
    have hmul (x y : K) : d*x+y = d*(x+d⁻¹*y) := by rw [mul_add,mul_inv_cancel_left₀ hd]
    rw [hmul u.1,hmul u.2]
    linear_combination d^2*hx
  have hE := (hg E 1).mpr (by simp [hyperoval,E])
  exact hb.1 (hgoal.symm.trans hE)
theorem twoMinimumArcColorings (K : Type) [Field K] [Fintype K]
    (r : ℕ) (hr : 3 ≤ r) (hq : Fintype.card K = 2 ^ r) :
    ∀ e : K, (∀ t : K, t ^ 2 + t ≠ e) →
      ∃ f g : Pt K → Kˣ, fromMark e 0 f ∧ fromMark e (1, 0) g ∧
        optimal f ∧ optimal g ∧ ¬ equivalent f g ∧
        ∀ p, hyperoval e p → ∃ h, fromMark e p h ∧ optimal h ∧
          (affineMatch h f ∨ affineMatch h g) := by
  have hc : ringChar K = 2 := FiniteField.even_card_iff_char_two.mpr (by
    rw [hq]
    exact Nat.mod_eq_zero_of_dvd (dvd_pow_self _ (by omega)))
  haveI : CharP K 2 := hc ▸ ringChar.charP K
  have hn : 8 ≤ Fintype.card K := hq.symm ▸ Nat.pow_le_pow_right (by decide : 0 < 2) hr
  intro e he
  obtain ⟨f,hf,of'⟩ := makeMark e he 0 (.inl rfl)
  obtain ⟨g,hg,og⟩ := makeMark e he (1,0) (.inr (by simp))
  refine ⟨f,g,hf,hg,of',og,apartH e he hn f g hf hg,?_⟩
  intro p hp
  obtain ⟨h,hh,oh⟩ := makeMark e he p hp
  refine ⟨h,hh,oh,?_⟩
  rcases hp with rfl | hq'
  · left
    refine ⟨AffineEquiv.refl K _,Equiv.refl _,?_⟩
    intro x
    change f x = h x
    exact (hf x _).mpr ((hh x _).mp rfl)
  · obtain ⟨A,hA,hi⟩ := transitiveH e p hq'
    exact .inr (markMatch e p h g hh hg A hA hi)

#print axioms twoMinimumArcColorings
