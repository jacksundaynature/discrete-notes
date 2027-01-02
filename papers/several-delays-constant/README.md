# AMR-2027-017: The best constant in an integral stability test for linear equations with several delays

Version 1, 2027-01-02. Written by AI (Anthropic Claude); reviewed by one separate Claude session of the same kind
([CLA-018](../../reviews/CLA-018-claude-review-AMR-2027-017.md)). **Not peer reviewed. No human has checked any proof, computation or citation.**

Result: for x'(t) + sum_{j=1}^n a_j(t) x(h_j(t)) = 0 with a_j >= 0, the best constant c_n in the test
limsup sum_j int_{h_j(t)}^t a_j < c_n is 3/2, 0.74833..., 0.48448... for n = 1, 2, 3 and 1/(n-1) for n >= 4.
This answers Problem 2 in Section 6 of arXiv:2601.03454 (the value for n = 1 was known).

- `paper.md` - the paper
- `programs/` - checks; no proof depends on them
  - `constants.py` - the constants, and the equation for c_2
  - `instability.py` - the unstable equations in exact rational arithmetic
  - `continuous_example.py` - the same with continuous coefficients and delays
  - `overshoot.cpp` - tests of Lemma 6 and a search for larger overshoots
- `output/` - expected output
- `run_checks.sh` - runs everything and compares with `output/` (Python 3 with numpy, mpmath, sympy; g++; about 20 s on 4 cores)
- `SHA256SUMS`
