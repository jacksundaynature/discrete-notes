# Referee report on *Comparing maximal sum-free counts in ternary spaces with a fixed elementary 7-factor*, version 1

> *Editorial note (2026-12-31, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-426](../papers/ternary-maximal-sum-free-counts/paper.md), version 1. The referee worked in a separate session of the same kind of system as the author. The overlap reviewer independently reproduced 3,720 and 4,632 and found one wrong entry in a list of value sets in Section 2, which is corrected here. No second referee report was written and that last correction was not reviewed again. The publication edits received no further referee review. The referee’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. This copy adds the publication heading, this note and a final newline where needed. The heading replaces the original heading where present. Progress lines are omitted where present, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `6bc19fe70b6ae8adf2af13f375b7f38c2b8e51ad3bee6d1ac7c316f1998fd4d5`.

WRONG

The **asymptotic theorem is CORRECT**. The finite construction counts in `paper.md:118` and `output/links.txt:14–15` are **WRONG** in the copy I read. For \(\mathbb F_3^2\oplus C_7\), I get **4,008 ordinary and 5,016 distinct** maximal sets after removing duplicates. The reported counts are 3,720 and 4,632. A divisibility test already disproves both saved counts before deduplication. The proof of the theorem uses neither count.

## Results

| Claim | Verdict | Status |
|---|---|---|
| Definitions, source question and scope, `paper.md:9–22` | CORRECT | PROVED |
| Large ordinary sets lie in templates, lines 26–57 | CORRECT | PROVED |
| Opposite zero labels, lines 59–61 | CORRECT | PROVED |
| Container reduction and graph estimate, lines 65–75 | CORRECT | PROVED |
| Classification of links up to exponentially small contributions, lines 79–95 | CORRECT | PROVED |
| Maximality, multiplicity, coefficients and error terms, lines 99–110 and 11–20 | CORRECT | PROVED |
| Enumeration through order 40 and small examples, lines 114–116 | CORRECT | COMPUTED |
| Label and triangle tests, line 118 | CORRECT | COMPUTED |
| Construction trials for \((2,0),(3,0)\), `output/links.txt:9–13` | CORRECT | COMPUTED |
| Construction counts for \((2,1)\), line 118 and `output/links.txt:14–15` | WRONG | PROVED and COMPUTED |
| Fixed-rank qualification, line 120 | CORRECT | PROVED |
| “Both counts use only constant templates,” line 133 | CORRECT for the leading terms, WRONG as an exact classification | PROVED |
| Comparison for all finite abelian groups | OPEN in this argument | OPEN |

## PROVED — Source and scope

**CORRECT, lines 9–22.** I read the definitions in Section 1 and the opening of Section 3 on printed page 3 of [Hassler and Treglown, version 2](https://arxiv.org/pdf/2506.17401). The question is whether \(f_{\max}(G)\le f_{\max}^{\star}(G)\) for every finite abelian group. Both use inclusion-maximality. Distinctness requires all three entries of \(x+y=z\) to be pairwise different. The paper preserves the direction, the quantifier and both rules. The family theorem answers the comparison for each fixed \(r\) and sufficiently large \(k\).

The earlier counterexample and exponential separation questions are indeed Questions 6.2 and 6.3. At \(r=0\), \(4P=(q-1)(q-3)/3\), which agrees with the stated ternary coefficient. For an elementary abelian 2-group, adjoining zero to an ordinary maximal set gives a bijection to distinct maximal sets. Zero participates in no distinct triple, and away from zero a repeated-entry triple is impossible in such a group. [Earlier paper, sharp ternary count and Section 6.3](https://arxiv.org/pdf/2108.04615)

The even-order inference uses the fixed positive loss in Theorem 1.2 and the exponent \((1/2+o(1))\mu(G)\) in Theorem 1.7. In the exceptional family \(C_2^a\oplus C_3\), the distinct exponent in base 2 is \((\log_2 3/3+o(1))\mu(G)\), with \(\log_2 3/3>1/2\). Also \(\mu(G)=|G|/2\) in even order, by an index-two coset and the disjoint-translate bound. Thus the stated strict comparison follows. [Balogh, Garcia, Liu and Yang, Theorems 1.2 and 1.7](https://arxiv.org/pdf/2509.19248)

## PROVED — Large ordinary sum-free sets

**CORRECT, lines 26–44.** Write \(q=3^k,\ m=7^r,\ n=qm,\ D=q/3\). A nonzero form has fibers of size \(D\). Two full cosets add onto their sum coset, proving the criterion
\[
f(i)+f(j)\ne f(i+j).
\]

For the doubling argument, let \(L\) stabilize \(X+X\). In the quotient the sumset has trivial stabilizer, so its size is at least \(2|\bar X|-1\). Indeed, a smaller size would give a nontrivial period by the cited proposition. Lifting gives \(|X+X|\ge 2|X+L|-|L|\). [Green and Ruzsa, Proposition 5.1](https://arxiv.org/pdf/math/0307142)

If \(A_0=\varnothing\), each nonzero doubling orbit has length three. One occupied fiber contributes at most \(q\). With two, one doubles into the other index, and a translate of the first fiber misses the second. With three, a fiber \(X\) of size \(>q/3\) has proper sumset stabilizer of index \(d\) divisible by three. It occupies at least \(d/3+1\) cosets. Thus
\[
|X+X|\ge |X+L|+(|X+L|-|L|)\ge |X|+q/3.
\]
The next density is at most \(2/3-|X|/q<1/3\). Any two indices in the cycle are consecutive in one direction, so at most one exceeds \(1/3\), and the total is at most one. Hence \(|A|\le(m-1)q/3\), also valid when \(m=1\).

Otherwise \(u\in A_0\) has order three. Two different points in a coset of \(\langle u\rangle\) have difference \(u\) in some order. Each fiber therefore has size at most \(D\), and the strict global deficit bound gives every fiber size \(>0.97D\).

**CORRECT, lines 46–57.** With \(\alpha=|A_0|/q\), Fourier inversion and Parseval give the two displayed identities. The weighted mean of the nontrivial real coefficients is \(-\alpha^2/(1-\alpha)\). For the kernel \(K\) of a character at or below that mean,
\[
\frac{|A_0\cap K|}{q}\le
\frac{\alpha(1-3\alpha)}{3(1-\alpha)}<0.01,
\]
since \(1-3\alpha<0.03\) and \(\alpha/(1-\alpha)\le1/2\). A point there bounds both remaining parts by \(q/9\), giving total density at most \(0.01+2/9<1/3-0.01\).

Shift the other two parts by opposite representatives into \(K\). Since the representatives have order three, \(X+X\) misses \(Y\) and conversely. If both parts occur, reflection about a forbidden sum bounds each by \(|K|/2\). Their sum exceeds \(0.97|K|\), so each exceeds \(0.47|K|\). The proper period of \(X+X\) has size at most \(|K|/3\), and
\[
2(0.47)-1/3>1-0.47.
\]
This contradicts disjointness from \(Y\). Thus \(A_0\) has a single label, normalized to 1. If two labels occur in another fiber, their difference is \(\pm1\). Fixing a point in one excludes a translate of \(A_0\) or \(-A_0\) from the other. Even three parts of size \(<0.03D\) cannot reach \(0.97D\). Finally, two parts larger than \(D/2\) fill their sum coset by intersection with each reflected translate. This works also when the summands come from the same fiber.

**CORRECT, lines 59–61.** With \(f(0)=1\), nonzero labels preserve their sign under doubling whenever the next label is nonzero. A negative label in a zero-free function forces label \(-1\) at \(h,2h,4h\). The sums \(2h+4h=-h\) and \(h+(-h)=0\) exclude both possible signs at \(-h\).

If \(f(h)=0\), the cycle forces \(f(2h)=f(4h)=a\ne0\). The equation \(h+(-h)=0\) excludes \(f(-h)=1\). Assuming \(f(-h)=-1\), the equation \((-h)+2h=h\) forces \(a=-1\). At \(-2h\), doubling \(-h\) excludes 1 and \(h+4h\) excludes \(-1\). At \(-4h\), doubling \(-2h\) excludes 0 and \(h+2h\) excludes \(-1\). Then \(f(2h)+f(-4h)=0=f(-2h)\), a contradiction. This argument applies on each cyclic subgroup generated by a nonzero \(h\), in every rank.

## PROVED — Containers and graph estimate

**CORRECT, lines 65–67 and 75.** The cited lemma covers distinct sum-free sets by at most \(2^{\delta n}\) containers, each with an ordinary sum-free part and at most \(\delta n\) additional elements. This includes every ordinary set. Enlarging the base from \(A\) to a template containing it leaves the outside part inside the original exceptional set. At most \(2^{\delta n}\) outside choices per container suffice. [Hassler and Treglown, Lemma 4.1](https://arxiv.org/pdf/2506.17401)

For a legal outside part \(S\), an obstruction must meet \(S\) since the base is ordinary sum-free. An obstruction with one different base point deletes that vertex. Two different base points give an edge. Consequently an extension of the independent set by one surviving vertex would extend the original set, proving maximal independence. For bounded \(S\), the deleted vertices lie among sums, differences and halves of seeds, with zero covered by the ordinary rule if necessary. Doubling is bijective. For small bases the bound is
\[
2^{2\delta n}3^{(n/3-q/100)/3}.
\]

**CORRECT, lines 69–73.** Write \(t(F)\) for the deletion number in the paper. For every vertex set \(U\),
\[
t(F-U)\ge t(F)-|U|,
\]
by adjoining \(U\) to a deletion set of the residual graph. Maximal independent sets omitting \(v\) stay maximal in \(F-v\). Those containing it restrict injectively to maximal independent sets in \(F-N[v]\). Hence the inductive factor for degree \(d\ge3\) is at most \(w+w^{d+1}\le w+w^4\). At \(\gamma=0\) this is \(4/(3\sqrt[3]3)<1\), leaving room for positive \(\gamma\).

For paths the first six counts are \(1,1,2,2,3,4\), by conditioning on the first vertex or its neighbor. For \(a=1.43\), \(a^{-2}+a^{-3}<1\), and the bounds \(p_j\le a^j\) and \(p_j\le0.9a^j\) for \(j\ge3\) follow with the indicated starting values. Cycles of lengths four and five have 2 and 5 maximal independent sets. For \(j\ge6\), the bound follows from \(0.9(a^{-1}+a^{-3})<1\). Multiplying over components and deleting all nontriangle components proves the estimate for \(1/w\ge a\).

A degree-at-least-three vertex in the specified subgraph requires a deletion in its subgraph closed neighborhood. Each deletion covers at most \(\Delta+1\) such vertices. In the bounded-degree case each newly isolated triangle touches a deleted vertex, so at most \(3\Delta t\) surviving vertices can be in such triangles. The example with one extra vertex works because of the \(3^j\) choices exactly \(2^j\) leave it undominated.

## PROVED — Classification of the leading links

**CORRECT, lines 79–89.** For two distinct surviving vertices the three possibilities are \(y=x+s,\ y=x-s,\ y=s-x\). A seed cannot equal a base vertex. Once fixed points are removed, the triples have three different entries. The label at index \(i\) of a seed is one of the two values \(f(i)\pm f(0)\). Accordingly the difference of the labels at \(i\) and 0 is the seed label or its negative, giving a translation between those fibers. For index 0 the same argument gives a within-fiber translation or a translation between the only relevant labels as prescribed by the condition. In particular, if \(i=0\) and the seed label is \(-f(0)\), the asserted translation between fibers 0 and 0 would require label zero. This deserves a separate check.

In fact, **for \(i=0\) and seed label \(-f(0)\), the translation assertion in line 85 fails**. For the constant template \(\lambda=1\), a seed of label \(-1\) translates the base to labels 0 and \(-1\). Neither translation is active. The active map is \(x\mapsto s-x\), a reflection of the base.

This corrects the verdict on the translation step above. **WRONG, line 85. GAP, lines 87 and 91 as written.** The following repair covers both uses and proves the same classification.

For a seed with index \(i\) and label \(a\), if \(a=f(i)-f(0)\), translation by \(s\) takes fiber 0 to fiber \(i\). If \(a=f(i)+f(0)\), reflection \(s-x\) takes fiber 0 to fiber \(i\). Thus every nonzero seed gives a nonidentity **map** on fiber 0. Distinct translations of this type disagree everywhere, distinct reflections disagree everywhere, and a translation and reflection agree at most once. This works for \(i=0\) too. Four distinct maps suffice in line 87. Discard their fixed points and pairwise collisions, at most ten additional source points. With \(d<D/20\) deletions at least \(D-5d-10\) sources retain degree at least four in a subgraph of maximum degree eight. With \(d\ge D/20\) the vertex count already saves exponentially. In line 91 a reflection cannot coincide as a map with either of the two translations once \(D>1\). Thus the corrected map argument excludes all other nonzero seeds there.

**CORRECT, lines 89–95 with that repair.** With at most \(6m\) seeds, there are at most \(18m\) maps per fiber. Boundedly many vertex deletions, preimages of deletions, fixed points and pairwise coincidences account for all degree exceptions. A fiber with map count different from two gives \(D-O_m(1)\) exceptional-to-triangle vertices. If there is a nonzero kernel seed of index zero, its two translations are present everywhere. Opposite zero labels activate a third map by reflection. Constant labels exclude all reflections from the line since \(0-1=-1\ne1\).

Without that kernel seed, every within-fiber edge is a reflection. A three-reflection composition is \(x\mapsto u-x\) and has at most one fixed point per ordered map choice. For a triangle with two vertices in one fiber and the third in another, the two maps from the third vertex have distinct inverse maps back, in addition to the internal reflection. For a triangle in three fibers, each fiber determines its two partners away from the bounded exceptional set. Hence those index triples are disjoint or equal. Since \(7^r\equiv1\pmod3\), some fiber remains uncovered apart from \(O_m(1)\) points. This yields the required linear deletion number for fixed \(m\), including \(m=1\).

All losses are exponential with a positive rate for fixed \(m\), since \(D=n/(3m)\). Taking \(\delta\) small absorbs \(2^{2\delta n}\) and the polynomial template count.

## PROVED — Maximality, multiplicity and the theorem after repair

**CORRECT, lines 99–110.** On \(L=\{0,s,-s\}\), zero and the pair \(\{s,-s\}\) are forbidden ordinarily. For the distinct rule the only forbidden support in \(L\) is \(L\) itself. A triple with two line points and one template point is impossible by projection. The seeds listed in lines 101–102 are therefore exhaustive in the surviving case. Each triangle contributes one vertex. Normalizing the label to 1 specifies the form uniquely, and each kernel contains \((q/3-1)/2\) lines. This gives \(2P\) template-line pairs.

For an outside point \(t\) of label zero off \(L\), \(x,x+t\) are in different triangles. For label \(-1\), \(x,t-x\) are in different triangles unless \(2x\in t+L\), excluding at most three \(x\). Each triangle appears at most six times across the two coordinates, so each retained pair eliminates at most twelve candidates. The failure probability for one \(t\) is at most
\[
(8/9)^{(n/3-3)/12}.
\]
The union bound over at most \(n\) points is exponentially small.

Two different normalized forms are independent or opposite. Corresponding templates intersect in \(n/9\) or are disjoint. At least \(2n/27\) triangles meet the difference, each with independent success probability at least \(1/3\). A second representation requires at most two successes. For \(h\ge 2n/27\) the probability is bounded by
\[
\sum_{j=0}^2\binom hj(1/3)^j(2/3)^{h-j}.
\]
The union over at most \(q-1\) forms preserves exponential decay. For the same template the outside part recovers its line and seed. Counting the main constructions once, and absorbing polynomial factors into a smaller positive rate, gives
\[
f_{\max}=4P\,3^{n/9}+O_r(3^{n/9-c_rn}),\qquad
f_{\max}^{\star}=6P\,3^{n/9}+O_r(3^{n/9-c_rn}).
\]
This proves the limiting ratio and strict comparison with the stated quantifiers. The missing reflection case in line 85 is repairable without changing either formula.

**WRONG if read literally, line 133.** Replace “Both counts use only constant templates” with “Only constant templates contribute to the two leading terms.” For example take \(H=C_7\) and \(f=(1,1,1,0,0,2,2)\) in index order. For each \(i=0,\ldots,6\), the sums \(f(j)+f(i-j)\) range respectively over
\[
\{0,2\},\ \{0,2\},\ \{0,2\},\ \{1,2\},\
\{1,2\},\ \{0,1\},\ \{0,1\}.
\]
Equivalently one can check the inequality directly for all \(i,j\). For any missing point in fiber \(i\), its label is \(f(i)\pm1\). Adding or subtracting an appropriate point of the zero-index fiber supplies an ordinary obstruction. For a nonzero missing point the two base points are different, and for zero the opposite zero-label fibers supply distinct inverses. Thus this nonconstant template is maximal under both rules. It has \(n/3\) points, so for large \(k\) it cannot equal a transversal with at most two additional points.

## COMPUTED — Enumeration and finite examples

**CORRECT, lines 114–116, `programs/count.cpp:16–69,76–117`.** I wrote a separate binary include/exclude search. For every ordered pair I formed the support \(\{x,y,x+y\}\), discarding supports of size below three in distinct mode. I maintained selected, available and blocked masks. An excluded vertex needs an obstruction whose remaining vertices are still selected or available. If it has no such witness the branch can be discarded. Selecting a vertex blocks precisely the remaining points completing a support with selected vertices. At an exhausted leaf all omitted vertices must be blocked. Every maximal set follows exactly one branch because its excluded vertices retain their witnesses throughout. I also used direct subset enumeration through order 15.

My initial group generator allowed redundant decompositions. I corrected it to require the previous invariant factor to divide the next and compared by invariant factors. The resulting 68 rows agreed with the saved table. The totals were 134,795 and 731,571, with equality at orders \(1,2,4,8,16,32\) for the elementary abelian 2-groups alone.

In \(C_3\), zero is ordinarily forbidden and the two nonzero elements double to each other. The ordinary maximal sets are \(\{1\},\{2\}\). The only distinct support is \(\{0,1,2\}\), so the maximal sets are \(\{0,1\},\{0,2\},\{1,2\}\). In \(C_4\), the ordinary forbidden singleton is zero and the nonzero forbidden pairs are \(\{1,2\},\{2,3\}\). This gives \(\{2\},\{1,3\}\). The distinct supports are \(\{0,1,3\},\{1,2,3\}\). Omitting 1 or 3 gives the two maximal triples, and keeping both forces the pair \(\{1,3\}\).

**CORRECT, line 118, label and link checks, `programs/links.py:38–83`.** I tested the function inequality on all \(3^7\) words, then computed forbidden extensions directly from addition, subtraction and, in ordinary mode, halves. The seven normalized words I obtained were `1012120`, `1021210`, `1102102`, `1110022`, `1111111`, `1201201`, `1220011`. Negation gives the other seven. Each template has 42 outside vertices, giving \(14(1+42+\binom{42}{2})=12,656\) candidates per rule before filtering. For a constant template and kernel line \(\{0,s,-s\}\), the passing ordinary seeds are the two nonzero singletons. The distinct seeds are those two singletons and the three pairs in the line. There are two constant templates. This gives four and ten, with four distinct singletons extendible by zero. No nonconstant template passed.

**CORRECT for the first two groups, `output/links.txt:9–13`.** I generated the cosets of each line, selected one point per coset, checked legality and all outside extensions, and stored the successful sets as sorted tuples.

| \((k,r)\) | Rule | Trials | Maximal representations | Different maximal sets |
|---|---|---:|---:|---:|
| \((2,0)\) | Ordinary | 48 | 0 | 0 |
| \((2,0)\) | Distinct | 72 | 0 | 0 |
| \((3,0)\) | Ordinary | 5,616 | 1,872 | 468 |
| \((3,0)\) | Distinct | 8,424 | 1,872 | 468 |

## PROVED and COMPUTED — Failure of the order-63 table

**WRONG, `paper.md:118`, `output/links.txt:14–15`.** The displayed rows give 3,744 and 4,656 maximal representations, followed by 3,720 and 4,632 different maximal sets. My first full-group run returned those same rows. A second check exposed a contradiction, so I discarded that agreement as verification.

Fix a form and choose coordinates with template \((1,y,i)\), kernel line \(\{(0,y,0)\}\), and \(i\in C_7\). A transversal consists of \((1,f(i),i)\) for a word \(f:C_7\to\mathbb F_3\). Write the seed coordinates as \(S\subseteq\mathbb F_3\). The tests below are necessary and sufficient.

1. For each \(t\ne0\) the differences \(f(i+t)-f(i)\) must fill \(\mathbb F_3\). These block exactly the missing points of projection zero with index \(t\). The seed already blocks the remainder of its line.
2. At index \(2i\) and projection \(-1\), the forbidden coordinates are \(f(i-j)+f(i+j)\) and \(s-f(i)\) for \(s\in S\). Use \(j=1,2,3\) for distinct triples. Ordinary triples also use \(j=0\), and the possible half of the selected point at index \(i\) gives the same coordinate \(-f(i)\). No other support involving the new point is possible by projection.
3. The points of projection 1 are blocked by the line translations.

Thus shifting the argument of the word preserves maximality. A constant word fails the first test. Every successful word therefore lies in an orbit of size seven under shifts. **Both counts before deduplication must be divisible by seven.** The displayed remainders are 6 and 1.

For the exact recheck I normalized \(f(0)=0\) by subtracting a constant. For an ordinary seed \(\{1\}\) or a distinct seed \(\{0,1\}\), the second test requires some \(j\in\{1,2,3\}\) with
\[
f(i-j)+f(i+j)+f(i)=2
\]
at every \(i\). For \(\{1,2\}\) the target is 0. Negation handles the other sign. I enumerated the \(3^6=729\) normalized words and grouped them by \(f(x)\mapsto f(ax+b)-f(b)\), \(a\ne0\). The passing representatives and normalized orbit sizes were as follows.

| Word | Orbit size | Target 2 | Target 0 |
|---|---:|:---:|:---:|
| `0000002` | 7 | yes | no |
| `0000212` | 21 | yes | no |
| `0000222` | 21 | yes | no |
| `0001221` | 21 | yes | yes |
| `0002022` | 14 | yes | no |
| `0002112` | 21 | no | yes |

The following reproduces the entire reduced check.

```python
from itertools import product
from collections import Counter

def canonical(f):
    return min(
        tuple((f[(a*i+b) % 7] - f[b]) % 3 for i in range(7))
        for a in range(1, 7) for b in range(7)
    )

def passes(f, target):
    for t in (1, 2, 3):
        if len({(f[(i+t) % 7] - f[i]) % 3 for i in range(7)}) < 3:
            return False
    for i in range(7):
        if not any((f[(i-j) % 7] + f[(i+j) % 7] + f[i]) % 3 == target
                   for j in (1, 2, 3)):
            return False
    return True

orbits = Counter(canonical((0,) + x) for x in product(range(3), repeat=6))
assert len(orbits) == 26 and sum(orbits.values()) == 729
for target in (2, 0):
    print(sum(w for f, w in orbits.items() if passes(f, target)))
```

The totals are 84 and 42. There are eight normalized forms, one line per form, three additive constants and two seed orientations for the first test. The second test has one unordered nonzero pair per form. This gives \(16\cdot3\cdot84=4,032\) ordinary and \(4,032+8\cdot3\cdot42=5,040\) distinct maximal representations.

For duplicates, a different template must contain at least six of the seven transversal points, since it can contain at most one point of the original kernel line. Opposite templates are disjoint. For independent forms, the intersection fixes one \(y\) value, so at least six word entries must agree. Only the single-exception orbit qualifies. The exception must be at index zero, since the new outside seed is entirely at index zero. For a seed containing zero, zero stays outside both templates. For the pair of nonzero seeds the single-exception orbit fails. For an ordinary singleton \(s\), or the pair \(\{0,s\}\), write the common value as \(c\). The exceptional value is \(c-s\). The second template is determined by the two ternary points \((1,c)\) and \((0,s)\). Its third point on that affine line is \((2,-c-s)\). The exceptional point \((1,c-s)\) lies in its kernel, since it is the difference of the first two points. Thus exchanging the exceptional point and \(s\) gives a second representation. There is exactly one alternative, because the six common points and \(s\) determine the other template. The \(8\cdot2\cdot3=48\) such representations per rule form 24 pairs.

| Rule | Trials | Maximal representations | Different maximal sets |
|---|---:|---:|---:|
| Ordinary | 34,992 | 4,032 | **4,008** |
| Distinct | 52,488 | 5,040 | **5,016** |

The exact correction is to regenerate the last two rows, check the divisibility invariant and update the sentence at line 118. The loop displayed in `programs/links.py:102–128` ranges over all forms, lines, transversals and seeds. I could not reconcile its displayed saved output with the orbit test.

## What failed and what I did not check

- **WRONG, line 85.** The claim that every nonzero seed gives a translation fails for the constant template \(\lambda=1\) and any seed of label \(-1\). The map from fiber zero is a reflection. The map argument above repairs lines 87 and 91. The main asymptotic formulas survive.
- **WRONG, line 118 and the last two construction rows.** The sevenfold symmetry and the reduced enumeration give the discrepancy above. The initial direct run and the reduced run disagreed. I did not establish the cause of that disagreement.
- **WRONG under an exact reading, line 133.** The constant-template restriction applies to the leading contributions. The nonconstant example above shows why the qualification matters.
- **OPEN.** I did not check the proofs of the cited container lemma or Kneser’s theorem, the historical search record, the manifest digests, or a full release-script run. I did not enumerate all maximal sets of order 63, test arbitrary larger seeds exhaustively, establish a threshold in \(k\), or resolve the universal comparison.
