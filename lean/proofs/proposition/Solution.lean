-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Fourier.CuntzZeroFreeColumnRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  simpa only [wishpool_target_prop, CuntzZeroFreeColumn.IsIntegralFourierMatrix,
    CuntzZeroFreeColumn.FourierAxioms, D5.S3.Fourier.CuntzZeroFreeColumnRefutation.claim,
    D5.S3.Fourier.CuntzZeroFreeColumnRefutation.IsIntegralFourierMatrix,
    D5.S3.Fourier.CuntzZeroFreeColumnRefutation.FourierAxioms] using D5.S3.Fourier.CuntzZeroFreeColumnRefutation.result
