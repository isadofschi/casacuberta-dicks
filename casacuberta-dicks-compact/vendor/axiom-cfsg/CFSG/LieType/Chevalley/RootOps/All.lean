/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/RootOps/All.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.LieType.Chevalley.RootOps.Cert.D4
public import CFSG.LieType.Chevalley.RootOps.Cert.E6
public import CFSG.LieType.Chevalley.RootOps.Cert.E7
public import CFSG.LieType.Chevalley.RootOps.Cert.E8
public import CFSG.LieType.Chevalley.RootOps.Cert.F4
public import CFSG.LieType.Chevalley.RootOps.Cert.G2
public import CFSG.LieType.Chevalley.RootOps.Family
public import CFSG.LieType.Chevalley.RootOps.Instance
public import CFSG.LieType.Chevalley.WeylRoots
public import Mathlib
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public section

namespace CFSG.LieType.Chevalley

open CFSG.Blueprint.Chevalley

theorem RootOps.dataChecks : ∀ τ : Tag, RootOps.DataChecks τ
  | .G2 => RootOps.dataChecks_G2
  | .F4 => RootOps.dataChecks_F4
  | .D4 => RootOps.dataChecks_D4
  | .E6 => RootOps.dataChecks_E6
  | .E7 => RootOps.dataChecks_E7
  | .E8 => RootOps.dataChecks_E8

@[expose] noncomputable def rootOperatorFamily (τ : Tag) : RootOperatorFamily τ :=
  (RootOps.dataChecks τ).family

end CFSG.LieType.Chevalley
