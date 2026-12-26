# ANS-952: Referee report on AMR-2026-154, \(A(2)=5\)

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a working note (`NOTE.md`, `README.md` and folders `data` and `scripts`) from which [AMR-2026-154](../papers/cyclic-abelian-fifth-powers/paper.md) was made; its line numbers and the digest of the manifest refer to that note. `scripts/` is now `programs/`, and `data/ctrl.txt` is now `data/damaged.txt`. The programs of the reviewer are not included. In this copy the title is replaced, and one phrase that names the working folder of the reviewer is replaced by "of the reviewer (not included)". Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `0c2406734a58357732b674cc486dae6feb0450dc8948d57a15131d59c2b97c84`.

**Verdict: CORRECT, by a computer-assisted proof.** The argument proves the upper bound for the definition used by Peltomäki and Whiteland. The lower bound is theirs. I found no gap in Lemma 1, Proposition 2, or the induction. My independent programs accepted all 499 certificates and verified all 1,997 base pairs. The requested GitHub code search was blocked by API timeouts and rate limits. I make no novelty claim.

Line references below refer to the frozen `NOTE.md` and the named files in `scripts/`. I verified the manifest digest `251dd3151686056337be359cec6035f391f31679c5195a3d5cc59966696bbaa3` and all 17 entries in it.

## 1. The source and the statement

**CORRECT — `NOTE.md` lines 7–13, 110–111.**

The source is Jarkko Peltomäki and Markus A. Whiteland, *Avoiding abelian powers cyclically*. The following transcriptions use mathematical typesetting and join printed line breaks. [arXiv:2006.06307v2, pp. 2–3](https://arxiv.org/pdf/2006.06307v2) · [Published article](https://doi.org/10.1016/j.aam.2020.102095)

**Definition of \(\mathcal A(k)\), §1, p. 2**

> Let \(\mathcal A(k)\) be the least integer \(N\) such that for all \(n\) there exists a word of length \(n\) over a \(k\)-letter alphabet that avoids abelian \(N\)-powers cyclically.

**Definition 2.3, p. 3**

> Let \(w\) be a word. Then \(w\) avoids abelian \(N\)-powers cyclically if for each abelian \(N\)-power of period \(m\) occurring in the infinite word \(w^\omega\), we have \(m\geq |w|\).

**Theorem 1.1, p. 2**

> We have \(5\leq\mathcal A(2)\leq8\), \(3\leq\mathcal A(3)\leq4\), \(2\leq\mathcal A(4)\leq3\), and \(\mathcal A(k)=2\) for \(k\geq5\).

By Definitions 2.1–2.2, the exponent \(N\) counts consecutive nonempty blocks. Each has length \(m\), and each has the same counts of every letter. The period here is the block length. There is no minimal-period requirement. A forbidden occurrence can start at **any** position of \(w^\omega\), and its period satisfies **\(1\le m<|w|\)**. The occurrence can extend across several copies. Equality \(m=|w|\) is allowed. Indeed, \(N\) successive whole copies always give an example at equality. [Source, Definitions 2.1–2.3](https://arxiv.org/pdf/2006.06307v2#page=3)

Thus lines 7–11 use the right quantifiers. The construction supplies a word for each positive length, which gives \(\mathcal A(2)\le5\). The source gives \(5\le\mathcal A(2)\) in Theorems 1.1 and 4.3 and explicitly identifies the length-eight obstruction immediately after Theorem 1.1. Section 6 asks about the value 5. The separate question there about avoiding fourth powers at lengths other than eight is stronger than what this report needs. [Source, §§1, 4, 6](https://arxiv.org/pdf/2006.06307v2)

## 2. Hand proof

### Lemma 1 — CORRECT, PROVED

**Lines 17–18.** For binary words the pair \((|u|,|u|_1)\) determines both letter counts. It is additive under concatenation. This justifies using it throughout, including in place of a two-letter count vector.

**Lines 20–21.** Failure of goodness gives a positive \(m<N\). If \(m\le N/2\) there is already a witness. Otherwise use the complementary period. The reduction also works at equality.

**Lines 21–23.** For each original block, follow it by enough letters to complete exactly one circuit of length \(N\). The circuit is a rotation of \(U\), so the remaining \(N-m\) letters have vector \(\psi(U)-P\). This is independent of the block. Starting at the residue \(p_5\) and moving **forward** by \(N-m\) successively visits \(p_4,p_3,p_2,p_1,p_0\), since \(N-m\equiv-m\pmod N\). Thus the five complements occur consecutively in the required order. Choosing a nonnegative occurrence of the starting residue realizes them in \(U^\omega\). Repeated residues cause no difficulty. Both \(m\) and \(N-m\) are positive, and their minimum is at most \(N/2\).

This is also the period-complement argument of the source’s Lemma 2.7. [Source, Lemma 2.7](https://arxiv.org/pdf/2006.06307v2#page=4)

### Certificate definitions — CORRECT, PROVED

**Lines 27–29.** Write \(a=|\sigma_0|_1\), \(b=|\sigma_1|_1\). An input with length \(\ell\) and \(h\) ones has \(\ell-h\) zeros. Consequently the map in the note is explicitly

\[
\psi_\sigma(\ell,h)=(499\ell,\ a\ell+(b-a)h).
\]

Its determinant is \(499(b-a)\ne0\). This both defines the map on all of \(\mathbb Z^2\) and proves injectivity there, including on differences of prefix vectors. Its image is exactly \(L\), since \((1,0),(1,1)\) form a basis of \(\mathbb Z^2\) and map to the two generators.

**Lines 31–34.** The types cover all cuts. There is one zero-offset boundary type. Inside an image, the offsets are \(1,\ldots,498\). Inside the marker \(xy\), the offsets are exactly \(1,\ldots,|xy|-1\). When \(y=0\), this includes the cut after the last letter of \(x\) and before the appended zero. The whole marker ends at the next copy boundary. None of these rules needs a type for an interior cut of the one-letter \(y\).

The representatives have a direct interpretation. A cut inside a letter image can be measured from either end of that image. A cut inside the marker can be assigned to the position before or after the replacement \(z\). A boundary needs only the zero offset. When \(z=\varepsilon\), the two marker representatives coincide.

**Lines 36–44.** The quantifiers are sufficient. For each fixed \(y\), condition (i) applies to every admissible progression of cut types modulo \(L\). It allows a choice of one common \(z\) for that progression and individual representative choices at the six cuts. It requires an exact progression after those choices. This distinction is used correctly below.

### Proposition 2 — CORRECT, PROVED

**Lines 48–52 — setup.** Fix \(y\) first. Then \(U=\sigma(w)xy\) is one of the two required words, and

\[
N=499K+r+|y|\le499K+501.
\]

If it is bad, Lemma 1 gives a witness with \(0<m\le N/2\). Write its absolute cuts as \(p_j=p_0+jm\). One can discard whole copies before \(p_0\), so that the copy containing cut 0 has index zero.

**Lines 52–55 — copy numbers and boundaries.** Use half-open copies \([qN,(q+1)N)\) for assigning positions to copies. With the above normalization,

\[
E_j=\left\lfloor\frac{p_j}{N}\right\rfloor.
\]

Every step is nonnegative and advances by at most one copy. For \(0\le j\le3\),

\[
E_{j+2}-E_j
=\left\lfloor\frac{(p_j\bmod N)+2m}{N}\right\rfloor
\le1.
\]

The numerator is at most \(2N-1\). At \(2m=N\) the difference is exactly one, even when \(p_j\) is a copy boundary. This proves that adjacent jumps cannot both be one. The rule also resolves a cut landing exactly at the end of a copy.

**Lines 53–58 — position of each cut.** Within a copy, let the offset be \(u\in[0,N)\).

- If \(u=di\) with \(0\le i\le K\), take the boundary type and \(i_j=i\). This includes both the beginning of the copy and the end of \(\sigma(w)\).
- If \(u=di+t\) with \(0\le i<K\) and \(1\le t<d\), take \((w_{i+1},t)\) and \(i_j=i\).
- If \(u=dK+s\) with \(1\le s<r+|y|\), take the marker type \(s\) and \(i_j=K\).

These cases exhaust the half-open copy. The missing endpoint \(u=N\) has offset zero in the next copy. The prefix formula on line 58 follows by adding the full copies, the complete letter images and the remaining prefix.

**Lines 58–60 — reduction modulo \(L\).** The full image \(\psi_\sigma(\psi(w))\) and every complete-image prefix belong to \(L\). Hence

\[
\Phi_j\equiv \pi(c_j)+E_jX\pmod L.
\]

As the actual block increments are all \(P\), these six classes form an arithmetic progression in \(\mathbb Z^2/L\). This is precisely the premise of (i). It does not require the displayed vectors themselves to progress in \(\mathbb Z^2\).

**Lines 60–63 — the lift.** Choose the witnesses supplied by (i) and put \(Z=\psi_\sigma(\psi(z))\). Define a prefix of \((wz)^\omega\) by taking \(E_j\) copies of \(wz\), followed by the indicated prefix of \(w\). The representative determines whether to extend that prefix.

| Cut | Extra material in the source prefix | Change to the offset |
|---|---|---|
| Boundary | None | \(0\) |
| Interior of \(\sigma_a\), first choice | None | \(0\) |
| Interior of \(\sigma_a\), second choice | The next source letter \(a\) | \(-\psi(\sigma_a)\) |
| Marker, first choice | None | \(0\) |
| Marker, second choice | \(z\) | \(-Z\) |

In the last row the source prefix already contains the entire \(w\) from that copy. All the extensions are therefore legitimate. If \(z=\varepsilon\), the two marker choices give the same source position.

Each complete source copy contributes \(\psi_\sigma(\psi(w))+Z\) after applying the map. The offset contributes \(E_j(X-Z)\) as well as the chosen representative. The terms \(E_jZ\) cancel, and each extra letter in the table cancels the corresponding subtraction. Thus, exactly,

\[
\Phi_j=\psi_\sigma(\phi_j)+\rho_j.
\]

This identity holds for each of the six cuts, including boundary cuts. It also explains why \(z\) need not equal \(y\). The actual marker uses \(y\), while the lifted source uses the single choice of \(z\) from (i).

**Lines 62–63 — equal increments.** By (i), the differences of the \(\rho_j\) are all the same integer vector \(C\). Subtracting the exact identities gives

\[
\psi_\sigma(\phi_{j+1}-\phi_j)=P-C.
\]

The injectivity proved above implies equality of the five source differences. No assumption that the source positions increase has been used yet.

**Lines 65–67 — the range of \(k'\).** Taking first coordinates gives

\[
499k'=m-C_{\rm len}.
\]

Since \(C_{\rm len}\le499\) and \(m\ge1\), the integer \(k'\) is greater than \(-1\), hence nonnegative. In particular the one-sided inequality in (i) suffices.

For the other direction the bounds in the note hold for every representative.

- A letter offset is \(t\) or \(t-499\), with \(1\le t\le498\).
- A marker offset is \(s\) or \(s-499|z|\), with \(1\le s\le500\).
- A boundary offset is zero.

Thus all representative lengths lie in \([-498,500]\). The length of \(X-Z\) lies in \([-497,501]\). At most three of the five jumps can equal one. The endpoint difference of the six-term progression therefore satisfies

\[
|5C_{\rm len}|
\le (500-(-498))+3\cdot501
=2501.
\]

Integrality gives \(|C_{\rm len}|\le500\). Consequently

\[
k'\le\frac{N/2+500}{499}
\le\frac K2+\frac{750.5}{499}
<\frac K2+2\le K.
\]

The strict inequality is already present before the last comparison. In particular it survives \(K=4\).

**Lines 69–70 — \(k'\ge1\).** Each \(\phi_j\) is a prefix vector of the same infinite word. Their lengths now increase in steps of \(k'\). The intervening factors have equal lengths and equal numbers of ones, so they are abelian equivalent. The period is strictly less than \(K\), hence strictly less than either possible source length \(K\) or \(K+1\). The assumed goodness of the selected \(wz\) gives the contradiction. The factors may cross copy boundaries, as permitted by the definition.

**Lines 72–74 — \(k'=0\).** Equal prefix lengths in a fixed infinite word specify the same absolute position. In particular, their counts of ones agree too. Denote this position by \(q\), and put \(B=K+|z|\). A useful way to check the localization is to list the possible positions relative to the start of source copy \(E_j\).

| Actual cut in copy \(E_j\) | Possible values of \(q-E_jB\) |
|---|---|
| Boundary after \(i\) images | \(i\) |
| Interior of image of \(w_i\), \(1\le i\le K\) | \(i-1\) or \(i\) |
| Interior of \(xy\) | \(K\) or \(K+|z|\) |

This gives the following exhaustive cases.

1. **Interior source boundary.** If \(q=tB+i\) with \(1\le i<K\), only copy \(t\) can contribute. A cut can be inside the image of \(w_i\), at the boundary after it, or inside the image of \(w_{i+1}\). All lie in the same occurrence of \(\sigma(w_i)\sigma(w_{i+1})\), including the intervening boundary.
2. **At the marker with \(z=0\).** Here \(B=K+1\). At \(q=tB+K\), the cuts can come from the last image of copy \(t\), its terminal image boundary, or its marker. At \(q=(t+1)B\), they can come from the marker of copy \(t\), the start of copy \(t+1\), or its first image. In either case the same junction \(\sigma(w_K)xy\sigma(w_1)\) contains them.
3. **At the junction with \(z=\varepsilon\).** Here \(B=K\), so the end of one \(w\) and the beginning of the next coincide in source coordinates. The end of the last image, the marker cuts, the next copy boundary and the beginning of the first image are all covered by that same junction. At absolute position zero there is no preceding copy in the one-sided word. The available cuts are a subset of this description, and the same junction occurs at every later copy boundary.

In particular, the table concerns the absolute integer \(q\), not just \(q\bmod B\). This prevents cuts from different occurrences of a repeated junction from being combined incorrectly. The only ambiguity in the copy number at a fixed \(q\) is between adjacent copies when their endpoints coincide. This remains true at \(K=4\).

In every case, all six **actual** cuts lie in one occurrence of the stated finite factor, with endpoints allowed. The segment from the first to the last cut is contained in that factor. This is exactly where condition (ii) applies. The zero-step case is complete.

## 3. Review of the supplied checker

**CORRECT for conditions (i) and (ii) on well-formed certificates.** The program has a separate limitation as an input validator. I checked the missing input constraints independently on the frozen data.

### `check.cpp`

| Lines | Verdict | Finding |
|---|---|---|
| 14–17, 20–22 | **CORRECT** | The key is a complete invariant of the lattice class. The modulus is positive after excluding equal weights. |
| 23–25 | **CORRECT** | Both values of \(y\), the single boundary type, both sets of 498 image cuts and precisely the strict interior cuts of \(xy\) are enumerated. |
| 26 | **CORRECT** | Every cut index is retained in its bucket. Distinct cut types with the same class remain available separately. |
| 27–28, 34–37 | **CORRECT** | All first pairs, both possible first jumps and every allowed continuation are visited. Every compatible cut in each bucket is tried. |
| 29–33 | **CORRECT** | Both choices of \(z\) and all effective representative choices are tested. The progression test is exact in both coordinates and the length bound is one-sided. |
| 39–40 | **CORRECT** | All ordered letter pairs, both local forms, all fitting positive periods and all starting positions are covered. |
| 18–20, 42–44 | **CORRECT as a report of the tested rows** | The printed totals require interpretation. Input validation and residue coverage need additional checks before using the output as a proof. |

For the invariant in lines 16–17, let \(A=(d,a)\), \(B=(d,b)\) and \(g=|a-b|>0\). Both generators are killed by

\[
(\ell,h)\longmapsto
\left(\ell\bmod d,\ (dh-b\ell)\bmod dg\right).
\]

Conversely, an element of the kernel has \(\ell=dq\) and \(g\mid h-bq\). Thus it is \(qB\) plus an integer multiple of \((0,a-b)=A-B\). This proves that the kernel is exactly \(L\). The packed key is unambiguous because its low component is in \([0,d-1]\). The integer sizes are ample for these data.

For the recursion, let \(v_j=\pi(c_j)\). The first pair fixes the quotient difference

\[
D=v_1-v_0+E_1X\pmod L.
\]

If the next jump is \(e\), the next unshifted vector must satisfy

\[
v_j\equiv v_{j-1}+D-eX\pmod L.
\]

This is the lookup on line 36. The test on line 35 prohibits a jump just after a jump. The initialization on line 37 includes both possible initial increments. The recursion therefore enumerates exactly the antecedents of (i). Reaching depth six invokes the existential test for that particular path. A failed lift propagates out as a failure of the certificate.

In lines 30–33, choosing the second representative at a marker when \(z=\varepsilon\) is suppressed. It duplicates the first representative, so this optimization loses no witness. Boundaries have only their zero representative. Both possible image vectors are subtracted for the appropriate letter types. The code checks \(C_{\rm len}\le d\), including the possibility of negative length differences.

In lines 39–40, equality of five one-counts suffices because the five lengths are identical and the alphabet is binary. The loops allow a factor ending exactly at the right endpoint.

**Input-validation qualification — lines 18–20, 42–44.** The program takes \(d\) from the first image. It checks matching image lengths, marker length and distinct image weights. It does not enforce \(d=499\), the binary alphabet, \(2\le r\le500\), or the exact required set of input rows. The distinct-residue count alone cannot establish that set. These checks matter if the program is used on arbitrary input. They cause no gap for the frozen files, whose dimensions, alphabet and coverage I verified separately.

### Other supplied verification code

- **`cyc.cpp` lines 6–7 — CORRECT.** For a word of length \(n\), every start is represented by \(0\le s<n\). The code checks \(1\le m<n\), and \(s+5m<6n\). Its prefix array is sufficient. The caller must supply the word field alone.
- **`verify_base.py` lines 3–21, 24–26 — CORRECT.** For each period through \(\lfloor n/2\rfloor\), the addition-by-period orbits cover all starts. A short orbit of length below five admits five consecutive equal weights exactly when the entire orbit is constant. A longer orbit needs just four additional entries at the end. Lemma 1 justifies the period reduction.
- **`small.cpp` lines 8–13 — CORRECT for the stated length-eight counts.** It enumerates the binary words and uses the half-period reduction. The complement argument works for four blocks as well as five.
- **`e2e.py` lines 3, 6, 13–15 — reproducibility qualification.** The path is tied to a local directory, as acknowledged in `README.md`. The script also pairs results using `zip` without checking the subprocess exit code or the exact number of outputs. For a portable rerun, derive the paths from the input or script location, require a successful exit, and check the output count. The separate direct tests below cover the mathematical claim.

## 4. Independent finite verification

### Method

**COMPUTED.** I wrote `audit.cpp` from the certificate specification before reading `check.cpp`. I used a different quotient representation, different enumeration of the jump schedules and a different lift test.

For \(A=(d,a)=\psi(\sigma_0)\) and \(g=|a-b|\), I reduced \(v=(t,h)\) to

\[
q=\left\lfloor t/d\right\rfloor,\qquad
R(v)=\bigl(t-qd,\ (h-qa)\bmod g\bigr).
\]

Subtracting \(qA\) normalizes the length into \([0,d-1]\). The remaining ambiguity at equal length is exactly a multiple of \(A-B=(0,a-b)\). This proves that the reduction classifies cosets, including when the original length is negative.

For each \(y\), the program constructs a separate direct-index table for each \(e=0,1,2,3\), containing all cut types at \(R(\pi(c)+eX)\). It enumerates the five-bit masks with no neighboring set bits, giving all 13 possible jump patterns. For a fixed pattern it takes every ordered pair of first cuts, obtains the difference in the quotient, and successively looks up the required shifted classes for cuts 2 through 5. Each table entry contains a list, so class collisions preserve every choice of type.

For each complete progression, the program tries the two values of \(z\). For a fixed \(z\) it forms the allowed actual vectors at each index, including the \(E_j(X-Z)\) term. It selects the first two actual vectors, which determine the entire integer progression. It rejects a candidate step of length greater than 499 and tests membership of the four predicted later vectors in their respective sets. This is equivalent to the existential lift test because once the first two terms are chosen the remaining values are forced.

For (ii), for each possible period \(m\) and each starting residue modulo \(m\), I scanned consecutive disjoint length-\(m\) blocks of the finite word. A run of five equal one-counts detects exactly a forbidden factor. Every possible starting position occurs in one such scan.

The second independent program, `circle.cpp`, works directly on the periodic word. For increasing \(m\), it updates an array of the numbers of ones in the length-\(m\) windows at every circular start. For each start \(i\) it compares the entries at \(i,i+m,\ldots,i+4m\) modulo the word length. It checks **all** \(1\le m<n\), without using Lemma 1. I also used the same definition with four blocks for the lower-bound check.

### Results

| Test | Range | Result |
|---|---|---|
| Certificate input | All 499 rows | Exactly \(r=2,\ldots,500\), in order. Binary strings, both image lengths 499, marker length \(r\), unequal image weights throughout. |
| Conditions (i) and (ii) | All 499 certificates, both \(y\) values | **499 accepted, 0 rejected** |
| Complete progressions reaching the lift test | All accepted rows, both \(y\) values | **19,893,446** cut-type and jump-pattern combinations, all lifted |
| Base data | Every \(n=1,\ldots,1997\) | **1,997 pairs passed** for \(W,W0\), with lengths and alphabet checked |
| Length-eight lower-bound check | All \(2^8=256\) binary words | **0** avoid abelian fourth powers cyclically, **64** avoid abelian fifth powers cyclically |
| Direct image checks | One base word for every certificate, both endings | **499 pairs passed** |
| Negative image checks | Six certificates, both endings | **6 pairs failed** as expected |

The progression count is over the full quantified cut-type search. It counts the choices of cut types and admissible jumps, before counting any multiplicities of possible witnesses \(z,\pi'_j\).

For the direct image tests I took the base words in the file, cycling through \(K=4,5,6,7,8,9,12\) as \(r\) ran from 2 to 500. For every row I formed \(\sigma(w)x\) and separately tested that word and its extension by zero. These checks include \(K=4\), the lower endpoint of the proposition. For \(r=2,3,250,498,499,500\) I also used \(w=000000\). Both outputs failed in all six cases. The six equal images already contain five equal consecutive blocks of length 499.

### Damaged controls

**COMPUTED.** I tested the supplied controls and a second set that exercises both rejection paths. My checker tests (ii) first, so the failure columns below are disjoint.

| Input | Rows | Failed (ii) | Passed (ii), failed (i) | Accepted |
|---|---:|---:|---:|---:|
| Frozen `data/ctrl.txt` | 60 | 59 | 0 | 1 |
| Independent alterations | 24 | 16 | 6 | 2 |

For the second set I took \(r=2,3,250,498,499,500\). For each row I made four separate variants by replacing the first five characters of \(\sigma_0\) by zeros, interchanging the two images, reversing \(x\), or reversing \(\sigma_0\). All 24 variants passed the structural input checks. Six reached condition (i) and were rejected there. This supplies a control for a failure that a local fifth-power scan alone would miss.

A damaged certificate can still be valid. These outcomes agree with the intended distinction between perturbing a word and invalidating the mathematical conditions.

### Reproduction information

The independent sources are `audit.cpp` and `circle.cpp` of the reviewer (not included). I compiled them with Apple Clang 17, C++17 and `-O3`, with assertions enabled. The runs were sequential. The complete certificate run reported approximately 140 user CPU seconds and 5.9 MB maximum resident memory. The full circular run reported approximately 33 user CPU seconds and 5.1 MB maximum resident memory.

Using `F` for the frozen directory, the principal invocations are

```sh
clang++ -std=c++17 -O3 audit.cpp -o audit
./audit "$F/data/certificates.txt"
./audit "$F/data/ctrl.txt" controls
clang++ -std=c++17 -O3 circle.cpp -o circle
./circle "$F/data/base.txt" "$F/data/certificates.txt"
```

The control argument relaxes the required row sequence and acceptance count. The checker still tests the certificate conditions. The original data files were read in place.

## 5. Computation and induction in the report

**Lines 78–79 — CORRECT, COMPUTED.** The base file covers every length from 1 to 1997. I verified both words in each pair independently, including the appended zero at its own new cyclic length.

**Lines 81–83 — CORRECT, COMPUTED and PROVED.** The data cover the entire required interval of representatives. All 499 certificates pass. The completeness of the stated invariant is proved in §3 above.

**Lines 85–88 — CORRECT as controls, COMPUTED.** I reproduced the 59 rejections among the 60 supplied damaged rows. I independently tested all 499 image pairs with the deterministic selection of source lengths described above. My selection need not coincide with the original random selection. The six negative pairs also failed. These tests are diagnostic. The universal implication follows from Proposition 2.

**Line 90 — CORRECT, COMPUTED.** The exhaustive counts are 0 and 64. The first count supplies the obstruction needed for the lower bound. If an abelian fourth power occurs, its first \(j\) blocks give an abelian \(j\)-power for \(2\le j\le4\), with the same forbidden period. Thus the obstruction excludes all smaller candidate thresholds as well.

**Lines 96–97 — CORRECT, PROVED given the verified finite inputs.** For \(n\ge1998\), use Euclidean division of \(n-2\) by 499:

\[
K=\left\lfloor\frac{n-2}{499}\right\rfloor,\qquad
r=2+((n-2)\bmod499).
\]

Then \(2\le r\le500\), \(n=499K+r\), and \(K\ge4\) because \(1998-2=4\cdot499\). Also \(K<n\). The first new case is \(1998=499\cdot4+2\). The last case with that quotient is \(2496=499\cdot4+500\), followed by \(2497=499\cdot5+2\). The interval of representatives includes residues 0 and 1 as 499 and 500.

Strong induction gives \(H(K)\), hence one source \(w\) for which **both** \(w\) and \(w0\) are good. The certificate for \(r\) and Proposition 2 then give the single word \(W=\sigma(w)x\) with both \(W\) and \(W0\) good. This proves \(H(n)\). The argument needs no assumption on how the witness of \(H(K)\) was chosen.

The result is therefore

\[
\boxed{\mathcal A(2)=5}.
\]

The hand argument proves the reduction and induction. The base cases and certificate premises are finite computational results, independently reproduced here.

## 6. Additional remarks in the note

**Lines 101–103 — CORRECT in the sense needed for the motivating observation.** The crossing assertion can be made precise. Let \(F_a(t)\) count ones up to position \(t\) along the periodic extension of \(\sigma_a\), with \(F_a(0)=0\), extended to all integral \(t\) by \(F_a(t+d)=F_a(t)+|\sigma_a|_1\). Write \(X=(s,h)\). Consider

\[
D(t)=F_0(t)-F_1(t-s)-h.
\]

Its step changes are in \(\{-1,0,1\}\), while \(D(t+d)-D(t)=a-b\ne0\). Thus it takes opposite signs sufficiently far in opposite directions and vanishes somewhere. At such a point the two prefix vectors agree after translation by \(X\). Reducing their positions modulo \(d\) changes the vectors only by elements of \(L\). A zero offset uses the boundary type. This gives a collision of a cut class with a translated cut class. For example, repeatedly using the first class before one jump and the matching translated class afterwards gives a constant progression in the quotient. This explains the obstruction to simply forbidding all such progressions.

**Lines 104–105 — CORRECT, PROVED.** For even length \(n\), let \(f(i)\) count the ones in the circular half of length \(n/2\) starting at \(i\). If the total weight is \(T\), then \(f(i+n/2)=T-f(i)\) and consecutive values differ by at most one. When \(T\) is even, some value equals \(T/2\). The complementary halves are then abelian equivalent and repeat alternately forever, giving period \(n/2\). Among \(W,W0\), one has even length and both have the same weight, so their simultaneous goodness forces odd weight. If \(n\) is odd, the two extensions \(W0,W1\) both have even length and opposite weight parities, ruling out simultaneous goodness of all three.

**Line 106 — CORRECT for the residue choices.** The representatives 499 and 500 have the stated residues. The observation about earlier searches with short markers is a report of search behavior. I did not reproduce that search. It is unnecessary for the proof.

## 7. Prior work and search record

**Lines 110–111 — CORRECT.** The source and its bounds agree with the cited paper. The binary lower bound and the specific obstruction at length eight are explicit there. [Peltomäki and Whiteland, *Avoiding abelian powers cyclically*](https://arxiv.org/abs/2006.06307)

**Lines 113–115 — CORRECT as a description of the cited record.** The Zenodo record dated 4 December 2026 reports \(\mathcal A(3)=3\). Its abstract describes a 300-uniform morphism, 299 markers, 152 base words and a finite verification. It explicitly leaves \(\mathcal A(2)\) and \(\mathcal A(4)\) open. The uniform morphism and residue-marker approach therefore has a documented antecedent. I checked the record and its description, without independently refereeing the ternary proof. [Zenodo concept DOI](https://doi.org/10.5281/zenodo.24822001) · [Version DOI](https://doi.org/10.5281/zenodo.24822002) · [DataCite metadata](https://api.datacite.org/dois/10.5281/zenodo.24822001)

**Lines 117–118 — limited search finding.** In the searches below I found no later resolution of the all-length cyclic questions for \(\mathcal A(2)\) or \(\mathcal A(4)\). The GitHub code-search limitation is material to the scope of that statement.

### Search log

Searches were conducted on **26 December 2026 JST**, during the review interval recorded by the system clock from **14:10:20 to 14:23:03 JST**.

- **DataCite.** I searched topic phrases including `"abelian powers"`, `"avoiding abelian"`, `"abelian 5-powers"`, `"abelian cubes" AND cyclically`, `"abelian squares" AND cyclically`, `"abelian" AND "cyclically"`, `"abelian" AND "cyclically" AND "words"`, and `"cyclic avoidance" AND (word OR abelian)`. I also used variants involving fifth powers, fourth powers, circular words and four-letter alphabets. I searched the source number `2006.06307` and the journal DOI `10.1016/j.aam.2020.102095`. The exact arXiv-number query returned zero DataCite matches, although the source appeared under topic and author searches. The DOI search returned three records, including the two records for the ternary work. [DataCite topic search](https://api.datacite.org/dois?query=%22abelian%20powers%22) · [DataCite journal DOI search](https://api.datacite.org/dois?query=%2210.1016%2Fj.aam.2020.102095%22)
- **DataCite author searches.** I queried `Peltomäki` and `Whiteland` separately with `abelian OR cyclically`, and together with the cyclic or abelian-powers topic. I searched `"He, Zixuan"` with topic restrictions, including title and description fields. The broad creator-plus-words query returned 1,162 records, of which I inspected the first 100. I also inspected the narrower title results, including the 22 returned for the creator with `abelian`, `cyclically` or `cyclic avoidance` in the title. One additional exact-phrase query for `"abelian powers cyclically"` failed at the DataCite backend. Other topic queries returned the source and the ternary records. [DataCite author and topic search](https://api.datacite.org/dois?query=creators.name%3A%22He%2C%20Zixuan%22%20AND%20%28titles.title%3Aabelian%20OR%20titles.title%3Acyclically%20OR%20titles.title%3A%22cyclic%20avoidance%22%29)
- **arXiv.** I searched the arXiv interface for `"abelian powers"` (19 results), `"abelian" AND "cyclically" AND "words"` (20), `"abelian squares" AND "circular"` (no matches), and `"abelian 5-powers"` (one). I inspected the result lists. The single fifth-power hit was arXiv:2605.20504. I also used web searches restricted to arXiv for cyclic avoidance, abelian powers and the binary and four-letter cases. [arXiv topic search](https://arxiv.org/search/?query=%22abelian+powers%22&searchtype=all) · [arXiv cyclic search](https://arxiv.org/search/?query=%22abelian%22+AND+%22cyclically%22+AND+%22words%22&searchtype=all) · [arXiv:2605.20504](https://arxiv.org/abs/2605.20504)
- **GitHub code search — BLOCKED.** I submitted the quoted arXiv number `"2006.06307"` to GitHub code search. The API returned HTTP 429, then HTTP 408 on a retry after the indicated delay, followed by another HTTP 429. I obtained no usable code-search result set. A separate web-index search for the number and title on GitHub produced no relevant hit. The GitHub code-search check remains incomplete.

### Related results distinguished from the requested problem

Two December 2026 records by Zixuan He surfaced in the author search. One concerns counting avoidance under a strong factor-count definition. The other concerns binary morphism tests and avoidance questions including ninth powers. Their abstracts do not give an all-length cyclic construction for either target here. [Exact counting of strong abelian-power avoidance](https://doi.org/10.5281/zenodo.25144132) · [Abelian power avoidance and the limits of binary morphism tests](https://doi.org/10.5281/zenodo.25258577)

For four letters, I found a November 2026 record constructing families of lengths for circular abelian-square avoidance. Its stated test bounds the **combined** length of the two blocks by the circumference. The cyclic question here also tests periods above half the circumference and below the full circumference. The distinction matters even before considering whether every length is covered. [Four-letter circular abelian-square-free words](https://doi.org/10.5281/zenodo.23930689)

The source itself distinguishes existence for every length from existence for arbitrarily large lengths. In particular, its \(\mathcal A_\infty(4)=2\) does not settle \(\mathcal A(4)=2\). The same distinction is recorded in Theorem 22 of the later survey by Fici and Puzynina. [Peltomäki–Whiteland, Theorems 1.1–1.2](https://arxiv.org/pdf/2006.06307v2#page=2) · [Fici–Puzynina, *Abelian Combinatorics on Words: a Survey*](https://arxiv.org/abs/2207.09937)

**Final assessment.** The frozen report establishes the binary statement under the source’s cyclic definition. The hand proof is **CORRECT**, the required finite premises are **COMPUTED** over their full stated ranges, and the induction is **PROVED** from those premises. The incomplete GitHub search limits the literature review. It does not affect the mathematical verification.
