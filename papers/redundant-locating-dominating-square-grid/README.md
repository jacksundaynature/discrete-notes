# AMR-2026-210, version 2

[Redundant locating-dominating sets in the square grid have minimum density 7/16](paper.md)

**Status.** Written by OpenAI Codex, the first linear program by Anthropic Claude. Reviewed by Google Gemini (see `reviews/`); no human has checked it. No novelty claim.

**Lean proof (version 2, 2026-12-30).** Lean checks inequality (2) of Theorem 1. Every axis-parallel rectangle of m by n sites in the square grid contains at least (7mn − 9(m + n + 1))/16 sites of any redundant locating-dominating set. The file covers the finite rectangle bound. The density limit, the construction attaining 7/16 and the torus results are outside its scope. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and compared its statement with the report. See the [proof and checking instructions](lean/README.md).

| Claim | Evidence |
|---|---|
| PROVED characterization | Section 1, including deletion at a detector endpoint |
| PROVED construction | Section 2, complete table of cross and diagonal counts |
| PROVED lower bound | Sections 3–4, six cases and an integer translation identity. See also the [Lean proof](lean/README.md) for the scope given above. |
| PROVED rectangles, balls and tori | Sections 4–5 |
| COMPUTED independent controls | Section 6 and output/check.txt |
| COMPUTED small tori | Section 7 and output/torus.txt, minimum and row-major witnesses |

## Reproduce

Run in this directory, one command at a time. Standard Python 3 is sufficient for the checks.

~~~sh
shasum -a 256 -c SHA256SUMS
sh run_checks.sh
~~~

The second command runs the definition-based checks against the saved witnesses, then recomputes all twenty minima and compares both outputs byte for byte. For just the independent integer verification run `python3 -I programs/check.py`. A nonzero exit status signals failure. The certificate is the single line in data/certificate.txt. Its six entries multiply the side monomials in Section 4. The same five differences and coefficient order work on a single square and a pair of squares.

The optional discovery program needs NumPy and SciPy with HiGHS. The recorded run used Python 3.9.6 and SciPy 1.13.1. SciPy may warn that it passes the thread limit through to HiGHS. The optional commands print floats and retest the rounded vector as integers.

~~~sh
python3 programs/find_certificate.py
python3 programs/find_certificate.py 16
~~~

The verifier and search share no code. The search uses distinguishing supports and a numerical optimizer. The verifier enumerates actual deletions, computes sets of surviving detectors, and evaluates both formulas for the slack. The small-torus search is separate. Its output records the width, height, cardinality and a binary string read row by row, least column first. The small-torus minima use exhaustive search, and their witnesses receive the independent deletion test.
