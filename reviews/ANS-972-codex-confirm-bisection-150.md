# ANS-972: confirmation review of AMR-2026-150

> *Editorial note (2026-12-26; added on publication, not part of the report).* This is the Codex review of the draft before the present text, without its title. Line numbers refer to that draft, and "`ext-frozen/NOTE.md`" is an earlier draft of Theorems 3 and 4. The corrections it asks for have been made in [AMR-2026-150](../papers/no-exact-pq-hyperplane-splitting/paper.md); its remark on the quotation is withdrawn in the review itself. Otherwise the text is unchanged. The report belongs to [AMR-2026-150](../papers/no-exact-pq-hyperplane-splitting/paper.md). SHA-256 of the complete report: `39b17d95e4c1a69e535220fbd83f9e9619fbf78dd1efaef0bc02eba4c53b2d5d`.

**Main theorem — CORRECT, PROVED.** The two cases cover every \(d\ge2\), \(0<\alpha\le 1/2\), and \(p\ge q\ge d+1\). Both constructions give pairwise disjoint point sets in general position and smooth probability measures with pairwise disjoint compact supports. The density argument and the mollification argument work in dimension two as well as in higher dimensions.

All seven requested mathematical items are **CORRECT**. Two ancillary statements in Section 6 are **WRONG** as written, and the quotation on line 15 differs from the source. I give corrections below.

Line numbers count blank lines, starting with the title as line 1 of `frozen-v2/paper.md`.

## 1. Main theorem and case split — CORRECT, PROVED

**Lines 9, 13, 17–28.** The closed-side convention, family property, covering condition and quantifiers agree with the source. Taking \(k=q\) makes every \(q\)-subfamily simultaneously splittable. Both choices of \(n\) exceed \(p\), so the hypothesis applies to a family of the required size. [Portal and Rubin, pp. 4–5](https://arxiv.org/pdf/2609.02180#page=4)

- At \(\alpha=1/2\), Theorem 2 gives a covering lower bound of \(\lceil n/q\rceil>C\).
- At \(0<\alpha<1/2\), \(\max(q,d-1)+1=q+1\), so Theorem 3 gives \(\lceil n/(q+1)\rceil>C\).

The bounds follow by counting the union of the subfamilies split by the individual hyperplanes. The same counting applies to the measures. Theorem 3’s statement on line 62 omits explicit pairwise disjointness, but line 87 supplies it through the distinct radii. Lines 54, 58 and 91 supply disjoint supports for the measures.

**Line 15 — WRONG as a verbatim quotation.** The displayed passage begins “However, it remains an intriguing question”. The source reads:

> However, it remains an intriguing question to determine if Theorem 1.3 can be established with β = α.

The merged line uses “established” in the copy I checked, and the extracted text of the source above agrees with it. **Correction to this verdict: CORRECT.** The question and its scope agree. [Portal and Rubin, §5, p. 16](https://arxiv.org/pdf/2609.02180#page=16)

**Line 19 — CORRECT in the application \(k=q\).** For clarity, write “With \(k=q\), every \(q\) members …”. The arbitrary-\(k\) rows of the table promise common witnesses for \(k\) members, which need not extend to \(q>k\).

## 2. Theorem 2 and its input from Theorem 1 — CORRECT, PROVED

**Lines 34–46.** The incidence count becomes odd after the prescribed padding. The open part of each \(H_j\) available for the next point avoids every forbidden proper affine subspace and every other labelled hyperplane. Induction gives affine independence up to size \(d\), and a dependent \((d+1)\)-tuple must have a single label. If a hyperplane held \(k+1\) points, fixing \(d\) of them and adjoining each remaining point would force all \(k+1\) to have one label, impossible. The alternating signs give equally many points strictly on either side of each incident \(H_j\). These are the two facts needed for doubling.

**Line 54.** Choose unit normals. For radii tending to zero, a bad sequence has a subsequence with a fixed set of \(k+1\) centres, bounded offsets and convergent unit normals and offsets. All \(k+1\) limiting incidences are exact. This contradicts the preceding bound. The other two radius constraints are finite positive-distance conditions. If there are fewer than \(k+1\) centres, the third condition is vacuous.

**Line 56.** Each prescribed open half-ball has positive volume. Finitely many affine hulls of at most \(d\) earlier points have zero volume, so the sequential choice works across all colours. Each designated plane has \(m\) new points on each open side for every incident colour. A plane missing that colour’s closed balls has even counts summing to \(2m\), which excludes equality to the odd number \(m\) on both sides. Distinct split colours require distinct balls.

**Line 58.** Radial symmetry bisects the incident bump. A plane missing all balls of a colour gives masses integral multiples of \(1/m\), excluding \(1/2\). The bumps can have compact support strictly inside their respective open balls. This proves smoothness, compact support and disjointness as required by line 17. The proof also covers \(n=k\) and \(m=1\).

## 3. Theorem 3 and the hemispherical transform — CORRECT, PROVED

**Lines 64–68.** The density lemma suffices. With \(\lambda=(d-3)/2\ge-1/2\), the derivative of order \(\ell-1\) in Rodrigues’ formula vanishes at \(1\), and the derivative of order \(\ell\) is integrable there. For odd \(\ell\), the value at zero of the former derivative is

\[
(\ell-1)!(-1)^{(\ell-1)/2}
\binom{\ell+\lambda}{(\ell-1)/2}\ne0.
\]

This includes \(\ell=1\). In dimension two the normalized zonal polynomial is the Chebyshev polynomial \(P_\ell(\cos t)=\cos(\ell t)\). Direct integration on the circle gives \(c_\ell=\sin(\ell\pi/2)/(\pi\ell)\) for \(\ell\ge1\), confirming the endpoint dimension independently. Polynomial restrictions are uniformly dense on the sphere and decompose into finite harmonic sums. Taking odd parts preserves the uniform error. Dividing the finitely many odd components by their nonzero multipliers gives precisely the finite odd preimage used on line 72.

**Lines 70–76.** The order of choices is consistent.

1. Choose the \(v_i\) in linear general position and the finitely many distinct normal lines avoiding the forbidden orthogonalities. For every \(d\)-subset \(D\), the minimum over the sphere of \(\max_{i\in D}|\langle u,v_i\rangle|\) is positive by independence. Choose \(\gamma\) smaller than all these minima and all prescribed absolute inner products. For \(n<d\) omit the first list. Compactness and finiteness allow the closed double caps and subsequent open enlargements.
2. Construct \(\varphi_i\) and approximate with error \(1/4\). Now \(M<\infty\) is fixed. A cap of Euclidean radius less than \(\gamma\) around \(v_i\) works for \(\lambda_i\).
3. Choose
   \[
   0<\eta<\min\left\{\alpha,\frac{1-2\alpha}{2},
                      \frac{2\alpha}{M+2}\right\}.
   \]
   This is possible even for arbitrarily large finite \(M\). The density away from the added cap contribution is at least \(2\alpha-2\eta-\eta M>0\). Oddness gives total mass one.
4. The measures now determine the compact sets \(T_i\) and the cutoffs \(\delta_i\). Samples can then be chosen jointly, followed by radii satisfying line 87. There is no dependence of the approximation accuracy on a later choice of \(\eta\).

**Lines 78–83.** Orient the normal so that the positive hemisphere misses the cap carrying \(\lambda_i\). Its mass is \(\alpha-\eta+\eta T\nu_i\). At an assigned normal this lies in \([\alpha+3\eta/4,\alpha+5\eta/4]\). The complementary mass is at least \(\alpha+3\eta/4\) because \(2\eta\le1-2\alpha\). Conversely, the lower threshold \(\alpha-\eta/2\) forces \(T\nu_i\ge1/2\), hence \(\varphi_i\ge1/4\) in that orientation. The paired caps give the claimed conclusion for either orientation.

**Lines 85–89.** Hyperplane boundaries have zero spherical mass, including tangencies for \(d=2\). Thus the two half-space probabilities are continuous in the parameters. On the compact part of \(T_i\) outside the allowed open normal neighbourhoods, the offset has a positive minimum if that part is nonempty. One may take \(0<\delta_i\le1\).

On line 87, make the convention explicit before the implication involving \(T_i\): “Represent each hyperplane by a unit normal \(u\) and \(h\ge0\), reversing both signs if necessary.” This is the convention used on lines 85, 89 and 91. With signed offsets the assertion “then \((u,h)\in T_i\)” would fail for negative \(h\).

The uniform half-space estimate controls both closed sides even for a plane selected after sampling. The designated margin remaining is at least \(\eta/4\). For deterministic existence, draw the samples independently across colours and take deterministic admissible radii. Conditional on any preceding affinely independent points numbering at most \(d\), their affine hull is contained in a hyperplane of zero mass for the next scaled sample. Thus joint general position and avoidance of all designated planes hold almost surely, simultaneously with a positive-probability uniform approximation event.

For a split \(P_i\) the normalized offset is \(h/r_i\). At most one index lies in the separated intervals \([\delta_i r_i,r_i]\). Among the rest, a cap neighbourhood allows only its \(k\) indices and excludes every band neighbourhood. Outside the cap neighbourhoods at most \(d-1\) bands overlap. This proves the stated bound, including \(k<d\) and \(h=0\).

## 4. Smooth measures for \(0<\alpha<1/2\) — CORRECT, PROVED

**Line 91.** Write \(F_i(u,h)=\mu_i\{x:\langle u,x\rangle\le h\}\). Boundary nullity gives joint continuity by dominated convergence. The coupling gives

\[
F_i(u,h-\tau)\le
\Pr\bigl(\langle u,X+\tau Z\rangle\le h\bigr)
\le F_i(u,h+\tau).
\]

Uniform continuity on \(S^{d-1}\times[-2,2]\), trivial tails outside that range for \(\tau<1/4\), and finiteness of the family give one positive \(\tau\) with error \(<\eta/2\) for every \(i\) and both orientations. Convolution with the scaled smooth density gives a smooth compactly supported probability density.

The designated sides retain mass \(>\alpha\). A splitting plane for \(\rho_i\) gives both original sides mass \(>\alpha-\eta/2>0\), forcing \(h\le1\) for a nonnegative normalized offset. This justifies reusing \(T_i\) even though the smoothed support extends past the unit sphere. After dilation the support lies in

\[
(1-\tau)r_i\le |x|\le(1+\tau)r_i.
\]

Since \(2(1-\tau)>1+\tau\), successive supports are disjoint. The count on line 89 applies without further loss.

## 5. Section 6 and the loss in \(\varepsilon\) — CORRECT, PROVED for \(d\ge2\)

**Line 136.** For hyperplanes, the source threshold is \((k+1)(d-k)+1=d+1\) with flat dimension \(k=d-1\). The construction parameter denoted by \(k\) in Theorems 1 and 4 plays the role of \(q\). [Portal and Rubin, Theorem 1.4, p. 6](https://arxiv.org/pdf/2609.02180#page=6)

At \(\alpha=1/2\), \(m\) is odd and

\[
m\le\binom{n-1}{d}+1\le n^d+1
\le\frac1{4\varepsilon}+1<\frac1{2\varepsilon}
\]

for sufficiently small \(\varepsilon\). Therefore \((1/2-\varepsilon)m>(m-1)/2\), giving exactly the same integer threshold as bisection. For fixed \(d,p\), eventually \(n\ge p\), and \(C\ge\lceil n/(d+1)\rceil=\Omega_d(\varepsilon^{-1/d})\).

In the plane \(\alpha N>s-\alpha=t+1-\alpha\), so \(\varepsilon N<1-\alpha\) preserves the threshold \(s\). For an explicit choice valid for all sufficiently small \(\varepsilon\), take \(k=3\) and

\[
n=\left\lfloor\sqrt{\frac{\alpha(1-\alpha)}{2\varepsilon}}\right\rfloor .
\]

Then \(N\le n^2/\alpha\), so \(\varepsilon N\le(1-\alpha)/2\) and \(C\ge n/4=\Omega_\alpha(\varepsilon^{-1/2})\). Both displayed rates use the minimum admissible \(q\). For larger fixed \(q\), replacing the construction parameter by \(q\) gives the analogous exponents \(1/(q-1)\) in these two rounding arguments.

For every fixed \(\alpha\) and \(d\ge2\), divergence alone also follows from line 17. For any proposed bound, choose its finite counterexample. Each of the finitely many positive gaps \(\alpha|P_i|-(\lceil\alpha|P_i|\rceil-1)\) survives sufficiently small loss after division by \(|P_i|\).

**Line 134 — CORRECT under the \(n\ge p\) hypothesis of line 13.** Carry that hypothesis into the interval sentence explicitly. Otherwise \(p=4,q=3\) and three disjoint intervals satisfy the condition vacuously and require three piercing points. With \(n\ge p\), a disjoint subfamily of \(p-q+2\) could be extended to \(p\) intervals among which at most \(q-1\) meet. Greedy piercing at the least remaining right endpoint proves the bound.

**Line 138 — WRONG as stated.** “So for fixed \(\beta<\alpha\) and large \(n\) a single line \(\beta\)-splits all sets” needs \(t\to\infty\). Take \(k=1,\ \alpha=1/2,\ \beta=1/3,\ n\ge3\). Then \(t=1,\ s=2,\ N=4\) for every \(n\). Both thresholds are two points, and Theorem 4 bounds the number split by one line by two. Repair by writing “for fixed \(k\ge2\), fixed \(\beta<\alpha\), and sufficiently large \(n\)”. Then \(t/N\to\alpha\).

**Line 140 — WRONG without the common-witness hypothesis.** The phrase “pairwise disjoint sets of odd size cannot be” in general position fails for \(d+1\) singleton sets at the vertices of a simplex. The proof uses a common bisector. Write “A family of pairwise disjoint odd sets in which some \(d+1\) have a common bisector cannot have its union in general position.” Theorem 1 has this property for every allowed \(n,k\).

## 6. Section 7, hyperplanes through \(d\) points — CORRECT, PROVED

**Lines 144–146.** If the hyperplane contains no test point, translate it to first contact. If the points on it span an affine space \(F\) of dimension \(a<d-1\), choose \(x_0\in F\) and vary the unit normal in the orthogonal complement of \(F-x_0\). This normal sphere has dimension \(d-a-1\ge1\). Move continuously from the current normal to its negative while fixing \(F\). Some point lies off the current hyperplane because the test configuration affinely spans \(\mathbb R^d\). Its signed value reverses, so there is a first new contact among the finitely many off-plane points. Every new contact lies outside \(F\), increasing the affine dimension by at least one.

At each first contact, points already on the plane remain on both closed sides and all other points retain their signs until contact. Thus neither closed count decreases for any colour. Iteration terminates with \(d\) affinely independent points on the plane. This proves sufficiency for the maximum simultaneous split count. The designated common witnesses can also be checked directly, as the programs do.

## 7. Theorem 4 comparison and the two endpoint corrections

**Lines 103–117 versus `ext-frozen/NOTE.md`, lines 6–36 — CORRECT, same construction.** The merged version retains the parameters, words, designated arcs, transition arcs, multiplicity bound, compactness argument, scaling, witnesses and final perturbation. It explicitly states pairwise disjointness, which follows from the distinct radii and sufficiently small perturbations. One can always reduce each \(\delta_i\) to at most one. Alternatively, the upper bound survives perturbation because a sequence of bad lines would have bounded offsets and a subsequential limit splitting the same \(k+2\) original colours. This also handles small radial changes. I confined the comparison to Theorem 4 and its proof.

**Line 105 — CORRECT for the realization claim identified in ANS-956.** The words now have distinct event angles in \((0,\pi)\). At zero the scalar products for the positive and negative steps are respectively \(-\sin\varphi\) and \(+\sin\varphi\), giving exactly the prescribed initial count.

**Line 105 — WRONG for the preceding unrestricted sentence if read literally.** It says “while \(\theta\) runs through \([0,\pi)\), each point changes \(g\) exactly once”. For \(Q=\{u(3\pi/2)\}\), the scalar product is \(-\sin\theta\), so \(g\) is identically zero on that domain. Insert “with no point perpendicular to \(u(0)\)” in the introduction of \(Q\), or state the change rule only for events in \((0,\pi)\). All words actually used satisfy the restriction.

**Lines 107–109 — CORRECT.** At either designated endpoint the strict count is \(s-1\). The closed counts are \(s,N-s+1\). At transition step \(j\), they are \(s-1+j,N-s+2-j\), both at least \(s\) for \(1\le j\le N-2s+2\). This includes \(N=2s\). The closed arcs and the multiplicity assertion therefore agree with the reviewed version.

## COMPUTED — Independent checks

I verified all 21 entries of the frozen manifest. Its SHA-256 begins `e8e8d267`, and the reviewed `paper.md` has SHA-256 `59361ce364d2a5eea4c84a8e04b0e51f3ff0e76c11d438c7c6936ba4780c8d1c`. The earlier extension manifest begins `585ebfdf`, and its `NOTE.md` matches its listed digest.

I ran `audit972.py` from the assigned working folder. It constructs integer examples independently, checks the designated open-side counts, and evaluates closed sides by exact determinants for every \(d\)-subset of the doubled union.

| \(d\) | \(k\) | \(n\) | Odd size \(m\) | Doubled union size | Subsets examined | Maximum split |
|---:|---:|---:|---:|---:|---:|---:|
| 2 | 3 | 4 | 3 | 24 | 276 | 3 |
| 3 | 4 | 5 | 5 | 50 | 19,600 | 4 |

Every tested plane contained exactly its \(d\) defining points. The integer endpoint check covered \(4\le N\le100\), \(2\le s\le\lfloor N/2\rfloor\), and every transition step in that range. The program exited successfully. Theorem 3 and both measure arguments were assessed by proof. I did not rerun the report’s numerical suites.
