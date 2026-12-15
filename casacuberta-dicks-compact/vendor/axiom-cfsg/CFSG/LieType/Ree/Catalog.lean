/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Ree/Catalog.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Blueprint.Catalog
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.KCore
public import CFSG.LieType.Ree.Duality
public import CFSG.LieType.Ree.Intertwiner
public import CFSG.LieType.Ree.ShortModule
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Subgroup.Simple
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.LieType.Ree.ReeTag

open CFSG.Blueprint

theorem tag_G2 : G2.tag = .G2 :=
  rfl

theorem tag_F4 : F4.tag = .F4 :=
  rfl

theorem perm_G2 : G2.perm = reeG2Perm :=
  rfl

theorem perm_F4 : F4.perm = reeF4Perm :=
  rfl

theorem longSet_G2 : G2.longSet = reeG2Long :=
  rfl

theorem longSet_F4 : F4.longSet = reeF4Long :=
  rfl

theorem relationExponent_eq (t : ReeTag) (a : ℕ) (i : Fin t.tag.rank) :
    (if i ∈ t.longSet then t.prime ^ a else t.prime ^ (a + 1)) = t.prime ^ a * t.exponent i := by
  unfold exponent
  split_ifs <;> ring

end CFSG.LieType.Ree.ReeTag
