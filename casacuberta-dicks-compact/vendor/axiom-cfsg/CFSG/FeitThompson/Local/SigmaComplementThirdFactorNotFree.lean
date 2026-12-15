/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/SigmaComplementThirdFactorNotFree.lean`.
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
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TauTwoPrimes
public import CFSG.FeitThompson.Definitions.TheThreeTauPrimeSets
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.SolvableSubgroupSolvable
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Foundations.SylowContainmentConjugacy
import CFSG.FeitThompson.Local.AbelianAmbientCharacteristicChain
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
import CFSG.FeitThompson.Local.BetaNormalPrimeCentralizerPosition
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CentralProductPlaneCentralizer
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
import CFSG.FeitThompson.Local.ConstrainedCentralizerCoreCoverage
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FittingOverlapPrimeCoreNoncyclic
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.HallCutoffPrimeTorsionNormal
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NonfreeProductFixedCentralizerSigmaCore
import CFSG.FeitThompson.Local.OutsideSigmaKappaSylowCoreNilpotent
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SigmaComplementPrimeData
import CFSG.FeitThompson.Local.SigmaConjugateIntersectionCyclic
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.Local.TauTwoFactorContainsPlaneRegularActions
import CFSG.FeitThompson.Local.TwoBetaFixedCoresHallPosition
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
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
public import CFSG.FeitThompson.Representations.ProductCharactersFullBasis
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import CFSG.FeitThompson.Statements.SignalizerTypeStatements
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

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup Pointwise CFSG.FeitThompson
open CFSG.FeitThompson.Prep05

universe u

variable {G : Type*} [Group G]

theorem coe_conj_smul (c : G) (H : Subgroup G) :
    (MulAut.conj c • H : Subgroup G) = H.map (MulAut.conj c : G →* G) := (rfl)

theorem mem_conj_smul_conj (c : G) (H : Subgroup G) (y : G) :
    c * y * c⁻¹ ∈ (MulAut.conj c • H : Subgroup G) ↔ y ∈ H := by
  rw [coe_conj_smul]
  exact Subgroup.mem_map_iff_mem (f := (MulAut.conj c : G →* G)) (MulAut.conj c).injective

theorem le_normalizer_of_le_normalizer_conj_smul {E X : Subgroup G} {c : G} (hc : c ∈ E)
    (h : E ≤ normalizer ((MulAut.conj c • X : Subgroup G) : Set G)) :
    E ≤ normalizer (X : Set G) := by
  intro g hg
  rw [mem_normalizer_iff]
  intro y
  have hk : c * g * c⁻¹ ∈ E := mul_mem (mul_mem hc hg) (inv_mem hc)
  have hknorm := mem_normalizer_iff.1 (h hk) (c * y * c⁻¹)
  have e1 : (c * g * c⁻¹) * (c * y * c⁻¹) * (c * g * c⁻¹)⁻¹ = c * (g * y * g⁻¹) * c⁻¹ := by group
  rw [e1, mem_conj_smul_conj, mem_conj_smul_conj] at hknorm
  exact hknorm

theorem FNI_tau13_nonfree_third_factor_structure
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_complement_normalizer.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_core_disjoint.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₅ : _root_.CFSG.FeitThompson.Statements.FNI_tau13_noncentral_third_factor_free.{u})
    (h₆ : _root_.CFSG.FeitThompson.Statements.FTS_admissible_tau_one_prime_centralizer_inclusion.{u})
    (h₇ : _root_.CFSG.FeitThompson.Statements.FTS_tau_one_three_prime_normalizer_transfer.{u}) :
    _root_.CFSG.FeitThompson.Statements.FNI_tau13_nonfree_third_factor_structure.{u} := by
  intro G _ _ hG M E E₁ E₂ E₃ hfac hx
  obtain ⟨x, hxE₃, hx1, hxC⟩ := hx
  have hG04 : _root_.CFSG.FeitThompson.IsOddSimpleMinimal G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hM : IsCoatom M := hfac.isSigmaComplement.isCoatom
  have hsd := hfac.isSigmaComplement.semidirect
  have hEM : E ≤ M := hsd.right_le
  have hsigma04 : _root_.CFSG.FeitThompson.IsSigmaComplement M E := ⟨hM, hsd⟩
  have hsplit04 : _root_.CFSG.FeitThompson.IsTauHallSplitting M E E₁ E₂ E₃ :=
    { le_E₁ := hfac.le_E₁
      le_E₂ := hfac.le_E₂
      le_E₃ := hfac.le_E₃
      isHall_E₁ := hfac.hall_E₁
      isHall_E₂ := hfac.hall_E₂
      isHall_E₃ := hfac.hall_E₃
      outer := hfac.semidirect_E
      inner := hfac.semidirect_E₂₁ }
  have hMsolv : Group.IsSolvable ↥M := hG.isSolvable_of_ne_top M hM.1
  have hEsolv : Group.IsSolvable ↥E := @isSolvable_of_le _ _ _ _ hEM hMsolv
  have hxCsing : (sigmaCore M ⊓ centralizer ({x} : Set G) : Subgroup G) ≠ ⊥ := by
    rw [← centralizer_coe_zpowers, ← centralizerIn_eq]
    exact hxC
  have hE₃ne : E₃ ≠ ⊥ := fun h => hx1 (by rw [h] at hxE₃; simpa using hxE₃)
  have hcyc₁ := hfac.isCyclic_E₁
  have hcyc₃ := hfac.isCyclic_E₃
  have hE₂ : E₂ = ⊥ := by
    by_contra hne
    obtain ⟨q, hq, hqdvd⟩ := Nat.exists_prime_and_dvd (fun hc => hne (Subgroup.card_eq_one.1 hc))
    have hqτ : q ∈ tauTwoPrimes M :=
      mem_of_dvd_natCard_of_isHallPiSubgroup_subgroupOf hfac.le_E₂ hfac.hall_E₂ hq hqdvd
    obtain ⟨-, hqσ, hrankM⟩ := mem_tauTwoPrimes_iff.1 hqτ
    have hqE : q ∈ _root_.CFSG.FeitThompson.primeDivisorsOf ↥E :=
      ⟨hq, hqdvd.trans (Subgroup.card_dvd_of_le hfac.le_E₂)⟩
    have hrankE : elementaryAbelianPRank q ↥E = 2 := by
      rw [(FNI_sigma_complement_prime_data h₁ G hG04 M E hsigma04).2.1 q hqE |>.1, hrankM]
    obtain ⟨B, hBE, hB⟩ := exists_isElementaryAbelianPlane_le hq (by rw [hrankE])
    have hplane : _root_.CFSG.FeitThompson.IsOutsideSigmaPlane q M B :=
      ⟨hM, hq, hqσ, hBE.trans hEM, hB⟩
    exact hxCsing ((FNI_sigma_complement_regular_factors h₂ h₃ h₄ G hG04 q M B E E₁ E₂ E₃
      hplane hsigma04 hBE hsplit04).2 x hx1 (Or.inl hxE₃))
  have houter : FreeCore.IsInternalSemidirectProduct E E₃ E₁ := by
    have h := hfac.semidirect_E
    rwa [hE₂, bot_sup_eq] at h
  have hE₁ne : E₁ ≠ ⊥ := by
    intro hb
    have hE₃E : E₃ = E := by rw [← houter.sup_eq, hb, sup_bot_eq]
    have : IsMulCommutative ↥E₃ := IsCyclic.isMulCommutative
    have hE₃cent : E₃ ≤ centralizer (E : Set G) := by
      rw [← hE₃E]; exact Subgroup.le_centralizer E₃
    have hcE := hfac.centralizer_E₃
    rw [centralizerIn_eq] at hcE
    exact hE₃ne (le_bot_iff.1 (le_trans (le_inf le_rfl hE₃cent) hcE.le))
  have hcent : ∀ P : Subgroup G, P ≤ E₁ → (Nat.card ↥P).Prime → P ≤ centralizer (E₃ : Set G) := by
    intro P hPE₁ hPprime
    by_contra hPnc
    refine hxCsing ?_
    have h := h₅ G hG M E E₁ E₂ E₃ hfac (Nat.card ↥P) hPprime P hPE₁ rfl hPnc x hxE₃ hx1
    rwa [centralizerIn_eq, centralizer_coe_zpowers] at h
  obtain ⟨p, hp, hpdvd⟩ := Nat.exists_prime_and_dvd
    (fun hc => hE₁ne (Subgroup.card_eq_one.1 hc))
  obtain ⟨P, hPE₁, hPcard⟩ := exists_le_natCard_eq_of_prime_dvd hp hpdvd
  have hPcent : P ≤ centralizer (E₃ : Set G) := hcent P hPE₁ (hPcard ▸ hp)
  have hPne : P ≠ ⊥ := by
    intro hb; rw [hb, Subgroup.card_bot] at hPcard; exact hp.ne_one hPcard.symm
  obtain ⟨b, hbP, hb1⟩ := P.bot_or_exists_ne_one.resolve_left hPne
  have hbcentE₃ : E₃ ≤ centralizer ({b} : Set G) := by
    have h := le_centralizer_of_le_centralizer (A := E₃) (Y := (zpowers b : Subgroup G))
      (zpowers_le.2 (hPcent hbP))
    rwa [centralizer_coe_zpowers] at h
  have hbfix : centralizerIn E₃ (zpowers b) ≠ ⊥ := by
    rw [centralizerIn_eq, centralizer_coe_zpowers]
    intro hbot
    exact hE₃ne (le_bot_iff.1 (hbot ▸ le_inf le_rfl hbcentE₃))
  refine ⟨hE₂, hE₁ne, houter, ?_, ?_⟩
  ·
    intro X hXE hXprime
    have hdvd : Nat.card ↥X ∣ Nat.card ↥E₃ * Nat.card ↥E₁ := by
      rw [← houter.natCard_eq_mul]; exact Subgroup.card_dvd_of_le hXE
    rcases (Nat.Prime.dvd_mul hXprime).1 hdvd with h3 | h1
    ·
      have hq3 : Nat.card ↥X ∈ tau3Primes M :=
        mem_of_dvd_natCard_of_isHallPiSubgroup_subgroupOf hfac.le_E₃ hfac.hall_E₃ hXprime h3
      have hXpi : IsPiSubgroup (tau3Primes M) X :=
        isPiSubgroup_of_natCard_eq_pow hXprime hq3 ⟨1, by rw [pow_one]⟩
      have hnorm3 : (E₃.subgroupOf E).Normal :=
        (normal_subgroupOf_iff_le_normalizer hfac.le_E₃).2 houter.le_normalizer
      have hXE₃ : X ≤ E₃ :=
        le_of_isHallPiSubgroup_normal_subgroupOf hnorm3 hfac.hall_E₃ hXE hXpi
      exact le_normalizer_of_le_of_isCyclic hXE₃ houter.le_normalizer
    ·
      have hq1 : Nat.card ↥X ∈ tau1Primes M :=
        mem_of_dvd_natCard_of_isHallPiSubgroup_subgroupOf hfac.le_E₁ hfac.hall_E₁ hXprime h1
      have hXpi : IsPiSubgroup (tau1Primes M) X :=
        isPiSubgroup_of_natCard_eq_pow hXprime hq1 ⟨1, by rw [pow_one]⟩
      obtain ⟨H, hH, hXH⟩ := exists_isHallPiSubgroupOf_ge_of_isPiSubgroup hEsolv hXE hXpi
      obtain ⟨c, hcE, hconj⟩ := exists_mem_conj_smul_eq_of_isHallPiSubgroupOf hEsolv hH
        ⟨hfac.le_E₁, hfac.hall_E₁⟩
      have hX'E₁ : (MulAut.conj c • X : Subgroup G) ≤ E₁ := by
        rw [← hconj]
        exact Subgroup.pointwise_smul_le_pointwise_smul_iff.2 hXH
      have hX'prime : (Nat.card ↥(MulAut.conj c • X : Subgroup G)).Prime := by
        rw [natCard_conj_smul]; exact hXprime
      have hX'cent := hcent _ hX'E₁ hX'prime
      have hE₃n : E₃ ≤ normalizer ((MulAut.conj c • X : Subgroup G) : Set G) :=
        (le_centralizer_of_le_centralizer hX'cent).trans (centralizer_le_normalizer _)
      have hE₁n : E₁ ≤ normalizer ((MulAut.conj c • X : Subgroup G) : Set G) :=
        le_normalizer_of_le_of_isCyclic hX'E₁ Subgroup.le_normalizer
      refine le_normalizer_of_le_normalizer_conj_smul hcE ?_
      rw [← houter.sup_eq]
      exact sup_le hE₃n hE₁n
  ·
    intro Y hYE hYne
    have hfix := FNI_tau13_nonfree_product_fixed_centralizer h₁ h₂ h₃ h₄ h₆ h₇ G hG M E E₁ E₂ E₃
      hfac ⟨b, hPE₁ hbP, hb1, hbfix⟩ Y (by rw [houter.sup_eq]; exact hYE) hYne
    rw [hfix, houter.sup_eq]

end

end CFSG.FeitThompson.Proofs
