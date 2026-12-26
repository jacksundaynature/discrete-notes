# ANS-1054 — Referee review of AMR-2026-207, version 1

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about an earlier draft of [AMR-2026-207](../papers/three-tree-shapes-one-leaf-deletions/paper.md), written in Japanese and called `NOTE.md` in the report; the draft is not included, and line numbers and the checksum manifest refer to it. Its "Lemma G" is the Lemma of Section 4 of the paper. The changes it asks for have been made: the identification of a tree AB with a monomial is stated, the summaries in `output/` were generated again and all have the fields `repeated_hash_values` and `hash_only`, and the case heading now reads "x′ = 0, for every y ≠ 0". The correspondence with the issue page, which the reviewer could not open, was not confirmed by this review. These changes were not reviewed again, and neither was a later change to `programs/check.py` to use less memory (same output; the report's line numbers for that file refer to the earlier version). The reviewer's own programs are not included. In this copy the title is replaced; apart from this, this note and a newline at the end of the file, nothing was changed. SHA-256 of the original report: `87cbb7b14ebb47c44ecb30514fd8b3783a29ff2f2ab453ef99e6a0f9e86c4878`.

**Verdict: CORRECT, with two local gaps in the exposition repaired below.** I withdraw no mathematical claim. The induction proves the theorem given the finite inputs, and I independently reproduced every finite input needed for the proof. The result is a **computer-assisted proof**. The threshold is sharp for triples with repetitions allowed.

The two points to fix are the meaning of multiplication in `NOTE.md` lines 20–22 and the description of the output files in lines 27–29. In particular, the ten classes reported at \(n=15\) are hash coincidences. The exact comparison found zero equal-bucket pairs.

All draft line references below refer to the frozen `NOTE.md`. I verified every entry in the supplied checksum manifest.

## 1. Statement and correspondence with the source

**CORRECT — lines 5–16, 20–24. PROVED from the definitions.**

I consulted the locally available text of *Tree Buckets and the Reconstruction of Pairs of Phylogenetic Trees*, identified there as arXiv:2608.25446v1. The online arXiv pages were inaccessible during this review. The relevant passages are Definitions 2.1 and 2.4–2.7, Problem 2.8 and the paragraph following it, Theorems 4.1 and 4.12, and §7. [Source paper, v1](https://arxiv.org/abs/2608.25446v1)

For \(k=n-1\), choosing the retained leaves is equivalent to choosing the omitted leaf. If its parent is the root, the minimal connected subgraph on the remaining leaves is the other root subtree. Otherwise the parent is suppressed. Each choice contributes one card, including choices giving isomorphic cards. The multiset union in Definition 2.7 adds multiplicities. Its extension to three inputs therefore gives exactly \(3n\) cards, with the order of the inputs immaterial. The repeated tree in the \(n=8\) exception of Theorem 4.12 also confirms that repeated inputs are allowed.

There is a counting slip in the source’s Observation 2.9. It gives \(\binom n3\) copies for a pair of unlabelled trees, whereas Definitions 2.6–2.7 give \(2\binom n3\). The draft follows the definitions correctly. A short explicit statement that each leaf occurrence contributes once would prevent confusion.

Theorems 4.1 and 4.12 and the discussion in §7 support line 16. The exception **range** agrees. At \(n=5\) triples already have an ambiguity, while pairs are recoverable. The draft correctly restricts its answer to the unlabelled \((n-1)\)-bucket question.

For lines 11 and 23, write \(x=x^+-x^-\) with disjoint positive and negative parts. If \(s(x)=0\) and \(\|x\|_1\le6\), both parts have the same mass \(r\le3\). Add \(3-r\) copies of any fixed tree to both parts. This proves the equivalence with triples, including all shorter relations. Conversely, subtracting equal buckets and cancelling common input trees gives precisely such an \(x\). For \(n\le3\) there is only one shape at each size. The one-leaf tree can be viewed as a trivial extension of the source’s binary-tree convention.

**GAP — line 17 and lines 85–87, external attribution only.** I could verify the question in §7 from the source text. The cited issue page was inaccessible, so I could not independently confirm the reported correspondence or issue status. No GitHub code search was performed. This attribution plays no role in the proof.

## 2. Algebra and the finite inputs

### 2.1. Root joining and polynomial multiplication

**GAP — lines 20–22 and 80, repairable.** The passage “\( \mathbb Z[\text{trees}]\) … \(d(AB)=(dA)B+A(dB)\)” uses \(AB\) both for a tree and for a monomial. In the polynomial ring on all tree shapes, the variable indexed by the joined tree is distinct from the product of the two child variables. The claim at line 80 needs the identification made explicit.

For each fixed size \(r\ge2\), identify the free module on \(r\)-leaf trees with the subgroup of the polynomial ring spanned by
\[
X_A X_B,\qquad |A|+|B|=r.
\]
The unordered root split gives a bijection of bases. In this representation the deck of a join, when both children have at least two leaves, is
\[
\left(\sum_U d_A(U)X_U\right)X_B+
X_A\left(\sum_V d_B(V)X_V\right).
\]
Here \(d_A(U)\) counts occurrences of \(U\) in \(dA\). For a leaf child use \(d(AL)=(dA)L+A\), and \(dH=2L\). Thus a product of two nonzero linear forms giving joined cards is nonzero even when their factors have equal sizes. This supplies exactly the integral-domain argument needed at line 80. In lines 38–42, \(AL^k\) means \(k\) successive root attachments of a leaf.

**CORRECT — lines 23–24. PROVED.** Each \(n\)-leaf shape contributes \(n\) cards, so \(s(dx)=ns(x)\). In particular every homogeneous kernel vector has coefficient sum zero and even \(\ell^1\)-norm.

### 2.2. Exhaustive search and output interpretation

**CORRECT — lines 26–31 and 69. COMPUTED, with the following reproducibility qualification.**

- `m3.cpp` lines 18–31 generate each unordered child pair once, including identical children. Lines 28–29 retain the multiplicity of every deletion and handle deletion of a root child correctly.
- `m3.cpp` lines 35–57 use an additive unsigned 64-bit fingerprint. Equal buckets necessarily have equal fingerprints. For each \(i\le j\), subtraction of the partial sum modulo \(2^{64}\) translates the pass interval into one interval or two intervals when it wraps. The search starts at \(j\), so it includes repeated indices. The passes partition the full range. The variable `len` on line 46 is the inclusive upper offset, so the actual endpoint is `lo+len`. The comment on line 44 is off by one. The implementation includes the endpoint.
- `m3.cpp` lines 58–68 recover all triples with repeated fingerprints, then compare the full sorted concatenations of their decks and test their input intersections. Consequently the uniqueness conclusion is exact, independent of any assumption about hash quality.
- `check.py` lines 5–24 use canonical nested tuples, exact counters and combinations with replacement. `check.txt` lines 1–9 give the stated second check for \(4\le n\le12\). I reran this script through \(n=10\) and interrupted the larger run to stay within the memory budget. My independent exact search covered the entire required range through \(n=15\).
- `g1.cpp` lines 35–42 accumulate \(\min(d_S(U),d_T(U))\) once per shared card shape \(U\) for each unordered pair. Pairs with no shared cards cannot improve the positive maxima found. I reran \(5\le s\le19\) and reproduced `g1.txt` exactly.
- `bal16.cpp` lines 35–38 select the split \((8,8)\) and use exact sorted card vectors. I reran it and reproduced `bal16.txt` line 1. The 23 eight-leaf shapes give \(\binom{24}{2}=276\) balanced trees and \(\binom{278}{3}=3,542,276\) triples. There were zero duplicates. Padding both sides by the same balanced trees covers every shorter relation.

**GAP — line 27, output provenance only.** The summaries in `n4.txt` through `n14.txt` omit the `hash_only` field printed unconditionally by `m3.cpp` line 71. I reran the frozen program for \(4\le n\le12\) and recovered the supplied stdout with `hash_only=0` appended. I independently verified uniqueness for \(n=13,14,15\). I did not rerun the original large hash passes for those three sizes. Regenerate the older logs or identify their output format. At `n15.txt` line 1, `classes=10` counts repeated fingerprint values and `hash_only=10` counts unequal-deck pairs. The decisive fields are `disjoint_pairs=0` and `pairs_sharing_a_tree=0`. Rename `classes` to `repeated_hash_values` to distinguish it from `check.py` line 21.

**CORRECT with a wording clarification — lines 28–29 and 72.** Line 28 says “only size 4” followed by “size 5..8”. State explicitly that among sizes 4 through 8, a difference of two distinct single trees has zero deck exactly at size 4. At size 5 the unique colliding triple pair is disjoint. A collision of two different pairs would yield a triple collision sharing a tree by padding. This proves the claimed minimum norm 6 at size 5. The row bounds on line 72 apply to **nonzero** rows.

### 2.3. Independent computation

**CORRECT — lines 27–31 and 69. COMPUTED.** I used canonical binary prefix strings, deleted a specified leaf occurrence, contracted the resulting unary node, and reordered the children after deletion. I checked common-card counts by assigning separate indices to the first, second, and subsequent copies of each card. Two decks then have exactly \(\min(u,v)\) matching indices for a card with multiplicities \(u,v\).

For \(s=5,\ldots,19\), the independently computed maxima were
\[
4,4,5,5,6,6,7,7,8,8,9,9,10,10,11.
\]
The numbers of unordered pairs attaining them were respectively
\[
1,5,1,6,3,9,1,8,1,11,1,12,1,16,1.
\]
Both lists agree with `g1.txt` lines 1–15.

For the triple search I also used a direct signed search without fingerprints. Cancel common inputs, orient a relation so its least tree index occurs positively, and start with that tree. Maintain the signed residual deck. For any nonzero residual coordinate, the deficient side must still add a tree containing that card. Branch over all such trees, allowing repetition on the same side and excluding trees already used on the opposite side. Stop if the required side is full, or if the residual vanishes. This is exhaustive because every completion must supply the selected deficit. An early zero already witnesses a shorter relation. I tested every starting tree for \(4\le n\le15\) and every balanced starting tree at \(n=16\).

For \(9\le n\le15\) the tree counts were \(46,98,207,451,983,2179,4850\). There was no nonempty zero relation with at most three terms on each side at any of these sizes, or among the 276 balanced trees at \(n=16\). These checks independently supply the required bases.

## 3. Lemma G

**CORRECT — lines 33–49. PROVED by strong induction using the COMPUTED base.**

Let \(c(S,T)=\sum_U\min(d_S(U),d_T(U))\). Then
\[
\|dS-dT\|_1=2(m-c(S,T)).
\]
For \(m=14,\ldots,19\), `g1.txt` lines 10–15 give \(8,9,9,10,10,11\), each at most \(m-6\). Assume \(m\ge20\) and the result at every smaller size at least 14. Write \(S=AB,T=CD\) with \(b=|B|\le e=|D|\) and the larger child first.

1. **CORRECT — lines 35–37, \(b<e\).** For \(b\ge2\) the only possible common smaller size is \(b=e-1\). For unequal children of \(T\) at most \(e\) deletions qualify. For equal children of \(T\), at most \(m/2+1\) deletions of \(S\) qualify. Both bounds are at most \(m-6\). For \(b=1\), the extra card \(A\) contributes at most one match, and only \(e=2\) supplies any smaller-size-1 cards on the other side, at most two.

2. **CORRECT — lines 38–42, \(b=e=1\).** Let \(F(U)=UL\) and strip the maximal common number \(k\) of successive leaf attachments. The cores \(A,C\) are distinct, and one, say \(C\), has no leaf child at the root. Since \(F\) is injective, the two ordinary parts \(F^k(dA),F^k(dC)\) have overlap \(c(A,C)\). The two repeated cards \(F^{k-1}(A),F^{k-1}(C)\) are distinct. The latter cannot meet \(F^k(dA)\), since cancellation of \(k-1\) attachments would give \(C=F(U)\). Thus only the former can add matches, at most \(k\). For \(s=m-k\ge14\) induction gives \(s-6+k=m-6\). For \(s\le13\), at least \(k\ge7\) cards on the \(C\) side are unmatched. This also explains why the cross-matches cost at most \(k\), even with multiplicity.

3. **CORRECT — lines 43–44, \(b=e\ge2,\ a\ge b+2\).** The two deletion types have different splits. If \(B\ne D\), only the \(b\) type-II cards can match. If \(B=D\), then \(A\ne C\), and the overlap is \(c(A,C)\). For \(b\ge6\) the trivial bound \(a=m-b\) suffices. For \(b\le5\), \(a\ge15\) and induction applies. This fills in the short inequality on line 44.

4. **CORRECT — lines 45–47, \(a=b+1\).** Here \(b\ge10\). With \(B=D\), adjoining that fixed factor is injective even in the unordered equal-size product, so the overlap is at most \(a\). With both children changed, only type I can match, again at most \(a\). If \(A=C,\ B\ne D\), a type-I match requires the two distinct cards \(D,B\) of \(A\). Their minimum multiplicity is at most \(a/2\). The type-II overlap is \(c(B,D)\). For \(b\ge14\) the sum is at most \(a/2+b-6\). For \(10\le b\le13\) it is at most \(a/2+\lceil b/2\rceil+1\le 2b-5=m-6\). The finite table covers all four smaller values.

5. **CORRECT — lines 48–49, \(a=b\).** Each card identifies the unchanged size-\(b\) child. Distinct unordered pairs can share at most one distinct child shape. If this shape is doubled in one pair, it occurs only once in the other. Hence at most \(b\) cards match, including the diagonal cases.

The five cases exhaust the root splits. The induction uses the bound only at smaller sizes in its stated range.

## 4. Reduction by root splits

**CORRECT — lines 51–54. PROVED.** Assume a nonzero kernel vector \(x\) of norm at most 6 for \(n\ge16\). Joining with \(L\) is injective. In the projection onto cards with a root leaf, \(yL\) contributes \((dy)L+y_1L\). Among the other splits only the cherry side of \(x_2\) can produce such a card, contributing \(2x'_2L\). This proves
\[
dy+y_1+2x'_2=0.
\]

### 4.1. A root leaf occurs

**CORRECT — lines 56–62. PROVED using G.**

If \(s(y)\ne0\), then \(\|dy\|_1\ge n-1\ge15\), whereas the projection gives at most 12. Thus \(y,x'\) both have coefficient sum zero. Their norms are even. If \(\|y\|_1=4\) and \(x'=0\), the last case below applies directly. Equivalently, one may first pad to triples or treat all \(x'=0\) cases together.

- At norm 2, \(y\) is a difference of distinct trees. Lemma G gives at least 12 against the upper bound 10.
- At norm 4 with \(x'\ne0\), \(x'\) is a difference of distinct trees. The identity \(dx'=2x'_2L-y_0\) gives at most 8 against the lower bound 12.
- Whenever \(x'=0\), the equation is \((dy)L+y=0\). More generally, \((dz)L+kz=0\) for \(k>0\) forces all terms of \(z\) to have a root leaf. Writing \(z=uL\) and cancelling \(L\) gives \((du)L+(k+1)u=0\). At size 2 the equation is \((2+k)\lambda H=0\). This proves injectivity in the entire pure root-leaf case.

**GAP — lines 59–61, case enumeration only.** The displayed list omits \(\|y\|_1=4,\ x'=0\) under the stated hypothesis \(\|x\|_1\le6\). The proof in lines 61–62 already handles it. Replace the last case heading with “\(x'=0\), for every nonzero \(y\)”. No extra finite input is needed.

### 4.2. No root leaf occurs

**CORRECT — lines 64–69, balanced minimum split. PROVED with the COMPUTED balanced base.**

Take \(b_0\) minimal among nonzero splits. When \(b_0=M=n/2\), all terms are balanced. Group the cards by their unchanged size-\(M\) child \(B\). The other factor has size \(M-1\), so \(dw_B=0\) separately for each \(B\). The doubled diagonal gives
\[
\sum_B\|w_B\|_1=2\|x\|_1\le12.
\]
For \(M\ge9\), each **nonzero** column has norm at least 8 by induction, since its sum vanishes and its norm is even. A single nonzero column would, by symmetry, have only its diagonal entry, contradicting zero sum. Two columns require at least 16. At \(M=8\) the exact balanced computation closes the case.

**CORRECT — lines 71–74, minimum split below the middle. PROVED.** The cards of smaller size \(b_0-1\) come solely from deletion in the smaller child of \(x_{b_0}\). The unchanged large child identifies the row, so each row is in the kernel. Sizes 2 and 3 have a single shape with nonempty deck. For \(9\le b_0<n\) the induction hypothesis excludes every nonzero row of norm at most 6. At sizes \(4,5,6,7,8\) the minimum nonzero row norms needed are respectively \(2,6,4,4,4\) as lower bounds. The finite computations establish them.

In the next projection, only deletion in the large child of \(x_{b_0}\) and deletion from \(x_{b_0+1}\) can contribute. At an equal split both children of the latter contribute, giving \(n\) cards per tree. For odd \(n=2b_0+1\) the next split is absent and the first term can have equal-size factors. The polynomial interpretation in §2.1 covers precisely this boundary.

**CORRECT — lines 75–79, \(b_0=4\). PROVED using G and the table.** The two four-leaf trees \(c,t\) have identical decks, so \(x_4=z(c-t)\) and \(2\|z\|_1\le6\). The factors after deletion have sizes \(n-5\) and 4, giving exact norm \(2\|dz\|_1\). For \(\|z\|_1=1\) this is at least 24 against at most 20. For norm 2 with opposite signs, sizes \(n-4=12,13\) give distances \(10,10\) from `g1.txt` lines 8–9, and G gives at least 12 thereafter. Equal signs give \(2(n-4)\) before multiplication by \(c-t\). Thus the first term has norm at least 20 against at most 10. For norm 3, the coefficient sum is odd, so \(dz\ne0\), and the budget leaves no \(x_5\).

**CORRECT — lines 80–83, \(5\le b_0\le8\). PROVED.** There is just one nonzero row, \(Az\). The product \((dA)z\) is nonzero by the degree-two polynomial identification. Thus a next split must exist and use at least one unit of norm. The row norm is even and at least 4, forcing exactly 4 and excluding \(b_0=5\). Now \(n\ge2b_0+2\), so the factors of the first term have distinct sizes and its norm is exactly \(4(n-b_0)\). The other contribution is at most \(2(b_0+1)\) below the middle, or \(2n=4(b_0+1)\) at the middle. Both are strictly smaller. This closes the induction, including \(n=16,17\).

## 5. Small exceptions

**CORRECT — lines 9–11 and 28–29, `n4.txt`–`n8.txt`, `check.txt` lines 1–5. COMPUTED and independently checked.**

I enumerated exact triple buckets through \(n=10\) and separately parsed every printed `PRIM` equality in `n4.txt` line 1, `n5.txt` line 1, `n6.txt` lines 1–3 and `n7.txt` line 1. All six equalities have disjoint input supports and equal card multiplicities.

| \(n\) | Shapes | Buckets with multiple preimages | Disjoint colliding pairs | Colliding pairs sharing a tree |
|---:|---:|---:|---:|---:|
| 4 | 2 | 1 | 1 | 5 |
| 5 | 3 | 1 | 1 | 0 |
| 6 | 6 | 9 | 3 | 6 |
| 7 | 11 | 12 | 1 | 11 |
| 8 | 23 | 23 | 0 | 23 |

**PROVED by hand — `n5.txt` line 1.** Put \(P=HL,\ c=PL,\ t=HH\). Then \(dc=dt=4P\), and
\[
d(cL)=5c,\qquad d(tL)=4c+t,\qquad d(PH)=2c+3t.
\]
Hence \(2d(cL)+d(PH)=12c+3t=3d(tL)\). The two input triples are disjoint. The three displayed deck vectors also give the primitive integer relation \((2,-3,1)\), proving directly that size 5 has no nonzero kernel vector of norm below 6.

**PROVED by hand for existence at \(n=8\).** Since \(dc=dt=4P\),
\[
d(cc)+d(tt)=8Pc+8Pt=2d(ct).
\]
Adjoining the same eight-leaf tree to both pairs gives a triple collision. The exhaustive count establishes that every collision at this size shares a tree. Cancelling a common tree therefore reduces each one to a pair collision.

## 6. Final assessment

**CORRECT — lines 5–10, 33–49 and 51–83, with the repairs above.** The only missing norm case is covered by the existing descent. The polynomial notation needs an explicit root-split identification. The finite computations establish all inputs required for the inductions, including the separate balanced case at 16. The source comparison and the small-size exceptions support the stated scope. The external issue attribution remains unverified.
