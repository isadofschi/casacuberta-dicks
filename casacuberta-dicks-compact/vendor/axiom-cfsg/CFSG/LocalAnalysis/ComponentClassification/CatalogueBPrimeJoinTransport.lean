/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentClassification/CatalogueBPrimeJoinTransport.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Foundations.Basic
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBAlternatingSymmetric
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBPrimeJoinConvention
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBPrimeJoinResidual
public import CFSG.LocalAnalysis.ComponentClassification.Components
public import CFSG.LocalAnalysis.ComponentClassification.LBalancePrimeCore
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.Open.Defs
public import CFSG.Open.OrderForm
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.ComponentClassification.CatalogueBPrimeJoin

theorem primeResidual_eq_top_of_equiv {G H : Type*} [Group G] [Group H]
    (p : ℕ) (e : G ≃* H) (hgenerated : primeResidual p G = ⊤) :
    primeResidual p H = ⊤ := by
  have h := primeResidual_map_equiv p e
  rw [hgenerated, Subgroup.map_top_of_surjective e.toMonoidHom e.surjective] at h
  exact h.symm

theorem quasisimple_primeCore_quotient_of_equiv {G H : Type*} [Group G] [Group H]
    (p : ℕ) (e : G ≃* H) (hquasisimple : CFSG.IsQuasisimple (G ⧸ pPrimeCore p G)) :
    CFSG.IsQuasisimple (H ⧸ pPrimeCore p H) := by
  exact CatalogueBAlternating.quasisimple_iff_native.mpr
    (Components.quasisimple_of_equiv
      (QuotientGroup.congr (pPrimeCore p G) (pPrimeCore p H) e
        (pPrimeCore_map_iso p e)).symm
      (CatalogueBAlternating.quasisimple_iff_native.mp hquasisimple))

theorem pComponent_subgroupOf_iff {G : Type*} [Group G] [Finite G]
    (p : ℕ) [Fact p.Prime] (L H : Subgroup G) (hle : L ≤ H) :
    CFSG.IsPComponent p (L.subgroupOf H) ↔ (L.subgroupOf H).IsSubnormal ∧
      primeResidual p L = ⊤ ∧ CFSG.IsQuasisimple (L ⧸ pPrimeCore p L) := by
  let e := Subgroup.subgroupOfEquivOfLe hle
  constructor
  · intro hL
    obtain ⟨hsubnormal, hgenerated, hquasisimple⟩ :=
      (pComponent_iff_subnormal_generated_quasisimple p _).mp hL
    exact ⟨hsubnormal, primeResidual_eq_top_of_equiv p e hgenerated,
      quasisimple_primeCore_quotient_of_equiv p e hquasisimple⟩
  · rintro ⟨hsubnormal, hgenerated, hquasisimple⟩
    exact (pComponent_iff_subnormal_generated_quasisimple p _).mpr
      ⟨hsubnormal, primeResidual_eq_top_of_equiv p e.symm hgenerated,
        quasisimple_primeCore_quotient_of_equiv p e.symm hquasisimple⟩

theorem pComponent_restrict_overgroup {G : Type*} [Group G] [Finite G]
    (p : ℕ) [Fact p.Prime] {L H : Subgroup G} (hL : CFSG.IsPComponent p L)
    (hle : L ≤ H) : CFSG.IsPComponent p (L.subgroupOf H) := by
  obtain ⟨hsubnormal, hgenerated, hquasisimple⟩ :=
    (pComponent_iff_subnormal_generated_quasisimple p L).mp hL
  exact (pComponent_subgroupOf_iff p L H hle).mpr
    ⟨hsubnormal.subgroupOf, hgenerated, hquasisimple⟩

theorem pComponent_extend_subnormal {G : Type*} [Group G] [Finite G]
    (p : ℕ) [Fact p.Prime] (H : Subgroup G) (hH : H.IsSubnormal)
    (L : Subgroup H) (hL : CFSG.IsPComponent p L) : CFSG.IsPComponent p (L.map H.subtype) := by
  obtain ⟨hsubnormal, hgenerated, hquasisimple⟩ :=
    (pComponent_iff_subnormal_generated_quasisimple p L).mp hL
  let e := L.equivMapOfInjective H.subtype H.subtype_injective
  exact (pComponent_iff_subnormal_generated_quasisimple p _).mpr
    ⟨hsubnormal.trans' hH, primeResidual_eq_top_of_equiv p e hgenerated,
      quasisimple_primeCore_quotient_of_equiv p e hquasisimple⟩

theorem pComponent_subnormal_overgroup_iff {G : Type*} [Group G] [Finite G]
    (p : ℕ) [Fact p.Prime] (L H : Subgroup G) (hle : L ≤ H) (hH : H.IsSubnormal) :
    CFSG.IsPComponent p (L.subgroupOf H) ↔ CFSG.IsPComponent p L := by
  constructor
  · intro hL
    have h := pComponent_extend_subnormal p H hH (L.subgroupOf H) hL
    simpa only [Subgroup.map_subgroupOf_eq_of_le hle] using h
  · exact fun hL => pComponent_restrict_overgroup p hL hle

theorem p_component_overgroup_subnormal_transport {G : Type*} [Group G] [Finite G]
    (p : ℕ) (hp : p.Prime) (L H : Subgroup G) (hle : L ≤ H) :
    (CFSG.IsPComponent p L → CFSG.IsPComponent p (L.subgroupOf H)) ∧
      (H.IsSubnormal → CFSG.IsPComponent p (L.subgroupOf H) → CFSG.IsPComponent p L) := by
  let : Fact p.Prime := ⟨hp⟩
  exact ⟨fun hL => pComponent_restrict_overgroup p hL hle,
    fun hH hL => (pComponent_subnormal_overgroup_iff p L H hle hH).mp hL⟩

end CFSG.ComponentClassification.CatalogueBPrimeJoin
