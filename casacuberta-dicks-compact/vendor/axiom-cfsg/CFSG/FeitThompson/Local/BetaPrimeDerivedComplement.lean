/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/BetaPrimeDerivedComplement.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.ConventionForPLengthAtMostOne
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
import CFSG.FeitThompson.Foundations.NormalHallIntersectionHall
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
import CFSG.FeitThompson.Local.AbelianPlaneCentralizerNoncentralOrbit
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FittingModuleHyperplaneDecomposition
import CFSG.FeitThompson.Local.FittingOfComplementaryPrimeCore
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.MixedFittingComplementCoreEquality
import CFSG.FeitThompson.Local.PElementNormalSubgroupPLength
import CFSG.FeitThompson.Local.PLengthOneNarrowSylowNormalComplement
import CFSG.FeitThompson.Local.PLengthOneNormalComplementElementSubgroup
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
import CFSG.FeitThompson.Local.PLengthOneSubgroupInheritance
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
import CFSG.FeitThompson.Local.PrimeCentralizerTransitiveHyperplanes
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.TwoQuadraticElementsPrimePowerAutomorphisms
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

variable {G : Type u} [Group G] {p : ℕ}

section Aux

variable [Finite G]

theorem normal_subgroupOf_prep06_pComplCoreIn (p : ℕ) (X : Subgroup G) :
    ((Prep06.pComplCoreIn p X).subgroupOf X).Normal := by
  rw [Prep06.pComplCoreIn_eq, Subgroup.subgroupOf,
    Subgroup.comap_map_eq_self_of_injective X.subtype_injective]
  exact pComplCore_normal p ↥X

theorem not_dvd_natCard_prep06_pComplCoreIn (hp : p.Prime) (X : Subgroup G) :
    ¬ p ∣ Nat.card (Prep06.pComplCoreIn p X) := by
  rw [Prep06.pComplCoreIn_eq, Subgroup.card_map_of_injective X.subtype_injective]
  exact not_dvd_natCard_pComplCore hp _

theorem relIndex_prep06_pComplCoreIn (p : ℕ) (X : Subgroup G) :
    (Prep06.pComplCoreIn p X).relIndex X = (pComplCore p ↥X).index := by
  rw [Prep06.pComplCoreIn_eq]; exact relIndex_map_subtype _

theorem le_prep06_pComplCoreIn {X N : Subgroup G} (hNX : N ≤ X)
    (hnorm : X ≤ normalizer (N : Set G)) (hpN : ¬ p ∣ Nat.card N) :
    N ≤ Prep06.pComplCoreIn p X := by
  rw [Prep06.pComplCoreIn_eq, ← CFSG.FeitThompson.pComplCoreIn_eq]
  exact le_pComplCoreIn hNX hnorm hpN

theorem relIndex_dvd_relIndex_of_normal {K S W : Subgroup G} (hSW : S ≤ W)
    (hK : (K.subgroupOf W).Normal) : K.relIndex S ∣ K.relIndex W := by
  have := hK
  have h := index_inf_subgroupOf_dvd_index (X := ↥W) (K.subgroupOf W) (S.subgroupOf W)
  rwa [index_inf_subgroupOf, Subgroup.relIndex_subgroupOf hSW] at h

end Aux

theorem normal_inf_subgroupOf_of_le {K S W : Subgroup G} (hKW : K ≤ W) (hSW : S ≤ W)
    (hK : (K.subgroupOf W).Normal) : ((K ⊓ S).subgroupOf S).Normal := by
  refine (Subgroup.normal_subgroupOf_iff_le_normalizer inf_le_right).2 fun g hg => ?_
  have hgK : g ∈ normalizer (K : Set G) :=
    ((Subgroup.normal_subgroupOf_iff_le_normalizer hKW).1 hK) (hSW hg)
  rw [Subgroup.mem_normalizer_iff] at hgK ⊢
  intro h
  rw [Subgroup.mem_inf, Subgroup.mem_inf, ← hgK h]
  refine and_congr Iff.rfl ⟨fun hh => S.mul_mem (S.mul_mem hg hh) (S.inv_mem hg), fun hh => ?_⟩
  have he : h = g⁻¹ * (g * h * g⁻¹) * g := by group
  rw [he]
  exact S.mul_mem (S.mul_mem (S.inv_mem hg) hh) hg

theorem exists_sylow_isPNarrow {X : Type*} [Group X] [Finite X] (hp : p.Prime)
    (h : p ∉ betaPrimes X) : ∃ P : Sylow p X, IsPNarrow p ↥(P : Subgroup X) := by
  have := Fact.mk hp
  by_cases hd : p ∣ Nat.card X
  · by_contra hc
    exact h (mem_betaPrimes_iff.2 ⟨Nat.mem_primeFactors.2 ⟨hp, hd, Nat.card_pos.ne'⟩,
      fun P hP => hc ⟨P, hP⟩⟩)
  · exact ⟨Classical.arbitrary _, isPNarrow_of_not_dvd_card hp fun hdd =>
      hd (hdd.trans (Subgroup.card_subgroup_dvd_card _))⟩

noncomputable def commutatorEquiv (M : Subgroup G) :
    ↥(_root_.commutator ↥M) ≃* ↥(⁅M, M⁆ : Subgroup G) :=
  ((_root_.commutator ↥M).equivMapOfInjective M.subtype M.subtype_injective).trans
    (MulEquiv.subgroupCongr (Subgroup.map_subtype_commutator M))

theorem exists_relIndex_derived_eq_pow [Finite G]
    (h₂ : Statements.FTS_proper_subgroup_p_length_one.{u})
    (hG : CFSG.FeitThompson.Prep08.IsMinimalSimpleOddOrder G)
    {M : Subgroup G} (hM : IsCoatom M) (hp : p.Prime) (hodd : Odd p)
    (hbeta : p ∉ betaPrimes ↥M) :
    ∃ n, (Prep06.pComplCoreIn p (⁅M, M⁆ : Subgroup G)).relIndex ⁅M, M⁆ = p ^ n := by
  have hMne : M ≠ ⊤ := hM.1
  have hsolv : Group.IsSolvable ↥M := hG.isSolvable_of_ne_top M hMne
  have hoddM : Odd (Nat.card ↥M) := hG.odd_natCard.of_dvd_nat (Subgroup.card_subgroup_dvd_card M)
  have hlen : HasPLengthLeOne p ↥M := by
    have := Fact.mk hp
    rw [hasPLengthLeOne_iff_not_dvd_index]
    have h := h₂ G hG p hp M hMne
    rwa [Subgroup.index_comap_of_surjective _ (QuotientGroup.mk'_surjective _)] at h
  obtain ⟨P, hP⟩ := exists_sylow_isPNarrow hp hbeta
  have hcompl := isNormalPComplement_pComplCore_commutator hp hodd hoddM P hP hlen
  have heq := (hcompl.map_mulEquiv (commutatorEquiv M)).eq_pComplCore hp
  obtain ⟨n, hn⟩ := (isNormalPComplement_iff.1 hcompl).2.2
  refine ⟨n, ?_⟩
  rw [relIndex_prep06_pComplCoreIn, ← heq, Subgroup.index_map_equiv, hn]

theorem exists_relIndex_sigmaCore_eq_pow [Finite G]
    (h₂ : Statements.FTS_proper_subgroup_p_length_one.{u})
    (hG : CFSG.FeitThompson.Prep08.IsMinimalSimpleOddOrder G)
    {M : Subgroup G} (hM : IsCoatom M) (hp : p.Prime) (hodd : Odd p)
    (hbeta : p ∉ betaPrimes ↥M) (hSM : sigmaCore M ≤ (⁅M, M⁆ : Subgroup G)) :
    ∃ k, (Prep06.pComplCoreIn p (sigmaCore M)).relIndex (sigmaCore M) = p ^ k := by
  obtain ⟨n, hn⟩ := exists_relIndex_derived_eq_pow h₂ hG hM hp hodd hbeta
  set K : Subgroup G := Prep06.pComplCoreIn p (⁅M, M⁆ : Subgroup G) with hK
  have hKnorm : (K.subgroupOf (⁅M, M⁆ : Subgroup G)).Normal :=
    normal_subgroupOf_prep06_pComplCoreIn _ _
  have hKle : K ≤ (⁅M, M⁆ : Subgroup G) := by
    rw [hK, Prep06.pComplCoreIn_eq]; exact Subgroup.map_subtype_le _
  have hInfNormal : ((K ⊓ sigmaCore M).subgroupOf (sigmaCore M)).Normal :=
    normal_inf_subgroupOf_of_le hKle hSM hKnorm
  have hle1 : K ⊓ sigmaCore M ≤ K := inf_le_left
  have hle2 : K ⊓ sigmaCore M ≤ sigmaCore M := inf_le_right
  have hInfCard : ¬ p ∣ Nat.card ↥(K ⊓ sigmaCore M) := fun hd =>
    not_dvd_natCard_prep06_pComplCoreIn hp (⁅M, M⁆ : Subgroup G)
      (hd.trans (Subgroup.card_dvd_of_le hle1))
  have hInfLe : K ⊓ sigmaCore M ≤ Prep06.pComplCoreIn p (sigmaCore M) :=
    le_prep06_pComplCoreIn hle2
      ((Subgroup.normal_subgroupOf_iff_le_normalizer hle2).1 hInfNormal) hInfCard
  have hdvd : (Prep06.pComplCoreIn p (sigmaCore M)).relIndex (sigmaCore M) ∣ p ^ n := by
    refine dvd_trans (Subgroup.relIndex_dvd_of_le_left (sigmaCore M) hInfLe) ?_
    rw [Subgroup.inf_relIndex_right, ← hn]
    exact relIndex_dvd_relIndex_of_normal hSM hKnorm
  obtain ⟨k, -, hk⟩ := (Nat.dvd_prime_pow hp).1 hdvd
  exact ⟨k, hk⟩

theorem FTS_beta_prime_derived_complement
    (h₁ : Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : Statements.FTS_proper_subgroup_p_length_one.{u}) :
    Statements.FTS_beta_prime_derived_complement.{u} := by
  intro G _ _ hG M hM p hp hodd hbeta
  have hMc : IsCoatom M := hM
  have hG8 : CFSG.FeitThompson.Prep08.IsMinimalSimpleOddOrder G :=
    ⟨hG.simple, hG.nonabelian, hG.odd, hG.solvable⟩
  have hG2 : CFSG.FeitThompson.IsOddOrderMinimalSimple G :=
    ⟨hG.odd, hG.simple, hG.nonabelian, hG.solvable⟩
  have hSM : sigmaCore M ≤ (⁅M, M⁆ : Subgroup G) := (h₁ G hG2 M hMc).2.2
  exact ⟨normal_subgroupOf_prep06_pComplCoreIn _ _,
    not_dvd_natCard_prep06_pComplCoreIn hp _,
    exists_relIndex_derived_eq_pow h₂ hG8 hMc hp hodd hbeta,
    normal_subgroupOf_prep06_pComplCoreIn _ _,
    not_dvd_natCard_prep06_pComplCoreIn hp _,
    exists_relIndex_sigmaCore_eq_pow h₂ hG8 hMc hp hodd hbeta hSM⟩

end

end CFSG.FeitThompson.Proofs
