# ANS-785 (excerpt): a positive accuracy threshold for online approximate EFX

> **Editorial note.** Sections 3 and 4 of an answer by OpenAI Codex of 2026-12-26, reproduced verbatim. The task was to choose an open question and to settle it. The omitted sections concern the search for prior work and other questions. This is a precursor of AMR-2026-116, **not a review of it**: it proves a weaker bound, and Codex has not seen Theorems 1 and 2 of `paper.md`. The programs named in Section 4 are not included. SHA-256 of the complete answer: `acd0deaa4bb61a1fc6af48c0fc23290a6576fd5223f91b767be39db7dd5807f2`.

## 3. Complete proof for C1

### Definitions and statement

There are two agents and \(H\) goods arriving sequentially. Each good must immediately be assigned to one agent. True valuations \(v_i\) and predictions \(p_i\) are nonnegative, additive, and normalized:
\[
\sum_{t=1}^{H}v_i(t)=\sum_{t=1}^{H}p_i(t)=1.
\]
Accuracy is
\[
\eta_i=1-\frac12\sum_{t=1}^{H}|p_i(t)-v_i(t)|.
\]

An allocation \((A_1,A_2)\) is \(a\)-EFX if
\[
v_i(A_i)\ge a\,v_i(A_j\setminus\{g\})
\]
for both ordered pairs \(i\ne j\) and every \(g\in A_j\).

**Theorem — PROVED.**  
Fix \(0<a\le1/2\) and
\[
0\le\eta<\frac{a}{1+a}.
\]
There are a horizon \(H\) and a common prediction \(p_1=p_2\), independent of the algorithm, such that every deterministic online allocation algorithm fails \(a\)-EFX on some true valuation profile satisfying
\[
\eta_1=\eta_2=\eta.
\]
This remains true when the algorithm knows \(H\) and both exact accuracies in advance. For rational \(\eta\), all constructed valuations and predictions are rational.

The underlying adversary is a parameterized form of the source paper’s Theorem 4. Its required properties are proved explicitly next.

### A raw adversary with a uniform strict failure margin

Let \(q\ge3\) be an integer and put \(\varepsilon=1/q\). A good’s raw value pair is written \((u_1,u_2)\).

Reveal a first seed of value \((\varepsilon,0)\).

**Branch A: the first seed goes to agent 2.** Continue revealing \((\varepsilon,0)\) seeds until agent 1 receives one, or until \(q\) seeds have appeared in total. Let \(k\) be their number. Reveal a final good \(z\) with values
\[
(1-k\varepsilon,1).
\]

**Branch B: the first seed goes to agent 1.** Reveal \((0,\varepsilon)\) seeds until agent 2 receives one, or until \(q\) such seeds have appeared. Let \(k\) be their number. Reveal
\[
z=(1-\varepsilon,1-k\varepsilon).
\]

All values are nonnegative. In either branch, each agent’s total raw value is exactly one. Pad with zero-valued goods to obtain exactly
\[
L=q+2
\]
positions.

For every recipient history, there are agents \(i\ne j\) and a good \(g\in A_j\) satisfying
\[
u_i(A_i)\le\varepsilon,
\qquad
u_i(A_j\setminus\{g\})\ge1-2\varepsilon. \tag{1}
\]

Here is a complete certificate. “Hit” means the stopping recipient received a seed before the cap; “no hit” means all \(q\) relevant seeds went to the other agent.

| Branch | Recipient of \(z\) | Envious agent \(i\) | Delete \(g\) | Own raw value | Other raw value after deletion |
|---|---:|---:|---|---:|---:|
| A, hit | 1 | 2 | Seed received by agent 1 | \(0\) | \(1\) |
| A, hit | 2 | 1 | First seed | \(\varepsilon\) | \(1-2\varepsilon\) |
| A, no hit | 1 | 1 | Any seed | \(0\) | \(1-\varepsilon\) |
| A, no hit | 2 | 1 | \(z\) | \(0\) | \(1\) |
| B, hit | 1 | 2 | First seed | \(\varepsilon\) | \(1-\varepsilon\) |
| B, hit | 2 | 1 | Seed received by agent 2 | \(\varepsilon\) | \(1-\varepsilon\) |
| B, no hit | Either | 2 | First seed | \(0\) | \(1\) |

For example, in branch A with a hit and \(z\) assigned to agent 2, agent 1 owns exactly one seed. Agent 2’s total value to agent 1 is \(1-\varepsilon\); removing its first seed leaves \(1-2\varepsilon\). Every other row follows directly from the displayed value pairs.

Zero-valued padding changes none of these quantities. Thus (1) holds for every possible assignment sequence.

### Give every branch exactly the prescribed accuracy

Because
\[
\eta<\frac{a}{1+a},
\]
the number
\[
\Delta=a-\frac{\eta}{1-\eta}
\]
is positive. Choose an integer
\[
q>\frac{1+2a}{\Delta}. \tag{2}
\]
In particular, \(q>2\), so the preceding construction applies.

Use its \(L=q+2\) positions and append one additional good, giving
\[
H=L+1.
\]
Supply both agents with the same prediction
\[
p_i(t)=
\begin{cases}
\eta/L,&1\le t\le L,\\
1-\eta,&t=H.
\end{cases} \tag{3}
\]

During the raw adversary, reveal actual values
\[
v_i(t)=(1-\eta)u_i(t)+\frac{\eta}{L}
\quad(1\le t\le L), \tag{4}
\]
and give the appended good actual value zero for both agents.

The adversary branches on the recipients chosen for these actual values. Since the raw certificate covers every recipient history, it remains applicable.

Normalization follows immediately:
\[
\sum_{t=1}^{H}v_i(t)
=(1-\eta)\sum_{t=1}^{L}u_i(t)+\eta=1.
\]

For the first \(L\) positions, \(v_i(t)\ge p_i(t)\), and
\[
\sum_{t=1}^{L}(v_i(t)-p_i(t))=1-\eta.
\]
At the appended position, the prediction exceeds the true value by \(1-\eta\). Therefore
\[
\operatorname{TV}(p_i,v_i)
=\frac12\bigl((1-\eta)+(1-\eta)\bigr)
=1-\eta.
\]
Both accuracies are **exactly \(\eta\)** on every branch. Consequently, revealing the exact accuracies does not distinguish the branches.

### The EFX violation survives

Take \(i,j,g\) from the raw certificate (1). The appended zero-valued good cannot repair its violation. Equations (1) and (4) give
\[
v_i(A_i)\le(1-\eta)\varepsilon+\eta
\]
and
\[
v_i(A_j\setminus\{g\})
\ge(1-\eta)(1-2\varepsilon).
\]

Condition (2) is precisely
\[
\frac{1+2a}{q}
<
a-\frac{\eta}{1-\eta}.
\]
Rearranging,
\[
(1-\eta)\varepsilon+\eta
<
a(1-\eta)(1-2\varepsilon).
\]
Hence
\[
v_i(A_i)
<
a\,v_i(A_j\setminus\{g\}),
\]
which violates \(a\)-EFX.

For a fixed deterministic algorithm, unrolling the finite adversary produces a fixed input instance. Thus the argument establishes the required worst-case impossibility. ∎

**Consequence.** For every fixed \(0<a\le1/2\), any sufficient accuracy promise must be at least \(a/(1+a)>0\). This settles the existence-of-a-positive-lower-bound question. It does **not** establish sufficiency at that boundary or determine the optimal frontier.

## 4. Exact computational verification

The programs were written and run only in the designated working folder. They use exact arithmetic and were executed sequentially.

| Program | Method and exhaustive scope | Observed result |
|---|---|---|
| `verify_efx_bits.py` | Explicit rational value matrices; every binary recipient word; \(3\le q\le10\), \(\eta\in\{1/32,1/16,1/8,1/4,1/3\}\) | **PASS:** 81,600 recipient words |
| `verify_efx_histories.py` | Separately implemented integer arithmetic; stopping histories and all padding-recipient counts; \(3\le q\le30\), same five accuracies | **PASS:** 199,360 reduced terminal states |
| `verify_raw_certificate.py` | Checks the specified deleted goods and both inequalities in (1), for every stopping case and \(3\le q\le100\) | **PASS:** 20,384 certificates |

The first two implementations share no helper code. One directly enumerates words and computes TV by absolute differences; the other enumerates stopping histories and checks accuracy through intersection mass. Their maximum achieved EFX factors agreed on **all 40 overlapping parameter pairs**. These are two implementations written in this session, not reviews by independent researchers.

For a concrete small instance family, take
\[
a=\frac12,\qquad \eta=\frac18,\qquad q=6.
\]
There are nine goods, and the common prediction is
\[
p_i=(\underbrace{1/64,\ldots,1/64}_{8\text{ entries}},\,7/8).
\]
The proof bounds every resulting allocation’s EFX factor by
\[
\frac{\varepsilon+\eta/(1-\eta)}{1-2\varepsilon}
=\frac{13}{28}<\frac12.
\]
Both exact programs found that the maximum factor over this adversary’s **512 recipient words** is actually \(2/5\).

The main outputs are `efx_bits_results.json` and `efx_histories_results.json`. Reproduction commands are:

```text
python3 verify_efx_bits.py
python3 verify_efx_histories.py
python3 verify_raw_certificate.py
```

The finite computations support the construction and its implementation; the proof supplies the unbounded quantifiers.
