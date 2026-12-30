# A Prüfer code for uprooted trees with forbidden neighbors of 1

2026-12-27 (version 1)

> **Status.** AMR-2026-416, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proof gives a bijection and its inverse. Enumerations test the correspondence. Nothing in Lean. A separate OpenAI Codex session ([ANS-3386](../../reviews/ANS-3386-codex-review-AMR-2026-416.md)), the same kind of system as the author, reviewed a draft of version 1 and returned CORRECT. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer checked the inverse and independently tested all parent and neighborhood choices for orders three through eight. The publication edits received no further referee review. Deepthi, Kumar and Lather prove the product formula. [Kumar, Lather and Sonica (§4.3)](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v28i1p53/pdf/#page=21) and [Kim (Lemma 2.1, with reversed labels)](https://arxiv.org/pdf/1108.6038#page=3) give the earlier leaf transformation. The code identifies all children together with the parent. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed.

## Abstract

We answer Question 1 of Deepthi, Kumar and Lather affirmatively. A distinguished letter records the parent of vertex $`1`$, and the fixed points of a partial function record its children. The inverse groups every cycle of length at least two with the original root. This gives independent choices for all positions and proves the product in Theorem 2.1 of the source.

## 1. Question and result

Let $`[n]=\{1,\ldots,n\}`$ with $`n\ge3`$, and put $`V=[n]\setminus\{1\}`$. Orient a labeled tree away from its root. It is **uprooted** if the root is strictly larger than every child of the root. For $`1\le\ell\le n-2`$, put $`F_\ell=\{n-\ell+1,\ldots,n\}`$. Deleting the edges from $`1`$ to $`F_\ell`$ in the complete graph on $`[n]`$ gives the graph called $`G_\ell-\{0\}`$ in [1]. Its uprooted spanning trees are exactly the uprooted trees on $`[n]`$ with no neighbor of $`1`$ in $`F_\ell`$. Their count is known [1, pp. 2–3, Theorem 2.1]. After displaying the product, the authors ask [1, p. 42, Question 1]

> Does there exist a direct combinatorial proof of this formula, perhaps via a Prüfer-type encoding or a bijection analogous to that of Chauve, Dulucq, and Guibert [4]?

**Theorem (proved).** Uprooted trees on $`[n]`$ correspond bijectively to unrestricted pairs

```math
p\in V,\qquad f:V\setminus\{p\}\longrightarrow V.
```

The parent of $`1`$ is $`p`$ and its children are exactly the fixed points of $`f`$. Thus for forbidden set $`F_\ell`$ the count is

```math
(n-\ell-1)(n-1)^{n-\ell-2}(n-2)^\ell.
```

The construction uses the increasing-subtree bijection of Chauve, Dulucq, and Guibert recalled in [1, pp. 3–4]. In [1, §2, especially p. 14] the authors transform the whole tree and count several classes of images. Here we first cut at $`1`$. Only one component needs that bijection. We give it a code without fixed points so that its unknown label set can be recovered from the full word.

## 2. Proof by cutting at the minimum

The root cannot be $`1`$, since it has at least one child. Record $`p`$, the parent of $`1`$, and delete $`1`$. The component $`C`$ containing the root contains $`p`$ and is uprooted. The only possible lost child of the root is $`1`$. Every other component is an ordinary tree rooted at a child $`a`$ of $`1`$. In that component set $`f(a)=a`$ and let $`f(x)`$ be the parent of $`x`$ for $`x\ne a`$.

Suppose for a moment that for any ordered label set $`C`$ containing a specified $`p`$ we can bijectively encode an uprooted tree on $`C`$ by

```math
g:C\setminus\{p\}\longrightarrow C,\qquad g(x)\ne x.
```

Use these letters for $`f`$ on $`C\setminus\{p\}`$. We now have the required parent and fixed points.

**Recovering the partition.** For an arbitrary input pair draw arrows $`x\to f(x)`$, leaving $`p`$ without an outgoing arrow. For each fixed point $`a`$ let $`B_a`$ consist of the vertices reaching $`a`$, including $`a`$ itself. Set

```math
C=V\setminus\bigcup_{a:\,f(a)=a} B_a.
```

In a finite diagram a walk stops at $`p`$ or eventually repeats. Hence $`C`$ contains $`p`$, all vertices reaching it, and all cycles of length at least two with all vertices feeding them. Its arrows stay in $`C`$ and have no loops. Decode the restriction there using Section 3. In each $`B_a`$ remove the loop and make $`f(x)`$ the parent of each $`x\ne a`$. This gives a tree since all vertices reach $`a`$ and there are $`|B_a|-1`$ edges.

Attach $`1`$ to $`p`$ as a child, then attach each $`a`$ to $`1`$ as a child. This joins disjoint trees through single edges. The only possible new child at the root is $`1`$, smaller than the root. This also works when $`C=\{p\}`$. In the forward direction precisely the vertices in the branches below $`1`$ reach fixed points, so the partition and all attachment edges are recovered. Starting with a pair, deleting $`1`$ again gives the decoded components and restores every letter. This proves both inverse identities subject to the component construction.

## 3. A fixed-point-free code on the root component

For $`C=\{p\}`$ use the empty word. Otherwise let $`k=|C|\ge2`$, $`b=\min C`$ and let $`r`$ be the root. The specified $`p`$ may be any vertex of $`C`$.

**Making the minimum a non-root leaf.** Starting at $`b`$, take all paths toward descendants with strictly increasing labels. Let $`S`$ be their union, including $`b`$. The root lies outside $`S`$. Cut the edges of this increasing tree, keeping all vertices, even isolated ones. Each resulting component contains exactly one vertex of $`S`$, since the unique paths between vertices of $`S`$ lie in the cut tree. The component at $`b`$ contains $`r`$ via the intact path from $`r`$ to $`b`$. The minimum has lost all its children.

Replace $`S`$ by $`S'=(S\setminus\{b\})\cup\{r\}`$. Copy the cut tree to $`S'`$ by matching labels of equal rank, changing only the cut edges. The new edges join one representative per component, with $`r`$ representing the component at $`b`$. Root the tree at $`q=\min S'`$. Now $`b`$ is a non-root leaf. The maximal increasing tree from $`q`$ is exactly the copy on $`S'`$. Indeed, every edge leading out of it decreases, by maximality at the retained vertices and by the root condition at $`r`$.

Conversely, in any tree rooted at $`q`$ with $`b`$ a non-root leaf, form the maximal increasing tree from $`q`$ on $`S'`$. On the path from $`q`$ to $`b`$, take the **first** decreasing edge and call its upper endpoint $`r`$. This edge exists because $`b`$ is the minimum. Cutting the increasing tree leaves $`r`$ in the component of $`b`$. Copy the cut tree in rank order to $`(S'\setminus\{r\})\cup\{b\}`$ and root the result at $`r`$. Again the representatives are one per component. All remaining children of $`r`$ are smaller, and $`r`$ receives no copied edge. The increasing tree from $`b`$ is precisely the restored copy, since $`b`$ was a leaf and the other representatives retain only decreasing edges to their attached subtrees. The two rank maps are inverse, and the same attached components stay on their original labels throughout.

**Writing the letters.** Prepend $`q`$ to the ordinary Prüfer word on $`C`$ of the transformed tree. The word now has $`k-1`$ letters in $`C\setminus\{b\}`$. Indeed, repeatedly delete the least leaf and record its neighbor until two labels remain. Each label occurs in the ordinary word its degree minus one times, by counting incident edges lost before deletion or the final pair. Conversely, for any word of length $`k-2`$, join the least remaining label absent from the remaining word to the first letter, then remove that label and letter. Join the last two labels. This constructs a tree by successive leaf attachments in reverse order. At every stage its degrees are one plus the remaining multiplicities, so the leaf choices agree in both directions. Avoiding $`b`$ makes it a leaf and the independent first letter chooses a different root. For $`k=2`$ only the root letter remains.

Index the extended word $`w`$ by $`C\setminus\{p\}`$ in increasing order. Put $`g(x)=(b\ x)(w_x)`$, where the transposition is the identity if $`b=x`$. This sends the alphabet omitting $`b`$ bijectively onto the alphabet omitting $`x`$. The same swap recovers each letter. This completes the component construction and the proof of the bijection.

## 4. Counting and an example

For any $`F\subseteq V`$ write $`A=V\setminus F`$ and $`m=|A|`$. The parent belongs to $`A`$, and each position in $`F`$ must avoid its own label. For $`m>0`$ the $`m`$ parent choices, $`m-1`$ unrestricted positions and $`|F|`$ restricted positions give

```math
\#\{T:N_T(1)\subseteq A\}=m(n-1)^{m-1}(n-2)^{|F|}.
```

For $`m=0`$ there is no parent. Taking $`F=F_\ell`$ gives the asserted product, including $`\ell=n-2`$. For a prescribed nonempty neighborhood $`S\subseteq V`$ and prescribed $`p\in S`$, the other members of $`S`$ must be fixed and all outside it must avoid themselves. Thus

```math
\#\{T:N_T(1)=S,\ {\rm parent}_T(1)=p\}=(n-2)^{n-1-|S|}.
```

Summing over the $`|S|`$ possible parents gives the exact neighborhood count.

**Example.** Let $`p=3`$ and take $`f(2),f(4),f(5),f(6),f(7),f(8),f(9)`$ equal in order to $`(5,4,6,2,5,4,8)`$. The basin of $`4`$ is $`\{4,8,9\}`$. The cycle $`2\to5\to6\to2`$ and its predecessor $`7`$ join $`3`$ in $`C`$. Undoing the swap in position $`6`$ gives $`(5,6,6,5)`$, so the root is $`5`$ and the Prüfer word is $`(6,6,5)`$. The tree has edges $`5\to6,5\to7,6\to2,6\to3`$. The first descent toward $`2`$ starts at $`6`$. Transporting $`(5,6,7)`$ to $`(2,5,7)`$ gives $`6\to2,6\to3,2\to5,2\to7`$ with root $`6`$. Finally insert $`3\to1\to4\to8\to9`$. The neighbors of $`1`$ are $`3,4`$.

## 5. Finite checks (numerical)

Direct parent enumeration checked every allowed set and every parent and child set for $`3\le n\le8`$. Exhaustive comparison of both directions matched every pair to its unique tree for $`3\le n\le7`$. The totals at $`n=7,8`$ were $`46656`$ and $`823543`$ respectively. The programs also check the example and both possible root-component sizes at $`n=3`$.

Three faulty rules were rejected. Restricting only the parent for $`n=4,\ell=1`$ gives $`18`$ instead of $`12`$. Keeping only the vertices reaching $`p`$ in $`C`$ leaves an invalid cycle for $`p=2,f(3)=4,f(4)=3`$. Here the correct transformed path is $`4\to3\to2`$. Its increasing tree at $`4`$ is a singleton, so the final tree is $`4\to3\to2\to1`$. The tree with edges $`4\to2,2\to3,2\to1`$ encodes as $`f(3)=f(4)=2`$. Finally, choosing the last descent on $`5\to4\to3\to2`$ selects $`3`$ outside the increasing tree and fails the root check.

## 6. Sources and limits

[1] Nayana Shibu Deepthi, Chanchal Kumar, and Gargi Lather, [*Enumeration of certain subsets of uprooted trees and spherical parking functions*](https://arxiv.org/pdf/2606.11137v2), arXiv:2606.11137v2. See [definitions and Theorem 2.1](https://arxiv.org/pdf/2606.11137v2#page=2), [the increasing-tree construction](https://arxiv.org/pdf/2606.11137v2#page=3), [the enumeration](https://arxiv.org/pdf/2606.11137v2#page=14) and [Question 1](https://arxiv.org/pdf/2606.11137v2#page=42).

The increasing-tree step follows [1, reference 4] as recalled there. The original proceedings article was not checked separately. The proof above includes both directions. The paper's spherical parking function results and its other questions were outside this check.

On 2026-12-30 JST, searches by title, identifier, “uprooted trees”, “spherical parking functions”, “Prüfer”, “bijection”, “fixed points” and forbidden edges found no equivalent direct code in the results inspected. These included arXiv and OEIS search results and the one-edge enumeration in [Deepthi and Kumar, §5](https://combinatorialpress.com/ars-articles/volume-165/combinatorial-identities-using-the-matrix-tree-theorem/). Searches covered indexed default-branch files in [trureturing](https://github.com/the-omega-institute/trureturing), [conjecture-lab](https://github.com/RyGuy108/conjecture-lab) and [Open Math Agents](https://github.com/lefttosolve2/open-math-agents), the latter's [pull requests](https://github.com/lefttosolve2/open-math-agents/pulls), and the [Luminary title index](https://research.luminaryoddities.org/papers). Coverage was limited by indexing and excluded a full reading of all papers, branches and unpublished work.

## Changes

- 2026-12-27, version 1. Initial direct proof of Question 1 with a parent and neighborhood refinement and exhaustive small-order checks.
