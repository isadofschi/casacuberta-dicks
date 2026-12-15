/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentInitial/PerfectCentralQuotientOuter.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentClassification.PerfectAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.LocalAnalysis.ComponentInitial.GroupOuter
public import CFSG.Open.OrderForm
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import Mathlib
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.Tactic.Basic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.LocalAnalysis.ComponentInitial

open Subgroup CFSG.ComponentClassification
open CFSG.ComponentClassification.OuterAutomorphisms (Outer inner centerQuotient_conj)
open CFSG.ComponentClassification.PerfectAutomorphisms (centerQuotientHom)

variable (L : Type*) [Group L]

theorem inner_le_ker_outerOfCenterQuotient : inner L ≤ (outerOfCenterQuotient L).ker := by
  rintro _ ⟨x, rfl⟩
  rw [MonoidHom.mem_ker, outerOfCenterQuotient, MonoidHom.comp_apply, centerQuotient_conj]
  exact (QuotientGroup.eq_one_iff _).2 ⟨_, rfl⟩

@[expose] noncomputable def outerCenterQuotientHom : Outer L →* Outer (L ⧸ center L) :=
  QuotientGroup.lift (inner L) (outerOfCenterQuotient L) (inner_le_ker_outerOfCenterQuotient L)

theorem outerCenterQuotientHom_mk (a : MulAut L) :
    outerCenterQuotientHom L (QuotientGroup.mk a) =
      QuotientGroup.mk (centerQuotientHom L a) :=
  rfl

theorem outerCenterQuotientHom_injective [Group.IsPerfect L] :
    Function.Injective (outerCenterQuotientHom L) := by
  rw [injective_iff_map_eq_one]
  intro q hq
  obtain ⟨a, rfl⟩ := QuotientGroup.mk_surjective q
  obtain ⟨x, hx⟩ := exists_conj_eq_of_outerOfCenterQuotient_eq_one hq
  exact (QuotientGroup.eq_one_iff a).2 ⟨x, hx⟩

theorem perfect_central_quotient_Schreier [Group.IsPerfect L] :
    Function.Injective (outerCenterQuotientHom L) ∧
    (∀ a : MulAut L, outerCenterQuotientHom L (QuotientGroup.mk a) =
      QuotientGroup.mk (centerQuotientHom L a)) ∧
    (Group.IsSolvable (Outer (L ⧸ center L)) → Group.IsSolvable (Outer L)) :=
  ⟨outerCenterQuotientHom_injective L, outerCenterQuotientHom_mk L,
    fun _ => Group.isSolvable_of_isSolvable_injective (outerCenterQuotientHom_injective L)⟩

end CFSG.LocalAnalysis.ComponentInitial
