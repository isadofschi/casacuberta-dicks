/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Steinberg/Adjoint/ExtraPairs.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.LieType.Steinberg.Adjoint.Brackets
public import CFSG.LieType.Steinberg.Adjoint.Cert
public import CFSG.LieType.Steinberg.Adjoint.CertE8
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import Certificates.Certificate117
public import Mathlib
public import Mathlib.Tactic.IntervalCases
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix

public section

namespace CFSG.LieType.Steinberg.Adjoint

theorem f4Data_checkPairNorm : f4Data.checkPairNorm = true := by decide +kernel

theorem e8Data_checkPairNorm : e8Data.checkPairNorm = true := by decide +kernel

theorem f4Data_valid : f4Data.Valid :=
  ⟨f4Data_checkTables, f4Data_checkSimple, f4Data_checkWeyl, f4Data_checkPairs,
    f4Data_checkPairNorm⟩

theorem e8Data_valid : e8Data.Valid :=
  ⟨e8Data_checkTables, e8Data_checkSimple, e8Data_checkWeyl, e8Data_checkPairs,
    e8Data_checkPairNorm⟩

end CFSG.LieType.Steinberg.Adjoint
