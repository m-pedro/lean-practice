namespace Ex02

/-- Modus ponens: applying an implication is just function application. -/
theorem modus_ponens (P Q : Prop) (hp : P) (hpq : P → Q) : Q :=
  hpq hp

/-- Conjunction commutativity using anonymous constructor syntax `⟨..., ...⟩`. -/
theorem and_comm_proof (P Q : Prop) (h : P ∧ Q) : Q ∧ P :=
  ⟨h.2, h.1⟩

/-- Disjunction commutativity using the `cases` tactic. -/
theorem or_comm_proof (P Q : Prop) (h : P ∨ Q) : Q ∨ P := by
  cases h with
  | inl hp => exact Or.inr hp
  | inr hq => exact Or.inl hq

end Ex02
