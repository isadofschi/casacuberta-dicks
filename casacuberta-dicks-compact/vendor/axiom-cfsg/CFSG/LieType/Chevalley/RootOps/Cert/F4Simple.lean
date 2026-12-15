/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/RootOps/Cert/F4Simple.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.LieType.Chevalley.RootOps.CertTools
public import CFSG.LieType.Chevalley.WeylRoots
public import Certificates.Certificate70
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

namespace CFSG.LieType.Chevalley.RootOps

theorem f4_simpleRow_0 : simpleRow .F4 ⟨0, by decide⟩ = true := by
  exact Certificates.certificate70.1

theorem f4_simpleRow_1 : simpleRow .F4 ⟨1, by decide⟩ = true := by
  exact Certificates.certificate70.2.1

theorem f4_simpleRow_2 : simpleRow .F4 ⟨2, by decide⟩ = true := by
  exact Certificates.certificate70.2.2.1

theorem f4_simpleRow_3 : simpleRow .F4 ⟨3, by decide⟩ = true := by
  exact Certificates.certificate70.2.2.2

end CFSG.LieType.Chevalley.RootOps
