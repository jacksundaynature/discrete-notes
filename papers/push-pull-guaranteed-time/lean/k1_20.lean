-- The guaranteed time of push&pull rumour spreading: best constants — Theorem 1.1.
import Mathlib

open Classical
noncomputable section
variable {n : ℕ}
abbrev SpreadSet (n : ℕ) := Finset (Fin n)

def nbrs (G : SimpleGraph (Fin n)) (x : Fin n) : SpreadSet n :=
  Finset.univ.filter (G.Adj x)

def roundSpread (S : SpreadSet n) (f : Fin n → Fin n) : SpreadSet n :=
  S ∪ S.image f ∪ Finset.univ.filter (fun i => f i ∈ S)

def syncTail (G : SimpleGraph (Fin n)) : ℕ → SpreadSet n → ℝ
  | 0, S => if S = Finset.univ then 0 else 1
  | t+1, S =>
    let calls := Finset.univ.filter (fun f : Fin n → Fin n => ∀ i, G.Adj i (f i))
    (∑ f ∈ calls, syncTail G t (roundSpread S f)) / calls.card

def asyncLaw (G : SimpleGraph (Fin n)) (U : SpreadSet n → ℝ → ℝ) : Prop :=
  (∀ S, Continuous (U S)) ∧ (∀ t ≥ 0, U Finset.univ t = 0) ∧
  ∀ S, S ≠ Finset.univ → U S 0 = 1 ∧ ∀ t : ℝ, 0 < t →
    HasDerivAt (U S) (∑ i ∈ S, ∑ j ∈ nbrs G i \ S,
      (1/((nbrs G i).card : ℝ) + 1/((nbrs G j).card : ℝ)) *
        (U (insert j S) t - U S t)) t

theorem syncFull (G : SimpleGraph (Fin n)) (t : ℕ) :
    syncTail G t Finset.univ = 0 := by
  induction t with
  | zero => simp [syncTail]
  | succ t ih =>
    have h (f : Fin n → Fin n) : roundSpread Finset.univ f = Finset.univ := by
      apply Finset.eq_univ_of_forall
      intro i
      exact Finset.mem_union_left _ (Finset.mem_union_left _ (Finset.mem_univ i))
    simp [syncTail,h,ih]

theorem syncAntitone (G : SimpleGraph (Fin n)) (t : ℕ) :
    Antitone (syncTail G t) := by
  induction t with
  | zero =>
    intro S T h
    by_cases hs : S = Finset.univ
    · subst S
      rw [Finset.eq_univ_of_forall (fun i => h (Finset.mem_univ i))]
    · simp only [syncTail,hs,if_false]
      split <;> norm_num
  | succ t ih =>
    intro S T h
    simp only [syncTail]
    apply div_le_div_of_nonneg_right _ (by positivity)
    apply Finset.sum_le_sum
    intro f _
    apply ih
    exact Finset.union_subset_union (Finset.union_subset_union h (Finset.image_mono f h))
      (fun i hi => Finset.mem_filter.mpr ⟨Finset.mem_univ i,h (Finset.mem_filter.mp hi).2⟩)

-- Interpolate the discrete tail sum across one step before applying the exponential bound.
theorem discreteDeadline (n : ℕ) (hn : 2 ≤ n) (B : ℝ) (hB : 1 ≤ B)
    (S H : ℕ → ℝ) (hs : Antitone S) (hh : H 0 ≤ B) (hpos : ∀ k, 0 ≤ H k)
    (hrec : ∀ k, H (k+1) = H k - S k) (hbound : ∀ k, H k ≤ B*S k) :
    S ⌊(Real.log n + 1)*B⌋₊ ≤ 1/(n : ℝ) := by
  have hB' : 0 < B := by linarith
  have hdec (j : ℕ) (r : ℝ) (hr : 0 ≤ r) :
      H j - r*S j ≤ Real.exp (-r/B)*H j := by
    have he := mul_le_mul_of_nonneg_right (Real.add_one_le_exp (-r/B)) (hpos j)
    apply le_trans _ he
    field_simp
    nlinarith [mul_le_mul_of_nonneg_left (hbound j) hr]
  have hexp (j : ℕ) : H j ≤ Real.exp (-(j : ℝ)/B)*B := by
    induction j with
    | zero => simpa using hh
    | succ j ih =>
      rw [hrec,Nat.cast_succ,show -((j : ℝ)+1)/B = -1/B + -j/B by ring,Real.exp_add,mul_assoc]
      exact le_trans (by simpa using hdec j 1 zero_le_one)
        (mul_le_mul_of_nonneg_left ih (Real.exp_pos _).le)
  have hn' : (1 : ℝ) ≤ n := by exact_mod_cast (show 1 ≤ n by omega)
  let x := Real.log n * B
  let j := ⌊x⌋₊
  let k := ⌊(Real.log n + 1)*B⌋₊
  have hx : 0 ≤ x := mul_nonneg (Real.log_nonneg hn') hB'.le
  have hj : (j : ℝ) ≤ x := Nat.floor_le hx
  have hk : x+B < (k : ℝ)+1 := by
    unfold k
    rw [add_mul, one_mul]
    exact Nat.lt_floor_add_one _
  have hjk : j ≤ k := by exact_mod_cast (show (j : ℝ) ≤ k by linarith)
  have htel : H (k+1) + ((k:ℝ)+1-↑(j+1 : ℕ))*S k ≤ H (j+1) := by
    have aux (l : ℕ) (hl : j+1 ≤ l) (hl' : l ≤ k+1) :
        H l + ((l:ℝ)-↑(j+1 : ℕ))*S k ≤ H (j+1) := by
      induction l, hl using Nat.le_induction with
      | base => simp
      | succ l hl ih =>
        rw [hrec, Nat.cast_succ]
        linarith [ih (by omega), hs (show l ≤ k by omega)]
    simpa only [Nat.cast_add, Nat.cast_one] using aux (k+1) (by omega) le_rfl
  have hu : H j - (x-j)*S j ≤ 1/(n : ℝ)*B := by
    apply (hdec j _ (by linarith : 0 ≤ x-j)).trans
    apply (mul_le_mul_of_nonneg_left (hexp j) (Real.exp_pos _).le).trans
    rw [← mul_assoc,← Real.exp_add,show -(x-j)/B + -j/B = -Real.log n by
      unfold x; field_simp; ring,Real.exp_neg, Real.exp_log (by linarith : (0:ℝ) < n), one_div]
  have hsk : 0 ≤ S k := nonneg_of_mul_nonneg_right ((hpos k).trans (hbound k)) hB'
  change S k ≤ 1/(n : ℝ)
  apply le_of_mul_le_mul_right _ hB'
  rw [hrec j,Nat.cast_succ] at htel
  have hjx : x < (j:ℝ)+1 := Nat.lt_floor_add_one _
  linarith only [htel,hu,mul_le_mul_of_nonneg_left (hs hjk) (sub_nonneg.mpr hjx.le),
    mul_le_mul_of_nonneg_right hk.le hsk,hpos (k+1)]

theorem syncStateProduct (G : SimpleGraph (Fin n)) (a b : ℕ) (S T : SpreadSet n) (h : T ⊆ S) :
    syncTail G (a+b) S ≤ syncTail G a S * syncTail G b T := by
  induction a generalizing S with
  | zero =>
    rw [zero_add, syncTail]
    split
    · subst S; simp [syncFull]
    · rw [one_mul]; exact syncAntitone G b h
  | succ a ih =>
    rw [Nat.succ_add, syncTail, syncTail, div_mul_eq_mul_div, Finset.sum_mul]
    apply div_le_div_of_nonneg_right _ (by positivity)
    apply Finset.sum_le_sum
    intro f _
    exact ih _ (h.trans (by unfold roundSpread; exact Finset.subset_union_left.trans Finset.subset_union_left))

theorem syncNonnegative (G : SimpleGraph (Fin n)) (t : ℕ) (S : SpreadSet n) : 0 ≤ syncTail G t S := by
  induction t generalizing S with
  | zero => rw [syncTail]; split <;> norm_num
  | succ t ih =>
    rw [syncTail]
    exact div_nonneg (Finset.sum_nonneg fun _ _ => ih _) (by positivity)

theorem syncDeadline (hn : 2 ≤ n) (G : SimpleGraph (Fin n)) (B : ℝ)
    (hsum : ∀ i : Fin n, Summable (fun t => syncTail G t {i}))
    (hB : ∀ i : Fin n, (∑' t, syncTail G t {i}) ≤ B) :
    ∃ t : ℕ, (t : ℝ) ≤ (Real.log n + 1)*B ∧ ∀ i : Fin n, syncTail G t {i} ≤ 1/(n : ℝ) := by
  have hzero (i : Fin n) : syncTail G 0 {i} = 1 := by
    have he : ({i} : Finset (Fin n)) ≠ Finset.univ := by
      intro h
      have hh := congrArg Finset.card h
      simp at hh
      omega
    simp [syncTail,he]
  have h1 : 1 ≤ B := by
    let i : Fin n := ⟨0,by omega⟩
    rw [← hzero i]
    exact ((hsum i).le_tsum 0 (fun t _ => syncNonnegative G t _)).trans (hB i)
  have hn' : 1 ≤ (n : ℝ) := by exact_mod_cast (show 1 ≤ n by omega)
  refine ⟨_,Nat.floor_le (mul_nonneg (add_nonneg (Real.log_nonneg hn') zero_le_one)
    (by linarith : 0 ≤ B)),?_⟩
  intro i
  let S := fun t => syncTail G t {i}
  let H := fun k : ℕ => ∑' t, S (k+t)
  have hsum' (k : ℕ) : Summable (fun t => S (k+t)) := by
    simp_rw [add_comm k]
    exact (summable_nat_add_iff k).mpr (hsum i)
  have hanti : Antitone S := by
    apply antitone_nat_of_succ_le
    intro k
    have h := syncStateProduct G 1 k {i} {i} (Finset.Subset.refl _)
    rw [add_comm 1 k,mul_comm (syncTail G 1 {i})] at h
    have hsub : syncTail G 1 {i} ≤ 1 := by
      rw [syncTail]
      apply div_le_of_le_mul₀ (by positivity) zero_le_one
      rw [one_mul]
      apply le_trans (Finset.sum_le_sum (g := fun _ => (1:ℝ)) (by
        intro f _
        rw [syncTail]
        split <;> norm_num))
      simp
    exact h.trans (mul_le_of_le_one_right (syncNonnegative G k _) hsub)
  apply discreteDeadline n hn B h1 S H hanti
  · simpa [H,S] using hB i
  · exact fun k => tsum_nonneg fun t => syncNonnegative G _ _
  · intro k
    have h := (hsum' k).tsum_eq_zero_add
    simp only [← add_assoc,add_zero] at h
    change _ = (∑' t, S (k+t)) - S k
    rw [h,add_sub_cancel_left]
    simp only [H, Nat.add_right_comm k 1]
  · intro k
    exact ((hsum' k).tsum_le_tsum (fun t => syncStateProduct G k t {i} {i} (Finset.Subset.refl _))
      ((hsum i).mul_left _)).trans (by
        rw [tsum_mul_left,mul_comm]
        exact mul_le_mul_of_nonneg_right (hB i) (syncNonnegative G k _))

theorem syncGrowthCall (G : SimpleGraph (Fin n)) (hn : 2 ≤ n) (hc : G.Connected)
    (S : SpreadSet n) (hs : S.Nonempty) (ht : S ≠ Finset.univ) :
    ∃ f : Fin n → Fin n, (∀ i, G.Adj i (f i)) ∧ S ⊂ roundSpread S f := by
  have : Nontrivial (Fin n) := Fin.nontrivial_iff_two_le.mpr hn
  have cut : ∃ i ∈ S, ∃ j ∉ S, G.Adj i j := by
    by_contra! he
    apply ht
    apply Finset.eq_univ_of_forall
    intro j
    obtain ⟨i,hi⟩ := hs
    obtain ⟨p⟩ := hc.preconnected i j
    induction p with
    | nil => exact hi
    | @cons i k j e p ih =>
      exact ih (by by_contra h; exact he i hi k h e)
  obtain ⟨i,hi,j,hj,hij⟩ := cut
  choose g hg using hc.preconnected.exists_adj_of_nontrivial
  let f : Fin n → Fin n := fun k => if k = i then j else g k
  refine ⟨f,fun k => ?_,?_,?_⟩
  · by_cases h : k = i
    · simpa [f,h] using hij
    · simpa [f,h] using hg k
  · exact Finset.subset_union_left.trans Finset.subset_union_left
  · intro h
    apply hj
    exact h (Finset.mem_union_left _ (Finset.mem_union_right _ (Finset.mem_image.mpr
      ⟨i,hi,by simp [f]⟩)))

-- A legal call that grows the set pays for one round in the truncated expectation.
theorem syncSummable (G : SimpleGraph (Fin n)) (hn : 2 ≤ n) (hc : G.Connected)
    (S : SpreadSet n) (hs : S.Nonempty) : Summable (fun t => syncTail G t S) := by
  let calls := Finset.univ.filter (fun f : Fin n → Fin n => ∀ i, G.Adj i (f i))
  have h (t : ℕ) (T : SpreadSet n) (ht : T.Nonempty) :
      (∑ l ∈ Finset.range t, syncTail G l T) ≤ (calls.card:ℝ)*(n-(T.card:ℝ)) := by
    have hcard (U : SpreadSet n) : U.card ≤ n := by simpa using Finset.card_le_univ U
    induction t generalizing T with
    | zero =>
      simp only [Finset.range_zero,Finset.sum_empty]
      exact mul_nonneg (by positivity) (sub_nonneg.mpr (by exact_mod_cast hcard T))
    | succ t ih =>
      by_cases hh : T = Finset.univ
      · subst T; simp [syncFull]
      obtain ⟨f,hf,hg⟩ := syncGrowthCall G hn hc T ht hh
      have hf' : f ∈ calls := Finset.mem_filter.mpr ⟨Finset.mem_univ _,hf⟩
      have hm : 0 < (calls.card : ℝ) := by exact_mod_cast Finset.card_pos.mpr ⟨f,hf'⟩
      rw [Finset.sum_range_succ']
      simp only [syncTail, if_neg hh, ← Finset.sum_div]
      rw [Finset.sum_comm]
      let V := fun g => ∑ l ∈ Finset.range t, syncTail G l (roundSpread T g)
      let M := (calls.card:ℝ)*(n-(T.card:ℝ))
      have hle (g : Fin n → Fin n) : V g ≤ M := by
        have hsub : T ⊆ roundSpread T g := Finset.subset_union_left.trans Finset.subset_union_left
        apply (ih _ (ht.mono hsub)).trans
        exact mul_le_mul_of_nonneg_left (sub_le_sub_left (by exact_mod_cast Finset.card_le_card hsub) _) hm.le
      have hlt : (T.card:ℝ)+1 ≤ (roundSpread T f).card := by exact_mod_cast Finset.card_lt_card hg
      have hfe := ih _ (ht.mono hg.1)
      have hu : (∑ g ∈ calls, V g) + calls.card ≤ ∑ _g ∈ calls, M := by
        rw [← Finset.sum_erase_add _ V hf',← Finset.sum_erase_add _ (fun _ => M) hf']
        have hrest := Finset.sum_le_sum (s := calls.erase f) (fun g _ => hle g)
        change V f ≤ _ at hfe
        unfold M at *
        linarith [mul_le_mul_of_nonneg_left hlt hm.le]
      change (∑ g ∈ calls, V g)/(calls.card:ℝ) + 1 ≤ M
      simp only [Finset.sum_const,nsmul_eq_mul] at hu
      rw [← le_sub_iff_add_le, div_le_iff₀ hm]
      linarith
  exact summable_of_sum_range_le (fun t => syncNonnegative G t S) (fun t => h t S hs)

theorem syncConclusion (n : ℕ) (hn : 2 ≤ n) (G : SimpleGraph (Fin n)) (hc : G.Connected) :
    ∃ B : ℝ, IsGreatest {x | ∃ i : Fin n, x = ∑' t, syncTail G t {i}} B ∧
      ∃ t : ℕ, (t : ℝ) ≤ (Real.log n + 1)*B ∧ ∀ i : Fin n, syncTail G t {i} ≤ 1/(n : ℝ) := by
  let F := fun i : Fin n => ∑' t, syncTail G t {i}
  have hh : (Finset.univ : Finset (Fin n)).Nonempty := ⟨⟨0,by omega⟩,Finset.mem_univ _⟩
  obtain ⟨i,_,hi⟩ := Finset.exists_max_image Finset.univ F hh
  have hb (j : Fin n) : F j ≤ F i := hi j (Finset.mem_univ _)
  refine ⟨F i,⟨⟨i,rfl⟩,?_⟩,syncDeadline hn G _ (fun j => syncSummable G hn hc _ (Finset.singleton_nonempty _)) hb⟩
  rintro _ ⟨j,rfl⟩
  exact hb j

open Filter MeasureTheory Topology

-- Solve the triangular system by an integrating factor, one cardinality level at a time.
theorem asyncExists (G : SimpleGraph (Fin n)) :
    ∃ U, asyncLaw G U ∧ ∀ S t,
      HasDerivAt (U S) (∑ i ∈ S, ∑ j ∈ nbrs G i \ S,
      (1/((nbrs G i).card : ℝ) + 1/((nbrs G j).card : ℝ)) *
        (U (insert j S) t - U S t)) t := by
  let w := fun i j => 1/((nbrs G i).card : ℝ) + 1/((nbrs G j).card : ℝ)
  have hh (k : ℕ) : ∃ U : SpreadSet n → ℝ → ℝ, (∀ S, Continuous (U S)) ∧
      U Finset.univ = 0 ∧ ∀ S : SpreadSet n, n ≤ S.card+k → S ≠ Finset.univ →
      U S 0 = 1 ∧ ∀ t, HasDerivAt (U S) (∑ i ∈ S, ∑ j ∈ nbrs G i \ S,
        w i j * (U (insert j S) t - U S t)) t := by
    induction k with
    | zero =>
      refine ⟨fun _ _ => 0,fun _ => continuous_const,rfl,?_⟩
      intro S hs he
      exact (he (Finset.eq_univ_of_card S (by
        rw [Fintype.card_fin]
        exact le_antisymm (by simpa using Finset.card_le_univ S) (by omega)))).elim
    | succ k ih =>
      obtain ⟨V,hv,hf,hd⟩ := ih
      let A := fun S : SpreadSet n => ∑ i ∈ S, ∑ j ∈ nbrs G i \ S, w i j
      let F := fun (S : SpreadSet n) (x : ℝ) => Real.exp (A S*x) *
        (∑ i ∈ S, ∑ j ∈ nbrs G i \ S, w i j * V (insert j S) x)
      have hF (S) : Continuous (F S) := by unfold F; fun_prop
      let U := fun (S : SpreadSet n) (t : ℝ) => if n ≤ S.card+k then V S t else
        Real.exp (-(A S)*t)*(1+∫ x in (0:ℝ)..t, F S x)
      have old (S : SpreadSet n) (hs : n ≤ S.card+k) : U S = V S := by
        funext t; simp [U,hs]
      have hu (S : SpreadSet n) (t : ℝ) (hs : ¬ n ≤ S.card+k) :
          HasDerivAt (U S) ((∑ i ∈ S, ∑ j ∈ nbrs G i \ S, w i j * V (insert j S) t) -
            A S * U S t) t := by
        have hh := (intervalIntegral.integral_hasDerivAt_right
          ((hF S).intervalIntegrable 0 t) ((hF S).stronglyMeasurable.stronglyMeasurableAtFilter)
          (hF S).continuousAt)
        have he := (((hasDerivAt_id' t).const_mul (-(A S))).exp).mul (hh.const_add (1:ℝ))
        simp only [U,hs,if_false]
        apply he.congr_deriv
        unfold F
        rw [neg_mul,Real.exp_neg]
        field_simp
        ring
      refine ⟨U,?_,(old _ (by simp)).trans hf,?_⟩
      · intro S
        by_cases hs : n ≤ S.card+k
        · rw [old S hs]; exact hv S
        · exact continuous_iff_continuousAt.mpr fun t => (hu S t hs).continuousAt
      intro S hs he
      have hnext (i) (j) (hj : j ∈ nbrs G i \ S) : U (insert j S) = V (insert j S) := by
        apply old
        rw [Finset.card_insert_of_notMem (Finset.mem_sdiff.mp hj).2]
        omega
      constructor
      · by_cases h : n ≤ S.card+k
        · rw [old S h]; exact (hd S h he).1
        · simp [U,h]
      · intro t
        have heq : (∑ i ∈ S, ∑ j ∈ nbrs G i \ S, w i j * (U (insert j S) t - U S t)) =
            (∑ i ∈ S, ∑ j ∈ nbrs G i \ S, w i j * V (insert j S) t) - A S * U S t := by
          unfold A
          simp only [mul_sub,Finset.sum_sub_distrib,Finset.sum_mul]
          congr 1
          apply Finset.sum_congr rfl
          intro i _
          apply Finset.sum_congr rfl
          intro j hj
          rw [hnext i j hj]
        rw [heq]
        by_cases h : n ≤ S.card+k
        · rw [old S h]
          simpa only [A,mul_sub,Finset.sum_sub_distrib,Finset.sum_mul] using (hd S h he).2 t
        · exact hu S t h
  obtain ⟨U,hu,hf,hd⟩ := hh n
  refine ⟨U,⟨hu,fun t _ => by simp [hf],fun S hs =>
    ⟨(hd S (by omega) hs).1,fun t _ => (hd S (by omega) hs).2 t⟩⟩,?_⟩
  intro S t
  by_cases h : S = Finset.univ
  · subst S
    simp [hf]
  · exact (hd S (by omega) h).2 t

theorem positiveDrift (f f' : ℝ → ℝ) (a : ℝ) (hc : Continuous f) (h0 : 0 ≤ f 0)
    (hd : ∀ t : ℝ, 0 < t → HasDerivAt f (f' t) t) (hle : ∀ t : ℝ, 0 < t → 0 ≤ f' t + a*f t) :
    ∀ t : ℝ, 0 ≤ t → 0 ≤ f t := by
  have h : MonotoneOn (fun t => Real.exp (a*t)*f t) (Set.Ici 0) := by
    apply monotoneOn_of_deriv_nonneg (convex_Ici _) (by fun_prop)
    · intro t ht
      rw [interior_Ici] at ht
      exact ((((hasDerivAt_id' t).const_mul a).exp).mul (hd t ht)).differentiableAt.differentiableWithinAt
    · intro t ht
      rw [interior_Ici] at ht
      change 0 ≤ deriv ((fun y : ℝ => Real.exp (a*y))*f) t
      rw [((((hasDerivAt_id' t).const_mul a).exp).mul (hd t ht)).deriv]
      nlinarith [mul_nonneg (Real.exp_pos (a*t)).le (hle t ht)]
  intro t ht
  have he := h (Set.mem_Ici.mpr (le_refl 0)) ht ht
  simp only [mul_zero,Real.exp_zero,one_mul] at he
  exact nonneg_of_mul_nonneg_right (h0.trans he) (Real.exp_pos _)

-- Compare the same directed call on two nested sets. Only calls crossing the smaller cut need a drift term.
theorem asyncOrder (G : SimpleGraph (Fin n)) (U : SpreadSet n → ℝ → ℝ) (h : asyncLaw G U)
    (S : SpreadSet n) :
    ∀ T : SpreadSet n, S ⊆ T → ∀ t : ℝ, 0 ≤ t → U T t ≤ U S t := by
  let w := fun i j => 1/((nbrs G i).card : ℝ) + 1/((nbrs G j).card : ℝ)
  let L := fun (S : SpreadSet n) t =>
    ∑ i ∈ S, ∑ j ∈ nbrs G i \ S, w i j * (U (insert j S) t - U S t)
  have hd (T) (t : ℝ) (ht : 0 < t) : HasDerivAt (U T) (L T t) t := by
    by_cases he : T = Finset.univ
    · subst T
      have h0 : U Finset.univ =ᶠ[𝓝 t] fun _ => 0 :=
        (lt_mem_nhds ht : ∀ᶠ y in 𝓝 t, 0 < y).mono fun y hy => h.2.1 y hy.le
      simpa [L] using (hasDerivAt_const t (0:ℝ)).congr_of_eventuallyEq h0
    · exact (h.2.2 T he).2 t ht
  have hedge (T : SpreadSet n) (t : ℝ) : L T t =
      ∑ i : Fin n, ∑ j ∈ nbrs G i, w i j * (U (if i ∈ T then insert j T else T) t - U T t) := by
    unfold L
    rw [← Finset.sum_subset (Finset.subset_univ T) (f := fun i =>
      ∑ j ∈ nbrs G i, w i j * (U (if i ∈ T then insert j T else T) t - U T t))
      (by intro i _ hi; simp [hi])]
    apply Finset.sum_congr rfl
    intro i hi
    simp only [if_pos hi]
    apply Finset.sum_subset Finset.sdiff_subset
    intro j hj hj'
    have hm : j ∈ T := by by_contra hn; exact hj' (Finset.mem_sdiff.mpr ⟨hj,hn⟩)
    simp [Finset.insert_eq_of_mem hm]
  induction S using Finset.strongDownwardInductionOn (n := n)
  · rename_i S ih hcard
    intro T hst
    by_cases he : S = T
    · subst T; exact fun _ _ => le_rfl
    have hlt : S ⊂ T := Finset.ssubset_iff_subset_ne.mpr ⟨hst,he⟩
    have hS : S ≠ Finset.univ := fun e => he (Finset.Subset.antisymm hst (by rw [e]; exact Finset.subset_univ _))
    have hi : U T 0 ≤ U S 0 := by
      rw [(h.2.2 S hS).1]
      by_cases ht : T = Finset.univ
      · subst T; rw [h.2.1 _ le_rfl]; norm_num
      · rw [(h.2.2 T ht).1]
    let A := ∑ i : Fin n, ∑ j ∈ nbrs G i, if i ∈ S ∧ j ∉ S then w i j else 0
    have h0 := positiveDrift (fun t => U S t - U T t) (fun t => L S t - L T t) A
      ((h.1 S).sub (h.1 T)) (sub_nonneg.mpr hi)
      (fun t ht => (hd S t ht).sub (hd T t ht))
    suffices hle : ∀ t : ℝ, 0 < t → 0 ≤ L S t - L T t + A*(U S t-U T t) from
      fun t ht => sub_nonneg.mp (h0 hle t ht)
    intro t ht
    rw [hedge,hedge]
    simp only [A,Finset.sum_mul,← Finset.sum_sub_distrib,← Finset.sum_add_distrib]
    apply Finset.sum_nonneg
    intro i _
    apply Finset.sum_nonneg
    intro j _
    have hw : 0 ≤ w i j := by unfold w; positivity
    by_cases hi : i ∈ S
    · simp only [if_pos hi,if_pos (hst hi)]
      by_cases hj : j ∈ S
      · simp [hj,Finset.insert_eq_of_mem hj,Finset.insert_eq_of_mem (hst hj)]
      · have hq := ih (t₂ := insert j S) (by simpa using Finset.card_le_univ (insert j S))
          (Finset.ssubset_insert hj) (insert j T) (Finset.insert_subset_insert j hst) t ht.le
        simp only [hi,hj,not_false_eq_true,and_self,if_true]
        linarith only [mul_le_mul_of_nonneg_left hq hw]
    · simp only [hi,false_and,if_false,zero_mul,sub_self,mul_zero]
      by_cases hi' : i ∈ T
      · have hq := ih (t₂ := T) (by simpa using Finset.card_le_univ T) hlt (insert j T)
          (Finset.subset_insert _ _) t ht.le
        simp only [if_pos hi']
        linarith only [mul_le_mul_of_nonneg_left hq hw]
      · simp [hi']

  · simpa using Finset.card_le_univ S

theorem asyncNonnegative {G : SimpleGraph (Fin n)} {U : SpreadSet n → ℝ → ℝ} (h : asyncLaw G U)
    (S : SpreadSet n) (t : ℝ) (ht : 0 ≤ t) : 0 ≤ U S t :=
  (h.2.1 t ht).symm.le.trans (asyncOrder G U h S _ (Finset.subset_univ _) t ht)

theorem asyncAntitone {G : SimpleGraph (Fin n)} {U : SpreadSet n → ℝ → ℝ} (h : asyncLaw G U)
    (S : SpreadSet n) : AntitoneOn (U S) (Set.Ici 0) := by
  by_cases he : S = Finset.univ
  · subst S
    intro a ha b hb _
    rw [h.2.1 a ha,h.2.1 b hb]
  apply antitoneOn_of_deriv_nonpos (convex_Ici _) (h.1 S).continuousOn
  · intro x hx
    rw [interior_Ici] at hx
    exact ((h.2.2 S he).2 x hx).differentiableAt.differentiableWithinAt
  · intro x hx
    rw [interior_Ici] at hx
    rw [((h.2.2 S he).2 x hx).deriv]
    apply Finset.sum_nonpos
    intro i _
    apply Finset.sum_nonpos
    intro j _
    exact mul_nonpos_of_nonneg_of_nonpos (by positivity)
      (sub_nonpos.mpr (asyncOrder G U h S _ (Finset.subset_insert _ _) x (le_of_lt hx)))

theorem asyncStateProduct {G : SimpleGraph (Fin n)} {U : SpreadSet n → ℝ → ℝ} (h : asyncLaw G U)
    (T S : SpreadSet n) (hs : T ⊆ S) (b : ℝ) (hb : 0 ≤ b) :
    ∀ a : ℝ, 0 ≤ a → U S (a+b) ≤ U S a * U T b := by
  let w := fun i j => 1/((nbrs G i).card : ℝ) + 1/((nbrs G j).card : ℝ)
  let L := fun (S : SpreadSet n) t => ∑ i ∈ S, ∑ j ∈ nbrs G i \ S,
    w i j * (U (insert j S) t-U S t)
  induction S using Finset.strongDownwardInductionOn (n := n)
  · rename_i S ih hcard
    by_cases he : S = Finset.univ
    · subst S
      intro a ha
      rw [h.2.1 _ (add_nonneg ha hb),h.2.1 _ ha,zero_mul]
    have hd (t : ℝ) (ht : 0 < t) : HasDerivAt (U S) (L S t) t := (h.2.2 S he).2 t ht
    let A := ∑ i ∈ S, ∑ j ∈ nbrs G i \ S, w i j
    have h0 := positiveDrift (fun t => U S t * U T b - U S (t+b))
      (fun t => L S t * U T b - L S (t+b)) A
      (((h.1 S).mul continuous_const).sub ((h.1 S).comp (continuous_id.add continuous_const)))
      (by rw [zero_add,(h.2.2 S he).1,one_mul]; exact sub_nonneg.mpr (asyncOrder G U h T S hs b hb))
      (fun t ht => ((hd t ht).mul_const _).sub ((hd _ (add_pos_of_pos_of_nonneg ht hb)).comp_add_const t b))
    suffices hle : ∀ t : ℝ, 0 < t →
        0 ≤ L S t*U T b - L S (t+b) + A*(U S t * U T b-U S (t+b)) from
      fun a ha => sub_nonneg.mp (h0 hle a ha)
    intro t ht
    simp only [L,A,Finset.sum_mul,← Finset.sum_sub_distrib,← Finset.sum_add_distrib]
    apply Finset.sum_nonneg
    intro i _
    apply Finset.sum_nonneg
    intro j hj
    have hq := ih (t₂ := insert j S) (by simpa using Finset.card_le_univ (insert j S))
      (Finset.ssubset_insert (Finset.mem_sdiff.mp hj).2) (hs.trans (Finset.subset_insert _ _)) t ht.le
    have hw : 0 ≤ w i j := by unfold w; positivity
    linarith only [mul_le_mul_of_nonneg_left hq hw]
  · simpa using Finset.card_le_univ S

-- The derivative is integrable by monotone convergence of the tail function.
-- A positive cut rate then transfers integrability from larger states.
theorem asyncIntegrable {G : SimpleGraph (Fin n)} {U : SpreadSet n → ℝ → ℝ} (h : asyncLaw G U)
    (hn : 2 ≤ n) (hc : G.Connected) (S : SpreadSet n) (hs : S.Nonempty) :
    IntegrableOn (U S) (Set.Ioi (0:ℝ)) := by
  let w := fun i j => 1/((nbrs G i).card : ℝ) + 1/((nbrs G j).card : ℝ)
  induction S using Finset.strongDownwardInductionOn (n := n)
  · rename_i S ih hcard
    by_cases he : S = Finset.univ
    · subst S
      exact (integrableOn_zero (μ := volume) (s := Set.Ioi (0:ℝ)) (ε' := ℝ)).congr_fun
        (fun t ht => (h.2.1 t (le_of_lt ht)).symm) measurableSet_Ioi
    let A := ∑ i ∈ S, ∑ j ∈ nbrs G i \ S, w i j
    have ha : 0 < A := by
      obtain ⟨f,hf,hg⟩ := syncGrowthCall G hn hc S hs he
      have hex : ∃ i ∈ S, ∃ j ∈ nbrs G i \ S, 0 < w i j := by
        by_contra! hem
        have hcl (i j : Fin n) (hi : i ∈ S) (hij : G.Adj i j) : j ∈ S := by
          have hij' : j ∈ nbrs G i := Finset.mem_filter.mpr ⟨Finset.mem_univ _,hij⟩
          by_contra hj
          have hd : 0 < (nbrs G i).card := Finset.card_pos.mpr ⟨j,hij'⟩
          exact (not_lt_of_ge (hem i hi j (Finset.mem_sdiff.mpr ⟨hij',hj⟩))) (by unfold w; positivity)
        apply hg.2
        intro a ha'
        simp only [roundSpread,Finset.mem_union,Finset.mem_image,Finset.mem_filter] at ha'
        rcases ha' with (ha'|⟨i,hi,rfl⟩)|ha'
        · exact ha'
        · exact hcl i _ hi (hf i)
        · exact hcl _ _ ha'.2 (hf a).symm
      obtain ⟨i,hi,j,hj,hij⟩ := hex
      apply Finset.sum_pos' (fun v _ => Finset.sum_nonneg (fun u _ => by unfold w; positivity))
      exact ⟨i,hi,Finset.sum_pos' (fun v _ => by unfold w; positivity) ⟨j,hj,hij⟩⟩
    let F := fun t => ∑ i ∈ S, ∑ j ∈ nbrs G i \ S, w i j * U (insert j S) t
    have hf : IntegrableOn F (Set.Ioi (0:ℝ)) := by
      apply integrable_finsetSum
      intro i _
      apply integrable_finsetSum
      intro j hj
      exact (ih (t₂ := insert j S) (by simpa using Finset.card_le_univ (insert j S))
        (Finset.ssubset_insert (Finset.mem_sdiff.mp hj).2) (Finset.insert_nonempty _ _)).const_mul _
    have hd (x) (hx : x ∈ Set.Ioi (0:ℝ)) :
        HasDerivAt (U S) (F x - A * U S x) x := by
      simpa only [F,A,w,mul_sub,Finset.sum_sub_distrib,Finset.sum_mul] using (h.2.2 S he).2 x hx
    let V := fun t : ℝ => U S (max 0 t)
    have hv : Antitone V := fun a b hab =>
      asyncAntitone h S (Set.mem_Ici.mpr (le_max_left 0 a)) (Set.mem_Ici.mpr (le_max_left 0 b)) (max_le_max_left _ hab)
    have hb : BddBelow (Set.range V) := ⟨0,by
      rintro _ ⟨t,rfl⟩; exact asyncNonnegative h _ _ (le_max_left _ _)⟩
    have hl : Tendsto (U S) atTop (𝓝 (⨅ t, V t)) :=
      (tendsto_atTop_ciInf hv hb).congr' (by
        filter_upwards [eventually_ge_atTop (0:ℝ)] with t ht using by simp [V,ht])
    have hi := integrableOn_Ioi_deriv_of_nonpos (h.1 S).continuousWithinAt hd
      (fun x hx => by
        have ht : 0 < x := hx
        have hh := (h.2.2 S he).2 x ht
        rw [← (hd x hx).deriv,hh.deriv]
        apply Finset.sum_nonpos
        intro i _
        apply Finset.sum_nonpos
        intro j _
        exact mul_nonpos_of_nonneg_of_nonpos (by positivity)
          (sub_nonpos.mpr (asyncOrder G U h S _ (Finset.subset_insert _ _) x ht.le))) hl
    have hi' := (hf.sub hi).const_mul A⁻¹
    have hE : (fun x => A⁻¹ * (F x - (F x - A * U S x))) = U S := by
      funext x
      simp [ha.ne']
    exact hE ▸ (show IntegrableOn (fun x => A⁻¹ * (F x - (F x - A * U S x))) (Set.Ioi (0:ℝ)) volume from hi')
  · simpa using Finset.card_le_univ S

-- The remaining integral H satisfies H ≤ A U, so exp(t/A) H(t) decreases.
theorem asyncExponential (n : ℕ) (hn : 2 ≤ n) (U : ℝ → ℝ) (hc : Continuous U)
    (h0 : U 0 = 1) (hpos : ∀ x, 0 ≤ x → 0 ≤ U x) (hm : AntitoneOn U (Set.Ici 0))
    (hprod : ∀ a b, 0 ≤ a → 0 ≤ b → U (a+b) ≤ U a * U b)
    (hi : IntegrableOn U (Set.Ioi (0:ℝ))) (A : ℝ) (hA : (∫ t in Set.Ioi (0:ℝ), U t) ≤ A) :
    0 < A ∧ U ((Real.log n+1)*A) ≤ 1/(n : ℝ) := by
  let H := fun t : ℝ => (∫ x in Set.Ioi (0:ℝ), U x) - ∫ x in (0:ℝ)..t, U x
  have hH (t : ℝ) (ht : 0 ≤ t) : H t = ∫ x in Set.Ioi t, U x := by
    unfold H
    rw [← intervalIntegral.integral_Ioi_sub_Ioi hi ht,sub_sub_cancel]
  have ht (t : ℝ) (ht : 0 ≤ t) : IntegrableOn U (Set.Ioi t) :=
    hi.mono_set (Set.Ioi_subset_Ioi ht)
  have hp (t : ℝ) (ht : 0 ≤ t) : 0 ≤ H t := by
    rw [hH _ ht]
    exact setIntegral_nonneg measurableSet_Ioi fun x hx => hpos _ (ht.trans (le_of_lt hx))
  have ha : 0 < A := by
    have h1 : 0 < (∫ x in (0:ℝ)..1, U x) := by
      have hlt := intervalIntegral.integral_lt_integral_of_continuousOn_of_le_of_exists_lt (f := fun _ => (0:ℝ))
        zero_lt_one continuousOn_const hc.continuousOn (fun x hx => hpos x hx.1.le)
        ⟨0,⟨le_rfl,zero_le_one⟩,by rw [h0]; norm_num⟩
      simpa using hlt
    have := hp 1 zero_le_one
    unfold H at this
    linarith
  have hb (s : ℝ) (hs : 0 ≤ s) : H s ≤ U s*A := by
    have hle (b : ℝ) (hb : 0 ≤ b) :
        (∫ t in s..b+s, U t) ≤ U s * (∫ t in (0:ℝ)..b, U t) := by
      rw [← intervalIntegral.integral_const_mul]
      have he := intervalIntegral.integral_comp_add_right (a := (0:ℝ)) (b := b) U s
      rw [zero_add] at he
      rw [← he]
      apply intervalIntegral.integral_mono_on hb
        ((hc.comp (continuous_id.add continuous_const)).intervalIntegrable _ _)
        ((continuous_const.mul hc).intervalIntegrable _ _)
      intro t ht'
      rw [add_comm]
      exact hprod s t hs ht'.1
    rw [hH s hs]
    refine le_trans ?_ (mul_le_mul_of_nonneg_left hA (hpos _ hs))
    exact le_of_tendsto_of_tendsto
      (intervalIntegral_tendsto_integral_Ioi s (ht s hs)
        (tendsto_atTop_mono (f := id) (g := fun b => b+s) (fun x => le_add_of_nonneg_right hs) tendsto_id))
      ((intervalIntegral_tendsto_integral_Ioi 0 hi tendsto_id).const_mul (U s))
      ((eventually_ge_atTop (0:ℝ)).mono hle)
  have hd (t : ℝ) : HasDerivAt H (-U t) t := by
    simpa using (intervalIntegral.integral_hasDerivAt_right (hc.intervalIntegrable 0 t)
      hc.stronglyMeasurable.stronglyMeasurableAtFilter hc.continuousAt).const_sub
        (∫ x in Set.Ioi (0:ℝ), U x)
  have hmono : AntitoneOn (fun t => Real.exp (A⁻¹*t)*H t) (Set.Ici 0) := by
    apply antitoneOn_of_deriv_nonpos (convex_Ici _) (Continuous.mul
      (by fun_prop) (continuous_iff_continuousAt.mpr fun t => (hd t).continuousAt)).continuousOn
    · intro t _
      exact ((((hasDerivAt_id' t).const_mul A⁻¹).exp).mul (hd t)).differentiableAt.differentiableWithinAt
    · intro t ht'
      rw [interior_Ici] at ht'
      change 0 < t at ht'
      change deriv ((fun y : ℝ => Real.exp (A⁻¹*y))*H) t ≤ 0
      rw [((((hasDerivAt_id' t).const_mul A⁻¹).exp).mul (hd t)).deriv]
      have hq := mul_le_mul_of_nonneg_left (hb t ht'.le) (inv_nonneg.mpr ha.le)
      rw [← mul_assoc, mul_comm A⁻¹ (U t),mul_assoc,inv_mul_cancel₀ ha.ne',mul_one] at hq
      linarith only [mul_le_mul_of_nonneg_left hq (Real.exp_pos (A⁻¹*t)).le]
  have hn' : (1:ℝ) ≤ n := by exact_mod_cast (by omega : 1 ≤ n)
  let s := Real.log n*A
  have hs : 0 ≤ s := mul_nonneg (Real.log_nonneg hn') ha.le
  have h1 := hmono (Set.mem_Ici.mpr (le_refl (0:ℝ))) hs hs
  dsimp only at h1
  rw [show A⁻¹*s = Real.log n by unfold s;field_simp,Real.exp_log (by linarith : (0:ℝ)<n),
    mul_zero,Real.exp_zero,one_mul] at h1
  have hu : H 0 ≤ A := by simpa [H] using hA
  have h2 : A * U (s+A) ≤ H s := by
    have hl := intervalIntegral.integral_mono_on (μ := volume) (f := fun _ => U (s+A)) (le_add_of_nonneg_right ha.le : s ≤ s+A)
      (continuous_const.intervalIntegrable s (s+A)) (hc.intervalIntegrable s (s+A))
      (fun x hx => hm (hs.trans hx.1) (add_nonneg hs ha.le) hx.2)
    rw [intervalIntegral.integral_const,smul_eq_mul,add_sub_cancel_left] at hl
    have h3 := hp (s+A) (add_nonneg hs ha.le)
    unfold H at h3 ⊢
    rw [← intervalIntegral.integral_add_adjacent_intervals (hc.intervalIntegrable 0 s)
      (hc.intervalIntegrable s (s+A))] at h3
    linarith
  refine ⟨ha,?_⟩
  rw [add_mul,one_mul, le_div_iff₀ (by linarith : 0 < (n:ℝ))]
  apply le_of_mul_le_mul_left _ ha
  change A*(U (s+A)*n) ≤ A*1
  linarith only [mul_le_mul_of_nonneg_left h2 (by positivity : 0 ≤ (n:ℝ)),h1,hu]

theorem guaranteedSpread (n : ℕ) (hn : 2 ≤ n) (G : SimpleGraph (Fin n))
    (hc : G.Connected) :
    ∃ U : SpreadSet n → ℝ → ℝ, asyncLaw G U ∧
      ∃ A B : ℝ,
        IsGreatest {x | ∃ i : Fin n, x = ∫ t in Set.Ioi (0 : ℝ), U {i} t} A ∧
        IsGreatest {x | ∃ i : Fin n, x = ∑' t, syncTail G t {i}} B ∧
        (∃ t : ℝ, 0 ≤ t ∧ t ≤ (Real.log n + 1)*A ∧ ∀ i, U {i} t ≤ 1/(n : ℝ)) ∧
        (∃ t : ℕ, (t : ℝ) ≤ (Real.log n + 1)*B ∧ ∀ i, syncTail G t {i} ≤ 1/(n : ℝ)) := by
  obtain ⟨U,hu,_⟩ := asyncExists G
  obtain ⟨B,hB,hs⟩ := syncConclusion n hn G hc
  let F := fun i : Fin n => ∫ t in Set.Ioi (0:ℝ), U {i} t
  have hh : (Finset.univ : Finset (Fin n)).Nonempty := ⟨⟨0,by omega⟩,Finset.mem_univ _⟩
  obtain ⟨i,_,hi⟩ := Finset.exists_max_image Finset.univ F hh
  have hb (j : Fin n) : F j ≤ F i := hi j (Finset.mem_univ _)
  have he (j : Fin n) : 0 < F i ∧ U {j} ((Real.log n+1)*F i) ≤ 1/(n:ℝ) := by
    have hne : ({j} : SpreadSet n) ≠ Finset.univ := by
      intro e
      have h := congrArg Finset.card e
      simp at h
      omega
    exact asyncExponential n hn (U {j}) (hu.1 _) (hu.2.2 _ hne).1 (asyncNonnegative hu _)
      (asyncAntitone hu _) (fun a b ha hb => asyncStateProduct hu _ _ (Finset.Subset.refl _) b hb a ha)
      (asyncIntegrable hu hn hc _ (Finset.singleton_nonempty _)) (F i) (hb j)
  refine ⟨U,hu,F i,B,⟨⟨i,rfl⟩,?_⟩,hB,⟨_,?_,le_rfl,fun j => (he j).2⟩,hs⟩
  · rintro _ ⟨j,rfl⟩
    exact hb j
  · exact mul_nonneg (add_nonneg (Real.log_nonneg (by exact_mod_cast (by omega : 1 ≤ n)))
      zero_le_one) (he i).1.le
set_option pp.fullNames true in
#print axioms guaranteedSpread
