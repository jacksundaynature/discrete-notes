# Independent referee report — Displayed trees one reticulation beyond switching saturation, earlier draft

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-248](../papers/displayed-trees-beyond-saturation/paper.md) in a separate session of the same kind of system as the author. The reviewer reproduced the six searches and found that the driver skipped the extreme assignments. A further separate OpenAI Codex session verified the repaired driver and found a false two-mark bound in §6.1. That session supplied the replacement in §§6.1–6.2. A further separate session checked the replacement and found it correct. The full revision was not reviewed again. The reviewer’s own verification programs are not included. A title is added above the original verdict. Operator names use mathop with roman letters where present. This editorial note and a final newline are added. Progress lines are dropped and local paths and request numbers are neutralized where present. Line references and verdicts refer to the text reviewed. SHA-256 of the original report: `571fdc6894c2bb1950c1f2afcc4c9bdcc4c6d10fa3ee8dbdc3ba1571ea346335`.

CORRECT

**PROVED — Theorems 1–3.** The mathematical results in `paper.md`, lines 22–43, are correct with the stated finite computations. I found one **WRONG** reproducibility claim in `README.md`, lines 16 and 19. The normal check script omits `extremes.py`. I ran that program separately and reproduced its saved output. The omission does not affect the proofs.

## Results

**COMPUTED — Theorem 1, lines 22–33.** The exact maxima and losses are as follows. I independently reproduced the six searches used for the small upper bounds, the six witness distributions, and the host counts used for the last two rows.

| Leaves \(n\) | Reticulations \(r\) | Maximum | Loss from \(2^r\) |
|---:|---:|---:|---:|
| 7 | 8 | 244 | 12 |
| 8 | 9 | 501 | 11 |
| 9 | 10 | 1,014 | 10 |
| 10 | 11 | 2,038 | 10 |
| 11 | 12 | 4,086 | 10 |
| 12 | 13 | 8,182 | 10 |
| 18 | 20 | 1,048,446 | 130 |
| 24 | 27 | 134,201,088 | 16,640 |

**PROVED — Theorem 2, lines 35–39.** For every \(q\ge2\),
\[
M(6q+6)=2^{7q+6}-130\cdot128^{q-2}.
\]

**PROVED — Theorem 3, lines 41–43 and 149–193.** For \(n=6q+1+s\), \(0\le s\le5\), put \(K=12-2s\) and \(r=n+q\). The finite maximum in §5 equals \(M(n)/2^r\) whenever
\[
q\ge 2K-1+\left\lceil\frac{K-1}{6}\right\rceil.
\]
Consequently \(M(n+6)=128M(n)\) for every \(n\ge151\). The bounds of 12 diagram vertices and 78 binary choices hold.

**OPEN — Lines 43 and 326.** The five constants for \(K>2\) and the remaining sizes outside these results are unevaluated in this report. The introductory claims and closing summary respect that scope.

## Referee findings and proofs

Line numbers below refer to `paper.md` unless another file is named.

### 1. Source, conventions and question — CORRECT, PROVED

**Lines 9–20, 316 and 320–322.** I read the v2 source, including its definitions, template obstruction, saturation threshold, general-network results, witness and closing question. The quantity in §8, p. 29 is exactly the general-network maximum with **exactly** \(R_*(n)+1\) reticulations. The paper correctly permits invisible reticulations and triangles, counts full-leaf rooted unordered labelled trees, and suppresses a unary root. The threshold follows from Theorem 3.3 and Corollary 7.1. Theorem 7.4 gives strict separation for \(n\ge7\). Table 2 and Figure 9 report 231 for a specific witness. I independently recovered 231 by switching the upper caterpillar in order \(z,1,2,3,4,5,6,7,z\) with lower order \(3,2,1,6,5,4,7\). [Source v2, §§2–3 and 7–8](https://arxiv.org/pdf/2612.00047v2)

The second reference concerns the complexity of counting outputs of a given tree-child network. Its abstract supports the distinction drawn on line 318. [Abstract of reference 2](https://arxiv.org/abs/2612.19452)

### 2. Components and losses — CORRECT, PROVED with the four-pair computation

**Lines 47–56.** If a reticulation has a reticulation child, selecting the child's other parent makes the incoming choice of the first reticulation irrelevant. This gives \(2^{r-2}\) disjoint coincident pairs. Below loss fraction \(1/4\), deletion of the reticulations therefore leaves \(r+1\) tree components. At most \(n\) contain a labelled leaf. The first reticulation in a topological order has both parents in the root component. Every internal mark consumes two incidences and every external reticulation contributes one incidence to each of two distinct components. Thus
\[
e\ge q+1,\qquad \sum_v a_v=2\kappa,\qquad
\sum_v(2j_v+a_v)=2r=14(q+1)-K.
\]
Opening each incoming arc into a port and then making the switching choices recovers the original reduction. The retained component graph has exactly one incoming connection per nonroot component, so grafts at retained ports are disjoint.

**Lines 58–64.** For fixed choices outside the \(j\) internal marks, identical reduced formal trees remain identical after substitution and pruning. A component has \(a\) distinct incident external bits. For each particular selected subset of size \(i\), there are \(2^{r-j-a}\) choices of the other bits. The bound
\[
L\ge 2^{r-j-a}\sum_i\binom ai l_i
\]
follows by summing the losses within the disjoint blocks. This argument needs a uniform lower bound \(l_i\) over subsets of that size, which all uses supply.

**Lines 66–74 and 275–279.** The bounds for one through three labels follow by counting trees. My four-pair enumeration gave 11,550 templates, maximum 11, attained 75 times, including templates with equal-label cherries.

For completeness, if one root side has exclusive labels, route all split labels away from it. Its nonempty fully repeated restriction has fewer labels and loses at least one choice by induction. At five labels, two to four exclusive labels already lose at least two by the smaller bounds. A variable choice on the opposite side also duplicates the loss. In the remaining case of one exclusive and four split labels, send one split label to join the exclusive label. Its two possible positions relative to that single retained label give the same two-leaf tree. This is a second block.

With no exclusive labels, both arms are ordinary trees. A pure choice can be reproduced by a mixed choice when a root child clade agrees in both restrictions. For two through five labels each pure tree has such a child of size at most two. At five this costs two choices even if the pure trees agree, since then the common output has at least the two pure representatives and one mixed representative. At six, only two \(3+3\) splits remain. Equal splits give complementary agreeing triples by taking two from one part and one from the other. Unequal splits have intersection sizes \(2,2,1,1\) after orienting the sides. The union of the two size-two cells gives the same balanced quartet in both trees, and its complementary pair agrees. Exchanging the two parts therefore gives a collision. The same reasoning excludes an exclusive label or a root child of size at most two in an injective seven-pair template. This proves the stated local bounds and the \(3+4\) condition.

**Lines 76–80.** An empty unmarked component has an incoming reticulation since the root has an internal mark. If all incidences point away, either incoming choice gives the same tree. Two such events are incompatible when they share a bit and independent otherwise. For their union, a fibre of size \(f\ge2\) contributes \(f-1\ge f/2\) losses. This proves the union bound even when several components disappear in one switching.

### 3. Small fractional loss and the equality structure — CORRECT, PROVED

**Lines 84–104.** In units of \(2^{-20}\), degree nine costs \(1024>780\). At \(a=14-2j\), the six marked costs are respectively
\[
1664,\ 3328,\ 2560,\ 5120,\ 4096,\ 4096.
\]
The first two use the zero- and one-incidence blocks. Their dependence on \(a\) is proportional to \((a+1)2^{-a}\), which cannot decrease when \(a\) decreases. The remaining bounds use \(2^{-a}\). This proves the incidence budget, including the strict exclusion of equality for \(j<7\).

For the truncation argument, if fewer than \(K+1\) positive deficits exist, the omitted terms are nonpositive. If at least \(K+1\) exist, their selected sum is already at least \(K+1\). Thus the selected sum is at least \(K\). For integer \(d\), \(2^d-2d\) vanishes at 1 and 2 and is at least one elsewhere, including \(d\le0\). Outside the claimed structure the selected powers therefore sum to at least \(2K+1\). At most 13 probabilities, each at most \(1/1024\), enter the union bound. In units of \(2^{-20}\) the resulting lower bound is
\[
32(2K+1)\frac{2035}{2048}.
\]
Its excess over \(65K\) decreases with \(K\) and is still \(30560/2048>0\) at \(K=12\). At \(K=2\) the bound is \(325600/2048>147\). Exact exhaustion of the incidence budget forces \(e=q+1\), one leaf per nonempty component, no incidences or marks there, and the asserted empty-component types.

**Lines 106–113.** At \(K=2\) a single degree-12 bare component would have no possible external partner. Two degree-13 components must share every external choice. An external child cannot be either parent component. Both attachments therefore come from internal marks, and an external child cannot reach either parent by acyclicity. There are \(q-1\) seven-pair hosts. On each of \(8190\) mixed assignments they give at most \(128^{q-1}\) outputs, and each extreme loses one port at its host, giving at most \(63\cdot128^{q-2}\). Summing proves the claimed upper bound. This remains valid for \(q=2\), when both attachments use the same host.

### 4. Attainment at multiples of six — CORRECT, PROVED and COMPUTED

**Lines 117–145.** I restricted the two arms of \(P\) independently to every subset. The agreement sets of size at least three were
\[
abe,abf,abg,aef,aeg,afg,bef,beg,bfg,ceg,dfg,abef,abeg,abfg.
\]
These agree with lines 124–128. The full count was 128, deletion of \(g\) gave 63, and deletion of \(b\) gave 62. A mixed output determines its bipartition up to exchange, and that exchange requires agreement on both parts. A pure output requires agreement on one of its root child clades to collide with a mixed output. The listed sets give precisely the tests on line 130.

Each successive expansion of \(a\) can be decoded by removing the new label. For an old mixed assignment the two placements change the root split. For an old pure assignment they give a cherry with \(a\) or a singleton root side, which are distinct. I also counted all \(8192\) extended assignments directly.

For \(W\) the counts on the full set, deleting \(f\), and deleting \(g\) were \(128,63,63\). At 18 leaves the five private labels and thirteen shared labels give 18 leaves. The seven host marks and thirteen terminal choices give 20 reticulations. Restriction to the shared labels recovers the assignment, including either pure assignment. Contraction then recovers the reduced host output. Thus the count is
\[
8190\cdot128+2\cdot63=1,048,446.
\]
The alternative example on line 145 gave deletion sizes 62 and 63, with intersection 16 and union 109 after identifying the placeholders. Restoring the distinct pure clades gives \(62+63=125\).

**Line 147.** Substituting \(P\) at an ordinary leaf creates a fixed clade on seven fresh labels. Restriction reads the new factor, and contraction reads the old one. The resulting increments are six leaves and seven reticulations. Multiplication by 128 preserves the relative loss \(130/2^{20}\), so §3 applies at every subsequent size. This proves Theorem 2 and the last two rows of Theorem 1.

### 5. Eventual finite maximum — CORRECT, PROVED

**Lines 151–180.** Write the paper's diagram parameters as \(t,h,\kappa\), with \(p=q+1-t\) hosts and \(c=63/128\). Each deficit is one or two, so \(t\le K\) and \(2\kappa=14t-K\le156\). Every acyclic diagram has a source, hence \(1\le h\le t\). At the advertised threshold
\[
p-h=q+1-t-h\ge\left\lceil(K-1)/6\right\rceil\ge1.
\]
A chain of \(p-h\) hosts has \(6(p-h)+1\ge h\) spare ports. The \(h\) terminal hosts each use six private leaves and one diagram attachment. Counting terminal pairs and unfilled positions gives
\[
7p+\kappa=r,\qquad 6p+1-h+\kappa-(t-h)=n.
\]
All paired occurrences lie in distinct diagram vertices, and dependencies are acyclic, so this realizes a simple network.

Any strict ancestor of a terminal host's output contains another fixed leaf, because the sibling position on the chain has a fixed descendant. Thus the maximal clade specified on line 172 identifies each terminal output, including a deleted attachment. Restriction to the diagram labels there recovers the tuple entry. Contracting nonempty entries recovers the local host outputs and then the chain outputs. Each distinct tuple \(F\) gives exactly \(128^p c^{b(F)}\) trees. Pairing \(K\) vertices in independent copies of the extended two-arm construction gives normalized count \((1-130/2^{20})^{K/2}\ge1-Kx\). Hence the equality structure applies to an optimizer.

**Lines 182–193.** The potentially delicate case is a host below an external reticulation whose descendants contain further attachments. Replacing that host by a fresh formal leaf and keeping its tree as a separate forest root preserves evaluation by reverse topological substitution. For a fixed tuple and fixed internal choices this substitution is deterministic.

If some host vanished, choose a vanishing host with no vanishing host below it. All seven children would then be vanishing bare vertices with internal incoming arcs. Among \(d\) vanishing bare vertices at least \(12d-\kappa\) incidences are selected. Each selected incidence there must enter another vanishing bare vertex. A vertex receives at most one selected incoming incidence, and seven are already entered internally. Thus
\[
12d-\kappa\le d-7,\qquad \kappa\ge11d+7\ge84,
\]
contradicting \(\kappa\le78\). In particular no formal leaf representing a host vanishes. This makes the number of lost host ports exactly the number of empty tuple entries, even for nested attachments.

For \(k=0,\ldots,6\), the numerators \(128,63,30,11,3,1,1\) divided by 128 are at most \((63/128)^k\), as follows by integer multiplication. Multiplying these local bounds and summing over distinct tuples gives the matching upper bound. The six starting sizes for \(K=2,4,6,8,10,12\) are \(30,53,76,105,128,151\). Increasing \(n\) by six preserves \(K\) and adds seven reticulations. The recurrence follows.

### 6. Reduction of the first six sizes — CORRECT, PROVED with finite tests

**Lines 197–209.** The integer improvement budgets are \(11,10,9,9,9,9\). Disappearance gives \(a\ge n-3\) for a bare component. For one internal mark the bound at \(a=n-1\) is \(2n>11\), so \(a=\kappa=n\). For two marks the bound is at least \(3n\). Three marks require \(a\ge n-3\). Two marked empty components are impossible because either one mark exhausts the internal budget or the smaller count \(j=3,4,5,6\) gives at least \(5\cdot8,5\cdot16,2\cdot32,1\cdot64\) losses respectively.

Three bare components give at least \(3\cdot2^{n/3}(1-3/32)>11\), already at \(n=7\). With two bare and one marked empty component, the one- and three-mark cases exceed the incidence budget since \(n>6\) and \(n>5\) respectively. Four or more force \(\kappa=n-3\), four marks and zero external incidences at that marked component, contradicting its local count. Thus exactly two components are empty. The remaining \(n\) components each contain one original leaf.

**Lines 211–217.** With a fixed leaf at the root, the two bare events are disjoint because their incident bit sets overlap. At one mark the root zero-incidence event is also disjoint from each, and convexity gives the stated lower bound. At two marks \(a\le2\) costs at least \(2^{7-1-2}=16\), while \(a\ge3\) forces \(b+d\le2n-5\), costing at least \(4+8\). For three or more, the sole exception to the same sum is \(J=j=3,\ b=d=n-2,\ a=0\). Each extreme has at most three outputs among eight choices. This loses ten.

At seven and eight leaves a collision of the four-port root template would persist for all \(2^{n-2}\) settings. The six injective templates each give at least two designated cherries. For each cherry the blocks underneath make a fully repeated template on five or six labels. After quotienting within the extreme blocks, the cherry representatives remain distinct because either projection uniquely restores the cherry by splitting its surviving label into the two designated labels. Mixed representatives are untouched. Each cherry therefore contributes an additional collision on disjoint representatives, raising the loss to at least twelve.

**Lines 221–227.** With an empty root \(A\) and bare component \(B\), \(J\le4\). Four marks force every external bit to touch \(B\) and at least one to touch \(A\), so the two costs of at least five and eight are disjoint. Three marks give
\[
5\,2^{n-2-a}+2^{n-b}\le11.
\]
Since \(a,b\le n-2\), dropping either by one costs at least \(10+4\) or \(5+8\). Thus every external choice is shared, and the model is \(T_{n-2}\).

For \(7\le m\le10\) the empty and full upper sets already cost five and four. Injectivity at each singleton forces all ordinary subtrees onto the two edges immediately below the core root by the site enumeration. If all ordinary leaves occupy one edge, the all-up restriction has at most three trees on the ordinary block and the two remaining marks, losing one more. Otherwise keep the larger group and both terminal marks on its arm, and choose the lower marker on the smaller arm. The smaller group has at most five labels. Varying just its routes gives a fully repeated template, hence a collision. The all-up representative may be chosen with that same lower-marker position, and the larger group stays up. This makes the collision additional to the two endpoint losses.

**Lines 229–240.** With one internal mark all \(n\) external choices touch the root. The zero- and one-retained blocks lose \(n+1\), disjoint from disappearance because the latter requires at least \(b\ge4\) ports retained above.

When the internal child is \(B\), routing all extra bits away from the root fixes the subtrees at the shared ports. Each has an original leaf, and their active descendants cannot overlap since a switching has unique incoming arcs. Contracting them gives \(D_b\). At \(n=7\) the resulting lower bounds on loss, including the other settings of the extra bits, are
\[
(32-15)+7=24,\quad(64-45)+3=22,\quad
(128-108)+1=21,\quad256-235=21.
\]
At \(n=b=8\) retaining two leaves on one side branch of the marker path makes the two marker positions coincide. If a leaf lies outside the markers' least common ancestor, retaining it and one other gives the same collision. Otherwise every path branch is a singleton and the path passes through the root. Sending just the neighbour of a marker below and choosing that marker reproduces the all-up tree. This last collision joins a new block to the already identified all-up block and adds one loss.

When the internal child has a fixed leaf, the incoming choice for \(B\) is external and excludes one possible shared port. If its second parent component differs from the internal child, acyclicity excludes another shared port at the reticulation entering that parent component. Only \(n=7,b=6\) with the second parent in the internal child needs the \(C_6\) test. The four placements on line 237 exhaust the two independent incoming bits, including an empty lower restriction.

### 7. Independent finite computations — CORRECT, COMPUTED

**Lines 242–312.** I wrote `verify.cpp` and `counts.py` in the working folder. My template generator starts with one leaf and inserts each successive symbol as a sibling of each possible subtree, including the whole tree. It sorts unordered children and removes duplicates. Deleting one occurrence of the last inserted symbol and suppressing its parent reverses the operation, proving coverage even for repeated symbols. I used anonymous upper slots and all labelled lower trees. The C++ output representation uses postfix four-bit tokens, with zero for a fork and positive leaf names, ordering children by minimum label. At most eight leaves require \(4(2\cdot8-1)=60\) bits. The lower restriction can be inserted into a precomputed hole because its minimum label and length are determined by its leaf subset. Complete words are compared for equality.

**Small templates, lines 275–279.** In increasing order of output count from 1 to 11, my four-pair frequencies were
\[
396,\ 1488,\ 2004,\ 1872,\ 1260,\ 1650,\ 939,\ 624,\ 990,\ 252,\ 75.
\]
The six injective fixed-leaf templates had designated cherry counts \(3,3,3,2,3,2\) in my enumeration. They are precisely the templates obtained by choosing two distinct outgroups for the two three-label arms and attaching the fixed leaf above one arm. Removing the fixed leaf recovers three unordered cores and the two successful sites in each. The other 165 cores have none.

**Pruning, lines 281–293.** For each proper upper subset the nonempty lower restriction can be contracted to the marker. Coincident upper restrictions yield coincident complete outputs within that block. Sending all future slots below preserves each earlier restriction. A collision with all slots present persists by deleting any subset, so a positive full-set charge at the last stage already forces at least \(2^m-1\) losses on proper subsets. Otherwise the full-set charge is zero. Four additional choices are lost when the marker vanishes. This proves the safety of the two budgets, including equality at the cutoff. I obtained the following surviving counts.

| Slots | Budget 7 | Budget 6 |
|---:|---:|---:|
| 0 | 168 | 132 |
| 1 | 228 | 87 |
| 2 | 240 | 63 |
| 3 | 288 | 156 |
| 4 | 708 | 378 |
| 5 | 1,734 | 942 |
| 6 | — | 2,328 |

**Paired searches, lines 295–310.** I inserted all reduced outputs into one set per pair across all ordinary subsets. A duplicate adds one irrevocable loss, so stopping once the loss exceeds the budget cannot remove a larger output count. The independent results were as follows.

| Model | Upper | Lower | Pairs | Maximum |
|---|---:|---:|---:|---:|
| \(D_5\) | 106 | 105 | 11,130 | 45 |
| \(D_6\) | 280 | 945 | 264,600 | 108 |
| \(C_6\) | 280 | 945 | 264,600 | 233 |
| \(D_7\) | 726 | 10,395 | 7,546,770 | 235 |
| \(T_5\) | 1,734 | 105 | 182,070 | 244 |
| \(T_6\) | 2,328 | 945 | 2,199,960 | 501 |

The supplied C++ program uses a different preorder code. Its \(6h-1\) bit length follows from \(h-1\) forks and \(h\) five-bit leaves. The maximum length is 47 bits. The table tests the entire code on address collisions. The early cutoff for the two three-marker models permits equality with the witness count, as required by the reported peak.

**Witnesses, lines 244–268.** The complete upper tree is \(((((p,z),q),U),(p,(q,z)))\), with \(z\) feeding \(V\), \(p,q\) feeding their own leaves, and each ordinary label feeding one terminal reticulation shared between \(U,V\). The base arms I used were

| \(m\) | \(U\) | \(V\) |
|---:|---|---|
| 5 | `(a(b(c(de))))` | `((((ab)c)d)e)` |
| 6 | `(a(b(c(d(ef)))))` | `(((ab)c)((de)f))` |
| 7 | `((((cf)e)g)((ab)d))` | `((((cg)b)e)((df)a))` |

For \(m=8,9,10\) I successively paired \(d\) above and \(a\) below with the new label \(h,i,j\), respectively. All repeated parents are distinct, and dependencies go from the upper tree to the lower tree or terminals and from the lower tree to terminals. These are simple acyclic binary networks with \(m+2\) leaves and \(m+3\) reticulations. Enumerating every subset routed below and all eight marker choices gave the following counts of output trees by fibre size.

| \(n\) | 1 | 2 | 3 | 4 | 5 |
|---:|---:|---:|---:|---:|---:|
| 7 | 238 | 2 | 3 | 0 | 1 |
| 8 | 495 | 3 | 2 | 0 | 1 |
| 9 | 1,008 | 3 | 2 | 1 | 0 |
| 10 | 2,032 | 3 | 2 | 1 | 0 |
| 11 | 4,080 | 3 | 2 | 1 | 0 |
| 12 | 8,176 | 3 | 2 | 1 | 0 |

The ordinary sums give the maxima, and the weighted sums give \(2^{n+1}\). Equal ordinary arms at \(m=5\) gave 197.

**Host controls, line 312.** I enumerated both first-arm shapes and all \(35\cdot3\cdot15\) second arms for each, then all unordered marked pairs for injective hosts. I recovered 10,080 marked cases, maximum deletion sum 126 in 208 cases and maximum identified union 109. With distinct surviving subtrees the extreme sets at 18 leaves had sizes \(63,63\) and empty intersection. For the nested host at 24 leaves their sizes were \(8064,8064\), again with empty intersection. Identifying the placeholders created four coincidences. One internal host has only seven spare positions, insufficient for twelve terminal hosts.

## What failed

**WRONG — COMPUTED, `README.md` lines 16 and 19, `run_checks.sh` lines 10–18.** The README says the driver will “regenerate all results sequentially and compare them byte for byte” and that “All calculations used in the report are included in the normal run.” The driver runs and compares only `witness`, `hosts`, `templates` and `pairs`. The manifest verifies the stored bytes of `extremes.py` and `extremes.txt`, but the script never executes that calculation. A run can therefore report success without testing the extreme-block comparisons on paper line 312.

The repair is to add the following command after the other Python runs and include `extremes` in the comparison loop.

```sh
python3 "$base/programs/extremes.py" > extremes.txt
```

```sh
for name in witness hosts templates pairs extremes
```

Refresh the driver’s manifest entry after editing. I verified the supplied manifest and ran all five programs separately in a working copy. All five regenerated outputs matched the saved files byte for byte. The mathematical claims on line 312 also passed the independent substitution tests.

## What I did not check

I did not enumerate unrestricted networks, evaluate the five larger diagram maxima, or formally verify the proofs. I checked the cited source statements and relevant arguments without rerunning the original source paper’s verification software or independently reproving its separation theorem. I did not audit the search history on line 318, the authorship or review-history declarations, or portability across every advertised compiler and Python version.
