/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Certificates/Kernel/Common/BindMap.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Unmodified.
-/
module

public import CFSG.Certificates.Kernel.Common.Bind

public section

namespace CFSG.KC.Bind

@[expose] noncomputable def ofPairs (ps : List (Nat × Nat)) : Nat :=
  ps.foldl (fun M p => mset M p.1 p.2) allFF

end CFSG.KC.Bind

end
