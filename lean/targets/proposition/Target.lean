import Mathlib

def wishpool_target_prop : Prop :=
  ∃ c : ℕ, ∀ k : ℕ,
    ∃ m : ℕ, 0 < m ∧
      ∃ p : Fin m → Fin m → Prop,
        (∀ x, ¬ p x x) ∧
        (∀ x y z, p x y → p y z → p x z) ∧
        (∃ d : ℕ, 0 < d ∧ d < c ∧
          ∃ ranks : Fin d → Equiv.Perm (Fin m),
            ∃ decode : (Fin d → Bool) → Bool,
              ∀ x y, x ≠ y →
                (p x y ↔ decode (fun i => decide (ranks i x < ranks i y)) = true)) ∧
        (∀ t : ℕ, ∀ domains : Fin t → Finset (Fin m),
          ∀ ranks : Fin t → Equiv.Perm (Fin m),
            (∀ x y, ∃ i, x ∈ domains i ∧ y ∈ domains i) →
            (∀ x y, p x y ↔
              ∀ i, x ∈ domains i → y ∈ domains i → ranks i x < ranks i y) →
            k * m < Finset.univ.sum (fun i : Fin t => (domains i).card))
