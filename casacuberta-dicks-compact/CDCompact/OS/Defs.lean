/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.GCW.Defs
import CDCompact.OS.S1.Families
import CDCompact.FiniteSimpleGroups.Data.Groups
import CDCompact.OS.Groups
import Mathlib.GroupTheory.Sylow
import Mathlib.GroupTheory.Solvable
import Mathlib.GroupTheory.SpecificGroups.Alternating
import Mathlib.GroupTheory.SpecificGroups.Dihedral
import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
import Mathlib.LinearAlgebra.UnitaryGroup
import Mathlib.Analysis.Complex.Basic
import TauCeti.GroupTheory.SpecificGroups.CFSG.Suzuki.Generated
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Mathieu.Eleven
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Mathieu.Twelve.Basic
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Mathieu.TwentyTwo.Basic
import TauCeti.GroupTheory.SpecificGroups.CFSG.Sporadic.Mathieu.TwentyThree
import TauCeti.GroupTheory.SpecificGroups.CFSG.Sporadic.Mathieu.TwentyFour.PermutationModel
import Mathlib.Topology.CWComplex.Classical.Subcomplex

/-!
# Oliver–Segev: fixed points on 2-dimensional acyclic complexes

`HasFixedPoints2 G`: every admissible action of `G` on a 2-dimensional acyclic CW complex has a
fixed point; `HasFixedPoints2Fin G`: the same for finite complexes. A `G`-complex is a CW complex
`C ⊆ X` with an admissible action (`IsAdmissibleAction`); "2-dimensional" is `DimLE C 2`. The
complexes need not be finite, as in [OS02, §4] and [S1].

The results of [OS02] that only involve fixed sets are theorems, stated where they are proved:

| [OS02] | here |
|---|---|
| Lemma 1.2 | `osLemma12` (`OS/S1/Lemma12.lean`) |
| Cor. 4.2 | `osCor42` (`OS/S4/Cor42.lean`; CW form of `Comb.cor42`) |
| Lemma 4.3 | `osLemma43` (`OS/ThmA/Infinite.lean`; CW form of `Comb.CombComplex.lemma43a/b`) |
| Prop. 4.4 | `osProp44` (`OS/ThmA/Infinite.lean`) |
| Prop. E.1 | `fourSubgroupCriterion` (`OS/AppE/FourSubgroup.lean`) |
| Cor. E.2 | `fourTransitiveFixedPoint` (`OS/AppE/FourTransitive.lean`) |
| Prop. E.3 | `osPropE3` (`OS/AppE/PropE3.lean`, with `HasFixedPoints2`) |
-/

open Set Topology

namespace CDCompact

variable {X : Type} [TopologicalSpace X]

/-- Every admissible action of `G` on a 2-dimensional acyclic CW complex has a fixed point. -/
def HasFixedPoints2 (G : Type) [Group G] : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X) [CWComplex C] [MulAction G C],
    IsAdmissibleAction G C → DimLE C 2 → IsAcyclic C → (fixedSet (⊤ : Subgroup G) C).Nonempty

/-- `HasFixedPoints2` restricted to finite complexes. For finite `G` it is equivalent to
`HasFixedPoints2` by the family transfer (`hasFixedPoints2_of_fin`, `OS/S1/FamilyTransfer.lean`). -/
def HasFixedPoints2Fin (G : Type) [Group G] : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X) [CWComplex C]
    [RelCWComplex.Finite C] [MulAction G C],
    IsAdmissibleAction G C → DimLE C 2 → IsAcyclic C → (fixedSet (⊤ : Subgroup G) C).Nonempty

end CDCompact
