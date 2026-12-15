/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/CharacterInflation.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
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

theorem sum_comp_surjective_group_hom {source target : Type*} [Group source] [Group target]
    [Fintype source] [Fintype target] (homomorphism : source →* target)
    (hsurjective : Function.Surjective homomorphism) (function : target → ℂ) :
    (∑ element : source, function (homomorphism element)) =
      (Nat.card homomorphism.ker : ℂ) * ∑ element : target, function element := by
  have hcard : ∀ element : target,
      (Finset.univ.filter (fun member : source => homomorphism member = element)).card =
        Nat.card homomorphism.ker := by
    intro element
    have hequal := MonoidHom.card_fiber_eq_of_mem_range homomorphism
      (hsurjective element) (show (1 : target) ∈ Set.range homomorphism from ⟨1, map_one _⟩)
    have hkernel : Finset.univ.filter (fun member : source => homomorphism member = 1) =
        Finset.univ.filter (fun member : source => member ∈ homomorphism.ker) := by
      ext member
      simp
    rw [hequal, hkernel]
    rw [← Fintype.card_subtype, ← Nat.card_eq_fintype_card]
  rw [← Finset.sum_fiberwise' Finset.univ homomorphism function]
  simp only [Finset.sum_const, hcard, nsmul_eq_mul]
  rw [Finset.mul_sum]

theorem card_surjective_group_hom {source target : Type*} [Group source] [Group target]
    [Fintype source] [Fintype target] (homomorphism : source →* target)
    (hsurjective : Function.Surjective homomorphism) :
    Nat.card source = Nat.card homomorphism.ker * Nat.card target := by
  have hsum := sum_comp_surjective_group_hom homomorphism hsurjective (fun _element => (1 : ℂ))
  simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one,
    ← Nat.card_eq_fintype_card] at hsum
  exact_mod_cast hsum

theorem characterPairing_inflation {source target : Type*} [Group source] [Group target]
    [Fintype source] [Fintype target] (homomorphism : source →* target)
    (hsurjective : Function.Surjective homomorphism) (left right : target → ℂ) :
    characterPairing (left ∘ homomorphism) (right ∘ homomorphism) = characterPairing left right := by
  unfold characterPairing
  simp only [Function.comp_apply, map_inv]
  rw [sum_comp_surjective_group_hom homomorphism hsurjective
    (fun element => left element * right element⁻¹), card_surjective_group_hom homomorphism hsurjective]
  have hkernel : (Nat.card homomorphism.ker : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr Nat.card_pos.ne'
  push_cast
  field_simp

universe groupUniverse vectorUniverse

@[expose] noncomputable def inflatedFiniteComplexRepresentation {source target : Type groupUniverse}
    [Group source] [Group target] (homomorphism : source →* target)
    (data : FiniteComplexRepresentation.{groupUniverse, vectorUniverse} target) :
    FiniteComplexRepresentation.{groupUniverse, vectorUniverse} source :=
  { vector := data.vector
    representation := data.representation.comp homomorphism }

theorem inflatedFiniteComplexRepresentation_character {source target : Type groupUniverse}
    [Group source] [Group target] (homomorphism : source →* target)
    (data : FiniteComplexRepresentation.{groupUniverse, vectorUniverse} target) :
    (inflatedFiniteComplexRepresentation homomorphism data).character = data.character ∘ homomorphism := rfl

@[expose] noncomputable def inflationLinearMap {source target : Type*} [Group source] [Group target]
    (homomorphism : source →* target) : (target → ℂ) →ₗ[ℤ] (source → ℂ) :=
  LinearMap.funLeft ℤ ℂ homomorphism

theorem inflation_mem_virtualCharacters {source target : Type groupUniverse}
    [Group source] [Group target] (homomorphism : source →* target) {function : target → ℂ}
    (hvirtual : function ∈ virtualCharacters target) :
    function ∘ homomorphism ∈ virtualCharacters source := by
  have hmap : virtualCharacters target ≤
      (virtualCharacters source).comap (inflationLinearMap homomorphism) := by
    apply Submodule.span_le.mpr
    rintro _ ⟨data, rfl⟩
    exact character_mem_virtualCharacters (inflatedFiniteComplexRepresentation homomorphism data)
  exact hmap hvirtual

end CFSG.TwoRankLowerBound.Helpers
