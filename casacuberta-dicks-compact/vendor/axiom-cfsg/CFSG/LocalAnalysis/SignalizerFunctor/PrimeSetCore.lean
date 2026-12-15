/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/SignalizerFunctor/PrimeSetCore.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.SignalizerFunctor.HallExistence
public import CFSG.LocalAnalysis.SignalizerFunctor.HallTransport
public import CFSG.LocalAnalysis.SignalizerFunctor.SignalizerImageIndices
public import CFSG.LocalAnalysis.SignalizerFunctor.SolvableNormalProducts
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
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
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Geometry.Euclidean.Volume.Basic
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
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.NormNum.Irrational
public import Mathlib.Tactic.NormNum.IsCoprime
public import Mathlib.Tactic.NormNum.IsSquare
public import Mathlib.Tactic.NormNum.LegendreSymbol
public import Mathlib.Tactic.NormNum.ModEq
public import Mathlib.Tactic.NormNum.NatFib
public import Mathlib.Tactic.NormNum.NatLog
public import Mathlib.Tactic.NormNum.NatSqrt
public import Mathlib.Tactic.NormNum.Ordinal
public import Mathlib.Tactic.NormNum.Parity
public import Mathlib.Tactic.NormNum.Prime
public import Mathlib.Tactic.NormNum.RealSqrt
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Sheaves.Init
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

universe groupUniverse

namespace CFSG.SignalizerFunctor.Helpers

variable {GroupType : Type groupUniverse} [Group GroupType]

@[expose] def primeSetCore (primes : Set ℕ) : Subgroup GroupType :=
  ⨆ (candidate : Subgroup GroupType)
    (_ : candidate.Normal ∧ primeSupported primes (Nat.card candidate)), candidate

theorem prime_set_core_contains (primes : Set ℕ) (candidate : Subgroup GroupType)
    (normal : candidate.Normal) (supported : primeSupported primes (Nat.card candidate)) :
    candidate ≤ primeSetCore primes :=
  le_iSup_of_le candidate (le_iSup_of_le ⟨normal, supported⟩ le_rfl)

theorem prime_set_core_normal (primes : Set ℕ) :
    (primeSetCore (GroupType := GroupType) primes).Normal := by
  let candidates := {candidate : Subgroup GroupType //
    candidate.Normal ∧ primeSupported primes (Nat.card candidate)}
  let _candidateNormal : ∀ candidate : candidates, candidate.val.Normal :=
    fun candidate => candidate.property.1
  have normal : (⨆ candidate : candidates, candidate.val).Normal := inferInstance
  have equal : (⨆ candidate : candidates, candidate.val) = primeSetCore primes := by
    exact iSup_subtype
  rwa [equal] at normal

theorem prime_set_core_supported [Finite GroupType] (primes : Set ℕ) :
    primeSupported primes (Nat.card (primeSetCore (GroupType := GroupType) primes)) := by
  classical
  let candidates := {candidate : Subgroup GroupType //
    candidate.Normal ∧ primeSupported primes (Nat.card candidate)}
  let _candidateFintype := Fintype.ofFinite candidates
  have finite_join : (Finset.univ : Finset candidates).sup (fun candidate => candidate.val) =
      primeSetCore primes := by
    rw [Finset.sup_univ_eq_iSup]
    exact iSup_subtype
  rw [← finite_join]
  have property : ∀ finiteSet : Finset candidates,
      ((finiteSet.sup (fun candidate => candidate.val)).Normal ∧
        primeSupported primes (Nat.card
          (finiteSet.sup (fun candidate => candidate.val) : Subgroup GroupType))) := by
    intro finiteSet
    induction finiteSet using Finset.induction_on with
    | empty =>
      simp only [Finset.sup_empty]
      exact ⟨inferInstance, by rw [Subgroup.card_bot]; exact prime_supported_one primes⟩
    | @insert candidate finiteSet not_member induction_hypothesis =>
      rw [Finset.sup_insert]
      let := candidate.property.1
      let := induction_hypothesis.1
      exact ⟨inferInstance, prime_supported_sup_of_normalizing primes _ _
        Subgroup.le_normalizer_of_normal candidate.property.2 induction_hypothesis.2⟩
  exact (property Finset.univ).2

theorem prime_set_core_map_equiv [Finite GroupType] (primes : Set ℕ)
    (automorphism : GroupType ≃* GroupType) :
    (primeSetCore primes).map automorphism.toMonoidHom = primeSetCore primes := by
  have map_le : ∀ equivalence : GroupType ≃* GroupType,
      (primeSetCore primes).map equivalence.toMonoidHom ≤ primeSetCore primes := by
    intro equivalence
    apply prime_set_core_contains
    · exact (prime_set_core_normal primes).map equivalence.toMonoidHom equivalence.surjective
    · rw [Subgroup.card_map_of_injective equivalence.injective]
      exact prime_set_core_supported primes
  apply le_antisymm (map_le automorphism)
  have inverse_le := Subgroup.map_mono (f := automorphism.toMonoidHom) (map_le automorphism.symm)
  rw [Subgroup.map_map] at inverse_le
  have composition : automorphism.toMonoidHom.comp automorphism.symm.toMonoidHom =
      MonoidHom.id GroupType := by
    ext element
    exact automorphism.apply_symm_apply element
  rwa [composition, Subgroup.map_id] at inverse_le

theorem prime_set_core_characteristic [Finite GroupType] (primes : Set ℕ) :
    (primeSetCore (GroupType := GroupType) primes).Characteristic :=
  Subgroup.characteristic_iff_map_eq.mpr (prime_set_core_map_equiv primes)

theorem prime_set_core_quotient_trivial [Finite GroupType] (primes : Set ℕ) :
    let core := primeSetCore (GroupType := GroupType) primes
    let _normal := prime_set_core_normal (GroupType := GroupType) primes
    primeSetCore (GroupType := GroupType ⧸ core) primes = ⊥ := by
  let core := primeSetCore (GroupType := GroupType) primes
  let _normal := prime_set_core_normal (GroupType := GroupType) primes
  let quotientCore := primeSetCore (GroupType := GroupType ⧸ core) primes
  let projection := QuotientGroup.mk' core
  have preimage_normal : (quotientCore.comap projection).Normal := by
    let := prime_set_core_normal (GroupType := GroupType ⧸ core) primes
    infer_instance
  have contains_core : core ≤ quotientCore.comap projection := by
    intro element member
    change projection element ∈ quotientCore
    have trivial : projection element = 1 := (QuotientGroup.eq_one_iff _).mpr member
    rw [trivial]
    exact quotientCore.one_mem
  let restricted := subgroupImageHom projection (quotientCore.comap projection)
  have image_eq : (quotientCore.comap projection).map projection = quotientCore :=
    Subgroup.map_comap_eq_self_of_surjective (QuotientGroup.mk'_surjective core) quotientCore
  have preimage_supported : primeSupported primes (Nat.card (quotientCore.comap projection)) := by
    have kernel_supported : primeSupported primes (Nat.card restricted.ker) := by
      have kernel_embeds : restricted.ker.map (quotientCore.comap projection).subtype ≤ core := by
        rintro element ⟨representative, member, rfl⟩
        apply (QuotientGroup.eq_one_iff _).mp
        exact congrArg Subtype.val member
      have supported_image := prime_supported_of_dvd primes (prime_set_core_supported primes)
        (Subgroup.card_dvd_of_le kernel_embeds)
      rwa [Subgroup.card_map_of_injective (quotientCore.comap projection).subtype_injective]
        at supported_image
    have image_supported : primeSupported primes
        (Nat.card ((quotientCore.comap projection).map projection)) := by
      rw [image_eq]
      exact prime_set_core_supported primes
    have card_formula := restricted.ker.card_mul_index
    rw [Subgroup.index_ker] at card_formula
    have range_top : restricted.range = ⊤ :=
      MonoidHom.range_eq_top.mpr (subgroup_image_hom_surjective projection _)
    rw [range_top, Subgroup.card_top] at card_formula
    rw [← card_formula]
    exact prime_supported_mul primes kernel_supported image_supported
  have preimage_le := prime_set_core_contains primes (quotientCore.comap projection)
    preimage_normal preimage_supported
  have image_le := Subgroup.map_mono (f := projection) preimage_le
  rw [image_eq] at image_le
  have mapped_core : core.map projection = ⊥ := by
    change core.map (QuotientGroup.mk' core) = ⊥
    exact (Subgroup.map_eq_bot_iff core).mpr (by rw [QuotientGroup.ker_mk'])
  rw [mapped_core] at image_le
  exact le_bot_iff.mp image_le

end CFSG.SignalizerFunctor.Helpers
