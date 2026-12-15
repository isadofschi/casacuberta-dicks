/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/TypeIIIVCoherentCrossedRowData.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.DadeData
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.LocalTypesIIThroughV
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalInducedCharacterFamily
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TISubsetWithItsExactNormalizer
public import CFSG.FeitThompson.Definitions.TheLocalFrobeniusTypePredicate
public import CFSG.FeitThompson.Definitions.TheWitnessedPConfiguration
public import CFSG.FeitThompson.Definitions.TotalDadeSupport
public import CFSG.FeitThompson.Definitions.UniqueMaximalOvergroup
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.NilpotentNormalizerCondition
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SmallAbelianizationChiefFactor
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.OddOrder.TypeIIIVCoreAbelianizationBound
import CFSG.FeitThompson.Representations.ClassFunctionCauchySchwarzProjection
import CFSG.FeitThompson.Representations.ClassFunctionInductionTransitivity
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
public import CFSG.FeitThompson.Representations.CoherenceDeterminesUniformBridgeImage
import CFSG.FeitThompson.Representations.CoherentInducedFamilyOrthogonalPrincipal
public import CFSG.FeitThompson.Representations.CoherentInducedImageVanishesMixedTI
public import CFSG.FeitThompson.Representations.CoherentLocalRowImagesColumnSum
public import CFSG.FeitThompson.Representations.CoherentNormalIrreducibleConjugation
import CFSG.FeitThompson.Representations.CoherentReferenceImageOddNonzeroOffCore
import CFSG.FeitThompson.Representations.CoherentSubfamilyCyclicArrayOrthogonal
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
import CFSG.FeitThompson.Representations.CoreCoherentIrreducibleArrayOrthogonality
import CFSG.FeitThompson.Representations.CrossMaximalFirstWitnessValue
import CFSG.FeitThompson.Representations.CyclicTIIsometryExistence
public import CFSG.FeitThompson.Representations.CyclicTIIsometryMixedSetValues
public import CFSG.FeitThompson.Representations.DadeMapWellDefinedLinear
import CFSG.FeitThompson.Representations.DerivedKernelLayerUniformlyIrreducible
public import CFSG.FeitThompson.Representations.DisjointDadeSupportsOrthogonalIrreducibles
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
import CFSG.FeitThompson.Representations.FrobeniusAbelianKernelInducedCharacters
import CFSG.FeitThompson.Representations.FrobeniusKernelInductionIrreducible
import CFSG.FeitThompson.Representations.InducedCharacterTraceFormula
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
import CFSG.FeitThompson.Representations.LargeLinearLayerUniformBridge
public import CFSG.FeitThompson.Representations.LinearQuotientCharactersLocalArray
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
import CFSG.FeitThompson.Representations.NormalKernelLayerWeightedDegreeSum
public import CFSG.FeitThompson.Representations.NormalSubgroupInduction
public import CFSG.FeitThompson.Representations.OddCyclicFactorOrders
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.OrientedSeparationFullCoreDadeSupports
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
import CFSG.FeitThompson.Representations.PrimeFixedTIPGroupCoherence
public import CFSG.FeitThompson.Representations.PrimeTILocalTransporterTISet
import CFSG.FeitThompson.Representations.PrimeTIUniformNonprincipalConstants
public import CFSG.FeitThompson.Representations.ProductCharactersFullBasis
import CFSG.FeitThompson.Representations.QuotientFrobeniusLinearLayerCoherence
import CFSG.FeitThompson.Representations.QuotientFrobeniusNoncoherentChiefReduction
public import CFSG.FeitThompson.Representations.TIRectangleCoefficientExchange
import CFSG.FeitThompson.Representations.TISetDadeData
public import CFSG.FeitThompson.Representations.TypeIIIVExtendedDadeSupport
public import CFSG.FeitThompson.Representations.TypeIIIVLocalCharacterConstants
import CFSG.FeitThompson.Representations.TypeVMaximalExclusion
public import CFSG.FeitThompson.Representations.UniformLocalBridgePuncturedSupportNorm
public import CFSG.FeitThompson.Representations.UnitInnerProductSignedPair
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import CFSG.FeitThompson.Statements.TauThirteenTypeIStatements
public import CFSG.FeitThompson.Statements.TypeIIIIVExclusionStatements
public import Mathlib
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
public import Mathlib.Algebra.Order.Field.Power
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Nat
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Ring.Int.Defs
public import Mathlib.Algebra.Ring.Parity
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
public import Mathlib.Combinatorics.Matroid.Basic
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.EReal.Inv
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.EquivFin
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
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Set.Finite.Range
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.Separable
public import Mathlib.FieldTheory.SplittingField.Construction
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Abelianization.Defs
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
public import Mathlib.GroupTheory.GroupAction.Ring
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
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SesquilinearForm.Basic
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.Logic.Equiv.Fintype
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.ArithmeticFunction.Misc
public import Mathlib.NumberTheory.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms
public import Mathlib.Order.Bounds.Defs
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Basic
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
public import Mathlib.RingTheory.IntegralClosure.IsIntegralClosure.Basic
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
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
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
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.LinearCombination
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
import all CFSG.FeitThompson.Representations.UniformLocalBridgePuncturedSupportNorm
import all CFSG.FeitThompson.Definitions.NormalInducedCharacterFamily

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

namespace CrossedRowData

open _root_.Subgroup Pointwise CFSG.FeitThompson.Prep06

variable {G : Type*} [Group G] {M U W₁ W₂ : Subgroup G}

theorem map_subtype_subgroupOf_sup (h₁ : W₁ ≤ M) (h₂ : W₂ ≤ M) :
    (W₁.subgroupOf M ⊔ W₂.subgroupOf M).map M.subtype = W₁ ⊔ W₂ := by
  rw [← Subgroup.subgroupOf_sup h₁ h₂, Subgroup.map_subgroupOf_eq_of_le (sup_le h₁ h₂)]

theorem cyclicTIDiff_map_subtype_eq (h₁ : W₁ ≤ M) (h₂ : W₂ ≤ M) :
    cyclicTIDiff ((W₁.subgroupOf M ⊔ W₂.subgroupOf M).map M.subtype)
        ((W₁.subgroupOf M).map M.subtype) ((W₂.subgroupOf M).map M.subtype)
      = cyclicTIset W₁ W₂ := by
  rw [map_subtype_subgroupOf_sup h₁ h₂, Subgroup.map_subgroupOf_eq_of_le h₁,
    Subgroup.map_subgroupOf_eq_of_le h₂]
  ext x
  rw [mem_cyclicTIDiff, mem_cyclicTIset]

theorem setOf_conj_eq_of_isWitnessedPConfiguration [Finite G]
    (hc : IsWitnessedPConfiguration M U W₁ W₂) :
    {g : G | (fun x => g⁻¹ * x * g) ''
        cyclicTIDiff ((W₁.subgroupOf M ⊔ W₂.subgroupOf M).map M.subtype)
          ((W₁.subgroupOf M).map M.subtype) ((W₂.subgroupOf M).map M.subtype)
      = cyclicTIDiff ((W₁.subgroupOf M ⊔ W₂.subgroupOf M).map M.subtype)
          ((W₁.subgroupOf M).map M.subtype) ((W₂.subgroupOf M).map M.subtype)}
      = (((W₁.subgroupOf M ⊔ W₂.subgroupOf M).map M.subtype : Subgroup G) : Set G) := by
  rw [cyclicTIDiff_map_subtype_eq hc.le_M_W₁ hc.le_M_W₂, setOf_conj_eq_self_eq_normalizer,
    hc.normalizer_cyclicTIset, map_subtype_subgroupOf_sup hc.le_M_W₁ hc.le_M_W₂]

theorem inter_eq_empty_of_isWitnessedPConfiguration [Finite G]
    (hc : IsWitnessedPConfiguration M U W₁ W₂) :
    ∀ g ∉ (W₁.subgroupOf M ⊔ W₂.subgroupOf M).map M.subtype,
      (fun x => g⁻¹ * x * g) ''
          cyclicTIDiff ((W₁.subgroupOf M ⊔ W₂.subgroupOf M).map M.subtype)
            ((W₁.subgroupOf M).map M.subtype) ((W₂.subgroupOf M).map M.subtype)
        ∩ cyclicTIDiff ((W₁.subgroupOf M ⊔ W₂.subgroupOf M).map M.subtype)
            ((W₁.subgroupOf M).map M.subtype) ((W₂.subgroupOf M).map M.subtype) = ∅ := by
  intro g hg
  rw [map_subtype_subgroupOf_sup hc.le_M_W₁ hc.le_M_W₂] at hg
  rw [cyclicTIDiff_map_subtype_eq hc.le_M_W₁ hc.le_M_W₂, Set.inter_comm]
  exact Set.disjoint_iff_inter_eq_empty.1
    (hc.isTIWithNormalizer_cyclicTIset.disjoint_image_conj_inv hg)

theorem isCyclicTIPair_map_subtype [Finite G] (hodd : Odd (Nat.card G))
    (hc : IsWitnessedPConfiguration M U W₁ W₂) :
    IsCyclicTIPair ((W₁.subgroupOf M ⊔ W₂.subgroupOf M).map M.subtype)
      ((W₁.subgroupOf M).map M.subtype) ((W₂.subgroupOf M).map M.subtype) :=
  (hc.isPrimeCyclicTIHyp_subgroupOf hodd).isCyclicTIPair_map_subtype
    (setOf_conj_eq_of_isWitnessedPConfiguration hc)
    (inter_eq_empty_of_isWitnessedPConfiguration hc)

theorem isCyclicTIPair_sup [Finite G] (hodd : Odd (Nat.card G))
    (hc : IsWitnessedPConfiguration M U W₁ W₂) : IsCyclicTIPair (W₁ ⊔ W₂) W₁ W₂ := by
  have h := isCyclicTIPair_map_subtype hodd hc
  rwa [map_subtype_subgroupOf_sup hc.le_M_W₁ hc.le_M_W₂,
    Subgroup.map_subgroupOf_eq_of_le hc.le_M_W₁,
    Subgroup.map_subgroupOf_eq_of_le hc.le_M_W₂] at h

theorem w_eq_basisProdIrr [Fintype G] (hW : IsCyclicTIPair (W₁ ⊔ W₂) W₁ W₂)
    {ω : classFun ↥(W₁ ⊔ W₂) →ₗ[ℂ] classFun G}
    {w : ↑(Irr ↥W₁) → ↑(Irr ↥W₂) → classFun ↥(W₁ ⊔ W₂)}
    {η : ↑(Irr ↥W₁) → ↑(Irr ↥W₂) → G → ℂ} (hη : IsEtaSetup W₁ W₂ ω w η)
    (i : Irr ↥W₁) (j : Irr ↥W₂) : w i j = hW.basisProdIrr (i, j) := by
  refine Subtype.ext (funext fun z => ?_)
  obtain ⟨x, hx, y, hy, hxy⟩ : ∃ x ∈ W₁, ∃ y ∈ W₂, x * y = (z : G) := by
    have hz : (z : G) ∈ (W₁ : Set G) * (W₂ : Set G) := by rw [hW.mul_eq]; exact z.2
    obtain ⟨x, hx, y, hy, hxy⟩ := hz
    exact ⟨x, hx, y, hy, hxy⟩
  rw [hW.coe_basisProdIrr_apply]
  have hzeq : z = (⟨x * y, hxy ▸ z.2⟩ : ↥(W₁ ⊔ W₂)) := Subtype.ext hxy.symm
  rw [hzeq, hη.prod i j ⟨x, hx⟩ ⟨y, hy⟩ _ rfl, hW.prodChar_apply_mul _ _ hx hy]

theorem eta_eq_prodCharEta [Fintype G] (hW : IsCyclicTIPair (W₁ ⊔ W₂) W₁ W₂)
    {ω : classFun ↥(W₁ ⊔ W₂) →ₗ[ℂ] classFun G}
    {w : ↑(Irr ↥W₁) → ↑(Irr ↥W₂) → classFun ↥(W₁ ⊔ W₂)}
    {η : ↑(Irr ↥W₁) → ↑(Irr ↥W₂) → G → ℂ} (hη : IsEtaSetup W₁ W₂ ω w η)
    (i : Irr ↥W₁) (j : Irr ↥W₂) : η i j = hW.prodCharEta ω i j := by
  rw [hη.eta_eq i j, w_eq_basisProdIrr hW hη i j, IsCyclicTIPair.prodCharEta_eq_coe_apply]

theorem image_sdiff_derivedOf (M : Subgroup G) :
    (fun x : ↥M => (x : G)) '' ((derivedOf M : Set ↥M) \ {1})
      = ((⁅M, M⁆ : Subgroup G) : Set G) \ {1} := by
  have hmapK : Subgroup.map M.subtype (derivedOf M) = (⁅M, M⁆ : Subgroup G) :=
    map_subtype_derivedOf M
  have h : ((fun x : ↥M => (x : G))) = M.subtype := rfl
  rw [h, Set.image_sdiff M.subtype_injective,
    show (M.subtype '' (derivedOf M : Set ↥M)) = ((⁅M, M⁆ : Subgroup G) : Set G) from by
      rw [← hmapK]; rfl]
  simp

theorem dadeDeltaM_eq_totalDadeSupport [Finite G] (M : Subgroup G) :
    dadeDeltaM M
      = totalDadeSupport ((fun x : ↥M => (x : G)) '' ((derivedOf M : Set ↥M) \ {1}))
          (dadeT M) := by
  rw [dadeDeltaM_eq, image_sdiff_derivedOf]

theorem image_primeTIbridgeSupport_subset_dadeA0 [Finite G]
    (hc : IsWitnessedPConfiguration M U W₁ W₂) :
    (fun x : ↥M => (x : G)) ''
        primeTIbridgeSupport (derivedOf M) (W₁.subgroupOf M) (W₂.subgroupOf M)
      ⊆ dadeA0 M W₁ W₂ := by
  have hmapK : Subgroup.map M.subtype (derivedOf M) = (⁅M, M⁆ : Subgroup G) :=
    map_subtype_derivedOf M
  have hsup : Subgroup.map M.subtype (W₁.subgroupOf M ⊔ W₂.subgroupOf M) = W₁ ⊔ W₂ :=
    map_subtype_subgroupOf_sup hc.le_M_W₁ hc.le_M_W₂
  have hcTI : ∀ a : ↥M, a ∈ cyclicTIset (W₁.subgroupOf M) (W₂.subgroupOf M) →
      (a : G) ∈ cyclicTIset W₁ W₂ := by
    intro a ha
    obtain ⟨hmem, hn1, hn2⟩ := mem_cyclicTIset.1 ha
    exact mem_cyclicTIset.2 ⟨by rw [← hsup]; exact ⟨a, hmem, rfl⟩, hn1, hn2⟩
  rintro g ⟨x, hx, rfl⟩
  rw [dadeA0_eq]
  rw [show primeTIbridgeSupport (derivedOf M) (W₁.subgroupOf M) (W₂.subgroupOf M)
      = ((derivedOf M : Set ↥M) \ {1})
        ∪ Group.conjugatesOfSet (cyclicTIset (W₁.subgroupOf M) (W₂.subgroupOf M)) from rfl] at hx
  rcases hx with hx1 | hx1
  · refine Or.inl ⟨?_, ?_⟩
    · rw [← hmapK]; exact ⟨x, hx1.1, rfl⟩
    · simp only [Set.mem_singleton_iff]
      intro hh
      exact hx1.2 (by simp [Subtype.ext_iff, hh])
  · right
    rw [Group.mem_conjugatesOfSet_iff] at hx1
    obtain ⟨a, ha, hconj⟩ := hx1
    obtain ⟨m, hm⟩ := isConj_iff.1 hconj
    refine CFSG.FeitThompson.Proofs.mem_mixedConj.2
      ⟨((m : G))⁻¹, M.inv_mem m.2, (a : G), hcTI a ha, ?_⟩
    have hx2 : ((m * a * m⁻¹ : ↥M) : G) = (x : G) := by rw [hm]
    push_cast at hx2
    simpa using hx2

set_option maxHeartbeats 1000000 in
open scoped Classical in
theorem exists_uniformBridgeData [Fintype G] (hG : IsMinimalOddSimple G)
    (hc : IsWitnessedPConfiguration M U W₁ W₂) (hprime : (Nat.card W₂).Prime)
    (hD : IsDadeData M (dadeA0 M W₁ W₂) (dadeT M))
    (hcoh : HasCoherentMap M W₁ W₂ (Prep06.indFamNonprincipal M (derivedOf M)))
    (h : IsPrimeCyclicTIHyp (derivedOf M) (W₁.subgroupOf M) (W₂.subgroupOf M)) :
    ∃ (σ : classFun ↥(W₁.subgroupOf M ⊔ W₂.subgroupOf M) →ₗ[ℂ] classFun ↥M) (ζ : ↥M → ℂ)
        (d n δ : ℤ) (ν : Submodule.span ℤ
          (indFam (derivedOf M) (Irr ↥(derivedOf M) \ {1})) →+ virtualChars G),
      1 < d ∧ (δ = 1 ∨ δ = -1) ∧ h.IsUniformBridgeData σ ζ d n δ ∧
        (∀ f g : Submodule.span ℤ (indFam (derivedOf M) (Irr ↥(derivedOf M) \ {1})),
          cfInner (ν f : G → ℂ) (ν g : G → ℂ) = cfInner (f : ↥M → ℂ) (g : ↥M → ℂ)) ∧
        ∀ (f : Submodule.span ℤ (indFam (derivedOf M) (Irr ↥(derivedOf M) \ {1})))
          (F : dadeDomain M (dadeA0 M W₁ W₂)), (f : ↥M → ℂ) = (F : ↥M → ℂ) →
            (ν f : G → ℂ) = ((dadeMap hD F : classFun G) : G → ℂ) := by
  classical
  have hfin : Finite G := Finite.of_fintype G
  have hnK : (derivedOf M).Normal := h.normal
  have hModd : Odd (Nat.card ↥M) := hG.odd.of_dvd_nat (Subgroup.card_subgroup_dvd_card M)
  have hsolvM : Group.IsSolvable ↥M := hG.solvable M hc.lt_top.ne
  have hsolvK : Group.IsSolvable ↥(derivedOf M) := by
    have hh : derivedOf M = commutator ↥M := rfl
    rw [hh]; infer_instance
  have hcard2 : Nat.card ↥(W₂.subgroupOf M) = Nat.card ↥W₂ :=
    natCard_subgroupOf_eq_of_le hc.le_M_W₂
  have hp : (Nat.card ↥(W₂.subgroupOf M)).Prime := by rw [hcard2]; exact hprime
  have hW₂le : W₂.subgroupOf M ≤ commutator ↥M := derivedOf_eq M ▸ h.right_le
  obtain ⟨σ, hσ⟩ := h.exists_isCyclicTIIsometry
  obtain ⟨d, hdodd, hd1, δ, hδ, n, hneven, hn2, hsubeq, hall⟩ :=
    h.exists_primeTIirr_constants hσ hModd hp hW₂le
  have hmapK : Subgroup.map M.subtype (derivedOf M) = (⁅M, M⁆ : Subgroup G) :=
    map_subtype_derivedOf M
  have hKbot : derivedOf M ≠ ⊥ := by
    intro hh
    have h2 := hc.ne_bot_commutator
    rw [← hmapK, hh] at h2
    simp at h2
  have hfix : FrobeniusQuotientLayer.FixesOnlyCommutatorCoset (derivedOf M) (W₁.subgroupOf M) :=
    hc.fixesOnlyCommutatorCoset_subgroupOf hG.odd
  obtain ⟨ζ, hζmem⟩ := FrobeniusQuotientLayer.kerLayerIndFam_commutator_nonempty
    (K := derivedOf M) (L := ↥M) hKbot
  have hζIrr : ζ ∈ Irr ↥M :=
    FrobeniusQuotientLayer.kerLayerIndFam_commutator_subset_Irr h.mul_eq_univ hfix hζmem
  have hζ1 : ζ 1 = (Nat.card ↥(W₁.subgroupOf M) : ℂ) :=
    FrobeniusQuotientLayer.apply_one_eq_card_of_mem_kerLayerIndFam_commutator
      h.mul_eq_univ h.inf_eq_bot hζmem
  have hζfam : ζ ∈ indFam (derivedOf M) (Irr ↥(derivedOf M) \ {1}) := by
    obtain ⟨θ, hθ, hθe⟩ := NormalInducedFamily.mem_kerLayerIndFam.1 hζmem
    obtain ⟨hθ1, -, hθ3⟩ := NormalInducedFamily.mem_kerLayerIrr.1 hθ
    exact hθe ▸ Set.mem_image_of_mem (indClassFun (derivedOf M))
      (show θ ∈ Irr ↥(derivedOf M) \ {1} from ⟨hθ1, hθ3⟩)
  have hlocal : h.IsUniformBridgeData σ ζ d n δ :=
    ⟨hσ, hζfam, hζIrr, hζ1, hd1, hn2, hδ, fun i j hj => (hall i j hj).1,
      fun j hj => (hall (principalIrr ↥(W₁.subgroupOf M)) j hj).2.2, hsubeq⟩
  have hfameq : Prep06.indFamNonprincipal M (derivedOf M)
      = indFam (derivedOf M) (Irr ↥(derivedOf M) \ {1}) := by
    rw [indFamNonprincipal_eq, nonprincipalIrr_eq_sdiff_singleton]
  rw [hfameq] at hcoh
  obtain ⟨ν, hνinner, hνtau⟩ := hcoh
  refine ⟨σ, ζ, d, n, δ, ν, hd1, hδ, hlocal, hνinner, fun f F hfF => ?_⟩
  have hF1 : (F : ↥M → ℂ) 1 = 0 := by
    refine (mem_dadeDomain.1 F.2).2 1 ?_
    intro hh
    have h5 := hD.subset_sdiff hh
    simp at h5
  have hf1 : (f : ↥M → ℂ) 1 = 0 := by rw [hfF]; exact hF1
  rw [hνtau f hf1, coe_dadeMap hD F, ← hfF, dadeTau_eq]

variable {L : Subgroup G} {K X₁ X₂ : Subgroup ↥L}

theorem coe_nu_apply_eq_zero_of_mem_charSpanZero [Fintype G] [Fintype ↥L] [K.Normal]
    [Fintype ↥(X₁ ⊔ X₂)] [Fintype ↥((X₁ ⊔ X₂).map L.subtype)]
    {σ : classFun ↥(X₁ ⊔ X₂) →ₗ[ℂ] classFun ↥L} {ζ : ↥L → ℂ} {d n δ : ℤ}
    {A : Set G} {T : G → Subgroup G}
    {ω : classFun ↥((X₁ ⊔ X₂).map L.subtype) →ₗ[ℂ] classFun G}
    {ν : Submodule.span ℤ (indFam K (Irr ↥K \ {1})) →+ virtualChars G}
    {h : IsPrimeCyclicTIHyp K X₁ X₂}
    (hC : IsUniformBridgeCoherenceData h σ ζ d n δ A T ω ν)
    {f : ↥L → ℂ} (hf : f ∈ charSpanZero (indFam K (Irr ↥K \ {1})))
    {z : G} (hz : z ∉ totalDadeSupport ((fun x : ↥L => (x : G)) '' ((K : Set ↥L) \ {1})) T) :
    (ν ⟨f, charSpanZero_le _ hf⟩ : G → ℂ) z = 0 := by
  have hDp := isDadeData_puncturedCore hC.isDadeData hC.image_puncturedCore_subset
  have hdom : f ∈ dadeDomain L ((fun x : ↥L => (x : G)) '' ((K : Set ↥L) \ {1})) :=
    NormalInducedFamily.mem_dadeDomain_of_mem_span_indFam (H := K) rfl
      (indFam_mono K Set.sdiff_subset) (charSpanZero_le _ hf) (charSpanZero_apply_one ⟨f, hf⟩)
  have heq : (ν ⟨f, charSpanZero_le _ hf⟩ : G → ℂ)
      = ((dadeMap hDp ⟨f, hdom⟩ : classFun G) : G → ℂ) :=
    coe_nu_eq_dadeMap_puncturedCore hC.isDadeData hC.image_puncturedCore_subset hC.nu_eq_tau _
      ⟨f, hdom⟩ rfl
  rw [heq]
  by_contra hne
  exact hz (support_dadeMap_subset hDp ⟨f, hdom⟩ hne)

set_option maxHeartbeats 800000 in
theorem exists_row_witness_of_isUniformBridgeData [Fintype G] [Fintype ↥L] [K.Normal]
    [Fintype ↥(X₁ ⊔ X₂)] [Fintype ↑(Irr ↥X₁)] [Fintype ↥((X₁ ⊔ X₂).map L.subtype)]
    {σ : classFun ↥(X₁ ⊔ X₂) →ₗ[ℂ] classFun ↥L} {ζ : ↥L → ℂ} {d n δ : ℤ}
    {A : Set G} {T : G → Subgroup G}
    {ν : Submodule.span ℤ (indFam K (Irr ↥K \ {1})) →+ virtualChars G}
    {h : IsPrimeCyclicTIHyp K X₁ X₂}
    {Wamb V₁ V₂ : Subgroup G} [Fintype ↥Wamb] [Fintype ↑(Irr ↥V₁)]
    {ωa : classFun ↥Wamb →ₗ[ℂ] classFun G}
    (hmapW : (X₁ ⊔ X₂).map L.subtype = Wamb) (hmap1 : X₁.map L.subtype = V₁)
    (hmap2 : X₂.map L.subtype = V₂)
    (hB : h.IsUniformBridgeData σ ζ d n δ)
    (hodd : Odd (Nat.card G)) (hD : IsDadeData L A T)
    (himg : (fun x : ↥L => (x : G)) '' primeTIbridgeSupport K X₁ X₂ ⊆ A)
    (hWpair : IsCyclicTIPair Wamb V₁ V₂) (hωa : IsCyclicTIIsometry Wamb V₁ V₂ ωa)
    (hνinner : ∀ f g : Submodule.span ℤ (indFam K (Irr ↥K \ {1})),
      cfInner (ν f : G → ℂ) (ν g : G → ℂ) = cfInner (f : ↥L → ℂ) (g : ↥L → ℂ))
    (hντ : ∀ (f : Submodule.span ℤ (indFam K (Irr ↥K \ {1}))) (F : dadeDomain L A),
      (f : ↥L → ℂ) = (F : ↥L → ℂ) → (ν f : G → ℂ) = ((dadeMap hD F : classFun G) : G → ℂ)) :
    ∃ ρ : G → ℂ, ρ ∈ signedIrr G ∧ star ρ ≠ ρ ∧
      (∀ (p : Irr ↥V₁) (q : Irr ↥V₂), cfInner ρ (hWpair.prodCharEta ωa p q) = 0) ∧
      (∀ z ∉ totalDadeSupport ((fun x : ↥L => (x : G)) '' ((K : Set ↥L) \ {1})) T,
        (ρ - star ρ) z = 0) ∧
      ∀ q : Irr ↥V₂, q ≠ principalIrr ↥V₂ →
        ∀ z ∉ totalDadeSupport ((fun x : ↥L => (x : G)) '' ((K : Set ↥L) \ {1})) T,
          ((δ : ℂ) • (∑ p : Irr ↥V₁, hWpair.prodCharEta ωa p q) - (d : ℂ) • ρ) z = 0 := by
  subst hmapW hmap1 hmap2
  have hC : IsUniformBridgeCoherenceData h σ ζ d n δ A T ωa ν :=
    ⟨hB, hodd, hD, himg, hWpair, hωa, hνinner, hντ⟩
  have hW2K : X₂.map L.subtype ≤ K.map L.subtype := Subgroup.map_mono h.right_le
  have hW1K : X₁.map L.subtype ⊓ K.map L.subtype = ⊥ := by
    rw [← Subgroup.map_inf_eq X₁ K L.subtype L.subtype_injective, inf_comm, h.inf_eq_bot,
      Subgroup.map_bot]
  refine ⟨hC.nuZeta, ?_, ?_, ?_, ?_, ?_⟩
  · rw [hC.nuZeta_def]
    exact ExtendedDade.nu_mem_signedIrr hC.odd hC.isDadeData hC.image_puncturedCore_subset rfl
      hC.nu_inner hC.nu_eq_tau hC.local_data.mem_indFam hC.local_data.mem_Irr
  · rw [hC.nuZeta_def]
    exact ExtendedDade.star_nu_ne hC.odd hC.isDadeData hC.image_puncturedCore_subset rfl
      hC.nu_inner hC.nu_eq_tau hC.local_data.mem_indFam hC.local_data.mem_Irr
  · intro p q
    rw [hC.nuZeta_def]
    exact ExtendedDade.cfInner_nu_prodCharEta_eq_zero hC.odd hC.isDadeData
      hC.image_puncturedCore_subset hC.cyclicTIDiff_subset_param rfl hC.nu_inner hC.nu_eq_tau
      hC.local_data.mem_indFam hC.local_data.mem_Irr hWpair
      (Subgroup.map_subtype_le _) hW2K hW1K hωa p q
  · intro z hz
    have hsub := NormalInducedFamily.support_coe_nu_sub_star_subset (H := K)
      hC.odd (isDadeData_puncturedCore hC.isDadeData hC.image_puncturedCore_subset)
      rfl rfl hC.nu_inner
      (coe_nu_eq_dadeMap_puncturedCore hC.isDadeData hC.image_puncturedCore_subset hC.nu_eq_tau)
      hC.local_data.mem_indFam hC.local_data.mem_Irr
    have hns : z ∉ Function.support
        ((ν ⟨ζ, Submodule.subset_span hC.local_data.mem_indFam⟩ : G → ℂ)
          - star (ν ⟨ζ, Submodule.subset_span hC.local_data.mem_indFam⟩ : G → ℂ)) :=
      fun hmem => hz (hsub hmem)
    rw [hC.nuZeta_def]
    simpa [Function.mem_support] using hns
  · intro q hq z hz
    obtain ⟨k, hk⟩ := irrMapSubtype_surjective L X₂ q
    have hk0 : k ≠ principalIrr ↥X₂ := by
      intro hcon
      rw [hcon, irrMapSubtype_principal] at hk
      exact hq hk.symm
    have hsum : (∑ p : Irr ↥(X₁.map L.subtype), hWpair.prodCharEta ωa p q)
        = ∑ i : Irr ↥X₁, hC.etaLocal i k := by
      refine (Fintype.sum_bijective (irrMapSubtype L X₁) (irrMapSubtype_bijective L X₁)
        _ _ ?_).symm
      intro i
      rw [hC.etaLocal_def, hk]
    rw [hsum]
    have hf := primeTIrow_sub_smul_zeta_mem_charSpanZero hC.local_data hk0
    have hkey := hC.nuRow_sub_smul_nuZeta hk0
    rw [hC.nuRow_eq_smul_sum_etaLocal hk0] at hkey
    rw [hkey]
    exact coe_nu_apply_eq_zero_of_mem_charSpanZero hC hf hz

set_option maxHeartbeats 1000000 in
open scoped Classical in
theorem exists_crossed_row_data [Fintype G] (_hG : IsMinimalOddSimple G)
    (_hM : IsCoatom M) (_hc : IsWitnessedPConfiguration M U W₁ W₂)
    (_hprime : (Nat.card W₂).Prime)
    (_hD : IsDadeData M (dadeA0 M W₁ W₂) (dadeT M))
    (_hcoh : HasCoherentMap M W₁ W₂ (Prep06.indFamNonprincipal M (derivedOf M)))
    {ω : ↥(classFun ↥(W₁ ⊔ W₂)) →ₗ[ℂ] ↥(classFun G)}
    {w : ↑(Irr ↥W₁) → ↑(Irr ↥W₂) → ↥(classFun ↥(W₁ ⊔ W₂))}
    {η : ↑(Irr ↥W₁) → ↑(Irr ↥W₂) → G → ℂ} (_hη : IsEtaSetup W₁ W₂ ω w η) :
    ∃ d : ℕ, ∃ δ : ℂ, ∃ ρ : G → ℂ,
      1 < d ∧ (δ = 1 ∨ δ = -1) ∧ ρ ∈ signedIrr G ∧ star ρ ≠ ρ ∧
        (∀ i j, cfInner ρ (η i j) = 0) ∧
        SupportedOn (dadeDeltaM M) (ρ - star ρ) ∧
        ∀ j : ↑(Irr ↥W₂), j ≠ principalIrr ↥W₂ →
          SupportedOn (dadeDeltaM M) (δ • (∑ᶠ i : ↑(Irr ↥W₁), η i j) - (d : ℂ) • ρ) := by
  classical
  have hfin : Finite G := Finite.of_fintype G
  have : Fintype ↑(Irr ↥W₁) := Fintype.ofFinite _
  have : Fintype ↑(Irr ↥(W₁.subgroupOf M)) := Fintype.ofFinite _
  have hloc : IsPrimeCyclicTIHyp (derivedOf M) (W₁.subgroupOf M) (W₂.subgroupOf M) :=
    _hc.isPrimeCyclicTIHyp_subgroupOf _hG.odd
  have : (derivedOf M).Normal := hloc.normal
  have hWpair : IsCyclicTIPair (W₁ ⊔ W₂) W₁ W₂ := isCyclicTIPair_sup _hG.odd _hc
  obtain ⟨σ, ζ, d, n, δ, ν, hd1, hδ, hB, hνinner, hντ⟩ :=
    exists_uniformBridgeData _hG _hc _hprime _hD _hcoh hloc
  obtain ⟨ρ, hρIrr, hρnr, hρorth, hρsupp, hρrow⟩ :=
    exists_row_witness_of_isUniformBridgeData
      (map_subtype_subgroupOf_sup _hc.le_M_W₁ _hc.le_M_W₂)
      (Subgroup.map_subgroupOf_eq_of_le _hc.le_M_W₁)
      (Subgroup.map_subgroupOf_eq_of_le _hc.le_M_W₂)
      hB _hG.odd _hD (image_primeTIbridgeSupport_subset_dadeA0 _hc) hWpair _hη.isometry
      hνinner hντ
  have hηeq : ∀ i j, η i j = hWpair.prodCharEta ω i j := eta_eq_prodCharEta hWpair _hη
  have hdnn : ((d.toNat : ℤ)) = d := Int.toNat_of_nonneg (by omega)
  have hdC : ((d.toNat : ℕ) : ℂ) = ((d : ℤ) : ℂ) := by
    exact_mod_cast congrArg (fun z : ℤ => (z : ℂ)) hdnn
  refine ⟨d.toNat, (δ : ℂ), ρ, by omega, ?_, hρIrr, hρnr, ?_, ?_, ?_⟩
  · rcases hδ with hh | hh
    · left; rw [hh]; norm_num
    · right; rw [hh]; norm_num
  · intro i j
    rw [hηeq i j]
    exact hρorth i j
  · intro g hg
    rw [dadeDeltaM_eq_totalDadeSupport] at hg
    exact hρsupp g hg
  · intro j hj g hg
    rw [dadeDeltaM_eq_totalDadeSupport] at hg
    have hsum : (∑ᶠ i : ↑(Irr ↥W₁), η i j) = ∑ i : ↑(Irr ↥W₁), hWpair.prodCharEta ω i j := by
      rw [finsum_eq_sum_of_fintype]
      exact Finset.sum_congr rfl fun i _ => hηeq i j
    rw [hsum, hdC]
    exact hρrow j hj g hg

end CrossedRowData

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

open CFSG.FeitThompson CFSG.FeitThompson.CrossedRowData
open CFSG.FeitThompson.Prep06

universe u

open scoped Classical in
theorem FPF_type_iii_v_coherent_crossed_row_data
    (h₁ : Statements.FNI_p_configuration_kappa_factors.{u})
    (h₂ : Statements.FPF_non_type_i_sigma_core_identities.{u})
    (h₃ : Statements.FPF_type_iii_v_second_factor_prime.{u})
    (h₄ : Statements.FTS_canonical_signalizer_full_support_coprimality.{u})
    (h₅ : Statements.FTS_canonical_signalizer_structure.{u}) :
    Statements.FPF_type_iii_v_coherent_crossed_row_data.{u} := by
  intro G _ _ hG M U W₁ W₂ hM htype hc hcoh ω w η hη
  have hD : IsDadeData M (dadeA0 M W₁ W₂) (dadeT M) :=
    isDadeData_dadeA0 h₁ h₂ h₄ h₅ hG hM htype hc
  have hprime : (Nat.card W₂).Prime := h₃ G hG M U W₁ W₂ hM htype hc
  exact exists_crossed_row_data hG hM hc hprime hD hcoh hη

end CFSG.FeitThompson.Proofs

end
