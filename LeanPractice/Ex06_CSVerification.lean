namespace Ex06

/-- Inductive specification: a list of natural numbers is sorted in non-decreasing order. -/
inductive Sorted : List Nat → Prop where
  | nil : Sorted []
  | single (x : Nat) : Sorted [x]
  | cons {x y : Nat} {xs : List Nat} (hxy : x ≤ y) (h : Sorted (y :: xs)) :
      Sorted (x :: y :: xs)

/-- Insert `x` into a sorted list while preserving order. -/
def insert (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys =>
    if x ≤ y then
      x :: y :: ys
    else
      y :: insert x ys

/-- Insertion sort on `List Nat`. -/
def insertionSort : List Nat → List Nat
  | [] => []
  | x :: xs => insert x (insertionSort xs)

/-- Concrete test case checked by computation. -/
theorem sort_example : insertionSort [3, 1, 4, 1, 5] = [1, 1, 3, 4, 5] :=
  rfl

/-- Helper: inserting `x` into a sorted list produces a sorted list. -/
theorem insert_sorted (x : Nat) (xs : List Nat) (h : Sorted xs) :
    Sorted (insert x xs) := by
  induction h with
  | nil =>
    exact Sorted.single x
  | single y =>
    by_cases hxy : x ≤ y
    · rw [insert, ite_eq_left hxy]
      exact Sorted.cons hxy (Sorted.single y)
    · rw [insert, ite_eq_right hxy]
      have hyx : y ≤ x := Nat.le_of_not_le hxy
      exact Sorted.cons hyx (Sorted.single x)
  | @cons y z ys hyz hys ih =>
    by_cases hxy : x ≤ y
    · rw [insert, ite_eq_left hxy]
      exact Sorted.cons hxy (Sorted.cons hyz hys)
    · rw [insert, ite_eq_right hxy]
      have hyx : y ≤ x := Nat.le_of_not_le hxy
      by_cases hxz : x ≤ z
      · rw [insert, ite_eq_left hxz] at ih ⊢
        exact Sorted.cons hyx ih
      · rw [insert, ite_eq_right hxz] at ih ⊢
        exact Sorted.cons hyz ih

/-- Main theorem: `insertionSort xs` is always sorted, for every `xs : List Nat`. -/
theorem insertionSort_sorted (xs : List Nat) : Sorted (insertionSort xs) := by
  induction xs with
  | nil => exact Sorted.nil
  | cons x xs ih =>
    rw [insertionSort]
    exact insert_sorted x (insertionSort xs) ih

/-- Helper: inserting an element increases the list length by 1. -/
theorem insert_length (x : Nat) (xs : List Nat) :
    (insert x xs).length = xs.length + 1 := by
  induction xs with
  | nil => rfl
  | cons y ys ih =>
    by_cases hxy : x ≤ y
    · rw [insert, ite_eq_left hxy]
      rfl
    · rw [insert, ite_eq_right hxy]
      simp [ih]

/-- Preservation theorem: `insertionSort` preserves the length of any input list. -/
theorem insertionSort_length (xs : List Nat) :
    (insertionSort xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rw [insertionSort, insert_length, ih]
    rfl

end Ex06
