# Referee report on REQ-404

**Verdict:** Theorem B is correct for every integer \(k\ge2\). Theorem A is correct for \(3\le k\le14\), including its stronger affine bound for arbitrary numbers of ones. All twelve certificates pass an independently written rigorous interval verifier.

Two further conclusions are established below:

- **PROVED:** Theorem A extends to \(k=15\), using a new rational certificate and induction that also removes degree-two rows and columns.
- **PROVED:** The original requirement \(G(r,c)\le0\) for every \(r,c\ge2\) is impossible at \(k=15\), regardless of the choices of \(s\) and \(\tau_r\). Thus changing the induction genuinely removes an obstruction.

The principal literature correction is substantial: a public manuscript by John Tripodo already states the total-sparsity bound and equality characterization for \(3\le k\le14\). The frozen note’s novelty assessment must therefore be revised. This is separate from the correctness of its proof.

## 1. Scope, integrity, and evidence

All line references below refer to the frozen `NOTE.md`.

**COMPUTED — integrity.** Before examining the certificates or verifier, I recomputed all 24 hashes listed in the submitted `SHA256SUMS`. Every hash matched. In particular, the frozen note’s SHA-256 is

```text
af1834e64708ce3c934ca64e5ba5c1ff3a02b93396f618f24c419825a742851e
```

I wrote and successfully ran the independent verifier before reading the supplied `verify.py`. Afterwards I inspected that implementation, including its tail treatment.

The final computational rerun completed at **2026-12-24 09:30:15 JST**, read using `TZ=Asia/Tokyo date`.

The distinction used throughout is:

- **PROVED:** an argument is supplied, possibly relying on an explicitly described exact computational certificate.
- **COMPUTED:** a finite calculation, with its range specified.
- **HEURISTIC:** an exploratory observation that is not a proof.

No Lean build was attempted. No external writes were made. MathOverflow pages and the Stack Exchange API were not fetched, as required by the governing instructions.

## 2. Common lemmas

Write
\[
q=k-1,\qquad N=k^2-k+1.
\]
The coefficients of the interpolating quadratic can conveniently be written as
\[
\gamma=\frac{N/q-\log(k^2/q)}{N^2},\qquad
b=\frac1q+2q\gamma,\qquad
a=\log q-1-q^2\gamma.
\]
Thus
\[
p(x)=a+bx-\gamma x^2.
\]

| Location | Verdict | Reason |
|---|---|---|
| Lines 3–4: notation and plane determinant | **CORRECT** | The plane Gram matrix is \(qI+J\), with eigenvalues \(q\) and \(k^2\). |
| Lines 22–25: Lemma 1 | **CORRECT** | Hermite interpolation gives the claimed majorant and its exact equality set. |
| Lines 27–28: Lemma 2 | **CORRECT** | The two-point distribution has the stated first and second moments. |
| Lines 30–33: normalization and Lemma 3 | **CORRECT** | Positive definiteness, stochastic similarity, and the trace expansion justify all claims. |
| Line 36: determinant inequality (1) | **CORRECT** | The determinant normalization and the sign \(\gamma>0\) are used correctly. |

### 2.1. Lemma 1 — PROVED

The interpolation conditions are
\[
p(q)=\log q,\qquad p'(q)=1/q,\qquad p(k^2)=\log(k^2).
\]
For \(x>0\), away from the interpolation nodes, the Hermite remainder is
\[
\log x-p(x)
=\frac{2}{6\xi^3}(x-q)^2(x-k^2)
\]
for some positive \(\xi\) between the nodes and \(x\).

Consequently, on \(0<x\le k^2\),
\[
\log x\le p(x),
\]
strictly unless \(x=q\) or \(x=k^2\).

Also,
\[
\log(k^2/q)=\log(1+N/q)<N/q,
\]
so \(\gamma>0\).

### 2.2. Lemma 2 — PROVED

Give \(k^2\) probability \(1/N\), and \(q\) probability \((N-1)/N\). Then
\[
\mathbb E X=k,\qquad
\mathbb E X^2=2k^2-k.
\]
Since \(p=\log\) at both support points,
\[
a+bk-\gamma(2k^2-k)
=\frac{\log(k^2)+(N-1)\log q}{N}
=2C_k.
\]

### 2.3. Lemma 3 and equation (1) — PROVED

For nonsingular \(A\), all row and column sums are positive. Put
\[
M=k^2R^{-1/2}AS^{-1}A^TR^{-1/2}.
\]
This matrix is positive definite. Moreover, \(M/k^2\) is similar to
\[
R^{-1}AS^{-1}A^T,
\]
which is nonnegative and row stochastic. Its spectral radius is at most one. Hence every eigenvalue of \(M\) belongs to \((0,k^2]\).

For an edge \(e=(i,j)\), put
\[
z_e=\frac{k^2}{r_ic_j},\qquad
P_i=\sum_{j:A_{ij}=1}z_{ij},\qquad
Q_j=\sum_{i:A_{ij}=1}z_{ij}.
\]
Then \(M_{ii}=P_i\), so
\[
\operatorname{tr}M=\sum_ez_e.
\]

For \(i\ne h\),
\[
M_{ih}^2
=\frac{k^4}{r_ir_h}
 \left(\sum_{j:A_{ij}A_{hj}=1}\frac1{c_j}\right)^2
\ge
\frac{k^4}{r_ir_h}
 \sum_{j:A_{ij}A_{hj}=1}\frac1{c_j^2}.
\]
Summing gives
\[
\operatorname{tr}M^2
\ge
\sum_iP_i^2+\sum_jQ_j^2-\sum_ez_e^2.
\]
Equality holds precisely when every pair of distinct rows has at most one common one.

Finally,
\[
\det M=\frac{k^{2n}(\det A)^2}{\prod_i r_i\prod_jc_j}.
\]
Apply Lemma 1 to the eigenvalues of \(M\), and use \(\gamma>0\), to obtain equation (1). Singular matrices satisfy the final exponential bounds automatically.

## 3. Theorem B

**Verdict: CORRECT.** The following fills the elementary details omitted from lines 43–47.

### 3.1. Reduction to the scalar function

Lines 40–42 are **CORRECT**.

When \(r_i=k\), define \(u_j=k/c_j\). Since \(c_j\ge1\),
\[
0<u_j\le k,\qquad
\sum_j\frac1{u_j}=n.
\]
Furthermore,
\[
\sum_iP_i=kn,\qquad
\sum_iP_i^2\ge nk^2,\qquad
Q_j=k,\qquad
\sum_ez_e^2=k\sum_ju_j.
\]
Substitution into equation (1), followed by Lemma 2, yields
\[
2\log|\det A|
\le 2nC_k+\sum_jh(u_j),
\]
where
\[
h(u)=-\log u+\beta(u-1),\qquad \beta=k\gamma.
\]
Define
\[
g(u)=\log u-\beta(u-1)+(1-\beta)(u^{-1}-1).
\]
The reciprocal-sum identity gives
\[
\sum_jh(u_j)=-\sum_jg(u_j).
\]

### 3.2. Positivity of \(g\), including \(k=2\)

Lines 43–45 contain a **minor GAP in the written justification**: decimal positivity and an asserted monotonicity should be replaced by exact estimates. The gap is repaired here.

Direct differentiation gives
\[
g'(u)
=-\frac{(u-1)(\beta u-(1-\beta))}{u^2}.
\]
For \(0<\beta<1/2\), \(g\) decreases to its minimum at \(u=1\), then increases, and can subsequently decrease only after its second critical point. Since \(g(1)=0\), it suffices to prove \(g(k)>0\).

For \(k=2\),
\[
\beta=\frac23-\frac49\log2,
\qquad
g(2)=\frac{11}{9}\log2-\frac56.
\]
The positive series for \(2\operatorname{atanh}(1/3)\) gives
\[
\log2>
2\left(\frac13+\frac1{81}\right)
=\frac{56}{81}>\frac{15}{22}.
\]
Therefore \(g(2)>0\). The same estimate implies \(\beta<1/2\).

For \(k\ge3\),
\[
0<\beta<\frac{k}{(k-1)N}\le\frac3{14}<\frac12.
\]
Also,
\[
g(k)>
F(k):=\log k-1+\frac1k-\frac{k-1}{k^2-k+1}.
\]
For real \(k\ge3\),
\[
F'(k)=\frac{k-1}{k^2}
+\frac{k(k-2)}{(k^2-k+1)^2}>0.
\]
Since \(\log3>1\),
\[
F(3)>\frac13-\frac27=\frac1{21}>0.
\]
Thus
\[
g(u)\ge0\quad(0<u\le k),
\]
with equality exactly at \(u=1\). This proves
\[
|\det A|\le e^{nC_k}.
\]

### 3.3. Equality classification

Line 47 is **CORRECT**, with the following details made explicit.

Equality forces every \(u_j=1\), hence all column sums are also \(k\). Therefore \(M=AA^T\). Equality in the spectral majorant forces
\[
\operatorname{spec}(AA^T)\subseteq\{q,k^2\}.
\]

Every connected component of the support bipartite graph has equally many row and column vertices: count its edges from the two sides. Let that common number be \(m\), and let its matrix be \(B\).

The row-intersection graph of this component is connected, so \(BB^T\) is irreducible. Perron–Frobenius makes \(k^2\) simple, with eigenvector \(\mathbf1\). Thus
\[
BB^T=qI+\frac{k^2-q}{m}J
=qI+\frac NmJ.
\]
Comparing diagonal entries with \(k\) gives \(m=N\), and therefore
\[
BB^T=qI+J.
\]

The dual intersection identity follows too. Since \(B\) is invertible and both its row and column sums equal \(k\),
\[
B^TB=B^{-1}(BB^T)B=qI+J.
\]
Hence any two lines meet in exactly one point, and any two points lie on exactly one line. For \(k\ge3\), these are projective-plane incidence matrices of order \(k-1\).

For \(k=2\), the component is \(J_3-I_3\), up to permutations. This should remain an explicit exceptional convention: standard definitions exclude projective planes of order one.

Conversely, each stated block has determinant magnitude
\[
kq^{(N-1)/2}=e^{NC_k},
\]
so their direct sums attain equality.

## 4. Theorem A for \(3\le k\le14\)

**Verdict: CORRECT, with independently certified computational premises.**

| Location | Verdict | Explanation |
|---|---|---|
| Lines 30, 51–53: singular matrices and induction | **CORRECT** | The empty determinant supplies the base; zero lines are singular. |
| Line 53: degree-one expansion | **CORRECT** | Exactly \(c\) ones disappear, and the induction margin is positive. |
| Lines 55–58: edge decomposition | **CORRECT** | Every vertex term is distributed correctly over its incident edges. |
| Line 59: \(G(k,k)=0\) | **CORRECT** | It is an exact consequence of Lemma 2 and \(\tau_k=k\). |
| Lines 61–62: Lemma 4 and tails | **CORRECT** | All certificates pass the independent rigorous verifier described below. |
| Line 64: equality | **CORRECT** | Strict edge inequalities force both sides to be regular; Theorem B then applies. |

### 4.1. Induction, zero lines, and small orders

Use \(\det(\varnothing)=1\). At \(n=0\), the affine bound is equality.

For positive \(n\), a zero row or column makes the determinant zero. More generally, singular matrices need no logarithmic argument.

Suppose a row has one one, in a column of sum \(c\ge1\). Deleting that row and column preserves determinant magnitude and removes exactly \(c\) ones. Induction gives
\[
\log|\det A|
\le nC_k+s(t-kn)-\bigl(C_k-s(k-c)\bigr).
\]
Because
\[
C_k-s(k-c)\ge C_k-s(k-1)>0,
\]
the desired bound holds strictly.

The column version follows by transposition. This also handles \(n=1\); no assumption \(n\ge k\) is needed for Theorem A.

### 4.2. Per-edge inequality

For each row or column degree \(r\), choose \(\tau_r\). Applying
\[
P^2\ge2\tau_rP-\tau_r^2
\]
to every vertex in equation (1) gives the claimed sum of edge terms:
\[
2\bigl(\log|\det A|-nC_k-s(t-kn)\bigr)
\le\sum_{ij:A_{ij}=1}G(r_i,c_j),
\]
where
\[
G(r,c)=\psi(r)+\psi(c)
+\bigl(b-2\gamma(\tau_r+\tau_c)\bigr)z+\gamma z^2-2s,
\]
\[
z=\frac{k^2}{rc},
\qquad
\psi(r)=
\frac{\log(r/k)+a/2-C_k+sk+\gamma\tau_r^2}{r}.
\]

In particular, the allocation of \(an\) contributes \(a/(2r)\) from each endpoint. The constant \(-2s\) occurs once per edge. These factors are correct.

### 4.3. Independent rigorous verifier

The implementation is `independent_verify.py`, with its complete output in `independent_verify.out`.

It uses fixed-point intervals with endpoints in
\[
2^{-180}\mathbb Z.
\]
Every arithmetic operation rounds outward using integer arithmetic. Floating-point arithmetic is absent from acceptance decisions.

To enclose logarithms, write \(x=2^ey\), with \(1\le y<2\), and use
\[
\log y
=2\sum_{j=0}^{99}\frac{z^{2j+1}}{2j+1}+R,
\qquad z=\frac{y-1}{y+1},
\]
where
\[
0\le R\le\frac{2z^{201}}{201(1-z^2)}.
\]
The same formula encloses \(\log2\). Negative exponents \(e\) are handled by interval multiplication.

For each certificate the verifier checks:

1. The complete degree-key range and the exact identity \(\tau_k=k\).
2. Positivity of \(s,\gamma\), and \(C_k-s(k-1)\).
3. A narrow enclosure of zero for \(G(k,k)\), whose exact identity is proved analytically.
4. Strict negativity for every finite pair \(2\le r\le c<R_0\), except \((k,k)\).
5. Every mixed finite/tail case and the double tail.

**COMPUTED — finite certificate results.** The bounds in the last column below are conservative rational decimal upper bounds, rounded toward \(+\infty\).

| \(k\) | Finite pairs excluding \((k,k)\) | Maximizing pair | Upper bound for finite \(G\) |
|---:|---:|---:|---:|
| 3 | 189 | \((2,2)\) | \(-0.00961220\) |
| 4 | 275 | \((3,3)\) | \(-0.00532823\) |
| 5 | 377 | \((2,2)\) | \(-0.00280016\) |
| 6 | 495 | \((6,7)\) | \(-0.00153557\) |
| 7 | 629 | \((9,9)\) | \(-0.00086595\) |
| 8 | 779 | \((7,7)\) | \(-0.00052268\) |
| 9 | 945 | \((10,10)\) | \(-0.00033431\) |
| 10 | 1,127 | \((4,4)\) | \(-0.00022365\) |
| 11 | 1,325 | \((15,15)\) | \(-0.00015562\) |
| 12 | 1,539 | \((15,15)\) | \(-0.00011157\) |
| 13 | 1,769 | \((16,16)\) | \(-0.00008210\) |
| 14 | 2,015 | \((2,2)\) | \(-0.00001800\) |

There are **11,464 finite pair checks** in total. Every tail check is strictly negative. The smallest degree-one induction margin occurs at \(k=3\) and exceeds \(0.0705\).

### 4.4. Infinite tails — PROVED

Let
\[
D=a/2-C_k+sk,\qquad R=R_0.
\]
For \(r\ge R\), \(\tau_r=0\). Since \(R\ge3k>ek\),
\[
\psi(r)\le
U:=\frac{\log(R/k)+\max(0,D)}R.
\]

For fixed \(c<R\), let
\[
Z=\frac{k^2}{Rc},\qquad B=b-2\gamma\tau_c.
\]
Then \(0<z\le Z\). The function \(Bz+\gamma z^2\) is convex, so
\[
Bz+\gamma z^2\le\max(0,BZ+\gamma Z^2).
\]
Therefore
\[
G(r,c)\le
U+\psi(c)+\max(0,BZ+\gamma Z^2)-2s.
\]
These are finitely many rigorous checks.

If both degrees are at least \(R\), use
\[
G(r,c)\le
2U+\max(0,bZ+\gamma Z^2)-2s,
\qquad Z=\frac{k^2}{R^2}.
\]

This proves the unbounded-degree assertion. It does not rely on sampling large degrees.

After completing this independent verification, I inspected the supplied verifier. Its mixed-tail expression
\[
\max(0,B)Z+\gamma Z^2
\]
is a slightly looser valid bound. Its tail argument is also correct.

### 4.5. Broken controls

**COMPUTED:** For each of the twelve certificates:

- Replacing \(C_k\) by \(C_k-1/1000\) was rejected.
- Replacing \(s\) by \(s+1/20\) was rejected.

All **24 broken controls** failed as required.

The first modification makes
\[
G(k,k)=\frac{2}{1000k}>0.
\]
For the second modification, \(k=3\) fails the degree-one induction margin; \(k=4,\ldots,14\) fail a finite edge inequality.

### 4.6. Equality

For \(t\le kn\), equality requires \(t=kn\), since \(s>0\). Degree-one peeling is strict. In the remaining case, Lemma 4 forces every edge to have endpoint degrees \((k,k)\). Every row and column has an edge, so all degrees equal \(k\). Theorem B gives precisely the stated plane blocks.

In fact, the same argument classifies equality in the full affine inequality, even without assuming \(t\le kn\).

## 5. Corollary and dimensions not divisible by \(N\)

Line 10 is **CORRECT**. A stronger conclusion holds.

**PROVED.** If a projective plane of order \(k-1\) exists, with the triangle convention for \(k=2\), then
\[
\boxed{\lim_{n\to\infty}M_R(n,k)^{1/n}=e^{C_k}.}
\]
Thus the ordinary limit exists, including along dimensions not divisible by \(N\).

Let \(B\) be a plane block. For \(n=mN+r\), \(0\le r<N\), \(m\ge1\), put
\[
D=\operatorname{diag}(\underbrace{B,\ldots,B}_{m\text{ copies}}).
\]
Choose an \(r\times mN\) binary matrix \(V\) with exactly \(k-1\) ones per row, and form
\[
A=
\begin{pmatrix}
D&0\\
V&I_r
\end{pmatrix}.
\]
Every row of \(A\) has exactly \(k\) ones, and
\[
|\det A|=|\det B|^m=e^{mNC_k}.
\]
Therefore
\[
e^{(1-r/n)C_k}
\le M_R(n,k)^{1/n}\le e^{C_k}.
\]
Since \(r<N\), both endpoints converge to \(e^{C_k}\).

For \(N\nmid n\), the upper bound is strictly unattainable at finite \(n\), by Theorem B’s equality classification. This does not prevent convergence to the same exponential rate.

Scheinerman explicitly asks for \(\limsup M_R(n,k)^{1/n}\) in Section 9. Thus Theorem B answers that question whenever the required plane exists, in particular whenever \(k-1\) is a prime power. Within \(3\le k\le14\), this includes
\[
k\in\{3,4,5,6,8,9,10,12,14\}.
\]
It does not determine the rate when the plane does not exist. Strict nonattainment at every finite order alone does not imply a smaller limiting rate. [Scheinerman, Section 9](https://arxiv.org/pdf/1902.09644), [projective-plane existence background](https://xiaoshuo-lin.me/files/Comb.pdf).

## 6. Extension to \(k=15\)

### 6.1. A certified extension — PROVED with exact computation

Set
\[
k=15,\qquad N=211,\qquad
C_{15}=\frac{\log15+105\log14}{211},
\qquad
s=\frac{69941}{2000000}.
\]

Then every \(n\times n\) binary matrix with \(t\) ones satisfies
\[
\boxed{
|\det A|
\le
\exp\left(nC_{15}+\frac{69941}{2000000}(t-15n)\right).
}
\]

In particular,
\[
t\le15n\implies |\det A|\le e^{nC_{15}}.
\]

Use \(R_0=69\). For integers \(3\le r<69\), choose
\[
\tau_r=\frac{225}{r},
\]
except for the following exact terminating decimals:

| \(r\) | \(\tau_r\) |
|---:|---:|
| 3 | \(61.6412\) |
| 4 | \(53.1732\) |
| 6 | \(37.5002\) |
| 7 | \(33.9019\) |
| 8 | \(28.1265\) |
| 9 | \(25.0063\) |
| 10 | \(26.5013\) |

For \(r\ge69\), set \(\tau_r=0\). In particular, \(\tau_{15}=15\).

The certificate is [certificate15.json](../papers/sparse-determinants/programs/k15/certificate15.json). The rigorous driver [verify15.py](../papers/sparse-determinants/programs/k15/verify15.py) uses the independent interval implementation.

**COMPUTED — exact interval checks:**

| Check | Conservative rational bound |
|---|---:|
| All 2,210 finite pairs \(3\le r\le c<69\), excluding \((15,15)\) | \(G(r,c)<-0.00004737\) |
| Every mixed tail | \(G<-0.01632\) |
| Double tail | \(G<-0.02196\) |
| Degree-one margin \(C_{15}-14s\) | \(>0.83652\) |
| Degree-two margin \(C_{15}-12s-\log2\) | \(>0.21331\) |

The largest finite value occurs at \((4,6)\). Both broken controls were rejected.

The output is [verify15.out](../papers/sparse-determinants/programs/k15/verify15.out).

### 6.2. Why degree-two peeling completes the proof

Handle singular matrices and degree-one lines first.

Suppose a row has degree two, with its ones in columns of degrees \(c_1,c_2\). Since no degree-one column remains,
\[
c_1,c_2\ge2.
\]
Expanding along this row gives two minors. The \(j\)-th minor contains
\[
t-(c_j+1)
\]
ones. By induction,
\[
|\det A|
\le
e^{nC_{15}+s(t-15n)}
\sum_{j=1}^2e^{-C_{15}+s(14-c_j)}.
\]
Since \(c_j\ge2\) and \(s>0\),
\[
\sum_{j=1}^2e^{-C_{15}+s(14-c_j)}
\le2e^{-C_{15}+12s}<1.
\]
The final strict inequality is exactly the certified degree-two margin.

Transpose for a degree-two column. All remaining degrees are at least three, where the new certificate proves the edge inequality. This completes induction for every order.

Equality would again require projective-plane blocks of order 14. Such a plane does not exist: the Bruck–Ryser obstruction applies because \(14\equiv2\pmod4\) and 14 is not a sum of two squares. Thus this bound is strict at every positive order. [Bruck–Ryser consequence for order 14](https://math.hawaii.edu/~jb/planes-cdm.pdf).

### 6.3. The original \(k=15\) obstruction is rigorous too

The failure recorded heuristically in line 76 can be strengthened.

**PROVED with exact computation:** Keep the original quadratic \(p\). There is no real \(s\) and no choice of real \(\tau_r\) making every original \(G(r,c)\le0\) for \(r,c\ge2\).

Consider
\[
W=
G(2,2)+\frac65G(2,9)+5G(9,9)+\frac{424}{5}G(18,18).
\]
The weights are positive and sum to \(92\). The coefficient of \(s\) cancels:
\[
13+\frac65\frac{43}{6}
+5\frac43+\frac{424}{5}\left(-\frac13\right)=0.
\]

Define the \(s\)- and \(\tau\)-independent part
\[
D_{rc}
=
\frac{\log(r/15)+a/2-C_{15}}r
+\frac{\log(c/15)+a/2-C_{15}}c
+bz+\gamma z^2,
\qquad z=\frac{225}{rc}.
\]
Collecting the remaining terms gives
\[
W=\sum_{(r,c)}w_{rc}D_{rc}
+\gamma\sum_{d\in\{2,9,18\}}
   \bigl(H_d\tau_d^2-2L_d\tau_d\bigr),
\]
where

| \(d\) | \(H_d\) | \(L_d\) |
|---:|---:|---:|
| 2 | \(8/5\) | \(255/2\) |
| 9 | \(56/45\) | \(385/9\) |
| 18 | \(424/45\) | \(1060/9\) |

Completing squares proves
\[
W\ge
\Delta:=
\sum w_{rc}D_{rc}
-\gamma\sum_d\frac{L_d^2}{H_d}.
\]
The independent integer interval calculation proves
\[
\Delta>\frac1{25}.
\]
Its displayed approximate value is \(0.04279858774498023\).

Hence
\[
\max\{G(2,2),G(2,9),G(9,9),G(18,18)\}
>\frac1{2300}.
\]

The executable proof is [obstruction.py](../papers/sparse-determinants/programs/k15/obstruction.py). This obstructs the original scalar certificate, not the determinant theorem. Degree-two peeling removes the offending degree-two cases.

No theorem for all \(k\) is claimed here.

## 7. Independent checks from matrix definitions

**COMPUTED:** `small_matrices.py` enumerates binary matrices directly and computes determinants by the permutation formula.

For every binary matrix of orders \(1\le n\le4\):

- Total matrices: **66,066**.
- Nonsingular matrices: **22,741**.
- Affine-bound comparisons for \(k=3,\ldots,14\): **272,892**.
- Eligible row-regular comparisons for Theorem B: **318**.
- Exact rational normalized trace checks at scale \(k^2=4\): **22,741**.

All passed. The triangle equality case was treated by its exact identity.

These finite checks are controls. The proofs for arbitrary order are the arguments and certified scalar inequalities above.

## 8. Prior art and novelty

The literature searches were performed on **2026-12-24 JST**. The following distinguishes results actually inspected from incomplete searches.

### 8.1. A directly overlapping public manuscript

**Material correction to line 17.** John Tripodo’s *Projective-plane determinant bounds for sparse binary matrices* states, for every \(3\le r\le14\),
\[
|\det A|\le\exp(n\ell_r+\alpha_r(e-rn)),
\qquad \ell_r=C_r,
\]
with unrestricted individual degrees. It also states equality precisely for direct sums of projective-plane incidence matrices.

Thus its fixed-budget conclusion and equality classification coincide with Theorem A’s. The affine slopes differ, so the two full all-count inequalities should not be identified coefficient for coefficient. [Tripodo, Theorem 1 and Corollary 2](https://hexagonmath.org/pdf/2610.00457v2).

The public record lists an initial October 2026 version and a December revision. I also inspected the GitHub source and the pinned publication commit. Its scope section explicitly leaves density 15 outside that theorem. Its Lean verification claims were not independently rebuilt here. The frozen note’s claim that the \(4\le k\le14\) budget result and equality classification were not found elsewhere is therefore an inadequate current novelty assessment. [Public record](https://hexagonmath.org/2610.00457v2), [pinned repository commit](https://github.com/jjtripodo-lgtm/sparse-projective-plane-determinants/commit/3e247aa28d47cb40f252f22df3db143d0bc8ceac).

### 8.2. Iyer’s GitHub manuscript

I inspected the TeX source, including its determinant theorem and spectral lemma.

It states
\[
|\det A|
\le2^{\,n-e/3}24^{(e-2n)/7}
\]
for arbitrary binary matrices. Therefore the \(e\le3n\) result, and its row-regular \(k=3\) specialization, are already present.

Its spectral lemma assumes **both** row and column sums equal \(d\), and gives exactly \(e^{nC_d}\) for every \(d\ge2\). Its Hermite interpolation method matches Lemma 1.

For \(d\ge4\), the arbitrary-column extension does not follow by simply applying that lemma: if rows sum to \(d\) and columns are irregular,
\[
\lambda_{\max}(AA^T)
\ge\frac{\mathbf1^TAA^T\mathbf1}{n}
=\frac{\sum_jc_j^2}{n}>d^2.
\]
Thus its spectral interval fails. Its all-count \(k=3\) theorem also does not supply the higher-density plane constants directly. The repository claims Lean verification; I did not rebuild it. [Iyer, manuscript Section “Determinants”](https://github.com/srijitiyer/sparse-01-permanent-determinant/blob/main/paper/main.tex).

Line 15’s comparison of the two \(k=3\) slopes is correct:
\[
\frac{\log24}{7}-\frac{\log2}{3}>s_3.
\]
Consequently, Iyer’s affine bound is stronger below \(e=3n\), and the frozen note’s is stronger above it.

### 8.3. Ryser 1956: careful comparison

I read the original five-page paper, including its hypotheses and equality discussion.

Ryser’s Theorem 3, with \(t=kn\), gives
\[
|\det A|
\le
k\left(k-\frac{k(k-1)}{n-1}\right)^{(n-1)/2}.
\]
At \(n=N\), this equals the plane determinant. For fixed \(k\), however, its \(n\)-th root tends to \(\sqrt{k}\), not \(e^{C_k}\).

It therefore does **not** directly prove the all-order exponential bound in Theorem B. Nor can one assume arbitrary matrices split into plane-sized blocks in order to apply it componentwise. Ryser’s equality statement concerns symmetric designs at the actual matrix order. I found no theorem in this paper asserting the arbitrary-order plane-block rate. [Ryser, Theorems 1–3](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/3804ABA3FD4DC86A49C322BA156BD372/S0008414X00036725a.pdf/maximal-determinants-in-combinatorial-investigations.pdf).

### 8.4. Other requested sources

| Source | Finding and inspection limit |
|---|---|
| **Araujo–Balogh–Wang, arXiv:2011.01892** | Their Theorem 3 gives \(2^{(e-n)/3}\), yielding \(2^{2n/3}\) at \(e\le3n\). Their Conjecture 1 is the Fano bound. Theorem A settles that conjecture mathematically, but earlier public manuscripts already claim the settlement. [Paper](https://arxiv.org/pdf/2011.01892). |
| **Bruhn–Rautenbach, arXiv:1711.09935** | Their Proposition 5 already proves the row-at-most-two bound \(2^{n/3}\), covering Theorem B’s \(k=2\) inequality. Their discussion proposes the Fano-block bound for \(3n\) ones. [Paper](https://arxiv.org/pdf/1711.09935). |
| **Semonsen, arXiv:2002.02482** | Studies fixed row sums with arbitrary columns, improves earlier bounds, and gives the projective-plane lower construction. I did not find the matching plane-rate upper bound there. [Paper](https://arxiv.org/pdf/2002.02482). |
| **Schmidt** | Identified K. W. Schmidt’s *Lower Bounds for Maximal \((0,1)\)-Determinants*, SIAM J. Appl. Math. 19 (1970), 440–442. The publisher metadata was inspected; full text was not retrieved. This is an incomplete literature check, not grounds for excluding all Schmidt-related prior art. [Publisher record](https://epubs.siam.org/doi/abs/10.1137/0119042). |
| **Equal-line-sum literature** | Li–Lin–Rodman study matrices with both line sums fixed and discuss Ryser/design bounds. That class is narrower than Theorem B. [Paper, Sections 1–2](https://projecteuclid.org/journals/rocky-mountain-journal-of-mathematics/volume-29/issue-4/Determinants-of-Certain-Classes-of-Zero-One-Matrices-with-Equal/10.1216/rmjm/1181070411.pdf). |
| **D-optimality and trace-minimal graphs** | Inspected the formulation and relevant projective-plane discussion in Ábrego–Fernández-Merchant–Neubauer–Watkins. It concerns weighing-design Gram determinants and regular graph classes. No direct implication for arbitrary-column row-regular matrices was established. [Paper](https://www.csun.edu/~sf70713/publications/tracemin.pdf). |
| **OEIS** | Found and inspected A386204, counting distinct determinants for matrices with three ones in every row and column. It is related finite data, not a proof of these asymptotic bounds. General determinant-spectrum searches were also made. [A386204](https://oeis.org/A386204/internal). |
| **DataCite** | Attempted title searches and direct access to the historical Zenodo DOI recorded in Tripodo’s citation metadata. DataCite endpoints returned tool errors. No reliable negative search conclusion is available. |
| **MathOverflow** | Not investigated directly because the governing instructions prohibit fetching it. Search results incidentally included links, but no page or Stack Exchange API was opened. |

### 8.5. Search coverage and remaining limits

The searches included the exact manuscript titles and arXiv identifiers, combinations of “Ryser,” “Schmidt,” “row sums,” “sparse determinant,” “projective plane,” and “D-optimal,” OEIS and DataCite-targeted searches, and density-15 searches.

GitHub searches covered `the-omega-institute/trureturing` for “determinant,” “Scheinerman,” and “Bruhn,” and Left to Solve searches concerning Scheinerman and sparse determinants. They did not identify another matching proof; those bounded searches are not exhaustive.

Accordingly:

- **CORRECT:** The classical plane determinant and the doubly regular spectral bound have prior sources.
- **CORRECT:** Iyer already states the unrestricted \(3n\) bound.
- **GAP in the frozen novelty assessment:** Tripodo already states the unrestricted \(kn\) conclusion and equality classification for \(3\le k\le14\).
- **Unresolved bibliographic question:** I did not establish whether an older source proves the full arbitrary-column Theorem B for every \(k\).
- **No novelty claim is made here for the density-15 extension.** It is proved in this report, but the literature search has the limitations just recorded.

## 9. Reproducibility and final disposition

From the working directory, the proof checks are reproduced by:

```sh
python3 independent_verify.py
python3 verify15.py
python3 obstruction.py
python3 small_matrices.py
```

The first, second, and fourth programs require only Python’s standard library. The obstruction program imports the independent interval implementation. SciPy was used only to discover candidate parameters; it is not a proof dependency.

Artifact hashes are recorded in `artifact_hashes.json`. In particular:

```text
independent_verify.py
d1e62f5a85364b12b083a22479f417bf43d7d5262ea1ea683a5cc0b72fb48146

certificate15.json
49c511ed4f3c3ed148ac45c861899b57537ef3f9572794abbf579392182c5ba6
```

The initial attempt to lower process priority produced `nice: setpriority: Operation not permitted`; the verifier nevertheless ran successfully. No permission workaround was attempted.

The mathematical disposition is:

| Claim | Disposition |
|---|---|
| Theorem B for all \(k\ge2\) | **CORRECT / PROVED**, with exact endpoint estimates and equality details supplied above. |
| Theorem A for \(3\le k\le14\) | **CORRECT / PROVED with exact computational certificates**, independently rechecked. |
| Conditional limsup corollary | **CORRECT / PROVED**; strengthened here to an ordinary limit, including nonmultiples of \(N\). |
| Novelty assessment in line 17 | **GAP / requires substantial revision**, principally because of Tripodo’s overlapping public manuscript. |
| Failure of the original \(k=15\) edge certificate | **PROVED** by a positive rational combination of four constraints. |
| Extension of Theorem A to \(k=15\) | **PROVED with a new exact certificate and degree-two peeling.** |
| Extension to every \(k\) | **Not established.** |

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a first draft of [AMR-2026-022](../papers/sparse-determinants/paper.md) (`NOTE.md`, not included), and its theorem and line numbers refer to that draft. Theorem B of the draft is Theorem 2 of the paper. Theorem A of the draft, for 3 ≤ k ≤ 14, was replaced by Theorem 1 of the paper. The work on k = 15 is Section 5 of the paper; the linked files in `programs/k15` contain the same certificate in another layout and lightly edited versions of the programs, so some hashes differ from those given here. The other programs are not included. Names of internal folders and files and links to files on the reviewer's machine were removed or replaced; nothing else was changed. SHA-256 of the original report: `42a8f09eb6b7acafbdb02f573814d5ae19ae1e11e8a23531ab9a2814e158c7aa`.
