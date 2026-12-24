# ANS-626 — Confirmation review of AMR-2026-050, version 3

**Overall verdict: NEEDS FIX for one minor documentation error. The mathematical extension and all reproduced computations are CORRECT.**

References below use line numbers in the submitted version 3 files. This was a confirmation review, not a blind derivation.

| Requested item | Verdict |
|---|---|
| Theorem 10 matches the reviewed note | **CORRECT** |
| Proposition 11 and the English proof in Section 13 | **CORRECT** |
| Certificate preservation and translation of the reviewed programs | **CORRECT** |
| Named controls and random perturbation results | **CORRECT** |
| Distinction between input errors and negative inequalities | **CORRECT**, but its description of when input errors are detected **NEEDS FIX** |
| Status paragraph and limits of the second evaluator | **CORRECT** |
| New Section 7 observations remain explicitly outside the proof | **CORRECT** |
| Theorems 1–4, `lean/`, old certificates and old programs unchanged from version 2 | **CORRECT** |

## 1. Theorem 10 and Section 13 — CORRECT

The ranges in `paper.md`, lines 32–40, agree exactly with `NOTE_ratio6.md`, lines 7–17:

| Shorter length \(b\) | Newly established longer lengths \(a\) |
|---:|---|
| 4 | 9–28 |
| 5 | 26–60 |
| 6 | 31–90 |
| 7 | 36–105 |
| 8 | 41–120 |

Proposition 11, `paper.md`, lines 421–445, states the same inequalities as Proposition A of the reviewed note. The change from \(L\) to \(r\) is consistent throughout the mathematical text and is explained at line 465.

The English proof at lines 449–463 preserves the reviewed argument. In particular:

- The convex combination of the endpoint inequalities gives the coefficient \(1/a\).
- After division by \(a\) and \(b\), corresponding pattern terms are
  \[
  \phi_a(p)-\phi_a(\operatorname{TR}(\operatorname{TR}(p)))=0.
  \]
  No transpose symmetry of \(\phi_a\) is needed.
- The \(F\) and \(S\) terms telescope, leaving \(O(N)\) boundary terms.
- Three-row strip costs and Lemma 6 give the stated factor \(6D/(ab)\).

Consequently,
\[
(ab+1)X\ge(a+b)N^2-cN,
\]
with \(c\) depending only on the fixed parameters and certificate. The upper bound from Theorem 1 completes the density equality.

These are **proved mathematical reductions**, supported by the finite exact checks described below.

## 2. Certificates, programs and exhaustive replay — CORRECT

All seven new certificates are byte-for-byte identical to those reviewed in the earlier note.

The comparison of `chk.cpp` with `check_fixed_b.cpp` found identical executable tokens except for twelve translated message literals, whose format specifiers agree. The Python comparison found identical syntax trees after accounting for translated strings. Inspection of those changes confirms that they are documentation and output labels.

I freshly ran all three reproduction commands for Theorem 10:

| Command | Result |
|---|---|
| `sh run_fixed_b.sh` | Exit 0; all seven certificates passed |
| `test_fixed_b.py` with all seven certificates | Exit 0 |
| `controls_fixed_b.py` | Exit 0 |

Their program outputs match the three supplied logs byte-for-byte. The full checker and controls launchers also emitted `nice: setpriority: Operation not permitted`; that scheduling warning is retained in the raw replay logs and excluded from the program-output comparison. Compilation and execution nevertheless proceeded through the original commands. No alternative compilation method or permission workaround was used.

The full C++ replay confirms all **284 runs**, comprising **270 row runs and 14 column runs**, and all **7,447,864,923 conditions**. Every run has minimum zero and no negative conditions. The per-certificate totals and zero counts agree with the table at `paper.md`, lines 435–443.

The condition counts also agree, in every run, with
\[
67m^3+408m^2+2368m+12176.
\]

This confirmation supplies the fresh full replay that was blocked in ANS-609. It remains a replay of the supplied C++ implementation. The separately written Python evaluator exhaustively evaluates fifteen runs.

## 3. Controls — CORRECT results; one wording correction required

The named controls in `controls_fixed_b.py`, lines 21–23, reproduce exactly:

| Complete \(F_0\) key | \(-1000D\) | \(-10D\) | \(+10D\) | \(+1000D\) |
|---|---:|---:|---:|---:|
| `F 0 v>. v.^ -` | 2 | 0 | 0 | 2 |
| `F 0 ^v^ .<^ 01:-1` | 0 | 0 | 0 | 0 |

Here 0 means acceptance and 2 means rejection by negative inequalities in these experiments. Thus `paper.md`, line 480, correctly describes both entries.

The explanation of the second entry is also correct: its previous column contains adjacent `^v`, representing a vertical bar of two cells. Such a column cannot occur in an actual packing whose vertical bars have length at least four, although the relaxed checker includes it.

The complete random experiment reproduced
```text
exit statuses of the runs with random entries: {0: 205, 2: 179}
```

Thus all **179 random-experiment rejections** came from negative inequalities; none had exit status 1. The sensitivity counts at `paper.md`, line 479, also agree with the replay. The Python test reproduced the four targeted negative-step counts \(36,36,6,53\).

These changes resolve ANS-609’s unidentified-entry gap and its concern that the earlier control script grouped all nonzero exits together.

### Required correction: timing of input-error detection — NEEDS FIX

`paper.md`, line 477, says:

> “before it judges an inequality”

for both the false-\(b\) control and deletion of an \(F\) line. Likewise, `controls_fixed_b.py`, line 2, describes exit status 1 as rejection before any inequality is judged.

That timing claim is false for the missing-\(F\) control. Required \(F\) entries are checked on demand at `check_fixed_b.cpp`, line 44. Deleting the first \(F\) line produces:

```text
Exit status: 1
columns alpha=1/amax length 4: conditions 32464 minimum 0 zeros 331 negative 0
columns alpha=1/amin length 4: conditions 32464 minimum 0 zeros 298 negative 0
no entry of F for ... ... 01:-1,02:-1,12:0
```

At least **64,928 inequalities have already been evaluated** before that input error is reported.

Replace the relevant sentence at `paper.md`, line 477, with:

> It reports an input error, with exit status 1, if \(b=5\) is claimed or if a required line of \(F\) is deleted. Missing entries can be detected during enumeration; in this deletion control, both column-side runs finish first.

Replace the exit-status-1 description in `controls_fixed_b.py`, line 2, with:

> 1: rejected for invalid or incomplete input; the error may be detected during enumeration.

The distinction between input errors and negative inequalities is implemented correctly. **No checker change or mathematical repair is needed.**

## 4. Status and limitations — CORRECT

The status paragraph at `paper.md`, line 5, and `README.md`, lines 18 and 30–32, accurately distinguish:

- ANS-609’s source audit and blocked C++ replay;
- the reported coordinating-instance replay using the same program;
- the separately written evaluator’s limited exhaustive coverage;
- the English text and controls added after that review.

The numerical contents of the version 3 exhaustive log agree with the reviewed note’s log. Section 13, lines 469–473, correctly states that the second evaluator covers all fourteen column runs and one row run, while the remaining 269 row runs were evaluated only by the C++ checker.

The editorial transformations of the included ANS-609 copy agree with its appended editorial note, and its recorded original-report hash is correct.

## 5. Section 7 observations — CORRECT as qualified numerical evidence

`paper.md`, line 294, explicitly states:

> “Nothing in this section is a proof.”

The additions at lines 316–332 respect that qualification. Their pair lists and completed/interrupted search lists agree with the earlier observation records. Line 330 explicitly prevents floating-point failure from being treated as an exact infeasibility proof.

The exact theorem stops at \(a=105\) for \(b=7\), despite the larger numerical LP interval. None of the observations is used in the proof or checker.

These remain **numerical observations and bounded searches**. I compared their descriptions with the saved records; I did not rerun the LPs or cylinder searches.

## 6. Preservation of version 2 — CORRECT

Byte comparisons confirm that:

- The statements of Theorems 1–4 are unchanged.
- Sections 2–6, containing their proofs, are unchanged.
- Every file in `lean/` is unchanged.
- All four old certificates are unchanged.
- All five old Python programs are unchanged.

All **25 SHA-256 entries** in the version 3 README match their files. No Lean process was run during this review.

Verification scripts and logs remain in the authorized working folder, including `audit_files.py`, `audit_files.log`, `replay_comparison.log`, the three replay logs, and `missing_f_evidence.log`. No external prior-work search was performed, and no novelty claim is made.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about version 3 of [AMR-2026-050](../papers/two-length-bar-packings/paper.md) before the correction that it asks for. `NOTE_ratio6.md` is the working note in Japanese of [ANS-609](ANS-609-codex-bars-ratio6.md), which is not included. After the report the sentence on errors in the input in Section 13 and the comment in `controls_fixed_b.py` were changed as proposed, and the statements about the reviews in `paper.md` and `README.md` were brought up to date. These changes were not reviewed. The line numbers are valid for version 3 as published, but the paragraph on the status, at line 5 of `paper.md`, and lines 18, 19 and 32 of `README.md` there also contain the statements about this report. In version 4 many lines of both files have other numbers. The scripts and logs of the review are not included. The number in the title was replaced; nothing else was changed. SHA-256 of the original report: `91f5cd16dfadd3a3dfa6192c100717e6d606c1b2c7581522a1971b5a927eb7d6`.
