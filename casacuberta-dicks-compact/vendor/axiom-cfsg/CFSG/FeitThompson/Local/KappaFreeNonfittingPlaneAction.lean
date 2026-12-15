/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/KappaFreeNonfittingPlaneAction.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AdmissibleCoprimeActionQuadruple
public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.DadeData
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TauTwoPrimes
public import CFSG.FeitThompson.Definitions.TheThreeTauPrimeSets
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
import CFSG.FeitThompson.Local.AbelianAmbientRegularFirstFactorCentral
import CFSG.FeitThompson.Local.AbelianPlaneCentralizerNoncentralOrbit
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CharacteristicCriticalSubgroup
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FittingModuleHyperplaneDecomposition
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.InvariantRankTwoFactorsFixedFreeCycle
import CFSG.FeitThompson.Local.KappaFreeNonfittingDisplacementSupport
import CFSG.FeitThompson.Local.KappaResidualInPrescribedComplement
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
import CFSG.FeitThompson.Local.NonabelianAmbientPrimeKernelComplement
import CFSG.FeitThompson.Local.NonabelianAmbientSingleRankTwoPrime
import CFSG.FeitThompson.Local.NonabelianAmbientSylowCentralizingKernel
import CFSG.FeitThompson.Local.PLengthOneNormalComplementElementSubgroup
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
import CFSG.FeitThompson.Local.PLengthOneSubgroupInheritance
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
import CFSG.FeitThompson.Local.PrimeCentralizerTransitiveHyperplanes
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SigmaComplementThreeHallFactors
import CFSG.FeitThompson.Local.SinglePrimeOrbitFixedLine
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.Local.TauOneAndDerivedComplementFixedCore
import CFSG.FeitThompson.Local.TauTwoAbelianSylowPropagation
import CFSG.FeitThompson.Local.TwoBetaFixedCoresHallPosition
import CFSG.FeitThompson.Local.TwoQuadraticElementsPrimePowerAutomorphisms
import CFSG.FeitThompson.Local.UniqueMaximalOvergroupCentralizerTauOneThree
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
import CFSG.FeitThompson.Representations.PrimeCentralTorsionCharacteristic
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
import CFSG.FeitThompson.Statements.TauThirteenTypeIStatements
public import CFSG.FeitThompson.Statements.TypeIIIIVExclusionStatements
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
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
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.Int.Order.Units
public import Mathlib.Data.Matrix.Mul
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.GCD.BigOperators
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
public import Mathlib

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open CFSG.FeitThompson _root_.Subgroup Pointwise

universe u

theorem FTS_kappa_free_nonfitting_plane_action
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FBG_tau_two_full_central_hall.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FNI_nonabelian_ambient_unique_nonregular_line.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_complement_normalizer.{u})
    (h₅ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_core_disjoint.{u})
    (h₆ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₇ : _root_.CFSG.FeitThompson.Statements.FPL_global_sylow_normalizer_derived.{u})
    (h₈ : _root_.CFSG.FeitThompson.Statements.FPL_low_rank_sylow_central_product.{u})
    (h₉ : _root_.CFSG.FeitThompson.Statements.FTS_proper_subgroup_p_length_one.{u}) :
    _root_.CFSG.FeitThompson.Statements.FTS_kappa_free_nonfitting_plane_action.{u} := by
  intro G _ _ hG q M E Q hc
  have hsimple : IsSimpleGroup G := hG.isSimpleGroup
  have hM : IsCoatom M := hc.isCoatom
  have hEM : E ≤ M := hc.le_of_E
  have hsd := hc.isInternalSemidirectProduct
  have hqp : q.Prime := hc.prime
  have hQE : Q ≤ E := hc.le_of_Q
  have hQcard : Nat.card ↥Q = q := hc.natCard_Q
  have hGosm : _root_.CFSG.FeitThompson.IsOddSimpleMinimal G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable⟩
  have hGfbg : CFSG.FeitThompson.IsFBGAmbient G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable⟩
  have hsc : _root_.CFSG.FeitThompson.IsSigmaComplement M E := ⟨hM, hsd⟩
  obtain ⟨hqτ₁, hSQ, hDne, -, hDnormM, hDQself, hDQbot, hDS, hτ₂mem⟩ :=
    FTS_kappa_free_nonfitting_displacement_support h₁ h₄ h₆ h₇ h₉ G hG q M E Q hc
  have hDE : (⁅E, Q⁆ : Subgroup G) ≤ E :=
    commutator_le_left_of_le_normalizer (hQE.trans le_normalizer)
  have hDM : (⁅E, Q⁆ : Subgroup G) ≤ M := hDE.trans hEM
  have hMnormD : M ≤ normalizer ((⁅E, Q⁆ : Subgroup G) : Set G) :=
    le_normalizer_of_normal_subgroupOf hDM hDnormM
  have hEnormD : E ≤ normalizer ((⁅E, Q⁆ : Subgroup G) : Set G) := hEM.trans hMnormD
  have hDcard1 : Nat.card ↥(⁅E, Q⁆ : Subgroup G) ≠ 1 := fun h => hDne (Subgroup.card_eq_one.1 h)
  obtain ⟨p, hp, hpD⟩ := Nat.exists_prime_and_dvd hDcard1
  have hpτ₂ : p ∈ tauTwoPrimes M :=
    hτ₂mem p (Nat.mem_primeFactors.2 ⟨hp, hpD, Nat.card_pos.ne'⟩)
  have hpσ : p ∉ sigmaPrimes M := notMem_sigmaPrimes_of_mem_tauTwoPrimes hpτ₂
  have hpq : p ≠ q := by
    intro hpq
    have h1 := elementaryAbelianPRank_eq_one_of_mem_tau1Primes hqτ₁
    have h2 := elementaryAbelianPRank_eq_two_of_mem_tauTwoPrimes hpτ₂
    rw [hpq, h1] at h2
    omega
  have : Fact p.Prime := ⟨hp⟩
  obtain ⟨A, hAE, hAplane⟩ := exists_plane_le_of_isInternalSemidirectProduct hpτ₂ hsd
  have hAM : A ≤ M := hAE.trans hEM
  have hAcard : Nat.card ↥A = p ^ 2 := hAplane.natCard'
  have hAab : IsMulCommutative ↥A := by
    obtain ⟨e⟩ := hAplane
    exact ⟨⟨fun a b => e.injective (by rw [map_mul, map_mul, mul_comm])⟩⟩
  have hosA : _root_.CFSG.FeitThompson.IsOutsideSigmaPlane p M A := ⟨hM, hp, hpσ, hAM, hAplane⟩
  have hEnormA : E ≤ normalizer (A : Set G) := (h₄ G hGosm p M A E hosA hsc hAE).1
  have hnonab : ∃ S : Sylow p G, ¬ IsMulCommutative ↥(S : Subgroup G) := by
    by_contra hcon
    push Not at hcon
    have hEne : E ≠ ⊤ := fun h => hM.1 (top_le_iff.1 (h ▸ hEM))
    have hsolvE : Group.IsSolvable ↥E := hG.isSolvable E hEne
    obtain ⟨F₁, F₂, F₃, hsplit, -⟩ := FNI_sigma_complement_three_factors h₁ G hGosm M E hsc
    have hQpi : IsPiSubgroup (tau1Primes M) (Q.subgroupOf E) :=
      isPiSubgroup_subgroupOf_of_natCard_prime hQE hqp hQcard hqτ₁
    obtain ⟨E₁, hE₁E, hQE₁, hE₁hall⟩ := exists_isHallPiSubgroup_tau1_ge (M := M) hQE hQpi
    obtain ⟨c, hcE, hconj⟩ :=
      exists_mem_conj_smul_eq_of_isHallPiSubgroupOf (π := tau1Primes M) hsolvE
        ⟨hsplit.le_E₁, hsplit.isHall_E₁⟩ ⟨hE₁E, hE₁hall⟩
    have hcEself : MulAut.conj c • E = E := conj_smul_eq_self_of_mem hcE
    have hdec : CFSG.FeitThompson.IsTauHallDecomposition
        M E E₁ (MulAut.conj c • F₂) (MulAut.conj c • F₃)
        ((MulAut.conj c • F₂) ⊔ (MulAut.conj c • F₃)) := by
      refine ⟨hE₁E, conj_smul_le_of_le hsplit.le_E₂ ⟨c, hcE⟩,
        conj_smul_le_of_le hsplit.le_E₃ ⟨c, hcE⟩, hE₁hall,
        (isHallPiSubgroupOf_conj_smul ⟨hsplit.le_E₂, hsplit.isHall_E₂⟩ hcE).2,
        (isHallPiSubgroupOf_conj_smul ⟨hsplit.le_E₃, hsplit.isHall_E₃⟩ hcE).2, ?_, ?_, rfl⟩
      · have h := isInternalSemidirectProduct_conj_smul hsplit.outer c
        rwa [hcEself, Subgroup.smul_sup, hconj] at h
      · have h := isInternalSemidirectProduct_conj_smul hsplit.inner c
        rwa [Subgroup.smul_sup, hconj] at h
    obtain ⟨S, hAS⟩ := (IsPGroup.of_card hAcard : IsPGroup p ↥A).exists_le_sylow
    have hAsetup : CFSG.FeitThompson.IsAbelianAmbientSetup
        M p A E (S : Subgroup G) :=
      ⟨hM, hp, hpσ, hAM, hAplane, hEM, hsd, hAE, hcon S, ⟨S, rfl⟩, hAS⟩
    have hQcentre := FBG_abelian_ambient_regular_first_factor_central h₁ h₂ h₄ h₆ h₇ h₉ G hGfbg
      M p A E (S : Subgroup G) E₁ (MulAut.conj c • F₂) (MulAut.conj c • F₃)
      ((MulAut.conj c • F₂) ⊔ (MulAut.conj c • F₃)) hAsetup hdec q hqp Q hQE₁ hQcard hSQ
    rw [centreIn_eq] at hQcentre
    exact hDne (commutator_eq_bot_iff_le_centralizer.2
      (Subgroup.le_centralizer_iff.1 (hQcentre.trans inf_le_right)))
  obtain ⟨Sn, hSn⟩ := hnonab
  have _inst : Fintype G := Fintype.ofFinite G
  have hamb : CFSG.FeitThompson.Prep03.IsAmbient G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable⟩
  have hsetup03 : CFSG.FeitThompson.Prep03.IsPlaneSetup G p M A E :=
    ⟨hamb, hM, hp, hpσ, hAM, isPlane_of_isElementaryAbelianPlane hAplane,
      isSemidirect_of_isInternalSemidirectProduct hsd, hAE⟩
  have hnonab03 : ∃ R : Subgroup G,
      CFSG.FeitThompson.Prep03.IsSylowTop p R ∧
        ¬ IsMulCommutative ↥R :=
    ⟨(Sn : Subgroup G), Sn.card_eq_multiplicity, hSn⟩
  have hτ₂eq : tauTwoPrimes M = {p} :=
    FNI_nonabelian_ambient_single_rank_two_prime h₄ h₆ h₇ h₉ G hamb p M A E hsetup03 hnonab03
  have hnonab4 : ∃ R : Subgroup G,
      _root_.CFSG.FeitThompson.IsSylowSubgroup p R ∧ ¬ IsMulCommutative ↥R :=
    ⟨(Sn : Subgroup G), ⟨Sn, rfl⟩, hSn⟩
  obtain ⟨k, hDcardk⟩ : ∃ k, Nat.card ↥(⁅E, Q⁆ : Subgroup G) = p ^ k := by
    refine ⟨(Nat.card ↥(⁅E, Q⁆ : Subgroup G)).primeFactorsList.length,
      Nat.eq_prime_pow_of_unique_prime_dvd Nat.card_pos.ne' ?_⟩
    intro d hd hdvd
    have hmem := hτ₂mem d (Nat.mem_primeFactors.2 ⟨hd, hdvd, Nat.card_pos.ne'⟩)
    rw [hτ₂eq] at hmem
    simpa using hmem
  have hApgE : IsPGroup p ↥(A.subgroupOf E) :=
    IsPGroup.of_card (n := 2) (by rw [Nat.card_congr (subgroupOfEquivOfLe hAE).toEquiv, hAcard])
  obtain ⟨S, hAS⟩ := hApgE.exists_le_sylow
  have hDnE : ((⁅E, Q⁆ : Subgroup G).subgroupOf E).Normal :=
    normal_subgroupOf_of_le_normalizer hDE hEnormD
  have hDpE : IsPGroup p ↥((⁅E, Q⁆ : Subgroup G).subgroupOf E) :=
    IsPGroup.of_card (by rw [Nat.card_congr (subgroupOfEquivOfLe hDE).toEquiv, hDcardk])
  have hDS' : (⁅E, Q⁆ : Subgroup G).subgroupOf E ≤ (S : Subgroup ↥E) :=
    hDpE.le_sylow_of_normal S
  have hAP : A ≤ (S : Subgroup ↥E).map E.subtype := by
    rw [← Subgroup.map_subgroupOf_eq_of_le hAE]
    exact Subgroup.map_mono hAS
  have hDP : (⁅E, Q⁆ : Subgroup G) ≤ (S : Subgroup ↥E).map E.subtype := by
    rw [← Subgroup.map_subgroupOf_eq_of_le hDE]
    exact Subgroup.map_mono hDS'
  have hPsyl : _root_.CFSG.FeitThompson.IsSylowIn p E ((S : Subgroup ↥E).map E.subtype) :=
    ⟨S, rfl⟩
  obtain ⟨-, hPcent⟩ :=
    FNI_nonabelian_ambient_sylow_centralizing_kernel h₁ h₃ h₄ h₅ h₆ h₈ G hGosm p M A E hosA hsc
      hAE hnonab4 ((S : Subgroup ↥E).map E.subtype) hPsyl hAP
  obtain ⟨A₀, -, hA₀card, -, -, hA₀eq, -, -⟩ := h₃ G hGosm p M A E hosA hsc hAE hnonab4
  have hA₀cardp :
      Nat.card ↥(A ⊓ centralizer ((sigmaCore M : Subgroup G) : Set G)) = p := by
    rw [← hA₀eq]; exact hA₀card
  have hDcentS : (⁅E, Q⁆ : Subgroup G) ≤ centralizer ((sigmaCore M : Subgroup G) : Set G) :=
    commutator_eq_bot_iff_le_centralizer.1 hDS
  have hDA₀ : (⁅E, Q⁆ : Subgroup G) ≤ A ⊓ centralizer ((sigmaCore M : Subgroup G) : Set G) := by
    rw [← hPcent]; exact le_inf hDP hDcentS
  have hDcardp : Nat.card ↥(⁅E, Q⁆ : Subgroup G) = p := by
    have hdvd : Nat.card ↥(⁅E, Q⁆ : Subgroup G) ∣ p :=
      hA₀cardp ▸ Subgroup.card_dvd_of_le hDA₀
    rcases (Nat.dvd_prime hp).1 hdvd with h | h
    · exact absurd h hDcard1
    · exact h
  have hDeq : (⁅E, Q⁆ : Subgroup G) = A ⊓ centralizer ((sigmaCore M : Subgroup G) : Set G) :=
    Subgroup.eq_of_le_of_card_ge hDA₀ (le_of_eq (hA₀cardp.trans hDcardp.symm))
  have hDA : (⁅E, Q⁆ : Subgroup G) ≤ A := le_trans (le_of_eq hDeq) inf_le_left
  have hAQeq : (⁅A, Q⁆ : Subgroup G) = ⁅E, Q⁆ :=
    le_antisymm (Subgroup.commutator_mono hAE le_rfl)
      (by rw [← hDQself]; exact Subgroup.commutator_mono hDA le_rfl)
  have hQnormA : Q ≤ normalizer (A : Set G) := hQE.trans hEnormA
  have hcop : (Nat.card ↥Q).Coprime (Nat.card ↥A) := by
    rw [hQcard, hAcard]
    exact Nat.Coprime.pow_right _ ((Nat.coprime_primes hqp hp).2 (Ne.symm hpq))
  have hsup : (A ⊓ centralizer (Q : Set G)) ⊔ ⁅A, Q⁆ = A :=
    sup_inf_centralizer_commutator_eq_of_le_normalizer hAab hQnormA hcop
  have hinf : (A ⊓ centralizer (Q : Set G)) ⊓ ⁅A, Q⁆ = ⊥ := by
    refine le_antisymm (le_trans ?_ (le_of_eq hDQbot)) bot_le
    rw [hAQeq]
    exact le_inf inf_le_right (le_trans inf_le_left inf_le_right)
  have hnormIn : A ≤ normalizer ((A ⊓ centralizer (Q : Set G) : Subgroup G) : Set G) :=
    le_trans (le_trans (Subgroup.le_centralizer (H := A))
      (Subgroup.centralizer_le (SetLike.coe_subset_coe.2 inf_le_left)))
      (Subgroup.centralizer_le_normalizer _)
  have hcompl := isComplement'_subgroupOf' (E := A) inf_le_left (hAQeq ▸ hDA) hnormIn hsup hinf
  have hcards := hcompl.card_mul_card
  rw [Nat.card_congr (subgroupOfEquivOfLe (inf_le_left :
      A ⊓ centralizer (Q : Set G) ≤ A)).toEquiv,
    Nat.card_congr (subgroupOfEquivOfLe (hAQeq ▸ hDA :
      (⁅A, Q⁆ : Subgroup G) ≤ A)).toEquiv, hAQeq, hDcardp, hAcard] at hcards
  have hCAQ : Nat.card ↥(A ⊓ centralizer (Q : Set G)) = p := by
    have hp0 : 0 < p := hp.pos
    have : Nat.card ↥(A ⊓ centralizer (Q : Set G)) * p = p * p := by
      rw [hcards]; ring
    exact Nat.eq_of_mul_eq_mul_right hp0 this
  exact ⟨p, hp, hpq, hτ₂eq, A, hAE, hAplane, ⟨Sn, hSn⟩, hDeq, hDcardp, hAQeq, hCAQ,
    hAQeq ▸ hDne⟩

end

end CFSG.FeitThompson.Proofs
