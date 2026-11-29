# Mirror Numbers

Lean 4 / Mathlib formalization of the wall walk on walls of thirty, by Turaq Rayn-McLean. The walk starts from nothing, reads only wings, its own blocks and the wall law, and is proved to name exactly the primes from 7 up, in order.

- Companion preprint (states the wall walk from v5.4 on; latest v5.9): *1 x 1 = 2 and 0/0 = 1: A Counting System
  in Which No Unit Is Lost, with a Fold Notation for Numbers*, https://doi.org/10.5281/zenodo.24515599
- Toolchain: `leanprover/lean4:v4.36.0-rc2`, Mathlib `v4.36.0-rc2`. Every source file uses the Lean module system.
- `Challenge.lean` defines the walk (`onWing`, `lands`, `walk`) and states the four compared theorems (`wall_law`, `wall_walk`, `walk_names_the_primes`, `walk_count`);
  `Solution.lean` proves them from the `MirrorNumbersAll` library; `comparator.json` selects them.
- Metadata, plain-language statements and production notes: `formalization.yaml`.
- Licence: MIT (`LICENSE`).

Build: `lake exe cache get && lake build`.
Check: run [leanprover/comparator](https://github.com/leanprover/comparator) on `comparator.json`
(log of a run with the Lean kernel and nanoda: `comparator-log_v1.1_11-29-2026.txt`).
