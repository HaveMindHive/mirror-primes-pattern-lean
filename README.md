# The Mirror Primes Pattern

Turaq Rayn-McLean's method for the primes pattern, formalized in Lean 4 with Mathlib.

The method is one construction: the wall walk and the seam long hand with its hands. Run from 2 and 3 alone, the walk names the primes in order, laying each one as a block for the seats further out. The same construction carries the pattern's structure: the hands of every split, how they change from seat to seat, the asymmetric period the blocks lay down and how each new block nests into it, the hand words written by the digits of a fraction, and the seat that proves itself from what the walk has already laid. Every prime makes its own ripples, and the method is how the pattern is built from them.

## What is proven, for every size

**The walk**
- `wall_law`: block r = 6k_r + f_r lands on seat 6k + f exactly when k = f f_r k_r (mod r).
- `walk_names_the_primes`, `walk_count`: from 2 and 3 alone the walk names exactly the primes, in order.
- `midpoint_seats_next_prime`, `longhand_next_prime`: the next prime is seated from the centre and half gap, before it is reached.

**The long hand and its hands**
- `hand_law`: N in k parts forces a hand exactly when k is odd and the leftover is odd.
- `step_law`: from N - 2 to N the count of forced hands changes by the clean splits of the even seat N - 1 minus the clean splits of N.
- `pair_law`: H(N) + H(N - 1) = ceil(N/2) minus the odd divisor count of N.
- `hand_balance`, `neighbour_law`, `hand_transport`, `mirror_point`: the signed hands, how they pass between neighbours and primes, and the mirror point frac(N/2k) = 1/2.
- `longhand_hand_off`, `centre_fixes_half_gap`, `hop_and_hand_off`: the hand-off between consecutive primes at their centre.

**The period** (`Periodicity`, `PeriodicityNesting`, `PeriodicityGaps`)
- The open seats of the blocks up to R repeat with period P_R, read the same both ways, and the hand word is turned over across the period (hands of P - N are the turned hands of N).
- Each new block r nests the period as r copies with exactly one strike per open seat, the wall law setting the strike phase.
- The period's two unlike centres, and the gap law (proven under its stated hypothesis that no old gap is a multiple of r).

**Hands from the digits** (`HandDigits`)
- `hand_in_part`, `hand_wing_even_row`: the hand is read from the part itself; on an odd seat it is forced exactly when the part is even, the same as N mod 2k < k.
- `halving_ladder_hands`: the hands of floor(N/2^i) in k parts are the binary digits of N XOR floor(N/k). One operation writes the whole ladder's hand word.
- `doubling_ladder_digit`: in any even base b, the hand of b^j N in k parts is the parity of the j-th digit of N/k after the point.
- `doubling_hands_period`, `doubling_hands_flip`: that hand word repeats with the cycle of the fraction and flips every hand at the 1 = -1 point.

**The seat that proves itself** (`SelfProvingSeat`)
- `seat_proves_itself`: when the part of N - 1 laid by the walk's blocks is past the square root of N, and the seat's own ripples come round at N - 1 and not before at each block's share, N is prime. This is the walk's step past its laid reach, used by the centre, strand and cube seats at any size.

**The split points and the hand line** (`SplitLattice`, `HandLine`)
- `ladder_law`: for odd N, the hand count is (N+1)/2 minus S(N) - 3 S(N/2) + 2 S(N/4), where S(x) counts the split points (k, m) with k m <= x. A far seat is read from three split counts on the ladder, with no walk and no blocks.
- `prime_iff_two_new_points`: N is prime exactly when S(N) - S(N-1) = 2.
- `hand_line`: for every odd N, |H(N) - N(1 - ln 2)/2| <= (3/2) sqrt(N) + 3/2.
- `half_hand` (`HandWave`): for odd N >= 3, 2 H(N) + c(N) + 1 + B(N) + B(N-1) = N, with c the clean splits and B the odd parts: each clean split costs exactly half a hand.
- `oddParts_alt`, `cleanCount_double`, `ladder_step_rung`: the odd parts as an alternating sum of odd clean-split counts; doubling a seat adds one clean split; each rung of the ladder passes hands and clean splits on exactly.

**Mirror clocks** (`MirrorClocks`)
- The mirror of x in base b is x with its digits read the other way round. For a prime p and an offset c the mirror read is the mirror of p - c.
- `mirror_digit_law`, `mirror_reads_at_inverse`: the number reads its digits at b, the mirror reads the same digits at 1/b. On a clock q that is mirror(x) = b^(n-1) times the digits read at b' with b b' = 1 mod q.
- `mirror_clock_minus`, `mirror_clock_plus`, `clock_dvd_mirror_iff`: the first layer of clocks. When q divides b - 1 the mirror is x on the clock, when q divides b + 1 it is (-1)^(n-1) x. Either way q divides the mirror exactly when q divides x.
- `offset_shield`: a clock q that divides the offset c never divides the mirror of p - c, for every prime p above q.
- `opposite_classes_three`: on the clock of 3 (base 10 and every base with 3 dividing b - 1 or b + 1), offsets 1 and 2 mod 3 never give two mirrors that are both primes above 3. The overlap is exactly zero.
- `mirror_two_ends`, `two_ends_clock`: the bottom digit a goes to the top place with weight w = b^m, so the clock reads the mirror of a + b y as a w + mirror(y).

No `sorry`. Axioms: `propext`, `Classical.choice`, `Quot.sound` only.

## Files and checking

- Toolchain `leanprover/lean4:v4.36.0-rc2`, Mathlib `v4.36.0-rc2`, Lean module system throughout.
- `Challenge.lean` states the eleven compared theorems; `Solution.lean` proves them from the library; `comparator.json` selects them. Checked by [leanprover/comparator](https://github.com/leanprover/comparator) on the Lean kernel and nanoda (`comparator-log_v1.1_11-29-2026.txt`).
- Metadata and plain-language statements: `formalization.yaml`.
- Build: `lake exe cache get && lake build`.

## Papers

- *Seams, Hands and the Compound Skew*, https://doi.org/10.5281/zenodo.24642414
- *1 x 1 = 2 and 0/0 = 1: A Counting System in Which No Unit Is Lost, with a Fold Notation for Numbers*, https://doi.org/10.5281/zenodo.24515599

## Credits

Method, construction, notation and results: Turaq Rayn-McLean. Lean proofs written and checked with Claude (Anthropic) under his direction. Where a single step of the construction meets an earlier result, the source file notes it (the self-proving step meets the Pocklington-Lehmer test).

Licence: MIT (`LICENSE`).
