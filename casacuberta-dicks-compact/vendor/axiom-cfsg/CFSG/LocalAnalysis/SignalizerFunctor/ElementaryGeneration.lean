/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/SignalizerFunctor/ElementaryGeneration.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.SignalizerFunctor.CoprimeGeneration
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
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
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
public import Mathlib.GroupTheory.Schreier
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

universe actorUniverse groupUniverse

namespace CFSG.SignalizerFunctor.Helpers

theorem cyclic_quotient_index_le_prime
    (prime : ℕ) (prime_prime : prime.Prime)
    (ActorType : Type actorUniverse) [CommGroup ActorType]
    (exponent : ∀ element : ActorType, element ^ prime = 1)
    (subgroup : Subgroup ActorType) (cyclic : IsCyclic (ActorType ⧸ subgroup)) :
    subgroup.index ≤ prime := by
  let := cyclic
  have quotient_exponent : ∀ element : ActorType ⧸ subgroup, element ^ prime = 1 := by
    intro element
    induction element using QuotientGroup.induction_on with
    | H representative =>
      change QuotientGroup.mk' subgroup representative ^ prime = 1
      rw [← map_pow, exponent, map_one]
  have divides : Nat.card (ActorType ⧸ subgroup) ∣ prime := by
    rw [← IsCyclic.exponent_eq_card]
    exact Monoid.exponent_dvd_iff_forall_pow_eq_one.mpr quotient_exponent
  rw [subgroup.index_eq_card]
  exact Nat.le_of_dvd prime_prime.pos divides

theorem elementary_abelian_order_generation
    (prime rank : ℕ) (prime_prime : prime.Prime)
    (ActorType : Type actorUniverse) [CommGroup ActorType] [Finite ActorType]
    (exponent : ∀ element : ActorType, element ^ prime = 1)
    (large : prime ^ (rank + 1) ≤ Nat.card ActorType)
    (GroupType : Type groupUniverse) [Group GroupType] [Finite GroupType]
    [MulDistribMulAction ActorType GroupType]
    (coprime : Nat.Coprime prime (Nat.card GroupType)) :
    (⨆ (actorSubgroup : Subgroup ActorType) (_ : Nat.card actorSubgroup = prime ^ rank),
      FixedPoints.subgroup actorSubgroup GroupType) = ⊤ := by
  let : Fact prime.Prime := ⟨prime_prime⟩
  have actor_pgroup : IsPGroup prime ActorType := by
    intro element
    exact ⟨1, by simpa using exponent element⟩
  apply top_unique
  rw [← coprime_cyclic_quotient_generation prime prime_prime ActorType actor_pgroup
    GroupType coprime]
  apply iSup_le
  intro cyclicSubgroup
  apply iSup_le
  intro cyclic
  have index_bound := cyclic_quotient_index_le_prime prime prime_prime ActorType exponent
    cyclicSubgroup cyclic
  have subgroup_large : prime ^ rank ≤ Nat.card cyclicSubgroup := by
    have cardinality := cyclicSubgroup.card_mul_index
    have index_product := Nat.mul_le_mul_left (Nat.card cyclicSubgroup) index_bound
    rw [pow_succ] at large
    nlinarith [prime_prime.pos]
  obtain ⟨orderSubgroup, order_card⟩ :=
    Sylow.exists_subgroup_card_pow_prime_of_le_card prime_prime
      (actor_pgroup.to_subgroup cyclicSubgroup) subgroup_large
  let embedded := orderSubgroup.map cyclicSubgroup.subtype
  have embedded_card : Nat.card embedded = prime ^ rank := by
    rw [Subgroup.card_map_of_injective cyclicSubgroup.subtype_injective]
    exact order_card
  apply le_trans _ (le_iSup_of_le embedded (le_iSup_of_le embedded_card le_rfl))
  intro element fixed actorElement
  obtain ⟨internal, _, mapped⟩ := actorElement.property
  have internal_fixed := fixed (⟨internal, internal.property⟩ : cyclicSubgroup)
  change (actorElement.val : ActorType) • element = element
  rw [← mapped]
  exact internal_fixed

end CFSG.SignalizerFunctor.Helpers
