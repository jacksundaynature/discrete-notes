# Referee report on *Large discrete maximal norms for permutation-invariant convex bodies*, version 1

> *Editorial note (2026-12-30, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of version 1 of [AMR-2026-394](../papers/permutation-maximal/paper.md), version 1 in a separate session of the same kind of system as the author of the verified draft. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer checked all three constructions and independently enumerated the ternary grids in dimensions four through twelve. No further proof repair was required. The publication edits received no further referee review. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. The original report heading, where present, is replaced by the publication heading. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `b224238b1660face77b82e95f1a78f95ac54ecb556b16d74762e4f3f7510f8fa`.

CORRECT

## Results

**PROVED — CORRECT.** Theorem 2 alone answers Question 1.9 affirmatively. For every \(K\ge1\), take \(d=12\lceil8K^2\rceil\) and
\[
G=\left\{x\in\mathbb R^d:\max_i x_i-\min_i x_i\le1,\quad
\left|\sum_i x_i\right|\le d/6\right\}.
\]
The maximal operator restricted to \(1\le t<2\) has \(\ell^2\) norm at least \(K\). I found no missing case in the isotropic construction, the second polytope, the ellipsoid or the double cone. The abstract’s lower bounds follow with the stated quantifiers.

**COMPUTED — CORRECT.** I reproduced both saved outputs byte for byte and independently recomputed the principal finite examples, including the diagonal translates in the cone. The numerical checks supply no premise of the general proofs.

Line references below refer to `paper.md` in the reviewed release.

### 1. Source, definitions and scope — CORRECT, PROVED

**Lines 13–35, 184–185.** I compared the question with the saved v1 source and the online PDF. The quantifiers are \(\forall K>0\), then \(\exists d,G\). The body must be closed, centrally symmetric, convex and permutation invariant. The operator takes the full supremum over positive real radii on \(\ell^2(\mathbb Z^d)\). Independent sign changes are an additional condition in Definition 1.1. The source uses the normalized second moment of uniform volume measure without fixing the volume, and the discrete scale parameter uses the largest lattice \(\ell^1\) norm divided by \(d\). The averaging denominator includes zero. All these conventions agree. [Niksiński, Definition 1.1 and §§1.1–1.4, especially p. 6](https://arxiv.org/pdf/2608.17302v1#page=6)

The comparison in line 35 is accurate. The earlier ellipsoid has strictly increasing coordinate weights, and the direct sum in the source has different axial radii in different blocks. If \(ae_i\) belongs to a body and \(ae_j\) does not, its permutation hull acquires \(ae_j\). Dilating by \(1/a\) exhibits a change in the lattice denominator. Independent sign flips applied to \(A_k\) yield all \(2^k\binom dk\) signed vectors on those supports, including mixed signs for \(k\ge2\). This explains the loss of the two-layer concentration. [Bourgain, Mirek, Stein and Wróbel, §2.2](https://arxiv.org/pdf/1804.07679#page=9) · [Niksiński, §5, equation (5.5)](https://arxiv.org/pdf/2608.17302v1#page=23)

### 2. Lemma 1 and the binomial estimate — CORRECT, PROVED

**Lines 39–57.** Write \(S(x)=\sum_i x_i\), \(A_k=\{0,1\}^d\cap\{S=k\}\), \(b_k=\binom dk\), and \(D_t=tG\cap\mathbb Z^d\). For a positive integer \(N\), let \(B_N(s)\) consist of points of sum \(s\) whose last \(d-1\) coordinates lie in \([-N,N]\). Its size is \((2N+1)^{d-1}\), since the first coordinate is forced. Use \(f_N=1_{B_N(0)}\).

At \(x\in B_{N-1}(\sigma k)\), \(\sigma=\pm1\), every \(y\in\sigma A_k\) gives \(x-y\in B_N(0)\). Thus the chosen average is at least \(b_k/\#D_{t_k}\ge c\). For \(c>0\), disjointness of the \(2|I|\) output sets gives
\[
\frac{\|M_T^G f_N\|_p^p}{\|f_N\|_p^p}
\ge 2|I|c^p\left(\frac{2N-1}{2N+1}\right)^{d-1}.
\]
Take \(N\to\infty\) at fixed \(d\). For \(c\le0\) the conclusion is immediate by nonnegativity. This covers \(p=1\) and also \(d=1\). The scales need not be distinct.

For \(1\le r\le k\le d/3\), \(b_{r-1}/b_r=r/(d-r+1)<1/2\), including \(d=3k\). Summing the geometric majorant gives \(1+2\sum_{r=1}^k b_r<4b_k\).

### 3. Theorem 2 and Question 1.9 — CORRECT, PROVED

**Lines 61–81.** The inequalities defining \(G_H\) are linear after expanding the range and absolute value. They are strict at zero, and \(|x_i|\le1+H/d\). Permutations and global negation preserve them. For either stated height, \(2H\le d/3\) when \(d\ge36\). For the square-root height this follows from \(d^2\ge9(d+2)\).

The integers in \([H,2H)\) number \(\lceil2H\rceil-\lceil H\rceil\ge\lfloor H\rfloor\). For each such \(k\), \(t_k=k/H\in[1,2)\). Integer range at most \(t_k\) means range at most one. Without a zero entry all coordinates would have the same strict sign, giving \(|S|\ge d>k\). With a zero entry the vector is binary or its negative. Conversely every such vector of absolute sum at most \(k\) qualifies. Hence
\[
D_{t_k}=\{0\}\sqcup\bigsqcup_{r=1}^k(A_r\sqcup(-A_r)).
\]
The denominator estimate and Lemma 1 give \((2\lfloor H\rfloor)^{1/p}/4\).

For the dimension in the opening example let \(a=\lceil8K^2\rceil\). Then \(H=2a\), and the \(p=2\) bound is \(\sqrt a/2\ge K\). For \(0<K<1\), the identity average at a sufficiently small radius suffices. For a concrete boundary example, \(d=36,H=6\) gives \(k=6,\ldots,11\), including \(t=1\) and excluding \(t=2\).

**Lines 83–91, isotropy.** In orthogonal coordinates \(W=PX\) and \(Z=S(X)/\sqrt d\), the body is the product of \(P[0,1]^d\) and \([-H/\sqrt d,H/\sqrt d]\). Subtracting the minimum gives the unique representative with minimum zero. The faces so obtained overlap only where two coordinates attain the minimum. Projection is injective on each face direction space, with equal Jacobians by permutation symmetry. Uniform measure therefore results from choosing a uniform zero coordinate \(j\) and independent uniform \([0,1]\) entries elsewhere, then projecting.

For a transverse unit vector \(v\), the conditional mean and variance of \(v\cdot W\) are \(-v_j/2\) and \((1-v_j^2)/12\). Consequently
\[
\mathbb E(v\cdot W)^2=\frac{d-1}{12d}+\frac1{4d}=\frac{d+2}{12d}.
\]
The independent centered axial variable has second moment \(H^2/(3d)\). Equality holds at \(H=\sqrt{d+2}/2\), and polarization gives the claimed second-moment matrix.

### 4. Second polytope — CORRECT, PROVED

**Lines 93–100.** The inner cube of radius \(1/3\) gives deviations at most \(2/3\), and the defining inequalities imply \(|x_i|\le4/3\). For \(0<t<1\), integer differences have magnitude \(<2\), and \(|\bar y|\le t/3<1/3\) forces a zero by the same sign argument. A nonzero layer of size \(r\) satisfies \(r\le td/3<d/3\), so its maximum deviation is \(1-r/d\). Thus exactly \(d(1-t)\le r\le td/3\) occurs, with \(r\) a positive integer.

At \(t=3k/d\), the lower endpoint \(d-3k\) is positive and at most \(k\) precisely in the indicated integer range \([d/4,d/3)\). This interval has length \(d/12\ge1\), and for \(d=12m\) its integers are \(3m,\ldots,4m-1\). Bounding the denominator by the full range count through \(k\) proves line 97. For \(d=12,k=3\) the count is \(1+2\binom{12}{3}=441\).

### 5. Counting lemma and Theorem 3 — CORRECT, PROVED

**Lines 104–121.** Integrality gives \(\|y\|_1\le\|y\|_2^2\). At absolute sum \(m\) there are at most \(2^m\binom{d+m-1}{m}\) choices by weak compositions and signs. For \(k=1\), the count is one and the asserted upper bound is four. For \(k\ge2\), consecutive terms grow by \(2(d+m-1)/m>4\) through \(m=k-1\). Their sum is bounded by \(4/3\) times the last term. Cancelling products gives
\[
\frac{\binom{d+k-2}{k-1}}{\binom dk}
=\frac{k}{d-k+1}\prod_{i=0}^{k-2}\frac{d+i}{d-i}
\le\frac{4k}{3d}\exp\!\left(\frac{(k-2)(k-1)}{d-k}\right)
<\frac{8k}{3d}.
\]
Indeed \(d\ge2k^2\) implies \(k-1<d/4\) and \(d-k-2(k-2)(k-1)\ge5k-4>0\). The combined coefficient is \((4/3)(8/3)2^{k-1}=(16/9)2^k<2\cdot2^k\), as required.

**Lines 123–131.** The form has eigenvalues \(1/2\) axially and \(1\) transversely. For \(m=\|y\|_2^2\), membership at \(t_k^2=k-k^2/(2d)\) gives \(m\le2k<d\). Since \(|S(y)|\le m\), the form is at least \(m-m^2/(2d)\), strictly increasing in \(m\) up to \(d\). Thus \(m\le k\). Equality requires \(|S|=m\), which forces all nonzero entries to have magnitude one and the same sign. Both extreme layers attain equality. All other points have \(m<k\).

It follows that the maximum lattice \(\ell^1\) norm is exactly \(k\), so \(k/d\le d^{-1/2}\). The counting lemma applies because \(d\ge2k2^k\ge2k^2\). It leaves at most \(b_k\) other points. Lemma 1 gives \((2n)^{1/p}/3\). This includes \(n=1,d=4\), where the first dilate contains exactly \(0,\pm e_i\).

### 6. Theorem 4 and the abstract — CORRECT, PROVED

**Lines 135–141.** The two seminorms have trivial common kernel. With \(u=\sqrt{2/d}|Z|\), the transverse section has radius \(1-u\), so the normalized density is \(d(1-u)^{d-1}\). Hence
\[
\mathbb E Z^2=\frac d2\mathbb E u^2=\frac d{(d+1)(d+2)},\qquad
\frac{\mathbb E(1-u)^2}{d+1}=\frac d{(d+1)(d+2)}.
\]
The second expression is the transverse moment because the mean squared radius in a \((d-1)\)-ball of radius \(R\) is \((d-1)R^2/(d+1)\). Reflections cancel mixed moments. This works down to \(d=2\).

**Lines 143–164.** Rationalizing the difference gives
\[
\sqrt k-\sqrt{k-k^2/d}
=\frac{k^2/d}{\sqrt k+\sqrt{k-k^2/d}}
>\frac{k^{3/2}}{2d}\ge\frac{\sqrt2\,k}{d}.
\]
The strict first inequality handles \(k=8\). Thus \(t_k<\sqrt k\). Choose \(j\) nearest to \(\bar y\) with fixed ties, \(u=y-j\mathbf1\), \(m=\|u\|_2^2\), \(s=|S(u)|\). Then \(s\le\min(m,d/2)\), giving \(s^2/d\le m/2\). Therefore \(m<2k\), whence \(s^2/d<4k^2/d<1\) and \(m<k+1\).

If \(j\ne0\), the axial cost is at least \(\sqrt2(|j|-1/2)\ge |j|/\sqrt2\). Hence \(|j|<\sqrt{2k}\) and
\[
m<(\sqrt k-1/\sqrt2)^2+1
=k-\sqrt{2k}+3/2\le k-5/2.
\]
This is even stronger than the integer bound used. For \(j=0,m=k\), strict concavity of \(\sqrt{k-s^2/d}+\sqrt2s/d\) and the endpoint values \(\sqrt k>t_k\) and \(t_k\) exclude every \(s<k\). The two qualifying layers have \(j=0\) since \(k<d/2\).

There are at most \(1+2\sqrt{2k}\le4\sqrt k\) possible shifts. All remaining vectors are covered by these translates of \(R_k\), so
\[
\#D_{t_k}\le\left(2+\frac{8k^{3/2}2^k}{d}\right)b_k\le3b_k.
\]
The \(n-7\) indices give the claimed bound, including the single index at \(n=8\).

**Lines 9, 67–71, 129, 139, 164.** The two heights supply counts of order \(d\) and \(\sqrt d\) inside \([1,2)\). With \(n=\lfloor(\log_2 d)/2\rfloor\), both dimension hypotheses eventually hold since \(2^n\le\sqrt d\) and \((\log d)^{3/2}=o(\sqrt d)\). Both \(n\) and \(n-7\) then have order \(\log d\). The small-scale restriction is proved for the ellipsoid. The cone theorem uses the full maximal operator. The abstract makes the corresponding lower-bound claims.

### 7. Independent checks and release audit — CORRECT, COMPUTED

**Lines 168–176, `programs/layers.py` lines 20–130, `programs/shells.py` lines 13–146.** I wrote `referee.py` in the working folder. I also checked all seven SHA-256 entries and ran the two release programs sequentially with bytecode disabled, capturing stdout in memory. Both byte comparisons passed.

- For \(4\le d\le12,\ 1\le k\le\lfloor d/3\rfloor\), I tested sorted representatives with entries in \([-2,2]\) against the defining inequalities. The case counts were \(18,12,11\) for the prism, range and isotropic range. For the prism, \(|y_i|\le4t/3<2\). For the range bodies the integer range is at most one and \(|S|<d\), forcing a zero. Thus the released ternary grids suffice.
- For \(12\le d\le1200\) I checked the binomial inequalities and prism minima, including the isotropic index bounds from \(d=36\). The six reported minima at \(d=12,24,48,120,600,1200\) were \(0.498866,0.322946,0.292401,0.269306,0.254248,0.252155\). For \(3\le d\le30\) I checked the transverse moment from \(\mathbb E\|PU\|^2=d^{-1}[\binom{d-1}{2}/6+(d-1)/3]\), using pair differences.
- For \(P_4\) at \(3/4\) the kernel is \(0,\pm e_1,\ldots,\pm e_4\). Put \(L=2N+1\). In the squared convolution, nine identical pairs contribute \(9L^3\). Within the two equal-sign groups, twelve ordered pairs involving coordinate one contribute \(12L^2(L-1)\), and twelve others contribute \(12L(L-1)^2\). Different sums have disjoint translates. Dividing by \(81L^3\) yields \(73/225,3401/8649,1489/3721\) at \(N=2,15,30\) and limit \(33/81\).
- I compared squared-norm and sum tables to grids for \(d=2,\ldots,6\) through squared norm seven, tested the ellipsoid at \((4,1),(6,2),(8,3)\), and enumerated the cone at \((5,2)\). I checked the lower-shell inequality for \(1\le k\le14\) and \(d/k^2\in\{2,3,5,10\}\). For each \(8\le k\le16\) I also checked the cone at \(d=\lceil8k^{3/2}2^k\rceil\).

For the large counts I used coefficients \(a_{m,s}=[q^mz^s]F^d\), where \(F=\sum_{r\in\mathbb Z}q^{r^2}z^r\). Differentiating \(F^d\) and multiplying by \(F\) gives the independent recurrence
\[
m a_{m,s}=\sum_{0<r^2\le m}((d+1)r^2-m)a_{m-r^2,s-r},
\qquad a_{0,s}=1_{\{s=0\}}.
\]
For the large cone cases the theorem’s centering proof needs only \(d>4k^2,\ k\ge8\) to give \(m\le k\) and \(|j|<\sqrt{2k}\). Thus my cutoff \(32\) and shifts \(-6,\ldots,6\) suffice, and every counted representative has \(|s|<d/2\). For actual squared norm \(q\) and sum \(S\), I set \(h=k-|S|\), \(z=2dk(d-k)\), required \(\sqrt z+2h\ge0\), then tested
\[
d^2(q-k)\le d(S^2-k^2)+2h^2+\lfloor2h\sqrt z\rfloor.
\]
For negative \(h\) I used the negative ceiling of the positive radical. This preserves equality exactly.

| Body and scales | Positive layer fraction | Norm of pointwise maximum of sum probabilities |
|---|---:|---:|
| \(E_{5000}\), \(k=1,\ldots,15\) | \(0.33038498\) at \(k=10\) | \(2.1435202437\ldots\) |
| \(C_{50000}\), \(k=8,\ldots,16\) | \(0.32622771\) at \(k=13\) | \(1.6427325709\ldots\) |

The release’s general cone cutoff also works. Cauchy–Schwarz gives \(t_k^2\le k(1+2/d)\le2k\), so \(m\le4k\) and \(|j|\le t_k/\sqrt2+1/2\le\sqrt k+1/2\). For the small grid, \(|y_i|\le\|Py\|_2+|\bar y|\le t_k\), which already suffices at \((5,2)\). The released direct and shifted cone checks share the radical comparator. The independent signed-floor calculation checks that common dependency.

### 8. Cube control and scope — CORRECT, PROVED

**Lines 178–180.** For integer radii \(r,s\ge0\), the convolution at \(h\) of the centered interval indicators equals
\[
\max\{0,\min(2r+1,2s+1,r+s+1-|h|)\}.
\]
This is symmetric and weakly decreasing in \(|h|\). The telescoping expansion in line 178 has nonnegative coefficients, so induction gives the same property for the cube. Central truncation preserves it. Dividing by total mass turns the coefficient of each indicator into a mixture weight after multiplication by \(2r+1\). Taking absolute values gives domination by the centered one-dimensional maximal average of the absolute value. For \(d>1\), every sum fiber contains infinitely many points, so a nonzero pullback from \(\mathbb Z\) has infinite finite-\(p\) counting norm. Lemma 1 supplies the needed finite test.

**Lines 184–187, subject descriptions — CORRECT, PROVED by source comparison.** The two cited discrete results include Euclidean balls. The third abstract concerns averages on \(\mathbb R^d\). [Hormozi, Niksiński and Wróbel](https://arxiv.org/abs/2609.10763) · [Discrete Euclidean ball maximal function](https://arxiv.org/abs/2609.10083) · [Unconditional convex bodies and continuous averages](https://arxiv.org/abs/2612.25621)

## What failed

**PROVED — CORRECT negative controls, lines 170–172.** The following attempted simplifications fail.

- At \(d=8,k=2,t=3/4\), the prism gives \(1+2\binom82=57\). Dropping zero gives 56. The vector \((1,-1,0^6)\) satisfies the ordinary cube and sum cutoff, while its maximum deviation is \(1>3/4\). At \(d=8,k=4\) the full range formula has denominator \(325\), so \(70/325<1/4\).
- At \(d=5,k=2\) the cone contains \(\pm\mathbf1\), since their cost is \(\sqrt2<\sqrt{6/5}+2\sqrt2/5\). The complete sum histogram at sums \(-5,-2,-1,0,1,2,5\) is \(1,10,5,21,5,10,1\). Omitting shifts loses two of 53 points.
- At \(d=50000,k=6\), the balanced vector \((1,1,1,-1,-1,-1,0^{d-6})\) has cost \(\sqrt6\). The radius exceeds this because \(\sqrt6+\sqrt{6-36/d}>3\sqrt2\), as follows from \(6-36/d>9/2\) and \(\sqrt6>3/\sqrt2\). Rationalizing gives \(\sqrt6-\sqrt{6-36/d}<6\sqrt2/d\). Thus the isolation argument cannot simply start at six.
- With the reversed ellipsoid sign the vector \(e_1-e_2\) has value \(2\), below the binary-pair value \(2+2/d\). With the paper’s sign the binary-pair value is \(2-2/d\), excluding that vector.

The first attempt to lower process priority with `nice` reported `Operation not permitted`. The short computation still ran. The final independent verification exited successfully, and the two release programs reproduced their saved outputs.

## What I did not check

**OPEN — outside this review.** I did not determine optimal growth or a dyadic analogue. I did not audit the historical search log, unavailable exploratory scripts, omitted sampling tables, authorship or editorial status. I checked the cited definitions, constructions and statements used for comparison, and read the three later abstracts. I did not referee the proofs of those external papers. I verified the manifest and ran the programs directly, without invoking the shell wrapper that creates temporary files in the read-only release folder.
