/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/ElementaryInductionLattice.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.AlgebraicCharacterRing
public import CFSG.CharacterTheory.TwoRankLowerBound.AlgebraicIntegerResidue
public import CFSG.CharacterTheory.TwoRankLowerBound.BrauerElementary
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterInflation
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterIntegralCriterion
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.CharacterTheory.TwoRankLowerBound.ProductCharacterReconstruction
public import CFSG.CharacterTheory.TwoRankLowerBound.RootInduction
public import CFSG.CharacterTheory.TwoRankLowerBound.VirtualCharacters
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
public import Mathlib.GroupTheory.NoncommCoprod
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
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RingTheory.Coalgebra.CoassocSimps
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.Ideal.NatInt
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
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
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Sheaves.Init
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

open scoped BigOperators Classical

namespace CFSG.TwoRankLowerBound.Helpers

@[expose] def elementaryInductionLattice (G : Type*) [Group G] [Fintype G] : Submodule ℤ (G → ℂ) :=
  Submodule.span ℤ {function | ∃ subgroup : Subgroup G, BrauerElementary subgroup ∧
    ∃ localFunction : subgroup → ℂ, localFunction ∈ virtualCharacters subgroup ∧
      inducedFunction subgroup localFunction = function}

theorem elementaryInductionLattice_le_virtual {G : Type*} [Group G] [Fintype G] :
    elementaryInductionLattice G ≤ virtualCharacters G := by
  apply Submodule.span_le.mpr
  rintro function ⟨subgroup, _, localFunction, hvirtual, rfl⟩
  exact inducedFunction_mem_virtualCharacters subgroup hvirtual

theorem virtual_mul_elementaryInductionLattice {G : Type*} [Group G] [Fintype G]
    (character function : G → ℂ) (hcharacter : character ∈ virtualCharacters G)
    (hfunction : function ∈ elementaryInductionLattice G) :
    character * function ∈ elementaryInductionLattice G := by
  induction hfunction using Submodule.span_induction with
  | mem generator hmember =>
    obtain ⟨subgroup, helementary, localFunction, hlocalVirtual, rfl⟩ := hmember
    rw [inducedFunction_projection_formula subgroup localFunction character
      (virtualCharacter_conjugation_invariant character hcharacter)]
    apply Submodule.subset_span
    refine ⟨subgroup, helementary, _, ?_, rfl⟩
    exact virtualCharacters_mul (character ∘ subgroup.subtype) localFunction
      (inflation_mem_virtualCharacters _ hcharacter) hlocalVirtual
  | zero => simpa only [mul_zero] using (elementaryInductionLattice G).zero_mem
  | add left right _ _ hleft hright =>
    rw [mul_add]
    exact (elementaryInductionLattice G).add_mem hleft hright
  | smul scalar function _ hmember =>
    rw [mul_smul_comm]
    exact (elementaryInductionLattice G).smul_mem scalar hmember

@[expose] def extendedElementaryInductionSpan (G : Type*) [Group G] [Fintype G] :
    Submodule ComplexAlgebraicIntegers (G → ℂ) :=
  Submodule.span ComplexAlgebraicIntegers (elementaryInductionLattice G : Set (G → ℂ))

theorem extendedElementaryInductionSpan_le_characterSpan {G : Type*} [Group G] [Fintype G] :
    extendedElementaryInductionSpan G ≤ algebraicCharacterSpan G :=
  Submodule.span_mono elementaryInductionLattice_le_virtual

theorem algebraicCharacterSpan_mul_extendedElementary {G : Type*} [Group G] [Fintype G]
    (character function : G → ℂ) (hcharacter : character ∈ algebraicCharacterSpan G)
    (hfunction : function ∈ extendedElementaryInductionSpan G) :
    character * function ∈ extendedElementaryInductionSpan G := by
  induction hcharacter using Submodule.span_induction with
  | mem generator hvirtual =>
    induction hfunction using Submodule.span_induction with
    | mem other hother => exact Submodule.subset_span (virtual_mul_elementaryInductionLattice _ _ hvirtual hother)
    | zero => simpa only [mul_zero] using (extendedElementaryInductionSpan G).zero_mem
    | add left right _ _ hleft hright =>
      rw [mul_add]
      exact (extendedElementaryInductionSpan G).add_mem hleft hright
    | smul scalar function _ hmember =>
      rw [mul_smul_comm]
      exact (extendedElementaryInductionSpan G).smul_mem scalar hmember
  | zero => simpa only [zero_mul] using (extendedElementaryInductionSpan G).zero_mem
  | add left right _ _ hleft hright =>
    rw [add_mul]
    exact (extendedElementaryInductionSpan G).add_mem hleft hright
  | smul scalar character _ hmember =>
    rw [smul_mul_assoc]
    exact (extendedElementaryInductionSpan G).smul_mem scalar hmember

@[expose] def elementaryInductionIdeal (G : Type*) [Group G] [Fintype G] : Ideal (algebraicCharacterRing G) where
  carrier := {function | (fun element => ((function : G → ComplexAlgebraicIntegers) element : ℂ)) ∈
    extendedElementaryInductionSpan G}
  zero_mem' := (extendedElementaryInductionSpan G).zero_mem
  add_mem' := by
    intro left right hleft hright
    exact (extendedElementaryInductionSpan G).add_mem hleft hright
  smul_mem' := by
    intro character function hfunction
    exact algebraicCharacterSpan_mul_extendedElementary _ _ character.property hfunction

@[expose] noncomputable def inducedFunctionComplexLinearMap {G : Type*} [Group G] [Fintype G]
    (subgroup : Subgroup G) : (subgroup → ℂ) →ₗ[ℂ] (G → ℂ) where
  toFun := inducedFunction subgroup
  map_add' := (inducedFunctionLinearMap subgroup).map_add
  map_smul' := by
    intro scalar function
    funext element
    simp only [inducedFunction, Pi.smul_apply, smul_eq_mul, RingHom.id_apply]
    have hsum : (∑ conjugator : G, if hmember : conjugator⁻¹ * element * conjugator ∈ subgroup then
        scalar * function ⟨conjugator⁻¹ * element * conjugator, hmember⟩ else 0) =
        scalar * ∑ conjugator : G, if hmember : conjugator⁻¹ * element * conjugator ∈ subgroup then
          function ⟨conjugator⁻¹ * element * conjugator, hmember⟩ else 0 := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro conjugator _
      split_ifs <;> simp
    rw [hsum]
    ring

theorem extended_elementary_induction_mem {G : Type*} [Group G] [Fintype G]
    (subgroup : Subgroup G) (helementary : BrauerElementary subgroup)
    (function : subgroup → ℂ) (hmember : function ∈ algebraicCharacterSpan subgroup) :
    inducedFunction subgroup function ∈ extendedElementaryInductionSpan G := by
  have hmap : algebraicCharacterSpan subgroup ≤ (extendedElementaryInductionSpan G).comap
      ((inducedFunctionComplexLinearMap subgroup).restrictScalars ComplexAlgebraicIntegers) := by
    apply Submodule.span_le.mpr
    intro localFunction hvirtual
    apply Submodule.subset_span
    exact Submodule.subset_span ⟨subgroup, helementary, localFunction, hvirtual, rfl⟩
  exact hmap hmember

end CFSG.TwoRankLowerBound.Helpers
