import Mathlib.NumberTheory.FrobeniusNumber

/-- The realizability clause in §5 of Vélez Caicedo and Cadavid, arXiv:2611.14316v1. -/
def wishpool_target_prop : Prop :=
  ∀ (T : AddSubmonoid ℕ), (↑T : Set ℕ)ᶜ.Finite →
    ∃ (M : ℕ) (S : Finset ℕ), 0 < M ∧ S.Nonempty ∧
      (∀ s ∈ S, 0 < s) ∧ S.sup id = M ∧ S.gcd id = 1 ∧
      AddSubmonoid.closure
        ({M} ∪ (fun s => M - s) '' (↑S : Set ℕ) ∪
          (fun s => M + s) '' (↑S : Set ℕ)) = T
