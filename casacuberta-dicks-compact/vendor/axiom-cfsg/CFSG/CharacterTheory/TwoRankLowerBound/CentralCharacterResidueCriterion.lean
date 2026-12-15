/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/CentralCharacterResidueCriterion.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.AlgebraicIntegerResidue
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralCharacterHom
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralIdempotentSpectral
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterIdempotents
public import CFSG.CharacterTheory.TwoRankLowerBound.CoefficientBlocks
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.CharacterTheory.TwoRankLowerBound.LocalizedAlgebraicIntegers
public import CFSG.CharacterTheory.TwoRankLowerBound.UnitSeparatedPolynomial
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
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Sheaves.Init
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

open scoped BigOperators Classical

namespace CFSG.TwoRankLowerBound.Helpers

@[expose] noncomputable def admissibleCharacterSubsetElement {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (ring : Subring ℂ)
    (support : Finset basis.index) (hadmissible : characterSubsetAdmissible basis ring support) :
    centralCoefficientSubring (G := G) ring :=
  ⟨characterSubsetIdempotent basis support, hadmissible,
    Subring.mem_center_iff.mpr fun other => (characterSubsetIdempotent_central basis support other).symm⟩

theorem centralComplexCharacterHom_subset {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (ring : Subring ℂ)
    (support : Finset basis.index) (hadmissible : characterSubsetAdmissible basis ring support)
    (label : basis.index) :
    centralComplexCharacterHom basis ring label
      (admissibleCharacterSubsetElement basis ring support hadmissible) =
      if label ∈ support then 1 else 0 := by
  apply irreducible_scalar_identity_injective (basis.representation label) (basis.irreducible label)
  dsimp only
  change centralCharacterScalar basis
    (admissibleCharacterSubsetElement basis ring support hadmissible).val label • 1 = _
  rw [← centralCharacterScalar_action basis _
    (centralCoefficientSubring_commutes ring
      (admissibleCharacterSubsetElement basis ring support hadmissible))]
  exact characterIdempotentExpansion_action basis _ label

theorem localCentralCharacterHom_subset {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsPrime]
    (support : Finset basis.index)
    (hadmissible : characterSubsetAdmissible basis (localizedComplexIntegerRing ideal) support)
    (label : basis.index) :
    localCentralCharacterHom basis ideal label
      (admissibleCharacterSubsetElement basis _ support hadmissible) =
      if label ∈ support then 1 else 0 := by
  apply Subtype.ext
  rw [localCentralCharacterHom_coe]
  have hequal := centralComplexCharacterHom_subset basis _ support hadmissible label
  change centralCharacterScalar basis _ label = _ at hequal
  by_cases hlabel : label ∈ support
  · simpa only [ite_eq_left hlabel, Subring.coe_one] using hequal
  · simpa only [ite_eq_right hlabel, Subring.coe_zero] using hequal

theorem centralCharacterResidueHom_subset {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsMaximal]
    (support : Finset basis.index)
    (hadmissible : characterSubsetAdmissible basis (localizedComplexIntegerRing ideal) support)
    (label : basis.index) :
    centralCharacterResidueHom basis ideal label
      (admissibleCharacterSubsetElement basis _ support hadmissible) =
      if label ∈ support then 1 else 0 := by
  change localizedComplexIntegerResidue ideal (localCentralCharacterHom basis ideal label _) = _
  rw [localCentralCharacterHom_subset]
  split_ifs <;> simp

theorem unit_separated_central_character_subset_admissible {G : Type*}
    [Group G] [Fintype G] (basis : FiniteIrreducibleCharacterBasis G)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsPrime]
    (value : centralCoefficientSubring (G := G) (localizedComplexIntegerRing ideal))
    (support : Finset basis.index)
    (hunits : ∀ left ∈ support, ∀ right ∉ support,
      IsUnit (localCentralCharacterHom basis ideal left value -
        localCentralCharacterHom basis ideal right value)) :
    characterSubsetAdmissible basis (localizedComplexIntegerRing ideal) support := by
  obtain ⟨polynomial, hevaluation⟩ := unit_separated_polynomial_projector
    (fun label => localCentralCharacterHom basis ideal label value) support hunits
  let projected := polynomial.eval₂
    (centralCoefficientScalarHom (localizedComplexIntegerRing ideal)) value
  have hscalar (label : basis.index) :
      localCentralCharacterHom basis ideal label projected =
        if label ∈ support then 1 else 0 := by
    rw [Polynomial.hom_eval₂]
    have hcomposition : (localCentralCharacterHom basis ideal label).comp
        (centralCoefficientScalarHom (localizedComplexIntegerRing ideal)) =
        RingHom.id (localizedComplexIntegerRing ideal) := by
      apply RingHom.ext
      exact localCentralCharacterHom_scalar basis ideal label
    rw [hcomposition]
    exact hevaluation label
  have hequal : projected.val = characterSubsetIdempotent basis support := by
    apply sub_eq_zero.mp
    apply central_groupAlgebra_eq_zero_of_basis_actions basis
    · intro other
      exact (centralCoefficientSubring_commutes _ projected other).sub_left
        (characterSubsetIdempotent_central basis support other)
    · intro label
      rw [map_sub, centralCharacterScalar_action basis _
        (centralCoefficientSubring_commutes _ projected), characterSubsetIdempotent,
        characterIdempotentExpansion_action]
      have hcomplex := congrArg Subtype.val (hscalar label)
      rw [localCentralCharacterHom_coe] at hcomplex
      by_cases hlabel : label ∈ support
      · simp only [ite_eq_left hlabel, Subring.coe_one] at hcomplex ⊢
        rw [hcomplex, sub_self]
      · simp only [ite_eq_right hlabel, Subring.coe_zero] at hcomplex ⊢
        rw [hcomplex, sub_self]
  change characterSubsetIdempotent basis support ∈ _
  rw [← hequal]
  exact projected.property.1

theorem centralCharacterResidueHom_fiber_admissible {G : Type*}
    [Group G] [Fintype G] (basis : FiniteIrreducibleCharacterBasis G)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsMaximal]
    (value : centralCoefficientSubring (G := G) (localizedComplexIntegerRing ideal))
    (label : basis.index) :
    characterSubsetAdmissible basis (localizedComplexIntegerRing ideal)
      (Finset.univ.filter fun other => centralCharacterResidueHom basis ideal other value =
        centralCharacterResidueHom basis ideal label value) := by
  apply unit_separated_central_character_subset_admissible basis ideal value
  intro left hleft right hright
  have hleftEqual : centralCharacterResidueHom basis ideal left value =
      centralCharacterResidueHom basis ideal label value := (Finset.mem_filter.mp hleft).2
  have hrightDifferent : centralCharacterResidueHom basis ideal right value ≠
      centralCharacterResidueHom basis ideal label value := by
    simpa only [Finset.mem_filter, Finset.mem_univ, true_and] using hright
  rw [localizedComplexIntegerResidue_isUnit_iff, map_sub, sub_ne_zero]
  change centralCharacterResidueHom basis ideal left value ≠
    centralCharacterResidueHom basis ideal right value
  exact fun hequal => hrightDifferent (hequal.symm.trans hleftEqual)

theorem sameCoefficientBlock_iff_centralCharacterResidueHom_eq {G : Type*}
    [Group G] [Fintype G] (basis : FiniteIrreducibleCharacterBasis G)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsMaximal]
    (left right : basis.index) :
    sameCoefficientBlock basis (localizedComplexIntegerRing ideal) left right ↔
      centralCharacterResidueHom basis ideal left = centralCharacterResidueHom basis ideal right := by
  let : Field (ComplexAlgebraicIntegers ⧸ ideal) := Ideal.Quotient.field ideal
  constructor
  · intro hblock
    apply RingHom.ext
    intro value
    have hmembership := hblock _ (centralCharacterResidueHom_fiber_admissible basis ideal value left)
    have hleft : left ∈ Finset.univ.filter
        (fun other => centralCharacterResidueHom basis ideal other value =
          centralCharacterResidueHom basis ideal left value) := by simp
    exact ((Finset.mem_filter.mp (hmembership.mp hleft)).2).symm
  · intro hequal support hadmissible
    have hindicator := congrArg
      (fun hom => hom (admissibleCharacterSubsetElement basis _ support hadmissible)) hequal
    rw [centralCharacterResidueHom_subset, centralCharacterResidueHom_subset] at hindicator
    by_cases hleft : left ∈ support <;> by_cases hright : right ∈ support <;>
      simp [hleft, hright] at hindicator ⊢

end CFSG.TwoRankLowerBound.Helpers
