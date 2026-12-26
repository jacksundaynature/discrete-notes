# Confirmation review of the English text of AMR-2026-079

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the English text of [AMR-2026-079](../papers/exact-range-fault-tolerant-locating-dominating/paper.md) before its last corrections; the line numbers refer to that text. The three corrections were made and not reviewed again. The programs and result files of the reviewer are not included. In this copy the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `3f6406e0894ffb411f0f3184da9d43254cff78d901227bf334ee0cba87d24078`.

**Verdict:** The replacement ERR:LD argument for \(d=4,\ldots,8\) and the merged Lemma 5 are **PROVED**, with the stated finite computations. `graphs.py` and the actual negative controls are **ADEQUATE**. Three corrections are needed: propagation of failed controls in standalone `det.py`, a theorem reference, and an unsupported assertion about optimality.

The unmodified `run_checks.sh` returned **0**, printed **`ALL CHECKS PASSED`**, and reproduced the frozen output byte-for-byte.

| Requested item | Verdict |
|---|---|
| ERR:LD for \(4\le d\le8\), using `finite.py` and Lemma 11 | **PROVED**, computer-assisted; the extension is complete |
| Lemma 5 | **PROVED** |
| `graphs.py` | **ADEQUATE** |
| New controls of `det.py` | Actual controls **ADEQUATE**; standalone failure propagation **NEEDS FIX** |
| English, scope and attribution | **ADEQUATE**, apart from the corrections below |
| Full reproduction | **ADEQUATE** |

Line references are to the frozen `paper.md`, or to the explicitly named program.

**Scope and independence.** This is a confirmation audit of the changes since ANS-696, ANS-699 and ANS-700. I read the manuscript before completing my derivations, so this was not a blind derive-before-reading review. My additional validators implement the system conditions, graph completion and vertex-pair definitions independently, while reusing submitted witness generators. I did not repeat the original-paper or priority searches from the earlier reviews.

## 1. ERR:LD for \(d=4,\ldots,8\) — PROVED

**Lemma 11, line 170; Proposition 16, lines 209–211; `finite.py:5–13`.**

The finite interval and disjoint-union argument cover every required \(s\) and \(\delta\).

For fixed \(d\), the base interval is
\[
2d-1\le s\le4d-1.
\]
For \(d\le13\), `finite.py` searches every
\[
0\le\delta\le d,\qquad
\delta\equiv(d-2)s\pmod3.
\]
It does not restrict the small degrees to the least slack.

The new \(d=4,\ldots,8\) part contains:

| \(d\) | Base interval for \(s\) | Systems independently checked |
|---:|---:|---:|
| 4 | 7–15 | 15 |
| 5 | 9–19 | 22 |
| 6 | 11–23 | 30 |
| 7 | 13–27 | 40 |
| 8 | 15–31 | 51 |
| **Total** | | **158** |

All 158 regenerated witnesses passed my independent checks of the three system conditions. Of these, **127** have \(nd\) even. For all 127, I constructed the outside edges and checked regularity and the complete ERR:LD definition on the resulting graph.

For the infinite extension, choose the multiple of three
\[
s_1\in\{2d-1,2d,2d+1\}.
\]
The verified base interval supplies a \((d-2,0)\)-system on \(s_1\) points. If \(s\ge4d\), then
\[
2d-1\le s-s_1<s,
\]
and, because \(3\mid s_1\),
\[
(d-2)(s-s_1)\equiv(d-2)s\equiv\delta\pmod3.
\]
Strong induction therefore supplies a \((d-2,\delta)\)-system on \(s-s_1\) points. Lemma 11 supplies the required system on \(s\) points.

Lemma 11 preserves all conditions: degrees and four-trace counts add; traces from different components are disjoint; and every detector neighbourhood remains inside its original component.

Lemma 9 then supplies the regular graph. For \(d\ge5\), its outside-degree argument applies. For \(d=4\), the outside degrees are zero or one, and their sum is even, so a matching completes the graph.

Thus the small-degree **construction** no longer needs the earlier long computation or the large-order existence theorem of AMR-2026-072. The inherited definition and lower-bound role of \(F\) remain separate dependencies.

The resulting small-degree thresholds remain
\[
n_0(4)=11,\quad n_0(5)=18,\quad n_0(6)=24,\quad
n_0(7)=34,\quad n_0(8)=43.
\]

## 2. Lemma 5 — PROVED

**Lines 79–81.**

Use the fixed original family \(\mathcal T\) as the candidate pool. At step \(i\), exclude:

- at most \(k\) triples containing \(w_i\);
- at most \(c\) triples forbidden for \(w_i\);
- at most six triples for each present four-set.

The last bound follows because a four-set has six pairs, and each pair belongs to at most one original triple. There are at most
\[
|\mathcal A|+i-1\le|\mathcal A|+X-1
\]
present four-sets. The stated strict inequality therefore leaves a candidate.

Every previously used original triple lies inside its enlarged four-set, so it is among the excluded candidates. No separate subtraction for used triples is needed.

For a selected triple \(T_i\):

- it meets every present four-set in at most one point, so adding \(w_i\) gives intersection at most two;
- it meets every different original triple in at most one point, so adding \(w_i\) again gives intersection at most two;
- unchanged triples retain pair uniqueness.

Repetitions among the \(w_i\) cause no difficulty. The case \(X=0\) is immediate.

The merged statement therefore proves exactly the intersection properties used later.

### Applications

The applications in Sections 4, 5 and 7 are compatible with this statement.

In Lemma 10, lines 166–168, set
\[
X=\delta-\delta_0,\qquad |\mathcal A|=\delta_0,\qquad k=d-2.
\]
For a prescribed added point \(w\), a newly contained set
\[
B_u\cup\{u\}
\]
must contain \(w\). There are three possibilities for \(u\), and each specifies a pair in the candidate triple. Hence \(c=3\).

The exclusion bound is
\[
(d-2)+6(\delta-1)+3\le7d-5.
\]
After the deletions, the candidate triple count is at least
\[
\frac{2d^2-6d+2}{3}-2.
\]
Its excess over \(7d-5\) is
\[
\frac{2d^2-27d+11}{3}>0\qquad(d\ge14).
\]
The restriction \(\delta_0\le2\) is sufficient and explicit.

In Section 7, applying Lemma 5 only to the long triples is valid. A long triple initially meets a short triple in at most one point, so its enlargement meets that short triple in at most two points. The additional argument at line 270 supplies the required compatibility with the short triples.

## 3. Programs and controls

### `graphs.py` — ADEQUATE

**`graphs.py:6–40, 45–64`; paper lines 279 and 288.**

The Havel–Hakimi implementation correctly constructs a simple graph with the requested outside degrees or reports failure. The subsequent checks verify:

- the vertex count and detector count;
- absence of loops and symmetry of adjacency;
- degree \(d\) at every vertex;
- domination and every defining vertex-pair condition.

The DET:LD mixed-pair condition is checked in the required orientation. The ERR:LD expression agrees with the definition in line 16.

The suite verified the three table graphs, **192** further DET:LD graphs, and **159** ERR:LD graphs. My independent graph construction and definition checker also verified all **354** completed graphs, including rejection after removing the designated detector.

The detector-removal control is a useful negative check, although it does not isolate individual clauses of the definition.

### Actual `det.py` controls — ADEQUATE

**`det.py:128–138`; paper line 293.**

I reproduced the first exchange accepted by the control for each of the **22** invoked degrees:
\[
d=4,\ldots,24,\quad36.
\]

In every case:

- trace sizes were preserved;
- detector incidence degrees were preserved;
- two three-traces shared at least two points after the exchange;
- the definition checker rejected the result.

Thus the description of the actual submitted controls as creating a repeated pair is supported. At \(d=20\), the damaged input additionally violates a mixed detector–trace condition.

### Standalone control failure propagation — NEEDS FIX

**`det.py:149–151`; paper line 295.**

The control result is printed but is not included in `fail`. Consequently, this claim is too strong:

> “every program that tests something now returns a status different from 0 if a test fails”

I confirmed this by fault injection, replacing `control` at runtime with a function returning `False`, without changing any submitted file. The driver produced:
```text
d 6 n 27 - 39 s 11 - 15 cases 13 bad [] 0 control rejected False
exit status: 0
```

The repair is to evaluate the control once, print that value, and include its negation in `fail`, for example:
```python
rejected = control(d, L + 20 + (L + 20) * d % 2)
# Print rejected in the existing report.
fail |= not rejected
```

The full runner checks the expected `control rejected True` output and would detect this reported failure. The successful submitted computation is unaffected, but the standalone driver and the sentence at line 295 need correction.

## 4. English and attribution

### Wrong theorem reference — NEEDS FIX

**Line 54:**

> “Theorem 3 uses Theorem 13 and 111 blocks found by computer.”

Section 7 uses **Theorem 14**, Simpson’s Langford-sequence theorem. Replace “Theorem 13” with “Theorem 14.” The corresponding README table already identifies Simpson correctly.

### Unsupported optimality assertion — NEEDS FIX

**Line 309:**

> “The constants 49 and 55 are not optimal”

The manuscript proves sufficient constants but gives no strict improvement establishing their nonoptimality. This sentence should say, for example:

> “The constants 49 and 55 are not claimed to be optimal.”

This is a qualification issue, not a counterexample to Theorem 3.

### Review scope, computations and provenance — ADEQUATE

**Lines 5, 278–303 and 315–319; README lines 11–18.**

The accounts of ANS-696, ANS-699 and ANS-700 agree with those review documents. In particular:

- the corrected slack residues and construction details credited to ANS-696 are present;
- the block counts and enlargement bounds credited to ANS-699 are reflected in Section 7;
- the original-statement comparison for Theorem 13 and the \(79/26\) composition distinction credited to ANS-700 are accurately described;
- the old and replacement small-degree computations are distinguished;
- the limitation of the IC tests to the implemented Langford residue class is disclosed;
- the 26 odd-\(nd\) composition examples are correctly described as incidence tests;
- the extra three ERR:IC block certificates are explicitly identified as unnecessary.

The README’s statement that the earlier exact-threshold conjecture was wrong at \(d=9\) is justified by the explicit threshold formula conjectured in the earlier note. The weaker assertion of attainment above \(M\) remains true.

The qualifications about AI review, absence of formalization, and lack of a novelty claim are appropriate. I did not independently audit the historical searches reported in Section 9.

## 5. Reproduction record — ADEQUATE

All **22** manifest entries matched before execution and still matched afterwards. The SHA-256 of `SHA256SUMS` is:
```text
6fe4fd523f415f93ace9f834d230a48bcd5f7d4e3cb3619ade74130dee818e82
```

The unmodified runner was executed from the copy in the designated working folder. Computational jobs were sequential, and no `nice` was used.

| Measurement | Result |
|---|---|
| Start, read using `TZ=Asia/Tokyo date` | 2026-12-26 09:42:40 JST |
| Finish, read using the same command | 2026-12-26 09:53:25 JST |
| Elapsed time | 644.81 seconds |
| Runner exit status | **0** |
| Final marker | **`ALL CHECKS PASSED`** |
| Comparison with frozen output | **Byte-identical** |
| Peak child RSS reported by `getrusage` | 111,542,272 bytes, approximately **0.112 GB**, below 4 GB |

The reproduced scope includes:

| Component | Result |
|---|---|
| `det.py` | 4,490 cases; 4,489 successful constructions and the expected \(d=4,n=13\) construction exception |
| `graphs.py` | Three table graphs, 192 further DET:LD graphs, 159 ERR:LD graphs |
| `finite.py` | **2,109 systems**, no missing cases |
| `cover.py` | 117 stored systems and the stated parameter range |
| `compose.py` | 105 incidence constructions; 79 admissible outside-degree checks |
| `errcyc.py` | 309 cases |
| `verify_blocks.py` | 111 certificates and 111 rejected controls |
| `ic.py` | 480 constructions and eight rejected controls |
| `controls.py` | Five rejected damaged inputs |
| `d9.py` | The \(d=9,n=52\) witness passed |

Additional review artifacts are `independent_audit.py`, `independent_audit.log`, `small_systems.jsonl`, `control_diagnostics.json`, `forced_control_failure.log`, `submitted_run.log`, `run_metrics.json` and `integrity.log`. The submitted source files were not changed.
