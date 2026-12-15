/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/AlgebraicCharacterRing.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.AlgebraicIntegerResidue
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterValueIntegrality
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteFunctionMaximalIdeal
public import CFSG.CharacterTheory.TwoRankLowerBound.ProductCharacterReconstruction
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
public import Mathlib.RingTheory.Ideal.NatInt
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

universe groupUniverse

@[expose] noncomputable def algebraicCharacterSpan (G : Type*) [Group G] : Submodule ComplexAlgebraicIntegers (G → ℂ) :=
  Submodule.span ComplexAlgebraicIntegers (virtualCharacters G : Set (G → ℂ))

theorem algebraicCharacterSpan_value_integral {G : Type*} [Group G] [Finite G]
    (function : G → ℂ) (hmember : function ∈ algebraicCharacterSpan G) (element : G) :
    IsIntegral ℤ (function element) := by
  induction hmember using Submodule.span_induction with
  | mem character hvirtual => exact virtual_character_value_isIntegral character hvirtual element
  | zero => exact isIntegral_zero
  | add left right _ _ hleft hright => exact hleft.add hright
  | smul scalar function _ hintegral =>
    change IsIntegral ℤ ((scalar : ℂ) * function element)
    exact scalar.property.mul hintegral

theorem algebraicCharacterSpan_class {G : Type*} [Group G]
    (function : G → ℂ) (hmember : function ∈ algebraicCharacterSpan G) (element conjugator : G) :
    function (conjugator * element * conjugator⁻¹) = function element := by
  induction hmember using Submodule.span_induction with
  | mem character hvirtual => exact virtualCharacter_conjugation_invariant character hvirtual element conjugator
  | zero => rfl
  | add left right _ _ hleft hright => simp only [Pi.add_apply, hleft, hright]
  | smul scalar function _ hequal => simp only [Pi.smul_apply, hequal]

theorem algebraicCharacterSpan_mul {G : Type*} [Group G]
    (left right : G → ℂ) (hleft : left ∈ algebraicCharacterSpan G) (hright : right ∈ algebraicCharacterSpan G) :
    left * right ∈ algebraicCharacterSpan G := by
  induction hleft using Submodule.span_induction with
  | mem character hcharacter =>
    induction hright using Submodule.span_induction with
    | mem other hother => exact Submodule.subset_span (virtualCharacters_mul _ _ hcharacter hother)
    | zero => simpa only [mul_zero] using (algebraicCharacterSpan G).zero_mem
    | add first second _ _ hfirst hsecond =>
      rw [mul_add]
      exact (algebraicCharacterSpan G).add_mem hfirst hsecond
    | smul scalar function _ hfunction =>
      rw [mul_smul_comm]
      exact (algebraicCharacterSpan G).smul_mem scalar hfunction
  | zero => simpa only [zero_mul] using (algebraicCharacterSpan G).zero_mem
  | add first second _ _ hfirst hsecond =>
    rw [add_mul]
    exact (algebraicCharacterSpan G).add_mem hfirst hsecond
  | smul scalar function _ hfunction =>
    rw [smul_mul_assoc]
    exact (algebraicCharacterSpan G).smul_mem scalar hfunction

theorem algebraicCharacterSpan_one (G : Type groupUniverse) [Group G] :
    (1 : G → ℂ) ∈ algebraicCharacterSpan G := by
  apply Submodule.subset_span
  let data : FiniteComplexRepresentation.{groupUniverse, groupUniverse} G :=
    { vector := ULift.{groupUniverse} ℂ
      representation := Representation.trivial ℂ G (ULift.{groupUniverse} ℂ) }
  have hcharacter : data.character = 1 := by
    funext element
    change LinearMap.trace ℂ (ULift.{groupUniverse} ℂ) 1 = 1
    rw [LinearMap.trace_one, LinearEquiv.finrank_eq (ULift.moduleEquiv (R := ℂ) (M := ℂ))]
    simp
  rw [← hcharacter]
  exact character_mem_virtualCharacters data

@[expose] def algebraicCharacterRing (G : Type*) [Group G] : Subring (G → ComplexAlgebraicIntegers) where
  carrier := {function | (fun element => (function element : ℂ)) ∈ algebraicCharacterSpan G}
  zero_mem' := (algebraicCharacterSpan G).zero_mem
  one_mem' := algebraicCharacterSpan_one G
  add_mem' := by
    intro left right hleft hright
    exact (algebraicCharacterSpan G).add_mem hleft hright
  neg_mem' := by
    intro function hmember
    exact (algebraicCharacterSpan G).neg_mem hmember
  mul_mem' := by
    intro left right hleft hright
    exact algebraicCharacterSpan_mul _ _ hleft hright

theorem algebraicCharacterRing_constants {G : Type*} [Group G] (scalar : ComplexAlgebraicIntegers) :
    (fun _ : G => scalar) ∈ algebraicCharacterRing G := by
  change (fun _ : G => (scalar : ℂ)) ∈ algebraicCharacterSpan G
  have hscalar := (algebraicCharacterSpan G).smul_mem scalar (algebraicCharacterSpan_one G)
  have hequal : scalar • (1 : G → ℂ) = fun _ : G => (scalar : ℂ) := by
    funext element
    change (scalar : ℂ) * 1 = (scalar : ℂ)
    exact mul_one _
  rw [hequal] at hscalar
  exact hscalar

@[expose] noncomputable def algebraicCharacterFunction {G : Type*} [Group G] [Finite G]
    (function : G → ℂ) (hmember : function ∈ algebraicCharacterSpan G) : G → ComplexAlgebraicIntegers :=
  fun element => ⟨function element, algebraicCharacterSpan_value_integral function hmember element⟩

theorem algebraicCharacterFunction_mem {G : Type*} [Group G] [Finite G]
    (function : G → ℂ) (hmember : function ∈ algebraicCharacterSpan G) :
    algebraicCharacterFunction function hmember ∈ algebraicCharacterRing G := hmember

theorem algebraicCharacterRing_maximal_evaluation {G : Type*} [Group G] [Fintype G]
    (ideal : Ideal (algebraicCharacterRing G)) [ideal.IsMaximal] :
    ∃ (element : G) (residueIdeal : Ideal ComplexAlgebraicIntegers), residueIdeal.IsMaximal ∧
      ideal = Ideal.comap (functionSubringEvaluation (algebraicCharacterRing G) element) residueIdeal :=
  finite_function_subring_maximal_ideal (algebraicCharacterRing G) algebraicCharacterRing_constants ideal

end CFSG.TwoRankLowerBound.Helpers
