-- trureturing-ref: 63185f022feaf2e0fd83ec4ad53ca657f4ea77f2
import Target
import D5.S3.Quantum.Information.ChenKatoBrandaoCMIRefutation

open Matrix
open scoped BigOperators Kronecker

private theorem conjecture_equivalence :
    wishpool_target_prop ↔ D5.S3.Quantum.Information.ChenKatoBrandaoCMIRefutation.claim := by
  unfold wishpool_target_prop D5.S3.Quantum.Information.ChenKatoBrandaoCMIRefutation.claim
  simp only [D5.S3.Quantum.Foundation.FiniteKrausChannel.PhyslibLeaf.MatrixMap.of_kraus,
    LinearMap.sum_apply]
  rfl

theorem wishpool_disproof : ¬ wishpool_target_prop :=
  fun h => D5.S3.Quantum.Information.ChenKatoBrandaoCMIRefutation.result
    (conjecture_equivalence.mp h)
