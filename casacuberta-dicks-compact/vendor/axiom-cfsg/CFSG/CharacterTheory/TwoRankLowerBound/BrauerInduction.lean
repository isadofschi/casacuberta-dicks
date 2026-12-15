/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/BrauerInduction.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.AlgebraicIntegerResidue
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.ElementaryInductionLattice
public import CFSG.CharacterTheory.TwoRankLowerBound.ExtendedBrauerSpanning
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.CharacterTheory.TwoRankLowerBound.IntegralLatticeDescent
public import CFSG.CharacterTheory.TwoRankLowerBound.ProductCharacterReconstruction
public import CFSG.CharacterTheory.TwoRankLowerBound.VirtualCharacters
public import CFSG.CharacterTheory.TwoRankLowerBound.VirtualPairingIntegral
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

@[expose] noncomputable def characterBasisIntegerExpansion {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) : (basis.index → ℤ) →ₗ[ℤ] (G → ℂ) where
  toFun := fun coefficient element => ∑ label, (coefficient label : ℂ) * (basis.representation label).character element
  map_add' := by
    intro left right
    funext element
    simp only [Pi.add_apply, Int.cast_add, add_mul, Finset.sum_add_distrib]
  map_smul' := by
    intro scalar coefficient
    funext element
    simp only [Pi.smul_apply, smul_eq_mul, zsmul_eq_mul, Int.cast_mul, RingHom.id_apply, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro label _
    ring

theorem characterBasisIntegerExpansion_virtual {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (coefficient : basis.index → ℤ) :
    characterBasisIntegerExpansion basis coefficient ∈ virtualCharacters G := by
  have hequal : characterBasisIntegerExpansion basis coefficient =
      ∑ label, coefficient label • (basis.representation label).character := by
    funext element
    change (∑ label, (coefficient label : ℂ) * (basis.representation label).character element) = _
    rw [Finset.sum_apply]
    apply Finset.sum_congr rfl
    intro label _
    change (coefficient label : ℂ) * (basis.representation label).character element =
      coefficient label • (basis.representation label).character element
    rw [zsmul_eq_mul]
  rw [hequal]
  apply Submodule.sum_mem
  intro label _
  exact Submodule.smul_mem _ _ (character_mem_virtualCharacters _)

theorem virtualCharacter_basis_integer_expansion {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (function : G → ℂ)
    (hvirtual : function ∈ virtualCharacters G) :
    ∃ coefficient : basis.index → ℤ, characterBasisIntegerExpansion basis coefficient = function ∧
      ∀ label, characterPairing function (basis.representation label).character = coefficient label := by
  choose coefficient hcoefficient using (fun label => characterPairing_virtual_irreducible_integer
    function hvirtual (basis.representation label) (basis.irreducible label))
  refine ⟨coefficient, ?_, hcoefficient⟩
  funext element
  have hequal := finiteIrreducibleCharacterBasis_reconstruction basis function
    (virtualCharacter_conjugation_invariant function hvirtual) element
  simp only [hcoefficient] at hequal
  exact hequal.symm

@[expose] noncomputable def characterBasisComplexCoordinates {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) : (G → ℂ) →ₗ[ℂ] (basis.index → ℂ) where
  toFun := fun function label => characterPairing function (basis.representation label).character
  map_add' := by
    intro left right
    funext label
    simp only [characterPairing, Pi.add_apply, add_mul, Finset.sum_add_distrib, mul_add]
  map_smul' := by
    intro scalar function
    funext label
    simp only [characterPairing, Pi.smul_apply, smul_eq_mul, RingHom.id_apply, mul_assoc]
    rw [← Finset.mul_sum]
    ring

theorem characterBasisComplexCoordinates_integer_expansion {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (coefficient : basis.index → ℤ) :
    characterBasisComplexCoordinates basis (characterBasisIntegerExpansion basis coefficient) =
      fun label => (coefficient label : ℂ) := by
  funext label
  exact characterPairing_distinct_expansion_coefficient basis.representation basis.irreducible basis.distinct
    (fun label => (coefficient label : ℂ)) label

theorem elementary_coordinates_algebraic_span {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (function : G → ℂ)
    (hspan : function ∈ extendedElementaryInductionSpan G) :
    characterBasisComplexCoordinates basis function ∈ Submodule.span ComplexAlgebraicIntegers
      {values : basis.index → ℂ | ∃ integerValues :
        (elementaryInductionLattice G).comap (characterBasisIntegerExpansion basis),
        values = fun coordinate => ((integerValues : basis.index → ℤ) coordinate : ℂ)} := by
  induction hspan using Submodule.span_induction with
  | mem generator hmember =>
    obtain ⟨coefficient, hexpansion, hcoefficient⟩ := virtualCharacter_basis_integer_expansion basis generator
      (elementaryInductionLattice_le_virtual hmember)
    apply Submodule.subset_span
    refine ⟨⟨coefficient, ?_⟩, ?_⟩
    · change characterBasisIntegerExpansion basis coefficient ∈ elementaryInductionLattice G
      rw [hexpansion]
      exact hmember
    · funext coordinate
      exact hcoefficient coordinate
  | zero => simpa only [map_zero] using Submodule.zero_mem _
  | add left right _ _ hleft hright =>
    rw [map_add]
    exact Submodule.add_mem _ hleft hright
  | smul scalar function _ hmember =>
    rw [show characterBasisComplexCoordinates basis (scalar • function) =
      scalar • characterBasisComplexCoordinates basis function from
        ((characterBasisComplexCoordinates basis).restrictScalars ComplexAlgebraicIntegers).map_smul _ _]
    exact Submodule.smul_mem _ scalar hmember

theorem elementaryInductionLattice_eq_virtual {G : Type*} [Group G] [Fintype G] :
    elementaryInductionLattice G = virtualCharacters G := by
  obtain ⟨basis⟩ := finiteIrreducibleCharacterBasis_exists (G := G)
  let lattice := (elementaryInductionLattice G).comap (characterBasisIntegerExpansion basis)
  have htop : lattice = ⊤ := by
    apply integer_lattice_eq_top_of_algebraic_span lattice
    intro coefficient
    have hvirtual := characterBasisIntegerExpansion_virtual basis coefficient
    have hspan : characterBasisIntegerExpansion basis coefficient ∈ extendedElementaryInductionSpan G := by
      rw [extendedElementaryInductionSpan_eq_characterSpan]
      exact Submodule.subset_span hvirtual
    have hcoordinates := elementary_coordinates_algebraic_span basis _ hspan
    rw [characterBasisComplexCoordinates_integer_expansion] at hcoordinates
    exact hcoordinates
  apply le_antisymm elementaryInductionLattice_le_virtual
  intro function hvirtual
  obtain ⟨coefficient, hexpansion, _⟩ := virtualCharacter_basis_integer_expansion basis function hvirtual
  have hmember : coefficient ∈ lattice := by rw [htop]; trivial
  change characterBasisIntegerExpansion basis coefficient ∈ elementaryInductionLattice G at hmember
  rw [hexpansion] at hmember
  exact hmember

end CFSG.TwoRankLowerBound.Helpers
