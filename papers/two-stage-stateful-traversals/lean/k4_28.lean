-- Uniform safety of two-stage stateful traversals is NL-complete — Theorem 2.
import Mathlib

abbrev StageB (m : ℕ) := Fin m → Bool → Fin m × Bool

def traverseB {m : ℕ} (f : StageB m) (s : Fin m) : List Bool → Fin m × List Bool
  | [] => (s,[])
  | x :: xs =>
    let a := f s x
    let b := traverseB f a.1 xs
    (b.1,a.2 :: b.2)

def unsafeB {m : ℕ} (f g : StageB m) (w : List Bool) : Prop :=
  ∃ s, let r := traverseB f s w
       traverseB g r.1 r.2 ≠ traverseB (fun u x => let a := f u x; g a.1 a.2) s w

private theorem idleB {m : ℕ} (f : StageB m) (d : Fin m)
    (h : ∀ x, f d x = (d,false)) (w : List Bool) :
    traverseB f d w = (d,List.replicate w.length false) := by
  induction w with
  | nil => rfl
  | cons x w ih => simp [traverseB, h, ih, List.replicate_succ]

private theorem runB {m : ℕ} (f : StageB m) (d : Fin m)
    (h : ∀ x, f d x = (d,false)) (s : Fin m) (x : Bool) (w : List Bool)
    (hs : f s x = (d,false)) :
    traverseB f s (x :: w) = (d,List.replicate (w.length+1) false) := by
  simp [traverseB, hs, idleB f d h, List.replicate_succ]

private theorem lengthB {m : ℕ} (f : StageB m) (s : Fin m) (w : List Bool) :
    (traverseB f s w).2.length = w.length := by
  induction w generalizing s with
  | nil => rfl
  | cons x w ih => simp [traverseB, ih]

private theorem cycleB {m a : ℕ} (f : StageB m) (P : ℕ → Fin m) (d t : Fin m)
    (h0 : ∀ i, f (P i) false = (P (i+1),false))
    (h1 : ∀ i, f (P i) true = if a ∣ i+1 then (t,true) else (d,false))
    (hd : ∀ x, f d x = (d,false)) (ht : ∀ x, f t x = (d,false))
    (i : ℕ) (w : List Bool) :
    (traverseB f (P i) w).1 = d ∨
    (traverseB f (P i) w).1 = P (i+w.length) ∨
    (a ∣ i+w.length ∧ traverseB f (P i) w =
      (t,List.replicate (w.length-1) false ++ [true])) := by
  induction w generalizing i with
  | nil => exact Or.inr (Or.inl rfl)
  | cons x w ih =>
    cases x with
    | false =>
      cases w with
      | nil => simp [traverseB,h0]
      | cons y ys =>
        specialize ih (i+1)
        simp only [traverseB, h0, List.length_cons, Nat.add_right_comm i 1, Nat.add_assoc] at *
        rcases ih with h | h | ⟨ha,h⟩
        · exact .inl h
        · exact .inr (.inl h)
        · right; right
          refine ⟨by convert ha using 1, ?_⟩
          simp only [Prod.mk.injEq] at h
          simp [h.1,h.2,List.replicate_succ]
    | true =>
      cases w with
      | nil => by_cases ha : a ∣ i+1 <;> simp [traverseB,h1,ha]
      | cons y ys =>
        left
        by_cases ha : a ∣ i+1 <;> simp [traverseB,h1,ha,hd,ht,idleB f d hd]

private theorem lastB {m : ℕ} (f : StageB m) (P : ℕ → Fin m)
    (h0 : ∀ i, f (P i) false = (P (i+1),false)) (i k : ℕ) :
    traverseB f (P i) (List.replicate k false ++ [true]) =
      ((f (P (i+k)) true).1, List.replicate k false ++ [(f (P (i+k)) true).2]) := by
  induction k generalizing i with
  | zero => rfl
  | succ k ih =>
    rw [List.replicate_succ,List.cons_append, traverseB]
    simp only [h0, ih, Nat.add_right_comm i 1 k, Nat.add_assoc, List.cons_append]


theorem binaryPipelineDelay (p q : ℕ) (hp : 1 ≤ p) (hq : 1 ≤ q) :
    ∃ f g : StageB (p+q+3), IsLeast {l | ∃ w : List Bool, unsafeB f g w ∧ w.length = l}
      (1 + Nat.lcm p q) := by
  let d : Fin (p+q+3) := ⟨0,by omega⟩
  let start : Fin (p+q+3) := ⟨1,by omega⟩
  let t : Fin (p+q+3) := ⟨2,by omega⟩
  let P : ℕ → Fin (p+q+3) := fun i => ⟨3+i%p, by have := Nat.mod_lt i hp; omega⟩
  let Q : ℕ → Fin (p+q+3) := fun i => ⟨3+p+i%q, by have := Nat.mod_lt i hq; omega⟩
  let f : StageB (p+q+3) := fun s x =>
    if s.val = 1 then (P 0,true)
    else if 3 ≤ s.val ∧ s.val < 3+p then
      if x then (if p ∣ s.val-3+1 then (t,true) else (d,false))
      else (P (s.val-3+1),false)
    else (d,false)
  let g : StageB (p+q+3) := fun s x =>
    if s.val = 2 ∧ x then (Q 0,false)
    else if 3+p ≤ s.val then
      if x then (d,decide (q ∣ s.val-(3+p)+1))
      else (Q (s.val-(3+p)+1),false)
    else (d,false)
  have pnext (i : ℕ) : P (i%p+1) = P (i+1) := by
    simp [P,Nat.mod_add_mod]
  have qnext (i : ℕ) : Q (i%q+1) = Q (i+1) := by
    simp [Q,Nat.mod_add_mod]
  have pval (i : ℕ) : (P i).val ≠ 1 ∧ 3 ≤ (P i).val ∧ (P i).val < 3+p := by
    have := Nat.mod_lt i hp
    dsimp [P]; omega
  have qval (i : ℕ) : (Q i).val ≠ 2 ∧ 3+p ≤ (Q i).val := by
    dsimp [Q]; omega
  have pf (i : ℕ) : f (P i) false = (P (i+1),false) := by
    simp only [f, if_neg (pval i).1, if_pos (pval i).2, Bool.false_eq_true, ↓reduceIte]
    change (P (3+i%p-3+1),false) = _
    rw [Nat.add_sub_cancel_left, pnext]
  have pt (i : ℕ) : f (P i) true = if p ∣ i+1 then (t,true) else (d,false) := by
    simp only [f, if_neg (pval i).1, if_pos (pval i).2, ↓reduceIte]
    change (if p ∣ 3+i%p-3+1 then (t,true) else (d,false)) = _
    simp [Nat.dvd_iff_mod_eq_zero, Nat.mod_add_mod]
  have qf (i : ℕ) : g (Q i) false = (Q (i+1),false) := by
    simp only [g, (qval i).1, false_and, if_pos (qval i).2, Bool.false_eq_true]
    change (Q (3+p+i%q-(3+p)+1),false) = _
    rw [Nat.add_sub_cancel_left, qnext]
  have qt (i : ℕ) : g (Q i) true = (d,decide (q ∣ i+1)) := by
    simp only [g, (qval i).1, false_and, if_pos (qval i).2, ↓reduceIte]
    change (d,decide (q ∣ 3+p+i%q-(3+p)+1)) = _
    simp [Nat.dvd_iff_mod_eq_zero, Nat.mod_add_mod]
  have fd (x : Bool) : f d x = (d,false) := by simp [f,d]
  have ft (x : Bool) : f t x = (d,false) := by simp [f,t]
  have fq (x : Bool) : f (Q 0) x = (d,false) := by
    have hv : (Q 0).val ≠ 1 := by dsimp [Q]; omega
    simp [f,hv,not_lt.mpr (qval 0).2]
  have gd (x : Bool) : g d x = (d,false) := by simp [g,d]
  have gp (i : ℕ) (x : Bool) : g (P i) x = (d,false) := by
    have hv : (P i).val ≠ 2 := by have := pval i; omega
    simp [g,hv,not_le.mpr (pval i).2.2]
  have gt : g t true = (Q 0,false) := by simp [g,t]
  have gz (s : Fin (p+q+3)) (hs : s.val < 3+p) : g s false = (d,false) := by
    simp [g,not_le.mpr hs]
  have fi (x : Bool) : f start x = (P 0,true) := by simp [f,start]
  let F : StageB (p+q+3) := fun u x => let a := f u x; g a.1 a.2
  have Fd (x) : F d x = (d,false) := by simp [F,fd,gd]
  have Fq (x) : F (Q 0) x = (d,false) := by simp [F,fq,gd]
  have fused (s : Fin (p+q+3)) (x y : Bool) (w : List Bool) :
      traverseB F s (x::y::w) = (d,List.replicate (w.length+2) false) := by
    have hF : F s x = (d,false) ∨ F s x = (Q 0,false) := by
      dsimp only [F,f]
      split
      · exact .inl (gp 0 true)
      split
      · split
        · split
          · exact .inr gt
          · exact .inl (gd false)
        · exact .inl (gp _ false)
      · exact .inl (gd false)
    rcases hF with h | h <;>
      simp only [traverseB, h, Fd, Fq, idleB F d Fd, List.replicate_succ]
  have good (s : Fin (p+q+3)) (x : Bool) (v : List Bool)
      (hv : 0 < v.length) (hl : v.length < Nat.lcm p q) :
      traverseB g (traverseB f s (x::v)).1 (traverseB f s (x::v)).2 =
        (d,List.replicate (v.length+1) false) := by
    have easy (u : Fin (p+q+3)) (b : Bool) (hu : f s x = (u,b))
        (hg : g (traverseB f u v).1 b = (d,false)) :
        traverseB g (traverseB f s (x::v)).1 (traverseB f s (x::v)).2 =
          (d,List.replicate (v.length+1) false) := by
      simp only [traverseB, hu, hg, idleB g d gd, lengthB, List.replicate_succ]
    by_cases hi : s.val = 1
    · have hs : s = start := Fin.ext hi
      subst s
      rcases cycleB f P d t pf pt fd ft 0 v with h | h | ⟨hdiv,h⟩
      · apply easy _ _ (fi x)
        rw [h,gd]
      · apply easy _ _ (fi x)
        rw [h,gp]
      · rw [Nat.zero_add] at hdiv
        have hqv : ¬ q ∣ v.length := fun hh =>
          (Nat.not_le_of_lt hl) (Nat.le_of_dvd hv (Nat.lcm_dvd hdiv hh))
        have hlen : 0 + (v.length-1) + 1 = v.length := by omega
        rw [traverseB]
        simp only [fi,h,traverseB,gt]
        rw [lastB g Q qf 0 (v.length-1),qt,hlen]
        rw [decide_eq_false hqv]
        have hk : v.length = v.length-1+1 := by omega
        conv_rhs => rw [hk]
        simp only [List.replicate_succ' (n := v.length-1), List.replicate_succ]
    · have rest : f s x = (d,false) ∨ f s x = (t,true) ∨ ∃ i, f s x = (P i,false) := by
        simp only [f, if_neg hi]
        split
        · split
          · split
            · exact .inr (.inl rfl)
            · exact .inl rfl
          · exact .inr (.inr ⟨_,rfl⟩)
        · exact .inl rfl
      rcases rest with h | h | ⟨i,h⟩
      · apply easy _ _ h
        rw [idleB f d fd,gd]
      · apply easy _ _ h
        cases v with
        | nil => simp at hv
        | cons y w => rw [runB f d fd t y w (ft y),gd]
      · apply easy _ _ h
        rcases cycleB f P d t pf pt fd ft i v with h | h | ⟨_,h⟩
        · rw [h,gd]
        · rw [h,gp]
        · rw [h]
          exact gz t (by dsimp [t]; omega)
  refine ⟨f,g,?_,?_⟩
  · let k := Nat.lcm p q - 1
    have hlen : k+1 = Nat.lcm p q := Nat.sub_add_cancel (Nat.lcm_pos hp hq)
    have h1 : p ∣ k+1 := hlen.symm ▸ Nat.dvd_lcm_left p q
    have h2 : q ∣ k+1 := hlen.symm ▸ Nat.dvd_lcm_right p q
    let w := List.replicate k false ++ [true]
    refine ⟨false :: w, ⟨start,?_⟩, by simp [w,hlen,Nat.add_comm]⟩
    have hu : traverseB F start (false::w) = (d,List.replicate (k+2) false) := by
      have hw : w.length = k+1 := by simp [w]
      generalize w = z at hw ⊢
      cases z with
      | nil => simp at hw
      | cons y ys =>
        simp only [List.length_cons] at hw
        rw [fused, Nat.succ.inj hw]
    change traverseB g (traverseB f start (false::w)).1 (traverseB f start (false::w)).2 ≠
      traverseB F start (false::w)
    rw [hu]
    simp only [w,traverseB,fi,lastB f P pf,Nat.zero_add,pt,h1,if_true,gt,lastB g Q qf,qt,h2,
      decide_true]
    intro he
    have he' : true ∈ List.replicate (k+2) false := by
      rw [← (Prod.mk.inj he).2]
      simp
    simp at he'
  · rintro l ⟨w,⟨s,bad⟩,rfl⟩
    by_contra! hl
    apply bad
    cases w with
    | nil => rfl
    | cons x v =>
      cases v with
      | nil => rfl
      | cons y ys =>
        exact (good s x (y::ys) (by simp) (by simp at hl ⊢; omega)).trans
          (fused s x y ys).symm

#print axioms binaryPipelineDelay
