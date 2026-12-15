/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Steinberg/Adjoint/CertE6Valid.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.Steinberg.Adjoint.Brackets
public import CFSG.LieType.Steinberg.Adjoint.CertE6
public import CFSG.LieType.Steinberg.Adjoint.CertE6Inputs
public import CFSG.LieType.Steinberg.Adjoint.CertE6Pairs
public import CFSG.LieType.Steinberg.Adjoint.CertE6Weyl
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import Certificates.Certificate118
public import Certificates.Certificate122
public import Certificates.Certificate76
public import Certificates.Certificate77
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Basic.Real.Basic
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

theorem e6AdjData_nR : AdjData.nR .E6 = 72 := by
  exact Certificates.certificate122

theorem e6AdjData_checkWeyl : e6AdjData.checkWeyl = true := by
  rw [AdjData.checkWeyl, e6AdjData_nR, show (72 : ℕ) = 3 * 24 from rfl]
  refine e6AdjData.checkWeylRange_of_slices 0 24 3 fun s hs => ?_
  interval_cases s
  exacts [e6AdjData_checkWeyl_0, e6AdjData_checkWeyl_1, e6AdjData_checkWeyl_2]

theorem e6AdjData_checkPairs : e6AdjData.checkPairs = true := by
  rw [AdjData.checkPairs, e6AdjData_nR, show (72 : ℕ) = 3 * 24 from rfl]
  refine e6AdjData.checkPairsRange_of_slices 0 24 3 fun s hs => ?_
  interval_cases s
  exacts [e6AdjData_checkPairs_0, e6AdjData_checkPairs_1, e6AdjData_checkPairs_2]

theorem e6AdjData_valid : e6AdjData.Valid :=
  ⟨e6AdjData_checkTables, e6AdjData_checkSimple, e6AdjData_checkWeyl, e6AdjData_checkPairs,
    e6AdjData_checkPairNorm⟩

end CFSG.LieType.Steinberg.Adjoint
