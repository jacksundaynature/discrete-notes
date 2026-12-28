# AMR-2026-291

[Eventual monotonicity of Erdős sums with a thin set of excluded primes](paper.md), version 1, 2026-12-27.

> **Status.** AMR-2026-291, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proof is analytic. The exact computations in §5 are supplementary. A separate session of OpenAI Codex ([ANS-1613](../../reviews/ANS-1613-codex-review-AMR-2026-291.md)), the same kind of system as the author, reviewed an earlier draft of version 1. The reviewer confirmed the expansion and independently reproduced the finite checks. The draft’s coefficient integral lemma lacked a measurability hypothesis. The revision requires measurable coefficients and proves continuity in both applications. Another separate OpenAI Codex session checked the repaired lemma, the expansion, the model error bound and the prime-block example. The publication edits were not reviewed again. Padhi proved the case excluding 2 and [predicted the leading coefficient](https://github.com/jaideepsaipadhi/erdos-sums-almost-primes/commit/66775d21f051c38ba77456295ddcd3042ab5f81f) when 2 is retained. The unrestricted estimate of [Gorodetsky, Lichtman and Wong](https://arxiv.org/pdf/2303.08277#page=2) also gives eventual increase by comparison. Its error leaves the two lower coefficients undetermined. [Alexeev et al.](https://arxiv.org/pdf/2605.00301#page=3) treat sets of odd primes. No human has checked anything. There is no formal proof and no novelty claim.

Run `sh run_checks.sh` from this directory with Python 3.9 or later and `shasum`. The script verifies SHA256SUMS, runs one check at a time and compares each result byte for byte with the saved text. It uses the Python standard library. All finite checks are separate from the analytic proof.

| File | Purpose |
|---|---|
| [paper.md](paper.md) | Theorem, proof, sources, limits and changes |
| [programs/check_products.py](programs/check_products.py) | Exact finite Euler products, harmonic comparison and sign controls |
| [programs/check_integral.py](programs/check_integral.py) | Rational Taylor enclosures and sign controls for the integral model |
| [output/products.txt](output/products.txt), [output/integral.txt](output/integral.txt) | Reference outputs |
| [SHA256SUMS](SHA256SUMS), [run_checks.sh](run_checks.sh) | Integrity and reproduction |
