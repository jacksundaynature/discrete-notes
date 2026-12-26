# ANS-977 — Confirmation review of report 152

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a second draft of [AMR-2026-152](../papers/seeing-the-robber-hamming-graphs/paper.md); the line numbers refer to it. The wording of Section 7, the range of parameters in Section 6 and one citation were changed afterwards; this was not reviewed again. The programs of the reviewer are not included. In this copy the request number in the title is replaced and every `\operatorname` is replaced by `\mathrm`. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `836fdce6b36dc0852f78a2ea05c3f1a00c7fbe0972c5a4b060f9f45a7627fd6c`.

**Verdict: CORRECT on all three theorems.** The proof of the exact value in dimension three works at the endpoint \(n=3k\). The limit argument and the answers to both Hamming-graph questions also hold. Section 7 accurately distinguishes the two certificate checks. There is one **GAP** in treating the \(n=9\) search alone as an exact computational proof. It has no bearing on Theorem 1.

I verified the frozen `SHA256SUMS` digest beginning `86d8758a` and all 11 entries in the manifest. Line numbers below refer to the frozen `paper.md` unless a program or log is named.

## 1. Exact value in dimension three — CORRECT, PROVED

**Game and information, lines 19–21 and 43–47.** Until the first sighting, every observation has the same outcome. For any proposed winning strategy, follow its branch of successive failures to see the robber. A walk avoiding this schedule realizes that very branch. Thus the robber can use the next cop move to choose a reset and the whole schedule to choose symbols. This is consistent with the guarantee required in the source game. At visibility \(d-1\), agreement in even one coordinate is precisely the sighting condition. [Jones and Kinnersley, §§2.1–2.2](https://arxiv.org/pdf/2509.05196#page=2)

**Interval construction, lines 49–59.** Between consecutive resets \(s<t\) of coordinate \(i\), including the initial placement as \(s=0\), the forbidden set has size at most
\[
|C_i(s)|+\sum_{u=s+1}^{t}a_i(u)\le k+M.
\]
The sum ends **before** the reset at \(t\). Both adjacent intervals include \(C_i(t)\), so the old symbol survives the cops’ move and the new symbol survives the robber’s move. All other coordinates retain legal symbols. If there is a final infinite interval, including the case of no reset at all, its increasing finite forbidden unions have size at most \(k+M\) in a finite alphabet. Their union satisfies the same bound. This proves Lemma 1 for the proposed schedule.

**Reset rule and induction, lines 65–71.** Write \(S=\sum x_i\), \(A=\sum a_i\le k\). Resetting \(i\) gives next pre-reset vector \(y\) with \(y_i=a_i\), \(y_j=x_j+a_j\) for \(j\ne i\), and sum \(S-x_i+A\). The initial total is at most \(k\), enough for both bounds even at \(k=1\).

- If \(x_i+a_i\ge2k\), uniqueness follows from \(S+A\le4k-2\). Then \(x_i\ge k\), so the sum cannot increase. The selected entry becomes at most \(k\), and the others are at most \(2k-1\).
- Otherwise every unreset entry stays below \(2k\). Removing any maximum leaves at most \(\lfloor 2S/3\rfloor\le2k-2\) **before** the next additions. Adding at most \(k\) gives \(3k-2\). Ties are harmless.

**Lower bound and rounding, lines 33 and 73.** With \(M=2k-1\), even \(n=3k\) leaves a symbol because \(k+M=3k-1\). For \(n\ge3\), take \(k=\lfloor n/3\rfloor\). This gives \(\lfloor n/3\rfloor+1=\lceil(n+1)/3\rceil\).

**Upper bound and \(n=2\), lines 31 and 63.** Project the robber onto the first two coordinates and keep each cop’s third coordinate fixed. A projected stay is legal. A sighting at distance at most one in the projection gives distance at most two upstairs, at the same stage of play. For \(n=2\) the only initially unseen possibility is the antipode. Changing any one bit sees it before the robber moves. Zero cops cannot see anyone. The cited upper bound and its stated range agree with the source. [Jones and Kinnersley, Theorem 3.2, Proposition 4.1 and the display following Theorem 4.6](https://arxiv.org/pdf/2509.05196#page=21)

## 2. Existence and values of the limits — CORRECT, PROVED

**Lines 15, 37 and 91–97.** A symbol retraction from \([q]\) to \([n]\) preserves legal cop moves, allowing a move to become a stay. Any agreement with a robber using only \([n]\) survives the retraction. This proves \(f_d(n)\le f_d(q)\).

For \(rm\) symbols, projecting onto first components gives a legal robber walk. At the first projected agreement in coordinate \(i\), the copy carrying the robber’s second component in that coordinate sees him. Each copy keeps its label throughout, so the simulation uses exactly \(r f_d(m)\) cops. The same argument works at initial placement and after either side moves.

For fixed \(m\ge2\),
\[
\frac{f_d(n)}n\le\frac{\lceil n/m\rceil f_d(m)}n
\longrightarrow \frac{f_d(m)}m.
\]
Taking the infimum on the right bounds the limsup from above. Every term on the left is at least that infimum, proving the claimed limit and infimum identity.

**Line 99.** Observation 3.1, Theorem 3.2 and the report’s Theorem 1 give \(\alpha_1=1/2\) and \(\alpha_2=\alpha_3=1/3\). Proposition 4.1 applies as cited for the higher-dimensional comparisons. Its printed hypothesis requires positive visibility, so the first comparison \(\alpha_2\le\alpha_1\) follows directly from the displayed values. The projection argument itself also works at visibility zero. [Jones and Kinnersley, §§3–4](https://arxiv.org/pdf/2509.05196#page=4)

## 3. General lower bound and scope of the answers — CORRECT, PROVED

**Lines 35, 39 and 79–85.** Removing a maximum leaves the next \(j\) entries with sum at most \(jP_{j+1}/(j+1)\) for \(j<d\). Any new top \(j\) can gain at most \(k\) in total. For the full sum,
\[
\left\lfloor\frac{d-1}{d}B_d\right\rfloor
=(d-1)(k-1)=B_d-k.
\]
This includes \(d=1\), with \(H_0=0\). Dividing the successive bounds by \(j\) and summing gives \(B_1\le k(1+H_{d-1})\). Thus every positive integer \(k<n/(2+H_{d-1})\) fails. The ceiling follows, including when the quotient is an integer.

**Lines 9, 23–39, 99 and 125.** The quoted conjecture and additive-error question match the source. For each fixed \(d\ge3\), put
\[
\delta_d=\frac1{2+H_{d-1}}-\frac1{d+1}>0.
\]
Then \(f_d(n)-n/(d+1)\ge\delta_dn\). This refutes the proposed leading coefficient in Conjecture 4.7 and answers the second question in §5 negatively for every such \(d\). Both statements hold for \(d=1,2\). The result leaves the coefficient for \(d\ge4\) undetermined and concerns seeing the robber, with parameter \(c'\). [Jones and Kinnersley, Conjecture 4.7 and §5](https://arxiv.org/pdf/2509.05196#page=26)

**Lines 103–105.** The first question in §5 has an affirmative answer for fixed \(d\ge1\) and \(0\le\ell\le d-1\). The proof also covers \(\ell=d\), when one cop suffices. I would state the parameter range explicitly at line 103. For \(\ell>d\) one cop still suffices and the printed upper bound \(n^{d-\ell}\) would be false. The source’s Corollary 4.3 uses \(1\le\ell\le d-1\) and \(d\ge2\). [Jones and Kinnersley, Corollary 4.3 and §5](https://arxiv.org/pdf/2509.05196#page=17)

For the boundary estimate, each of the \(d\) intermediate words after a coordinate replacement is uniform. On \(X\in A,\ Y\notin A\), at least one is in the external boundary, so \(p(1-p)\le d|\partial A|/N\). The recurrence correctly removes both sighting sets. At \(p=1/2\) the gain before these removals is \(1/(4d)\), exceeding \(2kB/N\) under the strict hypothesis. Monotonicity and König’s lemma finish the lower bound. The stationary construction covers every word within distance \(\ell\). Since \(B=\Theta(n^\ell)\) for fixed parameters, the claimed order follows.

## 4. Citations — CORRECT, with two precision notes

**Lines 103, 131 and 137.** Theorem 5 gives \(\mathrm{prox}_\ell(G)>\Phi_V(G)/\Delta_\ell(G)\). Here \(\Delta_\ell=B\). At volume \(\lfloor N/2\rfloor\), the boundary estimate gives \(\Phi_V\ge\lfloor N^2/4\rfloor/(dN)\). At robber position \(R_t\) just after the robber’s turn, probe the cop positions \(C_t\) and \(C_{t+1}\). These test both opportunities to see \(R_t\), including \(t=0\). Hence \(\mathrm{prox}_\ell\le2c'_\ell\). The strict inequality and integrality give
\[
2c'_\ell\ge\mathrm{prox}_\ell>
\frac{\lfloor N^2/4\rfloor}{dNB}
\quad\Longrightarrow\quad
2c'_\ell\ge\frac{N}{4dB},
\]
since the rounding loss is less than one unit in the integer numerator \(dNB\mathrm{prox}_\ell\). This handles odd \(N\) as well. The theorem number and authors are correct. [Bonato, Marbach, Marcoux and Nir, §2 and Theorem 5](https://arxiv.org/pdf/2311.01582#page=5)

**Lines 87, 131 and 138.** Lemma 3.1 credits Dietz and Sleator’s Theorem 5 for the fullest-cup strategy on a complete graph. The proof of Lemma 4.1 explicitly uses their averaging analysis. Its bound is after complete steps and indexed by elapsed rounds. The report uses pre-reset sums, a fixed number of counters and integer floors. The attribution accurately describes the averaging argument. For maximum precision, cite “Lemma 3.1 and the proof of Lemma 4.1.” I verified the attribution through Bender et al. The original Dietz–Sleator PDF was inaccessible through the web tool. [Bender et al., §§3.3 and 4.1, reference 11](https://arxiv.org/pdf/0804.4819#page=6)

## 5. Programs and computation claims

**COMPUTED.** I reran `check3.py`, `check.py` and `run_exact.sh` on working copies. All three outputs matched the frozen logs byte for byte.

- **CORRECT — lines 75 and 119–121, `check3.py` lines 6–36 and 70–89, `logs/check3.out` lines 1–21.** The search includes every load of total \(0,\ldots,k\), uses the next round’s additions, and breaks maximum ties by first index. I independently reproduced all 12 labelled state and transition counts. At \(k=12\) these are 6,692 and 3,044,860. A separate enumeration allowing every maximum tie, modulo coordinate permutations, found 1,269 sorted states at \(k=12\), with maximum 23 and total at most 34. Both inequalities held for every \(1\le k\le12\). The labelled count depends on tie-breaking.
- **CORRECT — line 119, `check3.py` lines 38–88 and `check.py` lines 105–148.** The 7,500 length-60 trials check legality and both sighting times. The greedy controls failed at rounds \(6,7,8\) for \(k=4,6,8\) respectively, while lookahead succeeded. The failure means that the prescribed interval had no free symbol. These controls test the reset construction. `check.py` also reproduced the listed exact values and the other logged checks. Its counter search uses sorted post-reset states and full loads only. This suffices because spare additions can be put on the counter about to be reset, preserving the sorted successor and only increasing pre-reset partial sums. `check.py` lines 80–102, `logs/check.out` lines 2–40.
- **CORRECT — lines 111–113 and 115, `logs/exact.log` lines 1–18.** I regenerated the \(n=6,k=2\) certificate, reproduced acceptance and all three rejections, and independently checked the 90 members and 21,200 witnesses using sets of triples and Hamming distance. The count includes eight initial placements up to symbol relabelling. Every successor contains a symmetry image of a nonempty member. This suffices by monotonicity of the unseen-set update and finite branching. The three cop-win controls also reproduced. `cert_check.cpp` lines 19–49, `run_exact.sh` lines 9–19.
- **CORRECT as a run report — line 114.** `logs/exact9.out` lines 179–180 show nine queued states followed by `EXHAUSTED`, 3,589 stored states and minimum unseen-set size 91. The contemporaneous `STATE.md` lines 12–14 records the unfinished certificate check. I inspected the log and code. I did not rerun the \(n=9\) search or verify its certificate.
- **GAP if read as a standalone computational proof — lines 111, 114 and 117.** The phrase “the search ended with the robber winning (3,589 states), so” skips a possible false merge. `exactk.cpp` lines 47–53 discard a state on equality of sorted cop positions and a `size_t` hash of the unseen set, without comparing the underlying sets. A collision could suppress a required successor. Queue exhaustion alone therefore leaves closure unverified. The certificate check resolves this for \(n=6\). For \(n=9\), report “the search returned `EXHAUSTED` with 3,589 states. The certificate check was unfinished. Theorem 1 gives \(c'_2(H(3,9))=4\).” A completed closure check or full set equality on hash matches would repair the computational inference.

**PROVED independently of the searches, lines 33 and 63–73.** The values at \(n=6,9\) are \(3,4\), respectively. The computational qualification affects only the evidence available before the proof.
