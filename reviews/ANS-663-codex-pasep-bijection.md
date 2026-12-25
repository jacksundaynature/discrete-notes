# Review ANS-663

Theorem 1, Lemma 3 and Theorem 2 are **PROVED**. The statistic has exactly the stated dependence on a chosen finite table for \(m\ge2\). Two substantive corrections are needed: the identification of \(N_\pi\) as individual Garsia–Remmel \(q\)-hit numbers is **FALSE**, and the reported number of positive-\(m\) cases is **58**, not 126.

All line references below refer to the frozen `NOTE.md`.

| Requested item | Verdict |
|---|---|
| 1. Theorem 1: cycle condition, bijection and count | **PROVED** |
| 2. Lemma 3: factor order, bounds on \(r\), and sum | **PROVED**, with the empty case handled directly |
| 3. Theorem 2, its explicitness and the \(\ell=4\) rules | **PROVED**; one sentence in the corollary’s proof needs correction |
| 4. Non-negativity and the literature identification | Non-negativity **PROVED**; identification as individual \(q\)-hit numbers **FALSE** |
| 5. Computations and control | Main results **NUMERICALLY REPRODUCED**; “126” is **FALSE** |

This was not a blind review. I checked all 12 entries of `SHA256SUMS`, reran `check_stat.py`, and wrote a separate verification program, `independent_check.py`, importing none of the submitted programs. The results below distinguish proofs from finite computations.

**1. Theorem 1 — PROVED (lines 17–28).**

The encoding before imposing the order condition is invertible.

Given a marked word in \(t,D,E\), delete all \(E\)’s to recover the lower sequence. Its \(D\)’s separate the negative places; marked \(D\)’s separate negative runs. Replace every \(t\) or \(D\) in the original word by \(x\), retaining the \(E\)’s, to recover the upper sequence. Its \(E\)’s separate positive places; marked \(E\)’s separate positive runs. Pair the successive negative and positive runs.

This reconstructs a cyclic signed word together with a distinguished first negative run. Empty blocks between separators simply mean zero excess; every reconstructed run still contains at least one place. The reconstruction has
\[
J_-=j,\qquad J_+=j+d,
\]
and hence sum \(\ell-2\).

The cycle condition in line 26 is correct, including its weak inequality. The \(i\)-th marked \(D\) occupies position
\[
\sum_{k\le i}(E_k+a_k)
\]
in the lower sequence. Before the \(i\)-th marked \(E\), precisely \(\sum_{k\le i}F_k\) lower-sequence letters have been inserted. Therefore that marked \(D\) precedes that marked \(E\) exactly when
\[
\sum_{k\le i}(F_k-E_k-a_k)\ge0.
\]
Thus the required order condition is precisely the condition on the proper partial sums of
\[
\delta_k=F_k-E_k-a_k,\qquad
\sum_{k=1}^{m+1}\delta_k=-1.
\]

The uniqueness assertion remains valid for these arbitrary integer \(\delta_k\); no bound such as \(\delta_k\ge-1\) is needed here. To see this directly, put
\[
S_0=0,\qquad S_i=\sum_{k=1}^i\delta_k.
\]
Cut after the **first** occurrence of the minimum among \(S_0,\ldots,S_m\). Subsequent partial sums before wrapping are non-negative relative to that minimum. After wrapping, earlier partial sums exceed the chosen minimum by at least one, compensating for the total sum \(-1\). Conversely, a good cut must occur at this first minimum. Hence exactly one cut works.

Finally, a cyclic start word of sum \(\ell-2\) has a final token word with exactly one minus sign. Rotation equivariance implies that its orbit contains exactly one representative with the specified final word \(w=-+^{\ell-1}\). It also implies that the start word has no nontrivial rotational symmetry.

Consequently, the encoding with the unique good run cut is a bijection to \(\Omega_m(d,j)\). Its inverse is the reconstruction above followed by the unique rotation aligning the final word with \(w\).

The count is therefore
\[
|\Omega_m(d,j)|
=
\frac1{m+1}
\binom dm\binom{L-d}m
\binom Ld\binom{j+L}{L}.
\]
Summing over \(m\) gives Proposition 4.2 of [67], as asserted in line 28. This argument does not use the trace formula.

**2. Lemma 3 — PROVED (lines 32–50).**

The operator convention matters. Line 9 explicitly declares that letters are read in chronological order, so for \(c=c_1\cdots c_L\) its operator product is
\[
\operatorname{Op}(c)=c_L\cdots c_1.
\]
With that convention, \(E\) raises the height and an active \(D\) lowers it. Its factor is \(1-t^{n+b_i}\), where \(b_i\) is the height immediately before the corresponding down step.

For example,
\[
N_{DE}=t,\qquad N_{ED}=1.
\]
Reading \(DE\) as an ordinary left-to-right operator product would interchange these examples. The note’s declared convention is consistent with its formulas and programs; an explicit notation such as \(\operatorname{Op}(c)\) would make this clearer.

The identity (3.1) is correct. After \(k\) factors, write the expansion as
\[
\sum_{i=0}^k C_{k,i}(t){n+i\brack k}_t.
\]
Multiplication by \([n+b]\), with \(r=b-i+k\), sends a term to indices \(i+1\) and \(i\), with coefficient factors
\[
[r],\qquad t^r[k+1-r].
\]
These are non-negative polynomials whenever \(0\le r\le k+1\).

The specified multiplication order establishes these bounds:

- **Positive heights, in increasing order.** After processing a positive value \(b'\), every surviving term has \(i\ge b'\). On the first occurrence of the next value \(b=b'+1\), the boundary case \(i=b-1\) has \(r=k+1\), so the second branch vanishes and the first raises \(i\) to \(b\). Thus \(b\le i+1\), while \(i\le k\), giving \(0\le r\le k+1\).
- **Non-positive heights, in decreasing order.** Write \(c=k-i\). At the first occurrence of \(b=0\), and subsequently when the value decreases by one, the boundary case \(c=-b\) has \(r=0\). The first branch vanishes and the second increases \(c\). After processing \(b\), every surviving term therefore has \(c\ge1-b\). This gives \(r=b+c\ge0\); the upper bound follows from \(b\le0\) and \(i\ge0\).

The necessary absence of gaps in the height values follows from the closed nearest-neighbour path, as stated in line 42. Both branches preserve \(0\le i\le k\).

After all \(m\) factors,
\[
\prod_i[n+b_i]
=\sum_{i=0}^m C_{m,i}(t){n+i\brack m}_t,
\qquad C_{m,i}(t)\in\mathbb Z_{\ge0}[t].
\]
Using
\[
\sum_{n\ge0}t^n{n+i\brack m}_t
=\frac{t^{m-i}}{\prod_{k=1}^{m+1}(1-t^k)}
\]
proves the first assertion, with
\[
N_\pi(t)=\sum_{i=0}^m t^{m-i}C_{m,i}(t).
\]

A path starting at \(n\) that goes below zero necessarily encounters a down step from height zero. Its product contains \([0]\), so its contribution vanishes. This justifies the boundary interpretation in line 50.

The sum argument is also correct and is not circular. For \(m\ge1\), take \(L=2m\), \(d=m\), and extract \(u^m\). Every letter is then active. Theorem A and the already established Theorem 1 give
\[
\frac{\sum_\pi N_\pi(t)}
{(1-t)^m\prod_{k=1}^{m+1}(1-t^k)}
=
\frac{C_m}{(1-t)^{2m+1}},
\]
hence
\[
\sum_\pi N_\pi(t)=C_m[m+1]!.
\]

For \(m=0\), check directly that \(N_{\varnothing}=1\). This avoids applying line 48’s specialization \(\ell=2m+2\) outside the note’s standing assumption \(\ell\ge3\).

The additional computed identity \(N_\pi(1)=m!\) also follows from the proof: at \(t=1\), the two outgoing coefficient factors sum to \(k+1\), so the total coefficient mass is multiplied successively by \(1,2,\ldots,m\).

**3. Theorem 2 and the explicit rules — PROVED (lines 54–66).**

The permutation convention in line 54 is correct. Sorting equal coordinates by decreasing index means that
\[
x_{o_1}\le\cdots\le x_{o_{m+1}}
\]
must be strict precisely where \(o_i<o_{i+1}\). Successive differences therefore give
\[
\sum_{o(x)=o}t^{|x|}
=
\frac{t^{\mathrm{wt}(o)}}{\prod_{k=1}^{m+1}(1-t^k)}.
\]
Summing this identity over all permutations also proves
\[
\sum_o t^{\mathrm{wt}(o)}=[m+1]!.
\]

The existence of \(\tau_m\) follows coefficient by coefficient. At degree \(a\), its domain contains
\[
C_m[t^a][m+1]!
\]
pairs. Lemma 3 supplies exactly this total target multiplicity, distributed among the non-negative integers \([t^a]N_\pi\). Assigning the pairs degree by degree constructs a finite table depending only on \(m\).

For a fixed output word \(c\) and fixed active positions, the gap construction contributes
\[
\frac{N_\pi(t)}
{\prod_{k=1}^{m+1}(1-t^k)}
\frac1{(1-t)^{L-m}}.
\]
The same active positions in the trace contribute
\[
\frac1{(1-t)^L}
\sum_{n\ge0}t^n\prod_i(1-t^{n+b_i})
=
\frac{N_\pi(t)}
{\prod_{k=1}^{m+1}(1-t^k)(1-t)^{L-m}}.
\]
Summing over active positions proves Theorem 2.

The construction preserves the number \(d\) of \(D\)’s, the lost-pair count \(m\), and the exponent \(J_-\). Thus the equality is refined by all three parameters, rather than being only an unrefined equality of weights.

The explicitness claims in lines 13 and 85 are accurate:

- For \(m=0\), delete the \(t\)’s.
- For \(m=1\), the marked ballot word is \(DE\), and
  \[
  \tau_1=
  \begin{cases}
  DE,&x_1<x_2,\\
  ED,&x_1\ge x_2.
  \end{cases}
  \]
- For \(m\ge2\), the statistic depends on a chosen finite table. The note proves existence and provides a computational choice, but gives no canonical correspondence derived from the original dynamics.

Since \(2m\le L=\ell-2\), every case with \(\ell\le5\) indeed has \(m\le1\). The note correctly limits its answer to the specified final words. It should retain the distinction between this statistic with prescribed fibre generating functions and a canonical correspondence with individual queue histories.

Both rules in Corollary 4 are correct.

For adjacent negative signs, the lower sequence is
\[
t^{e_1}D\,t^{e_2}.
\]
The upper separator \(E\) occurs after \(f_1\) lower-sequence letters. Thus \(D\) precedes \(E\) exactly when \(f_1>e_1\).

For alternating signs,
\[
(f_1-e_1)+(f_2-e_2)=1.
\]
Exactly one difference is positive, giving the unique prescribed first negative run. The encoding is
\[
t^{e_1}D^*t^{f_1-e_1-1}E^*t^{f_2},
\]
and
\[
x_1<x_2
\iff e_1<f_1-e_1-1
\iff f_1>2e_1+1.
\]

There is one wording error in line 66:

> “the word begins with \(t^{e_1}\) followed by \(D\)”

This is true of the **lower sequence**, not necessarily of the encoded word in \(\Omega_m\). For example, cyclic excesses
\[
(e_1,e_2,f_1,f_2)=(1,0,0,2)
\]
give the encoded word \(EtD\). Replace the quoted phrase by “the lower sequence begins with \(t^{e_1}\) followed by \(D\).” The corollary itself needs no change.

**4. Non-negativity — PROVED; the \(q\)-hit identification — FALSE (line 38).**

The note’s own proof establishes non-negativity independently of any literature identification.

However, the assertion

> “The polynomials \(N_\pi\) are, up to a power of \(t\), the \(q\)-hit numbers of a Ferrers board”

is false for individual Garsia–Remmel \(q\)-hit numbers. A small counterexample is
\[
\pi=DEDE,\qquad b_1=b_2=0,\qquad N_\pi(t)=t+t^3.
\]
Its nonzero support contains an internal zero coefficient. Standard Ferrers-board Garsia–Remmel \(q\)-hit numbers are unimodal, so multiplication by a monomial cannot turn one into this polynomial. The relevant unimodality property is recorded in [Colmenarejo–Morales–Panova, *Chromatic symmetric functions of Dyck paths and \(q\)-rook theory*](https://arxiv.org/pdf/2104.07599).

There is a precise related statement that can replace line 38. Sort the down heights:
\[
b_{(1)}\le\cdots\le b_{(m)},
\qquad
\lambda_{m+1-i}=i-b_{(i)}.
\]
These numbers define a partition inside an \(m\times m\) square. Indeed, the down heights form an interval containing \(0\) or \(1\), so successive sorted differences are at most one, and
\[
i-m\le b_{(i)}\le i.
\]

Using the \(q\)-hit convention of [Nadeau–Tewari, equation (4.4)](https://www.cambridge.org/core/journals/forum-of-mathematics-sigma/article/remixed-eulerian-numbers/3845322BB43E9B53F7DFA45E53E1D8B5), write
\[
G_\lambda(z,q)=\sum_{h=0}^m H_h(\lambda,q)z^h.
\]
Their defining identity gives
\[
\sum_{n\ge0}z^n\prod_{i=1}^m[n+b_{(i)}]_q
=
\frac{G_\lambda(z,q)}{\prod_{k=0}^m(1-zq^k)}.
\]
Consequently,
\[
\boxed{N_\pi(t)=G_\lambda(t,t)
=\sum_{h=0}^m t^hH_h(\lambda,t).}
\]
Thus \(N_\pi\) is a specialization of a \(q\)-hit generating polynomial, rather than an individual \(q\)-hit number.

For the counterexample above, \(\lambda=(2,1)\) and
\[
G_\lambda(z,q)=z+qz^2,
\]
which specializes to \(t+t^3\). This correction leaves all subsequent proofs intact.

**5. Computations — reproduced, with 58 positive-\(m\) cases (lines 76–81).**

**Numerical evidence.** Rerunning the frozen `check_stat.py` produced output byte-for-byte identical to `check_stat.txt`.

The independent program used the original simultaneous integer rule to determine final token words, rather than the submitted token-history implementation. It checked uniqueness of the good run cut, injectivity, decoding back to the same cyclic start word, the count formula, and the refined trace weights. Its numerators were recovered from the defining series rather than from the submitted recurrence.

The independent results were:

| \(\ell\) | \(J_-\) range | Start words | Cases \((d,j,m)\) | Cases with \(m>0\) | Control failures |
|---:|---:|---:|---:|---:|---:|
| 3 | \(0\le j\le6\) | 56 | 14 | 0 | 0 |
| 4 | \(0\le j\le7\) | 600 | 32 | 8 | 8 |
| 5 | \(0\le j\le5\) | 1,764 | 36 | 12 | 12 |
| 6 | \(0\le j\le4\) | 5,292 | 45 | 20 | 20 |
| 7 | \(0\le j\le2\) | 3,696 | 36 | 18 | 18 |
| **Total** | | **11,408** | **163** | **58** | **58** |

There were no failures of Theorem 1 or Theorem 2 in this range. Cases with \(m=2\) occur at \(\ell=6,7\), as stated.

The number 126 in lines 76 and 79 is **FALSE**. There are
\[
2\cdot7+3\cdot8+4\cdot6+5\cdot5+6\cdot3=105
\]
cases with \(m=0\), leaving \(163-105=58\) with \(m>0\). The frozen log itself ends with “58 of 58.”

The reversed-tie control is effective. Already for
\[
(\ell,d,j,m)=(4,1,0,1),
\]
the marked word is \(D^*E^*\) and the selected gaps are \((0,0)\). The prescribed tie rule assigns \(ED\); reversing ties assigns \(DE\). But
\[
W_{DE,1}(t)=\frac{t}{(1-t)^2(1-t^2)},\qquad
W_{ED,1}(t)=\frac1{(1-t)^2(1-t^2)},
\]
so their constant coefficients differ. Both implementations found a discrepancy in every one of the 58 positive-\(m\) cases.

The remaining checks were also reproduced:

- For every balanced word with \(0\le m\le5\), non-negativity, \(N_\pi(1)=m!\), and the Catalan–factorial sum agreed. This covers 351 balanced words, including the empty word.
- The defining series agreed through \(t^{14}\) for every balanced word with \(m\le4\).
- Corollary 4 agreed with the general statistic for all \(J_-\le11\), covering 1,092 start words. The resulting \(DE\) counts were
  \[
  1,4,8,14,21,30,40,52,65,80,96,114,
  \]
  matching the trace weights.

These computations provide finite verification; the general conclusions rest on the proofs above.

The required edits are therefore: replace the literature assertion in line 38 by the specialization statement, change **126 to 58** in lines 76 and 79, and change “the word” to “the lower sequence” in the first sentence of line 66.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about a working note in English from which [AMR-2026-074](../papers/signed-cyclic-words-one-minus-sign/paper.md) is made. The note is not included, and the line numbers refer to it. Theorem 1 and Corollary 4 have the same numbers in the paper; Lemma 3 of the note is Lemma 2 of the paper, and Theorem 2 of the note is Theorem 3. The corrections are made: the statement on q-hit numbers in Section 3, the number 58, and the lower sequence in the proof of Corollary 4. Corollary 5 of the paper is not in the note. The program `check_stat.py` was written again as `check_words.py` after the report. The programs and logs of the review are not included. "[67]" is [AMR-2026-067](../papers/signed-cyclic-words/paper.md). In the title the request number was replaced by the number of the report; nothing else was changed. SHA-256 of the original report: `b17a6151a954491c867fe792d9f9c4d20297b5aa009b8a12316d15ae1e455c10`.
