# Mirror Numbers

Lean 4 / Mathlib formalization of the wall walk and its prime formulas, by Turaq Rayn-McLean.

- Companion preprint (states the wall walk and wall formula from v5.4 on; latest v5.9): *1 x 1 = 2 and 0/0 = 1: A Counting System
  in Which No Unit Is Lost, with a Fold Notation for Numbers*, https://doi.org/10.5281/zenodo.24515599
- Toolchain: `leanprover/lean4:v4.36.0-rc2`, Mathlib `v4.36.0-rc2`. Every source file uses the Lean module system.
- `Challenge.lean` states the three compared theorems (`wall_walk`, `wall_formula`, `nth_prime_formula`);
  `Solution.lean` proves them from the `MirrorNumbersAll` library; `comparator.json` selects them.
- Metadata, plain-language statements and production notes: `formalization.yaml`.
- Licence: MIT (`LICENSE`).

Build: `lake exe cache get && lake build`.
Check: run [leanprover/comparator](https://github.com/leanprover/comparator) on `comparator.json`
(log of a run with the Lean kernel and nanoda: `comparator-log_v1.0_11-29-2026.txt`).
