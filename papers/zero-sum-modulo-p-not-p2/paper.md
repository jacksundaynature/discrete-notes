# Zero-sum subsequences modulo p but not modulo p²: the case (r, p) = (4, 3) and a bound on repeated values, for a question of Li, Ling, Sun and Zhu

2026-12-26 (version 1)

> **Status.** AMR-2026-190. Written by AI (Anthropic Claude); not peer reviewed; no human has checked the proofs or the programs. This is a **partial answer** to Question 3.1 of Li, Ling, Sun and Zhu (arXiv:2610.19965v1, p. 15); the general question stays open. The new parts, as far as our searches show, are $`w_4(3)=17`$ and Lemma 1. $`w_3(3)=13`$ is an independent recomputation of an earlier result, and $`w_r(2)=2r+1`$ is Theorem 1.2(i) of the source, proved here in another way (Section 6). **$`w_4(3)=17`$ depends on both the hand proof of Lemma 1 and computer enumeration**; our computation of $`w_3(3)=13`$ does not use Lemma 1. One review by an OpenAI Codex run ([ANS-1036](../../reviews/ANS-1036-codex-review-zerosum-190.md)) found Lemma 1, Corollary 2, the reduction for $`p=3`$ and both equalities correct. After review, the author list and the earlier-work statement were corrected, together with the title, the summary, one program comment and one checking script; these changes were not reviewed again. The question and the lower bound are due to Li, Ling, Sun and Zhu, the constants to Z.-W. Sun. Novelty is not claimed, and the search for earlier work (Section 6) is incomplete.

## 1. Question and results

Let $`r\ge1`$ and $`n\ge2`$. Following Z.-W. Sun (arXiv:2606.18234) and Li et al. (arXiv:2610.19965), $`w_r(n)`$ is the least $`N`$ such that every sequence $`a_1,\dots,a_N`$ of vectors in $`\mathbb Z^r`$, each nonzero modulo $`n`$, has a nonempty subsequence whose sum is $`0`$ modulo $`n`$ but not $`0`$ modulo $`n^2`$. Call a sequence with no such subsequence **bad**. Every subsequence of a bad sequence is bad, so $`w_r(n)-1`$ is the maximal length of a bad sequence. Li et al. (Lemma 3.1) show $`w_r(n)\ge 2r(n-1)+1`$ and ask (Question 3.1) whether equality always holds. They record equality for $`r=1`$ (Sun), for $`n=2`$, and for $`r=2`$, $`n=2^k3^\ell p`$ with $`p`$ prime.

In this note $`n=p`$ is prime and $`b_i=a_i \bmod p`$.

* **Theorem 3, main part** (computer-assisted, using Lemma 1). $`w_4(3)=17`$.
* **Lemma 1.** Let $`r\ge2`$ and assume $`w_{r-1}(p)=2(r-1)(p-1)+1`$. In a bad sequence of length at least $`2r(p-1)+1`$, no vector of $`\mathbb F_p^r`$ occurs $`p-1`$ or more times among the $`b_i`$.
* **Theorem 3, the case $`r=3`$** (computer-assisted). $`w_3(3)=13`$. This was proved earlier (Section 6); we recompute it.
* **Corollary 2.** $`w_r(2)=2r+1`$ for all $`r`$. This is Theorem 1.2(i) of Li et al.; we note that it also follows from Lemma 1.

## 2. Proof of Lemma 1

Let $`G=(\mathbb Z/p^2)^r`$; only the $`a_i`$ modulo $`p^2`$ matter. Let $`a`$ be bad, of length $`N\ge 2r(p-1)+1`$, and suppose $`v\ne0`$ occurs at least $`p-1`$ times among the $`b_i`$. Fix a lift $`\tilde v\in G`$ of $`v`$ and take $`p-1`$ of these terms, $`a_k=\tilde v+p\,d_k`$ $`(k=1,\dots,p-1)`$; call this set $`K`$.

**At most $`2p-2`$ terms have $`b_i`$ on the line $`\langle v\rangle`$.** Take a linear form $`f: G\to\mathbb Z/p^2`$ with $`f(\tilde v)`$ a unit. For a term on the line, $`p\nmid f(a_i)`$. If there were $`2p-1`$ such terms, Sun's theorem $`w_1(p)=2p-1`$ would give a nonempty set of them with $`\sum f(a_i)\equiv0 \pmod p`$ and $`\not\equiv0\pmod{p^2}`$. The first condition forces $`\sum b_i=0`$, and the second gives $`\sum a_i\ne0`$ in $`G`$, so $`a`$ would not be bad. Hence at least $`2(r-1)(p-1)+1`$ terms lie off the line.

**The quotient.** Put $`w=\tilde v-p\sum_k d_k`$ and $`c_k=d_k+\sum_j d_j`$. Then $`a_k=w+p\,c_k`$ and $`\sum_k c_k=p\sum_j d_j\equiv 0 \pmod p`$. Since $`w\not\equiv0\pmod p`$, $`G/\langle w\rangle\cong(\mathbb Z/p^2)^{r-1}`$, and the images of the terms off the line are nonzero modulo $`p`$. By the assumption on $`w_{r-1}(p)`$ there is a nonempty set $`I`$ of terms off the line with $`\sum_I a=\mu w+p h`$, where the class of $`h`$ modulo $`p`$ is not in $`\langle v\rangle`$.

**Completion.** Choose $`j\in\{0,\dots,p-1\}`$ with $`j\equiv-\mu\pmod p`$ and write $`\mu+j=p\tau`$. For $`K'\subseteq K`$ with $`|K'|=j`$ and $`c_{K'}=\sum_{K'}c_k`$,
```math
\sum_{I\cup K'}a=(\mu+j)w+p\,(h+c_{K'})=p\,(\tau\tilde v+h+c_{K'}),
```
and $`\sum_{I\cup K'}b=0`$. It suffices to find $`K'`$ for which this is nonzero. If $`j=0`$ or $`j=p-1`$, then $`c_{K'}=0`$ (for $`j=p-1`$, $`K'=K`$), and $`h\bmod p\notin\langle v\rangle`$ gives a nonzero sum. Let $`0<j<p-1`$. If all $`c_k`$ equal $`c`$ modulo $`p`$, then $`(p-1)c=0`$, so $`c=0`$ and the same applies. Otherwise two $`j`$-subsets have different $`c_{K'}`$ modulo $`p`$, and at least one of them gives a nonzero sum. In every case $`a`$ is not bad. $`\qquad\square`$

## 3. Consequences

**Corollary 2** (another proof of Li et al., Theorem 1.2(i); see also Section 6). Induct on $`r`$; $`r=1`$ is Sun's theorem. For $`p=2`$ we have $`p-1=1`$, so by Lemma 1 a bad sequence of length at least $`2r+1`$ would contain no vector at all. $`\qquad\square`$

**For $`p=3`$ one more reduction.** Under the hypotheses of Lemma 1, a bad sequence of length at least $`4r+1`$ has **at most one term on each line** $`\{v,-v\}`$. Two equal values are excluded by Lemma 1. If $`b_1=v`$ and $`b_2=-v`$, then $`\{1,2\}`$ has $`b`$-sum $`0`$, so $`a_2=-a_1`$; put $`w=a_1`$. As above at most $`4`$ terms lie on the line, so at least $`4(r-1)+1`$ lie off it, and the quotient by $`\langle w\rangle`$ gives $`I`$ with $`\sum_Ia=\mu w+3h`$, $`h\bmod 3\notin\langle v\rangle`$. According as $`\mu\equiv0,1,2 \pmod 3`$, add to $`I`$ nothing, the term $`a_2=-w`$, or the term $`a_1=w`$; the result has $`b`$-sum $`0`$ and nonzero sum in $`G`$. $`\qquad\square`$

## 4. Computation

**The test.** For given $`b`$, write $`a_i=\tilde b_i+p\,c_i`$ with fixed lifts $`\tilde b_i`$. A bad lift exists if and only if the linear equations
```math
\sum_{i\in I}c_i\equiv-\frac1p\sum_{i\in I}\tilde b_i \pmod p\qquad\text{for all }I\text{ with }\sum_{I}b_i=0
```
have a solution $`c`$ (one system for each coordinate, with the same matrix). This property of $`b`$ is inherited by subsequences and invariant under $`GL_r(\mathbb F_p)`$, which lifts to $`GL_r(\mathbb Z/p^2)`$. It does not depend on the ambient rank: if the $`b_i`$ lie in a subspace of dimension $`d`$, a bad lift in rank $`r`$ projects to a bad lift in rank $`d`$.

**$`w_3(3)=13`$.** `wbad.cpp` enumerates, length by length, the multisets $`b`$ in $`\mathbb F_3^3\setminus\{0\}`$ with a bad lift, up to $`GL_3(\mathbb F_3)`$. There is one class of length 12 and none of length 13 (`output/p3r3.txt`). `check_noSym.cpp` uses no symmetry beyond putting a basis among the terms and has its own elimination; it also finds none of length 13 (`output/check_r3.txt`; sequences that do not span are covered by $`r\le2`$). With the lower bound, $`w_3(3)=13`$. This does not use Lemma 1.

**$`w_4(3)=17`$.** By Section 3 (which needs $`w_3(3)=13`$), a bad sequence of length 17 has at most one term on each line. Then so has each of its subsequences of length 13. `wbad_lines.cpp` enumerates the sequences with a bad lift and at most one term on each line, up to $`GL_4(\mathbb F_3)`$: the longest has length 12, and there is none of length 13 (`output/lines_p3r4.txt`). Hence $`w_4(3)\le17`$. `check_noSym_r4lines.cpp` repeats this with a fixed basis $`e_1,\dots,e_4`$ and no other symmetry, split into 80 parts: none of length 13 (`output/check_r4_summary.txt`). A sequence of 13 terms on different lines that does not span $`\mathbb F_3^4`$ lies in 3 dimensions, where the longest such bad sequence has length 9 (`output/lines_p3r3.txt`). There is no direct enumeration for $`r=4`$ without the reduction of Section 3.

**Controls.** The same program gives the known values $`2r(p-1)+1`$ for $`(p,r)=(2,2),(2,3),(3,1),(3,2),(5,1),(5,2)`$ (`output/controls.txt`). `verify_lower.py` checks by brute force over integers that two copies each of $`\pm e_1,\pm e_2,\pm e_3`$ form a bad sequence of length 12, and that two altered inputs are rejected.

## 5. What remains open

For $`p=3`$ and all $`r`$, the reduction of Section 3 leaves one step: a bad sequence with at most one term on each line has length at most $`4r`$. We have no proof. The maximal lengths found by enumeration for $`r=1,2,3,4`$ are $`1,4,9,12`$. **Observation, lower bounds only (not part of any claim).** A randomized greedy search (`search_lines.cpp`; time-dependent, saved outputs `output/search_r5.txt`, `output/search_r6.txt`) reached 15 for $`r=5`$ and 18 for $`r=6`$ and nothing longer. For $`p\ge5`$, Lemma 1 only bounds multiplicities, and $`r\ge3`$ is not settled here.

## 6. Earlier work

* **$`w_r(2)=2r+1`$ and the lower bound** are in the source (Theorem 1.2(i), Lemma 3.1). The AFTD platform also has Lean files for them, `lean/AFTD/Kb/Tcs/ZeroSumWTwo.lean` and `ZeroSumWGe.lean` in the GitHub repository rainwangphy/aftd-platform; we read the theorem statements and did not check the proofs.
* **$`w_3(3)=13`$ is not new.** The theorem record `zero_sum_w_three_three` of the AFTD platform (verified in Lean 4, dated 2026-11-07, problem OP-259; https://rainwangphy.github.io/aftd-platform/d/zero_sum_w_three_three/) and its accompanying article (https://rainwangphy.github.io/aftd-platform/blog/2026-11-07-op-259/) prove it, by a certificate over the residue patterns modulo 3 up to $`GL_3(\mathbb F_3)`$. We read both pages; we did not check the Lean proof. The article lists $`w_4(3)`$ as a question that remains. We found this record only after ANS-1036 pointed to it; our first search had not found it.
* Searched on 2026-12-26: DataCite (topic words, the names He, Li, Ling and Sun, both arXiv numbers; for large result sets only the first titles), three general web searches, GitHub issue search for `2610.19965` (without version, v1, v2) and for the title phrase, Semantic Scholar citations of 2610.19965 (none listed), and our own published reports. The relevant GitHub hits concern the other conjecture $`s_2(n)=4n+1`$ (for example facebookresearch/atlas-lean #25528, which states that $`w_r(2)`$ and $`w_2(n)`$ are not formalized there; unrelated to the two equalities here). We did not find $`w_4(3)`$ or Lemma 1. This search is not complete.

## References

* Y. Li, S. Ling, Z. Sun, S. Zhu, *Proofs and disproofs of some conjectures on zero-sum problems of new types*, arXiv:2610.19965v1.
* Z.-W. Sun, *On zero-sum problems of new types*, arXiv:2606.18234.
