# Independent referee report on *The sharp onset of linearity for the equidistant dimension of corona products*, version 1

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on version 1 of [AMR-2026-279](../papers/corona-linearity/paper.md) in a separate session of the same kind of system as the author. The reviewer confirmed the starting order and both sharpness families and independently checked the finite comparisons. No repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The heading is moved above the verdict or supplied where absent. The version reviewed is identified. The original verdict and line numbers refer to that text. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `96b33a8d6b1db98ed3f95576faf93070f42571d3f42441e7c19ce454d6725e36`.

CORRECT

## Results

- **PROVED — CORRECT** (abstract, line 9, and lines 17–23, 40–61). The eventual line holds for every positive integer \(t\ge T\). The exact starting order in §2 is correct, including ties. The strict cutoff can be reduced from \(T\) to \(T-1\).
- **PROVED — CORRECT** (lines 65–85). For every \(s\ge2\), infinitely many connected bases have \(T=s\) and miss the eventual line by exactly one at \(s-1\). This rules out any further uniform reduction.
- **PROVED — CORRECT** (lines 89–136). Every pair of integers \(p>s\ge9\) occurs as the two terms in the minimum defining \(T\), with first equality at \(s\).
- **COMPUTED — CORRECT** (lines 138–146). I independently reproduced all 2,313 small-base comparisons, 28 direct family comparisons, 25 first-family relation checks, 63 expanded graphs, 885 second-family order comparisons, and both changes to the directed test. The released program also reproduced the saved output byte for byte.
- **OPEN** (line 154). The report leaves the case \(p=r+1\) unresolved. Neither sharpness construction has those parameters.

## 1. Source, definitions and question

**PROVED — CORRECT** (lines 13–23, 34, 85, 150).

I read the relevant definitions, theorem statements, examples and concluding question in the [source paper, §§2–3](https://arxiv.org/pdf/2602.23884v1#page=3), [Theorem 4.4](https://arxiv.org/pdf/2602.23884v1#page=18), [examples on pp. 19–21](https://arxiv.org/pdf/2602.23884v1#page=19) and [§6, p. 25](https://arxiv.org/pdf/2602.23884v1#page=25). I also checked [the conference version, Theorem 16, p. 4](https://crises-deim.urv.cat/publications/pdf/id/1313#page=4).

The source treats \(K_1\) separately at the beginning of §3 and then takes a connected base of order at least two. The manuscript uses the same scope and positive attachment orders. The witness in Definition 2.1 belongs to the selected set and may depend on the outside pair. The bisector in Definitions 2.3–2.4 uses all base vertices. Definition 3.5 puts the extra unit of distance on the \(X\setminus Y\) side. Definition 3.9 minimizes the intersection over two vertex covers of \(\widehat G\) satisfying this ordered condition.

Both cited theorem statements use \(t>T\). The threshold uses \(\beta^*(G)\). The manuscript also correctly identifies the discrepancy between the printed intercept bound in Theorem 4.4 and its proof. The argument below derives the intercept independently.

The question on p. 25 asks about reducing the threshold beyond which linearity holds. Line 21 preserves that wording with the displayed minimum abbreviated. The source’s equation (9) gives \(6\) at \(t=1\) and \(t+6\) at \(t\ge2\), equivalent to the minimum in line 85. The Figure 5 discussion gives \(4t+4\) through order two and \(3t+7\) thereafter. The manuscript describes the two failure ranges correctly.

## 2. Reduction and exact starting order

### Whole copies and the directed condition

**PROVED — CORRECT** (lines 27–38).

For a selected set \(S\), let a block consist of a base \(a\) and its copy \(H_a\). Every block meets \(S\), since any exterior vertex is one step farther from a copy vertex than from its base.

Choose a minimum \(S\) minimizing the number of selected copy vertices. Suppose \(z\in S\cap V(H_a)\) and \(x\in V(H_a)\setminus S\). Replace \(z\) by \(a\), adding \(a\) only if needed. For two remaining outside vertices exterior to \(H_a\), any lost witness \(z\) can be replaced by \(a\), since both distances decrease by one. Inside \(H_a\), the base witnesses every pair.

For \(v\in V(H_a)\) now unselected and \(y\) outside the block, the distance from \(v\) to \(y\) is \(1+d(a,y)\), independent of \(v\). If it is two, \(a\) witnesses the pair. If it exceeds two, no vertex of \(H_a\) could have witnessed the old outside pair \(x,y\), since distances within \(H_a\) in the corona are at most two. An old exterior witness still works because its distances to \(x\) and \(v\) agree. This includes \(v=z\). The replacement contradicts minimum size or the secondary minimum. For \(t=1\) a partial copy is impossible from the outset.

Let \(A\) index unselected copies and \(B\) unselected bases. The block condition gives \(A\cap B=\varnothing\). For vertices in different blocks, the distance equals the base distance plus one for each endpoint in a copy. Thus two omitted bases, or vertices from two different omitted copies, require a base bisector. A bisector for distinct indices lies in neither endpoint block and lifts to any selected vertex of its block. Two omitted vertices in one copy have their selected base.

For \(b\in B\) and \(v\in H_a\) with \(a\in A\), a selected vertex in \(H_b\) has distances \(1\) and at least \(3\). At \(a\) the only selected vertex is the base. At every other possible witness block the witness’s own offset cancels. Consequently the exact condition is
\[
\exists w\in V(G)\qquad d(w,b)-d(w,a)=1.
\]
When \(w=a\), the selected base works. The choice \(w=b\) cannot satisfy the equation. This proves necessity and sufficiency for disjoint \(A,B\) independent in \(\widehat G\). It also verifies the complement orientation in line 34.

### Optimization, ties and the boundary

**PROVED — CORRECT** (lines 40–59).

Write \(p=\alpha(\widehat G)\), \(\beta=n-p\), and let \(f(j)\) be the maximum feasible \(|B|\) for \(|A|=j\). Subsets of a maximum independent set paired with the empty set realize every \(0\le j\le p\). With \(q=f(p)\), counting omitted vertices yields
\[
\xi(G\odot H)=n(t+1)-\max_{0\le j\le p}\{jt+f(j)\}.
\]
The term with \(j=p\) gives \(L(t)=\beta t+n-q\). It wins or ties exactly when
\[
ht\ge f(p-h)-q \qquad(1\le h\le p).
\]
Hence the first positive order of equality is
\[
\tau=\max\left\{1,\max_{1\le h\le p}
\left\lceil\frac{f(p-h)-q}{h}\right\rceil\right\}.
\]
Every inequality persists as \(t\) increases. In particular, first equality and permanent equality begin at the same order.

Complementation gives \(|X\cap Y|=n-|A|-|B|\), so
\[
p+r=n-\beta^*(G)=\max_j(j+f(j)).
\]
Taking \((|A|,|B|)=(p,0)\) and bounding both sizes by \(p\) gives \(0\le r\le p\). For \(h\ge1\),
\[
f(p-h)\le\min(p,r+h)\le h\min(p,r+1)=hT,
\]
since \(p\le hp\) and \(r+h\le h(r+1)\). This proves \(\tau\le T\), even when the comparison is a tie. When \(r=p\), attaining \(2p\) forces both sizes to be \(p\), giving \(q=p\) and \(\tau=1\). For \(T=1\) the positive-order restriction already gives \(\tau=1\).

**PROVED — CORRECT** (line 61). If \(r<p\) and \(T\ge3\), then \(r=T-1\). Failure at \(T-1\) requires some \(h\ge1\) with
\[
q+(T-1)h<f(p-h)\le T-1+h.
\]
Equivalently \(q+(T-2)(h-1)<1\). Integrality forces \(q=0\) and \(h=1\), giving \(f(p-1)=T\). Conversely those values make the comparison fail at \(T-1\). The restriction \(T\ge3\) is used precisely to force \(h=1\).

## 3. Sharpness for every threshold

**PROVED — CORRECT** (lines 65–85).

Take \(s,d_0\ge2\), a vertex \(u\), and disjoint sets \(C,D,F\) of sizes \(s,d_0,s-1\). Form cliques on \(C\cup\{u\}\) and \(D\cup\{u\}\), join \(D\) completely to \(F\), and add no other edges. The graph is connected of order \(2s+d_0\).

For \(c\in C,f\in F\), witnesses in \(u,D,c,C-\{c\},f,F-\{f\}\) give respectively the distance pairs
\[
(1,2),(2,1),(0,3),(1,3),(3,0),(3,2).
\]
The last group is empty for \(s=2\). No pair in this list has equal coordinates. Every other nonadjacent pair is at distance two and has a midpoint. Every edge has a common neighbor, including a \(D,F\) edge because \(d_0\ge2\). Thus \(\widehat G\) consists of \(K_{s,s-1}\) between \(C,F\) and \(d_0+1\) isolates.

Its unique maximum independent set is \(M=\{u\}\cup C\cup D\), giving \(p=s+d_0+1\) and \(\beta=s-1\). For any \(f\in F\), the distances to \(f,u\) from \(u,C,D,f,F-\{f\}\) are respectively
\[
(2,0),(3,1),(1,1),(0,2),(2,2).
\]
No difference is one. Since \(u\in M\), this proves \(q=0\).

Take \(A=\{u\}\cup D\cup F\), \(B=C\). For \(a=u\) use \(w=u\). For \(a\in D\cup F\) use any \(w\in D-\{a\}\), giving \(d(w,c)=2\) and \(d(w,a)=1\). The partition has sizes \(p-1,s\), so \(\beta^*=0\) and \(T=s\). For \(|A|\le p-1\),
\[
t|A|+|B|\le(t-1)(p-1)+n,
\]
with equality for the partition, including at \(t=1\). The sole remaining maximum score is \(pt\). Subtraction gives
\[
\xi(G\odot H)=\min\{(s-1)t+n,\ st+s+d_0\}.
\]
The second expression minus the first is \(t-s\). This proves the claimed deficit and tie, and varying \(d_0\) gives distinct orders. In the smallest case \(s=d_0=2\), the values at \(t=1,2,3,4\) are \(6,8,9,10\).

## 4. Prescribed unequal terms

**PROVED — CORRECT** (lines 89–120).

Use the path \(0,\ldots,8\) with additional neighborhoods \(N(9)=\{2,3\}\), \(N(10)=\{6,7\}\), \(N(11)=\{6,8\}\). The three possible detours between path neighbors cost two steps and replace path segments of lengths \(1,1,2\). Thus path distances are unchanged. Distances from an added index to a path index are one plus the shorter distance from its two neighbors. The three distances between added indices in order \(9,10\), \(9,11\), \(10,11\) are \(5,5,2\).

**COMPUTED — CORRECT** (lines 101–118). I obtained the following complete rows by breadth-first search, testing absence of \(0\) and \(1\) in \(\{d(w,i)-d(w,j):w\in V\}\) for \(j\ne i\).

| \(i\) | \(E_i\) | \(D_i\) |
|---:|:---|:---|
| 0 | 1,3,7,9,10,11 | 2,6,8 |
| 1 | 0,2,6,8 | 5,7,10,11 |
| 2 | 1,5,7,10,11 | 0,4,6,8 |
| 3 | 0,4,6,8 | 1,5,7,10,11 |
| 4 | 3,5,7,10,11 | 0,6 |
| 5 | 2,4,6,9 | 3,11 |
| 6 | 1,3,5,11 | 2,4,8,9 |
| 7 | 0,2,4,8,9 | 1,3,5,11 |
| 8 | 1,3,7 | 0,2,4,9 |
| 9 | 0,5,7,10,11 | 1,4,6,8 |
| 10 | 0,2,4,9 | 1,3,5 |
| 11 | 0,2,4,6,9 | 1,3,5 |

**PROVED — CORRECT** (lines 120–136). Replace the indices by independent classes of sizes
\[
(p-5,1,1,s-8,1,4,1,1,1,1,1,1)
\]
and join adjacent classes completely. For \(p>s\ge9\) all classes are nonempty and their sizes sum to \(p+s\). Projecting walks and lifting shortest paths preserves distances between different classes. Distinct members of one class have distance two and equal distances to every third vertex. They admit a bisector and neither directed difference one.

For two different classes at distance \(\delta\), an extra vertex in an endpoint class can introduce equality only for \(\delta=2\) and directed difference one only for \(\delta=1,3\). A midpoint already handles distance two. At distance one use the endpoint nearer the witness, and at distance three use the internal path vertex one edge from that endpoint. This covers both orientations. All original witnesses lift, so the table applies for arbitrary positive class sizes.

Outside class 0 the groups
\[
\{1,2\},\{3,4\},\{5,9\},\{6,11\},\{7,8\},\{10\}
\]
allow at most one index each, giving weight at most \(1+(s-8)+4+1+1+1=s<p\). With 0 present, the only other candidates are \(2,4,5,6,8\). Omitting 5 gives at most \(p-5+4=p-1\). Including 5 eliminates \(2,4,6\), leaving the unique full maximum \(M=\{0,5,8\}\) of weight \(p\).

For outside indices \(1,2,3,4,6,7,9,10,11\), respectively, one may take
\[
5,0,5,0,8,5,8,5,5
\]
in \(D_i\cap M\). Thus \(q=0\). One representative each from \(0,7,9\) forms a triangle in \(\widehat G\), forcing \(\beta^*\ge1\). The independent supports
\[
A=\{0,2,4,6,8\},\qquad B=\{1,3,5,7,10,11\}
\]
have weights \(p-1,s\), leave only 9 uncovered and satisfy \(D_i\cap A=\varnothing\) for every \(i\in B\). Therefore \(\beta^*=1\), \(\beta=s\), and \(r+1=s\).

For \(|A|\le p-1\) the score is at most \((t-1)(p-1)+p+s-1=pt+s-t\), attained by the displayed pair. The score at \(p\) is \(pt\). Consequently
\[
\xi(G\odot H)=st+p+s-\max(0,s-t),\qquad \tau=T=s.
\]
At the smallest parameters \(p=10,s=9\), the order is \(19\), and the values at \(t=8,9,10\) are \(90,100,109\). The eventual line gives \(91,100,109\).

## 5. Numerical and program audit

**COMPUTED — CORRECT** (`paper.md`, lines 140–146, `programs/check.py`, lines 5–224, and `output/check.txt`).

I wrote `audit.py` independently from the definitions before reading the released checker. For direct minimization I indexed all unordered pairs in the actual corona. Each candidate vertex resolves a pair by being an endpoint or by having equal distances to its endpoints. For unresolved pairs \(U\), choose one pair and minimize \(1+\mathop{\mathrm{opt}}(U\setminus R_w)\) over vertices resolving it, where \(R_w\) is the set resolved by \(w\). The empty state costs zero. A branch leaving a superset of another branch’s residual pairs can be discarded by monotonicity. I memoized these states.

For the independent base calculation I used two choices per vertex or class, one for each side. I put conflicts within each side for empty bisectors and across sides for overlap or a forbidden directed test. Including or excluding a choice, removing its neighbors on inclusion, gives the best second weight for each attainable first weight. This differs from the release’s enumeration of pairs of independent supports.

| Scope | Independent result |
|---|---|
| Connected labeled bases of orders \(2,3,4,5\) | \(1,4,38,728\), totaling 771 |
| \(K_1,K_2,\overline K_2\) on those bases | 2,313 direct agreements |
| \(2\le s,d_0\le6\) | 25 relation and optimum-profile checks |
| \(2\le s\le4,\ 2\le d_0\le3\), complete and edgeless attachments at \(s-1,s\), plus orders 3 and 4 for \((2,2)\) | 28 direct agreements, including all 12 deficits of one |
| \(9\le s\le17,\ s<p\le20\) | 63 expanded graphs, both relations checked on every vertex pair |
| \(1\le t\le s+2\) in that range | 885 weighted objective agreements |

**PROVED — CORRECT** (`programs/check.py`, lines 34–76, 89–117, 195–211). The release can discard a requirement containing another because meeting the smaller one meets both. A disjoint packing lower-bounds the required number of selections. With a positive cap, reaching the cap by this bound justifies returning the cap. At cap zero a nonempty instance returns zero at its first packed requirement. For all other cases the recursion explores every way to hit the first requirement, tightening the cap as it goes. The initial cap is feasible since selecting all vertices works.

In the weighted search, class filling preserves every cross-class test and a class cannot be split between sides. Positive weights justify filling for the objective, maximum first size, \(q\), and maximum total size. An optimal filled support also witnesses any failure of the eventual line. Thus optimizing over filled supports suffices for the claimed starting order, even though it need not tabulate every partial-class choice at fixed cardinality.

**COMPUTED — CORRECT** (release and transcript). I ran the released Python program with assertions enabled and compared its output byte for byte with `output/check.txt`. The comparison succeeded. All five SHA-256 entries matched.

## What failed

**COMPUTED — CORRECT** (lines 143–146). The three deliberate attempts to break the result behaved as reported.

- At \(t=s-1\), all 12 first-family direct comparisons rejected equality with the eventual line by exactly one.
- After removing \(\{8,11\}\), the differences \(d(w,10)-d(w,8)\) for \(w=0,\ldots,11\) are \((-1,-1,-1,-1,-1,-1,-1,0,2,-1,-2,-1)\). Before deletion \(w=11\) gives \(2-1=1\). The deletion removes that witness and leaves no replacement.
- Reversing the directed condition at \((p,s)=(10,9)\) gives \(q=3\). For the unique maximum \(M=\{0,5,8\}\), the reversed condition excludes outside indices in \(D_0\cup D_5\cup D_8\), leaving exactly \(1,7,10\). These three singleton classes are independent. The original direction gives zero.

I found no missing mathematical case, failed estimate, unsupported abstract claim or discrepancy in the reported computational ranges.

## What I did not check

**OPEN — Scope of review.** I did not resolve the additional question at line 154 about \(p=r+1\). I did not independently reconstruct the drawings in Figures 4 and 5, audit every result in the source papers, or repeat the search record at line 152. I ran the Python checker and verified the manifest separately, without running the wrapper that creates a temporary file in the read-only release folder. I did not directly minimize on the large §4 coronas or enumerate every attachment graph. The all-orders and all-attachments conclusions follow from the proofs above.
