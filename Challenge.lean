module
/-
Challenge.lean (TRUSTED, Mathlib-only): Turaq Rayn-McLean's wall walk on walls of 6. The walk is defined
here in full (onWing, wallOf, lands, walk); the Solution must define it identically. Each statement has
proof `sorry`; Solution.lean proves them from MirrorNumbersAll.
-/
public import Mathlib

@[expose] public section

/-- A wing of a wall of 6: n = 6k + 1 or n = 6k - 1. -/
def onWing (n : ℕ) : Bool := n % 6 == 1 || n % 6 == 5

/-- The wall and facing of a seat: n = 6k + f with f = +1 or -1. -/
def wallOf (n : ℕ) : ℤ × ℤ := if n % 6 = 1 then ((n / 6 : ℕ), 1) else ((n / 6 : ℕ) + 1, -1)

/-- The wall law: block r = 6 kr + fr lands on the seat n = 6k + f when k = f fr kr (mod r). -/
def lands (r n : ℕ) : Bool :=
  ((wallOf n).1 - (wallOf n).2 * (wallOf r).2 * (wallOf r).1) % (r : ℤ) == 0

/-- The wall walk up to N, from 2 and 3 alone: the seats it has named, in order. -/
def walk : ℕ → List ℕ
  | 0 => []
  | N + 1 =>
    if decide (5 ≤ N + 1) && onWing (N + 1) &&
        (walk N).all (fun r => !decide (r * r ≤ N + 1) || !lands r (N + 1))
    then walk N ++ [N + 1] else walk N

/-- THE WALL LAW: a prime block r = 6 kr + fr (r >= 5, fr = +-1) closes the seat 6k + f exactly when
k = f fr kr (mod r). -/
theorem wall_law (r : ℕ) (hr : r.Prime) (h5 : 5 ≤ r) (kr fr k f : ℤ) (hfr : fr * fr = 1)
    (hrr : (r : ℤ) = 6 * kr + fr) :
    (r : ℤ) ∣ 6 * k + f ↔ (r : ℤ) ∣ k - f * fr * kr := by
  sorry

/-- THE WALL WALK: a seat n = 6k + f (f = +-1, n >= 5) is prime exactly when no prime block
r = 6 kr + fr (r >= 5, r * r <= n) has k = f fr kr (mod r). -/
theorem wall_walk (k f : ℤ) (hf : f = 1 ∨ f = -1) (n : ℕ) (hn : (n : ℤ) = 6 * k + f) (h5 : 5 ≤ n) :
    n.Prime ↔ ∀ r : ℕ, r.Prime → 5 ≤ r → r * r ≤ n →
      ∀ kr fr : ℤ, fr * fr = 1 → (r : ℤ) = 6 * kr + fr → ¬ (r : ℤ) ∣ k - f * fr * kr := by
  sorry

/-- THE WALK NAMES THE PRIMES: run from 2 and 3 alone, laying each seat it names as a block, the wall
walk up to N names exactly the primes from 5 to N, in order. -/
theorem walk_names_the_primes (N : ℕ) :
    walk N = (List.range (N + 1)).filter (fun n => decide (5 ≤ n ∧ n.Prime)) := by
  sorry

/-- THE COUNT: for N >= 3, the seats the walk names up to N, plus the mirrors 2 and 3, are every prime up to N. -/
theorem walk_count (N : ℕ) (hN : 3 ≤ N) : (walk N).length + 2 = Nat.primeCounting N := by
  sorry
