namespace Ex04

/-- A custom polymorphic linked list. -/
inductive MyList (α : Type) where
  | nil : MyList α
  | cons : α → MyList α → MyList α
  deriving Repr, DecidableEq

def append : MyList α → MyList α → MyList α
  | .nil, ys => ys
  | .cons x xs, ys => .cons x (append xs ys)

def reverse : MyList α → MyList α
  | .nil => .nil
  | .cons x xs => append (reverse xs) (.cons x .nil)

/-- Appending `nil` on the right leaves the list unchanged. -/
theorem append_nil (xs : MyList α) : append xs .nil = xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rw [append, ih]

/-- List append is associative. -/
theorem append_assoc (xs ys zs : MyList α) :
    append (append xs ys) zs = append xs (append ys zs) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rw [append, append, append, ih]

/-- Reversing an appended list reverses the order of the two halves. -/
theorem reverse_append (xs ys : MyList α) :
    reverse (append xs ys) = append (reverse ys) (reverse xs) := by
  induction xs with
  | nil =>
    rw [append, reverse, append_nil]
  | cons x xs ih =>
    rw [append, reverse, reverse, ih, append_assoc]

/-- Reversing a list twice returns the original list. -/
theorem reverse_reverse (xs : MyList α) : reverse (reverse xs) = xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rw [reverse, reverse_append, ih]
    rfl

end Ex04
