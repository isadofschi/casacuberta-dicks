/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/RootCommutatorPairCheckE7.lean`.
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

theorem closureCheck_E7_0 : closureCheck .E7 ⟨0, by decide⟩ 0 126 = true := by
  decide +kernel

theorem closureCheck_E7_1 : closureCheck .E7 ⟨1, by decide⟩ 0 126 = true := by
  decide +kernel

theorem closureCheck_E7_2 : closureCheck .E7 ⟨2, by decide⟩ 0 126 = true := by
  decide +kernel

theorem closureCheck_E7_3 : closureCheck .E7 ⟨3, by decide⟩ 0 126 = true := by
  decide +kernel

theorem closureCheck_E7_4 : closureCheck .E7 ⟨4, by decide⟩ 0 126 = true := by
  decide +kernel

theorem closureCheck_E7_5 : closureCheck .E7 ⟨5, by decide⟩ 0 126 = true := by
  decide +kernel

theorem closureCheck_E7_6 : closureCheck .E7 ⟨6, by decide⟩ 0 126 = true := by
  decide +kernel

theorem negCheck_E7 : negCheck .E7 = true := by decide +kernel

theorem tableCheck_E7
    : tableCheck .E7 = true := by decide +kernel

theorem sizeCheck_E7 : (List.range (pairTable .E7).length).all (sizeCheck .E7) = true := by
  decide +kernel

theorem closureOK_E7 : ClosureOK .E7 := by
  intro i m n hm hn
  fin_cases i
  · exact closureCheck_spec closureCheck_E7_0 (Nat.zero_le m) hm hn
  · exact closureCheck_spec closureCheck_E7_1 (Nat.zero_le m) hm hn
  · exact closureCheck_spec closureCheck_E7_2 (Nat.zero_le m) hm hn
  · exact closureCheck_spec closureCheck_E7_3 (Nat.zero_le m) hm hn
  · exact closureCheck_spec closureCheck_E7_4 (Nat.zero_le m) hm hn
  · exact closureCheck_spec closureCheck_E7_5 (Nat.zero_le m) hm hn
  · exact closureCheck_spec closureCheck_E7_6 (Nat.zero_le m) hm hn

end CFSG.LieType.Chevalley.RootOps
