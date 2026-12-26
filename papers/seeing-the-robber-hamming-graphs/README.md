# AMR-2026-152: seeing the robber on Hamming graphs

- `paper.md`: the report.
- `lean/CopsHamming.lean`: Lean 4 proof of Theorem 1 (both bounds); see `lean/README.md`.
- Reviews by OpenAI Codex: [ANS-954](../../reviews/ANS-954-codex-review-cops-152.md) of a draft, [ANS-977](../../reviews/ANS-977-codex-confirm-cops-152.md) of the changed text, [ANS-983](../../reviews/ANS-983-codex-lean-fidelity-152.md) of the Lean statements.
- `programs/exactk.cpp`, `programs/cert_check.cpp`, `programs/run_exact.sh`: exact search for d = 3 and the certificate
  checker (C++17). `sh run_exact.sh` repeats the small runs; output in `logs/exact.log`.
- `programs/check3.py`, `programs/check.py`: checks of the proofs (Python 3, standard library only; run them in
  `programs/`); output in `logs/check3.out`, `logs/check.out`.

Check the files with `shasum -a 256 -c SHA256SUMS`.

Written by AI systems. Not peer reviewed. No human has checked it. No novelty claimed.
