/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/CentralizerDelta.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.AbelianCharacterDelta
public import CFSG.CharacterTheory.TwoRankLowerBound.AlgebraicCharacterRing
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.CommutingSubgroupProduct
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.CharacterTheory.TwoRankLowerBound.InductionPairing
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

theorem hom_to_prime_group_eq_one_of_coprime_order {source target : Type*}
    [Group source] [Group target] (prime : ℕ) [Fact (Nat.Prime prime)]
    (hprimary : IsPGroup prime target) (homomorphism : source →* target) (element : source)
    (hcoprime : Nat.Coprime prime (orderOf element)) : homomorphism element = 1 := by
  by_contra hne
  have hdiv := (hprimary.dvd_orderOf hne).trans (orderOf_map_dvd homomorphism element)
  exact (Nat.Prime.coprime_iff_not_dvd Fact.out).mp hcoprime hdiv

@[expose] noncomputable def commutingProductDelta {G : Type*} [Group G]
    (cyclic primary : Subgroup G)
    (hcommute : ∀ first : cyclic, ∀ second : primary, Commute (first : G) (second : G))
    (hdisjoint : Disjoint cyclic primary) (selected : cyclic) :
    (commutingSubgroupProduct cyclic primary hcommute).range → ℂ :=
  fun element => if ((commutingSubgroupProductEquiv cyclic primary hcommute hdisjoint).symm element).1 = selected
    then (Nat.card cyclic : ℂ) else 0

theorem commutingProductDelta_in_span {G : Type*} [Group G] [Finite G]
    (cyclic primary : Subgroup G) [IsCyclic cyclic]
    (hcommute : ∀ first : cyclic, ∀ second : primary, Commute (first : G) (second : G))
    (hdisjoint : Disjoint cyclic primary) (selected : cyclic) :
    commutingProductDelta cyclic primary hcommute hdisjoint selected ∈
      algebraicCharacterSpan (commutingSubgroupProduct cyclic primary hcommute).range := by
  let projection := (MonoidHom.fst cyclic primary).comp
    (commutingSubgroupProductEquiv cyclic primary hcommute hdisjoint).symm.toMonoidHom
  let : Fintype cyclic := Fintype.ofFinite cyclic
  have hspan := algebraicCharacterSpan_inflation projection _ (abelian_character_delta_in_algebraic_span selected)
  convert hspan using 1
  funext element
  simp only [commutingProductDelta, Function.comp_apply,
    show projection element = ((commutingSubgroupProductEquiv cyclic primary hcommute hdisjoint).symm element).1
      from rfl]

theorem commutingProductDelta_regular_value {G : Type*} [Group G]
    (cyclic primary : Subgroup G)
    (hcommute : ∀ first : cyclic, ∀ second : primary, Commute (first : G) (second : G))
    (hdisjoint : Disjoint cyclic primary) (selected : cyclic)
    (prime : ℕ) [Fact (Nat.Prime prime)] (hprimary : IsPGroup prime primary)
    (element : (commutingSubgroupProduct cyclic primary hcommute).range)
    (hregular : Nat.Coprime prime (orderOf (element : G))) :
    commutingProductDelta cyclic primary hcommute hdisjoint selected element =
      if (element : G) = selected then (Nat.card cyclic : ℂ) else 0 := by
  let equivalence := commutingSubgroupProductEquiv cyclic primary hcommute hdisjoint
  let projection := (MonoidHom.snd cyclic primary).comp equivalence.symm.toMonoidHom
  have hregularLocal : Nat.Coprime prime (orderOf element) := by
    rw [← Subgroup.orderOf_coe]
    exact hregular
  have hsecond : (equivalence.symm element).2 = 1 :=
    hom_to_prime_group_eq_one_of_coprime_order prime hprimary projection element hregularLocal
  have helement : (element : G) = ((equivalence.symm element).1 : G) := by
    have hequal := commutingSubgroupProductEquiv_apply cyclic primary hcommute hdisjoint (equivalence.symm element)
    change (equivalence (equivalence.symm element) : G) = _ at hequal
    rw [equivalence.apply_symm_apply, hsecond, Subgroup.coe_one, mul_one] at hequal
    exact hequal
  have heq : (equivalence.symm element).1 = selected ↔ (element : G) = selected := by
    rw [helement]
    exact Subtype.ext_iff
  change (if (equivalence.symm element).1 = selected then (Nat.card cyclic : ℂ) else 0) = _
  simp only [heq]

theorem induced_regular_delta_value {G : Type*} [Group G] [Fintype G]
    (subgroup : Subgroup G) (selected : G) (hselected : selected ∈ subgroup) (constant : ℂ)
    (function : subgroup → ℂ)
    (hvalues : ∀ conjugator : G,
      ∀ hmember : conjugator⁻¹ * selected * conjugator ∈ subgroup,
      function ⟨conjugator⁻¹ * selected * conjugator, hmember⟩ =
        if conjugator⁻¹ * selected * conjugator = selected then constant else 0) :
    inducedFunction subgroup function selected =
      (Nat.card subgroup : ℂ)⁻¹ * (Nat.card (Subgroup.centralizer ({selected} : Set G)) : ℂ) * constant := by
  have hterm : ∀ conjugator : G,
      (if hmember : conjugator⁻¹ * selected * conjugator ∈ subgroup then
        function ⟨conjugator⁻¹ * selected * conjugator, hmember⟩ else 0) =
      if conjugator ∈ Subgroup.centralizer ({selected} : Set G) then constant else 0 := by
    intro conjugator
    have heq : conjugator⁻¹ * selected * conjugator = selected ↔
        conjugator ∈ Subgroup.centralizer ({selected} : Set G) := by
      rw [Subgroup.mem_centralizer_iff]
      constructor
      · intro hequal member hmember
        have hmemberEq : member = selected := Set.mem_singleton_iff.mp hmember
        rw [hmemberEq]
        have hequal' := congrArg (fun value => conjugator * value) hequal
        simpa only [← mul_assoc, mul_inv_cancel, one_mul] using hequal'
      · intro hcommutes
        have hcommute := hcommutes selected (Set.mem_singleton selected)
        calc
          conjugator⁻¹ * selected * conjugator = conjugator⁻¹ * (selected * conjugator) := mul_assoc _ _ _
          _ = conjugator⁻¹ * (conjugator * selected) := by rw [hcommute]
          _ = selected := by group
    by_cases hmember : conjugator⁻¹ * selected * conjugator ∈ subgroup
    · rw [dite_eq_left hmember, hvalues conjugator hmember, heq]
    · have hnot : conjugator ∉ Subgroup.centralizer ({selected} : Set G) := by
        intro hcentral
        apply hmember
        rw [heq.mpr hcentral]
        exact hselected
      rw [dite_eq_right hmember, ite_eq_right hnot]
  unfold inducedFunction
  simp_rw [hterm]
  have hsum := subgroup_conditional_sum (Subgroup.centralizer ({selected} : Set G))
    (fun _member => constant)
  simp only [dite_eq_ite, Finset.sum_const, Finset.card_univ, nsmul_eq_mul,
    ← Nat.card_eq_fintype_card] at hsum
  rw [hsum]
  ring

end CFSG.TwoRankLowerBound.Helpers
