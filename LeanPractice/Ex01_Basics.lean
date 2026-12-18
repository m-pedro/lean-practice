namespace Ex01

def double (n : Nat) : Nat :=
  n + n

/-- Definitional equality checked directly by `rfl`. -/
theorem double_two : double 2 = 4 :=
  rfl

/-- `n + 0 = n` holds by definition of `Nat.add` in Lean 4. -/
theorem add_zero_right (n : Nat) : n + 0 = n :=
  rfl

/-- Using a standard library theorem directly as a proof term. -/
theorem add_comm_example (a b : Nat) : a + b = b + a :=
  Nat.add_comm a b

end Ex01
