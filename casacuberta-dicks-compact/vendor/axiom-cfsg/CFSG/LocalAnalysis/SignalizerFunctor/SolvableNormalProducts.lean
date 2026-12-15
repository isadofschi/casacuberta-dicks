/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/SignalizerFunctor/SolvableNormalProducts.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.SignalizerFunctor.HallExistence
public import CFSG.LocalAnalysis.SignalizerFunctor.HallTransport
public import CFSG.LocalAnalysis.SignalizerFunctor.NormalProduct
public import CFSG.Mathlib.GroupTheory.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import Mathlib
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.Tactic.Echelon.Zsqrtd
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
public import Mathlib.Topology.Sheaves.Init
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

universe groupUniverse

namespace CFSG.SignalizerFunctor.Helpers

variable {GroupType : Type groupUniverse} [Group GroupType]

def normalProductQuotientHom (normal other : Subgroup GroupType)
    (normalizes : other ≤ Subgroup.normalizer (normal : Set GroupType)) :
    let combined := normal ⊔ other
    let _normal : (normal.subgroupOf combined).Normal :=
      (Subgroup.normal_subgroupOf_iff_le_normalizer le_sup_left).mpr
        (sup_le Subgroup.le_normalizer normalizes)
    other →* combined ⧸ normal.subgroupOf combined := by
  let combined := normal ⊔ other
  let _normal : (normal.subgroupOf combined).Normal :=
    (Subgroup.normal_subgroupOf_iff_le_normalizer le_sup_left).mpr
      (sup_le Subgroup.le_normalizer normalizes)
  exact (QuotientGroup.mk' (normal.subgroupOf combined)).comp
    (Subgroup.inclusion (le_sup_right : other ≤ combined))

theorem normal_product_quotient_hom_surjective (normal other : Subgroup GroupType)
    (normalizes : other ≤ Subgroup.normalizer (normal : Set GroupType)) :
    let combined := normal ⊔ other
    let _normal : (normal.subgroupOf combined).Normal :=
      (Subgroup.normal_subgroupOf_iff_le_normalizer le_sup_left).mpr
        (sup_le Subgroup.le_normalizer normalizes)
    Function.Surjective (normalProductQuotientHom normal other normalizes) := by
  let combined := normal ⊔ other
  let _normal : (normal.subgroupOf combined).Normal :=
    (Subgroup.normal_subgroupOf_iff_le_normalizer le_sup_left).mpr
      (sup_le Subgroup.le_normalizer normalizes)
  change Function.Surjective (normalProductQuotientHom normal other normalizes)
  intro quotientElement
  obtain ⟨element, rfl⟩ := QuotientGroup.mk'_surjective (normal.subgroupOf combined) quotientElement
  obtain ⟨normalElement, normal_member, otherElement, other_member, equality⟩ :=
    (mem_sup_of_normalizing normal other normalizes element.val).mp element.property
  refine ⟨⟨otherElement, other_member⟩, ?_⟩
  let projection := QuotientGroup.mk' (normal.subgroupOf combined)
  have internal_equal : (⟨normalElement, Subgroup.mem_sup_left normal_member⟩ : combined) *
      ⟨otherElement, Subgroup.mem_sup_right other_member⟩ = element := Subtype.ext equality
  have normal_trivial : projection (⟨normalElement, Subgroup.mem_sup_left normal_member⟩ : combined) = 1 :=
    (QuotientGroup.eq_one_iff _).mpr normal_member
  change projection (⟨otherElement, Subgroup.mem_sup_right other_member⟩ : combined) = projection element
  rw [← internal_equal, map_mul, normal_trivial, one_mul]

theorem prime_supported_sup_of_normalizing (primes : Set ℕ) (normal other : Subgroup GroupType)
    (normalizes : other ≤ Subgroup.normalizer (normal : Set GroupType))
    (normal_supported : primeSupported primes (Nat.card normal))
    (other_supported : primeSupported primes (Nat.card other)) :
    primeSupported primes (Nat.card (normal ⊔ other : Subgroup GroupType)) := by
  let combined := normal ⊔ other
  let _normal : (normal.subgroupOf combined).Normal :=
    (Subgroup.normal_subgroupOf_iff_le_normalizer le_sup_left).mpr
      (sup_le Subgroup.le_normalizer normalizes)
  have quotient_supported : primeSupported primes (Nat.card (combined ⧸ normal.subgroupOf combined)) :=
    prime_supported_of_dvd primes other_supported (CFSG.card_dvd_of_surjective
      (normalProductQuotientHom normal other normalizes)
      (normal_product_quotient_hom_surjective normal other normalizes))
  have internal_supported : primeSupported primes (Nat.card (normal.subgroupOf combined)) := by
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe (le_sup_left : normal ≤ combined)).toEquiv]
    exact normal_supported
  have card_formula := (normal.subgroupOf combined).card_mul_index
  rw [Subgroup.index_eq_card] at card_formula
  rw [← card_formula]
  exact prime_supported_mul primes internal_supported quotient_supported

theorem solvable_sup_of_normalizing (normal other : Subgroup GroupType)
    (normalizes : other ≤ Subgroup.normalizer (normal : Set GroupType))
    (normal_solvable : Group.IsSolvable normal) (other_solvable : Group.IsSolvable other) :
    Group.IsSolvable (normal ⊔ other : Subgroup GroupType) := by
  let := normal_solvable
  let := other_solvable
  let combined := normal ⊔ other
  let _normal : (normal.subgroupOf combined).Normal :=
    (Subgroup.normal_subgroupOf_iff_le_normalizer le_sup_left).mpr
      (sup_le Subgroup.le_normalizer normalizes)
  let _quotientSolvable : Group.IsSolvable (combined ⧸ normal.subgroupOf combined) :=
    Group.isSolvable_of_surjective (normal_product_quotient_hom_surjective normal other normalizes)
  let inclusion := Subgroup.inclusion (le_sup_left : normal ≤ combined)
  let projection := QuotientGroup.mk' (normal.subgroupOf combined)
  apply Group.isSolvable_of_ker_le_range inclusion projection
  rw [QuotientGroup.ker_mk']
  intro element member
  exact ⟨⟨element.val, member⟩, rfl⟩

end CFSG.SignalizerFunctor.Helpers
