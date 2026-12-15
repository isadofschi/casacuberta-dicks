/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `Certificates/Certificate77.lean`.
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

namespace CertificateChecks.Batch77

open CFSG CFSG.LieType CFSG.LieType.Steinberg CFSG.LieType.Steinberg.Adjoint

private theorem e6AdjData_checkWeyl_0 : e6AdjData.checkWeylRange 0 24 = true := by decide +kernel
private theorem e6AdjData_checkWeyl_1 : e6AdjData.checkWeylRange 24 24 = true := by decide +kernel
private theorem e6AdjData_checkWeyl_2 : e6AdjData.checkWeylRange 48 24 = true := by decide +kernel

end CertificateChecks.Batch77

namespace Certificates

open CertificateChecks

open CFSG CFSG.LieType CFSG.LieType.Steinberg CFSG.LieType.Steinberg.Adjoint in
theorem certificate77 : (e6AdjData.checkWeylRange 0 24 = true)
    ∧ (e6AdjData.checkWeylRange 24 24 = true)
    ∧ (e6AdjData.checkWeylRange 48 24 = true) := by
  exact ⟨CertificateChecks.Batch77.e6AdjData_checkWeyl_0, CertificateChecks.Batch77.e6AdjData_checkWeyl_1, CertificateChecks.Batch77.e6AdjData_checkWeyl_2⟩

end Certificates
