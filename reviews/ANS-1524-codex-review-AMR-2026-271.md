# Independent referee report — Two forces in the two-player zero forcing game, an earlier draft

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-271](../papers/two-forces/paper.md) in a separate session of the same kind of system as the author. The reviewer found that the six rows sum to 111. The earlier draft counted 112 classes. Another separate OpenAI Codex session checked the corrected count and the complement argument. The full revision was not reviewed again. The reviewer’s own verification programs are not included. The heading is moved above the verdict or supplied where absent. The version reviewed is identified. The original verdict and line numbers refer to that text. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `7b875b3c91390f479fd4ad806221a996b8532b5588ba96e641799ffb900b3a85`.

WRONG

**PROVED — The error is in the class count, not the theorem.** In `paper.md:118`, “All 112 classes satisfy the proposed bound” should read **“All 111 classes satisfy the proposed bound.”** The six rows at lines 111–116 sum to \(1+2+5+11+26+66=111\). Including the zero-deletion class would give 112, but that class is \(K_{10}\), with \(Z_g=9>8\).

**PROVED — CORRECT.** All three sufficient conditions and the equality theorem at `paper.md:13–31` hold under the stated hypotheses. I found no gap in the proofs.

**COMPUTED — CORRECT.** I reproduced all six rows, including the full retained seed sets, and all the named examples, families and controls. The independent solver agreed on each of the 111 individual representatives. The supplied checker also passed on a working copy.

**OPEN.** The arguments leave the general case of Question 2 unresolved.

## PROVED — Source, rules and retention

**CORRECT — `paper.md:9–11, 33, 37–41, 120, 124`.** I read the cited version of Annor and Howerton. Question 2 on page 24 has the same connectivity, noncompleteness, order, minimum-degree hypothesis and inequality. Theorem 6 gives the ordinary zero forcing lower bound, and Theorem 19 gives equality for both bipartition sizes at least two. Example 4 and Remark 2 following Corollary 20 support the two tie-sensitive examples. Section 5.1 reports the order-nine check. [Annor and Howerton, *A Two-Player Zero Forcing Game*, v1](https://arxiv.org/pdf/2608.04579v1)

A source with a unique white neighbour keeps that neighbour as its target until someone colours it. Thus a seed blocks an opposing force exactly when it takes an opposing target. Own targets count as forces even when contested. With \(S=W\setminus(F\cup T)\), the nonblocking seeds are exactly \(S\). If \(S\ne\varnothing\), the legal targets are \(F\cup S\). Otherwise all whites are legal. The source’s separate case \(T=\varnothing\) gives the same answer because then \(F\cup S=W\). Each player’s turn count is fixed, so minimising that player’s seeds maximises that player’s forces. Keeping all ties and finally minimising the seed total gives exactly the stated recurrence. [Source, §§2, 2.1 and 5.1](https://arxiv.org/pdf/2608.04579v1#page=3)

**CORRECT — Lemma 1, `paper.md:43–47`.** Call the guaranteeing player \(Q\). Count forces from the lemma’s starting node, including the prefix already played when evaluating a descendant. At every strategy-reachable leaf \(Q\) has at least one force. Backwards, at a \(Q\)-node the prescribed child gives at least one in every retained outcome, so maximising preserves that lower bound. At the other player’s node every child has the property.

If no retained outcome has two forces in total, the starting set in \(Q\)-first order is therefore \(\{(1,0)\}\). At a \(Q\)-node with this set, the prescribed child has first coordinate at least one and at most the parent optimum one. All its retained pairs survive. At an opposing node the maximum second coordinate is zero, so all retained pairs of every child survive. The singleton consequently persists along the specified compatible completion, contradicting its total. This proves the required quantifier even when the compatible play uses replies that need not generally be optimal.

**CORRECT — Star example, `paper.md:49`.** In \(K_{1,5}\), the first three leaf choices \(1,2,3\) leave the centre \(c\) as a contested target. Bob can force it from 2. With two white leaves left, Alice can seed 4 and Bob can force 5 from \(c\). Alternatively, after Alice opens at 1, Bob must seed another leaf because a nonblocking leaf exists. Alice then forces \(c\). A leaf can force only the centre, and the centre can force a leaf only on Bob’s last turn. Hence Alice’s optimum is one force, and whenever she gets it Bob gets none. The retained seed set is \(\{(2,3)\}\).

**CORRECT — Lemma 2, `paper.md:51–53`.** While neither player has a force, all seeds are legal. Reserve the distinguished pair until a force appears, which happens with at least two whites left. Take an own force immediately if available. Otherwise seed a nontarget if possible. If all whites are opposing targets, taking one leaves at least one other target intact. The opponent can force next. From three or more whites this is before the last move. With exactly two whites the penultimate player moves now and can force directly if that player owns the distinguishing vertex.

## PROVED — Upper bounds and equality

**CORRECT — Last move and opening quantifiers, `paper.md:57–59`.** The penultimate player \(P\) owns exactly \(p=\lfloor n/2\rfloor\) vertices before the last move. If the last white misses \(u\in H\) owned by \(L\), its degree exceeds \(p\), so some neighbour belongs to \(L\). Otherwise \(u\) itself suffices. Both initial moves are unrestricted seeds by minimum degree.

For odd \(n\), the guaranteeing opener can allow arbitrary continuations after the opening, since ownership guarantees the last force. A distinguishing reply owned by \(P\) supplies a compatible earlier force. For even \(n\), a guaranteeing reply after **each** opening implies every retained outcome after each opening gives \(L\) a force. If the root bound fails, \(P\)’s maximum is zero, so every retained outcome of every opening survives. Lemma 1 at one favourable opening now contradicts failure. This handles the difference between guaranteeing a reply everywhere and requiring a compatible example only once.

**CORRECT — Condition 1, `paper.md:61–63`.** If deleting either of two distinct members of \(H\) leaves a clique, with both deletions having this property, every missing edge must contain both vertices. Noncompleteness leaves exactly their mutual edge missing. A third vertex is universal and its deletion preserves the missing edge. Thus one can choose \(u\in H\) avoiding a missing edge \(vy\). After \(u,v\) are coloured, \(v\) misses \(y\) and still has a white neighbour since at most one neighbour has been coloured. For odd order the weaker stated hypothesis supplies \(u\) directly. For even order two members of \(H\) also ensure a free reply to every opening. If \(\delta>p\), every vertex lies in \(H\).

**CORRECT — Condition 2, `paper.md:65–67`.** When \(b>p\), every nonneighbour of a smaller-side vertex is on that side and has degree at least \(b\). Otherwise both sides have size \(p\). A same-side reply sees any last white across the partition. If the last white is on the opening side, the opener and that white occupy two slots, so at least one of the \(p-1\) already coloured \(L\)-vertices is across the partition. For \(p\ge3\), the opening side can contain both endpoints of a missing edge and a distinct reply, leaving an opposite white and the missed endpoint.

For \(p=2\), name the sides \(\{v,y\},\{x,z\}\) with \(vy\) missing. The moves \(v,x,v\to z,x\to y\) are legal, including any contested force. Both first turns require seeds, so the resulting \((1,1)\) attains both individual lower bounds and survives at every ancestor.

**CORRECT — Equality lower bound, `paper.md:71`.** After the first force from \(v\), all remaining whites are in \(M=N_{\overline G}(v)\). In a clique component of \(\overline G\), \(M\) is independent in \(G\), and the only component vertex outside it is \(v\). In a complete bipartite component, \(M\) is the opposite part and induces a clique in \(G\), while the source part misses all of \(M\). Other components see all of \(M\) in \(G\). Thus every coloured source sees either zero or all remaining whites, including sources subsequently coloured inside \(M\). A second force requires exactly one white. Plays with no force also satisfy the lower bound.

**CORRECT — Equality upper bound and examples, `paper.md:73–79`.** A single complement component of either allowed type would disconnect \(G\). A component of size \(2,\ldots,n-2\) gives the required join. Otherwise noncompleteness forces sizes \(1,n-1\). A clique of size \(n-1\) gives a star, excluded by minimum degree. A complete bipartite component gives the universal vertex \(c\) and two exclusive cliques of sizes \(a,b\ge2\). For odd order deleting \(c\) preserves a missing edge.

For even order \(b\ge3\). If \(P\) opens away from \(c\), \(L\) takes \(c\). If \(P\) opens at \(c\), \(L\) takes an \(A\)-vertex. After move three, \(c\) sees \(n-3\ge3\) whites. A third-move \(B\)-vertex sees at least \(b-1\ge2\) whites there, and an \(A\)-vertex cannot target \(B\). Thus \(L\) can take a \(B\)-vertex on move four and guarantee the last force. Choosing move three in \(B\) leaves \(a-1\ge1\) and \(b-2\ge1\) whites in the respective cliques. The third-move vertex distinguishes them. The even-order argument applies. The multipartite and deleted-star examples follow by taking complements, with the star centre retaining degree \(n-1-r\ge2\).

**CORRECT — Local structure and strategy, `paper.md:83–99`.** A triangle through \(v\) would join two members of \(D\), and a common external neighbour would give a four-cycle through \(v\). Thus the \(d\) disjoint external groups have size at least \(d-1\), giving \(n\ge1+d^2\).

Until Alice’s first force she owns only \(v\) and members of \(D\). A Bob source targeting a white member of \(D\) must lie in \(R\) and have at least \(d-1\) other neighbours there, all Bob’s. This requires \(d\) Bob vertices including the source. Before Alice’s \(d\)-th turn Bob has at most \(d-1\), so her prescribed seeds are legal while at least two members of \(D\) remain white. If Bob leaves one first, she forces it. If Alice does, there are at least \((d-1)^2+1\) whites and Bob cannot force that member.

A blocking seed when Bob has no force requires every white to be an Alice target, so another survives. With \(1\le k\le d-2\) Bob vertices, each sees at most one Alice vertex and at most \(k-1\) other Bob vertices, hence at least \(d-k\ge2\) whites. With zero Bob vertices there is no Bob source. With \(k=d-1\), all Bob vertices are external because Alice has used \(d-1\) seeds in \(D\) and one member remains white. For \(d=2\) Bob’s sole external vertex has at least two white neighbours. For \(d\ge4\) the excess of whites over sources is at least \((d-1)(d-3)>0\).

For \(d=3\) in this last case, both Bob moves are external. His first touches at most one group. If his second touches Alice’s first chosen group, at least one of the other two is untouched and available. Otherwise her first group remains intact. Hence at least one of the five sources cannot force, leaving at most four targets among at least five whites. This preference is needed only on the branch where Alice is still seeding. Earlier available forces already settle the guarantee.

**CORRECT — Compatible completion, `paper.md:101`.** Colour \(d-1\) members of \(D\) consecutively after \(v\). Before the last such seed, \(v\) still has at least two white neighbours and every coloured member of \(D\) has its external group intact. For \(d=2\) no member was coloured before that seed. If Alice made the last seed, \(d\) is odd and at least three, so Bob can seed externally beside a coloured member without blocking the sole target of \(v\). Alice forces the remaining member \(y\). Each external group retains a white, and disjointness makes \(y\) distinguish its own group from another. Lemma 2 gives a further force and Lemma 1 gives retention.

## COMPUTED — Independent checks

**CORRECT — Recurrence and coverage, `paper.md:105–116`, `programs/check.cpp:28–166`.** I ran `run_checks.sh` on a copy in the working folder. All five digests passed and the generated output matched `output/check.txt`. The ternary key determines the turn, past costs translate each continuation by fixed coordinates, and the code updates the minimum over all child pairs. Degree filtering preserves every isomorphism, and the matching checks every earlier adjacency. Deleting one edge and transporting its endpoints under an isomorphism proves coverage by induction.

My independent `audit.cpp` used disjoint colour masks and retained **force** pairs encoded by bits \(8f_A+f_B\). For each legal child I shifted by 8 or 1 on an Alice or Bob force, united the masks, then retained the highest occupied mover coordinate. I converted to seeds only at the root. For missing graphs I enumerated connected components through six vertices by edge subsets and all permutations. The seven-vertex case is a tree with six edges, obtained by attaching a leaf to a six-vertex tree. I combined unordered multisets of components on at most ten vertices and filled unused places with isolates. A separate comparison against the supplied representatives found 111 distinct classes and 111 exact pair-set matches.

| Deleted edges | Classes | \(\{44\}\) | \(\{43,44\}\) | \(\{34\}\) | \(\{43\}\) | \(\{33\}\) |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1 | 1 | 0 | 0 | 0 | 0 |
| 2 | 2 | 2 | 0 | 0 | 0 | 0 |
| 3 | 5 | 4 | 1 | 0 | 0 | 0 |
| 4 | 11 | 7 | 3 | 1 | 0 | 0 |
| 5 | 26 | 10 | 6 | 6 | 4 | 0 |
| 6 | 66 | 17 | 11 | 16 | 21 | 1 |
| **Total** | **111** | **41** | **21** | **23** | **25** | **1** |

Here \(ab=(a,b)\) in Alice–Bob seed order. On vertices \(0,\ldots,9\), deleting \(01,12,23\) gave \(\{43,44\}\), deleting \(01,12,02\) gave \(\{44\}\), and deleting \(01,12,13,24,34,35\) gave the unique \(\{33\}\) class.

**CORRECT — Remaining computations, `paper.md:118–120`, `programs/check.cpp:161–225`.** I independently obtained the following results.

| Family | Range and count | Result |
|---|---|---|
| Complete tripartite | \(1\le a\le b\le c,\ 4\le a+b+c\le10\), 30 | \(n-2\) |
| Cliques sharing one vertex | \(3\le a\le b,\ a+b-1\le10\), 12 | \(n-2\) |
| Cliques joined by one edge | \(3\le a\le b,\ a+b\le10\), 9 | \(n-3\) |
| Petersen | Outer cycle, spokes and inner step-two cycle on five indices | \(\{(3,2)\}\) |
| \(K_n\) | \(4\le n\le10\) | \(n-1\) |
| \(K_{1,n-1}\) | \(n=4,6,8,10\) | \(\{(n/2-1,n/2)\}\) |
| \(K_5-e\) | One missing edge | \(\{(2,1),(2,2)\}\) |
| \(K_{2,4}\) | Standard and hostile ties | \(\{(2,2)\}\) and \(\{(3,2)\}\) |

For an additional check, I enumerated all labelled connected noncomplete graphs of minimum degree at least two on 4, 5 and 6 vertices. Of the respective 9, 252 and 12,057 graphs, all satisfied the bound. The complement hypothesis held for 9, 120 and 855 respectively, each giving equality.

## What failed

**WRONG — `paper.md:118`, “All 112 classes satisfy the proposed bound.”** The positive-deletion rows cover 111 classes. The missing graph with zero edges would add one class, but in \(K_{10}\) every coloured vertex sees every white vertex. Only the last move is a force, so the retained pair is \((5,4)\). Replace the sentence with “All 111 classes with one through six deleted edges satisfy the proposed bound.” The table, checker and expected output need no numerical change.

The first independent run misplaced later components by shifting only the column indices. I corrected the row offset and reran the enumeration. I also corrected the same-side adjacency test in the supplementary small-graph classifier before reporting the counts above. The sandbox rejected the requested scheduling-priority adjustment on the first run. The short sequential checks completed within the stated run limits.

## What I did not check

**OPEN — Scope of verification.** I did not rerun the source authors’ order-nine archive, exhaust all ten-vertex graphs, verify the search history at `paper.md:126`, or inspect subsequent literature. I did not formally verify the proofs or independently audit the source’s unrelated results.
