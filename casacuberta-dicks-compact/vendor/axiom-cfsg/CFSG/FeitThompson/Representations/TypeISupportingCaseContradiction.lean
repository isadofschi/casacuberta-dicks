/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/TypeISupportingCaseContradiction.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.DadeAveragingMap
public import CFSG.FeitThompson.Definitions.DadeCosetPacket
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.LocalTypeI
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TotalDadeSupport
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
import CFSG.FeitThompson.Foundations.LocalNormBoundsSmallIndex
import CFSG.FeitThompson.Foundations.MinimalNormalSolvableElemAbelian
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
import CFSG.FeitThompson.Local.CommonPrimeFixedCoreFittingEnvelope
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
import CFSG.FeitThompson.Local.DisjointDSetsNonconjugateMaximals
public import CFSG.FeitThompson.Local.ElementaryAbelianCubeInvariantPlane
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FrattiniArgumentNormalSylow
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
import CFSG.FeitThompson.Local.FreeActionKernelGrowthProperInvariant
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
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.OddOrder.AbelianIrreducibleEnvelopingField
import CFSG.FeitThompson.OddOrder.ChiefFactorFaithfulLinearImage
import CFSG.FeitThompson.OddOrder.ChiefFactorFixedLineDimension
import CFSG.FeitThompson.OddOrder.ChiefFactorIrreducibleComplementModule
import CFSG.FeitThompson.OddOrder.FullExponentFreeRegularElement
import CFSG.FeitThompson.OddOrder.IrreducibleFieldImageNormOne
import CFSG.FeitThompson.OddOrder.LocalTypesConjugationInvariant
import CFSG.FeitThompson.OddOrder.PConfigChiefFactorLinearModel
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
import CFSG.FeitThompson.OddOrder.PrimeDimAbelianImageTwoModels
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.OddOrder.RegularPrimeActionLargeAbelianization
import CFSG.FeitThompson.OddOrder.TypeIIntersectionInSupportingKernel
import CFSG.FeitThompson.Representations.CentralLinearJoinedFamilyFullExtension
import CFSG.FeitThompson.Representations.ClassFunctionCauchySchwarzProjection
import CFSG.FeitThompson.Representations.ClassFunctionInductionTransitivity
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
import CFSG.FeitThompson.Representations.DerivedKernelLayerUniformlyIrreducible
import CFSG.FeitThompson.Representations.DisjointCoherentRowColumnContradiction
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
import CFSG.FeitThompson.Representations.FixedFreeKernelMovingCharacterPair
import CFSG.FeitThompson.Representations.FrobeniusAbelianKernelInducedCharacters
import CFSG.FeitThompson.Representations.FrobeniusKernelInductionIrreducible
import CFSG.FeitThompson.Representations.InducedCharacterTraceFormula
import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
import CFSG.FeitThompson.Representations.NormOneVirtualCharacters
import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
import CFSG.FeitThompson.Representations.NormalKernelLayerWeightedDegreeSum
public import CFSG.FeitThompson.Representations.NormalSubgroupInduction
import CFSG.FeitThompson.Representations.OddDiagonalGroupFixedMovingDualOrbits
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
import CFSG.FeitThompson.Representations.ProductCharactersFullBasis
import CFSG.FeitThompson.Representations.ProjectedRestrictionGenChars
import CFSG.FeitThompson.Representations.QuotientFrobeniusNoncoherentChiefReduction
import CFSG.FeitThompson.Representations.RealBridgeRemainderProjectionBound
import CFSG.FeitThompson.Representations.ReducibleChiefModelEqualDegreePair
import CFSG.FeitThompson.Representations.TwoDisjointDadeSupportsStrictNorm
import CFSG.FeitThompson.Representations.TypeIIDerivedFrobeniusOrEqualDegreePair
import CFSG.FeitThompson.Representations.TypeIINonfrobeniusCrossedColumnData
import CFSG.FeitThompson.Representations.TypeISupportingCharacterConfig
import CFSG.FeitThompson.Representations.TypeISupportingGroupConfiguration
public import CFSG.FeitThompson.Representations.UnitInnerProductSignedPair
import CFSG.FeitThompson.Representations.WitnessCongruenceLocalInverseNormBound
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import CFSG.FeitThompson.Statements.SignalizerTypeStatements
public import CFSG.FeitThompson.Statements.TauThirteenTypeIStatements
import CFSG.FeitThompson.Statements.TypeIIIIVExclusionStatements
public import Mathlib
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Associated
public import Mathlib.Algebra.BigOperators.Field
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
public import Mathlib.Algebra.EuclideanDomain.Field
public import Mathlib.Algebra.EuclideanDomain.Int
public import Mathlib.Algebra.Field.Defs
public import Mathlib.Algebra.Field.IsField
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
public import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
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
public import Mathlib.Data.Nat.GCD.BigOperators
public import Mathlib.Data.Nat.Prime.Basic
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
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.Minpoly.Finite
public import Mathlib.FieldTheory.PrimeField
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
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.LinearAlgebra.Dual.Defs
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
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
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
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Coprime.Lemmas
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Flat.Equalizer
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.HopfAlgebra.Basic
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
public import Mathlib.Tactic.FieldSimp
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

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson.Proofs

open _root_.Subgroup CFSG.FeitThompson
open CFSG.FeitThompson
open CFSG.FeitThompson.Prep05
open scoped ComplexOrder

universe u

variable {G : Type u} [Group G] [Finite G]

theorem restrict_zpowers_mem_span_Irr {N : Subgroup G} {x : G} (hle : (zpowers x : Subgroup G) ≤ N)
    {ζ : ↥N → ℂ} (hζ : ζ ∈ Submodule.span ℤ (Irr ↥N)) :
    (fun t : ↥(zpowers x) => ζ ⟨(t : G), hle t.2⟩) ∈ Submodule.span ℤ (Irr ↥(zpowers x)) :=
  mem_span_Irr_of_mem_virtualChars (comp_mem_virtualChars (Subgroup.inclusion hle) hζ)

theorem sq_norm_lower_bound
    {M : Subgroup G} {p : ℕ} (hp : p.Prime) {e : ℕ} (he : 1 ≤ e) (hep : 2 * e ≤ p + 1)
    {Ψ : G → ℂ} (hΨ : Ψ ∈ Submodule.span ℤ (Irr G))
    {c : ℤ} (hc : ∀ k ∈ (hallCoreOf M : Set G) \
      ((⁅hallCoreOf M, hallCoreOf M⁆ : Subgroup G) : Set G), Ψ k = (c : ℂ))
    (hKK' : ((hallCoreOf M : Set G) \
      ((⁅hallCoreOf M, hallCoreOf M⁆ : Subgroup G) : Set G)).Nonempty)
    (hval : ∀ k ∈ hallCoreOf M, k ≠ 1 → rhoHallCore M Ψ k = Ψ k)
    {N : Subgroup G} {ζ : ↥N → ℂ} (hζ1 : ζ 1 = (e : ℂ))
    (hζspan : ζ ∈ Submodule.span ℤ (Irr ↥N))
    {x g : G} (hxord : orderOf x = p) (hxN : x ∈ N)
    (hgK : g ∈ hallCoreOf M) (hgB : g ∉ (⁅hallCoreOf M, hallCoreOf M⁆ : Subgroup G))
    (hxg : Commute x g)
    (hmatch : ∀ a : ℕ, 1 ≤ a → a ≤ p - 1 → ∀ k ∈ hallCoreOf M, ∀ hxa : x ^ a ∈ N,
      Ψ (x ^ a * k) = ζ ⟨x ^ a, hxa⟩) :
    ((Nat.card ↥(hallCoreOf M) : ℝ) - Nat.card ↥(⁅hallCoreOf M, hallCoreOf M⁆ : Subgroup G))
        / Nat.card ↥M * ((e : ℝ) - 1) ^ 2
      ≤ (cfIP (fun m : ↥M => rhoHallCore M Ψ (m : G))
          (fun m : ↥M => rhoHallCore M Ψ (m : G))).re := by
  classical
  let _ : Fintype ↥M := Fintype.ofFinite _
  rw [cfIP_eq_cfInner]
  have hle : (zpowers x : Subgroup G) ≤ N := zpowers_le.2 hxN
  have hBK : (⁅hallCoreOf M, hallCoreOf M⁆ : Subgroup G) < hallCoreOf M := by
    refine lt_of_le_of_ne (Subgroup.commutator_le_self _) ?_
    intro hcon
    obtain ⟨k, hk, hk'⟩ := hKK'
    exact hk' (by rw [hcon]; exact hk)
  refine card_sub_card_div_card_mul_sq_le_cfInner_self_re (B := ⁅hallCoreOf M, hallCoreOf M⁆)
    (K := hallCoreOf M) (M := M) hBK (hallCoreOf_le M) hΨ
    (c := (c : ℂ)) (fun k hk hkB => hc k ⟨hk, hkB⟩) ?_ hp
    (e := (e : ℤ)) (by exact_mod_cast he) (by exact_mod_cast hep) hxord hgK hgB hxg
    (Θ := fun t : ↥(zpowers x) => ζ ⟨(t : G), hle t.2⟩)
    (restrict_zpowers_mem_span_Irr hle hζspan) ?_ ?_
  · intro m hmK hmB
    exact hval (m : G) hmK (fun hcon => hmB (by rw [hcon]; exact one_mem _))
  · simp only [OneMemClass.coe_one]
    rw [show (⟨(1 : G), hle (Subgroup.one_mem _)⟩ : ↥N) = 1 from rfl]
    exact_mod_cast hζ1
  · intro a ha1 ha2
    have hxa : x ^ a ∈ N := pow_mem hxN a
    rw [hmatch a ha1 ha2 g hgK hxa]
    congr 1

omit [Finite G] in
theorem dadeSupport_congr {H H' : G → Subgroup G} {a : G} (h : H a = H' a) :
    dadeSupport H a = dadeSupport H' a := by
  ext z
  simp only [mem_dadeSupport_iff]
  constructor
  · rintro ⟨y, hy, hc⟩
    exact ⟨y, by rw [mem_dadeCoset_iff, ← h]; exact mem_dadeCoset_iff.1 hy, hc⟩
  · rintro ⟨y, hy, hc⟩
    exact ⟨y, by rw [mem_dadeCoset_iff, h]; exact mem_dadeCoset_iff.1 hy, hc⟩

omit [Finite G] in
theorem totalDadeSupport_congr {A : Set G} {H H' : G → Subgroup G} (h : ∀ a ∈ A, H a = H' a) :
    totalDadeSupport A H = totalDadeSupport A H' := by
  ext z
  simp only [mem_totalDadeSupport_iff]
  constructor
  · rintro ⟨a, ha, hz⟩; exact ⟨a, ha, (dadeSupport_congr (h a ha)) ▸ hz⟩
  · rintro ⟨a, ha, hz⟩; exact ⟨a, ha, (dadeSupport_congr (h a ha)).symm ▸ hz⟩

theorem sigSignalizer_eq_sigmaCoreSignalizer_of_mem (M : Subgroup G) {a : G}
    (ha : a ∈ (sigmaCore M : Set G) \ {1}) :
    sigSignalizer M a = Prep08.sigmaCoreSignalizer G a := by
  rw [sigSignalizer, signalizerOn_of_mem ha]
  rfl

theorem totalDadeSupport_sigmaCore_eq (M : Subgroup G) :
    totalDadeSupport ((sigmaCore M : Set G) \ {1}) (sigSignalizer M)
      = Prep08.sigmaPacketSupport G M := by
  rw [Prep08.sigmaPacketSupport_eq_totalDadeSupport]
  exact totalDadeSupport_congr fun a ha => sigSignalizer_eq_sigmaCoreSignalizer_of_mem M ha

omit [Finite G] in
theorem natCard_hallCoreOf_conjSubgroup (M : Subgroup G) (g : G) :
    Nat.card ↥(hallCoreOf (Prep08.conjSubgroup M g)) = Nat.card ↥(hallCoreOf M) := by
  rw [natCard_hallCoreOf, natCard_hallCoreOf, Prep08.conjSubgroup, conj_smul_eq_map_conj]
  exact natCard_hallCore_map (MulAut.conj g⁻¹) M

omit [Finite G] in
theorem ne_conjSubgroup_of_dvd_of_not_dvd {M N : Subgroup G} {p : ℕ}
    (hpJ : p ∣ Nat.card ↥(hallCoreOf N)) (hpK : ¬ p ∣ Nat.card ↥(hallCoreOf M)) (g : G) :
    N ≠ Prep08.conjSubgroup M g := by
  intro h
  rw [h, natCard_hallCoreOf_conjSubgroup] at hpJ
  exact hpK hpJ

theorem disjoint_totalDadeSupport_hallCoreOf
    (h₂ : _root_.CFSG.FeitThompson.Statements.FTS_canonical_signalizer_structure.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FTS_sigma_prime_separation.{u})
    (h₇ : _root_.CFSG.FeitThompson.Statements.FTS_type_I_dade_support.{u})
    (hG : IsMinimalSimpleOdd G) {M N : Subgroup G} (hM : IsCoatom M) (hN : IsCoatom N)
    (hIM : IsTypeI M) (hIN : IsTypeI N) {p : ℕ}
    (hpJ : p ∣ Nat.card ↥(hallCoreOf N)) (hpK : ¬ p ∣ Nat.card ↥(hallCoreOf M)) :
    Disjoint (totalDadeSupport ((hallCoreOf M : Set G) \ {1}) (sigSignalizer M))
      (totalDadeSupport ((hallCoreOf N : Set G) \ {1}) (sigSignalizer N)) := by
  have hG08 : Prep08.IsMinimalSimpleOddOrder G :=
    ⟨hG.isSimpleGroup, hG.not_isMulCommutative, hG.odd_natCard, hG.isSolvable_of_ne_top⟩
  have hG09 : Prep09.IsMinimalSimpleOddOrder G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  obtain ⟨hSM, -⟩ := h₇ G hG09 M hM hIM
  obtain ⟨hSN, -⟩ := h₇ G hG09 N hN hIN
  rw [← hallCoreOf_eq_hallCoreIn] at hSM hSN
  have hdisj := FTS_nonconjugate_packets_disjoint h₂ h₄ G hG08 M N hM hN
    (ne_conjSubgroup_of_dvd_of_not_dvd hpJ hpK)
  rw [Set.disjoint_iff_inter_eq_empty, ← hSM, ← hSN, totalDadeSupport_sigmaCore_eq,
    totalDadeSupport_sigmaCore_eq]
  exact hdisj

theorem two_norms_lt_one
    (h₇ : _root_.CFSG.FeitThompson.Statements.FTS_type_I_dade_support.{u})
    (hG : IsMinimalSimpleOdd G) {M N : Subgroup G} (hM : IsCoatom M) (hN : IsCoatom N)
    (hIM : IsTypeI M) (hIN : IsTypeI N)
    (hdisj : Disjoint (totalDadeSupport ((hallCoreOf M : Set G) \ {1}) (sigSignalizer M))
      (totalDadeSupport ((hallCoreOf N : Set G) \ {1}) (sigSignalizer N)))
    {Ψ : G → ℂ} (hsi : IsSignedIrr Ψ) :
    (cfIP (fun m : ↥M => rhoHallCore M Ψ (m : G))
          (fun m : ↥M => rhoHallCore M Ψ (m : G))).re
        + (cfIP (fun n : ↥N => rhoHallCore N Ψ (n : G))
          (fun n : ↥N => rhoHallCore N Ψ (n : G))).re < 1 := by
  classical
  let _ : Fintype G := Fintype.ofFinite G
  let _ : Fintype ↥M := Fintype.ofFinite _
  let _ : Fintype ↥N := Fintype.ofFinite _
  rw [cfIP_eq_cfInner, cfIP_eq_cfInner]
  have hmem : Ψ ∈ signedIrr G := (isSignedIrr_iff_mem_signedIrr Ψ).1 hsi
  have hΨspan : Ψ ∈ Submodule.span ℤ (Irr G) := mem_span_Irr_of_mem_signedIrr hmem
  have hnorm1 : cfInner Ψ Ψ = 1 :=
    (mem_signedIrr_iff_mem_span_Irr_and_cfInner_self_eq_one.1 hmem).2
  have hΨ1 : Ψ 1 ≠ 0 := apply_one_ne_zero_of_mem_signedIrr hmem
  have hΨcf : Ψ ∈ classFun G := virtualChars_le_classFun (mem_virtualChars_of_mem_span_Irr hΨspan)
  have key := cfInner_self_dadeAverage_add_lt_one_of_disjoint
    (isDadeData_sdiff_hallCoreOf h₇ hG hM hIM) (isDadeData_sdiff_hallCoreOf h₇ hG hN hIN) hdisj
    (χ := (⟨Ψ, hΨcf⟩ : classFun G)) hnorm1 hΨ1
  have hFM : (fun y : ↥M => dadeAverage ((hallCoreOf M : Set G) \ {1}) (sigSignalizer M) Ψ (y : G))
      = fun m : ↥M => rhoHallCore M Ψ (m : G) := rfl
  have hFN : (fun y : ↥N => dadeAverage ((hallCoreOf N : Set G) \ {1}) (sigSignalizer N) Ψ (y : G))
      = fun n : ↥N => rhoHallCore N Ψ (n : G) := rfl
  rw [show ((⟨Ψ, hΨcf⟩ : classFun G) : G → ℂ) = Ψ from rfl, hFM, hFN] at key
  set FM : ↥M → ℂ := fun m : ↥M => rhoHallCore M Ψ (m : G) with hFMdef
  set FN : ↥N → ℂ := fun n : ↥N => rhoHallCore N Ψ (n : G) with hFNdef
  have hreM : cfInner FM FM = (((cfInner FM FM).re : ℝ) : ℂ) := by
    rw [cfInner_self_re, cfInner_self_eq_ofReal]
  have hreN : cfInner FN FN = (((cfInner FN FN).re : ℝ) : ℂ) := by
    rw [cfInner_self_re, cfInner_self_eq_ofReal]
  rw [hreM, hreN] at key
  have h1 : (((cfInner FM FM).re + (cfInner FN FN).re : ℝ) : ℂ) < ((1 : ℝ) : ℂ) := by
    push_cast
    simpa using key
  exact Complex.real_lt_real.1 h1

theorem one_sub_div_le_re_cfIP {N : Subgroup G} {Ψ : G → ℂ} {h e : ℕ}
    (hb : 1 - (e : ℂ) / (h : ℂ) ≤
      cfIP (fun n : ↥N => rhoHallCore N Ψ (n : G)) (fun n : ↥N => rhoHallCore N Ψ (n : G))) :
    1 - (e : ℝ) / (h : ℝ)
      ≤ (cfIP (fun n : ↥N => rhoHallCore N Ψ (n : G))
          (fun n : ↥N => rhoHallCore N Ψ (n : G))).re := by
  classical
  let _ : Fintype ↥N := Fintype.ofFinite _
  rw [cfIP_eq_cfInner] at hb ⊢
  set FN : ↥N → ℂ := fun n : ↥N => rhoHallCore N Ψ (n : G) with hFNdef
  have hre : cfInner FN FN = (((cfInner FN FN).re : ℝ) : ℂ) := by
    rw [cfInner_self_re, cfInner_self_eq_ofReal]
  rw [hre] at hb
  have hlhs : (1 : ℂ) - (e : ℂ) / (h : ℂ) = ((1 - (e : ℝ) / (h : ℝ) : ℝ) : ℂ) := by
    push_cast; ring
  rw [hlhs] at hb
  exact Complex.real_le_real.1 hb

theorem add_one_le_relIndex_commutator_hallCoreOf
    (hG : IsMinimalSimpleOdd G) {M N : Subgroup G} (hM : IsCoatom M)
    (hKbot : hallCoreOf M ≠ ⊥)
    (hMnormK : M ≤ normalizer ((hallCoreOf M : Subgroup G) : Set G))
    (hMsd : FreeCore.IsInternalSemidirectProduct M (hallCoreOf M) (M ⊓ N))
    {D₀ : Subgroup G} (hD₀ : D₀ ≤ M ⊓ N)
    (hexp : Monoid.exponent ↥D₀ = Monoid.exponent ↥(M ⊓ N))
    (hD₀free : IsFixedPointFreeOn (hallCoreOf M) D₀)
    {p : ℕ} (hp : p.Prime) (hpK : ¬ p ∣ Nat.card ↥(hallCoreOf M))
    (hpM : p ∣ Nat.card ↥M) :
    p + 1 ≤ (⁅hallCoreOf M, hallCoreOf M⁆ : Subgroup G).relIndex (hallCoreOf M) := by
  classical
  have _ : Fact p.Prime := ⟨hp⟩
  have hKM : hallCoreOf M ≤ M := hallCoreOf_le M
  have hKnormal : ((hallCoreOf M).subgroupOf M).Normal := normal_subgroupOf_hallCoreOf M
  have hcompM : ((hallCoreOf M).subgroupOf M).IsComplement' ((M ⊓ N).subgroupOf M) :=
    isComplement'_subgroupOf_of_isInternalSemidirectProduct hMsd
  have hD₀M : D₀ ≤ M := hD₀.trans inf_le_left
  have hDM : M ⊓ N ≤ M := inf_le_left
  have hexpM : Monoid.exponent ↥(D₀.subgroupOf M) = Monoid.exponent ↥((M ⊓ N).subgroupOf M) := by
    rw [Monoid.exponent_eq_of_mulEquiv (Subgroup.subgroupOfEquivOfLe hD₀M),
      Monoid.exponent_eq_of_mulEquiv (Subgroup.subgroupOfEquivOfLe hDM)]
    exact hexp
  have hCD0M : ∀ d ∈ D₀.subgroupOf M, d ≠ 1 →
      (hallCoreOf M).subgroupOf M ⊓ centralizer ({d} : Set ↥M) = ⊥ := by
    intro d hd hd1
    refine (inf_centralizer_singleton_subgroupOf_eq_bot_iff hKM d).2 ?_
    have h := hD₀free (d : G) (Subgroup.mem_subgroupOf.1 hd) (fun h => hd1 (Subtype.ext h))
    rwa [centralizerIn_eq, centralizer_coe_zpowers] at h
  have hpKM : ¬ p ∣ Nat.card ↥((hallCoreOf M).subgroupOf M) := by
    rwa [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hKM).toEquiv]
  obtain ⟨S⟩ : Nonempty (Sylow p ↥M) := inferInstance
  have hScard : Nat.card ↥(S : Subgroup ↥M) = p ^ (Nat.card ↥M).factorization p :=
    S.card_eq_multiplicity
  have hSbot : (S : Subgroup ↥M) ≠ ⊥ := by
    intro hb
    have hcard1 : Nat.card ↥(S : Subgroup ↥M) = 1 := by rw [hb]; simp
    have hpow : p ^ (Nat.card ↥M).factorization p = 1 := hScard.symm.trans hcard1
    have hpos : 0 < (Nat.card ↥M).factorization p :=
      hp.factorization_pos_of_dvd Nat.card_pos.ne' hpM
    rcases Nat.pow_eq_one.1 hpow with h | h
    · exact hp.one_lt.ne' h
    · omega
  obtain ⟨a, haS, haord, hCKa⟩ := exists_mem_sylow_orderOf_eq_and_inf_centralizer_eq_bot
    (K := (hallCoreOf M).subgroupOf M) (D := (M ⊓ N).subgroupOf M) (D0 := D₀.subgroupOf M)
    hcompM hexpM hCD0M hp hpKM S hSbot
  have hCKaG : hallCoreOf M ⊓ centralizer ({(a : G)} : Set G) = ⊥ :=
    (inf_centralizer_singleton_subgroupOf_eq_bot_iff hKM a).1 hCKa
  have hbord : orderOf ((a : G)) = p := by rw [Subgroup.orderOf_coe]; exact haord
  have hzp : (zpowers ((a : G)) : Subgroup G) ≤ normalizer ((hallCoreOf M : Subgroup G) : Set G) :=
    zpowers_le.2 (hMnormK a.2)
  have hKtop : hallCoreOf M ≠ ⊤ := fun h => hM.1 (top_le_iff.1 (h ▸ hKM))
  have hKsolv : Group.IsSolvable ↥(hallCoreOf M) := hG.isSolvable_of_ne_top _ hKtop
  have hKnt : Nontrivial ↥(hallCoreOf M) := (Subgroup.nontrivial_iff_ne_bot _).2 hKbot
  have htop : Subgroup.zpowers
      (⟨(a : G), Subgroup.mem_zpowers ((a : G))⟩ : ↥(zpowers ((a : G)))) = ⊤ := by
    ext y
    simp only [Subgroup.mem_top, iff_true, Subgroup.mem_zpowers_iff]
    obtain ⟨k, hk⟩ := Subgroup.mem_zpowers_iff.1 y.2
    exact ⟨k, Subtype.ext (by simpa using hk)⟩
  have hcardA : Nat.card ↥(zpowers ((a : G))) = p := by rw [Nat.card_zpowers, hbord]
  have hfree : MonoidHom.FixedPointFree
      (conjOnNormalized (hallCoreOf M) hzp
        (⟨(a : G), Subgroup.mem_zpowers ((a : G))⟩ : ↥(zpowers ((a : G))))) := by
    intro v hv
    have hcoe : (a : G) * (v : G) * ((a : G))⁻¹ = (v : G) := by
      have h := congrArg Subtype.val hv
      rwa [conjOnNormalized_apply_coe] at h
    have hcomm : (a : G) * (v : G) = (v : G) * (a : G) := by
      have h2 := congrArg (fun z : G => z * (a : G)) hcoe
      simpa using h2
    have hmem : (v : G) ∈ hallCoreOf M ⊓ centralizer ({(a : G)} : Set G) := by
      refine ⟨v.2, mem_centralizer_iff.2 ?_⟩
      intro m hm
      rw [Set.mem_singleton_iff] at hm
      subst hm
      exact hcomm
    rw [hCKaG, Subgroup.mem_bot] at hmem
    exact Subtype.ext hmem
  have hkey : p + 1 ≤ Nat.card (↥(hallCoreOf M) ⧸ commutator ↥(hallCoreOf M)) :=
    add_one_le_card_quotient_commutator hp hcardA htop hfree
  have hsub : (⁅hallCoreOf M, hallCoreOf M⁆ : Subgroup G).subgroupOf (hallCoreOf M)
      = commutator ↥(hallCoreOf M) := by
    rw [Subgroup.subgroupOf, ← Subgroup.map_subtype_commutator (hallCoreOf M),
      Subgroup.comap_map_eq_self_of_injective (hallCoreOf M).subtype_injective]
  rwa [Subgroup.relIndex, hsub, Subgroup.index_eq_card]

theorem FPF_type_i_supporting_case_contradiction
    (h₁ : _root_.CFSG.FeitThompson.Statements.FNI_p_configuration_kappa_factors.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FTS_canonical_signalizer_structure.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FTS_kappa_positive_support_forces_cyclic_frobenius.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FTS_sigma_prime_separation.{u})
    (h₅ : _root_.CFSG.FeitThompson.Statements.FTS_type_I_complement_structure.{u})
    (h₆ : _root_.CFSG.FeitThompson.Statements.FTS_type_I_core_kappa_identity.{u})
    (h₇ : _root_.CFSG.FeitThompson.Statements.FTS_type_I_dade_support.{u}) :
    _root_.CFSG.FeitThompson.Statements.FPF_type_i_supporting_case_contradiction.{u} := by
  intro G _ _ hG p hp hsmall M N hM hN hIM hIN hpK P hPcomm hPsyl hrank hPsig x hxP hxord
    hCK hnorm hcent
  classical
  obtain ⟨hKbot, hJbot, hKnil, hJnil, hMnormK, hNnormJ, -, -, hMsolv, hPJ, hMsd, hDJ,
    ⟨D₀, D₁, hD₀, hD₁, hexp, hD₀free, hD₁comm, hD₁cent⟩,
    ⟨E, hEN, hEbot, hEcyc, hEsd, hEfree, hE3, -, hep⟩, hp3, hph, hnotFrob⟩ :=
    FPF_type_i_supporting_group_configuration h₇ G hG p hp hsmall M N hM hN hIM hIN hpK
      P hPcomm hPsyl hrank hPsig x hxP hxord hCK hnorm hcent
  have hx1 : x ≠ 1 := by
    intro h; rw [h, orderOf_one] at hxord; exact hp.one_lt.ne' hxord.symm
  have hxJ : x ∈ hallCoreOf N := hPJ hxP
  have hxM : x ∈ M := hPsyl.1 hxP
  have hxK : x ∉ hallCoreOf M := fun hx => hpK (hxord ▸ Subgroup.orderOf_dvd_natCard _ hx)
  have hpJ : p ∣ Nat.card ↥(hallCoreOf N) := hxord ▸ Subgroup.orderOf_dvd_natCard _ hxJ
  have hpM : p ∣ Nat.card ↥M := hxord ▸ Subgroup.orderOf_dvd_natCard M hxM
  obtain ⟨ζ, hζS, hζIrr, hζ1, hζ, ν, hν, hall⟩ :=
    FPF_type_i_supporting_character_configuration h₁ h₂ h₃ h₄ h₅ h₆ h₇ G hG M N hM hN hIM hIN
      E hEN hEbot hEsd hEfree hnotFrob p hp x hxJ hx1 hxM hxK hxord hnorm hcent
      (Nat.card ↥(hallCoreOf N)) (Nat.card ↥E) rfl rfl hph hep
  set Ψ : G → ℂ := (ν ⟨ζ, hζ⟩ : G → ℂ) with hΨdef
  obtain ⟨hsi, hmatch, -, -, hval, hKK', ⟨c, hc⟩, hvb⟩ := hall Ψ rfl
  have hΨspan : Ψ ∈ Submodule.span ℤ (Irr G) :=
    mem_span_Irr_of_mem_virtualChars (hν.mem_virtualChars _)
  have hζspan : ζ ∈ Submodule.span ℤ (Irr ↥N) := Submodule.subset_span hζIrr
  obtain ⟨g, hgC, hgB⟩ := Set.not_subset.1 hCK
  have hgK : g ∈ hallCoreOf M := hgC.1
  have hxg : Commute x g := (mem_centralizer_iff.1 hgC.2) x (Subgroup.mem_zpowers x)
  have hu := sq_norm_lower_bound (M := M) hp (e := Nat.card ↥E) (by omega) hep hΨspan
    (c := c) hc hKK' hval (N := N) (ζ := ζ) hζ1 hζspan (g := g) hxord (hallCoreOf_le N hxJ)
    hgK hgB hxg hmatch
  have hv := one_sub_div_le_re_cfIP (N := N) (Ψ := Ψ)
    (h := Nat.card ↥(hallCoreOf N)) (e := Nat.card ↥E) hvb
  have hdisj := disjoint_totalDadeSupport_hallCoreOf h₂ h₄ h₇ hG hM hN hIM hIN hpJ hpK
  have huv := two_norms_lt_one h₇ hG hM hN hIM hIN hdisj (Ψ := Ψ) hsi
  have hmkh : Nat.card ↥M ≤ Nat.card ↥(hallCoreOf M) * Nat.card ↥(hallCoreOf N) := by
    rw [hMsd.natCard_eq_mul]
    exact Nat.mul_le_mul_left _ (Nat.le_of_dvd Nat.card_pos (Subgroup.card_dvd_of_le hDJ))
  have hbk : Nat.card ↥(⁅hallCoreOf M, hallCoreOf M⁆ : Subgroup G) ≤ Nat.card ↥(hallCoreOf M) :=
    Nat.le_of_dvd Nat.card_pos (Subgroup.card_dvd_of_le (Subgroup.commutator_le_self _))
  have hlt := lt_four_mul_of_norm_bounds (k := Nat.card ↥(hallCoreOf M))
    (b := Nat.card ↥(⁅hallCoreOf M, hallCoreOf M⁆ : Subgroup G)) (m := Nat.card ↥M)
    (h := Nat.card ↥(hallCoreOf N)) (e := Nat.card ↥E)
    Nat.card_pos Nat.card_pos Nat.card_pos Nat.card_pos hbk hE3 hmkh hu hv huv
  have hrel : Nat.card ↥(⁅hallCoreOf M, hallCoreOf M⁆ : Subgroup G)
      * (⁅hallCoreOf M, hallCoreOf M⁆ : Subgroup G).relIndex (hallCoreOf M)
      = Nat.card ↥(hallCoreOf M) := natCard_mul_relIndex (Subgroup.commutator_le_self _)
  have hge := add_one_le_relIndex_commutator_hallCoreOf hG hM hKbot hMnormK hMsd hD₀ hexp
    hD₀free hp hpK hpM
  have hbpos : 0 < Nat.card ↥(⁅hallCoreOf M, hallCoreOf M⁆ : Subgroup G) := Nat.card_pos
  have h4 : 4 ≤ (⁅hallCoreOf M, hallCoreOf M⁆ : Subgroup G).relIndex (hallCoreOf M) := by omega
  have hfin : 4 * Nat.card ↥(⁅hallCoreOf M, hallCoreOf M⁆ : Subgroup G)
      ≤ Nat.card ↥(hallCoreOf M) := by
    calc 4 * Nat.card ↥(⁅hallCoreOf M, hallCoreOf M⁆ : Subgroup G)
        ≤ (⁅hallCoreOf M, hallCoreOf M⁆ : Subgroup G).relIndex (hallCoreOf M)
            * Nat.card ↥(⁅hallCoreOf M, hallCoreOf M⁆ : Subgroup G) :=
          Nat.mul_le_mul_right _ h4
      _ = Nat.card ↥(hallCoreOf M) := by rw [mul_comm]; exact hrel
  omega

end CFSG.FeitThompson.Proofs

end
