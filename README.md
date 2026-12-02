# The Mirror Primes Pattern

An original method by Turaq Rayn-McLean for the pattern of the primes, machine-checked in Lean 4 with Mathlib. No `sorry`; only the three standard axioms.

## The idea in one paragraph

This method does not stand on a number and ask whether it is prime. It seats the primes ahead of itself. Starting from 2 and 3 alone, the wall walk names each prime in order and lays it down as a block. By the wall law, a block knows every seat it will land on further out before the walk gets there. So the open seats ahead are already set, and the next prime is seated from the centre and half gap of the last one before the walk reaches it. The same construction, written in the seam long hand, carries the whole structure of the pattern: the hands each split forces, how the hands change from seat to seat, the asymmetric period the blocks lay down, how each new block nests into that period, and the hand words written by the digits of a fraction. Every prime makes its own ripples, and the method shows how the pattern is built from them.

## How it works

**1. Seat by seat, from 2 and 3.** Write every seat past 3 as 6k + f, with facing f = +1 or -1. A block r = 6k_r + f_r lands on seat 6k + f exactly when

    k = f · f_r · k_r  (mod r)          (wall_law)

So once a prime is named, every seat it will ever land on is known. The walk reads only its own blocks and this law, and it names exactly the primes, in order (`walk_names_the_primes`, `walk_count`).

**2. The next prime is seated before it is reached.** From a prime p and a gap 2h, the centre p + h fixes the half gap: q = p + 2h is the next prime exactly when no laid block puts the centre on the mirror seat -h (`midpoint_seats_next_prime`, `longhand_next_prime`). The centre's own seat also fixes the half gap's shape (`centre_fixes_half_gap`, `hop_and_hand_off`).

**3. The seam long hand and its hands.** N in k parts is written as part, seam, part, ... (2k - 1 terms). A split forces a hand when none of its forms is its own mirror. The hands obey exact laws, below, that tie every seat to its neighbours.

**4. The period.** The open seats of the blocks repeat with an asymmetric period that reads the same both ways, with the hand word turned over across it. Each new block nests the period as r copies with exactly one strike per open seat.

**5. Past the laid reach.** A far seat can be read without walking to it: from three split counts on the halving ladder, or as its own block once the walk's laid part of N - 1 passes the square root of N.

## First presented and proven here

These laws come from the author's construction and are stated and proven for the first time in this library:

- **Step law** (`step_law`): from N - 2 to N, the count of forced hands changes by the clean splits of the even seat N - 1 minus the clean splits of N. At a prime seat the hands only climb.
- **Pair law** (`pair_law`): H(N) + H(N - 1) = ceil(N/2) minus the odd divisor count of N.
- **Hand law** (`hand_law`): N in k parts forces a hand exactly when k is odd and the leftover is odd.
- **Turned hand word** (`Periodicity`): the hands of P - N are the turned hands of N across the period.
- **Nesting** (`PeriodicityNesting`): each new block lays r copies of the period, one strike per open seat, with the phase set by the wall law.
- **Ladder hand word** (`halving_ladder_hands`): the hands of floor(N/2^i) in k parts are the binary digits of N XOR floor(N/k). One operation writes the whole ladder.
- **Digits as hands** (`doubling_ladder_digit`, `doubling_hands_period`, `doubling_hands_flip`): in any even base, the hand of b^j N in k parts is the parity of the j-th digit of N/k; the word repeats with the fraction's cycle and flips every hand at the 1 = -1 point.
- **Ladder law** (`ladder_law`): for odd N, H(N) = (N+1)/2 - S(N) + 3 S(N/2) - 2 S(N/4), where S counts split points. A far seat read from three counts, with no walk and no blocks.
- **Hand line** (`hand_line`): for every odd N, |H(N) - N(1 - ln 2)/2| <= (3/2) sqrt(N) + 3/2.
- **Half hand** (`half_hand`): for odd N >= 3, 2 H(N) + c(N) + 1 + B(N) + B(N - 1) = N. Each clean split costs exactly half a hand.
- **Hand-off** (`longhand_hand_off`, `hand_balance`, `neighbour_law`, `hand_transport`, `mirror_point`): how hands pass between neighbours and between primes at their centre, with the mirror point frac(N/2k) = 1/2.

## Full list of proven results

**The walk:** `wall_law`, `walk_names_the_primes`, `walk_count`, `midpoint_seats_next_prime`, `longhand_next_prime`, `longhand_prime`.

**The long hand and its hands:** `hand_law`, `step_law`, `pair_law`, `hand_balance`, `neighbour_law`, `hand_transport`, `mirror_point`, `longhand_hand_off`, `centre_fixes_half_gap`, `hop_and_hand_off`.

**The period** (`Periodicity`, `PeriodicityNesting`, `PeriodicityGaps`): the period and its two unlike centres, nesting, and the gap law (proven under its stated hypothesis that no old gap is a multiple of r).

**Hands from the digits** (`HandDigits`): `hand_in_part`, `hand_wing_even_row`, `halving_ladder_hands`, `doubling_ladder_digit`, `doubling_hands_period`, `doubling_hands_flip`.

**The seat read as its own block** (`SelfProvingSeat`): `seat_proves_itself`. When the part of N - 1 laid by the walk's blocks is past sqrt(N), and the seat's ripples come round at N - 1 and not before at each block's share, N is prime. This is the walk's step past its laid reach, used by the centre, strand and cube seats at any size.

**The split points and the hand line** (`SplitLattice`, `HandLine`, `HandWave`): `ladder_law`, `prime_iff_two_new_points` (N is prime exactly when S(N) - S(N - 1) = 2), `hand_line`, `half_hand`, `oddParts_alt`, `cleanCount_double`, `ladder_step_rung`.

**The wall law at any width** (`WallAnyWidth`): the same law for walls of any width W, including walls of 30 and 210.

## Checking it

- Toolchain `leanprover/lean4:v4.36.0-rc2`, Mathlib `v4.36.0-rc2`.
- `Challenge.lean` states the eleven compared theorems; `Solution.lean` proves them from the library; `comparator.json` selects them. Checked by [leanprover/comparator](https://github.com/leanprover/comparator) on the Lean kernel and nanoda (`comparator-log_v1.1_11-29-2026.txt`).
- Plain-language statements of every compared theorem: `formalization.yaml`.
- Build: `lake exe cache get && lake build`.

## Papers

- *Seams, Hands and the Compound Skew*, https://doi.org/10.5281/zenodo.24642414
- *1 x 1 = 2 and 0/0 = 1: A Counting System in Which No Unit Is Lost, with a Fold Notation for Numbers*, https://doi.org/10.5281/zenodo.24515599

## Credits

The method, the construction, the notation and the results are Turaq Rayn-McLean's own. The Lean proofs were written and machine-checked with Claude (Anthropic) under his direction.

Licence: MIT (`LICENSE`).
