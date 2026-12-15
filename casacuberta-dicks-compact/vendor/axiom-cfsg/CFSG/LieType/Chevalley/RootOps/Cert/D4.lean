/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/RootOps/Cert/D4.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.LieType.Chevalley.RootOps.Cert.D4Conj0
public import CFSG.LieType.Chevalley.RootOps.Cert.D4Simple
public import CFSG.LieType.Chevalley.RootOps.Cert.D4Tab
public import CFSG.LieType.Chevalley.RootOps.CertTools
public import CFSG.LieType.Chevalley.RootOps.Instance
public import CFSG.LieType.Chevalley.WeylRoots
public import Certificates.Certificate46
public import Certificates.Certificate47
public import Certificates.Certificate48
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

theorem d4_conjRange_all : conjRange .D4 0 24 = true := by
  have h0 : conjRange .D4 0 24 = true := d4_conjRange_0_24
  exact h0

theorem dataChecks_D4 : DataChecks .D4 := by
  refine dataChecks_of d4_tabCheck d4_allValid ?_ fun j => ?_
  · rw [Tag.rootCertificate_length]
    exact d4_conjRange_all
  · fin_cases j
    · exact d4_simpleRow_0
    · exact d4_simpleRow_1
    · exact d4_simpleRow_2
    · exact d4_simpleRow_3

end CFSG.LieType.Chevalley.RootOps
