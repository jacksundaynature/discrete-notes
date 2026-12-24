**Referee report on a first draft of AMR-2026-047**

**Overall verdict: PROVED.** The hand argument establishes
\[
q(n)\ge Cn^{2+10^{-5}}\qquad(n\ge1)
\]
for an absolute \(C>0\). The expectation argument handles all placements simultaneously, including placements selected after the host sees \(L\). I found no mathematical gap in the proof.

The requested program reruns were **blocked before either submitted script executed**. This affects independent numerical verification, not the theorem.

Line references below refer to the submitted `draft.md`.

| Item | Verdict |
|---|---|
| Main theorem, lines 9 and 66 | **PROVED** |
| Lemma 1: reduction to one tree, lines 17–19 | **PROVED** |
| Placement identities (1)–(2), lines 27–34 | **PROVED** |
| Lemma 2, lines 36–38 | **PROVED** |
| Lemma 3: threshold and automorphism count, lines 40–43 | **PROVED** |
| Lemma 4, lines 45–47 | **PROVED** |
| Section 4: expectations and simultaneous bound (3), lines 51–54 | **PROVED** |
| Partial summation, lines 57–58 | **PROVED** |
| Section 5: remaining placement sum and size bound, lines 62–66 | **PROVED** |
| Six-leaf normalization, line 25 | **PROVED**, and appropriate |
| `small.py 7` and `lemma.py` reruns | **GAP in numerical verification: execution blocked** |
| \(q(3)=4\) | **PROVED independently below** |
| Reported enumeration establishing \(q(4)\ge8\) | **GAP in independent numerical verification; no contradiction found** |

**1. Reduction and placement identities — PROVED**

For Lemma 1, the automorphism group of a rooted binary \(n\)-leaf tree has order at most \(2^{n-1}\). Thus the \(n!\) matchings between fixed shapes \(L,R\) represent at least
\[
\frac{n!}{|\operatorname{Aut}L|\,|\operatorname{Aut}R|}
\ge\frac{n!}{4^{n-1}}
\]
tanglegram classes.

Distinct classes require distinct matching-edge subsets of the universal host. Because the host matching is perfect, distinct edge subsets also have distinct left endpoint sets. Each such left set admits an ordering inducing the specified labelled \(L\). Consequently,
\[
q^nQ_X(L)\ge \frac{n!}{4^n}.
\]
The weaker denominator used in line 17 is valid.

For (1), fix the labelled groups corresponding to the leaves of the top block. In any successful sample, each internal block vertex maps to the least common ancestor of its descendant groups. Its two child parts lie in different host child subtrees. The terminal node \(v_i\) is therefore uniquely determined as the child towards group \(i\).

Conversely, a placement together with successful samples inducing each \(L_i\) produces the desired labelled composed tree. Different placements describe disjoint sampling events. Independence gives exactly (1), with no additional automorphism factor.

At block level \(\ell\), there are \(D^\ell\) blocks, each contributing the deterministic factor \(D^{-Ds_\ell}\). Their product is \(D^{-n}\). Across \(k\) levels this becomes \(D^{-kn}=n^{-n}\), proving (2). At the terminal single-leaf targets, the conditional probability is \(1\).

Lemma 2 follows by taking \(s=1\) in (1):
\[
\sum_{\text{placements}}\prod_i x_i\le1.
\]
Since \(\tau\ge0\), for every \(r\ge1\),
\[
\sum e^{-r\tau}\le\sum e^{-\tau}
=D^D\sum\prod_i x_i\le D^D.
\]

**2. Lemma 3 and the threshold \(0.045\) — PROVED**

Write \(Dx_i=1+a\). The argument in line 42 gives
\[
-\tau\le h(a):=\log(1+a)-a.
\]
The function \(h\) increases on \((-1,0)\) and decreases on \((0,\infty)\). Moreover,
\[
h(1/3)<-0.045,\qquad h(-1/3)<-0.045.
\]
Thus \(\tau<0.045\) implies
\[
\frac23<Dx_i<\frac43,
\qquad\text{equivalently}\qquad
\frac19<x_i<\frac29.
\]
AM–GM also gives
\[
\sum_i x_i\ge e^{-\tau/D}>1-\frac{0.045}{6}=0.9925.
\]

Consider two low-loss placements with terminal node sets \(A=\{v_i\}\) and \(B=\{v'_j\}\). Every \(v'_j\) has relative mass greater than \(1/9\), whereas the complement of the subtrees rooted at \(A\) has mass less than \(0.0075\). Therefore \(v'_j\) intersects some subtree rooted at \(v_i\), so these two nodes are comparable.

If \(v_i\) is strictly below \(v'_j\), the sibling of \(v_i\) also lies below \(v'_j\). The placement condition ensures that this sibling contains another terminal node \(v_l\). Hence
\[
\frac{\mu(v'_j)}{\mu(v)}
\ge x_i+x_l>\frac29,
\]
contradicting the upper bound for \(v'_j\). The reverse strict containment is excluded symmetrically. Therefore the two terminal node sets coincide.

Their induced rooted shape is unique. For a fixed representative \(S_0\), the number of shape-preserving assignments to this terminal set is exactly \(|\operatorname{Aut}S_0|\) whenever an assignment exists. Internal images introduce no extra multiplicity: they are determined by least common ancestors. The stated “at most” bound is therefore correct.

**3. Six-leaf normalization and Lemma 4 — PROVED**

The six rooted binary six-leaf shapes have automorphism orders
\[
2,\ 4,\ 4,\ 8,\ 8,\ 16.
\]
Thus
\[
Z=\frac12+\frac14+\frac14+\frac18+\frac18+\frac1{16}
=\frac{21}{16}
=\frac{945}{720}.
\]

More generally, orbit–stabilizer gives
\[
\sum_S\frac{D!}{|\operatorname{Aut}S|}=(2D-3)!!,
\]
which proves the normalization in line 25.

This is the right weighting. Lemma 3 permits near placements for at most one shape \(S_0\), with multiplicity at most \(|\operatorname{Aut}S_0|\). Therefore
\[
\pi_{S_0}|\operatorname{Aut}S_0|=\frac1Z=\frac{16}{21}.
\]
Uniform weighting of unlabelled shapes would not give this cancellation.

For the remaining placements,
\[
\mathbb E\sum_{\tau\ge0.045}e^{-400\tau}
\le 6^6e^{-399(0.045)}
=6^6e^{-17.955}<0.0008.
\]
Consequently,
\[
\mathbb E\sum e^{-400\tau}
<\frac{16}{21}+0.0008<0.763.
\]

The exponential estimate can be justified without numerical computation: \(e^3>20\) and \(e^{0.045}<1/(1-0.045)\) imply the displayed \(0.0008\) bound.

**4. Section 4: expectation and simultaneous quantifiers — PROVED**

The sentence at line 51,

> “The draws are independent, so Lemma 4, applied from level \(\ell\) up to level 0, gives …”

is valid. The following induction makes its justification explicit.

Let \(B_h(v)\) be the placement sum with weights \(e^{-r\tau}\) for a random composed block tree having \(h\) block levels, rooted at host node \(v\). Put
\[
N_h=1+D+\cdots+D^{h-1},\qquad B_0(v)=1.
\]
I claim, uniformly over all host nodes,
\[
\mathbb E B_h(v)\le f^{N_h}.
\]

Condition on the top shape and one of its placements \((v_1,\ldots,v_D)\). The random block trees attached to its \(D\) leaf slots are independent. The induction hypothesis bounds their expected product by \(f^{DN_{h-1}}\), regardless of the chosen host nodes. Summing over top placements and applying Lemma 4 gives
\[
\mathbb E B_h(v)
\le f^{DN_{h-1}}\mathbb E\sum_{\text{top placements}}e^{-r\tau}
\le f^{DN_{h-1}+1}=f^{N_h}.
\]

No independence between different placements is assumed or needed; linearity of expectation handles their shared randomness.

Now define
\[
W_\ell(L)=
\sum_{\varphi|_{\le\ell}}e^{-rT_\ell(\varphi)}.
\]
If **any** partial placement satisfies \(T_\ell<cD^\ell\), then
\[
W_\ell>e^{-rcD^\ell}=f^{D^\ell/2}.
\]
Hence Markov’s inequality gives
\[
\Pr\{\exists\varphi:T_\ell(\varphi)<cD^\ell\}
\le f^{D^\ell/2}.
\]

Crucially, the existential quantifier over placements is already inside this event. The argument therefore covers a placement chosen after seeing \(L\).

The union bound is also valid. Using \(f^3<0.445\), \(f^{18}<0.008\), and \(x=f^{18}\),
\[
\sum_{\ell\ge3}f^{6^\ell/2}
=\sum_{j\ge1}x^{6^j}
\le\frac{x^6}{1-x}<0.001.
\]
The total is less than \(1\). Thus one realization satisfies (3) simultaneously for every relevant level and every placement.

**5. Partial summation and the remaining placement sum — PROVED**

Let \(m=k-2\). Abel summation gives
\[
A=s_mT_m+\sum_{\ell=0}^{m-1}(s_\ell-s_{\ell+1})T_\ell.
\]
All \(T_\ell\) are nonnegative. Using (3), and weakening the terminal coefficient from \(s_m\) to \((5/6)s_m\), yields
\[
A\ge\frac56\sum_{\ell=1}^{k-2}s_\ell cD^\ell
=\frac5{36}cn(k-2).
\]
For \(k=2\), the asserted lower bound is simply \(A\ge0\).

Set \(a=(5/36)cn(k-2)\). Since \(A\ge a\),
\[
e^{-A}\le e^{-a/2}e^{-A/2}.
\]
The remaining exponent coefficient at every block above the final level is \(s_\ell/2\ge3\), and at the final level it is \(1\). Lemma 2 therefore applies everywhere.

Starting at the bottom, each block contributes a uniform bound \(D^D\). There are \((n-1)/(D-1)\) blocks, so
\[
\sum_\varphi e^{-A/2}
e^{-\sum_{\text{final-level blocks}}\tau_g}
\le(D^D)^{(n-1)/(D-1)}
\le6^{6n/5}.
\]
This proves line 63. Both the extraction of half the loss and the bound on the remaining sum are correct.

**6. Conversion to the exponent \(2+\gamma\) — PROVED**

Lemma 1 and \(n!\ge(n/e)^n\) imply
\[
q\ge\frac n{4e}Q_X(L)^{-1/n}.
\]
Substitution gives
\[
q\ge
\frac{n^2}{4e\,6^{6/5}}
e^{(5c/72)(k-2)}
=C'n^{2+\gamma'},
\]
where
\[
C'=\frac{e^{-5c/36}}{4e\,6^{6/5}}>0,
\qquad
\gamma'=\frac{5c}{72\log6}.
\]
There is no missing factor of \(n\).

The desired comparison needs no approximate logarithms. Since
\[
c=\frac{-\log(0.763)}{800}>
\frac{0.237}{800},
\qquad \log6<2,
\]
we obtain
\[
\gamma'>
\frac{237}{23\,040\,000}>10^{-5}.
\]

For arbitrary \(n\ge36\), choose \(m=6^{\lfloor\log_6n\rfloor}\). Monotonicity gives
\[
q(n)\ge q(m)\ge C'm^{2+\gamma'}
\ge C'6^{-(2+\gamma)}n^{2+\gamma}.
\]
For \(1\le n\le35\), use \(q(n)\ge n\). For example,
\[
C=\min\!\left\{
C'6^{-(2+\gamma)},\ 35^{-(1+\gamma)}
\right\}
\]
works for every \(n\ge1\).

**7. Numerical verification and blocked reruns**

Both requested runs were attempted using `nice -n 15`, a single Python process, and a wrapper intended to enforce a 3 GiB address-space limit. The environment reported:

```text
nice: setpriority: Operation not permitted
ValueError: current limit exceeds maximum limit
```

The second error occurred while setting the resource limit, before `runpy` reached either submitted program. Both script-output files remained empty. The timing utility also reported a denied `sysctl` operation.

Under the folder’s explicit rule against bypassing blocked operations, I did not retry through another execution route. Therefore I do **not** claim to have reproduced:

- the exhaustive `small.py` enumeration through host size \(7\);
- the 3,000-host Lemma 3 experiment;
- its 600-host control experiment;
- the submitted placement-identity enumeration.

Static inspection supports the intended interpretation of `small.py`: its masks propagate the union of all target classes obtainable by successive edge deletions. The submitted output reports maxima \(5,9,12\) of the \(13\) four-edge classes at host sizes \(5,6,7\). These remain **reported numerical results, not independently rerun results**.

A separate small checker, `constants_check.py`, completed successfully. It independently enumerated the six six-leaf shapes, computed their automorphism orders exactly, checked the four deletions of the witness below, and evaluated the scalar constants. The approximate scalar results were
\[
6^6e^{-17.955}\approx0.0007432759484,
\]
\[
\frac{16}{21}+6^6e^{-17.955}
\approx0.7626480378532<0.763,
\]
\[
c\approx0.0003381215596,\qquad
\gamma'\approx0.00001310480802.
\]
These numerical evaluations are supplementary; the proof above does not depend on them.

**Independent proof that \(q(3)=4\).** There is only one three-leaf tree shape. A three-edge tanglegram has two possible classes, according to whether the root-singleton leaves of its two trees are matched to each other.

Take both four-leaf trees to be
\[
(((0,1),2),3)
\]
and match left leaf \(i\) to right leaf \(p(i)\), where
\[
p=(0,1,3,2).
\]
Deleting left leaf \(0\) gives unmatched root singletons; deleting left leaf \(2\) gives matched root singletons. Thus this host contains both three-edge classes. A size-three host contains only its own size-three class, proving \(q(3)=4\).

**8. Background**

The quoted bounds
\[
\frac4{e^2}n^2(1+o(1))\le q(n)\le u(n)^2
\]
are indeed Theorems 35 and 34, respectively, of [Clifton et al., *Universal rooted phylogenetic tree shapes and universal tanglegrams*](https://arxiv.org/pdf/2308.06580). No novelty assessment was undertaken.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a first draft of [AMR-2026-047](../papers/universal-tanglegrams/paper.md), which proved the exponent 2 + 10⁻⁵ by another method and is not published. Its line, lemma and section numbers refer to that draft. **The proof in Sections 3 to 5 of the published paper is new and is not covered by this report**; Lemma 3 there is Lemma 1 of the draft. The programs of the review are not included. The request number was removed from the title, and the word “frozen” was replaced by “submitted”; nothing else was changed. SHA-256 of the original report: `5023c4b6ab8a53318a28a11ae924a952453e7462a1bc8c46dc01624bd61048e9`.
