# Tutorial 4: Custom Lists & Structural Induction (`Ex04_Lists.lean`)

`inductive` lets you define your own algebraic data types, such as a polymorphic linked list `MyList α` with constructors `.nil` and `.cons x xs`.

## Proving Properties of Recursive Functions

To prove `reverse (reverse xs) = xs`, structural induction on `xs` breaks the proof into:

1. **Base case (`.nil`)**: Holds directly by `rfl`.
2. **Inductive step (`.cons x xs`)**: Requires helper lemmas—first `append_nil`, then `append_assoc`, then `reverse_append`—before `rw [reverse, reverse_append, ih]` closes the main theorem.

Building small, reusable helper lemmas and chaining them with `rw` is the core workflow for structural proofs in Lean 4.
