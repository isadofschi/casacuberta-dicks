/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `Certificates/Certificate116.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Minuscule.CertInputs
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.Minuscule.ValidInputs
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Basic.Real.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.Order.SupIndep

public noncomputable section

open CFSG CFSG.LieType CFSG.LieType.Steinberg CFSG.LieType.Steinberg.Minuscule

end

namespace CertificateChecks.Batch116

open CFSG CFSG.LieType CFSG.LieType.Steinberg CFSG.LieType.Steinberg.Minuscule

open CFSG.Blueprint.Chevalley

namespace MinData

variable {τ : Tag} (D : MinData τ)

namespace Valid

variable {D} (hV : D.Valid)
include hV

end Valid

end MinData

private theorem e6Data_checkExtra : e6Data.checkExtra = true := by decide +kernel

private theorem e7Data_checkExtra : e7Data.checkExtra = true := by decide +kernel

end CertificateChecks.Batch116

public section

namespace Certificates

open CertificateChecks

open CFSG CFSG.LieType CFSG.LieType.Steinberg CFSG.LieType.Steinberg.Minuscule in
open CFSG.Blueprint.Chevalley in
theorem certificate116 : (e6Data.checkExtra = true)
    ∧ (e7Data.checkExtra = true) := by
  exact ⟨CertificateChecks.Batch116.e6Data_checkExtra, CertificateChecks.Batch116.e7Data_checkExtra⟩

end Certificates
