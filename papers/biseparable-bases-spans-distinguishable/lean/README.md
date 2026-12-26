`QubitSpan.lean` (written by `programs/gen_lean.py`) checks, by `decide`, the finite statements about integer vectors behind Theorem 1 of the paper: the outcomes form an orthogonal product basis of the protocol's shape, `U` and `W` are orthogonal complements, `S` is an orthogonal basis of span(`U`), and each outcome occurs for at most one member of `S` (or of `W`). Lean 4 v4.33.1, no library. All theorems depend only on `propext`. Measurements, LOCC, unextendibility of `U` and the qutrit computation are not formalised.

Run: `lean QubitSpan.lean`
