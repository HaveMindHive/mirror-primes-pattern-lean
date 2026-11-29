module
/-
Challenge.lean (TRUSTED, Mathlib-only): the headline statements of Turaq Rayn-McLean's wall walk, on walls
of thirty, each with proof `sorry`. The walk's definitions (onWing, lands, walk) are stated here in full and
must be identical in the Solution. Solution.lean proves every statement from MirrorNumbersAll.
-/
public import Mathlib

@[expose] public section

/-- The eight wings of a wall of thirty. -/
def onWing (n : ℕ) : Bool := [1, 7, 11, 13, 17, 19, 23, 29].contains (n % 30)

/-- The wall law: block r lands on the seat n = 30 k + f (k = n / 30, f = n % 30) when
k + f m = 0 (mod r), m the turn that sends 30 to 1 modulo r. -/
def lands (r n : ℕ) : Bool :=
  (List.range r).any (fun m => 30 * m % r == 1 && (n / 30 + n % 30 * m) % r == 0)

/-- The wall walk up to N: the seats it has named, in order. -/
def walk : ℕ → List ℕ
  | 0 => []
  | N + 1 =>
    if decide (7 ≤ N + 1) && onWing (N + 1) &&
        (walk N).all (fun r => !decide (r * r ≤ N + 1) || !lands r (N + 1))
    then walk N ++ [N + 1] else walk N

/-- THE WALL LAW on walls of thirty: block r = 30 kr + fr, with fr gr = 1 (mod r), closes wing f of
wall k exactly when k = f gr kr (mod r). -/
theorem wall_law (k f kr fr gr : ℤ) (hg : (30 * kr + fr) ∣ fr * gr - 1) :
    (30 * kr + fr) ∣ 30 * k + f ↔ (30 * kr + fr) ∣ k - f * gr * kr := by
  sorry

/-- THE WALL WALK on walls of thirty: a wing n = 30 k + f (n >= 7) is prime exactly when no prime block r
prime to 30 with r * r <= n lands on it, k + f m = 0 (mod r), m the turn sending 30 to 1 modulo r. -/
theorem wall_walk (k f : ℤ) (n : ℕ) (hn : (n : ℤ) = 30 * k + f) (h7 : 7 ≤ n)
    (hw : n % 30 = 1 ∨ n % 30 = 7 ∨ n % 30 = 11 ∨ n % 30 = 13 ∨
          n % 30 = 17 ∨ n % 30 = 19 ∨ n % 30 = 23 ∨ n % 30 = 29) :
    n.Prime ↔ ∀ r : ℕ, r.Prime → Nat.Coprime r 30 → r * r ≤ n →
      ∀ m : ℤ, (r : ℤ) ∣ 30 * m - 1 → ¬ (r : ℤ) ∣ k + f * m := by
  sorry

/-- THE WALK NAMES THE PRIMES: starting from nothing, reading only wings, its own blocks and the wall
law, the wall walk up to N names exactly the primes from 7 to N, in order. -/
theorem walk_names_the_primes (N : ℕ) :
    walk N = (List.range (N + 1)).filter (fun n => decide (7 ≤ n ∧ n.Prime)) := by
  sorry

/-- THE COUNT: for N >= 5, the walk's tally plus the three mirrors 2, 3, 5 is the number of primes up to N. -/
theorem walk_count (N : ℕ) (hN : 5 ≤ N) : (walk N).length + 3 = Nat.primeCounting N := by
  sorry
