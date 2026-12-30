-- The partition game CUT when the least odd cut lies between twice and three times the least even cut — Theorem 1.
import Mathlib

def cutOption (C : Set ℕ) (G : ℕ → ℕ) (n z : ℕ) : Prop :=
  ∃ c ∈ C, ∃ parts : List ℕ, parts.length = c + 1 ∧
    (∀ a ∈ parts, 0 < a) ∧ parts.sum = n ∧
    parts.foldl (fun u a => Nat.xor u (G a)) 0 = z

def cutValue (x n : ℕ) := 2 * ((n - 1) / x) + (n - 1) % 2

lemma cutXorLe (a b : ℕ) : a ^^^ b ≤ a + b := by
  by_cases h : a + b = 0
  · simp [show a = 0 by omega, show b = 0 by omega]
  have ih := cutXorLe (a / 2) (b / 2)
  rw [← Nat.xor_div_two] at ih
  have hp := @Nat.xor_mod_two_eq a b
  omega
termination_by a + b
decreasing_by omega

lemma cutBounds (x : ℕ) (_hx : 2 ≤ x) (he : x % 2 = 0) (G : ℕ → ℕ)
    (l : List ℕ) (hl : ∀ a ∈ l, 0 < a ∧ G a = cutValue x a) (u : ℕ) :
    let v := l.foldl (fun z a => z ^^^ G a) u
    v % 2 + l.length ≡ u % 2 + l.sum [MOD 2] ∧
    v / 2 * x + v % 2 + l.length ≤ u / 2 * x + u % 2 + l.sum := by
  induction l generalizing u with
  | nil => simp [Nat.ModEq]
  | cons a l ih =>
    obtain ⟨ha, hg⟩ := hl a (by simp)
    have hs := ih (fun b hb => hl b (by simp [hb])) (u ^^^ G a)
    have hd : G a / 2 * x + G a % 2 ≤ a - 1 := by
      rw [hg, cutValue, show (2 * ((a-1)/x) + (a-1)%2) / 2 = (a-1)/x by omega,
        show (2 * ((a-1)/x) + (a-1)%2) % 2 = (a-1)%2 by omega, Nat.mul_comm]
      have hrem := Nat.mod_add_div (a-1) x
      have : (a-1)%2 ≤ (a-1)%x := by
        -- This bound uses evenness of x.
        have eq := congrArg (· % 2) hrem
        rw [Nat.add_mod, Nat.mul_mod, he] at eq
        simp at eq
        omega
      omega
    have hp : G a % 2 = (a-1)%2 := by rw [hg, cutValue]; omega
    have hv := Nat.mul_le_mul_right x (cutXorLe (u/2) (G a/2))
    rw [← Nat.xor_div_two, Nat.add_mul] at hv
    have hpar := @Nat.xor_mod_two_eq u (G a)
    simp only [List.foldl_cons, List.length_cons, List.sum_cons]
    dsimp only at hs ⊢
    unfold Nat.ModEq at *
    omega

lemma cutFoldPairs (G : ℕ → ℕ) (u a k : ℕ) :
    (List.replicate (2*k) a).foldl (fun z b => z ^^^ G b) u = u := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.mul_succ, List.replicate_succ, List.replicate_succ, List.foldl_cons,
      List.foldl_cons, Nat.xor_assoc, Nat.xor_self, Nat.xor_zero, ih]

lemma cutRep (G : ℕ → ℕ) (u a k : ℕ) (hk : Even k) :
    (List.replicate k a).foldl (fun z b => z ^^^ G b) u = u := by
  obtain ⟨j, rfl⟩ := hk
  rw [← two_mul, cutFoldPairs]

lemma cutOnes (G : ℕ → ℕ) (h : G 1 = 0) (u k : ℕ) :
    (List.replicate k 1).foldl (fun z b => z ^^^ G b) u = u := by
  induction k with
  | zero => rfl
  | succ k ih => rw [List.replicate_succ, List.foldl_cons, h, Nat.xor_zero, ih]

lemma cutBlock (x q r : ℕ) (hr : r < x) (he : x % 2 = 0) :
    cutValue x (q*x+r+1) = 2*q + r%2 := by
  have hd : (q*x+r) / x = q := by
    apply Nat.div_eq_of_lt_le <;> nlinarith
  simp only [cutValue, Nat.add_sub_cancel, hd, Nat.add_mod (q*x) r 2,
    Nat.mul_mod q x 2, he, mul_zero, Nat.zero_mod, zero_add, Nat.mod_mod]


theorem cutNimFormula (C : Set ℕ) (x : ℕ) (G : ℕ → ℕ)
    (h0 : 0 ∉ C) (h1 : 1 ∈ C) (h2 : 2 ∉ C)
    (hx : IsLeast {c | c ∈ C ∧ Even c} x)
    (hG : ∀ n ≥ 1, IsLeast {z | ¬ cutOption C G n z} (G n)) :
    ((∃ y ∈ C, Odd y ∧ 3 ≤ y ∧ y < 2 * x) →
      ∀ n ≥ 1, G n = cutValue x n ∧ G (n + x) = G n + 2) ∧
    ((¬ ∃ y ∈ C, Odd y ∧ 3 ≤ y ∧ y < 2 * x) →
      (∀ n ∈ Set.Icc 1 (2 * x), G n = cutValue x n) ∧
      G (2 * x + 1) = 1 ∧ G (2 * x + 1) ≠ cutValue x (2 * x + 1)) := by
  have hxc : x ∈ C := hx.1.1
  have he := Nat.even_iff.mp hx.1.2
  have h4 : 4 ≤ x := by
    have : x ≠ 0 := fun h => h0 (h ▸ hxc)
    have : x ≠ 2 := fun h => h2 (h ▸ hxc)
    omega
  have hcmin : ∀ c ∈ C, c % 2 = 0 → x ≤ c :=
    fun c hc hh => hx.2 ⟨hc, Nat.even_iff.mpr hh⟩
  have child : ∀ (n c : ℕ) (l : List ℕ), c ∈ C → l.length = c+1 →
      (∀ a ∈ l, 0 < a) → l.sum = n → ∀ a ∈ l, a < n := by
    intro n c l hc hl hp hs a ha
    have hc0 : c ≠ 0 := fun e => h0 (e ▸ hc)
    have hh := (List.perm_cons_erase ha).symm
    have eq := hh.sum_eq
    have len := hh.length_eq
    rw [List.sum_cons] at eq
    rw [List.length_cons] at len
    have low : ∀ t : List ℕ, (∀ b ∈ t, 0 < b) → t.length ≤ t.sum := by
      intro t
      induction t with
      | nil => simp
      | cons b t ih =>
        intro hp'
        have := hp' b (by simp)
        specialize ih (fun u hu => hp' u (by simp [hu]))
        rw [List.length_cons, List.sum_cons]
        omega
    have := low (l.erase a) (fun b hb => hp b (List.mem_of_mem_erase hb))
    omega
  have formula : ∀ n ≥ 1, (n ≤ 2*x ∨ ∃ y ∈ C, Odd y ∧ 3 ≤ y ∧ y < 2*x) →
      G n = cutValue x n := by
    intro n
    induction n using Nat.strong_induction_on with
    | h n ih =>
      intro hn rangeOK
      have prev : ∀ a, 0 < a → a < n → G a = cutValue x a :=
        fun a ha hlt => ih a hlt ha (rangeOK.imp_left (by omega))
      let q := (n-1)/x
      let r := (n-1)%x
      have hr : r < x := Nat.mod_lt _ (by omega)
      have hnq : n = q*x+r+1 := by
        have := Nat.div_add_mod (n-1) x
        rw [Nat.mul_comm] at this
        unfold q r
        omega
      have hg : cutValue x n = 2*q+r%2 := by rw [hnq, cutBlock x q r hr he]
      apply le_antisymm
      · apply (hG n hn).2
        change ¬ cutOption C G n (cutValue x n)
        rintro ⟨c,hc,l,hl,hp,hs,hv⟩
        have hb := cutBounds x (by omega) he G l
          (fun a ha => ⟨hp a ha, prev a (hp a ha) (child n c l hc hl hp hs a ha)⟩) 0
        dsimp only at hb
        change l.foldl (fun u a => u ^^^ G a) 0 = _ at hv
        rw [hv,hg,hl,hs] at hb
        unfold Nat.ModEq at hb
        have hvd : (2*q+r%2)/2 = q := by omega
        rw [hvd] at hb
        have hqm : (q*x)%2 = 0 := by rw [Nat.mul_mod,he]; simp
        have hvp : (2*q+r%2)%2 = r%2 := by omega
        rw [hvp] at hb
        have hc' := hcmin c hc
        omega
      · by_contra! hlt
        rw [hg] at hlt
        apply (hG n hn).1
        let a := G n / 2
        let b := G n % 2
        have hv : G n = 2*a+b := (Nat.div_add_mod _ _).symm
        have hb : b < 2 := Nat.mod_lt _ (by decide)
        have haq : a ≤ q := by omega
        have cutTwo : ∀ i j, i+j+2 = n → G (i+1) ^^^ G (j+1) = G n → cutOption C G n (G n) := by
          intro i j hs hv'
          refine ⟨1,h1,[i+1,j+1],rfl,by simp,by simp; omega,?_⟩
          change (0 ^^^ G (i+1)) ^^^ G (j+1) = G n
          rwa [Nat.zero_xor]
        by_cases hpar : b = r%2
        · have hlt' : a < q := by omega
          refine ⟨x,hxc,(a*x+r+1) :: List.replicate x (q-a), by simp, ?_, ?_, ?_⟩
          · simp only [List.mem_cons, List.mem_replicate]
            grind
          · rw [List.sum_cons,List.sum_replicate,smul_eq_mul,Nat.mul_sub,
                Nat.mul_comm x q,Nat.mul_comm x a]
            have := Nat.mul_le_mul_right x haq
            omega
          · simp only [List.foldl_cons, show ∀ u v : ℕ, Nat.xor u v = u ^^^ v from fun _ _ => rfl,
              Nat.zero_xor]
            rw [cutRep G _ _ _ hx.1.2, prev _ (by omega) (by
              have := Nat.mul_le_mul_right x hlt'
              nlinarith), cutBlock x a r hr he]
            omega
        by_cases eq : a = q
        · have hr1 : 0 < r := by omega
          apply cutTwo (q*x+(r-1)) 0 (by omega)
          rw [prev _ (by omega) (by omega),prev 1 (by omega) (by omega),
              cutBlock x q (r-1) (by omega) he, show cutValue x 1 = 0 by simp [cutValue],
              Nat.xor_zero]
          omega
        by_cases adj : q = a+1
        · have en : n = a*x+(x-1)+r+2 := by rw [adj,Nat.add_mul,one_mul] at hnq; omega
          apply cutTwo (a*x+(x-1)) r (by omega)
          rw [prev _ (by omega) (by omega),prev _ (by omega) (by omega),
              cutBlock x a (x-1) (by omega) he,
              show cutValue x (r+1) = r%2 by simp [cutValue,Nat.div_eq_of_lt hr]]
          have e1 : (x-1)%2 = 1 := by omega
          rw [e1]
          rcases show r%2 = 0 ∨ r%2 = 1 by omega with e | e
          · rw [e,Nat.xor_zero]; omega
          · rw [e, ← Nat.xor_one_of_even (show Even (2*a) from ⟨a, by omega⟩),
                Nat.xor_assoc,Nat.xor_self,Nat.xor_zero]
            omega
        have hgap : (a+2)*x ≤ q*x := Nat.mul_le_mul_right _ (by omega)
        rw [Nat.add_mul] at hgap
        obtain ⟨y,hy,hodd,hy3,hy2⟩ := rangeOK.resolve_left (by omega)
        have hyo := Nat.odd_iff.mp hodd
        have ham : (a*x)%2 = 0 := by rw [Nat.mul_mod,he]; simp
        have hqm : (q*x)%2 = 0 := by rw [Nat.mul_mod,he]; simp
        let t := (n-1-y-a*x-b)/2
        have ht : 2*t+y+a*x+b+1 = n := by unfold t; omega
        refine ⟨y,hy,(a*x+b+1) :: (t+1) :: (t+1) :: List.replicate (y-2) 1,
          by simp; omega, by simp, by simp [List.sum_replicate]; omega, ?_⟩
        simp only [List.foldl_cons, show ∀ u v : ℕ, Nat.xor u v = u ^^^ v from fun _ _ => rfl,
          Nat.zero_xor, Nat.xor_assoc, Nat.xor_self, Nat.xor_zero]
        have hzero : G 1 = 0 := by rw [prev 1 (by omega) (by omega)]; simp [cutValue]
        rw [prev _ (by omega) (by omega), cutBlock x a b (by omega) he]
        rw [cutOnes G hzero, show b%2 = b by omega, ← hv]
  constructor
  · intro hy n hn
    have ha := formula n hn (.inr hy)
    refine ⟨ha, ?_⟩
    rw [formula _ (by omega) (.inr hy),ha]
    unfold cutValue
    rw [show n+x-1 = n-1+x by omega, Nat.add_div_right _ (by omega),Nat.add_mod (n-1) x 2,he]
    omega
  · intro hy
    have small : ∀ n ∈ Set.Icc 1 (2*x), G n = cutValue x n :=
      fun n hn => formula n hn.1 (.inl hn.2)
    refine ⟨small, ?_⟩
    have hval : cutValue x (2*x+1) = 4 := by simpa using cutBlock x 2 0 (by omega) he
    have opt0 : cutOption C G (2*x+1) 0 := by
      refine ⟨x,hxc,(x/2+1) :: (x/2+1) :: List.replicate (x-1) 1,
        by simp; omega, by simp, by simp [List.sum_replicate]; omega, ?_⟩
      have hzero : G 1 = 0 := by rw [small 1 (by constructor <;> omega)]; simp [cutValue]
      simp [cutOnes G hzero]
    have opt1 : ¬ cutOption C G (2*x+1) 1 := by
      rintro ⟨c,hc,l,hl,hp,hs,hv⟩
      have ht := child _ c l hc hl hp hs
      change l.foldl (fun u a => u ^^^ G a) 0 = 1 at hv
      have hb := cutBounds x (by omega) he G l
        (fun a ha => ⟨hp a ha, small a ⟨hp a ha, by have := ht a ha; omega⟩⟩) 0
      dsimp only at hb
      rw [hv,hs,hl] at hb
      norm_num at hb
      have hc' := hcmin c hc
      by_cases hev : c%2 = 0
      · omega
      have hc1 : c = 1 := by
        by_contra hne
        exact hy ⟨c,hc,Nat.odd_iff.mpr (by omega),by omega,by omega⟩
      obtain ⟨a,b,rfl⟩ : ∃ a b, l = [a,b] := by
        match l with
        | [] => simp at hl
        | [a] => simp_all
        | [a,b] => exact ⟨a,b,rfl⟩
        | a::b::d::l => simp at hl; omega
      simp only [List.foldl_cons, List.foldl_nil, Nat.zero_xor] at hv
      simp only [List.sum_cons,List.sum_nil] at hs
      have ha := hp a (by simp)
      have hb' := hp b (by simp)
      rw [small a ⟨ha, by omega⟩,small b ⟨hb',by omega⟩] at hv
      have hd := congrArg (· / 2) hv
      rw [Nat.xor_div_two] at hd
      unfold cutValue at hd
      have eq : (a-1)/x = (b-1)/x := by
        rw [show (2*((a-1)/x)+(a-1)%2)/2 = (a-1)/x by omega,
            show (2*((b-1)/x)+(b-1)%2)/2 = (b-1)/x by omega] at hd
        exact xor_eq_zero_iff.mp hd
      have hA := Nat.mod_add_div (a-1) x
      have hB := Nat.mod_add_div (b-1) x
      rw [← eq] at hB
      have hma := Nat.mod_lt (a-1) (show 0 < x by omega)
      have hmb := Nat.mod_lt (b-1) (show 0 < x by omega)
      by_cases hz : (a-1)/x = 0
      · rw [hz,mul_zero] at hA hB; omega
      · have hpos := Nat.pos_of_ne_zero hz
        have := Nat.mul_le_mul_left x hpos
        simp only [Nat.succ_eq_add_one,zero_add,mul_one] at this
        omega
    have hg1 : G (2*x+1) = 1 := by
      have le1 := (hG _ (by omega)).2 (show 1 ∈ {z | ¬ cutOption C G (2*x+1) z} from opt1)
      have ne0 : G (2*x+1) ≠ 0 := fun h => (hG _ (by omega)).1 (h.symm ▸ opt0)
      omega
    omega

#print axioms cutNimFormula
