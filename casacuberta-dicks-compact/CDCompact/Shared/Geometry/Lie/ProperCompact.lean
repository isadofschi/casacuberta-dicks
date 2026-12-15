/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.Topology.Algebra.ProperAction.Basic
import Mathlib.Topology.Maps.Proper.Basic
import Mathlib.Topology.Separation.Hausdorff

/-!
# Continuous actions of compact groups are proper ([Lee, Cor. 21.6])

For a compact Hausdorff group `G` acting continuously
on a Hausdorff space `X`, the map `(g, x) ↦ (g • x, x)` is proper: it is the closed embedding
`(g, x) ↦ (g, g • x, x)` (a graph) followed by the projection `G × (X × X) → X × X`, which is proper
because `G` is compact.
-/

open Topology

namespace CDCompact

/-- **[Lee, Cor. 21.6]** A continuous action of a compact group on a Hausdorff space is proper. -/
theorem properSMul_of_compactSpace (G X : Type*) [Group G] [TopologicalSpace G] [CompactSpace G]
    [T2Space G] [TopologicalSpace X] [T2Space X] [MulAction G X] [ContinuousSMul G X] :
    ProperSMul G X where
  isProperMap_smul_pair := by
    let ι : G × X → G × (X × X) := fun gx => (gx.1, (gx.1 • gx.2, gx.2))
    let f : G × (X × X) → G × X := fun p => (p.1, p.2.2)
    have hι : Continuous ι :=
      continuous_fst.prodMk (continuous_smul.prodMk continuous_snd)
    have hf : Continuous f := continuous_fst.prodMk (continuous_snd.comp continuous_snd)
    have hemb : IsClosedEmbedding ι :=
      Function.LeftInverse.isClosedEmbedding (f := f) (fun _ => rfl) hf hι
    exact isProperMap_snd_of_compactSpace.comp hemb.isProperMap

end CDCompact
