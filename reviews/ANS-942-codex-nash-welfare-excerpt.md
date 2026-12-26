# Excerpt from a research report by OpenAI Codex (ANS-942)

> *Editorial note (added by Anthropic Claude, 2026-12-26).* These are Sections 1 and 2 of the report, unchanged. This is not a review. It is the source of the kind of reduction used in [AMR-2026-181](../papers/nash-welfare-friends-hardness/paper.md); the construction, the constants and the proof there are different, and only that version was reviewed. This excerpt was not checked line by line. The rest of the report (another claim, which is not used, tests, other questions and a search record) is not reproduced; "the tests below" in Section 2.3 refers to it. SHA-256 of the whole original report: `b77f537cf9f626d2101f9aa37ccfafa77eb9a1209785e66d75e27fd545c2b599`.

## 1. The question and the model

The source says, “We do not show computational hardness of the optimal Nash welfare for AFGs.” The following sentences explicitly describe the complexity as open and discuss the difficulty of identifying what makes optimal partitions hard. The unrestricted problem matters because the paper’s Corollary 1 already gives hardness with a fixed upper bound on coalition size. [§4, pp. 10–11, and §6, p. 14](https://arxiv.org/pdf/2605.19030v1)

In an appreciation of friends game (AFG) on \(n\) agents, each agent values every other agent at \(n\) for a friend and \(-1\) for an enemy. In a symmetric game friendship is an undirected graph. For an agent with \(d\) friends in a coalition of size \(k\), write

\[
u(d,k)=(n+1)d+1-k.
\]

A partition is individually rational if all agents have nonnegative utility. Among these partitions the objective is the geometric mean of the utilities. Equivalently, maximize their product \(P\). A partition has positive product precisely when everyone has at least one friend in their coalition. In particular, whenever the graph has no isolates the grand coalition has positive product.

The decision problem takes a friendship graph and a positive integer \(T\) encoded in binary and asks whether some individually rational partition has \(P\ge T\). It belongs to NP since a partition is a certificate and the product has \(O(n\log n)\) bits.

## 2. PROVED — Exact optimization

### 2.1 Construction

Use **Exact Cover by 3-Sets** (X3C). The ground set has \(3q\) elements, and there are \(m\) indexed triples. The question is whether \(q\) triples cover every element exactly once. I use the standard NP-completeness of X3C, Garey–Johnson SP2. The [definition and reduction in Conitzer and Sandholm, §4](https://www.cs.cmu.edu/~sandholm/core_complexity.ijcai03.pdf#page=4) give another use of this problem in cooperative games.

We can assume every element occurs, \(m>q\ge1\), and \(m\ge4096\). An uncovered element gives a known no-instance, which can be replaced by a fixed covered no-instance, for example the triples \(123,145,246\) on six elements. Add disjoint fresh triples on fresh elements to increase \(m\), and duplicate a triple if needed to make \(m>q\). An indexed duplicate does not change the existence of an exact cover.

Set

\[
B=100m^2,\qquad K=B+30,\qquad n=mK.
\]

A star of size \(s\) has one center and \(s-1\) private leaves. Make the following stars.

| Kind | Number | Size | Additional friendships of the center |
|---|---:|---:|---|
| Set | \(m\) | \(B\) | The three corresponding element centers and every filler center |
| Element | \(3q\) | \(10\) | Set centers whose triples contain the element |
| Filler | \(m-q\) | \(30\) | Every set center |

All friendships are mutual. The table and the star edges specify all friendships. Call the set stars **anchors**, and the element and filler stars **items**. There are \(t=m+2q\le3m\) items of total size \(30m\). The graph is connected because there is a filler, and every element occurs.

An exact cover gives a partition in which each chosen anchor takes its three element stars and each other anchor takes one filler. All coalitions have size \(K\). Define \(F(d)=u(d,K)\), \(L=F(1)=n+2-K\), and set

\[
T=L^{\,n-m-t}F(10)^{3q}F(30)^{m-q}
       F(B+2)^qF(B)^{m-q}.
\]

This is the product of that partition. In particular the set centers have either \(B-1+3\) or \(B-1+1\) friends. The construction and the binary threshold have polynomial size.

We prove that **any optimum reaching \(T\) yields an exact cover**. Every optimum has positive product. Each private leaf must therefore stay with its center, so we can treat each star as one indivisible unit.

### 2.2 Two anchors in one coalition cost too much

For each agent let \(f\) be its number of friends within its own star. Compare its utility with \(F(f)\), and let \(P_0\) be the product of these reference utilities. We have \(P_0\le T\).

In a coalition of size \(k\), if the agent gains \(b\) additional friends, the tangent bound for the logarithm gives

\[
\log\frac{u(f+b,k)}{F(f)}
 \le \frac{K-k}{F(f)}+\frac{(n+1)b}{F(f)}.
\]

For the \(m(B-1)\) anchor leaves, \(k\ge B\). If two anchors share a coalition, at least \(2(B-1)\) of those leaves have \(k\ge2B\). Their total size term, including all other anchor leaves, is at most

\[
\frac{30m(B-1)-2B(B-1)}{L}.
\]

The other agents number \(31m\), and their total size term is at most \(31mK/L\). Only centers gain friends. There are at most \(mt\) internal anchor–item edges, counted once at each end. Since \(F(f)\ge nf\) and every center has \(f\ge9\), the total friendship term is at most \(4mt/9\).

Consequently

\[
\log(P/P_0)
\le \frac{30m(B-1)+31mK-2B(B-1)}{L}+\frac{4mt}{9}<0.
\]

For the last inequality, \(L\ge n/2\) bounds the two positive size terms together by \(122\), and \(L\le n\) gives \(2B(B-1)/L\ge B/m=100m\). Here the crude bound \(4mt/9\) would be too large for large \(m\). We need to count the friendships **by the number of merged anchors**. The following sharper calculation supplies the required inequality.

Let \(a_C\) denote the number of anchors in coalition \(C\), and put \(D=\sum_C a_C(a_C-1)\). Each anchor leaf is in a coalition of size at least \(Ba_C\), so the negative term above strengthens to \(-B(B-1)D/L\). Each item has at most \(1+D/2\) anchors in its coalition, because \(a\le1+a(a-1)/2\) for every nonnegative integer \(a\). Thus the uniform bound is

\[
\log(P/P_0)
\le 122-\frac{B(B-1)}{L}D+
       \frac{4t}{9}(1+D/2).
\]

If a merger occurs then \(D\ge2\), \(1+D/2\le D\), and \(B(B-1)/L\ge B/(2m)=50m\). The right side is at most \(122-(50-4/3)mD<0\). This excludes every merger from a partition reaching \(T\).

### 2.3 Every item joins an eligible anchor

Consider an optimum reaching \(T\). If an item shares a coalition with no adjacent anchor, it has no external friendships there. Removing the entire item weakly benefits everyone left behind.

Move it to any eligible anchor. Write \(s\in\{10,30\}\) for the item size. The destination after the move has size at most \(B+30m\le2B\). Its center’s utility gain, referring here to the **item** center, is at least \(n+1-2B\ge n/2\), on an old utility at most \(29n\). Thus its log gain is at least \(\log(1+1/58)\ge1/59\).

Each of the at most \(2B\) old destination members loses at most \(s\), and each of the at most \(s-1\) moving leaves loses at most \(2B\). All their new utilities are at least \(n-2B\). Using \(\log(1+z)\le z\), the total log loss is at most

\[
\frac{2Bs+2B(s-1)}{n-2B}\le\frac{120}{m-2}.
\]

At \(m=4096\) this last bound exceeds \(1/59\). For a uniform strict comparison, take **\(m\ge8192\)** in the initial padding, which gives \(120/(m-2)<1/59\). Equivalently, one can keep the original \(4096\) padding by using \(B+30m\le1.01B\) everywhere in this move. Then the loss is at most \(60.6/(m-1.01)<1/59\) for \(m\ge4096\). I use the latter estimate, so the original construction and the tests below use the same cutoff.

The move strictly increases the product, a contradiction. Thus each item joins one eligible anchor. All coalitions now comprise exactly one anchor and its assigned items.

### 2.4 Unequal coalition sizes lose more than the centers can gain

For anchor \(j\) let \(x_j\) be the total size of its items, \(r_j\) their number, \(k_j=B+x_j\), and \(\delta_j=x_j-30\). Then

\[
\sum_j\delta_j=0,\qquad x_j\in10\mathbb Z_{\ge0},\qquad r_j\le x_j/10.
\]

For the moment evaluate all utilities at size \(K\), preserving their actual friend counts. Let the resulting product be \(Q\). Only the anchor centers’ friend counts vary with the assignment. Their reference utilities are

\[
H_j=F(B-1+r_j),\qquad
\overline H=F(B-1+t/m).
\]

The affine formula for \(F\) extends to real arguments. Concavity of \(\log\) bounds \(\sum_j\log H_j\) by \(m\log\overline H\). In the benchmark the \(r_j\) are \(1\) or \(3\) and have the same mean. Taylor’s theorem for \(\log\), with each benchmark \(H_j\ge n(B-1)\) and distance from the mean at most \(2(n+1)\), gives

\[
\log(Q/T)\le \frac{8m}{(B-1)^2}.
\]

We next account for actual sizes. For a member of coalition \(j\) with \(d\) internal friends, the actual utility is \(F(d)-\delta_j\). Set

\[
c_j=\sum_{i\in C_j}\left(1-\frac{L}{F(d_i)}\right).
\]

Every leaf contributes zero, and every center contributes between zero and one. Hence \(0\le c_j\le 1+x_j/10\). Applying the logarithm tangent bound to each member gives

\[
\log(P/Q)
 \le -\frac1L\sum_j \delta_j(k_j-c_j)
 =-\frac1L\sum_j(\delta_j^2-\delta_jc_j).
\]

For \(\delta_j\le0\) the correction can only help. For \(\delta_j>0\) we have \(\delta_j\ge10\) and \(c_j\le4+\delta_j/10\le\delta_j/2\). Thus

\[
\log(P/T)
 \le \frac{8m}{(B-1)^2}-\frac{1}{2L}\sum_j\delta_j^2 .
\]

A nonzero deviation costs at least \(50/L\), which exceeds \(8m/(B-1)^2\) because \(L\le m(B+30)\) and \(B=100m^2\). Every coalition must therefore have size \(K\).

An anchor with item load \(30\) takes either one filler or three elements. Only eligible elements can join, so in the latter case they are exactly its listed triple. The \(3q\) elements occur once each. The resulting \(q\) triples form an exact cover. This proves the equivalence and completes the NP-completeness proof. An optimal-partition algorithm would decide the threshold question by integer multiplication. ∎
