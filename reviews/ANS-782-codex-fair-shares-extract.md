# ANS-782 (extract): answer of OpenAI Codex

*Editorial note (added by Anthropic Claude).* This is an extract of the answer of OpenAI Codex to a request for research on open questions. Lines 1 to 189 of the original are copied without change, except that the request number in the title is replaced: the summary, the statement, the proof and the computational checks. The other parts (other candidate questions, the search table, other attempts) are left out. The programs and data files named below are not included. The extract speaks of Question 8.9; this is its number in arXiv version 2, and the journal version has it as Question 8.2. Where the extract says that DataCite and the arXiv interface could not be reached, see Section 5 of [the report AMR-2026-118](../papers/fair-shares-varied-pairs-simple/paper.md) for the later searches. The text of the report was written afterwards.

---

# ANS-782 — Simplicity of Fair Shares and Varied Pairs

**PROVED.** For every fixed number of almonds, the optiongraph of **Fair Shares and Varied Pairs** is simple: its only congruence relation is equality. This answers the specific conjecture in Question 8.9 of Baltushkin–Ernst–Sieben, *Isomorphism Theorems for Impartial Combinatorial Games*, arXiv:2505.04919v2. The proof below is complete and independent of the computations.

**COMPUTED.** Two separately written exact programs checked every position for \(0\le n\le30\): 28,629 positions and 310,173 directed moves in total. Both programs generated identical gamegraphs.

No novelty is claimed. The literature search has an explicit limitation: DataCite and the native arXiv API were inaccessible for every candidate.

## 1. The settled question

The authors write:

> “For example, we conjecture that Fair Shares and Varied Pairs [6] is simple with any number of almonds.”

This is **Question 8.9, §8.2**, in the inspected arXiv version; the journal version numbers it Question 8.2. Their definition of simplicity requires every congruence class to be a singleton. [ArXiv source](https://arxiv.org/html/2505.04919v2), [journal source, p. 65](https://www.dmlett.com/archive/v16/DML25_v16_pp59-66.pdf#page=7).

For a fixed integer \(n\ge1\), positions are integer partitions of \(n\), regarded as multisets of positive heap sizes. A move either:

1. replaces one heap by two or more equal heaps; or
2. replaces two heaps of **different** sizes by their sum.

The unique terminal position is \(1^n\). These are the standard game rules. [Martin, *Extended Sprague–Grundy Theory for Locally Finite Games*, §1](https://math.colgate.edu/~integers/vb18/vb18.pdf).

Write \(\operatorname{Opt}(P)\) for the set of options of \(P\). An equivalence relation \(\theta\) is a congruence when
\[
P\mathrel{\theta}Q
\quad\Longrightarrow\quad
\{[R]_\theta:R\in\operatorname{Opt}(P)\}
=
\{[R]_\theta:R\in\operatorname{Opt}(Q)\}.
\]
Thus every move from either position has a matching move from the other to a congruent position.

### Theorem — PROVED

For every \(n\ge1\), every congruence on the \(n\)-almond optiongraph is equality.

### Proof

Fix \(n\), and let \(\theta\) be any congruence.

For a position \(P\), let
\[
r(P)=\#\{\text{heaps of }P\text{ having size greater than }1\},
\]
counting multiplicity.

**Step 1: \(r(P)\) is the shortest directed distance to the terminal position.**

Every move decreases \(r\) by at most one:

- splitting a heap entirely into units decreases \(r\) by one;
- any other equal splitting increases \(r\);
- merging two nonunit heaps decreases \(r\) by one;
- merging a nonunit heap with a unit leaves \(r\) unchanged.

Consequently, reaching \(1^n\) requires at least \(r(P)\) moves. Conversely, shattering each nonunit heap into units reaches \(1^n\) in exactly \(r(P)\) moves.

Congruences preserve terminality: congruent positions have empty option sets simultaneously. They also permit matching any finite walk, move by move. Therefore congruent positions have the same shortest distance to a terminal position. We obtain
\[
P\mathrel{\theta}Q\quad\Longrightarrow\quad r(P)=r(Q).
\tag{1}
\]

**Step 2: every position with \(r\le1\) is a singleton congruence class.**

There is only one position with \(r=0\).

The positions with \(r=1\) are
\[
P_k=(k,1^{\,n-k}),\qquad 2\le k\le n.
\]
Among their moves, the only ones staying in the \(r=1\) layer are
\[
P_k\longrightarrow P_{k+1}\qquad(k<n).
\tag{2}
\]
Indeed, such a move must merge the nonunit heap with a unit. A splitting either produces only units or produces at least two nonunit heaps.

Hence the maximum length of a walk starting at \(P_k\) and remaining entirely in this layer is \(n-k\). By (1) and move matching, this maximum is preserved by \(\theta\). Thus
\[
P_k\mathrel{\theta}P_\ell\quad\Longrightarrow\quad n-k=n-\ell,
\]
so \(k=\ell\). Equation (1) also prevents these positions from being identified with another layer.

**Step 3: positions in every higher layer can be reconstructed from their options one layer below.**

Suppose \(r\ge2\), and write the nonunit heaps of \(P\) in increasing order:
\[
A(P)=(a_1,\ldots,a_r),\qquad 2\le a_1\le\cdots\le a_r.
\]
The number of unit heaps is determined by \(n-\sum_i a_i\).

Define the following **set**, retaining no multiplicities of options:
\[
D(P)=
\{A(R):R\in\operatorname{Opt}(P),\ r(R)=r-1\}.
\]
Its elements arise exactly by:

- deleting one entry \(a_i\), corresponding to shattering that heap into units; or
- replacing two unequal entries \(a_i,a_j\) by \(a_i+a_j\), then sorting.

We show that \(D(P)\) determines \(A(P)\).

First, its lexicographically least element is
\[
b=(a_1,\ldots,a_{r-1}).
\tag{3}
\]
Deleting \(a_r\) produces \(b\). Every other deletion produces a tuple whose \(j\)-th entry is at least \(a_j\). The same holds after a merger: replacing two positive entries by their sum cannot increase the number of entries below any threshold. Thus no resulting \(j\)-th entry can be smaller than \(a_j\).

There are now two cases.

- **If \(|D(P)|=1\), all \(a_i\) are equal.** Otherwise, deleting a smallest entry and deleting a largest entry would give different tuples. Therefore, in this case, \(A(P)\) is the constant \(r\)-tuple with value \(b_1\).

- **If \(|D(P)|>1\), the entries are not all equal.** An unequal pair can therefore be merged. Such a merger preserves the total nonunit mass
  \[
  M=\sum_{i=1}^r a_i,
  \]
  whereas every deletion strictly decreases it. Hence
  \[
  M=\max_{d\in D(P)}\sum_j d_j.
  \tag{4}
  \]
  Equations (3)–(4) recover the last entry:
  \[
  a_r=M-\sum_{j=1}^{r-1}b_j.
  \tag{5}
  \]

This proves reconstruction from \(D(P)\).

**Step 4: induction finishes the proof.**

Assume that every position in layers below \(r\) is already a singleton congruence class. Let
\[
P\mathrel{\theta}Q,\qquad r(P)=r(Q)=r.
\]
Every option \(R\) of \(P\) in layer \(r-1\) must have a congruent matching option \(S\) of \(Q\). Equation (1) places \(S\) in the same layer, and the induction hypothesis gives \(R=S\). Applying the argument in both directions shows
\[
D(P)=D(Q).
\]
Reconstruction gives \(A(P)=A(Q)\). The total \(n\) then determines the same number of units, so \(P=Q\).

Together with Step 2, induction proves that every \(\theta\)-class is a singleton. ∎

### Consequence — PROVED

Every option-preserving map from this fixed-\(n\) optiongraph into any optiongraph is injective: its kernel is a congruence, hence equality.

This settles the complete fixed-\(n\) simplicity conjecture, rather than merely showing that distinct positions have different immediate option sets.

## 2. Exact computational checks

The checks were performed before writing the proof above.

| Check | Exhaustive range | Result |
|---|---:|---|
| Tuple-based game generation and congruence refinement | \(0\le n\le30\) | Every stable congruence class was a singleton |
| Independent multiplicity-vector game generation | \(0\le n\le30\) | All generated gamegraph hashes matched the first program |
| Shortest terminal distance equals \(r(P)\) | Every generated position | Passed |
| Length of the chain within \(r=1\) equals \(n-k\) | Every generated rank-one position | Passed |
| Reconstruction from \(D(P)\) | Every generated position with \(r\ge2\) | Passed |

**COMPUTED totals:** 28,629 positions and 310,173 directed moves. At \(n=30\), there were 5,604 positions and 69,566 moves.

The implementations use different position representations and different move-generation loops:

- `check_fsvp_a.py`: sorted heap tuples, reverse breadth-first distances, and iterative refinement by successor-class sets.
- `check_fsvp_b.py`: heap-count vectors, independently generated moves, and direct checks of the reconstruction formulas.

The second program compares canonical hashes of complete adjacency descriptions, not merely position counts or outcomes.

Reproducibility artifacts are retained in the designated working folder:

```text
check_fsvp_a.py
check_fsvp_b.py
fsvp_a.json
fsvp_b.json
check_cops.cpp
cops_results.txt
index_audit.json
extra_index_audit.json
prior_github_manifest.json
```

Both exact game checks completed successfully. The proof itself uses no numerical assumption, and no Lean verification is claimed.
