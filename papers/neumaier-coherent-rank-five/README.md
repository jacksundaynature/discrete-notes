# AMR-2026-233

[The smallest Neumaier graph of coherent rank five](paper.md), version 1, 2026-12-27. The minimum is 70, attained uniquely up to isomorphism. The proof combines a finite calculation with the order-(2,2) generalized hexagon classification. The status and search limits appear in the report.

Run `./run_checks.sh` with a POSIX shell, Python 3.9 or newer (standard library) and `diff`. The script checks the manifest, runs one program at a time and compares each result with the corresponding text in `output/`. All finite checks are included. No downloads or precomputed mathematical inputs are needed.

| Program | Check |
|---|---|
| [search.py](programs/search.py) | Exhaustion through 70 by integer multiplication tables and the trace element. Each row gives the five tuples in Section 4 followed by sorted multiplicities. Squares use relation order I, E, F, N, M. |
| [moments.py](programs/moments.py) | Second enumeration by different loop variables and trace moments. The parameter tuple has the same field order. |
| [graph.py](programs/graph.py) | Eigenvector identities for the small cases, graph construction, clique and walk counts, all relation products and distances. Uses the table from search.py. |
| [geometry.py](programs/geometry.py) | Disjoint triples of planes and disjoint pairs of packings in the two hexagons. Each histogram entry gives intersection size and frequency. |

The last three programs include deliberate invalid inputs. The lines beginning with `rejected` record expected failures. Run with assertions enabled, as in the script.
