-- Local volume near equality in the warped Steklov bound — Theorem 3, part 1 (interval model in §4.1).
import Mathlib

open Filter Set Real
noncomputable section
def loopEigen (L : ℝ) (i : ℕ) : ℝ := (2*π*(((i+1)/2 : ℕ) : ℝ)/L)^2

def endValue (L S : ℝ) (i : ℕ) (oddTrace : Bool) : ℝ :=
  let μ := Real.sqrt (loopEigen L i)
  if oddTrace then (if i=0 then 2/S else μ / Real.tanh (μ*S/2))
  else μ * Real.tanh (μ*S/2)

open Classical in
def orderedTrace (L S : ℝ) (k : ℕ) : ℝ :=
  sInf {b : ℝ | k+1 ≤ (Finset.univ.filter fun p : Fin (k+1) × Bool =>
    endValue L S p.1.val p.2 ≤ b).card}

def conformalSize (h : ℝ → ℝ) : ℝ := ∫ x in (0:ℝ)..1, 1/h x
def intervalGap (L : ℝ) (k : ℕ) (h : ℝ → ℝ) : ℝ :=
  let S := conformalSize h
  loopEigen L k * S / 2 - orderedTrace L S k

private theorem dtanh' (x : ℝ) : HasDerivAt Real.tanh (1 - tanh x ^ 2) x := by
  simp only [funext Real.tanh_eq_sinh_div_cosh]
  convert (Real.hasDerivAt_sinh x).div (Real.hasDerivAt_cosh x) (cosh_pos x).ne' using 1 <;> first | rfl | (field_simp [(cosh_pos x).ne'])

private theorem cubicLimit :
    Tendsto (fun x : ℝ => (x - tanh x) / x^3) (nhdsWithin 0 (Ioi 0)) (nhds (1/3)) := by
  have ht : Tendsto tanh (nhdsWithin 0 (Ioi 0)) (nhds 0) := by
    simpa using ((dtanh' 0).continuousAt.tendsto.mono_left nhdsWithin_le_nhds :
      Tendsto tanh (nhdsWithin 0 (Ioi 0)) (nhds (tanh 0)))
  have hx : Tendsto (fun x : ℝ => x) (nhdsWithin 0 (Ioi 0)) (nhds 0) :=
    tendsto_id.mono_left nhdsWithin_le_nhds
  have hr : Tendsto (fun x : ℝ => tanh x / x) (nhdsWithin 0 (Ioi 0)) (nhds 1) := by
    refine HasDerivAt.lhopital_zero_nhdsGT (f' := fun x => 1 - tanh x ^ 2)
      (g' := fun _ => 1) (.of_forall dtanh') (.of_forall fun x => hasDerivAt_id' x)
      (.of_forall fun _ => one_ne_zero) ht hx ?_
    simpa using (tendsto_const_nhds (x := (1:ℝ))).sub (ht.pow 2)
  refine HasDerivAt.lhopital_zero_nhdsGT (f' := fun x => tanh x ^ 2)
    (g' := fun x => 3*x^2) ?_ ?_ ?_ (by simpa using hx.sub ht) (by simpa using hx.pow 3) ?_
  · filter_upwards with x
    convert (hasDerivAt_id' x).sub (dtanh' x) using 1 <;> first | rfl | ring
  · filter_upwards with x
    convert (hasDerivAt_id' x).pow 3 using 1 <;> first | rfl | norm_num
  · filter_upwards [self_mem_nhdsWithin] with x hx'
    change 0 < x at hx'
    positivity
  · have h := (hr.pow 2).div_const 3
    norm_num only [one_pow] at h
    exact h.congr' (.of_forall fun x => by rw [div_pow]; ring)

private theorem tanhBounds (x : ℝ) (hx : 0 ≤ x) : 0 ≤ tanh x ∧ tanh x ≤ x := by
  constructor
  · rw [Real.tanh_eq_sinh_div_cosh]
    exact div_nonneg (sinh_nonneg_iff.mpr hx) (cosh_pos _).le
  have hm : Monotone (fun t : ℝ => t - tanh t) := by
    apply monotone_of_hasDerivAt_nonneg (f' := fun t => 1 - (1 - tanh t ^ 2))
    · exact fun t => (hasDerivAt_id' t).sub (dtanh' t)
    · intro t
      change 0 ≤ 1 - (1 - tanh t ^ 2)
      linarith [sq_nonneg (tanh t)]
  simpa using hm hx

private theorem tanhMono' : Monotone Real.tanh := by
  apply monotone_of_hasDerivAt_nonneg (f' := fun t => 1 - tanh t ^ 2) dtanh'
  exact fun t => sub_nonneg.mpr (tanh_sq_lt_one t).le

private theorem traceId {L S : ℝ} {k : ℕ} (hL : 0 < L) (hS : 0 < S)
    (hsmall : √(loopEigen L k) * S / 2 < 1) :
    orderedTrace L S k = √(loopEigen L k) * tanh (√(loopEigen L k)*S/2) := by
  classical
  let u := fun i => √(loopEigen L i)
  have ueq (i : ℕ) : u i = 2*π*(((i+1)/2 : ℕ) : ℝ)/L := by
    unfold u loopEigen
    rw [Real.sqrt_sq (by positivity)]
  have um (i : Fin (k+1)) : u i ≤ u k := by
    rw [ueq, ueq]
    gcongr
    omega
  have up (i : ℕ) : 0 ≤ u i := Real.sqrt_nonneg _
  let z := u k * tanh (u k*S/2)
  have ev (i : Fin (k+1)) : endValue L S i false ≤ z := by
    change u i * tanh (u i*S/2) ≤ u k * tanh (u k*S/2)
    exact mul_le_mul (um i) (tanhMono' (by gcongr; exact um i))
      (tanhBounds _ (by have := up i; positivity)).1 (up k)
  have hz : z < 2/S := by
    apply lt_of_le_of_lt (mul_le_of_le_one_right (up k) (tanh_lt_one _).le)
    rw [lt_div_iff₀ hS]
    change u k * S / 2 < 1 at hsmall
    linarith
  have od (i : Fin (k+1)) : z ≤ endValue L S i true := by
    simp only [endValue, if_true]
    split
    · exact hz.le
    next hi =>
      have hp : 0 < u i := by
        rw [ueq]
        have hnat : 0 < (i.val+1)/2 := by omega
        positivity
      have ht : 0 < tanh (u i*S/2) := by
        rw [tanh_eq_sinh_div_cosh]
        exact div_pos (sinh_pos_iff.mpr (by positivity)) (cosh_pos _)
      apply hz.le.trans
      change 2/S ≤ u i / tanh (u i*S/2)
      rw [le_div_iff₀ ht]
      calc
        _ ≤ 2/S * (u i*S/2) := mul_le_mul_of_nonneg_left (tanhBounds _ (by positivity)).2 (by positivity)
        _ = u i := by field_simp
  let U := fun b : ℝ => Finset.univ.filter fun p : Fin (k+1) × Bool =>
    endValue L S p.1.val p.2 ≤ b
  have hm : z ∈ {b : ℝ | k+1 ≤ (U b).card} := by
    change k+1 ≤ (U z).card
    apply le_trans (b := (Finset.univ : Finset (Fin (k+1))).card) (by simp)
    apply Finset.card_le_card_of_injOn (fun i => (i,false))
    · intro i _
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, ev i⟩
    · exact fun _ _ _ _ he => congrArg Prod.fst he
  apply IsLeast.csInf_eq
  refine ⟨hm, ?_⟩
  intro b hb
  change k+1 ≤ (U b).card at hb
  change z ≤ b
  by_contra! h
  have hsub : U b ⊆ (Finset.univ.image fun i : Fin (k+1) => (i,false)).erase (Fin.last k,false) := by
    rintro ⟨i,t⟩ hp
    have hv := (Finset.mem_filter.mp hp).2
    cases t
    · refine Finset.mem_erase.mpr ⟨?_, Finset.mem_image.mpr ⟨i,Finset.mem_univ _,rfl⟩⟩
      intro he
      have hi : i = Fin.last k := congrArg Prod.fst he
      subst i
      exact h.not_ge hv
    · exact (h.not_ge ((od i).trans hv)).elim
  have hc := (Finset.card_le_card hsub)
  rw [Finset.card_erase_of_mem (Finset.mem_image.mpr ⟨Fin.last k, Finset.mem_univ _,rfl⟩)] at hc
  have hh := Finset.card_image_le (s := (Finset.univ : Finset (Fin (k+1))))
    (f := fun i => (i,false))
  simp only [Finset.card_univ, Fintype.card_fin] at hh
  omega
private theorem plateau (j : ℕ) :
    ∃ h : ℝ → ℝ, (∀ l : ℕ, ContDiff ℝ l h) ∧ h 0 = 1 ∧ h 1 = 1 ∧
    (∀ x, 0 < h x) ∧
    (∀ x ∈ Icc ((1/((j:ℝ)+1))^2/4) (1-(1/((j:ℝ)+1))^2/4), h x = (j:ℝ)+1) ∧
    1/((j:ℝ)+1) ≤ conformalSize h ∧ conformalSize h ≤ 1/((j:ℝ)+1) + (1/((j:ℝ)+1))^2 := by
  let H := (j:ℝ)+1
  let d := (1/H)^2/4
  have hH : 1 ≤ H := by unfold H; simp
  have hp : 0 < H := by linarith
  have hd : 0 < d := by unfold d; positivity
  have hu : d ≤ 1/4 := by
    have hh : 1/H ≤ 1 := (div_le_one hp).mpr hH
    unfold d
    nlinarith [one_div_pos.mpr hp]
  let h := fun x : ℝ => 1 + (j:ℝ)*smoothTransition (x/d)*smoothTransition ((1-x)/d)
  have hdiff (l : ℕ) : ContDiff ℝ l h := by unfold h; fun_prop
  have hl (x : ℝ) : 1 ≤ h x := by
    unfold h
    exact le_add_of_nonneg_right (mul_nonneg (mul_nonneg (by positivity)
      (smoothTransition.nonneg _)) (smoothTransition.nonneg _))
  have hpos (x : ℝ) : 0 < h x := lt_of_lt_of_le zero_lt_one (hl x)
  have hhigh (x : ℝ) : h x ≤ H := by
    unfold h H
    rw [add_comm (j : ℝ)]
    apply add_le_add_right
    exact (mul_le_of_le_one_right (mul_nonneg (by positivity) (smoothTransition.nonneg _))
      (smoothTransition.le_one _)).trans
        (mul_le_of_le_one_right (by positivity) (smoothTransition.le_one _))
  have hmid (x : ℝ) (hx : x ∈ Icc d (1-d)) : h x = H := by
    unfold h H
    rw [smoothTransition.one_of_one_le ((one_le_div hd).mpr hx.1),
        smoothTransition.one_of_one_le ((one_le_div hd).mpr (by linarith [hx.2]))]
    ring
  refine ⟨h, hdiff, by simp [h], by simp [h], hpos, hmid, ?_, ?_⟩
  · have hi := intervalIntegral.integral_mono_on (μ := MeasureTheory.volume)
      (f := fun _ => 1/H) (g := fun x => 1/h x) (a := 0) (b := 1) zero_le_one
      (continuous_const.intervalIntegrable _ _)
      ((continuous_const.div (hdiff 0).continuous fun x => (hpos x).ne').intervalIntegrable _ _)
      (fun x _ => one_div_le_one_div_of_le (hpos x) (hhigh x))
    rw [intervalIntegral.integral_const, smul_eq_mul, sub_zero, one_mul] at hi
    exact hi
  · have hf : Continuous (fun x => 1 - 1/h x) :=
      continuous_const.sub (continuous_const.div (hdiff 0).continuous fun x => (hpos x).ne')
    have hi := intervalIntegral.integral_mono_interval (μ := MeasureTheory.volume)
      (f := fun x => 1 - 1/h x) hd.le (show d ≤ 1-d by linarith)
      (show 1-d ≤ 1 by linarith)
      (Filter.Eventually.of_forall fun x => sub_nonneg.mpr ((div_le_one (hpos x)).mpr (hl x)))
      (hf.intervalIntegrable _ _)
    rw [intervalIntegral.integral_sub (a := 0) (b := 1) (f := fun _ => (1:ℝ))
      (g := fun x => 1/h x) (continuous_const.intervalIntegrable _ _)
      ((continuous_const.div (hdiff 0).continuous fun x => (hpos x).ne').intervalIntegrable _ _),
      intervalIntegral.integral_const, intervalIntegral.integral_congr
        (g := fun _ => 1 - 1/H) (a := d) (b := 1-d) (by
          rw [uIcc_of_le (by linarith : d ≤ 1-d)]
          intro x hx
          simp only [hmid x hx]), intervalIntegral.integral_const] at hi
    simp only [smul_eq_mul, sub_zero, one_mul] at hi
    change (∫ x in (0:ℝ)..1, 1/h x) ≤ 1/H + (1/H)^2
    have he : (1/H)^2 = 4*d := by unfold d; ring
    rw [he]
    nlinarith [show 0 ≤ d*(1/H) by positivity]

theorem localSharpness (L : ℝ) (hL : 0 < L) (k : ℕ) (hk : 1 ≤ k) :
    ∃ h : ℕ → ℝ → ℝ, (∀ j, (∀ l : ℕ, ContDiff ℝ l (h j)) ∧ h j 0 = 1 ∧ h j 1 = 1 ∧
      ∀ x ∈ Icc (0:ℝ) 1, 0 < h j x) ∧
      (∀ᶠ j in atTop, 0 < intervalGap L k (h j)) ∧
      Tendsto (fun j => intervalGap L k (h j)) atTop (nhds 0) ∧
      ∀ a b : ℝ, 0 < a → a < b → b < 1 →
        Tendsto (fun j => intervalGap L k (h j) ^ (1/3:ℝ) * ∫ x in a..b, h j x)
          atTop (nhds ((b-a) * (loopEigen L k ^ 2 / 24) ^ (1/3:ℝ))) := by
  choose h hd h0 h1 hp hm hlo hhi using plateau
  let H := fun j : ℕ => (j:ℝ)+1
  let S := fun j => conformalSize (h j)
  let u := √(loopEigen L k)
  have hu : 0 < u := by
    have hnat : 0 < (k+1)/2 := by omega
    unfold u loopEigen
    positivity
  have he : loopEigen L k = u^2 := (Real.sq_sqrt (by unfold loopEigen; positivity)).symm
  have hH (j : ℕ) : 0 < H j := by unfold H; positivity
  have hs (j : ℕ) : 0 < S j := lt_of_lt_of_le (by positivity) (hlo j)
  have ht : Tendsto (fun j => 1/H j) atTop (nhds 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  have hs0 : Tendsto S atTop (nhds 0) := by
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le ht ?_ hlo hhi
    simpa using ht.add (ht.pow 2)
  have hs1 : Tendsto (fun j => S j * H j) atTop (nhds 1) := by
    have hupp : Tendsto (fun j => 1 + 1/H j) atTop (nhds 1) := by
      simpa using ht.const_add 1
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hupp ?_ ?_
    · intro j
      change 1 ≤ S j * H j
      exact (div_le_iff₀ (hH j)).mp (hlo j)
    · intro j
      change S j * H j ≤ 1 + 1/H j
      calc
        _ ≤ (1/H j + (1/H j)^2) * H j := mul_le_mul_of_nonneg_right (hhi j) (hH j).le
        _ = _ := by field_simp [(hH j).ne']
  let X := fun j => u * S j / 2
  have hx (j : ℕ) : 0 < X j := by unfold X; have := hs j; positivity
  have hx0 : Tendsto X atTop (nhds 0) := by simpa [X] using (hs0.const_mul u).div_const 2
  have hx1 : Tendsto X atTop (nhdsWithin 0 (Ioi 0)) :=
    tendsto_nhdsWithin_iff.mpr ⟨hx0, .of_forall hx⟩
  have hg : Tendsto (fun j => intervalGap L k (h j)*H j^3) atTop
      (nhds (loopEigen L k ^ 2 / 24)) := by
    have hh := ((cubicLimit.comp hx1).const_mul u).mul (((hs1.const_mul u).div_const 2).pow 3)
    rw [he, show (u^2)^2 / 24 = u*(1/3)*(u*1/2)^3 by ring]
    refine hh.congr' ?_
    filter_upwards [hx0.eventually (gt_mem_nhds zero_lt_one)] with j hj
    change u * ((X j - tanh (X j)) / X j ^ 3) * (u * (S j * H j) / 2)^3 =
      (loopEigen L k * S j / 2 - orderedTrace L (S j) k)*H j^3
    rw [traceId hL (hs j) hj]
    change _ = (loopEigen L k * S j / 2 - u * tanh (X j))*H j^3
    rw [he, show u*(S j*H j)/2 = X j*H j by unfold X; ring, mul_pow,
      ← mul_assoc _ (X j^3) (H j^3), mul_assoc u _ (X j^3), div_mul_cancel₀ _ (pow_ne_zero 3 (hx j).ne')]
    unfold X
    ring
  have hgpos : ∀ᶠ j in atTop, 0 < intervalGap L k (h j) := by
    filter_upwards [hg.eventually (lt_mem_nhds (by rw [he]; positivity))] with j hj
    exact pos_of_mul_pos_left hj (pow_nonneg (hH j).le _)
  refine ⟨h, fun j => ⟨hd j,h0 j,h1 j,fun x _ => hp j x⟩, hgpos, ?_, ?_⟩
  · have hv := hg.mul (ht.pow 3)
    rw [zero_pow (by decide : 3 ≠ 0), mul_zero] at hv
    apply hv.congr'
    filter_upwards with j
    field_simp [(hH j).ne']
  · intro a b ha hab hb
    have hd0 : Tendsto (fun j => (1/H j)^2/4) atTop (nhds 0) := by
      simpa using (ht.pow 2).div_const 4
    apply ((hg.rpow_const (p := 1/3) (Or.inr (by norm_num))).const_mul (b-a)).congr'
    filter_upwards [hgpos, hd0.eventually (gt_mem_nhds ha),
      hd0.eventually (gt_mem_nhds (sub_pos.mpr hb))] with j hj hja hjb
    have hi : (∫ x in a..b, h j x) = (b-a)*H j := by
      rw [intervalIntegral.integral_congr (g := fun _ => H j) ?_, intervalIntegral.integral_const,
        smul_eq_mul]
      rw [uIcc_of_le hab.le]
      intro x hx'
      apply hm j x
      change (1/H j)^2/4 < a at hja
      change (1/H j)^2/4 < 1-b at hjb
      change x ∈ Icc ((1/H j)^2/4) (1-(1/H j)^2/4)
      exact ⟨hja.le.trans hx'.1, by linarith [hx'.2]⟩
    simp only [hi, Real.mul_rpow hj.le (pow_nonneg (hH j).le 3),
      show (H j ^ 3) ^ (1/3:ℝ) = H j by
        simpa using Real.pow_rpow_inv_natCast (hH j).le (by decide : (3:ℕ) ≠ 0)]
    ring

#print axioms localSharpness
