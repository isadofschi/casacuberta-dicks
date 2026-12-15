/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.Topology.Homotopy.Basic
import TauCeti.Geometry.Manifold.Degree.Basic
import TauCeti.Geometry.Manifold.Orientation.Prod
import TauCeti.Geometry.Manifold.RegularValue

/-!
# Degree theory: the mapping degree

TauCeti has the signed count of a fibre, `TauCeti.degreeAtRegularValue o o' f y`, and Sard
(`TauCeti.dense_isRegularValue`), but not the invariance properties of the degree. We define the
**mapping degree** `mappingDegree o o' f` as the signed count over a chosen regular value (junk `0`
if there is none). The properties of [Lee, Ch. 17] used in [SC25, §10–11] are proved in
`Shared/Geometry/Manifold/Degree/Clauses.lean`.

Standing setting of every clause: `M` compact, `N` connected and Hausdorff, both smooth and without
boundary, modelled on spaces of the same dimension `n`, oriented with orientations indexed by
`Fin n`, and `f : M → N` smooth.

* `Degree.degreeRegularValue`: `mappingDegree o o' f = degreeAtRegularValue o o' f y` at **every**
  regular value `y` (independence of the regular value). Values outside the range are regular, so
  non-surjective maps have degree `0`.
* `Degree.degreeHomotopyInvariant`: continuously homotopic smooth maps have the same degree.
* `Degree.degreeComp`: `deg (h ∘ f) = deg h · deg f`.

[SC25, Prop. 10.5] is formalized without the product formula or the degree of inversion
(`CD/Degree/DegZero.lean`).
-/

open scoped Manifold ContDiff
open TauCeti

namespace CDCompact

section Def

variable {E H M E' H' N : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace H] {I : ModelWithCorners ℝ E H} [TopologicalSpace M] [ChartedSpace H M]
  [IsManifold I 1 M]
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] [FiniteDimensional ℝ E']
  [TopologicalSpace H'] {J : ModelWithCorners ℝ E' H'} [TopologicalSpace N] [ChartedSpace H' N]
  [IsManifold J 1 N] {ι : Type*} [Fintype ι]

open Classical in
/-- The **mapping degree**: the signed count of the fibre over a chosen regular value of `f`
(`0` if `f` has no regular value). Its independence of the choice is `Degree.degreeRegularValue`. -/
noncomputable def mappingDegree (o : Manifold.Orientation I M ι) (o' : Manifold.Orientation J N ι)
    (f : M → N) : ℤ :=
  if h : ∃ y, IsRegularValue I J f y then degreeAtRegularValue o o' f h.choose else 0

end Def

end CDCompact
