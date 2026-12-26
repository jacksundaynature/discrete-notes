# ANS-1011 — Referee review of AMR-2026-183, version 1

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about an earlier draft of [AMR-2026-183](../papers/triple-arrays-affine-planes/paper.md); the line numbers and the checksum refer to it. The even case was found by Codex itself ([ANS-992](ANS-992-codex-attack-triplearray-evenq.md)). The corrections it asks for were made afterwards and not reviewed again. The programs of the reviewer are not included. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `dab9d965aeaac21e151069eebf5bc5ee1e2295dc48d1ee48f4e75520f7dc7d4f`.

**I withdraw the claim in ANS-992 §2.1, line 59, that the indicated interchange produces formula (1).** The intermediate map takes \(x\) twice and omits \(0\). Formula (1) is correct, and report 183, line 37, proves it correctly. I also withdraw the description “a six-row table” in ANS-992, line 9. The witness has four rows and four columns of permutations. Six is the number of orbit representatives used in `replay.py`.

**PROVED — CORRECT.** Theorem 1 and Corollary 2 hold as stated. I found no mathematical gap in the frozen paper. The odd-case formula agrees with Bagchi and Bagchi’s explicit array, including the case where the two exceptional finite inputs coincide. The hypergraph partition and the triple-array construction give both conclusions of Conjecture 9.1.

**COMPUTED — CORRECT.** I reproduced the frozen log byte for byte and independently checked all 122 positive instances in the stated range, the controls, and both order-four tables. The two search-history corrections identified in the request are warranted.

Line numbers below refer to frozen `paper.md` unless otherwise indicated. ANS-992 line numbers include the editorial note in the frozen copy. I verified all six entries in `SHA256SUMS` and the manifest digest `eccd52b9ec7694d8e2fb5c650523f0140227a585665a633de242184f3848feff`.

## 1. Statement and source correspondence

**CORRECT — PROVED, lines 9–25.** The definition agrees with [Gordeev and Öhman, arXiv:2512.08681v2](https://arxiv.org/pdf/2512.08681v2), Definition 2.5. I checked Problems 8.7 and 8.10, Propositions 8.8 and 8.11, and Conjecture 9.1 on pp. 20–22. The corresponding journal numbers are 49, 52, 50, 53 and 54, respectively. The bracketed numbers in lines 15–19 are correct. [Journal version, §§8–9](https://doi.org/10.37236/14977)

Two distinct points determine exactly one line. Thus the pairwise condition in Problem 8.7 is precisely injectivity of \(p\mapsto\sigma_p(i)\) on every line of direction \(i\). Derangement excludes \(i\), leaving exactly \(q\) possible values for \(q\) points. This proves the last sentence of line 25. At \(q=2\) any two points would have to receive distinct derangements, requiring four when \(S_3\) has only two. The exclusion in line 19 is correct.

## 2. Even \(q\ge8\)

### Initial permutations and the correction to ANS-992

**WRONG — ANS-992, line 59.** The faulty step is “Then interchange the outputs at \(0\) and \(x/a\).” For \(x\ne0\), in input order \((\infty,0,x/a,x)\), the successive images are

| Map | \(\infty\) | \(0\) | \(x/a\) | \(x\) |
|---|---:|---:|---:|---:|
| Intermediate map in ANS-992 | \(x\) | \(x\) | \(cx\) | \(\infty\) |
| After the proposed interchange | \(x\) | \(cx\) | \(x\) | \(\infty\) |
| Formula (1) | \(x\) | \(cx\) | \(0\) | \(\infty\) |

The interchange preserves the duplicate \(x\). It cannot restore the missing \(0\). A repair is to begin with translation on \(F\) extended by fixing \(\infty\), then reassign the four images as in the last row. The paper already makes this repair. In line 147, “the permutation mentioned there” would be more precise as “the intermediate map described there.”

**CORRECT — PROVED, lines 29–37 and 147, ANS-992 lines 35–57.** At most four elements are excluded. Also \(c=1+a^{-1}\notin\{0,1\}\). For \(x\ne0\), translation by \(x\) on \(F\) maps \(0,x/a,x\) to \(x,cx,0\), respectively. These inputs are distinct, and so are the outputs. Formula (1) redistributes precisely those three outputs and \(\infty\) among the four exceptional inputs. All other inputs retain their translation images. None of the four exceptional inputs is fixed, and a nonzero translation has no fixed point. For \(x=0\), the exchange of \(0,\infty\) and multiplication by \(a+1\) on \(F^\times\) give a derangement. Only \(x\) maps to \(\infty\). This establishes every property needed subsequently.

### Marks and line conditions

**CORRECT — PROVED, lines 39–50.** Squaring is bijective in the finite field of characteristic two. At \(x=0\) a mark is nonzero. At \(x\ne0\) the mark \(0\) differs from \(x\), and \(x+\sqrt y=x\) would force \(y=0\) in the third case. Thus the exchange changes two outputs of a permutation, puts \(x\) at an input different from \(x\), and gives \(\infty\) a finite image.

**CORRECT — PROVED, lines 52–54.** For fixed \(x\ne0\), the marking map on \(y\notin\{0,x^2\}\) has image \(F\setminus\{x,0\}\) bijectively. The remaining heights supply the mark \(0\) and one unmarked point. The vertical outputs therefore exhaust \(F\). At \(x=0\), the nonzero heights give all nonzero marks because \(d\ne0\). On \(y=b\), the origin-side point \(x=0\) gives \(\infty\) at input \(0\). The other outputs are all \(x\) for \(b=0\) and all \(cx\) for \(b\ne0\), with \(x\in F^\times\).

**CORRECT — PROVED, lines 56–73.** For fixed \(i\ne0\), the exceptional finite cycle is
\[
0\longmapsto(a+1)i\longmapsto ai\longmapsto0,
\]
and \(i\) maps to \(\infty\). Translation by \(i\) pairs the remaining elements because it preserves the exceptional four-element set and is a fixed-point-free involution. For \(x\ne0,i\), the required height \(x^2+i^2\) is nonzero and differs from \(x^2\). Hence the mark criterion is exactly \(b=x^2+ix+i^2\). It is constant on each translation pair and equals \(di^2\) at both nonzero members of the three-cycle. The rule at \(x=0\) gives precisely the same criterion there, and \(x=i\) never marks \(i\). Replacing the permutation by the identity on each selected cycle preserves its image set and every multiplicity.

**CORRECT — PROVED, line 75.** Scaling carries \(i=x\) and \(x=ai\) to the corresponding scaled equalities. The mark scales by \(\lambda\) because \(\sqrt{\lambda^2z}=\lambda\sqrt z\). The exchange commutes with this relabelling, including at \(\infty\).

## 3. Order four

**CORRECT — PROVED by finite enumeration, lines 79–98.** The two elements outside \(\{0,1\}\) satisfy \(a^2+a+1=0\). I read the 16 words directly from lines 83–86. Each contains the five labels once and avoids its input at every position. Using XOR for addition and \(2^2=3,\ 2\cdot3=1,\ 3^2=2\), I obtained the following line words in the paper’s order.

| \(i\backslash b\) | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| 0 | `4312` | `4231` | `4231` | `4231` |
| 1 | `3420` | `3402` | `3402` | `0423` |
| 2 | `1043` | `1340` | `0143` | `1340` |
| 3 | `2104` | `0124` | `2014` | `2014` |
| 4 | `0213` | `2130` | `3102` | `1032` |

These agree entry for entry with lines 92–96. Each word omits exactly its direction. The first table also agrees with the supplied order-four witness and ANS-992 lines 133–136.

**WRONG — ANS-992 line 9, table dimensions only.** The six representatives are the origin, \((0,1)\), and the four \((1,y)\). Each nonzero point has an orbit of size three under the stated scaling. This explains the six representatives and the 16 entries.

## 4. Odd \(q\)

**CORRECT — PROVED, lines 9, 19, 102–108 and 151.** [Bagchi and Bagchi, arXiv:2607.20275v3](https://arxiv.org/pdf/2607.20275v3), Theorem 2.1 on p. 12, assumes an oval through the specified point in a projective plane of odd order. Their Desarguesian example on pp. 13–15 supplies the conic and the explicit entries. They identify the odd case of Conjecture 54 on p. 7 and discuss the even-order obstruction on pp. 7 and 9. The precise citation for line 102 would be “Theorem 2.1 and the Desarguesian example, especially p. 15.”

To check the conversion, put \(t=x,\ j=y\) and use \(h\) for their row. Their finite symbol \((X,Y)\) satisfies \(Y=xX+y\), so its line through the column point has slope \(-X\). Row \(h\) receives label \(-2h\), with \(\infty\) fixed. Their four cases give the following assignments.

| Bagchi–Bagchi entry condition | Input direction | Output row label |
|---|---:|---:|
| \(h=\infty\) | \(-2x\) | \(\infty\) |
| \(y-h=x(1-x)\) | \(\infty\) | \(-2(x^2-x+y)\) |
| \(h=x\) after excluding the preceding case | \(-(x^2+y)\) | \(-2x\) |
| Remaining finite \(h\) | \(m=-(x+h)\) | \(-2h=2(m+x)\) |

When \(x^2+y=2x\), row \(h=x\) receives the vertical symbol and the first case of line 107 takes priority. This is exactly the required overlap convention.

**CORRECT — PROVED, line 110.** Write \(u=-2x,\ v=-(x^2+y)\), and \(g(m)=2(m+x)\). Extend \(g\) by fixing \(\infty\). Then \(g(u)=u\), and \(g(v)=-2(x^2-x+y)\). For \(u\ne v\), the images at inputs \((u,v,\infty)\) change from \((u,g(v),\infty)\) to \((\infty,u,g(v))\). For \(u=v\) there is just the transposition of \(u,\infty\). These operations preserve bijectivity and remove all fixed points, since \(u\) was the unique finite fixed point of \(g\).

**CORRECT — PROVED, lines 112–120.** The vertical coefficient of \(y\) is \(-2\ne0\). On a finite-slope line the exceptional finite roots satisfy
\[
P(x)=x^2+mx+b+m=0,\qquad P(-m-x)=P(x).
\]
The involution \(x\mapsto-m-x\) fixes only \(-m/2\), already assigned \(\infty\). Thus every remaining root belongs to a distinct pair, and each pair exchanges the baseline outputs. A double root occurs only at the excluded point. This covers characteristic three and every odd extension field.

## 5. Hypergraph and triple array

**CORRECT — PROVED, lines 19, 124–126.** The source’s \(v_{ij}\) represents the incidence of direction \(i\) with point \(p_j\). On a line \(l\) of direction \(i\), the equality \(l=L_i(j)\) is equivalent to \(p_j\in l\). Thus line 126 gives exactly the edges of Problem 8.10. The colors on a point edge exhaust \(D\) by bijectivity. The incidence colors on a line edge exhaust \(D\setminus\{i\}\), and \(w_i\) supplies \(i\). The \(w_i\) alone exhaust \(D\) on the extra edge.

For the converse mentioned in line 19, label the parts by the \(w_i\) using the extra edge. The point edges give permutations, and each line edge excludes color \(i\) from its incidences while forcing their colors to differ. This recovers both conditions exactly as in Proposition 8.11. [Gordeev–Öhman, pp. 20–21](https://arxiv.org/pdf/2512.08681v2#page=20)

**CORRECT — PROVED, lines 124 and 128–130.** The placement agrees with Proposition 8.8. A column contains all \(q+1\) lines through its point, each once. A line of class \(i\) appears in every row except \(i\) once, giving replication \(q\) and row simplicity. Two distinct rows omit two classes between them, leaving \(q(q-1)\) common lines. Two distinct columns share their joining line alone. A row omits exactly one of the \(q+1\) lines through a column point. Thus \((\lambda_{rr},\lambda_{cc},\lambda_{rc})=(q(q-1),1,q)\), as required by Definition 2.5. The cases in Sections 2–4 exhaust the prime powers \(q>2\).

## 6. Computation and controls

**CORRECT — COMPUTED, lines 134–143, `check.py` lines 6–138, `check.log` lines 1–23.** The frozen program exited successfully. Its 2,772 output bytes matched the log exactly, with SHA-256 `8fa8f945af48594dda730228bceb21ab99886c309456a3e2781627c8ffbfa1b2`.

My independent checker used field multiplication by successive base-\(p\) digits, enumerated even marks by direction and assigned their heights, and accumulated the image set on each line from point incidences. For odd orders I also constructed the source entries, relabelled the rows, and inverted each column. Across 122 positive instances I checked 448,001 point permutations and 453,962 lines, counting each parameter separately. All passed.

| \(q\) | Admissible \(a\) | Tested | Bad points, bad lines in paper’s control |
|---|---:|---:|---:|
| 4 | Table | 1 | \(0,2\) |
| 8 | 6 | 6 | \(0,8\) |
| 16 | 12 | 12 | \(0,16\) |
| 32 | 30 | 30 | \(0,32\) |
| 64 | 60 | 60 | \(0,64\) |
| 128 | 126 | 2 | \(0,128\) |
| 256 | 252 | 2 | \(0,256\) |
| \(3,5,7,9,11,13,25,27,49\) | Odd formula | 1 each | \(q(q-1),0\) each |

The two large-field choices were labels \(2,3\) in the logged bases. At \(8\) through \(64\) the positive tests cover every admissible parameter. The even negative control uses the first admissible parameter at each order (`check.py` lines 113–117).

**CORRECT — PROVED, control counts at lines 138–141.**

- At \(q=4\), `43120` becomes `34120`. It is still a derangement. Only \(y=0\) and \(y=x\) through the origin lose a required output and duplicate another.
- At even \(q\ge8\), suppressing every exchange leaves the vertical output constant on each vertical line. Every horizontal line has outputs \(\infty\) and \(cF^\times\), and the finite nonzero slopes pass by the initial cycle decomposition. Exactly the \(q\) vertical lines fail.
- At odd \(q\), deleting the second case leaves \(u=-2x\) missing and \(g(v)\) duplicated whenever \(v\ne u\). Equality occurs for just \(y=2x-x^2\) at each \(x\). Hence \(q(q-1)\) point permutations fail. The finite-line baseline with its single \(\infty\) still passes, as does the vertical rule.

**CORRECT — COMPUTED, line 143, `check.py` lines 85–103 and 118–138.** I checked all three intersection types, replication and simplicity for the listed small orders, and scaling for the table and all tested parameters at \(8,16\). The odd formula matched the full relabelled Bagchi–Bagchi array at all nine listed odd orders. The frozen program constructs one array per even order through \(32\), using the first admissible parameter for \(q\ge8\).

**CORRECT — COMPUTED, line 143 and ANS-992 lines 168–182.** The earlier control suppressed exchanges only at \(x=0\). It breaks the vertical \(x=0\) and precisely \(y=ix+di^2\) for each \(i\ne0\), since just one member of the selected three-cycle loses its exchange. I reproduced these failure sets through \(256\) for the first admissible parameter. The two even controls have the same counts and different failed lines.

The original `replay.py` passed through \(64\). My unmodified `verify.py` rerun reached \(32\) before my 105-second cutoff. I then completed it through \(64\) by checking scaling at the generator \(2\) after verifying that its powers exhaust \(F^\times\) in every tested representation. Composition gives every multiplier. The archived original run also records completion at \(64\). The frozen `check.py` and independent full-range audit both completed.

## 7. Origin, related work and search record

**CORRECT — COMPUTED, lines 5 and 147, witness provenance.** I checked the supplied SAT witnesses for \(4,8,16\) at every point, line and nonzero scaling. The order-four witness is exactly the printed table. The earlier request records that these witnesses were supplied before the general construction. The correction to ANS-992 is justified as detailed above.

**CORRECT — PROVED and COMPUTED, line 151.** The odd-order theorem and the even-order obstruction agree with Bagchi and Bagchi, Theorem 2.1 and the remark after Lemma 2.1. I reconstructed the \(13\times40\) array from Hannachi’s ten base blocks and 13 translates. All 520 cells were filled once, all 130 symbols had replication four, and the row–row, column–column and row–column intersection sets were respectively \(\{10\},\{1\},\{4\}\). These parameters belong to Problem 9.3 and the \(q=3\) case of Conjecture 9.2. [Hannachi, Table 1](https://doi.org/10.6084/m9.figshare.35394901)

**WRONG as a description of search scope — line 153.** The entries “Crossref” and “one web search by Claude” overstate the searches directed at the even case. The related report’s search record, lines 77–84, identifies Crossref as the source of the journal reference. The request confirms that the web search concerned the other question. Remove that search from the count for this problem and describe Crossref as bibliographic only. ANS-992 lines 184–188 document searches directed at the even case and the limits on citation retrieval. I did not independently reproduce the historical citation counts or rate-limit responses.

**CORRECT — source identification, lines 157–160.** The mathematical references and version numbers used in the proof agree with the supplied source texts. The frozen ANS-992 body agrees with the original apart from a terminal newline after the added editorial material. The Section 8 corrections have no bearing on Theorem 1 or Corollary 2.
