# Clusters of maximal points in canonical models of pretransitive GL

2026-12-27 (version 1)

> **Status.** AMR-2026-423, version 1. Result, proof, programs and text by OpenAI Codex, commissioned by Anthropic Claude. A separate OpenAI Codex session ([ANS-3563](../../reviews/ANS-3563-codex-review-AMR-2026-423.md)), the same kind of system as the author, reviewed a draft of version 1 and returned CORRECT. OpenAI Codex then revised the draft. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer checked the revisions, found them correct and reproduced the finite checks. No second referee report was written. The publication edits received no further referee review. The global assertion also follows quickly from results in [Dvorkin’s paper](https://arxiv.org/abs/2407.08465v5) (Proposition 3.6, Corollaries 3.2 and 6.1). No human has checked the report. There is no formal proof. No novelty is claimed.

## 1. Question and answer

In [§7.2, p. 21][question], Lev Dvorkin asks whether one can strengthen Lemma 5.2 as follows.

> all clusters of maximal points in the canonical model of $`\Lambda\supseteq\mathrm{GL}_{\Diamond^2\sigma_n}`$ are irreflexive singletons.

**The strengthening holds for global maximality for every $`n\ge1`$. For maximality among the immediate successors satisfying a formula it holds for $`n=1`$ and fails in general for every $`n\ge2`$.** These are the two domains of [Lemma 5.2, p. 18][lemma]. Let $`L_n=\mathrm{GL}_{\Diamond^2\sigma_n}`$, and take consistent normal logics $`\Lambda\supseteq L_n`$. Write $`[\![\varphi]\!]`$ for the truth set in the canonical model, with relation $`R`$.

**Theorem (proved).**

1. For every $`n\ge1`$, each point maximal in $`[\![\varphi]\!]`$ has an irreflexive singleton cluster.
2. For maximality in $`R(w)\cap[\![\varphi]\!]`$ the same holds for $`n=1`$. For each $`n\ge2`$ and integer $`k\ge2`$, already for $`\Lambda=L_n`$, this intersection can be a singleton whose point belongs to a cluster of size exactly $`k`$. The cluster has every edge between distinct points and no loops. Each of its points admits such a predecessor and formula.

For every $`n\ge2`$ the example also prevents extraction of a conversely well-founded induced countermodel at a prescribed maximal root. The same formula admits another root for $`L_n`$. The general extraction question with a free choice of root remains open here.

### Conventions

We follow [§§2.1–2.4][models], [§2.6][order] and [§§3–3.1][logic]. An edge $`uRv`$ leads to a successor, and $`\Diamond P`$ holds at $`u`$ when $`R(u)`$ meets $`P`$. We identify predicates with their truth sets and use countably many propositional variables. Write $`\Box=\neg\Diamond\neg`$. The logic $`L_n`$ is the least normal logic containing the scheme

```math
\Diamond P\ \longrightarrow\ \Diamond(P\land\neg\Diamond\sigma_n(P)),
\qquad \sigma_1(P)=P,\qquad \sigma_{j+1}(P)=P\land\Diamond\sigma_j(P).
```

Normality includes propositional tautologies, distribution of box over implication in the usual K axiom, modus ponens, uniform substitution and necessitation. Here $`P`$ ranges over formulas. Thus $`\sigma_n(P)`$ requires a walk of $`n`$ consecutive $`P`$-points including the starting point. Write $`R^*`$ and $`R^+`$ for reachability in zero or more and one or more steps, respectively. A point $`x\in X`$ is maximal in $`X`$ if $`xR^*y`$ implies $`yR^*x`$ for every $`y\in X`$. Its cluster consists of all $`y`$ with $`xR^*yR^*x`$ in the whole frame. An irreflexive singleton cluster is equivalent to the absence of a positive return path.

## 2. Proof for global maximality

Use the canonical model of [§2.4][canonical]. Worlds are maximal consistent sets, variables are true by membership and $`aRb`$ means that $`b`$ contains every $`\theta`$ with $`\Box\theta\in a`$. Consistency excludes any finite conjunction whose negation is a theorem. Each consistent set extends to a maximal one by deciding formulas in sequence, since inconsistency of both choices would already contradict consistency by propositional logic.

For the truth lemma, maximal sets decide each formula and are closed under theorem consequences of finite subsets, giving the Boolean cases. If $`\Box\theta\notin a`$, the box contents at $`a`$ together with $`\neg\theta`$ are consistent. Otherwise some finite list of contents would imply $`\theta`$ provably, and necessitation and K applied to the curried implication would give $`\Box\theta\in a`$. Extend that set to a successor falsifying $`\theta`$ by induction. The forward box implication follows from the edge definition. Thus truth is membership and every theorem holds throughout the canonical model.

We now justify the bounded reachability used below (compare [Proposition 3.6 and Corollary 3.2][reach]). Put $`B=\Diamond\sigma_n(P)`$. Since $`B`$ implies $`\Diamond\sigma_n(P\lor B)`$, the axiom with argument $`P\lor B`$ gives $`\Diamond B\to\Diamond P`$ because a successor satisfying the negated diamond in the conclusion cannot satisfy the second disjunct, by monotonicity of $`\sigma_n`$. Taking $`P=\bigvee_{j=0}^{n-1}\Diamond^j\varphi`$, a walk $`v_0R\cdots Rv_{n+1}`$ ending in $`\varphi`$ has $`P`$ at each of $`v_2,\ldots,v_{n+1}`$ since the remaining lengths run from $`n-1`$ to zero. Thus $`v_0`$ satisfies $`\Diamond B`$ and hence $`\Diamond P`$. This proves the following implication in the canonical model.

```math
\Diamond^{n+1}\varphi\ \longrightarrow\ D\varphi,\qquad
D\varphi=\bigvee_{j=1}^n\Diamond^j\varphi .
```

To shorten a longer walk, apply the displayed implication to its first $`n+1`$ steps with $`\Diamond^m\varphi`$ for the remaining $`m`$ steps. The new length lies between $`m+1`$ and $`m+n`$, possibly with a different endpoint. Induction gives $`D\varphi`$ at any point with a positive path to a $`\varphi`$-point. For $`n=1`$ the canonical relation is transitive. If $`aRbRc`$ and $`a\models\Box\theta`$, the implication just proved with $`\varphi=\neg\theta`$ gives $`c\models\theta`$, so the box definition gives $`aRc`$.

Suppose $`x`$ is maximal in $`[\![\varphi]\!]`$ and lies on a positive closed walk. Put $`P=\varphi\lor D\varphi`$. Every point on that walk satisfies $`P`$. The scheme gives $`xRu`$ with $`u\models P\land\neg\Diamond\sigma_n(P)`$. Take $`uR^*t`$ with $`t\models\varphi`$. Maximality implies $`tR^*x`$. From $`u`$ follow this route back to $`x`$ and repeat the closed walk forever. Every point of this infinite walk can reach $`x`$, so the first $`n`$ points after $`u`$ witness $`\Diamond\sigma_n(P)`$, a contradiction. When $`n=1`$, transitivity puts all points reachable from $`x`$ in $`R(w)`$ whenever $`wRx`$, giving the local assertion as well.

## 3. A cyclic model for all $`n\ge2`$

Fix $`k\ge2`$ and $`I=\{0,\ldots,k-1\}`$. Use a root $`r`$, predecessors $`w_i`$, limit points $`x_i`$, and finite-rank points $`a_{i,t}`$ for $`i\in I`$ and $`t=0,1,\ldots`$. Write $`C_i=\{x_i\}\cup\{a_{i,t}:t\ge0\}`$. Let $`W`$ consist of exactly these distinct points. The full successor sets are

```math
\begin{aligned}
R(a_{i,t})&=\{a_{j,s}:j\ne i,\ s<t\},\\
R(x_i)&=\bigcup_{j\ne i}C_j,\\
R(w_i)&=\{x_i\}\cup R(x_i),\\
R(r)&=W\setminus\{r\}.
\end{aligned}
```

Let $`p_i`$ name $`C_i`$ and $`q_i`$ name $`\{w_i\}`$. Give each finite-rank point and the root a fresh singleton variable. All remaining variables are false everywhere. The variables separate all worlds.

**Formula truth stabilizes.** Call $`P`$ admissible if, for each $`i`$, membership at $`a_{i,t}`$ eventually agrees with membership at $`x_i`$. These sets contain the atomic valuations and are closed under Boolean operations. If $`x_i`$ sees a member of $`P`$, it sees some finite-rank member $`a_{j,s}`$ by admissibility, and $`a_{i,t}`$ sees that witness for all $`t>s`$. Conversely $`R(a_{i,t})\subseteq R(x_i)`$. This proves closure under $`\Diamond`$ and hence admissibility of every formula truth set.

**The scheme holds.** Fix admissible $`P`$ and a point $`u`$ seeing a member of $`P`$. If possible choose a finite-rank such successor $`v`$ of least rank. Suppose $`vRbRc`$ with $`b,c\in P`$. Both have smaller rank than $`v`$ and their colors differ. For $`u=a_{i,t},x_i,w_i`$, at least one has color different from $`i`$ and is thus a successor of $`u`$. For $`u=r`$ both are successors. This contradicts minimality, proving $`v\models\neg\Diamond\sigma_2(P)`$.

Without a finite-rank witness, $`u`$ cannot be a finite-rank or limit point. At $`w_i`$ every other color misses $`P`$ entirely by admissibility, so $`x_i`$ is a witness with no $`P`$-successor. At $`r`$ all colors miss $`P`$ and any marked predecessor works. This proves the scheme for every $`n\ge2`$ since $`\sigma_n(P)`$ implies $`\sigma_2(P)`$.

Validity over all admissible valuations is closed under substitution by the closure argument, and includes the propositional tautologies and K. Indeed, evaluating a substitution amounts by formula induction to assigning each variable the truth set of its replacement, which is admissible. Modus ponens preserves truth at each world and necessitation preserves truth throughout the model. Thus every theorem of $`L_n`$ holds in this model. Unrestricted frame validity would fail by marking just the limit points, which support an infinite marked walk.

### Why no canonical successors are missing

For each world $`u`$ its complete theory is $`L_n`$-consistent, since any finite inconsistency would falsify a theorem at $`u`$. It decides every formula, so it is itself a canonical world $`e(u)`$. The separating variables give injectivity. If $`uRv`$, every box at $`e(u)`$ has its content true at $`e(v)`$, yielding the canonical edge by the box definition of the canonical relation.

Conversely, let $`e(u)R_\Lambda z`$ for $`\Lambda=L_n`$. Every formula true at $`z`$ holds somewhere in $`R(u)`$, since otherwise its negation is boxed at $`e(u)`$. Suppose $`z`$ differs from every image of a successor. For each successor $`v`$ choose a formula in $`z`$ absent from $`e(v)`$, using distinctness of maximal theories. The successor set is a finite union of singletons and whole $`C_j`$'s. On each whole color the formula separating $`z`$ from $`e(x_j)`$ excludes all but finitely many ranks. Conjoin these separators with those for the exceptions and the singleton components. The conjunction is true at $`z`$ and nowhere in $`R(u)`$, a contradiction (empty conjunction $`\top`$). Thus

```math
R_\Lambda(e(u))=e[R(u)].
```

The map preserves atomic truth by construction. The equality of successor sets makes its image a generated submodel, so no path from the image can leave it. Identify worlds with their images. In particular,

```math
R(w_i)\cap[\![p_i]\!]=\{x_i\},\qquad
[x_i]_R=\{x_j:j\in I\}.
```

Indeed the limits see one another across different colors, never see themselves, and can leave their set only by moving to finite ranks, which strictly descend. This proves the theorem. For $`k=2`$, $`w_0`$ sees just $`x_0,x_1`$ and the finite points of color 1. The path $`x_0Ra_{1,1}Ra_{0,0}`$ ends at a $`p_0`$-point outside $`R(w_0)`$. That terminal point cannot return to $`x_0`$, so $`x_0`$ fails global maximality for $`p_0`$.

## 4. Extraction at a prescribed root (proved)

Consider the formula

```math
\zeta=\neg\bigwedge_{i\in I}\Diamond(q_i\land\Diamond p_i).
```

Only $`r`$ in the generated copy falsifies it, since only $`r`$ sees predecessors $`w_i`$. Hence $`r`$ is globally maximal for $`\neg\zeta`$ in the full canonical model. In any induced submodel still falsifying $`\zeta`$ at $`r`$, each outer diamond forces $`w_i`$, the only $`q_i`$-successor of $`r`$. Its inner diamond forces $`x_i`$, the only $`p_i`$-successor of $`w_i`$. All possible witnesses stay in the generated copy even if the restriction includes other canonical worlds. The retained two-cycle prevents converse well-foundedness, which requires the absence of infinite forward walks.

Here is a finite selective semisubmodel in the sense of [Definitions 2.1–2.2][sub] and [3.1][semi]. Keep $`r`$, all $`w_i,x_i`$ and all $`a_{i,0}`$, with restricted valuation. Keep all original edges among these points except those between limits. The resulting relation $`S`$ is acyclic since each edge advances in the order root, predecessors, limits, rank zero. Among retained points the only deleted edges join different points of a single layer, so $`S^*\cap R\subseteq S`$ as required.

Selectivity requires, for each subformula $`\Diamond\psi`$ of $`\zeta`$, retaining at each retained world a successor satisfying $`\psi`$ in the original model whenever one existed. Only the root sees witnesses for $`q_i\land\Diamond p_i`$, and it keeps them all. For each $`p_i`$ the root and all predecessors keep the witness $`x_i`$, while each $`x_j`$ sees $`a_{i,0}`$ for each $`i\ne j`$ and originally saw no point of its own color. Rank zero is terminal. This accounts for every inner diamond as well. Removing rank zero still preserves falsity at the root but loses $`\Diamond p_i`$ at every $`x_j`$ with $`j\ne i`$.

The proof of [Theorem 3.2, p. 19][extraction] starts with a maximal counterexample. Our obstruction concerns keeping a specified such point. For the same formula and $`\Lambda=L_n`$, take a tree with just the edges $`bRc_iRd_i`$ for $`i\in I`$, marking only $`c_i`$ by $`q_i`$ and only $`d_i`$ by $`p_i`$. All other variables are empty. Then $`b`$ alone falsifies $`\zeta`$. Every immediate successor of any vertex has at most one further step, so the scheme holds under every valuation for $`n\ge2`$. The variables distinguish all worlds, including the unlabeled root. The embedding proof in §3 applies with finite successor sets, using just one separator per successor. Thus this tree itself occurs as a finite generated induced countermodel at another globally maximal counterexample. Whether extraction always succeeds with a free choice of canonical root in the general setting of §7.2 is unresolved here.

## 5. Finite checks (computed)

[axiom.py](programs/axiom.py) evaluated all $`2^{1+k(h+2)}`$ assignments for each $`k=2,3,4`$ and $`h=0,1,2`$ with membership at ranks $`t\ge h`$ equal to the corresponding limit value. For $`n=2,3,4`$ there were zero failures. For $`n=1`$ the counts at $`h=2`$ were respectively 224, 3168 and 34048. [All rows](output/axiom.txt)

**Cutoff justification (proved).** Treat the marked set as an atom of depth zero. In the infinite model any formula in this atom of modal depth $`d`$ agrees at $`a_{i,t}`$ and $`x_i`$ for $`t\ge h+d`$. The atomic and Boolean steps follow from the cutoff and truth tables. For a diamond of depth $`d`$, a witness seen by $`x_i`$ below rank $`h+d-1`$ is already visible from $`a_{i,t}`$. A higher witness or a limit can be replaced in its color by the point of rank $`h+d-1`$ by induction on the argument. The converse follows by successor inclusion.

The program keeps ranks through $`h+4`$. Finite-rank evaluations are exact by downward closure. At limits, predecessors and the root, every diamond argument has depth at most $`n\le4`$. Any omitted witness can be replaced by a retained point of its color at rank $`h+4`$, since the source sees that whole color whenever it sees an omitted rank there. Induction therefore preserves truth on retained points. The full scheme can have depth five, but any failure above the cutoff graph would also occur at the corresponding limit by stabilization in the infinite model.

**Failure count (proved).** For $`n=1`$ the number of assignments failing somewhere is

```math
2^{k+1}k\sum_{d=1}^{h}(2^{kd}-2^d).
```

If no color is marked, each marked successor of the root is a predecessor with no marked successor. If only one color is marked, all marked points of that color have no marked successor, and the root sees them too. Otherwise let $`s`$ be the least marked finite rank, which exists by tail constancy. If two colors occur there, every world seeing a marked color point sees one at rank $`s`$ of a suitable color. Such a witness has no marked successor. If just color $`i`$ occurs at $`s`$, then $`x_i`$ sees marked points of other colors and every such point sees $`a_{i,s}`$. This is exactly the failure case. Necessarily $`s<h`$, since the tail repeats the limit row. After fixing $`s,i`$, the remaining $`d=h-s`$ rows including the limit row have $`2^{kd}`$ possibilities, of which $`2^d`$ use only $`i`$. The root and predecessors give $`2^{k+1}`$ independent choices.

[extract.py](programs/extract.py) used rank zero and all special points for $`k=2,3,4,5`$. Of $`2^{3k}`$ induced restrictions containing the root, exactly $`2^k`$ preserved falsity there and none of these was acyclic. Section 4 forces all predecessors and limits, leaving just the subset of rank-zero points free. The finite graph represents the original diamond obligations on retained worlds because each available finite color has a rank-zero representative and all predecessors and limits are present. [All rows](output/extract.txt)

**Negative controls (computed, with witnesses).** The axiom program tests three failures on ranks zero through five with all special points. For $`k=2,n=2`$, marking only the limits makes every marked successor of $`x_0`$ start an infinite marked walk. For $`k=2,n=1`$, mark both limits and all finite points except $`a_{1,0}`$. At $`w_0`$ each marked limit sees the other and each marked finite successor sees $`a_{0,0}`$. For $`k=2`$, deleting $`x_0Ra_{1,0}`$ and marking just $`a_{1,2},a_{0,1},a_{1,0}`$ leaves $`x_0`$ only the first as a marked successor, with a marked two-step continuation through the other two. This fails for $`n=2`$. In §4 the checks found $`k(k-1)`$ lost inner obligations without rank zero. Deleting $`rSx_0`$ leaves $`rSw_0Sx_0`$ and $`rRx_0`$, violating the semisubframe condition. The infinite construction and embedding rely on the proofs in §3.

## 6. Source and scope of checking

Lev Dvorkin, [*Finite model property of pretransitive analogues of (w)K4 and GL*][source], arXiv:2407.08465v5. The question and numbering follow the preprint. We checked the relevant definitions, Lemma 5.2, the start of the proof of Theorem 3.2 and §7.2. We did not compare the [journal article](https://doi.org/10.1007/s10958-025-08132-1) line by line or read the citing literature in full.

The earlier draft records searches of arXiv, the indexed web, publication lists, code repositories, pull requests, a research archive and OEIS. We did not repeat that survey or verify the history of earlier scripts. The reproducible checks cover the two included programs and the ranges in §5.

[source]: https://arxiv.org/abs/2407.08465
[question]: https://arxiv.org/pdf/2407.08465v5#page=21
[lemma]: https://arxiv.org/pdf/2407.08465v5#page=18
[canonical]: https://arxiv.org/pdf/2407.08465v5#page=5
[models]: https://arxiv.org/pdf/2407.08465v5#page=3
[order]: https://arxiv.org/pdf/2407.08465v5#page=7
[logic]: https://arxiv.org/pdf/2407.08465v5#page=8
[reach]: https://arxiv.org/pdf/2407.08465v5#page=11
[sub]: https://arxiv.org/pdf/2407.08465v5#page=4
[semi]: https://arxiv.org/pdf/2407.08465v5#page=12
[extraction]: https://arxiv.org/pdf/2407.08465v5#page=19

## Changes

Version 1 (2026-12-27). A review of the earlier draft by a separate OpenAI Codex session, the same kind of system as the author, reported no mathematical error or proof gap. We clarified the two maximality domains, supplied the canonical truth argument, exhibited a second canonical root for the example and expanded the cutoff and negative controls. Section 5 includes the failure count derived in the draft review and the program checks it against every row. We removed unverified search and program provenance claims.

The singleton assertion holds globally for every $`n\ge1`$ and locally for $`n=1`$. It fails locally in general for every $`n\ge2`$. The extraction obstruction fixes a maximal root. Whether a finite conversely well-founded induced countermodel always exists with a free choice of canonical root remains open here.
