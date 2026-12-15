/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/OutsideSigmaDerivedCentralizerCyclic.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawFittingSubgroupConstruction
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
import CFSG.FeitThompson.Foundations.FittingContainsCentralizerSolvable
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
import CFSG.FeitThompson.Local.AbelianSylowNormalPrimeCentralizerFitting
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CentralProductPlaneCentralizer
public import CFSG.FeitThompson.Local.CharacteristicCriticalSubgroup
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
import CFSG.FeitThompson.Local.CriticalSubgroupFixedLine
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FittingOverlapPrimeCoreNoncyclic
public import CFSG.FeitThompson.Local.FittingSplitsNormalHall
import CFSG.FeitThompson.Local.FrattiniArgumentNormalSylow
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.InvariantRankTwoFactorsFixedFreeCycle
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
public import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
import CFSG.FeitThompson.Local.NonconjugateDerivedPrimeIntersectionCentral
import CFSG.FeitThompson.Local.OutsideSigmaCoreCentralizerRankOne
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerComplementNoncentral
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.Local.ZGroupSubgroupQuotient
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
import CFSG.FeitThompson.Representations.DadeSignalizersCanonicalNormalHall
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
import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
import CFSG.FeitThompson.Statements.SignalizerTypeStatements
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

open CFSG.FeitThompson CFSG.FeitThompson _root_.Subgroup

universe u

variable {G : Type u} [Group G] [Finite G]

omit [Finite G] in
theorem subgroupOf_map_subtype_self {M : Subgroup G} (N : Subgroup ↥M) :
    (N.map M.subtype).subgroupOf M = N :=
  Subgroup.comap_map_eq_self_of_injective M.subtype_injective _

omit [Finite G] in
theorem subgroupOf_le_centralizer_subgroupOf {A B M : Subgroup G}
    (h : A ≤ centralizer (B : Set G)) :
    A.subgroupOf M ≤ centralizer ((B.subgroupOf M : Subgroup ↥M) : Set ↥M) := by
  intro x hx
  rw [Subgroup.mem_centralizer_iff]
  intro g hg
  exact Subtype.ext ((Subgroup.mem_centralizer_iff.1 (h hx)) (g : G) hg)

omit [Finite G] in
theorem le_centralizer_sup {A B C : Subgroup G} (hA : C ≤ centralizer (A : Set G))
    (hB : C ≤ centralizer (B : Set G)) : C ≤ centralizer ((A ⊔ B : Subgroup G) : Set G) := by
  rw [← le_centralizer_iff]
  exact sup_le (le_centralizer_iff.1 hA) (le_centralizer_iff.1 hB)

theorem index_subgroupOf_fittingPiPart_compl (π : Set ℕ) (X : Type*) [Group X] [Finite X] :
    ((fittingPiPart πᶜ X).subgroupOf (fittingRaw X)).index = Nat.card ↥(fittingPiPart π X) := by
  have hdp : IsInternalDirectProduct (fittingRaw X) (fittingPiPart π X) (fittingPiPart πᶜ X) :=
    isInternalDirectProduct_of_sup_eq (fittingPiPart_sup_compl π X)
      (fittingPiPart_inf_compl π X) (commutator_fittingPiPart_compl π X)
  have h2 : Nat.card ↥((fittingPiPart πᶜ X).subgroupOf (fittingRaw X)) *
      ((fittingPiPart πᶜ X).subgroupOf (fittingRaw X)).index = Nat.card ↥(fittingRaw X) :=
    Subgroup.card_mul_index _
  rw [natCard_subgroupOf_of_le fittingPiPart_le_fittingRaw, hdp.card_eq_mul, mul_comm] at h2
  exact Nat.eq_of_mul_eq_mul_right Nat.card_pos h2

theorem le_fittingPiPart_of_le_fittingRaw {X : Type*} [Group X] [Finite X] {π : Set ℕ}
    {K : Subgroup X} (hKF : K ≤ fittingRaw X) (hK : IsPiSubgroup π K) :
    K ≤ fittingPiPart π X := by
  have hchar := characteristic_subgroupOf_fittingPiPart π X
  have hidx : ((fittingPiPart π X).subgroupOf (fittingRaw X)).index
      = Nat.card ↥(fittingPiPart πᶜ X) := by
    have h := index_subgroupOf_fittingPiPart_compl πᶜ X
    rwa [compl_compl] at h
  have hcop : (Nat.card ↥K).Coprime ((fittingPiPart π X).subgroupOf (fittingRaw X)).index := by
    rw [hidx]
    exact (isPiSubgroup_iff_isPiNumber.1 hK).coprime_of_compl
      (isPiSubgroup_iff_isPiNumber.1 (isPiSubgroup_fittingPiPart πᶜ X))
      Nat.card_pos.ne' Nat.card_pos.ne'
  have h1 : K.subgroupOf (fittingRaw X) ≤ (fittingPiPart π X).subgroupOf (fittingRaw X) :=
    le_of_coprime_natCard_index (by rwa [natCard_subgroupOf_of_le hKF])
  have h2 := Subgroup.map_mono (f := (fittingRaw X).subtype) h1
  rwa [Subgroup.map_subgroupOf_eq_of_le hKF,
    Subgroup.map_subgroupOf_eq_of_le fittingPiPart_le_fittingRaw] at h2

theorem isCyclic_of_isNilpotent_of_forall_elementaryAbelianPRank_le_one {X : Type*} [Group X]
    [Finite X] [Group.IsNilpotent X] (hodd : Odd (Nat.card X))
    (hrank : ∀ r : ℕ, elementaryAbelianPRank r X ≤ 1) : IsCyclic X := by
  rw [← isZGroup_iff_isCyclic_of_isNilpotent]
  refine ⟨fun r hr P => ?_⟩
  have hrf := Fact.mk hr
  rcases eq_or_ne (P : Subgroup X) ⊥ with hP | hP
  · rw [hP]; infer_instance
  · have hntriv : Nontrivial ↥(P : Subgroup X) := (Subgroup.nontrivial_iff_ne_bot _).2 hP
    obtain ⟨k, hk⟩ := IsPGroup.exists_card_eq P.isPGroup
    have hk1 : 1 < Nat.card ↥(P : Subgroup X) := Finite.one_lt_card
    have hdvd : r ∣ Nat.card X := by
      refine dvd_trans ?_ (P : Subgroup X).card_subgroup_dvd_card
      rw [hk]
      refine dvd_pow_self r ?_
      rintro rfl
      rw [hk] at hk1; simp at hk1
    exact isCyclic_of_elementaryAbelianPRank_le_one hr (hodd.of_dvd_nat hdvd) P.isPGroup
      (le_trans (elementaryAbelianPRank_subgroup_le hr.one_lt _) (hrank r))

def outsideSigmaFittingCore (M : Subgroup G) : Subgroup G :=
  (fittingPiPart (sigmaPrimes M)ᶜ ↥M).map M.subtype

theorem outsideSigmaFittingCore_eq_map (M : Subgroup G) :
    outsideSigmaFittingCore M = (fittingPiPart (sigmaPrimes M)ᶜ ↥M).map M.subtype := (rfl)

theorem outsideSigmaFittingCore_le (M : Subgroup G) : outsideSigmaFittingCore M ≤ M := by
  rw [outsideSigmaFittingCore_eq_map]; exact Subgroup.map_subtype_le _

theorem natCard_outsideSigmaFittingCore (M : Subgroup G) :
    Nat.card ↥(outsideSigmaFittingCore M) = Nat.card ↥(fittingPiPart (sigmaPrimes M)ᶜ ↥M) := by
  rw [outsideSigmaFittingCore_eq_map, Subgroup.card_map_of_injective M.subtype_injective]

theorem isPiSubgroup_outsideSigmaFittingCore (M : Subgroup G) :
    IsPiSubgroup (sigmaPrimes M)ᶜ (outsideSigmaFittingCore M) := by
  rw [isPiSubgroup_iff_isPiNumber, natCard_outsideSigmaFittingCore]
  exact isPiSubgroup_iff_isPiNumber.1 (isPiSubgroup_fittingPiPart _ _)

theorem notMem_sigmaPrimes_of_dvd_natCard_outsideSigmaFittingCore (M : Subgroup G) {p : ℕ}
    (hp : p.Prime) (hdvd : p ∣ Nat.card ↥(outsideSigmaFittingCore M)) : p ∉ sigmaPrimes M :=
  isPiSubgroup_iff.1 (isPiSubgroup_outsideSigmaFittingCore M) p
    (Nat.mem_primeFactors.2 ⟨hp, hdvd, Nat.card_pos.ne'⟩)

theorem le_normalizer_outsideSigmaFittingCore (M : Subgroup G) :
    M ≤ normalizer ((outsideSigmaFittingCore M : Subgroup G) : Set G) := by
  rw [outsideSigmaFittingCore_eq_map]
  exact le_normalizer_map_subtype_of_characteristic _ M.le_normalizer

theorem outsideSigmaFittingCore_le_centralizer_sigmaCore (M : Subgroup G) :
    outsideSigmaFittingCore M ≤ centralizer ((sigmaCore M : Subgroup G) : Set G) := by
  have hnorm : ((outsideSigmaFittingCore M).subgroupOf M).Normal :=
    normal_subgroupOf_of_le_normalizer (outsideSigmaFittingCore_le M)
      (le_normalizer_outsideSigmaFittingCore M)
  refine le_centralizer_of_coprime_of_normal_subgroupOf (sigmaCore_le M)
    (outsideSigmaFittingCore_le M) inferInstance hnorm ?_
  exact (isPiSubgroup_iff_isPiNumber.1 (isPiSubgroup_sigmaCore M)).coprime_of_compl
    (isPiSubgroup_iff_isPiNumber.1 (isPiSubgroup_outsideSigmaFittingCore M))
    Nat.card_pos.ne' Nat.card_pos.ne'

theorem isNilpotent_outsideSigmaFittingCore (M : Subgroup G) :
    Group.IsNilpotent ↥(outsideSigmaFittingCore M) := by
  refine isNilpotent_of_le_of_isNilpotent (B := (fittingRaw ↥M).map M.subtype) ?_
    (isNilpotent_map_fittingRaw M)
  rw [outsideSigmaFittingCore_eq_map]
  exact Subgroup.map_mono fittingPiPart_le_fittingRaw

theorem isCyclic_outsideSigmaFittingCore
    (h₁ : Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : Statements.FPL_global_sylow_normalizer_derived.{u})
    (h₃ : Statements.FTS_proper_subgroup_p_length_one.{u})
    (hG : Prep08.IsMinimalSimpleOddOrder G) {M : Subgroup G} (hM : IsCoatom M) :
    IsCyclic ↥(outsideSigmaFittingCore M) := by
  have hnil := isNilpotent_outsideSigmaFittingCore M
  have hinf : outsideSigmaFittingCore M ⊓ centralizer ((sigmaCore M : Subgroup G) : Set G)
      = outsideSigmaFittingCore M :=
    inf_eq_left.2 (outsideSigmaFittingCore_le_centralizer_sigmaCore M)
  have hrank := FTS_outside_sigma_core_centralizer_rank_one h₁ h₂ h₃ G hG M
    (outsideSigmaFittingCore M) hM (outsideSigmaFittingCore_le M)
    (fun p hp hdvd => notMem_sigmaPrimes_of_dvd_natCard_outsideSigmaFittingCore M hp hdvd)
  refine isCyclic_of_isNilpotent_of_forall_elementaryAbelianPRank_le_one
    (hG.odd_natCard.of_dvd_nat (Subgroup.card_subgroup_dvd_card _)) fun r => ?_
  have h := hrank r
  rwa [hinf] at h

def sigmaFittingPart (M : Subgroup G) : Subgroup G :=
  (fittingPiPart (sigmaPrimes M) ↥M).map M.subtype

theorem sigmaFittingPart_eq_map (M : Subgroup G) :
    sigmaFittingPart M = (fittingPiPart (sigmaPrimes M) ↥M).map M.subtype := (rfl)

theorem sigmaFittingPart_le (M : Subgroup G) : sigmaFittingPart M ≤ M := by
  rw [sigmaFittingPart_eq_map]; exact Subgroup.map_subtype_le _

theorem sigmaFittingPart_le_sigmaCore (M : Subgroup G) : sigmaFittingPart M ≤ sigmaCore M := by
  refine le_sigmaCore (sigmaFittingPart_le M) ?_ ?_
  · rw [sigmaFittingPart_eq_map, subgroupOf_map_subtype_self]
    have := characteristic_subgroupOf_fittingPiPart (sigmaPrimes M) ↥M
    infer_instance
  · rw [isPiSubgroup_iff_isPiNumber, sigmaFittingPart_eq_map,
      Subgroup.card_map_of_injective M.subtype_injective]
    exact isPiSubgroup_iff_isPiNumber.1 (isPiSubgroup_fittingPiPart _ _)

theorem sigmaFittingPart_sup_outsideSigmaFittingCore (M : Subgroup G) :
    sigmaFittingPart M ⊔ outsideSigmaFittingCore M = (fittingRaw ↥M).map M.subtype := by
  rw [sigmaFittingPart_eq_map, outsideSigmaFittingCore_eq_map, ← Subgroup.map_sup,
    fittingPiPart_sup_compl]

omit [Finite G] in
theorem commutator_le_centralizer_of_isCyclic {M Z : Subgroup G} [IsCyclic ↥Z]
    (hMZ : M ≤ normalizer (Z : Set G)) :
    (⁅M, M⁆ : Subgroup G) ≤ centralizer (Z : Set G) :=
  Subgroup.commutator_le.2 fun _ hx _ hy =>
    commutatorElement_mem_centralizer_of_isCyclic (hMZ hx) (hMZ hy)

theorem le_map_fittingRaw_of_le_centralizer {M Y : Subgroup G} [Group.IsSolvable ↥M]
    (hYM : Y ≤ M)
    (hY : Y ≤ centralizer (((fittingRaw ↥M).map M.subtype : Subgroup G) : Set G)) :
    Y ≤ (fittingRaw ↥M).map M.subtype := by
  have h1 : Y.subgroupOf M ≤ centralizer
      ((((fittingRaw ↥M).map M.subtype).subgroupOf M : Subgroup ↥M) : Set ↥M) :=
    subgroupOf_le_centralizer_subgroupOf hY
  rw [subgroupOf_map_subtype_self] at h1
  have h2 : Y.subgroupOf M ≤ fittingRaw ↥M := le_fittingRaw_of_le_centralizer_fittingRaw h1
  have h3 := Subgroup.map_mono (f := M.subtype) h2
  rwa [Subgroup.map_subgroupOf_eq_of_le hYM] at h3

theorem le_outsideSigmaFittingCore {M Y : Subgroup G} (hYM : Y ≤ M)
    (hYF : Y ≤ (fittingRaw ↥M).map M.subtype)
    (hYpi : IsPiSubgroup (sigmaPrimes M)ᶜ Y) : Y ≤ outsideSigmaFittingCore M := by
  have h1 : Y.subgroupOf M ≤ fittingRaw ↥M := by
    have h := Subgroup.comap_mono (f := M.subtype) hYF
    rwa [← Subgroup.subgroupOf, ← Subgroup.subgroupOf, subgroupOf_map_subtype_self] at h
  have hpi : IsPiSubgroup (sigmaPrimes M)ᶜ (Y.subgroupOf M) := by
    rw [isPiSubgroup_iff_isPiNumber, natCard_subgroupOf_of_le hYM]
    exact isPiSubgroup_iff_isPiNumber.1 hYpi
  have h2 := le_fittingPiPart_of_le_fittingRaw h1 hpi
  have h3 := Subgroup.map_mono (f := M.subtype) h2
  rwa [Subgroup.map_subgroupOf_eq_of_le hYM, ← outsideSigmaFittingCore_eq_map] at h3

theorem FTS_outside_sigma_derived_centralizer_cyclic
    (h₁ : Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : Statements.FPL_global_sylow_normalizer_derived.{u})
    (h₃ : Statements.FTS_proper_subgroup_p_length_one.{u}) :
    Statements.FTS_outside_sigma_derived_centralizer_cyclic.{u} := by
  intro G _ _ hG M K Y hM hKM hK hYdef
  have hsolvM : Group.IsSolvable ↥M := hG.isSolvable_of_ne_top M hM.1
  have hZcyc : IsCyclic ↥(outsideSigmaFittingCore M) :=
    isCyclic_outsideSigmaFittingCore h₁ h₂ h₃ hG hM
  have hMZ := le_normalizer_outsideSigmaFittingCore M
  have hYM' : Y ≤ (⁅M, M⁆ : Subgroup G) := by rw [hYdef]; exact inf_le_right
  have hYZ : Y ≤ centralizer ((outsideSigmaFittingCore M : Subgroup G) : Set G) :=
    hYM'.trans (commutator_le_centralizer_of_isCyclic hMZ)
  have hYS : Y ≤ centralizer ((sigmaCore M : Subgroup G) : Set G) := by
    rw [hYdef]; exact le_trans inf_le_left inf_le_right
  have hYFs : Y ≤ centralizer ((sigmaFittingPart M : Subgroup G) : Set G) :=
    hYS.trans (Subgroup.centralizer_le (by exact_mod_cast sigmaFittingPart_le_sigmaCore M))
  have hYF : Y ≤ centralizer (((fittingRaw ↥M).map M.subtype : Subgroup G) : Set G) := by
    rw [← sigmaFittingPart_sup_outsideSigmaFittingCore M]
    exact le_centralizer_sup hYFs hYZ
  have hYK : Y ≤ K := by rw [hYdef]; exact le_trans inf_le_left inf_le_left
  have hYM : Y ≤ M := hYM'.trans (Subgroup.commutator_le_self M)
  have hYFit : Y ≤ (fittingRaw ↥M).map M.subtype := le_map_fittingRaw_of_le_centralizer hYM hYF
  have hYpi : IsPiSubgroup (sigmaPrimes M)ᶜ Y := by
    refine isPiSubgroup_iff.2 fun p hp => ?_
    rw [Nat.mem_primeFactors] at hp
    exact hK p hp.1 (hp.2.1.trans (Subgroup.card_dvd_of_le hYK))
  have hYZle : Y ≤ outsideSigmaFittingCore M := le_outsideSigmaFittingCore hYM hYFit hYpi
  exact ⟨Subgroup.isCyclic_of_le hYZle, le_normalizer_of_le_of_isCyclic hYZle hMZ⟩

end

end CFSG.FeitThompson.Proofs
