/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/Blocks/NormTwoNonprincipal.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.Blocks.CharacterCriterion
public import CFSG.CharacterTheory.Blocks.Defs
public import CFSG.CharacterTheory.Blocks.InnerProduct
public import CFSG.CharacterTheory.Blocks.NormTwo
public import CFSG.CharacterTheory.Blocks.VirtualCharacterCoefficients
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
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

public noncomputable section

namespace CFSG

open TwoRankLowerBound.Helpers
open scoped BigOperators Classical

theorem blocksInnerProduct_irreducible_principal {G : Type} [Group G] [Fintype G]
    (χ : BlocksIrr G) :
    BlocksInnerProduct (χ : G → ℂ) 1 = if (χ : G → ℂ) = 1 then 1 else 0 := by
  let principal : BlocksIrr G := ⟨1, by
    rw [blocksIrr_eq_irreducible_characters]
    exact ⟨principalFiniteComplexRepresentation G,
      principalFiniteComplexRepresentation_isIrreducible G,
      principalFiniteComplexRepresentation_character G⟩⟩
  simpa only [Subtype.ext_iff] using blocksInnerProduct_irreducible χ principal

theorem blocksVChar_degree_zero_norm_two_difference
    {G : Type} [Group G] [Fintype G] {f : G → ℂ}
    (hf : f ∈ BlocksVChar G) (hnorm : BlocksInnerProduct f f = 2)
    (hdegree : f 1 = 0) :
    ∃ χ ψ : BlocksIrr G, χ ≠ ψ ∧
      (χ : G → ℂ) 1 = (ψ : G → ℂ) 1 ∧ f = (χ : G → ℂ) - (ψ : G → ℂ) := by
  obtain ⟨χ, ψ, ε, hne, hε, hequal, hexpansion⟩ :=
    blocksVChar_degree_zero_norm_two_signed_difference hf hnorm hdegree
  rcases hε with rfl | rfl
  · exact ⟨χ, ψ, hne, hequal, by
      simpa only [Int.cast_one, one_smul] using hexpansion⟩
  · exact ⟨ψ, χ, hne.symm, hequal.symm, by
      simpa only [Int.cast_neg, Int.cast_one, neg_one_smul, neg_sub_neg] using hexpansion⟩

theorem blocksVChar_degree_zero_norm_two_nonprincipal_difference
    {G : Type} [Group G] [Fintype G] {f : G → ℂ}
    (hf : f ∈ BlocksVChar G) (hnorm : BlocksInnerProduct f f = 2)
    (hdegree : f 1 = 0) (hprincipal : BlocksInnerProduct f 1 = 0) :
    ∃ χ ψ : BlocksIrr G, χ ≠ ψ ∧ (χ : G → ℂ) ≠ 1 ∧ (ψ : G → ℂ) ≠ 1 ∧
      (χ : G → ℂ) 1 = (ψ : G → ℂ) 1 ∧ f = (χ : G → ℂ) - (ψ : G → ℂ) := by
  obtain ⟨χ, ψ, hne, hequal, hexpansion⟩ :=
    blocksVChar_degree_zero_norm_two_difference hf hnorm hdegree
  have hpair :
      (if (χ : G → ℂ) = 1 then (1 : ℂ) else 0) -
        (if (ψ : G → ℂ) = 1 then 1 else 0) = 0 := by
    rw [hexpansion] at hprincipal
    have hsub : BlocksInnerProduct ((χ : G → ℂ) - (ψ : G → ℂ)) 1 =
        BlocksInnerProduct (χ : G → ℂ) 1 - BlocksInnerProduct (ψ : G → ℂ) 1 := by
      simp only [BlocksInnerProduct, Pi.sub_apply, sub_mul, Finset.sum_sub_distrib, mul_sub]
    rw [← blocksInnerProduct_irreducible_principal χ,
      ← blocksInnerProduct_irreducible_principal ψ, ← hsub]
    exact hprincipal
  have hχ : (χ : G → ℂ) ≠ 1 := by
    intro hχ
    have hψ : (ψ : G → ℂ) ≠ 1 := by
      intro hψ
      exact hne (Subtype.ext (hχ.trans hψ.symm))
    norm_num [hχ, hψ] at hpair
  have hψ : (ψ : G → ℂ) ≠ 1 := by
    intro hψ
    norm_num [hχ, hψ] at hpair
  exact ⟨χ, ψ, hne, hχ, hψ, hequal, hexpansion⟩

end CFSG
