-- Routing to two loss servers by a stale snapshot: when it hurts and the best bias — Theorem 2.
import Mathlib

abbrev Servers := Bool × Bool
abbrev Snapshot := Servers × Servers
def busy (x : Bool) : ℝ := if x then 1 else 0

def generatorLoss (a r : ℝ) (p : Servers → ℝ) (f : Snapshot → ℝ) (z : Snapshot) : ℝ :=
  let x := z.1
  let s := z.2
  let change := fun y => f (y,s) - f z
  a*p s*change (true,x.2) + a*(1-p s)*change (x.1,true) +
    busy x.1*change (false,x.2) + busy x.2*change (x.1,false) + r*(f (x,x)-f z)

def stationaryLoss (a r : ℝ) (p : Servers → ℝ) (π : Snapshot → ℝ) : Prop :=
  (∀ s, p s ∈ Set.Icc 0 1) ∧ (∀ z, 0 ≤ π z) ∧ ∑ z, π z = 1 ∧
    ∀ f, ∑ z, π z * generatorLoss a r p f z = 0

def blockedRate (p : Servers → ℝ) (π : Snapshot → ℝ) : ℝ :=
  ∑ z, π z * (p z.2 * busy z.1.1 + (1-p z.2) * busy z.1.2)

private lemma existsLaw (a r : ℝ) (ha : 0 < a) (hr : 0 < r)
    (p : Servers → ℝ) (hp : ∀ s, p s ∈ Set.Icc 0 1) :
    ∃ π, stationaryLoss a r p π := by
  classical
  let e := fun y x : Snapshot => if x = y then (1:ℝ) else 0
  let row := fun x y : Snapshot => generatorLoss a r p (e y) x
  have rep (f : Snapshot → ℝ) (x : Snapshot) :
      generatorLoss a r p f x = ∑ y, row x y * f y := by
    simp only [row,generatorLoss,e,add_mul,sub_mul,mul_sub]
    simp only [Finset.sum_add_distrib,Finset.sum_sub_distrib, mul_ite, mul_zero,mul_one]
    simp [Finset.sum_ite_eq]
  have mem : (0 : Snapshot → ℝ) ∈ convexHull ℝ (Set.range row) := by
    by_contra h
    obtain ⟨L,u,hu,hL⟩ := geometric_hahn_banach_point_closed (convex_convexHull _ _)
      ((Set.finite_range row).isCompact_convexHull ℝ).isClosed h
    let f := fun y => L (e y)
    obtain ⟨x,_,hx⟩ := Finset.exists_max_image Finset.univ f Finset.univ_nonempty
    have hx' (y) := sub_nonpos.mpr (hx y (Finset.mem_univ y))
    have neg : generatorLoss a r p f x ≤ 0 := by
      have h1 := (hp x.2).1
      have h2 := sub_nonneg.mpr (hp x.2).2
      have b1 : 0 ≤ busy x.1.1 := by unfold busy; split <;> norm_num
      have b2 : 0 ≤ busy x.1.2 := by unfold busy; split <;> norm_num
      unfold generatorLoss
      dsimp only
      repeat' first | apply add_nonpos | exact mul_nonpos_of_nonneg_of_nonpos (by positivity) (hx' _)
    have er : row x = ∑ y, row x y • e y := by
      ext i
      simp [Finset.sum_apply,e]
    have pos := hL (row x) (subset_convexHull ℝ _ (Set.mem_range_self x))
    rw [er,map_sum] at pos
    simp only [map_smul,smul_eq_mul] at pos
    rw [map_zero] at hu
    rw [rep] at neg
    exact (hu.trans pos).not_ge neg
  rw [convexHull_range_eq_exists_affineCombination] at mem
  obtain ⟨S,w,hw,hw1,hrow⟩ := mem
  rw [Finset.affineCombination_eq_linear_combination _ _ _ hw1] at hrow
  refine ⟨fun z => if z ∈ S then w z else 0,hp,fun z => ?_,?_,?_⟩
  · dsimp only
    split
    · exact hw _ ‹_›
    · exact le_rfl
  · simpa [← Finset.sum_filter] using hw1
  intro f
  simp only [ite_mul,zero_mul,← Finset.sum_filter,Finset.filter_mem_eq_inter,
    Finset.univ_inter]
  simp_rw [rep,Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_eq_zero
  intro i _
  simp_rw [← mul_assoc, ← Finset.sum_mul]
  have hh := congrFun hrow i
  simp only [Finset.sum_apply,Pi.smul_apply,smul_eq_mul, Pi.zero_apply] at hh
  rw [hh,zero_mul]

private lemma splitMinimum (x y X Y c : ℝ) (hx : 0 < x) (hy : 0 < y)
    (hX : 0 < X) (hY : 0 < Y) (hc : 0 < c)
    (he : x+y = X+Y) (h : 0 ≤ (X-x)*(c*Y-X)) :
    c^2/X + 1/Y ≤ c^2/x + 1/y := by
  have e : c^2/x + 1/y - (c^2/X + 1/Y) =
      c^2*(X-x)^2/(x*X^2) + (Y-y)^2/(y*Y^2) +
      (X-x)*(c*Y-X)*(c*Y+X)/(X^2*Y^2) := by
    have ey : y = X+Y-x := by linarith
    field_simp
    rw [ey]
    ring
  have hpos := mul_nonneg h (by positivity : 0 ≤ c*Y+X)
  exact sub_nonneg.mp (e.ge.trans' (by positivity))

private lemma squareMinimum (a r : ℝ) (ha : 0 < a) (hr : 0 < r)
    (p : Servers → ℝ) (hp : ∀ s, p s ∈ Set.Icc 0 1) (s : Servers) :
    4/(a+2*(r+1)) ≤ 1/(r+1+a*p s) + 1/(r+1+a*(1-p s)) := by
  have h0 := (hp s).1
  have h1 := sub_nonneg.mpr (hp s).2
  have e := splitMinimum (r+1+a*p s) (r+1+a*(1-p s)) ((a+2*(r+1))/2)
    ((a+2*(r+1))/2) 1 (by positivity) (by positivity) (by positivity) (by positivity)
    (by norm_num) (by ring) (by simp)
  norm_num at e
  convert e using 1
  · field_simp; ring
  · simp
private lemma oneBusy (a r w t b : ℝ) (ha : 0 < a) (_hr : 0 < r) (hw : 1 < w)
    (ew : w^2 = r+1) (ht : t ∈ Set.Icc 0 1) (hb : b ∈ Set.Icc 0 a)
    (opt : (r+1+a*t = w*(r+1+a*(1-t))) ∨
      (t = 1 ∧ r+1+a*t ≤ w*(r+1+a*(1-t)))) :
    (r+1)/(r+1+a*t) + 1/(r+1+a*(1-t)) ≤ (r+1)/(r+1+b) + 1/(r+1+(a-b)) := by
  have h0 := ht.1
  have h1 := sub_nonneg.mpr ht.2
  have h2 := hb.1
  have h3 := sub_nonneg.mpr hb.2
  have w0 : 0 < w := by linarith
  simp only [← ew]
  apply splitMinimum _ _ _ _ w (by positivity) (by positivity) (by positivity)
    (by positivity) w0 (by ring)
  rcases opt with e|⟨e,h⟩
  · rw [← ew] at e
    rw [← e, sub_self,mul_zero]
  · rw [← ew] at h
    exact mul_nonneg (by rw [e]; linarith) (sub_nonneg.mpr h)

private lemma snapshotIdentity (a r : ℝ) (ha : 0 < a) (hr : 0 < r)
    (p : Servers → ℝ) (hp : ∀ s, p s ∈ Set.Icc 0 1) (K : Servers → ℝ) :
    ∃ g : Snapshot → ℝ, ∀ z,
      generatorLoss a r p g z = r * (K z.1 - (a+r+2)*busy z.1.1*busy z.1.2 +
        (a+2*(r+1)+r*(busy z.2.1*busy z.2.2-busy z.2.1-busy z.2.2) -
          (a+r+1)*((r+1-r*busy z.2.2)/(r+1+a*(1-p z.2)) +
            (r+1-r*busy z.2.1)/(r+1+a*p z.2))) - K z.2) := by
  let P := fun (x s : Servers) =>
    r * busy x.1 * busy x.2 +
      a*p s*((r*busy x.2 + a*(1-p s))/(r+1+a*(1-p s))) +
      a*(1-p s)*((r*busy x.1 + a*p s)/(r+1+a*p s))
  refine ⟨fun z => P z.1 z.2 + (K z.2 - P z.2 z.2),?_⟩
  rintro ⟨⟨x,y⟩,s⟩
  have h0 := (hp s).1
  have h1 := sub_nonneg.mpr (hp s).2
  have hA : 0 < r+1+a*p s := by positivity
  have hB : 0 < r+1+a*(1-p s) := by positivity
  have hP : P s s = a+2*(r+1)+r*(busy s.1*busy s.2-busy s.1-busy s.2) -
      (a+r+1)*((r+1-r*busy s.2)/(r+1+a*(1-p s)) +
        (r+1-r*busy s.1)/(r+1+a*p s)) := by
    unfold P
    field_simp
    ring
  rw [← hP]
  simp only [generatorLoss, add_sub_cancel]
  unfold P
  cases x <;> cases y <;> simp [busy] <;> field_simp <;> ring
private lemma lossReduction (a r A B C : ℝ) (ha : 0 < a) (hr : 0 < r)
    (K : Servers → ℝ)
    (hK : ∀ x, K x = A*((1-busy x.1)*(1-busy x.2)) +
      B*(busy x.1+busy x.2-2*busy x.1*busy x.2) + C*(busy x.1*busy x.2))
    (p : Servers → ℝ) (π : Snapshot → ℝ) (hπ : stationaryLoss a r p π) :
    ∃ e d : ℝ, 0 ≤ e ∧ 0 ≤ d ∧ (1+a)*e+d = 1 ∧
      a*(1-blockedRate p π) = a*e+2*d ∧
      (let N := fun s : Servers => a+2*(r+1)+r*(busy s.1*busy s.2-busy s.1-busy s.2) -
          (a+r+1)*((r+1-r*busy s.2)/(r+1+a*(1-p s)) +
            (r+1-r*busy s.1)/(r+1+a*p s))
       ((∀ s, N s ≤ K s) → (a+r+2-C)*d ≤ (A+a*B)*e) ∧
       ((∀ s, N s = K s) → (a+r+2-C)*d = (A+a*B)*e)) := by
  let E := fun z : Snapshot => (1-busy z.1.1)*(1-busy z.1.2)
  let D := fun z : Snapshot => busy z.1.1*busy z.1.2
  let T := fun z : Snapshot => busy z.1.1 + busy z.1.2
  let e := ∑ z, π z * E z
  let d := ∑ z, π z * D z
  let t := ∑ z, π z * T z
  have he : 0 ≤ e := by
    apply Finset.sum_nonneg
    intro z _
    apply mul_nonneg (hπ.2.1 z)
    simp only [E,busy]; split_ifs <;> norm_num
  have hd : 0 ≤ d := by
    apply Finset.sum_nonneg
    intro z _
    apply mul_nonneg (hπ.2.1 z)
    simp only [D,busy]; split_ifs <;> norm_num
  have norm : e+t-d=1 := by
    unfold e t d
    rw [← Finset.sum_add_distrib,← Finset.sum_sub_distrib,← hπ.2.2.1]
    apply Finset.sum_congr rfl
    intro z _
    unfold E T D
    ring
  have ge (z : Snapshot) : generatorLoss a r p E z = T z - 2*D z - a*E z := by
    rcases z with ⟨⟨x,y⟩,s⟩
    cases x <;> cases y <;> simp [generatorLoss,E,T,D,busy] <;> ring
  have gt (z : Snapshot) : generatorLoss a r p T z =
      a - a*(p z.2 * busy z.1.1 + (1-p z.2) * busy z.1.2) - T z := by
    rcases z with ⟨⟨x,y⟩,s⟩
    cases x <;> cases y <;> simp [generatorLoss,T,busy] <;> ring
  have bal : t-2*d-a*e = 0 := by
    have h := hπ.2.2.2 E
    simp_rw [ge,mul_sub,mul_left_comm (π _) 2,mul_left_comm (π _) a,
      Finset.sum_sub_distrib, ← Finset.mul_sum] at h
    exact h
  have rate : a - a*blockedRate p π - t = 0 := by
    have h := hπ.2.2.2 T
    simp_rw [gt,mul_sub,mul_left_comm (π _) a,Finset.sum_sub_distrib,
      ← Finset.mul_sum,← Finset.sum_mul,hπ.2.2.1,one_mul] at h
    exact h
  refine ⟨e,d,he,hd,by linarith,by linarith,?_⟩
  obtain ⟨g,hg⟩ := snapshotIdentity a r ha hr p hπ.1 K
  intro N
  have rel : (a+r+2-C)*d - (A+a*B)*e = ∑ z, π z * (N z.2 - K z.2) := by
    have gg := hπ.2.2.2 g
    have ee (z : Snapshot) : generatorLoss a r p g z =
        r * (A*E z + B*(T z - 2*D z) - (a+r+2-C)*D z + (N z.2-K z.2)) := by
      rw [hg,hK z.1]
      unfold E T D N
      ring
    simp_rw [ee,mul_left_comm (π _) r,← Finset.mul_sum] at gg
    have hh := (mul_eq_zero.mp gg).resolve_left hr.ne'
    simp only [mul_add,mul_sub,mul_left_comm (π _) A,mul_left_comm (π _) B,
      mul_left_comm (π _) (a+r+2-C),mul_left_comm (π _) 2,Finset.sum_add_distrib,
      Finset.sum_sub_distrib,← Finset.mul_sum] at hh
    simp only [mul_sub,Finset.sum_sub_distrib]
    unfold e t d at bal
    unfold e d
    linear_combination -hh + B * bal
  constructor
  · intro h
    rw [← sub_nonpos,rel]
    exact Finset.sum_nonpos fun z _ => mul_nonpos_of_nonneg_of_nonpos
      (hπ.2.1 z) (sub_nonpos.mpr (h z.2))
  · intro h
    rw [← sub_eq_zero,rel]
    simp [h]

theorem snapshotOpt (a r : ℝ) (ha : 0 < a) (hr : 0 < r) :
    let w := Real.sqrt (r+1)
    let t := min 1 (1/2 + (a+2*w^2)*(w-1)/(2*a*(w+1)))
    let p := fun x : Servers => if x.1 = x.2 then 1/2 else if x.1 then 1-t else t
    let u := a*(a+(w-1)^2)/4
    (t = 1 ↔ a ≤ w^2*(w-1)) ∧
    ∃ π, stationaryLoss a r p π ∧
      (∀ q μ, stationaryLoss a r q μ → blockedRate p π ≤ blockedRate q μ) ∧
      (w^2*(w-1) ≤ a → blockedRate p π = 1 - (a+2*u)/(a*(1+a+u))) := by
  intro w t p u
  have ew : w^2 = r+1 := Real.sq_sqrt (by linarith)
  have hw : 1 < w := by have : 0 ≤ w := Real.sqrt_nonneg _; nlinarith
  have hw0 : 0 < w := by linarith
  let v := 1/2 + (a+2*w^2)*(w-1)/(2*a*(w+1))
  have tv : t = min 1 v := rfl
  have ev : (v-1/2)*(2*a*(w+1)) = (a+2*w^2)*(w-1) := by
    unfold v
    rw [add_sub_cancel_left,div_mul_cancel₀ _ (by positivity)]
  have cap : 1 ≤ v ↔ a ≤ w^2*(w-1) := by
    rw [← mul_le_mul_iff_left₀ (by positivity : 0 < 2*a*(w+1))]
    constructor <;> intro h <;> linarith
  have ht : t ∈ Set.Icc 0 1 := by
    rw [tv]
    exact ⟨le_min zero_le_one (by unfold v; have := sub_pos.mpr hw; positivity),min_le_left _ _⟩
  have opt : r+1+a*t = w*(r+1+a*(1-t)) ∨
      (t = 1 ∧ r+1+a*t ≤ w*(r+1+a*(1-t))) := by
    rcases le_total v 1 with h|h
    · left
      rw [tv,min_eq_right h,← ew]
      linarith
    · right
      rw [tv,min_eq_left h,← ew]
      exact ⟨rfl,by linarith [cap.mp h]⟩
  have hp : ∀ s, p s ∈ Set.Icc 0 1 := by
    rintro ⟨x,y⟩
    have ht0 := ht.1
    have ht1 := ht.2
    cases x <;> cases y <;> norm_num [p,Set.mem_Icc] <;> constructor <;> linarith
  refine ⟨by rw [tv,min_eq_left_iff]; exact cap,?_⟩
  obtain ⟨π,hπ⟩ := existsLaw a r ha hr p hp
  let M := a+2*(r+1)
  let A := M - (a+r+1)*((r+1)*(4/M))
  let B := M-r - (a+r+1)*((r+1)/(r+1+a*t)+1/(r+1+a*(1-t)))
  let C := M-r - (a+r+1)*(4/M)
  let K := fun x : Servers => if x.1 = x.2 then (if x.1 then C else A) else B
  have hK : ∀ x, K x = A*((1-busy x.1)*(1-busy x.2)) +
      B*(busy x.1+busy x.2-2*busy x.1*busy x.2) + C*(busy x.1*busy x.2) := by
    rintro ⟨x,y⟩
    cases x <;> cases y <;> norm_num [K,busy]
  have hM : 0 < M := by unfold M; positivity
  have hc : a+r+2-C = (a+r+1)*(4/M) := by unfold C M; ring
  have hC : 0 < a+r+2-C := by rw [hc]; positivity
  let N := fun (q : Servers → ℝ) (s : Servers) =>
      a+2*(r+1)+r*(busy s.1*busy s.2-busy s.1-busy s.2) -
          (a+r+1)*((r+1-r*busy s.2)/(r+1+a*(1-q s)) +
            (r+1-r*busy s.1)/(r+1+a*q s))
  have best : ∀ s, N p s = K s := by
    have h0 := ht.1
    have h1 := sub_nonneg.mpr ht.2
    rintro ⟨x,y⟩
    cases x <;> cases y <;> simp [N,K,p,busy,A,B,C,M] <;> field_simp <;> ring <;> simp
  have upper (q : Servers → ℝ) (hq : ∀ s, q s ∈ Set.Icc 0 1) : ∀ s, N q s ≤ K s := by
    rintro ⟨x,y⟩
    have eq := squareMinimum a r ha hr q hq (x,y)
    have h0 := mul_nonneg ha.le (hq (x,y)).1
    have h1 := mul_nonneg ha.le (sub_nonneg.mpr (hq (x,y)).2)
    have l1 := oneBusy a r w t (a*q (x,y)) ha hr hw ew ht
      ⟨h0,by linarith⟩ opt
    have l2 := oneBusy a r w t (a*(1-q (x,y))) ha hr hw ew ht
      ⟨h1,by linarith⟩ opt
    rw [show a-a*q (x,y) = a*(1-q (x,y)) by ring] at l1
    rw [show a-a*(1-q (x,y)) = a*q (x,y) by ring] at l2
    cases x <;> cases y <;> simp only [K,N,busy,Bool.false_eq_true,Bool.true_eq_false,↓reduceIte,A,B,C,M,
      mul_zero,mul_one,zero_sub,sub_zero,add_zero,sub_self,show r+1-r = 1 by ring,mul_neg_one,← sub_eq_add_neg] <;>
      (apply sub_le_sub_left <;> apply mul_le_mul_of_nonneg_left _ (by positivity))
    · convert mul_le_mul_of_nonneg_left eq (by positivity : 0 ≤ r+1) using 1 <;> ring
    · rw [add_comm _ ((r+1)/(r+1+a*q (false,true)))]; exact l1
    · exact l2
    · rw [add_comm _ (1/(r+1+a*q (true,true)))]; exact eq
  obtain ⟨e,d,he,hd,hn,hb,_,good⟩ := lossReduction a r A B C ha hr K hK p π hπ
  have good' := good best
  refine ⟨π,hπ,?_,?_⟩
  · intro q μ hμ
    obtain ⟨e',d',he',hd',hn',hb',bad,_⟩ := lossReduction a r A B C ha hr K hK q μ hμ
    have h := bad (upper q hμ.1)
    have hde : d'*e ≤ d*e' := by
      apply le_of_mul_le_mul_left _ hC
      linear_combination e * h - e' * good'
    have hle : e ≤ e' := by linear_combination hde - e * hn' + e' * hn
    apply le_of_mul_le_mul_left _ ha
    nlinarith [mul_nonneg ha.le (sub_nonneg.mpr hle)]
  intro hi
  have hv1 : v ≤ 1 := by
    apply le_of_mul_le_mul_right _ (by positivity : 0 < 2*a*(w+1))
    linarith
  have E : r+1+a*t = w*(r+1+a*(1-t)) := by
    rw [tv,min_eq_right hv1,← ew]
    linarith
  have h0 := ht.1
  have h1 := sub_nonneg.mpr ht.2
  have value : (a+r+2-C)*u = A+a*B := by
    have hV : (a+2*(r+1))*((r+1)/(r+1+a*t)+1/(r+1+a*(1-t))) = (w+1)^2 := by
      have sum : a+2*(r+1) = (w+1)*(r+1+a*(1-t)) := by linarith
      rw [sum,E,← ew]
      field_simp
    rw [hc]
    unfold A B M u
    rw [show (r+1)/(r+1+a*t)+1/(r+1+a*(1-t)) = (w+1)^2/(a+2*(r+1)) from
      (eq_div_iff (by positivity)).mpr (by rw [mul_comm]; exact hV)]
    field_simp
    rw [show r = w^2-1 by linarith]
    ring
  rw [← value] at good'
  have ed : d = u*e := mul_left_cancel₀ hC.ne' (by rw [good']; ring)
  have eu : (1+a+u)*e = 1 := by rw [ed] at hn; linarith
  rw [ed] at hb
  have up : 0 ≤ u := by unfold u; positivity
  suffices 1-blockedRate p π = 1-(1-(a+2*u)/(a*(1+a+u))) by linarith
  rw [sub_sub_cancel,eq_div_iff (by positivity)]
  linear_combination (1+a+u)*hb + (a+2*u)*eu

#print axioms snapshotOpt
