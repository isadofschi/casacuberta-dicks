/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `Certificates/Certificate118.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.LieType.Steinberg.Adjoint.Brackets
public import CFSG.LieType.Steinberg.Adjoint.CertE6Inputs
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import Mathlib
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix

public section

open CFSG CFSG.LieType CFSG.LieType.Steinberg CFSG.LieType.Steinberg.Adjoint

namespace CertificateChecks.Batch118

open CFSG CFSG.LieType CFSG.LieType.Steinberg CFSG.LieType.Steinberg.Adjoint

private theorem e6AdjData_checkTables : e6AdjData.checkTables = true := by decide +kernel

private theorem e6AdjData_checkSimple : e6AdjData.checkSimple = true := by decide +kernel

private theorem e6AdjData_checkPairNorm : e6AdjData.checkPairNorm = true := by decide +kernel

end CertificateChecks.Batch118

namespace Certificates

open CertificateChecks

open CFSG CFSG.LieType CFSG.LieType.Steinberg CFSG.LieType.Steinberg.Adjoint in
theorem certificate118 : (e6AdjData.checkTables = true)
    ∧ (e6AdjData.checkSimple = true)
    ∧ (e6AdjData.checkPairNorm = true) := by
  exact ⟨CertificateChecks.Batch118.e6AdjData_checkTables, CertificateChecks.Batch118.e6AdjData_checkSimple, CertificateChecks.Batch118.e6AdjData_checkPairNorm⟩

end Certificates
