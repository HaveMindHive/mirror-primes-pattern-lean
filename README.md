# The Mirror Primes Pattern

Lean 4 / Mathlib formalization of Turaq Rayn-McLean's method for the primes pattern, stated in his seam long hand: the step law and the hand law of the long hand's hands, the hand-off between consecutive primes, seating the next prime at the midpoint, the hop, the wall law, and the walk that, run from 2 and 3 alone, names exactly the primes in order.

- Companion preprint (states the wall walk from v5.4 on; latest v5.9): *1 x 1 = 2 and 0/0 = 1: A Counting System
  in Which No Unit Is Lost, with a Fold Notation for Numbers*, https://doi.org/10.5281/zenodo.24515599
- Toolchain: `leanprover/lean4:v4.36.0-rc2`, Mathlib `v4.36.0-rc2`. Every source file uses the Lean module system.
- `Challenge.lean` defines the walk (`onWing`, `wallOf`, `lands`, `walk`) and the seam long hand (`leftover`, `seamTerm`, `longHand`, `IsForm`, `CleanSplit`) with its hands (`SelfMirror`, `ForcedHand`, `handCount`, `cleanCount`), and states the eleven compared theorems (`step_law`, `hand_law`, `longhand_hand_off`, `longhand_next_prime`, `longhand_prime`, `midpoint_seats_next_prime`, `centre_fixes_half_gap`, `hop_and_hand_off`, `wall_law`, `walk_names_the_primes`, `walk_count`);
  `Solution.lean` proves them from the `MirrorPrimesPattern` library; `comparator.json` selects them.
- Metadata, plain-language statements and production notes: `formalization.yaml`.
- Licence: MIT (`LICENSE`).

Build: `lake exe cache get && lake build`.
Check: run [leanprover/comparator](https://github.com/leanprover/comparator) on `comparator.json`
(log of a run with the Lean kernel and nanoda: `comparator-log_v1.1_11-29-2026.txt`).
