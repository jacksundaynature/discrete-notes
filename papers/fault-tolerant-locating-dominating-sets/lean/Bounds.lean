module

public import Mathlib.Combinatorics.SimpleGraph.DegreeSum
public import Mathlib.Algebra.Order.Floor.Div

@[expose] public section

namespace AMR072
open Finset
variable {V : Type*} [Fintype V] [DecidableEq V]
variable (G : SimpleGraph V) [DecidableRel G.Adj] (S : Finset V)

def B (v : V) := S.filter (G.Adj v)
def x (v : V) := (B G S v).card + if v ∈ S then 1 else 0

lemma closed (v : V) : x G S v = ((insert v (G.neighborFinset v)) ∩ S).card := by
  have e : G.neighborFinset v ∩ S = B G S v := by
    ext a
    simp [B, and_comm]
  have hv : v ∉ B G S v := by simp [B]
  by_cases h : v ∈ S
  · rw [insert_inter_of_mem h, e, card_insert_of_notMem hv]
    simp [x, h]
  · rw [insert_inter_of_notMem h, e]
    simp [x, h]

def diff (u v : V) := (B G S u \ B G S v) ∪ (B G S v \ B G S u)

structure RED : Prop where
  cover : ∀ v, 2 ≤ x G S v
  cross : ∀ u ∈ S, ∀ v ∉ S, ((diff G S u v).erase u).Nonempty
  outside : ∀ u ∉ S, ∀ v ∉ S, u ≠ v → 2 ≤ (diff G S u v).card

structure DET : Prop where
  cover : ∀ v, 2 ≤ x G S v
  inside : ∀ u ∈ S, ∀ v ∈ S, u ≠ v → B G S u ≠ B G S v
  cross : ∀ u ∈ S, ∀ v ∉ S, 2 ≤ (B G S v \ B G S u).card ∨ ¬ B G S u ⊆ B G S v
  outside : ∀ u ∉ S, ∀ v ∉ S, u ≠ v →
    2 ≤ (B G S u \ B G S v).card ∨ 2 ≤ (B G S v \ B G S u).card

structure ERR : Prop where
  cover : ∀ v, 3 ≤ x G S v
  separate : ∀ u v, u ≠ v →
    3 - (({u,v} : Finset V) ∩ S).card ≤ (diff G S u v \ {u,v}).card

variable {G S} {d : ℕ}

lemma incidence (hd : G.maxDegree ≤ d) :
    ∑ v, x G S v ≤ (d+1)*S.card := by
  have e : (∑ v, (B G S v).card) = ∑ a ∈ S, G.degree a := by
    simp only [B, SimpleGraph.degree, SimpleGraph.neighborFinset_eq_filter, card_filter]
    rw [sum_comm]
    exact sum_congr rfl fun a _ => sum_congr rfl fun v _ =>
      if_congr (G.adj_comm v a) rfl rfl
  unfold x
  rw [sum_add_distrib, e, ← card_filter, filter_mem_eq_inter, univ_inter]
  have h := sum_le_sum (s := S) (f := fun a => G.degree a) (g := fun _ => d)
    (fun a _ => (G.degree_le_maxDegree a).trans hd)
  rw [Nat.add_mul, one_mul]
  simpa [Nat.mul_comm] using Nat.add_le_add_right h S.card

lemma cover_count {k : ℕ} (h : ∀ v, k ≤ x G S v) :
    k * Fintype.card V ≤ ∑ v, x G S v := by
  simpa [Nat.mul_comm] using
    (sum_le_sum (s := univ) (f := fun _ => k) (g := x G S) fun v _ => h v)

theorem red_bound (hd : G.maxDegree ≤ d) (h : RED G S) :
    2 * Fintype.card V ≤ (d+1)*S.card :=
  (cover_count h.cover).trans (incidence hd)

theorem err_bound (hd : G.maxDegree ≤ d) (h : ERR G S) :
    3 * Fintype.card V ≤ (d+1)*S.card :=
  (cover_count h.cover).trans (incidence hd)

lemma handshaking (G : SimpleGraph V) [DecidableRel G.Adj] (S : Finset V) :
    ∃ m : ℕ, (∑ v ∈ S, (B G S v).card) = 2*m := by
  let H := G.induce (S : Set V)
  refine ⟨H.edgeFinset.card, ?_⟩
  rw [← H.sum_degrees_eq_twice_card_edges, ← sum_attach]
  apply sum_congr rfl
  intro v _
  have e := SimpleGraph.map_neighborFinset_induce (G := G) (s := (S : Set V)) v
  have e' := congrArg Finset.card e
  rw [card_map] at e'
  change _ = (H.neighborFinset v).card
  convert e'.symm using 1
  · congr 1
    ext a
    simp [B, and_comm]
  · congr!

theorem red_even (hd : G.maxDegree ≤ d) (h : RED G S)
    (eq : 2 * Fintype.card V = (d+1)*S.card) : S.card % 2 = 0 := by
  have upper := incidence (S := S) hd
  have lower := cover_count h.cover
  have eqsum : (∑ _v : V, 2 : ℕ) = ∑ v, x G S v := by
    simp only [sum_const, card_univ, smul_eq_mul, Nat.mul_comm (Fintype.card V) 2]
    omega
  have all := (sum_eq_sum_iff_of_le (fun v _ => h.cover v)).mp eqsum
  obtain ⟨m, hm⟩ := handshaking G S
  have deg (v) (hv : v ∈ S) : (B G S v).card = 1 := by
    have := all v (mem_univ _)
    simp [x, hv] at this
    omega
  rw [sum_const_nat deg] at hm
  omega

def low (G : SimpleGraph V) [DecidableRel G.Adj] (S : Finset V) :=
  univ.filter (fun v => x G S v = 2)

lemma low_eq {v : V} (hv : v ∈ low G S) : x G S v = 2 :=
  (mem_filter.mp hv).2

omit [Fintype V] in
lemma shared {A D : Finset V} {a : V} (ha : a ∈ A) (hd : a ∈ D) :
    (A \ D).card + 1 ≤ A.card := by
  have pos := card_pos.mpr (show (A ∩ D).Nonempty from ⟨a, mem_inter.mpr ⟨ha,hd⟩⟩)
  have := card_sdiff_add_card_inter A D
  omega

lemma packed (h : DET G S) : ((low G S : Finset V) : Set V).PairwiseDisjoint (B G S) := by
  intro u hu v hv ne
  apply Finset.disjoint_left.mpr
  intro a ha hb
  have eu := low_eq (G := G) (S := S) hu
  have ev := low_eq (G := G) (S := S) hv
  have du := shared ha hb
  have dv := shared hb ha
  unfold x at eu ev
  by_cases su : u ∈ S <;> by_cases sv : v ∈ S <;> simp only [su, sv, ite_true, ite_false] at eu ev
  · apply h.inside u su v sv ne
    apply Subset.antisymm
    · exact sdiff_eq_empty_iff_subset.mp (card_eq_zero.mp (by omega))
    · exact sdiff_eq_empty_iff_subset.mp (card_eq_zero.mp (by omega))
  · rcases h.cross u su v sv with bad | bad
    · omega
    · exact bad (sdiff_eq_empty_iff_subset.mp (card_eq_zero.mp (by omega)))
  · rcases h.cross v sv u su with bad | bad
    · omega
    · exact bad (sdiff_eq_empty_iff_subset.mp (card_eq_zero.mp (by omega)))
  · have := h.outside u su v sv ne
    omega

/-- Counting disjoint traces gives 2(P+r) ≤ s+r. -/
lemma packing (h : DET G S) :
    2*(low G S).card ≤ S.card + (S ∩ low G S).card := by
  have sub : (low G S).biUnion (B G S) ⊆ S := by
    intro a ha
    obtain ⟨v, _, hv⟩ := mem_biUnion.mp ha
    exact (mem_filter.mp hv).1
  have bound := card_le_card sub
  rw [card_biUnion (packed h)] at bound
  have e := sum_const_nat (s := low G S) (f := x G S) (m := 2) (fun _ hv => low_eq hv)
  unfold x at e
  rw [sum_add_distrib, ← card_filter, filter_mem_eq_inter, inter_comm] at e
  omega

lemma deficit (h : DET G S) : 3 * Fintype.card V ≤ (∑ v, x G S v) + (low G S).card := by
  have pt (v : V) (_ : v ∈ univ) : 3 ≤ x G S v + if v ∈ low G S then 1 else 0 := by
    have := h.cover v
    simp [low]
    split <;> omega
  have b := sum_le_sum pt
  rw [sum_add_distrib, ← card_filter, filter_mem_eq_inter, univ_inter] at b
  simpa [Nat.mul_comm] using b

theorem det_slack (hd : G.maxDegree ≤ d) (h : DET G S) :
    2*(3*Fintype.card V) + (S \ low G S).card ≤ 2*((d+2)*S.card) := by
  have p := packing h
  have i := incidence (S := S) hd
  have b := deficit h
  have c := card_inter_add_card_sdiff S (low G S)
  rw [show (d+2)*S.card = (d+1)*S.card + S.card from Nat.succ_mul _ _]
  omega

theorem det_bound (hd : G.maxDegree ≤ d) (h : DET G S) :
    3*Fintype.card V ≤ (d+2)*S.card := by
  have := det_slack hd h
  omega

/-- When at most two detectors are not leaves, any such detector
has degree two and there must be exactly two non-leaves. -/
lemma few_nonleaves (h : DET G S) (few : (S \ low G S).card ≤ 2)
    (v : V) (hv : v ∈ S \ low G S) :
    (B G S v).card = 2 ∧ (S \ low G S).card = 2 := by
  obtain ⟨sv, nv⟩ := mem_sdiff.mp hv
  have lower : 2 ≤ (B G S v).card := by
    have c := h.cover v
    have ne : x G S v ≠ 2 := fun e => nv (mem_filter.mpr ⟨mem_univ _,e⟩)
    simp only [x, sv, ite_true] at c ne
    omega
  have one : (B G S v ∩ low G S).card ≤ 1 := by
    rw [card_le_one]
    intro a ha b hb
    obtain ⟨aa, al⟩ := mem_inter.mp ha
    obtain ⟨bb, bl⟩ := mem_inter.mp hb
    by_contra ne
    have av : v ∈ B G S a := mem_filter.mpr ⟨sv, (mem_filter.mp aa).2.symm⟩
    have bv : v ∈ B G S b := mem_filter.mpr ⟨sv, (mem_filter.mp bb).2.symm⟩
    exact disjoint_left.mp (packed h al bl ne) av bv
  have sub : B G S v \ low G S ⊆ (S \ low G S).erase v := by
    intro a ha
    obtain ⟨ab, na⟩ := mem_sdiff.mp ha
    obtain ⟨sa, adj⟩ := mem_filter.mp ab
    exact mem_erase.mpr ⟨adj.ne.symm, mem_sdiff.mpr ⟨sa, na⟩⟩
  have other := card_le_card sub
  rw [card_erase_of_mem hv] at other
  have := card_inter_add_card_sdiff (B G S v) (low G S)
  omega

theorem odd_nonleaves (h : DET G S) (odd : S.card % 2 = 1) :
    3 ≤ (S \ low G S).card := by
  by_contra! few
  have deg := few_nonleaves h (by omega)
  have leaves (v) (hv : v ∈ S ∩ low G S) : (B G S v).card = 1 := by
    obtain ⟨sv, lv⟩ := mem_inter.mp hv
    have := low_eq lv
    simp [x, sv] at this
    omega
  obtain ⟨m, eq⟩ := handshaking G S
  rw [← sum_inter_add_sum_sdiff S (low G S), sum_const_nat leaves,
    sum_const_nat (fun v hv => (deg v hv).1)] at eq
  have := card_inter_add_card_sdiff S (low G S)
  by_cases emp : (S \ low G S).card = 0
  · omega
  obtain ⟨v,hv⟩ := card_pos.mp (Nat.pos_of_ne_zero emp)
  have two := (deg v hv).2
  omega

theorem det_odd (hd : G.maxDegree ≤ d) (h : DET G S) (odd : S.card % 2 = 1) :
    3*Fintype.card V + 2 ≤ (d+2)*S.card := by
  have := odd_nonleaves h odd
  have := det_slack hd h
  omega

inductive Kind where
  | red | det | err

def p : Kind → ℕ
  | .red => 2
  | .det | .err => 3

def q (k : Kind) (d : ℕ) := match k with
  | .det => d+2
  | .red | .err => d+1

def s₀ (k : Kind) (d n : ℕ) := (p k * n) ⌈/⌉ (q k d)
def δ₀ (k : Kind) (d n : ℕ) := q k d * s₀ k d n - p k * n

def F (k : Kind) (d n : ℕ) :=
  let s := s₀ k d n
  let δ := δ₀ k d n
  match k with
  | .red => if s % 2 = 1 ∧ δ = 0 then s+1 else s
  | .det => if s % 2 = 1 ∧ δ ≤ 1 then s+1 else s
  | .err => s

lemma ceiling (k : Kind) (d n s : ℕ) :
    s₀ k d n ≤ s ↔ p k * n ≤ q k d * s :=
  ceilDiv_le_iff_le_mul (by cases k <;> simp [q])

theorem red_F (hd : G.maxDegree ≤ d) (h : RED G S) :
    F .red d (Fintype.card V) ≤ S.card := by
  have b := red_bound hd h
  have l := (ceiling .red d (Fintype.card V) S.card).mpr b
  simp only [F]
  split
  · rename_i ex
    by_contra! no
    have e : s₀ .red d (Fintype.card V) = S.card := by omega
    simp only [δ₀, e, p, q] at ex
    have := red_even hd h (by omega)
    omega
  · exact l

theorem det_F (hd : G.maxDegree ≤ d) (h : DET G S) :
    F .det d (Fintype.card V) ≤ S.card := by
  have l := (ceiling .det d (Fintype.card V) S.card).mpr (det_bound hd h)
  simp only [F]
  split
  · rename_i ex
    by_contra! no
    have e : s₀ .det d (Fintype.card V) = S.card := by omega
    simp only [δ₀, e, p, q] at ex
    have := det_odd hd h ex.1
    omega
  · exact l

theorem err_F (hd : G.maxDegree ≤ d) (h : ERR G S) :
    F .err d (Fintype.card V) ≤ S.card :=
  (ceiling .err d (Fintype.card V) S.card).mpr (err_bound hd h)

/-- Theorem 1(a). The argument works even without the restriction d ≥ 3. -/
theorem theorem1a (hd : G.maxDegree ≤ d) (S : Finset V) :
    (RED G S → F .red d (Fintype.card V) ≤ S.card) ∧
    (DET G S → F .det d (Fintype.card V) ≤ S.card) ∧
    (ERR G S → F .err d (Fintype.card V) ≤ S.card) :=
  ⟨red_F hd, det_F hd, err_F hd⟩

end AMR072
