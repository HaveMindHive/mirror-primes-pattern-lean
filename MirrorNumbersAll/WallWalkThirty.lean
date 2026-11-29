module

public import Mathlib
public import MirrorNumbersAll.FableImprovements

@[expose] public section

/-!
# The wall walk on walls of thirty, feeding itself (Turaq Rayn-McLean's method; 11-29-2026)

The walk starts with nothing. It steps along the seats 7, 8, 9, ... A seat is a wing of a wall of
thirty, n = 30 k + f with f one of 1, 7, 11, 13, 17, 19, 23, 29. The walk seats n when no block it has
already named, with r * r <= n, lands on n by the wall law: k + f m = 0 (mod r), where m turns 30 into 1
modulo r. Every seated wing becomes a block for the seats after it.

* `walk_names_the_primes` : the walk names exactly the primes from 7 to N, in order, and nothing else.
* `walk_count`            : the walk's tally plus the three mirrors 2, 3, 5 is the count of primes up to N.

The walk never asks whether a number is prime: it reads only wings, its own blocks and the wall law.
-/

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

namespace WallWalkThirty

theorem onWing_iff (n : ℕ) : onWing n = true ↔
    (n % 30 = 1 ∨ n % 30 = 7 ∨ n % 30 = 11 ∨ n % 30 = 13 ∨
     n % 30 = 17 ∨ n % 30 = 19 ∨ n % 30 = 23 ∨ n % 30 = 29) := by
  unfold onWing
  simp only [List.contains_eq_mem, decide_eq_true_eq, List.mem_cons, List.not_mem_nil, or_false]

/-- A prime block past 5 shares nothing with 30. -/
theorem coprime_thirty (r : ℕ) (hr : r.Prime) (h7 : 7 ≤ r) : Nat.Coprime 30 r := by
  rw [Nat.coprime_comm, Nat.Prime.coprime_iff_not_dvd hr]
  intro hd
  have := Nat.le_of_dvd (by norm_num) hd
  interval_cases r <;> revert hd hr <;> norm_num

/-- The wall law, read on the walk's own seats: a prime block r past 5 lands on n exactly when r divides n. -/
theorem lands_iff (r n : ℕ) (hr : r.Prime) (h7 : 7 ≤ r) : lands r n = true ↔ r ∣ n := by
  have hr1 : 1 < r := hr.one_lt
  have hn : 30 * (n / 30) + n % 30 = n := Nat.div_add_mod n 30
  unfold lands
  simp only [List.any_eq_true, List.mem_range, Bool.and_eq_true, beq_iff_eq]
  constructor
  · rintro ⟨m, -, hm, hl⟩
    have hm' : 30 * m ≡ 1 [MOD r] := by
      unfold Nat.ModEq; rw [hm, Nat.mod_eq_of_lt hr1]
    have hl' : n / 30 + n % 30 * m ≡ 0 [MOD r] := by
      unfold Nat.ModEq; rw [hl, Nat.zero_mod]
    have h1 : 30 * (n / 30 + n % 30 * m) ≡ 30 * 0 [MOD r] := hl'.mul_left 30
    have h2 : 30 * (n / 30) + n % 30 * (30 * m) ≡ 30 * (n / 30) + n % 30 * 1 [MOD r] :=
      Nat.ModEq.add_left _ (hm'.mul_left _)
    have e : 30 * (n / 30 + n % 30 * m) = 30 * (n / 30) + n % 30 * (30 * m) := by ring
    rw [e] at h1
    have h3 : n ≡ 0 [MOD r] := by
      rw [← hn]; simpa using h2.symm.trans h1
    exact Nat.modEq_zero_iff_dvd.1 h3
  · intro hd
    obtain ⟨m, hmr, hm⟩ := Nat.exists_mul_mod_eq_one_of_coprime (coprime_thirty r hr h7) hr1
    refine ⟨m, hmr, hm, ?_⟩
    have hm' : 30 * m ≡ 1 [MOD r] := by
      unfold Nat.ModEq; rw [hm, Nat.mod_eq_of_lt hr1]
    have h0 : m * n ≡ 0 [MOD r] := Nat.modEq_zero_iff_dvd.2 (dvd_mul_of_dvd_right hd m)
    have e : m * n = (30 * m) * (n / 30) + n % 30 * m := by
      conv_lhs => rw [← hn]
      ring
    have h2 : (30 * m) * (n / 30) + n % 30 * m ≡ 1 * (n / 30) + n % 30 * m [MOD r] :=
      Nat.ModEq.add_right _ (hm'.mul_right _)
    rw [e] at h0
    have h3 : n / 30 + n % 30 * m ≡ 0 [MOD r] := by simpa using h2.symm.trans h0
    exact h3

/-- The seat test of the walk, with the blocks being the primes from 7 below n. -/
theorem seat_test (n : ℕ) :
    (7 ≤ n ∧ onWing n = true ∧ ∀ r, r < n → 7 ≤ r → r.Prime → r * r ≤ n → lands r n = false) ↔
      (7 ≤ n ∧ n.Prime) := by
  constructor
  · rintro ⟨h7, hw, hall⟩
    refine ⟨h7, ?_⟩
    have hcop := FableImprovements.seat_thirty_coprime n ((onWing_iff n).1 hw)
    rw [FableImprovements.walk_width 30 n hcop (by omega)]
    intro r hr hrW hrr hd
    have hr7 : 7 ≤ r := by
      by_contra hlt
      have h2 := hr.two_le
      interval_cases r <;> revert hrW hr <;> norm_num
    have hrn : r < n := by nlinarith [hr.two_le]
    have := hall r hrn hr7 hr hrr
    rw [(lands_iff r n hr hr7).2 hd] at this
    exact Bool.noConfusion this
  · rintro ⟨h7, hp⟩
    refine ⟨h7, (onWing_iff n).2 (FableImprovements.prime_seat_thirty n hp h7), ?_⟩
    intro r _ hr7 hr hrr
    by_contra hl
    have hd := (lands_iff r n hr hr7).1 (by simpa using hl)
    rcases (Nat.dvd_prime hp).1 hd with h | h
    · omega
    · subst h; nlinarith

/-- THE WALK NAMES THE PRIMES: starting from nothing, the wall walk up to N names exactly the primes from
7 to N, in order. -/
theorem walk_names_the_primes (N : ℕ) :
    walk N = (List.range (N + 1)).filter (fun n => decide (7 ≤ n ∧ n.Prime)) := by
  induction N with
  | zero => rfl
  | succ N ih =>
    rw [List.range_succ, List.filter_append, ← ih]
    have key : (decide (7 ≤ N + 1) && onWing (N + 1) &&
        (walk N).all (fun r => !decide (r * r ≤ N + 1) || !lands r (N + 1))) =
        decide (7 ≤ N + 1 ∧ (N + 1).Prime) := by
      rw [Bool.eq_iff_iff]
      simp only [Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true]
      rw [← seat_test (N + 1)]
      rw [ih]
      simp only [List.mem_filter, List.mem_range, decide_eq_true_eq, Bool.or_eq_true,
        Bool.not_eq_true', decide_eq_false_iff_not, not_le]
      constructor
      · rintro ⟨⟨h7, hw⟩, hall⟩
        refine ⟨h7, hw, fun r hrn hr7 hr hrr => ?_⟩
        rcases hall r ⟨by omega, hr7, hr⟩ with h | h
        · omega
        · exact h
      · rintro ⟨h7, hw, hall⟩
        refine ⟨⟨h7, hw⟩, fun r ⟨hrn, hr7, hr⟩ => ?_⟩
        by_cases hrr : r * r ≤ N + 1
        · exact Or.inr (hall r (by nlinarith [hr.two_le]) hr7 hr hrr)
        · exact Or.inl (by omega)
    show (if _ then _ else _) = _
    rw [key]
    by_cases hc : 7 ≤ N + 1 ∧ (N + 1).Prime
    · simp [hc]
    · simp only [List.filter_cons, List.filter_nil, decide_eq_false hc, Bool.false_eq_true,
        ite_false, List.append_nil]

/-- THE COUNT: for N >= 5, the walk's tally plus the three mirrors 2, 3, 5 is the number of primes up to N. -/
theorem walk_count (N : ℕ) (hN : 5 ≤ N) : (walk N).length + 3 = Nat.primeCounting N := by
  induction N, hN using Nat.le_induction with
  | base => rfl
  | succ N hN ih =>
    have e1 : Nat.primeCounting (N + 1) =
        Nat.primeCounting N + if (N + 1).Prime then 1 else 0 := by
      simp only [Nat.primeCounting, Nat.primeCounting']
      rw [Nat.count_succ]
    rw [e1, ← ih, walk_names_the_primes, walk_names_the_primes, List.range_succ,
      List.filter_append, List.length_append]
    by_cases hp : (N + 1).Prime
    · have h7 : 7 ≤ N + 1 := by
        by_contra h
        have : N + 1 = 6 := by omega
        rw [this] at hp; norm_num at hp
      simp [hp, h7]
    · simp [hp]

end WallWalkThirty
