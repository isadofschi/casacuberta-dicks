/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Certificates/Kernel/Common/AddThm.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Unmodified.
-/
module

public meta import Lean

open Lean

public section

namespace CFSG.KC

meta def addThmDecl (v : TheoremVal) : CoreM Unit := do
  let v := if (← getOptions).getBool `debug.proofAsSorry && (← getEnv).contains ``sorryAx then
    { v with value := mkApp2 (mkConst ``sorryAx [_root_.Lean.Level.zero]) v.type (mkConst ``Bool.false) } else v
  addDecl <| .thmDecl v

end CFSG.KC

end
