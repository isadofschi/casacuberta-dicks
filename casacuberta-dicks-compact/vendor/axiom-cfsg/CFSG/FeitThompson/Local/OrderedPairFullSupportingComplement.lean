/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/OrderedPairFullSupportingComplement.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.DadeData
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.LocalTypesIIThroughV
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheLocalFrobeniusTypePredicate
public import CFSG.FeitThompson.Definitions.TheWitnessedPConfiguration
import CFSG.FeitThompson.Foundations.CoprimeActionFittingFaithful
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
import CFSG.FeitThompson.Foundations.MinimalNormalSolvableElemAbelian
import CFSG.FeitThompson.Foundations.QuotientActsOnAbelianNormal
import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
import CFSG.FeitThompson.Local.AllTypeIKernelPartition
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CentralProductPlaneCentralizer
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
import CFSG.FeitThompson.Local.CoprimeActionNonnilpotentFixedSection
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
import CFSG.FeitThompson.Local.CyclicCentralizerFactorRestriction
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.OrderedOuterPrimeForcesTypeII
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
import CFSG.FeitThompson.Local.PairedSupportingInnerFullNormOrder
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.Local.TypeIIHallCoreElementaryAbelian
import CFSG.FeitThompson.OddOrder.AbelianIrreducibleEnvelopingField
import CFSG.FeitThompson.OddOrder.ChiefFactorFaithfulLinearImage
import CFSG.FeitThompson.OddOrder.ChiefFactorFixedLineDimension
import CFSG.FeitThompson.OddOrder.ChiefFactorIrreducibleComplementModule
import CFSG.FeitThompson.OddOrder.IrreducibleFieldImageNormOne
import CFSG.FeitThompson.OddOrder.PConfigChiefFactorLinearModel
import CFSG.FeitThompson.OddOrder.PTypeClausesIndependentOfComplement
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
import CFSG.FeitThompson.OddOrder.PrimeDimAbelianImageTwoModels
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.OddOrder.TypeIIntersectionInSupportingKernel
import CFSG.FeitThompson.Representations.ActualPairedSupportSaturation
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
import CFSG.FeitThompson.Representations.FixedFreeKernelMovingCharacterPair
import CFSG.FeitThompson.Representations.FreeCentralSectionTISylowRestriction
import CFSG.FeitThompson.Representations.FrobeniusAbelianKernelInducedCharacters
import CFSG.FeitThompson.Representations.FrobeniusKernelInductionIrreducible
import CFSG.FeitThompson.Representations.InvariantDetectingCharsQuotientDegree
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
import CFSG.FeitThompson.Representations.NormalKernelLayerWeightedDegreeSum
public import CFSG.FeitThompson.Representations.OddCyclicFactorOrders
import CFSG.FeitThompson.Representations.OddDiagonalGroupFixedMovingDualOrbits
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
import CFSG.FeitThompson.Representations.PTypeChiefCoreFamilyCoherent
import CFSG.FeitThompson.Representations.PTypeChiefCoreFamilyCoherentSupport
import CFSG.FeitThompson.Representations.PairedSupportingKernelCollapse
import CFSG.FeitThompson.Representations.PrimeCentralTorsionCharacteristic
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ProductCharactersFullBasis
import CFSG.FeitThompson.Representations.ReducibleChiefModelEqualDegreePair
import CFSG.FeitThompson.Representations.ScalarAxisWeightsMinimumDegree
import CFSG.FeitThompson.Representations.ScalarAxisWeightsMinimumDegreeCount
import CFSG.FeitThompson.Representations.ScalarAxisWeightsMinimumDegreeSupport
import CFSG.FeitThompson.Representations.ScalarCoordinateDegreeDivisibility
import CFSG.FeitThompson.Representations.ScalarCoreDetectingFamilyCoherent
import CFSG.FeitThompson.Representations.ScalarCoreDetectingFamilyCoherentAxis
import CFSG.FeitThompson.Representations.ScalarCoreDetectingFamilyCoherentLines
import CFSG.FeitThompson.Representations.ScalarCoreDetectingFamilyCoherentScalar
import CFSG.FeitThompson.Representations.TwoCoordinateWeightKernelIntersections
import CFSG.FeitThompson.Representations.TwoDegreesRemainingIrreducibleCount
import CFSG.FeitThompson.Representations.TypeIIDerivedFrobeniusOrEqualDegreePair
import CFSG.FeitThompson.Representations.TypeIINonfrobeniusCrossedColumnData
import CFSG.FeitThompson.Representations.TypeIPBridgeOrthogonality
import CFSG.FeitThompson.Representations.TypeIPBridgeParity
import CFSG.FeitThompson.Representations.TypeThreeFourInnerComplementCyclic
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
import CFSG.FeitThompson.Statements.SignalizerTypeStatements
public import CFSG.FeitThompson.Statements.TauThirteenTypeIStatements
public import CFSG.FeitThompson.Statements.TypeIIIIVExclusionStatements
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
public import Mathlib.Algebra.BigOperators.ModEq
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
public import Mathlib.Algebra.Order.Star.Rat
public import Mathlib.Algebra.Order.Star.Real
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.FieldDivision
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Int.Defs
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Algebra.Torsor.Defs
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.ExponentialBounds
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
public import Mathlib.Data.Nat.ModEq
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Prime.Int
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Defs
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
public import Mathlib.RingTheory.Norm.Defs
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
public import Mathlib.Tactic.IntervalCases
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

universe u

namespace OrderedPairFullComplement

variable {G : Type*} [Group G]

theorem conjSubgroup_eq_self_of_forall_commute {Y : Subgroup G} {y : G}
    (h : ∀ w ∈ Y, y * w = w * y) : _root_.CFSG.FeitThompson.conjSubgroup Y y = Y := by
  ext x
  rw [_root_.CFSG.FeitThompson.mem_conjSubgroup']
  constructor
  · intro hx
    have hc := h _ hx
    have : x = y * x * y⁻¹ := by
      calc x = y⁻¹ * (y * x * y⁻¹) * y := by group
        _ = y⁻¹ * ((y * x * y⁻¹) * y) := by group
        _ = y⁻¹ * (y * (y * x * y⁻¹)) := by rw [hc]
        _ = y * x * y⁻¹ := by group
    rw [this]; exact hx
  · intro hx
    have : y * x * y⁻¹ = x := by
      calc y * x * y⁻¹ = (x * y) * y⁻¹ := by rw [h x hx]
        _ = x := by group
    rw [this]; exact hx

theorem conjSubgroup_sup (Y Z : Subgroup G) (g : G) :
    _root_.CFSG.FeitThompson.conjSubgroup (Y ⊔ Z) g =
      _root_.CFSG.FeitThompson.conjSubgroup Y g ⊔ _root_.CFSG.FeitThompson.conjSubgroup Z g := by
  rw [_root_.CFSG.FeitThompson.conjSubgroup_eq, _root_.CFSG.FeitThompson.conjSubgroup_eq,
    _root_.CFSG.FeitThompson.conjSubgroup_eq, Subgroup.map_sup]

end OrderedPairFullComplement

open OrderedPairFullComplement

theorem FNI_ordered_pair_full_supporting_complement
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_type_II_supporting_maximal_configuration.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FCH_type_I_P_packet_separation.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FCH_type_I_frobenius_coherent_family.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FCH_type_p_actual_bridge_remainder.{u})
    (h₅ : _root_.CFSG.FeitThompson.Statements.FNI_type_p_elementary_core_structure.{u})
    (h₆ : _root_.CFSG.FeitThompson.Statements.FPF_type_iii_iv_core_elementary_chief_kernel_trivial.{u})
    (h₇ : _root_.CFSG.FeitThompson.Statements.FPF_type_iii_iv_second_derived_fitting.{u})
    (h₈ : _root_.CFSG.FeitThompson.Statements.FPF_type_iii_v_extended_dade_support.{u})
    (h₉ : _root_.CFSG.FeitThompson.Statements.FPF_type_iii_v_induced_family_noncoherence.{u})
    (h₁₀ : _root_.CFSG.FeitThompson.Statements.FPF_type_iii_v_second_factor_prime.{u}) :
    _root_.CFSG.FeitThompson.Statements.FNI_ordered_pair_full_supporting_complement.{u} := by
  intro G _ _ hG S T U V W₁ W₂ L hS hT hST hcS hcT hcyc hinf hcov hlt hL hNL
  classical
  have _iF : Fintype G := Fintype.ofFinite G
  have hG2 : CFSG.FeitThompson.IsOddOrderMinimalSimple G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hG5 : CFSG.FeitThompson.Prep05.IsMinimalSimpleOdd G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hII : IsTypeII S :=
    FNI_ordered_outer_prime_forces_type_II h₅ h₆ h₇ h₈ h₉ h₁₀ G hG S U W₁ W₂ hS hcS hlt
  obtain ⟨hLI, ⟨E, -, hsdE, hfreeE⟩, hUH, hcompl⟩ :=
    h₁ G hG2 S T U V W₁ W₂ hS hT hST hcS hcT hII hcyc hinf
      (fun N hN hNI => (hcov N hN hNI).imp (fun ⟨g, hg⟩ => ⟨g, hg.symm⟩)
        (fun ⟨g, hg⟩ => ⟨g, hg.symm⟩))
      L hL hNL _ _ _ rfl rfl rfl _ _ rfl rfl
  set H := _root_.CFSG.FeitThompson.hallCoreIn L with hHdef
  replace hsdE : FreeCore.IsInternalSemidirectProduct L H E := hsdE
  replace hfreeE : ∀ e ∈ E, e ≠ 1 → H ⊓ centralizer ({e} : Set G) = ⊥ := hfreeE
  replace hUH : U ≤ H := hUH
  replace hcompl : FreeCore.IsInternalSemidirectProduct L H W₁ ∨
      ∃ y ∈ _root_.CFSG.FeitThompson.hallCoreIn T,
        FreeCore.IsInternalSemidirectProduct L H (W₁ ⊔ _root_.CFSG.FeitThompson.conjSubgroup W₂ y) :=
    hcompl
  refine ⟨hII, hLI, hUH, ?_⟩
  obtain ⟨-, hpp, -⟩ :=
    h₅ G hG5 S U W₁ W₂ hS hcS (Nat.card ↥W₂) (Nat.card ↥W₁) rfl rfl
  obtain ⟨-, -, -, -, -, -, -, -, -, -, -, -, -, -, -, hcW₂, -, -, -, -, hdpT, habT, -⟩ :=
    h₅ G hG5 T V W₂ W₁ hT hcT (Nat.card ↥W₁) (Nat.card ↥W₂) rfl rfl
  rcases hcompl with hc1 | ⟨y, hyQ, hc2⟩
  ·
    exfalso
    have he : H.relIndex L = Nat.card ↥W₁ :=
      relIndex_eq_natCard_of_isInternalSemidirectProduct hc1
    obtain ⟨I, J, _, _, α, β, i₀, j₀, w, σ, ω, η, δ, μ, γ, bfam, hdata⟩ :=
      PairedSupportingKernel.exists_isPBridgeData hG.odd_natCard hS hcS hL hLI
    have hJ : 1 < Fintype.card J := by
      have h1 := hdata.isIrrIndexing_W₂
      have := hcS.isCyclic_W₂
      rw [Fintype.card_eq_nat_card, ← Nat.card_range_of_injective h1.1, h1.2.1,
        card_Irr_eq_card_of_isMulCommutative]
      exact hpp.one_lt
    obtain ⟨j₁, hj₁⟩ := Fintype.exists_ne_of_one_lt_card hJ j₀
    obtain ⟨⟨ν, hν⟩, ⟨φ, hφ, hφ1⟩, hmain⟩ :=
      FCH_type_I_P_bridge_parity h₂ h₃ h₄ G hG2 S L U W₁ W₂ I J inferInstance inferInstance
        α β i₀ j₀ w σ ω η δ μ γ bfam hdata _ _ _ _ _ rfl rfl rfl rfl rfl
    obtain ⟨-, -, -, -, -, halt, -⟩ := hmain ν hν φ hφ hφ1 _ rfl j₁ hj₁ _ _ rfl rfl
    have he' : CFSG.FeitThompson.hallCoreIndex L = Nat.card ↥W₁ := he
    rw [he'] at halt
    rcases halt with ⟨-, hle⟩ | ⟨-, hle⟩
    ·
      have hle : ((Nat.card ↥H : ℚ) - 1) / (Nat.card ↥W₁ : ℚ) ≤
          ((Nat.card ↥U : ℚ) - 1) / (Nat.card ↥W₁ : ℚ) := hle
      have hq0 : (0 : ℚ) < (Nat.card ↥W₁ : ℚ) := by exact_mod_cast Nat.card_pos
      have hle' : (Nat.card ↥H : ℚ) ≤ (Nat.card ↥U : ℚ) := by
        have := (div_le_div_iff_of_pos_right hq0).1 hle
        linarith
      have hle'' : Nat.card ↥H ≤ Nat.card ↥U := by exact_mod_cast hle'
      have hHU : U = H := Subgroup.eq_of_le_of_card_ge hUH hle''
      have hLS : L ≤ S := by
        rw [← hc1.sup_eq, ← hHU]
        exact sup_le hcS.le_M_E hcS.le_M_W₁
      have hLS' : L = S := ((hL.le_iff.1 hLS).resolve_left hS.1).symm
      obtain ⟨-, -, -, hnot, -⟩ :=
        hII.clauses_of_isWitnessedPConfiguration_of_minimalSimple hG.isSimpleGroup
          hG.not_isMulCommutative hG.odd_natCard hG.isSolvable_of_ne_top hS hcS
      exact hnot (hLS' ▸ hNL)
    ·
      omega
  · refine ⟨y, hyQ, hc2, ?_, ?_⟩
    ·
      intro e he he1
      have heH : e ∉ H := by
        intro heH
        have hmem : e ∈ H ⊓ (W₁ ⊔ _root_.CFSG.FeitThompson.conjSubgroup W₂ y) := ⟨heH, he⟩
        rw [hc2.inf_eq_bot, Subgroup.mem_bot] at hmem
        exact he1 hmem
      have : (H.subgroupOf L).Normal := hsdE.normal_subgroupOf
      exact inf_centralizer_singleton_eq_bot_of_mem_of_notMem (E := E)
        hsdE.coe_eq_mul.symm hsdE.inf_eq_bot hfreeE (hc2.right_le he) heH
    ·
      rw [relIndex_eq_natCard_of_isInternalSemidirectProduct hc2]
      have hW₁Q : W₁ ≤ CFSG.FeitThompson.Prep05.hallCoreOf T := by
        rw [← hcW₂]; exact inf_le_left
      have habF := isMulCommutative_iff_of_setLike.1 habT
      have hPF := hdpT.left_le
      have hyc : ∀ x ∈ W₁, y * x = x * y := fun x hx => habF y (hPF hyQ) x (hPF (hW₁Q hx))
      have heq : W₁ ⊔ _root_.CFSG.FeitThompson.conjSubgroup W₂ y =
          _root_.CFSG.FeitThompson.conjSubgroup (W₁ ⊔ W₂) y := by
        rw [conjSubgroup_sup, conjSubgroup_eq_self_of_forall_commute hyc]
      rw [heq, _root_.CFSG.FeitThompson.natCard_conjSubgroup,
        hcS.isInternalDirectProduct_sup.card_eq_mul, Nat.mul_comm]

end CFSG.FeitThompson.Proofs
