-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Quantum.Contextuality.SymmetricSatwapMaximalViolation

open Matrix
open D5.S3.Quantum.Contextuality

private theorem hsuSatwap_reduced_eq {d : ℕ} (ψ : EuclideanSpace ℂ (Fin d × Fin d)) :
    SymmetricSatwapMaximalViolation.reducedState ψ = HsuSatwap.reducedState ψ := by
  let A : Matrix (Fin d) (Fin d) ℂ := Matrix.of fun i j => ψ (i, j)
  have h := D5.S3.Quantum.QuantumChannels.QubitWassersteinCouplings.ptrace2_pure A
  change SymmetricSatwapMaximalViolation.reducedState
    (WithLp.toLp 2 (fun ij : Fin d × Fin d => A ij.1 ij.2)) = A * Aᴴ at h
  have hψ : WithLp.toLp 2 (fun ij : Fin d × Fin d => A ij.1 ij.2) = ψ := by
    ext ij
    change ψ (ij.1, ij.2) = ψ ij
    cases ij
    rfl
  rw [hψ] at h
  exact h

theorem wishpool_solution : wishpool_target_prop := by
  intro d hd
  obtain ⟨ψ, hnorm, hswap, hred, hval⟩ := SymmetricSatwapMaximalViolation.result d hd
  refine ⟨ψ, hnorm, hswap, (hsuSatwap_reduced_eq ψ).symm.trans hred, ?_⟩
  change SymmetricSatwapMaximalViolation.satwapValue d ψ = 2 * ((d : ℂ) - 1)
  exact hval
