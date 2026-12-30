# Referee report on *Scaling the argument of a Riordan Δ-sequence by subdiagonal differences*, version 1

> *Editorial note (2026-12-30, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-415](../papers/riordan-differences/paper.md), version 1. The referee worked in a separate session of the same kind of system as the author. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer checked the integral inversion, the obstruction in characteristic two and the walk conjugation. The publication edits received no further referee review. The referee’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. This copy adds the publication heading, this note and a final newline where needed. The heading replaces the original heading where present. Progress lines are omitted where present, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `428bb2352eb31de8199df238630ed64159258ff0978dc1d5182f7ae3f962ca0d`.

CORRECT

**PROVED — CORRECT overall.** The operation answers Tenn’s Open Problem 5.1 under the cited Δ-sequence convention. The first \(d\) entries suffice over every commutative ring with identity. For \(d=2^a+1\), \(a\ge1\), the first \(d-1\) entries fail to determine even the first transformed entry over \(\mathbb F_2\) at \(j=0\). The colored-walk conjugation has the correct order.

**COMPUTED — CORRECT.** Both supplied programs reproduced their saved outputs byte for byte. Independent calculations reproduced the examples, the negative controls and the reported count of 6,048 monomial and column pairs. I found no mathematical gap or incorrect result. I recommend making the parameter in the lower bound explicit in the theorem sentence.

Line numbers below refer to `paper.md` unless a program is named.

## 1. Source question and conventions

**PROVED — CORRECT, lines 9–11, 19–31 and 107–109.** I read the local PDF of Tenn’s arXiv v1, including the question on printed page 20. The quotation agrees with the source. The requested substitution is \(B(z)\mapsto B(jz)\). The preceding motivation discusses \(jB(z)\), and the following sentence asks for a relation between \(S_{1,1,1}\) and \(S_{1,1,j_3}\). The paper addresses both the substitution and that example. [Tenn, Open Problem 5.1](https://arxiv.org/pdf/2607.29612v1#page=20)

Cheon, Jin, Kim and Shapiro normalize \(g_0=1\) in their introduction. Their definition on p. 1698 includes column zero with the preceding column interpreted as zero. Their Lemma 2.1 gives the two series equations used here. Tenn’s Definition 2.1.8 and Proposition 2.1.9 with \(\beta_{0,0}=1\) constrain positive columns. For example, \((1,x)\) and \((1+x,x)\) both satisfy the positive-column recurrence for \(B=0\), but only the first satisfies the column-zero condition. Tenn’s proof of Proposition 3.1.6 uses the Δ-sequence convention of Cheon et al. [Cheon et al., pp. 1696–1698](https://www.academia.edu/8535923/Riordan_group_involutions_and_the_%CE%94_sequence) · [Tenn, pp. 3–4 and 7](https://arxiv.org/pdf/2607.29612v1#page=3)

For completeness, summing the defining recurrence gives
\[
g=1+xgB(xf),\qquad gf=xg+xgfB(xf).
\]
Thus \(1-xB(xf)=g^{-1}\), and the second equation gives \(f=xg\). Consequently
\[
g=1+\sum_{i\ge0}b_i x^{2i+1}g^{i+1}.
\]
Each positive-degree coefficient on the left depends only on lower degrees on the right. This proves existence and uniqueness by recursion. Multiplication by \((xg)^k\) gives the required recurrence because the initial term for \(k>0\) is \(xg(xg)^{k-1}\), while for \(k=0\) it is \(1\). The diagonal entries are \(1\). At \(n=2r,k=0\), the terms with \(i>r\) vanish and the coefficient of \(b_r\) is \(m_{r,r}=1\). This recovers \(b_r\) successively over the stated rings.

## 2. Integral extraction and the transformed subdiagonal

**PROVED — CORRECT, lines 13–15, 35–45 and 51.** With \(s=k+1\),
\[
m_{d+k,k}=[x^d]g^{k+1}.
\]
The additional sample \(F_d(0)=[x^d]1=0\) for \(d>0\) costs no matrix entry.

For each lower index \(h\) there is exactly one basis function \(V_h(s)=\binom{s+c_h}{h}\), taking \(V_0=1\). The pairs cover \(d,d-1,\ldots,1\) for even \(d\) and \(d,d-1,\ldots,0\) for odd \(d\). All shifts are nonnegative. By Vandermonde’s identity,
\[
V_h(s)=\sum_{u=0}^h\binom{c_h}{h-u}\binom{s}{u}.
\]
The change to the Newton basis is triangular with diagonal \(1\). Evaluation of the Newton basis at \(0,\ldots,d\) is also triangular with diagonal \(1\). Hence the sample map has an integer inverse, which specializes to every commutative ring with identity.

Equivalently, after removing indices above \(h\), the \(h\)th difference at zero returns precisely the coefficient of \(V_h\). This proves the stated algorithm for arbitrary sample vectors. The projections onto the coordinate groups of a given weight are conjugates of disjoint diagonal coordinate projections, so they are mutually orthogonal idempotents. These statements concern the full sample space. The proof below supplies the additional fact that the extracted expansion agrees with every later sample of a valid input.

**PROVED — CORRECT, lines 53–75.** For fixed length \(\ell\ge1\) and sum \(r\), let
\[
A_{\ell,r}=\sum_I b_I,\qquad C_{\ell,r}=\sum_I i_\ell b_I,
\]
where the sum is over ordered nonnegative tuples of length \(\ell\) and sum \(r\). Symmetry gives \(\ell C_{\ell,r}=rA_{\ell,r}\). With \(d=\ell+2r\) the common upper index at \(s=0\) is \(\ell+r-1\), so
\[
\ell P_r(0)=rQ_r(0).
\]
It follows that \(\ell(A_{\ell,r}P_r(0)-C_{\ell,r}Q_r(0))=0\). Cancellation is valid in \(\mathbb Z[b_0,b_1,\ldots]\). The resulting polynomial identity specializes even when \(\ell\) is a zero divisor. This argument also covers \(r=0\) and \(\ell=1\).

Writing \(D U(s)=U(s+1)-U(s)\), one obtains
\[
D F_d(s)=[x^d]g^s(g-1)
=\sum_{2i+1\le d} b_i F_{d-2i-1}(s+i+1).
\]
The base \(F_0=1\) gives precisely the singleton contribution when \(d=2i+1\), since \(D(P_i-iQ_i)=1\) in this case. Otherwise, deleting the first element \(i\) of a tuple leaves length \(\ell-1\), sum \(r-i\), and the same last element. Its shifted upper argument is
\[
s+i+1+d-2i-1-(r-i)-1=s+d-r-1.
\]
Its lower indices are \(\ell-1,\ell-2\), exactly those obtained by applying \(D\) to \(P_r,Q_r\). Every nonsingleton tuple has a unique such decomposition. Induction on \(d\), followed by equality at zero and equality of first differences, proves for every integer \(s\ge0\)
\[
F_d(s)=\sum_{\ell+2r=d,\ \ell\ge1}
\left(A_{\ell,r}P_r(s)-C_{\ell,r}Q_r(s)\right).
\]
In particular, for even \(d\) the extra constant coordinate is zero on valid inputs. For odd \(d\) the constant belongs to the final pair and must receive its weight. The distinction in line 45 is correct.

**PROVED — CORRECT, lines 15 and 61, forward formula attribution.** I independently obtained the coefficient by putting \(y=1-g^{-1}\) and marking each occurrence of \(B\) with \(u\). Then
\[
y=uxB\left(\frac{x^2}{1-y}\right),\qquad g^s=(1-y)^{-s}.
\]
Over the universal rational coefficient ring, Lagrange inversion gives, for \(\ell\ge1\) and \(d=\ell+2r\),
\[
\begin{aligned}
[u^\ell x^d]g^s
&=\frac{s}{\ell}[z^{\ell-1}](1-z)^{-s-1-r}[t^r]B(t)^\ell\\
&=\frac{s}{\ell}\binom{s+\ell+r-1}{\ell-1}[t^r]B(t)^\ell.
\end{aligned}
\]
This agrees with the convolution formula in §9 upon setting its \(n=d,m=\ell,x=s\) and using the falling factorial divided by \(\ell!\). It also follows from the integer formula above by \(P_r-(r/\ell)Q_r=(s/\ell)Q_r\). The paper’s proof avoids specialization of a rational denominator. [Burlachenko, §9, p. 17](https://arxiv.org/pdf/1907.12272#page=17)

**PROVED — CORRECT, lines 13, 44–45 and 77.** Replacing \(b_i\) by \(j^i b_i\) multiplies both \(A_{\ell,r}\) and \(C_{\ell,r}\) by \(j^r\). Thus the integer linear extraction followed by weighted evaluation has coefficients in \(\mathbb Z[j]\) and yields \(M_{B(jt)}\) at every output index. The diagonal is \(1\). Composition substitutes \(abt\) into \(B\), giving \(T_aT_b=T_{ab}\) and \(T_1=I\) on these arrays. At \(j=0\) the series becomes \((1-b_0x)^{-1}\), so the entries are \(\binom nk b_0^{n-k}\). This includes \(d=1\), where \(F_1(s)=sb_0\), and \(d=2\), where \(F_2(s)=\binom{s+1}{2}b_0^2\).

## 3. Prefix obstruction and its quantifiers

**PROVED — CORRECT, lines 13 and 81.** Let \(q=2^a\), \(a\ge1\), \(d=q+1\). For \(B=1\) one has \(g=(1-x)^{-1}\). For \(B=t^{q/2}\) one has \(g=1+x^dg^{q/2+1}\), so \(g\equiv1+x^d\bmod x^{d+1}\). The two inputs on this subdiagonal are therefore
\[
\binom{s+q}{q+1}\quad\text{and}\quad s.
\]
In characteristic two the first is \([u^{q+1}](1+u^q)(1+u)^s\). For \(1\le s\le q\) only the \(u^q\) term of the first factor contributes, giving \(s\). At \(s=q+1\) the coefficient is \(1+s=0\), whereas the second input is \(1\).

At \(j=0\), the two generating functions for the transformed sequences are \(1\) and \(0\). The outputs at \((d,0)\) are respectively \(1\) and \(0\). No function of the common prefix, even with \(d\) and \(j=0\) supplied, can return both answers. This proves the asserted obstruction for a rule required to handle the parameter \(j\).

For clarity, I would insert **“already at \(j=0\)”** after “cannot do this” in line 13. A reading that requires failure for every fixed \(j\) would be false. Over \(\mathbb F_2\) the other value is \(j=1\), and for these odd \(d\) even the shorter prefix determines the entire original subdiagonal. Indeed, the leading coordinate is \(b_0^d=b_0\). The next coordinate of index \(d-1\) vanishes, and two valid inputs agreeing through \(s=d-1\) can differ only by a multiple of \(\binom{s}{d}\). To see that the leading coordinate must agree for odd \(d\ge3\), compare the coefficients of \(\binom{s}{d-1}\) in the Newton basis. They are \((d-1)b_0^d=0\) for both inputs, while \(\binom{s}{d}\) also has zero coefficient there. This last comparison alone does **not** determine the leading coordinate. In fact, the very collision just proved has different entries at \(s=d\) for \(j=1\). Thus the obstruction holds for **both** field values when the task is to produce the **entire** output. Only the paper’s stronger example of disagreement at the **first** output entry needs \(j=0\).

## 4. Walks, conjugation and powers

**PROVED — CORRECT, lines 85–97.** Tenn’s type 1 walks stay nonnegative and avoid an adjacent up-step followed by a down-step. In a nonempty walk ending at height \(k\), a final up-step can be deleted if \(k>0\). Otherwise remove the maximal terminal run of \(i\) down-steps and the horizontal step immediately before it. For \(i>0\) the preceding step exists by nonnegativity and cannot be an up-step by peak avoidance. For \(i=0\) this is just deletion of a final horizontal step. Conversely, appending that suffix to a valid prefix ending at \(k+i\) creates no peak and ends at its minimum suffix height \(k\). The suffix has weight \(j^i\). This proves the recurrence also for \(k=0\), resolving the free \(k\) in Tenn’s Theorem 3.1.4(i). Hence \(S_{1,1,j}=M_{1/(1-jt)}\). [Tenn, pp. 4–7](https://arxiv.org/pdf/2607.29612v1#page=6)

For \(B=b/(1-ct)\), the equation \(f=x+xfB(xf)\) gives
\[
(f-x)(1-cxf)=bxf.
\]
Division by \(xf\) in the Laurent series ring is valid since \(f/x\) is a unit. Rearranging gives \(H_c(f)^{-1}=H_c(x)^{-1}-b\), where these inverses are reciprocals and \(H_c(x)=x/(1+cx^2)\). Thus, with \(p_b(x)=x/(1-bx)\),
\[
f=H_c^{\langle-1\rangle}\circ p_b\circ H_c.
\]
The column substitution rule sends \(R(h)R(v)\) to \(R(v\circ h)\), because the prefactor becomes \((h/x)(v(h)/h)=v(h)/x\). This gives \(M_B=R_cP_bR_c^{-1}\) and therefore
\[
S_{1,1,j}=(R_jR_1^{-1})S_{1,1,1}(R_1R_j^{-1}).
\]
All compositional inverses used here have linear coefficient \(1\), including when \(c=0\).

**PROVED — CORRECT, line 99.** Since \(p_u\circ p_v=p_{u+v}\) and \(p_{-u}\) is inverse to \(p_u\), the power formula holds for every integer exponent in the geometric family. The cited Theorem 4.2 explicitly assumes a geometric Δ-sequence. [Cheon et al., Theorem 4.2](https://www.academia.edu/8535923/Riordan_group_involutions_and_the_%CE%94_sequence)

For entry scaling, \(q^{n-k}m_{n,k}=[x^{n-k}]g(qx)^{k+1}\). Substitution in the equation for \(g\) yields \(qB(q^2t)\), with no division by \(q\). For \(B=1+t,q=2\), the scaled first column starts \(1,2,4,16\), while \(B(4t)\) gives \(1,1,1,5\). Already the entry at \((1,0)\) differs.

## 5. Examples and program audit

**COMPUTED — CORRECT, lines 47, 99 and 103.** My independent program `referee.py` used ordered-factor multiplicities and Newton coordinates for the symbolic check, direct recurrence for numerical matrices, and explicit coefficients for both changes of variable in the conjugation.

- For \(d=3\), \(F_3(s)=b_0^3\binom{s+2}{3}+b_1s\). With \(b_0=b_1=1\) this gives \(2,6,13\). The third difference is \(13-3\cdot6+3\cdot2=1\), leaving \(s\). At \(j=3\) the output is \(4,10,19\).
- For \(B=1+t\), the first column through row seven is \(1,1,1,2,4,8,17,37\). Row seven is \(37,40,37,26,14,6,2,1\). Their scalar product is \(686\). Iterating with \(b_0=b_1=2\) gives \(1,2,4,10,28,80,232,688\), while the square gives \(1,2,4,10,28,80,232,686\).
- I enumerated nondecreasing tuples with \(\sum(2i_a+1)=d\). For multiplicities \(m_i\), I used the coefficient \(\frac{s}{\ell}\binom{s+\ell+r-1}{\ell-1}\ell!/\prod_i m_i!\), checking exact divisibility. I converted Newton coefficients to the proposed basis by triangular elimination and checked support only at \(\ell,\ell-1\). The comparison covered \(1\le d\le22,\ 1\le s\le31\), totaling 16,585 pairs. Restricting to \(d\le18,\ s\le24\) gives 6,048.
- I checked the binary collisions through \(a=12\), including disagreement at \(s=d\), using the parity criterion for \(\binom{s+q}{q+1}\) obtained from the binary factorization of \((1+u)^{s+q}\).
- I compared weighted walks, recurrence and conjugation for rows \(0\) through \(25\) and integers \(-5\le j\le6\). For \(n=k+2r\) I used \((-c)^r\binom{k+r}{r}\) for \(R_c\) and \(c^r\frac{k+1}{n+1}\binom{n+1}{r}\) for its inverse, with odd differences zero. The inverse formula follows by Lagrange inversion from \(v=x(1+cv^2)\) for \(v=H_c^{\langle-1\rangle}\). At \(j=3\) the reversed conjugation first fails at \((3,0)\), giving \(0\) instead of \(4\).
- I also ran 7,680 modular comparisons for moduli \(4,6,8,12\), every residue \(j\), \(1\le d\le16\), and \(k=0,d-1,d,32-d\), counting repeated indices. The coefficient lists in ascending order were \((0,2,3,1),(2,1,0,-1),(3,-2,4,0,1),(1,1,1)\), padded with zeros. The comparison used the first \(d\) reduced entries and a separately generated recurrence for the scaled coefficients.

**COMPUTED — CORRECT, `programs/diagonals.py` lines 9–72 and `output/diagonals.txt`.** The bound \(2i\le n-k\) follows from \(k+i\le n-i\). Row \(18+24-1=41\) is sufficient. Extraction reads only samples through \(d\). The union of keys is sufficient because the recurrence has nonnegative symbolic multiplicities, and independent enumeration gives the same 252 monomials summed over \(d=1,\ldots,18\). The constant has weight zero for even \(d\) and the last pair’s weight for odd \(d\). The reported eight collision indices and both leading-coordinate tests agree with the code.

**COMPUTED — CORRECT, `programs/walks.py` lines 7–83 and `output/walks.txt`.** The state stores height and whether the last step was up. The inverse routine solves a unit lower triangular product row by row. For row \(20\) the largest needed \(i\) is \(\lfloor19/2\rfloor=9\), so `range(N//2)` supplies all required coefficients. The code tests the full triangles at all ten stated values of \(j\). Its two negative controls use the correct target series.

**COMPUTED — CORRECT, `README.md`, `SHA256SUMS` and `run_checks.sh` lines 1–13.** All seven listed file hashes matched. I executed the two supplied Python sources sequentially with assertions enabled and captured their outputs in memory. Both matched the saved files byte for byte.

## What failed

**COMPUTED — The negative controls failed as intended.** Reversing the conjugation, doubling an arbitrary \(B\) by squaring, and scaling entries to implement argument substitution all produced the discrepancies given above.

**PROVED — Correction to the quantifier discussion in §3 of this report.** The collision at \(s=d\) proves the lower bound at \(j=1\) as well. The assertion in that section that the shorter prefix determines the original odd subdiagonal is false, with \(d=3\), \(B=1\) and \(B=t\) giving the complete counterexample. Both prefixes are \((1,0)\) and the third entries are \(0\) and \(1\) over \(\mathbb F_2\). The paper’s theorem stands as written.

**COMPUTED — One preliminary test in my own program used the wrong equality.** I initially tested the residual constant of integer lifts of modular samples for exact integer zero. The required equality is zero modulo the chosen modulus. After correcting the test, all stated modular comparisons passed.

## What I did not check

**OPEN — Scope of verification.** I did not execute `run_checks.sh` itself because it creates a temporary directory inside the read-only release. I verified the manifest and program outputs separately. I did not test every supported Python or shell version.

I read Tenn’s local v1 PDF, the relevant text of Cheon et al. through an accessible full-text copy, and Burlachenko’s §9 through the arXiv PDF. I did not audit the unrelated theorems in those sources, reconstruct the search history reported at line 111, or verify the authorship and review-status statements at line 5.
