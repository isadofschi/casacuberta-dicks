/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentClassification/LBalanceMinimalLifts.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.ComponentClassification.Components
public import CFSG.LocalAnalysis.ComponentClassification.LBalanceComponentLifts
public import CFSG.LocalAnalysis.ComponentClassification.LBalancePrimeCore
public import CFSG.Open.Defs
public import CFSG.Open.GorensteinWalterLBalanceMilestoneDefs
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
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.ComponentClassification.LBalance

open CFSG.Open

variable {G : Type*} [Group G]

theorem componentLift_of_image (p : ℕ) (Y K : Subgroup G)
    (hKY : K ≤ Y) (hcore : lBalancePrimeCore p Y ≤ K)
    (himage : IsComponentOf (quotientImage p Y K) ⊤) :
    lBalanceIsComponentLift p Y K := by
  let q := QuotientGroup.mk' (pPrimeCore p Y)
  have hker : q.ker ≤ K.subgroupOf Y := by
    rw [QuotientGroup.ker_mk']
    intro k hk
    apply hcore
    rw [primeCore_eq_map]
    exact Subgroup.mem_map_of_mem Y.subtype hk
  have hchain : IsSubnormal K Y := by
    apply (subnormal_subgroupOf_iff hKY).mp
    have h := (Components.mathlib_subnormal_of_chain himage.2.1
      Subgroup.IsSubnormal.top).comap q
    change ((K.subgroupOf Y).map q).comap q |>.IsSubnormal at h
    rw [Subgroup.comap_map_eq_self hker] at h
    exact Components.chain_of_mathlib_subnormal h
  have hnormal : ((lBalancePrimeCore p Y).subgroupOf K).Normal := by
    apply (Subgroup.normal_subgroupOf_iff hcore).mpr
    intro member actor hmember hactor
    exact (Subgroup.normal_subgroupOf_iff (primeCore_le p Y)).mp
      (primeCore_normal p Y) member actor hmember (hKY hactor)
  refine ⟨hcore, hchain, hnormal, ?_⟩
  let : ((lBalancePrimeCore p Y).subgroupOf K).Normal := hnormal
  exact Components.quasisimple_of_equiv
    (coreQuotientEquivImage p Y K hKY) himage.2.2

theorem pComponent_iff_minimal_image (p : ℕ) (Y L : Subgroup G) (hLY : L ≤ Y) :
    lBalanceIsPComponent p Y L ↔
      IsSubnormal L Y ∧ IsComponentOf (quotientImage p Y L) ⊤ ∧
      ∀ J : Subgroup G, J ≤ L → IsSubnormal J Y →
        quotientImage p Y J = quotientImage p Y L → J = L := by
  constructor
  · intro hL
    refine ⟨hL.1, pComponent_image p Y L hL, ?_⟩
    intro J hJL hJ hmap
    by_cases hLJ : L ≤ J
    · exact le_antisymm hJL hLJ
    · exact (hL.2.2 J ⟨hJL, hLJ⟩ hJ
        ((quotientImage_eq_iff p Y (hJL.trans hLY) hLY).mp hmap)).elim
  · rintro ⟨hchain, himage, hminimal⟩
    refine ⟨hchain, ?_, ?_⟩
    · apply componentLift_of_image p Y (L ⊔ lBalancePrimeCore p Y)
        (sup_le hLY (primeCore_le p Y)) le_sup_right
      rwa [quotientImage_sup_core p Y L hLY]
    · intro J hJL hJ hsup
      exact hJL.ne (hminimal J hJL.le hJ
        ((quotientImage_eq_iff p Y (hJL.le.trans hLY) hLY).mpr hsup))

theorem pComponent_exists_lift [Finite G] (p : ℕ) (Y : Subgroup G)
    (C : Subgroup (Y ⧸ pPrimeCore p Y)) (hC : IsComponentOf C ⊤) :
    ∃ L : Subgroup G, lBalanceIsPComponent p Y L ∧ quotientImage p Y L = C := by
  let q := QuotientGroup.mk' (pPrimeCore p Y)
  let : Group.IsPerfect C := ⟨hC.2.2.1⟩
  obtain ⟨L₀, hchain, hmap, _, hminimal⟩ := Components.perfect_subnormal_lift
    q (QuotientGroup.mk'_surjective _) C
    (Components.mathlib_subnormal_of_chain hC.2.1 Subgroup.IsSubnormal.top)
  let L := L₀.map Y.subtype
  have hLY : L ≤ Y := Subgroup.map_subtype_le _
  have hinternal : L.subgroupOf Y = L₀ :=
    Subgroup.comap_map_eq_self_of_injective Y.subtype_injective _
  have himage : quotientImage p Y L = C := by
    unfold quotientImage
    rw [hinternal]
    exact hmap
  refine ⟨L, ?_, himage⟩
  apply (pComponent_iff_minimal_image p Y L hLY).mpr
  refine ⟨(subnormal_subgroupOf_iff hLY).mp (hinternal.symm ▸ hchain), himage.symm ▸ hC, ?_⟩
  intro J hJL hJ hJmap
  have hJinternal : J.subgroupOf Y ≤ L₀ := by
    rw [← hinternal]
    exact fun _ hx => hJL hx
  have hJeq := hminimal (J.subgroupOf Y) hJinternal
    ((subnormal_subgroupOf_iff (hJL.trans hLY)).mpr hJ)
    (hJmap.trans himage)
  have h := congrArg (Subgroup.map Y.subtype) hJeq
  simpa only [Subgroup.map_subgroupOf_eq_of_le (hJL.trans hLY)] using h

end CFSG.ComponentClassification.LBalance
