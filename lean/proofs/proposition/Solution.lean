-- trureturing-ref: 5529badad6e3d832099e228b824b3e9f517ae448
import Target
import D5.S3.Geometry.Convex.MonochromaticEmptyTriangles

theorem wishpool_solution : wishpool_target_prop :=
  ⟨1 / 96, by norm_num, 65536, fun X hX hgeneral color =>
    D5.S3.Geometry.Convex.MonochromaticEmptyTriangles.monochromatic_empty_triangles_five_fourths
      color X hX hgeneral⟩
