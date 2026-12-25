**Review of two working notes for AMR-2026-077: explicit constants and the case \(d=2\)**

**Verdict.** The main theorems in both notes are **PROVED**. I found no counterexample. The constants in [A] are valid. The one-exchange theorem, the ID exception, and all cycle minima in [B] are valid. The transfer-matrix argument is a complete computer-assisted proof, rather than an extrapolation from finitely many minima.

Several descriptions need clarification, especially the coverage of [A]’s 72 construction tests.

| Requested item | Verdict |
|---|---|
| 1. Simpson’s theorem and cyclic triples | **PROVED**; the existence conditions were checked against the original paper |
| 2. [A] Steps 3–4, thresholds and constants | **PROVED**; minor exposition **NEEDS FIX** |
| 3. Code properties and connectivity | **PROVED** for all four kinds |
| 4. [A] programs and broken inputs | **ADEQUATE** as finite checks; coverage description **NEEDS FIX** |
| 5. [B] one exchange and the ID exception | **PROVED** |
| 6. Cycle minima and transfer periodicity | **PROVED**, including the computer-assisted all-\(n\) argument |
| 7. Literature | **ADEQUATE** with the access limitations recorded below; no novelty conclusion follows |

Here [A] means the first note, `NOTE.md`, and [B] means the second note, `NOTE.md`. Line references below refer to those frozen files. All cycle statements concern \(n\ge3\).

Both manifests match the request:

- [A] `SHA256SUMS`: `9b8704dd4033cea635c68cf64a09ebda21c4d6595290aea1e716385887926a34`.
- [B] `SHA256SUMS`: `46b78b247d8f186e1e9ff32655a8b7b29cae48d4f869347c1cb113d0172f55d2`.

Every file listed in each manifest passed verification.

**1. Simpson’s theorem and the developed triples — PROVED**

The implication used in [A, lines 29–31] is correct.

With order \(t\) and defect \(D\), a perfect Langford sequence partitions
\[
\{1,\ldots,2t\}
\]
into pairs \((a_j,b_j)\) whose differences are \(D,\ldots,D+t-1\). The hooked version uses
\[
\{1,\ldots,2t-1,2t+1\}.
\]

Simpson’s original Theorems 1 and 2 give the following conditions:

| Type | Size condition | \(D\) odd: \(t\bmod4\) | \(D\) even: \(t\bmod4\) |
|---|---|---|---|
| Perfect | \(t\ge2D-1\) | \(0,1\) | \(0,3\) |
| Hooked | \(t(t-2D+1)+2\ge0\) | \(2,3\) | \(1,2\) |

I checked these statements in the original article’s text, including the \(+2\) in the hooked condition. Thus, for every \(t\ge2D-1\), at least one of the two types exists. [Simpson, *Langford sequences: perfect and hooked*, Discrete Mathematics 44 (1983), 97–104](https://www.sciencedirect.com/science/article/pii/0012365X83900080).

For a pair with \(b_j-a_j=j\), put
\[
(j,\ a_j+D+t-1,\ b_j+D+t-1).
\]
These are positive triples \(a+b=c\). Their entries partition:

- \([D,D+3t-1]\) in the perfect case;
- \([D,D+3t]\setminus\{D+3t-1\}\) in the hooked case.

Consequently, [A] correctly uses the uniform upper bound \(D+3t\). This conversion to cycle difference triples is established earlier work; it also appears explicitly in Section 2 of [Jordon, *Alspach’s Problem: The Case of Hamilton Cycles and 5-Cycles*](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v18i1p82/pdf/).

Suppose now that \(2(D+3t)<s\). Develop each triple \((a,b,c)\), with \(a+b=c\), as
\[
\{i,i+a,i+c\},\qquad i\in\mathbb Z_s.
\]
Its three unordered pairs have cyclic lengths \(a,b,c\). Every such length is less than \(s/2\), and every length occurs in exactly one base triple. Developing an edge of a fixed length produces every edge of that length exactly once. Therefore:

1. the developed triples have no repeated unordered pair;
2. distinct triples intersect in at most one point;
3. there are exactly \(ts\) triples;
4. every point belongs to exactly \(3t\) triples;
5. no triple contains a pair of cyclic distance less than \(D\).

These are precisely the properties needed in [A].

The direct boundary construction in [A, line 32] is also correct. Its \(x\), \(y\), and \(x+y\) coordinates each permute \([-k,k]\). The three resulting coordinate ranges are
\[
[D,3D-2],\quad [3D-1,5D-3],\quad [5D-2,7D-4],
\]
so the triples partition \([D,7D-4]\).

**Exposition fix:** in [A, line 27], “difference less than 20” should explicitly mean **cyclic distance**. For example, the edge \(\{s-1,0\}\) has large ordinary numerical difference.

**2. [A] Steps 1–4 and the constants — PROVED**

Write \(g_0=d-a\), where
\[
a=1,2,3,3
\]
for DET:LD, ERR:LD, DET:IC, ERR:IC, respectively. The parameters are:

| Kind | \(r_0\) | \(D\) | \(m\) | Block unit |
|---|---:|---:|---:|---:|
| DET:LD | 3 | 138 | 123 | 3 |
| ERR:LD | 3 | 138 | 123 | 3 |
| DET:IC | 4 | 278 | 252 | 9 |
| ERR:IC | 4 | 239 | 210 | 15 |

For
\[
t=\left\lfloor\frac{d-a-r_0}{3}\right\rfloor,
\]
the condition \(t\ge2D-1\) follows exactly from
\[
d\ge d_0:=6D+a+r_0-3.
\]
Also,
\[
2(D+3t)\le2d+2D-2a-2r_0.
\]
Thus it suffices to take
\[
C=2D-2a-2r_0+1.
\]
This reproduces all four stated pairs:
\[
(d_0,C)=(829,269),(830,267),(1672,543),(1438,465).
\]
There is no rounding error in these thresholds.

The detector graphs in [A, lines 23–27] have the required properties. The retained unsubdivided edges form a matching. A high vertex therefore has at most one high neighbour. Counting vertices at distance one or two gives forbidden degree at most 7 for the IC constructions; middle vertices have at most six such neighbours and at most one additional paired middle vertex. The LD bound is 4.

The stated numbering confines these pairs to bounded cyclic distance. Independently reconstructed headers attained maximum cyclic distances \(4,2,9,5\), respectively, in the finite ranges reported below.

**Residual degrees and the first block.** Let
\[
r=d-a-3t\in\{r_0,r_0+1,r_0+2\}.
\]
The residual degrees have the following descriptions:

- DET:LD: normally \(r\); when \(s\) is odd, the five vertices of the initial \(P_5\) have residual degree \(r-1\).
- ERR:LD: all residual degrees are \(r\).
- DET:IC: the regular pattern is \((r+2,r,r)\); the bounded initial exceptions include omitted middle vertices and possibly one unpaired middle vertex.
- ERR:IC: the regular pattern is \((r,r,r+1,r+1,r+1)\), with at most four initial omitted middle vertices.

This explains both the \(-5\) in [A, line 42] and why the exceptional part lies entirely in the first block.

**Needed clarification:** [A, line 34] should explicitly mention the five \(r-1\) values for odd DET:LD. The subsequent estimate already accounts for them, so this is not a gap in the construction.

**Block lengths.** Put \(b=\lfloor s/m\rfloor\). At the four thresholds, \(b\ge15\). Distributing the remainder in the stated units gives the following upper bounds:

- LD: \(123+3\lceil40/15\rceil+2=134\).
- DET:IC: \(252+9\lceil27/15\rceil+8=278\).
- ERR:IC: \(210+15\lceil13/15\rceil+14=239\).

These are at most \(D\), as required. Pairs lying inside a block consequently have cyclic distance less than \(D\), and cannot occur in the developed triples.

Outside the first block, each block length is a multiple of its unit. The regular residual patterns have sums
\[
3r,\qquad 9r+6,\qquad 15r+9
\]
over units of lengths \(3,9,15\), respectively. Hence every non-first block has residual sum divisible by 3.

**Assignment of the four-element rows.** For a block \(B\), write
\[
T_B=\sum_{u\in B}r(u),\qquad \rho_B=T_B\bmod3.
\]
Its allowed choices are exactly
\[
X_B=\rho_B+3j,\qquad
0\le X_B\le\left\lfloor T_B/4\right\rfloor.
\]
Their largest value is
\[
h_B=\rho_B+
3\left\lfloor
\frac{\lfloor T_B/4\rfloor-\rho_B}{3}
\right\rfloor
>\frac{T_B}{4}-3.
\]
All blocks except the first have \(\rho_B=0\).

The global congruence \(X\equiv\sum_u r(u)\pmod3\), together with \(X\ge0\), implies that the minimum allocation, \(\rho_{\mathrm{first}}\), is at most \(X\). Sums of the allowed block choices have no gaps in their common progression of step 3. It therefore remains only to bound their maximum.

The following global estimates suffice:
\[
\sum_u r(u)\ge
\begin{cases}
3s-5&\text{DET:LD},\\
3s&\text{ERR:LD},\\
(14/3)s&\text{DET:IC},\\
(23/5)s-8/5&\text{ERR:IC}.
\end{cases}
\]
Since \(b\le s/m\), they imply the weaker bounds quoted in [A, line 37]:
\[
\sum_Bh_B\ge0.72s-2\quad\text{for LD},
\]
and
\[
\sum_Bh_B\ge1.13s-1\quad\text{for IC}.
\]
At \(s\ge2d+C\), these exceed \(d+3\) and \(2d+2\), respectively. Thus every required \(X\) fits.

For a selected \(X_B\), put
\[
N_B=(T_B-X_B)/3.
\]
The conditions \(X_B\equiv T_B\pmod3\) and \(4X_B\le T_B\) give an integer \(N_B\), with \(0\le X_B\le N_B\). Exactly \(X_B\) rows can therefore have size 4 and the other \(N_B-X_B\) rows size 3.

**The exchange inequality.** The inequalities in [A, lines 40–46] are correct. Their guaranteed margins are:

| Kind | Values of \(r\) | Margins \(T_B-6R(1+3R+f)\) |
|---|---|---|
| LD | \(3,4,5\) | \(112,79,10\) |
| DET:IC | \(4,5,6\) | \(240,210,144\) |
| ERR:IC | \(4,5,6\) | \(273,237,165\) |

For DET:IC, a first block of length at least 252 contains at least 84 leaves, supplying at least 168 units above \(252r\). For ERR:IC, the regular prefix count, after at most four omissions, gives at least \(126-3\) units above \(210r\). These justify the lower bounds used in the table.

Moreover,
\[
N_B\ge T_B/4\ge R.
\]
The initial cyclic dealing therefore produces sets without repeated entries. Lemma 2 of AMR-2026-072 applies, and its decreasing potential proves termination of the mathematical exchange procedure.

**The bound on \(n_0(d)\).** From \(F(d,n)\ge pn/q\), every admissible
\[
n\ge q(2d+C)/p
\]
satisfies the construction hypothesis. Rounding to the next admissible integer costs less than 2. Hence all four upper bounds in [A, lines 12–15] follow.

**Needed correction to [A, line 17].** The phrase saying that both LD lower bounds lie approximately \((2/3)d\) below \((2/3)d^2\) is not justified by the quoted bounds. Their expansions are
\[
\frac{(d+2)(2d-6)}3
=\frac23d^2-\frac23d-4
\]
for DET:LD, and
\[
\frac{(d+1)(2d-6)}3
=\frac23d^2-\frac43d-2
\]
for ERR:LD. The second coefficient is \(4/3\), not \(2/3\). This does not affect the theorem.

**3. Code properties, remaining edges, and connectivity — PROVED**

The block exchanges preserve all incidence degrees and row sizes. Their resulting rows contain no forbidden pair and have no repeated pair. Combining them with the developed triples preserves these properties, because their pair lengths belong to disjoint ranges.

The definitions then follow as claimed in [A, line 48]:

- **DET:LD.** Two ordinary outside traces have size at least 3 and intersection at most one. The only possible two-element trace is the special pair. An ordinary trace meets a detector’s open trace in at most one point, so its difference has size at least two. The special-pair comparisons are exactly those checked for the \(P_5\) construction in AMR-2026-072.
- **ERR:LD.** Outside traces have size at least 3 and intersect in at most one point. A detector has at least two detector neighbours. The forbidden-pair condition gives the required mixed symmetric-difference bound, including removal of the detector’s own label. Detector–detector comparisons hold in the long detector cycle.
- **DET:IC.** Ordinary outside traces meet each detector’s closed trace in at most one point, so an ordinary trace has at least two elements outside it. The fixed middle-vertex pairs are disjoint and have endpoints at detector-graph distance at least three; their comparisons with detector traces remain valid.
- **ERR:IC.** Detector closed traces have size at least 3. Their intersection with an ordinary outside trace is at most one, giving symmetric difference at least 4. The detector–detector conditions are those of the subdivided cubic construction.

For the remaining edges, an outside vertex with trace \(A\) needs degree \(d-|A|\). These degrees lie in \([d-4,d-2]\), and their sum is
\[
d(n-s)-(ds-2|E(H)|)
=dn-2ds+2|E(H)|,
\]
which is even.

The number \(n-s\) is sufficiently large for AMR-2026-072, Lemma 3. Indeed, \(s=F(d,n)\le pn/q+2\) and \(q/p\ge d/3\) give
\[
n-s\ge\left(\frac d3-1\right)s-\frac{2d}3
\ge \frac{2d(d-4)}3.
\]
At the stated thresholds this greatly exceeds
\[
\frac{(2d-5)^2}{4(d-4)}
=d-1+\frac9{4(d-4)}.
\]
Thus a simple residual graph exists.

For connectivity:

- Both IC detector graphs are connected, and every outside vertex meets the detector set.
- ERR:LD already has connected detector graph \(C_s\).
- DET:LD can be made connected by AMR-2026-075, Theorem 1, since \(d\ge829\). That theorem preserves the code and the degree sequence. Alternatively, the more specialized exchanges in Section 5 of AMR-2026-072 apply to these traces.

There is no missing connectivity assumption.

**4. [A] programs — ADEQUATE checks, with a coverage correction**

I reran `langford.py`, `four.py traces`, and `four.py full`. All completed with zero failures.

The 72 trace cases are:

| Kind | Cases | Tested \(d\) | Tested \(s\) |
|---|---:|---|---|
| DET:LD | 18 | 829–831 | 1925–1926 |
| ERR:LD | 18 | 830–832 | 1925–1926 |
| DET:IC | 18 | 1672–1674 | 3885–3886 |
| ERR:IC | 18 | 1438–1440 | 3339–3340 |

They implement the developed boundary triples and the block exchanges at the intended scale. However:

1. `four.py`, line 48, fixes \(t=2D-1\). It does not construct general Langford or hooked sequences.
2. **None of these 72 cases satisfies the displayed sufficient condition \(s\ge2d+C\).** Their \(s\) values are slightly smaller. This is possible because the direct boundary construction has maximum difference \(7D-4\), whereas the theorem uniformly allows \(D+3t=7D-3\).
3. The `full` cases have smaller \(d\), use shorter blocks and annealing, and do not implement the proof’s guaranteed exchange regime.
4. `full` verifies the existence of the outside–outside edges by Erdős–Gallai; it does not build those edges. This is correctly disclosed in [A, line 54].
5. The implementation of block exchanges has a finite random-search limit. Its successful runs are checks of particular constructions, not an algorithmic termination proof for every input.

Thus “[A, line 53] proof-sized” is reasonable as a scale description, but should not imply that these cases test instances of the stated sufficient condition.

**The 72 broken inputs are meaningful, but narrow controls.** In `four.py`, line 161, the changed final row contains the first two elements of the first row. It deliberately repeats an existing pair. All 72 reruns were rejected as `common pair`. The mutation can also alter incidence degrees and row size, so it is not a separate test of each validation condition.

To address both limitations, I generated four additional cases satisfying the theorem hypothesis and checked them with a separately written checker:

| Kind | \(d\) | \(n\) | \(s\) | Required \(2d+C\) |
|---|---:|---:|---:|---:|
| DET:LD | 829 | 533780 | 1928 | 1927 |
| ERR:LD | 830 | 533779 | 1927 | 1927 |
| DET:IC | 1672 | 2167867 | 3888 | 3887 |
| ERR:IC | 1438 | 1602121 | 3342 | 3341 |

All passed. The checker independently reconstructs \(H\), the fixed pairs, forbidden pairs and target degrees. Construction generation uses the supplied generator; validation does not use its checker.

For each case I also exchanged two memberships so that every row size and every detector incidence degree stayed unchanged, while an unordered pair became repeated. All four controls were detected.

Additional independent numerical checks covered:

| Kind | Degrees | Tested \(s\) for each degree | Cases |
|---|---|---|---:|
| DET:LD | 829–840 | \(2d+C\le s<2d+C+3m\) | 4428 |
| ERR:LD | 830–841 | same range | 4428 |
| DET:IC | 1672–1683 | same range | 9072 |
| ERR:IC | 1438–1449 | same range | 7560 |

They checked block lengths, divisibility, allocation capacity, \(N_B\ge R\), and the exchange inequality. All passed. These are numerical checks over the stated ranges; the uniform proof is in Section 2 above.

**5. [B] one exchange and the ID exception — PROVED**

The characterization in [B, lines 29–40] is correct for \(n\ge5\):

- LD forbids `000` and `00100`.
- RED:LD has isolated zeros and at least two ones between consecutive zeros.
- DET:LD has isolated zeros and at least four ones between consecutive zeros.
- ERR:LD and RED:IC require the whole vertex set.
- DET:IC and ERR:IC are impossible.

For DET:LD, runs of two ones violate a mixed detector/non-detector condition, while runs of three ones give equal open traces at their ends. Runs of at least four ones avoid both problems. This verifies the potentially delicate distinction between RED:LD and DET:LD.

Cutting one edge of each cycle and reconnecting crosswise amounts to concatenating suitably rotated and oriented words.

- For RED:LD and DET:LD, cutting immediately before a one-run preserves all run lengths.
- An all-one word can be inserted into a one-run of the other word.
- For LD, if both words have a one-run of length at least two, cut inside such runs. Both new boundary one-runs then have length at least two.
- If only one word lacks such a run, cut that word immediately before a singleton zero-run and cut the other inside a long one-run. The two boundaries are safe: one adjoins a singleton zero-run and the other creates a long one-run.
- If neither word has a long one-run, each has a singleton zero-run; otherwise `00100` would occur. Cut immediately after such a zero-run in each word. Each boundary one-run then adjoins a singleton zero-run.

The small input cycles cause no exception. Their non-full LD words are, up to symmetry, `110`, `1100`, and `1110`; their words satisfy the same joining argument. The other relevant small-cycle codes are full sets.

This proves the one-exchange assertion for arbitrary codes, not merely minimum ones. DET:IC and ERR:IC are vacuous.

I independently compared the run characterization with the definitions on every subset of \(C_n\), \(3\le n\le14\), and independently tested all pairs up to dihedral symmetry with \(3\le a\le b\le9\). The counts and results agree with [B]: 2182 LD pairs, 213 RED:LD pairs, 71 DET:LD pairs, 21 RED:IC pairs and 15 ERR:LD pairs, with no failed join.

For ID, let \(M(n)\) denote the minimum over all simple 2-regular graphs. Every identifying code in such a graph has size at least \(\lceil n/2\rceil\): adjacent vertices of a cycle require at least one of the two exterior vertices of their closed neighbourhoods to be a detector, and summing these constraints gives the bound.

For odd \(n\ge11\),
\[
C_5\cup C_{n-5}
\]
has a code of size
\[
3+\frac{n-5}{2}=\frac{n+1}{2}.
\]
Hence \(M(n)=(n+1)/2\), whereas the cycle minimum is \((n+3)/2\).

For even \(n\ge6\), the cycle already attains \(n/2\). For \(n=4,5,7\), no decomposition into smaller code-admitting cycles exists. At \(n=9\), the only additional possibility is \(C_4\cup C_5\), with minimum \(3+3=6\), equal to the cycle minimum. Components \(C_3\) never admit ID.

Therefore the strict discrepancy occurs **exactly for odd \(n\ge11\)**, as stated in [B, line 23].

**6. All cycle minima and the transfer proof — PROVED**

The correct table is:

| Kind | Minimum on \(C_n\) |
|---|---|
| ID | No code at \(n=3\); \(m(4)=m(5)=3\); \(n/2\) for even \(n\ge6\); \((n+3)/2\) for odd \(n\ge7\) |
| LD | \(\lceil2n/5\rceil\) |
| RED:LD | \(n\) for \(n=3,4\); \(\lceil2n/3\rceil\) for \(n\ge5\) |
| DET:LD | No code at \(n=4\); \(\lceil4n/5\rceil\) otherwise |
| ERR:LD | No code at \(n=3,4\); \(n\) for \(n\ge5\) |
| RED:IC | No code at \(n=3\); \(n\) for \(n\ge4\) |
| DET:IC | No code for any \(n\) |
| ERR:IC | No code for any \(n\) |

There are also direct checks of the formulas independent of transfer periodicity.

For LD, let \(s\) be the number of detectors, and let \(z_1,z_2\) count non-detectors with one and two detector neighbours. Distinct singleton traces give \(z_1\le s\), while incidence counting gives
\[
z_1+2z_2\le2s.
\]
Consequently,
\[
2(n-s)=2(z_1+z_2)\le3s,
\]
so \(s\ge\lceil2n/5\rceil\).

For \(n=5k+r\), \(k\ge1\), attain the bound by the cyclic word \((00101)^k\), followed by the following suffix:

| \(r\) | Suffix |
|---:|---|
| 0 | empty |
| 1 | `1` |
| 2 | `01` |
| 3 | `011` |
| 4 | `0101` |

These words avoid `000` and `00100`. The cases \(n=3,4\) use `110` and `1100`.

For RED:LD and DET:LD, the run characterizations give at most \(\lfloor n/3\rfloor\) and \(\lfloor n/5\rfloor\) zeros, respectively. These maxima are attained by distributing the remaining ones between the zeros, with gaps at least two and four. This proves the stated rounded formulas for \(n\ge5\).

ERR:LD requires the full set by triple domination. RED:IC requires the full set because the symmetric difference of adjacent closed traces consists of the two exterior positions, both of which must be detectors. Full sets work in the stated ranges. Adjacent closed traces have directional differences at most one and symmetric difference at most two, proving impossibility for DET:IC and ERR:IC.

For completeness, the odd ID lower bound also has a short independent proof. For \(n\ge6\), ID requires no `000` and no two zeros at cyclic displacement 3. If \(3\mid n\) and \(n\) is odd, displacement-3 edges form three odd cycles. Their independent-set bound allows at most \((n-3)/2\) zeros.

If \(\gcd(3,n)=1\), those edges form one odd cycle. Having \((n-1)/2\) zeros would force, after rotation, the zero set
\[
\{0,6,12,\ldots,6(k-1)\}\pmod n,\qquad n=2k+1.
\]
For \(n=6\ell+1\ge7\), this contains \(0,n-1,n-2\). For \(n=6\ell-1\ge11\), it contains \(0,1,2\). Both violate domination. Thus at least \((n+3)/2\) detectors are required. The word
\[
1(01)^{(n-3)/2}11
\]
attains this bound. Alternating words attain \(n/2\) for even \(n\ge6\); the small exceptions are checked directly.

**Why the transfer argument proves all \(n\).** The five-position window checks domination at its second position and comparisons with vertices at distance one and two. On a cycle of length at least 7, every remaining pair has disjoint closed neighbourhoods. The domination requirements then make its separation condition automatic, for each of the eight definitions.

A state records four consecutive bits. Appending a fifth bit creates a transition precisely when the window conditions hold, with weight equal to the appended bit. Closed walks of length \(n\) correspond to valid cyclic words, with total weight equal to their number of detectors. Therefore
\[
m(n)=\min_i(A^n)_{ii}
\]
over the min-plus semiring, with \(+\infty\) representing an impossible walk.

The important point is that `cycles.py`, lines 52–53, tests **all matrix entries**, including equality of finite supports. It does not merely compare the diagonal minima. If
\[
A^{n_0+p}=A^{n_0}+q,
\]
then multiplication by \(A^r\) gives
\[
A^{n_0+p+r}=A^{n_0+r}+q
\qquad(r\ge0).
\]
One exact matrix identity therefore proves every subsequent recurrence.

I reconstructed the matrices without importing the supplied programs and verified these exact identities:

| Kind | \(n_0\) | \(p\) | \(q\) |
|---|---:|---:|---:|
| ID | 13 | 2 | 1 |
| LD | 6 | 5 | 2 |
| RED:LD | 6 | 3 | 2 |
| DET:LD | 8 | 5 | 4 |
| RED:IC | 3 | 1 | 1 |
| ERR:LD | 2 | 1 | 1 |
| DET:IC | 1 | 1 | 0 |
| ERR:IC | 1 | 1 | 0 |

For the last two kinds the transition matrix has no finite entries. The identity is therefore an impossibility certificate, not a claim of constant finite minimum.

The finite base values were independently obtained by exhaustive search for \(3\le n\le14\). The independently computed matrix minima also agreed with the formulas for \(5\le n\le100\). The all-\(n\) conclusion follows from the matrix identities and induction, not from the latter finite comparison.

Thus [B, line 60] is a complete computer-assisted proof. Publishing the identities or their certificates alongside the explanatory induction would make this easier to audit.

**7. Literature and reproducibility**

Literature searches were performed on **2026-12-25 JST**. They included arXiv and web searches for Langford sequences with locating or identifying codes, cycle minima, error-detecting locating-domination, and the named papers; web-indexed searches restricted to OEIS, `the-omega-institute/trureturing`, and Left to Solve pull requests were also made. Those repository searches were limited index searches, not exhaustive repository audits. No MathOverflow page or Stack Exchange API was used.

The principal findings are:

- Simpson’s original paper was accessible as text and confirms the exact existence conditions used in [A]. Its citation can now replace the indirect reliance on arXiv:2608.23881.
- The Langford-to-cycle-difference construction is established earlier work, as noted in Section 1.
- The ID citation in [B, line 56] can be made precise. Setting \(r=1\) in Theorem 3 of [Chen–Lu–Miao, *Identifying codes and locating-dominating sets on paths and cycles*](https://arxiv.org/pdf/0908.2750) gives \((n+3)/2\) for odd \(n\ge7\). Their Theorem 5 covers \(C_5\). The formula is therefore no longer an unchecked attribution.
- Proposition 1 of [Jean–Seo, *On Redundant Locating-Dominating Sets*](https://arxiv.org/pdf/2209.04500) explicitly gives the RED:LD cycle formula, including the \(n=3,4\) exceptions.
- Proposition 5 of [Slater, *A framework for faults in detectors within network monitoring systems*](https://wseas.com/journals/mathematics/2013/275706-146.pdf) gives \(\operatorname{DET:LD}(C_8)=7\) and \(\operatorname{RED:LD}(C_8)=6\), agreeing with [B]. It does not supply the general DET:LD cycle formula in the passages examined.
- The full texts of Slater’s 2002 paper, the Jean–Seo *Progress* paper, and Seo–Slater’s 2015 paper could not be retrieved through the attempted endpoints. Their possible coverage of the general DET:LD formula remains unverified. Failure to find the formula in the accessible sources is not evidence of novelty.

All original checks completed successfully. In particular, the `full` rerun reproduced all 33 cases and all detector-deletion controls recorded in [A, line 54].

The independent programs and logs are retained in the working folder:

- `independent_bounds.py` and `independent_bounds.log`;
- `independent_headers.py` and `independent_headers.log`;
- `independent_constructed_traces.py` and its log;
- `independent_cycles.py`, its log, and `independent_cycle_certificates.json`;
- `independent_words.py` and its log;
- `run_frozen.py`, `rerun_A.log`, and `rerun_B.log`.

At most two computational workers ran concurrently. The host rejected attempts to install `RLIMIT_AS`, `RLIMIT_DATA`, and `nice(15)` settings; these limitations were recorded, and the project’s explicit allowance to run without `nice` was followed. The largest recorded peak RSS was **1,448,198,144 bytes**, below 4 GB.

The substantive results need no mathematical repair. The changes needed are the explicit DET:LD residual exception, the cyclic-distance wording, the corrected ERR:LD lower-bound summary, and an accurate account of what the construction tests cover.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* This report is about two working notes in Japanese, on the explicit constants and on d = 2. The notes are not published, so the line numbers do not refer to a published file. The four corrections named at the end are made in the English text, which was written afterwards; the 72 tests of the note are replaced by tests that satisfy s ≥ 2d + C. The programs written for the review are not included. In this copy the title and the names of two internal folders were replaced; nothing else was changed. SHA-256 of the original report: `f0a250633d86ae68021a5cd4f54a3ae9187ecdb7147d68c99af609e60614501e`.
