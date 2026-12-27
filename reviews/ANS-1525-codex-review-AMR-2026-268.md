# Independent referee report — Longest plays in generalized and branching Zeckendorf games, version 1

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on version 1 of [AMR-2026-268](../papers/longest-zeckendorf-plays/paper.md) in a separate session of the same kind of system as the author. The reviewer confirmed the exchange argument, the branch results and the distinction between labelled and aggregate counts. No repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The original heading is placed above the verdict and the version reviewed is identified. Operator names use mathop with roman letters where present. This editorial note and a final newline are added. Progress lines are dropped and local paths and request numbers are neutralized where present. Line references and verdicts refer to the text reviewed. SHA-256 of the original report: `29dc9330a081531c563eac69dce78d20bf525a3f088aee3be7edca5ce4610c8b`.

CORRECT

## Results

**PROVED — CORRECT.** Theorem 1, Proposition 2 and Theorem 3 hold with the stated quantifiers. The two-phase conclusion concerns rearrangement by legal adjacent interchanges. A longest play can skip the lazy state, even in the classical game. The examples establish both failures of labelled uniqueness for every \(m\ge2\).

**COMPUTED — CORRECT.** I independently reproduced all ten general-game rows, totalling **141,727 states**, and both labelled searches. I also checked adjacent-interchange connectivity in the general game and the existence of a priority-ordered representative in every optimal labelled interchange class over the reported ranges. The release program reproduced the saved output byte for byte.

**OPEN — Scope.** The source asks about positive linear recurrence sequences broadly. The cited generalized game specifies moves for the constant-coefficient family. The paper answers that family and the specified shared-root game. It leaves unequal coefficients and optimization with a prescribed terminal branch tuple outside its results.

Line references below refer to `paper.md` unless another file is named.

## 1. Source question, definitions and summary

### PROVED — CORRECT — Question and scope, lines 9–15, 41, 186–188

The second question in §3, p. 16 of the [source paper](https://arxiv.org/pdf/2612.21935v1#page=16) asks about uniqueness of the longest-game combining vector and two-phase factorization through a lazy decomposition. Its references [2] and [1] are respectively the generalized and branch papers cited here as [2] and [3]. The quoted words and reference mapping agree.

The source uses a canonical longest play to compute the vector and length in §2.2, pp. 12–13. The distinction at lines 15 and 159 between rearrangement and actual visitation is material. The example at fifteen below establishes the limit of the latter interpretation. [Source, §2.2](https://arxiv.org/pdf/2612.21935v1#page=12)

The summary at lines 11–15 and version summary at line 194 agree with the proofs. The quantifier in line 13 means that for each \(m\ge2\) there exist examples. Seven coins work uniformly. The common-label assertion concerns the combines of index at least two within each individual optimum.

### PROVED — CORRECT — Generalized rules, lines 19–43

I compared the recurrence and moves with [Baird-Smith et al., Definitions 1.6–1.7](https://arxiv.org/pdf/1809.04883#page=4), [Lemma 3.1 and Remark 3.2](https://arxiv.org/pdf/1809.04883#page=9), and the [published Definitions 1.7–1.8](https://www.fq.math.ca/Papers1/57-5/BairdSmith-Zeckendorf.pdf#page=3).

With \(r=k+1\), the full window contains \(r\) indices. For \(i<r\) the initial condition adds one extra root coin. At \(i=k\) the second printed recurrence range would require index zero, whereas the initial condition specifies a value using positive indices only. The draft’s convention resolves the overlap consistently.

For \(1<i<r\), subtracting the two initial-condition formulas gives \(G_{i+1}=(c+1)G_i\). The prose of (3b) and the input calculation in Lemma 3.1 use \(c+1\) copies. The two-copy shorthand fails, for example, at \(c=2,r=3,i=2\), where \(G_1,G_2,G_3=1,3,9\) and \(2G_2=6\ne9\). At \(i=r\) the return is one root coin, and above \(r\) it is \(c\) coins at \(i-r\). The draft gets both cases right. Identifying \(B_1=D_1\) removes duplicate notation for a single operation.

The constant-coefficient restriction follows from the actual move definition and Remark 3.2. The source question's broader wording deserves the explicit scope statement already present at line 41.

### PROVED — CORRECT — Classical and branch conventions, lines 43, 89, 110, 114

The classical combining vector includes \(C_1\). The priority algorithm permits any split or \(C_1\) first and otherwise chooses the smallest legal combine index. The lazy binary word ends in one and has no adjacent zeros. These agree with [Alberti et al., Definitions 1.1, 1.4, 1.7 and 2.1, Theorems 1.5–1.6](https://arxiv.org/pdf/2612.21935v1).

The shared root is counted once. For \(C_2\) the lower input is the root, and \(S_2,S_3\) each return one root coin. The choice in \(C_1\) labels its destination. These are the moves of [*Variants of the Zeckendorf Game*, Definition 1.12](https://arxiv.org/pdf/2612.21319#page=5). Lemma 4.3 uses the stated projection, and equations (4.29)–(4.30) sum the counts over branch labels, including the destination counts at index one. [Branch paper, §4.2](https://arxiv.org/pdf/2612.21319#page=16)

## 2. Generalized game

### PROVED — CORRECT — Move identity and termination, lines 47–55

Write \(I_i\) for the input of \(B_i\), so \(\Delta B_i=e_{i+1}-I_i\). For \(j\ge2\), subtracting successive inputs gives

\[
I_j-I_{j-1}=c e_j-R_j.
\]

Below \(r\) the extra root terms cancel. At \(r\) the earlier extra root disappears, and above \(r\) the dropped box contributes \(c e_{j-r}\). Consequently

\[
\Delta B_j-\Delta B_{j-1}
=e_{j+1}-(c+1)e_j+R_j=\Delta D_j.
\]

At \(j=1\) the identity holds with \(\Delta B_0=0\). The recurrence gives value conservation for \(B\), hence also for \(D\).

The \(G_i\) are strictly increasing positive integers. Below \(r\) the recurrence adds at least one to \(G_i\), and at and above \(r\) it includes at least one other positive term besides \(cG_i\). Only finitely many boxes and multiplicities are possible at fixed value. Each move raises its highest changed coordinate by one, so descending-index lexicographic comparison strictly increases. The resulting finite directed graph is acyclic. This also covers an arbitrary finite initial state, including the empty state.

### PROVED — CORRECT — Forcing each enabled duplicate, lines 57–61

For \(1<i<r\), the inputs of \(B_i\) enable \(D_1,\ldots,D_i\) successively. The root starts with \(c+1\) coins, and each subsequent input gets one coin in addition to its original \(c\). Telescoping gives the same endpoint in \(i>1\) steps.

For \(i\ge r\), suppose a window consumes at \(j\) with \(x_j\ge c+1\). The chain \(D_j,\ldots,D_i\) is legal since each subsequent box has at least \(c\) coins before receiving the carry. If \(z=x+\Delta B_i\), the chain reaches \(z-\Delta B_{j-1}\). For \(j>1\) this is \(z+I_{j-1}-e_j\). Each input coordinate of \(B_{j-1}\) is strictly below \(j\), so its required multiplicity is available. This also covers \(j=2\), when the final move is \(D_1\), and \(j=i\), when the initial chain has length one. For \(j=1\), necessarily \(i=r\), and the chain alone uses \(r\ge2\) moves. In all cases the replacement strictly lengthens the play with unchanged endpoint.

An enabled duplicate must eventually be consumed in a complete play. Until its first consumer it stays enabled. The replacements exclude every first consumer except \(D_j\) in an optimum. Moving that \(D_j\) back across the preceding moves is legal because none consumes at \(j\), and the earlier \(D_j\) only adds coins elsewhere. Each interchange has the same net change. Repeating on the remaining optimal suffix forces any prescribed legal duplicate-only prefix.

### PROVED — CORRECT — Lowest window, cascade and induction, lines 63–73

At stability no short window is legal because it requires \(c+1\) roots. If a full window ending at \(h\) has a full box just below it, \(B_{h-1}\) is legal and gives an extra coin at \(h\). Then \(D_h\) is legal, and their sum is \(\Delta B_h\). An optimal first window must therefore begin a maximal full run.

For that run \([d,b]\), let \(h=d+r-1\). After \(B_h\), every step \(D_s\) for \(h<s\le b\) receives one coin at a full box. Its return goes to \(s-r\), successively \(d,d+1,\ldots,b-r\), which are emptied before the returns. Here \(s\ge r+1\), so every return has multiplicity \(c\). The net change is \(\Delta B_b\). The final \(r\) boxes of the run are zero, the lower prefix is full, and the digit at \(b+1\) rises from at most \(c-1\) to at most \(c\). For a run of length exactly \(r\) the split chain and retained prefix are both empty.

For completeness, induct on the maximum remaining length. A terminal position gives the empty word. At instability apply the preceding first-consumer argument and induct on the suffix. At stability let \(i\) be the least legal endpoint. If an optimum starts higher, it starts a different run, whose bottom \(d\) satisfies \(d\ge i+2\). Bring its entire cascade to the front by the duplicate argument. Its smallest affected index is \(d\), so the lower window is still the least legal one. Induction puts \(B_i\) first in the remaining suffix. It touches no box above \(i+1\), and therefore commutes back through that whole cascade. Induct again after \(B_i\). Every suffix used has smaller maximum remaining length, because it follows at least one move of an optimal word.

Thus every optimum can be carried to any fixed priority word. Such a word exists by termination, and the exchanges preserve length and every move count. This proves both directions of Theorem 1.

### PROVED — CORRECT — Lazy minimum and duplicate counts, lines 77–87

The highest nonzero coordinate of \(\Delta D_j\) is \(j+1\), with coefficient one. Eliminating the highest remaining digit of \(y-ne_1\) successively gives unique finite integer coefficients \(u_j(y)\). The residual at index one has value zero and therefore vanishes.

For fixed \(i\), set \(w_t=0\) through \(i\), \(w_{i+1}=1\), and \(w_{s+1}=(c+1)w_s-w(R_s)\) for \(s>i\). If the weights so far are nonnegative and nondecreasing, then \(w(R_s)\le c w_s\), including the single return at \(s=r\). Thus \(w_{s+1}\ge w_s\). The weight change is zero below \(i\), one at \(i\), and zero above it by construction. Taking weights proves \(u_i(y)=w(y)\ge0\).

For bounded \(y\), suppose a duplicate play would first exceed some \(u_i(y)\). Immediately beforehand its counts \(v\) satisfy \(v_i=u_i(y)\) and \(v_j\le u_j(y)\) elsewhere. In

\[
y-x=\sum_j (u_j(y)-v_j)\Delta D_j
\]

every remaining term has nonnegative coordinate at \(i\), since \(D_i\) alone consumes there. Hence \(x_i\le y_i\le c\), a contradiction. Comparing two complete stabilizations in both directions gives equal counts and equal endpoints. Comparing their common endpoint \(\lambda\) with any bounded \(y\) gives \(u_j(y)-u_j(\lambda)\ge0\). If any difference is positive, the greatest such \(j\) gives a positive highest difference at \(j+1\). This proves the stated minimum.

### PROVED — CORRECT — Fibonacci identification, lines 89 and 132

If two zeros occur consecutively below the top, take the first one immediately above that zero run. Replacing it by its two predecessors produces a smaller binary representation. Hence the minimum has no such pair of zeros.

For uniqueness, at the largest differing index \(t\), the word having one there contributes at least \(F_t+F_{t-2}+\cdots\) through \(t\). Pair the positions below \(t\) beginning with \((t-1,t-2)\), allowing an unpaired bottom digit to be zero. The alternating sum is \(F_{t+1}-1\), by induction with bases \(t=1,2\). The word having zero there contributes at most \(\sum_{j<t}F_j=F_{t+1}-2\). Equal values are impossible. This verifies the identification even at the bottom boundary.

### PROVED — CORRECT — Exact calculation, example and terminal uniqueness, lines 91–106

The first phase uses precisely \(u_j(\lambda)\) copies of \(D_j\). Each selected current run contributes one window and \(b-d-r+1\) duplicate moves, for a total of \(b-d-r+2\). Its net update is \(\Delta B_b\) by the cascade proof. Recomputing runs after each update allows the high output to join a later run. Thus the displayed length and the individual counts follow from Theorem 1.

For \(c=1,r=3,n=14\), the weights begin \(1,2,4,7,13\). The complete calculation, with low indices first, is

\[
(14)\xrightarrow{D_1^7}(0,7)
\xrightarrow{D_2^3}(0,1,3)
\xrightarrow{D_3}(1,1,1,1)
\xrightarrow{B_3}(0,0,0,2)
\xrightarrow{D_4}(1,0,0,0,1).
\]

The return at \(D_3\) is the root, as is the return at \(D_4\) for these parameters. The last state has value \(1+13\) and is terminal. The length is \(7+3+1+1+1=13\).

A terminal word is bounded and contains no full window. For \(t<r\) its prefix value is at most \(c\sum_{\ell=1}^{t}G_\ell=G_{t+1}-1\), including the empty prefix. For \(t\ge r\), take a non-full \(j\) in the final window. The prefix through \(j-1\) contributes at most \(G_j-1\) by induction. The rest contributes at most \((c-1)G_j+c\sum_{\ell=j+1}^tG_\ell\). Their sum is at most \(G_{t+1}-1\). At the highest differing digit of two terminal words, the difference of at least one coin outweighs every possible lower compensation. Existence follows by playing to termination.

## 3. Shared-root game

### PROVED — CORRECT — Projection and the maximum, lines 110–114

Projection retains the root once and sums each nonroot index. Each labelled move projects to one legal classical move. A projected word with a legal continuation can be extended to a strictly longer complete classical word. Conversely a longest classical word played on one branch is legal and ends with no possible labelled move. Equality of maxima follows, and every labelled optimum must project to a complete classical optimum. Applying Theorem 1 gives all aggregate counts. In particular, the projected suffix after **any** prefix of an optimum is optimal from its projected state. This is the optimality needed for the exchanges below.

### PROVED — CORRECT — Lifting duplicate moves and excluding stranded duplicates, lines 116–128

I checked the induction with local stability and projected stability kept distinct. The available induction statement applies to suffixes along globally maximizing plays from the root. It also applies after the legal length-preserving exchanges, since those give another such play.

At remaining length zero, the projection is terminal. If an actual box contains at least two coins, its first consumer exists by projected completeness. Until then its projected digit is at least two. The shortcut in Theorem 1 excludes a higher combine consuming there. Thus the consumer is an actual split there or a root combine with its recorded destination. Moving it forward is legal since its input box was already sufficient and no crossed move uses that box as input. Apply induction after this move.

Now suppose every actual box has at most one coin. If the suffix is nonempty, its first move is \(C_{h,A}\), \(h\ge2\). Apply the shorter-suffix induction immediately after this combine. Its duplicate-only stabilization is forced locally. The only possible duplicate is at its output \(h+1\) on \(A\), then at \(h+2\) on \(A\), and so on through the end \(b\) of the pre-existing occupied run on \(A\) starting at \(h\). Each split returns to a vacated input or a previously split box. For \(h=2\), \(S_{3,A}\) returns to the root just vacated by \(C_{2,A}\). For \(h>2\) all returns are nonroot. No other local duplicate is created. The empty chain has \(b=h\). The total projected change is \(-e_{b-1}-e_b+e_{b+1}\).

By the induction conclusion this result is projected stable. Thus a pre-existing projected duplicate could only have been at \(b-1\) or \(b\). The initial combine cannot consume a duplicate at \(h-1\) or \(h\) by Theorem 1, so any such \(j\) satisfies \(h<j\le b\). The boxes \(h-1,\ldots,j\) were all occupied in projection. Starting at \(j\), split down by twos until reaching \(h\) or \(h-1\). Each next input gets its second coin from the preceding return. For \(h=2\) with odd \(j\), \(D_3\) enables \(D_1\) at the root.

In the projected optimum, pull each of these prescribed splits of index above \(h\) to the front of the remaining suffix. Each can cross \(C_h\), which consumes only at \(h-1,h\). After each extraction \(C_h\) is still first in the remaining suffix. When the descending sequence reaches \(h\) or \(h-1\), that first move now consumes an enabled duplicate, contradicting the shortcut. This argument uses the descending sequence only in projection, so it requires no labelled split of a pair on different branches. It proves the critical implication from local to projected stability on an optimum.

### PROVED — CORRECT — Lifting the least combine, line 130

At projected stability, a first optimal \(C_{h,A}\) begins a maximal occupied run. Its labelled cascade must continue to the full projected run endpoint. Otherwise its last upward output meets a coin on another branch, leaving a projected duplicate at a locally stable point, just excluded.

Induct on remaining length at projected stability. If the first combine is least, bring its actual cascade forward and recurse. Otherwise the lowest legal endpoint \(i\) and the higher run bottom \(d\) satisfy \(i+1<d\). After the higher cascade, the lower inputs and their labels are intact. The induction hypothesis puts a labelled \(C_i\) first in that shorter suffix. Its support ends at \(i+1\), and every higher operation uses only indices at least \(d\), including returns. Hence all the reversed adjacent orders are legal with the same labels. After bringing \(C_i\) first, apply the first-phase result to its suffix and recur at projected stability. This proves the rearrangement and, by Proposition 2, the projected phase boundary.

### PROVED — CORRECT — Persistence of the higher-combine label, lines 132–134

At the first eligible run \([d,b]\), \(C_{d+1,A}\) fixes \(A\). Every successive split pairs its incoming coin with the unique coin at that index, which must be on \(A\). The operation leaves ones at \(d,\ldots,b-2\), zeros at \(b-1,b\), and one at \(b+1\). When the run has length two, the prefix is empty. When \(d=1\), any returned root is shared, and the adjacent nonroot input still fixes the label.

While the prefix length is at least two, it is the lowest eligible run. Each repetition shortens it by two and leaves a high coin two positions below the preceding high coin. These high coins are separated by zeros. The initial runs below \(d\) are isolated and separated from \(d\) by a zero if present. Thus no competing pair appears below the next untouched run. If that run exists, its first index is \(b+2\) because the original lazy word has only single separating zeros. The coin at \(b+1\) forces the next combine to use \(A\), and the same argument applies to this enlarged run. If there is no next run, the process stops after the prefix is resolved. Since the rearrangement preserved labelled moves, the conclusion holds in the original word.

## 4. Examples and attempted counterexamples

### PROVED — CORRECT — Four and seven coins, lines 138–146

Write \(R\) for a root coin and \(i_A\) for a coin of index \(i\) on \(A\). Omitted move labels are \(A\).

With four coins, \(C_{1,A}C_{1,B}\) leaves \(2_A2_B\). No branch can split, although projection has two coins at index two. In contrast, \(C_{1,A}^2S_{2,A}\) gives \(R3_A\) in three moves. Its projection is terminal, and this duplicate-only classical stabilization has maximum length three.

With seven coins the common prefix is

\[
\begin{aligned}
R^7 &\xrightarrow{C_1}R^5 2_A
\xrightarrow{C_1}R^3 2_A^2
\xrightarrow{C_1}R2_A^3\\
&\xrightarrow{S_2}R^2 2_A3_A
\xrightarrow{C_1}2_A^2 3_A
\xrightarrow{S_2}R3_A^2
\xrightarrow{S_3}R^2 4_A .
\end{aligned}
\]

Either \(C_{1,A}\) or \(C_{1,B}\) finishes, giving \(2_A4_A\) or \(2_B4_A\). The duplicate-only projection ends at the terminal word supported on \(2,4\), so the maximum is eight. The sorted root counts are \((5,0)\) and \((4,1)\). Neither those profiles nor the relation of being on the same branch can be identified by a branch permutation. Padding by empty branches works for every \(m\ge2\).

### PROVED — CORRECT — Fifteen coins and the skipped lazy state, lines 148–159

The complete common prefix is given below. All moves are on \(A\), and coordinates increase from index one through six.

| Step | Moves since previous row | State |
|---:|---|---|
| 0 | Start | \((15,0,0,0,0,0)\) |
| 7 | \(C_1^7\) | \((1,7,0,0,0,0)\) |
| 11 | \(S_2 C_1 S_2^2\) | \((2,2,3,0,0,0)\) |
| 15 | \(C_1 S_2 S_3 C_1\) | \((0,2,2,1,0,0)\) |
| 18 | \(S_2 S_3 C_1\) | \((0,1,1,2,0,0)\) |
| 19 | \(S_4\) | \((0,2,1,0,1,0)\) |
| 20 | \(S_2\) | \((1,0,2,0,1,0)\) |
| 21 | \(S_3\) | \((2,0,0,1,1,0)\) |

For \(a=A,B\), \(C_{1,a}\) gives \(2_a4_A5_A\), projecting to the lazy word. Then \(C_{5,A}\) gives \(2_a6_A\), terminal. The first 22 moves stabilize duplicates and the remaining run has length two. Thus 23 is maximal. The sorted root counts are \((12,0)\) and \((11,1)\).

In the opposite order, \(C_{5,A}\) gives \(R^2 6_A\), then \(C_{1,a}\) gives \(2_a6_A\). The moves have disjoint supports. Index five is absent through step 18, index four is absent at steps 19 and 20, and the root has two coins at step 21. Index six is present at steps 22 and 23 in the reversed order. Hence that longest word never visits the lazy projection. Taking \(a=A\) proves the single-branch case too.

## 5. Independent finite verification

### COMPUTED — CORRECT — Generalized search, lines 163–178 and `programs/check.py` lines 20–101, 234–239

I wrote `referee.py` from the move definitions before reading the release implementation. It uses a fixed denomination list per parameter row, enumerates unrestricted multiplicities from the largest denomination down, and generates each legal successor by separate input and output vectors. Choosing the top multiplicity from zero through the quotient and recursing on the residual enumerates every representation exactly once. No legal move can produce a denomination above the value being represented.

I computed the optimum over **all** legal successors in reverse high-digit order. At a sink the length is zero and the multiset is empty. At every other state I formed the successor multiset plus the first move for each legal edge and compared all vectors attaining the maximum length. I separately checked all duplicate-only successor endpoints and counts, the priority choices, and one sink per value. From the all-ones state I compared with the first bounded representation, reconstructed the first-phase counts by descending elimination, and independently applied the full-run formula to compare the entire vector and terminal state.

| \(c\) | \(r\) | Values \(n\) | Independently counted states |
|---:|---:|---:|---:|
| 1 | 2 | 1–40 | 13,661 |
| 1 | 3 | 1–60 | 28,092 |
| 1 | 4 | 1–64 | 29,070 |
| 1 | 5 | 1–65 | 29,413 |
| 2 | 2 | 1–75 | 5,654 |
| 2 | 3 | 1–90 | 8,469 |
| 2 | 4 | 1–100 | 11,831 |
| 3 | 2 | 1–100 | 4,145 |
| 3 | 3 | 1–120 | 6,639 |
| 4 | 2 | 1–135 | 4,753 |
| | | **Total** | **141,727** |

I also tested connectivity under legal adjacent exchanges. At each state I joined two optimal first moves when both orders were legal, optimal, and led to the same state after two moves. Every nonempty first-move graph was connected. To justify this test, induct on remaining length. Words sharing a first move are connected by the successor result. Each graph edge connects two such sets by taking the same optimal continuation after the two orders. Hence connectivity proves that all optimal words in that finite instance are connected. This test does not require enumerating all words.

### COMPUTED — CORRECT — Labelled search, line 180 and `programs/check.py` lines 104–193

I represented the shared root by one token type and each other coin by its index and branch. I generated moves by trying to remove their required tokens, retained all maximizing labelled multisets, and followed every maximizing edge from each root start. The numbers below count distinct states across the indicated starts.

| Branches | Values \(n\) | Reachable | On maximizing paths |
|---:|---:|---:|---:|
| 2 | 1–16 | 2,177 | 690 |
| 3 | 1–12 | 1,710 | 408 |

All root maxima and projected multisets agreed with the classical calculation. At every visited maximizing position local stability agreed with projected stability. Every maximizing multiset used at most one branch for combines of index at least two. For two branches at seven and fifteen I obtained four labelled multisets at each value, with exactly two classes at each value under permutation.

I additionally computed interchange classes recursively. For each optimal first move I made one node per interchange class of the successor’s optimal suffixes. I joined nodes for \(qu\) and \(uq\) whenever both orders were optimal and ended at the same labelled state with the same remaining suffix class. Exchanges inside a suffix are already accounted for by induction, and any exchange changing the first move occurs in the first two places. Thus the connected components are precisely the interchange classes. I marked a component when it admitted a projected priority first move followed by a marked suffix, starting with the empty terminal word. Every class on the maximizing paths in both rows had such a representative. At two branches and \(n=7,15\) there were four classes at each start before quotienting by branch permutations.

### COMPUTED — CORRECT — Replays, controls and saved output, line 182 and `programs/check.py` lines 196–242

I independently replayed both endings at seven and all four endings at fifteen, including the avoidance test in the reversed order. I also checked the four- and six-coin words. The six negative controls have the stated reasons for rejection.

| Control | Reason |
|---|---|
| Split \(2_A2_B\) on \(A\) | Only one input is on \(A\). |
| Combine \(4_A5_A\) on \(B\) | Neither required input is on \(B\). |
| Finish seven with \(C_{1,B}\) and expect \(2_A4_A\) | The result is \(2_B4_A\). |
| Avoid the lazy state with the canonical ending at fifteen | Step 22 has projection \(2,4,5\). |
| Use two copies at \(c=2,r=3,i=2\) | Input value six differs from output value nine. |
| Claim \(C_1^3S_2C_3\) is longest at six | It uses five moves, and six are attainable. |

For the last control, \(6R\to 3F_2\) by three \(C_1\)'s, then \(S_2\) gives \(F_1+F_2+F_3\). Playing \(C_3\) gives \(F_1+F_4\) directly. Playing \(C_2\) gives \(2F_3\), then \(S_3\) gives \(F_1+F_4\). Both endpoints are terminal. The latter play follows the priority rule, proving the maximum is six.

I checked the five listed SHA-256 digests and executed the release Python program read-only with bytecode writes disabled. Its standard output agreed byte for byte with all 23 lines of `output/check.txt`. The release checks use integer arithmetic, and the proofs require no extrapolation from the tested ranges.

## 6. What failed

**PROVED — CORRECT as delimited in the draft.** Two stronger interpretations fail. Arbitrary labelled duplicate-only choices can strand a projected duplicate at four, and actual visitation of the lazy projection fails at fifteen. The explicit plays above settle both. The seven-coin example rules out labelled vector and labelled lazy-state uniqueness even under a global relabelling.

**COMPUTED — CORRECT.** I found no discrepancy in the reported search ranges, totals, example classes or saved output. My first separate replay harness incorrectly required the two-move prefix \(C_{1,A}^2\) at four to be terminal. It has exactly the child \(S_{2,A}\). I corrected that assertion and reran the examples successfully.

**PROVED — CORRECT.** I found no missing mathematical case requiring a repair. The most delicate inference is at line 128. The descending duplicate sequence there is used in the classical projection only. The contradiction comes from leaving the original combine first after extracting the higher splits. This avoids assuming that two coins on different branches can be split together.

## 7. What I did not check

- **OPEN.** I did not analyze unequal coefficients, other choices of generalized moves, or maxima conditional on a fixed terminal branch tuple.
- **COMPUTED — Limits.** I did not enumerate states beyond the ranges in the tables, every individual exchange sequence, or arbitrary labelled starting configurations outside the searches from root coins. I did not run the shell wrapper in the read-only release folder because it creates a temporary file there. I checked the hashes and compared the Python output in memory.
- **OPEN — Documentary limits.** I checked the cited question, definitions and relevant arguments. I did not audit every theorem in the source papers, independently reconstruct the search history at line 190, or verify the draft’s authorship and review-history statements.
