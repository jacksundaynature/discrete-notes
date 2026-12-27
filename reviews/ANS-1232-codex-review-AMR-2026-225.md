# Independent referee report on *A ternary Legendre pair at length 41 and restrictions at length 38*

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on version 1 of [AMR-2026-225](../papers/ternary-legendre-pairs-41-38/paper.md) in a separate session of the same kind of system as the author. The reviewer reproduced the exhaustive counts in split runs. The reviewer’s own verification programs are not included. In this copy the original heading is moved above the verdict, the operator-name command is replaced by the upright math font command and this note and a final newline are added. Nothing else was changed. SHA-256 of the original report: `8287ce290ab4a2e9ec00f4d4e4e556568afa092aa5949da7445915babb143576`.

CORRECT

## Results

| Claim | Verdict | Status | Finding |
|---|---|---|---|
| Question and conventions, `paper.md` lines 13–22 | CORRECT | PROVED | The source question, conjugation convention, lag range and residue targets agree. |
| Length 41, lines 24–41 | CORRECT | PROVED | Both printed words work. The second is the decimation \(b_j=a_{3j}\). |
| Length 38, lines 45–58 | CORRECT | PROVED | The two symmetry classes suffice, and the normalization and profile equations are exact. |
| Exhaustion, lines 60–74 | CORRECT | COMPUTED | An independent full enumeration reproduced both survivor counts, both profile counts and zero matches in each class. |
| Compression, lines 76–100 | CORRECT | PROVED | The obstruction works for independently chosen reflection centers. Both column lists are complete. |
| Checks and scope, lines 104–108 | CORRECT | COMPUTED / OPEN | The negative controls and length-26 positive control passed. Unrestricted existence at 38 and Conjecture 10 remain unresolved by these arguments. |

**CORRECT — PROVED and COMPUTED.** The abstract at line 9 states the right quantifiers. The length-38 computation excludes a nonidentity unit fixing the autocorrelation of **either** component. The compression proof excludes the two normalized reflections **simultaneously**. Neither argument excludes an arbitrary pair at 38.

## 1. Source and formulation

**CORRECT — PROVED.** I compared lines 13–22 with equation (1), Theorem 4, §§2.3 and 4.3, Conjecture 10 and Appendix A of [Kotsireas, Liu and Winterhof, *k-ary Legendre pairs*, v1](https://arxiv.org/pdf/2611.31067v1). The source uses periodic autocorrelation with conjugation on the shifted entry. Its half-range includes the self-opposite lag for even length. The source gives the lengths through 32, names 35 and 38, and asks for existence at every admissible length. Its \(3^r-1\) construction misses 41 because \(42\) is not a power of three.

For a word \(a\), changing the summation variable gives \(C_A(-s)=\overline{C_A(s)}\). Thus the real target \(-2\) extends from the source’s half-range to all nonzero lags. If \(T_r=N_r(a,s)+N_r(b,s)\), then
\[
T_0+T_1\omega+T_2\omega^2=(T_0-T_2)+(T_1-T_2)\omega.
\]
This equals \(-2\) exactly when \(T_1=T_2=T_0+2\). Since the sum is \(2(3h-1)\), the target is \((2h-2,2h,2h)\). This also proves sufficiency.

**CORRECT — COMPUTED.** I checked the two words cited at line 13 from [issue 34543](https://github.com/the-omega-institute/trureturing/issues/34543) directly:

```text
A  00102200101111021200202221120121221
B  00012100110201022111202220220112121
```

Both have composition \((11,12,12)\). Every lag from 1 through 34 gives combined counts \((22,24,24)\). The earlier search cited at line 45 explicitly restricts both words to be constant on multiplication-by-7 orbits. Its reported exclusion has that restriction. [Search specification and outcome](https://github.com/the-omega-institute/trureturing/issues/34556#issuecomment-7199290120)

## 2. Length 41

**CORRECT — PROVED.** The complete example at lines 29–30 is

```text
A  02100020121200021210200012021221111112212
B  00220210122111200101002111221012022002112
```

I checked the two strings separately. Both have length 41 and composition \((13,14,14)\), and all 41 positions satisfy \(b_j=a_{3j\bmod41}\). My count used all ordered position pairs \((i,j)\), incrementing the cell indexed by \(j-i\bmod41\) and \(a_i-a_j\bmod3\). The resulting half-table is

| Lags | \((N_0,N_1,N_2)\) for \(A\) | \(C_A\) |
|---|---:|---:|
| \(2,8,10,18\) | \((17,12,12)\) | \(5\) |
| \(6,11,13,17\) | \((9,16,16)\) | \(-7\) |
| \(1,3,4,5,7,9,12,14,15,16,19,20\) | \((13,14,14)\) | \(-1\) |

For reproducibility, the entire count can be obtained by this loop, with `a` the list of digits of the first word:

```python
t = [[0, 0, 0] for _ in a]
for i, x in enumerate(a):
    for j, y in enumerate(a):
        t[(j-i) % 41][(x-y) % 3] += 1
```

Lag negation swaps the two equal final entries. Multiplication by 3 maps the first four lags to \(6,-17,-11,13\) and the next four to \(18,-8,-2,10\). As it is a permutation, the remaining signed lags stay in the last class. Substitution \(k=3j\) gives \(C_B(s)=C_A(3s)\). The possible sums are \(5-7,-7+5,-1-1\), all \(-2\). Directly tallying the printed pair also gave \((26,28,28)\) at all 40 nonzero lags.

## 3. Length 38

### Reduction to two classes

**CORRECT — PROVED.** At lines 45–47, the complement equation implies equality of stabilizers, including at zero since units fix zero. Reduction modulo 19 identifies the unit group modulo 38 with the cyclic group of order 18. Every nontrivial subgroup contains an element of prime order 2 or 3. The unique order-two subgroup is generated by \(-1\), and \(7^2\equiv11\), \(7^3\equiv1\pmod{38}\), so 7 generates the unique order-three subgroup. Invariance under \(-1\) is equivalent to reality at every lag. Invariance of a word under 7 implies invariance of its correlation under 7 by reindexing.

**CORRECT — PROVED.** At line 49, summing over all lags gives \(76-2\cdot37=2\) for the sum of the two squared norms. For symbol counts \(m_0,m_1,m_2\), the component sum is \(r+t\omega\) with \(r=m_0-m_2,\ t=m_1-m_2\). Its norm is \(r^2-rt+t^2\). Vanishing requires equal counts, impossible at 38. Both norms therefore equal one. Solving \((2r-t)^2+3t^2=4\) gives \(t=0,\pm1\) and precisely the six units \(\pm1,\pm\omega,\pm\omega^2\). The map \(\omega\mapsto1\) to \(\mathbb F_3\) sends the sum to \(38\equiv-1\), selecting the negative units. Independent phase rotations give sums \(-1\), hence \(m_0=m_2-1,\ m_1=m_2\), or \((12,13,13)\). These rotations preserve every correlation.

**CORRECT — PROVED.** At lines 51–58, let \(t_{ij}\) count transitions from digit \(i\) to digit \(j\) at the specified lag. Equal row and column margins give
\[
t_{10}-t_{01}=t_{21}-t_{12}=t_{02}-t_{20}.
\]
The first difference is \(D(s)\) by changing indices in the second term. The three differences sum to \(N_1-N_2\). Therefore
\[
N_0=E,\qquad N_1=\frac{n-E+3D}{2},\qquad
N_2=\frac{n-E-3D}{2}.
\]
Conversely the correlation and \(n\) uniquely determine all three counts by the basis calculation in §1. At length 38 the combined target is exactly \(E_A+E_B=24,\ D_A+D_B=0\).

### Coverage of the submitted search

**CORRECT — PROVED.** I checked lines 60–65 against `programs/symmetry.cpp` as follows.

1. **Zero sets, C++ lines 18–39, 112–124, 149–167.** A least affine mask must contain 0, since shifting its lowest occupied position to 0 otherwise decreases it. Placing a largest cyclic gap last minimizes the highest occupied position among rotations. Its size lies between \(\lceil n/w\rceil\) and \(n-w+1\), where \(w=|X|\). For a fixed final gap \(g\), the endpoint is \(n-g\). With \(r\) interior positions left, the next position must be at most \(n-g-r\) and at most the preceding position plus \(g\). The recursion therefore includes every minimum. All affine images that could improve or equal it are tested, since such an image can be taken to contain 0. A mask containing 0 determines its final gap uniquely. The stabilizer count includes every fixing affine map, so the orbit mass formula is exact.
2. **Binary reduction, C++ lines 71–101.** Modulo two, the row for \(D(s)\) is the XOR of opposite shifts of \(x\), restricted to the complement. Negating \(s\) negates \(D\), and \(D(n/2)=0\). These facts also apply to the difference under an odd multiplier. The lowest-pivot rows have only higher-index terms beyond their pivot, so descending substitution constructs one vector per free coordinate. For \(y=1-x\), the two shifted sums agree because the total sizes agree and the two intersections have the same size. Thus the all-ones vector on the support lies in the kernel and has every free coordinate one. Dropping one generator selects exactly one of \(y\) and \(1-x-y\). They have equal weight when the required weight is attained, and swapping the digits conjugates the correlation. The increment at the trailing-zero position implements binary reflected Gray code, visiting every retained assignment once including the initial zero counted in `tested`.
3. **Exact tests, C++ lines 40–70, 102–109.** The early tests are necessary conditions. `save` then compares both integers at every nonzero lag. For \(j\mapsto vj+t\), the profile is reindexed by \(v^{-1}\), so minimizing over all units covers either direction. The omitted half is determined by \(E(-s)=E(s)\) and \(D(-s)=-D(s)\). Lag \(n/2\) has zero skew. The two classes are invariant under this action.
4. **Matching, C++ lines 125–147.** The complement operation commutes with all units. If the canonical complement occurs, an actual word realizing it can be decimated to the needed orientation, independently of the first word. Self-matches are permitted. At the half-lag the two writes to `d` agree because its skew is zero. The stored signed bytes accommodate all entries and their complements, with 100 above every possible first entry. All mask shifts are below 64, including the shift by \(n\) at zero lag. The enumeration dimension is at most 26 at length 38. The large totals use 64-bit counters.

One implementation detail explains a potential discrepancy in the candidate count. `extend` bounds the first \(w-2\) interior gaps but permits a longer gap immediately before the fixed endpoint. This generates extra candidates, all discarded by `representative` if a larger gap can be placed last. For example, at \(n=26,w=8,g=4\), the set \(\{0,1,2,3,4,5,6,22\}\) is generated, but shifting 22 to 0 reduces the highest bit to 10. The paper does not claim all generated candidates are minimal. The extra candidates do not affect coverage.

### Independent exhaustive computation

**CORRECT — COMPUTED.** I wrote a separate C++ enumerator before inspecting the submitted C++ source. I used \(j\mapsto(j\bmod2,j\bmod p)\) for \(n=2p\), with \(p=13,19\). The following gives the independent enumeration and its completeness argument.

* Split \(X\) into two subsets of \(\mathbb F_p\), putting the smaller size \(k\) first. An affine transformation acts by a possible interchange of the halves and the same map \(i\mapsto vi+d\) on both. Every such choice lifts by the Chinese remainder theorem.
* Minimize the first half over all affine maps, then the second under the stabilizer of the first. For equal sizes compare both orders, including maps from the second half back to the first. For an empty first half minimize the second under translations and then multipliers. Count fixing maps, including interchanges, and accumulate \(2p(p-1)/|\mathrm{Stab}|\).
* Fix one available position to digit 2 to remove the digit swap. Build a binary column for each other position recording the parity of its contribution to \(D(s)\) or \(D(s)-D(us)\). Eliminate columns by their **highest** nonzero coordinate, carrying the selecting subset with each column. Each dependency contributes a kernel vector with a new position, and the independent columns span the image. This gives a full independent kernel basis.
* Enumerate the kernel, retain weight \(h\), and compute the integer counts from the three disjoint digit sets. In particular \(N_1\) counts the transitions \(1\to0,2\to1,0\to2\). Test symmetry, store \((N_0,N_1)\) and recover \(N_2=n-N_0-N_1\) for reversed lags. Minimize over units and look up the minimized complement \((2h-2-N_0,2h-N_1)\) in the sorted unique list.

The length-38 runs split as follows. Assignment counts include zero once per kernel enumeration.

| \(k\) | Affine orbits | Orbit mass | Real assignments | Order-three assignments | Real survivors | Order-three survivors |
|---:|---:|---:|---:|---:|---:|---:|
| 0 | 154 | 100,776 | 243,712 | 2,916,352 | 9,353 | 210 |
| 1 | 4,206 | 2,872,116 | 593,920 | 34,480,128 | 0 | 0 |
| 2 | 46,252 | 31,593,276 | 12,840,448 | 380,133,376 | 116,821 | 0 |
| 3 | 261,814 | 179,028,564 | 34,562,432 | 2,146,205,696 | 0 | 1,400 |
| 4 | 856,848 | 585,911,664 | 225,659,904 | 7,032,717,312 | 468,148 | 0 |
| 5 | 1,713,360 | 1,171,823,328 | 226,471,424 | 14,053,490,688 | 0 | 0 |
| 6 | 1,077,240 | 736,145,424 | 303,981,312 | 8,900,206,592 | 805,734 | 1,540 |

Each mass equals \((2-\mathbf1_{2k=12})\binom{19}{k}\binom{19}{12-k}\). The totals are 3,959,874 orbits, mass 2,707,475,148 and 33,354,503,296 assignments. The final comparison reproduced `output/symmetry.txt` lines 1–6:

| Length | Condition | Survivors | Profile orbits | Matching orbits |
|---:|---|---:|---:|---:|
| 26 | Real | 5,422 | 4,216 | 8 |
| 26 | Order three | 50 | 40 | 4 |
| 38 | Real | 1,400,056 | 1,300,258 | 0 |
| 38 | Order three | 3,150 | 2,911 | 0 |

For length 26 I obtained 5,075 orbits, mass 1,562,275 and 3,051,776 assignments. I also checked the submitted pre-minimization `sets` counters by counting the positive gaps before the endpoint. Of these \(w-1\) gaps, the first \(w-2\) are bounded by \(g\). Inclusion-exclusion gives
\[
\sum_{g=\lceil n/w\rceil}^{n-w+1}
\sum_{i=0}^{\lfloor(n-g-w+1)/g\rfloor}
(-1)^i\binom{w-2}{i}\binom{n-g-1-ig}{w-2}.
\]
This gives 79,959 and 92,683,553 respectively, exactly as saved.

An explicit positive control is \(A=B\) with exponent word `00202122102220010121120111`. I computed \((8,9,9)\) for each of its 25 nonzero lags and checked \(a_{3j}=a_j\) at every index. Thus both classes include this self-match.

## 4. Compression obstruction

**CORRECT — PROVED.** Lines 78–89 use the compression in [§4.3 of the source](https://arxiv.org/pdf/2611.31067v1). If \(P_{c-j}=\overline{P_j}\), take \(P'_j=P_{j+c/2}\) modulo 19. Then \(P'_{-j}=\overline{P'_j}\). Any shift modulo 19 lifts to a shift modulo 38, and the two shifts may be chosen independently. They preserve the component sums and correlations.

Write \(P^*(X)=\sum_j\overline{P_j}X^{-j}\) after centering. Then \(P=P^*\). The coefficient of \(X^{-s}\) in \(PP^*\) is
\[
\sum_{j\bmod19}(A_j+A_{j+19})
       \overline{(A_{j+s}+A_{j+s+19})}
=C_A(s)+C_A(s+19).
\]
The two lifts give the two correlations even when a column wraps around. At \(s=0\) the combined value is \(76-2=74\). At every other residue both lags are nonzero, giving \(-4\). This proves \(P^2+Q^2=78-4\Phi_{19}\) modulo \(X^{19}-1\).

**CORRECT — PROVED.** At line 91 the coefficient map to \(\mathbb F_{13}\) is valid because \(3^2+3+1=13\). The order divides 18, and \(13^6\equiv11,\ 13^9\equiv-1\pmod{19}\). Every proper divisor of 18 divides 6 or 9, so the order is 18. A primitive nineteenth root therefore has minimal polynomial \(\Phi_{19}\) over \(\mathbb F_{13}\). At that root the right side vanishes and the left factors as \((P+5Q)(P+8Q)\). One factor vanishes in the field, with a single choice of \(u\) for all columns. Its degree is at most 18, so it is a scalar multiple of \(\Phi_{19}\), including the possible zero multiple. Its constant coefficient shared by all positions equals
\[
\frac{-1-u}{19}=2(1+u)\pmod{13},
\]
since \(19\cdot2\equiv-1\pmod{13}\).

**CORRECT — PROVED.** For lines 93–100 the column values \(P_j\) in order \(00,01,02,11,12,22\) are \(2,4,10,6,12,5\). Subtracting 2 gives \(0,2,8,4,10,3\). For \(u=5\) the possible values of \(-u(Q_j-2)\) in that order are \(0,3,12,6,2,11\). For \(u=8\) they are \(0,10,1,7,11,2\). Matching against the first list gives exactly

| \(u\) | Ordered column pairs |
|---:|---|
| 5 | \((00,00),(01,12),(22,01)\) |
| 8 | \((00,00),(01,22),(12,01)\) |

Thus the first component for 5, or the second for 8, contains twos only in doubletons. Its count of twos is even, contradicting 13. I also tested all \(3^4=81\) ordered digit quadruples for each factor before identifying column reversals.

## 5. Verification and scope

**CORRECT — COMPUTED.** For line 104, `programs/check.py` lines 5–26 and 29–56 implement the stated tests. I checked all seven manifest digests and compared a fresh execution of the Python program byte-for-byte with `output/check.txt`. My independent ordered-pair count rejected the duplicate and all \(2\cdot41\cdot2=164\) single-digit replacements. At length 26 the submitted code uses \(w=8\), so its complementary equality count is \(2w=16\), and its multiplier is 3.

**CORRECT — OPEN.** Lines 9 and 108 limit the conclusions appropriately. The two exclusions supply necessary conditions on a possible pair at 38. They leave the case with trivial unit stabilizers and at most one symmetric normalized compression undecided. The length-41 example settles that instance only.

## What failed

* An early comparison shortcut in my independent profile minimizer could discard a lexicographically smaller image after an earlier coordinate had already decreased. I removed the shortcut and minimized all saved survivor profiles again over every unit. Every saved key was a unit image of its original profile, so this recovered the full orbit comparison. The tables above use the corrected run.
* The sandbox denied the requested priority adjustment with `setpriority: Operation not permitted`. The launched computations nevertheless executed and returned exit status zero. I ran them sequentially in separate batches.

## What I did not check

I did not rerun the submitted long C++ executable as a single job. The release estimates more than five minutes for it. I inspected its source and independently reproduced the finite results in split runs. I did not run the release shell wrapper in the read-only directory, since it creates a temporary file there. I checked the hashes and Python output separately.

I did not rerun the Lean proof in reference [2], reconstruct the original witness search, audit the historical search log at line 106, check the full journal article or the source authors’ auxiliary files, or conduct an unrestricted length-38 search. I did not formally verify either implementation or measure peak resident memory independently.
