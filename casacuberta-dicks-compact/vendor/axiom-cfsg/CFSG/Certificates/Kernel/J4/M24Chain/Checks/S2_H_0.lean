/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Certificates/Kernel/J4/M24Chain/Checks/S2_H_0.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Unmodified.
-/
module

public import CFSG.Certificates.Kernel.Common.LceS
public import CFSG.Certificates.Kernel.J4.M24Chain.Data.S2_Sel
import CFSG.Certificates.Kernel.Common.Harness

public noncomputable section

namespace CFSG.KD.M24S2

theorem sH0 : CFSG.KC.LceS.wordsOK selWT selRT selST INV INV8 (nat_lit 128) HS = true := by
  quickRfl

theorem sH1 : CFSG.KC.LceS.invOK INV INV8 (nat_lit 14) = true := by
  quickRfl

theorem sH2 : CFSG.KC.LceS.aliveOK LVs (nat_lit 1) (nat_lit 26) (nat_lit 23) = true := by
  quickRfl

theorem sH3 : Nat.beq nC (nat_lit 26) = true := by
  quickRfl

end CFSG.KD.M24S2

end
