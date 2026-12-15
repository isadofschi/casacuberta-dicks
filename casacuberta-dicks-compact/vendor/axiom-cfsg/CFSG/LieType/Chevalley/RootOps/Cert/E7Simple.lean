/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/RootOps/Cert/E7Simple.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.LieType.Chevalley.RootOps.CertTools
public import CFSG.LieType.Chevalley.WeylRoots
public import Certificates.Certificate57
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

theorem e7_simpleRow_0 : simpleRow .E7 ⟨0, by decide⟩ = true := by
  exact Certificates.certificate57.1

theorem e7_simpleRow_1 : simpleRow .E7 ⟨1, by decide⟩ = true := by
  exact Certificates.certificate57.2.1

theorem e7_simpleRow_2 : simpleRow .E7 ⟨2, by decide⟩ = true := by
  exact Certificates.certificate57.2.2.1

theorem e7_simpleRow_3 : simpleRow .E7 ⟨3, by decide⟩ = true := by
  exact Certificates.certificate57.2.2.2.1

theorem e7_simpleRow_4 : simpleRow .E7 ⟨4, by decide⟩ = true := by
  exact Certificates.certificate57.2.2.2.2.1

theorem e7_simpleRow_5 : simpleRow .E7 ⟨5, by decide⟩ = true := by
  exact Certificates.certificate57.2.2.2.2.2.1

theorem e7_simpleRow_6 : simpleRow .E7 ⟨6, by decide⟩ = true := by
  exact Certificates.certificate57.2.2.2.2.2.2

end CFSG.LieType.Chevalley.RootOps
