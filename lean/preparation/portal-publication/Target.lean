import Mathlib

open scoped BigOperators ComplexConjugate Kronecker
open Complex Matrix

noncomputable def HsuSatwap.omegaPow (d : ℕ) (t : ℝ) : ℂ :=
  Complex.exp (2 * Real.pi * I * (t : ℂ) / d)

noncomputable def HsuSatwap.twMatrix (d : ℕ) : Matrix (Fin d) (Fin d) ℂ :=
  Matrix.diagonal (fun i : Fin d => if i.val = 0 then -1 else 1) *
    (Matrix.of fun (i j : Fin d) => (1 : ℂ) / ((d : ℂ) *
      (Real.sin (((i.val : ℝ) - j.val - 1 / 2) * Real.pi / d) : ℂ)))

/-- The settings of Eq. (26) use indices 0 and 1, respectively. -/
noncomputable def HsuSatwap.measurement (d : ℕ) (x : Fin 2) (a : Fin d) :
    Matrix (Fin d) (Fin d) ℂ :=
  if x = 0 then Matrix.single a a 1
  else HsuSatwap.twMatrix d * Matrix.single a a 1 * (HsuSatwap.twMatrix d)ᴴ

noncomputable def HsuSatwap.prob (d : ℕ) (ψ : EuclideanSpace ℂ (Fin d × Fin d))
    (x y : Fin 2) (a b : Fin d) : ℂ :=
  inner ℂ ψ (WithLp.toLp 2
    ((HsuSatwap.measurement d x a ⊗ₖ HsuSatwap.measurement d y b).mulVec ψ))

noncomputable def HsuSatwap.correlator (d : ℕ) (ψ : EuclideanSpace ℂ (Fin d × Fin d))
    (x y : Fin 2) (k : ℕ) : ℂ :=
  ∑ a : Fin d, ∑ b : Fin d,
    HsuSatwap.omegaPow d (-((k : ℝ) * ((a.val : ℝ) + b.val))) * HsuSatwap.prob d ψ x y a b

/-- Eq. (29) uses labels 1 and 2 for the measurements at indices 0 and 1. -/
noncomputable def HsuSatwap.satwapValue (d : ℕ) (ψ : EuclideanSpace ℂ (Fin d × Fin d)) : ℂ :=
  ∑ k ∈ Finset.Icc 1 (d - 1),
    let a := (1 - I) / 2 * HsuSatwap.omegaPow d ((k : ℝ) / 4)
    HsuSatwap.omegaPow d (-2 * (k : ℝ)) *
      (a * HsuSatwap.correlator d ψ 0 0 k + conj a * HsuSatwap.correlator d ψ 0 1 k +
        conj a * HsuSatwap.correlator d ψ 1 0 k) +
      HsuSatwap.omegaPow d (-3 * (k : ℝ)) * a * HsuSatwap.correlator d ψ 1 1 k

/-- Alice's reduced operator for a pure state with coefficient matrix A is A A†. -/
noncomputable def HsuSatwap.reducedState {d : ℕ} (ψ : EuclideanSpace ℂ (Fin d × Fin d)) :
    Matrix (Fin d) (Fin d) ℂ :=
  let A : Matrix (Fin d) (Fin d) ℂ := Matrix.of fun i j => ψ (i, j)
  A * Aᴴ

/-- Attainment by the prescribed identical measurements and one symmetric pure state. -/
def wishpool_target_prop : Prop := ∀ d : ℕ, 2 ≤ d →
  ∃ ψ : EuclideanSpace ℂ (Fin d × Fin d),
    ‖ψ‖ = 1 ∧ LinearIsometryEquiv.piLpCongrLeft 2 ℂ ℂ (Equiv.prodComm (Fin d) (Fin d)) ψ = ψ ∧
    HsuSatwap.reducedState ψ = (1 / (d : ℂ)) • (1 : Matrix (Fin d) (Fin d) ℂ) ∧
    HsuSatwap.satwapValue d ψ = 2 * ((d : ℂ) - 1)
