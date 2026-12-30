# Referee report on *Ranks of the two sorting protocol factors for the permutahedron*, version 1

> *Editorial note (2026-12-30, added at publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of version 1 of [AMR-2026-405](../papers/sorting-factor-ranks/paper.md) in a separate session of the same kind of system as the author of the verified draft. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer checked the paired inputs and rank formulas and independently enumerated active sorting words through four wires. No proof repair was required. The publication edits received no further referee review. The referee’s own check programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading replaces the original heading. This note and any missing final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `6b842cdd2f89cfd734b52d7b6e4b7b2805a6ea64e78ba449e1412c78f632e75e`.

CORRECT

**PROVED — CORRECT.** For \(n\ge2\), a sorting network with \(r\) active comparators has
\[
\mathop{\mathrm{rank}}\nolimits(A_+)=\mathop{\mathrm{rank}}\nolimits(B_-)=r,\qquad
\mathop{\mathrm{rank}}\nolimits(A)=r+n-1,\qquad
\mathop{\mathrm{rank}}\nolimits(B)=r+1.
\]
Deletion minimality therefore gives \(\min\{\mathop{\mathrm{rank}}\nolimits_+(A),\mathop{\mathrm{rank}}\nolimits_+(B)\}\ge q+1\). This proves the factor conjecture on p. 19 of the source. The three-wire example has \(\mathop{\mathrm{rank}}\nolimits_+(B)=5<2q=6\), and its slack matrix also has nonnegative rank five.

**COMPUTED — CORRECT.** I independently reproduced the stated enumeration counts, ranks, slack identities, paired-state checks and three-wire certificates. All three release programs also reproduced their archived outputs byte for byte.

**OPEN — CORRECT as scoped.** The paper leaves the general exact nonnegative ranks and the proposed quadratic-family lower bound for \(B\) unresolved. The proof gives no \(q\)-term lower bound for the product \(AB\).

## 1. Source, definitions and statement

### PROVED — CORRECT | `paper.md` lines 9–22, 26–39, 95, 99

I compared the paper with M. Szusterman, [*Markovian protocols and an upper bound on the extension complexity of the matching polytope*, arXiv:2602.11382v1](https://arxiv.org/pdf/2602.11382), especially §4, pp. 8–10, §5.3, pp. 16–18, and §5.4, pp. 18–19.

- Page 18 defines minimality by deleting any nonempty collection of comparator occurrences while keeping the order of the retained occurrences. The definition permits minimal networks of different lengths.
- Page 19 conjectures a lower bound of \(q\) for the smaller nonnegative rank of the **two specified factors**. The paper quotes the concluding inequality accurately. The preceding hope that both ranks equal \(2q\) is stronger.
- Page 10 separately quantifies over randomized protocols computing the slack in expectation. The factor-rank theorem does not establish that claim.
- Section 4.1 uses the state before the comparison, the same chronological order for both runs, opposite sorting directions, and the actual positive parts of signed differences. The sampling probability \(1/q\) cancels the output multiplier \(q\). The messages with sign zero have identically zero output. The displayed factors agree after removing these messages. [Source, pp. 9–10](https://arxiv.org/pdf/2602.11382#page=9) · [Source, pp. 18–19](https://arxiv.org/pdf/2602.11382#page=18)

For completeness, at \(i<j\) write \(u=x_t(i)\), \(v=x_t(j)\). The bits \(00\) and \(11\) preserve the contribution to the scalar product. For \(01\) it changes from \(v\) to \(\min(u,v)\), a decrease of \((v-u)_+\). For \(10\) it changes from \(u\) to \(\min(u,v)\), a decrease of \((u-v)_+\). These are exactly the same-sign products in lines 30–31. The final ascending permutation is \((1,\ldots,n)\). Negating an ascending comparison gives a descending comparison on the negated input, so the final subset is \([|J|]\). Telescoping gives
\[
(AB)_{J,\sigma}=\sum_{a\in J}\sigma(a)-\frac{|J|(|J|+1)}2.
\]
The empty and full subsets give zero rows in \(A\). Including them has no effect on either rank, since a nonnegative factorization extends by zero rows and restricts by row deletion.

## 2. General proof

### PROVED — CORRECT | Activity and minimality, lines 18–20

Given a real input, assign distinct ranks in increasing order, breaking ties arbitrarily. The nondecreasing function taking ranks back to the original sorted values commutes with each minimum and maximum. Thus sorting every permutation suffices even for inputs with ties. If a step never exchanges on permutations, removing it preserves the output on each permutation, hence preserves sorting on all real inputs. Deletion minimality forces \(r=q\). This implication needs no converse.

If \(M=UV\) with inner dimension \(m\), all columns of \(M\) belong to the span of the \(m\) columns of \(U\). Thus \(\mathop{\mathrm{rank}}\nolimits_+(M)\ge\mathop{\mathrm{rank}}\nolimits(M)\). For \(n\ge2\), both asserted full ranks are at least \(r+1\). At \(n=1\), the only word is empty and both factors have rank zero. The theorem correctly excludes this case from the \(r+1\) formula.

### PROVED — CORRECT | Paired inputs, lines 43–47

Fix an active occurrence \(t\). Label each input permutation by whether this occurrence swaps. The identity has label zero because every comparator sends the minimum to the smaller wire index. Some input has label one. The graph generated by exchanging consecutive **values** is connected, since these transpositions generate the symmetric group. A path between the two labels contains an edge with different labels.

Let its endpoints \(p,p'\) differ by exchanging \(v,v+1\), with \(p\) the swapping endpoint at \(t\). Before a direct comparison of these values, the two states differ only by that value exchange. Indeed, a comparison involving just one of them has the same decision in both runs because no third value lies strictly between them. A comparison involving neither also has identical decisions. A comparison involving both sends the same ordered pair to the same wires in both runs, after which the states coincide forever.

They cannot have met before \(t\), since then the decisions at \(t\) would agree. They must meet at \(t\), since every other comparison would give identical decisions. Their ordered pairs there are therefore \((v+1,v)\) and \((v,v+1)\). The proof imposes no restriction on whether earlier nonadjacent comparisons moved one value past the other.

The map \(f(u)=\mathbf1_{u\le v}\) satisfies
\[
f(\min(u,w))=\max(f(u),f(w)),\qquad
f(\max(u,w))=\min(f(u),f(w)).
\]
Applying it to both input permutations gives subsets of size \(v\), where \(1\le v<n\). The two reverse runs have pairs \(01,10\) at \(t\) and coincide afterwards. This proves the precise existential statement even for an arbitrary prefix followed by an active comparison.

### PROVED — CORRECT | Triangular differences, line 49

Order the active steps increasingly. For each such \(t\), the vector
\[
B_-[:,p]-B_-[:,p']
\]
is one at \(t\) and zero at every later step. The same holds for
\[
A_+[J,:]-A_+[J',:].
\]
The diagonal value is one because the two exchanged values are consecutive and the two subset states have opposite unequal bits. Later entries vanish because the states have merged. Restricting to active coordinates gives triangular arrays with unit diagonal, so both ranks are at least \(r\). Taking differences from the original matrices avoids any need for disjoint witnesses.

An inactive step gives a zero \(B_-\) row. If its \(A_+\) column were nonzero, choose a permutation assigning ranks \(1,\ldots,|J|\) to the selected positions and the remaining ranks to the others. Thresholding as above would turn its ascending run into that subset run. Bits \(01\) would force a strict permutation inversion, contradicting inactivity. Hence both ranks are at most \(r\). The opposite signs give diagonal differences \(-1\) and the same later zeros, as claimed.

### PROVED — CORRECT | Full ranks, lines 51–60

With \(d_t=e_{j_t}-e_{i_t}\), \(b_t=B_{t,-,\sigma}\), \(a_t=A_{J,t,+}\), the actual state increments are \(b_td_t\) and \(-a_td_t\). Thus
\[
x_t=h-\sum_{s\ge t}b_sd_s,\qquad
z_t=\chi_{[|J|]}+\sum_{s\ge t}a_sd_s.
\]
The sums include \(t\) because the desired states precede that comparison. Using \(u_+-(-u)_+=u\) gives precisely lines 55–56.

Every plus row of \(B\) lies in the span of the minus rows and the constant row, since \(d_t^\top h=j_t-i_t\). The minus rows vanish on the identity, whereas every plus row is positive there. A sorter with \(n\ge2\) has at least one comparison. This proves \(\mathop{\mathrm{rank}}\nolimits(B)=r+1\).

For \(A\), each minus column is a linear combination of plus columns and functions of \(|J|\). The latter form a space of dimension at most \(n-1\). To attain that bound, restrict to the rows \(J=[k]\), \(1\le k<n\). These bits are already descending, so every plus entry is zero and every minus entry is \(\mathbf1_{i_t\le k<j_t}\). The identity with positions \(k,k+1\) exchanged has exactly one inverted pair. Every comparison other than \((k,k+1)\) fixes it. A sorter must therefore contain that pair. Choosing one occurrence of each adjacent pair gives the identity matrix on the restricted rows. The corresponding minus columns are independent modulo the plus span, proving \(\mathop{\mathrm{rank}}\nolimits(A)=r+n-1\).

For an all-active sorter, \(q+n-1\le 2^n-2\) gives \(q\le2^n-n-1\), including equality at \(n=2\). This justifies the search cap in line 93 independently of any enumeration outcome.

## 3. Three-wire example and the hexagon

### PROVED — CORRECT | Minimality and matrix entries, lines 64–77

For \(C=(13,12,23)\), where \(ij\) denotes \((i,j)\), the first two comparisons select the global minimum for wire 1. The third orders wires 2 and 3. A fixed sequence of swap decisions acts by a fixed wire permutation, so it can send at most one permutation to \(123\). Two comparisons have at most four decision sequences for six inputs. Every proper subsequence fails.

Here are the signed gaps \(x_t(j_t)-x_t(i_t)\) from all six inputs.

| Input | After \(13\) | After \(12\) | After \(23\) | Signed gaps |
|---|---|---|---|---|
| 123 | 123 | 123 | 123 | \(2,1,1\) |
| 132 | 132 | 132 | 123 | \(1,2,-1\) |
| 213 | 213 | 123 | 123 | \(1,-1,1\) |
| 231 | 132 | 132 | 123 | \(-1,2,-1\) |
| 312 | 213 | 123 | 123 | \(-1,-1,1\) |
| 321 | 123 | 123 | 123 | \(-2,1,1\) |

Splitting each gap into its positive and negative parts gives
\[
 B=\begin{pmatrix}
2&1&1&0&0&0\\
0&0&0&1&1&2\\
1&2&0&2&0&1\\
0&0&1&0&1&0\\
1&0&1&0&1&1\\
0&1&0&1&0&0
\end{pmatrix}.
\]

### PROVED — CORRECT | Nonnegative rank of \(B\), lines 79–85 and 22

Let \(R_i\) denote row \(i\) of \(B\). Put \(w=(1,0,0,0,0,1)\). A complete five-term factorization is
\[
U=\begin{pmatrix}
1&0&0&0&0\\
0&1&0&0&0\\
0&0&1&2&0\\
0&0&0&0&1\\
0&0&1&0&1\\
0&0&0&1&0
\end{pmatrix},\qquad
V=\begin{pmatrix}R_1\\R_2\\w\\R_6\\R_4\end{pmatrix}.
\]
Indeed \(R_3=w+2R_6\) and \(R_5=w+R_4\), so \(UV=B\).

For the lower bound, order the five cells as in lines 81–83. Selecting their rows and columns in that order gives
\[
\begin{pmatrix}
2&0&0&1&1\\
0&1&2&0&0\\
1&0&1&0&2\\
0&1&0&1&0\\
0&0&0&0&1
\end{pmatrix}.
\]
The diagonal is positive and every pair of opposite off-diagonal entries has product zero. The positive support of a nonnegative outer product is a rectangle, so one summand cannot cover two diagonal cells without making both cross-entries positive. At least five summands are required. This proves \(\mathop{\mathrm{rank}}\nolimits_+(B)=5=2q-1\) and refutes simultaneous equality of both nonnegative ranks to \(2q\).

### PROVED — CORRECT | Optimality for the slack matrix, line 87

The upper bound follows from \(S=(AU)V\). For the lower bound, write the six slacks on \(\sum_i x_i=6\) as \(x_i-1\) and \(3-x_i\) for \(i=1,2,3\), in the appropriate row order. Their sum is six. The section of the cube by that plane has exactly the six permutations as vertices. With fewer than two coordinates at bounds, one can perturb two free coordinates in opposite directions. Two coordinates at the same bound would force the third outside \([1,3]\). Opposite bounds force the third to be two, and each such point is a vertex.

Suppose \(S=UV\) has \(m\le4\) terms after dropping zero columns of \(U\). In the affine space defined by \(\sum_i x_i=6\) and \(Dx-b=Uy\), impose \(y\ge0\). Every permutation lifts by its column of \(V\), and every projected point satisfies the six inequalities. Convexity gives exactly the hexagon as projection. Each column sum \(c_j\) of \(U\) is positive, so \(c^\top y=6\) bounds every \(y_j\). The singleton slacks determine \(x\) from \(y\). The lift is consequently bounded and has dimension at most \(m-1\le3\).

Only the \(m\) coordinate inequalities can supply facets in its affine hull. In dimension three each vertex admits a triple of independent incident facet equations, and each such triple determines at most one vertex. There are at most \(\binom43=4\) choices. A polygon with at most four facets has at most four vertices, and dimensions zero and one give at most one and two vertices respectively. A linear projection of the convex hull of at most four points cannot have six vertices. Hence \(\mathop{\mathrm{rank}}\nolimits_+(S)=5\).

### PROVED — CORRECT | Convention check, line 89

For distinct permutation values the identity is \(B_++B_-=|x_t(j)-x_t(i)|\) entrywise. The two **support indicators** sum to one. At the first step of \(123\), the two entries are \(2,0\), so the numerical complement formula on p. 19 fails. At \(321\), the transposition of positions 1 and 3 in the identity, the minus column is \((2,0,0)^\top\). This excludes a unit diagonal. A diagonal matrix may have diagonal entries other than one, so the second example is consistent with the source’s literal diagonality claim. [Source, §4.1 and p. 19](https://arxiv.org/pdf/2602.11382#page=19)

## 4. Independent finite checks

### COMPUTED — CORRECT | `paper.md` line 93, `README.md` lines 5–11, `programs/ranks.py` lines 15–142

I wrote `independent.py` and `certificates.py` in the working folder. My enumeration used a graph of reachable **binary** output sets, with a dynamic count of all paths by remaining length. I built the subset traces by complementing bits, applying ascending comparators and exchanging the two sign slots. I evaluated permutation gaps directly, checked every slack entry, used integer elimination, and searched for consecutive-value pairs at each prescribed active step. I also compared the sorted lists of words with the release generator and tested single deletions on permutations.

| Wires | Length | All-active sorters checked | Deletion-minimal | \((\mathop{\mathrm{rank}}\nolimitsA,\mathop{\mathrm{rank}}\nolimitsB)\) |
|---:|---:|---:|---:|---:|
| 2 | 1 | 1 | 1 | \((2,2)\) |
| 3 | 3 | 6 | 6 | \((5,4)\) |
| 4 | 5 | 12 | 12 | \((8,6)\) |
| 4 | 6 | 696 | 576 | \((9,7)\) |
| 5 | 9 | First 40 | 40 | \((13,10)\) |

The four-wire totals are \(708\) and \(588\). The fortieth five-wire word in one-based notation was
\[
12,\ 13,\ 14,\ 25,\ 34,\ 45,\ 12,\ 23,\ 34.
\]
The independent binary graph counted 149,040 all-active length-nine five-wire sorters and 3,120,000 of length ten. The individual five-wire matrix checks covered the stated first 40.

The enumeration is exhaustive in the stated small range for the following reasons.

1. An ascending comparator fixes every already ordered pair and maps every inverted pair to an ordered one. The image set changes exactly when some state swaps. Skipping unchanged images therefore removes only inactive steps.
2. If one state remains on permutations, it must be the identity because the identity is always reachable. On binary inputs the target consists of the sorted vector of every weight. A real output inversion can be separated by a threshold commuting with all comparisons, giving a binary output inversion. This proves the binary test.
3. Each comparator has at most two predecessors per output. With \(s\) steps remaining, more than \(2^s\) permutation states cannot collapse to one. The pruning in `ranks.py` lines 19–28 is valid. The independent binary search used strict image-size decrease and no theorem-based cap.
4. Any sorting subsequence containing an inactive step can be shortened by removing that step, repeatedly if necessary. Thus it suffices in the independent search to test subsequences at possible all-active sorting lengths and follow active edges. The release independently tests all proper subsequences at lines 40–42. Agreement with single deletions was checked only for the enumerated words.
5. At each elimination pivot, replacing a row by a nonzero multiple of itself minus a multiple of an existing pivot row preserves independence modulo the existing span. Division by the gcd in lines 45–59 is exact. Integer matrices have the same rational and real ranks by the minor criterion.

### COMPUTED — CORRECT | `programs/images.py` lines 5–37 and `output/images.txt` lines 1–7

I independently closed each initial image under all ascending comparisons and tested each active pair \(i<j\) for a state \(x\) with \(x_i=x_j+1\) whose swapped state is in the same image. The counts below include the initial image. Edges count an image and a choice of comparison.

| Wires | Binary images | Active edges | Permutation images | Active edges |
|---:|---:|---:|---:|---:|
| 2 | 2 | 1 | 2 | 1 |
| 3 | 7 | 11 | 7 | 11 |
| 4 | 44 | 142 | 47 | 148 |
| 5 | 581 | 3,160 | — | — |

All tested active edges had a partner. Omitting inactive self-loops preserves reachability. Complementing all bits interchanges the ascending and descending conventions. The general proof supplies the witnesses beyond these ranges.

### COMPUTED — CORRECT | `programs/small.py` lines 5–107 and `output/small.txt` lines 1–7

I independently checked the six three-wire sorters with positive-cell certificates and a search for two rows sharing a common nonnegative residual. The following table gives reproducible certificates for all six. Write \(a=12,\ b=13,\ c=23\). Order subset rows by \(001,010,011,100,101,110\), permutation columns lexicographically, and both comparator axes by alternating \(+,-\). A digit string lists the selected column in each successive row, using one-based indices. The \(A\) witnesses use rows 1–6 and the \(B\) witnesses use rows 1–5.

| Word | \(A\) columns | \(B\) columns | Common residual of rows of \(B\) |
|---|---|---|---|
| \(abc\) | 315426 | 16543 | \(R_3-2R_5=R_6-R_4=(0,1,0,0,1,0)\) |
| \(aca\) | 513624 | 16345 | \(R_4-2R_6=R_5-R_3=(0,1,0,0,1,0)\) |
| \(bac\) | 136452 | 25431 | \(R_3-2R_6=R_5-R_4=(1,0,0,0,0,1)\) |
| \(bca\) | 154632 | 25346 | \(R_3-2R_6=R_5-R_4=(1,0,0,0,0,1)\) |
| \(cac\) | 135462 | 16254 | \(R_4-2R_6=R_5-R_3=(0,0,1,1,0,0)\) |
| \(cba\) | 153642 | 16452 | \(R_3-2R_5=R_6-R_4=(0,0,1,1,0,0)\) |

For each witness I tested positivity and every pair of cross-entries. These give lower bounds six and five by the rectangle argument. The six columns of \(A\) give its upper bound. In each last-column identity, keep the four rows other than the two from which multiples were subtracted, and add the displayed residual as a fifth generator. This gives the upper bound five for \(B\). The release’s search for disjoint rank-one rectangles only needs to find a valid product. Its exact multiplication check suffices even though such a search need not find every possible nonnegative factorization.

### COMPUTED — CORRECT | Release integrity and reproduction

I verified every entry in `SHA256SUMS` and ran `ranks.py`, `images.py` and `small.py` sequentially with Python 3.9.6 and assertions enabled. I captured stdout in memory and compared it byte for byte with each archived output. All three matched. I also multiplied the archived \(U,V\) independently and compared the archived \(B\) with my direct traces.

## 5. What failed

### PROVED — CORRECT | Negative controls, `README.md` line 11, `ranks.py` lines 133–141, `images.py` lines 39–47, `small.py` lines 93–105

The attempted stronger assertions fail as follows.

- **Counting inactive comparisons in place of \(r\).** Append five or ten repetitions of \(12\) to \(13,12,23\). Every appended comparison fixes every sorted permutation and every descending subset output. Thus \(q=8,13\) both give ordinary ranks \(5,4\). The nonnegative ranks are at most six by the six rows of \(A\) and six columns of \(B\).
- **Dropping sorting from the full-rank formulas.** The single comparison \(12\) on three wires gives two nonzero disjoint indicator columns in \(A\), of rank two versus \(r+n-1=3\). For \(12,34\) on four wires, the four \(B\) columns for \(1234,2134,1243,2143\) alone have a dependence. To exhibit full rank, use \(1234,2134,1243,1324\). Their columns are \((1,0,1,0)^\top,(0,1,1,0)^\top,(1,0,0,1)^\top,(2,0,2,0)^\top\), so the last is twice the first. Replacing \(1324\) by \(1423\) gives \((3,0,1,0)^\top\). Subtracting the first column from this last one gives \(2e_1\), after which the other three coordinate directions follow. Hence the rank is four versus \(r+1=3\).
- **Allowing reversed orientation.** After \(12\) on two distinct ranks the sole state is \(12\). A comparator sending the minimum to wire 2 swaps, and the partner \(21\) is absent.
- **Requiring a partner for every firing state.** After ascending \(12\) on three bits, \(110\) is reachable and fires at \(23\). Its proposed partner \(101\) violates the prefix condition \(x_1\le x_2\). The proof needs one pair per active occurrence.
- **Extending the five-cell witness or perturbing the product.** Cell \((5,1)\) shares column 1 with \((1,1)\), and both entries are positive. They are compatible. Increasing \(U_{11}\) by one in the displayed product changes entry \((1,1)\) from two to four. The numerical complement and unit-diagonal predictions fail as shown in §3.

### COMPUTED — CORRECT | Execution limitations and corrections

The sandbox rejected the requested priority change with `setpriority: Operation not permitted`. The independent enumeration and the sequential release rerun each completed in about one second or less. I used in-memory output comparison because the supplied shell wrapper creates a temporary directory inside the read-only release.

In my own checker, the initial complement implementation omitted the sign exchange. The two-wire slack check caught it. I corrected the sign order and reran the full range. I also corrected a tuple-versus-list comparison and sorted the length-grouped four-wire enumeration before comparing it with lexicographic output. The corrected checks passed. I found no missing proof step or counterexample to the paper’s stated results.

## 6. What I did not check

**OPEN — CORRECT | `paper.md` line 95.** I did not determine the exact general nonnegative ranks, prove the quadratic-family \(2q-1\) bound, decide the arbitrary-protocol conjecture, or derive a general \(q\) lower bound for the product. I did not compute individual factor matrices for all five-wire sorters, enumerate five-wire permutation images, or determine nonnegative ranks on four or more wires.

I did not run the write-producing shell wrapper itself, test other Python versions, audit the source’s matching-polytope arguments, or verify the release’s historical search and authorship records.
