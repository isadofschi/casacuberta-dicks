/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/TypeIISupportingMaximalConfiguration.lean`.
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
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheLocalFrobeniusTypePredicate
public import CFSG.FeitThompson.Definitions.TheWitnessedPConfiguration
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
import CFSG.FeitThompson.Foundations.MinimalNormalSolvableElemAbelian
import CFSG.FeitThompson.Foundations.OrderDescentProperSubgroup
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
import CFSG.FeitThompson.Local.AbelianFrobeniusKernelInKernel
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CentralProductPlaneCentralizer
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
import CFSG.FeitThompson.Local.CriticalRegularComplementFixedPoints
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FittingOverlapPrimeCoreNoncyclic
import CFSG.FeitThompson.Local.FrattiniArgumentNormalSylow
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
import CFSG.FeitThompson.Local.HallCoreInSigmaCore
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.InvariantRankTwoFactorsFixedFreeCycle
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.Local.SupportingFrobeniusComplementShape
import CFSG.FeitThompson.Local.TypeIISupportingMaximumExcludesPair
import CFSG.FeitThompson.Local.TypePFixedCoreNormalizer
import CFSG.FeitThompson.OddOrder.AbelianIrreducibleEnvelopingField
import CFSG.FeitThompson.OddOrder.ChiefFactorFaithfulLinearImage
import CFSG.FeitThompson.OddOrder.ChiefFactorFixedLineDimension
import CFSG.FeitThompson.OddOrder.ChiefFactorIrreducibleComplementModule
import CFSG.FeitThompson.OddOrder.FrobeniusKernelContainsRoots
import CFSG.FeitThompson.OddOrder.IrreducibleFieldImageNormOne
import CFSG.FeitThompson.OddOrder.PConfigChiefFactorLinearModel
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
import CFSG.FeitThompson.OddOrder.PrimeDimAbelianImageTwoModels
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
import CFSG.FeitThompson.Representations.FixedFreeKernelMovingCharacterPair
import CFSG.FeitThompson.Representations.FreeCentralSectionInducedLayerIrreducible
import CFSG.FeitThompson.Representations.FreeCentralSectionTISylowRestriction
import CFSG.FeitThompson.Representations.FrobeniusKernelInductionIrreducible
import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
import CFSG.FeitThompson.Representations.OddDiagonalGroupFixedMovingDualOrbits
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
import CFSG.FeitThompson.Representations.ReducibleChiefModelEqualDegreePair
import CFSG.FeitThompson.Representations.TypeIIDerivedFrobeniusOrEqualDegreePair
import CFSG.FeitThompson.Representations.TypeISupportingGroupConfiguration
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import CFSG.FeitThompson.Statements.SignalizerTypeStatements
public import CFSG.FeitThompson.Statements.TauThirteenTypeIStatements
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
public import Mathlib.Algebra.Order.Star.Real
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.FieldDivision
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Ring.GeomSum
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

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup Pointwise

attribute [-instance] instAddCommGroupOfIsSimpleAddGroupOfIsNilpotent
open CFSG.FeitThompson
open CFSG.FeitThompson (conjSubgroup conjSubgroup_eq hallCoreIn
  hallCoreIn_eq hallCoreIn_le)
open CFSG.FeitThompson.Prep05 (IsMinimalSimpleOdd hallCoreOf
  centralizerIn IsFixedPointFreeOn)

universe u

namespace TypeIISupport

variable {G : Type*} [Group G]

theorem sup_eq_of_coe_mul_coe_eq {L A B : Subgroup G} (hA : A ≤ L) (hB : B ≤ L)
    (h : (A : Set G) * (B : Set G) = (L : Set G)) : A ⊔ B = L := by
  refine le_antisymm (sup_le hA hB) fun x hx => ?_
  rw [← SetLike.mem_coe, ← h] at hx
  obtain ⟨a, ha, b, hb, rfl⟩ := hx
  exact mul_mem (le_sup_left (a := A) (b := B) ha) (le_sup_right (a := A) (b := B) hb)

theorem isInternalSemidirectProduct_of_coe_mul_coe_eq {L A B : Subgroup G}
    (hAnorm : (A.subgroupOf L).Normal)
    (hmul : (A : Set G) * (B : Set G) = (L : Set G)) (hdisj : A ⊓ B = ⊥) :
    FreeCore.IsInternalSemidirectProduct L A B where
  sup_eq := sup_eq_of_coe_mul_coe_eq (left_le_of_coe_mul_coe_eq hmul)
    (right_le_of_coe_mul_coe_eq hmul) hmul
  le_normalizer := by
    have := hAnorm
    exact Subgroup.le_normalizer_of_normal_subgroupOf (left_le_of_coe_mul_coe_eq hmul)
  disjoint := disjoint_iff.2 hdisj

theorem disjoint_subgroupOf {A B L : Subgroup G} (h : A ⊓ B = ⊥) :
    Disjoint (A.subgroupOf L) (B.subgroupOf L) := by
  rw [Subgroup.disjoint_def]
  intro x hx hx'
  rw [Subgroup.mem_subgroupOf] at hx hx'
  exact Subtype.ext (Subgroup.disjoint_def.1 (disjoint_iff.2 h) hx hx')

theorem hallCoreIn_ne_bot_of_bot_lt {L : Subgroup G} (h : ⊥ < hallCore ↥L) :
    hallCoreIn L ≠ ⊥ := by
  rw [hallCoreIn_eq]
  intro hc
  exact h.ne ((Subgroup.map_eq_bot_iff_of_injective _ L.subtype_injective).1 hc).symm

theorem natCard_hallCore_eq_natCard_hallCoreIn (L : Subgroup G) :
    Nat.card ↥(hallCore ↥L) = Nat.card ↥(hallCoreIn L) := by
  rw [hallCoreIn_eq, Subgroup.card_map_of_injective L.subtype_injective]

theorem conjSubgroup_eq_conj_smul (Y : Subgroup G) (y : G) :
    conjSubgroup Y y = MulAut.conj y⁻¹ • Y := by
  rw [conjSubgroup_eq, conj_smul_eq_map_conj]

theorem le_hallCore_of_frobenius {L H E U B : Subgroup G} [Finite G] [Group.IsSolvable ↥L]
    (hHL : H ≤ L) (hUL : U ≤ L) (hBL : B ≤ L)
    (hHnorm : (H.subgroupOf L).Normal) [IsMulCommutative ↥U]
    (hmul : (H : Set G) * (E : Set G) = (L : Set G)) (hdisj : H ⊓ E = ⊥)
    (hHall : (Nat.card ↥H).Coprime (H.relIndex L))
    (hfree : ∀ e ∈ E, e ≠ 1 → H ⊓ centralizer ({e} : Set G) = ⊥)
    (hHne : H ≠ ⊥) (hUne : U ≠ ⊥) (hBne : B ≠ ⊥)
    (hBU : B ≤ normalizer (U : Set G)) (hUB : U ⊓ B = ⊥)
    (hCU : ∀ b ∈ B, b ≠ 1 → U ⊓ centralizer ({b} : Set G) = ⊥)
    (hcop : (Nat.card ↥H).Coprime (Nat.card ↥B)) :
    U ≤ H := by
  have _i : (H.subgroupOf L).Normal := hHnorm
  have _j : IsMulCommutative ↥(U.subgroupOf L) := isMulCommutative_subgroupOf_of_le hUL ‹_›
  have hidx : (H.subgroupOf L).index = H.relIndex L := rfl
  refine le_of_subgroupOf_le_subgroupOf hUL
    (le_of_isMulCommutative_of_coprime_natCard (E := E.subgroupOf L) (B := B.subgroupOf L)
      (isComplement'_subgroupOf_of_coe_mul_coe_eq hmul hdisj) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_)
  · rw [hidx, natCard_subgroupOf_of_le' hHL]; exact hHall
  · exact free_subgroupOf hHL hfree
  · exact subgroupOf_ne_bot hHL hHne
  · exact subgroupOf_ne_bot hUL hUne
  · exact subgroupOf_ne_bot hBL hBne
  · exact le_normalizer_subgroupOf hBU
  · exact disjoint_subgroupOf hUB
  · exact free_subgroupOf hUL hCU
  · rw [natCard_subgroupOf_of_le' hHL, natCard_subgroupOf_of_le' hBL]; exact hcop

end TypeIISupport

open TypeIISupport

theorem FBG_type_II_supporting_maximal_configuration
    (h₁ : Statements.FCH_type_p_action_kernel_ratio.{u})
    (h₂ : Statements.FNI_type_p_elementary_core_structure.{u})
    (h₃ : Statements.FPF_type_I_frobenius.{u})
    (h₄ : Statements.FTS_sigma_prime_separation.{u}) :
    Statements.FBG_type_II_supporting_maximal_configuration.{u} := by
  intro G _ _ hG M T U V W₁ W₂ hM hT hMT hcM hcT hII hcyc hMT' hcover L hL hNU
    P Q H hP hQ hH p q hp hq
  have hsimple := hG.isSimpleGroup
  have hG' : IsMinimalSimpleOdd G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hG'' : CFSG.FeitThompson.Prep09.IsMinimalSimpleOddOrder G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hsolvL : Group.IsSolvable ↥L := hG.isSolvable_of_ne_top L hL.1
  obtain ⟨-, hneT, hIL⟩ := FBG_type_II_supporting_maximum_excludes_pair.{u} h₂ G hG
    M T U V W₁ W₂ hM hT hMT hcM hcT hII hcyc hMT' hcover L hL hNU P Q H hP hQ hH p q hp hq
  obtain ⟨-, hpp, hqp, -, -, hpq, hUne, hUcomm, -, hsdU, -, hffpU, -, -, -, -, -, -, -, -, -, -,
    -, -⟩ := h₂ G hG' M U W₁ W₂ hM hcM p q hp hq
  obtain ⟨-, -, -, -, -, -, -, -, -, -, -, -, hmodT, hQcard, -, -, -, -, -, -, -, -, -, -⟩ :=
    h₂ G hG' T V W₂ W₁ hT hcT q p hq hp
  obtain ⟨E, hEL, hEne, hsdL, hffpL⟩ := h₃ G hG' L hL hIL
  have hHL : H ≤ L := hH ▸ hallCoreIn_le L
  have hHne : H ≠ ⊥ := hH ▸ hallCoreIn_ne_bot_of_bot_lt hIL.bot_lt_hallCore
  have hHnorm : (H.subgroupOf L).Normal := hH ▸ normal_subgroupOf_hallCoreOf L
  have hsdL' : FreeCore.IsInternalSemidirectProduct L H E := hH ▸ hsdL
  have hfreeL : ∀ e ∈ E, e ≠ 1 → H ⊓ centralizer ({e} : Set G) = ⊥ := fun e he he1 =>
    hH ▸ inf_centralizer_singleton_eq_bot_of_isFixedPointFreeOn hffpL he he1
  have hHall : (Nat.card ↥H).Coprime (H.relIndex L) :=
    hH ▸ coprime_natCard_relIndex_hallCoreIn L
  have hHnil : Group.IsNilpotent ↥H := hH ▸ isNilpotent_hallCoreIn L
  have hQcard' : Nat.card ↥Q = q ^ p := hQ ▸ hQcard
  have hqT : q ∈ sigmaPrimes T := by
    refine mem_sigmaPrimes_of_dvd_natCard_hallCore hT hqp ?_
    rw [natCard_hallCore_eq_natCard_hallCoreIn, ← hQ, hQcard']
    exact dvd_pow_self q hpp.pos.ne'
  have hTL : ∀ g : G, T ≠ CFSG.FeitThompson.Prep09.conjSub g L := by
    intro g hg
    have hg' : T = conjSubgroup L g := hg
    exact hneT g⁻¹ (by rw [hg', conjSubgroup_conjSubgroup_inv])
  have hsep := h₄ G hG'' L T hL hT hTL
  have hqL : q ∉ sigmaPrimes L := by
    intro hc
    rw [Set.eq_empty_iff_forall_notMem] at hsep
    exact hsep q ⟨hc, hqT⟩
  have hHq : (Nat.card ↥H).Coprime q := by
    refine Nat.Coprime.symm ((Nat.Prime.coprime_iff_not_dvd hqp).2 fun hdvd => hqL ?_)
    refine mem_sigmaPrimes_of_dvd_natCard_hallCore hL hqp ?_
    rw [natCard_hallCore_eq_natCard_hallCoreIn, ← hH]
    exact hdvd
  have hUL : U ≤ L := Subgroup.le_normalizer.trans hNU
  have hW₁U : W₁ ≤ normalizer (U : Set G) := hsdU.right_le.trans hsdU.le_normalizer
  have hW₁L : W₁ ≤ L := hW₁U.trans hNU
  have hUH : U ≤ H :=
    le_hallCore_of_frobenius hHL hUL hW₁L hHnorm hsdL'.coe_eq_mul.symm hsdL'.inf_eq_bot hHall
      hfreeL hHne hUne hcM.ne_bot_W₁ hW₁U hsdU.inf_eq_bot
      (fun w hw hw1 => inf_centralizer_singleton_eq_bot_of_isFixedPointFreeOn hffpU hw hw1)
      (hq ▸ hHq)
  refine ⟨hIL, ⟨E, hEne, hsdL', hfreeL⟩, hUH, ?_⟩
  obtain ⟨hnormW₁, hcentW₁, hsdQW₂⟩ := FBG_type_p_fixed_core_normalizer.{u} h₁ h₂ G hG T V W₂ W₁
    hT hcT
  have hQdef : hallCoreIn T = Q := hQ.symm
  have hsdQ : FreeCore.IsInternalSemidirectProduct (Q ⊔ W₂) Q W₂ := hQdef ▸ hsdQW₂
  have hNmul : (Q : Set G) * (W₂ : Set G) = ((normalizer (W₁ : Set G) : Subgroup G) : Set G) := by
    rw [hnormW₁, hcentW₁, hQdef]
  have hNeq : normalizer (W₁ : Set G) = Q ⊔ W₂ := by
    refine SetLike.coe_injective ?_
    rw [← hNmul, hsdQ.coe_eq_mul]
  have hQnorm : (Q.subgroupOf (normalizer (W₁ : Set G))).Normal := by
    rw [hNeq]; exact hsdQ.normal_subgroupOf
  obtain ⟨V₀, _, _, -, ⟨e⟩⟩ := hmodT
  have hQea : IsElementaryAbelian q Q :=
    hQdef ▸ isElementaryAbelian_of_mulEquiv_multiplicative e
  have hW₁Q : W₁ ≤ Q := hQdef ▸ hcT.le_hallCore_W₂
  rcases supporting_frobenius_complement_shape (G := G) (p := p) (q := q) hpp hqp hpq
      hQea hp.symm (odd_natCard_subgroup hG.odd_natCard L) hHne hEne hHL hEL hHnorm
      hsdL'.coe_eq_mul.symm hsdL'.inf_eq_bot hHnil hHall hfreeL (le_inf hW₁L hW₁Q) hq.symm hHq
      hNmul hsdQ.inf_eq_bot hQnorm with
    ⟨hmul, hdisj⟩ | ⟨y, hy, hmul, hdisj⟩
  · exact Or.inl (isInternalSemidirectProduct_of_coe_mul_coe_eq hHnorm hmul hdisj)
  · refine Or.inr ⟨y, hy, ?_⟩
    rw [conjSubgroup_eq_conj_smul]
    exact isInternalSemidirectProduct_of_coe_mul_coe_eq hHnorm hmul hdisj

end

end CFSG.FeitThompson.Proofs
