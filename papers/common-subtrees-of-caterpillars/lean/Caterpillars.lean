/-
Common induced subtrees of several caterpillars: Lemma 5, Theorem 2, Proposition 8 (the lower
bound of Theorem 1) and Theorem 3 of AMR-2026-055 (`../paper.md`, the report in the parent
folder; Sections 2, 4 and 5).

* `lemma5`     : agreement on `m ≥ 4` points is the same as an `m`-configuration.
* `kappa_upper`: `κ_k(m) ≤ 2^k (m-3)^(2^(k-1)) + 1` for `m ≥ 5`.
* `prop8`      : `κ_2(m) > (m-1)^2 - 4` for `m ≥ 4` (the grid of Section 4).
* `theorem3`   : `κ_k(m) > N_{2^(k-1)}` for `k ≥ 2`, `m ≥ 4`.
* `forces_sq`, `forces_pow` : the recursion `κ_(k+1)(m) - 1 ≤ (κ_k(m) - 1)^2` behind
  Corollary 4(b), with the theorem of Erdős and Szekeres (`erdos_szekeres`).
* `amr053_theorem1` : Theorem 1 of the companion report AMR-2026-053, which follows from
  `theorem3`.

Correspondence with Sections 1 and 2 of the report:

* the caterpillars `π_1, …, π_k` (linear orders of the same points) : injective position
  functions `π : Fin k → α → ℕ` on a finite type `α`, with `k = K + 1`; the reference order
  `π_k` of the report is `π 0` here.
* the quartet `ab|cd` of a caterpillar (`x_p x_q | x_r x_s` for `p < q < r < s`) : `Q (π i) a b c d`.
* the caterpillars agree on `S` : `Agree π S`, every quartet of distinct points of `S` is the
  same in all of them. This uses the standard fact that a binary tree is determined by its
  quartets, so that two restrictions to `S` are equal iff they have the same quartets.
* type `ε` and the order `x <_ε y` : `lt' π ε x y`, with `ε : Fin K → Bool`.
* `m`-configuration : `Grouped π m S G`, with the groups given by the values of `G`.
* `κ_k(m) ≤ B + 1` : every `k` caterpillars on more than `B` points agree on `m` points;
  `κ_k(m) > N` : there are `k` caterpillars on `N` points that agree on no `m` points.
-/
import Mathlib

open Finset

set_option linter.unusedSectionVars false

namespace Caterpillars

open Classical

/-- The quartet `ab|cd` in the caterpillar whose order is given by the position function `f`:
the two leaves `a, b` are both before or both after the two leaves `c, d`. -/
def Q {α β : Type*} [LT β] (f : α → β) (a b c d : α) : Prop :=
  (f a < f c ∧ f a < f d ∧ f b < f c ∧ f b < f d) ∨ (f c < f a ∧ f c < f b ∧ f d < f a ∧ f d < f b)

/-- The caterpillars with position functions `π i` agree on `S`: every quartet of distinct
leaves of `S` is the same in all of them. -/
def Agree {α : Type*} {k : ℕ} (π : Fin k → α → ℕ) (S : Finset α) : Prop :=
  ∀ i j : Fin k, ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, ∀ d ∈ S,
    a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d → (Q (π i) a b c d ↔ Q (π j) a b c d)

/-! ### Quartets of an order that is monotone in a grouping -/

section QL

variable {α : Type*} (S : Finset α) (g : α → ℤ)

/-- No three elements of `S` have the same value of `g`. -/
def T1 : Prop := ∀ x ∈ S, ∀ y ∈ S, ∀ z ∈ S, x ≠ y → y ≠ z → x ≠ z → g x = g y → g y = g z → False

/-- Two elements with the same value of `g` form the lowest or the highest group. -/
def T2 : Prop := ∀ x ∈ S, ∀ y ∈ S, x ≠ y → g x = g y →
  ∀ w ∈ S, ∀ w' ∈ S, g w < g x → g x < g w' → False

lemma tie_contra (h1 : T1 S g) (h2 : T2 S g) {x y p q : α} (hx : x ∈ S) (hy : y ∈ S)
    (hp : p ∈ S) (hq : q ∈ S) (hxy : x ≠ y) (hpx : p ≠ x) (hpy : p ≠ y) (hqx : q ≠ x)
    (hqy : q ≠ y) (he : g x = g y) (hpl : g p ≤ g x) (hql : g y ≤ g q) : False := by
  rcases lt_or_eq_of_le hpl with hp' | hp'
  · rcases lt_or_eq_of_le hql with hq' | hq'
    · exact h2 x hx y hy hxy he p hp q hq hp' (by rw [he]; exact hq')
    · exact h1 x hx y hy q hq hxy (Ne.symm hqy) (Ne.symm hqx) he hq'
  · exact h1 p hp x hx y hy hpx hxy hpy hp' he

lemma half (f : α → ℕ) (hmono : ∀ a ∈ S, ∀ b ∈ S, g a < g b → f a < f b)
    (h1 : T1 S g) (h2 : T2 S g) {a b c d : α} (ha : a ∈ S) (hb : b ∈ S) (hc : c ∈ S) (hd : d ∈ S)
    (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d) (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d)
    (h : f a < f c ∧ f a < f d ∧ f b < f c ∧ f b < f d) :
    g a < g c ∧ g a < g d ∧ g b < g c ∧ g b < g d := by
  have l1 : g a ≤ g c := le_of_not_gt fun h' => lt_asymm h.1 (hmono c hc a ha h')
  have l2 : g a ≤ g d := le_of_not_gt fun h' => lt_asymm h.2.1 (hmono d hd a ha h')
  have l3 : g b ≤ g c := le_of_not_gt fun h' => lt_asymm h.2.2.1 (hmono c hc b hb h')
  have l4 : g b ≤ g d := le_of_not_gt fun h' => lt_asymm h.2.2.2 (hmono d hd b hb h')
  refine ⟨lt_of_le_of_ne l1 fun e => ?_, lt_of_le_of_ne l2 fun e => ?_,
    lt_of_le_of_ne l3 fun e => ?_, lt_of_le_of_ne l4 fun e => ?_⟩
  · exact tie_contra S g h1 h2 ha hc hb hd hac hab.symm hbc had.symm hcd.symm e (by omega)
      (by omega)
  · exact tie_contra S g h1 h2 ha hd hb hc had hab.symm hbd hac.symm hcd e (by omega) (by omega)
  · exact tie_contra S g h1 h2 hb hc ha hd hbc hab hac hbd.symm hcd.symm e (by omega) (by omega)
  · exact tie_contra S g h1 h2 hb hd ha hc hbd hab had hbc.symm hcd e (by omega) (by omega)

/-- If an order is monotone in the grouping `g`, its quartets on `S` are those of `g`. -/
lemma quartet_iff (f : α → ℕ) (hmono : ∀ a ∈ S, ∀ b ∈ S, g a < g b → f a < f b)
    (h1 : T1 S g) (h2 : T2 S g) {a b c d : α} (ha : a ∈ S) (hb : b ∈ S) (hc : c ∈ S) (hd : d ∈ S)
    (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d) (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d) :
    Q f a b c d ↔ Q g a b c d := by
  constructor
  · rintro (h | h)
    · exact Or.inl (half S g f hmono h1 h2 ha hb hc hd hab hac had hbc hbd hcd h)
    · exact Or.inr (half S g f hmono h1 h2 hc hd ha hb hcd hac.symm hbc.symm had.symm hbd.symm
        hab h)
  · rintro (h | h)
    · exact Or.inl ⟨hmono _ ha _ hc h.1, hmono _ ha _ hd h.2.1, hmono _ hb _ hc h.2.2.1,
        hmono _ hb _ hd h.2.2.2⟩
    · exact Or.inr ⟨hmono _ hc _ ha h.1, hmono _ hc _ hb h.2.1, hmono _ hd _ ha h.2.2.1,
        hmono _ hd _ hb h.2.2.2⟩

lemma T1_neg (h : T1 S g) : T1 S (fun x => -g x) := by
  intro x hx y hy z hz h1 h2 h3 e1 e2
  exact h x hx y hy z hz h1 h2 h3 (by simpa using e1) (by simpa using e2)

lemma T2_neg (h : T2 S g) : T2 S (fun x => -g x) := by
  intro x hx y hy hxy e w hw w' hw' h1 h2
  exact h x hx y hy hxy (by simpa using e) w' hw' w hw (by simp at h2; linarith)
    (by simp at h1; linarith)

lemma Q_neg (a b c d : α) : Q (fun x => -g x) a b c d ↔ Q g a b c d := by
  unfold Q
  simp only [neg_lt_neg_iff]
  tauto

end QL

/-! ### Types of pairs and chains -/

variable {α : Type*} [Fintype α] [DecidableEq α] {K : ℕ} (π : Fin (K + 1) → α → ℕ)

/-- `x <_ε y`: `x` is before `y` in the reference order `π 0`, and for each `i` before or after
it in `π (i+1)` according to `ε i`. -/
def lt' (ε : Fin K → Bool) (x y : α) : Prop :=
  π 0 x < π 0 y ∧ ∀ i : Fin K, if ε i then π i.succ x < π i.succ y else π i.succ y < π i.succ x

variable {π}

lemma lt'_trans {ε : Fin K → Bool} {x y z : α} (h1 : lt' π ε x y) (h2 : lt' π ε y z) :
    lt' π ε x z :=
  ⟨h1.1.trans h2.1, fun i => by
    have a := h1.2 i
    have b := h2.2 i
    split_ifs at a b ⊢ <;> omega⟩

lemma lt'_ne {ε : Fin K → Bool} {x y : α} (h : lt' π ε x y) : x ≠ y := by
  rintro rfl; exact lt_irrefl _ h.1

variable (π)

/-- `Lv ε j x`: there are `u ≠ u'` and a chain `u, u' <_ε c_3 <_ε ⋯ <_ε c_{j+3} = x`. -/
def Lv (ε : Fin K → Bool) : ℕ → α → Prop
  | 0, x => ∃ u u', u ≠ u' ∧ lt' π ε u x ∧ lt' π ε u' x
  | j + 1, x => ∃ w, lt' π ε w x ∧ Lv ε j w

variable {π}

lemma Lv_up {ε : Fin K → Bool} : ∀ (j : ℕ) (w x : α), Lv π ε j w → lt' π ε w x → Lv π ε j x
  | 0, _, _, ⟨u, u', h, h1, h2⟩, hwx => ⟨u, u', h, lt'_trans h1 hwx, lt'_trans h2 hwx⟩
  | _ + 1, _, _, ⟨w', h', hL⟩, hwx => ⟨w', lt'_trans h' hwx, hL⟩

lemma Lv_down {ε : Fin K → Bool} {j : ℕ} {x : α} (h : Lv π ε (j + 1) x) : Lv π ε j x := by
  obtain ⟨w, hw, hL⟩ := h
  exact Lv_up j w x hL hw

lemma filter_range_down (p : ℕ → Prop) (hp : ∀ j, p (j + 1) → p j) :
    ∀ N, (range N).filter p = range #((range N).filter p) := by
  have hall : ∀ N, p N → ∀ j ≤ N, p j := by
    intro N hN j hj
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hj
    induction d with
    | zero => simpa using hN
    | succ d ih => exact ih (hp _ (by simpa [Nat.add_assoc] using hN)) (by omega)
  intro N
  induction N with
  | zero => simp
  | succ N ih =>
    rw [range_add_one, filter_insert]
    by_cases hN : p N
    · rw [if_pos hN]
      have : (range N).filter p = range N :=
        filter_true_of_mem fun j hj => hall N hN j (by simp at hj; omega)
      rw [this, card_insert_of_notMem (by simp), card_range, range_add_one]
    · rw [if_neg hN]; exact ih

variable (π)

/-- The class value: the number of `j < m - 4` with `Lv ε j x`. -/
noncomputable def cv (m : ℕ) (ε : Fin K → Bool) (x : α) : ℕ :=
  #((range (m - 4)).filter (fun j => Lv π ε j x))

variable {π}

lemma cv_le (m : ℕ) (ε : Fin K → Bool) (x : α) : cv π m ε x ≤ m - 4 :=
  (card_filter_le _ _).trans (card_range _).le

lemma Lv_iff {m : ℕ} {ε : Fin K → Bool} {x : α} {j : ℕ} (hj : j < m - 4) :
    Lv π ε j x ↔ j < cv π m ε x := by
  have h := filter_range_down (fun j => Lv π ε j x) (fun j hj => Lv_down hj) (m - 4)
  constructor
  · intro hL
    have : j ∈ (range (m - 4)).filter (fun j => Lv π ε j x) := mem_filter.mpr ⟨mem_range.mpr hj, hL⟩
    rw [h] at this
    exact mem_range.mp this
  · intro hlt
    have : j ∈ range (cv π m ε x) := mem_range.mpr hlt
    unfold cv at this
    rw [← h] at this
    exact (mem_filter.mp this).2

/-! ### From a chain to a set on which the caterpillars agree -/

lemma chain (ε : Fin K → Bool) : ∀ (j : ℕ) (x : α), Lv π ε j x → ∃ (S : Finset α) (g : α → ℤ),
    S.card = j + 3 ∧ x ∈ S ∧ g x = j + 2 ∧ (∀ a ∈ S, 1 ≤ g a ∧ g a ≤ j + 2) ∧
    (∀ a ∈ S, ∀ b ∈ S, g a < g b → lt' π ε a b) ∧
    (∀ a ∈ S, ∀ b ∈ S, a ≠ b → g a = g b → g a = 1) ∧
    (∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, a ≠ b → b ≠ c → a ≠ c → g a = 1 → g b = 1 → g c = 1 → False) ∧
    (∀ a ∈ S, a ≠ x → lt' π ε a x)
  | 0, x, ⟨u, u', huu, hu, hu'⟩ => by
    have hux : u ≠ x := lt'_ne hu
    have hux' : u' ≠ x := lt'_ne hu'
    refine ⟨{u, u', x}, fun z => if z = x then 2 else 1, ?_, by simp, by simp, ?_, ?_, ?_, ?_, ?_⟩
    · rw [card_insert_of_notMem (by simp [huu, hux]), card_insert_of_notMem (by simp [hux']),
        card_singleton]
    · intro a _; dsimp only; split_ifs <;> norm_num
    · intro a ha b hb hlt
      simp only [mem_insert, mem_singleton] at ha hb
      rcases ha with rfl | rfl | rfl <;> rcases hb with rfl | rfl | rfl <;> simp_all
    · intro a ha b hb hab he
      simp only [mem_insert, mem_singleton] at ha hb
      rcases ha with rfl | rfl | rfl <;> rcases hb with rfl | rfl | rfl <;> simp_all
    · intro a ha b hb c hc hab hbc hac h1 h2 h3
      simp only [mem_insert, mem_singleton] at ha hb hc
      rcases ha with rfl | rfl | rfl <;> rcases hb with rfl | rfl | rfl <;>
        rcases hc with rfl | rfl | rfl <;> simp_all
    · intro a ha hax
      simp only [mem_insert, mem_singleton] at ha
      rcases ha with rfl | rfl | rfl
      · exact hu
      · exact hu'
      · exact absurd rfl hax
  | j + 1, x, ⟨w, hwx, hw⟩ => by
    obtain ⟨S, g, hc, hwS, hgw, hrange, hmono, htie, h3, hbelow⟩ := chain ε j w hw
    have hbx' : ∀ a ∈ S, lt' π ε a x := fun a ha => by
      by_cases haw : a = w
      · rw [haw]; exact hwx
      · exact lt'_trans (hbelow a ha haw) hwx
    have hxS : x ∉ S := fun hx => lt'_ne (hbx' x hx) rfl
    have hne : ∀ a ∈ S, a ≠ x := fun a ha hax => hxS (hax ▸ ha)
    set G : α → ℤ := fun z => if z = x then (j : ℤ) + 3 else g z with hG
    have hval : ∀ z ∈ insert x S, (z = x ∧ G z = (j : ℤ) + 3) ∨ (z ∈ S ∧ G z = g z) := by
      intro z hz
      rcases mem_insert.mp hz with h | h
      · left; exact ⟨h, by simp [hG, h]⟩
      · right; exact ⟨h, by simp [hG, hne z h]⟩
    refine ⟨insert x S, G, ?_, mem_insert_self _ _, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · rw [card_insert_of_notMem hxS, hc]
    · simp only [hG, if_pos rfl]; push_cast; ring
    · intro a ha
      rcases hval a ha with ⟨_, ea⟩ | ⟨haS, ea⟩
      · rw [ea]; push_cast; constructor <;> omega
      · rw [ea]; have := hrange a haS; push_cast; constructor <;> omega
    · intro a ha b hb hlt
      rcases hval a ha with ⟨_, ea⟩ | ⟨haS, ea⟩ <;> rcases hval b hb with ⟨hbx, eb⟩ | ⟨hbS, eb⟩
      · omega
      · have := hrange b hbS; omega
      · rw [hbx]; exact hbx' a haS
      · rw [ea, eb] at hlt; exact hmono a haS b hbS hlt
    · intro a ha b hb hab he
      rcases hval a ha with ⟨hax, ea⟩ | ⟨haS, ea⟩ <;> rcases hval b hb with ⟨hbx, eb⟩ | ⟨hbS, eb⟩
      · exact absurd (hax.trans hbx.symm) hab
      · have := hrange b hbS; omega
      · have := hrange a haS; omega
      · rw [ea, eb] at he; rw [ea]; exact htie a haS b hbS hab he
    · intro a ha b hb c hc hab hbc hac e1 e2 e3
      rcases hval a ha with ⟨_, ea⟩ | ⟨haS, ea⟩
      · omega
      rcases hval b hb with ⟨_, eb⟩ | ⟨hbS, eb⟩
      · omega
      rcases hval c hc with ⟨_, ec⟩ | ⟨hcS, ec⟩
      · omega
      exact h3 a haS b hbS c hcS hab hbc hac (ea ▸ e1) (eb ▸ e2) (ec ▸ e3)
    · intro a ha hax
      exact hbx' a ((mem_insert.mp ha).resolve_left hax)

/-- `S` is an `m`-configuration with groups given by the values of `G`: the values lie in
`1, …, m-2`, no three points of `S` share a value, two points share a value only if it is `1`
or `m-2`, and each order `π l` is increasing or decreasing in `G` on `S`. (With `|S| = m` the
groups therefore have sizes `2, 1, …, 1, 2`.) -/
def Grouped {K : ℕ} (π : Fin (K + 1) → α → ℕ) (m : ℕ) (S : Finset α) (G : α → ℤ) : Prop :=
  S.card = m ∧ (∀ a ∈ S, 1 ≤ G a ∧ G a ≤ (m : ℤ) - 2) ∧
    (∀ a ∈ S, ∀ b ∈ S, a ≠ b → G a = G b → G a = 1 ∨ G a = (m : ℤ) - 2) ∧ T1 S G ∧
    ∀ l, (∀ a ∈ S, ∀ b ∈ S, G a < G b → π l a < π l b) ∨
      (∀ a ∈ S, ∀ b ∈ S, G a < G b → π l b < π l a)

/-- The caterpillars agree on an `m`-configuration (the easy half of Lemma 5). -/
lemma agree_of_grouped {m : ℕ} {S : Finset α} {G : α → ℤ} (h : Grouped π m S G) :
    Agree π S := by
  obtain ⟨_, hrange, htie, hT1, hmono⟩ := h
  have hT2 : T2 S G := by
    intro a ha b hb hab e w hw w' hw' h1 h2
    have := hrange w hw
    have := hrange w' hw'
    rcases htie a ha b hb hab e with h | h <;> omega
  have key : ∀ l : Fin (K + 1), ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, ∀ d ∈ S,
      a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d → (Q (π l) a b c d ↔ Q G a b c d) := by
    intro l a ha b hb c hc d hd hab hac had hbc hbd hcd
    rcases hmono l with hm | hm
    · exact quartet_iff S G (π l) hm hT1 hT2 ha hb hc hd hab hac had hbc hbd hcd
    · rw [← Q_neg G]
      exact quartet_iff S (fun z => -G z) (π l)
        (fun a ha b hb h' => hm b hb a ha (by simp at h'; linarith)) (T1_neg S G hT1)
        (T2_neg S G hT2) ha hb hc hd hab hac had hbc hbd hcd
  intro i j a ha b hb c hc d hd hab hac had hbc hbd hcd
  rw [key i a ha b hb c hc d hd hab hac had hbc hbd hcd,
    key j a ha b hb c hc d hd hab hac had hbc hbd hcd]

lemma config {m : ℕ} (hm : 5 ≤ m) {ε : Fin K → Bool} {x y y' : α} (hL : Lv π ε (m - 5) x)
    (hy : lt' π ε x y) (hy' : lt' π ε x y') (hyy : y ≠ y') :
    ∃ (S : Finset α) (G : α → ℤ), Grouped π m S G := by
  obtain ⟨S, g, hc, hxS, hgx, hrange, hmono, htie, h3, hbelow⟩ := chain ε (m - 5) x hL
  have hjm : ((m - 5 : ℕ) : ℤ) = m - 5 := by omega
  rw [hjm] at hgx hrange
  have hby : ∀ a ∈ S, ∀ z, lt' π ε x z → lt' π ε a z := fun a ha z hz => by
    by_cases hax : a = x
    · rw [hax]; exact hz
    · exact lt'_trans (hbelow a ha hax) hz
  have hyS : y ∉ S := fun h => lt'_ne (hby y h y hy) rfl
  have hy'S : y' ∉ S := fun h => lt'_ne (hby y' h y' hy') rfl
  have hneS : ∀ a ∈ S, a ≠ y ∧ a ≠ y' := fun a ha =>
    ⟨fun h => hyS (h ▸ ha), fun h => hy'S (h ▸ ha)⟩
  set G : α → ℤ := fun z => if z = y ∨ z = y' then (m : ℤ) - 2 else g z with hG
  set S' := insert y (insert y' S) with hS'
  have hGS : ∀ a ∈ S, G a = g a := fun a ha => by
    simp only [hG]; rw [if_neg (by rintro (h | h); exact (hneS a ha).1 h; exact (hneS a ha).2 h)]
  have hGy : G y = m - 2 := by simp [hG]
  have hGy' : G y' = m - 2 := by simp [hG]
  have hmem : ∀ a ∈ S', a = y ∨ a = y' ∨ a ∈ S := fun a ha => by
    simp only [hS', mem_insert] at ha; tauto
  -- the value `m - 2` belongs to `y, y'` only
  have hcase : ∀ a ∈ S', (G a = m - 2 ∧ (a = y ∨ a = y')) ∨ (a ∈ S ∧ G a = g a) := by
    intro a ha
    rcases hmem a ha with rfl | rfl | h
    · exact Or.inl ⟨hGy, Or.inl rfl⟩
    · exact Or.inl ⟨hGy', Or.inr rfl⟩
    · exact Or.inr ⟨h, hGS a h⟩
  have hmono' : ∀ a ∈ S', ∀ b ∈ S', G a < G b → lt' π ε a b := by
    intro a ha b hb hlt
    rcases hcase a ha with ⟨ea, _⟩ | ⟨haS, ea⟩
    · rcases hcase b hb with ⟨eb, _⟩ | ⟨hbS, eb⟩
      · omega
      · have := hrange b hbS; omega
    · rcases hcase b hb with ⟨eb, rfl | rfl⟩ | ⟨hbS, eb⟩
      · exact hby a haS _ hy
      · exact hby a haS _ hy'
      · rw [ea, eb] at hlt; exact hmono a haS b hbS hlt
  have hT1 : T1 S' G := by
    intro a ha b hb c hc hab hbc hac e1 e2
    rcases hcase a ha with ⟨ea, ya⟩ | ⟨haS, ea⟩ <;> rcases hcase b hb with ⟨eb, yb⟩ | ⟨hbS, eb⟩ <;>
      rcases hcase c hc with ⟨ec, yc⟩ | ⟨hcS, ec⟩
    · rcases ya with rfl | rfl <;> rcases yb with rfl | rfl <;> rcases yc with rfl | rfl <;>
        simp_all
    all_goals first
      | (have := hrange a haS; omega)
      | (have := hrange b hbS; omega)
      | (have := hrange c hcS; omega)
      | skip
    have g1 := htie a haS b hbS hab (by rw [← ea, ← eb]; exact e1)
    have g2 := htie b hbS c hcS hbc (by rw [← eb, ← ec]; exact e2)
    have g3 : g c = 1 := by rw [← ec, ← e2, ← e1, ea]; exact g1
    exact h3 a haS b hbS c hcS hab hbc hac g1 g2 g3
  have hcard : S'.card = m := by
    rw [hS', card_insert_of_notMem (by simp [hyy, hyS]), card_insert_of_notMem hy'S, hc]
    omega
  refine ⟨S', G, hcard, ?_, ?_, hT1, ?_⟩
  · intro a ha
    rcases hcase a ha with ⟨ea, _⟩ | ⟨haS, ea⟩
    · omega
    · have := hrange a haS; omega
  · intro a ha b hb hab e
    rcases hcase a ha with ⟨ea, _⟩ | ⟨haS, ea⟩
    · exact Or.inr ea
    · rcases hcase b hb with ⟨eb, _⟩ | ⟨hbS, eb⟩
      · have := hrange a haS; omega
      · left; rw [ea]; exact htie a haS b hbS hab (by rw [← ea, ← eb]; exact e)
  · intro l
    refine Fin.cases ?_ (fun i => ?_) l
    · exact Or.inl fun a ha b hb h => (hmono' a ha b hb h).1
    · by_cases hε : ε i = true
      · refine Or.inl fun a ha b hb h => ?_
        have := (hmono' a ha b hb h).2 i
        rwa [if_pos hε] at this
      · refine Or.inr fun a ha b hb h => ?_
        have := (hmono' a ha b hb h).2 i
        rwa [if_neg hε] at this

/-! ### Counting -/

lemma pred_count (C : Finset α) (R : α → α → Prop) (σ : α → ℕ) (hR : ∀ x y, R x y → σ x < σ y)
    (h1 : ∀ y ∈ C, ∀ x ∈ C, ∀ x' ∈ C, R x y → R x' y → x = x') :
    #((C ×ˢ C).filter (fun p => R p.1 p.2)) ≤ C.card - 1 := by
  rcases C.eq_empty_or_nonempty with rfl | hne
  · simp
  obtain ⟨y0, hy0, hmin⟩ := exists_min_image C σ hne
  rw [← card_erase_of_mem hy0]
  refine card_le_card_of_injOn (fun p => p.2) ?_ ?_
  · intro p hp
    simp only [coe_filter, mem_product, Set.mem_setOf_eq] at hp
    simp only [coe_erase, Set.mem_diff, mem_coe, Set.mem_singleton_iff]
    refine ⟨hp.1.2, fun h => ?_⟩
    have := hR _ _ hp.2
    rw [h] at this
    exact absurd (hmin p.1 hp.1.1) (not_le.mpr this)
  · intro p hp q hq he
    simp only [coe_filter, mem_product, Set.mem_setOf_eq] at hp hq
    simp only at he
    exact Prod.ext (h1 p.2 hp.1.2 p.1 hp.1.1 q.1 hq.1.1 hp.2 (he ▸ hq.2)) he

lemma succ_count (C : Finset α) (R : α → α → Prop) (σ : α → ℕ) (hR : ∀ x y, R x y → σ x < σ y)
    (h1 : ∀ x ∈ C, ∀ y ∈ C, ∀ y' ∈ C, R x y → R x y' → y = y') :
    #((C ×ˢ C).filter (fun p => R p.1 p.2)) ≤ C.card - 1 := by
  rcases C.eq_empty_or_nonempty with rfl | hne
  · simp
  obtain ⟨x0, hx0, hmax⟩ := exists_max_image C σ hne
  rw [← card_erase_of_mem hx0]
  refine card_le_card_of_injOn (fun p => p.1) ?_ ?_
  · intro p hp
    simp only [coe_filter, mem_product, Set.mem_setOf_eq] at hp
    simp only [coe_erase, Set.mem_diff, mem_coe, Set.mem_singleton_iff]
    refine ⟨hp.1.1, fun h => ?_⟩
    have := hR _ _ hp.2
    rw [h] at this
    exact absurd (hmax p.2 hp.1.2) (not_le.mpr this)
  · intro p hp q hq he
    simp only [coe_filter, mem_product, Set.mem_setOf_eq] at hp hq
    simp only at he
    exact Prod.ext he (h1 p.1 hp.1.1 p.2 hp.1.2 q.2 hq.1.2 hp.2 (he ▸ hq.2))

lemma type_sum (hπ : ∀ i, Function.Injective (π i)) (C : Finset α) :
    ∑ ε : Fin K → Bool, #((C ×ˢ C).filter (fun p => lt' π ε p.1 p.2))
      = #((C ×ˢ C).filter (fun p => π 0 p.1 < π 0 p.2)) := by
  rw [← card_biUnion]
  · congr 1
    ext p
    simp only [mem_biUnion, mem_univ, true_and, mem_filter]
    constructor
    · rintro ⟨ε, hp, h⟩; exact ⟨hp, h.1⟩
    · rintro ⟨hp, h⟩
      have hne : p.1 ≠ p.2 := fun e => by rw [e] at h; exact lt_irrefl _ h
      refine ⟨fun i => decide (π i.succ p.1 < π i.succ p.2), hp, h, fun i => ?_⟩
      by_cases h' : π i.succ p.1 < π i.succ p.2
      · simp [h']
      · simp only [h', decide_false, Bool.false_eq_true, if_false]
        exact lt_of_le_of_ne (not_lt.mp h') fun e => hne (hπ _ e.symm)
  · intro ε _ ε' _ hne
    refine disjoint_left.mpr fun p hp hp' => hne ?_
    simp only [mem_filter] at hp hp'
    funext i
    have a := hp.2.2 i
    have b := hp'.2.2 i
    cases h1 : ε i <;> cases h2 : ε' i <;> simp [h1, h2] at a b ⊢ <;> omega

lemma halves (C : Finset α) (σ : α → ℕ) (hσ : Function.Injective σ) :
    2 * #((C ×ˢ C).filter (fun p => σ p.1 < σ p.2)) + C.card = C.card * C.card := by
  have e1 := card_filter_add_card_filter_not (s := C ×ˢ C) (fun p => σ p.1 < σ p.2)
  have e2 := card_filter_add_card_filter_not
    (s := (C ×ˢ C).filter (fun p => ¬σ p.1 < σ p.2)) (fun p => p.1 = p.2)
  have hdiag : #(((C ×ˢ C).filter (fun p => ¬σ p.1 < σ p.2)).filter (fun p => p.1 = p.2))
      = C.card := by
    refine card_nbij' Prod.fst (fun x => (x, x)) ?_ ?_ ?_ ?_
    · intro p hp
      simp only [coe_filter, mem_filter, mem_product, Set.mem_setOf_eq] at hp
      exact hp.1.1.1
    · intro x hx
      simp only [coe_filter, mem_filter, mem_product, Set.mem_setOf_eq]
      exact ⟨⟨⟨hx, hx⟩, lt_irrefl _⟩, trivial⟩
    · intro p hp
      simp only [coe_filter, mem_filter, mem_product, Set.mem_setOf_eq] at hp
      exact Prod.ext rfl hp.2
    · intro x _; rfl
  have hswap : #(((C ×ˢ C).filter (fun p => ¬σ p.1 < σ p.2)).filter (fun p => ¬p.1 = p.2))
      = #((C ×ˢ C).filter (fun p => σ p.1 < σ p.2)) := by
    refine card_nbij' Prod.swap Prod.swap ?_ ?_ (fun p _ => Prod.swap_swap p)
      (fun p _ => Prod.swap_swap p)
    · intro p hp
      simp only [coe_filter, mem_filter, mem_product, Set.mem_setOf_eq] at hp
      simp only [coe_filter, mem_filter, mem_product, Set.mem_setOf_eq, Prod.fst_swap, Prod.snd_swap]
      refine ⟨⟨hp.1.1.2, hp.1.1.1⟩, ?_⟩
      exact lt_of_le_of_ne (not_lt.mp hp.1.2) fun e => hp.2 (hσ e).symm
    · intro p hp
      simp only [coe_filter, mem_filter, mem_product, Set.mem_setOf_eq] at hp
      simp only [coe_filter, mem_filter, mem_product, Set.mem_setOf_eq, Prod.fst_swap, Prod.snd_swap]
      exact ⟨⟨⟨hp.1.2, hp.1.1⟩, not_lt.mpr hp.2.le⟩, fun e => (lt_irrefl _) (e ▸ hp.2)⟩
  rw [card_product] at e1
  omega

/-- Theorem 2 of AMR-2026-055 in the language of configurations (Section 5 of the report):
more than `2^k (m-3)^(2^(k-1))` points carry an `m`-configuration. -/
theorem kappa_upper_config (K m : ℕ) (hm : 5 ≤ m) (π : Fin (K + 1) → α → ℕ)
    (hπ : ∀ i, Function.Injective (π i)) (hn : 2 ^ (K + 1) * (m - 3) ^ (2 ^ K) < Fintype.card α) :
    ∃ (S : Finset α) (G : α → ℤ), Grouped π m S G := by
  by_contra hno
  have noconf : ∀ (ε : Fin K → Bool) (x y y' : α), Lv π ε (m - 5) x → lt' π ε x y →
      lt' π ε x y' → y ≠ y' → False :=
    fun ε x y y' h1 h2 h3 h4 => hno (config hm h1 h2 h3 h4)
  let cl : α → (Fin K → Bool) → Fin (m - 3) := fun x ε =>
    ⟨cv π m ε x, by have := cv_le (π := π) m ε x; omega⟩
  have fiber : ∀ v, #(univ.filter (fun x => cl x = v)) ≤ 2 ^ (K + 1) := by
    intro v
    set C := univ.filter (fun x => cl x = v) with hC
    have hcv : ∀ ε, ∀ x ∈ C, cv π m ε x = (v ε).val := by
      intro ε x hx
      have := congrFun (mem_filter.mp hx).2 ε
      exact congrArg Fin.val this
    have hP : ∀ ε, #((C ×ˢ C).filter (fun p => lt' π ε p.1 p.2)) ≤ C.card - 1 := by
      intro ε
      have hvle : (v ε).val ≤ m - 4 := by have := (v ε).isLt; omega
      rcases Nat.eq_zero_or_pos (v ε).val with h0 | hpos
      · refine pred_count C _ (π 0) (fun x y h => h.1) fun y hy x hx x' hx' h1 h2 => ?_
        by_contra hne
        have hL : Lv π ε 0 y := ⟨x, x', hne, h1, h2⟩
        have := (Lv_iff (m := m) (by omega)).mp hL
        rw [hcv ε y hy, h0] at this
        exact lt_irrefl _ this
      rcases lt_or_eq_of_le hvle with hlt | heq
      · have : (C ×ˢ C).filter (fun p => lt' π ε p.1 p.2) = ∅ := by
          refine filter_eq_empty_iff.mpr fun p hp h => ?_
          obtain ⟨hx, hy⟩ := mem_product.mp hp
          have hLx : Lv π ε ((v ε).val - 1) p.1 :=
            (Lv_iff (m := m) (by omega)).mpr (by rw [hcv ε _ hx]; omega)
          have hLy : Lv π ε ((v ε).val - 1 + 1) p.2 := ⟨p.1, h, hLx⟩
          have := (Lv_iff (m := m) (by omega)).mp hLy
          rw [hcv ε _ hy] at this
          omega
        rw [this, card_empty]; exact Nat.zero_le _
      · refine succ_count C _ (π 0) (fun x y h => h.1) fun x hx y hy y' hy' h1 h2 => ?_
        by_contra hne
        have hL : Lv π ε (m - 5) x :=
          (Lv_iff (m := m) (by omega)).mpr (by rw [hcv ε x hx]; omega)
        exact noconf ε x y y' hL h1 h2 hne
    have hsum : #((C ×ˢ C).filter (fun p => π 0 p.1 < π 0 p.2)) ≤ 2 ^ K * (C.card - 1) := by
      rw [← type_sum hπ C]
      calc _ ≤ ∑ _ε : Fin K → Bool, (C.card - 1) := sum_le_sum fun ε _ => hP ε
        _ = 2 ^ K * (C.card - 1) := by simp [Fintype.card_fun]
    have hh := halves C (π 0) (hπ 0)
    have h2 : 2 ≤ 2 ^ (K + 1) := by
      calc 2 = 2 ^ 1 := by norm_num
        _ ≤ 2 ^ (K + 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
    rcases Nat.lt_or_ge C.card 2 with hs | hs
    · omega
    obtain ⟨t, ht⟩ : ∃ t, C.card = t + 1 := ⟨C.card - 1, by omega⟩
    rw [ht] at hh hsum ⊢
    simp only [Nat.add_sub_cancel] at hsum
    have h3 : 2 ^ (K + 1) = 2 * 2 ^ K := by ring
    by_contra hcon
    have h4 : 2 ^ (K + 1) * t ≤ t * t := Nat.mul_le_mul_right t (by omega)
    nlinarith
  have hmain := card_le_mul_card_image univ (2 ^ (K + 1)) (fun v _ => fiber v)
  have himg : #(univ.image cl) ≤ (m - 3) ^ (2 ^ K) :=
    (card_le_univ _).trans (by simp [Fintype.card_fun])
  have : Fintype.card α ≤ 2 ^ (K + 1) * (m - 3) ^ (2 ^ K) := by
    rw [← card_univ]; exact hmain.trans (Nat.mul_le_mul_left _ himg)
  omega

/-- **Theorem 2 of AMR-2026-055 (upper bound for `κ_k(m)`).** Let `k = K + 1 ≥ 1` caterpillars
on the same leaf set be given by injective position functions `π i`, and let `m ≥ 5`. If there
are more than `2^k (m-3)^(2^(k-1))` leaves, then the caterpillars agree on some set of `m`
leaves: every quartet of distinct leaves of the set is the same in all of them. -/
theorem kappa_upper (K m : ℕ) (hm : 5 ≤ m) (π : Fin (K + 1) → α → ℕ)
    (hπ : ∀ i, Function.Injective (π i)) (hn : 2 ^ (K + 1) * (m - 3) ^ (2 ^ K) < Fintype.card α) :
    ∃ S : Finset α, S.card = m ∧ Agree π S := by
  obtain ⟨S, G, h⟩ := kappa_upper_config K m hm π hπ hn
  exact ⟨S, h.1, agree_of_grouped h⟩

/-! ### The other direction of Lemma 5 -/

/-- The rank of `a` in the order `f` restricted to `S`. -/
noncomputable def rk (S : Finset α) (f : α → ℕ) (a : α) : ℕ := #(S.filter (fun b => f b < f a))

lemma rk_lt {S : Finset α} {f : α → ℕ} {a b : α} (ha : a ∈ S) (hab : f a < f b) :
    rk S f a < rk S f b := by
  unfold rk
  refine card_lt_card ((ssubset_iff_of_subset fun z hz => ?_).mpr ⟨a, ?_, ?_⟩)
  · simp only [mem_filter] at hz ⊢; exact ⟨hz.1, hz.2.trans hab⟩
  · simp only [mem_filter]; exact ⟨ha, hab⟩
  · simp

lemma rk_lt_card {S : Finset α} {f : α → ℕ} {a : α} (ha : a ∈ S) : rk S f a < S.card := by
  unfold rk
  refine card_lt_card ((ssubset_iff_of_subset (filter_subset _ _)).mpr ⟨a, ha, ?_⟩)
  simp

lemma rk_inj {S : Finset α} {f : α → ℕ} (hf : Function.Injective f) {a b : α} (ha : a ∈ S)
    (hb : b ∈ S) (h : rk S f a = rk S f b) : a = b := by
  by_contra hne
  rcases lt_trichotomy (f a) (f b) with h1 | h1 | h1
  · have := rk_lt ha h1; omega
  · exact hne (hf h1)
  · have := rk_lt hb h1; omega

lemma rk_surj {S : Finset α} {f : α → ℕ} (hf : Function.Injective f) {v : ℕ} (hv : v < S.card) :
    ∃ a ∈ S, rk S f a = v := by
  have himg : S.image (rk S f) = range S.card := by
    refine eq_of_subset_of_card_le (fun z hz => ?_) ?_
    · obtain ⟨a, ha, rfl⟩ := mem_image.mp hz
      exact mem_range.mpr (rk_lt_card ha)
    · rw [card_range, card_image_of_injOn fun a ha b hb h => rk_inj hf ha hb h]
  have : v ∈ S.image (rk S f) := by rw [himg]; exact mem_range.mpr hv
  obtain ⟨a, ha, h⟩ := mem_image.mp this
  exact ⟨a, ha, h⟩

/-- The groups of an `m`-configuration by rank: ranks `0, 1` and `m-2, m-1` are paired. -/
def cl (m r : ℕ) : ℤ := if r ≤ 1 then 1 else if m - 2 ≤ r then (m : ℤ) - 2 else r

lemma cross {S : Finset α} {G : α → ℤ} {f h : α → ℕ}
    (hf : ∀ a ∈ S, ∀ b ∈ S, G a < G b → f a < f b)
    (hQ : ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, ∀ d ∈ S,
      a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d → (Q f a b c d ↔ Q h a b c d))
    {w x y z : α} (hw : w ∈ S) (hx : x ∈ S) (hy : y ∈ S) (hz : z ∈ S) (hwx : w ≠ x)
    (hyz : y ≠ z) (h1 : G w < G y) (h2 : G w < G z) (h3 : G x < G y) (h4 : G x < G z) :
    (h w < h y ↔ h w < h z) ∧ (h w < h y ↔ h x < h y) := by
  have hwy : w ≠ y := fun e => by rw [e] at h1; exact lt_irrefl _ h1
  have hwz : w ≠ z := fun e => by rw [e] at h2; exact lt_irrefl _ h2
  have hxy : x ≠ y := fun e => by rw [e] at h3; exact lt_irrefl _ h3
  have hxz : x ≠ z := fun e => by rw [e] at h4; exact lt_irrefl _ h4
  have hq : Q f w x y z := Or.inl ⟨hf _ hw _ hy h1, hf _ hw _ hz h2, hf _ hx _ hy h3,
    hf _ hx _ hz h4⟩
  rcases (hQ w hw x hx y hy z hz hwx hwy hwz hxy hxz hyz).mp hq with h' | h'
  · refine ⟨⟨fun _ => h'.2.1, fun _ => h'.1⟩, ⟨fun _ => h'.2.2.1, fun _ => h'.1⟩⟩
  · refine ⟨⟨fun e => ?_, fun e => ?_⟩, ⟨fun e => ?_, fun e => ?_⟩⟩ <;> omega

/-- **Lemma 5, the other direction.** If `m ≥ 4` caterpillars agree on a set `S` of `m` points,
then `S` is an `m`-configuration. -/
theorem grouped_of_agree {m : ℕ} (hm : 4 ≤ m) (hπ : ∀ i, Function.Injective (π i))
    {S : Finset α} (hS : S.card = m) (hA : Agree π S) : ∃ G : α → ℤ, Grouped π m S G := by
  set f := π 0
  set G : α → ℤ := fun a => cl m (rk S f a) with hG
  have hrkm : ∀ a ∈ S, rk S f a < m := fun a ha => hS ▸ rk_lt_card ha
  have hGf : ∀ a ∈ S, ∀ b ∈ S, G a < G b → f a < f b := by
    intro a ha b hb h
    rcases lt_trichotomy (f a) (f b) with h1 | h1 | h1
    · exact h1
    · rw [hπ 0 h1] at h; exact absurd h (lt_irrefl _)
    · have := rk_lt hb h1
      simp only [hG, cl] at h
      split_ifs at h <;> omega
  obtain ⟨p, hp, hp0⟩ := rk_surj (S := S) (f := f) (hπ 0) (v := 0) (by omega)
  obtain ⟨p', hp', hp1⟩ := rk_surj (S := S) (f := f) (hπ 0) (v := 1) (by omega)
  obtain ⟨q, hq, hq0⟩ := rk_surj (S := S) (f := f) (hπ 0) (v := m - 2) (by omega)
  obtain ⟨q', hq', hq1⟩ := rk_surj (S := S) (f := f) (hπ 0) (v := m - 1) (by omega)
  have hGp : G p = 1 := by simp only [hG, cl, hp0]; norm_num
  have hGp' : G p' = 1 := by simp only [hG, cl, hp1]; norm_num
  have hGq : G q = m - 2 := by simp only [hG, cl, hq0]; split_ifs <;> omega
  have hGq' : G q' = m - 2 := by simp only [hG, cl, hq1]; split_ifs <;> omega
  have hpp : p ≠ p' := fun e => by rw [e] at hp0; omega
  have hqq : q ≠ q' := fun e => by rw [e] at hq0; omega
  have hrange : ∀ a ∈ S, 1 ≤ G a ∧ G a ≤ (m : ℤ) - 2 := by
    intro a ha; have := hrkm a ha; simp only [hG, cl]; split_ifs <;> omega
  refine ⟨G, hS, hrange, ?_, ?_, ?_⟩
  · intro a ha b hb hab e
    have hne : rk S f a ≠ rk S f b := fun h => hab (rk_inj (hπ 0) ha hb h)
    have := hrkm a ha; have := hrkm b hb
    simp only [hG, cl] at e ⊢
    split_ifs at e ⊢ <;> omega
  · intro a ha b hb c hc hab hbc hac e1 e2
    have n1 : rk S f a ≠ rk S f b := fun h => hab (rk_inj (hπ 0) ha hb h)
    have n2 : rk S f b ≠ rk S f c := fun h => hbc (rk_inj (hπ 0) hb hc h)
    have n3 : rk S f a ≠ rk S f c := fun h => hac (rk_inj (hπ 0) ha hc h)
    have := hrkm a ha; have := hrkm b hb; have := hrkm c hc
    simp only [hG, cl] at e1 e2
    split_ifs at e1 e2 <;> omega
  · intro l
    set h := π l
    have hQ : ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, ∀ d ∈ S,
        a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d → (Q f a b c d ↔ Q h a b c d) :=
      fun a ha b hb c hc d hd => hA 0 l a ha b hb c hc d hd
    -- a pair `(a, b)` and `(a, b')` have the same sign
    have linkR : ∀ a ∈ S, ∀ b ∈ S, ∀ b' ∈ S, G a < G b → G a < G b' →
        (h a < h b ↔ h a < h b') := by
      intro a ha b hb b' hb' h1 h2
      by_cases hbb : b = b'
      · rw [hbb]
      have hra := hrange a ha
      obtain ⟨x, hx, hxa, hGx⟩ : ∃ x ∈ S, x ≠ a ∧ G x = 1 := by
        by_cases hpa : p = a
        · exact ⟨p', hp', fun e => hpp (hpa.trans e.symm), hGp'⟩
        · exact ⟨p, hp, hpa, hGp⟩
      exact (cross hGf hQ ha hx hb hb' (Ne.symm hxa) hbb h1 h2 (by omega) (by omega)).1
    have linkL : ∀ a ∈ S, ∀ a' ∈ S, ∀ b ∈ S, G a < G b → G a' < G b →
        (h a < h b ↔ h a' < h b) := by
      intro a ha a' ha' b hb h1 h2
      by_cases haa : a = a'
      · rw [haa]
      have hrb := hrange b hb
      obtain ⟨y, hy, hyb, hGy⟩ : ∃ y ∈ S, y ≠ b ∧ G y = m - 2 := by
        by_cases hqb : q = b
        · exact ⟨q', hq', fun e => hqq (hqb.trans e.symm), hGq'⟩
        · exact ⟨q, hq, hqb, hGq⟩
      exact (cross hGf hQ ha ha' hb hy haa (Ne.symm hyb) h1 (by omega) h2 (by omega)).2
    have sgn : ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, ∀ d ∈ S, G a < G b → G c < G d →
        (h a < h b ↔ h c < h d) := by
      intro a ha b hb c hc d hd h1 h2
      by_cases h3 : G a < G d
      · exact (linkR a ha b hb d hd h1 h3).trans (linkL a ha c hc d hd h3 h2)
      · exact (linkL a ha c hc b hb h1 (by omega)).trans (linkR c hc b hb d hd (by omega) h2)
    by_cases hex : ∃ a ∈ S, ∃ b ∈ S, G a < G b ∧ h a < h b
    · obtain ⟨a0, ha0, b0, hb0, h0, hh0⟩ := hex
      exact Or.inl fun a ha b hb hab => (sgn a0 ha0 b0 hb0 a ha b hb h0 hab).mp hh0
    · refine Or.inr fun a ha b hb hab => ?_
      have hne : a ≠ b := fun e => by rw [e] at hab; exact lt_irrefl _ hab
      have h1 : ¬ h a < h b := fun h' => hex ⟨a, ha, b, hb, hab, h'⟩
      have h2 : h a ≠ h b := fun e => hne (hπ l e)
      omega

/-- **Lemma 5 of AMR-2026-055.** For `m ≥ 4`, the caterpillars agree on a set `S` of `m` points
if and only if `S` is an `m`-configuration. -/
theorem lemma5 {m : ℕ} (hm : 4 ≤ m) (hπ : ∀ i, Function.Injective (π i)) {S : Finset α}
    (hS : S.card = m) : Agree π S ↔ ∃ G : α → ℤ, Grouped π m S G :=
  ⟨grouped_of_agree hm hπ hS, fun ⟨_, h⟩ => agree_of_grouped h⟩

/-! ### Facts about configurations -/

lemma grouped_flip {m : ℕ} {S : Finset α} {G : α → ℤ} (h : Grouped π m S G) :
    Grouped π m S (fun x => (m : ℤ) - 1 - G x) := by
  obtain ⟨hc, hr, ht, h3, hm⟩ := h
  refine ⟨hc, fun a ha => ?_, fun a ha b hb hab e => ?_,
    fun a ha b hb c hc' hab hbc hac e1 e2 => ?_, fun l => ?_⟩
  · have := hr a ha; dsimp only; constructor <;> omega
  · dsimp only at e ⊢
    rcases ht a ha b hb hab (by omega) with h | h
    · right; omega
    · left; omega
  · dsimp only at e1 e2
    exact h3 a ha b hb c hc' hab hbc hac (by omega) (by omega)
  · rcases hm l with h | h
    · right; intro a ha b hb hab; dsimp only at hab; exact h b hb a ha (by omega)
    · left; intro a ha b hb hab; dsimp only at hab; exact h b hb a ha (by omega)

/-- In an `m`-configuration the first and the last group have two points, and every value
in between is taken. -/
lemma fibers {m : ℕ} (hm4 : 4 ≤ m) {S : Finset α} {G : α → ℤ} (h : Grouped π m S G) :
    (∃ u ∈ S, ∃ u' ∈ S, u ≠ u' ∧ G u = 1 ∧ G u' = 1) ∧
    (∃ w ∈ S, ∃ w' ∈ S, w ≠ w' ∧ G w = (m : ℤ) - 2 ∧ G w' = (m : ℤ) - 2) ∧
    ∀ v : ℤ, 1 < v → v < (m : ℤ) - 2 → ∃ x ∈ S, G x = v := by
  obtain ⟨hc, hr, ht, h3, -⟩ := h
  set S1 := S.filter (fun x => G x = 1) with hS1
  set S2 := S.filter (fun x => G x = (m : ℤ) - 2) with hS2
  set S3 := S.filter (fun x => 1 < G x ∧ G x < (m : ℤ) - 2) with hS3
  have hle : ∀ T ⊆ S, (∀ x ∈ T, ∀ y ∈ T, G x = G y) → T.card ≤ 2 := by
    intro T hT hall
    by_contra hlt
    obtain ⟨a, ha, b, hb, c, hc', hab, hac, hbc⟩ := (two_lt_card (s := T)).mp (by omega)
    exact h3 a (hT ha) b (hT hb) c (hT hc') hab hbc hac (hall a ha b hb) (hall b hb c hc')
  have h1 : S1.card ≤ 2 := hle _ (filter_subset _ _) fun x hx y hy => by
    rw [(mem_filter.mp hx).2, (mem_filter.mp hy).2]
  have h2 : S2.card ≤ 2 := hle _ (filter_subset _ _) fun x hx y hy => by
    rw [(mem_filter.mp hx).2, (mem_filter.mp hy).2]
  have hinj : Set.InjOn G S3 := by
    intro x hx y hy e
    by_contra hne
    have hx' := mem_filter.mp hx
    rcases ht x hx'.1 y (mem_filter.mp hy).1 hne e with h | h <;> omega
  have hmaps : ∀ T : Finset ℤ, (∀ x ∈ S3, G x ∈ T) → S3.card ≤ T.card := fun T hT =>
    card_le_card_of_injOn G (fun x hx => hT x hx) hinj
  have h3' : S3.card ≤ m - 4 := by
    have := hmaps (Ioo 1 ((m : ℤ) - 2)) fun x hx => by
      have := (mem_filter.mp hx).2; exact mem_Ioo.mpr this
    rw [Int.card_Ioo] at this; omega
  have hcov : S.card ≤ S1.card + S2.card + S3.card := by
    have hsub : S ⊆ S1 ∪ S2 ∪ S3 := by
      intro x hx
      have := hr x hx
      simp only [hS1, hS2, hS3, mem_union, mem_filter]
      by_cases e1 : G x = 1
      · exact Or.inl (Or.inl ⟨hx, e1⟩)
      by_cases e2 : G x = (m : ℤ) - 2
      · exact Or.inl (Or.inr ⟨hx, e2⟩)
      exact Or.inr ⟨hx, by omega, by omega⟩
    calc S.card ≤ (S1 ∪ S2 ∪ S3).card := card_le_card hsub
      _ ≤ (S1 ∪ S2).card + S3.card := card_union_le _ _
      _ ≤ S1.card + S2.card + S3.card := by
        have := card_union_le S1 S2; omega
  refine ⟨?_, ?_, ?_⟩
  · obtain ⟨u, u', hne, he⟩ := card_eq_two.mp (show S1.card = 2 by omega)
    have hu : u ∈ S1 := by rw [he]; simp
    have hu' : u' ∈ S1 := by rw [he]; simp
    exact ⟨u, (mem_filter.mp hu).1, u', (mem_filter.mp hu').1, hne, (mem_filter.mp hu).2,
      (mem_filter.mp hu').2⟩
  · obtain ⟨w, w', hne, he⟩ := card_eq_two.mp (show S2.card = 2 by omega)
    have hw : w ∈ S2 := by rw [he]; simp
    have hw' : w' ∈ S2 := by rw [he]; simp
    exact ⟨w, (mem_filter.mp hw).1, w', (mem_filter.mp hw').1, hne, (mem_filter.mp hw).2,
      (mem_filter.mp hw').2⟩
  · intro v hv1 hv2
    by_contra hno
    push_neg at hno
    have := hmaps ((Ioo 1 ((m : ℤ) - 2)).erase v) fun x hx => by
      have hx' := mem_filter.mp hx
      exact mem_erase.mpr ⟨hno x hx'.1, mem_Ioo.mpr hx'.2⟩
    rw [card_erase_of_mem (mem_Ioo.mpr ⟨hv1, hv2⟩), Int.card_Ioo] at this
    omega

/-- The counting core of Proposition 8: a quantity `φ` that increases from group to group,
with values in `1, …, t`, and the three local obstructions of the proof. -/
lemma core {t : ℕ} (ht : 3 ≤ t) {S : Finset α} {G : α → ℤ} (h : Grouped π (t + 1) S G)
    (φ : α → ℕ) (hmono : ∀ x ∈ S, ∀ y ∈ S, G x < G y → φ x < φ y)
    (hφ : ∀ x ∈ S, 1 ≤ φ x ∧ φ x ≤ t)
    (hstart : ∀ u ∈ S, ∀ u' ∈ S, ∀ x ∈ S, u ≠ u' → G u = 1 → G u' = 1 → G x = 2 →
      φ u = 1 → φ u' = 1 → φ x = 2 → False)
    (hend3 : t = 3 → ∀ w ∈ S, ∀ w' ∈ S, w ≠ w' → φ w = t → φ w' = t → False)
    (hend : ∀ y ∈ S, ∀ w ∈ S, ∀ w' ∈ S, w ≠ w' → G y < G w → G y < G w' →
      φ y = t - 1 → φ w = t → φ w' = t → False) : False := by
  obtain ⟨⟨u, hu, u', hu', huu, hGu, hGu'⟩, ⟨w, hw, w', hw', hww, hGw, hGw'⟩, hmid⟩ :=
    fibers (by omega) h
  push_cast at hGw hGw'
  by_cases hs : ∃ x ∈ S, G x = 2 ∧ φ x ≤ 2
  · obtain ⟨x, hx, hGx, hφx⟩ := hs
    have a1 := hmono u hu x hx (by omega)
    have a2 := hmono u' hu' x hx (by omega)
    have := hφ u hu; have := hφ u' hu'
    exact hstart u hu u' hu' x hx huu hGu hGu' hGx (by omega) (by omega) (by omega)
  push_neg at hs
  have claim : ∀ v : ℕ, ∀ x ∈ S, G x = (v : ℤ) + 2 → v + 3 ≤ t → v + 3 ≤ φ x := by
    intro v
    induction v with
    | zero => intro x hx hGx _; have := hs x hx (by simpa using hGx); omega
    | succ v ih =>
      intro x hx hGx hv
      obtain ⟨y, hy, hGy⟩ := hmid ((v : ℤ) + 2) (by omega) (by push_cast; omega)
      have := ih y hy hGy (by omega)
      have := hmono y hy x hx (by push_cast at hGx; omega)
      omega
  have ew := claim (t - 3) w hw (by push_cast [show 3 ≤ t from ht]; omega) (by omega)
  have ew' := claim (t - 3) w' hw' (by push_cast [show 3 ≤ t from ht]; omega) (by omega)
  have := hφ w hw; have := hφ w' hw'
  rcases Nat.lt_or_ge t 4 with h3 | h4
  · exact hend3 (by omega) w hw w' hw' hww (by omega) (by omega)
  · obtain ⟨y, hy, hGy⟩ := hmid ((t : ℤ) - 2) (by omega) (by push_cast; omega)
    have ey := claim (t - 4) y hy (by push_cast [show 4 ≤ t from h4]; omega) (by omega)
    have := hmono y hy w hw (by omega)
    exact hend y hy w hw w' hw' hww (by omega) (by omega) (by omega) (by omega) (by omega)

/-! ### Proposition 8: the grid -/

/-- The cell `(a, b)` belongs to the `t × t` grid without its four corners. -/
def inG (t a b : ℕ) : Prop :=
  1 ≤ a ∧ a ≤ t ∧ 1 ≤ b ∧ b ≤ t ∧ ¬((a = 1 ∨ a = t) ∧ (b = 1 ∨ b = t))

instance (t a b : ℕ) : Decidable (inG t a b) := by unfold inG; infer_instance

/-- The grid without its corners, `t^2 - 4` cells. -/
def gridF (t : ℕ) : Finset (ℕ × ℕ) :=
  (Icc 1 t ×ˢ Icc 1 t) \ {(1, 1), (1, t), (t, 1), (t, t)}

lemma mem_gridF {t : ℕ} {p : ℕ × ℕ} : p ∈ gridF t ↔ inG t p.1 p.2 := by
  rcases p with ⟨a, b⟩
  simp only [gridF, inG, mem_sdiff, mem_product, mem_Icc, mem_insert, mem_singleton,
    Prod.mk.injEq]
  constructor
  · rintro ⟨⟨⟨h1, h2⟩, h3, h4⟩, h5⟩
    refine ⟨h1, h2, h3, h4, ?_⟩
    rintro ⟨h6 | h6, h7 | h7⟩ <;> simp_all
  · rintro ⟨h1, h2, h3, h4, h5⟩
    refine ⟨⟨⟨h1, h2⟩, h3, h4⟩, ?_⟩
    rintro (⟨h6, h7⟩ | ⟨h6, h7⟩ | ⟨h6, h7⟩ | ⟨h6, h7⟩) <;> simp_all

lemma card_gridF {t : ℕ} (ht : 2 ≤ t) : (gridF t).card = t ^ 2 - 4 := by
  unfold gridF
  rw [card_sdiff_of_subset]
  · rw [card_product, Nat.card_Icc, card_insert_of_notMem, card_insert_of_notMem,
      card_insert_of_notMem, card_singleton]
    · have e : t + 1 - 1 = t := by omega
      rw [e, sq]
    · simp only [mem_singleton, Prod.mk.injEq]; omega
    · simp only [mem_insert, mem_singleton, Prod.mk.injEq]; omega
    · simp only [mem_insert, mem_singleton, Prod.mk.injEq]; omega
  · intro p hp
    simp only [mem_insert, mem_singleton] at hp
    simp only [mem_product, mem_Icc]
    rcases hp with rfl | rfl | rfl | rfl <;> simp <;> omega

/-- Ties on a line of slope `-1` (constant `a + b`) are ordered by `a`, except that the cells
with `a = 1, 2` and those with `a = t-1, t` are exchanged when both are present. For a cell
`(a, b)` of the grid the other cell of the line is present exactly under the conditions below:
`(2, b-1)` for `a = 1` always, `(1, b+1)` for `a = 2` iff `b ≤ t-2`, `(t, b-1)` for `a = t-1`
iff `b ≥ 3`, and `(t-1, b+1)` for `a = t` always. -/
def tb0 (t a b : ℕ) : ℕ :=
  if a = 1 then 2 else if a = 2 ∧ b + 2 ≤ t then 1 else
  if a = t - 1 ∧ 3 ≤ b then t else if a = t then t - 1 else a

/-- The same for the lines of slope `1` (constant `a - b`): the partner `(2, b+1)` of `(1, b)`
and `(t-1, b-1)` of `(t, b)` are always present, `(1, b-1)` of `(2, b)` iff `b ≥ 3`, and
`(t, b+1)` of `(t-1, b)` iff `b ≤ t-2`. -/
def tb1 (t a b : ℕ) : ℕ :=
  if a = 1 then 2 else if a = 2 ∧ 3 ≤ b then 1 else
  if a = t - 1 ∧ b + 2 ≤ t then t else if a = t then t - 1 else a

/-- `tb0` is the order by `a` with the exchanges of the report: the cells with `a = 1, 2`
(and those with `a = t-1, t`) of a line are exchanged iff both are in the grid. -/
lemma tb0_spec {t a b : ℕ} (ht : 3 ≤ t) (h : inG t a b) :
    tb0 t a b = if a = 1 ∧ inG t 2 (b - 1) then 2 else if a = 2 ∧ inG t 1 (b + 1) then 1 else
      if a = t - 1 ∧ inG t t (b - 1) then t else if a = t ∧ inG t (t - 1) (b + 1) then t - 1
      else a := by
  unfold tb0; unfold inG at *
  split_ifs <;> omega

/-- The same for `tb1`. -/
lemma tb1_spec {t a b : ℕ} (ht : 3 ≤ t) (h : inG t a b) :
    tb1 t a b = if a = 1 ∧ inG t 2 (b + 1) then 2 else if a = 2 ∧ inG t 1 (b - 1) then 1 else
      if a = t - 1 ∧ inG t t (b + 1) then t else if a = t ∧ inG t (t - 1) (b - 1) then t - 1
      else a := by
  unfold tb1; unfold inG at *
  split_ifs <;> omega

/-- The position in `π_2` (by `a + b`). -/
def P0 (t a b : ℕ) : ℕ := (a + b) * (t + 1) + tb0 t a b

/-- The position in `π_1` (by `a - b`). -/
def P1 (t a b : ℕ) : ℕ := (a + t - b) * (t + 1) + tb1 t a b

lemma lex_lt {C s s' r r' : ℕ} (hr : r < C) (hr' : r' < C) :
    s * C + r < s' * C + r' ↔ s < s' ∨ s = s' ∧ r < r' := by
  constructor
  · intro h
    rcases lt_trichotomy s s' with h1 | h1 | h1
    · exact Or.inl h1
    · subst h1; right; exact ⟨rfl, by omega⟩
    · exfalso
      have := Nat.mul_le_mul_right C (Nat.succ_le_of_lt h1)
      rw [Nat.succ_mul] at this
      omega
  · rintro (h1 | ⟨rfl, h1⟩)
    · have := Nat.mul_le_mul_right C (Nat.succ_le_of_lt h1)
      rw [Nat.succ_mul] at this
      omega
    · omega

lemma lex_eq {C s s' r r' : ℕ} (hr : r < C) (hr' : r' < C) (h : s * C + r = s' * C + r') :
    s = s' ∧ r = r' := by
  rcases lt_trichotomy s s' with h1 | h1 | h1
  · have := (lex_lt hr hr').mpr (Or.inl h1); omega
  · subst h1; exact ⟨rfl, by omega⟩
  · have := (lex_lt hr' hr).mpr (Or.inl h1); omega

lemma tb0_lt {t a b : ℕ} (ht : 3 ≤ t) (h : inG t a b) : tb0 t a b < t + 1 := by
  unfold tb0; unfold inG at h; split_ifs <;> omega

lemma tb1_lt {t a b : ℕ} (ht : 3 ≤ t) (h : inG t a b) : tb1 t a b < t + 1 := by
  unfold tb1; unfold inG at h; split_ifs <;> omega

lemma P0_lt {t a b a' b' : ℕ} (ht : 3 ≤ t) (h : inG t a b) (h' : inG t a' b') :
    P0 t a b < P0 t a' b' ↔ a + b < a' + b' ∨ a + b = a' + b' ∧ tb0 t a b < tb0 t a' b' :=
  lex_lt (tb0_lt ht h) (tb0_lt ht h')

lemma P1_lt {t a b a' b' : ℕ} (ht : 3 ≤ t) (h : inG t a b) (h' : inG t a' b') :
    P1 t a b < P1 t a' b' ↔
      a + t - b < a' + t - b' ∨ a + t - b = a' + t - b' ∧ tb1 t a b < tb1 t a' b' :=
  lex_lt (tb1_lt ht h) (tb1_lt ht h')

lemma P0_inj {t a b a' b' : ℕ} (ht : 3 ≤ t) (h : inG t a b) (h' : inG t a' b')
    (e : P0 t a b = P0 t a' b') : a = a' ∧ b = b' := by
  obtain ⟨e1, e2⟩ := lex_eq (tb0_lt ht h) (tb0_lt ht h') e
  unfold tb0 at e2; unfold inG at h h'
  split_ifs at e2 <;> omega

lemma P1_inj {t a b a' b' : ℕ} (ht : 3 ≤ t) (h : inG t a b) (h' : inG t a' b')
    (e : P1 t a b = P1 t a' b') : a = a' ∧ b = b' := by
  obtain ⟨e1, e2⟩ := lex_eq (tb1_lt ht h) (tb1_lt ht h') e
  unfold tb1 at e2; unfold inG at h h'
  split_ifs at e2 <;> omega

lemma tb0_adj {t a b a' b' : ℕ} (ht : 3 ≤ t) (h : inG t a b) (h' : inG t a' b')
    (ha : a' = a + 1) (hb : b = b' + 1) : tb0 t a' b' < tb0 t a b ↔ (a = 1 ∨ a = t - 1) := by
  subst ha hb; unfold tb0; unfold inG at h h'
  split_ifs <;> constructor <;> intro <;> omega

lemma tb1_adj {t a b a' b' : ℕ} (ht : 3 ≤ t) (h : inG t a b) (h' : inG t a' b')
    (ha : a' = a + 1) (hb : b' = b + 1) : tb1 t a' b' < tb1 t a b ↔ (a = 1 ∨ a = t - 1) := by
  subst ha hb; unfold tb1; unfold inG at h h'
  split_ifs <;> constructor <;> intro <;> omega

/-- In an increasing pair the later point has the larger `a`. -/
lemma inc_a {t a b a' b' : ℕ} (ht : 3 ≤ t) (h : inG t a b) (h' : inG t a' b')
    (hne : ¬(a = a' ∧ b = b')) (h0 : P0 t a b < P0 t a' b') (h1 : P1 t a b < P1 t a' b') :
    a < a' := by
  rw [P0_lt ht h h'] at h0; rw [P1_lt ht h h'] at h1
  unfold inG at h h'
  omega

/-- In a decreasing pair the later point (in `π_2`) has the larger `b`. -/
lemma dec_b {t a b a' b' : ℕ} (ht : 3 ≤ t) (h : inG t a b) (h' : inG t a' b')
    (hne : ¬(a = a' ∧ b = b')) (h0 : P0 t a b < P0 t a' b') (h1 : P1 t a' b' < P1 t a b) :
    b < b' := by
  rw [P0_lt ht h h'] at h0; rw [P1_lt ht h' h] at h1
  unfold inG at h h'
  omega

/-- An increasing pair in the rows `1, 2` or `t-1, t` lies in one column. -/
lemma inc_row {t a b a' b' : ℕ} (ht : 3 ≤ t) (h : inG t a b) (h' : inG t a' b')
    (ha : a' = a + 1) (ha1 : a = 1 ∨ a = t - 1)
    (h0 : P0 t a b < P0 t a' b') (h1 : P1 t a b < P1 t a' b') : b = b' := by
  rw [P0_lt ht h h'] at h0; rw [P1_lt ht h h'] at h1
  have hh := h; have hh' := h'
  unfold inG at hh hh'
  rcases (by omega : b' = b ∨ b' = b + 1 ∨ b = b' + 1) with e | e | e
  · exact e.symm
  · have := (tb1_adj ht h h' ha e).mpr ha1; omega
  · have := (tb0_adj ht h h' ha e).mpr ha1; omega

/-- A decreasing pair in two neighbouring columns `b, b+1`: the rows are equal, or they are
`1, 2` or `t-1, t`. -/
lemma dec_col {t a b a' b' : ℕ} (ht : 3 ≤ t) (h : inG t a b) (h' : inG t a' b')
    (hb : b' = b + 1) (h0 : P0 t a b < P0 t a' b') (h1 : P1 t a' b' < P1 t a b) :
    a = a' ∨ (a + a' = 3 ∧ a ≤ 2 ∧ a' ≤ 2) ∨ (a + a' = 2 * t - 1 ∧ t - 1 ≤ a ∧ t - 1 ≤ a') := by
  rw [P0_lt ht h h'] at h0; rw [P1_lt ht h' h] at h1
  have hh := h; have hh' := h'
  unfold inG at hh hh'
  rcases (by omega : a' = a ∨ a' = a + 1 ∨ a = a' + 1) with e | e | e
  · exact Or.inl e.symm
  · have := (tb1_adj ht h h' e hb).mp (by omega); omega
  · have := (tb0_adj ht h' h e (by omega)).mp (by omega); omega

/-- The points of the grid. -/
abbrev Pt (t : ℕ) := ↥(gridF t)

lemma pt_inG {t : ℕ} (p : Pt t) : inG t p.1.1 p.1.2 := mem_gridF.mp p.2

lemma pt_ext {t : ℕ} {p q : Pt t} (h1 : p.1.1 = q.1.1) (h2 : p.1.2 = q.1.2) : p = q :=
  Subtype.ext (Prod.ext h1 h2)

/-- The two caterpillars of Section 4: `π 0` orders by `a + b`, `π 1` by `a - b`. -/
def pg (t : ℕ) : Fin 2 → Pt t → ℕ :=
  fun i p => if i = 0 then P0 t p.1.1 p.1.2 else P1 t p.1.1 p.1.2

lemma pg0 {t : ℕ} (p : Pt t) : pg t 0 p = P0 t p.1.1 p.1.2 := by simp [pg]

lemma pg1 {t : ℕ} (p : Pt t) : pg t 1 p = P1 t p.1.1 p.1.2 := by simp [pg]

lemma pg_inj {t : ℕ} (ht : 3 ≤ t) (i : Fin 2) : Function.Injective (pg t i) := by
  intro p q e
  have hp := pt_inG p; have hq := pt_inG q
  by_cases hi : i = 0
  · subst hi; rw [pg0, pg0] at e
    obtain ⟨e1, e2⟩ := P0_inj ht hp hq e; exact pt_ext e1 e2
  · have hi1 : i = 1 := by omega
    subst hi1; rw [pg1, pg1] at e
    obtain ⟨e1, e2⟩ := P1_inj ht hp hq e; exact pt_ext e1 e2

/-- **Proposition 8 of AMR-2026-055 (Theorem 1, lower bound).** For `t ≥ 3` the two
caterpillars on the `t^2 - 4` cells of the `t × t` grid without its corners agree on no set of
`t + 1` cells. So `κ_2(m) > (m-1)^2 - 4` for `m ≥ 4`. -/
theorem prop8 (t : ℕ) (ht : 3 ≤ t) :
    Fintype.card (Pt t) = t ^ 2 - 4 ∧ (∀ i, Function.Injective (pg t i)) ∧
    ∀ S : Finset (Pt t), S.card = t + 1 → ¬ Agree (pg t) S := by
  refine ⟨by rw [Fintype.card_coe, card_gridF (by omega)], pg_inj ht, ?_⟩
  intro S hS hA
  obtain ⟨G0, hG0⟩ := grouped_of_agree (m := t + 1) (by omega) (pg_inj ht) hS hA
  -- make `π 0` increasing
  obtain ⟨G, hG, hinc0⟩ : ∃ G, Grouped (pg t) (t + 1) S G ∧
      ∀ a ∈ S, ∀ b ∈ S, G a < G b → pg t 0 a < pg t 0 b := by
    rcases hG0.2.2.2.2 0 with h | h
    · exact ⟨G0, hG0, h⟩
    · refine ⟨_, grouped_flip hG0, fun a ha b hb hab => h b hb a ha ?_⟩
      omega
  have hne : ∀ x y : Pt t, x ≠ y → ¬(x.1.1 = y.1.1 ∧ x.1.2 = y.1.2) :=
    fun x y hxy e => hxy (pt_ext e.1 e.2)
  rcases hG.2.2.2.2 1 with hinc1 | hdec1
  · -- increasing type: `a` increases from group to group
    have hmono : ∀ x ∈ S, ∀ y ∈ S, G x < G y → x.1.1 < y.1.1 := by
      intro x hx y hy h
      have hxy : x ≠ y := fun e => by rw [e] at h; exact lt_irrefl _ h
      have h0 := hinc0 x hx y hy h; have h1 := hinc1 x hx y hy h
      rw [pg0, pg0] at h0; rw [pg1, pg1] at h1
      exact inc_a ht (pt_inG x) (pt_inG y) (hne x y hxy) h0 h1
    refine core ht hG (fun x => x.1.1) hmono (fun x _ => ⟨(pt_inG x).1, (pt_inG x).2.1⟩)
      ?_ ?_ ?_
    · intro u hu u' hu' x hx huu hGu hGu' hGx e1 e2 e3
      have r : ∀ v ∈ S, G v = 1 → v.1.1 = 1 → v.1.2 = x.1.2 := by
        intro v hv hGv ev
        have h0 := hinc0 v hv x hx (by omega); have h1 := hinc1 v hv x hx (by omega)
        rw [pg0, pg0] at h0; rw [pg1, pg1] at h1
        exact inc_row ht (pt_inG v) (pt_inG x) (by omega) (Or.inl ev) h0 h1
      exact huu (pt_ext (by omega)
        ((r u hu hGu e1).trans (r u' hu' hGu' e2).symm))
    · intro h3 w _ w' _ hww e1 e2
      have := pt_inG w; have := pt_inG w'
      unfold inG at *
      exact hww (pt_ext (by omega) (by omega))
    · intro y hy w hw w' hw' hww hyw hyw' ey ew ew'
      have r : ∀ v ∈ S, G y < G v → v.1.1 = t → v.1.2 = y.1.2 := by
        intro v hv hGv ev
        have h0 := hinc0 y hy v hv hGv; have h1 := hinc1 y hy v hv hGv
        rw [pg0, pg0] at h0; rw [pg1, pg1] at h1
        exact (inc_row ht (pt_inG y) (pt_inG v) (by omega) (Or.inr ey) h0 h1).symm
      exact hww (pt_ext (by omega) ((r w hw hyw ew).trans (r w' hw' hyw' ew').symm))
  · -- decreasing type: `b` increases from group to group
    have hmono : ∀ x ∈ S, ∀ y ∈ S, G x < G y → x.1.2 < y.1.2 := by
      intro x hx y hy h
      have hxy : x ≠ y := fun e => by rw [e] at h; exact lt_irrefl _ h
      have h0 := hinc0 x hx y hy h; have h1 := hdec1 x hx y hy h
      rw [pg0, pg0] at h0; rw [pg1, pg1] at h1
      exact dec_b ht (pt_inG x) (pt_inG y) (hne x y hxy) h0 h1
    refine core ht hG (fun x => x.1.2) hmono
      (fun x _ => ⟨(pt_inG x).2.2.1, (pt_inG x).2.2.2.1⟩) ?_ ?_ ?_
    · intro u hu u' hu' x hx huu hGu hGu' hGx e1 e2 e3
      have r : ∀ v ∈ S, G v = 1 → v.1.2 = 1 →
          v.1.1 = x.1.1 ∨ (v.1.1 + x.1.1 = 3 ∧ v.1.1 ≤ 2 ∧ x.1.1 ≤ 2) ∨
            (v.1.1 + x.1.1 = 2 * t - 1 ∧ t - 1 ≤ v.1.1 ∧ t - 1 ≤ x.1.1) := by
        intro v hv hGv ev
        have h0 := hinc0 v hv x hx (by omega); have h1 := hdec1 v hv x hx (by omega)
        rw [pg0, pg0] at h0; rw [pg1, pg1] at h1
        exact dec_col ht (pt_inG v) (pt_inG x) (by omega) h0 h1
      have r1 := r u hu hGu e1; have r2 := r u' hu' hGu' e2
      have i1 := pt_inG u; have i2 := pt_inG u'; have i3 := pt_inG x
      unfold inG at i1 i2 i3
      exact huu (pt_ext (by omega) (by omega))
    · intro h3 w _ w' _ hww e1 e2
      have := pt_inG w; have := pt_inG w'
      unfold inG at *
      exact hww (pt_ext (by omega) (by omega))
    · intro y hy w hw w' hw' hww hyw hyw' ey ew ew'
      have r : ∀ v ∈ S, G y < G v → v.1.2 = t →
          y.1.1 = v.1.1 ∨ (y.1.1 + v.1.1 = 3 ∧ y.1.1 ≤ 2 ∧ v.1.1 ≤ 2) ∨
            (y.1.1 + v.1.1 = 2 * t - 1 ∧ t - 1 ≤ y.1.1 ∧ t - 1 ≤ v.1.1) := by
        intro v hv hGv ev
        have h0 := hinc0 y hy v hv hGv; have h1 := hdec1 y hy v hv hGv
        rw [pg0, pg0] at h0; rw [pg1, pg1] at h1
        exact dec_col ht (pt_inG y) (pt_inG v) (by omega) h0 h1
      have r1 := r w hw hyw ew; have r2 := r w' hw' hyw' ew'
      have i1 := pt_inG w; have i2 := pt_inG w'; have i3 := pt_inG y
      unfold inG at i1 i2 i3
      exact hww (pt_ext (by omega) (by omega))

/-! ### Theorem 3: adding a type by blocks -/

/-- The counting core of the proof of Theorem 3: block numbers `1, …, m-1` that increase from
group to group, where the blocks `1` and `m-1` have one point each. -/
lemma core_blocks {m : ℕ} (hm : 4 ≤ m) {S : Finset α} {G : α → ℤ} (h : Grouped π m S G)
    (β : α → ℕ) (hmono : ∀ x ∈ S, ∀ y ∈ S, G x < G y → β x < β y)
    (hβ : ∀ x ∈ S, 1 ≤ β x ∧ β x ≤ m - 1)
    (h1 : ∀ x ∈ S, ∀ y ∈ S, x ≠ y → β x = 1 → β y = 1 → False)
    (h2 : ∀ x ∈ S, ∀ y ∈ S, x ≠ y → β x = m - 1 → β y = m - 1 → False) : False := by
  obtain ⟨⟨u, hu, u', hu', huu, hGu, hGu'⟩, ⟨w, hw, w', hw', hww, hGw, hGw'⟩, hmid⟩ :=
    fibers hm h
  have hu2 : 2 ≤ β u ∨ 2 ≤ β u' := by
    have := hβ u hu; have := hβ u' hu'
    by_contra hc
    exact h1 u hu u' hu' huu (by omega) (by omega)
  have claim : ∀ v : ℕ, ∀ x ∈ S, G x = (v : ℤ) + 2 → v + 4 ≤ m → v + 3 ≤ β x := by
    intro v
    induction v with
    | zero =>
      intro x hx hGx _
      have := hmono u hu x hx (by simp at hGx; omega)
      have := hmono u' hu' x hx (by simp at hGx; omega)
      omega
    | succ v ih =>
      intro x hx hGx hv
      obtain ⟨y, hy, hGy⟩ := hmid ((v : ℤ) + 2) (by omega) (by push_cast at hGx ⊢; omega)
      have := ih y hy hGy (by omega)
      have := hmono y hy x hx (by push_cast at hGx; omega)
      omega
  have e1 := claim (m - 4) w hw (by push_cast [hm]; omega) (by omega)
  have e2 := claim (m - 4) w' hw' (by push_cast [hm]; omega) (by omega)
  have := hβ w hw; have := hβ w' hw'
  exact h2 w hw w' hw' hww (by omega) (by omega)

/-- The points of the new example: two single points (`inl false`, `inl true`) and `m - 3`
copies of the old points. -/
abbrev Blk (m : ℕ) (α : Type*) := Bool ⊕ (Fin (m - 3) × α)

/-- The block number: `1` and `m - 1` for the single points, `j + 2` for the copy `j`. -/
def bn (m : ℕ) : Blk m α → ℕ
  | Sum.inl false => 1
  | Sum.inl true => m - 1
  | Sum.inr p => p.1.val + 2

/-- The position inside a block. -/
def inn (π : Fin (K + 1) → α → ℕ) (l : Fin (K + 1)) : Blk m α → ℕ
  | Sum.inl _ => 0
  | Sum.inr p => π l p.2

/-- The new order `l` has the blocks in the order `1, …, m-1` for `l = 0` and for
`l = i + 1` with `ε i`, and in the reverse order otherwise. -/
def dir (ε : Fin K → Bool) (l : Fin (K + 1)) : Bool := Fin.cases true ε l

lemma dir_zero (ε : Fin K → Bool) : dir ε 0 = true := by simp [dir]

lemma dir_succ (ε : Fin K → Bool) (i : Fin K) : dir ε i.succ = ε i := by simp [dir]

/-- The position of the block of `z` in the new order `l`. -/
def bpos (m : ℕ) (ε : Fin K → Bool) (l : Fin (K + 1)) (z : Blk m α) : ℕ :=
  if dir ε l then bn m z else m - bn m z

/-- A bound for all old positions. -/
def Mb (π : Fin (K + 1) → α → ℕ) : ℕ := 1 + ∑ l, ∑ x, π l x

/-- The new orders. -/
def piB (m : ℕ) (π : Fin (K + 1) → α → ℕ) (ε : Fin K → Bool) : Fin (K + 1) → Blk m α → ℕ :=
  fun l z => bpos m ε l z * Mb π + inn π l z

lemma card_Blk (m : ℕ) : Fintype.card (Blk m α) = 2 + (m - 3) * Fintype.card α := by
  simp [Fintype.card_sum, Fintype.card_prod]

lemma inn_lt (π : Fin (K + 1) → α → ℕ) (l : Fin (K + 1)) (z : Blk m α) : inn π l z < Mb π := by
  rcases z with b | ⟨j, x⟩
  · simp [inn, Mb]
  · simp only [inn, Mb]
    have h1 : π l x ≤ ∑ x', π l x' :=
      single_le_sum (f := fun x' => π l x') (fun _ _ => Nat.zero_le _) (mem_univ x)
    have h2 : ∑ x', π l x' ≤ ∑ l', ∑ x', π l' x' :=
      single_le_sum (f := fun l' => ∑ x', π l' x') (fun _ _ => Nat.zero_le _) (mem_univ l)
    omega

lemma bn_range {m : ℕ} (hm : 4 ≤ m) (z : Blk m α) : 1 ≤ bn m z ∧ bn m z ≤ m - 1 := by
  rcases z with (_ | _) | ⟨j, x⟩
  · simp [bn]; omega
  · simp [bn]; omega
  · have := j.isLt; simp only [bn]; omega

lemma bn_one {m : ℕ} (hm : 4 ≤ m) {z : Blk m α} (h : bn m z = 1) : z = Sum.inl false := by
  rcases z with (_ | _) | ⟨j, x⟩
  · rfl
  · simp [bn] at h; omega
  · simp [bn] at h

lemma bn_top {m : ℕ} (hm : 4 ≤ m) {z : Blk m α} (h : bn m z = m - 1) : z = Sum.inl true := by
  rcases z with (_ | _) | ⟨j, x⟩
  · simp [bn] at h; omega
  · rfl
  · have := j.isLt; simp [bn] at h; omega

lemma bn_eq {m : ℕ} (hm : 4 ≤ m) {z z' : Blk m α} (h : bn m z = bn m z') :
    z = z' ∨ ∃ j x x', z = Sum.inr (j, x) ∧ z' = Sum.inr (j, x') := by
  rcases z with b | ⟨j, x⟩ <;> rcases z' with b' | ⟨j', x'⟩
  · left; cases b <;> cases b' <;> simp [bn] at h ⊢ <;> omega
  · have := j'.isLt; cases b <;> simp [bn] at h <;> omega
  · have := j.isLt; cases b' <;> simp [bn] at h <;> omega
  · simp only [bn] at h
    have hj : j = j' := Fin.ext (by omega)
    subst hj
    exact Or.inr ⟨j, x, x', rfl, rfl⟩

lemma piB_lt_same (π : Fin (K + 1) → α → ℕ) (ε : Fin K → Bool) (l : Fin (K + 1))
    (j : Fin (m - 3)) (x y : α) :
    piB m π ε l (Sum.inr (j, x)) < piB m π ε l (Sum.inr (j, y)) ↔ π l x < π l y := by
  show bpos m ε l (Sum.inr (j, x)) * Mb π + π l x < bpos m ε l (Sum.inr (j, y)) * Mb π + π l y ↔ _
  have : bpos m ε l (Sum.inr (j, x) : Blk m α) = bpos m ε l (Sum.inr (j, y) : Blk m α) := by
    simp [bpos, bn]
  rw [this]
  exact Nat.add_lt_add_iff_left

lemma piB_lt_diff {m : ℕ} (hm : 4 ≤ m) (π : Fin (K + 1) → α → ℕ) (ε : Fin K → Bool)
    (l : Fin (K + 1)) {z z' : Blk m α} (h : bn m z ≠ bn m z') :
    piB m π ε l z < piB m π ε l z' ↔ (if dir ε l then bn m z < bn m z' else bn m z' < bn m z) := by
  unfold piB
  rw [lex_lt (inn_lt π l z) (inn_lt π l z')]
  have r := bn_range hm z; have r' := bn_range hm z'
  unfold bpos
  split_ifs <;> constructor <;> intro <;> omega

lemma piB_inj {m : ℕ} (hm : 4 ≤ m) (π : Fin (K + 1) → α → ℕ) (hπ : ∀ i, Function.Injective (π i))
    (ε : Fin K → Bool) (l : Fin (K + 1)) : Function.Injective (piB m π ε l) := by
  intro z z' e
  obtain ⟨e1, e2⟩ := lex_eq (inn_lt π l z) (inn_lt π l z') e
  have hb : bn m z = bn m z' := by
    have := bn_range hm z; have := bn_range hm z'
    unfold bpos at e1; split_ifs at e1 <;> omega
  rcases bn_eq hm hb with h | ⟨j, x, x', rfl, rfl⟩
  · exact h
  · simp only [inn] at e2
    rw [hπ l e2]

lemma lt'_copy (π : Fin (K + 1) → α → ℕ) (ε δ : Fin K → Bool) (j : Fin (m - 3)) (x y : α) :
    lt' (piB m π ε) δ (Sum.inr (j, x)) (Sum.inr (j, y)) ↔ lt' π δ x y := by
  unfold lt'
  simp only [piB_lt_same]

lemma lt'_diff {m : ℕ} (hm : 4 ≤ m) {π : Fin (K + 1) → α → ℕ} {ε δ : Fin K → Bool}
    {z z' : Blk m α} (h : lt' (piB m π ε) δ z z') (hne : bn m z ≠ bn m z') :
    δ = ε ∧ bn m z < bn m z' := by
  obtain ⟨h0, hi⟩ := h
  rw [piB_lt_diff hm π ε 0 hne, dir_zero] at h0
  simp only [if_true] at h0
  refine ⟨funext fun i => ?_, h0⟩
  have hi' := hi i
  by_cases hδi : δ i = true
  · rw [if_pos hδi, piB_lt_diff hm π ε _ hne, dir_succ] at hi'
    cases hε : ε i
    · rw [hε] at hi'; simp at hi'; omega
    · rw [hδi]
  · rw [if_neg hδi, piB_lt_diff hm π ε _ (Ne.symm hne), dir_succ] at hi'
    cases hε : ε i
    · simp at hδi; rw [hδi]
    · rw [hε] at hi'; simp at hi'; omega

/-- **The step of Theorem 3.** If the old caterpillars have no `m`-configuration and no pair of
type `ε`, the new ones have no `m`-configuration, and every other type that did not occur still
does not occur. They have `(m-3) n + 2` points (`card_Blk`). -/
theorem block_step {m : ℕ} (hm : 4 ≤ m) (π : Fin (K + 1) → α → ℕ)
    (hπ : ∀ i, Function.Injective (π i)) (hno : ∀ S G, ¬ Grouped π m S G) (ε : Fin K → Bool)
    (hε : ∀ x y, ¬ lt' π ε x y) :
    (∀ i, Function.Injective (piB m π ε i)) ∧ (∀ S G, ¬ Grouped (piB m π ε) m S G) ∧
    (∀ δ, (∀ x y, ¬ lt' π δ x y) → δ ≠ ε → ∀ z z', ¬ lt' (piB m π ε) δ z z') := by
  refine ⟨piB_inj hm π hπ ε, ?_, ?_⟩
  swap
  · intro δ hδ hne z z' hl
    by_cases hb : bn m z = bn m z'
    · rcases bn_eq hm hb with h | ⟨j, x, x', rfl, rfl⟩
      · exact lt'_ne hl h
      · exact hδ x x' ((lt'_copy π ε δ j x x').mp hl)
    · exact hne (lt'_diff hm hl hb).1
  intro S' G0 hG0
  obtain ⟨G, hG, hinc0⟩ : ∃ G, Grouped (piB m π ε) m S' G ∧
      ∀ a ∈ S', ∀ b ∈ S', G a < G b → piB m π ε 0 a < piB m π ε 0 b := by
    rcases hG0.2.2.2.2 0 with h | h
    · exact ⟨G0, hG0, h⟩
    · refine ⟨_, grouped_flip hG0, fun a ha b hb hab => h b hb a ha ?_⟩
      omega
  obtain ⟨δ, hδ⟩ : ∃ δ : Fin K → Bool, ∀ i, δ i = true ↔
      ∀ a ∈ S', ∀ b ∈ S', G a < G b → piB m π ε i.succ a < piB m π ε i.succ b :=
    ⟨fun i => decide _, fun i => decide_eq_true_iff⟩
  have hlt : ∀ x ∈ S', ∀ y ∈ S', G x < G y → lt' (piB m π ε) δ x y := by
    intro x hx y hy h
    refine ⟨hinc0 x hx y hy h, fun i => ?_⟩
    by_cases hi : δ i = true
    · rw [if_pos hi]; exact (hδ i).mp hi x hx y hy h
    · rw [if_neg hi]
      rcases hG.2.2.2.2 i.succ with h' | h'
      · exact absurd ((hδ i).mpr h') hi
      · exact h' x hx y hy h
  by_cases hδε : δ = ε
  · subst hδε
    refine core_blocks hm hG (bn m) ?_ (fun x _ => bn_range hm x) ?_ ?_
    · intro x hx y hy h
      have hl := hlt x hx y hy h
      by_cases hb : bn m x = bn m y
      · exfalso
        rcases bn_eq hm hb with e | ⟨j, a, a', rfl, rfl⟩
        · rw [e] at h; exact lt_irrefl _ h
        · exact hε a a' ((lt'_copy π _ _ j a a').mp hl)
      · exact (lt'_diff hm hl hb).2
    · intro x _ y _ hxy e1 e2; exact hxy ((bn_one hm e1).trans (bn_one hm e2).symm)
    · intro x _ y _ hxy e1 e2; exact hxy ((bn_top hm e1).trans (bn_top hm e2).symm)
  · obtain ⟨⟨u, hu, u', hu', huu, hGu, hGu'⟩, ⟨w, hw, w', hw', -, hGw, -⟩, -⟩ := fibers hm hG
    have same : ∀ x ∈ S', ∀ y ∈ S', G x < G y → bn m x = bn m y := by
      intro x hx y hy h
      by_contra hne
      exact hδε (lt'_diff hm (hlt x hx y hy h) hne).1
    have hrg := hG.2.1
    have all : ∀ x ∈ S', bn m x = bn m u := by
      intro x hx
      have := hrg x hx
      rcases lt_or_eq_of_le this.1 with h | h
      · exact (same u hu x hx (by omega)).symm
      · rw [same x hx w hw (by omega), ← same u hu w hw (by omega)]
    rcases u with b | ⟨j, a0⟩
    · have e := all u' hu'
      cases b
      · exact huu (bn_one hm (by simpa [bn] using e)).symm
      · exact huu (bn_top hm (by simpa [bn] using e)).symm
    · set S := univ.filter (fun x => (Sum.inr (j, x) : Blk m α) ∈ S') with hS
      have memS : ∀ z ∈ S', ∃ x, z = Sum.inr (j, x) := by
        intro z hz
        rcases bn_eq hm (all z hz) with e | ⟨j', x, x', e1, e2⟩
        · exact ⟨a0, e⟩
        · simp only [Sum.inr.injEq, Prod.mk.injEq] at e2
          rw [e2.1]; exact ⟨x, e1⟩
      have hcardS : S.card = m := by
        rw [← hG.1]
        let emb : α ↪ Blk m α := ⟨fun x => Sum.inr (j, x), fun x y h => by simpa using h⟩
        have hmap : S.map emb = S' := by
          ext z
          simp only [mem_map, hS, mem_filter, mem_univ, true_and]
          constructor
          · rintro ⟨x, hx, rfl⟩; exact hx
          · intro hz; obtain ⟨x, rfl⟩ := memS z hz; exact ⟨x, hz, rfl⟩
        rw [← hmap, card_map]
      have hne' : ∀ {x y : α}, x ≠ y → (Sum.inr (j, x) : Blk m α) ≠ Sum.inr (j, y) := by
        intro x y h e; simp at e; exact h e
      have mS : ∀ {x}, x ∈ S → (Sum.inr (j, x) : Blk m α) ∈ S' := fun hx => (mem_filter.mp hx).2
      refine hno S (fun x => G (Sum.inr (j, x))) ⟨hcardS, fun x hx => hrg _ (mS hx), ?_, ?_, ?_⟩
      · intro x hx y hy hxy e
        exact hG.2.2.1 _ (mS hx) _ (mS hy) (hne' hxy) e
      · intro x hx y hy z hz hxy hyz hxz e1 e2
        exact hG.2.2.2.1 _ (mS hx) _ (mS hy) _ (mS hz) (hne' hxy) (hne' hyz) (hne' hxz) e1 e2
      · intro l
        rcases hG.2.2.2.2 l with h | h
        · exact Or.inl fun x hx y hy hxy =>
            (piB_lt_same π _ l j x y).mp (h _ (mS hx) _ (mS hy) hxy)
        · exact Or.inr fun x hx y hy hxy =>
            (piB_lt_same π _ l j y x).mp (h _ (mS hx) _ (mS hy) hxy)

/-! ### Theorem 3: the start and the induction -/

/-- The start of Theorem 3: the two orders of Section 4 as `π 0` (by `a + b`) and `π 1`
(by `a - b`), and `π l = π 0` for `l ≥ 2`. -/
def pb (t K : ℕ) : Fin (K + 1) → Pt t → ℕ := fun l => if l.val = 1 then pg t 1 else pg t 0

lemma pb_inj {t : ℕ} (ht : 3 ≤ t) (K : ℕ) (l : Fin (K + 1)) : Function.Injective (pb t K l) := by
  unfold pb; split_ifs
  · exact pg_inj ht 1
  · exact pg_inj ht 0

lemma pb_nogroup {t K : ℕ} (ht : 3 ≤ t) (hK : 1 ≤ K) :
    ∀ S G, ¬ Grouped (pb t K) (t + 1) S G := by
  intro S G h
  have h2 : Grouped (pg t) (t + 1) S G := by
    obtain ⟨hc, hr, hti, h3, hm⟩ := h
    refine ⟨hc, hr, hti, h3, fun l => ?_⟩
    by_cases hl : l = 0
    · subst hl
      have e : pb t K 0 = pg t 0 := by unfold pb; rw [if_neg (by simp)]
      rw [← e]; exact hm 0
    · have hl1 : l = 1 := Fin.ext (by
        have h1 := l.isLt; have h2 : l.val ≠ 0 := fun h => hl (Fin.ext h); show l.val = 1; omega)
      subst hl1
      have e : pb t K ⟨1, by omega⟩ = pg t 1 := by unfold pb; rw [if_pos rfl]
      rw [← e]; exact hm _
  exact (prop8 t ht).2.2 S h2.1 (agree_of_grouped h2)

lemma pb_missing {t K : ℕ} (ε : Fin K → Bool) (hε : ¬ ∀ i : Fin K, 1 ≤ i.val → ε i = true) :
    ∀ x y, ¬ lt' (pb t K) ε x y := by
  intro x y h
  push_neg at hε
  obtain ⟨i, hi, hεi⟩ := hε
  have h0 := h.1; have h1 := h.2 i
  rw [if_neg hεi] at h1
  have e1 : pb t K i.succ = pg t 0 := by unfold pb; rw [if_neg]; rw [Fin.val_succ]; omega
  have e0 : pb t K 0 = pg t 0 := by unfold pb; rw [if_neg (by simp)]
  rw [e1] at h1; rw [e0] at h0; omega

lemma card_M0 {K : ℕ} (hK : 1 ≤ K) :
    (univ.filter (fun ε : Fin K → Bool => ¬ ∀ i : Fin K, 1 ≤ i.val → ε i = true)).card
      = 2 ^ K - 2 := by
  have h := card_filter_add_card_filter_not (s := (univ : Finset (Fin K → Bool)))
    (fun ε => ∀ i : Fin K, 1 ≤ i.val → ε i = true)
  have hu : (univ : Finset (Fin K → Bool)).card = 2 ^ K := by simp [Fintype.card_fun]
  have hC : (univ.filter (fun ε : Fin K → Bool => ∀ i : Fin K, 1 ≤ i.val → ε i = true)).card
      = 2 := by
    let e : Bool → (Fin K → Bool) := fun b i => if i.val = 0 then b else true
    rw [card_eq_two]
    refine ⟨e true, e false, ?_, ?_⟩
    · intro h; have := congrFun h ⟨0, by omega⟩; simp [e] at this
    · ext ε
      simp only [mem_filter, mem_univ, true_and, mem_insert, mem_singleton]
      constructor
      · intro hε
        have key : ∀ b, ε ⟨0, by omega⟩ = b → ε = e b := by
          intro b hb
          funext i
          by_cases hi : i.val = 0
          · have : i = ⟨0, by omega⟩ := Fin.ext hi
            rw [this]; simp [e, hb]
          · simp only [e, if_neg hi]; exact hε i (by omega)
        cases h0 : ε ⟨0, by omega⟩
        · exact Or.inr (key false h0)
        · exact Or.inl (key true h0)
      · rintro (rfl | rfl) <;> intro i hi <;> simp [e] <;> omega
  omega

/-- `N_{2+r}` of Theorem 3: `N_2 = (m-3)(m+1)` and `N_{j+1} = (m-3) N_j + 2`. -/
def Nr (m : ℕ) : ℕ → ℕ
  | 0 => (m - 3) * (m + 1)
  | r + 1 => (m - 3) * Nr m r + 2

lemma induct (K m : ℕ) (hK : 1 ≤ K) (hm : 4 ≤ m) : ∀ r, r ≤ 2 ^ K - 2 →
    ∃ (β : Type) (_ : Fintype β) (_ : DecidableEq β) (π : Fin (K + 1) → β → ℕ)
      (M : Finset (Fin K → Bool)), (∀ i, Function.Injective (π i)) ∧
      Fintype.card β = Nr m r ∧ (∀ S G, ¬ Grouped π m S G) ∧ M.card + r = 2 ^ K - 2 ∧
      ∀ ε ∈ M, ∀ x y, ¬ lt' π ε x y := by
  obtain ⟨t, rfl⟩ : ∃ t, m = t + 1 := ⟨m - 1, by omega⟩
  intro r
  induction r with
  | zero =>
    intro _
    refine ⟨Pt t, inferInstance, inferInstance, pb t K,
      univ.filter (fun ε : Fin K → Bool => ¬ ∀ i : Fin K, 1 ≤ i.val → ε i = true),
      pb_inj (by omega) K, ?_, pb_nogroup (by omega) hK, ?_, ?_⟩
    · rw [(prop8 t (by omega)).1]
      simp only [Nr]
      obtain ⟨n, rfl⟩ : ∃ n, t = n + 3 := ⟨t - 3, by omega⟩
      rw [show n + 3 + 1 - 3 = n + 1 by omega, show n + 3 + 1 + 1 = n + 5 by omega]
      have : (n + 3) ^ 2 = (n + 1) * (n + 5) + 4 := by ring
      omega
    · rw [card_M0 hK]; omega
    · intro ε hε; exact pb_missing ε (mem_filter.mp hε).2
  | succ r ih =>
    intro hr
    obtain ⟨β, _, _, π, M, hπ, hcard, hno, hM, hmiss⟩ := ih (by omega)
    obtain ⟨ε, hεM⟩ : M.Nonempty := card_pos.mp (by omega)
    obtain ⟨hπ', hno', hmiss'⟩ := block_step (m := t + 1) (by omega) π hπ hno ε (hmiss ε hεM)
    refine ⟨Blk (t + 1) β, inferInstance, inferInstance, piB (t + 1) π ε, M.erase ε, hπ', ?_,
      hno', ?_, ?_⟩
    · rw [card_Blk, hcard]; simp only [Nr]; ring
    · rw [card_erase_of_mem hεM]; omega
    · intro δ hδ
      exact hmiss' δ (hmiss δ (mem_erase.mp hδ).2) (mem_erase.mp hδ).1

/-- **Theorem 3 of AMR-2026-055 (lower bound for `κ_k(m)`).** For `k = K + 1 ≥ 2` and `m ≥ 4`
there are `k` caterpillars on `N_{2^(k-1)}` leaves that agree on no set of `m` leaves, where
`N_2 = (m-3)(m+1)` and `N_{j+1} = (m-3) N_j + 2`; so `κ_k(m) > N_{2^(k-1)}`. -/
theorem theorem3 (K m : ℕ) (hK : 1 ≤ K) (hm : 4 ≤ m) :
    ∃ (β : Type) (_ : Fintype β) (_ : DecidableEq β) (π : Fin (K + 1) → β → ℕ),
      (∀ i, Function.Injective (π i)) ∧ Fintype.card β = Nr m (2 ^ K - 2) ∧
      ∀ S : Finset β, S.card = m → ¬ Agree π S := by
  obtain ⟨β, _, _, π, M, hπ, hcard, hno, -, -⟩ := induct K m hK hm (2 ^ K - 2) le_rfl
  refine ⟨β, inferInstance, inferInstance, π, hπ, hcard, fun S hS hA => ?_⟩
  obtain ⟨G, hG⟩ := grouped_of_agree hm hπ hS hA
  exact hno S G hG

/-! ### Theorem 1 of AMR-2026-053 -/

lemma Nr_ge {m : ℕ} (hm : 4 ≤ m) : ∀ r, (m - 3) ^ (r + 1) * (m + 1) ≤ Nr m r
  | 0 => by simp [Nr]
  | r + 1 => by
    have := Nr_ge hm r
    have h : (m - 3) ^ (r + 2) * (m + 1) = (m - 3) * ((m - 3) ^ (r + 1) * (m + 1)) := by ring
    rw [h]; simp only [Nr]
    have := Nat.mul_le_mul_left (m - 3) this
    omega

/-- Restricting caterpillars to a subset of the leaves keeps the property that they agree on
no `m` leaves. -/
lemma restrict_noagree {β : Type} [Fintype β] [DecidableEq β] {K m : ℕ}
    (π : Fin (K + 1) → β → ℕ) (hno : ∀ S : Finset β, S.card = m → ¬ Agree π S)
    (T : Finset β) (S : Finset ↥T) (hS : S.card = m) :
    ¬ Agree (fun i (x : ↥T) => π i x.val) S := by
  intro hA
  refine hno (S.map (Function.Embedding.subtype _)) (by rw [card_map, hS]) ?_
  intro i j a ha b hb c hc d hd hab hac had hbc hbd hcd
  obtain ⟨a', ha', rfl⟩ := mem_map.mp ha
  obtain ⟨b', hb', rfl⟩ := mem_map.mp hb
  obtain ⟨c', hc', rfl⟩ := mem_map.mp hc
  obtain ⟨d', hd', rfl⟩ := mem_map.mp hd
  have n : ∀ {x y : ↥T}, (Function.Embedding.subtype _ x : β) ≠ Function.Embedding.subtype _ y →
      x ≠ y := fun h e => h (by rw [e])
  exact hA i j a' ha' b' hb' c' hc' d' hd' (n hab) (n hac) (n had) (n hbc) (n hbd) (n hcd)

/-- **Theorem 1 of AMR-2026-053.** For `k = K + 1 ≥ 2` and `m ≥ 4` there are `k` caterpillars on
`(m-3)^(2^(k-1))` leaves that agree on no set of `m` leaves. So `M_k(m) > (m-3)^(2^(k-1))`
(the report states it for `m ≥ 5`). Here it follows from Theorem 3 of AMR-2026-055, since
`N_{2^(k-1)} ≥ (m-3)^(2^(k-1))`. -/
theorem amr053_theorem1 (K m : ℕ) (hK : 1 ≤ K) (hm : 4 ≤ m) :
    ∃ (β : Type) (_ : Fintype β) (_ : DecidableEq β) (π : Fin (K + 1) → β → ℕ),
      (∀ i, Function.Injective (π i)) ∧ Fintype.card β = (m - 3) ^ (2 ^ K) ∧
      ∀ S : Finset β, S.card = m → ¬ Agree π S := by
  obtain ⟨β, _, _, π, hπ, hcard, hno⟩ := theorem3 K m hK hm
  have h2 : 2 ≤ 2 ^ K := by
    calc 2 = 2 ^ 1 := by norm_num
      _ ≤ 2 ^ K := Nat.pow_le_pow_right (by norm_num) hK
  have hle : (m - 3) ^ (2 ^ K) ≤ (univ : Finset β).card := by
    rw [card_univ, hcard]
    refine le_trans ?_ (Nr_ge hm (2 ^ K - 2))
    rw [show 2 ^ K - 2 + 1 = 2 ^ K - 1 by omega]
    have e : (m - 3) ^ (2 ^ K) = (m - 3) ^ (2 ^ K - 1) * (m - 3) := by
      rw [← pow_succ]; congr 1; omega
    rw [e]
    exact Nat.mul_le_mul_left _ (by omega)
  obtain ⟨T, -, hT⟩ := exists_subset_card_eq hle
  refine ⟨↥T, inferInstance, inferInstance, fun i x => π i x.val, fun i x y e =>
    Subtype.val_injective (hπ i e), by rw [Fintype.card_coe, hT], fun S hS =>
    restrict_noagree π hno T S hS⟩

/-! ### Corollary 4(b): the recursion `f_{k+1} ≤ f_k^2` -/

section ES

variable {β : Type*} [DecidableEq β]

/-- `C` is increasing for `g` along `f`. -/
def IncCh (f g : β → ℕ) (C : Finset β) : Prop := ∀ x ∈ C, ∀ y ∈ C, f x < f y → g x < g y

/-- `C` is decreasing for `g` along `f`. -/
def DecCh (f g : β → ℕ) (C : Finset β) : Prop := ∀ x ∈ C, ∀ y ∈ C, f x < f y → g y < g x

/-- The largest increasing chain in `T` that ends at `x`. -/
noncomputable def chA (T : Finset β) (f g : β → ℕ) (x : β) : ℕ :=
  (T.powerset.filter (fun C => IncCh f g C ∧ x ∈ C ∧ ∀ y ∈ C, f y ≤ f x)).sup card

/-- The largest decreasing chain in `T` that ends at `x`. -/
noncomputable def chD (T : Finset β) (f g : β → ℕ) (x : β) : ℕ :=
  (T.powerset.filter (fun C => DecCh f g C ∧ x ∈ C ∧ ∀ y ∈ C, f y ≤ f x)).sup card

lemma chA_ge {T : Finset β} {f g : β → ℕ} {x : β} {C : Finset β} (hC : C ⊆ T)
    (hI : IncCh f g C) (hxC : x ∈ C) (hmax : ∀ y ∈ C, f y ≤ f x) : C.card ≤ chA T f g x :=
  le_sup (f := card) (mem_filter.mpr ⟨mem_powerset.mpr hC, hI, hxC, hmax⟩)

lemma chD_ge {T : Finset β} {f g : β → ℕ} {x : β} {C : Finset β} (hC : C ⊆ T)
    (hI : DecCh f g C) (hxC : x ∈ C) (hmax : ∀ y ∈ C, f y ≤ f x) : C.card ≤ chD T f g x :=
  le_sup (f := card) (mem_filter.mpr ⟨mem_powerset.mpr hC, hI, hxC, hmax⟩)

lemma chA_spec (T : Finset β) (f g : β → ℕ) {x : β} (hx : x ∈ T) :
    ∃ C ⊆ T, IncCh f g C ∧ x ∈ C ∧ (∀ y ∈ C, f y ≤ f x) ∧ C.card = chA T f g x := by
  set F := T.powerset.filter (fun C => IncCh f g C ∧ x ∈ C ∧ ∀ y ∈ C, f y ≤ f x)
  have hne : F.Nonempty := ⟨{x}, mem_filter.mpr ⟨mem_powerset.mpr (by simpa using hx),
    fun a ha b hb hab => by simp at ha hb; subst ha hb; omega, mem_singleton_self x,
    fun y hy => by simp at hy; subst hy; exact le_rfl⟩⟩
  obtain ⟨C, hC, hmax⟩ := exists_max_image F card hne
  obtain ⟨hCT, hI, hxC, hCm⟩ := mem_filter.mp hC
  exact ⟨C, mem_powerset.mp hCT, hI, hxC, hCm,
    le_antisymm (le_sup (f := card) hC) (Finset.sup_le fun D hD => hmax D hD)⟩

lemma chD_spec (T : Finset β) (f g : β → ℕ) {x : β} (hx : x ∈ T) :
    ∃ C ⊆ T, DecCh f g C ∧ x ∈ C ∧ (∀ y ∈ C, f y ≤ f x) ∧ C.card = chD T f g x := by
  set F := T.powerset.filter (fun C => DecCh f g C ∧ x ∈ C ∧ ∀ y ∈ C, f y ≤ f x)
  have hne : F.Nonempty := ⟨{x}, mem_filter.mpr ⟨mem_powerset.mpr (by simpa using hx),
    fun a ha b hb hab => by simp at ha hb; subst ha hb; omega, mem_singleton_self x,
    fun y hy => by simp at hy; subst hy; exact le_rfl⟩⟩
  obtain ⟨C, hC, hmax⟩ := exists_max_image F card hne
  obtain ⟨hCT, hI, hxC, hCm⟩ := mem_filter.mp hC
  exact ⟨C, mem_powerset.mp hCT, hI, hxC, hCm,
    le_antisymm (le_sup (f := card) hC) (Finset.sup_le fun D hD => hmax D hD)⟩

lemma chA_pos {T : Finset β} {f g : β → ℕ} {x : β} (hx : x ∈ T) : 1 ≤ chA T f g x :=
  chA_ge (C := {x}) (by simpa using hx) (fun a ha b hb hab => by
    simp at ha hb; subst ha hb; omega) (mem_singleton_self x) (fun y hy => by
    simp at hy; subst hy; exact le_rfl)

lemma chD_pos {T : Finset β} {f g : β → ℕ} {x : β} (hx : x ∈ T) : 1 ≤ chD T f g x :=
  chD_ge (C := {x}) (by simpa using hx) (fun a ha b hb hab => by
    simp at ha hb; subst ha hb; omega) (mem_singleton_self x) (fun y hy => by
    simp at hy; subst hy; exact le_rfl)

/-- The theorem of Erdős and Szekeres: among more than `r s` points with two injective orders
there are `r + 1` on which the orders agree or `s + 1` on which they are reverse. -/
theorem erdos_szekeres (T : Finset β) (f g : β → ℕ) (hf : Set.InjOn f T) (hg : Set.InjOn g T)
    (r s : ℕ) (h : r * s < T.card) :
    (∃ C ⊆ T, C.card = r + 1 ∧ IncCh f g C) ∨ (∃ C ⊆ T, C.card = s + 1 ∧ DecCh f g C) := by
  by_contra hno
  have hI : ∀ C ⊆ T, C.card = r + 1 → ¬ IncCh f g C := fun C hC hc hi => hno (Or.inl ⟨C, hC, hc, hi⟩)
  have hD : ∀ C ⊆ T, C.card = s + 1 → ¬ DecCh f g C := fun C hC hc hi => hno (Or.inr ⟨C, hC, hc, hi⟩)
  have bA : ∀ x ∈ T, chA T f g x ≤ r := by
    intro x hx
    obtain ⟨C, hCT, hC, -, -, hcard⟩ := chA_spec T f g hx
    by_contra hlt
    obtain ⟨D, hDC, hDcard⟩ := exists_subset_card_eq (s := C) (n := r + 1) (by omega)
    exact hI D (hDC.trans hCT) hDcard fun a ha b hb => hC a (hDC ha) b (hDC hb)
  have bD : ∀ x ∈ T, chD T f g x ≤ s := by
    intro x hx
    obtain ⟨C, hCT, hC, -, -, hcard⟩ := chD_spec T f g hx
    by_contra hlt
    obtain ⟨D, hDC, hDcard⟩ := exists_subset_card_eq (s := C) (n := s + 1) (by omega)
    exact hD D (hDC.trans hCT) hDcard fun a ha b hb => hC a (hDC ha) b (hDC hb)
  have key : ∀ x ∈ T, ∀ y ∈ T, f x < f y → chA T f g x = chA T f g y →
      chD T f g x = chD T f g y → False := by
    intro x hx y hy hlt ea ed
    have hxy : x ≠ y := fun e => by rw [e] at hlt; exact lt_irrefl _ hlt
    rcases lt_or_gt_of_ne (fun e => hxy (hg hx hy e)) with hg' | hg'
    · obtain ⟨C, hCT, hC, hxC, hCmax, hcard⟩ := chA_spec T f g hx
      have hyC : y ∉ C := fun hyC => by have := hCmax y hyC; omega
      have hI' : IncCh f g (insert y C) := by
        intro a ha b hb hab
        rcases mem_insert.mp ha with ha' | ha' <;> rcases mem_insert.mp hb with hb' | hb'
        · rw [ha', hb'] at hab; exact absurd hab (lt_irrefl _)
        · rw [ha'] at hab; have := hCmax b hb'; omega
        · rw [hb']
          by_cases hax : a = x
          · rw [hax]; exact hg'
          · have h1 := hCmax a ha'
            have h2 : f a ≠ f x := fun e => hax (hf (hCT ha') hx e)
            exact (hC a ha' x hxC (lt_of_le_of_ne h1 h2)).trans hg'
        · exact hC a ha' b hb' hab
      have := chA_ge (T := T) (insert_subset hy hCT) hI' (mem_insert_self y C) (by
        intro z hz
        rcases mem_insert.mp hz with hz' | hz'
        · rw [hz']
        · have := hCmax z hz'; omega)
      rw [card_insert_of_notMem hyC] at this; omega
    · obtain ⟨C, hCT, hC, hxC, hCmax, hcard⟩ := chD_spec T f g hx
      have hyC : y ∉ C := fun hyC => by have := hCmax y hyC; omega
      have hI' : DecCh f g (insert y C) := by
        intro a ha b hb hab
        rcases mem_insert.mp ha with ha' | ha' <;> rcases mem_insert.mp hb with hb' | hb'
        · rw [ha', hb'] at hab; exact absurd hab (lt_irrefl _)
        · rw [ha'] at hab; have := hCmax b hb'; omega
        · rw [hb']
          by_cases hax : a = x
          · rw [hax]; exact hg'
          · have h1 := hCmax a ha'
            have h2 : f a ≠ f x := fun e => hax (hf (hCT ha') hx e)
            exact hg'.trans (hC a ha' x hxC (lt_of_le_of_ne h1 h2))
        · exact hC a ha' b hb' hab
      have := chD_ge (T := T) (insert_subset hy hCT) hI' (mem_insert_self y C) (by
        intro z hz
        rcases mem_insert.mp hz with hz' | hz'
        · rw [hz']
        · have := hCmax z hz'; omega)
      rw [card_insert_of_notMem hyC] at this; omega
  have hinj : Set.InjOn (fun x => (chA T f g x, chD T f g x)) T := by
    intro x hx y hy e
    simp only [Prod.mk.injEq] at e
    by_contra hne
    rcases lt_or_gt_of_ne (fun e' => hne (hf hx hy e')) with h1 | h1
    · exact key x hx y hy h1 e.1 e.2
    · exact key y hy x hx h1 e.1.symm e.2.symm
  have := card_le_card_of_injOn (fun x => (chA T f g x, chD T f g x))
    (t := Icc 1 r ×ˢ Icc 1 s) (fun x hx => by
      simp only [coe_product, coe_Icc, Set.mem_prod, Set.mem_Icc]
      exact ⟨⟨chA_pos hx, bA x hx⟩, ⟨chD_pos hx, bD x hx⟩⟩) hinj
  rw [card_product, Nat.card_Icc, Nat.card_Icc] at this
  simp only [Nat.add_sub_cancel] at this
  omega

end ES

/-- `Forces K m B`: any `K + 1` caterpillars on more than `B` leaves agree on some `m` leaves,
that is, `κ_(K+1)(m) ≤ B + 1`. -/
def Forces (K m B : ℕ) : Prop :=
  ∀ (β : Type) [Fintype β] [DecidableEq β] (π : Fin (K + 1) → β → ℕ),
    (∀ i, Function.Injective (π i)) → B < Fintype.card β → ∃ S : Finset β, S.card = m ∧ Agree π S

/-- **Corollary 4(b) of AMR-2026-055, the recursion.** If `κ_k(m) ≤ B + 1`, then
`κ_(k+1)(m) ≤ B^2 + 1` (for `m ≥ 4`). -/
theorem forces_sq {K m B : ℕ} (hm : 4 ≤ m) (h : Forces K m B) : Forces (K + 1) m (B * B) := by
  intro β _ _ π hπ hcard
  have hU := erdos_szekeres (univ : Finset β) (π 0) (π (Fin.last _)) (hπ 0).injOn
    (hπ _).injOn B B (by rw [card_univ]; exact hcard)
  obtain ⟨U, hUc, hrel⟩ : ∃ U : Finset β, U.card = B + 1 ∧
      (IncCh (π 0) (π (Fin.last _)) U ∨ DecCh (π 0) (π (Fin.last _)) U) := by
    rcases hU with ⟨C, -, hc, hI⟩ | ⟨C, -, hc, hD⟩
    · exact ⟨C, hc, Or.inl hI⟩
    · exact ⟨C, hc, Or.inr hD⟩
  let π' : Fin (K + 1) → ↥U → ℕ := fun i x => π i.castSucc x.val
  have hπ' : ∀ i, Function.Injective (π' i) := fun i x y e => Subtype.val_injective (hπ _ e)
  have e0 : ∀ y : ↥U, π' 0 y = π 0 y.val := fun y => rfl
  obtain ⟨S', hS', hA'⟩ := h ↥U π' hπ' (by rw [Fintype.card_coe]; omega)
  obtain ⟨G', hG'⟩ := grouped_of_agree hm hπ' hS' hA'
  let G : β → ℤ := fun x => if hx : x ∈ U then G' ⟨x, hx⟩ else 0
  have hGv : ∀ y : ↥U, G y.val = G' y := fun y => by simp [G, y.2]
  have memS : ∀ x ∈ S'.map (Function.Embedding.subtype _), ∃ y ∈ S', y.val = x :=
    fun x hx => by obtain ⟨y, hy, rfl⟩ := mem_map.mp hx; exact ⟨y, hy, rfl⟩
  have vne : ∀ {y z : ↥U}, y.val ≠ z.val → y ≠ z := fun h e => h (by rw [e])
  refine ⟨S'.map (Function.Embedding.subtype _), by rw [card_map, hS'],
    agree_of_grouped (m := m) (G := G) ⟨by rw [card_map, hS'], ?_, ?_, ?_, ?_⟩⟩
  · intro x hx
    obtain ⟨y, hy, rfl⟩ := memS x hx
    rw [hGv]; exact hG'.2.1 y hy
  · intro x hx x' hx' hxx e
    obtain ⟨y, hy, rfl⟩ := memS x hx
    obtain ⟨y', hy', rfl⟩ := memS x' hx'
    simp only [hGv] at e ⊢
    exact hG'.2.2.1 y hy y' hy' (vne hxx) e
  · intro x hx x' hx' x'' hx'' h1 h2 h3 e1 e2
    obtain ⟨y, hy, rfl⟩ := memS x hx
    obtain ⟨y', hy', rfl⟩ := memS x' hx'
    obtain ⟨y'', hy'', rfl⟩ := memS x'' hx''
    rw [hGv, hGv] at e1; rw [hGv, hGv] at e2
    exact hG'.2.2.2.1 y hy y' hy' y'' hy'' (vne h1) (vne h2) (vne h3) e1 e2
  · intro l
    rcases Fin.eq_castSucc_or_eq_last l with ⟨i, rfl⟩ | rfl
    · rcases hG'.2.2.2.2 i with h1 | h1
      · refine Or.inl fun x hx x' hx' hlt => ?_
        obtain ⟨y, hy, rfl⟩ := memS x hx
        obtain ⟨y', hy', rfl⟩ := memS x' hx'
        rw [hGv, hGv] at hlt
        exact h1 y hy y' hy' hlt
      · refine Or.inr fun x hx x' hx' hlt => ?_
        obtain ⟨y, hy, rfl⟩ := memS x hx
        obtain ⟨y', hy', rfl⟩ := memS x' hx'
        rw [hGv, hGv] at hlt
        exact h1 y hy y' hy' hlt
    · rcases hG'.2.2.2.2 0 with h0 | h0 <;> rcases hrel with hr | hr
      · refine Or.inl fun x hx x' hx' hlt => ?_
        obtain ⟨y, hy, rfl⟩ := memS x hx
        obtain ⟨y', hy', rfl⟩ := memS x' hx'
        rw [hGv, hGv] at hlt
        exact hr _ y.2 _ y'.2 (h0 y hy y' hy' hlt)
      · refine Or.inr fun x hx x' hx' hlt => ?_
        obtain ⟨y, hy, rfl⟩ := memS x hx
        obtain ⟨y', hy', rfl⟩ := memS x' hx'
        rw [hGv, hGv] at hlt
        exact hr _ y.2 _ y'.2 (h0 y hy y' hy' hlt)
      · refine Or.inr fun x hx x' hx' hlt => ?_
        obtain ⟨y, hy, rfl⟩ := memS x hx
        obtain ⟨y', hy', rfl⟩ := memS x' hx'
        rw [hGv, hGv] at hlt
        exact hr _ y'.2 _ y.2 (h0 y hy y' hy' hlt)
      · refine Or.inl fun x hx x' hx' hlt => ?_
        obtain ⟨y, hy, rfl⟩ := memS x hx
        obtain ⟨y', hy', rfl⟩ := memS x' hx'
        rw [hGv, hGv] at hlt
        exact hr _ y'.2 _ y.2 (h0 y hy y' hy' hlt)

/-- Corollary 4(b) of AMR-2026-055 from a bound for two caterpillars: if `κ_2(m) ≤ B + 1`, then
`κ_k(m) ≤ B^(2^(k-2)) + 1` for all `k ≥ 2`. With `B = (m-3)(m+1)`, which is the upper bound of
Theorem 1 (not formalized here), this is Corollary 4(b). -/
theorem forces_pow {m B : ℕ} (hm : 4 ≤ m) (h : Forces 1 m B) :
    ∀ j, Forces (j + 1) m (B ^ (2 ^ j))
  | 0 => by simpa using h
  | j + 1 => by
    have := forces_sq hm (forces_pow hm h j)
    rw [show B ^ 2 ^ (j + 1) = B ^ 2 ^ j * B ^ 2 ^ j by rw [pow_succ, pow_mul, sq]]
    exact this

/-! ### Sanity checks of the definitions -/

/-- Two caterpillars on four leaves that do not agree: `01|23` holds in the first, `02|13` in the
second. -/
example : ¬ Agree (![fun x => x.val, ![0, 2, 1, 3]] : Fin 2 → Fin 4 → ℕ) univ := by
  unfold Agree Q; decide

/-- The values of Theorem 3 quoted in the report: `κ_3(5) ≥ 55` and `κ_3(4) ≥ 10`. -/
example : Nr 5 (2 ^ 2 - 2) = 54 ∧ Nr 4 (2 ^ 2 - 2) = 9 := by decide

/-- Reversal and exchanges inside the two cherries do not change a caterpillar. -/
example : Agree (![fun x => x.val, ![1, 0, 3, 2], ![3, 2, 1, 0]] : Fin 3 → Fin 4 → ℕ) univ := by
  unfold Agree Q; decide

end Caterpillars

#print axioms Caterpillars.kappa_upper_config
#print axioms Caterpillars.kappa_upper
#print axioms Caterpillars.lemma5
#print axioms Caterpillars.prop8
#print axioms Caterpillars.theorem3
#print axioms Caterpillars.amr053_theorem1
#print axioms Caterpillars.forces_sq
#print axioms Caterpillars.forces_pow
