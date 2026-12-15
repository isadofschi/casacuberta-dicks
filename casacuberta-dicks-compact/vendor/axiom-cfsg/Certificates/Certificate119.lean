/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `Certificates/Certificate119.lean`.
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
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.CertPinnedInputs
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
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
public import Mathlib.Tactic.IntervalCases
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public section


open CFSG CFSG.LieType CFSG.LieType.Steinberg CFSG.LieType.Steinberg.Adjoint
open CFSG.Blueprint.Chevalley

public section

open CFSG CFSG.LieType CFSG.LieType.Steinberg CFSG.LieType.Steinberg.Adjoint

namespace CertificateChecks.Batch119

open CFSG CFSG.LieType CFSG.LieType.Steinberg CFSG.LieType.Steinberg.Adjoint

open CFSG.Blueprint.Chevalley

private theorem e7AdjData_checkTables : e7AdjData.checkTables = true := by decide +kernel

private theorem e7AdjData_checkSimple : e7AdjData.checkSimple = true := by decide +kernel

private theorem e7AdjData_checkPairNorm : e7AdjData.checkPairNorm = true := by decide +kernel

private theorem e7AdjData_nR : AdjData.nR .E7 = 126 := by decide +kernel

private theorem e7AdjData_checkPinned : e7AdjData.checkPinned = true := by decide +kernel

end CertificateChecks.Batch119

namespace Certificates

open CertificateChecks

open CFSG CFSG.LieType CFSG.LieType.Steinberg CFSG.LieType.Steinberg.Adjoint in
open CFSG.Blueprint.Chevalley in
theorem certificate119 : (e7AdjData.checkTables = true)
    ∧ (e7AdjData.checkSimple = true)
    ∧ (e7AdjData.checkPairNorm = true)
    ∧ (AdjData.nR .E7 = 126)
    ∧ (e7AdjData.checkPinned = true) := by
  exact ⟨CertificateChecks.Batch119.e7AdjData_checkTables, CertificateChecks.Batch119.e7AdjData_checkSimple, CertificateChecks.Batch119.e7AdjData_checkPairNorm, CertificateChecks.Batch119.e7AdjData_nR, CertificateChecks.Batch119.e7AdjData_checkPinned⟩

end Certificates
