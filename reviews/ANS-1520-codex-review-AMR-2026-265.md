# Independent referee report — Does complete filtering maximize the probability of choosing the best?, an earlier draft

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-265](../papers/complete-filtering/paper.md) in a separate session of the same kind of system as the author. The reviewer confirmed the endpoint comparison and the unique tie. A later check found a division by zero in the description of a supplementary calculation. A further separate OpenAI Codex session checked the corrected suffix formula. The full revision, including the citation to Bruss, was not reviewed again. The reviewer’s own verification programs are not included. The original heading is placed above the verdict and the version reviewed is identified. Operator names use mathop with roman letters where present. This editorial note and a final newline are added. Progress lines are dropped and local paths and request numbers are neutralized where present. Line references and verdicts refer to the text reviewed. SHA-256 of the original report: `34710d5c22b8eb76bd7a33a4e5e0aa875178cc483c416a66f625f4591ab15277`.

CORRECT

**PROVED — CORRECT.** Complete filtering maximizes the optimal win probability in the stated one-step game. The sole exception to *strict* superiority over every \(x<1\) is \((N,I)=(3,1)\), where the value is constantly \(1/2\). Theorem 2 correctly identifies when disclosure of the early high positions improves the value and gives the first nonzero term of that improvement.

**COMPUTED — CORRECT.** I reproduced all three saved outputs and all nine checksums. Independent exact calculations confirmed the endpoint loss, the disclosed-count comparison and the Figure 7(b) certificate. The smallest degree-17 Bernstein coefficient of \(Q'/11\) is \(71/1044480\).

**OPEN — Source rendering only.** The PDF text identifies the orange policy and gives its diagram. The screenshot request failed, so I could not independently inspect the plot color or the typeset fraction bars. The diagram alone determines all twelve coefficients.

Line references below are to the reviewed `paper.md` unless a program is named.

## 1. Source, question and scope

**PROVED — CORRECT, lines 7–21, 93–103 and 126–128.** The source aligns the tops of the sampling intervals at 1. Its one-step parameters give length 1 through position \(I\) and length \(1-x\) thereafter. The player observes each prefix’s relative order, decides on the current candidate and wins by selecting rank \(N\). The source specifies \(1\le I<N\) for the one-step model and discusses \(x=1\) as a limit. The paper uses the same information, admissible decisions and endpoint. [Source, Definition 2.1](https://arxiv.org/pdf/2607.27033#page=3) · [§§3.1–3.2](https://arxiv.org/pdf/2607.27033#page=8) · [§6.2](https://arxiv.org/pdf/2607.27033#page=31)

The second future-work bullet asks for strict superiority of the fully filtered endpoint over every other strength. The paper correctly distinguishes that comparison from monotonicity in \(x\). The source’s two examples have \((N,I)=(11,6),(24,11)\), both outside the exceptional case. The opening summary and the README accurately state the proved scope. [Source, §6.3 and Figure 7](https://arxiv.org/pdf/2607.27033#page=34)

## 2. Classical secretary values

**PROVED — CORRECT, lines 23–36.** Write \(A(a,d)=\sum_{j=a}^{d-1}1/j\), with empty sum zero. A uniform permutation corresponds bijectively to a sequence of independent insertion ranks, uniform on \(\{1,\ldots,k\}\) at step \(k\). Winning requires stopping on the last record. Given a record at \(k\), its probability of surviving is

\[
\prod_{j=k+1}^{d}\left(1-\frac1j\right)=\frac{k}{d}.
\]

The continuation value depends only on the future insertion ranks. It decreases weakly with time because the player can ignore an additional observation. Thus the increasing stop payoff crosses the continuation value at a cutoff. A nonrecord cannot win.

Skipping zero wins with probability \(1/d\). After skipping \(r\ge1\), a win at \(j>r\) requires the maximum at \(j\) and the best among the preceding \(j-1\) in the first \(r\). Its probability is \(r/[d(j-1)]\). Hence

\[
F_d(0)=1/d,\qquad F_d(r)=\frac rd A(r,d),\qquad P(d)=\max_{0\le r\le d}F_d(r).
\]

Independence of the future insertion ranks makes \(F_d(k)\) the payoff for taking the next record conditional on the current history. The advantage of stopping at a record at \(k\) over that rule is \(k(1-A(k,d))/d\).

Subtracting successive payoffs and using \(A(r,d+1)=A(r,d)+1/d\) gives

\[
d\bigl(F_d(r)-F_d(r-1)\bigr)=A(r,d)-1,
\]
\[
F_{d+1}(r)=\frac{d+1-r}{d+1}F_d(r)+\frac r{d+1}F_d(r-1)
\quad(1\le r\le d).
\]

For \(r=1\), the first identity follows from \(dF_d(0)=1\), and the second gives \((A(1,d)+1/d)/(d+1)\), as required.

In any interval of at least two consecutive positive integers, the maximal 2-adic valuation is positive and occurs once. Between two integers with that same maximal valuation there would be a multiple of the next higher power of two. Multiplying the reciprocal sum by the least common multiple therefore gives an odd integer, whereas the least common multiple is even. A one-term sum is 1 only for denominator 1. Since \(A(r,d)\) decreases strictly with \(r\), the only adjacent maximizing tie is \(d=2\), skips 0 and 1.

Both weights in the displayed convex combination are positive. Equality with \(P(d)\) requires both neighboring skips to maximize, which happens only for \(d=2,r=1\). The outer payoffs \(1/(d+1)\) and 0 are strictly below \(P(d)\ge1/d\). Thus \(P(1)=1\), \(P(2)=P(3)=1/2\), and every other step strictly decreases. This also covers the transition from one to two candidates.

## 3. Theorem 1 and the interval extension

**PROVED — CORRECT, lines 11–21 and 38–46.** Let \(S\) be the set of early positions whose scores exceed \(x\), and \(M=|S|\). Independence gives

\[
\Pr(M=m)=\binom Im(1-x)^m x^{I-m}.
\]

Conditional on a particular positive-probability \(S\), the \(m+n\) high observations are independent uniforms on \((x,1)\). The remaining observations are below them, with order independent of the high permutation. There is always at least one high because \(n\ge1\).

With \(S\) disclosed, skipping the lows and using a classical rule attains \(P(n+m)\). Conversely, a classical player can sample the low order independently, interleave it at the known low positions and put every low below every high seen so far. This reproduces the full observation process online. A stop on a low has zero reward and can be counted as a loss. Conditioning on the simulator’s random seed bounds its value by the best deterministic classical value. This establishes the exact disclosed optimum, including strategies that might stop in the early block.

A player without disclosure can reject all early candidates and play the classical game using only late relative ranks. Conditional on \(M=0\) this succeeds with probability \(P(n)\). Consequently

\[
x^I P(n)\le V(x)\le B(x)=\mathbb E P(n+M)\le P(n).
\]

The squeeze gives \(V(1)=P(n)\). At \(x=0\) every candidate is high and \(V(0)=B(0)=P(N)\). For any \(x<1\), the all-high event has probability \((1-x)^I>0\). The classical comparison gives \(P(n+I)<P(n)\) unless \(n=2,I=1\).

**Complete tie example.** For \(N=3,I=1\), reject candidate 1, take candidate 2 if it beats candidate 1, and otherwise take candidate 3. If \(M=0\), candidate 2 always beats candidate 1 and is the better late candidate with probability \(1/2\). If \(M=1\), this is classical skip-one on three candidates, with payoff \((1+1/2)/3=1/2\). Both disclosed optima equal \(1/2\). Thus \(V(x)=B(x)=1/2\) throughout, including the limiting endpoint.

For the extension in line 46, each early interval \((a_j,1)\) with \(a_j\le x\) yields the same conditional high law. Given \(S\), the low order may depend on the positions but is independent of high ranks. The simulator samples that conditional order. Averaging gives the claimed upper bound with the actual count law, including deterministic high positions when \(a_j=x\).

## 4. Theorem 2

### Cutoff movement and boundary cases

**PROVED — CORRECT, lines 48–77.** For \(h\ge3\), the smallest optimal skip \(r(h)\) is the last \(a\) with \(A(a,h)>1\). Adding \(1/h\) preserves that inequality, while

\[
A(r(h)+2,h+1)=A(r(h)+1,h)-\frac1{r(h)+1}+\frac1h<1.
\]

Thus the skip increases by at most one and cannot decrease. At sizes 1, 2 and 3 the smallest skips are \(0,0,1\).

For \(a\ge3\),

\[
A(a+1,2a+3)-A(a,2a+1)
=-1/a+1/(2a+1)+1/(2a+2)<0.
\]

Since \(A(3,7)=19/20\), both \(n=2a\) and \(n=2a+1\) give \(A(\lfloor n/2\rfloor,n)<1\) for \(n\ge6\). Hence \(r+1\le n/2\), and

\[
A(r+2,n+2)
=A(r+1,n)-1/(r+1)+1/n+1/(n+1)<1.
\]

The skips at sizes \(3,4,5,6,7\) are \(1,1,2,2,2\), covering the small cases needed for the two-step bound. It follows that if \(n\ge3\) and the first increment occurs at \(n+1\), the next increment is zero.

With \(s,d,k\) as in lines 52–57, skip \(r+m\) is therefore optimal for every \(m<s\), and the unique optimal skip at \(m=s\) is \(k-1\). For \(n=1\) the sizes are \(1,2,3\) with usable skips \(0,1,1\). For \(n=2\) they are \(2,3,4\) with usable skips \(0,1,1\). These choices respect the size-two tie. In every case \(A(k,d)<1\).

### Shared histories and the exact loss

**PROVED — CORRECT, lines 79–91.** Let \(v_m\) be the conditional value of a fixed policy given \(M=m\), using the uniform placement convention in line 79. Every \(v_m\le P(n+m)\). For \(m<s\), rejecting all early candidates, skipping \(r\) late candidates and taking the next overall record implements skip \(m+r\) on the high sequence. Thus if \(I<s\) the bound is attained everywhere.

Suppose \(I\ge s\). Maximizing \(v_0\) forces rejection throughout the early block. Under \(M=0\) every early order has positive probability and every early selection loses, while continuing into the late game has positive value. Induction on the early time excludes any first departure. The same early orders are seen at all counts.

For \(r>0\), consider the late prefix of length \(t\ge1\) and let \(j\) be its minimum late rank among all \(I+t\) observations. A count \(m\) is compatible precisely when \(j-1\ge I-m\). Necessity follows because all lows precede the late minimum in score order. For sufficiency assign the bottom \(I-m\) ranks to the lows. This specifies an allowed placement, with positive probability for the displayed relative order.

Under \(M=s\), every prefix shared with a smaller count is therefore shared with \(s-1\). At that count the unique cutoff skips through late time \(r\). At any reachable shared record through that time, rejection is forced. Indeed, the common policy already attains the average of the placement-specific upper bounds at count \(s-1\), so it must attain each of them. A strict error on a positive-probability history would lower that average. The same prefix determines all prior observations and actions.

An exclusive prefix has \(j=I-s+1\). Later insertions can only preserve or reduce the minimum late rank, and under \(M=s\) it cannot fall below \(I-s+1\). Exclusivity persists. On these histories the classical rule for \(s\) is feasible, rejecting before late time \(r\) and accepting a record at \(r\). After \(r\), every count through \(s\) can take the next overall record. A nonrecord has zero stop value. This proves both that earlier decisions cannot recover the loss and that all remaining optimal actions can be implemented by a single observed-history policy.

At late time \(r\) the high index is \(k=r+s\). A record has probability \(1/k\). Given a record, the minimum of the preceding \(k-1\) highs is equally likely to occupy any of their positions. Exactly \(s\) positions are early. An early minimum is exactly the shared event, including \(r=1\), when all preceding highs are early. The lost conditional value is therefore

\[
\frac1k\,\frac{s}{k-1}\,\frac{k}{d}\bigl(1-A(k,d)\bigr)
=\frac{1-A(k,d)}d\,\frac{s}{k-1}.
\]

For \(r=0\), \(s=2\). The second early high is a record with probability \(1/2\), and the unique optimal skip at count two is one. The forced early rejection loses the gain at index 2 on precisely this event. Taking the next overall record thereafter is optimal, giving loss \((1-A(2,d))/d\). This also handles \(n=1\), where the only late candidate must beat every early high to win.

Thus the constrained maximum is \(v_s=P(d)-L\), with \(L>0\). At any interior \(x\), all count weights are positive, so equality with \(B\) would require attaining every conditional upper bound simultaneously, which the conflict precludes.

Finally put \(y=1-x\). If two deterministic policies first differ at count \(a\), their value difference is

\[
\binom Ia (v_a-v'_a)y^a+O(y^{a+1}).
\]

The set of deterministic history policies is finite. A lexicographic maximizer therefore wins for all sufficiently small positive \(y\), and randomization cannot increase its value. Subtraction from \(B\) gives the stated \(\binom Is Ly^s+O(y^{s+1})\). The argument is for fixed \(I,n\), as specified in line 11.

**PROVED — CORRECT, examples at line 71.**

| \(n\) | \(r\) | \(s\) | \(k\) | \(d\) | \(A(k,d)\) | \(L\) |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 2 | 2 | 3 | \(1/2\) | \(1/6\) |
| 2 | 0 | 2 | 2 | 4 | \(5/6\) | \(1/24\) |
| 3 | 1 | 1 | 2 | 4 | \(5/6\) | \(1/24\) |

For \((N,I)=(4,1)\), the constrained values are \(v_0=1/2\) and \(v_1=11/24-1/24=5/12\). Near one, \(V(x)=x/2+(1-x)5/12\) and \(B(x)=x/2+(1-x)11/24\). Their left derivatives at one are \(1/12\) and \(1/24\), respectively.

## 5. Figure 7(b)

**PROVED — CORRECT, lines 95–99.** The classical formula gives

\[
P(13)=\frac5{13}\sum_{i=5}^{12}\frac1i=\frac{28271}{72072},
\qquad
P(14)=\frac5{14}\sum_{i=5}^{13}\frac1i=\frac{395243}{1009008}.
\]

For both sizes the sum starting at 5 exceeds one and that starting at 6 is below one. Thus both skips are five. Every positive count gives at most \(P(14)\), and the zero count has weight \(x^{11}\). Subtraction gives

\[
V(x)\le\frac{28271}{72072}-\frac{551}{1009008}(1-x^{11}).
\]

Here \(s=1\), and I obtain \(L=37189/25225200\), so the first-order difference between \(B\) and \(V\) has coefficient \(11L>0\).

**PROVED — CORRECT, lines 101–107.** The minimum late rank is the smallest value whose position lies after \(I\). All smaller values occur early, so this is the first qualifying maximum in the inverse permutation. The source diagram has acceptance limits \(5,7,9,11\) at times \(12,13,14,15\), followed by universal record acceptance from time 16. At time 12 a record necessarily has rank 12, so the five plus signs there are unreachable. The paper’s implementation handles this. [Source, Definition 3.1](https://arxiv.org/pdf/2607.27033#page=8) · [Diagram and polynomial](https://arxiv.org/pdf/2607.27033#page=34)

With \(\ell\) lows and \(m=11-\ell\), the \(t\)-th late insertion has independent uniform high rank in \(1,\ldots,m+t\). Full rank adds \(\ell\). Inserting below the old minimum makes the new observation the minimum, and inserting above preserves the old minimum. The current record survives with probability \((m+t)/(m+13)\). In the four-draw calculation, any early selection must first be best among the first \(b=m+4\) highs to win, then survive nine further draws. If still active after four, future insertion ranks are independent and the payoff is \(F_{b+9}(b)\). Both calculations therefore use the correct information.

**COMPUTED — CORRECT, lines 109–114 and `figure.py` lines 8–88.** I used a third count that avoids a live-state recursion and enumeration of ordered quadruples. Conditional on \(m\), put \(d=m+13,\ k=m+t\). The acceptance region for records is persistent because the minimum late rank never increases and the thresholds increase. On each sample path the indicator of success equals the indicator that the last record qualifies minus the indicator that the penultimate record qualifies, with a missing qualifying record counted as zero. Indeed, the qualifying records form a suffix of the records, and exactly one must qualify.

For \(t\le4\) put \(b_t=\max(0,2t+3-\ell)\). The number \(W_t\) of late subsets of size \(t\) among the first \(k\) highs that contain rank \(k\) and meet the threshold is

\[
W_t=
\begin{cases}
\mathbf 1_{\{k\le b_t\}},&t=1,\\
\binom{k-1}{t-1}-\binom{\max(0,k-1-b_t)}{t-1},&2\le t\le4,\\
\binom{k-1}{t-1},&5\le t\le13.
\end{cases}
\]

For \(t\ge2\) subtract the subsets in which every other late rank exceeds the limit. The maximum is current with probability \(1/t\) given its membership. The probabilities of zero and exactly one subsequent record are \(k/d\) and \((k/d)A(k,d)\). Consequently

\[
c_\ell=\sum_{t=1}^{13}
\frac{W_t}{t\binom{k}{t}}\frac{k}{d}\bigl(1-A(k,d)\bigr).
\]

All twelve results agreed exactly with the saved values and, after multiplying by \((-1)^{11-\ell}\binom{11}{\ell}\), with the signed transcription.

| \(\ell\) | \(c_\ell\) |
|---:|---:|
| 0 | \(1885269798611/5397062711040\) |
| 1 | \(4661371313/13088115040\) |
| 2 | \(7429958203/20485745280\) |
| 3 | \(81121037923/219988969200\) |
| 4 | \(791779171/2116296000\) |
| 5 | \(1480843127/3910915008\) |
| 6 | \(257478097/673650432\) |
| 7 | \(3672007/9529520\) |
| 8 | \(8920823/23063040\) |
| 9 | \(7012567/18018000\) |
| 10 | \(7800211/20180160\) |
| 11 | \(35201/90090\) |

Differentiating the binomial mixture gives the degree-10 coefficients \(c_{j+1}-c_j\) of \(Q'/11\). Multiplying each basis term by \((x+1-x)^{D-10}\) and collecting equal powers gives the coefficient at index \(k\)

\[
\frac{\sum_j\binom{10}{j}\binom{D-10}{k-j}(c_{j+1}-c_j)}
{\binom Dk}.
\]

I evaluated this directly with rational arithmetic.

| Degree \(D\) | Minimizing index | Minimum |
|---:|---:|---:|
| 10 | 9 | \(-448867/168168000\) |
| 16 | 15 | \(-12401/134534400\) |
| 17 | 15 | \(71/1044480\) |

The Bernstein basis is nonnegative and sums to one even at the endpoints. Hence \(Q'(x)\ge11\cdot71/1044480>0\) throughout \([0,1]\). Its maximum is \(35201/90090<P(13)\). Changing the fourth threshold to 12 gives \(44441/120120\) at one, confirming sensitivity to that entry.

## 6. Finite checks and reproducibility

**PROVED — CORRECT, line 120 and `games.py` lines 28–105.** For a fixed complete permutation with \(h\) initial early entries in increasing score order, the possible low counts are \(0\le u\le h\). Given \(m=I-u\), the set of high positions is determined and the two orders have probability \(1/[u!(N-u)!]\) conditional on that set. Multiplying by \(1/\binom Im\) and then by the binomial weight yields the mixture

\[
\frac1{N!}\sum_{u=0}^h\binom Nu x^u(1-x)^{I-u}.
\]

This matches the source’s Theorem 3.3. A complete permutation contributes to the stopping reward only at the prefix ending at its maximum. The tree may omit branches with zero attainable winning mass. Lexicographic optimization is valid because addition preserves lexicographic order and the positive normalization for each count is independent of the policy. The code’s denominator \(I!(n+m)!/m!\) equals \(\binom Im(I-m)!(n+m)!\). [Source, Theorem 3.3](https://arxiv.org/pdf/2607.27033#page=8)

**COMPUTED — CORRECT, lines 118–120.** My independent program `audit.py` grouped prefixes by the number \(j\) of early scores below the smallest late score, starting with \(j=I\). Given a fixed early permutation and count \(m\), each compatible late insertion history through time \(t\) has probability \(m!/(m+t)!\). Compatibility requires \(I-m\le j\). A current late record therefore has winning mass \(m!/[(m+t-1)!(m+n)]\) for that history. Among the next insertion ranks, one leads to each smaller \(j\), and the remaining ranks preserve \(j\), including the unique record. Before the late block, an early record at time \(h\) wins with probability \((h/I)m/(m+n)\) conditional on the observed early prefix. These rules give backward induction without generating the paper’s permutation trees.

I checked all \(2\le N\le16,\ 1\le I<N\), giving 120 pairs and 600 values on \(x=0,1/4,1/2,3/4,1\). All endpoint values, inequalities, equality cases and lexicographic values through \(\min(I,s)\) agreed. Classical value comparisons, cutoff movement and the loss formula passed for \(1\le n\le100\). For example, at \((N,I)=(4,1)\) the five values in grid order were

\[
11/24,\quad 7/16,\quad 11/24,\quad 23/48,\quad 1/2.
\]

The released 28 trees and 140 grid evaluations cover the stated range. The proofs of Theorems 1 and 2 use no extrapolation from these checks.

**PROVED — CORRECT, line 121 and `conditional.py` lines 6–42.** Given the count, the early permutation is uniform, and its final top \(m\) positions in score order identify the highs. The late insertion ranks among highs are independent of this early order. For \(m=0\) the first late candidate is certainly a record. For \(m>0\) the record probabilities are \(1/h\) for the successive denominators \(1,\ldots,I,m+1,\ldots,m+n\). The independent insertion ranks carry no further predictive information about future records.

For a suffix with no-record probability \(z\) and optimal win probability \(v\), prepending a record opportunity of probability \(p\) gives \((1-p)v+p\max(z,v)\). Moving backward, \(z\) decreases weakly and \(v\) increases weakly, so accepting records on a terminal interval is optimal. When \(m>0\), skipping \(a\ge1\) early interviews through \(a<I\) gives exactly-one-record probability

\[
\frac{am}{I(m+n)}\bigl(A(a,I)+A(m,m+n)\bigr).
\]

Skipping the whole early block and a further \(b\) late candidates gives \(F_{m+n}(m+b)\). Taking the first candidate gives \(m/[I(m+n)]\), bounded by \(1/(m+n)\), which is attained by taking the first late record after the early block when \(m=1\), and is at most the skip-\(m\) payoff for \(m>1\). These formulas explain the candidates in `threshold`. For \(m=0\), passing the early block reduces to the classical late game.

**COMPUTED — CORRECT, lines 121–122.** I counted insertion histories with zero or exactly one record in each suffix. Prepending denominator \(h\) changes their counts from \((Z,O)\) to \(((h-1)Z,(h-1)O+Z)\), starting at \((1,0)\). The optimal winning count changes from \(T\) to \((h-1)T+\max(T,Z)\), starting at zero. All 11,440 triples with \(2\le N\le40,\ 1\le I<N,\ 0\le m\le I\) agreed between maximum suffix count and optimal play.

For \(I=3,n=1,m=2\), the denominators are \(1,2,3,3\). Skipping \(0,1,2,3\) gives respectively \(2/9,4/9,4/9,1/3\). Thus the count alone gives \(4/9\), while positions give \(P(3)=1/2\).

**COMPUTED — CORRECT, README and saved outputs.** All nine SHA-256 digests matched. I executed `games.py`, `conditional.py` and `figure.py` sequentially with assertions enabled and bytecode writes disabled, capturing stdout in memory. Each output agreed byte for byte with its saved file. I used this procedure because `run_checks.sh` lines 4–6 create a temporary directory inside the read-only release.

## What failed

- **PROVED — The source’s universal strict inequality fails** at \((3,1)\). The complete example in §3 confirms the paper’s correction.
- **COMPUTED — Lower-degree positivity tests failed** at degrees 10 and 16, with the negative coefficients listed in §5. Degree 17 supplies the required certificate.
- **COMPUTED — My first cutoff check chose the larger skip at the size-two tie.** It returned 1 instead of the stipulated smallest skip 0. I corrected the tie rule and reran the full audit. The released program already chooses the smaller skip.
- **OPEN — PDF screenshots failed.** The extracted page-35 text joins the numerator and denominator of two fractions. The independently computed signed magnitudes \(4661371313/1189828640\) and \(7429958203/372468096\) agree with the digit strings and the paper’s splits. The exact sign proof follows from the diagram independently of those breaks.

## What I did not check

I did not visually verify the plot colors or fraction layout, audit every intervening theorem of the source, reconstruct the other plotted strategies, or investigate monotonicity of optimal transition positions. I did not repeat the historical searches described in line 124. I did not run the shell wrapper itself or test every supported Python version. My independent finite ranges are those specified above.
