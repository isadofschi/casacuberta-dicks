/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/LocalNilpotentHallCore.lean`.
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
public import CFSG.FeitThompson.Definitions.KappaPrimes
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TISubsetWithItsExactNormalizer
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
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
import CFSG.FeitThompson.Local.FittingOverlapPrimeCentralizerSmall
import CFSG.FeitThompson.Local.FittingSharpTISetNormalizer
import CFSG.FeitThompson.Local.FittingSplitsNormalHall
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
import CFSG.FeitThompson.Local.HallCoreInSigmaCore
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.HallKappaSubgroupTI
import CFSG.FeitThompson.Local.KappaDerivedComplement
import CFSG.FeitThompson.Local.MaximalTauTwoNonemptyTypeIOrII
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
import CFSG.FeitThompson.Local.NilpotentSigmaCoreFittingStructure
import CFSG.FeitThompson.Local.NonnilpotentSigmaCoreHallStructure
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.ResidualComplementNilpotentCore
import CFSG.FeitThompson.Local.SigmaCoreNontrivial
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.OddCyclicFactorOrders
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import CFSG.FeitThompson.Statements.SignalizerTypeStatements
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

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup Pointwise _root_.CFSG.FeitThompson

universe u

variable {G : Type u} [Group G]

theorem kappaPrimes_nonempty_of_isHallPiSubgroup_ne_bot [Finite G] {M K : Subgroup G} (hKM : K ≤ M)
    (hK : IsHallPiSubgroup (kappaPrimes M) (K.subgroupOf M)) (hKbot : K ≠ ⊥) :
    (kappaPrimes M).Nonempty := by
  obtain ⟨p, hp, hpK⟩ := Nat.exists_prime_and_dvd (n := Nat.card ↥K)
    (fun h => hKbot (Subgroup.card_eq_one.1 h))
  refine ⟨p, isPiSubgroup_iff.1 hK.isPiSubgroup p ?_⟩
  rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hKM).toEquiv]
  exact Nat.mem_primeFactors.2 ⟨hp, hpK, Nat.card_pos.ne'⟩

theorem natCard_eq_commutator_mul_of_isLocalKappaSetup
    (h₃ : _root_.CFSG.FeitThompson.Statements.FNI_kappa_local_pair.{u})
    (h₅ : _root_.CFSG.FeitThompson.Statements.FNI_kappa_semiprime_complement_existence.{u})
    [Finite G] (hG : IsFBGAmbient G) {M K U : Subgroup G}
    (hsetup : IsLocalKappaSetup M K U) (hKbot : K ≠ ⊥) :
    Nat.card ↥M = Nat.card ↥(⁅M, M⁆ : Subgroup G) * Nat.card ↥K := by
  have _i : Fintype G := Fintype.ofFinite G
  have hamb : Prep03.IsAmbient G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable⟩
  have hsetup03 : Prep03.IsKappaSetup G M K (Prep03.cent (sigmaCore M) (K : Set G))
      (K ⊔ Prep03.cent (sigmaCore M) (K : Set G)) :=
    { ambient := hamb
      isCoatom := hsetup.isCoatom
      kappa_nonempty :=
        kappaPrimes_nonempty_of_isHallPiSubgroup_ne_bot hsetup.le_M_K hsetup.hall_K hKbot
      isHall_K := isHallPiOf_of_isHallPiSubgroupOf ⟨hsetup.le_M_K, hsetup.hall_K⟩
      A_eq := rfl
      Z_eq := rfl }
  obtain ⟨hmain, -, -⟩ :=
    _root_.CFSG.FeitThompson.Proofs.FNI_kappa_derived_complement h₃ h₅ G M K _ _ hsetup03
  exact natCard_of_isSemidirect hmain

theorem le_commutator_of_forall_notMem_kappaPrimes [Finite G] {M K Y : Subgroup G}
    (hKM : K ≤ M) (hK : IsHallPiSubgroup (kappaPrimes M) (K.subgroupOf M))
    (hcard : Nat.card ↥M = Nat.card ↥(⁅M, M⁆ : Subgroup G) * Nat.card ↥K)
    (hYM : Y ≤ M) (hY : ∀ p ∈ (Nat.card ↥Y).primeFactors, p ∉ kappaPrimes M) :
    Y ≤ ⁅M, M⁆ := by
  have hmap : (_root_.commutator ↥M).map M.subtype = (⁅M, M⁆ : Subgroup G) :=
    Subgroup.map_subtype_commutator M
  have hcardC : Nat.card ↥(_root_.commutator ↥M) = Nat.card ↥(⁅M, M⁆ : Subgroup G) := by
    rw [← hmap, Subgroup.card_map_of_injective M.subtype_injective]
  have hcardK : Nat.card ↥(K.subgroupOf M) = Nat.card ↥K :=
    Nat.card_congr (Subgroup.subgroupOfEquivOfLe hKM).toEquiv
  have hidx : (_root_.commutator ↥M).index = Nat.card ↥K := by
    have h1 : Nat.card ↥(_root_.commutator ↥M) * (_root_.commutator ↥M).index = Nat.card ↥M :=
      Subgroup.card_mul_index _
    rw [hcardC, hcard] at h1
    exact Nat.eq_of_mul_eq_mul_left Nat.card_pos h1
  have hidxK : (K.subgroupOf M).index = Nat.card ↥(⁅M, M⁆ : Subgroup G) := by
    have h1 : Nat.card ↥(K.subgroupOf M) * (K.subgroupOf M).index = Nat.card ↥M :=
      Subgroup.card_mul_index _
    rw [hcardK, hcard, mul_comm (Nat.card ↥(⁅M, M⁆ : Subgroup G))] at h1
    exact Nat.eq_of_mul_eq_mul_left Nat.card_pos h1
  have hHall : IsHallPiSubgroup ((kappaPrimes M)ᶜ) (_root_.commutator ↥M) := by
    constructor
    · refine isPiSubgroup_iff.2 fun p hp => ?_
      refine hK.notMem_of_mem_primeFactors_index p ?_
      rw [hidxK, ← hcardC]; exact hp
    · intro p hp hpc
      rw [hidx] at hp
      exact hpc (isPiSubgroup_iff.1 hK.isPiSubgroup p (by rwa [hcardK]))
  have hYpi : IsPiSubgroup ((kappaPrimes M)ᶜ) (Y.subgroupOf M) := by
    refine isPiSubgroup_iff.2 fun p hp => ?_
    exact hY p (by rwa [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hYM).toEquiv] at hp)
  have hle := hHall.le_of_isPiSubgroup hYpi
  have hmapped := Subgroup.map_mono (f := M.subtype) hle
  rwa [Subgroup.map_subgroupOf_eq_of_le hYM, hmap] at hmapped

theorem ne_bot_mixedFitting_of_coe_eq_mul [Finite G] {M : Subgroup G}
    (hprod : (mixedFitting M : Set G) = (hallCoreIn M : Set G) *
      ((centralizerWithin M (hallCoreIn M) : Subgroup G) : Set G))
    (hH : ⊥ < hallCoreIn M) : mixedFitting M ≠ ⊥ := by
  obtain ⟨x, hx⟩ := Subgroup.ne_bot_iff_exists_ne_one.1 (bot_lt_iff_ne_bot.1 hH)
  intro hbot
  have hmem : (x : G) ∈ (mixedFitting M : Set G) := by
    rw [hprod]
    simpa using Set.mul_mem_mul x.2 (one_mem (centralizerWithin M (hallCoreIn M)))
  rw [hbot] at hmem
  exact hx (Subtype.ext (by simpa using hmem))

theorem structure_of_isNilpotent_sigmaCore
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FBG_tau_two_hall_abelian.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FNI_kappa_local_pair.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FNI_kappa_normalizer_centralizer_structure.{u})
    (h₅ : _root_.CFSG.FeitThompson.Statements.FNI_kappa_semiprime_complement_existence.{u})
    (h₇ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₈ : _root_.CFSG.FeitThompson.Statements.FTS_outside_sigma_plane_structure.{u})
    (h₉ : _root_.CFSG.FeitThompson.Statements.FTS_tau_one_fixed_line_centralizer_unique.{u})
    [Finite G] (hG : IsFBGAmbient G) {M K U : Subgroup G}
    (hsetup : IsLocalKappaSetup M K U) (hnil : Group.IsNilpotent ↥(sigmaCore M)) :
    ⊥ < hallCoreIn M ∧ hallCoreIn M ≤ sigmaCore M ∧ sigmaCore M ≤ ⁅M, M⁆ ∧
      IsNilpotentQuotient (⁅M, M⁆ : Subgroup G) (hallCoreIn M) ∧
      ⁅(⁅M, M⁆ : Subgroup G), (⁅M, M⁆ : Subgroup G)⁆ ≤ mixedFitting M ∧
      ((mixedFitting M : Set G) = (hallCoreIn M : Set G) *
        ((centralizerWithin M (hallCoreIn M) : Subgroup G) : Set G)) ∧
      (K ≠ ⊥ → mixedFitting M ≤ ⁅M, M⁆) := by
  have _i : Fintype G := Fintype.ofFinite G
  have hGmin : IsOddOrderMinimalSimple G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable⟩
  obtain ⟨Y, hY⟩ :=
    exists_isSylowProduct (mixedFitting M) {p : ℕ | p.Prime ∧ p ∉ sigmaPrimes M}
  obtain ⟨hHS, -, -, hYτ, hdir, hprod, -, hquot, hM''⟩ :=
    _root_.CFSG.FeitThompson.Proofs.FBG_nilpotent_sigma_core_fitting_structure h₁ h₂ h₄ h₅ h₇ h₈ h₉
      G hG M hsetup.isCoatom hnil Y hY
  have hSle : sigmaCore M ≤ (⁅M, M⁆ : Subgroup G) := (h₁ G hGmin M hsetup.isCoatom).2.2
  have hSne : sigmaCore M ≠ ⊥ :=
    (_root_.CFSG.FeitThompson.Proofs.FBG_sigma_core_nontrivial h₁ G hGmin M hsetup.isCoatom).2
  refine ⟨by rw [hHS]; exact bot_lt_iff_ne_bot.2 hSne, hHS.le, hSle,
    hquot.isNilpotentQuotient, hM''.trans hdir.left_le, by rw [hHS]; exact hprod,
    fun hKbot => ?_⟩
  have hcard := natCard_eq_commutator_mul_of_isLocalKappaSetup h₃ h₅ hG hsetup hKbot
  have hYM : Y ≤ M := hdir.right_le.trans (mixedFitting_le M)
  have hYle : Y ≤ (⁅M, M⁆ : Subgroup G) :=
    le_commutator_of_forall_notMem_kappaPrimes hsetup.le_M_K hsetup.hall_K hcard hYM
      fun p hp => _root_.CFSG.FeitThompson.Proofs.notMem_kappaPrimes_of_mem_tauTwoPrimes (hYτ hp)
  rw [← hdir.sup_eq]
  exact sup_le hSle hYle

theorem structure_of_not_isNilpotent_sigmaCore
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u})
    (h₅ : _root_.CFSG.FeitThompson.Statements.FNI_kappa_semiprime_complement_existence.{u})
    (h₆ : _root_.CFSG.FeitThompson.Statements.FNI_kappa_trivial_residual_prime_fixed_core.{u})
    (h₇ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₈ : _root_.CFSG.FeitThompson.Statements.FTS_outside_sigma_plane_structure.{u})
    [Finite G] (hG : IsFBGAmbient G) {M K U : Subgroup G}
    (hsetup : IsLocalKappaSetup M K U) (hnil : ¬ Group.IsNilpotent ↥(sigmaCore M)) :
    (⊥ < hallCoreIn M ∧ hallCoreIn M ≤ sigmaCore M ∧ sigmaCore M ≤ ⁅M, M⁆ ∧
        IsNilpotentQuotient (⁅M, M⁆ : Subgroup G) (hallCoreIn M) ∧
        ⁅(⁅M, M⁆ : Subgroup G), (⁅M, M⁆ : Subgroup G)⁆ ≤ mixedFitting M ∧
        ((mixedFitting M : Set G) = (hallCoreIn M : Set G) *
          ((centralizerWithin M (hallCoreIn M) : Subgroup G) : Set G)) ∧
        (K ≠ ⊥ → mixedFitting M ≤ ⁅M, M⁆)) ∧
      U = ⊥ ∧ (Nat.card ↥K).Prime ∧ IsTIWithNormalizer (sharp (mixedFitting M)) M := by
  have _i : Fintype G := Fintype.ofFinite G
  have hGmin : IsOddOrderMinimalSimple G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable⟩
  obtain ⟨-, hKclause, hHbot, hHS, hSeq, hquot, hcomm, hprod, hFlt, hnorm, hTI⟩ :=
    _root_.CFSG.FeitThompson.Proofs.FBG_nonnilpotent_sigma_core_hall_structure h₁ h₅ h₆ h₇ h₈
      G hG M hsetup.isCoatom hnil
  obtain ⟨-, hKprime, -⟩ := hKclause K hsetup.le_M_K hsetup.hall_K
  have hHne : hallCoreIn M ≠ sigmaCore M := fun h =>
    hnil ((_root_.CFSG.FeitThompson.Proofs.FBG_normal_hall_core_sigma_containment.{u}
      G hG M hsetup.isCoatom).2.1 h)
  have hUbot : U = ⊥ :=
    (_root_.CFSG.FeitThompson.Proofs.FBG_residual_complement_nilpotent_core h₁ h₇ h₈ G hGmin M
      hsetup.isCoatom K U ⟨hsetup.le_M_K, hsetup.hall_K⟩ hsetup.le_M_U hsetup.semidirect_M
      hsetup.semidirect_UK).2 hHne
  exact ⟨⟨hHbot, hHS.le, hSeq.le, hquot, hcomm, hprod, fun _ => hFlt.le⟩, hUbot, hKprime,
    isTIWithNormalizer_sharp_mixedFitting hnorm
      (ne_bot_mixedFitting_of_coe_eq_mul hprod hHbot) hTI⟩

end

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

public section

open _root_.Subgroup CFSG.FeitThompson
open CFSG.FeitThompson

universe u

theorem FBG_local_nilpotent_hall_core
    (h₁ : Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : Statements.FBG_tau_two_hall_abelian.{u})
    (h₃ : Statements.FNI_kappa_local_pair.{u})
    (h₄ : Statements.FNI_kappa_normalizer_centralizer_structure.{u})
    (h₅ : Statements.FNI_kappa_semiprime_complement_existence.{u})
    (h₆ : Statements.FNI_kappa_trivial_residual_prime_fixed_core.{u})
    (h₇ : Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₈ : Statements.FTS_outside_sigma_plane_structure.{u})
    (h₉ : Statements.FTS_tau_one_fixed_line_centralizer_unique.{u}) :
    Statements.FBG_local_nilpotent_hall_core.{u} := by
  intro G _ _ hG M K U hsetup
  by_cases hnil : Group.IsNilpotent ↥(sigmaCore M)
  ·
    refine ⟨structure_of_isNilpotent_sigmaCore h₁ h₂ h₃ h₄ h₅ h₇ h₈ h₉ hG hsetup hnil,
      fun hHne => absurd ?_ hHne⟩
    exact (FBG_normal_hall_core_sigma_containment.{u} G hG M hsetup.isCoatom).2.2 hnil
  · obtain ⟨hmain, hrest⟩ :=
      structure_of_not_isNilpotent_sigmaCore h₁ h₅ h₆ h₇ h₈ hG hsetup hnil
    exact ⟨hmain, fun _ => hrest⟩

end

end CFSG.FeitThompson.Proofs
