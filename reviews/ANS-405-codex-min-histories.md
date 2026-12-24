**Referee report on REQ-405 — minimum matching coalescent histories**

**Overall verdict: CORRECT after minor, repairable omissions.** The stated bounds
\[
cN^{3/5}(\log N)^{-2/5}
\le N\log4-\log h^-_{N+1}
\le KN^{3/5}
\]
and the limiting growth rate \(4\) follow from the argument. The main missing details are an explicit justification of the constant choices, the allowance range needed in Section 5, and a proof that the computational pruning is exhaustive. These are supplied below.

**COMPUTED:** An independent implementation reproduces every entry of `min.txt` through 46 leaves. Unpruned enumeration through 15 leaves agrees with it.

**UNRESOLVED:** I do not prove removal of the logarithmic factor or the proposed shape characterization for all sizes.

Line references below refer to the frozen `NOTE.md`. Within the restricted research folder, I read only `NOTE.md` and `min.txt`. The frozen snapshot contains neither the cited `code/` directory nor the original programs. The computational implementations below were written independently from the definitions. The proof review was a rederivation after reading the note, rather than a blind review.

**1. Step-by-step verdicts.** The following distinguishes mathematical conclusions from computational and bibliographic claims.

| Lines | Item | Verdict |
|---|---|---|
| 9–12 | Internal-tree model and recurrence (1) | **CORRECT.** Identifying an internal vertex with its incoming edge gives the usual history model. |
| 13–14 | Normalization, monotonicity, inequality (2) | **CORRECT.** Minimizing the children separately gives a lower bound. Equality is not asserted and generally cannot be assumed. |
| 22–23 | Chain formula and recurrence (3) | **CORRECT.** |
| 25–27 | Ratio identity and product lower bound (F1) | **CORRECT.** Explicit absolute constants are supplied below. |
| 28–30 | Linear-extension reduction (4) | **CORRECT.** Fix one extension and inject weakly increasing sequences into valid maps. Do not multiply by the number of extensions. |
| 32–37 | Lemma 1 | **CORRECT.** The sign split before multiplication is legitimate. |
| 41–42 | Thresholds and (5) | **CORRECT.** Take \(n_0\) integral. The ceilings cause no rounding gap. |
| 43–45 | Bounds for \(e(n)\) and \(D(n)\) | **CORRECT**, with details omitted. The explicit choice \(n_0=20000\) works. |
| 46–48 | Definition of \(v\), monotonicity, (V1) | **CORRECT.** Take \(C_0\) integral so that the chain argument is integral. |
| 49–51 | (V2), including threshold steps | **CORRECT.** The sum contains an additional positive term beyond the chain recurrence. |
| 53–56 | Proposition 2, initial cases | **CORRECT.** The order \(n_0\to Q\to C_0\) is consistent. |
| 57–64 | Reduction (6) and comparison (7) | **CORRECT.** The assumed positive range ensures every denominator in the ratio comparison is nonzero. |
| 65–66 | Small \(a\) and large \(\kappa\) cases | **CORRECT.** |
| 67–70 | Product comparison for \(1\le\kappa\le6a\) | **CORRECT.** Floors need accounting. A simpler rational argument replaces the decimal constants. |
| 74–79 | Proposition 3 | **CORRECT.** Choosing \(K\) after \(C_0\) closes the induction uniformly. |
| 81–82 | Explanation of the exponent | **HEURISTIC interpretation**, consistent with the proof. |
| 86–89 | Geometric-sum estimate for the construction | **GAP, repaired:** explicitly require \(\ell\ge6\) and \(d+1\le\ell/2\). These hold for the eventual parameter choice. |
| 89–91 | Chain upper bound and deficit estimate | **CORRECT** in the preceding range. The constant \(c_4=\log\sqrt\pi\) is correct. |
| 92–93 | Choice of \(d\), including \(\log\log N\) cancellation | **CORRECT.** The cancellation is written explicitly below. |
| 97–98 | Minima through 46 leaves | **COMPUTED: independently reproduced.** The pruning claim has a documentation **GAP** in the frozen note; the exhaustive pruning proof is supplied below. |
| 99–100 | Recorded minimizer shapes | **COMPUTED: independently reproduced** for one witness at every size \(4\le m\le46\). This proves neither uniqueness nor the conjecture for all sizes. |
| 101–104 | Original testing claims | Original scripts unavailable. Independent tests of the mathematical inequalities pass, with failing controls described below. |
| 108–109 | Logarithmic improvement and shape conjecture | **OPEN.** |
| 113–116 | Maximum-side attribution and ratio consequence | **CORRECT** as an attribution and as a consequence of the cited maximum theorem. That theorem was not independently refereed here. |
| 117–118 | Negative prior-art searches | **GAP as a novelty certificate.** Several sources could be inspected only partially, and direct DataCite/OEIS searches were unavailable. |

No substantive **WRONG** mathematical claim was found.

**2. PROVED: the elementary bounds and Lemma 1.** Write \(u\) for the allowance variable in this discussion.

For the chain,
\[
C(n,u)=\frac{u}{2n+u}\binom{2n+u}{n},
\qquad b(n,u)=4^{-n}C(n,u).
\]
Direct division gives
\[
\frac{b(i,u)}{b(i-1,u)}
=\frac{(2i+u-1)(2i+u-2)}{4i(i+u)}
=R_i(u)\left(1-\frac1{2i+u}\right)
        \left(1-\frac2{2i+u}\right),
\]
where
\[
R_i(u)=1+\frac{u^2}{4i(i+u)}.
\]
The stated lower estimate follows equivalently by subtracting \(R_i\):
\[
\rho_i(u)=R_i(u)-\frac{6i+3u-2}{4i(i+u)}
\ge R_i(u)-\frac3{2i}.
\]

Here are explicit constants for the product estimate. The product of the two correction factors is minimized at \(u=1\), and
\[
\prod_{i=1}^{e}
\left(1-\frac1{2i+1}\right)
\left(1-\frac2{2i+1}\right)
=
\frac{4^e}{(2e+1)^2\binom{2e}{e}}.
\]
Using \(\binom{2e}{e}/4^e\le(e+1)^{-1/2}\), this is at least
\[
\frac1{4(e+1)^{3/2}}.
\]
Thus \(c_1=1/4\) is valid in (F1). Also
\[
b(e,1)=\frac{\operatorname{Cat}(e)}{4^e}
\ge\frac1{2(e+1)^{3/2}},
\]
so \(c_2=1/2\) is valid in (V1). These elementary central-binomial estimates follow by induction from the ratio \((2e+1)/(2e+2)\).

For (4), fix a linear extension \(v_1,\ldots,v_n\), with ancestors preceding descendants. Assigning the \(m\) common allowed ancestors according to any weakly increasing sequence
\[
1\le x_1\le\cdots\le x_n\le m
\]
produces a valid map. This is an injection from a set of size \(\binom{m+n-1}{n}\). Consequently,
\[
\mu(n,m)\ge
\frac{\binom{m+n-1}{n}}{4^n}
\ge\frac{m^n}{n!4^n}
\ge\left(\frac{m}{2(n+1)}\right)^n.
\]
The last inequality is the arithmetic–geometric mean bound
\(n!\le((n+1)/2)^n\).

For Lemma 1, the \(k=1\) case is immediate. Otherwise put \(n_1=n-s\) and \(x=k/(n_1+k)\). Direct division gives
\[
\frac{b(n_1,k)}{2b(n_1,k-1)}
=
1+\frac{2n_1+k-k^2}{2(n_1+k)(k-1)}
\ge1-\frac x2.
\]
For \(n_1<i\le n\),
\[
\rho_i(k)\ge1+\frac{x^2}{16}-\frac3n=1+y,
\qquad y\ge-\frac12.
\]
Bernoulli’s inequality gives
\[
b(n,k)\ge(1+sy)b(n_1,k).
\]
If \(1+sy<0\), the claimed right-hand side is negative. Otherwise multiplication by the positive lower estimate above is valid, and
\[
(1+sy)(1-x/2)
\ge1-\frac x2+\frac{sx^2}{32}-\frac{3s}{n}
\ge1-\frac2s-\frac{3s}{n}.
\]
The last step uses
\(\min_x(sx^2/32-x/2)=-2/s\). This proves the lemma.

**3. PROVED: thresholds, (V2), and the constant order.** The note’s constant selection is not circular. An explicit sufficient sequence is
\[
n_0=20000,\qquad
A=2n_0,\qquad
Q=64A^{3/2}=512000000,
\]
followed by an integral
\[
C_0\ge8Qn_0.
\]
Finally choose \(K\) as described below.

Let \(r=2^{1/3}>5/4\), so \(n_j=\lceil Ar^{2j}\rceil\). For integer \(n\),
\[
n_j\le n\quad\Longleftrightarrow\quad Ar^{2j}\le n.
\]
Hence (5) follows directly by taking the floor of
\((3/2)\log_2(n/A)\), with \(j(n)=0\) below the first threshold.

The threshold losses satisfy
\[
\sum_{n_j\le n}\sqrt{n_j}\le6\sqrt n.
\]
Indeed, the unrounded square roots form a geometric progression, and the ceiling errors are absorbed by the displayed constant. Since every trim satisfies \(s_j\le\sqrt{n_j}\),
\[
e(n)\ge n-1-6\sqrt n\ge0.9n
\]
for \(n>A\); the initial range is immediate. At a threshold the pre-trim size \(p=n'\) likewise satisfies \(p\ge0.9n_j\).

For the multiplicative loss, write
\[
\varepsilon_j=\frac2{s_j}+\frac{3s_j}{p_j}.
\]
The preceding size bound gives
\[
\varepsilon_j\le\frac8{\sqrt{n_j}},
\qquad
\sum_{j\ge1}\varepsilon_j
\le\frac8{\sqrt A(r-1)}
<\frac{32}{\sqrt A}=0.16.
\]
Thus all loss factors are positive and
\[
D(n)=\prod_{n_j\le n}(1-\varepsilon_j)
\ge1-\sum_j\varepsilon_j>0.84>\frac12.
\]
This supplies the omitted uniform justification at lines 44–45.

Using \(e(n)+1\le n\), (5), and \(c_2=1/2\), the chosen \(Q\) gives, whenever \(v(n,m)>0\),
\[
v(n,m)\ge\frac{Q}{8A^{3/2}}=8.
\]
In particular, (V1) holds.

For (V2), put \(e=e(n-1)\), \(j=j(n-1)\), \(M=C_0+j\), and \(k=m-M>0\). The left side is exactly
\[
QD(n-1)2^j\left[
b(e+1,k)+\frac14b(e,1)
\right].
\]
The extra term comes from the index \(1\), whereas the chain recurrence begins at \(2\). At an ordinary step, the first term is already \(v(n,m)\). At a threshold, Lemma 1 gives
\[
b(e+1,k)\ge
2(1-\varepsilon_j)b(e+1-s,k-1),
\]
which is precisely the required comparison. If \(k\le0\), the target is zero.

For the initial cases of Proposition 2,
\[
v(n,m)\le Q\frac{m^{n-1}}{(n-1)!4^{n-1}}
\le\frac{m^n}{n!4^n}
\]
once \(m\ge4Qn\). The choice \(C_0\ge8Qn_0\) ensures this throughout \(n_0\le n\le2n_0\).

For the induction step, assume \(a\ge1\), \(a\le b\), and
\(i>C_0+j(a+b)\). Every intervening \(v(\ell,i)\) is positive. Lemma 1 at threshold steps, and the exact ratio at ordinary steps, give
\[
v(a+b,i)\le R^a v(b,i),
\qquad
R=1+\frac{\kappa^2}{4E(E+\kappa)},
\quad E=\frac{5b}{6},
\quad \kappa=i-C_0-j(b).
\]
Thus (6) follows if \(\mu(a,i)\ge R^a\).

The small-\(a\) and large-\(\kappa\) arguments at lines 65–66 establish this directly from (4). In the remaining case \(a\ge n_0\), \(1\le\kappa\le6a\), the chosen \(Q\) makes the prefactor at lines 67–68 at least \(1\), so
\[
\mu(a,i)\ge
\prod_{q\le\lfloor0.9a\rfloor}R_q(\kappa).
\]

The following exact argument can replace the decimal estimates at lines 69–70. Set \(E'=5a/6\) and
\[
x(y)=\frac{\kappa^2}{4y(y+\kappa)},\qquad
g(y)=\log(1+x(y)).
\]
Then
\[
x(E')\le\frac{324}{205}<2.
\]
For \(y\le E'/4\), \(x(y)\ge4x(E')\), and
\[
1+4x(E')\ge(1+x(E'))^2.
\]
Therefore \(g(y)\ge2g(E')\). Accounting for integer floors,
\[
\begin{aligned}
\sum_{q\le\lfloor0.9a\rfloor}g(q)
&\ge
\left(\lfloor E'\rfloor+\lfloor E'/4\rfloor\right)g(E')\\
&\ge\left(\frac{25a}{24}-2\right)g(E')
\ge a\,g(E')
\ge a\log R,
\end{aligned}
\]
where \(a\ge48\) suffices. This completes Proposition 2 without numerical logarithm estimates.

**4. PROVED: the universal lower bound and growth rate.** Outside the active strip
\[
m\le C_0+j(n)
\]
—or \(m\le C_0\) when \(n<n_0\)—Proposition 2 gives \(\mu(n,m)\ge4\).

Inside that strip, (5) gives
\[
n^{3/5}2^{-2m/5}\ge2^{-2C_0/5}.
\]
Thus, for example,
\[
K=6\cdot2^{2C_0/5}
\]
ensures that
\[
s=Kn^{3/5}2^{-2m/5}\ge6.
\]
This is an existence proof; the constants are intentionally very loose.

Induct on \(n\). The base \(n=1\) follows from
\(\mu(1,m)=m/4\). In (2), retain only the term \(j=m\).

If one child is empty,
\[
\mu(n,m)\ge
\exp(-2^{-2/5}s)
\ge4e^{-s},
\]
because \(6(1-2^{-2/5})>\log4\).

If both children are nonempty,
\[
a^{3/5}+b^{3/5}
\le2^{2/5}(a+b)^{3/5}
\le2^{2/5}n^{3/5},
\]
and the two factors supplied by induction yield
\(\mu(n,m)\ge4e^{-s}\). This proves Proposition 3.

Consequently,
\[
h^-_{N+1}\ge4^{N+1}e^{-KN^{3/5}}.
\]
On the other hand, the caterpillar gives
\[
h^-_{N+1}\le\operatorname{Cat}(N)\le4^N.
\]
Dividing logarithms by \(N+1\) and taking limits proves
\[
\boxed{\displaystyle\lim_{m\to\infty}(h^-_m)^{1/m}=4.}
\]

**5. PROVED: repair of Section 5 and the logarithmic cancellation.** The omitted applicability condition is
\[
\boxed{\ell\ge6,\qquad d+1\le\ell/2.}
\]
It ensures that every allowance needed while expanding the crown lies in the range used for the chain-ratio estimate. The eventual choice of \(d\) and \(\ell\) satisfies it for all sufficiently large \(N\).

Let \(L=2^d\), and distribute
\[
N-(L-1)
\]
vertices among the \(L\) terminal chains, with lengths
\(\ell_i\in\{\ell,\ell+1\}\). The ratio argument then gives
\[
h(T_d)\le
(9/5)^{L-1}\prod_{i=1}^{L}C(\ell_i,d+1).
\]
The constant \(9/5\) is the geometric-series factor
\((1-4/9)^{-1}\).

For every positive \(\ell,k\),
\[
C(\ell,k)\le
\frac{k\,2^k\,4^\ell}{2\sqrt\pi\,\ell^{3/2}}.
\]
Indeed,
\[
\binom{2\ell+k}{\ell}\le2^k\binom{2\ell}{\ell},
\qquad
2\ell+k\ge2\ell,
\]
and the central-binomial bound finishes the estimate.

It follows that
\[
N\log4-\log h(T_d)
\ge
L\left[
\frac32\log\ell-\log L-\log(d+1)+\log\sqrt\pi
\right].
\]
This agrees with lines 90–91; the omitted crown contribution is nonnegative.

Choose
\[
L=2^{\lfloor\log_2(\delta N^{3/5}(\log N)^{-2/5})\rfloor}
=\theta\delta N^{3/5}(\log N)^{-2/5},
\qquad \tfrac12<\theta\le1.
\]
Uniformly in this rounding factor,
\[
\begin{aligned}
\log\ell
&=\frac25\log N+\frac25\log\log N
-\log\delta-\log\theta+o(1),\\
\log L
&=\frac35\log N-\frac25\log\log N
+\log\delta+\log\theta,\\
\log(d+1)
&=\log\log N+\log\!\left(\frac{3}{5\log2}\right)+o(1).
\end{aligned}
\]
The bracket therefore equals
\[
\frac52\log(1/\delta)
-\frac52\log\theta
+\log\sqrt\pi
-\log\!\left(\frac{3}{5\log2}\right)
+o(1).
\]
Both cancellations are exact:
\[
\frac32\frac25-\frac35=0,
\qquad
\frac32\frac25+\frac25-1=0.
\]
For a sufficiently small fixed \(\delta>0\), the bracket is uniformly positive. Hence
\[
N\log4-\log h^-_{N+1}
\ge cN^{3/5}(\log N)^{-2/5}.
\]
Together with Section 4, this proves the stated theorem.

**6. PROVED: why finite-profile pruning is exhaustive.** Fix a target maximum of \(M\) internal vertices. For a subtree \(S\) with \(n\) internal vertices, retain the profile
\[
P_S=\bigl(B_S(1),\ldots,B_S(M-n+1)\bigr).
\]
If another subtree \(R\) of the same size satisfies
\[
B_R(k)\le B_S(k)\qquad(1\le k\le M-n+1),
\]
then \(S\) may be discarded in a minimization search.

To prove this, place \(S\) in any tree with at most \(M\) internal vertices. There are at most \(M-n\) vertices outside \(S\), so its root allowance is at most \(M-n+1\). The recurrence uses only sums and products of nonnegative counts. Replacing \(S\) by \(R\) therefore cannot increase the root count.

The finite horizon is also sufficient during profile construction. For a parent of size \(n=1+a+b\), the largest child allowance required is
\[
M-n+2\le M-a+1,\qquad M-n+2\le M-b+1,
\]
so both child profiles contain every required coordinate.

Generating every unordered split, combining every retained pair, and keeping every undominated profile is therefore exhaustive. Equal profiles may share one representative.

**Important limitation:** pruning by the scalar \(B_S(1)\) alone is invalid. My deliberately broken implementation, retaining only the lexicographically smallest profile at each size, first disagrees at 13 leaves:
\[
\text{broken value}=34556,\qquad
\text{true minimum}=34132.
\]
This also illustrates why inequality (2) must not be treated as an exact scalar recurrence.

**7. COMPUTED: independent minima and shape checks.** The exact search used \(M=45\) internal vertices. A separate enumeration retained every unordered shape through 15 leaves, including 983 shapes at 13 leaves and 4850 at 15 leaves. All minima agreed with the pruned search. Counts were also checked directly in the depth-label formulation for every shape through 10 leaves.

All 44 entries supplied in `min.txt`, covering 3–46 leaves, agree with the independent computation:

| Leaves | Minimum | Leaves | Minimum |
|---:|---:|---:|---:|
| 2 | 1 | 25 | 34247740800 |
| 3 | 2 | 26 | 111769862400 |
| 4 | 4 | 27 | 364983830400 |
| 5 | 10 | 28 | 1191852558400 |
| 6 | 25 | 29 | 3908200392320 |
| 7 | 65 | 30 | 12815368980736 |
| 8 | 169 | 31 | 42045609191936 |
| 9 | 481 | 32 | 137946340443136 |
| 10 | 1369 | 33 | 461131945700352 |
| 11 | 3922 | 34 | 1541488311051264 |
| 12 | 11236 | 35 | 5154148595874816 |
| 13 | 34132 | 36 | 17233505799496704 |
| 14 | 103684 | 37 | 57718946544216192 |
| 15 | 315560 | 38 | 193313933272438416 |
| 16 | 960400 | 39 | 647593684757561268 |
| 17 | 3045840 | 40 | 2169412072056101889 |
| 18 | 9659664 | 41 | 7387764630501596814 |
| 19 | 30657312 | 42 | 25158459722205767364 |
| 20 | 97298496 | 43 | 85684500688291118064 |
| 21 | 312018048 | 44 | 291823654518944691264 |
| 22 | 1000583424 | 45 | 994686400958646337920 |
| 23 | 3240382080 | 46 | 3390407257708558137600 |
| 24 | 10493953600 |  |  |

At each size \(4\le m\le46\), the selected minimizer has:

- a two-child root in the internal tree;
- no unary vertex above a branching vertex;
- child subtree sizes differing by at most one at every branching vertex.

These are exact checks on selected witnesses, not on every minimizing shape. As a contrasting control, the independently enumerated seven-leaf maximizer has 138 histories and violates the terminal-chain shape property.

**8. COMPUTED: inequality tests and broken controls.** The tests below all completed successfully. Exact tests used integers or rational arithmetic.

| Test | Range | Cases |
|---|---|---:|
| (F1) ratio identity | \(1\le n\le100,\ 1\le k\le80\) | 8000 |
| Chain recurrence | Same range | 8000 |
| Lemma 1 | \(6\le n\le120,\ 1\le s\le\lfloor n/2\rfloor,\ 1\le k\le60\) | 215640 |
| Binomial/factorial steps in (4) | \(1\le n,m\le60\) | 3600 |
| Product comparison underlying lines 68–70 | \(100\le a\le300\), seven sampled \(\kappa\)-values from \(1\) to \(6a\) | 1407 |
| Large-\(\kappa\) estimate | \(14\le a\le100\), \(\kappa\in\{6a,6a+1,10a,100a\}\) | 348 |
| Crown geometric bound | \(1\le d\le6\), four valid chain-length choices per depth | 24 |

Broken controls were detected as follows:

| Mutation | Detected failure |
|---|---|
| Shift the (F1) numerator factors by one | \(n=k=1\): actual ratio \(1/4\), mutated ratio \(3/4\) |
| Remove both losses from Lemma 1 | \(n=25,s=4,k=4\), where the original coefficient is positive |
| Replace \(R^a\) by \(R^{2a}\) in the product comparison | \(a=100,\kappa=300\) |
| Replace the large-\(\kappa\) comparison by \(1+\kappa/a\) | \(a=14,\kappa=84\) |
| Drop the crown geometric factor altogether | \(d=2,\ell=12\) |
| Retain only one scalar-selected subtree profile | 13 leaves: \(34556\ne34132\) |

For the large-parameter comparison function, floating-point tests used \(n_0=20000\), \(Q=512000000\), and 24 size samples through \(64n_0=1280000\), including every threshold and its neighboring integers. The seven thresholds were
\[
63497,\ 100794,\ 160000,\ 253985,\ 403175,\ 640000,\ 1015937.
\]

The sampled checks found:

- minimum \(e(n)/n=0.99395\);
- minimum \(D(n)\approx0.9252549282\);
- minimum first-positive \(v(n,m)\approx16.86019\);
- 49 passing threshold tests of (V2);
- 1250 passing product tests \(v(a,i)v(b,i)\ge v(a+b,i)\).

Removing \(D\) makes the full (V2) inequality fail at \(n=63497\), with old shifted allowance \(k=251\). A separate 60-digit calculation, including the extra \(b(e,1)/4\) term, gives
\[
\log\frac{\text{left side}}{\text{right side}}
=-0.0029432971378537095859992646992013436\ldots.
\]
Reducing \(Q\) by a factor \(10^6\) also makes the product comparison fail.

The large-parameter calculations are **numerical evidence**, not substitutes for the uniform proofs above.

Reproducibility files in the assigned working folder are `audit_minima.py`, `minima_results.json`, `audit_inequalities.py`, and `inequality_results.json`. Both programs exited successfully with assertions enabled. No answer file was written.

**9. UNRESOLVED: removing the logarithmic factor and proving the shape conjecture.** Neither question follows from the established theorem.

For logarithmic removal, the term \(-\log(d+1)\) cannot be discarded. If one instead takes
\[
2^d\asymp N^{3/5},
\]
the Section 5 bracket becomes
\[
-\log\log N+O(1),
\]
so that argument ceases to provide a positive deficit. The factor \((\log N)^{-2/5}\) precisely compensates for this loss. Removing it requires a stronger construction or another argument.

**HEURISTIC:** optimizing the displayed complete-crown/terminal-chain construction naturally suggests the scale
\(N^{3/5}(\log N)^{-2/5}\). This does not establish that scale for the global minimum, nor disprove a larger deficit.

For the shape conjecture, the finite evidence is strong but remains finite. Proposition 2 compares trees with an auxiliary lower bound; it does not compare the actual history counts of competing shapes. A proof would need an exchange or rearrangement principle that remains valid in the allowance contexts imposed by the ancestors. The failure of scalar pruning shows why a comparison at allowance \(1\) alone is insufficient.

**10. Prior-art audit and its limits.** Searches and source inspection were performed on **2026-12-24 JST**; the last recorded audit time was **09:33:47 JST**, read using the required `date` command.

- **Rosenberg (2007).** The recurrence, extended histories, caterpillar formula, bicaterpillar comparison, and small-tree enumerations are established prior work. In particular, the small minima through nine leaves should not be presented as new. The paper also supplies the older universal lower bound \(2^{m-2}\). [Counting Coalescent Histories](https://rosenberglab.stanford.edu/papers/Rosenberg2007-JCB.pdf)

- **Disanto–Rosenberg, arXiv:1503.03560.** The published PDF was inspected. Its Corollary 2 and proof use balanced bicaterpillars to upper-bound \(h^-_m\), while lodgepoles lower-bound \(h^+_m\). This is not a proof that bicaterpillars globally minimize histories, and it does not establish the present universal growth-rate lower bound. [Coalescent Histories for Lodgepole Species Trees](https://rosenberglab.stanford.edu/papers/DisantoRosenberg2015-JCompBiol.pdf)

- **Alimpiev–Rosenberg, arXiv:2103.13464.** The accessible abstract concerns nonmatching \(p\)-pseudocaterpillar gene trees and caterpillar species trees, including maximization within that setting. It is not the global matching minimum problem. Full-text exclusion was not established here. [arXiv record](https://arxiv.org/abs/2103.13464)

- **Mind37 repository.** I read the README and complete Markdown paper source, blob `17001e9d10d96c06830a431d870e34296ebe2541`. The paper establishes maximum asymptotics, maximum stability, and maxima through 40 leaves. Its minimization discussion concerns a hook product, not the minimum number of histories. I found no theorem resolving the present minimum problem in that paper. [Paper source](https://github.com/Mind37/matching-coalescent-histories/blob/main/paper/matching-histories.md)

- **Transfer systems, arXiv:2609.32009.** Accessible abstract records confirm the bounded order-preserving-function bijection and recurrences for tree families. Direct full-text retrieval failed, so I cannot certify absence of a minimum theorem from the full paper. [Transfer systems on trees and opposite posets](https://arxiv.org/abs/2609.32009)

- **DataCite.** Direct requests for a title search and the supplied Zenodo DOI metadata failed. The repository declares archive DOI `10.5281/zenodo.25130018`, but an independent negative DataCite search was not completed.

- **OEIS.** Direct sequence search failed. The public OEIS data mirror confirms that A306422 is the **maximum** sequence; A306402 counts completely symmetric trees. Exact-term web searches did not identify a minimum entry. A GitHub code search returned zero even for the known-positive word “coalescent,” so I rejected that search as uninformative. No exhaustive OEIS absence claim is justified. [A306422 source](https://github.com/oeis/oeisdata/blob/main/seq/A306/A306422.seq), [A306402 source](https://github.com/oeis/oeisdata/blob/main/seq/A306/A306402.seq)

- **Other public submissions.** GitHub issue/PR searches for the exact phrase “coalescent histories” in `the-omega-institute/trureturing`, and a PR search for “coalescent” in `lefttosolve-bio/left-to-solve-biology`, returned zero matches. These are limited keyword searches, not a comprehensive novelty certificate.

Related papers on **compact histories** or **ancestral configurations** count different objects; their extremal results cannot be transferred automatically to ordinary histories. [Compact-history study](https://rosenberglab.stanford.edu/papers/DisantoRosenberg2019-JMathBiol.pdf)

Taking Parker’s maximum theorem as given, the ratio statement at lines 115–116 is correct. In fact, because \(m^{3/5}=o(m/\log m)\), the present bound preserves the more detailed expansion:
\[
\log\frac{h^+_m}{h^-_m}
=
m\log m-m\log\log m-(1+c+\log4)m
+\frac{m\log\log m}{\log m}
+O\!\left(\frac{m}{\log m}\right).
\]
This is a consequence conditional on that cited maximum theorem, rather than an independent verification of it.

The mathematical theorem is supported by the repaired proof. Novelty remains provisional because the full transfer-systems paper and the direct DataCite/OEIS searches could not be fully checked.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about an earlier note (`NOTE.md`, not included), written before the text of [AMR-2026-025](../papers/min-coalescent-histories/paper.md). The result is an earlier, weaker form of Theorem 2 of the paper: its upper bound K·N^(3/5) lacks the logarithmic factor. The proof of that bound was replaced later (Section 3 of the paper; see ANS-444). The construction for the other bound is in Section 4, and the proof that pruning loses no minimum in Section 5, both with the repairs of the report. The programs written for the review are not included. Names of internal folders and files and links to files on the reviewer's machine were removed or replaced; nothing else was changed. SHA-256 of the original report: `8f6474f213045abb5b1829eb3e893a030888d7af1ac299058e90581048471175`.
