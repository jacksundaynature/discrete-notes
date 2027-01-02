# What the results rest on

Two files say, in a form that programs can read, what each of the 420 reports on the [site](https://jacksundaynature.github.io/) rests on.
This is a prototype (0.1): the names of the fields may change.

| File | Content |
|---|---|
| [questions.json](questions.json) | The list of reports, with the field `repo` and a summary in the field `evidence`. The reports of the other repositories of the site stand at the end |
| [evidence.json](evidence.json) | The details (about 2 MB): one entry for each theorem, names and lines of the Lean theorems, literature, dependencies, withdrawals, each with file and line |
| [evidence.schema.json](evidence.schema.json), [questions.schema.json](questions.schema.json) | The formats (JSON Schema 2020-12) |

**Read this first.** The files were made by AI systems: programs collected the entries, and AI systems read and sorted the passages. No human
has checked them. They describe the reports at the commits listed under `sources` in `evidence.json`; a later version of a report is not covered.

## Main fields of evidence.json

| Field | Content |
|---|---|
| `commit` | The commit of the repository that was read. It is the one fixed in `sources.json` of the site |
| `evidence.basis` | The kinds of evidence for the report as a whole. `stated` is the sentence "Evidence: …" of the site, word for word |
| `lean.coverage`, `lean.scope` | Whether the main theorems are in Lean in full (`main`), in part (`partial`) or not at all (`none`), and the passage that says so |
| `lean.theorems` | Names of the Lean theorems with file, line and axioms used. `files_last_changed` is the commit that last changed these Lean files |
| `lean.statements` | Which statement of the text belongs to which Lean names. `read_by` says whether a table in the report gives this or an AI system read it from the scope text |
| `claims` | One entry for each row of the evidence table of the report. `level` is the level of evidence, `label` the original words, `rechecked` whether a second check is recorded |
| `unverified_literature.premises` | Results from the literature that a proof or claim uses and whose source or proof was not checked. `text` is the original passage |
| `unverified_literature.reading_limits` | Passages such as "could not be read" or "only the abstract was read". Collected by a program; whether a proof uses the work was not sorted |
| `dependencies.uses` | How the report uses other reports: `proof`, `computation`, `lean` (Lean files), `material` (definitions, data, programs) or `context` (comparison, history) |
| `dependencies.follows` | The reports that the site lists as earlier parts. This is not a dependency |
| `dependencies.used_by` | The reports that use this one in a proof, a computation or Lean, so that the effect of a withdrawal can be seen |
| `withdrawal` | Whether a notice of withdrawal was found. `words_found` lists what words such as "withdrawn" refer to |

## Levels

| `level` | Meaning | Rows |
|---|---|---|
| `lean` | The claim of the row is in Lean | 151 |
| `lean_part` | A part of the claim is in Lean | 20 |
| `proof` | Written proof only | 534 |
| `computer_assisted` | A proof that relies on a computation | 111 |
| `computation` | The result of a computation | 163 |
| `numerical` | Numerical experiment, floating point | 28 |
| `literature` | Citation or search of the literature | 103 |
| `not_proved` | Conjecture, open, or not claimed | 26 |
| `unsorted` | Not sorted yet | 117 |

## Cautions

- `unsorted` means "not sorted yet". It never means "none". The entries for single theorems exist for 150 of the 420 reports, and unverified
  premises were sorted for 28.
- `no_notice_found` under `withdrawal` means that no notice of withdrawal was found in the text, the README or the site. It does not say that the
  report is correct.
- `level` sorts the words of the report. It is not a judgement that a proof is right. Where Lean proofs were added later, the table of a report
  can still say `proof`; such a row has `lean_statements` or `lean_names`.
- `lean_statements` joins entries with the same theorem number by a program, and may point to another part of the same theorem. See `scope`.
- Lean checked the Lean statement. That it says the same as the theorem in the text was judged by AI systems only.
- `none_mentioned` under `dependencies` means that the text and the README contain neither the number of another report nor a link to one.

`tools/make_questions.py` keeps the fields `repo` and `evidence` when it writes `questions.json` again. A report that is added later has no
`evidence` until the two files are made again.
