/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/BlockDefectExistence.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.AlgebraicIntegerResidue
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralCharacterHom
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralCharacterResidueCriterion
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralClassCoordinates
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.ClassDefectRelations
public import CFSG.CharacterTheory.TwoRankLowerBound.ClassProductDefect
public import CFSG.CharacterTheory.TwoRankLowerBound.CoefficientBlocks
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.CharacterTheory.TwoRankLowerBound.LocalizedAlgebraicIntegers
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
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
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.Ideal.NatInt
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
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
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

open scoped BigOperators Classical

namespace CFSG.TwoRankLowerBound.Helpers

theorem conjugacyClassSum_one {ring group : Type*} [CommRing ring] [Group group] [Fintype group] :
    conjugacyClassSum (ring := ring) (ConjClasses.mk (1 : group)) = 1 := by
  ext element
  rw [conjugacyClassSum_coeff]
  change (if ConjClasses.mk element = ConjClasses.mk (1 : group) then (1 : ring) else 0) =
    (MonoidAlgebra.single (1 : group) (1 : ring)).coeff element
  rw [MonoidAlgebra.coeff_single, Finsupp.single_apply]
  have hequal : ConjClasses.mk element = ConjClasses.mk (1 : group) ↔ element = 1 :=
    ConjClasses.mk_eq_mk_iff_isConj.trans isConj_one_left
  simp [hequal, eq_comm]

theorem centralConjugacyClassSum_one {group : Type*} [Group group] [Fintype group]
    (ring : Subring ℂ) : centralConjugacyClassSum ring (ConjClasses.mk (1 : group)) = 1 :=
  Subtype.ext conjugacyClassSum_one

theorem centralCharacterResidueHom_class_product {group : Type*} [Group group] [Fintype group]
    [Fintype (ConjClasses group)] (basis : FiniteIrreducibleCharacterBasis group)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsMaximal] (label : basis.index)
    (left right : ConjClasses group) :
    centralCharacterResidueHom basis ideal label (centralConjugacyClassSum _ left) *
        centralCharacterResidueHom basis ideal label (centralConjugacyClassSum _ right) =
      ∑ result : ConjClasses group,
        (classProductCoefficient left right (conjugacyClassRepresentative result) :
          ComplexAlgebraicIntegers ⧸ ideal) *
          centralCharacterResidueHom basis ideal label (centralConjugacyClassSum _ result) := by
  rw [← map_mul, centralCharacterResidueHom_class_expansion]
  apply Finset.sum_congr rfl
  intro result _
  have hcoordinate : centralConjugacyClassCoefficient (localizedComplexIntegerRing ideal)
      (centralConjugacyClassSum _ left * centralConjugacyClassSum _ right) result =
        (classProductCoefficient left right (conjugacyClassRepresentative result) :
          localizedComplexIntegerRing ideal) := by
    apply Subtype.ext
    exact conjugacyClassSum_mul_coeff left right (conjugacyClassRepresentative result)
  rw [hcoordinate, map_natCast]

@[expose] def coefficientBlockDefect {group : Type*} [Group group] [Fintype group]
    (basis : FiniteIrreducibleCharacterBasis group)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsMaximal]
    (prime : ℕ) (label : basis.index) (defect : Subgroup group) : Prop :=
  (∃ conjugacyClass : ConjClasses group, classDefect prime conjugacyClass defect ∧
    centralCharacterResidueHom basis ideal label (centralConjugacyClassSum _ conjugacyClass) ≠ 0) ∧
  ∀ (conjugacyClass : ConjClasses group) (other : Subgroup group),
    classDefect prime conjugacyClass other →
    centralCharacterResidueHom basis ideal label (centralConjugacyClassSum _ conjugacyClass) ≠ 0 →
    subgroupSubconjugate defect other

theorem coefficientBlockDefect_isPGroup {group : Type*} [Group group] [Fintype group]
    (basis : FiniteIrreducibleCharacterBasis group)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsMaximal]
    {prime : ℕ} {label : basis.index} {defect : Subgroup group}
    (hdefect : coefficientBlockDefect basis ideal prime label defect) : IsPGroup prime defect := by
  obtain ⟨_, hclass, _⟩ := hdefect.1
  exact classDefect_isPGroup hclass

theorem coefficientBlockDefect_conjugate {group : Type*} [Group group] [Fintype group]
    (basis : FiniteIrreducibleCharacterBasis group)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsMaximal]
    {prime : ℕ} {label : basis.index} {left right : Subgroup group}
    (hleft : coefficientBlockDefect basis ideal prime label left)
    (hright : coefficientBlockDefect basis ideal prime label right) : subgroupsConjugate left right := by
  obtain ⟨leftClass, hleftClass, hleftValue⟩ := hleft.1
  obtain ⟨rightClass, hrightClass, hrightValue⟩ := hright.1
  exact subgroupSubconjugate_antisymm (hleft.2 rightClass right hrightClass hrightValue)
    (hright.2 leftClass left hleftClass hleftValue)

theorem coefficientBlockDefect_exists {group : Type*} [Group group] [Fintype group]
    (basis : FiniteIrreducibleCharacterBasis group)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsMaximal]
    (prime : ℕ) [Fact prime.Prime] [CharP (ComplexAlgebraicIntegers ⧸ ideal) prime]
    (label : basis.index) : ∃ defect : Subgroup group, coefficientBlockDefect basis ideal prime label defect := by
  let : Field (ComplexAlgebraicIntegers ⧸ ideal) := Ideal.Quotient.field ideal
  let : Fintype (ConjClasses group) := Fintype.ofFinite _
  let candidate : ℕ → Prop := fun order =>
    ∃ (conjugacyClass : ConjClasses group) (defect : Subgroup group),
      classDefect prime conjugacyClass defect ∧
      centralCharacterResidueHom basis ideal label (centralConjugacyClassSum _ conjugacyClass) ≠ 0 ∧
      Nat.card defect = order
  have hexists : ∃ order, candidate order := by
    obtain ⟨defect, hdefect⟩ := classDefect_exists prime (ConjClasses.mk (1 : group))
    refine ⟨Nat.card defect, ConjClasses.mk (1 : group), defect, hdefect, ?_, rfl⟩
    rw [centralConjugacyClassSum_one, map_one]
    exact one_ne_zero
  obtain ⟨selected, defect, hdefect, hvalue, horder⟩ := Nat.find_spec hexists
  refine ⟨defect, ⟨selected, hdefect, hvalue⟩, ?_⟩
  intro otherClass other hother hotherValue
  have hproduct : centralCharacterResidueHom basis ideal label (centralConjugacyClassSum _ selected) *
      centralCharacterResidueHom basis ideal label (centralConjugacyClassSum _ otherClass) ≠ 0 :=
    mul_ne_zero hvalue hotherValue
  rw [centralCharacterResidueHom_class_product] at hproduct
  obtain ⟨result, _, hterm⟩ := Finset.exists_ne_zero_of_sum_ne_zero hproduct
  have hcoefficient : ¬prime ∣
      classProductCoefficient selected otherClass (conjugacyClassRepresentative result) := by
    intro hdivides
    apply hterm
    rw [(CharP.cast_eq_zero_iff (ComplexAlgebraicIntegers ⧸ ideal) prime _).mpr hdivides, zero_mul]
  have hresultValue : centralCharacterResidueHom basis ideal label
      (centralConjugacyClassSum _ result) ≠ 0 := by
    intro hzero
    apply hterm
    rw [hzero, mul_zero]
  obtain ⟨resultDefect, hresultDefect⟩ := classDefect_exists prime result
  have hminimal : Nat.card defect ≤ Nat.card resultDefect := by
    rw [horder]
    exact Nat.find_min' hexists ⟨result, resultDefect, hresultDefect, hresultValue, rfl⟩
  obtain ⟨hfirst, hsecond⟩ := classProduct_defect_containment prime selected otherClass result
    (conjugacyClassRepresentative result) (conjugacyClassRepresentative_spec result) hcoefficient
      hresultDefect hdefect hother
  have hconjugate := subgroupsConjugate_of_subconjugate_card_ge hfirst hminimal
  exact subgroupSubconjugate_trans (subgroupsConjugate_subconjugate (subgroupsConjugate_symm hconjugate))
    hsecond

theorem coefficientBlockDefect_iff_of_same_block {group : Type*} [Group group] [Fintype group]
    (basis : FiniteIrreducibleCharacterBasis group)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsMaximal]
    (prime : ℕ) {left right : basis.index}
    (hblock : sameCoefficientBlock basis (localizedComplexIntegerRing ideal) left right)
    (defect : Subgroup group) :
    coefficientBlockDefect basis ideal prime left defect ↔ coefficientBlockDefect basis ideal prime right defect := by
  have hequal := (sameCoefficientBlock_iff_centralCharacterResidueHom_eq basis ideal left right).mp hblock
  unfold coefficientBlockDefect
  rw [hequal]

end CFSG.TwoRankLowerBound.Helpers
