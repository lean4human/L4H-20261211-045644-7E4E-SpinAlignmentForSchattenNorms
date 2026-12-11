import Mathlib

open Matrix
open scoped BigOperators ComplexOrder MatrixOrder

def wishpool_target_prop : Prop :=
  ∀ (d n : ℕ), 0 < d →
    ∀ (Q : Matrix (Fin d) (Fin d) ℂ) (q : Fin d → ℂ) (t : ℝ),
      Q.PosSemidef →
      Q.trace = 1 →
      (∑ i : Fin d, Complex.normSq (q i)) = 1 →
      Q.mulVec q = (fun i => (t : ℂ) * q i) →
      ((t : ℂ) • (1 : Matrix (Fin d) (Fin d) ℂ) - Q).PosSemidef →
    ∀ (μ : Finset (Fin n) → ℝ)
      (ρ : (I : Finset (Fin n)) → Matrix (↥I → Fin d) (↥I → Fin d) ℂ),
      (∀ I, 0 ≤ μ I) →
      (∑ I, μ I) = 1 →
      (∀ I, (ρ I).PosSemidef ∧ (ρ I).trace = 1) →
      let embed (I : Finset (Fin n)) (R : Matrix (↥I → Fin d) (↥I → Fin d) ℂ) :
          Matrix (Fin n → Fin d) (Fin n → Fin d) ℂ :=
        fun x y => R (fun i => x i.val) (fun i => y i.val) *
          ∏ j ∈ Iᶜ, Q (x j) (y j)
      let aligned (I : Finset (Fin n)) : Matrix (↥I → Fin d) (↥I → Fin d) ℂ :=
        fun x y => ∏ i : ↥I, q (x i) * star (q (y i))
      let mixture (states : (I : Finset (Fin n)) → Matrix (↥I → Fin d) (↥I → Fin d) ℂ) :
          Matrix (Fin n → Fin d) (Fin n → Fin d) ℂ :=
        ∑ I, (μ I : ℂ) • embed I (states I)
      let schatten (A : Matrix (Fin n → Fin d) (Fin n → Fin d) ℂ) (p : ℝ) : ℝ :=
        Real.rpow (Matrix.trace (CFC.rpow (Aᴴ * A) (p / 2))).re (1 / p)
      ∀ p : ℝ, 1 ≤ p → schatten (mixture ρ) p ≤ schatten (mixture aligned) p
