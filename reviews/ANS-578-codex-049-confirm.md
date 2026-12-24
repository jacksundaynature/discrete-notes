**Confirmation report — AMR-2026-049**

References below are to the submitted version. I found no theorem-level error or gap. The rewritten programs passed their individual exact checks. Full execution of `run_all.sh` was blocked by filesystem permissions, as detailed under item 3.

| Requested item | Verdict |
|---|---|
| 1. English statements and proofs of Theorems 1.1–1.4 | **CORRECT** |
| 2. Section 6, including T1–T4 and \(b\ge8\) | **CORRECT** |
| 3. Rewritten programs and reproduction | **CORRECT** for code and individual checks; **GAP** for the complete `run_all.sh` execution |
| 4. README and status note | **CORRECT** as the submitted, pre-confirmation disclosure |

**1. English statements and proofs: CORRECT.**

The model in `paper.md`, lines 13–27, supplies the required assumptions: finite connected simple graphs, independent rate-one vertex clocks, uniform neighbour selection, and one initially informed vertex. Equation (1.1) correctly identifies the expected completion time with the expected sum of reciprocal transition rates; it does not identify that sum with the realized random completion time.

- **Theorem 1.1:** Lines 31–39 inherit the necessary restriction \(n\ge3\). Section 3, lines 77–147, faithfully reproduces the tree proof reviewed in ANS-565. Lemma 3.1 explicitly assumes positive integral degrees and \(c\ge1\). The root correction, summation, and equality argument are correct. The rigorous constant \(>0.096\) at line 145 also avoids the rounded-constant issue discussed in ANS-565.

- **Theorem 1.2:** Lines 31–41 state precisely the degree-at-most-four orderwise theorem reviewed in ANS-574, including equality only for a path listed from an end. The expected-time consequence and its equality characterization at line 51 are valid: every admissible order has positive probability.

- **Theorem 1.3:** Lines 43–47 retain the reviewed stronger bound
  \[
  a(G,v)\le(3-\sqrt2)(n-1)-\frac{d(v)}2<1.586n
  \]
  for \(n\ge2\). Section 5, lines 167–199, correctly reproduces the loss argument. In particular, lines 191–197 justify why charging a preceding block cannot double charge it: borrowing that block requires its own singleton-boundary state to have nonpositive loss.

- **Theorem 1.4:** Line 49 and Section 4, lines 151–163, match ANS-565. Both the sharper bound \(2(n-1)-d(v)\) and the extremal value \(2n-3\) are correct. The equality families have the correct size restrictions: the endpoint-started path for \(n\ge3\), and the path with the additional edge \(x_{n-2}x_n\) for \(n\ge4\). The latter has mean
  \[
  2(n-4)+3+1+1=2n-3.
  \]

No theorem statement is stronger than the reviewed result, and no necessary hypothesis is missing.

**2. Section 6: CORRECT.**

Section 6 faithfully replaces the degree-three proof with the degree-four proof reviewed in ANS-574.

The class definitions and transitions at lines 205–219 are correct:

- T1 follows because a single boundary edge forces \(i=1\), and every new boundary edge leaves the entering vertex.
- T2 removes an entering leaf from a boundary carried by one informed vertex.
- T3 has \(i=1\) by simplicity and gives \(o+d-2\) boundary edges.
- T4 uses the exact identity \(b'=b+d-2i\).

A general class \(\mathrm g(b)\) need not assert multiple boundary sources, as line 219 correctly explains.

The local potential and rate accounting at lines 221–247 cover every actual step. Shared further neighbours do not invalidate the enumeration: their states remain unchanged, while each affected edge contributes separately. Independent choices for these incidences can add unrealizable configurations but cannot omit a real one.

The treatment of large boundaries at line 241 is correct. For an actual boundary count \(B\ge8\),
\[
B+d-2i\ge B-d\ge4,
\]
so the global potential term is unchanged. Moreover,
\[
A(S)\ge A_{\rm loc}+\frac12(B-b_{\rm loc})
\ge A_{\rm loc}+\frac12\max(0,8-b_{\rm loc}).
\]
This includes \(b_{\rm loc}>8\); the representative label does not assume that the actual boundary has exactly eight edges.

The Pareto argument at line 251 includes the necessary positivity justification. The start budgets at lines 253–269 and the equality induction at lines 273–280 also agree with ANS-574.

A harmless notation clarification is available at line 267: since \(m(e)\) is defined only for \(e\ge2\), omit terms with \(r_w=0\), as the program does, or define \(m(1)=0\). A degree-one neighbour necessarily has \(r_w=0\), so this does not affect the proof.

**3. Rewritten programs: CORRECT; full-script reproduction: GAP.**

I reviewed the three rewritten files against the previously reviewed implementation.

- `configurations.py`, lines 13–83, preserves the states, masks, residual incidences, class restrictions, and transitions.
- `check_certificate.py`, lines 15–105 and 122–155, preserves the step checks, Pareto reduction, static conditions, and equality reporting.
- `check_graphs.py`, lines 18–155, computes the potential and full boundary rate directly from the graph, checks starts and reachable transitions, verifies class truth, and performs the stated random type comparison.

Certificate, potential, rate, and inequality calculations use exact integer or rational arithmetic. With certificate scale \(L=100800\) and rate scale \(R=12\), the step comparison is exactly \(xy\ge LR\). Random graph generation does not introduce floating-point inequality checks.

A direct comparison with the old `Model` verified:

| Comparison | Result |
|---|---:|
| Configurations, residual incidences, and local boundary counts | 20,446 identical |
| Class/configuration eligibility comparisons | 368,028 checked |
| Allowed class/configuration pairs and transitions | 58,208 identical |

The certificate is byte-identical to the reviewed `cert4.json`, with SHA-256:

```text
617f35f0c9175f38dbff20bc08428324e8a03ff2a1dc6d65dfd265d790796789
```

I reran the rewritten checker and the independent verifier from ANS-574 against this certificate. Both obtained:

| Exact certificate check | Result |
|---|---:|
| Minimal step pairs | 331,017 |
| Step violations | **0** |
| Step equalities | 9 |
| Static conditions | 373 |
| Static violations | **0** |
| Static equalities | 16 |

The static conditions comprise 69 vertex budgets, 10 edge budgets, 12 outer budgets, and 282 start conditions. The sole tight start has root degree one and neighbour degree two. The nine tight step points agree with the equality analysis in Section 6.

Lowering \(f(\mathrm o,0,4)\) by \(1/100\) produced exactly **70 step violations**, with no static violations.

The individual graph-check reruns gave:

| Range, with maximum degree four | Graphs | Steps | Step violations |
|---|---:|---:|---:|
| Supplied connected graphs, \(3\le n\le8\) | 2,389 | 795,280 | **0** |
| Supplied trees, \(9\le n\le13\) | 1,426 | 1,230,693 | **0** |
| Random connected graphs, \(10\le n\le60\), three orders each | 1,500 | 153,609 | **0** |

All three batches also had **zero start violations and zero false classes**. The random batch met 14,816 of 35,960 listed types, with none missing. The deliberately reduced list missed 861 types. The changed-certificate controls reproduced two violations on the connected graph collection and five on 300 random graphs.

These are exact finite test results; enumeration completeness rests on the general argument in Section 6. The certificate, graph, and control outputs matched the submitted outputs byte-for-byte. I also reran `lemma_exact.py`, whose output matched the submitted output.

**Blocked full run.** I attempted the unchanged `run_all.sh` in a workspace-local copy. The copy retained the submitted directories’ read-only permissions, and line 4 stopped with:

```text
mkdir: build: Permission denied
```

Following the working rules, I did not change permissions or work around the blocked build. The timing wrapper additionally reported `sysctl kern.clockrate: Operation not permitted`. Consequently, the complete script, its C++ portion, and the reported whole-suite runtime and peak memory were not independently reproduced in this round. The Python checks above were run separately without modifying the copied programs.

As requested, I did not grade the known violation-reporting exit-status issue.

**4. README and status note: CORRECT.**

`README.md`, lines 9–17, and `paper.md`, lines 5 and 329–332, accurately distinguish the earlier proof reviews from the then-unreviewed English text and rewritten programs. The theorem-to-report assignments are correct, and the certificate identity is confirmed.

The reproduction description and distinction between proof computations and supplementary tests at README lines 19–23 agree with the programs. The current review independently confirms the rewritten Python checks, subject to the complete-script limitation above. The submitted pre-review status can now be updated to cite this confirmation.

Verification completed: **2026-12-24 20:07:07 JST**.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about the text and the programs of [AMR-2026-049](../papers/push-pull-slowest-graph/paper.md) before the last changes; its line numbers refer to that version. The gap in item 3 is about a script, not about a proof: `run_all.sh` could not make a folder in a read-only copy. After the report `run_all.sh` was changed so that the outputs and the compiled programs can be put elsewhere, all programs got an exit status that shows a failure, and the script now stops if a check fails or a control does not fail. The author then ran it completely in a read-only copy; all outputs were the same as before. In `paper.md` the notation $m(1)$ in Section 6 was clarified as the report proposes, and the status note, a few sentences in Section 7, Section 9 and the README were changed. These changes were not reviewed. The programs and logs written for the review are not included. The request number and the names of internal folders were removed, and the word “frozen” was replaced, and the name of a file with internal working rules was replaced by “the working rules”; nothing else was changed. SHA-256 of the original report: `48a4a20dab65ffee3b1f298adf7369e91954a49327b2c406efc68f4b19ef480e`.
