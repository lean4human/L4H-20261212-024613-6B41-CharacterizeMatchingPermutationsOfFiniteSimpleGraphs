import Mathlib

def wishpool_target_prop : Prop :=
  let matchingCount : (v : ℕ) → SimpleGraph (Fin v) → ℕ → ℕ :=
    fun v G k =>
      Nat.card { M : Finset (Fin v × Fin v) //
        M.card = k ∧
        (∀ e ∈ M, e.1 < e.2 ∧ G.Adj e.1 e.2) ∧
        (∀ e ∈ M, ∀ f ∈ M, e ≠ f →
          e.1 ≠ f.1 ∧ e.1 ≠ f.2 ∧ e.2 ≠ f.1 ∧ e.2 ≠ f.2) }
  ∃ classify : List ℕ → Bool,
    Computable classify ∧
      ∀ (n : ℕ) (π : Equiv.Perm (Fin (n + 1))),
        classify (List.ofFn (fun i => (π i).val + 1)) = true ↔
          ∃ (v : ℕ) (G : SimpleGraph (Fin v)),
            0 < matchingCount v G (n + 1) ∧
            matchingCount v G (n + 2) = 0 ∧
            ∀ i j : Fin (n + 1), i ≤ j →
              matchingCount v G ((π i).val + 1) ≤ matchingCount v G ((π j).val + 1)
