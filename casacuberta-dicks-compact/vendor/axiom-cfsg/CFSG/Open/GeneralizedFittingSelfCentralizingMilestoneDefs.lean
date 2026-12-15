/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Open/GeneralizedFittingSelfCentralizingMilestoneDefs.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.Fitting.WholeGroupConstruction
public import CFSG.Open.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import Mathlib
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.Open

@[expose] def genFittingFitting (G : Type*) [Group G] : Subgroup G :=
  CFSG.fittingSubgroup G

theorem genFittingFitting.eq_sSup (G : Type*) [Group G] :
    genFittingFitting G = sSup {N : Subgroup G | N.Normal ∧ Group.IsNilpotent N} :=
  rfl

attribute [eqns genFittingFitting.eq_sSup] genFittingFitting

@[expose] def genFittingLayer (G : Type*) [Group G] : Subgroup G :=
  CFSG.WholeGroup.layerOf fun L : Subgroup G => IsComponentOf L ⊤

theorem genFittingLayer.eq_sSup (G : Type*) [Group G] :
    genFittingLayer G = sSup {L : Subgroup G | IsComponentOf L ⊤} :=
  rfl

attribute [eqns genFittingLayer.eq_sSup] genFittingLayer

@[expose] def genFittingFStar (G : Type*) [Group G] : Subgroup G :=
  CFSG.WholeGroup.fstarOf (genFittingLayer G)

theorem genFittingFStar.eq_sup (G : Type*) [Group G] :
    genFittingFStar G = genFittingFitting G ⊔ genFittingLayer G :=
  rfl

attribute [eqns genFittingFStar.eq_sup] genFittingFStar

end CFSG.Open
