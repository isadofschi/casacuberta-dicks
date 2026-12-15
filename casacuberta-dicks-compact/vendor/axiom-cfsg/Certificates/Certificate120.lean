/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `Certificates/Certificate120.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import Mathlib
public import Mathlib.Tactic.IntervalCases

public section

open CFSG CFSG.LieType CFSG.LieType.Steinberg CFSG.LieType.Steinberg.Adjoint

namespace CertificateChecks.Batch120

open CFSG CFSG.LieType CFSG.LieType.Steinberg CFSG.LieType.Steinberg.Adjoint

private theorem e8Data_nR : AdjData.nR .E8 = 240 := by decide +kernel

end CertificateChecks.Batch120

namespace Certificates

open CertificateChecks

open CFSG CFSG.LieType CFSG.LieType.Steinberg CFSG.LieType.Steinberg.Adjoint in
theorem certificate120 : (AdjData.nR .E8 = 240) := by
  exact CertificateChecks.Batch120.e8Data_nR

end Certificates
