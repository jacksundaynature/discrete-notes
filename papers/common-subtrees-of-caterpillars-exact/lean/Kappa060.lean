/-
The number of leaves that force a common subtree of caterpillars (AMR-2026-060).

Main result, Theorem 1 of the report:

  `κ_k(m) = (m-3)^(2^(k-1) - 1) (m - 3 + 2^k) + 1`   for all `k ≥ 2`, `m ≥ 4`,

where `κ_k(m)` is the least `n` such that any `k` caterpillars on the same `n` leaves agree on
some set of `m` leaves.

* `kappa_eq`   : the equation, with `kappa K m` defined as an `sInf` (`k = K + 1`).
* `kappa060`   : the same as an upper bound (`Forces K m (Bnd K m)`) and a matching example.
* `upper060`, `lower060` : the two bounds for `m ≥ 5` (Proposition 3 with Lemma 2).
* `upper4_config` : the upper bound for `m = 4` (the remark at the end of Section 2).
* `lemma2_upper`, `lemma2_lower` : Lemma 2, `s(σ) = 1 + j(σ)`.
* `sval_eq`, `prop3` : Lemma 2 as an equation for `s(σ)` (an `sSup`), and Proposition 3 as
  stated in the report (added in version 3).

Added in version 3, at the end of the file: the results of AMR-2026-055 for `κ`, derived from
`kappa_eq`: `kappa2_eq` (its Theorem 1), `kappa_upper_bound` (Theorem 2), `kappa_gt_N`
(Theorem 3), `cor4a` and `cor4b` (Corollary 4).
* `ratio_eq`, `ratio_unbounded`, `kappa_expansion` : the consequences of Theorem 1 stated after it
  in AMR-2026-060; `loglog_limit` : the limit stated after Corollary 4 of AMR-2026-055 (added in
  version 4).
* `agree_iff_ueq` : `Agree π S` holds if and only if the caterpillars induce the same unrooted
  tree on `S`, with `qt_determ` (an unrooted binary tree is determined by its quartets); added in
  version 5, at the end of the file.
* `kappaT_eq` : Theorem 1 with `κ_k(m)` defined with agreement as in the report (`AgreeT`, the
  equality of the induced unrooted trees); `kappaT_eq_kappa`, `agreeT_iff`; added in version 6,
  at the end of the file.

The first part of the file (up to `Forces`) is the formalization of AMR-2026-055 that this
proof builds on: the quartet description `Agree`, `m`-configurations `Grouped` and Lemma 5
(`lemma5`), the labels `Lv` and `cv` of its Section 5, Proposition 8 (`prop8`) and Theorem 3
(`theorem3`), which gives the lower bound for `m = 4`.

Correspondence with the report:

* the caterpillars `π_1, …, π_k` (linear orders of the same points) : injective position
  functions `π : Fin k → α → ℕ` on a finite type `α`, with `k = K + 1`; the reference order
  `π_k` of the report is `π 0` here.
* the caterpillars agree on `S` : `Agree π S`, every quartet of distinct points of `S` is the
  same in all of them. That this is the equality of the restricted trees (as unrooted trees) is
  proved at the end of the file (`agree_iff_ueq`, added in version 5).
* type `ε ∈ {1,-1}^(k-1)` and the order `x <_ε y` : `ε : Fin K → Bool` and `lt' π ε x y`.
* `m`-configuration : `Grouped π m S G`, with the groups given by the values of `G`.
* pattern `σ : E → {L, H, M}` and "the orders satisfy `σ`" : `σ : (Fin K → Bool) → Pat` and
  `∀ ε, SatOn π C ε (σ ε)`; `j(σ)` is `jc σ`.
* `κ_k(m) - 1 = (m-3)^(2^(k-1) - 1) (m - 3 + 2^k)` : `Bnd K m`.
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

/-! ### Restriction to a subset of the leaves -/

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

/-- `Forces K m B`: any `K + 1` caterpillars on more than `B` leaves agree on some `m` leaves,
that is, `κ_(K+1)(m) ≤ B + 1`. -/
def Forces (K m B : ℕ) : Prop :=
  ∀ (β : Type) [Fintype β] [DecidableEq β] (π : Fin (K + 1) → β → ℕ),
    (∀ i, Function.Injective (π i)) → B < Fintype.card β → ∃ S : Finset β, S.card = m ∧ Agree π S

/-! ### Sanity checks of the definitions -/

/-- Two caterpillars on four leaves that do not agree: `01|23` holds in the first, `02|13` in the
second. -/
example : ¬ Agree (![fun x => x.val, ![0, 2, 1, 3]] : Fin 2 → Fin 4 → ℕ) univ := by
  unfold Agree Q; decide

/-- Reversal and exchanges inside the two cherries do not change a caterpillar. -/
example : Agree (![fun x => x.val, ![1, 0, 3, 2], ![3, 2, 1, 0]] : Fin 3 → Fin 4 → ℕ) univ := by
  unfold Agree Q; decide


/-! ## AMR-2026-060: the exact value of `κ_k(m)`

Notation: `E = Fin K → Bool` is the set of types, `N = 2^K = |E|`, `q = m - 3`, and
`Bnd K m = q^(N-1) (q + 2^(K+1))`, so that `κ_(K+1)(m) = Bnd K m + 1`. -/

section K060

/-- The three letters of a pattern: `L` (at most one point below each point), `M` (no pair of
this type) and `H` (at most one point above each point). -/
inductive Pat
  | L
  | M
  | H
  deriving DecidableEq

instance : Fintype Pat := ⟨{Pat.L, Pat.M, Pat.H}, fun p => by cases p <;> simp⟩

variable {α : Type*} [Fintype α] [DecidableEq α] {K : ℕ}

/-- The orders on `C` satisfy the letter `p` at the type `ε`. -/
def SatOn (π : Fin (K + 1) → α → ℕ) (C : Finset α) (ε : Fin K → Bool) : Pat → Prop
  | .L => ∀ y ∈ C, ∀ x ∈ C, ∀ x' ∈ C, lt' π ε x y → lt' π ε x' y → x = x'
  | .H => ∀ x ∈ C, ∀ y ∈ C, ∀ y' ∈ C, lt' π ε x y → lt' π ε x y' → y = y'
  | .M => ∀ x ∈ C, ∀ y ∈ C, ¬ lt' π ε x y

/-- `j(σ)`: the number of types with a letter other than `M`. -/
noncomputable def jc (σ : (Fin K → Bool) → Pat) : ℕ := #(univ.filter (fun ε => σ ε ≠ Pat.M))

/-! ### Ranks -/

lemma rk_lt_iff {S : Finset α} {f : α → ℕ} (hf : Function.Injective f) {a b : α} (ha : a ∈ S)
    (hb : b ∈ S) : rk S f a < rk S f b ↔ f a < f b := by
  constructor
  · intro h
    rcases lt_trichotomy (f a) (f b) with h1 | h1 | h1
    · exact h1
    · rw [hf h1] at h; exact absurd h (lt_irrefl _)
    · have := rk_lt hb h1; omega
  · exact rk_lt ha

lemma rk_le_imp {S : Finset α} {f : α → ℕ} {a b : α} (hb : b ∈ S)
    (h : rk S f a ≤ rk S f b) : f a ≤ f b := by
  by_contra h'
  have := rk_lt hb (not_le.mp h')
  omega

lemma card_filter_rk {S : Finset α} {f : α → ℕ} (hf : Function.Injective f) (P : ℕ → Prop)
    [DecidablePred P] :
    #(S.filter (fun a => P (rk S f a))) = #((range S.card).filter P) := by
  refine card_bij (fun a _ => rk S f a) ?_ ?_ ?_
  · intro a ha
    simp only [mem_filter, mem_range] at ha ⊢
    exact ⟨rk_lt_card ha.1, ha.2⟩
  · intro a ha b hb h
    exact rk_inj hf (mem_filter.mp ha).1 (mem_filter.mp hb).1 h
  · intro v hv
    simp only [mem_filter, mem_range] at hv
    obtain ⟨a, ha, rfl⟩ := rk_surj hf hv.1
    exact ⟨a, mem_filter.mpr ⟨ha, hv.2⟩, rfl⟩

/-- The first `r` points of `S` in the order `f`. -/
lemma card_low {S : Finset α} {f : α → ℕ} (hf : Function.Injective f) {r : ℕ} (hr : r ≤ S.card) :
    #(S.filter (fun a => rk S f a < r)) = r := by
  rw [card_filter_rk hf (fun v => v < r)]
  have : (range S.card).filter (fun v => v < r) = range r := by
    ext v; simp only [mem_filter, mem_range]; omega
  rw [this, card_range]

/-- The last `r` points of `S` in the order `f`. -/
lemma card_high {S : Finset α} {f : α → ℕ} (hf : Function.Injective f) {r : ℕ}
    (hr : r ≤ S.card) : #(S.filter (fun a => S.card - r ≤ rk S f a)) = r := by
  rw [card_filter_rk hf (fun v => S.card - r ≤ v)]
  have : (range S.card).filter (fun v => S.card - r ≤ v) = Ico (S.card - r) S.card := by
    ext v; simp only [mem_filter, mem_range, mem_Ico]; omega
  rw [this, Nat.card_Ico]; omega

/-! ### Lemma 2, upper bound: the weighted separation claim -/

/-- The types that begin with the first `i` letters of `δ`. -/
def Tset (i : ℕ) (δ : Fin K → Bool) : Finset (Fin K → Bool) :=
  univ.filter (fun ε => ∀ j : Fin K, j.val < i → ε j = δ j)

lemma mem_Tset {i : ℕ} {δ ε : Fin K → Bool} : ε ∈ Tset i δ ↔ ∀ j : Fin K, j.val < i → ε j = δ j := by
  simp [Tset]

lemma Tset_zero (δ : Fin K → Bool) : Tset 0 δ = univ := by
  ext ε; simp [Tset]

lemma Tset_K (δ : Fin K → Bool) : Tset K δ = {δ} := by
  ext ε
  simp only [mem_Tset, mem_singleton]
  constructor
  · intro h; funext j; exact h j j.isLt
  · rintro rfl j _; rfl

lemma Tset_succ {i : ℕ} (hi : i < K) (δ : Fin K → Bool) (b : Bool) :
    Tset (i + 1) (Function.update δ ⟨i, hi⟩ b) = (Tset i δ).filter (fun ε => ε ⟨i, hi⟩ = b) := by
  ext ε
  simp only [mem_filter, mem_Tset]
  constructor
  · intro h
    refine ⟨fun j hj => ?_, ?_⟩
    · have hne : j ≠ ⟨i, hi⟩ := fun e => by subst e; simp at hj
      have := h j (by omega)
      rwa [Function.update_of_ne hne] at this
    · have := h ⟨i, hi⟩ (by simp)
      rwa [Function.update_self] at this
  · rintro ⟨h, hb⟩ j hj
    by_cases e : j = ⟨i, hi⟩
    · subst e; rw [Function.update_self]; exact hb
    · rw [Function.update_of_ne e]
      exact h j (by have : j.val ≠ i := fun h' => e (Fin.ext h'); omega)

lemma sum_Tset_split {i : ℕ} (hi : i < K) (δ : Fin K → Bool) (w : (Fin K → Bool) → ℕ) :
    ∑ ε ∈ Tset i δ, w ε = ∑ ε ∈ Tset (i + 1) (Function.update δ ⟨i, hi⟩ true), w ε +
      ∑ ε ∈ Tset (i + 1) (Function.update δ ⟨i, hi⟩ false), w ε := by
  rw [Tset_succ hi, Tset_succ hi,
    ← sum_filter_add_sum_filter_not (Tset i δ) (fun ε => ε ⟨i, hi⟩ = true)]
  congr 1
  refine sum_congr ?_ (fun _ _ => rfl)
  ext ε; simp

/-- `A →_δ B` for the first `i` letters of `δ`: all points of `A` are before all points of `B`
in `π 0`, and before or after them in `π (j+1)` according to `δ j`, for `j < i`. -/
def Sep (π : Fin (K + 1) → α → ℕ) (i : ℕ) (δ : Fin K → Bool) (A B : Finset α) : Prop :=
  ∀ a ∈ A, ∀ b ∈ B, π 0 a < π 0 b ∧
    ∀ j : Fin K, j.val < i → if δ j then π j.succ a < π j.succ b else π j.succ b < π j.succ a

/-- **The claim in the proof of Lemma 2**, with arbitrary weights `wl`, `wh` for the lower and
the upper side. If at a full type `δ` no `A` with `wl δ + 1` points is `δ`-below a `B` with
`wh δ + 1` points, then for every prefix no `A →_δ B` exists whose sizes exceed the summed
weights. -/
lemma wclaim {π : Fin (K + 1) → α → ℕ} (hπ : ∀ i, Function.Injective (π i)) (C : Finset α)
    (wl wh : (Fin K → Bool) → ℕ)
    (hbase : ∀ δ (A B : Finset α), A ⊆ C → B ⊆ C → (∀ a ∈ A, ∀ b ∈ B, lt' π δ a b) →
      wl δ + 1 ≤ A.card → wh δ + 1 ≤ B.card → False) :
    ∀ n i (δ : Fin K → Bool) (A B : Finset α), i + n = K → A ⊆ C → B ⊆ C → Sep π i δ A B →
      (∑ ε ∈ Tset i δ, wl ε) + 1 ≤ A.card → (∑ ε ∈ Tset i δ, wh ε) + 1 ≤ B.card → False := by
  intro n
  induction n with
  | zero =>
    intro i δ A B hi hA hB hs hl hh
    simp only [Nat.add_zero] at hi
    subst hi
    rw [Tset_K, sum_singleton] at hl hh
    exact hbase δ A B hA hB
      (fun a ha b hb => ⟨(hs a ha b hb).1, fun j => (hs a ha b hb).2 j j.isLt⟩) hl hh
  | succ n ih =>
    intro i δ A B hi hA hB hs hl hh
    have hiK : i < K := by omega
    rw [sum_Tset_split hiK] at hl hh
    set ii : Fin K := ⟨i, hiK⟩ with hii
    set lp := ∑ ε ∈ Tset (i + 1) (Function.update δ ii true), wl ε
    set lm := ∑ ε ∈ Tset (i + 1) (Function.update δ ii false), wl ε
    set hp := ∑ ε ∈ Tset (i + 1) (Function.update δ ii true), wh ε
    set hm := ∑ ε ∈ Tset (i + 1) (Function.update δ ii false), wh ε
    set f := π ii.succ with hf
    have hfi : Function.Injective f := hπ _
    set Ap := A.filter (fun a => rk A f a < lp + 1)
    set Am := A.filter (fun a => A.card - (lm + 1) ≤ rk A f a)
    set Bp := B.filter (fun b => B.card - (hp + 1) ≤ rk B f b)
    set Bm := B.filter (fun b => rk B f b < hm + 1)
    have cAp : Ap.card = lp + 1 := card_low hfi (by omega)
    have cAm : Am.card = lm + 1 := card_high hfi (by omega)
    have cBp : Bp.card = hp + 1 := card_high hfi (by omega)
    have cBm : Bm.card = hm + 1 := card_low hfi (by omega)
    have hsep : ∀ (A' B' : Finset α), A' ⊆ A → B' ⊆ B → ∀ b0 : Bool,
        (∀ a ∈ A', ∀ b ∈ B', if b0 then f a < f b else f b < f a) →
        Sep π (i + 1) (Function.update δ ii b0) A' B' := by
      intro A' B' hA' hB' b0 hfab a ha b hb
      refine ⟨(hs a (hA' ha) b (hB' hb)).1, fun j hj => ?_⟩
      by_cases e : j = ii
      · subst e; rw [Function.update_self]; exact hfab a ha b hb
      · rw [Function.update_of_ne e]
        exact (hs a (hA' ha) b (hB' hb)).2 j
          (by have : j.val ≠ i := fun h' => e (Fin.ext h'); omega)
    by_cases hcase : ∀ a ∈ Ap, ∀ b ∈ Bp, f a < f b
    · exact ih (i + 1) _ Ap Bp (by omega) ((filter_subset _ _).trans hA)
        ((filter_subset _ _).trans hB)
        (hsep Ap Bp (filter_subset _ _) (filter_subset _ _) true (by simpa using hcase))
        (by omega) (by omega)
    · push_neg at hcase
      obtain ⟨a, ha, b, hb, hba⟩ := hcase
      have haA := (mem_filter.mp ha).1
      have hbB := (mem_filter.mp hb).1
      have hab : f a ≠ f b := fun e => by
        have := (hs a haA b hbB).1
        rw [hfi e] at this; exact lt_irrefl _ this
      have hba' : f b < f a := lt_of_le_of_ne hba (Ne.symm hab)
      refine ih (i + 1) _ Am Bm (by omega) ((filter_subset _ _).trans hA)
        ((filter_subset _ _).trans hB)
        (hsep Am Bm (filter_subset _ _) (filter_subset _ _) false ?_) (by omega) (by omega)
      intro a' ha' b' hb'
      simp only [Bool.false_eq_true, if_false]
      have ra := (mem_filter.mp ha).2
      have ra' := (mem_filter.mp ha').2
      have rb := (mem_filter.mp hb).2
      have rb' := (mem_filter.mp hb').2
      have h1 : f b' ≤ f b := rk_le_imp hbB (by omega)
      have h2 : f a ≤ f a' := rk_le_imp (mem_filter.mp ha').1 (by omega)
      omega

/-- **Lemma 2, upper bound.** If the orders on `C` satisfy the pattern `σ`, then
`|C| ≤ 1 + j(σ)`. -/
theorem lemma2_upper {π : Fin (K + 1) → α → ℕ} (hπ : ∀ i, Function.Injective (π i))
    (C : Finset α) (σ : (Fin K → Bool) → Pat) (hs : ∀ ε, SatOn π C ε (σ ε)) :
    C.card ≤ 1 + jc σ := by
  by_contra hlt
  push_neg at hlt
  set wl : (Fin K → Bool) → ℕ := fun ε => if σ ε = Pat.L then 1 else 0 with hwl
  set wh : (Fin K → Bool) → ℕ := fun ε => if σ ε = Pat.H then 1 else 0 with hwh
  have hsum : (∑ ε, wl ε) + (∑ ε, wh ε) = jc σ := by
    rw [← sum_add_distrib, jc, card_filter]
    refine sum_congr rfl fun ε _ => ?_
    simp only [hwl, hwh]
    cases σ ε <;> simp
  have hbase : ∀ δ (A B : Finset α), A ⊆ C → B ⊆ C → (∀ a ∈ A, ∀ b ∈ B, lt' π δ a b) →
      wl δ + 1 ≤ A.card → wh δ + 1 ≤ B.card → False := by
    intro δ A B hA hB hab hla hhb
    have hsd := hs δ
    simp only [hwl, hwh] at hla hhb
    revert hsd hla hhb
    cases σ δ with
    | L =>
      intro hsd hla hhb
      rw [if_pos rfl] at hla; rw [if_neg (by decide)] at hhb
      obtain ⟨a, ha, a', ha', hne⟩ := one_lt_card.mp (show 1 < A.card by omega)
      obtain ⟨b, hb⟩ := card_pos.mp (show 0 < B.card by omega)
      exact hne (hsd b (hB hb) a (hA ha) a' (hA ha') (hab a ha b hb) (hab a' ha' b hb))
    | H =>
      intro hsd hla hhb
      rw [if_pos rfl] at hhb; rw [if_neg (by decide)] at hla
      obtain ⟨b, hb, b', hb', hne⟩ := one_lt_card.mp (show 1 < B.card by omega)
      obtain ⟨a, ha⟩ := card_pos.mp (show 0 < A.card by omega)
      exact hne (hsd a (hA ha) b (hB hb) b' (hB hb') (hab a ha b hb) (hab a ha b' hb'))
    | M =>
      intro hsd hla hhb
      rw [if_neg (by decide)] at hla hhb
      obtain ⟨a, ha⟩ := card_pos.mp (show 0 < A.card by omega)
      obtain ⟨b, hb⟩ := card_pos.mp (show 0 < B.card by omega)
      exact hsd a (hA ha) b (hB hb) (hab a ha b hb)
  set l := ∑ ε, wl ε
  set h := ∑ ε, wh ε
  set A := C.filter (fun a => rk C (π 0) a < l + 1)
  set B := C.filter (fun b => C.card - (h + 1) ≤ rk C (π 0) b)
  have cA : A.card = l + 1 := card_low (hπ 0) (by omega)
  have cB : B.card = h + 1 := card_high (hπ 0) (by omega)
  refine wclaim hπ C wl wh hbase K 0 (fun _ => true) A B (by omega) (filter_subset _ _)
    (filter_subset _ _) ?_ (by rw [Tset_zero]; omega) (by rw [Tset_zero]; omega)
  intro a ha b hb
  refine ⟨?_, fun j hj => absurd hj (by omega)⟩
  have ra := (mem_filter.mp ha).2
  have rb := (mem_filter.mp hb).2
  exact (rk_lt_iff (hπ 0) (mem_filter.mp ha).1 (mem_filter.mp hb).1).mp (by omega)

end K060

/-! ### Proposition 3, upper bound -/

section K060up

variable {α : Type*} [Fintype α] [DecidableEq α] {K : ℕ}

/-- `κ_(K+1)(m) - 1 = (m-3)^(2^K - 1) (m - 3 + 2^(K+1))`. -/
def Bnd (K m : ℕ) : ℕ := (m - 3) ^ (2 ^ K - 1) * (m - 3 + 2 ^ (K + 1))

lemma Bnd_eq (K m : ℕ) :
    (m - 3) ^ (2 ^ K) + 2 ^ K * (2 * (m - 3) ^ (2 ^ K - 1)) = Bnd K m := by
  obtain ⟨t, ht⟩ : ∃ t, 2 ^ K = t + 1 := ⟨2 ^ K - 1, by have := Nat.one_le_two_pow (n := K); omega⟩
  unfold Bnd
  rw [pow_succ 2 K, ht, Nat.add_sub_cancel]
  ring

/-- The number of maps `v : ι → Fin q` with `v i0 ∈ T`. -/
lemma card_letter {ι : Type*} [Fintype ι] [DecidableEq ι] (q : ℕ) (i0 : ι) (T : Finset (Fin q)) :
    #(univ.filter (fun v : ι → Fin q => v i0 ∈ T)) = T.card * q ^ (Fintype.card ι - 1) := by
  rw [card_eq_sum_card_fiberwise (f := fun v : ι → Fin q => v i0) (t := T)
    (by intro v hv; simpa using hv)]
  refine sum_const_nat fun x hx => ?_
  have := Fintype.card_filter_piFinset_const_eq_of_mem (univ : Finset (Fin q)) i0 (mem_univ x)
  rw [Fintype.piFinset_univ, card_univ, Fintype.card_fin] at this
  rw [← this]
  congr 1
  ext v
  simp only [mem_filter, mem_univ, true_and]
  constructor
  · rintro ⟨_, h⟩; exact h
  · intro h; exact ⟨h ▸ hx, h⟩

/-- A set whose groups are ordered in the type `δ` is an `m`-configuration. -/
lemma grouped_of_lt' {m : ℕ} {π : Fin (K + 1) → α → ℕ} {S : Finset α} {G : α → ℤ}
    {δ : Fin K → Bool} (hc : S.card = m) (hr : ∀ a ∈ S, 1 ≤ G a ∧ G a ≤ (m : ℤ) - 2)
    (ht : ∀ a ∈ S, ∀ b ∈ S, a ≠ b → G a = G b → G a = 1 ∨ G a = (m : ℤ) - 2) (h3 : T1 S G)
    (hlt : ∀ a ∈ S, ∀ b ∈ S, G a < G b → lt' π δ a b) : Grouped π m S G := by
  refine ⟨hc, hr, ht, h3, fun l => ?_⟩
  refine Fin.cases ?_ (fun i => ?_) l
  · exact Or.inl fun a ha b hb h => (hlt a ha b hb h).1
  · by_cases hε : δ i = true
    · refine Or.inl fun a ha b hb h => ?_
      have := (hlt a ha b hb h).2 i
      rwa [if_pos hε] at this
    · refine Or.inr fun a ha b hb h => ?_
      have := (hlt a ha b hb h).2 i
      rwa [if_neg hε] at this

/-- Two points that are both `δ`-below two other points form a `4`-configuration. -/
lemma grouped4 {π : Fin (K + 1) → α → ℕ} {δ : Fin K → Bool} {a a' b b' : α} (haa : a ≠ a')
    (hbb : b ≠ b') (h1 : lt' π δ a b) (h2 : lt' π δ a b') (h3 : lt' π δ a' b)
    (h4 : lt' π δ a' b') : ∃ (S : Finset α) (G : α → ℤ), Grouped π 4 S G := by
  have n1 := lt'_ne h1; have n2 := lt'_ne h2; have n3 := lt'_ne h3; have n4 := lt'_ne h4
  set G : α → ℤ := fun z => if z = b ∨ z = b' then 2 else 1 with hG
  have Ga : G a = 1 := by simp [hG, n1, n2]
  have Ga' : G a' = 1 := by simp [hG, n3, n4]
  have Gb : G b = 2 := by simp [hG]
  have Gb' : G b' = 2 := by simp [hG]
  refine ⟨{a, a', b, b'}, G, grouped_of_lt' (δ := δ) ?_ ?_ ?_ ?_ ?_⟩
  · rw [card_insert_of_notMem (by simp [haa, n1, n2]), card_insert_of_notMem (by simp [n3, n4]),
      card_insert_of_notMem (by simp [hbb]), card_singleton]
  · intro z hz
    simp only [mem_insert, mem_singleton] at hz
    rcases hz with rfl | rfl | rfl | rfl <;> simp only [Ga, Ga', Gb, Gb'] <;> norm_num
  · intro z hz z' _ _ _
    simp only [mem_insert, mem_singleton] at hz
    rcases hz with rfl | rfl | rfl | rfl <;> simp only [Ga, Ga', Gb, Gb'] <;> norm_num
  · intro x hx y hy z hz hxy hyz hxz e1 e2
    simp only [mem_insert, mem_singleton] at hx hy hz
    rcases hx with rfl | rfl | rfl | rfl <;> rcases hy with rfl | rfl | rfl | rfl <;>
      rcases hz with rfl | rfl | rfl | rfl <;> simp_all
  · intro x hx y hy hxy
    simp only [mem_insert, mem_singleton] at hx hy
    rcases hx with rfl | rfl | rfl | rfl <;> rcases hy with rfl | rfl | rfl | rfl <;>
      simp only [Ga, Ga', Gb, Gb'] at hxy <;> first | assumption | (norm_num at hxy)

/-- **Proposition 3, upper bound, with configurations.** For `m ≥ 5`, `k = K + 1` orders on
more than `Bnd K m` points have an `m`-configuration. -/
theorem upper060_config (K m : ℕ) (hm : 5 ≤ m) (π : Fin (K + 1) → α → ℕ)
    (hπ : ∀ i, Function.Injective (π i)) (hn : Bnd K m < Fintype.card α) :
    ∃ (S : Finset α) (G : α → ℤ), Grouped π m S G := by
  by_contra hno
  have noconf : ∀ (ε : Fin K → Bool) (x y y' : α), Lv π ε (m - 5) x → lt' π ε x y →
      lt' π ε x y' → y ≠ y' → False :=
    fun ε x y y' h1 h2 h3 h4 => hno (config hm h1 h2 h3 h4)
  let cl : α → (Fin K → Bool) → Fin (m - 3) := fun x ε =>
    ⟨cv π m ε x, by have := cv_le (π := π) m ε x; omega⟩
  -- the letters `1` and top of the report are the values `0` and `m - 4` here
  set T : Finset (Fin (m - 3)) := univ.filter (fun z => z.val = 0 ∨ z.val = m - 4) with hT
  have hTc : T.card = 2 := by
    rw [card_eq_two]
    refine ⟨⟨0, by omega⟩, ⟨m - 4, by omega⟩, fun e => by simp at e; omega, ?_⟩
    ext z
    simp only [hT, mem_filter, mem_univ, true_and, mem_insert, mem_singleton]
    constructor
    · rintro (h | h)
      · left; exact Fin.ext h
      · right; exact Fin.ext h
    · rintro (rfl | rfl)
      · left; rfl
      · right; rfl
  let pat : ((Fin K → Bool) → Fin (m - 3)) → (Fin K → Bool) → Pat := fun v ε =>
    if (v ε).val = 0 then Pat.L else if (v ε).val = m - 4 then Pat.H else Pat.M
  have fiber : ∀ v, #(univ.filter (fun x => cl x = v)) ≤ 1 + #(univ.filter (fun ε => v ε ∈ T)) := by
    intro v
    set C := univ.filter (fun x => cl x = v) with hC
    have hcv : ∀ ε, ∀ x ∈ C, cv π m ε x = (v ε).val := by
      intro ε x hx
      have := congrFun (mem_filter.mp hx).2 ε
      exact congrArg Fin.val this
    refine (lemma2_upper hπ C (pat v) ?_).trans (le_of_eq ?_)
    · intro ε
      have hvle : (v ε).val ≤ m - 4 := by have := (v ε).isLt; omega
      simp only [pat]
      split_ifs with h0 htop
      · simp only [SatOn]
        intro y hy x hx x' hx' h1 h2
        by_contra hne
        have hL : Lv π ε 0 y := ⟨x, x', hne, h1, h2⟩
        have := (Lv_iff (m := m) (by omega)).mp hL
        rw [hcv ε y hy, h0] at this
        exact lt_irrefl _ this
      · simp only [SatOn]
        intro x hx y hy y' hy' h1 h2
        by_contra hne
        have hL : Lv π ε (m - 5) x :=
          (Lv_iff (m := m) (by omega)).mpr (by rw [hcv ε x hx]; omega)
        exact noconf ε x y y' hL h1 h2 hne
      · simp only [SatOn]
        intro x hx y hy h
        have hLx : Lv π ε ((v ε).val - 1) x :=
          (Lv_iff (m := m) (by omega)).mpr (by rw [hcv ε _ hx]; omega)
        have hLy : Lv π ε ((v ε).val - 1 + 1) y := ⟨x, h, hLx⟩
        have := (Lv_iff (m := m) (by omega)).mp hLy
        rw [hcv ε _ hy] at this
        omega
    · unfold jc
      congr 2
      ext ε
      simp only [mem_filter, mem_univ, true_and, hT, pat]
      split_ifs with h0 htop
      · simp [h0]
      · simp [h0, htop]
      · simp [h0, htop]
  have hcard : Fintype.card α = ∑ v, #(univ.filter (fun x => cl x = v)) := by
    rw [← card_univ]; exact card_eq_sum_card_fiberwise (by intro x _; exact mem_univ _)
  have h1 : ∑ v, #(univ.filter (fun x => cl x = v)) ≤
      ∑ v : (Fin K → Bool) → Fin (m - 3), (1 + #(univ.filter (fun ε => v ε ∈ T))) :=
    sum_le_sum fun v _ => fiber v
  have h2 : ∑ v : (Fin K → Bool) → Fin (m - 3), (1 + #(univ.filter (fun ε => v ε ∈ T))) =
      (m - 3) ^ (2 ^ K) + 2 ^ K * (2 * (m - 3) ^ (2 ^ K - 1)) := by
    rw [sum_add_distrib]
    congr 1
    · simp [Fintype.card_fun]
    · rw [show ∑ v : (Fin K → Bool) → Fin (m - 3), #(univ.filter (fun ε => v ε ∈ T)) =
          ∑ ε : Fin K → Bool, #(univ.filter (fun v : (Fin K → Bool) → Fin (m - 3) => v ε ∈ T))
          from by simp only [card_eq_sum_ones, sum_filter]; exact sum_comm]
      rw [sum_const_nat (m := 2 * (m - 3) ^ (2 ^ K - 1))]
      · simp [Fintype.card_fun]
      · intro ε _
        rw [card_letter, hTc]
        simp [Fintype.card_fun]
  have := Bnd_eq K m
  omega

/-- **Theorem 1, upper bound, for `m ≥ 5`.** If `k = K + 1` caterpillars on the same leaves are
given by injective position functions and there are more than
`(m-3)^(2^K - 1) (m - 3 + 2^(K+1))` leaves, they agree on some set of `m` leaves. -/
theorem upper060 (K m : ℕ) (hm : 5 ≤ m) (π : Fin (K + 1) → α → ℕ)
    (hπ : ∀ i, Function.Injective (π i)) (hn : Bnd K m < Fintype.card α) :
    ∃ S : Finset α, S.card = m ∧ Agree π S := by
  obtain ⟨S, G, h⟩ := upper060_config K m hm π hπ hn
  exact ⟨S, h.1, agree_of_grouped h⟩

/-- **The case `m = 4` (upper bound).** `k = K + 1` orders on more than `2^(K+1) + 1` points
have a `4`-configuration (the remark at the end of Section 2 of the report). -/
theorem upper4_config (K : ℕ) (π : Fin (K + 1) → α → ℕ) (hπ : ∀ i, Function.Injective (π i))
    (hn : 2 ^ (K + 1) + 1 < Fintype.card α) : ∃ (S : Finset α) (G : α → ℤ), Grouped π 4 S G := by
  by_contra hno
  have hbase : ∀ δ (A B : Finset α), A ⊆ univ → B ⊆ univ → (∀ a ∈ A, ∀ b ∈ B, lt' π δ a b) →
      1 + 1 ≤ A.card → 1 + 1 ≤ B.card → False := by
    intro δ A B _ _ hab hA hB
    obtain ⟨a, ha, a', ha', hna⟩ := one_lt_card.mp (show 1 < A.card by omega)
    obtain ⟨b, hb, b', hb', hnb⟩ := one_lt_card.mp (show 1 < B.card by omega)
    exact hno (grouped4 hna hnb (hab a ha b hb) (hab a ha b' hb') (hab a' ha' b hb)
      (hab a' ha' b' hb'))
  have hs : ∑ _ε ∈ Tset 0 (fun _ : Fin K => true), (1 : ℕ) = 2 ^ K := by
    simp [Tset_zero, Fintype.card_fun]
  have h2 : 2 ^ (K + 1) = 2 * 2 ^ K := by ring
  set A := (univ : Finset α).filter (fun a => rk univ (π 0) a < 2 ^ K + 1)
  set B := (univ : Finset α).filter (fun b => (univ : Finset α).card - (2 ^ K + 1) ≤ rk univ (π 0) b)
  have hu : (univ : Finset α).card = Fintype.card α := card_univ
  have cA : A.card = 2 ^ K + 1 := card_low (hπ 0) (by omega)
  have cB : B.card = 2 ^ K + 1 := card_high (hπ 0) (by omega)
  refine wclaim hπ univ (fun _ => 1) (fun _ => 1) hbase K 0 (fun _ => true) A B (by omega)
    (subset_univ _) (subset_univ _) ?_ (by rw [hs]; omega) (by rw [hs]; omega)
  intro a ha b hb
  refine ⟨?_, fun j hj => absurd hj (by omega)⟩
  have ra := (mem_filter.mp ha).2
  have rb := (mem_filter.mp hb).2
  exact (rk_lt_iff (hπ 0) (mem_filter.mp ha).1 (mem_filter.mp hb).1).mp (by omega)

end K060up

/-! ### Lemma 2, lower bound -/

section K060low

variable {K : ℕ}

/-- `j(σ)` as the number of elements of a type. -/
abbrev Jc (σ : (Fin K → Bool) → Pat) : ℕ := Fintype.card {ε // σ ε ≠ Pat.M}

/-- The types with a letter other than `M`, numbered `ε_1, …, ε_j` (here `0, …, j-1`). -/
noncomputable def tyE (σ : (Fin K → Bool) → Pat) : Fin (Jc σ) ≃ {ε // σ ε ≠ Pat.M} :=
  (Fintype.equivFin _).symm

/-- Whether the point `p_(t+1)` is put after the earlier points in the order `l`: it is
`ε`-above them if the letter is `H` and `ε`-below them if it is `L`. -/
noncomputable def l2up (σ : (Fin K → Bool) → Pat) (l : Fin (K + 1)) (t : Fin (Jc σ)) : Bool :=
  if σ (tyE σ t).1 = Pat.H then dir (tyE σ t).1 l else !dir (tyE σ t).1 l

/-- The index of a point: `p_0 = none`, `p_(t+1) = some t`. -/
def l2idx {j : ℕ} : Option (Fin j) → ℕ
  | none => 0
  | some t => t.val + 1

/-- The orders of the lower bound of Lemma 2: `p_0` in the middle, and each later point at the
end or at the beginning of the earlier ones. -/
noncomputable def l2pos (σ : (Fin K → Bool) → Pat) (l : Fin (K + 1)) : Option (Fin (Jc σ)) → ℕ
  | none => Jc σ + 1
  | some t => if l2up σ l t then Jc σ + 1 + (t.val + 1) else Jc σ + 1 - (t.val + 1)

variable {σ : (Fin K → Bool) → Pat}

lemma l2pos_some (l : Fin (K + 1)) (t : Fin (Jc σ)) : l2pos σ l (some t) =
    if l2up σ l t then Jc σ + 1 + (t.val + 1) else Jc σ + 1 - (t.val + 1) := rfl

lemma l2pos_range (l : Fin (K + 1)) (x : Option (Fin (Jc σ))) :
    Jc σ + 1 - l2idx x ≤ l2pos σ l x ∧ l2pos σ l x ≤ Jc σ + 1 + l2idx x := by
  rcases x with _ | t
  · simp [l2pos, l2idx]
  · simp only [l2pos, l2idx]; split_ifs <;> omega

lemma l2idx_le (x : Option (Fin (Jc σ))) : l2idx x ≤ Jc σ := by
  rcases x with _ | t
  · simp [l2idx]
  · simp only [l2idx]; omega

lemma l2pos_up {l : Fin (K + 1)} {x : Option (Fin (Jc σ))} {t : Fin (Jc σ)}
    (hx : l2idx x < t.val + 1) : l2pos σ l x < l2pos σ l (some t) ↔ l2up σ l t = true := by
  have hr := l2pos_range (σ := σ) l x
  have ht := t.isLt
  constructor
  · intro h
    by_contra hu
    rw [l2pos_some, if_neg hu] at h
    omega
  · intro hu
    rw [l2pos_some, if_pos hu]
    omega

lemma l2pos_down {l : Fin (K + 1)} {x : Option (Fin (Jc σ))} {t : Fin (Jc σ)}
    (hx : l2idx x < t.val + 1) : l2pos σ l (some t) < l2pos σ l x ↔ l2up σ l t = false := by
  have hr := l2pos_range (σ := σ) l x
  have ht := t.isLt
  constructor
  · intro h
    by_contra hu
    simp only [Bool.not_eq_false] at hu
    rw [l2pos_some, if_pos hu] at h
    omega
  · intro hu
    rw [l2pos_some, hu]
    simp only [Bool.false_eq_true, if_false]
    omega

lemma l2pos_inj (l : Fin (K + 1)) : Function.Injective (l2pos σ l) := by
  intro x y h
  rcases x with _ | s <;> rcases y with _ | t
  · rfl
  · simp only [l2pos] at h; split_ifs at h <;> omega
  · simp only [l2pos] at h; split_ifs at h <;> omega
  · have hs := s.isLt; have ht := t.isLt
    simp only [l2pos] at h
    congr 1
    apply Fin.ext
    split_ifs at h <;> omega

lemma l2idx_inj {x y : Option (Fin (Jc σ))} (h : l2idx x = l2idx y) : x = y := by
  rcases x with _ | s <;> rcases y with _ | t <;> simp only [l2idx] at h
  · rfl
  · omega
  · omega
  · congr 1; exact Fin.ext (by omega)

/-- The type of a pair in the example of Lemma 2: a later point `p_(t+1)` is `ε_(t+1)`-above the
earlier points if the letter is `H`, and `ε_(t+1)`-below them if it is `L`. -/
lemma l2_type {ε : Fin K → Bool} {x y : Option (Fin (Jc σ))} (h : lt' (l2pos σ) ε x y) :
    (∃ t, y = some t ∧ (tyE σ t).1 = ε ∧ σ ε = Pat.H) ∨
      (∃ t, x = some t ∧ (tyE σ t).1 = ε ∧ σ ε = Pat.L) := by
  have hne : x ≠ y := lt'_ne h
  have hidx : l2idx x ≠ l2idx y := fun e => hne (l2idx_inj e)
  obtain ⟨h0, hi⟩ := h
  rcases Nat.lt_or_gt_of_ne hidx with hlt | hlt
  · -- `y` is the later point
    rcases y with _ | t
    · simp [l2idx] at hlt
    have hx : l2idx x < t.val + 1 := hlt
    have hu0 : l2up σ 0 t = true := (l2pos_up hx).mp h0
    have hui : ∀ i : Fin K, ε i = l2up σ i.succ t := by
      intro i
      have := hi i
      cases hε : ε i
      · rw [hε] at this; simp only [Bool.false_eq_true, if_false] at this
        exact ((l2pos_down hx).mp this).symm
      · rw [hε] at this; simp only [if_true] at this
        exact ((l2pos_up hx).mp this).symm
    have hM := (tyE σ t).2
    by_cases hH : σ (tyE σ t).1 = Pat.H
    · have hεt : (tyE σ t).1 = ε := by
        funext i
        rw [hui i]
        simp only [l2up, if_pos hH, dir_succ]
      left
      exact ⟨t, rfl, hεt, hεt ▸ hH⟩
    · simp only [l2up, if_neg hH, dir_zero] at hu0
      exact absurd hu0 (by decide)
  · -- `x` is the later point
    rcases x with _ | t
    · simp [l2idx] at hlt
    have hy : l2idx y < t.val + 1 := hlt
    have hu0 : l2up σ 0 t = false := (l2pos_down hy).mp h0
    have hui : ∀ i : Fin K, ε i = !l2up σ i.succ t := by
      intro i
      have := hi i
      cases hε : ε i
      · rw [hε] at this; simp only [Bool.false_eq_true, if_false] at this
        rw [(l2pos_up hy).mp this]; rfl
      · rw [hε] at this; simp only [if_true] at this
        rw [(l2pos_down hy).mp this]; rfl
    have hM := (tyE σ t).2
    by_cases hH : σ (tyE σ t).1 = Pat.H
    · simp only [l2up, if_pos hH, dir_zero] at hu0
      exact absurd hu0 (by decide)
    · have hL : σ (tyE σ t).1 = Pat.L := by
        revert hM hH; cases σ (tyE σ t).1 <;> simp
      have hεt : (tyE σ t).1 = ε := by
        funext i
        rw [hui i]
        simp only [l2up, if_neg hH, dir_succ, Bool.not_not]
      right
      exact ⟨t, rfl, hεt, hεt ▸ hL⟩

/-- **Lemma 2, lower bound.** For every pattern `σ` there are `k = K + 1` orders on `1 + j(σ)`
points that satisfy `σ`. -/
theorem lemma2_lower (σ : (Fin K → Bool) → Pat) :
    ∃ (β : Type) (_ : Fintype β) (_ : DecidableEq β) (π : Fin (K + 1) → β → ℕ),
      (∀ i, Function.Injective (π i)) ∧ Fintype.card β = 1 + jc σ ∧
      ∀ ε, SatOn π univ ε (σ ε) := by
  refine ⟨Option (Fin (Jc σ)), inferInstance, inferInstance, l2pos σ, l2pos_inj, ?_, ?_⟩
  · rw [Fintype.card_option, Fintype.card_fin, jc, Jc, Fintype.card_subtype]; ring
  · intro ε
    rcases hσ : σ ε with _ | _ | _
    · simp only [SatOn]
      intro y _ x _ x' _ h1 h2
      rcases l2_type h1 with ⟨t, -, -, hH⟩ | ⟨t, rfl, ht, -⟩
      · rw [hσ] at hH; exact absurd hH (by decide)
      rcases l2_type h2 with ⟨t', -, -, hH⟩ | ⟨t', rfl, ht', -⟩
      · rw [hσ] at hH; exact absurd hH (by decide)
      have : tyE σ t = tyE σ t' := Subtype.ext (ht.trans ht'.symm)
      rw [(tyE σ).injective this]
    · simp only [SatOn]
      intro x _ y _ h
      rcases l2_type h with ⟨_, _, _, hH⟩ | ⟨_, _, _, hL⟩
      · rw [hσ] at hH; exact absurd hH (by decide)
      · rw [hσ] at hL; exact absurd hL (by decide)
    · simp only [SatOn]
      intro x _ y _ y' _ h1 h2
      rcases l2_type h1 with ⟨t, rfl, ht, -⟩ | ⟨t, -, -, hL⟩
      swap
      · rw [hσ] at hL; exact absurd hL (by decide)
      rcases l2_type h2 with ⟨t', rfl, ht', -⟩ | ⟨t', -, -, hL⟩
      swap
      · rw [hσ] at hL; exact absurd hL (by decide)
      have : tyE σ t = tyE σ t' := Subtype.ext (ht.trans ht'.symm)
      rw [(tyE σ).injective this]

end K060low

/-! ### Proposition 3, lower bound: facts about configurations -/

section K060conf

variable {α : Type*} [Fintype α] [DecidableEq α] {K : ℕ}

/-- An `m`-configuration has a type: after reversing the groups if necessary, all pairs from
an earlier to a later group are `δ`-ordered for one `δ`. -/
lemma config_type {m : ℕ} {π : Fin (K + 1) → α → ℕ} {S : Finset α} {G0 : α → ℤ}
    (hG0 : Grouped π m S G0) : ∃ (G : α → ℤ) (δ : Fin K → Bool), Grouped π m S G ∧
      ∀ x ∈ S, ∀ y ∈ S, G x < G y → lt' π δ x y := by
  obtain ⟨G, hG, hinc0⟩ : ∃ G, Grouped π m S G ∧
      ∀ a ∈ S, ∀ b ∈ S, G a < G b → π 0 a < π 0 b := by
    rcases hG0.2.2.2.2 0 with h | h
    · exact ⟨G0, hG0, h⟩
    · refine ⟨_, grouped_flip hG0, fun a ha b hb hab => h b hb a ha ?_⟩
      omega
  obtain ⟨δ, hδ⟩ : ∃ δ : Fin K → Bool, ∀ i, δ i = true ↔
      ∀ a ∈ S, ∀ b ∈ S, G a < G b → π i.succ a < π i.succ b :=
    ⟨fun i => decide _, fun i => decide_eq_true_iff⟩
  refine ⟨G, δ, hG, fun x hx y hy h => ⟨hinc0 x hx y hy h, fun i => ?_⟩⟩
  by_cases hi : δ i = true
  · rw [if_pos hi]; exact (hδ i).mp hi x hx y hy h
  · rw [if_neg hi]
    rcases hG.2.2.2.2 i.succ with h' | h'
    · exact absurd ((hδ i).mpr h') hi
    · exact h' x hx y hy h

lemma SatOn_L {π : Fin (K + 1) → α → ℕ} {C : Finset α} {ε : Fin K → Bool} {p : Pat}
    (h : SatOn π C ε p) (hp : p = Pat.L) :
    ∀ y ∈ C, ∀ x ∈ C, ∀ x' ∈ C, lt' π ε x y → lt' π ε x' y → x = x' := by
  subst hp; exact h

lemma SatOn_H {π : Fin (K + 1) → α → ℕ} {C : Finset α} {ε : Fin K → Bool} {p : Pat}
    (h : SatOn π C ε p) (hp : p = Pat.H) :
    ∀ x ∈ C, ∀ y ∈ C, ∀ y' ∈ C, lt' π ε x y → lt' π ε x y' → y = y' := by
  subst hp; exact h

lemma SatOn_M {π : Fin (K + 1) → α → ℕ} {C : Finset α} {ε : Fin K → Bool} {p : Pat}
    (h : SatOn π C ε p) (hp : p = Pat.M) : ∀ x ∈ C, ∀ y ∈ C, ¬ lt' π ε x y := by
  subst hp; exact h

/-- Orders that satisfy a letter at every type have no `m`-configuration (`m ≥ 4`). -/
lemma noconf_full {m : ℕ} (hm : 4 ≤ m) {π : Fin (K + 1) → α → ℕ} (σ : (Fin K → Bool) → Pat)
    (hs : ∀ ε, SatOn π univ ε (σ ε)) : ∀ S G, ¬ Grouped π m S G := by
  intro S G0 hG0
  obtain ⟨G, δ, hG, hlt⟩ := config_type hG0
  obtain ⟨⟨u, hu, u', hu', huu, hGu, hGu'⟩, ⟨w, hw, w', hw', hww, hGw, hGw'⟩, -⟩ := fibers hm hG
  have h1 : G u < G w := by omega
  have h2 : G u' < G w := by omega
  have h3 : G u < G w' := by omega
  rcases hσ : σ δ with _ | _ | _
  · exact huu (SatOn_L (hs δ) hσ w (mem_univ _) u (mem_univ _) u' (mem_univ _)
      (hlt u hu w hw h1) (hlt u' hu' w hw h2))
  · exact SatOn_M (hs δ) hσ u (mem_univ _) w (mem_univ _) (hlt u hu w hw h1)
  · exact hww (SatOn_H (hs δ) hσ u (mem_univ _) w (mem_univ _) w' (mem_univ _)
      (hlt u hu w hw h1) (hlt u hu w' hw' h3))

/-- The counting at the end of the proof of Proposition 3: a quantity that increases strictly
from group to group cannot take only `m - 3` values. -/
lemma core_strict {m : ℕ} (hm : 4 ≤ m) {π : Fin (K + 1) → α → ℕ} {S : Finset α} {G : α → ℤ}
    (h : Grouped π m S G) (β : α → ℕ) (hmono : ∀ x ∈ S, ∀ y ∈ S, G x < G y → β x < β y)
    (hβ : ∀ x ∈ S, β x ≤ m - 4) : False := by
  obtain ⟨⟨u, hu, -, -, -, hGu, -⟩, ⟨w, hw, -, -, -, hGw, -⟩, hmid⟩ := fibers hm h
  have claim : ∀ v : ℕ, ∀ x ∈ S, G x = (v : ℤ) + 1 → v + 3 ≤ m → v ≤ β x := by
    intro v
    induction v with
    | zero => intro x _ _ _; omega
    | succ v ih =>
      intro x hx hGx hv
      obtain ⟨y, hy, hGy⟩ : ∃ y ∈ S, G y = (v : ℤ) + 1 := by
        rcases Nat.eq_zero_or_pos v with rfl | hpos
        · exact ⟨u, hu, by rw [hGu]; norm_num⟩
        · exact hmid ((v : ℤ) + 1) (by omega) (by push_cast at hGx ⊢; omega)
      have := ih y hy hGy (by omega)
      have := hmono y hy x hx (by push_cast at hGx; omega)
      omega
  have := claim (m - 3) w hw (by push_cast [show 3 ≤ m by omega]; omega) (by omega)
  have := hβ w hw
  omega

end K060conf

/-! ### Proposition 3, lower bound: one type at a time

The lexicographic construction of the report is built one position of the words at a time.
At the new type `e`, the blocks `0, …, q-1` are ordered in the type `e`; block `0` satisfies `L`
at `e`, block `q-1` satisfies `H`, and the blocks in between satisfy `M`. -/

section K060comp

variable {K : ℕ}

/-- The letter of block `b` at the new type. -/
def cls (q : ℕ) (b : Fin q) : Pat := if b.val = 0 then Pat.L else if b.val = q - 1 then Pat.H else Pat.M

variable (q : ℕ) (e : Fin K → Bool) (Bk : Pat → Type) [∀ p, Fintype (Bk p)]
  [∀ p, DecidableEq (Bk p)] (πk : (p : Pat) → Fin (K + 1) → Bk p → ℕ)

/-- The points of the new example: block `b` is a copy of the example for the letter
`cls q b`. -/
abbrev Cmp := Σ b : Fin q, Bk (cls q b)

/-- A bound for all positions inside the blocks. -/
def cMb : ℕ := 1 + ∑ p : Pat, ∑ l, ∑ y : Bk p, πk p l y

/-- The new orders: the blocks in the order `0, …, q-1` if `dir e l`, reversed otherwise, and
the old order inside each block. -/
def cpos (l : Fin (K + 1)) (z : Cmp q Bk) : ℕ :=
  (if dir e l then z.1.val else q - 1 - z.1.val) * cMb Bk πk + πk (cls q z.1) l z.2

variable {q e Bk πk}

lemma cinner_lt (p : Pat) (l : Fin (K + 1)) (y : Bk p) : πk p l y < cMb Bk πk := by
  unfold cMb
  have h1 : πk p l y ≤ ∑ y', πk p l y' :=
    single_le_sum (f := fun y' => πk p l y') (fun _ _ => Nat.zero_le _) (mem_univ y)
  have h2 : ∑ y', πk p l y' ≤ ∑ l', ∑ y', πk p l' y' :=
    single_le_sum (f := fun l' => ∑ y', πk p l' y') (fun _ _ => Nat.zero_le _) (mem_univ l)
  have h3 : ∑ l', ∑ y', πk p l' y' ≤ ∑ p', ∑ l', ∑ y', πk p' l' y' :=
    single_le_sum (f := fun p' => ∑ l', ∑ y', πk p' l' y') (fun _ _ => Nat.zero_le _) (mem_univ p)
  omega

lemma cpos_lt_same (l : Fin (K + 1)) (b : Fin q) (y y' : Bk (cls q b)) :
    cpos q e Bk πk l ⟨b, y⟩ < cpos q e Bk πk l ⟨b, y'⟩ ↔ πk (cls q b) l y < πk (cls q b) l y' := by
  unfold cpos
  exact Nat.add_lt_add_iff_left

lemma cpos_lt_diff (l : Fin (K + 1)) {z z' : Cmp q Bk} (h : z.1 ≠ z'.1) :
    cpos q e Bk πk l z < cpos q e Bk πk l z' ↔
      (if dir e l then z.1.val < z'.1.val else z'.1.val < z.1.val) := by
  unfold cpos
  rw [lex_lt (cinner_lt _ l _) (cinner_lt _ l _)]
  have := z.1.isLt; have := z'.1.isLt
  have hv : z.1.val ≠ z'.1.val := fun h' => h (Fin.ext h')
  split_ifs <;> constructor <;> intro <;> omega

lemma cpos_inj (hk : ∀ p l, Function.Injective (πk p l)) (l : Fin (K + 1)) :
    Function.Injective (cpos q e Bk πk l) := by
  intro z z' h
  obtain ⟨e1, e2⟩ := lex_eq (cinner_lt _ l _) (cinner_lt _ l _) h
  have hb : z.1 = z'.1 := by
    have := z.1.isLt; have := z'.1.isLt
    apply Fin.ext
    split_ifs at e1 <;> omega
  obtain ⟨b, y⟩ := z
  obtain ⟨b', y'⟩ := z'
  simp only at hb
  subst hb
  simp only at e2
  rw [hk _ l e2]

lemma clt'_same {δ : Fin K → Bool} (b : Fin q) (y y' : Bk (cls q b)) :
    lt' (cpos q e Bk πk) δ ⟨b, y⟩ ⟨b, y'⟩ ↔ lt' (πk (cls q b)) δ y y' := by
  unfold lt'
  simp only [cpos_lt_same]

lemma clt'_diff {δ : Fin K → Bool} {z z' : Cmp q Bk} (h : lt' (cpos q e Bk πk) δ z z')
    (hne : z.1 ≠ z'.1) : δ = e ∧ z.1.val < z'.1.val := by
  obtain ⟨h0, hi⟩ := h
  rw [cpos_lt_diff 0 hne, dir_zero] at h0
  simp only [if_true] at h0
  refine ⟨funext fun i => ?_, h0⟩
  have hi' := hi i
  by_cases hδi : δ i = true
  · rw [if_pos hδi, cpos_lt_diff _ hne, dir_succ] at hi'
    cases hε : e i
    · rw [hε] at hi'; simp at hi'; omega
    · rw [hδi]
  · rw [if_neg hδi, cpos_lt_diff _ (Ne.symm hne), dir_succ] at hi'
    cases hε : e i
    · simp at hδi; rw [hδi]
    · rw [hε] at hi'; simp at hi'; omega

end K060comp

section K060good

variable {K : ℕ}

/-- The invariant of the construction, for a partial pattern `ρ` (`none` at the types that are
not yet used): injective orders that satisfy `ρ` and have no `m`-configuration. -/
def Good {β : Type*} [Fintype β] [DecidableEq β] (m : ℕ) (π : Fin (K + 1) → β → ℕ)
    (ρ : (Fin K → Bool) → Option Pat) : Prop :=
  (∀ l, Function.Injective (π l)) ∧ (∀ ε p, ρ ε = some p → SatOn π univ ε p) ∧
    ∀ S G, ¬ Grouped π m S G

/-- **One step of the construction.** If the examples for the three letters at the new type `e`
are good for the extended patterns, the composed example is good for `ρ`. -/
theorem compose_good {m : ℕ} (hm : 5 ≤ m) {q : ℕ} (hq : q = m - 3) {e : Fin K → Bool}
    {Bk : Pat → Type} [∀ p, Fintype (Bk p)] [∀ p, DecidableEq (Bk p)]
    {πk : (p : Pat) → Fin (K + 1) → Bk p → ℕ} {ρ : (Fin K → Bool) → Option Pat}
    (hρe : ρ e = none) (hg : ∀ p, Good m (πk p) (Function.update ρ e (some p))) :
    Good m (cpos q e Bk πk) ρ := by
  have hk : ∀ p l, Function.Injective (πk p l) := fun p => (hg p).1
  have blockSat : ∀ b : Fin q, SatOn (πk (cls q b)) univ e (cls q b) :=
    fun b => (hg (cls q b)).2.1 e _ (by rw [Function.update_self])
  refine ⟨cpos_inj hk, ?_, ?_⟩
  · -- the letters at the old types
    intro ε p hρ
    have hne : ε ≠ e := fun h => by rw [h, hρe] at hρ; exact absurd hρ (by simp)
    have hin : ∀ b : Fin q, SatOn (πk (cls q b)) univ ε p :=
      fun b => (hg (cls q b)).2.1 ε p (by rw [Function.update_of_ne hne]; exact hρ)
    have sameb : ∀ {z z' : Cmp q Bk}, lt' (cpos q e Bk πk) ε z z' → z.1 = z'.1 := by
      intro z z' h
      by_contra hb
      exact hne (clt'_diff h hb).1
    cases p with
    | L =>
      simp only [SatOn]
      intro y _ x _ x' _ h1 h2
      have e1 := sameb h1; have e2 := sameb h2
      obtain ⟨b, y0⟩ := y; obtain ⟨b1, x0⟩ := x; obtain ⟨b2, x0'⟩ := x'
      simp only at e1 e2
      subst e1; subst e2
      rw [clt'_same] at h1 h2
      rw [SatOn_L (hin _) rfl y0 (mem_univ _) x0 (mem_univ _) x0' (mem_univ _) h1 h2]
    | H =>
      simp only [SatOn]
      intro x _ y _ y' _ h1 h2
      have e1 := sameb h1; have e2 := sameb h2
      obtain ⟨b, x0⟩ := x; obtain ⟨b1, y0⟩ := y; obtain ⟨b2, y0'⟩ := y'
      simp only at e1 e2
      subst e1; subst e2
      rw [clt'_same] at h1 h2
      rw [SatOn_H (hin _) rfl x0 (mem_univ _) y0 (mem_univ _) y0' (mem_univ _) h1 h2]
    | M =>
      simp only [SatOn]
      intro x _ y _ h
      have e1 := sameb h
      obtain ⟨b, x0⟩ := x; obtain ⟨b1, y0⟩ := y
      simp only at e1
      subst e1
      rw [clt'_same] at h
      exact SatOn_M (hin _) rfl x0 (mem_univ _) y0 (mem_univ _) h
  · -- no `m`-configuration
    intro S G0 hG0
    obtain ⟨G, δ, hG, hlt⟩ := config_type hG0
    obtain ⟨⟨u, hu, u', hu', huu, hGu, hGu'⟩, ⟨w, hw, w', hw', hww, hGw, hGw'⟩, hmid⟩ :=
      fibers (by omega) hG
    have hr := hG.2.1
    by_cases hδ : δ = e
    · rw [hδ] at hlt
      have key : ∀ x ∈ S, ∀ y ∈ S, G x < G y → x.1.val < y.1.val := by
        intro x hx y hy hxy
        have hl := hlt x hx y hy hxy
        by_cases hb : x.1 = y.1
        · exfalso
          have hGx := hr x hx
          have hGy := hr y hy
          obtain ⟨b, x0⟩ := x
          obtain ⟨b', y0⟩ := y
          simp only at hb
          subst hb
          rw [clt'_same] at hl
          by_cases h0 : b.val = 0
          · -- block `0` (letter `L`): both points of the first group are below `y`
            have hL := SatOn_L (blockSat b) (by simp only [cls]; rw [if_pos h0])
            have hlu := hlt u hu _ hy (by omega)
            have hlu' := hlt u' hu' _ hy (by omega)
            obtain ⟨bu, u0⟩ := u
            obtain ⟨bu', u0'⟩ := u'
            have e1 : bu = b := by
              by_contra hne
              have := (clt'_diff hlu (by simpa using hne)).2
              (try simp only at this); omega
            have e2 : bu' = b := by
              by_contra hne
              have := (clt'_diff hlu' (by simpa using hne)).2
              (try simp only at this); omega
            subst e1; subst e2
            rw [clt'_same] at hlu hlu'
            exact huu (by rw [hL y0 (mem_univ _) u0 (mem_univ _) u0' (mem_univ _) hlu hlu'])
          by_cases h1 : b.val = q - 1
          · -- block `q - 1` (letter `H`): both points of the last group are above `x`
            have hH := SatOn_H (blockSat b) (by simp only [cls]; rw [if_neg h0, if_pos h1])
            have hlw := hlt _ hx w hw (by omega)
            have hlw' := hlt _ hx w' hw' (by omega)
            obtain ⟨bw, w0⟩ := w
            obtain ⟨bw', w0'⟩ := w'
            have e1 : bw = b := by
              by_contra hne
              have h' : b.val < bw.val := (clt'_diff hlw (by simpa using (Ne.symm hne))).2
              have := bw.isLt
              (try simp only at this); omega
            have e2 : bw' = b := by
              by_contra hne
              have h' : b.val < bw'.val := (clt'_diff hlw' (by simpa using (Ne.symm hne))).2
              have := bw'.isLt
              (try simp only at this); omega
            subst e1; subst e2
            rw [clt'_same] at hlw hlw'
            exact hww (by rw [hH x0 (mem_univ _) w0 (mem_univ _) w0' (mem_univ _) hlw hlw'])
          · -- a middle block (letter `M`) has no pair of type `e`
            exact SatOn_M (blockSat b) (by simp only [cls]; rw [if_neg h0, if_neg h1]) x0 (mem_univ _) y0 (mem_univ _) hl
        · exact (clt'_diff hl hb).2
      exact core_strict (by omega) hG (fun x => x.1.val) key
        (fun x _ => by have := x.1.isLt; omega)
    · -- another type: the configuration lies in one block
      have same : ∀ x ∈ S, ∀ y ∈ S, G x < G y → x.1 = y.1 := by
        intro x hx y hy h
        by_contra hne
        exact hδ (clt'_diff (hlt x hx y hy h) hne).1
      have all : ∀ x ∈ S, x.1 = u.1 := by
        intro x hx
        have := hr x hx
        rcases lt_or_eq_of_le this.1 with h | h
        · exact (same u hu x hx (by omega)).symm
        · rw [same x hx w hw (by omega), ← same u hu w hw (by omega)]
      set b := u.1
      set S0 : Finset (Bk (cls q b)) := univ.filter (fun y => (⟨b, y⟩ : Cmp q Bk) ∈ S) with hS0
      have memS : ∀ z ∈ S, ∃ y, z = ⟨b, y⟩ := by
        intro z hz
        have := all z hz
        obtain ⟨b', y⟩ := z
        simp only at this
        subst this
        exact ⟨y, rfl⟩
      have mS : ∀ {y}, y ∈ S0 → (⟨b, y⟩ : Cmp q Bk) ∈ S := fun hy => (mem_filter.mp hy).2
      have hne' : ∀ {x y : Bk (cls q b)}, x ≠ y → (⟨b, x⟩ : Cmp q Bk) ≠ ⟨b, y⟩ := by
        intro x y h e; exact h (eq_of_heq (Sigma.mk.inj_iff.mp e).2)
      have hcardS : S0.card = m := by
        rw [← hG.1]
        have hmap : S0.map (Function.Embedding.sigmaMk (β := fun b => Bk (cls q b)) b) = S := by
          ext z
          simp only [mem_map, hS0, mem_filter, mem_univ, true_and,
            Function.Embedding.sigmaMk_apply]
          constructor
          · rintro ⟨x, hx, rfl⟩; exact hx
          · intro hz; obtain ⟨x, rfl⟩ := memS z hz; exact ⟨x, hz, rfl⟩
        rw [← hmap, card_map]
      refine (hg (cls q b)).2.2 S0 (fun y => G ⟨b, y⟩) ⟨hcardS, fun x hx => hr _ (mS hx), ?_, ?_, ?_⟩
      · intro x hx y hy hxy e
        exact hG.2.2.1 _ (mS hx) _ (mS hy) (hne' hxy) e
      · intro x hx y hy z hz hxy hyz hxz e1 e2
        exact hG.2.2.2.1 _ (mS hx) _ (mS hy) _ (mS hz) (hne' hxy) (hne' hyz) (hne' hxz) e1 e2
      · intro l
        rcases hG.2.2.2.2 l with h | h
        · exact Or.inl fun x hx y hy hxy =>
            (cpos_lt_same l b x y).mp (h _ (mS hx) _ (mS hy) hxy)
        · exact Or.inr fun x hx y hy hxy =>
            (cpos_lt_same l b y x).mp (h _ (mS hx) _ (mS hy) hxy)

end K060good

/-! ### Proposition 3, lower bound: the induction and the count -/

section K060ind

variable {K : ℕ}

/-- The number of types not yet used. -/
noncomputable def nn (ρ : (Fin K → Bool) → Option Pat) : ℕ := #(univ.filter (fun ε => ρ ε = none))

/-- `j(ρ)`: the number of used types with the letter `L` or `H`. -/
noncomputable def jo (ρ : (Fin K → Bool) → Option Pat) : ℕ :=
  #(univ.filter (fun ε => ρ ε = some Pat.L ∨ ρ ε = some Pat.H))

lemma nn_update {ρ : (Fin K → Bool) → Option Pat} {e : Fin K → Bool} (hρe : ρ e = none)
    (p : Pat) : nn (Function.update ρ e (some p)) + 1 = nn ρ := by
  unfold nn
  have : univ.filter (fun ε => Function.update ρ e (some p) ε = none) =
      (univ.filter (fun ε => ρ ε = none)).erase e := by
    ext ε
    simp only [mem_filter, mem_univ, true_and, mem_erase]
    by_cases h : ε = e
    · subst h; simp
    · simp [Function.update_of_ne h, h]
  rw [this, card_erase_of_mem (by simp [hρe])]
  have : 0 < #(univ.filter (fun ε => ρ ε = none)) := card_pos.mpr ⟨e, by simp [hρe]⟩
  omega

lemma jo_update {ρ : (Fin K → Bool) → Option Pat} {e : Fin K → Bool} (hρe : ρ e = none)
    (p : Pat) : jo (Function.update ρ e (some p)) = jo ρ + (if p = Pat.M then 0 else 1) := by
  unfold jo
  by_cases hp : p = Pat.M
  · rw [if_pos hp, add_zero]
    congr 1
    ext ε
    simp only [mem_filter, mem_univ, true_and]
    by_cases h : ε = e
    · subst h; subst hp; simp [hρe]
    · simp [Function.update_of_ne h]
  · rw [if_neg hp]
    have : univ.filter (fun ε => Function.update ρ e (some p) ε = some Pat.L ∨
        Function.update ρ e (some p) ε = some Pat.H) =
        insert e (univ.filter (fun ε => ρ ε = some Pat.L ∨ ρ ε = some Pat.H)) := by
      ext ε
      simp only [mem_filter, mem_univ, true_and, mem_insert]
      by_cases h : ε = e
      · subst h; cases p <;> simp_all
      · simp [Function.update_of_ne h, h]
    rw [this, card_insert_of_notMem (by simp [hρe])]

lemma sum_cls (q : ℕ) (hq : 2 ≤ q) (f : Pat → ℕ) :
    ∑ b : Fin q, f (cls q b) = f Pat.L + (q - 2) * f Pat.M + f Pat.H := by
  obtain ⟨n, rfl⟩ : ∃ n, q = n + 2 := ⟨q - 2, by omega⟩
  rw [Fin.sum_univ_succ, Fin.sum_univ_castSucc]
  have h0 : cls (n + 2) 0 = Pat.L := by simp [cls]
  have hl : cls (n + 2) (Fin.last n).succ = Pat.H := by
    unfold cls; rw [if_neg (by simp), if_pos (by simp)]
  have hm : ∀ i : Fin n, cls (n + 2) i.castSucc.succ = Pat.M := by
    intro i
    have := i.isLt
    unfold cls; rw [if_neg (by simp), if_neg (by simp; omega)]
  rw [h0, hl]
  simp only [hm, sum_const, card_univ, Fintype.card_fin, smul_eq_mul]
  rw [show n + 2 - 2 = n by omega]
  ring

/-- **The induction of the lower bound.** For a partial pattern `ρ` with `r` unused types there
are good orders on `q^r (1 + j(ρ)) + 2 r q^(r-1)` points, `q = m - 3`. -/
theorem lower_induct (K m : ℕ) (hm : 5 ≤ m) : ∀ r (ρ : (Fin K → Bool) → Option Pat), nn ρ = r →
    ∃ (β : Type) (_ : Fintype β) (_ : DecidableEq β) (π : Fin (K + 1) → β → ℕ), Good m π ρ ∧
      Fintype.card β = (m - 3) ^ r * (1 + jo ρ) + 2 * r * (m - 3) ^ (r - 1) := by
  intro r
  induction r with
  | zero =>
    intro ρ hρ
    have hall : ∀ ε, ρ ε ≠ none := by
      intro ε h
      have : 0 < nn ρ := card_pos.mpr ⟨ε, by simp [h]⟩
      omega
    set σ : (Fin K → Bool) → Pat := fun ε => (ρ ε).getD Pat.M with hσ
    have hρσ : ∀ ε, ρ ε = some (σ ε) := by
      intro ε
      simp only [hσ]
      rcases h : ρ ε with _ | p
      · exact absurd h (hall ε)
      · rfl
    obtain ⟨β, _, _, π, hπ, hcard, hsat⟩ := lemma2_lower σ
    refine ⟨β, inferInstance, inferInstance, π, ⟨hπ, ?_, noconf_full (by omega) σ hsat⟩, ?_⟩
    · intro ε p h
      rw [hρσ ε] at h
      cases h
      exact hsat ε
    · rw [hcard]
      have : jc σ = jo ρ := by
        unfold jc jo
        congr 1
        ext ε
        simp only [mem_filter, mem_univ, true_and, hρσ ε]
        cases σ ε <;> simp
      rw [this]
      simp
  | succ r ih =>
    intro ρ hρ
    obtain ⟨e, he⟩ : ∃ e, ρ e = none := by
      have : 0 < nn ρ := by omega
      obtain ⟨e, he⟩ := card_pos.mp this
      exact ⟨e, (mem_filter.mp he).2⟩
    have hn : ∀ p, nn (Function.update ρ e (some p)) = r := by
      intro p; have := nn_update he p; omega
    choose Bk inst deq πk hgood hcard using fun p => ih (Function.update ρ e (some p)) (hn p)
    refine ⟨Cmp (m - 3) Bk, inferInstance, inferInstance, cpos (m - 3) e Bk πk,
      compose_good hm rfl he hgood, ?_⟩
    rw [Fintype.card_sigma]
    have hs := sum_cls (m - 3) (by omega) (fun p => Fintype.card (Bk p))
    rw [hs, hcard, hcard, hcard, jo_update he, jo_update he, jo_update he]
    obtain ⟨n, hn2⟩ : ∃ n, m - 3 = n + 2 := ⟨m - 5, by omega⟩
    rw [hn2]
    simp only [reduceCtorEq, if_true, if_false, Nat.add_sub_cancel]
    rcases r with _ | s
    · simp; ring
    · simp only [Nat.add_sub_cancel]; ring

/-- **Theorem 1, lower bound, for `m ≥ 5`.** There are `k = K + 1` caterpillars on
`(m-3)^(2^K - 1) (m - 3 + 2^(K+1))` leaves that agree on no set of `m` leaves. -/
theorem lower060 (K m : ℕ) (hm : 5 ≤ m) :
    ∃ (β : Type) (_ : Fintype β) (_ : DecidableEq β) (π : Fin (K + 1) → β → ℕ),
      (∀ i, Function.Injective (π i)) ∧ Fintype.card β = Bnd K m ∧
      ∀ S : Finset β, S.card = m → ¬ Agree π S := by
  obtain ⟨β, _, _, π, hg, hcard⟩ := lower_induct K m hm (2 ^ K) (fun _ => none)
    (by simp [nn, Fintype.card_fun])
  refine ⟨β, inferInstance, inferInstance, π, hg.1, ?_, fun S hS hA => ?_⟩
  · have : jo (fun _ : Fin K → Bool => (none : Option Pat)) = 0 := by simp [jo]
    rw [hcard, this, ← Bnd_eq]
    ring
  · obtain ⟨G, hG⟩ := grouped_of_agree (by omega) hg.1 hS hA
    exact hg.2.2 S G hG

end K060ind

/-! ### The theorem -/

section K060main

lemma Nr4 : ∀ r, Nr 4 r = 5 + 2 * r
  | 0 => rfl
  | r + 1 => by simp only [Nr, Nr4 r]; omega

lemma Bnd_four (K : ℕ) : Bnd K 4 = 2 ^ (K + 1) + 1 := by
  simp [Bnd]; ring

/-- **Theorem 1 of AMR-2026-060.** Let `k = K + 1 ≥ 2` and `m ≥ 4`, and let
`B = (m-3)^(2^(k-1) - 1) (m - 3 + 2^k)`.
* Any `k` caterpillars (injective position functions `π i`) on more than `B` leaves agree on
  some set of `m` leaves.
* There are `k` caterpillars on exactly `B` leaves that agree on no set of `m` leaves.
So `κ_k(m) = B + 1`. -/
theorem kappa060 (K m : ℕ) (hK : 1 ≤ K) (hm : 4 ≤ m) :
    Forces K m (Bnd K m) ∧
    ∃ (β : Type) (_ : Fintype β) (_ : DecidableEq β) (π : Fin (K + 1) → β → ℕ),
      (∀ i, Function.Injective (π i)) ∧ Fintype.card β = Bnd K m ∧
      ∀ S : Finset β, S.card = m → ¬ Agree π S := by
  rcases Nat.lt_or_ge m 5 with h4 | h5
  · obtain rfl : m = 4 := by omega
    refine ⟨fun β _ _ π hπ hn => ?_, ?_⟩
    · obtain ⟨S, G, h⟩ := upper4_config K π hπ (by rw [Bnd_four] at hn; exact hn)
      exact ⟨S, h.1, agree_of_grouped h⟩
    · obtain ⟨β, i1, i2, π, hπ, hcard, hno⟩ := theorem3 K 4 hK le_rfl
      refine ⟨β, i1, i2, π, hπ, ?_, hno⟩
      rw [hcard, Nr4, Bnd_four]
      have : 2 ≤ 2 ^ K := by
        calc 2 = 2 ^ 1 := by norm_num
          _ ≤ 2 ^ K := Nat.pow_le_pow_right (by norm_num) hK
      rw [pow_succ]
      omega
  · exact ⟨fun β _ _ π hπ hn => upper060 K m h5 π hπ hn, lower060 K m h5⟩

/-- `κ_k(m)` for `k = K + 1`: the least `n` such that any `k` caterpillars on the same `n`
leaves agree on some set of `m` leaves. -/
noncomputable def kappa (K m : ℕ) : ℕ :=
  sInf {n | ∀ (β : Type) [Fintype β] [DecidableEq β] (π : Fin (K + 1) → β → ℕ),
    (∀ i, Function.Injective (π i)) → Fintype.card β = n → ∃ S : Finset β, S.card = m ∧ Agree π S}

/-- **Theorem 1 of AMR-2026-060, as an equation.** For `k = K + 1 ≥ 2` and `m ≥ 4`,
`κ_k(m) = (m-3)^(2^(k-1) - 1) (m - 3 + 2^k) + 1`. -/
theorem kappa_eq (K m : ℕ) (hK : 1 ≤ K) (hm : 4 ≤ m) :
    kappa K m = (m - 3) ^ (2 ^ K - 1) * (m - 3 + 2 ^ (K + 1)) + 1 := by
  obtain ⟨hup, β, _, _, π, hπ, hcard, hno⟩ := kappa060 K m hK hm
  have hset : {n | ∀ (β : Type) [Fintype β] [DecidableEq β] (π : Fin (K + 1) → β → ℕ),
      (∀ i, Function.Injective (π i)) → Fintype.card β = n →
        ∃ S : Finset β, S.card = m ∧ Agree π S} = Set.Ici (Bnd K m + 1) := by
    ext n
    simp only [Set.mem_setOf_eq, Set.mem_Ici]
    constructor
    · intro h
      by_contra hlt
      have hle : n ≤ (univ : Finset β).card := by rw [card_univ, hcard]; omega
      obtain ⟨T, -, hT⟩ := exists_subset_card_eq hle
      obtain ⟨S, hS, hA⟩ := h ↥T (fun i x => π i x.val)
        (fun i x y e => Subtype.val_injective (hπ i e)) (by rw [Fintype.card_coe, hT])
      exact restrict_noagree π hno T S hS hA
    · intro h β _ _ π hπ hc
      exact hup β π hπ (by omega)
  unfold kappa
  rw [hset, csInf_Ici]
  rfl

/-! Sanity checks of the formula (the values quoted in the report). -/

example : Bnd 2 5 + 1 = 81 ∧ Bnd 2 6 + 1 = 298 ∧ Bnd 3 5 + 1 = 2305 := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [Bnd]

/-- For two caterpillars the formula is `m^2 - 2m - 2` (AMR-2026-055). -/
example (m : ℕ) (hm : 4 ≤ m) : Bnd 1 m + 1 = m ^ 2 - 2 * m - 2 := by
  obtain ⟨t, rfl⟩ : ∃ t, m = t + 4 := ⟨m - 4, by omega⟩
  simp only [Bnd, show t + 4 - 3 = t + 1 by omega]
  norm_num
  ring_nf
  omega

end K060main

end Caterpillars

#print axioms Caterpillars.kappa_eq
#print axioms Caterpillars.kappa060
#print axioms Caterpillars.upper060
#print axioms Caterpillars.lower060
#print axioms Caterpillars.upper4_config
#print axioms Caterpillars.lemma2_upper
#print axioms Caterpillars.lemma2_lower
#print axioms Caterpillars.lemma5
#print axioms Caterpillars.theorem3

/-! ## Additions (version 3): Proposition 3 of AMR-2026-060, and the results of AMR-2026-055
for `κ`, derived from the exact value -/


open Finset

namespace Caterpillars

section Ext

variable {K : ℕ}

/-! ### Proposition 3 of AMR-2026-060 -/

/-- `s(σ)`: the largest number of points with `K + 1` injective orders that satisfy `σ`. -/
noncomputable def sval (σ : (Fin K → Bool) → Pat) : ℕ :=
  sSup {n | ∃ (β : Type) (_ : Fintype β) (_ : DecidableEq β) (π : Fin (K + 1) → β → ℕ),
    (∀ i, Function.Injective (π i)) ∧ Fintype.card β = n ∧ ∀ ε, SatOn π univ ε (σ ε)}

/-- **Lemma 2 of AMR-2026-060, as an equation.** `s(σ) = 1 + j(σ)`. -/
theorem sval_eq (σ : (Fin K → Bool) → Pat) : sval σ = 1 + jc σ := by
  apply le_antisymm
  · apply csSup_le
    · obtain ⟨β, hF, hD, π, hπ, hc, hs⟩ := lemma2_lower σ
      exact ⟨_, β, hF, hD, π, hπ, hc, hs⟩
    · rintro n ⟨β, hF, hD, π, hπ, rfl, hs⟩
      have := lemma2_upper hπ univ σ hs
      rwa [card_univ] at this
  · apply le_csSup
    · refine ⟨1 + jc σ, ?_⟩
      rintro n ⟨β, hF, hD, π, hπ, rfl, hs⟩
      have := lemma2_upper hπ univ σ hs
      rwa [card_univ] at this
    · obtain ⟨β, hF, hD, π, hπ, hc, hs⟩ := lemma2_lower σ
      exact ⟨β, hF, hD, π, hπ, hc, hs⟩

lemma sum_pat {R : Type*} [AddCommMonoid R] (f : Pat → R) :
    ∑ p, f p = f Pat.L + f Pat.M + f Pat.H := by
  show ∑ p ∈ ({Pat.L, Pat.M, Pat.H} : Finset Pat), f p = _
  rw [sum_insert (by decide), sum_insert (by decide), sum_singleton, add_assoc]

/-- The weight of a letter: `w` at `M`, and `1` at `L` and `H`. -/
def wt (w : ℕ) (p : Pat) : ℕ := if p = Pat.M then w else 1

lemma prod_wt {ι : Type*} [Fintype ι] (w : ℕ) (σ : ι → Pat) :
    ∏ e, wt w (σ e) = w ^ #(univ.filter fun e => σ e = Pat.M) := by
  unfold wt
  rw [prod_ite, prod_const, prod_const_one, mul_one]

lemma card_M {ι : Type*} [Fintype ι] (σ : ι → Pat) :
    #(univ.filter fun e => σ e = Pat.M) = Fintype.card ι - #(univ.filter fun e => σ e ≠ Pat.M) := by
  have := card_filter_add_card_filter_not (s := (univ : Finset ι)) (fun e => σ e = Pat.M)
  rw [card_univ] at this
  simp only [ne_eq]
  omega

/-- The sum over all patterns: `Σ_σ w^(#M) = (w + 2)^N`. -/
lemma sum_A {ι : Type*} [Fintype ι] [DecidableEq ι] (w : ℕ) :
    ∑ σ : ι → Pat, ∏ e, wt w (σ e) = (w + 2) ^ Fintype.card ι := by
  rw [← Fintype.prod_sum (fun (_ : ι) p => wt w p)]
  rw [prod_const, card_univ, sum_pat]
  simp [wt]
  ring

/-- `Σ_σ w^(#M) · j(σ) = 2 N (w + 2)^(N-1)`. -/
lemma sum_B {ι : Type*} [Fintype ι] [DecidableEq ι] (w : ℕ) :
    ∑ σ : ι → Pat, (∏ e, wt w (σ e)) * #(univ.filter fun e => σ e ≠ Pat.M) =
      Fintype.card ι * (2 * (w + 2) ^ (Fintype.card ι - 1)) := by
  have h1 : ∀ σ : ι → Pat, (∏ e, wt w (σ e)) * #(univ.filter fun e => σ e ≠ Pat.M) =
      ∑ e₀, ∏ e, (if e = e₀ then (if σ e = Pat.M then 0 else 1) else wt w (σ e)) := by
    intro σ
    rw [card_filter, mul_sum]
    apply sum_congr rfl
    intro e₀ _
    rw [Fintype.prod_eq_mul_prod_compl e₀, Fintype.prod_eq_mul_prod_compl e₀ (fun e => _)]
    simp only [if_true]
    have : ∏ i ∈ {e₀}ᶜ, (if i = e₀ then (if σ i = Pat.M then 0 else 1) else wt w (σ i)) =
        ∏ i ∈ {e₀}ᶜ, wt w (σ i) := by
      apply prod_congr rfl
      intro i hi
      rw [if_neg (by simpa using hi)]
    rw [this]
    by_cases h : σ e₀ = Pat.M <;> simp [h, wt]
  simp_rw [h1]
  rw [sum_comm]
  have h2 : ∀ e₀ : ι, ∑ σ : ι → Pat, ∏ e, (if e = e₀ then (if σ e = Pat.M then 0 else 1)
      else wt w (σ e)) = 2 * (w + 2) ^ (Fintype.card ι - 1) := by
    intro e₀
    rw [← Fintype.prod_sum (fun e p => if e = e₀ then (if p = Pat.M then (0 : ℕ) else 1)
      else wt w p)]
    rw [Fintype.prod_eq_mul_prod_compl e₀]
    simp only [if_true]
    have : ∏ i ∈ {e₀}ᶜ, ∑ p : Pat, (if i = e₀ then (if p = Pat.M then (0 : ℕ) else 1)
        else wt w p) = ∏ i ∈ ({e₀}ᶜ : Finset ι), (w + 2) := by
      apply prod_congr rfl
      intro i hi
      simp only [if_neg (show i ≠ e₀ by simpa using hi)]
      rw [sum_pat]
      simp [wt]
      ring
    rw [this, prod_const, card_compl, card_singleton, sum_pat]
    simp
  simp_rw [h2]
  rw [sum_const, card_univ, smul_eq_mul]

/-- **Proposition 3 of AMR-2026-060.** For `k = K + 1 ≥ 2`, `m ≥ 5` and `q = m - 3`:
`κ_k(m) - 1 = Σ_σ (q - 2)^(N - j(σ)) s(σ)`, the sum over all `3^N` patterns, `N = 2^K`. -/
theorem prop3 (K m : ℕ) (hK : 1 ≤ K) (hm : 5 ≤ m) :
    kappa K m - 1 = ∑ σ : (Fin K → Bool) → Pat, (m - 5) ^ (2 ^ K - jc σ) * sval σ := by
  rw [kappa_eq K m hK (by omega), Nat.add_sub_cancel]
  have hN : Fintype.card (Fin K → Bool) = 2 ^ K := by simp
  have e1 : ∀ σ : (Fin K → Bool) → Pat, (m - 5) ^ (2 ^ K - jc σ) * sval σ =
      (∏ ε, wt (m - 5) (σ ε)) + (∏ ε, wt (m - 5) (σ ε)) * #(univ.filter fun e => σ e ≠ Pat.M) := by
    intro σ
    rw [sval_eq, prod_wt, card_M, hN, jc]
    ring
  simp_rw [e1]
  rw [sum_add_distrib, sum_A, sum_B, hN, show m - 5 + 2 = m - 3 by omega]
  have hp : 1 ≤ 2 ^ K := Nat.one_le_two_pow
  obtain ⟨t, ht⟩ : ∃ t, 2 ^ K = t + 1 := ⟨2 ^ K - 1, by omega⟩
  rw [ht, Nat.add_sub_cancel, pow_succ, pow_succ]
  have : 2 ^ K * 2 = 2 * (t + 1) := by rw [ht]; ring
  rw [this]
  ring

/-! ### AMR-2026-055 from the exact value -/

/-- **Theorem 1 of AMR-2026-055.** `κ_2(m) = m² - 2m - 2` for `m ≥ 4`. -/
theorem kappa2_eq (m : ℕ) (hm : 4 ≤ m) : kappa 1 m = m ^ 2 - 2 * m - 2 := by
  rw [kappa_eq 1 m le_rfl hm]
  obtain ⟨t, rfl⟩ : ∃ t, m = t + 4 := ⟨m - 4, by omega⟩
  simp only [show t + 4 - 3 = t + 1 by omega]
  norm_num
  ring_nf
  omega

/-- **Theorem 2 of AMR-2026-055.** `κ_k(m) ≤ 2^k (m-3)^(2^(k-1)) + 1` for `k = K + 1 ≥ 2`,
`m ≥ 5`. -/
theorem kappa_upper_bound (K m : ℕ) (hK : 1 ≤ K) (hm : 5 ≤ m) :
    kappa K m ≤ 2 ^ (K + 1) * (m - 3) ^ (2 ^ K) + 1 := by
  rw [kappa_eq K m hK (by omega)]
  obtain ⟨t, ht⟩ : ∃ t, 2 ^ K = t + 1 := ⟨2 ^ K - 1, by have := @Nat.one_le_two_pow K; omega⟩
  rw [ht, Nat.add_sub_cancel, pow_succ (m - 3) t]
  have hq : 2 ≤ m - 3 := by omega
  have h4 : 4 ≤ 2 ^ (K + 1) := by
    calc 4 = 2 ^ 2 := by norm_num
      _ ≤ 2 ^ (K + 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
  have key : m - 3 + 2 ^ (K + 1) ≤ 2 ^ (K + 1) * (m - 3) := by nlinarith
  have := Nat.mul_le_mul_left ((m - 3) ^ t) key
  nlinarith [this]

lemma binom_aux (q : ℕ) : ∀ h : ℕ, q ^ h * (q + 4 * (h + 1)) ≤ (q + 4) ^ (h + 1)
  | 0 => by simp
  | h + 1 => by
    have ih := binom_aux q h
    have e : (q + 4) ^ (h + 2) = (q + 4) * (q + 4) ^ (h + 1) := by ring
    rw [e]
    have : q ^ (h + 1) * (q + 4 * (h + 1 + 1)) ≤ (q + 4) * (q ^ h * (q + 4 * (h + 1))) := by
      have e2 : q ^ (h + 1) = q * q ^ h := by ring
      rw [e2]
      have : q * (q + 4 * (h + 1 + 1)) ≤ (q + 4) * (q + 4 * (h + 1)) := by nlinarith
      calc q * q ^ h * (q + 4 * (h + 1 + 1)) = q ^ h * (q * (q + 4 * (h + 1 + 1))) := by ring
        _ ≤ q ^ h * ((q + 4) * (q + 4 * (h + 1))) := Nat.mul_le_mul_left _ this
        _ = (q + 4) * (q ^ h * (q + 4 * (h + 1))) := by ring
    exact this.trans (Nat.mul_le_mul_left _ ih)

/-- **Corollary 4(b) of AMR-2026-055.** `κ_k(m) ≤ ((m-3)(m+1))^(2^(k-2)) + 1` for
`k = K + 1 ≥ 2`, `m ≥ 4`. -/
theorem cor4b (K m : ℕ) (hK : 1 ≤ K) (hm : 4 ≤ m) :
    kappa K m ≤ ((m - 3) * (m + 1)) ^ (2 ^ (K - 1)) + 1 := by
  rw [kappa_eq K m hK (by omega)]
  apply Nat.add_le_add_right
  set q := m - 3 with hq
  have hm1 : m + 1 = q + 4 := by omega
  rw [hm1]
  obtain ⟨h, hh⟩ : ∃ h, 2 ^ (K - 1) = h + 1 :=
    ⟨2 ^ (K - 1) - 1, by have := @Nat.one_le_two_pow (K - 1); omega⟩
  have hN : 2 ^ K = 2 * (h + 1) := by
    rw [← hh, ← pow_succ']; congr 1; omega
  have hK1 : 2 ^ (K + 1) = 4 * (h + 1) := by rw [pow_succ, hN]; ring
  rw [hN, hK1, hh, show 2 * (h + 1) - 1 = (h + 1) + h by omega, pow_add, mul_assoc, mul_pow]
  exact Nat.mul_le_mul_left _ (binom_aux q h)

/-- **Corollary 4(a) of AMR-2026-055.** For `k = K + 1 ≥ 2` and `m ≥ 5`, with logarithms to
base 2: `2^(k-1) log₂(m-3) < log₂ κ_k(m) ≤ 2^(k-1) log₂(m-3) + k + 1`. -/
theorem cor4a (K m : ℕ) (hK : 1 ≤ K) (hm : 5 ≤ m) :
    (2 : ℝ) ^ K * Real.logb 2 ((m : ℝ) - 3) < Real.logb 2 (kappa K m) ∧
      Real.logb 2 (kappa K m) ≤ (2 : ℝ) ^ K * Real.logb 2 ((m : ℝ) - 3) + (K + 1) + 1 := by
  have hq : ((m : ℝ) - 3) = ((m - 3 : ℕ) : ℝ) := by
    rw [Nat.cast_sub (by omega)]; norm_num
  have hlogpow : (2 : ℝ) ^ K * Real.logb 2 ((m : ℝ) - 3) =
      Real.logb 2 ((((m - 3) ^ (2 ^ K) : ℕ)) : ℝ) := by
    rw [hq, Nat.cast_pow, Real.logb_pow]; push_cast; ring
  rw [hlogpow]
  have hlow : (m - 3) ^ (2 ^ K) < kappa K m := by
    rw [kappa_eq K m hK (by omega)]
    obtain ⟨t, ht⟩ : ∃ t, 2 ^ K = t + 1 := ⟨2 ^ K - 1, by have := @Nat.one_le_two_pow K; omega⟩
    rw [ht, Nat.add_sub_cancel, pow_succ]
    have : (m - 3) ^ t * (m - 3) ≤ (m - 3) ^ t * (m - 3 + 2 ^ (K + 1)) :=
      Nat.mul_le_mul_left _ (by omega)
    omega
  have hup : kappa K m ≤ 2 ^ (K + 2) * (m - 3) ^ (2 ^ K) := by
    have h1 := kappa_upper_bound K m hK hm
    have h2 : 1 ≤ (m - 3) ^ (2 ^ K) := Nat.one_le_pow _ _ (by omega)
    have : 2 ^ (K + 2) = 2 ^ (K + 1) * 2 := by ring
    rw [this]
    have h3 : 1 ≤ 2 ^ (K + 1) * (m - 3) ^ (2 ^ K) :=
      Nat.mul_pos (by positivity) (pow_pos (by omega : 0 < m - 3) _)
    nlinarith
  have hpos : (0 : ℝ) < (((m - 3) ^ (2 ^ K) : ℕ) : ℝ) := by
    have : 0 < (m - 3) ^ (2 ^ K) := pow_pos (by omega : 0 < m - 3) _
    exact_mod_cast this
  have hb : (1 : ℝ) < 2 := by norm_num
  constructor
  · exact Real.logb_lt_logb hb hpos (by exact_mod_cast hlow)
  · calc Real.logb 2 (kappa K m) ≤ Real.logb 2 (((2 ^ (K + 2) * (m - 3) ^ (2 ^ K) : ℕ)) : ℝ) :=
          Real.logb_le_logb_of_le hb (by exact_mod_cast (lt_of_le_of_lt (Nat.zero_le _) hlow))
            (by exact_mod_cast hup)
      _ = (K + 2) * Real.logb 2 2 + Real.logb 2 (((m - 3) ^ (2 ^ K) : ℕ) : ℝ) := by
          rw [Nat.cast_mul, Real.logb_mul (by positivity) hpos.ne', Nat.cast_pow, Real.logb_pow]
          push_cast; ring
      _ = _ := by rw [Real.logb_self_eq_one hb]; ring

/-- **Theorem 3 of AMR-2026-055, for `κ`.** `κ_k(m) > N_(2^(k-1))` for `k = K + 1 ≥ 2`,
`m ≥ 4`, where `N_2 = (m-3)(m+1)` and `N_(j+1) = (m-3) N_j + 2` (`Nr m r` is `N_(2+r)`). -/
theorem kappa_gt_N (K m : ℕ) (hK : 1 ≤ K) (hm : 4 ≤ m) : Nr m (2 ^ K - 2) < kappa K m := by
  obtain ⟨hF, -⟩ := kappa060 K m hK hm
  obtain ⟨β, _, _, π, hπ, hc, hno⟩ := theorem3 K m hK hm
  rw [kappa_eq K m hK hm]
  by_contra h
  obtain ⟨S, hS, hA⟩ := hF β π hπ (by rw [hc]; unfold Bnd; omega)
  exact hno S hS hA

end Ext

end Caterpillars

#print axioms Caterpillars.prop3
#print axioms Caterpillars.sval_eq
#print axioms Caterpillars.kappa2_eq
#print axioms Caterpillars.kappa_upper_bound
#print axioms Caterpillars.cor4a
#print axioms Caterpillars.cor4b
#print axioms Caterpillars.kappa_gt_N


/-! ## Additions (version 4): asymptotic consequences of the exact value of `κ_k(m)`

* AMR-2026-060, after Theorem 1: `κ_k(m) / (m-3)^K = 1 + 2^k/(m-3) + (m-3)^(-K)` with `K = 2^(k-1)`,
  which is unbounded for fixed `m` as `k → ∞`, and `κ_k(m) = m^K - K m^(K-1) + O_k(m^(K-2))`
  with an explicit constant.
* AMR-2026-055, after Corollary 4: `log₂ log₂ κ_k(m) - k → -1 + log₂ log₂ (m - 3)` as `k → ∞`,
  for every fixed `m ≥ 5`.

As in the file, `kappa K m` is `κ_(K+1)(m)`, so `2^(k-1) = 2^K` and `2^k = 2^(K+1)`.
-/

open Filter Topology

namespace Caterpillars

section Asym

lemma kappa_real (K m : ℕ) (hK : 1 ≤ K) (hm : 4 ≤ m) :
    ∃ t, 2 ^ K = t + 1 ∧ (kappa K m : ℝ) =
      ((m : ℝ) - 3) ^ t * (((m : ℝ) - 3) + 2 ^ (K + 1)) + 1 := by
  obtain ⟨t, ht⟩ : ∃ t, 2 ^ K = t + 1 := ⟨2 ^ K - 1, by have := @Nat.one_le_two_pow K; omega⟩
  refine ⟨t, ht, ?_⟩
  rw [kappa_eq K m hK hm, ht, Nat.add_sub_cancel]
  have : ((m - 3 : ℕ) : ℝ) = (m : ℝ) - 3 := by rw [Nat.cast_sub (by omega)]; norm_num
  push_cast [this]
  ring

/-- **AMR-2026-060, after Theorem 1.** `κ_k(m) / (m-3)^K = 1 + 2^k/(m-3) + 1/(m-3)^K`. -/
theorem ratio_eq (K m : ℕ) (hK : 1 ≤ K) (hm : 4 ≤ m) :
    (kappa K m : ℝ) / ((m : ℝ) - 3) ^ (2 ^ K) =
      1 + 2 ^ (K + 1) / ((m : ℝ) - 3) + 1 / ((m : ℝ) - 3) ^ (2 ^ K) := by
  obtain ⟨t, ht, e⟩ := kappa_real K m hK hm
  have hq : (0 : ℝ) < (m : ℝ) - 3 := by
    have : (4 : ℝ) ≤ m := by exact_mod_cast hm
    linarith
  rw [e, ht]
  field_simp
  ring

/-- **AMR-2026-060, after Theorem 1.** For fixed `m ≥ 4`, `κ_k(m) / (m-3)^(2^(k-1))` is unbounded
as `k → ∞`. -/
theorem ratio_unbounded (m : ℕ) (hm : 4 ≤ m) :
    Tendsto (fun K => (kappa K m : ℝ) / ((m : ℝ) - 3) ^ (2 ^ K)) atTop atTop := by
  have hq : (0 : ℝ) < (m : ℝ) - 3 := by
    have : (4 : ℝ) ≤ m := by exact_mod_cast hm
    linarith
  have h1 : Tendsto (fun K : ℕ => (2 : ℝ) ^ (K + 1) / ((m : ℝ) - 3)) atTop atTop :=
    ((tendsto_pow_atTop_atTop_of_one_lt one_lt_two).comp (tendsto_add_atTop_nat 1)).atTop_div_const
      hq
  refine tendsto_atTop_mono' atTop ?_ h1
  filter_upwards [eventually_ge_atTop 1] with K hK
  rw [ratio_eq K m hK hm]
  have : 0 ≤ 1 / ((m : ℝ) - 3) ^ (2 ^ K) := by positivity
  linarith

lemma E_bound {x : ℝ} (hx : 3 ≤ x) : ∀ n : ℕ,
    0 ≤ (x - 3) ^ (n + 2) - x ^ (n + 2) + 3 * ((n : ℝ) + 2) * x ^ (n + 1) ∧
    (x - 3) ^ (n + 2) - x ^ (n + 2) + 3 * ((n : ℝ) + 2) * x ^ (n + 1) ≤
      9 / 2 * ((n : ℝ) + 2) * ((n : ℝ) + 1) * x ^ n
  | 0 => by
    have : (x - 3) ^ (0 + 2) - x ^ (0 + 2) + 3 * (((0 : ℕ) : ℝ) + 2) * x ^ (0 + 1) = 9 := by
      push_cast; ring
    rw [this]; norm_num
  | n + 1 => by
    obtain ⟨h0, h1⟩ := E_bound hx n
    set E := (x - 3) ^ (n + 2) - x ^ (n + 2) + 3 * ((n : ℝ) + 2) * x ^ (n + 1) with hE
    have hid : (x - 3) ^ (n + 1 + 2) - x ^ (n + 1 + 2) + 3 * (((n + 1 : ℕ) : ℝ) + 2) *
        x ^ (n + 1 + 1) = (x - 3) * E + 9 * ((n : ℝ) + 2) * x ^ (n + 1) := by
      rw [hE]; push_cast; ring
    rw [hid]
    have hxn : 0 ≤ x ^ n := by positivity
    have hx3 : 0 ≤ x - 3 := by linarith
    constructor
    · have : 0 ≤ (x - 3) * E := mul_nonneg hx3 h0
      have : 0 ≤ 9 * ((n : ℝ) + 2) * x ^ (n + 1) := by positivity
      linarith
    · have a1 : (x - 3) * E ≤ x * E := by nlinarith
      have a2 : x * E ≤ x * (9 / 2 * ((n : ℝ) + 2) * ((n : ℝ) + 1) * x ^ n) :=
        mul_le_mul_of_nonneg_left h1 (by linarith)
      have e2 : x * (9 / 2 * ((n : ℝ) + 2) * ((n : ℝ) + 1) * x ^ n) =
          9 / 2 * ((n : ℝ) + 2) * ((n : ℝ) + 1) * x ^ (n + 1) := by ring
      push_cast
      have e3 : 9 / 2 * ((n : ℝ) + 1 + 2) * ((n : ℝ) + 1 + 1) * x ^ (n + 1) =
          9 / 2 * ((n : ℝ) + 2) * ((n : ℝ) + 1) * x ^ (n + 1) + 9 * ((n : ℝ) + 2) * x ^ (n + 1) := by
        ring
      rw [e3]
      linarith

lemma H_bound {x : ℝ} (hx : 3 ≤ x) : ∀ n : ℕ,
    0 ≤ x ^ (n + 1) - (x - 3) ^ (n + 1) ∧
    x ^ (n + 1) - (x - 3) ^ (n + 1) ≤ 3 * ((n : ℝ) + 1) * x ^ n
  | 0 => by norm_num
  | n + 1 => by
    obtain ⟨h0, h1⟩ := H_bound hx n
    have hq : 0 ≤ x - 3 := by linarith
    have hqx : (x - 3) ^ (n + 1) ≤ x ^ (n + 1) := pow_le_pow_left₀ hq (by linarith) _
    have hid : x ^ (n + 1 + 1) - (x - 3) ^ (n + 1 + 1) =
        x * (x ^ (n + 1) - (x - 3) ^ (n + 1)) + 3 * (x - 3) ^ (n + 1) := by ring
    rw [hid]
    constructor
    · have : 0 ≤ x * (x ^ (n + 1) - (x - 3) ^ (n + 1)) := mul_nonneg (by linarith) h0
      have : 0 ≤ (x - 3) ^ (n + 1) := by positivity
      linarith
    · have a1 : x * (x ^ (n + 1) - (x - 3) ^ (n + 1)) ≤ x * (3 * ((n : ℝ) + 1) * x ^ n) :=
        mul_le_mul_of_nonneg_left h1 (by linarith)
      have e : x * (3 * ((n : ℝ) + 1) * x ^ n) = 3 * ((n : ℝ) + 1) * x ^ (n + 1) := by ring
      push_cast
      nlinarith

/-- **AMR-2026-060, after Theorem 1.** `κ_k(m) = m^K - K m^(K-1) + O_k(m^(K-2))` with
`K = 2^(k-1)`: explicitly `|κ_k(m) - (m^K - K m^(K-1))| ≤ 11 K² m^(K-2)` for `m ≥ 4`. -/
theorem kappa_expansion (K m : ℕ) (hK : 1 ≤ K) (hm : 4 ≤ m) :
    |(kappa K m : ℝ) - ((m : ℝ) ^ (2 ^ K) - (2 ^ K : ℕ) * (m : ℝ) ^ (2 ^ K - 1))| ≤
      11 * ((2 ^ K : ℕ) : ℝ) ^ 2 * (m : ℝ) ^ (2 ^ K - 2) := by
  obtain ⟨t, ht, e⟩ := kappa_real K m hK hm
  have h2 : 2 ≤ 2 ^ K := by
    calc 2 = 2 ^ 1 := by norm_num
      _ ≤ 2 ^ K := Nat.pow_le_pow_right (by norm_num) hK
  obtain ⟨n, hn⟩ : ∃ n, 2 ^ K = n + 2 := ⟨2 ^ K - 2, by omega⟩
  have htn : t = n + 1 := by omega
  have hKK : (2 : ℝ) ^ (K + 1) = 2 * ((n : ℝ) + 2) := by
    rw [pow_succ]
    have : ((2 ^ K : ℕ) : ℝ) = (n : ℝ) + 2 := by rw [hn]; push_cast; ring
    push_cast at this
    rw [this]; ring
  rw [e, hn, htn, hKK, show n + 2 - 1 = n + 1 by omega, show n + 2 - 2 = n by omega]
  set x : ℝ := (m : ℝ) with hx
  have hx3 : 3 ≤ x := by
    have : (4 : ℝ) ≤ m := by exact_mod_cast hm
    linarith
  obtain ⟨e0, e1⟩ := E_bound hx3 n
  obtain ⟨g0, g1⟩ := H_bound hx3 n
  have hxn : 1 ≤ x ^ n := one_le_pow₀ (by linarith)
  push_cast
  have key : (x - 3) ^ (n + 1) * ((x - 3) + 2 * ((n : ℝ) + 2)) + 1 -
      (x ^ (n + 2) - ((n : ℝ) + 2) * x ^ (n + 1)) =
      1 + ((x - 3) ^ (n + 2) - x ^ (n + 2) + 3 * ((n : ℝ) + 2) * x ^ (n + 1)) -
        2 * ((n : ℝ) + 2) * (x ^ (n + 1) - (x - 3) ^ (n + 1)) := by ring
  rw [key, abs_le]
  have hn0 : (0 : ℝ) ≤ n := by positivity
  constructor
  · nlinarith
  · nlinarith

/-- **AMR-2026-055, after Corollary 4.** For every fixed `m ≥ 5`,
`log₂ log₂ κ_k(m) - k → -1 + log₂ log₂ (m - 3)` as `k → ∞` (here `k = K + 1`). -/
theorem loglog_limit (m : ℕ) (hm : 5 ≤ m) :
    Tendsto (fun K : ℕ => Real.logb 2 (Real.logb 2 (kappa K m)) - ((K : ℝ) + 1)) atTop
      (𝓝 (-1 + Real.logb 2 (Real.logb 2 ((m : ℝ) - 3)))) := by
  set ℓ := Real.logb 2 ((m : ℝ) - 3) with hℓ
  have hm2 : (2 : ℝ) ≤ (m : ℝ) - 3 := by
    have : (5 : ℝ) ≤ m := by exact_mod_cast hm
    linarith
  have hℓ1 : 1 ≤ ℓ := by
    rw [hℓ, show (1 : ℝ) = Real.logb 2 2 by rw [Real.logb_self_eq_one (by norm_num)]]
    exact Real.logb_le_logb_of_le (by norm_num) (by norm_num) hm2
  have hℓ0 : 0 < ℓ := by linarith
  -- `u K = log₂ κ / 2^K` tends to `ℓ`
  set u : ℕ → ℝ := fun K => Real.logb 2 (kappa K m) / 2 ^ K with hu
  have hsmall : Tendsto (fun K : ℕ => ((K : ℝ) + 2) / 2 ^ K) atTop (𝓝 0) := by
    have a := tendsto_pow_const_div_const_pow_of_one_lt 1 (r := 2) one_lt_two
    have b : Tendsto (fun K : ℕ => (2 : ℝ) / 2 ^ K) atTop (𝓝 0) := by
      have := (tendsto_pow_atTop_atTop_of_one_lt (one_lt_two : (1 : ℝ) < 2))
      have := this.inv_tendsto_atTop.const_mul 2
      simp only [mul_zero] at this
      exact this.congr fun K => by simp [div_eq_mul_inv]
    have := a.add b
    simp only [pow_one, add_zero] at this
    refine this.congr fun K => ?_
    rw [add_div]
  have hlo : ∀ᶠ K in atTop, ℓ ≤ u K := by
    filter_upwards [eventually_ge_atTop 1] with K hK
    have := (cor4a K m hK hm).1
    rw [hu]; simp only
    rw [le_div_iff₀ (by positivity)]; linarith
  have hhi : ∀ᶠ K in atTop, u K ≤ ℓ + ((K : ℝ) + 2) / 2 ^ K := by
    filter_upwards [eventually_ge_atTop 1] with K hK
    have := (cor4a K m hK hm).2
    rw [hu]; simp only
    rw [div_le_iff₀ (by positivity), add_mul, div_mul_cancel₀ _ (by positivity)]
    linarith
  have hut : Tendsto u atTop (𝓝 ℓ) := by
    have h2 : Tendsto (fun K : ℕ => ℓ + ((K : ℝ) + 2) / 2 ^ K) atTop (𝓝 ℓ) := by
      simpa using hsmall.const_add ℓ
    exact tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds h2 hlo hhi
  have hlog : Tendsto (fun K => Real.logb 2 (u K) - 1) atTop (𝓝 (Real.logb 2 ℓ - 1)) :=
    ((Real.continuousAt_logb hℓ0.ne').tendsto.comp hut).sub_const 1
  rw [show -1 + Real.logb 2 ℓ = Real.logb 2 ℓ - 1 by ring]
  refine hlog.congr' ?_
  filter_upwards [eventually_ge_atTop 1, hlo] with K hK hl
  have hupos : 0 < u K := lt_of_lt_of_le hℓ0 hl
  have hL : Real.logb 2 (kappa K m) = u K * 2 ^ K := by
    rw [hu]; simp only; rw [div_mul_cancel₀ _ (by positivity)]
  rw [hL, Real.logb_mul hupos.ne' (by positivity), Real.logb_pow,
    Real.logb_self_eq_one (by norm_num)]
  ring

end Asym

end Caterpillars

#print axioms Caterpillars.ratio_eq
#print axioms Caterpillars.ratio_unbounded
#print axioms Caterpillars.kappa_expansion
#print axioms Caterpillars.loglog_limit


/-! ## Unrooted binary trees and quartets (added in version 5)

This part shows that the quartet form `Agree` is the equality of the induced trees. It is
taken from the Lean proof for AMR-2026-062 (version 6 of that file).

* `Trees.BT`: rooted binary trees with leaves in `ℕ`, read as unrooted trees by suppressing the
  root; `trip` (rooted triples), `Qt` (quartets of the unrooted tree).
* `Trees.UEq X Y`: `X` and `Y` give the same unrooted tree with the same leaf names. It is
  generated by exchanging children anywhere (`Iso`) and by moving the root of the whole tree to
  a neighbouring edge, `node (node X Y) Z ~ node X (node Y Z)`.
* `Trees.qt_determ`, `Trees.ueq_iff_qt`: two trees on the same leaves are the same unrooted tree
  if and only if they have the same quartets.
* `Trees.catS S`: the caterpillar on `S ⊆ ℕ` in the order of `ℕ`.
* `Caterpillars.agree_iff_ueq`: `Agree π S` holds if and only if, for all `i, j`, the caterpillar
  of `π i` on `S` and the caterpillar of `π j` on `S` are the same unrooted tree (the first one
  with its leaves named by the positions in `π j`).
-/

namespace Trees

open Finset


/-- Rooted binary trees with leaves labelled by natural numbers. -/
inductive BT where
  | leaf : ℕ → BT
  | node : BT → BT → BT

namespace BT

/-- The set of leaves. -/
def leaves : BT → Finset ℕ
  | leaf a => {a}
  | node l r => l.leaves ∪ r.leaves

/-- The leaves are distinct. -/
def WF : BT → Prop
  | leaf _ => True
  | node l r => l.WF ∧ r.WF ∧ Disjoint l.leaves r.leaves

/-- The rooted triple `yz|w`. -/
def trip : BT → ℕ → ℕ → ℕ → Prop
  | leaf _, _, _, _ => False
  | node l r, y, z, w => l.trip y z w ∨ r.trip y z w ∨
      (y ∈ l.leaves ∧ z ∈ l.leaves ∧ w ∈ r.leaves) ∨ (y ∈ r.leaves ∧ z ∈ r.leaves ∧ w ∈ l.leaves)

/-- The quartet `ab|cd` of the unrooted tree. -/
def Qt (T : BT) (a b c d : ℕ) : Prop :=
  (T.trip a b c ∧ T.trip a b d) ∨ (T.trip c d a ∧ T.trip c d b)

@[simp] lemma leaves_leaf (a : ℕ) : (leaf a).leaves = {a} := rfl
@[simp] lemma leaves_node (l r : BT) : (node l r).leaves = l.leaves ∪ r.leaves := rfl
@[simp] lemma trip_leaf (a y z w : ℕ) : ¬ (leaf a).trip y z w := fun h => h
lemma trip_node (l r : BT) (y z w : ℕ) : (node l r).trip y z w ↔ (l.trip y z w ∨ r.trip y z w ∨
      (y ∈ l.leaves ∧ z ∈ l.leaves ∧ w ∈ r.leaves) ∨
      (y ∈ r.leaves ∧ z ∈ r.leaves ∧ w ∈ l.leaves)) := Iff.rfl
@[simp] lemma WF_node (l r : BT) : (node l r).WF ↔ l.WF ∧ r.WF ∧ Disjoint l.leaves r.leaves :=
  Iff.rfl
@[simp] lemma WF_leaf (a : ℕ) : (leaf a).WF := trivial

lemma leaves_nonempty : ∀ T : BT, T.leaves.Nonempty
  | leaf a => by simp
  | node l _ => (leaves_nonempty l).mono (by simp)

lemma trip_mem : ∀ {T : BT} {y z w : ℕ}, T.trip y z w →
    y ∈ T.leaves ∧ z ∈ T.leaves ∧ w ∈ T.leaves
  | leaf _, _, _, _, h => h.elim
  | node l r, y, z, w, h => by
    simp only [leaves_node, mem_union]
    rcases h with h | h | ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩
    · obtain ⟨a, b, c⟩ := trip_mem h; exact ⟨Or.inl a, Or.inl b, Or.inl c⟩
    · obtain ⟨a, b, c⟩ := trip_mem h; exact ⟨Or.inr a, Or.inr b, Or.inr c⟩
    · exact ⟨Or.inl h1, Or.inl h2, Or.inr h3⟩
    · exact ⟨Or.inr h1, Or.inr h2, Or.inl h3⟩

lemma trip_nmem1 {T : BT} {y z w : ℕ} (h : y ∉ T.leaves) : T.trip y z w ↔ False :=
  ⟨fun t => h (trip_mem t).1, False.elim⟩
lemma trip_nmem2 {T : BT} {y z w : ℕ} (h : z ∉ T.leaves) : T.trip y z w ↔ False :=
  ⟨fun t => h (trip_mem t).2.1, False.elim⟩
lemma trip_nmem3 {T : BT} {y z w : ℕ} (h : w ∉ T.leaves) : T.trip y z w ↔ False :=
  ⟨fun t => h (trip_mem t).2.2, False.elim⟩

lemma trip_symm : ∀ {T : BT} {y z w : ℕ}, T.trip y z w → T.trip z y w
  | leaf _, _, _, _, h => h.elim
  | node l r, y, z, w, h => by
    rcases h with h | h | ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩
    · exact Or.inl (trip_symm h)
    · exact Or.inr (Or.inl (trip_symm h))
    · exact Or.inr (Or.inr (Or.inl ⟨h2, h1, h3⟩))
    · exact Or.inr (Or.inr (Or.inr ⟨h2, h1, h3⟩))

lemma trip_comm {T : BT} {y z w : ℕ} : T.trip y z w ↔ T.trip z y w :=
  ⟨trip_symm, trip_symm⟩

/-! ### Triples in a node, by the sides of the leaves -/

section node

variable {l r : BT} {y z w : ℕ}

lemma trip_LLL (hy : y ∈ l.leaves) (hz : z ∈ l.leaves) (hw : w ∈ l.leaves)
    (hd : Disjoint l.leaves r.leaves) : (node l r).trip y z w ↔ l.trip y z w := by
  have ny := disjoint_left.mp hd hy
  constructor
  · rintro (h | h | ⟨-, -, h⟩ | ⟨h, -, -⟩)
    · exact h
    · exact absurd (trip_mem h).1 ny
    · exact absurd h (disjoint_left.mp hd hw)
    · exact absurd h ny
  · exact Or.inl

lemma trip_RRR (hy : y ∈ r.leaves) (hz : z ∈ r.leaves) (hw : w ∈ r.leaves)
    (hd : Disjoint l.leaves r.leaves) : (node l r).trip y z w ↔ r.trip y z w := by
  have ny := disjoint_right.mp hd hy
  constructor
  · rintro (h | h | ⟨h, -, -⟩ | ⟨-, -, h⟩)
    · exact absurd (trip_mem h).1 ny
    · exact h
    · exact absurd h ny
    · exact absurd h (disjoint_right.mp hd hw)
  · exact fun h => Or.inr (Or.inl h)

lemma trip_LLR (hy : y ∈ l.leaves) (hz : z ∈ l.leaves) (hw : w ∈ r.leaves) :
    (node l r).trip y z w := Or.inr (Or.inr (Or.inl ⟨hy, hz, hw⟩))

lemma trip_RRL (hy : y ∈ r.leaves) (hz : z ∈ r.leaves) (hw : w ∈ l.leaves) :
    (node l r).trip y z w := Or.inr (Or.inr (Or.inr ⟨hy, hz, hw⟩))

lemma not_trip_LR (hy : y ∈ l.leaves) (hz : z ∈ r.leaves) (hd : Disjoint l.leaves r.leaves) :
    ¬ (node l r).trip y z w := by
  rintro (h | h | ⟨-, h, -⟩ | ⟨h, -, -⟩)
  · exact disjoint_left.mp hd (trip_mem h).2.1 hz
  · exact disjoint_left.mp hd hy (trip_mem h).1
  · exact disjoint_left.mp hd h hz
  · exact disjoint_left.mp hd hy h

lemma not_trip_RL (hy : y ∈ r.leaves) (hz : z ∈ l.leaves) (hd : Disjoint l.leaves r.leaves) :
    ¬ (node l r).trip y z w := fun h => not_trip_LR hz hy hd (trip_symm h)

end node

/-! ### Exclusivity -/

lemma trip_ne3 : ∀ {T : BT}, T.WF → ∀ {y z w : ℕ}, T.trip y z w → y ≠ w
  | leaf _, _, _, _, _, h => h.elim
  | node l r, ⟨hl, hr, hd⟩, y, z, w, h => by
    rcases h with h | h | ⟨h1, -, h3⟩ | ⟨h1, -, h3⟩
    · exact trip_ne3 hl h
    · exact trip_ne3 hr h
    · rintro rfl; exact disjoint_left.mp hd h1 h3
    · rintro rfl; exact disjoint_left.mp hd h3 h1

lemma trip_excl : ∀ {T : BT}, T.WF → ∀ {x y z : ℕ}, x ≠ y → x ≠ z → y ≠ z →
    T.trip x y z → T.trip x z y → False
  | leaf _, _, _, _, _, _, _, _, h, _ => h.elim
  | node l r, ⟨hl, hr, hd⟩, x, y, z, hxy, hxz, hyz, h1, h2 => by
    have m1 := trip_mem h1
    simp only [leaves_node, mem_union] at m1
    rcases m1 with ⟨hx | hx, hy | hy, hz | hz⟩
    · exact trip_excl hl hxy hxz hyz ((trip_LLL hx hy hz hd).mp h1) ((trip_LLL hx hz hy hd).mp h2)
    · exact not_trip_LR hx hz hd h2
    · exact not_trip_LR hx hy hd h1
    · exact not_trip_LR hx hy hd h1
    · exact not_trip_RL hx hy hd h1
    · exact not_trip_RL hx hy hd h1
    · exact not_trip_RL hx hz hd h2
    · exact trip_excl hr hxy hxz hyz ((trip_RRR hx hy hz hd).mp h1) ((trip_RRR hx hz hy hd).mp h2)

/-! ### Quartets -/

lemma Qt_mem {T : BT} {a b c d : ℕ} (h : T.Qt a b c d) :
    a ∈ T.leaves ∧ b ∈ T.leaves ∧ c ∈ T.leaves ∧ d ∈ T.leaves := by
  rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · exact ⟨(trip_mem h1).1, (trip_mem h1).2.1, (trip_mem h1).2.2, (trip_mem h2).2.2⟩
  · exact ⟨(trip_mem h1).2.2, (trip_mem h2).2.2, (trip_mem h1).1, (trip_mem h1).2.1⟩

lemma Qt_swap12 {T : BT} {a b c d : ℕ} : T.Qt a b c d → T.Qt b a c d := by
  rintro (⟨h1, h2⟩ | ⟨h1, h2⟩)
  · exact Or.inl ⟨trip_symm h1, trip_symm h2⟩
  · exact Or.inr ⟨h2, h1⟩

lemma Qt_swap34 {T : BT} {a b c d : ℕ} : T.Qt a b c d → T.Qt a b d c := by
  rintro (⟨h1, h2⟩ | ⟨h1, h2⟩)
  · exact Or.inl ⟨h2, h1⟩
  · exact Or.inr ⟨trip_symm h1, trip_symm h2⟩

lemma Qt_swap {T : BT} {a b c d : ℕ} : T.Qt a b c d → T.Qt c d a b := by
  rintro (h | h)
  · exact Or.inr h
  · exact Or.inl h

lemma Qt_comm12 {T : BT} {a b c d : ℕ} : T.Qt a b c d ↔ T.Qt b a c d := ⟨Qt_swap12, Qt_swap12⟩
lemma Qt_comm34 {T : BT} {a b c d : ℕ} : T.Qt a b c d ↔ T.Qt a b d c := ⟨Qt_swap34, Qt_swap34⟩
lemma Qt_comm {T : BT} {a b c d : ℕ} : T.Qt a b c d ↔ T.Qt c d a b := ⟨Qt_swap, Qt_swap⟩

/-- At most one of the three quartets on four distinct leaves holds. -/
lemma Qt_excl {T : BT} (hT : T.WF) {a b c d : ℕ} (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d)
    (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d) : T.Qt a b c d → T.Qt a c b d → False := by
  rintro (⟨h1, h2⟩ | ⟨h1, h2⟩) (⟨h3, h4⟩ | ⟨h3, h4⟩)
  · exact trip_excl hT hab hac hbc h1 h3
  · exact trip_excl hT (Ne.symm hab) hbd had (trip_symm h2) h3
  · exact trip_excl hT hcd (Ne.symm hac) (Ne.symm had) h1 (trip_symm h4)
  · exact trip_excl hT (Ne.symm hcd) (Ne.symm hbd) (Ne.symm hbc) (trip_symm h2) (trip_symm h4)

/-! ### Moving the root -/

lemma leaves_swap (l r : BT) : (node l r).leaves = (node r l).leaves := by
  simp [union_comm]

lemma trip_swap (l r : BT) (y z w : ℕ) : (node l r).trip y z w ↔ (node r l).trip y z w := by
  simp only [trip_node]; tauto

lemma Qt_swap_root (l r : BT) (a b c d : ℕ) : (node l r).Qt a b c d ↔ (node r l).Qt a b c d := by
  simp only [Qt, trip_swap l r]

lemma trip_swap_inner (l r A : BT) (y z w : ℕ) :
    (node (node l r) A).trip y z w ↔ (node (node r l) A).trip y z w := by
  rw [trip_node, trip_node (node r l), trip_swap l r, leaves_swap l r]

lemma Qt_swap_inner (l r A : BT) (a b c d : ℕ) :
    (node (node l r) A).Qt a b c d ↔ (node (node r l) A).Qt a b c d := by
  simp only [Qt, trip_swap_inner l r A]

lemma part3 {X Y Z : BT} (h1 : Disjoint X.leaves Y.leaves)
    (h2 : Disjoint (X.leaves ∪ Y.leaves) Z.leaves) {p : ℕ}
    (hp : p ∈ X.leaves ∪ Y.leaves ∪ Z.leaves) :
    (p ∈ X.leaves ∧ p ∉ Y.leaves ∧ p ∉ Z.leaves) ∨ (p ∉ X.leaves ∧ p ∈ Y.leaves ∧ p ∉ Z.leaves) ∨
    (p ∉ X.leaves ∧ p ∉ Y.leaves ∧ p ∈ Z.leaves) := by
  simp only [mem_union] at hp
  rcases hp with (hp | hp) | hp
  · exact Or.inl ⟨hp, disjoint_left.mp h1 hp, disjoint_left.mp h2 (mem_union_left _ hp)⟩
  · exact Or.inr (Or.inl ⟨disjoint_right.mp h1 hp, hp,
      disjoint_left.mp h2 (mem_union_right _ hp)⟩)
  · exact Or.inr (Or.inr ⟨fun h => disjoint_right.mp h2 hp (mem_union_left _ h),
      fun h => disjoint_right.mp h2 hp (mem_union_right _ h), hp⟩)

/-- Moving the root along an edge does not change the quartets. -/
lemma Qt_rot {X Y Z : BT} (h : (node (node X Y) Z).WF) {a b c d : ℕ}
    (ha : a ∈ (node (node X Y) Z).leaves) (hb : b ∈ (node (node X Y) Z).leaves)
    (hc : c ∈ (node (node X Y) Z).leaves) (hd : d ∈ (node (node X Y) Z).leaves) :
    (node (node X Y) Z).Qt a b c d ↔ (node X (node Y Z)).Qt a b c d := by
  obtain ⟨⟨-, -, h1⟩, -, h2⟩ := h
  simp only [leaves_node] at h2 ha hb hc hd
  rcases part3 h1 h2 ha with ⟨a1, a2, a3⟩ | ⟨a1, a2, a3⟩ | ⟨a1, a2, a3⟩ <;>
  rcases part3 h1 h2 hb with ⟨b1, b2, b3⟩ | ⟨b1, b2, b3⟩ | ⟨b1, b2, b3⟩ <;>
  rcases part3 h1 h2 hc with ⟨c1, c2, c3⟩ | ⟨c1, c2, c3⟩ | ⟨c1, c2, c3⟩ <;>
  rcases part3 h1 h2 hd with ⟨d1, d2, d3⟩ | ⟨d1, d2, d3⟩ | ⟨d1, d2, d3⟩ <;>
  simp only [Qt, trip_node, leaves_node, mem_union, a1, a2, a3, b1, b2, b3, c1, c2, c3, d1, d2, d3,
    trip_nmem1, trip_nmem2, trip_nmem3, not_false_eq_true, true_and, and_true, false_and,
    and_false, or_false, false_or, true_or, or_true, and_self] <;>
  tauto

end BT

open BT

/-- Rename the leaves by `f`. -/
def BT.map (f : ℕ → ℕ) : BT → BT
  | leaf a => leaf (f a)
  | node l r => node (BT.map f l) (BT.map f r)

lemma leaves_map (f : ℕ → ℕ) : ∀ T : BT, (T.map f).leaves = T.leaves.image f
  | leaf a => by simp [BT.map]
  | node l r => by simp only [BT.map, leaves_node, leaves_map f l, leaves_map f r, image_union]

lemma sub_l (l r : BT) : (l.leaves : Set ℕ) ⊆ ((node l r).leaves : Set ℕ) :=
  coe_subset.mpr subset_union_left
lemma sub_r (l r : BT) : (r.leaves : Set ℕ) ⊆ ((node l r).leaves : Set ℕ) :=
  coe_subset.mpr subset_union_right

lemma WF_map {f : ℕ → ℕ} : ∀ {T : BT}, T.WF → Set.InjOn f T.leaves → (T.map f).WF
  | leaf _, _, _ => trivial
  | node l r, ⟨h1, h2, h3⟩, hf => by
    refine ⟨WF_map h1 (hf.mono (sub_l l r)), WF_map h2 (hf.mono (sub_r l r)), ?_⟩
    rw [leaves_map, leaves_map, disjoint_left]
    intro y hy hy'
    obtain ⟨x, hx, rfl⟩ := mem_image.mp hy
    obtain ⟨x', hx', e⟩ := mem_image.mp hy'
    have := hf (mem_coe.mpr (mem_union_right _ hx')) (mem_coe.mpr (mem_union_left _ hx)) e
    exact disjoint_left.mp h3 hx (this ▸ hx')

lemma mem_map_iff {f : ℕ → ℕ} {T X : BT} (hf : Set.InjOn f T.leaves) (hX : X.leaves ⊆ T.leaves)
    {p : ℕ} (hp : p ∈ T.leaves) : f p ∈ (X.map f).leaves ↔ p ∈ X.leaves := by
  rw [leaves_map]
  constructor
  · intro h
    obtain ⟨q, hq, e⟩ := mem_image.mp h
    rw [← hf (mem_coe.mpr (hX hq)) (mem_coe.mpr hp) e]; exact hq
  · intro h; exact mem_image_of_mem f h

lemma trip_map {f : ℕ → ℕ} : ∀ {T : BT}, Set.InjOn f T.leaves → ∀ {x y z : ℕ},
    x ∈ T.leaves → y ∈ T.leaves → z ∈ T.leaves →
    ((T.map f).trip (f x) (f y) (f z) ↔ T.trip x y z)
  | leaf _, _, _, _, _, _, _, _ => Iff.rfl
  | node l r, hf, x, y, z, hx, hy, hz => by
    have side : ∀ X : BT, X.leaves ⊆ (node l r).leaves → Set.InjOn f X.leaves →
        (∀ {x y z : ℕ}, x ∈ X.leaves → y ∈ X.leaves → z ∈ X.leaves →
          ((X.map f).trip (f x) (f y) (f z) ↔ X.trip x y z)) →
        ((X.map f).trip (f x) (f y) (f z) ↔ X.trip x y z) := by
      intro X hX _ ih
      by_cases h : x ∈ X.leaves ∧ y ∈ X.leaves ∧ z ∈ X.leaves
      · exact ih h.1 h.2.1 h.2.2
      · constructor
        · intro t
          obtain ⟨a, b, c⟩ := trip_mem t
          exact absurd ⟨(mem_map_iff hf hX hx).mp a, (mem_map_iff hf hX hy).mp b,
            (mem_map_iff hf hX hz).mp c⟩ h
        · intro t; exact absurd (trip_mem t) h
    have hl := side l subset_union_left (hf.mono (sub_l l r))
      (fun a b c => trip_map (hf.mono (sub_l l r)) a b c)
    have hr := side r subset_union_right (hf.mono (sub_r l r))
      (fun a b c => trip_map (hf.mono (sub_r l r)) a b c)
    have ml : ∀ {p}, p ∈ (node l r).leaves → (f p ∈ (l.map f).leaves ↔ p ∈ l.leaves) :=
      fun hp => mem_map_iff hf subset_union_left hp
    have mr : ∀ {p}, p ∈ (node l r).leaves → (f p ∈ (r.map f).leaves ↔ p ∈ r.leaves) :=
      fun hp => mem_map_iff hf subset_union_right hp
    show (l.map f).trip _ _ _ ∨ (r.map f).trip _ _ _ ∨ _ ∨ _ ↔ l.trip _ _ _ ∨ r.trip _ _ _ ∨ _ ∨ _
    rw [hl, hr, ml hx, ml hy, ml hz, mr hx, mr hy, mr hz]

lemma Qt_map {f : ℕ → ℕ} {T : BT} (hf : Set.InjOn f T.leaves) {a b c d : ℕ}
    (ha : a ∈ T.leaves) (hb : b ∈ T.leaves) (hc : c ∈ T.leaves) (hd : d ∈ T.leaves) :
    (T.map f).Qt (f a) (f b) (f c) (f d) ↔ T.Qt a b c d := by
  unfold Qt
  rw [trip_map hf ha hb hc, trip_map hf ha hb hd, trip_map hf hc hd ha, trip_map hf hc hd hb]

/-- Isomorphism of rooted binary trees with the same leaf labels; the two children of a vertex
are not ordered. -/
inductive Iso : BT → BT → Prop
  | leaf (a : ℕ) : Iso (leaf a) (leaf a)
  | node {l r l' r' : BT} : Iso l l' → Iso r r' → Iso (node l r) (node l' r')
  | swap {l r l' r' : BT} : Iso l r' → Iso r l' → Iso (node l r) (node l' r')

lemma iso_leaves {X Y : BT} (h : Iso X Y) : X.leaves = Y.leaves := by
  induction h with
  | leaf a => rfl
  | node _ _ ih1 ih2 => simp only [leaves_node, ih1, ih2]
  | swap _ _ ih1 ih2 => simp only [leaves_node, ih1, ih2, union_comm]

lemma iso_trip {X Y : BT} (h : Iso X Y) (a b c : ℕ) : X.trip a b c ↔ Y.trip a b c := by
  induction h with
  | leaf a => exact Iff.rfl
  | node h1 h2 ih1 ih2 =>
    rw [trip_node, trip_node, ih1, ih2, iso_leaves h1, iso_leaves h2]
  | swap h1 h2 ih1 ih2 =>
    rw [trip_swap, trip_node, trip_node, ih1, ih2, iso_leaves h1, iso_leaves h2]

/-- The root splits of two trees with the same leaves and the same rooted triples agree. -/
lemma split_eq {l r l' r' : BT} (hX : (node l r).WF) (hY : (node l' r').WF)
    (hlv : (node l r).leaves = (node l' r').leaves)
    (htr : ∀ a ∈ (node l r).leaves, ∀ b ∈ (node l r).leaves, ∀ c ∈ (node l r).leaves,
      a ≠ b → a ≠ c → b ≠ c → ((node l r).trip a b c ↔ (node l' r').trip a b c))
    {x : ℕ} (hx : x ∈ l.leaves) (hx' : x ∈ l'.leaves) :
    l.leaves = l'.leaves ∧ r.leaves = r'.leaves := by
  have dX := hX.2.2
  have dY := hY.2.2
  have inX : ∀ u, u ∈ l.leaves ∨ u ∈ r.leaves → u ∈ (node l r).leaves := fun u hu => by
    rw [leaves_node, mem_union]; exact hu
  have toY : ∀ u, u ∈ l.leaves ∨ u ∈ r.leaves → u ∈ l'.leaves ∨ u ∈ r'.leaves := fun u hu => by
    have := inX u hu
    rw [hlv, leaves_node, mem_union] at this
    exact this
  have toX : ∀ u, u ∈ l'.leaves ∨ u ∈ r'.leaves → u ∈ l.leaves ∨ u ∈ r.leaves := fun u hu => by
    have : u ∈ (node l' r').leaves := by rw [leaves_node, mem_union]; exact hu
    rw [← hlv, leaves_node, mem_union] at this
    exact this
  -- the leaves of `r` lie in `r'`
  have rr : ∀ y ∈ r.leaves, y ∈ r'.leaves := by
    intro y hy
    rcases toY y (Or.inr hy) with hy' | hy'
    · exfalso
      obtain ⟨z, hz⟩ := leaves_nonempty r'
      have hxy : x ≠ y := fun e => disjoint_left.mp dX hx (e ▸ hy)
      have hxz : x ≠ z := fun e => disjoint_left.mp dY hx' (e ▸ hz)
      have hyz : y ≠ z := fun e => disjoint_left.mp dY hy' (e ▸ hz)
      have hzX := inX z (toX z (Or.inr hz))
      have t := (htr x (inX x (Or.inl hx)) y (inX y (Or.inr hy)) z hzX hxy hxz hyz).mpr
        (trip_LLR hx' hy' hz)
      exact not_trip_LR hx hy dX t
    · exact hy'
  -- the leaves of `l` lie in `l'`
  have ll : ∀ y ∈ l.leaves, y ∈ l'.leaves := by
    intro y hy
    by_cases hxy : x = y
    · exact hxy ▸ hx'
    rcases toY y (Or.inl hy) with hy' | hy'
    · exact hy'
    · exfalso
      obtain ⟨z, hz⟩ := leaves_nonempty r
      have hxz : x ≠ z := fun e => disjoint_left.mp dX hx (e ▸ hz)
      have hyz : y ≠ z := fun e => disjoint_left.mp dX hy (e ▸ hz)
      have t := (htr x (inX x (Or.inl hx)) y (inX y (Or.inl hy)) z (inX z (Or.inr hz))
        hxy hxz hyz).mp (trip_LLR hx hy hz)
      exact not_trip_LR hx' hy' dY t
  refine ⟨Subset.antisymm ll fun u hu => ?_, Subset.antisymm rr fun u hu => ?_⟩
  · rcases toX u (Or.inl hu) with h | h
    · exact h
    · exact absurd (rr u h) (disjoint_left.mp dY hu)
  · rcases toX u (Or.inr hu) with h | h
    · exact absurd (ll u h) (fun h' => disjoint_left.mp dY h' hu)
    · exact h

/-- Triples inside a part of the root split. -/
lemma trip_part {l r l' r' X X' : BT} (hX : (node l r).WF) (hY : (node l' r').WF)
    (hpart : X = l ∨ X = r) (hpart' : X' = l' ∨ X' = r') (he : X.leaves = X'.leaves)
    (htr : ∀ a ∈ (node l r).leaves, ∀ b ∈ (node l r).leaves, ∀ c ∈ (node l r).leaves,
      a ≠ b → a ≠ c → b ≠ c → ((node l r).trip a b c ↔ (node l' r').trip a b c)) :
    ∀ a ∈ X.leaves, ∀ b ∈ X.leaves, ∀ c ∈ X.leaves, a ≠ b → a ≠ c → b ≠ c →
      (X.trip a b c ↔ X'.trip a b c) := by
  intro a ha b hb c hc h1 h2 h3
  have sub : X.leaves ⊆ (node l r).leaves := by
    rcases hpart with rfl | rfl
    exacts [subset_union_left, subset_union_right]
  have eX : (node l r).trip a b c ↔ X.trip a b c := by
    rcases hpart with rfl | rfl
    · exact trip_LLL ha hb hc hX.2.2
    · exact trip_RRR ha hb hc hX.2.2
  have eY : (node l' r').trip a b c ↔ X'.trip a b c := by
    rw [he] at ha hb hc
    rcases hpart' with rfl | rfl
    · exact trip_LLL ha hb hc hY.2.2
    · exact trip_RRR ha hb hc hY.2.2
  rw [← eX, ← eY]
  exact htr a (sub ha) b (sub hb) c (sub hc) h1 h2 h3

/-- Rooted binary trees on the same leaves with the same rooted triples are isomorphic. -/
theorem determ : ∀ X : BT, X.WF → ∀ Y : BT, Y.WF → X.leaves = Y.leaves →
    (∀ a ∈ X.leaves, ∀ b ∈ X.leaves, ∀ c ∈ X.leaves, a ≠ b → a ≠ c → b ≠ c →
      (X.trip a b c ↔ Y.trip a b c)) → Iso X Y
  | leaf a, _, leaf b, _, hlv, _ => by
    simp only [leaves_leaf, singleton_inj] at hlv
    subst hlv
    exact Iso.leaf a
  | leaf a, _, node l' r', hY, hlv, _ => by
    exfalso
    obtain ⟨x, hx⟩ := leaves_nonempty l'
    obtain ⟨y, hy⟩ := leaves_nonempty r'
    have h1 : x ∈ (leaf a).leaves := by rw [hlv]; exact mem_union_left _ hx
    have h2 : y ∈ (leaf a).leaves := by rw [hlv]; exact mem_union_right _ hy
    simp only [leaves_leaf, mem_singleton] at h1 h2
    subst h1
    subst h2
    exact disjoint_left.mp hY.2.2 hx hy
  | node l r, hX, leaf b, _, hlv, _ => by
    exfalso
    obtain ⟨x, hx⟩ := leaves_nonempty l
    obtain ⟨y, hy⟩ := leaves_nonempty r
    have h1 : x ∈ (leaf b).leaves := by rw [← hlv]; exact mem_union_left _ hx
    have h2 : y ∈ (leaf b).leaves := by rw [← hlv]; exact mem_union_right _ hy
    simp only [leaves_leaf, mem_singleton] at h1 h2
    subst h1
    subst h2
    exact disjoint_left.mp hX.2.2 hx hy
  | node l r, hX, node l' r', hY, hlv, htr => by
    obtain ⟨x, hx⟩ := leaves_nonempty l
    have hxY : x ∈ (node l' r').leaves := by rw [← hlv]; exact mem_union_left _ hx
    rw [leaves_node, mem_union] at hxY
    rcases hxY with hx' | hx'
    · obtain ⟨e1, e2⟩ := split_eq hX hY hlv htr hx hx'
      exact Iso.node
        (determ l hX.1 l' hY.1 e1 (trip_part hX hY (Or.inl rfl) (Or.inl rfl) e1 htr))
        (determ r hX.2.1 r' hY.2.1 e2 (trip_part hX hY (Or.inr rfl) (Or.inr rfl) e2 htr))
    · have hY' : (node r' l').WF := ⟨hY.2.1, hY.1, hY.2.2.symm⟩
      have hlv' : (node l r).leaves = (node r' l').leaves := by
        rw [hlv, leaves_node, leaves_node, union_comm]
      have htr' : ∀ a ∈ (node l r).leaves, ∀ b ∈ (node l r).leaves, ∀ c ∈ (node l r).leaves,
          a ≠ b → a ≠ c → b ≠ c → ((node l r).trip a b c ↔ (node r' l').trip a b c) :=
        fun a ha b hb c hc h1 h2 h3 => (htr a ha b hb c hc h1 h2 h3).trans (trip_swap _ _ _ _ _)
      obtain ⟨e1, e2⟩ := split_eq hX hY' hlv' htr' hx hx'
      exact Iso.swap
        (determ l hX.1 r' hY.2.1 e1 (trip_part hX hY' (Or.inl rfl) (Or.inl rfl) e1 htr'))
        (determ r hX.2.1 l' hY.1 e2 (trip_part hX hY' (Or.inr rfl) (Or.inr rfl) e2 htr'))


lemma iso_refl : ∀ X : BT, Iso X X
  | leaf a => Iso.leaf a
  | node l r => Iso.node (iso_refl l) (iso_refl r)

lemma iso_wf {X Y : BT} (h : Iso X Y) : X.WF ↔ Y.WF := by
  induction h with
  | leaf a => exact Iff.rfl
  | node h1 h2 ih1 ih2 =>
    simp only [WF_node, ih1, ih2, iso_leaves h1, iso_leaves h2]
  | swap h1 h2 ih1 ih2 =>
    simp only [WF_node, ih1, ih2, iso_leaves h1, iso_leaves h2, disjoint_comm]
    tauto

/-! ### Unrooted trees -/

/-- `UEq X Y`: `X` and `Y` give the same unrooted binary tree. It is generated by isomorphism of
rooted trees (exchanging children) and by moving the root along an edge:
`node (node X Y) Z` and `node X (node Y Z)` both have one inner vertex joining `X`, `Y` and `Z`
after the root is suppressed. -/
inductive UEq : BT → BT → Prop
  | iso {X Y : BT} : Iso X Y → UEq X Y
  | rot (X Y Z : BT) : UEq (node (node X Y) Z) (node X (node Y Z))
  | symm {X Y : BT} : UEq X Y → UEq Y X
  | trans {X Y Z : BT} : UEq X Y → UEq Y Z → UEq X Z

lemma ueq_leaves {X Y : BT} (h : UEq X Y) : X.leaves = Y.leaves := by
  induction h with
  | iso h => exact iso_leaves h
  | rot X Y Z => simp only [leaves_node, union_assoc]
  | symm _ ih => exact ih.symm
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

lemma ueq_wf {X Y : BT} (h : UEq X Y) : X.WF ↔ Y.WF := by
  induction h with
  | iso h => exact iso_wf h
  | rot X Y Z =>
    simp only [WF_node, leaves_node, disjoint_union_left, disjoint_union_right]
    tauto
  | symm _ ih => exact ih.symm
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

/-- The same unrooted tree has the same quartets. -/
lemma ueq_qt {X Y : BT} (h : UEq X Y) (hX : X.WF) {a b c d : ℕ} (ha : a ∈ X.leaves)
    (hb : b ∈ X.leaves) (hc : c ∈ X.leaves) (hd : d ∈ X.leaves) :
    X.Qt a b c d ↔ Y.Qt a b c d := by
  induction h with
  | iso h => simp only [Qt, iso_trip h]
  | rot X Y Z => exact Qt_rot hX ha hb hc hd
  | symm h ih =>
    have hY := (ueq_wf h).mpr hX
    rw [← ueq_leaves h] at ha hb hc hd
    exact (ih hY ha hb hc hd).symm
  | trans h1 _ ih1 ih2 =>
    have hY := (ueq_wf h1).mp hX
    rw [ih1 hX ha hb hc hd]
    rw [ueq_leaves h1] at ha hb hc hd
    exact ih2 hY ha hb hc hd

/-- Moving the root to the edge at a leaf `c`. -/
lemma reroot : ∀ (T A : BT) (c : ℕ), c ∈ T.leaves → ∃ B, UEq (node T A) (node (leaf c) B)
  | leaf x, A, c, hc => by
    rw [leaves_leaf, mem_singleton] at hc
    subst hc
    exact ⟨A, UEq.iso (iso_refl _)⟩
  | node l r, A, c, hc => by
    rw [leaves_node, mem_union] at hc
    rcases hc with hc | hc
    · obtain ⟨B, hB⟩ := reroot l (node r A) c hc
      exact ⟨B, UEq.trans (UEq.rot l r A) hB⟩
    · obtain ⟨B, hB⟩ := reroot r (node l A) c hc
      exact ⟨B, UEq.trans (UEq.iso (Iso.node (Iso.swap (iso_refl l) (iso_refl r)) (iso_refl A)))
        (UEq.trans (UEq.rot r l A) hB)⟩

lemma reroot_top (X : BT) (c : ℕ) (hc : c ∈ X.leaves) (hX : ∀ a, X ≠ leaf a) :
    ∃ B, UEq X (node (leaf c) B) := by
  cases X with
  | leaf a => exact absurd rfl (hX a)
  | node l r =>
    rw [leaves_node, mem_union] at hc
    rcases hc with hc | hc
    · exact reroot l r c hc
    · obtain ⟨B, hB⟩ := reroot r l c hc
      exact ⟨B, UEq.trans (UEq.iso (Iso.swap (iso_refl l) (iso_refl r))) hB⟩

/-- With the root at the leaf `c`, the quartets `ab|dc` are the rooted triples `ab|d`. -/
lemma qt_at_leaf {c : ℕ} {B : BT} (hW : (node (leaf c) B).WF) {a b d : ℕ} (ha : a ∈ B.leaves)
    (hb : b ∈ B.leaves) (hd : d ∈ B.leaves) :
    (node (leaf c) B).Qt a b d c ↔ B.trip a b d := by
  have hcl : c ∈ (leaf c).leaves := mem_singleton_self c
  have hd' := hW.2.2
  unfold Qt
  rw [trip_RRR ha hb hd hd']
  have t1 : (node (leaf c) B).trip a b c := trip_RRL ha hb hcl
  have t2 : ¬ (node (leaf c) B).trip d c a := not_trip_RL hd hcl hd'
  tauto

lemma card_ge_three {S : Finset ℕ} {a b c : ℕ} (ha : a ∈ S) (hb : b ∈ S) (hc : c ∈ S)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) : 3 ≤ S.card := by
  have h : ({a, b, c} : Finset ℕ) ⊆ S := by
    intro x hx
    simp only [mem_insert, mem_singleton] at hx
    rcases hx with rfl | rfl | rfl <;> assumption
  have := card_le_card h
  rwa [card_insert_of_notMem (by simp [hab, hac]), card_insert_of_notMem (by simp [hbc]),
    card_singleton] at this

/-- **Unrooted binary trees are determined by their quartets.** -/
theorem qt_determ (X : BT) (hX : X.WF) (Y : BT) (hY : Y.WF) (hlv : X.leaves = Y.leaves)
    (hq : ∀ a ∈ X.leaves, ∀ b ∈ X.leaves, ∀ c ∈ X.leaves, ∀ d ∈ X.leaves,
      a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d → (X.Qt a b c d ↔ Y.Qt a b c d)) :
    UEq X Y := by
  by_cases h2 : X.leaves.card ≤ 2
  · refine UEq.iso (determ X hX Y hY hlv fun a ha b hb c hc h1 h2' h3 => ?_)
    have := card_ge_three ha hb hc h1 h2' h3
    omega
  have notleaf : ∀ T : BT, T.leaves.card > 2 → ∀ a, T ≠ leaf a := by
    intro T hT a e
    subst e
    simp at hT
  obtain ⟨c, hc⟩ := leaves_nonempty X
  obtain ⟨B, hB⟩ := reroot_top X c hc (notleaf X (by omega))
  obtain ⟨B', hB'⟩ := reroot_top Y c (hlv ▸ hc) (notleaf Y (by rw [← hlv]; omega))
  have hW := (ueq_wf hB).mp hX
  have hW' := (ueq_wf hB').mp hY
  have lW := ueq_leaves hB
  have lW' := ueq_leaves hB'
  have cB : c ∉ B.leaves := disjoint_left.mp hW.2.2 (mem_singleton_self c)
  have cB' : c ∉ B'.leaves := disjoint_left.mp hW'.2.2 (mem_singleton_self c)
  have eB : B.leaves = X.leaves.erase c := by
    rw [lW, leaves_node, leaves_leaf, ← insert_eq, erase_insert cB]
  have eB' : B'.leaves = X.leaves.erase c := by
    rw [hlv, lW', leaves_node, leaves_leaf, ← insert_eq, erase_insert cB']
  have inX : ∀ x ∈ B.leaves, x ∈ X.leaves := fun x hx => by
    rw [eB] at hx; exact mem_of_mem_erase hx
  have neC : ∀ x ∈ B.leaves, x ≠ c := fun x hx e => cB (e ▸ hx)
  have inW : ∀ x ∈ X.leaves, x ∈ (node (leaf c) B).leaves := fun x hx => lW ▸ hx
  have inW' : ∀ x ∈ X.leaves, x ∈ (node (leaf c) B').leaves := fun x hx => by
    rw [← lW', ← hlv]; exact hx
  have hiso : Iso B B' := by
    refine determ B hW.2.1 B' hW'.2.1 (eB.trans eB'.symm) fun a ha b hb d hd h1 h2 h3 => ?_
    have ha' := inX a ha
    have hb' := inX b hb
    have hd' := inX d hd
    have hcX := hc
    rw [← qt_at_leaf hW ha hb hd, ← qt_at_leaf hW' (eB' ▸ eB ▸ ha) (eB' ▸ eB ▸ hb)
      (eB' ▸ eB ▸ hd), ← ueq_qt hB hX ha' hb' hd' hcX,
      ← ueq_qt hB' hY (hlv ▸ ha') (hlv ▸ hb') (hlv ▸ hd') (hlv ▸ hcX)]
    exact hq a ha' b hb' d hd' c hcX h1 h2 (neC a ha) h3 (neC b hb) (neC d hd)
  exact UEq.trans hB (UEq.trans (UEq.iso (Iso.node (Iso.leaf c) hiso)) (UEq.symm hB'))

/-- The quartets determine the unrooted tree, and conversely. -/
theorem ueq_iff_qt {X Y : BT} (hX : X.WF) (hY : Y.WF) (hlv : X.leaves = Y.leaves) :
    UEq X Y ↔ ∀ a ∈ X.leaves, ∀ b ∈ X.leaves, ∀ c ∈ X.leaves, ∀ d ∈ X.leaves,
      a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d → (X.Qt a b c d ↔ Y.Qt a b c d) :=
  ⟨fun h _ ha _ hb _ hc _ hd _ _ _ _ _ _ => ueq_qt h hX ha hb hc hd, qt_determ X hX Y hY hlv⟩

/-! ### The caterpillar on a set of leaves -/

/-- The quartet `ab|cd` of the caterpillar of the order of `ℕ`: `a, b` are both smaller or both
larger than `c, d`. -/
def Qc (a b c d : ℕ) : Prop :=
  (a < c ∧ a < d ∧ b < c ∧ b < d) ∨ (c < a ∧ c < b ∧ d < a ∧ d < b)

/-- The rooted caterpillar `(…((s₁, s₂), s₃)…, s_k)` on the elements `s₁ < ⋯ < s_k` of `S`,
built by splitting off the largest element; `n` bounds the recursion. -/
def catF : ℕ → Finset ℕ → BT
  | 0, S => leaf (S.sup id)
  | n + 1, S => if S.card ≤ 1 then leaf (S.sup id) else
      node (catF n (S.erase (S.sup id))) (leaf (S.sup id))

/-- The caterpillar on `S` whose leaves come in the order of `ℕ` (read as an unrooted tree, it
has the quartets `ab|ce` for all `a < b < c < e`, see `catS_qt`). -/
def catS (S : Finset ℕ) : BT := catF S.card S

lemma sup_spec {S : Finset ℕ} (hne : S.Nonempty) : S.sup id ∈ S ∧ ∀ x ∈ S, x ≤ S.sup id := by
  obtain ⟨x, hx, hmax⟩ := S.exists_max_image id hne
  have e : S.sup id = x := le_antisymm (Finset.sup_le fun y hy => hmax y hy) (le_sup (f := id) hx)
  rw [e]
  exact ⟨hx, hmax⟩

lemma catF_props : ∀ n (S : Finset ℕ), S.Nonempty → S.card ≤ n + 1 →
    (catF n S).WF ∧ (catF n S).leaves = S ∧
      ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, a ≠ b → ((catF n S).trip a b c ↔ a < c ∧ b < c) := by
  intro n
  induction n with
  | zero =>
    intro S hne hc
    obtain ⟨hm, -⟩ := sup_spec hne
    have h1 : ∀ a ∈ S, ∀ b ∈ S, a = b := fun a ha b hb => card_le_one.mp (by omega) a ha b hb
    refine ⟨trivial, ?_, fun a ha b hb _ _ hab => absurd (h1 a ha b hb) hab⟩
    ext x
    simp only [catF, leaves_leaf, mem_singleton]
    exact ⟨fun e => e ▸ hm, fun hx => h1 x hx _ hm⟩
  | succ n ih =>
    intro S hne hc
    obtain ⟨hm, hle⟩ := sup_spec hne
    set m := S.sup id with hmdef
    by_cases h1 : S.card ≤ 1
    · have h1' : ∀ a ∈ S, ∀ b ∈ S, a = b := fun a ha b hb => card_le_one.mp h1 a ha b hb
      have e : catF (n + 1) S = leaf m := by simp only [catF, if_pos h1, hmdef]
      rw [e]
      refine ⟨trivial, ?_, fun a ha b hb _ _ hab => absurd (h1' a ha b hb) hab⟩
      ext x
      simp only [leaves_leaf, mem_singleton]
      exact ⟨fun e => e ▸ hm, fun hx => h1' x hx _ hm⟩
    · have e : catF (n + 1) S = node (catF n (S.erase m)) (leaf m) := by
        simp only [catF, if_neg h1, hmdef]
      rw [e]
      have hc' : (S.erase m).card = S.card - 1 := card_erase_of_mem hm
      have hne' : (S.erase m).Nonempty := by
        rw [← card_pos]; omega
      obtain ⟨w, lv, tr⟩ := ih (S.erase m) hne' (by omega)
      have mS : m ∉ (catF n (S.erase m)).leaves := by rw [lv]; simp
      refine ⟨⟨w, trivial, disjoint_singleton_right.mpr mS⟩, ?_, ?_⟩
      · rw [leaves_node, lv, leaves_leaf]
        ext x
        simp only [mem_union, mem_erase, mem_singleton]
        constructor
        · rintro (⟨-, hx⟩ | rfl)
          · exact hx
          · exact hm
        · intro hx
          by_cases hxm : x = m
          · exact Or.inr hxm
          · exact Or.inl ⟨hxm, hx⟩
      · intro a ha b hb c hc hab
        have mem' : ∀ x, x ∈ (catF n (S.erase m)).leaves ↔ x ≠ m ∧ x ∈ S := fun x => by
          rw [lv, mem_erase]
        rw [trip_node, mem' a, mem' b, mem' c]
        simp only [trip_leaf, leaves_leaf, mem_singleton, false_or]
        have la := hle a ha
        have lb := hle b hb
        have lc := hle c hc
        by_cases ham : a = m
        · subst ham
          have nt : ¬ (catF n (S.erase (S.sup id))).trip (S.sup id) b c := fun t =>
            ((mem' _).mp (trip_mem t).1).1 rfl
          constructor
          · rintro (t | ⟨h, -⟩ | ⟨-, h, -⟩)
            · exact absurd t nt
            · exact absurd rfl h.1
            · exact absurd h.symm hab
          · rintro ⟨h, -⟩; omega
        by_cases hbm : b = m
        · subst hbm
          have nt : ¬ (catF n (S.erase (S.sup id))).trip a (S.sup id) c := fun t =>
            ((mem' _).mp (trip_mem t).2.1).1 rfl
          constructor
          · rintro (t | ⟨-, h, -⟩ | ⟨h, -, -⟩)
            · exact absurd t nt
            · exact absurd rfl h.1
            · exact absurd h ham
          · rintro ⟨-, h⟩; omega
        by_cases hcm : c = m
        · subst hcm
          have nt : ¬ (catF n (S.erase (S.sup id))).trip a b (S.sup id) := fun t =>
            ((mem' _).mp (trip_mem t).2.2).1 rfl
          constructor
          · intro _; omega
          · intro _; exact Or.inr (Or.inl ⟨⟨ham, ha⟩, ⟨hbm, hb⟩, rfl⟩)
        · rw [tr a (mem_erase.mpr ⟨ham, ha⟩) b (mem_erase.mpr ⟨hbm, hb⟩) c
            (mem_erase.mpr ⟨hcm, hc⟩) hab]
          constructor
          · rintro (t | ⟨-, -, h⟩ | ⟨h, -⟩)
            · exact t
            · exact absurd h hcm
            · exact absurd h ham
          · exact Or.inl

lemma catS_props {S : Finset ℕ} (hne : S.Nonempty) :
    (catS S).WF ∧ (catS S).leaves = S ∧
      ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, a ≠ b → ((catS S).trip a b c ↔ a < c ∧ b < c) :=
  catF_props S.card S hne (by omega)

/-- The quartets of the caterpillar. -/
lemma catS_qt {S : Finset ℕ} (hne : S.Nonempty) {a b c d : ℕ} (ha : a ∈ S) (hb : b ∈ S)
    (hc : c ∈ S) (hd : d ∈ S) (hab : a ≠ b) (hcd : c ≠ d) :
    (catS S).Qt a b c d ↔ Qc a b c d := by
  obtain ⟨-, -, tr⟩ := catS_props hne
  unfold Qt Qc
  rw [tr a ha b hb c hc hab, tr a ha b hb d hd hab, tr c hc d hd a ha hcd, tr c hc d hd b hb hcd]
  tauto

end Trees

namespace Caterpillars

open Trees BT

/-- **The quartet form of agreement is the equality of the induced trees.** For position
functions `π i` that are injective on a nonempty set `S`, `Agree π S` holds if and only if all
caterpillars induce the same unrooted tree on `S`. Caterpillar `i` on `S` is `catS (S.image (π i))`
with the leaf `π i x` standing for the point `x`. To compare it with caterpillar `j`, its leaves are
renamed by `π i x ↦ π j x`, that is, by `π j ∘ invFunOn (π i) S`. -/
theorem agree_iff_ueq {α : Type*} [Nonempty α] {k : ℕ} (π : Fin k → α → ℕ) {S : Finset α}
    (hπ : ∀ i, Set.InjOn (π i) S) (hne : S.Nonempty) :
    Agree π S ↔ ∀ i j : Fin k,
      UEq ((catS (S.image (π i))).map (π j ∘ Function.invFunOn (π i) S))
        (catS (S.image (π j))) := by
  classical
  have key : ∀ i j : Fin k, (∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, ∀ d ∈ S, a ≠ b → a ≠ c → a ≠ d →
      b ≠ c → b ≠ d → c ≠ d → (Q (π i) a b c d ↔ Q (π j) a b c d)) ↔
      UEq ((catS (S.image (π i))).map (π j ∘ Function.invFunOn (π i) S))
        (catS (S.image (π j))) := by
    intro i j
    set g := π j ∘ Function.invFunOn (π i) S with hg
    have ginv : ∀ x ∈ S, g (π i x) = π j x := by
      intro x hx
      have h1 : Function.invFunOn (π i) S (π i x) ∈ S := Function.invFunOn_mem ⟨x, hx, rfl⟩
      have h2 : π i (Function.invFunOn (π i) S (π i x)) = π i x :=
        Function.invFunOn_eq ⟨x, hx, rfl⟩
      simp only [hg, Function.comp]
      rw [hπ i h1 hx h2]
    have hne_i := hne.image (π i)
    have hne_j := hne.image (π j)
    obtain ⟨cw, cl, -⟩ := catS_props hne_i
    obtain ⟨cw', cl', -⟩ := catS_props hne_j
    have ginj : Set.InjOn g (catS (S.image (π i))).leaves := by
      intro p hp q hq e
      rw [mem_coe, cl] at hp hq
      obtain ⟨a, ha, rfl⟩ := mem_image.mp hp
      obtain ⟨b, hb, rfl⟩ := mem_image.mp hq
      rw [ginv a ha, ginv b hb] at e
      rw [hπ j ha hb e]
    have lv : ((catS (S.image (π i))).map g).leaves = (catS (S.image (π j))).leaves := by
      rw [leaves_map, cl, cl', image_image]
      exact image_congr fun x hx => ginv x hx
    have mi : ∀ x ∈ S, π i x ∈ (catS (S.image (π i))).leaves := fun x hx => by
      rw [cl]; exact mem_image_of_mem _ hx
    have ne : ∀ (f : α → ℕ), Set.InjOn f S → ∀ {x y}, x ∈ S → y ∈ S → x ≠ y → f x ≠ f y :=
      fun f hf x y hx hy hxy e => hxy (hf hx hy e)
    have q1 : ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, ∀ d ∈ S, a ≠ b → c ≠ d →
        (((catS (S.image (π i))).map g).Qt (π j a) (π j b) (π j c) (π j d) ↔ Q (π i) a b c d) ∧
        ((catS (S.image (π j))).Qt (π j a) (π j b) (π j c) (π j d) ↔ Q (π j) a b c d) := by
      intro a ha b hb c hc d hd hab hcd
      refine ⟨?_, ?_⟩
      · rw [← ginv a ha, ← ginv b hb, ← ginv c hc, ← ginv d hd,
          Qt_map ginj (mi a ha) (mi b hb) (mi c hc) (mi d hd)]
        exact catS_qt hne_i (mem_image_of_mem _ ha) (mem_image_of_mem _ hb)
          (mem_image_of_mem _ hc) (mem_image_of_mem _ hd) (ne _ (hπ i) ha hb hab)
          (ne _ (hπ i) hc hd hcd)
      · exact catS_qt hne_j (mem_image_of_mem _ ha) (mem_image_of_mem _ hb)
          (mem_image_of_mem _ hc) (mem_image_of_mem _ hd) (ne _ (hπ j) ha hb hab)
          (ne _ (hπ j) hc hd hcd)
    rw [ueq_iff_qt (WF_map cw ginj) cw' lv]
    constructor
    · intro h x hx y hy z hz w hw h1 h2 h3 h4 h5 h6
      rw [lv, cl'] at hx hy hz hw
      obtain ⟨a, ha, rfl⟩ := mem_image.mp hx
      obtain ⟨b, hb, rfl⟩ := mem_image.mp hy
      obtain ⟨c, hc, rfl⟩ := mem_image.mp hz
      obtain ⟨d, hd, rfl⟩ := mem_image.mp hw
      have k := q1 a ha b hb c hc d hd (fun e => h1 (e ▸ rfl)) (fun e => h6 (e ▸ rfl))
      rw [k.1, k.2]
      exact h a ha b hb c hc d hd (fun e => h1 (e ▸ rfl)) (fun e => h2 (e ▸ rfl))
        (fun e => h3 (e ▸ rfl)) (fun e => h4 (e ▸ rfl)) (fun e => h5 (e ▸ rfl))
        (fun e => h6 (e ▸ rfl))
    · intro h a ha b hb c hc d hd h1 h2 h3 h4 h5 h6
      have k := q1 a ha b hb c hc d hd h1 h6
      have m : ∀ x ∈ S, π j x ∈ ((catS (S.image (π i))).map g).leaves := fun x hx => by
        rw [lv, cl']; exact mem_image_of_mem _ hx
      rw [← k.1, ← k.2]
      exact h _ (m a ha) _ (m b hb) _ (m c hc) _ (m d hd) (ne _ (hπ j) ha hb h1)
        (ne _ (hπ j) ha hc h2) (ne _ (hπ j) ha hd h3) (ne _ (hπ j) hb hc h4)
        (ne _ (hπ j) hb hd h5) (ne _ (hπ j) hc hd h6)
  unfold Agree
  exact forall_congr' fun i => forall_congr' fun j => key i j

end Caterpillars

#print axioms Trees.qt_determ
#print axioms Trees.ueq_iff_qt
#print axioms Caterpillars.agree_iff_ueq

/-! ## Theorem 1 with the definition of the report (added in version 6)

`AgreeT π S` is the definition of agreement in the report: all caterpillars induce the same
unrooted tree on `S`, as in `agree_iff_ueq`. `kappaT` is `κ_k(m)` defined with it, and
`kappaT_eq` is Theorem 1 for this number. Since `kappaT = kappa` (`kappaT_eq_kappa`), all
statements about `kappa` in this file hold for `kappaT` as well. -/

namespace Caterpillars

open Trees BT

/-- **Agreement as defined in the report.** For every two caterpillars `i` and `j`, caterpillar
`i` on `S`, with its leaves renamed from `π i x` to `π j x`, and caterpillar `j` on `S` are the
same unrooted tree (`UEq`). For empty `S` there is nothing to compare. -/
def AgreeT {α : Type*} {k : ℕ} (π : Fin k → α → ℕ) (S : Finset α) : Prop :=
  ∀ hS : S.Nonempty, ∀ i j : Fin k,
    haveI : Nonempty α := ⟨hS.choose⟩
    UEq ((catS (S.image (π i))).map (π j ∘ Function.invFunOn (π i) S)) (catS (S.image (π j)))

theorem agreeT_iff {α : Type*} {k : ℕ} (π : Fin k → α → ℕ) {S : Finset α}
    (hπ : ∀ i, Set.InjOn (π i) S) : AgreeT π S ↔ Agree π S := by
  rcases S.eq_empty_or_nonempty with rfl | hne
  · constructor
    · intro _ i j a ha
      simp at ha
    · intro _ hS
      exact absurd hS Finset.not_nonempty_empty
  · haveI : Nonempty α := ⟨hne.choose⟩
    rw [agree_iff_ueq π hπ hne]
    exact ⟨fun h => h hne, fun h _ => h⟩

/-- `κ_k(m)` for `k = K + 1`, with agreement as defined in the report (`AgreeT`). -/
noncomputable def kappaT (K m : ℕ) : ℕ :=
  sInf {n | ∀ (β : Type) [Fintype β] [DecidableEq β] (π : Fin (K + 1) → β → ℕ),
    (∀ i, Function.Injective (π i)) → Fintype.card β = n → ∃ S : Finset β, S.card = m ∧ AgreeT π S}

theorem kappaT_eq_kappa (K m : ℕ) : kappaT K m = kappa K m := by
  unfold kappaT kappa
  congr 1
  ext n
  simp only [Set.mem_setOf_eq]
  constructor
  · intro h β _ _ π hπ hn
    obtain ⟨S, hS, hA⟩ := h β π hπ hn
    exact ⟨S, hS, (agreeT_iff π (fun i => (hπ i).injOn)).1 hA⟩
  · intro h β _ _ π hπ hn
    obtain ⟨S, hS, hA⟩ := h β π hπ hn
    exact ⟨S, hS, (agreeT_iff π (fun i => (hπ i).injOn)).2 hA⟩

/-- **Theorem 1 of AMR-2026-060, with the definition of the report.** For `k = K + 1 ≥ 2` and
`m ≥ 4`, `κ_k(m) = (m-3)^(2^(k-1) - 1) (m - 3 + 2^k) + 1`, where `κ_k(m)` is defined with
agreement as the equality of the induced unrooted trees. -/
theorem kappaT_eq (K m : ℕ) (hK : 1 ≤ K) (hm : 4 ≤ m) :
    kappaT K m = (m - 3) ^ (2 ^ K - 1) * (m - 3 + 2 ^ (K + 1)) + 1 := by
  rw [kappaT_eq_kappa]
  exact kappa_eq K m hK hm

end Caterpillars

#print axioms Caterpillars.agreeT_iff
#print axioms Caterpillars.kappaT_eq_kappa
#print axioms Caterpillars.kappaT_eq
