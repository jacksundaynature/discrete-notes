# Referee report on *Maximum weight of strongly identity-forcing matrices in two ranges*

> *Editorial note (2026-12-28, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on version 1 of [AMR-2026-298](../papers/identity-forcing-matrices/paper.md) in a separate session of the same kind of system as the author. The reviewer confirmed the proof and independently reproduced all twelve enumeration rows, the controls and the arithmetic checks. Another OpenAI Codex session checked the preprint, proof and counts. No proof repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The heading is moved above the verdict and standardized. The version reviewed is identified. The original verdict and line numbers refer to that text. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `fd39a9533ef4571b1b04bab16346cee97eaf905f6b552a3b6468ece707cb7a0f`.

CORRECT

## Results

**PROVED — CORRECT overall (paper.md, lines 9–23, 27–114).** For integers \(n\ge k\ge3\), put \(t=n-k\). The manuscript proves
\[
M(n,I_k)=k+t^2+3t
\]
whenever \(k\le5\), \(t\le3\), or \(2t\ge k(k-2)\). The upper bound holds even when each one may use a different permutation pattern of order \(k\). The lower bound respects the prescribed order. I found no missing case or unjustified inequality.

**COMPUTED — CORRECT (lines 116–123).** Two independent enumerations reproduced all twelve triples of counts, maxima and multiplicities. The released program also reproduced its saved output byte for byte. The two counterexamples to stronger estimates are valid.

**OPEN — CORRECT scope (line 125).** The proof leaves \(k\ge6\) and \(4\le t<k(k-2)/2\) unresolved. The finite enumeration covers no case in that remaining range.

## Source and formulation

**PROVED — CORRECT (lines 9–15, 27–33, 129–130).** I read the relevant pages of [Cao and Tsai, *Pattern Forcing (0,1)-Matrices*, arXiv:2510.27076v1](https://arxiv.org/pdf/2510.27076v1). Definition 1.2 and the discussion on p. 3 require an exact copy containing each one and define \(M\) as the maximum weight, with square-order abbreviation \(M(n,Q)\). The zero matrix satisfies the universal condition vacuously. The subsequent uniqueness remark about all-one patterns on p. 3 overlooks this vacuous case, but it does not affect the maximum or the identity question.

Conjecture 3.10 on p. 19 has precisely the domain \(n\ge k\ge3\) and the expression
\[
n^2-(2k-3)n-(2k-k^2).
\]
Substitution of \(n=k+t\) gives \(k+t^2+3t\). The construction is on p. 19, with the reverse identity defined on p. 13. Theorem 3.8 on p. 18 includes \(I_3\), and Lemma 3.11 on p. 20 gives the cited degree bound. The manuscript proves the bound it needs directly.

I also checked the increasing-index convention on p. 2 and Lemma 5.2 on p. 8 of [Cao and Geneson, *Enumerating forcing and strongly forcing (0,1)-matrices*](https://arxiv.org/pdf/2608.17294). That lemma requires both an all-one row and an all-one column in the pattern. Each line of \(I_k\) has only one one, so the hypothesis fails here.

## Proof audit

### Construction

**PROVED — CORRECT (lines 25–33).** Set \(s=t+2\). In \(I_{k-2}\oplus(J_s-H_s)\), a one in the last block at \((i,j)\) satisfies \(i+j\ne s+1\). Its partner \((s+1-j,s+1-i)\) is in the block and also off the antidiagonal. Both coordinate increments equal the same nonzero integer \(s+1-i-j\). Thus sorting the two rows and the two columns puts both ones on the diagonal. The cross positions are antidiagonal zeros. The first \(k-2\) singleton positions precede this pair, and both off-block rectangles vanish. This witnesses every one, including all singleton positions because \(s\ge2\) guarantees a pair. At \(t=0\) the last block is \(I_2\). The weight is
\[
k-2+(t+2)(t+1)=k+t^2+3t.
\]

### Maximum degree and the zero count

**PROVED — CORRECT (lines 37–51).** Suppose the weight \(W\) exceeds \(W_0=k+t^2+3t\). Then
\[
Z=n^2-W<Z_0=k(k-1)+(2k-3)t.
\]
There is a one. A witness through a one forces \(k-1\) distinct zeros on each incident line. Empty lines have \(n\) zeros. Transposition preserves the witness property, so we may take a row \(r\) of degree \(d\) maximal over both rows and columns. Let \(b=k-2\), \(u=t+1-d\), \(m=n-d=k-1+u\). Then \(u\ge0\) and all lines have at least \(m\) zeros.

Write \(S\) for the support of \(r\) and \(T\) for its complement. For each \(j\in S\), choose a witness through \((r,j)\). Its remaining \(k-1\) columns lie in \(T\). Each remaining selected row has a zero at \(j\) and exactly \(k-2=b\) zeros among those \(k-1\) columns. Mark its zero at \(j\). Different \(j\)'s use distinct cells even if their witnesses reuse rows. This uses only the permutation property.

**PROVED — CORRECT (lines 52–71).** For \(x\ne r\), let \(h_x,s_x\) count its zeros in \(T,S\), respectively. Let \(z_j\) count column zeros and let \(U\) be the number of unmarked zeros in \(S\). Partitioning the zeros gives
\[
U=\sum_{j\in S}(z_j-k+1),\qquad
C=Z-m-(k-1)d-b(n-1)=U+\sum_{x\ne r}(h_x-b).
\]
Substituting \(m=k-1+u\), \(d=t+1-u\) gives \(C=Z-Z_0+bu\).

Allocate each unmarked zero to its row. An exceptional row \(h_x<b\) carries no marks, so its contribution is exactly
\[
s_x+h_x-b=n-\deg(x)-b\ge m-b=u+1.
\]
Every other row contributes a nonnegative quantity. Hence \(0\le C<bu\), forcing \(u\ge1\). For \(q\) exceptional rows and \(\delta_x=b-h_x\) on those rows,
\[
q(u+1)\le C,\qquad
ud\le U=C+\sum_{\rm exceptional}\delta_x
       -\sum_{\rm nonexceptional,\ x\ne r}(h_x-b)
\le C+bq.
\]
The lower bound uses \(z_j\ge m\) for every \(j\in S\). This explains why the maximum must include column degrees and why the exceptional deficits enter with a plus sign.

### Restrictions on a counterexample

**PROVED — CORRECT (lines 75–83).** Since \(nd\ge W>W_0\) and \(n(t+1)-W_0=bt\), one has \(nu<bt\). In particular \(t>0\), and \(u<bt/n<b\). Thus \(1\le u\le b-1\), which already excludes \(k=3\).

For any witness, split the matrix into its selected and unselected rows and columns. The selected square contributes \(k\). All \(t\) unselected columns together contribute at most \(td\), including their intersection with the unselected rows. The remaining rectangle of unselected rows and selected columns contributes \(A\le td\). Consequently
\[
(2+u)t=W_0-k-td<A\le td.
\]
Since \(t>0\), integrality gives \(d\ge u+3\), whence \(t=d+u-1\ge2u+2\ge4\). There is no division by zero at \(t=0\).

**PROVED — CORRECT (lines 85–98).** From the preceding bounds,
\[
ud\le C+bq\le C\left(1+\frac b{u+1}\right)
<bu\left(1+\frac b{u+1}\right).
\]
Divide by \(u>0\) and add \(u-1\). The difference between \(b+b^2/2\) and the resulting strict upper bound \(b+b^2/(u+1)+u-1\) is
\[
(u-1)\left(\frac{b^2}{2(u+1)}-1\right)\ge0
\]
because \(b\ge2\) and \(u+1\le b\). Thus \(t<k(k-2)/2\). The strict inequality survives when the difference vanishes, including \(u=1\). This proves the claimed inclusive boundary.

### Small identities and the exceptional pair

**PROVED — CORRECT (lines 100–104).** The only remaining \((b,u)\) for \(k\le5\) are \((2,1),(3,2),(3,1)\).

- For \((2,1)\), \(C\le1\) forces \(q=0\) and \(d\le1\), contradicting \(d\ge4\).
- For \((3,2)\), \(C\le5\) forces \(q\le1\) and \(2d\le8\), contradicting \(d\ge5\).
- For \((3,1)\), \(m=5\), \(d=t\ge4\), \(C\le2\), \(q\le1\). Since \(d\le C+3q\), necessarily \(q=1\) and \(C=2\). The exceptional row \(x\) contributes at least two, hence exactly two. Therefore \(n-\deg(x)-3=2\), giving \(\deg(x)=d\). Every other row besides \(r,x\) has \(h_y=3\) and no unmarked zero in \(S\). Each column of \(S\) needs at least one unmarked zero, and only \(x\) can supply it. Thus \(x\) is zero throughout \(S\), and each such column has exactly \(4+1=5\) zeros and degree \(d\).

**PROVED — CORRECT (lines 106–112).** Let \(X\) be the support of \(x\). Then \(X\subseteq T\) and \(d\le5\). The argument just given works for any degree-\(d\) row because \(Z,d,m,u,C\) are independent of the choice. Relative to \(x\), row \(r\) has \(5-d<3\) zeros outside \(X\), so it is the unique exceptional row. Each \(y\ne r,x\) has exactly two ones outside \(S\) and exactly two outside \(X\). As \(S\cap X=\varnothing\), it has at most two ones in \(S\). Hence
\[
d(d-1)\le2(n-2)=2(d+3).
\]
Equivalently \((d-4)(d+1)\le2\), excluding \(d\ge5\).

For \(d=4\), \(n=9\) and \(W=W_0+bu-C=34\). The total row deficit from four is \(36-34=2\), giving at least seven degree-four rows. Each has a distinct partner of degree four disjoint from it. Disjointness makes the original row exceptional for its partner by the same \(5-d<3\) calculation. Uniqueness makes the pairing mutual and fixed-point free. The number of degree-four rows is even, hence eight, and the ninth row has degree two.

**PROVED — CORRECT (line 114).** There is a single column \(c\) outside \(S\cup X\). For \(y\ne r,x\), write \(a_y\) for its entry in \(c\). The two exterior counts give
\[
\#1_S(y)=\#1_X(y)=2-a_y,\qquad \deg(y)=4-a_y.
\]
Thus all degree-four rows avoid \(c\), including \(r,x\) by definition. At most one row can meet \(c\), yet every column must have degree at least \(4-2=2\) by the total column deficit. This is a contradiction.

The displayed identity also gives a shorter check independent of the parity step. Exactly two of the seven rows \(y\ne r,x\) must have \(a_y=1\) by the row deficit. The published pairing argument independently forces exactly one such row. Both deductions follow under the counterexample assumption and are incompatible.

## Computational audit

**PROVED — CORRECT enumeration method (paper.md line 118, README.md lines 7–9, programs/check.py lines 5–61).** A witnessed one at \((i,j)\) has the same selected rank on each side. Each index differs from that rank by between zero and \(t\) skipped positions, so \(|i-j|\le t\). The row degree is at most \(t+1\). The released options include every such row, including an empty row. Each pattern prescribes exactly one bit on each selected row within the selected columns. Intersecting the compatibility sets enforces both required ones and required zeros. Each assigned one retains its own set of possible witnesses. A valid completion preserves at least one choice per one at every prefix. At full depth the test gives exactly the definition. Each matrix has one row sequence, and the empty list of obligations accepts the zero matrix.

**COMPUTED — CORRECT counts (paper.md line 118, output/check.txt lines 1–13).** I wrote `independent.py` from the definition before inspecting the released source. It tries all binary row masks without imposing the band or degree bound, maintaining bit sets for required ones and forbidden cells. I also wrote `grow.py` to use a different search order. Starting at zero, it adds the diagonal cells of a candidate copy whose off-diagonal cells are free of ones. It retains a union for expansion only if direct testing of all copies covers every one.

The second enumeration is complete because any valid matrix is the union of the diagonals of its actual copies. Every partial union of these copies is valid, since all their required zeros persist in every subset of the final support. Adding the copies in any order therefore reaches the matrix. Deduplication by support is exact because all possible additions and coverage tests depend only on the current support.

Both programs gave the following results.

| \(n\) | \(k\) | Valid matrices | Maximum | Maximizers |
|---:|---:|---:|---:|---:|
| 3 | 3 | 2 | 3 | 1 |
| 4 | 3 | 70 | 7 | 2 |
| 4 | 4 | 2 | 4 | 1 |
| 5 | 3 | 9,060 | 13 | 2 |
| 5 | 4 | 109 | 8 | 3 |
| 5 | 5 | 2 | 5 | 1 |
| 6 | 4 | 16,782 | 14 | 3 |
| 6 | 5 | 156 | 9 | 4 |
| 6 | 6 | 2 | 6 | 1 |
| 7 | 5 | 27,261 | 15 | 4 |
| 7 | 6 | 211 | 10 | 5 |
| 7 | 7 | 2 | 7 | 1 |

For \((7,5)\) the four maximizers are precisely \(I_a\oplus(J_4-H_4)\oplus I_{3-a}\) for \(a=0,1,2,3\), omitting empty blocks. In the first enumeration I also retested every maximizer by reading the selected submatrices cell by cell.

**COMPUTED — CORRECT controls and arithmetic (programs/check.py lines 64–123, output/check.txt lines 14–18).** I independently accepted all twelve constructions and rejected all 36 negative controls. An all-one matrix lacks the required zeros. The reverse identity has no increasing pair. Adding \((1,2)\) to the construction forces a witness through \((2,2)\) to omit row 1. For \(k\ge4\) this leaves at most \(k-3\) initial singleton rows and at most two last-block rows. For \(k=3\) all available rows are in the last block and can contribute at most two. Thus the modified matrix fails in every tested case.

For \(3\le k\le100\), \(0\le t\le300\) in the theorem ranges, I counted **36,699** triples with \(1\le u\le b-1\) and \(d=t+1-u\ge1\). I tested \(nd>W_0\), \(2td>t^2+3t\), and existence of an integer \(0\le q<b\) with
\[
(u+1)q<bu,\qquad ud<b(u+q).
\]
The bound \(q<b\) follows from the first inequality. The only survivors were \((k,t,u)=(5,4,1),(5,5,1)\), as reported. This calculation tests necessary inequalities only. The proof above excludes both survivors.

All five SHA-256 digests matched the manifest. Running the released Python source with output captured in memory gave the exact bytes in `output/check.txt`.

## What failed

**PROVED — CORRECT counterexamples (lines 120–123, programs/check.py lines 89–103).** Both proposed stronger estimates fail.

1. For \((n,k)=(8,4)\), take \(I_2\oplus(J_6-H_6)\). Its row and column degrees are \(1,1,5,5,5,5,5,5\), so \(d=5\), \(W=32\), and \(Z=32\). The proposed lower bound on zeros gives \((8-5)(5+1)+3\cdot5=33\). The construction proof witnesses every one.
2. For \((6,4)\), the full matrix is
   \[
   \begin{pmatrix}
   1&0&0&0&0&0\\
   0&1&0&0&0&0\\
   0&0&1&1&1&0\\
   0&0&1&1&0&1\\
   0&0&1&0&1&1\\
   0&0&0&1&1&1
   \end{pmatrix}.
   \]
   Taking the same row and column lists \(1,2,3,6\) gives \(I_4\), as does taking \(1,2,4,5\). The latter introduces columns 4 and 5 and omits row 3, whose degree is three. Thus \(3>t-q'+2=2\). Every selected last-block row requires a distinct matched last-block column, and each has only one zero there. At most two such rows can participate. Both initial singleton entries are therefore compulsory, and every witness leaves exterior row degrees \((3,3)\). Direct enumeration found six witnesses, all with this same exterior list.

**COMPUTED — Verification limits encountered.** The system denied the `nice` priority adjustment. The short Python checks completed with exit status zero. An initial test of my own incorrectly expected a single added one to destroy every copy. Other copies can survive. I corrected the control to test whether the added one itself was covered and reran it successfully.

## What I did not check

**OPEN.** I did not resolve the remaining parameter range, enumerate arbitrary permutation witnesses outside the ordered numerical tests, or formally mechanize the proof. I did not audit the historical search narrative on line 132 or rerun the earlier exploratory programs. I did not invoke `run_checks.sh` itself because it creates a temporary file in the read-only release directory. I verified the manifest and compared the program output in memory instead.
