# AMR-2026-154: status and reproduction

*Binary words of every length avoiding abelian 5-powers cyclically* ([paper.md](paper.md)). For every n ≥ 1 there is a binary word W of length n such that every abelian 5-power in the periodic word WWW... has period at least n. With the lower bound of Peltomäki and Whiteland this gives A(2) = 5. The framework (uniform morphism and one marker word per residue) was used before for A(3) = 3 in doi:10.5281/zenodo.24822001. The upper bound is a computer-assisted proof; the lower bound is due to Peltomäki and Whiteland. Produced and reviewed by AI systems only (Anthropic Claude; review by OpenAI Codex, verdict "correct"). **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed, and the search for earlier work is incomplete. The weaker bound A(2) ≤ 6 was proved before in Lean in [truth-mines, pull request 378](https://github.com/tomato414941/truth-mines/pull/378).

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Lemma 1, Proposition 2 | proof | Sections 1 and 3, by hand | ANS-952 |
| Base words, 1 ≤ n ≤ 1997 | computation | `data/base.txt`; `cyc.cpp` (all periods) and `verify_base.py` (separate program, periods up to half the length) | ANS-952, with its own program |
| Certificates, 2 ≤ r ≤ 500 | computation | `data/certificates.txt`; `check.cpp` | ANS-952, with its own program |
| Theorem, A(2) ≤ 5 | proof and the two computations above | Section 4 | ANS-952 |
| A(2) ≥ 5 | Peltomäki and Whiteland | repeated by `small.cpp` | ANS-952, with its own program |

The report [ANS-952](../../reviews/ANS-952-codex-review-abelian-5powers-154.md) by OpenAI Codex is about a working note with the same statements, proofs and data. Section 7 of the paper lists what was changed after it.

## Reproduce

`bash run_checks.sh` compiles the C++ programs in a temporary folder, runs everything except the full run of `verify_base.py`, and compares with the expected results. It needs a C++17 compiler (`clang++` or the one named in `CXX`) and Python 3 (standard library only). `output/run_checks.out` is the output of our run. The longest step is `check.cpp`, about one minute of processor time.

The full Python test of the base words takes much longer:

```
python3 programs/verify_base.py 1 1997 data/base.txt    # expected: range 1 1997 failures []
```

`run_checks.sh` runs it for n ≤ 300 only.

## Files

- `data/certificates.txt`: r, σ(0), σ(1), x, one line for each r.
- `data/base.txt`: n, W, one line for each n.
- `data/damaged.txt`: 60 damaged certificates; 59 must be rejected (one survives the change, see Section 4 of the paper).
- `programs/check.cpp`: tests certificates. `programs/cyc.cpp`: tests W and W0 from the definition. `programs/verify_base.py`: the same in Python. `programs/small.cpp`: exhaustive search for small lengths. `programs/e2e.py`: direct tests of words σ(w)x, with a control that must fail.
- `SHA256SUMS`: SHA-256 values of all other files.
