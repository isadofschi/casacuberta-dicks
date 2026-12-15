/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/PTypeChiefCoreFamilyCoherent.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.CoreDetectingNormalInducedFamily
public import CFSG.FeitThompson.Definitions.DadeData
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.KernelFilteredIrreducibleCharacters
public import CFSG.FeitThompson.Definitions.LocalTypesIIThroughV
public import CFSG.FeitThompson.Definitions.NormalInducedCharacterFamily
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawFittingSubgroupConstruction
public import CFSG.FeitThompson.Definitions.TheWitnessedPConfiguration
public import CFSG.FeitThompson.Definitions.WeightedSubcoherenceBlockData
public import CFSG.FeitThompson.Foundations.CoprimeActionFittingFaithful
public import CFSG.FeitThompson.Foundations.MinimalNormalSolvableElemAbelian
public import CFSG.FeitThompson.Foundations.QuotientActsOnAbelianNormal
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationFittingBound
public import CFSG.FeitThompson.Local.CoprimeActionNonnilpotentFixedSection
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.NormalComplementDerivedIntersection
public import CFSG.FeitThompson.Local.TypeIIHallCoreElementaryAbelian
public import CFSG.FeitThompson.OddOrder.AbelianIrreducibleEnvelopingField
public import CFSG.FeitThompson.OddOrder.ChiefFactorFaithfulLinearImage
public import CFSG.FeitThompson.OddOrder.ChiefFactorFixedLineDimension
public import CFSG.FeitThompson.OddOrder.ChiefFactorIrreducibleComplementModule
public import CFSG.FeitThompson.OddOrder.IrreducibleFieldImageNormOne
public import CFSG.FeitThompson.OddOrder.PConfigChiefFactorLinearModel
public import CFSG.FeitThompson.OddOrder.PConfigCoprimeFrobeniusAction
public import CFSG.FeitThompson.OddOrder.PTypeClausesIndependentOfComplement
public import CFSG.FeitThompson.OddOrder.PrimeDimAbelianImageTwoModels
public import CFSG.FeitThompson.OddOrder.ScalarLinesCoordinateEmbedding
public import CFSG.FeitThompson.Representations.ChiefActionKernelNormalQuotientLayers
public import CFSG.FeitThompson.Representations.ClassFunctionInductionTransitivity
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
public import CFSG.FeitThompson.Representations.CoreDetectingFamilyAntirealBlocks
public import CFSG.FeitThompson.Representations.DadeMapPreservesGenChars
public import CFSG.FeitThompson.Representations.DadeMapWellDefinedLinear
public import CFSG.FeitThompson.Representations.FieldActionDetectingFamilyCoherence
public import CFSG.FeitThompson.Representations.FixedFreeKernelMovingCharacterPair
public import CFSG.FeitThompson.Representations.FrobeniusAbelianKernelInducedCharacters
public import CFSG.FeitThompson.Representations.FrobeniusKernelInductionIrreducible
public import CFSG.FeitThompson.Representations.InducedCharacterTraceFormula
public import CFSG.FeitThompson.Representations.InvariantDetectingCharsQuotientDegree
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
public import CFSG.FeitThompson.Representations.NormalKernelLayerWeightedDegreeSum
public import CFSG.FeitThompson.Representations.NormalSubgroupInduction
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.OrientedSeparationFullCoreDadeSupports
public import CFSG.FeitThompson.Representations.PTypeChiefCoreFamilyCoherentSupport
public import CFSG.FeitThompson.Representations.PrimeTILocalBridgeSupportNorm
public import CFSG.FeitThompson.Representations.ScalarAxisWeightsMinimumDegree
public import CFSG.FeitThompson.Representations.ScalarAxisWeightsMinimumDegreeCount
public import CFSG.FeitThompson.Representations.ScalarAxisWeightsMinimumDegreeSupport
public import CFSG.FeitThompson.Representations.ScalarCoordinateDegreeDivisibility
public import CFSG.FeitThompson.Representations.ScalarCoreDetectingFamilyCoherent
public import CFSG.FeitThompson.Representations.ScalarCoreDetectingFamilyCoherentAxis
public import CFSG.FeitThompson.Representations.ScalarCoreDetectingFamilyCoherentLines
public import CFSG.FeitThompson.Representations.ScalarCoreDetectingFamilyCoherentScalar
public import CFSG.FeitThompson.Representations.ScalarEqualityPermutationTest
public import CFSG.FeitThompson.Representations.TwoCoordinateWeightKernelIntersections
public import CFSG.FeitThompson.Representations.TwoDegreesRemainingIrreducibleCount
public import CFSG.FeitThompson.Representations.TypeIAlternativesFrobeniusDadeCoherence
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Category.FGModuleCat.Abelian
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.DirectSum.Module
public import Mathlib.Algebra.EuclideanDomain.Int
public import Mathlib.Algebra.Field.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.Pi
public import Mathlib.Algebra.Module.Torsion.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Order.Algebra
public import Mathlib.Algebra.Order.Antidiag.Prod
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Nat
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.FieldDivision
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Torsor.Defs
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.Normed.Ring.Lemmas
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Real.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.CategoryTheory.Functor.Functorial
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.Int.Notation
public import Mathlib.Data.Int.Order.Units
public import Mathlib.Data.Matrix.Mul
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Prime.Int
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Finite.Range
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.Minpoly.Finite
public import Mathlib.FieldTheory.PrimeField
public import Mathlib.FieldTheory.Separable
public import Mathlib.FieldTheory.SplittingField.Construction
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Abelianization.Finite
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Pi
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.ExteriorPower.Basis
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FixedSubmodule
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Minpoly
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.Unique
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.Logic.Equiv.Fintype
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.ArithmeticFunction.Misc
public import Mathlib.NumberTheory.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LegendreSymbol.AddCharacter
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms
public import Mathlib.Order.Bounds.Defs
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Interval.Set.Nat
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Coprime.Lemmas
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Flat.Equalizer
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.IntegralDomain
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs
public import Mathlib.RingTheory.MvPolynomial.Symmetric.NewtonIdentities
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.Monotonicity.Lemmas
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.GCD
public import Mathlib.Tactic.NormNum.Ineq
public import Mathlib.Tactic.NormNum.Irrational
public import Mathlib.Tactic.NormNum.IsCoprime
public import Mathlib.Tactic.NormNum.IsSquare
public import Mathlib.Tactic.NormNum.LegendreSymbol
public import Mathlib.Tactic.NormNum.ModEq
public import Mathlib.Tactic.NormNum.NatFib
public import Mathlib.Tactic.NormNum.NatLog
public import Mathlib.Tactic.NormNum.NatSqrt
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Ordinal
public import Mathlib.Tactic.NormNum.Parity
public import Mathlib.Tactic.NormNum.Pow
public import Mathlib.Tactic.NormNum.Prime
public import Mathlib.Tactic.NormNum.RealSqrt
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.Positivity.Basic
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import Std.Tactic.BVDecide.Normalize.Prop

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

namespace PtypeCoreCoherence

open _root_.Subgroup

attribute [-instance] instAddCommGroupOfIsSimpleAddGroupOfIsNilpotent

variable {G : Type*} [Group G]

private theorem subgroupOf_map_subtype (M : Subgroup G) (X : Subgroup ↥M) :
    (X.map M.subtype).subgroupOf M = X :=
  Subgroup.comap_map_eq_self_of_injective M.subtype_injective X

structure IsPtypeCoreConfig [Finite G] (M U W₁ W₂ : Subgroup G) (H0 : Subgroup ↥M) [H0.Normal]
    (A : Set ↥M) (A0 : Set G) (T : G → Subgroup G) : Prop where
  simple : IsSimpleGroup G
  not_isMulCommutative : ¬ IsMulCommutative G
  odd_card : Odd (Nat.card G)
  solvable_proper : ∀ K : Subgroup G, K ≠ ⊤ → Group.IsSolvable ↥K
  isCoatom : IsCoatom M
  isType : IsTypeII M ∨ IsTypeIII M ∨ IsTypeIV M
  isWitnessedPConfiguration : IsWitnessedPConfiguration M U W₁ W₂
  isChiefFactor : IsChiefFactor (hallCore ↥M) H0
  centralizer_le_H0 :
    hallCore ↥M ⊓ Subgroup.centralizer ((U.subgroupOf M : Subgroup ↥M) : Set ↥M) ≤ H0
  A_subset : A ⊆ ((commutator ↥M : Subgroup ↥M) : Set ↥M) \ {1}
  A_conj : ∀ t : ↥M, (fun a => t⁻¹ * a * t) '' A = A
  centralizer_subset_A : ∀ y ∈ hallCore ↥M, y ≠ 1 →
    ((commutator ↥M ⊓ Subgroup.centralizer {y} : Subgroup ↥M) : Set ↥M) \ {1} ⊆ A
  A0_eq : A0 = (fun x : ↥M => (x : G)) '' bridgeSupport A (W₁.subgroupOf M) (W₂.subgroupOf M)
  isDadeData : IsDadeData M A0 T

noncomputable def coreDetectFam (M : Subgroup G) [Fintype ↥M] (U : Subgroup G)
    (H0 : Subgroup ↥M) [H0.Normal] : Set (↥M → ℂ) :=
  indFam (commutator ↥M)
    (irrKer ℂ ((hallCore ↥M).subgroupOf (commutator ↥M))
      ((H0 ⊔ ⁅chiefActionKer (hallCore ↥M) H0 (U.subgroupOf M),
          chiefActionKer (hallCore ↥M) H0 (U.subgroupOf M)⁆).subgroupOf (commutator ↥M)))

theorem coreDetectFam_eq_indFam (M : Subgroup G) [Fintype ↥M] (U : Subgroup G)
    (H0 : Subgroup ↥M) [H0.Normal] :
    coreDetectFam M U H0 = indFam (commutator ↥M)
      (irrKer ℂ ((hallCore ↥M).subgroupOf (commutator ↥M))
        ((H0 ⊔ ⁅chiefActionKer (hallCore ↥M) H0 (U.subgroupOf M),
            chiefActionKer (hallCore ↥M) H0 (U.subgroupOf M)⁆).subgroupOf
          (commutator ↥M))) := (rfl)

theorem mem_coreDetectFam {M : Subgroup G} [Fintype ↥M] {U : Subgroup G} {H0 : Subgroup ↥M}
    [H0.Normal] {f : ↥M → ℂ} :
    f ∈ coreDetectFam M U H0 ↔
      ∃ θ ∈ irrKer ℂ ((hallCore ↥M).subgroupOf (commutator ↥M))
        ((H0 ⊔ ⁅chiefActionKer (hallCore ↥M) H0 (U.subgroupOf M),
            chiefActionKer (hallCore ↥M) H0 (U.subgroupOf M)⁆).subgroupOf (commutator ↥M)),
        indClassFun (commutator ↥M) θ = f :=
  mem_indFam _

theorem coreDetectFam_subset_indFamDetect (M : Subgroup G) [Fintype ↥M] (U : Subgroup G)
    (H0 : Subgroup ↥M) [H0.Normal] :
    coreDetectFam M U H0 ⊆
      indFamDetect (commutator ↥M) ((hallCore ↥M).subgroupOf (commutator ↥M)) :=
  indFam_irrKer_subset_indFamDetect _ _ _

section GroupTheory

variable [Finite G] {M U W₁ W₂ : Subgroup G} {H0 : Subgroup ↥M} [H0.Normal] {A : Set ↥M}
  {A0 : Set G} {T : G → Subgroup G}

namespace IsPtypeCoreConfig

variable (hc : IsPtypeCoreConfig M U W₁ W₂ H0 A A0 T)

include hc

theorem isSolvable_M : Group.IsSolvable ↥M := hc.solvable_proper M hc.isCoatom.1

theorem H0_le_hallCore : H0 ≤ hallCore ↥M := hc.isChiefFactor.le

theorem H0_lt_hallCore : H0 < hallCore ↥M := hc.isChiefFactor.lt

theorem commutator_hallCore_le_H0 : ⁅hallCore ↥M, hallCore ↥M⁆ ≤ H0 :=
  have := hc.isSolvable_M
  hc.isChiefFactor.commutator_num_le_den

theorem sup_hallCore_U : hallCore ↥M ⊔ U.subgroupOf M = commutator ↥M := by
  have h1 : (hallCore ↥M).map M.subtype ≤ M := Subgroup.map_subtype_le _
  have h := congrArg (fun X : Subgroup G => X.subgroupOf M)
    hc.isWitnessedPConfiguration.sup_hallCore_E
  simp only [Subgroup.subgroupOf_sup h1 hc.isWitnessedPConfiguration.le_M_E,
    subgroupOf_map_subtype] at h
  rw [h, commutator_eq_subgroupOf_commutator]

theorem disjoint_hallCore_U : Disjoint (hallCore ↥M) (U.subgroupOf M) := by
  rw [Subgroup.disjoint_def]
  intro x hx1 hx2
  have h : (x : G) ∈ (hallCore ↥M).map M.subtype ⊓ U :=
    ⟨Subgroup.mem_map_of_mem _ hx1, Subgroup.mem_subgroupOf.1 hx2⟩
  rw [hc.isWitnessedPConfiguration.disjoint_hallCore_E.eq_bot] at h
  exact Subtype.ext (by simpa using h)

theorem coprime_natCard_hallCore_U :
    (Nat.card (hallCore ↥M)).Coprime (Nat.card (U.subgroupOf M)) := by
  have h1 := hc.isWitnessedPConfiguration.coprime_natCard_hallCore_natCard_E
  rw [Subgroup.card_map_of_injective M.subtype_injective] at h1
  rwa [Nat.card_congr
    (Subgroup.subgroupOfEquivOfLe hc.isWitnessedPConfiguration.le_M_E).toEquiv]

theorem one_notMem_A : (1 : ↥M) ∉ A := fun h => (hc.A_subset h).2 rfl

theorem image_subset_A0 : (fun x : ↥M => (x : G)) '' A ⊆ A0 := by
  rw [hc.A0_eq]
  exact Set.image_mono subset_bridgeSupport_left

end IsPtypeCoreConfig

end GroupTheory

section Characters

variable [Finite G] {M U W₁ W₂ : Subgroup G} [Fintype ↥M] {H0 : Subgroup ↥M} [H0.Normal]
  {A : Set ↥M} {A0 : Set G} {T : G → Subgroup G}

namespace IsPtypeCoreConfig

variable (hc : IsPtypeCoreConfig M U W₁ W₂ H0 A A0 T)

include hc

theorem eq_zero_of_mem_coreDetectFam {f : ↥M → ℂ} (hf : f ∈ coreDetectFam M U H0)
    {g : ↥M} (hg : g ∉ A) (hg1 : g ≠ 1) : f g = 0 :=
  PrimeDadeSubcoherence.apply_eq_zero_of_mem_indFamDetect_of_notMem hc.A_conj
    hc.centralizer_subset_A (coreDetectFam_subset_indFamDetect M U H0 hf)
    (by simp only [Set.mem_union, Set.mem_singleton_iff]; tauto)

omit hc [Finite G] in
theorem mem_span_Irr_of_mem_span {f : ↥M → ℂ}
    (hf : f ∈ Submodule.span ℤ (coreDetectFam M U H0)) : f ∈ Submodule.span ℤ (Irr ↥M) :=
  Submodule.span_le.2 (fun _ hg =>
    PrimeDadeSubcoherence.mem_span_Irr_of_mem_indFamDetect
      (coreDetectFam_subset_indFamDetect M U H0 hg)) hf

theorem eq_zero_of_mem_charSpanZero {f : ↥M → ℂ}
    (hf : f ∈ charSpanZero (coreDetectFam M U H0)) {g : ↥M} (hg : g ∉ A) : f g = 0 := by
  rcases eq_or_ne g 1 with rfl | hg1
  · exact (mem_charSpanZero.1 hf).2
  · exact PrimeDadeSubcoherence.apply_eq_zero_of_mem_intSpanZeroAtOne hc.A_conj
      hc.centralizer_subset_A
      (mem_intSpanZeroAtOne.2 ⟨Submodule.span_le.2
        (fun _ hg' => Submodule.subset_span (coreDetectFam_subset_indFamDetect M U H0 hg'))
        (mem_charSpanZero.1 hf).1, (mem_charSpanZero.1 hf).2⟩) hg

theorem mem_dadeDomain_of_mem_charSpanZero {f : ↥M → ℂ}
    (hf : f ∈ charSpanZero (coreDetectFam M U H0)) : f ∈ dadeDomain M A0 :=
  PrimeDadeSubcoherence.mem_dadeDomain_of_mem_intSpanZeroAtOne hc.A_conj
    hc.centralizer_subset_A hc.image_subset_A0
    (mem_intSpanZeroAtOne.2 ⟨Submodule.span_le.2
      (fun _ hg => Submodule.subset_span (coreDetectFam_subset_indFamDetect M U H0 hg))
      (mem_charSpanZero.1 hf).1, (mem_charSpanZero.1 hf).2⟩)

theorem dadeMapFun_mem_virtualChars {f : ↥M → ℂ}
    (hf : f ∈ charSpanZero (coreDetectFam M U H0)) : dadeMapFun M A0 T f ∈ virtualChars G :=
  mem_virtualChars_of_mem_span_Irr (PrimeDadeSubcoherence.dadeMapFun_mem_span_Irr hc.isDadeData
    (hc.mem_dadeDomain_of_mem_charSpanZero hf)
    (mem_span_Irr_of_mem_span (mem_charSpanZero.1 hf).1))

noncomputable def baselineMap : charSpanZero (coreDetectFam M U H0) →+ virtualChars G :=
  AddMonoidHom.mk' (fun f => ⟨dadeMapFun M A0 T (f : ↥M → ℂ), hc.dadeMapFun_mem_virtualChars f.2⟩)
    fun f g => Subtype.ext (by
      simpa using dadeMapFun_add M A0 T (f : ↥M → ℂ) (g : ↥M → ℂ))

theorem coe_baselineMap (f : charSpanZero (coreDetectFam M U H0)) :
    (hc.baselineMap f : G → ℂ) = dadeMapFun M A0 T (f : ↥M → ℂ) := (rfl)

theorem cfInner_baselineMap [Fintype G] (f g : charSpanZero (coreDetectFam M U H0)) :
    cfInner (hc.baselineMap f : G → ℂ) (hc.baselineMap g : G → ℂ)
      = cfInner (f : ↥M → ℂ) (g : ↥M → ℂ) := by
  rw [hc.coe_baselineMap, hc.coe_baselineMap]
  exact PrimeDadeSubcoherence.cfInner_dadeMapFun hc.isDadeData
    (hc.mem_dadeDomain_of_mem_charSpanZero f.2) (hc.mem_dadeDomain_of_mem_charSpanZero g.2)

theorem baselineMap_apply_one (f : charSpanZero (coreDetectFam M U H0)) :
    (hc.baselineMap f : G → ℂ) 1 = 0 := by
  rw [hc.coe_baselineMap]
  exact PrimeDadeSubcoherence.dadeMapFun_apply_one_eq_zero hc.isDadeData
    (hc.mem_dadeDomain_of_mem_charSpanZero f.2)

omit [Fintype ↥M] in
theorem prime_natCard_W₁ : (Nat.card W₁).Prime := by
  have hsolv := hc.isSolvable_M
  rcases hc.isType with h | h | h <;>
    exact (h.clauses_of_isWitnessedPConfiguration hsolv
      hc.isWitnessedPConfiguration).1.prime_natCard_W₁

omit [Fintype ↥M] in
theorem ne_bot_U : U ≠ ⊥ := by
  have hsolv := hc.isSolvable_M
  rcases hc.isType with h | h | h
  · exact (h.clauses_of_isWitnessedPConfiguration hsolv hc.isWitnessedPConfiguration).2.1
  · exact (h.clauses_of_isWitnessedPConfiguration hsolv hc.isWitnessedPConfiguration).2.1
  · intro hU
    exact (h.clauses_of_isWitnessedPConfiguration hsolv hc.isWitnessedPConfiguration).2.1
      (hU ▸ inferInstance)

omit [Fintype ↥M] in
theorem isPTypeConfig :
    IsPTypeConfig (hallCore ↥M) (⁅M, M⁆.subgroupOf M) (U.subgroupOf M) (W₁.subgroupOf M)
      (fittingRaw ↥M) (W₂.subgroupOf M) :=
  hc.isWitnessedPConfiguration.isPTypeConfig hc.isSolvable_M hc.prime_natCard_W₁ hc.ne_bot_U

omit [Fintype ↥M] in
theorem odd_natCard_M : Odd (Nat.card ↥M) := by
  have hd : Nat.card ↥M ∣ Nat.card G := Subgroup.card_subgroup_dvd_card M
  rcases Nat.even_or_odd (Nat.card ↥M) with he | ho
  · exact absurd (he.two_dvd.trans hd)
      (by simpa [Nat.two_dvd_ne_zero] using Nat.odd_iff.1 hc.odd_card)
  · exact ho

omit [Fintype ↥M] in
theorem A_subset_subgroupOf :
    A ⊆ ((⁅M, M⁆.subgroupOf M : Subgroup ↥M) : Set ↥M) \ {1} := fun x hx => by
  have h := hc.A_subset hx
  rwa [commutator_eq_subgroupOf_commutator] at h

omit [Fintype ↥M] in
theorem A_invariant : ∀ g : ↥M, ∀ x ∈ A, g⁻¹ * x * g ∈ A := fun g x hx => by
  rw [← hc.A_conj g]; exact ⟨x, hx, rfl⟩

omit [Fintype ↥M] in
theorem centralizer_subset_A_subgroupOf : ∀ h ∈ hallCore ↥M, h ≠ 1 →
    ((⁅M, M⁆.subgroupOf M ⊓ Subgroup.centralizer ({h} : Set ↥M) : Subgroup ↥M) : Set ↥M) \ {1}
      ⊆ A := fun h hh hh1 => by
  have hsub := hc.centralizer_subset_A h hh hh1
  rwa [commutator_eq_subgroupOf_commutator] at hsub

noncomputable def baselineMapOn {S : Finset (↥M → ℂ)}
    (hS : (S : Set (↥M → ℂ)) = coreDetectFam M U H0) :
    charSpanZero (S : Set (↥M → ℂ)) →+ virtualChars G :=
  AddMonoidHom.mk' (fun f => ⟨dadeMapFun M A0 T (f : ↥M → ℂ),
      hc.dadeMapFun_mem_virtualChars (hS ▸ f.2)⟩)
    fun f g => Subtype.ext (by simpa using dadeMapFun_add M A0 T (f : ↥M → ℂ) (g : ↥M → ℂ))

theorem coe_baselineMapOn {S : Finset (↥M → ℂ)}
    (hS : (S : Set (↥M → ℂ)) = coreDetectFam M U H0)
    (f : charSpanZero (S : Set (↥M → ℂ))) :
    (hc.baselineMapOn hS f : G → ℂ) = dadeMapFun M A0 T (f : ↥M → ℂ) := (rfl)

omit [Fintype ↥M] in
theorem mem_dadeDomain_of_mem_virtualCharsOn {f : ↥M → ℂ}
    (hf : f ∈ ScalarCoreCoherence.virtualCharsOn A) : f ∈ dadeDomain M A0 := by
  rw [ScalarCoreCoherence.mem_virtualCharsOn] at hf
  refine mem_dadeDomain_of_mem_span_Irr (virtualChars_le_span_Irr hf.1) fun x hx => ?_
  exact hf.2 x fun hxA => hx (hc.image_subset_A0 ⟨x, hxA, rfl⟩)

noncomputable def dadeSupportedMap :
    ScalarCoreCoherence.virtualCharsOn A →+ virtualChars G :=
  AddMonoidHom.mk' (fun f => ⟨dadeMapFun M A0 T (f : ↥M → ℂ),
      mem_virtualChars_of_mem_span_Irr (PrimeDadeSubcoherence.dadeMapFun_mem_span_Irr
        hc.isDadeData (hc.mem_dadeDomain_of_mem_virtualCharsOn f.2)
        (virtualChars_le_span_Irr (ScalarCoreCoherence.mem_virtualCharsOn.1 f.2).1))⟩)
    fun f g => Subtype.ext (by simpa using dadeMapFun_add M A0 T (f : ↥M → ℂ) (g : ↥M → ℂ))

omit [Fintype ↥M] in
theorem coe_dadeSupportedMap (f : ScalarCoreCoherence.virtualCharsOn A) :
    (hc.dadeSupportedMap f : G → ℂ) = dadeMapFun M A0 T (f : ↥M → ℂ) := (rfl)

theorem cfInner_dadeSupportedMap [Fintype G]
    (f g : ScalarCoreCoherence.virtualCharsOn A) :
    cfInner (hc.dadeSupportedMap f : G → ℂ) (hc.dadeSupportedMap g : G → ℂ)
      = cfInner (f : ↥M → ℂ) (g : ↥M → ℂ) :=
  PrimeDadeSubcoherence.cfInner_dadeMapFun hc.isDadeData
    (hc.mem_dadeDomain_of_mem_virtualCharsOn f.2) (hc.mem_dadeDomain_of_mem_virtualCharsOn g.2)

theorem isCoherent_coreDetectFam_of_fixedFree [Fintype G]
    {S : Finset (↥M → ℂ)} {R : (↥M → ℂ) → Finset (G → ℂ)}
    (hsub : IsSubcoherent S (dadeMapFun M A0 T) R)
    (hS : (S : Set (↥M → ℂ)) = coreDetectFam M U H0)
    (hfree : ∀ u ∈ U.subgroupOf M, u ∉ chiefActionKer (hallCore ↥M) H0 (U.subgroupOf M) →
      ∀ h ∈ hallCore ↥M, ((u⁻¹ * h * u : ↥M) : ↥M ⧸ H0) = (h : ↥M ⧸ H0) → h ∈ H0)
    (τS : charSpanZero (S : Set (↥M → ℂ)) →+ virtualChars G)
    (hτS : ∀ f : charSpanZero (S : Set (↥M → ℂ)),
      (τS f : G → ℂ) = dadeMapFun M A0 T (f : ↥M → ℂ)) :
    IsCoherent (S : Set (↥M → ℂ)) τS :=
  FieldActionCoreCoherence.isCoherent_fieldActionDetectFam hsub τS hτS hc.H0_le_hallCore
    hc.disjoint_hallCore_U hc.sup_hallCore_U hc.coprime_natCard_hallCore_U
    hc.commutator_hallCore_le_H0 hfree (by rw [hS, coreDetectFam_eq_indFam])

theorem isCoherent_coreDetectFam [Fintype G]
    {S : Finset (↥M → ℂ)} {R : (↥M → ℂ) → Finset (G → ℂ)}
    (hsub : IsSubcoherent S (dadeMapFun M A0 T) R)
    (hS : (S : Set (↥M → ℂ)) = coreDetectFam M U H0) :
    IsCoherent (coreDetectFam M U H0) hc.baselineMap := by
  classical
  refine FrobeniusDade.isCoherent_of_set_eq hS.symm hc.baselineMap (hc.baselineMapOn hS)
    (fun f f' hff' => by rw [hc.coe_baselineMap, hc.coe_baselineMapOn, hff']) ?_
  have hsolv := hc.isSolvable_M
  have hcfg := hc.isPTypeConfig
  obtain ⟨q, hq⟩ : ∃ q, Nat.card (W₁.subgroupOf M) = q := ⟨_, rfl⟩
  have hfq := Fact.mk (hq ▸ hcfg.prime_natCard_B : q.Prime)
  obtain ⟨b, hbB, hb1, hbgen⟩ := exists_zpowers_eq_of_prime_natCard hcfg.prime_natCard_B
  have hchief := hc.isChiefFactor
  have hHn : (hallCore ↥M).Normal := hchief.normal_num
  have hCU : hallCore ↥M ⊓ Subgroup.centralizer ((U.subgroupOf M : Subgroup ↥M) : Set ↥M) ≤ H0 :=
    hc.centralizer_le_H0
  have hs := hcfg.isFaithfulImageSetup hq hchief hCU hbB hb1
  obtain ⟨p, d, hp, -, ⟨e⟩⟩ :=
    ChiefFactorLinearAction.exists_prime_nonempty_mulEquiv_of_isChiefFactor hchief
  have hfp := Fact.mk hp
  have hdq : d = q := by
    have h := hs.finrank_eq p e hp
    rwa [Module.finrank_fin_fun] at h
  subst hdq
  obtain ⟨hD, hDA, hDb⟩ : ∃ D : PrimeDimLinearSetup p d (Fin d → ZMod p),
      D.A = ChiefFactorFaithfulImage.factorLinearImage p (hallCore ↥M) H0 (U.subgroupOf M) e ∧
        D.b = ChiefFactorFaithfulImage.factorLinearAut p (hallCore ↥M) H0 e b :=
    ⟨hcfg.linearModel hq hchief hCU hbB hb1 e,
      hcfg.linearModel_A hq hchief hCU hbB hb1 e, hcfg.linearModel_b hq hchief hCU hbB hb1 e⟩
  rcases hD.xor_actsReducibly_isIrreducible with ⟨hred, -⟩ | ⟨hirr, -⟩
  ·
    obtain ⟨Sys, hSysA, hSysb⟩ := hD.exists_scalarLineSystem hred
    have hscal := isScalarCoreConfig_of_scalarLineSystem hcfg hc.odd_natCard_M hq hchief hCU
      hbB hb1 hbgen e Sys (by rw [hSysA, hDA]) (by rw [hSysb, hDb]) hc.A_subset_subgroupOf
      hc.A_invariant hc.centralizer_subset_A_subgroupOf
    have hKn : (⁅M, M⁆.subgroupOf M : Subgroup ↥M).Normal := normal_subgroupOf_commutator_self M
    have hfamily : scalarEqualityFamily (⁅M, M⁆.subgroupOf M) (hallCore ↥M) H0 (U.subgroupOf M)
        (fun i => ChiefFactorLinearAction.subgroupOfSubmodule e (Sys.L i))
          = coreDetectFam M U H0 := by
      have hne : Nonempty (ZMod d) := ⟨0⟩
      rw [coreDetectFam_eq_indFam,
        show scalarEqualityFamily (⁅M, M⁆.subgroupOf M) (hallCore ↥M) H0 (U.subgroupOf M)
            (fun i => ChiefFactorLinearAction.subgroupOfSubmodule e (Sys.L i))
          = indFam (⁅M, M⁆.subgroupOf M)
            (irrKer ℂ ((hallCore ↥M).subgroupOf (⁅M, M⁆.subgroupOf M))
              ((H0 ⊔ ⁅lineFixerInf (hallCore ↥M) H0 (U.subgroupOf M)
                  (fun i => ChiefFactorLinearAction.subgroupOfSubmodule e (Sys.L i)),
                lineFixerInf (hallCore ↥M) H0 (U.subgroupOf M)
                  (fun i => ChiefFactorLinearAction.subgroupOfSubmodule e
                    (Sys.L i))⁆).subgroupOf (⁅M, M⁆.subgroupOf M)))
          from by ext f; rw [mem_scalarEqualityFamily, mem_indFam],
        lineFixerInf_eq_chiefActionKer hscal.iSup_Eline, ← commutator_eq_subgroupOf_commutator]
    exact ScalarCoreCoherence.isCoherent_scalarCoreDetectFam hscal hsub (by rw [hS, hfamily])
      hc.dadeSupportedMap hc.cfInner_dadeSupportedMap (fun _ => hc.coe_dadeSupportedMap _)
      (hc.baselineMapOn hS) (hc.coe_baselineMapOn hS)
  ·
    exact hc.isCoherent_coreDetectFam_of_fixedFree hsub hS
      (fixedFree_of_isIrreducible e (by rw [← hDA]; exact hD.isMulCommutative_A)
        (by rw [← hDA]; exact hirr))
      (hc.baselineMapOn hS) (hc.coe_baselineMapOn hS)

end IsPtypeCoreConfig

end Characters

end PtypeCoreCoherence

end CFSG.FeitThompson
