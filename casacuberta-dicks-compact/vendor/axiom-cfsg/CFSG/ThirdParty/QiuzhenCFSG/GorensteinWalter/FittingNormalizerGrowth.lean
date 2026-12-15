/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/FittingNormalizerGrowth.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Core
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar
import Mathlib.Tactic

namespace CFSG
end CFSG
open CFSG

/-! # Fitting normalizer growth  (source: refs/bender-dihedral-sylow.tex L685–693) -/

noncomputable section

namespace CFSG.GorensteinWalter

universe u

/-- If `D` is a proper subgroup of the Fitting subgroup `F(U)`, then some
element of `F(U)` normalizes `D` without lying in `D`: the ambient form of
the normalizer condition for the nilpotent group `F(U)`. -/
public theorem exists_mem_normalizer_not_mem_of_lt_fitting
    {G : Type u} [Group G] [Finite G] (U D : Subgroup G)
    (hD : D ≤ fittingSubgroupOf U) (hne : D ≠ fittingSubgroupOf U) :
    ∃ g : G, g ∈ fittingSubgroupOf U ∧
      g ∈ Subgroup.normalizer (D : Set G) ∧ g ∉ D := by
  classical
  let F : Subgroup G := fittingSubgroupOf U
  have hDleF : D ≤ F := hD
  have : Group.IsNilpotent F := fittingSubgroupOf_isNilpotent U
  have hnc : NormalizerCondition F := Group.normalizerCondition_of_isNilpotent (G := F)
  have hD'ne_top : D.subgroupOf F ≠ ⊤ := by
    intro htop
    have hFleD : F ≤ D := (Subgroup.subgroupOf_eq_top.mp htop)
    exact hne (le_antisymm hDleF hFleD)
  have hD'lt_top : D.subgroupOf F < ⊤ := lt_of_le_of_ne le_top hD'ne_top
  have hlt : D.subgroupOf F < Subgroup.normalizer (D.subgroupOf F) :=
    hnc (D.subgroupOf F) hD'lt_top
  obtain ⟨x, hxN, hxnot⟩ := _root_.IsConcreteLE.exists_of_lt hlt
  refine ⟨x.1, ?_, ?_, ?_⟩
  · exact x.2
  · have hsub : x ∈ (Subgroup.normalizer (D : Set G)).subgroupOf F := by
      rw [Subgroup.subgroupOf_normalizer_eq hDleF]
      exact hxN
    exact (Subgroup.mem_subgroupOf.mp hsub)
  · intro hxD
    exact hxnot (Subgroup.mem_subgroupOf.mpr hxD)

end CFSG.GorensteinWalter
