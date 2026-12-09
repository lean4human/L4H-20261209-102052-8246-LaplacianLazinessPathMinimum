-- trureturing-ref: dd06a8dfa44d985b88bc969d27ca6029e9092e9c
import Target
import D5.S3.Quantum.Dynamics.LaplacianLazinessPathMinimumRefutation

open D5.S3.Quantum.Dynamics in
theorem wishpool_disproof : ¬ wishpool_target_prop := by
  change ¬ LaplacianLazinessPathMinimumRefutation.claim
  exact LaplacianLazinessPathMinimumRefutation.result
