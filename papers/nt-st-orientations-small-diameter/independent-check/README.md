# Independent check of Lemmas 5 and 7

This folder holds the work of a separate AI agent, who wrote `chk201.cpp` without seeing the programs of this report. `chk201.cpp`, `README.txt` and the files `final_*.txt` are that agent's files, unchanged; only this `README.md` was added by the author of the report.

`chk201 nmax variant` runs over all connected graphs with at most `nmax` vertices, one from each isomorphism class. `mismatches` counts the graphs for which the equivalence fails. The column `diam(H)` gives the smallest and largest diameter of the constructed graph, which is C and not H in variants 3 to 6; a disconnected graph is shown as 999, and the 99 beside it is only the starting value of the minimum.

| File | Construction | Vertices | Disagreements | Diameter |
|---|---|---|---|---|
| `final_variant0_n9.txt` | H (Lemma 5) | 1 to 9 | 0 of 273,193 | 4 |
| `final_variant0.txt` | H (Lemma 5) | 1 to 7 | 0 of 996 | 4 |
| `final_control1.txt` | control: H without the p_v (v joined to s) | 1 to 7 | 89 | 3 |
| `final_control2.txt` | control: H without the q_v (v joined to t) | 1 to 7 | 89 | 3 |
| `final_variant3.txt` | C (Lemma 7) | 1 to 7 | 0 of 996 | 3 |
| `final_control4.txt` | control: C with the pairs u = w as well | 1 to 7 | 90 | 3 |
| `final_control5.txt` | control: C without the edges at y_B | 1 to 7 | 0 | disconnected |
| `final_control6.txt` | control: C without the edges a_uw b_uw | 1 to 7 | 0 | 4 |

In variants 3, 5 and 6 a graph with one vertex has no pair, nothing is added, and the diameter is 0; the paper defines C only for at least two vertices. Controls 5 and 6 show that the omitted edges are needed for the diameter, not for the equivalence.

In all these graphs the graphs that are not cover graphs contain a triangle (`triangle-free non-cover` is 0), so triangle-free graphs that are not cover graphs are not tested here.
