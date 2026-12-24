# REQ-498 — Confirmation report

**Verdict: CORRECT for the mathematical changes in release 028 and NOTE2-v2. Theorem B remains PROVED using the previously accepted Theorem A. There is a repairable GAP in the standalone reproduction package for NOTE2-v2.**

References below are to the release (Part A) and to NOTE2-v2 (Part B). This confirmation does not extend mathematical review to release Sections 7, 8, or 9.2.

## A. Release 028

| Item | Verdict | Finding |
|---|---|---|
| Review status, `paper.md:5`, `README.md:7–23` | **CORRECT** | The documents distinguish the earlier reviews from review of the present text. Sections 7, 8, and 9.2 are explicitly marked unreviewed. |
| Full-verifier report, `paper.md:272`, `README.md:17` | **CORRECT as a report of the saved author run** | The supplied log records acceptance of all 21,027 certificates and 14,357,801 representative mex checks. Its certificate hashes match both the release files and the original ANS-439 results. |
| Uniform ratios, `paper.md:266` | **CORRECT** | The separate argument is described as accepted with repairs in ANS-474, excluded from this paper, and unused by its theorems. |
| Levinstein addition, `paper.md:306` | **CORRECT disclosure** | It appears explicitly among deposits known only through catalogue titles and abstracts. This does not claim examination of its full proof. I did not independently authenticate that deposit in this round. |
| Translated programs, `README.md:50` | **CORRECT** | The comparisons below confirm that the translations preserve the executable code. |
| Reviewer-program modification, `README.md:51` | **CORRECT** | Compared with the original ANS-439 script, only the data-directory assignment changed. |
| Threshold 1393, `README.md:19`, `paper.md:228` | **CORRECT** | Fresh calculation gives \(\max((a+b)q_1+r)=1393\) over the certificates. |

**Fresh source and data checks:**

- The Python syntax trees match after masking only documentation strings: one in `certlib.py`, three in `prover.py`, and none in `batch.py`.
- For `lp.c`, the preprocessed outputs match, and independently compiled `clang -O2` object files are byte-identical.
- All five pre-change hashes printed in `README.md:57–61` match their corresponding original files.
- All eight certificate files are unchanged from the previously reviewed data. Their keys are exactly the expected **21,027 distinct classes**, all marked `PROVED`.
- All **27 entries** in the release’s `SHA256SUMS` verify; no release file other than the manifest is unlisted.
- `supplementary_checks.py` is byte-identical to the original reviewer program.

The README’s distinction between mathematical proofs, exact computer-assisted certificates, numerical comparisons, and unreviewed additions is accurate.

**Rerun limitation.** I attempted `independent_check.py --all` in a local copy. The copied directory retained its read-only permissions, and shell redirection failed with `permission denied` before the verifier started. Following the repository instruction, I stopped that execution line without changing permissions or retrying it another way. Thus, **I did not freshly execute the complete 21,027-class verifier**. The full-run figures above are verified contents of the supplied log, not a new run.

## B. NOTE2-v2

All substantive ANS-474 repairs and the threshold qualification are incorporated.

| Repair or step | Verdict | References |
|---|---|---|
| Save the final-\(q\) window | **CORRECT** | `NOTE2-v2.md:65–70`; `thmB2/provefam.py:124–144` |
| Replace sampled lattice feasibility with an exact decision | **CORRECT** | `NOTE2-v2.md:57–58`; `thmB2/param.py:91–103` |
| Supply the uniform \(Q_0\) and stabilization argument | **CORRECT** | `NOTE2-v2.md:59–63` |
| Supply the coverage extension argument | **CORRECT** | `NOTE2-v2.md:74–80`; `thmB2/coversym.py:10–22` |
| Restore the \(j\)-conditions in the \(k=2\) table | **CORRECT** | `NOTE2-v2.md:34–42` |
| Restrict \(q_G=q_P+1\) to Phase I | **CORRECT** | `NOTE2-v2.md:124` |
| Disclose abstract-only external comparison | **CORRECT** | `NOTE2-v2.md:122–125` |
| Qualify the maxima \(1,2,3,9\) | **CORRECT** | `NOTE2-v2.md:29–30` |
| Include previously missing program dependencies | **CORRECT, with the packaging GAP below** | `NOTE2-v2.md:184–189` |

### Section 1: the \(k=2\) table

The table now correctly states:

| Condition | \(\ell\) | \(p\) |
|---|---:|---:|
| \(j=0,\ s=0\) | \(0\) | \(c+a\) |
| \(j=0,\ 0<s<a/2\) | \(c+a-s\) | \(c+a\) |
| \(j=0,\ s=a/2\) | \(c+a-s\) | \(3a/2\) |
| \(j=0,\ a/2<s<a\) | \(c+a-s\) | \(3a\) |
| \(j=1\) | \(0\) | \(3a\) |
| \(j=2,\ s=0\) | \(0\) | \(3a\) |
| \(j=2,\ s>0\) | \(0\) | \(c+a\) |

These formulas agree with the accepted frozen table. A fresh implementation computing Grundy values directly from mex checked **468 instances**: \(1\le a\le12\), every \(j\) and \(s\), and \(q\in\{2,7\}\). It found no disagreement in primitive periods or preperiods; the largest checked heap was 1327.

The bibliographic equivalence with Zhang’s Proposition 3.1 was not independently revisited here.

### Section 2, items 2–4

**Item 2 — CORRECT.** For
\[
D=\operatorname{lcm}(\operatorname{den}(l_1),\operatorname{den}(l_2)),
\]
the integer width
\[
W(a)=\lfloor l_2a+m_2\rfloor-\lceil l_1a+m_1\rceil
\]
changes by \(D(l_2-l_1)\) when \(a\) increases by \(D\). On each residue progression, checking endpoints in a bounded range, or the initial value and slope in an unbounded range, decides feasibility exactly. The implementation follows this argument.

Fresh tests matched exhaustive enumeration on **3,000 bounded random regions**, and correctly handled both the first integer point at \(a=100\) in \(1\le s\le a/100\) and its empty restriction \(a\le99\).

The \(t=1/a,\ v=s/a\) transformation and endpoint separation justify uniform \(Q_0\). Beyond \(Q_0\), fixed-width intervals retain their configurations, while growing intervals already contain every residue modulo \(h\).

**Item 3 — CORRECT.** `unique_window` now retains the window found at \(q_*=Q_0+10\). Fresh checks of all **94 linear-period parts** confirmed uniqueness at \(q_*\), sufficient repetitions, and nonconstant repeated blocks. All saved windows also remained unique through \(q_*+15\), as a numerical control. Applying the same test to the old records reproduced the **23 defective saved markers**.

All 166 parts satisfy the required positive run lengths, nonnegative repetition slopes, and block-length identities on their regions. Together with the insertion argument and the already accepted finite-\(q\) checks, this repairs minimality.

**Item 4 — CORRECT.** Equal adjacent slopes make adjacency defects periodic modulo \(D\); nonnegative width slopes preserve nonempty intervals and harmless empty intervals. Fresh coverage checks reproduced:

| \(k\) | Parts | \(A_0\) | \(D\) | Single-part deletion controls rejected |
|---:|---:|---:|---:|---:|
| 2 | 8 | 3 | 2 | 8/8 |
| 4 | 24 | 5 | 6 | 24/24 |
| 6 | 50 | 8 | 12 | 50/50 |
| 8 | 84 | 10 | 60 | 84/84 |

The family records differ from those reviewed in ANS-474 only in saved markers. The 270 small-\(a\) certificates are byte-identical to the previously accepted files. Fresh metadata checks confirm their maximum \(q_1=12\); the family maxima are \(1,2,3,9\), and Theorem A’s overall maximum is 28.

A fresh \(k=2\) replay reproduced all eight parts and 371 symbolic checks, with byte-identical output. Its `nice` invocation reported `setpriority: Operation not permitted`, although the replay itself continued and completed. I did not launch the larger family replays afterward. Their complete replay totals remain supported by the earlier review and supplied logs.

### Remaining packaging GAP

`NOTE2-v2.md:182` says:

> “thmB2/, this alone runs”

But `thmB2/run_checks.sh:4` reads `fam_k$k.jsonl` from a neighbouring folder, which is absent. Line 189 discloses the dependency, but does not supply it.

Also, `NOTE2-v2.md:18,188` points to four `fam_table_k*.txt` files in the parent folder; none is present in the submitted folder.

**Repair:** make replay read the bundled `fam_k*.jsonl` files, or include the baseline files at the documented path. Include the four tables, or document their regeneration with `table.py`.

These are reproduction and packaging defects. They do not invalidate the certificates or Theorem B. No new mathematical **WRONG** finding arose in this confirmation.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* Part A of the report is about [AMR-2026-028](../papers/subtraction-games-three-moves/paper.md) before its last changes; its line numbers refer to that version. After the report only the sentences about it in the status paragraph and the README, and the list of hashes, were changed in version 1. Version 2 corrects the statements about the literature and changes no theorem, proof, program or data. Theorem A of the report is Theorem 3 of the paper. Part B is about a separate note (`NOTE2-v2.md`, the revised form of the note reviewed in ANS-474), which is not included and not used in the paper. Its results are part of Theorem 4 of [AMR-2026-035](../papers/subtraction-games-a-ka-c/paper.md). Names of internal folders and files and links to files on the reviewer's machine were removed or replaced; nothing else was changed. SHA-256 of the original report: `3bb9f311191e92c6b724ace4a3300b38dca38ac1cee9f02891e3150a512e534e`.
