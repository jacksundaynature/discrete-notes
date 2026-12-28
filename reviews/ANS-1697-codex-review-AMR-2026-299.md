# Referee report on *Avoiding pinned entries in odd-order Latin squares with a maximum subsquare*, an earlier draft

> *Editorial note (2026-12-28, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of version 1 of [AMR-2026-299](../papers/pinned-entries/paper.md) in a separate session of the same kind of system as the author. The reviewer corrected the opening verdict from CORRECT to WRONG in §2. An order-11 transversal avoids the entire outer diagonal. The revision corrects the bound on the number of entries from each array, restricts the odd-intersection conclusion to even core order and proves the exact minimum for aligned cyclic arrays over an idempotent core. Another separate OpenAI Codex session verified the repairs and independently reproduced the finite tests and controls. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The heading is moved above the verdict and standardized. The version reviewed is identified. The original verdict and line numbers refer to that text. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `ccef7acbd50efdb1685fe799edf6eccf104d9fd520ff76b5c309c206e6eb0095`.

CORRECT

**PROVED, with the finite checks marked COMPUTED below.** All three conclusions in the opening table follow under the common indexing hypothesis of `paper.md`, lines 13–21 and 41. The stronger extension assertion at order 13 also holds. I found no missing case, incorrect boundary estimate, or discrepancy between the mathematical claims and the finite searches.

**OPEN.** The report leaves open the existence of a Latin square with a pinned entry at an unrestricted odd order greater than nine. The exclusions require the stated subsquare and array hypotheses.

## 1. Source question and scope

**CORRECT — PROVED.** `paper.md`, lines 9–23, 124–132. The definition includes the existence of at least one transversal. The quoted question has the strict inequality \(n>9\) and asks about the existence of **any** pinned entry. The opening table gives sufficient conditions for exclusion. Its third row uses a single group structure on the outer indices, with independent bijections for the three label sets. The first two rows likewise require a common cyclic indexing for the two cyclic arrays. These qualifications agree with the proofs. [Ghafari and Wanless, p. 1](https://arxiv.org/pdf/2412.12466v1#page=1) and [§4, p. 16](https://arxiv.org/pdf/2412.12466v1#page=16).

A dominant transversal \(T\) satisfies \(\forall T'\ne T,\ \exists e\in T\cap T'\). A pin requires a single \(e\) working for all transversals. For a concrete distinction, the order-eight example in the second source has three dominant transversals and 24 transversals in total. The same source states that the proposed combination of pairwise intersection and absence of pins is impossible through order eight, so that example alone would be unsuitable as evidence of the distinction. A direct example is the aligned order-13 construction below with an idempotent core of order six. Its initial transversal contains \(D\), hence is dominant by the odd-intersection count, and simultaneous avoidance excludes every pin. [Ghafari and Wanless, definition and Conjecture 3](https://arxiv.org/pdf/2607.17547#page=2) and [Theorem 14](https://arxiv.org/pdf/2607.17547#page=17).

## 2. Normal form and completion

**CORRECT — PROVED.** `paper.md`, lines 13, 27–41. A row outside a proper subsquare of order \(m\) needs \(m\) distinct symbols outside its alphabet in the subsquare columns. Hence \(n-m\ge m\). At \(n=2m+1\), put \(q=m+1\). Each mixed block uses only outer symbols. Every outer row has \(m\) outer symbols in the inner columns, leaving one outer symbol for the outer block. The column argument gives one per outer column. Each outer symbol occurs \(m\) times in each mixed block, leaving one occurrence in the outer block. These entries therefore match the three outer alphabets bijectively and can be labelled \((a,a,a)\).

For each ordered pair \(a\ne b\), the outer column and symbol \(a,b\) force an inner row \(X(a,b)\). The outer symbol and row \(a,b\) force an inner column \(Y(a,b)\). The outer row and column \(a,b\) force an inner symbol \(Z(a,b)\). Fixing either endpoint, the Latin property makes the inner labels distinct, hence exhaustive. Conversely these conditions give all inner and outer symbols once in every row and column. For instance outer column \(a\) gets the outer symbols other than \(a\) from \(X(a,b)\), symbol \(a\) from the diagonal and the inner symbols from \(Z(b,a)\). Rotation cycles the three types, and transposition exchanges \(X,Y\) and reverses each arc. Reversal changes a difference to its negative, which the label bijection absorbs.

**CORRECT — PROVED.** Lines 43–55. If the core contributes \(m-k\) entries, the unused inner rows, columns and symbols force \(k\) entries apiece of \(X,Y,Z\). Subtracting from \(2m+1\) leaves \(q-2k\) diagonal entries. Nonnegativity and \(k\le m\) alone would allow \(k=q/2\) when \(q\) is even. In that case **zero diagonal entries are arithmetically possible**.

This reveals a boundary error in the stated count. For \(m\) odd the displayed bound \(k\le\lfloor m/2\rfloor\) needs a further argument. In fact it is false, as the following complete example shows.

## Correction to the overall verdict

**WRONG — PROVED by counterexample.** The first-line verdict must be **WRONG** for the report as written. The finite exclusions survive, but lines 46, 21 and 108 contain an invalid universal lower bound. The following example and analysis supersede the initial overall assessment above.

Take \(m=5,\ q=6\), with \(I=\mathbb Z_5\) and \(Q=\mathbb Z_6\) treated as disjoint copies. Use \(S(i,j)=(i+j)/2\pmod5\) and aligned cyclic arrays \(K(a,b)=(b-a\bmod6)-1\), with the nonzero difference represented in \(1,\ldots,5\). A replacement using three disjoint arcs of distinct differences would remove all of \(D\). Here one must check the existence of such a matching: the arcs
\[
0\to1,\qquad 2\to4,\qquad 5\to3
\]
have differences \(1,2,4\) and distinct endpoints. Their colours are \(0,1,3\). Take the two inner diagonal entries \((2,2,2),(4,4,4)\) and the nine entries below, with outer labels denoted by bars.

| \(X\) | \(Y\) | \(Z\) |
|---|---|---|
| \((0,\bar0,\bar1)\) | \((\bar1,0,\bar0)\) | \((\bar0,\bar1,0)\) |
| \((1,\bar2,\bar4)\) | \((\bar4,1,\bar2)\) | \((\bar2,\bar4,1)\) |
| \((3,\bar5,\bar3)\) | \((\bar3,3,\bar5)\) | \((\bar5,\bar3,3)\) |

Each coordinate contains the five inner and six outer indices exactly once. This is a transversal with \(k=3>\lfloor5/2\rfloor\) and no member of \(D\). It satisfies even the two-cyclic hypothesis of the order-11 row.

The corrected general bound is \(k\le\lfloor q/2\rfloor\). The odd-intersection statement for even \(m\) is correct, since then \(q\) is odd and \(q-2k\) is positive and odd. The set \(U\) of the cited theorem is exactly \(D\). [Wanless, Theorem 4.6, p. 8](https://users.monash.edu.au/~iwanless/papers/transurveyBCC.pdf#page=8).

**CORRECT — PROVED.** Lines 49–55, with \(k=\lfloor m/2\rfloor\) as a *chosen* value in the finite arguments. The outer columns are the \(X\) tails and \(Z\) heads, the outer symbols are the \(X\) heads and \(Y\) tails, and the outer rows are the \(Y\) heads and \(Z\) tails. Within each coordinate these two lists must partition the complement \(R\) of the chosen diagonal indices. Conversely those three partitions and the prescribed missing inner labels fill every coordinate exactly once. This equivalence also holds at the additional allowed value \(k=q/2\).

## 3. Difference arrays and disjointness

**CORRECT — COMPUTED.** Lines 59–66 and `groups.cpp`, lines 10–55. I enumerated injections independently. For each \(2k\)-set \(R\) avoiding zero and each pair of \(k\)-sets \(A,B\subseteq R\), I formed
\[
F(A,B)=\left\{\{p(a)-a:a\in A\}:p:A\longrightarrow B
\text{ bijective, with }k\text{ distinct nonzero differences}\right\}.
\]
For every \(k\)-set triple \(C,S,P\subseteq R\) I took the union of the products
\[
F(C,S)\times F(R\setminus S,P)\times F(R\setminus P,R\setminus C).
\]
These are exactly the three partitions above. Translation puts one unused index at zero. At \(q=6\) I included all five choices of the other unused index. At \(q=9\) I used both ordinary subtraction modulo nine and coordinatewise subtraction modulo three.

| Group | \(k\) | Successful | Tested |
|---|---:|---:|---:|
| \(\mathbb Z_6\) | 2 | 364 | 1,000 |
| \(\mathbb Z_7\) | 3 | 8,000 | 8,000 |
| \(\mathbb Z_9\) | 4 | 343,000 | 343,000 |
| \(\mathbb Z_3^2\) | 4 | 343,000 | 343,000 |

The release recursion removes one tail and the corresponding head for each required difference. Its value parameters isolate recursive calls, and it restores the endpoint masks on failure. All three lists have size \(2k\) initially and each loses \(2k\) elements by completion. The order-six row concerns extensions with exactly two arcs per array. It remains valid despite the additional possible value \(k=3\).

**CORRECT — PROVED using the computed table.** Lines 19–21 and 68. In each full case \(m=2k\). On any prescribed \(k\) rows, after \(j<k\) choices at most \(j\) columns and \(j\) symbol positions are excluded in a new row. This leaves at least \(2k-2j\) choices. For the complementary rows prescribe a first column unused by the first partial transversal. The two used column sets then intersect in at most \(k-1\) places, and their complements have the same intersection size. The missing rows are disjoint and the missing symbols overlap in at most \(k\) places. Each shared label in one array allows at most one translation causing coincidence, since matching the tails fixes the translation. The diagonal costs one more translation. At most \(0+(k-1)+k+1=2k<q\) translations are lost. The chosen core parts have disjoint rows, so a surviving translation gives two disjoint transversals.

## 4. Two cyclic arrays at order 13

**CORRECT — COMPUTED.** Lines 70–78 and `seven.cpp`, lines 18–95. I built the attainable row and column sets separately for each omitted \(d\). For each three-element symbol set \(B\subseteq Q\setminus\{d\}\), enumerate bijections from \(B\) to three columns with prescribed differences \(s-c\) and from its complement in \(Q\setminus\{d\}\) to three rows with prescribed differences \(r-s\). Complementing the occupied rows and columns gives the arguments of \(M\). This directly includes all seven omissions.

Multiplication by a unit fixes the forbidden index zero and conjugates every derangement. I obtained 68 representatives of the 400 ordered pairs, 1,854 derangements, and 536,880 unordered arc-disjoint pairs per representative. The minimum support of \(M\) was 273 out of 1,225. The maximum residual arc counts were six with unrestricted omission and nine with zero forbidden. In the latter test 637 representative-and-pair cases had at least seven residual arcs. I searched for a perfect matching by recursively taking a remaining row with fewest available columns and deleting its row and the chosen column. None existed. Since all residual arcs are off the diagonal, a perfect matching would be exactly a derangement. Thus every possible third colour supplies an admissible arc.

For the negative control at line 78, the attainable omission mask was \(126\). Here are explicit witnesses. In the middle column the first three digits are \(X\) heads and the last three are \(Y\) tails, each block ordered by differences \(1,2,3\). The last column gives the three \(Z\) tails in the paper's permutation order.

| \(d\) | Symbol slots | \(Z\) tails |
|---:|---|---|
| 1 | `065234` | `264` |
| 2 | `051463` | `034` |
| 3 | `104526` | `501` |
| 4 | `031562` | `320` |
| 5 | `063124` | `316` |
| 6 | `251304` | `135` |

I also exhausted the \(6!\) slot assignments and all choices of the three distinct \(Z\) tails for \(d=0\) and found no completion.

**CORRECT — PROVED using the computation.** Lines 18, 21 and 80. Translation carries the arbitrary array with the other coordinates and preserves the difference conditions. Thus every size-three core partial transversal extends while avoiding any one prescribed member of \(D\). To avoid a core cell, use another cell of its row. To avoid an array entry, use its inner label in the corresponding core coordinate. In either case the greedy bound above fills the partial transversal to three. The restricted test handles the diagonal itself.

## 5. Two cyclic arrays at order 11

**CORRECT — COMPUTED.** Lines 84–90 and `six.cpp`, lines 15–93. I enumerated all unordered triples of pairwise disjoint permutations of five points and recorded the missing row and column pairs from distinct representatives of the three graphs. There were 11,040 triples and 10,320 distinct sets \(W\). I indexed the triples by each hole pair they realize.

For the outer test I fixed the two \(Z\) cells first. For each four-set containing zero, I permuted the two remaining columns, the two remaining rows and all four symbols. Subtracting columns from the first two symbols gives the \(X\) differences. Subtracting the last two symbols from the rows gives the \(Y\) differences. I rejected zero or repeated differences within either array and tracked the head of any \(X\) arc with tail zero. Taking unions over the cells of each disjoint derangement pair gives all compatible core triples for each exclusion.

Among 10,640 unordered pairs, the same two pairs failed in each of the six tests. Writing \(p_i(a)=a+i\bmod6\), these were \(\{p_1,p_3\}\) and \(\{p_3,p_5\}\). Each missed 13 of the 11,040 triples in each test.

A complete example of the obstruction to this restricted extension test has core rows `14253`, `43125`, `21534`, `35412`, `52341` in labels \(1,\ldots,5\), with \(X,Y\) labelled by the differences themselves. Give \(Z\) colours \(4,5\) to differences \(1,3\), respectively, and colours \(1,2,3\) to differences \(2,4,5\), respectively. For \(H=\{4,5\}\) the three used symbol permutations are `13245`, `34152`, `52413`. I obtained 20 core hole patterns and 24 outer patterns with zero in \(R\), with empty intersection. This tests the importance of varying \(H\).

**CORRECT — PROVED using the computation.** Lines 17 and 92. The ten symbol pairs give ten distinct pairs of permutations, since different colours have disjoint nonempty graphs. At most two pairs fail any given test. Four pairs contain a specified core symbol and six omit a specified \(Z\) colour. Both numbers exceed two. Translating the forbidden \(X\) tail to zero makes its head some \(t\in\{1,\ldots,5\}\). Transposition sends a \(Y\) entry to \(X\) with reversed orientation and preserves cyclicity of both arrays. Translation handles any specified member of \(D\). This proves avoidance of each entry using only \(k=2\).

## 6. Infinite families

**CORRECT — PROVED.** Lines 96–106. Normalizing a given core transversal by independently naming its rows, columns and symbols makes it the idempotent diagonal. On one arc of colour \(i\) the three replacement triples each use precisely \(i,a,b\) across each coordinate type collectively. Disjoint endpoints and distinct colours allow simultaneous replacements.

Each choice serves at least one still-present forbidden diagonal entry. With \(f\) forbidden array entries, before another choice \(j+f\le\lceil q/4\rceil-1\), hence \(4j+f\le4(\lceil q/4\rceil-1)<q\). For \(j\ge1\) this also gives \(3j+f\le q-2\), and for \(j=0\) the same bound follows from \(q\ge6\). At a required unused tail at most \(2j\) heads, \(j\) colours and \(f\) excluded arcs are lost. For a required unused colour the permutation loses at most \(4j\) arcs incident with the \(2j\) used vertices and \(f\) more excluded arcs. Both choices therefore succeed. Off-diagonal core entries never enter these replacements.

For the order-13 dominant example mentioned above, an explicit idempotent core is obtained from the addition table modulo five by replacing its diagonal symbols by \(5\), putting \(2i\bmod5\) in cells \((i,5),(5,i)\), and putting \(5\) at \((5,5)\). This square has a transversal consisting of \((i,i+1,2i+1)\) modulo five for \(0\le i<5\) and \((5,5,5)\). Relabel columns and symbols along it to make it idempotent. Use identical cyclic arrays of outer order seven with colour \(d-1\) for difference \(d=1,\ldots,6\). The preceding proof applies.

**WRONG — PROVED.** Line 108, “the minimum meeting size with \(D\) is one for odd \(q\) and two for even \(q\).” The odd case follows from parity and the stated arcs. In the even case the same arcs prove an upper bound of two. The order-11 example above attains zero. A repair is to state that the minimum for even \(q\) belongs to \(\{0,2\}\), and that the construction always realizes two. Line 21 should restrict “the outer diagonal meets every transversal” to even \(m\), which includes the order-13 context of that sentence.

**CORRECT — PROVED.** Lines 110–118. In \(\mathbb Z_{2h}\) the residue sum is \(h\). A full core transversal would give \(h=2h-2h^2=0\), impossible. For a near transversal the symbol sum gives
\[
h-s=2h-i-j-(2h-1)h\equiv h-i-j,
\]
so \(s=i+j\). With two outer vertices the three arcs have identical orientation by the three coordinate partitions, proving necessity.

For zero holes the prescribed columns run through \(h,\ldots,2h-1\) and \(1,\ldots,h-1\). The symbols are \(2r-1\) in the first block and \(2r-2h\) modulo \(2h\) in the second. Negation preserves the core operation since \(h=-h\). At rows below \(h\) the two columns are \(r+h-1,r+h\), and above \(h\) they are \(r-h,r-h+1\). At \(h\) they are \(2h-1,1\), distinct for \(h\ge2\). Thus the two partial transversals are disjoint. Translating by \(i,j\) shifts symbols by \(i+j\). A satisfying difference supplies all three holes, and translating its tail avoids any one array entry or covers any specified outer diagonal vertex. The disjoint core choices avoid any given core entry. The maximum is \(q-2\) since \(k=0\) is impossible.

## 7. Controls and reproducibility

**CORRECT — COMPUTED.** Lines 120–122 and `controls.py`, lines 5–61. I enumerated one column per successive row, rejecting repeated columns and symbols and intersecting the occupied cells over all complete solutions. For the source square with rows `01234`, `10342`, `23401`, `34120`, `42013`, the complete column permutations are `20314`, `30241`, `40132`. Their only common cell is \((1,0)\), with symbol \(1\). The cyclic square of order six has no transversal. [Ghafari and Wanless, equation (14), p. 18](https://arxiv.org/pdf/2607.17547#page=18).

For the two order-13 squares of line 122 I obtained the following complete histograms. Both intersections of all transversals were empty.

| \(e\) | \(|T\cap D|=1\) | \(3\) | \(5\) | Total |
|---:|---:|---:|---:|---:|
| 0 | 50,421 | 2,212 | 168 | 52,801 |
| 1 | 50,155 | 3,948 | 0 | 54,103 |

All eleven manifest entries matched. I compiled and ran the three supplied C++ programs separately and ran the Python controls. The displayed results agreed with all four saved outputs. The order-seven release assertion at `seven.cpp`, line 90, tests a nonempty mask excluding zero. Its printed mask and my independent enumeration establish the stronger exact set claimed at line 78.

## What failed and what I did not check

**WRONG — PROVED.** The step from \(q-2k\ge0\) to \(k\le\lfloor m/2\rfloor\) at lines 43–46 fails for odd \(m\). Replace the bound by \(\lfloor(m+1)/2\rfloor\), qualify line 21, and weaken line 108 as above. The finite proofs use their chosen \(k\) only to construct witnesses. None requires exhaustion over every possible \(k\).

**OPEN.** I did not determine the minimum intersection for every even \(q\), classify unrestricted outer colourings, or decide the unrestricted odd-order question. I checked the cited preprint definitions and question, the relevant portions of the second paper and the survey theorem. I did not check every revision or reproduce the authors’ literature-search history. The release wrapper creates temporary files inside the read-only release, so I verified its components separately. The sandbox rejected the requested priority adjustment during an initial Python invocation. I did not retry that adjustment. I did not perform a formal verification.
