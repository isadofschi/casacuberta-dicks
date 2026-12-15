/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/BetaOrDerivedLineCentralizerUnique.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.MaximumElementaryAbelianPrimeRank
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.UniqueMaximalOvergroup
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
import CFSG.FeitThompson.Local.AbelianAmbientNormalHallInertiaExponent
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
import CFSG.FeitThompson.Local.BetaPrimeDerivedComplement
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
import CFSG.FeitThompson.Local.CommonSylowNormalizerBetaFactor
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
import CFSG.FeitThompson.Local.ConjugationUniqueMaximalOvergroup
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FrattiniArgumentNormalSylow
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.InvariantHallPiSubgroupExtension
import CFSG.FeitThompson.Local.LowRankAmbientSylowDerivedCentral
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NonabelianPrimeSubgroupUniqueMaximum
import CFSG.FeitThompson.Local.NormalComplementSylowDerivedIntersection
import CFSG.FeitThompson.Local.NormalPlaneElementCentralizerIndex
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
import CFSG.FeitThompson.Local.PrimeExtensionMaximalInvariantSubgroup
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.RegularTauAlphaFixedPoints
import CFSG.FeitThompson.Local.SigmaConjugateIntersectionCyclic
import CFSG.FeitThompson.Local.SmallCentralizerLineMissesDerived
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.OddOrder.NontrivialPSubgroupProper
import CFSG.FeitThompson.OddOrder.PConfigCoprimeFrobeniusAction
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
import CFSG.FeitThompson.OddOrder.RankThreeUniquenessMaximalOvergroup
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.OddOrder.SigmaHallSubgroupNormalizer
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
import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import CFSG.FeitThompson.Statements.TypeIIIIVExclusionStatements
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
public import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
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
public import Mathlib.Data.Nat.GCD.BigOperators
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
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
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
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import Mathlib

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open CFSG.FeitThompson _root_.Subgroup Pointwise

universe u

variable {G : Type*} [Group G]

theorem map_subtype_commutator_eq_commutator (S : Subgroup G) :
    Subgroup.map S.subtype (_root_.commutator ↥S) = ⁅S, S⁆ := by
  have hmapS : Subgroup.map S.subtype (⊤ : Subgroup ↥S) = S :=
    le_antisymm (Subgroup.map_subtype_le _) fun x hx => ⟨⟨x, hx⟩, Subgroup.mem_top _, rfl⟩
  rw [_root_.commutator_def, Subgroup.map_commutator, hmapS]

theorem subgroupOf_le_of_le_map_subtype {S : Subgroup G} {C : Subgroup ↥S} {X : Subgroup G}
    (h : X ≤ Subgroup.map S.subtype C) : X.subgroupOf S ≤ C := by
  intro x hx
  obtain ⟨y, hyC, hy⟩ := h (mem_subgroupOf.1 hx)
  have hyx : y = x := Subtype.ext hy
  exact hyx ▸ hyC

theorem FTS_beta_or_derived_line_centralizer_unique
    (h₁ : Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₃ : Statements.FPL_global_sylow_normalizer_derived.{u})
    (h₄ : Statements.FTS_nonunique_line_centralizer_bounds.{u})
    (h₅ : Statements.FTS_plane_maximal_overgroups.{u})
    (h₆ : Statements.FTS_proper_subgroup_p_length_one.{u}) :
    Statements.FTS_beta_or_derived_line_centralizer_unique.{u} := by
  intro G _ _ hG M X hM p hp hXM hXcard hor
  have hMc : IsCoatom M := hM
  have hsimple : IsSimpleGroup G := hG.simple
  have := Fact.mk hp
  obtain ⟨hHallOf, hHallG, -⟩ :=
    h₁ G (by
      refine ⟨?_, ?_, ?_, ?_⟩ <;>
        first
          | exact hG.odd
          | exact hG.simple
          | exact hG.nonabelian
          | exact hG.solvable) M hMc
  have hXne : X ≠ ⊥ := by
    rintro rfl
    rw [Subgroup.card_bot] at hXcard
    exact hp.one_lt.ne hXcard
  have hXp : IsPGroup p ↥X := IsPGroup.of_card (n := 1) (by rw [hXcard, pow_one])
  have hpσ : p ∈ sigmaPrimes M := by
    rcases hor with hβ | hder
    · exact betaPrimes_subset_sigmaPrimes hG.nonabelian hG.odd hG.solvable hMc hβ
    · exact mem_sigmaPrimes_of_isPGroup_le_sigmaCore hp hXne hXp
        (hder.trans (Subgroup.commutator_le_self _))
  have hXS : X ≤ sigmaCore M := by
    have hXpi : IsPiSubgroup (sigmaPrimes M) (X.subgroupOf M) := by
      refine isPiSubgroup_iff.2 fun r hr => ?_
      rw [natCard_subgroupOf hXM, hXcard, hp.primeFactors, Finset.mem_singleton] at hr
      exact hr ▸ hpσ
    have h := Subgroup.map_mono (f := M.subtype) (hHallOf.2.le_of_isPiSubgroup hXpi)
    rwa [Subgroup.map_subgroupOf_eq_of_le hXM,
      Subgroup.map_subgroupOf_eq_of_le hHallOf.1] at h
  obtain ⟨P, hPS, hXP, hPcardS⟩ :
      ∃ P : Subgroup G, P ≤ sigmaCore M ∧ X ≤ P ∧
        Nat.card ↥P = p ^ (Nat.card ↥(sigmaCore M)).factorization p := by
    obtain ⟨Q, hQ⟩ := IsPGroup.exists_le_sylow (p := p)
      (P := X.subgroupOf (sigmaCore M))
      (IsPGroup.of_card (n := 1) (by rw [natCard_subgroupOf hXS, hXcard, pow_one]))
    refine ⟨Subgroup.map (sigmaCore M).subtype (Q : Subgroup ↥(sigmaCore M)),
      Subgroup.map_subtype_le _, ?_, ?_⟩
    · have h := Subgroup.map_mono (f := (sigmaCore M).subtype) hQ
      rwa [Subgroup.map_subgroupOf_eq_of_le hXS] at h
    · rw [Subgroup.card_map_of_injective (sigmaCore M).subtype_injective]
      exact Q.card_eq_multiplicity
  have hPM : P ≤ M := hPS.trans (sigmaCore_le M)
  have hfactG : (Nat.card ↥(sigmaCore M)).factorization p = (Nat.card G).factorization p :=
    factorization_natCard_eq_of_isHallPiSubgroup_mem hHallG hp hpσ
  have hfactM : (Nat.card ↥M).factorization p = (Nat.card ↥(sigmaCore M)).factorization p :=
    factorization_natCard_eq_of_isHallPiSubgroup_subgroupOf hp hHallOf.1 hHallOf.2 hpσ
  have hPcardG : Nat.card ↥P = p ^ (Nat.card G).factorization p := by
    rw [hPcardS, hfactG]
  have hPcardM : Nat.card ↥(P.subgroupOf M) = p ^ (Nat.card ↥M).factorization p := by
    rw [natCard_subgroupOf hPM, hPcardS, hfactM]
  have hPp : IsPGroup p ↥P := IsPGroup.of_card hPcardG
  have hPne : P ≠ ⊥ := fun h => hXne (le_bot_iff.1 (h ▸ hXP))
  have hPlt : P < ⊤ := lt_top_of_isPGroup hG.nonabelian hp hPne hPp
  have hpodd : Odd p := by
    refine hG.odd.of_dvd_nat ?_
    rw [← hXcard]
    exact (Subgroup.card_dvd_of_le le_top).trans (by simp)
  have hCne : centralizer (X : Set G) ≠ ⊤ := by
    intro hC
    have hcen : Subgroup.center G = ⊥ := by
      rcases hsimple.eq_bot_or_eq_top_of_normal (Subgroup.center G) with h1 | h1
      · exact h1
      · refine absurd (IsMulCommutative.of_comm fun a b => ?_) hG.nonabelian
        have ha : a ∈ Subgroup.center G := by rw [h1]; exact Subgroup.mem_top a
        exact ((Subgroup.mem_center_iff.1 ha) b).symm
    have hXcen : X ≤ Subgroup.center G := by
      intro x hx
      rw [Subgroup.mem_center_iff]
      intro g
      have hg : g ∈ centralizer (X : Set G) := by rw [hC]; exact Subgroup.mem_top g
      exact ((Subgroup.mem_centralizer_iff.1 hg) x hx).symm
    exact hXne (le_bot_iff.1 (hcen ▸ hXcen))
  have hboth : IsUniqueMaximalOvergroup P M ∧
      IsUniqueMaximalOvergroup (centralizer (X : Set G)) M := by
    by_cases hrank : 3 ≤ elementaryAbelianPRank p ↥(P ⊓ centralizer (X : Set G))
    ·
      have hne : (P ⊓ centralizer (X : Set G)) ≠ ⊤ := by
        intro h
        have hle : (⊤ : Subgroup G) ≤ P :=
          h ▸ (inf_le_left : P ⊓ centralizer (X : Set G) ≤ P)
        exact hPlt.ne (top_le_iff.1 hle)
      obtain ⟨N, hN⟩ := exists_isUniqueMaximalOvergroup_of_three_le_maxElementaryAbelianPRank
        hG.nonabelian hG.odd hG.solvable hne
        (le_trans hrank (elementaryAbelianPRank_le_maxElementaryAbelianPRank hp))
      have hNM : M = N := hN.eq_of_isCoatom hMc (inf_le_left.trans hPM)
      have hN' : IsUniqueMaximalOvergroup (P ⊓ centralizer (X : Set G)) M := by
        rw [hNM]; exact hN
      exact ⟨hN'.mono inf_le_left hPlt.ne, hN'.mono inf_le_right hCne⟩
    ·
      have hle2 : elementaryAbelianPRank p ↥(P ⊓ centralizer (X : Set G)) ≤ 2 := by omega
      have hXPcard : Nat.card ↥(X.subgroupOf P) = p := by
        rw [natCard_subgroupOf hXP, hXcard]
      have hCrank :
          elementaryAbelianPRank p
            ↥(centralizer ((X.subgroupOf P : Subgroup ↥P) : Set ↥P)) ≤ 2 := by
        rw [centralizer_subgroupOf hXP,
          elementaryAbelianPRank_subgroupOf hp.one_lt (inf_le_left : _ ≤ P)]
        exact hle2
      have hnarrow : IsPNarrow p ↥P := by
        by_cases hr : elementaryAbelianPRank p ↥P ≤ 2
        · exact isPNarrow_of_elementaryAbelianPRank_le_two hr
        · have hr3 : 3 ≤ elementaryAbelianPRank p ↥P := by omega
          obtain ⟨a, hPa⟩ := hPp.exists_card_eq
          have ha : 1 ≤ a := by
            rcases Nat.eq_zero_or_pos a with rfl | hpos
            · exfalso
              have : Subsingleton ↥P := (Nat.card_eq_one_iff_unique.1 (by simpa using hPa)).1
              rw [elementaryAbelianPRank_eq_zero_of_subsingleton hp.one_lt] at hr3
              omega
            · exact hpos
          obtain ⟨Z, hZ, hZc⟩ := exists_le_center_natCard_eq hp hPa ha
          have hmax := maximal_isElementaryAbelian_sup hp hr3 hCrank hXPcard hZ hZc
          have hcard :=
            natCard_sup_eq_sq_of_elementaryAbelianPRank_centralizer_le hp hr3 hCrank hXPcard hZ hZc
          have hEA : ∀ {A : Subgroup ↥P},
              IsElementaryAbelian p A ↔ IsElementaryAbelianSubgroup p A :=
            isElementaryAbelian_iff.trans isElementaryAbelianSubgroup_iff.symm
          refine isPNarrow_of_maximal_card_eq
            ⟨hEA.1 hmax.prop, fun B hB hle => hmax.le_of_ge (hEA.2 hB) hle⟩ hcard
      have hpβM : p ∉ betaPrimes ↥M := by
        intro hβ
        refine not_isPNarrow_of_mem_betaPrimes hβ (Sylow.ofCard (P.subgroupOf M) hPcardM) ?_
        rw [Sylow.coe_ofCard]
        exact (isPNarrow_congr hp.one_lt (Subgroup.subgroupOfEquivOfLe hPM)).2 hnarrow
      have hXder : X ≤ ⁅sigmaCore M, sigmaCore M⁆ := hor.resolve_left hpβM
      obtain ⟨-, -, -, hKnorm, hKcard, k, hKidx⟩ :=
        FTS_beta_prime_derived_complement h₁ h₆ G hG M hM p hp hpodd hpβM
      have hKle : _root_.CFSG.FeitThompson.Prep06.pComplCoreIn p (sigmaCore M) ≤ sigmaCore M :=
        Subgroup.map_subtype_le _
      let := hKnorm
      have hKcard' :
          ¬ p ∣ Nat.card ↥((_root_.CFSG.FeitThompson.Prep06.pComplCoreIn p
            (sigmaCore M)).subgroupOf (sigmaCore M)) := by
        rw [natCard_subgroupOf hKle]; exact hKcard
      have hKidx' :
          ((_root_.CFSG.FeitThompson.Prep06.pComplCoreIn p
            (sigmaCore M)).subgroupOf (sigmaCore M)).index = p ^ k := by
        rw [index_subgroupOf]; exact hKidx
      have hXPder : X ≤ ⁅P, P⁆ := by
        have hQcard : Nat.card ↥(P.subgroupOf (sigmaCore M))
            = p ^ (Nat.card ↥(sigmaCore M)).factorization p := by
          rw [natCard_subgroupOf hPS, hPcardS]
        have hinf := sylow_inf_commutator_eq_commutator hp hKcard' hKidx'
          (Sylow.ofCard (P.subgroupOf (sigmaCore M)) hQcard)
        rw [Sylow.coe_ofCard] at hinf
        have hXcomm : X.subgroupOf (sigmaCore M) ≤ _root_.commutator ↥(sigmaCore M) :=
          subgroupOf_le_of_le_map_subtype
            (by rw [map_subtype_commutator_eq_commutator]; exact hXder)
        have h1 : X.subgroupOf (sigmaCore M) ≤
            ⁅P.subgroupOf (sigmaCore M), P.subgroupOf (sigmaCore M)⁆ := by
          rw [← hinf]
          exact le_inf (Subgroup.subgroupOf_mono (sigmaCore M) hXP) hXcomm
        have h2 := Subgroup.map_mono (f := (sigmaCore M).subtype) h1
        rwa [Subgroup.map_subgroupOf_eq_of_le hXS, Subgroup.map_commutator,
          Subgroup.map_subgroupOf_eq_of_le hPS] at h2
      have hrP2 : elementaryAbelianPRank p ↥P ≤ 2 := by
        by_contra hrP
        have hr3 : 3 ≤ elementaryAbelianPRank p ↥P := by omega
        have hbot := inf_commutator_eq_bot_of_elementaryAbelianPRank_centralizer_le
          (P := ↥P) (X := X.subgroupOf P) hp hpodd hPp hr3 hXPcard hCrank
        have h1 : X.subgroupOf P ≤ _root_.commutator ↥P :=
          subgroupOf_le_of_le_map_subtype
            (by rw [map_subtype_commutator_eq_commutator]; exact hXPder)
        have h2 : X.subgroupOf P = ⊥ := le_bot_iff.1 (hbot ▸ le_inf le_rfl h1)
        have h3 := Subgroup.map_subgroupOf_eq_of_le hXP
        rw [h2] at h3
        exact hXne (by simpa using h3.symm)
      have hcentral := FTS_low_rank_ambient_sylow_derived_central h₆ G
        (by
          refine ⟨?_, ?_, ?_, ?_⟩ <;>
            first
              | exact hG.odd
              | exact hG.simple
              | exact hG.nonabelian
              | exact hG.solvable) p hp hpodd (Sylow.ofCard P hPcardG)
        (by rw [Sylow.coe_ofCard]; exact hrP2)
      rw [Sylow.coe_ofCard] at hcentral
      have hXcP : X ≤ centralizer (P : Set G) := (hXPder.trans hcentral).trans inf_le_right
      have hPcX : P ≤ centralizer (X : Set G) := by
        intro g hg
        rw [Subgroup.mem_centralizer_iff]
        intro x hx
        exact ((Subgroup.mem_centralizer_iff.1 (hXcP hx)) g hg).symm
      have hPna : ¬ IsMulCommutative ↥P := by
        intro hcomm
        have hle : P ≤ centralizer (P : Set G) := by
          intro g hg
          rw [Subgroup.mem_centralizer_iff]
          intro m hm
          have h := hcomm.is_comm.comm (⟨m, hm⟩ : ↥P) (⟨g, hg⟩ : ↥P)
          simpa using congrArg Subtype.val h
        have hbot : (⁅P, P⁆ : Subgroup G) = ⊥ :=
          Subgroup.commutator_eq_bot_iff_le_centralizer.2 hle
        exact hXne (le_bot_iff.1 (hbot ▸ hXPder))
      obtain ⟨a, hPa⟩ := hPp.exists_card_eq
      have ha : 1 ≤ a := by
        rcases Nat.eq_zero_or_pos a with rfl | hpos
        · exact absurd (Subgroup.card_eq_one.1 (by simpa using hPa)) hPne
        · exact hpos
      obtain ⟨M', -, huniq⟩ :=
        FNI_nonabelian_prime_subgroup_unique_maximum h₁ h₂ h₃ h₄ h₅ h₆ G
          (by
            refine ⟨?_, ?_, ?_, ?_⟩ <;>
              first
                | exact hG.odd
                | exact hG.simple
                | exact hG.nonabelian
                | exact hG.solvable) p a P hp ha hPa hPna
      have hPuniq : IsUniqueMaximalOvergroup P M := by
        refine ⟨hMc, hPM, fun N hN hPN => ?_⟩
        exact (huniq N ⟨hN, hPN⟩).trans (huniq M ⟨hMc, hPM⟩).symm
      exact ⟨hPuniq, hPuniq.mono hPcX hCne⟩
  obtain ⟨hPuniq, hCuniq⟩ := hboth
  refine ⟨hCuniq, fun P' hP' => ?_⟩
  obtain ⟨e, heS, hePP'⟩ :=
    exists_mem_map_conj_eq_of_le (E := sigmaCore M) hPS hP'.1 hPcardS hP'.2
  have heM : e ∈ M := sigmaCore_le M heS
  have hMfix : MulAut.conj e • M = M :=
    conj_smul_eq_self_iff_mem_normalizer.2 (Subgroup.le_normalizer heM)
  have hconj := hPuniq.smul e
  rwa [hMfix, conj_smul_eq_map_conj, hePP'] at hconj

end

end CFSG.FeitThompson.Proofs
