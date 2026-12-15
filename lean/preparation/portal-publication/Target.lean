import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Range
import Mathlib.Data.Nat.Prime.Basic

def gardenRainbow478 (n : ℕ) (c : ℕ → Fin 4) : Prop :=
  ∃ a d : ℕ, a < n ∧ 0 < d ∧ d < n ∧
    ∀ i j : ℕ, i < j → j < 4 →
      c ((a + i * d) % n) ≠ c ((a + j * d) % n)

def wishpool_target_prop : Prop :=
  ∃ N : ℕ, 5 ≤ N ∧ ∀ p : ℕ, N ≤ p → Nat.Prime p →
    ∀ c : ℕ → Fin 4,
      (∀ b : Fin 4, let s := ((Finset.range p).filter (fun x => c x = b)).card
                    s = p / 4 ∨ s = (p + 3) / 4) →
      gardenRainbow478 p c
