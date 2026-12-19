# Tutorial 1: Functions, Types & `rfl` (`Ex01_Basics.lean`)

In Lean 4, programs and mathematical proofs live in the same language. A theorem's statement is a **type**, and its proof is a **value** of that type.

## Key Concepts

- **Definitional equality (`rfl`)**: Lean automatically reduces expressions by unfolding definitions. Because `double 2` reduces to `2 + 2` which reduces to `4`, `rfl` ("reflexivity") proves `double 2 = 4` immediately.
- **Definition of `Nat.add`**: Addition on `Nat` is defined by recursion on its *second* argument, so `n + 0 = n` holds by `rfl` (whereas `0 + n = n` requires induction).
- **Proof terms**: Existing library theorems like `Nat.add_comm a b` can be passed directly as proof values without entering tactic mode.
