module

public import MirrorNumbersAll.UnitCountingLaws
public import MirrorNumbersAll.RatioTwoLine
public import MirrorNumbersAll.TwoMirrors
public import MirrorNumbersAll.TurnRoots
public import MirrorNumbersAll.ManyTurns
public import MirrorNumbersAll.HandOff
public import MirrorNumbersAll.WallMirror
public import MirrorNumbersAll.RuleHierarchy
public import MirrorNumbersAll.TwoParts
public import MirrorNumbersAll.NineCubes
public import MirrorNumbersAll.TwoZero
public import MirrorNumbersAll.TheSolve
public import MirrorNumbersAll.UnifiedCode
public import MirrorNumbersAll.PrimeHandOff
public import MirrorNumbersAll.Gems
public import MirrorNumbersAll.WallWalk
public import MirrorNumbersAll.WallWalkSix
public import MirrorNumbersAll.MidpointSeat
public import MirrorNumbersAll.LongHand
public import MirrorNumbersAll.SeamHands
public import MirrorNumbersAll.Upgrades
public import MirrorNumbersAll.PySRFinds
public import MirrorNumbersAll.WallFormula
public import MirrorNumbersAll.FableImprovements
public import MirrorNumbersAll.ClaimsA
public import MirrorNumbersAll.ClaimsB
public import MirrorNumbersAll.DigitMirror

@[expose] public section

/-!
# Mirror numbers, all (tUrUq, Turaq Rayn-McLean, 11-26-2026)

One library for every Lean theorem behind the paper "1 x 1 = 2 and 0/0 = 1" (v5.1).
Each earlier project is one module in its own namespace, proofs unchanged; two new modules
(UnifiedCode, PrimeHandOff) close the checked-to-N claims that are general exact statements;
`Gems` (11-27-2026) proves the PySR gems G1 (two-point law), G2 (block sums) and G4 (gap-class balance).
`WallWalk` (11-27-2026): the wall walk names exactly the primes, for every n. `Upgrades` (11-27-2026): checked
claims proven for every n. `PySRFinds` (11-27-2026): exact laws found by PySR, then proven.
-/
