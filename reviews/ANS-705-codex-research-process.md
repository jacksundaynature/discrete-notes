# Longest Mean Waiting Times for Binary Patterns with Two Ones

> *Editorial note (2026-12-26; added on publication, not part of the report).* This is not a review but a result of Codex: the theorem for words with two ones, which is the case r = 2 of Theorem 4 of [AMR-2026-082](../papers/extremal-word-waiting-times/paper.md). The next steps 2 and 3 at its end are answered in part by Theorem 4 there. The letter s of this report is N − b in the paper. Claude read the proof, found no error, and confirmed the theorem with a separately written program, `weight.py`. The files `verify_patterns.py`, `verification.log` and `search_audit.md` named in the report are not included. Nothing else was changed. SHA-256 of the original report: `45fb9addf87d77ba9e4d3599bab41e845df3004924a0dbb8022f85fe47a74dfd`.

**Proved.** Among length-\(n\) binary patterns containing exactly two ones, the largest mean waiting time in a fair coin sequence is
\[
\boxed{
2^n+
2^{\lfloor(2n-1)/3\rfloor}+
2^{\lfloor(n+1)/3\rfloor}-2
}
\qquad(n\ge2).
\]
Below I prove the more general result for every coin bias, characterize all maximizing patterns, and disprove a natural repetition guess.

## 1. The question and its research status

Let \(X_1,X_2,\ldots\) be independent bits with
\[
\Pr(X_i=1)=p,\qquad \Pr(X_i=0)=q=1-p,\qquad 0<p<1.
\]
For a binary word \(w=w_1\cdots w_n\), define its first-occurrence time by
\[
T_w=\min\{t\ge n:X_{t-n+1}\cdots X_t=w\}.
\]
The count includes the \(n\) symbols of the first occurrence.

The extremal question is:

> For prescribed length \(n\) and number \(r\) of ones, determine
> \[
> M_{n,r}(p)=
> \max_{\substack{w\in\{0,1\}^n\\|w|_1=r}}\mathbb E_pT_w
> \]
> and characterize every maximizing word.

This is a discrete process on a finite state space: retain the longest suffix of the observed sequence that is a prefix of \(w\), with the complete word as an absorbing state.

**Conjecture/heuristic — research status.** I suspect that the general prescribed-weight classification is not fully settled. I did not recall such a classification, and the bounded searches described below found general overlap methods rather than this extremal result. This does **not** certify that the problem is open, or that the two-one result proved here is new.

**Proved — classical background, recalled from memory and re-proved below.** Expected pattern waiting times can be expressed through prefix–suffix overlaps. I recalled this from the classical autocorrelation and fair-betting approaches. The overlap framework is established in [Guibas and Odlyzko, *String overlaps, pattern matching, and nontransitive games*](https://www.sciencedirect.com/science/article/pii/0097316581900054). Related general calculations appear in [Ostaszewska and Zajkowski](https://arxiv.org/abs/1302.4859). I make no novelty claim for that machinery.

The result here completely resolves the natural subfamily \(r=2\).

## 2. Exact extremum and all equality cases

**Proved — Theorem.** Put
\[
N=n-2,\qquad
s=\left\lfloor\frac{2N}{3}\right\rfloor,\qquad
m=\left\lfloor\frac N3\right\rfloor.
\]
Then, for every \(n\ge2\) and \(0<p<1\),
\[
\boxed{
M_{n,2}(p)=
\frac{1}{p^2q^N}
+\frac{q^{-s}+q^{-m}-1}{p}.
}
\tag{1}
\]

Every word with two ones has a unique representation
\[
w=0^a1\,0^b1\,0^c,\qquad a+b+c=N.
\]
It maximizes the mean waiting time if and only if
\[
\boxed{
b=\left\lceil\frac N3\right\rceil,\qquad
\{a,c\}=
\left\{
\left\lfloor\frac s2\right\rfloor,
\left\lceil\frac s2\right\rceil
\right\}.
}
\tag{2}
\]

Thus the maximizing words are independent of the coin bias. There is one maximizing word when \(s\) is even, and two words, reversals of one another, when \(s\) is odd.

For \(p=q=1/2\), equation (1) becomes the formula displayed at the beginning.

## 3. Proof

### 3.1. Mean waiting time from borders

For a nonempty word \(v\), write
\[
P_p(v)=p^{|v|_1}q^{|v|_0}.
\]
Define the nonempty border lengths of \(w\), including its full length, by
\[
B(w)=\{k\in\{1,\ldots,n\}:w_1\cdots w_k=w_{n-k+1}\cdots w_n\}.
\]

**Proved — Lemma 1.**
\[
\mathbb E_pT_w=\sum_{k\in B(w)}\frac1{P_p(w_1\cdots w_k)}.
\tag{3}
\]

**Proof.** First, the waiting time has finite expectation. Divide the sequence into disjoint blocks of length \(n\). Each block equals \(w\) independently with probability \(P_p(w)>0\). Therefore
\[
\mathbb E_pT_w\le \frac n{P_p(w)}.
\]

Immediately before each toss, until the first occurrence, introduce a new bettor with capital \(1\). Each bettor wagers their entire capital on the successive letters of \(w\). A correct prediction of a symbol having probability \(r\) multiplies the capital by \(1/r\); an incorrect prediction loses everything. Each wager is fair.

Stop all betting at \(T_w\). Let \(G_{T_w\wedge L}\) be the total capital after stopping at time \(T_w\wedge L\). Fairness, summed over these finitely many steps, gives
\[
\mathbb E G_{T_w\wedge L}
=\sum_{t=1}^L\Pr(T_w\ge t)
=\mathbb E(T_w\wedge L).
\tag{4}
\]

Before the first occurrence, no bettor has completed the word. At the stopping time, at most one bettor has each age \(k\in\{1,\ldots,n\}\). Consequently,
\[
0\le G_{T_w\wedge L}
\le \sum_{k=1}^n\frac1{P_p(w_1\cdots w_k)}.
\]
This deterministic finite bound permits dominated convergence on the left of (4); monotone convergence applies on the right.

At \(T_w\), a bettor of age \(k\) survives exactly when the last \(k\) observed symbols equal the first \(k\) letters of \(w\). Since the last \(n\) symbols are \(w\), this is exactly the condition \(k\in B(w)\). Their capital is \(1/P_p(w_1\cdots w_k)\). Taking limits in (4) proves (3). \(\square\)

### 3.2. Complete border classification for two ones

**Proved — Lemma 2.** For
\[
w=0^a1\,0^b1\,0^c,
\]
the proper nonempty border lengths are precisely
\[
\{1,\ldots,\min(a,c)\}
\]
together with the additional length
\[
a+c+1
\quad\text{if and only if}\quad a\le b\ \text{and}\ c\le b.
\tag{5}
\]

**Proof.** A border contains zero, one, or two ones.

A border containing no ones is a common initial and final zero run. Its length can be any integer from \(1\) through \(\min(a,c)\), and no other length.

A proper border cannot contain both ones. Indeed, suppose its length is \(k<n\), and put \(d=n-k>0\). If both copies of the border contain both ones, the first one occurs at position \(a+1\) within the prefix but at position \(a+1-d\) within the suffix. Equality would force \(d=0\), a contradiction.

Finally, suppose a border contains exactly one one. In the prefix, that one has position \(a+1\). In the suffix of length \(k\), it has position \(k-c\). Equality forces
\[
k=a+c+1.
\]
The prefix excludes the second one exactly when \(c\le b\); the suffix excludes the first one exactly when \(a\le b\). Under these two conditions, both copies are \(0^a1\,0^c\), so the border exists. \(\square\)

### 3.3. Reduction to an integer optimization

**Proved — Corollary of Lemmas 1 and 2.** Set
\[
u=\min(a,c),\qquad v=a+c.
\]
Then
\[
\mathbb E_pT_w
=
\frac1{p^2q^N}
+\frac{q^{-u}-1}{p}
+\mathbf 1_{\{\max(a,c)\le b\}}\frac{q^{-v}}p.
\tag{6}
\]
Here we used
\[
\sum_{j=1}^u q^{-j}=\frac{q^{-u}-1}{p}.
\]

**Proved — completion of the theorem.** The first term of (6) is constant over the prescribed-weight family.

First consider words possessing the one-one border in (5). Since
\[
a+c=v,\qquad b=N-v,\qquad a,c\le b,
\]
we have
\[
v\le2b=2(N-v),
\]
and hence
\[
v\le\left\lfloor\frac{2N}{3}\right\rfloor=s.
\]
Also,
\[
u\le\left\lfloor\frac v2\right\rfloor.
\]
Their excess over the constant term is therefore at most
\[
\frac{q^{-v}+q^{-\lfloor v/2\rfloor}-1}{p}.
\tag{7}
\]
Because \(0<q<1\), expression (7) is strictly increasing in the integer \(v\). Its maximum occurs at \(v=s\), with equality only when \(a,c\) are as equal as possible.

These choices are feasible. Writing \(N=3h+r\), \(r\in\{0,1,2\}\), gives respectively
\[
(a,b,c)=(h,h,h),\quad
(h,h+1,h),\quad
(h,h+1,h+1),
\]
with the reversal also allowed in the last case. Moreover,
\[
\left\lfloor\frac s2\right\rfloor
=\left\lfloor\frac N3\right\rfloor=m.
\]

It remains to exclude words without that border. Their excess is at most
\[
\frac{q^{-\lfloor N/2\rfloor}-1}{p}.
\]
But \(s\ge\lfloor N/2\rfloor\), so
\[
q^{-s}+q^{-m}-1
>
q^{-\lfloor N/2\rfloor}-1.
\]
Thus every such word is strictly worse.

This proves both the value in (1) and all equality cases in (2). \(\square\)

## 4. A repetition guess is false

**Conjecture/heuristic — natural guess, now disproved.** For even \(n\), perhaps a maximizing word with two ones can always be chosen as a square \(uu\), where \(u\) contains one one. Repeating a block produces a substantial self-overlap, making this a plausible guess. I am not attributing it to the literature.

**Proved — explicit counterexample.** At length eight,
\[
w=00100100
\]
has border lengths \(1,2,5,8\). For a fair coin,
\[
\mathbb ET_w=2+4+32+256=294.
\]
The four possible squares with two ones have means
\[
\begin{array}{c|r}
\text{Square}&\mathbb ET_w\\ \hline
00010001&272\\
00100010&274\\
01000100&274\\
10001000&272
\end{array}
\]
Therefore no square maximizes at length eight.

**Proved — an infinite family, valid for every bias.** For each integer \(t\ge1\), take
\[
n=6t+2,\qquad
w_t=0^{2t}1\,0^{2t}1\,0^{2t}.
\]
The theorem gives
\[
\mathbb E_pT_{w_t}
=
\frac1{p^2q^{6t}}
+\frac{q^{-4t}+q^{-2t}-1}{p}.
\tag{8}
\]

Every square of this length with two ones has the form
\[
(0^a1\,0^c)^2,\qquad a+c=3t.
\]
Its three zero runs have lengths \(a,3t,c\). Applying (6), its largest possible mean is
\[
\frac1{p^2q^{6t}}
+\frac{q^{-3t}+q^{-\lfloor3t/2\rfloor}-1}{p}.
\tag{9}
\]
Expression (8) is strictly larger than (9), since
\[
4t>3t,\qquad 2t>\lfloor3t/2\rfloor.
\]
Thus the repetition guess fails for infinitely many lengths, uniformly over \(0<p<1\).

## 5. Checks from the definitions

**Numerical — exact finite computations.** I wrote `verify_patterns.py` in the working folder. Its independent waiting-time calculation constructs transitions by literal string comparisons:
\[
\delta(j,x)=
\max\{k:w_1\cdots w_k
\text{ is a suffix of }w_1\cdots w_jx\}.
\]
It then solves, using rational Gaussian elimination,
\[
E_j=1+qE_{\delta(j,0)}+pE_{\delta(j,1)},\qquad E_n=0.
\]
This solver does not use the border classification or the proposed extremum.

The completed checks were:

| Proof component tested | Exhaustive finite check |
|---|---|
| First-occurrence interpretation of the automaton | 11,197 comparisons against direct substring search, for all two-one targets of lengths \(2\)–\(6\), and all histories through length \(n+2\) |
| Waiting-time identity and individual-word formula | 1,430 exact linear systems: all 286 two-one words of lengths \(2\)–\(12\), at five biases |
| Border classification | Literal prefix–suffix comparisons for all 10,660 two-one words of lengths \(2\)–\(40\) |
| Maximum and **all** equality cases | All lengths \(2\)–\(40\), at five biases: 195 extremal comparisons and 53,300 word/bias evaluations |
| Infinite-family square comparison | \(t=1,\ldots,6\), at five biases: 345 square/bias evaluations |

The five biases were
\[
p\in\left\{\frac15,\frac13,\frac12,\frac23,\frac45\right\}.
\]
Every assertion passed. These finite checks support the proofs; they do not replace the arguments for arbitrary \(n\) or real \(p\).

**Numerical — fair-coin examples.** The program obtained the following maxima from literal borders. A second maximizer, where indicated, is the displayed word’s reversal.

| \(n\) | Maximum mean | One maximizing word | Number of maximizers |
|---:|---:|:---|---:|
| 2 | 6 | `11` | 1 |
| 3 | 10 | `101` | 1 |
| 4 | 20 | `0101` | 2 |
| 5 | 42 | `01010` | 1 |
| 6 | 74 | `010010` | 1 |
| 7 | 146 | `0010010` | 2 |
| 8 | 294 | `00100100` | 1 |
| 9 | 550 | `001000100` | 1 |
| 10 | 1,094 | `0001000100` | 2 |
| 11 | 2,190 | `00010001000` | 1 |
| 12 | 4,238 | `000100001000` | 1 |

**Numerical — resources and reproducibility.** The successful verification run took \(3.207\) seconds and reported peak resident memory of \(14{,}696{,}448\) bytes. Only one computing process ran at a time; no `nice` was used. Reproduce it from the working folder with
```bash
python3 verify_patterns.py
```
The captured output is `verification.log`.

**Recorded limitation.** An initial attempt to install a 2 GiB address-space limit failed with `ValueError: current limit exceeds maximum limit`, before any mathematical checks ran. I did not retry that setting or change the environment. The successful run retained a CPU limit and measured resident memory as reported above.

## 6. Prior-work audit and limits

**Conjecture/heuristic — priority assessment.** This should be treated as a complete independent derivation, potentially a rediscovery.

The searches were conducted on **2026-12-26 JST**. Clock readings obtained using `TZ=Asia/Tokyo date` were **09:09:38 JST** before the first batch and **09:13:01 JST** before the final batch. The complete 22-query record is `search_audit.md`.

The targeted checks included:

| Source | Exact search strings |
|---|---|
| General literature | `"expected waiting time" "Hamming weight"`; `"expected waiting time" "fixed composition"`; `"autocorrelation" "fixed weight" words maximum`; `"waiting time" "two ones" pattern` |
| arXiv | `site:arxiv.org "waiting time" "fixed weight"`; `site:arxiv.org "waiting time" "prescribed" pattern` |
| OEIS | `site:oeis.org "waiting" "two" "ones"`; `site:oeis.org "6, 10, 20, 42, 74, 146, 294"` |
| trureturing | `site:github.com/the-omega-institute/trureturing "waiting" "pattern"`; the same repository filter with `"pattern waiting"` |
| Left to Solve pull requests | `site:github.com/lefttosolve2/open-math-agents/pull "waiting" "pattern"`; the same filter with `"pattern waiting"` |

The searches identified classical overlap methods and related period-set enumeration, including [OEIS A005434](https://oeis.org/A005434/internal) and [Rivals, Sweering and Wang](https://arxiv.org/abs/2209.08926). I did not identify a directly relevant prescribed-weight maximizing classification.

These were bounded web-index searches, not complete repository, pull-request, or literature audits. Some returned results ignored the intended domain restriction. A direct open of the main OEIS entry failed; its indexed internal entry was available in the earlier search results. Consequently, the literature’s openness status remains unverified.

## Next steps

1. Check the prescribed-weight theorem against the full classical literature before making any novelty claim.
2. Investigate the same extremal question for exactly three ones, where several distinct proper borders can contain ones.
3. Determine whether maximizing patterns remain independent of the coin bias for larger prescribed weights.
