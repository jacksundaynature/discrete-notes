# Lean proof of Theorem 3.1

`SW31.lean` is a Lean 4 proof of Theorem 3.1 of the report (`../paper.md`), both parts. Let ℓ ≥ 2, and let u be a cyclic word of odd integers with |σ| < ℓ and (J₊, J₋) ≠ (0, 0). Then every conversion happens at a time ≤ ℓ − 2 + min(J₊, J₋), and so does the last one (`thm31_upper`). For each pair (J₊, J₋) ≠ (0, 0) that occurs for the length ℓ there is a word with these J₊, J₋ whose last conversion is at the time ℓ − 2 + min(J₊, J₋) (`thm31_eq`). The file has no `sorry`. The theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of the file).

The other results of the report are not in the file.

## Definitions

| Report | Lean |
|---|---|
| a cyclic word of length ℓ | `u : ZMod ℓ → ℤ` (with `[NeZero ℓ]`); the hypotheses `2 ≤ ℓ` and `∀ n, Odd (u n)` |
| the rule (1), u_n → u_n + sgn u_{n+1} − sgn u_n at all places at once | `step u n = u n + Int.sign (u (n + 1)) - Int.sign (u n)`; `traj u t` is the word at the time t |
| σ = Σ u_n and the assumption \|σ\| < ℓ | `\|∑ n, u n\| < ℓ` |
| the excess e_n of u_n = s_n(1 + 2e_n) | `excess x = (\|x\| - 1) / 2` (natural numbers; exact for odd x) |
| J₊, J₋ | `Jplus u`, `Jminus u`: the sums of the excess of the start word over the places with u_n > 0 and with u_n < 0 |
| a conversion at the place n at the time t | `IsConv u t n`: t ≥ 1 and the excess of the place n is smaller at the time t than at the time t − 1 |
| T, the time of the last conversion | `lastConv u`, the supremum of the times of the conversions (0 if there is none) |

The upper bound is `Thm31Upper`, proved in `thm31_upper`. It has two parts: every conversion (t, n) has t ≤ ℓ − 2 + min(J₊, J₋) (`conv_time_le`), and `lastConv u` satisfies the same bound. The hypothesis (J₊, J₋) ≠ (0, 0) is in the statement, as in the report, but the proof does not use it: without excess there is no conversion, and `lastConv u = 0`.

The equality case is `Thm31Eq`, proved in `thm31_eq`. A pair (J₊, J₋) *occurs for the length ℓ* if some word w of length ℓ with odd entries and |σ| < ℓ has these values. The statement says: for ℓ ≥ 2 and every such w with (J₊, J₋) ≠ (0, 0) there is a word u with odd entries, |σ| < ℓ, the same J₊ and J₋, and `lastConv u = ℓ - 2 + min (Jplus u) (Jminus u)`. `thm31` is the conjunction of the two parts. The only subtraction of natural numbers in the statements is ℓ − 2, and it is exact because ℓ ≥ 2.

**Conversions.** In the report a conversion is the moment when a token comes to a place n that still has excess and has the opposite sign; the token then takes the sign of the place, and the excess of the place falls by 1 (Lemma 2.1 (a)). The file defines a conversion by the fall of the excess. The two are the same by the three cases in the proof of Lemma 2.1 (a): the entry u_n changes its excess only if |u_n| ≥ 3 and the next entry u_{n+1} has the other sign, and then u_n becomes u_n − 2 sgn u_n. In Lean this is Lemma 2.1 (a) in three parts. `conv_iff`: there is a conversion at n at the time t + 1 if and only if at the time t the place n has excess and the place n + 1, from which the token comes, has the other sign. `conv_effect`: then the excess falls by exactly 1 and the place keeps its sign, so the token takes the sign of the place. `sign_of_not_conv`: otherwise the token keeps its sign. The token that is at the place m − t at the time t comes to m − t − 1 at the time t + 1, so the times are counted as in the report. A conversion caused by the step from the time t − 1 to the time t has the time t. For example, in the word of the proof of equality the place 0 converts at the times 1, …, j. A check by `#eval` at the end of the file shows this for ℓ = 5, j = 2, c = 1: the conversions are at the times 1 to 5, and 5 = ℓ − 2 + min(J₊, J₋). This check is not part of the proof.

## The proof of the upper bound

The proof follows Section 3 of the report. The tokens are not defined as objects: the token that is at the place q at the time r is at q − i at the time r + i. One lemma (`cross`) does the work of following a token. If this token has another sign at the time r + L, then it is converted on the way, at a place q − i at the time r + i with 1 ≤ i ≤ L, by a place whose start sign is the new sign. A place that converts at the time t has had its start sign up to the time t (`conv_persist`). A place converts at most as often as its start excess (`count_le`). So the conversions by places of start sign + are at most J₊, and those by places of start sign − at most J₋ (`convPairs_card_le`).

`conv_time_le` takes any conversion (t, n), not only the last one, and ε = sgn u_n. Since |σ| < ℓ, some place p has the other sign at the time t (`sum_traj`: σ does not change). The token at p at the time t was at n at the time s = t − d, where d is the distance from p to n, 1 ≤ d ≤ ℓ − 1. By `cross` it is converted at a place k = n − δ of the other sign at the time s + δ. The two counts of the report then give s + 1 conversions by places of sign −ε and t − ℓ + δ + 1 by places of sign ε. The maps are injective because 1 ≤ i ≤ ℓ − 1 (`natCast_inj_of_lt`). This gives min(J₊, J₋) ≥ t − ℓ + 2. The proof does not need that t is the last conversion. Lemma 2.1 (b) (all excess is used up) is not needed for the upper bound and is not in the file.

## The proof of equality

The word is the one of the report (`eqWord`): with j = min(J₊, J₋) and c = |J₊ − J₋|, the entry −1 − 2j at the place 0, 1 + 2(j + c) at the place 1, −1 at the last c places ℓ − c, …, ℓ − 1 and 1 at the other places. If J₋ ≤ J₊ this word is used, and otherwise its negative (`Jplus_neg`, `isConv_neg`). The report lets c of the places 2, …, ℓ − 1 have the entry −1, and ℓ − 1 among them if j = 0; the last c places are one such choice. That this fits, c ≤ ℓ − 2, comes from σ = P − M + 2(J₊ − J₋) for the word w, where P and M are the numbers of plus and minus signs (`diff_le`). If j = 0, then c ≥ 1.

By the upper bound it is enough to find a conversion at the time ℓ − 2 + j (`lastConv_eq_of_conv`). The file shows that the place 1 converts at this time (`eqWord_conv`), by `conv_iff`, from two facts at the time ℓ + j − 3.

- The place 2 is negative. The places 2, …, ℓ − 1 have no excess, so a token that passes only these places keeps its sign (`nocross`, from `cross`). If j ≥ 1, the token that leaves the place 0 at the time j − 1 is negative, since the place 0 still has excess then (its excess falls by at most 1 in each step, `excess_ge_sub`). It reaches the place 2 at the time ℓ + j − 3. If j = 0, the token that starts at the place ℓ − 1 with −1 reaches the place 2 at the time ℓ − 3.
- The place 1 still has excess. It converts only when the token that comes from the place 2 is negative (`excess_lower`). Before the time ℓ − c − 2 the place 2 is positive, since these tokens start at the places 2, …, ℓ − c − 1 with +1 and pass only places without excess. So up to the time ℓ + j − 3 the place 1 converts at most c + j − 1 times, and of its excess j + c at least 1 is left.

The report counts all c + j conversions of the place 1. The file does not need this count. It needs only the conversion at the last time, and the upper bound does the rest.

## Versions and how to check

- Lean `v4.33.1` (`leanprover/lean4:v4.33.1`).
- Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474` (tag `v4.33.1`).

The file is a single module that only imports `Mathlib`. No Lake project is included. To check it:

1. Build Mathlib at the commit above, for example with `lake exe cache get` in a Mathlib checkout.
2. Set `LEAN_PATH` to the directories with the compiled `.olean` files of Mathlib and its dependencies: `.lake/build/lib/lean` of Mathlib and of each package in `.lake/packages`.
3. Run:

```
lean SW31.lean
```

It should print no errors, only warnings (unused section variables, a deprecated tactic name, linter suggestions) and the output of the `#eval` check and of `#print axioms`. On an Apple M4 Max this took about 13 seconds and 6.1 GB of memory, most of it for loading Mathlib.
