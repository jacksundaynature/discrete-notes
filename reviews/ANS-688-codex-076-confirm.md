**ANS-688 — Confirmation review of AMR-2026-076**

**Overall verdict: ADEQUATE. All requested corrections are applied. Every least period reported in the specified computation is now calculated and certified. No remaining mathematical gap was found in the changes reviewed.**

All paper line references below refer to `paper.md`.

| Requested item | Verdict |
|---|---|
| 1. Unrestricted fallback in `types.c` | **ADEQUATE**; certification and minimality **PROVED** |
| 2. Added argument in Lemma 4.3(b) | **PROVED** |
| 3. Final-state recognition and \(S\le S_0\) check | **PROVED / ADEQUATE** |
| 4. Other corrections listed in Section 8 | **ADEQUATE** |
| 5. Completion of ANS-687 corrections and review-status wording | **ADEQUATE** |

This was a non-blind confirmation review. I compared the two frozen versions, read ANS-687 and the internal check, and wrote independent computations from (R). I did not conduct a new review of every unchanged proof or citation.

I verified all **19 entries** in the manifest. The hashes are:

```text
SHA256SUMS:
b5355da1f455ad21c1114fd77f523c75173efe6e6972e4a588726c88524045cc

paper.md:
5d9394bee115c02c344ae867c6e73416964565ff27661da33a5b300861ed7bb6
```

**1. `types.c` — ADEQUATE**

**References:** `types.c`, lines 17–32 and 38–48; paper, line 428.

The previous unsupported inference from an unsuccessful divisor search has been removed. A failed `sums()` call now invokes `any()`, and a failed unrestricted search increments `unres` and produces exit status 1.

The unrestricted certificate is valid. For the terminal word \(u\) of length \(m=N/2\), the prefix-function calculation gives its smallest finite-word period
\[
P=m-f[m-1].
\]
The acceptance condition \(m-P\ge c\) supplies at least \(c\) consecutive agreements with shift \(P\). Since (R) depends only on the preceding \(c\) values, these agreements propagate indefinitely.

This also establishes **minimality**, not merely an eventual period. The word \(u\) is \(P\)-periodic and agrees with its infinite periodic continuation. Any eventual period \(q\) of that continuation is already a period of \(u\): translate positions sufficiently far right by multiples of \(P\), apply eventual \(q\)-periodicity, and translate back. Thus \(q<P\) would contradict the smallest finite-word period returned by the prefix function.

The successful `sums()` branch also remains valid: the least eventual period divides any certified period, so it belongs to the searched divisor list and cannot be smaller than the smallest accepted divisor.

**Numerical reproduction:** I reran the complete supplied suite. It exited 0, and **all 11 logs match the frozen logs byte for byte**.

| \(a+b\) | Pairs | Games | Unrestricted fallbacks | Largest fallback period | Unresolved |
|---|---:|---:|---:|---:|---:|
| 3–30 | 210 | 114,135 | 105 | 378 | 0 |
| 31–45 | 274 | 442,718 | 158 | 910 | 0 |
| 46–60 | 386 | 1,168,792 | 226 | 1,615 | 0 |
| **Total** | **870** | **1,725,645** | **489** | **1,615** | **0** |

Every fallback case has \(c=a+b\), and its certified least period divides none of the three sums. Reference-type discrepancies and violations of the tested bounds in Theorems 1 and 2 are all zero.

For an independent check, `independent_additive.py` detects the exact cycle of the deterministic state consisting of the preceding \(c\) output bits. This uses neither the supplied prefix-function search nor the three-sum candidate restriction. It agrees with the submitted routine for **all 870 additive games** with \(a+b\le60\), including all 489 fallback cases. In particular,
\[
p(2,5,7)=22.
\]

**2. Lemma 4.3(b) — PROVED**

**Reference:** paper, line 246.

The added sentence closes the missing step:

> “two neighbouring kinks \(x,x\oplus1\) have the signs \(+1\) and \(-1\), in this order.”

The surviving signs alternate and remain unchanged. Pair each positive kink with the next negative kink. A boundary between different pairs has signs \((-,+)\), so that boundary cannot become a pair of neighbouring kinks. Consequently a kink cannot disappear with a member of another pair.

Each original pair therefore survives together until its odd separation \(m\) reaches 1, decreasing by 2 per lap, and then disappears together. Its disappearance takes at most
\[
\frac{m-1}{2}+1\le\frac L2
\]
laps, as claimed.

**Independent numerical check:** Direct simulations from (R), for all **1,614 primitive triples** with \(\gcd(a,b)>1\) and \(a+b\le36\), found **222 neighbouring kink pairs** through laps \(0,\ldots,\lfloor h/2\rfloor+6\). Every pair had the required ordered signs \((+,-)\).

**3. Final-state recognition and \(S\le S_0\) — PROVED / ADEQUATE**

**References:** paper, lines 429 and 433; `check_schedule.py`, lines 81–84; `kinks.cpp`, lines 46–48.

The added persistence argument is sufficient. Equality of kink counts across a translated row transition implies that no kink disappears, hence all kinks are isolated. With isolated kinks and odd successive kink gaps, translation by \(r\pm a\) forces the corresponding common kink sign: an opposite-sign image would require another kink two neighbour steps away, which is impossible.

Translation preserves overlap status. Rule (K1), together with the positive sign of surviving overlaps, therefore preserves the signs in the next lap and repeats the row translation. Isolated kinks exclude three consecutive absent neighbour positions, so there are no c-points. Formula (1) then propagates the translated switching times. The kinkless alternating case and the fixed case (H) persist directly by (F1)–(F2).

Thus the observed transition is sufficient to recognize the final regime.

The new spread check tests exactly
\[
2S\le2(b-1)+(2h-3)(b-a)=2S_0.
\]
It uses the actual switching times of the non-c-points indexed by `E[t]`, in the intended common-divisor cases.

**Numerical reproduction:** The new assertion passes in **27,707 laps**. My independent direct-rule checker reproduces that count and obtains
\[
\max\frac{S}{S_0}=\frac{128}{577}\approx0.2218371<0.23,
\]
confirming the revised description.

**4. Other changes — ADEQUATE**

| Correction | Location | Assessment |
|---|---|---|
| Define \(\Delta\) only for \(\kappa>0\) | Paper, lines 38 and 308–311 | Correct; the kinkless case explicitly does not use it. |
| Retain \(c\ge N_1\) in Theorem 6’s period conclusion | Line 48 | Correct and unambiguous. |
| Identify the abstract’s \(a+b\le120\) statement as computational | Line 9 | Correct; the general inequality remains explicitly open. |
| Credit the multiple-orbit argument to ANS-684 | Lines 50, 396, 459 and 461 | Correctly identifies the contribution and Steps 1–2. |
| Add \(a\ge3\) to [ZEN] | Line 444 | Applied; the text also distinguishes reading the record from reading the note. |
| Return failure status for failed checks | Programs listed below | Applied. |

For exit-status handling:

- `types.c:48` rejects unresolved games, invalid reference classifications, and violations of Theorems 1 or 2.
- `kinks.cpp:87` now includes both `DLAM` and `FN`. I separately injected each counter into an empty-enumeration harness; both returned **1**.
- `table.py` and `zhang.py` now explicitly exit 1 on failed checks.
- `check_schedule.py` retains assertion failures, and `run_all.sh:9` propagates nonzero status.

The conjectural last-exception bound remains a printed observation, as Section 8 explains.

The `table.py` coverage description and Zhang version reference recommended in ANS-687 are also corrected. The strengthened inequality at paper line 420,
\[
\Delta\le\Pi\le\Lambda-(\mu-M)\le\Lambda,
\]
follows directly from the preceding displayed identity and \(M\le\mu\).

The [ZEN] assessment here concerns the requested wording correction; this round does not independently authenticate that external record.

**5. ANS-687 corrections and status line — ADEQUATE**

**References:** paper, lines 5 and 449–470; README, line 9.

All requested corrections are present: the \(\Delta\) definition, unrestricted period certification, failure returns, coverage wording, Zhang version identification, and replacement of the report-number placeholder by **AMR-2026-076**.

The status line accurately identifies **the version before the Section 8 corrections** as the version reviewed in ANS-687. It lists the mathematical results found proved and records that corrections were requested. Section 8 correctly distinguishes earlier-note reviews, the English-text review, and the contributed multiple-orbit proof. It does not claim that this corrected snapshot had already received confirmation review.

The unrestricted conjecture remains unproved. The finite computational results confirmed above do not change that status.

**Execution record.** An initial launcher failed to create output under the read-only copied snapshot; its default setting also placed temporary build artifacts outside the requested working folder. The successful rerun explicitly placed both temporary builds and outputs inside the working folder. No snapshot permissions or submitted files were changed. At most two computational jobs ran concurrently; their storage requirements were below 4 GB per job. No Lean process ran.

Final verification: **2026-12-25 21:23:35 JST**.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* After this report only the statements about the reviews in `paper.md` and `README.md` of [AMR-2026-076](../papers/subtraction-games-large-third-move-bound/paper.md) were changed; so the two hashes above are not those of the published files. "The internal check" is a check of the text by another instance of Claude, which is not published. The programs of the reviewer are not included. In this copy the request number in the title is replaced and the name of an internal folder is removed. SHA-256 of the original report: `e8781d01cfd9f163f4227484c2c80de0d042614a0b234665e5c2616c3cd49847`.
