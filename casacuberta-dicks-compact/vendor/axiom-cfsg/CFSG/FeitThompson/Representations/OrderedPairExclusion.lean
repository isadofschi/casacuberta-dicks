/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/OrderedPairExclusion.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AdmissibleCoprimeActionQuadruple
public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.DadeData
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.LocalTypeI
public import CFSG.FeitThompson.Definitions.LocalTypesIIThroughV
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheLocalFrobeniusTypePredicate
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
import CFSG.FeitThompson.Local.AllTypeIKernelPartition
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CentralProductPlaneCentralizer
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
import CFSG.FeitThompson.Local.FieldPConfigurationPrimeSupport
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.OppositeSupportingKernelEquality
import CFSG.FeitThompson.Local.OrderedFieldPairOrderEstimates
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
import CFSG.FeitThompson.Local.PairedFullSupportForcesFieldAction
import CFSG.FeitThompson.Local.PairedFullSupportInnerNotCharacteristic
import CFSG.FeitThompson.Local.PairedSupportingCrossedAlternatives
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.TypePInnerActionFaithful
import CFSG.FeitThompson.Local.TypePMaximalPrimeFactors
import CFSG.FeitThompson.OddOrder.MaximalOvergroupExistence
import CFSG.FeitThompson.OddOrder.PairedCompatibleComplements
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.OddOrder.SimpleSolvableNormalizerProper
import CFSG.FeitThompson.Representations.ActualTypeICrossedControl
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
public import CFSG.FeitThompson.Representations.OddCyclicFactorOrders
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
import CFSG.FeitThompson.Representations.PrimeCentralTorsionCharacteristic
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.PrimeTILocalTransporterTISet
import CFSG.FeitThompson.Representations.TypeIFrobeniusCoherentFamily
import CFSG.FeitThompson.Representations.TypeIPBridgeOrthogonality
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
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
public import Mathlib.Algebra.BigOperators.ModEq
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Category.FGModuleCat.Abelian
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Defs
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.DirectSum.Module
public import Mathlib.Algebra.EuclideanDomain.Field
public import Mathlib.Algebra.EuclideanDomain.Int
public import Mathlib.Algebra.Field.Defs
public import Mathlib.Algebra.Field.IsField
public import Mathlib.Algebra.Field.Subfield.Basic
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Basic
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Hom.End
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Ker
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
public import Mathlib.Algebra.Group.Submonoid.Units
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
public import Mathlib.Algebra.Polynomial.Degree.Defs
public import Mathlib.Algebra.Polynomial.Eval.Defs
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
public import Mathlib.FieldTheory.Finite.Extension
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
public import Mathlib.Tactic.ComputeDegree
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

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace OrderedPairExclusion

open _root_.Subgroup

universe u

variable {G : Type u} [Group G]

theorem prep03_hallCoreIn_eq (X : Subgroup G) :
    CFSG.FeitThompson.Prep03.hallCoreIn X = _root_.CFSG.FeitThompson.hallCoreIn X := (rfl)

theorem indFamNonprincipal_eq_hallIndFamily [Fintype G] (X : Subgroup G) :
    _root_.CFSG.FeitThompson.indFamNonprincipal X = CFSG.FeitThompson.Prep03.hallIndFamily X := by
  rw [indFamNonprincipal_eq_calLFam X, ← _root_.CFSG.FeitThompson.Proofs.hallIndFamily_eq_calLFam X]

theorem exists_isCoreCharData
    (h : _root_.CFSG.FeitThompson.Statements.FCH_type_I_frobenius_coherent_family.{u})
    (G : Type u) [Group G] [Fintype G] (hamb : CFSG.FeitThompson.Prep03.IsAmbient G)
    {X : Subgroup G} (hX : IsCoatom X) (hXI : IsTypeI X) :
    ∃ (ν : (↥X → ℂ) → (G → ℂ)) (φ : ↥X → ℂ) (β : G → ℂ),
      _root_.CFSG.FeitThompson.IsCoreCharData X ν φ β := by
  obtain ⟨-, -, -, -, -, -, -, -, -, -, -, -, ⟨ν, hν⟩, φ, hφmem, hφ1⟩ := h G hamb X hX hXI
  have hset := indFamNonprincipal_eq_hallIndFamily (G := G) X
  refine ⟨ν, φ, _, ?_, ?_, ?_, ?_, ?_, ?_, rfl⟩
  · intro f g hf hg
    rw [hset] at hf hg
    exact hν.1.1 f hf g hg
  · intro f hf
    rw [hset] at hf
    exact hν.1.2.1 f hf
  · intro f g hf hg
    rw [hset] at hf hg
    refine (hν.1.2.2 f hf g hg).trans ?_
    congr 1
    exact Subsingleton.elim _ _
  · intro f hf hf1
    rw [hset] at hf
    rw [hν.2 f hf hf1, coreTau_eq_tauDade X f, _root_.CFSG.FeitThompson.Proofs.tauDade_eq_tauHall X f]
  · rw [hset]; exact hφmem
  · rw [hφ1, prep03_hallCoreIn_eq X,
      _root_.CFSG.FeitThompson.Proofs.CrossedTypeI.index_hallCore_eq_relIndex]

theorem isIrreducibleConjAction_of_isPairedSupportingSetup
    (h₅ : _root_.CFSG.FeitThompson.Statements.FCH_type_p_action_kernel_ratio.{u})
    (h₈ : _root_.CFSG.FeitThompson.Statements.FNI_type_p_elementary_core_structure.{u})
    (h₁₀ : _root_.CFSG.FeitThompson.Statements.FTS_type_II_extended_support_ti.{u})
    [Finite G] (hG : CFSG.FeitThompson.Prep05.IsMinimalSimpleOdd G)
    {S T L U V W₁ W₂ : Subgroup G} {y : G}
    (hsetup : _root_.CFSG.FeitThompson.IsPairedSupportingSetup S T L U V W₁ W₂ y) :
    CFSG.FeitThompson.IsIrreducibleConjAction U (CFSG.FeitThompson.hallCoreIn S) (Nat.card ↥W₂) := by
  have hG4 : _root_.CFSG.FeitThompson.IsOddSimpleMinimal G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hmodel := OrderedFieldPairEstimates.nonempty_mulEquiv_hallCoreOf h₈ hG
    hsetup.isCoatom_S hsetup.config_S
  have hfield := _root_.CFSG.FeitThompson.Proofs.FNI_paired_full_support_forces_field_action h₅ h₈ h₁₀
    G hG4 S T L U V W₁ W₂ y hsetup
  rw [CFSG.FeitThompson.isIrreducibleConjAction_iff]
  refine ⟨⟨Nat.card ↥W₁, Nat.one_le_iff_ne_zero.2 Nat.card_pos.ne', ?_⟩, ?_⟩
  · rw [hallCoreIn_eq_hallCoreOf S]
    exact hmodel
  · intro K hK hnorm
    have hK' : K ≤ _root_.CFSG.FeitThompson.hallCoreIn S := by
      exact hK
    have hinv : ∀ u ∈ U, _root_.CFSG.FeitThompson.conjSubgroup K u ≤ K := by
      intro u hu x hx
      rw [_root_.CFSG.FeitThompson.mem_conjSubgroup'] at hx
      exact ((Subgroup.mem_set_normalizer_iff.1 (hnorm hu)) x).2 hx
    have := hfield K hK' hinv
    exact this

theorem main
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_five_type_local_classification.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FBG_type_II_supporting_maximal_configuration.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FCH_actual_paired_support_saturation.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FCH_type_I_frobenius_coherent_family.{u})
    (h₅ : _root_.CFSG.FeitThompson.Statements.FCH_type_p_action_kernel_ratio.{u})
    (h₆ : _root_.CFSG.FeitThompson.Statements.FNI_ordered_pair_full_supporting_complement.{u})
    (h₇ : _root_.CFSG.FeitThompson.Statements.FNI_paired_supporting_kernel_collapse.{u})
    (h₈ : _root_.CFSG.FeitThompson.Statements.FNI_type_p_elementary_core_structure.{u})
    (h₉ : _root_.CFSG.FeitThompson.Statements.FPF_ordered_reciprocal_maxima_type_two.{u})
    (h₁₀ : _root_.CFSG.FeitThompson.Statements.FTS_type_II_extended_support_ti.{u}) :
    _root_.CFSG.FeitThompson.Statements.FPF_ordered_pair_exclusion.{u} := by
  intro G _ _ hG S T W₁ W₂ hS hT hST hW₁ hW₂ hcyc₁ hcyc₂ hdp hcs hsdS hsdT hinf hTI htS htT hII
    hcov hlt
  have _iF : Fintype G := Fintype.ofFinite G
  have _iS : IsSimpleGroup G := hG.isSimpleGroup
  have hG1 : CFSG.FeitThompson.IsFBGAmbient G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hG3 : CFSG.FeitThompson.Prep03.IsAmbient G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hG4 : _root_.CFSG.FeitThompson.IsOddSimpleMinimal G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hpair : IsTypePPair S T W₁ W₂ :=
    { odd_natCard := hG.odd_natCard
      isSimpleGroup := hG.isSimpleGroup
      not_isMulCommutative := hG.not_isMulCommutative
      isSolvable := hG.isSolvable_of_ne_top
      isCoatom_left := hS
      isCoatom_right := hT
      ne := hST
      ne_bot_left := hW₁
      ne_bot_right := hW₂
      isCyclic_left := hcyc₁
      isCyclic_right := hcyc₂
      isInternalDirectProduct := hdp
      isCyclic_sup := hcs
      sup_commutator_left := hsdS.sup_eq
      disjoint_commutator_left := hsdS.disjoint
      sup_commutator_right := hsdT.sup_eq
      disjoint_commutator_right := hsdT.disjoint
      inf_eq := hinf
      isTIWithNormalizer := hTI
      typeIIToV_left := htS
      typeIIToV_right := htT
      typeII := hII
      conj_of_not_isTypeI := fun N hN hNI =>
        (hcov N hN hNI).imp
          (fun h => isConjugateSubgroup_iff_smul.1 (isConjugateSubgroup_symm h))
          (fun h => isConjugateSubgroup_iff_smul.1 (isConjugateSubgroup_symm h)) }
  obtain ⟨U, hUS, V, hVT, ⟨hcU, -⟩, hcV, -⟩ := hpair.exists_compatible_pair
  obtain ⟨hIIS, hIIT⟩ := h₉ G hG S T U V W₁ W₂ hS hT hcU hcV hlt
  obtain ⟨-, hpp, hqp, hpo, hqo, -, hUne, -, -, -, -, -, -, -, -, -, -, -, -, -, -, -, -, -⟩ :=
    h₈ G hG S U W₁ W₂ hS hcU (Nat.card ↥W₂) (Nat.card ↥W₁) rfl rfl
  obtain ⟨-, -, -, -, -, -, hVne, -, -, -, -, -, -, -, -, -, -, -, -, -, -, -, -, -⟩ :=
    h₈ G hG T V W₂ W₁ hT hcV (Nat.card ↥W₁) (Nat.card ↥W₂) rfl rfl
  have hcov4 : ∀ N : Subgroup G, IsCoatom N → ¬ IsTypeI N →
      (∃ g : G, _root_.CFSG.FeitThompson.conjSubgroup S g = N) ∨
        (∃ g : G, _root_.CFSG.FeitThompson.conjSubgroup T g = N) := by
    intro N hN hNI
    rcases hcov N hN hNI with ⟨g, hg⟩ | ⟨g, hg⟩
    · exact Or.inl ⟨g⁻¹, by rw [_root_.CFSG.FeitThompson.conjSubgroup_eq, inv_inv, hg]; rfl⟩
    · exact Or.inr ⟨g⁻¹, by rw [_root_.CFSG.FeitThompson.conjSubgroup_eq, inv_inv, hg]; rfl⟩
  have hcov1 : ∀ N : Subgroup G, IsCoatom N → ¬ IsTypeI N →
      (∃ g : G, CFSG.FeitThompson.conjSubgroup N g = S) ∨ (∃ g : G, CFSG.FeitThompson.conjSubgroup N g = T) := by
    intro N hN hNI
    rcases hcov N hN hNI with ⟨g, hg⟩ | ⟨g, hg⟩
    · refine Or.inl ⟨g, ?_⟩
      rw [CFSG.FeitThompson.conjSubgroup_eq, hg]
      exact map_conj_map_conj_inv_cancel S g
    · refine Or.inr ⟨g, ?_⟩
      rw [CFSG.FeitThompson.conjSubgroup_eq, hg]
      exact map_conj_map_conj_inv_cancel T g
  have hUtop : U ≠ ⊤ := fun h => hS.1 (top_le_iff.1 (h ▸ hUS))
  have hVtop : V ≠ ⊤ := fun h => hT.1 (top_le_iff.1 (h ▸ hVT))
  have _iU : Group.IsSolvable ↥U := hG.isSolvable_of_ne_top U hUtop
  have _iV : Group.IsSolvable ↥V := hG.isSolvable_of_ne_top V hVtop
  obtain ⟨L, hL, hNUL⟩ := exists_isCoatom_ge_of_ne_top
    (ne_of_lt (normalizer_coe_lt_top_of_isSolvable_of_finite hG.not_isMulCommutative hUne))
  obtain ⟨M, hM, hNVM⟩ := exists_isCoatom_ge_of_ne_top
    (ne_of_lt (normalizer_coe_lt_top_of_isSolvable_of_finite hG.not_isMulCommutative hVne))
  obtain ⟨-, hIL, hUH, y, hyQ, hsdL, hfreeL, hidxL⟩ :=
    h₆ G hG4 S T U V W₁ W₂ L hS hT hST hcU hcV hcs hinf hcov4 hlt hL hNUL
  have hsetup : _root_.CFSG.FeitThompson.IsPairedSupportingSetup S T L U V W₁ W₂ y :=
    { isCoatom_S := hS
      isCoatom_T := hT
      ne_S_T := hST
      config_S := hcU
      config_T := hcV
      isTypeII_S := hIIS
      natCard_lt := hlt
      isCoatom_L := hL
      le_hallCoreIn_L := hUH
      mem_y := hyQ
      isInternalSemidirectProduct := hsdL
      centralizer_eq_bot := hfreeL }
  have hOSP : CFSG.FeitThompson.IsOppositeSupportingPair S T U V W₁ W₂
      (Nat.card ↥W₂) (Nat.card ↥W₁) :=
    { base :=
        { isCoatom_S := hS
          isCoatom_T := hT
          ne := hST
          pconfig_S := hcU
          pconfig_T := hcV
          natCard_W₂ := rfl
          natCard_W₁ := rfl
          prime_p := hpp
          prime_q := hqp
          odd_p := hpo
          odd_q := hqo
          lt := hlt
          irreducible :=
            isIrreducibleConjAction_of_isPairedSupportingSetup h₅ h₈ h₁₀ hG hsetup }
      isTypeII_S := hIIS
      isTypeII_T := hIIT
      isCyclic_sup := hcs
      inf_eq := hinf
      conj_of_not_isTypeI := hcov1 }
  obtain ⟨hIM, hHMV, hidxM, -⟩ :=
    _root_.CFSG.FeitThompson.Proofs.FBG_opposite_supporting_kernel_equality h₁ h₂ h₃ h₄ h₅ h₈
      G hG1 S T U V W₁ W₂ (Nat.card ↥W₂) (Nat.card ↥W₁) hOSP M hM hNVM
  have hHMV' : _root_.CFSG.FeitThompson.hallCoreIn M = V := by
    exact hHMV
  have hidxM' : (_root_.CFSG.FeitThompson.hallCoreIn M).relIndex M = Nat.card ↥W₂ * Nat.card ↥W₁ := by
    exact hidxM
  obtain ⟨νL, φL, βL, hdataL⟩ := exists_isCoreCharData h₄ G hG3 hL hIL
  obtain ⟨νM, φM, βM, hdataM⟩ := exists_isCoreCharData h₄ G hG3 hM hIM
  have hHLU : _root_.CFSG.FeitThompson.hallCoreIn L = U :=
    h₇ G hG4 S T L U V W₁ W₂ y hsetup hIL hidxL M hM hIM hHMV' hidxM' νL φL βL hdataL
      νM φM βM hdataM
  have hnotchar := _root_.CFSG.FeitThompson.Proofs.FNI_paired_full_support_inner_not_characteristic
    h₅ h₈ h₁₀ G hG4 S T L U V W₁ W₂ y hsetup
  rw [← hHLU] at hnotchar
  exact hnotchar (by rw [Subgroup.subgroupOf_self]; infer_instance)

end OrderedPairExclusion

end

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

public section

universe u

theorem FPF_ordered_pair_exclusion
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_five_type_local_classification.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FBG_type_II_supporting_maximal_configuration.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FCH_actual_paired_support_saturation.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FCH_type_I_frobenius_coherent_family.{u})
    (h₅ : _root_.CFSG.FeitThompson.Statements.FCH_type_p_action_kernel_ratio.{u})
    (h₆ : _root_.CFSG.FeitThompson.Statements.FNI_ordered_pair_full_supporting_complement.{u})
    (h₇ : _root_.CFSG.FeitThompson.Statements.FNI_paired_supporting_kernel_collapse.{u})
    (h₈ : _root_.CFSG.FeitThompson.Statements.FNI_type_p_elementary_core_structure.{u})
    (h₉ : _root_.CFSG.FeitThompson.Statements.FPF_ordered_reciprocal_maxima_type_two.{u})
    (h₁₀ : _root_.CFSG.FeitThompson.Statements.FTS_type_II_extended_support_ti.{u}) :
    _root_.CFSG.FeitThompson.Statements.FPF_ordered_pair_exclusion.{u} :=
  CFSG.FeitThompson.OrderedPairExclusion.main h₁ h₂ h₃ h₄ h₅ h₆ h₇ h₈ h₉ h₁₀

end

end CFSG.FeitThompson.Proofs
