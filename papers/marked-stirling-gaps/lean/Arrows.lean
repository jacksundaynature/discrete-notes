module
public import Gaps
public import Mathlib.Data.Finset.Sort

@[expose] public section
namespace AMR412
open Finset

/-- One-based last position, or zero if absent. -/
def pos (x : ℕ) : Word → ℕ
  | [] => 0
  | a::w => if x ∈ w then pos x w + 1 else if x = a then 1 else 0

lemma pbound {x : ℕ} {w : Word} (h : x ∈ w) :
    0 < pos x w ∧ pos x w ≤ w.length ∧ w[pos x w - 1]? = some x := by
  induction w with
  | nil => contradiction
  | cons a w ih =>
    by_cases e : x ∈ w
    · obtain ⟨p,q,r⟩ := ih e
      simp only [pos,e,ite_true,List.length_cons]
      rw [show pos x w+1-1 = pos x w-1+1 by omega, List.getElem?_cons_succ, r]
      exact ⟨by omega, by omega,rfl⟩
    · have := List.mem_cons.mp h |>.resolve_right e
      subst a; simp [pos,e]

lemma pinj {a b : ℕ} {w : Word} (ha : a ∈ w) (hb : b ∈ w) (e : pos a w = pos b w) : a = b := by
  have z := (pbound ha).2.2
  rw [e,(pbound hb).2.2] at z
  exact (Option.some.inj z).symm

lemma free_of_next {a b : ℕ} {w : Word} (ha : a ∈ w) (lt : a < b)
    (eq : w[pos a w]? = some b) : a ∈ free w := by
  induction w with
  | nil => contradiction
  | cons x w ih =>
    by_cases e : a ∈ w
    · simp only [pos,e,ite_true,List.getElem?_cons_succ] at eq
      have r := ih e eq
      cases w with
      | nil => contradiction
      | cons y w =>
        rw [free]
        split
        · exact mem_insert_of_mem r
        · exact r
    · have := (List.mem_cons.mp ha).resolve_right e
      subst x
      cases w with
      | nil => simp [pos] at eq
      | cons y w =>
        simp [pos,e] at eq
        subst y
        simp [free,e,lt]

lemma next_put {x t : ℕ} {w : Word} (hx : x ∈ w) (ne : x ≠ t)
    (i : ℕ) (hi : i ≤ w.length) :
    (put t [t] w i)[pos x (put t [t] w i)]? =
      if pos x w = i then some t else w[pos x w]? := by
  induction w generalizing i with
  | nil => contradiction
  | cons a w ih =>
    cases i with
    | zero =>
      have h := (pbound hx).1.ne'
      rw [show put t [t] (a::w) 0 = t::t::a::w by simp [put], ite_eq_right h]
      simp only [pos, List.mem_cons, ne, false_or] at *
      simp [hx]
    | succ i =>
      have mem : x ∈ put t [t] w i ↔ x ∈ w := by
        rw [(put_perm _ _ _ _).mem_iff]; simp [ne]
      rw [put]
      by_cases e : x ∈ w
      · simp only [pos,mem,e,ite_true,List.getElem?_cons_succ,Nat.succ.injEq]
        exact ih e i (by simpa using hi)
      · have := (List.mem_cons.mp hx).resolve_right e
        subst a
        simp only [pos,mem,e,ite_false,ite_true,List.getElem?_cons_succ]
        cases i with
        | zero => simp [put]
        | succ i => cases w <;> simp [put] at *

/-- Rank word after deleting the first occurrence of each block name. -/
def scan (s : Finset ℕ × Word) (x : ℕ) : Finset ℕ × Word :=
  (insert x s.1, if x ∈ s.1 then s.2 ++ [x] else s.2)
def strip (u : Word) := (u.foldl scan (∅,[])).2

lemma scan_set (u : Word) : (u.foldl scan (∅,[])).1 = u.toFinset := by
  induction u using List.reverseRecOn with
  | nil => rfl
  | append_singleton u x ih => simp [scan,List.foldl_append,ih]

lemma strip_end (u : Word) (x : ℕ) :
    strip (u ++ [x]) = if x ∈ u then strip u ++ [x] else strip u := by
  simp [strip, List.foldl_append, scan, scan_set]

lemma strip_put {t : ℕ} (u : Word) (h : t ∉ u) (i : ℕ) (hi : i ≤ u.length) :
    strip (put t [] u i) = strip u := by
  let l := u.take i
  let r := u.drop i
  have e : u = l ++ r := (List.take_append_drop _ _).symm
  have il : i = l.length := by simp [l, Nat.min_eq_left hi]
  rw [e,il,put_split]
  have nh : t ∉ l ++ r := e ▸ h
  clear e il hi; clear_value r
  change strip (l ++ t::r) = strip (l ++ r)
  induction r using List.reverseRecOn with
  | nil => simp only [List.append_nil, strip_end]; simp at nh; simp [nh]
  | append_singleton r a ih =>
    rw [← List.cons_append, ← List.append_assoc, ← List.append_assoc l r, strip_end, strip_end]
    simp at nh
    rw [ih (by simp; tauto)]
    have ne : a ≠ t := by tauto
    simp [ne]


lemma pos_snoc (a b : ℕ) (w : Word) :
    pos b (w ++ [a]) = if b = a then w.length+1 else pos b w := by
  induction w with
  | nil => simp [pos]
  | cons x w ih =>
    by_cases h : b = a
    · subst b; simp [pos,ih]
    · simp [h,pos,ih]

/-- Consecutive equal labels in the rank word, recording their one-based ranks. -/
inductive Links : Word → Finset (ℕ × ℕ) → Prop
  | empty : Links [] ∅
  | first {w A a} : Links w A → a ∉ w → Links (w ++ [a]) A
  | again {w A a} : Links w A → a ∈ w →
      Links (w ++ [a]) (insert (pos a w,w.length+1) A)

def gaps (w : Word) (M : Finset ℕ) := range (w.length+1) \ M.image (fun x => pos x w)

noncomputable def pick (w : Word) (M : Finset ℕ) (j : ℕ) :=
  if h : j < (gaps w M).card then
    ((gaps w M).orderIsoOfFin rfl (Fin.rev ⟨j,h⟩)).val else 0

lemma pick_mem {w : Word} {M : Finset ℕ} {j : ℕ} (h : j < (gaps w M).card) :
    pick w M j ∈ gaps w M := by
  unfold pick
  rw [dite_eq_left h]
  exact Subtype.property _

lemma pick_inj {w : Word} {M : Finset ℕ} {i j : ℕ} (hi : i < (gaps w M).card)
    (hj : j < (gaps w M).card) (e : pick w M i = pick w M j) : i = j := by
  unfold pick at e
  rw [dite_eq_left hi, dite_eq_left hj] at e
  have eq := ((gaps w M).orderIsoOfFin rfl).injective (Subtype.ext e)
  exact congrArg Fin.val (Fin.rev_injective eq)

/-- Word written before reversal. The gap rank for a new pair runs from right to left. -/
inductive Build : ℕ → ℕ → Word → Finset ℕ → Word → Prop
  | empty : Build 0 0 [] ∅ []
  | pair {m k w M u j} : Build m k w M u → j ≤ u.length →
      Build (m+1) (k+1) (put (m+1) [m+1] w (pick w M j)) M (put (m+1) [] u j ++ [m+1])
  | extend {m k w M u a} : Build m k w M u → a ∈ u →
      Build (m+1) k (put (m+1) [m+1] w (pos (pos a (strip u)) w))
        (insert (pos a (strip u)) M) (u ++ [a])

structure Info (m k : ℕ) (w : Word) (M : Finset ℕ) (u : Word) : Prop where
  word : w ∈ words m
  part : u ∈ parts m k
  count : M.card + k = m
  len : (strip u).length = m
  labels : ∀ a, a ∈ strip u ↔ a ∈ u
  tailFree : ∀ a ∈ u, pos a (strip u) ∉ M
  arrows : ∃ A, Links (strip u) A ∧ A.image Prod.fst = M ∧
    ∀ e ∈ A, e.1 ∈ w ∧ e.1 < e.2 ∧ w[pos e.1 w]? = some e.2

variable {m k : ℕ} {w u : Word} {M : Finset ℕ}

lemma Info.marked (h : Info m k w M u) : M ⊆ free w := by
  obtain ⟨A,_,rfl,ok⟩ := h.arrows
  intro x hx
  obtain ⟨e,he,rfl⟩ := mem_image.mp hx
  exact free_of_next (ok e he).1 (ok e he).2.1 (ok e he).2.2

lemma Info.mem (h : Info m k w M u) {x} (hx : x ∈ M) : x ∈ w :=
  List.mem_toFinset.mp (free_mem w (h.marked hx))

lemma Info.size (h : Info m k w M u) : (gaps w M).card = u.length+1 := by
  have sub : M.image (fun x => pos x w) ⊆ range (w.length+1) := by
    intro a ha
    obtain ⟨x,hx,rfl⟩ := mem_image.mp ha
    exact mem_range.mpr (Nat.lt_succ_of_le (pbound (h.mem hx)).2.1)
  unfold gaps
  rw [card_sdiff_of_subset sub, card_image_of_injOn
    (fun _ hx _ hy e => pinj (h.mem hx) (h.mem hy) e), card_range,
    (word_props h.word).2.1, (shape h.part).2.1]
  have := h.count
  omega

lemma all_labels (hw : w ∈ words m) {x} (hx : 0 < x) (xm : x ≤ m) : x ∈ w := by
  induction m generalizing w with
  | zero => omega
  | succ m ih =>
    obtain ⟨v,hv,h⟩ := mem_biUnion.mp hw
    obtain ⟨i,_,rfl⟩ := mem_image.mp h
    rw [(put_perm _ _ _ _).mem_iff]
    by_cases e : x = m+1
    · simp [e]
    · simp [ih hv (by omega : x ≤ m)]

lemma Info.ready (h : Info m k w M u) {a} (ha : a ∈ u) :
    pos a (strip u) ∈ w ∧ pos (pos a (strip u)) w ∈ gaps w M := by
  obtain ⟨p,q,_⟩ := pbound ((h.labels a).mpr ha)
  rw [h.len] at q
  have hw := all_labels h.word p q
  refine ⟨hw,mem_sdiff.mpr ⟨mem_range.mpr (Nat.lt_succ_of_le (pbound hw).2.1),?_⟩⟩
  intro bad
  obtain ⟨b,hb,eb⟩ := mem_image.mp bad
  exact h.tailFree a ha ((pinj (h.mem hb) hw eb) ▸ hb)

lemma Info.new_word (h : Info m k w M u) {i} (hi : i ∈ gaps w M) :
    put (m+1) [m+1] w i ∈ words (m+1) :=
  mem_biUnion.mpr ⟨_,h.word,mem_image.mpr ⟨i,(mem_sdiff.mp hi).1,rfl⟩⟩

def Carries (w : Word) (e : ℕ × ℕ) := e.1 ∈ w ∧ e.1 < e.2 ∧ w[pos e.1 w]? = some e.2

lemma stays (hw : w ∈ words m) {i} (hi : i ∈ gaps w M)
    {e : ℕ × ℕ} (hx : e.1 ∈ M) (c : Carries w e) :
    Carries (put (m+1) [m+1] w i) e := by
  have ne : pos e.1 w ≠ i := fun eq => (mem_sdiff.mp hi).2 (mem_image.mpr ⟨_,hx,eq⟩)
  refine ⟨by rw [(put_perm _ _ _ _).mem_iff]; simp [c.1],c.2.1,?_⟩
  rw [next_put c.1 (Nat.ne_of_lt ((word_props hw).1 _ c.1)) i
    (Nat.le_of_lt_succ (mem_range.mp (mem_sdiff.mp hi).1)),ite_eq_right ne]
  exact c.2.2

lemma Build.info (b : Build m k w M u) : Info m k w M u := by
  induction b with
  | empty =>
    exact ⟨by simp [words], by simp [parts],rfl,rfl,fun _ => Iff.rfl,
      by simp,⟨∅,.empty,rfl,by simp⟩⟩
  | @pair m k w M u j _ hj ih =>
    have hi := pick_mem (w := w) (M := M) (j := j) (by rw [ih.size]; omega)
    have nt : m+1 ∉ u := fun e => lt_irrefl _ ((shape ih.part).1 _ e)
    have pp := put_perm (m+1) [] u j
    have eq : strip (put (m+1) [] u j ++ [m+1]) = strip u ++ [m+1] := by
      rw [strip_end, strip_put u nt j hj, ite_eq_left (by rw [pp.mem_iff]; simp)]
    refine ⟨ih.new_word hi,mem_union_right _ (mem_image.mpr ⟨_,mem_biUnion.mpr
        ⟨_,ih.part,mem_image.mpr ⟨j,mem_range.mpr (by omega),rfl⟩⟩,rfl⟩),
        by rw [← Nat.add_assoc,ih.count], by simp [eq,ih.len],?_,?_,?_⟩
    · intro x; simp [eq,ih.labels,pp.mem_iff]; tauto
    · intro x hx
      rw [eq, pos_snoc, ih.len]
      split
      · intro hm; exact lt_irrefl _ ((word_props ih.word).1 _ (ih.mem hm))
      · exact ih.tailFree _ (by simp [pp.mem_iff] at hx; tauto)
    · obtain ⟨A,la,im,c⟩ := ih.arrows
      exact ⟨A,by rw [eq]; exact .first la (by rwa [ih.labels]),im,
        fun e he => stays ih.word hi (im ▸ mem_image_of_mem _ he) (c e he)⟩
  | @extend m k w M u a _ ha ih =>
    obtain ⟨hw,hi⟩ := ih.ready ha
    have ht := (ih.labels a).mpr ha
    have eq : strip (u ++ [a]) = strip u ++ [a] := by simp [strip_end,ha]
    have pt : pos a (strip u) ≤ m := ih.len ▸ (pbound ht).2.1
    have tk : k ≠ 0 := by
      have := card_pos.mpr (show u.toFinset.Nonempty from ⟨a,List.mem_toFinset.mpr ha⟩)
      rw [(shape ih.part).2.2.1] at this; omega
    refine ⟨ih.new_word hi,?_,?_,by simp [eq,ih.len],?_,?_,?_⟩
    · cases k with
      | zero => contradiction
      | succ k =>
        exact mem_union_left _ (mem_biUnion.mpr ⟨_,ih.part,mem_image.mpr
          ⟨a,List.mem_toFinset.mpr ha,rfl⟩⟩)
    · rw [card_insert_of_notMem (ih.tailFree a ha)]
      have := ih.count; omega
    · intro x; simp [eq,ih.labels]
    · intro x hx
      rw [eq,pos_snoc,ih.len]
      split
      · intro bad
        rcases mem_insert.mp bad with e|e
        · omega
        · exact lt_irrefl _ ((word_props ih.word).1 _ (ih.mem e))
      · rename_i ne
        have hx' : x ∈ u := by simpa [ne] using hx
        intro bad
        rcases mem_insert.mp bad with e|e
        · exact ne (pinj ((ih.labels x).mpr hx') ht e)
        · exact ih.tailFree _ hx' e
    · obtain ⟨A,la,im,c⟩ := ih.arrows
      rw [eq]
      refine ⟨_,Links.again la ht,by rw [image_insert,im],?_⟩
      intro e he
      rcases mem_insert.mp he with rfl|he
      · simp only [ih.len]
        refine ⟨by rw [(put_perm _ _ _ _).mem_iff]; simp [hw], by omega, ?_⟩
        rw [next_put hw (by omega) _ (pbound hw).2.1,ite_eq_left rfl]
      · exact stays ih.word hi (im ▸ mem_image_of_mem _ he) (c e he)


lemma build_exists (hu : u ∈ parts m k) : ∃ w M, Build m k w M u := by
  induction m generalizing k u with
  | zero =>
    cases k with
    | zero => simp [parts] at hu; subst u; exact ⟨_,_,.empty⟩
    | succ => simp [parts] at hu
  | succ m ih =>
    cases k with
    | zero => simp [parts] at hu
    | succ k =>
      rw [parts,mem_union] at hu
      rcases hu with he|hp
      · obtain ⟨v,hv,hh⟩ := mem_biUnion.mp he
        obtain ⟨a,ha,rfl⟩ := mem_image.mp hh
        obtain ⟨_,_,b⟩ := ih hv
        exact ⟨_,_,b.extend (List.mem_toFinset.mp ha)⟩
      · obtain ⟨p,hp',rfl⟩ := mem_image.mp hp
        obtain ⟨v,hv,h⟩ := mem_biUnion.mp hp'
        obtain ⟨j,hj,rfl⟩ := mem_image.mp h
        obtain ⟨_,_,b⟩ := ih hv
        exact ⟨_,_,b.pair (Nat.le_of_lt_succ (mem_range.mp hj))⟩

lemma gap_le {i : ℕ} (hi : i ∈ gaps w M) : i ≤ w.length :=
  Nat.le_of_lt_succ (mem_range.mp (mem_sdiff.mp hi).1)

lemma choose_ok (h : Build m k w M u) {i : ℕ} (hi : i ≤ u.length) :
    i < (gaps w M).card := by rw [h.info.size]; omega

lemma different {x i : ℕ} (hi : i ∈ gaps w M) (hx : x ∈ M) : i ≠ pos x w :=
  fun e => (mem_sdiff.mp hi).2 (mem_image.mpr ⟨x,hx,e.symm⟩)

/-- Deleting the last inserted pair recovers the old word and the gap.
The final mark set determines which of the two moves was used. -/
lemma backward {v y : Word} {L : Finset ℕ} {l : ℕ}
    (b : Build m k w M u) (c : Build m l y L v) (ew : w = y) (em : M = L) : u = v := by
  induction b generalizing v y L l with
  | empty => cases c; rfl
  | @pair m k w M u j b hj ih =>
    have hj' := choose_ok b hj
    have gj := pick_mem hj'
    cases c with
    | @pair _ l y L v i c hi =>
      have hi' := choose_ok c hi
      obtain ⟨rfl,ep⟩ := recover (word_props b.info.word).1 (word_props c.info.word).1
        (gap_le gj) (gap_le (pick_mem hi')) ew
      subst L
      rw [pick_inj hj' hi' ep,ih c rfl rfl]
    | @extend _ l y L v a c ha =>
      obtain ⟨rfl,ep⟩ := recover (word_props b.info.word).1 (word_props c.info.word).1
        (gap_le gj) (gap_le (c.info.ready ha).2) ew
      exact (different gj (em.symm ▸ mem_insert_self _ _) ep).elim
  | @extend m k w M u a b ha ih =>
    have ra := b.info.ready ha
    cases c with
    | @pair _ l y L v i c hi =>
      have gi := pick_mem (choose_ok c hi)
      obtain ⟨rfl,ep⟩ := recover (word_props b.info.word).1 (word_props c.info.word).1
        (gap_le ra.2) (gap_le gi) ew
      exact (different gi (em ▸ mem_insert_self _ _) ep.symm).elim
    | @extend _ l y L v x c hx =>
      have rx := c.info.ready hx
      obtain ⟨rfl,ep⟩ := recover (word_props b.info.word).1 (word_props c.info.word).1
        (gap_le ra.2) (gap_le rx.2) ew
      have ps := pinj ra.1 rx.1 ep
      have mm := congrArg (fun s : Finset ℕ => s.erase (pos a (strip u))) em
      simp only [erase_insert (b.info.tailFree a ha)] at mm
      rw [ps, erase_insert (c.info.tailFree x hx)] at mm
      have uv := ih c rfl mm
      subst v
      rw [pinj ((b.info.labels _).mpr ha) ((b.info.labels _).mpr hx) ps]

theorem refined (m s : ℕ) (hs : s ≤ m) :
    ∃ e : ↥(parts m (m-s)) ≃ ↥(marked m s), ∀ u,
      Build m (m-s) (e u).val.fst (e u).val.snd u.val ∧
      ∃ A, Links (strip u.val) A ∧ A.image Prod.fst = (e u).val.snd ∧
        ∀ a ∈ A, Carries (e u).val.fst a := by
  have h (u : ↥(parts m (m-s))) :
      ∃ p : ↥(marked m s), Build m (m-s) p.val.fst p.val.snd u.val := by
    obtain ⟨w,M,b⟩ := build_exists u.property
    have := b.info.count
    exact ⟨⟨⟨w,M⟩,mem_sigma.mpr ⟨b.info.word,mem_powersetCard.mpr
      ⟨b.info.marked, by dsimp; omega⟩⟩⟩,b⟩
  choose f hf using h
  have bij : Function.Bijective f := by
    rw [Fintype.bijective_iff_injective_and_card]
    refine ⟨?_,by simp only [Fintype.card_coe,internal_count m s hs]⟩
    intro u v he
    exact Subtype.ext (backward (hf u) (hf v) (by rw [he]) (by rw [he]))
  exact ⟨Equiv.ofBijective f bij,fun u => ⟨hf u,(hf u).info.arrows⟩⟩

end AMR412
