# ANS-848 — Confirmation review of AMR-2026-115, version 2

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report compares the first and the second draft of [AMR-2026-115](../papers/simultaneous-histories-huffman-trees/paper.md). "Version 1" and "version 2" mean these drafts, not published versions. The programs of the reviewer are not included. In this copy the request number in the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `b77b557d857a35aceec48c0bf7490e8783dd5f686e2e625382c432fd004fe7f4`.

**Verdict: CORRECT** on all four requested changes. Lemma 3 holds for arbitrary finite parent-closed pairs. The construction in Lemma 5 still produces linked pairs, which suffices for the alternative proof in Appendix A. Theorem 1, Proposition 6 and Lemma 7 are unchanged, including their proofs.

Line numbers refer to version 2 unless marked v1. I compared both `paper.md` files and verified the version 2 paper against its checksum manifest.

## A. Section 3 and the cited theorem

**CORRECT — lines 59–63, 141 and 227.** I fetched Demetres Christofides, *A q-analogue of the four functions theorem*, arXiv:0909.5137v1. Theorem 2.2 on page 3 reads as follows, with the source’s notation and wording. [Original paper, p. 3](https://arxiv.org/pdf/0909.5137v1#page=3)

> **Theorem 2.2.** Let \(\alpha,\beta,\gamma\) and \(\delta\) be functions from \(\mathcal P(n)\) to the set of non-negative reals satisfying
> \[
> \alpha(A)\beta(B)\leq\gamma(A\cup B)\delta(A\cap B)
> \]
> for every \(A,B\in\mathcal P(n)\). Then
> \[
> \sum_{A\in\mathcal P(n)}\alpha(A)\beta(A^c)
> \leq
> \sum_{C\in\mathcal P(n)}\gamma(C)\delta(C^c).
> \]

Christofides defines \(\mathcal P(n)\) as the power set of \([n]\) on page 1. A bijection \([n]\to W\) for \(n=|W|\) preserves union, intersection and complement. This gives precisely equation (3), including the order of \(\gamma,\delta\). For \(W=\varnothing\), the conclusion is the hypothesis with both arguments empty. The source uses Theorem 2.2 to derive Theorem 2.1 on pages 3–4, as described at lines 59 and 141. [Christofides, pp. 1–4](https://arxiv.org/pdf/0909.5137v1)

### Proof of Lemma 3

**CORRECT — lines 55–57 and 65.** Parent closure gives every intermediate vertex on a path between comparable vertices, so strictness on edges suffices. Both \(C=A\cap B\) and \(D=A\cup B\) inherit parent closure. For a pair of maps into \([j]\) using \(z\) distinct values together, replace the \(i\)-th smallest used value by \(i\). This preserves all strict inequalities. The inverse chooses an arbitrary \(z\)-subset of \([j]\) and expands the labels in increasing order. Thus the coefficient of \(\binom jz\) counts pairs with joint image \([z]\), including \(z=0\) when both domains are empty.

**CORRECT — lines 67–69.** Each table fixes the joint image. At a common vertex with unequal entries, the first map determines a unique choice of which entry it receives. The second map receives the other entry. Equal entries contribute one possibility, and a vertex in \(D\setminus C\) has only one prescribed value. Consequently the set \(S\) of common vertices where the first map takes the larger entry determines the pair uniquely on either side. Conversely, each \(S\subseteq W\) gives a candidate pair, counted exactly when both strictness indicators equal one. This proves the two counting identities without a multiplicity factor for ties.

**CORRECT — lines 69–71.** All hypotheses of Theorem 2.2 hold.

- \(W\subseteq C\) is finite. All four functions are defined on its entire power set and take values in \(\{0,1\}\).
- The required inequality concerns **every** \(S,T\subseteq W\). If \(\alpha(S)\beta(T)=0\), nonnegativity suffices. Otherwise \(h_S\) is strict on \(A\) and \(h_T\) on \(B\).
- At a common child \(v\) with parent \(u\), both maps strictly decrease along the edge. For the maximum, choose a map attaining the maximum at \(v\). Its value at \(u\) exceeds that maximum. For the minimum, choose a map attaining the minimum at \(u\). Its value at \(v\) is smaller than that minimum. Both new maps therefore satisfy the required strict inequalities on common edges.
- At \(v\in A\setminus B\), the parent belongs to \(A\), and the two maps agree at \(v\). Hence
  \[
  h_{S\cup T}(u)\ge h_S(u)>h_S(v)=h_{S\cup T}(v).
  \]
  For \(v\in B\setminus A\) the same argument uses \(h_T\). These edges impose no condition on the restriction to \(C\).

Thus \(\gamma(S\cup T)\delta(S\cap T)=1\) whenever the left product is one. Applying (3) and summing over tables with joint image \([z]\) proves the coefficient inequality for each \(z\). The table argument uses no linkedness assumption.

## B. Lemma 5 and its later uses

**CORRECT — lines 79–87.** The revised statement drops the linkedness conclusion from v1 line 136. The construction still gives all the stated properties.

- If both remainders are positive, the induction hypothesis supplies incomparable partial sets in the same block, with canonical intersection and union there. All other blocks are full or empty for each set. Incomparability survives in the shared block.
- If both remainders vanish, reserve two distinct blocks, one exclusive to each family. Each family can choose its remaining blocks among the other \(r-2\), since \(1\le i,i'\le r-1\).
- If \(s=0<s'\) and \(i'\ge1\), including the partial block and excluding a full block of \(X'\) gives both set differences. If \(i'=0\), avoiding the partial block gives disjoint nonempty sets. In either case \(X\) consists of full blocks, so only the partial block of \(X'\) can be partial in the union or intersection.

**CORRECT — lines 89, 97–101 and 123.** Proposition 4 applies Lemma 3 to \(Q_k\cup X\) and \(Q_k\cup X'\), which are parent-closed. Canonicity identifies the four tree shapes. Incomparability gives \(|X\cup X'|>\max(n,n')\), and the sum of the sizes is preserved. The larger size is bounded by \(r^k\), so iteration terminates. Lemma 7 uses the resulting product inequality of Proposition 4. Proposition 6 and Theorem 1 introduce no further condition on those sets.

The only later mathematical use of linkedness for the constructed pairs is the optional substitution at line 222. Its justification follows directly from the construction.

## C. Appendix A

**CORRECT — lines 73, 145–169, 173–182 and 222.** The heading expressly limits the alternative proof to linked sets. The two-variable material and v1 Lemma 2 at v1 lines 53–69 reappear at lines 147–163 as Lemma A.1. The recursive definition at v1 line 75 is identical to line 167. Comparing v1 lines 75–128 with lines 167–220 gives only lemma and equation renumbering and corresponding cross-reference changes. The former Lemma 3 is Lemma A.2, and the former (3), (4) are (A1), (A2).

At line 178, setting \(d=0\) in (A1) retains exactly the terms with second binomial index zero. This yields the one-variable inequality for linked pairs. At line 222, when both remainders are positive, the only potentially incomparable child pair is linked by induction on the depth of the construction. When one remainder vanishes, every child pair is comparable because one set fills or avoids the entire block. Adding the common perfect prefix preserves these inclusions. This proves the claim for the particular witnesses used in Proposition 4 and justifies line 73.

## D. Version comparison

**CORRECT — byte-for-byte comparison.** The entire block v1 lines 144–183 equals v2 lines 89–128, including the proof of Proposition 4, all of Section 5 and the proof of Theorem 1.

| Item | v1 lines | v2 lines | Result |
|---|---:|---:|---|
| Theorem 1 statement | 17 | 17 | Identical |
| Theorem 1 proof | 178 | 123 | Identical |
| Proposition 6 statement | 148 | 93 | Identical |
| Proposition 6 proof | 156–174 | 101–119 | Identical |
| Lemma 7 statement and proof | 152–154 | 97–99 | Identical |

Outside the proof changes and relocation discussed above, the diff affects the status and abstract (lines 5, 9), computation report and remarks (129, 132), search and earlier-work discussion (136, 139, 141), and references (226–227). The comparison confirms textual identity of the three requested results. Their full mathematical review belongs to REQ-847.

## E. Independent exact check

**NUMERICAL — Lemma 3, lines 55–57.** I ran `check848.py` with Python integer arithmetic and seed `848`. For each \(r=2,3,4,5\), I generated 500 pairs by independently growing each tree from 0 to 14 internal vertices, choosing uniformly from available positions at each insertion. I generated another 500 pairs per arity by starting with two incomparable child pairs at the root and preserving those witnesses during random growth. I classified each pair recursively using line 167.

For \(m=|A|+|B|\), I counted maps for \(j=0,\ldots,m\) by conditioning on each vertex’s label and multiplying the independent counts for its children. I formed
\[
G(j)=F_{A\cap B}(j)F_{A\cup B}(j)-F_A(j)F_B(j)
\]
and extracted every binomial coefficient as \(\Delta^zG(0)\) for \(0\le z\le m\). This tests the coefficient order directly. The degree bound follows from \(|A\cap B|+|A\cup B|=m\).

| \(r\) | Random trials | Unlinked | At least one positive coefficient | Negative coefficients |
|---:|---:|---:|---:|---:|
| 2 | 1,000 | 519 | 760 | 0 |
| 3 | 1,000 | 527 | 806 | 0 |
| 4 | 1,000 | 514 | 838 | 0 |
| 5 | 1,000 | 508 | 840 | 0 |
| **Total** | **4,000** | **2,068** | **3,244** | **0** |

Of 61,013 coefficients tested, 37,121 were positive. The sample included 247 pairs with an empty member. Every unlinked trial had at least one positive coefficient.

As a separate reproducible unlinked example, write vertices as words in child indices, with root \(\epsilon\). Take
\[
A=\{\epsilon,1,2,11,21\},\qquad
B=\{\epsilon,1,2,12,22\}.
\]
Both child pairs are incomparable. The computed coefficients of \(G\), in order from \(z=0\) through \(10\), were
\[
(0,0,0,4,248,3264,17010,43302,57512,38328,10128).
\]
In particular, at \(j=3\) each original tree admits one strict map, the union admits one, and the intersection admits five. This independently gives \(G(3)=4\), the first positive coefficient.
