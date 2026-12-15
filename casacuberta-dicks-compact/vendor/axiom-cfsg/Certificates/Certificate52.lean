/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `Certificates/Certificate52.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.LieType.Chevalley.RootOps.Fast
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

open CFSG CFSG.LieType CFSG.LieType.Chevalley CFSG.LieType.Chevalley.RootOps

namespace CertificateChecks.Batch52

open CFSG CFSG.LieType CFSG.LieType.Chevalley CFSG.LieType.Chevalley.RootOps

private theorem e6_tabCheck : tabCheck .E6 = true := by decide +kernel

private theorem e6_allValid : allValid .E6 = true := by decide +kernel

end CertificateChecks.Batch52

namespace Certificates

open CertificateChecks

open CFSG CFSG.LieType CFSG.LieType.Chevalley CFSG.LieType.Chevalley.RootOps in
theorem certificate52 : (tabCheck .E6 = true)
    ∧ (allValid .E6 = true) := by
  exact ⟨CertificateChecks.Batch52.e6_tabCheck, CertificateChecks.Batch52.e6_allValid⟩

end Certificates
