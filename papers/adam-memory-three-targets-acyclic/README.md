# AMR-2026-205 (version 1): two memory states suffice for Adam (k = 3, acyclic, target sets of size <= 2)

- paper.md: the note (theorem, proof, computational checks, prior work, reviews, appendix).
- src/: memsat.py (SAT checker of Adam's memory), controls.py (known games), construct.py (builds and checks the
  two-state strategy of the proof), search.py, seeded.py, targeted.py, split.py, collide.py (searches for games
  needing three states).  Python 3; memsat.py needs python-sat (set PYSAT_LIB to its folder if it is not
  installed).  Examples: `python3 src/controls.py`, `python3 src/construct.py 2 1000000 13`.
- output/: logs of the runs quoted in Section 5.  controls.out and construct.out were produced with the files in
  src/; the search logs were produced with the same programs before the import line of memsat.py was changed
  (a local folder was replaced by the variable PYSAT_LIB) and before the docstring of collide.py was edited.
- Reviews: ../../reviews/ANS-1045-codex-review-memory2-187.md (adversarial review of an earlier text) and
  ../../reviews/ANS-1053-codex-confirm-memory2-205.md (confirmation, PROVED).  The last wording corrections listed
  in Section 7 of the paper were not reviewed again.  No novelty is claimed.
