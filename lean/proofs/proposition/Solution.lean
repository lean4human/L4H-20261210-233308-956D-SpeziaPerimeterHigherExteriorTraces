-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Quantum.Matrix.SpeziaPerimeterHigherExteriorTraces

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop,
    D5.S3.Quantum.Matrix.SpeziaPerimeterHigherExteriorTraces.claim,
    D5.S3.Quantum.Matrix.SpeziaPerimeterHigherExteriorTraces.M,
    compoundMatrix, AllOrdered.fintypeLinearOrderClassical] using
    D5.S3.Quantum.Matrix.SpeziaPerimeterHigherExteriorTraces.result
