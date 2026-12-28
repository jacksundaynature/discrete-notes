# Independent referee report on *A single nondegenerate fold for spherical minimal annuli*

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-333](../papers/spherical-minimal-annuli/paper.md), version 1, in a separate session of the same kind of system as the author. The author replaced CE by (C−b)E in the auxiliary identity in §3. The revised tests check both cancellations separately and reject the old factor. The [confirmation review](ANS-2061-codex-review-AMR-2026-333.md) checked the repair and returned CORRECT. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. This heading, note and a final newline where needed are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `4aafa41ed447347e67c1ffe8f0e9a6e95b9841f13f0dcf4f7ab6ee44d6ca3105`.

GAP

**PROVED — The theorem is correct.** The proof as printed uses a false identity in `paper.md:110`. Replacing \(CE\) by \((C-b)E\) on that line repairs the argument. The displayed derivative formula immediately above it is correct. I found no further gap in the proof of uniqueness, nondegeneracy, or multiplicity.

**COMPUTED — Both numerical enclosures are correct.** I reproduced the release checks and independently enclosed the shooting residuals and derivative signs by Taylor integration. In the source parameter and in radians,

\[
0.397862445<a_*<0.397862450,\qquad
1.9968450374<R(a_*)<1.9968450855.
\]

**OPEN — Outside the conclusion.** The argument determines the scalar critical point on the first positive branch. It leaves the full Jacobi nullity and the higher branches in Problems 6.4 and 6.5 unresolved.

## 1. Source and scope

**CORRECT — PROVED.** `paper.md:9–17, 30–44, 125, 177`. I read the local copy of [Pigazzini, arXiv:2607.23534v5](https://arxiv.org/pdf/2607.23534v5), especially §5 and pp. 25–26. Problem 6.3 asks for the exact number and nondegeneracy of critical points of \(a\mapsto R(a)\) on \((0,1/2)\). The definitions in (14)–(17), (25), (28)–(30) agree with the manuscript, including the sign of \(a\), the cap center, the choice of first positive boundary point, and the branch of \(\arccos\). Lemma 5.2 identifies that point in \((0,\pi/2)\). Theorem 5.13 gives existence and isolation. Problems 6.4 and 6.5 have the separate scopes stated in the manuscript.

The description of the numerical maximum and reversed parameter convention agrees with [Naff–Zhu, Remark 1.3, pp. 3–4](https://arxiv.org/pdf/2512.12877#page=3). The relevant discussion continues onto page 4.

## 2. First boundary point and endpoint limits

**CORRECT — PROVED.** `paper.md:44–65`. Use \(b=2a,\ t=2s,\ r(b)=R(b/2)\), and write

\[
C=\cos t,\quad S=\sin t,\quad h^2=1-b^2,\quad
D=1+bC,\quad E=1+2bC+b^2,\quad q=b+C.
\]

Here \(h>0\), \(D\ge 1-b>0\), \(E=D^2+b^2S^2\ge(1-b)^2>0\), and \(1-bC>0\). Substitution in the original integral gives \(\beta_t=h/(\sqrt{2D}(1-bC))\). With \(z=\sqrt{D/2}\), differentiation of \(y=\sqrt\lambda\sin\beta\) gives

\[
G=-\frac{c\cos\beta+(aS/z)\sin\beta}{\sqrt\lambda}.
\]

For \(\alpha=\arctan(bS/(hz))\) in the principal branch, \(\cos\alpha>0\) and hence \(G=-c\cos(\beta-\alpha)/(\sqrt\lambda\cos\alpha)\). Differentiating the arctangent and using

\[
h^2D+2b^2S^2=(1-bC)E,\qquad
E-b(2CD+bS^2)=D(1-bC)
\]

gives \(\alpha_t=b(2CD+bS^2)\beta_t/E\). Therefore \(F=\beta-\alpha\) starts at zero and \(F_t=f=h\sqrt{D/2}/E>0\).

**CORRECT — PROVED.** `paper.md:65–80`. For \(k=(1-b)/(1+b)\) and \(x=\tan(t/2)\), put \(w=\arctan(kx)\). Then

\[
w_t=\frac{k(1+x^2)}{2(1+k^2x^2)}=\frac{h^2}{2E},
\qquad
F_w^2=\frac{2D}{h^2}
=1+\frac{k}{k^2\cos^2 w+\sin^2 w}.
\]

The positive square root \(W_k\) is continuous up to \(\pi/2\) for each \(k>0\). Substitution of \(\tan v\) gives

\[
\int_0^w W_k^2\,dv=w+\arctan(\tan w/k).
\]

At \(w=\pi/2\) this has limit \(\pi\). Thus \(W_k>1\) and Cauchy–Schwarz give \(\pi/2<F(b,\pi)\le\pi/\sqrt2\). At \(w=\pi/4\) the same inequality gives \(F\le\sqrt3\,\pi/4<\pi/2\). Consequently the first positive zero of \(G\) occurs at the unique \(T\in(0,\pi)\) with \(F(b,T)=\pi/2\). It is smooth by \(f>0\). At \(T\), \(U=k\tan(T/2)>1\), so

\[
q=(1-b)\frac{k-U^2}{k^2+U^2}<0,\qquad C<-b.
\]

In particular the later divisions by \(q\) are legitimate everywhere along this branch.

**CORRECT — PROVED.** `paper.md:75–84`. At the crossing, \(\beta=\pi/2+\alpha\), so \(\cos r=-\sqrt\lambda\sin\alpha<0\). Squaring gives

\[
\cos^2r=\frac{(1-bC)b^2S^2}{h^2D+2b^2S^2}
=\frac{b^2S^2}{E}.
\]

Since \(r\in(\pi/2,\pi)\), this fixes the sign and yields

\[
r=\frac\pi2+\arctan p,\qquad
p=\frac{bS}{D}=\frac{(1-k)U}{k+U^2}>0.
\]

As \(b\downarrow0\), \(p\le b/(1-b)\to0\). As \(b\uparrow1\), \(k\downarrow0\). For any fixed \(0<w<\pi/2\) and \(0<\delta<w\), \(W_k\to1\) uniformly on \([\delta,w]\), while \(\int_0^\delta W_k\le\sqrt{\pi\delta}\). Letting \(\delta\downarrow0\) proves \(F(b,t(w))\to w\). Hence the shooting angle eventually exceeds every such fixed \(w\), so \(U\to\infty\) and \(0<p\le1/U\to0\). The continuous extension of \(r\) to \([0,1]\) has value \(\pi/2\) at both ends and strictly larger values inside. An interior maximum exists.

## 3. Derivative and critical points

**WRONG — PROVED counterexample.** `paper.md:110` says “using \(h^2q-2bS^2=CE\).” In fact,

\[
h^2q-2bS^2
=(1-b^2)(b+C)-2b(1-C^2)
=(C-b)(1+2bC+b^2)=(C-b)E.
\]

The discrepancy from the printed right side is \(-bE<0\) throughout the open parameter range, including the shooting curve. For example, at \(b=1/2,\ t=\pi/2\), the two printed sides are \(-5/8\) and \(0\).

**GAP as written, CORRECT after the following repair — PROVED.** `paper.md:94–110`. Replace the quoted identity by \(h^2q-2bS^2=(C-b)E\). The logarithmic partial derivatives of \(f\) are

\[
\frac{f_b}{f}=-\frac b{h^2}+\frac C{2D}-\frac{2q}E,\qquad
\frac{f_t}{f}=-\frac{bS}{2D}+\frac{2bS}E.
\]

Consequently the left side of the transport equation divided by \(f\) reduces to

\[
\begin{aligned}
-b+2C+\frac{h^2C-2bS^2}{2D}
-\frac{2(h^2q-2bS^2)}E
&=b+\frac{h^2C-2bS^2}{2D}\\
&=\frac{CE}{2D}.
\end{aligned}
\]

The last equality uses \(2bD+h^2C-2bS^2=CE\). Multiplying by \(f\) and integrating from zero to \(t\) gives

\[
h^2f_b+\partial_t(2Sf)=\frac{hC}{2\sqrt{2D}},\qquad
h^2F_b=-2Sf+\frac{hJ}{2\sqrt2},\qquad
J=\int_0^t\frac{\cos v}{\sqrt{1+b\cos v}}\,dv.
\]

Both lower-end terms vanish. On each compact \(b\)-subinterval of \((0,1)\), the denominators are bounded away from zero for \(0\le t\le\pi\), justifying the differentiations. This repairs the only false algebraic step I found.

**CORRECT — PROVED.** `paper.md:112–125`. For \(u=\cos v\) of either sign, \(u/\sqrt{1+bu}\le u\), hence \(J(b,T)\le S\). Since \(E=2D-h^2<2D\), \(D<2\), and \(S>0\),

\[
4S\sqrt D/E>2S/\sqrt D>S\ge J.
\]

It follows that \(F_b<0\) and

\[
T'=\frac{2S-EJ/(2\sqrt D)}{h^2}>0.
\]

The partials of \(p\) are \(S/D^2\) and \(bq/D^2\), and \(1+p^2=E/D^2\). Thus

\[
r'=\frac{S+bqT'}E
=\frac{S}{h^2}(1-K),\qquad K=\frac{bqJ}{2S\sqrt D},
\]

using \(h^2+2bq=E\). The parameter conversion gives \(T'(b)=s_1'(b/2)\) and \(R'(a)=2r'(2a)\), consistent with Pigazzini (31).

**CORRECT — PROVED.** `paper.md:127–143`. At any zero of \(r'\), \(K=1\), \(J=2S\sqrt D/(bq)<0\), and \(T'=-S/(bq)\). Differentiating *along the shooting curve* at that point gives

\[
q'=1+\frac{S^2}{bq},\quad
D'=C+\frac{S^2}{q}=\frac Dq,\quad
\frac{S'}S=-\frac C{bq},\quad
\frac{J'}J=\frac{J_b}J-\frac C{2D}.
\]

In the last equation the endpoint term is \(CT'/(\sqrt D\,J)\). Its sign matters. By continuity \(q,J<0\) locally, so the logarithmic derivative is valid there. At \(K=1\) it gives

\[
\begin{aligned}
K'&=\frac1b+\frac1q+\frac{S^2}{bq^2}
+\frac{J_b}J-\frac C{2D}+\frac C{bq}-\frac1{2q}\\
&=\frac2b-\frac1{2q}+\frac{S^2}{bq^2}
-\frac C{2D}+\frac{J_b}J>0,
\end{aligned}
\]

because \(C=q-b<-b\) and \(J_b=-\tfrac12\int_0^T\cos^2v/(1+b\cos v)^{3/2}\,dv<0\). Hence \(r''=-SK'/h^2<0\) at every stationary point.

Two stationary points would both be strict local maxima. A minimum on the closed interval between them would lie in its interior, contradicting the strictly negative second derivative at every stationary point. Existence follows from §2. Continuity of \(r'\) and the local signs at the unique zero give the global sign assertions. Finally \(R''(a_*)=4r''(2a_*)<0\). Each of the two open monotone intervals maps bijectively onto \((\pi/2,R(a_*))\). This proves the full assertion at lines 11–17 without any finite sampling assumption.

## 4. Numerical certificate

**CORRECT — PROVED error bounds and COMPUTED enclosures.** `paper.md:19–24, 147–154, 156–173`, `programs/enclose.py:15–120`, `output/enclose.txt:1–8`.

At a shooting point, \(M=Sf-bqF_b=Ef r'\) since \(T'=-F_b/f\). The sign of \(M\) therefore determines the sign of \(r'\). I checked the following details of the rational certificate.

- **Integrands, lines 156–161 and code lines 31–57.** Both substitutions have absolute Jacobian \(2/(1+v^2)\). The reciprocal substitution reverses the second interval. Differentiating at fixed \(x\) gives \(g_b=gL\) as printed. At \(v=i/j,\ b=m/d\), let \(\ell=j^2+i^2,\ H=\pm(j^2-i^2),\ A_0=d\ell+mH,\ B_0=d\ell-mH,\ H_2=d^2-m^2\). Then
  \[
  g^2=\frac{2H_2d\ell j^4}{A_0B_0^2},\qquad
  L=-\frac{md}{H_2}+\frac{dH(2A_0-B_0)}{2A_0B_0}.
  \]
  These are precisely the integer expressions used. The reduced denominator of the segment length equals that of one minus the length, including length one, so the indexed nodes cover both stated segments.
- **Complex bounds, line 163.** For \(v=y+iz,\ |z|\le1/8\), the real part of \(P+Qv^2\) is \(P+Qy^2-Qz^2\), and the modulus is at most \(P+Qy^2+Qz^2\). Since \(Q/64<P/4\), the stated factors \(3/4,5/4\) follow. The numerator \(1-v^2\) has modulus at most \(1+y^2+z^2\). This proves the quoted quotient bounds. In particular \(|g|\le\sqrt{2(0.38)(25/3)}/(3/20)<17\) and \(|L|<0.8/0.36+25/6+25/3<15\). The analytic branches have positive-real-part arguments, and \(300\) bounds both integrands.
- **Quadrature, line 165 and code lines 43–57.** Cauchy's estimate gives \(24\cdot300\cdot8^4\) for the fourth derivative. Each segment has length at most one, so summing the two Simpson bounds gives \(2\cdot24\cdot300\cdot8^4/(180N^4)\) with \(N=32768\). This is about \(0.028422\) in the table's scaled units. The first floor costs less than \(\delta=10^{-22}\). The derivative error per node is at most \((|L|+1)\delta\), including negative products because Python integer division floors. The positive weights integrate constants exactly on total length at most two. Thus \(32\delta\) suffices.
- **Interval propagation, lines 167–173 and code lines 65–103.** Here \(x>1\) makes \(S,C\) decreasing. For \(C<-0.9,\ b<0.8\), \(C/(1-bC)<-1/2\). The checked upper bound on \(L\) is negative, so \(\beta_b\) decreases across each bracket. The code bounds \(\alpha_b\) by positive factors, using monotonicity of \(C/D\) in \(C\). Both \(q\) and \(F_b\) are negative throughout. Thus their product is largest at the pair of lower interval bounds and smallest at the pair of upper bounds, as required by lines 100–101. This covers the entire shooting bracket.
- **Angles and rectangle, lines 154, 173 and code lines 15–28, 106–120.** The 40-term sum ends with a negative term, and the next positive term bounds the error. Tangent addition gives the stated \(\pi/2\) identity with the correct quadrant. The exact checks enforce the series domains. Since \(x=\tan(T/2)\) increases with \(b\), the two outer \(x\)-values enclose the maximizing coordinate. The largest possible \(q\) is at the largest \(b\) and smallest \(x\), where it is negative. The two partial derivatives of \(p\) therefore give the stated opposite corners. Dividing the \(b\)-bounds by two gives the original \(a\)-bounds.

### Independent calculations

**COMPUTED — Direct profile test.** I wrote `profile.py` from the original \(z,\lambda,\beta,x_a,y_a,G_a\). I integrated in \(s\), solved \(G_a=0\) by bisection on \([\pi/(2\sqrt2),\pi/2]\), and used centered partial differences of \(G\) and \(\arccos x_a\) with step \(10^{-13}\) and 36 decimal digits. The numerical derivative was \(R_a-R_sG_a^{\rm partial}/G_s\), where the partial superscript denotes parameter differentiation of the boundary function. These are floating-point checks at seven parameters.

| \(a\) | \(s_1\) | \(R\) | Approximate \(R'\) |
|---:|---:|---:|---:|
| 0.01 | 1.122605974 | 1.586614008 | 1.57217 |
| 0.125 | 1.252604766 | 1.754658851 | 1.34668 |
| 0.25 | 1.380799952 | 1.904097149 | 1.01666 |
| 0.397862445 | 1.510763654 | 1.996845061502 | \(3.09995\cdot10^{-8}\) |
| 0.397862450 | 1.510763658 | 1.996845061502 | \(-4.12248\cdot10^{-8}\) |
| 0.49 | 1.568010379 | 1.837129026 | \(-8.09218\) |
| 0.4999 | 1.570791331 | 1.620706805 | \(-199.51443\) |

**COMPUTED — Independent integration of \(F,J\).** I wrote `independent.py` using 40-decimal `mpmath.iv` intervals. This check uses the corrected transport formula and a different quadrature from the release. For \(v=\tan(t/2)\), set \(H=1+v^2,\ A=1+b+(1-b)v^2,\ B=(1+b)^2+(1-b)^2v^2\). Substitution gives the two densities on \([0,x]\)

\[
F_x=\frac{\sqrt2\,h\sqrt A}{\sqrt H\,B},\qquad
J_x=\frac{2(1-v^2)}{H^{3/2}\sqrt A}.
\]

For each of the four endpoints I used 136 equal panels, \(v=m+du,\ d=x/272<1/16,\ -1\le u\le1\). For \(Y=\prod_i P_i^{r_i}\) of quadratic factors, I formed \(R_0=\prod_i P_i,\ L_0=\sum_i r_iP_i'\prod_{j\ne i}P_j\), and equated coefficients in \(R_0Y'=L_0Y\) through degree 24 of \(Y\). I integrated the even coefficients with weights \(2/(n+1)\), including the panel factor \(d\).

For the truncation bound, on \(|u|\le8\),

\[
|v^2-m^2|\le m+1/4\le \tfrac34(1+m^2).
\]

For \(H,A,B\), the constant coefficient in \(v\) is at least the coefficient of \(v^2\). Thus each factor stays within three quarters of its positive central value. Also \(|1-v^2|\le(7/4)(1+m^2)\). With \(A(m)\ge(1+m^2)/5,\ A(m)\le2(1+m^2),\ B(m)>3\), these bounds give \(|F_x|,|J_x|<100\) on the discs. Cauchy's coefficient estimate bounds either integrated tail by \(17\cdot100\cdot8^{-25}/(1-1/8)<10^{-17}\). I added that error on each side. Since \(J_x<0\) here, its endpoint enclosures bound \(J\) on the whole bracket. I split each bracket into 64 intervals and evaluated

\[
M=\frac{\sqrt{D/2}}h\left(S-\frac{bqJ}{2\sqrt D}\right)
\]

on each, taking the hull. The following outward-rounded results use \(10^{-11}\) units for the last three columns.

| \(b\) | \(x\) interval | Left residual | Right residual | \(M\) throughout |
|---:|---:|---:|---:|---:|
| 0.79572489 | [16.637580265, 16.637580270] | [−6.887, −6.886] | [6.396, 6.397] | [302.39, 306.10] |
| 0.79572490 | [16.637581325, 16.637581335] | [−9.402, −9.401] | [17.163, 17.164] | [−409.07, −401.64] |

The lower and upper radius corners respectively fell in \([1.99684503884,1.99684503885]\) and \([1.99684508407,1.99684508408]\). These reproduce the table inclusions and the strict inequalities in §1. The release's exact rational calculation supplies the certificate independently of the interval library used for this cross-check.

## 5. Geometric consequences and release checks

**CORRECT — PROVED from the cited source.** `paper.md:175–177`. In \(ds^2+z^2d\theta^2\), the length of any path to either boundary component is at least the absolute change in \(s\). A meridian realizes the smaller such change, \(s_1-|s|\). The farthest set is therefore exactly \(s=0\), with length \(2\pi\sqrt{1/2+a}\), strictly increasing in \(a\). An intrinsic isometry preserves this length, proving non-congruence for the two parameters. Pigazzini's Theorem 5.13(iii)–(iv) gives dimension one in the reflection-even rotational sector at a critical parameter and zero elsewhere. The uniqueness proof identifies that parameter. The manuscript correctly limits the claim to this sector. [Pigazzini, Lemma 5.12 and Theorem 5.13](https://arxiv.org/pdf/2607.23534v5#page=21)

**CORRECT — PROVED for the specific contextual descriptions checked.** `paper.md:179`. De Oliveira's Remark 3.5 discusses \(a<0\). Parise–Zhu's Theorem 9.2 imposes \(0<\vartheta<\pi/2\). The hyperbolic paper derives its boundary relation (8.1) using the Lorentz model. [De Oliveira, Remark 3.5](https://arxiv.org/pdf/2404.12304#page=10) · [Parise–Zhu, Theorem 9.2](https://arxiv.org/pdf/2609.17512) · [Hyperbolic catenoids, §8](https://arxiv.org/pdf/2610.35651)

**CORRECT — COMPUTED for the supplied release.** `run_checks.sh:1–28`, `README.md:9–16`, `programs/identities.py:19–43`, `programs/enclose.py:111–124`. I ran the script serially. All seven checksum entries matched, both outputs agreed with their reference text, and all four mutations failed at the specified checks. The two reproduced scaled \(M\) intervals were \([286,323]\) and \([-442,-369]\). The independent intervals above lie inside them.

## What failed

**WRONG — PROVED.** The auxiliary equality at `paper.md:110` fails for every \(0<b<1\). The release passes because `programs/identities.py:23–26` verifies the combined transport equation directly. It never asserts the false intermediate equality. Consequently `README.md:18`, “The calculations check the displayed identities and enclosures,” overstates coverage if read as covering every displayed identity. A precise replacement is “The calculations check the seven identities in `identities.py` and the numerical enclosures in `enclose.py`.”

**COMPUTED.** In `algebra.py` I tested \(b=i/21\) for \(1\le i\le20\) and \(x=j/8\) for \(1\le j\le200\) with exact fractions, using \(C=(1-x^2)/(1+x^2)\) and \(S=2x/(1+x^2)\). All 4,000 examples gave defect \(-bE<0\) and satisfied the combined transport equation. I also tested the critical logarithmic derivative substitution wherever \(q<0\) on this grid. A direct regression check for the repaired line is `check("auxiliary", H*q - 2*b*S2 - (C-b)*E)` in the notation of `identities.py`.

## What I did not check

**OPEN — Review limits.** I did not audit the search history at `paper.md:179–181`, the authorship and review-history metadata, or the proofs of all external geometric results cited by the source. I used Pigazzini's stated Jacobi-field theorem for the consequence at line 177. I did not verify every Python and SymPy version mentioned in the README, formally verify the arithmetic libraries, or compute the full nullity or higher-branch behavior. The web tool could not retrieve the primary v5 PDF, and `pdftotext` was unavailable. I read the local v5 PDF through `pypdf`, including the defining equations, branch selection, radius formula, cited geometric conclusions, and Problems 6.3–6.5.
