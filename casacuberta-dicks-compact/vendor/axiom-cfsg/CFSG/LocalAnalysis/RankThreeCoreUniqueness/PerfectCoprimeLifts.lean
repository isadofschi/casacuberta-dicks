/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/RankThreeCoreUniqueness/PerfectCoprimeLifts.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `derivedSeries*` → `Subgroup.derivedSeries*` (Mathlib rename).

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.RankThreeCoreUniqueness.BaerTrick
public import CFSG.LocalAnalysis.RankThreeCoreUniqueness.CentralComponentLifts
public import CFSG.LocalAnalysis.RankThreeCoreUniqueness.PrimeComplementCore
public import CFSG.Open.Defs
public import CFSG.Open.MatrixModelCore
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

open CFSG.Open
open CFSG.Open

namespace CFSG.RankThreeCoreUniqueness.Helpers

theorem finite_surjective_perfect_image_has_characteristic_perfect_lift
    {G Image : Type*} [Group G] [Finite G] [Group Image] [Group.IsPerfect Image]
    (homomorphism : G →* Image) (hsurjective : Function.Surjective homomorphism) :
    ∃ perfectGroup : Subgroup G, perfectGroup.Characteristic ∧ Group.IsPerfect perfectGroup ∧
      Subgroup.map homomorphism perfectGroup = ⊤ := by
  classical
  obtain ⟨perfectGroup, hminimal⟩ := (Set.toFinite (Set.range (Subgroup.derivedSeries G))).exists_minimal
    ⟨Subgroup.derivedSeries G 0, ⟨0, rfl⟩⟩
  obtain ⟨index, rfl⟩ := hminimal.prop
  have hnext : Subgroup.derivedSeries G (index + 1) = Subgroup.derivedSeries G index :=
    hminimal.eq_of_le ⟨index + 1, rfl⟩ (Subgroup.derivedSeries_antitone G (Nat.le_succ index))
  have hperfect : Group.IsPerfect (Subgroup.derivedSeries G index) := by
    apply Subgroup.isPerfect_iff.mpr
    rwa [Subgroup.derivedSeries_succ] at hnext
  have himage := Subgroup.derivedSeries_le_map_derivedSeries hsurjective index
  rw [Group.IsPerfect.derivedSeries_eq_top] at himage
  exact ⟨Subgroup.derivedSeries G index, inferInstance, hperfect, top_le_iff.mp himage⟩

theorem coprime_kernel_trivial_image_primeComplementCore_eq_kernel
    {G Image : Type*} [Group G] [Finite G] [Group Image] [Finite Image]
    (prime : ℕ) (homomorphism : G →* Image) (hsurjective : Function.Surjective homomorphism)
    (hkernel : prime.Coprime (Nat.card homomorphism.ker))
    (himageCore : primeComplementCore (G := Image) prime = ⊥) :
    primeComplementCore (G := G) prime = homomorphism.ker := by
  apply le_antisymm
  · have himage := normal_coprime_le_primeComplementCore prime
      (Subgroup.map homomorphism (primeComplementCore prime))
      ((primeComplementCore_normal prime).map homomorphism hsurjective)
      ((primeComplementCore_coprime prime).of_dvd_right
        ((primeComplementCore prime).card_map_dvd homomorphism))
    rw [himageCore] at himage
    intro element helement
    exact Subgroup.mem_bot.mp (himage ⟨element, helement, rfl⟩)
  · exact normal_coprime_le_primeComplementCore prime homomorphism.ker inferInstance hkernel

theorem normal_subgroupOf_comap
    {G Image : Type*} [Group G] [Group Image] (homomorphism : G →* Image)
    (subgroup overgroup : Subgroup Image) (hbound : subgroup ≤ overgroup)
    (hnormal : (subgroup.subgroupOf overgroup).Normal) :
    ((Subgroup.comap homomorphism subgroup).subgroupOf
      (Subgroup.comap homomorphism overgroup)).Normal := by
  apply (Subgroup.normal_subgroupOf_iff (Subgroup.comap_mono hbound)).mpr
  intro element conjugator helement hconjugator
  change homomorphism (conjugator * element * conjugator⁻¹) ∈ subgroup
  rw [map_mul, map_mul, map_inv]
  exact (Subgroup.normal_subgroupOf_iff hbound).mp hnormal
    (homomorphism element) (homomorphism conjugator) helement hconjugator

theorem cfsg_isSubnormal_comap
    {G Image : Type*} [Group G] [Group Image] (homomorphism : G →* Image)
    {subgroup overgroup : Subgroup Image} (hsubnormal : IsSubnormal subgroup overgroup) :
    IsSubnormal (Subgroup.comap homomorphism subgroup) (Subgroup.comap homomorphism overgroup) :=
  hsubnormal.comap homomorphism

theorem coprime_extension_perfect_subnormal_has_perfect_lift
    {G Image : Type*} [Group G] [Finite G] [Group Image] [Finite Image]
    (prime : ℕ) (homomorphism : G →* Image) (hsurjective : Function.Surjective homomorphism)
    (hkernel : prime.Coprime (Nat.card homomorphism.ker))
    (perfectImage : Subgroup Image) (hperfect : Group.IsPerfect perfectImage)
    (hsubnormal : IsSubnormal perfectImage ⊤)
    (himageCore : primeComplementCore (G := perfectImage) prime = ⊥) :
    ∃ perfectLift : Subgroup G, Group.IsPerfect perfectLift ∧ IsSubnormal perfectLift ⊤ ∧
      Subgroup.map homomorphism perfectLift = perfectImage ∧
      ∃ liftedMap : perfectLift →* perfectImage, Function.Surjective liftedMap ∧
        primeComplementCore (G := perfectLift) prime = liftedMap.ker ∧
        Nonempty ((perfectLift ⧸ primeComplementCore prime) ≃* perfectImage) := by
  let : Group.IsPerfect perfectImage := hperfect
  let preimageGroup := Subgroup.comap homomorphism perfectImage
  let restrictedMap : preimageGroup →* perfectImage :=
    (homomorphism.comp preimageGroup.subtype).codRestrict perfectImage
      (fun element => element.property)
  have hrestrictedSurjective : Function.Surjective restrictedMap := by
    intro element
    obtain ⟨preimage, hpreimage⟩ := hsurjective element.val
    have hmem : preimage ∈ preimageGroup := by
      change homomorphism preimage ∈ perfectImage
      rw [hpreimage]
      exact element.property
    exact ⟨⟨preimage, hmem⟩, Subtype.ext hpreimage⟩
  obtain ⟨residualGroup, hcharacteristic, hresidualPerfect, hresidualImage⟩ :=
    finite_surjective_perfect_image_has_characteristic_perfect_lift
      restrictedMap hrestrictedSurjective
  let : residualGroup.Characteristic := hcharacteristic
  let perfectLift := Subgroup.map preimageGroup.subtype residualGroup
  let liftEquiv := residualGroup.equivMapOfInjective preimageGroup.subtype
    preimageGroup.subtype_injective
  let residualMap := restrictedMap.comp residualGroup.subtype
  have hresidualSurjective : Function.Surjective residualMap := by
    apply MonoidHom.range_eq_top.mp
    rw [MonoidHom.range_comp, Subgroup.range_subtype]
    exact hresidualImage
  let liftedMap := residualMap.comp liftEquiv.symm.toMonoidHom
  have hliftedSurjective : Function.Surjective liftedMap :=
    hresidualSurjective.comp liftEquiv.symm.surjective
  have hliftedPerfect : Group.IsPerfect perfectLift := by
    apply Subgroup.isPerfect_iff.mpr
    dsimp only [perfectLift]
    rw [← Subgroup.map_commutator, Subgroup.isPerfect_iff.mp hresidualPerfect]
  have hpreimageSubnormal : IsSubnormal preimageGroup ⊤ := by
    simpa only [Subgroup.comap_top] using cfsg_isSubnormal_comap homomorphism hsubnormal
  have hliftedSubnormal : IsSubnormal perfectLift ⊤ :=
    IsSubnormal.step (Subgroup.map_subtype_le _)
      (mapped_internal_normal_subgroup_normal_subgroupOf preimageGroup residualGroup inferInstance)
      hpreimageSubnormal
  have hcompatibility : perfectImage.subtype.comp liftedMap =
      homomorphism.comp perfectLift.subtype := by
    ext element
    change homomorphism (preimageGroup.subtype
      (residualGroup.subtype (liftEquiv.symm element))) = homomorphism element.val
    exact congrArg homomorphism (congrArg Subtype.val (liftEquiv.apply_symm_apply element))
  have hkernelMap : Subgroup.map perfectLift.subtype liftedMap.ker ≤ homomorphism.ker := by
    rintro element ⟨preimage, hpreimage, rfl⟩
    have hcompat := DFunLike.congr_fun hcompatibility preimage
    change perfectImage.subtype (liftedMap preimage) = homomorphism preimage.val at hcompat
    rw [hpreimage, map_one] at hcompat
    exact hcompat.symm
  have hliftedKernelCoprime : prime.Coprime (Nat.card liftedMap.ker) := by
    have hdivides := Subgroup.card_dvd_of_le hkernelMap
    rw [Subgroup.card_map_of_injective perfectLift.subtype_injective] at hdivides
    exact hkernel.of_dvd_right hdivides
  have hliftedCore := coprime_kernel_trivial_image_primeComplementCore_eq_kernel prime
    liftedMap hliftedSurjective hliftedKernelCoprime himageCore
  have himage : Subgroup.map homomorphism perfectLift = perfectImage := by
    apply le_antisymm
    · rintro element ⟨preimage, hpreimage, rfl⟩
      have hcompat := DFunLike.congr_fun hcompatibility ⟨preimage, hpreimage⟩
      exact hcompat ▸ (liftedMap ⟨preimage, hpreimage⟩).property
    · intro element helement
      obtain ⟨preimage, hpreimage⟩ := hliftedSurjective ⟨element, helement⟩
      refine ⟨preimage.val, preimage.property, ?_⟩
      have hcompat := DFunLike.congr_fun hcompatibility preimage
      change (liftedMap preimage).val = homomorphism preimage.val at hcompat
      rw [← hcompat, hpreimage]
  exact ⟨perfectLift, hliftedPerfect, hliftedSubnormal, himage,
    liftedMap, hliftedSurjective, hliftedCore,
    ⟨(QuotientGroup.quotientMulEquivOfEq hliftedCore).trans
      (QuotientGroup.quotientKerEquivOfSurjective liftedMap hliftedSurjective)⟩⟩

end CFSG.RankThreeCoreUniqueness.Helpers
