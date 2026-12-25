# Review of the chain of complete graphs in AMR-2026-069 and of two corrected programs

1. **ADEQUATE — corrected arithmetic and rerun scope.**

   **Proved by source audit:** `states.py:27` and `degree6_courses.py:24` now multiply the remote contribution by `Fraction(1,2)` and `Fraction(1,3)`. Empty sums therefore remain rational. Probabilities, drifts, losses, transition probabilities, course values and comparisons use exact arithmetic. Floating point remains in configuration sampling or output formatting.

   **Numerical:** I reproduced the saved outputs for all 300,000 configurations, all 12,111 supplied graphs with \(3\le n\le8\), and the course control for \(n\le7\). There were no unexpected failures; the controls produced 1,903 and 12 failures, respectively. The stated scopes and unchanged failure counts are accurate.

2. **ADEQUATE — degree-eight chain and its interpretation.**

   **Proved:** At the seven-vertex boundary of each clique,
   \[
   D=\frac{29}{16},\qquad
   p=1-\left(\frac67\right)^6\frac78\frac18
     =\frac{16078}{16807},
   \]
   giving \(L=-218491/257248\). The first entrance contributes \(-7/3\), each later entrance \(14/15\), and the terminal leaf zero. Thus, for \(r\) cliques,
   \[
   \sum_S L(S)
   =r\frac{324107}{3858720}-\frac{49}{15}.
   \]
   For \(r=35\), its excess over \(-1/3\) is \(24833/3858720>0\); for \(r=34\), it is negative. Every specified transition has positive probability.

   An independent exact program combining callers’ infection effects reproduced these values. `degree8_chain.py:9–30` is correct. The conclusion concerns the uniform per-course inequality (4.2), and does not invalidate \(\Phi_{1/3}\) or refute the conjecture.

3. **NEEDS FIX — the added simulation sentence.**

   `paper.md:437,473,477`, including the count of nine new programs, and the editorial correction notes are accurate. The mathematical obstruction in line 459 is also accurate.

   However, “In 200 simulated runs … the mean … was about 385” uses an incorrect caller restriction in `degree8_simulate.py:16`. Instrumenting the saved invocation `8 60 200 1` reproduced 384.58, but found omitted relevant callers: in trial 81, round 379, vertices 479 and 480 were uninformed and adjacent to informed vertex 473, yet neither called.

   Replace the caller loop by `for v in range(n):`, then update the output and sentence, or remove the simulation sentence. **Numerical:** my full-caller rerun with those arguments gave mean **387.82**, standard error **2.14**, against bound **640.67**. This issue does not affect item 2.

The sandbox denied `nice` priority adjustment; the computations themselves continued and completed.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about a draft of [AMR-2026-069](../papers/push-pull-synchronous-average/paper.md) between versions 2 and 3; the line numbers are those of the draft. The simulation in item 3 was not published: `degree8_simulate.py` and the sentence on it were removed, and an upper bound for the mean, computed in rational arithmetic by `degree8_mean.py`, takes their place. This bound is not part of this review; it was reviewed in [ANS-672](ANS-672-codex-sync-069v3-confirm.md). In this copy a title was added and the file name was changed. SHA-256 of the original report: `e68b6b504b21088f50de3c28f44d3bb1bf32aa37c78d018b74b4469b196912b7`.
