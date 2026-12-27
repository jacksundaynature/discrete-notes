# Independent referee report — Self-orthogonal Pauli labels for additive near-MDS codes, earlier draft

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-249](../papers/pauli-labels-near-mds/paper.md) in a separate session of the same kind of system as the author. The reviewer corrected the rank of the first three blocks from five to four. A further separate OpenAI Codex session checked the corrected rank argument, the dual witness and the uniform-map certificate. The full revision was not reviewed again. The reviewer’s own verification programs are not included. The original heading is placed above the verdict and the version reviewed is identified. Operator names use mathop with roman letters where present. This editorial note and a final newline are added. Progress lines are dropped and local paths and request numbers are neutralized where present. Line references and verdicts refer to the text reviewed. SHA-256 of the original report: `c29ee7b03e603e7733f5b3262edff6421fdac3bf3e2c857e444d0d47c96f6055`.

CORRECT

**PROVED.** The three decisions in `paper.md`, lines 13 and 50–109, are correct. With independent coordinate bijections, only the length-24 example admits self-orthogonal Pauli labels. The two quaternary examples fail even if the image need only commute pairwise. The length-five equivalence, its square-field classification, and both general decision tests are correct.

**COMPUTED.** I reproduced the obstruction to a common bijection at length 24, the 288 determinant vectors, the minimum of seven exchanges and its seven witnesses, and all the small-space counts in §5. I also found a certificate for the common-bijection obstruction using only 28 word pairs. All four supplied programs reproduced their saved outputs byte for byte.

**OPEN.** The source leaves the allowed symbol changes unspecified. The paper states its conventions and gives separate answers under them. Its claims concern the three printed codes, the stated length-five family, and finite tests for individual inputs. The broader classification by parameters and the subsystem entropy question remain open in this report.

## 1. Source, definitions and scope

**CORRECT — PROVED.** `paper.md`, lines 7–30, 52–63, 69–78, 215 and 219. I read the relevant sections of the version 1 source PDF, including Definitions 2.1, 2.2, 2.11, 2.13, 2.14 and 4.1, Proposition 2.3, Remark 2.6, Example 5.13 and §6. The quotation on line 11 agrees with the final question on p. 23, including both citation numbers, after normalizing whitespace. I extracted the two matrices and all 24 ordered column pairs from p. 20 and compared them with both the paper and the three program inputs. All entries agree. [Source, Example 5.13 and §6](https://arxiv.org/pdf/2612.27234v1#page=20)

The source defines \(\Delta_r=n-\lfloor(k-r)/m\rfloor-d_r\). Thus \(\Delta_1=1\) and \(\Delta_{m+1}=0\) give exactly lines 20–21. The source uses the prime-field trace of the symplectic pairing for Pauli commutation. Its trace-Hermitian duality in §2 does not supply the odd-characteristic commutation form. The paper makes this distinction correctly.

For a commuting set \(Y\) and \(c\in Y\), bilinearity gives
\[
J_{\rm tot}(u-c,v-c)=0 \qquad(u,v\in Y).
\]
If \(Y\) is additive, then \(Y-c=Y\). Taking \(c\) to be the image of the zero word normalizes all coordinate maps simultaneously. For a common map, the same translation occurs at every coordinate. This proves that the normalization preserves each convention under review.

The source supplies planes at length 24. Choosing their ordered bases independently and applying a common map to the particular printed pairs are different requirements. Lines 13, 30, 92 and 231 correctly qualify the common-map result. The opening and closing decisions agree.

## 2. The three examples

### Determinants and the two binary obstructions

**CORRECT — PROVED.** Lines 34–48. For messages \(x,y\), coordinate \(i\) contributes
\[
x^t(u_iv_i^t-v_iu_i^t)y.
\]
An invertible local two-by-two matrix multiplies this by its determinant, and \(\mathop{\mathrm{diag}}\nolimits(a_i,1)\) realizes every nonzero \(a_i\). If the trace vanishes for all pairs, replacing \(x\) by \(\lambda x\) for every \(\lambda\in\mathbb F_q\) and applying trace duality forces the untraced sum to vanish. The resulting alternating matrix is zero exactly when its strict upper triangle is zero, including in characteristic two. This proves the determinant criterion under the stated \(\mathbb F_q\)-linearity hypothesis. For a fixed allowed support \(S\), rank-nullity gives \(q^{|S|-\mathop{\mathrm{rank}}\nolimitsD_S}\) solutions supported inside \(S\). Inclusion-exclusion gives line 45. The full-support interpretation agrees with the definition and determinant argument on pp. 4–5 of [Rains, Theorem 3](https://arxiv.org/pdf/quant-ph/9703048v1#page=4).

**CORRECT — PROVED and COMPUTED.** Lines 50–65. After normalization, a permutation of \(\mathbb F_2^2\) permutes its three nonzero vectors. Any two of them form a basis, and the third is their sum. Every such permutation is linear and preserves the determinant. With the source rows numbered from one, the complete lists of positions at which rows 1 and 3 have distinct nonzero entries are

- \(G_{11}\): \(2,7,8,9,10\).
- \(G_{12}\): \(1,2,3,8,12\).

Both pairings equal \(5\bmod 2=1\). These two word pairs rule out every independent bijection, even without an additive-image requirement.

### Length 24 and the quantum parameters

**CORRECT — PROVED and COMPUTED.** Lines 67–88. Let \(S=\{2,4,5,6,7,12,13\}\) with positions numbered from one. From the source pairs, my integer upper triangles after exchanging the two entries at each position in \(S\), in row-pair order \(12,13,14,15,23,24,25,34,35,45\), were
\[
(-12,-15,-12,-9,18,21,21,0,6,-3).
\]
Before exchange the residues were
\[
(0,0,2,2,2,2,0,2,1,0).
\]
The first list vanishes modulo three. Linearity proves self-orthogonality for the full image. Multiplication by \(1+\iota\) in the stated basis sends \((a,b)\) to \((a-b,a+b)\), of determinant \(2=-1\) in \(\mathbb F_3\), so the alternate realization also works.

The first two blocks span \(e_3,e_4,e_5\). Block 3 adds \(e_1\), and a column with nonzero second component is needed for \(e_2\). **The sentence on line 88, “The first three blocks span dimension five,” is WRONG.** The first three blocks are
\[
(e_5,e_4),\qquad(e_5,e_3),\qquad(e_3+e_4,e_1).
\]
Their span is exactly \(\langle e_1,e_3,e_4,e_5\rangle\), of dimension **four**. My direct projection count gives 81 values on the first three coordinates. The first **four** blocks span dimension five because \(v_4=e_1+e_2+2e_5\). Replace “first three” by “first four.” This correction leaves the certificate and quantum parameters valid.

Every block has rank two, so a nonzero label supported on one site cannot annihilate the entire image. After exchange the first two symbols are \((x_5,x_4),(x_3,x_5)\). The label with \((0,1),(1,0)\) at these sites and zero elsewhere pairs with a codeword to \(x_5-x_5=0\). It has weight two and lies outside the image, whose minimum nonzero weight is 21. The corrected rank argument gives five independent commuting order-three Pauli generators. Their labels are independent, so only the identity in their group has zero label. Averaging over the group gives a projector of trace \(3^{24}/3^5=3^{19}\). The dual minimum and minimum outside the image are both two. This proves purity and \([[24,19,2]]_3\).

### Determinant counts and common bijections

**CORRECT — COMPUTED.** Line 90 and `programs/count.py`, lines 12–65. I formed the ten constraints directly from source generator pairs. The matrix has rank ten over \(\mathbb F_3\). Independently of the pivot search, I divided the positions into two consecutive halves of twelve. For each half I tabulated all \(2^{12}\) signs by the ten-component sum modulo three and the number of negative signs. Matching opposite sums counts every full solution once. The complete nonzero histogram is

| Minus signs | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 | 16 | 17 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Vectors | 7 | 16 | 25 | 31 | 49 | 32 | 49 | 31 | 25 | 16 | 7 |

The total is 288. The seven minimum sets are

```text
2 4 5 6 7 12 13
2 7 8 9 12 13 23
4 8 10 12 14 23 24
5 7 9 10 16 20 23
5 8 12 13 15 17 19
5 9 17 18 20 23 24
5 11 13 15 19 22 23
```

**CORRECT — PROVED and COMPUTED.** Line 90. The character average follows from
\[
3^{-10}\sum_y \exp(2\pi i\,y^tDa/3)=\mathbf1_{Da=0}.
\]
Summing independently over the two signs at each coordinate gives \(2\) for a zero component of \(y^tD\) and \(-1\) otherwise. I also enumerated all \(3^{10}=59{,}049\) dual combinations by successive addition of rows and recovered the saved zero-count histogram.

**CORRECT — COMPUTED.** Line 92 and `programs/words.py`, lines 29–51 and 81–84. I obtained ranks 28 before exchange and 27 afterwards from all \(\binom{243}{2}=29{,}403\) unordered word pairs in each case.

A shorter full-rank certificate is available. Number messages by their five base-three digits, most significant first, and encode \((a,b)\) by \(a+3b\). Use the word of message 1 against the words of messages
\[
2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,18,19,20,21,22,24,27,28,29,30,31,33,36.
\]
Order columns by increasing \(v=2,\ldots,8\), then increasing \(u=1,\ldots,v-1\). In each row put the count of \((u,v)\) minus that of \((v,u)\). I obtained determinant \(1\bmod 3\) for this \(28\times28\) matrix. Thus all 28 pairings would have to vanish. The images of the eight nonzero symbols include a symplectic basis, a contradiction. Reordering the symbols only permutes or negates columns.

### Rigidity

**CORRECT — PROVED and COMPUTED.** Lines 94–109. The output scalar functions are pullbacks of linear coordinate functionals on the normalized additive image. The projected image therefore has size \(3^{\dim W_S}\), even though the original parametrization of that image might be nonlinear. The original size is \(3^{\dim U_S}\). Coordinate bijectivity equates these sizes, and the dimension formula for sums gives the intersection dimensions.

I enumerated the five intersections directly. They are precisely the lines generated by \(e_5,e_4,e_3,e_1,e_2\), in displayed order. The other-block spans have sizes \(9,81,81,81,81\). The five identities are
\[
u_2=e_5,\quad u_3+v_3-v_{10}=e_4,\quad v_{10}-v_3=e_3,\quad
v_{11}-u_1-v_1=e_1,\quad u_7-u_1=e_2.
\]
The four hyperplane equations on line 107 hold, and respectively \(u_1,u_2,u_3,u_6\) violate them.

A function common to the two output spans is constant on cosets of each original projection kernel, hence on cosets of their sum. This sum is the annihilator of the corresponding input line. The function therefore factors through its one scalar coordinate. A nonzero such function is surjective because it comes from a nonzero functional on the additive image. A permutation of \(\mathbb F_3\) fixing zero is multiplication by \(1\) or \(-1\). The five coordinate functions thus span the entire five-dimensional output function space. Each original symbol map is onto, so linearity of the composite implies linearity of the normalized alphabet map. Restoring the translations proves affinity.

## 3. Length-five classification

**CORRECT — PROVED.** Lines 113–130. Each of the four distinct kernels has size \(L=p^{2s}\). Their pairwise intersections are zero by the invertibility of \(T\) and \(T-I\). The repeated kernel supplies \(L-1\) words of weight three, the other three supply \(3(L-1)\) of weight four, and the remaining \(L^2-1-4(L-1)=(L-1)(L-3)\) have weight five. No subspace of dimension \(2s+1\) fits in a coordinate kernel. This gives the two asserted generalized weights and the enumerator.

**CORRECT — PROVED.** Lines 132–156. After normalization, pairing the two axes gives \(P_4(x,y)=-P_5(x,Ty)\). Subtracting the two equations with second message \((0,z)\) cancels coordinate three. Substitution and nondegeneracy against every \(f_5(Tz)\) give
\[
f_5(x+Ty)-f_5(Ty)=f_5(x+y)-f_5(y).
\]
Replace \(x\) by \(x-y\). The increment \((T-I)y\) then has a difference independent of the starting point \(x\). Every increment occurs, and evaluation at zero identifies the difference with \(f_5((T-I)y)\). Thus \(f_5\) is additive and prime-field linear. Its pullback \(B\) is nondegenerate alternating, and \(B(u,Tu)=-P_4(u,u)=0\). No additivity assumption on the image enters this implication.

**CORRECT — PROVED.** Lines 158–164. Polarizing \(B(u,Tu)=0\) gives \(B(Tu,v)=B(u,Tv)\), also in characteristic two. The proposed forms are nondegenerate because \(T,I-T\) are invertible. In particular \(B_{T(I-T)}=B_T-B_{T^2}\) is alternating since \(B_{T^2}(u,v)=B(Tu,Tv)\). On the first axis the sum is \(-B+B_T-B_T+B=0\), and on the second it is \(B_T-B_{T^2}-B_T+B_{T^2}=0\). The mixed terms are \(-B(x,Ty')+B(x,Ty')\) and \(-B(y,Tx')+B(Ty,x')\). Both vanish. Successively splitting off hyperbolic planes identifies every local form with the Pauli form, proving sufficiency.

**CORRECT — PROVED.** Lines 166–178. Moving polynomials in \(T\) between slots reduces cyclic pairings to \(B(u,T^j u)\). The even and odd cases vanish by alternation of \(B\) and \(B_T\), respectively. Coprime primary annihilators give orthogonality by Bézout. In a primary part of exponent \(a\), \(f(T)^a\) kills every vector, so both module maps from \(R=\mathbb F_p[X]/(f^a)\) in line 170 are well defined. For \(r\ne0\), the ideal \(rR\) contains \((f^{a-1})\), on which \(\ell\) is nonzero. Hence some \(s\) has \(\ell(rs)\ne0\). This proves perfect pairing, injectivity of both maps, and disjointness by cyclic isotropy. Their nondegenerate sum splits off with invariant orthogonal complement. Uniqueness of elementary divisors gives even multiplicity for each exact power. Conversely \(\ell(ad-bc)\) on two copies of \(R\) is nondegenerate and remains alternating with the extra factor \(X\). This argument covers characteristic two without dividing by two.

**CORRECT — PROVED.** Lines 180–182. Writing \(d=[\mathbb F_p[t]:\mathbb F_p]\), the multiplicity is \(2s/d\), even precisely when \(d\mid s\), equivalently \(t\in\mathbb F_Q\). For \(t\) in that subfield the five scalars are all nonzero and implement the displayed forms. For \(Q=3\), the two cases \(t=2\) and \(t^2=-1\) have enumerator \(1+8z^3+24z^4+48z^5\). For \(Q=2\) there is no eligible subfield scalar, consistent with the stated cutoff.

A zero column would give \(d_3\le4\). Every nonzero message kills exactly the columns in one projective direction, so the maximum multiplicity is two. Five nonzero columns therefore have multiplicities \(2,1,1,1\) or \(2,2,1\). In the first case, taking the repeated direction and another as axes and rescaling to normalize a third gives the scalar family. In the second, take the two doubled directions as axes. For \((x,x,y,y,x+y)\), the messages \((x,0),(0,y)\) contribute only at position five. Surjectivity and nondegeneracy contradict universal commutation. This exhausts the stated linear case for independent maps.

## 4. General tests

**CORRECT — PROVED.** Lines 186–200. For each tuple of subspaces \(D_i\) in the respective radicals, descent to \(E_i/D_i\) is unique. The number of compatible forms is
\[
p^{\sum_i\binom{h-d_i'}2-\mathop{\mathrm{rank}}\nolimits\Phi_D}.
\]
For an \(r\)-dimensional radical the weighted sum over its subspaces is \(\prod_{j=0}^{r-1}(1-p^j)\). Indeed a \(d\)-space either lies in a fixed hyperplane or extends its \((d-1)\)-dimensional intersection in \(p^{r-d}\) ways. Multiplying the recurrence by \(p^{\binom d2}\) yields the coefficient recurrence for \(\prod_{j=0}^{r-1}(1+p^jz)\). At \(z=-1\) only \(r=0\) survives, including the empty product. Applying this independently gives exactly line 197. Deficient projections and zero maps require no change because the count is of ambient local forms.

**CORRECT — PROVED.** Lines 202–204. Evaluation separates words because some symbol differs and its local functions distinguish the classes. It is onto \(W^*\) by cardinality under the dimension condition. Locally the same reasoning identifies the \(p^{r_i}\) classes with \(W_i^*\). An embedding into the alphabet followed by a symplectic identification extends to a bijection on unused symbols. Conversely, in a normalized additive realization the coordinate scalar functions span spaces of the required dimensions. The identification of each projected space with the dual of its scalar function space is linear, and changing the embedding extends to an ambient linear automorphism.

For commutation alone, the evaluation vectors span \(W^*\) because their annihilator consists of the zero function. Bilinearity extends vanishing from evaluation pairs to the full span. Thus dropping just the global dimension condition is valid. A single Pauli pair has cardinality \(p^{2s}\), explaining the odd-dimension exclusion.

## 5. Finite checks and reproduction

**CORRECT — COMPUTED.** Lines 208–217 and `programs/words.py`, lines 53–106. I generated all messages from the PDF data and obtained the following nonzero weight distributions.

| Length | Words including zero | Nonzero weights and multiplicities | \(d_3\) |
|---:|---:|---|---:|
| 11 | 32 | \(8:15,\ 9:16\) | 10 |
| 12 | 128 | \(8:45,\ 9:64,\ 12:18\) | 10 |
| 24 | 243 | \(21:166,\ 22:60,\ 23:6,\ 24:10\) | 23 |

At length 11 the 11 single projections have size four and the first pair has size eight. At length 12 all 66 pairs have size 16, with 12 triples of size 32 and 208 of size 64. At length 24 the first pair alone has size 27 and the other 275 have size 81. The first triple has size 81. Taking the maximum number of coordinates whose joint projection has kernel dimension at least three gives the displayed \(d_3\)'s. I checked all \(243^2\) ordered pairings after exchange and all 24 single reversals on generator pairs.

**CORRECT — COMPUTED.** Line 217 and `programs/family.py`, lines 6–80. I independently enumerated all \(p^{d^2}\) matrices in each listed dimension, retained full-rank \(T,T-I\), and tested nondegenerate alternating matrices \(B\) by alternation of \(BT\). I checked the full pulled-back matrix on the two message axes for every passing pair and removed coordinate five as a control.

| \((p,d)\) | Allowed \(T\) | Nondegenerate forms | Operators by number of compatible forms |
|---|---:|---:|---|
| \((2,2)\) | 2 | 1 | 2 with zero |
| \((3,2)\) | 27 | 2 | 26 with zero, 1 with two |
| \((2,4)\) | 5,824 | 28 | 5,712 with zero, 112 with three |

For each of the two \(\mathbb F_9\) examples I checked all 32 sign choices. The successful vectors for \(t=2\) are \(\pm(1,1,-1,-1,-1)\). There are none for \(t^2=-1\).

**CORRECT — COMPUTED.** Line 217 and `programs/radicals.py`, lines 9–58. I generated all 67 subspaces in binary dimension four, formed the exterior squares of the quotient duals, and combined their images using the dimension of the sum to evaluate the rank term. Independently I selected the 28 nonsingular forms among 64 by the four-dimensional Pfaffian and enumerated all tuples of one, two and three such forms. Both methods gave

| Projection rank | One copy | Two copies | Three copies |
|---:|---:|---:|---:|
| 4 | 0 | 28 | 336 |
| 2 | 12 | 400 | 10,944 |
| 0 | 28 | 784 | 21,952 |

**CORRECT — COMPUTED.** `README.md`, reproduction and controls, and `run_checks.sh`, lines 1–13. I verified all 14 manifest hashes and ran the four supplied programs sequentially with assertions enabled, comparing captured output byte for byte with every saved text file. All matched. I used an in-memory comparison to keep writes inside the referee folder. The independent calculations used direct word generation, a two-half sign count, matrix enumeration and quotient-dual enumeration.

## What failed

**WRONG — PROVED and COMPUTED.** `paper.md`, line 88, “The first three blocks span dimension five.” The first three blocks have identically zero second row in their expanded generator, and their span is exactly four-dimensional. The message \(e_2\) vanishes on all three. The fourth block contributes \(11002\), supplying the missing direction. Replace **“first three blocks”** with **“first four blocks.”** The reported dimension of the whole code and all three realization decisions survive this correction.

**CORRECT — PROVED.** Lines 13–15, 219 and 231. I found no stronger claim in the summary or closing statement than the proofs support. The incorrect intermediate span assertion is the sole mathematical error I found.

## What I did not check

**OPEN.** I did not reproduce the historical searches described on line 221, audit the entire bibliography, or check the earlier development history described in the README. I checked the puncture-code argument of [2] and the bibliographic record and abstract of [3]. The elementary-divisor proof above is self-contained. [Goldstein and Guralnick, *Alternating forms and self-adjoint operators*](https://www.sciencedirect.com/science/article/pii/S0021869306004091)

I used PDF text extraction for the source comparison. `pdftotext` was unavailable, and I did not independently inspect a raster rendering. I did not execute the shell wrapper in the read-only release directory, enumerate all nonlinear symbol permutations or automorphism orbits, test other extremal codes, build a quantum circuit, or formalize the proofs.
