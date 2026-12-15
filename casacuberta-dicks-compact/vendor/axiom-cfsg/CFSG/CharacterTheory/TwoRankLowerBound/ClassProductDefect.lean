/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/ClassProductDefect.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.CharacterTheory.TwoRankLowerBound.CentralCharacterHom
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralClassCoordinates
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterIdempotents
public import CFSG.CharacterTheory.TwoRankLowerBound.ClassDefectRelations
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.CharacterTheory.TwoRankLowerBound.LocalizedAlgebraicIntegers
public import CFSG.CharacterTheory.TwoRankLowerBound.SubgroupCoefficientProjection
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

theorem conjugacyClass_mk_conjugation {group : Type*} [Group group]
    (element conjugator : group) :
    ConjClasses.mk (conjugator * element * conjugator⁻¹) = ConjClasses.mk element :=
  ConjClasses.mk_eq_mk_iff_isConj.mpr (isConj_iff.mpr ⟨conjugator⁻¹, by group⟩)

abbrev classProductFiber {group : Type*} [Group group]
    (left right : ConjClasses group) (product : group) :=
  {element : group // ConjClasses.mk element = left ∧ ConjClasses.mk (element⁻¹ * product) = right}

@[expose] noncomputable def classProductCoefficient {group : Type*} [Group group] [Finite group]
    (left right : ConjClasses group) (product : group) : ℕ :=
  Nat.card (classProductFiber left right product)

theorem conjugacyClassSum_mul_coeff {ring group : Type*}
    [CommRing ring] [Group group] [Fintype group]
    (left right : ConjClasses group) (product : group) :
    (conjugacyClassSum (ring := ring) left * conjugacyClassSum right).coeff product =
      (classProductCoefficient left right product : ring) := by
  rw [groupAlgebra_coeff_mul_fintype]
  simp only [conjugacyClassSum_coeff]
  have hproduct : ∀ element : group,
      (if ConjClasses.mk element = left then (1 : ring) else 0) *
        (if ConjClasses.mk (element⁻¹ * product) = right then 1 else 0) =
      if ConjClasses.mk element = left ∧ ConjClasses.mk (element⁻¹ * product) = right then 1 else 0 := by
    intro element
    split_ifs <;> simp_all
  simp only [hproduct, Finset.sum_boole]
  change _ = (Nat.card (classProductFiber left right product) : ring)
  rw [Nat.card_eq_fintype_card]
  congr 1
  exact (Fintype.card_subtype _).symm

theorem classProductCoefficient_conjugation {group : Type*} [Group group] [Fintype group]
    (left right : ConjClasses group) (product conjugator : group) :
    classProductCoefficient left right (conjugator * product * conjugator⁻¹) =
      classProductCoefficient left right product := by
  let value : centralCoefficientSubring (G := group) (⊤ : Subring ℂ) :=
    centralConjugacyClassSum ⊤ left * centralConjugacyClassSum ⊤ right
  have hequal := central_groupAlgebra_coeff_conjugation value.val
    (centralCoefficientSubring_commutes ⊤ value) product conjugator
  change (conjugacyClassSum (ring := ℂ) left * conjugacyClassSum right).coeff
      (conjugator * product * conjugator⁻¹) =
    (conjugacyClassSum left * conjugacyClassSum right).coeff product at hequal
  rw [conjugacyClassSum_mul_coeff, conjugacyClassSum_mul_coeff] at hequal
  exact Nat.cast_injective hequal

theorem classProductCoefficient_eq_of_class {group : Type*} [Group group] [Fintype group]
    (left right : ConjClasses group) {first second : group}
    (hclass : ConjClasses.mk first = ConjClasses.mk second) :
    classProductCoefficient left right first = classProductCoefficient left right second := by
  obtain ⟨conjugator, hequal⟩ := isConj_iff.mp (ConjClasses.mk_eq_mk_iff_isConj.mp hclass)
  rw [← hequal, classProductCoefficient_conjugation]

@[expose, instance_reducible] noncomputable def classProductFiberAction {group : Type*} [Group group]
    (primary : Subgroup group) (left right : ConjClasses group) (product : group)
    (hcentralizes : primary ≤ Subgroup.centralizer ({product} : Set group)) :
    MulAction primary (classProductFiber left right product) where
  smul conjugator point := ⟨conjugator.val * point.val * conjugator.val⁻¹, by
    constructor
    · rw [conjugacyClass_mk_conjugation, point.property.1]
    · have hfixed : (MulAut.conj conjugator.val) product = product := by
        have hcommute := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hcentralizes conjugator.property)
        change conjugator.val * product * conjugator.val⁻¹ = product
        rw [hcommute]
        group
      have hequal : (conjugator.val * point.val * conjugator.val⁻¹)⁻¹ * product =
          conjugator.val * (point.val⁻¹ * product) * conjugator.val⁻¹ := by
        change ((MulAut.conj conjugator.val) point.val)⁻¹ * product =
          (MulAut.conj conjugator.val) (point.val⁻¹ * product)
        rw [map_mul, map_inv, hfixed]
      rw [hequal, conjugacyClass_mk_conjugation, point.property.2]⟩
  one_smul point := Subtype.ext (by change 1 * point.val * 1⁻¹ = point.val; group)
  mul_smul first second point := Subtype.ext (by
    change (first.val * second.val) * point.val * (first.val * second.val)⁻¹ =
      first.val * (second.val * point.val * second.val⁻¹) * first.val⁻¹
    group)

theorem p_subgroup_classProduct_fixed_pair {group : Type*} [Group group] [Finite group]
    (prime : ℕ) [Fact prime.Prime] (primary : Subgroup group) (hprimary : IsPGroup prime primary)
    (left right : ConjClasses group) (product : group)
    (hcentralizes : primary ≤ Subgroup.centralizer ({product} : Set group))
    (hcoefficient : ¬prime ∣ classProductCoefficient left right product) :
    ∃ first second : group, ConjClasses.mk first = left ∧ ConjClasses.mk second = right ∧
      first * second = product ∧
      primary ≤ Subgroup.centralizer ({first} : Set group) ∧
      primary ≤ Subgroup.centralizer ({second} : Set group) := by
  let : MulAction primary (classProductFiber left right product) :=
    classProductFiberAction primary left right product hcentralizes
  obtain ⟨point, hfixed⟩ := hprimary.nonempty_fixed_point_of_prime_not_dvd_card
    (classProductFiber left right product) hcoefficient
  have hfirst : primary ≤ Subgroup.centralizer ({point.val} : Set group) := by
    intro member hmember
    have hequal := congrArg Subtype.val (MulAction.mem_fixedPoints.mp hfixed (⟨member, hmember⟩ : primary))
    change member * point.val * member⁻¹ = point.val at hequal
    apply CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr
    calc
      member * point.val = (member * point.val * member⁻¹) * member := by group
      _ = point.val * member := by rw [hequal]
  refine ⟨point.val, point.val⁻¹ * product, point.property.1, point.property.2,
    by group, hfirst, ?_⟩
  intro member hmember
  apply CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr
  have hleft : Commute member point.val := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hfirst hmember)
  have hright : Commute member product := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hcentralizes hmember)
  exact hleft.inv_right.mul_right hright

theorem classProduct_defect_containment {group : Type*} [Group group] [Fintype group]
    (prime : ℕ) [Fact prime.Prime] (left right result : ConjClasses group) (product : group)
    (hproduct : ConjClasses.mk product = result)
    (hcoefficient : ¬prime ∣ classProductCoefficient left right product)
    {resultDefect leftDefect rightDefect : Subgroup group}
    (hresult : classDefect prime result resultDefect)
    (hleft : classDefect prime left leftDefect) (hright : classDefect prime right rightDefect) :
    subgroupSubconjugate resultDefect leftDefect ∧ subgroupSubconjugate resultDefect rightDefect := by
  obtain ⟨representative, hrepresentative, sylow, rfl⟩ := hresult
  have hcoefficient' : ¬prime ∣ classProductCoefficient left right representative := by
    rwa [classProductCoefficient_eq_of_class left right (hrepresentative.trans hproduct.symm)]
  obtain ⟨first, second, hfirst, hsecond, _, hcentralizesFirst, hcentralizesSecond⟩ :=
    p_subgroup_classProduct_fixed_pair prime _ (sylow.isPGroup.map _) left right representative
      (sylow_image_le _ sylow) hcoefficient'
  exact ⟨p_subgroup_subconjugate_classDefect prime _ (sylow.isPGroup.map _) first
      hcentralizesFirst hfirst hleft,
    p_subgroup_subconjugate_classDefect prime _ (sylow.isPGroup.map _) second
      hcentralizesSecond hsecond hright⟩

end CFSG.TwoRankLowerBound.Helpers
