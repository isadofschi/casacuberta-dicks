/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Statement.GroupListC
import CDCompact.CD.Assembly.AssembleC
import CDCompact.CD.Reduction.FixSolvable
import CDCompact.CD.Reduction.CombBridge

/-!
# [PSC25, Theorem C]

* `MainBC.combRepTarget_thmC`: the combinatorial side, from
  `AssembleC.exists_isOSGraph_combRepThm_C`.
* `RankOne.fixSolvable_of_isThmCGroup`: `FixSolvable` for the groups of Theorem C
  ([SC25, Lemma 2.4 + Prop. 2.5], `RankOne.fixSolvable_of_isPSL2_or_isSuzuki`).
* `theoremC`: [PSC25, Theorem C], with no hypotheses, through [SC25, Thm. 3.8] and the combinatorial
  route (`Comb.hasNontrivialUnitaryRep_of_comb`).

## Source

[PSC25, Theorem C].
-/

open CDCompact.Comb CDCompact.OSExamples

namespace CDCompact.MainBC

/-- **The combinatorial side of [PSC25, Theorem C]**: every group of the list `IsThmCGroup` has an
Oliver–Segev graph `X` for which `CombRepThm G X` holds. -/
theorem combRepTarget_thmC (G : Type) [Group G] [Finite G] (hG : IsThmCGroup G) :
    ∃ (X : CombComplex G) (_ : Finite X.V) (_ : Finite X.E), X.IsOSGraph ∧ CombRepThm G X :=
  AssembleC.exists_isOSGraph_combRepThm_C hG

end CDCompact.MainBC

namespace CDCompact.RankOne

variable {G : Type} [Group G] [Finite G]

/-- **`FixSolvable`** for the groups of [PSC25, Theorem C]: they are `PSL₂(q)`, `q > 5`. -/
theorem fixSolvable_of_isThmCGroup (hG : IsThmCGroup G) : FixSolvable G := by
  obtain ⟨p, k, h5, -, h⟩ := hG
  exact fixSolvable_of_isPSL2_or_isSuzuki (Or.inl ⟨p, k, by omega, h⟩)

end CDCompact.RankOne

namespace CDCompact

open Topology in
/-- **[PSC25, Theorem C]**. As `theoremB`, for the groups of the list
`IsThmCGroup`. -/
theorem theoremC (G : Type) [Group G] [Finite G] (hG : IsThmCGroup G)
    (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X) [CWComplex C]
    [RelCWComplex.Finite C] [MulAction G C] (hadm : IsAdmissibleAction G C) (hdim : DimLE C 2)
    (hac : IsAcyclic C) (hfpf : FixedPointFree G C) : HasNontrivialUnitaryRep C := by
  obtain ⟨X₀, _, _, hX₀, hRep⟩ := MainBC.combRepTarget_thmC G hG
  exact Comb.hasNontrivialUnitaryRep_of_comb (RankOne.fixSolvable_of_isThmCGroup hG) X₀ hX₀ hRep
    C hadm hdim hac hfpf

end CDCompact
