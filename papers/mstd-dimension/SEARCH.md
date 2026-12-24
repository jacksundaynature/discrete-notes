# Why the search of Section 7 is complete

Details for [paper.md](paper.md), Section 7. An earlier version of these notes, with the programs and logs for twelve points, was audited in ANS-486. The two numbers that the audit found wrong in that version are corrected here (the number of matchings for p = 8 and the counts for fifteen points).

## 1 The cases

Let A be an MSTD set of dimension at least three, let r(s) be the number of (a, b) in A x A with a + b = s, and p = max r(s).

- Lemma 6 gives p >= 6. If p = |A|, then A is symmetric and not an MSTD set. So 6 <= p <= |A| - 1, and sets with at most six points are excluded.
- Seven to eleven points, all p; twelve points, p = 11, 10, 9: `flat5` searches all configurations. Lemma 6 is used only for p >= 6.
- Twelve points, p = 8, 7, 6: Lemma 6 gives a total weight of at least 28, and w(8) = 24, w(7) = 12, w(6) = 8. So there are at least 2, 3, 4 centres with r(s) >= 6, one of which is the main centre 0. `flat6` imposes 1, 2, 2 further centres. For p = 6 this is less than Lemma 6 allows.
- Twelve points, p = 8, was also searched by `flat5` without further centres.

## 2 The common part of the programs

The functions `analyse`, `relate`, `last` and `rec` are the same in `flat5`, `flat6` and `flat7`. A branch is dropped only if

- (a) two points coincide, (b) some r(s) exceeds p,
- (c) a marked difference lies in T or equals another marked one, or the number of marks reaches |(E+E) \ T|,
- (d) the dimension falls below three.

The names in the output: `nodes` counts states, `leaves` counts the configurations tested after the last relation, `found` counts MSTD sets.

## 3 The start of flat6

1. A centre s with r(s) >= 6 has at least three disjoint pairs with sum s, because at most one representation is x + x. Fix three such pairs for each centre. Pairs {x, -x} belong to the main centre and are left out of the candidates.
2. The candidates are divided into orbits under the group of label symmetries (permutations and sign changes of the pairs of P, permutations of E). The group preserves the free configuration and all conditions. For twelve points there are 12,053 candidates in 17 orbits for p = 6, 12,053 in 39 orbits for p = 7, and 11,504 in 21 orbits for p = 8. The logs print these numbers and check that the orbit sizes add up.
3. Among the chosen centres take one whose candidate has the smallest orbit number, and move it to the representative of its orbit. If a second centre is imposed, its orbit number is not smaller, and one candidate is tried for each orbit of the stabiliser of the first one.
4. The equations "the three pairs have the same sum" define a quotient. The set A is a specialisation of this quotient, and the search starts there with no marks. So the argument of Section 7 applies from there on.
5. If a new centre coincides in the quotient with an earlier one, the branch is dropped. This is safe, since the chosen centres are distinct in A.

`flat7` repeats steps 3 and 4 for any number of further centres. It shares the common part with the others, so it is not an independent program.

## 4 Arithmetic modulo 16381

All rows are of the form (x + y) - (z + w) or x - y. The absolute values of the coefficients add up to at most 4. A row 4e_i or -4e_i vanishes if and only if e_i does, both over the rationals and modulo an odd prime. So we may assume that every row has norm at most sqrt(10). For twelve points the initial dimension is at most nine, the imposed relations have rank at most six, and a question about one more equality needs rank at most seven. By Hadamard's inequality the minors are at most 10^(7/2) < 3163 < 16381. So a dependence modulo 16381 is a dependence over the rationals.

The second comment line of `flat5.cpp` names an older modulus, 131071. The modulus in use is the constant `Q = 16381`. The file is left as it was audited.

## 5 Controls

`programs/check_controls.py` reads the outputs in `data/controls`.

- With target dimension one, `flat6` and `flat7` were run in twelve settings for nine and ten points. Each time they found exactly the classes of `classes.txt` with the given p and with enough further centres. In five of the settings there are classes with too few centres, and these were not found, as expected.
- In dimension two, with eleven points and p = 10, `flat5` finds configurations with 52 sums and 51 differences (no further centre) and with 48 and 47 (one further centre). `flat6` with one further centre finds only the second kind.
- In dimension three, with fifteen points, p = 14 and one further centre, `flat6` records 64 configurations: 48 with 96 sums and 95 differences, and 16 with 94 and 93.
