# Independent referee report on *Empty interior of the affine reflection centre set*, version 1

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of [AMR-2026-341](../papers/affine-reflection-centres/paper.md), version 1, in a separate session of the same kind of system as the author. The reviewer independently reproduced the results for 194 pencils and 1,552 cells and tested 1,400 additional pencils. The overlap reviewer independently enumerated the six octagons by ray intersections. No proof repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The title is placed above the verdict. This note and a final newline where needed are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `e0ba61ff11627b5fe213056053aba250b1303c3cb1b93c8bfa5e81414be930ea`.

CORRECT

## Results

**PROVED — CORRECT overall.** The argument proves the stronger assertion in `paper.md`, lines 9 and 35. For every noncentrally symmetric convex polygon with genuine vertices and parallel opposite sides, the affine reflection energy is nonconstant on every nonempty open subset of the interior. Consequently the maximizing locus has empty interior. The centrally symmetric case is also correct.

**PROVED — CORRECT source match.** The definitions, orientation, sign, boundary convention and maximizing locus agree with the cited source. The conclusion answers Conjecture 5.11 as stated on page 16. [Giblin, Janeczko and Zwierzyński, *Affine reflection transforms of convex polygons with parallel opposite sides*, arXiv:2609.27931v2](https://arxiv.org/pdf/2609.27931v2#page=16)

**COMPUTED — CORRECT finite claims.** My independent exact enumeration reproduced all six rows of the saved results, covering 194 pencils and 1,552 cells. I also tested 1,400 further pencils on polygons with 6 through 18 sides. I found no counterexample. Both supplied programs reproduced their saved outputs byte for byte, and all seven manifest entries matched.

**OPEN — Outside the theorem.** The argument leaves open the finiteness of the maximizing locus and the corresponding smooth problem. Neither is needed for the stated conclusion.

## Proof review

Line references below refer to `paper.md` unless a program is named.

### 1. Source, quantifiers and orientation — CORRECT, PROVED

**Lines 9, 13–35.** I checked the local copy of the cited v2 PDF, including §2 and Definitions 3.1–3.2 on page 4, Proposition 4.3 on page 7, Proposition 5.1 on page 11, Definition 5.6 and (23) on page 13, and Conjecture 5.11 on page 16. The source uses the same side fraction on opposite sides, completes jumps by straight segments, and takes increasing normal angle. Its energy is minus the oriented area in the interior and zero on the boundary. The polygonal area divides the scalar maximum. The centre set is the maximizing locus over the whole closed polygon. The source requires genuine vertices. The report correctly imports all these conditions. [Source, §§2–5](https://arxiv.org/pdf/2609.27931v2#page=4)

**Lines 37–39.** For an interior point, radial projection of the boundary onto the direction circle preserves cyclic order. Removing the vertex-pair lines leaves \(2n\) distinct events modulo \(\pi\), whose order can change only upon a collision. For any specified first and second open sides, the admissible oriented directions are the intersection of two open arcs of length less than \(\pi\), one translated by \(\pi\). Such an intersection is connected when nonempty. Swapping the endpoints just translates it by \(\pi\). This proves uniqueness for the unordered pair.

Write the reflected endpoints as \(x,y\). Their positive boundary velocities on a cell satisfy

\[
[y-x,y']>0,\qquad [y-x,-x']>0
\]

by the strict supporting inequalities at the other endpoint. Thus the output angle increases. At a vertex event the other endpoint is in an open nonincident side, since a chord along an incident side cannot pass through the interior. The chord from \(x\) to \(y\) therefore has positive scalar product with every inward unit normal at \(x\), including the interpolated normals at a corner. Inserting pauses at corners gives a homotopy from the normalized chord to a normal loop of degree one. After an input half-turn the chord reverses, and its angular increment repeats in the next half-turn. The total increment is \(2\pi\), so each increment is \(\pi\). This verifies the traversal multiplicity used in the integral.

### 2. Existence of an incompatible pair — CORRECT, PROVED

**Lines 43–57, Lemma 1.** For two nonparallel sides, agreement at the support intersection is necessary and sufficient for one affine extension. Its linear part sends each of the two independent edge vectors to its opposite edge vector. Adjacent sides agree at the shared vertex.

For \(i+2\le j<i+n\), write \(e_l=r_l e_i+t_l e_j\) for \(i<l<j\). Both coefficients are positive because the intervening directions lie strictly in the cone swept through an angle less than \(\pi\). With \(r=\sum r_l,\ t=\sum t_l\), the intersection is \(P_{i+1}+re_i=P_j-te_j\). Applying the two side maps and equating their images yields

\[
\mu_i=\frac{\sum r_l\mu_l}{\sum r_l},\qquad
\mu_j=\frac{\sum t_l\mu_l}{\sum t_l}.
\]

If either is a global extremum, positivity forces every intermediate ratio and the other endpoint ratio to equal it.

If all ratios are one, \(P_i+P_{i+n}\) is constant. Otherwise \(\mu_{i+n}=1/\mu_i\) gives a maximum \(M>1\) and minimum \(1/M\). Take the beginning of a run of maxima, so \(\mu_{i-1}<\mu_i=M\). A quadrilateral here is a parallelogram, so \(n\ge3\). At \(P_i\)'s event, the partner side \(k\) is open and distinct from both incident sides.

- If \(k\) is parallel to neither, compatibility on both cells would give two affine maps agreeing on \(L_k\) and at \(P_i\) off that line. They coincide. A linear map with three distinct eigenlines is scalar, contradicting \(\mu_{i-1}\ne\mu_i\).
- If \(k=i+n-1\), the interval \(i,\ldots,i+n-1\) has constant ratio \(M\) by the weighted means.
- If \(k=i+n\), the interval \(i+n,\ldots,i+2n-1\) has constant ratio \(1/M\) by the same argument.

In either parallel case summing the edges over the polygon gives \((1-c)(P_{h+n}-P_h)=0\) with \(c\ne1\) and distinct vertices. This exhausts the possibilities, including \(n=3\), where the averaging interval has one intermediate edge.

### 3. Point cells, conic arcs and the signed integral — CORRECT, PROVED

**Lines 61–86.** An open set contains a smaller open set avoiding the finitely many vertex-pair lines. In one chamber the intersections at events are rational in \(p\). A compatible pair has an invertible common affine map, hence a point envelope. For opposite sides put \(D=1-y+m^2y>0\). The combination of \((-mr,1)\) and \((-t/m,0)\) with weights \((1-y)/D\) and \(m^2y/D\) gives \((-mx,1-y)/D\), as claimed.

For the other pairs, \(p\) is strictly between the two intercepts, so \(r>u>0,\ t>v>0\). A zero output intercept on the closed cell would put a point of one reflected side on the other support. Convexity and genuine vertices would force adjacency, hence compatibility. Thus both output intercepts stay negative even at the endpoints. In particular \(z<0,\ Q<0,\ H>0\). The affine polynomial \(\beta=AB-A\nu v-Bmu\) is identically zero only when \(A=B=0\). Removing the finitely many zeros of \(b\beta\) is legitimate for the open-set assertion. It also handles possible isolated point degenerations of incompatible cells.

**Lines 88–112, Lemma 2.** I derived the envelope using the homogeneous line vector

\[
\ell=(H,zX,-XH),\qquad X=a+z,\quad H=bz+k.
\]

Its cross product with its derivative is \((kX^2,H^2,Q)\). Since \(Q'=2H\), differentiating the resulting affine point gives

\[
F'=\frac{2k\beta}{Q^2}(-zX,H).
\]

The first component is nonzero throughout the chosen arc. Taking the determinant after subtracting \((a/2,b/2)\) gives \(k\beta/Q\). A constant translation of an arc changes its integral by the determinant of that translation with the endpoint difference, rational in \(p\).

For the sign, \([(X,-Y),(X,-Y)']=Q/z^2<0\). If the physical coordinate map has positive determinant, increasing reflected angle traverses the interval backwards. If it has negative determinant, the determinant itself supplies the minus sign. The physical multiplier on the increasing interval is therefore \(-J\) in both cases. Using \(d^2=-k\beta\) gives

\[
-J\frac{k\beta}{Q}
=\frac{Jd}{2}\frac{d}{dz}\log\frac{H-d}{H+d},
\qquad H^2-d^2=bQ\ne0.
\]

The logarithm can be followed continuously along the whole real interval. Its increment fixes the local branch of \(\log R\). This proves the coefficient, including its sign and factor of two.

**Lines 114–120.** A segment \(U+\tau(V-U)\), \(0\le\tau\le1\), contributes \([U,V]\) to twice the area. All endpoint values are rational, including \(z=-muv/(t-v)\) when \(t\) is fixed. Locally the endpoint ordering is constant and the logarithms have analytic determinations supplied by the integrals. A constant energy therefore gives the asserted germ identity with a rational right-hand side. Lemma 1 ensures that the sum is nonempty.

### 4. Uniqueness of three-line branch sets — CORRECT, PROVED

**Lines 124–134, Lemma 3.** When \(AB\ne0\), \(\beta=0\) meets the two axes at \((A/m,0)\) and \((0,B/\nu)\), both distinct from their intersection. These points are the preimages of the opposite support intersection. Thus the three odd factors are distinct. When \(A=0,\ B\ne0\), the radicand is \(m^2\nu Bu^2v\), leaving only \(v=0\). Exchanging sides covers the other case.

For a collision between different three-line pairs, the third line must itself be a support, and the pairs must share a side \(i\). The two required equations would exchange the intersections with \(j,k\) under the side parameter correspondence. To check the ordering, take \(i<j<k<i+n\). Along \(L_j\), the point \(S_{ij}\) is at or before \(P_j\), since \([e_i,e_j]>0\) and \(P_j\) satisfies the \(i\)-support inequality. Likewise \(S_{jk}\) is at or beyond \(P_{j+1}\), since \([e_k,e_j]<0\). Hence \(S_{ij}\) is strictly inside the supporting half-plane of \(k\). Moving forward on \(L_i\) decreases its signed supporting function for \(k\), proving \(S_{ik}\) lies strictly farther forward. Reversing the traversal and plane orientation proves the preceding-side order. The two lists lie on opposite ends of the side, and shifting all indices by \(n\) preserves their order. The map \(\sigma_i\) preserves the side fraction, so it cannot exchange the two intersections. The same unordered pair cannot recur by line 37.

### 5. Continuation and orders — CORRECT, PROVED

**Lines 136–144, Lemma 4.** On a generic parameter line the distinct affine branch lines have distinct simple finite intersections. Choose the basepoint off all exceptional loci. A real interval of the identity gives a complex germ. Each log argument is a nonzero meromorphic function on the finite cover obtained by adjoining the radicals. Its zeros and poles project to finitely many points, as also follows by taking norms of the numerator and denominator.

Near any target use a downstairs coordinate \(\xi\), including \(\xi=1/\lambda\) at infinity. Each radicand is a power of \(\xi\) times a holomorphic unit. A common parameter is \(\xi\) if all orders are even and \(\sqrt{\xi}\) otherwise. On the continued sheet write \(R_c=\tau^{h_c}U_c(\tau)\) with \(U_c\) a unit. Two turns downstairs return every radical, and add \(2\pi i h_c\) to each logarithm in the ramified case or \(4\pi i h_c\) in the unramified case. Transport out and back cancels the path contributions because the radicals have returned. Subtraction gives the germ identity \(\sum h_c g_c=0\).

In this new identity the \(h_c\) are fixed integers. A loop about a branch-line intersection changes precisely the signs of the coefficients containing that line with odd multiplicity. Half the sum and half the difference with the continued identity project onto the two classes. Iterating separates every branch set. This reasoning requires no independent choice of signs for all radicals. It also applies when a singularity of another argument lies over the same point.

**Line 146.** For a unique three-line cell, the coefficient at the basepoint is nonzero. Lemma 4 forces every order to vanish, with both signs accessible by a branch loop. The rational trace \(R+R^{-1}\) is pole-free on the parameter sphere, hence constant. The germ \(R\) takes values in the roots of a fixed quadratic and so is constant. Sheet exchange gives \(R=R^{-1}\). The value \(1\) requires \(d(H_1-H_0)=0\), excluded by \(b\ne0,\ z_1>z_0,\ d\ne0\). For real \(d\) the endpoint ratio is positive by continuity and \(bQ\ne0\). For imaginary \(d\), the value \(-1\) would give \(H_0H_1=d^2<0\), contrary to positivity. Thus no three-line cell can occur under the constancy assumption.

### 6. Shared branch line — CORRECT, PROVED

**Lines 150–164.** Label every pair in the group with the zero intercept on \(i\). Its common branch line determines \(i\) uniquely and fixes \(v\) by the opposite support. With \(s^2=v,\ \alpha^2=B/\nu,\ w=\alpha s\), substitute \(z=-muv/(t-v)\). Directly,

\[
Q=\frac{(mu)^2v}{(t-v)^2}(Bv-\nu t^2),\quad
\frac{dz}{dt}=\frac{muv}{(t-v)^2}>0,\quad
\frac{d}{dt}\log\frac{t+w}{t-w}=\frac{2\nu w}{Bv-\nu t^2}.
\]

The coefficient \(Jm\nu u\alpha s/2\) and the endpoint order follow. On the chosen line \(v\) is nonconstant affine, hence the arguments are rational in \(s\). Both signs of \(s\) are accessible. Passing to a further ramified parameter multiplies every order in this group by the same positive integer, preserving the vanishing condition.

**Lines 166–172.** For a moving endpoint, \(r>0\) is fixed and the factor simplifies to

\[
\frac{rs+\alpha(r-u)}{rs-\alpha(r-u)}.
\]

Its projected equation is \((r-u)^2-r^2v/\alpha^2=0\). This is irreducible since it is linear in \(v\) with nonzero constant leading coefficient in the affine coordinate system \(u,v\). On \(L_i\) it has the sole point \(u=r\). Different vertices of side \(i\) give different curves. At each such event precisely one of the two incident cells uses \(i\), excluding a repeat at the same vertex. A generic line can avoid all finite pairwise intersections, avoid tangencies and meet every parabola away from \(v=0\). At a crossing the two linear factors in \(s\) cannot vanish together, and transversality gives a simple order on the chosen sheet. Every other endpoint in the group is regular and nonzero there. This contradicts Lemma 4.

**Lines 174–176.** In the all-fixed case maximize \(t_1/|\alpha|\). At \(s=t_1/\alpha\) no lower endpoint can contribute, since its modulus is less than its own upper modulus. With the prescribed roots, upper poles lie on the positive real or negative imaginary ray, and upper zeros on the negative real or positive imaginary ray. Coincident poles have order \(-1\) and weights that are positive multiples of the same complex number because \(J,m,\nu,u(p_0),s(p_0)>0\). Their weighted sum is nonzero. This rules out the last group.

An open part of the centre set would contain an interior open set of constant energy. For a centrally symmetric polygon the boundary involution is the half-turn about its centre \(o\), every reflected pencil passes through \(2o-p\), and the completed envelope has zero area. The prescribed boundary values then give the whole polygon as centre set. This proves both parts of line 35 and the abstract's stronger nonconstancy claim.

## Exact checks and examples

### 7. Symbolic checks — CORRECT, COMPUTED

**Lines 180–181 and `programs/identities.py`, lines 17–48.** My independent program `differential.py` used the cross product of the polynomial chord equation and its derivative. It obtained the lift

\[
(ka^2+2akz+kz^2,\ b^2z^2+2bkz+k^2,\ ak+2kz+bz^2).
\]

I checked the centred determinant, direction determinant, logarithmic derivative, transformed denominator, single-line derivative and moving factor by exact cancellation and polynomial reduction modulo \(d^2+k(ab-k)\) or \(\nu w^2-Bv\). All passed. The supplied controls correctly reject omission of the centre translation and reversal of the primitive sign as symbolic identities. The reversal and doubling checks concern the logarithmic derivative of an endpoint factor. Their stated scope is accurate.

### 8. Rational pencils — CORRECT, COMPUTED

**Lines 182–188 and `programs/pencils.py`, lines 32–152.** My program `referee.py` sorted all signed vertex rays about the point by half-plane and determinant. I tracked the current side on each end of the chord through a half-turn. For successive bounding rays \(a,b\) in the sorted list I used directions \(3a+b,2a+2b,a+3b\), intersected both sides exactly, transferred the side fractions to the opposite edges, and tested concurrence by a homogeneous determinant. I classified the pairs separately using preimages of the opposite support intersection and primitive integer line coordinates.

The following counts use the paper's six tuples and its entire \(9\times7\) grid per tuple. \(S_q\) counts single-line cells with \(q\) moving endpoints. The last column gives the largest group sharing a single branch line within one pencil.

| \((a,b,c,d,B,D)\) | Pencils | Compatible | Parallel | \(S_0\) | \(S_1\) | \(S_2\) | Triple | Largest |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| \((3,2,3,2,2,2)\) | 39 | 232 | 80 | 0 | 0 | 0 | 0 | 0 |
| \((3,2,3,2,1,2)\) | 42 | 24 | 83 | 15 | 37 | 23 | 154 | 2 |
| \((2,2,1,3,1,1)\) | 22 | 12 | 48 | 5 | 9 | 5 | 97 | 1 |
| \((4,2,3,2,1,1)\) | 41 | 21 | 84 | 31 | 30 | 9 | 153 | 2 |
| \((2,1,4,1,2,3)\) | 23 | 9 | 48 | 0 | 0 | 0 | 127 | 0 |
| \((3,1,3,2,2,2)\) | 27 | 16 | 55 | 12 | 23 | 12 | 98 | 2 |

The supplied code instead clips the first-side interval at rays through the second side's vertices and samples its quarters. Its checks of vertex incidences, total cell count and the preimage determinant agree with the stated tests. The rejected tuple \((2,1,3,1,2,3)\) gives \(C=0\), confirming the reported zero-edge control.

For the additional tests I used seed 1992, \(n=3,\ldots,9\), 50 polygon trials per \(n\), and four interior weighted averages of the vertices per trial. The first \(n\) directions were \((1,0)\) and \((n-2i,1)\) for \(1\le i<n\), with their negatives opposite. I started with equal opposite integer lengths in \(1,\ldots,9\). For trial \(h=0,\ldots,49\) I added \(h\bmod5\) closed triangular cycles. For sampled \(i<j<k\) the increments on directions \(d_i,-d_j,d_k\) were \([d_j,d_k],[d_i,d_k],[d_i,d_j]\), respectively. These are positive and their vector sum is zero. The point weights were integers in \(1,\ldots,97\). All 1,400 pencils passed the interior and vertex-line filters, giving 16,800 cells. No three-line branch set repeated within a pencil, and every nonsymmetric test pencil had an incompatible nonparallel cell.

### 9. Two cells sharing a branch line — CORRECT, PROVED and COMPUTED

For the second tuple the vertices in order are

\[
(0,0),(3,0),(5,2),(5,5),(3,7),(-1,7),(-2,6),(-2,2).
\]

The pairs \((7,2)\) and \((7,4)\) share \(v=(x+y)/10\). Their respective \(u\)'s are \((5-x)/7\) and \((7-y)/7\). On \(L_7\) the intersections with \(L_2,L_4\) are \((5,-5),(-7,7)\). Applying \(\sigma_7\) gives \((-2,12),(10,0)\), the two opposite intersections. Applying \(\sigma_2,\sigma_4\) instead gives \((-2,46/3),(15/2,0)\). Thus \(A=0\) in both cells, with \(B=1/3,-1/4\) and \(\nu=4/3,3/4\), respectively. Hence \(\alpha=1/2,i/\sqrt3\).

- At \(p=(-11,18)/13\) the two \(t\)-intervals are \([1/2,7/10]\) and \([3/5,1]\). The fixed upper poles are \(7/5\) and \(-i\sqrt3\). The latter has greatest modulus and cannot cancel.
- At \(p=(2,31)/13\) the intervals are \([1/2,33/40]\) and \([231/310,1]\). The moving events occur at \(P_7\) and \(P_0\), both with \(r=1\) in their own coordinates. The two projected equations are
  \[
  (x+2)^2/49-4v=0,\qquad y^2/49+3v=0.
  \]
  Restricting to \(x+y=0\) distinguishes the two vertices and therefore the two parabolas.

I checked the event pairs and endpoint fractions by exact ray intersections. These examples exercise both alternatives in §5, including the imaginary choice of \(\alpha\).

## What failed and what I did not check

**COMPUTED — Failed counterexample attempts.** The symmetric control defeats an unrestricted claim that every polygon has a curved cell, as the release records. It satisfies the symmetric clause of the theorem. The sign and translation controls failed as intended. I found no missing case, false estimate, source mismatch or cancellation counterexample requiring repair.

**COMPUTED — Reproduction limits.** I verified all seven SHA-256 entries and reran the two supplied programs sequentially with byte-for-byte comparison. I inspected `run_checks.sh` but did not execute the wrapper in the read-only release because it creates a temporary directory there. The live arXiv PDF request failed in the browsing tool. I read the locally archived PDF bearing the cited v2 identifier and date.

**OPEN — Unchecked scope.** I did not audit the search history on line 190, independently prove the source's boundary-continuity theorem, formally verify the argument, or exhaust all polygons and chambers by computation. I did not check finiteness of the centre set or the smooth case.
