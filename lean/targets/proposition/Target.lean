import Mathlib.Analysis.Complex.Order
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.LinearAlgebra.Matrix.Notation

open scoped ComplexOrder
open Matrix

/-- The partial isometry identity for a complex matrix. -/
def LinOperatorWielandt.IsPartialIsometry {n : ℕ} (X : Matrix (Fin n) (Fin n) ℂ) : Prop :=
  X * Xᴴ * X = X

/-- Unitality and preservation of positivity on two-by-two blocks. -/
def LinOperatorWielandt.IsUnitalTwoPositive {n k : ℕ}
    (Φ : Matrix (Fin n) (Fin n) ℂ →ₗ[ℂ] Matrix (Fin k) (Fin k) ℂ) : Prop :=
  Φ 1 = 1 ∧ ∀ A B C : Matrix (Fin n) (Fin n) ℂ,
    (Matrix.fromBlocks A B Bᴴ C).PosSemidef →
      (Matrix.fromBlocks (Φ A) (Φ B) (Φ Bᴴ) (Φ C)).PosSemidef

/-- An upper bound on the operator norm induced by the Euclidean norm. -/
def LinOperatorWielandt.NormLE {k : ℕ} (T : Matrix (Fin k) (Fin k) ℂ) (c : ℝ) : Prop :=
  ∀ v : EuclideanSpace ℂ (Fin k), ‖(Matrix.toEuclideanLin T) v‖ ≤ c * ‖v‖

/-- Lin, arXiv:1212.5690v1, §3, Conjecture 3.4, Eq. (3.8), for complex matrices with genuine inverses. -/
def wishpool_target_prop : Prop :=
  ∀ (n k : ℕ) (A X Y : Matrix (Fin n) (Fin n) ℂ) (m M : ℝ)
    (Φ : Matrix (Fin n) (Fin n) ℂ →ₗ[ℂ] Matrix (Fin k) (Fin k) ℂ),
    0 < m → m ≤ M → A.IsHermitian →
    (A - (m : ℂ) • 1).PosSemidef → ((M : ℂ) • 1 - A).PosSemidef →
    LinOperatorWielandt.IsPartialIsometry X → LinOperatorWielandt.IsPartialIsometry Y → Xᴴ * Y = 0 →
    LinOperatorWielandt.IsUnitalTwoPositive Φ →
    IsUnit (Φ (Yᴴ * A * Y)).det → IsUnit (Φ (Xᴴ * A * X)).det →
    LinOperatorWielandt.NormLE
      (Φ (Xᴴ * A * Y) * (Φ (Yᴴ * A * Y))⁻¹ * Φ (Yᴴ * A * X) * (Φ (Xᴴ * A * X))⁻¹)
      (((M - m) / (M + m)) ^ 2)
