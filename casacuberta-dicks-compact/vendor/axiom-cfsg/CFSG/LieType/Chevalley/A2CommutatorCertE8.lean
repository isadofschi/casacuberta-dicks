/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/A2CommutatorCertE8.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LieType.Chevalley.A2CommutatorCheck
public import CFSG.LieType.Chevalley.NativeMonomial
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

theorem e8_a2CheckRow_0 : a2CheckRow .E8 ⟨0, by decide⟩ = true := by decide +kernel

theorem e8_a2CheckRow_1 : a2CheckRow .E8 ⟨1, by decide⟩ = true := by decide +kernel

theorem e8_a2CheckRow_2 : a2CheckRow .E8 ⟨2, by decide⟩ = true := by decide +kernel

theorem e8_a2CheckRow_3 : a2CheckRow .E8 ⟨3, by decide⟩ = true := by decide +kernel

theorem e8_a2CheckRow_4 : a2CheckRow .E8 ⟨4, by decide⟩ = true := by decide +kernel

theorem e8_a2CheckRow_5 : a2CheckRow .E8 ⟨5, by decide⟩ = true := by decide +kernel

theorem e8_a2CheckRow_6 : a2CheckRow .E8 ⟨6, by decide⟩ = true := by decide +kernel

theorem e8_a2CheckRow_7 : a2CheckRow .E8 ⟨7, by decide⟩ = true := by decide +kernel

theorem a2CheckAll_E8 : a2CheckAll .E8 = true :=
  a2CheckAll_of_rows fun i => by
    fin_cases i
    exacts [e8_a2CheckRow_0, e8_a2CheckRow_1, e8_a2CheckRow_2, e8_a2CheckRow_3,
      e8_a2CheckRow_4, e8_a2CheckRow_5, e8_a2CheckRow_6, e8_a2CheckRow_7]

end CFSG.LieType.Chevalley.RootOps
