/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/SignalizerFunctor/AmbientPrimeHullRestriction.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.SignalizerFunctor.Coprime
public import CFSG.LocalAnalysis.SignalizerFunctor.FixedHullEquiv
public import CFSG.LocalAnalysis.SignalizerFunctor.FixedNormalizedPrimeHull
public import CFSG.LocalAnalysis.SignalizerFunctor.InvariantActions
public import CFSG.LocalAnalysis.SignalizerFunctor.PrimeHullRestriction
public import CFSG.LocalAnalysis.SignalizerFunctor.PrimeSubfunctorValues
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

universe groupUniverse

namespace CFSG.SignalizerFunctor.Helpers

variable {GroupType : Type groupUniverse} [Group GroupType] [Finite GroupType]

theorem ambient_fixed_normalized_prime_hull_restriction
    (prime : ℕ) (prime_prime : prime.Prime) (actor larger smaller : Subgroup GroupType)
    (actor_pgroup : IsPGroup prime actor) (contained : smaller ≤ larger)
    (larger_normalized : actor ≤ Subgroup.normalizer (larger : Set GroupType))
    (smaller_normalized : actor ≤ Subgroup.normalizer (smaller : Set GroupType))
    (coprime : Nat.Coprime prime (Nat.card larger)) (solvable : Group.IsSolvable larger)
    (fixed_normalized : larger ⊓ Subgroup.centralizer (actor : Set GroupType) ≤
      Subgroup.normalizer (smaller : Set GroupType)) (primes : Set ℕ) :
    let _largerAction := conjugationAction actor larger larger_normalized
    let _smallerAction := conjugationAction actor smaller smaller_normalized
    (fixedNormalizedPrimeHull (ActorType := actor) (GroupType := smaller) primes).map smaller.subtype =
      (fixedNormalizedPrimeHull (ActorType := actor) (GroupType := larger) primes).map larger.subtype ⊓
        smaller := by
  let := solvable
  let _largerAction := conjugationAction actor larger larger_normalized
  let _smallerAction := conjugationAction actor smaller smaller_normalized
  let internal := smaller.subgroupOf larger
  have internal_invariant := normalized_subgroupOf_invariant actor larger smaller larger_normalized
    smaller_normalized
  let _internalAction := invariantSubgroupAction internal internal_invariant
  have internal_fixed_normalized := normalized_subgroupOf_fixed_normalized actor larger smaller
    (larger ⊓ Subgroup.centralizer (actor : Set GroupType)) larger_normalized le_rfl fixed_normalized
  have restricted_hull := fixed_normalized_prime_hull_restriction prime prime_prime actor_pgroup
    coprime primes internal internal_invariant internal_fixed_normalized
  let equivalence : internal ≃* smaller := Subgroup.subgroupOfEquivOfLe contained
  have equivariant : ∀ actorElement : actor, ∀ element : internal,
      equivalence (actorElement • element) = actorElement • equivalence element := by
    intro actorElement element
    apply Subtype.ext
    rfl
  have transported_hull := fixed_normalized_prime_hull_map_equiv primes equivalence equivariant
  have composite : smaller.subtype.comp equivalence.toMonoidHom =
      larger.subtype.comp internal.subtype := by
    ext element
    rfl
  change (fixedNormalizedPrimeHull (ActorType := actor) (GroupType := smaller) primes).map
    smaller.subtype = _
  rw [← transported_hull, Subgroup.map_map, composite, ← Subgroup.map_map, restricted_hull,
    Subgroup.map_inf _ _ larger.subtype larger.subtype_injective,
    Subgroup.map_subgroupOf_eq_of_le contained]

end CFSG.SignalizerFunctor.Helpers
