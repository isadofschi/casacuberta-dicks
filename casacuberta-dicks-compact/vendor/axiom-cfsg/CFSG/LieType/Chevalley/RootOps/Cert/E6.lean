/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/RootOps/Cert/E6.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.LieType.Chevalley.RootOps.Cert.E6Conj0
public import CFSG.LieType.Chevalley.RootOps.Cert.E6Simple
public import CFSG.LieType.Chevalley.RootOps.Cert.E6Tab
public import CFSG.LieType.Chevalley.RootOps.CertTools
public import CFSG.LieType.Chevalley.RootOps.Instance
public import CFSG.LieType.Chevalley.WeylRoots
public import Certificates.Certificate50
public import Certificates.Certificate51
public import Certificates.Certificate52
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

open CFSG.Blueprint.Chevalley

theorem e6_conjRange_all : conjRange .E6 0 72 = true := by
  have h0 : conjRange .E6 0 72 = true := e6_conjRange_0_72
  exact h0

theorem dataChecks_E6 : DataChecks .E6 := by
  refine dataChecks_of e6_tabCheck e6_allValid ?_ fun j => ?_
  · rw [Tag.rootCertificate_length]
    exact e6_conjRange_all
  · fin_cases j
    · exact e6_simpleRow_0
    · exact e6_simpleRow_1
    · exact e6_simpleRow_2
    · exact e6_simpleRow_3
    · exact e6_simpleRow_4
    · exact e6_simpleRow_5

end CFSG.LieType.Chevalley.RootOps
