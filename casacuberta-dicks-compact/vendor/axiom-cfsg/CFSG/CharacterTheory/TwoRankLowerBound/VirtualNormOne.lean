/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/VirtualNormOne.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.BrauerInduction
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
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
public import Mathlib.NumberTheory.Niven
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

universe groupUniverse

theorem integer_norm_one_single_coefficient {index : Type*} [Fintype index]
    (coefficient : index → ℤ) (hnorm : ∑ label, coefficient label ^ 2 = 1) :
    ∃ label, (coefficient label = 1 ∨ coefficient label = -1) ∧
      ∀ other, other ≠ label → coefficient other = 0 := by
  have hexists : ∃ label, coefficient label ≠ 0 := by
    by_contra! hzero
    simp only [hzero, zero_pow (by decide : 2 ≠ 0), Finset.sum_const_zero] at hnorm
    exact zero_ne_one hnorm
  obtain ⟨label, hnonzero⟩ := hexists
  have hbound : coefficient label ^ 2 ≤ 1 := by
    rw [← hnorm]
    exact Finset.single_le_sum (fun member _ => sq_nonneg (coefficient member)) (Finset.mem_univ _)
  have hsquare : coefficient label ^ 2 = 1 := by
    have hpositive : 0 < coefficient label ^ 2 := sq_pos_of_ne_zero hnonzero
    omega
  refine ⟨label, sq_eq_one_iff.mp hsquare, ?_⟩
  intro other hne
  have hsum : (∑ member ∈ Finset.univ.erase label, coefficient member ^ 2) = 0 := by
    have hsplit := Finset.sum_erase_add (Finset.univ : Finset index)
      (fun member => coefficient member ^ 2) (Finset.mem_univ label)
    rw [hnorm, hsquare] at hsplit
    omega
  exact (sq_eq_zero_iff).mp ((Finset.sum_eq_zero_iff_of_nonneg
    (fun member _ => sq_nonneg (coefficient member))).mp hsum other
      (Finset.mem_erase.mpr ⟨hne, Finset.mem_univ _⟩))

theorem virtual_norm_one_signed_basis_character {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (function : G → ℂ)
    (hvirtual : function ∈ virtualCharacters G) (hnorm : characterPairing function function = 1) :
    ∃ label : basis.index, function = (basis.representation label).character ∨
      function = -(basis.representation label).character := by
  obtain ⟨coefficient, hexpansion, _⟩ := virtualCharacter_basis_integer_expansion basis function hvirtual
  have hsum : (∑ label, coefficient label ^ 2 : ℤ) = 1 := by
    apply Int.cast_injective (α := ℂ)
    rw [Int.cast_sum]
    simp only [Int.cast_pow, Int.cast_one]
    rw [← characterPairing_distinct_expansion_norm basis.representation basis.irreducible basis.distinct]
    change characterPairing (characterBasisIntegerExpansion basis coefficient)
      (characterBasisIntegerExpansion basis coefficient) = 1
    rw [hexpansion]
    exact hnorm
  obtain ⟨label, hsign, houtside⟩ := integer_norm_one_single_coefficient coefficient hsum
  have hequal : function = (coefficient label : ℂ) • (basis.representation label).character := by
    rw [← hexpansion]
    funext element
    change (∑ member, (coefficient member : ℂ) * (basis.representation member).character element) = _
    rw [Finset.sum_eq_single label]
    · rfl
    · intro member _ hne
      rw [houtside member hne, Int.cast_zero, zero_mul]
    · exact fun hnot => (hnot (Finset.mem_univ _)).elim
  refine ⟨label, ?_⟩
  rcases hsign with hpositive | hnegative
  · left
    simpa only [hpositive, Int.cast_one, one_smul] using hequal
  · right
    simpa only [hnegative, Int.cast_neg, Int.cast_one, neg_one_smul] using hequal

theorem character_norm_one_basis_character {G : Type groupUniverse} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G)
    (data : FiniteComplexRepresentation.{groupUniverse, groupUniverse} G)
    (hnorm : characterPairing data.character data.character = 1) :
    ∃ label : basis.index, (basis.representation label).character = data.character := by
  obtain ⟨label, hequal | hequal⟩ := virtual_norm_one_signed_basis_character basis data.character
    (character_mem_virtualCharacters data) hnorm
  · exact ⟨label, hequal.symm⟩
  · have hdegree := congrArg Complex.re (congrFun hequal 1)
    have hpositive : 0 < Module.finrank ℂ (basis.representation label).vector := by
      apply Nat.pos_of_ne_zero
      intro hzero
      apply irreducible_character_degree_ne_zero (basis.representation label) (basis.irreducible label)
      rw [FiniteComplexRepresentation.character, Representation.char_one, hzero, Nat.cast_zero]
    simp only [Pi.neg_apply, FiniteComplexRepresentation.character, Representation.char_one,
      Complex.neg_re, Complex.natCast_re] at hdegree
    have hnonnegative : (0 : ℝ) ≤ Module.finrank ℂ data.vector := Nat.cast_nonneg _
    have hpositiveReal : (0 : ℝ) < Module.finrank ℂ (basis.representation label).vector :=
      Nat.cast_pos.mpr hpositive
    linarith

end CFSG.TwoRankLowerBound.Helpers
