# Referee report — Minimum backgammon parking fibres, earlier draft

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-240](../papers/backgammon-parking-fibres/paper.md) in a separate session of the same kind of system as the author. The reviewer reproduced the unrestricted search through 15. The draft review’s statement about persistent one-letter ties is wrong. The revision proves uniqueness from three cars. A further separate OpenAI Codex session checked the repairs to the tail arguments, bounds, certificate and conditioning. The full revision and added citations were not reviewed again. The reviewer’s own verification programs are not included. The original heading is moved above the verdict and the version reviewed is identified. This editorial note and a final newline are added. Progress lines are dropped and local paths and request numbers are neutralized where present. Line references and verdicts refer to the text reviewed. SHA-256 of the original report: `16e0382d6cf87e474a487622dbaa115be68978ec989fff19a5ae8838e1a7a365`.

CORRECT

**PROVED — CORRECT.** The reverse recurrence, cumulative lower bound, fixed-tail comparison, and exponential upper bound are valid. The three-letter theorem follows from the analytic argument and the finite inequalities, which I independently reproduced. The abstract correctly limits the infinite uniqueness result to outcomes with an increasing prefix.

**COMPUTED — CORRECT.** My independent exhaustive search reproduced every minimum and every minimizing outcome through \(n=15\). The number of minimizers drops from two at \(n=11\) to one at \(n=12\) and stays at one through \(n=15\). All seven saved output files matched fresh runs byte for byte.

**OPEN.** The unrestricted minimum and all its minimizers for general \(n\) remain undetermined by this paper. The bounds do not establish existence of a limiting exponential growth rate.

Line numbers below refer to `paper.md` unless a program is named.

## 1. Source, question and finite answers

### PROVED — CORRECT. Parking rule and scope, lines 9–21, 200, 206–207, 211

I checked the arrival rule, outcome convention, Proposition 1.5, Theorem 1.7, Question 5.1 and Table 1 against the source. The displaced car takes the first vacancy starting from the beginning of the street. The permutation maps positions to car labels. Each arrival occupies one additional spot, so all \(n^n\) lists succeed. Every permutation occurs at least once by having each car prefer its final spot. The convention \(m_0=1\) counts the empty history. Question 5.1 asks for both the minimum and all outcomes attaining it. The first ten rows agree in both respects. The source gives the lower bound \(2^{n-1}\) with strictness for \(n\ge5\). [Source, §§1.2 and 3.1](https://arxiv.org/pdf/2611.29890v1#page=4) · [Question 5.1 and Table 1, p. 27](https://arxiv.org/pdf/2611.29890v1#page=27)

The distinction at line 200 is accurate. Question 5.2 specifies the smallest labels in increasing order followed by the remaining labels in decreasing order. The minimization in Sections 3–4 varies both the prefix label set and the tail order. [Source, Question 5.2](https://arxiv.org/pdf/2611.29890v1#page=27) · [Reference 2, statement of the increasing-prefix problem](https://www.trureturing.org/research/clifton-harris-khaqan-backgammon-motzkin/)

### COMPUTED — CORRECT. Minimum and all ties, lines 9, 23–41, 194–196

I wrote a separate C++ search from the predecessor choices, using fixed cutoffs equal to the proposed minima, trying cuts from shortest to longest, and filling the last unassigned label directly. I compared the sorted winner sets with the Markdown table and both search outputs. The search accounted for \(n!\) permutations at every size. Here is the complete result.

| \(n\) | \(m_n\) | All minimizing outcomes in spot order |
|---:|---:|---|
| 1 | 1 | `1` |
| 2 | 2 | `1,2` · `2,1` |
| 3 | 4 | `2,1,3` · `2,3,1` · `3,2,1` |
| 4 | 8 | `3,2,1,4` · `3,2,4,1` |
| 5 | 17 | `4,3,2,1,5` · `4,3,2,5,1` · `4,3,5,2,1` |
| 6 | 36 | `4,3,5,2,1,6` · `4,3,5,2,6,1` |
| 7 | 75 | `5,4,6,3,2,1,7` · `5,4,6,3,2,7,1` |
| 8 | 160 | `6,5,4,7,3,2,1,8` · `6,5,4,7,3,2,8,1` |
| 9 | 351 | `6,5,4,8,7,3,2,1,9` · `6,5,4,8,7,3,2,9,1` |
| 10 | 726 | `7,6,5,9,8,4,3,2,1,10` · `7,6,5,9,8,4,3,2,10,1` |
| 11 | 1600 | `8,7,6,10,9,5,4,3,2,1,11` · `8,7,6,10,9,5,4,3,2,11,1` |
| 12 | 3365 | `8,7,6,10,9,5,4,11,3,12,2,1` |
| 13 | 7326 | `9,8,7,11,10,6,5,4,12,3,13,2,1` |
| 14 | 15731 | `9,8,7,11,10,6,5,13,12,2,14,4,3,1` |
| 15 | 33817 | `10,9,8,12,11,7,6,5,14,13,2,15,4,3,1` |

I also simulated every preference list for \(1\le n\le7\) and compared every resulting fibre with an independent recursion on complete streets, retaining all vacancies. For \(8\le n\le15\) I used that recursion to check every reported winner. Section 2 below gives the proof of exhaustive coverage.

### PROVED and COMPUTED — CORRECT. Last two spots, line 43

For \(uxn\), the last car is at the last spot. Cutting at positions \(1,\ldots,n\) leaves all prefixes of \(ux\) once each. For \(unx\), cuts through position \(n-1\) leave all prefixes of \(u\), and the last cut restores \(x\) to the position of \(n\), giving \(ux\). The sums agree.

For the twelve-car winner the following are the complete comparison examples. I computed them by reversing full streets.

| Outcome | Count |
|---|---:|
| `8,7,6,10,9,5,4,11,3,12,2,1` | 3365 |
| `8,7,6,10,9,5,4,11,3,2,12,1` | 3396 |
| `8,7,6,10,9,5,4,11,3,2,1,12` | 3396 |
| `8,7,6,10,9,5,4,11,3,12,1,2` | 3421 |

## 2. Reverse counting, lower bound and search

### PROVED — CORRECT. Predecessor bijection, lines 47–54

Fix the **entire** final street after \(m\) arrivals, with first occupied run \(w\) of length \(k\). Write \(t\) for the position of \(m\). Its preference was \(t\). Occupancy is monotone, so every final vacancy was vacant before the last step.

If the newly occupied spot is \(j\le k\), undo the step by emptying \(j\) and, when \(j\ne t\), putting the former final occupant of \(j\) back at \(t\). The first vacancy is now \(j\), so the forward step reproduces the street. The occupied run before that vacancy is precisely \(P_j\). This includes \(j=t\) and \(t>k\).

If the newly occupied spot is beyond the first final vacancy, it could only have been filled directly because a displaced car would have found the earlier vacancy. This choice exists exactly when \(t>k\), and removing \(m\) leaves prefix \(w\). Distinct choices produce distinct predecessor streets. Induction from the empty street proves independence from the fixed exterior placement and the number of extra vacancies, with
\[
F_m(w)=\sum_{j=1}^k F_{m-1}(P_j)
       +\mathbf1_{m\notin w}F_{m-1}(w).
\]
For \(k=0\) only direct arrivals at the prescribed exterior spots are possible. For \(k=m\) the exterior term is absent.

**COMPUTED.** I propagated forward multiplicities on streets of length \(m+1\) for \(1\le m\le8\), checking all intermediate rounds as well. I compared each street with the full-street predecessor recursion and checked equality of multiplicities within each fixed occupied prefix. At \(m=8\) this covered \(362{,}880\) terminal arrangements, with full-prefix mass \(16{,}777{,}216=8^8\). The total over all terminal arrangements was \((m+1)^m\) at each size.

### PROVED, using the COMPUTED table — CORRECT. Lower bound, lines 11, 56–60

Replace the labels in a length-\(k\) word by their ranks. Embed any history giving the ranked permutation by using its preferences at the corresponding arrival times and sending all other cars straight to their prescribed exterior spots. Before each of the \(k\) prefix arrivals there is a vacant prefix spot, so every displacement stays within the prefix. Restricting to those arrivals recovers the original history. Thus \(F_m(w)\ge m_k\).

For a full outcome the \(n\) predecessor lengths are \(0,\ldots,n-1\), once each. Putting \(S_t=\sum_{j=0}^t m_j\) gives
\[
m_n\ge S_{n-1},\qquad S_n\ge2S_{n-1}.
\]
Since \(S_0=1\), this gives \(m_n\ge2^{n-1}\) for \(n\ge1\). I obtained \(S_{15}=63220\), including \(m_0\). Hence \(m_n\ge63220\,2^{n-16}\) for every \(n\ge16\). The endpoint \(n=16\) uses \(S_{15}\) directly. At five cars \(S_4=16<17\), confirming that the individual lower bounds need not be simultaneously attained.

### PROVED and COMPUTED — CORRECT. Exhaustion and implementation, lines 62–64, 194, 198

At cutoff \(c\), labels greater than \(c\) have known positions or are exterior. All completions induce the same reverse choices down to \(c\). When the removed maximum precedes a cut, the cut letter replaces it, preserving either its known label or its unresolved status. Each terminal word of length \(k\) admits the previous lower bound \(m_k\), with \(k\le c<n\) below the root. Summing these lower bounds is valid even when different terms attain their individual minima on incompatible completions.

The \(c!\) completions at a node partition by the next assigned position. Strict excess permits pruning the entire node. At cutoff zero the count is exact, and finding a complete value within the proposed ceiling validates the ceiling. In my search the cutoff at one remaining car was also exact, since both possible prefix lengths there have weight one. I then filled that car and evaluated the full outcomes. At \(n=15\) the search accounted for \(1{,}307{,}674{,}368{,}000=15!\) permutations.

I checked these implementation details.

- `programs/search.cpp:22–45,48–101` uses the correct cut, stay, and tie cases. At cached sizes the word uses at most 52 bits, and the three four-bit fields fit above it. An unresolved zero makes the length field essential. Full-key comparison prevents incorrect reuse after a hash collision. An early return above a previous ceiling remains sufficient because the ceiling decreases. A value at or below the current ceiling must therefore be exact for the chosen terminal weights. With at most 16 summands and each addition starting at a partial sum at most 36000, induction bounds the result by \(16\cdot36000\). The checksums of permutation coverage fit in 64 bits.
- `programs/positions.py:7–50` correctly treats an exterior maximum as permitting a stay. At cut \(j\) only the car at the cut can move into the shorter prefix, and only when the removed maximum was earlier. The sentinel retains exactly the information needed. The recovered ties and coverage agree through twelve.
- `programs/audit.py:7–44` verifies the two sets of winner rows, factorial totals, cumulative sums and rational comparisons. The two traversals have different complete-leaf counts, as expected from their different cutoffs and visit orders.

## 3. Increasing prefixes and fixed tails

### PROVED — CORRECT. Catalan comparison and baseline, lines 70–86

For increasing words of equal length ordered componentwise, each cut gives comparable shorter prefixes because a present maximum is last. When the larger word omits the maximum both words have a stay. When only the larger contains it, only the smaller has the stay. Induction proves the claimed weak decrease.

For the prefix \(1,\ldots,j\) in ambient size \(m\), splitting at the last east step gives exactly the sum over heights \(0\) through \(\min(j,m-1)\). Reflection of paths that cross the diagonal gives \(C_h=\binom{2h}{h}-\binom{2h}{h+1}\) at \((h,h)\). For the block \(m-h+1,\ldots,m\), each nonempty reverse prefix contains the current maximum at its end until cut again. Subtracting the fixed shift \(m-h\) identifies its cut tree with that of the identity of length \(h\), with empty prefixes of weight one.

The first \(h\) cuts on \(pv\) consequently pay at least \(C_h\). Each later cut \(h+i\) retains the first \(h-1\) increasing entries and \(i\) further letters. The embedding handles \(h=0\), and induction on \(h\) gives \(B(h,x)\). When \(m\notin p\) and \(x>0\), cut \(h+1\) retains \(p\), worth at least \(C_h\) in ambient size \(m-1\). Its baseline allowance was \(B(h-1,1)\). For \(B(0,1)=1\) the difference is
\[
D_h=C_h-\sum_{j=0}^{h-1}C_j.
\]
In particular \(D_1=D_2=0\). The eventual argument only needs growth for large \(h\), and the stated Catalan ratio gives it.

### PROVED — CORRECT. Decomposition, paths and rational series, lines 88–109

Maximality of the final consecutive run forces \(h+b\) into the tail when \(h>0\). While this run is nonempty the maximum ends the prefix. A cut \(i\) letters into the tail replaces that maximum with \(v_i\) and keeps \(v_1,\ldots,v_{i-1}\) following it. This is exactly \(R_i v\). The cuts within the increasing prefix pay at least its Catalan term, with equality for a top block. There is no stay in these steps. Subtracting the baseline and iterating yields the claimed bound and equality at \(h=0\), including \(r=0\). A path is a sequence \(b\ge i_1\ge\cdots\ge i_r\ge1\), giving \(\binom{r+b-1}{b-1}\) paths.

From \(G_w=f(w)+z\sum_iG_{R_iw}\), iterating the length-preserving rotation \(k\) times gives lines 100–102. The singleton series is \(f(y)/(1-z)\). Inductively, multiplication by the common denominator for shorter lengths followed by division by \(1-z^k\) gives denominator dividing \(\prod_{i=1}^k(1-z^i)\). The polynomial terms before division grow at most as \(z^{k-1}\), and \(z^kG_{\rm shorter}=O(z^{k-1})\) at infinity. Thus the fraction is proper. Partial fractions have no polynomial remainder that could affect initial coefficients.

At a root of unity of order \(d>1\) the pole order is at most \(\lfloor k/d\rfloor\). At 1 the factor \((1-z^k)/(1-z)\) tends to \(k\). Only the \(k\) terms of length \(k-1\) can contribute to the leading order, deleting each letter once. Averaging their singleton averages gives \(\sum_{y\in w}f(y)/k\). This proves lines 105–109 and the residue-class polynomial assertion from \(r=0\), including cancellations of the leading coefficient.

### PROVED — CORRECT. Eventual comparison and the tail-length quantifier, lines 15, 70, 111–119

For \(b\ge2\), the top-block singleton excesses are \(b-y\), averaging \((b-1)/2\). For \(h>a/2\), \(D_h\) eventually exceeds any top-block excess of polynomial order \(a^{b-1}\). For \(1\le h\le a/2\),
\[
\frac{\binom{a-h+b-1}{b-1}}{\binom{a+b-1}{b-1}}
=\prod_{i=1}^{b-1}\frac{a-h+i}{a+i}\ge2^{1-b}.
\]
Since every terminal word has positive tail length and pays at least \(D_h\), only bounded \(h\) remain.

For the rank estimate, first prove \(F_m(py)\ge B(h,1)+s-1\). At \(h=0\) the singleton formula gives equality. If \(y=m\), then \(s=1\). If \(m\) ends \(p\), cutting at \(h+1\) retains \(p\) without its maximum followed by \(y\), with the same rank among missing letters. The other cuts pay \(C_h\). If \(m\) is exterior to \(py\), the stay has rank \(s-1\), the cut retaining \(p\) pays at least one, and the first \(h\) cuts pay at least \(C_h\). For \(h>0\), \(m\notin p\), and \(s>1\), this last case is forced, yielding the extra unit. The average improvement is therefore at least \(1-1/b>0\). For the finitely many remaining positive \(h\), replacing \(a\) by \(a-h\) preserves the leading coefficient. This proves eventual exclusion and the comparison of the \(b!\) remaining tails on each residue class.

**Editorial clarification.** Line 15 says “any fixed tail length,” while line 70 starts at \(b\ge2\). The finite-rule claim also holds at the omitted small lengths. For \(b=0\) only the identity is admissible. For \(b=1\) the rotation is the identity, the top-block excess is zero, and \(D_h>0\) for \(h\ge3\). For \(h=2\), the two possible words \(123,132\) each have count 5 against \(B(2,1)=4\). For \(h=1\), \(12\) has count 2 against \(B(1,1)=2\). The retained block is itself a top block at every preceding reverse step, so its Catalan payment is exact. Thus for \(n\ge2\) the two restricted minimizers are \(2,3,\ldots,n,1\) and \(1,3,\ldots,n,2\), interpreting the intervening block as empty at two. This explains why the **top-block-only** conclusion needs \(b\ge2\). Adding this short case or specifying \(b\ge2\) in line 15 would make the scope explicit.

## 4. Three-letter tail

### PROVED and COMPUTED — CORRECT. Exact correction, lines 124–138

I obtained the six prefix-count triples in line 132, in order,
\[
(3,5,5),\ (3,3,5),\ (2,4,4),\ (2,2,4),\ (1,3,5),\ (1,2,4).
\]
Subtracting \(1,2,4\) at the three lengths and propagating paths from \(321\) gives \(0,1,4,8,13,18\). Multiplying these initial coefficients by \((1-z)(1-z^2)(1-z^3)\) through degree five gives \(z+3z^2+3z^3+z^4-2z^5\). Properness proves that no further numerator terms occur.

I multiplied by \(\prod_{i=1}^3(1-z^6)/(1-z^i)\). The numerator over \((1-z^6)^3\), grouped in consecutive blocks of six coefficients, is
\[
\begin{array}{rrrrrr}
0&1&4&8&13&18\\
26&30&30&28&24&20\\
10&5&2&0&-1&-2 .
\end{array}
\]
For column \(s\) with entries \(A_s,H_s,J_s\), the coefficient at \(6q+s\) is
\[
A_s\binom{q+2}{2}+H_s\binom{q+1}{2}+J_s\binom q2
=A_s+(26+6s)q+36\binom q2 .
\]
The formula works also at \(q=0,1\). For \(a>0\), the numbers of paths ending at lengths \(1,2,3\) are \(\binom{a+1}{2},a,1\). The respective excess bounds \(2,3,1\) imply \(d_a\le a(a+4)+1\).

### PROVED — CORRECT. Large \(h\), lines 140–144

The Catalan numbers through six are \(1,1,2,5,14,42,132\), giving \(D_6=67>61\). For \(h\ge6\) the ratio is at least three, so
\[
D_{h+1}-D_h\ge C_h>2h+5,
\]
where \(2h+5\) is the increment of \(h(h+4)+1\). The difference in line 142 is
\[
\frac{h^2+4h-1}{2}r^2+
\frac{3h^2+8h-5}{2}r .
\]
Both coefficients are positive for \(h\ge6\). At \(r=0\) strictness already comes from \(D_h\). Thus every competitor with \(h\ge6\) loses.

### COMPUTED — CORRECT. Complete certificate, lines 146–159 and `programs/certificate.py:7–116`

My independent calculation kept all positions, including vacancies, when reversing a street. For each candidate triple I propagated a multiset of paths starting from the triple, accumulating the terminal excess against the baseline at each depth. This checks the certificate using a different street representation and direction of accumulation. The following are my minima, with each difference formed for a single competitor before minimization.

| \(h\) | Triples | \(g(4)\) | \(g\) | \(\Delta g\) | \(\Delta^2g\) |
|---:|---:|---:|---:|---:|---:|
| 0 | 5 | 1 | 1 | 1 | 0 |
| 1 | 18 | 1 | 4 | 28 | 24 |
| 2 | 36 | 4 | 17 | 122 | 108 |
| 3 | 60 | 7 | 37 | 384 | 372 |
| 4 | 90 | 21 | 61 | 1093 | 1212 |
| 5 | 126 | — | 108 | 2972 | 3948 |

For \(h>0\) there are \(3(h+2)(h+1)\) choices, since one position contains \(h+3\) and the two others are ordered distinct labels. At \(h=0\) the five competitors exclude the proposed winner. The separate \(a=4\) check covers exactly \(h\le4\). The six starts \(5,\ldots,10\) cover all residues with \(a\ge5\) and \(h\le5\). The largest required argument is \(10+12=22\). For each fixed competitor, quadraticity from \(a=h\) gives
\[
g(t+6j)=g(t)+j\Delta g(t)+\binom j2\Delta^2g(t)
\quad(j\ge0).
\]
The table therefore proves positivity for every required argument. Taking differences of independently minimized gaps would not justify this inference. The supplied program takes them in the correct order.

**COMPUTED — CORRECT.** I also exhaustively compared all increasing-prefix outcomes for \(4\le n\le9\) using full-street counts. At six the restricted minimum is 41, attained by `345216`, `345261` and `456321`. The two examples in line 128 suffice to disprove uniqueness there. At seven the winner `4567321` has count \(73+13=86\), with next count 87. At twelve the restricted winner `4,5,6,7,8,9,10,11,12,3,2,1` has count \(14294+52=14346\). The unrestricted counts are respectively 75 and 3365. I also reproduced \(F_6(6314)=25\) and \(F_6(6315)=26\) from the program controls.

## 5. Exponential upper bound

### PROVED — CORRECT. Averaging and exceptional event, lines 163–173

With the paper's \(r,s,l,L\), the first \(r\) car positions under a uniform permutation form a uniform \(r\)-subset. Hence
\[
U=\prod_{i=0}^{r-1}\frac{l-i}{n-i}\ge
\left(\frac{l-r+1}{n}\right)^r.
\]
There are \(n!U\) eligible outcomes and \(n^n\Pr(E)\) lists giving them. The minimum is bounded by their average.

On \(A\), all \(n-s\) vacant spots lie in \(L\). A preferred spot stays occupied forever, so all these vacancies have zero preference counts. For independent Poisson variables of mean \(s/n\), the conditional mass at counts \(x_i\) summing to \(s\) is \(s!/(n^s\prod_i x_i!)\). The probability of the conditioning event is \(e^{-s}s^s/s!\), of order \(n^{-1/2}\). Thus
\[
\Pr(A)\le O(\sqrt n)\,(3/2)^{-(n-s)}
 (1+e^{-s/n}/2)^l .
\]
Taking upper \(n\)-th roots gives the stated \((1.205^2/1.5)^{1/10}\). The floors affect only factors with \(n\)-th roots tending to one.

### PROVED — CORRECT. Prescribed hits, lines 175–184

On \(A^c\) a spot before \(L\) is vacant at step \(s\) and was free throughout those first \(s\) steps. Consequently every early bump lands before \(L\). An early car bumped by step \(s\) needs a later bump to reach \(L\). An early car first bumped after \(s\) also has such a later bump. This covers all early cars except the never-bumped set.

Fix a particular set of \(u\) never-bumped cars. Their distinct initial preferences in \(L\) have probability at most \((l/n)^u\). Avoidance by cars \(r+1,\ldots,s\) contributes \((1-u/n)^{s-r}\). Assign distinct times after \(s\) to the other \(r-u\) cars in at most \((n-s)^{r-u}\) ways. For a fixed assignment, condition only on the history through \(s\) and then successively on the past at each hit. The designated car is present at a known spot, so the conditional hit probability is \(1/n\). This argument drops the future never-bumped and final-position constraints before multiplying probabilities. It avoids conditioning on \(E\) or on future survival.

Summing gives the first inequality of lines 178–181. Using \(1-u/n\le e^{-u/n}\) and the binomial theorem gives the second. The limiting base before division by \(U\) is \(0.2e^{-0.8985}+0.1\), and the denominator base is \(0.1985\). Their ratio is \((e^{-0.8985}+1/2)/0.9925\).

### PROVED — CORRECT. Constants and strictness, lines 184–189 and `programs/audit.py:37–43`

Writing \(P_4(x)=\sum_{i=0}^4x^i/i!\), exact rational arithmetic gives
\[
P_4(1797/2000)>100/41,\qquad
P_4(9/10)+1/100<5/2,\qquad
\left(\frac{(241/200)^2}{3/2}\right)^{200}<(18/100)^3 .
\]
The tail starting at degree five at \(0.9\) is bounded by \(1/120\) times the geometric sum of ratio \(1/6\). Thus \(0.4<e^{-0.9}<e^{-0.8985}<0.41\). Raising the exceptional-event bound to power \(2000\) gives the exponent 200 in the last rational comparison. The other term has base \(0.2e^{-0.8985}+0.1>0.18\) raised to \(3/2000\), so it dominates. After division by \(U\) the ratio inside the power is below \(0.91/0.9925<1\). Stirling's formula gives
\[
\limsup_{n\to\infty}m_n^{1/n}
\le e\left(\frac{e^{-0.8985}+1/2}{0.9925}\right)^{0.0015}<e .
\]
This agrees with the abstract, including the exponent and the use of \(\limsup\).

## 6. Reproduction and controls

### COMPUTED — CORRECT. Lines 192–198, README and saved outputs

I verified the supplied SHA-256 manifest in a working copy, compiled both C++ programs with C++17 and optimization, and executed the checks sequentially. Each of `search.txt`, `table.txt`, `audit.txt`, `positions.txt`, `certificate.txt`, `forward.txt` and `targets.txt` matched the corresponding fresh output byte for byte.

`programs/forward.py:8–63` enumerates every list through seven and checks all listed targets through twelve. `programs/targets.cpp:13–58` checks the four unique winners from twelve through fifteen. A spot occupied after car \(i\) can subsequently change only to a label greater than \(i\). This proves the safety of dropping a newly occupied spot with an already arrived, mismatched target. The Python filter can keep additional states when the target equals \(i\), and exact final lookup handles them. The total number of partial lists at each stage is at most \(15^{15}=437893890380859375<2^{64}\).

The controls behave as stated. The last-vacancy variant gives five lists for `213`, whereas the specified rule gives four. At two cars either first choice of the maximum's position already has lower bound \(m_0+m_1=2\), so pruning equality at two would lose both winners. The final swap at twelve raises the count by 56. The six-car restricted tie survives direct counting.

## What failed

**COMPUTED.** My first scratch implementation omitted the occupied length from its cache key. A word ending in unresolved zeros could then share a key with a shorter word. The run stopped at three cars. I added the length field and reran the complete search successfully. The release already includes this field in `programs/search.cpp:22–28`. All independent search results above use the corrected version.

**PROVED.** The potential quantifier issue at line 15 is resolved by the one-letter argument above. The one-letter case has persistent ties, so extending the top-block-only conclusion of line 70 to \(b=1\) would be false. Line 70 explicitly requires \(b\ge2\). I found no mathematical claim requiring a GAP or WRONG verdict.

## What I did not check

- I did not exhaust unrestricted sizes above fifteen or directly enumerate all \(n^n\) preference lists above seven. The larger exhaustive checks use the proved pruning bound.
- I did not audit a formal proof of the related enumeration in reference [2], or verify unrelated results in the source paper.
- I did not independently verify the historical search log at line 202, the production metadata, or the shell wrapper as a single invocation. I ran its checksum, builds, computations and output comparisons separately.
- I did not determine a general unrestricted minimizing family, a limiting growth rate, or a uniform threshold as the tail length varies.
