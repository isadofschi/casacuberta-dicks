/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `Certificates/Certificate79.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.LieType.Steinberg.Adjoint.CertE7Data
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import Mathlib
public import Mathlib.Data.Nat.Digits.Defs

public section

open CFSG CFSG.LieType CFSG.LieType.Steinberg CFSG.LieType.Steinberg.Adjoint

namespace CertificateChecks.Batch79

open CFSG CFSG.LieType CFSG.LieType.Steinberg CFSG.LieType.Steinberg.Adjoint

private theorem e7AdjData_checkWeyl_0 : e7AdjData.checkWeylRange 0 18 = true := by
  decide +kernel

private theorem e7AdjData_checkWeyl_1 : e7AdjData.checkWeylRange 18 18 = true := by
  decide +kernel

private theorem e7AdjData_checkWeyl_2 : e7AdjData.checkWeylRange 36 18 = true := by
  decide +kernel

private theorem e7AdjData_checkWeyl_3 : e7AdjData.checkWeylRange 54 18 = true := by
  decide +kernel

private theorem e7AdjData_checkWeyl_4 : e7AdjData.checkWeylRange 72 18 = true := by
  decide +kernel

private theorem e7AdjData_checkWeyl_5 : e7AdjData.checkWeylRange 90 18 = true := by
  decide +kernel

private theorem e7AdjData_checkWeyl_6 : e7AdjData.checkWeylRange 108 18 = true := by
  decide +kernel

end CertificateChecks.Batch79

namespace Certificates

open CertificateChecks

open CFSG CFSG.LieType CFSG.LieType.Steinberg CFSG.LieType.Steinberg.Adjoint in
theorem certificate79 : (e7AdjData.checkWeylRange 0 18 = true)
    ∧ (e7AdjData.checkWeylRange 18 18 = true)
    ∧ (e7AdjData.checkWeylRange 36 18 = true)
    ∧ (e7AdjData.checkWeylRange 54 18 = true)
    ∧ (e7AdjData.checkWeylRange 72 18 = true)
    ∧ (e7AdjData.checkWeylRange 90 18 = true)
    ∧ (e7AdjData.checkWeylRange 108 18 = true) := by
  exact ⟨CertificateChecks.Batch79.e7AdjData_checkWeyl_0, CertificateChecks.Batch79.e7AdjData_checkWeyl_1, CertificateChecks.Batch79.e7AdjData_checkWeyl_2, CertificateChecks.Batch79.e7AdjData_checkWeyl_3, CertificateChecks.Batch79.e7AdjData_checkWeyl_4, CertificateChecks.Batch79.e7AdjData_checkWeyl_5, CertificateChecks.Batch79.e7AdjData_checkWeyl_6⟩

end Certificates
