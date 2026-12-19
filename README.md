# lean-practice

Hands-on **Lean 4** exercises and short tutorials built with `lake` and zero external dependencies. Running `lake build` machine-verifies every theorem.

- **Lean 4 Docs:** https://lean-lang.org/documentation/
- **Theorem Proving in Lean 4:** https://lean-lang.org/theorem_proving_in_lean4/

## Exercises & Tutorials

1. **`Ex01_Basics.lean`** ([Tutorial](tutorials/01_basics.md)): Functions, types, `rfl`, and `Nat` arithmetic.
2. **`Ex02_Propositions.lean`** ([Tutorial](tutorials/02_propositions.md)): Logical connectives (`→`, `∧`, `∨`) and basic tactics (`cases`, `exact`).
3. **`Ex03_Induction.lean`** ([Tutorial](tutorials/03_induction.md)): Structural induction on `Nat`, recursive functions, and `rw`.
4. **`Ex04_Lists.lean`** ([Tutorial](tutorials/04_lists.md)): Custom polymorphic lists (`MyList`), append associativity, and reverse involution.

## Setup & Verification

```bash
lake build
```

## Project Structure

```text
lean-practice/
├── lakefile.toml
├── lean-toolchain
├── LeanPractice.lean              # Root module importing all exercises
├── LeanPractice/
│   ├── Ex01_Basics.lean
│   ├── Ex02_Propositions.lean
│   ├── Ex03_Induction.lean
│   └── Ex04_Lists.lean
└── tutorials/
    ├── 01_basics.md
    ├── 02_propositions.md
    ├── 03_induction.md
    └── 04_lists.md
```
