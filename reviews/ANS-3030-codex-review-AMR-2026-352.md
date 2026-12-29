# Referee report on *A counterexample to first-order pairing of spurious OPUC zeros and electrostatic partner zeros*, version 1

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on the revised draft of [AMR-2026-352](../papers/opuc-partner-collision/paper.md), version 1, in a separate session of the same kind of system as the author. The author strengthened phase convergence and the estimate against every partner. The referee and a separate overlap reviewer checked the revised argument and reproduced the six counts and four numerical examples. The publication edits received no further referee review. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `71e9840c2e7546009e46b16db3e0a16cb114af6e33946a7a5d430bf8969711ae`.

CORRECT

**PROVED — The first-order pairing assertion fails for a single fixed weight.** The construction in `paper.md`, lines 79–166, gives an infinite subsequence along which two simple OPUC zeros approach \(1/2\) and neither can be paired with any electrostatic partner zero to the accuracy required by Conjecture 1. The minimum scaled error tends to \(\sqrt5/2-1\). I found no gap in the proof.

**PROVED — The separated-limit assertion and the three-node example are correct.** The first-order formula holds at every simple interior zero of the limiting rational function, including zero. For the Figure 3 example, the interior counts in order of \(n\bmod 6=0,1,2,3,4,5\) are \(1,1,2,0,1,1\).

**COMPUTED — Both supplied programs reproduced their saved outputs.** I independently checked all twelve isolating disks and recovered all four rows of the collision table by solving the original weighted moment equations. I also tested one common pair of angles at three degrees.

**OPEN — General counting.** The counterexample refutes the proposed first-order displacement. The general equal-cardinality assertion remains unresolved by this argument.

## 1. Source and scope — CORRECT, PROVED

**Lines 9–25, 51–58, 166–168, 180 and 225.** I read the relevant sections of Orive, Sánchez-Lara and Seco, including the determinant, the weight classes, Theorem 4.1, Conjecture 1, the argument after (33), and Figure 3. The conjecture uses the sign and the partner variable shown in the manuscript. Its statement imposes no separation hypothesis. The discussion following (33) introduces separation when estimating the contribution of the other OPUC zeros. The source discusses exceptional zeros asymptotically and uses subsequences, including residue classes. The four distinct nodes in two conjugate pairs satisfy (19) and (24) with every exponent equal to one. [Source [1], pp. 5, 10–15 and 19–22](https://arxiv.org/pdf/2507.15488v1#page=20)

There is a sign inconsistency within the source. The text on p. 21 uses \(n(\xi+\xi/n-s)\), whereas the Figure 3 caption on p. 22 uses \(n(\xi-\xi/n-s)\). The former differs from the conjecture’s \(n(\xi-s)+s\) by \(\xi-s\), which tends to zero for a convergent local pair. The manuscript correctly follows the displayed conjecture. The source’s approximate limits for \(n\equiv2\bmod6\) also agree with the manuscript’s last row. [Source [1], pp. 20–22](https://arxiv.org/pdf/2507.15488v1#page=20)

The theorem states the fixed-weight and subsequence quantifiers correctly. The release has no separate abstract making a stronger assertion.

## 2. Exact zero equations — CORRECT, PROVED

**Lines 29–49.** With the unweighted inner product linear in its first argument, the identity
\[
\langle p,K_N(\,\cdot\,/a_j)\rangle=p(a_j)
\]
holds for \(\deg p<N\) by comparing coefficients. The first \(m\) columns of the Vandermonde matrix already give full row rank because \(N=n+m\ge m\) and the nodes are distinct. Thus the Gram system has a unique solution. Its equations give \(P(a_i)=0\), so \(P/f\) is monic of degree \(n\). For \(0\le k<n\),
\[
\langle P/f,z^k\rangle_w=\langle P,z^kf\rangle=0.
\]
The last equality follows from \(\deg(z^kf)<N\) and the vanishing of \(z^kf\) at every node. Positive definiteness gives uniqueness.

Expanding the geometric sum gives
\[
P=z^N(1+J)-H/N,\qquad Q=fP=z^NU-V/N.
\]
Each factor \(f/(1-z/a_j)\) is a polynomial of degree \(m-1\). Consequently \(U\) is monic of degree \(m\). If \(V\equiv0\), taking residues of \(H\) forces every \(c_j=0\), contradicting the system.

**Lines 51–68.** On the circle, \(\overline{t-a_j}=-(t-a_j)/(ta_j)\). This gives the stated \(\gamma\) and leaves only a constant multiplier in (21). In the exterior integral the polynomial \(U\) contributes zero. For each \(0\le k\le m-1<N\), the residue of \(t^{k-N}/(t-z)\) at zero is \(-z^{k-N}\). The minus sign in \(-V/N\) therefore gives the positive factor \(2\pi i/N\) in line 55.

Using \(q=z^{-N}V\), \(\Phi_n=Q/f^2\) and \(B_n=2zf'-Nf\) in the source determinant cancels both logarithmic derivative terms and gives
\[
A(\Phi_nq'-\Phi_n'q)-B_n\Phi_nq
=\frac{z^{1-N}}f(QV'-Q'V)
=\frac{z(UV'-U'V)-NUV}{f}.
\]
At each nonzero node \(Q=Q'=0\), so \(f\) divides the last numerator. For \(l=\deg V\), its coefficient at degree \(m+l\) is \((l-m-N)\mathop{\mathrm{lc}}\nolimits(V)\ne0\). This proves the degree bound even if the top coefficient of \(V\) vanishes. The determinant uses the exterior second-kind function as in [source [1], (7), (21), (22) and (26)](https://arxiv.org/pdf/2507.15488v1#page=14).

**Lines 70–77.** For fixed \(m\) and node separation at least \(\delta>0\), each off-diagonal kernel entry has modulus at most \(2/\delta\). The normalized matrix is \(I+O(N^{-1})\) in row-sum norm. Its inverse has the same estimate, giving \(Nc_j=a_j^N+O(N^{-1})\). On \(|z|\le\rho<1\), the \(k\)-th derivative of each kernel denominator inverse is bounded by \(k!/(1-\rho)^{k+1}\). These estimates justify the stated derivative bounds and ensure \(1+J\ne0\) there for large \(N\). Substitution gives the factors \(-Nf\) and \(-Nf(1+J)\) in line 77, so the two equations preserve multiplicity.

## 3. Double zero and adjustable phases — CORRECT, PROVED

**Lines 81–96.** The map \(a=(1+rb)/(b+r)\) is injective since \(1-r^2\ne0\). For \(|b|=1\) the numerator and denominator have equal modulus, and \(\Im a=-d\,\Im b/|b+r|^2\). This verifies the specified branches and four distinct nodes. Direct substitution gives
\[
\frac{b}{1-z/a}=\frac{b+rb^2}{(1-rz)(1-bu)}.
\]
In the geometric series the powers \(b^{k+1}\) and \(b^{k+2}\) first survive at \(k=3\) and \(k=2\), respectively. Each then gives a factor \(-4\), followed by alternating signs every four steps. Thus
\[
h=-\frac{4u^2(u+r)}{(1-rz)(1+u^4)}.
\]
Since \(u'(r)=1/d\) and \(u+r=dz/(1-rz)\), the quadratic coefficient at \(r\) is \(-4r/d^3=-128/27\), and zero is a simple root.

**Lines 98–105.** Differentiating the conjugate-pair sums with respect to their phases gives the two imaginary-part rows with the indicated factors. After the stated row operation the determinant is
\[
(q+r)(-1+rq)-(q-r)(1+rq)=-2q(1-r^2).
\]
It is nonzero. The real implicit function theorem applies. Shrinking the angle ball preserves node separation, invertibility and the bound on \(C\). A small fixed circle around zero retains one zero by Rouché. The double zero at \(r\) and this simple zero exhaust the degree-three numerator bound.

## 4. One fixed weight — CORRECT, PROVED

**Lines 109–131.** The essential derivative estimate holds in the lifted variable \(v\). For nodes indexed by signs \(\epsilon_i,\epsilon_j\) and angle indices \(p_i,p_j\),
\[
(a_i/a_j)^N
=\exp i\bigl(\epsilon_i(\psi_{p_i}+v_{p_i})
             -\epsilon_j(\psi_{p_j}+v_{p_j})\bigr).
\]
Its first \(v\)-derivatives are bounded by two, including when both nodes come from the same pair. The derivatives of \(a_i/a_j\) are \(O(N^{-1})\). Separation thus bounds the normalized off-diagonal entries and their first derivatives by \(O(N^{-1})\). The inverse derivative formula gives the same error for the inverse relative to the identity. The right-hand side is exactly the lifted phase vector. The rational factors and their first two \(z\)-derivatives are uniformly smooth near \(r\). This proves the claimed \(C^1\) convergence, including the \(C_N/N^2\) term. Conjugation permutes the system with its conjugate, so uniqueness makes both real constraints real-valued.

For \(L=DM(0)\), choose a closed ball of radius \(\eta>0\) on which \(\|I-L^{-1}DM\|<1/4\). Eventually the corresponding bound for \(M_N\) is \(1/2\) and \(\|L^{-1}M_N(0)\|<\eta/2\). The contraction therefore maps the ball into itself and its fixed point tends to zero. At that point the first two residuals in lines 112–113 vanish, and \(C_N\to C(\theta^*)\) gives the third strict inequality. The lift tends to the chosen interior point, so this works for every sufficiently large \(N\) in each prescribed open ball. The threshold may depend on the ball.

**Lines 133–139 and 166.** Each stage involves only one new degree. Continuity allows a positive-radius closed ball inside the preceding interior on which the new strict inequalities persist. Containment preserves every earlier inequality. Shrinking diameters give a unique common angle pair, with all degrees evaluated at that pair. The additional phase condition in line 166 can be imposed at the same stage by increasing \(N\) first and shrinking the new ball afterward. This also ensures convergence to the intended branch of phases. No uniform lower bound on the radii or upper bound on successive degree ratios is used.

## 5. Collision, matching and simplicity — CORRECT, PROVED

**Lines 143–164.** The third inequality keeps \(C_N\) bounded and bounded away from zero. On a convergent subsequence, Taylor’s formula uniformly for \(|t|\le T\) gives
\[
N^2H(r+t/N)=N^2H(r)+NH'(r)t+C_Nt^2+O_T(N^{-1}),
\quad
NH'(r+t/N)=NH'(r)+2C_Nt+O_T(N^{-1}).
\]
The first two inequalities give the claimed limits. For \(\rho\in(r,1)\), eventually \(|r+t/N|\le\rho\), so \(N^3\rho^N\to0\). The contribution of \(NzHJ'/(1+J)\) is \(O_T(N^{-2})\). The limits for \(N^2F,N^2G\) are consequently \(C(t^2-1)\) and \(C(t^2-t-1)\).

Rouché on arbitrarily small circles around the simple limiting roots gives the four scaled limits and simplicity. The circle \(|t|=3\) counts two of each. Writing \(X=N(\xi-r)\) and \(Y=N(s-r)\), the exact error is
\[
n(\xi-s)+s=\frac{n}{N}(X-Y)+r+\frac{Y}{N}.
\]
Its four limits are \(\sigma-\tau\sqrt5/2\), so the minimum absolute limit is \(\sqrt5/2-1\). For any other partner, \(|Y|\ge3\), hence
\[
|n(\xi-s)+s|
\ge \frac{n-1}{N}\,3-\frac nN|X|-r.
\]
The lower bound tends to \(3/2\). This also excludes matches that change with the degree.

**Lines 166–168.** With the extra phase condition, both equations converge on compact subdisks to the same \(h\). Its third simple zero gives one simple zero of each equation in a fixed disk disjoint from the collision. These three partner zeros exhaust the degree bound. For a zero \(\xi\) of \(\Phi_n\), put \(p=\Phi_n/(z-\xi)\). Orthogonality gives
\[
\xi=\frac{\int_{\mathbb T}t|p(t)|^2w(t)\,|dt|}
          {\int_{\mathbb T}|p(t)|^2w(t)\,|dt|}.
\]
The measure is positive on arcs, giving \(|\xi|<1\). At a multiple zero both \(\Phi_n\) and \(\Phi_n'\) vanish, so the polynomial identity for the determinant forces a partner zero there. Every partner location is already covered by regions with only simple OPUC zeros or no OPUC zero. Thus all OPUC zeros are simple for large selected degrees. The nearby companion contributes \(1/(\xi_+-\xi_-)\sim N/2\) to the sum in (33), which explains the failure of the separation argument.

## 6. Separated limits and Figure 3 — CORRECT, PROVED and COMPUTED

**Lines 172–178.** Distinct poles with nonzero residues ensure \(h\not\equiv0\). Uniform convergence on the specified boundaries gives equal local counts. At a simple interior zero, \(\xi\to\lambda\), \(NH(\xi)=O(N^2\rho^N)\), and \(H'(\xi)\to h'(\lambda)\ne0\). Expanding at \(\xi+t/N\) gives
\[
\frac{NG(\xi+t/N)}{H'(\xi)}
=t-\xi+o(1)
\]
uniformly on bounded \(t\)-sets. Rouché near \(t=\lambda\) yields \(N(s-\xi)\to\lambda\). The formula also holds for \(\lambda=0\), since the division uses \(H'(\xi)\).

**Lines 180–204 and 208, `disks.py` lines 7–64.** For the three nodes, the reciprocal sum is \(1-a\) and their product is \(a^2\). Thus the linear coefficient is \(p_{j-1}-(1-a)p_j\) and the quadratic coefficient is \(a^{-2}p_{j+1}=-ap_{j+1}\). Reducing powers using \(a^2=a-1\) gives all six triples printed in the manuscript.

My independent integer check expanded
\[
\sum_b b^j\prod_{d\ne b}(1-z\bar d)
\]
directly at the twelve centers. I used \(D=10^{15}\) and \(866025403784438/D\) as a lower approximation to \(\sqrt3/2\), with error less than \(1/D\) by squaring. Each approximate node has modulus at most one. For \(|z|<3\), telescoping the factors bounds the value error by \(3(16j+24)/D\le312/D\) and the derivative error by \(3(8j+14)/D\le162/D\). Integer squared-norm comparisons with these margins gave \(|P_j(c)|<0.0018\) and \(|P_j'(c)|>2.82\) throughout.

| \(N\bmod6\) | \(n\bmod6\) | Centers in units of \(10^{-3}\), as ordered pairs | Interior count |
|---:|---:|---|---:|
| 0 | 3 | \((2036,-1254),(-36,1254)\) | 0 |
| 1 | 4 | \((156,1503),(-156,-349)\) | 1 |
| 2 | 5 | \((-1725,1573),(725,159)\) | 1 |
| 3 | 0 | \((-316,289),(1316,289)\) | 1 |
| 4 | 1 | \((68,658),(-1068,-2390)\) | 1 |
| 5 | 2 | \((356,-219),(-23,797)\) | 2 |

The radius-\(0.01\) circles in each row are disjoint and avoid the unit circle by the center bounds. Even the manuscript’s weaker bounds give a linear term exceeding \(0.02\) against a remainder below \(0.0053\). Each disk therefore contains one simple zero. Local uniform convergence excludes any other interior accumulation point in that class. This proves the stated asymptotic pairing for all six classes.

## 7. Finite collision checks — CORRECT, COMPUTED

**Lines 210–221, `collision.py` lines 26–134.** Double vanishing at the four nodes enforces divisibility by \(f^2\). For the resulting monic quotient, the coefficient at degree \(m+k\) of \(Q\) is proportional to its weighted moment against \(z^k\), \(0\le k<n\). The gap forces all these moments to vanish. Uniqueness of the monic orthogonal polynomial and disjoint coefficient blocks give uniqueness of the eight unknowns. The numerical constraint uses \(C_0\), while the infinite construction uses \(C_N\). The manuscript states this distinction correctly.

I tuned the angles using the kernel system at 100 decimal digits. Independently of Hermite interpolation and the supplied recurrence, I formed \(w_k=\sum_j f_{j+k}\overline{f_j}\) for \(0\le k\le4\) and solved the banded positive definite Toeplitz equations by Cholesky factorization. For these real symmetric weights let \(\mu_i=\int t^{-i}\Phi_n(t)w(t)\,d\theta/(2\pi)\). The exterior transform up to scale is \(z^{-n}\sum_{k=1}^4\mu_{-k}z^{-k}\), since the preceding \(n\) moments vanish. I used this in (26), interpolated at \(2,-2,3,-3\) and checked at \(4\). The maximum absolute orthogonality residual was below \(1.4\cdot10^{-99}\) and the fifth-point discrepancy below \(3\cdot10^{-97}\) over the four degrees.

| \(n\) | \(X_-\) | \(X_+\) | \(Y_-\) | \(Y_+\) | Minimum error |
|---:|---:|---:|---:|---:|---:|
| 200 | −1.004315 | 0.981605 | −0.621616 | 1.620625 | 0.118546 |
| 400 | −0.983149 | 0.972409 | −0.602860 | 1.602785 | 0.120168 |
| 800 | −1.001932 | 0.996121 | −0.619691 | 1.619304 | 0.118068 |
| 1600 | −1.001853 | 0.998933 | −0.619656 | 1.619448 | 0.117958 |

At \(n=200\) I also obtained \(-0.62160427934674\) upon replacing \(U\) by \(f\), compared with \(-0.62161635271973\) from the determinant. The supplied recurrence, exterior expansion and rejection tests all ran successfully. Both programs’ standard outputs matched their respective saved files exactly, and all seven listed SHA-256 checks passed.

**Additional fixed-angle test — COMPUTED.** At 245 decimal digits I successively lifted the reference phases nearest the preceding angles for \(N=204,10^{12},10^{54}\), solving \(H(r)+H''(r)/(2N^2)=H'(r)=0\) at each stage. I rounded the final angles to 230 decimal places and used that same pair at all three degrees. For reproducibility the angles are \(-A/10^{230},-B/10^{230}\) radians with

```text
A = 27329237454950362890674010286711760931320685062406526056850125001922253418334870260447713474438547258329399612079308033481925376107980558113231456361771101661823936655754119713882050020908049864820241460816435564342105656865722792
B = 134357118185237937128164367134102043714410113008458954992675920877292273388902263943482650434635112957899597246522461817391316925710426728261063263328811057119085194722075471314073361055200990053103395392875705258684585640317330787
```

| \(N\) | \(\lvert N^2H(r)+C_N\rvert\) | \(\lvert NH'(r)\rvert\) | \(C_N\) | Minimum error |
|---:|---:|---:|---:|---:|
| \(204\) | \(4.42\cdot10^{-5}\) | \(3.21\cdot10^{-7}\) | −4.810215 | 0.1177685540 |
| \(10^{12}\) | \(8.46\cdot10^{-18}\) | \(9.64\cdot10^{-30}\) | −4.638630 | 0.1180339887 |
| \(10^{54}\) | \(9.67\cdot10^{-69}\) | \(3.18\cdot10^{-122}\) | −4.638630 | 0.1180339887 |

These are floating-point checks at three degrees. The nested-ball argument establishes the infinite assertion.

## 8. Source comparison — CORRECT, PROVED

**Lines 225–228.** Theorem 1(i) of [2] places an \(O(1/n)\) remainder inside the sum after extracting the \(1/n\) prefactor. Theorem 6 concerns interior accumulation points. At the tuned collision the scaled sum itself is of order \(N^{-2}\), so that displayed remainder alone does not resolve the two roots. The manuscript’s use of the exact kernel system and the partner determinant supplies the needed control. [Source [2], Theorems 1 and 6](https://arxiv.org/pdf/math/0605715)

## What failed

**COMPUTED.** In an initial fixed-angle stress test with \(N=204,10^{12},10^{42}\), the last adjustment left \(\lvert N^2H(r)+C_N\rvert\) about \(1.00\cdot10^{-6}\) at \(N=10^{12}\), above \(10^{-12}\). Increasing the last degree to \(10^{54}\) gave the successful test above. This illustrates why line 133 chooses the next degree after specifying the preceding ball. The proof requires no prescribed growth rate.

**PROVED.** I found no GAP or WRONG claim in the mathematical argument or in the stated scope of the finite checks.

## What I did not check

- I checked Conjecture 1 against the cited arXiv v1 text. The DOI resolver was inaccessible through the web tool. I verified the journal metadata from the [publisher’s listing](https://www.sciencedirect.com/science/article/pii/S0377042726003997) and did not compare the full journal text with the preprint.
- I checked the cited statements of [2] without auditing their full proofs. I did not audit the historical search log in line 230.
- I ran the two programs individually and compared their outputs. I did not run the wrapper in the read-only release directory because it creates temporary files there. The system rejected the requested `nice -n 15` priority adjustment. The individual calculations were short, single-process runs.
- I did not certify the floating-point collision calculations by interval arithmetic, produce explicit angles verified for infinitely many degrees, or resolve counting for general exponents.
