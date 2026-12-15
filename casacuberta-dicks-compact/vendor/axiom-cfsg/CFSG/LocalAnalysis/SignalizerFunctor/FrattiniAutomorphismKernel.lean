/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/SignalizerFunctor/FrattiniAutomorphismKernel.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.SignalizerFunctor.FixedGrowth
public import CFSG.LocalAnalysis.SignalizerFunctor.FixedPointLifting
public import CFSG.LocalAnalysis.SignalizerFunctor.InvariantActions
public import CFSG.LocalAnalysis.SignalizerFunctor.TwoStageCore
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
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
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
public import Mathlib.GroupTheory.Schreier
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
public import Mathlib.Order.CompletePartialOrder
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
public import Mathlib.Topology.Order.Hom.Esakia
public import Mathlib.Topology.Sheaves.Init
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

universe groupUniverse

namespace CFSG.SignalizerFunctor.Helpers

variable {GroupType : Type groupUniverse} [Group GroupType] [Finite GroupType]

@[expose] def frattiniAutomorphismKernel (GroupType : Type groupUniverse) [Group GroupType] :
    Subgroup (MulAut GroupType) where
  carrier := {automorphism | ∀ element : GroupType,
    QuotientGroup.mk' (frattini GroupType) (automorphism element) =
      QuotientGroup.mk' (frattini GroupType) element}
  one_mem' := by intro element; rfl
  mul_mem' := by
    intro first second first_member second_member element
    change QuotientGroup.mk' (frattini GroupType) (first (second element)) = _
    rw [first_member, second_member]
  inv_mem' := by
    intro automorphism member element
    have equal := member (automorphism⁻¹ element)
    rw [MulAut.apply_inv_self] at equal
    exact equal.symm

omit [Finite GroupType] in
theorem frattini_automorphism_kernel_normal : (frattiniAutomorphismKernel GroupType).Normal := by
  constructor
  intro automorphism member conjugator element
  have invariant : ∀ actorElement : MulAut GroupType, ∀ value ∈ frattini GroupType,
      actorElement • value ∈ frattini GroupType := by
    intro actorElement value value_member
    exact Subgroup.characteristic_iff_le_comap.mp inferInstance actorElement value_member
  let _action := invariantQuotientAction (frattini GroupType) invariant
  change QuotientGroup.mk' (frattini GroupType) (conjugator (automorphism (conjugator⁻¹ element))) = _
  have equivariant := invariant_quotient_equivariant (frattini GroupType) invariant
  have first_image : QuotientGroup.mk' (frattini GroupType)
      (conjugator (automorphism (conjugator⁻¹ element))) =
      conjugator • QuotientGroup.mk' (frattini GroupType) (automorphism (conjugator⁻¹ element)) :=
    equivariant conjugator (automorphism (conjugator⁻¹ element))
  have second_image : conjugator • QuotientGroup.mk' (frattini GroupType) (conjugator⁻¹ element) =
      QuotientGroup.mk' (frattini GroupType) element := by
    have result := (equivariant conjugator (conjugator⁻¹ element)).symm
    simpa only [MulAut.smul_def, MulAut.apply_inv_self] using result
  exact first_image.trans ((congrArg (fun value => conjugator • value)
    (member (conjugator⁻¹ element))).trans second_image)

theorem frattini_generators_lift (generators : Subgroup GroupType)
    (full_image : generators.map (QuotientGroup.mk' (frattini GroupType)) = ⊤) : generators = ⊤ := by
  have full := congrArg (Subgroup.comap (QuotientGroup.mk' (frattini GroupType))) full_image
  rw [Subgroup.comap_map_eq, QuotientGroup.ker_mk', Subgroup.comap_top] at full
  exact frattini_nongenerating full

theorem frattini_automorphism_kernel_coprime_subgroup_trivial
    (prime other : ℕ) (prime_prime : prime.Prime) (other_prime : other.Prime) (distinct : prime ≠ other)
    (pgroup : IsPGroup prime GroupType) (actor : Subgroup (MulAut GroupType))
    (actor_le : actor ≤ frattiniAutomorphismKernel GroupType) (actor_pgroup : IsPGroup other actor) :
    actor = ⊥ := by
  let _action := MulDistribMulAction.compHom GroupType actor.subtype
  have invariant : ∀ actorElement : actor, ∀ value ∈ frattini GroupType,
      actorElement • value ∈ frattini GroupType := by
    intro actorElement value member
    exact Subgroup.characteristic_iff_le_comap.mp inferInstance actorElement.val member
  let _quotientAction := invariantQuotientAction (frattini GroupType) invariant
  have quotient_fixed : ∀ actorElement : actor, ∀ value : GroupType ⧸ frattini GroupType,
      actorElement • value = value := by
    intro actorElement value
    obtain ⟨representative, rfl⟩ := QuotientGroup.mk'_surjective (frattini GroupType) value
    rw [← invariant_quotient_equivariant (frattini GroupType) invariant]
    exact actor_le actorElement.property representative
  have kernel_coprime : Nat.Coprime other (Nat.card (QuotientGroup.mk' (frattini GroupType)).ker) := by
    rw [QuotientGroup.ker_mk']
    exact prime_coprime_pgroup_card other prime other_prime prime_prime (Ne.symm distinct)
      (pgroup.to_subgroup (frattini GroupType))
  have fixed_full_image : (FixedPoints.subgroup actor GroupType).map
      (QuotientGroup.mk' (frattini GroupType)) = ⊤ := by
    apply top_le_iff.mp
    intro value _
    obtain ⟨representative, projection, fixed⟩ := fixed_point_lifts other other_prime actor_pgroup
      (QuotientGroup.mk' (frattini GroupType)) (QuotientGroup.mk'_surjective (frattini GroupType))
      (invariant_quotient_equivariant (frattini GroupType) invariant) kernel_coprime value
      (fun actorElement => quotient_fixed actorElement value)
    exact ⟨representative, fixed, projection⟩
  have fixed_top := frattini_generators_lift _ fixed_full_image
  apply le_bot_iff.mp
  intro automorphism member
  apply Subgroup.mem_bot.mpr
  apply MulEquiv.ext
  intro value
  have value_fixed : value ∈ FixedPoints.subgroup actor GroupType := by rw [fixed_top]; trivial
  exact value_fixed (⟨automorphism, member⟩ : actor)

theorem frattini_automorphism_kernel_pgroup (prime : ℕ) (prime_prime : prime.Prime)
    (pgroup : IsPGroup prime GroupType) : IsPGroup prime (frattiniAutomorphismKernel GroupType) := by
  apply (prime_supported_singleton_iff_pgroup prime prime_prime _).mp
  intro other other_prime divides
  by_contra distinct
  let : Fact other.Prime := ⟨other_prime⟩
  obtain ⟨subgroup, subgroup_card⟩ := Sylow.exists_subgroup_card_pow_prime other
    (G := frattiniAutomorphismKernel GroupType) (n := 1) (by simpa only [pow_one] using divides)
  have subgroup_pgroup : IsPGroup other subgroup := by
    exact IsPGroup.of_card subgroup_card
  let embedded := subgroup.map (frattiniAutomorphismKernel GroupType).subtype
  have embedded_trivial := frattini_automorphism_kernel_coprime_subgroup_trivial prime other
    prime_prime other_prime (Ne.symm distinct) pgroup embedded (Subgroup.map_subtype_le subgroup)
    (subgroup_pgroup.map _)
  have cardinality := congrArg (fun target : Subgroup (MulAut GroupType) => Nat.card target) embedded_trivial
  rw [Subgroup.card_map_of_injective (frattiniAutomorphismKernel GroupType).subtype_injective,
    subgroup_card, Subgroup.card_bot, pow_one] at cardinality
  exact other_prime.ne_one cardinality

end CFSG.SignalizerFunctor.Helpers
