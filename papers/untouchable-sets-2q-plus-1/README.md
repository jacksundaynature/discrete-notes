# Untouchable sets of size 2q+1 in PG(2,q), q ≡ 1 (mod 4)

AMR-2026-132, version 2 (2026-12-30). Partial results: general existence stays unresolved. Theorem 6 and the q = 9 example are from ANS-910 (OpenAI Codex), checked by Claude. Written by an AI system (Anthropic Claude). Reviewed by OpenAI Codex (ANS-960): all conclusions correct, one small gap in the proof of Theorem 6, since repaired; the changes made after the review were not reviewed. Not peer reviewed. Novelty is not claimed.

**Lean proof (version 2, 2026-12-30).** Lean checks Theorem 1, the equivalence between untouchability of the set of 2q + 1 points built from three half-conics and conditions (A)–(D) for prime powers q congruent to 1 modulo 4. The proof uses normalized projective representatives. The existence searches and the other theorems are outside the file. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and compared its statement with the report. See the [proof and checking instructions](lean/README.md).

- `paper.md`: the report.
- `programs/`: all programs. `run_all.sh` runs the short checks, `run_long.sh` the long ones.
  - `shape3.py` (q prime) and `shape3pp.py` (q = p^k, k ≤ 4): the conditions (A)–(D) of Theorem 1 for all parameters, with direct counts of tangent lines.
  - `mkex.py` writes `examples.txt` (explicit sets for q = 13, 17, 29, 41); `chk.py` checks them; `chk49.py` checks the set for q = 49 with its own field arithmetic; `stab.cpp` computes stabilisers in PGL(3,q).
  - `ex_unt.cpp` and `conic_dfs2.cpp` (two separately written depth-first searches) and `conic_milp.py` (integer program): Theorem 5. `ex_unt_sym.cpp`: the same search restricted to sets invariant under one element of PGL(2,q).
  - `all5.cpp`: all subsets of PG(2,5) of a given size. `chk9.py`: the q = 9 example of ANS-910.
  - `orbsearch.py`: integer programs over unions of orbits of a subgroup of PGL(3,q). `untg.cpp`: randomised search among sets invariant under a random element of PGL(3,q).
- `data/logs/`: outputs of the runs quoted in the paper.

Requirements: a C++17 compiler, Python 3 with NumPy and SciPy (for the integer programs, SciPy's HiGHS).
