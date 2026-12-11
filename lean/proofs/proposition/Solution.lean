-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Combinatorics.Graph.Incidence.AlekseyevA191873ZeroDiagonal

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, A191873Target.diagonalWeights,
    A191873Target.forcingCounts, A191873Target.HasRectangle,
    D5.S3.Combinatorics.Graph.Incidence.AlekseyevA191873ZeroDiagonal.claim,
    D5.S3.Combinatorics.Graph.Incidence.AlekseyevA191873ZeroDiagonal.diagonalWeights,
    D5.S3.Combinatorics.Graph.Incidence.AlekseyevA191873ZeroDiagonal.forcingCounts,
    D5.S3.Combinatorics.Graph.Incidence.AlekseyevA191873ZeroDiagonal.HasRectangle] using
    D5.S3.Combinatorics.Graph.Incidence.AlekseyevA191873ZeroDiagonal.result
