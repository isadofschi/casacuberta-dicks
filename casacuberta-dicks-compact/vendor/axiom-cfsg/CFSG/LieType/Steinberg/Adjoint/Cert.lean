/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Steinberg/Adjoint/Cert.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import Certificates.Certificate117
public import Mathlib



public section

namespace CFSG.LieType.Steinberg.Adjoint

open CFSG.Blueprint.Chevalley

namespace AVec

end AVec

namespace AdjData

variable {τ : Tag} (D : AdjData τ)

end AdjData

theorem f4Data_checkTables : f4Data.checkTables = true := by
  exact Certificates.certificate117.1

theorem f4Data_checkSimple : f4Data.checkSimple = true := by
  exact Certificates.certificate117.2.1

theorem f4Data_checkWeyl : f4Data.checkWeyl = true := by
  exact Certificates.certificate117.2.2.1

theorem f4Data_checkPairs : f4Data.checkPairs = true := by
  exact Certificates.certificate117.2.2.2.1

theorem e8Data_checkTables : e8Data.checkTables = true := by
  exact Certificates.certificate117.2.2.2.2.1

theorem e8Data_checkSimple : e8Data.checkSimple = true := by
  exact Certificates.certificate117.2.2.2.2.2

theorem f4Data_check : f4Data.checkTables = true ∧ f4Data.checkSimple = true ∧
    f4Data.checkWeyl = true ∧ f4Data.checkPairs = true :=
  ⟨f4Data_checkTables, f4Data_checkSimple, f4Data_checkWeyl, f4Data_checkPairs⟩

end CFSG.LieType.Steinberg.Adjoint
