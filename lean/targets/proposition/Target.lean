import Mathlib.Analysis.Matrix.Spectrum
import Mathlib.Combinatorics.SimpleGraph.Hasse
import Mathlib.Combinatorics.SimpleGraph.LapMatrix
import Mathlib.LinearAlgebra.Matrix.Hadamard
import Mathlib.LinearAlgebra.Matrix.Trace

open scoped BigOperators Matrix

/-- The real Laplacian spectral projector onto the whole eigenspace at `θ`. -/
noncomputable def mohanLaplacianProjector {n : ℕ} (G : SimpleGraph (Fin n))
    [DecidableRel G.Adj] (θ : ℝ) : Matrix (Fin n) (Fin n) ℝ := by
  classical
  let hL := G.isHermitian_lapMatrix ℝ
  exact ∑ i with hL.eigenvalues i = θ,
    Matrix.vecMulVec ⇑(hL.eigenvectorBasis i) ⇑(hL.eigenvectorBasis i)

/-- The unnormalized trace of the average mixing matrix for `L = D - A`. -/
noncomputable def mohanLaplacianLaziness {n : ℕ} (G : SimpleGraph (Fin n))
    [DecidableRel G.Adj] : ℝ := by
  classical
  let L := G.lapMatrix ℝ
  let hL : L.IsHermitian := G.isHermitian_lapMatrix ℝ
  exact Matrix.trace (∑ θ ∈ Finset.univ.image hL.eigenvalues,
    mohanLaplacianProjector G θ ⊙ mohanLaplacianProjector G θ)

/-- Mohan, Tamon, Xu and Zhan, arXiv:2608.20739v1, Section 8(ii). -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n → ∀ (G : SimpleGraph (Fin n)) [DecidableRel G.Adj],
    mohanLaplacianLaziness (SimpleGraph.pathGraph n) ≤ mohanLaplacianLaziness G
