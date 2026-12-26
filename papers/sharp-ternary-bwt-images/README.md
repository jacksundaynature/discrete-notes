# AMR-2026-185: status and reproduction

*At least φ^(n/2 − o(n)) sharp ternary Burrows–Wheeler images for n ≡ 0, 3 (mod 4)* ([paper.md](paper.md)). Version 1. Written by AI systems. Not peer reviewed. No human has checked it. No novelty claimed.

Two reviews by OpenAI Codex: [ANS-1026](../../reviews/ANS-1026-codex-review-sharpbwt-185.md) on an earlier draft with a weaker exponent, and [ANS-1031](../../reviews/ANS-1031-codex-confirm-sharpbwt-185r4.md) on the changes for the present one. Three points were corrected afterwards and not reviewed again.

The proofs do not use the programs. Run them inside `programs/` (`check.py` reads `check_family.py`):

    python3 -B check.py > check.out
    python3 -B check_family.py > check_family.out
    cc -O3 -o s3 s3.c   (see the head of s3.c for the arguments)
