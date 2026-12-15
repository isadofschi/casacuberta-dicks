/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/CharacterSubsetProjection.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.BrauerInduction
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.CoefficientBlocks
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

public section

open scoped BigOperators Classical

namespace CFSG.TwoRankLowerBound.Helpers

@[expose] noncomputable def characterSubsetProjection {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (support : Finset basis.index) :
    (G → ℂ) →ₗ[ℂ] (G → ℂ) where
  toFun := fun function => ∑ label ∈ support,
    characterPairing function (basis.representation label).character •
      (basis.representation label).character
  map_add' := by
    intro left right
    have hadd := (characterBasisComplexCoordinates basis).map_add left right
    funext element
    simp only [Pi.add_apply, Finset.sum_apply, Pi.smul_apply, smul_eq_mul,
      ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro label _
    have hcoordinate := congrFun hadd label
    change characterPairing (left + right) (basis.representation label).character =
      characterPairing left (basis.representation label).character +
        characterPairing right (basis.representation label).character at hcoordinate
    rw [hcoordinate, add_mul]
  map_smul' := by
    intro scalar function
    have hsmul := (characterBasisComplexCoordinates basis).map_smul scalar function
    funext element
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro label _
    have hcoordinate := congrFun hsmul label
    change characterPairing (scalar • function) (basis.representation label).character =
      scalar * characterPairing function (basis.representation label).character at hcoordinate
    rw [hcoordinate, mul_assoc]

theorem characterSubsetProjection_mem {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (support : Finset basis.index) (function : G → ℂ) :
    characterSubsetProjection basis support function ∈ coefficientCharacterSpace basis support := by
  apply Submodule.sum_mem
  intro label hmember
  exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨label, hmember, rfl⟩)

theorem characterSubsetProjection_character {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (support : Finset basis.index)
    (label : basis.index) (hmember : label ∈ support) :
    characterSubsetProjection basis support (basis.representation label).character =
      (basis.representation label).character := by
  change (∑ member ∈ support,
    characterPairing (basis.representation label).character (basis.representation member).character •
      (basis.representation member).character) = _
  rw [Finset.sum_eq_single label]
  · rw [characterPairing_irreducible _ _ (basis.irreducible label) (basis.irreducible label),
      ite_eq_left rfl, one_smul]
  · intro member _ hne
    rw [characterPairing_irreducible _ _ (basis.irreducible label) (basis.irreducible member),
      ite_eq_right (fun hequal => hne (basis.distinct hequal).symm), zero_smul]
  · exact fun hnot => (hnot hmember).elim

theorem characterSubsetProjection_identity {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (support : Finset basis.index)
    (function : G → ℂ) (hfunction : function ∈ coefficientCharacterSpace basis support) :
    characterSubsetProjection basis support function = function := by
  induction hfunction using Submodule.span_induction with
  | mem generator hmember =>
    obtain ⟨label, hlabel, rfl⟩ := hmember
    exact characterSubsetProjection_character basis support label hlabel
  | zero => exact (characterSubsetProjection basis support).map_zero
  | add left right _ _ hleft hright =>
    rw [map_add, hleft, hright]
  | smul scalar function _ hequal =>
    rw [map_smul, hequal]

@[expose] noncomputable def characterSubsetColumnKernel {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (support : Finset basis.index)
    (left right : G) : ℂ :=
  ∑ label ∈ support,
    (basis.representation label).character left * (basis.representation label).character right⁻¹

theorem characterSubsetProjection_kernel {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (support : Finset basis.index)
    (function : G → ℂ) (element : G) :
    characterSubsetProjection basis support function element =
      (Nat.card G : ℂ)⁻¹ * ∑ member,
        function member * characterSubsetColumnKernel basis support element member := by
  simp only [characterSubsetProjection, LinearMap.coe_mk, AddHom.coe_mk,
    Finset.sum_apply, Pi.smul_apply, smul_eq_mul, characterPairing,
    characterSubsetColumnKernel, Finset.mul_sum, Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro member _
  apply Finset.sum_congr rfl
  intro label _
  ring

@[expose] noncomputable def characterFunctionMask {G : Type*} (domain : Set G) (function : G → ℂ) : G → ℂ :=
  fun element => if element ∈ domain then function element else 0

theorem characterSubsetProjection_mask_commute {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (support : Finset basis.index) (domain : Set G)
    (hkernel : ∀ left right : G, ¬ (left ∈ domain ↔ right ∈ domain) →
      characterSubsetColumnKernel basis support left right = 0) (function : G → ℂ) :
    characterSubsetProjection basis support (characterFunctionMask domain function) =
      characterFunctionMask domain (characterSubsetProjection basis support function) := by
  funext element
  rw [characterSubsetProjection_kernel]
  by_cases helement : element ∈ domain
  · rw [characterFunctionMask, ite_eq_left helement, characterSubsetProjection_kernel]
    congr 1
    apply Finset.sum_congr rfl
    intro member _
    by_cases hmember : member ∈ domain
    · rw [characterFunctionMask, ite_eq_left hmember]
    · rw [characterFunctionMask, ite_eq_right hmember,
        hkernel element member (fun hequal => hmember (hequal.mp helement))]
      simp only [mul_zero]
  · rw [characterFunctionMask, ite_eq_right helement]
    apply mul_eq_zero_of_right
    apply Finset.sum_eq_zero
    intro member _
    by_cases hmember : member ∈ domain
    · rw [hkernel element member (fun hequal => helement (hequal.mpr hmember)), mul_zero]
    · rw [characterFunctionMask, ite_eq_right hmember, zero_mul]

theorem coefficientCharacterSpace_mask_mem {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (support : Finset basis.index) (domain : Set G)
    (hkernel : ∀ left right : G, ¬ (left ∈ domain ↔ right ∈ domain) →
      characterSubsetColumnKernel basis support left right = 0)
    (function : G → ℂ) (hfunction : function ∈ coefficientCharacterSpace basis support) :
    characterFunctionMask domain function ∈ coefficientCharacterSpace basis support := by
  rw [← characterSubsetProjection_identity basis support function hfunction,
    ← characterSubsetProjection_mask_commute basis support domain hkernel]
  exact characterSubsetProjection_mem basis support _

end CFSG.TwoRankLowerBound.Helpers
