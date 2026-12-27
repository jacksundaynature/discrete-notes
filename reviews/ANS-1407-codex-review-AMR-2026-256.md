# Independent referee report — A triangular-number test for binary LCP and LCD distance gaps, version 1

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on version 1 of [AMR-2026-256](../papers/binary-distance-gaps/paper.md) in a separate session of the same kind of system as the author. The reviewer found the proof correct and independently checked the endpoint counts and examples. No repair was needed. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. A title is added above the original verdict. Operator names use mathop with roman letters where present. This editorial note and a final newline are added. Progress lines are dropped and local paths and request numbers are neutralized where present. Line references and verdicts refer to the text reviewed. SHA-256 of the original report: `8cefb6a72172737d9721abd5318eab073aaa3ff8af08e2036dfaea59ce33c525`.

CORRECT

**PROVED — Abstract and main theorem, `paper.md` lines 9 and 25–47.** The triangular-number criterion is necessary and sufficient throughout the stated range. It decides every case left undecided by Zheng’s Theorem 4. In particular, the gaps at \((496,9)\) and \((480,9)\) are **2 and 3**, respectively. I found no missing case or mathematical gap.

**COMPUTED — Finite checks, lines 194–202.** My independent programs found 332 undecided pairs through dimension 42, of which 43 attain the lower endpoint. All 21 selected LCD generators through dimension 13 had full Gram rank and the claimed minimum distance. Both negative controls and all bounded character-search counts agreed with the saved outputs.

**OPEN — Scope, lines 9, 192, 202 and 210.** The theorem leaves the question about unbounded gaps at rates bounded away from zero unresolved. Every family in its parameter range has rate tending to zero as \(k\) grows.

## 1. CORRECT — Source, definitions and parameter range

**PROVED — `paper.md` lines 13–47, 206 and `README.md` lines 28–32.** I read Zheng’s v1 text and checked the definitions, rank lemma, endpoint theorems and concluding question. The quoted sentence agrees with the conclusion on page 17. The security parameter uses \(D^\perp\), the first code has dimension \(k\), and the two optima in the comparison are unrestricted by shift conditions. Theorem 3 supplies the optimal pair, while Theorem 4 compares its value with the unrestricted LCD optimum. The lower endpoint is guaranteed under the disjunction printed at line 25. The source gives alternation at equality in Lemma 1. [Zheng, §§I–II](https://arxiv.org/html/2612.40561v1#S1) · [Theorems 3–4, pp. 12–14](https://arxiv.org/pdf/2612.40561#page=12) · [Conclusion, p. 17](https://arxiv.org/pdf/2612.40561#page=17)

For \(r=2,3\), the smallest allowed dimensions are 4 and 5, respectively, giving deficits \(3\le6\) and \(7\le7\). Thus the strict inequality forces \(r\ge4\), hence \(k\ge6\). The first allowed residue thereafter occurs at \(k=9\). Substitution of residues \(1,2,4,5\bmod8\) into \(\rho\) gives \((\rho(k-2),\rho(k))=(g,g+1)\) in each case. The other four residues give equal endpoints. This covers the possible discrepancy between the wording of the concluding question and the cases where distinct endpoints already have a known answer.

The recurrence at line 45 follows by removing any one part of a minimum-cost representation and, in reverse, appending that part to an optimal remainder. The part 1 guarantees feasibility for every nonnegative target. Combining parts increases the score by their product, proving the rejection bound \(t>T_p\).

## 2. CORRECT — Equality in the character-sum inequality

**PROVED — Lines 51–77, rank, alternation and restriction.** On an affine hyperplane with direction \(H\), coefficients restricting to the same frequency add with signs. Modulo two the signs disappear, and terms restricting to constants contribute zero to the restricted matrix. Consequently its form is exactly \(M|_{H\times H}\), whose rank can drop by at most two.

For active \(v\), choosing \(\chi_v=-\mathop{\mathrm{sgn}}\nolimits{}c_v\) reduces the mean by \(|c_v|\). Induction from the constant case gives
\[
\mathop{\mathrm{rank}}\nolimits{}M\le 2+2(\mu-|c_v|)\le2\mu.
\]
Equality forces \(|c_v|=1\), rank loss two and equality on each chosen hyperplane. With nonempty support the rank is then at least two, so at least two distinct frequencies are active. The diagonal of a symmetric binary form is linear and vanishes by induction on their two distinct kernels, which span the whole space. Thus the form is alternating.

Write \(R=\ker M\). Symmetry and dimension give \(W=\mathop{\mathrm{im}}\nolimits{}M=R^\circ\). An active \(v\) outside \(R^\circ\) would have \(\ker v\) surjecting onto \(V/R\), preserving the rank, a contradiction. The formula for \(M\) now shows that the active set \(S\) spans \(W\). The pairing \(B(Mx,My)=(My)(x)\) is well-defined and nondegenerate there. Expanding \(Mx\) gives
\[
v=\sum_{\substack{z\in S\\B(v,z)=1}}z .
\]
For \(H=\ker v\), the image \(M(H)\) is \(v^\perp\), and the kernel of restriction of these functionals to \(H\) is precisely \(\langle v\rangle\). The induced pairing on \(v^\perp/\langle v\rangle\) follows by evaluating on preimages in \(H\). These arguments include singular \(M\).

**PROVED — Lines 79–81, active triples.** If \(B(v,w)=1\), both representatives \(w,w+v\) lie outside \(v^\perp\). Their common restricted frequency therefore lies outside the restricted image. Its coefficient must vanish, giving \(c_w-c_vc_{v+w}=0\) up to overall sign. Thus \(v+w\) is active with the claimed sign.

Suppose instead that \(v,w,v+w\) are active and \(B(v,w)=0\). Every neighbor \(z\) of \(v\) can be translated by \(v\). It can also be translated by \(w\), directly when \(B(z,w)=1\), and otherwise by adding \(v\) and then \(v+w\). Both translations preserve the neighbor set. Each coset of \(\langle v,w\rangle\) has sum zero, contradicting the displayed neighbor identity for \(v\ne0\). This argument applies again in the restricted equality case. In particular, two active vectors orthogonal to \(v\) other than \(v\) cannot merge on restriction, since their difference would be \(v\). This justifies the use of surviving frequencies in the next step.

**PROVED — Lines 83–101, component classification and value at zero.** Pair the neighbors of \(v\) as \(\{z_i,z_i+v\}\), choosing representatives with \(B(z_1,z_i)=1\) for \(i>1\). For distinct \(i,j>1\), the restricted classes of \(z_1+z_i,z_1+z_j\) are active, nonzero and distinct by the pair selection. Their sum is active because one of \(z_i,z_i+v\) pairs to one with \(z_j\), and their resulting sum is orthogonal to \(v\). The restricted triple exclusion gives \(B(z_i,z_j)=1\). With one or two neighbor pairs there are no further comparisons to make.

The list \(v,z_1,\ldots,z_{d-1}\) and its pair sums is closed under adjacency to any active vector. Indeed, a vector orthogonal to \(v\) but adjacent to \(z_i\) must be \(z_i\) plus a neighbor of \(v\). This gives \(v\), a listed pair sum, or \(z_i+z_j+v\) with \(i\ne j\). The last would complete an orthogonal triple with \(v,z_i+z_j\). Adjacency to a pair sum implies adjacency to one summand. All listed vectors belong to the component since each pair sum is adjacent to its summands.

The neighbor sum is \((d-1)v=v\), forcing even \(d=2a\). The pairing matrix \(I_d+J_d\) squares to \(I_d\), proving independence. Distinct components are orthogonal, each span is nondegenerate, and together they span \(W\). Thus \(\sum a=\mathop{\mathrm{rank}}\nolimits{}M/2=\mu\). Independence ensures that the edge frequencies on \(0,u_1,\ldots,u_{2a}\) are distinct. Their signs are the products of the vertex signs by the triple rule. An absolute sign sum \(2b+1\) contributes
\[
a+\frac{(2b+1)^2-(2a+1)}2=4T_b,\qquad 0\le b\le a.
\]
The empty equality case has mean zero and gives the empty sum. This proves the entire lemma, including its budget.

## 3. CORRECT — Necessity for arbitrary LCD generators

**PROVED — Lines 105–134.** The row test identifies the hull messages with \(\ker GG^T\). Summing \(2w(x)=\sum_v m_v(1-\chi_v(x))\) and using character orthogonality gives the stated \(h\), with mean \(2g+1-z\) and \(h(0)=2^r+2g\). The full-space sum of outer products vanishes by the even diagonal and off-diagonal counts, so the associated matrix is \(M=GG^T\). Distance at least \(D_0+1\) would give \(h-2\ge0\) even at zero, whence \(k\le4g-2-2z\), impossible.

Since \(n/2\) is even, the parity bit of \(w-D_0\) is \(a^Tx+g\) modulo two. Removing twice that bit yields \(f=h-1+(-1)^g\chi_a\ge0\), including at zero. Its matrix has zero diagonal because \(a=\mathop{\mathrm{diag}}\nolimits{}M\). A rank change of at most one from rank \(k\), together with even alternating rank, forces rank \(2p\).

- For \(k=4g+2\), the original bound forces \(z=0\) and equality for \(h\). Alternation gives \(a=0\), and \(g\) is even, so \(f=h\).
- For \(k=4g+1\), invertibility in odd dimension forces \(a\ne0\).
- For \(k=4g\), the allowed residue makes \(g\) odd. If \(a=0\), then \(f=h-2\), already ruled out.

In the last two cases \(4g\le2(2g-z)\), forcing \(z=0\) and equality. In every case the mean is \(p\), and
\[
f(0)=2^r+2g-1+(-1)^g=4\left(2^{r-2}+\lfloor k/8\rfloor\right).
\]
Removing zero indices in the lemma gives the required positive-index representation. This covers repeated columns and zero columns.

## 4. CORRECT — Both LCD constructions and the LCP optimum

**PROVED — Lines 138–153.** The positive blocks and padding use exactly \(2p\) coordinates. Each signed character sum is odd, so its squared contribution after subtracting one and halving is nonnegative. The block sign sum at zero is \(2b_i+1\), giving \(4T_{b_i}\). Expanding the squares gives mean \(p\) and distinct singleton and pair frequencies with coefficients \(\pm1\). The block matrices have zero diagonal and unit off-diagonal entries, hence square to the identity.

For \(j=2\) no correction is needed. For \(j=1\) the unused coordinate supplies the missing rank. For \(j=0\) the weight-three frequency is absent, and \(u^TA^{-1}u=0\) makes the rank-one update invertible by the kernel calculation at line 151. Both corrections add either zero or two pointwise. The resulting mean \(2g+1\) and value \(2^r+2g\) imply \(\sum_{v\ne0}c_v=2^r-1\). Hence \(1-c_v\) gives nonnegative integral multiplicities of total length \(n\). The Gram matrix is invertible, and every nonzero weight is at least \(D_0\). The upper bound in §3 gives equality.

**PROVED — Lines 157–159.** The quotient map is onto, and both the ambient space and kernel have dimension at least three, so their outer-product sums vanish. Subtracting the kernel contribution gives the stated two weights. The mean over nonzero messages is at most \(n/2+n/(2(2^k-1))<n/2+1\), proving the integral upper bound. Before the \(i\)-th swap at most \(4(i-1)\) first vectors are forbidden by used columns. The available count is at least \(2^{k-1}>4(k-1)\) for \(k\ge9\). The cross product changes from zero to \(\sum_i e_ie_i^T=I_k\). Taking the first row space and the **dual of the second row space** gives complementary dimensions and trivial intersection. The permutation preserves both minimum weights.

**PROVED — Lines 161–178.** Consecutive basis images remain distinct even at \(k-r=2\), and disjoint coordinate pairs require distinct deletions. The three losses on bits \(a,b\) are \(2(a+b-ab),-2ab,a-b\). Summing outer products gives the two exchange blocks and the identity block shown. Substitution into the counts table gives

| \(k\bmod8\) | Pairs used | Length deficit before extras | Maximum loss bound |
|---|---:|---:|---:|
| 1 | \(4q\) | 1 | \(2q+1\) |
| 2 | \(4q+1\) | 0 | \(2q+1\) |
| 4 | \(4q+2\) | 2 | \(2q+2\) |
| 5 | \(4q+2\) | 2 | \(2q+2\) |

These are \(p\) pairs and loss at most \(g+1\). The extras restore the length and supply the odd coordinate when needed. In residue five the modified block is \(\left(\begin{smallmatrix}1&1\\1&0\end{smallmatrix}\right)\), of determinant one. All counts are nonnegative at the smallest allowed \(q=1\). When the triangular test fails, necessity excludes distance \(D_0\), so this construction attains exactly \(D_0-1\).

## 5. CORRECT — Examples, infinite families and abstract

**PROVED — Lines 9 and 182–192.** At \((496,9)\), \(5=T_2+2T_1\) costs four. The three complete graphs delete \(10+3+3=16\) distinct columns. Adding \(e_9\) restores length 496. The message \(e_1+e_2+e_5+e_7\) loses \(6+2+2=10\) from weight 256 and gains zero. No cut in those graphs loses more. The three invertible even blocks and the final unit give rank nine. Thus the optima are 248 and 246.

At \((480,9)\), the partitions of four give scores \(10,7,6,5,4\). Any smaller budget can be filled with ones, so nine is impossible. For an explicit witness, start outside the kernel of the cyclic map to four basis vectors. Delete \(e_1,e_2,e_1+e_2\), replace \(e_3\) by \(e_4\), replace each of \(e_5+e_6,e_7+e_8\) by its two summands, and insert \(e_9\). The net length change is zero. The Gram blocks are exchange, identity, exchange, exchange and a unit. The message \(e_1+e_3\) is nonzero on the kernel vector \(e_1+e_5\), so its starting weight is 240. It loses three and gains zero. Thus the optima are 240 and 237.

For \(s\ge4\), the two hypothesis inequalities at line 192 hold at \(s=4\) and persist since the exponential left side of the deficit comparison grows by a factor greater than four while the right side grows by less than two. With \(p=2^{s-1}\) the first target is \(T_p-2^{s-3}\). Among partitions with at least two parts, transferring one unit from a part \(b\) to a part \(a\ge b\) gains \(a+1-b>0\). Stopping at two parts with smaller part one gives the maximum \(T_{p-1}+1\). The target lies strictly between this and \(T_p\). Doubling the power of two in the dimension formula gives target \(T_{2^{s-1}}\) within budget. Finally \(k/n\le4k/(3\cdot2^k)\to0\). These arguments support the abstract’s full parameter claim and its stated scope.

## 6. CORRECT — Programs and saved results

**COMPUTED — `paper.md` lines 198–200, `programs/endpoints.py` lines 11–206, `programs/equality.py` lines 10–61, `run_checks.sh` lines 1–21.** I wrote the independent checks before reading the supplied programs. I enumerated nonincreasing integer partitions of each exact cost, formed column multiplicities, computed weights by the integer Walsh transform \((n-\sum_v m_v\chi_v(x))/2\), and used binary elimination on the Gram rows. I also built the disjoint swaps for all 21 small pairs and directly obtained identity cross products and minimum weight \(n/2\).

All score sets for budgets 2 through 21 agreed with both supplied methods. The lower-endpoint list, both dimension-nine weight distributions and both control distributions agreed. The two single-column changes gave \((\mathop{\mathrm{rank}}\nolimits,d)=(8,246)\) and \((9,245)\), respectively. The generator checks covered \(4+4+6+7=21\) pairs at dimensions \(9,10,12,13\).

For the character check I formed the binary outer-product matrix for each parity support, retained full rank by elimination, and tested compatible coefficients at all messages, stopping on a negative value. Dimension three gave 30,240 full-rank trials and zero survivors. Dimension four gave 5,781,888 full-rank trials and the following counts.

| Support size | \(f(0)=0\) | \(4\) | \(8\) | \(12\) |
|---:|---:|---:|---:|---:|
| 6 | 2,520 | 1,680 | 280 | 0 |
| 10 | 1,680 | 840 | 0 | 168 |

**PROVED — Program coverage.** In `endpoints.py` lines 11–48 each shift adds one part to an exact cost, while the multiplicity recursion permits leftover budget. At first discovery of a score, a cheaper witness for its selected remainder would give a cheaper witness for the score itself, so the stored witness has the asserted cost. Lines 129–158 visit the reflected Gray sequence by toggling the least significant set bit of each step. Testing the resulting word against all rows counts exactly the Gram kernel, including zero through initialization. In `equality.py` lines 27–49 the image test evaluates \(Mx\) on every message, and parity determines the coefficient choices without duplication. The only omitted fixed terms in the bound-one run have coefficient zero. The bound-two run includes even nonzero terms. These ranges cover the claims made in §7.

**COMPUTED — Reproduction.** I ran the release script on a copy in the working directory. All nine SHA-256 entries passed, both normal outputs matched, both negative controls returned the required status and output, and the script exited successfully.

## What failed and what I did not check

**COMPUTED — Access limitation.** The version-suffixed PDF URL failed in the web reader. I read the versioned HTML and the PDF at the unversioned address, whose first page identifies it as v1. The theorem and conclusion page references agree. [Versioned HTML](https://arxiv.org/html/2612.40561v1) · [PDF](https://arxiv.org/pdf/2612.40561)

**OPEN — Limits of this review.** I did not independently audit Zheng’s unrelated classifications, exact shift index or auxiliary software, repeat the repository and literature searches described in the README, or verify the review-history and authorship statements. I did not exhaust generator matrices, run the generator checks above dimension 13, extend the coefficient boxes beyond those stated, or formalize the proof. The general impossibility result rests on the equality argument in §§2–3.
