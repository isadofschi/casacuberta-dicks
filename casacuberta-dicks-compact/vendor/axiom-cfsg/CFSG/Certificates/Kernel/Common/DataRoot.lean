/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Certificates/Kernel/Common/DataRoot.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Unmodified.
-/
module

public meta import Lean

open Lean Elab Command

namespace CFSG.KC

public meta def withDataRoot {α : Type} (root : System.FilePath) (x : CommandElabM α) : CommandElabM α :=
  withScope (fun sc => { sc with opts := sc.opts.set `cfsg.kc.dataRoot root.toString }) x

public meta def dataRoot {m : Type → Type} [Monad m] [MonadOptions m] [MonadLiftT IO m] :
    m System.FilePath := do
  match (← getOptions).get? (α := String) `cfsg.kc.dataRoot with
  | some r => return r
  | _ => monadLift (throw (IO.userError "no data root: data files are read under `#kc_repo` \
      (see the docstring of CFSG/Certificates/Kernel/Common/Repo.lean)") : IO System.FilePath)

end CFSG.KC
