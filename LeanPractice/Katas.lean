import LeanPractice.Ex04_Lists

namespace Katas

open Ex04

/-! ## Part 1: Propositional Logic -/

/-- Kata 1: Transitivity of implication.
    Hint: Use `intro` (or a direct proof term `fun hp => ...`). -/
theorem imp_trans (P Q R : Prop) (hpq : P → Q) (hqr : Q → R) : P → R := by
  sorry

/-- Kata 2: Conjunction distributes over disjunction.
    Hint: Use `cases h.2 with` to split `Q ∨ R`, then `Or.inl` / `Or.inr`. -/
theorem and_or_distrib_left (P Q R : Prop) (h : P ∧ (Q ∨ R)) :
    (P ∧ Q) ∨ (P ∧ R) := by
  sorry

/-! ## Part 2: Nat Structural Induction -/

/-- Kata 3: Associativity of Nat addition.
    Hint: Do `induction c with` and use `rw [Nat.add_succ, ih]`. -/
theorem add_assoc_proof (a b c : Nat) : (a + b) + c = a + (b + c) := by
  sorry

/-- Kata 4: Zero times any natural number is zero.
    Hint: Do `induction n with` and use `rw [Nat.mul_succ, ih]`. -/
theorem mul_zero_left (n : Nat) : 0 * n = 0 := by
  sorry

/-! ## Part 3: Custom Lists (`Ex04.MyList`) -/

def myLength : MyList α → Nat
  | .nil => 0
  | .cons _ xs => myLength xs + 1

/-- Kata 5: Length of an appended list equals the sum of the lengths.
    Hint: Do `induction xs with` and use `rw [append, myLength, myLength, ih, Nat.add_right_comm]`
    (or `Nat.add_assoc`). -/
theorem length_append (xs ys : MyList α) :
    myLength (append xs ys) = myLength xs + myLength ys := by
  sorry

/-- Kata 6: Reversing a list preserves its length.
    Hint: Use `induction xs with` and `length_append`. -/
theorem length_reverse (xs : MyList α) :
    myLength (reverse xs) = myLength xs := by
  sorry

end Katas
