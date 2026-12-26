# Error-correcting identifying codes in regular graphs: the exact range of the formula for every degree

2026-12-26 (version 2)

> **Status.** AMR-2026-208, version 2. Written by an AI system (Anthropic Claude). A second AI system (OpenAI Codex) reviewed a working note in English with the same construction, certificate and programs: [ANS-1056](../../reviews/ANS-1056-codex-review-erric-all-d-208.md) found the theorem (there for $`d\ge121`$) and the equation $`n_0(d)=L(d)`$ correct, found one statement in Lemma 2 wrong as written and repaired it, and asked for three clarifications; these changes are made. [ANS-1057](../../reviews/ANS-1057-codex-confirm-erric-208.md) is a confirmation review of the text of version 1: it found the corrections and all parts that were added or rewritten since then (Section 9), among them the range $`d\ge115`$ and the closed form, correct and saw no remaining gap; it missed the two faults below. After it only the statements about the reviews were changed before version 1 was published. A review of version 1 by Google Gemini (model gemini-4-neon-high), [GEM-002](../../reviews/GEM-002-gemini-review-208.md), then found one false statement and one gap. **Version 2 makes three corrections:** (1) version 1 said after the corollary that $`\varrho=3`$ for $`d=126`$; that is false, $`\varrho=6`$ there; (2) in the proof of Lemma 2, version 1 gave an insufficient reason (the core is longer than $`I_v`$) for the claim that the detectors of the core in $`I_v`$ lie at one end of it; the reason is now complete; (3) version 1 did not state the condition $`0\le x<P`$, $`x<y<z<x+D`$ on the pattern, which the program checks and the proof uses. The theorem, the corollary, the certificate and the programs are unchanged. **The corrections have not been reviewed again.** Nothing here is formalized. Not peer reviewed. No human has checked any proof, computation or citation. Novelty is not claimed. **The proof is computer-assisted:** Lemma 2 rests on 70 finite configurations that were found by computer and are checked from the definitions by a short separate program. It also uses a theorem of Simpson (1983), whose original text we have not read (Section 7), and, for degrees up to 114, the computations of AMR-2026-094 and AMR-2026-079.

## Abstract

For error-correcting identifying codes, AMR-2026-058 gives a formula F(d, n) for the minimum size over all d-regular graphs with n vertices. The formula is a lower bound for every n and the exact value for all large n; let n₀(d) be the number from which on it is exact. AMR-2026-094 gives a lower bound L(d) for n₀(d) by counting and conjectures n₀(d) = L(d) for every d ≥ 6. Together with AMR-2026-079 this was known for 6 ≤ d ≤ 120. We prove it for every d ≥ 6: the formula is exact as soon as its value is at least 2d + 1, for all d ≥ 115. So for d ≥ 24, n₀(d) is the least n > 2d(5d + 3)/15 with nd even, with an explicit exception in which it is smaller by 1. The construction is that of AMR-2026-077 and AMR-2026-079 with a weaker condition on the sets that are used, with triples from perfect Langford sequences for the long distances, and with periodic systems of short triples, found by computer, for the short distances. Error-detecting identifying codes are not treated; for them the conjecture remains open for d > 110.

## 1 Definitions and results

Graphs are finite and simple. For a set $`S`$ of vertices, the *detectors*, let $`T_v=N[v]\cap S`$, $`s=|S|`$ and $`n=|V|`$. The set $`S`$ is an *error-correcting identifying code* (ERR:IC) if $`|T_v|\ge3`$ for all $`v`$ and $`|T_u\triangle T_v|\ge3`$ for all $`u\ne v`$. This is the characterization of Jean and Seo [JS3].

Let $`q=5d+3`$, $`s_0=\lceil15n/q\rceil`$ and $`\delta_0=qs_0-15n`$. Let $`F(d,n)=s_0+1`$ if $`\delta_0\in\lbrace1,3\rbrace`$, and $`F(d,n)=s_0`$ otherwise. By AMR-2026-058, every ERR:IC in a $`d`$-regular graph with $`n`$ vertices, $`d\ge3`$, has at least $`F(d,n)`$ elements. We call $`n`$ *admissible* if $`nd`$ is even and $`n\ge d+1`$. We say that $`F(d,n)`$ *is attained* if some $`d`$-regular graph with $`n`$ vertices has an ERR:IC with $`F(d,n)`$ elements. As in the earlier reports, $`n_0(d)`$ is the least admissible number such that $`F(d,n)`$ is attained for all admissible $`n\ge n_0(d)`$. Let $`N(d)`$ be the largest admissible $`n`$ with $`F(d,n)\le2d`$, and let $`L(d)`$ be the lower bound for $`n_0(d)`$ defined in Section 1 of AMR-2026-094: the least admissible number larger than every admissible $`n`$ for which the counting theorem there excludes a code of size $`F(d,n)`$. For $`d\ge24`$ this is the least admissible number larger than $`N(d)`$ (Corollary 2 there). For $`d=6,\dots,13,16,17,18,23`$ it is in general a smaller number, given in the table of Theorem 3 there; in the corollary below $`L(d)`$ has this meaning for these degrees.

**Theorem** (computer-assisted). Let $`d\ge115`$ and let $`n`$ be admissible with $`F(d,n)\ge2d+1`$. Then $`F(d,n)`$ is attained.

**Corollary.** $`n_0(d)=L(d)`$ for every $`d\ge6`$. For $`d\ge24`$ let $`2d(5d+3)=15k+\varrho`$ with $`0\le\varrho\le14`$. Then

```math
n_0(d)=\begin{cases}k&\text{if }d\text{ is even and }\varrho\in\lbrace1,3\rbrace,\\ k+1&\text{if }d\text{ is even and }\varrho\notin\lbrace1,3\rbrace,\text{ or }d\text{ and }k\text{ are odd},\\ k+2&\text{if }d\text{ is odd and }k\text{ is even}.\end{cases}
```

*Proof.* For $`6\le d\le58`$ the equation $`n_0(d)=L(d)`$ is Theorem 3 of AMR-2026-094, and for $`59\le d\le120`$ it is Theorem 4 of AMR-2026-079 (version 2). Let $`d\ge115`$. Then $`n_0(d)\ge L(d)`$ by AMR-2026-094. By the definition of $`N(d)`$, every admissible $`n\ge L(d)`$ has $`F(d,n)\ge2d+1`$, so $`F(d,n)`$ is attained by the theorem, and $`n_0(d)\le L(d)`$.

For the formula, note that $`F(d,n)\le2d`$ if and only if $`\eta=2d(5d+3)-15n`$ is nonnegative and not 1 or 3: if $`\eta\ge q`$, then $`s_0\le2d-1`$, and otherwise $`s_0=2d`$ and $`\delta_0=\eta`$. So every $`n\le k`$ has $`F(d,n)\le2d`$, except $`n=k`$ if $`\varrho\in\lbrace1,3\rbrace`$, and every $`n\gt k`$ has $`F(d,n)\gt2d`$. If $`\varrho`$ is odd, then $`k`$ is odd, so for odd $`d`$ the exception is not admissible. ∎

For example, $`n_0(120)=9649`$, $`n_0(126)=10635`$ and $`n_0(1000)=667067`$; the exception with $`\varrho`$ in $`\lbrace1,3\rbrace`$ occurs for $`d=116`$ ($`\varrho=1`$, $`n_0(116)=9017`$) and $`d=138`$ ($`\varrho=3`$, $`n_0(138)=12751`$). The graphs need not be connected; by AMR-2026-075 this makes no difference for $`d\ge3`$.

**What was in the way.** AMR-2026-079 proves that $`F(d,n)`$ is attained if $`F(d,n)\ge2d+19`$. There a trace, the set of detectors next to a vertex outside $`S`$, contains no two detectors at distance 1 or 2 in the graph induced by $`S`$. Near $`s=2d+1`$ too few partners remain for some detectors. Lemma 1 shows that much less has to be forbidden.

## 2 The detectors and the conditions on the traces

Let $`s=F(d,n)`$ and $`\delta=qs-15n`$. Then $`\delta=\delta_0`$, or $`\delta=\delta_0+q`$ with $`\delta_0\in\lbrace1,3\rbrace`$; so $`\delta\ne1,3`$ and $`0\le\delta\le q+3`$. Let $`e\in\lbrace0,\dots,4\rbrace`$ with $`s+e\equiv0\pmod5`$ and let $`m=(s+e)/5`$. Since $`\delta\equiv3s\equiv2e\pmod5`$, the number $`X=(\delta-2e)/5`$ is an integer. It is not negative, because $`\delta\lt2e`$ and $`\delta\equiv2e\pmod5`$ would give $`\delta\in\lbrace1,3\rbrace`$. Moreover $`X\le(5d+6)/5`$, so $`X\le d+1`$.

**The graph $`H`$** (AMR-2026-077). Take the prism with the cycles $`a_0,\dots,a_{m-1}`$ and $`b_0,\dots,b_{m-1}`$ and the *rungs* $`a_ib_i`$. Keep $`e`$ of the rungs and subdivide every other edge by a *middle vertex*. This graph has $`2m+3m-e=s`$ vertices, which are the detectors. The *column* $`i`$ consists of $`a_i`$, $`b_i`$ and the middle vertices of $`a_ib_i`$ (if the rung is subdivided), of $`a_ia_{i+1}`$ and of $`b_ib_{i+1}`$. We number the detectors in this order, column after column, by the elements of $`\mathbb Z_s`$; the *distance* of two detectors is their cyclic distance in $`\mathbb Z_s`$. For a detector $`u`$ let $`T_u`$ be its closed neighbourhood in $`H`$. It has 3 elements for a middle vertex $`u`$ and 4 for $`u=a_i,b_i`$. Any two elements of $`T_u`$ have distance at most 5.

**Lemma 1.** Let $`d\ge5`$ and $`m\ge5`$, and let $`\mathcal A`$ be a family of $`n-s\ge d+9`$ sets of detectors with 3 or 4 elements, such that every detector $`u`$ is in $`d-\deg_H(u)`$ of them and

- (a) two 3-sets of $`\mathcal A`$ have at most one common element, and any other two sets of $`\mathcal A`$ at most two;
- (b) a 3-set of $`\mathcal A`$ has at most one element in common with $`T_u`$ for every middle vertex $`u`$, and at most two for $`u=a_i,b_i`$;
- (c) a 4-set of $`\mathcal A`$ has at most two elements in common with $`T_u`$ for every detector $`u`$.

If $`nd`$ is even, then some $`d`$-regular graph with $`n`$ vertices has an ERR:IC with $`s`$ elements.

*Proof.* For every set of $`\mathcal A`$ we add a vertex and join it to the elements of the set. Now every detector has degree $`d`$. A new vertex needs $`d-3`$ or $`d-4`$ further edges, which will go to new vertices. The sum of these numbers is $`d(n-s)-(ds-2|E(H)|)`$, which is even. By a theorem of Zverovich and Zverovich (Lemma 3 of AMR-2026-072, with a proof there), at least $`(\alpha+\beta+1)^2/(4\beta)`$ integers between $`\beta\ge1`$ and $`\alpha`$ with an even sum are the degrees of a simple graph. Here $`\beta=d-4\ge1`$, since $`d\ge5`$, and $`\alpha=d-3`$, and the number is $`(2d-6)^2/(4(d-4))=d-2+\frac1{d-4}\lt d+9`$. So there is a simple graph on the new vertices with the required degrees, and we add its edges. The new edges change no set $`T_v`$. All sets $`T_v`$ have at least 3 elements. Two sets with $`x`$ and $`y`$ elements and $`z`$ common ones have a symmetric difference of $`x+y-2z`$ elements.

- Two new vertices: by (a) at least $`3+3-2`$, $`3+4-4`$ or $`4+4-4`$.
- A new vertex with a 3-set and a detector: by (b) at least $`3+3-2`$ or $`3+4-4`$.
- A new vertex with a 4-set and a detector: by (c) at least $`4+3-4`$ or $`4+4-4`$.
- Two middle vertices $`u,v`$: $`T_u`$ and $`T_v`$ have at most one common element, since two edges of the prism have at most one common end, so at least $`3+3-2`$. In all other cases $`T_u`$ and $`T_v`$ have at most two common elements: for a kept rung $`a_ib_i`$ the common elements of $`T_{a_i}`$ and $`T_{b_i}`$ are $`a_i`$ and $`b_i`$; for $`a_i`$ and the middle vertex $`u`$ of an edge at $`a_i`$ they are $`a_i`$ and $`u`$; in the remaining cases there is at most one. So at least $`4+3-4`$ or $`4+4-4`$.

All these numbers are at least 3. ∎

The number of 4-sets in such a family is $`X`$: the sum of $`d-\deg_H(u)`$ over all detectors is $`2m(d-3)+(3m-e)(d-2)=(d-2)s-2m`$, and

```math
(d-2)s-2m-3(n-s)=\frac{(5d+5)s-2(s+e)-15n}5=\frac{\delta-2e}5=X.
```

## 3 Long triples

Let $`t=\lfloor(d-3)/3\rfloor`$ and $`r=d-3-3t\in\lbrace0,1,2\rbrace`$. For an integer $`j\ge0`$ let

```math
t'=t-j,\qquad R=r+3j=d-3-3t',\qquad D=R+4 .
```

A *perfect Langford sequence* of order $`t'`$ and defect $`D`$ is a partition of $`\lbrace1,\dots,2t'\rbrace`$ into pairs $`(\alpha_i,\beta_i)`$, $`D\le i\le D+t'-1`$, with $`\beta_i-\alpha_i=i`$.

**Theorem (Simpson [Si]).** A perfect Langford sequence of order $`t'`$ and defect $`D`$ exists if and only if $`t'\ge2D-1`$ and, modulo 4, $`t'\equiv0,1`$ if $`D`$ is odd and $`t'\equiv0,3`$ if $`D`$ is even.

Suppose that it exists. Let $`x_i=i`$, $`y_i=\alpha_i+D+t'-1`$ and $`z_i=\beta_i+D+t'-1`$. Then $`x_i+y_i=z_i`$, and the numbers $`x_i,y_i,z_i`$ are the numbers from $`D`$ to $`D+3t'-1`$, each once. By the choice of $`D`$,

```math
D+3t'-1=R+3+3t'=d\lt\frac s2\qquad\text{for every }s\ge2d+1 .
```

So the $`t's`$ sets $`\lbrace i,i+x_l,i+z_l\rbrace`$, $`i\in\mathbb Z_s`$, are different, no pair is in two of them, every detector is in $`3t'`$ of them, and two elements of one of them have distance at least $`D`$ (Lemma 6 of AMR-2026-077). We call them the *long triples*. There remain $`d-\deg_H(u)-3t'`$ incidences at the detector $`u`$; this number is $`R`$ for $`u=a_i,b_i`$ and $`R+1`$ for a middle vertex.

## 4 Short sets

**Lemma 2** (computer-assisted). Let $`R\in\lbrace6,7,8,9,11,13\rbrace`$ and $`D=R+4`$. Let $`s\ge152`$, $`0\le e\le4`$ and $`s+e=5m`$. For a suitable choice of the $`e`$ kept rungs there is a family $`\mathcal B`$ of sets of detectors with 3 or 4 elements such that

1. every set of $`\mathcal B`$ lies in an arc of at most $`D`$ consecutive detectors, so any two of its elements have distance at most $`D-1`$;
2. every $`a_i`$ and $`b_i`$ is in $`R`$ sets of $`\mathcal B`$, and every middle vertex in $`R+1`$;
3. the conditions (a), (b) and (c) of Lemma 1 hold for $`\mathcal B`$;
4. the number $`\rho`$ of 4-sets in $`\mathcal B`$ is at most 2.

*Proof.* Let $`P=5`$ for $`R=6,9`$ and $`P=15`$ for the other values, and let $`\kappa=P/5`$. The file `data/cert.json` has one *cell* for every $`R`$, every $`e`$ and every residue of $`m`$ modulo $`\kappa`$, that is, $`2\cdot5+4\cdot15=70`$ cells.

*The form of a cell.* A cell consists of a list of 3-sets $`\lbrace x,y,z\rbrace`$ of integers with $`0\le x<P`$ and $`x<y<z<x+D`$, the *pattern*, and of one or two *gadgets*. A gadget consists of a number of columns, the first of which have kept rungs, and of a *patch*: a list of 3-sets and 4-sets of detectors in these columns and near them. The prism is divided cyclically into the columns of the first gadget, a *periodic region* in which no rung is kept, and, if there is a second gadget, its columns and a second periodic region. The family $`\mathcal B`$ consists of the sets of the patches and, for each periodic region, of all translates of the sets of the pattern by multiples of $`P`$, counted from the start of the region, that lie in the region. The *core* $`J`$ consists of the detectors of the last periodic region except the first $`D`$ and the last $`D`$.

*What is checked.* For each cell the program `check_cert.py` builds $`H`$ and $`\mathcal B`$ for one value $`m_1`$ of $`m`$, with at most 152 detectors, and checks 1 to 4 directly. It also checks that $`J`$ has at least $`2D+P`$ detectors and that no set of a patch meets $`J`$. Since the sets of the pattern lie in arcs of at most $`D`$ detectors, all translates that meet $`J`$ lie in the region.

*All larger $`m`$.* Let $`m=m_1+i\kappa`$ with $`i\ge1`$. We use the same patches and prolong the last periodic region by $`iP`$ detectors. Properties 1 and 4 are clear. Call the sets of $`\mathcal B`$ and the sets $`T_u`$ the *relevant sets*. Property 2 concerns a detector $`v`$ and the sets of $`\mathcal B`$ that contain it. Property 3 concerns pairs of relevant sets, and pairs without a common element satisfy (a), (b) and (c); so it concerns, for each detector $`v`$, the relevant sets that contain $`v`$. By 1, and since any two elements of a set $`T_u`$ have distance at most $`5\lt D`$, all relevant sets that contain $`v`$ lie in the window $`I_v`$ of the $`2D-1`$ detectors at distance at most $`D-1`$ from $`v`$.

If $`I_v`$ lies in the core of the longer cycle, a translation by a multiple of $`P`$ takes it into $`J`$, since $`|J|\ge2D+P`$. The columns of the region have 5 detectors each and $`P`$ is a multiple of 5, so this translation takes the relevant sets that contain $`v`$ to those that contain the image of $`v`$. Otherwise $`I_v`$ contains a detector outside the core. The detectors outside the core form an arc of at least $`2D`$ detectors, since the first $`D`$ and the last $`D`$ detectors of the last periodic region belong to it, and the core also has more than $`2D-1`$ detectors. So $`I_v`$, an arc of $`2D-1`$ detectors, contains neither the whole core nor all detectors outside it. Hence the detectors of the core in $`I_v`$, at most $`2D-2`$, form an arc at one end of the core (or there are none). We identify the detectors outside the core with those of the checked cycle, and the detectors near an end of the core with those that have the same position relative to this end in $`J`$. The phase of the pattern at both ends is unchanged, since $`iP`$ detectors were inserted. So again the relevant sets that contain $`v`$ correspond to those that contain a detector of the checked cycle. So 2 and 3 hold for $`m`$. ∎

The numbers $`2\cdot R+3(R+1)`$ show why the period 15 is needed if $`R`$ is not a multiple of 3: the sum of the numbers of incidences over one period must be a multiple of 3 for a pattern of 3-sets. In 60 cells there is one gadget. In the other 10 cells two gadgets for the same pattern are combined, whose numbers of kept rungs, of columns modulo 3 and of 4-sets add up to the required ones.

*Remark.* The value $`D=R+4`$ is the largest for which $`D+3t'-1\le d`$, and it leaves no room in the periodic part. If the rungs near $`a_i`$ are subdivided, then $`a_i`$ has $`2(D-1)=2R+6`$ partners at distance less than $`D`$, and by (b) six of them are in no common 3-set with $`a_i`$: the three middle vertices next to it and the other ends of the three edges. So in a periodic pattern of 3-sets, where $`a_i`$ is in $`R`$ sets, each of the other $`2R`$ partners is used exactly once. This holds only for the pattern. In a patch with 4-sets a pair may be used twice and another pair not at all, and next to a kept rung there are fewer excluded partners. An exhaustive search found no pattern for $`R=2,3,4,5`$ with period 5, 10 or 15; the reviewer repeated it with a separate program. This remark is not used in the proof.

## 5 Proof of the theorem

Let $`d\ge115`$ and $`s=F(d,n)\ge2d+1`$. We choose $`R`$, and with it $`j`$, $`D`$ and $`t'`$, by the following table. In every row $`t'`$ has a residue that is allowed in Simpson's theorem, and $`t'\ge2D-1`$ holds from the given $`d`$ on, since $`d=R+3+3t'`$.

| $`r`$ | $`t`$ mod 4 | $`R`$ | $`j`$ | $`D`$ | $`t'`$ mod 4 | $`t'\ge2D-1`$ for |
|---|---|---|---|---|---|---|
| 0 | 1, 2 | 6 | 2 | 10 | 3, 0 | $`d\ge66`$ |
| 0 | 3, 0 | 9 | 3 | 13 | 0, 1 | $`d\ge87`$ |
| 1 | 2, 3 | 7 | 2 | 11 | 0, 1 | $`d\ge73`$ |
| 1 | 0, 1 | 13 | 4 | 17 | 0, 1 | $`d\ge115`$ |
| 2 | 1, 2 | 8 | 2 | 12 | 3, 0 | $`d\ge80`$ |
| 2 | 3, 0 | 11 | 3 | 15 | 0, 1 | $`d\ge101`$ |

*Long triples and short sets together.* Take the long triples of Section 3 and the family $`\mathcal B`$ of Lemma 2, which exists since $`s\ge231`$. Every detector $`u`$ is in $`d-\deg_H(u)`$ of these sets. Two elements of a set of $`\mathcal B`$ or of a set $`T_u`$ have distance less than $`D`$, and two elements of a long triple have distance at least $`D`$. So

> (∗) a long triple has at most one element in common with every other long triple, with every set of $`\mathcal B`$ and with every set $`T_u`$.

Hence (a), (b) and (c) hold for the whole family. Let $`K`$ be the number of its sets. Counting the incidences gives $`3K+\rho=3(n-s)+X`$. So $`X\equiv\rho\pmod3`$, and $`X\ge\rho`$ since $`X\ge0`$ and $`\rho\le2`$. Let $`y=(X-\rho)/3`$; then $`K=n-s+y`$.

*The other 4-sets.* We remove $`y`$ long triples. Let $`w_1,\dots,w_{3y}`$ be their elements, listed with multiplicity. Now there are $`n-s`$ sets, and the incidences $`w_1,\dots,w_{3y}`$ are missing. One after the other, we choose for $`w_i`$ a long triple $`Q_i`$ that was not removed, with $`w_i\notin Q_i`$ and with at most one element in common with each of the sets $`Q_l\cup\lbrace w_l\rbrace`$, $`l\lt i`$, and replace $`Q_i`$ by $`Q_i\cup\lbrace w_i\rbrace`$. (This is Lemma 5 of AMR-2026-079, here without forbidden triples.) In particular $`Q_i\ne Q_l`$ for $`l\lt i`$. The choice is possible: at most $`3t'`$ long triples contain $`w_i`$; each of the at most $`X-1`$ earlier 4-sets contains 6 pairs, and each pair is in at most one long triple; and after the removal there are at least

```math
t's-\frac{d+1}3\gt3t'+6d\ge3t'+6(X-1)
```

long triples, since $`t'\ge2D-1\ge19`$ and $`t'(s-3)\ge19(2d-2)`$.

*The conditions.* By (∗), $`Q_i\cup\lbrace w_i\rbrace`$ has at most two elements in common with every long triple, every set of $`\mathcal B`$ and every set $`T_u`$, and by the choice of $`Q_i`$ at most two with every earlier set $`Q_l\cup\lbrace w_l\rbrace`$. This is all that (a) and (c) require of a 4-set; no triple has to be avoided because of the graph $`H`$. The conditions on the other sets are unchanged. Every detector $`u`$ is again in $`d-\deg_H(u)`$ sets, there are $`n-s`$ sets, and $`n-s\ge t's-(d+1)/3\ge d+9`$. By Lemma 1, $`F(d,n)=s`$ is attained. ∎

## 6 Computations

The programs use the standard library of Python 3; the two search programs are in C++.

- `check_cert.py` checks the 70 cells as described in the proof of Lemma 2 and the residues and bounds in the table of Section 5. It shares no code with the searches. This is the only computation that the proof of the theorem uses besides those of the earlier reports.
- `controls.py` changes the certificate in nine ways (a set of a pattern or a patch removed or moved, a 4-set removed or moved, a wrong $`e`$ or $`R`$, a missing cell, two triples that exchange an element) and requires that `check_cert.py` rejects each of them.
- `formula.py` compares the closed form of the corollary with the definition of $`N(d)`$ for $`24\le d\lt5000`$. Not used in the proof.
- `graphs.py` builds whole $`d`$-regular graphs, including the edges outside $`S`$, and checks regularity and the definition of an ERR:IC from the graph alone. Not used in the proof. It uses `bbg.py`, which gives explicit perfect Langford sequences for $`t'\equiv2D-1\pmod4`$ (Bermond, Brouwer and Germa [BBG]), so only degrees in this class are tested. The 234 graphs in `output/graphs.txt` have $`121\le d\le146`$, sizes $`s`$ between $`2d+1`$ and $`2d+18`$, and $`X`$ between 0 and about $`d`$; all 30 pairs $`(R,e)`$ occur. The class $`t'\equiv0\pmod4`$ is not tested in this way; the reviewer built and checked one graph in it, with a separate program, for $`d=124`$ and $`n=10592`$ ($`R=13`$, $`e=4`$, $`X=120`$).
- `per2.cpp` is the search for the patterns and `patch5.cpp` the search for the patches (backtracking with random restarts). A run that finds nothing proves nothing here, and the proof uses only what was found.

`run_checks.sh` runs the first three programs, about two seconds; `run_checks.sh graphs` also builds the 18 graphs with $`d=121`$ again. It ends with `ALL CHECKS PASSED` and status 0 only if every step succeeds.

## 7 Earlier work and searches

The function $`F`$, the lower bound and the existence of $`n_0(d)`$ are from AMR-2026-058, the graph $`H`$ with its numbering and the use of Langford sequences from AMR-2026-077, the enlarging of triples from AMR-2026-079, and $`L(d)`$ and the conjecture from AMR-2026-094. New in this series are the conditions (b) and (c), the choice of $`D`$ in Section 3 and the periodic families of Section 4.

**Simpson's theorem.** We have not read [Si]; on 2026-12-26 the publisher's site refused our automated request. In the reviews [ANS-685](../../reviews/ANS-685-codex-explicit-codes.md) and [ANS-699](../../reviews/ANS-699-codex-ic-err-ld.md) of earlier reports, OpenAI Codex compared the statement, including the bound and the residues, with Theorems 1 and 2 in the text of the paper. In ANS-1056 it checked the application here, without reading the paper again.

**Searches.** On 2026-12-26 we searched DataCite (which covers Zenodo and arXiv) for identifying codes in regular graphs and for error-correcting identifying codes. We saw no determination of the range of $`n`$ for which a formula like $`F(d,n)`$ is exact. We read only titles. This does not show that the results are new.

## 8 What is not shown

- *Error-detecting identifying codes.* The conjecture $`n_0(d)=L(d)`$ of AMR-2026-094 for this kind remains open for $`d\gt110`$. The method does not carry over directly: for $`s=2d`$ some detectors need all their possible partners, among them the one at distance $`d=s/2`$, and a full orbit $`\lbrace i,i+x,i+d\rbrace`$, $`i\in\mathbb Z_s`$, uses every such pair twice.
- *Small $`n`$.* We do not determine the minimum for $`n\lt n_0(d)`$.
- *A proof without a computer.* The patterns and patches were found by computer, and for $`d\le114`$ the result rests on the larger computations of AMR-2026-094 and AMR-2026-079.
- *A formal proof.* Nothing in this report has been checked in a proof assistant.

## 9 The reviews and the changes

The review ANS-1056 concerns a working note. Changes that it asked for:

- Lemma 2, property 1: "at most $`D`$ consecutive detectors". The note said "fewer than $`D`$", which is wrong; the program had always checked the bound that is stated now, and the proof uses only distances less than $`D`$.
- Lemma 1: the assumption $`d\ge5`$, which the theorem of Zverovich and Zverovich needs here.
- The remark at the end of Section 4 is restricted to the pattern.
- The meaning of $`L(d)`$ for small $`d`$ is stated.

Added or rewritten after ANS-1056:

- The theorem is stated for $`d\ge115`$ instead of $`d\ge121`$ (the review notes that the construction works from 115), and the inequalities in Section 5 are proved for this range.
- The closed form for $`n_0(d)`$ in the corollary, and `formula.py`.
- In Section 2, the derivation of $`X`$ and its range and the proof for two detectors in Lemma 1, for which the note referred to AMR-2026-077.
- In Section 5, a direct proof of the choice of the triples $`Q_i`$, for which the note quoted Lemma 5 of AMR-2026-079.
- The argument for all larger $`m`$ in Lemma 2 is written in terms of the windows $`I_v`$, following the review.
- `check_cert.py` stops if Python ignores assertions, and requires that the largest checked cycle has at most 152 detectors, as the review suggested in similar form. `run_checks.sh` is new.

The confirmation review ANS-1057 read the text with all these changes and found each of them correct. It asked for no change. Version 1 has the mathematical text, the certificate and the programs that it read; only the statements about the reviews were changed before publication.

The review [GEM-002](../../reviews/GEM-002-gemini-review-208.md) of version 1, by Google Gemini (gemini-4-neon-high), found the lemmas' statements, the theorem and the corollary correct, a gap in the proof of Lemma 2 and a false statement in the example after the corollary. Version 2 corrects them:

- The example said "$`n_0(126)=10635`$ (here $`\varrho=3`$)". The value of $`n_0`$ is right, but $`2\cdot126\cdot633=15\cdot10634+6`$, so $`\varrho=6`$ and $`d=126`$ is not an instance of the exception. The example now names $`d=116`$ and $`d=138`$.
- In the proof of Lemma 2, "the core is longer than $`I_v`$" does not exclude that $`I_v`$ meets both ends of the core; for this one also needs that the detectors outside the core are more than $`I_v`$ can cover. The argument now says so. The statement of the lemma is unchanged.
- The condition $`0\le x<P`$, $`x<y<z<x+D`$ on the triples of a pattern is now stated. `check_cert.py` already checked it.

ANS-1056 and ANS-1057 did not report these points. The corrections have not been reviewed again.

## 10 Provenance

The conjecture is from AMR-2026-094. The proof, the programs, the certificate and this text: Claude. The counterexample to the first wording of Lemma 2 and its repair, the missing assumption in Lemma 1, the formulation with windows, and the limits of the remark in Section 4: Codex (ANS-1056). The confirmation of the additions: Codex (ANS-1057). The false example and the gap in the proof of Lemma 2 that version 2 corrects: Google Gemini (GEM-002). The comparison of Simpson's theorem with the original paper: Codex (ANS-685, ANS-699). Perfect Langford sequences: Simpson; the explicit ones in `bbg.py`: Bermond, Brouwer and Germa.

## References

- [BBG] J.-C. Bermond, A. E. Brouwer, A. Germa, Triple systems and associated differences, report ZN 67/76, Mathematical Centre, Amsterdam, 1976, <https://ir.cwi.nl/pub/6623>. Used only for tests.
- [JS3] D. C. Jean, S. J. Seo, Error-correcting identifying codes, arXiv:2204.11362 (2022).
- [Si] J. E. Simpson, Langford sequences: perfect and hooked, *Discrete Mathematics* 44 (1983), 97–104, <https://doi.org/10.1016/0012-365X(83)90008-0>. Not seen by us; see Section 7.
- AMR-2026-058: [The minimum size of fault-tolerant identifying codes in regular graphs with a given number of vertices](../fault-tolerant-identifying-codes-orders/paper.md).
- AMR-2026-072: [The minimum size of fault-tolerant locating-dominating sets in regular graphs](../fault-tolerant-locating-dominating-sets/paper.md).
- AMR-2026-075: [Codes in regular graphs can be moved to connected graphs](../connected-codes-regular-graphs/paper.md).
- AMR-2026-077: [Fault-tolerant codes in regular graphs: an explicit range, and cycles](../explicit-range-fault-tolerant-codes/paper.md).
- AMR-2026-079: [Fault-tolerant locating-dominating sets in regular graphs: the exact range of the formula](../exact-range-fault-tolerant-locating-dominating/paper.md), version 2.
- AMR-2026-094: [Fault-tolerant identifying codes in regular graphs: a lower bound for the range of the formula, and exact values for small degrees](../identifying-codes-range-lower-bound/paper.md).

## Changes

- 2026-12-26 (version 2): the false statement $`\varrho=3`$ for $`d=126`$ after the corollary is corrected; the reason in the proof of Lemma 2 why the detectors of the core in $`I_v`$ lie at one end of it, which was insufficient, is completed; the condition on the triples of a pattern is stated. All three were found in the review GEM-002. The theorem, the corollary, the certificate and the programs are unchanged. Not reviewed again.
- 2026-12-26 (version 1): first version.
