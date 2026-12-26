# Confirmation review of AMR-2026-176, frozen v3

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the additions in a later draft of [AMR-2026-176](../papers/crown-free-linear-hypergraphs/paper.md), which it calls frozen v3; the published text is version 1, and the line numbers refer to the draft. The first draft is the subject of [ANS-1015](ANS-1015-codex-review-crownfree-176.md). The programs of the reviewer are not included. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `83c1bf9ba9816a4979126e35ed7a4959aae1c3cfd7af73184d0674367ff88533`.

**Verdict — CORRECT on all three additions.** The Section 6 proposition has a complete proof for every \(r\ge3\). Its charging argument requires no computation.

**COMPUTED — File identification.** The SHA-256 digests of `SHA256SUMS` and `paper.md` begin with `76c24e04` and `87e763a4`, respectively, as requested.

## Line 17 — CORRECT, PROVED

The attribution is accurate. The linked ANS-1015, lines 3–7, explicitly states \(3|E(H)|\le4(n-s-n_0)\). Its lines 22 and 28 explain why the isolated-vertex term survives the argument.

Independently, in `paper.md` lines 27–30, each vertex of degree \(1,\ldots,7\) contributes \(d(v)/d(v)=1\) to the sum of reciprocal degrees. High and isolated vertices contribute zero. Thus \(\sum_e w(e)=n-s-n_0-3m/4\), including when \(m=0\).

## Line 49, last sentence — CORRECT, PROVED given Lemma 3

By lines 43–47, each edge meeting \(T\) contributes its full weight across the shares, and the residual sum is nonnegative. For each \(x\in T\), either every share is nonnegative or a negative incident edge permits application of Lemma 3 at \(x\). Hence \(\sum_e w(e)\ge0\). Multiplying (1) by four gives exactly line 17, which implies the theorem since \(n_0\ge0\). The computer-assisted premise is the one reviewed in ANS-1015.

## Section 6, lines 92–103 — CORRECT, PROVED

- **Lines 94–98 — CORRECT.** Write \(a_e=|e\cap A|\). Then \(\sum_{v\in L}d(v)=rm-\sum_e a_e\), so the right side of line 97 equals \(r|L|-rm+m=r|L|-qm\). The costs and credits exhaust the negative and positive terms. In particular, an isolated vertex supplies \(r\), a degree-\(r\) vertex supplies zero, and an edge with exactly one high vertex contributes zero.

- **Line 100, forbidden triple — CORRECT.** On the proposed base choose a further edge through the third vertex. By linearity it misses the other base vertices, and each of its \(q\) off-base points blocks at most one further edge through the second vertex. At least \(r-q=1\) choice survives. The two disjoint edges then block at most \(2q\) further edges through the first vertex, leaving at least \(2r-1-2q=1\). This forces a crown even at degrees exactly \(2r,r+1,2\).

- **Line 100, payment — CORRECT.** All \(r-2\) other vertices on such an edge have degree exactly one. Even for \(r=3\), one leaf supplies \(q=r-1\), enough for the maximum medium cost \(2r-1-r=q\) or the two-high edge cost \(2-1=1\). A third high vertex is impossible. Choose one incident high-containing edge per medium vertex needing payment. No such edge has two medium vertices, and no leaf belongs to two edges. Thus the payments are disjoint.

- **Line 102, location and allocation — CORRECT.** The edges through \(x\) intersect pairwise exactly in \(x\), covering \(1+q\Delta\) vertices. Since \(x\) is high, every remaining medium vertex lies outside this union. Hence \(0\le t=n-1-q\Delta\le2r+1\). The degree \(\Delta\) need not be maximal. Every edge through a remaining medium vertex has no high vertex and supplies one full credit, unused in line 100. Only edges with \(\ell_e\ge1\) are divided, and their shares sum to one.

- **Line 102, final inequality — CORRECT.** For a remaining \(u\), the credit received is \(d(u)-\sum_{e\ni u}(1-1/\ell_e)\). For \(\ell=1\) the loss is zero, and for \(\ell\ge2\) it is \((\ell-1)/\ell\le(\ell-1)/2\). The sets of other remaining medium vertices on the edges through \(u\) are pairwise disjoint by linearity. Thus the loss is at most \((t-1)/2\le r\), covering the cost \(d(u)-r\). When \(t=0\) there is no such \(u\), when \(t=1\) the loss is zero, and at \(t=2r+1\) equality in the estimate suffices. All costs are covered, giving \(qm\le r|L|=r(n-s)\).

## Relation to known results

For \(r=3\) the proposition follows immediately from [Tang, Wu, Zhang and Zheng](https://arxiv.org/abs/2109.10520). For \(r=4\) it follows from the paper’s main theorem. For general \(r\ge5\), it is **not immediate from the cited bounds**. Line 100 uses precisely [Adak and Verma, Lemma 20](https://arxiv.org/pdf/2607.16854#page=11). Their Theorem 6 leaves an excess of \(\frac{r^2-3r+1}{r(r-1)}|C|\) over the target, and Corollary 10 assumes there are no medium vertices. The size hypothesis permits even a medium vertex outside the star. Line 102 supplies the additional estimate needed for those vertices. [Adak and Verma, Theorem 6 and Corollary 10](https://arxiv.org/pdf/2607.16854#page=6)

**COMPUTED — Independent checks.** For \(3\le r\le10\), I enumerated 38,936 nonincreasing profiles \((\ell_e-1)_{e\ni u}\) with \(r+1\le d(u)\le2r-1\), entries in \([0,r-1]\), and sum at most \(2r\). The largest loss for each tested \(r\) was \(r-1/3\). I also checked one example per \(r\) directly for linearity, crowns, degrees and the claimed bound. Take \(2r\) edges through \(x\), label their off-center vertices consecutively in blocks of \(r-1\) starting at 1, and add the \(r+1\) edges
\[
\{u\}\cup\{1+i+j(r+1):0\le j<r-1\},\qquad 0\le i\le r,
\]
with \(u\) new. Each example has \(t=1\) and a remaining medium vertex of degree \(r+1\).
