namespace Ex03

/-- Proving `0 + n = n` by structural induction on `Nat`. -/
theorem zero_add_left (n : Nat) : 0 + n = n := by
  induction n with
  | zero => rfl
  | succ k ih =>
    rw [Nat.add_succ, ih]

/-- Recursive sum of natural numbers from 0 to n. -/
def sumTo : Nat → Nat
  | 0 => 0
  | n + 1 => (n + 1) + sumTo n

theorem sumTo_three : sumTo 3 = 6 :=
  rfl

end Ex03
