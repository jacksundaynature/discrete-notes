# Referee report on *Quadratic failure of central symmetry for the Morrow–Patterson Lebesgue function*, version 1

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of [AMR-2026-357](../papers/morrow-patterson-antipodes/paper.md), version 1, in a separate session of the same kind of system as the author. Another OpenAI Codex session checked the sources and overlap with earlier work. The referee reproduced the saved outputs and independently checked interpolation and eight finite ratios. The overlap reviewer checked the pointwise argument and identified the earlier lower bound. The revised title and attribution received no further referee review. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. The original report heading, where present, is replaced by the publication heading. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: \`8ccf9c3fa1932ac0fbbe06b6d1f4b3da1ee4175b5b89525b348387029a24c55a\`.

CORRECT

## Results

- **PROVED — CORRECT** (`paper.md`, lines 9–28, 41–47). For every positive even degree and every node \(P\), \(\lambda_n(P)=1<\lambda_n(-P)\). The paper answers the central-symmetry question in the source. The symmetry under \(x\mapsto-x\) holds.
- **PROVED — CORRECT** (lines 49–54). The two degree-two values are \(1+\sqrt5/4\) and \(\sqrt5/2\), respectively. Both evaluation points are off the grid.
- **PROVED — CORRECT** (lines 58–104). The normalization, signed four-term identity and exceptional value \(F(\pi,\pi)=N\) are correct. The correction at \(b=0\) cancels.
- **PROVED — CORRECT** (lines 28–37, 108–154). The quadratic limit has the stated positive integral. The endpoint estimates and the summable bound over offsets suffice to pass to the limit. With the cited upper bound, the maximum absolute discrepancy is \(\Theta(n^2)\).
- **COMPUTED — CORRECT** (lines 156–160 and `README.md`, lines 5–12). Both supplied programs reproduced their saved outputs. Independent interpolation solves covered every even \(n\) from 2 through 18. An independent kernel calculation reproduced all eight reported finite ratios through \(N=1024\).
- **OPEN — CORRECT as a scope statement** (line 160). The paper leaves the separate corner-attainment question unresolved. The points in its discrepancy theorem are interior points.

## Proofs and examples

### 1. Source, degree and quantifiers — PROVED, CORRECT

I compared lines 9–25 and 164 with the preprint’s pp. 1–2, 6, 9–11, 16 and 25, and with the published introduction and Section 7.1. The preprint’s introduction says “positive integer,” while Section 2 specifies the usual positive even convention. The published introduction explicitly specifies an even positive integer. The preprint’s Section 7.1 asks for central equality, and the journal retains that question. The reflection proved in preprint Lemma 1 is in the first coordinate. The separate question concerns the maximum at the corners. [Preprint, v1](https://arxiv.org/pdf/2412.14595) · [Published article](https://link.springer.com/article/10.1007/s00365-025-09710-x)

Put \(N=n+2\), \(M=N+1\), \(A=\pi/N\), \(B=\pi/M\). For \(m\) odd the source uses \(j=2k\), and for \(m\) even it uses \(j=2k-1\), where \(1\le k\le N/2\). This gives exactly the odd class \(m+j\) odd in \(1\le m<N,\ 1\le j<M\). The space has total degree at most \(n\). The weights in preprint (3), as given by Theorem 2 and (11)–(12), are positive and multiply the individual absolute kernel values. They can therefore be moved inside each absolute value to give the paper’s sum of absolute cardinal polynomials. This checks both the choice of grid and the function being compared. [Preprint, pp. 6 and 9–10](https://arxiv.org/pdf/2412.14595#page=6)

### 2. Minimum and reflections — PROVED, CORRECT

For lines 41–47, fix \(z\) and write \(w_P=\ell_P(z)\). Reproduction gives \(\sum_Pw_P=1\), so
\[
\lambda_n(z)=1+2\sum_{w_P<0}|w_P|.
\]
If \(\lambda_n(z)=1\), all weights are nonnegative. Since \(n\ge2\), reproduction of \(\|u-z\|^2\) gives \(\sum_Pw_P\|P-z\|^2=0\). At least one weight is positive, and every positive weight must be at \(P=z\). Conversely the cardinal property gives value one at each node.

Cosine is injective on \([0,\pi]\). The only possible indices for \(-P_{mj}\) are \(N-m,M-j\), whose sum is even. This also covers the central column \(m=N/2\). The map \(m\mapsto N-m\) alone preserves parity, so uniqueness permutes the cardinal polynomials under reflection in the vertical axis. Finally \(N-1+M-1=2N-1\) is odd, which verifies the particular pair in line 28.

### 3. Exact degree-two example — PROVED, CORRECT

For lines 49–54, let \(s=\sqrt5,\ h=1/\sqrt2,\ a=(s-1)/4,\ b=(s+1)/4\). In the order
\[
(h,a),(h,-b),(0,b),(0,-a),(-h,a),(-h,-b)
\]
the weights at \((0,t)\) are
\[
(D/2,-D/2,C,1-C,D/2,-D/2).
\]
Reflection makes the weights equal within each pair. Reproduction of \(x^2\) forces the pair totals to be opposites, and reproduction of \(1\) fixes the central total. The polynomial \((y-b)(y+a)\) has values \(-a,b,0\) on the two pairs and central column, so
\[
-(a+b)D=(t-b)(t+a),\qquad
t=(a+b)D+(a+b)C-a.
\]
These equations give the printed \(D,C\). Together with cancellation of \(x,xy\), they verify a basis of all six quadratics of degree at most two, including lower degrees.

The full axis check is as follows.

| \(t\) | \(D\) | \(C\) | Signs in the order above | \(\lambda_2(0,t)\) |
|---|---:|---:|:---:|---:|
| \(1/4\) | \(s/8\) | \((4-s)/8\) | `+-+++-` | \(1+s/4\) |
| \(-1/4\) | \(s/40\) | \((20-9s)/40\) | `+--++-` | \(s/2\) |
| \(b\) | \(0\) | \(1\) | `00+000` | \(1\) |
| \(-b\) | \(-(5+s)/10\) | \((5-s)/10\) | `-+++-+` | \(2+s/5\) |

Indeed \(20<9s\) by squaring, and the absolute sum is \(2|D|+|C|+|1-C|\). The rational targets give different values since \(s<4\).

### 4. Unisolvence and normalization — PROVED, CORRECT

For lines 58–68, on the interior grid of denominator \(L\),
\[
\sum_{r=1}^{L-1}\sin(i r\pi/L)\sin(i' r\pi/L)
=\tfrac L2\,\mathbf1_{i=i'}\qquad(1\le i,i'<L).
\]
Product-to-sum proves this since the corresponding cosine sum is \(L-1\) at frequency zero, zero at odd frequencies and \(-1\) at nonzero even frequencies below \(2L\) in absolute value.

On the product grid the squared norm is \(NM/4\). Multiplication by \((-1)^{m+j}\) sends the frequency pair to \((N-i,M-k)\), as the two minus signs cancel. Its sum is at least \(N+1\) whenever \(i+k\le N\). Thus projection to odd parity halves the Gram matrix. The matrix \(V\) of sine products is square of size \(N(N-1)/2\) and \(V^{-1}=8V^\mathsf T/(NM)\).

Dividing each row by \(\sin\theta\sin\phi\) gives the products of the second-kind Chebyshev polynomials with indices \(i-1,k-1\). Their leading monomials span the total-degree triangle. Undoing the row scaling and evaluating at \(Z_n\) gives precisely \(8WS\) in lines 63–65. The source normalization is \(8/(NM)\) times the two squared node sines.

### 5. Signed finite identity and endpoints — PROVED, CORRECT

For lines 70–104, write \(a=hA,\ b=kB\) at a shifted corner. The shifts preserve odd \(h+k\). Coprimality of \(N,M\) leaves only \((0,0)\) and \((\pi,\pi)\) as possible coincidences, and parity excludes the first.

Twice applying the sine product identity gives \(4S=\Delta T\), where
\[
T(a,b)=\sum_{i=1}^{N-1}\cos(ia)\sum_{r=1}^{N-i}\cos(rb).
\]
For \(b>0\), the inner sum is
\[
\tfrac12\left(\frac{\sin((M-i-1/2)b)}{\sin(b/2)}-1\right).
\]
Since \(k=j\pm1\), the numerator is \((-1)^j\sin((i+1/2)b)\). At \(b=0\) this prescription gives \(-i-1\), short by \(M\). Here \(m\) is even, so both shifted \(h\) are odd and pairing \(i,N-i\) annihilates the correction, including the zero middle cosine. The constant cancels over \(b\), and the \(i=0\) term cancels over \(a\). Thus \(8S=(-1)^j\Delta G\) for the sum \(G\) in line 94.

For \(0<b<\pi\), the two geometric ratios \(e^{\mathrm i(b\pm a)}\) have \(N\)th power \(-e^{-\mathrm i b}\). Neither ratio equals one. Multiplying the geometric sums by \(e^{\mathrm i b/2}\), taking imaginary parts and dividing by \(2\sin(b/2)\) gives
\[
G=\tfrac12\cot(b/2)
\left(\cot((b+a)/2)+\cot((b-a)/2)\right)
=\frac{1+\cos b}{\cos a-\cos b}.
\]
At zero, \(z=e^{\mathrm ia}\) has \(z^N=-1\). Differentiating the geometric sum before substitution gives
\[
G(a,0)=\Re\left(\frac{2N+2}{1-z}+\frac{4z}{(1-z)^2}\right)
=M-\frac2{1-\cos a}.
\]
The extra \(M\) cancels. At \(b=\pi\), \(h\) is even and the geometric ratio \(-e^{\mathrm ia}\) has \(N\)th power one. Its sum is zero unless \(h=N\), when it is \(N\). This proves the identity at every corner. At the last node \(j=N\) is even and \(W=1/(NM)\), so deleting the exceptional term decreases that signed coefficient by exactly \(1/M\).

### 6. Limit, uniformity and maximum discrepancy — PROVED, CORRECT

For lines 108–123, with \(d=m-j\) and \(t=j/M\),
\[
N(a-b)/\pi=d+\epsilon-\eta+t+\eta/M.
\]
For fixed odd \(d\) and \(\delta\le t\le1-\delta\), all four limiting denominators have modulus at least \(\delta\). Expanding the cosine difference and using \(W\to\sin^2(\pi t)/\pi^2\) uniformly gives
\[
\frac{W|\Delta F|}{N}\longrightarrow
\frac{\sin(\pi t)(1+\cos(\pi t))}{\pi^3}|H(d+t)|,\qquad
H(u)=\frac2u-\frac1{u-2}-\frac1{u+2}.
\]

For lines 125–133, let \(s_0=\sin((a+b)/2)\). Concavity gives \(\sin a+\sin b\le2s_0\). The center sines are at most \(2s_0+A,2s_0+B\), respectively, and \(NM\sin A\sin B\ge4\). Hence \(W\le C s_0^2\) for \(s_0\ge1/(2M)\). At shifted corners other than \((\pi,\pi)\), the distance of \(a+b\) from either end of \([0,2\pi]\) is at least \(\pi/M\), which suffices. At the exception the scaled contribution is \(W\).

Otherwise the cosine difference has modulus at least \(2s_0|a-b|/\pi\), giving
\[
W|F|/N\le C s_0/|h-k+k/M|.
\]
The only odd difference allowing a denominator below one is \(-1\). Then \(N-h=M-k\), so \(s_0\le(\pi/2)(M-k)(1/N+1/M)\le C(1-k/M)\), exactly the factor needed. This covers offsets near the upper endpoint even when \(M-k=1\).

For lines 135–144, if \(|d|\ge5\), throughout the rectangle
\[
N|a-b|/\pi\ge |d|-3\ge 2|d|/5.
\]
Both distances of \(a+b\) from the endpoints dominate \(|a-b|\), so the preceding bound on \(W\) holds throughout. Differentiating gives
\[
F_{ab}=-\frac{\sin a\sin b(2+\cos a+\cos b)}{(\cos a-\cos b)^3}.
\]
Consequently \(W|F_{ab}|\le C|a-b|^{-3}\). Integration over area \(4AB\) and division by \(N\) give \(C|d|^{-3}\), independently of \(N\).

For fixed odd \(d\), allowable \(j\) range from \(\max(1,1-d)\) to \(\min(M-1,N-1-d)\). Thus a bounded number depending on \(d\) is lost at the ends. The uniform bound makes the two omitted endpoint intervals contribute \(O(\delta+M^{-1})\) to the average. Interior convergence gives the integral for each offset, and the summable tail permits passage to the full sum. The normalization is \(M/N\) times the sum of these averages for \(\lambda_n(Z_n)/N^2\).

For lines 146–154, \(H(u)=-8/[u(u^2-4)]\). For \(0<t<1\) it is positive at \(d=1\) and odd \(d\le-3\). Writing \(f_d=1/(d+t)\) gives \(H(d+t)=(f_d-f_{d-2})-(f_{d+2}-f_d)\). The full signed sum vanishes, and the positive left tail sums to \(f_{-3}-f_{-1}\). Doubling the positive sum yields
\[
\sum_{d\ {\rm odd}}|H(d+t)|
=2\left(\frac4{1-t^2}-\frac6{9-t^2}\right).
\]
The prefactor vanishes linearly at zero and cubically at one, so the simple pole at one is harmless. The integral is strictly positive. Since \(\lambda_n(-Z_n)=1\) and \(N/n\to1\), the limit in lines 30–35 follows.

Finally the absolute difference of two values in \([1,\max_Q\lambda_n]\) is at most \(\max_Q\lambda_n-1\). Applying the cited Theorem 4 and using \(Z_n\) for the lower bound proves line 37. [Preprint, Theorem 4, p. 16](https://arxiv.org/pdf/2412.14595#page=16)

### 7. Independent computations and release audit — COMPUTED, CORRECT

I wrote `axis.py` and `referee.py` in the assigned working folder. The first checked all six monomial reproduction equations in \(\mathbb Z[\sqrt5]\) after scaling \(X=\sqrt2x,\ Y=4y\) and multiplying weights by 80. It covered the six nodes and all four axis targets. The signs and absolute sums agree with `output/exact.txt`, lines 1–6.

The second solved the full product-\(T\) evaluation system by pivoted Gauss–Jordan elimination for every even \(n=2,\ldots,18\). The largest cardinal residual was below \(2.8\times10^{-15}\). The smallest antipodal value across these runs was \(1.5527864045000421\) at degree two. The maximum signed coefficient difference at \(Z_n\) against an independent kernel was below \(1.2\times10^{-14}\).

For that kernel I summed \(e^{\mathrm i(ra+sb)}\) over \(|r|+|s|\le N\). With \(u=(a+b)/2,\ v=(a-b)/2\), the transformed indices \(r+s,r-s\) fill the square \([-N,N]^2\) with equal parity. Its sum is therefore
\[
K(a,b)=\tfrac12[D_N(u)D_N(v)+D_N(u+\pi)D_N(v+\pi)],
\qquad D_N(w)=\sum_{r=-N}^N e^{\mathrm irw}.
\]
The mixed difference kills both axes. Each positive frequency pair contributes four cosine products before differencing, hence \(\Delta K=16S\). I evaluated \(W\Delta K/2\) using integer angle reduction and the geometric sine quotient, including \(D_N(0)=2N+1\).

| \(N\) | Independent \(\lambda_n(Z_n)/N^2\) |
|---:|---:|
| 8 | 0.1915523786 |
| 16 | 0.1855935463 |
| 32 | 0.1832670226 |
| 64 | 0.1820374860 |
| 128 | 0.1812851253 |
| 256 | 0.1808273738 |
| 512 | 0.1805619479 |
| 1024 | 0.1804149512 |

All agree with `output/grid.txt`, lines 12–19, at the displayed precision. Simpson quadrature of the absolute offset sum through \(|d|=1999\), adding the two telescoped tails, gave \(0.1802525383981\) and \(0.1802525383964\) for 512 and 1,024 panels. The paper’s midpoint rules gave \(0.1802525389592\) and \(0.1802525385370\) for 10,000 and 20,000 panels. These explain the printed rounding.

I inspected `programs/exact.py`, lines 5–73, and `programs/grid.py`, lines 10–67. The determinant signs, conjugate normalization, sine prefix lengths, signed comparison, endpoint deletion test and degree ranges match the descriptions. I ran both programs sequentially, compared their full standard output with the two saved texts, and verified all seven listed SHA-256 digests. Both comparisons and all seven digests matched. The proof uses no finite extrapolation.

## What failed

No mathematical claim failed review. Removing the endpoint term produces the exact error \(1/M\) identified above. Replacing the absolute sum by the signed sum gives one at both rational targets, contradicting both exact values.

The operating system denied the requested `nice` priority adjustment. The Python process continued in that invocation and returned the reported results. I did not retry the priority change.

## What I did not check

I did not reprove the source’s full \(O(n^2)\) upper bound, audit its plotting code or figures, resolve the corner question, or certify floating-point and quadrature errors by interval arithmetic. I ran the Python checks and verified the manifest directly without running the shell wrapper. I did not audit the literature-search history or authorship statements.
