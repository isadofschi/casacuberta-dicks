/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/NonTIFittingNilpotentCoreBetaExclusion.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.RawFittingSubgroupConstruction
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheLocalFrobeniusTypePredicate
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
import CFSG.FeitThompson.Foundations.MinimalNormalSolvableElemAbelian
import CFSG.FeitThompson.Foundations.NilpotentSylowNormalCharacteristic
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
import CFSG.FeitThompson.Foundations.PrimeCoreLargestNormalPSubgroup
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
import CFSG.FeitThompson.Local.AbelianSylowNormalPrimeCentralizerFitting
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
import CFSG.FeitThompson.Local.BetaCoreHallQuotient
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CentralProductPlaneCentralizer
public import CFSG.FeitThompson.Local.CharacteristicCriticalSubgroup
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
import CFSG.FeitThompson.Local.ExceptionalInvariantSylowSeparation
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FittingOverlapPrimeCoreNoncyclic
import CFSG.FeitThompson.Local.FrattiniArgumentNormalSylow
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.InvariantRankTwoFactorsFixedFreeCycle
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
import CFSG.FeitThompson.Local.NormalBetaSylowControlsFittingPrimes
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.ThreePrimeComplementDecomposition
import CFSG.FeitThompson.OddOrder.AbelianIrreducibleEnvelopingField
import CFSG.FeitThompson.OddOrder.ChiefFactorFaithfulLinearImage
import CFSG.FeitThompson.OddOrder.ChiefFactorFixedLineDimension
import CFSG.FeitThompson.OddOrder.ChiefFactorIrreducibleComplementModule
import CFSG.FeitThompson.OddOrder.IrreducibleFieldImageNormOne
import CFSG.FeitThompson.OddOrder.MaximalSubgroupsSelfNormalizing
import CFSG.FeitThompson.OddOrder.PConfigChiefFactorLinearModel
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
import CFSG.FeitThompson.OddOrder.PrimeDimAbelianImageTwoModels
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.OddOrder.SharedSylowNormalizedByIntersection
import CFSG.FeitThompson.OddOrder.SigmaCentralizerTransitivity
import CFSG.FeitThompson.Representations.ChiefActionKernelNormalQuotientLayers
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
import CFSG.FeitThompson.Representations.FixedFreeKernelMovingCharacterPair
import CFSG.FeitThompson.Representations.FrobeniusKernelInductionIrreducible
import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
import CFSG.FeitThompson.Representations.OddCyclicFactorOrders
import CFSG.FeitThompson.Representations.OddDiagonalGroupFixedMovingDualOrbits
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
import CFSG.FeitThompson.Representations.ReducibleChiefModelEqualDegreePair
import CFSG.FeitThompson.Representations.TypeIIDerivedFrobeniusOrEqualDegreePair
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
import CFSG.FeitThompson.Statements.TypeIIIIVExclusionStatements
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
public import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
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

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup Pointwise _root_.CFSG.FeitThompson

universe u

variable {G : Type u} [Group G] [Finite G] {M X Y : Subgroup G} {g : G} {p : ℕ}

theorem isNilpotent_sigmaCore_of_isFittingOverlapSetup
    (h₂ : _root_.CFSG.FeitThompson.Statements.FBG_nonnilpotent_sigma_core_hall_structure.{u})
    (hG : IsFBGAmbient G) (hsetup : IsFittingOverlapSetup M X g) :
    Group.IsNilpotent ↥(sigmaCore M) := by
  by_contra hnil
  obtain ⟨-, -, -, -, -, -, -, -, -, -, hTI⟩ := h₂ G hG M hsetup.isCoatom hnil
  obtain ⟨⟨x, hxX⟩, hx1⟩ := Subgroup.ne_bot_iff_exists_ne_one.1 hsetup.ne_bot
  have hx1' : x ≠ 1 := by simpa using hx1
  rw [hsetup.eq] at hxX
  obtain ⟨hxF, hxc⟩ := hxX
  obtain ⟨y, hyF, hyx⟩ := mem_conjSubgroup.1 hxc
  have hy1 : y ≠ 1 := by
    intro h
    rw [h] at hyx
    simp only [mul_one, inv_mul_cancel] at hyx
    exact hx1' hyx.symm
  have hmem : x ∈ sharp (mixedFitting M) ∩ conjSet (sharp (mixedFitting M)) g :=
    ⟨⟨hxF, hx1'⟩, ⟨y, ⟨hyF, hy1⟩, hyx⟩⟩
  rw [hTI g hsetup.notMem] at hmem
  exact hmem

theorem isCyclic_map_pCore_of_notMem_sigmaPrimes (hp : p.Prime) (hpσ : p ∉ sigmaPrimes M)
    (hprod : IsInternalDirectProduct (mixedFitting M) (sigmaCore M) Y) (hYcyc : IsCyclic ↥Y) :
    IsCyclic ↥((pCore p ↥M).map M.subtype) := by
  have := Fact.mk hp
  have hOpF : (pCore p ↥M).map M.subtype ≤ mixedFitting M := by
    rw [mixedFitting_eq]
    exact Subgroup.map_mono
      (le_fittingRaw_of_isPGroup hp (pCore_normal p ↥M) (isPGroup_pCore hp ↥M))
  have hOpP : IsPGroup p ↥((pCore p ↥M).map M.subtype) :=
    (isPGroup_pCore hp ↥M).of_equiv (Subgroup.equivMapOfInjective _ _ M.subtype_injective)
  have hpS : ¬ p ∣ Nat.card ↥(sigmaCore M) := fun hd =>
    hpσ (isPiSubgroup_iff.1 (isPiSubgroup_sigmaCore M) p
      (Nat.mem_primeFactors.2 ⟨hp, hd, Nat.card_pos.ne'⟩))
  have hfac : (Nat.card ↥(mixedFitting M)).factorization p = (Nat.card ↥Y).factorization p := by
    rw [hprod.card_eq_mul, Nat.factorization_mul Nat.card_pos.ne' Nat.card_pos.ne']
    simp [Nat.factorization_eq_zero_of_not_dvd hpS]
  obtain ⟨Q⟩ : Nonempty (Sylow p ↥Y) := inferInstance
  have hQcard : Nat.card ↥((Q : Subgroup ↥Y).map Y.subtype)
      = p ^ (Nat.card ↥(mixedFitting M)).factorization p := by
    rw [Subgroup.card_map_of_injective Y.subtype_injective, Q.card_eq_multiplicity, hfac]
  have hQY : (Q : Subgroup ↥Y).map Y.subtype ≤ Y := Subgroup.map_subtype_le _
  have hle : (pCore p ↥M).map M.subtype ≤ (Q : Subgroup ↥Y).map Y.subtype :=
    le_of_isPGroup_le_nilpotent (H := mixedFitting M)
      (mixedFitting_eq M ▸ isNilpotent_map_fittingRaw M) (hQY.trans hprod.right_le) hQcard
      hOpF hOpP
  exact isCyclic_of_le_of_isCyclic (hle.trans hQY) hYcyc

theorem mem_sigmaPrimes_of_mem_primeFactors_of_isFittingOverlapSetup (hG : IsFBGAmbient G)
    (hsetup : IsFittingOverlapSetup M X g)
    (hprod : IsInternalDirectProduct (mixedFitting M) (sigmaCore M) Y) (hYcyc : IsCyclic ↥Y)
    (hp : p ∈ (Nat.card ↥X).primeFactors) : p ∈ sigmaPrimes M := by
  have := hG.isSimpleGroup
  by_contra hpσ
  have hpp : p.Prime := Nat.prime_of_mem_primeFactors hp
  refine not_isCyclic_map_pCore_of_dvd_natCard_inf_fittingRaw_conj hG.not_isMulCommutative
    hsetup.isCoatom hsetup.notMem hpp ?_
    (isCyclic_map_pCore_of_notMem_sigmaPrimes hpp hpσ hprod hYcyc)
  have hXeq : ((fittingRaw ↥M).map M.subtype ⊓
      ((fittingRaw ↥M).map M.subtype).map (MulAut.conj g⁻¹ : G →* G) : Subgroup G) = X := by
    rw [hsetup.eq, mixedFitting_eq, conjSubgroup_eq]
  rw [hXeq]
  exact Nat.dvd_of_mem_primeFactors hp

theorem le_sigmaCore_of_isFittingOverlapSetup (hG : IsFBGAmbient G)
    (hsetup : IsFittingOverlapSetup M X g)
    (hHall : IsHallPiSubgroup (sigmaPrimes M) ((sigmaCore M).subgroupOf M))
    (hprod : IsInternalDirectProduct (mixedFitting M) (sigmaCore M) Y) (hYcyc : IsCyclic ↥Y) :
    X ≤ sigmaCore M := by
  have hXM : X ≤ M := hsetup.le.trans (mixedFitting_le M)
  have hpiX : IsPiSubgroup (sigmaPrimes M) (X.subgroupOf M) := by
    rw [isPiSubgroup_iff, natCard_subgroupOf_of_le' hXM]
    exact fun p hp =>
      mem_sigmaPrimes_of_mem_primeFactors_of_isFittingOverlapSetup hG hsetup hprod hYcyc hp
  have hle := Subgroup.map_mono (f := M.subtype) (hHall.le_of_isPiSubgroup hpiX)
  rwa [Subgroup.map_subgroupOf_eq_of_le hXM,
    Subgroup.map_subgroupOf_eq_of_le (sigmaCore_le M)] at hle

theorem betaPrimes_eq_empty_of_isFittingOverlapSetup (hG : IsFBGAmbient G)
    (hsetup : IsFittingOverlapSetup M X g) (hSnil : Group.IsNilpotent ↥(sigmaCore M))
    (hHall : IsHallPiSubgroup (sigmaPrimes M) ((sigmaCore M).subgroupOf M))
    (hXS : X ≤ sigmaCore M) : betaPrimes ↥M = ∅ := by
  have := hG.isSimpleGroup
  have := hSnil
  have hXM : X ≤ M := hsetup.le.trans (mixedFitting_le M)
  refine Set.eq_empty_iff_forall_notMem.2 fun r hr => ?_
  have hrp : r.Prime := prime_of_mem_betaPrimes hr
  have := Fact.mk hrp
  have hrσ : r ∈ sigmaPrimes M := betaPrimes_subset_sigmaPrimes hG.not_isMulCommutative
    hG.odd_natCard hG.isSolvable hsetup.isCoatom hr
  obtain ⟨Qr⟩ : Nonempty (Sylow r ↥(sigmaCore M)) := inferInstance
  have hQS : (Qr : Subgroup ↥(sigmaCore M)).map (sigmaCore M).subtype ≤ sigmaCore M :=
    Subgroup.map_subtype_le _
  have hQM : (Qr : Subgroup ↥(sigmaCore M)).map (sigmaCore M).subtype ≤ M :=
    hQS.trans (sigmaCore_le M)
  have hQcard : Nat.card ↥((Qr : Subgroup ↥(sigmaCore M)).map (sigmaCore M).subtype)
      = r ^ (Nat.card ↥M).factorization r := by
    rw [Subgroup.card_map_of_injective (sigmaCore M).subtype_injective, Qr.card_eq_multiplicity,
      ← natCard_subgroupOf_of_le' (sigmaCore_le M),
      _root_.CFSG.FeitThompson.Proofs.factorization_natCard_eq_of_isHallPiSubgroup hrp hHall hrσ]
  have hQnorm : M ≤ normalizer
      (((Qr : Subgroup ↥(sigmaCore M)).map (sigmaCore M).subtype : Subgroup G) : Set G) := by
    have : (Qr : Subgroup ↥(sigmaCore M)).Characteristic := sylow_characteristic_of_isNilpotent Qr
    exact le_normalizer_map_subtype_of_characteristic _ (le_normalizer_sigmaCore M)
  have hQnormal :
      (((Qr : Subgroup ↥(sigmaCore M)).map (sigmaCore M).subtype).subgroupOf M).Normal :=
    normal_subgroupOf_of_le_normalizer hQM hQnorm
  have h1lt : 1 < Nat.card ↥X :=
    lt_of_le_of_ne Nat.card_pos (Ne.symm fun h => hsetup.ne_bot (Subgroup.card_eq_one.1 h))
  obtain ⟨p, hp⟩ := Nat.nonempty_primeFactors.2 h1lt
  have hpp : p.Prime := Nat.prime_of_mem_primeFactors hp
  obtain ⟨w, hwX, hwo⟩ := exists_mem_orderOf_eq_of_dvd hpp (Nat.dvd_of_mem_primeFactors hp)
  have hPcard : Nat.card ↥(zpowers w) = p := by rw [Nat.card_zpowers, hwo]
  have hPp : IsPGroup p ↥(zpowers w) := IsPGroup.of_card (n := 1) (by simpa using hPcard)
  have hPX : (zpowers w : Subgroup G) ≤ X := zpowers_le.2 hwX
  have hPF : (zpowers w : Subgroup G) ≤ (fittingRaw ↥M).map M.subtype := by
    rw [← mixedFitting_eq]
    exact hPX.trans hsetup.le
  have hpσ : p ∈ sigmaPrimes M :=
    isPiSubgroup_iff.1 ((isPiSubgroup_sigmaCore M).of_le (hPX.trans hXS)) p
      (Nat.mem_primeFactors.2 ⟨hpp, hPcard ▸ dvd_rfl, by rw [hPcard]; exact hpp.pos.ne'⟩)
  have hCM : centralizer ((zpowers w : Subgroup G) : Set G) ≤ M :=
    centralizer_le_of_natCard_eq_prime_of_le_fitting hG.not_isMulCommutative hG.odd_natCard
      hG.isSolvable hsetup.isCoatom hr hQM hQnormal hQcard hpp hPF hPcard
  have hPM : (zpowers w : Subgroup G) ≤ MulAut.conj (1 : G) • M := by
    simpa using hPX.trans hXM
  have hPMg : (zpowers w : Subgroup G) ≤ MulAut.conj g⁻¹ • M := by
    have hXc : X ≤ conjSubgroup (mixedFitting M) g := hsetup.eq ▸ inf_le_right
    refine (hPX.trans hXc).trans ?_
    rw [conjSubgroup_eq, conj_smul_eq_map_conj]
    exact Subgroup.map_mono (mixedFitting_le M)
  obtain ⟨c, hc, hconj⟩ := exists_mem_centralizer_conj_smul_of_mem_sigmaPrimes
    hG.not_isMulCommutative hG.odd_natCard hG.isSolvable hsetup.isCoatom hpσ hPp hPM hPMg
  have hcfix : MulAut.conj c • M = M :=
    mem_normalizer_iff_conj_smul_eq.1 (M.le_normalizer (hCM hc))
  have hgM : MulAut.conj g⁻¹ • M = M := by
    rw [← hconj]
    simpa using hcfix
  refine hsetup.notMem ?_
  have hg' : g ∈ normalizer (M : Set G) := by
    simpa using (normalizer (M : Set G)).inv_mem (mem_normalizer_iff_conj_smul_eq.2 hgM)
  rwa [normalizer_coe_eq_of_isCoatom hG.not_isMulCommutative hsetup.isCoatom] at hg'

theorem commutator_le_mixedFitting_of_betaPrimes_eq_empty
    (h₄ : _root_.CFSG.FeitThompson.Statements.FTS_proper_subgroup_p_length_one.{u})
    (hG : IsFBGAmbient G) (hM : IsCoatom M) (hβ : betaPrimes ↥M = ∅) :
    (⁅M, M⁆ : Subgroup G) ≤ mixedFitting M := by
  have hGp : _root_.CFSG.FeitThompson.Prep06.IsMinimalOddSimple G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable⟩
  have hquot := _root_.CFSG.FeitThompson.Proofs.isNilpotent_quotient_piCore_commutator h₄ hGp hM
  have heq : piCore (betaPrimes ↥M) ↥(⁅M, M⁆ : Subgroup G) = ⊥ := by
    rw [hβ]; exact piCore_empty _
  have h1 : Group.IsNilpotent
      (↥(⁅M, M⁆ : Subgroup G) ⧸ (⊥ : Subgroup ↥(⁅M, M⁆ : Subgroup G))) :=
    Group.nilpotent_of_mulEquiv (_h := hquot) (QuotientGroup.quotientMulEquivOfEq heq)
  have hnil : Group.IsNilpotent ↥(⁅M, M⁆ : Subgroup G) :=
    Group.nilpotent_of_mulEquiv (_h := h1) QuotientGroup.quotientBot
  rw [mixedFitting_eq]
  exact le_map_fittingRaw_of_le_normalizer (Subgroup.commutator_le_self M)
    (_root_.CFSG.FeitThompson.Proofs.le_normalizer_commutator_self M) hnil

end

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

public section

open CFSG.FeitThompson _root_.Subgroup

universe u

theorem FBG_nonti_fitting_nilpotent_core_and_beta_exclusion
    (h₁ : Statements.FBG_nilpotent_sigma_core_fitting_structure.{u})
    (h₂ : Statements.FBG_nonnilpotent_sigma_core_hall_structure.{u})
    (h₃ : Statements.FBG_sigma_core_normal_hall.{u})
    (h₄ : Statements.FTS_proper_subgroup_p_length_one.{u}) :
    Statements.FBG_nonti_fitting_nilpotent_core_and_beta_exclusion.{u} := by
  intro G _ _ hG M X g hsetup Y hY
  have hSnil : Group.IsNilpotent ↥(sigmaCore M) :=
    isNilpotent_sigmaCore_of_isFittingOverlapSetup h₂ hG hsetup
  obtain ⟨hHM, -, hYcyc, hYτ, hprod, -, -, -, -⟩ := h₁ G hG M hsetup.isCoatom hSnil Y hY
  have hfin : Fintype G := Fintype.ofFinite G
  have hG2 : CFSG.FeitThompson.IsOddOrderMinimalSimple G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable⟩
  have hHall : IsHallPiSubgroup (sigmaPrimes M) ((sigmaCore M).subgroupOf M) :=
    (h₃ G hG2 M hsetup.isCoatom).1.2
  have hXS : X ≤ sigmaCore M :=
    le_sigmaCore_of_isFittingOverlapSetup hG hsetup hHall hprod hYcyc
  have hβ : betaPrimes ↥M = ∅ :=
    betaPrimes_eq_empty_of_isFittingOverlapSetup hG hsetup hSnil hHall hXS
  exact ⟨hSnil, hHM, hXS, hβ,
    commutator_le_mixedFitting_of_betaPrimes_eq_empty h₄ hG hsetup.isCoatom hβ,
    hprod, hYcyc, hYτ⟩

end

end CFSG.FeitThompson.Proofs
