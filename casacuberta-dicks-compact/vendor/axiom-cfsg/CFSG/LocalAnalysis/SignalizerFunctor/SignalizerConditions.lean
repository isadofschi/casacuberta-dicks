/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/SignalizerFunctor/SignalizerConditions.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.SignalizerFunctor.PrimeSubfunctor
public import CFSG.LocalAnalysis.SignalizerFunctor.PrimeSubfunctorValues
public import CFSG.LocalAnalysis.SignalizerFunctor.SignalizerImageIndices
public import CFSG.LocalAnalysis.SignalizerFunctor.SignalizerImages
public import CFSG.LocalAnalysis.SignalizerFunctor.SignalizerSubgroupIndices
public import CFSG.LocalAnalysis.SignalizerFunctor.SignalizerSubgroups
public import CFSG.Open.LocalVocabulary
public import CFSG.Open.SignalizerFunctorTheoremMilestoneDefs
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

open CFSG.Open

universe groupUniverse imageUniverse

namespace CFSG.SignalizerFunctor.Helpers

variable {GroupType : Type groupUniverse} [Group GroupType]
variable {ImageType : Type imageUniverse} [Group ImageType]

structure SolvableSignalizerConditions (prime rank : ℕ) (actor : Subgroup GroupType)
    (values : Subgroup GroupType → Subgroup GroupType) : Prop where
  central : ∀ subgroup ∈ signalizerFunctorEk prime rank actor,
    values subgroup ≤ Subgroup.centralizer (subgroup : Set GroupType)
  coprime : ∀ subgroup ∈ signalizerFunctorEk prime rank actor,
    Nat.Coprime prime (Nat.card (values subgroup))
  normalized : ∀ subgroup ∈ signalizerFunctorEk prime rank actor,
    actor ≤ Subgroup.normalizer (values subgroup : Set GroupType)
  balanced : ∀ subgroup ∈ signalizerFunctorEk prime rank actor,
    ∀ other ∈ signalizerFunctorEk prime rank actor,
      values subgroup ⊓ Subgroup.centralizer (other : Set GroupType) ≤ values other
  solvable : ∀ subgroup ∈ signalizerFunctorEk prime rank actor,
    Group.IsSolvable (values subgroup)

theorem solvable_signalizer_image_conditions (prime rank : ℕ) (prime_prime : prime.Prime)
    (homomorphism : GroupType →* ImageType) (actor : Subgroup GroupType)
    (elementary : IsElemAbelian prime actor)
    (injective : Function.Injective (homomorphism.domRestrict actor))
    (values : Subgroup GroupType → Subgroup GroupType)
    (conditions : SolvableSignalizerConditions prime rank actor values) :
    SolvableSignalizerConditions prime rank (actor.map homomorphism)
      (signalizerImageValues homomorphism actor values) := by
  have properties := signalizer_image_properties prime rank prime_prime homomorphism actor elementary
    injective values conditions.central conditions.coprime conditions.normalized conditions.balanced
  exact ⟨fun subgroup member => (properties.1 subgroup member).1,
    fun subgroup member => (properties.1 subgroup member).2.1,
    fun subgroup member => (properties.1 subgroup member).2.2, properties.2,
    signalizer_image_solvable prime rank homomorphism actor injective values conditions.solvable⟩

theorem solvable_signalizer_subgroup_conditions [Finite GroupType] (prime rank : ℕ)
    (actor ambient : Subgroup GroupType) (contained : actor ≤ ambient)
    (values : Subgroup GroupType → Subgroup GroupType)
    (conditions : SolvableSignalizerConditions prime rank actor values) :
    SolvableSignalizerConditions prime rank (actor.subgroupOf ambient)
      (signalizerSubgroupValues ambient values) := by
  have properties := signalizer_subgroup_properties prime rank actor ambient contained values
    conditions.central conditions.coprime conditions.normalized conditions.balanced
  exact ⟨fun subgroup member => (properties.1 subgroup member).1,
    fun subgroup member => (properties.1 subgroup member).2.1,
    fun subgroup member => (properties.1 subgroup member).2.2, properties.2,
    signalizer_subgroup_solvable prime rank actor ambient contained values conditions.solvable⟩

theorem solvable_signalizer_prime_subfunctor_conditions [Finite GroupType]
    (prime rank : ℕ) (prime_prime : prime.Prime)
    (actor : Subgroup GroupType) (elementary : IsElemAbelian prime actor)
    (values : Subgroup GroupType → Subgroup GroupType)
    (conditions : SolvableSignalizerConditions prime rank actor values) (primes : Set ℕ) :
    SolvableSignalizerConditions prime rank actor (signalizerPrimeValue prime rank actor values primes) := by
  have properties := signalizer_prime_subfunctor_properties prime rank prime_prime actor elementary
    values primes conditions.central conditions.coprime conditions.normalized conditions.balanced
    conditions.solvable
  exact ⟨fun subgroup member => (properties.1 subgroup member).1,
    fun subgroup member => (properties.1 subgroup member).2.1,
    fun subgroup member => (properties.1 subgroup member).2.2.1, properties.2,
    fun subgroup member => (properties.1 subgroup member).2.2.2.1⟩

theorem normal_quotient_card_strict [Finite GroupType]
    (normal : Subgroup GroupType) [normal.Normal] (nontrivial : normal ≠ ⊥) :
    Nat.card (GroupType ⧸ normal) < Nat.card GroupType := by
  have normal_card_positive : 0 < Nat.card normal := Nat.card_pos
  have quotient_card_positive : 0 < Nat.card (GroupType ⧸ normal) := Nat.card_pos
  have normal_card_not_one : Nat.card normal ≠ 1 := by
    intro equal
    exact nontrivial ((Subgroup.eq_bot_iff_card normal).mpr equal)
  have card_formula := normal.card_mul_index
  rw [normal.index_eq_card] at card_formula
  have normal_card_large : 1 < Nat.card normal := by omega
  calc
    Nat.card (GroupType ⧸ normal) = 1 * Nat.card (GroupType ⧸ normal) := (one_mul _).symm
    _ < Nat.card normal * Nat.card (GroupType ⧸ normal) :=
      Nat.mul_lt_mul_of_pos_right normal_card_large quotient_card_positive
    _ = Nat.card GroupType := card_formula

end CFSG.SignalizerFunctor.Helpers
