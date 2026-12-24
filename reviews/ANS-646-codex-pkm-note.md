**Referee report for ANS-646**

I reviewed the frozen note, its programs and recorded outputs, using AMR-2026-062 and AMR-2026-060 as background. Below, `note.md` and program/data references refer to that frozen directory. The note’s SHA-256 is `41d7b3dec209af4be57dcbe923399669ae54db1f56935978be735b744188550d`.

| Item | Verdict |
|---|---|
| Theorem A | **PROVED.** The median argument, oriented-tree argument and counting are correct. |
| Theorem B | **PROVED.** Step (2) is correct; I give the details below. Make the rooting convention explicit. |
| Theorem C: lower bound | **PROVED by an independently repeated finite check.** |
| Theorem C: case coverage and CNF reduction | **PROVED in the direction required for the upper bound.** No omitted case or invalid restriction was found. |
| Theorem C: independently certified equality | **GAP pending the separate UNSAT-certificate check.** The frozen summaries cover all terminal cases, but I did not independently validate their UNSAT answers. |
| Overstatement | No false mathematical claim found. Distinguish five size cases from 23 terminal CNFs, and retain the qualification concerning UNSAT verification. |

For C, the reported GAP concerns computational certification, not the mathematical reduction or case split. The note already discloses the missing certificate verification at line 34.

**1. Theorem A: PROVED**

The halving lemma (`note.md:11–12`) is correct. For disjoint sets of sizes at least \(2t+1\), their selected medians are distinct. Keeping the lower portion of the set with the earlier median and the upper portion of the other set leaves separated subsets, each of size at least \(t+1\). Separation in previously treated orders survives restriction. Iteration gives
\[
2^j+1\longrightarrow 2^{j-1}+1\longrightarrow\cdots\longrightarrow2.
\]
The case \(j=0\) is immediate.

Step (i), at `note.md:15`, is correct: an edge with at least \(2q+1=2^{k-1}+1\) leaves on each side would, by the lemma for the \(k-1\) orders, give two leaves on each side separated in every order. The edge supplies the same quartet in \(T\).

Step (ii), at `note.md:16`, is also correct. Under the no-common-quartet assumption, every edge has a side containing at most \(2q\) leaves. Since \(n>4q\), exactly one side has this property. Orient the edge toward its other side. An orientation of a finite tree has a sink: following outgoing edges cannot continue indefinitely or form a directed cycle. A leaf cannot be a sink, because its incident edge points away from its one-leaf side. Consequently, the sink is an internal vertex of degree three, and each component beyond it contains at most \(2q\) leaves.

Step (iii), at `note.md:17`, has no off-by-one error. At the first occurrence of \(q+1\) leaves from one component, say \(A\), the prefix contains
\[
q+1\text{ leaves of }A,\qquad
\le q\text{ of }B,\qquad
\le q\text{ of }C.
\]
The suffix contains at most \(q-1\) further leaves of \(A\). If it contained at most \(q\) leaves outside \(A\), then
\[
n\le(q+1)+q+q+(q-1)+q=5q,
\]
contrary to \(n\ge5q+1\).

Thus the prefix contains \(q+1\) leaves of \(A\), and the suffix contains at least \(q+1\) leaves of \(B\cup C\). These sets are separated in the first order. Applying the halving lemma to the remaining \(k-2\) orders gives a common quartet, using the edge separating \(A\) from \(B\cup C\). This proves step (iv), `note.md:18`, and hence
\[
\boxed{P_k(4)\le5\cdot2^{k-2}+1.}
\]

The consequences in `note.md:20` are correct. In particular, the caterpillar-only lower bound gives
\[
2^k+2\le P_k(4)\le \frac54\,2^k+1.
\]

**2. Theorem B: PROVED**

The construction and argument at `note.md:41–50` work.

One convention should be added to `note.md:43`: whenever an unrooted extremal tree is used as a rooted substitution block, subdivide any edge and use the new vertex as its root; a singleton is rooted at itself. Suppressing this root recovers the original unrooted tree, so its agreement bound is unchanged. This makes the substitution construction precise.

For the proof, it is useful to formulate the induction for any remaining sequence of distinct normalized types. Its last stage is \(B_1\). At that stage every order restricts to the numerical order or its reversal, so the extremal property of \(B_1\) gives the required bound.

Now suppose a common agreement set \(Y\) meets at least two outer coordinates. Reverse each order when necessary so that the current outer coordinates increase numerically. Reversal preserves every caterpillar quartet.

Step (1), at `note.md:46`, is correct. If a coordinate \(x\) contains two selected leaves and there are selected coordinates \(u<x<v\), the tree displays
\[
yy'\mid uv,
\]
whereas the numerical outer order places \(u\), then \(y,y'\), then \(v\), and therefore displays a different quartet. Hence only the minimum and maximum occupied coordinates can be doubled.

Step (2), at `note.md:47`, is correct. Here is its complete argument.

Suppose three selected leaves \(y_1,y_2,y_3\) belong to one coordinate \(x\), and a selected leaf \(w\) belongs to another coordinate. In the tree on these four leaves, exactly one of the three leaves in the copy is paired with \(w\); call it \(y_1\).

If \(w\) precedes the copy in the normalized orders, agreement forces \(y_1\) to be the first of the three in every normalized order. If \(w\) follows it, agreement forces \(y_1\) to be the last in every normalized order.

Compare \(y_1\) with \(y_2\), and let \(\ell\) be their first differing coordinate below the current outer coordinate. Such a coordinate exists: the leaf words are prefix-free, because a terminating endpoint coordinate is not used by a continuing word. Let \(\varepsilon\) be the current stage’s type and \(\eta\) the type at level \(\ell\). Their comparison in normalized order \(i\) has sign determined by
\[
\eta(i)\varepsilon(i).
\]
Both types have first component \(+\), so this product is \(+\) in the first order. They are distinct, so it is \(-\) in some other order. Thus the relative order of \(y_1,y_2\) reverses between two normalized orders. The leaf \(y_1\) cannot be consistently first or consistently last, a contradiction.

Therefore no occupied coordinate contains three selected leaves.

Step (3), at `note.md:48`, is correct. Choose one representative from every occupied coordinate belonging to \(T_0\). The restricted tree is \(T_0\) restricted to these coordinates, and all normalized orders induce their numerical order. Consequently, at most \(m-3\) such coordinates occur.

Step (4) and the final count, at `note.md:49–50`, are correct. Each occupied \(T_0\)-coordinate contributes one leaf initially. A doubled minimum coordinate excludes \(z\), while a doubled maximum excludes \(z'\). Hence
\[
\mathbf1_{z\in Y}+\mathbf1_{\text{minimum coordinate doubled}}\le1,
\]
and the corresponding inequality holds at the maximum. The total is therefore
\[
|Y|\le(m-3)+2=m-1.
\]

The leaf counts satisfy
\[
x_1=p_{m-1},\qquad x_j=p_{m-3}x_{j-1}+2.
\]
Thus
\[
\boxed{P_k(m)\ge x_q+1.}
\]
The closed form in `note.md:41` is correct. For clarity, when \(m=4\),
\[
x_q=2q+3,\qquad P_k(4)\ge2q+4.
\]
The latter bound is weaker than the caterpillar-only bound when \(k\ge3\).

**Numerical checks.** I independently implemented the construction and checked agreement through graph distances and the quartet four-point condition, without using `agree.cpp` or the author’s checking routines.

| \(m\) | \(k\) | Leaves constructed | Exact maximum agreement size |
|---:|---:|---:|---:|
| 4 | 2 | 5 | 3 |
| 5 | 2 | 12 | 4 |
| 6 | 2 | 29 | 5 |
| 4 | 3 | 7 | 3 |
| 5 | 3 | 26 | 4 |
| 6 | 3 | 147 | 5 |
| 4 | 4 | 11 | 3 |
| 5 | 4 | 110 | 4 |
| 4 | 5 | 19 | 3 |

As a control, assigning the same type at every level for \((m,k)=(5,3)\) produced maximum agreement size \(8\), rather than \(4\). These computations support the construction; the general result follows from the argument above.

**3. Theorem C: lower bound PROVED; upper-bound reduction PROVED**

For the lower bound in `note.md:24`, I independently checked all three saved 18-leaf configurations in `data/sat4.txt:9,11,14`. Each has three valid leaf orders and a valid binary tree. Each of its
\[
\binom{18}{4}=3060
\]
quartets fails agreement in at least one order. Thus each has maximum common agreement size \(3\), proving
\[
\boxed{P_4(4)\ge19.}
\]

The upper-bound case split in `note.md:25–33` is complete.

For a hypothetical 19-leaf counterexample, \(q=4\) and \(19>4q\). The oriented-tree argument gives a vertex with three nonempty components of sizes at most \(8\). Up to permutation, the only possibilities summing to 19 are
\[
(8,8,3),\ (8,7,4),\ (8,6,5),\ (7,7,5),\ (7,6,6).
\]

The skeleton condition at `note.md:26` is valid. In any order, let \(Z\) be the first component to reach five leaves. Before its fifth leaf, each other component contributes at most four leaves. After that leaf there must be at most four leaves outside \(Z\): otherwise the two separated sets of five leaves, followed by halving in the other two orders, would yield a common quartet. The same argument applies from the other end.

This deduction uses the final halving argument of Theorem A, not the inequality \(n\ge5q+1\). It therefore remains valid at \(n=19\). Adding this sentence would make `note.md:26` more explicit.

For \((7,6,6)\), the threshold component must be \(A\), the size-seven component: either other choice leaves at least \(13-8=5\) leaves outside it after its pivot. For \(A\), the counts of \(B,C\) before the fifth \(A\) must be \((4,4)\). Reading backward gives four of each after the third \(A\). Therefore the open interval between the third and fifth \(A\) consists precisely of
\[
A_4,\ B_3,\ B_4,\ C_3,\ C_4.
\]
The 30 words with multiset \(ABBCC\), modulo reversal and exchange of \(B,C\), have exactly nine representatives:
```text
ABBCC ABCBC ABCCB BABCC BACBC BACCB BBACC BCABC BCACB
```
These are exactly the cases generated by `split766.py:12–18`. The labels used there are correct. Eight UNSAT summaries occur in `data/split766.txt`; the ninth, `BCABC`, occurs in `data/split766_last.txt`.

For \((8,6,5)\), the threshold component must again be \(A\). Its other-component counts from either end belong to
\[
\{(4,4),(4,3),(3,4)\}.
\]
Reversal exchanges the front and back count pairs, leaving six cases, exactly as generated by `split865.py:11–18`. Its unit clauses correctly fix the counts around the fifth and fourth \(A\).

Five parent cases have recorded UNSAT answers, including the later result for `34_43` in `data/split865_last.txt:2`. The remaining parent is `43_43`. In that case, between the fourth and fifth \(A\) lie exactly
\[
B_3,B_4,C_3.
\]
Their words are \(BBC,BCB,CBB\); reversal identifies \(BBC\) with \(CBB\). Splitting the remaining two possibilities by the first leaf’s color gives six cases. These are exactly `split865b.py:12–14`, and all six have recorded UNSAT answers in `data/split865b.txt`.

The symmetry reductions are legitimate. After reversing the first order or exchanging equal-sized components, labels can be reassigned within each component to restore their prescribed increasing order. The other orders can then be reversed individually to restore their orientation constraints. All these operations preserve quartet agreement.

The terminal coverage is therefore:

| Size case | Terminal CNFs | Recorded coverage |
|---|---:|---|
| \((8,8,3)\) | 1 | `data/sat4_19.txt` |
| \((8,7,4)\) | 1 | `data/sat3col_skel19.txt` |
| \((7,7,5)\) | 1 | `data/sat3col_skel19.txt` |
| \((7,6,6)\) | 9 | `data/split766.txt`, `split766_last.txt` |
| \((8,6,5)\) | 11 | Five solved parents and six children |
| **Total** | **23** | Every terminal case has an UNSAT summary |

In particular, the timed-out `43_43` parent is covered by its six children; its own UNSAT answer is unnecessary.

**4. The CNF encoding is sound for the claimed upper bound**

The required implication is
\[
\text{a 19-leaf counterexample exists}
\quad\Longrightarrow\quad
\text{some terminal CNF is satisfiable}.
\]
I found this implication correct.

The order clauses in `sat4.py:70–75` and `sat3col_skel.py:32–37` are correct. For each unordered triple of labels, the two clauses generated with the smallest label first prohibit exactly the two cyclic tournaments. Thus every comparison assignment satisfying them is a total order. Sorting labels within each color in order 1 is permitted by relabelling. Reversing another order to put leaf \(0\) before leaf \(n-1\) preserves its caterpillar.

The separation gadget in `sat4.py:82–89` and `sat3col_skel.py:38–45` is correct. For each order and orientation, the positive auxiliary variable is forced when all four cross-comparisons express that oriented separation. The clauses over all orientation choices forbid separation in every order. Conversely, when a simultaneous separation is absent, assigning each auxiliary its actual separation truth value satisfies the gadget. Full biconditionals are unnecessary.

The three-color quartet enumeration is complete for its stated relaxation: it includes every pair from one component against every pair outside that component. The duplicate-removal condition for two monochromatic pairs removes only the second occurrence of the same split.

The skeleton encoding in `sat3col_skel.py:46–79` is correct:

- `first(j,t)` has exactly \(t\) selected leaves, by its cardinality clauses.
- The closure clauses make these the first \(t\) leaves of that color.
- The difference between consecutive prefix sets identifies the unique pivot.
- A selector fixes exactly the required counts before or after that pivot.
- The clause requiring at least one selector expresses the necessary disjunction.

For the backward direction, \(z-q\) is the correct forward rank of the \((q+1)\)-st leaf from the end. Requiring one or more selectors, rather than exactly one, is sufficient.

For the full tree encoding used in \((8,8,3)\), `sat4.py:76–81` admits every genuine rooted binary component. Each triple has exactly one rooted resolution, and the five four-leaf implication families are valid rooted-tree implications.

The quartet implications in `sat4.py:20–37` also cover genuine trees:

- A \(2+2\) or \(2+1+1\) distribution is handled by a component’s incident edge.
- A \(3+1\) distribution is handled by the rooted triple inside the component.
- For four leaves in one component, every displayed unrooted quartet has a side \(xy\) satisfying both rooted relations \(xy\mid z\) and \(xy\mid w\).

Thus an actual counterexample supplies comparison variables, rooted-triple variables and auxiliary values satisfying its appropriate terminal formula.

This establishes the encoding fidelity needed to prove the upper bound from UNSAT. It does not rely on the stronger assertion that every arbitrary satisfying rooted-triple table reconstructs a tree.

**Numerical gadget checks.** I also exhaustively checked:

- all eight tournaments on three labels: exactly the six total orders are accepted;
- every tuple of four-leaf orders for \(s=1,2,3\), with both values of the tree antecedent: 28,848 separation-gadget cases;
- all \(3^4=81\) rooted-triple choices on four leaves: exactly the 15 rooted binary tree tables satisfy the five implication families.

No discrepancy was found.

**5. Certification status and wording**

The line requiring qualification is `note.md:22`, “\(P_4(4)=19\).” Its explicit lower bound and its complete reduction to finite UNSAT claims are established above. The frozen files contain UNSAT summaries for all 23 terminal formulas. I checked that coverage, but those summaries are not an independently checked proof of their answers, and they do not identify the CNFs by hashes.

Accordingly, my verdict for the equality as an independently certified theorem is **GAP pending the separately planned certificate verification**. The repair is to validate the UNSAT certificates against the corresponding regenerated terminal CNFs and preserve their identities. Once those checks succeed, the reviewed reduction and explicit lower bound establish
\[
\boxed{P_4(4)=19.}
\]

I did not rerun the UNSAT computations. The requested low-priority scheduling command, `nice -n 15`, reported `Operation not permitted`; I did not bypass that restriction. The independent quartet audit nevertheless completed during the attempted invocation, and its output is recorded.

The wording recommendations are limited:

1. Add the rooting convention at `note.md:43`.
2. Explain the skeleton implication at `note.md:26` using the final halving argument.
3. Say **five component-size cases, reduced to 23 terminal CNFs**, rather than five literal SAT instances.
4. Retain the verification qualification in `note.md:34` until the separate certificate checks succeed.
5. In `note.md:41`, make clear that \(2q+3\) is \(x_q\), whereas the resulting lower bound is \(2q+4\).

The numerical comparisons in `note.md:52`, the bounds \(34\le P_5(4)\le41\), and the conditional limiting interval in `note.md:64` are correct. I found no additional overstatement. I performed no external novelty search and draw no conclusion about priority.

The independent programs and results are retained in the designated working folder: `quartet_check.cpp`, `audit.py`, `audit.log`, `encoding_checks.py`, and `verify_records.py`.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about the first draft of [AMR-2026-068](../papers/common-quartets-caterpillars-and-a-tree/paper.md), a working note in Japanese, `note.md`. The note is not included; the line numbers and the names of the output files refer to its folder. Theorems A, B and C of the note are Theorems 1, 2 and 3 of the paper. The gap that the report names, the missing check of the unsatisfiability, was closed afterwards: the solver wrote proofs, a separate checker verified them, and the division into cases was made again, with 52 formulas in place of 23. See [ANS-648](ANS-648-codex-pkm-confirm.md). The programs `split766.py`, `split865.py` and `split865b.py` belong to the 23 formulas and are not included; `all_cases.py` takes their place. The other changes that the report recommends are in the paper. The programs and the log of the review are not included. In the title the request number was replaced by the number of the report, the local path of the note was removed, and the links to five working files were replaced by their names; nothing else was changed. SHA-256 of the original report: `eb9058aba9c88d54063e11bebb5c8ad37c2e708e14523ebe97c1664f38d38802`.
