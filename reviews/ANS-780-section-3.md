# ANS-780 (OpenAI Codex), excerpt: Section 3

Only Section 3 of the working note is reproduced, without changes. The other sections treat other problems and the search for them.

## 3. Complete solution of C1

### Definitions

Let \(C\) contain \(m\ge1\) candidates. For a profile \(P\), define
\[
s_j(c)=|\{v:\operatorname{pos}_v(c)\le j\}|,
\qquad
b_j(c)=
\sum_{\operatorname{pos}_v(c)\le j}\operatorname{pos}_v(c).
\]

SkS starts comparing candidates at the first stage \(t\) where someone reaches the strict majority threshold. At each stage it retains candidates with maximum \(s_j\), then minimum \(b_j\). Tied survivors proceed to the next stage; a sole survivor wins, and final survivors tie. Positions always refer to the original ballots. These are the quantities and procedure in Definition 1 of the source. [Source, §3, printed pp. 274–275](https://arxiv.org/pdf/2511.22384)

### Lemma 1: lexicographic description

**PROVED.** If \(t\) is the first majority stage of a completed profile, its SkS winners are exactly the lexicographic maximizers of
\[
K_t(c)=
\bigl(s_t(c),-b_t(c),s_{t+1}(c),-b_{t+1}(c),\ldots,s_m(c),-b_m(c)\bigr).
\tag{1}
\]

**Proof.** Maximizing the first coordinate retains precisely the maximum-score candidates at stage \(t\). Maximizing the second among those retains precisely the candidates with minimum position sum. Subsequent coordinate pairs perform the same filtering at subsequent stages.

If a unique candidate remains, later coordinates cannot reverse its earlier strict advantage. If several candidates remain after the last pair, they tie throughout (1), and SkS returns all of them. ∎

### The algorithm

Let \(V\) contain \(n\) nonmanipulative ballots, and let \(a\) be the target. The completed election has \(n+1\) voters, so its majority threshold is
\[
Q=\left\lfloor\frac{n+1}{2}\right\rfloor+1.
\]

Compute the sincere-profile tables \(s_j(c),b_j(c)\), setting
\(s_0(c)=b_0(c)=0\).

If the manipulator places candidate \(c\) at position \(r\), the completed values are
\[
s_j^{\,r}(c)=s_j(c)+\mathbf1[r\le j],
\qquad
b_j^{\,r}(c)=b_j(c)+r\mathbf1[r\le j].
\tag{2}
\]
Write \(K_t^{\,r}(c)\) for the vector (1) formed using (2).

Try each proposed target position \(r\in[m]\):

1. Compute the target’s first majority stage
   \[
   t=\min\{j:s_j^{\,r}(a)\ge Q\}.
   \tag{3}
   \]
   This exists because \(s_m^{\,r}(a)=n+1\).

2. Construct a bipartite graph. Its left vertices are \(C\setminus\{a\}\); its right vertices are the remaining positions \([m]\setminus\{r\}\).

3. Put an edge from rival \(c\) to position \(p\) exactly when
   \[
   s_{t-1}(c)+\mathbf1[p<t]<Q
   \tag{4}
   \]
   and
   \[
   K_t^{\,p}(c)<_{\mathrm{lex}}K_t^{\,r}(a).
   \tag{5}
   \]

4. If the graph has a perfect matching, place \(a\) at \(r\) and each rival at its matched position. Return this ballot.

If no proposed target position produces a perfect matching, return **NO**.

For \(m=1\), the graph is empty and its empty matching is perfect.

### Theorem: correctness

**PROVED.** The algorithm returns a ballot exactly when some ballot makes \(a\) the unique SkS winner.

**Soundness.** Suppose a perfect matching is found for position \(r\), and let \(\pi\) be its ballot.

By (3), \(a\) is below majority at every stage before \(t\) and reaches majority at \(t\). Condition (4) says every rival is also below majority at stage \(t-1\). Since cumulative scores are nondecreasing, every rival is below majority at all earlier stages as well. Consequently, the completed profile’s first majority stage is exactly \(t\).

Condition (5) says the target’s vector is strictly larger than every rival’s. Lemma 1 therefore makes \(a\) the unique winner. ∎

**Completeness.** Suppose a ballot \(\pi\) makes \(a\) the unique winner, and let \(r\) be its position in that ballot. Let \(t_0\) be the completed profile’s first majority stage.

The target must survive the initial maximum-score comparison at \(t_0\). Some candidate has score at least \(Q\), so the surviving target also has score at least \(Q\). No candidate, including the target, reached majority earlier. Thus \(t_0\) equals the value \(t\) computed in (3).

Every rival, at its actual position \(p\) in \(\pi\), satisfies (4), because no candidate reached majority before \(t\). By Lemma 1 and uniqueness of the target’s victory, every rival also satisfies (5).

Hence the candidate-position pairs occurring in \(\pi\) are edges of the graph. They form a perfect matching. The algorithm therefore succeeds when it tries \(r\). ∎

### Polynomial running time

**PROVED.** The algorithm uses
\[
O(nm+m^4)
\]
arithmetic operations and \(O(m^2)\) auxiliary space.

Position histograms and their prefix sums produce the sincere tables in \(O(nm+m^2)\) time. For each of \(m\) target positions, there are \(O(m^2)\) possible edges. Testing an edge compares vectors of length \(O(m)\), taking \(O(m^3)\) time for the graph. A standard augmenting-path algorithm finds a perfect matching in \(O(m^3)\) time.

All counts and position sums have \(O(\log(nm+1))\) bits. The algorithm is therefore polynomial in the explicit input’s bit length, not merely for fixed \(m\).

This proves
\[
\boxed{\mathrm{SkS\text{-}CM}\in\mathrm P}
\]
in the unique-winner model used by the source.

