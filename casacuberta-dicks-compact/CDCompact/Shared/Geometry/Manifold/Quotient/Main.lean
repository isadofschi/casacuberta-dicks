/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Geometry.Manifold.Quotient.Descent

/-!
# Quotient manifold theorem

`quotientManifoldTheorem`, from `nonempty_quotientManifoldData`
(slices `QMT/Slice`, tubes `QMT/Tube`, charts `QMT/Charts`, descent `QMT/Descent`).
-/

open scoped ContDiff Manifold

attribute [local instance] LieGroup.minSmoothness_of_isRCLikeNormedField

namespace CDCompact.QMT

/-- **The quotient manifold theorem** ([Lee, Thm. 21.10]): a smooth, free, proper action of a Lie
group on a Hausdorff manifold without boundary (with boundaryless model, `[IM.Boundaryless]`, as
needed by TauCeti's chart slices) has a quotient manifold of dimension `dim M - dim K`, with
smooth submersive projection. The orientability clause of [SC25, Thm. 4.7] is the separate
theorem `quotientOrientable`. -/
theorem quotientManifoldTheorem :
    ∀ (EK : Type) [NormedAddCommGroup EK] [NormedSpace ℝ EK] [FiniteDimensional ℝ EK]
      (HK : Type) [TopologicalSpace HK] (IK : ModelWithCorners ℝ EK HK)
      (EM : Type) [NormedAddCommGroup EM] [NormedSpace ℝ EM] [FiniteDimensional ℝ EM]
      (HM : Type) [TopologicalSpace HM] (IM : ModelWithCorners ℝ EM HM) [IM.Boundaryless]
      (K : Type) [Group K] [TopologicalSpace K] [ChartedSpace HK K] [LieGroup IK ∞ K]
      [BoundarylessManifold IK K]
      (M : Type) [TopologicalSpace M] [T2Space M] [ChartedSpace HM M] [IsManifold IM ∞ M]
      [BoundarylessManifold IM M]
      [MulAction K M] [ContMDiffSMul IK IM ∞ K M] [ProperSMul K M],
      (∀ (k : K) (x : M), k • x = x → k = 1) →
        Nonempty (QuotientManifoldData IK IM K M) := by
  intro EK _ _ _ HK _ IK EM _ _ _ HM _ IM _ K _ _ _ _ _ M _ _ _ _ _ _ _ _ hfree
  exact nonempty_quotientManifoldData IK IM hfree

end CDCompact.QMT
