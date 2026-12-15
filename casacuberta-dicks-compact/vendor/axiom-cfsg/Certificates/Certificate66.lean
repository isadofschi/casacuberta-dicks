/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `Certificates/Certificate66.lean`.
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

namespace CertificateChecks.Batch66

open CFSG CFSG.LieType CFSG.LieType.Chevalley CFSG.LieType.Chevalley.RootOps

private theorem e8_simpleRow_0 : simpleRow .E8 ⟨0, by decide⟩ = true := by decide +kernel

private theorem e8_simpleRow_1 : simpleRow .E8 ⟨1, by decide⟩ = true := by decide +kernel

private theorem e8_simpleRow_2 : simpleRow .E8 ⟨2, by decide⟩ = true := by decide +kernel

private theorem e8_simpleRow_3 : simpleRow .E8 ⟨3, by decide⟩ = true := by decide +kernel

private theorem e8_simpleRow_4 : simpleRow .E8 ⟨4, by decide⟩ = true := by decide +kernel

private theorem e8_simpleRow_5 : simpleRow .E8 ⟨5, by decide⟩ = true := by decide +kernel

private theorem e8_simpleRow_6 : simpleRow .E8 ⟨6, by decide⟩ = true := by decide +kernel

private theorem e8_simpleRow_7 : simpleRow .E8 ⟨7, by decide⟩ = true := by decide +kernel

end CertificateChecks.Batch66

namespace Certificates

open CertificateChecks

open CFSG CFSG.LieType CFSG.LieType.Chevalley CFSG.LieType.Chevalley.RootOps in
theorem certificate66 : (simpleRow .E8 ⟨0, by decide⟩ = true)
    ∧ (simpleRow .E8 ⟨1, by decide⟩ = true)
    ∧ (simpleRow .E8 ⟨2, by decide⟩ = true)
    ∧ (simpleRow .E8 ⟨3, by decide⟩ = true)
    ∧ (simpleRow .E8 ⟨4, by decide⟩ = true)
    ∧ (simpleRow .E8 ⟨5, by decide⟩ = true)
    ∧ (simpleRow .E8 ⟨6, by decide⟩ = true)
    ∧ (simpleRow .E8 ⟨7, by decide⟩ = true) := by
  exact ⟨CertificateChecks.Batch66.e8_simpleRow_0, CertificateChecks.Batch66.e8_simpleRow_1, CertificateChecks.Batch66.e8_simpleRow_2, CertificateChecks.Batch66.e8_simpleRow_3, CertificateChecks.Batch66.e8_simpleRow_4, CertificateChecks.Batch66.e8_simpleRow_5, CertificateChecks.Batch66.e8_simpleRow_6, CertificateChecks.Batch66.e8_simpleRow_7⟩

end Certificates
