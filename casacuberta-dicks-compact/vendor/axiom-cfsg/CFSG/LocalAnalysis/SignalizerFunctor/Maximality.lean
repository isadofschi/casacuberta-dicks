/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/SignalizerFunctor/Maximality.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.SignalizerFunctor.Coprime
public import CFSG.LocalAnalysis.SignalizerFunctor.ElementaryGeneration
public import CFSG.Open.LocalVocabulary
public import CFSG.Open.SignalizerFunctorTheoremMilestoneDefs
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

open CFSG.Open

universe groupUniverse

namespace CFSG.SignalizerFunctor.Helpers

variable {GroupType : Type groupUniverse} [Group GroupType] [Finite GroupType]

theorem elementary_abelian_centralizer_generation (prime rank : ℕ)
    (prime_prime : prime.Prime) (actor target : Subgroup GroupType)
    (elementary : IsElemAbelian prime actor)
    (large : prime ^ (rank + 1) ≤ Nat.card actor)
    (normalizes : actor ≤ Subgroup.normalizer (target : Set GroupType))
    (coprime : Nat.Coprime prime (Nat.card target)) :
    (⨆ subgroup ∈ signalizerFunctorEk prime rank actor,
      target ⊓ Subgroup.centralizer (subgroup : Set GroupType)) = target := by
  let := elementary.1
  let _actorCommGroup : CommGroup actor :=
    { actor.toGroup with mul_comm := mul_comm' }
  let _action := conjugationAction actor target normalizes
  have exponent : ∀ element : actor, element ^ prime = 1 := by
    intro element
    apply Subtype.ext
    exact elementary.2 element element.property
  have generated := elementary_abelian_order_generation prime rank prime_prime
    actor exponent large target coprime
  apply le_antisymm
  · apply iSup_le
    intro subgroup
    apply iSup_le
    intro _
    exact inf_le_left
  · have target_generated :
        (⨆ (internal : Subgroup actor) (_ : Nat.card internal = prime ^ rank),
          FixedPoints.subgroup internal target).map target.subtype = target := by
      rw [generated, ← MonoidHom.range_eq_map, target.subtype_range]
    conv_lhs => rw [← target_generated]
    rw [Subgroup.map_iSup]
    apply iSup_le
    intro internal
    rw [Subgroup.map_iSup]
    apply iSup_le
    intro internal_card
    let embedded := internal.map actor.subtype
    have embedded_le : embedded ≤ actor := by
      rintro element ⟨representative, _, rfl⟩
      exact representative.property
    have embedded_card : Nat.card embedded = prime ^ rank := by
      rw [Subgroup.card_map_of_injective actor.subtype_injective]
      exact internal_card
    have embedded_member : embedded ∈ signalizerFunctorEk prime rank actor :=
      ⟨embedded_le, embedded_card⟩
    apply le_trans _ (le_iSup_of_le embedded (le_iSup_of_le embedded_member le_rfl))
    rintro element ⟨representative, fixed, rfl⟩
    refine ⟨representative.property, Subgroup.mem_centralizer_iff.mpr ?_⟩
    intro actorElement member
    obtain ⟨internalElement, internal_member, rfl⟩ := member
    have equality := congrArg (fun internalTarget : target => (internalTarget : GroupType))
      (fixed (⟨internalElement, internal_member⟩ : internal))
    change internalElement.val * representative.val * internalElement.val⁻¹ =
      representative.val at equality
    exact mul_inv_eq_iff_eq_mul.mp equality

theorem signalizer_maximality (prime rank : ℕ) (prime_prime : prime.Prime)
    (actor : Subgroup GroupType) (elementary : IsElemAbelian prime actor)
    (large : prime ^ (rank + 1) ≤ Nat.card actor)
    (values : Subgroup GroupType → Subgroup GroupType)
    (values_coprime : ∀ subgroup ∈ signalizerFunctorEk prime rank actor,
      Nat.Coprime prime (Nat.card (values subgroup)))
    (target : Subgroup GroupType)
    (normalizes : actor ≤ Subgroup.normalizer (target : Set GroupType))
    (fixed_contained : ∀ subgroup ∈ signalizerFunctorEk prime rank actor,
      target ⊓ Subgroup.centralizer (subgroup : Set GroupType) ≤ values subgroup) :
    target ≤ ⨆ subgroup ∈ signalizerFunctorEk prime rank actor, values subgroup := by
  have rank_large : prime ^ rank ≤ Nat.card actor := by
    have bound : prime ^ rank ≤ prime ^ (rank + 1) := by
      rw [pow_succ]
      calc
        prime ^ rank = prime ^ rank * 1 := (mul_one _).symm
        _ ≤ prime ^ rank * prime := Nat.mul_le_mul_left _ (by
          have := prime_prime.two_le
          omega)
    exact bound.trans large
  have coprime := signalizer_subgroup_coprime prime rank prime_prime actor elementary
    rank_large values values_coprime target normalizes fixed_contained
  rw [← elementary_abelian_centralizer_generation prime rank prime_prime actor target
    elementary large normalizes coprime]
  apply iSup_le
  intro subgroup
  apply iSup_le
  intro member
  exact (fixed_contained subgroup member).trans
    (le_iSup_of_le subgroup (le_iSup_of_le member le_rfl))

end CFSG.SignalizerFunctor.Helpers
