/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/ConjugacyAverageCharacter.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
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
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RingTheory.Coalgebra.CoassocSimps
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ENatToNat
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
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Sheaves.Init
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

open scoped BigOperators Classical

namespace CFSG.TwoRankLowerBound.Helpers

noncomputable def conjugacyAverageOperator {group vector : Type*} [Group group] [Fintype group]
    [AddCommGroup vector] [Module ℂ vector] (representation : Representation ℂ group vector)
    (element : group) : Module.End ℂ vector :=
  ∑ conjugator : group, representation (conjugator * element * conjugator⁻¹)

theorem conjugacyAverageOperator_commute {group vector : Type*} [Group group] [Fintype group]
    [AddCommGroup vector] [Module ℂ vector] (representation : Representation ℂ group vector)
    (element member : group) : Commute (conjugacyAverageOperator representation element) (representation member) := by
  have hsum : (∑ conjugator : group, representation
      (member * (conjugator * element * conjugator⁻¹) * member⁻¹)) =
      conjugacyAverageOperator representation element := by
    unfold conjugacyAverageOperator
    apply Fintype.sum_equiv (Equiv.mulLeft member)
    intro conjugator
    congr 1
    change member * (conjugator * element * conjugator⁻¹) * member⁻¹ =
      (member * conjugator) * element * (member * conjugator)⁻¹
    group
  change conjugacyAverageOperator representation element * representation member =
    representation member * conjugacyAverageOperator representation element
  calc
    _ = (∑ conjugator : group, representation
        (member * (conjugator * element * conjugator⁻¹) * member⁻¹)) * representation member := by rw [hsum]
    _ = ∑ conjugator : group, representation member *
        representation (conjugator * element * conjugator⁻¹) := by
      rw [Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro conjugator _
      rw [← map_mul]
      have hequal : member * (conjugator * element * conjugator⁻¹) * member⁻¹ * member =
          member * (conjugator * element * conjugator⁻¹) := by group
      rw [hequal, map_mul]
    _ = _ := (Finset.mul_sum _ _ _).symm

theorem irreducible_conjugacyAverageOperator_scalar {group vector : Type*}
    [Group group] [Fintype group] [AddCommGroup vector] [Module ℂ vector]
    [FiniteDimensional ℂ vector] (representation : Representation ℂ group vector)
    [representation.IsIrreducible] (element : group) :
    ∃ scalar : ℂ, conjugacyAverageOperator representation element =
      scalar • (1 : Module.End ℂ vector) := by
  let intertwiner : representation.IntertwiningMap representation :=
    { toLinearMap := conjugacyAverageOperator representation element
      isIntertwining' := fun member => conjugacyAverageOperator_commute representation element member }
  obtain ⟨scalar, hscalar⟩ :=
    Representation.IsIrreducible.algebraMap_intertwiningMap_bijective_of_isAlgClosed.2 intertwiner
  have hequal := congrArg Representation.IntertwiningMap.toLinearMap hscalar
  rw [Representation.IntertwiningMap.algebraMap_apply,
    Representation.IntertwiningMap.toLinearMap_smul] at hequal
  have hone : (1 : representation.IntertwiningMap representation).toLinearMap =
      (1 : Module.End ℂ vector) := by
    apply LinearMap.ext
    intro value
    exact congrFun (Representation.IntertwiningMap.coe_one representation) value
  rw [hone] at hequal
  exact ⟨scalar, hequal.symm⟩

theorem irreducible_conjugacyAverageOperator_formula {group : Type*} [Group group] [Fintype group]
    (data : FiniteComplexRepresentation group) (hirreducible : data.IsIrreducible) (element : group) :
    conjugacyAverageOperator data.representation element =
      ((Nat.card group : ℂ) * data.character element / data.character 1) •
        (1 : Module.End ℂ data.vector) := by
  let : data.representation.IsIrreducible := hirreducible
  obtain ⟨scalar, hscalar⟩ := irreducible_conjugacyAverageOperator_scalar data.representation element
  have htrace := congrArg (LinearMap.trace ℂ data.vector) hscalar
  simp only [conjugacyAverageOperator, map_sum, map_smul, LinearMap.trace_one,
    ← Representation.char_one data.representation, smul_eq_mul] at htrace
  change (∑ conjugator : group, data.character (conjugator * element * conjugator⁻¹)) =
    scalar * data.character 1 at htrace
  simp only [Representation.char_conj] at htrace
  have hconstant : (∑ _ : group, data.character element) = (Nat.card group : ℂ) * data.character element := by
    simp [Nat.card_eq_fintype_card]
  rw [hconstant] at htrace
  have hformula : scalar = (Nat.card group : ℂ) * data.character element / data.character 1 :=
    (eq_div_iff (irreducible_character_degree_ne_zero data hirreducible)).mpr htrace.symm
  rw [hscalar, hformula]

theorem irreducible_conjugacyAverage_character {group : Type*} [Group group] [Fintype group]
    (data : FiniteComplexRepresentation group) (hirreducible : data.IsIrreducible) (left right : group) :
    (∑ conjugator : group, data.character (left * (conjugator * right * conjugator⁻¹))) =
      (Nat.card group : ℂ) * data.character left * data.character right / data.character 1 := by
  have htrace := congrArg
    (fun operator : Module.End ℂ data.vector => LinearMap.trace ℂ data.vector (data.representation left * operator))
    (irreducible_conjugacyAverageOperator_formula data hirreducible right)
  simp only [conjugacyAverageOperator, Finset.mul_sum, map_sum, ← map_mul,
    mul_smul_comm, map_smul, mul_one, smul_eq_mul] at htrace
  change (∑ conjugator : group, data.character (left * (conjugator * right * conjugator⁻¹))) =
    ((Nat.card group : ℂ) * data.character right / data.character 1) * data.character left at htrace
  rw [htrace]
  ring

end CFSG.TwoRankLowerBound.Helpers
