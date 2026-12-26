**ANS-726 — Review of the height-function argument**

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a note that is not published; the line numbers and the SHA-256 refer to it. Its proof is Section 3 of version 2 of [AMR-2026-078](../papers/subtraction-games-kink-overlaps/paper.md). Theorem 1 and Corollaries 2, 3 and 4 of the note are Theorem 2, Corollary 3, Theorem 1 and Corollary 4 there, and the height, called D in the note, is called η. "Candidate Corollary 11" is Corollary 6 there and is proved in [ANS-720](ANS-720-codex-078v2.md). The "published manuscript" is version 1. The programs of the reviewer are not included. In this copy the request number in the title is replaced; nothing else was changed. SHA-256 of the original report: `0bb7177c66e898900ea3302ac0210a6cee1733da7d268bff821754a47efb6367`.

**Overall verdict: ADEQUATE.** Theorem 1 and Corollaries 2–4 are **PROVED**, relative to the previously reviewed geometric and terminal-row facts recalled from the published manuscript. In particular,
\[
2U(x)\le M(x)\le I(C)+F_1(C)
\le \Lambda-L_0+F_1(C)
\]
holds for every cycle **with survivors**, without a restriction on reversed P’s. Consequently, \(\Delta\le\Lambda\) is **PROVED whenever \(\sigma=+1\)**.

I found no counterexample and no mathematical gap requiring repair. The treatment of disappearing pairs, including nested pairs, is correct. The exclusion of length-1 \([v,v]\) segments in Step 3 is also correct because that step considers only letters retained in the next lap.

All `NOTE.md` references below refer to the frozen file with SHA-256:
```text
6830a06e2fa09aa737603bde6a27c166b9aef4eb1774ea738763d92c7796cecb
```

This was a non-blind review. The numerical implementation was constructed independently of the submitted implementation.

| Item | Verdict | `NOTE.md` lines |
|---|---|---:|
| Height definition and return convention | **ADEQUATE** | 11–15 |
| Formula \((*)\), including disappearing and nested pairs | **PROVED** | 39–43 |
| Height-update formula and invariance of \(d_t\) | **PROVED** | 33–49 |
| \(d_t\ge0\) | **PROVED** | 51 |
| \(M_{t+1}(x)+2f_t(x)\le M_t(x)\) | **PROVED** | 53–59 |
| \(2U(x)\le M_0(x)\) | **PROVED** | 61 |
| \(M_0(x)\le I(C)+F_1(C)\) | **PROVED** | 63 |
| \(I(C)=\sum_{t<T}q_t(C)\le\Lambda-L_0\) | **PROVED** | 65 |
| Corollaries 2–4 | **PROVED** | 69–73 |
| Remaining-family statement | **ADEQUATE as a conditional deduction from candidate Corollary 11** | 27 |
| Reported numerical checks | **ADEQUATE; independently confirmed** | 77–85 |
| Proposed condition for \(\sigma=-1,\ \kappa\ge2\) | **CONJECTURE**, not proved | 89 |

**Independent counterexample search.**

Before inspecting `height.cpp`, I wrote and ran `independent_height.cpp`. Its generator starts directly from normal play:
\[
z(n)=1
\quad\Longleftrightarrow\quad
z(n-m)=0
\quad\text{for every legal move }m\in\{a,b,c\}.
\]
It uses
\[
h=a+b,\qquad c=2h^2+r,
\]
extracts each row from the last occurrence of each residue in its lap, and reconstructs kink identities, early removals, marks, In segments, cycles and heights. It does not import or call submitted code.

**NUMERICAL:** The completed range was every coprime pair \(1\le a<b\), every residue \(0\le r<h\), and \(3\le h\le160\).

| Quantity | Independently obtained |
|---|---:|
| Triples examined | 416,966 |
| Stationary histories, corresponding to case (H) | 72,903 |
| Remaining histories without survivors | 3,239 |
| Applicable histories with survivors | 340,824 |
| Recorded laps in applicable histories | 975,871 |
| Survivors | 3,423,311 |
| Survivor–lap comparisons, \(t<T\) | 3,874,586 |
| Retained-letter height-update comparisons | 51,924,942 |
| Separate comparisons of formula \((*)\) | 51,924,942 |
| Comparisons of \((*)\) crossing deleted letters | 1,275,346 |
| Length-1 In \([v,v]\) segments checked to lose both endpoints | 318,614 |
| Survivors satisfying \(2U(x)=M(x)\) | 3,414,477 |
| Histories with \(\Delta>0\) | 58,982 |

No tested assertion failed. The checks included the height update, return-height invariance, both witnesses used in Step 3, one-lap monotonicity, the complete inequality chain, and
\[
I(C)=\sum_{t<T}q_t(C).
\]
The observed inequality \(\Delta\le\Lambda\) held for all 340,824 applicable histories. This last unrestricted statement remains **numerical in this finite range**.

Additional controls failed as intended:

- Omitting \(2g_t(y)\) from the height update failed in 8,479,492 retained-letter comparisons.
- Replacing \(2f_t(x)\) by \(4f_t(x)\) in one-lap monotonicity failed 642,687 times.
- Replacing \(I(C)+F_1(C)\) by \(I(C)+F_1(C)-2\), for \(U(x)>0\), failed 44,568 times.

The final independent run reported peak RSS of 65,519,616 bytes, below 4 GB. Computations ran sequentially, without `nice`.

**Formula \((*)\) and Step 1: PROVED.**

References: `NOTE.md:33–49`; published `paper.md:118–155`.

Use coordinates positive to the right on the circle’s universal cover. Multiplying a signed displacement by \(\sigma\) makes it positive in the direct sense.

First consider retained letters \(j,n\) that remain consecutive without an intervening disappearance. Their relevant marks move by \(s_t(j)\) and \(s_t(n)\). Therefore the direct-positive displacement changes by
\[
\sigma\bigl(s_t(n)-s_t(j)\bigr).
\]
This includes a length-1 mixed-segment exchange: its signed displacement changes from \(+1\) to \(-1\), or conversely, exactly as the endpoint-motion formula requires.

For a disappearing pair, the essential point is that its two kink jumps cancel. Choose the traversal
\[
\alpha\longrightarrow p_i
\longrightarrow v_i
\longrightarrow v_{i^+}
\longrightarrow p_{i^+}
\longrightarrow\beta.
\]
Only In-segment displacements are included in the sum; the two kink jumps are omitted.

The local configurations of Lemma 2.4 give:

| Configuration | Signed In-segment displacement between \(v_i,v_{i^+}\) | Displacement between \(p_i,p_{i^+}\) |
|---|---:|---:|
| (b) | \(1\) | \(1\) |
| (c1) | \(1\) | \(1\) |
| (c2), without nesting | \(3\) | \(3\) |
| (c2), with nesting | \(1+1+1\) | \(3\) |

In the nested case, the three contributing In segments are
\[
v_i\to p_k,\qquad v_k\to v_l,\qquad p_l\to v_{i^+}.
\]
The inner kink jumps cancel as well.

Thus the sum of the old In-segment displacements equals the displacement between the retained outer marks. In (c1) and (c2), the final segment is traversed backwards; its contribution cancels the displacement from \(p_i\) to \(p_{i^+}\), since \(\beta=v_{x'}\) occupies the same edge as \(p_i\).

Reversing the traversal reverses all signs. Consecutive disappearing pairs are handled by composing these local identities. Case (a) is a separate cycle and cannot intervene in a cycle with survivors.

Moving the retained outer endpoints now gives precisely
\[
e_{t+1}(j,n)
=
\sum_{\text{old path }j\to n}e_t
+\sigma\bigl(s_t(n)-s_t(j)\bigr).
\tag{*}
\]

Each removed pair contributes one F and one B. Its letter contributions \(+1,-1\) therefore cancel. Since height counts segment displacements with the opposite sign, normalization at \(x\) yields
\[
D_{t+1}(y)-D_t(y)
=\sigma s_t(x)-\sigma s_t(y).
\]
For every letter,
\[
g_t(y)=\frac{1-\sigma s_t(y)}2;
\]
this equals \(f_t(y)\) for F and \(1-f_t(y)\) for B. Because \(x\) is F,
\[
D_{t+1}(y)
=D_t(y)-2f_t(x)+2g_t(y).
\]

The same calculation applies to the returned copy of \(x\), so \(d_{t+1}=d_t\). The returned copy must retain its value \(-d_t\), rather than being reset to zero; the note’s definition already makes this distinction.

**Steps 2 and 3, including length-1 \([v,v]\): PROVED.**

References: `NOTE.md:51–59`.

At the terminal lap, every letter is F and every segment is direct. Each height increment is
\[
1-\ell\le0.
\]
Hence the return height is nonpositive:
\[
-d_T\le0.
\]
Invariance gives \(d_t\ge0\) for every earlier lap. In fact \(M_T(x)=0\).

For one-lap monotonicity, consider a letter \(y\) retained in \(K_{t+1}\). The height update reduces the task to
\[
D_t(y)+2g_t(y)\le M_t(x).
\]
Only \(g_t(y)=1\) needs an argument.

If \(y\) is F with value 1, its outgoing segment is reversed. For its successor \(n\),
\[
D_t(n)=D_t(y)+\ell+1\ge D_t(y)+2.
\]
When \(n\) is the returned copy of \(x\), use
\[
D_t(n)=-d_t\le0\le M_t(x).
\]
Otherwise its height is among those defining \(M_t(x)\). The successor may disappear in this step: its old height is still available as a witness.

If \(y\) is B with value 0, it is not the base letter \(x\), so it has a predecessor \(m\) within the cut word. Their segment is direct.

- If \(m\) is B, then
  \[
  D_t(m)=D_t(y)+\ell+1\ge D_t(y)+2.
  \]
- If \(m\) is F, their segment is \([v_m,v_y]\), and
  \[
  D_t(m)=D_t(y)+\ell-1.
  \]
  Length 1 would make the two corresponding kinks neighbors. They would vanish in this step, contradicting retention of \(y\). Since In lengths are odd, \(\ell\ge3\), giving the required difference of at least 2.

This is the correct use of the length-1 exclusion. Such segments can occur in \(K_t\); they need not satisfy the witness inequality for their disappearing letters. Step 3 only requires the inequality for retained letters.

Taking the maximum over the letters of \(K_{t+1}\) proves
\[
M_{t+1}(x)+2f_t(x)\le M_t(x).
\]

**The remaining bounds in Theorem 1: PROVED.**

References: `NOTE.md:61–65`.

Summing one-lap monotonicity gives
\[
M_0(x)\ge M_T(x)+2\sum_{t<T}f_t(x)=2U(x).
\]

For the initial upper bound, a height increment leaving F with value 0 is \(1-\ell\le0\). One leaving F with value 1 is \(\ell+1\), and its segment is reversed. An increment leaving B is either \(\ell-1\) on a reversed segment or \(-\ell-1\) on a direct segment.

Every prefix sum is therefore at most the total reversed length plus one for each value-1 F:
\[
M_0(x)\le I(C)+F_1(C).
\]
This includes reversed P’s without any special treatment.

Let
\[
S_t=I'_t-I_t,\qquad
N_t=\#F_t-\#B_t.
\]
The return-height definition gives
\[
d_t=S_t-N_t.
\]
Both \(d_t\) and \(N_t\) are invariant, the latter because removed pairs contain one F and one B. Thus \(S_t\) is invariant. Since \(I_T=0\),
\[
(I'_0+I_0)-(I'_T+I_T)=2I_0.
\]
Lemma 2.5(b) identifies half this total-length decrease with the cycle’s accumulated loss:
\[
I(C)=I_0=\sum_{t<T}q_t(C)\le\Lambda-L_0.
\]

This proves the full chain. It uses no value-copying lemma, zero path, weighted potential, or waiting-time argument from the later sections of the published manuscript. The dependency statement at `NOTE.md:5` is adequate.

**Corollaries 2–4 and the no-overlap proof: PROVED.**

References: `NOTE.md:69–73`.

For \(\sigma=+1\), an initial F with value 1 has sign \(-1\). Property (E) excludes it from being an overlap. Writing \(O_0\) for the initial number of overlaps,
\[
F_1(C)\le |K_0|-O_0\le L_0.
\]
The final inequality is Lemma 2.2(c), applicable because \(K_0\) has no neighboring kinks. Consequently,
\[
2U(x)\le\Lambda-L_0+F_1(C)\le\Lambda
\]
for every survivor, and
\[
\Delta=2(\max U-\min U)\le2\max U\le\Lambda.
\]

Without initial overlaps, for either final sign,
\[
F_1(C)\le |K_0|\le L_0.
\]
The same deduction proves \(\Delta\le\Lambda\). This validates the new short proof of the no-overlap case.

For Corollary 4, sum over distinct cycles with survivors:
\[
I=\sum_C I(C)
=\sum_{t<T}\sum_Cq_t(C)
\le\sum_{t<T}(L_{t+1}-L_t)
=\Lambda-L_0.
\]
The assumed condition \(M(x)\le L_0+I\) then gives \(2U(x)\le\Lambda\). When \(\kappa=1\), \(\Delta=0\) directly, regardless of that condition.

Therefore the restriction concerning reversed P’s can be removed from the published Theorem 2, and the \(E(C)\) terms can be dropped in the stated bounds of Theorem 4 and Corollary 6.

**Computational reporting and the remaining conjecture.**

References: `NOTE.md:77–89`.

All six entries in `SHA256SUMS` matched. I also compiled the submitted `height.cpp` and ran its four ranges sequentially:
\[
[3,100],\quad[101,130],\quad[131,145],\quad[146,160].
\]
Every run returned success, and each reproduced log matched its frozen counterpart byte for byte. The controls stated in the note failed as reported.

The independent computation also confirmed:

- \(F_1(C)>L_0\) occurs in 540 classes with \(\sigma=-1\).
- Among negative-sign classes with an initial overlap, 2,740 have \(\kappa=1\), and 8,562 have \(\kappa\ge2\).
- The condition \(M(x)\le L_0+I\) fails in 257 classes, all with \(\kappa=1\).

The stated example is reproduced:
\[
(a,b,r)=(8,15,1),\qquad
\sigma=-1,\quad \kappa=1,
\]
with
\[
M=12,\qquad L_0=1,\qquad I=9,\qquad\Lambda=10.
\]
Thus the height condition cannot simply be extended to \(\kappa=1\). This does not contradict \(\Delta\le\Lambda\), because a single survivor has \(\Delta=0\).

For \(\sigma=-1,\ \kappa\ge2\), the proposed height condition remains a **CONJECTURE** supported by the stated finite computation. The remaining-family statement at line 27 is a correct conditional deduction from candidate Corollary 11 together with the newly proved corollaries; this review does not separately certify the candidate manuscript’s proof of Corollary 11.

Reproducibility artifacts are in the assigned working folder: `independent_height.cpp`, `independent_3_160.log`, `manifest_verification.json`, `verification.json`, and the four `reproduced_h*.log` files. No Lean verification or fresh literature search was performed, and no novelty claim is made.
