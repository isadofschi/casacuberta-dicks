/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/KappaSemiprimeComplementExistence.lean`.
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
public import CFSG.FeitThompson.Definitions.KappaPrimes
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheLocalFrobeniusTypePredicate
public import CFSG.FeitThompson.Definitions.TheThreeTauPrimeSets
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CentralProductPlaneCentralizer
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.KappaFirstSupportedComplementAction
import CFSG.FeitThompson.Local.KappaFixedSubgroupDerivedAndHall
import CFSG.FeitThompson.Local.KappaGlobalPairExhaustion
import CFSG.FeitThompson.Local.KappaHallThirdFactorSupportedComplement
import CFSG.FeitThompson.Local.KappaPrimeLineFixedEquivalence
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
import CFSG.FeitThompson.Local.NonabelianAmbientSingleRankTwoPrime
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SigmaComplementThreeHallFactors
import CFSG.FeitThompson.Local.SigmaPrimeNormalizerOutsideComplement
import CFSG.FeitThompson.Local.TwoBetaFixedCoresHallPosition
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.OddOrder.SemidirectReassociation
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
public import CFSG.FeitThompson.Representations.OddCyclicFactorOrders
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import CFSG.FeitThompson.Statements.SignalizerTypeStatements
public import CFSG.FeitThompson.Statements.TauThirteenTypeIStatements
public import CFSG.FeitThompson.Statements.TypeIIIIVExclusionStatements
public import Mathlib
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Associated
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
public import Mathlib.Algebra.Order.Star.Rat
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

namespace CFSG.FeitThompson.Prep03

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup Pointwise

variable {G : Type*} [Group G] {X Y Z : Subgroup G} {c : G}

theorem conjSub_eq_self_of_mem {N : Subgroup G} (hc : c ∈ N) : conjSub N c = N := by
  ext x
  rw [mem_conjSub]
  refine ⟨fun h => ?_, fun h => N.mul_mem (N.mul_mem hc h) (N.inv_mem hc)⟩
  have h' := N.mul_mem (N.mul_mem (N.inv_mem hc) h) hc
  simpa [mul_assoc] using h'

theorem conjSub_normalizer (Y : Subgroup G) (c : G) :
    conjSub (normalizer (Y : Set G)) c = normalizer ((conjSub Y c : Subgroup G) : Set G) := by
  rw [conjSub_eq_map, conjSub_eq_map,
    Subgroup.map_normalizer_eq_of_bijective _ (MulAut.conj c⁻¹).bijective]

theorem conjSub_commutator (Y X : Subgroup G) (c : G) :
    conjSub ⁅Y, X⁆ c = ⁅conjSub Y c, conjSub X c⁆ := by
  rw [conjSub_eq_map, conjSub_eq_map, conjSub_eq_map, Subgroup.map_commutator]

@[simp] theorem conjSub_bot (c : G) : conjSub (⊥ : Subgroup G) c = ⊥ := conjSub_eq_bot_iff.2 rfl

theorem conjSub_inv_eq_conj_smul (Y : Subgroup G) (c : G) :
    conjSub Y c⁻¹ = MulAut.conj c • Y := by rw [conjSub_eq_map, inv_inv]; rfl

theorem isSemidirect_conjSub (h : IsSemidirect X Y Z) (c : G) :
    IsSemidirect (conjSub X c) (conjSub Y c) (conjSub Z c) :=
  ⟨conjSub_mono h.1 c, conjSub_mono h.2.1 c,
    by rw [← conjSub_normalizer]; exact conjSub_mono h.2.2.1 c,
    by rw [← conjSub_sup, h.2.2.2.1],
    by rw [← conjSub_inf, h.2.2.2.2, conjSub_bot]⟩

theorem IsThreeHallSetup.conjSub_of_mem {G : Type*} [Group G] [Fintype G]
    {M E E₁ E₂ E₃ : Subgroup G} (h : IsThreeHallSetup G M E E₁ E₂ E₃) {c : G} (hc : c ∈ E) :
    IsThreeHallSetup G M E (conjSub E₁ c) (conjSub E₂ c) (conjSub E₃ c) where
  ambient := h.ambient
  isCoatom := h.isCoatom
  decomp := h.decomp
  isHall_E₁ := by
    have h' := isHallPiOf_conjSub h.isHall_E₁ c; rwa [conjSub_eq_self_of_mem hc] at h'
  isHall_E₂ := by
    have h' := isHallPiOf_conjSub h.isHall_E₂ c; rwa [conjSub_eq_self_of_mem hc] at h'
  isHall_E₃ := by
    have h' := isHallPiOf_conjSub h.isHall_E₃ c; rwa [conjSub_eq_self_of_mem hc] at h'
  decomp_outer := by
    have h' := isSemidirect_conjSub h.decomp_outer c
    rwa [conjSub_eq_self_of_mem hc, conjSub_sup] at h'
  decomp_inner := by
    have h' := isSemidirect_conjSub h.decomp_inner c
    rwa [conjSub_sup] at h'
  isCyclic_E₁ := (isCyclic_conjSub_iff E₁ c).2 h.isCyclic_E₁
  isCyclic_E₃ := (isCyclic_conjSub_iff E₃ c).2 h.isCyclic_E₃
  le_derived_E₃ := by
    have h' := conjSub_mono h.le_derived_E₃ c
    rwa [conjSub_commutator, conjSub_eq_self_of_mem hc] at h'
  normal_E₂E₃ := by
    have h' := conjSub_mono h.normal_E₂E₃ c
    rwa [conjSub_eq_self_of_mem hc, conjSub_normalizer, conjSub_sup] at h'
  cent_E₃ := by
    have h0 : conjSub (cent E₃ (E : Set G)) c = conjSub (⊥ : Subgroup G) c := by rw [h.cent_E₃]
    rwa [cent_conjSub, ← coe_conjSub, conjSub_eq_self_of_mem hc, conjSub_bot] at h0

end

end CFSG.FeitThompson.Prep03

namespace CFSG.FeitThompson.Proofs

public section

open _root_.Subgroup Pointwise CFSG.FeitThompson
open CFSG.FeitThompson.Prep03 (IsAmbient IsSemidirect IsHallPiOf cent
  cent1 IsThreeHallSetup conjSub)

universe u

variable {G : Type*} [Group G]

theorem le_normalizer_bot' (K : Subgroup G) : K ≤ normalizer ((⊥ : Subgroup G) : Set G) := by
  intro x _
  rw [Subgroup.mem_normalizer_iff]
  intro h
  simp

theorem isThreeHallSetup_of_isNormalizedTauHallSplitting {G : Type*} [Group G] [Fintype G]
    (hamb : IsAmbient G) {M E E₁ E₂ E₃ : Subgroup G} (hM : IsCoatom M)
    (hsd : FreeCore.IsInternalSemidirectProduct M (sigmaCore M) E)
    (h : _root_.CFSG.FeitThompson.IsNormalizedTauHallSplitting M E E₁ E₂ E₃) :
    IsThreeHallSetup G M E E₁ E₂ E₃ where
  ambient := hamb
  isCoatom := hM
  decomp := isSemidirect_of_isInternalSemidirectProduct hsd
  isHall_E₁ := isHallPiOf_of_isHallPiSubgroup_subgroupOf h.le_E₁ h.isHall_E₁
  isHall_E₂ := isHallPiOf_of_isHallPiSubgroup_subgroupOf h.le_E₂ h.isHall_E₂
  isHall_E₃ := isHallPiOf_of_isHallPiSubgroup_subgroupOf h.le_E₃ h.isHall_E₃
  decomp_outer := isSemidirect_of_isInternalSemidirectProduct h.outer
  decomp_inner := isSemidirect_of_isInternalSemidirectProduct h.inner
  isCyclic_E₁ := h.isCyclic_E₁
  isCyclic_E₃ := h.isCyclic_E₃
  le_derived_E₃ := h.le_commutator_E₃
  normal_E₂E₃ := h.normal_E₂_sup_E₃
  cent_E₃ := h.centralizer_E₃

theorem FNI_kappa_semiprime_complement_existence
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_complement_normalizer.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_core_disjoint.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₅ : _root_.CFSG.FeitThompson.Statements.FNI_tau12_fixed_plane_line_core_free.{u})
    (h₆ : _root_.CFSG.FeitThompson.Statements.FNI_tau13_nonfree_third_factor_structure.{u})
    (h₇ : _root_.CFSG.FeitThompson.Statements.FTS_admissible_tau_one_prime_centralizer_inclusion.{u})
    (h₈ : _root_.CFSG.FeitThompson.Statements.FTS_tau_one_three_prime_normalizer_transfer.{u}) :
    _root_.CFSG.FeitThompson.Statements.FNI_kappa_semiprime_complement_existence.{u} := by
  intro G _ _ hamb M K hM hκ hK
  have hsimple := hamb.isSimpleGroup
  have hMne : M ≠ ⊤ := hM.1
  have hKM : K ≤ M := hK.1
  obtain ⟨p₀, hp₀κ⟩ := hκ
  have hKne : K ≠ ⊥ := by
    intro hKbot
    have hp₀ : p₀.Prime := prime_of_mem_kappaPrimes hp₀κ
    have hp₀M : p₀ ∣ Nat.card ↥M := (mem_kappaPrimes_iff.1 hp₀κ).2.1
    refine hK.2.2 p₀ (Nat.mem_primeFactors.2 ⟨hp₀, ?_, ?_⟩) hp₀κ
    · rw [hKbot, Subgroup.relIndex_bot_left]; exact hp₀M
    · rw [hKbot, Subgroup.relIndex_bot_left]; exact Nat.card_pos.ne'
  refine ⟨hKne, ?_⟩
  have hKσ : IsPiSubgroup ((sigmaPrimes M)ᶜ) K :=
    isPiSubgroup_iff.2 fun r hr =>
      Set.disjoint_left.1 (disjoint_kappaPrimes_sigmaPrimes M) (hK.2.1 r hr)
  obtain ⟨E, hKE, hsd⟩ := exists_isInternalSemidirectProduct_sigmaCore_ge
    hamb.not_isMulCommutative hamb.odd_natCard hamb.forall_isSolvable hM hKM hKσ
  have hEM : E ≤ M := hsd.right_le
  have hEsolv : Group.IsSolvable ↥E :=
    hamb.forall_isSolvable E fun h => hMne (top_le_iff.1 (h ▸ hEM))
  obtain ⟨E₁, E₂, E₃, hsplit, -⟩ := FNI_sigma_complement_three_factors h₁ G
    (isOddSimpleMinimal_of_isAmbient hamb) M E ⟨hM, hsd⟩
  have hsetup : IsThreeHallSetup G M E E₁ E₂ E₃ :=
    isThreeHallSetup_of_isNormalizedTauHallSplitting hamb hM hsd hsplit
  by_cases hcase : ∀ r ∈ (Nat.card ↥K).primeFactors, r ∈ tau1Primes M
  ·
    obtain ⟨F₁, hF₁, hKF₁⟩ := exists_isHallPiSubgroupOf_ge_of_isPiSubgroup (π := tau1Primes M)
      hEsolv hKE (isPiSubgroup_iff.2 hcase)
    have hE₁Hall : CFSG.FeitThompson.IsHallPiSubgroupOf
        (tau1Primes M) E₁ E :=
      CFSG.FeitThompson.isHallPiSubgroupOf_iff.2
        ⟨hsetup.isHall_E₁.1, isHallPiSubgroup_subgroupOf_of_isHallPiOf hsetup.isHall_E₁⟩
    obtain ⟨c, hcE, hc⟩ := exists_mem_conj_smul_eq_of_isHallPiSubgroupOf hEsolv hE₁Hall hF₁
    have hconj : conjSub E₁ c⁻¹ = F₁ := by
      rw [CFSG.FeitThompson.Prep03.conjSub_inv_eq_conj_smul]; exact hc
    have hsetup' : IsThreeHallSetup G M E F₁ (conjSub E₂ c⁻¹) (conjSub E₃ c⁻¹) := by
      have := hsetup.conjSub_of_mem (E.inv_mem hcE)
      rwa [hconj] at this
    obtain ⟨hKeq, hUcomm, -, hUhall, hsd1, hsd2, hnorm, hcentne, hcenteq, hfree⟩ :=
      FNI_kappa_first_supported_complement_action h₁ h₂ h₃ h₄ h₅ h₇ h₈ G M E F₁
        (conjSub E₂ c⁻¹) (conjSub E₃ c⁻¹) K hsetup' hKne hK hKF₁
    refine ⟨conjSub E₃ c⁻¹ ⊔ conjSub E₂ c⁻¹, K, hUcomm, hUhall, hsd1, hsd2, hKne, ?_, le_refl K,
      hnorm, hcenteq, hcentne, hfree⟩
    have hsupE : (conjSub E₃ c⁻¹ ⊔ conjSub E₂ c⁻¹) ⊔ K = E := by
      rw [sup_assoc, hKeq]; exact hsetup'.decomp_outer.2.2.2.1
    rw [hsupE, hKeq]
    exact hsetup'.isHall_E₁
  ·
    push Not at hcase
    obtain ⟨p, hpK, hpτ₁⟩ := hcase
    have hp : p.Prime := Nat.prime_of_mem_primeFactors hpK
    have hpκ : p ∈ kappaPrimes M := hK.2.1 p hpK
    have hpM : p ∣ Nat.card ↥M := (mem_kappaPrimes_iff.1 hpκ).2.1
    have hpσ : p ∉ sigmaPrimes M := (mem_kappaPrimes_iff.1 hpκ).2.2.1
    have hpcyc : ∃ S : Sylow p ↥M, IsCyclic ((S : Subgroup ↥M).map M.subtype : Subgroup G) := by
      obtain ⟨-, -, -, S, hS, -⟩ := mem_kappaPrimes_iff.1 hpκ
      exact ⟨S, hS⟩
    have hpτ₃ : p ∈ tau3Primes M :=
      (mem_tau1Primes_union_tau3Primes_of_isCyclic_sylow hp hpM hpσ hpcyc).resolve_left hpτ₁
    obtain ⟨hKE', hE₂, hE₁ne, hnorm, hcentne, hcenteq⟩ :=
      FNI_kappa_third_supported_complement_action h₁ h₆ G M E E₁ E₂ E₃ K hsetup hK hKE
        ⟨p, ⟨hpκ, hpτ₃⟩, Nat.dvd_of_mem_primeFactors hpK⟩
    have hcard : Nat.card ↥(sigmaCore M) * Nat.card ↥K = Nat.card ↥M := by
      have hsup := natCard_sup_of_le_normalizer (U := sigmaCore M) (B := E)
        (hEM.trans hsd.le_normalizer) hsd.disjoint
      rw [hsd.sup_eq] at hsup
      rw [hKE']; exact hsup.symm
    have hMprimes : ∀ r ∈ (Nat.card ↥M).primeFactors, r ∈ sigmaPrimes M ∪ kappaPrimes M := by
      intro r hr
      have hrp : r.Prime := Nat.prime_of_mem_primeFactors hr
      have hrd : r ∣ Nat.card ↥(sigmaCore M) * Nat.card ↥K :=
        hcard ▸ Nat.dvd_of_mem_primeFactors hr
      rcases (Nat.Prime.dvd_mul hrp).1 hrd with h | h
      · exact Or.inl (isPiSubgroup_iff.1 (isPiSubgroup_sigmaCore M) r
          (Nat.mem_primeFactors.2 ⟨hrp, h, Nat.card_pos.ne'⟩))
      · exact Or.inr (hK.2.1 r (Nat.mem_primeFactors.2 ⟨hrp, h, Nat.card_pos.ne'⟩))
    refine ⟨⊥, E₁, inferInstance, ⟨bot_le, ?_, ?_⟩, ?_, ?_, hE₁ne, ?_, ?_, hnorm, hcenteq,
      hcentne, ?_⟩
    · simp
    · intro r hr
      rw [Subgroup.relIndex_bot_left] at hr
      exact fun hc => hc (hMprimes r hr)
    · rw [bot_sup_eq, hKE']; exact hsetup.decomp
    · exact ⟨bot_le, le_sup_right, le_normalizer_bot' _, rfl, by simp⟩
    · rw [bot_sup_eq, hKE']; exact hsetup.isHall_E₁
    · rw [hKE']; exact hsetup.isHall_E₁.1
    · intro k _ _
      simp [CFSG.FeitThompson.Prep03.cent1]

end

end CFSG.FeitThompson.Proofs
