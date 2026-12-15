/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/StandardType/F4ExplicitPos/CenterCheckFastPart4.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.LieType.Chevalley.RootOps.Sparse
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LocalAnalysis.StandardType.F4ExplicitPos.CenterCheckFastSteps1
public import CFSG.LocalAnalysis.StandardType.F4ExplicitPos.CenterCheckFastSteps2
public import CFSG.LocalAnalysis.StandardType.F4ExplicitPos.CenterCheckFastSteps3
public import CFSG.LocalAnalysis.StandardType.F4ExplicitPos.CenterCheckFastSteps4
public import CFSG.LocalAnalysis.StandardType.F4ExplicitPos.CenterCheckFastSteps5
public import CFSG.LocalAnalysis.StandardType.F4ExplicitPos.CenterCheckFastSteps6
public import CFSG.LocalAnalysis.StandardType.F4ExplicitPos.CenterCheckFastSteps7
public import Mathlib
public import Mathlib.Data.Nat.Notation
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

@[expose] public section

public noncomputable section

namespace CFSG.StandardType.F4ExplicitPos.CenterCheckFast
open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.Chevalley.RootOps
variable (L : Type) [Field L]
variable {L}

def f4Steps : List (ℕ × ℕ × ℕ × ℕ) :=
  f4StepsChunk1 ++ f4StepsChunk2 ++ f4StepsChunk3 ++ f4StepsChunk4 ++ f4StepsChunk5 ++
    f4StepsChunk6 ++ f4StepsChunk7

end CFSG.StandardType.F4ExplicitPos.CenterCheckFast
end

end
