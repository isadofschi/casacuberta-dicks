/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Steinberg/Adjoint/CertE6.lean`.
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
public import Certificates.Certificate118
public import Mathlib
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix


public section

namespace CFSG.LieType.Steinberg.Adjoint

theorem e6AdjData_checkTables : e6AdjData.checkTables = true := by
  exact Certificates.certificate118.1

theorem e6AdjData_checkSimple : e6AdjData.checkSimple = true := by
  exact Certificates.certificate118.2.1

theorem e6AdjData_checkPairNorm : e6AdjData.checkPairNorm = true := by
  exact Certificates.certificate118.2.2

end CFSG.LieType.Steinberg.Adjoint
