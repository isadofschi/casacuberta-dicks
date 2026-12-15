/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/SignalizerFunctor/FixedHullEquiv.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.SignalizerFunctor.CentralizerImages
public import CFSG.LocalAnalysis.SignalizerFunctor.FixedNormalizedPrimeHull
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import Mathlib
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.Tactic.Echelon.Zsqrtd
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
public import Mathlib.Topology.Order.Hom.Esakia
public import Mathlib.Topology.Sheaves.Init
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

universe actorUniverse groupUniverse imageUniverse

namespace CFSG.SignalizerFunctor.Helpers

variable {ActorType : Type actorUniverse} [Group ActorType]
variable {GroupType : Type groupUniverse} [Group GroupType]
variable {ImageType : Type imageUniverse} [Group ImageType]
variable [MulDistribMulAction ActorType GroupType] [MulDistribMulAction ActorType ImageType]

theorem fixed_normalized_prime_hull_map_le (primes : Set ℕ) (equivalence : GroupType ≃* ImageType)
    (equivariant : ∀ actorElement : ActorType, ∀ element : GroupType,
      equivalence (actorElement • element) = actorElement • equivalence element) :
    (fixedNormalizedPrimeHull (ActorType := ActorType) (GroupType := GroupType) primes).map
      equivalence.toMonoidHom ≤
        fixedNormalizedPrimeHull (ActorType := ActorType) (GroupType := ImageType) primes := by
  rw [fixedNormalizedPrimeHull, Subgroup.map_iSup]
  apply iSup_le
  intro candidate
  rw [Subgroup.map_iSup]
  apply iSup_le
  intro property
  apply fixed_normalized_prime_hull_contains
  · rw [Subgroup.card_map_of_injective equivalence.injective]
    exact property.1
  · intro actorElement imageElement member
    obtain ⟨element, element_member, rfl⟩ := member
    exact ⟨actorElement • element, property.2.1 actorElement element element_member,
      equivariant actorElement element⟩
  · intro imageElement fixed
    have original_fixed : equivalence.symm imageElement ∈ FixedPoints.subgroup ActorType GroupType := by
      intro actorElement
      apply equivalence.injective
      rw [equivariant, equivalence.apply_symm_apply, fixed actorElement]
    have mapped_normalizer := normalizer_image_le equivalence.toMonoidHom
      (FixedPoints.subgroup ActorType GroupType) candidate property.2.2
    apply mapped_normalizer
    exact ⟨equivalence.symm imageElement, original_fixed, equivalence.apply_symm_apply imageElement⟩

theorem fixed_normalized_prime_hull_map_equiv (primes : Set ℕ)
    (equivalence : GroupType ≃* ImageType)
    (equivariant : ∀ actorElement : ActorType, ∀ element : GroupType,
      equivalence (actorElement • element) = actorElement • equivalence element) :
    (fixedNormalizedPrimeHull (ActorType := ActorType) (GroupType := GroupType) primes).map
      equivalence.toMonoidHom =
        fixedNormalizedPrimeHull (ActorType := ActorType) (GroupType := ImageType) primes := by
  apply le_antisymm (fixed_normalized_prime_hull_map_le primes equivalence equivariant)
  have inverse_equivariant : ∀ actorElement : ActorType, ∀ imageElement : ImageType,
      equivalence.symm (actorElement • imageElement) = actorElement • equivalence.symm imageElement := by
    intro actorElement imageElement
    apply equivalence.injective
    rw [equivalence.apply_symm_apply, equivariant, equivalence.apply_symm_apply]
  have inverse_le := fixed_normalized_prime_hull_map_le primes equivalence.symm inverse_equivariant
  have mapped_le := Subgroup.map_mono (f := equivalence.toMonoidHom) inverse_le
  rw [Subgroup.map_map] at mapped_le
  have composition : equivalence.toMonoidHom.comp equivalence.symm.toMonoidHom =
      MonoidHom.id ImageType := by
    ext element
    exact equivalence.apply_symm_apply element
  rwa [composition, Subgroup.map_id] at mapped_le

end CFSG.SignalizerFunctor.Helpers
