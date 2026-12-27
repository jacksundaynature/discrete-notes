# Referee report on *Sharp additive loss for pairwise proportionality in ranking compression*, version 1

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on version 1 of [AMR-2026-245](../papers/pairwise-ranking-compression/paper.md) in a separate session of the same kind of system as the author. The reviewer found both theorems correct and independently reproduced the comparison rules and all 55 support rows. No repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The original heading is moved above the verdict and the version reviewed is identified. This editorial note and a final newline are added. Progress lines are dropped and local paths and request numbers are neutralized where present. Line references and verdicts refer to the text reviewed. SHA-256 of the original report: `b6a415ec0866e7a7e7060797166a110e3dfc9e0e16cbe934e00f69b435b774e0`.

CORRECT

**PROVED — CORRECT.** Theorem 1 gives the exact worst-case additive loss for every \(1\le k\le n\). The first failure of the one-unit guarantee occurs at \(n=8,\ k=4\). Theorem 2 correctly characterizes all nondecreasing integer demands in the stated range. The finite grid works simultaneously for all those demands, even when output rankings repeat or come from outside the input.

**COMPUTED — CORRECT.** Independent enumeration reproduced the surviving comparison rules for \(1\le n\le4\), the maximal guarantee curves for every \(1\le k\le n\le10\), and all 55 rows of `output/support.txt`. At \((8,4)\), exactly 1,290 of 3,876 signed-coordinate multisets and 25,952 of 65,536 ordered lists attain the optimal loss of two.

**OPEN.** The minimum number of candidates needed for a one-unit failure at \((8,4)\) was not determined in this review. The paper claims only a finite witness and explicitly leaves this minimum undetermined (`paper.md`, line 80).

## 1. Source, model and quantifiers

**PROVED — CORRECT** (`paper.md`, lines 9–13, 36, 84). The source allows positive \(n,m\), strict rankings, and \(1\le k\le n\), including \(k=n\). Output rankings may repeat and may come from outside the input. The pairwise axiom ranges over integer \(t\in[k]\). The additive relaxation lowers the required output count to \(t-r\) while retaining the input threshold \(tn/k\). The paper answers the question asked in §6. [Halpern et al., §2](https://arxiv.org/html/2610.23193v1#S2) · [§6, Axiom relaxations](https://arxiv.org/html/2610.23193v1#S6)

For input support \(a\), the triggering integers are exactly \(1,\ldots,\lfloor ka/n\rfloor\). When this set is empty there is no requirement. Otherwise the largest \(t\) imposes the strongest requirement. Since output support \(b\) is nonnegative, the least nonnegative loss over a fixed profile and output is
\[
\max\left(\{0\}\cup
\left\{\left\lfloor\frac{k a(x,y)}n\right\rfloor-b(x,y):x\ne y\right\}\right).
\]
This also gives zero for a single candidate. Allowing a real nonnegative relaxation would give the same minimum because all deficits are integers.

The universal quantifier in Theorem 1 ranges over **all finite candidate-set sizes**. The proof may therefore choose a large finite size depending on \(n,k\). The README summary and the theorem statement agree on this scope.

## 2. Finite grid and comparison rules

### 2.1. External result

**PROVED — CORRECT** (`paper.md`, lines 59, 85). Fishburn and Graham's Corollary 1 takes a finite list of injections on a common grid and gives a common product subset of prescribed side size on which each injection is monotone and lexicographic. Its proof successively restricts the grid, preserving the earlier restrictions. Rank positions are injections, and the first coordinate in each resulting lexicographic priority order decides comparisons differing everywhere, with that coordinate's chosen orientation. The paper also supplies an independent proof of the weaker statement it uses. [Fishburn and Graham, Corollary 1, pp. 285–286](https://fanchung.ucsd.edu/ron/papers/93_01_lexicographic.pdf#page=6)

### 2.2. Explicit grid bound

**PROVED — CORRECT** (`paper.md`, lines 61–70). For positive integers \(q,j\), write \(T(q)=(q+1)^{q+1}\). In a complete graph on at least \((q+1)^s\) vertices, selecting one vertex and taking a largest color class among its neighbors retains at least
\[
\frac{(q+1)^s-1}{q}\ \ge\ (q+1)^{s-1}
\]
vertices, since the difference after multiplying by \(q\) is \((q+1)^{s-1}-1\ge0\). Thus \(q+1\) selections leave at least one further vertex. Each selected vertex has edges of its recorded color to all later selected vertices and the final remaining vertex. Two selections have the same recorded color, giving the required triangle. This includes \(q=1\) and the last step \(s=1\).

For dimension \(j\ge2\), restrict the first \(j-1\) coordinates to \(L=H_{j-1}(q)\) levels each. There are \(u=\binom L2^{j-1}\) tuples of pairs there. Each last-coordinate pair defines a table with \(u\) entries and at most \(q^u\) possible tables. The bound \(M\ge\max\{L,T(q^u)\}\) permits that restriction and provides a triangle with identical tables. The induction hypothesis applied to the common table yields three levels in each earlier coordinate. Their product with the last triangle has constant color. This establishes the claimed finite recurrence.

### 2.3. A common restriction for arbitrary outputs

**PROVED — CORRECT** (`paper.md`, lines 38–40, 72). Fix the input on \([H_n(q)]^n\) before choosing any output. Sorting by coordinate \(i\) and then lexicographically gives voter \(i\) a strict total order. For a tuple of unordered level pairs, opposite corners give \(2^{n-1}\) unordered comparisons, each uniquely oriented by increasing first coordinate. Recording one bit per comparison per output gives at most \(q=2^{k2^{n-1}}\) colors. This also works for \(n=1\).

On the common three-level product, the recorded bits determine each output's decision from the support set \(S=\{i:x_i<y_i\}\) whenever \(1\in S\). Reversal determines the other decisions. Every \(S\subseteq[n]\) occurs by assigning the smaller level to \(x_i\) exactly for \(i\in S\). These comparisons have no coordinate ties. No property of the outputs on tied coordinates is needed.

The quantifiers are valid. The input depends only on \(n,k\). The subgrid may depend on the entire output, and it works for all \(S\) simultaneously.

### 2.4. Classification of one output order

**PROVED — CORRECT** (`paper.md`, line 74). Let \(W\) be the winning supports. Exactly one of \(A,A^c\) wins. Reversing the output if necessary makes \([n]\) win and \(\varnothing\) lose.

For \(A,B\in W\) and \(A\cap B\subseteq D\subseteq A\cup B\), assign three distinct levels per coordinate as follows. Each entry lists points in increasing order of that coordinate.

| Membership in \(A,B\) | \(i\in D\) | \(i\notin D\) |
|---|---|---|
| Both | \(x,y,z\) | Impossible |
| \(A\) only | \(x,z,y\) | \(z,x,y\) |
| \(B\) only | \(y,x,z\) | \(y,z,x\) |
| Neither | Impossible | \(z,y,x\) |

The resulting supports of \((x,y),(y,z),(x,z)\) are \(A,B,D\). Transitivity forces \(D\in W\). Taking \(D=A\cap B\) gives intersection closure. Taking \(B=[n]\) gives upward closure.

Since \(W\) is finite and nonempty, its intersection belongs to \(W\) and cannot be empty. For any \(i\) in that intersection, \([n]\setminus\{i\}\) loses, so \(\{i\}\) wins. Upward closure and the definition of the intersection now give \(S\in W\) exactly when \(i\in S\). Undoing the possible reversal gives a forward or backward coordinate. This proof also covers a single voter.

## 3. Characterization of demands

**PROVED — CORRECT** (`paper.md`, lines 26–36). Fix \(d\in\{0,\ldots,\lfloor k/2\rfloor\}\) and \(h=k-2d\). Use \(d\) opposite pairs of rankings and copy the rankings of any \(h\) distinct voter indices. This is possible because \(0\le h\le k\le n\). On either orientation of every pair, the opposite pairs contribute \(d\), and at most \(n-h\) input supporters were omitted. Hence the support is at least
\[
G_d(a)=d+\max(0,a-n+h).
\]
This proves sufficiency for every \(g\le G_d\), including \(h=0\).

**PROVED — CORRECT** (`paper.md`, lines 38–44). On the common subgrid, let \(p_i,m_i\) count forward and backward copies of coordinate \(i\). For every support set \(S\), the output support is
\[
b(S)=\sum_{i\in S}p_i+\sum_{i\notin S}m_i.
\]
Cancel \(\min(p_i,m_i)\) opposite pairs at each coordinate. Their total \(d=\sum_i\min(p_i,m_i)\) contributes exactly \(d\) to every \(b(S)\). Write \(P=\{i:p_i>m_i\}\). All uncancelled backward copies lie outside \(P\).

For any \(a\), put \(s=n-a\). Choose \(E\subseteq P\) of size \(\min(s,|P|)\) and set \(S=[n]\setminus E\). Then \(|S|\ge a\). Every uncancelled backward copy votes against \(S\). If \(|P|\le s\), all remaining forward copies also vote against it. If \(|P|>s\), at least \(s\) forward copies vote against it, one for each excluded index. Thus
\[
g(a)\le g(|S|)\le b(S)\le d+\max(0,h-s)=G_d(a).
\]
The first inequality uses precisely the monotonicity assumed in line 26. The choice of \(E\) can vary with \(a\), while \(d\) was fixed by the output. This proves the required single-\(d\) statement, including \(a=0,n\), \(P=\varnothing\), and \(h=0\).

Any demand met on this one input therefore satisfies the sufficient condition for all inputs. This proves the simultaneous testing assertion on line 34.

## 4. Sharp loss and the eight-voter example

**PROVED — CORRECT** (`paper.md`, lines 15–22, 46–53). For a fixed \(d\), the least admissible nonnegative integer loss is
\[
\max_{0\le a\le n}\left(\left\lfloor ka/n\right\rfloor-G_d(a)\right)_+.
\]
The real difference \(ka/n-G_d(a)\) has slope \(k/n>0\) up to \(a=n-h\) and slope \(k/n-1\le0\) afterwards. Its maximum occurs at that integer breakpoint, including when the breakpoint is \(0\) or \(n\). The maximum equals \(d+h(1-k/n)\ge0\). Since \(G_d(a)\) is integral, the required loss is
\[
\left\lfloor \frac{k(n-k)}n+d\left(\frac{2k}{n}-1\right)\right\rfloor .
\]
The floor is nondecreasing in its argument, so minimizing the affine argument at an endpoint suffices. At \(d=0\) the loss is \(\lfloor k(n-k)/n\rfloor\). At \(d=\lfloor k/2\rfloor\), the argument is \(k/2\) for even \(k\) and \((k-1)/2+1-k/n\) for odd \(k\). Since \(0\le1-k/n<1\), the latter floors to \((k-1)/2\). This proves
\[
\boxed{R(n,k)=\min\left\{\left\lfloor k/2\right\rfloor,
\left\lfloor k(n-k)/n\right\rfloor\right\}.}
\]
In particular \(R(n,1)=R(n,n)=0\), and when \(2k=n\) every admissible \(d\) gives the same loss.

A one-unit guarantee fails exactly when both terms are at least two, equivalently \(k\ge4\) and \(k(n-k)\ge2n\). The identity \(k(n-k)=n^2/4-(k-n/2)^2\) forces \(n\ge8\), with equality only at \(k=4\). For \(n=2k\), the loss is \(\lfloor k/2\rfloor\).

**PROVED — CORRECT** (`paper.md`, line 55). A complete finite example takes \(q=2^{512}\), \(M=H_8(q)\) as in lines 61–66, candidates \([M]^8\), and the eight increasing coordinate orders with lexicographic tie-breaking. Given any four output orders, take the common subgrid and cancel opposite copies as above. Here \(|P|\le h=4-2d\). Excluding all of \(P\) gives support at least \(8-h=4+2d\) and output support exactly \(d\).

| Cancelled pairs \(d\) | Minimum input support | Triggered \(t\) | Required with \(r=1\) | Actual output support |
|---:|---:|---:|---:|---:|
| 0 | 4 | 2 | 1 | 0 |
| 1 | 6 | 3 | 2 | 1 |
| 2 | 8 | 4 | 3 | 2 |

Every row violates the requirement. Two copies of any order and two of its reverse give support two everywhere, hence loss at most two. Fractional weight \(1/2\) on each of the eight input rankings totals four and gives support \(a/2\ge\lfloor a/2\rfloor\) on every pair.

## 5. Programs and saved results

**COMPUTED — CORRECT** (`paper.md`, line 78, `programs/rules.py`, lines 5–46, `output/rules.txt`, lines 1–5). My independent program `independent.py` enumerated truth tables individually. For each coordinate it assigned all permutations of \(0,1,2\) to \(x,y,z\), formed the three cyclic support masks, and rejected a reversible table if it accepted all three masks of any triple. The survivors equaled the set of projections and their complements in each dimension.

| \(n\) | Tables | Triple assignments | Survivors |
|---:|---:|---:|---:|
| 1 | 4 | 6 | 2 |
| 2 | 16 | 36 | 4 |
| 3 | 256 | 216 | 6 |
| 4 | 65,536 | 1,296 | 8 |

Three-voter majority passes reversal. The three coordinate orders \(x<y<z,\ y<z<x,\ z<x<y\) give two votes each for \(x<y,\ y<z,\ z<x\), so it fails transitivity.

The supplied bit masks encode the same test. In `rules.py`, lines 5–8, with \(r=2^{\text{bit}}\), the quotient \((2^{\text{size}}-1)/(2^r+1)\) gives alternating blocks of \(r\) ones and zeros starting with ones at the low end. Shifting by \(r\) selects precisely the table indices with that bit set. Lines 17–28 impose complement reversal and eliminate directed triangles. Lines 30–35 check equality of the full surviving set with the signed projections.

**COMPUTED — CORRECT** (`paper.md`, line 80, `programs/support.py`, lines 7–76, `output/support.txt`, lines 1–58). For all \(1\le k\le n\le10\), I evaluated the votes directly on all \(2^n\) coalitions. For a signed multiset, I took the minimum \(b(S)\) over all \(|S|\ge a\) for each \(a\). I checked loss using the original threshold test \(ak\ge tn\) for \(1\le t\le k\). I compared the undominated curves with the full set of \(G_d\) and the resulting counts with every saved row. All 55 rows agreed, including both optimum counts.

For \((8,4)\) I enumerated all labeled multisets directly. For the other rows I generated nonzero multiplicity pairs by increasing total weight, retaining one representative per voter permutation. A separate direct pass over the \(16^4\) ordered lists at \((8,4)\) used the minimum at exact support \(a\), obtained by adding the \(a\) smallest values of \(p_i-m_i\) to \(\sum_i m_i\). The loss histogram was

| Loss | Ordered lists |
|---:|---:|
| 2 | 25,952 |
| 3 | 35,488 |
| 4 | 4,096 |

Every list missed at least one of the three demands at supports \(4,6,8\). The three maximal curves, indexed from \(a=0\) to \(8\), were
\[
(0,0,0,0,0,1,2,3,4),\quad
(1,1,1,1,1,1,1,2,3),\quad
(2,2,2,2,2,2,2,2,2).
\]

**PROVED — CORRECT** (`programs/support.py`, lines 7–39, 45–64). The recursion lists exactly the sorted nonzero multiplicity pairs summing in weight to \(k\). There are at most \(k\le n\) active coordinates, so padding with zeros always works. Each coordinate independently adds either \((1,p_i)\) or \((0,m_i)\) to the two supports. Taking successive minima from the right gives the guarantee for support at least \(a\). For a nondecreasing demand, this is equivalent to testing every exact support. The maximum deficit is also preserved because
\[
\max_a\left(\left\lfloor ka/n\right\rfloor-\min_{|S|\ge a}b(S)\right)
=\max_S\left(\left\lfloor k|S|/n\right\rfloor-b(S)\right).
\]
For each fixed \(S\), the largest permissible \(a\) is \(|S|\). The right side is nonnegative since a unanimous support set has quota \(k\) and at most \(k\) output votes.

If a row type \(v=(p,m)\) occurs \(c_v\) times, the number of labeled multisets it represents is \(n!/\prod_v c_v!\), including the zero row. Each has \(k!/\prod_i(p_i!m_i!)\) orderings. These are the factors in lines 32–39. At \((2,2)\) one reverse pair gives one vote on a unanimous comparison, while two distinct forward coordinates give two, as asserted in lines 74–76.

### Independent count at \((8,4)\)

**PROVED — CORRECT** (`paper.md`, line 80). The optimal counts also follow by hand. Let \(j\) be the number of backward copies. Unanimity requires \(4-j\ge2\) for loss at most two. The only other positive demand at that loss is at least one output vote whenever at least six inputs support the pair. A zero-vote coalition of size at least six exists exactly when the forward and backward coordinate sets are disjoint and there are at most two distinct forward coordinates. Indeed, it must contain every backward coordinate and exclude every forward one. Conversely, the complement of the forward set then works.

- **\(j=0\).** The forward multiplicities must be \(2,1,1\) or \(1,1,1,1\). This gives \(3\binom83+\binom84=238\) multisets and \(12\cdot3\binom83+24\binom84=3,696\) lists.
- **\(j=1\).** Choose the backward coordinate in eight ways. Of \(\binom{10}3=120\) forward multisets, the forbidden ones use one or two of the other seven coordinates, giving \(7+2\binom72=49\). This leaves \(8(120-49)=568\) multisets. Choosing the backward position as well gives \(4\cdot8(8^3-7-6\binom72)=12,128\) lists.
- **\(j=2\).** The two signs must share a coordinate. Of \(36^2\) multiset pairs, disjoint choices number \(8\binom82+\binom82\binom72\), according as the two forward coordinates coincide or differ. This leaves 484 multisets. Choosing the two forward positions gives \(\binom42(8^4-8\cdot7^2-8\cdot7\cdot6^2)=10,128\) lists.

The totals are \(238+568+484=1,290\) and \(3,696+12,128+10,128=25,952\). The denominators are \(\binom{19}4=3,876\) and \(16^4=65,536\). The lower bound already proved makes every qualifying choice optimal.

**COMPUTED — CORRECT** (`README.md`, lines 5–10, `run_checks.sh`, lines 3–16). All seven entries in `SHA256SUMS` matched. I ran both supplied Python programs sequentially with assertions enabled and compared captured output byte for byte with the saved files. Both matched.

## What failed and what I did not check

**OPEN — Source pagination.** The web reader could not retrieve the versioned or unversioned arXiv PDF of [1]. I verified the model, axiom, and question in the [v1 HTML](https://arxiv.org/html/2610.23193v1) and checked the [submission history](https://arxiv.org/abs/2610.23193). The printed page references 3 and 10 in lines 9 and 11 remain unverified. I read Corollary 1 and its proof in the [Fishburn–Graham PDF](https://fanchung.ucsd.edu/ron/papers/93_01_lexicographic.pdf#page=6).

**OPEN — Execution scope.** I did not run `run_checks.sh` itself because line 10 creates a temporary directory inside the read-only release. I checked the hashes and reproduced both outputs in memory. I did not test portability across shells or Python versions.

**OPEN — Scope of review.** I did not construct the full Ramsey grid, search for a smallest candidate set, or enumerate arbitrary full output orders on that grid. The reduction covering those orders is proved in §2 above. I did not audit the search log in `paper.md`, line 87, or the unrelated source appendix proofs.
