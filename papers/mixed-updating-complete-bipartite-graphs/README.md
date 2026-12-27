# AMR-2026-222

[When mixed updating favors cooperation on complete bipartite graphs](paper.md), version 1, 2026-12-27.

For a uniform single cooperator on $`K_{m,n}`$, $`m\le n`$, some strict mixture favors cooperation to first order for some donation game exactly when $`n/m>3+2\sqrt2`$. The paper also gives a vertex-by-vertex benefit-blindness test for pure dB on any finite connected simple graph. It treats the first two questions of [Brewster, §4](https://arxiv.org/pdf/2612.17061v1). The third question about finite gains remains open here.

Run `./run_checks.sh` with Python 3.9 or newer, a POSIX shell, `diff` and either `shasum` or `sha256sum`. The script verifies `SHA256SUMS`, then runs each computation in sequence and compares stdout byte for byte. It uses exact integers and fractions throughout. All runs are included. The verification requires no network or additional Python packages.

| Program | Saved output | Check |
|---|---|---|
| [moments.py](programs/moments.py) | [moments.txt](output/moments.txt) | Uniform benefit and cost coefficients, part-size and mixture controls |
| [pairs.py](programs/pairs.py) | [pairs.txt](output/pairs.txt) | Neutral weights, singleton slopes and pure dB benefit coefficients |
| [states.py](programs/states.py) | [states.txt](output/states.txt) | Direct chain, quadratic certificates, deliberate errors and small-graph comparisons |

In `pairs.py`, `slopes(graph, delta, b, c)` takes symmetric adjacency lists indexed from zero and integer or Fraction arguments. It returns two lists in vertex order, neutral weights and cooperator slopes. For the blindness test use `delta=1, b=1, c=0` and check whether every slope is zero. The implementation evaluates rational inputs. Section 4 of the paper gives the separate algorithm for variable mixing probabilities.

Google Gemini ([GEM-044](../../reviews/GEM-044-gemini-review-222.md)) and a separate OpenAI Codex session ([ANS-1116](../../reviews/ANS-1116-codex-review-AMR-2026-222.md)) both found version 1 correct. See the [report](paper.md#5-reproduction-and-scope) for the scope of the checks.
