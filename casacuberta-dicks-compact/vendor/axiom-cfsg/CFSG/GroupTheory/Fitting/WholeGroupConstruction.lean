/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/GroupTheory/Fitting/WholeGroupConstruction.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.QuotientGroup.Basic

public section

namespace CFSG.WholeGroup

variable {G : Type*} [Group G]

@[expose, reducible] def layerOf (C : Subgroup G → Prop) : Subgroup G :=
  sSup {K : Subgroup G | C K}

@[expose, reducible] def fstarOf (E : Subgroup G) : Subgroup G :=
  fittingSubgroup G ⊔ E

theorem layerOf_congr {C D : Subgroup G → Prop} (h : ∀ K, C K ↔ D K) : layerOf C = layerOf D := by
  simp only [layerOf, h]

theorem fstarOf_layerOf_congr {C D : Subgroup G → Prop} (h : ∀ K, C K ↔ D K) :
    fstarOf (layerOf C) = fstarOf (layerOf D) := by
  rw [layerOf_congr h]

end CFSG.WholeGroup
