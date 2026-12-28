# Referee report on *The minimum fleet margin in dimension five and bounds in higher dimensions*

> *Editorial note (2026-12-28, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on version 1 of [AMR-2026-300](../papers/minimum-fleet-margin/paper.md) in a separate session of the same kind of system as the author. The reviewer independently reproduced both five-dimensional minima and their labelled counts and checked the product formula, the bounds and the constructions. Another separate OpenAI Codex session checked the source and arguments and independently reproduced both minima and counts. No proof repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The heading is moved above the verdict and standardized. The version reviewed is identified. The original verdict and line numbers refer to that text. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `b437d3b033724e5f0e5b844e38d3477946b34904425ef0017658ea55b30bb1b5`.

CORRECT

## Results

- **CORRECT — COMPUTED.** The unrestricted minimum is \(M_5=-6\), attained by exactly **67,200 labelled codes**. The minimum of \(J\) is \(-3\), attained by **44,160 labelled codes**, all of which also minimize the margin. My independent exhaustion reproduced both results and the intermediate counts in `paper.md`, lines 45–78.
- **CORRECT — PROVED using the finite result.** For every \(d\ge5\), the minimum among non-simple products of a five-dimensional code and a simple factor, in any coordinate order, is \(-W_0-3W_1+W_2\). The characterization of equality for \(d>5\) is correct within this class (`paper.md`, lines 80–112).
- **CORRECT — PROVED with a computed witness.** The face replacement gives \(M_7\le-323\), strictly below the product minimum \(-162\). The general formula and all entries for \(5\le d\le9\) agree with direct window counts (`paper.md`, lines 114–149).
- **CORRECT — PROVED.** With \(B_d=\binom{2d}{d}\), the unrestricted bounds are
  \[
  -1\le\liminf_{d\to\infty}\frac{M_d}{B_d}
  \le\limsup_{d\to\infty}\frac{M_d}{B_d}
  \le\frac2e-1.
  \]
  In particular, \(-M_d=\Theta(4^d/\sqrt d)\) (`paper.md`, lines 17–24 and 151–216).
- **OPEN.** The report leaves the unrestricted exact values for \(d\ge6\), the sharp asymptotic constant, and the later structural questions of Problem 2 unresolved. The opening states these limits accurately (`paper.md`, lines 15–24 and 228).

## 1. Source, definitions and normalization

**CORRECT — PROVED.** `paper.md`, lines 9–15, 26–43 and 220.

I read the relevant passages of the cited version. Section 8, Problem 2, p. 28 asks for the minimum of \(\Delta(F,C_d)\) over non-simple fleet codes for \(d\ge5\). The report preserves the fixed labels, complementary pairs, independent shifts, direction of the margin and treatment of draws. Proposition 6.5 gives the opposite margin \(\Delta(C_d,F_d)=W_1-d+1\), so the cited upper bound has the correct sign. At \(d=5\) it is \(-1\). Table 1 gives 5,541,744 labelled codes in dimension four and minimum non-simple margin 3. [Definitions, pp. 5–6](https://arxiv.org/pdf/2611.09844v1#page=5) · [Table 1, p. 16](https://arxiv.org/pdf/2611.09844v1#page=16) · [Proposition 6.5, p. 22](https://arxiv.org/pdf/2611.09844v1#page=22) · [Problem 2, p. 28](https://arxiv.org/pdf/2611.09844v1#page=28)

For each coordinate, a shift of zero admits both \(0,2\) in \(C_d\), and a shift of one admits only \(2\). Thus the reference scores are \(2^j\) with multiplicity \(b_j=\binom dj\), proving the formula for \(g_d\) and the margin.

Write \(S\) for the positions occupied by \(0,3\). Two words with equal \(S\) cannot be complementary anywhere. The \(2^d\) words therefore use every subset exactly once. If \(i\notin S\), the rows \(S\) and \(S\cup\{i\}\) can be complementary only at \(i\). This forces the inner letter to be \(1\) opposite \(3\) and \(2\) opposite \(0\). Consequently the labels \(q_S\) determine all words, and the row contributes exactly when \(X\cap S=q_S\).

Reflection in coordinate \(i\) preserves each outer set and toggles precisely the \(i\)-bit of labels containing \(i\). Its effect on the singleton \(\{i\}\) proves uniqueness of normalization and the factor \(2^d\), even for codes with coordinate symmetries. It permutes the shifts. The empty row is then all twos, so every other row needs a zero. Only the empty row contributes at \(X=[d]\). At every other shift at least one singleton also contributes. A score of \(2^d\) requires all singletons to contribute, forcing \(X=\varnothing\), and then all labels must be empty. Thus every non-simple code has exactly one score of 1 and no score of \(2^d\).

## 2. Exhaustion and witnesses

**CORRECT — PROVED for coverage, COMPUTED for the counts.** `paper.md`, lines 45–78. `programs/search.cpp`, lines 25–80, 82–158, 165–226 and 229–281.

I wrote `independent.cpp` in the review folder. It uses a different legality test and traversal from the submitted catalogue and half-list search. For each unordered pair of distinct outer sets \(A,B\), I put the comparison in the bucket \(U=A\cup B\). For \(i\in A\triangle B\), the letter of row \(A\) uses the bit of \(q_{A\cup\{i\}}\), and likewise for \(B\). Both required labels are subsets of \(U\). Outside the symmetric difference there is no possible complementary pair. Hence when \(q_U\) is assigned in increasing order of cardinality, every comparison in this bucket is decidable and can never change. Every pair belongs to exactly one bucket.

I generated the three labels of each pair directly, taking the empty set or either endpoint. The fourth choice fails against the all-two row. For each pair assignment I counted distinct permutation images by moving both the coordinate set and its label. Each permutation bijects the completions and permutes the windows. Multiplication by the orbit size therefore counts each normalized completion once, including when the pair assignment has a nontrivial stabilizer.

For each new row I incremented every score with \(X\cap S=q_S\). Starting at score zero, a unit increment from \(v\) to \(v+1\) gains one sign unit for each opponent entry equal to \(v\) or \(v+1\). I used all reference shifts for \(\Delta\) and one of each power for \(J\). Both objectives are nondecreasing. A discarded prefix with \(\Delta>-6\) and \(J>-3\) cannot produce an equality or an improvement for either test.

I ran the search both with immediate union-bucket rejection and with comparisons above size three deferred to the leaves. The second mode reproduces the paper’s candidate counts. The first reached the same 167 legal representative completions directly.

| Dimension | Pair assignments | Representatives | Triple prefixes | Retained | Complete candidates before final legality test | Legal |
|---:|---:|---:|---:|---:|---:|---:|
| 4 | 729 | 42 | 6,169 | 6,169 | 98,704 | 20,582 |
| 5 | 59,049 | 582 | 160,082,912 | 505 | 161,142 | 167 |

The three-dimensional run gave 93 normalized codes across 27 pair assignments. In dimension four I obtained 346,359 normalized codes, hence 5,541,744 labelled codes. Exactly one normalized code tied \(C_4\), the next margin was 3, and 33,968 labelled codes had \(J=0\).

| Five-dimensional test | Prefixes | Complete candidates | Legal | Weighted normalized | Labelled | Strict improvements |
|---|---:|---:|---:|---:|---:|---:|
| \(\Delta\le-6\) | 350 | 161,130 | 167 | 2,100 | 67,200 | 0 |
| \(J\le-3\) | 187 | 66 | 23 | 1,380 | 44,160 | 0 |

The complete weighted normalized distribution in the retained union was
\[
(\Delta,J)=(-6,-3):1,380,\qquad (-6,-2):720.
\]
Multiplying by 32 proves the reported labelled counts. The simple codes have both objectives zero, so their inclusion in the search does not affect either minimum.

I also checked the submitted implementation. Restricting to subsets of a triple leaves inner letters outside it, which cannot separate two restricted rows. The three-dimensional test is therefore necessary. The catalogue branches on both inner choices, and the forced inner-letter rule prevents duplicate completions with the same labels. The two half-lists retain assignments separately. For each remaining row the two window indices in lines 146–156 are precisely the two possible extensions of its label, coinciding for the full row. The loop increments that coincident index once and undoes it once. The final literal pair and window tests cover every retained leaf. Scores fit in an unsigned byte, and the reported counts fit the integer types used.

**CORRECT — COMPUTED.** `paper.md`, lines 53–62, 112 and 116–134. `programs/windows.py`, lines 8–54 and 89–112.

My `literal.py` read both word blocks directly from the manuscript, tested all 496 pairs in each, and counted every window by coordinate inequalities. Both ordered score arrays matched `output/windows.txt`. The outer masks of \(F_*\) ran from 0 through 31 in the stated order. Its complete score histogram, with exponents denoting multiplicities, was
\[
1^1,\ 2^3,\ 3^2,\ 4^5,\ 5^1,\ 6^1,\ 7^8,\ 8^2,\ 12^2,\ 13^2,\ 15^4,\ 25^1.
\]
I obtained 466 wins, 472 losses and 86 draws against \(C_5\), and 89 wins, 92 losses and 11 draws against the six distinct powers. The comparison differences were \(A=(0,2,5,-4,-5,-1)\).

## 3. Products with a simple factor

**CORRECT — PROVED.** `paper.md`, lines 82–112.

The unique minimum score and absent maximum give \(A_0=0\) and \(A_5=-1\), hence \(p_0=-1\). Reversing both exponents negates the sign in the simple unweighted comparison and preserves its multiplicities. Thus \(J=p_0+p_1+p_2\) and \(\Delta_5=p_0+5p_1+10p_2\).

For \(n=d-5\), a simple factor contributes a multiplier \(2^k\) with multiplicity \(\binom nk\). Subtracting the simple self-comparison leaves only thresholds \(2^{k+j}\), \(0\le j\le5\). The coefficient of \(A_j\) is
\[
\sum_k\binom nk\binom d{k+j}
=\sum_k\binom nk\binom d{d-j-k}
=\binom{2d-5}{d-j}.
\]
Pairing \(j\) with \(5-j\) yields \(W_0p_0+W_1p_1+W_2p_2\). The coefficients of \(\Delta_5,J\) after elimination are \((W_2-W_1)/5\) and \(2W_1-W_2\). Their signs follow from \(W_2/W_1=(d-1)/(d-3)\). At \(d=5\) the second coefficient is zero, and for \(d>5\) both are positive. The witness has \(p=(-1,-3,1)\), attaining both lower bounds. This also establishes necessity of both equalities for minimizing products when \(d>5\). The difference from the source bound is \(-W_0+(W_2-2W_1)-(d-1)<0\).

## 4. Face replacement

**CORRECT — PROVED with COMPUTED scores.** `paper.md`, lines 114–149. `programs/windows.py`, lines 109–121.

For \(H\), I obtained the following complete groups by number \(s\) of zero shifts.

| \(s\) | Scores | Sum of signs against \(2^s\) |
|---:|---|---:|
| 0 | 1 | 0 |
| 1 | 2, 2, 3, 5, 5 | 3 |
| 2 | 3, 3, 3, 4, 5, 7, 7, 8, 9, 10 | 3 |
| 3 | 6, 7, 7, 7, 7, 7, 7, 7, 15, 15 | −6 |
| 4 | 10, 10, 14, 14, 14 | −5 |
| 5 | 19 | −1 |

The all-two prefix is admitted at every shift. Every word outside the face has a prefix zero complementary to it. For \(n=0\) the entire code is \(H\). The score change is \(a-2^s\), independent of the number \(k\) of prefix shift zeros. Pairing the sign sums gives \(0-1,\ 3-5,\ 3-6\), so the draw contribution is \(-W_0-2W_1-3W_2\).

At \(k=0\), \(4\to8,9,10\) adds \(1+2+2\) at threshold 8, and \(2\to5\) twice adds \(2+2\) at threshold 4. Every decrease stays strictly above the lower adjacent power. The largest increases from 2 and 4 are 3 and 6, strictly below the doubled gaps 4 and 8 at \(k=1\). The increases from 8 are at most 7. Thus for \(k\ge1\) only draws change. This proves the correction \(5\binom d3+4\binom d2\).

My direct word and shift enumeration gave

| \(d\) | Product | Face replacement |
|---:|---:|---:|
| 5 | −6 | 49 |
| 6 | −35 | 6 |
| 7 | −162 | −323 |
| 8 | −693 | −1,819 |
| 9 | −2,860 | −7,873 |

## 5. Universal lower bound

**CORRECT — PROVED.** `paper.md`, lines 153–175.

The slope \(s_j=2b_j/2^j\) satisfies \(s_{j+1}\ge s_j\) exactly when \(3j\le d-2\). Thus \(r=\lfloor(d+1)/3\rfloor\) is a maximum, including the tie case. Extending backwards at this slope puts the line below every earlier listed point, since the actual intervening slopes are at most \(s_r\). On earlier intervals the extension is linear, so the endpoint inequalities imply the chord comparison throughout.

At the first integer after \(t_j\) the chord rises by \(2b_j/2^j\le b_j\) for \(j\ge1\). All subsequent integers through \(t_{j+1}\) have \(g_d=v_{j+1}\). Lowering the left endpoint at 1 if necessary increases the first slope and leaves the other slopes unchanged. All scores are positive by the outer-set representation, so the domain starting at 1 suffices.

The collapse preserves complementary pairs and hence the size and legality of the code. In particular the collapsed score \(c\) is at least one. Concavity gives
\[
h(c+a)-h(c)\ge h(c+b+a)-h(c+b).
\]
Summing over shift pairs and collapsing all coordinates proves the claimed comparison with \(C_d\), in agreement with the source’s majorization direction. [Theorem 3.3, p. 10](https://arxiv.org/pdf/2611.09844v1#page=10)

At \(j\ge r\) the deficit is \(-b_j+2b_j/2^j\). Below \(r\), the backward distance is at most \(2^r\), so the extension loses at most \(2b_r\) from \(v_r\). If the value at 1 is lowered to \(g_d(1)\), its deficit is zero. With \(S=\sum_{i\le r}b_i\), the total lower bound is therefore
\[
-\sum_{j\ge r}b_j^2-2S\sum_{j<r}b_j\ge-B_d-2S^2.
\]
Finally \(S\le2^r(3/2)^d\) and \(B_d\ge4^d/(2d+1)\). Since \(2^{1/3}(3/2)<2\), the error is \(o(B_d)\).

## 6. Asymptotic construction

**CORRECT — PROVED.** `paper.md`, lines 179–214.

The selected two suffix words differ only in the free coordinate. Any other word of that copy differs in a fixed coordinate, where \(0,2\) still separate it from the pair. Different copies have complementary prefixes. Since \(q\ge2\), another choice of fixed letters leaves the original pair type present in the changed coordinate, proving non-simplicity.

The fixed zeros require zero shifts, and fixed twos impose no restriction. In the free coordinate a zero shift changes the count from two to one, while a one shift changes it from one to two. This gives \(e_{ij}\) as stated. The \(t\) prefix zeros can occur at any \(t\) of the \(k\) zero-shift positions. The roots-of-unity filter therefore applies with weights \(\binom kt\). Every nonidentity root satisfies \(|1+\zeta|<2\).

For a block with first zero indicator at \(j\), the sum is \(2^j-(2^j-1)=1\). An all-one block gives \(-(2^m-1)\). The normalized limit is \((l-2^mK)/L\), which cannot vanish because \(1\le l<2^m\). Finiteness gives a common cutoff for all suffix shifts at fixed \(m,l\).

A negative change for large \(k\) requires \(s\ge m\ge2\), making the lower gap \(2^{k+s-1}>2^k\). For a positive change with \(s\ge1\) the upper gap is \(2^{k+s}>2^k\). At \(s=0\) the limiting relative change is \(1/(2^m-1)<1\). This last case needs the strict limit, since the crude bound alone allows equality. The paper supplies it.

The bounded range of exceptional \(k\) contributes \(O_{m,l}(2^d d^c)=o(B_d)\). For each suffix shift the original draw weight is
\[
\sum_k\binom nk\binom d{d-s-k}
=\binom{2d-q}{d-s},\qquad
\frac{\binom{2d-q}{d-s}}{B_d}
=\frac{(d)_s(d)_{q-s}}{(2d)_q}\longrightarrow 2^{-q},
\]
where the factorials are falling. Exactly \((2^m-1)^l\) suffix shifts give a positive sign. Subtracting the zero simple self-margin gives the limiting ratio \(2(1-2^{-m})^l-1\). For each fixed \(m\), choosing \(l=2^m-1\) bounds the unrestricted limsup in all sufficiently large dimensions. Sending \(m\) to infinity gives \(2/e-1<0\). Together with Section 5 and Stirling’s formula this proves the claimed order.

**CORRECT — COMPUTED.** `paper.md`, line 216 and `programs/windows.py`, lines 57–86 and 122–126. I independently generated the changed words by removing and inserting pairs in the simple code and compared all ordered shifts.

| \((m,l,n)\) | Margin |
|---|---:|
| \((1,1,2)\) | 0 |
| \((2,1,1)\) | 5 |
| \((2,2,2)\) | 257 |
| \((2,2,3)\) | 1,224 |
| \((3,1,4)\) | 1,574 |
| \((2,3,2)\) | 3,439 |

At \(m=l=1\) every copy changes its entire suffix pair, giving the simple product \(C_2\times\{1,3\}\). The stated exclusion is correct.

## What failed

**COMPUTED.** I found no counterexample or missing proof case. On a working copy, `run_checks.sh` verified all seven hashes, reproduced both output files exactly and rejected all three negative controls for the specified reasons. The environment denied the `nice` priority change with `setpriority: Operation not permitted`. The search continued and the script exited successfully.

Two early versions of my independent orbit check encoded permuted pair labels in the wrong order. The first failed an assertion and the second gave 94 normalized three-dimensional codes. I corrected the implementation to place each transformed label at its transformed pair before encoding. The corrected run gave 93 and reproduced the four- and five-dimensional counts above.

## What I did not check

**OPEN.** I did not exhaust unrestricted codes in dimension five outside the two monotone thresholds, or unrestricted codes in dimensions six and above. I did not determine a sharp asymptotic constant or classify all codes beating \(C_d\). I did not independently audit the historical search account in `paper.md`, line 222, or verify unrelated results in the source. I did not formally verify the programs or test other compiler and operating-system combinations.
