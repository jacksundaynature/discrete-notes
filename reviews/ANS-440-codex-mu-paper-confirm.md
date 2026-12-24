**REQ-440 confirmation report**

**Verdict: CORRECT mathematically; two small wording/provenance edits recommended below.** No remaining gap was found in the revised proofs or certificates.

Reviewed frozen `PAPER.md`, SHA-256:
`579ea416bcda1ba35f7cef12f131cbb0bc24aeb79e9bf5adb27acf0cb74fe88c`.

| Requested item | Verdict |
|---|---|
| Rewritten Lemma B, lines 138–142 | **CORRECT** |
| Condensed Lemma C, lines 144–164 | **CORRECT** |
| Section 5.1, (F1)–(F3), lines 115–128 | **CORRECT; matches the checker** |
| `CONTROL_NOTE.md` explanation and replacement control | **CORRECT; independently reproduced** |
| Verification attribution and novelty wording | **Acceptable overall; clarify the two passages below** |

**1. Lemmas B and C**

**Proved — Lemma B.** Lines 140–142 now explicitly append a whole number of \(v_1\)-blocks after a first exit. Thus \(S(uv_1^j)=S(u)\), while (F1) and (F2) give the strict bound. In the no-exit case, primitivity fixes the phase modulo seven, so \(S(u)=a_r<s^*\). Together with \(a_r\to s^*\), this proves both the supremum and its nonattainment.

**Proved — Lemma C.** The compressed proof retains all essential parts of the repair:

- Formula (5), lines 147–148, has the correct factor \(1/(1-t)\). It also handles the empty word.
- The Perron amplitude is correctly \(S(u)E(u')\).
- The denominator \((1-t)^7\) supplies strictly positive drift and variance; the stated variance lower bound is valid.
- The off-axis estimate excludes additional dominant Fourier points.
- The \(L^1\) argument establishes (6) uniformly in the coefficient index \(m\).
- The two positive-real evaluations control \(r<am\) and \(r>bm\). Inside that interval, uniformity justifies maximization and gives
  \[
  \kappa=\sqrt{\frac{\nu}{2\pi\sigma^2}}.
  \]

No further mathematical expansion is required for this confirmation.

**2. Matching (F1)–(F3) to the checker**

I inspected `conj55/verify55.py` and reran its verification function on the frozen certificate; it completed successfully.

| Fact | Implementation | Confirmed result |
|---|---|---|
| (F1) | `verify55.py`, lines 79–90 | 31 functionals, 14 exact cycle steps, 48 contracting steps |
| (F2) | Lines 91–126 | 196 inequalities, including rigorous bounds for both infinite tails |
| (F3) | Lines 127–152 | Direct positivity at \(r=0\); invariant positive cone from \(r=1\) |

The exact largest coefficient sum is
\[
\frac{1099292869017}{1099511627776}<0.99981.
\]
The certified relative first-exit margin exceeds \(0.002065\), hence exceeds the paper’s \(0.002\).

These are **computer-assisted proofs**, rather than finite sampling of the infinite claims. In particular, the Perron-vector bounds cover all remaining tail indices, and cone invariance covers every \(r\ge1\).

The two supplied copies of `cert55.json` are byte-identical. The copied Codex checkers also match their REQ-418 originals, with only the stated input-path changes where applicable.

**3. The halved-vertex control**

**Proved explanation:** `CONTROL_NOTE.md`, lines 7–16, and `PAPER.md`, lines 204–205, are correct. Vertex 5 has no positive coefficient in any right-hand combination. Decreasing its coordinate therefore leaves every right-hand side unchanged and can only decrease its own left-hand sides. The strictly positive auxiliary vertex is unaffected. The changed input remains a valid certificate.

**Exact finite computation:** I independently rebuilt the integer inequalities from definition (1), without importing either supplied checker.

| Period | Vertices unused on every RHS | Halve vertex 5’s first nonzero coordinate | Largest-coefficient vertex | Halve that entire vertex |
|---:|---:|---|---:|---|
| 19 | 40/99 | Accepted | 50 | Rejected |
| 24 | 131/285 | Accepted | 250 | Rejected |
| 28 | 164/494 | Accepted | 203 | Rejected |
| 32 | 700/1541 | Accepted | 1496 | Rejected |

The rejection witnesses, with zero-based indices `(source vertex, letter, coordinate)`, were respectively:
`(42,0,2)`, `(115,1,0)`, `(72,0,0)`, and `(843,1,0)`.

Thus the replacement control genuinely invalidates each of these four certificates. This is a verified statement about these inputs, not a general assertion that halving a used vertex must invalidate every certificate.

**4. Required checker execution**

I ran the frozen `check.py` **once**, with `--controls` and all `certs/*.json`, serially.

- All **17 certificates** were accepted.
- All **26 damaged controls** were rejected.
- Exit status: **0**.
- Final output: **`ALL OK`**.

Current-run evidence is in the working folder of the reviewer:

- `check440.log`
- `verify55440.log`
- `confirm_controls.py`
- `controls440.log`

The earlier independent period-32 and counterexample checkers were inspected and compared with their originals, but were not rerun in this confirmation.

**5. Exact editorial changes**

**A. Lines 110–111:** “each further copy … gains a little more” asserts monotonicity, whereas the proof establishes convergence from below and improvement by some finite prefix. Replace that paragraph with:

> The idea is that every fixed prefix can be replaced by another finite prefix with a larger leading constant. The prefixes \(0v_0^r\) have constants \(a_r\) tending to \(s^*\) from below, while every finite prefix \(u\) satisfies \(S(u)<s^*\), as proved in Lemma B.

This changes no theorem or proof.

**B. Section 5.4, lines 180–188:** To make the requested verification attribution explicit, append:

> These are Claude’s finite numerical observations. Codex independently checked the deficit enclosures for \(r=0,1\) in its second review, but has not independently checked the table or the displayed deficits for \(r=2,3\). The suggested family of maximizers and the explanation of the experimental behavior remain heuristic.

Sections 6 and 9 otherwise distinguish certificate generation, independent implementation, earlier reviews, and the later condensation appropriately.

The novelty wording at lines 3 and 219–226 is appropriately limited to **“not found”** within the described searches. I did not repeat external searches in this confirmation and certify no novelty claim.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about the text of [AMR-2026-021](../papers/most-frequent-subsequences/paper.md) before its last changes, which are listed at the end of Section 9 of the paper; its line numbers refer to that version. Both changes of Section 5 of the report are made, the first in slightly different words. `CONTROL_NOTE.md` and the files listed as evidence are not included. In the row for m = 200 of the table in Section 5.4 the reviewed version had wrong values; they were corrected after the report, which had not checked that table. Names of internal folders and files and links to files on the reviewer's machine were removed or replaced; nothing else was changed. SHA-256 of the original report: `182b0ca2bf994b8cac97c1583c3299f92b61cfd01b0c760a99885e13e8977b72`.
