-- How accurate must predictions be for online approximate EFX with two agents? — Theorem 1.
import Mathlib

abbrev Values (T : ℕ) := Fin T → ℝ
def unitValues {T : ℕ} (p : Values T) : Prop :=
  (∀ t, 0 ≤ p t) ∧ ∑ t, p t = 1

def causal {T : ℕ} (A : (Bool → Values T) → Fin T → Bool) : Prop :=
  ∀ v w t, (∀ i, ∀ j ≤ t, v i j = w i j) → A v t = A w t

def fairAfterRemoval {T : ℕ} (a : ℝ) (v : Bool → Values T) (f : Fin T → Bool) : Prop :=
  ∀ i g, f g ≠ i →
    a * (∑ j, if f j ≠ i ∧ j ≠ g then v i j else 0) ≤
      ∑ j, if f j = i then v i j else 0

private lemma sumGoods (m : ℕ) (f : ℕ → ℝ) :
    ∑ i : Fin (m+3), f i.val =
      (∑ i ∈ Finset.range m, f (i+1)) + f 0 + f (m+1) + f (m+2) := by
  rw [Fin.sum_univ_eq_sum_range f, Finset.sum_range_succ, Finset.sum_range_succ,
    Finset.sum_range_succ']

private lemma fairBound {T : ℕ} {a : ℝ} {v : Bool → Values T} {f : Fin T → Bool}
    (h : fairAfterRemoval a v f) (i : Bool) (g : Fin T) (hg : f g ≠ i)
    (hv : unitValues (v i)) (b d : ℝ) (hb : v i g ≤ b)
    (hx : (∑ j, if f j = i then v i j else 0) ≤ d) (ha : 0 < a) :
    a * (1-b-d) ≤ d := by
  have e : (∑ j, if f j ≠ i ∧ j ≠ g then v i j else 0) +
      (∑ j, if f j = i then v i j else 0) + v i g = 1 := by
    conv_lhs => rhs; rw [← show (∑ j, if j = g then v i j else 0) = v i g by simp]
    rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib, ← hv.2]
    apply Finset.sum_congr rfl
    intro j _
    by_cases hj : j = g
    · subst j; simp [hg]
    · by_cases hi : f j = i <;> simp [hj,hi]
  exact le_trans (mul_le_mul_of_nonneg_left (by linarith : 1-b-d ≤
    ∑ j, if f j ≠ i ∧ j ≠ g then v i j else 0) ha.le) ((h i g hg).trans hx)

theorem onlineFailure (a η : ℝ) (ha : 0 < a) (hu : a ≤ 1)
    (he : 0 ≤ η) (ht : η < 1/2 + a/(1+a)) :
    ∃ (T : ℕ) (p : Values T), unitValues p ∧
    ∀ A : (Bool → Values T) → Fin T → Bool, causal A →
    ∃ v : Bool → Values T, (∀ i, unitValues (v i) ∧ (∑ j, min (p j) (v i j)) = η) ∧
      ¬ fairAfterRemoval a v (A v) := by

  classical
  obtain ⟨b,hlo,hhi⟩ := exists_between (show max 0 (η-1/2) < a/(1+a) from
    max_lt (by positivity) (by linarith))
  have hb := lt_of_le_of_lt (le_max_left _ _) hlo
  have hη := lt_of_le_of_lt (le_max_right _ _) hlo
  have hba := (lt_div_iff₀ (by positivity : 0 < 1+a)).mp hhi
  have hhalf : b < 1/2 := by nlinarith
  obtain ⟨m,hm⟩ := exists_nat_gt (max ((1-2*b)/b) (a*(1-2*b)/(a*(1-b)-b)))
  have h1 := (div_lt_iff₀ hb).mp (lt_of_le_of_lt (le_max_left _ _) hm)
  have h2 := (div_lt_iff₀ (by nlinarith : 0 < a*(1-b)-b)).mp
    (lt_of_le_of_lt (le_max_right _ _) hm)
  have hm0 : (0:ℝ) < m := by by_contra! h; nlinarith
  have hmpos : 0 < m := by exact_mod_cast hm0
  let s := (1-2*b)/m
  have hs : 0 < s := div_pos (by linarith) hm0
  have ms : (m:ℝ)*s = 1-2*b := mul_div_cancel₀ _ hm0.ne'
  have sb : s ≤ b := (div_le_iff₀ hm0).mpr (by nlinarith)
  have gap : b < a*(1-b-s) := by
    apply lt_of_mul_lt_mul_right _ hm0.le
    linear_combination h2 + a * ms
  let β := min b η
  let z := η-β
  have hβ : 0 ≤ β := le_min hb.le he
  have βb : β ≤ b := min_le_left _ _
  have hz : 0 ≤ z := sub_nonneg.mpr (min_le_right _ _)
  have hz' : z < 1/2 := by unfold z β; grind
  let H := fun n : ℕ => max 0 (z-(1-b-n*s))
  have H0 : H 0 = 0 := by simp [H, max_eq_left (show z-(1-b) ≤ 0 by linarith)]
  have Hm : H m = max 0 (z-b) := by unfold H; rw [ms]; ring_nf
  have step : ∀ i, H (i+1) - H i ∈ Set.Icc 0 s := by
    intro i
    simp only [H, Nat.cast_add, Nat.cast_one, Set.mem_Icc]
    constructor <;> simp only [max_def] <;> split_ifs <;> linarith
  let y := 1-β-H m-z
  have hy : 0 ≤ y := by unfold y; rw [Hm]; simp only [max_def]; split <;> linarith
  let P := fun n : ℕ => if n = 0 then β else if n ≤ m then H n - H (n-1)
    else if n = m+1 then z else y
  let p : Values (m+3) := fun t => P t.val
  have pc (i : ℕ) (hi : i < m) : P (i+1) = H (i+1) - H i := by
    simp [P, Nat.succ_le_of_lt hi]
  have p0 : P 0 = β := by simp [P]
  have pz : P (m+1) = z := by simp [P]
  have py : P (m+2) = y := by simp [P, show ¬ m+2 ≤ m by omega]
  refine ⟨m+3,p,⟨?_,?_⟩,?_⟩
  · intro t
    change 0 ≤ P t.val
    rcases t with ⟨_|n,hn⟩
    · exact hβ.trans p0.ge
    change 0 ≤ P (n+1)
    by_cases h : n < m
    · rw [pc n h]; exact (step n).1
    rcases show n+1 = m+1 ∨ n+1 = m+2 by omega with e|e
    · rw [e,pz]; exact hz
    · rw [e,py]; exact hy
  · change ∑ i : Fin (m+3), P i.val = 1
    rw [sumGoods, p0,pz,py,Finset.sum_congr rfl
      (show ∀ i ∈ Finset.range m, P (i+1) = H (i+1) - H i from
        fun i hi => pc i (Finset.mem_range.mp hi)), Finset.sum_range_sub,H0]
    unfold y
    ring
  intro A ca
  let V := fun (k n : ℕ) => if n = 0 then b else if n ≤ m then
      (if n ≤ k then s else 0) else if n = m+1 then 1-b-k*s else 0
  have v0 (k) : V k 0 = b := by simp [V]
  have vc (k i : ℕ) (hi : i < m) : V k (i+1) = if i < k then s else 0 := by
    simp [V, Nat.succ_le_of_lt hi]
  have vz (k) : V k (m+1) = 1-b-k*s := by simp [V]
  have vy (k) : V k (m+2) = 0 := by simp [V, show ¬ m+2 ≤ m by omega]
  have pref (k : ℕ) (hk : k ≤ m) (F : ℕ → ℝ) :
      (∑ i ∈ Finset.range m, if i < k then F i else 0) = ∑ i ∈ Finset.range k, F i := by
    rw [← Finset.sum_filter]
    congr 1
    ext i
    simp only [Finset.mem_filter,Finset.mem_range]
    omega
  have ok (k : ℕ) (hk : k ≤ m) :
      unitValues (fun t : Fin (m+3) => V k t.val) ∧
      (∑ t : Fin (m+3), min (P t.val) (V k t.val)) = η := by
    have ks := mul_le_mul_of_nonneg_right (show (k:ℝ) ≤ m by exact_mod_cast hk) hs.le
    have big : 0 ≤ 1-b-k*s := by linarith
    refine ⟨⟨?_,?_⟩,?_⟩
    · intro t
      simp only [V]
      split_ifs <;> linarith
    · rw [sumGoods, v0,vz,vy]
      rw [Finset.sum_congr rfl (show ∀ i ∈ Finset.range m, V k (i+1) =
        if i < k then s else 0 from fun i hi => vc k i (Finset.mem_range.mp hi)),
        pref k hk (fun _ => s)]
      simp; ring
    · rw [sumGoods m (fun n => min (P n) (V k n)),p0,pz,py,v0,vz,vy,
        min_eq_left βb,min_eq_right hy]
      have ec : ∀ i ∈ Finset.range m, min (P (i+1)) (V k (i+1)) =
          if i < k then H (i+1)-H i else 0 := by
        intro i hi
        rw [pc i (Finset.mem_range.mp hi),vc k i (Finset.mem_range.mp hi)]
        split
        · exact min_eq_left (step i).2
        · exact min_eq_right (step i).1
      rw [Finset.sum_congr rfl ec,pref k hk (fun i => H (i+1)-H i),Finset.sum_range_sub,H0]
      unfold H
      have ez : z = η-β := rfl
      simp only [max_def,min_def]
      split_ifs <;> linarith
  let G : Fin (m+3) := ⟨0, by omega⟩
  let Z : Fin (m+3) := ⟨m+1, by omega⟩
  let C := fun n : ℕ => (⟨min n m+1, by omega⟩ : Fin (m+3))
  let R := A (fun _ t => V 0 t.val) G
  let O := !R
  have ro : R ≠ O := by simp [O]
  have other (x : Bool) (h : x ≠ R) : x = O := by change x = !R; revert h; generalize R = r; cases r <;> cases x <;> decide
  let W := fun (j : ℕ) (i : Bool) (t : Fin (m+3)) => V (if i = R then 0 else j) t.val
  let F := A (W m)
  have ex : ∃ n : ℕ, n = m ∨ F (C n) = O := ⟨m, Or.inl rfl⟩
  let n := Nat.find ex
  have nm : n ≤ m := Nat.find_min' ex (Or.inl rfl)
  let j := min (n+1) m
  have jm : j ≤ m := min_le_right _ _
  let v := W j
  let f := A v
  have fg : f G = R := by
    apply ca
    intro i t ht
    have e : t.val = 0 := by change t.val ≤ 0 at ht; omega
    simp [v,W,e,v0]
  have past (l : ℕ) (hl : l < m) (hn : l ≤ n) : f (C l) = F (C l) := by
    apply ca
    intro i t ht
    have e : t.val ≤ l+1 := by simpa [C, Nat.min_eq_left hl.le] using (Fin.le_def.mp ht)
    by_cases hi : i = R
    · simp [v,W,hi]
    have tj : t.val ≤ j := by unfold j; omega
    simp [v,W,hi,V,tj,show t.val ≤ m by omega]
  have pre (l : ℕ) (hl : l < n) : f (C l) = R := by
    rw [past l (by omega) hl.le]
    by_contra h
    exact Nat.find_min ex hl (Or.inr (other _ h))
  have hit (hn : n < m) : f (C n) = O := by
    rw [past n hn le_rfl]
    exact (Nat.find_spec ex).resolve_left hn.ne
  have vr (t) : v R t = V 0 t.val := by simp [v,W]
  have vo (t) : v O t = V j t.val := by simp [v,W, Ne.symm ro]
  refine ⟨v,fun i => ok _ (show (if i = R then 0 else j) ≤ m by split <;> omega),?_⟩
  intro fair
  have bound (i : Bool) (g : Fin (m+3)) (c d : ℝ) (hcd : c+d = b+s) (hd : d ≤ b)
      (hg : f g ≠ i) (hv : v i g ≤ c)
      (hx : (∑ t, if f t = i then v i t else 0) ≤ d) : False := by
    have Hfair := fairBound fair i g hg
        (ok _ (show (if i = R then 0 else j) ≤ m by split <;> omega)).1 c d hv hx ha
    rw [show 1-c-d = 1-b-s by linarith] at Hfair
    linarith
  have ownO : (∑ t, if f t = O then v O t else 0) =
      (∑ l ∈ Finset.range m, if f (C l) = O then (if l < j then s else 0) else 0) +
      (if f Z = O then 1-b-j*s else 0) := by
    rw [Fin.sum_univ_castSucc, Fin.sum_univ_castSucc, Fin.sum_univ_succ]
    have eq : (∑ t : Fin m, if f t.succ.castSucc.castSucc = O then
        v O t.succ.castSucc.castSucc else 0) =
        ∑ l ∈ Finset.range m, if f (C l) = O then (if l < j then s else 0) else 0 := by
      rw [← Fin.sum_univ_eq_sum_range (fun l => if f (C l) = O then (if l < j then s else 0) else 0)]
      apply Finset.sum_congr rfl
      intro t _
      have ec : t.succ.castSucc.castSucc = C t.val := Fin.ext (by simp [C])
      rw [vo,ec]
      simp [C, vc j _ t.isLt]
    rw [eq]
    change (if f G = O then v O G else 0) + _ + (if f Z = O then v O Z else 0) +
      (if _ then v O (Fin.last (m+2)) else 0) = _
    rw [fg,if_neg ro,vo,vo]
    simp [Z,Fin.last,vz,vy]
  by_cases big : f Z = R
  · apply bound O G b s rfl sb (by rw [fg]; exact ro) (by rw [vo]; exact (v0 j).le)
    rw [ownO, if_neg (show f Z ≠ O by rw [big]; exact ro),add_zero]
    have le : (∑ l ∈ Finset.range m, if f (C l) = O then (if l < j then s else 0) else 0)
        ≤ ∑ l ∈ Finset.range m, if l = n then s else 0 := by
      apply Finset.sum_le_sum
      intro l _
      by_cases h : l < n
      · simp [pre l h,ro,h.ne]
      by_cases e : l = n
      · split_ifs <;> linarith
      have h' : ¬ l < j := by unfold j; omega
      simp [e,h']
    exact le.trans (by rw [Finset.sum_ite_eq']; split <;> linarith)
  have bo := other _ big
  by_cases hn : n < m
  · apply bound R (C n) s b (add_comm _ _) le_rfl (by rw [hit hn]; exact Ne.symm ro)
    · rw [vr]; simp [C,min_eq_left hn.le,vc 0 n hn,hs.le]
    have e : ∀ t, (if f t = R then v R t else 0) = if t = G then b else 0 := by
      intro t
      rw [vr]
      by_cases ht : t = G
      · subst t; rw [fg]; simp [G,v0]
      have h0 : t.val ≠ 0 := fun h => ht (Fin.ext h)
      by_cases ht' : t = Z
      · subst t; simp [big,ht]
      have hZ : t.val ≠ m+1 := fun h => ht' (Fin.ext h)
      simp [ht,V,h0,hZ,Nat.not_le.mpr (Nat.pos_of_ne_zero h0)]
    simp_rw [e]
    simp
  · have nj : j = m := by unfold j; omega
    apply bound O (C 0) s b (add_comm _ _) le_rfl (by rw [pre 0 (by omega)]; exact ro)
    · rw [vo]; simp [C,nj,vc m 0 hmpos,hmpos]
    rw [ownO,if_pos bo,nj,ms,Finset.sum_eq_zero]
    · linarith
    intro i hi
    rw [pre i (by have := Finset.mem_range.mp hi; omega),if_neg ro]

#print axioms onlineFailure
