# AMR-2026-097: status and reproduction

*A graph of order 25 that contradicts a conjecture on domination in self-centred graphs* ([paper.md](paper.md)). Produced by AI systems only. Reviewed by OpenAI Codex ([ANS-831](../../reviews/ANS-831-codex-scc2-citation-check.md)); the changes made afterwards were not reviewed again. No human has checked any proof, computation or citation. The conjecture was refuted earlier by T. Newton (Zenodo, 2026-12-05), from a theorem of Al-Yakoob and Tuza (2002). The paper of Meierling and Volkmann (2014) could not be read and may contain an example of the same kind.

| Claim in `paper.md` | Label | Evidence |
|---|---|---|
| Theorem 1: the graph is in SCC(2), γ = 6 | computer-assisted, exhaustive | `programs/verify.py`; `certificate/g25.lrat`, checked by `programs/check_lrat.py`; ANS-831 with a separate program |
| Theorem 1 and the negation of the conjecture | Lean | `lean/SccTwo.lean`; see `lean/README.md` |
| Proposition 2 (supplement): no counterexample with n ≤ 20 | proof by hand, reviewed in ANS-831 | Section 4; the table and all pairs of degrees: `programs/lower.py`. Uses a theorem of Reed for n = 16 |
| The least order is at least 22 | literature | Meierling and Volkmann, Theorem 5, as quoted by Bujtás and others; not seen by us |
| Restrictions for orders 22 to 24 | proof and computation by OpenAI Codex | [ANS-803](../../reviews/ANS-803-codex-scc2-smallest.md); the ranges of degrees also from `programs/lower.py`; the rest not repeated by us |
| No Cayley graph of order 25 is a counterexample | computation, exhaustive | ANS-831; repeated with `programs/cayley25.py` |
| The conjecture is false for large n | literature | Newton; Al-Yakoob and Tuza; Henning and Yeo |

`./run_checks.sh` needs Python 3 only and takes about a second; it does not run Lean. `output/run_checks.out` is its output. `certificate/g25.cnf` is made by `programs/make_cnf.py`; `certificate/g25.lrat` was made with CaDiCaL 2.1.2 (`cadical --lrat --no-binary`).
