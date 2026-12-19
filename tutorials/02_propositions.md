# Tutorial 2: Propositions & Tactics (`Ex02_Propositions.lean`)

Under the **Curry-Howard correspondence**, logical connectives map directly to types:

- **Implication (`P → Q`)** is a function from a proof of `P` to a proof of `Q`. Proving `Q` from `hp : P` and `hpq : P → Q` is just function application: `hpq hp`.
- **Conjunction (`P ∧ Q`)** is a pair of proofs. Construct one with `⟨hp, hq⟩` and project components with `h.1` and `h.2`.
- **Disjunction (`P ∨ Q`)** is a tagged union (`Or.inl` or `Or.inr`). In tactic mode (`by ...`), `cases h with` splits the proof into the two possible branches.
