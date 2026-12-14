import Mathlib

def mcnultyWeigertMubInnerProduct {d : ℕ} (u v : Fin d → ℂ) : ℂ :=
  Finset.univ.sum (fun r : Fin d => star (u r) * v r)

def mcnultyWeigertCompleteMub {d : ℕ}
    (bases : Fin (d + 1) → Fin d → Fin d → ℂ) : Prop :=
  (∀ (b : Fin (d + 1)) (i j : Fin d),
    mcnultyWeigertMubInnerProduct (bases b i) (bases b j) =
      (if i = j then (1 : ℂ) else 0)) ∧
  (∀ (b c : Fin (d + 1)), b ≠ c → ∀ i j : Fin d,
    Complex.normSq (mcnultyWeigertMubInnerProduct (bases b i) (bases c j)) =
      (1 : ℝ) / (d : ℝ))

def mcnultyWeigertMubEquivalent {d : ℕ}
    (B C : Fin (d + 1) → Fin d → Fin d → ℂ) : Prop :=
  ∃ (U : Fin d → Fin d → ℂ) (conjugate : Bool)
    (relabelBases : Equiv.Perm (Fin (d + 1)))
    (relabelVectors : Fin (d + 1) → Equiv.Perm (Fin d))
    (phase : Fin (d + 1) → Fin d → ℂ),
    (∀ i j : Fin d,
      mcnultyWeigertMubInnerProduct (fun r => U r i) (fun r => U r j) =
        (if i = j then (1 : ℂ) else 0)) ∧
    (∀ (b : Fin (d + 1)) (i : Fin d), Complex.normSq (phase b i) = 1) ∧
    (∀ (b : Fin (d + 1)) (i r : Fin d),
      C (relabelBases b) (relabelVectors b i) r =
        phase b i * Finset.univ.sum (fun s : Fin d =>
          U r s * (if conjugate = true then star (B b i s) else B b i s)))

def wishpool_target_prop : Prop :=
  ∃ p : ℕ, Nat.Prime p ∧
    ∃ B C : Fin (p + 1) → Fin p → Fin p → ℂ,
      mcnultyWeigertCompleteMub B ∧ mcnultyWeigertCompleteMub C ∧
        ¬ mcnultyWeigertMubEquivalent B C
