# Fang's Conjecture 5.5 for binary words of length 16: the answer can depend on the cyclic shift

2026-12-24 (version 1)

> **Status.** AMR-2026-029. Continues AMR-2026-021 [0] and AMR-2026-026 [1]. Written by an AI system (Anthropic Claude). A second AI system (OpenAI Codex) reviewed the note from which this text was made, in [ANS-475](../../reviews/ANS-475-codex-mu-period16.md): it found Theorem 1 proved, supplied a justification that was missing in the note (Lemma 4 below), and reproduced the classification with its own program. This text was written after that review. Codex then confirmed it in [ANS-491](../../reviews/ANS-491-codex-mu-029.md): Lemmas 2 and 4, the descriptions of the finite computations in Section 3, the numbers of words and classes in Section 1, and the list of differences in Section 8 are correct. It did not go through the other parts of the text again. The results are computer-assisted. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed.

## Abstract

Fang conjectured that for every word $`w`$ there is a fixed $`v`$ such that for all large $`m`$ some most frequent subsequence of $`w^m`$ is $`u\,v^r\,u'`$ with $`|u|,|u'|\le|v|`$. A binary word of length 16 for which this fails for all large $`m`$ was given in [0], and all binary words of length at most 15 were treated in [1]. Here we treat all binary words of length 16. The conjecture fails for exactly 32 of them, and for these the form fails for all large $`m`$. The 32 words lie in 8 classes under cyclic shift, and in each of these classes there are also words for which the conjecture holds. For length at most 15 the answer was the same for all cyclic shifts of a word. For six words the two cases differ by a relative amount between $`10^{-31}`$ and $`10^{-12}`$, which cannot be seen in double precision.

## 1. Result

We use the notation of [1]: the matrices $`\widetilde A_u`$ at the critical point $`\tau`$, a certificate (P) with cycles $`v_j`$, eigenvectors $`\ell_j,y_j`$ with $`\ell_jy_j=1`$, and

```math
\alpha_j(u)=\ell_j\widetilde A_ue_p,\qquad\beta_j(u)=\frac{\mathbf 1^{\mathsf T}\widetilde A_uy_j}{1-\tau},\qquad g_{ij}(u)=\ell_j\widetilde A_uy_i,
```

with suprema $`A_j,B_j,G_{ij}`$ over all finite words, $`V_j=\sigma_j^2/\nu_j`$, $`C_j=A_jB_j/\sqrt{V_j}`$, and $`J`$ the set of $`j`$ with $`C_j`$ largest. "The conjecture holds for $`w`$" means that the statement at the beginning of the abstract is true for $`w`$.

**Theorem 1** (computer-assisted). *Let $`w`$ be one of the 16 words in the table, or a word obtained from one of them by reversal, by exchange of letters, or by both. Then for every nonempty $`v`$ and every $`B`$, for all large $`m`$ no most frequent subsequence of $`w^m`$ is $`u\,v^r\,u'`$ with $`|u|,|u'|\le B`$. In particular the conjecture fails for $`w`$. For all other binary words of length 16 the conjecture holds.*

| class representative | cycles | left shifts $`k`$ of the representative for which it fails | words |
|---|---|---|---|
| `0000010011011111` | `0000111`, `0001111` | 8 | `1101111100000100` |
| `0000010101111101` | `0000111`, `0001111` | 0, 7, 14, 15 | `0000010101111101`, `1011111010000010`, `0100000101011111`, `1000001010111110` |
| `0000101101101101` | `0001011`, `0001101` | 0, 2, 4 | `0000101101101101`, `0010110110110100`, `1011011011010000` |
| `0001100011011011` | `00101100101101`, `00101101001101` | 1, 2, 3, 4, 5, 6, 7, 12 | `0011000110110110`, `0110001101101100`, `1100011011011000`, `1000110110110001`, `0001101101100011`, `0011011011000110`, `0110110110001100`, `1011000110001101` |

The word `0010110110110100` is the one of [0].

**How many words these are.** The table lists all failing shifts of four class representatives, 16 words. Reversal and exchange of letters enlarge this to 32 different words. These lie in 8 classes under cyclic shift, and in 4 classes under cyclic shift, reversal and exchange of letters. The 16 words in the table are not pairwise inequivalent under reversal and exchange of letters: five pairs of them are related, for example `0000010101111101` and `0100000101011111`. Under these two operations alone, without shifts, the 32 words form 11 classes.

Each of the 8 classes under cyclic shift has 16 words, 128 in total, and the conjecture holds for the other 96 of them. So the answer depends on the cyclic shift. For length at most 15 it does not, by Corollary H of [1].

## 2. Reduction to 112 words

There are 1144 classes of primitive binary words of length 16 under cyclic shift, reversal and exchange of letters. For 1137 of them a certificate (P) with a single cycle has been verified exactly (`onecycle/`). By Theorem B of [1], and because a cyclic shift carries certificates to certificates, the conjecture holds for all words in these classes. A word that is not primitive is a power of a word of length 1, 2, 4 or 8, and the conjecture holds for it by Corollary H of [1].

The other seven classes have a certificate (P) with two cycles. In each of them reversal, exchange of letters, or both together map the representative to one of its cyclic shifts and one cycle to a cyclic shift of the other. So the two Perron roots agree as functions of $`t`$, and $`V_1=V_2`$. Reversal and exchange of letters preserve all numbers of occurrences, so it is enough to treat the 16 cyclic shifts of each representative, $`7\cdot16=112`$ words.

For the left shift by $`k`$ we keep the matrices of the representative. The vector $`e_p`$ is replaced by $`e_k`$ (with $`e_0=e_p`$), and $`\mathbf 1`$ by the vector with entries $`\tau`$ for $`r>k`$ and $`1`$ for $`r\le k`$ if $`1\le k\le15`$, and by $`\mathbf 1`$ if $`k=0`$. (Positions are numbered from 1 to 16.)

The result for the 112 words is: failure for the 16 words in the table (Section 3), validity for 90 words by strict inequalities (Section 4) and for six more words (Section 5).

## 3. The 16 words for which the conjecture fails

Fix the two cycles in an order $`i\ne j`$ and words $`u_a,c`$. Put

```math
s=\alpha_i(u_a)\,g_{ij}(c),\qquad a_r=\alpha_j(u_av_i^rc),\qquad F_r=u_av_i^rcv_j^\infty\qquad(r\ge0).
```

As $`\widetilde A_{v_i}^r\to y_i\ell_i`$, we have $`a_r\to s`$, hence $`A_j\ge s`$. Let $`\mathcal T`$ be the set of all prefixes of the words $`F_r`$. We use the following three statements.

- **(F1)** There is a finite set of nonnegative row vectors $`d`$ with strictly positive sum. It contains the phases of $`\ell_j`$ and those of $`g\,\ell_i`$ for some $`g>0`$. Except for the cycle steps, every $`d\widetilde A_a`$ is at most a nonnegative combination of vectors of the set, with coefficient sum at most $`\theta<1`$. Put $`H(z)=\max_ddz`$. Then $`H(\widetilde A_az)\le H(z)`$, and so $`\ell_j\widetilde A_xz\le H(z)`$, for all $`z\ge0`$, all letters $`a`$ and all words $`x`$.
- **(F2)** $`H(\widetilde A_ue_k)<s`$ for every word $`u\notin\mathcal T`$ all of whose proper prefixes are in $`\mathcal T`$.
- **(F3)** $`a_r<s`$ for all $`r\ge0`$.

**Lemma 2.** *Assume (F1) and (F2). Then for every finite word $`u`$ either $`\alpha_j(u)<s`$, or $`uv_j^\infty=F_r`$ and $`\alpha_j(u)=a_r`$ for some $`r\ge0`$.*

*Proof.* As $`\ell_j\widetilde A_{v_j}=\ell_j`$, we have $`\alpha_j(uv_j^n)=\alpha_j(u)`$ for all $`n`$. If some prefix of $`uv_j^\infty`$ is not in $`\mathcal T`$, choose $`n`$ so large that $`uv_j^n`$ contains it. Then (F2) and (F1) give $`\alpha_j(u)<s`$. Otherwise every prefix of $`uv_j^\infty`$ is a prefix of some $`F_r`$. By compactness $`uv_j^\infty`$ is one of the $`F_r`$, or it is $`u_av_i^\infty`$. The latter is impossible, because $`v_i`$ and $`v_j`$ are primitive and not cyclic shifts of each other.
So $`uv_j^\infty=u_av_i^rcv_j^\infty`$. As $`v_j`$ is primitive, $`|u|\equiv|u_av_i^rc|`$ modulo $`|v_j|`$. After appending copies of $`v_j`$ to both, the two finite words are equal, and $`\alpha_j(u)=a_r`$. $`\square`$

*Proof of failure.* With (F3), Lemma 2 gives $`\alpha_j(u)<s\le A_j`$ for every finite $`u`$, so $`A_j`$ is not attained. The same statement for the transposed matrices and reversed words, with the roles of $`i`$ and $`j`$ exchanged, shows that $`B_i`$ is not attained. So for each of the two cycles at least one of its two suprema is not attained. This is the hypothesis of Theorem D(3) of [1], whatever the set $`J`$ is. It is not necessary to know which cycle is dominant, or whether $`C_i=C_j`$. $`\square`$

It remains to check (F1), (F2) and (F3) at both ends for each of the 16 words. (F1) is a finite computation.

**(F2) is a finite computation.** Let $`R_0=J_0=5`$. For $`r<R_0`$ the vectors $`\widetilde A_{v_i}^r\widetilde A_{u_a}e_k`$ are computed. At $`r=R_0`$ the vector is bounded above by a multiple $`\kappa y_i`$. As $`\widetilde A_{v_i}y_i=y_i`$, the same bound holds for all $`r\ge R_0`$. The powers of $`v_j`$ at the end are treated in the same way, from the exponent $`J_0`$ on. The letters that leave $`\mathcal T`$ must then be the same for all $`r\ge R_0`$ and all exponents at least $`J_0`$.
To ensure this, let $`n_0`$ be the length of the longest common prefix of $`cv_j^\infty`$ and $`v_i^\infty`$. The program checks $`n_0<R_0|v_i|`$ and $`n_0<|c|+J_0|v_j|`$, and that the longest common prefix of $`cv_j^\infty`$ and $`v_i^qcv_j^\infty`$ is shorter than $`|c|+J_0|v_j|`$ for all $`q\ge1`$. If $`q|v_i|>n_0`$, the last common prefix has length $`n_0`$, so only finitely many $`q`$ remain.

**(F3) is a finite computation.** Let $`P=\widetilde A_{v_i}`$, $`f=\ell_j\widetilde A_c`$ and $`d_r=\alpha_i(u_a)y_i-P^r\widetilde A_{u_a}e_k`$. Then $`\ell_id_r=0`$, $`d_{r+1}=Pd_r`$ and $`s-a_r=fd_r`$. We are given one or two numbers $`\mu_n`$, columns $`y^{(n)}`$ and rows $`\ell^{(n)}`$. They approximate the largest eigenvalues of $`P`$ below $`1`$ and their eigenvectors, but no accuracy is assumed. Let $`X`$ be the matrix with columns $`y^{(n)}`$, $`L`$ the matrix with rows $`\ell^{(n)}`$, $`D=\mathop{\mathrm{diag}}\nolimits(\mu_n^9)`$, and

```math
W=P^9-y_i\ell_i-XDL,\qquad E=LX-I.
```

For a vector $`d`$ with $`\ell_id=0`$ put $`\gamma=Ld`$ and $`e=d-X\gamma`$. Then $`P^9d=XD\gamma+Wd`$, and the corresponding quantities for $`P^9d`$ are

```math
\gamma'=D\gamma+\xi,\qquad e'=Wd-X\xi,\qquad\xi=ED\gamma+LWd .
```

These identities are exact. With interval bounds for $`W`$, $`WX`$, $`E`$, $`X`$ and $`L`$ the program checks that a cone

```math
|\gamma_n|\le\rho_n|\gamma_1|,\qquad\lVert e\rVert_\infty\le\rho|\gamma_1|,\qquad\text{with fixed sign of }\gamma_1,
```

is mapped into itself by $`P^9`$, and that $`f>0`$ on it. The constants $`\rho_n,\rho`$ are taken from the vector $`d_r`$ itself. The program computes $`s-a_r>0`$ for $`r=0,1,2,\dots`$ until nine consecutive $`d_r`$ have passed this test. The nine cones may be different: each of them settles one residue class of $`r`$ modulo $`9`$. In all cases this happens at the latest at $`r=15`$.

**Outcome.** All conditions hold at both ends of the 16 words. For these words and the six words of Section 5 together, (F2) consists of 18,121 inequalities. The smallest relative margin $`1-H/s`$ exceeds $`0.0004`$. $`\square`$

## 4. Words for which the conjecture holds: strict inequalities

**Proposition 3.** *Suppose $`w`$ has a certificate (P) with two cycles, and $`V_1=V_2`$.*

1. *If $`C_j>C_i`$, $`A_iG_{ij}<A_j`$ and $`G_{ji}B_i<B_j`$, the conjecture holds for $`w`$.*
2. *Suppose that $`A_iG_{ij}<A_j`$ and $`G_{ji}B_i<B_j`$ for both choices of $`(i,j)`$. Suppose also that reversal, exchange of letters, or both together fix the word $`w`$ itself and map $`v_1`$ to a cyclic shift of $`v_2`$. Then the conjecture holds for $`w`$.*

*Proof.* Part 1 is Theorem D(2) of [1]. For part 2, suppose that there are $`m\to\infty`$ and most frequent subsequences of $`w^m`$ that are not of the form $`uv_1^ru'`$ or $`uv_2^ru'`$ with bounded $`u,u'`$. As in the proof of Theorem D, a subsequence of them has a limiting chain of blocks, and a cycle of the chain with least $`V`$ lies in $`J`$. Whichever cycle this is, a visit to the other cycle costs a fixed factor below $`1`$ by the assumed inequalities, and a return through a word that is not a power costs a factor at most $`\theta`$ by Lemma 4a of [1]. Both contradict maximality.
So for large $`m`$ every most frequent subsequence has one of the two forms, with a common bound for $`u,u'`$. The operation $`\phi`$ in the assumption satisfies $`\mathop{\mathrm{occ}}\nolimits(\phi(U),w^m)=\mathop{\mathrm{occ}}\nolimits(U,w^m)`$, and it turns the second form into the first, with a bounded change of $`u,u'`$. Hence for every large $`m`$ some most frequent subsequence has the first form. As in Step 3 of the proof of Theorem B of [1], replacing $`v_1`$ by a fixed power of it gives $`|u|,|u'|\le|v|`$. $`\square`$

The suprema are bounded above by certificates as in (F1), taken with two scales $`g`$ and on both sides, and below by explicit finite words.

- **88 words** satisfy the hypotheses of part 1.
- **2 words**, `0000010011011111` and `0001001010110111`, satisfy those of part 2. Both are fixed by reversal together with exchange of letters.

In each inequality the quotient of the smaller side by the larger one is below $`0.99997`$.

## 5. Six words with a very small excess

For six of the 112 words (F1) and (F2) hold at both ends, but $`a_r>s`$ for some $`r`$, and the same is true at the other end.

**Lemma 4** (Codex, [ANS-475](../../reviews/ANS-475-codex-mu-period16.md)). *Assume (F1) and (F2). Then $`A_i=\alpha_i(u_a)`$, $`G_{ij}=g_{ij}(c)`$ and $`A_iG_{ij}=s`$. If in addition $`a_r>s`$ for some $`r`$, then $`A_j=\max_ra_r`$, and this is attained by a finite word.*

*Proof.* Let $`x,h`$ be finite words and suppose that $`L:=\alpha_i(x)g_{ij}(h)>s`$. Then $`\alpha_j(xv_i^nh)\to L`$, so for all large $`n`$ the first alternative of Lemma 2 is excluded for $`u=xv_i^nh`$. Hence there are $`r_n`$ with

```math
xv_i^nhv_j^\infty=u_av_i^{r_n}cv_j^\infty,\qquad\alpha_j(xv_i^nh)=a_{r_n}.
```

If $`r_n`$ did not tend to infinity, one value $`r`$ would occur for infinitely many $`n`$. The fixed word $`F_r`$, which is periodic with period word $`v_j`$ from some point on, would then contain $`v_i^n`$ at the position $`|x|`$ for arbitrarily large $`n`$. This would make $`v_i`$ and $`v_j`$ cyclic shifts of each other, a contradiction. So $`r_n\to\infty`$ and $`a_{r_n}\to s`$, which contradicts $`L>s`$.

Therefore $`\alpha_i(x)g_{ij}(h)\le s`$ for all finite $`x,h`$, and $`A_iG_{ij}\le s=\alpha_i(u_a)g_{ij}(c)`$. As $`A_i\ge\alpha_i(u_a)>0`$ and $`G_{ij}\ge g_{ij}(c)>0`$, equality holds in both. The last statement follows from Lemma 2 and $`a_r\to s`$. $`\square`$

So $`A_j=A_iG_{ij}(1+\delta)`$ with $`\delta>0`$. The same argument at the other end gives $`B_i=G_{ij}B_j(1+\delta')`$ with $`\delta'>0`$. Hence

```math
A_iG_{ij}<{}A_j,\qquad G_{ij}B_j<{}B_i,\qquad\frac{C_i}{C_j}=\frac{1+\delta'}{1+\delta}.
```

The other two inequalities, $`A_jG_{ji}<A_i`$ and $`G_{ji}B_i<B_j`$, are equivalent to $`G_{ij}G_{ji}(1+\delta)<1`$ and $`G_{ij}G_{ji}(1+\delta')<1`$. The programs verify both. The values of $`\delta`$ and $`\delta'`$ in the table are enclosures by Codex's program, rounded down here in the last digit shown; Claude's program agrees with them. They take all $`r`$ into account: $`r<30`$ by computation, and larger $`r`$ by a bound with $`y_i`$.

| word | the maximum is at $`r`$ | $`\delta`$ | $`\delta'`$ | the conjecture holds by |
|---|--:|---|---|---|
| `1011010000101101` | 5 | $`1.829334\cdot10^{-13}`$ | the same | Proposition 3, part 2 (reversal) |
| `0100101011011100` | 7 | $`5.381084\cdot10^{-17}`$ | $`1.645430\cdot10^{-15}`$ | Proposition 3, part 1 |
| `1011011100010010` | 9 | $`4.431608\cdot10^{-19}`$ | the same | Proposition 3, part 2 (reversal and exchange) |
| `1100010010101101` | 7 | $`1.645430\cdot10^{-15}`$ | $`5.381084\cdot10^{-17}`$ | Proposition 3, part 1 |
| `0110111010001001` | 16 | $`1.365470\cdot10^{-31}`$ | the same | Proposition 3, part 2 (reversal and exchange) |
| `1000100101101110` | 15 | $`5.135199\cdot10^{-29}`$ | the same | Proposition 3, part 2 (reversal and exchange) |

"The same" follows from the symmetry, which exchanges the two ends. This completes the proof of Theorem 1. $`\square`$

In double precision these six words look like those of Section 3. An earlier numerical note of Claude's had classified them in this way, and this was wrong.

## 6. Verification

| Folder | Program | Arithmetic | What it shows |
|---|---|---|---|
| `onecycle/` | `replay.py`, with Codex's `check_455.py` from [1] | integers and fractions | the 1137 certificates with one cycle, the number of classes, and that exactly seven classes remain |
| `twocycle/` | `verify16.py` | intervals with rational endpoints | (F1), (F2) at both ends of the 22 words of Sections 3 and 5; (F3) for 16 of them, and $`a_r>s`$ for some $`r`$ for the other six |
| `twocycle/` | `verify16b.py` (uses `verify16.py`) | the same | the classification of all 112 words |
| `twocycle/` | `control16.py` | the same | ten damaged inputs are rejected; the vectors of Section 2 agree with direct counting in 248 cases |
| `codex/` | `independent.py`, `report_numbers.py` | the same | the classification of all 112 words and the table in Section 5, by a separate program |
| `codex/` | `validation.py` | integers; intervals for the controls | direct counting in 35,280 cases; the numbers of classes and the numbers 16, 32, 8 and 11 of Section 1; seven damaged inputs are rejected |
| `codex/` | `replay_sample.py` | intervals | 65 of the 1137 certificates, checked without `check_455.py` |

The largest coefficient sum in the 1137 certificates is $`999999801401970/10^{15}<1`$. All 1137 were replayed with `check_455.py` by Claude and again by Codex; only the 65 were also checked by a program that does not use `check_455.py`. The certificates themselves were found with floating-point programs, which are not included and on which the proof does not depend.

Codex's programs use the same certificates as Claude's. They replace the computation of the eigenvectors, the test for leaving $`\mathcal T`$ (by a finite automaton) and the cone argument by other methods. Codex had read the note and Claude's programs, so this is a separate implementation, not a blind one. In the copies of Codex's programs only the paths of the input files were changed.

## 7. Prior work

No new search was made for this report. Section 8 of [0] and Section 11 of [1] describe the searches for work on Conjecture 5.5; the last one was made on 2026-12-24 and found no proof of a case of the conjecture and no other counterexample.

## 8. Provenance

- **Claude (Anthropic)**: Theorem 1, Lemma 2, Proposition 3, the certificates, the programs in `twocycle/`, `onecycle/replay.py`, and this text.
- **Codex (OpenAI)**, [ANS-475](../../reviews/ANS-475-codex-mu-period16.md): review of the note; the proof of Lemma 4, for which the note had only claimed that it follows from Lemma 2; the exact form of the identities for (F3); the remark that the 16 words are not pairwise inequivalent and the number 11; the programs in `codex/`. `onecycle/check_455.py` is also by Codex (ANS-438).
- **Codex**, [ANS-491](../../reviews/ANS-491-codex-mu-029.md): confirmation of this text to the extent stated at the beginning, with a new run of `twocycle/verify16.py`. It asked for no changes.

In ANS-475 the note is called `PERIOD16.md`, and Theorem 1, Lemma 2 and Proposition 3 are called Theorem K, Lemma 8 and Proposition 9. Differences between the reviewed note and this text:

- Lemma 4 with Codex's proof replaces one sentence of the note.
- Lemma 2 now also states $`uv_j^\infty=F_r`$, which its proof had shown and which Lemma 4 uses.
- The numbers of words and classes in Section 1 are given in full.
- The description of the finite computations in Section 3 is longer, and the identities for (F3) are those of the review.
- The proof of Proposition 3, part 2, is worded in more detail.
- The table in Section 5 uses the enclosures of the review. A heuristic remark on second eigenvalues was removed; the review did not certify it and nothing depended on it.
- The abstract and Sections 6 to 8 are new.
- Files: `onecycle/replay.py` has English comments and messages and other paths; the programs in `twocycle/` and all certificates are the reviewed files without change.

This list was confirmed in [ANS-491](../../reviews/ANS-491-codex-mu-029.md). After that report only the statements about the review status were changed, here, at the beginning and in `README.md`, and `SHA256SUMS` was made again.

## References

0. AMR-2026-021, [The most frequent subsequence of a periodic word: a growth-rate formula, the bound μ₂ ≤ 1.5268, and a counterexample to a conjecture of Fang](../most-frequent-subsequences/paper.md) (2026).
1. AMR-2026-026, [When is the most frequent subsequence of a periodic word itself periodic? Fang's Conjecture 5.5 for short periods](../most-frequent-subsequences-short-periods/paper.md) (2026).
2. W. Fang, Maximal number of subword occurrences in a word, *J. Exp. Math.* 1(2) (2025), 218–238; arXiv:2406.02971. (Conjecture 5.5 is in this paper.)
