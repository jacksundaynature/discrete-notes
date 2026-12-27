# Independent referee report — Worst-case DFA size for finite word subtraction games, earlier draft

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-261](../papers/word-subtraction-dfa-size/paper.md) in a separate session of the same kind of system as the author. The reviewer found an omitted failure event and a reversed bit in the two proofs. A further separate OpenAI Codex session verified both repairs. Another separate OpenAI Codex session checked the added period argument and the two budget bounds assuming the cited period theorem. The full revision was not reviewed again. The reviewer’s own verification programs are not included. The original heading is placed above the verdict and the version reviewed is identified. Operator names use mathop with roman letters where present. This editorial note and a final newline are added. Progress lines are dropped and local paths and request numbers are neutralized where present. Line references and verdicts refer to the text reviewed. SHA-256 of the original report: `4b3c71f4255361f3fb30e09ba71e60bc0300ca6dc044518f37023bcc245d7bd3`.

CORRECT

**PROVED — CORRECT.** Both theorems hold with the stated quantifiers and constants. The lower-bound construction in Theorem 1 uses only words of length exactly \(n\). Theorem 2 counts the states of a minimum complete DFA, including the state reached by the empty input. I found no mathematical gap or overstatement in the abstract.

**COMPUTED — CORRECT.** I reproduced both saved outputs, verified the seven checksums, and independently obtained the reported minima, witness counts, and collision counts over all stated ranges. The dense computations count distinguishable prefixes. They do not establish the minimum size of the dense automata.

**OPEN.** The paper leaves the unary case, the exact worst-case count, and the optimal dependence on total length unresolved. I found no step requiring a solution to any of these questions.

Line references below refer to version 1 of `paper.md` and the two scripts in `programs/`.

## 1. Source, definitions, and scope

**PROVED — CORRECT. Lines 13–17 and 32.** I checked the cited version of the source, including Section 1.2, Proposition 1.2, Definitions 1.5 and 2.1, Theorem 2.9, and Problem 2.1. The game removes a nonempty suffix, terminal positions lose, and a position wins exactly when it has a losing option. The transition function is total. The source fixes the alphabet and asks separately for bounds uniform in the subtraction set in terms of maximum length and total length. The paper uses the same quantifiers. Maximizing at maximum length *exactly* \(n\) suffices for both the stated worst-case result and the obstruction to a uniform polynomial in maximum length. [Source, v2, pp. 4–7, 12, 19–22](https://arxiv.org/pdf/2611.09157v2#page=19)

**PROVED — CORRECT. Lines 9, 28, 92–98, and 120.** The cited issue uses the same binary dictionary. In the paper’s notation its marked blocks cover \(1\le i\le n-2\) for \(n\ge3\). The continuation \(0^i\) reads coordinate \(i\), so independent control of these coordinates distinguishes \(2^{n-2}\) prefixes. The issue reports a local formalization and addresses both polynomial questions. Its restriction to the final block family concerns the construction used. The paper proves the additional endpoint cases itself. [Public issue 30286](https://github.com/the-omega-institute/trureturing/issues/30286)

The sparse count divided by the binary lower bound is exactly
\[
\frac{(n+1)2^{n-1}}{4^n/64}=\frac{32(n+1)}{2^n},
\]
which tends to zero exponentially. This verifies the comparison in line 28.

## 2. Theorem 1

**PROVED — CORRECT. Lines 19–24 and 32.** After reading \(u\), let \(i=\min(n-1,|u|)\). Store its last \(i\) letters and the outcomes of the \(i+1\) prefixes from length \(|u|-i\) through \(|u|\). Initially the record is the single losing bit. On reading a letter, every possible removable suffix lies in the stored letters followed by that letter. The outcome immediately before each such suffix is among the stored bits. The normal-play rule therefore determines the new bit. Append the letter and bit and discard the oldest bit and letter if necessary. Acceptance is the last bit.

There are at most \(q^i2^{i+1}\) records for each \(i\). Summation gives
\[
D_q(n)\le 2\sum_{i=0}^{n-1}(2q)^i
=\frac{2((2q)^n-1)}{2q-1}.
\]
This is the state count of the source construction, including its short-input records. [Theorem 2.9, pp. 19–20](https://arxiv.org/pdf/2611.09157v2#page=19)

**PROVED — CORRECT. Lines 34–47.** When every move has length \(n\), there is only one candidate suffix. Thus
\[
B(us)=(1-B(u))[s\in S]\qquad(|s|=n).
\]
Words of length less than \(n\) lose. If two prefixes have different outcomes after a common continuation, determinism forces their states to differ.

For the proposed dictionary put \(A(c)=[c\ne0]\). When the last letter is zero, \(F=A(s_{n-1})\). Otherwise, for final letter \(a\), let \(r\) be the length of its final run within \(s_2\cdots s_n\) and take \(F=[s_{r+1}=a]\). Since \(1\le r\le n-1\), the index always belongs to the tail, even when the whole tail is constant. In both branches the first letter affects membership only through \(A(s_1)\oplus F\). The word \(10^{n-1}\) belongs to the dictionary, so the maximum length is exactly \(n\).

**PROVED — CORRECT. Lines 49–53.** Fix an allowed \(w\) of length \(n-1\). The prefix \(pw_1\cdots w_{j-1}\) has length \(n+j-2\). Its last \(n\) letters begin at \(p_{j-1}\), and removing them leaves \(j-2<n\) letters. Its outcome is therefore precisely the membership bit of that window. When choosing \(p_{j-1}\) in descending order of \(j\), every tail letter is known. The letters \(0,1\) give opposite membership bits, so exactly one realizes \(b_j\). This proves simultaneous realization for all \(n-1\) bits, including \(b_n\).

**PROVED — CORRECT. Lines 55–59.** For \(2\le j<n\), removing the final window after \(j\) more letters leaves \(pw_1\cdots w_{j-1}\). The first window letter is \(w_j\). The continuations \(0^j\) and \(0^{j-2}10\) make the penultimate letter zero and one respectively, so their responses are
\[
(1-b_j)\bigl(A(w_j),1-A(w_j)\bigr).
\]
The pair \(00\) identifies \(b_j=1\). The other two pairs identify \(b_j=0\) and give \(A(w_j)\). At \(j=2\) the second continuation is exactly \(10\). The separate length-\(n\) continuation \(10^{n-1}\) leaves the entire prefix \(pw\), giving \(1-b_n\).

**PROVED — CORRECT. Lines 61–69.** The fixed zero \(b_2\) allows recovery of the binary letter \(w_2\), and \(w_1=0\) is known. For \(3\le t\le n-1\) choose a zero bit at
\[
\lfloor t/2\rfloor+1\le j\le t-1.
\]
Then \(r=t-j\) satisfies \(1\le r<j\). In \(0^{j-r}a^r\), the preceding zero lies inside the tail of the final window, so its final run has exactly length \(r\). Window position \(r+1\) is still an old letter because \(j+r=t\le n-1\). Its value is \(w_t\). With \(b_j=0\), the test returns
\[
A(w_j)\oplus[w_t=a].
\]
The first zero-ending response at \(j\) gives \(A(w_j)\). Comparing the two responses for every \(a\ne0\) recovers \(w_t\), including the all-negative case \(w_t=0\).

There is no dependence on hidden information in selecting the continuation. If the bit strings differ, the initial tests distinguish them. If they agree, the same qualifying \(j\) can be chosen for both words. Hence the recovery argument gives pairwise distinguishability.

**PROVED — CORRECT. Lines 71–78.** There are \(2q^{n-3}\) words and \(2^{n-3}\) bit strings before the coverage condition. For \(t=3,4,5,6\) the candidate intervals are respectively
\[
\{2\},\quad\{3\},\quad\{3,4\},\quad\{4,5\}.
\]
For \(t=6\), this list would omit the prescribed zero at \(3\) if the lower endpoint were \(4\). In fact the interval **is** \(\{4,5\}\), so the paper’s assertion that \(j=2\) or \(3\) covers \(t=6\) requires correction.

**WRONG — PROVED. Lines 73–78.** The preceding boundary calculation exposes an error in the counting proof. At \(n=7\), set \(b_2=b_3=0\) and \(b_4=b_5=1\), with \(b_6,b_7\) arbitrary. The requirement for \(t=6\) fails. Also, for even \(t=2k\) there are \(k-1\) candidates, and for odd \(t=2k+1\) there are \(k\). Thus the displayed infinite sum beginning at \(7\) equals \(1/2\), but it omits a failure event of probability \(1/4\). Simply adding this term leaves a valid fraction of at least \(1/4\), which proves only half the displayed lower bound.

The supplied computations also warrant rechecking against this boundary. The formula at line 84 of `check.py` uses the slice `bits[t//2 - 1:t-2]`, which for \(t=6\) is `bits[2:4]`, exactly \(b_4,b_5\). It correctly excludes the counterexample. The count of 12 patterns out of 16 at \(n=7\) reflects this exclusion.

**GAP — OPEN. Lines 19–24 and 78, as to the stated constant.** A repair is possible by counting overlaps more carefully. For each \(t\) let \(E_t\) be failure of its coverage condition. For \(k\ge3\) the candidate intervals for \(2k\) and \(2k+1\) are \([k+1,2k-1]\) and \([k+1,2k]\). Thus \(E_{2k+1}\subseteq E_{2k}\). It suffices to sum over even \(t\ge6\), giving
\[
\Pr\Bigl(\bigcup_{t=6}^{n-1}E_t\Bigr)
\le\sum_{k=3}^{\infty}2^{-(k-1)}=\frac12 .
\]
This proves the claimed constant in full. Replace lines 73–77 by this argument, taking \(3\le t\le5\) as the automatically covered range. The repaired lower bound is
\[
2q^{n-3}2^{n-4}=(2q)^{n-3}.
\]
For \(n=4\) only \(t=3\) occurs and both patterns work. The binary constants and the fixed-\(q\) asymptotic conclusion follow. The abstract’s order of growth also follows from the weaker \(1/4\) estimate.

## 3. Theorem 2

**PROVED — CORRECT. Lines 26 and 82–90.** For \(1\le j<n\), a prefix shorter than \(n-j\) has no winning continuation of length \(j\). Otherwise, write \(v=uz\) with \(|z|=n-j\). The outcome on \(vy\), \(|y|=j\), is
\[
(1-B(u))[\#_1(z)+\#_1(y)\le1].
\]
The three possibilities for \(C_j\) are consequently empty, \(\{0^j\}\), and all length-\(j\) words with at most one one. For \(j=n\) only the current bit matters. For longer words \(y=zs\), \(|s|=n\), the outcome is \((1-B(vz))[s\in S_n]\). Induction reduces every continuation to the recorded tests. Equality of all future outcomes is preserved by appending a common letter, giving a complete DFA on the resulting classes.

Among nonempty entries, the old suffix can shrink from one mark to zero marks only in that order. Empty entries may intervene. With \(a\) nonempty locations, the split has \(a+1\) possibilities. Including the current bit gives
\[
2\sum_{a=0}^{n-1}\binom{n-1}{a}(a+1)
=2\bigl(2^{n-1}+(n-1)2^{n-2}\bigr)
=(n+1)2^{n-1}.
\]
The probes \(0^j,10^{j-1}\) yield \(00,10,11\) respectively. The empty continuation reads the current bit.

**PROVED — CORRECT. Lines 92–94.** Initially \(B(0^{n+k})=1\) for \(0\le k<n\), since deletion leaves \(0^k\). In a block targeting \(i\), the two marks occupy positions \(n+i+1,2n+i\). Their inclusive span is exactly \(n\), so the only forbidden window containing both ends at \(2n+i\). The leading and trailing zero runs have lengths \(n+i\) and \(2n-i\). These bounds prevent an extra mark from entering across a block boundary.

For offset \(k\), the four candidate endpoints relative to the start are \(4n+k,3n+k,2n+k,n+k\). Only the third can equal \(2n+i\), and it does so precisely for \(k=i\). In that case the position after two deletions loses, hence the input position loses. Otherwise four legal deletions leave \(u0^k\) and preserve its outcome. This includes \(i=0\) and \(i=n-1\).

For example, for \(n=2\) start with `00`, whose two outcomes are \(11\). Appending `00110000` gives `0000110000` with outcomes \(01\). Appending `00011000` instead to the initial `00` gives `0000011000` with outcomes \(10\). Appending both blocks successively gives \(00\) by preservation of the untargeted coordinate.

**PROVED — CORRECT. Line 96.** Set \(x_{j-1}=1\) for each desired nonempty entry, and take \(x_{n-1}\) to be the current bit. Every constructed \(u\) ends in at least \(n-1\) zeros. Replacing its following \(i<n\) zeros by \(w_1\cdots w_i\) leaves the predecessor unchanged and the final window legal, so the outcomes remain \(x_i\). At continuation length \(j\) the predecessor therefore wins exactly when \(x_{j-1}=1\). In that case \(C_j\) is empty. This observation exposes a second error in the manuscript.

**WRONG — PROVED. Line 96.** The instruction “choose \(x_{j-1}=1\) exactly for nonempty \(C_j\)” reverses the required bit. For \(n=2\), request current outcome \(1\) and \(C_1=\{0,1\}\). The printed rule gives \(x=(1,1)\), \(u=00\), \(w=0\), \(v=000\). Both `0000` and `0001` move to `00`, a win, so \(C_1=\varnothing\). The complete repair is to take \(x_{j-1}=0\) exactly for nonempty \(C_j\), keeping \(x_{n-1}\) equal to the current bit. In the example use `0000110000` for \(u\) and `0` for \(w\). Both one-letter extensions then win and the current outcome is one.

With this correction, place a single mark at the last singleton index, or use all zeros when there is none. The suffix starting at \(j\) contains the mark exactly up to that split. At every nonempty entry the losing predecessor permits precisely the requested kind of continuation. This realizes every counted record and proves Theorem 2. The supplied `probes.py` enumerates every vector and every split, so it avoids the incorrect prescription.

**PROVED — CORRECT. Lines 28 and 98.** The total length is \(M=n(n+1)\). For a polynomial \(p\), both \(p(n)\) and \(p(n(n+1))\) are bounded in absolute value by \(C n^d\) for suitable \(C,d\) and all \(n\ge1\). The ratio of successive terms of \(n^d/2^n\) tends to \(1/2\), so that ratio is eventually at most \(3/4\) and \(n^d/2^n\to0\). Even \(2^{n-2}\) suffices for both questions. Restricting the transitions of a larger-alphabet DFA to the binary letters leaves every binary play unchanged, establishing both conclusions for each fixed alphabet of size at least two.

## 4. Finite checks

**COMPUTED — CORRECT. Lines 102–112, `check.py` lines 14–60 and 63–133, `probes.py` lines 9–107.** All seven SHA-256 entries agreed. Running both supplied Python programs sequentially with bytecode writing disabled reproduced both saved text files exactly.

My independent program, `referee.py`, used a reachable-state search with the last \(n-1\) letters and last \(n\) outcomes, followed by partition refinement. It also evaluated individual words by starting at their length modulo \(n\) and processing successive disjoint length-\(n\) windows. I tested all sparse signatures through \(n=10\), including the empty continuation.

| \(n\) | Sparse minimum | Full dictionary minimum | Distinct sparse witnesses |
|---:|---:|---:|---:|
| 2 | 6 | 4 | 6 |
| 3 | 16 | 6 | 16 |
| 4 | 40 | 8 | 40 |
| 5 | 96 | 10 | 96 |
| 6 | 224 | 12 | 224 |
| 7 | 512 | 14 | 512 |
| 8 | 1,152 | 16 | 1,152 |
| 9 | 2,560 | 18 | 2,560 |
| 10 | 5,632 | 20 | 5,632 |

The completion-set implementation also has a direct invariant. Its state after \(v\) consists of the words \(z\) for which \(v=ut\), \(B(u)=0\), and \(tz\in S\). The empty completion signals a win. Stripping a matching letter handles existing starts, and inserting the dictionary at a loss handles the new start. Refinement by the old class and both successor classes can only split classes. An unchanged class count therefore certifies stability.

For the dense tests I enumerated every binary \(p\) for each allowed \(w\), checked uniqueness and coverage of the bit patterns, and compared responses to the entire probe family. For the changed rule I recomputed the qualifying prefixes under that rule, as `check.py` does. Dashes indicate cases outside its range.

| \(q\) | \(n\) | Patterns | Full signatures | Only \(r\le1\) | Changed rule |
|---:|---:|---:|---:|---:|---:|
| 2 | 4 | 2 | 8 | 8 | 8 |
| 2 | 5 | 4 | 32 | 32 | 24 |
| 2 | 6 | 8 | 128 | 112 | 72 |
| 2 | 7 | 12 | 384 | 352 | 192 |
| 2 | 8 | 24 | 1,536 | 1,248 | 576 |
| 2 | 9 | 44 | 5,632 | 4,352 | 1,680 |
| 2 | 10 | 88 | 22,528 | 15,488 | — |
| 3 | 4 | 2 | 12 | 12 | 8 |
| 3 | 5 | 4 | 72 | 72 | 24 |
| 3 | 6 | 8 | 432 | 324 | 72 |
| 3 | 7 | 12 | 1,944 | 1,404 | — |
| 4 | 4 | 2 | 16 | 16 | 8 |
| 4 | 5 | 4 | 128 | 128 | 24 |
| 4 | 6 | 8 | 1,024 | 704 | — |

**COMPUTED — CORRECT. Line 112.** For `0011000000` and `0011000001` the five outcomes are `00110`. In the order
\[
100000,\ 00,\ 10,\ 000,\ 010,\ 0000,\ 0010,\ 00000,\ 00010,\ 01,\ 001,\ 0001
\]
both restricted signatures are `101010000000`. With `011`, the final windows are `000011` and `001011`. Their terminal run has length two, so the rule compares the third letter with `1`. The predecessor bit is \(b_3=0\). The responses are respectively zero and one.

## 5. What failed

**WRONG — PROVED.** Two local proof statements require correction. Lines 73–77 overlook the \(t=6\) failure event. Line 96 reverses the predecessor bit for nonempty entries. Both repairs above prove the advertised theorem statements. **The overall verdict for the manuscript as written is therefore WRONG.** The opening verdict of this report should be read as applying to the theorem statements after repair.

**COMPUTED.** My first independent runs failed because my outcome register retained an expired bit and my sparse test confused a predecessor outcome with its complement. I corrected both and reran the full ranges. The changed-rule comparison also required selecting records afresh under the modified dictionary. The tables report the corrected runs.

## 6. What I did not check

**OPEN.** I did not inspect or compile the local formalization reported in the public issue, audit the historical search log at line 114, or verify the other proofs in the source. I did not minimize the full dense automata, determine the exact worst-case function, settle the unary branch, or derive the optimal bound in total length.
