/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Steinberg/Minuscule/Valid.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Minuscule.Cert
public import CFSG.LieType.Steinberg.Minuscule.CertInputs
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.Minuscule.ValidInputs
public import Certificates.Certificate116
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Basic.Real.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.Order.SupIndep


public noncomputable section

namespace CFSG.LieType.Steinberg.Minuscule

open CFSG.Blueprint.Chevalley

namespace MinData

variable {τ : Tag} (D : MinData τ)

namespace Valid

variable {D} (hV : D.Valid)
include hV

end Valid

end MinData

theorem e6Data_checkExtra : e6Data.checkExtra = true := by
  exact Certificates.certificate116.1

theorem e7Data_checkExtra : e7Data.checkExtra = true := by
  exact Certificates.certificate116.2

theorem e6Data_valid : e6Data.Valid := ⟨e6Data_check, e6Data_checkExtra⟩

theorem e7Data_valid : e7Data.Valid := ⟨e7Data_check, e7Data_checkExtra⟩

end CFSG.LieType.Steinberg.Minuscule
