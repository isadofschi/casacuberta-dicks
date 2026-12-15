/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Steinberg/TwistedE6/Cert.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.LieType.Steinberg.Minuscule.CertInputs
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.TwistedE6.CertInputs
public import Certificates.Certificate123
public import Mathlib
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.ToLin


public section

namespace CFSG.LieType.Steinberg.TwistedE6

open CFSG.Blueprint.Chevalley CFSG.LieType.Steinberg.Minuscule

theorem checkPerm_eq : checkPerm = true := by
  exact Certificates.certificate123.1

theorem checkRho_eq : checkRho = true := by
  exact Certificates.certificate123.2.1

theorem checkTranspose_eq : checkTranspose = true := by
  exact Certificates.certificate123.2.2.1

theorem checkSimple_eq : checkSimple = true := by
  exact Certificates.certificate123.2.2.2

end CFSG.LieType.Steinberg.TwistedE6
