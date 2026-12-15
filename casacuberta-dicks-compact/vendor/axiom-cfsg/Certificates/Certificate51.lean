/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `Certificates/Certificate51.lean`.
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

namespace CertificateChecks.Batch51

open CFSG CFSG.LieType CFSG.LieType.Chevalley CFSG.LieType.Chevalley.RootOps

private theorem e6_simpleRow_0 : simpleRow .E6 ⟨0, by decide⟩ = true := by decide +kernel

private theorem e6_simpleRow_1 : simpleRow .E6 ⟨1, by decide⟩ = true := by decide +kernel

private theorem e6_simpleRow_2 : simpleRow .E6 ⟨2, by decide⟩ = true := by decide +kernel

private theorem e6_simpleRow_3 : simpleRow .E6 ⟨3, by decide⟩ = true := by decide +kernel

private theorem e6_simpleRow_4 : simpleRow .E6 ⟨4, by decide⟩ = true := by decide +kernel

private theorem e6_simpleRow_5 : simpleRow .E6 ⟨5, by decide⟩ = true := by decide +kernel

end CertificateChecks.Batch51

namespace Certificates

open CertificateChecks

open CFSG CFSG.LieType CFSG.LieType.Chevalley CFSG.LieType.Chevalley.RootOps in
theorem certificate51 : (simpleRow .E6 ⟨0, by decide⟩ = true)
    ∧ (simpleRow .E6 ⟨1, by decide⟩ = true)
    ∧ (simpleRow .E6 ⟨2, by decide⟩ = true)
    ∧ (simpleRow .E6 ⟨3, by decide⟩ = true)
    ∧ (simpleRow .E6 ⟨4, by decide⟩ = true)
    ∧ (simpleRow .E6 ⟨5, by decide⟩ = true) := by
  exact ⟨CertificateChecks.Batch51.e6_simpleRow_0, CertificateChecks.Batch51.e6_simpleRow_1, CertificateChecks.Batch51.e6_simpleRow_2, CertificateChecks.Batch51.e6_simpleRow_3, CertificateChecks.Batch51.e6_simpleRow_4, CertificateChecks.Batch51.e6_simpleRow_5⟩

end Certificates
