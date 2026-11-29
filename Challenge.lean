module
/-
Challenge.lean (TRUSTED, Mathlib-only): Turaq Rayn-McLean's laws between consecutive primes (the hand-off,
the centre and half gap, the hop) and the walk that names the primes from 2 and 3 alone. The walk is
defined here in full (onWing, wallOf, lands, walk); the Solution must define it identically. Each
statement has proof `sorry`; Solution.lean proves them from MirrorNumbersAll.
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

/-- THE HAND-OFF: for primes 3 < p < q = p + 2h, the split hands each small mirror to exactly one of
its centre p + h and its half gap h: one of the two is even, and exactly one is on the 3-mirror. -/
theorem hand_off_primes (p q h : ℕ) (hp : p.Prime) (hq : q.Prime) (h3 : 3 < p) (hh : q = p + 2 * h) :
    (((p + h) % 2 = 0) ↔ ¬ (h % 2 = 0)) ∧ (((p + h) % 3 = 0) ↔ ¬ (h % 3 = 0)) := by
  sorry

/-- ONE HAND-OFF FOR EVERY BLOCK: for primes p < q = p + 2h with centre p + h, and any prime block r other
than p and q, the centre sits on neither mirror seat of the half gap: it is neither h nor -h modulo r. -/
theorem hand_off_every_block (p q h r : ℕ) (hp : p.Prime) (hq : q.Prime) (hh : q = p + 2 * h)
    (hr : r.Prime) (hrp : r ≠ p) (hrq : r ≠ q) :
    ¬ (((p + h : ℕ) : ℤ) ≡ h [ZMOD r]) ∧ ¬ (((p + h : ℕ) : ℤ) ≡ -(h : ℤ) [ZMOD r]) := by
  sorry

/-- THE CENTRE FIXES THE HALF GAP: for primes 3 < p < q = p + 2h with centre m = p + h, the seat of the
centre on the 2- and 3-mirrors fixes the seat of the half gap. -/
theorem centre_fixes_half_gap (p q h m : ℕ) (hp : p.Prime) (hq : q.Prime) (h3 : 3 < p)
    (hh : q = p + 2 * h) (hm : m = p + h) :
    (m % 6 = 0 → h % 2 = 1 ∧ h % 3 ≠ 0) ∧
    (m % 2 = 1 ∧ m % 3 = 0 → h % 2 = 0 ∧ h % 3 ≠ 0) ∧
    (m % 2 = 0 ∧ m % 3 ≠ 0 → h % 2 = 1 ∧ h % 3 = 0) ∧
    (m % 2 = 1 ∧ m % 3 ≠ 0 → h % 6 = 0) := by
  sorry

/-- THE HOP AND THE HAND-OFF ARE ONE: for primes 3 < p < q = p + 2h, the half gap is h = 3w + 2s with
s in {-1, 0, 1}; w is even exactly when the centre is odd, and s = 0 exactly when the centre is off the
3-mirror. -/
theorem hop_and_hand_off (p q h : ℕ) (hp : p.Prime) (hq : q.Prime) (h3 : 3 < p) (hpq : p < q)
    (hh : q = p + 2 * h) :
    ∃ w s : ℤ, (s = -1 ∨ s = 0 ∨ s = 1) ∧ (h : ℤ) = 3 * w + 2 * s ∧
      (w % 2 = 0 ↔ (p + h) % 2 = 1) ∧ (s = 0 ↔ (p + h) % 3 ≠ 0) := by
  sorry

/-- THE WALL LAW: a prime block r = 6 kr + fr (r >= 5, fr = +-1) closes the seat 6k + f exactly when
k = f fr kr (mod r): each block reads the seats it closes from its own wall index. -/
theorem wall_law (r : ℕ) (hr : r.Prime) (h5 : 5 ≤ r) (kr fr k f : ℤ) (hfr : fr * fr = 1)
    (hrr : (r : ℤ) = 6 * kr + fr) :
    (r : ℤ) ∣ 6 * k + f ↔ (r : ℤ) ∣ k - f * fr * kr := by
  sorry

/-- THE WALK NAMES THE PRIMES: run from 2 and 3 alone, laying each seat it names as a block, the walk up
to N names exactly the primes from 5 to N, in order. -/
theorem walk_names_the_primes (N : ℕ) :
    walk N = (List.range (N + 1)).filter (fun n => decide (5 ≤ n ∧ n.Prime)) := by
  sorry

/-- THE COUNT: for N >= 3, the seats the walk names up to N, plus the mirrors 2 and 3, are every prime up to N. -/
theorem walk_count (N : ℕ) (hN : 3 ≤ N) : (walk N).length + 2 = Nat.primeCounting N := by
  sorry
