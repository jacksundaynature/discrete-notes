# Referee report on *Bases of Bose–Burton geometries and complements of binary subspaces*, version 1

> *Editorial note (2026-12-30, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-411](../papers/bose-burton-bases/paper.md), version 1. The referee worked in a separate session of the same kind of system as the author. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer checked the three draft repairs and recomputed the finite bounds. The reviewer also found a normalization error in §2. The corrected coefficient gives a stronger estimate and the affine corollary is now credited. These last edits received no further referee review. The referee’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. This copy adds the publication heading, this note and a final newline where needed. The heading replaces the original heading where present. Progress lines are omitted where present, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `c13157cda1bfaaee51f1315d2c8aac7f868677a4e684608e851ab04ce894f990`.

GAP

## Results

- **PROVED, with corrected finite certificates — Theorem A.** The stated range and equality classification survive. The proof as submitted has two errors in §4.4. The finite calculation uses \(7^{s-1}\) where the proved estimate requires \(8^{s-1}\), and the infinite tail uses an invalid bound for the same sum. Both can be repaired. Use §3 through rank eight, start the Fourier certificate at rank eight, and replace the tail estimate as detailed below.
- **PROVED, with finite certificates — Theorem B.** All four listed ranges hold. The uses of Theorem A in §7 are in ranks already covered by §§2–3.
- **COMPUTED — Counterexamples to the submitted estimates.** At \(r=7,L=8\), the ratio in `paper.md:207` is exactly \(1709957538302/1638667647855>1\) using the displayed formulas. At \(r=k=51,j=49\), the single summand \(i=3\) exceeds the proposed upper bound for the entire inner sum in `paper.md:211`.
- **COMPUTED — Replacement certificates.** For \(8\le r\le50\) at \(L=8\), the largest corrected ratio is in \([0.717056,0.717057)\), at eight. The corrected infinite-tail bound at 51 divided by \(343(51/7-2)\) is in \([0.692225,0.692226)\).
- **OPEN in this report.** The set case \(c=2,\ r\ge9\), and the full matroid problem outside the stated ranges, including the binary case \((6,2)\), remain unresolved by these arguments.

Line numbers below refer to `paper.md` unless a program is named.

## 1. Source, statements and normalization

**CORRECT — PROVED. Lines 9–39, 330, 343.** I read the source definitions and the two conjectures. Conjecture 7.5 concerns all rank-\(r\) matroids of the specified size excluding \(U_{2,q+2}\) as a minor. Conjecture 7.6 concerns subsets of the binary vector space. The source also describes the binary statements as equivalent. The report correctly distinguishes the upper bound for sets from the additional work needed for repeated columns. The source states Tutte’s binary characterization on page 12. [Van der Pol, Walsh and Wigal, v2, pp. 1, 12, 22](https://arxiv.org/pdf/2502.03673v2#page=22)

A rank-\((r-c)\) projective flat has \([r-c]_q\) points. Its complement has at least \(q^{r-1}>[r-1]_q\) points and hence spans. Representability is minor-closed, and a simple rank-two representation has at most \(q+1\) points. Thus the proposed restriction is eligible. Given \(i\) independent points in the flat, there are \([r-c]_q-[i]_q\) choices there among \([r]_q-[i]_q\) extensions. Once a factor vanishes the product stays zero. Inclusion-exclusion on the positions of a uniform ordered basis, followed by division by \(r!\), gives lines 32–39.

The half-size statement agrees with Theorem 5 of the cited first version. Its equality classification there is qualified by the independent-set size being at least three. The report handles binary rank two separately. The withdrawal record attributes withdrawal to an earlier proof of the main result. [Ellis, Ivan and Leader, v1, p. 5](https://arxiv.org/pdf/2502.07768v1#page=5) [Withdrawal record](https://arxiv.org/abs/2502.07768) [Walsh, *Matroid Basis Density*](https://matroidunion.org/?p=5666)

**GAP — PROVED repair. Lines 9, 23, 25–30.** The abstract and Theorem A require the correction to §4.4 below. The abstract’s description of strictness would be more precise if it credited the short-tuple argument through rank eight and the corrected Fourier comparison thereafter. Theorem B’s quantifiers agree with its proof.

## 2. Contractions and the affine case

**CORRECT — PROVED. Lines 43–45.** Replacing a loop by a parallel copy keeps every old basis and creates a basis using the new copy. A simple loopless forbidden minor cannot use both members of a parallel pair. Contracting one turns the other into a loop, and either member alone can be represented by the old member. The replacement preserves exclusion.

In a simple rank-\(s\) matroid, lines through a fixed point partition the other points into classes of size at most \(q\). Their number is at most \([s-1]_q\) by contraction and induction. Equality in \(1+q[s-1]_q=[s]_q\) forces all these classes to have size \(q\) and the simplified contraction to have maximum size, for every pivot. A rank-\(i\) flat through that pivot lifts a rank-\((i-1)\) flat, giving \(1+q[i-1]_q=[i]_q\) points. Consequently the number of choices at each successive extension is the projective count.

**CORRECT — PROVED. Lines 47–62, (1).** In the simplification, contraction groups all remaining weights into quotient points. Summing over first choices and applying induction gives the displayed bound with \(U_{s-1}\). With \(k=s-1\), multiplying the finite polynomial in line 59 by \((1-t)^2\) recovers the tangent deficit. All coefficients are nonnegative since \(M>k\). Keeping the constant term gives a normalized variance coefficient
\[
\frac{1-k/M}{(M-1)^2}
=\frac{M-k}{M(M-1)^2},
\]
which is slightly stronger than the printed \((M-1-k)/(M(M-1)^2)\). This uses \(\sum_x(w_x/W-1/M)=0\) and \(U_s/U_{s-1}=(1-1/M)^k\). Zero quotient weight contributes zero. The remainder is strictly positive for nonconstant weights in rank at least two.

**CORRECT — PROVED. Line 64.** After a first choice the total available weight is at most \(n-1\). In the affine complement every line through the pivot loses exactly one point, leaving \(q-1\) other affine points per quotient point. Here the wording “each quotient point has one representative” needs care over larger fields. Read literally it is false for \(q>2\).

**WRONG — PROVED local correction. Line 64, “each quotient point has one representative”.** For example, in \(\mathrm{PG}(1,3)\) delete the point at infinity. The three affine points are represented by \((1,0),(1,1),(1,2)\). Contracting \((1,0)\) leaves two elements parallel on the unique quotient point. Replace “one representative” by “\(q-1\) representatives, hence uniform quotient weight.” Indeed
\[
(q-1)[r-1]_q=q^{r-1}-1=n-1.
\]
Uniform weights give equality in the required upper bound, so this correction proves the first range of B.

For binary sets the quotient weights are one at equality when \(r\ge3\), by strictness of (1). A zero column would lose a first choice. A triple \(x,y,x+y\) would create a repeated quotient point. Its absence gives \(S+x=V\setminus S\) for every \(x\in S\) by disjointness and size. Every element of \(V\setminus S\) is a sum of two members and stabilizes \(S\) by translation. Conversely every stabilizer belongs to \(V\setminus S\), since \(0\notin S\). The complement is therefore a subgroup. In rank two two distinct nonzero vectors form a basis, and their complement consists of zero and their sum.

## 3. Short tuples

**CORRECT — PROVED. Lines 68–87, (2).** Even at half size, removing zero leaves at least \(N/2-1\) distinct nonzero points, more than the \(N/2-1\) nonzero points of a hyperplane if the inequality is strict. At equality the remaining set can be exactly the nonzero points of a hyperplane. In that case any unused nonzero vector lies outside it and completes a basis. Otherwise the remaining points span and any unused nonzero vector extends to a basis with them.

**WRONG — PROVED local correction. Line 68, “the remaining \(N-d-1\) points span for \(r\ge3\)”.** This assertion fails for \(c=1\). In rank three take \(S=\{0,1,2,3\}\) in binary coordinates. Removing zero leaves rank two. The preceding argument repairs the sentence, or simply invoke §2 for \(c=1\) before this step. For \(c\ge2\) the strict size inequality holds. When \(d=2\) every deletion containing zero is a subspace.

For the tuple recurrence, an independent \(k\)-tuple in \(D\) extends in \(d-|D\cap\langle X\rangle|\) ways. Each missing vector of the span has one support, of size at least two. Summing over supports proves lines 79–81. The star has zero errors. A unit error at index \(k\) first appears in \(u_{k+1}\) with denominator \(N-2^k\) and subsequently propagates by \((d-2^i)/(N-2^i)\). Summing its signed avoidance contributions gives exactly (2), including its sign.

**CORRECT — PROVED. Lines 90–98.** At least one span member is missing, and at least zero and the \(k\) inputs are present. These give the two extension endpoints. Multiplying a lower bound by a nonnegative multiplier preserves it, so backwards minimization works even after extinction. The first failed partial sum specifies one of \(l-1\) positions. Replacing the original first input by the preceding partial sum is invertible with that position known. The new tuple contains the bad pair, and each further choice avoids zero and all previously selected entries. This proves \(A_l\), including the zero cases.

**CORRECT — PROVED. Lines 100–106.** Parseval and orthogonality give \(F_l=d^l-d^{l+1}\sum h^{l+1}/N\). The scalar difference is
\[
1-x^3-\tfrac34(1-x^2)=(1-x)(x+\tfrac12)^2.
\]
Of the bad quadruples, at most \(4F_3\) have a zero and at most \(6dT\) have equal entries. Any remaining dependence would have a vanishing triple or quadruple, making the total a member of \(D\). Thus at \(d=64\),
\[
T_4\ge44F_3-384T\ge44T_3-384T.
\]

**CORRECT — COMPUTED. Lines 108–114, `bounds.py:60–88`.** I enumerated all endpoint paths for each \(l\), propagated each contribution forward, and minimized the resulting exact fractions. The unadjusted ratio at \((8,2)\) was \(-50518157565/465759606701\). The signs permit the adjustment \(4984b_4\). The minimum adjusted ratio over all 15 pairs was \(0.0236959217\ldots\) at \((8,2)\). The unrefined ratio at \((9,2)\) was \(-0.4269589648\ldots\). In particular §3 already covers the entire interior of ranks seven and eight.

## 4. Binary relations and the correction to Theorem A

**CORRECT — PROVED. Lines 118–159, (3).** Fourier inversion at zero and Parseval yield the two sums \(L-1\). Orthogonality for a bad pair gives \(\sum_{\xi\ne0}h^2(1-h)=L\delta\). For \(k\) independent uniform draws before conditioning, summing the Möbius numbers over subspaces of the kernel gives the indicator of trivial kernel by the binary binomial identity. A \(j\)-dimensional constraint contributes \(N^{-j}\) times the character sum \(Z_D\). Conditioning divides by \(P_k\), since every independent tuple has the same number of basis completions.

A zero column forces a zero factor. A coloop splits off a coordinate unit vector and an independent frequency sum \(L-1\). The remaining direct summand cannot acquire another unit vector upon removing all such coordinates. This proves the core recurrence. Adding \(h\) coloops contributes \(m_{j+h}/m_j=2^{jh+\binom h2}\), with the two extra signs cancelling and \(a^h(L-1)^h=1\). Hence the printed \(X_{kj}\) follows. The empty core cancels in the comparison.

**CORRECT — PROVED. Lines 161–181.** The rank-one difference is \(\sum_{\xi\ne0}h^2(1-h^{k-2})\). For \(X=1\), division by \(L\delta/N\) gives the stated weighted average of secant slopes. The integral for \(p\) follows by Taylor’s formula with integral remainder. Its second derivative is nonnegative on \([-1,1]\), so the secant expression is at least \(-p'(1)\). Differentiation gives
\[
M_r(a)=ra-2+(2+(r-2)a)(1-a)^{r-1}.
\]
After division by \(a^3\), the derivative integral has positive weight times \((1-at)^{r-3}\), decreasing in \(a\). The odd degrees gain on restoring \(X\ge1\). At even degrees the geometric sum is between zero and \(k-2\), including at \(h=-1\). This proves \(E_1\).

**CORRECT — PROVED. Lines 183–203.** For the sign-reversing involution, toggling the earliest eligible position preserves the earlier selected list and eligibility there. A survivor is independent. When missing nonzero vectors are appended, a survivor spanning \(U\) remains a survivor because every nonzero vector of \(U\) was already present. The full-list subset expansion summed over spans contained in a flat is zero for every positive-dimensional flat, yielding its Möbius coefficients. This proves both bounds on \(H_{kji}\).

For a projected rank-\(s\) system there are \(k-s\) free draws. Orthogonality gives \(N^s\) times the probability of satisfying the equations. Each pivot has probability \(1/d\) of taking its required value when that value belongs to \(D\). The resulting multiplier is therefore **\((N/d)^s=L^s\)**. During one partial sum each previous value has unconditional mass at most \(1/d\), and imposing earlier success only reduces that mass. The next draw is independent, so a first exit costs at most \(T/d^2\). A union bound over pivots gives \(L^s s(k-s-1)\delta\). The sign is adverse for \(k+j+i\) odd. Dividing by \(L\delta/N\) leaves \(L^{s-1}\), as printed in line 200. After division by \(a^3\) the factor \(a^{k-s-2}(1+a)^{s-1}\) is nondecreasing for every nonzero term. The worst endpoint is \(L=8\).

### Finite calculation

**WRONG — COMPUTED. Lines 207 and `programs/bounds.py:28–31, 49–55, 90–95`.** The code uses `7**(j-i-1)` at \(L=8\) and `(L-1)**(j-i-1)` otherwise. Both undercharge the displayed bound whenever \(s=j-i>1\) and the remaining factors are positive. The submitted and corrected values at seven are respectively
\[
\frac{31199081054}{33442196895}=0.93292558\ldots,\qquad
\frac{1709957538302}{1638667647855}=1.04350478\ldots.
\]
Thus the claimed strict comparison at seven fails for the specified certificate. This is a counterexample to the arithmetic claim.

**CORRECT after repair — COMPUTED.** Use `8**(j-i-1)` and `L**(j-i-1)`, start at eight, update the maximum assertion and regenerate the diagnostics. My independent calculation used inclusion-exclusion for the cores and cleared the common denominator \(7^rJ_r\). In detail,
\[
C_{kj}=\sum_{t=0}^k(-1)^t\binom kt
\sum_{b=0}^t\binom tb {k-t\brack j-b}_2.
\]
Indeed, select \(t\) forbidden coordinates, prescribe \(b\) as unit summands and the others as zero, then choose the remaining space freely. The following is a complete exact certificate for the repaired finite comparison.

```python
from fractions import Fraction as F
from functools import lru_cache
from math import comb as C, prod

def m(j):
    return 2**C(j, 2)

@lru_cache(None)
def gaussian(k, j):
    if not 0 <= j <= k:
        return 0
    return (prod(2**k - 2**i for i in range(j))
            // prod(2**j - 2**i for i in range(j)))

@lru_cache(None)
def core(k, j):
    return sum((-1)**t * C(k, t) *
               sum(C(t, b) * gaussian(k-t, j-b) for b in range(t+1))
               for t in range(k+1))

@lru_cache(None)
def inner(k, j, L):
    return sum(min(C(k, j-s), gaussian(j, s)*m(j-s))
               * L**(s-1) * s * (k-s-1)
               for s in range(1, j+1) if (k-s) % 2)

def ratio(r, L=8):
    N = 2**r
    suffix = [1]*(r+1)
    for b in range(r-1, -1, -1):
        suffix[b] = suffix[b+1]*(N-2**b)
    main = loss = 0
    for k in range(3, r+1):
        scale = C(r, k)*(L-1)**(r-k)
        main += (-1)**(k+1)*(k-2)*scale*suffix[0]
        for j in range(1, k):
            w = N**(k+1-j)*sum(
                C(r-k, h)*m(j+h)*suffix[k+h]
                for h in range(r-k+1))
            if j == 1:
                if k % 2 == 0:
                    loss += scale*(k-2)*(w-suffix[0])
            else:
                loss += scale*w*core(k, j)*inner(k, j, L)
    return F(loss, main)

assert ratio(7) == F(1709957538302, 1638667647855)
values = [ratio(r) for r in range(8, 51)]
assert max(values) == values[0]
assert 717056 <= 10**6 * max(values) < 717057
assert all(x < F(718, 1000) for x in values)
```

Here `suffix[b]` is \(J_r/J_b\), and `w` is \(J_r m_jX_{kj}/N^{j-1}\). Expanding \(-p'(1)\) gives the alternating integer sum used for `main`. A second implementation using successive ratios of the \(X\) summands gave the same rank-seven obstruction.

### Infinite tail

**CORRECT — PROVED. Line 209.** The product lower bound is at least \((1/2)(3/4)(1-1/4)=9/32>1/4\). This implies the Gaussian bound. Before inserting \(1/P_{k+h}\), successive terms of \(X\) have ratio at most \((t-h)2^{h-t-1}/(h+1)\le1/2\). Thus \(X\le8\). For \(j=1\), the first extra term is \(2t/N\) before the \(P\) denominators, and the stated looser estimate follows from this and \(1-P_k\le(2^k-1)/N\).

**WRONG — PROVED. Line 211, “the inside sum in \(E_j\) by \(r^2 7^{j-1}(8/7)^k\)”.** Take \(r=k=51,\ j=49,\ i=3\). The parity is odd, \(s=46\), and \(H_{51,49,3}=\binom{51}3=20825\) since even the Gaussian count alone exceeds this. The term is \(20825\cdot8^{45}\cdot46\cdot4\). Its ratio to the proposed upper bound is
\[
\frac{20825\cdot46\cdot4\cdot7^3}{51^2\,8^6}
=1.92759894\ldots>1.
\]
All the other summands are nonnegative.

**CORRECT after repair — PROVED and COMPUTED. Lines 211–219.** Use the ordinary binomial bound directly with \(L=8\). Dropping the parity restriction gives
\[
\sum_i H_{kji}8^{j-i-1}(j-i)(k-j+i-1)
\le r^2\,8^{j-1}(9/8)^k .
\]
Since \(m_j2^{j(k-j)}=2^{jk}/m_{j+1}\), inserting \(C_{kj}\le4\cdot2^{j(k-j)}\) and \(X\le8\), and summing the binomial in \(k\), bounds the loss divided by \(a^3\) at \(a=1/7\) by
\[
16r(r+1)343(9/14)^r+
32r^2\sum_{j=2}^\infty
\frac{343\,8^{j-1}}{m_{j+1}}
\left(2^{1-j}+\frac9{28}\right)^r .
\]
The first term comes from \(E_1\) using \(k-2\le r\) and the bound on \(X_{k1}-1\). For the other terms the exponential base follows from \(2^{1-j}(1+2^j9/56)\). The successive ratio from \(j=7\) onward is at most \(8/256=1/32\). Double the seventh term to cover that tail. At \(r=51\) the resulting ratio to \(343(r/7-2)\) is \(0.6922253713\ldots\). The following rational check suffices.

```python
r = 51
def term(j):
    return (32*r*r*F(343*8**(j-1), m(j+1))
            * (F(1, 2**(j-1)) + F(9, 28))**r)

upper = (16*r*(r+1)*343*F(9, 14)**r
         + sum(term(j) for j in range(2, 7)) + 2*term(7))
assert upper < F(693, 1000)*343*(F(r, 7)-2)
assert F(52, 51)**2 * F(23, 28) < 1
```

The last inequality controls every term thereafter, since \(23/28\) is the largest base and \(r(r+1)\) grows by a factor at most \(((r+1)/r)^2\). The lower bound for \(343M_r(1/7)\) increases. This closes the infinite range. Together with §§2–3 and monotonicity in \(a\), the corrected comparison proves strict advantage whenever \(T>0\) throughout Theorem A’s stated range.

## 5. Deleting a point or line

**CORRECT — PROVED. Lines 223–233.** The pivot is outside the deleted vector subspace, so quotient projection is injective on it. Each quotient point has \(q\) lifts besides the pivot before deletion. The \(d\) deficits are supported on a point or a line. An ordered projective basis contains at most two of them, giving exactly \(T_0\). An arbitrary contraction has nonloop mass at most \(n-1=QM-d\). Adding weight is monotone.

For integer \(y\), \(y(y-1)\ge0\) and \(|y|\le y^2\). The variance is \(P+d-d^2/M\ge P\). Bernoulli bounds the coefficient in (1) below by \(1-(s-2)p-(s-1)/(M-1)>1/2\), using \(s\ge3,\ d\le q+1,\ M\ge q^{s-1}\) and \(q\ge64(s+1)^2\). Taylor’s quadratic exceeds \(T_0\) by exactly
\[
\binom s2\frac{d-d^2/M}{Q^2M(M-1)}.
\]
Thus \(P\ge s(s-1)d\) suffices. Below that threshold a zero slot would contribute \(q(q-1)>s(s-1)d\). Full size gives the equal-completion property. The first two moments of distinct slots are \(d/M\) and \((d^2-d-P)/(M(M-1))\). For \(P=0\), all deficits are indicators and the quadratic Bonferroni upper bound applies conditionally on the basis.

**CORRECT — PROVED. Lines 235–247.** For \(P>0\) integrality gives \(P\ge2\). Dropping independence after taking absolute values costs at most \(B^k\) in the numerator. Since \(M-[s-1]_q=q^{s-1}\), successive term bounds have ratio at most \(sB/q^s<1/2\), using \(B\le s^2(q+1)\). Twice the cubic term divided by the quadratic loss gives line 244. The derivative of \((d+P)^3/P\) has sign \(2P-d\), so the maximum is at an endpoint. At two the resulting ratio is below \(2(s-2)q^{3-s}/3\), starting at \(2/3\) and decreasing. At \(s(s-1)d\) it is bounded by \(4(s-2)s^4/(3q^{s-2})\), starting at \(108/q\) and decreasing by the stated ratio. This proves the second range of B including \(s=3\) and both deletion sizes.

## 6. Binary multiplicities

**CORRECT — PROVED. Lines 251–263.** The convention \(y_0=0\) gives \(\sum y=d\). The variance is \(P+d-d^2/M\). The density hypothesis implies \(N\ge512r^3\) since \(c\le r-1\), and the coefficient retained from (1) exceeds \(1/2\). For the star the successive probabilities, stopped at zero, are at most \(p\), with deficits bounded by \((2^i-1)/(N-2^i)\). Telescoping gives the displayed bound, including indices after extinction. The pair contribution is at most \(\binom r2d/(M(M-1))\). For \(k=h+2\), use \(\binom r{k}/\binom r2\le r^h\) and \(M-1<N\) to get \(8(2rp)^h\) after normalization. Their sum is below one. The large-\(P\) penalty therefore suffices.

**CORRECT — PROVED. Lines 265–285.** For an independent tuple the sum available outside its span is \(d-[j]_2+\sum_{v\ne0\text{ in span}}(1-y_v)\). Multiplying by the tuple weight and averaging gives the recurrence, including \(E_1=\sum y(1-y)=-P\). In the star, every tuple of nonzero product has its nonzero span in the deleted flat. Backward substitution gives the sign and denominator in line 276. When \(d\ge[l]_2\) the consecutive absolute ratio is at most \(2rd/N\). Otherwise it is at most \((r-l)/((l+1)(2^{r-l}-1))\le1/3\). The sum of later absolute terms is at most half the leading term.

**CORRECT — PROVED. Lines 287–296, (4).** The singleton supports in \(E_2\) cost at most \(2PB\). The pair support on \(H^2\) contributes at least \(T\). Fixing a negative input and summing over the other entry costs at most \(mB\) each for the constant and product parts, the latter by Cauchy–Schwarz on a translate. Both positions cost at most \(4PB\).

For a fixed support in a longer tuple of members of \(H\), record the partial sum immediately before the first exit and the exiting entry. They are distinct by independence. Retaining the other inputs except the first gives at most \((j-1)TB^{j-2}\) choices. An extra negative output costs at most \(mB^{j-1}\) by fixing all but one summand. For each specified negative input the constant costs at most \(mB^{j-1}\). For the product, sum over a different supported position using Cauchy–Schwarz, or use \(\sum_{y<0}y^2\le P\) if the only supported position is that input. The bound per specified negative position is \(2PB^{j-1}\). There are fewer than \(2^j\) supports, giving (4).

**CORRECT — PROVED. Lines 298–304.** The factors of \(J_j\) cancel the consecutive leading denominators of the \(W_j\), leaving at most \(r/4\) from the binomial ratio and \(2/N\) from the remaining denominator. The endpoint comparison of \(W\)'s costs a factor three overall. With \(z=rB/N\le5/256\), the two coefficients of the tail are bounded by
\[
12\left(\frac z{(1-z)^2}+\frac z{1-z}\right)<\tfrac12,\qquad
12\left(\frac{2z}{(1-z)^2}+\frac{5z}{1-z}\right)<2.
\]
The \(P\) coefficient left is positive since \(8rB\le40N/256<(N-2)/2\) in this range. If \(P=T=0\), all weights are zero or one and \(H\cup\{0\}\) is closed under addition. This proves the third range of B.

**COMPUTED — Additional checks.** I evaluated the signed span errors directly for every choice of \(d+1\) missing nonzero points and one doubled point outside them, for every \(1\le c<r\) in ranks three and four. The 210 and 61,425 configurations respectively satisfied \(E_1=-P\), the \(E_2\) lower bound, and, in rank four, the \(E_3\) bound. These checks concern the error inequalities only.

## 7. Small ranks with parallel elements

**CORRECT — PROVED. Lines 308–320.** If \(u\) elements are in nonsingleton classes, there are at most \(\lfloor u/2\rfloor\) such classes. Translation by a fixed repeated vector is injective on singleton vectors. Each translated vector present gives quotient mass at least three, yielding \(A(u)\). A contraction at a repeated element loses at least two units including the pivot, so its mass can be increased to \(W-1\). At a singleton it is \(W\). Applying the first-choice inequality again in rank \(r-1\) gives precisely \(U_{r-2}\sum_i w_i(v-w_i)^{r-2}\). Since imposing a triple can only reduce the maximum, the lower bound on the number of forced contractions has the correct direction.

**CORRECT — COMPUTED. Line 322, `examples.py:67–100, 120–123`.** I checked both recipient increments against every donor increment for \(3\le i\le v\), for the three optimization calls per parameter. Because \(v<2M\), an unprotected donor has a distinct recipient of size at most one. Protecting three units if required leaves \(p\) threes and otherwise entries at most two. The zero-to-one gain exceeds the one-to-two gain since \(2(v-1)^{r-2}>2(v-2)^{r-2}\), so any remaining zero can be filled from a two when feasible. Feasibility gives the stated \(2M-v+p\) ones. I also used a dynamic program with the first slot constrained to be at least three when required, for ranks through six.

I counted the ordered target independently. If the current span has dimension \(k\) and intersection dimension \(t\) with a deleted vector subspace of dimension \(b=r-c\), there are
\[
2^r-2^{k+b-t}
\quad\text{and}\quad
2^{k+b-t}-2^k-2^b+2^t
\]
extensions preserving and increasing \(t\), respectively. These count vectors outside the sum of the two spaces, and vectors in the sum outside their union. Start with one empty tuple at \(t=0\), propagate for \(r\) steps and sum. This includes the one-point targets and avoids high-rank subspace enumeration.

For the parallel bound I maximized over \(2\le u\le n\) and every possible number \(1\le t\le\lfloor u/2\rfloor\) of repeated classes. The three interior ratios are \(223/234,\ 1909/1920,\ 12269/12348\) in the stated order. All nine one-point ratios in ranks 3–11 are below one. The two controls are
\[
\frac{78843731}{78408000}>1\quad(6,2),\qquad
\frac{239163953304314232748869505235763651213253}
{239163908008320380910939681357079072210944}>1\quad(12,11).
\]
Rank two is included in the affine argument. The listed cases cover exactly the fourth range of B.

## 8. Examples, controls and reproducibility

**CORRECT — COMPUTED. Lines 326–328, `examples.py:8–65, 103–124`.** Directly extending subsets by a vector outside the current binary span gave the following unordered counts.

| Rank | Deleted nonzero vectors | Bases |
|---|---|---:|
| 4 | All 455 triples in \(\{1,\ldots,15\}\) | 35 with 312, 420 with 304 |
| 5 | \(\{1,2,3,4,5,6,7\}\) | 21,504 |
| 5 | \(\{1,2,3\}\) | 48,384 |
| 5 | \(\{1,2,3,4,5,6,8\}\) | 21,184 |

For (3) I enumerated subspaces by adjoining vectors, removed zero positions and coordinate units, chose a row basis of each surviving space, and summed over all maps from that row-coordinate space. Including the empty core and its coloop sum gave 312 for \(D=\{0,1,2,3\}\) and 304 for \(D=\{0,1,2,4\}\) in rank four. The core counts for lengths 1–4, listing dimensions from zero through the length, were \((0,0),(0,1,0),(0,1,1,0),(0,1,9,1,0)\).

The alternative frequency calculation in `examples.py:50–65` is valid. A frequency matrix of rank \(j\) occurs once for every relation space containing its row space. Summing their signed weights gives
\[
\sum_{\ell=j}^k {k-j\brack \ell-j}_2
 \frac{(-1)^\ell m_\ell}{N^\ell}
=\frac{(-1)^jm_j}{N^j}\frac{P_k}{P_j}.
\]
Division by \(P_k\) gives the program’s \(1/J_j\) normalization.

**CORRECT — PROVED and COMPUTED. Line 328.** The full span of \(\{1,2,3\}\) in dimension two is obtained by three pairs and one triple, with coefficient \(3-1=2\). For \(D=\{0,1,2,4\}\), the bad ordered pairs are the six ordered pairs of distinct nonzero entries, giving \(6/16=3/8\). For equations \(x_1+x_2+x_3=0\) and \(x_4+x_5+x_6=0\), choose \(x_1,x_2,x_4,x_5\) freely and solve for \(x_3,x_6\). The failures are independent, giving \(1-(5/8)^2=39/64\). The corrected Fourier ratios at \((6,3)\) and \((9,2)\) are approximately \(1.448683\) and \(5.563706\), respectively. The directions of both controls survive the correction.

**CORRECT for reproducibility, WRONG for the Fourier interpretation — COMPUTED.** All seven manifest entries matched. I ran both supplied programs serially with bytecode writes disabled and captured stdout in memory. Each matched the corresponding saved text exactly. In particular the Fourier output reproduces the smaller power in the program. Its agreement with the saved output cannot certify line 200. The diagnostic values and manifest need regeneration after correcting the code and text.

## What failed

1. **WRONG, lines 194–211 as implemented.** The pivot calculation requires \(L^{s-1}\) after normalization. `bounds.py` uses \((L-1)^{s-1}\). The rank-seven ratio exceeds one with the proved estimate. Use §3 there and recalculate ranks 8–50.
2. **WRONG, lines 211–219 as a derivation.** The \(i=3\) example above disproves the inner majorant. Use \(8^{j-1}(9/8)^k\) and the resulting \(9/28\) exponential contribution. The corrected tail is sufficient.
3. **WRONG, line 64 for \(q>2\).** The affine contraction has \(q-1\) representatives per point. Uniformity gives the required equality.
4. **WRONG, line 68 at half size.** The remaining points can span a hyperplane. Handle this equality case explicitly or restrict the sentence to \(c\ge2\).

The first two errors leave a gap in the submitted proof of Theorem A. The replacement estimates above preserve every advertised parameter range.

## What I did not check

I did not run the shell wrapper itself because it creates its temporary directory inside the read-only release. I checked its manifest and compared both program outputs in memory. A request to lower scheduling priority was denied by the environment. The independent computation completed, and I made no further attempt to change priority.

I did not exhaustively optimize arbitrary binary multiplicities, enumerate high-rank sets or nonrepresentable matroids, audit preliminary exploratory code, verify the historical search log in line 332, or formalize the proofs. The finite checks cover the ranges and examples specified above.
