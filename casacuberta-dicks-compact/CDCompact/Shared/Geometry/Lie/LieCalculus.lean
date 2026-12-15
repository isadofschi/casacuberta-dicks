/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.Geometry.Manifold.Algebra.LieGroup
import Mathlib.Geometry.Manifold.MFDeriv.Basic

/-!
# The differential `dM` between model spaces

`dM J I f p` is `mfderiv J I f p` read as a continuous linear map between the model spaces. For a
real Lie group `𝔾` modelled on `E`, the tangent space `TangentSpace I x` is `E` by definition, so
the differentials at different points are all maps `E →L[ℝ] E` and compose and add directly.
The calculus of `dM` in Lie groups is in `Shared/Geometry/Lie/LieCalculusProofs.lean`.
-/

open scoped Manifold ContDiff

namespace CDCompact

/-- `mfderiv` read as a map between the model spaces (`TangentSpace I x = E` by definition), so
that differentials at different points can be added and composed. -/
noncomputable abbrev dM {EM E HM H M N : Type*} [NormedAddCommGroup EM] [NormedSpace ℝ EM]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace HM] [TopologicalSpace H]
    (J : ModelWithCorners ℝ EM HM) (I : ModelWithCorners ℝ E H) [TopologicalSpace M]
    [ChartedSpace HM M] [TopologicalSpace N] [ChartedSpace H N] (f : M → N) (p : M) :
    EM →L[ℝ] E :=
  mfderiv J I f p

end CDCompact
