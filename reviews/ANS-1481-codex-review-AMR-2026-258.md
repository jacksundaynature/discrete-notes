# Independent referee report — The reset threshold of the completed Figure 3 family, earlier draft

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-258](../papers/figure-three-reset-threshold/paper.md) in a separate session of the same kind of system as the author. The reviewer found a wrong cost label in Section 3. A further separate OpenAI Codex session verified the corrected cost, the expanded comparisons, the finite-state argument and the small cases. The full revision was not reviewed again. The reviewer’s own verification programs are not included. The original heading is placed above the verdict and the version reviewed is identified. Operator names use mathop with roman letters where present. This editorial note and a final newline are added. Progress lines are dropped and local paths and request numbers are neutralized where present. Line references and verdicts refer to the text reviewed. SHA-256 of the original report: `ce23568c248070b4402c9e0a53420429c16b6697bd6e18dccfcb46c31ee91f86`.

WRONG

**PROVED — WRONG as printed, with a one-character repair.** The label \(q\) in `paper.md:51` is \(3p^2-2\). The printed value \(3p^2-3\) contradicts the next line. At \(p=6\), the chain reaches \(T_p[m]\) at label 106, while the printed formula gives 105. Replace the final `-3` on line 51 by `-2`.

**PROVED with computation — CORRECT after that repair.** The reset threshold is
\[
\mathop{\mathrm{rt}}\nolimits(\mathcal A_p)=3p^2+4p-1
\qquad\text{for every integer }p\ge3.
\]
The chain lengths and the programs already use the correct count. I found no further gap in the lower bound, the upper word, or the division into parameter ranges.

**COMPUTED — CORRECT.** Both supplied programs reproduced their saved outputs byte for byte. My independent forward search covered \(3\le p\le11\). My independent inverse-image calculation checked the prescribed targets, costs, stage endpoints and missing-state witnesses for \(6\le p\le64\). I also checked the proposed word and its last-letter deletion for \(3\le p\le64\).

## 1. Question, definitions and upper word

### CORRECT — PROVED. `paper.md:9–26,55–61,157`

I compared the question with the second question in §6 of Wang and Dong. It asks whether the construction attains the minimum reset length for every parameter in the completed family. The source uses right actions, \(3p\) states and \(p\ge3\). The report locally uses \(n=2p\) for an exceptional **index**. This change of notation is consistent throughout the transition rules. [Wang and Dong, §§1–2 and §6](https://arxiv.org/html/2610.07044v2)

In particular, the \(a\)-matching ends at \(2p-2\) before the three exceptional arrows. The \(b\)-matching ends at \(2p-1\) before the arrow \(2p\mapsto2\). At \(3p-1\), odd \(p\) gives a \(b\)-swap and an \(a\)-loop, while even \(p\) gives an \(a\)-swap and a \(b\)-loop. The first \(b\)-pair includes 0. These agree with the source's Table 1. At \(p=3\) the outer \(a\)-interval consists only of state 8, which is fixed, and \(b\) swaps 7 and 8. Thus the smallest case also follows the stated convention. [Wang and Dong, §2, Table 1](https://arxiv.org/html/2610.07044v2#S2)

The only collisions of single-letter images arise from \(4a=(n+1)a=3\) and \(3b=nb=2\). The remaining arrows have distinct images within each letter and avoid those two respective targets. The marked-state result quoted on line 26 agrees with Theorem 2 of the source. The reset argument works independently of that result. [Wang and Dong, §3](https://arxiv.org/html/2610.07044v2#S3)

Writing \(c=ba\) and \(u=ab\), the inverse main path, read in reverse, gives
\[
c^p u^{p-1}a^4c^{p-2}
\left(\prod_{j=2p-2,\,2p-3,\,\ldots,\,p} ac^j\right)u^p
\]
with the product in the displayed order. Indeed, \(G\) contributes \(c^p\), \(F\) contributes \(u^{p-1}\), the three extra \(a\)'s join the first \(a\) of the reversed \(T_p\), and the other \(p-1\) interstage letters precede the reversed runs of lengths \(2j\). The last reversed run is \(T_0\), giving \(u^p\). This agrees with Proposition 3, equation (14), including the target 2. Its length is
\[
(6p-2)+\sum_{j=p}^{2p-2}(2j+1)+2p
=(6p-2)+(3p-1)(p-1)+2p=L.
\]
The source states this upper bound and gives the eight exact values for \(3\le p\le10\). [Wang and Dong, §§4–5](https://arxiv.org/html/2610.07044v2#S4)

## 2. Lower-bound principle and main-path cost

### CORRECT — PROVED. `paper.md:28–32`

For every \(y\in Q\), the inverse image of \(\{y\}\) under the empty word has an entry of label zero. Suppose the inverse image under \(w\), with \(|w|=j\), lies in an entry \(S\) of label \(d\le j\). For \(j+1<L\) and either letter \(c\),
\[
I_{cw}(\{y\})=I_c(I_w(\{y\}))\subseteq I_c(S)\subseteq R,
\qquad d(R)\le d+1\le j+1.
\]
Thus every word of length less than \(L\) has each singleton inverse image contained in a proper entry. Resetting to \(y\) would give the whole set as that inverse image. This proves the claimed lower bound, including resets to states other than 2. Multiple occurrences and edges going to lower labels cause no problem.

### WRONG — PROVED. `paper.md:48–52`

Line 51 reads

> `q=n+\sum_{k=1}^{p-1}(n+2k-1)+1+m=3p^2-3`

The chain definition on lines 42–48 gives
\[
\begin{aligned}
q
&=n+(p-1)n+\sum_{k=1}^{p-1}(2k-1)+1+(n-4)\\
&=(p+1)2p+(p-1)^2-3\\
&=3p^2-2.
\end{aligned}
\]
Hence line 52 gives \(q+3+(n-2)+n=3p^2+4p-1\) with the corrected \(q\). Substitution of the printed value gives \(L-1\).

For a complete boundary example, at \(p=6\) the seven \(T\)-lengths are \(12,12,14,16,18,20,8\). Their sum is 100. Six interstage steps give 106. The three \(a\)'s, ten steps of \(F\), and twelve steps of \(G\) give \(106+3+10+12=131\). The printed \(q=105\) would give 130. The program determines the costs from the lengths, so the repair requires no change to the certificate.

## 3. Coverage and properness

### CORRECT — PROVED with computation. `paper.md:38–46,65–107,117–135`, `programs/cover.py:28–47,77–224,227–296`

I checked the following points in translating the certificate into proof obligations.

- **Initial sets.** Only \(\{2\}\) under inverse \(b\) and \(\{3\}\) under inverse \(a\) need double fibers. These are \(T_0[1]\) and \(Z[1]\). Every empty or singleton inverse image lies in a label-zero singleton.
- **Stage induction.** The block at \(k=0\) is exactly \(\{1,n\}\). The first four cases check both inclusions at the \(T_k\) endpoint. The next seed is the inverse \(a\)-image of the preceding block. Hence induction gives the actual endpoints for \(0\le k<p\), and the fifth case starts from \(I_a(X_{p-1})\). The auxiliary \(k\) is free in case 0, so the predicate for \(D_0[2]\) remains valid at \(k=1\). The last two cases both use \(k=p-1\), allowing the saved tail predicates to be reused. At the boundary \(p=6\), the middle case includes \(k=2,3,4\), with \(k=5\) handled separately.
- **Interior positions.** With \(a=0,b=1\) and first letter \(f\), the next alternating letter at \(t\) is \(f+t\bmod 2\). For \(t>0\) the repeated letter is \(f+t-1\bmod 2\). The even and odd guards in `Chain.__init__`, `close` and `repeats` implement exactly this partition. The two inclusions establish equality for the alternating step. The repeated-letter test uses inclusion in the previous entry outside the explicit overrides. The observations about \(a^2,b^2\) alone would be insufficient to justify every default. The tests directly check them.
- **Forks and endpoints.** `fork` checks the direction and links the parent to position 1. `link` checks index ranges, destination domain, cost and distinctness of overridden positions. I matched the four rows on lines 69–72, the ten rows on lines 78–87 and the repeat table on lines 98–103 to `stage`, `late` and `finish`. In particular, the last \(A_{p-1}\) position forks to \(R[1]\). The alternating exit there still goes to \(T_{p-1}[n-5]\). The \(k=1\) choices take precedence only where \(p-k>1\), as \(p\ge6\).
- **External positions.** For \(k<p\), the length of \(T_k\) is even and its first letter is \(b\), so its repeat at the end is \(a\). This is exactly the next seed. The extra inverse \(a\) there is checked against the previous block. The external repeat at \(V[1]\) is \(b\) and goes to \(H[1]\). The remaining external position is \(G[n]\) at \(L\). The only alternating exits left without a specified proper target are \(P[2]\) and \(U[1]\), where the next cost permits \(Q\).
- **Final steps.** The one-step chains `E,I,O` encode \(E_1,E_2,E_3\). At these endpoints the repeated \(a\) goes to \(E_2,E_3,E_2\) respectively. The \(b\)-edges are the start of \(J\), the exit to \(H[1]\), and the start of \(F\). The shared seeds at the other forks inherit both parent choices. The final check requires membership of every \(x<3p\) in \(G[n]\).

These checks exhaust both letters at every required entry. The construction of candidates in `guess` can truncate an unfolded walk without creating an unchecked assumption. For each legal parameter tuple the seed equality fixes position zero, and the checked recurrence fixes every successive position uniquely.

### CORRECT with the corrected \(q\) — PROVED. `paper.md:109`, `programs/cover.py:102–148,207–216,227–240,280–288`

The cost of \(D_0[2]\) is \(m+3+2=m+5\). The source \(C_1[*]\) has absolute cost \(n+1+m+2+n-3=2n+m\), so the return satisfies the inequality. The \(T_{p-1}\) length is \(2n-4\), giving \(2n-3\) steps from its start to \(T_p[0]\). Relative to \(T_{p-1}[0]\), the start of \(R\) costs \(m+n-1\). Thus
\[
d(R[0])=q-m-(2n-3)+m+n-1=q+2-n.
\]

| Source | Cost | Target | Cost |
|---|---:|---|---:|
| \(R[n]\) | \(q+2\) | \(H[3]\) | \(q+3\) |
| \(V[1]\) | \(q+1\) | \(H[1]\) | \(q+1\) |
| \(Y[p]\) | \(q+p-1\) | \(H[p-1]\) | \(q+p-1\) |
| \(V[p]\) | \(q+p\) | \(H[p]\) | \(q+p\) |

The next alternating letter after \(Y[p]\) is \(b\) for odd \(p\) and \(a\) for even \(p\). For \(V[p]\) the choices reverse. The two parity predicates in `tails` implement these cases. Finally, \(G[0]\) has label \(L-n\), giving \(d(P[2])=L-n+n-3+2=L-1\) and \(d(U[1])=L-n+n-2+1=L-1\).

### CORRECT — PROVED with computation. `paper.md:111`, `programs/cover.py:150–153,176–185,196–197,218–219,235–237,274–279`

If any position equals \(Q\), every later inverse image along that chain equals \(Q\), since each letter is total. Thus omission of one legal state at the end proves properness back to the seed. I checked the code's witness assignments against the entire list on line 111, including the exception for \(A_{p-1}\), the two moving witnesses for \(Y,V\), and \(G[n-1]\) in place of the full endpoint. The three consecutive inverse steps also preserve fullness, so the \(E_3\) test covers \(E_1,E_2\). In fact \(2a^3=1\), making the \(E_3\) witness a direct consequence of the \(T_p[m]\) witness.

## 4. Uniform finite-state verification

### CORRECT — PROVED. `paper.md:115–141`, `programs/bits.py:8–86,90–145`, `programs/cover.py:7–46,83–97`

For a length-\(h\) input with digit columns \(d_i\), let \(z_h\) be the carry for the affine form \(s+v\cdot y\). The invariant is
\[
s+\sum_{i<h}2^i v\cdot d_i=2^h z_h+r_h,\qquad 0\le r_h<2^h.
\]
It holds initially with \(z_0=s,r_0=0\). Dividing \(z_h+v\cdot d_h\) by 2 with floor quotient supplies the new carry and the next remainder bit. This proves the sign and parity tests even for negative coefficients. The empty input represents zero and uses the constant's parity. If \(M=\sum |v_i|\), then \(|z_{h+1}|\le(|z_h|+M+1)/2\), giving a finite carry range.

For simultaneous substitution, the two low bits emitted at each step are precisely the digits of the substituted forms by this invariant. The high two input bits of each alphabet symbol preserve \(p,k\). A negative terminal carry implies that the corresponding argument is negative. Otherwise, continuing with zero columns emits the remaining bits and terminates. Thus `at` also handles a substituted position or state needing more bits than the original tuple. Time zero, \(t-1\) at the first positive position, and terminal unmatched states all fall within these rules.

`machine` appends every unseen successor to the list being traversed, so induction on word length gives reachability of every represented state and exhaustiveness of the traversal. Refinement retains the previous class and the 16 successor classes. It can only split existing classes until the partition stabilizes. At stability, equal classes have equal outputs and equal successor classes for each symbol, proving agreement on every finite input by induction. The first representative retains the initial class. A rejecting self-loop on every input has empty language, justifying its use in intersection. Complementation and the product then implement the stated Boolean operations.

Every natural tuple has a padded low-bit-first word. Consequently an accepting reachable state of `valid & domain & ~conclusion` is equivalent to a counterexample. The unrestricted variables in an individual check do not impose a bound on the other variables. The guard \(x<3p\) is appropriate because `pre` evaluates the outgoing transition at each possible source \(x\); the rules in lines 28–46 give an image in \(Q\) for every such \(x\). The checks on costs and indices are independent of \(x\), and \(Q\) is nonempty.

### CORRECT — COMPUTED. `paper.md:143`, `programs/cover.py:156–224,291–297`, `output/cover.txt:1–7`

I reran the five stages with assertions enabled. The cumulative counts were \(63,153,245,388,589\). The deliberately false shortened endpoint was rejected before the first count. The failing call raises before incrementing the counter.

I also evaluated the membership machines at every chain position for \(p\in\{6,7,8,11,16,17\}\) over the applicable auxiliary indices. From each seed I formed the next set by scanning the independently constructed transition table and retaining exactly the states whose images belonged to the current set. These sets agreed with the decoded predicates. This finite comparison supplements the all-parameter calculation above.

The stage induction, properness checks and two-letter coverage give the lower bound for \(p\ge6\). Since \(G[n]=Q\) is reached from \(\{2\}\) by the inverse letters of the displayed word, the same calculation gives the upper bound.

## 5. Finite cases, examples and reproduction

### CORRECT — PROVED and COMPUTED. `paper.md:147–151`, `programs/direct.py:5–39,112–130`, `output/direct.txt:1–10`

I constructed the two transition arrays from the original pairs and the exceptional arrows, starting with identity arrays so unmatched states are fixed. My forward search used a queue of subsets with their distances and a set of previously discovered subsets. I finished expanding the whole preceding layer before counting the first singleton layer.

Every discovered set at distance \(d\) is the image of a length-\(d\) word. Conversely, the prefix ending at any intermediate set of a shortest path must itself be shortest to that set, since replacing it by a shorter prefix preserves the suffix image. Induction therefore places every first-reachable set in its correct layer. The following are my first singleton depths and cumulative numbers of distinct subsets.

| \(p\) | Depth | Subsets |
|---:|---:|---:|
| 3 | 38 | 199 |
| 4 | 63 | 597 |
| 5 | 94 | 1,587 |
| 6 | 131 | 3,951 |
| 7 | 174 | 9,454 |
| 8 | 223 | 21,998 |
| 9 | 278 | 50,157 |
| 10 | 339 | 112,623 |
| 11 | 406 | 249,841 |

The first three rows cover the remaining parameters. The first eight depths agree with the source's §5 table. [Wang and Dong, §5](https://arxiv.org/html/2610.07044v2#S5)

### CORRECT — COMPUTED. `paper.md:151`, `programs/direct.py:42–109,119–130`, `output/direct.txt:11–40`

I generated each inverse step as \(\{i:f_c(i)\in S\}\) using the original state indices. For \(6\le p\le64\) I checked the two specified edges at every positive position below \(L\), the incoming \(a\)-returns at the new \(T\)-seeds, the block formula, endpoint omissions, properness, costs and full endpoint. My distinct label/set counts included 331 at \(p=6\), 976 at \(p=11\), 7,234 at \(p=32\) and 27,794 at \(p=64\).

The supplied direct calculation checks inclusion against a collection of eligible sets. When an eligible set is discarded because a superset is already present, every subset it could cover is still covered. A later replacement by a larger set preserves this property. At depth \(d\) the code has incorporated the sets through \(d+1\), including the singletons at the first iteration. This suffices even when the list retains redundant elements. I reproduced its range \(6\le p\le32\). Separately, forward evaluation for every \(3\le p\le64\) gave \(\{3,2p\}\) before the final \(b\) and \(\{2\}\) afterwards.

### CORRECT — PROVED and COMPUTED. `paper.md:34,153`, `programs/cover.py:167–175`, `programs/direct.py:131–137`

For \(1\le i\le n-2\), \(T_0[i]=\{i+2,n+1-i\}\). The first step gives \(\{3,n\}\). At each subsequent step through \(n-2\) the alternating matchings move the first coordinate up and the second down, with the two elements exchanged if they cross. More explicitly, at odd \(i\) the next inverse letter is \(a\), the first coordinate is odd and the second even. At even \(i\) it is \(b\), the first coordinate is even and the second odd. The exceptional double fibers introduce no further states after the first step in this range.

At \(p=11\), \(n=22\), this gives \(T_0[20]=\{3,24\}\). The preimages of 3 under \(a\) are 4 and 23, and the preimage of 24 is 25. Thus the required set is \(\{4,23,25\}\). My enumeration of all eligible entries through label 21 found just this set at label 21 as a cover. The supplied omission test failed at the stated source when \(C_0\) was removed.

At \(p=6\) the last three sets of \(T_0\) are
\[
T_0[10]=\{3,14\},\quad
T_0[11]=\{2,13\},\quad
T_0[12]=\{1,12\}.
\]
Since \(1\in X_0\) and \(1\notin T_0[11]\), the shortened test fails at \(x=1\), as reported.

### CORRECT — COMPUTED. `README.md:7–18`, `run_checks.sh:1–11`, `output/cover.txt`, `output/direct.txt`

I checked the listed file digests and ran the two Python calculations sequentially, with bytecode writes disabled and output captured in memory. Each output matched the corresponding saved file byte for byte. The supplied shell runner creates a temporary directory inside the release, so I performed the comparisons from the working folder.

## 6. What failed

**WRONG — PROVED.** The terminal constant on `paper.md:51` is off by one. The corrected display is
\[
q=n+\sum_{k=1}^{p-1}(n+2k-1)+1+m=3p^2-2,\qquad
q+3+(n-2)+n=L.
\]
This also makes the absolute labels on line 109 consistent with the chain lengths.

**COMPUTED.** My first independent checker omitted the repeat from \(A_{p-1}[n-1]\) into \(R[1]\). Adding the fork specified on lines 79 and 93 repaired that discrepancy. An early run also reported \(2\in E_3\) at \(p=6\) while reporting \(1\notin T_p[m]\). Those outputs contradict \(2a^3=1\). I split the three inverse steps and checked both membership exchanges \(1\leftrightarrow2\) at each step. The rerun passed throughout \(6\le p\le64\). I could not reproduce the earlier inconsistent output.

## 7. What I did not check

**OPEN — source pagination and historical statements.** I read the versioned HTML source and abstract record. The PDF was inaccessible through the web tool, so I could not independently confirm the page number on line 9. I did not audit the search history on lines 159–161, the original authors' programs, or the thesis cited by the source.

**OPEN — verification limits.** I did not independently implement a second unbounded decision procedure or formally verify the Python runtime. My independent explicit checks stop at the ranges stated above. The all-parameter conclusion uses the audited finite-state computation.
