/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `Certificates/Certificate123.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.LieType.Steinberg.Minuscule.CertInputs
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.TwistedE6.CertInputs
public import Mathlib
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.ToLin

public section

open CFSG CFSG.LieType CFSG.LieType.Steinberg CFSG.LieType.Steinberg.TwistedE6

namespace CertificateChecks.Batch123

open CFSG CFSG.LieType CFSG.LieType.Steinberg CFSG.LieType.Steinberg.TwistedE6

open CFSG.Blueprint.Chevalley CFSG.LieType.Steinberg.Minuscule

private theorem checkPerm_eq : checkPerm = true := by decide +kernel

private theorem checkRho_eq : checkRho = true := by decide +kernel

private theorem checkTranspose_eq : checkTranspose = true := by decide +kernel

private theorem checkSimple_eq : checkSimple = true := by decide +kernel

end CertificateChecks.Batch123

namespace Certificates

open CertificateChecks

open CFSG CFSG.LieType CFSG.LieType.Steinberg CFSG.LieType.Steinberg.TwistedE6 in
open CFSG.Blueprint.Chevalley CFSG.LieType.Steinberg.Minuscule in
theorem certificate123 : (checkPerm = true)
    ∧ (checkRho = true)
    ∧ (checkTranspose = true)
    ∧ (checkSimple = true) := by
  exact ⟨CertificateChecks.Batch123.checkPerm_eq, CertificateChecks.Batch123.checkRho_eq, CertificateChecks.Batch123.checkTranspose_eq, CertificateChecks.Batch123.checkSimple_eq⟩

end Certificates
