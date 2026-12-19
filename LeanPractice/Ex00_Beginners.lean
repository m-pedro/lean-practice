namespace Ex00

/-!
# Ex00: Absolute Beginners Guide to Lean 4

Lean 4 is both a **functional programming language** and a **proof assistant**.
You write code and prove mathematical facts about it in the same file.

## Common Abbreviations & Vocabulary
- `def`  = definition (a value or function)
- `Nat`  = natural numbers (0, 1, 2, 3, ... — never negative)
- `Int`  = integers (..., -2, -1, 0, 1, 2, ...)
- `Bool` = boolean (`true` or `false`)
- `Prop` = proposition (a true/false mathematical statement you can prove)
- `rfl`  = reflexivity ("both sides simplify to the exact same thing")
- `rw`   = rewrite (replace one side of an equality with the other)
- `h`    = hypothesis (a common name for an assumed fact, e.g. `h : P`)
- `ih`   = induction hypothesis (the assumed case inside an `induction` proof)
- `α, β` = generic type variables (like `T`, `U` in TypeScript/Rust/Java)
- `by`   = enter **tactic mode** (write a proof step-by-step)
- `sorry`= placeholder for an unfinished proof (makes Lean skip checking it with a warning)
-/

-- 1. Values and Types (`name : Type := value`)
def answer : Nat := 42
def greeting : String := "Hello, Lean!"
def isFun : Bool := true

-- 2. Functions (arguments are separated by spaces, no parentheses needed)
def addOne (n : Nat) : Nat :=
  n + 1

def add (a b : Nat) : Nat :=
  a + b

-- 3. Inspecting expressions (hover in VS Code or run `lake build` to see output)
#check answer         -- Nat
#check add            -- Nat → Nat → Nat
#eval addOne 41       -- 42
#eval add 2 3         -- 5

-- 4. Your first theorems
-- `rfl` (reflexivity) proves any equality where both sides compute to the same value.
theorem one_plus_one : 1 + 1 = 2 :=
  rfl

theorem addOne_five : addOne 5 = 6 :=
  rfl

-- 5. Tactic mode (`by`)
-- Instead of a single expression, `by` lets you build a proof step-by-step.
theorem add_example : add 2 3 = 5 := by
  rfl

-- 6. Using a hypothesis (`h`) with `rw` (rewrite)
-- If we assume `h : a = b`, we can rewrite `a` into `b` in the goal.
theorem rewrite_example (a b : Nat) (h : a = b) : a + 1 = b + 1 := by
  rw [h]

end Ex00
