# Conjecture 9.1 for affine planes of even prime-power order

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report has the main result of [AMR-2026-183](../papers/triple-arrays-affine-planes/paper.md); it is not a review of it. One sentence of its Section 2.1, on how formula (1) arises from the map before it, is not correct; the formula is (see Section 7 of the paper). The "six-row table" of its first section has four rows and four columns; six is the number of orbit representatives. Codex withdrew both in [ANS-1011](ANS-1011-codex-review-triplearray-183.md). The programs it mentions are not included. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `200d4e82d5fa690d4a5f958330a0571246829262bb88c473a9f948481fe476ad`.

**PROVED.** Problems 8.7 and 8.10 have solutions for \(\mathrm{AG}(2,2^m)\) for every \(m\ge 2\). The construction is equivariant under \((x,y)\mapsto(\lambda x,\lambda^2y)\) for every nonzero \(\lambda\). It gives a \(((q+1)\times q^2,q(q+1))\)-triple array. Together with the odd-order theorem of Bagchi and Bagchi, this proves Conjecture 9.1 for every prime power \(q>2\).

For \(q\ge 8\), the construction starts with a permutation at each point whose finite directions already satisfy the line condition. A single exchange at each selected point repairs the vertical direction. On each nonhorizontal, nonvertical line, the exchanged points occur in pairs, with one possible three-cycle. This preserves the line condition. For \(q=4\), a six-row table gives the construction.

## 1. The two problems

The following transcriptions use the wording and numbering of Gordeev and Öhman, *Resolvable Triple Arrays*, arXiv:2512.08681v2, pp. 20–21. Mathematical typography and line breaks are normalized. [Source, §8.2–8.3](https://arxiv.org/pdf/2512.08681v2#page=20)

> **Problem 8.7.** For an affine plane of order \(q\) with point set \(P\), label the parallel classes of its lines as \(\mathcal L_1,\ldots,\mathcal L_{q+1}\). Find a way to assign a permutation \(\sigma_p\in S_{q+1}\) to each point \(p\in P\) such that:
>
> (a) \(\sigma_p\) is a derangement for any point \(p\in P\), that is, \(\sigma_p(i)\ne i\) for all \(i\);
>
> (b) for any pair of distinct points \(p,u\in P\), if the unique line through \(p\) and \(u\) belongs to the parallel class \(\mathcal L_i\), then \(\sigma_p(i)\ne\sigma_u(i)\).

> **Problem 8.10.** For an affine plane of order \(q\) with points \(p_1,\ldots,p_{q^2}\), label the parallel classes of its lines as \(\mathcal L_1,\ldots,\mathcal L_{q+1}\), and denote by \(L_i(j)\) the unique line such that \(p_j\in L_i(j)\in\mathcal L_i\). Define a \((q+1)\)-graph \(H=(V,E)\) as follows: let
> \[
> V:=\{v_{ij}:1\le i\le q+1,\ 1\le j\le q^2\}\cup\{w_i:1\le i\le q+1\},
> \]
> for each point \(p_j\) add to \(E\) the edge \(e(p_j):=\{v_{ij}:1\le i\le q+1\}\), for each line \(l\in\mathcal L_i\) add to \(E\) the edge \(e(l):=\{v_{ij}:l=L_i(j)\}\cup\{w_i\}\), and, finally, add to \(E\) one more edge \(e_0:=\{w_i:1\le i\le q+1\}\).
>
> Find a partition of \(V\) into \(q+1\) parts \(V_1,V_2,\ldots,V_{q+1}\) such that any edge meets each \(V_i\) in exactly one vertex.

**Restatement.** Write \(D\) for the set of directions. Problem 8.7 asks for a permutation of \(D\) at every point, with no fixed direction, such that on each line of direction \(i\) the values at \(i\) run through \(D\setminus\{i\}\) exactly once. Problem 8.10 asks for a coloring of the point-direction incidences and the extra vertices \(w_i\) in which every edge contains every color exactly once. Giving \(w_i\) color \(i\) identifies the two formulations.

## 2. PROVED — Construction for \(q=2^m\ge 8\)

Let \(F=\mathbb F_q\) and \(D=F\cup\{\infty\}\). Direction \(i\in F\) has lines \(y=ix+b\), and direction \(\infty\) has lines \(x=b\). All field operations below are in characteristic two.

Choose
\[
a\in F\setminus\{0,1\},\qquad d=a^2+a+1\ne0,
\qquad c=1+a^{-1}.
\]
There are at most four excluded elements, so such an \(a\) exists. In particular, \(c\ne0,1\).

### 2.1. Initial permutations

At \((x,y)\), start with \(\tau_x(\infty)=x\). For \(i\in F\), use the following cases in the indicated order:
\[
\tau_x(i)=
\begin{cases}
\infty & i=x,\\
(a+1)i & x=0,\ i\ne0,\\
cx & x\ne0,\ i=0,\\
0 & i\ne0,\ x=ai,\\
x+i & \text{otherwise}.
\end{cases}
\tag{1}
\]

For \(x=0\), the two labels \(0,\infty\) are exchanged and the remaining labels are multiplied by \(a+1\). This is a derangement.

For \(x\ne0\), start with \(i\mapsto x+i\) on \(F\), replace its output at \(i=x\) by \(\infty\), and give \(\infty\) the output \(x\). Then interchange the outputs at \(0\) and \(x/a\). These outputs were \(x\) and \(cx\). The result is (1), and neither changed position is fixed. Thus every \(\tau_x\) is a derangement.

### 2.2. The exchange rule

At \(p=(x,y)\), mark a finite direction \(i\) by the following table. A blank case means that nothing is marked.

| Condition | Marked direction |
|---|---|
| \(x=0,\ y\ne0\) | \(\sqrt{y/d}\) |
| \(x\ne0,\ y=0\) | \(0\) |
| \(x\ne0,\ y\notin\{0,x^2\}\) | \(x+\sqrt y\) |
| \((x,y)=(0,0)\) or \(x\ne0,\ y=x^2\) | None |

Square roots are unique because squaring is a field automorphism. If \(i\) is marked, interchange the outputs of \(\tau_x\) at \(i\) and \(\infty\). The resulting permutation is \(\sigma_p\).

Every marked \(i\) differs from \(x\). Consequently its new output \(x\) differs from \(i\), and its former output is finite. The exchange preserves the derangement property.

### 2.3. Vertical lines

Fix \(x\ne0\). As \(y\) ranges over \(F\), the point with \(y=x^2\) has no mark, \(y=0\) marks \(0\), and the remaining points mark each member of \(F\setminus\{0,x\}\) once. Hence the vertical outputs are
\[
\{x\}\cup\{\tau_x(i):i\in F\setminus\{x\}\}=F,
\]
each once.

For \(x=0\), the origin has no mark and the other points mark each nonzero direction once because \(d\ne0\). The vertical outputs are \(0\) and all \((a+1)i\) for \(i\ne0\), again each once.

### 2.4. Horizontal lines

Fix \(y=b\). At \(x=0\) the output at direction \(0\) is \(\infty\). For \(x\ne0\) it is \(x\) if \(b=0\) and \(cx\) otherwise. Thus the outputs are precisely \(D\setminus\{0\}\).

### 2.5. Lines of nonzero finite slope

Fix \(i\ne0\) and \(y=ix+b\). Before the exchanges, the map \(x\mapsto\tau_x(i)\) has the following form:
\[
\begin{array}{c|cccc}
x & i & 0 & (a+1)i & ai\\ \hline
\tau_x(i)&\infty &(a+1)i&ai&0 .
\end{array}
\tag{2}
\]
On the remaining \(x\)'s it is \(x\mapsto x+i\). Thus on \(F\setminus\{i\}\) it consists of the cycle
\[
0\longmapsto(a+1)i\longmapsto ai\longmapsto0
\]
and disjoint pairs \(\{x,x+i\}\). In particular, the initial line outputs are precisely \(D\setminus\{i\}\).

When direction \(i\) is marked, its output changes to \(x\). It therefore suffices to show that the marked \(x\)'s form a union of whole cycles of this permutation on \(F\setminus\{i\}\).

For \(x\ne0,i\), the mark is \(i\) exactly when \(y=x^2+i^2\), or equivalently
\[
b=x^2+ix+i^2.
\tag{3}
\]
The right side is invariant under \(x\mapsto x+i\). This takes care of every ordinary pair. At \(x=ai\) and \(x=(a+1)i\), the right side of (3) is \(di^2\). At \(x=0\), the special marking rule selects \(i\) exactly when \(b=di^2\). Thus all three members of (2)'s finite cycle are marked together or all three are unmarked. The point with \(x=i\) never marks \(i\).

The exchange replaces each selected cycle by the identity on its support. The set of outputs on the line is therefore preserved, with every output occurring once. This proves Problem 8.7 for \(q\ge8\). \(\square\)

### 2.6. Multiplicative symmetry

Let \(M_\lambda(i)=\lambda i\) on \(F\), with \(M_\lambda(\infty)=\infty\). For \(\lambda\ne0\), (1) gives \(\tau_{\lambda x}=M_\lambda\tau_xM_\lambda^{-1}\). Each marking rule scales the marked direction by \(\lambda\), since \(\sqrt{\lambda^2 y}=\lambda\sqrt y\). Hence
\[
\boxed{\ \sigma_{(\lambda x,\lambda^2y)}
=M_\lambda\,\sigma_{(x,y)}\,M_\lambda^{-1}\ }.
\]

## 3. PROVED — The case \(q=4\)

Use \(F=\mathbb F_2[\omega]/(\omega^2+\omega+1)\), with \(2=\omega,\ 3=\omega+1,\ 4=\infty\) as labels. Both possible parameters \(a\ne0,1\) give \(d=0\), so the marking rule above is unavailable.

The following table encodes the supplied order-four witness. In each entry, the five digits are the images of \(0,1,2,3,4\), in that order.

| \(x\backslash y\) | \(0\) | \(1\) | \(2\) | \(3\) |
|---|---|---|---|---|
| \(0\) | `43120` | `43102` | `43021` | `40123` |
| \(1\) | `34102` | `24301` | `24013` | `24310` |
| \(2\) | `10423` | `32401` | `32410` | `30412` |
| \(3\) | `23041` | `12340` | `12043` | `10342` |

Each entry is a derangement. For a direct line check, read the \(i\)-th output along \(y=ix+b\) in order \(x=0,1,2,3\), and along \(x=b\) in order \(y=0,1,2,3\). The resulting words are

| \(i\backslash b\) | \(0\) | \(1\) | \(2\) | \(3\) |
|---|---|---|---|---|
| \(0\) | `4312` | `4231` | `4231` | `4231` |
| \(1\) | `3420` | `3402` | `3402` | `0423` |
| \(2\) | `1043` | `1340` | `0143` | `1340` |
| \(3\) | `2104` | `0124` | `2014` | `2014` |
| \(4\) | `0213` | `2130` | `3102` | `1032` |

Each word contains exactly the four labels other than its row label. This proves Problem 8.7 at order four. The table also satisfies the equivariance identity in §2.6, as can be checked using the generator \(\lambda=\omega\).

## 4. PROVED — Hypergraph partition and triple array

Identify the indices in the quoted problems with \(D\). For each \(s\in D\), take
\[
V_s=\{w_s\}\cup\{v_{ij}:\sigma_{p_j}(i)=s\}.
\]
A point edge sees every color once because \(\sigma_{p_j}\) is a permutation. A line edge of direction \(i\) sees every color except \(i\) on its incidence vertices and receives \(i\) at \(w_i\). The last edge sees every color once by construction. This proves Problem 8.10.

For the array, put the line \(L_i(j)\) in cell \((\sigma_{p_j}(i),j)\). The point permutations fill each column exactly once, and each column contains the distinct lines through its point. Each line of direction \(i\) occurs once in each row except \(i\), giving replication \(q\) and no row repetitions.

Two different rows share all lines outside their two excluded classes. Two different columns share the unique line through their points. A row and a column share all lines through the column point except the one in the row's excluded class. Thus
\[
(r,c,v)=(q+1,q^2,q(q+1)),\qquad
(\lambda_{RR},\lambda_{CC},\lambda_{RC})=(q(q-1),1,q).
\]

This proves the even prime-power case. For odd prime powers, Bagchi and Bagchi's Theorem 2.1 applies to the Desarguesian projective plane with an oval and gives the required ordering. Their §1 identifies the implication for the conjecture, numbered 54 in the journal version of Gordeev and Öhman. Together these results give Conjecture 9.1 for every prime power \(q>2\). [Bagchi and Bagchi, arXiv:2607.20275v3, §§1–2](https://arxiv.org/abs/2607.20275v3) · [Gordeev and Öhman, arXiv:2512.08681v2, §9](https://arxiv.org/pdf/2512.08681v2#page=22)

## 5. COMPUTED — Exhaustive checks and controls

Two programs, `verify.py` and `replay.py`, checked the construction. The first used polynomial multiplication and the supplied order-four witness. The second used exponent tables, reconstructed order four from six orbit representatives, and implemented the square-root rule directly. Both checked every point and line for every admissible \(a\) at the listed orders.

| \(q\) | Binary modulus, hex | Witnesses or parameters checked | Points per case | Lines per case | Failed lines in negative control |
|---:|---:|---:|---:|---:|---:|
| 4 | `0x07` | 1 | 16 | 20 | 2 |
| 8 | `0x0b` | 6 | 64 | 72 | 8 |
| 16 | `0x13` | 12 | 256 | 272 | 16 |
| 32 | `0x25` | 30 | 1,024 | 1,056 | 32 |
| 64 | `0x43` | 60 | 4,096 | 4,160 | 64 |

The first program also checked equivariance for every nonzero multiplier and every parameter. For one instance at each order it built the array, counted all replications, tested row and column simplicity, and checked all pairs for each of the three intersection conditions. Both programs exited successfully.

For the negative control at \(q\ge8\), I suppressed the exchanges at \(x=0\) for the first admissible parameter. The point permutations still pass, but the vertical line \(x=0\) and one line for each nonzero slope fail. At \(q=4\), I exchanged outputs at inputs \(0,1\) at the origin, preserving the derangement there. The two affected lines failed.

## 6. Prior-work check and limits

On 2026-12-26 JST, I checked the two specified preprints, including their problem statements and the odd-order result. Bagchi and Bagchi cite Gordeev and Öhman as reference [9] in v3 and explain the obstruction to their oval construction in even order. I also searched the web for the two titles together, both arXiv identifiers together, each title with citation terms, and combinations of *triple arrays*, *affine plane*, *even order*, *powers of 2*, *Agrawal*, and *Conjecture 54*. I found no additional paper in those results that I could verify as citing both sources and settling the even case. [Gordeev and Öhman](https://arxiv.org/abs/2512.08681v2) · [Bagchi and Bagchi](https://arxiv.org/abs/2607.20275v3) · [Bagchi and Bagchi, journal DOI](https://doi.org/10.1007/s10623-026-01985-w)

**Blocked.** DataCite record and reverse-reference requests for both arXiv DOIs were inaccessible through the web tool. The shell reported a DNS failure for `api.datacite.org`. DataCite-indexed web searches yielded no usable citation lists. The citing-paper check is therefore incomplete. [DataCite record for the first source](https://api.datacite.org/dois/10.48550/arXiv.2512.08681) · [DataCite record for the second source](https://api.datacite.org/dois/10.48550/arXiv.2607.20275)

## 7. CONJECTURE

No conjectural step is needed for the stated Galois-plane result. The construction uses field coordinates and makes no assertion about arbitrary non-Desarguesian affine planes.
