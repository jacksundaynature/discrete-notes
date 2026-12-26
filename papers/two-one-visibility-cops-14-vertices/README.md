# AMR-2026-179: status and reproduction

*The smallest connected graph that two 1-visibility cops cannot clean has 14 vertices* ([paper.md](paper.md)). Version 1. Written by AI systems. Not peer reviewed. No human has checked it. No novelty claimed.

- `paper.md`: the report.
- `programs/`: `solve.h` (search for one or two cops), `canon.h` and `gen.cpp` (graphs of maximum degree at most 4),
  `lemma.cpp` (vertices of degree 5 and 6), `one.cpp` (one cop), `controls.cpp`, `rnd.cpp` and `check.py` (checks).
  For 13 vertices: `lemma13.cpp`, `genaug.cpp`, `run_d4.sh`, `run_d5.sh`, `rnd13.cpp`.
- `logs/`: outputs of the runs. The times printed there are those of one laptop.
- Reviews of two earlier drafts by OpenAI Codex: [ANS-1016](../../reviews/ANS-1016-codex-review-cops1vis-179.md) and [ANS-1043](../../reviews/ANS-1043-codex-review-cops1vis-179v2.md). The corrections made after the second one were not reviewed again.

Check the files with `shasum -a 256 -c SHA256SUMS`.

## Repeating the runs

At most 12 vertices: in a writable copy of this folder, `cd programs && sh run.sh` (this overwrites the files in `logs/`).

13 vertices (several CPU hours). Use a fresh, writable run directory, so that no checkpoint of an earlier run is read:

```sh
mkdir run13 && cp programs/* run13/ && cd run13
c++ -O3 -std=c++17 -o genaug genaug.cpp
c++ -O3 -std=c++17 -o lemma13 lemma13.cpp
c++ -O3 -std=c++17 -o rnd13 rnd13.cpp
mkdir d4                      # run_d4.sh writes into d4/ and does not create it
./genaug list 12 g12.bin      # the 6,800,637 parents
sh run_d4.sh                  # maximum degree at most 4, 200 parts in d4/part.*.log
sh run_d5.sh                  # maximum degree 5; records in lemma-13-5.*.ckpt
./lemma13 13 6                # record in lemma-13-6.0.ckpt
./lemma13 13 7                # record in lemma-13-7.0.ckpt
./rnd13 c                     # random sample
```

**Before counting the run as complete**, run this in `run13/`. The records of `lemma13` are one line per graph `H` in the
`.ckpt` files; the script adds them up, checks that all 200 summaries for maximum degree at most 4 are there with no
uncleanable graph, and that every expected index of `H` is there with `keptFail=0`.

```sh
python3 - <<'PY'
import glob, re
parts, graphs = set(), 0
for f in glob.glob('d4/part.*.log'):
    m = re.search(r'^DONE n=13 part=(\d+)/200 parents=\d+ graphs=(\d+) uncleanable=0 ', open(f).read(), re.M)
    assert m, f
    parts.add(int(m[1])); graphs += int(m[2])
assert parts == set(range(200)) and graphs == 68531618, (len(parts), graphs)
expected = {5: """25 63 90 96 97 152 191 224 239 268 276 277 279 286 308 337 340 384 405 407 439 465 474 477 478
    479 501 507 527 530 532 536 544 545 546 549 552 580 582 617 636 641 646 665 668 669 675 676 725 898 908 909
    964 965 981 1006 1008 1013 1020 1022 1040""", 6: "25 63 90 96 97 152", 7: "25"}
for d, text in expected.items():
    rec = {}
    for f in glob.glob('lemma-13-%d.*.ckpt' % d):
        for line in open(f):
            m = re.match(r'H=(\d+) leaves=(\d+) fixedFail=(\d+) keptFail=(\d+) time=\d+$', line.strip())
            assert m, (f, line)
            assert int(m[4]) == 0, line
            rec[int(m[1])] = (int(m[2]), int(m[3]))
    assert set(rec) == {int(x) for x in text.split()}, (d, len(rec))
    print('max degree', d, 'graphs H', len(rec), 'leaves', sum(a for a, b in rec.values()),
          'fixedFail', sum(b for a, b in rec.values()), 'keptFail 0')
print('max degree <= 4: graphs', graphs, 'uncleanable 0')
PY
```

It should print the three rows of the table in Section 4 of the report and the count 68531618. The supplied
`logs/n13-maxdeg4.log` holds the 200 summaries; `logs/n13-maxdeg5.log` holds the 61 records and then the summaries of the
12 parts.

**Restarting an interrupted run.** `run_d4.sh` skips the parts whose log has a `DONE` line and redoes the others.
`lemma13` skips the graphs `H` already recorded in its `.ckpt` file; its closing `DONE` line counts only the work of that
invocation, so after a restart it can report little or nothing, and `run_d5.sh` overwrites `d5.*.log`. Use the `.ckpt`
records for totals. A record written by another run is trusted as it stands, so a full reproduction has to start in a
fresh directory. `run_d4.sh` and `run_d5.sh` write `d4.done` and `d5.done` even if a command failed; rely on the script
above, not on these files.
