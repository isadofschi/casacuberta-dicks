/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Steinberg/Adjoint/CertE6Pairs.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.LieType.Steinberg.Adjoint.CertE6Inputs
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import Certificates.Certificate76
public import Mathlib
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix


public section

namespace CFSG.LieType.Steinberg.Adjoint

theorem e6AdjData_checkPairs_0 : e6AdjData.checkPairsRange 0 24 = true := by
  exact Certificates.certificate76.1

theorem e6AdjData_checkPairs_1 : e6AdjData.checkPairsRange 24 24 = true := by
  exact Certificates.certificate76.2.1

theorem e6AdjData_checkPairs_2 : e6AdjData.checkPairsRange 48 24 = true := by
  exact Certificates.certificate76.2.2

end CFSG.LieType.Steinberg.Adjoint
