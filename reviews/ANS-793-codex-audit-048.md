# Adversarial audit of AMR-2026-048, 049, 050, 051, 053 and 054

> *Editorial note (2026-12-26; added on publication, not part of the report).* (ANS-793) The report is an audit of the published texts of the six reports named in the title. The corrections that it asks for in [AMR-2026-048](../papers/subtraction-games-near-odd-multiple-odd-band/paper.md), [AMR-2026-049](../papers/push-pull-slowest-graph/paper.md), [AMR-2026-050](../papers/two-length-bar-packings/paper.md) and [AMR-2026-054](../papers/fault-tolerant-identifying-codes-degree/paper.md) are made on 2026-12-26. No new version was made, and the corrections were not reviewed. The programs of the reviewer are not included. In this copy the name of an internal folder is removed. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `02b2c173d09160cad3b2f4b91ca5240b49e796631116df8659756231f5a52481`.

Audit completed: **2026-12-26 11:45:38 JST**.  
Repository HEAD inspected: `87fb09829ededc866d851a81bca3110ecc1a02f3`.

I found **two false summary statements, one missing degenerate-case qualification, and one contradictory statement about review status**. I did **not** find a counterexample to any main theorem under its intended, stated hypotheses.

**No error was found in AMR-2026-051 or AMR-2026-053.**

All line references below refer to the inspected local files. Within each report’s section, `paper.md` and `README.md` mean that report’s files; “repository README” means the top-level `README.md`.

Labels:

- **PROVED:** a complete mathematical argument, including an explicitly identified computer-assisted proof where applicable.
- **COMPUTED:** an exact finite verification over the stated range.
- **CONJECTURED:** a claim not established by the audited proof or computation.

I did not read the earlier review files. My initial definition-level programs were written before inspecting any report program. This was **not a fully blind proof audit**: some initial excerpts contained proof paragraphs alongside the statements, before I completed my own derivations. I did not compile or certify the Lean files.

## 1. Findings, ordered by severity

### 1.1 AMR-2026-048: the abstract omits an essential exclusion

**Verdict: WRONG as an unrestricted summary. Theorem 1 itself is unaffected.**

The abstract, `paper.md:9`, describes the period table for the lower-sign odd band without imposing condition (2), stated at `paper.md:22–25`:

\[
I\le N-2\quad\text{or}\quad 2D-y\le a.
\]

This exclusion is essential even for arbitrarily large \(c\).

Take

\[
a=3,\qquad N=2,\qquad D=2,\qquad \sigma=-1,\qquad I=1,\qquad y=0.
\]

Then \(b=7\), \(h=10\), and \(c=10M+9\). The abstract’s rule would select row (B), predicting

\[
p=b+c=10M+16.
\]

In fact, for **every \(M\ge2\)**,

\[
p=2,\qquad \ell=20M+14.
\]

**PROVED.** Define the ten-letter words

\[
U=0001110221,\quad W=3302010101,\quad V=3102010101.
\]

The Grundy sequence is

\[
U^{M+1}WV^M(01)^\infty.
\]

Here is a finite verification of this formula. Write \(n=10j+r\), \(0\le r<10\). For the long move,

\[
n-(10M+9)=
\begin{cases}
10(j-M-1)+(r+1),&r<9,\\
10(j-M),&r=9.
\end{cases}
\]

Consequently:

- In the \(U\)-blocks the long move is unavailable, except at the final cell, where it supplies another zero and leaves the mex unchanged.
- In the \(W\)-block its values come from \(U\).
- In a \(V\)-block its values come from \(U\), except possibly at residue 9, where the value is \(W_0=3\).
- In the first alternating block its values come from \(W\), with residue 9 coming from \(V_0=3\).
- Subsequently they come from \(V\) or the alternating tail.

Substitution of the displayed words into these ten residue cases, together with the moves 3 and 7, gives exactly their displayed letters. The first block also satisfies the ordinary initial conditions. Induction therefore proves the formula. Its last departure from the alternating tail is the letter 2 at index \(20M+13\), proving the stated least preperiod and period.

The exact residue verification is in `counterfamily.py`. The example \(\{3,7,189\}\) already acknowledged at `paper.md:74` is \(M=18\) of this family.

**Repair:** put the lower-sign restriction into the abstract. The repository README row, line 49, already acknowledges excluded residues near \(a+b\).

### 1.2 AMR-2026-049: the summaries omit \(n\ge3\)

**Verdict: WRONG at \(n=2\). The formal theorems are unaffected.**

Affected locations:

- `paper.md:9`, the abstract;
- report `README.md:5`;
- repository README, line 50.

They state the path value \(n-5/3\), or the corresponding extremal bound, without the restriction \(n\ge3\).

**PROVED.** On \(P_2\), either endpoint calls its sole neighbour at rate one. The transmission rate is therefore 2, giving

\[
a(P_2,v)=\frac12>\frac13=2-\frac53.
\]

The restriction is correctly present in the conjecture at `paper.md:31`, which Theorems 1.1 and 1.2 invoke, and in the path calculation at `paper.md:29`.

**Repair:** add “for \(n\ge3\)” to these summaries; optionally give \(a(P_2,v)=1/2\) separately.

### 1.3 AMR-2026-054: Corollary 4 needs a nonempty-graph convention

**Verdict: GAP in the literal scope; immediately repairable.**

At `paper.md:39`, Corollary 4 says that a cubic graph attaining \(18n/25\) exists exactly when \(n\) is a **positive** multiple of 50. Section 1 specifies finite simple graphs but does not exclude the empty graph.

**PROVED, if empty graphs are allowed.** The empty graph is vacuously 3-regular, its empty detector set satisfies both DET conditions vacuously, and

\[
|S|=0=\frac{18}{25}|V|.
\]

Thus \(n=0\) contradicts the literal “positive multiple” equivalence.

This is a convention issue, not a defect in the positive-order result or its proof.

**Repair:** start the second sentence with “For \(n\ge1\), …”, or replace “positive multiple” by “nonnegative multiple” if empty graphs are retained.

### 1.4 AMR-2026-050: contradictory Lean review status

**Verdict: WRONG internally inconsistent statement; no mathematical theorem is affected.**

At `paper.md:403`:

> “Neither Lean proof has been reviewed by another AI system.”

But the current status box at `paper.md:5`, the statement at `paper.md:30`, report `README.md:18,39`, and the repository README row at line 51 say that the Lean proof of Theorem 4 received confirmation review ANS-655.

These statements cannot all describe the current version correctly. This conclusion uses their internal disagreement, not the earlier review itself.

**Repair:** distinguish the unreviewed Lean proof of Theorems 1–2 from the reported confirmation review of Theorem 4, including its stated limitation that Lean was not built by that reviewer.

## 2. AMR-2026-048 — subtraction games in the odd band

### Main statements, with quantifiers

Let \(a,N,D,I,y,M\) be integers, with

\[
a\ge1,\quad N\ge1,\quad 1\le D\le a,\quad
0\le I<N,\quad0\le y\le D,
\]

and let \(\sigma\in\{-1,+1\}\). Put

\[
b=(2N-1)a+\sigma D,\quad h=a+b,\quad
r=(2I+1)a+\sigma y,\quad c=Mh+r.
\]

Require \(M\ge2\). For \(\sigma=-1\), additionally require

\[
N\ge2,\quad D<a,\quad I\le N-2\ \text{or}\ 2D-y\le a.
\]

**Theorem 1:** for each fixed admissible \(a,N,\sigma,D,I,y\), there exists a threshold \(C\), allowed to depend on all these parameters, such that every \(c\ge C\) in this residue class has least eventual Grundy period

\[
p=
\begin{cases}
b+c,&Ny<ID,\\
h\gcd(N,I)/N,&Ny=ID,\\
h,&ID<Ny<(I+1)D,\\
h\gcd(N,I+1)/N,&Ny=(I+1)D,\\
a+c,&Ny>(I+1)D.
\end{cases}
\]

There is also an integer \(i\ge0\), fixed for this parameter class, such that eventually

\[
\ell(c+h)-\ell(c)=ih.
\]

**Theorem 2:** in the closed middle band \(ID\le Ny\le(I+1)D\), additionally assume \(a\ge2D\) for the lower sign. Use the stated packet process: initial bits mark cells \(1,\dots,y\); those packets start with value \(N-I-1\), and the remaining packets with \(-I\). Packets move by \(y\), consuming an opposite bit and reducing their absolute value when possible. Let \(T\) be their extinction time, and \(W^\pm\) their positive/negative starting labels immediately before extinction.

For \(M\ge\max(N,T)+2\), the period is the table value. If \(T=0\), then \(\ell=0\). Otherwise \(\ell\) is the maximum of the existing entries:

| Sign | Negative packets present | Positive packets present |
|---|---|---|
| \(+\) | \(T(b+c)-a-y-D+\max W^-\) | \(T(a+c)+(N-I-3)h+2a\) |
| \(-\) | \(T(b+c)-2a+D\) | \(T(a+c)+(N-I-3)h+a+y+1-\min W^+\) |

**Theorem 3:** throughout the closed middle band, for \(N\ge2\),

\[
T\le2N-3.
\]

### Independent exact tests

**COMPUTED.**

The direct mex implementation checked **2,657 games** with \(a\le6\), \(N\le4\), every admissible \(D,I,y,\sigma\):

- 1,319 middle-band games, including the threshold \(M=\max(N,T)+2\);
- 706 row-(A) games;
- 632 row-(B) games.

There were no period or applicable preperiod discrepancies. The range includes \(a=1\), \(N=1\), \(D=a\), \(y=0,D\), both equality boundaries, and non-coprime parameters.

A proposed period was certified by equality of a complete window of \(c\) consecutive values. Proper divisors were tested for minimality.

Additional checks:

- **424 outer-band parameter classes**, three consecutive values of \(M\) each: the preperiod increments were equal, nonnegative, and divisible by \(h\).
- **17,358 packet instances**, \(2\le N\le20\), \(1\le D\le40\): all satisfied \(T\le2N-3\). Equality occurred for every tested \(N\).

### Proof audit

The reduction is sound: the max/min recurrence describes the block boundaries; long turns follow the median map; eventual stabilization gives candidate periods. Minimality then comes from zero-run starts and the packet description, rather than from merely observing a repeated word.

| Item | Lines | Verdict and checked step |
|---|---:|---|
| Lemma 1 | 107–175 | **CORRECT.** The simultaneous induction supports the six listed displacement inequalities. The omitted reverse displacement is not silently used. The \(N=1\) case is separate. |
| Lemma 2 | 177–214 | **CORRECT.** The exceptional \(E=D-y\) is needed when \(I=N-1\); the mutual induction for (9)–(10) uses earlier indices. |
| Lemma 3 | 218–242 | **CORRECT.** The positive-sign block endpoints are ordered, and the option sets establish all four mex values. Empty blocks cause no exception. |
| Lemma 4 | 244–270 | **CORRECT.** Condition (2) supplies the endpoint inequality. Constancy of the high values is correctly restricted to \(a\ge2D\). |
| Lemma 5 | 292–310 | **CORRECT.** The assertion concerns finitely many nonempty turns. The short recurrence propagates bounds before equality begins. |
| Lemma 6 | 314–340 | **CORRECT.** Normalization produces bounded monotone integer orbits in the outer cases. A nonconstant periodic orbit in the middle case would force both boundary equalities, contradicting \(D>0\). |
| Lemma 7 | 344–446 | **CORRECT.** The proof supplies the necessary extension from finitely many turns to all later indices. In case (B), defects gain slack until impossible; in case (A), a fixed finite window and the decreasing-position argument eliminate nonconstant cycles. |
| Lemma 8 | 450–466 | **CORRECT.** The normalized long inputs involve the preceding profile. The separate argument for lower-sign high values avoids assuming blockwise constancy when \(a<2D\). |
| Lemma 9 | 546–548 | **CORRECT.** Iterating the inverse update along a surviving packet gives the stated congruence, including the time-zero convention. |
| Lemma 10 | 566–603 | **CORRECT.** Removal of zero packets preserves the stated spacing/bit structure. The final transition cells inherit one common inverse-function residue. |
| Lemma 11 | 638–684 | **CORRECT.** The inverse recurrence yields the different positive and negative switching thresholds. The negative-\(i\) overlap is covered by the preceding level. |
| Lemma 12 | 757–763 | **CORRECT.** Both round invariants are preserved algebraically. |
| Lemma 13 | 787–801 | **CORRECT.** The first nonnegative balance occurs in the indicated run of ones; subtracting the overshoot gives the extinction time. |
| Theorem 1 | 30–40; 468–605 | **CORRECT under (1)–(2).** Fine–Wilf and identifiable zero-run starts exclude a proper outer period. Packet congruences determine the middle-band divisor. Fixed profiles give eventual affine preperiods. |
| Theorem 2 | 609–751 | **CORRECT.** The last nonfinal inverse thresholds determine the last mismatch with the periodic word; the displayed maximum handles either surviving sign. |
| Theorem 3 | 755–823 | **CORRECT.** The first-passage argument gives \(m\le Q\), \(n\le j+P\), hence \(T\le2N-1-Q-o\le2N-3\), with the exchanged-type argument covering the other case. |

The smallest bound \(N=2\) gives \(T\le1\), consistent with both the proof and the independent computation.

### Abstract, status and README

The abstract has the scope error in Finding 1.1. The formal theorem and repository README correctly preserve the exclusion. The status box distinguishes proof, computation, and unreviewed changes; I found no additional mathematical overclaim there.

The lower-sign preperiod assertion outside \(a\ge2D\), and the outer-band extinction bound mentioned only numerically, remain **CONJECTURED/not proved in this report**, as the text says.

## 3. AMR-2026-049 — asynchronous push&pull

### Main statements, with quantifiers

For every finite connected simple graph \(G\), every starting vertex \(v\), and the specified rate-one vertex clocks:

1. If \(n\ge3\) and \(G\) is a tree, every admissible learning order satisfies
   \[
   \sum_{k=1}^{n-1}A(S_k)^{-1}\le n-\frac53.
   \]
   Equality occurs only for a path ordered from an endpoint.
2. The same holds for every connected graph with \(n\ge3\) and maximum degree at most four.
3. For every \(n\ge2\),
   \[
   a(G,v)\le(3-\sqrt2)(n-1)-\frac{d(v)}2.
   \]
4. For pull only, every \(n\ge2\) satisfies
   \[
   a^{\rm pull}(G,v)\le2(n-1)-d(v)\le2n-3.
   \]
   For \(n\ge3\), the stated endpoint-rooted path and endpoint-rooted path with the final triangle are exactly the equality cases.

The extension of item 1 to all connected graphs is **CONJECTURED**.

### Independent exact tests

**COMPUTED.** I generated every labelled simple graph on one through six vertices directly from edge subsets. For the protocol, I checked every connected graph on two through five vertices, every start: **3,806 rooted instances**.

The expected-time calculation used rational subset recursion,

\[
E(S)=\frac{1+\sum_{v\notin S}r_v(S)E(S\cup\{v\})}{A(S)}.
\]

A separate maximum recursion checked every admissible order implicitly. All applicable inequalities and equality descriptions passed. This includes the two-vertex exception to the summaries.

I also reran the published exact proof checks:

- `lemma_exact.py`;
- the degree-four certificate checker: **20,446 configurations**, **58,208 class/configuration pairs**, **331,017 minimal pairs**, and **373 start conditions**; no violations.

The certificate rerun used the author’s checker; it is not a second independent implementation of the entire configuration enumeration.

### Proof audit

| Item | Lines | Verdict and derivation |
|---|---:|---|
| Rate and expectation identity | 15–27 | **CORRECT.** The two directed call processes add to the boundary-edge rate; conditioning on successive informed sets gives (1.1). |
| Potential identities | 59–73 | **CORRECT.** Expected potential drops telescope over the \(n-1\) infections. |
| Lemma 3.1 | 83; 99–147 | **CORRECT.** The \(c=1\) inequality factors as \((D-1)(D-2)\ge0\). The \(c=2\) argument genuinely uses integer degrees. The tangent estimate for \(c=3\) and rational tail bounds for \(c\ge4\) pass the exact check. |
| Theorem 1.1 | 75–97 | **CORRECT.** Charging child infections to parents, then using \(\sum d=2(n-1)\), gives the constant \(5/3\). Equality forces a degree-two continuation from a degree-one root. |
| Theorem 1.4 | 151–161 | **CORRECT.** For \(\Phi=|B|+2|R|\), each boundary vertex contributes at least \(1/|B|\) to drift. Equality permits a single advancing frontier, with only the stated final two-vertex alternative. |
| Theorem 1.3 | 167–197 | **CORRECT.** Positive loss requires a singleton frontier with one informed neighbour. Completing the square gives \(L\le(\frac32-\sqrt2)\delta-\frac12\). The three charging cases use disjoint blocks; a block charged by the following loss has zero positive loss of its own. |
| Theorem 1.2 | 203–278 | **CORRECT, computer-assisted.** The local configurations cover actual transitions. Additional unrealizable configurations strengthen the check. The lower rate \(A'\), minimal-pair pruning, and constant global potential for large boundary size all have the required direction. The certificate and equality list pass. |

### Abstract, status and README

Finding 1.2 is the only error found. The status box correctly calls the degree-four argument computer-assisted and leaves the unrestricted extremal result conjectural. The summaries need \(n\ge3\).

## 4. AMR-2026-050 — two-length bar packings

### Main statements, with quantifiers

For integers \(a,b\ge2\), let \(d(a,b)\) be the infimum/minimum lower covered-cell density among maximal packings of \(\mathbb Z^2\) by horizontal \(a\)-bars and vertical \(b\)-bars.

The principal exact claims are:

\[
d(a,b)\le
\min\left\{\frac{a+b}{ab+1},\frac a{2a-1},\frac b{2b-1}\right\},
\qquad
d(2,b)=\frac b{2b-1}.
\]

Moreover,

\[
d(a,b)=\frac{a+b}{ab+1}
\]

for every pair in either infinite range

\[
a,b\ge4,\quad \frac12\le a/b\le2,
\]

or

\[
a,b\ge5,\quad \frac15\le a/b\le5,
\]

and for \((3,4)\). With shorter length \(4,5,6,7,8\), the additional finite ranges extend the longer length respectively through \(28,60,90,105,120\).

Theorem 13 gives the same lower bound for all \(a,b\ge3\) when neither orientation has a bad chain: a deficient component of long-side contacts, with unit-weight tree contacts and no touching perpendicular ends, away from the boundary.

For all \(a,b\ge4\), putting

\[
A=a-1,\quad B=b-1,\quad p=2AB-2A-B,\quad q=2AB-A-2B,
\]

Theorem 15 gives

\[
d(a,b)\ge
\frac{2(aq+bp)}
{2(aq+bp)+A(2B-1)p+2Aq}.
\]

The unrestricted equality for all \(a,b\ge3\), except \((3,3)\), is **CONJECTURED**.

### Independent exact tests and certificate reruns

**COMPUTED.**

Before reading the report programs, I enumerated occupied-cell masks attainable by disjoint bars on these tori and tested maximality against every possible added bar:

| \((a,b)\) | Torus | Maximal masks | Minimum density |
|---|---:|---:|---:|
| (2,2) | \(3\times3\) | 15 | \(2/3\) |
| (2,3) | \(4\times3\) | 13 | \(3/4\) |
| (3,2) | \(3\times4\) | 13 | \(3/4\) |
| (3,3) | \(4\times4\) | 436 | \(3/4\) |
| (3,4) | \(4\times4\) | 253 | \(3/4\) |
| (4,4) | \(4\times4\) | 1 | 1 |
| (4,5) | \(4\times5\) | 1 | 1 |

These are small tests, not determinations of infinite-plane minima. In particular, the last two are weak tests.

An independently written construction check verified disjointness, maximality and the exact densities of S and V for **all 121 pairs \(2\le a,b\le12\)**.

I then reran the published proof checkers:

- Both ratio certificates, including the **516,874 shrinking comparisons per certificate**: no negative values.
- The separate \((3,4)\) and \((4,5)\) certificates: all stated states and transitions passed.
- All seven fixed-shorter-length certificates: **284 runs and 7,447,864,923 conditions**, with zero violations.

The last reruns use the published checking programs, whose source was inspected; they are not independent implementations of all certificate arithmetic.

### Proof audit

| Item | Lines | Verdict and checked step |
|---|---:|---|
| Theorem 1 | 15–19; 76–96 | **CORRECT.** The S residues assign each occupied cell a unique bar position. Multiplication by \(-b\) verifies vertical maximality. V has disjoint empty-row sets in neighbouring columns. |
| Theorem 2 | 98–124 | **CORRECT.** Mapping each empty cell rightwards is injective. Every bar loses at least the required fraction of possible images; the border accounting gives the stated \(3N\). |
| Lemma 6 | 146–166 | **CORRECT.** The row contact/run count gives \(2ABX_v/b-2E+O(N)\); adding the transposed identity yields the claimed density expression. |
| Proposition 7 | 204–212 | **CORRECT, COMPUTED.** Both base checks and every listed shrinking comparison pass. |
| Proposition 8 | 214–227 | **CORRECT.** At most four clock gaps sum to at least 9. Shrinking a gap of size at least 3 preserves current and next clock classes. Every coefficient pattern is representable at length 11. |
| Theorem 3 | 229–254 | **CORRECT, computer-assisted.** Interpolation covers the ratio interval. Transposition cancels pattern terms, and strip/state potentials telescope with \(O(N)\) boundary cost. |
| Proposition 9 | 260–283 | **CORRECT, COMPUTED.** The two complete transition checks pass for each pair. |
| Theorem 4 | 285–298 | **CORRECT.** The boundary terms give \(C=32709/875<38\) and \(C=28603/1300<23\), respectively. |
| Proposition 11 | 442–468 | **CORRECT, COMPUTED.** The full seven-certificate enumeration reproduces all counts and zero violations. |
| Theorem 10 | 470–484 | **CORRECT, computer-assisted.** Interpolation in \(1/a\) uses the correct endpoints. After division by \(a,b\), the two pattern functions cancel. |
| Proposition 12 | 524–542 | **CORRECT.** Direct elimination of the two empty-cell counts gives the three identities. For \((a,b)\ne(3,3)\), both coefficients of \(P_1,P_2\) are positive. |
| Theorem 13 | 544–546 | **CORRECT.** Without bad chains only \(O(N)\) deficient components remain. |
| Lemma 14 | 552–568 | **CORRECT.** A doubly deficient bar receives an adjacent one-cell gap. The proof that no gap is assigned twice uses \(b\ge4\) essentially. |
| Theorem 15 | 571–585 | **CORRECT.** The two bounds for \(E/X\) have opposite slopes. Their intersection is \(n_v:n_h=p:q\), giving the displayed formula. |

At equal lengths the last expression reduces to \(4a/(2a^2+a+1)\), as stated. Independent rational evaluation also reproduced the listed extreme-ratio examples, including \((4,1000)\).

### Abstract, status and README

The mathematical scope of the abstract and repository README matches the proved ranges. The open conjecture is not presented as proved. Finding 1.4 is the review-status contradiction; I found no mathematical error.

## 5. AMR-2026-051 — error-detecting identifying codes

### Main statements, with quantifiers

A DET:IC \(S\) satisfies, for every vertex \(v\),

\[
|N[v]\cap S|\ge2,
\]

and, for every distinct \(u,v\),

\[
\max\left(
|(N[u]\setminus N[v])\cap S|,
|(N[v]\setminus N[u])\cap S|
\right)\ge2.
\]

For every finite simple cubic graph on \(n\) vertices and every such \(S\),

\[
|S|\ge18n/25.
\]

For every integer \(m\ge1\), a connected cubic graph on \(50m\) vertices attains equality with \(36m\) detectors. A 22-vertex graph has a 16-detector code, while every cubic graph of positive order \(n\le20\) satisfies \(|S|\ge3n/4\).

For the four specified infinite grids, the infimum of upper ball densities over all DET:ICs is respectively

\[
\frac34,\quad\frac{14}{23},\quad\frac8{15},\quad\frac{35}{72}.
\]

### Independent exact tests

**COMPUTED.**

The graph and neighbourhood checker verified:

- the 22- and 50-vertex examples directly;
- connected cyclic covers of each example for \(m=1,2,3,4\);
- all four periodic grid codes, including all comparisons at distance at most two, without identifying distinct infinite-grid vertices merely because they share a period class.

The exhaustive graph-subset search through six vertices found no DET:ICs. Thus that part alone is vacuous evidence for the cubic bound; the explicit examples and covers supply positive instances.

A further independently written C++ checker enumerated **every subset** of each certificate window. Its neighbourhood-condition generator was written from the infinite-grid definitions; it did not import the report checker. This later checker was written after I had inspected the report checker, so it is not blind.

| Grid | All subsets examined | Valid patterns | Minimum certificate value |
|---|---:|---:|---:|
| Hexagonal | 262,144 | 4,393 | 486 |
| Square | 33,554,432 | 2,735,408 | 12,250 |
| Triangular | 1,048,576 | 204,488 | 448 |
| King | 1,048,576 | 257,774 | 1,750 |

Every minimum equals the claimed \(L\), with zero violations. Reversing the sign of one large certificate entry produced respectively **48, 32, 8 and 5 violations**, and each checker returned failure.

### Proof audit

| Item | Lines | Verdict and derivation |
|---|---:|---|
| Local assertions (0)–(3) | 43–51 | **CORRECT.** Adjacent cubic vertices must supply two exclusive detectors on one side, forbidding triangles and yielding the stated restrictions on \(S_i,U_i\). |
| Counting relations | 55–69 | **CORRECT.** Edge incidence gives (a); the injective \(S_2\)-to-\(S_0\) assignment gives (b); capacity gives (c); and \(U_2\)-incidence gives (d). Their weighted sum yields \(7|S|\ge18|U|\). |
| Theorem 1, lower bound | 24; 39–74 | **CORRECT.** Rearrangement gives \(25|S|\ge18n\). The equality ratios are consistent. |
| Theorem 1, constructions | 78–95 | **CORRECT.** The finite examples pass. A simple-graph covering preserves the needed neighbourhood differences; cyclic replacement of a nonbridge gives connected covers of every positive degree. |
| Theorem 1, smallest order | 97–105 | **CORRECT.** Rounding leaves only \(n=18,|S|=13\). The even possibilities \(u_2=0,2,4\) are all excluded by the displayed relations and parity. |
| Proposition 3 | 159–169 | **CORRECT.** Summation over coordinate translates leaves \(O(r)\) potential terms. Each detector is counted at most \(wh\) times, and \(|B_r|=q|T_r|+O(r)\); the factor \(q\) is handled correctly. |
| Theorem 2 | 114–180 | **CORRECT, computer-assisted.** The periodic upper bounds and independently verified local certificates combine through Proposition 3. |

### Abstract, status and README

They agree on the main mathematical scope and correctly credit the earlier refutation of the \(3/4\) conjecture. **No error found.**

## 6. AMR-2026-053 — common subtrees of many trees

### Main statements, with quantifiers

Let \(M_k(m)\) be the least positive \(n\) such that every \(k\)-tuple of unrooted binary trees on the same \(n\) labelled leaves agrees on some \(m\)-leaf induced tree.

For every \(k\ge2\), \(m\ge5\), there are \(k\) caterpillars on

\[
(m-3)^{2^{k-1}}
\]

leaves with no common \(m\)-leaf tree. Hence \(M_k(m)\) is strictly larger.

For every \(k,m\ge2\),

\[
\log_2 M_k(m)\le
1+2^{k-1}(10+3\log_2 k+\log_2 m)
\binom{k+\lfloor m/2\rfloor-1}{k}.
\]

Consequently:

- for every fixed \(m\ge5\), \(\log_2\log_2 M_k(m)=k+O_m(\log k)\);
- the same leading asymptotic holds when \(k\to\infty\) and \(m/k\to0\);
- absolute positive constants bound \(\log_2\log_2 M_k(m)\) above and below by constant multiples of \(k\log_2(2+m/k)\), uniformly for \(k\ge2,m\ge5\).

The quartet case \(m=4\) is a separately cited exponential result.

### Independent exact tests

**COMPUTED.** I constructed the sign-lexicographic orders and compared actual quartet splits on every candidate leaf subset:

| \(k\) | \(q=m-3\) | Leaves | Exact maximum agreement size |
|---:|---:|---:|---:|
| 2 | 2 | 4 | 4 |
| 2 | 3 | 9 | 5 |
| 2 | 4 | 16 | 6 |
| 3 | 2 | 16 | 4 |

Thus no target \(q+3\) agreement set exists. The first case is correctly vacuous for the five-leaf target.

The upper-bound base cases \(m=2,3\) are immediate: all trees agree on any selected two or three leaves.

### Proof audit

| Item | Lines | Verdict and derivation |
|---|---:|---|
| Lemma 4 | 45–49 | **CORRECT.** Restricting to one leaf from each end cherry removes the end-pair ambiguity and leaves \(m-2\) orders equal up to reversal. |
| Lemma 5 | 51–53 | **CORRECT.** A pair’s first differing coordinate determines its complete sign pattern. If all relative-order signs are fixed, every pair first differs at that same coordinate, where its letters must be distinct. The set has at most \(q\) elements. |
| Theorem 1 | 23; 55 | **CORRECT.** Set \(q=m-3\); an \(m\)-leaf agreement would contradict Lemma 5 on \(q+1\) leaves. |
| Lemma 6 | 71–82 | **CORRECT.** Tiny classes either supply a large comb group, or at least \(3|X|/4\) leaves remain. At most \(|X|/8\) cells are singletons; each greedy choice excludes at most \(|X|/(2q)\) leaves, allowing \(q\) separated nonsingleton cells. |
| Proposition 7 | 86–98 | **CORRECT.** The recurrence supplies the two recursive sizes. A comb removes one tree; separated cells allow expansion of both end leaves into cherries. This also works at \(m=4\), where the smaller agreement has two leaves. |
| Theorem 2 | 100–108 | **CORRECT.** Adding \(D\) converts the recurrence to Pascal’s recurrence. Repeated Erdős–Szekeres extraction supplies the factor \(2^{k-1}\); integer rounding costs at most one in \(\log n\). |
| Corollary 3(a) | 110–118 | **CORRECT.** The binomial entropy term is \(o(k)\) when \(m/k\to0\), and polynomial in \(k\) for fixed \(m\). |
| Corollary 3(b) | 120 | **CORRECT.** For \(m<12k\), Theorem 1 suffices. For \(m\ge12k\), the stated choice of \(h\) in the imported construction gives the matching lower order. |
| Corollary 3(c) | 122 | **CORRECT as a literature consequence.** The cited exponential sandwich implies \(\log\log M_k(4)=\log k+O(1)\). |

For the imported lower construction, I also inspected AMR-2026-052, `paper.md:59–94`: agreement splits into at most \(k\) chains; the tree-product construction bounds every chain by \(h+1\), and supplies at least \(2^{h^{\lfloor k/2\rfloor}}\) leaves. These are the facts used in Corollary 3(b).

### Abstract, status and README

The quantifiers, base-two logarithms, special treatment of \(m=4\), and dependence on the imported construction are consistent. The text distinguishes the formalized statements from asymptotic consequences and literature. **No error found.**

## 7. AMR-2026-054 — degree bounds for fault-tolerant codes

### Main statements, with quantifiers

For every finite simple graph \(G\), every nonnegative maximum-degree bound \(\Delta\), and every code \(S\) of the specified kind,

\[
|S|\ge
\begin{cases}
4n/(2\Delta+1),&\text{RED:IC},\\
18n/(6\Delta+7),&\text{DET:IC},\\
15n/(5\Delta+3),&\text{ERR:IC}.
\end{cases}
\]

RED requires twofold domination and symmetric differences of size at least two. DET uses the conditions stated in Section 5 above. ERR requires threefold domination and symmetric differences of size at least three.

For every integer \(d\ge3\), each bound is attained by infinitely many connected \(d\)-regular graphs.

Conditional on \(S\) already being a code, equality is characterized by detector degrees all equal to \(\Delta\), together with:

| Kind | Detector-induced graph and other conditions |
|---|---|
| RED | Components are \(K_{1,3}\); every non-detector has two detector neighbours. |
| DET | Components are alternating cycles of length at least six with a pendant detector at each high vertex; non-detectors have two or three detector neighbours; all two-element detector-neighbourhood sets partition \(S\). |
| ERR | The detector graph is the subdivision of a simple cubic graph; every non-detector has three detector neighbours. |

### Independent exact tests

**COMPUTED.**

The exhaustive definition-level search covered **33,867 labelled simple graphs on one through six vertices**, and every detector subset. It found **7,154 RED codes**, all satisfying the bound. No DET or ERR codes occurred in this range.

To avoid relying on those vacuous cases, the independent neighbourhood checker verified all **42 supplied equality graphs**, for all three kinds and every \(3\le d\le16\), up to **824 vertices**. It checked simplicity, connectivity, regularity, code conditions, equality and the stated detector structure.

A separate seven-vertex RED equality example with four detectors was also checked; its non-detectors have degree two, exercising the maximum-degree theorem beyond regular graphs.

After inspecting the report programs, I ran `check_text.py 12`. All **29 constructions** it produced passed, including the detector-removal controls. This is a rerun of the author’s construction program, not an independent reconstruction.

### Proof audit

| Item | Lines | Verdict and derivation |
|---|---:|---|
| Incidence identity | 45–49 | **CORRECT.** \(\sum_vx_v=\sum_{u\in S}(\deg u+1)\le(\Delta+1)|S|\). |
| Theorem 1, RED | 53–57 | **CORRECT.** Each detector component has at least four vertices and excess at least half its order, yielding \(\sum x_v\ge2n+s/2\). |
| Theorem 1, DET | 59–82 | **CORRECT.** Two-element sets are disjoint. Low detectors form an independent set in the detector graph; \(a\le h\), \(a+2b\le K\), \(K\ge3h\) give \(E\ge s/3\). Therefore \(\sum x_v\ge3n-s/6\). |
| Theorem 1, ERR | 84–92 | **CORRECT.** Degree-two detectors join only high detectors; \(2b\le K\) gives excess at least \(2s/5\), hence \(\sum x_v\ge3n+2s/5\). |
| Theorem 3 | 96–104 | **CORRECT.** Equality forces equality in every count. Duplicate subdividing vertices would violate separation, excluding the unwanted parallel-edge cases. The converse counts also hold. |
| Corollary 4, positive \(n\) | 106 | **CORRECT.** \(\gcd(18,6\Delta+7)=1\), and cubic order is even. The zero-order qualification is Finding 1.3. |
| Lemma 5 | 112–114 | **CORRECT.** Short triple orbits handle the residue modulo three. Each subsequent full orbit excludes only boundedly many shift choices; distinct pair types ensure linearity and distinct triples. |
| Theorem 2 | 118–146 | **CORRECT.** Detector deficits match the pair/triple incidences. The remaining non-detector degrees can be completed by circulants. The displayed overlap bounds verify code separation, and the detector scaffold ensures connectivity. |
| Robust-code derivation | 180 | **CORRECT.** \(a\le K-3h\) and the preceding incidence inequalities give \(5E-2s\ge0\), hence the displayed \(30n/(10\Delta+11)\) bound. |

The empty graph gives equality \(0=0\) in Theorem 1; graphs of positive order too small to support a code are handled vacuously.

### Abstract, status and README

The main bounds and sharpness claims match the proofs. The status box correctly identifies the robust-code discussion as a later addition and does not claim that all constructions are formalized. Apart from the empty-graph qualification in Corollary 4, **no mathematical error was found**.

## 8. Prior-work search: the last six months

The search window was **2026-06-26 through 2026-12-26**. Searches were conducted during this audit on 26 December JST. Older baseline papers were also inspected when necessary to distinguish them from recent results.

For each subject I used general web queries and searches restricted to arXiv, Zenodo and GitHub. Search terms included:

| Report | Topic words and distinctive expressions searched |
|---|---|
| 048 | “three-move subtraction games”, “odd multiple”, “odd band”, period, preperiod, `3a-1` |
| 049 | asynchronous push/pull, rumour spreading, slowest graph, `n-5/3`, sharp linear bound |
| 050 | clumsy/maximal packing, horizontal and vertical bars, different/two lengths, `(a+b)/(ab+1)` |
| 051 | error-detecting identifying codes, cubic, `18/25`, `18n/25`, `14/23`, `35/72` |
| 053 | common/agreement subtrees, multiple phylogenetic trees, caterpillars, doubly exponential, `m-3` |
| 054 | fault-tolerant/error-correcting/redundant identifying codes, maximum degree, sharp lower bounds |

GitHub connector searches additionally covered relevant issues, pull requests and available code in `the-omega-institute/trureturing`, relevant pull requests in `lefttosolve2/open-math-agents`, and the cited quartet repository. Date-qualified issue/PR queries used the six-month interval.

### Records located and their relevance

| Report | Result of the bounded search |
|---|---|
| 048 | Manabe’s current **v3**, revised 8 December, establishes pure-periodicity classification; it does not determine the general positive-preperiod odd-band table. Low’s 22 December paper proves equality of eventual outcome and Grundy periods, not the arithmetic table or packet-time formula. Both are already cited. I found no accessible record containing all three main results. [Manabe](https://arxiv.org/abs/2609.05358), [Low](https://arxiv.org/abs/2612.36820) |
| 049 | The accessible baseline was ACMW’s earlier linear bound and path calculation. I found no recent accessible record containing the sharp tree/degree-four theorem, the stated global constant, or the exact pull equality classification. [ACMW](https://arxiv.org/abs/1411.0948) |
| 050 | Searches did not locate an accessible recent record containing the unequal-length formula over the report’s proved ranges. This is a negative search result, not proof of priority. |
| 051 | **An earlier matching existence result was confirmed:** trureturing’s 20 October issue and 21 October PR give connected cubic graphs of density \(18/25\). The issue expressly leaves optimality open. The audited report already credits this. I found no additional accessible record establishing the matching lower bound or all four grid optima. [Issue 19618](https://github.com/the-omega-institute/trureturing/issues/19618), [PR 19719](https://github.com/the-omega-institute/trureturing/pull/19719) |
| 053 | Currie et al.’s July paper supplies a weaker tower upper bound. Jandhyala’s October/November work supplies the quoted quartet exponential bounds; the tagged repository confirms their scope. Neither accessible source contains the general \(m\ge5\) doubly exponential lower bound and uniform estimate audited here. [Currie et al.](https://arxiv.org/html/2607.12778v2), [Jandhyala’s tagged repository](https://github.com/jvvk/mathematics/blob/common-quartets-v2/common-quartets/README.md) |
| 054 | I found no accessible recent record containing the three sharp general-degree bounds and equality classifications. The cubic DET existence result above is prior work, as acknowledged. The older robust-code theorem is related, but does not establish these three results. |

Checking the **current** Manabe version matters: v2 had only partial necessity results, whereas v3 proves the classification. Thus I found **no wrong attribution** in AMR-2026-048’s statement that Manabe decides pure periodicity.

### Access limits

The following retrievals failed or remained unavailable:

- the Zenodo search API;
- the arXiv API query endpoint;
- the attempted DataCite API search;
- direct Zenodo records `24406672`, `24914908`, and `25166040`;
- DOI retrievals for Zenodo records `24485895` and `24641739`;
- Jandhyala’s author webpage, although its search entry and tagged GitHub README were accessible.

Accordingly, I could not inspect the cited recent Zenodo texts by Brink, Eriksson, He or Bakhodirkhodzhaev through those routes. I also did not obtain the journal text of Jean–Seo or the complete older HKL paper. Search-engine coverage was visibly incomplete, sometimes returning unrelated or older material despite date/topic restrictions.

**Priority remains unestablished for all six reports.** The search confirms some acknowledged prior work; it does not certify absence of an equivalent earlier theorem.

## 9. Reproduction and limits

All new programs, copied checking programs and outputs are confined to the assigned working folder. No repository file was changed; the final repository status check was clean.

The principal independent artifacts are:

- `independent.py`: mex, exhaustive graph/subset, torus and quartet checks;
- `counterfamily.py`: the infinite family disproving the unrestricted 048 abstract;
- `data_checks.py`: graph examples, covers, equality structures and infinite-grid periodic codes;
- `extras.py`: outer preperiod increments, packet boundaries, and S/V constructions;
- `window_inputs.py`, `window_check.cpp`: independent full window enumeration;
- `audit_sources.json`: hashes of the inspected papers and READMEs.

The corresponding outputs include `games_boundary.json`, `graphs.json`, `bars.json`, `trees.json`, `data_checks.jsonl`, `extras.jsonl`, `windows.out`, and `window_controls.out`. Published certificate reruns are retained under `r049/` and `r050/`.

Computations were serial and single-threaded. Each fixed-length certificate invocation had a 290-second timeout. No Lean process, `nice`, or `ps` was used.

The **CORRECT** verdicts above concern the written arguments and explicitly checked finite certificates. They do not constitute a fresh audit of Lean semantics, proof-assistant compilation, or every historical statement about earlier reviews.
