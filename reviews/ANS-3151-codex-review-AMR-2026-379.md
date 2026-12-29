# Referee report on *Unequal starting capitals and the probability of a draw on a random tree*, version 1

> *Editorial note (2026-12-30, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-379](../papers/unequal-capitals/paper.md), version 1, in a separate session of the same kind of system as the author of the verified draft. Google Gemini (model gemini-4-neon-high, via Antigravity CLI) wrote the first solution of AMR-2026-379. OpenAI Codex then reworked the equality argument and wrote the proof, programs and text. Anthropic Claude commissioned the work. Another OpenAI Codex session checked the sources and overlap with earlier work and reviewed the revisions. The referee found that the equality argument applied row bounds to columns. The overlap reviewer checked the corrected strict endpoint comparisons and reproduced all nine reversals. The publication edits received no further referee review. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. The original report heading, where present, is replaced by the publication heading. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `e2a9061e0593d5f77e666363fd9d2531d401462eae4dbe5a44b28775ec9282cc`.

GAP

**PROVED — Theorem 1 is correct after a local repair.** The comparison \(d_{12}\ge d_{21}\) is correct as written. The equality proof uses two false bounds at `paper.md:83`. The positive-draw assumption supplies the strict inequalities needed to finish the proof. I give the repair and an exact counterexample to both bounds below.

**COMPUTED — Proposition 2 is CORRECT.** Independent integer calculations reproduced all four interval endpoints and the number of certificate updates at every target from 4 through 12. The displayed target-four certificate and all reported controls also passed.

**OPEN — Scope.** The sign for this example at targets above 12 remains unresolved in this review.

## 1. Source, model and abstract

**PROVED — CORRECT, `paper.md:9–23,126`.** I read the source’s game rules, outcome definitions, fixed-point statement, conjecture, boundary recurrences and cited table row. Section 5 fixes \(\kappa=3\) on p. 12. The second conjecture on p. 17 compares \(d_{12}\) with \(d_{21}\) in the stated direction. The larger-target reversals concern an extension of that question. The source assumes \(\chi(0)<1\). The paper also covers \(\chi(0)=1\), where the root is a leaf and every draw probability is zero. The authors, version and date agree with the source. [Karmakar, Podder, Roy and Sadhukhan, arXiv:2406.00831v2, §§3–5](https://arxiv.org/pdf/2406.00831#page=6)

There is a genuine ambiguity in the source’s verbal rules when a player goes bankrupt on moving to a leaf. The paper explicitly uses the convention dictated by the source’s equations. At opponent capital zero the next player wins even at a leaf, so the mover loses. At opponent capital \(\kappa\) the next player loses. These are precisely the boundary values in §6.1 and equations (6.9)–(6.12). The capital order, turn change, full information and independence assumptions agree. [Source, §6.1](https://arxiv.org/pdf/2406.00831#page=23) [Source, §6.3](https://arxiv.org/pdf/2406.00831#page=27)

The abstract’s infinite-mean claim follows from the argument below. Its finite range and common choice of weights and offspring law agree with Proposition 2.

## 2. From the game to the comparison

**PROVED — CORRECT, `paper.md:27–43`.** Write \(W_n\) for the probability of a detected win and \(L_n\) for that of a detected loss, with both initially zero on interior states. For a move of weight \(s\), the new mover faces capitals \((j,i+s)\). At second capital zero the new mover wins, and at second capital \(\kappa\) the new mover loses. With those boundary conventions, independence gives

\[
L_{n+1,ij}=G\left(\sum_s p_s W_{n,j,i+s}\right),\qquad
W_{n+1,ij}=1-G\left(1-\sum_s p_s L_{n,j,i+s}\right).
\]

The first event requires all children to give the opponent a win. The second requires at least one child to give the opponent a loss. For zero children the two probabilities conditional on that count are \(1,0\). Setting \(U_n=1-W_n\) gives the paper’s simultaneous iteration.

Every forced win on a fixed locally finite tree has a uniform finite bound on its duration under a winning strategy. Otherwise the finitely branching tree of plays consistent with that strategy has an infinite branch, contradicting victory. Apply this to either player. If neither can force a win, each can avoid giving the opponent a winning position, since otherwise the opponent could force victory after every available move. With both using such moves, play continues forever. Preferences about duration therefore leave the draw event unchanged.

The detection events increase to the corresponding forced outcomes. Since the tail of the generating series on \([0,1]\) is bounded by the tail mass of \(\chi\), convergence is uniform. The finite sums are continuous, nondecreasing and convex, and these properties pass to the limit. Thus \(L=g(U)\), \(U=g(L)\), and \(D=U-L\), without any moment assumption.

**PROVED — CORRECT, `paper.md:45–57`.** For a matrix satisfying the displayed capital order,

\[
T_{i2}-T_{i1}=\sum_s p_s(X_{1,i+s}-X_{2,i+s})\ge0,
\]
\[
T_{1j}-T_{2j}=rX_{j1}+q(X_{j2}-X_{j1})+p(1-X_{j2})\ge0.
\]

The boundary terms in the first difference vanish. Both initial matrices have the order, so iteration and passage to limits preserve it. Order reversal gives \(a=T(U)\le b=T(L)\). Subtraction gives the four widths \(qh+px,qy+pz,rh+qx,ry+qz\) in row order.

**PROVED — CORRECT, `paper.md:61–77`.** If \(y>0\), the interval at \(21\) has positive width. A zero width at \(12\) forces \(x=0\) and \(q=0\), then the widths at \(11\) and \(21\) vanish in succession, a contradiction. Both secants therefore exist. For \(u<v<w\), convexity puts the slope on \([u,w]\) between those on \([u,v]\) and \([v,w]\), strictly for strict convexity. Raising the right endpoint first and then the left proves the claimed ordering even for disjoint intervals. Consequently \(s\ge t>0\), and

\[
x=s(qy+pz),\quad y=t(rh+qx),\quad
h\le s(qh+px),\quad z\ge t(ry+qz).
\]

A zero-width interval contributes zero on both sides of its inequality. The two nonnegative slacks are

\[
\begin{aligned}
tr[s(qh+px)-h]&=stprx-(1-qs)(y-qtx),\\
sp[z-t(ry+qz)]&=(1-qt)(x-qsy)-stpry.
\end{aligned}
\]

Their sum is \((1-q^2st+stpr)(x-y)\). If \(x<y\), then \(0\le qt\le qs\le x/y<1\), so the sum is negative. This proves the comparison, including \(q=0\) and vanishing \(p\) or \(r\). The proof uses only finite secants and works for the ordered pairs and increasing convex maps described on line 77.

## 3. Equality and the failed estimate

**PROVED — CORRECT, `paper.md:81`.** If \(q=1\), the same moves and outcomes are available for either starting pair. Suppose \(q<1\) and \(x=y>0\). Both slacks vanish and \(qt\le qs\le1\). If the tree has at most one child per vertex, every finite path ends. Conditional on an infinite path, independent disjoint blocks of three edges have probability \(p^3+r^3>0\) of being entirely \(+1\) or entirely \(-1\). The probability of avoiding such blocks forever is zero. Within such a block one player moves twice and must hit a boundary by the third move if the game has lasted that long. Positive draws thus require some mass at an offspring count \(m\ge2\), making \(G\) strictly increasing and strictly convex on \([0,1]\).

**PROVED — WRONG as a general estimate, GAP in the equality proof, `paper.md:83`.** The offending line reads “we have \(X_{j1}\ge G(r)\) and \(X_{j2}\le G(1-p)\).” The immediate bounds are on **rows**, namely \(X_{1j}\ge G(r)\) and \(X_{2j}\le G(1-p)\).

For an exact counterexample take \(\kappa=3\), \(G(v)=v^2\), \(r=p=1/2\), \(q=0\). For either limiting matrix \(X\), write \(Y\) for the other. The correct row bounds give \(Y_{11}\ge1/4\) and \(Y_{22}\le1/4\). Hence

\[
X_{21}=\left(\frac{1-Y_{11}}2\right)^2\le\frac9{64}<G(r),
\qquad
X_{12}=\left(1-\frac{Y_{22}}2\right)^2\ge\frac{49}{64}>G(1-p).
\]

Both asserted bounds fail for both matrices. This example refutes the intermediate estimate as a property of the limits. The additional hypothesis \(x=y>0\) is itself impossible, as the following repair proves.

**PROVED — CORRECT after repair, `paper.md:83–87`.** Retain \(x=y>0\), \(q<1\). The following argument needs strict row inequalities for only one of the two matrices at a time.

* If \(r>0\), then \(U_{21}\ge y>0\) and \(U_{11}\ge U_{21}\). Thus \(T_{1j}(U)-T_{2j}(U)\ge rU_{j1}>0\) for both \(j\). Strict increase of \(G\) gives \(L_{1j}>L_{2j}\). In particular \(a_{12}>a_{22}\ge a_{21}\), so \(s>t\) and \(qt<1\). Now \(trh=y-qtx>0\). The vanishing first slack forces the positive-width secant at \(11\) to have slope \(s\). But
  \[
  b_{12}-b_{11}=q(L_{11}-L_{21})+p(L_{12}-L_{22})>0,
  \]
  since \(x>0\) implies \(q+p>0\). Also \(a_{11}\le a_{12}\). Strict convexity makes the slope at \(11\) strictly smaller than \(s\), a contradiction.
* If \(r=0\), then \(p>0\) and \(L_{j2}\le L_{12}\le1-x<1\). Hence \(T_{1j}(L)-T_{2j}(L)\ge p(1-L_{j2})>0\). This gives \(b_{12}>b_{22}\ge b_{21}\), so \(s>t\) and \(qt<1\). Yet \(y=tqx\) requires \(qt=1\).

This proves necessity. The two stated equality cases are sufficient immediately. When \(p=0\), neither capital can increase, so every play from either starting pair has identical outcomes for all targets \(\kappa\ge3\). The extension follows.

## 4. Finite certificates and controls

**PROVED — CORRECT, `paper.md:91–97,110–114`.** At target four the \(+1\) move at \(21\) reaches \(13\) after the turn changes. It contributes \(p d_{13}\) to the width. Given \(L_n\le A\) and \(B\le U_n\), antitonicity gives \(L_{n+1}\le g(B)\le A\) and \(U_{n+1}\ge g(A)\ge B\). The cube supplies the base case. Outward rounding gives the opposite enclosure by the same induction. Thus \(B-A\le D\le u-l\), even if some entries of \(B-A\) are negative. Clearing the denominator of \(MG(N/H)\) gives exactly line 112.

**COMPUTED — CORRECT, `paper.md:99–114`, `programs/direct.py:9–55`, `programs/bounds.py:13–89`.** I wrote a separate checker from the loss and win events above. It indexed each move by the successor capital pair, using separate terminal outcomes. Starting both loss and win at zero, I rounded both down for the outer computation. For the inner check I rounded both up, required both images to be at most their respective candidates, and added 100 integer units to both images on each search update. The draw bounds are one minus the sums of the respective candidate probabilities. All comparisons used integers or exact fractions.

For the displayed matrices, the minimum of \(A-g(B)\) occurs at \(33\) and that of \(g(A)-B\) at \(21\). In units of \(10^{-9}\) their floors are \(972\) and \(3556\). The lower bound is \((28162-25363)/10^5=2799/10^5\). At scale \(10^{10}\) after 600 steps the upper bound is \(246061379/10^{10}\). Subtracting \(0.005\) from \(A\) reduces the first minimum by exactly \(0.005\), making it negative.

For the nine cases below, divide both bound columns by \(10^{14}\). I reproduced both endpoints of each interval in `output/bounds.txt:3–11` after 1600 outer steps. The table gives the endpoints needed for the claim.

| Target | Inner updates | Upper bound numerator for \(d_{12}\) | Lower bound numerator for \(d_{21}\) |
|---:|---:|---:|---:|
| 4 | 2 | 2460613680067 | 2810199655337 |
| 5 | 8 | 2582311880504 | 2949272845285 |
| 6 | 8 | 2587684466344 | 2955413929141 |
| 7 | 8 | 2587906312098 | 2955668674324 |
| 8 | 10 | 2587914329034 | 2955678004956 |
| 9 | 10 | 2587914515678 | 2955678235674 |
| 10 | 8 | 2587914509362 | 2955678230175 |
| 11 | 10 | 2587914507868 | 2955678228483 |
| 12 | 10 | 2587914507700 | 2955678228303 |

The largest upper numerator is below \(2.6\times10^{12}\), and the smallest lower numerator exceeds \(2.8\times10^{12}\). The ten-update claim applies to these nine cases. The additional case B takes 61 updates.

**COMPUTED — CORRECT, `paper.md:118–120`, `programs/bounds.py:90–107`, `output/bounds.txt:12–23`.** I obtained the following closed intervals at scale \(10^{14}\), with 600 outer steps for B and C and 500 for the target-three controls.

| Case | \(10^{14}d_{12}\) | \(10^{14}d_{21}\) |
|---|---:|---:|
| B | [3939831158670, 3939831164841] | [4436248086237, 4436248092092] |
| C | [4033726226724, 4033726227448] | [4602130674373, 4602130674944] |
| Target three, mixture | [65435620588522, 65435620589681] | [27804347708293, 27804347708582] |
| Binary | [90699722839169, 90699722839626] | [71601205633372, 71601205633733] |
| Binary, weights swapped | [97308239005750, 97308239006169] | [90312208801633, 90312208802022] |
| Concave map | [1674898171498, 1674898171773] | [17648419011445, 17648419012383] |

The binary diagonal intervals at the same scale were \([98251686088072,98251686088478]\) and \([76006867941908,76006867942313]\). Across all four entries the maximum absolute deviation from the printed values is at most \(66628/10^{14}<10^{-8}\). Swapping weights gives \(d_{12}>0.97308\), well above the printed \(0.906997229\). I evaluated the concave control directly as \(1-(1-v)^3\). Its intervals prove both stated strict bounds. [Source, Table 1, p. 13](https://arxiv.org/pdf/2406.00831#page=13)

**COMPUTED — CORRECT, `run_checks.sh:1–14` and `SHA256SUMS:1–7`.** All seven file hashes passed and the two sequential program runs matched the saved output under the supplied script. I also independently rejected the shifted pairs in all 15 cases at scale \(10^{14}\).

## What failed

**PROVED — `paper.md:83` requires correction.** Simply swapping the indices in the bounds leaves a missing implication for strictness. The two-case argument above supplies it. The comparison, equality criterion and finite reversals survive the correction.

**COMPUTED — Review limitations encountered.** The environment denied the requested `nice` priority adjustment. The small checker completed in under two seconds. An intermediate referee assertion applied the displayed target-four bound to case B as well. I restricted that assertion to the displayed law and reran the full checker successfully. The version-specific PDF URL failed in the web tool. The paper’s linked PDF opened and identified itself as v2, matching the local source text.

## What I did not check

**OPEN.** I did not establish the sign above target 12, investigate the separate phase-transition conjecture, reproduce all source simulations, audit unrelated source proofs, or verify the historical search account in `README.md:13–15`.
