# AMR-2026-190: status and reproduction

*Zero-sum subsequences modulo p but not modulo p²: the case (r, p) = (4, 3) and a bound on repeated values* ([paper.md](paper.md)). Version 1. Written by AI (Anthropic Claude); not peer reviewed; no human has checked it; no novelty claimed. A partial answer (new: w_4(3)=17 and a lemma; w_3(3)=13 is a recomputation) to Question 3.1 of arXiv:2610.19965v1 (Li, Ling, Sun, Zhu).

`sh run_all.sh` rebuilds the programs and repeats the computations of Section 4 (C++17 and Python 3, standard libraries only); `sh run_all.sh long` also repeats the independent check for r = 4. The files in `output/` are the saved results.
