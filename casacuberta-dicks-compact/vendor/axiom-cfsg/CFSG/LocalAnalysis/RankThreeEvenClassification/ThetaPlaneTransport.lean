/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/RankThreeEvenClassification/ThetaPlaneTransport.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.RankThreeEvenClassification.CoreTransport
public import CFSG.LocalAnalysis.RankThreeEvenClassification.ThetaPlane
public import CFSG.LocalAnalysis.RankThreeEvenClassification.ThetaPlaneQuotient
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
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

namespace CFSG.RankThreeEvenClassification.Helpers

universe u v

theorem card_join_of_commuting_subgroups_le {G : Type u} [Group G] [Finite G]
    (first second : Subgroup G)
    (hcommute : ∀ left ∈ first, ∀ right ∈ second, Commute left right) :
    Nat.card (first ⊔ second : Subgroup G) ≤ Nat.card first * Nat.card second := by
  let productHom := first.subtype.noncommCoprod second.subtype
    (fun left right => hcommute left left.property right right.property)
  have hrange : productHom.range = first ⊔ second := by
    apply le_antisymm
    · rintro element ⟨⟨left, right⟩, rfl⟩
      exact Subgroup.mul_mem_sup left.property right.property
    · apply sup_le
      · intro element helement
        refine ⟨(⟨element, helement⟩, 1), ?_⟩
        change element * (1 : G) = element
        exact mul_one element
      · intro element helement
        refine ⟨(1, ⟨element, helement⟩), ?_⟩
        change (1 : G) * element = element
        exact one_mul element
  rw [← hrange, ← Nat.card_prod]
  exact Nat.card_le_card_of_surjective productHom.rangeRestrict
    (MonoidHom.rangeRestrict_surjective productHom)

theorem thetaPlaneIntersection_map_equiv {G : Type u} {H : Type v}
    [Group G] [Group H] [Finite G] [Finite H]
    (prime : ℕ) (hprime : prime.Prime) (equivalence : G ≃* H) (plane : Subgroup G) :
    (thetaPlaneIntersection prime plane).map equivalence.toMonoidHom =
      thetaPlaneIntersection prime (plane.map equivalence.toMonoidHom) := by
  have hcentral : equivalence.toMonoidHom.ker ≤ Subgroup.center G := by
    rw [MonoidHom.ker_eq_bot _ equivalence.injective]
    exact bot_le
  have hkernel : IsPGroup prime equivalence.toMonoidHom.ker := by
    rw [MonoidHom.ker_eq_bot _ equivalence.injective]
    exact IsPGroup.of_bot
  have hsymmCentral : equivalence.symm.toMonoidHom.ker ≤ Subgroup.center H := by
    rw [MonoidHom.ker_eq_bot _ equivalence.symm.injective]
    exact bot_le
  have hsymmKernel : IsPGroup prime equivalence.symm.toMonoidHom.ker := by
    rw [MonoidHom.ker_eq_bot _ equivalence.symm.injective]
    exact IsPGroup.of_bot
  apply le_antisymm
  · exact thetaPlaneIntersection_map_le_of_central_pKernel prime hprime equivalence.toMonoidHom
      equivalence.surjective hcentral hkernel plane
  · apply (Subgroup.map_le_map_iff_of_injective (f := equivalence.symm.toMonoidHom)
      equivalence.symm.injective).mp
    rw [subgroup_map_equiv_symm]
    have hle := thetaPlaneIntersection_map_le_of_central_pKernel prime hprime equivalence.symm.toMonoidHom
      equivalence.symm.surjective hsymmCentral hsymmKernel (plane.map equivalence.toMonoidHom)
    simpa only [subgroup_map_equiv_symm] using hle

theorem thetaPlaneCommutators_map_equiv {G : Type u} {H : Type v}
    [Group G] [Group H] [Finite G] [Finite H]
    (prime : ℕ) (hprime : prime.Prime) (equivalence : G ≃* H) (plane : Subgroup G) :
    (thetaPlaneCommutators prime plane).map equivalence.toMonoidHom =
      thetaPlaneCommutators prime (plane.map equivalence.toMonoidHom) := by
  have hcentral : equivalence.toMonoidHom.ker ≤ Subgroup.center G := by
    rw [MonoidHom.ker_eq_bot _ equivalence.injective]
    exact bot_le
  have hkernel : IsPGroup prime equivalence.toMonoidHom.ker := by
    rw [MonoidHom.ker_eq_bot _ equivalence.injective]
    exact IsPGroup.of_bot
  have hsymmCentral : equivalence.symm.toMonoidHom.ker ≤ Subgroup.center H := by
    rw [MonoidHom.ker_eq_bot _ equivalence.symm.injective]
    exact bot_le
  have hsymmKernel : IsPGroup prime equivalence.symm.toMonoidHom.ker := by
    rw [MonoidHom.ker_eq_bot _ equivalence.symm.injective]
    exact IsPGroup.of_bot
  apply le_antisymm
  · exact thetaPlaneCommutators_map_le_of_central_pKernel prime hprime equivalence.toMonoidHom
      equivalence.surjective hcentral hkernel plane equivalence.injective.injOn
  · apply (Subgroup.map_le_map_iff_of_injective (f := equivalence.symm.toMonoidHom)
      equivalence.symm.injective).mp
    rw [subgroup_map_equiv_symm]
    have hle := thetaPlaneCommutators_map_le_of_central_pKernel prime hprime equivalence.symm.toMonoidHom
      equivalence.symm.surjective hsymmCentral hsymmKernel (plane.map equivalence.toMonoidHom)
      equivalence.symm.injective.injOn
    simpa only [subgroup_map_equiv_symm] using hle

theorem thetaPlaneAlpha_map_equiv {G : Type u} {H : Type v}
    [Group G] [Group H] [Finite G] [Finite H]
    (prime : ℕ) (hprime : prime.Prime) (equivalence : G ≃* H) (plane : Subgroup G) :
    (thetaPlaneAlpha prime plane).map equivalence.toMonoidHom =
      thetaPlaneAlpha prime (plane.map equivalence.toMonoidHom) := by
  rw [thetaPlaneAlpha, Subgroup.map_sup, thetaPlaneCommutators_map_equiv prime hprime,
    thetaPlaneIntersection_map_equiv prime hprime]
  rfl

theorem normalizer_plane_le_normalizer_alpha {G : Type u} [Group G] [Finite G]
    (prime : ℕ) (hprime : prime.Prime) (plane : Subgroup G) :
    Subgroup.normalizer (plane : Set G) ≤ Subgroup.normalizer (thetaPlaneAlpha prime plane : Set G) := by
  intro element helement
  apply Subgroup.mem_normalizer_iff_map_conj_eq.mpr
  change (thetaPlaneAlpha prime plane).map (MulAut.conj element).toMonoidHom = thetaPlaneAlpha prime plane
  rw [thetaPlaneAlpha_map_equiv prime hprime (MulAut.conj element)]
  have hplane : plane.map (MulAut.conj element).toMonoidHom = plane :=
    Subgroup.mem_normalizer_iff_map_conj_eq.mp helement
  rw [hplane]

end CFSG.RankThreeEvenClassification.Helpers
