# Fault-tolerant codes in regular graphs: an explicit range, and cycles

2026-12-25 (version 1).

> **Status.** AMR-2026-077. Written by an AI system (Anthropic Claude). A second AI system (OpenAI Codex) reviewed three working notes in Japanese with the same results ([ANS-685](../../reviews/ANS-685-codex-explicit-codes.md) and [ANS-686](../../reviews/ANS-686-codex-langford-codes.md)). It found the theorems proved, asked for corrections of the description of the tests, of some sentences and of statements about the literature, and contributed arguments that are used here (Section 11). The corrections are made in this text, which was written afterwards. A third review ([ANS-690](../../reviews/ANS-690-codex-077-confirm.md)) was about this English text and its programs. It found Theorems 1, 3, 4 and 8 and Corollary 2 proved and the earlier corrections made. It did not run the submitted programs again; in particular, the 56 large constructions of Section 8 were run only by us. After it only the statements about the reviews were changed, and these changes were not reviewed. Nothing here is formalized. Not peer reviewed. No human has checked any proof, computation or citation. Novelty is not claimed. **Theorem 1 uses a theorem of Simpson (1983) whose original text we have not read; the reviewer checked its statement in the original paper.** Section 6 proves the same result with larger constants without that theorem.

## Abstract

For error-detecting and error-correcting locating-dominating sets, and for error-detecting and error-correcting identifying codes, two earlier reports of this series determine the minimum size over all d-regular graphs with n vertices if n is large. They also show that the formula holds from about n = (2/3)d² on. The proof of that statement used a deep theorem on decompositions of graphs into triangles, and the constant in the error term was not explicit. We replace the theorem by an explicit construction from Langford sequences. For each of the four kinds we get numbers C and d₀ such that the formula holds, with a connected graph, whenever nd is even, d ≥ d₀ and its value is at least 2d + C; for error-detecting locating-dominating sets C = 269 and d₀ = 829. We also settle the case d = 2, which was left open in a third report: for seven of eight kinds of codes, codes on two cycles can be joined to a code on one cycle by one exchange of edges, and the minimum over all 2-regular graphs with n vertices is attained by the cycle. For identifying codes this fails exactly for odd n ≥ 11.

## 1 Definitions and results

Graphs are finite and simple. Let $`S`$ be a set of vertices, the *detectors*. Let $`s=|S|`$ and $`n=|V|`$. For a vertex $`v`$ let $`B_v=N(v)\cap S`$ and $`T_v=N[v]\cap S`$. For a vertex $`v\notin S`$ these sets are equal, and we call this set the *trace* of $`v`$. The set $`S`$ is

- an *error-detecting locating-dominating set* (DET:LD) if $`|T_v|\ge2`$ for all $`v`$; $`B_u\ne B_v`$ for all $`u\ne v`$ in $`S`$; $`|B_v\setminus B_u|\ge2`$ or $`B_u\not\subseteq B_v`$ for all $`u\in S`$, $`v\notin S`$; and $`|B_u\setminus B_v|\ge2`$ or $`|B_v\setminus B_u|\ge2`$ for all $`u\ne v`$ outside $`S`$;
- an *error-correcting locating-dominating set* (ERR:LD) if $`|T_v|\ge3`$ for all $`v`$, and $`|(B_u\triangle B_v)\setminus\lbrace u,v\rbrace|\ge3-|\lbrace u,v\rbrace\cap S|`$ for all $`u\ne v`$;
- an *error-detecting identifying code* (DET:IC) if $`|T_v|\ge2`$ for all $`v`$, and $`|T_u\setminus T_v|\ge2`$ or $`|T_v\setminus T_u|\ge2`$ for all $`u\ne v`$;
- an *error-correcting identifying code* (ERR:IC) if $`|T_v|\ge3`$ for all $`v`$, and $`|T_u\triangle T_v|\ge3`$ for all $`u\ne v`$.

These are the characterizations of Jean and Seo; for the sources see AMR-2026-072 and AMR-2026-058. For $`d\ge3`$ and each kind let $`p`$ and $`q`$ be as in the table, $`s_0=\lceil pn/q\rceil`$ and $`\delta_0=qs_0-pn`$. We call $`n`$ *exceptional* if the condition in the last column holds.

| Kind | $`p`$ | $`q`$ | $`n`$ is exceptional if |
|---|---|---|---|
| DET:LD | 3 | $`d+2`$ | $`s_0`$ is odd and $`\delta_0\in\lbrace0,1\rbrace`$ |
| ERR:LD | 3 | $`d+1`$ | never |
| DET:IC | 18 | $`6d+7`$ | $`\delta_0=1`$ |
| ERR:IC | 15 | $`5d+3`$ | $`\delta_0\in\lbrace1,3\rbrace`$ |

Let $`F(d,n)=s_0+1`$ if $`n`$ is exceptional and $`F(d,n)=s_0`$ otherwise. By Theorem 1 of AMR-2026-072 and Theorem 1 of AMR-2026-058, a set of the kind in question in a graph with $`n`$ vertices and maximum degree at most $`d`$ has at least $`F(d,n)`$ elements, and for large $`n`$ with $`nd`$ even this is attained by a $`d`$-regular graph. As in those reports let $`n_0(d)`$ be the least number such that for every $`n\ge n_0(d)`$ with $`nd`$ even some $`d`$-regular graph with $`n`$ vertices has a set of this kind with $`F(d,n)`$ elements; if $`d`$ is odd, we also require that $`n_0(d)`$ itself is even. It was known that $`n_0(d)\le6(d+2)^2`$ for the two LD kinds, that $`n_0(d)\le17d^2`$ for the two IC kinds, and that $`n_0(d)=\frac23d^2+O(d)`$ for all four, where the constant in $`O(d)`$ was not explicit.

**Theorem 1.** For each of the four kinds let $`d_0`$ and $`C`$ be as in the table. Let $`d\ge d_0`$, let $`nd`$ be even, and let $`F(d,n)\ge2d+C`$. Then there is a connected $`d`$-regular graph with $`n`$ vertices that has a set of this kind with exactly $`F(d,n)`$ elements.

| Kind | $`d_0`$ | $`C`$ |
|---|---|---|
| DET:LD | 829 | 269 |
| ERR:LD | 830 | 267 |
| DET:IC | 1672 | 543 |
| ERR:IC | 1438 | 465 |

**Corollary 2.** For $`d\ge d_0`$ we have $`n_0(d)\le q(2d+C)/p+2`$, that is

| Kind | $`n_0(d)`$ is at most |
|---|---|
| DET:LD | $`(d+2)(2d+269)/3+2`$ |
| ERR:LD | $`(d+1)(2d+267)/3+2`$ |
| DET:IC | $`(6d+7)(2d+543)/18+2`$ |
| ERR:IC | $`(5d+3)(2d+465)/15+2`$ |

*Proof.* If $`n\ge q(2d+C)/p`$, then $`F(d,n)\ge pn/q\ge2d+C`$. The least admissible integer $`n`$ with this property is less than $`q(2d+C)/p+2`$. ∎

For comparison, AMR-2026-072 shows for $`d\ge4`$ that $`n_0(d)`$ is larger than $`(d+2)(2d-6)/3=\frac23d^2-\frac23d-4`$ for DET:LD and larger than $`(d+1)(2d-6)/3=\frac23d^2-\frac43d-2`$ for ERR:LD. We made no effort to get small constants. For $`d\lt d_0`$ we show nothing new.

**The case d = 2.** Now consider eight kinds of sets: the four above and

- *identifying codes* (ID): the sets $`T_v`$ are nonempty and different;
- *locating-dominating sets* (LD): the sets $`B_v`$, $`v\notin S`$, are nonempty and different;
- *redundant identifying codes* (RED:IC): $`|T_v|\ge2`$ for all $`v`$ and $`|T_u\triangle T_v|\ge2`$ for all $`u\ne v`$;
- *redundant locating-dominating sets* (RED:LD): $`|T_v|\ge2`$ for all $`v`$; $`(B_u\triangle B_v)\setminus\lbrace u\rbrace\ne\emptyset`$ for all $`u\in S`$, $`v\notin S`$; and $`|B_u\triangle B_v|\ge2`$ for all $`u\ne v`$ outside $`S`$.

We call a set of the kind in question a *code*. AMR-2026-075 shows for $`d\ge3`$ that the minimum size of a code over all $`d`$-regular graphs with $`n`$ vertices is attained by a connected graph, and that this is false for ID and $`d=2`$. The other seven kinds were left open for $`d=2`$.

**Theorem 3.** Consider one of the seven kinds other than ID. Let $`S_a`$ and $`S_b`$ be codes on two disjoint cycles with $`a`$ and $`b`$ vertices. Then one can remove one edge of each cycle and add two edges such that the result is a cycle with $`a+b`$ vertices on which $`S_a\cup S_b`$ is a code. Consequently, for every $`n\ge3`$ the minimum size of a code over all 2-regular graphs with $`n`$ vertices is attained by the cycle $`C_n`$, if there is a code at all.

**Theorem 4.** (a) The minimum sizes $`m(n)`$ of codes on $`C_n`$, $`n\ge3`$, are as follows.

| Kind | $`m(n)`$ | No code for |
|---|---|---|
| ID | 3 for $`n=4,5`$; $`n/2`$ for even $`n\ge6`$; $`(n+3)/2`$ for odd $`n\ge7`$ | $`n=3`$ |
| LD | $`\lceil2n/5\rceil`$ | |
| RED:LD | $`n`$ for $`n=3,4`$; $`\lceil2n/3\rceil`$ for $`n\ge5`$ | |
| DET:LD | $`\lceil4n/5\rceil`$ | $`n=4`$ |
| ERR:LD | $`n`$ | $`n=3,4`$ |
| RED:IC | $`n`$ | $`n=3`$ |
| DET:IC, ERR:IC | | all $`n`$ |

(b) For ID the minimum over all 2-regular graphs with $`n`$ vertices is smaller than $`m(n)`$ if and only if $`n`$ is odd and $`n\ge11`$. It is then $`(n+1)/2`$.

Parts of the table are known; see Section 9.

## 2 The detectors

In Sections 2 to 5 let $`d\ge d_0`$, let $`nd`$ be even, $`s=F(d,n)\ge2d+C`$ and $`\delta=qs-pn`$. The construction is the one of AMR-2026-072 and AMR-2026-058. New are the numbering of the detectors and the way in which the traces are chosen. We take $`S=\mathbb Z_s`$. The *distance* of two detectors in $`\mathbb Z_s`$ is their cyclic distance.

**The range of the slack.** If $`n`$ is not exceptional, $`\delta=\delta_0\le q-1`$; otherwise $`\delta=\delta_0+q`$. So $`0\le\delta\le q+1`$ for DET:LD and DET:IC, $`\delta\le q-1`$ for ERR:LD and $`\delta\le q+3`$ for ERR:IC. For DET:LD and odd $`s`$ we have $`\delta\ge2`$. For DET:IC we have $`\delta\ne1`$, and for ERR:IC we have $`\delta\ne1,3`$.

**The graph $`H`$ on the detectors.** We list the vertices in the order $`0,1,\dots,s-1`$.

- *DET:LD.* If $`s`$ is even, $`H`$ consists of the edges $`\lbrace2i,2i+1\rbrace`$. If $`s`$ is odd, $`H`$ consists of the path $`0,1,2,3,4`$ and the edges $`\lbrace5,6\rbrace,\lbrace7,8\rbrace,\dots`$; in this case $`\lbrace0,4\rbrace`$ is a *special pair*.
- *ERR:LD.* $`H`$ is the cycle $`0,1,\dots,s-1`$.
- *DET:IC.* Let $`e_0=\delta/2`$ if $`s`$ is even and $`e_0=(\delta-3)/2`$ if $`s`$ is odd. Since $`\delta\equiv s`$ modulo 2 and modulo 3, this is an integer $`\ge0`$ and $`2e_0\equiv s\pmod3`$. Let $`e\in\lbrace0,1,2\rbrace`$ with $`e\equiv e_0\pmod3`$; then $`h=(s+e)/3`$ is an integer. Take a cycle $`c_0,\dots,c_{h-1}`$, keep the edges $`c_0c_1`$ (if $`e\ge1`$) and $`c_2c_3`$ (if $`e=2`$), subdivide every other edge $`c_ic_{i+1}`$ by a *middle vertex* $`m_i`$, and add a leaf $`l_i`$ at every $`c_i`$. The order is $`l_0,c_0,m_0,l_1,c_1,m_1,\dots`$, where the missing $`m_i`$ are left out. There are $`h-e\equiv s\pmod2`$ middle vertices. If this number is odd, we set the first one aside. The others are divided, in their order, into groups of four and possibly one group of six, and from the groups $`(w_1,\dots,w_4)`$ and $`(w_1,\dots,w_6)`$ we take the *special pairs* $`w_1w_3`$, $`w_2w_4`$ and $`w_1w_3`$, $`w_2w_5`$, $`w_4w_6`$, respectively. The group of six is the first one.
- *ERR:IC.* Let $`X_0\in\lbrace0,1\rbrace`$ with $`X_0\equiv\delta\pmod2`$ and $`e_0=(\delta-5X_0)/2\ge0`$. Let $`e\in\lbrace0,\dots,4\rbrace`$ with $`e\equiv e_0\pmod5`$. Since $`\delta\equiv3s\pmod5`$, we have $`s+e\equiv0\pmod5`$, and $`h=2(s+e)/5`$ is an even integer. Take the prism with the $`h`$ vertices $`a_i,b_i`$, $`0\le i\lt h/2`$, that is, two cycles $`a_0,a_1,\dots`$ and $`b_0,b_1,\dots`$ and the edges $`a_ib_i`$. Keep $`e`$ of the edges $`a_0b_0,a_2b_2,a_4b_4,a_6b_6`$ and subdivide every other edge by a middle vertex. The order is: $`a_i`$, $`b_i`$, the middle vertex of $`a_ib_i`$ if it exists, that of $`a_ia_{i+1}`$, that of $`b_ib_{i+1}`$, for $`i=0,1,\dots`$.

In the last two cases the kept edges are pairwise disjoint, and the number of vertices is $`2h+(h-e)=s`$ and $`h+\frac32h-e=s`$, respectively.

**Forbidden pairs.** A pair of detectors is *forbidden* if its distance in $`H`$ is 1 or 2 or if it is special. Two elements of a special pair have distance at least 3 in $`H`$: for DET:LD the distance is 4, and two consecutive middle vertices of DET:IC have distance at least 2, so for the pairs above it is at least 4. Let $`f`$ be the maximum number of forbidden pairs that contain a given detector. Then $`f\le4`$ for the LD kinds (in the path 0, 1, 2, 3, 4 every vertex is in at most 4 pairs) and $`f\le7`$ for the IC kinds. For ERR:IC, for example, a vertex $`a_i`$ with a kept edge $`a_ib_i`$ is in forbidden pairs with $`b_i`$, two middle vertices next to it, two middle vertices next to $`b_i`$, $`a_{i-1}`$ and $`a_{i+1}`$. For DET:IC a middle vertex has at most 6 vertices at distance 1 or 2 and is in at most one special pair, and the other vertices have at most 6 and are in none. The distance of the two elements of a forbidden pair in $`\mathbb Z_s`$ is at most 9.

**The traces that we need.** Every special pair is the trace of one vertex outside $`S`$. Let $`P`$ be the number of special pairs and $`N=n-s-P`$. For a detector $`u`$ let $`g(u)`$ be $`d-\deg_H(u)`$, reduced by 1 if $`u`$ is in a special pair. We look for $`N`$ subsets of $`S`$, called *traces* from now on, with the following properties.

1. Every detector $`u`$ is in exactly $`g(u)`$ of them.
2. $`X`$ of them have 4 elements and the others 3, where $`X=\sum_ug(u)-3N`$.
3. Two of them have at most one common element.
4. None of them contains a forbidden pair.

The number $`X`$ is as follows.

| Kind | $`X`$ |
|---|---|
| DET:LD | $`\delta`$ if $`s`$ is even, $`\delta-2`$ if $`s`$ is odd |
| ERR:LD | $`\delta`$ |
| DET:IC | $`(e_0-e)/3`$ |
| ERR:IC | $`X_0+\frac25(e_0-e)`$ |

For DET:LD, for example, $`\sum g(u)`$ is $`s(d-1)`$ or $`s(d-1)-5`$, and $`N`$ is $`n-s`$ or $`n-s-1`$. For DET:IC we have $`\sum_u(d-\deg_H(u))=h(d-1)+h(d-3)+(h-e)(d-2)=(d-2)s`$, so $`X=(d-2)s-2P-3(n-s-P)=(d+1)s-3n+P`$, where $`P=(s-2e)/6`$ if $`s`$ is even and $`P=(s-2e-3)/6`$ if $`s`$ is odd. For ERR:IC the sum is $`(d-2)s-h`$. In all cases

$$0\le X\le d+3.\qquad(1)$$

This is clear for the LD kinds. For DET:IC we have $`e_0\le(6d+8)/2`$, and for ERR:IC $`X=(\delta-2e)/5\le(5d+6)/5`$.

**What the traces give.** Suppose that there are traces with the properties 1 to 4 and that $`N\ge d+9`$. We join each vertex outside $`S`$ to the detectors in its trace.

*The remaining edges.* A vertex outside $`S`$ with trace $`A`$ needs $`d-|A|`$ further edges, to vertices outside $`S`$. These numbers are between $`d-4`$ and $`d-2`$. Their sum is $`d(n-s)-(ds-2|E(H)|)`$, which is even. There are at least $`d+9`$ such vertices. By a theorem of Zverovich and Zverovich (Lemma 3 of AMR-2026-072, with a proof there), at least $`(\alpha+\beta+1)^2/(4\beta)`$ integers between $`\beta\ge1`$ and $`\alpha`$ with an even sum are the degrees of a simple graph. For $`\beta=d-4`$ and $`\alpha=d-2`$ this number is $`d-1+\frac9{4(d-4)}\lt d+9`$. So the edges exist, and we get a $`d`$-regular graph with $`n`$ vertices. These edges do not change any set $`B_v`$ or $`T_v`$.

*The conditions.* For a detector $`u`$ the set $`B_u`$ is the neighbourhood of $`u`$ in $`H`$, and $`T_u=B_u\cup\lbrace u\rbrace`$. Any two elements of $`T_u`$ have distance 1 or 2 in $`H`$. So a trace has at most one common element with $`T_u`$ by property 4. A special pair has at most one common element with $`T_u`$ too, since its elements have distance at least 3 in $`H`$. The traces and special pairs have pairwise at most one common element: for a trace and a special pair this is property 4, and special pairs are disjoint. All sets $`T_v`$ have the required sizes.

- *Two vertices outside $`S`$.* If one of the two sets is a trace, it has at least 2 elements that are not in the other. Two special pairs are disjoint. This suffices for the DET kinds. For the ERR kinds there are no special pairs, and the symmetric difference has at least 4 elements.
- *A detector $`u`$ and a vertex $`v`$ with trace $`A`$, $`|A|\ge3`$.* The set $`A`$ has at least 2 elements outside $`T_u`$, which suffices for the DET kinds. For the ERR kinds $`T_u`$ has at least 3 elements, so $`|A\triangle T_u|\ge4`$. For ERR:LD we need 2 elements of $`A\triangle B_u`$ other than $`u`$, and the elements of $`A\setminus T_u`$ suffice.
- *A detector $`u`$ and a special pair $`A`$, DET:LD.* If $`B_u`$ contains no element of $`A`$, then $`B_u\not\subseteq A`$. Otherwise $`u`$ is one of the vertices 1 and 3 of the path, and $`B_u`$ contains the vertex 2.
- *A detector $`u`$ and a special pair $`A`$, DET:IC.* If $`u`$ is a leaf, $`T_u`$ contains no middle vertex, so $`|A\setminus T_u|=2`$. Otherwise $`|T_u|\ge3`$ and $`|T_u\cap A|\le1`$, so $`|T_u\setminus A|\ge2`$.
- *Two detectors.* DET:LD: in $`P_2`$ and $`P_5`$ different vertices have different nonempty neighbourhoods. ERR:LD: in the cycle $`H`$ with more than 4 vertices $`(B_u\triangle B_v)\setminus\lbrace u,v\rbrace`$ is not empty for $`u\ne v`$. DET:IC: the set $`T_{c_i}`$ has 4 elements and at most 2 in common with every other set $`T_v`$; for a middle vertex $`T`$ has 3 elements and at most one in common with the sets of the leaves and the other middle vertices; the sets of the leaves are disjoint. ERR:IC: the sets of two middle vertices have 3 elements and at most one in common. In all other cases the two sets have at most 2 elements in common, both have at least 3 elements and one has 4. So the symmetric difference has at least 3 elements.

So $`S`$ is a set of the required kind. It remains to find the traces, and to show that the graph is connected.

## 3 Long distances: Langford sequences

Let $`t\ge1`$ and $`D\ge2`$. A *perfect Langford sequence* of order $`t`$ and defect $`D`$ is a partition of $`\lbrace1,\dots,2t\rbrace`$ into pairs $`(a_j,b_j)`$, $`D\le j\le D+t-1`$, with $`b_j-a_j=j`$. A *hooked* one is such a partition of $`\lbrace1,\dots,2t-1,2t+1\rbrace`$.

**Theorem 5** (Simpson [Si]). A perfect Langford sequence of order $`t`$ and defect $`D`$ exists if and only if $`t\ge2D-1`$ and, modulo 4, $`t\equiv0,1`$ if $`D`$ is odd and $`t\equiv0,3`$ if $`D`$ is even. A hooked one exists if and only if $`t(t-2D+1)+2\ge0`$ and, modulo 4, $`t\equiv2,3`$ if $`D`$ is odd and $`t\equiv1,2`$ if $`D`$ is even.

So for $`t\ge2D-1`$ there is always a sequence of one of the two types.

**Lemma 6.** Let $`t\ge2D-1`$ and $`s\gt2(D+3t)`$. Then there are $`ts`$ subsets of $`\mathbb Z_s`$ with 3 elements such that every element is in exactly $`3t`$ of them, two of them have at most one common element, and any two elements of one of them have distance at least $`D`$. If the vertices of a graph include $`\mathbb Z_s`$ and, for each of these sets, a vertex that is adjacent to its three elements, then $`\mathbb Z_s`$ is contained in one component.

*Proof.* For a Langford sequence let $`x_j=j`$, $`y_j=a_j+D+t-1`$ and $`z_j=b_j+D+t-1`$. Then $`x_j+y_j=z_j`$. The $`3t`$ numbers $`x_j,y_j,z_j`$ are different. They are the numbers from $`D`$ to $`D+3t-1`$ if the sequence is perfect, and the numbers from $`D`$ to $`D+3t`$ without $`D+3t-1`$ if it is hooked. All are less than $`s/2`$. Take the sets $`\lbrace i,i+x_j,i+z_j\rbrace`$ with $`i\in\mathbb Z_s`$. The distances of their elements are $`x_j`$, $`y_j`$ and $`z_j`$. Every pair of elements whose distance is one of the $`3t`$ numbers is in exactly one of the sets, since a number less than $`s/2`$ determines the direction. So no pair is in two sets. For the last statement, $`x_D=D`$ and $`x_{D+1}=D+1`$ occur, since $`t\ge2`$. So $`i`$ is connected with $`i+D`$ and with $`i+D+1`$ for every $`i`$, and hence $`i+D`$ with $`i+D+1`$. ∎

That Langford sequences give such triples is well known; see [BBG].

**The choice of the parameters.** In the regular part of $`H`$ the least value of $`g`$ is $`d-\ell`$ with $`\ell`$ as in the table. Let $`t=\lfloor(d-\ell-r_0)/3\rfloor`$.

| Kind | $`\ell`$ | $`r_0`$ | $`D`$ | $`m`$ | $`\mu`$ | $`f\le`$ |
|---|---|---|---|---|---|---|
| DET:LD | 1 | 3 | 138 | 123 | 3 | 4 |
| ERR:LD | 2 | 3 | 138 | 123 | 3 | 4 |
| DET:IC | 3 | 4 | 278 | 252 | 9 | 7 |
| ERR:IC | 3 | 4 | 239 | 210 | 15 | 7 |

The columns $`m`$ and $`\mu`$ are used in Section 4. In each row $`d_0=3(2D-1)+\ell+r_0`$ and $`C=2D-2\ell-2r_0+1`$. So $`t\ge2D-1`$, and from $`3t\le d-\ell-r_0`$ we get $`2(D+3t)\le2d+C-1\lt s`$. We take the $`ts`$ sets of Lemma 6 as traces. They contain no forbidden pair, since the elements of a forbidden pair have distance at most 9. The sum of $`g(u)-3t`$ over all detectors is $`3(N-ts)+X`$. By the bounds for this sum in Section 4 it is more than $`d+3\ge X`$, so $`N\gt ts\ge d+9`$.

## 4 Short distances: blocks

There remain $`N-ts`$ traces. Every detector $`u`$ must be in $`r(u)=g(u)-3t`$ of them. We choose them such that any two elements of one of them have distance less than $`D`$. Then they have at most one common element with each set of Lemma 6.

**The numbers $`r(u)`$.** Let $`r=d-\ell-3t\in\lbrace r_0,r_0+1,r_0+2\rbrace`$.

- DET:LD: $`r(u)=r`$, except that $`r(u)=r-1`$ for the five vertices of the path if $`s`$ is odd.
- ERR:LD: $`r(u)=r`$.
- DET:IC: $`r(l_i)=r+2`$ and $`r(c_i)=r`$. For the middle vertices $`r(u)=r`$, but $`r(u)=r+1`$ for the one that is in no special pair, if it exists.
- ERR:IC: $`r(a_i)=r(b_i)=r`$, and $`r(u)=r+1`$ for the middle vertices.

Let $`R`$ be $`r`$ for the LD kinds, $`r+2`$ for DET:IC and $`r+1`$ for ERR:IC. So $`r(u)\le R`$.

**The blocks.** We divide $`0,1,\dots,s-1`$ into $`b=\lfloor s/m\rfloor`$ intervals, the *blocks*. Each has $`m`$ elements at first. The remaining $`s-bm`$ elements are distributed as follows: the first block gets the remainder modulo $`\mu`$, and then units of $`\mu`$ elements are given to the blocks as evenly as possible. Since $`s\ge2d_0+C`$, we have $`b\ge15`$. So a block has at most

$$123+3\Bigl\lceil\tfrac{40}{15}\Bigr\rceil+2=134,\qquad252+9\Bigl\lceil\tfrac{27}{15}\Bigr\rceil+8=278,\qquad210+15\Bigl\lceil\tfrac{13}{15}\Bigr\rceil+14=239$$

elements for the LD kinds, DET:IC and ERR:IC, respectively. This is at most $`D`$, so two elements of a block have distance less than $`D`$. All irregular places (the path, the kept edges, the middle vertex that was set aside) are in the first block. For a block $`B`$ let $`r(B)=\sum_{u\in B}r(u)`$. For every block except the first one, $`r(B)`$ is divisible by 3: the length of $`B`$ is a multiple of $`\mu`$, and the sum of $`r(u)`$ over $`\mu`$ consecutive elements in the regular part is $`3r`$, $`9r+6`$ and $`15r+9`$ for the LD kinds, DET:IC and ERR:IC.

**The traces with 4 elements.** We choose integers $`X_B`$ with

$$X_B\equiv r(B)\pmod3,\qquad0\le4X_B\le r(B),\qquad\sum_BX_B=X.\qquad(2)$$

This is possible: the least choice is $`r(B)\bmod3`$, which is 0 for all blocks except the first. So the least sum is at most 2 and congruent to $`\sum r(u)`$ modulo 3. Since $`X=\sum r(u)-3(N-ts)`$ is also congruent to this and $`X\ge0`$, the least sum is at most $`X`$. The largest choice for $`B`$ is more than $`r(B)/4-3`$. So the largest sum is at least $`\frac14\sum r(u)-3b`$ with $`b\le s/m`$. We have

$$\sum_ur(u)\ge3s-5,\qquad\sum_ur(u)\ge\tfrac{14}3s,\qquad\sum_ur(u)\ge\tfrac{23}5s-\tfrac85$$

for the LD kinds, DET:IC and ERR:IC, since there are $`h\ge s/3`$ leaves and $`\frac32h-e=\frac35s-\frac25e`$ middle vertices, respectively. So the largest sum is at least $`0.72s-2`$, which is more than $`d+3\ge X`$, as $`s\gt2d`$. Every sum between the least and the largest in the same residue class modulo 3 occurs.

Let $`N_B=(r(B)-X_B)/3`$. By (2) this is an integer with $`3N_B\le r(B)\le4N_B`$, and $`\sum_BN_B=N-ts`$.

**Lemma 7.** Let $`B`$ be a finite set in which some pairs are forbidden, such that every element is in at most $`f`$ forbidden pairs. Let $`0\le r(u)\le R`$ be integers, and let $`N_B\ge R`$ with $`3N_B\le r(B)\le4N_B`$. If

$$r(B)\gt6R(1+3R+f),\qquad(3)$$

then there are $`N_B`$ subsets of $`B`$ with 3 or 4 elements such that every $`u`$ is in exactly $`r(u)`$ of them, two of them have at most one common element, and none contains a forbidden pair.

*Proof.* This is the argument of Lemma 2 of AMR-2026-072. List every $`u`$ exactly $`r(u)`$ times in a row and deal the list cyclically to $`N_B`$ sets. Since $`R\le N_B`$, no element comes twice into the same set, and the sizes are 3 and 4. For a pair of elements let $`\nu`$ be the number of sets that contain it, and let $`\Phi`$ be the sum of $`\max(\nu-1,0)`$ over all pairs and of $`\nu`$ over the forbidden pairs. We want $`\Phi=0`$. Let $`\Phi\gt0`$. Then some set $`A`$ contains a pair $`\lbrace x,y\rbrace`$ that is forbidden or is in another set too. We exchange $`x`$ in $`A`$ with an element $`z`$ of another set $`A'`$. This keeps all sizes and all $`r(u)`$. Call two elements *related* if they are equal, form a forbidden pair or are together in some set. Every element is related to at most $`L=1+3R+f`$ elements. We avoid the pairs $`(z,A')`$ with $`z\in A'`$ in which $`z`$ is related to an element of $`A\setminus\lbrace x\rbrace`$, at most $`3LR`$ pairs, or an element of $`A'\setminus\lbrace z\rbrace`$ is related to $`x`$, at most $`L\cdot R\cdot3`$ pairs. The first condition excludes $`z=x`$ and $`A'=A`$. By (3) there is a pair $`(z,A')`$ left. After the exchange the new pairs are in no other set and not forbidden, and the pair $`\lbrace x,y\rbrace`$ has been removed from $`A`$. So $`\Phi`$ decreases. After finitely many steps $`\Phi=0`$. ∎

**The inequality (3).** The first $`m`$ elements of a block contain enough elements with the larger values of $`r(u)`$:

- LD kinds: $`r(B)\ge123r-5`$.
- DET:IC: every group $`l_i,c_i,m_i`$ has at most 3 elements and starts with a leaf. A block other than the first consists of at least 84 consecutive triples of the regular pattern. The first block starts with $`l_0`$, so among its first 252 elements there are at least 84 leaves. So $`r(B)\ge252r+2\cdot84=84(3r+2)`$.
- ERR:IC: in the regular pattern 3 of 5 consecutive elements are middle vertices. In the first block at most 4 middle vertices are left out, and among its first 210 elements there are at least $`126-3`$ middle vertices. So $`r(B)\ge210r+123=42(5r+3)-3`$.

The differences between these bounds and the right side of (3) are

| Kind | $`r`$ | Lower bound for $`r(B)-6R(1+3R+f)`$ |
|---|---|---|
| LD kinds | 3, 4, 5 | 112, 79, 10 |
| DET:IC | 4, 5, 6 | 240, 210, 144 |
| ERR:IC | 4, 5, 6 | 273, 237, 165 |

So (3) holds. It implies $`N_B\ge r(B)/4\ge R`$. Lemma 7 gives $`N_B`$ traces in each block.

## 5 End of the proof of Theorem 1

The $`ts`$ sets of Lemma 6 and the $`N-ts`$ sets of Lemma 7 have the properties 1 to 4 of Section 2: every detector $`u`$ is in $`3t+r(u)=g(u)`$ of them; $`\sum X_B=X`$ of them have 4 elements; two sets from the same block have at most one common element by Lemma 7, two sets from different blocks are disjoint, and a set from a block and a set of Lemma 6 have no common pair, since the distances are less than $`D`$ and at least $`D`$, respectively; no set contains a forbidden pair. By Section 2 there is a $`d`$-regular graph with $`n`$ vertices in which $`S`$ is a set of the required kind with $`s=F(d,n)`$ elements. By Lemma 6 all detectors are in one component, and every other vertex is adjacent to a detector. So the graph is connected. ∎

## 6 A version without Simpson's theorem

A part of Theorem 5 has a short explicit proof. Bermond, Brouwer and Germa [BBG, Theorem 2] constructed perfect Langford sequences for all $`t\ge2D-1`$ with $`t\equiv2D-1\pmod4`$. With their sequences alone the proof above gives the following.

**Theorem 8.** Theorem 1 holds with the following constants, without the use of Theorem 5.

| Kind | $`d_0`$ | $`C`$ |
|---|---|---|
| DET:LD | 1153 | 375 |
| ERR:LD | 1154 | 373 |
| DET:IC | 1948 | 633 |
| ERR:IC | 1624 | 525 |

**Lemma 9** (Bermond, Brouwer, Germa [BBG]). Let $`D\ge2`$, $`t\ge2D-1`$ and $`t\equiv2D-1\pmod4`$. Then there is a perfect Langford sequence of order $`t`$ and defect $`D`$.

*Proof.* The sequence consists of ten rows of pairs $`(a-j,b+j)`$, $`0\le j\lt k`$, with $`a`$, $`b`$ and $`k`$ as follows. If $`k=0`$, the row is empty.

For even $`D`$ let $`t=4z+3`$, $`h=D/2`$ and $`c=z-h+1`$. For odd $`D`$ let $`t=4z+1`$, $`h=(D+1)/2`$ and $`c=z-h+1`$. In both cases $`c\ge0`$.

| Row | $`D`$ even: $`a`$ | $`b`$ | $`k`$ | $`D`$ odd: $`a`$ | $`b`$ | $`k`$ |
|---|---|---|---|---|---|---|
| 1 | $`2z+1`$ | $`2z+2h+2`$ | $`c`$ | $`2z`$ | $`2z+2h`$ | $`c`$ |
| 2 | $`z+h-1`$ | $`3z+h+3`$ | $`c`$ | $`z+h-2`$ | $`3z+h+1`$ | $`c`$ |
| 3 | $`2h-2`$ | $`4z+4`$ | $`h-1`$ | $`2h-3`$ | $`4z+2`$ | $`h-1`$ |
| 4 | $`2z+h+1`$ | $`4z+h+3`$ | 1 | $`2z+h`$ | $`4z+h+1`$ | 1 |
| 5 | $`h-1`$ | $`4z+h+4`$ | $`h-1`$ | $`h-2`$ | $`4z+h+2`$ | $`h-2`$ |
| 6 | $`z+h`$ | $`5z+h+4`$ | 1 | $`z+h-1`$ | $`5z+h+1`$ | 1 |
| 7 | $`2z+2h+1`$ | $`6z+6`$ | $`h`$ | $`2z+2h-1`$ | $`6z+3`$ | $`h-1`$ |
| 8 | $`2z+h`$ | $`6z+h+6`$ | $`h-1`$ | $`2z+h-1`$ | $`6z+h+2`$ | $`h-1`$ |
| 9 | $`6z+5`$ | $`6z+2h+5`$ | $`c`$ | $`6z+2`$ | $`6z+2h+1`$ | $`c`$ |
| 10 | $`5z+h+3`$ | $`7z+h+6`$ | $`c`$ | $`5z+h`$ | $`7z+h+2`$ | $`c`$ |

The numbers $`a-j`$ of a row form an interval, and so do the numbers $`b+j`$. Write $`a_i`$ and $`b_i`$ for the intervals of row $`i`$. In the order

$$a_5,a_3,a_2,a_6,a_1,a_8,a_4,a_7,b_1,b_2,b_3,b_4,b_5,a_{10},b_6,a_9,b_7,b_8,b_9,b_{10}$$

each interval begins directly after the end of the preceding one, the first begins with 1 and the last ends with $`2t`$. For even $`D`$ the last elements of the intervals are

$$h-1,\ 2h-2,\ z+h-1,\ z+h,\ 2z+1,\ 2z+h,\ 2z+h+1,\ 2z+2h+1,\ 3z+h+2,\ 4z+3,$$
$$4z+h+2,\ 4z+h+3,\ 4z+2h+2,\ 5z+h+3,\ 5z+h+4,\ 6z+5,\ 6z+h+5,\ 6z+2h+4,\ 7z+h+5,\ 8z+6,$$

and for odd $`D`$

$$h-2,\ 2h-3,\ z+h-2,\ z+h-1,\ 2z,\ 2z+h-1,\ 2z+h,\ 2z+2h-1,\ 3z+h,\ 4z+1,$$
$$4z+h,\ 4z+h+1,\ 4z+2h-1,\ 5z+h,\ 5z+h+1,\ 6z+2,\ 6z+h+1,\ 6z+2h,\ 7z+h+1,\ 8z+2.$$

The differences $`b-a`$ increase by 2 in each row. For even $`D`$ the rows 9, 4, 2, 3, 6, 8 give in this order all even numbers from $`2h=D`$ to $`4z+2h+2=D+t-1`$, and the rows 1, 10, 7, 5 all odd numbers between them. For odd $`D`$ the rows 9, 4, 2, 3, 8 give all odd numbers from $`2h-1=D`$ to $`4z+2h-1=D+t-1`$, and the rows 1, 10, 7, 6, 5 all even numbers between them. ∎

*Proof of Theorem 8.* We change the following in Sections 3 and 4. Let $`D_0`$, $`m`$ be as in the table; $`\ell`$, $`r_0`$, $`\mu`$ and $`f`$ are as before.

| Kind | $`D_0`$ | $`m`$ | Largest block |
|---|---|---|---|
| LD kinds | 191 | 177 | $`177+3\lceil58/15\rceil+2=191`$ |
| DET:IC | 323 | 288 | $`288+9\lceil31/15\rceil+8=323`$ |
| ERR:IC | 269 | 240 | $`240+15\lceil15/15\rceil+14=269`$ |

Let $`t`$ be the largest odd integer with $`3t\le d-\ell-r_0`$, and let $`D\in\lbrace D_0,D_0+1\rbrace`$ with $`t\equiv2D-1\pmod4`$. In each row $`d_0=3(2D_0+1)+\ell+r_0`$, so $`t\ge2D_0+1\ge2D-1`$, and Lemma 9 gives a perfect sequence. All numbers in the proof of Lemma 6 are at most $`D+3t-1`$, and $`2(D+3t-1)\le2D_0+2(d-\ell-r_0)=2d+C-1\lt s`$. For a perfect sequence the proof of Lemma 6 needs only this. Again $`\lfloor s/m\rfloor\ge15`$, and the blocks have at most $`D_0\le D`$ elements.

Now $`r=d-\ell-3t\in\lbrace r_0,\dots,r_0+5\rbrace`$. The lower bounds for $`r(B)`$ become $`177r-5`$, $`96(3r+2)`$ and $`48(5r+3)-3`$. The differences to the right side of (3) are at least

| Kind | $`r`$ | Lower bound for $`r(B)-6R(1+3R+f)`$ |
|---|---|---|
| LD kinds | 3 to 8 | 274, 295, 280, 229, 142, 19 |
| DET:IC | 4 to 9 | 408, 414, 384, 318, 216, 78 |
| ERR:IC | 4 to 9 | 411, 405, 363, 285, 171, 21 |

The bounds for the sums of the $`X_B`$ hold as before, since $`m`$ is larger and $`r\ge r_0`$. Everything else is unchanged. ∎

## 7 Cycles

We write a subset $`S`$ of the vertices of $`C_n`$ as a cyclic word with the letters 1 (in $`S`$) and 0. A *0-run* and a *1-run* are maximal blocks of equal letters.

**Lemma 10.** Let $`n\ge5`$ and $`S\ne\emptyset`$.

- LD: $`S`$ is a code if and only if neither 000 nor 00100 occurs in the word.
- RED:LD: if and only if every 0-run has length 1 and every 1-run has length at least 2, or $`S`$ is everything.
- DET:LD: if and only if every 0-run has length 1 and every 1-run has length at least 4, or $`S`$ is everything.
- ERR:LD and RED:IC: if and only if $`S`$ is everything.
- DET:IC and ERR:IC: there is no code, for any $`n\ge3`$.

*Proof.* Let the vertices be $`0,\dots,n-1`$ modulo $`n`$.

*LD.* $`B_v\ne\emptyset`$ for all $`v\notin S`$ means that 000 does not occur. If both neighbours of $`v\notin S`$ are in $`S`$, no other vertex has the same set $`B_v`$, since $`n\ne4`$. If $`B_u=B_v=\lbrace x\rbrace`$ for $`u\ne v`$ outside $`S`$, then $`u,v`$ are $`x-1,x+1`$ and the vertices $`x-2`$ and $`x+2`$ are not in $`S`$, so 00100 occurs. The converse is clear.

*RED:LD.* $`|T_v|\ge2`$ for all $`v`$ means that both neighbours of a vertex outside $`S`$ are in $`S`$ and that every vertex in $`S`$ has a neighbour in $`S`$. This is the condition about the runs. We show that the other conditions follow. Two vertices $`u,v`$ outside $`S`$ have different sets with 2 elements. Let $`u\in S`$ and $`v\notin S`$, and suppose that $`B_u\triangle B_v\subseteq\lbrace u\rbrace`$. Then $`\lbrace v-1,v+1\rbrace\subseteq B_u\cup\lbrace u\rbrace`$. If $`u`$ is not one of $`v-1,v+1`$, then $`u`$ and $`v`$ have two common neighbours and $`n=4`$. Otherwise $`v-1`$ and $`v+1`$ are adjacent and $`n=3`$.

*DET:LD.* Again the condition for $`|T_v|`$ means that the 0-runs have length 1 and the 1-runs length at least 2. Then for vertices $`u\ne v`$ outside $`S`$ the sets $`B_u`$ and $`B_v`$ have 2 elements and are disjoint. Let $`u\in S`$ and $`v\notin S`$. Since $`B_u\ne\emptyset`$ and $`|B_v|=2`$, the condition is $`B_u\not\subseteq B_v`$. It can fail only if $`u`$ has a neighbour in $`B_v`$. For $`u=v+1`$ the set $`B_u`$ contains $`v+2`$, which is not in $`B_v`$. For $`u=v+2`$ the set $`B_u`$ contains $`v+1`$, and the condition holds if and only if $`v+3\in S`$. The same is true on the other side. So the condition is that no 1-run has length 2. Two vertices $`u,w`$ in $`S`$ with $`B_u=B_w`$ have a common neighbour in $`S`$ and no other neighbour in $`S`$, since $`n\ne4`$. So this occurs if and only if some 1-run has length 3. If $`S`$ is everything, all conditions hold for $`n\ge5`$.

*The other kinds.* For ERR:LD, $`|T_v|\ge3`$ forces $`S`$ to be everything, and this is a code for $`n\ge5`$. The sets $`T_i\setminus T_{i+1}`$ and $`T_{i+1}\setminus T_i`$ are contained in $`\lbrace i-1\rbrace`$ and $`\lbrace i+2\rbrace`$. For RED:IC both $`i-1`$ and $`i+2`$ must be in $`S`$ for all $`i`$, and if $`S`$ is everything it is a code. For DET:IC and ERR:IC the condition cannot hold. ∎

For $`n=3`$ and $`n=4`$ the codes are, up to symmetry: 110, 111, 1100, 1110, 1111 for LD; 111, 1111 for RED:LD; 111 for DET:LD; 1111 for RED:IC; none for ERR:LD.

*Proof of Theorem 3.* Write the two cycles as cyclic words and cut each of them at one place, that is, remove one edge. This gives words $`w_a`$ and $`w_b`$, where the places can be chosen. The cyclic word $`w_aw_b`$ belongs to a cycle that arises from the two by adding two edges. It has length $`a+b\ge6`$, so Lemma 10 applies.

*One of the sets is everything.* If both are, so is their union, and this is a code. Otherwise the kind is LD, RED:LD or DET:LD, and we insert the word $`1\dots1`$ next to a 1-run of the other word. This only makes a 1-run longer.

*RED:LD and DET:LD.* Cut both words directly before a 1-run. Then the runs of $`w_aw_b`$ are the runs of the two words.

*LD.* The cuts below do not change the 0-runs. So 000 does not occur, and we must avoid 00100. Call a 1-run *long* if its length is at least 2.

- If both words have a long 1-run, cut both inside such runs. The two 1-runs at the new places are long.
- Suppose that $`w_a`$ has no long 1-run and $`w_b`$ has one. Not all 0-runs of $`w_a`$ have length 2: for $`a\ge5`$ this follows from Lemma 10, and for $`a=3,4`$ all codes have a long 1-run. So there is a 0-run of length 1. Cut $`w_a`$ directly before this 0-run and $`w_b`$ inside a long 1-run. At the place where $`w_b`$ ends and $`w_a`$ begins, the 1-run is followed by a 0-run of length 1. At the other place the last 1 of $`w_a`$ and the first 1 of $`w_b`$ form a long 1-run.
- If neither word has a long 1-run, both have a 0-run of length 1 for the same reason. Cut both directly after such a run. At both new places the 1-run follows a 0-run of length 1.

In each case all other 1-runs have the same neighbours as before. So 00100 does not occur.

*The minimum.* A code on a 2-regular graph is a code on each of its cycles. By repeated application of the first part there is a code of the same size on $`C_n`$. ∎

*Proof of Theorem 4 (a).* The values for $`n\le5`$ follow from the list above and Lemma 10, and for ID by inspection. Let $`n\ge5`$.

*LD.* Let $`z_1`$ and $`z_2`$ be the numbers of vertices outside $`S`$ with one and with two neighbours in $`S`$. The sets $`B_v`$ with one element are different, so $`z_1\le s`$. Counting edges gives $`z_1+2z_2\le2s`$. So $`2(n-s)=2z_1+2z_2\le3s`$, and $`s\ge2n/5`$. For $`n=5k+i`$ the word $`(00101)^k`$ followed by the empty word, 1, 01, 011 or 0101 for $`i=0,1,2,3,4`$ contains neither 000 nor 00100 and has $`\lceil2n/5\rceil`$ ones.

*RED:LD and DET:LD.* By Lemma 10 there are at most $`\lfloor n/3\rfloor`$ and $`\lfloor n/5\rfloor`$ zeros, and these numbers are attained.

*ERR:LD, RED:IC, DET:IC, ERR:IC.* This is Lemma 10 and the list above.

*ID.* Let $`n\ge6`$. The sets $`T_i`$ and $`T_{i+1}`$ are different if and only if $`i-1`$ or $`i+2`$ is in $`S`$. If this holds for all $`i`$, then $`T_i\ne T_{i+2}`$ too, since $`i-1`$ or $`i+2`$ is in $`S`$ and is in exactly one of these two sets. The sets of vertices at distance at least 3 are disjoint. So $`S`$ is a code if and only if 000 does not occur and no two zeros have distance 3. The second condition gives $`s\ge n/2`$. For even $`n`$ the word $`0101\dots`$ attains this. Let $`n`$ be odd. We show that there are at most $`(n-3)/2`$ zeros. Join any two vertices at distance 3. If 3 divides $`n`$, this gives three odd cycles with $`n/3`$ vertices, and at most $`3(n/3-1)/2=(n-3)/2`$ of the vertices are pairwise not joined. Otherwise it gives one odd cycle. If there were $`(n-1)/2`$ zeros, they would be, after a rotation, the vertices $`0,6,12,\dots,6(k-1)`$ modulo $`n`$, where $`n=2k+1`$. If $`n=6i+1`$, this set contains 0, $`6i\equiv-1`$ and $`12i\equiv-2`$. If $`n=6i-1`$ with $`i\ge2`$, it contains 0, $`6i\equiv1`$ and $`12i\equiv2`$. In both cases 000 occurs, a contradiction. So $`s\ge(n+3)/2`$. The word $`1(01)^{(n-3)/2}11`$ attains this: all differences between the positions of two zeros are even and at most $`n-5`$, so none of them is 3 or $`n-3`$. ∎

*Proof of Theorem 4 (b).* A cycle in a 2-regular graph with an identifying code has at least 4 vertices, and by (a) its code contains at least half of its vertices. So the minimum over all 2-regular graphs is at least $`n/2`$, and for even $`n\ge6`$ it is $`m(n)`$. For odd $`n\ge11`$ the graph $`C_5\cup C_{n-5}`$ has a code with $`3+(n-5)/2=(n+1)/2`$ elements, which is less than $`(n+3)/2`$ and is the least integer $`\ge n/2`$. For $`n=4,5,7`$ there is no 2-regular graph with several cycles of length at least 4, and for $`n=9`$ there is only $`C_4\cup C_5`$, where 6 elements are needed, as on $`C_9`$. ∎

## 8 Computations

None of the computations is used in the proofs. The programs use only the standard library of Python 3.

- `conditions.py` evaluates the numerical conditions of Sections 2 to 6 from the graphs $`H`$ themselves: the size of the blocks, the divisibility, (1), (2) and (3), the number $`f`$ and the distances of forbidden pairs. It does this for both sets of constants, for 12 consecutive degrees from $`d_0`$ on, and for many $`s`$ from $`2d+C`$ on. There were 8616 cases for Theorem 1 and 11520 for Theorem 8, without a failure. It also compares the conditions of Theorem 5 with complete searches for $`2\le D\le5`$ and $`t\le2D+4`$; the cases that parity excludes are not searched.
- `bbg.py` checks the sequences of Lemma 9 for 6069 pairs $`(D,t)`$ with $`D\le120`$ and for 1575 pairs with the values of $`D`$ that occur in Section 6.
- `traces.py main` and `traces.py alternative` carry out the construction for 28 cases each, 7 for each kind, with $`d\ge d_0`$ and $`s\ge2d+C`$, and check the properties 1 to 4 of Section 2. They use the sequences of Lemma 9 also for the constants of Theorem 1. So for Theorem 1 only degrees are tested for which $`t\equiv2D-1\pmod4`$, namely $`d_0`$, $`d_0+1`$, $`d_0+2`$ and $`d_0+12`$; other perfect sequences and hooked sequences are not constructed. The edges outside $`S`$ are not constructed, and the definitions of the codes are not evaluated for these large graphs.
- `traces.py small` runs through 33 cases with $`145\le d\le268`$ and checks the definitions of the codes and connectedness. Here the blocks are shorter than the proof requires, and simulated annealing is used in place of the exchanges of Lemma 7. So these cases test Section 2 and Lemma 6, and not Lemma 7. The edges outside $`S`$ are not constructed; their existence is checked with the inequalities of Erdős and Gallai.
- `cycles.py` computes $`m(n)`$ in another way. A code on $`C_n`$, $`n\ge7`$, is a closed walk of length $`n`$ in a graph with 16 vertices, whose states are 4 consecutive letters. Let $`A`$ be its matrix over the semiring $`(\min,+)`$. The program finds numbers with $`A^{n_1+\pi}=A^{n_1}+\kappa`$, as an equation of matrices. This implies $`A^{n+\pi}=A^n+\kappa`$ for all $`n\ge n_1`$, so the values for all $`n\ge7`$ follow from finitely many. With the exhaustive search for $`n\le14`$ this is a second, computer-assisted proof of Theorem 4 (a). The numbers $`(n_1,\pi,\kappa)`$ are $`(13,2,1)`$ for ID, $`(6,5,2)`$ for LD, $`(6,3,2)`$ for RED:LD, $`(8,5,4)`$ for DET:LD, $`(2,1,1)`$ for ERR:LD and $`(3,1,1)`$ for RED:IC. For DET:IC and ERR:IC the graph has no edges.
- `merge2.py` checks Lemma 10 on all subsets for $`n\le13`$, the formulas and the minimum over unions of cycles for $`n\le60`$, the words for LD and ID in the proof of Theorem 4 for $`n\le80`$, and the exchange of Theorem 3 for all pairs of codes, up to symmetry, on cycles with $`3\le a\le b\le9`$: 2182 pairs for LD, 213 for RED:LD, 71 for DET:LD, 21 for RED:IC and 15 for ERR:LD. For ID 5 of 468 pairs cannot be joined by one exchange.

*Controls.* In each of the 56 large cases two elements of two traces are exchanged such that all sizes and all numbers $`g(u)`$ stay and one pair is repeated; this is always detected. In 8 of the cases a forbidden pair, a wrong size, a wrong number of traces and a wrong $`g(u)`$ are also tested, each with the expected result. In the 33 small cases the definitions fail after the last detector is removed.

The reviewer repeated the computations of the working notes. It checked four constructions with $`s\ge2d+C`$ for the constants of Theorem 1, made with our program, with a separately written checker. With separately written programs it checked the numerical conditions for 25488 cases, the sequences of Lemma 9 in 13645 checks with some overlap, the matrix equations, and the exchanges of Theorem 3 (ANS-685, ANS-686). The programs `conditions.py` and `traces.py` were rewritten after these two reviews.

The third review (ANS-690) examined the rewritten programs and our output, but it could not run them: a setting that lowers the priority of the process was refused in its environment. So neither the 56 large constructions nor the 33 small cases nor `run_checks.sh` as a whole have been repeated by the reviewer. With separately written programs it checked the parameters and the numerical conditions of the 56 large cases, but not their traces; the definitions of the eight kinds and Lemma 10 on all subsets for $`3\le n\le11`$; the cuts in the proof of Theorem 3 for $`3\le a\le b\le8`$; the words for LD and ID for $`n\le200`$; and the matrix equations.

## 9 Earlier work and searches

**This series.** The function $`F`$, the lower bounds, the graphs $`H`$ and the exchange argument are from AMR-2026-058 and AMR-2026-072. There the statement $`n_0(d)=\frac23d^2+O(d)`$ is proved with a theorem of Glock, Kühn, Lo and Osthus on decompositions of graphs into triangles [GKLO]. Section 3 replaces this theorem. The question about $`d=2`$ is from AMR-2026-075.

**Langford sequences.** We have not read the original text of Simpson's paper [Si]. In the review ANS-685 the statement of Theorem 5, including the conditions for hooked sequences, was compared with Theorems 1 and 2 in the text of the paper; the review ANS-686 was made without access to it. We compared it with later papers: Theorem 4 of [EG] and Theorem 2.4 of [ADS] state the same conditions, and Theorem 2 of [No] states them for perfect sequences. Theorems 2.5 and 2.6 of [SS2] print other residues of $`t`$ modulo 4 for even $`D`$. This must be a misprint: the sum of all $`a_j+b_j`$ and all $`b_j-a_j`$ is even, which for a perfect sequence and even $`D`$ gives $`t\equiv0,3\pmod4`$; this is part of Proposition 1 of [BBG]. Lemma 9 is from the report [BBG], which we have read; a contribution to a conference with the same title in French appeared in 1978. The step from Langford sequences to the triples in Lemma 6 is in the introduction of [BBG].

**Cycles.** The values of $`m(n)`$ for ID and LD are known. According to the introduction of Chen, Lu and Miao [CLM], those for ID and even $`n`$ are due to Bertrand, Charon, Hudry and Lobstein [BCHL], those for ID and odd $`n`$ to Gravier, Moncel and Semri [GMS], and those for LD to Slater [Sl0]. Theorems 3 and 5 of [CLM] contain the values for ID and odd $`n`$ as a special case, and the two conditions used in Section 7 (000 does not occur, and no two zeros have distance 3) are the case $`r=1`$ of Lemma 2 of [CLM]. The value for RED:LD is Proposition 1 of Jean and Seo [JS1]. Seo and Slater [SeSl, p. 803] state the values 7 and 6 for DET:LD and RED:LD on $`C_8`$, which agree with Theorem 4; according to the reviewer they are also in Proposition 5 of [Sl2]. We did not find the general formula for DET:LD in the sources that we could read; in [SeSl] we only searched the text for it. The full texts of [Sl1] and [JS4] were not available to us or to the reviewer; they may contain it.

**Searches.** On 2026-12-25 we searched arXiv, Crossref, DataCite (which covers Zenodo), the web, and issues and pull requests on GitHub. The reviewer made separate searches. We found neither an explicit range of $`n`$ as in Theorem 1, nor a use of Langford sequences for codes of these kinds, nor Theorem 3. We read only titles and abstracts of most of the results. This does not show that the results are new.

## 10 What is not shown

- *Small degrees.* For $`d\lt d_0`$ nothing is improved. The constants come mainly from (3), which is far from sharp: in the small cases of Section 8 much shorter blocks were sufficient.
- *The exact value of $`n_0(d)`$&#8203;* for the four kinds. For the LD kinds the lower bound of AMR-2026-072 and Corollary 2 differ by a linear term in $`d`$ with a coefficient between 91 and 92.
- *Every code for $`d=2`$ and ID.* We determine only the minimum, and not which pairs of codes can be joined.
- *A formal proof.* Nothing in this report has been checked in a proof assistant.

## 11 Provenance

- The choice of the problems, the use of Langford sequences and blocks, the proofs apart from the contributions credited below, the programs and this text: Claude.
- The check of Theorem 5 in the original paper, the general expressions for $`d_0`$ and $`C`$ in Section 3, the bounds for $`\sum r(u)`$ in Section 4, and in Section 7 the lower bound and the words for LD, the argument for ID and odd $`n`$, and the argument for $`n\le9`$ in Theorem 4 (b), which replace computations: Codex (ANS-685).
- The proof of connectedness in Lemma 6, which replaces a reference to AMR-2026-075, and the hint to the report [BBG]: Codex (ANS-686).
- Theorem 5: Simpson. Lemma 9 with its table, including the numbers of pairs: Bermond, Brouwer and Germa.

## References

- [ADS] A. H. Alkasasbeh, D. Dyer, N. Shalaby, Applying Skolem sequences to gracefully label new families of triangular windmills, arXiv:2006.16396.
- [BBG] J.-C. Bermond, A. E. Brouwer, A. Germa, Triple systems and associated differences, report ZN 67/76, Mathematical Centre, Amsterdam, 1976, <https://ir.cwi.nl/pub/6623>. See also: Systèmes de triplets et différences associées, in *Problèmes combinatoires et théorie des graphes* (Orsay 1976), Colloq. Internat. CNRS 260 (1978), 35–38; not seen by us.
- [BCHL] N. Bertrand, I. Charon, O. Hudry, A. Lobstein, Identifying and locating-dominating codes on chains and cycles, *European Journal of Combinatorics* 25 (2004), 969–987, <https://doi.org/10.1016/j.ejc.2003.12.013>. Not seen by us; cited after [CLM].
- [CLM] C. Chen, C. Lu, Z. Miao, Identifying codes and locating-dominating sets on paths and cycles, arXiv:0908.2750; *Discrete Applied Mathematics* 159 (2011), 1540–1547, <https://doi.org/10.1016/j.dam.2011.06.008>. We used the arXiv version.
- [EG] L. Meng, Trees of odd order with at most two vertices of degree two are edge-graceful, arXiv:2608.23881.
- [GKLO] S. Glock, D. Kühn, A. Lo, D. Osthus, The existence of designs via iterative absorption: hypergraph F-designs for arbitrary F, arXiv:1611.06827.
- [GMS] S. Gravier, J. Moncel, A. Semri, Identifying codes of cycles, *European Journal of Combinatorics* 27 (2006), 767–776, <https://doi.org/10.1016/j.ejc.2004.09.005>. Not seen by us; cited after [CLM].
- [JS1] D. C. Jean, S. J. Seo, On redundant locating-dominating sets, *Discrete Applied Mathematics* 329 (2023), 106–125, <https://doi.org/10.1016/j.dam.2023.01.023>, arXiv:2209.04500. We used the arXiv version.
- [JS4] D. C. Jean, S. J. Seo, Progress on fault-tolerant locating-dominating sets, *Discrete Mathematics, Algorithms and Applications* 15(2) (2023), 2250080, <https://doi.org/10.1142/S179383092250080X>. Full text not seen by us.
- [No] G. Nordh, Perfect Skolem sets, arXiv:math/0506155.
- [SeSl] S. J. Seo, P. J. Slater, Fault tolerant detectors for distinguishing sets in graphs, *Discussiones Mathematicae Graph Theory* 35 (2015), 797–818, <https://doi.org/10.7151/dmgt.1838>.
- [Si] J. E. Simpson, Langford sequences: perfect and hooked, *Discrete Mathematics* 44 (1983), 97–104, <https://doi.org/10.1016/0012-365X(83)90008-0>. Not seen by us; its Theorems 1 and 2 were checked by the reviewer (ANS-685).
- [Sl0] P. J. Slater, Dominating and reference sets in a graph, *Journal of Mathematical and Physical Sciences* 22 (1988), 445–455. Not seen by us; cited after [CLM], where the year is printed as 1998, and [JS1].
- [Sl1] P. J. Slater, Fault-tolerant locating-dominating sets, *Discrete Mathematics* 249 (2002), 179–189, <https://doi.org/10.1016/S0012-365X(01)00244-8>. Full text not seen by us; we have seen the abstract.
- [Sl2] P. J. Slater, A framework for faults in detectors within network monitoring systems, *WSEAS Transactions on Mathematics* (2013). Not seen by us; the reviewer examined parts of it.
- [SS2] N. Shalaby, D. Silvesan, The intersection spectrum of Skolem sequences and its applications to lambda fold cyclic triple systems, arXiv:1303.3421; *Discrete Mathematics* 312 (2012), 1985–1999, <https://doi.org/10.1016/j.disc.2012.03.018>. We used the arXiv version.
- AMR-2026-058: [The minimum size of fault-tolerant identifying codes in regular graphs with a given number of vertices](../fault-tolerant-identifying-codes-orders/paper.md).
- AMR-2026-072: [The minimum size of fault-tolerant locating-dominating sets in regular graphs](../fault-tolerant-locating-dominating-sets/paper.md).
- AMR-2026-075: [Codes in regular graphs can be moved to connected graphs](../connected-codes-regular-graphs/paper.md).

## Changes

- 2026-12-25 (version 1): first version.
