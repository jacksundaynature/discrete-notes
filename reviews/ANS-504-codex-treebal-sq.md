**REQ-504 — Referee report**

**Verdict: PROVED for the mathematical statements under review; CORRECT for the correspondence with the Lean statements. No mathematical GAP or WRONG claim found.**

References below use line numbers in the frozen `paper.md`, `lean/SQ.lean`, and `programs/check_sq.py`. Lean was not run, as requested. Computational results are distinguished from proofs.

**1. Theorem 1 and Lemma 4 — PROVED**

The threshold decomposition at `paper.md:56–62` is correct. Writing \(u(j)=jw(j)\), its coefficients are
\[
u(3),\qquad u(s)-u(s-1)\quad(4\le s\le n).
\]
They are nonnegative under the stated hypotheses. Thus proving optimality for the threshold weights \(w_s(j)=\mathbf1_{j\ge s}/j\) suffices.

I checked the four parity identities at `paper.md:96–114` directly from the MB recursion. Their correction terms, including the \(-4/n\) in the odd–odd case, are correct.

The simultaneous induction proving Lemma 4 is valid. In particular, the strengthened induction consequence
\[
y'+1<s,\quad x'-y'\ge2
\quad\Longrightarrow\quad
S(x',y')\ge\frac4{x'+y'}
\]
at `paper.md:116–120` handles the difference-two case correctly: then
\[
M(x'+y')=2M(y'+1)=0.
\]

For the requested auxiliary inequality
\[
b<s,\quad a-b\ge3
\quad\Longrightarrow\quad
S(a,b)\ge\frac4{a+b},
\]
the four cases at `paper.md:122–133` close as follows:

| Parities of \(a,b\) | Lower bound obtained |
|---|---|
| even, even | \(2S(x,y)\ge8/T\ge4/n\) |
| odd, odd | \(S(x+1,y)-4/n\ge8/n-4/n\) |
| odd, even | \(S(x+1,y)-L(y)\ge6/n-2/n\) |
| even, odd, \(D=2\) | \(S(x,y)-L(x)\ge8/n-4/n\) |
| even, odd, \(D\ge3\) | \(S(x,y)+S(x,y+1)-L(x)\ge8/n+1/n-5/n\) |

All applications of the induction hypothesis concern smaller sums. The threshold conditions needed for those applications follow from \(b<s\), including \(b=0,1\).

The subsequent proof of (P), at `paper.md:135–141`, covers the remaining cases. The two mixed-parity gain inequalities reduce respectively to
\[
D(D+1)\ge0,\qquad D(D-1)\ge0
\]
in their applicable ranges.

The optimality deduction at `paper.md:81` is therefore correct. The uniqueness argument at `paper.md:83` is also correct: an unbalanced vertex of size \(s\ge4\) gives a strict gap for the threshold \(s\), and that gap propagates through its ancestors. Strict increase of \(jw(j)\) supplies a positive coefficient for this threshold. Positivity of \(w(3)\), rather than nonnegativity, is not needed.

**2. Theorem 2 — PROVED**

The comparison at `paper.md:23–31` is valid:
\[
C_h(T)\ge Q_w(T)\ge Q_w(B)=C_h(B),
\qquad w(j)=h(1,j).
\]
The first inequality follows vertex by vertex, and equality holds for the MB tree because its imbalances are only zero and one.

Under the strict hypothesis for \(d\ge2\), any non-MB tree has at least one strictly positive comparison gap. Consequently it cannot attain the MB cost. No additional hypothesis is missing.

**3. Lemma 5 — PROVED**

The difference formula at `paper.md:145–155` is correct, without monotonicity or nonnegativity assumptions on \(w\), and without assumptions on \(f\) beyond \(f(0)=0\).

Independently, let \(B(j)\) denote the MB cost. Its recursions are
\[
B(2r)=2B(r),\qquad
B(2r+1)=B(r)+B(r+1)+f(1)w(2r+1).
\]
For \(m=m_02^k\), put
\[
A_k=B(m+1)+B(m-1)-2B(m).
\]
Oddness of \(m_0\) gives
\[
A_0=-2f(1)w(m_0),
\]
whereas for \(k\ge1\),
\[
A_k=A_{k-1}
 +f(1)\bigl(w(m_02^k-1)+w(m_02^k+1)\bigr).
\]
Adding the alternative root contribution \(f(2)w(2m)\) yields exactly
\[
\Delta=f(2)w(2m)+f(1)
\left[
\sum_{i=1}^k
\bigl(w(m_02^i-1)+w(m_02^i+1)\bigr)-2w(m_0)
\right].
\]

For clarity, this formula is **unnumbered** in the frozen paper. Equation (2) there is the later bound on \(k\).

**4. Proposition 3 — PROVED**

The statement and sufficient condition (1), at `paper.md:33–41`, are correct.

For \(q>1\), the sum in Lemma 5 satisfies, for every \(k\ge0\),
\[
\sum_{i=1}^k
\left((m_02^i-1)^{-q}+(m_02^i+1)^{-q}\right)
<
\frac{2(m_0-1)^{-q}}{2^q-1}.
\]
For \(k\ge1\), this follows by comparison with the infinite geometric series. For \(k=0\), the left side is zero and the right side is positive. Thus the strict inequality used at `paper.md:166` remains valid when \(k=0\).

Multiplying the difference formula by \(m_0^q\) gives
\[
m_0^q\Delta
<
f(2)2^{-(k+1)q}
-2f(1)\left[
1-\frac{(m_0/(m_0-1))^q}{2^q-1}
\right].
\]
Condition (1) therefore implies \(\Delta<0\), even when (1) holds with equality.

Since \(2^q-1>1\), the bracket is positive for sufficiently large odd \(m_0\). Fixing such an \(m_0\), condition (1) holds for every sufficiently large \(k\). The resulting sizes \(m_02^{k+1}\) are distinct, proving infinitely many failures of MB optimality.

No growth condition on \(f(d)\) for \(d\ge3\) is needed: the comparison trees use only imbalances zero, one, and two.

**5. Corollary and remarks in §1 — PROVED**

The power-cost corollary at `paper.md:43–45` is correct. For \(p\ge2\) and \(q\le1\),
\[
h(1,j)=j^{-q},\qquad jh(1,j)=j^{1-q},
\]
and \(d^p\ge d^2\) for integer \(d\ge2\). Theorem 2 applies. For \(q>1\), Proposition 3 applies with \(f(d)=d^p\).

The “if and only if” concerns this **power-weight family**. It is not a characterization of all weight sequences.

The requested remarks also check out:

- **Nonuniqueness at \(w(j)=1/j\), \(n=6\)** (`paper.md:50`): the MB tree has cost \(2/3\); the tree with root split \((4,2)\) and MB parts has cost \(4/6=2/3\). Theorem 1 proves both are optimal.
- **The \(n=5\) criterion** (`paper.md:51`): the three unordered shapes have costs
  \[
  w(5)+w(3),\qquad 9w(5),\qquad
  9w(5)+4w(4)+w(3).
  \]
  For nonnegative weights, MB optimality is therefore equivalent to \(w(3)\le8w(5)\).
- **The necessary condition for all \(n\)** (`paper.md:51`): Lemma 5 with \(k=0\) gives
  \[
  0\le4w(2m)-2w(m)
  \]
  for odd \(m\ge3\), equivalently \(mw(m)\le2mw(2m)\).
- **The necessary exponent condition** (`paper.md:52`): at \(n=6\), comparing costs \(2\,3^{-q}\) and \(2^p6^{-q}\) gives \(q\le p-1\).

The claim that sufficiency for \(1<p<2\) is unknown is presented as an unresolved question. I have not established a theorem or counterexample for that range.

**6. Explicit examples and equation (2) — PROVED**

Direct exact evaluation confirms the examples at `paper.md:171–179`:

| \(f(d)\) | \(m_0\) | \(k\) | \(n\) | Alternative root | \(\Delta\) |
|---|---:|---:|---:|---|---:|
| \(d^2\) | 3 | 0 | 6 | \((4,2)\) | \(-1/9\) |
| \(d^4\) | 3 | 1 | 12 | \((7,5)\) | \(-559/11025\) |
| \(d^4\) | 5 | 1 | 20 | \((11,9)\) | \(-4751/245025\) |

For the last two rows, the preceding \(k=0\) differences are \(2/9\) and \(2/25\), respectively. Thus each displayed \(k\) is indeed the first negative one for its specified \(m_0\).

The lower bound at `paper.md:181–185` follows from convexity of \(j^{-q}\). Its right side can be rewritten as
\[
\frac{\rho(X-1)-2X}{(X-1)X^{k+1}}
-\frac{2(X-2)}{X-1},
\qquad X=2^q>2.
\]
If \(\Delta<0\), this expression must be negative. Multiplication by positive denominators gives exactly
\[
2^{(k+1)q}>
\frac{\rho(X-1)-2X}{2(X-2)}.
\]
Thus equation (2), at `paper.md:190`, is a correct **necessary** condition for this comparison family.

For \(\rho=16\), the right side is
\[
7+\frac6{X-2}.
\]
At \(q=1.01\), the certified inequality \(X<2.014\) makes this greater than \(435\). Since \(2^{8.08}<435\), one needs \(k\ge8\), hence \(n\ge1536\). The qualification “of this kind” at `paper.md:193` is appropriate.

**7. Lean correspondence — CORRECT by static inspection**

The Lean correspondence is in **§5**, `paper.md:202–216`; §6 contains computations.

| Paper claim | Lean locations | Finding |
|---|---|---|
| Threshold MB costs and recursion | `SQ.lean:131–164` | Correct definitions and recursion |
| Lemma 4, including the auxiliary bound | `SQ.lean:177–179` | Correct statements; \(b=0\) is included |
| Tree costs and MB property | `SQ.lean:365–403` | Correct translation |
| Threshold optimality and MB equality | `SQ.lean:411–444` | Correct correspondence |
| Strict threshold gap | `SQ.lean:447–489` | Correct correspondence |
| General-weight decomposition | `SQ.lean:494–545` | Correct coefficients, applied to \(j w(j)\) |
| Theorem 1 | `SQ.lean:549–557` | Correct hypotheses and conclusion |
| Theorem 1 uniqueness | `SQ.lean:594–618` | Correct, up to `Iso` |
| Theorem 2 hypotheses and conclusions | `SQ.lean:623–691` | Correct correspondence |
| MB existence and uniqueness | `SQ.lean:559–580` | Correct correspondence |

In particular:

- `dif` is the absolute difference, not truncated subtraction.
- `cost` sums contributions over internal vertices.
- The size-two contribution to the quadratic cost vanishes automatically, matching the paper’s omission of \(n_v=2\).
- `Iso` permits exchanging children independently at internal vertices, matching unordered tree shapes.
- `Hyp.quad` and the strict uniqueness hypothesis cover all relevant imbalances.
- Proposition 3, Lemma 5, the corollary, and the remarks are correctly identified as not formalized.

Static inspection found no `sorry`, declared extra axiom, or `native_decide`. The four theorem axiom-print commands and the command for `exists_mb` occur at `SQ.lean:710–714`. I did **not** independently reproduce compilation or axiom output; those remain the supplied build results.

**8. Computations — reproduced**

The supplied normal run exited successfully and printed:
```text
ALL OK 2198416
```
Its complete output was byte-identical to `data/check_sq.txt`.

The control run exited with status 1, as intended. Its complete output was byte-identical to `data/check_sq_control.txt`, including:
```text
FAIL (Q) 3 4 2
FAIL Theorem 1 with the weight 1/n^2 first n 6
FAIL Lemma 5 0 3 0
control: {'(Q)': 12, 'Theorem 1 with the weight 1/n^2': 1, 'Lemma 5': 926}
```
The first control failure is mathematically appropriate: for \(s=3\), \(a=4\), \(b=2\), the slack is zero, so extending (Q) to differences at least two would be false.

All four SHA-256 values listed at `README.md:38–41` match the corresponding frozen files.

I also wrote and ran an independent checker, `independent_check.py`, with output in `independent_check.txt`. It imports no supplied checker code. Its finite results were:

- Threshold costs computed from MB clade counts **level by level**, through \(a+b\le160\), \(3\le s\le161\): 1,043,040 checks of (P), 852,728 of (Q), and 856,361 of (Q′), all passed.
- Enumeration of every unordered binary tree through \(n=14\), comprising 4,012 shapes across all sizes: optimality for 24 weight sequences, and uniqueness for the 12 strictly increasing sequences, all passed.
- Lemma 5: 1,140 exact checks with signed rational weights, odd \(3\le m_0\le39\), and \(0\le k\le4\), all passed.
- All three displayed \(q=2\) differences reproduced exactly.

For the two \(q=1.01\) searches, the independent checker certified integer enclosures using
\[
v_n^{100}n^{101}\le10^{2500}<(v_n+1)^{100}n^{101}.
\]
It then compared every non-MB root split up to the first failure, without the supplied program’s pruning:

| \(p\) | First failure | Better root | Root comparisons certified |
|---:|---:|---|---:|
| 3 | 1280 | \((641,639)\) | 408,321 |
| 4 | 4608 | \((2305,2303)\) | 5,303,809 |

These reproduce `paper.md:195–200`. Searching with MB children suffices to certify the first failure: inductively, at every smaller size the MB cost is already minimal, so replacing either child by an MB tree cannot increase the cost. This also justifies the supplied search at `check_sq.py:112–124`.

The output label `bound (6)` at `check_sq.py:126` is a harmless stale equation reference; the paper calls this bound equation (2).

**9. Citations — CORRECT within the checked scope**

Checked on 2026-12-24 JST:

- The original [Coronado–Mir–Rosselló paper](https://arxiv.org/pdf/2007.14731), Lemma 2 on printed pages 5–6, states \(QC(T)\ge C(T)\), with equality exactly for MB trees. Theorem 3 on printed page 6 states that MB is the unique quadratic-Colless minimizer. Its proof uses that comparison and the known Colless minimum. Thus the attribution at `paper.md:49` is accurate.
- [Fischer–Hamann–Wicke, Theorem 3.8](https://arxiv.org/html/2506.08614v3#S3.SS2.SSS1), agrees with the summary at `paper.md:238`: increasing convex \(f\) gives MB optimality, with uniqueness under the stated strict increment condition.

The CMR PDF text was accessible; screenshot rendering failed in the web tool. No further screenshot attempt was made. This did not prevent checking the cited statements and their proof.

I did not reproduce the authors’ historical search log or conduct an exhaustive novelty search. No novelty conclusion is asserted here.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about the text of [AMR-2026-034](../papers/colless-quadratic-weights/paper.md) before its last changes; its line numbers refer to that version. After the report the label in the output of `check_sq.py` that the report mentions was corrected, so that the hashes of the program and of its output differ from those that the report checked; the last sentence of the remarks in Section 1 was changed; and the descriptions of the review were added. These changes were not reviewed. The programs written for the review are not included. The report above is unchanged. SHA-256 of the original report: `8b2353584c640e6720c0e282e9dd0233cca1a89a38d4bc8968d9aa19e503fc8a`.
