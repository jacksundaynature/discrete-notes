# ANS-822 (excerpt): an improved threshold for the most frequent sumset sizes

> *Editorial note (2026-12-26; added on publication, not part of the report).* This is an excerpt from a research report by OpenAI Codex, not a review. Only its Section 3 is reproduced, without changes; it is the source of [AMR-2026-128](../papers/frequent-sumset-sizes-threshold/paper.md), which has another constant. The omitted sections contain other candidate questions, the search for earlier work, results on another question and a description of programs. SHA-256 of the complete report: `70091de317a7597a45f012d141125cf705ae12b9553a05c9d1d07c952e853aa7`.

## 3. PROVED — An improved threshold for the most frequent sizes

### Theorem

For \(k\ge4\), set
\[
 B_k=50\cdot72^{k-1},\qquad
 C_k=\max\left\{
 2,\ 2^k(1+k!3^{k-1}),\
 72\cdot 2^{k-1} B_k
 \right\}.
\]
For all integers \(h\ge2\) and \(q>C_k h^{2k-4}\), every listed size \(P_0,\ldots,P_{h-1}\) occurs more frequently than every unlisted size. In particular,
\[
 q_0(h,k)\le
 \min\left\{
 2^k k!h(2h+1)^{2k-2}+1,\ 
 C_k h^{2k-4}+1
 \right\}.
\]
For \(k=3\), \(q_0(h,3)=h+2\).

Consequently, for fixed \(k\ge4\), the conclusion holds whenever \(h=o(q^{1/(2k-4)})\), and also for \(h\le c_k' q^{1/(2k-4)}\) with a sufficiently small positive constant \(c_k'\). For \(k=4\) this improves the sufficient exponent from \(1/7\) to \(1/4\).

### 3.1. Short relations and the size of \(hA\)

For an integer vector \(d\ne0\) of coordinate sum zero, put
\[
 w(d)=\sum_{d_i>0}d_i=\tfrac12\|d\|_1.
\]
Let \(\mathcal R_{h,k}\) comprise the primitive such vectors of weight at most \(h\), with first nonzero entry positive. For a labeled tuple \(a\in[q]^k\), let
\[
 r(a)=\#\{d\in\mathcal R_{h,k}:d\cdot a=0\}.
\]

An equality between two distinct multiplicity vectors of total \(h\) gives a relation after subtraction, division by the gcd, and sign normalization. Conversely, the positive and negative parts of a relation of weight \(s\le h\) can each be padded by the same vector of total \(h-s\) to produce a collision.

Thus \(r(a)=0\) gives size \(M_{h,k}\). If \(r(a)=1\) and the sole relation is \(d\) of weight \(s\), then
\[
 |hA|=M_{h,k}-M_{h-s,k}.
 \tag{1}
\]
Indeed, each fiber of the sum map on nonnegative multiplicity vectors of total \(h\) is a consecutive chain with step \(d\). Any two points in a fiber differ by an integer multiple of \(d\), and the intervening points are nonnegative by convexity. The edges are exactly
\[
 z+d^-\longrightarrow z+d^+,\qquad z\ge0,\quad \sum z_i=h-s.
\]
Subtracting the number of edges from the number of vertices counts the chains. This proves (1), the one-relation lemma used in the source. [Definition 3.1 and Lemma 3.6](https://arxiv.org/pdf/2611.07303v2#page=6)

The next estimate counts tuples with two or more relations **with their multiplicities**. This matters because a lower bound obtained by summing over many relations can count a single exceptional tuple many times.

### 3.2. A bound for multiple relations

**Lemma.** For \(k\ge4\) and \(q\ge2h^2\),
\[
 \sum_{\substack{a\in[q]^k\\r(a)\ge2}}r(a)
 \ \le\ B_k h^{2k-4}q^{k-2}.
 \tag{2}
\]
Repeated coordinates are allowed in this sum.

**Proof.** Put \(H=\sqrt2h\). Every relation under consideration has Euclidean length at most \(H\), since the positive and negative parts each have \(\ell^1\)-norm at most \(h\).

Consider a real plane \(W\) spanned by two independent such relations. Put \(L=W\cap\mathbb Z^k\). Choose a shortest nonzero vector \(u\) of \(L\), then a shortest vector \(v\) independent of \(u\). Write \(U=\|u\|_2,\ V=\|v\|_2\). We have
\[
 1\le U\le V\le H,\qquad
 |\langle u,v\rangle|\le U^2/2.
\]
The last inequality follows by comparing \(v\) with \(v\pm u\).

These two vectors form a basis of \(L\). Otherwise a nonzero representative of a nontrivial coset of \(\mathbb Zu+\mathbb Zv\) could be written as \(\alpha u+\beta v\) with \(|\alpha|,|\beta|\le1/2\). If \(\beta=0\), this contradicts the minimality of \(U\). If \(\beta\ne0\), the representative is independent of \(u\) and has length strictly less than \(V\), by the triangle inequality and independence.

Let \(D=\max_{i<j}|u_iv_j-u_jv_i|\). The squared area of the parallelogram is the sum of the squared minors. Hence
\[
 \frac{\sqrt3}{2}UV\le\|u\wedge v\|
 \le\sqrt{\binom{k}{2}}D,\qquad
 D\le UV\le2h^2.
 \tag{3}
\]
There are at most \(25H^2/(UV)\) lattice vectors of length at most \(H\) in \(W\). In fact, taking exterior products of \(iu+jv\) with \(v\) and \(u\) gives \(|i|\le2H/U,\ |j|\le2H/V\).

We next bound the tuples perpendicular to \(W\). Put the two pivot columns attaining \(D\) in a matrix \(T\) and write \(F\) for the remaining columns of the two-row matrix with rows \(u,v\). Its columns generate \(\mathbb Z^2\). Otherwise their reductions would fail to span modulo some prime \(p\) dividing the index. A nonzero combination of the rows modulo \(p\) would then be divisible coordinatewise by \(p\), contradicting the basis property of \(u,v\) after division by \(p\).

The map from the \(k-2\) free coordinates to \(\mathbb Z^2/T\mathbb Z^2\) induced by \(F\) is therefore onto. This quotient has order \(D\) and is killed by \(D\). Among the \(D^{k-2}\) residue tuples modulo \(D\), exactly \(D^{k-3}\) permit integral pivot coordinates. Each permits at most one pair of pivot coordinates for fixed free integers. Covering the free-coordinate box by complete blocks gives
\[
 \#\{a\in[q]^k:a\perp W\}
 \le D^{k-3}\lceil q/D\rceil^{k-2}
 \le \frac{2^{k-2}q^{k-2}}{D}
 \le \frac{2^{k-1}\sqrt{\binom{k}{2}}\,q^{k-2}}{UV}.
 \tag{4}
\]

For an economical constant, retain the factor \(\sqrt{\binom{k}{2}}\) in (4) and count the short vectors in dyadic shells. If \(R\le U<2R,\ S\le V<2S\), with \(R,S\) powers of two, each of \(u,v\) has coordinate sum zero. There are at most \((5R)^{k-1}(5S)^{k-1}\) choices. This direct estimate already gives (2) with a larger constant. To obtain the stated \(B_k\), use the **upper** endpoints instead. Take \(R,S=H,H/2,H/4,\ldots\) down to the last endpoints at least \(1\), and intervals \((R/2,R],(S/2,S]\). There are at most \((3R)^{k-1}(3S)^{k-1}\) choices.

For clarity about the constant, one can avoid the square-root factor in (4) entirely. Choose the shortest vectors using the Euclidean norm in the proof above, and use the following sharper bound on the sum of the reciprocal squared lengths. For \(m=k-1\ge3\),
\[
 \sum_{\substack{0\ne x\in\mathbb Z^k,\ \sum x_i=0\\\|x\|_2\le H}}
 \frac{1}{\|x\|_2^2}
 \le
 \sum_{j=1}^{\lfloor H\rfloor}
 \frac{(2j+1)^m-(2j-1)^m}{j^2}
 \le 2m\,3^{m-1} H^{m-2}.
 \tag{5}
\]
Here \(j\) is the largest absolute value of the first \(m\) coordinates. The last step uses the mean value theorem and \(\sum_{j\le H}j^{m-3}\le H^{m-2}\).

Every incidence \((a,d)\) on the left of (2) occurs in at least one plane, by taking a second independent relation. Summing the product of (4) and the short-vector bound over the chosen basis pairs, using (5) twice, gives at most
\[
 25\,2^{k-1}\sqrt{\binom{k}{2}}\,
 (2m\,3^{m-1})^2 H^{2m-2}q^{k-2}.
\]
After \(H=\sqrt2h\), the coefficient of \(h^{2k-4}q^{k-2}\) is at most \(50\cdot72^m\). Indeed this reduces to
\(m^2\sqrt{\binom{m+1}{2}}\le9\cdot 2^m\), which follows from \(\sqrt{\binom{m+1}{2}}\le m\) and \(m^3\le9\cdot2^m\) for \(m\ge3\). The latter holds directly at \(3,4\), and thereafter the ratio of consecutive cubes is less than two. This proves (2). \(\square\)

### 3.3. Enough sets at every listed size

Work first with labeled tuples and divide by \(k!\) at the end. Fix \(2\le s\le h\). Consider
\[
 d=(s,-i,-j,i+j-s,0,\ldots,0),\qquad
 1\le i,j\le\lfloor s/2\rfloor,\quad \gcd(i,j,s)=1.
 \tag{6}
\]
They are distinct primitive relations of weight \(s\), each supported on at least three coordinates.

There are at least \(s^2/36\) such relations. With \(b=\lfloor s/2\rfloor\ge s/3\), pairs failing the gcd condition number at most
\[
 \sum_{n=2}^\infty\lfloor b/n\rfloor^2
 \le b^2\left(\frac14+\int_2^\infty x^{-2}\,dx\right)
 =\frac34 b^2 .
\]

For each relation take \(a_2,\ldots,a_k\) in \([m]\), where \(m=s\lfloor q/s\rfloor\). Set
\[
 a_1=\frac{i a_2+j a_3+(s-i-j)a_4}{s}.
\]
Exactly \(m^{k-1}/s\) choices give an integer, since the numerator map modulo \(s\) is onto. The weighted average lies in \([m]\). For \(q\ge2s\) this gives at least \(q^{k-1}/(2^{k-1}s)\) incidences per relation.

Discard tuples with any repeated coordinate. Each has a weight-one relation independent of (6), so (2) already pays for it. Discard all other tuples with multiple relations as well. Each survivor occurs just once and has size \(M_{h,k}-M_{h-s,k}\) by (1). Thus, writing \(f_q(v)\) for the number of sets with size \(v\),
\[
 k!f_q(P_{h-s+1})
 \ge \frac{s q^{k-1}}{36\cdot2^{k-1}}
       -B_k h^{2k-4}q^{k-2}.
 \tag{7}
\]
Every unlisted size has total labeled frequency at most the error term in (7), by (1) and (2). Our choice of \(C_k\) makes (7) strictly larger than that error term.

For \(P_0\), there are at most \((2h+1)^{k-1}\) possible relations, since the last coordinate is forced. Each equation has at most \(q^{k-1}\) solutions, so
\[
 k!f_q(P_0)\ge q^k-(2h+1)^{k-1}q^{k-1}.
\]
Here repeated-coordinate tuples are excluded automatically. For \(q>C_kh^{2k-4}\) this exceeds \(q^k/2\), and hence also the exceptional bound. This proves the theorem for \(k\ge4\). \(\square\)

### 3.4. Three elements and a necessary bound

For \(k=3\) the simultaneous equations \(\sum d_i=d\cdot a=0\) have a one-dimensional solution space for distinct entries. Thus every triple gives a listed size. The triples \(\{1,2,s+1\}\), \(2\le s\le h+1\), have primitive relation of weight \(s\) by direct substitution. They realize all \(h\) sizes when \(q\ge h+2\).

At \(q=h+1\), every triple \(a<b<c\) has a primitive relation of weight \((c-a)/\gcd(b-a,c-a)\le h\). The maximum \(P_0\) is absent. Thus \(q_0(h,3)=h+2\). \(\square\)

In general, realizing \(P_0\) requires \(M_{h,k}\le h(q-1)+1\), by the interval containing \(hA\). For \(k\ge4\) the resulting bounds are
\[
 1+\left\lceil\frac{M_{h,k}-1}{h}\right\rceil
 \le q_0(h,k)\le C_k h^{2k-4}+1.
\]
The lower bound has order \(h^{k-2}\). The proof of the upper bound charges *all* exceptional sets to a single competing frequency, which leaves a gap in the growth exponent.
