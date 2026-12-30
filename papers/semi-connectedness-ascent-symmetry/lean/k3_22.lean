-- Semi-connectedness from the highest ascent coefficient — Theorem, part 1.
import Mathlib

open Classical in
def bestColor {n : ℕ} (E : Fin n → Fin n → Prop) (U : Set (Fin n))
    (c : Fin n → Fin n) : Prop :=
  let good := fun d : Fin n → Fin n => ∀ u ∈ U, ∀ v ∈ U, E u v → d u ≠ d v
  let asc := fun d : Fin n → Fin n =>
    (Finset.univ.filter fun z : Fin n × Fin n =>
      z.1 ∈ U ∧ z.2 ∈ U ∧ E z.1 z.2 ∧ d z.1 < d z.2).card
  good c ∧ ∀ d, good d → asc d ≤ asc c

open Classical in
def symmetricTop {n : ℕ} (E : Fin n → Fin n → Prop) : Prop :=
  let coeff := fun a : Fin n → ℕ =>
    (Finset.univ.filter fun c : Fin n → Fin n =>
      bestColor E Set.univ c ∧ ∀ i, (Finset.univ.filter fun v => c v = i).card = a i).card
  ∀ a (p : Equiv.Perm (Fin n)), coeff a = coeff (a ∘ p)

def smallEnd {n : ℕ} (E : Fin n → Fin n → Prop) (U : Set (Fin n)) : Prop :=
  ∀ c, bestColor E U c → ∀ x ∈ U, ∀ y ∈ U, (∀ z ∈ U, c x ≤ c z) → c x = c y → x = y

section
open Classical Finset Relation

private lemma compressLabels {n : ℕ} {α : Type} [LinearOrder α] (k : Fin n → α) :
    ∃ d : Fin n → Fin n, (∀ x y, d x < d y ↔ k x < k y) ∧
      (∀ x y, d x = d y ↔ k x = k y) := by
  let A := univ.image k
  have h : A.card ≤ n := card_image_le.trans (by simp)
  let e := (A.orderIsoOfFin rfl).symm
  let p := fun x => (⟨k x,mem_image_of_mem k (mem_univ x)⟩ : A)
  refine ⟨fun x => Fin.castLEOrderEmb h (e (p x)),fun x y => ?_,fun x y => ?_⟩
  · simp only [OrderEmbedding.lt_iff_lt,OrderIso.lt_iff_lt]
    rfl
  · simp [p]

private lemma bestExists {n : ℕ} (E : Fin n → Fin n → Prop)
    (simple : ∀ x y, E x y → ¬ E y x) :
    ∃ c, bestColor E Set.univ c := by
  let good := fun d : Fin n → Fin n => ∀ u ∈ (Set.univ : Set (Fin n)),
    ∀ v ∈ (Set.univ : Set (Fin n)), E u v → d u ≠ d v
  have gid : good id := by
    intro u _ v _ e eq
    change u = v at eq
    subst v
    exact simple u u e e
  obtain ⟨c,hc,mc⟩ := (univ.filter good).exists_max_image (fun d =>
    (univ.filter fun z : Fin n × Fin n =>
      z.1 ∈ (Set.univ : Set (Fin n)) ∧ z.2 ∈ (Set.univ : Set (Fin n)) ∧
      E z.1 z.2 ∧ d z.1 < d z.2).card) ⟨id,mem_filter.mpr ⟨mem_univ _,gid⟩⟩
  refine ⟨c,(mem_filter.mp hc).2,fun d hd => ?_⟩
  simpa only [Set.mem_univ,true_and] using mc d (mem_filter.mpr ⟨mem_univ _,hd⟩)

private lemma swapClass {n : ℕ} {E : Fin n → Fin n → Prop} (symm : symmetricTop E)
    {c : Fin n → Fin n} (hc : bestColor E Set.univ c) (i j : Fin n) :
    ∃ d, bestColor E Set.univ d ∧ (univ.filter fun v => d v = j).card =
      (univ.filter fun v => c v = i).card := by
  let a := fun k => (univ.filter fun v => c v = k).card
  have eq := symm a (Equiv.swap i j)
  have pos : 0 < (univ.filter fun d : Fin n → Fin n =>
      bestColor E Set.univ d ∧ ∀ k, (univ.filter fun v => d v = k).card = a k).card :=
    card_pos.mpr ⟨c,mem_filter.mpr ⟨mem_univ _,hc,fun _ => rfl⟩⟩
  dsimp only at eq
  erw [eq] at pos
  obtain ⟨d,hd⟩ := card_pos.mp pos
  obtain ⟨_,hd,hk⟩ := mem_filter.mp hd
  exact ⟨d,hd,by simpa [Function.comp,a] using hk j⟩

private lemma reverseBest {n : ℕ} {E : Fin n → Fin n → Prop} {c : Fin n → Fin n}
    (hc : bestColor E Set.univ c) :
    bestColor (Function.swap E) Set.univ (fun x => (c x).rev) := by
  have count : ∀ d : Fin n → Fin n,
      (univ.filter fun z : Fin n × Fin n => Function.swap E z.1 z.2 ∧ d z.1 < d z.2).card =
      (univ.filter fun z : Fin n × Fin n => E z.1 z.2 ∧ (d z.1).rev < (d z.2).rev).card := by
    intro d
    apply card_bij' (fun p _ => p.swap) (fun p _ => p.swap) <;>
      rintro ⟨x,y⟩ <;> simp [Function.swap]
  unfold bestColor at hc ⊢
  simp only [Set.mem_univ,true_and,forall_const] at hc ⊢
  refine ⟨fun x y xy eq => hc.1 y x xy (Fin.rev_involutive.injective eq.symm),?_⟩
  intro d hd
  rw [count d,count (fun x => (c x).rev)]
  simp only [Fin.rev_rev]
  exact hc.2 (fun x => (d x).rev) (fun x y xy eq => hd y x xy (Fin.rev_involutive.injective eq.symm))

-- Move a predecessor-closed set to the front and compare internal scores.
private lemma pushCut {n : ℕ} {E : Fin n → Fin n → Prop} {c : Fin n → Fin n}
    (hc : bestColor E Set.univ c) (U : Set (Fin n))
    (predU : ∀ x y, E x y → y ∈ U → x ∈ U) (d : Fin n → Fin n)
    (gd : ∀ x ∈ U, ∀ y ∈ U, E x y → d x ≠ d y) :
    (univ.filter fun z : Fin n × Fin n =>
      z.1 ∈ U ∧ z.2 ∈ U ∧ E z.1 z.2 ∧ d z.1 < d z.2).card ≤
    (univ.filter fun z : Fin n × Fin n =>
      z.1 ∈ U ∧ z.2 ∈ U ∧ E z.1 z.2 ∧ c z.1 < c z.2).card ∧
    (d = c → ∀ x ∈ U, ∀ y ∉ U, E x y → c x < c y) := by
  let key := fun x => if x ∈ U then toLex (false,d x) else toLex (true,c x)
  obtain ⟨f,lt,eq⟩ := compressLabels key
  have ff : ∀ x y, E x y → f x ≠ f y := by
    intro x y xy
    rw [ne_eq,eq]
    by_cases hy : y ∈ U
    · have hx := predU x y xy hy
      simp [key,hx,hy,gd x hx y hy xy]
    by_cases hx : x ∈ U
    · simp [key,hx,hy]
    simp [key,hx,hy,hc.1 x (Set.mem_univ _) y (Set.mem_univ _) xy]
  have better := hc.2 f (fun x _ y _ => ff x y)
  simp only [Set.mem_univ,true_and] at better
  let score := fun b : Fin n → Fin n =>
    univ.filter fun z : Fin n × Fin n => E z.1 z.2 ∧ b z.1 < b z.2
  let inside := fun b : Fin n → Fin n =>
    univ.filter fun z : Fin n × Fin n => z.1 ∈ U ∧ z.2 ∈ U ∧ E z.1 z.2 ∧ b z.1 < b z.2
  have sub : ∀ b, inside b ⊆ score b := by
    intro b z hz
    exact mem_filter.mpr ⟨mem_univ _,(mem_filter.mp hz).2.2.2⟩
  have same : inside f = inside d := by
    ext ⟨x,y⟩
    by_cases hx : x ∈ U <;> by_cases hy : y ∈ U <;>
      simp [inside,hx,hy,lt,key,Prod.Lex.toLex_lt_toLex]
  have extSub : score c \ inside c ⊆ score f \ inside f := by
    rintro ⟨x,y⟩ hz
    obtain ⟨h1,h2⟩ := mem_sdiff.mp hz
    obtain ⟨_,xy,l⟩ := mem_filter.mp h1
    have hy : y ∉ U := fun h => h2 (mem_filter.mpr ⟨mem_univ _,predU x y xy h,h,xy,l⟩)
    by_cases hx : x ∈ U <;> simp [score,inside,hx,hy,xy,lt,key,Prod.Lex.toLex_lt_toLex,l]
  have e1 := card_sdiff_add_card_eq_card (sub c)
  have e2 := card_sdiff_add_card_eq_card (sub f)
  change (score f).card ≤ (score c).card at better
  have weak := card_le_card extSub
  constructor
  · change (inside d).card ≤ (inside c).card
    rw [← same]
    omega
  · rintro rfl x hx y hy xy
    by_contra hn
    have gain : (x,y) ∈ score f \ inside f := by
      simp [score,inside,hx,hy,xy,lt,key,Prod.Lex.toLex_lt_toLex]
    have strict := card_lt_card ((ssubset_iff_of_subset extSub).mpr
      ⟨(x,y),gain,by simp [score,hn]⟩)
    have e3 : (inside f).card = (inside d).card := congrArg Finset.card same
    omega

private lemma startLarge {n : ℕ} (E : Fin n → Fin n → Prop)
    (simple : ∀ x y, E x y → ¬ E y x)
    (move : ∀ c, bestColor E Set.univ c → ∀ i j : Fin n,
      ∃ d, bestColor E Set.univ d ∧ (univ.filter fun v => d v = j).card =
        (univ.filter fun v => c v = i).card) (s t : Fin n)
    (ends : ∀ x, ReflTransGen E s x ∧ ReflTransGen E x t)
    (middle : ∀ x y, ReflTransGen E x y → ReflTransGen E y x →
      ¬ ReflTransGen E x s → ¬ ReflTransGen E t x → x = y)
    (small : smallEnd E {x | ReflTransGen E x s}) :
    ∀ a b, ReflTransGen E a b ∨ ReflTransGen E b a := by
  let _ : NeZero n := ⟨by have := s.isLt; omega⟩
  intro a b
  by_contra! inc
  let C := {x | ReflTransGen E x s}
  let T := {x | ReflTransGen E t x}
  have ca : a ∉ C := fun h => inc.1 (ReflTransGen.trans h (ends b).1)
  have cb : b ∉ C := fun h => inc.2 (ReflTransGen.trans h (ends a).1)
  have ta : a ∉ T := fun h => inc.2 ((ends b).2.trans h)
  have tb : b ∉ T := fun h => inc.1 ((ends a).2.trans h)
  have ab : a ≠ b := fun e => inc.1 (e ▸ ReflTransGen.refl)
  obtain ⟨d,hd⟩ := bestExists E simple
  let G := univ.filter fun p : (Fin n → Fin n) × Fin n => bestColor E Set.univ p.1
  obtain ⟨⟨q,i⟩,hq,mx⟩ := G.exists_max_image (fun p => (univ.filter fun v => p.1 v = p.2).card)
    ⟨(d,s),mem_filter.mpr ⟨mem_univ _,hd⟩⟩
  obtain ⟨c,hc,sz⟩ := move q (mem_filter.mp hq).2 i 0
  let Z := univ.filter fun v => c v = 0
  have maxZ : ∀ f, bestColor E Set.univ f → ∀ j, (univ.filter fun v => f v = j).card ≤ Z.card := by
    intro f hf j
    exact (mx (f,j) (mem_filter.mpr ⟨mem_univ _,hf⟩)).trans_eq sz.symm
  have predC : ∀ x y, E x y → y ∈ C → x ∈ C :=
    fun _ _ xy hy => (ReflTransGen.single xy).trans hy
  have opt : bestColor E C c :=
    ⟨fun x _ y _ => hc.1 x (Set.mem_univ _) y (Set.mem_univ _),
      fun f hf => (pushCut hc C predC f hf).1⟩
  have one : (Z.filter fun v => v ∈ C).card ≤ 1 := by
    apply card_le_one.mpr
    intro x hx y hy
    obtain ⟨hx,xc⟩ := mem_filter.mp hx
    obtain ⟨hy,yc⟩ := mem_filter.mp hy
    have ex := (mem_filter.mp hx).2
    have ey := (mem_filter.mp hy).2
    exact small c opt x xc y yc (fun z _ => by rw [ex]; exact Fin.zero_le _) (ex.trans ey.symm)
  have backMin : ∀ x y, E x y → c y = 0 → ReflTransGen E y x := by
    intro p v pv hv
    by_contra back
    let U := {z | ReflTransGen E z p}
    have pre : ∀ x y, E x y → y ∈ U → x ∈ U :=
      fun _ _ xy hy => (ReflTransGen.single xy).trans hy
    have l := (pushCut hc U pre c
      (fun x _ y _ => hc.1 x (Set.mem_univ _) y (Set.mem_univ _))).2 rfl
      p ReflTransGen.refl v back pv
    rw [hv] at l
    exact (Fin.not_lt_zero _ l)
  have minT : ∀ v, c v = 0 → v ∉ C → v ∈ T := by
    intro v hv nv
    by_contra nt
    rcases (ends v).1.cases_tail with e|⟨p,hp,pv⟩
    · exact nv (e ▸ ReflTransGen.refl)
    have e := middle v p (backMin p v pv hv) (.single pv) nv nt
    subst p
    exact simple v v pv pv
  let A := fun v => v = a ∨ v = b
  let M := fun v => c v = 0 ∧ v ∉ C
  let P := fun v => (ReflTransGen E v a ∨ ReflTransGen E v b) ∧ ¬ A v
  let Q := fun v => A v ∨ M v
  have pa : ∀ x y, E x y → A y → P x := by
    intro x y xy hy
    have r : ReflTransGen E x y := .single xy
    rcases hy with rfl|rfl
    · refine ⟨Or.inl r,?_⟩
      rintro (rfl|rfl)
      · exact simple _ _ xy xy
      · exact inc.2 r
    · refine ⟨Or.inr r,?_⟩
      rintro (rfl|rfl)
      · exact inc.1 r
      · exact simple _ _ xy xy
  have noT : ∀ x, P x → x ∉ T := by
    rintro x ⟨e|e,_⟩ tx
    · exact ta (ReflTransGen.trans tx e)
    · exact tb (ReflTransGen.trans tx e)
  have dis : ∀ x, P x → ¬ Q x := by
    rintro x hx (e|e)
    · exact hx.2 e
    · exact noT x hx (minT x e.1 e.2)
  have pull : ∀ x y, E x y → P y → P x := by
    intro x y xy hy
    have r : ReflTransGen E x y := .single xy
    rcases hy.1 with e|e
    · have xa := r.trans e
      refine ⟨Or.inl xa,?_⟩
      rintro (rfl|rfl)
      · exact hy.2 (Or.inl (middle _ _ e r (fun yc => ca (predC _ _ xy yc))
          (fun yt => ta (ReflTransGen.trans yt e))))
      · exact inc.2 xa
    · have xb := r.trans e
      refine ⟨Or.inr xb,?_⟩
      rintro (rfl|rfl)
      · exact inc.1 xb
      · exact hy.2 (Or.inr (middle _ _ e r (fun yc => cb (predC _ _ xy yc))
          (fun yt => tb (ReflTransGen.trans yt e))))
  have indep : ∀ x y, E x y → Q x → Q y → False := by
    intro x y xy qx qy
    rcases qy with ay|my
    · exact dis x (pa x y xy ay) qx
    rcases qx with ax|mx'
    · have xt : x ∈ T := by
        have yt := minT y my.1 my.2
        exact ReflTransGen.trans yt (backMin x y xy my.1)
      exact ax.elim (fun e => ta (e ▸ xt)) (fun e => tb (e ▸ xt))
    · exact hc.1 x (Set.mem_univ _) y (Set.mem_univ _) xy (mx'.1.trans my.1.symm)
  -- Tie the two incomparable vertices with the surviving minimum-color vertices.
  let key := fun x => if P x then toLex ((0 : ℕ),c x) else
    if Q x then toLex ((1 : ℕ),(0 : Fin n)) else toLex ((2 : ℕ),c x)
  obtain ⟨f,lt,eq⟩ := compressLabels key
  have good : ∀ x y, E x y → f x ≠ f y := by
    intro x y xy
    have ne := hc.1 x (Set.mem_univ _) y (Set.mem_univ _) xy
    rw [ne_eq,eq]
    by_cases px : P x <;> by_cases py : P y <;> by_cases qx : Q x <;> by_cases qy : Q y <;>
      simp [key,px,py,qx,qy,ne] <;> exact indep x y xy qx qy
  have keep : ∀ x y, E x y → c x < c y → f x < f y := by
    intro x y xy l
    rw [lt]
    by_cases py : P y
    · simp [key,py,pull x y xy py,Prod.Lex.toLex_lt_toLex,l]
    by_cases qy : Q y
    · have px : P x := by
        rcases qy with ay|my
        · exact pa x y xy ay
        · rw [my.1] at l
          exact (Fin.not_lt_zero _ l).elim
      simp [key,px,py,qy,Prod.Lex.toLex_lt_toLex]
    by_cases px : P x <;> by_cases qx : Q x <;>
      simp [key,px,py,qx,qy,Prod.Lex.toLex_lt_toLex,l]
  have hf : bestColor E Set.univ f := by
    refine ⟨fun x _ y _ => good x y,fun d' gd' => (hc.2 d' gd').trans ?_⟩
    simp only [Set.mem_univ,true_and]
    apply card_le_card
    intro z hz
    obtain ⟨hz,e,l⟩ := mem_filter.mp hz
    exact mem_filter.mpr ⟨hz,e,keep _ _ e l⟩
  have tied : ∀ x, Q x → f x = f a := by
    intro x qx
    have qa : Q a := Or.inl (Or.inl rfl)
    rw [eq]
    simp [key,qx,qa,show ¬ P x from fun h => dis x h qx,show ¬ P a from fun h => dis a h qa]
  let Y := Z.filter fun v => v ∉ C
  let H := univ.filter fun v => f v = f a
  have sub : insert a (insert b Y) ⊆ H := by
    intro x hx
    refine mem_filter.mpr ⟨mem_univ _,tied x ?_⟩
    rcases mem_insert.mp hx with e|e
    · exact Or.inl (Or.inl e)
    rcases mem_insert.mp e with e|e
    · exact Or.inl (Or.inr e)
    obtain ⟨hz,nc⟩ := mem_filter.mp e
    exact Or.inr ⟨(mem_filter.mp hz).2,nc⟩
  have gain := (card_le_card sub).trans (maxZ f hf (f a))
  have na : a ∉ Y := fun h => ta (minT a (mem_filter.mp (mem_filter.mp h).1).2 ca)
  have nb : b ∉ Y := fun h => tb (minT b (mem_filter.mp (mem_filter.mp h).1).2 cb)
  rw [card_insert_of_notMem (by simp [ab,na]),card_insert_of_notMem nb] at gain
  have total := card_filter_add_card_filter_not (s := Z) (fun v => v ∈ C)
  change (Z.filter fun v => v ∈ C).card + Y.card = Z.card at total
  omega

theorem ascentEnds (n : ℕ) (E : Fin n → Fin n → Prop)
    (simple : ∀ x y, E x y → ¬ E y x)
    (conn : ∀ x y, Relation.ReflTransGen (fun u v => E u v ∨ E v u) x y)
    (symm : symmetricTop E) (s t : Fin n)
    (ends : ∀ x, Relation.ReflTransGen E s x ∧ Relation.ReflTransGen E x t)
    (middle : ∀ x y, Relation.ReflTransGen E x y → Relation.ReflTransGen E y x →
      ¬ Relation.ReflTransGen E x s → ¬ Relation.ReflTransGen E t x → x = y)
    (small : smallEnd E {x | Relation.ReflTransGen E x s} ∨
      smallEnd (fun x y => E y x) {x | Relation.ReflTransGen E t x}) :
    ∀ x y, Relation.ReflTransGen E x y ∨ Relation.ReflTransGen E y x := by
  rcases small with sm|sm
  · exact startLarge E simple (fun _ hc => swapClass symm hc) s t ends middle sm
  · have move : ∀ c, bestColor (Function.swap E) Set.univ c → ∀ i j : Fin n,
        ∃ d, bestColor (Function.swap E) Set.univ d ∧ (univ.filter fun v => d v = j).card =
          (univ.filter fun v => c v = i).card := by
      intro c hc i j
      obtain ⟨d,hd,sz⟩ := swapClass symm (reverseBest hc) i.rev j.rev
      refine ⟨_,reverseBest hd,?_⟩
      have e : ∀ a b : Fin n, a.rev = b ↔ a = b.rev := by
        intro a b
        constructor <;> intro h <;> simpa using congrArg Fin.rev h
      simpa only [e,Fin.rev_rev] using sz
    have tend : ∀ x, ReflTransGen (Function.swap E) t x ∧ ReflTransGen (Function.swap E) x s :=
      fun x => ⟨reflTransGen_swap.mpr (ends x).2,reflTransGen_swap.mpr (ends x).1⟩
    have focus : smallEnd (Function.swap E) {x | ReflTransGen (Function.swap E) x t} := by
      simpa only [reflTransGen_swap] using sm
    intro a b
    have h := startLarge (Function.swap E) (fun x y xy yx => simple y x xy yx) move t s tend
      (fun x y xy yx xt sx => middle x y (reflTransGen_swap.mp yx) (reflTransGen_swap.mp xy)
        (fun e => sx (reflTransGen_swap.mpr e)) (fun e => xt (reflTransGen_swap.mpr e))) focus b a
    simpa only [reflTransGen_swap] using h

end

#print axioms ascentEnds


