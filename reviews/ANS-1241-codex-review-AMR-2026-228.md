# Independent referee report on AMR-2026-228, version 1

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on version 1 of [AMR-2026-228](../papers/orthogonal-array-bic-squares/paper.md) in a separate session of the same kind of system as the author. The reviewer checked the application of the decomposition theorem. The reviewer’s own verification programs are not included. In this copy a heading is added and this note and a final newline are added. Nothing else was changed. SHA-256 of the original report: `917eb401c21a230fbead9d2bdd05631c77254ab8181b72a6af62a69188a4cc3d`.

CORRECT

**PROVED — CORRECT overall.** The six fixed records and twelve starters in `paper.md` give a \(\mathrm{MOAS}(10,3)\), answering (Q3) affirmatively. Both extensions hold as stated. The proof for all sufficiently large orders uses the cited multipartite decomposition theorem with the correct degree and divisibility hypotheses.

**COMPUTED — CORRECT.** I reproduced the release checks and independently verified the full squares at nine orders, the partial construction for \(n=7\) and \(10\le n\le150\), and the reported negative controls. I found no discrepancy in the certificate or the saved numerical results.

**OPEN in this paper.** The constructions leave \(s=8,9\) undecided and supply no explicit threshold for the sufficiently-large-order assertion.

## 1. Source, question and abstract — CORRECT, PROVED

I read the local page-marked text of [Adriaensen, Bamberg and Williford, arXiv:2611.17855v1](https://arxiv.org/pdf/2611.17855v1), including Definitions 2.16–2.17 on p. 10, Proposition 2.20 on p. 11 and (Q3) on p. 13. The web tool could not retrieve that PDF directly. The local text identifies the version as v1 and gives exactly the question quoted at `paper.md:9–11`.

The quantifier in (Q3) is existential. One example at \(s=10>7\) suffices. The two stronger assertions at `paper.md:13` are separately justified in §§3–4 below. All three constructions use positions \(1,2,3\). The qualification at `paper.md:15` agrees with Proposition 2.20, whose equivalence concerns \(\mathrm{MOAS}(s,s)\). The abstract makes no inference from three squares to a regular antipodal plane.

## 2. Translation of the definitions — CORRECT, PROVED

**`paper.md:19–30`.** Let \(S=\{1,\ldots,s\}\) and \(D_i=(S\cup\{0\})\setminus\{i\}\). I derived the following multiplicities from the source.

- \(R,C\) must visit each ordered pair of distinct elements of \(S\) once. This gives the common domain of all three squares.
- In row \(i\) of \(A_i\), the \(s-1\) required positive symbols fill all available cells. In row \(x\ne i\), the \(s-2\) required positive symbols and a zero fill all \(s-1\) cells. Consequently \(R,B_i\) consists of the unequal pairs in \(S\times D_i\) with \((i,0)\) removed.
- Column \(i\) contributes \(s-1\) copies of \((i,0)\) to \(C,B_i\). Each other column has exactly \(s-1\) available cells, occupied once each by the \(s-1\) members of \(S\setminus\{i\}\). This gives the full Cartesian square \((S\setminus\{i\})^2\) in addition to the exceptional copies.
- For \(i<k\), the common alphabet \(D_i\cap D_k\) has \(s-1\) elements, including zero. The equal pairs and the distinct extra pair \((k,i)\) exclude \(s\) pairs. The \(s^2-s\) required pairs each occur once by Definition 2.17, exhausting the cells.

Conversely the cell projection defines the three arrays uniquely from the records, the next six projections give all row and column conditions, and the last three give pairwise orthogonality. Reversing the coordinate order reverses the forbidden pair as required. This proves both directions. The repetition in \(C,B_i\) also explains the obstruction to using an ordinary index-one orthogonal array directly.

## 3. Order ten — CORRECT, PROVED

**`paper.md:34–57, 59–83`.** Here is a complete way to reconstruct and check the example. Use positive special labels \(1,2,3\), fix the symbol \(0\), and write \(a,\ldots,g\) for residues \(0,\ldots,6\), printed as \(4,\ldots,10\). For distinct special \(x,y\), set
\[
A_i(x,y)=
\begin{cases}
0&y=i,\\
6-x-y&x=i,\\
y&\text{otherwise}.
\end{cases}
\]
This produces precisely the six fixed records. The remaining records are the simultaneous translates modulo seven of the following rows, with digits fixed.

```text
R C B1 B2 B3
a b  2  e  c
a c  e  3  b
a e  c  b  1
a d  3  d  f
a g  d  1  g
a f  f  g  2
a 1  0  c  d
a 2  g  0  e
a 3  b  f  0
1 a  b  g  d
2 a  g  c  f
3 a  d  f  e
```

For a pair of letters with residues \(u,v\), the translates are exactly \((w,w+v-u)\) as \(w\) runs through the group. I obtained these signed differences, taking the second coordinate minus the first in starter order.

| Projection | Signed differences | Maximum minus minimum |
|---|---|---:|
| \(R,C\) | \(1,2,4,3,6,5\) | 5 |
| \(R,B_1\) | \(4,2,3,5,6,1\) | 5 |
| \(R,B_2\) | \(4,1,3,6,2,5\) | 5 |
| \(R,B_3\) | \(2,1,5,6,3,4\) | 5 |
| \(C,B_1\) | \(2,-2,-3,0,1,6,3\) | 9 |
| \(C,B_2\) | \(3,-3,0,1,6,2,5\) | 9 |
| \(C,B_3\) | \(1,-1,2,0,3,5,4\) | 6 |
| \(B_1,B_2\) | \(-1,1,4,5,-4,2\) | 9 |
| \(B_1,B_3\) | \(-3,3,-2,2,-1,1\) | 6 |
| \(B_2,B_3\) | \(-2,2,1,-3,3,-1\) | 6 |

The three \(C,B_i\) rows reduce to all seven residues, and the other seven rows reduce to the six nonzero residues. This proves ordinary-pair coverage with multiplicity one. In particular the six ordinary column offsets in an ordinary row are distinct and nonzero. Each starter has a letter, so its orbit has length seven. The \(R,C\) offsets and the locations of the special row or column distinguish the twelve orbits.

For mixed pairs, each coordinate contains each of its allowed special labels once among the starters. The only starters with two digits have \(C=i,B_i=0\). Thus in every projection each special label has all seven ordinary partners once, except that in \(C,B_i\) column \(i\) has no ordinary symbol and zero has no ordinary column. Instead the pair \((i,0)\) occurs seven times there.

For the fixed cells, the displayed rule gives two more zeros in column \(i\). In any other special column \(y\) the two symbols are \(y\) and the positive digit outside \(\{i,y\}\). Row \(i\) receives both other positive digits, and each special row \(x\ne i\) receives zero and the positive digit outside \(\{i,x\}\). For completeness the three fixed superpositions in the paper's cell order are

| Positions | Six pairs |
|---|---|
| \(1,2\) | \((3,0),(2,3),(0,3),(3,1),(0,1),(2,0)\) |
| \(1,3\) | \((3,2),(2,0),(0,1),(3,0),(0,2),(2,1)\) |
| \(2,3\) | \((0,2),(3,0),(3,1),(1,0),(1,2),(0,1)\) |

Each list exhausts the permitted special pairs in its two alphabets. The cyclic symmetry used at line 83 follows directly from the fixed-cell rule. Each exceptional column-symbol pair has multiplicity \(2+7=9\). All ten projections therefore hold for the \(6+12\cdot7=90\) cells. This proves the order-ten assertion without a computational assumption.

## 4. Explicit family — CORRECT, PROVED

**`paper.md:87–95`.** Let \(m\ge1\), \(\gcd(m,6)=1\), and \(G=\mathbb Z_m\times\mathbb Z_7\). The map \((g,u)\mapsto4+7g+u\) on least nonnegative representatives is a bijection to the \(7m\) ordinary labels. Reuse the six fixed records once and the twelve developed starters separately in each group. An ordinary entry in a mixed pair determines its group uniquely. The only special-special contributions from the developed records are seven copies per group of \((i,0)\) in \(C,B_i\), giving \(2+7m=s-1\). The order-ten proof covers every required within-group ordinary pair once. All exceptions to the ordinary-pair requirements occur within a group. Hence precisely the ordered cross-group pairs remain in every projection.

For \(m=1\) this finishes the construction. Otherwise take \(X,D\in G\) with \(D\) nonzero in the first factor and form the five coordinates \(X+jD\), \(0\le j\le4\). Every index difference \(d\in\{1,2,3,4\}\) is a unit modulo \(m\) and modulo seven, including when \(m\) is composite. Thus \(dD\) has nonzero first coordinate. For any prescribed cross-group pair \(U,V\) at \(h<k\), the unique choice
\[
D=(k-h)^{-1}(V-U),\qquad X=U-hD
\]
has the required nonzero first coordinate. This proves coverage and uniqueness simultaneously for all ten projections. The count also agrees:
\[
6+84m+(7m)\,7(m-1)=(7m+3)(7m+2).
\]
The proof covers the boundary \(m=1\) and uses no primality assumption on \(m\).

## 5. All sufficiently large orders — CORRECT, PROVED

**Partial construction, `paper.md:99–101`.** Put \(n=s-3\). Translation in \(\mathbb Z_n\) covers all ordinary partners of each mixed pair and supplies \(n+2=s-1\) exceptional zeros including the fixed cells. The nonzero signed differences have absolute value at most six. Every signed list has diameter at most nine, as shown above. Thus for \(n\ge10\) no two entries in a list coalesce modulo \(n\), and no required nonzero difference becomes zero. In particular the paper's coarser bound of twelve works at its endpoint \(n=13\).

Each difference specifies a perfect matching between the two ordinary classes. For \(C,B_i\) exactly seven disjoint matchings have been used, including the equal-label matching. In all other projections the six used matchings and the forbidden equal-label matching are disjoint. All other forbidden pairs involve special labels. Therefore the residual graph is simple, has five classes of size \(n\), and has degree \(n-7\) from every vertex into **each** other class. It has \(10n(n-7)\) edges.

**External theorem and completion, `paper.md:103–105`.** I checked the definition of \(K_r\)-divisibility, the definition of the partite minimum degree and Theorem 1.2(ii) in [Barber, Kühn, Lo, Osthus and Taylor, pp. 1–2](https://arxiv.org/pdf/1603.01043v2#page=2). The equality required is between a vertex's degrees into any two classes outside its own. The minimum is over such individual vertex-class degrees. The theorem gives an exact edge decomposition for every sufficiently large class size at fixed \(r\ge4\) and fixed \(\varepsilon>0\) under the stated bound.

At \(r=5\), write the positive constant in that bound as \(c\). Take \(\varepsilon=\eta=c/2\). For every integer
\[
n\ge\max\{13,n_0(5,c/2),\lceil7/\eta\rceil\}
\]
we have \(n-7\ge(1-\eta)n\), including equality. The graph satisfies divisibility by the degree computation. Each \(K_5\) is transversal because the five classes are independent. Reading a clique in class order gives a record whose ten pairs are exactly its edges. The partition therefore supplies every missing pair once, including every missing \(R,C\) cell. As a count check the total is
\[
6+12n+n(n-7)=(n+3)(n+2).
\]
This proves the claimed quantifier for all sufficiently large integers \(s\), with no congruence restriction.

## 6. Programs and reported checks — CORRECT, COMPUTED

**`paper.md:109–111`.** I wrote `referee.py` and `certificate.py` in the working folder. The first constructs cells by ordinary row and column offset, generates special cells by the third-digit rule, and compares row and column multisets and ordered superposition counts directly with Definitions 2.16–2.17. For partial constructions it subtracts observed multiplicities from required ones and checks both endpoints of every residual projection. The second compares the independently encoded records with the printed certificate, recalculates the signed differences and tests changes to the entries.

| Independent check | Result |
|---|---|
| All \(1\le m\le25\) coprime to six | Passed at \(s=10,38,52,80,94,122,136,164,178\) |
| Partial construction at \(n=7\) and every \(10\le n\le150\) | All ten projections passed, residual degree \(n-7\) on both sides |
| Printed starters and signed lists | All 18 records and all ten lists agreed |
| Swap \(4,5\) in the first square's rows, columns and symbols | Individual conditions passed, pair defects \(46,42,0\) |
| Change one occupied entry to a different allowed symbol at order ten | All \(3\cdot90\cdot9=2,430\) changes rejected |

I also inspected `programs/differences.py:5–48` and `programs/check.py:11–150`. The first handles the exceptional special multiplicity separately and compares the signed lists in order. The second checks the cell domain before checking individual squares and counts each distinct pair with incorrect multiplicity once. Its partial test consumes required multiplicities and checks residual degrees on both sides. The product generator at `check.py:27–36` parametrizes records by their first two entries, which determine \(X,D\) uniquely. I ran `sh run_checks.sh` from the release package. All seven manifest checks passed, and both program outputs matched the saved text.

## 7. What failed

**CORRECT — PROVED and COMPUTED, `paper.md:111`.** The following failures reproduce the intended negative controls.

- **Row target.** At order ten there are \(100-9=91\) unequal row-symbol pairs before removing \((i,0)\). Row \(i\) already has nine required positive symbols. The observed missing set was exactly \(\{(i,0)\}\) in each square.
- **Single-cell changes.** In \(A_1\), changing \((2,1)\) from \(0\) to \(3\) violates the zero column. Changing \((1,2)\) from \(3\) to \(0\) violates the positive column. Changing that same entry to \(1\) violates the alphabet.
- **Relabelling.** The transposition \(p=(4\,5)\) fixes \(0,1\), so \(A'_1(x,y)=p(A_1(p(x),p(y)))\) preserves the individual conditions. Direct multiset comparison gave 46 defective pairs against \(A_2\), 42 against \(A_3\), and zero between \(A_2,A_3\).
- **Products outside the hypothesis.** Take \(X=(0,0)\), \(D=(1,0)\). For \(m=2\) the record prints as \((4,11,4,11,4)\), giving \(A_1(4,11)=4\). For \(m=3\) it prints as \((4,11,18,4,11)\), giving \(A_2(4,11)=4\). Each violates the row condition.
- **Moduli eight and nine.** In \(C,B_1\), the starters `a e c b 1` and `2 a g c f` have differences \(-2\) and \(6\), equal modulo eight. Translating the former by four modulo eight and leaving the latter fixed gives \((C,B_1)=(4,10)\) twice. Modulo nine the same collision occurs with `a g d 1 g` translated by three and `2 a g c f` untranslated, since \(-3\equiv6\pmod9\). Independently I found \(n\) overused pair types in each of \(C,B_1\), \(C,B_2\), \(B_1,B_2\) for each of these two moduli.
- **Altered starter.** Replacing `a b 2 e c` by `a b 2 e b` gives \(R,B_3\) difference \(1\), already present in `a c e 3 b`. Both give row \(4\), symbol \(5\) at translation zero.

My first partial checker misencoded the row exception and compared zero-degree labels through a zero-count `Counter`. A separate starter comparison initially included extra translates with ordinary column label \(4\). I corrected both checks and reran the full independent suite successfully.

## 8. What I did not check

**OPEN within this review, `paper.md:113`.** I did not settle \(s=8,9\), classify triples, derive an explicit numerical threshold, construct a general large-order clique partition, reprove the cited decomposition theorem, or reproduce the small-order searches of [1]. The live PDF of [1] was inaccessible through the web tool, so I used the local v1 text for the source comparison. I did not audit the historical search account at line 115.
