/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/RootOps/Cert/G2.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.LieType.Chevalley.RootOps.Cert.G2Conj0
public import CFSG.LieType.Chevalley.RootOps.Cert.G2Simple
public import CFSG.LieType.Chevalley.RootOps.Cert.G2Tab
public import CFSG.LieType.Chevalley.RootOps.CertTools
public import CFSG.LieType.Chevalley.RootOps.Instance
public import CFSG.LieType.Chevalley.WeylRoots
public import Certificates.Certificate73
public import Certificates.Certificate74
public import Certificates.Certificate75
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

theorem g2_conjRange_all : conjRange .G2 0 12 = true := by
  have h0 : conjRange .G2 0 12 = true := g2_conjRange_0_12
  exact h0

theorem dataChecks_G2 : DataChecks .G2 := by
  refine dataChecks_of g2_tabCheck g2_allValid ?_ fun j => ?_
  · rw [Tag.rootCertificate_length]
    exact g2_conjRange_all
  · fin_cases j
    · exact g2_simpleRow_0
    · exact g2_simpleRow_1

end CFSG.LieType.Chevalley.RootOps
