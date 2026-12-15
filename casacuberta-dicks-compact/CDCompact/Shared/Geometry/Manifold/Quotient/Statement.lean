/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.Geometry.Manifold.Algebra.LieGroup
import Mathlib.Geometry.Manifold.Algebra.SMul
import Mathlib.Geometry.Manifold.Submersion
import Mathlib.Geometry.Manifold.IsManifold.InteriorBoundary
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Topology.Algebra.ProperAction.Basic
import TauCeti.Geometry.Manifold.Orientation.Basic

/-!
# The quotient manifold theorem: the quotient-manifold datum

The quotient manifold theorem [Lee, Thm. 21.10], together with the orientability of the quotient
of an orientable manifold by a connected group (this is the form used as [SC25, Thm. 4.7]).

Let a Lie group `K` (modelled on a finite-dimensional real normed space `EK`, without boundary) act
smoothly, freely and properly on a Hausdorff manifold `M` (modelled on `EM`, without boundary).
Then the orbit space `M ⧸ K` (Mathlib's `MulAction.orbitRel.Quotient K M`, with the quotient
topology) carries `QuotientManifoldData`:

* charts with model `ℝ^(dim M - dim K)` (`EuclideanSpace ℝ (Fin (finrank EM - finrank EK))`),
  forming a smooth atlas;
* the projection `π : M → M ⧸ K` is a smooth submersion;
* a map out of `M ⧸ K` is smooth exactly when its composite with `π` is (the characteristic
  property of a surjective submersion [Lee, Thm. 4.29]).

The theorem is `QMT.quotientManifoldTheorem` (`Quotient/Main.lean`). The orientability clause (if
`M` is orientable and `K` is connected, `M ⧸ K` is orientable) is the separate theorem
`QMT.quotientOrientable` (`Quotient/Orient.lean`), stated for every `QuotientManifoldData`.

The uniqueness of the smooth structure in [Lee, Thm. 21.10] is not part of the statement: it is
never used.
-/

open scoped Manifold ContDiff

namespace CDCompact

variable {EK : Type} [NormedAddCommGroup EK] [NormedSpace ℝ EK] [FiniteDimensional ℝ EK]
  {HK : Type} [TopologicalSpace HK]
  {EM : Type} [NormedAddCommGroup EM] [NormedSpace ℝ EM] [FiniteDimensional ℝ EM]
  {HM : Type} [TopologicalSpace HM]

/-- The model space of the quotient: `ℝ^(dim M - dim K)`. -/
abbrev QuotientModel (EK EM : Type) [NormedAddCommGroup EK] [NormedSpace ℝ EK]
    [NormedAddCommGroup EM] [NormedSpace ℝ EM] : Type :=
  EuclideanSpace ℝ (Fin (Module.finrank ℝ EM - Module.finrank ℝ EK))

/-- **A smooth structure on the orbit space `M ⧸ K`** with the properties of the quotient manifold
theorem. `K` and its model enter only through the dimension `dim K = finrank EK`. -/
structure QuotientManifoldData (IK : ModelWithCorners ℝ EK HK) (IM : ModelWithCorners ℝ EM HM)
    (K : Type) [Group K] [TopologicalSpace K] (M : Type) [TopologicalSpace M] [ChartedSpace HM M]
    [MulAction K M] where
  /-- the charts of `M ⧸ K` -/
  [chartedSpace : ChartedSpace (QuotientModel EK EM) (MulAction.orbitRel.Quotient K M)]
  /-- the charts form a smooth atlas -/
  isManifold : IsManifold 𝓘(ℝ, QuotientModel EK EM) ∞ (MulAction.orbitRel.Quotient K M)
  /-- the projection is a smooth submersion -/
  isSubmersion : Manifold.IsSubmersion IM 𝓘(ℝ, QuotientModel EK EM) ∞
    (Quotient.mk (MulAction.orbitRel K M))
  /-- smooth maps out of the quotient are the maps whose composite with the projection is smooth -/
  contMDiff_iff : ∀ {EN HN N : Type} [NormedAddCommGroup EN] [NormedSpace ℝ EN] [TopologicalSpace HN]
    (IN : ModelWithCorners ℝ EN HN) [TopologicalSpace N] [ChartedSpace HN N]
    (f : MulAction.orbitRel.Quotient K M → N),
    ContMDiff 𝓘(ℝ, QuotientModel EK EM) IN ∞ f ↔
      ContMDiff IM IN ∞ (f ∘ Quotient.mk (MulAction.orbitRel K M))

end CDCompact
