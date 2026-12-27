# Independent referee report — Game zero forcing on joins with at most eight nonuniversal vertices per factor, an earlier draft

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-273](../papers/zero-forcing-joins/paper.md) in a separate session of the same kind of system as the author. The reviewer found a gap in the proof that each factor admits a force. Another separate OpenAI Codex session checked the replacement proof, the continuation and replay arguments, the use of both ownership bits and the direct examples. The full revision was not reviewed again. The reviewer’s own verification programs are not included. The heading is moved above the verdict or supplied where absent. The version reviewed is identified. The original verdict and line numbers refer to that text. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `606d174d8a86e85c857e57c64819c3f80c2e8e54f85bd39fdbb3e9b8377e3cde`.

CORRECT

**PROVED and COMPUTED.** Both computer-assisted theorems follow from the stated rules and the finite checks. I independently reproduced the full enumeration, including the seven exceptional factors, and reran the release checks successfully. I found one proof detail worth making explicit in the universal-vertex calculation and one malformed citation. Neither changes a result.

**OPEN.** The argument leaves Question 1 for unrestricted connected factors unresolved. The report states this limitation correctly.

Line numbers below refer to `paper.md`, version 1, and to the named files in `programs/`.

## 1. Results and scope

| Claim | Verdict | Basis |
|---|---|---|
| Theorem 1, lines 9–17, 112–114 | **CORRECT** | **PROVED** reduction and **COMPUTED** finite inequalities for every required factor and core |
| Theorem 2 and the equality family, lines 19–25, 124–131 | **CORRECT** | **COMPUTED** full tables through layer 5 and **PROVED** propagation to every larger layer |
| Rules, score conversion and positive force count, lines 29–39 | **CORRECT** | **PROVED** from the source rules and set-valued induction |
| Lemmas 3 and 4, lines 43–67 | **CORRECT** | **PROVED** by first exhaustion and ordinary forcing replay |
| Lemmas 5 and 6, lines 71–83 | **CORRECT** | **PROVED** by the last-player bit and deterministic table recurrence |
| Enumeration, exceptional rows and implementation, lines 87–120 | **CORRECT** | **COMPUTED** independently, including both bit values in the continuation maxima |
| Odd stars and cycle powers, lines 135–145 | **CORRECT** | **PROVED** by explicit legal plays and individual force bounds |
| Reproduction and controls, lines 149–153 | **CORRECT** | **COMPUTED** by running the release and checking the stated examples |
| Comparisons with references [2] and [3], lines 17, 57, 158–159 | **OPEN** in this review | The linked commits were inaccessible. Neither theorem depends on those comparisons. |

## 2. Source and game definition

### CORRECT — PROVED — Lines 9–17, 29–37, 157

I read the rules, optimality convention, computational formulation, examples and Question 1 in the cited version of [*A Two-Player Zero Forcing Game*, v1, §§2–3 and 5.1–5.2](https://arxiv.org/pdf/2608.04579v1). Question 1 on page 24 has the stated direction, requires both factors to be connected, and imposes order at least three on **each**. The paper under review adds the restriction of at most eight nonuniversal vertices per factor. Its opening statement and conclusion preserve that restriction.

The source reports 3,037 unordered pairs of total order at most ten. The independently computed connected counts below give the same number. The contributions from smaller orders 3, 4 and 5 are respectively

\[
\begin{aligned}
&\binom{3}{2}+2(6+21+112+853)=1,987,\\
&\binom{7}{2}+6(21+112)=819,\\
&\binom{22}{2}=231.
\end{aligned}
\]

Their sum is 3,037. The repeated-factor terms use unordered pairs with repetition.

For the game rule, write \(W\) for the whites, \(F,T\) for the mover's and opponent's force targets, and \(S=W\setminus(F\cup T)\). A source with unique white neighbor \(v\) loses that force precisely when \(v\) is colored. The mover may always use an own force, including a contested one. The available seeds are \(W\setminus F\), and exactly \(S\) of them preserve every opponent force. Thus the legal set is \(F\cup S\) when \(S\ne\varnothing\), and \(W\) otherwise. If \(T=\varnothing\), the first expression already gives \(W\). This agrees with the source's separate \(T=\varnothing\) case.

For \(k\) remaining moves, the mover and opponent have \(\lceil k/2\rceil\) and \(\lfloor k/2\rfloor\) turns left. Past scores are fixed at the history in question. Subtracting future forces from these turn counts converts each player's maximization into the source's seed minimization. If a child has force pair \((b,a)\) in child-mover order, the parent candidate is \((a+e,b)\), where \(e\) indicates a force. Taking the union and retaining every maximum first coordinate therefore implements the source's recursion. At the root,

\[
f(X)=\max_{\text{retained }(a,b)}(a+b)=|V(X)|-Z_g(X).
\]

Vertex counts add under joins, so the requested inequality is equivalent to \(f(G\vee H)\le f(G)+f(H)\).

A retained pair can be traced to a legal child and a retained child pair, recursively down to termination. This proves the retained-suffix property. A legal play attaining both individual upper bounds survives backward induction because neither player can improve at any step along it with the prefix fixed. A positive future total also survives in the sense that some retained total stays positive. If the exhibited pair is discarded, the mover obtains a strictly larger nonnegative integer force count, hence at least one.

### CORRECT — PROVED — Lines 37–39

In a clique of order at least three the last mover has already played and forces the last vertex. In a connected nonclique reserve two nonadjacent vertices \(u,v\). While neither player has a force, every seed is legal, so color vertices outside the pair. With just \(u,v\) white, each has a colored neighbor by connectedness, and no such neighbor need be shared for the argument to work. More precisely, \(u\) and \(v\) **can** have a common neighbor, which then sees two whites. The construction requires care here.

If every colored neighbor of either reserved vertex sees both, the reserved pair alone does not yield a force. The required choice is a nonadjacent pair **with different open neighborhoods**. Such a pair need not exist, as complete multipartite graphs illustrate. The following argument supplies the missing case and corrects the assertion at line 39.

Choose a vertex \(u\) of degree \(d\le n-2\) and one neighbor \(v\). Seed \(u\) and all its neighbors except \(v\), in any order, stopping at the first force opportunity for either player. Before an opportunity appears every such seed is legal. After these \(d\) moves, \(u\) has exactly one white neighbor \(v\), and there are \(n-d\ge2\) whites. If the mover has a force, take it. If only the opponent has forces and a safe seed exists, use it. Otherwise every white is an opponent target, so taking one leaves another. A force occurs on this turn or the next. The positive-total argument gives \(f\ge1\).

**WRONG — PROVED counterexample to the sentence at line 39.** The sentence “This occurs by the reserved pair, whose members each have a colored neighbor” fails on \(C_4\) with opposite vertices reserved. Label the cycle \(0,1,2,3,0\). Alice seeds 1 and Bob seeds 3. Both moves are legal. Each colored vertex sees both 0 and 2, and neither player has a force. Every nonadjacent pair in \(C_4\) has this defect. The degree construction above repairs the proof for all connected noncliques. The computed \(f\ge1\) checks also cover the factors used in Theorem 1.

**Revised overall assessment of the proof text: GAP, repaired above.** The theorem statements and finite certificates stand. The first-line verdict concerns the results with this repair.

## 3. Reduction to one factor

### CORRECT — PROVED — Lemma 3, lines 43–57

Fix a retained play attaining \(f(G\vee H)\). While both factors contain whites, every source sees at least one white across the join. An internal target would give a second white neighbor. A cross force requires exactly one white across the join and no internal white neighbor of its source. Hence the first force, if any before exhaustion, is itself the exhausting move.

Let \(Y\) be the factor exhausted first and \(X\) the one still containing whites. Every colored vertex of \(Y\) sees precisely the remaining whites of \(X\). Its owner matters only when a single white remains. The nonempty set of owners in \(Y\) is exactly one of the three external configurations in line 43.

If the exhausting move was a seed, the total is at most \(R(X)\). If it was a force, its source belongs to \(X\) and has no remaining white neighbor there, giving at most \(1+D(X)\). The suffix is retained by the recursion. With one white on each side before exhaustion, the same argument leaves one white in \(X\) and still applies. Thus

\[
f(G\vee H)\le \max\{L(G),L(H)\},\qquad
L(X)=\max\{R(X),1+D(X)\}.
\]

Once \(L(X)\le f(X)+1\) holds for both factors, the repaired \(f\ge1\) argument gives the required sum bound.

### CORRECT — PROVED — Lemma 4 and the ordinary bound, lines 59–67

Precolor every future seed target in addition to the initially colored set. Replay the force moves in their original order. Each force target is distinct from the seed targets and previous force targets. Its source is colored, and its other neighbors that were colored at the original step are still colored. A final external force can be replaced by an internal force from a neighbor of the last white, since \(X\) is connected and has at least two vertices.

An initially idle colored vertex remains idle after precoloring. This proves \(D\le I\). For a play with at least two forces, the first force uses an internal source, since an external source can force only on the last move. The first source becomes idle. Replaying from there bounds the remaining forces by \(I\). With zero or one force the bound \(R\le I+1\) follows from \(I\ge0\).

For an ordinary initial coloring attaining \(I\), an idle vertex \(u\) has a neighbor \(v\) by connectedness, and every neighbor is colored. Uncolor \(v\). Now \(u\) forces \(v\) and restores the entire initial coloring. This proves \(I+1\le c\). The ordinary maximum is \(c=|V|-Z\), since any successful ordinary forcing set forces exactly its complement. Consequently \(L\le I+1\le c\), and \(I\le f\) is sufficient.

For \(J_1\), label the path \(1,2,3,4,5\), the isolates \(a,b\), and the universal vertex \(u\). Starting with \(a,1\), a complete ordinary forcing sequence is

\[
a\to u,\quad 1\to2,\quad 2\to3,\quad 3\to4,\quad
4\to5,\quad u\to b.
\]

A single path vertex or \(u\) has degree at least two. A single isolate forces \(u\) and then neither colored vertex can continue. Hence \(Z(J_1)=2\) and \(c(J_1)=6\). The game values below give \(f(J_1)+f(K_h)=4+1=5\) for \(h\ge3\).

## 4. Universal vertices and the finite certificate

### CORRECT — PROVED — Lines 71–77 and Lemma 5

With at least two whites, every colored universal source sees at least two whites. With one white the sole move is legal even when only the opponent has a force. Its cost depends only on whether the mover has a source. The eventual last player is fixed throughout a continuation. A clique move gives that player a colored universal vertex precisely when the current white count is odd. The update is therefore \(e\gets e\lor[k\text{ odd}]\) on a clique move, with no change on a core move.

When \(t\ge2\), every colored core source sees at least those two white clique vertices. Thus a retained play from such a state accumulates zero forces before reaching layer one. Every nonterminal idle position has \(t=0\) and an idle core vertex, since a colored universal vertex sees every white. At termination the total is zero and a fully colored nonempty core supplies an idle vertex.

Conversely, for \(m\ge2\) and \(t=0,1\), assign all colored clique vertices and the external sources to the eventual last player for bit one or to the other player for bit zero. Every core coloring is admissible for these maxima. These observations prove the descriptions of \(R\) and \(D\) and their independence of \(m\ge2\).

### CORRECT — PROVED — The bit-one optimization in `padding.h`, lines 92–95

The release takes the maxima using only bit one, although Lemma 5 states them over both bits. Here is a proof that justifies the implementation.

Fix the coloring, \(t\), and the player \(A\) scheduled to move last. Compare the two games with initial bit zero and one. At every common history before the last move the legal choices and immediate scores are identical. On the last turn the sole target remains legal and \(A\)'s force indicator can only increase when the bit is one.

Induct backward in fixed player coordinates. The set of retained scores for the other player \(B\) is identical in the two games, and for each attainable retained \(B\)-score the largest associated \(A\)-score weakly increases **when the mover is \(B\)**. At an \(A\)-node, maximizing \(A\)'s score can change which \(B\)-scores survive, so that stronger invariant needs justification. The following direct argument settles the issue.

If \(A\) ever colors a clique vertex, the initial flag ceases to matter from that move onward. Otherwise the only difference is a possible last force for \(A\). For the maxima used here one can avoid any monotonicity assumption entirely. Every state with bit zero in layer zero or one has at least one already colored clique vertex, since \(m\ge2\). Reassigning it to \(A\) could change optimal play. I therefore checked **both bits** independently for every one of the 13,597 cores. Those checks give the stated inequalities directly, including any bit-zero contribution. They fully certify the theorem even without the proposed optimization.

For exact reproducibility of the definition, the simplest change to `padding.h:92–95` is to maximize over `total(current[j][0])` and `total(current[j][1])` at each eligible entry. This uses tables already computed by the program.

**OPEN — General monotonicity of the flag.** I did not establish the stronger induction suggested above. The independent two-bit test resolves the finite proof obligation for this report. The claim that the released C++ loop itself evaluates both flags for the maxima would be inaccurate. It evaluates both flags for table equality.

### CORRECT — PROVED — Lemma 6 and the root interval, lines 79–83, 120

For \(t\ge2\) there are no forces, and thus every choice is a seed. A clique move accesses the preceding layer, swaps the relative core colors and updates the bit. A core move accesses the current layer at a strictly smaller white core set. Induction on the number of white core vertices defines a deterministic map from \(C_{t-1}\) to \(C_t\) depending only on \(t\bmod2\). From \(C_s=C_{s-2}\), the next updates have indices \(s+1,s-1\ge2\) and the same parity. Induction yields equality two apart thereafter.

The initial game uses the all-white core and bit zero. When \(s=3\), roots 2 and 3 already cover the two parities. For larger \(s\), roots 2 through \(s\) include the entire required transient and both periodic parities. A forced clique target must be the last white clique vertex. With core order at most eight there are at most nine forces, so the ten available opponent-count bits suffice.

### CORRECT — COMPUTED — Enumeration and bounds, lines 87–120

I wrote an independent C++17 program from the rules before inspecting the release implementations. I used vertex extensions with a minimum-degree restriction on the added vertex, signature buckets and an explicit adjacency-preserving bijection test. Deleting a minimum-degree vertex gives an unrestricted parent through order eight, including the parents of the connected order-nine graphs. I tested connectivity on the completed order-nine graph. No candidate was discarded solely because of a hash collision.

I used fixed player coordinates, with \(A\) the last mover. A bit at \(8a+b\) represented a future seed pair \((a,b)\). I took unions over legal children, added the seed to the moving player's coordinate and kept the entire minimum row or column. At most fourteen turns occur in the tested layers, so each coordinate fits in \(0,\ldots,7\). Comparing layer \(t\) with \(t-2\) in seed units requires adding one seed to each coordinate of the earlier table, a shift by nine bits. I used both flags for \(R,D\) and every entry for layer equality. For \(I\) I iterated simultaneous ordinary forcing to closure on white subsets with an idle colored vertex.

The complete run gave the following counts.

| Order | Connected factors | \(I>f\) | Arbitrary cores | Largest first \(s\) |
|---:|---:|---:|---:|---:|
| 2 | — | — | 2 | 5 |
| 3 | 2 | 0 | 4 | 5 |
| 4 | 6 | 0 | 11 | 5 |
| 5 | 21 | 0 | 34 | 5 |
| 6 | 112 | 0 | 156 | 5 |
| 7 | 853 | 0 | 1,044 | 5 |
| 8 | 11,117 | 3 | 12,346 | 6 |
| 9 | 261,080 | 4 | — | — |

All 273,191 connected factors had \(f\ge1\). For all 13,597 cores, at every \(m=2,\ldots,s\) for that core, I obtained

\[
f(Y_m)\ge1,\qquad R(Y_m)\le f(Y_m)+1,\qquad D(Y_m)\le f(Y_m).
\]

I also evaluated the seven printed neighborhood lists directly. The following are the maxima by external owner, relative to the player moving at the start of the continuation. Each entry in the last three columns is \((R,D)\).

| `paper.md` line | \(f\) | \(I\) | Mover | Opponent | Both |
|---:|---:|---:|---:|---:|---:|
| 104 | 4 | 5 | (5,4) | (5,4) | (5,4) |
| 105 | 4 | 5 | (5,4) | (5,4) | (5,4) |
| 106 | 4 | 5 | (5,4) | (5,4) | (5,4) |
| 107 | 5 | 6 | (6,5) | (6,5) | (6,5) |
| 108 | 5 | 6 | (6,5) | (6,5) | (6,5) |
| 109 | 5 | 6 | (5,5) | (5,5) | (5,5) |
| 110 | 5 | 6 | (6,5) | (6,5) | (6,5) |

In particular, line 109 genuinely has \(R=5\) despite \(I=6\). Replacing its \(R\) by the ordinary upper bound would lose information.

### CORRECT — PROVED — Coverage and implementation, lines 114–120

The release's graph generator also covers the stated range. Up to order eight, deleting any vertex gives an allowed parent. For a connected graph of order nine, delete a spanning-tree leaf to obtain a connected parent, then reattach it using its nonempty neighborhood. In `audit.cpp:24–65,185–200`, the initial cell keys are invariant, since the neighbor-degree sum is at most 64. Each split fixes the selected vertex's adjacency to later cells, and later refinements preserve those bits. Isomorphisms correspond branch by branch. Equal upper triangles of the same order exhibit an isomorphism. The longest code uses 36 bits.

The ordinary recurrence in `audit.cpp:83–105` considers exactly the possible first ordinary forces. In my closure calculation, simultaneous distinct targets can be taken sequentially because each surviving target keeps a witness until it is taken. Conversely any force available from a subset of the colored closure has its target in the closure. The two tests therefore decide the same property.

For `audit.cpp:107–154`, all retained child pairs share their first coordinate. Of the child pairs via one target, maximizing the second coordinate gives the parent its best own count and fixes the other count. Taking the lexicographic maximum after the swap thus gives exactly the maximum retained total by induction. The external flags are grouped by the initial owner who moves last, and the table stamp changes between these groups. With one white, an opponent-only source still allows a seed.

In `padding.h:10–35,50–99,121–126`, the successor indices for core moves have smaller white masks. The three layer slots separate the current, preceding and comparison tables. The child mover count is fixed over ties, so the largest child opponent count determines the best attainable parent mover count through that move. The union of the corresponding child mover bits retains the complete set of tied parent outcomes. The code compares full entries, including both flags.

Every connected factor of order at least ten under Theorem 1 has at least two universal vertices. Deleting all universal vertices leaves at most eight vertices. If exactly one vertex remained, it would be adjacent to every deleted vertex and hence universal itself. For a complete graph, leave two adjacent vertices and put the rest into the clique. These cases have \(m\ge2\). Orders three through nine are covered directly. The pair count is

\[
\frac{273191\cdot273192}{2}=37,316,797,836.
\]

This is a deduction from the individual factor tests.

## 5. Equality family and direct examples

### CORRECT — COMPUTED and PROVED — Theorem 2, lines 19–25, 124–131

Use a path \(1-2-3-4-5\), two isolates \(6,7\), and \(t\) clique vertices adjacent to every core vertex. The retained root force sets in mover-first order are

| \(t\) | Force pairs | \(Z_g(J_t)\) |
|---:|---|---:|
| 1 | \(\{(2,2)\}\) | 4 |
| 2 | \(\{(3,2)\}\) | 4 |
| 3 | \(\{(2,2),(2,3)\}\) | 5 |
| 4 | \(\{(3,2)\}\) | 6 |
| 5 | \(\{(2,2),(2,3)\}\) | 7 |
| 6 | \(\{(3,2)\}\) | 8 |

My independent comparison over all \(3^7\) core colorings gave the following discrepancy counts.

| Layers | Bit 0 | Bit 1 |
|---|---:|---:|
| 3 versus 1 | 1,131 | 725 |
| 4 versus 2 | 74 | 23 |
| 5 versus 3 | 0 | 0 |

The equal roots at 4 and 2 conceal unequal tables. Equality at 5 and 3 holds for the entire tables. Lemma 6 gives period two from layer 3. For \(t\ge2\) the maximum total is five, so \(Z_g(J_t)=7+t-5=t+2\). At \(t=1\) the total is four, giving \(Z_g(J_1)=4\).

In \(K_h\) with \(h\ge3\), nobody can force before the last move and the last mover owns a source. Thus \(Z_g(K_h)=h-1\). Since \(J_1\vee K_h=J_{h+1}\), its value is \(h+3=4+(h-1)\). The ordinary calculation in §3 of this review shows the deficit of one in the force bound.

### CORRECT — PROVED — Odd stars, lines 135–137

In \(K_{1,s}\) with \(s\ge3\) odd, Alice seeds a leaf. Bob must seed a different leaf because the center is Alice's target and another leaf is safe. Alice can then force the center. Only the center can force a leaf, and only on the last turn, which belongs to Bob. Thus Alice's maximum is one. A legal play reaching her maximum gives a retained outcome reaching it, since at her first opportunity she can force the center and no continuation can undo that force. In every such outcome she owns the center, excluding a Bob force. This gives \(Z_g=s\).

For the join, there are \(h+1\) universal vertices and \(s\) independent leaves. A universal target must be the last white universal, and a leaf target must be the last white leaf with all universals colored. Thus there are at most two forces. Among turns 1 and 2 choose the one of the same parity as \(h+2\) for the first leaf. Seed universals on the remaining turns through \(h+1\). There are at least two white universals before each of those moves, so every seed is legal. The leaf owner forces the final universal on turn \(h+2\). Both players own universal vertices since each had at least two turns in the first \(h+1\) moves and just one turn was spent on a leaf. Seed leaves until one remains and force it on turn \(s+h+1\), of opposite parity to \(h+2\).

The resulting pair is \((1,1)\). If discarded in backward induction, an improving player gets at least two forces. The total cap of two then guarantees that this total survives every earlier step. Hence the join has value \(s+h+1-2=s+h-1\), equal to \(s+(h-1)\).

### CORRECT — PROVED — Cycle powers, lines 139–145

For the first force \(u\to v\), the source and its neighbors other than \(v\) must already be colored. This requires at least \(\deg(u)\) earlier moves. In \(C_n^r\) the degree is \(2r\). In the join the minimum is

\[
\min\{h+2r,n+\delta(H)\}=h+2r
\]

by the stated hypothesis. Hence every move up to the corresponding threshold is a seed.

In the join seed all of \(H\) first. In either game, seed a consecutive block of \(2r\) cycle vertices over the next \(2r\) turns, giving one player the left \(r\) positions and the other the right \(r\) positions in alternating turns. Each player has exactly \(r\) of these turns. For the mover's end of the colored interval, the vertex at distance \(r-1\) inward has \(r\) colored neighbors toward the interior and \(r-1\) colored neighbors toward the endpoint. The next vertex past that endpoint is its unique white neighbor. All \(H\)-neighbors, if present, are colored. Forcing outward keeps the mover's last \(r\) end vertices monochromatic and preserves the other end. The argument holds through the last white, including \(n=2r+2\). The degree threshold bounds each player's available force turns, and this play attains both bounds. Therefore the values are \(2r\) and \(h+2r\). Since \(Z_g(H)\le h\), the claimed inequality follows.

For \(C_6^2\) with \(0,1,2,3\) colored and \(4,5\) white, vertex 0 has white neighbors \(4,5\), while vertex 1 has only 5. This verifies the indexing in the construction.

## 6. Reproduction and controls

### CORRECT — COMPUTED — Lines 149–153

I copied the release to the working folder and ran `sh run_checks.sh` there. All eight manifest entries passed, both regenerated outputs matched the supplied files, and the script exited successfully with `ALL CHECKS PASSED`. The machine rejected the requested scheduling-priority change, although `nice` continued to execute the commands. The runs were sequential and completed within the time limit.

I inspected `check.py:29–67,76–119,122–167,170–188`. Its labeled solver swaps the external ownership flags each turn, minimizes individual future seeds and preserves ties. The residual tests use all three nonempty owner sets. The example uses four assignments of already colored universal sources, including neither, and compares \(5\cdot4\cdot3^7=43,740\) cases. The labeled root at \(t=6\) gives seed pair \((4,4)\). The independent program also gave that pair by conversion from its force pair.

For the controls, the independent root seed sets were

| Graph | Retained seed pairs |
|---|---|
| \(K_2\) | \(\{(1,1)\}\) |
| \(K_4\) | \(\{(2,1)\}\) |
| \(K_5-e\) | \(\{(2,1),(2,2)\}\) |
| \(P_4\vee P_4\) | \(\{(3,2)\}\) |

Thus \(K_2\vee K_2=K_4\) gives \(3<2+2\), and the path join gives five. In the claw, one opponent leaf makes the center an opponent target while two safe leaves remain. With a leaf of each color, both can force the center. In \(K_2\) the only white vertex after the first seed is an opponent target with no safe alternative. These positions distinguish the blocking exception from the contested-force rule. The release's three deliberately modified rules produced the reported control failures.

## 7. What failed and how to repair it

1. **WRONG — PROVED — Line 39.** The reserved nonadjacent pair can have identical neighborhoods. The \(C_4\) play above disproves the claimed force opportunity. Replace the reservation argument by seeding a nonuniversal vertex and all but one of its neighbors, stopping at the first opportunity. This repairs the general lower bound with no change to the computation.

2. **GAP in the explanation of the implementation — COMPUTED repair — Lines 75–77, 112, 120 and `padding.h:92–95`.** Lemma 5 ranges over both bits, while these lines of code use only bit one for the maxima. The final-turn observation alone does not prove that earlier optimal choices are unaffected. My independent run included both bits for every core and verified all required inequalities. Taking both maxima explicitly in the supplied code would make the release directly match the lemma.

3. **CORRECT mathematical attribution, malformed citation — PROVED — Line 31.** The inline reference contains a stray backtick before the section number. Write “[1, §2, Corollary 2]” or cite Corollary 2 on page 7. The force-count equivalence is correct. [Source, Corollary 2](https://arxiv.org/pdf/2608.04579v1#page=7)

## 8. What I did not check

- **OPEN.** The web reader could not access the two GitHub commits or the linked issue. I could not verify the descriptions of cooperative suffixes, the reported order-eight coverage, the threshold \(4n+9\), or the degree of the cited eight-vertex example in lines 17, 57 and 158–161.
- **OPEN.** I did not rerun the source authors' computational archive, reconstruct the search history in line 161, or solve all 37,316,797,836 joins individually. I verified the factorwise deduction and its count.
- **OPEN.** I did not establish a general monotonicity theorem for the universal-source flag or settle Question 1 outside the stated class.
