# REQ-467: Independent verification of the \(24/41\) tromino packing bound

**Verdict: PROVED by a computer-assisted argument.** Both required window checks completed exhaustively, with safe pruning for \(6\times6\). The periodic upper bound, the translation-averaging argument, and the smaller \(27/47\) certificate all check out.

The finite enumeration results below are **numerical, exhaustive**. The pruning justification, averaging argument, boundary estimates, and density consequences are **proved**. No conjectural step remains in the claimed \(24/41\) result.

Verification completed on **2026-12-24, 11:26:02 JST**.

## 1. Independence and verdicts

I wrote the checker from NOTE §3.1–§3.3 and the certificate records. I did not open or reuse anything in the author's `src/`. I derived the averaging calculation independently before reading §3.4.

Programs and logs are in the reviewer's folder:

- `independent.cpp`: integer certificate expansion and exhaustive window checks.
- `small_check.py`: a separate Python implementation of the complete \(27/47\) check.
- `upper.py`: independent verification of the periodic configuration.
- `full.log`, `ceil.log`: completed large-check logs.

Line references below refer to the frozen `NOTE.md`.

| Location | Claim | Verdict |
|---|---|---|
| Lines 37–40 | Necessary local conditions for windows cut from maximal packings | **CORRECT** |
| Lines 44–61 | Certificate expansion and definitions of \(n,S,rc\) | **CORRECT** |
| Line 65 | Every legal \(4\times5\) window has \(S\ge0\) | **PROVED — exhaustive numerical check** |
| Lines 66–68 | Every legal \(6\times6\) window has \(rc\ge0\), with 2,446 equality windows | **PROVED — exhaustive numerical check with proved pruning** |
| Lines 74–76 | Uniform translation error estimate | **CORRECT** |
| Lines 78–85 | Transposition identities and positioned formulas | **CORRECT** |
| Lines 87–106 | Cancellation, boundary estimate, and plane lower bound | **CORRECT** |
| Lines 20–31 | Periodic maximal packing of density \(24/41\) | **CORRECT** |
| Line 125 | The \(27/47\) certificate | **PROVED — complete checks in C++ and Python** |

The reported \(6\times6\) survivor count is reproduced using a rounded-up integer cutoff. Section 3 explains the resulting 240-window difference from the sharper cutoff.

## 2. Certificate expansion and the \(4\times5\) check

### Method

The C++ checker assigns one of the seven labels
\[
\{.,<,=,>,\hat{\ },|,v\}
\]
to each cell in row order. It rejects a prefix precisely when it violates an internal horizontal or vertical compatibility condition, or completes three consecutive empty cells.

Boundary labels are unrestricted: a bar may continue outside the window. Thus the enumeration includes every locally legal window as defined in NOTE §3.1. No assumption that a locally legal window extends to a plane packing is needed.

Certificate records are expanded under the stated label-aware reflections and transposition. Every overlapping assignment is checked for consistency; unspecified patterns receive zero. The checker uses exact integer arithmetic throughout.

**Numerical, exhaustive:** the expanded tables are consistent.

| Table | Stored records | Expanded entries | Maximum absolute coefficient |
|---|---:|---:|---:|
| F | 21,868 | 87,286 | 52,278 |
| A | 94,846 | 377,618 | 617,637 |
| B | 61,164 | 244,474 | 652,800 |
| C | 31,875 | 254,392 | 234,798 |
| E | 19,261 | 76,976 | 25,848,948 |

In particular, the required identity \(C(\operatorname{TR}v)=-C(v)\) holds for the completed table, including zero entries.

### Results

**Numerical, exhaustive:**

| Quantity | Result |
|---|---:|
| Legal \(4\times4\) windows used to precompute \(n\) | 1,237,817 |
| Minimum \(n\) | 0 |
| Maximum \(n\) | 101,188 |
| Legal \(4\times5\) windows | **16,368,517** |
| Minimum \(S\) | **0** |
| Maximum \(S\) | 15,960,645 |
| Windows with \(S=0\) | 180 |

The first run reached the completed \(4\times5\) check, including certificate loading and \(4\times4\) preparation, in **6.80146 seconds**.

This verifies NOTE line 65 completely.

## 3. The \(6\times6\) check and pruning

Write \(Q(W)\) for the sum of the twelve \(S\)-values in the definition of \(rc(W)\). The four signed \(E\)-values have total absolute contribution at most
\[
4E_{\max}=103,395,792.
\]
Consequently,
\[
rc(W)\ge 41Q(W)-1,795,740-4E_{\max}.
\]

**Proved pruning rule.** Every constituent \(S\)-value is nonnegative by the completed \(4\times5\) check. A partial sum therefore cannot decrease when the remaining constituent windows are completed.

The exact threshold is
\[
\frac{1,795,740+4E_{\max}}{41}
=\frac{105,191,532}{41}
=2,565,647+\frac5{41}.
\]

Thus a prefix whose partial sum exceeds \(2,565,647\) can safely be discarded. Every completion of such a prefix satisfies
\[
rc(W)\ge
41(2,565,648)-105,191,532
=36>0.
\]

The implementation adds each constituent \(S\)-value as soon as its window is complete, checking both orientations.

### Completed results

**Numerical, exhaustive coverage of all legal \(6\times6\) windows:**

| Integer cutoff retained | Complete windows evaluated directly | Minimum \(rc\) | Equality windows | \(6\times6\) phase |
|---|---:|---:|---:|---:|
| \(Q\le2,565,647\) | 116,087,917 | **0** | **2,446** | 265.034 s |
| \(Q\le2,565,648\) | **116,088,157** | **0** | **2,446** | 252.397 s |

Both runs exited normally with status zero. Total elapsed times, including preparation, were **271.909 seconds** and **258.879 seconds**, respectively.

These were single-threaded exhaustive searches with proved pruning, not samples. Windows excluded by pruning have strictly positive \(rc\), so the reported minimum and equality count apply to **all** legal \(6\times6\) windows.

### Explanation of the survivor count

NOTE line 68 reports 116,088,157 survivors. This is exactly the count obtained with the rounded-up cutoff \(2,565,648\).

The sharper cutoff retains 240 fewer windows. Those additional 240 windows have \(Q=2,565,648\), and the bound above already gives \(rc\ge36\) for each. Hence the difference is harmless; both cutoffs are valid.

It would improve reproducibility to state the integer cutoff explicitly in NOTE §3.3.

## 4. Independent verification of the upper bound

For the supplied word \(w\), define the cell at row \(r\), column \(c\) by
\[
w[(c+59r)\bmod82].
\]

**Numerical, complete finite verification:**

- The word has length 82, containing 30 H cells, 18 V cells, and 34 empty cells.
- Its horizontal H runs have length exactly three, with starts
  \[
  3,9,15,21,28,36,50,64,72,79.
  \]
- In the direction of adding 59 modulo 82, its V runs have length exactly three, with starts
  \[
  8,25,41,58,70,78.
  \]
- There is no all-empty triple with step 1.
- There is no all-empty triple with step 59.

I also constructed every bar explicitly on the \(82\times82\) torus. Every prescribed occupied cell belongs to exactly one bar, and every prescribed empty cell belongs to none. The counts are **1,312 bars and 3,936 covered cells**.

**Proved consequence.** The runs partition the H and V cells into disjoint horizontal and vertical bars in the periodic lift to the plane. An additional bar could be placed exactly when three consecutive cells were empty in one of those two directions. The two empty-triple checks therefore establish maximality.

Each row contains 48 occupied cells per period of 82. Hence the ordinary square density exists and equals
\[
\frac{48}{82}=\boxed{\frac{24}{41}}.
\]

The Python verification took approximately **0.0099 seconds**, excluding interpreter startup.

## 5. Referee report on translation averaging

### Translation estimate

For
\[
B=a+\{0,\ldots,N-1\}^{2}
\]
and any bounded function \(|f|\le M\),
\[
\left|
\sum_{q\in B}f(q+t)-\sum_{q\in B}f(q)
\right|
\le 2N(|t_1|+|t_2|)M.
\]

**CORRECT — NOTE lines 74–76.** A unit shift changes two strips of \(N\) summands; arbitrary integer shifts follow by telescoping. The bound is uniform in both the configuration and the origin \(a\).

All windows used here exist because the packing is defined on the whole plane. Windows whose anchors lie in \(B\) may cross its boundary; the translation estimate controls their contribution.

### Transposition and cancellation

**CORRECT — lines 78–85.** The definition of \(n\) sums the two orientations, so \(n'=n\). The completed certificate gives \(C'=-C\). Transposing the left and right \(4\times4\) subwindows produces the upper and lower subwindows, respectively, yielding exactly the positioned formulas in lines 80–83.

In particular, the combined C contribution in \(S[q]+S'[q]\) is exactly
\[
-\bigl(C[q]+C[q+e_2]\bigr)
+\bigl(C[q]+C[q+e_1]\bigr)
=C[q+e_1]-C[q+e_2].
\]
Its sum is \(O(N)\). Thus C cancels between the two orientations without assuming any rotational symmetry of the packing.

Every F, A, B, and E correction is a bounded translation difference, and likewise contributes \(O(N)\).

### Bulk coefficients

Let \(X\) count covered cells in \(B\), and let all sums below range over anchors in \(B\). Translation averaging gives
\[
\sum \operatorname{cov}_4=16X+O(N).
\]
Therefore
\[
\sum n
=19,200X-11,200N^2+O(N),
\]
and
\[
\begin{aligned}
\sum(S+S')
&=400\sum n-8,310N^2+O(N)\\
&=7,680,000X-4,488,310N^2+O(N).
\end{aligned}
\]

Each orientation occurs six times in the \(6\times6\) expression, so
\[
\begin{aligned}
\sum rc
&=246\sum(S+S')-1,795,740N^2+O(N)\\
&=1,889,280,000X-1,105,920,000N^2+O(N).
\end{aligned}
\]

**CORRECT — lines 97–106.** All coefficients agree with an independent calculation. Since every actual \(6\times6\) window is legal, the exhaustive check gives \(\sum rc\ge0\). Hence
\[
X\ge
\frac{1,105,920,000}{1,889,280,000}N^2-O(N)
=\frac{24}{41}N^2-O(N).
\]

No periodicity or existence of a density limit is used.

### Explicit uniform boundary estimate

The error can also be made completely explicit.

Set
\[
M_n=101,188,\qquad M_S=15,960,645,
\]
using the exhaustive maxima above, and let \(M_F,M_A,M_B,M_C,M_E\) be the coefficient maxima in Section 2.

The sixteen offsets of a \(4\times4\) window give
\[
\left|\sum\operatorname{cov}_4-16X\right|\le96N.
\]
Successive translation estimates then give error constants
\[
\begin{aligned}
K_n&=1200\cdot96+8M_F=533,424,\\
K_S&=400K_n+400M_n+4(M_A+M_B+M_C)
     =259,865,740,\\
K_{rc}&=246K_S+1476M_S+4M_E
        =87,588,279,852.
\end{aligned}
\]
Here \(1476=41\cdot36\); the twelve offsets in the two orientations have total Manhattan length 18.

Thus
\[
\left|\sum rc-
\left(1,889,280,000X-1,105,920,000N^2\right)\right|
\le87,588,279,852N.
\]
Since
\[
\frac{87,588,279,852}{1,889,280,000}<47,
\]
we obtain the explicit bound
\[
\boxed{X\ge\frac{24}{41}N^2-47N}
\]
for every maximal packing and every translated \(N\times N\) square.

### Density convention and Goddard's formulation

For any fixed origin \(a\), the proved estimate implies
\[
\liminf_{N\to\infty}
\frac{|\operatorname{Cov}(P)\cap(a+\{0,\ldots,N-1\}^{2})|}{N^2}
\ge\frac{24}{41}.
\]
It also proves the stronger uniform statement obtained by taking the infimum over \(a\) before the liminf.

Goddard describes the mistiling ratio through covered proportions, without specifying a formal liminf convention for arbitrary nonperiodic packings. His §4 proof uses square regions and counts fully contained bars, with \(O(N)\) boundary losses. If \(D\) counts bars wholly contained in our square, then \(0\le X-3D\le8N\) for \(N\ge4\), since partly intersecting bars cover only a boundary strip of width two. Thus these density calculations agree, both for ordinary limits and for liminf. [Goddard, *Mistilings with Dominoes*, pp. 1 and 3](https://people.computing.clemson.edu/~goddard/papers/dominoMistiling.pdf)

The periodic construction attains the lower bound, so the minimum is attained and equals \(24/41\).

## 6. Complete verification of the \(27/47\) certificate

Let \(\phi\) be the \(2\times3\) table obtained from `F3.txt` by LR invariance and UD sign reversal, with zero on unspecified patterns.

For a legal \(3\times3\) window \(v\), define
\[
\Delta_\phi(v)=
\sum_{u=v,\operatorname{TR}v}
\left[\phi(u_{\rm top\ two\ rows})
-\phi(u_{\rm bottom\ two\ rows})\right].
\]

The exact inequality independently verified is
\[
\boxed{
J(v)=4\bigl(47\operatorname{cov}(v)-27\cdot9\bigr)
-2\Delta_\phi(v)\ge0.
}
\]
The factor 2 multiplying the divergence is part of this normalization.

**Numerical, exhaustive:** both implementations give:

| Quantity | Result |
|---|---:|
| Stored nonzero records | 72 |
| Expanded entries | 272 |
| Legal \(3\times3\) windows | **10,101** |
| Minimum \(J\) | **0** |
| Equality windows | 590 |

The C++ check took approximately **0.00105 seconds**. The separate Python checker, which enumerates horizontally legal rows and then checks their columns, took **2.139 seconds**.

**Proved density consequence.** Summing \(J\) over square anchors cancels the bounded potential differences up to \(O(N)\), while
\[
\sum\operatorname{cov}_3=9X+O(N).
\]
Hence
\[
0\le\sum J=1692X-972N^2+O(N),
\]
which proves
\[
X\ge\frac{972}{1692}N^2-O(N)
=\boxed{\frac{27}{47}N^2-O(N)}.
\]

This verifies the small certificate completely.

## 7. Literature actually checked

On 2026-12-24 JST, I searched:

- `Goddard Mistilings with dominoes 1995 mistiling ratio definition Conjecture 1`
- `"minimum density" "maximal" "tromino" packing 24/41`

I read the extracted text of Goddard's author-hosted paper, particularly pp. 1 and 3–4. Conjecture 1 states \(2m/(m^2+1)\), and the accompanying paragraph explicitly gives \(3/5\) for \(m=3\) and the lower bound \(6/11\). [Goddard, p. 4](https://people.computing.clemson.edu/~goddard/papers/dominoMistiling.pdf)

The verified periodic packing contradicts that stated conjecture because
\[
\frac35-\frac{24}{41}=\frac3{205}>0.
\]
No claim about novelty or priority is made.

## 8. Reproducibility and access limitations

From the working directory:

```sh
frozen_dir=path/to/the/submitted/files

clang++ -std=c++17 -O3 -DNDEBUG independent.cpp -o independent
./independent all "$frozen_dir/cert/cert_24_41.txt"
./independent ceil "$frozen_dir/cert/cert_24_41.txt"
./independent small "$frozen_dir/cert/F3.txt"
python3 small_check.py "$frozen_dir/cert/F3.txt"
python3 upper.py "$frozen_dir/cert/word82.txt"
```

Compiler: Apple clang 17.0.0, target `arm64-apple-darwin25.1.0`.

Input SHA-256 values were unchanged at the final verification:

```text
cert_24_41.txt
3b94232e03e0ef70ba3c618f93713bf8739d5b0b2411797d0c7b25b895a8fbc9

F3.txt
80930e88551555bc405119eb104b73eadd3f6625d888ff4585045ecc91b0273a

word82.txt
5152cc86ca530a283c6deb509af09cd747f824cba0a7df99bb4f614a44f48410

NOTE.md
b0e13ff31a3228d7b7698cd5a7af764fde91ee59c96930391239b5adbec55250
```

The initial request for niceness 15 was denied with `setpriority: Operation not permitted`; the `nice` utility nevertheless launched the checker at its existing priority. No priority workaround was attempted. The web tool returned the paper's full extracted text, but PDF screenshot requests failed; the literature comparison uses that accessible text.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a note (`NOTE.md`, not included), written before the text of [AMR-2026-020](../papers/maximal-bar-packings/paper.md). Sections 3.1 to 3.4 of the note correspond to the sections with the same numbers in the paper, and rc is called R there. The lower bound at the end of Section 5 of the report is Theorem 2, the periodic packing is that of Section 2, and the certificate for 27/47 is in Section 7. The files `cert_24_41.txt`, `F3.txt` and `word82.txt` are [`certificate_24_41.txt`](../papers/maximal-bar-packings/data/certificate_24_41.txt), [`certificate_27_47.txt`](../papers/maximal-bar-packings/data/certificate_27_47.txt) and [`word82.txt`](../papers/maximal-bar-packings/data/word82.txt), with the hashes given in the report. The programs written for the review are not included. Names of internal folders and files and links to files on the reviewer's machine were removed or replaced; nothing else was changed. SHA-256 of the original report: `a6feb9d7427376495d7271f038188fb06e6e8b8958d4651f47d5f3c079fa23cc`.
