/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/TauOneThreeNoncentralThirdFactorFree.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheThreeTauPrimeSets
public import CFSG.FeitThompson.Definitions.TheWitnessedPConfiguration
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
import CFSG.FeitThompson.Foundations.QuotientActsOnAbelianNormal
import CFSG.FeitThompson.Foundations.SolvableGroupElemAbelianMinNormal
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
import CFSG.FeitThompson.Local.AbelianAmbientNormalHallInertiaExponent
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
import CFSG.FeitThompson.Local.CentralSylowFixedFreeCycle
public import CFSG.FeitThompson.Local.CharacteristicCriticalSubgroup
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FittingSplitsNormalHall
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.MixedFittingComplementCoreEquality
import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
import CFSG.FeitThompson.Local.NonconjugateIntersectionPrimeCentralization
import CFSG.FeitThompson.Local.OddFrobeniusComplementPrimeSubgroupsNormal
import CFSG.FeitThompson.Local.OvergroupJoinsInvariantPrimeSubgroups
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
import CFSG.FeitThompson.Local.PrimeCentralizerMinimalFittingAbelian
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
import CFSG.FeitThompson.Local.QuotientFittingInvariantComplement
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SigmaComplementExistsNontrivial
import CFSG.FeitThompson.Local.SignalizerRegularActionFromBase
import CFSG.FeitThompson.Local.Tau13CoreFixedSylowRegularNormalizer
import CFSG.FeitThompson.Local.Tau13NoncentralPrimeConfiguration
import CFSG.FeitThompson.Local.TauOneIntersectionAsymmetry
import CFSG.FeitThompson.Local.TauThreeHallFixedCentralizer
import CFSG.FeitThompson.Local.TauTwoFactorContainsPlaneRegularActions
import CFSG.FeitThompson.Local.ThreePrimeComplementDecomposition
import CFSG.FeitThompson.OddOrder.MaximalOvergroupExistence
import CFSG.FeitThompson.OddOrder.NontrivialPSubgroupProper
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
public import CFSG.FeitThompson.Representations.OddCyclicFactorOrders
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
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

open _root_.Subgroup CFSG.FeitThompson

universe u

variable {G : Type u} [Group G]

theorem le_centralizer_of_le_centralizer_symm {A B : Subgroup G}
    (h : A ≤ centralizer (B : Set G)) : B ≤ centralizer (A : Set G) := by
  rw [← Subgroup.commutator_eq_bot_iff_le_centralizer] at h ⊢
  rwa [Subgroup.commutator_comm]

theorem natCard_eq_pow_factorization_of_le_of_le [Finite G] {v : ℕ} (hv : v.Prime)
    {U K S : Subgroup G} (hUK : U ≤ K) (hKS : K ≤ S)
    (hU : Nat.card ↥U = v ^ (Nat.card ↥S).factorization v) :
    Nat.card ↥U = v ^ (Nat.card ↥K).factorization v := by
  have hdvdK : v ^ (Nat.card ↥S).factorization v ∣ Nat.card ↥K :=
    hU ▸ Subgroup.card_dvd_of_le hUK
  have h1 : (Nat.card ↥S).factorization v ≤ (Nat.card ↥K).factorization v :=
    (Nat.Prime.pow_dvd_iff_le_factorization hv Nat.card_pos.ne').1 hdvdK
  have h2 : (Nat.card ↥K).factorization v ≤ (Nat.card ↥S).factorization v :=
    (Nat.factorization_le_iff_dvd Nat.card_pos.ne' Nat.card_pos.ne').2
      (Subgroup.card_dvd_of_le hKS) v
  rw [hU]
  congr 1
  omega

theorem factorization_natCard_sigmaCore_inf_eq [Finite G] {M L : Subgroup G} {v : ℕ}
    (hv : v.Prime) (hHallG : IsHallPiSubgroup (sigmaPrimes M) (sigmaCore M))
    (hvσ : v ∈ sigmaPrimes M) :
    (Nat.card ↥(sigmaCore M ⊓ L : Subgroup G)).factorization v
      = (Nat.card ↥(M ⊓ L : Subgroup G)).factorization v := by
  have _inst : ((sigmaCore M).subgroupOf M).Normal :=
    Subgroup.normal_subgroupOf_of_le_normalizer (le_normalizer_sigmaCore M)
  have hJ : sigmaCore M ⊓ (M ⊓ L : Subgroup G) = sigmaCore M ⊓ L := by
    rw [← inf_assoc, inf_eq_left.2 (sigmaCore_le M)]
  have hdvd : (sigmaCore M ⊓ L : Subgroup G).relIndex (M ⊓ L) ∣ (sigmaCore M).index := by
    rw [← hJ]
    exact relIndex_inf_dvd_index (sigmaCore_le M) inf_le_left
  have hnd : ¬ v ∣ (sigmaCore M ⊓ L : Subgroup G).relIndex (M ⊓ L) := fun h =>
    hHallG.notMem_of_mem_primeFactors_index v
      (Nat.mem_primeFactors.2 ⟨hv, h.trans hdvd, Subgroup.index_ne_zero_of_finite⟩) hvσ
  exact factorization_natCard_eq_of_not_dvd_relIndex (le_refl _)
    (le_inf (inf_le_left.trans (sigmaCore_le M)) inf_le_right) hnd

theorem exists_invariant_sylow_le_normalizer [Finite G] {C A : Subgroup G} {v : ℕ} (hv : v.Prime)
    (hsolv : Group.IsSolvable ↥(C ⊔ A)) (hAC : A ≤ normalizer (C : Set G))
    (hcop : (Nat.card ↥C).Coprime (Nat.card ↥A)) :
    ∃ U : Subgroup G, U ≤ C ∧ Nat.card ↥U = v ^ (Nat.card ↥C).factorization v ∧
      A ≤ normalizer (U : Set G) := by
  obtain ⟨U, hUC, hUHall, -, hAU⟩ :=
    exists_isHallSubgroup_subgroupOf_ge_le_normalizer_of_le_normalizer (D := C) (A := A)
      (R := ⊥) hsolv hAC hcop ({v} : Set ℕ) bot_le (by simp [isPiNumber_iff])
      (by rw [Subgroup.normalizer_eq_top]; exact le_top)
  exact ⟨U, hUC, natCard_eq_pow_factorization_of_isHallSubgroup_singleton hv hUC hUHall, hAU⟩

theorem FNI_tau13_noncentral_third_factor_free
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FBG_sigma_prime_normalizer_narrow_rank_bound.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FTS_admissible_tau_one_prime_centralizer_inclusion.{u})
    (h₅ : _root_.CFSG.FeitThompson.Statements.FTS_beta_prime_centralizing_sylow.{u})
    (h₆ : _root_.CFSG.FeitThompson.Statements.FTS_proper_subgroup_p_length_one.{u})
    (h₇ : _root_.CFSG.FeitThompson.Statements.FTS_tau_one_fixed_line_centralizer_unique.{u})
    (h₈ : _root_.CFSG.FeitThompson.Statements.FTS_tau_one_three_prime_normalizer_transfer.{u}) :
    _root_.CFSG.FeitThompson.Statements.FNI_tau13_noncentral_third_factor_free.{u} := by
  intro G _ _ hG M E E₁ E₂ E₃ htf p hp P hPE₁ hPcard hPnc
  have _iG : Fintype G := Fintype.ofFinite G
  have := hG.isSimpleGroup
  have hG01 : CFSG.FeitThompson.IsFBGAmbient G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hG02 : CFSG.FeitThompson.IsOddOrderMinimalSimple G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hG04 : _root_.CFSG.FeitThompson.IsOddSimpleMinimal G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hG09 : CFSG.FeitThompson.Prep09.IsMinimalSimpleOddOrder G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hMc : IsCoatom M := htf.isSigmaComplement.isCoatom
  have hsd := htf.isSigmaComplement.semidirect
  have hEM : E ≤ M := hsd.right_le
  have hE₃E : E₃ ≤ E := htf.le_E₃
  have hE₁E : E₁ ≤ E := htf.le_E₁
  have hPE : P ≤ E := hPE₁.trans hE₁E
  have hPM : P ≤ M := hPE.trans hEM
  have hMsolv : Group.IsSolvable ↥M := hG.isSolvable_of_ne_top M hMc.1
  have hsc04 : _root_.CFSG.FeitThompson.IsSigmaComplement M E := ⟨hMc, hsd⟩
  have hsplit04 : _root_.CFSG.FeitThompson.IsNormalizedTauHallSplitting M E E₁ E₂ E₃ :=
    { le_E₁ := htf.le_E₁
      le_E₂ := htf.le_E₂
      le_E₃ := htf.le_E₃
      isHall_E₁ := htf.hall_E₁
      isHall_E₂ := htf.hall_E₂
      isHall_E₃ := htf.hall_E₃
      outer := htf.semidirect_E
      inner := htf.semidirect_E₂₁
      isCyclic_E₁ := htf.isCyclic_E₁
      isCyclic_E₃ := htf.isCyclic_E₃
      le_commutator_E₃ := htf.le_commutator_E₃
      normal_E₂_sup_E₃ := htf.normalizes_E₂E₃
      centralizer_E₃ := htf.centralizer_E₃ }
  obtain ⟨hHallOf, hHallG, -⟩ := h₁ G hG02 M hMc
  have hcop := (isHallOf_and_coprime_of_isInternalSemidirectProduct hHallOf hEM hsd).2
  have hpτ : p ∈ tau1Primes M := by
    obtain ⟨y, hyP, hyp⟩ := exists_mem_orderOf_eq_of_dvd hp (H := P) (by rw [hPcard])
    exact mem_of_isHallPiSubgroup_subgroupOf hE₁E htf.hall_E₁ (hPE₁ hyP) hp hyp
  obtain ⟨q, hq3, Q, hQE₃, hQne, hQcyc, hQsylE₃, hQsylM, hEQ, hQP0, -, hαβ, -, -, -, hAC⟩ :=
    FNI_tau13_noncentral_prime_configuration h₁ h₅ G hG M E E₁ E₂ E₃ htf p hp P hPE₁ hPcard hPnc
  have hQP : Q ⊓ centralizer (P : Set G) = ⊥ := hQP0
  have hq : q.Prime := prime_of_mem_tau3Primes hq3
  have hQM : Q ≤ M := hQsylM.1
  have hQE : Q ≤ E := hQE₃.trans hE₃E
  have hQcard : Nat.card ↥Q = q ^ (Nat.card ↥E₃).factorization q := hQsylE₃.2
  have hQcardM : Nat.card ↥Q = q ^ (Nat.card ↥M).factorization q := hQsylM.2
  have hkne : (Nat.card ↥E₃).factorization q ≠ 0 := by
    intro h
    rw [h, pow_zero] at hQcard
    exact hQne (Subgroup.card_eq_one.1 hQcard)
  have hqQ : q ∣ Nat.card ↥Q := by rw [hQcard]; exact dvd_pow_self q hkne
  obtain ⟨z, hzQ, hzord⟩ := exists_mem_orderOf_eq_of_dvd hq hqQ
  have hZQ : (zpowers z : Subgroup G) ≤ Q := zpowers_le.2 hzQ
  have hZcard : Nat.card ↥(zpowers z : Subgroup G) = q := by rw [Nat.card_zpowers, hzord]
  have hZne : (zpowers z : Subgroup G) ≠ ⊥ := by
    intro h
    rw [h, Subgroup.card_bot] at hZcard
    exact hq.one_lt.ne hZcard
  have hZpg : IsPGroup q ↥(zpowers z : Subgroup G) := IsPGroup.of_card (by rw [hZcard, pow_one])
  have hZE₃ : (zpowers z : Subgroup G) ≤ E₃ := hZQ.trans hQE₃
  have hZM : (zpowers z : Subgroup G) ≤ M := hZE₃.trans (hE₃E.trans hEM)
  have hNQZ : normalizer (Q : Set G) ≤ normalizer ((zpowers z : Subgroup G) : Set G) := by
    have : ((zpowers z : Subgroup G).subgroupOf Q).Characteristic :=
      @characteristic_of_isCyclic _ _ _ hQcyc _
    have h := normalizer_le_normalizer_map_subtype Q ((zpowers z : Subgroup G).subgroupOf Q)
    rwa [Subgroup.map_subgroupOf_eq_of_le hZQ] at h
  have hNE₃Z : normalizer (E₃ : Set G) ≤ normalizer ((zpowers z : Subgroup G) : Set G) := by
    have : ((zpowers z : Subgroup G).subgroupOf E₃).Characteristic :=
      @characteristic_of_isCyclic _ _ _ htf.isCyclic_E₃ _
    have h := normalizer_le_normalizer_map_subtype E₃ ((zpowers z : Subgroup G).subgroupOf E₃)
    rwa [Subgroup.map_subgroupOf_eq_of_le hZE₃] at h
  have hEZ : E ≤ normalizer ((zpowers z : Subgroup G) : Set G) :=
    htf.semidirect_E.le_normalizer.trans hNE₃Z
  obtain ⟨L, hL, hNZL⟩ := exists_isCoatom_ge_of_ne_top
    (normalizer_lt_top_of_isPGroup hG.not_isMulCommutative hq hZne hZpg).ne
  have hEL : E ≤ L := hEZ.trans hNZL
  have hNQL : normalizer (Q : Set G) ≤ L := hNQZ.trans hNZL
  have hQL : Q ≤ L := Subgroup.le_normalizer.trans hNQL
  have hPL : P ≤ L := hPE.trans hEL
  obtain ⟨hLnc, hXcent, hcomm⟩ :=
    h₈ G hG09 M hMc E hEM hsd q (Or.inr hq3) (zpowers z) hZM hZcard L hL hNZL
  have hQJ : Q ≤ centralizer ((sigmaCore M ⊓ L : Subgroup G) : Set G) := by
    by_cases hb : ⁅(sigmaCore M ⊓ L : Subgroup G), (M ⊓ L : Subgroup G)⁆ = ⊥
    · have h1 : (sigmaCore M ⊓ L : Subgroup G) ≤ centralizer ((M ⊓ L : Subgroup G) : Set G) :=
        Subgroup.commutator_eq_bot_iff_le_centralizer.1 hb
      exact le_centralizer_of_le_centralizer_symm
        (h1.trans (centralizer_le (SetLike.coe_subset_coe.2 (le_inf hQM hQL))))
    · obtain ⟨hqσL, -⟩ := hcomm hb
      refine hXcent Q (le_inf hQE hQL) ?_
      intro s hs
      rw [hQcard, Nat.primeFactors_prime_pow hkne hq, Finset.mem_singleton] at hs
      exact hs ▸ fun hq1 =>
        (Set.disjoint_left.1 (disjoint_tau1Primes_sigmaPrimes L)) hq1 hqσL
  have hCQ : sigmaCore M ⊓ centralizer (Q : Set G)
      = sigmaCore M ⊓ centralizer (E₃ : Set G) :=
    FNI_tau_three_hall_fixed_centralizer h₈ G hG04 M E E₁ E₂ E₃ hsc04 hsplit04 Q hQE₃ hQne
  have hCJ : sigmaCore M ⊓ centralizer (E₃ : Set G) = sigmaCore M ⊓ L := by
    rw [← hCQ]
    refine le_antisymm (le_inf inf_le_left
      (inf_le_right.trans ((centralizer_le_normalizer _).trans hNQL))) ?_
    exact le_inf inf_le_left (le_centralizer_of_le_centralizer_symm hQJ)
  have hncM : ∀ g : G, L ≠ CFSG.FeitThompson.conjSubgroup M g := hLnc
  have hCbot : sigmaCore M ⊓ centralizer (E₃ : Set G) = ⊥ := by
    by_contra hCne
    obtain ⟨v, hv, hvC⟩ :
        ∃ v, v.Prime ∧ v ∣ Nat.card ↥(sigmaCore M ⊓ centralizer (E₃ : Set G) : Subgroup G) := by
      have h1 : Nat.card ↥(sigmaCore M ⊓ centralizer (E₃ : Set G) : Subgroup G) ≠ 1 := fun h =>
        hCne (Subgroup.card_eq_one.1 h)
      exact ⟨_, Nat.minFac_prime h1, Nat.minFac_dvd _⟩
    have hCS : (sigmaCore M ⊓ centralizer (E₃ : Set G) : Subgroup G) ≤ sigmaCore M := inf_le_left
    have hCM : (sigmaCore M ⊓ centralizer (E₃ : Set G) : Subgroup G) ≤ M :=
      hCS.trans (sigmaCore_le M)
    have hECn : E ≤ normalizer ((sigmaCore M ⊓ centralizer (E₃ : Set G) : Subgroup G) : Set G) :=
      le_normalizer_inf_of_le_normalizer (hEM.trans (le_normalizer_sigmaCore M))
        ((htf.semidirect_E.le_normalizer).trans (normalizer_le_normalizer_centralizer E₃))
    have hsolvCE : Group.IsSolvable
        ↥((sigmaCore M ⊓ centralizer (E₃ : Set G)) ⊔ E : Subgroup G) :=
      isSolvable_of_le_of_isSolvable (sup_le hCM hEM) hMsolv
    have hcopC : (Nat.card ↥(sigmaCore M ⊓ centralizer (E₃ : Set G) : Subgroup G)).Coprime
        (Nat.card ↥E) := Nat.Coprime.coprime_dvd_left (Subgroup.card_dvd_of_le hCS) hcop
    obtain ⟨U, hUC, hUcard, hEU⟩ := exists_invariant_sylow_le_normalizer hv hsolvCE hECn hcopC
    have hvpos : (Nat.card ↥(sigmaCore M ⊓ centralizer (E₃ : Set G) : Subgroup G)).factorization v
        ≠ 0 := (hv.factorization_pos_of_dvd Nat.card_pos.ne' hvC).ne'
    have hvU : v ∣ Nat.card ↥U := by rw [hUcard]; exact dvd_pow_self v hvpos
    have hUne : U ≠ ⊥ := by
      intro h
      rw [h, Subgroup.card_bot] at hvU
      exact hv.one_lt.ne' (Nat.eq_one_of_dvd_one hvU)
    have hUS : U ≤ sigmaCore M := hUC.trans hCS
    have hUM : U ≤ M := hUC.trans hCM
    have hUJ : U ≤ sigmaCore M ⊓ L := hUC.trans (le_of_eq hCJ)
    have hUL : U ≤ L := hUJ.trans inf_le_right
    obtain ⟨hNUM, hUP⟩ := FNI_tau13_core_fixed_sylow_regular_normalizer h₁ h₆ h₇ h₈ G hG04
      M E E₁ E₂ E₃ hsc04 hsplit04 p q P Q hpτ hPE₁ hPcard hq3
      ((_root_.CFSG.FeitThompson.isSylowIn_iff_natCard hq hQE₃).2 hQcard) hQne hQP hαβ hAC
      L hL (fun g => Ne.symm (hncM g)) hEL hNQL v U hv hvC
      ((_root_.CFSG.FeitThompson.isSylowIn_iff_natCard hv hUC).2 hUcard) hEU
    have hnotcent : ¬ (sigmaCore M ⊓ L : Subgroup G) ≤ centralizer (P : Set G) := by
      intro hle
      exact hUne (le_bot_iff.1 (hUP ▸ le_inf (le_refl U) (hUJ.trans hle)))
    have hJne : ⁅(sigmaCore M ⊓ L : Subgroup G), (M ⊓ L : Subgroup G)⁆ ≠ ⊥ := by
      intro hb
      exact hnotcent ((Subgroup.commutator_eq_bot_iff_le_centralizer.1 hb).trans
        (centralizer_le (SetLike.coe_subset_coe.2 (le_inf hPM hPL))))
    have hsetup : CFSG.FeitThompson.IsNonconjugateSetup M L E p :=
      { isCoatom_M := hMc
        isCoatom_L := hL
        nonconj := hncM
        le_M_E := hEM
        semidirect := hsd
        prime := hp
        dvd_natCard_E := hPcard ▸ Subgroup.card_dvd_of_le hPE
        dvd_natCard_L := hPcard ▸ Subgroup.card_dvd_of_le hPL }
    have hpτL : p ∈ tau1Primes L := by
      by_contra hpn
      have hccc := FBG_nonconjugate_intersection_prime_centralization h₁ h₂ h₃ G hG01 M L E p
        hsetup hpn hJne P (le_inf hPM hPL) (IsPGroup.of_card (n := 1) (by rw [hPcard, pow_one]))
      exact hnotcent (le_centralizer_of_le_centralizer_symm
        (Subgroup.commutator_eq_bot_iff_le_centralizer.1 hccc))
    have hvσ : v ∈ sigmaPrimes M := isPiSubgroup_iff.1 (isPiSubgroup_sigmaCore M) v
      (Nat.mem_primeFactors.2 ⟨hv, hvU.trans (Subgroup.card_dvd_of_le hUS), Nat.card_pos.ne'⟩)
    have hUsylML : Nat.card ↥U = v ^ (Nat.card ↥(M ⊓ L : Subgroup G)).factorization v := by
      rw [hUcard, hCJ, factorization_natCard_sigmaCore_inf_eq hv hHallG hvσ]
    have hQsylML : Nat.card ↥Q = q ^ (Nat.card ↥(M ⊓ L : Subgroup G)).factorization q :=
      natCard_eq_pow_factorization_of_le_of_le hq (le_inf hQM hQL) inf_le_left hQcardM
    exact FBG_tau_one_intersection_asymmetry h₁ h₄ h₅ h₆ G hG02 M L hMc hL hncM p hp hpτ hpτL
      P (le_inf hPM hPL) hPcard q v hq hv Q U ⟨le_inf hQM hQL, hQsylML⟩
      ⟨le_inf hUM hUL, hUsylML⟩ (le_inf (hPE.trans hEQ) (hPE.trans hEU)) hQP hUP hNQL hNUM
  intro x hx hx1
  rw [CFSG.FeitThompson.Prep05.centralizerIn_eq]
  have hzp : (zpowers x : Subgroup G) ≤ E₃ := zpowers_le.2 hx
  have hne : (zpowers x : Subgroup G) ≠ ⊥ := by
    intro h
    exact hx1 (by simpa [h] using (mem_zpowers x))
  rw [FNI_tau_three_hall_fixed_centralizer h₈ G hG04 M E E₁ E₂ E₃ hsc04 hsplit04
    (zpowers x) hzp hne]
  exact hCbot

end

end CFSG.FeitThompson.Proofs
