/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Steinberg/Adjoint/CertE7Pairs.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.LieType.Steinberg.Adjoint.CertE7Data
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import Certificates.Certificate78
public import Mathlib
public import Mathlib.Data.Nat.Digits.Defs


public section

namespace CFSG.LieType.Steinberg.Adjoint

theorem e7AdjData_checkPairs_0 : e7AdjData.checkPairsRange 0 18 = true := by
  exact Certificates.certificate78.1

theorem e7AdjData_checkPairs_1 : e7AdjData.checkPairsRange 18 18 = true := by
  exact Certificates.certificate78.2.1

theorem e7AdjData_checkPairs_2 : e7AdjData.checkPairsRange 36 18 = true := by
  exact Certificates.certificate78.2.2.1

theorem e7AdjData_checkPairs_3 : e7AdjData.checkPairsRange 54 18 = true := by
  exact Certificates.certificate78.2.2.2.1

theorem e7AdjData_checkPairs_4 : e7AdjData.checkPairsRange 72 18 = true := by
  exact Certificates.certificate78.2.2.2.2.1

theorem e7AdjData_checkPairs_5 : e7AdjData.checkPairsRange 90 18 = true := by
  exact Certificates.certificate78.2.2.2.2.2.1

theorem e7AdjData_checkPairs_6 : e7AdjData.checkPairsRange 108 18 = true := by
  exact Certificates.certificate78.2.2.2.2.2.2

end CFSG.LieType.Steinberg.Adjoint
