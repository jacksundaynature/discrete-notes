**PROVED — Partial formalization completed:** the exact minima for \(d=1\) and \(d=2\), and every upper bound in the paper, are formalized for displaced elements, transpositions, and their union. The \(2n-3\) lower bound for \(d\ge3\) remains incomplete.

**COMPUTED — Deliverable and verification.**

- File: `Comparators.lean`, 1,403 lines.
- SHA-256: `d2cbb3e5c4dd47b74a472ecf28d6d05dd7ab880938cb1da4ec773f99f33c9222`
- Final compilation: exit **0**, **0 errors**, **0 warnings**.
- Final maximum RSS: **1,549,107,200 bytes**, below 2 GB.
- Evidence: `final_compile.log`, `validation.json`.
- Mathlib checkout: `0df444a360eaa60ab8c11dca51a86af692955474`.

The file contains no `sorry`, `admit`, `native_decide`, or new axiom declarations. It ends with 23 `#print axioms` commands. Every reported dependency is contained in:

```text
[propext, Classical.choice, Quot.sound]
```

**PROVED — Mathematical scope.** For standard comparators, the following bounds hold for each of \(D(n,d)\), \(T(n,d)\), and their union, within the paper’s parameter range:

| Displacement | Formalized lower bound | Formalized upper bound |
|---|---:|---:|
| \(d=1\) | \(n-1\) | \(n-1\) |
| \(d=2\) | \(n-1+\lfloor(n-1)/2\rfloor\) | Same |
| \(d\ge3\) | \(n-1+\lfloor(n-1)/2\rfloor\) | \(2n-3\) |

These are general proofs, not bounded numerical checks.

**PROVED — Model and interpretation.** Wires and values are zero-based. A state is `ℕ → ℕ`; valid networks operate only on wires below \(n\). The definitions of execution and validity are:

```lean
def step (c : Comparator) (v : State) : State := fun i =>
  if i = c.1 then min (v c.1) (v c.2)
  else if i = c.2 then max (v c.1) (v c.2) else v i

def run : Network → State → State
  | [], v => v
  | c :: cs, v => run cs (step c v)

def Valid (n : ℕ) (cs : Network) : Prop :=
  ∀ c ∈ cs, c.1 < c.2 ∧ c.2 < n
```

The insertion permutations are defined explicitly:

```lean
def moveLeft (c z : ℕ) : State := fun i =>
  if i = c then z else if c < i ∧ i ≤ z then i-1 else i

def moveRight (x c : ℕ) : State := fun i =>
  if i = c then x else if x ≤ i ∧ i < c then i+1 else i

def Displaced (n d : ℕ) (v : State) : Prop :=
  v = id ∨ ∃ x z, x < z ∧ z < n ∧ z-x ≤ d ∧
    (v = moveLeft x z ∨ v = moveRight x z)

def Transposed (n d : ℕ) (v : State) : Prop :=
  v = id ∨ ∃ x z, x < z ∧ z < n ∧ z-x ≤ d ∧
    v = transposition x z
```

`RepairsDisplaced`, `RepairsTransposed`, and `RepairsUnion` require output equal to `id` for every member of the respective class. The file also proves that the insertion maps are inverse bijections, preserve the finite range, and that valid networks leave every wire \(i\ge n\) unchanged.

**PROVED — Exact principal statements.** All names below are in namespace `OneDisplaced`.

The paper’s proposed size is encoded as:

```lean
def claimedSize (n d : ℕ) : ℕ :=
  if d = 1 then n-1
  else if d = 2 then n-1+(n-1)/2
  else 2*n-3
```

Every upper bound is proved by an explicit network:

```lean
theorem all_upper_bounds (n d : ℕ) (hn : 2 ≤ n) :
    ∃ cs : Network, Valid n cs ∧ RepairsUnion n d cs ∧
      cs.length = claimedSize n d
```

The complete optimality result for \(d=1,2\) is:

```lean
theorem small_displacement_exact (n d : ℕ) (hn : 2 ≤ n)
    (hd : 1 ≤ d) (hd' : d ≤ 2) :
    (∃ cs : Network, Valid n cs ∧ RepairsUnion n d cs ∧
      cs.length = claimedSize n d) ∧
    (∀ cs : Network, Valid n cs →
      (RepairsDisplaced n d cs ∨ RepairsTransposed n d cs) →
      claimedSize n d ≤ cs.length)
```

The lower bound retained for all \(d\ge2\) is:

```lean
theorem all_d_ge_two_lower_bound (n d : ℕ) (hd : 2 ≤ d)
    (cs : Network) (hv : Valid n cs)
    (hs : RepairsDisplaced n d cs ∨ RepairsTransposed n d cs) :
    n-1+(n-1)/2 ≤ cs.length
```

The common upper-bound network repairs the union, while each lower bound already applies to either class separately. Thus these statements establish the claimed minima for all three classes when \(d=1,2\).

**PROVED — Proof structure.** The \(d=1\) lower bound proves that every adjacent comparator must occur, even when arbitrary long comparators are allowed.

For \(d=2\), the formalization proves the local obstruction

```lean
theorem local_two_obstruction (n d x : ℕ)
    (hd : 2 ≤ d) (hx : x+2 < n)
    (cs : Network) (hv : Valid n cs)
    (hs : RepairsDisplaced n d cs) :
    (x,x+2) ∈ cs ∨
      2 ≤ cs.count (x,x+1) ∨
      2 ≤ cs.count (x+1,x+2)
```

Applying this to the three-wire blocks beginning at \(0,2,4,\ldots\) supplies three comparisons per block. Consecutive blocks share one wire, so no comparator belongs to two blocks. A remaining adjacent edge supplies the parity correction. This yields the full lower bound \(n-1+\lfloor(n-1)/2\rfloor\).

The upper bounds use the paper’s adjacent sweep, three parity layers, and two-sweep construction. Their execution is proved directly on the insertion and transposition permutations.

**PROVED — Threshold reduction.** The file proves monotone-map compatibility and the exact threshold criterion:

```lean
theorem threshold_run_iff (cs : Network) (v w : State) :
    run cs v = w ↔
      ∀ t, run cs (threshold t ∘ v) = threshold t ∘ w

theorem repairsTransposed_implies_displaced
    (n d : ℕ) (cs : Network)
    (hs : RepairsTransposed n d cs) :
    RepairsDisplaced n d cs
```

This supplies the transfer of the displaced-element lower bounds to transpositions.

**PROVED — Conditional \(d\ge3\) nesting obstruction.** The timestamp argument in paper lines 60–74 is formalized as:

```lean
theorem two_time_window_impossible (m : ℕ) (hm : 2 ≤ m)
    (e f : ℕ → ℕ) (t u : ℕ)
    (hv : ∀ k, k < m → e k < f k)
    (hl : LeftBoundary e f t)
    (hr : RightBoundary e f (m-2) u)
    (ht : ∀ k, k+2 < m →
      ForwardTriple e f k ∧ BackwardTriple e f k) :
    False
```

Here `Occurs e f k s` means \(s=e_k\) or \(s=f_k\). `ForwardTriple` requires occurrences of three consecutive edges in increasing chronological order; `BackwardTriple` requires the reverse order. The boundary predicates encode the corresponding paths through the single endpoint edges. The proof propagates
\[
e_{k+1}<e_k,\qquad f_k<f_{k+1},
\]
then contradicts the right boundary.

This is a conditional timestamp theorem. It does **not** establish the complete network lower bound.

**Not formalized.** The remaining omissions are:

- Extraction of those timestamp hypotheses from execution inside a window with no long comparator.
- The complete window lemma, including its short-gap cases.
- Selection and disjoint counting of window witnesses needed for the \(2n-3\) lower bound.
- Reduction allowing reversed comparators.
- The paper’s corollary for larger permutation classes.
- Extension to general ordered values with ties and the complete correction-network interpretation.

**CONJECTURED — None added.** The supplied paper claims the missing \(d\ge3\) optimality theorem; this deliverable leaves its formal proof unfinished.

**COMPUTED — Literature search record.** Web searches were conducted on 2026-12-26 using the paper titles, correction networks, minimum size, \(2n-3\), bounded displacement, and one displaced element, including targeted arXiv and GitHub searches.

- Yao–Yao’s technical report explicitly gives the same forward/backward adjacent network with \(2n-3\) comparators. Its discussion preceding Lemma 5 says that this network repairs a binary sequence differing from its sorted version by a transposition. The upper construction therefore has an explicit prior source, beyond the journal abstract’s redundancy bound. [Technical report, printed pp. 6–9](https://ftpmirror.your.org/pub/misc/bitsavers/pdf/stanford/Stanford_CS_TR_Collection_2025-12-12/OCR/CS-TR-79-721-ocr.pdf#page=10), [journal abstract](https://epubs.siam.org/doi/abs/10.1137/0214009).
- Schimmler–Starke’s abstract describes an asymptotically optimal single-fault correction network. I did not obtain its full text and cannot exclude additional exact-size results there. [Publisher abstract](https://epubs.siam.org/doi/abs/10.1137/0218078).
- Extracted portions of Stachowiak’s *Fibonacci Correction Networks* describe improved logarithmic depth and comparator counts optimal up to a constant factor. [Proceedings text](https://www.academia.edu/1456432/Algorithm_theory_SWAT_2000_7th_Scandinavian_Workshop_on_Algorithm_Theory_Bergen_Norway_July_5_7_2000_proceedings).
- Extracted portions of *Lower Bounds on Correction Networks* establish a leading depth constant approximately \(1.44\), rather than the bounded-displacement minimum-size formula. [Paper](https://plouffe.fr/OEIS/archive_in_pdf/lcor.pdf).

The complete bounded-displacement formula and saturation at \(d=3\) were **not found in searched literature**. This is a limited search outcome; **no novelty is claimed**. Several direct PDF opens failed, so the observations above distinguish abstracts and indexed extracted passages from full-text inspection.

**COMPUTED — Reproduction and operational limitations.** The final run used the requested binary, `-M 5000`, and the specified `LEAN_PATH`. The launcher waits while the shared lock exists and never creates or removes it. Lean runs were sequential. The recorded verification timestamp was **2026-12-26 10:28:33 JST**, read using `TZ=Asia/Tokyo date`.

One exploratory run using a broad tactic import reached **2,945,744,896 bytes RSS**, exceeding the requested memory limit. Narrowing the imports reduced the final run below 2 GB. Thus the memory requirement was satisfied by the final artifact’s compilation, but **was not satisfied throughout the session**. A clock-rate query by `/usr/bin/time -l` was denied, and an attempted data-segment limit returned `invalid argument`; those lines were stopped.

A separate read-only semantic review found no important defect in the modeled partial result. It did not independently run Lean. No answer file was written.

---

*Editorial note (2026-12-26; added on publication, not part of the report).* This is the report of OpenAI Codex on the partial Lean proof that it wrote for version 1 of [AMR-2026-083](../papers/comparator-networks-one-displaced-element/paper.md). It is not a review by an independent party, and its marks "PROVED" describe its own work. The file with the SHA-256 given above was not published separately. The published file `lean/Comparators.lean` of version 2 contains its definitions and proofs; three lines of imports were added and the descriptions in the comments were changed. Of the points under "Not formalized", Claude added all except the last one afterwards; so the extension to values with ties is still not in Lean. The logs, the launcher and the validation file are not included. In this copy links to local files are replaced by file names; nothing else was changed. SHA-256 of the original report: `c71702ed077ad48822580030f85e3c206c3c3561c55dad99338a301208a807cf`.
