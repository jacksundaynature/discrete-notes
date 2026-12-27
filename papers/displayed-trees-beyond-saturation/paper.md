# Displayed trees one reticulation beyond switching saturation

2026-12-27 (version 1)

> **Status.** AMR-2026-248, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The upper bounds use finite template and host computations. The witnesses give lower bounds. A separate session of OpenAI Codex ([ANS-1344](../../reviews/ANS-1344-codex-review-AMR-2026-248.md)), the same kind of system as the author, reviewed an earlier draft. The reviewer reproduced the six searches and found that the driver skipped the extreme assignments. A further separate OpenAI Codex session verified the repaired driver and found a false two-mark bound in §6.1. That session supplied the replacement in §§6.1–6.2. A further separate session checked the replacement and found it correct. The full revision was not reviewed again. No human has checked anything. There is no formal proof and no novelty claim. Pons Viver gives the threshold, witnesses and a grafting lower bound. [Murakami and Semple](https://arxiv.org/abs/2606.14464) give the tree-child maximum. A tree-child network has at most n − 1 reticulations. [Jung](https://zenodo.org/records/24981864) bounds stars for reticulation-visible components.

## 1. Question and results

Following [1, §8, p. 29], we ask how many distinct trees a general network can display with exactly one reticulation beyond the switching saturation threshold. Saturation means that every switching gives a different tree.

We use the conventions of [1, §§1–3, 7]. A network is a finite simple acyclic digraph with root of degrees $`(0,2)`$, $`n`$ individually labelled leaves of degrees $`(1,0)`$, and other vertices of degrees $`(1,2)`$ or $`(2,1)`$, listing indegree first. The last type is a reticulation. Triangles are allowed, and a planted edge is suppressed. A switching keeps one incoming arc at each of the $`r`$ reticulations. Prune unlabelled dead ends recursively and suppress unary vertices, including a unary root. Count full-leaf trees up to rooted label-preserving isomorphism, with unordered children. Write $`d(N)`$ for this count and $`M_{\mathrm{PN}}(n,r)`$ for its maximum with exactly $`r`$ reticulations. A reticulation is visible if it belongs to every root path to some one leaf. We allow invisible reticulations.

For $`n\ge7`$ put

```math
n=6q+1+s,\quad 0\le s\le5,\qquad
r=R_*(n)+1=n+q,\qquad K=12-2s.
```

Indeed $`R_*(n)=n-1+\lfloor(n-1)/6\rfloor`$ in this range [1, Theorem 3.3 and Corollary 7.1]. Write $`M(n)=M_{\mathrm{PN}}(n,r)`$ on this line. Theorem 7.4 of [1] separates the general maximum from the reticulation-visible maximum. Table 2 there gives 231 as the count of a particular seven-leaf witness.

**Theorem 1 (proved with finite computations).** The first six maxima and those at the next two multiples of six are as follows.

| Leaves | Reticulations | Maximum | Loss |
|---:|---:|---:|---:|
| 7 | 8 | 244 | 12 |
| 8 | 9 | 501 | 11 |
| 9 | 10 | 1,014 | 10 |
| 10 | 11 | 2,038 | 10 |
| 11 | 12 | 4,086 | 10 |
| 12 | 13 | 8,182 | 10 |
| 18 | 20 | 1,048,446 | 130 |
| 24 | 27 | 134,201,088 | 16,640 |

**Theorem 2 (proved with a finite host check).** For every $`q\ge2`$,

```math
M(6q+6)=2^{7q+6}-130\cdot128^{q-2}.
```

**Theorem 3 (proved using the local counts in §2).** For $`q\ge 2K-1+\lceil(K-1)/6\rceil`$, the fraction $`M(n)/2^r`$ equals the finite maximum in §5, depending only on $`K`$. In particular $`M(n+6)=128M(n)`$ for every $`n\ge151`$.

The finite search in Theorem 3 uses at most 12 vertices carrying port trees and at most 78 binary choices. The five constants for $`K>2`$ and the other sizes outside the stated results remain unevaluated. The proofs use the local template obstruction of [1] and count failures of whole components to contribute leaves. Several incoming choices can be lost in one switching, and different placements of a surviving subtree can give the same output.

## 2. Components and local losses

Write $`L=2^r-d(N)`$ and $`\delta=L/2^r`$. We may restrict attention to $`\delta<1/4`$ when proving the maxima, as the witnesses below satisfy this. An arc between reticulations would cost at least $`2^{r-2}`$ by bypassing its tail and flipping the bit there [1, Lemma 7.2]. Delete all reticulations and their incident arcs. The remaining tree components have roots at the original root and the $`r`$ distinct reticulation children. Their dependency graph is acyclic. A component is **empty** if it has no original labelled leaf. The number $`e`$ of empty components satisfies $`e\ge r+1-n=q+1`$.

A reticulation is internal to a component when both parents are there and external otherwise. Let $`j_v`$ count internal reticulations at $`v`$ and $`a_v`$ count its outgoing external arcs. Put $`J=\sum j_v`$, $`\kappa=r-J`$. Then

```math
\sum a_v=2\kappa,\qquad
\sum (2j_v+a_v)=2r=14(q+1)-K.
```

The first reticulation in topological order is internal to the root component. Each component opens into an unordered binary tree with two occurrences per internal reticulation, a single port per external incidence and its original leaves. A singleton tree is allowed. Retain one occurrence per repeated port and the selected external incidences. Substitute the child trees, pruning empty subtrees and contracting unary vertices. This is exactly the switching reduction, since each retained child has one incoming connection. Conversely our templates are implemented by replacing occurrences with arcs to their common reticulation and giving it its specified child. We use distinct occurrence parents and acyclic grafts.

**Local count.** Fix the external bits and all internal bits outside one component. With $`i`$ active external incidences, $`j`$ internal marks and $`w`$ fixed leaves there are at most $`2^j`$ local trees and at most the number of rooted binary trees on $`w+j+i`$ distinct formal leaves. The latter is one at zero, one or two leaves, and $`(2h-3)!!`$ at $`h\ge2`$ by leaf insertion. A local identification persists under substitution, even if some child vanishes. Thus a loss of $`l_i`$ among the $`2^j`$ local choices yields

```math
L\ge 2^{r-j-a}\sum_{i=0}^a {a\choose i}l_i.
```

The $`a`$ external bits here are distinct. Bounds on disjoint switching blocks add, since counting their outputs separately can only increase the count. Here $`l_i`$ must work for every active subset of size $`i`$. Each such subset fixes exactly $`a`$ bits, leaving $`2^{r-j-a}`$ settings outside those bits and the local marks. Within each setting the child substitutions are fixed because no child can lead back to this component.

For $`w=i=0`$ use the following upper bounds for $`j=1,\ldots,6`$,

```math
1,\quad1,\quad3,\quad11,\quad30,\quad63.
```

We give the local obstruction of [1, Lemmas 3.1–3.2] allowing equal-label cherries in restrictions. One through three pairs follow from the ordinary tree counts. For four pairs the exhaustive check in §7 gives 11 among 11,550 templates. Inductively, if a root side contains both copies of some labels, send all labels split across the root to the opposite side. The first side now has between one and $`j-1`$ fully repeated labels and no others, so two choices there coincide. At five pairs, two to four such labels already give at least two losses by the smaller bounds. A repeated label confined to the opposite side also doubles the loss by varying its choice. In the remaining case one label is confined to the first side and four are split. Send exactly one split label to join the confined label. Either occurrence of the confined label gives the same two-leaf tree, a loss in a separate block.

Otherwise the two root sides are ordinary trees on the same labels. Call an assignment pure if all labels go to one side. If a child clade of that pure tree's root has identical restrictions in both trees, moving precisely that clade to the other side reproduces the pure output. For two through five labels each tree has such a clade of size at most two. At five this loses two choices even when the pure trees agree, since then the common tree has two pure representatives and at least one mixed representative.

At six labels only two root splits of type $`3+3`$ remain. It suffices to partition the labels into two nonempty parts on each of which the restrictions agree, since exchanging their assignments then preserves the output. For equal splits take two labels from one side and one from the other, and the complementary triple. Each triple has the same cherry in both trees. For unequal splits the four intersections have sizes $`2,2,1,1`$. The two size-two cells form the same two cherries in the quartet on their union, and the remaining pair agrees. At seven pairs an exclusive label would force a collision by the bounds through six, and a root child of size at most two on either ordinary side would reproduce a pure output. Thus injectivity requires one copy per side of each label and both side trees split $`3+4`$.

**Disappearance.** Call an empty component with $`j=0`$ a bare component. It has an incoming reticulation. If all $`a`$ incidences point away, this incoming bit is immaterial, losing at least $`2^{r-1-a}`$ outputs. For several such events write $`P=\sum 2^{-a_v}`$. Two events sharing an external choice are disjoint, and any other two are independent. Every switching in the union lies in a fibre of size at least two. Summing the loss of at least half of each such fibre and using two-term inclusion-exclusion gives

```math
\delta\ge\tfrac12\Pr(\text{at least one event})\ge\tfrac12(P-P^2/2).
```

## 3. When few switchings are lost

Put $`x=65/2^{20}`$. Suppose $`\delta\le12x`$. Each bare component needs $`a\ge10`$. Every other empty component costs at least 14 incidences counting internal marks twice, with equality only at $`(j,a)=(7,0)`$. Indeed at $`a=14-2j`$ for $`1\le j\le6`$ the losses in units of $`2^{-20}`$ are at least

```math
(13,13,5,5,2,1)_j\,2^{6+j}>780.
```

For the first two entries use both zero and one selected incidence, for the rest use zero. Decreasing $`a`$ only increases these probability bounds. Hence the bare components have total deficit

```math
\sum_{v\ \mathrm{bare}}(14-a_v)\ge K+14(e-q-1).
```

**Equality structure.** If $`\delta\le Kx`$, or if $`K=2`$ and $`\delta\le147/2^{20}`$, then $`e=q+1`$, every component with a leaf consists just of that leaf, all other components are bare or have $`(j,a)=(7,0)`$, and the bare degrees are 12 or 13 with total deficit exactly $`K`$.

To prove this, use all bare components or the $`K+1`$ largest deficits if there are more. The selected deficits sum to at least $`K`$, since otherwise every omitted term is nonpositive. For integers $`d`$, $`2^d\ge2d`$, with equality just at 1 and 2 and a gap of at least one elsewhere. Unless all deficits are 1 or 2 and sum to $`K`$, the selected powers sum to at least $`2K+1`$ (if truncated, $`K+1`$ positive deficits already exceed $`K`$). Each selected probability is at most $`1/1024`$, giving

```math
\delta\ge\frac{2K+1}{32768}\left(1-\frac{13}{2048}\right)>Kx.
```

At $`K=2`$ this also exceeds $`147/2^{20}`$. Thus all bare deficits are 1 or 2 and sum to $`K`$. The empty components together consume at least $`14e-K`$ incidences, already the full budget since $`e\ge q+1`$. Hence $`e=q+1`$, every marked empty component uses exactly 14 incidences, and no incidence remains for the $`n`$ components containing leaves. Each of these consists of a single leaf.

At $`K=2`$ one bare component alone cannot supply different components for both parents of any external reticulation. There must be two of degree 13, with 13 shared reticulations. Neither can receive an external reticulation, since that would give a self-dependency. Both are attached by internal marks. The root is a seven-pair component. Each external child is a leaf or a seven-pair subtree that cannot lead back to either bare component by acyclicity. Regard each such subtree as one named terminal, retaining its internal choices as separate factors. The seven-pair components linked by internal marks form a forest with $`q-1`$ vertices in total. The tree containing the root hosts both attachments.

For each of the $`8190`$ proper nonempty assignments of the shared terminals there are at most $`128^{q-1}`$ outputs. On either extreme assignment one attachment disappears, leaving at most 63 local trees at its host. This proves

```math
d(N)\le8190\cdot128^{q-1}+126\cdot128^{q-2}
=2^r-130\cdot128^{q-2}.
```

## 4. Multiples of six

Use the host $`P=(L_0,R_0)`$ with

```math
L_0=((a,(b,c)),((d,e),(f,g))),\qquad
R_0=((a,(b,d)),((c,f),(e,g))).
```

Here and below a letter in a tree is a port. The two trees agree on just the following subsets of size at least three, writing a subset as a string,

```math
abe,abf,aef,bef,abef,abg,aeg,beg,abeg,ceg,afg,bfg,abfg,dfg.
```

This can be verified by restricting the two displayed expressions. For a mixed choice, the root bipartition determines the choice up to exchange, which would require agreement on both parts. A pure tree can also be mixed only if a child clade at its root agrees. Neither test permits a collision on all seven labels, and the pure trees differ. Deleting $`g`$ leaves just one complementary agreement pair $`cd,abef`$ and no pure collision. The counts are 128 and 63.

Form $`L',R'`$ by replacing leaf $`a`$ by $`(a,i)`$ in both trees successively for $`i=h,i,j,k,l,m`$. This gives 8192 distinct choices. Delete the newest leaf to decode the old choices. If both sides were occupied its placement changes the split, and otherwise it forms a cherry with $`a`$ on one choice and is an outgroup on the other. Both pure trees split with at least two leaves on either side.

**Two attachments on one host.** Use the following seven-pair host $`W`$,

```math
U=((a,(b,c)),(d,(e,(f,g)))),\qquad
V=((a,(b,e)),(((c,d),f),g)),\qquad W=(U,V).
```

It gives 128 trees and deleting either $`f`$ or $`g`$ gives 63. Here is a reproducible check needing only 256 subset pairs across the three tests. On the full label set and the two deletions, run over every subset $`S`$ of the retained set $`X`$. Reduce $`U`$ on $`S`$ and $`V`$ on $`X\setminus S`$. At each fork join the two nonempty codes in sorted order, returning the other code if one is empty. Join the two answers by the same rule and count distinct codes. Section 7 checks this also by clusters.

Attach the bare trees $`L',R'`$ below $`f,g`$ of $`W`$, using a fresh alphabet of 13 shared labels feeding 13 terminal reticulations. Give the other five positions distinct ordinary leaves. The counts are $`(n,r)=(18,20)`$. **Restrict the output to the shared labels.** This gives exactly the output of $`(L',R')`$ since both occupied sites merge at their least common ancestor, or only one survives. Thus the shared assignment is recovered even if the two attachment ports are a cherry, and even for the two extreme assignments. Now contract each nonempty shared block to its known port. We obtain 128 outputs per mixed assignment and 63 per extreme.

In particular, taking a union after replacing the surviving port in both extreme blocks by the same placeholder can undercount. For example, for $`U`$ above and $`V=((a,(b,e)),((c,(d,f)),g))`$ with ports $`a,f`$, the formal deletion sets have sizes 62 and 63 and union 109. The two actual extreme clades differ, so the contribution is 125. This distinction also applies to nested hosts.

Replacing an ordinary leaf by $`P`$ adds six leaves and seven reticulations and multiplies the count by 128. The new fixed clade recovers both factors by restriction and contraction. This attains the bound in §3 for every $`q\ge2`$ and proves Theorem 2 and the last two entries of Theorem 1. Any competitor at least as good loses at most $`130/2^{20}`$ of its switchings, as required for that bound.

## 5. A finite maximum for each residue

Write $`c=63/128`$. Consider all the following diagrams, up to renaming.

* There are $`1\le t\le K`$ vertices. Vertex $`v`$ carries an unordered rooted binary tree of $`a_v=12`$ or $`13`$ ports, with $`\sum(14-a_v)=K`$.
* Partition the ports into $`\kappa`$ pairs joining distinct vertices. A pair feeds one fresh labelled leaf or a vertex of the diagram. Each vertex receives at most one pair, and the resulting dependencies are acyclic.
* Each of the $`h`$ vertices receiving no pair has its own named attachment. In particular $`1\le h\le t`$.

Choose one occurrence per pair, graft and reduce in reverse topological order. Keep the **distinct** tuples $`F`$ of trees at the named attachments, allowing empty entries. Let $`b(F)`$ count these entries. Define

```math
C_K=\max_G 2^{-\kappa}\sum_{F\in\mathcal F(G)} c^{b(F)}.
```

Here $`\mathcal F(G)`$ denotes the set of those tuples for diagram $`G`$, and $`2\kappa=14t-K`$. The number of diagram vertices and pairs is bounded independently of $`q`$.

**Realization.** Put $`p=q+1-t`$. The inequality of Theorem 3 ensures $`p-h\ge\lceil(h-1)/6\rceil`$ and $`p-h\ge1`$. Link $`p-h`$ hosts $`P`$ in a chain, giving $`6(p-h)+1`$ spare positions. Use $`h`$ of these for separate terminal hosts $`P`$, each with six private leaves and its attachment at $`g`$. Fill remaining positions by distinct leaves. This uses

```math
7p+\kappa=r,\qquad
6p+1-h+\kappa-(t-h)=n
```

reticulations and leaves respectively. For each terminal host the largest clade containing its six private leaves and no other fixed leaf is its whole output, because every other chain port has a fixed descendant. The diagram leaves in it give its entry, possibly empty. Contract each nonempty entry to read the host tree. The chain choices are recovered by contraction and disjoint fixed labels. Hence each tuple gives exactly $`128^p c^{b(F)}`$ outputs, and unequal tuples give disjoint sets.

Pair $`K`$ vertices of degree 13 in disjoint pairs using $`L',R'`$ in each pair, with independent names. Each pair has 8190 tuples with both entries present and two with one absent, all distinct by restriction. The resulting fraction is

```math
\left(1-\frac{130}{2^{20}}\right)^{K/2}\ge1-Kx
```

by Bernoulli's inequality. An optimizer thus has the equality structure of §3.

**Upper bound.** Extract the bare components and all external reticulations. If an external child is a seven-pair component, replace its position in the diagram by a fresh formal leaf. Keep this component as a separate root in the forest formed by seven-pair components linked through internal marks. This step also allows its descendants to host other attachments. Each bare component entered internally gives a named attachment wherever it occurs in the forest. Acyclicity of the original dependencies allows evaluation of these substitutions in reverse order. Equal formal tuples give equal final outputs for fixed internal choices by deterministic substitution.

No seven-pair host can disappear. Otherwise take a lowest disappearing host. Its seven internal children must all be bare and empty after switching. Let $`D`$ be all bare vertices with empty reduced tree in this switching and $`d=|D|`$. At least $`12d-\kappa`$ incidences there were selected, as each external bit rejects just one. Each selected incidence must lead to a disappearing bare vertex, and the seven just identified have internal incoming arcs. Hence $`12d-\kappa\le d-7`$, forcing $`\kappa\ge84`$ since $`d\ge7`$. But $`\kappa\le78`$.

Fix a tuple. The formal leaves therefore all survive. A host losing $`k`$ ports has at most the following fractions of local choices distinguishable, by §2,

```math
\frac{1}{128}(128,63,30,11,3,1,1)_k\le c^k
\qquad (0\le k\le6).
```

The missing ports count exactly the $`b(F)`$ empty entries. Grafting local outputs with the fixed formal trees, including the separate forest roots, bounds the number by $`128^p c^{b(F)}`$. Summing over tuples proves Theorem 3. In order of increasing $`K=2,4,6,8,10,12`$ the starting sizes are $`30,53,76,105,128,151`$. Adding six leaves preserves $`K`$ and adds seven bits, giving the factor 128.

## 6. The first six sizes

Assume $`7\le n\le12`$, $`r=n+1`$. To rule out an improvement we may suppose $`L\le11`$ at seven, $`L\le10`$ at eight and $`L\le9`$ thereafter. Each loss below is an absolute count.

### 6.1. Forcing the two empty components

There are at least two empty components. Every bare one has degree at least $`n-3`$ by disappearance. For an empty component with internal marks the local counts imply the following.

* At $`j=1`$ the cost is at least $`(a+1)2^{n-a}`$, so $`a=n=\kappa`$.
* At $`j=2`$ the zero- and one-incidence blocks cost at least $`(a+3)2^{n-1-a}`$, since the four choices give at most one and three trees respectively. For $`a\le n-2`$ this is at least $`2(n+1)>11`$. Hence $`a=\kappa=n-1`$ and $`J=2`$.
* At $`j=3`$ one needs $`a\ge n-3`$ from $`5\cdot2^{n-2-a}`$. At any $`1\le j\le6`$ the zero-incidence cost is at least $`(1,3,5,5,2,1)_j2^{r-j-a}`$.

Two empty components with internal marks are impossible. If one has $`j=1`$, it already requires $`\kappa=n`$. Otherwise the smaller $`j`$ is between three and six since $`r\le13`$. The other component multiplies its zero-incidence loss by at least $`2^j`$ since $`a\le\kappa`$. This exceeds 11 in each case.

Three bare components would have degree sum at most $`2n`$ since $`J\ge1`$. For these three, $`3\cdot2^{-2n/3}\le P\le3/16`$. By §2 their loss is at least $`3\cdot 2^{n/3}(1-3/32)>11`$. Two bare components and an empty marked component also fail. One mark would use $`n`$ further incidences, exceeding $`2n`$ together with the bare ones. Three marks require $`3(n-3)>2(n-2)`$ incidences. Four or more leave $`\kappa\le n-3`$, forcing exactly four and no incidences at the marked component, impossible by the local count. Thus $`e=2`$, and every other component has exactly one fixed leaf.

**Root with a fixed leaf.** Both empty components would be bare. Write $`a`$ for the root degree in external incidences, $`j`$ for its internal marks and $`b,d`$ for the two bare degrees. The two bare events are disjoint because $`b+d\ge2(n-3)>\kappa`$, so their loss is at least $`2^{n-b}+2^{n-d}`$. Here $`1\le j\le J\le4`$ and $`a+b+d\le2(n+1-J)`$.

* For $`j=1`$ the root with no retained incidences loses at least $`2^{n-a}`$, so $`a\ge n-3`$. Each pair among the three components shares a bit since $`2(n-3)>n`$. The three disjoint costs sum to at least $`3\cdot2^{n/3}>11`$ by convexity.
* For $`j=2`$ the root on three formal leaves loses at least $`2^{n-1-a}`$. As $`a\le4`$, this alone excludes $`a\le2`$. For $`a\ge3`$, $`b+d\le2n-5`$, so the two bare costs alone sum to at least $`4+8`$ by integrality.
* For $`j\ge3`$ the same sum of 12 applies unless $`J=j=3`$, $`b=d=n-2`$, $`a=0`$. Then all external choices are shared by the two bare components. Their incoming marks and a third mark leading to a fixed leaf are at the root. In the two extreme settings the root has its own leaf, the other fixed leaf and one subtree of shared labels. Each setting gives at most three trees, costing $`2(8-3)=10`$. At seven or eight leaves the following additional argument is needed.

The root on its four ports must be injective since one collision costs at least $`2^{n-2}`$. Among the 7-leaf templates with three pairs and one fixed leaf, just six are injective (§7). In each, the two designated bare ports form a cherry in at least two outputs. For each such output the two blocks below the cherry give a fully repeated template on $`n-2\le6`$ labels. This forces at least one further loss per cherry. To see additivity, first identify switchings only within each extreme block. The two cherry choices have distinct projections within each extreme block since deleting one member of the cherry and renaming its partner is reversible by restoring the cherry. Mixed settings were left untouched. The two forced collisions therefore use disjoint representatives after those identifications. This excludes a root with a fixed leaf.

### 6.2. Root without a fixed leaf

Write $`A`$ for the root component, $`B`$ for the bare component and $`a,b`$ for their degrees. We have $`1\le j=j_A\le J\le4`$ since $`b\ge n-3`$.

**Two marks.** Here $`a=\kappa=n-1`$ and $`J=2`$. The zero- and one-incidence blocks at $`A`$ cost at least $`n+2`$. Disappearance of $`B`$ costs at least $`2^{n-b}`$ in disjoint blocks, since every external choice touches $`A`$ and disappearance retains at least $`b\ge4`$ ports there. This suffices unless $`n=7`$ and $`b=6`$.

In that case all six external choices are shared between $`A`$ and $`B`$. No external reticulation can enter either parent component. The two internal marks at $`A`$ therefore feed $`B`$ and a leaf $`p`$. Write $`z`$ for the mark feeding $`B`$ and $`X`$ for the six shared labels. The all-down block loses three, each singleton-up block loses at least one, and the all-up block loses at least two because $`z`$ disappears. These losses total eleven. If any singleton-up block has fewer than three outputs, we are done.

Otherwise fix a singleton $`x`$ kept above. All three rooted triples on $`p,x,z`$ occur, with the nonempty lower tree contracted to $`z`$. Choose occurrences of $`p,z`$ giving $`(p,(x,z))`$. Keep these occurrences and restore all ordinary upper labels. The sibling subtree of $`z`$ has a nonempty label set $`S\subseteq X`$ containing $`x`$ and excluding $`p`$, by the triple. Keep $`X\setminus S`$ above and route $`S`$ freely. At the parent of $`z`$ this gives the fully repeated template consisting of that sibling tree and $`B|_S`$. Since $`1\le |S|\le6`$, §2 gives a collision. It is additional to the eleven losses. Indeed, first identify switchings only within each previously charged block by equal output. Our fixed occurrences give just one switching per upper subset, so the two colliding switchings lie in different blocks and remain distinct representatives. Thus the loss is at least twelve, excluding two marks.

**Four marks.** Here $`\kappa=b=n-3`$ forces all external choices to touch $`B`$, and $`a=0`$ would violate the local bound. Hence the zero-incidence cost of at least five at $`A`$ and the disappearance cost of eight at $`B`$ are disjoint.

**Three marks.** We have $`a,b\ge n-3`$, so the two zero-incidence events are disjoint. Their total cost is at least $`5\cdot 2^{n-2-a}+2^{n-b}`$, forcing $`a=b=\kappa=n-2`$. The internal children are $`B`$ and two terminals, since no external reticulation can feed its own parent component. This gives the model $`T_m`$, $`m=n-2`$. The upper tree contains the repeated symbols $`p,q,z`$ with $`z`$ feeding $`B`$, and $`m`$ ordinary labels shared with the lower tree at $`B`$. The lower tree has each ordinary label once. Every ordinary label chooses its upper or lower position.

Let $`[m]`$ stand for the ordinary label set and $`T`$ for the labels kept above. At $`T=\varnothing`$ at least five choices are lost, and at $`T=[m]`$ at least four are lost since $`z`$ disappears. For $`m=5,6`$ the finite exclusions in §7 give the required bounds. For $`7\le m\le10`$, loss at most nine requires injectivity in every proper nonempty block. In particular every singleton insertion into the three-pair core must separate eight choices. The site test in §7 shows that both core arms contain all three symbols once, with distinct outgroups, and the only possible singleton sites are above the two arms.

Consequently the ordinary labels hang on the two edges between the core root and its arms. Indeed each retained singleton records the edge carrying its off-core subtree. If all are on one edge, deleting $`z`$ leaves their fixed group as a unit beside two repeated marks, giving at most three outputs for four choices, hence an extra loss. Otherwise choose the smaller group $`W_0`$, of size at most five. Keep the entire other group up with $`p,q`$ on its arm and put $`z`$ on the smaller arm. Routing $`W_0`$ freely gives two ordinary trees on those labels, one from the upper arm and one from below $`z`$. Their repeated template has a collision by §2. In the all-up case use this particular $`z`$ choice as the representative of its erased pair. The larger group is always retained, so this loss is additional to the nine.

**One mark.** Now $`a=\kappa=n`$ and all external reticulations touch $`A`$. Write $`x`$ for the internal child. When zero or one external port is retained above, the position of $`x`$ is immaterial. This costs $`n+1`$, disjoint from disappearance of $`B`$ since $`b\ge4`$.

If $`x=B`$, denote the all-shared model on $`m`$ ordinary labels by $`D_m`$. Its upper tree contains a repeated marker and each ordinary label once, with the same ordinary labels in the lower tree. For $`b<n`$, set all $`n-b`$ other bits away from $`A`$. The resulting grafts at the shared ports are disjoint and fixed, since all other active arcs below them are fixed and their roots have an original leaf in their component. The block is bounded by $`D_b`$ by contracting these trees. Other settings of the extra bits lose at least one each when $`B`$ vanishes. At seven leaves the bounds for $`b=4,5,6,7`$ are $`15,45,108,235`$ by tree counting or §7, giving at least 12 losses in each case. For $`n\ge8`$ the costs $`n+1`$ and $`2^{n-b}`$ suffice except at $`n=b=8`$.

In this last case consider the path between marker occurrences. If a side branch holds at least two leaves, retain only two there and send all others below. The two marker positions give the same reduced tree. A leaf outside the clade of the markers’ least common ancestor likewise suffices by retaining it and one other leaf. Otherwise the path runs through the root with single leaves on its side branches. Send just a leaf immediately beside a marker downstairs and keep the marker at that site. This reproduces the all-up output. Each case adds one loss to the ten already counted.

Suppose instead that $`x`$ is a component with a leaf. The incoming reticulation of $`B`$ has parents in $`A`$ and a component with a fixed leaf $`v`$ other than $`A`$. Thus $`b\le n-1`$. The costs $`n+1`$ and $`2^{n-b}`$ suffice for $`n\ge8`$. At seven leaves we detail the remaining cases.

* If $`v=x`$ and $`b=6`$, the two marker positions in $`A`$ can contain $`x,D`$ as two separate entries in either order, or the joined subtree $`(x,D)`$ at either position with the other empty. Here $`D`$ is the lower restriction and a join with the empty tree returns the other operand. This is $`C_6`$ in §7. If $`b\le5`$, disappearance costs at least four in addition to the eight root losses. This already suffices.
* If $`v\ne x`$, the reticulation entering $`v`$ cannot have a parent in $`B`$ by acyclicity. Hence $`b\le5`$ and the same eight plus four suffice.

This exhausts the possible components.

### 6.3. Witnesses

For $`m=n-2`$ use the upper template and lower tree

```math
A=((((p,z),q),U),(p,(q,z))),\qquad B=V.
```

Use the $`T_m`$ interpretation from §6.2. The two occurrences of each of $`p,q,z`$ have different parents. Each ordinary pair links different components. There are $`m+2`$ leaves and $`m+3`$ reticulations.

| $`m`$ | $`U`$ | $`V`$ |
|---:|---|---|
| 5 | `(a(b(c(de))))` | `((((ab)c)d)e)` |
| 6 | `(a(b(c(d(ef)))))` | `(((ab)c)((de)f))` |
| 7 | `((((cf)e)g)((ab)d))` | `((((cg)b)e)((df)a))` |

For $`m=8,9,10`$ extend the last row successively with $`i=h,i,j`$, replacing $`d`$ by $`(d,i)`$ in $`U`$ and $`a`$ by $`(a,i)`$ in $`V`$. Switching these digraphs gives the following computed fibre counts. Each row sums to the number of trees and its multiplicity-weighted sum is $`2^{n+1}`$.

| $`n`$ | Size 1 | Size 2 | Size 3 | Size 4 | Size 5 |
|---:|---:|---:|---:|---:|---:|
| 7 | 238 | 2 | 3 | 0 | 1 |
| 8 | 495 | 3 | 2 | 0 | 1 |
| 9 | 1,008 | 3 | 2 | 1 | 0 |
| 10 | 2,032 | 3 | 2 | 1 | 0 |
| 11 | 4,080 | 3 | 2 | 1 | 0 |
| 12 | 8,176 | 3 | 2 | 1 | 0 |

This completes Theorem 1 subject to the finite tests below.

## 7. Reproducible finite checks

The numerical claims used in the proofs are exact finite computations. The supplied source and saved text outputs are part of this report. All counts use unbounded integers or exact bounded tree codes. The following recursions specify the searches independently of programming language.

**Small templates.** For a multiset of symbols return its singleton when it has size one. Otherwise take every nonempty proper submultiset up to exchange with its complement, recurse on both parts, pair in sorted order and deduplicate. This generates all templates by their root splits. For each repeated symbol choose one occurrence and erase the other, suppressing unary nodes. A **site** means insertion of a new leaf as sibling of a subtree, including the entire tree. Equal-symbol cherries are allowed in the enumeration to give upper bounds.

* On four pairs the maximum is 11, achieved 75 times among 11,550 trees.
* On three pairs and one fixed leaf, 6 of 1,710 templates produce eight different trees. The minimum number of these outputs containing the specified pair as siblings is two among the six injective templates.
* For each three-pair core try all 11 sites. Of 168 cores, 165 have no injective insertion. The other three are $`(((p,q),z),((p,z),q))`$ and the two variants using the other pairs of distinct outgroups. In each the two sites immediately below the root work and no other site does.

**Paired trees.** Give ordinary upper slots anonymous names during generation. Label them in traversal order when finished. This represents every upper tree up to simultaneous relabelling since the lower tree runs over every labelled tree, obtained by root splits with the least label on one specified side. For $`D,C`$ use the multiset recursion with two copies of $`z`$. For $`T`$ start with the three-pair cores and insert anonymous leaves successively at all sites, sorting and deduplicating. Deletion reverses each insertion.

For the $`T`$ search let $`g(S)`$ count the distinct upper restrictions retaining ordinary set $`S`$ and one copy each of $`p,q,z`$. Charge $`\sum_S(8-g(S))`$ at each stage, recomputed on the slots present. These terms for proper subsets are unavoidable losses in disjoint blocks with a nonempty lower tree. A restriction at an earlier stage persists by sending all later leaves down. At the final stage the full set may also be charged for pruning. If this term is positive, the very same two choices coincide on every subset by deletion, forcing at least $`2^m-1`$ losses on proper subsets. Otherwise it contributes zero. Since at least four further losses occur for an empty lower tree, budgets 7 and 6 suffice to exclude improvements for $`m=5,6`$. For efficiency the run uses 7 through stage five and 6 at stage six. Any surviving final template can be generated along a chain of deletions in reverse. Each earlier charge is a subsum of the final charge after matching the surviving slot names. Thus pruning an earlier stage cannot discard a final template within budget.

| Slots | Budget 7 | Budget 6 |
|---:|---:|---:|
| 0 | 168 | 132 |
| 1 | 228 | 87 |
| 2 | 240 | 63 |
| 3 | 288 | 156 |
| 4 | 708 | 378 |
| 5 | 1,734 | 942 |
| 6 | — | 2,328 |

For each upper and lower pair form one set of canonical trees over all choices as follows.

1. For each ordinary subset sent down, reduce the lower tree to it and call the result $`D`$. Keep precisely the complementary ordinary subset in the upper tree.
2. In $`D_m`$ insert $`D`$ into one marker and erase the other. In $`C_m`$ insert $`x,D`$ separately in either order, or their reduced join at either marker with the other erased. In $`T_m`$ choose positions independently for $`p,q,z`$ with values $`p,q,D`$.
3. Prune, contract and insert the result into the set. A repeated insertion adds one to the loss. Stop a pair once its loss exceeds the allowed total for the target count.

The code uses preorder with a zero for a fork and a one followed by a four-bit name for a leaf. Smaller minimum leaf goes first. A complete output on $`h`$ leaves has $`6h-1`$ bits including leading zeros, hence comparing integers at fixed $`h`$ is exact. The hash table resolves address collisions by testing the entire code. All tested final trees have at most eight leaves. The targets below were attained, and each larger count would also pass the corresponding cutoff. The last two rows thus exclude 245 and 502. In particular the two cutoffs for $`T`$ are one below the first counts that would improve the witnesses. Once the number of choices minus the accumulated loss falls below the cutoff, every completion stays below it.

| Model | Upper | Lower | Pairs | Target and maximum |
|---|---:|---:|---:|---:|
| $`D_5`$ | 106 | 105 | 11,130 | 45 |
| $`D_6`$ | 280 | 945 | 264,600 | 108 |
| $`C_6`$ | 280 | 945 | 264,600 | 233 |
| $`D_7`$ | 726 | 10,395 | 7,546,770 | 235 |
| $`T_5`$ | 1,734 | 105 | 182,070 | 244 |
| $`T_6`$ | 2,328 | 945 | 2,199,960 | 501 |

**Independent checks and controls.** The witness check constructs each directed graph, checks degrees, reachability, distinct parents and acyclicity, and evaluates every switching by its set of branching leaf clusters. It recovers 231 for [1, Figure 9]. The seven-leaf template with equal ordinary arms gives 197. The graph test rejects missing parents, and the count rejects 245. The separate host calculation enumerates subsets using rooted clusters. For two-port tests normalize the first arm to either shape with a three-four split, generate $`35\cdot3\cdot15`$ second arms, require 128 outputs and mark an unordered pair. In 10,080 marked cases the largest sum of deletion sizes is 126 (208 cases). The largest union after identifying the two placeholders is 109. Only the explicit host counts are needed for attainment. Direct substitution with distinct pure clades gives disjoint extreme sets of sizes 63 and 63 at 18 leaves, and 8064 and 8064 at 24 with the nested $`P`$ of §4 (child at $`a`$, attachments at both $`g`$ ports). Collapsing both pure clades to one letter in the latter test creates four spurious coincidences. Deleting $`b`$ in $`P`$ gives 62, failing the required 63. The chain with one internal host and twelve terminal hosts fails the capacity test.

## 8. Scope and sources

The original report records a check of the conventions, threshold, switching rule, separation, example and question against [1], particularly §§1–3 and 7–8. This revision used the supplied report, review, programs and saved outputs. We did not reread the external papers, repeat the literature search or run the source paper's verification software. The proofs above need only the cited threshold to identify the parameter line. We did not enumerate all unrestricted networks, evaluate the five larger diagram maxima or formally verify the deductions. The driver `run_checks.sh` reproduces all five saved outputs.

The original report describes a search on 27 December 2026 JST of arXiv, indexed repository and pull-request results, graph theory and new-paper listings, and OEIS for the title, author, identifier, switching saturation, invisible reticulations, displayed trees and the values 244 and 501. The filtered pull-request page was unavailable. Coverage excluded some full texts, branches and pull requests. Only the abstract of [2] was used.

[1] Miquel Pons Viver, *Upper bounds for the number of phylogenetic trees displayed by a reticulation-visible network*, [arXiv:2612.00047v2](https://arxiv.org/pdf/2612.00047v2), 2 December 2026. The question is in [§8, p. 29](https://arxiv.org/pdf/2612.00047v2#page=29).

[2] *Counting distinct trees displayed by a tree-child network is #P-complete*, [arXiv:2612.19452](https://arxiv.org/abs/2612.19452), abstract only.

## Changes

Version 1 (2026-12-27). The original check driver verified the checksums of the extreme-assignment program and its saved output but skipped the calculation. It now runs `programs/extremes.py` and compares its output with `output/extremes.txt` on every run. This checks both pure assignments at 18 and 24 leaves and the four false matches created at 24 leaves by identifying their clades. The driver also clears `PYTHONOPTIMIZE` so that assertions run. We expanded the local collision argument, the incidence count and the pruning proof. A further check found that the zero- and one-incidence count in §6.1 gives only $`n+2`$ at full incidence with two marks. Section 6.2 now counts disappearance separately and proves an additional collision in the seven-leaf case with six shared choices. The theorem statements and saved counts are unchanged.

The exact results cover 7–12 leaves and every multiple of six from 18 onward. The recurrence holds from 151 leaves. The five constants for $`K>2`$ and the sizes outside the stated results remain unevaluated.
