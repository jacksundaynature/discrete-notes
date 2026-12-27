# AMR-2026-234

[Eight stacks on the 10 by 22 hexagonal parallelogram](paper.md), version 1, 2026-12-27. An explicit eight-stack play and a computer-assisted exclusion of seven settle the width-ten question in Chapter 9, item 8 of [Hervé Hocquard's paper](https://arxiv.org/pdf/2612.32412v3#page=129). See the status and scope in the report.

Run `./run_checks.sh` in this directory. It checks SHA256SUMS, replays the construction, supplies 15 exact local tests, runs the entire seven-stack search sequentially and compares all three logs with `output/`. A nonzero exit or a difference is a failed check. Temporary build files are created here and removed on exit.

Use a POSIX shell, Python 3 with assertions enabled, `shasum`, `diff`, `mktemp` and a C++17 compiler with the Clang or GCC bit-count builtins. Set `CXX` to select the compiler. No network access or external data are needed.

- `programs/replay.py` simulates the moves. The argument `controls` writes test cases, one per line, giving the two endpoints, size, expected acceptance bit and cell numbers.
- `programs/exclude.cpp` with argument `controls` reads those cases on standard input. With no argument it runs both exclusions, first with a single centre allowed at the prescribed representative, then with seven edges. It exits with status 1 if a candidate survives.
- `output/replay.txt`, `output/controls.txt` and `output/search.txt` are the expected results. The intermediate counters are defined in §5 of the report.
