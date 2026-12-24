**Referee report**

All line references below refer to the submitted files specified in the request.

| Requested item | Verdict |
|---|---|
| 1. The two ratio-limited formulas for \(d(a,b)\) | **PROVED**, by exact finite certificates and the induction detailed below |
| 2. Rerun both certificates and `test_ratio.py` | **PROVED / verification completed**: both certificates and all controls passed |
| 3. \(d(2,b)=b/(2b-1)\) for every \(b\ge2\) | **PROVED**, by the hand argument |

There is no unresolved **GAP** or **WRONG** in these three items. The preservation of successor-state classes during induction, and the indexing of pattern cancellation at the boundary, deserve the explicit explanations below.

**1. Ratio-limited theorems — PROVED**

The conclusions in `ab5/NOTE_ratio.md:5–10` hold:
\[
d(a,b)=\frac{a+b}{ab+1}
\]
whenever either
\[
a,b\ge4,\qquad \frac12\le\frac ab\le2,
\]
or
\[
a,b\ge5,\qquad \frac15\le\frac ab\le5.
\]

*Cost identities: PROVED (`NOTE_ratio.md:14–22`).*

Put \(A=a-1\), \(B=b-1\). Contract each horizontal bar to one occupied block, and regard each cell of a vertical bar as an occupied block in its row. Consecutive occupied blocks merge precisely at the contacts counted by \(c_1\). Thus, up to boundary terms,
\[
E=A(H+bV-c_1)-\delta_1.
\]
Consequently,
\[
R=2A(c_1-H)-2AV+2\delta_1=2ABV-2E.
\]
Transposition gives \(C=2ABH-2E\), and hence
\[
\begin{aligned}
bR+aC
&=2AB(aH+bV)-2(a+b)E\\
&=2\bigl[(ab+1)X-(a+b)N_2\bigr].
\end{aligned}
\]
Here \(X=aH+bV\), \(N_2=X+E\), and \(AB+a+b=ab+1\).

The transition charge implemented in `check_ratio.py:53–58` has exactly this interpretation:

- \(2M\) for a contact between occupied cells belonging to different horizontal blocks;
- \(-2M\) when a horizontal bar starts;
- \(-M\) at each vertical-bar endpoint;
- \(2x\) when an empty run closes with remaining allowance \(x\).

Summing gives \(R\), with boundary errors for a finite window.

*Coverage of actual configurations by the strip rules: PROVED (`NOTE_ratio.md:26–38`; `check_ratio.py:37–58,72–82`).*

Every actual row has empty runs of length at most \(M=a-1\), and its horizontal bars follow the listed clock transitions.

For vertical consistency, adjacent symbols must agree about continuation of a vertical bar. The additional exclusion of `^|v` removes a complete vertical bar of length three. These conditions include every actual three-cell vertical segment for every \(b\ge4\). They sometimes admit additional segments—for example `|||` when \(b=4\)—which only strengthens the certificate requirement.

Thus the enumerated transitions contain all transitions needed for the claimed parameter ranges.

*Unbounded-length induction: PROVED (`NOTE_ratio.md:42–53`; `check_ratio.py:88–102`).*

The finite verification alone would not prove the theorem for unbounded \(a\). The reduction argument does, for the following reasons.

For \(M\ge10\), every non-free finite current clock is one of
\[
0,\quad M-1,\quad M.
\]
There are at most three free clocks. Put their distinct values together with \(0,M-1\) in increasing order. There are at most four gaps, with total length \(M-1\ge9\). Therefore some gap has length at least three.

Choose such a gap and decrease every clock above it, together with \(M\), by one.

This preserves valid row transitions. In particular:

- free clocks moved downward are at least three before the move and at least two afterward;
- the special choices at clocks zero and one remain unchanged;
- the upper bounds defining free-clock ranges remain valid.

It also preserves the clipped difference classes for \(K\le2\). Current-clock differences crossing the selected gap decrease from at least three to at least two; other differences are unchanged.

The corresponding assertion for **successor clocks** needs explanation beyond the current-clock argument. The successor rules produce finite clocks of the forms
\[
x-1,\qquad M,\qquad M-1,\qquad 0.
\]
Two continuing clocks preserve their difference. A continuing clock compared with a newly initialized high clock has distance
\[
M-x\quad\text{or}\quad M+1-x.
\]
These distances preserve the required clipped classes under the reduction. A zero successor clock comes from a horizontal current clock equal to one, so its comparison with another continuing clock is already a current-clock comparison with that clock one. Comparisons between initialized high clocks and zero are saturated. Therefore successor classes are preserved too.

Once current types, successor types, both sets of classes, and the moved clocks are fixed, \(f_i\) is affine in \(M\) and the free clocks. Its reduction difference
\[
f_i(e;M)-f_i(e';M-1)
\]
therefore depends only on that finite signature.

Every such signature has a representative at \(M=10\). Keep gaps of length one or two unchanged; replace every unselected gap of length at least three by two. There are at most three unselected gaps, with total at most six. Set the selected gap to the remainder needed to make the total nine. Its length is then at least three.

This construction preserves the transition choices and the relevant classes, both before and after reduction. Hence checking every transition and every eligible cut at \(M=10\) checks every possible reduction difference for arbitrary \(M\ge10\).

Both certificates passed that check. Together with the verified bases through \(M=9\), this proves Proposition A for every required length.

*Interpolation and cancellation: PROVED (`NOTE_ratio.md:57–69`).*

For \(\rho=a/b\in[1/r,r]\), take
\[
\lambda=\frac{r-\rho}{r-1/r}.
\]
Then \(0\le\lambda\le1\), and \(\lambda f_0+(1-\lambda)f_1\ge0\). After division by \(a\), its pattern term is
\[
\Phi_{a,b}(p)
=\phi_0(p)+\frac r a\psi(p)-\frac r b\psi(p').
\]
The same construction applies to the transposed packing because \(1/\rho\) lies in the same interval and \(b\ge L\). Its pattern term satisfies
\[
\Phi_{b,a}(p')
=\phi_0(p')+\frac r b\psi(p')-\frac r a\psi(p)
=-\Phi_{a,b}(p).
\]

Thus the cancellation is exact for corresponding \(3\times3\) patches. The two directions may use different interpolation weights; this does not affect cancellation.

For a finite square, one can index both sums by the same set of patch positions, obtaining exact cancellation. Alternatively, conventional row-band and transposed-band indexing differs by fixed translations and leaves only \(O(N)\) unmatched boundary patches.

The remaining terms behave as claimed:

- \(F\)-differences telescope along each band;
- upper-minus-lower \(S\)-terms telescope across adjacent bands;
- each row or column cost has multiplicity three away from the boundary.

For fixed \(a,b\), all clocks and potential values are bounded. Therefore all boundary contributions are \(O_{a,b}(N)\), uniformly over the packing and the square’s position. It follows that
\[
3D\left(\frac Ra+\frac Cb\right)\ge-O_{a,b}(N).
\]
Using the cost identity gives
\[
(ab+1)X\ge(a+b)N^2-O_{a,b}(N).
\]
This proves the lower bound for arbitrary maximal packings, without a periodicity assumption.

*Matching upper bound: PROVED.*

The construction cited at `NOTE_ratio.md:10` is correct; see the earlier submitted `NOTE_ab.md:14–18`.

Let \(q=ab+1\), with residue \(c+ar\pmod q\). Start horizontal bars at residue zero and vertical bars at residue \(a\). Their occupied residue sets are respectively
\[
\{0,\ldots,a-1\},\qquad \{a,2a,\ldots,ba\},
\]
which are disjoint. A cell’s residue uniquely determines its bar position.

Successive occupied residues around a row have spacing at most \(a\), giving empty runs of length at most \(a-1\). In a column, multiplication by \(-b\) converts the residue increment \(a\) to one modulo \(q\); the transformed occupied residues have spacing at most \(b\). Thus vertical empty runs have length at most \(b-1\).

The packing is maximal and has density \((a+b)/(ab+1)\), completing both equalities.

**2. Certificate and control reruns — completed successfully**

I ran byte-identical local copies of the submitted files. Both requested commands exited with code zero:
```text
python3 check_ratio.py cert/ratio2.txt cert/ratio5.txt
python3 test_ratio.py
```

The certificate headers were:

| Certificate | \(D\) | Minimum length | \(K\) |
|---|---:|---:|---:|
| `ratio2.txt` | 720000 | 4 | 1 |
| `ratio5.txt` | 1440000000 | 5 | 2 |

The base-condition counts below include both endpoint inequalities.

| Bar length | `ratio2.txt` conditions | `ratio5.txt` conditions |
|---:|---:|---:|
| 4 | 64,928 | — |
| 5 | 85,182 | 85,182 |
| 6 | 111,088 | 111,088 |
| 7 | 143,450 | 143,450 |
| 8 | 183,072 | 183,072 |
| 9 | 230,758 | 230,758 |
| 10 | 287,312 | 287,312 |

Every base minimum was zero, with no negative conditions.

For **each certificate**, the \(M=10\to9\) induction check reported:

| Quantity | Result |
|---|---:|
| Comparisons | 516,874 |
| Minimum difference | 0 |
| Negative differences | 0 |
| Transitions without an eligible gap | 0 |

The direct checks beyond the bases also passed for both certificates:

| Bar length | Endpoint conditions | Minimum | Negative |
|---:|---:|---:|---:|
| 11 | 353,538 | 0 | 0 |
| 12 | 430,240 | 0 | 0 |
| 14 | 618,288 | 0 | 0 |

All seven controls detected violations:

| Modification | Negative conditions, ratio 2 | Negative conditions, ratio 5 |
|---|---:|---:|
| Alter \(\phi_0\) | 10 | 4 |
| Alter \(\psi\) | 10 | 4 |
| Alter \(F\) | 7 | 7 |
| Alter \(S\) | 11 | 22 |
| Alter an \(F\) coefficient of \(M\), induction check | 216 | 77 |
| Increase the proposed lower bound | 1,164 | 695 |
| Falsely increase \(r\) by one | 30,558 | 18,687 |

**Numerical sanity checks.** The test program verified
\[
b\sum f+a\sum f^{\mathsf T}
=6D\bigl[(ab+1)X-(a+b)HW\bigr]
\]
exactly on 34 generated maximal torus packings across the 17 listed parameter pairs, with no negative local terms. It also verified equality on the 12 standard constructions selected by its \(ab\le60\) condition. These examples support the implementation; the exhaustive certificates and induction establish the unrestricted theorem.

**Separate implementation.** I wrote and ran `independent_verify.py`, which imports no author modules. It generates row states from empty-run lengths and horizontal-bar positions, computes charges from contacts and bar endpoints, and separately parses and evaluates the certificates. It reproduced every base count, equality count, and minimum, and all 516,874 induction comparisons for each certificate.

This was a separate implementation after reading the submitted material, rather than a blind implementation.

The working folder contains:

- `independent_verify.py` and `independent_verify.log`;
- `check_ratio_rerun.log`;
- `test_ratio_rerun.log`;
- `a2_rerun.log`.

**3. The case \(a=2\) — PROVED**

The theorem in `a2/NOTE_a2.md:3–5` is correct:
\[
\boxed{d(2,b)=\frac{b}{2b-1}\qquad(b\ge2).}
\]

*Injection and per-bar bound: PROVED (`NOTE_a2.md:11–23`).*

Map each empty cell to its right neighbor. Maximality for horizontal dominoes makes that neighbor occupied, and translation is injective.

A horizontal domino has at most one image cell: its right cell has an occupied left neighbor.

A vertical \(b\)-bar has at most \(b-1\) image cells. Otherwise all \(b\) cells immediately to its left would be empty, permitting another vertical bar.

Since
\[
\frac12\le\frac{b-1}{b},
\]
every complete bar has at most the fraction \((b-1)/b\) of its cells in the image.

*Finite-square estimate: PROVED (`NOTE_a2.md:25–37`).*

For an \(N\times N\) square, empty cells outside the rightmost column map to occupied cells inside it.

A vertical bar cut by the square has \(c<b\) cells inside. Bounding all \(c\) as image cells exceeds its allowance \((b-1)c/b\) by less than one. At most \(2N\) vertical bars are cut by the top and bottom boundaries.

A horizontal domino cut at the left boundary contributes no image cell inside: its interior cell has its own occupied partner on the left.

A horizontal domino cut at the right boundary contributes excess at most one. In a given row, such a cut and an empty rightmost cell cannot both occur. Their combined contribution, including empty cells whose images leave the square, is therefore at most \(N\).

Hence
\[
E\le\frac{b-1}{b}X+3N,
\]
so
\[
(2b-1)X\ge b(N^2-3N).
\]
Taking lower limits proves the required density lower bound.

*Periodic construction: PROVED (`NOTE_a2.md:41–46`).*

Use vertical period \(2b-1\) and horizontal period two. In even columns cover rows \(0,\ldots,b-1\); in odd columns cover rows \(b-1,\ldots,2b-2\), modulo \(2b-1\).

Each column has empty runs of length \(b-1\). The empty row sets in adjacent columns are disjoint, so there are no horizontally adjacent empty cells. The packing is maximal and has density \(b/(2b-1)\).

The transposed formula for \(d(a,2)\) follows immediately. The strict comparison with \((b+2)/(2b+1)\) in `NOTE_a2.md:50` is also correct.

**Numerical checks.** I additionally reran `a2.py`; it exited zero. It checked the two injection properties on 63 generated maximal packings for \(b=2,\ldots,8\), the square inequality on 1,260 sampled squares, and the construction and deletion controls for \(b=2,\ldots,12\). The hand proof establishes the result for all \(b\).

The sandbox rejected priority adjustment and an optional byte-compilation cache write. Those operations were not bypassed; the verification programs reported above all completed successfully. No novelty claim or assessment of the notes’ historical-search statements is made here.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about two working notes in Japanese, `NOTE_ratio.md` and `NOTE_a2.md`, and their programs. They were written before the text of [AMR-2026-050](../papers/two-length-bar-packings/paper.md) and are not included; the line numbers refer to them. Their results are Theorems 3 and 2 of the published paper. “Proposition A” is Proposition 8 there, and M is the number A. `NOTE_ab.md` is the note of [ANS-533](ANS-533-codex-tromino-ab.md). The two certificates are published without any change as `data/certificate_ratio2.txt` and `data/certificate_ratio5.txt`. `check_ratio.py` and `test_ratio.py` were rewritten in English; for the new versions see [ANS-577](ANS-577-codex-050-confirm.md). The programs and logs of the review are not included. The request number was removed, and the word “frozen” was replaced by “submitted”; nothing else was changed. SHA-256 of the original report: `09cb00121a0a4455a19a316108fe747df8ef8185dda4e7183161a28f9984b39c`.
