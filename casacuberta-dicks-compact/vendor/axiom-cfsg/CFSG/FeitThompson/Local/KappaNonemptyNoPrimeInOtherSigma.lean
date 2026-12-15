/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/KappaNonemptyNoPrimeInOtherSigma.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import Mathlib
public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.KappaPrimes
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TauTwoPrimes
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
public import CFSG.FeitThompson.Foundations.PiSubgroupInHallSolvable
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Foundations.SylowContainmentConjugacy
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
import CFSG.FeitThompson.Local.FreeActionKernelGrowthProperInvariant
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.HallKappaSubgroupTI
import CFSG.FeitThompson.Local.InvariantHallSubgroupsConjugate
import CFSG.FeitThompson.Local.KappaPositiveMultipleCoreTrivialResidual
import CFSG.FeitThompson.Local.KappaPrimeLineFixedEquivalence
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
import CFSG.FeitThompson.Local.NonuniqueScnAuxiliaryPrime
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
import CFSG.FeitThompson.Local.PrimeFreeFactorizationFixedSubgroupTransport
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SigmaCoreNormalHallDerived
import CFSG.FeitThompson.Local.ThreePrimeComplementDecomposition
import CFSG.FeitThompson.OddOrder.PSubgroupInSigmaCoreOfMaximal
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.OddOrder.SigmaCentralizerTransitivity
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ProductCharactersFullBasis
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import CFSG.FeitThompson.Statements.SignalizerTypeStatements
import CFSG.FeitThompson.Statements.TauThirteenTypeIStatements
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

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open CFSG.FeitThompson _root_.Subgroup Pointwise
open CFSG.FeitThompson

universe u

variable {G : Type u} [Group G]

theorem exists_isHallPiSubgroupOf_ge [Finite G] {π : Set ℕ} {M Q : Subgroup G}
    (hsolv : Group.IsSolvable ↥M) (hQM : Q ≤ M) (hQ : IsPiSubgroup π Q) :
    ∃ K : Subgroup G, IsHallPiSubgroupOf π K M ∧ Q ≤ K := by
  have hcard : Nat.card ↥(Q.subgroupOf M) = Nat.card ↥Q :=
    Nat.card_congr (Subgroup.subgroupOfEquivOfLe hQM).toEquiv
  have hpi : IsPiNumber π (Nat.card ↥(Q.subgroupOf M)) := by
    rw [hcard]; exact isPiSubgroup_iff_isPiNumber.1 hQ
  obtain ⟨H, hH, hQH⟩ := exists_isHallSubgroup_ge (π := π) (G := ↥M) hpi
  refine ⟨H.map M.subtype, ⟨Subgroup.map_subtype_le _, ?_⟩, ?_⟩
  · have hmap : (H.map M.subtype).subgroupOf M = H :=
      Subgroup.comap_map_eq_self_of_injective M.subtype_injective H
    rw [hmap]
    exact hH.isHallPiSubgroup
  · intro y hy
    have hmem : y ∈ (Q.subgroupOf M).map M.subtype := by
      rw [Subgroup.subgroupOf_map_subtype]
      exact ⟨hy, hQM hy⟩
    exact Subgroup.map_mono hQH hmem

theorem factorization_eq_of_isHallPiOf [Finite G] {π : Set ℕ} {A X : Subgroup G}
    (hA : Prep03.IsHallPiOf π A X) {p : ℕ} (hp : p.Prime) (hpπ : p ∈ π) :
    (Nat.card ↥A).factorization p = (Nat.card ↥X).factorization p := by
  have hmul : Nat.card ↥A * A.relIndex X = Nat.card ↥X := natCard_mul_relIndex hA.1
  have hAne : Nat.card ↥A ≠ 0 := Nat.card_pos.ne'
  have hIne : A.relIndex X ≠ 0 := by
    intro h0
    rw [h0, Nat.mul_zero] at hmul
    exact Nat.card_pos.ne' hmul.symm
  have hidx : ¬ p ∣ A.relIndex X := fun h =>
    hA.2.2 p (Nat.mem_primeFactors.2 ⟨hp, h, hIne⟩) hpπ
  rw [← hmul, Nat.factorization_mul hAne hIne]
  simp [Nat.factorization_eq_zero_of_not_dvd hidx]

theorem elementaryAbelianPRank_eq_one_of_isCyclic_isHallPiOf [Finite G] {π : Set ℕ}
    {A X : Subgroup G} (hA : Prep03.IsHallPiOf π A X) (hcyc : IsCyclic ↥A)
    {p : ℕ} (hp : p.Prime) (hpπ : p ∈ π) (hpX : p ∣ Nat.card ↥X) :
    elementaryAbelianPRank p ↥X = 1 := by
  have : Fact p.Prime := ⟨hp⟩
  obtain ⟨S⟩ := (inferInstance : Nonempty (Sylow p ↥A))
  set P : Subgroup G := (S : Subgroup ↥A).map A.subtype with hPdef
  have hPcard : Nat.card ↥P = p ^ (Nat.card ↥X).factorization p := by
    rw [hPdef, Subgroup.card_subtype, S.card_eq_multiplicity,
      factorization_eq_of_isHallPiOf hA hp hpπ]
  have hPA : P ≤ A := Subgroup.map_subtype_le _
  have hPX : P ≤ X := hPA.trans hA.1
  have hPcyc : IsCyclic ↥P := isCyclic_of_le hPA
  refine elementaryAbelianPRank_eq_one_of_isCyclic_sylow hp hpX ⟨?_, ?_⟩
  · refine Sylow.ofCard (P.subgroupOf X) ?_
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hPX).toEquiv, hPcard]
  · rw [Sylow.coe_ofCard, Subgroup.subgroupOf_map_subtype, inf_eq_left.2 hPX]
    exact hPcyc

theorem FTS_kappa_positive_support_sigma_primes_disjoint
    (h₁ : Statements.FBG_kappa_nontrivial_complement_structure.{u})
    (h₂ : Statements.FNI_kappa_local_pair.{u})
    (h₃ : Statements.FNI_kappa_pair_hall_intersection.{u})
    (h₄ : Statements.FNI_kappa_semiprime_complement_existence.{u})
    (h₅ : Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₆ : Statements.FTS_beta_or_derived_line_centralizer_unique.{u})
    (h₇ : Statements.FTS_signalizer_unique_supporting_maximum.{u}) :
    Statements.FTS_kappa_positive_support_sigma_primes_disjoint.{u} := by
  intro G _ _ hG x hx hk M hM T hT hTu hκ q hqM hqT
  have hsimple := hG.isSimpleGroup
  have hodd := hG.odd_natCard
  have hna := hG.not_isMulCommutative
  have hsolv := hG.isSolvable
  have hMc : IsCoatom M := (CFSG.FeitThompson.mem_sigmaSupportingMaximals.1 hM).1
  have hTc : IsCoatom T := CFSG.FeitThompson.mem_maximalSubgroups.1 hT
  have hq : q.Prime := prime_of_mem_sigmaPrimes hqT
  have _ifact : Fact q.Prime := ⟨hq⟩
  have _ift : Fintype G := Fintype.ofFinite G
  have h7 := (h₇ G ⟨hodd, hsimple, hna, hsolv⟩ x hx hk).2 T hTc hTu.le
  have h7M := h7.2.2.2 M hM
  have hqσM : q ∉ sigmaPrimes M := fun h => by
    have hmem : q ∈ sigmaPrimes T ∩ sigmaPrimes M := ⟨hqT, h⟩
    rw [h7M.2.2.2.1] at hmem; exact hmem
  have hqβT : q ∈ betaPrimes ↥T := h7M.2.2.2.2.2 q hqT hqM
  obtain ⟨⟨p, -, hpσM, hpτT, -, -⟩, -, hresidual⟩ :=
    FTS_kappa_positive_multiple_core_trivial_residual h₁ h₄ h₅ h₇ G hG x hx hk M hM T hT hTu hκ
  have hp : p.Prime := prime_of_mem_tauTwoPrimes hpτT
  have hpT2 : elementaryAbelianPRank p ↥T = 2 := (mem_tauTwoPrimes_iff.1 hpτT).2.2
  have hsolvM : Group.IsSolvable ↥M := hsolv M hMc.1
  have hqκ : q ∈ kappaPrimes M := by
    obtain ⟨K₀, hK₀, -⟩ := exists_isHallPiSubgroupOf_ge (π := kappaPrimes M) (Q := ⊥)
      hsolvM bot_le (by rw [isPiSubgroup_iff]; simp)
    have hcard : Nat.card ↥M = Nat.card ↥(sigmaCore M) * Nat.card ↥K₀ :=
      (hresidual K₀ hK₀).natCard_eq_mul
    have hqS : ¬ q ∣ Nat.card ↥(sigmaCore M) := fun h =>
      hqσM (isPiSubgroup_iff.1 (isPiSubgroup_sigmaCore M) q
        (Nat.mem_primeFactors.2 ⟨hq, h, Nat.card_pos.ne'⟩))
    have hqK : q ∣ Nat.card ↥K₀ := by
      rw [hcard] at hqM
      exact ((Nat.Prime.dvd_mul hq).1 hqM).resolve_left hqS
    exact isPiSubgroup_iff.1 hK₀.isPiSubgroup q
      (Nat.mem_primeFactors.2 ⟨hq, hqK, Nat.card_pos.ne'⟩)
  obtain ⟨y, hyM, hyord⟩ := exists_mem_orderOf_eq_of_dvd hq hqM
  set Q : Subgroup G := zpowers y with hQdef
  have hQM : Q ≤ M := zpowers_le.2 hyM
  have hQcard : Nat.card ↥Q = q := by rw [hQdef, Nat.card_zpowers, hyord]
  have hQp : IsPGroup q ↥Q := IsPGroup.of_card (n := 1) (by rw [hQcard]; ring)
  obtain ⟨K, hK, hQK⟩ := exists_isHallPiSubgroupOf_ge (π := kappaPrimes M) hsolvM hQM
    (by rw [isPiSubgroup_iff, hQcard, hq.primeFactors]; simpa using hqκ)
  have hidxT : ¬ q ∣ (sigmaCore T).index := fun h =>
    isPiNumber_compl_iff.1 (isHallSubgroup_sigmaCore hna hodd hsolv hTc).index q
      (Nat.mem_primeFactors.2 ⟨hq, h, Subgroup.index_ne_zero_of_finite⟩) hqT
  obtain ⟨Q₁, hQ₁le, hQ₁card⟩ := exists_le_natCard_eq_pow_factorization_of_not_dvd_index hq hidxT
  obtain ⟨g, hg⟩ := exists_le_conj_smul_of_isPGroup hQ₁card hQp
  set L : Subgroup G := MulAut.conj g • T with hLdef
  have hQL : Q ≤ L :=
    hg.trans (Subgroup.pointwise_smul_le_pointwise_smul_iff.2 (hQ₁le.trans (sigmaCore_le T)))
  have hLc : IsCoatom L := isCoatom_conj_smul hTc g
  have hqβL : q ∈ betaPrimes ↥L := by rw [hLdef, betaPrimes_conj_smul]; exact hqβT
  have hcentL : centralizer (Q : Set G) ≤ L :=
    (h₆ G ⟨hodd, hsimple, hna, hsolv⟩ L Q hLc q hq hQL hQcard (Or.inl hqβL)).1.le
  set A : Subgroup G := Prep03.cent (sigmaCore M) (K : Set G) with hAdef
  set Z : Subgroup G := K ⊔ A with hZdef
  have hsetup : Prep03.IsKappaSetup G M K A Z :=
    { ambient := ⟨hodd, hsimple, hna, hsolv⟩
      isCoatom := hMc
      kappa_nonempty := hκ
      isHall_K := isHallPiOf_of_isHallPiSubgroupOf hK
      A_eq := rfl
      Z_eq := rfl }
  obtain ⟨Mstar, hMs1, hMs2, -, -, -, -, -, hZcyc, -, -, hprime, -⟩ := h₂ G M K A Z hsetup
  have hLMs : L = Mstar := (hprime Q hQK (by rw [hQcard]; exact hq)).2.2.2 L hLc hcentL
  have hAhall : Prep03.IsHallPiOf (sigmaPrimes M) A Mstar :=
    (h₃ G M K A Z Mstar hsetup hMs1.1 hMs1.2 hMs2).1
  have hAcyc : IsCyclic ↥A := isCyclic_of_le (le_sup_right : A ≤ Z)
  have hpL2 : elementaryAbelianPRank p ↥L = 2 := by
    rw [hLdef, elementaryAbelianPRank_conj_smul hp.one_lt]; exact hpT2
  have hpLdvd : p ∣ Nat.card ↥L :=
    (one_le_elementaryAbelianPRank_iff hp).1 (by rw [hpL2]; norm_num)
  have hpL1 : elementaryAbelianPRank p ↥L = 1 := by
    rw [hLMs] at hpLdvd ⊢
    exact elementaryAbelianPRank_eq_one_of_isCyclic_isHallPiOf hAhall hAcyc hp hpσM hpLdvd
  rw [hpL1] at hpL2
  exact absurd hpL2 (by norm_num)

end

end CFSG.FeitThompson.Proofs
