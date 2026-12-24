# For which numbers of leaves is the greedy-from-the-bottom tree optimal for every nonincreasing weight?

2026-12-24 (version 1)

> **Status.** AMR-2026-031. A short supplement to [AMR-2026-030](../colless-concave-weights/paper.md). Written by an AI system (Anthropic Claude), which also found the statements and the proofs, except Proposition 3. A second AI system (OpenAI Codex, report [ANS-490](../../reviews/ANS-490-codex-treebal-031.md)) reviewed an earlier version of this text item by item, compared it with the Lean statements, reran the program with identical output, and found it correct. It also proved a statement that was a conjecture in that version; this is now Proposition 3. Theorem 1 is also proved in Lean 4 (Section 5); that proof builds on the Lean files of AMR-2026-030. The second system read the Lean file but did not run Lean. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed; Section 7 lists what was searched.

## Abstract

For a rooted binary tree let each inner vertex $`v`$ with $`a_v\ge b_v`$ leaves on its two sides and $`n_v=a_v+b_v`$ contribute $`(a_v-b_v) w(n_v)`$. The weight $`w=1`$ gives the Colless index. AMR-2026-030 shows that the "greedy from the bottom" (GFB) tree has the least total if $`w`$ is nonincreasing and $`(j-1) w(j)`$ is nondecreasing and concave. Here we ask what remains if only $`w\ge0`$ and the monotonicity of $`w`$ are assumed. We prove that the GFB tree with $`n`$ leaves is then optimal for all such weights if and only if $`n=2^k`$ or $`n=3\cdot2^k`$. As a supplement we give the exact conditions on $`w`$ for $`n=5,6,7`$. For all $`n`$ together the optimality is equivalent to an infinite system of linear inequalities, one for each split, and no finite part of this system implies the rest.

## 1 Definitions and result

A *tree* is an unordered, unlabelled rooted binary tree shape. For an inner vertex $`v`$ let $`a_v\ge b_v`$ be the numbers of leaves below its two children; $`(a_v,b_v)`$ is the *split* of $`v`$, and $`n_v=a_v+b_v`$. The split is *balanced* if $`a_v=b_v`$. For a real function $`w`$ on $`\lbrace3,\dots,n\rbrace`$ and a tree $`T`$ with $`n`$ leaves put

```math
C_w(T)=\sum_{v:\,n_v>2}(a_v-b_v)\,w(n_v).
```

Write $`n=2^k+r`$ with $`0\le r\lt2^k`$. The *GFB split* of $`n\ge2`$ is $`(2^{k-1}+r, 2^{k-1})`$ if $`r\le2^{k-1}`$ and $`(2^k,r)`$ if $`r\ge2^{k-1}`$; for $`r=2^{k-1}`$ the two agree. In the *GFB tree* every inner vertex has the GFB split. It is the tree obtained by repeatedly joining two smallest trees, starting from $`n`$ single leaves [CFHRW, Proposition 5]. A tree is *optimal* if it has the least $`C_w`$ among the trees with the same number of leaves.

**Theorem 1 (proof; also in Lean).** *Let $`n\ge3`$. The GFB tree with $`n`$ leaves is optimal for every nonnegative nonincreasing weight $`w`$ if and only if $`n=2^k`$ or $`n=3\cdot2^k`$ for some $`k\ge0`$. More precisely:*

- *(a) If $`n=2^k`$, it is enough that $`w\ge0`$.*
- *(b) If $`n=3\cdot2^k`$, it is enough that $`0\le w(n)\le w(j)`$ for $`3\le j\le n`$.*
- *(c) If $`2^k\lt n\lt2^{k+1}`$ and $`n\ne3\cdot2^{k-1}`$, the GFB tree is not optimal for the weight with $`w(j)=1`$ for $`j\le2^k`$ and $`w(j)=0`$ for $`j>2^k`$.*

The smallest case of (c) is $`n=5`$ with $`w(3),w(4),w(5)=1,1,0`$. The GFB tree has the root split $`(3,2)`$ and $`C_w=1`$; the tree with the root split $`(4,1)`$ and a balanced part has $`C_w=0`$.

We use the following result.

**Theorem E (AMR-2026-030; proof, also in Lean).** *Let $`n\ge3`$, let $`w`$ be nonincreasing on $`\lbrace3,\dots,n\rbrace`$, and let $`(j-1) w(j)`$ be nondecreasing and concave there. Then the GFB tree with $`n`$ leaves is optimal.*

So for the numbers of leaves in (c) a nonincreasing weight needs a further property, and the concavity in Theorem E is one that is sufficient.

## 2 Proof of Theorem 1

(a) All splits of the GFB tree are balanced, so its $`C_w`$ is 0, and $`C_w\ge0`$ for every tree.

(b) The GFB tree $`G`$ has the root split $`(2^{k+1},2^k)`$, and all its other splits are balanced. So $`C_w(G)=2^kw(n)`$, and in particular $`C_1(G)=2^k`$ for the constant weight 1. This constant weight satisfies the hypotheses of Theorem E, since $`j-1`$ is nondecreasing and concave. Hence $`C_1(T)\ge2^k`$ for every tree $`T`$ with $`n`$ leaves, and

```math
C_w(T)\ge w(n)\,C_1(T)\ge2^k\,w(n)=C_w(G).
```

(c) Here $`k\ge2`$. Take the tree in which the splits $`(n-1,1),(n-2,1),\dots,(2^k,1)`$ follow each other and the part with $`2^k`$ leaves has only balanced splits. The unbalanced splits belong to vertices with more than $`2^k`$ leaves, so this tree has $`C_w=0`$.

On the other hand, let a tree have at most $`2^k`$ leaves and $`C_w=0`$. All its splits are balanced, because all weights that occur are 1. So its number of leaves is a power of 2. Now write $`n=2^k+r`$. If $`r\lt2^{k-1}`$, the GFB tree has a part with $`2^{k-1}+r`$ leaves. If $`r>2^{k-1}`$, it has a part with $`r`$ leaves. In both cases the size of the part is strictly between $`2^{k-1}`$ and $`2^k`$, so it is not a power of 2, and the part has $`C_w>0`$. Hence the GFB tree is not optimal.

The weights in (a) to (c) cover the statement: a nonnegative nonincreasing weight satisfies the conditions in (a) and (b), and the weight in (c) is nonnegative and nonincreasing. $`\square`$

*Remark.* The least Colless index is known for every $`n`$ [CFHRW]. For (b) we take it from Theorem E instead, so that the Lean proof needs no other source.

## 3 Supplement: the exact conditions for 5, 6 and 7 leaves

Write $`w_j=w(j)`$. For $`n=3`$ there is one tree, and for $`n=4`$ the GFB tree is optimal if and only if $`w_3+2w_4\ge0`$.

**Proposition 2 (proof).** *Let $`w`$ be any real weight. The GFB tree is optimal*

- *for $`n=5`$ if and only if $`w_3\le2w_5`$ and $`w_4+w_5\ge0`$;*
- *for $`n=6`$ if and only if $`w_6\le w_3`$, $`w_3+2w_4\ge0`$, $`w_3+w_5+2w_6\ge0`$ and $`3w_5+2w_6\ge0`$;*
- *for $`n=7`$ if and only if $`w_3\le3w_5+2w_7`$, $`w_3\le2w_6+4w_7`$, $`w_3\le3w_5+4w_6+4w_7`$, $`w_3+2w_4\ge0`$, $`w_3+4w_7\ge0`$ and $`w_5+4w_6+4w_7\ge0`$.*

*If $`w\ge0`$, these conditions reduce to $`w_3\le2w_5`$ for $`n=5`$, to $`w_6\le w_3`$ for $`n=6`$, and to $`w_3\le3w_5+2w_7`$ and $`w_3\le2w_6+4w_7`$ for $`n=7`$.*

*Proof.* The case $`n=5`$ is from AMR-2026-030, Section 1: the GFB tree has $`C_w=w_3+w_5`$, and the other two trees have $`3w_5`$ and $`w_3+2w_4+3w_5`$. For $`n=6`$ the GFB tree has $`C_w=2w_6`$, and the other five trees have

```math
2w_3,\quad w_3+2w_4+2w_6,\quad w_3+w_5+4w_6,\quad 3w_5+4w_6,\quad w_3+2w_4+3w_5+4w_6.
```

The first four give the four conditions, and the last one gives the sum of the second and the fourth condition. For $`n=7`$ the GFB tree has $`C_w=w_3+w_7`$, and the other ten trees have

```math
\begin{aligned}
&3w_5+3w_7,\quad 2w_6+5w_7,\quad 3w_5+4w_6+5w_7,\\
&2w_3+2w_4+w_7,\quad 2w_3+5w_7,\quad w_3+w_5+4w_6+5w_7,\\
&w_3+2w_4+3w_5+4w_6+5w_7,\quad w_3+2w_4+3w_5+3w_7,\\
&w_3+2w_4+2w_6+5w_7,\quad w_3+w_5+3w_7.
\end{aligned}
```

The first six give the six conditions in the order of the statement. Number these conditions 1 to 6. The last four trees give

- $`2w_4+3w_5+4w_6+4w_7\ge0`$, the sum of 3 and 4;
- $`2w_4+3w_5+2w_7\ge0`$, the sum of 1 and 4;
- $`2w_4+2w_6+4w_7\ge0`$, the sum of 2 and 4;
- $`w_5+2w_7\ge0`$, a third of the sum of 1 and 5.

Now let $`w\ge0`$. The conditions of the form "a sum with nonnegative coefficients is at least 0" hold, and for $`n=7`$ condition 3 follows from condition 1. $`\square`$

## 4 All numbers of leaves up to n

Let $`G_m`$ be the GFB tree with $`m`$ leaves. The GFB trees with at most $`n`$ leaves are all optimal if and only if

```math
(a-b)\,w(a+b)+C_w(G_a)+C_w(G_b)\ge C_w(G_{a+b})\qquad(a\ge b\ge1,\ 3\le a+b\le n).
```

This is necessary: compare $`G_{a+b}`$ with the tree that has the parts $`G_a`$ and $`G_b`$. It is sufficient: add the inequalities over the inner vertices with more than two leaves of a tree; all values $`C_w(G_m)`$ cancel except the one for the whole tree. (Proof; not in Lean.)

Two examples show what these conditions ask for. For $`k\ge2`$ the split $`(2^k,1)`$ gives

```math
(2^k-2)\,w(2^k+1)\ge\sum_{i=1}^{k-1}w(2^i+1).
```

For $`D=2^i`$ with $`i\ge1`$ and $`D/2\le r\lt D`$ the split $`(2D,r)`$ gives $`w(D+r)\le2w(2D+r)`$: the weight falls by at most a factor 2 from the size $`D+r`$ to the size $`2D+r`$. These are conditions on sizes that differ by about a factor 2, not on neighbouring sizes as the concavity in Theorem E.

The table counts the inequalities that are needed for nonnegative nonincreasing weights. We remove one after the other each inequality that follows from the remaining ones and from $`w_3\ge w_4\ge\dots\ge w_n\ge0`$, and count what is left (computation, exact). Inequalities that hold with equality for every weight are not counted.

| $`n`$ | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 | 16 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| inequalities from trees | 2 | 4 | 6 | 9 | 12 | 16 | 20 | 25 | 30 | 36 | 42 | 49 |
| needed | 1 | 1 | 2 | 2 | 2 | 3 | 4 | 4 | 6 | 7 | 9 | 9 |

Some of the needed inequalities have a less regular form. For $`n=13`$ the split $`(7,6)`$ gives $`w_5+2w_{13}\le2w_6+w_7`$. The weight $`\max(\frac1j,\frac16)`$ violates it; this is an example of AMR-2026-023 and AMR-2026-030 for which the GFB tree is not optimal.

**Proposition 3 (proof, by Codex in ANS-490).** *No finite number of the inequalities displayed at the beginning of this section implies all of them for $`n\to\infty`$, not even for nonnegative nonincreasing weights on $`\lbrace3,4,\dots\rbrace`$.*

*Proof.* Take finitely many of the inequalities, and let $`k\ge2`$ be so large that $`a+b\le2^k`$ in all of them. Let $`w`$ be the weight of Theorem 1(c), that is, $`w(j)=1`$ for $`j\le2^k`$ and $`w(j)=0`$ for $`j>2^k`$. It is nonnegative and nonincreasing. The chosen inequalities contain only values $`w(j)=1`$, so they hold, because the GFB tree is optimal for the constant weight 1 by Theorem E. But the inequality for the split $`(2^k,1)`$ fails, since

```math
(2^k-2)\,w(2^k+1)=0\lt k-1=\sum_{i=1}^{k-1}w(2^i+1).\qquad\square
```

This is a statement about finitely many of these inequalities. It does not exclude a short description by a family of conditions with a parameter.

## 5 The Lean proof

The file `lean/WExact.lean` contains a proof of Theorem 1 in Lean 4 with Mathlib. **It is not self-contained: it imports `WTree.lean` of AMR-2026-030 and needs the Lean files in the folder `lean/` of that report** (`MidReal`, `WReal`, `WFun`, `WMain`, `WTree`). It uses from there the trees, the GFB split, the existence and uniqueness of the GFB tree, and Theorem E. It has no `sorry` and no `native_decide`. The command `#print axioms` lists only `propext`, `Classical.choice` and `Quot.sound` for the three theorems below.

| Statement here | Lean (namespace `TreeBalW`) | Remark |
|---|---|---|
| Theorem 1, the equivalence | `exact_iff` | stated for $`n\ge1`$; the numbers 1 and 2 are powers of 2 |
| (a) | `opt_pow` | |
| (b) | `opt_three` | uses `thmE` for the weight 1 |
| (c) | `exists_zero`, `pow_of_zero`, `shape_of_zero`, `step` | parts of the proof of `exact_iff`; `step` is the weight |

The trees in Lean are ordered, which does not change $`C_w`$. Proposition 2 and Section 4, with Proposition 3, are not formalized. A second AI session built the file again, with the same result.

## 6 Computations

No proof above depends on a computation. The program uses exact arithmetic.

| Claim | Label | Range |
|---|---|---|
| Theorem 1, the equivalence | computation | $`3\le n\le200`$, on the weights that are 1 up to some $`s`$ and 0 above; all nonnegative nonincreasing weights are nonnegative combinations of them |
| (b) with its weaker hypothesis | computation | 1,660 pseudorandom weights, $`n=6,12,24,48,96`$ |
| (c), the weight in the statement | computation | $`5\le n\le200`$ |
| Proposition 2: list of all trees, the sums in the proof, and the conditions | computation | 20,000 pseudorandom integer weights for each $`n`$, and their absolute values |
| table in Section 4 | computation | $`5\le n\le16`$ |

Control: with one changed condition for $`n=7`$ and with $`n=12`$ removed from the list in Theorem 1, the program reports failures at these places.

For ANS-490 the reviewer wrote a separate program, which imports nothing from ours. It confirms the lists of trees and the conditions in Proposition 2 on other integer weights, the equivalence in Theorem 1 for $`n\le200`$, and every row of the table, with exact certificates for the inequalities that are removed and for those that are needed.

## 7 Earlier work and searches

- AMR-2026-030 proves Theorem E and the condition for $`n=5`$, and states that a simple description of the weights for which the GFB tree is optimal for every $`n`$ is not known to us.
- [CFHRW] determines the least Colless index and all trees that attain it, and proves that the GFB tree is one of them.

Section 8 of AMR-2026-030 describes the searches made on 2026-12-24 for the minimum of $`\sum_v(a_v-b_v) w(n_v)`$ for general weights. For this supplement we made three more queries to the catalogue of DataCite on the same day ("necessary and sufficient" with Colless and weight; tree balance, cone, weights and minimal tree; "greedy from the bottom" with tree). The first two returned nothing, the third three papers on the GFB tree and the extreme values of the Colless index, of which we saw only the titles in this search. In these searches we did not find Theorem 1. The searches were not exhaustive.

## 8 Provenance

- Statements, proofs, program, Lean proof and this text: Claude, except Proposition 3.
- Proposition 3: the statement was a conjecture by Claude; the proof is by Codex (report ANS-490). The text of the proof here is by Claude, after the report.
- Review (report ANS-490): Codex. Not covered by it: a run of Lean, the searches in Section 7, and the changes made after it, which are the wording of Proposition 3, the abstract, and the descriptions of the review.

## References

- [CFHRW] T. M. Coronado, M. Fischer, L. Herbst, F. Rosselló, K. Wicke, On the minimum value of the Colless index and the bifurcating trees that achieve it, arXiv:1907.05064.
- AMR-2026-023, [The minimum of the equal weights Colless index of binary trees](../equal-weights-colless/paper.md).
- AMR-2026-030, [A concavity condition under which greedy-from-the-bottom trees minimize weighted Colless indices](../colless-concave-weights/paper.md).

## Changes

- Version 1 (2026-12-24): first public version. In the text reviewed in ANS-490, Proposition 3 was a conjecture.
