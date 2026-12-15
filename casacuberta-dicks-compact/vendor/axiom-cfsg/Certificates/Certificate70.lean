/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `Certificates/Certificate70.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.LieType.Chevalley.RootOps.CertTools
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

namespace CertificateChecks.Batch70

open CFSG CFSG.LieType CFSG.LieType.Chevalley CFSG.LieType.Chevalley.RootOps

private theorem f4_simpleRow_0 : simpleRow .F4 ⟨0, by decide⟩ = true := by decide +kernel

private theorem f4_simpleRow_1 : simpleRow .F4 ⟨1, by decide⟩ = true := by decide +kernel

private theorem f4_simpleRow_2 : simpleRow .F4 ⟨2, by decide⟩ = true := by decide +kernel

private theorem f4_simpleRow_3 : simpleRow .F4 ⟨3, by decide⟩ = true := by decide +kernel

end CertificateChecks.Batch70

namespace Certificates

open CertificateChecks

open CFSG CFSG.LieType CFSG.LieType.Chevalley CFSG.LieType.Chevalley.RootOps in
theorem certificate70 : (simpleRow .F4 ⟨0, by decide⟩ = true)
    ∧ (simpleRow .F4 ⟨1, by decide⟩ = true)
    ∧ (simpleRow .F4 ⟨2, by decide⟩ = true)
    ∧ (simpleRow .F4 ⟨3, by decide⟩ = true) := by
  exact ⟨CertificateChecks.Batch70.f4_simpleRow_0, CertificateChecks.Batch70.f4_simpleRow_1, CertificateChecks.Batch70.f4_simpleRow_2, CertificateChecks.Batch70.f4_simpleRow_3⟩

end Certificates
