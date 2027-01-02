module

public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Data.Finset.Powerset
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.IntervalCases
public import Mathlib.Tactic.Linarith
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Finset.Lattice.Fold

@[expose] public section
namespace AMR157
open Finset

abbrev Matrix (m n : ℕ) := Fin n → Finset (Fin m)
variable {m n : ℕ}

def ones (A : Matrix m n) := ∑ i, (A i).card

def Legal (A : Matrix m n) : Prop :=
  ∀ T : Finset (Fin m), T.card = 3 → ∀ i j, T ⊆ A i → T ⊆ A j → i = j

lemma trim (A : Matrix m n) (ok : Legal A) (k : ℕ) (h : k ≤ ones A) :
    ∃ D : Matrix m n, Legal D ∧ ones D = k := by
  induction e : ones A - k generalizing A with
  | zero => exact ⟨A,ok,by omega⟩
  | succ t ih =>
    have pos : 0 < ∑ i, (A i).card := by change 0 < ones A; omega
    obtain ⟨i, _, hi⟩ := sum_pos_iff_of_nonneg (fun _ _ => Nat.zero_le _) |>.mp pos
    obtain ⟨a, ha⟩ := card_pos.mp hi
    let D : Matrix m n := fun j => if j = i then (A i).erase a else A j
    have sub (j) : D j ⊆ A j := by
      by_cases he : j = i
      · subst j; simpa [D] using (erase_subset a (A i))
      · simp [D, he]
    have legal : Legal D := fun T ht u v hu hv =>
      ok T ht u v (hu.trans (sub u)) (hv.trans (sub v))
    have drop : ones D + 1 = ones A := by
      unfold ones
      rw [← add_sum_erase _ _ (mem_univ i), ← add_sum_erase univ (fun j => (A j).card) (mem_univ i)]
      have same : (∑ j ∈ univ.erase i, (D j).card) = ∑ j ∈ univ.erase i, (A j).card :=
        sum_congr rfl fun j hj => by simp [D, (mem_erase.mp hj).1]
      rw [same]
      simp only [D, ite_true, card_erase_of_mem ha]
      omega
    exact ih D legal (by omega) (by omega)

variable {A : Matrix m n}

def missing (A : Matrix m n) :=
  (univ : Finset (Fin m)).powersetCard 3 \ univ.biUnion (fun i => (A i).powersetCard 3)

def through (p B : Finset (Fin m)) := ((B.powersetCard 3).filter (p ⊆ ·)).card
def holes (A : Matrix m n) (p : Finset (Fin m)) := ((missing A).filter (p ⊆ ·)).card

/-- Partition all triples containing p into uncovered triples and disjoint column fibers. -/
lemma partition (ok : Legal A) (p : Finset (Fin m)) :
    holes A p + (∑ i, through p (A i)) = through p univ := by
  let C := univ.biUnion (fun i => (A i).powersetCard 3)
  let T := (univ : Finset (Fin m)).powersetCard 3
  have sub : C ⊆ T := by
    intro t ht
    obtain ⟨i,_,hi⟩ := mem_biUnion.mp ht
    exact powersetCard_mono (subset_univ _) hi
  have pair : ((univ : Finset (Fin n)) : Set (Fin n)).PairwiseDisjoint
      (fun i => ((A i).powersetCard 3).filter (p ⊆ ·)) := by
    intro i _ j _ ne
    apply disjoint_left.mpr
    intro t hi hj
    obtain ⟨si,ct⟩ := mem_powersetCard.mp (mem_filter.mp hi).1
    exact ne (ok t ct i j si (mem_powersetCard.mp (mem_filter.mp hj).1).1)
  have s : C.filter (p ⊆ ·) ⊆ T.filter (p ⊆ ·) := filter_subset_filter _ sub
  have e : (missing A).filter (p ⊆ ·) = T.filter (p ⊆ ·) \ C.filter (p ⊆ ·) := by
    ext t
    simp only [missing, T, C, mem_filter, mem_sdiff]
    tauto
  unfold holes through
  rw [e, card_sdiff_of_subset s]
  have hc : (C.filter (p ⊆ ·)).card = ∑ i, (((A i).powersetCard 3).filter (p ⊆ ·)).card := by
    unfold C
    rw [filter_biUnion, card_biUnion pair]
  change _ + _ = (T.filter (p ⊆ ·)).card
  rw [← hc]
  exact Nat.sub_add_cancel (card_le_card s)

lemma arithmetic (hm : 8 ≤ m) (res : m % 6 = 2 ∨ m % 6 = 4) :
    m.choose 3 = 4*(m.choose 3 / 4 - 8) + 32 ∧ (m-1).choose 2 % 3 = 0 := by
  have c := Nat.descFactorial_eq_factorial_mul_choose m 3
  simp only [Nat.descFactorial_succ, Nat.descFactorial_zero, Nat.sub_zero, mul_one,
    show Nat.factorial 3 = 6 by decide] at c
  have h8 : ((m-2)*((m-1)*m)) % 8 = 0 := by
    rw [Nat.mul_left_comm, Nat.mul_mod (m-1), Nat.mul_mod (m-2)]
    have : (m-2)%8 * (m%8) % 8 = 0 := by
      have hr : m%8 = 0 ∨ m%8 = 2 ∨ m%8 = 4 ∨ m%8 = 6 := by omega
      rcases hr with h|h|h|h
      · simp [h]
      · rw [h, show (m-2)%8 = 0 by omega]
      · rw [h, show (m-2)%8 = 2 by omega]
      · rw [h, show (m-2)%8 = 4 by omega]
    rw [this, mul_zero]; decide
  have lo : 56 ≤ m.choose 3 := Nat.choose_le_choose 3 hm
  constructor
  · omega
  · have h := Nat.two_mul_choose_two (m-1)
    have e : ((m-1)*(m-1-1)) % 3 = 0 := by
      rw [Nat.mul_mod]
      rcases res with h|h
      · rw [show (m-1-1)%3 = 0 by omega, mul_zero]; decide
      · rw [show (m-1)%3 = 0 by omega, zero_mul]; decide
    omega

/-- The paper’s g(k), written with natural subtraction. g_nonneg rules out truncation. -/
def g (k : ℕ) := k.choose 3 + 20 - 6*k

lemma large (k : ℕ) (h : 7 ≤ k) : 6*k + 13 ≤ k.choose 3 + 20 := by
  induction k, h using Nat.le_induction with
  | base => decide
  | succ k hk ih =>
    have : 21 ≤ k.choose 2 := Nat.choose_le_choose 2 hk
    rw [Nat.choose_succ_succ k 2]
    change 6*(k+1)+13 ≤ k.choose 2 + k.choose 3 + 20
    omega

lemma g_nonneg (k : ℕ) : 6*k ≤ k.choose 3 + 20 := by
  by_cases hk : 7 ≤ k
  · have := large k hk; omega
  · interval_cases k <;> decide

lemma budget (ok : Legal A) (size : ones A = 4*n+4) (total : m.choose 3 = 4*n+32) :
    (missing A).card + (∑ i, g (A i).card) = 8 := by
  have t := partition ok ∅
  simp [through, holes, card_powersetCard] at t
  have e (i : Fin n) :
      g (A i).card + 6*(A i).card = (A i).card.choose 3 + 20 :=
    Nat.sub_add_cancel (g_nonneg _)
  have eq := sum_congr (s₁ := univ) rfl (fun i _ => e i)
  simp only [sum_add_distrib, ← mul_sum, sum_const, card_univ, Fintype.card_fin,
    nsmul_eq_mul, Nat.cast_id] at eq
  unfold ones at size
  omega

def Small (A : Matrix m n) := ∀ i, 2 ≤ (A i).card ∧ (A i).card ≤ 6

lemma restrict_size (b : (missing A).card + (∑ i, g (A i).card) = 8) : Small A := by
  intro i
  have le : g (A i).card ≤ 8 := by
    have := single_le_sum (f := fun j => g (A j).card) (fun _ _ => Nat.zero_le _) (mem_univ i)
    omega
  generalize (A i).card = k at *
  by_cases hk : 7 ≤ k
  · have := large k hk; unfold g at le; omega
  · interval_cases k <;> first | decide | contradiction


def cols (A : Matrix m n) (k : ℕ) := univ.filter fun i => (A i).card = k
def hits (A : Matrix m n) (p : Finset (Fin m)) (k : ℕ) :=
  (cols A k).filter (fun i => p ⊆ A i)

lemma split_sizes (small : Small A) (p : Finset (Fin m)) (f : ℕ → ℕ) :
    (∑ i, if p ⊆ A i then f (A i).card else 0) =
    (hits A p 2).card * f 2 + (hits A p 3).card * f 3 + (hits A p 4).card * f 4 +
    (hits A p 5).card * f 5 + (hits A p 6).card * f 6 := by
  simp only [hits, cols, filter_filter, card_filter, sum_mul, ← sum_add_distrib]
  refine sum_congr rfl fun i _ => ?_
  obtain ⟨lo,hi⟩ := small i
  generalize (A i).card = k at *
  by_cases hp : p ⊆ A i <;> interval_cases k <;> simp [hp]

lemma global_sizes (small : Small A) (f : ℕ → ℕ) :
    (∑ i, f (A i).card) =
    (cols A 2).card * f 2 + (cols A 3).card * f 3 + (cols A 4).card * f 4 +
    (cols A 5).card * f 5 + (cols A 6).card * f 6 := by
  simpa [hits] using split_sizes small ∅ f

lemma constraints (small : Small A) (size : ones A = 4*n+4)
    (b : (missing A).card + (∑ i, g (A i).card) = 8) :
    (cols A 5).card + 2*(cols A 6).card = 4 + (cols A 3).card + 2*(cols A 2).card ∧
    4*(cols A 6).card + 3*(cols A 3).card + 8*(cols A 2).card + (missing A).card = 8 := by
  have e := global_sizes small (fun _ => 1)
  simp at e
  have f := global_sizes small (fun k => k)
  unfold ones at size
  rw [global_sizes small g, show g 2 = 8 by decide, show g 3 = 3 by decide,
      show g 4 = 0 by decide, show g 5 = 0 by decide, show g 6 = 4 by decide] at b
  omega

lemma local_count (ok : Legal A) (small : Small A) (p : Finset (Fin m)) (hp : p.card ≤ 3) :
    holes A p + ((hits A p 2).card * ((2-p.card).choose (3-p.card)) +
      (hits A p 3).card * ((3-p.card).choose (3-p.card)) +
      (hits A p 4).card * ((4-p.card).choose (3-p.card)) +
      (hits A p 5).card * ((5-p.card).choose (3-p.card)) +
      (hits A p 6).card * ((6-p.card).choose (3-p.card))) =
      (m-p.card).choose (3-p.card) := by
  have formula (B : Finset (Fin m)) :
      through p B = if p ⊆ B then (B.card-p.card).choose (3-p.card) else 0 := by
    unfold through
    split
    · exact card_filter_powersetCard_subset _ _ _ ‹_› hp
    · rw [card_eq_zero, filter_eq_empty_iff]
      exact fun t ht sub => ‹¬ p ⊆ B› (sub.trans (mem_powersetCard.mp ht).1)
  have h := partition ok p
  simp only [formula, subset_univ, ite_true, card_univ, Fintype.card_fin] at h
  rw [split_sizes small p (fun k => (k-p.card).choose (3-p.card))] at h
  exact h


def pairs (m : ℕ) := (univ : Finset (Fin m)).powersetCard 2

lemma double_count {ι : Type*} (I : Finset ι) (R : Finset (Fin m) → ι → Prop)
    [∀ p, DecidablePred (R p)] [∀ i, DecidablePred (fun p => R p i)] :
    (∑ p ∈ pairs m, (I.filter (R p)).card) =
    ∑ i ∈ I, ((pairs m).filter (fun p => R p i)).card := by
  simp only [card_filter]
  rw [sum_comm]

lemma contained (B : Finset (Fin m)) :
    ((pairs m).filter (· ⊆ B)).card = B.card.choose 2 := by
  have e : (pairs m).filter (· ⊆ B) = B.powersetCard 2 := by
    ext p
    simp [pairs, and_comm]
  rw [e, card_powersetCard]

lemma sum_hits (A : Matrix m n) (k : ℕ) :
    (∑ p ∈ pairs m, (hits A p k).card) = (cols A k).card * k.choose 2 := by
  unfold hits
  rw [double_count (cols A k) (fun p i => p ⊆ A i)]
  apply sum_const_nat
  intro i hi
  rw [contained, (mem_filter.mp hi).2]

lemma sum_holes (A : Matrix m n) :
    (∑ p ∈ pairs m, holes A p) = (missing A).card * 3 := by
  unfold holes
  rw [double_count (missing A) (fun p t => p ⊆ t)]
  apply sum_const_nat
  intro t ht
  rw [contained, (mem_powersetCard.mp (mem_sdiff.mp ht).1).2]
  decide

lemma intersection (ok : Legal A) {i j : Fin n} (ne : i ≠ j) : (A i ∩ A j).card ≤ 2 := by
  by_contra! bad
  obtain ⟨t,ht⟩ := powersetCard_nonempty.mpr (show 3 ≤ (A i ∩ A j).card by omega)
  obtain ⟨sub,ct⟩ := mem_powersetCard.mp ht
  exact ne (ok t ct i j (sub.trans inter_subset_left) (sub.trans inter_subset_right))

/-- Count pairs of 5-columns through each row pair in the opposite order. -/
lemma collisions (ok : Legal A) :
    (∑ p ∈ pairs m, (hits A p 5).card.choose 2) ≤ (cols A 5).card.choose 2 := by
  let I := (cols A 5).powersetCard 2
  let R (p : Finset (Fin m)) (s : Finset (Fin n)) := ∀ i ∈ s, p ⊆ A i
  have e (p : Finset (Fin m)) : (hits A p 5).powersetCard 2 = I.filter (R p) := by
    ext s
    simp only [hits, I, mem_filter, mem_powersetCard, R, Finset.subset_iff]
    grind
  simp_rw [← card_powersetCard, e]
  rw [double_count I R]
  change _ ≤ I.card
  calc
    _ ≤ ∑ _s ∈ I, 1 := by
      apply sum_le_sum
      intro s hs
      obtain ⟨i,j,ne,rfl⟩ := card_eq_two.mp (mem_powersetCard.mp hs).2
      have uniq (p) (hp : p ∈ (pairs m).filter (fun p => R p {i,j})) : p = A i ∩ A j := by
        obtain ⟨cp, sub⟩ := mem_filter.mp hp
        exact eq_of_subset_of_card_le
          (subset_inter (sub i (by simp)) (sub j (by simp)))
          ((intersection ok ne).trans_eq (mem_powersetCard.mp cp).2.symm)
      exact card_le_one.mpr fun p hp q hq => (uniq p hp).trans (uniq q hq).symm
    _ = _ := by simp


lemma odd_upper (ok : Legal A) (small : Small A) (res : m % 6 = 2 ∨ m % 6 = 4) :
    (∑ p ∈ pairs m, (hits A p 5).card % 2) ≤
      (cols A 3).card * 3 + (missing A).card * 3 := by
  have h (p) (hp : p ∈ pairs m) : (hits A p 5).card % 2 ≤ (hits A p 3).card + holes A p := by
    have cp := (mem_powersetCard.mp hp).2
    have e := local_count ok small p (by omega)
    rw [cp] at e
    simp at e
    omega
  have b := sum_le_sum h
  rw [sum_add_distrib, sum_hits, sum_holes] at b
  exact b

lemma mod_lower (j : ℕ) : j ≤ j%2 + 2*j.choose 2 := by
  rw [Nat.two_mul_choose_two]
  by_cases hj : j ≤ 1
  · interval_cases j <;> decide
  · have := Nat.mul_le_mul_left j (show 1 ≤ j-1 by omega)
    omega

lemma parity (ok : Legal A) (small : Small A) (res : m % 6 = 2 ∨ m % 6 = 4) :
    (cols A 5).card * 10 ≤
      (cols A 3).card * 3 + (missing A).card * 3 + 2*(cols A 5).card.choose 2 := by
  have lo := sum_le_sum (s := pairs m) (fun p _ => mod_lower (hits A p 5).card)
  rw [sum_hits, sum_add_distrib, ← mul_sum, show Nat.choose 5 2 = 10 by decide] at lo
  exact lo.trans (Nat.add_le_add (odd_upper ok small res) (Nat.mul_le_mul_left 2 (collisions ok)))

lemma only_two (a b u v U : ℕ)
    (eq : a + 2*b = 4 + u + 2*v) (cost : 4*b+3*u+8*v+U = 8)
    (par : a*10 ≤ u*3+U*3+2*a.choose 2) :
    b = 2 ∧ a = 0 ∧ u = 0 ∧ v = 0 ∧ U = 0 := by
  have ha : a ≤ 6 := by omega
  interval_cases a <;> simp only [show Nat.choose 0 2 = 0 by decide,
    show Nat.choose 1 2 = 0 by decide, show Nat.choose 2 2 = 1 by decide,
    show Nat.choose 3 2 = 3 by decide, show Nat.choose 4 2 = 6 by decide,
    show Nat.choose 5 2 = 10 by decide, show Nat.choose 6 2 = 15 by decide] at par <;> omega


/-- A 5-column contributes 6 through a row, hence vanishes modulo 3 as well. -/
lemma row_obstruction (ok : Legal A) (small : Small A) (div : (m-1).choose 2 % 3 = 0)
    (six : (cols A 6).card = 2)
    (three : (cols A 3).card = 0) (none : (missing A).card = 0) : False := by
  obtain ⟨i,hi⟩ := card_pos.mp (show 0 < (cols A 6).card by omega)
  have ci := (mem_filter.mp hi).2
  obtain ⟨r,hr⟩ := card_pos.mp (show 0 < (A i).card by omega)
  have le (k : ℕ) : (hits A {r} k).card ≤ (cols A k).card := card_le_card (filter_subset _ _)
  have pos : 0 < (hits A {r} 6).card :=
    card_pos.mpr ⟨i, mem_filter.mpr ⟨hi, singleton_subset_iff.mpr hr⟩⟩
  have zero : holes A {r} = 0 := by simp [holes, card_eq_zero.mp none]
  have eq := local_count ok small {r} (by simp)
  rw [zero, card_singleton] at eq
  change 0 + ((hits A {r} 2).card * 0 + (hits A {r} 3).card * 1 +
    (hits A {r} 4).card * 3 + (hits A {r} 5).card * 6 +
    (hits A {r} 6).card * 10) = (m-1).choose 2 at eq
  have := le 3
  have := le 6
  omega

theorem matrix_bound (hm : 8 ≤ m) (res : m % 6 = 2 ∨ m % 6 = 4)
    (hn : n = m.choose 3 / 4 - 8) (ok : Legal A) : ones A ≤ 4*n+3 := by
  by_contra! bad
  obtain ⟨D,legal,size⟩ := trim A ok (4*n+4) (by omega)
  obtain ⟨tot,div⟩ := arithmetic hm res
  rw [← hn] at tot
  have b := budget legal size tot
  have small := restrict_size b
  obtain ⟨eq,cost⟩ := constraints small size b
  obtain ⟨six,_,three,_,none⟩ := only_two _ _ _ _ _ eq cost (parity legal small res)
  exact row_obstruction legal small div six three none

/-- The maximum number of ones among legal matrices for s = 3 and t = 2. -/
noncomputable def z (m n : ℕ) : ℕ := by
  classical
  exact (univ.filter (fun A : Matrix m n => Legal A)).sup ones

lemma z_spec (m n t : ℕ) : z m n ≤ t ↔ ∀ A : Matrix m n, Legal A → ones A ≤ t := by
  classical
  simp [z, Finset.sup_le_iff]

lemma z_attained (m n : ℕ) : ∃ A : Matrix m n, Legal A ∧ z m n = ones A := by
  classical
  let L := univ.filter (fun A : Matrix m n => Legal A)
  have empty : Legal (fun _ : Fin n => (∅ : Finset (Fin m))) := by
    intro t ht i j hi _
    have := card_le_card hi
    rw [ht, card_empty] at this
    omega
  have ne : L.Nonempty := ⟨_, mem_filter.mpr ⟨mem_univ _,empty⟩⟩
  obtain ⟨A,hA,e⟩ := exists_mem_eq_sup L ne ones
  exact ⟨A, (mem_filter.mp hA).2, e⟩

theorem theorem1 (hm : 8 ≤ m) (res : m % 6 = 2 ∨ m % 6 = 4)
    (hn : n = m.choose 3 / 4 - 8) : z m n ≤ 4*n+3 :=
  (z_spec m n _).mpr fun _ ok => matrix_bound hm res hn ok

end AMR157
