import Mathlib

/-!
# Triple arrays of size `(q + 1) × q ^ 2` from the affine plane `AG(2, q)`

Definitions: A. Gordeev, L.-D. Öhman, *Resolvable triple arrays*, arXiv:2512.08681v2, Definition 2.5, Problems 8.7 and 8.10, Conjecture 9.1.
-/

namespace AffineTripleArray

open Finset

/-! ## The statements -/

section Defs
variable {F : Type*} [Field F]

/-- The parallel classes of `AG(2, F)` are `some m` (slope `m`) and `none` (vertical lines). The line of the class `i` through the point `p`
is given by a number: `b` for the line `y = m x + b` and for the line `x = b`. -/
def lineOf : Option F → F × F → F
  | some m, p => p.2 - m * p.1
  | none, p => p.1

/-- A solution of Problem 8.7 for `AG(2, F)`: (a) no `σ p` has a fixed point; (b) if the line through two different points `p` and `u`
belongs to the class `i`, then `σ p i ≠ σ u i`. -/
def IsSolution (σ : F × F → Equiv.Perm (Option F)) : Prop :=
  (∀ p i, σ p i ≠ i) ∧ ∀ p u i, p ≠ u → lineOf i p = lineOf i u → σ p i ≠ σ u i

/-- The vertices of the hypergraph of Problem 8.10. -/
inductive Vertex (F : Type*)
  | v (i : Option F) (p : F × F)
  | w (i : Option F)

/-- The edges of the hypergraph of Problem 8.10: one for each point, one for each line, and one more. -/
def edges (F : Type*) [Field F] : Set (Set (Vertex F)) :=
  {e | (∃ p, e = {z | ∃ i, z = .v i p}) ∨ (∃ i b, e = {z | (∃ p, lineOf i p = b ∧ z = .v i p) ∨ z = .w i}) ∨ e = {z | ∃ i, z = .w i}}

/-- A solution of Problem 8.10: `part z` is the part of the vertex `z`; the parts are numbered by the parallel classes. -/
def IsPartition (part : Vertex F → Option F) : Prop := ∀ e ∈ edges F, ∀ s, ∃! z, z ∈ e ∧ part z = s

end Defs

section ArrayDefs
variable {ρ κ V : Type*} [Fintype ρ] [Fintype κ] [DecidableEq V]

/-- The set of the symbols in row `i`. -/
def rowSet (T : Matrix ρ κ V) (i : ρ) : Finset V := univ.image fun j => T i j

/-- The set of the symbols in column `j`. -/
def colSet (T : Matrix ρ κ V) (j : κ) : Finset V := univ.image fun i => T i j

/-- A triple array (Definition 2.5): binary, equireplicate, (RC), (RR), (CC). The symbols are the elements of `V`. -/
def IsTripleArray (T : Matrix ρ κ V) : Prop :=
  ((∀ i, Function.Injective fun j => T i j) ∧ ∀ j, Function.Injective fun i => T i j) ∧
  (∃ e, ∀ x, #{p : ρ × κ | T p.1 p.2 = x} = e) ∧
  (∃ l, ∀ i j, #(rowSet T i ∩ colSet T j) = l) ∧
  (∃ l, ∀ i s, i ≠ s → #(rowSet T i ∩ rowSet T s) = l) ∧
  (∃ l, ∀ j t, j ≠ t → #(colSet T j ∩ colSet T t) = l)

end ArrayDefs

/-! ## Even `q ≥ 8` -/

section Even
variable {F : Type*} [Field F] [DecidableEq F]

/-- Formula (1). -/
def tauFun (a x : F) : Option F → Option F
  | none => some x
  | some i => if i = x then none else if x = 0 then some ((a + 1) * i) else if i = 0 then some ((1 + a⁻¹) * x)
      else if x = a * i then some 0 else some (x + i)

theorem tauFun_injective (h2 : (2 : F) = 0) {a : F} (ha : a ≠ 0) (ha1 : a + 1 ≠ 0) (x : F) : Function.Injective (tauFun a x) := by
  have hinv : a * a⁻¹ = 1 := mul_inv_cancel₀ ha
  rintro (_ | i) (_ | j) h <;> simp only [tauFun] at h ⊢ <;> grind

theorem tauFun_ne (h2 : (2 : F) = 0) {a : F} (ha : a ≠ 0) (ha1 : a + 1 ≠ 0) (x i : F) : tauFun a x (some i) ≠ some i := by
  have hinv : a * a⁻¹ = 1 := mul_inv_cancel₀ ha
  simp only [tauFun]; grind

theorem tauFun_eq_none {a x : F} {k : Option F} (h : tauFun a x k = none) : k = some x := by
  rcases k with _ | i <;> simp only [tauFun] at h <;> grind

/-- The value at a fixed `i ≠ 0`, as a function of `x`. -/
theorem tauFun_injective_left (h2 : (2 : F) = 0) {a : F} (ha1 : a + 1 ≠ 0) {i x x' : F} (hi : i ≠ 0)
    (h : tauFun a x (some i) = tauFun a x' (some i)) : x = x' := by
  simp only [tauFun] at h; grind

/-- The marked element at the point `p`; `r` is the square root. -/
def mark (a : F) (r : F → F) (p : F × F) : Option F :=
  if p.1 = 0 then (if p.2 = 0 then none else some (r (p.2 / (a * a + a + 1))))
  else if p.2 = 0 then some 0 else if p.2 = p.1 * p.1 then none else some (p.1 + r p.2)

omit [DecidableEq F] in
theorem eq_of_sq (h2 : (2 : F) = 0) {x y : F} (h : x * x = y * y) : x = y := by
  have h1 : (x - y) * (x - y) = 0 := by linear_combination h + (y * y - x * y) * h2
  exact sub_eq_zero.mp (mul_self_eq_zero.mp h1)

theorem mark_ne (h2 : (2 : F) = 0) {a : F} (hd : a * a + a + 1 ≠ 0) {r : F → F} (hr : ∀ y, r y * r y = y) (p : F × F) :
    mark a r p ≠ some p.1 := by
  obtain ⟨x, y⟩ := p
  have h1 := hr y
  have h3 := hr (y / (a * a + a + 1))
  have h4 : y / (a * a + a + 1) * (a * a + a + 1) = y := div_mul_cancel₀ y hd
  simp only [mark]; grind

theorem mark_injective (h2 : (2 : F) = 0) {a : F} (hd : a * a + a + 1 ≠ 0) {r : F → F} (hr : ∀ y, r y * r y = y) {x y y' : F}
    (h : mark a r (x, y) = mark a r (x, y')) : y = y' := by
  have h1 := hr y
  have h1' := hr y'
  have h3 := hr (y / (a * a + a + 1))
  have h3' := hr (y' / (a * a + a + 1))
  have h4 : y / (a * a + a + 1) * (a * a + a + 1) = y := div_mul_cancel₀ y hd
  have h4' : y' / (a * a + a + 1) * (a * a + a + 1) = y' := div_mul_cancel₀ y' hd
  have h5 := @eq_of_sq F _ h2 (r y) x
  have h5' := @eq_of_sq F _ h2 (r y') x
  simp only [mark] at h; grind

theorem mark_zero (h2 : (2 : F) = 0) {a : F} (hd : a * a + a + 1 ≠ 0) {r : F → F} (hr : ∀ y, r y * r y = y) (x y : F) :
    mark a r (x, y) = some 0 ↔ x ≠ 0 ∧ y = 0 := by
  have h1 := hr y
  have h3 := hr (y / (a * a + a + 1))
  have h4 : y / (a * a + a + 1) * (a * a + a + 1) = y := div_mul_cancel₀ y hd
  simp only [mark]; grind

theorem mark_some (h2 : (2 : F) = 0) {a : F} (hd : a * a + a + 1 ≠ 0) {r : F → F} (hr : ∀ y, r y * r y = y) {i : F} (hi : i ≠ 0)
    (x y : F) : mark a r (x, y) = some i ↔
      (x = 0 ∧ y = (a * a + a + 1) * (i * i)) ∨ (x ≠ 0 ∧ y ≠ 0 ∧ y = x * x + i * i) := by
  have h1 := hr y
  have h3 := hr (y / (a * a + a + 1))
  have h4 : y / (a * a + a + 1) * (a * a + a + 1) = y := div_mul_cancel₀ y hd
  have h5 := @eq_of_sq F _ h2 (r y) (x + i)
  have h6 := @eq_of_sq F _ h2 (r (y / (a * a + a + 1))) i
  have h7 : a * a + a + 1 ≠ 0 := hd
  have h8 : y = (a * a + a + 1) * (i * i) → y / (a * a + a + 1) = i * i := fun h => by rw [h, mul_div_cancel_left₀ _ hd]
  have h9 : i * i ≠ 0 := mul_ne_zero hi hi
  simp only [mark]
  constructor
  · intro h; grind
  · rintro (⟨h10, h11⟩ | ⟨h10, h11, h12⟩)
    · have h13 : y ≠ 0 := by rw [h11]; exact mul_ne_zero hd h9
      rw [if_pos h10, if_neg h13, h6 (h3.trans (h8 h11))]
    · have h13 : y ≠ x * x := by intro h; exact h9 (by linear_combination h - h12)
      have h14 : r y = x + i := h5 (by rw [h1, h12]; linear_combination (-(x * i)) * h2)
      rw [if_neg h10, if_neg h11, if_neg h13, h14]
      congr 1; linear_combination x * h2

/-- If `p` marks `i`, `u` does not, and both are on a line of the class `i`, then `σ p i ≠ σ u i`. -/
theorem mark_transfer (h2 : (2 : F) = 0) {a : F} (ha1 : a + 1 ≠ 0) (hd : a * a + a + 1 ≠ 0) {r : F → F}
    (hr : ∀ y, r y * r y = y) {i : F} (hi : i ≠ 0) {x y x' y' : F} (hl : y - i * x = y' - i * x') (hp : mark a r (x, y) = some i)
    (h : some x = tauFun a x' (some i)) : mark a r (x', y') = some i := by
  rw [mark_some h2 hd hr hi] at hp ⊢
  have hy' : y' = y - i * x + i * x' := by linear_combination -hl
  have h9 : i * i ≠ 0 := mul_ne_zero hi hi
  simp only [tauFun] at h
  split_ifs at h with h3 h4 h5
  · simp only [Option.some.injEq] at h
    have hx : x ≠ 0 := by rw [h]; exact mul_ne_zero ha1 hi
    rcases hp with ⟨h6, -⟩ | ⟨-, -, h6⟩
    · exact absurd h6 hx
    · left
      refine ⟨h4, ?_⟩
      rw [hy', h6, h4, h]; linear_combination (0 : F) * h2
  · simp only [Option.some.injEq] at h
    rcases hp with ⟨-, h6⟩ | ⟨h6, -⟩
    · right
      have h7 : y' = x' * x' + i * i := by rw [hy', h6, h, h5]; linear_combination (a * i * i) * h2
      have h8 : y' = ((a + 1) * (a + 1)) * (i * i) := by rw [h7, h5]; linear_combination (-(a * i * i)) * h2
      exact ⟨h4, by rw [h8]; exact mul_ne_zero (mul_ne_zero ha1 ha1) h9, h7⟩
    · exact absurd h h6
  · simp only [Option.some.injEq] at h
    have hx : x ≠ 0 := by
      intro h0; exact h3 (by linear_combination h0 - h - x' * h2)
    rcases hp with ⟨h6, -⟩ | ⟨-, -, h6⟩
    · exact absurd h6 hx
    · right
      have h7 : y' = x' * x' + i * i := by rw [hy', h6, h]; linear_combination (x' * i) * h2
      have h8 : y' = x * x := by rw [h7, h]; linear_combination (-(x' * i)) * h2
      exact ⟨h4, by rw [h8]; exact mul_ne_zero hx hx, h7⟩

/-- Theorem 1 for even `q`, if a suitable `a` exists (Section 2). -/
theorem even_solution [Finite F] (h2 : (2 : F) = 0) {a : F} (ha : a ≠ 0) (ha1 : a + 1 ≠ 0) (hd : a * a + a + 1 ≠ 0) :
    ∃ σ : F × F → Equiv.Perm (Option F), IsSolution σ := by
  have hsur : Function.Surjective fun x : F => x * x := Finite.surjective_of_injective fun x y h => eq_of_sq h2 h
  choose r hr using hsur
  replace hr : ∀ y, r y * r y = y := hr
  let τ : F → Equiv.Perm (Option F) := fun x =>
    Equiv.ofBijective (tauFun a x) (Finite.injective_iff_bijective.mp (tauFun_injective h2 ha ha1 x))
  have hτ : ∀ x k, τ x k = tauFun a x k := fun _ _ => rfl
  let σ : F × F → Equiv.Perm (Option F) := fun p => (Equiv.swap none (mark a r p)).trans (τ p.1)
  have hnone : ∀ p, σ p none = tauFun a p.1 (mark a r p) := fun p => by
    change τ p.1 (Equiv.swap none (mark a r p) none) = _
    rw [Equiv.swap_apply_left, hτ]
  have hyes : ∀ p i, mark a r p = some i → σ p (some i) = some p.1 := fun p i h => by
    change τ p.1 (Equiv.swap none (mark a r p) (some i)) = _
    rw [h, Equiv.swap_apply_right, hτ]; rfl
  have hno : ∀ p i, mark a r p ≠ some i → σ p (some i) = tauFun a p.1 (some i) := fun p i h => by
    change τ p.1 (Equiv.swap none (mark a r p) (some i)) = _
    rw [Equiv.swap_apply_of_ne_of_ne (by simp) (Ne.symm h), hτ]
  refine ⟨σ, ?_, ?_⟩
  · rintro p (_ | i) h
    · rw [hnone] at h
      exact mark_ne h2 hd hr p (tauFun_eq_none h)
    · by_cases hm : mark a r p = some i
      · rw [hyes p i hm] at h
        exact mark_ne h2 hd hr p (hm.trans h.symm)
      · rw [hno p i hm] at h
        exact tauFun_ne h2 ha ha1 _ _ h
  · rintro ⟨x, y⟩ ⟨x', y'⟩ i hne hl h
    apply hne
    rcases i with _ | i
    · change x = x' at hl
      subst hl
      rw [hnone, hnone] at h
      rw [mark_injective h2 hd hr (tauFun_injective h2 ha ha1 _ h)]
    change y - i * x = y' - i * x' at hl
    suffices hx : x = x' by
      subst hx
      rw [sub_left_inj.mp hl]
    by_cases hi : i = 0
    · subst hi
      have hy : y = y' := by linear_combination hl
      subst hy
      have hinv : a * a⁻¹ = 1 := mul_inv_cancel₀ ha
      have hm := mark_zero h2 hd hr x y
      have hm' := mark_zero h2 hd hr x' y
      by_cases h3 : mark a r (x, y) = some 0 <;> by_cases h4 : mark a r (x', y) = some 0
      · rw [hyes _ _ h3, hyes _ _ h4] at h
        exact Option.some.inj h
      · rw [hyes _ _ h3, hno _ _ h4] at h
        simp only [tauFun] at h; grind
      · rw [hno _ _ h3, hyes _ _ h4] at h
        simp only [tauFun] at h; grind
      · rw [hno _ _ h3, hno _ _ h4] at h
        simp only [tauFun] at h; grind
    · by_cases h3 : mark a r (x, y) = some i <;> by_cases h4 : mark a r (x', y') = some i
      · rw [hyes _ _ h3, hyes _ _ h4] at h
        exact Option.some.inj h
      · rw [hyes _ _ h3, hno _ _ h4] at h
        exact absurd (mark_transfer h2 ha1 hd hr hi hl h3 h) h4
      · rw [hno _ _ h3, hyes _ _ h4] at h
        exact absurd (mark_transfer h2 ha1 hd hr hi hl.symm h4 h.symm) h3
      · rw [hno _ _ h3, hno _ _ h4] at h
        exact tauFun_injective_left h2 ha1 hi h

/-- A suitable `a` exists if `q > 4`. -/
theorem exists_a [Fintype F] (h2 : (2 : F) = 0) (h4 : 4 < Fintype.card F) : ∃ a : F, a ≠ 0 ∧ a + 1 ≠ 0 ∧ a * a + a + 1 ≠ 0 := by
  by_cases hw : ∃ w : F, w * w + w + 1 = 0
  · obtain ⟨w, hw⟩ := hw
    have hcard : #({0, 1, w, w + 1} : Finset F) < Fintype.card F := lt_of_le_of_lt Finset.card_le_four h4
    obtain ⟨a, ha⟩ : ∃ a, a ∉ ({0, 1, w, w + 1} : Finset F) := by
      by_contra hcon
      push Not at hcon
      rw [Finset.eq_univ_iff_forall.mpr hcon, Finset.card_univ] at hcard
      exact lt_irrefl _ hcard
    simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at ha
    obtain ⟨h5, h6, h7, h8⟩ := ha
    refine ⟨a, h5, fun h => h6 (by linear_combination h - h2), fun h => ?_⟩
    have h9 : (a - w) * (a - (w + 1)) = 0 := by linear_combination h + hw - (a * w + a + 1) * h2
    rcases mul_eq_zero.mp h9 with h10 | h10
    · exact h7 (sub_eq_zero.mp h10)
    · exact h8 (sub_eq_zero.mp h10)
  · push Not at hw
    obtain ⟨a, ha⟩ : ∃ a, a ∉ ({0, 1} : Finset F) := by
      by_contra hcon
      push Not at hcon
      have h5 : #({0, 1} : Finset F) = Fintype.card F := by rw [Finset.eq_univ_iff_forall.mpr hcon, Finset.card_univ]
      have h6 : #({0, 1} : Finset F) ≤ 2 := Finset.card_le_two
      omega
    simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at ha
    exact ⟨a, ha.1, fun h => ha.2 (by linear_combination h - h2), hw a⟩

end Even

/-! ## `q = 4` -/

section Four

/-- The table of Section 3, images of `0, 1, 2, 3`; `2` and `3` stand for `ω` and `ω + 1`. -/
def tabA : Fin 4 → Fin 4 → Fin 4 → Option (Fin 4) := ![
  ![![none, some 3, some 1, some 2], ![none, some 3, some 1, some 0], ![none, some 3, some 0, some 2], ![none, some 0, some 1, some 2]],
  ![![some 3, none, some 1, some 0], ![some 2, none, some 3, some 0], ![some 2, none, some 0, some 1], ![some 2, none, some 3, some 1]],
  ![![some 1, some 0, none, some 2], ![some 3, some 2, none, some 0], ![some 3, some 2, none, some 1], ![some 3, some 0, none, some 1]],
  ![![some 2, some 3, some 0, none], ![some 1, some 2, some 3, none], ![some 1, some 2, some 0, none], ![some 1, some 0, some 3, none]]]

/-- The table of Section 3, images of `∞`. -/
def tabB : Fin 4 → Fin 4 → Option (Fin 4) := ![![some 0, some 2, some 1, some 3], ![some 2, some 1, some 3, some 0], ![some 3, some 1, some 0, some 2], ![some 1, some 0, some 3, some 2]]

/-- The table of Section 3. -/
def tab (x y : Fin 4) : Option (Fin 4) → Option (Fin 4)
  | none => tabB x y
  | some i => tabA x y i

/-- Addition of the field with four elements. -/
def add4 : Fin 4 → Fin 4 → Fin 4 := ![![0, 1, 2, 3], ![1, 0, 3, 2], ![2, 3, 0, 1], ![3, 2, 1, 0]]

/-- Multiplication of the field with four elements. -/
def mul4 : Fin 4 → Fin 4 → Fin 4 := ![![0, 0, 0, 0], ![0, 1, 2, 3], ![0, 2, 3, 1], ![0, 3, 1, 2]]

theorem tab_injective : ∀ x y, Function.Injective (tab x y) := by decide +kernel

theorem tab_ne : ∀ x y i, tab x y i ≠ i := by decide +kernel

theorem tab_none : ∀ x y y', tab x y none = tab x y' none → y = y' := by decide +kernel

theorem tab_some : ∀ i x y x' y' : Fin 4, add4 y (mul4 i x) = add4 y' (mul4 i x') → tab x y (some i) = tab x' y' (some i) →
    x = x' ∧ y = y' := by decide +kernel

/-- Theorem 1 for `q = 4` (Section 3). -/
theorem four_solution {F : Type*} [Field F] [Fintype F] [DecidableEq F] (h2 : (2 : F) = 0) (h4 : Fintype.card F = 4) :
    ∃ σ : F × F → Equiv.Perm (Option F), IsSolution σ := by
  obtain ⟨w, hw⟩ : ∃ w, w ∉ ({0, 1} : Finset F) := by
    by_contra hcon
    push Not at hcon
    have h5 : #({0, 1} : Finset F) = Fintype.card F := by rw [Finset.eq_univ_iff_forall.mpr hcon, Finset.card_univ]
    have h6 : #({0, 1} : Finset F) ≤ 2 := Finset.card_le_two
    omega
  simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hw
  obtain ⟨hw0, hw1⟩ := hw
  have hw3 : w * w + w + 1 = 0 := by
    have h5 := FiniteField.pow_card_sub_one_eq_one w hw0
    rw [h4] at h5
    have h6 : (w - 1) * (w * w + w + 1) = 0 := by linear_combination h5
    exact (mul_eq_zero.mp h6).resolve_left (sub_ne_zero.mpr hw1)
  let e0 : Fin 4 → F := ![0, 1, w, w + 1]
  have hinj : Function.Injective e0 := by
    have h01 : (0 : F) ≠ 1 := zero_ne_one
    have h5 : w + 1 ≠ 0 := fun h => hw1 (by linear_combination h - h2)
    intro i j h
    fin_cases i <;> fin_cases j <;> simp [e0] at h ⊢ <;> grind
  let e : Fin 4 ≃ F := Equiv.ofBijective e0 ((Fintype.bijective_iff_injective_and_card e0).mpr ⟨hinj, by simp [h4]⟩)
  have he : ∀ i, e i = e0 i := fun _ => rfl
  have hadd : ∀ i j, e (add4 i j) = e i + e j := by
    intro i j
    simp only [he]
    fin_cases i <;> fin_cases j <;> simp [e0, add4] <;> grind
  have hmul : ∀ i j, e (mul4 i j) = e i * e j := by
    intro i j
    simp only [he]
    fin_cases i <;> fin_cases j <;> simp [e0, mul4] <;> grind
  let P : Fin 4 → Fin 4 → Equiv.Perm (Option (Fin 4)) := fun x y =>
    Equiv.ofBijective (tab x y) (Finite.injective_iff_bijective.mp (tab_injective x y))
  let E : Option (Fin 4) ≃ Option F := Equiv.optionCongr e
  let σ : F × F → Equiv.Perm (Option F) := fun p => (E.symm.trans (P (e.symm p.1) (e.symm p.2))).trans E
  have hσ : ∀ x y i, σ (e x, e y) (E i) = E (tab x y i) := fun x y i => by
    change E (tab (e.symm (e x)) (e.symm (e y)) (E.symm (E i))) = _
    simp only [Equiv.symm_apply_apply]
  refine ⟨σ, ?_, ?_⟩
  · rintro ⟨x, y⟩ i
    obtain ⟨x, rfl⟩ := e.surjective x
    obtain ⟨y, rfl⟩ := e.surjective y
    obtain ⟨i, rfl⟩ := E.surjective i
    rw [hσ]
    exact fun h => tab_ne x y i (E.injective h)
  · rintro ⟨x, y⟩ ⟨x', y'⟩ i hne hl h
    obtain ⟨x, rfl⟩ := e.surjective x
    obtain ⟨y, rfl⟩ := e.surjective y
    obtain ⟨x', rfl⟩ := e.surjective x'
    obtain ⟨y', rfl⟩ := e.surjective y'
    obtain ⟨i, rfl⟩ := E.surjective i
    rw [hσ, hσ] at h
    replace h := E.injective h
    apply hne
    rcases i with _ | i
    · have hx : x = x' := e.injective hl
      subst hx
      rw [tab_none _ _ _ h]
    · have hl' : e y - e i * e x = e y' - e i * e x' := hl
      have h5 : add4 y (mul4 i x) = add4 y' (mul4 i x') := e.injective (by
        rw [hadd, hadd, hmul, hmul]; linear_combination hl' + (e i * e x - e i * e x') * h2)
      obtain ⟨h6, h7⟩ := tab_some i x y x' y' h5 h
      rw [h6, h7]

end Four

/-! ## Odd `q` -/

section Odd
variable {F : Type*} [Field F] [DecidableEq F]

/-- The formula of Section 4, which is due to Bagchi and Bagchi. -/
def oddFun (p : F × F) : Option F → Option F
  | some m => if m = -2 * p.1 then none else if m = -(p.1 * p.1 + p.2) then some (-2 * p.1) else some (2 * (m + p.1))
  | none => some (-2 * (p.1 * p.1 - p.1 + p.2))

/-- Theorem 1 for odd `q` (Section 4). -/
theorem odd_solution [Finite F] (h2 : (2 : F) ≠ 0) : ∃ σ : F × F → Equiv.Perm (Option F), IsSolution σ := by
  have hinj : ∀ p : F × F, Function.Injective (oddFun p) := by
    rintro ⟨x, y⟩ (_ | i) (_ | j) h <;> simp only [oddFun] at h ⊢
    · grind
    · grind
    · have h3 : 2 * (i + x) = 2 * (j + x) → i = j := fun h4 => add_right_cancel (mul_left_cancel₀ h2 h4)
      grind
  refine ⟨fun p => Equiv.ofBijective (oddFun p) (Finite.injective_iff_bijective.mp (hinj p)), ?_, ?_⟩
  · rintro ⟨x, y⟩ (_ | i) h <;> simp only [Equiv.ofBijective_apply, oddFun] at h <;> grind
  · rintro ⟨x, y⟩ ⟨x', y'⟩ (_ | i) hne hl h <;> simp only [Equiv.ofBijective_apply, oddFun] at h <;> simp only [lineOf] at hl <;>
      apply hne
    · subst hl
      have h3 : 2 * (y - y') = 0 := by linear_combination -(Option.some.inj h)
      rw [sub_eq_zero.mp ((mul_eq_zero.mp h3).resolve_left h2)]
    · suffices hx : x = x' by
        subst hx
        rw [sub_left_inj.mp hl]
      grind

end Odd

/-! ## Theorem 1 -/

/-- **Theorem 1.** Problem 8.7 has a solution for the affine plane over every finite field with more than two elements. -/
theorem theorem_1 (F : Type*) [Field F] [Fintype F] (hq : 2 < Fintype.card F) :
    ∃ σ : F × F → Equiv.Perm (Option F), IsSolution σ := by
  classical
  by_cases h2 : (2 : F) = 0
  · have hchar : ringChar F = 2 := CharP.ringChar_of_prime_eq_zero Nat.prime_two (by exact_mod_cast h2)
    have : CharP F 2 := ringChar.of_eq hchar
    obtain ⟨n, -, hn⟩ := FiniteField.card F 2
    by_cases h4 : Fintype.card F = 4
    · exact four_solution h2 h4
    · have h5 : 4 < Fintype.card F := by
        by_contra hcon
        have h6 : Fintype.card F = 3 := by omega
        have h7 : (2 : ℕ) ∣ 2 ^ (n : ℕ) := dvd_pow_self 2 n.ne_zero
        omega
      obtain ⟨a, ha, ha1, hd⟩ := exists_a h2 h5
      exact even_solution h2 ha ha1 hd
  · exact odd_solution h2

/-! ## Lines and points; the hypergraph (Section 5) -/

section Points
variable {F : Type*} [Field F]

/-- The points of the line `b` of the class `i`. -/
def point : Option F → F → F → F × F
  | some m, b, t => (t, m * t + b)
  | none, b, t => (b, t)

theorem lineOf_point (i : Option F) (b t : F) : lineOf i (point i b t) = b := by
  rcases i with _ | m <;> simp [lineOf, point]

theorem point_injective (i : Option F) (b : F) : Function.Injective (point i b) := by
  rcases i with _ | m <;> intro t u h <;> simp [point] at h
  · exact h
  · exact h.1

theorem exists_point (i : Option F) (p : F × F) : ∃ t, point i (lineOf i p) t = p := by
  rcases i with _ | m
  · exact ⟨p.2, rfl⟩
  · exact ⟨p.1, by simp [lineOf, point]⟩

/-- Two different points are on a common line of exactly one class. -/
theorem exists_class {p u : F × F} (hpu : p ≠ u) : ∃ j, ∀ i, lineOf i p = lineOf i u ↔ i = j := by
  classical
  obtain ⟨x, y⟩ := p
  obtain ⟨x', y'⟩ := u
  by_cases hx : x = x'
  · subst hx
    refine ⟨none, fun i => ?_⟩
    rcases i with _ | m
    · simp [lineOf]
    · simp only [lineOf, sub_left_inj, reduceCtorEq, iff_false]
      intro hy; exact hpu (by rw [hy])
  · have hx' : x - x' ≠ 0 := sub_ne_zero.mpr hx
    refine ⟨some ((y - y') / (x - x')), fun i => ?_⟩
    rcases i with _ | m
    · simp [lineOf, hx]
    · simp only [lineOf, Option.some.injEq, eq_div_iff hx']
      constructor <;> intro h3 <;> linear_combination -h3

/-- On a line of the class `i`, every `s ≠ i` is the value of `σ p i` for a point `p` of the line. -/
theorem IsSolution.exists_eq [Finite F] {σ : F × F → Equiv.Perm (Option F)} (h : IsSolution σ) (i : Option F) (b : F) {s : Option F}
    (hs : s ≠ i) : ∃ p, lineOf i p = b ∧ σ p i = s := by
  classical
  have := Fintype.ofFinite F
  let f : F → Option F := fun t => σ (point i b t) i
  have hf : Function.Injective f := fun t u htu => by
    by_contra hne
    exact h.2 _ _ i (fun h' => hne (point_injective i b h')) (by rw [lineOf_point, lineOf_point]) htu
  have h1 : univ.image f = univ.erase i := by
    apply Finset.eq_of_subset_of_card_le
    · intro z hz
      obtain ⟨t, -, rfl⟩ := Finset.mem_image.mp hz
      exact Finset.mem_erase.mpr ⟨h.1 _ _, Finset.mem_univ _⟩
    · rw [Finset.card_image_of_injective _ hf, Finset.card_erase_of_mem (Finset.mem_univ _)]
      simp
  have h2 : s ∈ univ.image f := by rw [h1]; exact Finset.mem_erase.mpr ⟨hs, Finset.mem_univ _⟩
  obtain ⟨t, -, ht⟩ := Finset.mem_image.mp h2
  exact ⟨point i b t, lineOf_point i b t, ht⟩

/-- The solution of Problem 8.10 given by a solution of Problem 8.7. -/
theorem IsSolution.partition [Finite F] {σ : F × F → Equiv.Perm (Option F)} (h : IsSolution σ) :
    ∃ part : Vertex F → Option F, IsPartition part := by
  refine ⟨fun z => match z with | .v i p => σ p i | .w i => i, ?_⟩
  rintro e (⟨p, rfl⟩ | ⟨i, b, rfl⟩ | rfl) s
  · refine ⟨.v ((σ p).symm s) p, ⟨⟨_, rfl⟩, (σ p).apply_symm_apply s⟩, ?_⟩
    rintro z ⟨⟨i, rfl⟩, hz⟩
    have hz' : σ p i = s := hz
    rw [← hz', Equiv.symm_apply_apply]
  · by_cases hs : s = i
    · subst hs
      refine ⟨.w s, ⟨Or.inr rfl, rfl⟩, ?_⟩
      rintro z ⟨⟨p, -, rfl⟩ | rfl, hz⟩
      · exact absurd hz (h.1 p s)
      · rfl
    · obtain ⟨p, hp, hps⟩ := h.exists_eq i b hs
      refine ⟨.v i p, ⟨Or.inl ⟨p, hp, rfl⟩, hps⟩, ?_⟩
      rintro z ⟨⟨u, hu, rfl⟩ | rfl, hz⟩
      · have hz' : σ u i = s := hz
        by_contra hne
        exact h.2 u p i (fun h' => hne (by rw [h'])) (hu.trans hp.symm) (hz'.trans hps.symm)
      · exact absurd hz.symm hs
  · refine ⟨.w s, ⟨⟨s, rfl⟩, rfl⟩, ?_⟩
    rintro z ⟨⟨i, rfl⟩, hz⟩
    have hz' : i = s := hz
    rw [hz']

end Points

/-- A control of the definition: for the field with two elements there is no solution (Corollary 8.9 of the source). -/
theorem no_solution_two : ¬ ∃ σ : ZMod 2 × ZMod 2 → Equiv.Perm (Option (ZMod 2)), IsSolution σ := by
  rintro ⟨σ, h⟩
  let f : ZMod 2 × ZMod 2 → {e : Equiv.Perm (Option (ZMod 2)) // ∀ i, e i ≠ i} := fun p => ⟨σ p, h.1 p⟩
  have hf : Function.Injective f := fun p u hpu => by
    by_contra hne
    obtain ⟨j, hj⟩ := exists_class hne
    exact h.2 p u j hne ((hj j).mpr rfl) (by rw [show σ p = σ u from Subtype.ext_iff.mp hpu])
  have h1 := Fintype.card_le_of_injective f hf
  have h2 : Fintype.card {e : Equiv.Perm (Option (ZMod 2)) // ∀ i, e i ≠ i} = 2 := by decide +kernel
  rw [h2] at h1
  revert h1; decide

/-! ## The triple array (Section 5) -/

section Array
variable {F : Type*} [Field F] [Fintype F] [DecidableEq F]

/-- The line of the class `i` through `p` is in row `σ p i` of column `p`. A line is a pair of its class and its number. -/
def array (σ : F × F → Equiv.Perm (Option F)) : Matrix (Option F) (F × F) (Option F × F) :=
  fun s p => ((σ p).symm s, lineOf ((σ p).symm s) p)

theorem mem_rowSet {σ : F × F → Equiv.Perm (Option F)} (h : IsSolution σ) (s : Option F) (l : Option F × F) :
    l ∈ rowSet (array σ) s ↔ l.1 ≠ s := by
  obtain ⟨i, b⟩ := l
  simp only [rowSet, array, Finset.mem_image, Finset.mem_univ, true_and, Prod.mk.injEq]
  constructor
  · rintro ⟨p, h1, -⟩ h2
    rw [Equiv.symm_apply_eq] at h1
    exact h.1 p i (h1.symm.trans h2.symm)
  · intro hs
    obtain ⟨p, h1, h2⟩ := h.exists_eq i b (Ne.symm hs)
    have h3 : (σ p).symm s = i := by rw [Equiv.symm_apply_eq]; exact h2.symm
    exact ⟨p, h3, by rw [h3]; exact h1⟩

theorem mem_colSet (σ : F × F → Equiv.Perm (Option F)) (p : F × F) (l : Option F × F) :
    l ∈ colSet (array σ) p ↔ lineOf l.1 p = l.2 := by
  obtain ⟨i, b⟩ := l
  simp only [colSet, array, Finset.mem_image, Finset.mem_univ, true_and, Prod.mk.injEq]
  constructor
  · rintro ⟨s, h1, h2⟩
    rw [h1] at h2; exact h2
  · intro h
    exact ⟨σ p i, by simp, by simpa using h⟩

theorem array_isTripleArray {σ : F × F → Equiv.Perm (Option F)} (h : IsSolution σ) : IsTripleArray (array σ) := by
  refine ⟨⟨fun s p u hpu => ?_, fun p s t hst => ?_⟩, ⟨Fintype.card F, ?_⟩, ⟨Fintype.card F, fun s p => ?_⟩,
    ⟨(Fintype.card F - 1) * Fintype.card F, fun s t hst => ?_⟩, ⟨1, fun p u hpu => ?_⟩⟩
  · simp only [array, Prod.mk.injEq] at hpu
    obtain ⟨h1, h2⟩ := hpu
    by_contra hne
    rw [← h1] at h2
    refine h.2 p u _ hne h2 ?_
    rw [Equiv.apply_symm_apply, h1, Equiv.apply_symm_apply]
  · simp only [array, Prod.mk.injEq] at hst
    exact (σ p).symm.injective hst.1
  · rintro ⟨i, b⟩
    rw [← Finset.card_univ (α := F)]
    symm
    refine Finset.card_bij (fun t _ => (σ (point i b t) i, point i b t)) ?_ ?_ ?_
    · intro t _
      simp [array, lineOf_point]
    · intro t _ u _ htu
      exact point_injective i b (Prod.ext_iff.mp htu).2
    · rintro ⟨s, p⟩ hp
      simp only [array, Finset.mem_filter, Finset.mem_univ, true_and, Prod.mk.injEq] at hp
      obtain ⟨h1, h2⟩ := hp
      rw [h1] at h2
      obtain ⟨t, ht⟩ := exists_point i p
      rw [h2] at ht
      refine ⟨t, Finset.mem_univ _, ?_⟩
      rw [ht]
      rw [Equiv.symm_apply_eq] at h1
      rw [h1]
  · have h1 : rowSet (array σ) s ∩ colSet (array σ) p = (univ.erase s).image fun i => (i, lineOf i p) := by
      ext ⟨i, b⟩
      simp only [Finset.mem_inter, mem_rowSet h, mem_colSet, Finset.mem_image, Finset.mem_erase, Finset.mem_univ, and_true,
        Prod.mk.injEq]
      constructor
      · rintro ⟨h1, h2⟩
        exact ⟨i, h1, rfl, h2⟩
      · rintro ⟨j, h1, rfl, h2⟩
        exact ⟨h1, h2⟩
    rw [h1, Finset.card_image_of_injective _ (fun i j hij => (Prod.ext_iff.mp hij).1), Finset.card_erase_of_mem (Finset.mem_univ _)]
    simp
  · have h1 : rowSet (array σ) s ∩ rowSet (array σ) t = ((univ.erase s).erase t) ×ˢ univ := by
      ext ⟨i, b⟩
      simp only [Finset.mem_inter, mem_rowSet h, Finset.mem_product, Finset.mem_erase, Finset.mem_univ, and_true]
      exact and_comm
    rw [h1, Finset.card_product, Finset.card_erase_of_mem (by simp [hst.symm]), Finset.card_erase_of_mem (Finset.mem_univ _)]
    simp
  · obtain ⟨x, y⟩ := p
    obtain ⟨x', y'⟩ := u
    obtain ⟨j, hj⟩ := exists_class hpu
    rw [Finset.card_eq_one]
    refine ⟨(j, lineOf j (x, y)), ?_⟩
    ext ⟨i, b⟩
    simp only [Finset.mem_inter, mem_colSet, Finset.mem_singleton, Prod.mk.injEq]
    constructor
    · rintro ⟨h1, h2⟩
      have h3 := (hj i).mp (h1.trans h2.symm)
      subst h3
      exact ⟨rfl, h1.symm⟩
    · rintro ⟨rfl, h1⟩
      exact ⟨h1.symm, ((hj i).mpr rfl).symm.trans h1.symm⟩

end Array

/-- Rows, columns and symbols of a triple array can be renamed. -/
theorem IsTripleArray.rename {ρ κ V ρ' κ' V' : Type*} [Fintype ρ] [Fintype κ] [DecidableEq V] [Fintype ρ'] [Fintype κ'] [DecidableEq V']
    {T : Matrix ρ κ V} (h : IsTripleArray T) (f : ρ' ≃ ρ) (g : κ' ≃ κ) (k : V ≃ V') :
    IsTripleArray (fun i j => k (T (f i) (g j)) : Matrix ρ' κ' V') := by
  obtain ⟨⟨h1, h2⟩, ⟨e, h3⟩, ⟨l, h4⟩, ⟨m, h5⟩, ⟨n, h6⟩⟩ := h
  have hrow : ∀ i, rowSet (fun i j => k (T (f i) (g j)) : Matrix ρ' κ' V') i = (rowSet T (f i)).image k := fun i => by
    ext x
    simp only [rowSet, Finset.mem_image, Finset.mem_univ, true_and, exists_exists_eq_and]
    exact ⟨fun ⟨j, hj⟩ => ⟨g j, hj⟩, fun ⟨j, hj⟩ => ⟨g.symm j, by simpa using hj⟩⟩
  have hcol : ∀ j, colSet (fun i j => k (T (f i) (g j)) : Matrix ρ' κ' V') j = (colSet T (g j)).image k := fun j => by
    ext x
    simp only [colSet, Finset.mem_image, Finset.mem_univ, true_and, exists_exists_eq_and]
    exact ⟨fun ⟨i, hi⟩ => ⟨f i, hi⟩, fun ⟨i, hi⟩ => ⟨f.symm i, by simpa using hi⟩⟩
  refine ⟨⟨fun i a b hab => ?_, fun j a b hab => ?_⟩, ⟨e, fun x => ?_⟩, ⟨l, fun i j => ?_⟩, ⟨m, fun i s his => ?_⟩, ⟨n, fun j t hjt => ?_⟩⟩
  · exact g.injective (h1 _ (k.injective hab))
  · exact f.injective (h2 _ (k.injective hab))
  · rw [← h3 (k.symm x)]
    refine Finset.card_equiv (f.prodCongr g) fun p => ?_
    simp [Equiv.eq_symm_apply]
  · rw [hrow, hcol, ← Finset.image_inter _ _ k.injective, Finset.card_image_of_injective _ k.injective, h4]
  · rw [hrow, hrow, ← Finset.image_inter _ _ k.injective, Finset.card_image_of_injective _ k.injective, h5 _ _ (f.injective.ne his)]
  · rw [hcol, hcol, ← Finset.image_inter _ _ k.injective, Finset.card_image_of_injective _ k.injective, h6 _ _ (g.injective.ne hjt)]

/-- **Corollary 2**, Problem 8.10: it has a solution for the affine plane over every finite field with more than two elements. -/
theorem corollary_2_hypergraph (F : Type*) [Field F] [Fintype F] (hq : 2 < Fintype.card F) :
    ∃ part : Vertex F → Option F, IsPartition part := by
  obtain ⟨σ, hσ⟩ := theorem_1 F hq
  exact hσ.partition

/-- **Corollary 2**, triple arrays: for every prime power `q > 2` there is a `((q + 1) × q ^ 2, q (q + 1))`-triple array. -/
theorem corollary_2_array (q : ℕ) (hq : IsPrimePow q) (h2 : 2 < q) :
    ∃ T : Matrix (Fin (q + 1)) (Fin (q ^ 2)) (Fin (q * (q + 1))), IsTripleArray T := by
  classical
  obtain ⟨p, n, hp, hn, rfl⟩ := (isPrimePow_nat_iff q).mp hq
  have := Fact.mk hp
  have : Fintype (GaloisField p n) := Fintype.ofFinite _
  have hcard : Fintype.card (GaloisField p n) = p ^ n := by
    rw [← Nat.card_eq_fintype_card]; exact GaloisField.card p n hn.ne'
  obtain ⟨σ, hσ⟩ := theorem_1 (GaloisField p n) (by rw [hcard]; exact h2)
  exact ⟨_, (array_isTripleArray hσ).rename (Fintype.equivOfCardEq (by simp [hcard])) (Fintype.equivOfCardEq (by simp [hcard, sq]))
    (Fintype.equivOfCardEq (by simp [hcard, mul_comm]))⟩

end AffineTripleArray

#print axioms AffineTripleArray.theorem_1
#print axioms AffineTripleArray.corollary_2_hypergraph
#print axioms AffineTripleArray.corollary_2_array
#print axioms AffineTripleArray.array_isTripleArray
#print axioms AffineTripleArray.no_solution_two
