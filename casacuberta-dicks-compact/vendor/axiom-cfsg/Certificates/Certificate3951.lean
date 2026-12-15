/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `Certificates/Certificate3951.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootCommutatorPairTable
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public section

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley.RootOps

namespace CertificateChecks.Batch3951

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley.RootOps

private theorem closureCheck_E8_0_lo_0 : closureCheck .E8 ⟨0, by decide⟩ 0 120 = true := by
  decide +kernel

private theorem closureCheck_E8_0_hi_1 : closureCheck .E8 ⟨0, by decide⟩ 120 240 = true := by
  decide +kernel

private theorem closureCheck_E8_1_lo_2 : closureCheck .E8 ⟨1, by decide⟩ 0 120 = true := by
  decide +kernel

private theorem closureCheck_E8_1_hi_3 : closureCheck .E8 ⟨1, by decide⟩ 120 240 = true := by
  decide +kernel

private theorem closureCheck_E8_2_lo_4 : closureCheck .E8 ⟨2, by decide⟩ 0 120 = true := by
  decide +kernel

private theorem closureCheck_E8_2_hi_5 : closureCheck .E8 ⟨2, by decide⟩ 120 240 = true := by
  decide +kernel

private theorem closureCheck_E8_3_lo_6 : closureCheck .E8 ⟨3, by decide⟩ 0 120 = true := by
  decide +kernel

private theorem closureCheck_E8_3_hi_7 : closureCheck .E8 ⟨3, by decide⟩ 120 240 = true := by
  decide +kernel

private theorem closureCheck_E8_4_lo_8 : closureCheck .E8 ⟨4, by decide⟩ 0 120 = true := by
  decide +kernel

private theorem closureCheck_E8_4_hi_9 : closureCheck .E8 ⟨4, by decide⟩ 120 240 = true := by
  decide +kernel

private theorem closureCheck_E8_5_lo_10 : closureCheck .E8 ⟨5, by decide⟩ 0 120 = true := by
  decide +kernel

private theorem closureCheck_E8_5_hi_11 : closureCheck .E8 ⟨5, by decide⟩ 120 240 = true := by
  decide +kernel

private theorem closureCheck_E8_6_lo_12 : closureCheck .E8 ⟨6, by decide⟩ 0 120 = true := by
  decide +kernel

private theorem closureCheck_E8_6_hi_13 : closureCheck .E8 ⟨6, by decide⟩ 120 240 = true := by
  decide +kernel

private theorem closureCheck_E8_7_lo_14 : closureCheck .E8 ⟨7, by decide⟩ 0 120 = true := by
  decide +kernel

private theorem closureCheck_E8_7_hi_15 : closureCheck .E8 ⟨7, by decide⟩ 120 240 = true := by
  decide +kernel

private theorem negCheck_E8_16 : negCheck .E8 = true := by
  decide +kernel

private theorem tableCheck_E8_17 : tableCheck .E8 = true := by
  decide +kernel

private theorem sizeCheck_E8_0_18 : sizeCheck .E8 0 = true := by
  decide +kernel

private theorem sizeCheck_E8_1_19 : sizeCheck .E8 1 = true := by
  decide +kernel

private theorem sizeCheck_E8_2_20 : sizeCheck .E8 2 = true := by
  decide +kernel

end CertificateChecks.Batch3951

namespace Certificates

open CertificateChecks

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley.RootOps in
theorem certificate3951 : ((closureCheck .E8 ⟨0, by decide⟩ 0 120 = true ∧
          closureCheck .E8 ⟨0, by decide⟩ 120 240 = true)
      ∧ (closureCheck .E8 ⟨1, by decide⟩ 0 120 = true ∧
          closureCheck .E8 ⟨1, by decide⟩ 120 240 = true)
      ∧ (closureCheck .E8 ⟨2, by decide⟩ 0 120 = true ∧
          closureCheck .E8 ⟨2, by decide⟩ 120 240 = true)
      ∧ (closureCheck .E8 ⟨3, by decide⟩ 0 120 = true ∧
          closureCheck .E8 ⟨3, by decide⟩ 120 240 = true)
      ∧ (closureCheck .E8 ⟨4, by decide⟩ 0 120 = true ∧
          closureCheck .E8 ⟨4, by decide⟩ 120 240 = true)
      ∧ (closureCheck .E8 ⟨5, by decide⟩ 0 120 = true ∧
          closureCheck .E8 ⟨5, by decide⟩ 120 240 = true)
      ∧ (closureCheck .E8 ⟨6, by decide⟩ 0 120 = true ∧
          closureCheck .E8 ⟨6, by decide⟩ 120 240 = true)
      ∧ (closureCheck .E8 ⟨7, by decide⟩ 0 120 = true ∧
          closureCheck .E8 ⟨7, by decide⟩ 120 240 = true))
    ∧ negCheck .E8 = true ∧ tableCheck .E8 = true
      ∧ sizeCheck .E8 0 = true ∧ sizeCheck .E8 1 = true ∧ sizeCheck .E8 2 = true := by
  exact ⟨⟨⟨CertificateChecks.Batch3951.closureCheck_E8_0_lo_0, CertificateChecks.Batch3951.closureCheck_E8_0_hi_1⟩,
    ⟨CertificateChecks.Batch3951.closureCheck_E8_1_lo_2, CertificateChecks.Batch3951.closureCheck_E8_1_hi_3⟩,
    ⟨CertificateChecks.Batch3951.closureCheck_E8_2_lo_4, CertificateChecks.Batch3951.closureCheck_E8_2_hi_5⟩,
    ⟨CertificateChecks.Batch3951.closureCheck_E8_3_lo_6, CertificateChecks.Batch3951.closureCheck_E8_3_hi_7⟩,
    ⟨CertificateChecks.Batch3951.closureCheck_E8_4_lo_8, CertificateChecks.Batch3951.closureCheck_E8_4_hi_9⟩,
    ⟨CertificateChecks.Batch3951.closureCheck_E8_5_lo_10, CertificateChecks.Batch3951.closureCheck_E8_5_hi_11⟩,
    ⟨CertificateChecks.Batch3951.closureCheck_E8_6_lo_12, CertificateChecks.Batch3951.closureCheck_E8_6_hi_13⟩,
    ⟨CertificateChecks.Batch3951.closureCheck_E8_7_lo_14, CertificateChecks.Batch3951.closureCheck_E8_7_hi_15⟩⟩,
    CertificateChecks.Batch3951.negCheck_E8_16, CertificateChecks.Batch3951.tableCheck_E8_17, CertificateChecks.Batch3951.sizeCheck_E8_0_18,
    CertificateChecks.Batch3951.sizeCheck_E8_1_19, CertificateChecks.Batch3951.sizeCheck_E8_2_20⟩

end Certificates
