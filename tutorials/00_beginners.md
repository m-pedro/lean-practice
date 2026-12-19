# Tutorial 0: Absolute Beginners (`Ex00_Beginners.lean`)

If you have never seen Lean 4 before, start here. Lean is both a programming language and a theorem prover—when `lake build` succeeds with no errors, every theorem in your file is mathematically guaranteed to be true.

## The Simplest Building Blocks

1. **Values & Types (`:`)**: Every value has a type, written `name : Type := value`.
   ```lean
   def answer : Nat := 42
   ```
2. **Functions**: Arguments are separated by spaces—write `add 2 3`, not `add(2, 3)`.
3. **Interactive Commands (`#check`, `#eval`)**:
   - `#check expr` prints the **type** of an expression.
   - `#eval expr` **runs** the expression and prints its result.
4. **Theorems (`theorem`)**: Just like `def`, except the type is a mathematical statement (`Prop`) and the body is its proof.
   ```lean
   theorem one_plus_one : 1 + 1 = 2 :=
     rfl
   ```

## Common Abbreviations Cheat Sheet

| Abbreviation | Stands For | Meaning |
| :--- | :--- | :--- |
| `def` | definition | Defines a constant or function |
| `Nat` | natural number | Non-negative integers: `0, 1, 2, ...` |
| `Prop` | proposition | A mathematical statement that can be proved |
| `rfl` | reflexivity | Proves `x = x` (or anything that computes to the same value) |
| `by` | tactic mode | Starts a step-by-step proof block |
| `rw` | rewrite | Substitutes an equality `a = b` into the current goal |
| `h` / `hp` | hypothesis | Conventional variable name for an assumed fact |
| `ih` | induction hypothesis | The assumed smaller case inside an `induction` proof |
| `sorry` | placeholder | Temporarily skips a proof (emits a compiler warning) |
