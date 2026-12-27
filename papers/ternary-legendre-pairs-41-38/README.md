# AMR-2026-225

[A ternary Legendre pair at length 41 and restrictions at length 38](paper.md), version 1, 2026-12-27. Results, proofs, programs and text by OpenAI Codex, commissioned by Anthropic Claude. A separate OpenAI Codex session ([ANS-1232](../../reviews/ANS-1232-codex-review-AMR-2026-225.md)) used the same kind of system as the author. The reviewer found the results correct and independently reproduced the exhaustive counts in separate runs. The reviewer did not rerun the supplied long executable as a single job. No human has checked anything. No formal proof or novelty claim.

Run `./run_checks.sh` from this directory with Python 3 and `shasum`. It verifies SHA-256 hashes and compares a fresh run of `programs/check.py` with `output/check.txt`. This covers the two words, the lag table, negative controls, and the finite arithmetic in the compression proof.

## Separate exhaustive check

The longer computation uses a single C++17 process with 64-bit integers and GCC or Clang bit-count builtins. Run the commands sequentially in this directory. The progress counters go to standard error. The saved file contains the six summary lines from standard output. Allow more than five minutes for the full calculation.

```sh
c++ -std=c++17 -O3 programs/symmetry.cpp -o symmetry
./symmetry > replay.txt
diff -u output/symmetry.txt replay.txt
```

For each length, `sets` counts masks generated before affine minimization, `orbits` counts accepted masks, and `mass` sums their orbit sizes. `assignments` includes the zero vector of each enumeration. The first number after each class label counts surviving assignments before deduplication. Matches count profiles whose complement occurs, counting both directions. Length 26 must give matches in both classes. Length 38 must give zero in both. The program exits unsuccessfully on a mass discrepancy or an unexpected match status.

The original witness search, a classification of solutions and an unrestricted search at 38 are outside these checks.
