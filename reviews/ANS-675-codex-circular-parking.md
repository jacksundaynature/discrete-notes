| Item | Verdict | Location | Finding |
|---|---|---|---|
| 1. Lemma A | **PROVED** | `NOTE.md:15–28` | Both exchange relations, the full circuit, and the formal-series iteration are correct. Boundary details are supplied below. |
| 2. Corollary B | **PROVED** | `NOTE.md:30–36` | The box, denominator, identification with \(N_\pi\), evaluations, class sums, and class count are correct. |
| 3. Theorem C | **PROVED** | `NOTE.md:40–51` | Fixing the output and marked positions determines the input skeleton and target \(T\). The selected and remaining gaps then have exactly the asserted freedom. This includes \(m=0\). |
| 4. Choice of gaps | **CORRECT**, with precise interpretation | `NOTE.md:53` | Choose an ordered list of \(m\) distinct gaps using only the marked \(D,E\) skeleton, independently of their lengths. |
| 5. Computation | **NUMERICAL: CONFIRMED** | `NOTE.md:66–81`; `park.py`; `finite.py` | Independently reproduced every row of the table and the stated controls. Also confirmed the finite-box identity through \(m=6\). The submitted series test includes one unused gap, explained below. |
| 6. Limits | **CORRECT** | `NOTE.md:59–62` | The stated limitations are appropriate. Corollary 4 must remain explicitly attached to the original statistic. |
| 7. Literature | **CORRECT but incomplete** | `NOTE.md:85–88` | The Nadeau–Tewari comparison is accurate. Martin gives a direct specialization yielding Lemma A and its finite-box consequence, substantially strengthening the stated comparison. |

The mathematical assertions withstand the attempted refutation. The principal addition needed is the direct connection to Martin’s algorithm. The proof review was not blind; the verification programs were separately written and import none of the submitted programs.

References below use line numbers in the supplied frozen files.

**1. Lemma A**

**The height convention (`NOTE.md:18`).** Interpret a path that attempts a down-step from height \(0\) as having weight zero. Its later factors need not be evaluated. Equivalently, temporarily extend
\[
[a]=\frac{1-t^a}{1-t}
\]
to all integer \(a\) as a Laurent polynomial: every path reaching a negative height has already acquired a factor \([0]\), so its entire product is zero. Either convention makes the displayed expression unambiguous.

For every contributing summand, all factors are ordinary polynomials. Thus
\[
V(c,T)=\sum_{n\ge0}t^n\prod_i[n+b_i]
\]
belongs to \(\mathbb Z[[t]]\): its coefficient of \(t^N\) receives contributions only from \(n\le N\).

**Relation (a), including height \(0\) (`NOTE.md:20`).** Suppose the height immediately before the adjacent pair \(ED\) is \(h\). The three local contributions are
\[
ED:\ [h+1],\qquad DE:\ [h],\qquad
\text{deleted pair}:\ 1.
\]
All three have the same entering and exiting height, and all other factors agree. Hence
\[
V(c,T)=tV(c',T)+V(c'',T)
\]
follows from \([h+1]=t[h]+1\).

At \(h=0\), this reads \(1=t\cdot0+1\), exactly as required. If a path was already inadmissible before this pair, it contributes zero to all three expressions.

**Relation (b), including its ranges (`NOTE.md:22`).** Write the word after \(T\) as \(D\rho\). Then \(\rho\) contains \(m\) letters \(E\) and \(m-1\) letters \(D\), so its net height change is \(+1\).

Let \(f(a)\) be the product of the down-step factors inside \(\rho\) when \(\rho\) starts at height \(a\), with the zero-path convention above. The initial \(D\) contributes \([n]\); its \(n=0\) summand is zero. Therefore
\[
\begin{aligned}
V(c,T)
 &=\sum_{n\ge1}t^n[n]f(n-1)\\
 &=t\sum_{a\ge0}t^a[a+1]f(a).
\end{aligned}
\]
After moving that \(D\) across \(T\), the word after \(T\) is \(\rho D\). Starting \(\rho\) at height \(a\), it ends at height \(a+1\), so the last \(D\) contributes \([a+1]\). The last sum is consequently \(tV(c',T)\).

This checks all the requested boundary cases:

- The original range is \(n\ge1\); the new range is \(a\ge0\).
- Heights inside \(\rho\) agree after \(a=n-1\).
- The final height before the moved \(D\) is \(a+1\).
- If \(\rho\) begins with \(D\), then \(f(0)=0\); no extra term appears.
- An empty \(\rho\) cannot occur here: for \(m\ge1\), it has length \(2m-1\) and contains \(m\) letters \(E\). For \(m=1\), it is exactly \(E\).
- For \(m=0\), relation (b) is unnecessary; the circle consists only of \(T\).

**Moving one \(D\) around the circle (`NOTE.md:24–26`).** Keep track of the particular labelled \(D\) being moved. Crossing another \(D\) merely exchanges labels: the unlabelled word and its weight do not change. Crossing each of the \(r=m+1\) letters \(E\), including \(T\), contributes a continuation factor \(t\).

At a non-\(T\) letter \(E\), relation (a) additionally gives the deletion term. At \(T\), relation (b) gives only the continuation term. Thus precisely the terms with \(E_{(k)}=T\) are omitted.

After the complete circuit—including any necessary exchanges with other \(D\)’s—the labelled circular arrangement returns to its starting arrangement. In each deletion branch, the relative order of all undeleted letters is unchanged. Consequently,
\[
(1-t^r)V(c,T)
 =
\sum_{\substack{0\le k<r\\E_{(k)}\ne T}}
t^kV(c-D-E_{(k)},T)
\]
is correct even when other \(D\)’s intervene.

Since \(1-t^r\) is invertible in \(\mathbb Z[[t]]\), expansion gives exactly
\[
V(c,T)=
\sum_{\substack{k\ge0\\E_{(k\bmod r)}\ne T}}
t^kV(c-D-E_{(k\bmod r)},T).
\]
This is a valid formal-series identity, not an analytic convergence argument.

**Iteration and arbitrary processing order (`NOTE.md:26–28`).** At each stage, choosing the summand indexed by \(k\) means skipping exactly \(k\) currently remaining \(E\)’s and deleting the next one. This is the parking rule, including repeated circuits. Excluding deletion of \(T\) at every stage is equivalent to leaving \(T\) as the final survivor.

After all \(m\) deletions, the remaining circle is \(T\), whose \(V\) equals \(1/(1-t)\). Hence
\[
V(c,T)=\frac1{1-t}
\sum_{x:T(c,x)=T}t^{|x|},
\]
which proves Lemma A.

The same argument works for every prescribed processing order. It proves equality of generating functions, not equality of the survivor for the same fixed labelled vector under different orders. For finite boxes, bounds attach to the processing stage.

**2. Corollary B**

At stage \(i\), precisely
\[
r_i=m+2-i
\]
letters \(E\) remain. Write
\[
x_i=a_i+r_iq_i,\qquad
0\le a_i<r_i,\quad q_i\ge0.
\]
Replacing \(x_i\) by \(a_i\) leaves the deletion unchanged and therefore leaves every subsequent remaining set unchanged. This proves the claimed box
\[
0\le a_i\le m+1-i
\]
and the independent factor
\[
\prod_{i=1}^m\frac1{1-t^{r_i}}
=\prod_{k=2}^{m+1}\frac1{1-t^k}.
\]

If \(F_T(t)\) denotes the finite-box polynomial for survivor \(T\), Lemma A gives
\[
\frac{F_T(t)}{\prod_{k=2}^{m+1}(1-t^k)}
=(1-t)V(c,T).
\]
Comparison with AMR-2026-074, Lemma 2, equation at `paper.md:94`, yields
\[
F_T(t)=N_\pi(t).
\]
This proves the coefficient positivity as well.

For \(t=1\), count finite-box choices rather than substituting into the infinite series. To preserve \(T\), the successive deleted services can be chosen in
\[
m(m-1)\cdots1=m!
\]
ways. At each stage, every remaining service corresponds to exactly one residue. Thus \(N_\pi(1)=m!\).

Every vector in the box has exactly one survivor, so
\[
\sum_{T}N_{\pi_T}(t)
=\prod_{i=1}^m[r_i]=[m+1]!.
\]

The distinctness argument at `NOTE.md:36` is correct. A nontrivial rotational symmetry would express the circular word as repeated copies of a shorter word. The repetition count would divide both \(m\) and \(m+1\), which is impossible. Therefore the \(m+1\) choices of \(T\) give distinct words.

These classes partition all balanced words: the class of \(\pi\) is determined by the circular word \(E\pi\). Every class has size \(m+1\), so their number is
\[
\frac1{m+1}\binom{2m}{m}=C_m.
\]
All assertions also hold at \(m=0\), with empty products and \(0!=1\).

**3. Theorem C**

Here is the full justification of “fix the word \(c_0\) and the \(2m\) positions, then sum” at `NOTE.md:49–51`.

Fix an output configuration \(c_0\), and a legal set \(P\) of marked output positions containing \(m\) letters of each kind. Let \(\pi\) be their subword. Sets whose marked subword is unbalanced have no preimages and no corresponding closed trace contribution.

Form the oriented circle represented by \(E\pi\). The cycle lemma gives exactly one distinguished \(E\), call it \(S\), such that reading after \(S\) gives a ballot word \(\pi_0\). Indeed, assigning \(D=+1\), \(E=-1\), the sequence \(\pi_0E\) has total \(-1\), with all proper partial sums nonnegative.

Thus the following data are uniquely determined:

1. The input marked word \(\pi_0\).
2. The input \(D,E\) skeleton: replace the letters at \(P\) by \(\pi_0\), preserving the unmarked letters.
3. The target \(T\) in the circle \(c=E\pi_0\): it is the \(E\) corresponding to the leading \(E\) in the representation \(E\pi\).

The aperiodicity proved above ensures that this circular identification has no ambiguity.

Now choose the gaps immediately before the input letters \(D_i^*\). They are \(m\) distinct gaps of this reconstructed input skeleton. Assigning their lengths is exactly assigning \(x\in\mathbb Z_{\ge0}^m\). The output marked word is \(\pi\) precisely when \(T(c,x)=T\). Every other gap can have any nonnegative length, independently.

There are \(L+1\) gaps altogether, hence \(L+1-m\) free gaps. The generating function of these preimages is
\[
\begin{aligned}
\frac{\sum_{x:T(c,x)=T}t^{|x|}}
     {(1-t)^{L+1-m}}
&=\frac{(1-t)V(c,T)}
        {(1-t)^{L+1-m}}\\
&=\frac{(1-t)^mV(c,T)}{(1-t)^L}.
\end{aligned}
\]

There is no problem caused by changing the marked letters from \(\pi_0\) to \(\pi\). The gap selection is made on the uniquely reconstructed **input** skeleton. Whether the output letter at the same position is \(D\) or \(E\) is irrelevant.

To identify this contribution with \(W_{c_0,m}\), expand the trace definition in AMR-2026-074. Select \(m\) letters \(D\) to act as \(uB\) and \(m\) letters \(E\) to act as \(A\); all other choices act as identities. For marked subword \(\pi\), their contribution is
\[
\sum_{n\ge0}t^n\prod_i(1-t^{n+b_i})
=(1-t)^mV(c,T).
\]
Division by \((1-t)^L\) gives exactly the preceding preimage generating function. Summing over the legal marked positions proves Theorem C.

The map preserves the number \(d\) of \(D\)’s because both \(\pi_0\) and \(\pi\) contain \(m\) of each letter.

For \(m=0\), no positions are marked and no gaps are selected. Here
\[
V=\frac1{1-t},
\qquad
W_{c_0,0}(t)=\frac1{(1-t)^{L+1}},
\]
which is exactly the generating function of the \(L+1\) unrestricted gaps.

**4. The choice of gaps**

The assertion at `NOTE.md:53` is correct with this precise formulation:

> For each marked \(D,E\) skeleton, choose an ordered list of \(m\) distinct gaps, using only that skeleton. Assign the selected gap lengths to \(x_1,\ldots,x_m\).

The selector may depend on the letters, their positions, and the marks. It must be independent of the gap lengths.

For fixed output and marked positions, the argument above reconstructs the input skeleton before considering any gap lengths. The selected gaps are therefore fixed, and their lengths and all remaining lengths are independent coordinates.

This covers both stated choices. Reusing a gap or selecting according to its length would not be covered by the assertion.

**5. Independent computation and audit of the submitted programs**

**Numerical evidence.** The independently written files are `verify.py`, `verify_m6.py`, and `verify_exact.py` in the designated working folder. Outputs are `verification.log`, `results-all.json`, `verification-m6.log`, and `verification-exact.log`.

The main command was:

```text
python3 verify.py all
```

It completed with zero assertion failures. The additional two programs also completed successfully.

For Lemma A, I directly enumerated vectors of each total degree and compared with \((1-t)V\), calculated by enumerating admissible height paths.

| \(m\) | Checked through degree | Balanced words | Left matches | Reversed \(D\)-order matches | Right matches |
|---:|---:|---:|---:|---:|---:|
| 1 | 12 | 2 | 2 | 2 | 0 |
| 2 | 12 | 6 | 6 | 6 | 2 |
| 3 | 10 | 20 | 20 | 20 | 0 |
| 4 | 7 | 70 | 70 | 70 | 8 |
| 5 | 5 | 252 | 252 | 252 | 0 |

The first four rows reproduce `NOTE.md:68` exactly.

For Corollary B, the complete finite boxes agreed for every balanced word through \(m=5\), including the evaluations and class sums. I checked every processing order through \(m=4\), and the forward and reverse orders at \(m=5\). A supplementary enumeration confirmed all \(924\) words at \(m=6\), using the \(132\) ballot representatives and their \(665{,}280\) finite-box vectors.

To avoid relying only on truncated series for \(N_\pi\), `verify_exact.py` also calculated the numerator by a finite rational expansion. If \(a=\max(0,1-\min b_i)\), then
\[
V=
\frac1{(1-t)^m}
\sum_{S\subseteq\{1,\ldots,m\}}
\frac{(-1)^{|S|}
t^{(|S|+1)a+\sum_{i\in S}b_i}}
{1-t^{|S|+1}}.
\]
Multiplying by \(\prod_{k=1}^{m+1}(1-t^k)\) and performing exact polynomial division gives the full numerator. These calculations agreed through \(m=6\).

For Theorem C, I generated cyclic representatives from sign patterns and excess compositions and evolved them by the simultaneous rule (1.1). I then oriented each representative using the final token signs and verified that its final token word was \(-+^{\ell-1}\). The encoding was implemented separately from the submitted code. Expected configuration weights came from direct matrix-step expansion of the trace, not from parking or the counting formula.

| \(\ell\) | \(J_-\) bound | Restriction | Start words | Cases \(m=0,1,2,3\) | Wrong cases: before \(D_i^*\) | Wrong cases: first \(m\) gaps | Wrong cases: right |
|---:|---:|---|---:|---|---:|---:|---:|
| 3 | 6 | all \(d\) | 56 | \(14,0,0,0\) | 0 | 0 | 0 |
| 4 | 7 | all \(d\) | 600 | \(24,8,0,0\) | 0 | 0 | 8 |
| 5 | 5 | all \(d\) | 1,764 | \(24,12,0,0\) | 0 | 0 | 12 |
| 6 | 4 | all \(d\) | 5,292 | \(25,15,5,0\) | 0 | 0 | 20 |
| 7 | 2 | all \(d\) | 3,696 | \(18,12,6,0\) | 0 | 0 | 18 |
| 8 | 4 | \(d=3\) | 57,750 | \(5,5,5,5\) | 0 | 0 | 15 |

Thus every number in `NOTE.md:74–79` is correct. In the last row, the numbers of start words for \(m=0,1,2,3\) were respectively
\[
6{,}600,\quad29{,}700,\quad19{,}800,\quad1{,}650.
\]
Across the table, I checked \(69{,}158\) start words and \(183\) cases.

A “wrong case” means that at least one configuration coefficient differs for that \((d,j,m)\). The control does not assert that every configuration or every individual word is wrong. With this meaning, the claim that the rightward control fails every \(m>0\) case is confirmed.

The example at `NOTE.md:55` also checks: its encoding has skeleton \(DDEE\), all four letters marked, gaps \((2,0,0,0,0)\), and output \(EDDE\).

**What the submitted programs actually test.**

- `park.py:8–20` implements the stated skip-and-delete rule, with the correct direction and reduction modulo the number of remaining services.
- `park.py:22–34` uses compositions into **\(m+1\)** parts, although parking reads only \(m\) coordinates. The unused coordinate contributes \(1/(1-t)\). Thus the program compares
  \[
  \frac1{1-t}\sum_{x:T(c,x)=T}t^{|x|}
  \quad\text{with}\quad
  \frac{N_\pi(t)}{\prod_{k=1}^{m+1}(1-t^k)}=V(c,T).
  \]
  This is an equivalent test of Lemma A, not an erroneous extra parameter. Its aggregation over ballot representatives is valid because each output belongs to exactly one class.
- `finite.py:3–11` directly enumerates the asserted finite box and checks the resulting polynomials against \(N_\pi\). It also checks distinct rotations and one ballot representative per class.
- `park.py:36–46` implements both gap selectors and the replacement of marked letters.
- `park.py:55–72` compares the complete output distributions with trace weights, case by case.
- The imported helper’s `final_tokens` and `start_words` functions use the simultaneous update (1.1), including the token shift. Its `weights` function expands \(D=1+uB\), \(E=1+A\) directly.

Therefore the programs do test the assertions of Section 4, with the extra-free-gap explanation needed for the series test.

All nine entries in the supplied `SHA256SUMS` matched. Computations ran sequentially. The largest recorded peak resident memory was \(37{,}896{,}192\) bytes, below 2 GB. The requested `nice` adjustment was denied with `setpriority: Operation not permitted`; no alternative priority-setting method was attempted. An attempted `RLIMIT_AS` cap also raised `ValueError`; the completed enumerations used the small measured memory reported above.

**6. Limits and wording**

The limitations at `NOTE.md:59–62` are correct.

- The construction supplies a uniform explicit statistic with the required weighted fibres. It does not identify the parking trajectories with trajectories under (1.1).
- The correspondence of the \(m+1\) original \(E\)’s with positive-run endpoints follows from the encoding, including its deleted closing separator. This is a statement about the encoding.
- The statistic is not unique.
- At \(m=1\), the new rule gives
  \[
  \pi=DE\iff x_1\text{ is odd},\qquad
  \pi=ED\iff x_1\text{ is even}.
  \]
  It consequently differs from the original comparison of two gaps.

For example, the encoded word
\[
D^*\,t\,E^*
\]
has first gaps \(0,1\). The old statistic gives \(DE\), whereas the parking statistic gives \(ED\). Thus Corollary 4 cannot describe the new statistic.

The sentence at line 62 saying that Corollary 4 may remain is acceptable only if it remains explicitly a result about the original statistic. Carrying its wording over while redefining “the statistic” globally would be incorrect.

Likewise, “no table or choices” at line 59 is accurate for the specified deterministic rule. It should not be read as uniqueness among all statistics with the same fibres.

**7. Literature**

**Nadeau–Tewari (`NOTE.md:85`): CORRECT.** Remark 2.1 of *Remixed Eulerian numbers* states the cited cyclic sum rule. Its source is indeed Proposition 5.3 of the earlier paper, arXiv:2106.03828, which I also checked. Their classes come from rotations of a weak composition with an appended zero; class sizes vary. They are not the fixed-size classes of balanced words used here. Both right-hand sides are \(q\)-factorials; the distinction is their parameter and indexing, rather than a different algebraic kind of expression. [Remixed Eulerian numbers](https://arxiv.org/pdf/2208.04128), [earlier Proposition 5.3](https://arxiv.org/pdf/2106.03828).

Their Section 4.2, equation (4.4), also gives the \(q\)-hit generating function underlying the specialization
\[
N_\pi(t)=\sum_h t^hH_h(\lambda,t)
\]
already recorded in AMR-2026-074. This accounts for known polynomial positivity, but does not by itself identify the note’s parking fibres or class sum. I found no direct derivation from their cyclic sum rule alone. [Section 4.2](https://arxiv.org/pdf/2208.04128).

**Martin (`NOTE.md:86`): CORRECT but substantially incomplete.** Reflect the circle, put arrivals at \(D\)-sites and services at \(E\)-sites, and take \(k_1=m,k_2=1,q=t\). This is exactly Algorithm 1. Section 4.2 includes its repeated-tour geometric version. For fixed arrivals and services, the proof of Theorem 1.1 identifies its law with the queue weights; Lemma 4.2 gives normalization \(1/(1-t)\). [Algorithm 1 and Section 4.2](https://arxiv.org/pdf/1810.10650).

Let \(n\) be the queue length at unused service \(T\). Reversing time gives the note’s height path. Equal upcrossing and downcrossing counts at each level identify the used-service product, giving
\[
\Pr(T)=(1-t)\sum_{n\ge0}t^n
             \prod_i(1-t^{n+b_i})
       =(1-t)^{m+1}V(c,T).
\]
Independent geometric parking labels give
\[
\Pr(T)=(1-t)^m
       \sum_{x:T(c,x)=T}t^{|x|}.
\]
Cancellation proves Lemma A; residue reduction proves the finite-box identity
\[
\Pr(T)=\frac{N_\pi(t)}{[m+1]!}.
\]
The arbitrary arrival order covers `NOTE.md:28`. The rational identities imply their formal-series versions.

Thus Lemma A and the parking part of Corollary B are direct specializations of Martin’s conditional queue construction. This does not identify parking with the sign dynamics; Theorem C additionally uses the specific encoding of Theorem 1.

**Search record.** Searches were conducted on 2026-12-25 JST. I read the relevant parts of arXiv:2208.04128, arXiv:2106.03828, and arXiv:1810.10650. Supplementary web-index searches included:

- `"Remixed Eulerian numbers" "cyclic"`;
- `"Stationary distributions of the multi-type ASEP" queue unused services q`;
- `"circular parking" "q" "queue" Martin`;
- `"q" "cyclic" "parking" "hit numbers"`;
- site-restricted searches of OEIS, `the-omega-institute/trureturing`, and Left to Solve pull requests using parking/cyclic keywords.

These supplementary searches identified no additional direct source. They were not exhaustive repository or pull-request audits. No novelty conclusion follows from their negative results.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about a working note in Japanese from which Section 4 of version 2 of [AMR-2026-074](../papers/signed-cyclic-words-one-minus-sign/paper.md) is made. The note is not included, and the line numbers refer to it. Lemma A of the note is Lemma 6 of the paper, Corollary B is Corollary 7, and Theorem C is Theorem 3 with the parking rule. The three changes that the report asks for are made: the condition on the choice of the gaps, Corollary 4 only for the comparison statistic, and the attribution to Martin. The programs `park.py` and `finite.py` of the note are now part of `check_words.py`. The programs and logs of the review are not included. Nothing in the report was changed. SHA-256 of the original report: `2ccca31aad24085a9f568786cc7837f79d974f2db9eb020d553aa1edcf7e9a19`.
