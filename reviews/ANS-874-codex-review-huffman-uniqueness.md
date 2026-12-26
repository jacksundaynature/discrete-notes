# Referee report on Section U — Uniqueness at fixed \((n,z)\)

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of Section 7 of [AMR-2026-115](../papers/simultaneous-histories-huffman-trees/paper.md). Theorems U.1 and U.2, Corollary U.3, Lemmas U.4 and U.5 and Proposition U.6 are now Theorems 9 and 10, Corollary 11, Lemmas 12 and 13 and Proposition 14. The two changes of wording it asks for were made. `check_unique.py` was extended, and `strict.py` and `strict2.py` were replaced by `check_strict.py`. The programs of the reviewer are not included. The text is unchanged apart from a newline added at the end. SHA-256 of the original report: `7feada87cd80a8aeb528ace86b52c2db2730ba70b86cf93306ef7cfe433b0e78`.

**Verdict: CORRECT for Theorems U.1 and U.2, Corollary U.3, Lemmas U.4 and U.5, and Proposition U.6.** I found no gap in the proofs. The count \(1+(r-1)h(h-1)/2\) is correct. Two wording changes would clarify the range of \(z\) and the base case of the value recurrence. One numerical claim in the cited source [DR2] is wrong, but the proposed section correctly identifies its family of nonunique examples.

Line numbers below refer to `section-uniqueness.md`, SHA-256 `630eebecdcf80ad67eb205d9c503061e0a7445815905c3def374ce06da5c6e3a`. References to the base paper use the frozen version of report 115.

## 1. Proof review

### Definitions and preliminary claims, lines 5–29 — CORRECT

**Line 5.** A tree of height at most \(k\) has at most \(q_k\) internal vertices, by summing the capacities of its levels. The balanced child sizes in the definition of \(H_w\) attain the minimum possible height recursively. Since \(1+(r-1)q_k=r^k\), this gives the stated logarithmic formula, including \(w=0\).

For the support of \(E(T,z)\), label each internal vertex by the length in vertices of a longest downward chain of internal vertices starting there. This uses all values from \(1\) to \(h(T)\). Each equal-value class is an antichain, so splitting a nonsingleton class into two consecutive classes preserves strictness. Repetition reaches every \(z\) through \(w\). A longest chain and surjectivity give the converse bounds. The empty tree of internal vertices has the unique empty history at \(z=0\).

**Lines 7–19.** The parameter range and digit conventions are correct. In particular \(q_{h-1}<w\le q_h\) gives \(0\le\alpha<r^{h-1}\). At \(h=1\) the digit string is empty and the product is \(1\).

**Line 9, scope clarification.** Insert “Among \(h\le z\le w\)” before “the maximum can be attained more than once only for \(z=h\).” The surrounding conjecture supplies this restriction. Read literally over all \(z\ge0\), the sentence is **WRONG**. For \(r=2,n=4,z=1\), both shapes have zero histories and tie. Theorem U.1 itself has the correct range.

**Lines 25–29.** For nonempty integer intervals, the product rule follows by taking the union of the supports \([\max(a,b),a+b]\) over the indicated \(a,b\). The pair \((u,s)\) gives the lower endpoint, and increasing one index at a time to \((v,t)\) leaves no gaps. This also proves the stated support of \(p_w\), including \(p_1=1\). The shift by \(S\) and persistence of strictness follow from the base paper, lines 37–49, and coefficientwise nonnegativity.

### Lemma U.4, lines 31–45 — CORRECT

**Lines 31–39.** The proof needs the table-by-table comparison in the base paper, lines 65–71. A global weak inequality alone would not establish strictness from a single missing table. The cited proof supplies exactly the stronger comparison.

Both exclusive vertices have depth \(k\). Every vertex of the connecting path \(\Pi\) belongs to both sets. Under (U1), each path vertex carries two different entries. In a hypothetical realization on \(A,B\), the \(A\)-map must take the upper entry at the parent of \(u\), since the lower entry is at most \(f(u)\). The \(B\)-map must take the upper entry at the parent of \(v\). If the parents coincide, this is already impossible. Otherwise, on each path edge the map taking the upper entry at the child must also take it at the parent. Propagating from both ends forces opposite choices at the least common ancestor. This proves the obstruction for every orientation of the remaining entries.

**Line 43.** At \(z=k+2\), \(f\) supplies precisely \(2,\ldots,k+2\), since \(D\) reaches depth \(k\). When \(C\ne Q_k\), \(g\) supplies \(1\) at depth \(k\). When \(C=Q_k\), lowering the bottom common level to \(1\) preserves strictness and only weakens the cross-edge requirements in (U1). For \(k=1\) the latter prescription gives \(g(\mathrm{root})=1\), which works even for coincident parents. Thus the lower endpoint is covered.

**Line 45.** Orient the generating relations from smaller to larger value. Within each copy edges go upward, and cross edges go only from \(C\) to \(D\). A directed path crosses at most once. Before crossing at depth \(j\) it has at most \(k-j+1\) vertices in \(C\), and after crossing it has at most \(j+2\) in \(D\). This bounds the height of the transitive closure too, since each chain can be expanded to a directed path. For the surjection assertion, longest-chain ranks ending at each element give a strict map onto all ranks up to the poset height. Split antichain fibers as in line 5 until every element has its own rank. This proves existence for every required \(z\), including \(|C|+|D|\).

### Lemma U.5, lines 47–49 — CORRECT

The strict interior hypotheses force \(k\ge1\). Base-paper Lemma 5 and Proposition 4, lines 79–89, supply incomparable canonical sets whose intersection and union also represent Huffman shapes. U.4 makes the first step strict through \(a+b\). All subsequent steps preserve the sum and the coefficientwise gain. No strictness at \(k+1\) is required.

### Proposition U.6, lines 51–59 — CORRECT

I checked the moves against the base paper, lines 101–119. Write \(q'=q_{l-1}\). Every invocation of strict induction below involves a pair of sum strictly less than \(a+b\).

**Line 53.** Since \(b<m<a\) and \(q<a\), monotonicity gives \(h(a)\ge H\). If \(h(a)>H\), the right product has positive coefficient at \(H\) and the left product has zero there. If \(h(a)=H\), then \(a>q_l\) forces \(H\ge l+1\), hence \(m>q\). This reduction applies to the bottom coefficient only.

**Line 55, \(b\ge1,\ z>H\).** In the product identity of the base paper, one strict summand before applying \(S\) suffices because the other differences belong to \(\mathcal C\).

- If \(m\le q\), the first move in (b) has \(b_1<q<a\) and \(1\le a+b_1-q\le m\le q\). Its target height is exactly \(l\). The other child factors have height at most \(l-1\) and total degree \(b-1-b_1\). Thus the strict interval extends to \([l,a+b-1]\).
- If \(m>q\), some \(b_i<q'\) because \(\sum b_i=b-1<rq'\). The running large entry decreases to \(m>q\), so it stays strictly above \(q'\). At the last nontrivial move every other small entry already equals \(q'\), including any untouched trailing entries. The two outputs are \(q',m\), with maximum height \(H=h(m)\). Multiplication gives strictness through \(a+b-1\).

After the shift these cover every \(z>H\) up to \(a+b\).

**Line 57, \(b\ge1,\ z=H=h(a)\).** The sums \(b-1<rq'<a-1\) force a genuine first move in (a). All input child heights are at most \(H-1\). Both outputs lie between the two inputs, so the same bound applies to them. Strict induction gives a lower endpoint at most \(H-1\), and multiplication by the remaining factors keeps it at most \(H-1\). The upper endpoint is \(a+b-2\ge H-1\). The shift therefore covers \(H\). When \(l=1\), the case \(b\ge1\) cannot arise.

**Line 59, \(b=0\).** Here \(p_0\) is never needed. For \(m\le q\), the previously established height argument covers \(z=l\). The unused summand \(F_qp_m\) has support \([l,a-1]\), covering the rest after shifting. For \(m>q\), the unused summands have supports \([H,a-1]\) and \([H-1,a-2]\). Their union after shifting is \([H,a]\), including the case of adjacent singleton intervals. This also covers the smallest induction case \(a=2,b=0,q=1\).

### Theorem U.1, lines 61–67 — CORRECT

**Line 63.** The shift reduces the desired interval to \([h'+1,w-1]\). The maximum height of the Huffman children is \(h'\).

**Line 65.** A balanced child-size multiset agrees with the Huffman multiset. A different shape must therefore have a non-Huffman child of size \(x_i\ge3\). For these sizes \(h(x_i)<x_i\), since \(q_{x_i-1}\ge 2^{x_i-1}-1\ge x_i\). The inductive strict interval is nonempty. The other children lift its lower endpoint to at most \(h'+1\) and its upper endpoint to \(w-1\).

**Line 67.** The last genuine move in base-paper Lemma 7, lines 97–99, suffices. A crossing move ends with maximum factor height at most \(h'\) and uses U.6. A same-interval move has an output above \(q_k\), so \(k+1\le h'\) and U.5 starts at \(k+2\le h'+1\). In both cases the total degree is \(w-1\). This proves the full strict range, even when the original tree is taller than \(h(w)\).

### Theorem U.2, lines 69–85 — CORRECT

**Lines 71–73, maximum value.** At height \(h\), using all \(h\) ranks is forced by a longest chain. At the endpoint \(\alpha=r^{s-1}\), the two contributing arguments in the perfect-tree recurrence are \(s-2\) and \(s-1\), giving \(1+c_{s-1}^r=c_s\). This includes \(s=2\), where \(F_0(0)=1\). For smaller deficits and \(s\ge2\), the Huffman child deficits consist of full units of \(r^{s-2}\), at most one remainder, and zeros. Only the root value \(s\) contributes. Multiplication yields the digit product. For clarity, end the \(s=1\) case explicitly after observing \(g_1(0)=g_1(1)=1\), before using \(r^{s-2}\).

**Lines 75–79, exclusion of small children.** If \(x_i<q_{h-2}\), then \(\sum x_i=w-1>rq_{h-2}\) forces a partner above that threshold. The first crossing move has output heights at most \(h-1\), as do the untouched factors. Its upper degree \(w-1\) reaches \(h-1\). U.6 therefore excludes equality at the required coefficient. The upper bound \(x_i\le q_{h-1}\) follows from the height constraint.

**Line 81, carries and equality.** Each carry reduces the digit sum by \(r-1\) and strictly increases the product, since \(c_{t+1}=c_t^r+1\). The deficit bound prevents overflow. All child bounds are positive, so equality requires simultaneous equality in every factor and no carry. At a full child deficit, the relevant evaluation is \(F_{T_i}(h-1)\) for size \(q_{h-2}\). U.1 gives a strict coefficient at \(h-1\) whenever a different shape exists, and its weight in this evaluation is \(1\). The small perfect sizes are handled by uniqueness of the shape. Thus the proof correctly handles the child whose minimum height is one below the evaluation argument.

**Lines 83–85, blocks and isomorphism.** A child without a top block has lower-level deficit at most \(r^{h-2}-1\), so induction applies in both directions. For the orbit statement, a rooted isomorphism of the pruned trees extends to the perfect trees by restoring the \(r\) leaf children at each leaf of depth \(h-1\) and matching those children arbitrarily. The deleted set is thereby determined up to automorphism. Blocks are nested or disjoint, and all smaller chosen blocks together cover at most \(r^{t-1}-1\) positions of a candidate level-\(t\) block. The maximal full blocks in the deleted set are therefore precisely the chosen blocks. This proves the claimed equivalence of choices and shapes.

### Corollary U.3, lines 19, 21 and 87 — CORRECT

After removing the leading digits \(r-1\), the first remaining digit leaves at least two available root children. If there are at least two lower blocks, concentrating them in one child and splitting them between two children gives different numbers of occupied available children, an automorphism invariant. A decreasing-size packing works because all earlier blocks occupy whole cells of the next size and the total fits. With at most one lower block, transitivity gives one orbit. All-leading-\((r-1)\) strings give one orbit as well.

For a string of length \(h-1\), let \(i\) be its exact initial run length of \(r-1\). For \(0\le i\le h-2\), the next digit has \(r-1\) choices, and the suffix has \(h-2-i\) positions for a single \(1\), plus the all-zero option. The all-\((r-1)\) string contributes once separately. Hence the count is

\[
1+\sum_{i=0}^{h-2}(r-1)(h-1-i)
=1+(r-1)\frac{h(h-1)}2.
\]

The empty string at \(h=1\) is included. For fixed \(r\), division by \(r^{h-1}\) gives a proportion tending to zero. The small exceptions in line 21 agree with the criterion and the independent enumeration below.

## 2. Source check

**Lines 3 and 21 — CORRECT.** Both papers explicitly discuss nonuniqueness at fixed \((n,z)\) and uniqueness at the largest permissible \(z\). The source wording uses “unique unlabeled topology.” The proposed section paraphrases it accurately. The arXiv versions checked spell the first author’s surname **Dickey**.

- [Dickey and Rosenberg, arXiv:2511.16799, §3.2.3, pp. 11–12](https://arxiv.org/pdf/2511.16799#page=11), Conjecture 14(ii), Figure 4 and the following paragraph, give \((13,4)\) and \((2^k-3,k)\) for \(k\ge4\). These have \(\alpha=3\), with two lower binary ones and at least one leading zero. The maximum is \(2\).
- [Dickey and Rosenberg, arXiv:2602.07426, §7, pp. 10–11](https://arxiv.org/pdf/2602.07426#page=11), Conjecture 20(ii), Figure 3 and the following paragraphs, give \((23,3)\) and the family \(n=(r-1)r^{k-1}+r^{k-2}+(r-1)\), \(r\ge3,\ k\ge3\). This gives \(\alpha=r^{k-2}-1\), with a leading zero and \(k-2\) digits \(r-1\). The lower digit sum is at least two.

**[DR2] §7, the claimed history count for the general family — WRONG.** The source says both constructed trees have one history. At \(r=3,k=4,n=65\), their root child leaf counts are \((27,27,11)\) and \((27,25,13)\). The corresponding Huffman subtrees have three-event counts \((1,1,4)\) and \((1,1,4)\). Indeed, the 11- and 13-leaf subtrees have child sizes in leaves \((3,3,5)\) and \((3,3,7)\). Each 3-leaf child has two choices in two available ranks, and each 5- or 7-leaf child has one. Thus both source trees have **four** histories at \(z=4\). Independent enumeration found 11 maximizing shapes at this pair. The proposed line 21 uses the correct family and makes no erroneous count claim. The original \((23,3)\) example has maximum \(1\) as stated.

## 3. Exact numerical checks

### Independent enumeration

I wrote `audit.py` before reading the supplied programs. It enumerates unordered multisets of internal child shapes, filling unused child slots with leaves. It retains individual trees. For two histories using \(i,j\) events with \(b\) shared ranks, the number of ways to merge their ordered ranks is

\[
\binom{i+j-b}{i}\binom{i}{b}.
\]

I combined children by this rule, added a final root event, and took the maximizing set separately for every permissible \(z\). I compared that set at \(h\) with the shapes whose maximal deleted blocks have the prescribed multiplicities. At larger \(z\) I compared it with the singleton obtained by repeatedly merging the \(r\) lightest components.

| \(r\) | Leaf counts | Nonleaf shapes | \((n,z)\) pairs | Ties as \((n,z,\text{maximum},\#\text{shapes})\) |
|---|---|---:|---:|---|
| 2 | \(2\)–\(17\) | 44,397 | 98 | \((13,4,2,2)\) |
| 3 | Odd \(3\)–\(29\) | 32,054 | 81 | \((17,3,2,2), (23,3,1,2)\) |

All 179 pairs agreed. The single leaf separately has one empty history at \(z=0\).

A second enumeration in `more.py` generated all shapes of height at most \(h\) by taking unordered \(r\)-tuples from the previous height, including the leaf. Taller trees have zero score at \(h\). This checked every deficit in the following complete height ranges, including the identities of the maximizers.

| \(r\) | Heights checked | Numbers of unique maxima by increasing height |
|---|---|---|
| 2 | \(1\)–\(5\) | \(1,2,4,7,11\) |
| 3 | \(1\)–\(4\) | \(1,3,7,13\) |
| 4 | \(1\)–\(3\) | \(1,4,10\) |
| 5 | \(1\)–\(3\) | \(1,5,13\) |

For binary height five the nonunique leaf counts were \(21,25,26,27,29\), with respectively \(2,5,2,2,3\) maximizing shapes. Every digit-product, block-set, uniqueness and count comparison passed.

### Strict inequalities and supplied computations, lines 89–100 — CORRECT

I independently evaluated the order polynomials at integer arguments and recovered binomial coefficients by forward differences. For U.4 I checked **all unordered incomparable pairs** of bottom subsets for the six parameter pairs. For U.5 and U.6 I built the Huffman trees by merging lightest components and checked each admissible pair, counting each crossing threshold separately.

| \((r,k)\) | U.4 pairs |
|---|---:|
| \((2,1)\) | 1 |
| \((3,1)\) | 9 |
| \((4,1)\) | 55 |
| \((2,2)\) | 55 |
| \((2,3)\) | 26,335 |
| \((3,2)\) | 111,645 |

| \(r\) | Maximum \(a+b\) | U.5 pairs | U.6 pair-threshold cases |
|---|---:|---:|---:|
| 2 | 45 | 91 | 862 |
| 3 | 55 | 246 | 840 |
| 4 | 60 | 207 | 933 |
| 5 | 70 | 326 | 1,182 |

Every required strict coefficient was positive.

I also reran `check_unique.py` with arguments `21 18 17 17` from `check_unique.out` line 7. Its defaults on line 91 cover smaller ranges. The totals and every tie in `check_unique.out` lines 1–6 and section lines 91–98 reproduced exactly. The pair counts give \(173+135+125+126=559\).

- **`check_unique.py`, lines 10–34, 43–65, 66–94 — CORRECT.** The descending multiset update uses \(\binom{c+e-1}{e}\) for \(e\) copies drawn from \(c\) shapes with the same vector. The placement recursion uses the analogous orbit multiplicity. Lines 74–79 check uniqueness above \(h\) and the value and multiplicity at \(h\). The independent enumeration additionally checks winner identities. The weakened digit criterion already fails for \(r=2,h=4,\alpha=3\).
- **`strict.py`, lines 15–36 — CORRECT.** The rerun reproduced all pair counts above. Equality in the same-interval tests occurred only at the allowed lower index \(k+1\) when it occurred at all. No crossing case had equality from \(H\) onward.
- **`strict2.py`, lines 19–29 — CORRECT.** The rerun checked \(2,18,110,110,6000,6000\) ordered pairs in script order. The last two are seeded samples. Line 100 accurately says six parameter pairs were tested. The independent exhaustive check above removes the sampling limitation for those parameters.

The numerical results support the stated ranges. The proofs establish the general claims.
