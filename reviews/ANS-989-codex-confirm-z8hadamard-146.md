# Confirmation review of AMR-2026-146, version 1

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-146](../papers/z8-hadamard-codes-length-16/paper.md) made after the review [ANS-966](ANS-966-codex-review-z8hadamard-146.md); the line numbers refer to it. The two points on line 5 were corrected afterwards; this was not reviewed again. ANS-921 is [the review of AMR-2026-135](ANS-921-codex-review-z4z8-135.md). Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `29c69d1451eeb112480de8783dee3eb372372e136ae53c25cefd3466ea97805b`.

**Theorem 4 and Proposition 5 are CORRECT.** I withdraw one sentence in ANS-966, line 162, about the second octary family: “Otherwise the rank is 6 and the kernel has dimension 3.” A nonconstant affine twist still gives \((5,5)\). The correct test is **affine versus nonaffine**, as stated later in that same paragraph. This correction preserves the three-class conclusion, the identification with [8, Example 5.5], and the permutation. The release program handles both cases correctly.

The revised account of [7] and the addition of [11] are **CORRECT**. I found two remaining editorial issues in line 5, concerning the reference to Remark 2 and the link to ANS-921.

I compared the two copies of `paper.md` and verified all 16 entries of the release manifest. The SHA-256 of `SHA256SUMS` is `ca75042e05e07d5aecbe8623ad86042176c5eba7771e38bb903716bfb4872877`. The enclosed ANS-966 is byte-identical to the earlier report. Line numbers below refer to the release unless identified as old or as source lines.

## 1. Verdicts on the changes

| Old → new lines | Verdict | Finding |
|---|---|---|
| 5 → 5 | **CORRECT** for the account of ANS-966. **WRONG** remark number. **GAP** in the link | ANS-966 gives the classification and the mixed permutation. The earlier mixed-to-pure permutation is **Remark 3** of AMR-135, also Remark 2 of the present report, line 77. Specify which report is meant. The ANS-921 link does not resolve from the supplied release tree. |
| 9 → 9 | **CORRECT — PROVED and COMPUTED** | The rank statement now includes the zero-word hypothesis. The frequencies count unit tuples. The 16 labelled images of \(C_U\) represent all three binary classes, and the rank-6 class has the claimed mixed realization. |
| 15–18 → 15–18 | **CORRECT — source check** | The Gray map, componentwise extension, binary equivalence, additive generator matrix and Krotov equivalence are accurately distinguished. Section VI and Theorem 6-3 are the correct Krotov locators. |
| 20, 22–23 → 20, 22–23 | **CORRECT — source check** | The contextual qualification for [1] is appropriate. The key `CFV2019` in [6] is correct. The reductions in [1] and [6] concern additive and binary coordinate permutations, respectively. |
| 24 → 24 | **CORRECT — source check and PROVED** | The convention of [7], its later extension to every subgroup image, and the parallel passages of [11] are accurately distinguished. See §4 below. |
| 25–26 → 25–26 | **CORRECT — source check** | The construction direction in [8], the count and linearity assertion, Example 5.5, and the accepted/submitted versions of [9] and [10] are correctly identified. |
| 36 → 36 | **CORRECT — PROVED** | [8, Theorem 3.1] and [9, Theorem 2.1] give the needed construction. The two distances of a symbol pair depend only on whether the distinct symbols differ by 4 or by another nonzero residue. |
| 46 → 46 | **CORRECT — COMPUTED** | All 256 choices, 16 distinct images, rank/kernel counts and constant-word counts reproduced. |
| 48 → 48–50 | **CORRECT — PROVED and COMPUTED** | Theorem 4 exhausts the pure octary case. The computer proof works. An independent proof appears below. |
| New 52 | **CORRECT — PROVED and COMPUTED** | Proposition 5 gives the correct type, Gray ordering, permutation direction and zero translation. Both negative controls fail equality as claimed. |
| Old 48, 50 → 54, 56 | **CORRECT — PROVED for the unit reduction, COMPUTED for the reported runs** | “Presentations” accurately describes the 40 and 1,280 inputs. The two length-16 mixed rows use the same abstract group with different distinguished involutions. The length-32 lower bound is appropriately qualified. |
| 56–66 → 62–72 | **CORRECT — PROVED and source-checked** | The revised text separates canonical-family conclusions from unrestricted reductions. The new explanation of what unit multiplication restores resolves the previous objection. |
| 70 → 76 | **CORRECT — PROVED** | The fixed-map qualification and block-permutation statement are accurate. |
| 75 → 81 | **CORRECT** for the added source comparison and alternative upper-bound argument | The earlier review did point out this route. The independent proof below avoids reliance on the order-16 tables. I have not audited the authors’ search history. |
| Old 85, 87, 91, 93, 95 → 91, 93, 97, 99, 101, 103, also 95 | **CORRECT — source check** | The revised author names, versions, manuscript descriptions and Krotov locator agree with the available copies. The new [11] identifies the correct paper. |

For line 5, a precise replacement is “ANS-921 had already reproduced the permutation in Remark 3 of AMR-2026-135, recalled here in Remark 2.” The bundled ANS-966 link works. For ANS-921, use the path in the intended distribution or give the report identifier as plain text. The review-status sentence describes the frozen copy and should be dated or updated when this confirmation is incorporated.

## 2. Theorem 4, lines 48–50

### PROVED — Exhaustion and equivalence

Carlet’s four evaluations of an octary symbol give distance \(0,4,2\) according as the difference is \(0,4\), or any other residue. Thus an additive subgroup with the required image has Krotov parameters \((4,32,8)^*\). The two solutions of \(i_1+2i_2+3i_3=2\) are \((0,1,0)\) and \((2,0,0)\). The corresponding extra generator rows are \((0,2,4,6)\) or the two rows \((0,4,0,4),(0,0,4,4)\), up to column ordering. A permutation of octary coordinates permutes binary blocks. Independent odd multipliers must still be retained. This gives precisely the two families in line 50. [Krotov, Sections V–VI](https://arxiv.org/pdf/math/0509325#page=8)

Here is a direct proof of the binary upper bound that also explains the correction to ANS-966. All bit calculations are over \(\mathbb F_2\). Write \(u_j=1+2t_j+4v_j\). Multiplication takes digits \((A,L,N)\) to

\[
(A,\ L+t_jA,\ N+t_jL+v_jA+t_jAL).
\]

Consequently, after permuting the four evaluations within a block, its coordinates are \(N+t_jAL+pA+qL\) for all \(p,q\in\mathbb F_2\).

For \(C_U\), put \(j=e+2h\) and use the independent message bits \(A,B,C,D,F\) of Theorem 3. Set \(L=B,\ M=B+D,\ P=C+t_0AL,\ Q=F+t_1AM\), and let \(\epsilon=t_0+t_2,\ \eta=t_1+t_3\). This is a bijective reparametrization. Replacing \(q\) by \(q+h\) within each block gives

\[
\begin{array}{ll}
e=0:&P+hM+h\epsilon AL+pA+qL,\\
e=1:&Q+hL+h\eta AM+pA+qM .
\end{array}
\]

Exchanging the two rows of this display and simultaneously exchanging \(P,Q\) and \(L,M\) interchanges the twists. Hence there are at most three permutation classes. With both twists zero, the columns give all affine evaluations in four variables, after taking \(P\) as the constant coefficient and \(P+Q\) as the coefficient of \(e\). The other coefficients are \(A,L,M\), with the last two coordinate indices interchanged on one parity. This gives \(\mathrm{RM}(1,4)\).

For \(C'_U\), the four blocks indexed by \(i,j\in\mathbb F_2\) give

\[
C+iy+jz+pA+qB+t(i,j)AB .
\]

Adding an affine function to \(t\) can be absorbed into \(C,y,z\) by a bijective message change. Thus \(t\) reduces to \(0\) or \(ij\). The first yields \(\mathrm{RM}(1,4)\). For example \(t(i,j)=i\) is nonconstant and gives the linear case, directly disproving the withdrawn sentence.

For \(t=ij\), put \(P=C,\ Q=C+y,\ L=z,\ M=B\). At \(i=0\) and \(i=1\) the coordinates become

\[
P+jL+pA+qM,\qquad Q+jL+pA+qM+jAM .
\]

These are exactly the preceding \(C_U\) formulas for \((\epsilon,\eta)=(0,1)\), exchanging \(j,q\) on the first half and taking \(h=j\) on the second. This proves the identification by coordinate permutations alone.

The three ranks \(5,6,7\) separate the classes. For zero-containing codes an equivalence \(D=a+\pi C\) gives \(a\in\pi C\) and \(a\in D\), hence equal spans for \(D\) and \(\pi C\). The kernel dimensions are \(5,3,2\) by Theorem 3. In the displayed forms the nonlinear terms are drawn from \(AL,AM\). Each active product requires the increments of its two factors to vanish for a kernel translation, giving the same dimensions directly.

### COMPUTED — Independent exhaustive check

I enumerated subgroups in the full labelled ambient space \(\mathbb Z_8^4\), independently of the two normal forms and the supplied graph program. Every target contains \(h=(4,4,4,4)\), since its binary image contains the complement of zero. Starting from \(\{0,h\}\), I extended each subgroup \(H\) by every coset \(a+H\) with \(a\notin H,\ 2a\in H\) and all coset weights in \(\{8,16\}\). I deduplicated subgroups at each order. Every target occurs because its quotient by \(\langle h\rangle\) has a chain of subgroups with successive index two.

| Subgroup order | Labelled subgroups retained |
|---:|---:|
| 4 | 11 |
| 8 | 89 |
| 16 | 110 |
| 32 | 64 |

The 64 final subgroups split into **20, 32, 12** at \((5,5),(6,3),(7,2)\), respectively. Their set was exactly the union of all coordinate permutations of the two families in line 50. The distinction between 64 and the paper’s 32 is the inclusion of arbitrary block orders in this independent enumeration.

| Family before block permutations | \((5,5)\) | \((6,3)\) | \((7,2)\) | Distinct labelled images |
|---|---:|---:|---:|---:|
| \(C_U\), 256 choices | 64 | 128 | 64 | 16 |
| \(C'_U\), 256 choices | 128 | 128 | 0 | 16 |

The two lists of labelled images are disjoint. For \(C_U\), exactly 16 choices contain the additive constant word \(\mathbf1\), all of rank 5.

## 3. Proposition 5 and the program

### CORRECT — PROVED, line 52

The displayed mixed map is additive before taking the Gray image. The symbols \(x+2z\) and \(y+2z\), together with the first binary coordinate \(z\), recover all three messages. The type is therefore \((4,6;2,1)\). Its four binary columns run through the two-bit vectors, and the six quaternary columns have primitive parts \((1,b)\) and \((2a,1)\). These are the standard \(H^{2,1}\) columns in [1], TeX lines 681–716, also obtained from [11], lines 505–541 for \(p=2\). At \(t=4\) the length equation \(2U+V=5\), \(U,V\ge1\), gives \((1,3)\) and \((2,1)\). The first is linear, so the nonlinear example of [8, Example 5.5] is the second by the mixed classification recalled in [1], lines 698–726, and [8], lines 1054–1068. The rank and kernel alone would require this classification or another uniqueness argument. [Example 5.5](https://arxiv.org/pdf/1801.05189#page=16)

An explicit message correspondence proves the permutation. For the pure code take \(x_{\rm oct}=A+2B+4C,\ y_{\rm oct}=D+2E\), put \(M=B+D,\ F=C+E+BD\), and use the following mixed messages, with each parenthesis evaluated in bits:

\[
x=(A+M)+2B,\qquad
y=A+2(F+C+B+A+AM),\qquad z=C .
\]

This is bijective. From the low and high bits of \(x,y\) and \(z\) one recovers successively \(A,B,C,M,F\), then \(D,E\). The four pure blocks in order are the evaluations of

\[
C+pA+qB,\quad F+pA+qM,\quad
C+D+pA+qB,\quad F+D+M+AM+pA+q(A+M).
\]

Substituting the mixed messages and using the quaternary Gray pair \((w_1,w_1+w_0)\) gives the following source indices in the order of the mixed coordinates:

| Mixed coordinates | Pure coordinates, zero-based |
|---|---|
| Four binary positions | \(0,1,11,10\) |
| Gray pairs for \(x+by+2z\) | \(2,9,\ 4,6,\ 3,8,\ 5,7\) |
| Gray pairs for \(2ax+y+2z\) | \(13,12,\ 15,14\) |

This is exactly the printed \(\pi\) in the **new-coordinate-reads-old-coordinate** direction.

### CORRECT — COMPUTED, line 52 and `programs/classes16.py:51–72`

I checked both the message correspondence above for all 32 messages and the equality of the independently constructed word sets. The intersection sizes with the target were **32** for the stated permutation and **16, 16** for the two altered permutations. The mixed image has \((r,k)=(6,3)\). The separate test with \(U=(1,3,1,1)\) and the explicit witness with \(U=(1,1,1,3)\) use two representatives of the same class.

### CORRECT — Program audit, `programs/classes16.py:8–49` and `programs/iso.py:7–68`

- **Lines 8–21.** The bit order implements \(4j+p+2q\). The message ranges are \(8,4\) and \(8,2,2\). The size, zero and pairwise-distance checks suffice here.
- **Lines 23–29.** Adjoining each independent word doubles the span. Every stabilizing translation belongs to the code because it contains zero. The two powers of two therefore give the claimed dimensions.
- **Lines 31–49.** The search retains all 512 presentations before deduplicating by binary word set. It compares each subsequent set with a representative of its invariant pair. The invariants separate different pairs, and the positive isomorphism tests establish the within-pair equivalences.
- **`iso.py:7–17,29–68`.** The initial colors separate words from coordinate endpoints. Edges between endpoints identify the coordinate pairs. An isomorphism permutes those pairs and can swap their ends independently, exactly encoding a permutation and translation. Joint refinement preserves possible matches, branching tries every mate in the selected cell, and the discrete case checks adjacency. The opposite bit-reading order in the graph routine amounts to the same fixed reversal on both inputs.

I ran `classes16.py` and `rank_formula.py` with assertions enabled and bytecode writes disabled. Both exited successfully and reproduced the stored output byte for byte. I also reran `permcheck.py` for the line 5 attribution. Its equality test passed and its altered order failed.

## 4. Scope and source checks

**CORRECT — lines 15, 24, 66, 69, 72, [7].** The broad definition occurs in the abstract and TeX lines 190–194. Lines 119–126 allow translation and a monomial map, which over \(\mathbb F_2\) reduces to a permutation. Lines 206–212 give the binary reduction and immediately fix the family convention for the counts. Lines 2073–2077 explicitly extend the count to every binary subgroup Gray image. Lines 2335–2338 repeat the broad reduction. The revision supplies the context missing in the old line 24 and correctly limits the objection to the unrestricted extension. The examples meet the GH-matrix definition too. They contain the complement of each word, and selecting the words with first bit zero gives 16 rows, including zero, with pairwise distance 8.

**CORRECT — lines 24, 69, 81, 103, [11].** The supplied arXiv:2610.28306v1 source has the introduction and convention at lines 210–215 and the explicit binary Gray-image assertion at 2176–2179. Its equivalence definition at 142–149 specializes to translation and permutation. The title, author and identifier agree. “Repeats” on line 81 is accurate in substance. The canonical symbol in [11] carries a bar. The binary observation has no bearing on the odd-prime result. If a direct cross-reference is wanted, [11], lines 1984–1988, gives the comparison involving \(H_2^{t/2,1}\), whose \(t=4\) instance is precisely Proposition 5 under the arbitrary-image reading.

**CORRECT — lines 17, 22–23, 66, 68–69, [1] and [6].** The product of ideals generates the additive code, and its Gray image is the binary code. The qualification in [1], lines 2677–2684, discusses the mixed triple and includes constructions already proved permutation equivalent. The revised passage reports the family restriction adequately. In [6], the citation key is `CFV2019`, and lines 80–81 and 179 concern binary permutations. For \(s=3,t=4\), the two canonical types solve \(3a_1+2a_2+a_3=5\) with \(a_1\ge1\). Both have rank 5. The all-one ring word gives the separate obstruction to an additive coordinate permutation in [1].

**CORRECT — lines 18, 25–26, 36, 62, 69–72, [Krotov] and [8]–[10].** Krotov’s definition is in Section VI, TeX lines 890–895, the classification at 938–942, and unit normalization at 1023–1027. In [8], lines 435–437 describe the generalized-map attribution, lines 448–451 state the construction, lines 902–911 give the count and linearity conclusion, and line 1068 supplies the mixed comparison. Proposition 5 settles the octary comparison at length 16 while preserving the example’s quaternary comparison. The excerpts in [9], accepted manuscript §V, and [10], submitted manuscript proof of Theorem 5.1, lines 375–377, state the indicated cutoffs. The counterexamples address those linearity assertions. Their effect on a comparison theorem depends on its direction. [Krotov](https://arxiv.org/pdf/math/0509325#page=8) · [Kernel paper](https://arxiv.org/abs/1801.05189) · [Accepted manuscript](https://ddd.uab.cat/record/239908) · [Submitted manuscript](https://ddd.uab.cat/record/239897)

**CORRECT — lines 76, 81 and references 91–103.** Multiplication by \(5\) shifts \(p\) by one. Multiplication by \(3\) introduces the quadratic top-bit term, and \(7=3\cdot5\bmod8\). The revised fixed-map wording is justified. The alternative route mentioned on line 81 uses the five order-16 matrix classes and the five attainable rank–kernel pairs. Signed row operations preserve the complemented word set, and signed column operations give precisely the permitted binary transformations. The attribution to Phelps, Rifà and Villanueva is correct. The journal title and pagination of [8] and the manuscript descriptions of [9], [10] agree with the bibliographic records checked. [Order-16 matrices](https://neilsloane.com/hadamard/) · [Phelps, Rifà and Villanueva, Table II](https://www.researchgate.net/publication/3085615_Rank_and_Kernel_of_Binary_Hadamard_Codes) · [Journal record for [8]](https://doi.org/10.1007/s10623-018-0546-6)

The live arXiv reader could not retrieve [6], [7] or [11]. I checked the supplied TeX and PDF copies, whose title pages identify them as `2610.34730v2`, `2610.18409v1` and `2610.28306v1`. The source comparisons above concern those versions and the specified manuscripts. I made no changes to either report folder.
