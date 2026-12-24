"""Writes copies of the Lean files: 11 with one damaged statement or definition (Bad*), and 8 without a change (Good*).

usage: python3 damaged.py OUT
Each Bad file must fail to compile, and each Good file must compile; run.sh does this. Each replacement must match exactly once."""
import os
import sys

HERE = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "Bars037")
BAD = [
    ("Example", "(m ^ 2 + 1 : ℤ) ∣ c + m * r - m)}", "(m ^ 2 + 1 : ℤ) ∣ c + m * r - m - 1)}", "the vertical bars start at the residue m + 1"),
    ("Example", "HasDensity P (2 * m / (m ^ 2 + 1)) := by", "HasDensity P (2 * m / (m ^ 2 + 2)) := by", "another density in Theorem A (a)"),
    ("Lower", "2 * (N : ℤ) ^ 2 - 2 * m ^ 3 * N ≤ (m + 1) * count P r c N := by", "2 * (N : ℤ) ^ 2 - 2 * m ^ 3 * N ≤ m * count P r c N := by", "2/m instead of 2/(m+1) in Corollary 4"),
    ("Periodic", "then ((m : ℤ) - 1) - (b - a + 1) else 0", "then (m : ℤ) - (b - a + 1) else 0", "delta with m instead of M"),
    ("Periodic", "T m P L = (m ^ 2 + 1) * nBars", "T m P L = (m ^ 2 + 2) * nBars", "m^2 + 2 in Proposition 1"),
    ("Chains", "vK K ≤ cK K + 1 ∧\n", "vK K ≤ cK K ∧\n", "c(K) >= v(K) in Lemma 2"),
    ("Chains", "↔ K.toSimpleGraph.IsTree ∧ 2 ≤ vK K ∧", "↔ K.toSimpleGraph.IsTree ∧ 3 ≤ vK K ∧", "at least three vertices in Lemma 2"),
    ("Sides", "((m : ℤ) - 1) * eps m P L + delta m P L := by", "(m : ℤ) * eps m P L + delta m P L := by", "m instead of M before epsilon in Proposition 3"),
    ("Sides", "0 ≤ i ∧ i < m ∧ ∃ j k", "0 ≤ i ∧ i < m + 1 ∧ ∃ j k", "long sides of m + 1 cells"),
    ("Density", "≤ d ↔ 0 ≤ T m P L)", "≤ d ↔ 0 < T m P L)", "T > 0 instead of T >= 0"),
    ("LowerDensity", "2 / (m + 1) ≤ lowerDensity P r c := by", "2 / m ≤ lowerDensity P r c := by", "2/m for the lower density"),
]
GOOD = ["Defs", "Lower", "Example", "LowerDensity", "Periodic", "Chains", "Sides", "Density"]


def main(out):
    for i, (name, a, b, what) in enumerate(BAD, 1):
        s = open(os.path.join(HERE, name + ".lean"), encoding="utf-8").read()
        assert s.count(a) == 1, (name, what)
        open(os.path.join(out, "Bad%d.lean" % i), "w", encoding="utf-8").write(s.replace(a, b))
        print("Bad%d %s: %s" % (i, name, what))
    for i, name in enumerate(GOOD, 1):
        s = open(os.path.join(HERE, name + ".lean"), encoding="utf-8").read()
        open(os.path.join(out, "Good%d.lean" % i), "w", encoding="utf-8").write(s)
        print("Good%d %s: no change" % (i, name))


main(sys.argv[1])
