/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/AbelianCharacterDelta.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.AlgebraicCharacterRing
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterInflation
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterResidueCongruence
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

theorem abelian_character_delta_expansion {G : Type*} [Group G] [IsMulCommutative G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (selected element : G) :
    (∑ label, (basis.representation label).character selected⁻¹ *
      (basis.representation label).character element) = if element = selected then (Nat.card G : ℂ) else 0 := by
  let delta : G → ℂ := fun member => if member = selected then 1 else 0
  have hclass : ∀ member conjugator : G, delta (conjugator * member * conjugator⁻¹) = delta member := by
    intro member conjugator
    have hequal : conjugator * member * conjugator⁻¹ = member := by
      rw [mul_comm' conjugator member, mul_assoc, mul_inv_cancel, mul_one]
    rw [hequal]
  have hcoefficient : ∀ label,
      characterPairing delta (basis.representation label).character =
        (Nat.card G : ℂ)⁻¹ * (basis.representation label).character selected⁻¹ := by
    intro label
    simp only [characterPairing, delta, ite_mul, one_mul, zero_mul, Finset.sum_ite_eq',
      Finset.mem_univ, ite_true]
  have hexpansion := finiteIrreducibleCharacterBasis_reconstruction basis delta hclass element
  simp_rw [hcoefficient] at hexpansion
  have hequal := congrArg (fun value : ℂ => (Nat.card G : ℂ) * value) hexpansion
  rw [Finset.mul_sum] at hequal
  simp only [← mul_assoc,
    mul_inv_cancel₀ (show (Nat.card G : ℂ) ≠ 0 from Nat.cast_ne_zero.mpr Nat.card_pos.ne'), one_mul,
    delta, mul_ite, mul_one, mul_zero] at hequal
  exact hequal.symm

theorem abelian_character_delta_in_algebraic_span {G : Type*} [Group G] [IsMulCommutative G] [Fintype G]
    (selected : G) : (fun element : G => if element = selected then (Nat.card G : ℂ) else 0) ∈
      algebraicCharacterSpan G := by
  obtain ⟨basis⟩ := finiteIrreducibleCharacterBasis_exists (G := G)
  have hexpansion : (fun element : G => if element = selected then (Nat.card G : ℂ) else 0) =
      ∑ label, algebraicCharacterValue (basis.representation label) selected⁻¹ •
        (basis.representation label).character := by
    funext element
    simp only [Finset.sum_apply, Pi.smul_apply]
    change (if element = selected then (Nat.card G : ℂ) else 0) =
      ∑ label, (basis.representation label).character selected⁻¹ *
        (basis.representation label).character element
    exact (abelian_character_delta_expansion basis selected element).symm
  rw [hexpansion]
  apply Submodule.sum_mem
  intro label _
  exact Submodule.smul_mem _ _ (Submodule.subset_span (character_mem_virtualCharacters _))

theorem algebraicCharacterSpan_inflation {source target : Type groupUniverse} [Group source] [Group target]
    (homomorphism : source →* target) (function : target → ℂ)
    (hmember : function ∈ algebraicCharacterSpan target) :
    function ∘ homomorphism ∈ algebraicCharacterSpan source := by
  induction hmember using Submodule.span_induction with
  | mem character hvirtual => exact Submodule.subset_span (inflation_mem_virtualCharacters homomorphism hvirtual)
  | zero => exact (algebraicCharacterSpan source).zero_mem
  | add left right _ _ hleft hright => exact (algebraicCharacterSpan source).add_mem hleft hright
  | smul scalar function _ hfunction => exact (algebraicCharacterSpan source).smul_mem scalar hfunction

end CFSG.TwoRankLowerBound.Helpers
