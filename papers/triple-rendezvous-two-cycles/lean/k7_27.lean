-- Triple rendezvous in binary automata with two permutation cycles or a letter of minimum rank — Theorem 1.
import Mathlib

def readPair {n : ℕ} (a b : Fin n → Fin n) (w : List Bool) (x : Fin n) :=
  w.foldl (fun q t => if t then a q else b q) x

def oneOrbit {n : ℕ} (b : Fin n → Fin n) (S : Finset (Fin n)) : Prop :=
  S.Nonempty ∧ ∀ x ∈ S, b x ∈ S ∧ ∀ y ∈ S, ∃ j : ℕ, b^[j] x = y

def incoming {n : ℕ} (a : Fin n → Fin n) (x : Fin n) :=
  (Finset.univ.filter fun y => a y = x).card

open Finset Module Function

lemma orbit_segment {n : ℕ} {b : Fin n → Fin n} {S : Finset (Fin n)}
    (ho : oneOrbit b S) (hp : Bijective b) {x : Fin n} (hx : x ∈ S) :
    b^[S.card] x = x ∧
    (∀ i : Fin S.card, b^[i.val] x ∈ S) ∧
    Injective (fun i : Fin S.card => b^[i.val] x) ∧
    ∀ y ∈ S, ∃ i : Fin S.card, b^[i.val] x = y := by
  have keep (i : ℕ) : b^[i] x ∈ S := by
    induction i with
    | zero => exact hx
    | succ i ih => rw [iterate_succ_apply']; exact (ho.2 _ ih).1
  obtain ⟨i,j,hne,heq⟩ := Finite.exists_ne_map_eq_of_infinite (fun i : ℕ => b^[i] x)
  have pos : 0 < minimalPeriod b x := by
    wlog hij : i < j generalizing i j
    · exact this j i (Ne.symm hne) heq.symm (by omega)
    have hper : IsPeriodicPt b (j-i) x := by
      apply hp.1.iterate i
      rw [← iterate_add_apply, Nat.add_sub_of_le hij.le]
      exact heq.symm
    exact hper.minimalPeriod_pos (by omega)
  have sur : ∀ y ∈ S, ∃ i : Fin (minimalPeriod b x), b^[i.val] x = y := by
    intro y hy
    obtain ⟨k,rfl⟩ := (ho.2 _ hx).2 y hy
    exact ⟨⟨_,Nat.mod_lt k pos⟩, iterate_mod_minimalPeriod_eq⟩
  have inj : Injective (fun i : Fin (minimalPeriod b x) => b^[i.val] x) := by
    intro i j he
    exact Fin.ext (iterate_injOn_Iio_minimalPeriod i.isLt j.isLt he)
  have eq : minimalPeriod b x = S.card := by
    have hc := card_bij (s := univ) (t := S)
      (fun (i : Fin (minimalPeriod b x)) _ => b^[i.val] x)
      (fun _ _ => keep _) (fun _ _ _ _ h => inj h)
      (fun y hy => by obtain ⟨i,hi⟩ := sur y hy; exact ⟨i,mem_univ _,hi⟩)
    simpa using hc
  rw [← eq]
  exact ⟨iterate_minimalPeriod,fun _ => keep _,inj,sur⟩

lemma read_append {n : ℕ} (a b : Fin n → Fin n) (w u : List Bool) (x : Fin n) :
    readPair a b (w++u) x = readPair a b u (readPair a b w x) := by
  simp [readPair]

lemma read_rotate {n : ℕ} (a b : Fin n → Fin n) (k : ℕ) (x : Fin n) :
    readPair a b (List.replicate k false ++ [true]) x = a (b^[k] x) := by
  induction k generalizing x with
  | zero => rfl
  | succ k ih =>
    rw [List.replicate_succ,List.cons_append,iterate_succ_apply]
    exact ih (b x)

-- Backward tests for preservation of total mass.
lemma short_test {n m : ℕ} (a b : Fin n → Fin n)
    (sync : ∃ w, ∀ x y, readPair a b w x = readPair a b w y)
    (A : Finset (Fin n)) (hn : n = 2*m)
    (L : Fin n → A) (restr : ∀ i : A, L i.val = i)
    (bal : ∀ w : List Bool, w.length ≤ m+1 → ∀ i : A,
      (univ.filter fun x => L (readPair a b w x) = i).card = 2)
    (hm : A.card = m) (hn' : 6 ≤ n) : False := by
  classical
  let V (k : ℕ) : Submodule ℚ (Fin n → ℚ) :=
    { carrier := {f | ∀ w : List Bool, w.length ≤ k →
                      (∑ x, f (readPair a b w x)) = ∑ x, f x}
      zero_mem' := by simp
      add_mem' := by
        intro f g hf hg w hw
        simp only [Pi.add_apply,sum_add_distrib,hf w hw,hg w hw]
      smul_mem' := by
        intro c f hf w hw
        simp only [Pi.smul_apply,smul_eq_mul,← mul_sum,hf w hw] }
  have dec (k : ℕ) : V (k+1) ≤ V k := fun _ hf w hw => hf w (by omega)
  have low : m ≤ finrank ℚ (V (m+1)) := by
    let res := (LinearMap.funLeft ℚ ℚ (fun i : A => i.val)).comp (V (m+1)).subtype
    have onto : Surjective res := by
      intro f
      have mem : (fun x => f (L x)) ∈ V (m+1) := by
        intro w hw
        change ∑ x, f (L (readPair a b w x)) = ∑ x, f (L x)
        rw [← sum_fiberwise univ (fun x => L (readPair a b w x)) (fun x => f (L (readPair a b w x))),
          ← sum_fiberwise univ L (fun x => f (L x))]
        apply sum_congr rfl
        intro i _
        have fiber (g : Fin n → A) :
            (∑ x ∈ univ.filter (fun x => g x = i), f (g x)) =
              ((univ.filter fun x => g x = i).card : ℚ) * f i := by
          rw [← nsmul_eq_mul,← sum_const]
          exact sum_congr rfl fun x hx => congrArg f (Finset.mem_filter.mp hx).2
        rw [fiber,fiber,bal w hw]
        have e := bal [] (by simp) i
        change (univ.filter fun x => L x = i).card = 2 at e
        rw [e]
      exact ⟨⟨_,mem⟩,show (fun i : A => f (L i.val)) = f by funext i; rw [restr]⟩
    simpa [hm] using LinearMap.finrank_le_finrank_of_surjective onto
  have stable : ∃ k ≤ m, V k = V (k+1) := by
    by_contra! h
    have bound (k : ℕ) (hk : k ≤ m+1) : finrank ℚ (V k) + k ≤ n := by
      induction k with
      | zero => simpa using (V 0).finrank_le
      | succ k ih =>
        have hd := Submodule.finrank_lt_finrank_of_lt (lt_of_le_of_ne (dec k) (Ne.symm (h k (by omega))))
        have := ih (by omega)
        omega
    have := bound (m+1) le_rfl
    omega
  obtain ⟨k,hk,hvk⟩ := stable
  have inv (w : List Bool) (f : Fin n → ℚ) (hf : f ∈ V k) :
      ∑ x, f (readPair a b w x) = ∑ x, f x := by
    induction w using List.reverseRecOn generalizing f with
    | nil => rfl
    | append_singleton u t ih =>
      have hf' : f ∈ V (k+1) := hvk ▸ hf
      let g := fun x => f (readPair a b [t] x)
      have eg : ∑ x, g x = ∑ x, f x := hf' [t] (by simp)
      have hg : g ∈ V k := by
        intro v hv
        rw [eg]
        simpa only [read_append] using hf' (v++[t]) (by simp; omega)
      simp only [read_append]
      exact (ih g hg).trans eg
  obtain ⟨w,hw⟩ := sync
  obtain ⟨x,hx⟩ := Finset.card_pos.mp (show 0 < A.card by omega)
  let i := L (readPair a b w x)
  let f := fun y => if L y = i then (1:ℚ) else 0
  have ev (v : List Bool) (hv : v.length ≤ m+1) :
      (∑ y, f (readPair a b v y)) = 2 := by
    simp [f,Finset.sum_boole,bal v hv]
  have init : (∑ y, f y) = 2 := ev [] (by simp)
  have mem : f ∈ V k := fun v hv => (ev v (by omega)).trans init.symm
  have endv := (inv w f mem).trans init
  have all (y) : f (readPair a b w y) = 1 := if_pos (congrArg L (hw y x))
  simp [all] at endv
  have hnq : (6:ℚ) ≤ n := by exact_mod_cast hn'
  linarith

lemma merge_input {n : ℕ} (hn : 6 ≤ n) (a b : Fin n → Fin n)
    (sync : ∃ w, ∀ x y, readPair a b w x = readPair a b w y)
    (perm : Bijective b) (A B : Finset (Fin n)) (comp : B = Aᶜ)
    (ia : Set.InjOn a ↑A) (ib : Set.InjOn a ↑B) :
    ∃ p ∈ A, ∃ q ∈ B, a p = a q := by
  by_contra! h
  have inj : Injective a := by
    intro x y he
    have memB (z : Fin n) (hz : z ∉ A) : z ∈ B := by simp [comp,hz]
    by_cases hx : x ∈ A <;> by_cases hy : y ∈ A
    · exact ia hx hy he
    · exact (h x hx y (memB y hy) he).elim
    · exact (h y hy x (memB x hx) he.symm).elim
    · exact ib (memB x hx) (memB y hy) he
  have injw (w : List Bool) : Injective (readPair a b w) := by
    induction w with
    | nil => exact injective_id
    | cons t w ih =>
      cases t
      · exact ih.comp perm.1
      · exact ih.comp inj
  obtain ⟨w,hw⟩ := sync
  have := injw w (hw ⟨0,by omega⟩ ⟨1,by omega⟩)
  simp at this

lemma rotate_pairs {n : ℕ} {a b : Fin n → Fin n} {A B : Finset (Fin n)}
    (perm : Bijective b) (comp : B = Aᶜ) (ca : oneOrbit b A) (cb : oneOrbit b B)
    (eq : A.card = B.card) {p q} (hp : p ∈ A) (hq : q ∈ B) (hpq : a p = a q) :
    ∃ L : Fin n → A, (∀ i : A, L i.val = i) ∧
      ∀ i : A, ∃ u : List Bool, u.length ≤ A.card ∧
        ∀ y, L y = i → readPair a b u y = a p := by
  classical
  obtain ⟨perA,keepA,injA,surA⟩ := orbit_segment ca perm hp
  obtain ⟨perB,keepB,injB,surB⟩ := orbit_segment cb perm hq
  rw [← eq] at perB keepB injB surB
  let F := fun i : Fin A.card => (⟨b^[i.val] p,keepA i⟩ : A)
  let H := fun i : Fin A.card => (⟨b^[i.val] q,keepB i⟩ : B)
  have bijF : Bijective F := by
    refine ⟨fun _ _ he => injA (congrArg Subtype.val he),fun x => ?_⟩
    obtain ⟨i,hi⟩ := surA _ x.property
    exact ⟨i,Subtype.ext hi⟩
  have bijH : Bijective H := by
    refine ⟨fun _ _ he => injB (congrArg Subtype.val he),fun x => ?_⟩
    obtain ⟨i,hi⟩ := surB _ x.property
    exact ⟨i,Subtype.ext hi⟩
  let e := (Equiv.ofBijective H bijH).symm.trans (Equiv.ofBijective F bijF)
  let L : Fin n → A := fun y => if hy : y ∈ A then ⟨y,hy⟩ else e ⟨y,by simp [comp,hy]⟩
  refine ⟨L,fun i => by simp [L,i.property],fun j => ?_⟩
  obtain ⟨i,rfl⟩ := bijF.2 j
  let k := (A.card-i.val) % A.card
  have hk : k < A.card := Nat.mod_lt _ (Nat.zero_lt_of_lt i.isLt)
  refine ⟨List.replicate k false ++ [true],by simp; omega,?_⟩
  intro y hy
  rw [read_rotate]
  have step (x : Fin n) (hx : b^[A.card] x = x) :
      b^[k] (b^[i.val] x) = x := by
    by_cases hi : i.val = 0
    · simp [k,hi]
    · unfold k
      rw [Nat.mod_eq_of_lt (by omega),← iterate_add_apply,Nat.sub_add_cancel i.isLt.le,hx]
  by_cases hya : y ∈ A
  · have ey := congrArg Subtype.val hy
    simp only [L,dif_pos hya,F] at ey
    rw [ey,step _ perA]
  · have hyb : y ∈ B := by simp [comp,hya]
    have he : e ⟨y,hyb⟩ = F i := by simpa [L,hya] using hy
    have eh : e (H i) = F i := by simp [e]
    have ey := congrArg Subtype.val (e.injective (he.trans eh.symm))
    change y = b^[i.val] q at ey
    rw [ey,step _ perB,hpq]

theorem twoCycleTriple_equal {n : ℕ} (hn : 6 ≤ n) (a b : Fin n → Fin n)
    (sync : ∃ w, ∀ x y, readPair a b w x = readPair a b w y)
    (perm : Bijective b) (A B : Finset (Fin n)) (comp : B = Aᶜ)
    (ca : oneOrbit b A) (cb : oneOrbit b B) (eq : A.card = B.card)
    (ia : Set.InjOn a ↑A) (ib : Set.InjOn a ↑B) :
    ∃ w : List Bool, w.length ≤ 4*n/3 ∧ w.length ≤ 2*A.card+1 ∧
      ∃ x y z, x ≠ y ∧ x ≠ z ∧ y ≠ z ∧ readPair a b w x = readPair a b w y ∧
        readPair a b w y = readPair a b w z := by
  classical
  have hn2 : n = 2*A.card := by
    have h := card_add_card_compl A
    rw [← comp,Fintype.card_fin] at h
    omega
  obtain ⟨p,hp,q,hq,hpq⟩ := merge_input hn a b sync perm A B comp ia ib
  obtain ⟨L,restr,pairs⟩ := rotate_pairs perm comp ca cb eq hp hq hpq
  by_contra! bad
  refine short_test a b sync A hn2 L restr ?_ rfl hn
  intro w hw
  let g := fun x => L (readPair a b w x)
  have upper (j : A) : (univ.filter fun x => g x = j).card ≤ 2 := by
    by_contra! gt
    obtain ⟨x,hx,y,hy,z,hz,hxy,hxz,hyz⟩ := two_lt_card.mp gt
    obtain ⟨u,hu,hit⟩ := pairs j
    have reach (t) (ht : t ∈ univ.filter fun x => g x = j) :
        readPair a b (w++u) t = a p := by
      rw [read_append]
      exact hit _ (Finset.mem_filter.mp ht).2
    have hw' : (w++u).length ≤ 2*A.card+1 := by rw [List.length_append]; omega
    exact bad (w++u) (by omega) hw' x y z hxy hxz hyz
      ((reach x hx).trans (reach y hy).symm) ((reach y hy).trans (reach z hz).symm)
  intro i
  change (univ.filter fun x => g x = i).card = 2
  by_contra ne
  have lt := Finset.sum_lt_sum (s := univ) (fun j _ => upper j)
    ⟨i,mem_univ _,lt_of_le_of_ne (upper i) ne⟩
  have tot := Finset.sum_fiberwise univ g (fun _ => (1:ℕ))
  simp at tot lt
  omega



variable {n : ℕ} {a b : Fin n → Fin n} {A B : Finset (Fin n)}

lemma reverse_orbit (perm : Bijective b) (ca : oneOrbit b A)
    (r : Fin n → Fin n) (inv : LeftInverse r b) : oneOrbit r A := by
  refine ⟨ca.1,fun x hx => ?_⟩
  have e (z) (hz : z ∈ A) (y) (hy : y ∈ A) : ∃ j, r^[j] z = y := by
    obtain ⟨j,hj⟩ := (ca.2 _ hy).2 _ hz
    exact ⟨j,hj ▸ inv.iterate j y⟩
  refine ⟨?_,e _ hx⟩
  have per := (orbit_segment ca perm hx).1
  have hpos := Finset.card_pos.mpr ca.1
  have keep := (orbit_segment ca perm hx).2.1 ⟨A.card-1,by omega⟩
  have h : b (b^[A.card-1] x) = x := by
    exact (iterate_succ_apply' b (A.card-1) x).symm.trans (by rw [show (A.card-1).succ = A.card by omega,per])
  rwa [← h,inv _]

lemma back_shift {r : Fin n → Fin n} (hr : Bijective r) (ca : oneOrbit r A)
    {p : Fin n} (hp : p ∈ A) (k : ℕ) :
    r^[k+A.card] p = r^[k] p := by
  rw [iterate_add_apply,(orbit_segment ca hr hp).1]

lemma back_distinct {r : Fin n → Fin n} (hr : Bijective r) (ca : oneOrbit r A)
    {p : Fin n} (hp : p ∈ A) (k d : ℕ) (hd : 0 < d) (h : d < A.card) :
    r^[k+d] p ≠ r^[k] p := by
  rw [iterate_add_apply]
  intro he
  have inj := (orbit_segment ca hr hp).2.2.1
  have eq : (⟨d,h⟩ : Fin A.card) = ⟨0,by omega⟩ := inj (hr.1.iterate k he)
  exact (Nat.ne_of_gt hd) (congrArg Fin.val eq)

lemma pigeon_rotation {r : Fin n → Fin n} (hr : Bijective r) (ca : oneOrbit r A)
    {X H : Finset (Fin n)} (xs : X ⊆ A)
    {u v : Fin n} (hu : u ∈ A) (hv : v ∈ A) {k : ℕ}
    (bad : ∀ i < k, r^[i] u ∈ X → r^[i] v ∈ H) :
    X.card ≤ H.card + (A.card-k) := by
  classical
  let U := univ.filter (fun i : Fin A.card => r^[i.val] u ∈ X)
  let V := U.filter (fun i => i.val < k)
  have cardU : U.card = X.card := by
    apply card_bij (fun (i : Fin A.card) _ => r^[i.val] u)
    · intro i hi; exact (Finset.mem_filter.mp hi).2
    · exact fun _ _ _ _ h => (orbit_segment ca hr hu).2.2.1 h
    · intro z hz
      obtain ⟨i,hi⟩ := (orbit_segment ca hr hu).2.2.2 _ (xs hz)
      exact ⟨i,Finset.mem_filter.mpr ⟨mem_univ _,by rwa [hi]⟩,hi⟩
  have cardV : V.card ≤ H.card := by
    apply Finset.card_le_card_of_injOn (fun i : Fin A.card => r^[i.val] v)
    · intro i hi
      obtain ⟨hi',hk⟩ := Finset.mem_filter.mp hi
      exact bad _ hk (Finset.mem_filter.mp hi').2
    · exact (orbit_segment ca hr hv).2.2.1.injOn
  have rest : (U \ V).card ≤ A.card-k := by
    apply le_trans _ (show (Ico k A.card).card ≤ A.card-k by simp)
    apply card_le_card_of_injOn Fin.val _ Fin.val_injective.injOn
    intro i hi
    obtain ⟨hi',hn⟩ := mem_sdiff.mp hi
    exact mem_Ico.mpr ⟨le_of_not_gt (fun h => hn (Finset.mem_filter.mpr ⟨hi',h⟩)),i.isLt⟩
  have := card_sdiff_add_card_eq_card (show V ⊆ U from filter_subset _ _)
  omega

-- The number of preimages of an occupied endpoint is preserved up to the merging suffix.
lemma rotation_test {r : Fin n → Fin n} (inv : LeftInverse b r) {D : ℕ}
    (bad : ∀ w : List Bool, w.length ≤ D →
      ∀ x y z, x ≠ y → x ≠ z → y ≠ z → readPair a b w x = readPair a b w y →
        readPair a b w y ≠ readPair a b w z)
    (comp : B = Aᶜ) {u v : Fin n} (ne : u ≠ v)
    (w : List Bool) (eq : readPair a b w u = readPair a b w v)
    (i : ℕ) (len : i+1+w.length ≤ D)
    (h : r^[i] u ∈ (A.image a ∩ B.image a)) : r^[i] v ∉ univ.image a := by
  obtain ⟨hx,hy⟩ := mem_inter.mp h
  obtain ⟨x,hx,ex⟩ := mem_image.mp hx
  obtain ⟨y,hy,ey⟩ := mem_image.mp hy
  rintro hz
  obtain ⟨z,_,ez⟩ := mem_image.mp hz
  let P := [true] ++ List.replicate i false
  have step (s t : Fin n) (he : a s = r^[i] t) : readPair a b (P++w) s = readPair a b w t := by
    have rot (j : ℕ) (k : Fin n) : readPair a b (List.replicate j false) k = b^[j] k := by
      induction j generalizing k with
      | zero => rfl
      | succ j ih =>
        rw [List.replicate_succ,iterate_succ_apply]
        exact ih (b k)
    rw [read_append,show readPair a b P s = b^[i] (a s) from rot i (a s),he,inv.iterate i t]
  have dis : x ≠ y := by rintro rfl; simp [comp,hx] at hy
  have neq : r^[i] u ≠ r^[i] v := fun e => ne ((inv.injective.iterate i) e)
  have dx : x ≠ z := by rintro rfl; exact neq (ex.symm.trans ez)
  have dy : y ≠ z := by rintro rfl; exact neq (ey.symm.trans ez)
  exact bad (P++w) (by simp [P]; omega) x y z dis dx dy
    ((step _ _ ex).trans (step _ _ ey).symm) ((step _ _ ey).trans (eq.trans (step _ _ ez).symm))

lemma double_hole_count (comp : B = Aᶜ)
    (ia : Set.InjOn a ↑A) (ib : Set.InjOn a ↑B) :
    (A ∩ (A.image a ∩ B.image a)).card + (B ∩ (A.image a ∩ B.image a)).card =
      (A \ univ.image a).card + (B \ univ.image a).card := by
  have split (S : Finset (Fin n)) : (A ∩ S).card + (B ∩ S).card = S.card := by
    rw [comp,inter_comm A,inter_comm Aᶜ,← sdiff_eq_inter_compl,add_comm,card_sdiff_add_card_inter]
  have all : A.image a ∪ B.image a = univ.image a := by rw [← image_union,comp,union_compl]
  have hc := card_union_add_card_inter (A.image a) (B.image a)
  rw [all,card_image_of_injOn ia,card_image_of_injOn ib] at hc
  have ht := card_add_card_compl A
  rw [← comp,Fintype.card_fin] at ht
  rw [split]
  have h := split (univ.image a)ᶜ
  rw [card_compl,Fintype.card_fin] at h
  simp only [sdiff_eq_inter_compl]
  have := card_le_univ (univ.image a)
  rw [Fintype.card_fin] at this
  omega

variable {r : Fin n → Fin n}

lemma double_sweep (hr : Bijective r) (ca : oneOrbit r A) (cb : oneOrbit r B)
    {p q : Fin n} (hp : p ∈ A) (hq : q ∈ B)
    {F R : Finset (Fin n)} (sub : F ⊆ B) (eq : R.card = F.card)
    {k : ℕ} (_hk : k ≤ 2*B.card) (hk' : k ≤ A.card)
    (test : ∀ j < k, r^[j] q ∈ F → r^[j] p ∈ R) :
    F.card ≤ 2*B.card-k ∧
    (F.card = 2*B.card-k →
      (∀ j, k ≤ j → j < 2*B.card → r^[j] q ∈ F) ∧
      (q ∉ F → p ∉ R)) := by
  let U := (range B.card).filter fun j => r^[j] q ∈ F
  let V := (range (2*B.card)).filter fun j => r^[j] q ∈ F
  let W := V ∩ range k
  let Z := Ico k (2*B.card)
  have cnt : U.card = F.card := by
    apply card_bij (fun i _ => r^[i] q)
    · intro i hi; exact (Finset.mem_filter.mp hi).2
    · intro i hi j hj he
      have h := (orbit_segment cb hr hq).2.2.1
      exact congrArg Fin.val (h (a₁ := ⟨i,mem_range.mp (Finset.mem_filter.mp hi).1⟩)
        (a₂ := ⟨j,mem_range.mp (Finset.mem_filter.mp hj).1⟩) he)
    · intro y hy
      obtain ⟨i,hi⟩ := (orbit_segment cb hr hq).2.2.2 _ (sub hy)
      exact ⟨i.val,Finset.mem_filter.mpr ⟨mem_range.mpr i.isLt,by rwa [hi]⟩,hi⟩
  have cv : V.card = 2*F.card := by
    have eu : V = U ∪ U.image (· + B.card) := by
      ext i
      simp only [V,U,Finset.mem_filter,mem_union,mem_image,mem_range]
      constructor
      · rintro ⟨hi,hf⟩
        by_cases h : i < B.card
        · exact Or.inl ⟨h,hf⟩
        · right
          refine ⟨i-B.card,⟨by omega,?_⟩,by omega⟩
          rw [← back_shift hr cb hq (i-B.card),Nat.sub_add_cancel (by omega)]
          exact hf
      · rintro (⟨hi,he⟩|⟨j,⟨hj,he⟩,rfl⟩)
        · exact ⟨by omega,he⟩
        · exact ⟨by omega,by rwa [back_shift hr cb hq]⟩
    have dis : Disjoint U (U.image (· + B.card)) := by
      rw [Finset.disjoint_left]
      intro i hi hj
      obtain ⟨j,hj,rfl⟩ := mem_image.mp hj
      have := mem_range.mp (Finset.mem_filter.mp hi).1
      omega
    rw [eu,card_union_of_disjoint dis,card_image_of_injective _ (add_left_injective _),cnt]
    omega
  have mapW : W.image (fun j => r^[j] p) ⊆ R := by
    intro x hx
    obtain ⟨i,hi,rfl⟩ := mem_image.mp hx
    exact test i (mem_range.mp (mem_inter.mp hi).2) (Finset.mem_filter.mp (mem_inter.mp hi).1).2
  have injW : Set.InjOn (fun j => r^[j] p) ↑W := by
    intro i hi j hj he
    have hi' := mem_range.mp (mem_inter.mp hi).2
    have hj' := mem_range.mp (mem_inter.mp hj).2
    have inj := (orbit_segment ca hr hp).2.2.1
    exact congrArg Fin.val (inj (a₁ := ⟨i,by omega⟩) (a₂ := ⟨j,by omega⟩) he)
  have wc := card_le_card mapW
  rw [card_image_of_injOn injW,eq] at wc
  have zs : V \ range k ⊆ Z := by intro i hi; simp [V,Z] at hi ⊢; omega
  have zc := card_le_card zs
  have cz : Z.card = 2*B.card-k := by simp [Z]
  have tot : (V \ range k).card + W.card = V.card := card_sdiff_add_card_inter _ _
  refine ⟨by omega,fun he => ⟨?_,?_⟩⟩
  · intro j h₁ h₂
    have ez := eq_of_subset_of_card_le zs (by omega)
    have hm : j ∈ V \ range k := ez.symm ▸ (show j ∈ Z from mem_Ico.mpr ⟨h₁,h₂⟩)
    exact (Finset.mem_filter.mp (mem_sdiff.mp hm).1).2
  · intro hqf hpr
    have full := eq_of_subset_of_card_le mapW (by rw [card_image_of_injOn injW]; omega)
    obtain ⟨i,hi,hi'⟩ := mem_image.mp (full.symm ▸ hpr : p ∈ W.image (fun j => r^[j] p))
    have hi'' := mem_range.mp (mem_inter.mp hi).2
    have ne := (orbit_segment ca hr hp).2.2.1
    have e : i = 0 := congrArg Fin.val (ne (a₁ := ⟨i,by omega⟩) (a₂ := ⟨0,by omega⟩) hi')
    subst i
    exact hqf (Finset.mem_filter.mp (mem_inter.mp hi).1).2


lemma large_forced {D : ℕ} (hr : Bijective r) (inv : LeftInverse b r)
    (ca : oneOrbit r A) (comp : B = Aᶜ)
    (bad : ∀ w : List Bool, w.length ≤ D →
      ∀ x y z, x ≠ y → x ≠ z → y ≠ z → readPair a b w x = readPair a b w y →
        readPair a b w y ≠ readPair a b w z)
    {p q} (hpq : a p = a q) (j : ℕ) (hneq : r^[j] p ≠ r^[j] q)
    (hf : r^[j] q ∈ A.image a)
    (hp : r^[j] p ∈ A.image a) {k : ℕ} (hka : k ≤ A.card) (hk : k+j+2 ≤ D) :
    (A ∩ (A.image a ∩ B.image a)).card ≤ (A \ univ.image a).card + (A.card-k) := by
  obtain ⟨x,hx,ex⟩ := mem_image.mp hp
  obtain ⟨y,hy,ey⟩ := mem_image.mp hf
  have dis : x ≠ y := by rintro rfl; exact hneq (ex.symm.trans ey)
  let w := [true] ++ (List.replicate j false ++ [true])
  have eq : readPair a b w x = readPair a b w y := by
    unfold w
    rw [read_append,read_append a b [true],read_rotate,read_rotate]
    change a (b^[j] (a x)) = a (b^[j] (a y))
    rw [ex,ey,inv.iterate j p,inv.iterate j q,hpq]
  apply pigeon_rotation hr ca inter_subset_left hx hy
  intro i hi he
  exact mem_sdiff.mpr ⟨(orbit_segment ca hr hy).2.1 ⟨i,by
    omega⟩,rotation_test inv bad comp dis w eq i (by simp [w]; omega) (mem_inter.mp he).2⟩

lemma fixed_input {l : ℕ} {F : Finset (Fin n)}
    (hr : Bijective r)
    (cb : oneOrbit r B) (hl : l = B.card)
    (hb : 3 ≤ l ∨ F.card = 1)
    (card : F.card ≤ 2) (pos : 0 < F.card)
    (q₁ q₂ : Fin n) (h₁ : q₁ ∈ B) (h₂ : q₂ ∈ B)
    (h₃ : ∀ j, 2*l-F.card ≤ j → j < 2*l → r^[j] q₁ ∈ F)
    (h₄ : ∀ j, 2*l-F.card ≤ j → j < 2*l → r^[j] q₂ ∈ F) :
    q₁ = q₂ := by
  subst l
  have hpos := card_pos.mpr cb.1
  apply hr.1.iterate (2*B.card-1)
  have hx := h₃ (2*B.card-1) (by omega) (by omega)
  have hy := h₄ (2*B.card-1) (by omega) (by omega)
  by_cases one : F.card = 1
  · exact Finset.card_le_one.mp one.le _ hx _ hy
  have hbig : 3 ≤ B.card := by omega
  let j := 2*B.card-2
  have h₅ := h₃ j (by unfold j; omega) (by unfold j; omega)
  have h₆ := h₄ j (by unfold j; omega) (by unfold j; omega)
  rw [show 2*B.card-1 = j+1 by unfold j; omega] at hx hy ⊢
  by_contra hn
  have hn' : r^[j] q₁ ≠ r^[j] q₂ := by rw [iterate_succ_apply',iterate_succ_apply'] at hn; exact fun e => hn (congrArg r e)
  have e₁ : r^[j] q₁ = r^[j+1] q₂ := by
    by_contra ne
    exact (not_lt.mpr card) (two_lt_card.mpr ⟨_,h₅,_,hx,_,hy,
      (back_distinct hr cb h₁ j 1 (by omega) (by omega)).symm,ne,hn⟩)
  have e₂ : r^[j] q₂ = r^[j+1] q₁ := by
    by_contra ne
    exact (not_lt.mpr card) (two_lt_card.mpr ⟨_,h₆,_,hy,_,hx,
      (back_distinct hr cb h₂ j 1 (by omega) (by omega)).symm,ne,Ne.symm hn⟩)
  rw [iterate_succ_apply'] at e₁ e₂
  apply back_distinct hr cb h₁ j 2 (by omega) (by omega)
  rw [iterate_succ_apply',iterate_succ_apply',← e₂,← e₁]


lemma hole_test {D : ℕ} (inv : LeftInverse b r)
    (bad : ∀ w : List Bool, w.length ≤ D →
      ∀ x y z, x ≠ y → x ≠ z → y ≠ z → readPair a b w x = readPair a b w y →
        readPair a b w y ≠ readPair a b w z)
    (comp : B = Aᶜ) {p q : Fin n} (hp : p ∈ A) (hq : q ∈ B) (eq : a p = a q)
    (j : ℕ) (hj : j+2 ≤ D) :
    (r^[j] p ∈ A.image a ∩ B.image a → r^[j] q ∉ univ.image a) ∧
    (r^[j] q ∈ A.image a ∩ B.image a → r^[j] p ∉ univ.image a) := by
  have ne : p ≠ q := by rintro rfl; simp [comp,hp] at hq
  exact ⟨rotation_test inv bad comp ne [true] eq j hj,
    rotation_test inv bad comp ne.symm [true] eq.symm j hj⟩

set_option maxHeartbeats 900000 in
lemma single_defect {D : ℕ} (hsize : 6 ≤ n) (hr : Bijective r) (inv : LeftInverse b r)
    (ca : oneOrbit r A) (cb : oneOrbit r B) (comp : B = Aᶜ)
    (bad : ∀ w : List Bool, w.length ≤ D →
      ∀ x y z, x ≠ y → x ≠ z → y ≠ z → readPair a b w x = readPair a b w y →
        readPair a b w y ≠ readPair a b w z)
    (ord : B.card < A.card) (hD : D = 4*n/3)
    {p q : Fin n} (hp : p ∈ A) (hq : q ∈ B) (eq : a p = a q)
    (one : (A.image a ∩ B.image a).card ≤ 1)
    (cnt : (A ∩ (A.image a ∩ B.image a)).card + (B ∩ (A.image a ∩ B.image a)).card =
      (A \ univ.image a).card + (B \ univ.image a).card)
    (pos : 0 < (B ∩ A.image a).card)
    (same : (A \ A.image a).card = (B ∩ A.image a).card) : False := by
  have ht := card_add_card_compl A
  rw [← comp,Fintype.card_fin] at ht
  have hl := card_pos.mpr cb.1
  have hn : 6 ≤ n := hsize
  let Z := A.image a ∩ B.image a
  have hz : a p ∈ Z := mem_inter.mpr ⟨mem_image_of_mem _ hp,eq.symm ▸ mem_image_of_mem _ hq⟩
  have test := hole_test inv bad comp hp hq eq
  have ha : a p ∈ A := by
    by_contra h
    have hb : a p ∈ B := by simp [comp,h]
    obtain ⟨i,hi⟩ := (orbit_segment cb hr hq).2.2.2 _ hb
    have hp₁ := (test i.val (by omega)).2 (hi.symm ▸ hz)
    have hp₂ := (test (i.val+B.card) (by omega)).2 (by rw [back_shift hr cb hq,hi]; exact hz)
    have ho : (A \ univ.image a).card ≤ 1 := by
      have split : (A ∩ Z).card + (B ∩ Z).card = Z.card := by
        rw [comp,inter_comm A,inter_comm Aᶜ,← sdiff_eq_inter_compl,add_comm,card_sdiff_add_card_inter]
      unfold Z at *
      omega
    have keep (j : ℕ) : r^[j] p ∈ A := by
      induction j with
      | zero => exact hp
      | succ j ih => rw [iterate_succ_apply']; exact (ca.2 _ ih).1
    exact back_distinct hr ca hp i.val B.card hl ord
      (card_le_one.mp ho _ (mem_sdiff.mpr ⟨keep _,hp₂⟩) _ (mem_sdiff.mpr ⟨keep _,hp₁⟩))
  have cA : (A ∩ Z).card = 1 :=
    le_antisymm ((card_le_card inter_subset_right).trans one)
      (card_pos.mpr ⟨_,mem_inter.mpr ⟨ha,hz⟩⟩)
  have cB : (B ∩ Z).card = 0 := by
    apply card_eq_zero.mpr
    apply eq_empty_iff_forall_notMem.mpr
    intro x hx
    have e := card_le_one.mp one _ (mem_inter.mp hx).2 _ hz
    exact mem_compl.mp (show x ∈ Aᶜ by rw [← comp]; exact (mem_inter.mp hx).1) (e.symm ▸ ha)
  obtain ⟨i,hi⟩ := (orbit_segment ca hr hp).2.2.2 _ ha
  have miss := (test i.val (by omega)).1 (hi.symm ▸ hz)
  have keeps {S} (ho : oneOrbit r S) {x} (hx : x ∈ S) (j : ℕ) : r^[j] x ∈ S := by
    induction j with
    | zero => exact hx
    | succ j ih => rw [iterate_succ_apply']; exact (ho.2 _ ih).1
  have missB : r^[i.val] q ∈ B \ univ.image a := mem_sdiff.mpr ⟨keeps cb hq i.val,miss⟩
  have holeB : 0 < (B \ univ.image a).card := card_pos.mpr ⟨_,missB⟩
  change (A ∩ Z).card + (B ∩ Z).card = _ at cnt
  have occ (x) (hx : x ∈ A) : x ∈ univ.image a := by
    by_contra h
    have := card_pos.mpr (show (A \ univ.image a).Nonempty from ⟨x,mem_sdiff.mpr ⟨hx,h⟩⟩)
    omega
  have forced (j : ℕ) (hj : j+A.card+2 ≤ D) (hf : r^[j] q ∈ A.image a) : r^[j] p ∉ A.image a := by
    intro h
    have ne : p ≠ q := by rintro rfl; simp [comp,hp] at hq
    have h' := large_forced hr inv ca comp bad eq j (mt (hr.1.iterate j).eq_iff.mp ne)
      hf h (k := A.card) le_rfl (by omega)
    change (A ∩ Z).card ≤ _ at h'
    omega
  have last : A.card < 2*B.card → i.val + A.card + 2 > D := by
    intro hlt
    by_contra! h
    have hh := (test (i.val+A.card) h).1 (by rw [back_shift hr ca hp,hi]; exact hz)
    have hb' : r^[i.val+A.card] q ∈ B := by
      obtain ⟨j,he⟩ := (cb.2 _ hq).2 q hq
      have keep (t : ℕ) : r^[t] q ∈ B := by
        induction t with
        | zero => exact hq
        | succ t ih => rw [iterate_succ_apply']; exact (cb.2 _ ih).1
      exact keep _
    have ne := back_distinct hr cb hq i.val (A.card-B.card) (by omega) (by omega)
    apply ne
    have he := card_le_one.mp (show (B \ univ.image a).card ≤ 1 by omega)
      _ (mem_sdiff.mpr ⟨hb',hh⟩) _ missB
    rw [← back_shift hr cb hq (i.val+(A.card-B.card)),show i.val+(A.card-B.card)+B.card = i.val+A.card by omega,he]
  have big : 2*B.card-1 ≤ A.card := by omega
  let F := B ∩ A.image a
  let R := A \ A.image a
  let k := min A.card (D-A.card-1)
  have sweep := double_sweep hr ca cb hp hq (show F ⊆ B from inter_subset_left) same
    (k := min k (2*B.card)) (by omega) (by unfold k; omega)
    (fun j hj hf => mem_sdiff.mpr ⟨(orbit_segment ca hr hp).2.1 ⟨j,by unfold k at hj; omega⟩,
      forced j (by unfold k at hj; omega) (mem_inter.mp hf).2⟩)
  unfold k at sweep
  have sz : F.card ≤ 2 := by omega
  have hnum : F.card > 0 := pos
  have sp : A.card = 2*B.card-1 → i.val = A.card-1 := by omega
  obtain ⟨c,hc⟩ := card_pos.mp pos
  obtain ⟨t,htc⟩ := (orbit_segment cb hr hq).2.2.2 _ (mem_inter.mp hc).1
  have chooseJ : ∃ j ≤ 2*B.card-1, r^[j] q ∈ A.image a ∧ r^[j] p ∈ A.image a := by
    by_cases small : F.card = 1
    · have h₁ := forced t.val (by omega) (by rw [htc]; exact (mem_inter.mp hc).2)
      refine ⟨t.val+B.card,by omega,by rw [back_shift hr cb hq,htc]; exact (mem_inter.mp hc).2,?_⟩
      by_contra h₂
      have kr := keeps ca hp (t.val+B.card)
      exact back_distinct hr ca hp t.val B.card hl ord
        (card_le_one.mp (show R.card ≤ 1 by unfold R; unfold F at small; omega)
          _ (mem_sdiff.mpr ⟨kr,h₂⟩) _ (mem_sdiff.mpr ⟨(orbit_segment ca hr hp).2.1 ⟨t.val,by omega⟩,h₁⟩))
    · have eqF : F.card = 2 := by omega
      have bound : A.card = 2*B.card-1 := by omega
      have hit := sweep.2 (by omega)
      have hqf : q ∉ F := by
        intro h
        have h1 := hit.1 (2*B.card-1) (by omega) (by omega)
        have h2 := hit.1 (2*B.card-2) (by omega) (by omega)
        have l3 : 3 ≤ B.card := by omega
        have ne₁ (d : ℕ) (hd : d = 1 ∨ d = 2) : r^[2*B.card-d] q ≠ q := by
          rw [show 2*B.card-d = (B.card-d)+B.card by omega,back_shift hr cb hq]
          simpa using back_distinct hr cb hq 0 (B.card-d) (by omega) (by omega)
        exact (not_lt.mpr sz) (two_lt_card.mpr ⟨_,h,_,h1,_,h2,(ne₁ 1 (by simp)).symm,
          (ne₁ 2 (by simp)).symm,by
            rw [show 2*B.card-1 = 2*B.card-2+1 by omega]
            exact back_distinct hr cb hq _ 1 (by omega) (by omega)⟩)
      refine ⟨A.card,by omega,?_,?_⟩
      · exact (mem_inter.mp (hit.1 A.card (by omega) (by omega))).2
      · rw [(orbit_segment ca hr hp).1]
        by_contra h
        exact hit.2 hqf (mem_sdiff.mpr ⟨hp,h⟩)
  obtain ⟨j,hj,hf,hp'⟩ := chooseJ
  obtain ⟨u,hu,eu⟩ := mem_image.mp hp'
  obtain ⟨v,hv,ev⟩ := mem_image.mp hf
  have ne : p ≠ q := by rintro rfl; simp [comp,hp] at hq
  have nuv : u ≠ v := by rintro rfl; exact ne (hr.1.iterate j (eu.symm.trans ev))
  obtain ⟨s,es⟩ := (orbit_segment ca hr hu).2.2.2 _ ha
  obtain ⟨t',et⟩ := (orbit_segment ca hr hv).2.2.2 _ ha
  have diff : s.val ≠ t'.val := by intro ee; rw [ee] at es; exact nuv (hr.1.iterate _ (es.trans et.symm))
  have len : min s.val t'.val+j+3 ≤ D := by
    by_cases hx : j = A.card ∧ A.card = 2*B.card-1
    · obtain ⟨rfl,hx⟩ := hx
      rw [(orbit_segment ca hr hp).1] at eu
      have skip (w : Fin n) (_hw : w ∈ A) (e : r^[A.card-1] w = a p) : w = p := by
        apply hr.1.iterate (A.card-1)
        rw [e,← hi,sp hx]
      have hu' : s.val ≠ A.card-1 := by
        intro ee; rw [ee] at es
        have := skip u hu es
        subst u
        have h := back_distinct hr ca hp 0 (A.card-1) (by omega) (by omega)
        exact h (by simpa [eu] using es)
      have hv' : t'.val ≠ A.card-1 := by
        intro ee; rw [ee] at et
        have := skip v hv et
        subst v
        have h := (orbit_segment cb hr hq).2.1 (⟨0,hl⟩ : Fin B.card)
        have h' : r^[A.card] q ∈ B := by
          rw [hx,show 2*B.card-1 = (B.card-1)+B.card by omega,back_shift hr cb hq]
          exact (orbit_segment cb hr hq).2.1 ⟨_,by omega⟩
        rw [← ev,comp] at h'
        exact mem_compl.mp h' ha
      omega
    · omega
  let W := [true] ++ (List.replicate j false ++ [true])
  have merge : readPair a b W u = readPair a b W v := by
    unfold W
    rw [read_append,read_append a b [true],read_rotate,read_rotate]
    change a (b^[j] (a u)) = a (b^[j] (a v))
    rw [eu,ev,inv.iterate j p,inv.iterate j q,eq]
  rcases le_total s.val t'.val with h|h
  · rw [min_eq_left h] at len
    exact rotation_test inv bad comp nuv W merge s.val (by simp [W]; omega)
      (es.symm ▸ hz) (occ _ ((orbit_segment ca hr hv).2.1 s))
  · rw [min_eq_right h] at len
    exact rotation_test inv bad comp nuv.symm W merge.symm t'.val (by simp [W]; omega)
      (et.symm ▸ hz) (occ _ ((orbit_segment ca hr hu).2.1 t'))

lemma cycle_keeps (ca : oneOrbit r A) {p : Fin n} (hp : p ∈ A) (j : ℕ) : r^[j] p ∈ A := by
  induction j with
  | zero => exact hp
  | succ j ih => rw [iterate_succ_apply']; exact (ca.2 _ ih).1

lemma short_double_holes {D : ℕ} (hr : Bijective r) (inv : LeftInverse b r)
    (ca : oneOrbit r A) (cb : oneOrbit r B) (comp : B = Aᶜ)
    (bad : ∀ w : List Bool, w.length ≤ D →
      ∀ x y z, x ≠ y → x ≠ z → y ≠ z → readPair a b w x = readPair a b w y →
        readPair a b w y ≠ readPair a b w z)
    (ord : B.card < A.card) (len : 2*B.card+1 ≤ D)
    {p q : Fin n} (hp : p ∈ A) (hq : q ∈ B) (eq : a p = a q)
    (hy : 0 < (B ∩ (A.image a ∩ B.image a)).card) : 1 < (A \ univ.image a).card := by
  obtain ⟨y,hy⟩ := card_pos.mp hy
  obtain ⟨i,hi⟩ := (orbit_segment cb hr hq).2.2.2 _ (mem_inter.mp hy).1
  have hz := (mem_inter.mp hy).2
  have test := hole_test inv bad comp hp hq eq
  have h₁ := (test i.val (by omega)).2 (hi.symm ▸ hz)
  have h₂ := (test (i.val+B.card) (by omega)).2 (by rw [back_shift hr cb hq,hi]; exact hz)
  exact one_lt_card.mpr ⟨_,mem_sdiff.mpr ⟨cycle_keeps ca hp _,h₂⟩,
    _,mem_sdiff.mpr ⟨cycle_keeps ca hp _,h₁⟩,back_distinct hr ca hp i.val B.card (card_pos.mpr cb.1) ord⟩

lemma long_double_unique {D : ℕ} (hr : Bijective r) (inv : LeftInverse b r)
    (ca : oneOrbit r A) (cb : oneOrbit r B) (comp : B = Aᶜ)
    (bad : ∀ w : List Bool, w.length ≤ D →
      ∀ x y z, x ≠ y → x ≠ z → y ≠ z → readPair a b w x = readPair a b w y →
        readPair a b w y ≠ readPair a b w z)
    (ord : A.card = 2*B.card-1) (len : D = 2*A.card)
    {p q : Fin n} (hp : p ∈ A) (hq : q ∈ B) (eq : a p = a q)
    (holes : (B \ univ.image a).card ≤ 1) :
    (A ∩ (A.image a ∩ B.image a)).card ≤ 1 := by
  have hl := card_pos.mpr cb.1
  have loc (z) (hz : z ∈ A ∩ (A.image a ∩ B.image a)) : z = r^[A.card-1] p := by
    obtain ⟨i,hi⟩ := (orbit_segment ca hr hp).2.2.2 _ (mem_inter.mp hz).1
    have test := hole_test inv bad comp hp hq eq
    have h₁ := (test i.val (by omega)).1 (by rw [hi]; exact (mem_inter.mp hz).2)
    have e : i.val = A.card-1 := by
      by_contra ne
      have h₂ := (test (i.val+A.card) (by omega)).1 (by rw [back_shift hr ca hp,hi]; exact (mem_inter.mp hz).2)
      have he := card_le_one.mp holes _ (mem_sdiff.mpr ⟨cycle_keeps cb hq _,h₂⟩)
        _ (mem_sdiff.mpr ⟨cycle_keeps cb hq _,h₁⟩)
      have l2 : 2 ≤ B.card := by omega
      apply back_distinct hr cb hq i.val (B.card-1) (by omega) (by omega)
      rw [← back_shift hr cb hq (i.val+(B.card-1)),show i.val+(B.card-1)+B.card = i.val+A.card by omega,he]
    rw [← hi,e]
  exact Finset.card_le_one.mpr fun x hx y hy => (loc _ hx).trans (loc _ hy).symm

lemma incoming_balance (comp : B = Aᶜ) (ia : Set.InjOn a ↑A) (ib : Set.InjOn a ↑B) :
    (A.filter fun x => incoming a x = 0).card = (A \ univ.image a).card ∧
    (A.filter fun x => incoming a x = 2).card = (A ∩ (A.image a ∩ B.image a)).card := by
  have val (x) : incoming a x =
      (if x ∈ A.image a then 1 else 0) + (if x ∈ B.image a then 1 else 0) := by
    have part (T : Finset (Fin n)) (inj : Set.InjOn a ↑T) :
        (T.filter fun y => a y = x).card = if x ∈ T.image a then 1 else 0 := by
      split
      · next h =>
        obtain ⟨y,hy,he⟩ := mem_image.mp h
        apply le_antisymm
        · rw [Finset.card_le_one]
          intro z hz w hw
          exact inj (Finset.mem_filter.mp hz).1 (Finset.mem_filter.mp hw).1
            ((Finset.mem_filter.mp hz).2.trans (Finset.mem_filter.mp hw).2.symm)
        · exact card_pos.mpr ⟨y,Finset.mem_filter.mpr ⟨hy,he⟩⟩
      · next h =>
        apply card_eq_zero.mpr
        exact eq_empty_iff_forall_notMem.mpr fun y hy => h (mem_image.mpr ⟨y,Finset.mem_filter.mp hy⟩)
    rw [← part A ia,← part B ib]
    have eq : univ = A ∪ B := by rw [comp,union_compl]
    unfold incoming
    rw [eq,filter_union,card_union_of_disjoint ((show Disjoint A B by rw [comp]; exact disjoint_compl_right).mono
      (filter_subset _ _) (filter_subset _ _))]
  have all : univ.image a = A.image a ∪ B.image a := by rw [← image_union,comp,union_compl]
  constructor
  · congr 1
    ext x
    simp only [Finset.mem_filter,mem_sdiff,val,all,mem_union]
    split_ifs <;> simp_all
  · congr 1
    ext x
    simp only [Finset.mem_filter,mem_inter,val]
    split_ifs <;> simp_all


lemma crossing_positive (hn : 6 ≤ n) (sync : ∃ w, ∀ x y, readPair a b w x = readPair a b w y)
    (perm : Bijective b) (comp : B = Aᶜ) (ca : oneOrbit b A)
    (ia : Set.InjOn a ↑A) (ord : B.card < A.card) : 0 < (B ∩ A.image a).card := by
  by_contra! hz
  have sub : A.image a ⊆ A := by
    intro y hy
    by_contra h
    exact (not_lt.mpr hz) (card_pos.mpr ⟨y,mem_inter.mpr ⟨by simp [comp,h],hy⟩⟩)
  have inj (w : List Bool) : Set.InjOn (readPair a b w) ↑A := by
    induction w with
    | nil => exact Set.injOn_id _
    | cons t w ih =>
      intro x hx y hy he
      cases t
      · exact perm.1 (ih (ca.2 _ hx).1 (ca.2 _ hy).1 he)
      · exact ia hx hy (ih (sub (mem_image_of_mem _ hx)) (sub (mem_image_of_mem _ hy)) he)
  obtain ⟨w,hw⟩ := sync
  have le : A.card ≤ 1 := card_le_one.mpr (fun x hx y hy => inj w hx hy (hw x y))
  have ht := card_add_card_compl A
  rw [← comp,Fintype.card_fin] at ht
  omega

lemma defect_card (comp : B = Aᶜ) (ia : Set.InjOn a ↑A) (ib : Set.InjOn a ↑B) :
    (A.image a ∩ B.image a).card + (univ.image a).card = n := by
  have h := card_union_add_card_inter (A.image a) (B.image a)
  rw [← image_union,card_image_of_injOn ia,card_image_of_injOn ib,comp,
      union_compl,card_add_card_compl,Fintype.card_fin] at h
  rw [comp]
  exact (add_comm _ _).trans h

set_option maxHeartbeats 1000000 in
theorem twoCycleTriple {n : ℕ} (hn : 6 ≤ n) (a b : Fin n → Fin n)
    (sync : ∃ w, ∀ x y, readPair a b w x = readPair a b w y)
    (perm : Function.Bijective b) (A B : Finset (Fin n)) (comp : B = Aᶜ)
    (ca : oneOrbit b A) (cb : oneOrbit b B) (order : B.card ≤ A.card)
    (ia : Set.InjOn a ↑A) (ib : Set.InjOn a ↑B)
    (caseH : (Finset.univ.image a).card = n-1 ∨ A.card = B.card ∨
      (2*B.card-1 ≤ A.card ∧ (A.filter fun x => incoming a x = 0).card <
        (A.filter fun x => incoming a x = 2).card)) :
    ∃ w : List Bool, w.length ≤ 4*n/3 ∧
      (A.card = B.card → w.length ≤ 2*A.card+1) ∧
      ∃ x y z, x ≠ y ∧ x ≠ z ∧ y ≠ z ∧ readPair a b w x = readPair a b w y ∧
        readPair a b w y = readPair a b w z := by
  classical
  by_cases eq : A.card = B.card
  · obtain ⟨w,h₁,h₂,h₃⟩ := twoCycleTriple_equal hn a b sync perm A B comp ca cb eq ia ib
    exact ⟨w,h₁,fun _ => h₂,h₃⟩
  have ord : B.card < A.card := by omega
  let r := (Equiv.ofBijective b perm).symm
  have hr : Bijective (r : Fin n → Fin n) := r.bijective
  have inv : LeftInverse b r := (Equiv.ofBijective b perm).apply_symm_apply
  have rev : LeftInverse r b := (Equiv.ofBijective b perm).symm_apply_apply
  have ra := reverse_orbit perm ca r rev
  have rb := reverse_orbit perm cb r rev
  let D := 4*n/3
  have ht := card_add_card_compl A
  rw [← comp,Fintype.card_fin] at ht
  have hl := card_pos.mpr cb.1
  obtain ⟨p,hp,q,hq,eqp⟩ := merge_input hn a b sync perm A B comp ia ib
  by_contra! fail
  have bad : ∀ w : List Bool, w.length ≤ D →
      ∀ x y z, x ≠ y → x ≠ z → y ≠ z → readPair a b w x = readPair a b w y →
        readPair a b w y ≠ readPair a b w z :=
    fun w hw => fail w hw (fun h => (eq h).elim)
  let Z := A.image a ∩ B.image a
  let F := B ∩ A.image a
  let R := A \ A.image a
  have pos : 0 < F.card := crossing_positive hn sync perm comp ca ia ord
  have same : R.card = F.card := by
    have c := card_sdiff_add_card_inter A (A.image a)
    have c' := card_sdiff_add_card_inter (A.image a) A
    rw [card_image_of_injOn ia,inter_comm (A.image a)] at c'
    have e : A.image a \ A = F := by unfold F; rw [comp,sdiff_eq_inter_compl,inter_comm]
    rw [e] at c'
    unfold R
    omega
  have cnt := double_hole_count comp ia ib
  have split : (A ∩ Z).card + (B ∩ Z).card = Z.card := by
    rw [comp,inter_comm A,inter_comm Aᶜ,← sdiff_eq_inter_compl,add_comm,card_sdiff_add_card_inter]
  change (A ∩ Z).card + (B ∩ Z).card = _ at cnt
  have many : 1 < Z.card := by
    by_contra! one
    exact single_defect hn hr inv ra rb comp bad ord rfl hp hq eqp one cnt pos same
  have other := defect_card comp ia ib
  change Z.card + _ = n at other
  have dg : D = 4*n/3 := rfl
  have excess : 2*B.card-1 ≤ A.card ∧ (A \ univ.image a).card < (A ∩ Z).card := by
    rcases caseH with h|h|⟨h₁,h₂⟩
    · omega
    · contradiction
    · obtain ⟨i,j⟩ := incoming_balance comp ia ib
      rw [i,j] at h₂
      exact ⟨h₁,h₂⟩
  have push (u v) (hu : u ∈ A) (hv : v ∈ B) (he : a u = a v)
      (k : ℕ) (hk : k ≤ A.card) (hg : (A \ univ.image a).card + (A.card-k) < (A ∩ Z).card)
      (j : ℕ) (hlen : k+j+2 ≤ D) (hf : r^[j] v ∈ F) : r^[j] u ∈ R := by
    have ne : u ≠ v := by rintro rfl; simp [comp,hu] at hv
    refine mem_sdiff.mpr ⟨cycle_keeps ra hu _,fun h => ?_⟩
    exact hg.not_ge (large_forced hr inv ra comp bad he j (mt (hr.1.iterate j).eq_iff.mp ne)
      (mem_inter.mp hf).2 h hk hlen)
  have sweep (u v) (hu : u ∈ A) (hv : v ∈ B) (_he : a u = a v) {k : ℕ} :=
    double_sweep hr ra rb hu hv (show F ⊆ B from inter_subset_left) same (k := k)
  have limit := (sweep p q hp hq eqp (k := 2*B.card-2) (by omega) (by omega)
      (fun j hj => push p q hp hq eqp A.card le_rfl (by omega) j (by omega))).1
  have sz : F.card ≤ 2 := by omega
  have finish (k : ℕ) (hk : k ≤ A.card)
      (hg : (A \ univ.image a).card + (A.card-k) < (A ∩ Z).card)
      (hlen : k+(2*B.card-F.card)+1 ≤ D)
      (hc : 3 ≤ B.card ∨ F.card = 1) : False := by
    have hit (z) (hz : z ∈ Z) : ∃ v ∈ B, a v = z ∧
        ∀ j, 2*B.card-F.card ≤ j → j < 2*B.card → r^[j] v ∈ F := by
      obtain ⟨u,hu,eu⟩ := mem_image.mp (mem_inter.mp hz).1
      obtain ⟨v,hv,ev⟩ := mem_image.mp (mem_inter.mp hz).2
      have h := eu.trans ev.symm
      have sw := sweep u v hu hv h (k := 2*B.card-F.card) (by omega) (by omega)
        (fun j hj => push u v hu hv h k hk hg j (by omega))
      exact ⟨v,hv,ev,(sw.2 (by omega)).1⟩
    obtain ⟨z,hz,t,ht',ne⟩ := one_lt_card.mp many
    obtain ⟨v,hv,ev,hv'⟩ := hit z hz
    obtain ⟨w,hw,ew,hw'⟩ := hit t ht'
    have e := fixed_input hr rb rfl hc sz pos v w hv hw hv' hw'
    exact ne (ev.symm.trans ((congrArg a e).trans ew))
  by_cases big : 2*B.card ≤ A.card
  · have lim := (sweep p q hp hq eqp (k := 2*B.card-1) (by omega) (by omega)
      (fun j hj => push p q hp hq eqp A.card le_rfl (by omega) j (by omega))).1
    exact finish A.card le_rfl (by omega) (by omega) (by omega)
  have boundary : A.card = 2*B.card-1 := by omega
  have len : D = 2*A.card := by omega
  by_cases two : F.card = 2
  · exact finish A.card le_rfl (by omega) (by omega) (by omega)
  have hR : R.card = 1 := by omega
  have hA : (A \ univ.image a).card ≤ 1 := by
    refine le_trans (card_le_card ?_) hR.le
    intro x hx
    obtain ⟨hx,nh⟩ := mem_sdiff.mp hx
    exact mem_sdiff.mpr ⟨hx,fun hm => nh (image_mono a (subset_univ A) hm)⟩
  have zero : (B ∩ Z).card = 0 := by
    by_contra! ne
    have l3 : 3 ≤ B.card := by omega
    exact hA.not_gt (short_double_holes hr inv ra rb comp bad ord (by omega) hp hq eqp (show 0 < (B ∩ Z).card by omega))
  by_cases extra : (A \ univ.image a).card + 2 ≤ (A ∩ Z).card
  · exact finish (A.card-1) (by omega) (by omega) (by omega) (by omega)
  have bound := long_double_unique hr inv ra rb comp bad boundary len hp hq eqp (by omega)
  change (A ∩ Z).card ≤ 1 at bound
  omega

#print axioms twoCycleTriple



