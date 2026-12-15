/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Steinberg/Adjoint/CertE7.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.Steinberg.Adjoint.Brackets
public import CFSG.LieType.Steinberg.Adjoint.CertE7Data
public import CFSG.LieType.Steinberg.Adjoint.CertE7Pairs
public import CFSG.LieType.Steinberg.Adjoint.CertE7Weyl
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.CertPinnedInputs
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import Certificates.Certificate119
public import Certificates.Certificate78
public import Certificates.Certificate79
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Nat.Digits.Defs
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.Order.SupIndep
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

import Mathlib.Tactic.IntervalCases

public section

namespace CFSG.LieType.Steinberg.Adjoint

open CFSG.Blueprint.Chevalley

theorem e7AdjData_checkTables : e7AdjData.checkTables = true := by
  exact Certificates.certificate119.1

theorem e7AdjData_checkSimple : e7AdjData.checkSimple = true := by
  exact Certificates.certificate119.2.1

theorem e7AdjData_checkPairNorm : e7AdjData.checkPairNorm = true := by
  exact Certificates.certificate119.2.2.1

theorem e7AdjData_nR : AdjData.nR .E7 = 126 := by
  exact Certificates.certificate119.2.2.2.1

theorem e7AdjData_checkWeyl : e7AdjData.checkWeyl = true := by
  rw [AdjData.checkWeyl, e7AdjData_nR, show (126 : ℕ) = 7 * 18 from rfl]
  refine e7AdjData.checkWeylRange_of_slices 0 18 7 fun s hs => ?_
  interval_cases s
  exacts [e7AdjData_checkWeyl_0, e7AdjData_checkWeyl_1, e7AdjData_checkWeyl_2,
    e7AdjData_checkWeyl_3, e7AdjData_checkWeyl_4, e7AdjData_checkWeyl_5, e7AdjData_checkWeyl_6]

theorem e7AdjData_checkPairs : e7AdjData.checkPairs = true := by
  rw [AdjData.checkPairs, e7AdjData_nR, show (126 : ℕ) = 7 * 18 from rfl]
  refine e7AdjData.checkPairsRange_of_slices 0 18 7 fun s hs => ?_
  interval_cases s
  exacts [e7AdjData_checkPairs_0, e7AdjData_checkPairs_1, e7AdjData_checkPairs_2,
    e7AdjData_checkPairs_3, e7AdjData_checkPairs_4, e7AdjData_checkPairs_5,
    e7AdjData_checkPairs_6]

theorem e7AdjData_valid : e7AdjData.Valid :=
  ⟨e7AdjData_checkTables, e7AdjData_checkSimple, e7AdjData_checkWeyl, e7AdjData_checkPairs,
    e7AdjData_checkPairNorm⟩

theorem e7AdjData_checkPinned : e7AdjData.checkPinned = true := by
  exact Certificates.certificate119.2.2.2.2

end CFSG.LieType.Steinberg.Adjoint
