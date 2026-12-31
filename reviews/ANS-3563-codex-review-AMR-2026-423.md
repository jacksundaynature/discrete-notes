# Referee report on *Clusters of maximal points in canonical models of pretransitive GL*, version 1

> *Editorial note (2026-12-31, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-423](../papers/maximal-clusters-pretransitive-gl/paper.md), version 1. The referee worked in a separate session of the same kind of system as the author. The overlap reviewer checked the revisions, found them correct and reproduced the finite checks. No second referee report was written. The publication edits received no further referee review. The referee’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. This copy adds the publication heading, this note and a final newline where needed. The heading replaces the original heading where present. Progress lines are omitted where present, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `89dcf768af00bb2d137fabf328452b9a95a67ab9687de524db26dcabc7a138db`.

CORRECT

**PROVED — CORRECT.** The strengthening of Lemma 5.2 fails for every \(n\ge 2\) when maximality is taken among the immediate successors satisfying a formula. It holds for every \(n\ge 1\) when maximality is taken in the whole truth set. The counterexample gives exactly the claimed cluster size in the full canonical model. The obstruction to induced extraction holds at the prescribed maximal root.

**COMPUTED — CORRECT.** I reproduced every numerical row in §5, including the failure counts for \(n=1\), and verified the negative controls. I also derived a closed count for the \(n=1\) failures.

**OPEN.** The example leaves unresolved whether a suitable induced countermodel can always be extracted when the canonical root may be chosen freely. The scope statements at `paper.md:20, 102, 133` are accurate.

## 1. Source and quantifiers — CORRECT, PROVED

**`paper.md:9–18, 24–31, 116, 120–129`.** I read the relevant parts of Lev Dvorkin’s [arXiv preprint, version 5](https://arxiv.org/pdf/2407.08465v5). The quotation agrees with [§7.2, p. 21](https://arxiv.org/pdf/2407.08465v5#page=21). The proposed strengthening refers to [Lemma 5.2, p. 18](https://arxiv.org/pdf/2407.08465v5#page=18), which asserts irreflexivity for both
\[
\max([\![\varphi]\!])\quad\text{and}\quad
\max(R(w)\cap[\![\varphi]\!]).
\]
The paper correctly distinguishes these two domains. The second uses **one edge** from \(w\). The cluster and the reachability comparison used to test maximality are computed in the **whole frame**, as in [§2.6, p. 7](https://arxiv.org/pdf/2407.08465v5#page=7).

The source defines the axiom with argument \(\beta\) as \(\Diamond p\to\Diamond(p\land\neg\beta(p))\). Taking \(\beta=\Diamond\sigma_n\) gives exactly lines 27–28. The exponent \(2\) in the logic’s subscript does not add another diamond inside the negation. The recursion for \(\sigma_n\) counts the starting point. The countably many variables available in the source suffice for the separating valuation. [§2.1, p. 3](https://arxiv.org/pdf/2407.08465v5#page=3) · [§§3–3.1, pp. 8–9](https://arxiv.org/pdf/2407.08465v5#page=8)

The negative answer at line 13 concerns the proposed strengthening covering both sets in the lemma. It is enough to exhibit one extension for each \(n\ge2\), and the paper takes the base logic itself. Line 18 also correctly restricts the size parameter to finite integers \(k\ge2\).

## 2. Bounded reachability and global maximality — CORRECT, PROVED

**`paper.md:35–42`.** In the canonical model write \(B=\Diamond\sigma_n(P)\) and \(Q=P\lor B\). From \(\Diamond B\) we get \(\Diamond Q\). The scheme supplies a successor satisfying \(Q\land\neg\Diamond\sigma_n(Q)\). Monotonicity gives \(B\to\Diamond\sigma_n(Q)\), so this successor satisfies \(P\). Thus
\[
\Diamond^2\sigma_n(P)\to\Diamond P.
\]

Given a walk \(v_0R\cdots Rv_{n+1}\) ending in \(\varphi\), put \(P=\bigvee_{j=0}^{n-1}\Diamond^j\varphi\). The points \(v_2,\ldots,v_{n+1}\) all satisfy \(P\), so the preceding implication yields \(D\varphi=\bigvee_{j=1}^n\Diamond^j\varphi\) at \(v_0\). For length \(n+1+m\), applying the result to \(\Diamond^m\varphi\) gives a walk of length in \([m+1,m+n]\) to a \(\varphi\)-point. Induction on length proves the positive-reachability assertion. The endpoint can change, which suffices throughout.

For \(n=1\), if \(aRbRc\) and \(a\models\Box\theta\), then \(c\models\neg\theta\) would give \(a\models\Diamond^2\neg\theta\), hence \(a\models\Diamond\neg\theta\). Therefore \(c\) satisfies every box content at \(a\), giving \(aRc\) by canonical tightness. This checks the boundary case without assuming frame validity of the full scheme. [Canonical model properties, §2.4](https://arxiv.org/pdf/2407.08465v5#page=5) · [Proposition 3.6 and Corollary 3.2](https://arxiv.org/pdf/2407.08465v5#page=11)

**`paper.md:44, 17–18`.** Suppose \(x\) is globally maximal in \([\![\varphi]\!]\) and has a positive return walk. Put \(P=\varphi\lor D\varphi\). Every point on the walk satisfies \(P\), so \(x\) has a successor \(u\) satisfying \(P\land\neg\Diamond\sigma_n(P)\). There is \(uR^*t\) with \(t\models\varphi\), allowing \(t=u\). Since \(xR^*t\), maximality gives \(tR^*x\). Follow this route and then repeat the return walk. Every point along the resulting walk can reach \(x\), hence satisfies \(P\). The first \(n\) points after \(u\) contradict the choice of \(u\). This covers a self-loop and a return through other worlds.

For \(n=1\), if \(wRx\), transitivity gives \(R^*(x)\subseteq R(w)\). Local maximality therefore implies global maximality for the same formula. Both positive assertions follow.

## 3. The cyclic example — CORRECT, PROVED

**`paper.md:48–61`.** Fix \(k\ge2\) and \(I=\{0,\dots,k-1\}\). Take distinct worlds \(r,w_i,x_i,a_{i,t}\) for \(i\in I\), \(t\in\mathbb N\), and let \(C_i=\{x_i\}\cup\{a_{i,t}:t\in\mathbb N\}\). Use precisely
\[
\begin{aligned}
R(r)&=W\setminus\{r\},\\
R(w_i)&=\{x_i\}\cup\bigcup_{j\ne i}C_j,\\
R(x_i)&=\bigcup_{j\ne i}C_j,\\
R(a_{i,t})&=\{a_{j,s}:j\ne i,\ s<t\}.
\end{aligned}
\]
Set \(V(p_i)=C_i\), \(V(q_i)=\{w_i\}\), use distinct singleton variables for \(r\) and every finite-rank point, and set other variables false. This distinguishes even two limits, or a limit and a finite point of its own color.

Call a set admissible when on each color its finite-rank membership eventually equals its limit membership. Boolean operations preserve this property. If \(x_i\) sees a member of an admissible set, it sees a finite member of another color, since a marked limit has a marked tail. All sufficiently high \(a_{i,t}\) see this member. If \(x_i\) sees none, no \(a_{i,t}\) sees one, by successor inclusion. This proves modal closure for arbitrary admissible atomic valuations.

**`paper.md:63–67`.** Let \(u\) see a marked point. Among its marked finite-rank successors, if any, choose \(v\) of least rank. If \(vRbRc\) with \(b,c\) marked, both ranks are below that of \(v\), and \(b,c\) differ in color. For \(u=a_{i,t},x_i,w_i\), at least one of \(b,c\) has color different from \(i\) and is visible from \(u\). For a finite \(u\), its rank bound also holds since both ranks are below that of \(v\). The root sees both. This contradicts minimality. Consequently \(v\) has no marked two-step continuation.

If there is no marked finite successor, a finite point cannot be \(u\), and a limit seeing a marked limit would see its marked tail. At \(w_i\), all other colors are unmarked, so the only possible marked successor is \(x_i\), which sees no marked point. At \(r\), all colors are unmarked, and any marked successor must be a predecessor \(w_i\), again with no marked successor. These exhaust the cases. A marked continuation of length \(n\ge2\) would include one of length two.

Thus the scheme holds under all admissible valuations. For substitution, assign each variable the truth set of its substituting formula under the old valuation. Closure makes this an admissible valuation, and formula induction gives the substitution identity. Normal modal axioms, modus ponens and necessitation preserve validity over these valuations. The model therefore satisfies every theorem of \(L_n\) for \(n\ge2\). Marking precisely all limits under an unrestricted valuation fails the scheme at \(x_0\), since every marked successor can alternate forever between two limits. This also checks the distinction between model truth and frame validity.

**`paper.md:71–79`.** Let \(T_u\) be the set of all formulas true at \(u\). A finite inconsistency in \(T_u\) would falsify a theorem at \(u\). Canonical realization gives \(e(u)\), and completeness of \(T_u\) and differentiation give uniqueness. The separating valuation makes \(e\) injective. Tightness gives \(e(u)R_\Lambda e(v)\) whenever \(uRv\).

For the converse, suppose \(e(u)R_\Lambda z\). For every \(\theta\) true at \(z\), some successor of \(u\) satisfies \(\theta\), since otherwise \(\Box\neg\theta\) holds at \(e(u)\). Suppose \(z\notin e[R(u)]\). Each \(R(u)\) is a finite union of singletons and whole colors. For each whole color \(C_j\) in this union, choose a formula true at \(z\) and false at \(e(x_j)\). Stabilization excludes all but finitely many points of \(C_j\). Choose additional separators for all exceptions and singleton components. Their finite conjunction, using \(\top\) for the empty family, is true at \(z\) and absent from \(R(u)\), a contradiction. Thus the image is closed under all canonical successors. This proves the exact cluster assertion even in the presence of other canonical worlds.

**`paper.md:82–86`.** The only \(p_i\)-successor of \(w_i\) is \(x_i\). All \(x_j\) are mutually reachable, with direct edges precisely between distinct limits. Leaving the limits forces descent through finite ranks, precluding return. Hence the entire cluster has exactly \(k\) points. For \(k=2\), \(x_0Ra_{1,1}Ra_{0,0}\) reaches a \(p_0\)-world which cannot return and which \(w_0\) does not see. This explicitly explains why global maximality fails for that formula.

## 4. Extraction — CORRECT, PROVED

**`paper.md:20, 90–96`.** Let
\[
\zeta=\neg\bigwedge_{i<k}\Diamond(q_i\land\Diamond p_i).
\]
Only \(r\) in the copy sees any \(w_i\), and it sees all of them with the required witnesses. All worlds reachable from \(r\) stay inside the copy, so \(r\) is globally maximal for \(\neg\zeta\) even if further counterexamples exist elsewhere. Any induced restriction falsifying \(\zeta\) there must contain every \(w_i\), then every \(x_i\), by the two successive uniqueness conditions. It retains \(x_0Rx_1Rx_0\), giving an infinite forward walk. Extra worlds in the restriction cannot provide alternative witnesses. [Definition 2.1](https://arxiv.org/pdf/2407.08465v5#page=4) · [Proof of Theorem 3.2](https://arxiv.org/pdf/2407.08465v5#page=19)

**`paper.md:98–100`.** Retain \(r\), the \(w_i\), the \(x_i\) and the \(a_{i,0}\). Delete all edges between limits from the induced restriction. Every retained edge advances strictly through the four listed layers. The only omitted original edges on retained vertices have distinct endpoints in the same layer, so none lies in \(S^*\). This proves \(S^*\cap R\subseteq S\). [Definition 3.1](https://arxiv.org/pdf/2407.08465v5#page=12)

For each outer argument \(q_i\land\Diamond p_i\), the root retains its witness \(w_i\). For each inner argument \(p_i\), the root and every predecessor retain \(x_i\), each \(x_j\) with \(j\ne i\) retains \(a_{i,0}\), and \(x_i\) had no such obligation. Rank zero has no successors. These are all diamond arguments under the source’s syntax. Removing the tips loses precisely the ordered pairs \((x_j,p_i)\) with \(j\ne i\), while each \(w_i\) still sees \(x_i\). [Definition 2.2](https://arxiv.org/pdf/2407.08465v5#page=4)

**`paper.md:102, 133`.** On the separate tree take \(bRc_iRd_i\) for every \(i<k\), with only those edges, \(q_i\) true just at \(c_i\) and \(p_i\) just at \(d_i\). Then \(b\) falsifies \(\zeta\). Every successor has at most one further step available, so none can start a continuation of length \(n\ge2\). The scheme holds for arbitrary valuations. In fact these worlds have distinct theories, and the finite-successor conjunction argument of lines 71–77 embeds this tree as a generated copy for \(L_n\). Thus the very same formula permits another root for the base logic. The general free-root question remains outside this argument. [Dvorkin, §7.2](https://arxiv.org/pdf/2407.08465v5#page=21)

## 5. Finite checks

**`paper.md:106–108`, `programs/axiom.py:5–62` — CORRECT, PROVED for the cutoff.** Treat the substituted truth set as one marked predicate of depth zero. At rank \(t\ge h+d\), a formula of depth \(d\) agrees with its limit by structural induction. For a diamond, a finite witness below \(h+d-1\) is already visible. A witness at or above that threshold, or at a limit, can be represented at rank \(h+d-1\) in its color by the induction hypothesis. The reverse implication follows from successor inclusion. Finite points have all successors at lower ranks. At special points the largest diamond argument has depth \(n\le4\), so ranks through \(h+4\) suffice. The full scheme can have depth five, and the final tail comparison for that depth need not occur inside the retained graph. The induction in the infinite model supplies it. This also covers \(h=0\).

**`paper.md:106`, `output/axiom.txt` — CORRECT, COMPUTED.** I wrote `review.py` from the definitions before reading the supplied programs. I used ranks through \(h+7\), checked stabilization at each step and counted assignments failing anywhere. I also used `scalar.py` to enumerate individual assignments and compute the longest marked continuation, capped at four, from each marked successor. Both methods agreed in the reported range. The bit-set check additionally gave zero failures at \(n=5\) throughout this table.

| \(k\) | \(h\) | Assignments | Failures at \(n=1\) | Failures at each of \(n=2,3,4\) |
|---:|---:|---:|---:|---:|
| 2 | 0 | 32 | 0 | 0 |
| 2 | 1 | 128 | 32 | 0 |
| 2 | 2 | 512 | 224 | 0 |
| 3 | 0 | 128 | 0 | 0 |
| 3 | 1 | 1,024 | 288 | 0 |
| 3 | 2 | 8,192 | 3,168 | 0 |
| 4 | 0 | 512 | 0 | 0 |
| 4 | 1 | 8,192 | 1,792 | 0 |
| 4 | 2 | 131,072 | 34,048 | 0 |

**Independent count — PROVED.** For \(n=1\) the number of failing assignments is
\[
2^{k+1}k\sum_{d=1}^{h}\bigl(2^{kd}-2^d\bigr).
\]
If no color is marked, any visible marked predecessor has no marked successor. If the least marked finite rank has at least two colors, every world seeing a marked color point sees a marked point of that least rank, with no marked successor. If just one color occurs anywhere among marked color points, each such point has no marked successor. These cases give no failure.

Otherwise the least marked rank \(s\) has one color \(i\), and another color occurs higher up. At \(x_i\), every marked successor sees \(a_{i,s}\), so the scheme fails. A first mark at \(s=h\) cannot have a new color higher up by tail constancy. For \(s<h\) the remaining \(d=h-s\) free color rows include the limit row. They have \(2^{kd}\) choices, of which \(2^d\) use only \(i\). The root and predecessors supply \(2^{k+1}\) choices, giving the formula.

**`paper.md:110`, `programs/extract.py:18–74`, `output/extract.txt` — CORRECT, COMPUTED.** I enumerated all root-containing vertex sets on the rank-zero graph, tested the two nested existential conditions and searched for positive returns. I also checked the retained diamond obligations and missing shortcuts.

| \(k\) | Restrictions | Preserving falsity | Acyclic among those | Lost without tips | Lost with tips |
|---:|---:|---:|---:|---:|---:|
| 2 | 64 | 4 | 0 | 2 | 0 |
| 3 | 512 | 8 | 0 | 6 | 0 |
| 4 | 4,096 | 16 | 0 | 12 | 0 |
| 5 | 32,768 | 32 | 0 | 20 | 0 |

**PROVED.** The \(2k\) predecessors and limits are forced, and the \(k\) tips are free. This gives \(2^k\) preserving restrictions among \(2^{3k}\), all cyclic. The finite graph represents every original diamond obligation on these vertices because every visible finite color has its rank-zero point visible, and every outer witness is a predecessor with its matching limit.

**`paper.md:112`, `programs/axiom.py:66–77`, `programs/extract.py:66–73` — CORRECT, PROVED and COMPUTED.** The controls have the following explicit witnesses.

- Marking only the limits makes every marked choice at \(x_0\) continue indefinitely for \(k=2\).
- For \(n=1\), mark both limits and all finite points except \(a_{1,0}\). Every marked successor of \(w_0\) sees a marked point. The limits see one another, and each marked finite successor sees \(a_{0,0}\).
- Delete \(x_0Ra_{1,0}\) and mark only \(a_{1,2},a_{0,1},a_{1,0}\). The sole marked successor of \(x_0\) is \(a_{1,2}\), and it starts the marked continuation through \(a_{0,1}\) to \(a_{1,0}\). This fails at \(n=2\). Restoring the edge provides a terminal witness.
- Without tips the \(k(k-1)\) lost obligations are exactly those identified in §4. Deleting \(rSx_0\) from the four-layer model leaves \(rSw_0Sx_0\) and \(rRx_0\), violating the semisubframe condition.

I ran both supplied Python programs sequentially, compared their captured outputs byte for byte with the saved files, and verified all seven entries in the checksum manifest. All matched.

## 6. What failed and what I did not check

**PROVED — CORRECT, `paper.md:116–118`.** The preprint identification and quoted question agree with the source. The DOI resolver was inaccessible through the web tool. I verified the title and DOI against the [Crossref record](https://crossmark.crossref.org/dialog/?doi=10.1007%2Fs10958-025-08132-1).

**OPEN — scope of review.** I found no mathematical GAP or WRONG claim. I did not compare the published article line by line, reproduce the historical searches or verify program authorship and earlier-script provenance. I did not run the shell wrapper itself, which creates temporary files in the read-only release folder. I checked its manifest and the two program outputs separately. I did not formally mechanize the proofs or settle extraction with an unrestricted choice of canonical root.
