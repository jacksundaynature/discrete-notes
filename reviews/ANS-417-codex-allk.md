# Referee report on REQ-417

**Verdict: Theorem A′ is CORRECT for every integer \(k\ge8\).** The new weights give the stated affine bound for arbitrary numbers of ones, without numerical certificates or low-degree peeling. The equality characterization is also correct.

All requested mathematical steps check out. Below I supply the omitted elementary estimates and explicit positive-coefficient expansions, making the proof independent of `poly.py`.

The Ryser comparison is **CORRECT**, within its stated hypotheses and at the same density. I found no all-density theorem, or certificate-free theorem covering every \(k\ge8\), in the inspected literature. An important qualification is that Tripodo’s scope section explicitly mentions a **separate density-\(16\) result**.

## 1. Scope and integrity

All line references refer to the frozen `NOTE2.md`.

**COMPUTED — integrity:** All 17 files listed in the submitted `SHA256SUMS2` matched their recorded hashes. The frozen note also matched the listed `allk/NOTE2.md`:

```text
5d98f2f88a206965c5a2a54d0184a9fae3b45f3838c3c3fe1ad3111b46f33be4
```

No Lean process was run. Matching the Lean-source and build-log hashes does not independently verify the formalization claims in lines 69–74.

The final verification-output audit completed at **2026-12-24 09:52:47 JST**, read using `TZ=Asia/Tokyo date`.

Throughout this report:

- **PROVED** means a mathematical argument is supplied.
- **COMPUTED** means a finite exact or outward-rounded calculation, with its range stated.
- **HEURISTIC** means an observation not established as a general theorem.

## 2. Item-by-item verdicts

| Location | Verdict | Finding |
|---|---|---|
| Lines 3–5: constants and Theorem A′ | **CORRECT** | The constants agree with the projective-plane determinant rate. The full affine inequality holds. |
| Line 6: combination with the earlier small-\(k\) certificates | **CORRECT** | Combining this proof with the established \(3\le k\le7\) cases gives the budget bound and equality characterization for every \(k\ge3\). Those certificates were not rerun in this review. |
| Line 12: weights, domination, strict decrease | **CORRECT** | Includes the transition between \(k-1\) and \(k\). |
| Lines 13–15: eigenvalue bound | **CORRECT** | Entrywise domination does imply the required operator-norm bound; a direct proof appears below. |
| Line 17: trace inequality | **CORRECT** | The omitted terms are positive weighted rectangles. |
| Lines 18–20: determinant normalization and edge function | **CORRECT** | All signs, factors of two, and allocations over edges are correct. |
| Lines 22–24: diagonal reduction and \(\Phi(k)=0\) | **CORRECT** | Exact algebraic identities. |
| Lines 26–29: \(r>k\) | **CORRECT** | Integer degrees are used in \(r-k\ge1\). The argument works for every \(k\ge2\). |
| Line 31: \(r<k\) formula | **CORRECT** | The expression for \(J_A(r)\) is exact. |
| Line 32: bounds on \(\gamma\) | **CORRECT** | The logarithmic estimate is valid for \(k\ge3\); an elementary justification is supplied below. |
| Line 33: \(r=k-1\) | **CORRECT** | The claimed rational inequality holds for every \(k\ge4\). |
| Lines 34–37: \(1\le r\le k-2\) | **CORRECT** | Monotonicity of \(J_A\), concavity of \(f\), positivity of \(f'(k-2)\), and the endpoint estimate all hold at the stated thresholds. |
| Line 38: polynomial-sign checks | **CORRECT** | Independently reproduced exactly. Explicit expansions are given below. |
| Line 41: off-diagonal expansion | **CORRECT** | Independently expanded symbolically. |
| Line 42: \(b/(4\gamma)\ge2k+1\) | **CORRECT** | Valid for every integer \(k\ge8\). |
| Lines 43–46: three degree cases | **CORRECT** | In particular, the mixed case and the square-root estimate are valid. |
| Lines 48–49: conclusion and equality | **CORRECT** | No peeling or induction is needed. Equality forces projective-plane blocks. |
| Lines 5, 23: choice of \(s\) | **CORRECT** | It produces the useful square in \(\psi'\); no separate peeling margin is required. |
| Lines 52–54: computational wording | **GAP — reporting only** | Equality points must be excluded from strict inequalities, and the tested \(k\)-values must be listed rather than summarized as all \(k\le3000\). See §7. |
| Lines 57–61: Ryser comparison | **CORRECT** | The comparison concerns the same fixed density, and \(n<N\) must remain within Ryser’s domain \(n>k\). |

There is no unresolved gap in the proof of Theorem A′.

## 3. Weighted spectral and trace arguments — PROVED

Write
\[
e=k-1,\qquad N=k^2-k+1,\qquad
\ell=\log(k^2/e).
\]
Then
\[
\gamma=\frac{N/e-\ell}{N^2},\quad
b=\frac1e+2\gamma e,\quad
a=\log e-1-\gamma e^2,
\]
and
\[
2C_k=\log e+\frac{\ell}{N}
     =\log e+\frac1e-\gamma N.
\]

The quadratic \(p(\lambda)=a+b\lambda-\gamma\lambda^2\) interpolates \(\log\lambda\) at \(e\), with multiplicity two, and at \(k^2\). The Hermite remainder gives
\[
\log\lambda-p(\lambda)
=\frac{1}{3\xi^3}(\lambda-e)^2(\lambda-k^2)
\]
for an appropriate positive \(\xi\). Hence
\[
\log\lambda\le p(\lambda)\qquad(0<\lambda\le k^2),
\]
with equality precisely at \(e,k^2\). Also \(\gamma>0\), since
\[
\ell=\log(1+N/e)<N/e.
\]

### 3.1. The new weights

For positive integer \(r\), set
\[
w_r=
\begin{cases}
\sqrt{(k+1)/r},&r<k,\\
k/r,&r\ge k.
\end{cases}
\]
For \(r<k\),
\[
(k+1)r\le(k+1)(k-1)=k^2-1<k^2,
\]
so \(w_r<k/r\). Both branches decrease strictly, and
\[
w_{k-1}>1=w_k.
\]
Thus the sequence decreases strictly across the transition as well.

### 3.2. Eigenvalues

Suppose \(A\) is nonsingular, so every row and column degree is positive. Define
\[
B_{ij}=\sqrt{w_{r_i}}\,A_{ij}\sqrt{w_{c_j}},
\qquad
B^\circ_{ij}=\frac{kA_{ij}}{\sqrt{r_ic_j}}.
\]
Then \(0\le B\le B^\circ\) entrywise.

For any real vector \(v\), Cauchy–Schwarz gives
\[
\begin{aligned}
\|B^\circ v\|_2^2
&=\sum_i\frac{k^2}{r_i}
 \left(\sum_{j:A_{ij}=1}\frac{v_j}{\sqrt{c_j}}\right)^2\\
&\le k^2\sum_i\sum_{j:A_{ij}=1}\frac{v_j^2}{c_j}
=k^2\|v\|_2^2.
\end{aligned}
\]
Equality is attained at \(v_j=\sqrt{c_j}\), because
\[
B^\circ\sqrt c=k\sqrt r,\qquad
\|\sqrt c\|_2^2=\|\sqrt r\|_2^2=t.
\]
Therefore \(\|B^\circ\|_2=k\).

Furthermore,
\[
|Bv|\le B|v|\le B^\circ|v|
\]
coordinatewise, so \(\|B\|_2\le k\). Since \(B\) is nonsingular,
\[
M=BB^T
\]
has every eigenvalue in \((0,k^2]\), as required.

### 3.3. Traces and edge decomposition

Put \(x_i=w_{r_i}\), \(y_j=w_{c_j}\), and \(z_{ij}=x_iy_j\) on the support of \(A\). The trace expansion is
\[
\operatorname{tr}M^2
=\sum_iP_i^2+\sum_jQ_j^2-\sum_{A_{ij}=1}z_{ij}^2
+4\sum_{\text{rectangles }(i,i';j,j')}x_ix_{i'}y_jy_{j'}.
\]
Thus line 17 follows by discarding the final nonnegative sum.

Also,
\[
\log\det M
=2\log|\det A|+\sum_i\log x_i+\sum_j\log y_j.
\]
Apply the spectral majorant and
\[
P_i^2\ge2\tau_{r_i}P_i-\tau_{r_i}^2,\qquad
Q_j^2\ge2\tau_{c_j}Q_j-\tau_{c_j}^2,
\]
where \(\tau_r=rw_r^2\). Distribute the vertex terms over incident edges using
\[
\sum_{A_{ij}=1}\frac1{r_i}
=\sum_{A_{ij}=1}\frac1{c_j}=n.
\]
This gives exactly
\[
2\bigl(\log|\det A|-nC_k-s(t-kn)\bigr)
\le\sum_{A_{ij}=1}G(r_i,c_j),
\]
with
\[
G(r,c)=h(r)+h(c)
+\bigl(b-2\gamma(\tau_r+\tau_c)\bigr)w_rw_c
+\gamma w_r^2w_c^2-2s,
\]
\[
h(r)=\frac{-\log w_r+a/2-C_k+sk+\gamma\tau_r^2}{r}.
\]

## 4. Step 1: diagonal inequalities — PROVED

Let
\[
s=e\left(\gamma+\frac1{2k^2}\right),\qquad
\Phi(r)=rG(r,r).
\]
Writing \(z=w_r^2\), direct simplification yields
\[
\Phi(r)=\frac{rz-k}{e}-\log z+\gamma B(r)-2s(r-k),
\]
\[
B(r)=k+2erz-(2r-1)rz^2.
\]
At \(r=k\), \(z=1\), and \(\Phi(k)=0\).

### 4.1. Degrees \(r>k\)

Set \(v=k/r<1\). Then
\[
\Phi(r)=\psi(r)+\gamma J(r),
\]
where
\[
\psi(r)=\frac{k^2/r-k}{e}+2\log(r/k)-\frac{e(r-k)}{k^2},
\qquad
J(r)=B(r)-2e(r-k).
\]
The derivative is exactly
\[
\psi'(r)=-\frac1e\left(\frac{k}{r}-\frac ek\right)^2.
\]
It vanishes at only one point. Since \(\psi(k)=0\), integration gives \(\psi(r)<0\) for every real \(r>k\).

Independently expanding \(J\) gives
\[
\frac{J(r)}k
=(1-v)\left[(1+v-v^2)
-\frac{2e(1-v)(1+v)}v\right].
\]
For integer \(m=r-k\ge1\),
\[
\frac{1-v}{v}=\frac mk,\qquad
\frac{2em}{k}\ge1 \quad(k\ge2).
\]
The bracket is therefore at most \(-v^2<0\). Hence \(J(r)<0\), proving \(\Phi(r)<0\).

### 4.2. Bounds on \(\gamma\)

Let
\[
x=\frac{k^2}{e}=k+1+\frac1e.
\]
For \(k\ge3\), \(x\ge4\). On \(x\ge4\), the function
\[
\frac{x-1}{2}-\log x
\]
is increasing and positive at \(4\). For example, strict trapezoidal estimation of \(\int_1^2dt/t\) gives \(\log2<3/4\), hence \(\log4<3/2\).

Consequently,
\[
\ell\le\frac{x-1}{2}=\frac{N}{2e},
\]
which proves
\[
\boxed{\frac1{2eN}\le\gamma\le\frac1{eN}.}
\]

### 4.3. Degrees \(r<k\)

Here \(rz=k+1\), and
\[
\Phi(r)=\frac1e-\log\frac{k+1}{r}
+\frac{e(k-r)}{k^2}+\gamma J_A(r),
\]
\[
J_A(r)=-3k-4+\frac{(k+1)^2}{r}+2e(k-r).
\]

For \(r=k-1\),
\[
J_A(k-1)=-3+\frac4e,
\qquad
\log\frac{k+1}{k-1}\ge\frac2k.
\]
Therefore, for \(k\ge4\),
\[
\Phi(k-1)
\le\frac1{ek^2}-\frac{3-4/e}{2eN}<0.
\]
The final strict inequality is equivalent to
\[
k^2(3-4/e)>2N.
\]

For \(1\le r\le k-2\),
\[
J_A'(r)=-\frac{(k+1)^2}{r^2}-2e<0,
\]
and
\[
J_A(k-2)=2k-4+\frac9{k-2}>0.
\]
Using the upper bound on \(\gamma\), obtain \(\Phi(r)\le f(r)\), where
\[
f(r)=\frac1e-\log\frac{k+1}{r}
+\frac{e(k-r)}{k^2}+\frac{J_A(r)}{eN}.
\]
Its derivatives satisfy
\[
f''(r)=-\frac1{r^2}+\frac{2(k+1)^2}{eNr^3}<0
\qquad(k\ge5,\ r\ge1),
\]
and
\[
f'(k-2)=
\frac1{k-2}-\frac e{k^2}
-\frac{(k+1)^2}{eN(k-2)^2}-\frac2N>0
\qquad(k\ge5).
\]
Thus \(f'>0\) throughout \([1,k-2]\), so \(f(r)\le f(k-2)\).

Finally,
\[
\log\frac{k+1}{k-2}\ge\frac6{2k-1}
\]
gives
\[
f(k-2)\le
\frac1e+\frac{2e}{k^2}
+\frac{2k-4+9/(k-2)}{eN}
-\frac6{2k-1}<0
\qquad(k\ge6).
\]

### 4.4. Explicit rational sign proofs

These expansions replace the appeal to `poly.py`.

For the endpoint derivative and endpoint value, define
\[
D_3=k^2(k-2)^2eN,\qquad
D_4=k^2(k-2)e(2k-1)N.
\]
All displayed denominators are positive in the indicated ranges.

| Positive quantity | Numerator | Shift and resulting numerator |
|---|---|---|
| \(k^2(3-4/e)-2N\), denominator \(e\) | \(k^3-3k^2-4k+2\) | \(k=4+x:\ x^3+9x^2+20x+2\) |
| \(eN-2(k+1)^2\) | \(k^3-4k^2-2k-3\) | \(k=5+x:\ x^3+11x^2+33x+12\) |
| \(f'(k-2)\), denominator \(D_3\) | \(k^5-5k^4+8k^3-20k^2+16k-4\) | \(k=5+x:\ x^5+20x^4+158x^3+600x^2+1041x+576\) |
| Negative of the endpoint upper bound, denominator \(D_4\) | \(k^5-5k^4-k^3-23k^2+22k-4\) | \(k=6+x:\ x^5+25x^4+239x^3+1039x^2+1798x+380\) |

Every coefficient is positive, proving the assertions for every real \(k\) above the corresponding threshold.

Thus Step 1 establishes
\[
\boxed{\Phi(k)=0,\qquad \Phi(r)<0\text{ for integer }r\ne k}
\]
for every \(k\ge6\). The final threshold \(k\ge8\) comes from Step 2.

## 5. Step 2 and the choice of \(s\) — PROVED

For \(r<c\), put \(\Delta=w_r-w_c>0\). The vertex terms cancel in the difference, leaving exactly
\[
\begin{aligned}
G(r,c)-\frac{G(r,r)+G(c,c)}2
={}&-\frac b2\Delta^2
+2\gamma\Delta(rw_r^3-cw_c^3)\\
&-\frac\gamma2(w_r^2-w_c^2)^2.
\end{aligned}
\]
It suffices to show
\[
rw_r^3-cw_c^3\le\frac b{4\gamma}\Delta.
\]
Using \(\gamma\le1/(eN)\),
\[
\frac b{4\gamma}
=\frac1{4e\gamma}+\frac e2
\ge\frac{k^2+k-1}{4}\ge2k+1.
\]
The last inequality is equivalent to \(k^2-7k-5\ge0\). At \(k=8+x\), this is
\[
x^2+9x+3>0.
\]

The three cases are:

1. **\(r<c<k\).** Since \(dw_d^3=(k+1)w_d\),
   \[
   rw_r^3-cw_c^3=(k+1)\Delta.
   \]

2. **\(k\le r<c\).** Since \(dw_d^3=kw_d^2\) and \(w_r,w_c\le1\),
   \[
   rw_r^3-cw_c^3=k(w_r+w_c)\Delta\le2k\Delta.
   \]

3. **\(r<k\le c\).** Here
   \[
   rw_r^3-cw_c^3
   =(k+1)\Delta+w_c\bigl(1+k(1-w_c)\bigr).
   \]
   Because \(0<w_c\le1\),
   \[
   w_c\bigl(1+k(1-w_c)\bigr)
   \le k\left(\frac1k+1-w_c\right).
   \]
   Moreover,
   \[
   w_r\ge w_{k-1}\ge1+\frac1k,
   \]
   as follows by squaring:
   \[
   1+\frac2{k-1}-\left(1+\frac1k\right)^2
   =\frac{k+1}{k^2(k-1)}>0.
   \]
   Therefore the last displayed parenthesis is at most \(\Delta\), giving
   \[
   rw_r^3-cw_c^3\le(2k+1)\Delta.
   \]

In fact, the off-diagonal difference is strictly negative: after controlling its first two terms, the final square term remains strictly negative.

Combining both steps,
\[
\boxed{G(r,c)\le0,\quad\text{with equality exactly when }r=c=k.}
\]

The choice
\[
2s=\frac e{k^2}+2e\gamma
\]
is justified by the resulting decomposition of \(\Phi\) and the perfect square in \(\psi'\). It is a sufficient explicit choice. The argument makes no claim that it is unique or optimal.

Since degrees one and two are covered directly, no condition such as \(C_k-s(k-1)>0\) is needed.

## 6. Conclusion and equality — PROVED

The edge inequality proves, for every nonsingular \(A\),
\[
|\det A|\le\exp\bigl(nC_k+s(t-kn)\bigr).
\]
Singular matrices satisfy it automatically. The empty matrix also satisfies it, with equality.

Since \(s>0\), equality in the budget bound
\[
t\le kn,\qquad |\det A|\le e^{nC_k}
\]
requires \(t=kn\) and equality in the affine bound. Then every support edge has endpoint degrees \((k,k)\). All row and column degrees consequently equal \(k\), and \(M=AA^T\).

Equality in the logarithmic majorant forces
\[
\operatorname{spec}(AA^T)\subseteq\{e,k^2\}.
\]
Consider a connected component of the support bipartite graph. Counting edges from each side shows that it has equally many row and column vertices, say \(m\), with square incidence block \(H\).

The Gram matrix \(HH^T\) is irreducible, has row sums \(k^2\), and has simple Perron eigenvalue \(k^2\). Therefore
\[
HH^T=eI+\frac{k^2-e}{m}J=eI+\frac NmJ.
\]
Its diagonal entries equal \(k=e+1\), so \(m=N\), giving
\[
HH^T=eI+J.
\]
Since \(H\) is invertible and has both line sums \(k\),
\[
H^TH=H^{-1}(HH^T)H=eI+J.
\]
Thus \(H\) is the incidence matrix of a projective plane of order \(k-1\).

Conversely, these blocks have determinant magnitude
\[
k(k-1)^{(N-1)/2}=e^{NC_k},
\]
so their direct sums attain equality.

This also characterizes equality in the **full affine inequality**, without initially assuming \(t\le kn\).

Combining the new proof with the previously established small-\(k\) certificates yields the stated budget theorem for every \(k\ge3\). Where no plane exists, equality is impossible at positive order; this alone does not establish a smaller limiting exponential rate.

## 7. Independent computations and broken controls

The independent programs are:

- `verify_ref417.py`, with `verify_ref417.out`.
- `extra_checks.py`, with `extra_checks.out`.

They were written before inspecting the supplied `poly.py` and `check.py`.

The interval implementation uses integer endpoints on \(2^{-180}\mathbb Z\), with outward rounding. Rational square roots are enclosed by integer square roots. Logarithms use range reduction and 100 terms of the positive \(\operatorname{atanh}\) series, with an explicit geometric remainder. Acceptance decisions use integer interval endpoints, not floating-point approximations.

**COMPUTED:**

| Check | Range | Result |
|---|---|---|
| Edge negativity | \(k=8,\ldots,25,40,60\); \(1\le r\le c\le3k+10\), excluding \((k,k)\) | All **61,218** checks strictly negative |
| Off-diagonal reduction | Same \(k\)-values and degree cutoffs, \(r<c\) | All strictly negative |
| Diagonal negativity | \(k=8,\ldots,100,300,1000,3000\); \(1\le r\le4k\), \(r\ne k\) | All **37,192** checks strictly negative |
| Additional low-density checks | \(k=4,5,6,7\); \(1\le r\le c\le3k+10\), excluding \((k,k)\) | All **1,476** edge checks strictly negative |
| Positive equality control | Projective plane over \(\mathbb F_7\), \(k=8,n=57\) | Exact row/column sums \(8\), and \(AA^T=7I+J\) |

The broken controls behaved as required:

- **\(k=3\):** rigorous interval evaluation gives
  \[
  0.01644148121629<G(2,4)<0.0164414812164.
  \]
  Thus the proposed universal edge condition fails there.

- **\(k=4\):** at \((r,c)=(3,4)\),
  \[
  G(3,4)-\frac{G(3,3)+G(4,4)}2>0,
  \]
  with approximate value \(0.000875599760306437\). The diagonal-reduction condition fails even though all sampled \(G\)-values are negative.

- **Lowered rational threshold:** the positive quantity used for the endpoint estimate in line 37 equals \(-11/1050\) at \(k=5\). The threshold \(k\ge6\) cannot simply be lowered in that estimate.

### Reporting corrections to lines 52–54

Line 52 says “\(G<0\)” and “\(\Phi<0\).” These require the exclusions \((r,c)\ne(k,k)\) and \(r\ne k\). Strict negativity of the diagonal-reduction difference requires \(r<c\).

Also, the supplied `check.py` tests selected values
\[
k=3,\ldots,25,\ 40,\ 60,\ 100,\ 300,\ 1000,\ 3000,
\]
with different cutoffs for its two loops. It does not test every \(k\le3000\). Replace that wording with the actual lists and cutoffs.

The numerical value in line 54 is confirmed: over \(1\le r\le12000\), excluding \(r=3000\), the maximum occurs at \(r=2999\), and
\[
3000^3\Phi(2999)\approx-2.65899078844734.
\]

**PROVED:** elementary expansion gives
\[
\Phi(k-1)
=-\frac8{3k^3}
+\frac{3\log k-1}{k^4}
+O\!\left(\frac{\log k}{k^5}\right).
\]
Thus \(k^3\Phi(k-1)\to-8/3\). Identifying this with the asymptotic maximum over all integer \(r\ne k\) would require an additional maximizer argument; that observation is not needed for the theorem.

## 8. Comparison with the earlier \(k=15\) proof

The new proof supersedes the earlier certificate-based extension at \(k=15\).

| Feature | Earlier proof | NOTE2 |
|---|---|---|
| Weights | \(w_r=k/r\) throughout | Smaller weights when \(r<k\) |
| Tangency parameters | Certificate-dependent \(\tau_r\) | Explicit \(\tau_r=rw_r^2\) |
| Low degrees | Degrees one and two peeled | All positive degrees covered directly |
| Scalar proof | Finite interval certificate and tails | Uniform analytic diagonal and comparison arguments |
| Range established | \(k=15\) | Every \(k\ge8\) |

There is no conflict with the earlier obstruction. That obstruction kept the **original weights** and proved that no choices of \(s,\tau_r\) could make all original \(G(r,c)\le0\) for \(r,c\ge2\) at \(k=15\). NOTE2 changes the normalization itself.

**COMPUTED:** the new slope at \(k=15\) is approximately
\[
s_{15}=0.0349771832340138,
\]
whereas the earlier slope was \(69941/2000000=0.0349705\). With the common intercept \(nC_{15}\), the larger new slope gives a stronger bound below \(t=15n\); the earlier slope gives a stronger bound above that budget.

## 9. Literature comparison

The searches were performed on **2026-12-24 JST**. The `literature_search_log.md` records all 20 web queries, the GitHub queries, inspected sources, and retrieval limits.

### 9.1. Tripodo

Tripodo’s Theorem 1 and Corollary 2 establish the unrestricted total-count projective-plane bound and equality characterization for \(3\le k\le14\). The method uses degree normalization, the same Hermite quadratic majorant, trace estimates, tangent decomposition, low-degree cofactor expansion, and finite exact certificates. [Tripodo, theorem and proof](https://hexagonmath.org/pdf/2610.00457v2).

His Section 8 explicitly says the stated method stops at \(14\), excludes density \(15\) and any all-density theorem, and mentions a separate density-\(16\) proof using additional spectral terms and local resource allocation. The current repository README repeats that scope. I did not locate or audit the density-\(16\) companion. [Tripodo, Section 8](https://hexagonmath.org/pdf/2610.00457v2#page=9), [repository scope](https://github.com/jjtripodo-lgtm/sparse-projective-plane-determinants/blob/main/README.md).

Consequently, the common spectral framework has clear prior overlap. The substantive advance in NOTE2 is its changed low-degree normalization and uniform analytic edge proof.

The identifier `2610.00457v2` here is a **Hexagon preprint identifier**.

### 9.2. Iyer

Iyer’s manuscript proves an unrestricted determinant bound
\[
|\det A|\le2^{\,n-t/3}24^{(t-2n)/7},
\]
covering the \(3n\) budget.

Its spectral lemma gives the projective-plane rate for every degree \(d\ge2\), but assumes that **both** row and column sums equal \(d\). It does not state the all-density unrestricted-count conclusion of NOTE2. Its normalization and induction do not supply the new piecewise weights or the uniform edge argument. [Iyer, determinant section and spectral lemma](https://github.com/srijitiyer/sparse-01-permanent-determinant/blob/main/paper/main.tex).

### 9.3. Other inspected sources

| Source | Finding |
|---|---|
| **Semonsen** | Treats fixed row sums through decomposition and linear programming. The projective-plane construction is a lower bound, while his upper estimates leave a gap. I found no matching unrestricted total-count theorem there. [Paper](https://arxiv.org/pdf/2002.02482). |
| **Scheinerman** | Theorem 7.1 treats total \(kn\) ones, with the weaker base \((k^2-1)^{(k-1)/(4k)}k^{1/(2k)}\). Section 9 leaves the optimal exponential rate open. [Paper](https://arxiv.org/pdf/1902.09644). |
| **Araujo–Balogh–Wang** | Their Theorem 3 gives the \(2^{(t-n)/3}\) bound, including the sharp \(2n\)-budget rate. It does not provide the higher-density plane constants. [Paper](https://arxiv.org/pdf/2011.01892). |
| **Li–Lin–Rodman** | The inspected formulation fixes both row and column sums. It does not state the unrestricted-count result. [Paper](https://cklixx.people.wm.edu/llr.pdf). |
| **OEIS A386204** | Counts determinant values with three ones in every row and column; it is not an all-density upper-bound theorem. [Entry](https://oeis.org/A386204/internal). |

Searches in `the-omega-institute/trureturing` and Left to Solve pull requests did not identify a matching theorem. These were bounded searches, not exhaustive inspections.

**Bibliographic conclusion:** I did not find the statement for every \(k\ge15\), or the certificate-free proof for every \(k\ge8\), in the sources inspected. This supports a carefully qualified “not found in the searched literature,” not an unconditional priority claim. Density \(16\) must be acknowledged separately.

Remaining limits:

- Hu–Zuo’s DOI could not be retrieved; their comparison is reported by Tripodo rather than independently verified here.
- Full texts of Fallat 1996, Fallat–van den Driessche 1997, and Gasper–Pfoertner–Sigg were not inspected.
- MathOverflow and the Stack Exchange API were not fetched, following the governing instructions. NOTE2’s account of those searches was not independently verified.

## 10. Ryser comparison — PROVED

Ryser’s original Theorem 3 states, for actual density \(k=t/n\) and
\[
\lambda=\frac{k(k-1)}{n-1},\qquad 0<\lambda<k<n,
\]
that
\[
|\det A|\le k(k-\lambda)^{(n-1)/2},
\]
with equality exactly for the corresponding configurations. The original proof uses a bordered matrix, Hadamard’s inequality, and arithmetic–geometric mean. [Ryser, Theorems 1–3](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/3804ABA3FD4DC86A49C322BA156BD372/S0008414X00036725a.pdf/maximal-determinants-in-combinatorial-investigations.pdf).

Fix an integer \(k\ge2\), put \(q=k-1\), and write \(m=n-1>q\). The logarithm of the ratio of Ryser’s bound to \(e^{nC_k}\) is
\[
F(m)=\log k+\frac m2\log\left(k\left(1-\frac qm\right)\right)-(m+1)C_k.
\]
Direct differentiation gives
\[
F'(m)=
\frac12\log\left(k\left(1-\frac qm\right)\right)
+\frac{q}{2(m-q)}-C_k,
\]
\[
F''(m)=-\frac{q^2}{2m(m-q)^2}<0.
\]
Furthermore,
\[
F(N-1)=0,\qquad
\lim_{m\to\infty}F'(m)=\frac12\log k-C_k>0.
\]

The final strict positivity does not require the existence of a projective plane. Strict concavity of the logarithm gives
\[
2C_k
=\frac1N\log k^2+\frac{N-1}{N}\log(k-1)
<\log\left(\frac{k^2+(N-1)(k-1)}N\right)
=\log k.
\]

Since \(F'\) is strictly decreasing toward a positive limit, it is positive throughout \(m>q\). Therefore
\[
\boxed{
\begin{array}{ll}
n>N:&\text{Ryser’s bound is strictly larger than }e^{nC_k},\\
n=N:&\text{the bounds coincide},\\
k<n<N:&\text{Ryser’s bound is strictly smaller}.
\end{array}}
\]

Thus lines 58–60 are correct. Two qualifications should remain explicit:

1. The comparison uses the **same fixed density \(k\)**. If \(t<kn\), substituting the smaller actual density \(t/n\) into Ryser’s formula is a different comparison.
2. “Does not follow from Ryser” should mean that direct application with the same parameters does not give the new bound. The comparison does not exclude every possible argument using Ryser together with additional ideas.

## 11. Reproducibility and disposition

Run, sequentially:

```sh
python3 verify_ref417.py
python3 extra_checks.py
```

SymPy 1.14.0 was used for exact symbolic identities; the interval arithmetic uses Python’s standard library.

Program hashes:

```text
verify_ref417.py
2ef46f78007dfe87d6d8a57485bfe9e408aa436f7004bb1bc63ba936a3a3b921

extra_checks.py
629fe92cac8a8ea8ce86096ee29816c5b8e3696d752d9c51f9da779ff43f9ee5
```

**Final disposition: ACCEPT the mathematical proof of Theorem A′ and its equality characterization.** Correct the finite-range wording in lines 52–54, retain the same-density qualification in the Ryser comparison, and acknowledge Tripodo’s separate density-\(16\) result. The claim for every \(k\ge8\) is established analytically; the interval computations are independent controls, not proof premises.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a draft of the proof for all k ≥ 8 (`NOTE2.md`, not included). Theorem A′ of the draft is Theorem 1 of [AMR-2026-022](../papers/sparse-determinants/paper.md). The programs written for the review are not included. Names of internal folders and files and links to files on the reviewer's machine were removed or replaced; nothing else was changed. SHA-256 of the original report: `1ff88c7e1ed8bc6a01af58c91c892fd13af80162c7143f4389817e97502383ca`.
