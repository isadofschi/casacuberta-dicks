/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Adapters/GeneralizedFittingTop.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Foundations.KCore
public import CFSG.Foundations.KCoreOpen
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.ComponentClassification.Fitting
public import CFSG.LocalAnalysis.ComponentClassification.FixedCentralPreimage
public import CFSG.LocalAnalysis.ComponentClassification.GeneralizedFitting
public import CFSG.LocalAnalysis.ComponentClassification.Layer
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentClassification.PrimeCore
public import CFSG.LocalAnalysis.ComponentClassification.SolvableRadical
public import CFSG.LocalAnalysis.ComponentClassification.TwoResidual
public import CFSG.Open.Defs
public import CFSG.Open.OrderForm
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import Mathlib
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
public import Mathlib.Algebra.Ring.Subring.Basic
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
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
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
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.Adapters

open CFSG.Open in
theorem isSubnormal_top_iff {G : Type*} [Group G] (H : Subgroup G) :
    IsSubnormal H ⊤ ↔ H.IsSubnormal :=
  IsSubnormal.top_iff

theorem isComponentOf_top_iff {G : Type*} [Group G] (L : Subgroup G) :
    CFSG.Open.IsComponentOf L ⊤ ↔
      CFSG.GorensteinWalter.IsComponentOf L ⊤ := by
  unfold CFSG.Open.IsComponentOf
    CFSG.GorensteinWalter.IsComponentOf
  rw [isSubnormal_top_iff]
  have hsn : L.IsSubnormal ↔ (L.subgroupOf ⊤).IsSubnormal :=
    ⟨fun h => h.subgroupOf, fun h => Subgroup.IsSubnormal.trans le_top h Subgroup.IsSubnormal.top⟩
  have hqs : CFSG.Open.IsQuasisimple L ↔
      CFSG.GorensteinWalter.IsQuasisimple L := by
    unfold CFSG.Open.IsQuasisimple
      CFSG.GorensteinWalter.IsQuasisimple
    refine ⟨fun ⟨h1, h2⟩ => ⟨?_, h1, h2⟩, fun ⟨_, h1, h2⟩ => ⟨h1, h2⟩⟩
    obtain ⟨a, b, hab⟩ := h2.exists_pair_ne
    refine ⟨?_⟩
    obtain ⟨a, rfl⟩ := QuotientGroup.mk_surjective a
    obtain ⟨b, rfl⟩ := QuotientGroup.mk_surjective b
    exact ⟨a, b, fun h => hab (by rw [h])⟩
  rw [hsn, hqs]

theorem componentLayerOf_top_eq_componentClassification (G : Type*) [Group G] :
    CFSG.GorensteinWalter.componentLayerOf (⊤ : Subgroup G) =
      CFSG.ComponentClassification.Layer.subgroup G := by
  unfold CFSG.GorensteinWalter.componentLayerOf; simp only [CFSG.ComponentClassification.Layer.subgroup.eq_sSup]
  congr 1
  ext L
  exact (isComponentOf_top_iff L).symm

theorem fittingSubgroupOf_top_eq_foundations (G : Type*) [Group G] [Finite G] :
    CFSG.fittingSubgroupOf (⊤ : Subgroup G) = CFSG.fittingSubgroup G :=
  le_antisymm (CFSG.fittingSubgroupOf_le_fittingSubgroup ⊤ Subgroup.normal_top)
    (CFSG.le_fittingSubgroupOf_of_normal_nilpotent le_top inferInstance inferInstance)

theorem fittingSubgroupOf_top_eq_componentClassification (G : Type*) [Group G] [Finite G] :
    CFSG.fittingSubgroupOf (⊤ : Subgroup G) = CFSG.ComponentClassification.Fitting.subgroup G :=
  fittingSubgroupOf_top_eq_foundations G

theorem generalizedFittingSubgroupOf_top_eq_componentClassification (G : Type*) [Group G]
    [Finite G] :
    CFSG.GorensteinWalter.generalizedFittingSubgroupOf (⊤ : Subgroup G) =
      CFSG.ComponentClassification.GeneralizedFitting.subgroup G := by
  change CFSG.fittingSubgroupOf (⊤ : Subgroup G) ⊔
      CFSG.GorensteinWalter.componentLayerOf (⊤ : Subgroup G) = _
  rw [fittingSubgroupOf_top_eq_componentClassification,
    componentLayerOf_top_eq_componentClassification]
  rfl

end CFSG.Adapters
