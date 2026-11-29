module
/-
Solution.lean (UNTRUSTED): the statements of Challenge.lean, verbatim, each proved by the MirrorNumbersAll
library (FableImprovements, WallWalkThirty). The definitions onWing, lands, walk come from WallWalkThirty.
-/
public import Mathlib
public import MirrorNumbersAll.FableImprovements
public import MirrorNumbersAll.WallWalkThirty

@[expose] public section

/-- THE WALL LAW on walls of thirty: block r = 30 kr + fr, with fr gr = 1 (mod r), closes wing f of
wall k exactly when k = f gr kr (mod r). -/
theorem wall_law (k f kr fr gr : ℤ) (hg : (30 * kr + fr) ∣ fr * gr - 1) :
    (30 * kr + fr) ∣ 30 * k + f ↔ (30 * kr + fr) ∣ k - f * gr * kr :=
  FableImprovements.wall_law_thirty k f kr fr gr hg

/-- THE WALL WALK on walls of thirty: a wing n = 30 k + f (n >= 7) is prime exactly when no prime block r
prime to 30 with r * r <= n lands on it, k + f m = 0 (mod r), m the turn sending 30 to 1 modulo r. -/
theorem wall_walk (k f : ℤ) (n : ℕ) (hn : (n : ℤ) = 30 * k + f) (h7 : 7 ≤ n)
    (hw : n % 30 = 1 ∨ n % 30 = 7 ∨ n % 30 = 11 ∨ n % 30 = 13 ∨
          n % 30 = 17 ∨ n % 30 = 19 ∨ n % 30 = 23 ∨ n % 30 = 29) :
    n.Prime ↔ ∀ r : ℕ, r.Prime → Nat.Coprime r 30 → r * r ≤ n →
      ∀ m : ℤ, (r : ℤ) ∣ 30 * m - 1 → ¬ (r : ℤ) ∣ k + f * m :=
  FableImprovements.wall_walk_thirty k f n hn h7 hw

/-- THE WALK NAMES THE PRIMES: starting from nothing, reading only wings, its own blocks and the wall
law, the wall walk up to N names exactly the primes from 7 to N, in order. -/
theorem walk_names_the_primes (N : ℕ) :
    walk N = (List.range (N + 1)).filter (fun n => decide (7 ≤ n ∧ n.Prime)) :=
  WallWalkThirty.walk_names_the_primes N

/-- THE COUNT: for N >= 5, the walk's tally plus the three mirrors 2, 3, 5 is the number of primes up to N. -/
theorem walk_count (N : ℕ) (hN : 5 ≤ N) : (walk N).length + 3 = Nat.primeCounting N :=
  WallWalkThirty.walk_count N hN

#print axioms wall_law
#print axioms wall_walk
#print axioms walk_names_the_primes
#print axioms walk_count
