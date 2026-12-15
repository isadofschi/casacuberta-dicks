/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/KappaFixedSubgroupDerivedAndHall.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.DadeData
import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.KappaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheLocalFrobeniusTypePredicate
import CFSG.FeitThompson.Foundations.CoprimeAutomorphismFaithfulFitting
import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CentralProductPlaneCentralizer
import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
import CFSG.FeitThompson.Local.CommonFixedOddActionFittingBound
import CFSG.FeitThompson.Local.CommonPrimeFixedNormalSylow
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
import CFSG.FeitThompson.Local.ExceptionalPrimeFixedConfiguration
import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
import CFSG.FeitThompson.Local.HallCoreInSigmaCore
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.InvariantHallSubgroupsConjugate
import CFSG.FeitThompson.Local.KappaDerivedComplement
import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NormalComplementDerivedIntersection
import CFSG.FeitThompson.Local.PLengthOneNormalSeries
import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
import CFSG.FeitThompson.Local.PrimeFreeFactorizationFixedSubgroupTransport
import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SigmaCoreComplementFixedInDerived
import CFSG.FeitThompson.Local.SigmaCoreNormalHallDerived
import CFSG.FeitThompson.Local.SolvableDerivedKernelCommutators
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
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
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.ENatToNat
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
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import Mathlib.Tactic.Monotonicity.Lemmas

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

open _root_.Subgroup

variable {G : Type*} [Group G]

theorem eq_and_eq_of_mul_eq_mul_of_inf_eq_bot {S U : Subgroup G} (hSU : S ⊓ U = ⊥)
    {s s' u u' : G} (hs : s ∈ S) (hs' : s' ∈ S) (hu : u ∈ U) (hu' : u' ∈ U)
    (h : s * u = s' * u') : s = s' ∧ u = u' := by
  have h2 : s'⁻¹ * s = u' * u⁻¹ := by
    have h3 : s' * (u' * u⁻¹) = s := by
      have h4 : s' * u' * u⁻¹ = s := by rw [← h]; group
      rw [← h4]; group
    rw [← h3]; group
  have ht : s'⁻¹ * s ∈ S ⊓ U :=
    ⟨S.mul_mem (S.inv_mem hs') hs, h2 ▸ U.mul_mem hu' (U.inv_mem hu)⟩
  rw [hSU, mem_bot] at ht
  have hss : s = s' := (inv_mul_eq_one.1 ht).symm
  refine ⟨hss, ?_⟩
  rw [hss] at h
  exact mul_left_cancel h

theorem inf_centralizer_singleton_sup_eq {S U : Subgroup G} {k : G} (hSU : S ⊓ U = ⊥)
    (hkS : k ∈ normalizer (S : Set G)) (hkU : k ∈ normalizer (U : Set G))
    (hUS : U ≤ normalizer (S : Set G)) (hfree : U ⊓ centralizer ({k} : Set G) = ⊥) :
    (S ⊔ U) ⊓ centralizer ({k} : Set G) = S ⊓ centralizer ({k} : Set G) := by
  refine le_antisymm ?_ (inf_le_inf_right _ le_sup_left)
  rintro x ⟨hxSU, hxc⟩
  have hcoe : x ∈ ((S ⊔ U : Subgroup G) : Set G) := hxSU
  rw [Subgroup.coe_mul_of_right_le_normalizer_left S U hUS] at hcoe
  obtain ⟨s, hs, u, hu, rfl⟩ := hcoe
  have hs0 : s ∈ S := hs
  have hu0 : u ∈ U := hu
  have hcomm : s * u * k = k * (s * u) := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.1 hxc
  have hs' : k * s * k⁻¹ ∈ S := (Subgroup.mem_normalizer_iff.1 hkS s).1 hs0
  have hu' : k * u * k⁻¹ ∈ U := (Subgroup.mem_normalizer_iff.1 hkU u).1 hu0
  have hprod : s * u = (k * s * k⁻¹) * (k * u * k⁻¹) := by
    have hrw : (k * s * k⁻¹) * (k * u * k⁻¹) = k * (s * u) * k⁻¹ := by group
    rw [hrw, ← hcomm]
    group
  obtain ⟨-, hueq⟩ := eq_and_eq_of_mul_eq_mul_of_inf_eq_bot hSU hs0 hs' hu0 hu' hprod
  have hu1 : u = 1 := by
    have hmem : u ∈ U ⊓ centralizer ({k} : Set G) := by
      refine ⟨hu0, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.2 ?_⟩
      have h1 : k * u * k⁻¹ = u := hueq.symm
      calc u * k = (k * u * k⁻¹) * k := by rw [h1]
        _ = k * u := by group
    rw [hfree, mem_bot] at hmem
    exact hmem
  have hxeq : s * u = s := by rw [hu1, mul_one]
  exact ⟨by change s * u ∈ S; rw [hxeq]; exact hs0, hxc⟩

theorem isHallPiOf_of_isHallPiSubgroup_subgroupOf [Finite G] {π : Set ℕ} {K M : Subgroup G}
    (hKM : K ≤ M) (h : IsHallPiSubgroup π (K.subgroupOf M)) :
    CFSG.FeitThompson.Prep03.IsHallPiOf π K M := by
  refine ⟨hKM, fun r hr => ?_, fun r hr => h.notMem_of_mem_primeFactors_index r hr⟩
  refine isPiSubgroup_iff.1 h.isPiSubgroup r ?_
  rwa [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hKM).toEquiv]

theorem isSemidirect_of_isInternalSemidirectProduct {X Y W : Subgroup G}
    (h : FreeCore.IsInternalSemidirectProduct X Y W) :
    CFSG.FeitThompson.Prep03.IsSemidirect X Y W :=
  ⟨h.left_le, h.right_le, h.le_normalizer, h.sup_eq, h.inf_eq_bot⟩

theorem inf_centralizer_commutator_le_commutator_commutator [Finite G] {M K : Subgroup G}
    (hMsolv : Group.IsSolvable ↥M) (hKM : K ≤ M)
    (hsup : (⁅M, M⁆ : Subgroup G) ⊔ K = M) (hinf : (⁅M, M⁆ : Subgroup G) ⊓ K = ⊥)
    (hcop : (Nat.card ↥K).Coprime (Nat.card ↥(⁅M, M⁆ : Subgroup G))) :
    (⁅M, M⁆ : Subgroup G) ⊓ centralizer (K : Set G)
      ≤ ⁅(⁅M, M⁆ : Subgroup G), (⁅M, M⁆ : Subgroup G)⁆ := by
  have hM'M : (⁅M, M⁆ : Subgroup G) ≤ M := by
    rw [← map_subtype_commutator M]; exact Subgroup.map_subtype_le _
  have hM''M : ⁅(⁅M, M⁆ : Subgroup G), (⁅M, M⁆ : Subgroup G)⁆ ≤ M :=
    le_trans (Subgroup.commutator_le_self _) hM'M
  have hHeq : _root_.commutator ↥M = (⁅M, M⁆ : Subgroup G).subgroupOf M :=
    commutator_eq_subgroupOf_commutator M
  have hcardK : Nat.card ↥(K.subgroupOf M) = Nat.card ↥K :=
    Nat.card_congr (Subgroup.subgroupOfEquivOfLe hKM).toEquiv
  have hcardH : Nat.card ↥((⁅M, M⁆ : Subgroup G).subgroupOf M)
      = Nat.card ↥(⁅M, M⁆ : Subgroup G) :=
    Nat.card_congr (Subgroup.subgroupOfEquivOfLe hM'M).toEquiv
  have hsup' : (⁅M, M⁆ : Subgroup G).subgroupOf M ⊔ K.subgroupOf M = ⊤ :=
    CFSG.FeitThompson.Proofs.sup_subgroupOf_eq_top_of_sup_eq hM'M hKM hsup
  have hinf' : (⁅M, M⁆ : Subgroup G).subgroupOf M ⊓ K.subgroupOf M = ⊥ := by
    rw [Subgroup.subgroupOf, Subgroup.subgroupOf, ← Subgroup.comap_inf, hinf]
    simp
  have hnormal : ((⁅M, M⁆ : Subgroup G).subgroupOf M).Normal := hHeq ▸ inferInstance
  have hsolvH : Group.IsSolvable ↥((⁅M, M⁆ : Subgroup G).subgroupOf M) := by
    have := hMsolv; infer_instance
  have hHK : (⁅M, M⁆ : Subgroup G).subgroupOf M
      = ⁅(⁅M, M⁆ : Subgroup G).subgroupOf M, K.subgroupOf M⁆ :=
    eq_commutator_of_isSolvable_of_le_commutator _ _ hsup' hinf' (by rw [hHeq])
  have key := CFSG.FeitThompson.Proofs.inf_centralizer_le_commutator_self_of_eq_commutator
    (H := (⁅M, M⁆ : Subgroup G).subgroupOf M) (K := K.subgroupOf M)
    (by rw [hcardK, hcardH]; exact hcop) hHK
  have hmap := Subgroup.map_mono (f := M.subtype) key
  rwa [← subgroupOf_inf_centralizer hKM, Subgroup.map_subgroupOf_eq_of_le
    (le_trans inf_le_left hM'M), commutator_subgroupOf hM'M hM'M,
    Subgroup.map_subgroupOf_eq_of_le hM''M] at hmap

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

open _root_.Subgroup CFSG.FeitThompson
open CFSG.FeitThompson
open CFSG.FeitThompson.Prep03

universe u

theorem FBG_kappa_fixed_subgroup_derived_and_hall
    (h₁ : Statements.FBG_nonnilpotent_sigma_core_hall_structure.{u})
    (h₂ : Statements.FNI_kappa_local_pair.{u})
    (h₃ : Statements.FNI_kappa_semiprime_complement_existence.{u})
    (h₄ : Statements.FNI_kappa_trivial_residual_prime_fixed_core.{u}) :
    Statements.FBG_kappa_fixed_subgroup_derived_and_hall.{u} := by
  intro G _ _ hG M K hM hKbot hKM hKhall
  have : Fintype G := Fintype.ofFinite G
  have hsimple := hG.isSimpleGroup
  have hamb : IsAmbient G :=
    ⟨hG.odd_natCard, hsimple, hG.not_isMulCommutative, hG.isSolvable⟩
  have hMsolv : Group.IsSolvable ↥M := hG.isSolvable M hM.1
  have hHall : IsHallPiOf (kappaPrimes M) K M :=
    isHallPiOf_of_isHallPiSubgroup_subgroupOf hKM hKhall
  have hκ : (kappaPrimes M).Nonempty := by
    obtain ⟨p, hp, hpd⟩ := Nat.exists_prime_and_dvd (n := Nat.card ↥K)
      (fun h => hKbot (Subgroup.card_eq_one.1 h))
    exact ⟨p, hHall.2.1 p (Nat.mem_primeFactors.2 ⟨hp, hpd, Nat.card_pos.ne'⟩)⟩
  set A : Subgroup G := centralizerWithin (sigmaCore M) K with hAdef
  have hsetup : IsKappaSetup G M K A (K ⊔ A) :=
    { ambient := hamb, isCoatom := hM, kappa_nonempty := hκ, isHall_K := hHall,
      A_eq := rfl, Z_eq := rfl }
  obtain ⟨-, U, E₁, hUab, hUhall, hdec, hdecE, -, -, -, -, hXcent, hAne, hfree⟩ :=
    h₃ G hamb M K hM hκ hHall
  obtain ⟨Mstar, -, -, -, -, -, -, hdirect, hZcyc, -⟩ := h₂ G M K A _ hsetup
  have hAcyc : IsCyclic ↥A := Subgroup.isCyclic_of_le hdirect.2.1
  obtain ⟨hmain, -, hM'eq⟩ := FNI_kappa_derived_complement h₂ h₃ G M K A _ hsetup
  have hSM : sigmaCore M ≤ M := sigmaCore_le M
  have hAM : A ≤ M := le_trans inf_le_left hSM
  have hSle : sigmaCore M ≤ (⁅M, M⁆ : Subgroup G) :=
    sigmaCore_le_commutator hG.not_isMulCommutative hG.odd_natCard hG.isSolvable hM
  have hcentS : ∀ k ∈ K, k ≠ 1 → sigmaCore M ⊓ centralizer ({k} : Set G) = A := by
    intro k hk hk1
    have hz := hXcent (zpowers k) (Subgroup.zpowers_le_of_mem hk)
      (fun h => hk1 (Subgroup.zpowers_eq_bot.1 h))
    rw [show cent (sigmaCore M) ((zpowers k : Subgroup G) : Set G)
        = sigmaCore M ⊓ centralizer ((zpowers k : Subgroup G) : Set G) from rfl,
      centralizer_coe_zpowers] at hz
    exact hz
  have hM'U : (⁅M, M⁆ : Subgroup G) = sigmaCore M ⊔ U := hM'eq U hdec hdecE
  have hSU : sigmaCore M ⊓ U = ⊥ :=
    le_bot_iff.1 (le_trans (inf_le_inf_left _ (le_sup_left : U ≤ U ⊔ K)) hdec.2.2.2.2.le)
  have hUnS : U ≤ normalizer ((sigmaCore M : Subgroup G) : Set G) :=
    le_trans (le_trans (le_sup_left : U ≤ U ⊔ K) hdec.2.1) hdec.2.2.1
  have hcentM' : ∀ k ∈ K, k ≠ 1 → centralizerWithinElem (⁅M, M⁆ : Subgroup G) k = A := by
    intro k hk hk1
    have hkS : k ∈ normalizer ((sigmaCore M : Subgroup G) : Set G) := hdec.2.2.1 (hKM hk)
    have hkU : k ∈ normalizer ((U : Subgroup G) : Set G) :=
      hdecE.2.2.1 (Subgroup.mem_sup_right hk)
    have hfk : U ⊓ centralizer ({k} : Set G) = ⊥ := hfree k hk hk1
    change (⁅M, M⁆ : Subgroup G) ⊓ centralizer ({k} : Set G) = A
    rw [hM'U, inf_centralizer_singleton_sup_eq hSU hkS hkU hUnS hfk]
    exact hcentS k hk hk1
  have hM'card : Nat.card ↥(⁅M, M⁆ : Subgroup G) = K.relIndex M :=
    natCard_commutator_eq_relIndex hKM hmain
  have hcop : (Nat.card ↥K).Coprime (Nat.card ↥(⁅M, M⁆ : Subgroup G)) := by
    by_contra hc
    obtain ⟨p, hp, hpK, hpM'⟩ := Nat.Prime.not_coprime_iff_dvd.1 hc
    refine hHall.2.2 p (Nat.mem_primeFactors.2 ⟨hp, hM'card ▸ hpM', ?_⟩)
      (hHall.2.1 p (Nat.mem_primeFactors.2 ⟨hp, hpK, Nat.card_pos.ne'⟩))
    rw [← hM'card]
    exact Nat.card_pos.ne'
  have hAM'' : A ≤ ⁅(⁅M, M⁆ : Subgroup G), (⁅M, M⁆ : Subgroup G)⁆ :=
    le_trans (inf_le_inf_right _ hSle)
      (inf_centralizer_commutator_le_commutator_commutator hMsolv hKM
        hmain.2.2.2.1 hmain.2.2.2.2 hcop)
  have hAH : A ≤ CFSG.FeitThompson.hallCoreIn M := by
    by_cases hnil : Group.IsNilpotent ↥(sigmaCore M)
    ·
      rw [(hallCoreIn_eq_sigmaCore_iff_isNilpotent hG.not_isMulCommutative hG.odd_natCard
        hG.isSolvable hM).2 hnil]
      exact inf_le_left
    ·
      obtain ⟨-, hstruct, -⟩ := h₁ G hG M hM hnil
      obtain ⟨hsd, -, -⟩ := hstruct K hKM hKhall
      obtain ⟨-, -, hAprime, -⟩ :=
        h₄ G M K A _ hsetup (isSemidirect_of_isInternalSemidirectProduct hsd)
      have hHallS : IsHallPiSubgroup (sigmaPrimes M) ((sigmaCore M).subgroupOf M) :=
        IsHallSubgroup.isHallPiSubgroup
          (isHallSubgroup_subgroupOf_sigmaCore hG.not_isMulCommutative hG.odd_natCard
            hG.isSolvable hM)
      have hcpfs := isCommonPrimeFixedSetup_subgroupOf hG.odd_natCard hMsolv hKbot hsd hnil
        hAprime (Z := A) rfl rfl hcentS hHallS hSle
      have hle := hcpfs.Z_le_pCoreIn.trans hcpfs.pCoreIn_le_hallCore
      have hmapped := Subgroup.map_mono (f := M.subtype) hle
      rwa [Subgroup.map_subgroupOf_eq_of_le hAM, ← CFSG.FeitThompson.hallCoreIn_eq] at hmapped
  exact ⟨hAne, hAcyc, le_inf hAH hAM'', hcentM'⟩

end CFSG.FeitThompson.Proofs

end
