/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.Model.ModelM
import CDCompact.Shared.AlgebraicTopology.CombComplex.Model.ModelH2
import CDCompact.Shared.AlgebraicTopology.GCW.Contractible
import CasacubertaDicks.Comb.Hurewicz

/-!
# Reduction to combinatorial complexes

An admissible action of `G` on a CW complex `C` of dimension `≤ 2`, of any cardinality, has a
combinatorial model `CDCompact.Bridge.modelM hadm`: a combinatorial `G`-2-complex whose
2-cells are attached along closed edge paths. In [SC26] this is the step "without loss of
generality we can assume that `X` is a combinatorial `2`-complex"; this file proves it.

* `h2Zero_modelM`: `H₂(modelM hadm) = 0` when `C` is contractible
  (`CDCompact.Bridge.h2Zero_M`, since contractible spaces are acyclic).
* `exists_combModel`: a contractible fixed point free `C` has a contractible fixed point free
  combinatorial model. The model is simply connected (`CDCompact.Bridge.modelSimplyConnected`)
  with `H₂ = 0`, hence acyclic by Hurewicz in degree 1
  (`CasacubertaDicks.Comb.acyclic_of_simplyConnected_of_h2Zero`), and fixed point free
  (`CDCompact.Bridge.modelFixedPointFree`).
-/

open Set Topology Topology.RelCWComplex CategoryTheory CDCompact CDCompact.Bridge

namespace CasacubertaDicks.Realization

section

variable {X : Type} [TopologicalSpace X] [T2Space X]

/-- The model of a contractible admissible `2`-dimensional `G`-CW complex (any cardinality) has
`H₂ = 0`: `CDCompact.Bridge.h2Zero_M`, since contractible spaces are acyclic. -/
theorem h2Zero_modelM {G : Type} [Group G] {C : Set X} [CWComplex C] [MulAction G C]
    (hadm : IsAdmissibleAction G C) (hdim : DimLE C 2) (hcontr : ContractibleSpace C) :
    CDCompact.Comb.H2Zero (modelM hadm) := by
  have hac : IsAcyclic C := by haveI := hcontr; exact isAcyclic_of_contractibleSpace C
  exact @h2Zero_M X _ _ G _ C (Smith.CWComplex.reparam (Smith.reorientData hadm)) _
    (eqCWOfAdmissible hadm) hdim hac

end

/-- **Reduction to combinatorial complexes.** An admissible contractible `2`-dimensional `G`-CW
complex without fixed points, of any cardinality, has a contractible combinatorial model without
fixed vertices. -/
theorem exists_combModel (G : Type) [Group G] (X : Type) [TopologicalSpace X] [T2Space X]
    (C : Set X) [CWComplex C] [MulAction G C] (hadm : IsAdmissibleAction G C) (hdim : DimLE C 2)
    (hcontr : ContractibleSpace C) (hfpf : FixedPointFree G C) :
    ∃ M : CDCompact.Comb.CombComplex G, CDCompact.Comb.Contractible M ∧ ¬ M.HasFixedVertex := by
  have hsc := modelSimplyConnected hadm hdim hcontr
  exact ⟨modelM hadm, ⟨hsc, CasacubertaDicks.Comb.acyclic_of_simplyConnected_of_h2Zero _ hsc
    (h2Zero_modelM hadm hdim hcontr)⟩, modelFixedPointFree hadm hfpf⟩

end CasacubertaDicks.Realization
