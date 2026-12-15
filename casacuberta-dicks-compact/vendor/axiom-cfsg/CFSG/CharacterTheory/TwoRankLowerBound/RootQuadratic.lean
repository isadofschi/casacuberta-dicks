/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/RootQuadratic.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.ClassSum
public import CFSG.CharacterTheory.TwoRankLowerBound.InvolutionRoots
public import CFSG.CharacterTheory.TwoRankLowerBound.RootInduction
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
public import Mathlib.RingTheory.Radical.NatInt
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

open scoped BigOperators

namespace CFSG.TwoRankLowerBound.Helpers

theorem character_expansion_quadratic_zero_of_involution_product_vanishing
    {G index : Type*} [Group G] [Fintype G] [Fintype index]
    (involution : G) (horder : orderOf involution = 2)
    (function : G → ℂ)
    (hvanishing : ∀ left right : G, orderOf left = 2 → orderOf right = 2 →
      function (left * right) = 0)
    (vector : index → Type*) [∀ label, AddCommGroup (vector label)]
    [∀ label, Module ℂ (vector label)] [∀ label, FiniteDimensional ℂ (vector label)]
    (representation : ∀ label, Representation ℂ G (vector label))
    [∀ label, (representation label).IsIrreducible]
    (coefficient : index → ℂ)
    (hdegrees : ∀ label, (representation label).character 1 ≠ 0)
    (hexpansion : ∀ element : G,
      function element =
        ∑ label, coefficient label * (representation label).character element) :
    ∑ label, coefficient label * (representation label).character involution ^ 2 /
      (representation label).character 1 = 0 := by
  classical
  let conjugacyClass := Finset.univ.filter (fun element : G => IsConj involution element)
  have hclassinvariant : ∀ conjugator element : G,
      element ∈ conjugacyClass ↔ conjugator * element * conjugator⁻¹ ∈ conjugacyClass := by
    intro conjugator element
    simp only [conjugacyClass, Finset.mem_filter, Finset.mem_univ, true_and]
    constructor
    · intro hconjugate
      exact hconjugate.trans (isConj_iff.mpr ⟨conjugator, rfl⟩)
    · intro hconjugate
      apply hconjugate.trans
      apply isConj_iff.mpr
      refine ⟨conjugator⁻¹, ?_⟩
      group
  have hclassconjugate : ∀ element ∈ conjugacyClass, IsConj involution element := by
    intro element hmember
    exact (Finset.mem_filter.mp hmember).2
  have hclassorders : ∀ element ∈ conjugacyClass, orderOf element = 2 := by
    intro element hmember
    obtain ⟨conjugator, rfl⟩ := isConj_iff.mp (hclassconjugate element hmember)
    rw [← MulAut.conj_apply, (MulAut.conj conjugator).orderOf_eq, horder]
  have hsumzero : ∑ left ∈ conjugacyClass, ∑ right ∈ conjugacyClass,
      function (left * right) = 0 := by
    apply Finset.sum_eq_zero
    intro left hleft
    apply Finset.sum_eq_zero
    intro right hright
    exact hvanishing left right (hclassorders left hleft) (hclassorders right hright)
  have hclassquadratic : ∀ label,
      ∑ left ∈ conjugacyClass, ∑ right ∈ conjugacyClass,
        (representation label).character (left * right) =
        (conjugacyClass.card : ℂ) ^ 2 * (representation label).character involution ^ 2 /
          (representation label).character 1 := by
    intro label
    exact irreducible_conjugacy_class_quadratic_evaluation (representation label) involution
      conjugacyClass hclassinvariant hclassconjugate (hdegrees label)
  have htotalsum : ∑ left ∈ conjugacyClass, ∑ right ∈ conjugacyClass,
      function (left * right) =
      (conjugacyClass.card : ℂ) ^ 2 *
        ∑ label, coefficient label * (representation label).character involution ^ 2 /
          (representation label).character 1 := by
    simp_rw [hexpansion]
    rw [Finset.sum_comm_cycle]
    simp_rw [← Finset.mul_sum, hclassquadratic]
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro label _
    ring
  have hclassnonempty : conjugacyClass.Nonempty := by
    refine ⟨involution, ?_⟩
    simp only [conjugacyClass, Finset.mem_filter, Finset.mem_univ, true_and]
    exact IsConj.refl involution
  have hclassne : (conjugacyClass.card : ℂ) ^ 2 ≠ 0 := by
    apply pow_ne_zero
    exact_mod_cast (ne_of_gt (Finset.card_pos.mpr hclassnonempty))
  rw [htotalsum] at hsumzero
  exact (mul_eq_zero.mp hsumzero).resolve_left hclassne

theorem root_supported_character_expansion_quadratic_zero
    {G index : Type*} [Group G] [Fintype G] [Fintype index]
    (involution : G) (horder : orderOf involution = 2)
    (hunique : ∀ other : G, other ∈ Subgroup.centralizer ({involution} : Set G) →
      orderOf other = 2 → other = involution)
    (function : Subgroup.centralizer ({involution} : Set G) → ℂ)
    (hsupport : ∀ element : Subgroup.centralizer ({involution} : Set G),
      (element : G) ∉ cyclicRootSet involution → function element = 0)
    (vector : index → Type*) [∀ label, AddCommGroup (vector label)]
    [∀ label, Module ℂ (vector label)] [∀ label, FiniteDimensional ℂ (vector label)]
    (representation : ∀ label, Representation ℂ G (vector label))
    [∀ label, (representation label).IsIrreducible]
    (coefficient : index → ℂ)
    (hdegrees : ∀ label, (representation label).character 1 ≠ 0)
    (hexpansion : ∀ element : G,
      inducedFunction (Subgroup.centralizer ({involution} : Set G)) function element =
        ∑ label, coefficient label * (representation label).character element) :
    ∑ label, coefficient label * (representation label).character involution ^ 2 /
      (representation label).character 1 = 0 := by
  exact character_expansion_quadratic_zero_of_involution_product_vanishing involution horder
    (inducedFunction (Subgroup.centralizer ({involution} : Set G)) function)
    (induced_root_supported_function_vanishes_on_involution_products involution horder hunique
      function hsupport) vector representation coefficient hdegrees hexpansion

end CFSG.TwoRankLowerBound.Helpers
