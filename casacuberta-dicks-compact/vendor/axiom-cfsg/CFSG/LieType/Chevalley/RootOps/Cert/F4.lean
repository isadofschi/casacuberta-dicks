/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/RootOps/Cert/F4.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.LieType.Chevalley.RootOps.Cert.F4Conj0
public import CFSG.LieType.Chevalley.RootOps.Cert.F4Simple
public import CFSG.LieType.Chevalley.RootOps.Cert.F4Tab
public import CFSG.LieType.Chevalley.RootOps.CertTools
public import CFSG.LieType.Chevalley.RootOps.Instance
public import CFSG.LieType.Chevalley.WeylRoots
public import Certificates.Certificate69
public import Certificates.Certificate70
public import Certificates.Certificate71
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

theorem f4_conjRange_all : conjRange .F4 0 48 = true := by
  have h0 : conjRange .F4 0 48 = true := f4_conjRange_0_48
  exact h0

theorem dataChecks_F4 : DataChecks .F4 := by
  refine dataChecks_of f4_tabCheck f4_allValid ?_ fun j => ?_
  · rw [Tag.rootCertificate_length]
    exact f4_conjRange_all
  · fin_cases j
    · exact f4_simpleRow_0
    · exact f4_simpleRow_1
    · exact f4_simpleRow_2
    · exact f4_simpleRow_3

end CFSG.LieType.Chevalley.RootOps
