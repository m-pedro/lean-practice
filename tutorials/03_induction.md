# Tutorial 3: Recursion & Induction (`Ex03_Induction.lean`)

Because `Nat` is defined inductively with two constructors (`Nat.zero` and `Nat.succ`), proving a property for all natural numbers uses the `induction` tactic:

```lean
induction n with
| zero => rfl
| succ k ih =>
  rw [Nat.add_succ, ih]
```

## `rw` vs. `simp`

- **`rw [thm]`** applies a single targeted rewrite rule once. It is predictable and avoids infinite rewrite loops.
- **`simp`** searches a database of simplification lemmas automatically—powerful, but can loop if you pass a lemma that conflicts with a built-in default rule (such as `Nat.add_succ` alongside `Nat.succ_eq_add_one`).
