/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/RootCommutatorPairCheck.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootCommutatorPairTable
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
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
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public section

namespace CFSG.LieType.Chevalley.RootOps

open CFSG.Blueprint.Chevalley

theorem closureCheckAll_G2 : closureCheckAll .G2 = true := by decide +kernel

theorem negCheck_G2 : negCheck .G2 = true := by decide +kernel

theorem tableCheck_G2
    : tableCheck .G2 = true := by decide +kernel

theorem sizeCheck_G2 : (List.range (pairTable .G2).length).all (sizeCheck .G2) = true := by
  decide +kernel

theorem closureCheckAll_F4 : closureCheckAll .F4 = true := by decide +kernel

theorem negCheck_F4 : negCheck .F4 = true := by decide +kernel

theorem tableCheck_F4
    : tableCheck .F4 = true := by decide +kernel

theorem sizeCheck_F4 : (List.range (pairTable .F4).length).all (sizeCheck .F4) = true := by
  decide +kernel

theorem closureCheckAll_D4 : closureCheckAll .D4 = true := by decide +kernel

theorem negCheck_D4 : negCheck .D4 = true := by decide +kernel

theorem tableCheck_D4
    : tableCheck .D4 = true := by decide +kernel

theorem sizeCheck_D4 : (List.range (pairTable .D4).length).all (sizeCheck .D4) = true := by
  decide +kernel

theorem closureCheckAll_E6 : closureCheckAll .E6 = true := by decide +kernel

theorem negCheck_E6 : negCheck .E6 = true := by decide +kernel

theorem tableCheck_E6
    : tableCheck .E6 = true := by decide +kernel

theorem sizeCheck_E6 : (List.range (pairTable .E6).length).all (sizeCheck .E6) = true := by
  decide +kernel

end CFSG.LieType.Chevalley.RootOps
