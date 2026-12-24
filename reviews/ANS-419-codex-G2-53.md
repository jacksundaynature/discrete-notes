**CORRECT.** Exact exhaustive computation gives
\[
\boxed{G_2(53)=7457077343848350697670250000}.
\]
The displayed \(52|54\) tree also has the reported value, and its ratio to the best \(53|53\) tree is
\[
0.9942298270700098513175596214804217333614.
\]

These confirm `refute_out.txt:7` and the comparison in `refute_out.txt:10`.

**Convention and definition.** Here \(n\) counts **internal nodes**. A rooted full binary tree with \(n\) internal nodes has \(n+1\) leaves. Thus the two root splits of a 108-leaf tree mean:

| Internal-node split | Leaf split |
|---|---|
| \(53|53\) | \(54|54\) |
| \(52|54\) | \(53|55\) |

Writing \(\bullet\) for a leaf, the recurrence used is
\[
B_\bullet(m)=1,\qquad
B_{(L,R)}(m)=\sum_{j=1}^{m}B_L(j+1)B_R(j+1).
\]
The ordinary history count in the comparison is \(h(T)=B_T(1)\).

**Program and method.** I wrote `exact.py`, with tests in `test_exact.py` and the complete verification driver in `run_verification.py`. Everything uses Python arbitrary-precision integers. The search is exhaustive enumeration under a budget for a nonnegative linear functional; it uses no Pareto-frontier or dominance pruning.

The following pruning argument is **proved**.

First compute scalar lower bounds
\[
L_0(m)=1,\qquad
L_n(m)=
\min_{\substack{a+b=n-1\\a\le b}}
\sum_{j=1}^{m}L_a(j+1)L_b(j+1).
\]
Induction on \(n\), using the actual root split and nonnegativity, proves
\[
L_n(m)\le B_T(m)
\]
for every \(n\)-internal-node tree \(T\). These bounds need not be attainable simultaneously.

The enumerator accepts a size \(n\), nonnegative weights \(w_2,\ldots,w_M\), and an integer budget \(U\). It returns every tree satisfying
\[
F_w(T):=\sum_{m=2}^{M}w_mB_T(m)\le U.
\]
Define
\[
c_j=\sum_{m=\max(2,j)}^{M}w_m.
\]
For a root split \(T=(A,D)\),
\[
F_w(T)=\sum_{j=1}^{M}c_jB_A(j+1)B_D(j+1).
\]

For each possible size split \(a+b=n-1\), the program:

1. Rejects the split only if
   \[
   \sum_{j=1}^{M}c_jL_a(j+1)L_b(j+1)>U.
   \]
2. Enumerates every left child satisfying
   \[
   \sum_{j=1}^{M}c_jL_b(j+1)B_A(j+1)\le U.
   \]
3. For each returned left child, enumerates right children using the exact weights \(c_jB_A(j+1)\).

Every feasible parent passes the split test and the relaxed left-child test; its right child then passes the exact transformed test. Induction proves completeness. Restricting to \(a\le b\) preserves every unordered shape; equal-sized child interchanges may be duplicated.

For the target search, \(M=2\) and \(w_2=1\). The lower-bound table covers \(n+m\le55\). This horizon is sufficient because descending to either child increases the largest argument by one and decreases the internal-node count by at least one.

**Exact numerical results.** Let
\[
U=7457077343848350697670250000.
\]

| Budget | Returned trees | Recursive calls | Examined splits |
|---|---:|---:|---:|
| \(U\) | 1 | 931,265 | 1,936,388 |
| \(U-1\) | 0 | 931,259 | 1,936,386 |

The returned tree was directly evaluated using a separate memoized implementation of the defining recurrence. It has 53 internal nodes and value \(U\). The empty search at \(U-1\), together with integer-valuedness and the completeness proof, establishes the minimum.

Define caterpillars by
\[
C_0=\bullet,\qquad C_{r+1}=(\bullet,C_r).
\]
The unique returned shape is
\[
T_{53}=\bigl((C_{12},C_{13}),(C_{12},C_{13})\bigr).
\]

Both target searches and all verification checks completed in approximately 8.91 seconds, single-threaded.

**Small-size brute-force checks.** An unpruned generator enumerated every unordered rooted binary shape through \(n=13\). Its minima were
```text
n:       0  1  2   3   4    5    6    7     8     9     10      11      12       13
G_2(n):  1  2  5  13  37  106  322  980  3108  9864  31632  102440  334320  1091720
```
There are 2,179 shapes at \(n=13\). At every size through 13, budget enumeration returned exactly the brute-force minimizing shapes and returned nothing at one below the minimum.

Additional checks compared the complete returned shape sets through \(n=8\), using weights
\[
(1),\quad(0,1),\quad(3,0,2)
\]
and budgets below the minimum, at the minimum, and at the maximum.

Explicit enumeration of node-label assignments also agreed with the recurrence for every shape through \(n=6\), at root capacities \(1,2,3\).

**Broken controls.**

- Replacing the pruning comparison `> budget` by `>= budget` incorrectly discards equality cases. The unchanged test suite rejected this mutant: two tests failed, and the process exited with status 1.
- Removing the child-capacity shift \(j+1\) gave value \(3\) for the two-internal-node caterpillar at argument \(2\); the correct value is \(5\).

The unmodified suite passed all three tests.

**Direct verification of the \(52|54\) witness.** The displayed trees are
\[
\begin{aligned}
T_{52}&=\bigl((C_{12},C_{12}),(C_{12},C_{13})\bigr),\\
T_{54}&=\bigl((C_{11},C_{11}),(C_{11},(C_8,C_9))\bigr).
\end{aligned}
\]
Their internal-node counts and direct evaluations are:
```text
B_T52(2) = 2034734170336329013529400000
B_T53(2) = 7457077343848350697670250000
B_T54(2) = 27171674574183514690942123520
```
Consequently,
```text
h((T52,T54)) =
55287134721350019697833949514952995520990445951488000000

minimum h for internal-node root split 53|53 =
55608002512136373182749827226529099918777735062500000000
```
The second equality follows because
\[
h((A,D))=B_A(2)B_D(2),
\]
so minimizing independently over two 53-internal-node children gives \(G_2(53)^2\).

The exact ratio is
\[
\frac{317981780655076499876224}
     {319827239132592873234375}<1.
\]
Therefore **every globally minimizing 108-leaf tree excludes the internal-node root split \(53|53\)**. The argument requires only the displayed \(52|54\) witness, without separately certifying the minima at sizes 52 and 54.

Reproduce the checks from the working folder with:
```sh
python3 run_verification.py
```
Results are recorded in `verification.json`, `verification.log`, and `broken_control.log`.

**Independence and execution limitations.** My initial source read inadvertently displayed the existing search code beyond the permitted definition and recurrence. The new program uses the different weighted-functional enumeration proved above and does not reuse that search or its dominance pruning. Also, `nice -n 15` reported that priority adjustment was denied; its Python child nevertheless executed. No bypass of that restriction was attempted.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* G₂(53) of the report is G(53) in Section 6 of [AMR-2026-025](../papers/min-coalescent-histories/paper.md). The program `exact.py` of the report is included, unchanged, as [`budget_search.py`](../papers/min-coalescent-histories/programs/budget_search.py). The other programs and the file `refute_out.txt` are not included. The report above is unchanged. SHA-256 of the original report: `41ba1c91d990e5c2465d61fa6f56a11679b87012feb70bdcfb3ebaea5ac1b973`.
