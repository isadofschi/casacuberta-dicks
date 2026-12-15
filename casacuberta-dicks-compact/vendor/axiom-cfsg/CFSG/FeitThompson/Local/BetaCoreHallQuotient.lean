/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/BetaCoreHallQuotient.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.LocalComplementaryPrimeConstraint
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheWitnessedPConfiguration
public import CFSG.FeitThompson.Definitions.UniqueMaximalOvergroup
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
import CFSG.FeitThompson.Local.AlphaCoreNormalHall
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
import CFSG.FeitThompson.Local.BetaPrimeDerivedComplement
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
import CFSG.FeitThompson.Local.CentralSylowFixedFreeCycle
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.InvariantHallPiSubgroupExtension
import CFSG.FeitThompson.Local.InvariantRankTwoFactorsFixedFreeCycle
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.MixedFittingComplementCoreEquality
import CFSG.FeitThompson.Local.NormalComplementsPiCoreQuotient
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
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
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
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
public import Mathlib.Algebra.EuclideanDomain.Int
public import Mathlib.Algebra.Field.Defs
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
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Polynomial.AlgebraMap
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
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Prime.Int
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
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
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Pi
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FixedSubmodule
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
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms
public import Mathlib.Order.CompletePartialOrder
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
public import Mathlib.RingTheory.Coprime.Lemmas
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Flat.Equalizer
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.IntegralClosure.IsIntegralClosure.Basic
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.LinearCombination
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
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Topology.Sheaves.Init
public import Mathlib

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open CFSG.FeitThompson _root_.Subgroup

universe u

variable {G : Type u} [Group G] {M : Subgroup G}

theorem le_normalizer_commutator_self (M : Subgroup G) :
    M ≤ normalizer ((⁅M, M⁆ : Subgroup G) : Set G) :=
  (Subgroup.normal_subgroupOf_iff_le_normalizer (Subgroup.commutator_le_self M)).1
    (normal_subgroupOf_commutator_self M)

variable [Finite G]

instance betaCore_characteristic_subgroupOf (M : Subgroup G) :
    ((betaCore M).subgroupOf M).Characteristic := by
  rw [subgroupOf_betaCore]; exact piCore_characteristic _ _

theorem betaCore_le_commutator (hG : Prep06.IsMinimalOddSimple G) (hM : IsCoatom M)
    (hSM : sigmaCore M ≤ (⁅M, M⁆ : Subgroup G)) : betaCore M ≤ (⁅M, M⁆ : Subgroup G) := by
  have := hG.simple
  exact (le_sigmaCore (betaCore_le M) (betaCore_normal_subgroupOf M)
    ((isPiSubgroup_betaCore M).mono
      (betaPrimes_subset_sigmaPrimes hG.nonabelian hG.odd hG.solvable hM))).trans hSM

theorem betaCore_eq_map_piCore_commutator (hG : Prep06.IsMinimalOddSimple G) (hM : IsCoatom M)
    (hSM : sigmaCore M ≤ (⁅M, M⁆ : Subgroup G)) :
    betaCore M =
      (piCore (betaPrimes ↥M) ↥(⁅M, M⁆ : Subgroup G)).map (⁅M, M⁆ : Subgroup G).subtype := by
  have hBM' : betaCore M ≤ (⁅M, M⁆ : Subgroup G) := betaCore_le_commutator hG hM hSM
  refine le_antisymm ?_ ?_
  · rw [le_map_piCore_iff _ hBM']
    refine le_piCore (normal_subgroupOf_of_le_normalizer hBM'
      ((Subgroup.commutator_le_self M).trans (le_normalizer_betaCore M))) ?_
    refine isPiSubgroup_map_subtype_iff.1 ?_
    rw [Subgroup.map_subgroupOf_eq_of_le hBM']
    exact isPiSubgroup_betaCore M
  · have hDle : (piCore (betaPrimes ↥M) ↥(⁅M, M⁆ : Subgroup G)).map
        (⁅M, M⁆ : Subgroup G).subtype ≤ (⁅M, M⁆ : Subgroup G) := Subgroup.map_subtype_le _
    refine le_betaCore (hDle.trans (Subgroup.commutator_le_self M))
      (normal_subgroupOf_of_le_normalizer (hDle.trans (Subgroup.commutator_le_self M))
        ((le_normalizer_commutator_self M).trans
          (normalizer_le_normalizer_map_subtype _ _))) ?_
    exact isPiSubgroup_map_subtype_iff.2 (isPiSubgroup_piCore _ _)

theorem subgroupOf_betaCore_commutator (hG : Prep06.IsMinimalOddSimple G) (hM : IsCoatom M)
    (hSM : sigmaCore M ≤ (⁅M, M⁆ : Subgroup G)) :
    (betaCore M).subgroupOf (⁅M, M⁆ : Subgroup G) =
      piCore (betaPrimes ↥M) ↥(⁅M, M⁆ : Subgroup G) := by
  rw [betaCore_eq_map_piCore_commutator hG hM hSM, Subgroup.subgroupOf,
    Subgroup.comap_map_eq_self_of_injective (⁅M, M⁆ : Subgroup G).subtype_injective]

theorem normal_subgroupOf_betaCore_commutator (hG : Prep06.IsMinimalOddSimple G) (hM : IsCoatom M)
    (hSM : sigmaCore M ≤ (⁅M, M⁆ : Subgroup G)) :
    ((betaCore M).subgroupOf (⁅M, M⁆ : Subgroup G)).Normal := by
  rw [subgroupOf_betaCore_commutator hG hM hSM]; exact piCore_normal _ _

theorem notMem_betaPrimes_of_dvd_relIndex_commutator_self
    (hG : Prep06.IsMinimalOddSimple G) (hM : IsCoatom M)
    (hHall : IsHallPiSubgroup (sigmaPrimes M) ((sigmaCore M).subgroupOf M))
    (hSM : sigmaCore M ≤ (⁅M, M⁆ : Subgroup G)) {p : ℕ}
    (hdvd : p ∣ (⁅M, M⁆ : Subgroup G).relIndex M) : p ∉ betaPrimes ↥M := by
  have := hG.simple
  intro hp
  have hpσ : p ∈ sigmaPrimes M :=
    betaPrimes_subset_sigmaPrimes hG.nonabelian hG.odd hG.solvable hM hp
  have hmul := Subgroup.relIndex_mul_relIndex (sigmaCore M) (⁅M, M⁆ : Subgroup G) M hSM
    (Subgroup.commutator_le_self M)
  refine hHall.notMem_of_mem_primeFactors_index (p := p) ?_ hpσ
  rw [index_subgroupOf]
  refine Nat.mem_primeFactors.2 ⟨prime_of_mem_sigmaPrimes hpσ, hmul ▸ hdvd.mul_left _, ?_⟩
  rw [← index_subgroupOf]
  exact Subgroup.index_ne_zero_of_finite

section Hyp

variable (h₂ : Statements.FTS_proper_subgroup_p_length_one.{u})
  (hG : Prep06.IsMinimalOddSimple G) (hM : IsCoatom M)

include h₂ hG hM in
theorem exists_index_pComplCore_commutator_eq_pow
    {p : ℕ} (hp : p ∈ (Nat.card ↥(⁅M, M⁆ : Subgroup G)).primeFactors)
    (hbeta : p ∉ betaPrimes ↥M) :
    ∃ a : ℕ, (pComplCore p ↥(⁅M, M⁆ : Subgroup G)).index = p ^ a := by
  have hpp : p.Prime := Nat.prime_of_mem_primeFactors hp
  have hodd : Odd p := hG.odd.of_dvd_nat
    ((Nat.dvd_of_mem_primeFactors hp).trans (Subgroup.card_subgroup_dvd_card _))
  have hG8 : CFSG.FeitThompson.Prep08.IsMinimalSimpleOddOrder G :=
    ⟨hG.simple, hG.nonabelian, hG.odd, hG.solvable⟩
  obtain ⟨n, hn⟩ := exists_relIndex_derived_eq_pow h₂ hG8 hM hpp hodd hbeta
  exact ⟨n, by rwa [relIndex_prep06_pComplCoreIn] at hn⟩

include h₂ hG hM in
theorem isHallPiSubgroup_piCore_commutator :
    IsHallPiSubgroup (betaPrimes ↥M) (piCore (betaPrimes ↥M) ↥(⁅M, M⁆ : Subgroup G)) := by
  have hsolv : Group.IsSolvable ↥(⁅M, M⁆ : Subgroup G) :=
    isSolvable_of_le_of_isSolvable (Subgroup.commutator_le_self M) (hG.solvable M hM.1)
  exact isHallPiSubgroup_piCore fun _ hp hpb =>
    exists_index_pComplCore_commutator_eq_pow h₂ hG hM hp hpb

include h₂ hG hM in
theorem isNilpotent_quotient_piCore_commutator :
    Group.IsNilpotent (↥(⁅M, M⁆ : Subgroup G) ⧸ piCore (betaPrimes ↥M) ↥(⁅M, M⁆ : Subgroup G)) :=
  isNilpotent_quotient_piCore fun _ hp hpb =>
    exists_index_pComplCore_commutator_eq_pow h₂ hG hM hp hpb

include h₂ hG hM in
theorem notMem_betaPrimes_of_dvd_relIndex_betaCore_commutator
    (hSM : sigmaCore M ≤ (⁅M, M⁆ : Subgroup G)) {p : ℕ}
    (hdvd : p ∣ (betaCore M).relIndex (⁅M, M⁆ : Subgroup G)) : p ∉ betaPrimes ↥M := by
  intro hp
  have hrel : (betaCore M).relIndex (⁅M, M⁆ : Subgroup G) =
      (piCore (betaPrimes ↥M) ↥(⁅M, M⁆ : Subgroup G)).index := by
    rw [← index_subgroupOf, subgroupOf_betaCore_commutator hG hM hSM]
  refine (isHallPiSubgroup_piCore_commutator h₂ hG hM).notMem_of_mem_primeFactors_index
    (p := p) ?_ hp
  exact Nat.mem_primeFactors.2 ⟨prime_of_mem_betaPrimes hp, hrel ▸ hdvd,
    hrel ▸ Subgroup.index_ne_zero_of_finite⟩

include h₂ hG hM in
theorem isHallPiIn_betaCore
    (hHall : IsHallPiSubgroup (sigmaPrimes M) ((sigmaCore M).subgroupOf M))
    (hSM : sigmaCore M ≤ (⁅M, M⁆ : Subgroup G)) :
    Prep06.IsHallPiIn (betaPrimes ↥M) (betaCore M) M := by
  refine ⟨betaCore_le M, fun p hp => isPiSubgroup_iff.1 (isPiSubgroup_betaCore M) p hp,
    fun p hp => ?_⟩
  have hBM' : betaCore M ≤ (⁅M, M⁆ : Subgroup G) := betaCore_le_commutator hG hM hSM
  have hmul := Subgroup.relIndex_mul_relIndex (betaCore M) (⁅M, M⁆ : Subgroup G) M hBM'
    (Subgroup.commutator_le_self M)
  have hdvd : p ∣ (betaCore M).relIndex (⁅M, M⁆ : Subgroup G) *
      (⁅M, M⁆ : Subgroup G).relIndex M := hmul ▸ Nat.dvd_of_mem_primeFactors hp
  rcases (Nat.Prime.dvd_mul (Nat.prime_of_mem_primeFactors hp)).1 hdvd with h | h
  · exact notMem_betaPrimes_of_dvd_relIndex_betaCore_commutator h₂ hG hM hSM h
  · exact notMem_betaPrimes_of_dvd_relIndex_commutator_self hG hM hHall hSM h

include h₂ hG hM in
theorem isHallPiIn_betaCore_top
    (hHall : IsHallPiSubgroup (sigmaPrimes M) ((sigmaCore M).subgroupOf M))
    (hSM : sigmaCore M ≤ (⁅M, M⁆ : Subgroup G)) :
    Prep06.IsHallPiIn (betaPrimes ↥M) (betaCore M) ⊤ := by
  have := hG.simple
  refine ⟨le_top, fun p hp => isPiSubgroup_iff.1 (isPiSubgroup_betaCore M) p hp, fun p hp => ?_⟩
  rw [Subgroup.relIndex_top_right] at hp
  have hmul := Subgroup.relIndex_mul_index (betaCore_le M)
  have hdvd : p ∣ (betaCore M).relIndex M * M.index := hmul ▸ Nat.dvd_of_mem_primeFactors hp
  rcases (Nat.Prime.dvd_mul (Nat.prime_of_mem_primeFactors hp)).1 hdvd with h | h
  · exact (isHallPiIn_betaCore h₂ hG hM hHall hSM).2.2 p
      (Nat.mem_primeFactors.2 ⟨Nat.prime_of_mem_primeFactors hp, h,
        Subgroup.index_ne_zero_of_finite (H := (betaCore M).subgroupOf M)⟩)
  · intro hpβ
    exact not_dvd_index_of_mem_sigmaPrimes
      (betaPrimes_subset_sigmaPrimes hG.nonabelian hG.odd hG.solvable hM hpβ) h

end Hyp

theorem FTS_beta_core_hall_quotient
    (h₁ : CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : Statements.FTS_proper_subgroup_p_length_one.{u}) :
    Statements.FTS_beta_core_hall_quotient.{u} := by
  intro G _ _ hG M hM
  have hMc : IsCoatom M := hM
  have hG2 : CFSG.FeitThompson.IsOddOrderMinimalSimple G :=
    ⟨hG.odd, hG.simple, hG.nonabelian, hG.solvable⟩
  obtain ⟨hHallM, -, hSM⟩ := h₁ G hG2 M hMc
  have hHall : IsHallPiSubgroup (sigmaPrimes M) ((sigmaCore M).subgroupOf M) := hHallM.2
  have heq : (betaCore M).subgroupOf (⁅M, M⁆ : Subgroup G) =
      piCore (betaPrimes ↥M) ↥(⁅M, M⁆ : Subgroup G) :=
    subgroupOf_betaCore_commutator hG hMc hSM
  refine ⟨betaCore_characteristic_subgroupOf M, le_normalizer_betaCore M,
    isHallPiIn_betaCore h₂ hG hMc hHall hSM, betaCore_le_commutator hG hMc hSM,
    isHallPiIn_betaCore_top h₂ hG hMc hHall hSM,
    normal_subgroupOf_betaCore_commutator hG hMc hSM, ?_⟩
  have hN : ((betaCore M).subgroupOf (⁅M, M⁆ : Subgroup G)).Normal :=
    normal_subgroupOf_betaCore_commutator hG hMc hSM
  exact Group.nilpotent_of_mulEquiv (_h := isNilpotent_quotient_piCore_commutator h₂ hG hMc)
    (QuotientGroup.quotientMulEquivOfEq heq.symm)

end

end CFSG.FeitThompson.Proofs
