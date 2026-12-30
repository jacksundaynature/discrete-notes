# Referee report on *A Prüfer code for uprooted trees with forbidden neighbors of 1*, version 1

> *Editorial note (2026-12-30, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-416](../papers/uprooted-tree-code/paper.md), version 1. The referee worked in a separate session of the same kind of system as the author. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer checked the inverse and independently tested all parent and neighborhood choices for orders three through eight. The publication edits received no further referee review. The referee’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. This copy adds the publication heading, this note and a final newline where needed. The heading replaces the original heading where present. Progress lines are omitted where present, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `df9adf3378efdbc0b506a21bbb9d65bcd7f084ae1b24bbeca31ece8b5e504dba`.

CORRECT

The bijection proves the product in Question 1 and the stronger count with a prescribed parent and neighborhood. The inverse works even when the partial function has several nontrivial cycles, when the root component is a singleton, and when the distinguished parent is the minimum of that component. I found no mathematical gap or incorrect finite-check claim.

## Results

### CORRECT — PROVED. Source, question and abstract

**`paper.md`, lines 9, 13–15, 23–29, 93–95.** I compared the definitions, parameter range, theorem, quoted question and description of the earlier construction with the cited version of the source.

The source orients edges away from the root and requires the root to exceed each of its children. Deleting vertex \(0\) from \(G_\ell\) leaves the complete graph on \([n]\) with precisely the edges \(\{1,v\}\), \(v\in F_\ell=\{n-\ell+1,\ldots,n\}\), removed. The range is \(n\ge3\), \(1\le\ell\le n-2\). The product and the quotation agree with Theorem 2.1 and Question 1. The source asks for a direct combinatorial proof of the uprooted-tree count. The code supplies one. [Source, pp. 2–3](https://arxiv.org/pdf/2606.11137v2#page=2) · [Question 1, p. 42](https://arxiv.org/pdf/2606.11137v2#page=42)

The source applies its increasing-tree transformation to the whole tree, then combines counts of several image classes. The report applies the transformation only to the component containing the original root after deleting \(1\). Its proof supplies both directions and explicitly retains isolated vertices after cutting edges. The abstract’s assertion about cycles means that every nontrivial cycle belongs to the label set used to reconstruct the root component. The proof establishes this even when no vertex of the cycle reaches the distinguished parent. [Source, pp. 3–4](https://arxiv.org/pdf/2606.11137v2#page=3) · [Proof of Theorem 2.1, p. 14](https://arxiv.org/pdf/2606.11137v2#page=14)

### CORRECT — PROVED. Cutting at \(1\) and recovering the components

**`paper.md`, lines 17–23 and 33–51.** Write \(V=[n]\setminus\{1\}\). The root has a child and hence cannot be \(1\). Let \(p\) be the parent of \(1\). Removing \(1\) leaves a component \(C\) containing the root and \(p\), because the path from the root to \(p\) avoids \(1\). The root can only lose children, so this component is uprooted, including when it is a singleton. Each other component is rooted at a distinct child \(a\) of \(1\). Record \(f(a)=a\) and record the parent of every other vertex of that component.

Use the component bijection proved below on \(C\) with distinguished vertex \(p\). It gives a function on \(C\setminus\{p\}\) with values in \(C\) and no fixed points. Combining the functions gives \(f:V\setminus\{p\}\to V\), whose fixed points are precisely the children of \(1\).

For the converse, follow \(x\mapsto f(x)\) until the walk reaches \(p\) or repeats a vertex. Each walk has a unique outcome. For every fixed point \(a\), its basin \(B_a\) consists of all vertices eventually reaching \(a\). These basins are disjoint. After removing the loop at \(a\), each vertex of \(B_a\setminus\{a\}\) has one parent and reaches \(a\). The underlying graph is connected and has \(|B_a|-1\) distinct edges, since opposite arrows would form a two-cycle. Thus it is a tree rooted at \(a\).

The complement \(C\) contains \(p\). Every defined arrow from \(C\) stays in \(C\), since an arrow entering a basin puts its tail in that basin too. No vertex of \(C\) is fixed. All cycles of length at least two and their incoming trees therefore belong to \(C\), as do all vertices reaching \(p\). This is exactly the domain condition for the component decoder, which does not require connectivity of the arrow diagram.

Join the decoded tree on \(C\) to \(1\) by \(p\to1\), then add \(1\to a\) for every basin root. Each edge joins separate components. If \(p\) is the root, its new child \(1\) is smaller. Otherwise its root gains no child. For \(C=\{p\}\), the edge \(p\to1\) gives the singleton root its first child.

In an encoded tree, the vertices below \(1\) are exactly those reaching fixed points. Thus decoding recovers the original partition, every branch and every attachment. Conversely, deleting \(1\) from a decoded tree reproduces those same components, so encoding restores all letters. This proves both identities once the component code is established.

### CORRECT — PROVED. The increasing-tree transformation

**`paper.md`, lines 55–61.** I checked the two directions by keeping track of the components left after the cut, including their orientations.

For \(C=\{p\}\), there is one rooted tree and one empty word. Otherwise put \(b=\min C\) and let \(r\) be the uprooted root. Then \(r\ne b\). Let \(S\) be the vertices reached from \(b\) by increasing downward paths, including the path of length zero. Cutting the \(|S|-1\) edges of this subtree gives \(|S|\) components. No two vertices of \(S\) remain connected, since their unique path lay in the cut subtree. Thus each component contains exactly one member of \(S\).

The path from \(r\) to \(b\) survives, and all children of \(b\) were cut because \(b\) is the minimum. Consequently \(b\) is a leaf in the component rooted at \(r\). Every component represented by \(s\in S\setminus\{b\}\) is rooted at \(s\).

Take \(S'=(S\setminus\{b\})\cup\{r\}\). This chooses exactly one root per component. The increasing rank bijection \(S\to S'\) transports the cut edges to a tree on these representatives, rooted at \(q=\min S'\). The resulting tree has \(b\) as a non-root leaf. At each retained representative all uncut child edges decrease, since any increasing child edge would have belonged to the cut subtree. At \(r\) they decrease by the original root condition. Thus the copied tree is exactly the maximal increasing subtree from \(q\).

Conversely, suppose \(b\) is a non-root leaf in a tree rooted at \(q\). Let \(S'\) be the increasing subtree from \(q\). The path from \(q\) to \(b\) must descend, since \(q>b\). The upper endpoint \(r\) of the first descent is the last vertex of that path in \(S'\). The entire suffix after leaving \(S'\) stays outside it by uniqueness of the root path. Cutting the increasing edges therefore leaves \(r\) and \(b\) in the same component, rooted at \(r\).

Use \(b\) in place of \(r\) as this component’s attachment vertex and transport the cut edges in rank order to \((S'\setminus\{r\})\cup\{b\}\). Root the full tree at \(r\). Its original uncut child edges all decrease, and no transported edge touches \(r\). Hence the result is uprooted. The vertex \(b\) had no children, and the other retained representatives have only decreasing uncut child edges. The maximal increasing subtree from \(b\) is therefore exactly the transported tree.

These operations recover the same cut components in either order. In the forward construction the path from \(q\) to \(r\) increases and the next edge toward \(b\) decreases, so the inverse selects the original \(r\). In the reverse construction the restored increasing subtree at \(b\) recovers the original representative set after exchanging \(b\) and \(r\) again. The two rank maps are inverse. This also covers a singleton increasing subtree, an isolated representative, and a first descent directly into \(b\).

### CORRECT — PROVED. Prüfer word, indexing and swaps

**`paper.md`, lines 63–65.** For \(k=|C|\ge2\), the usual least-leaf deletion records a label once for each incident edge lost before its own deletion or the final pair. Its multiplicity is therefore its degree minus one.

Conversely, when \(j\) labels remain, the suffix has length \(j-2\), so at least two remaining labels are absent. Join the least absent label to the first letter and remove that label and letter. The removed label never occurs later. Join the last two labels. In reverse order each step attaches a leaf to a tree. Starting with degrees one in the final pair, each reverse attachment increases the degree of its recorded neighbor by one. Thus the degrees at every stage equal one plus the suffix multiplicities, verifying exactly the least-leaf rule in both directions.

It follows that avoiding \(b\) in the ordinary word is equivalent to \(b\) being a leaf. Prepending a root \(q\ne b\) gives every word of length \(k-1\) over \(C\setminus\{b\}\) exactly once. For \(k=2\) the ordinary word is empty and the other vertex is the only possible root.

Index the word by the ordered set \(C\setminus\{p\}\). At position \(x\), the swap \((b\,x)\) sends \(C\setminus\{b\}\) bijectively onto \(C\setminus\{x\}\) and is its own inverse. If \(x=b\) it is the identity. If \(p=b\), the position \(b\) is absent and every remaining swap is defined. No relation between \(p\) and the tree root is required. This completes the component bijection and hence the theorem.

### CORRECT — PROVED. Product and neighborhood refinement

**`paper.md`, lines 23–27 and 69–81.** Let \(A=V\setminus F\) and \(m=|A|\). If \(m=0\), vertex \(1\) has no possible parent. For \(m>0\), choose \(p\in A\) in \(m\) ways. Every \(x\in A\setminus\{p\}\) has \(n-1\) choices and every \(x\in F\) has \(n-2\) choices, excluding exactly \(x\). Thus
\[
\#\{T:N_T(1)\subseteq A\}=m(n-1)^{m-1}(n-2)^{|F|}.
\]
Taking \(F=F_\ell\) gives
\[
(n-\ell-1)(n-1)^{n-\ell-2}(n-2)^\ell.
\]
At \(\ell=n-2\) the parent is forced and there are zero unrestricted positions. At \(F=\varnothing\) the total is \((n-1)^{n-1}\).

For nonempty \(S\subseteq V\) and \(p\in S\), precisely the positions in \(S\setminus\{p\}\) must be fixed. The \(n-1-|S|\) other positions each have \(n-2\) choices. The count for this parent is \((n-2)^{n-1-|S|}\), and the count over all parents is \(|S|(n-2)^{n-1-|S|}\). For \(S=V\) each parent gives one tree. For \(S=\{p\}\) the count is \((n-2)^{n-2}\), agreeing with the single allowed neighbor case.

### CORRECT — PROVED and COMPUTED. Worked example and smallest orders

**`paper.md`, lines 83, 87–89; `bijection.py`, lines 135–142.** For \(p=3\) and values \((5,4,6,2,5,4,8)\) at \(2,4,5,6,7,8,9\), the fixed point \(4\) attracts \(8,9\). The remaining labels are \(C=\{2,3,5,6,7\}\), including the cycle \(2\to5\to6\to2\) and \(7\to5\). Undoing the swaps at positions \(2,5,6,7\) gives \((5,6,6,5)\). The root is \(5\). The ordinary word \((6,6,5)\) successively joins \(2\) to \(6\), \(3\) to \(6\), \(6\) to \(5\), then \(5\) to \(7\).

The increasing subtree from \(5\) has edges \(5\to6,5\to7\). The first descent toward \(2\) is \(6\to2\). The rank map sends \(5,6,7\) to \(2,5,7\), giving the full tree
\[
6\to2,\quad 6\to3,\quad 2\to5,\quad 2\to7,\quad
3\to1,\quad 1\to4,\quad 4\to8,\quad 8\to9.
\]
Its root exceeds both children. Encoding cuts \(2\to5,2\to7\), restores \(5\to6,5\to7\), and records \(6,6,5\) by deleting \(2,3,6\). The swap at \(6\) changes its letter to \(2\). The branch gives \(4\mapsto4,8\mapsto4,9\mapsto8\), recovering the input.

At \(n=3\) the complete list is as follows. Arrows point away from the tree root.

| \(p\) | Sole function value | \(|C|\) | Tree |
|---:|---|---:|---|
| 2 | \(f(3)=2\) | 2 | \(3\to2\to1\) |
| 2 | \(f(3)=3\) | 1 | \(2\to1\to3\) |
| 3 | \(f(2)=2\) | 1 | \(3\to1\to2\) |
| 3 | \(f(2)=3\) | 2 | \(3\to1,\ 3\to2\) |

Only the first row avoids the edge \(\{1,3\}\). My independent program decoded and re-encoded all four rows and the order-nine example.

### CORRECT — COMPUTED. Exhaustive checks and saved output

**`paper.md`, lines 85–89; `parents.py`, lines 6–57; `bijection.py`, lines 6–149.** I wrote `referee.py` from the definitions. For each \(3\le n\le8\), I generated all ordinary Prüfer words in \([n]^{n-2}\), constructed the undirected trees, and tried every \(r\in\{2,\ldots,n\}\) satisfying \(\max N(r)<r\). I oriented each accepted tree by breadth-first traversal, counted its parent and neighborhood at \(1\), and stored its full parent array under its code, rejecting collisions. I then enumerated all of \(V^{n-1}\), treating the first letter as \(p\), decoded every pair and removed the matching array after testing equality. Every table emptied. I also checked every allowed subset and every parent and exact neighborhood, including impossible parent choices.

| \(n\) | Uprooted trees | Pairs matched independently | Parent alone avoids \(n\) | All neighbors of \(1\) avoid \(n\) |
|---:|---:|---:|---:|---:|
| 3 | 4 | 4 | 2 | 1 |
| 4 | 27 | 27 | 18 | 12 |
| 5 | 256 | 256 | 192 | 144 |
| 6 | 3,125 | 3,125 | 2,500 | 2,000 |
| 7 | 46,656 | 46,656 | 38,880 | 32,400 |
| 8 | 823,543 | 823,543 | 705,894 | 605,052 |

The release generator skips the root, rejects a proposed child larger than the root when its parent is the root, and follows assigned parents to reject exactly the edge closing a cycle. At completion every non-root has a parent and acyclicity forces every chain to end at the unique root. Each valid assignment has a unique generation path. The profile count checks all \((n-1)2^{n-2}\) possible parent and child-set combinations, and the subset loop includes both the empty and full sets. The decoder comparison enumerates all pairs independently of that generator and removes the unique stored tree for each key. Its range ends at \(7\), as stated in the paper.

I ran both supplied Python programs with assertions enabled and compared their standard output byte for byte with the saved text. Both matched. All seven listed SHA-256 digests also matched. My independent comparison extended the two-direction check through \(n=8\).

## What failed

### CORRECT — PROVED and COMPUTED. All three faulty rules fail

**`paper.md`, line 89; `parents.py`, lines 55–58; `bijection.py`, lines 139–150.**

1. **Restricting only the parent.** At \(n=4,\ell=1\), the parent has two choices and both remaining positions have three choices, giving \(18\). Avoiding \(f(4)=4\) reduces this to \(2\cdot3\cdot2=12\). The six extra pairs have \(p\in\{2,3\}\), \(f(4)=4\), and the remaining letter in \(\{2,3,4\}\). For instance \(2\to1,\ 1\to4,\ 1\to3\) has parent \(2\) and forbidden child \(4\).

2. **Keeping only vertices reaching \(p\).** For \(p=2,\ f(3)=4,\ f(4)=3\), this keeps only \(2\) and leaves \(3,4\) as each other’s parents. The correct set is \(C=\{2,3,4\}\). The extended word is \((4,3)\), giving \(4\to3\to2\). The increasing subtree at \(4\) is a singleton, so inserting \(1\) gives \(4\to3\to2\to1\). For the separate example \(4\to2,\ 2\to3,\ 2\to1\), cutting at \(1\) and moving the increasing edge \(2\to3\) to \(3\to4\) gives \(3\to4\to2\). Its extended word is \((3,4)\), so both swaps give \(2\).

3. **Choosing the last descent.** For \(p=5\) and \((f(2),f(3),f(4))=(5,2,2)\), the extended word is \((5,3,4)\). The rooted path is \(5\to4\to3\to2\). Its increasing subtree is \(\{5\}\). The first descent selects \(5\), yielding \(5\to4\to3\to2\) and \(5\to1\). The last descent selects \(3\), which lies outside \(\{5\}\). In the supplied faulty decoder the parent of \(4\) remains \(5\) while \(3\) is declared root, so \(5\) also has parent zero. The result has two roots. This explains the validation failure precisely.

My first independent encoder classified descendants in label order, which failed when a parent had a larger label than its child. I corrected it to use traversal order. My initial faulty-decoder test also checked child inequalities without verifying that the selected root still had parent zero. I added that condition and reran the full check successfully. Both errors were in my test program.

## What I did not check

**OPEN — Outside this review.** I did not verify the historical search log, the commissioning or human-review statements, or the original proceedings article cited as reference 4 in the source. I checked the construction as recalled in the source and proved both directions above. I did not audit the source’s parking-function results, its other questions, or every intermediate enumeration in its proof of Theorem 2.1. I did not run the shell wrapper in the read-only release directory. I checked the digests and ran the two programs separately. My exhaustive enumeration ended at \(n=8\), with the displayed example checked at \(n=9\).
