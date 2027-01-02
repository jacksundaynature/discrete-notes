module
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
public import Mathlib.Data.List.InsertIdx
public import Mathlib.Data.Finset.Powerset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Data.Nat.Choose.Basic

@[expose] public section
namespace AMR412
open Finset
abbrev Word := List ℕ
def Fresh (t : ℕ) (w : Word) := ∀ a ∈ w, a < t

/-- Insert t followed by l at gap i. Only gaps 0 through length are used. -/
def put (t : ℕ) (l : Word) : Word → ℕ → Word
  | w, 0 => t :: (l ++ w)
  | [], _+1 => t :: l
  | a::w, i+1 => a :: put t l w i

lemma recover {t : ℕ} {l u v : Word} {i j : ℕ} (hu : Fresh t u) (hv : Fresh t v)
    (hi : i ≤ u.length) (hj : j ≤ v.length)
    (eq : put t l u i = put t l v j) : u = v ∧ i = j := by
  induction i generalizing u v j with
  | zero =>
    cases j with
    | zero => simpa [put] using eq
    | succ j =>
      cases v with
      | nil => simp at hj
      | cons b v =>
        have := hv b (by simp)
        simp [put] at eq
        omega
  | succ i ih =>
    cases u with
    | nil => simp at hi
    | cons a u =>
      cases j with
      | zero =>
        have := hu a (by simp)
        simp [put] at eq
        omega
      | succ j =>
        cases v with
        | nil => simp at hj
        | cons b v =>
          simp only [put, List.cons.injEq] at eq
          obtain ⟨rfl,rfl⟩ := ih (u := u) (v := v) (j := j)
            (fun x h => hu _ (by simp [h])) (fun x h => hv _ (by simp [h]))
            (by simpa using hi) (by simpa using hj) eq.2
          simp [eq.1]

lemma put_perm (t : ℕ) (l w : Word) (i : ℕ) :
    (put t l w i).Perm (t :: (l ++ w)) := by
  induction w generalizing i with
  | nil => cases i <;> simp [put]
  | cons a w ih =>
    cases i with
    | zero => simp [put]
    | succ i =>
      rw [put]
      exact ((ih i).cons a).trans ((List.Perm.swap _ _ _).trans
        ((List.perm_middle (a := a) (l₁ := l) (l₂ := w)).symm.cons t))

def grow (t : ℕ) (l : Word) (W : Finset Word) :=
  W.biUnion fun w => (range (w.length+1)).image (put t l w)

lemma grow_sum (t : ℕ) (l : Word) (W : Finset Word) (fr : ∀ w ∈ W, Fresh t w)
    (f : Word → ℕ) :
    ∑ v ∈ grow t l W, f v = ∑ w ∈ W, ∑ i ∈ range (w.length+1), f (put t l w i) := by
  unfold grow
  rw [sum_biUnion]
  · refine sum_congr rfl fun w hw => sum_image ?_
    intro i hi j hj eq
    exact (recover (fr w hw) (fr w hw) (Nat.le_of_lt_succ (mem_range.mp hi))
      (Nat.le_of_lt_succ (mem_range.mp hj)) eq).2
  · intro u hu v hv ne
    apply disjoint_left.mpr
    intro a ha hb
    obtain ⟨i,hi,rfl⟩ := mem_image.mp ha
    obtain ⟨j,hj,e⟩ := mem_image.mp hb
    exact ne (recover (fr u hu) (fr v hv) (Nat.le_of_lt_succ (mem_range.mp hi))
      (Nat.le_of_lt_succ (mem_range.mp hj)) e.symm).1

def words : ℕ → Finset Word
  | 0 => {[]}
  | m+1 => grow (m+1) [m+1] (words m)

def fall (a b : ℕ) : ℕ := if a > b then 1 else 0
def desc : ℕ → Word → ℕ
  | _, [] => 0
  | a, b::w => fall a b + desc b w

lemma bound_desc (a : ℕ) (w : Word) : desc a w ≤ w.length := by
  induction w generalizing a with
  | nil => simp [desc]
  | cons b w ih =>
    have := ih b
    simp only [desc, fall, List.length_cons]
    split <;> omega

lemma before {a t : ℕ} (ha : a < t) (w : Word) (fr : Fresh t w) (i : ℕ) :
    desc a (put t [t] w i) ≤ desc a w + 1 := by
  induction w generalizing a i with
  | nil => cases i <;> simp [put, desc, fall, not_lt.mpr ha.le]
  | cons b w ih =>
    cases i with
    | zero =>
      simp only [put, List.cons_append, List.nil_append, desc, fall]
      split_ifs <;> omega
    | succ i =>
      have := ih (fr _ (by simp : b ∈ b::w)) (fun x h => fr _ (by simp [h])) i
      simp only [put, desc]; omega


lemma word_props {m : ℕ} {w : Word} (hw : w ∈ words m) :
    Fresh (m+1) w ∧ w.length = 2*m ∧ desc 0 w ≤ m := by
  induction m generalizing w with
  | zero => simp [words] at hw; subst w; simp [Fresh, desc]
  | succ m ih =>
    obtain ⟨v,hv,h⟩ := mem_biUnion.mp hw
    obtain ⟨i,_,rfl⟩ := mem_image.mp h
    obtain ⟨fr,len,bd⟩ := ih hv
    have e := put_perm (m+1) [m+1] v i
    refine ⟨?_, ?_, (before (Nat.succ_pos m) v fr i).trans (by omega)⟩
    · intro a ha
      rw [e.mem_iff] at ha
      simp at ha
      rcases ha with rfl | h
      · omega
      · exact Nat.lt_succ_of_lt (fr _ h)
    · rw [e.length_eq]; simp [len]; omega

/-- The final gap and the descent gaps preserve the descent count. -/
lemma gap_sum {a t : ℕ} (ha : a < t) (w : Word) (fr : Fresh t w) (f : ℕ → ℕ) :
    (∑ i ∈ range (w.length+1), f (desc a (put t [t] w i))) =
      (desc a w+1)*f (desc a w) + (w.length-desc a w)*f (desc a w+1) := by
  induction w generalizing a f with
  | nil => simp [put, desc, fall, not_lt.mpr ha.le]
  | cons b w ih =>
    have hb := fr b (by simp)
    have r := ih hb (fun x h => fr _ (by simp [h])) (fun n => f (fall a b + n))
    have bd := bound_desc b w
    rw [List.length_cons, sum_range_succ']
    simp only [put, desc, List.cons_append, List.nil_append] at *
    rw [r]
    simp only [fall, not_lt.mpr ha.le, show t > b from hb, gt_iff_lt, lt_self_iff_false,
      ite_false, ite_true, zero_add]
    by_cases h : b < a
    · simp only [h, ite_true]
      rw [show w.length+1-(1+desc b w) = w.length-desc b w by omega,
          ← Nat.add_assoc 1 (desc b w) 1]
      ring
    · simp only [h, ite_false, zero_add]
      rw [show w.length+1-desc b w = w.length-desc b w+1 by omega, Nat.add_comm 1 (desc b w)]
      ring

def E (m j : ℕ) := ((words m).filter (fun w => desc 0 w = j)).card
def weighted (m r : ℕ) := ∑ w ∈ words m, (m-desc 0 w).choose r

lemma grouped (m r : ℕ) :
    (∑ j ∈ range (m+1), (m-j).choose r * E m j) = weighted m r := by
  simp only [E, card_filter, Finset.mul_sum]
  rw [sum_comm]
  refine sum_congr rfl fun w hw => ?_
  have h := (word_props hw).2.2
  rw [sum_eq_single (desc 0 w)]
  · simp
  · intro j _ ne
    simp [Ne.symm ne]
  · intro no; exact False.elim (no (mem_range.mpr (by omega)))

lemma weighted_step (m r : ℕ) (hr : r ≤ m) :
    weighted (m+1) (r+1) = (2*m-r)*weighted m (r+1) + (m+1-r)*weighted m r := by
  unfold weighted
  rw [words, grow_sum _ _ _ (fun _ hw => (word_props hw).1), Finset.mul_sum,
      Finset.mul_sum, ← sum_add_distrib]
  refine sum_congr rfl fun w hw => ?_
  obtain ⟨fr,len,bd⟩ := word_props hw
  rw [gap_sum (Nat.succ_pos m) w fr (fun j => (m+1-j).choose (r+1)), len,
      show m+1-desc 0 w = m-desc 0 w+1 by omega, Nat.add_sub_add_right,
      Nat.choose_succ_succ']
  have e := Nat.choose_succ_right_eq (m-desc 0 w) r
  by_cases h : r ≤ m-desc 0 w
  · have q : (m-desc 0 w).choose (r+1)*(r+1) + (m-desc 0 w).choose r*r +
        (m-desc 0 w).choose r*desc 0 w = (m-desc 0 w).choose r*m := by
      rw [e, ← Nat.mul_add, ← Nat.mul_add, show m-desc 0 w-r+r+desc 0 w = m by omega]
    have f := Nat.sub_add_cancel (show desc 0 w ≤ 2*m by omega)
    have g := Nat.sub_add_cancel (show r ≤ 2*m by omega)
    have k := Nat.sub_add_cancel (show r ≤ m+1 by omega)
    nlinarith [congrArg (fun x => x * (m-desc 0 w).choose (r+1)) f,
      congrArg (fun x => x * (m-desc 0 w).choose (r+1)) g,
      congrArg (fun x => x * (m-desc 0 w).choose r) k]
  · simp [Nat.choose_eq_zero_of_lt (show m-desc 0 w < r by omega),
      Nat.choose_eq_zero_of_lt (show m-desc 0 w < r+1 by omega)]


/-- Blocks are fibers of equal letters. A new block gets the rank
of its second occurrence among all non-first occurrences. -/
def extend (W : Finset Word) :=
  W.biUnion fun w => w.toFinset.image (fun x => w ++ [x])

def newPair (t : ℕ) (W : Finset Word) :=
  (grow t [] W).image (fun w => w ++ [t])

def parts : ℕ → ℕ → Finset Word
  | 0, 0 => {[]}
  | 0, _+1 => ∅
  | _+1, 0 => ∅
  | m+1, k+1 => extend (parts m (k+1)) ∪ newPair (m+1) (parts m k)

def P (m k : ℕ) := (parts m k).card

lemma snoc {u v : Word} {a b : ℕ} (h : u ++ [a] = v ++ [b]) : u = v ∧ a = b := by
  have := congrArg List.reverse h
  simpa [and_comm] using this

lemma shape {m k : ℕ} {w : Word} (hw : w ∈ parts m k) :
    Fresh (m+1) w ∧ w.length = m+k ∧ w.toFinset.card = k ∧
    ∀ a ∈ w, 2 ≤ w.count a := by
  induction m generalizing k w with
  | zero =>
    cases k with
    | zero => simp [parts] at hw; subst w; simp [Fresh]
    | succ => simp [parts] at hw
  | succ m ih =>
    cases k with
    | zero => simp [parts] at hw
    | succ k =>
      rw [parts, mem_union] at hw
      rcases hw with h|h
      · obtain ⟨v,hv,h⟩ := mem_biUnion.mp h
        obtain ⟨x,hx,rfl⟩ := mem_image.mp h
        obtain ⟨fr,len,num,ns⟩ := ih hv
        have xs := List.mem_toFinset.mp hx
        refine ⟨?_, by simp [len]; omega, ?_, ?_⟩
        · intro a ha
          simp at ha
          exact Nat.lt_succ_of_lt (fr a (ha.elim id (fun e => e.symm ▸ xs)))
        · simp [List.toFinset_append, insert_eq_of_mem hx, num]
        · intro a ha
          simp at ha
          rw [List.count_append]
          exact (ns _ (ha.elim id (fun e => e.symm ▸ xs))).trans (Nat.le_add_right _ _)
      · obtain ⟨u,hu,rfl⟩ := mem_image.mp h
        obtain ⟨v,hv,h⟩ := mem_biUnion.mp hu
        obtain ⟨i,_,rfl⟩ := mem_image.mp h
        obtain ⟨fr,len,num,ns⟩ := ih hv
        have perm := (put_perm (m+1) [] v i).append_right [m+1]
        have fresh : m+1 ∉ v.toFinset := fun h => lt_irrefl _ (fr _ (List.mem_toFinset.mp h))
        refine ⟨?_, ?_, ?_, ?_⟩
        · intro a ha
          rw [perm.mem_iff] at ha
          simp at ha
          by_cases e : a = m+1
          · omega
          · exact Nat.lt_succ_of_lt (fr _ (by tauto))
        · rw [perm.length_eq]; simp [len]; omega
        · have eq : ∀ {s t : Word}, s.Perm t → s.toFinset = t.toFinset := by
            intro s t h; ext i; simpa using (show i ∈ s.toFinset ↔ i ∈ t.toFinset by simp [h.mem_iff])
          rw [eq perm]; simp [fresh, num]
        · intro a ha
          rw [perm.mem_iff] at ha
          rw [perm.count_eq]
          by_cases e : a = m+1
          · subst a; simp [List.count_append]
          · have := ns a (by simpa [e] using ha)
            simp [List.count_append, Ne.symm e]; omega

lemma extend_card (m k : ℕ) : (extend (parts m k)).card = P m k * k := by
  unfold extend P
  rw [card_biUnion]
  · apply sum_const_nat
    intro w hw
    rw [card_image_of_injOn (fun _ _ _ _ h => (snoc h).2), (shape hw).2.2.1]
  · intro u _ v _ ne
    apply disjoint_left.mpr
    intro a ha hb
    obtain ⟨i,_,rfl⟩ := mem_image.mp ha
    obtain ⟨j,_,eq⟩ := mem_image.mp hb
    exact ne (snoc eq.symm).1

lemma pair_card (m k : ℕ) : (newPair (m+1) (parts m k)).card = P m k * (m+k+1) := by
  unfold newPair P
  rw [card_image_of_injOn (fun _ _ _ _ h => (snoc h).1)]
  have e := grow_sum (m+1) [] (parts m k) (fun _ hw => (shape hw).1) (fun _ => 1)
  simp at e
  rw [e]
  exact sum_const_nat fun w hw => by rw [(shape hw).2.1]

lemma part_step (m k : ℕ) :
    P (m+1) (k+1) = P m (k+1)*(k+1) + P m k*(m+k+1) := by
  unfold P at *
  rw [parts, card_union_of_disjoint, extend_card, pair_card]
  · rfl
  apply disjoint_left.mpr
  intro a ha hb
  obtain ⟨v,hv,h⟩ := mem_biUnion.mp ha
  obtain ⟨x,hx,rfl⟩ := mem_image.mp h
  obtain ⟨u,_,eq⟩ := mem_image.mp hb
  exact (Nat.ne_of_lt ((shape hv).1 x (List.mem_toFinset.mp hx))) (snoc eq).2.symm


lemma no_parts {m k : ℕ} (h : m < k) : P m k = 0 := by
  induction m generalizing k with
  | zero => cases k with
    | zero => omega
    | succ => simp [P, parts]
  | succ m ih =>
    cases k with
    | zero => omega
    | succ k => rw [part_step, ih (show m < k+1 by omega), ih (show m < k by omega)]; simp

lemma unmarked (m : ℕ) : weighted m 0 = P m m := by
  induction m with
  | zero => simp [weighted, words, P, parts]
  | succ m ih =>
    rw [part_step, no_parts (by omega : m < m+1), ← ih]
    have e := grow_sum (m+1) [m+1] (words m) (fun _ h => (word_props h).1) (fun _ => 1)
    simp at e
    rw [sum_const_nat (m := 2*m+1) (fun w h => by rw [(word_props h).2.1])] at e
    simp [weighted, words, e, two_mul]

lemma impossible (m : ℕ) : weighted m (m+1) = 0 := by
  exact sum_eq_zero fun w _ => Nat.choose_eq_zero_of_lt (by omega)

lemma transform (m k : ℕ) (h : k ≤ m) :
    weighted m (m-k) = P m (k+1) + P m k := by
  induction m generalizing k with
  | zero =>
    have : k = 0 := by omega
    subst k
    simp [P, parts, words, weighted]
  | succ m ih =>
    by_cases top : k = m+1
    · subst k
      rw [Nat.sub_self, unmarked, no_parts (by omega : m+1 < m+1+1), zero_add]
    have km : k ≤ m := by omega
    rw [show m+1-k = m-k+1 by omega, weighted_step m (m-k) (by omega), ih k km,
      part_step, show 2*m-(m-k) = m+k by omega, show m+1-(m-k) = k+1 by omega]
    cases k with
    | zero =>
      rw [Nat.sub_zero, impossible, show P (m+1) 0 = 0 by simp [P, parts]]
      cases m with
      | zero => simp [P, parts]
      | succ m =>
        rw [show P (m+1) 0 = 0 by simp [P, parts]]
        ring
    | succ k =>
      rw [part_step, show m-(k+1)+1 = m-k by omega, ih k (by omega)]
      ring

/-- Associated partitions on N positions into b nonsingleton blocks. -/
def S (N b : ℕ) := if b ≤ N then P (N-b) b else 0

/-- The lower binomial index n-2b+1 is signed in the paper. -/
def marks (n b j : ℕ) := if b+b ≤ n+1 then (n-b-j).choose (n+1-(b+b)) else 0

theorem identity (n b : ℕ) (hb : 1 ≤ b) (hn : b ≤ n) :
    (∑ j ∈ range (n-b+1), marks n b j * E (n-b) j) = S n b + S (n-1) (b-1) := by
  unfold S marks
  rw [ite_eq_left hn, ite_eq_left (show b-1 ≤ n-1 by omega), show n-1-(b-1) = n-b by omega]
  by_cases h : b+b ≤ n+1
  · simp only [h, ite_true]
    rw [grouped, show n+1-(b+b) = n-b-(b-1) by omega, transform _ _ (by omega),
      show b-1+1 = b by omega]
  · rw [no_parts (by omega : n-b < b), no_parts (by omega : n-b < b-1)]
    simp [h]


/-- The letters strictly between equal copies must be larger. -/
def Stirling : Word → Prop
  | [] => True
  | a::w => (∀ b, [b,a].Sublist w → a < b) ∧ Stirling w

lemma put_filter (t : ℕ) (w : Word) (i : ℕ) (fr : Fresh t w) :
    (put t [t] w i).filter (· < t) = w := by
  have h : w.filter (· < t) = w := List.filter_eq_self.mpr fun a ha => by simpa using fr a ha
  induction w generalizing i with
  | nil => cases i <;> simp [put]
  | cons a w ih =>
    cases i with
    | zero => simpa [put] using h
    | succ i =>
      have f := fr a (by simp)
      have e : Fresh t w := fun x hx => fr x (by simp [hx])
      have r := ih i e (List.filter_eq_self.mpr fun a ha => by simpa using e a ha)
      simp [put, f, r]

lemma put_stirling {t : ℕ} (w : Word) (fr : Fresh t w) (st : Stirling w) (i : ℕ) :
    Stirling (put t [t] w i) := by
  induction i generalizing w with
  | zero =>
    have nt : t ∉ w := fun h => lt_irrefl _ (fr _ h)
    have r (b : ℕ) (h : [b,t].Sublist w) : False := nt (h.subset (by simp))
    simp only [put, List.cons_append, List.nil_append, Stirling]
    refine ⟨fun b hb => ?_, fun b hb => (r b hb).elim, st⟩
    rcases List.sublist_cons_iff.mp hb with h|⟨l,hl,h⟩
    · exact (r b h).elim
    · simp at hl
      exact (nt (h.subset (by simp [← hl.2]))).elim
  | succ i ih =>
    cases w with
    | nil => simp [put, Stirling, List.sublist_cons_iff]
    | cons a w =>
      have ha := fr a (by simp)
      have f : Fresh t w := fun x hx => fr x (by simp [hx])
      refine ⟨?_, ih w f st.2⟩
      intro b hb
      by_cases h : b < t
      · have e := hb.filter (fun x => decide (x < t))
        rw [put_filter t w i f] at e
        exact st.1 b (by simpa [h, ha] using e)
      · omega

lemma actual {m : ℕ} {w : Word} (hw : w ∈ words m) :
    Stirling w ∧ w.toFinset.card = m ∧ ∀ a ∈ w, 1 ≤ a ∧ w.count a = 2 := by
  induction m generalizing w with
  | zero => simp [words] at hw; subst w; simp [Stirling]
  | succ m ih =>
    obtain ⟨v,hv,h⟩ := mem_biUnion.mp hw
    obtain ⟨i,_,rfl⟩ := mem_image.mp h
    obtain ⟨st,cn,tw⟩ := ih hv
    have fr := (word_props hv).1
    have nt : m+1 ∉ v := fun h => lt_irrefl _ (fr _ h)
    have pp := put_perm (m+1) [m+1] v i
    refine ⟨put_stirling v fr st i, ?_, ?_⟩
    · have ee : (put (m+1) [m+1] v i).toFinset = insert (m+1) v.toFinset := by
        ext a; simp [pp.mem_iff]
      rw [ee, card_insert_of_notMem (by simpa using nt), cn]
    · intro a ha
      rw [pp.mem_iff] at ha
      rw [pp.count_eq]
      by_cases h : a = m+1
      · subst a; simp [List.count_eq_zero_of_not_mem nt]
      · simpa [Ne.symm h] using tw a (by simpa [h] using ha)

/-- Before reversal, an internal mark follows a last copy with a larger successor. -/
def free : Word → Finset ℕ
  | [] => ∅
  | [_] => ∅
  | a::b::w => if a ∉ b::w ∧ a < b then insert a (free (b::w)) else free (b::w)

lemma free_mem (w : Word) : free w ⊆ w.toFinset := by
  induction w with
  | nil => simp [free]
  | cons a w ih =>
    cases w with
    | nil => simp [free]
    | cons b w =>
      rw [free, List.toFinset_cons]
      split
      · exact insert_subset_insert _ ih
      · exact ih.trans (subset_insert _ _)

lemma count_free (w : Word) (st : Stirling w) (ne : w ≠ []) :
    (free w).card + desc 0 w + 1 = w.toFinset.card := by
  induction w with
  | nil => contradiction
  | cons a w ih =>
    cases w with
    | nil => simp [free, desc, fall]
    | cons b w =>
      have r := ih st.2 (by simp)
      have q : a ∈ b::w → a ≤ b := by
        intro h
        rcases List.mem_cons.mp h with e|e
        · exact le_of_eq e
        · exact (st.1 b ((List.singleton_sublist.mpr e).cons_cons b)).le
      simp only [desc, fall, gt_iff_lt, Nat.not_lt_zero, ite_false, zero_add] at r ⊢
      rw [free, List.toFinset_cons]
      by_cases h : a ∈ b::w
      · rw [insert_eq_of_mem (List.mem_toFinset.mpr h)]
        simp only [h, not_true_eq_false, false_and, ite_false, not_lt.mpr (q h)]
        omega
      · have ha : a ∉ (b::w).toFinset := by simpa using h
        have na : a ∉ free (b::w) := fun e => ha (free_mem _ e)
        have ab : a ≠ b := by intro e; exact h (by simp [e])
        rw [card_insert_of_notMem ha]
        by_cases lt : a < b
        · simp only [h, lt, not_false_eq_true, and_self, ite_true,
            card_insert_of_notMem na, not_lt.mpr lt.le, ite_false]; omega
        · simp only [lt, and_false, ite_false, show b < a by omega, ite_true]; omega


def marked (m s : ℕ) := (words m).sigma fun w => (free w).powersetCard s

lemma split_beginning (m s : ℕ) (hm : 0 < m) :
    weighted m (s+1) = (marked m (s+1)).card + (marked m s).card := by
  unfold weighted marked
  rw [card_sigma, card_sigma, ← sum_add_distrib]
  apply sum_congr rfl
  intro w hw
  have hl := (word_props hw).2.1
  have ne : w ≠ [] := by intro h; simp [h] at hl; omega
  have a := actual hw
  have num := count_free w a.1 ne
  rw [a.2.1] at num
  rw [show m-desc 0 w = (free w).card+1 by omega, Nat.choose_succ_succ',
    card_powersetCard, card_powersetCard, Nat.add_comm]

theorem internal_count (m s : ℕ) (hs : s ≤ m) :
    (marked m s).card = (parts m (m-s)).card := by
  induction s with
  | zero =>
    rw [Nat.sub_zero]
    change _ = P m m
    rw [← unmarked]
    simp [weighted, marked, card_sigma]
  | succ s ih =>
    have e := split_beginning m s (by omega)
    have t := transform m (m-(s+1)) (by omega)
    rw [show m-(m-(s+1)) = s+1 by omega, show m-(s+1)+1 = m-s by omega, e,
      ih (by omega)] at t
    unfold P at t
    omega

/-- An existence result. This choice of equivalence does not specify the arrows. -/
noncomputable def correspondence (m s : ℕ) (hs : s ≤ m) :
    ↥(marked m s) ≃ ↥(parts m (m-s)) :=
  Fintype.equivOfCardEq (by simpa only [Fintype.card_coe] using internal_count m s hs)


lemma sub_stirling {u v : Word} (s : u.Sublist v) (st : Stirling v) : Stirling u := by
  induction s with
  | slnil => trivial
  | cons _ _ ih => exact ih st.2
  | cons_cons _ h ih => exact ⟨fun b r => st.1 b (r.trans h), ih st.2⟩

lemma put_split (x : ℕ) (l u v : Word) :
    put x l (u ++ v) u.length = u ++ x :: (l ++ v) := by
  induction u with
  | nil => simp [put]
  | cons a u ih => simp [put, ih]

lemma adjacent_max (t : ℕ) (w : Word) (st : Stirling w)
    (bound : ∀ a ∈ w, a ≤ t) (tw : w.count t = 2) :
    ∃ l r : Word, w = l ++ t::t::r := by
  induction w with
  | nil => simp at tw
  | cons a w ih =>
    have bd : ∀ b ∈ w, b ≤ t := fun b h => bound b (by simp [h])
    by_cases e : a = t
    · subst a
      rw [List.count_cons_self] at tw
      have ht := List.count_pos_iff.mp (show 0 < w.count t by omega)
      cases w with
      | nil => contradiction
      | cons b w =>
        have eq : b = t := by
          by_contra h
          have h' : t ∈ w := by simpa [Ne.symm h] using ht
          exact (not_lt.mpr (bd b (by simp)))
            (st.1 b ((List.singleton_sublist.mpr h').cons_cons b))
        subst b
        exact ⟨[],w,rfl⟩
    · rw [List.count_cons_of_ne e] at tw
      obtain ⟨l,r,eq⟩ := ih st.2 bd tw
      exact ⟨a::l,r,by rw [eq]; rfl⟩

theorem complete_words (m : ℕ) (w : Word) (st : Stirling w)
    (bd : ∀ x ∈ w, 1 ≤ x ∧ x ≤ m) (tw : ∀ x, 1 ≤ x → x ≤ m → w.count x = 2) :
    w ∈ words m := by
  induction m generalizing w with
  | zero =>
    cases w with
    | nil => simp [words]
    | cons a w => have := bd a (by simp); omega
  | succ m ih =>
    obtain ⟨l,r,rfl⟩ := adjacent_max (m+1) w st (fun x h => (bd x h).2) (tw _ (by omega) le_rfl)
    have sub : (l ++ r).Sublist (l ++ (m+1)::(m+1)::r) :=
      (((List.Sublist.refl r).cons _).cons _).append_left l
    have nt : m+1 ∉ l ++ r := by
      have e := tw (m+1) (by omega) le_rfl
      rw [List.count_eq_zero.symm, List.count_append]
      simp only [List.count_append, List.count_cons_self] at e
      omega
    have old : l ++ r ∈ words m := by
      refine ih _ (sub_stirling sub st) ?_ ?_
      · intro x hx
        have := bd x (sub.subset hx)
        have : x ≠ m+1 := fun eq => nt (eq ▸ hx)
        omega
      · intro x hx xm
        simpa only [List.count_append, List.count_cons_of_ne (show m+1 ≠ x by omega)]
          using tw x hx (by omega)
    rw [words]
    exact mem_biUnion.mpr ⟨_,old,mem_image.mpr ⟨l.length, mem_range.mpr (by simp; omega),
      by rw [put_split]; rfl⟩⟩


/-- A partition word may use arbitrary block names. -/
def Represents (m k : ℕ) (w : Word) : Prop :=
  w.length = m+k ∧ w.toFinset.card = k ∧ ∀ a ∈ w, 2 ≤ w.count a

lemma map_put (f : ℕ → ℕ) (x : ℕ) (w : Word) (i : ℕ) :
    (put x [] w i).map f = put (f x) [] (w.map f) i := by
  induction w generalizing i with
  | nil => cases i <;> simp [put]
  | cons a w ih => cases i <;> simp [put, ih]

lemma images {u v : Word} {f : ℕ → ℕ} (e : u.map f = v)
    (h : u.toFinset.card = v.toFinset.card) : Set.InjOn f (u.toFinset : Set ℕ) := by
  apply card_image_iff.mp
  rw [h, ← e]
  congr 1; ext a; simp

lemma unique_label {m k : ℕ} {u v : Word} (hu : u ∈ parts m k) (hv : v ∈ parts m k)
    (f : ℕ → ℕ) (eq : u.map f = v) : u = v := by
  induction m generalizing u v k with
  | zero =>
    cases k <;> simp [parts] at hu hv
    simp [hu,hv]
  | succ m ih =>
    cases k with
    | zero => simp [parts] at hu
    | succ k =>
      have inj := images eq ((shape hu).2.2.1.trans (shape hv).2.2.1.symm)
      rw [parts, mem_union] at hu hv
      rcases hu with h|h
      · obtain ⟨a,ha,h⟩ := mem_biUnion.mp h
        obtain ⟨x,hx,rfl⟩ := mem_image.mp h
        simp only [List.map_append,List.map_singleton] at eq
        rcases hv with h|h
        · obtain ⟨b,hb,h⟩ := mem_biUnion.mp h
          obtain ⟨y,hy,rfl⟩ := mem_image.mp h
          obtain ⟨e,rfl⟩ := snoc eq
          have same := ih ha hb e
          rw [← same] at e ⊢
          have z := List.map_inj_left.mp (show a.map f = a.map id by simpa using e)
          rw [z x (List.mem_toFinset.mp hx)]; rfl
        · obtain ⟨b,hb0,rfl⟩ := mem_image.mp h
          obtain ⟨c,hc,hc0⟩ := mem_biUnion.mp hb0
          obtain ⟨i,_,rfl⟩ := mem_image.mp hc0
          have e := (snoc eq).1
          have fct : (a.map f).count (f x) ≥ 2 := by
            have aux (l : Word) : l.count x ≤ (l.map f).count (f x) := by
              induction l with
              | nil => simp
              | cons y l ih =>
                by_cases he : y = x
                · subst y; simp [ih]
                · rw [List.count_cons_of_ne he, List.map_cons, List.count_cons]; split <;> omega
            exact ((shape ha).2.2.2 x (List.mem_toFinset.mp hx)).trans (aux a)
          rw [e,(snoc eq).2,(put_perm (m+1) [] c i).count_eq] at fct
          have nt : m+1 ∉ c := fun h => lt_irrefl _ ((shape hc).1 _ h)
          simp [List.count_eq_zero_of_not_mem nt] at fct
      · obtain ⟨a,hb0,rfl⟩ := mem_image.mp h
        obtain ⟨c,hc,hc0⟩ := mem_biUnion.mp hb0
        obtain ⟨i,hi,rfl⟩ := mem_image.mp hc0
        simp only [List.map_append, List.map_singleton, map_put] at eq
        have fresh : f (m+1) ∉ c.map f := by
          intro he
          obtain ⟨x,hx,hh⟩ := List.mem_map.mp he
          have pp := put_perm (m+1) [] c i
          have ex : x = m+1 := inj (by simp [pp.mem_iff,hx]) (by simp) hh
          exact (Nat.ne_of_lt ((shape hc).1 _ hx)) ex
        rcases hv with h|h
        · obtain ⟨b,hb,h⟩ := mem_biUnion.mp h
          obtain ⟨y,hy,rfl⟩ := mem_image.mp h
          have e := (shape hb).2.2.2 y (List.mem_toFinset.mp hy)
          rw [← (snoc eq).1, ← (snoc eq).2, (put_perm _ [] (c.map f) i).count_eq] at e
          simp [List.count_eq_zero_of_not_mem fresh] at e
        · obtain ⟨b,hb0,rfl⟩ := mem_image.mp h
          obtain ⟨d,hd,hd0⟩ := mem_biUnion.mp hb0
          obtain ⟨j,hj,rfl⟩ := mem_image.mp hd0
          obtain ⟨e,em⟩ := snoc eq
          rw [em] at e fresh
          have fr : Fresh (m+1) (c.map f) := by
            intro x hx
            have mem : x ∈ put (m+1) [] d j := by
              rw [← e, (put_perm _ _ _ _).mem_iff]; simp [hx]
            rw [(put_perm _ _ _ _).mem_iff] at mem
            have ne : x ≠ m+1 := fun h => fresh (h ▸ hx)
            exact (shape hd).1 _ (by simpa [ne] using mem)
          obtain ⟨same,ij⟩ := recover fr (shape hd).1
            (by rw [List.length_map]; exact Nat.le_of_lt_succ (mem_range.mp hi))
            (Nat.le_of_lt_succ (mem_range.mp hj)) e
          rw [ih hc hd same, ij]


lemma normalize (w : Word) (m k : ℕ) (good : Represents m k w) :
    ∃ u ∈ parts m k, ∃ f : ℕ → ℕ, u.map f = w := by
  induction w using (measure (fun v : Word => v.length)).wf.induction generalizing m k with
  | h w ih =>
    have smaller (v : Word) (hv : v.length < w.length) := ih v hv
    obtain ⟨len,num,ns⟩ := good
    cases w using List.reverseRecOn with
    | nil =>
      simp at len num
      have hm : m = 0 := by omega
      have hk : k = 0 := by omega
      subst m; subst k
      exact ⟨[], by simp [parts], id, rfl⟩
    | append_singleton v x =>
      have pos := ns x (by simp)
      rw [List.count_append, show [x].count x = 1 by simp] at pos
      have vx := List.count_pos_iff.mp (show 0 < v.count x by omega)
      have cv : v.toFinset.card = k := by
        simpa [insert_eq_of_mem (List.mem_toFinset.mpr vx)] using num
      have h1 := v.toFinset_card_le
      have h2 := card_pos.mpr (show v.toFinset.Nonempty from ⟨x,List.mem_toFinset.mpr vx⟩)
      simp only [List.length_append, List.length_cons, List.length_nil] at len
      obtain ⟨d,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show m ≠ 0 by omega)
      obtain ⟨b,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show k ≠ 0 by omega)
      rw [parts]
      have other (a) (av : a ∈ v) (ne : x ≠ a) : 2 ≤ v.count a := by
        simpa [List.count_append, ne] using ns a (by simp [av])
      by_cases h : v.count x = 1
      · obtain ⟨l,r,rfl⟩ := List.append_of_mem vx
        have nt : x ∉ l ++ r := by
          rw [← List.count_eq_zero, List.count_append]
          simp only [List.count_append, List.count_cons_self] at h
          omega
        have eq : (l ++ x::r).toFinset = insert x (l ++ r).toFinset := by
          ext a; simp
        rw [eq, card_insert_of_notMem (by simpa using nt)] at cv
        have old : Represents d b (l ++ r) := by
          refine ⟨by simp at len ⊢; omega, by omega, ?_⟩
          intro a ha
          have ne : x ≠ a := by intro e; exact nt (e.symm ▸ ha)
          have av : a ∈ l ++ x::r := by simp at ha ⊢; tauto
          simpa only [List.count_append,List.count_cons_of_ne ne] using other a av ne
        obtain ⟨u,hu,f,ef⟩ := smaller (l ++ r) (by simp; omega) d b old
        let g := Function.update f (d+1) x
        have ug : u.map g = l ++ r := by
          rw [← ef]
          exact List.map_inj_left.mpr fun a ha =>
            Function.update_of_ne (Nat.ne_of_lt ((shape hu).1 a ha)) _ _
        have il := congrArg List.length ug
        simp at il
        refine ⟨put (d+1) [] u l.length ++ [d+1], mem_union_right _
          (mem_image.mpr ⟨_,mem_biUnion.mpr ⟨u,hu,mem_image.mpr
            ⟨l.length, mem_range.mpr (by omega),rfl⟩⟩,rfl⟩),g,?_⟩
        rw [List.map_append, map_put, ug, put_split]
        simp [g]
      · have old : Represents d (b+1) v := by
          refine ⟨by omega,cv,?_⟩
          intro a ha
          by_cases e : x = a
          · subst a; omega
          · exact other a ha e
        obtain ⟨u,hu,f,ef⟩ := smaller v (by simp) d (b+1) old
        rw [← ef] at vx
        obtain ⟨a,ha,ea⟩ := List.mem_map.mp vx
        exact ⟨u ++ [a],mem_union_left _ (mem_biUnion.mpr ⟨u,hu,
          mem_image.mpr ⟨a,List.mem_toFinset.mpr ha,rfl⟩⟩), f, by simp [ef,ea]⟩

/-- Each arbitrary labeling of a nonsingleton partition is represented exactly once. -/
theorem canonical (w : Word) (m k : ℕ) (good : Represents m k w) :
    ∃! u, u ∈ parts m k ∧ ∃ f : ℕ → ℕ, u.map f = w := by
  obtain ⟨u,hu,f,rfl⟩ := normalize w m k good
  refine ⟨u, ⟨hu,f,rfl⟩, ?_⟩
  rintro v ⟨hv,g,e⟩
  have inj := images (u := u) (f := f) rfl ((shape hu).2.2.1.trans good.2.1.symm)
  classical
  let r := fun y => if h : ∃ a ∈ u, f a = y then h.choose else 0
  have hr (a) (ha : a ∈ u) : (r ∘ f) a = id a := by
    have ex : ∃ x ∈ u, f x = f a := ⟨a,ha,rfl⟩
    simp only [Function.comp_apply, r, dite_eq_left ex, id]
    exact inj (List.mem_toFinset.mpr ex.choose_spec.1) (List.mem_toFinset.mpr ha) ex.choose_spec.2
  apply unique_label hv hu (r ∘ g)
  rw [← List.map_map, e, List.map_map, List.map_inj_left.mpr hr, List.map_id]

end AMR412
