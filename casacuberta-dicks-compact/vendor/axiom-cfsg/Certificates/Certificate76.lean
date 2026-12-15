/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `Certificates/Certificate76.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.LieType.Steinberg.Adjoint.CertE6Inputs
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import Mathlib
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix

public section

open CFSG CFSG.LieType CFSG.LieType.Steinberg CFSG.LieType.Steinberg.Adjoint

namespace CertificateChecks.Batch76

open CFSG CFSG.LieType CFSG.LieType.Steinberg CFSG.LieType.Steinberg.Adjoint

private theorem e6AdjData_checkPairs_0 : e6AdjData.checkPairsRange 0 24 = true := by decide +kernel
private theorem e6AdjData_checkPairs_1 : e6AdjData.checkPairsRange 24 24 = true := by decide +kernel
private theorem e6AdjData_checkPairs_2 : e6AdjData.checkPairsRange 48 24 = true := by decide +kernel

end CertificateChecks.Batch76

namespace Certificates

open CertificateChecks

open CFSG CFSG.LieType CFSG.LieType.Steinberg CFSG.LieType.Steinberg.Adjoint in
theorem certificate76 : (e6AdjData.checkPairsRange 0 24 = true)
    ∧ (e6AdjData.checkPairsRange 24 24 = true)
    ∧ (e6AdjData.checkPairsRange 48 24 = true) := by
  exact ⟨CertificateChecks.Batch76.e6AdjData_checkPairs_0, CertificateChecks.Batch76.e6AdjData_checkPairs_1, CertificateChecks.Batch76.e6AdjData_checkPairs_2⟩

end Certificates
