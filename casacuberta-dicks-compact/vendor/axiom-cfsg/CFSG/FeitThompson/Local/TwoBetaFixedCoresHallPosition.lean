/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/TwoBetaFixedCoresHallPosition.lean`.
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
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.UniqueMaximalOvergroup
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
public import CFSG.FeitThompson.Foundations.PiSubgroupInHallSolvable
import CFSG.FeitThompson.Foundations.PrimeCoreLargestNormalPSubgroup
import CFSG.FeitThompson.Foundations.QuotientActsOnAbelianNormal
import CFSG.FeitThompson.Foundations.SolvableGroupElemAbelianMinNormal
import CFSG.FeitThompson.Foundations.SolvableHallConjugacy
public import CFSG.FeitThompson.Foundations.SolvableSubgroupSolvable
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
import CFSG.FeitThompson.Local.BetaNormalPrimeCentralizerPosition
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
import CFSG.FeitThompson.Local.BetaSubgroupNormalizerInMaximal
public import CFSG.FeitThompson.Local.CharacteristicCriticalSubgroup
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FittingOverlapPrimeCoreNoncyclic
import CFSG.FeitThompson.Local.FittingSplitsNormalHall
import CFSG.FeitThompson.Local.FrattiniArgumentNormalSylow
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.LargeAbelianNormalNoComplementaryPrime
import CFSG.FeitThompson.Local.LargestPrimeCharacteristicSylow
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
import CFSG.FeitThompson.Local.OutsideSigmaSylowCentralPrimeElement
import CFSG.FeitThompson.Local.PLengthOneNormalComplementElementSubgroup
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
import CFSG.FeitThompson.Local.PLengthOneSubgroupInheritance
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
import CFSG.FeitThompson.Local.PrimeFittingNormalSelfCentralizingAbelian
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.Local.SupportingFrobeniusComplementShape
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.OddOrder.TypeIIntersectionInSupportingKernel
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
import CFSG.FeitThompson.Representations.ConjugationTransportsDadeSignalizers
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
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

open CFSG.FeitThompson CFSG.FeitThompson
open _root_.Subgroup Pointwise

universe u

variable {G : Type*} [Group G] [Finite G]

theorem normal_subgroupOf_pCoreIn (s : ℕ) (H : Subgroup G) :
    ((CFSG.FeitThompson.pCoreIn s H).subgroupOf H).Normal := by
  rw [CFSG.FeitThompson.pCoreIn_eq, Subgroup.subgroupOf,
    Subgroup.comap_map_eq_self_of_injective H.subtype_injective]
  exact CFSG.FeitThompson.pCore_normal s ↥H

theorem pCoreIn_conj_smul (s : ℕ) (H : Subgroup G) (c : G) :
    CFSG.FeitThompson.pCoreIn s (MulAut.conj c • H) = MulAut.conj c • CFSG.FeitThompson.pCoreIn s H := by
  rw [CFSG.FeitThompson.pCoreIn_eq, CFSG.FeitThompson.pCoreIn_eq,
    conj_smul_eq_map_conj, conj_smul_eq_map_conj, map_map_pCore_comm (MulAut.conj c) H s]

theorem exists_prime_pCoreIn_ne_bot_of_isSolvable {H : Subgroup G} (hsolv : Group.IsSolvable ↥H)
    (hH : H ≠ ⊥) : ∃ s : ℕ, s.Prime ∧ CFSG.FeitThompson.pCoreIn s H ≠ ⊥ := by
  have := hsolv
  by_contra hcon
  simp only [not_exists, not_and, not_not] at hcon
  exact hH (eq_bot_of_forall_pCoreIn_eq_bot fun r hr => hcon r hr)

omit [Finite G] in
theorem conj_smul_ne_bot {Y : Subgroup G} (c : G) (h : Y ≠ ⊥) : MulAut.conj c • Y ≠ ⊥ := fun hc =>
  h (by simpa [smul_smul] using congrArg (fun Z => MulAut.conj c⁻¹ • Z) hc)

theorem exists_isHallPiSubgroupOf_ge_of_isPiSubgroup {π : Set ℕ} {X U : Subgroup G}
    (hsolv : Group.IsSolvable ↥X) (hUX : U ≤ X) (hU : IsPiSubgroup π U) :
    ∃ H : Subgroup G, IsHallPiSubgroupOf π H X ∧ U ≤ H := by
  have := hsolv
  have hU' : IsPiSubgroup π (U.subgroupOf X) := by
    refine isPiSubgroup_iff.2 fun p hp => isPiSubgroup_iff.1 hU p ?_
    rwa [natCard_subgroupOf_of_le hUX] at hp
  obtain ⟨H', hH', hUH'⟩ := exists_isHallSubgroup_ge_of_isPiSubgroup hU'
  refine ⟨H'.map X.subtype, ⟨Subgroup.map_subtype_le _, ?_⟩, ?_⟩
  · rw [Subgroup.subgroupOf, Subgroup.comap_map_eq_self_of_injective X.subtype_injective]
    exact isHallSubgroup_iff_isHallPiSubgroup.1 hH'
  · calc U = (U.subgroupOf X).map X.subtype := (Subgroup.map_subgroupOf_eq_of_le hUX).symm
      _ ≤ H'.map X.subtype := Subgroup.map_mono hUH'

theorem exists_mem_conj_smul_eq_of_isHallPiSubgroupOf {π : Set ℕ} {X H K : Subgroup G}
    (hsolv : Group.IsSolvable ↥X) (hH : IsHallPiSubgroupOf π H X)
    (hK : IsHallPiSubgroupOf π K X) : ∃ c ∈ X, MulAut.conj c • H = K := by
  have := hsolv
  obtain ⟨g, hg⟩ := exists_conj_smul_eq_of_isHallSubgroup
    (isHallSubgroup_iff_isHallPiSubgroup.2 hH.2) (isHallSubgroup_iff_isHallPiSubgroup.2 hK.2)
  have hgH : (MulAut.conj (g : G) • H).subgroupOf X = K.subgroupOf X := by
    rw [CFSG.FeitThompson.conj_smul_subgroupOf hH.1 g, hg]
  have hle : MulAut.conj (g : G) • H ≤ X := by
    intro x hx
    have hx' : (g : G)⁻¹ * x * g ∈ H := mem_conj_smul_iff.1 hx
    have hxeq : x = (g : G) * ((g : G)⁻¹ * x * g) * (g : G)⁻¹ := by group
    rw [hxeq]
    exact X.mul_mem (X.mul_mem g.2 (hH.1 hx')) (X.inv_mem g.2)
  exact ⟨g, g.2, le_antisymm (le_of_subgroupOf_le hle hgH.le)
    (le_of_subgroupOf_le hK.1 hgH.ge)⟩

theorem dvd_natCard_of_isHallPiSubgroupOf {π : Set ℕ} {H X : Subgroup G}
    (hH : IsHallPiSubgroupOf π H X) {r : ℕ} (hr : r.Prime) (hrπ : r ∈ π)
    (hrX : r ∣ Nat.card ↥X) : r ∣ Nat.card ↥H := by
  by_contra hrH
  have hprod : Nat.card ↥(H.subgroupOf X) * (H.subgroupOf X).index = Nat.card ↥X :=
    Subgroup.card_mul_index _
  have hcard : Nat.card ↥(H.subgroupOf X) = Nat.card ↥H := natCard_subgroupOf_of_le hH.1
  have hdvd : r ∣ (H.subgroupOf X).index := by
    refine (hr.dvd_mul.1 (hprod ▸ hrX)).resolve_left ?_
    rwa [hcard]
  exact hH.2.notMem_of_mem_primeFactors_index r
    (Nat.mem_primeFactors.2 ⟨hr, hdvd, Subgroup.index_ne_zero_of_finite⟩) hrπ

theorem exists_isHallPiSubgroupOf_ge_pCoreIn_ne_bot {π : Set ℕ} {C H₀ U : Subgroup G}
    (hsolv : Group.IsSolvable ↥C) (hH₀ : IsHallPiSubgroupOf π H₀ C) (hUC : U ≤ C)
    (hU : IsPiSubgroup π U) {s : ℕ} (hs : CFSG.FeitThompson.pCoreIn s H₀ ≠ ⊥) :
    ∃ H : Subgroup G, IsHallPiSubgroupOf π H C ∧ U ≤ H ∧ CFSG.FeitThompson.pCoreIn s H ≠ ⊥ := by
  obtain ⟨K, hK, hUK⟩ := exists_isHallPiSubgroupOf_ge_of_isPiSubgroup hsolv hUC hU
  obtain ⟨c, -, hconj⟩ := exists_mem_conj_smul_eq_of_isHallPiSubgroupOf hsolv hH₀ hK
  refine ⟨K, hK, hUK, ?_⟩
  rw [← hconj, pCoreIn_conj_smul]
  exact conj_smul_ne_bot c hs

theorem centralizer_ne_top (hG : IsFBGAmbient G) {P : Subgroup G} (hP : P ≠ ⊥) :
    (centralizer (P : Set G) : Subgroup G) ≠ ⊤ := by
  have := hG.isSimpleGroup
  obtain ⟨x, hx, hx1⟩ := (Subgroup.bot_or_exists_ne_one P).resolve_left hP
  have h1 : (centralizer (P : Set G) : Subgroup G) ≤ centralizer {x} :=
    Subgroup.centralizer_le (Set.singleton_subset_iff.2 hx)
  exact fun hc => (centralizer_singleton_lt_top hG.not_isMulCommutative hx1).ne
    (top_le_iff.1 (hc ▸ h1))

theorem exists_mem_betaPrimes_dvd {L₀ Y : Subgroup G} (hY : Y ≤ betaCore L₀) (hYne : Y ≠ ⊥) :
    ∃ r : ℕ, r.Prime ∧ r ∈ betaPrimes ↥L₀ ∧ r ∣ Nat.card ↥Y := by
  have : Nontrivial ↥Y := Y.nontrivial_iff_ne_bot.2 hYne
  obtain ⟨r, hr⟩ := primeFactors_natCard_nonempty ↥Y
  refine ⟨r, Nat.prime_of_mem_primeFactors hr, ?_, Nat.dvd_of_mem_primeFactors hr⟩
  exact isPiSubgroup_iff.1 ((isPiSubgroup_betaCore L₀).of_le hY) r hr

theorem exists_hall_position_of_mem_betaPrimes
    (h₁ : Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : Statements.FTS_proper_subgroup_p_length_one.{u})
    {G : Type u} [Group G] [Finite G] (hG : IsFBGAmbient G) {π : Set ℕ}
    {M₀ L₀ P H₀ : Subgroup G} (hM₀ : IsCoatom M₀) (hPM₀ : P ≤ M₀) (hP : P ≠ ⊥)
    (hBM₀ : betaCore M₀ ⊓ (centralizer (P : Set G) : Subgroup G) ≠ ⊥)
    (hBL₀ : betaCore L₀ ⊓ (centralizer (P : Set G) : Subgroup G) ≠ ⊥)
    (hπM₀ : betaPrimes ↥M₀ ⊆ π) (hπL₀ : betaPrimes ↥L₀ ⊆ π)
    (hsolv : Group.IsSolvable ↥(centralizer (P : Set G) : Subgroup G))
    (hH₀ : IsHallPiSubgroupOf π H₀ (centralizer (P : Set G)))
    {s : ℕ} (hs : s.Prime) (hsM₀ : s ∈ betaPrimes ↥M₀)
    (hcore : CFSG.FeitThompson.pCoreIn s H₀ ≠ ⊥) :
    ∃ H : Subgroup G, H ≤ (centralizer (P : Set G) ⊓ M₀ : Subgroup G) ∧
      ∃ s' r : ℕ, s' ∈ betaPrimes ↥M₀ ∧ r ∈ betaPrimes ↥L₀ ∧
        IsHallPiSubgroupOf π H (centralizer (P : Set G)) ∧
        betaCore M₀ ⊓ (centralizer (P : Set G) : Subgroup G) ≤ H ∧
        r ∣ Nat.card ↥H ∧
        CFSG.FeitThompson.pCoreIn s' H ≠ ⊥ ∧ ((CFSG.FeitThompson.pCoreIn s' H).subgroupOf H).Normal ∧
        CFSG.FeitThompson.pCoreIn s' H ≤ betaCore M₀ := by
  have hFact : Fact s.Prime := ⟨hs⟩
  obtain ⟨H, hH, hUH, hHcore⟩ :=
    exists_isHallPiSubgroupOf_ge_pCoreIn_ne_bot hsolv hH₀ inf_le_right
      (((isPiSubgroup_betaCore M₀).of_le inf_le_left).mono hπM₀) hcore
  obtain ⟨hHM₀, hXB⟩ :=
    FBG_beta_normal_prime_centralizer_position.{u} h₁ h₂ G hG M₀ hM₀ P hPM₀ hP hBM₀ H hH.1 hUH
      s hsM₀ hs (CFSG.FeitThompson.pCoreIn s H) (CFSG.FeitThompson.pCoreIn_le s H)
      (normal_subgroupOf_pCoreIn s H) hHcore
      (IsPGroup.iff_card.1 (isPGroup_pCoreIn hs H))
  obtain ⟨r, hr, hrβ, hrY⟩ := exists_mem_betaPrimes_dvd (L₀ := L₀) inf_le_left hBL₀
  exact ⟨H, le_inf hH.1 hHM₀, s, r, hsM₀, hrβ, hH, hUH,
    dvd_natCard_of_isHallPiSubgroupOf hH hr (hπL₀ hrβ)
      (hrY.trans (Subgroup.card_dvd_of_le inf_le_right)),
    hHcore, normal_subgroupOf_pCoreIn s H, hXB⟩

theorem FBG_two_beta_fixed_cores_hall_position
    (h₁ : Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : Statements.FTS_proper_subgroup_p_length_one.{u}) :
    Statements.FBG_two_beta_fixed_cores_hall_position.{u} := by
  intro G _ _ hG M L hM hL _ P hPML hP hBM hBL
  have hG' : IsFBGAmbient G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  set π : Set ℕ := betaPrimes ↥M ∪ betaPrimes ↥L with hπ
  set C : Subgroup G := centralizer (P : Set G) with hC
  have hsolv : Group.IsSolvable ↥C :=
    hG.isSolvable_of_ne_top C (centralizer_ne_top hG' hP)
  obtain ⟨H₀, hH₀, hUH₀⟩ :=
    exists_isHallPiSubgroupOf_ge_of_isPiSubgroup (π := π) (U := betaCore M ⊓ C) hsolv inf_le_right
      (((isPiSubgroup_betaCore M).of_le inf_le_left).mono Set.subset_union_left)
  have hH₀ne : H₀ ≠ ⊥ := fun hb => hBM (le_bot_iff.1 (hb ▸ hUH₀))
  obtain ⟨s, hs, hcore⟩ :=
    exists_prime_pCoreIn_ne_bot_of_isSolvable (isSolvable_of_le (K := C) hH₀.1) hH₀ne
  have hsπ : s ∈ π := by
    have hdvd : s ∣ Nat.card ↥H₀ :=
      (prime_dvd_natCard_of_isPGroup hs hcore (isPGroup_pCoreIn hs H₀)).trans
        (Subgroup.card_dvd_of_le (CFSG.FeitThompson.pCoreIn_le s H₀))
    exact isPiSubgroup_iff.1 hH₀.isPiSubgroup s
      (Nat.mem_primeFactors.2 ⟨hs, hdvd, Nat.card_pos.ne'⟩)
  rcases hsπ with hsM | hsL
  · obtain ⟨H, hHle, s', r, hs'β, hrβ, hHall, hUH, hrH, hXne, hXnorm, hXB⟩ :=
      exists_hall_position_of_mem_betaPrimes h₁ h₂ hG' hM (le_inf_iff.1 hPML).1 hP hBM hBL
        Set.subset_union_left Set.subset_union_right hsolv hH₀ hs hsM hcore
    exact ⟨M, L, Or.inl ⟨rfl, rfl⟩, H, hHle, s', r, hs'β, hrβ, hHall, hUH, hrH, hXne, hXnorm, hXB⟩
  · obtain ⟨H, hHle, s', r, hs'β, hrβ, hHall, hUH, hrH, hXne, hXnorm, hXB⟩ :=
      exists_hall_position_of_mem_betaPrimes h₁ h₂ hG' hL (le_inf_iff.1 hPML).2 hP hBL hBM
        Set.subset_union_right Set.subset_union_left hsolv hH₀ hs hsL hcore
    exact ⟨L, M, Or.inr ⟨rfl, rfl⟩, H, hHle, s', r, hs'β, hrβ, hHall, hUH, hrH, hXne, hXnorm, hXB⟩

end

end CFSG.FeitThompson.Proofs
