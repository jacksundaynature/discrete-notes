# Referee report on *Nonvanishing and row bounds for the edge ideals of generalized Andrásfai graphs with the exterior cycle removed*

> *Editorial note (2026-12-28, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on version 1 of [AMR-2026-306](../papers/andrasfai-betti-support/paper.md) in a separate session of the same kind of system as the author. The reviewer independently reproduced the five binary Betti diagrams, the layer checks and the fault tests. Another separate OpenAI Codex session checked the proof and independently reproduced the binary diagrams. No proof repair was required. The attribution and publication edits were not reviewed again. The reviewer’s own verification programs are not included. The heading is moved above the verdict and standardized. The version reviewed is identified. The original verdict and line numbers refer to that text. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `23e8e2dd71077cf373bf3ceab1bc8e2a355916ba936beeee86786a02c81609a5`.

CORRECT

## Results

**PROVED — CORRECT.** The theorem in `paper.md`, lines 9–33, holds over every field. All positions predicted by Conjecture 8.2 occur, the exceptional coefficient is one, and the stated upper bounds and sufficient conditions for exact row support follow. The opening summary accurately describes a partial result.

**COMPUTED — CORRECT.** I independently reproduced every coefficient and every zero in the five saved diagrams over \(\mathbb F_2\). I also checked the matching, folds, links, two-step neighborhoods and all four families of layer masks. The supplied reproduction script passed in a working copy, including all three fault tests.

**COMPUTED — Additional check.** At \((t,k)=(4,5)\), the three positions left undecided by the paper’s general argument in row \(j=3\) vanish **over every field**. A separate deletion-and-link calculation certified this for all 124,202 subsets of sizes 9, 10 and 11. I give the complete algorithm below.

**OPEN — CORRECT as a description of the paper’s scope.** The remaining general exclusion stated in `paper.md`, lines 116–120, follows from the proved bounds and the cited \(t=3\) theorem. The paper makes no inference from binary vanishing to arbitrary-field vanishing.

## PROVED — Source and theorem

### CORRECT — Source, conventions and quantifiers

`paper.md`, lines 9–21, 33, 37–40, 116 and 124.

I read the source’s graph and grading definitions, Hochster formula, relevant boundary results, Theorem 7.1 and Conjecture 8.2 in the supplied text of [Asensio, García-Marco and Gimenez, arXiv:2605.11320v1](https://arxiv.org/pdf/2605.11320#page=19).

Source §2.1, equation (1), gives the positive differences congruent to \(1\bmod t\) except \(1,n-1\). With \(m=k-1\) and \(n=tm+2\), these are \(1+qt\), \(1\le q\le m-1\). Subtraction from \(n\) replaces \(q\) by \(m-q\), so the undirected degree is \(m-1\), including when a step is its own negative. Source §2.2 uses the resolution of the edge ideal itself and assigns \(\beta_{i,i+j}\) to column \(i\), row \(j\).

For \(r=j-1,\ s=i+j\), the source’s ordinary interval becomes
\[
j-2\le i\le(j-1)(k-2)-1
\iff 2r\le s\le rm.
\]
The row range becomes \(1\le r\le t\). The exceptional column and row give \(s=t(k-2)+t+2=n\) and \(r=t+1\). All quantifiers agree, including \(k=3\).

The source treats the linear strand in §3, the main diagonal in §4 with the matching case also described at the end of §2, the last row in Theorem 5.1, projective dimension in Theorem 6.15 and \(t=3\) in Theorem 7.1. In the latter case the ordinary right endpoints are \(k-3,2k-5,3k-7\), and the exceptional column is \(3k-6\), exactly as required.

### CORRECT — Exact sequence, folds and minimum size

`paper.md`, lines 37–48.

Write \(B_r(H)=\widetilde H_{r-1}(\mathop{\mathrm{Ind}}H;K)\). Source Proposition 2.3 gives the sum of these dimensions over induced subgraphs of size \(s\). For a nonempty set, \(B_0=0\). The complex of the empty graph on zero vertices consists of the empty face and gives \(B_0=K\).

The deletion and closed star of \(x\) have union \(\mathop{\mathrm{Ind}}H\) and intersection \(\mathop{\mathrm{Ind}}(H-N[x])\). The augmented chain sequence gives
\[
B_r(H-N[x])\to B_r(H-x)\to B_r(H)
 \to B_{r-1}(H-N[x])\to B_{r-1}(H-x).
\]
This convention includes the case of a link consisting only of the empty face. A leaf at \(x\) makes the deletion of \(x\) a cone, giving the asserted shift. If \(N(u)\subseteq N(v)\) and \(u\ne v\), adjacency of \(u,v\) would imply \(v\in N(v)\). Thus the replacement \(v\mapsto u\) is simplicial, and the union of each face with its image is independent. This proves the fold by contiguity.

For a minimal induced witness in positive index \(r\), every deletion has zero \(B_r\). Exactness injects the nonzero group into \(B_{r-1}\) of the link. There are no isolates, so passing to this link removes at least two vertices. Induction from \(r=0\) gives \(s\ge2r\).

### CORRECT — Every predicted ordinary size

`paper.md`, lines 50–58.

The two initial blocks have internal differences at most \(r-1<t+1\). The cross differences lie in \([t+2-r,t+r]\subseteq[2,2t]\), which contains exactly one permitted difference, \(t+1\). This gives \(r\) disjoint edges and no other edges. Repeated leaf removal gives \(B_r=K\) and zero in the other indices.

For an appended \(x=qt+i\), where \(2\le q\le m-1\) and \(1\le i\le r\), the vertex \(x-t\) has already appeared. The prefix omits \(x+1\), including the boundary \(r=t,\ q=m-1,\ i=t\), where \(x+1=tm+1\). In the ambient graph,
\[
N_G(x-t)=\{x+1+at:0\le a\le m-2\}.
\]
All terms except \(x+1\) belong to \(N_G(x)\). Restricting to the prefix therefore allows deletion of \(x\) by folding. There are \(r(m-2)\) additions, so every size through \(rm\) occurs. For \(m=2\) the initial matching already has the final size.

For example, at \((t,k,r)=(4,5,2)\) the initial edges are \(0\,5\) and \(1\,6\). Append \(9,10,13,14\) in that order. Their respective folding partners are \(5,6,9,10\), and the respective absent successors are \(10,11,14,15\) at the moment of addition. These five prefixes realize \(s=4,5,6,7,8\), or columns \(1,\ldots,5\) in row three.

### CORRECT — Layer lemma and its application to a link

`paper.md`, lines 62–77.

The layer rule is that **every** pair in successive layers with strictly increasing labels is an edge, and these are all edges. Making the “if and only if” explicit in line 62 would clarify the hypothesis used for nesting.

For \(r>0\), let \(A\) be the first occupied layer, with maximum \(a\). Its left side is empty, so the vertex \(a\) has neighborhood contained in that of every other vertex of \(A\). Fold those others away. The next layer \(B\) must have maximum \(b>a\), since otherwise \(a\) is isolated. Every label above \(a\) in \(B\) sees \(a\) on the left, and the right neighborhoods shrink with increasing label. Keep \(b\) and fold away the other labels above \(a\). Now \(a\) is a leaf at \(b\).

Removing \(N[b]\) after the folds costs, in the original graph, all of \(A\), the labels above \(a\) in \(B\), and the labels above \(b\) in the following layer \(C\). The total is at most
\[
(a+1)+(b-a)+(m-1-b)=m.
\]
The residual graph has nonzero \(B_{r-1}\) and fits in at most \(h-1\) layers. Empty layers cause no problem, and for a single layer only the empty graph contributes. Induction gives both \(s\le rm\) and \(r\le h-1\).

For \(L=G-N_G[0]\), the surviving vertices are \(1,tm+1\) and \(qt+i\) for \(2\le i\le t,\ 0\le q<m\). Between interior vertices the difference of layer indices lies between \(-(t-2)\) and \(t-2\). The only value congruent to \(1\bmod t\) is \(1\). The difference must then have a strictly positive label increment. The two singleton ends see respectively the positive labels of \(A_2\) and the labels below \(m-1\) of \(A_t\). Their mutual difference is \(tm\), which is forbidden. This also covers \(t=3\). The full model has \(t+1\) layers, and dropping either end leaves at most \(t\).

### CORRECT — Full graph, proper subsets and the general bound

`paper.md`, lines 81–89.

In \(G-0\), process \(x=tm+1,\ldots,t+1\) downwards. The successor is absent modulo \(n\), and \(1\le x-t<x\) is present. The same fold as in the witnesses leaves the independent vertices \(1,\ldots,t\), so \(G-0\) has zero reduced homology. Rotation gives this conclusion for every single deletion.

In \(L\), label \(m-1\) of \(A_2\) has only the first end as neighbor. Removing the closed neighborhood of that end leaves label zero of \(A_2\) as the new end. Repeating through \(A_t\) takes \(t-1\) shifts and leaves the edge between label zero of \(A_t\) and the last singleton. Thus \(L\) has only \(B_t=K\). Exactness at zero gives only \(B_{t+1}(G)=K\). There is one full vertex set, so the exceptional coefficient is one.

In a nonempty proper set, some present \(x\) has absent cyclic predecessor. After translating \(x\) to zero, the link misses the last end of \(L\). Its index is at most \(t-1\). Induction on subset size bounds the deletion index by \(t\), so exactness bounds the proper witness index by \(t\) as well.

For a proper witness of index \(1\le r\le t\), the full graph has zero \(B_r\). Add missing vertices until the first set with zero \(B_r\), writing \(S\) for its predecessor and \(x\) for the added vertex. Exactness gives
\[
B_r(G[S\setminus N_G(x)])\twoheadrightarrow B_r(G[S])\ne0.
\]
The group on the left has index \(r\), and its graph lies in a translate of \(L\). Consequently
\[
|W|\le |S|\le rm+(m-1).
\]
Properness also gives \(s\le n-1\). For \(r=t\), the only proper size exceeding \(tm\) is \(n-1\), already excluded by single-deletion acyclicity. This verifies the endpoint and the index in the first-addition argument.

### CORRECT — Small degrees and the linear strand

`paper.md`, lines 91 and 108.

For \(m=2\) the only step is \(t+1=n/2\), so a witness is a union of whole matching edges and has size \(2r\). For \(m=3\) the two steps are \(\pm(t+1)\) and \(3(t+1)-n=1\). Hence they generate a cycle. A proper induced subgraph is a disjoint union of paths. An isolate kills reduced homology, and in every other nonempty case the leaf operation removes at most three vertices for one shift. Induction gives \(s\le3r\).

For \(r=1\), the one-skeleton of the independence complex is the complement of the induced graph. Disconnection gives two nonempty parts with every cross pair an edge. Translate a cross edge to \(0,1+bt\). Neighbors of the latter are of the form \(at\) with \(b-m+1\le a\le b-1\), and neighbors of zero are \(1+qt\) with \(1\le q<m\). Thus \(3-m\le q-a\le2m-3\). The period of multiplication by \(t\) modulo \(n\) is \(n/\gcd(t,2)>2m\), since odd \(t\ge3\) gives \(n\) and even \(t\ge4\) gives \(tm/2+1\). No translate of \([1,m-1]\) by a nonzero period intersects the indicated difference range. All cross pairs therefore have \(1\le q-a\le m-1\). The two label sets are disjoint and lie in an integer interval of span at most \(m-1\), giving at most \(m\) vertices.

### CORRECT — Cover lemma and uniform row criterion

`paper.md`, lines 95–106 and 23–31.

Induct on the edge count. An edgeless graph contributing homology must be empty. For an edge \(xy\), put \(H'=H-xy\). A cover obtained in \(H'\) remains valid in \(H\). If \(B_r(H')=0\), the pair sequence gives a surjection from relative homology in degree \(r\) onto \(B_r(H)\). The new faces are exactly
\[
\{x,y\}\cup F,\qquad
F\in\mathop{\mathrm{Ind}}\bigl(H-(N_H[x]\cup N_H[y])\bigr).
\]
The two endpoint deletions vanish in the quotient, so the relative chains are the augmented residual chains shifted by two. Degree \(r\) therefore gives residual index \(r-1\), including the empty residual graph when \(r=1\). The inductive cover together with \(xy\) uses at most \(r\) edges.

If some ambient vertex has no neighbor in a positive-index witness \(W\), that vertex is outside \(W\) and the layer bound applies. Otherwise \(N_G(W)=V(G)\). The chosen edges cover \(W\) by the unions of their endpoints’ open neighborhoods, since each endpoint sees the other. Applying \(N_G\) gives a cover of the entire ambient vertex set. Two successive steps have the form
\[
(1+qt)-(1+q't)=(q-q')t,\qquad |q-q'|\le m-2.
\]
Thus each endpoint contributes at most \(2m-3\) vertices, forcing \(n\le r(4m-6)\). The strict inequality in the theorem is correct. For \(t\ge4r\),
\[
tm+2-r(4m-6)=(t-4r)m+6r+2>0.
\]
Taking \(r=3\) gives precisely the example in line 31. The description of fixed rows in the opening paragraph follows uniformly in \(k\).

## COMPUTED — Independent verification

### CORRECT — Binary diagrams and fault tests

`paper.md`, line 112, `programs/ranks.cpp`, lines 13–139, `output/ranks.txt`, and `run_checks.sh`.

My program `audit.py` used absolute vertex differences from source equation (1). I generated binary necklaces under rotation alone and weighted each by its least period. I independently counted the dihedral orbits by averaging the numbers of fixed binary masks over rotations and reflections and subtracting the empty orbit.

For the homology calculation I chose a minimum-degree vertex \(p\) of each nonempty induced graph and took chains relative to its closed star. This computes reduced homology because the star is a nonempty cone. The surviving independent faces omit \(p\) and meet \(N(p)\). I generated them by their first selected neighbor of \(p\), then used bit-vector elimination over \(\mathbb F_2\), discarding boundary terms belonging to the star. For each face size \(r\) I subtracted the incoming and outgoing ranks from the chain dimension. I compared the full resulting table, including its support, with the saved values.

| \((t,k)\) | Nonempty subsets | Rotation representatives | Dihedral representatives | Nonzero positions | Sum of coefficients |
|---|---:|---:|---:|---:|---:|
| \((3,3)\) | 255 | 35 | 29 | 4 | 15 |
| \((3,5)\) | 16,383 | 1,181 | 686 | 16 | 4,679 |
| \((4,5)\) | 262,143 | 14,601 | 7,684 | 25 | 50,209 |
| \((5,4)\) | 131,071 | 7,711 | 4,111 | 21 | 7,923 |
| \((5,5)\) | 4,194,303 | 190,745 | 96,908 | 36 | 554,183 |

Every saved coefficient matched. At \((5,5)\) row three in columns \(1,\ldots,5\) is \(352,1408,2112,1408,352\), and column 6 is zero. At \((4,5)\) the two altered positions have \(\beta_{5,8}=207\) and \(\beta_{6,9}=0\). Retaining the exterior cycle changes \(\beta_{0,2}\) from 27 to 45.

The supplied program’s boundary columns are in descending order because the removed bits increase. Symmetric difference preserves this order. Each pivot in a row of face size \(d\) deducts one dimension in sizes \(d,d+1\). The empty face implements augmentation. Reflection preserves rotation period, so testing one period in both orientations suffices. The largest supplied case uses \(n=22\), within the mask and array bounds. The manifest verified, the regenerated files matched byte for byte, and the three runs reported `rejected cycle`, `rejected remove` and `rejected extend`.

### CORRECT — Layer masks, links and prefix checks

`paper.md`, line 114, `programs/layers.py`, functions `check_link`, `check_witnesses`, `check_paths`, and `output/layers.txt`.

My `layers_audit.py` reconstructed the graph by absolute differences, decoded link coordinates from the surviving vertices and checked the full adjacency relation. For \(3\le t\le12,\ 3\le k\le13\), I checked 110 pairs, 44,220 directed edges for the two-step union bound, 825 starting matchings and 19,800 appended folds, giving 20,625 prefixes. I also checked the descending folds of \(G-0\).

For each layer mask I computed the binary groups by the relative-chain method above and separately evaluated the sum \(E(W)=\sum_F(-1)^{|F|}\) over independent faces by splitting on the largest vertex \(v\):
\[
E(\varnothing)=1,\qquad E(W)=E(W-v)-E(W-N[v]).
\]
The following counts include the empty mask in index zero. Every contributing mask had rank one in a single index and satisfied both layer inequalities.

| \((h,m)\) | Masks | Counts by index starting at \(0\) | Nonzero sums |
|---|---:|---|---:|
| \((3,5)\) | 32,768 | \(1,129,1440\) | 1,570 |
| \((4,4)\) | 65,536 | \(1,65,896,1600\) | 2,562 |
| \((5,3)\) | 32,768 | \(1,23,162,364,160\) | 710 |
| \((8,2)\) | 65,536 | \(1,7,21,35,35,21,7,1\) | 128 |

The supplied scalar test has exactly the limitation stated in line 114. The separate rank calculation checks for cancellation in these four finite families.

### CORRECT — The example at \((4,5)\), with an additional field-independent calculation

`paper.md`, lines 116–120.

Here \(n=18,\ m=4,\ r=2\), so \(18\le2(4m-6)=20\) and the general excess interval is \(9\le s\le11\). The binary row in columns \(1,\ldots,5\) is \(207,828,1242,828,207\). The next three columns vanish.

I also ran `example.py` using only sufficient conditions for vanishing over every field. The graph on \(0,\ldots,17\) has absolute differences \(5,9,13\). The following reproduces the test, with \(N[x]\) taken in that graph and the complement taken on \(W\).

```python
from functools import lru_cache
from itertools import combinations

V = frozenset(range(18))
N = {x: frozenset(y for y in V if abs(x-y) in (5, 9, 13))
     for x in V}

@lru_cache(None)
def zero(W, r):
    if r < 0 or len(W) < 2*r:
        return True
    if r == 0:
        return bool(W)
    if any(not (N[x] & W) for x in W):
        return True
    if r == 1:
        reached = {min(W)}
        while True:
            new = reached.copy()
            for x in reached:
                new.update(W - N[x])
            if new == reached:
                return reached == W
            reached = new
    for x in sorted(W):
        if zero(W - {x}, r) and zero(W - N[x] - {x}, r-1):
            return True
    return False

for s in (9, 10, 11):
    failures = sum(not zero(frozenset(A), 2)
                   for A in combinations(range(18), s))
    print(s, failures)
```

The size and isolate tests follow from lines 46–48. In index one, connectivity of the complementary graph is equivalent to vanishing of reduced \(H_0\). The recursive test uses the exact sequence in lines 43–44. If the deletion in index \(r\) and link in index \(r-1\) both vanish, the middle group vanishes. Each recursive call reduces the vertex count. Thus every `True` certifies vanishing over any field, even if the test could leave some zero groups undecided.

| Size | Subsets tested | Uncertified |
|---:|---:|---:|
| 9 | 48,620 | 0 |
| 10 | 43,758 | 0 |
| 11 | 31,824 | 0 |

Together with the proved bounds this settles row three for this particular pair over every field. The paper accurately states what its own general proof and binary calculation establish.

## OPEN — Remaining range

**CORRECT.** `paper.md`, lines 116–120 and 130. Removing the cases \(t=3\) by source Theorem 7.1, \(k\le4\) by the matching and cycle arguments, \(r=1,t\) by the endpoint arguments, and \(n>r(4m-6)\) by the cover lemma leaves only
\[
t\ge4,\qquad k\ge5,\qquad 2\le r<t,\qquad
n\le r(4m-6),\qquad rm<s\le(r+1)m-1
\]
as a range requiring a further general exclusion. The upper bound \(n-1\) adds no restriction there because \(r+1\le t\). The first-addition surjection retains index \(r\) and permits up to \(m-1\) neighbors outside the link. It supplies no justification for dropping that excess.

## What failed

No mathematical claim or saved coefficient failed the review. The attempted counterexamples at the wraparound fold, the two singleton ends, the empty residual complex, and the equality boundary of the covering estimate produced no contradiction. The three deliberate program faults were rejected as claimed.

The initial independent run encountered an unavailable `int.bit_count()` method. I used binary population counts compatible with the installed Python and reran the calculation. The environment denied the requested lower scheduling priority. The computations ran sequentially within the stated limits.

## What I did not check

I did not independently reprove all results in the source’s §§3–7, including Theorem 7.1, or audit the search history in `paper.md`, line 126. I did not compute complete diagrams in other characteristics, test all parameter pairs outside the reported ranges, or resolve the remaining general exclusion. The field-independent extra computation concerns only the three stated sizes at \((4,5)\).
