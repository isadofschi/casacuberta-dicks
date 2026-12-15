/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/SignalizerFunctor/CompatibleProduct.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.SignalizerFunctor.Helpers
public import CFSG.LocalAnalysis.SignalizerFunctor.NormalProduct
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
public import Mathlib.Topology.Sheaves.Init
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

open CFSG.Open

universe groupUniverse

namespace CFSG.SignalizerFunctor.Helpers

variable {GroupType : Type groupUniverse} [Group GroupType]

abbrev ambientConjugationAction (actor : Subgroup GroupType) :
    MulDistribMulAction actor GroupType :=
  MulDistribMulAction.compHom GroupType (MulAut.conj.comp actor.subtype)

theorem ambient_conjugation_fixed_eq_centralizer (actor : Subgroup GroupType) :
    let _action := ambientConjugationAction actor
    FixedPoints.subgroup actor GroupType = Subgroup.centralizer (actor : Set GroupType) := by
  let _action := ambientConjugationAction actor
  change FixedPoints.subgroup actor GroupType = Subgroup.centralizer (actor : Set GroupType)
  ext element
  constructor
  · intro fixed
    apply Subgroup.mem_centralizer_iff.mpr
    intro actorElement member
    have equality := fixed (⟨actorElement, member⟩ : actor)
    change actorElement * element * actorElement⁻¹ = element at equality
    exact mul_inv_eq_iff_eq_mul.mp equality
  · intro central actorElement
    change actorElement.val * element * actorElement.val⁻¹ = element
    exact mul_inv_eq_iff_eq_mul.mpr
      (Subgroup.mem_centralizer_iff.mp central actorElement.val actorElement.property)

theorem centralizer_sup_of_normalizing (prime : ℕ) (prime_prime : prime.Prime)
    (actor normal other : Subgroup GroupType) (actor_pgroup : IsPGroup prime actor)
    (normalizes_normal : actor ≤ Subgroup.normalizer (normal : Set GroupType))
    (normalizes_other : actor ≤ Subgroup.normalizer (other : Set GroupType))
    (normalizes : other ≤ Subgroup.normalizer (normal : Set GroupType))
    (other_coprime : Nat.Coprime prime (Nat.card other)) :
    (normal ⊔ other) ⊓ Subgroup.centralizer (actor : Set GroupType) =
    (normal ⊓ Subgroup.centralizer (actor : Set GroupType)) ⊔
        (other ⊓ Subgroup.centralizer (actor : Set GroupType)) := by
  let _action := ambientConjugationAction actor
  let _baseAction : MulAction actor GroupType := _action.toMulAction
  have normal_invariant : ∀ actorElement : actor, ∀ element ∈ normal,
      actorElement • element ∈ normal := by
    intro actorElement element member
    exact Subgroup.le_normalizer_iff.mp normalizes_normal actorElement.val
      actorElement.property element member
  have other_invariant : ∀ actorElement : actor, ∀ element ∈ other,
      actorElement • element ∈ other := by
    intro actorElement element member
    exact Subgroup.le_normalizer_iff.mp normalizes_other actorElement.val
      actorElement.property element member
  rw [← ambient_conjugation_fixed_eq_centralizer actor]
  exact fixed_points_sup_of_normalizing prime prime_prime actor actor_pgroup GroupType
    normal other normalizes normal_invariant other_invariant other_coprime

theorem signalizer_sup_of_normalizing (prime rank : ℕ) (prime_prime : prime.Prime)
    (actor : Subgroup GroupType) (elementary : IsElemAbelian prime actor)
    (values : Subgroup GroupType → Subgroup GroupType)
    (normal other : Subgroup GroupType)
    (normalizes_normal : actor ≤ Subgroup.normalizer (normal : Set GroupType))
    (normalizes_other : actor ≤ Subgroup.normalizer (other : Set GroupType))
    (normalizes : other ≤ Subgroup.normalizer (normal : Set GroupType))
    (other_coprime : Nat.Coprime prime (Nat.card other))
    (normal_bounds : ∀ subgroup ∈ signalizerFunctorEk prime rank actor,
      normal ⊓ Subgroup.centralizer (subgroup : Set GroupType) ≤ values subgroup)
    (other_bounds : ∀ subgroup ∈ signalizerFunctorEk prime rank actor,
      other ⊓ Subgroup.centralizer (subgroup : Set GroupType) ≤ values subgroup) :
    actor ≤ Subgroup.normalizer ((normal ⊔ other : Subgroup GroupType) : Set GroupType) ∧
    ∀ subgroup ∈ signalizerFunctorEk prime rank actor,
      (normal ⊔ other) ⊓ Subgroup.centralizer (subgroup : Set GroupType) ≤ values subgroup := by
  refine ⟨(le_inf normalizes_normal normalizes_other).trans
    (Subgroup.inf_normalizer_le_normalizer_sup normal other), ?_⟩
  intro subgroup member
  rw [centralizer_sup_of_normalizing prime prime_prime subgroup normal other
    (elementary_abelian_isPGroup prime subgroup (elementary_abelian_of_le prime elementary member.1))
    (member.1.trans normalizes_normal) (member.1.trans normalizes_other)
    normalizes other_coprime]
  exact sup_le (normal_bounds subgroup member) (other_bounds subgroup member)

end CFSG.SignalizerFunctor.Helpers
