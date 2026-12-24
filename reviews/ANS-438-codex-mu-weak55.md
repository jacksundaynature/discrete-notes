**Referee report on REQ-438**

Theorem A is **CORRECT** for the intended cycle certificate. Theorem B is also **CORRECT after supplying the uniform local-limit argument below**; the insertion estimate (5.1) is correct.

The original `batch55.py` does **not**, by itself, rigorously certify “455 of 457 classes”: its authoritative eigenvector enclosure still uses unbounded floating-point rounding. I repaired that verification step and independently certified **all 455 saved certificates**, including a subsequent replay using only the Python standard library.

The frozen period-16 certificate satisfies the hypotheses of Theorem A: besides checking its dual form, I give an explicit conversion to a column certificate with at most 63 vertices. The bounds
\[
\boxed{\mu_3\le1.3730,\qquad \mu_4\le1.2915}
\]
are **CORRECT**, independently verified by integer arithmetic.

All computations were serial and single-threaded. The final verification checkpoint was **2026-12-24 10:33:54 JST**.

Line references to `WEAK55.md`, `batch55.py`, and the k=3,4 `NOTE.md` refer to the frozen files.

| Location | Verdict | Finding |
|---|---|---|
| `WEAK55.md:15–20`, certificate (P) | **GAP in formal specification** | Make the designated cycle-state convention explicit, as explained below. This causes no unresolved issue for the inspected certificates. |
| `WEAK55.md:24–28`, escape bound and decomposition | **CORRECT** | Induction on the nonnegative expansion gives the stated bound. |
| `WEAK55.md:32–38`, uniform upper bound | **CORRECT** | The residue sequence and geometric gaps separate exactly. |
| `WEAK55.md:42–44`, lower bound | **CORRECT** | The mixing and mean-selection details can be supplied as below. |
| `WEAK55.md:48–50`, Theorem A | **CORRECT** | The linear lower bound on subsequence length completes the comparison. |
| `WEAK55.md:56–57`, insertion estimate (5.1) | **CORRECT** | The disjoint forbidden segments force one escape each. |
| `WEAK55.md:59–62`, local limit (5.2) | **GAP, repaired below** | The compressed proof needs uniform coefficient control, endpoint normalization, and tails. |
| `WEAK55.md:64–66`, Theorem B | **CORRECT using the repaired local limit** | The deletion comparison is strict; the enlargement of the repeated word is valid. |
| `WEAK55.md:73–76`, rigorous status of 455 certificates | **GAP in the original verifier; repaired by independent exact verification** | All 455 saved inputs passed the repaired checker and exact replay. |
| `WEAK55.md:87–90`, period-16 application | **CORRECT** | The dual inequalities pass; a column certificate is constructed below. |
| k=3,4 `NOTE.md:7–12` | **CORRECT for the certified upper bounds** | Both principal certificates and the comparison certificate pass independent integer verification. |

**The certificate convention needs one clarification.** At `WEAK55.md:15–18`, “cycle” should mean a designated directed cycle of nonzero phase states. The uncharged transition graph must consist of the listed cycles. One can either require distinct cycle vertices, or use labelled states and impose condition (2) separately for every nondesignated transition of every label.

This matters because `WEAK55.md:24–28` uses the assertion that a path without escapes follows one advertised periodic word. Merely listing primitive words does not specify how coincident phase vectors are handled.

My checker verified that, in every one of the 455 saved certificates, the cycle phases are pairwise distinct and separated from the extra vertices. The period-16 construction below also separates its cycle states from the other states. Thus this clarification introduces no unverified hypothesis in either application.

**The residue/geometric decomposition is exact.** Fix a nonempty pattern \(u\), with \(L=|u|\), and a compatible residue sequence
\[
\rho=(r_1,\ldots,r_L).
\]
With \(r_0=p\), put
\[
D(\rho)=\sum_{i=1}^L d(r_i,r_{i-1}).
\]
Every embedding with this residue sequence has, uniquely,
\[
q_i-q_{i-1}=d(r_i,r_{i-1})+pg_i,\qquad g_i\ge0.
\]
Conversely, every such choice of gaps gives an embedding in the infinite periodic input.

Consequently, the number ending at \(n'\) is
\[
\binom{k+L-1}{L-1},
\qquad k=\frac{n'-D(\rho)}p,
\]
when \(k\) is a nonnegative integer, and is zero otherwise. Writing \(q=x^p\),
\[
x^{n'}\binom{k+L-1}{L-1}
=
x^{D(\rho)}(1-q)^{-L}
\Pr(G_1+\cdots+G_L=k),
\]
where
\[
\Pr(G_i=g)=(1-q)q^g.
\]

Thus, under the \(x\)-weighted distribution, the residue sequence and the \(L\) geometric gaps are independent. Their separation is not an asymptotic approximation.

For fixed \(0<q<1\),
\[
\sup_k\Pr(G_1+\cdots+G_L=k)\le C_qL^{-1/2}.
\]
Also,
\[
\sum_\rho x^{D(\rho)}(1-q)^{-L}
=\mathbf1^{\mathsf T}A_ue.
\]
Lemma 1 bounds this by \(C\theta^{\kappa(u)}\). Summing over possible last positions gives
\[
\operatorname{occ}(u,w^m)
\le
\frac{C\theta^{\kappa(u)}}{\sqrt L}
\sum_{n'\le n}x^{-n'}
\le
C'x^{-n}\frac{\theta^{\kappa(u)}}{\sqrt L}.
\]
This proves `WEAK55.md:32–38`, uniformly in the pattern.

As an independent finite check, `check_residue.py` compared this decomposition with direct subsequence-counting dynamic programming in **4,175 cases**, all agreeing. The inputs were four binary periods, including the period-16 word; two ternary periods; and the quaternary witness. Binary pattern lengths were \(0\) through \(5\), other pattern lengths \(0\) through \(4\), and \(m=0,\ldots,4\). These comparisons are finite verification, separate from the proof above.

**Lemma 3 and Theorem A follow.** Choose a nonzero certificate cycle \(v\), and write \(P=A_v\). Its restriction to the positions carrying the last letter of \(v\) is positive. Hence its Perron root \(1\) is simple, and
\[
P^r\longrightarrow y\ell,\qquad \ell y=1,
\]
with \(\ell\) strictly positive in all coordinates.

Under the normalized residue weights for \(v^r\), the displacement satisfies
\[
\mathbb ED=b_Dr+O(1),\qquad \operatorname{Var}(D)=O(r).
\]
For completeness, these estimates follow by multiplying each transition weight by \(e^{sd}\). The resulting cycle matrix has a simple analytic Perron eigenvalue near \(s=0\); differentiating the logarithm of the total weight gives the mean and variance estimates. Its spectral remainder decays exponentially.

The independent geometric sum contributes a mean linear in \(r\) and positive variance linear in \(r\). Thus the total mean displacement is
\[
br+O(1),\qquad b>0.
\]
Choose an integer \(r=n/b+O(1)\). On an event of residue probability at least \(1/2\), \(D\) differs from its mean by \(O(\sqrt r)\). For an endpoint residue \(s\), choose
\[
n_s=n-p+s.
\]
Then \((n_s-D)/p\) is an integer within \(O(\sqrt r)\) of the geometric sum’s mean. Its probability is at least \(c/\sqrt r\). The total residue weight is bounded below because
\[
\mathbf1^{\mathsf T}P^re\longrightarrow
(\mathbf1^{\mathsf T}y)(\ell e)>0.
\]
Therefore
\[
M(w^m)\ge c\,x^{-n}n^{-1/2}.
\]

Now suppose
\[
\operatorname{occ}(u,w^m)\ge\eta M(w^m).
\]
Since
\[
\operatorname{occ}(u,w^m)\le\binom n{|u|},
\]
the exponential lower bound implies \(|u|\ge c_0n\) for large \(n\). Indeed, choose \(c_0<1/2\) with binary entropy \(H(c_0)<\log(1/x)\). The binomial bound rules out \(|u|\le c_0n\).

Combining the lower bound with Lemma 2 gives
\[
\eta c\,n^{-1/2}
\le C\theta^{\kappa(u)}|u|^{-1/2},
\]
so \(\theta^{\kappa(u)}\) is bounded below by a positive constant. Hence \(\kappa(u)\) is bounded. Finitely many smaller \(m\) can be absorbed by enlarging the bound.

This proves Theorem A, including its stated decomposition into at most \(K+1\) periodic factors and \(K\) exceptional letters.

**The insertion estimate (5.1) is correct.** Suppose \(h=1\), with primitive cycle word \(v\), and let \(u\) not be a power of \(v\). Then
\[
vuv
\]
cannot be a factor of \(v^\infty\): in a primitive periodic word, an occurrence of the full word \(v\) fixes the phase, forcing the separation between the two displayed copies to be a multiple of \(|v|\).

For fixed \(R\ge1\), the word
\[
(v^{2R}u)^j
\]
contains \(j-1\) disjoint segments \(v^Ruv^R\). Each requires an escape. The expansion bound therefore gives
\[
\|(A_uP^{2R})^j\|\le C_R\theta^{j-1},
\qquad P=A_v,
\]
and hence
\[
\rho(P^{2R}A_u)=\rho(A_uP^{2R})\le\theta.
\]
As \(R\to\infty\),
\[
P^{2R}A_u\longrightarrow y\ell A_u.
\]
Continuity of spectral radius yields
\[
\boxed{g(u)=\ell A_uy\le\theta.}
\]
The equality of the two product spectral radii also resolves the multiplication-order issue.

**The local limit (5.2) can be completed rigorously as follows.** This supplies the missing uniformity in `WEAK55.md:59–62`.

Put
\[
\tau=x^p,\qquad
D_x=\operatorname{diag}(x,x^2,\ldots,x^p).
\]
The conjugated transfer matrices are
\[
\widetilde A_a(t)[r,s]
=
\mathbf1[w_r=a]\frac{t^{\mathbf1[r\le s]}}{1-t}.
\]
For every finite pattern \(U\), the exact generating function is
\[
\boxed{
\sum_{m\ge0}\operatorname{occ}(U,w^m)t^m
=
\frac{\mathbf1^{\mathsf T}\widetilde A_U(t)e_p}{1-t}.
}
\tag{1}
\]
There is no additional \(t^{-1}\).

Let
\[
C(t)=\widetilde A_v(t),
\]
and let \(\lambda(t)\) be its simple Perron eigenvalue near \(\tau\), so \(\lambda(\tau)=1\). Define
\[
\nu=\left.\frac{d}{ds}\log\lambda(\tau e^s)\right|_{s=0},
\qquad
\sigma^2=\left.\frac{d^2}{ds^2}\log\lambda(\tau e^s)\right|_{s=0}.
\]
Writing \(\ell_v=|v|\), we have
\[
C(t)=\frac{H(t)}{(1-t)^{\ell_v}},
\]
where \(H\) has nonnegative polynomial entries. Hölder’s inequality applied to path sums shows that \(\log\rho(H(\tau e^s))\) is convex. Thus
\[
\nu>0,\qquad
\sigma^2\ge\frac{\ell_v\tau}{(1-\tau)^2}>0.
\tag{2}
\]

Fix \(u_0,\ldots,u_j\), and let
\[
U=u_0v^{r_1}u_1\cdots v^{r_j}u_j,\qquad
r=\sum_i r_i,\qquad \min_i r_i\to\infty.
\]
Analytic Perron projections in (1) give the leading amplitude at \(t=\tau\):
\[
a_0=\alpha(u_0)\beta(u_j)
\prod_{i=1}^{j-1}g(u_i).
\tag{3}
\]
The endpoint normalization in the note is correct. Specifically,
\[
\alpha(u)=\ell A_ue,\qquad
\beta(u)=\frac1{1-\tau}
\sum_{s=1}^p[A_uy]_sx^{p-s}.
\]
The factors from \(D_xe_p=\tau e_p\) and the terminal diagonal conjugation produce exactly this \(\beta\).

The needed uniform Fourier bound follows from the geometric denominators. For \(t=\tau e^{i\varphi}\),
\[
|\widetilde A_a(t)|
=
\frac{1-\tau}{|1-\tau e^{i\varphi}|}
\widetilde A_a(\tau).
\]
Consequently,
\[
|C(\tau e^{i\varphi})|
\le
\left(
\frac{1-\tau}{|1-\tau e^{i\varphi}|}
\right)^{\ell_v}C(\tau).
\tag{4}
\]
The multiplier is strictly below \(1\) away from \(\varphi=0\), and supplies Gaussian domination near zero.

For \(\varphi=z/\sqrt r\), the Perron expansion gives
\[
\lambda(\tau e^{i\varphi})^r
=
\exp\left(
i\nu r\varphi-\frac{\sigma^2r\varphi^2}{2}
+O(r|\varphi|^3)
\right).
\]
Each block’s other eigenvalues contribute an error tending to zero because \(\min_i r_i\to\infty\). No positive lower bound on \(r_i/r\) is needed. Bound (4), applied to the whole pattern, gives an integrable Gaussian majorant after rescaling. The rescaled integrands therefore converge in \(L^1\).

Fourier coefficient extraction now proves
\[
\boxed{
\tau^m\operatorname{occ}(U,w^m)
=
\frac{a_0}{\sqrt{2\pi\sigma^2r}}
\exp\left(-\frac{(m-\nu r)^2}{2\sigma^2r}\right)
+o(r^{-1/2}),
}
\tag{5}
\]
**uniformly in the integer \(m\)**. Uniformity follows because the remaining Fourier factor has modulus \(1\), independently of \(m\).

Set
\[
b=p\nu,\qquad V=p^2\sigma^2.
\]
In the central range, (5) gives the note’s formula with
\[
\Phi(z)=
\frac{p\sqrt b}{\sqrt{2\pi V}}
\exp\left(-\frac{bz^2}{2V}\right).
\]
Thus \(\Phi\) is positive, continuous, independent of the fixed insertions and endpoints, and tends to zero at both infinities.

For completeness, the remaining regimes are controlled as follows. When \(r\asymp n\), uniformity in (5) handles \(|n-br|/\sqrt n\to\infty\). When \(r=o(n)\), evaluate (1) at fixed \(t_+>\tau\), sufficiently close to \(\tau\), to obtain
\[
\tau^m\operatorname{occ}(U,w^m)
\le C(\tau/t_+)^m\lambda(t_+)^r,
\]
which is exponentially negligible. If \(r/n\to\infty\), the pattern eventually exceeds the input length and has no occurrences.

This completes (5.2), including its tails.

**The rest of Theorem B is correct.** The extraction of fixed bounded words and divergent periodic blocks in `WEAK55.md:64` follows by repeated subsequence selection from the bounded number of factors supplied by Theorem A.

After merging power insertions, suppose at least two long blocks remain. Every internal insertion then satisfies \(g(u_i)\le\theta\). The lower bound for a most frequent subsequence and the local-limit tails force its standardized displacement to remain bounded. Removing all internal insertions, while preserving the total number of \(v\)-blocks, gives
\[
\frac{\operatorname{occ}(u_0v^ru_j,w^m)}
{\operatorname{occ}(U,w^m)}
\longrightarrow
\frac1{\prod_{i=1}^{j-1}g(u_i)}
\ge\theta^{-(j-1)}>1,
\]
contradicting maximality. A zero leading insertion weight is already incompatible with the positive lower bound for a maximizer.

Finally, the conversion in `WEAK55.md:66` to the original endpoint bound is valid. Taking an integer \(N\ge2B/|v|\) and splitting the residual \(v\)-blocks between the two endpoints gives endpoint lengths at most \(|v^N|\).

Therefore Theorem B, including its stronger assertion about **every** most frequent subsequence for sufficiently large \(m\), follows.

**The original 455-class verifier has a genuine rigor gap.** In `batch55.py:73–78`,
```python
ratio = max(... / ...) - 1
Dl = max(... / ...)
tau = (Dl**.5-1)/(Dl**.5+1)
dl = ...
d = int(dl*S)+1
```
uses floating-point division, square root, subtraction, and multiplication in constructing the authoritative enclosure.

A rigorous justification must bound:

- rounding in the ratios and the subtraction of \(1\);
- rounding in the square root and contraction coefficient;
- the resulting lower bound on \(1-\tau\);
- conversion of the floating quantity `dl*S` to an integer enclosure.

Adding \(1\) after floating multiplication is not, by itself, directed rounding of the exact product. The padding constants and observed margins could support an explicit floating-point error analysis, but none is supplied.

The other uses of floating point are different. The initial root estimate and the bisection heuristic are harmless because `batch55.py:69–70` independently checks the final Collatz–Wielandt inequalities. Likewise, the LP and coefficient inflation are witness searches: `batch55.py:92–94` subsequently check the rational coefficients by integer arithmetic.

I replaced the eigenvector enclosure with the following exact argument. Let \(\underline P,\overline P\) enclose the positive support restriction at the unknown root, and let \(y>0\) be the trial vector. Compute exactly
\[
R=
\frac{\max_i(\overline Py)_i/y_i}
{\min_i(\underline Py)_i/y_i}-1.
\]
Let \(K\) be an exact upper bound for its projective cross-ratios, and choose an integer \(H\ge\sqrt K\), verified by integer multiplication. Birkhoff contraction gives
\[
d_H(y,y_*)\le
\log(1+R)\frac{H+1}{2}
\le E:=R\frac{H+1}{2}.
\]
Normalize one coordinate of \(y_*\) to the corresponding coordinate of \(y\). If \(E<1\), then
\[
(1-\delta)y\le y_*\le(1+\delta)y,
\qquad
\delta=\frac{E}{1-E},
\]
because \(e^E\le(1-E)^{-1}\). All quantities and final grid conversions are computed exactly.

The repaired checker certified every saved input:

| Period | Classes | Exactly certified |
|---:|---:|---:|
| 2 | 1 | 1 |
| 3 | 1 | 1 |
| 4 | 2 | 2 |
| 5 | 3 | 3 |
| 6 | 5 | 5 |
| 7 | 8 | 7 |
| 8 | 14 | 14 |
| 9 | 21 | 21 |
| 10 | 39 | 39 |
| 11 | 62 | 62 |
| 12 | 112 | 111 |
| 13 | 189 | 189 |
| **Total** | **457** | **455** |

Exhaustive enumeration from binary words independently confirmed the coverage. The missing representatives are exactly
\[
0001011,\qquad 000100111011.
\]

For the newly verified combinations, the largest coefficient sum is exactly
\[
\frac{999998550008371}{10^{15}}<1.
\]
The largest certified relative error for a base Perron vector is
\[
\frac{20886068309553558573}
{556265738027040932522915350673}
<4\cdot10^{-11}.
\]
These are exact rational bounds, not floating acceptance thresholds.

The rational combinations were saved and then replayed without NumPy, SciPy, or an LP solver. The replay passed **455/455**. Shifted-root, changed-cycle, missing-positive-vertex, zero-extra-vertex, and corrupted-rational-witness controls were rejected.

Thus the assertion that these 455 classes satisfy Conjecture 5.5 is now supported rigorously, although the original verifier alone did not establish it.

**The period-16 certificate meets Theorem A’s hypotheses.** For
\[
w=0010110110110100,
\]
I freshly reran the independent rational-interval checker from REQ-418. It confirmed:

- 31 nonnegative dual functionals, including a strictly positive one;
- 14 exact cycle edges;
- all 48 remaining edges contracting, with coefficient sums at most
  \[
  \theta_0=\frac{1099292869017}{1099511627776}<1.
  \]

Exact interval separation also confirmed that all 31 functionals are distinct.

This already proves the dual version of Theorem A: start from a positive functional dominating \(\mathbf1^{\mathsf T}\), expand while reading the pattern backwards, and evaluate at \(e_p\). Reversing the resulting periodic factors restores the original cycle classes.

One can additionally obtain the literal column certificate (P), rather than relying only on that dual formulation. Here is an explicit construction.

Write
\[
A_a=P_aB,
\]
where \(P_a\) is the letter projection, and let \(J\) reverse positions. Palindromicity of \(w\) gives
\[
JA_a^{\mathsf T}J=BP_a.
\]
For each dual functional \(d_i\), set
\[
z_i=Jd_i^{\mathsf T}.
\]
A dual inequality becomes
\[
BP_az_i\le\sum_j\mu_jz_j.
\]

Call \((i,a)\) good when it is one of the 14 exact dual cycle edges. Set
\[
t=\frac{20001}{20000},\qquad
c_{i,a}=
\begin{cases}
1,&(i,a)\text{ good},\\
t,&\text{otherwise},
\end{cases}
\qquad
U_{i,a}=c_{i,a}P_az_i.
\]
These give 62 labelled nonnegative column states.

If a good dual edge sends \(i\) to \(j\), then
\[
A_bU_{i,a}=\frac1{c_{j,b}}U_{j,b}.
\]
This is a cycle equality when \((j,b)\) is good; otherwise its coefficient is \(1/t\). For a bad pair,
\[
A_bU_{i,a}
\le
\sum_j\frac{t\mu_j}{c_{j,b}}U_{j,b},
\]
whose coefficient sum is at most \(t\theta_0\). Exact arithmetic verifies
\[
t\theta_0<\frac1t=\frac{20000}{20001}<1.
\]
Thus every nondesignated transition contracts with
\[
\boxed{\theta'=\frac{20000}{20001}.}
\]

To supply a strictly positive vertex, let \(N=62\) and append
\[
U_+=\frac{\theta'}{2N}\sum_{i,a}U_{i,a}.
\]
It is strictly positive, and each of its images has a representation of coefficient sum at most \(\theta'/2\).

The two resulting cycle words are cyclic shifts of the reversals of the original dual cycles. Their cyclic classes are precisely those of
\[
1011000,\qquad1101000.
\]
Exact interval checks separated every constructed cycle state from all other lifted states. Repeated noncycle states, if any, can be merged.

This constructs a column certificate with **at most 63 vertices**, so the period-16 word satisfies Theorem A’s original hypotheses. Its counterexample to Conjecture 5.5 therefore also establishes that the single-cycle restriction in Theorem B cannot simply be replaced by two cycles.

**The k=3,4 upper bounds pass independent exact recomputation.** My checker does not import the supplied `verify.py`. It reconstructs every vertex in all \(p\) coordinates and uses
\[
D=\mathrm{num}^p-\mathrm{den}^p,\qquad
Q_d=\mathrm{den}^d\mathrm{num}^{p-d},
\]
so every transfer coefficient is exactly \(Q_d/D\).

It checks nonnegative integer data, support positivity, complete transition coverage without duplicate edges, coefficient sums, and every coordinate inequality after clearing denominators.

| Certificate | Word | Vertices | Transition inequalities | Certified bound |
|---|---|---:|---:|---:|
| `k3p18.json` | `002122021011210201` | 121 | 363 | \(\mu_3\le137300/100000=1.3730\) |
| `k4p16.json` | `2031320213012310` | 82 | 328 | \(\mu_4\le129150/100000=1.2915\) |
| `k3p3.json` | `012` | 3 | 9 | \(\mu_3\le146558/100000=1.46558\) |

All passed. The independent checker examined respectively 6,534, 5,248, and 27 full-coordinate inequalities, including trivial zero coordinates.

For each certificate, four broken controls were rejected: lowering the claimed bound, deleting an edge, replacing a right-hand combination by zero, and inserting a negative coefficient. I also ran the frozen `verify.py` successfully on all three files and checked that it is byte-identical to the verifier cited in the note.

The invariant downward hull bounds all products at \(x=\mathrm{den}/\mathrm{num}\). Hence every pattern satisfies
\[
\operatorname{occ}(u,w^m)\le C(\mathrm{num}/\mathrm{den})^{pm},
\]
which proves the displayed upper bounds. The floating spectral estimates in `NOTE.md:7–9` are not needed for these conclusions.

**The author’s correction does not affect these results.** The statement in `WEAK55.md:82` that `0001011` shows no sign of contradicting Conjecture 5.5 should be withdrawn as requested. Neither theorem uses that observation, and `0001011` is one of the two classes excluded from the 455-certificate application. The exact coverage check confirms this independently.

I did not reproduce the reported “32 of 140” interior-insertion count. It is unnecessary for this review. Infinitely many violations remain conjectural; finite insertion-family comparisons alone do not prove that assertion or identify global maximizers.

**Reproducibility record.** The working folder contains the following programs and their logs:

| Artifact | Purpose |
|---|---|
| `check_455.py` | Exact Perron enclosures and certificate verification; LP used only to propose rational witnesses |
| `checked_455_witnesses.json` | Saved rational combinations for all 455 classes |
| `replay_455.py` | Standard-library-only exact replay of all 455 witnesses |
| `check_455_controls.py` | Broken-input controls |
| `check_residue.py` | The 4,175 independent direct-DP comparisons |
| `check_period16.py` | Fresh rerun of the REQ-418 rational-interval checker |
| `check_period16_graph.py` | Exact separation of the dual states |
| `check_period16_primal.py` | Checks supporting the explicit column-certificate construction |
| `check_k34.py` | Independent full-coordinate integer checker |
| `frozen_verify_k34.log` | Successful runs of the frozen supplied verifier |

The required changes to the mathematical write-up are to clarify the cycle-state convention, expand (5.2) with the uniform argument above, replace the authoritative floating eigenvector enclosure by a proved enclosure, and remove the superseded observation about `0001011`. With those repairs, both theorems and all requested certificate applications are established.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about earlier notes (`WEAK55.md` and a `NOTE.md` on three and four letters, not included), written before the text of [AMR-2026-026](../papers/most-frequent-subsequences-short-periods/paper.md). Theorems A and B, Lemmas 1 to 3 and the certificate (P) have the same names in the paper. (5.1) of the note is Step 1 of the proof of Theorem B, and (5.2) is Lemma 4, with the argument supplied here; the bounds for three and four letters are in Section 9. The report leaves open whether the conjecture fails for `0001011`; this is Theorem E of the paper, see ANS-445. The programs `check_455.py`, `replay_455.py` and `check_k34.py` and the file `checked_455_witnesses.json` are included in [`census`](../papers/most-frequent-subsequences-short-periods/census/check_455.py) and [`k34`](../papers/most-frequent-subsequences-short-periods/k34/check_k34.py); only the paths of the input files were changed. The other programs written for the review and the original `batch55.py` are not included. The report above is unchanged. SHA-256 of the original report: `92f644f96338cba824a0862399ebff9677044d6e3051b7df74bf5d220c12ec07`.
