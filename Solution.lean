module
/-
Solution.lean (UNTRUSTED): the statements of Challenge.lean, verbatim, each proved by the MirrorNumbersAll
library (PrimeHandOff, FableImprovements, WallWalkSix). The walk's definitions come from WallWalkSix.
-/
public import Mathlib
public import MirrorNumbersAll.PrimeHandOff
public import MirrorNumbersAll.FableImprovements
public import MirrorNumbersAll.WallWalkSix

@[expose] public section

/-- THE HAND-OFF: for primes 3 < p < q = p + 2h, the split hands each small mirror to exactly one of
its centre p + h and its half gap h: one of the two is even, and exactly one is on the 3-mirror. -/
theorem hand_off_primes (p q h : ℕ) (hp : p.Prime) (hq : q.Prime) (h3 : 3 < p) (hh : q = p + 2 * h) :
    (((p + h) % 2 = 0) ↔ ¬ (h % 2 = 0)) ∧ (((p + h) % 3 = 0) ↔ ¬ (h % 3 = 0)) :=
  PrimeHandOff.hand_off_primes p q h hp hq h3 hh

/-- ONE HAND-OFF FOR EVERY BLOCK: for primes p < q = p + 2h with centre p + h, and any prime block r other
than p and q, the centre sits on neither mirror seat of the half gap: it is neither h nor -h modulo r. -/
theorem hand_off_every_block (p q h r : ℕ) (hp : p.Prime) (hq : q.Prime) (hh : q = p + 2 * h)
    (hr : r.Prime) (hrp : r ≠ p) (hrq : r ≠ q) :
    ¬ (((p + h : ℕ) : ℤ) ≡ h [ZMOD r]) ∧ ¬ (((p + h : ℕ) : ℤ) ≡ -(h : ℤ) [ZMOD r]) :=
  FableImprovements.hand_off_every_block p q h r hp hq hh hr hrp hrq

/-- THE CENTRE FIXES THE HALF GAP: for primes 3 < p < q = p + 2h with centre m = p + h, the seat of the
centre on the 2- and 3-mirrors fixes the seat of the half gap. -/
theorem centre_fixes_half_gap (p q h m : ℕ) (hp : p.Prime) (hq : q.Prime) (h3 : 3 < p)
    (hh : q = p + 2 * h) (hm : m = p + h) :
    (m % 6 = 0 → h % 2 = 1 ∧ h % 3 ≠ 0) ∧
    (m % 2 = 1 ∧ m % 3 = 0 → h % 2 = 0 ∧ h % 3 ≠ 0) ∧
    (m % 2 = 0 ∧ m % 3 ≠ 0 → h % 2 = 1 ∧ h % 3 = 0) ∧
    (m % 2 = 1 ∧ m % 3 ≠ 0 → h % 6 = 0) :=
  PrimeHandOff.centre_fixes_half_gap p q h m hp hq h3 hh hm

/-- THE HOP AND THE HAND-OFF ARE ONE: for primes 3 < p < q = p + 2h, the half gap is h = 3w + 2s with
s in {-1, 0, 1}; w is even exactly when the centre is odd, and s = 0 exactly when the centre is off the
3-mirror. -/
theorem hop_and_hand_off (p q h : ℕ) (hp : p.Prime) (hq : q.Prime) (h3 : 3 < p) (hpq : p < q)
    (hh : q = p + 2 * h) :
    ∃ w s : ℤ, (s = -1 ∨ s = 0 ∨ s = 1) ∧ (h : ℤ) = 3 * w + 2 * s ∧
      (w % 2 = 0 ↔ (p + h) % 2 = 1) ∧ (s = 0 ↔ (p + h) % 3 ≠ 0) :=
  FableImprovements.hop_and_hand_off p q h hp hq h3 hpq hh

/-- THE WALL LAW: a prime block r = 6 kr + fr (r >= 5, fr = +-1) closes the seat 6k + f exactly when
k = f fr kr (mod r): each block reads the seats it closes from its own wall index. -/
theorem wall_law (r : ℕ) (hr : r.Prime) (h5 : 5 ≤ r) (kr fr k f : ℤ) (hfr : fr * fr = 1)
    (hrr : (r : ℤ) = 6 * kr + fr) :
    (r : ℤ) ∣ 6 * k + f ↔ (r : ℤ) ∣ k - f * fr * kr :=
  PrimeHandOff.wall_law_prime r hr h5 kr fr k f hfr hrr

/-- THE WALK NAMES THE PRIMES: run from 2 and 3 alone, laying each seat it names as a block, the walk up
to N names exactly the primes from 5 to N, in order. -/
theorem walk_names_the_primes (N : ℕ) :
    walk N = (List.range (N + 1)).filter (fun n => decide (5 ≤ n ∧ n.Prime)) :=
  WallWalkSix.walk_names_the_primes N

/-- THE COUNT: for N >= 3, the seats the walk names up to N, plus the mirrors 2 and 3, are every prime up to N. -/
theorem walk_count (N : ℕ) (hN : 3 ≤ N) : (walk N).length + 2 = Nat.primeCounting N :=
  WallWalkSix.walk_count N hN

#print axioms hand_off_primes
#print axioms hand_off_every_block
#print axioms centre_fixes_half_gap
#print axioms hop_and_hand_off
#print axioms wall_law
#print axioms walk_names_the_primes
#print axioms walk_count
