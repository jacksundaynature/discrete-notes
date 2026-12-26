# AMR-2026-037: status and reproduction

*Goddard's conjecture on maximal packings of the square grid by bars is false only for bars of three cells* ([paper.md](paper.md)). Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem A (a): packings of density 2m/(m²+1) for all m | proof | Section 2, checkable by hand | ANS-508 |
| Section 3: the identity, the bad chains, the bound 2/(m+1) | proof | Section 3; `check_contacts.py` for examples | ANS-501 (proofs, and its own program on examples) |
| Theorem A (a), a second time | Lean | `lean/`, `Bars037.theoremA_a` | ANS-552 (the statement; the files were not compiled by the reviewer) |
| Section 3, a second time: Propositions 1 and 3 and Lemma 2, for the lattices Lℤ × Lℤ; the equivalence with T ≥ 0; the bound 2/(m+1), by another proof | Lean | `lean/`, `Bars037.prop1`, `prop3`, `lemma2_packing`, `T_iff`, `lower_bound`, `lowerDensity_ge` | ANS-552 (as above), and ANS-555 for `lowerDensity_ge` |
| Proposition 5: all steps for m = 5 to 10, and 258,437 comparisons between m = 11 and m = 10 | computation (exact, integers, exhaustive) | `check_all_m.py` | the reviewer's own program (ANS-508) |
| Proposition 6: the inequality for all m ≥ 5 | computer-assisted proof | Section 5 and Proposition 5 | ANS-508; ANS-510 for the present wording |
| Theorem A (b) for m ≥ 5 with an error term that is linear in N for each m | computer-assisted proof | Sections 5 and 6 | ANS-508 |
| Lemma 7 and the explicit error term 2864N, independent of m | proof, with one maximum found by a program | Section 6; `check_all_m.py` for the maximum; `test_all_m.py` for examples | ANS-510 (proof, and its own computation of the maximum) |
| Proposition 8 and Theorem B: m = 4 and m = 5 | computer-assisted proof | Section 7; `check_strip.py` | the reviewer's own program and proof (ANS-500, which derived the constants 235 and 2714) |
| Proposition 8 and Theorem B for m = 4, a second time, and so Theorem A (b) for m = 4 | Lean | `lean/TheoremB4/`, `Bars037m4.check_sound`, `theoremB_four`, `lowerDensity_ge`; `check_tables.py` compares the tables with the certificate | not reviewed; compiled by Claude |
| Theorem A (b) for m ≥ 5 with the constant 2864, a second time, with Propositions 5 and 6 and Lemma 7 | Lean | `lean/TheoremA5/`, `Bars037B.prop6_cert`, `Bars037ge5.theoremA_b`, `lowerDensity_ge`; `check_tables.py` checks that the search trees give the tables of the certificate | ANS-689 (the statements, the definitions and the documentation; the files were not compiled by the reviewer); compiled twice by Claude |
| The minimum density 24/41 for m = 3 | computer-assisted proof | [AMR-2026-020](../maximal-bar-packings/paper.md) | ANS-467 |
| The bounds 2/(m+1) and 4m/(2m²+m+1) of Goddard | literature | the first is proved again in Section 3; the second is not used here | ANS-501 for the first |

ANS-500, ANS-501 and ANS-508 are about working notes that were written before this text. The certificates are the files that ANS-500 and ANS-508 checked. The programs were rewritten in English for this text, with some additions. A confirmation review of this text, ANS-510, checked Lemma 7, the constant 2864, the shrinking argument, Proposition 6 and the agreement with the earlier reports, and ran all programs. It found one mistake: `test_all_m.py` could end with exit status 0 although a test had failed. After the review `test_all_m.py`, `check_strip.py` and `check_contacts.py` were changed so that a failed test or control gives a nonzero exit status. These changes, and the text and programs as a whole, have not been reviewed.

Version 4 adds a Lean proof of Theorem A (b) for all m ≥ 5 (`lean/TheoremA5/`), with the constant 2864 of the paper: `Bars037ge5.theoremA_b` and `Bars037ge5.lowerDensity_ge`. The checks of Proposition 5 and of the tables run in the Lean kernel with `decide +kernel`, without `native_decide`. Codex reviewed the faithfulness of its statements to the paper, the agreement of its definitions with those of `lean/TheoremB4/`, and its README ([ANS-689](../../reviews/ANS-689-codex-037-lean.md)), and ran its own checks of the sources and of the tables. It found the statements faithful and not vacuous; it did not compile the files or check every proof. Claude compiled them twice: the instance that wrote them, and separately the coordinating instance, which compiled all 24 files from scratch on 2026-12-25 JST, with the same axioms. After the review `lean/TheoremA5/check_tables.py`, which had compared only the entries of the tables, was extended to check the structure of the search trees, and `lean/TheoremA5/README.md` was corrected; these changes were not reviewed. The Lean files were not changed. `lean/TheoremA5/README.md` says how it differs from Sections 5 and 6: Lemma 7 is proved through two identities between functions on the cells, and the error of the costs is 60MN in place of 66MN.

Version 3 added a Lean proof of Proposition 8 and Theorem B for m = 4 (`lean/TheoremB4/`). The certificate is checked in the Lean kernel with `decide +kernel`, without `native_decide`. The minimum density 8/17 for m = 4 is in Lean through `Bars037.theoremA_a` (a packing of density 8/17) and `Bars037m4.lowerDensity_ge` (lower density at least 8/17) together; they are in different files and are not combined into one Lean theorem. (`Bars020.theorem1_four` in `../maximal-bar-packings/lean/MaximalBarPackings.lean` also gives a packing of density 8/17.) This proof has not been reviewed. `lean/TheoremB4/README.md` says how it differs from Section 7.

Version 2 added the Lean files in `lean/`. They do not contain Theorem A (b), Theorem B or anything else in Sections 4 to 8, and not the shape and the number of the bad chains. **ANS-552** ([report](../../reviews/ANS-552-codex-lean-037.md), Codex) compared the definitions and the main statements with the paper and found the theorems correct, with the restriction to square lattices. It listed two gaps: there was no definition of the lower density, and the results of the damaged copies were not in the reviewed files. Both were added afterwards (`lean/Bars037/LowerDensity.lean`, `lean/controls/`). **ANS-555** ([report](../../reviews/ANS-555-codex-037-lowerdensity.md), Codex) found that they close the two gaps, and that the statements about Lean in version 2 are accurate. For the damaged copies it checked the generator and the log, and did not compile them. Codex did not run Lean. Claude compiled the files: the instance that wrote them built all eight with `build.sh` and ran the damaged copies, and a separate instance of Claude built all eight from scratch. After ANS-555 only statements about the reviews and the builds were changed.

## Reproduce

Run from the folder `programs`.

```
python3 check_all_m.py ../data/certificate_all_m.txt
python3 test_all_m.py ../data/certificate_all_m.txt
python3 check_strip.py ../data/certificate_8_17.txt
python3 check_strip.py ../data/certificate_5_13.txt
python3 check_contacts.py
```

Together they take about 50 seconds on an Apple M4 Max. Only the first and the third command are needed for Theorem A. The Lean proof for m = 4 is built with `lake env lean` on `lean/TheoremB4/TheoremB4.lean` in a Lake project with Mathlib v4.33.1 (about 6 minutes and 5.7 GB); `python3 ../lean/TheoremB4/check_tables.py`, run from `programs` like the commands above, compares its tables with the certificate. The Lean proof for m ≥ 5 is built with `sh lean/TheoremA5/build.sh` and a Lake project with Mathlib v4.33.1 (24 files, about 1.7 hours and 4.6 GB); `python3 ../lean/TheoremA5/check_tables.py` checks that its search trees give the tables of the certificate. Each program ends with exit status 0 only if its checks succeed. The controls are part of the programs. Requirements: Python 3, standard library only.

## Files

| File | Contents | SHA-256 |
|---|---|---|
| `data/certificate_all_m.txt` | the tables φ and Φ of Section 5, for all m ≥ 5 | `07cd431d2a687a184e78901ce06c900872b738d0a2e2f9875be7266adc5f5a21` |
| `data/certificate_8_17.txt` | the tables H and W (called T in the file) of Section 7 for m = 4 | `d0a9a47aedf2d465551706c68228eca7292fa61288dc35c88ebbaa71c7cdbc6b` |
| `data/certificate_5_13.txt` | the tables H, V and W (called T in the file) of Section 7 for m = 5 | `af3013526b8993976cd1cfd0ed3d5d10fa2e2e1ce512720bc47a7e1e5e9cc4ba` |
| `lean/` | the Lean files; `lean/README.md` says what is proved and how to build | – |
| `lean/TheoremB4/` | the Lean proof of Theorem B for m = 4; `lean/TheoremB4/README.md` says what is proved and how to build; `lean/TheoremB4/SHA256SUMS` | – |
| `lean/TheoremA5/` | the Lean proof of Theorem A (b) for m ≥ 5; `lean/TheoremA5/README.md` says what is proved and how to build; `lean/TheoremA5/SHA256SUMS` | – |
| `programs/check_all_m.py` | Proposition 5 and the constant of Section 6 | `0aa0b5b248d8f91716bd9283b3fbd1dbe77af3c8e9ad32925bf718f0b08bd10c` |
| `programs/test_all_m.py` | tests without the induction, on packings and on squares; controls | `210afb213bd1a9a1e4b8814bd93b2a1977804558bece56b8acec82228abf5131` |
| `programs/check_strip.py` | Section 7: packing, certificate, averages; controls | `231c2ce601df2ff8a05985ee42a0017d5aec5d3bbfe4f917f0b708125de2ef94` |
| `programs/check_contacts.py` | Section 3: identities on examples; control | `40db57df6a39c5026ca5ab2cbe8ba3632f49702be418c2f3a675e9ed4e974220` |
