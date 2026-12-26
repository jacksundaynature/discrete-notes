/-!
Three qubits, tensor order A, B, C.  `U` is the six-state unextendible biseparable basis of
arXiv:2508.17154v1, Eq. (6), each vector scaled to integers.  `W` spans its orthogonal complement,
`S` is an orthogonal basis of span(U), and `e` is a product orthogonal basis obtained when A and B
measure in a fixed basis and C in a basis that depends on their two outcomes.
The theorems are finite statements about these integer vectors.  The reading "span(U) and its
complement each have an orthogonal basis that one-way LOCC identifies with certainty" is in the paper.
That `U` is unextendible is not formalised.
-/

abbrev V := List Int

def dot (a b : V) : Int := (List.zipWith (· * ·) a b).foldl (· + ·) 0
def smul (k : Int) (a : V) : V := a.map (k * ·)
def lin (c : List Int) (vs : List V) : V :=
  (List.zipWith smul c vs).foldl (List.zipWith (· + ·)) (List.replicate 8 0)
def tensor (a b c : V) : V := a.flatMap fun x => b.flatMap fun y => c.map fun z => x * y * z

/-- pairwise orthogonal, all non-zero -/
def orthogonal (vs : List V) : Bool :=
  (List.range vs.length).all fun i => (List.range vs.length).all fun j =>
    (dot (vs.getD i []) (vs.getD j []) != 0) == (i == j)

/-- the local factors of the eight outcomes -/
def factors : List (V × V × V) :=
  [([1, 1], [1, -1], [0, 1]),
   ([1, -1], [1, 1], [2, 1]),
   ([1, 1], [1, 1], [1, -1]),
   ([1, -1], [1, -1], [0, 1]),
   ([1, 1], [1, -1], [1, 0]),
   ([1, 1], [1, 1], [1, 1]),
   ([1, -1], [1, 1], [1, -2]),
   ([1, -1], [1, -1], [1, 0])]

def e : List V := factors.map fun f => tensor f.1 f.2.1 f.2.2

def U : List V :=
  [[1, 0, -1, 0, 0, 0, 0, 0],
   [0, 0, 0, 0, 1, 0, -1, 0],
   [-1, 2, -1, 0, 0, 0, 0, 0],
   [0, 0, 0, 0, -1, 0, -1, 2],
   [0, 0, 0, 1, 0, -1, 0, 0],
   [1, 1, 1, 1, 1, 1, 1, 1]]

def W : List V :=
  [[2, 2, 2, 0, -2, 0, -2, -2],
   [1, 1, 1, -3, 1, -3, 1, 1]]

def S : List V :=
  [[-2, 4, -2, -6, 2, 6, 2, -4],
   [1, -2, 1, 0, 1, 0, 1, -2],
   [1, 0, -1, 0, 1, 0, -1, 0],
   [1, 1, 1, 1, 1, 1, 1, 1],
   [1, -2, 1, -2, -1, 2, -1, 2],
   [1, 0, -1, 0, -1, 0, 1, 0]]

/-- outcomes that occur with positive probability on the state `s` -/
def outcomes (s : V) : List Nat := (List.range 8).filter fun i => dot (e.getD i []) s != 0

/-- no outcome occurs for two different states of the list -/
def identifies (states : List V) : Bool :=
  (List.range 8).all fun i => (states.filter fun s => (outcomes s).contains i).length ≤ 1

/-- `e` is an orthogonal basis of the whole space, and it has the form of a one-way protocol:
the first two factors are each of the form (1, ±1), and for fixed outcomes of A and B the two
factors of C are orthogonal. -/
theorem protocol : orthogonal e = true ∧ e.length = 8 ∧
    (factors.all fun f => [[1, 1], [1, -1]].contains f.1 && [[1, 1], [1, -1]].contains f.2.1) = true ∧
    (([[1, 1], [1, -1]] : List V).all fun a => ([[1, 1], [1, -1]] : List V).all fun b =>
      let cs := (factors.filter fun f => f.1 == a && f.2.1 == b).map fun f => f.2.2
      cs.length == 2 && orthogonal cs) = true := by decide

/-- `U` and `W` are orthogonal families with 6 + 2 = 8 members, orthogonal to each other,
so `W` is a basis of the orthogonal complement of span(U). -/
theorem complement : orthogonal (U ++ W) = true ∧ U.length = 6 ∧ W.length = 2 := by decide

/-- `S` is an orthogonal family of six vectors in span(U), hence a basis of span(U). -/
theorem basisOfSpan : orthogonal S = true ∧ S.length = 6 ∧
    smul 1 (S.getD 0 []) = lin [0, 0, 2, -2, -6, 0] U ∧
    smul 1 (S.getD 1 []) = lin [0, 0, -1, -1, 0, 0] U ∧
    smul 1 (S.getD 2 []) = lin [1, 1, 0, 0, 0, 0] U ∧
    smul 1 (S.getD 3 []) = lin [0, 0, 0, 0, 0, 1] U ∧
    smul 1 (S.getD 4 []) = lin [0, 0, -1, 1, -2, 0] U ∧
    smul 1 (S.getD 5 []) = lin [1, -1, 0, 0, 0, 0] U := by decide

theorem span_identified : identifies S = true := by decide
theorem complement_identified : identifies W = true := by decide

/-- control: with 5 e₀ - 2 e₁ instead of 5 e₀ - e₁ the first vector is not in span(U) -/
theorem controlWrongCoefficient : (W.map (dot (lin [5, -2] [e.getD 0 [], e.getD 1 []]))) ≠ [0, 0] := by decide

#print axioms protocol
#print axioms complement
#print axioms basisOfSpan
#print axioms span_identified
#print axioms complement_identified
#print axioms controlWrongCoefficient
