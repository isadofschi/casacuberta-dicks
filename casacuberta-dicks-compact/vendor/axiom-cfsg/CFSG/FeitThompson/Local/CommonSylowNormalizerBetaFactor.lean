/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/CommonSylowNormalizerBetaFactor.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.AlphaPrimesOfAFiniteGroup
public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.MaximumElementaryAbelianPrimeRank
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheWitnessedPConfiguration
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AlphaPrimesInSigmaPrimes
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
import CFSG.FeitThompson.Local.BetaCoreHallQuotient
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FrattiniArgumentNormalSylow
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NilpotentDerivedNormalizerFactorization
import CFSG.FeitThompson.Local.NilpotentDerivedQuotientSylowNormalizer
import CFSG.FeitThompson.Local.PComplementQuotientSylowRank
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SigmaTauThreePrimesDerivedContainment
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.Local.TauOneLineRegularSylowCentralizerBound
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
import CFSG.FeitThompson.OddOrder.RankThreeUniquenessMaximalOvergroup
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
public import Mathlib

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open CFSG.FeitThompson _root_.Subgroup Pointwise

universe u

variable {G : Type u} [Group G] {M T : Subgroup G} {p q : ℕ}

theorem normal_subgroupOf_subgroupOf {A B : Subgroup G} (hBM : B ≤ M)
    (hnorm : (A.subgroupOf B).Normal) :
    ((A.subgroupOf M).subgroupOf (B.subgroupOf M)).Normal := by
  have h := hnorm.comap (Subgroup.subgroupOfEquivOfLe hBM).toMonoidHom
  rwa [← map_subgroupOf_subgroupOfEquivOfLe hBM, Subgroup.comap_map_eq_self_of_injective
    (Subgroup.subgroupOfEquivOfLe hBM).injective] at h

theorem isNilpotent_quotient_subgroupOf_subgroupOf {A B : Subgroup G} (hBM : B ≤ M)
    [((A.subgroupOf M).subgroupOf (B.subgroupOf M)).Normal] [(A.subgroupOf B).Normal]
    (hnil : Group.IsNilpotent (↥B ⧸ A.subgroupOf B)) :
    Group.IsNilpotent
      (↥(B.subgroupOf M) ⧸ ((A.subgroupOf M).subgroupOf (B.subgroupOf M))) :=
  (Group.isNilpotent_congr (QuotientGroup.congr _ _
    (Subgroup.subgroupOfEquivOfLe hBM) (map_subgroupOf_subgroupOfEquivOfLe hBM))).2 hnil

omit [Group G] in
theorem eq_of_isCoatom_of_le {L : Type*} [Lattice L] [OrderTop L] {M T : L} (hM : IsCoatom M)
    (hT : IsCoatom T) (hMT : M ≤ T) : M = T := by
  rcases eq_or_lt_of_le hMT with h | h
  · exact h
  · exact absurd (hM.2 T h) hT.1

variable [Finite G]

theorem elementaryAbelianPRank_mono (hp : 1 < p) {A B : Subgroup G} (hAB : A ≤ B) :
    elementaryAbelianPRank p ↥A ≤ elementaryAbelianPRank p ↥B := by
  have h := elementaryAbelianPRank_subgroup_le (X := ↥B) hp (A.subgroupOf B)
  rwa [elementaryAbelianPRank_eq_of_mulEquiv hp (Subgroup.subgroupOfEquivOfLe hAB)] at h

theorem elementaryAbelianPRank_eq_of_natCard_eq_pow (hp : p.Prime) {P : Subgroup G}
    (hPM : P ≤ M) (hcard : Nat.card P = p ^ (Nat.card ↥M).factorization p) :
    elementaryAbelianPRank p ↥P = elementaryAbelianPRank p ↥M := by
  have h1 : Nat.card ↥(P.subgroupOf M) = p ^ (Nat.card ↥M).factorization p := by
    rw [natCard_subgroupOf_of_le hPM]; exact hcard
  rw [← elementaryAbelianPRank_eq_of_natCard_eq_pow_factorization (p := p) hp h1]
  exact (elementaryAbelianPRank_eq_of_mulEquiv hp.one_lt
    (Subgroup.subgroupOfEquivOfLe hPM)).symm

theorem eq_of_three_le_elementaryAbelianPRank
    (hG : CFSG.FeitThompson.IsFBGAmbient G)
    {X : Subgroup G} (hp : p.Prime) (hM : IsCoatom M) (hT : IsCoatom T)
    (hXM : X ≤ M) (hXT : X ≤ T) (hrank : 3 ≤ elementaryAbelianPRank p ↥X) : M = T := by
  have := hG.isSimpleGroup
  have hXtop : X ≠ ⊤ := fun h => hM.1 (top_le_iff.1 (h ▸ hXM))
  obtain ⟨N, -, huniq⟩ := existsUnique_isCoatom_ge_of_three_le_maxElementaryAbelianPRank
    hG.not_isMulCommutative hG.odd_natCard hG.isSolvable hXtop
    (hrank.trans (elementaryAbelianPRank_le_maxElementaryAbelianPRank hp))
  rw [huniq M ⟨hM, hXM⟩, huniq T ⟨hT, hXT⟩]

theorem factorization_natCard_eq_of_isHallPiSubgroup_subgroupOf {π : Set ℕ} {K : Subgroup G}
    (hp : p.Prime) (hKM : K ≤ M) (hHall : IsHallPiSubgroup π (K.subgroupOf M)) (hpπ : p ∈ π) :
    (Nat.card ↥M).factorization p = (Nat.card ↥K).factorization p := by
  have hmul := Subgroup.card_mul_index (K.subgroupOf M)
  have hidx : ¬ p ∣ (K.subgroupOf M).index := fun hdvd =>
    hHall.notMem_of_mem_primeFactors_index p
      (Nat.mem_primeFactors.2 ⟨hp, hdvd, Subgroup.index_ne_zero_of_finite⟩) hpπ
  rw [← hmul, Nat.factorization_mul Nat.card_pos.ne' Subgroup.index_ne_zero_of_finite]
  simp only [Finsupp.coe_add, Pi.add_apply, Nat.factorization_eq_zero_of_not_dvd hidx, add_zero]
  rw [natCard_subgroupOf_of_le hKM]

theorem alphaCoreIn_eq_betaCore_of_alphaPrimes_eq (h : alphaPrimes ↥M = betaPrimes ↥M) :
    CFSG.FeitThompson.alphaCoreIn M = betaCore M := by
  rw [CFSG.FeitThompson.alphaCoreIn, alphaCore_eq_piCore,
    betaCore_eq_map_piCore, h]

section Sylow

variable (hM : IsCoatom M) (hq : q.Prime) (Q : Sylow q G)
  (hNQ : normalizer ((Q : Subgroup G) : Set G) ≤ M ⊓ T)

omit [Finite G] in
include hM hNQ in
theorem sylow_ne_bot : (Q : Subgroup G) ≠ ⊥ := by
  intro h
  have hnorm : normalizer ((Q : Subgroup G) : Set G) = ⊤ := by
    rw [h]; exact Subgroup.normalizer_eq_top ⊥
  exact hM.1 (top_le_iff.1 (hnorm ▸ (hNQ.trans inf_le_left)))

include hM hq hNQ in
theorem dvd_natCard_sylow : q ∣ Nat.card ↥(Q : Subgroup G) := by
  have := Fact.mk hq
  have h1 : Nat.card ↥(Q : Subgroup G) ≠ 1 := fun h =>
    sylow_ne_bot hM Q hNQ (Subgroup.card_eq_one.1 h)
  obtain ⟨n, hn⟩ := Q.isPGroup.exists_card_eq
  rcases Nat.eq_zero_or_pos n with rfl | hn0
  · rw [pow_zero] at hn; exact absurd hn h1
  · exact hn ▸ dvd_pow_self q hn0.ne'

include hM hq hNQ in
theorem mem_sigmaPrimes_of_normalizer_le : q ∈ sigmaPrimes M := by
  have := Fact.mk hq
  have hQM : (Q : Subgroup G) ≤ M := Subgroup.le_normalizer.trans (hNQ.trans inf_le_left)
  refine (mem_sigmaPrimes_iff_exists_subgroup hq).2
    ⟨(dvd_natCard_sylow hM hq Q hNQ).trans (Subgroup.card_dvd_of_le hQM), (Q : Subgroup G), hQM,
      natCard_eq_pow_factorization_of_le hq hQM Q.card_eq_multiplicity, hNQ.trans inf_le_left⟩

include hq in
theorem isPiSubgroup_sylow {π : Set ℕ} (hqπ : q ∈ π) : IsPiSubgroup π (Q : Subgroup G) := by
  have := Fact.mk hq
  refine isPiSubgroup_iff.2 fun r hr => ?_
  obtain ⟨n, hn⟩ := Q.isPGroup.exists_card_eq
  have hrq : r = q :=
    (Nat.prime_dvd_prime_iff_eq (Nat.prime_of_mem_primeFactors hr) hq).1
      ((Nat.prime_of_mem_primeFactors hr).dvd_of_dvd_pow (hn ▸ Nat.dvd_of_mem_primeFactors hr))
  rw [hrq]; exact hqπ

end Sylow

theorem sup_inf_eq_of_sup_normalizer_subgroupOf_eq_top {Q : Subgroup G} (hQM : Q ≤ M)
    (hNQ : normalizer (Q : Set G) ≤ M ⊓ T)
    (hkey : ((betaCore M).subgroupOf M) ⊔ normalizer ((Q.subgroupOf M) : Set ↥M) = ⊤) :
    betaCore M ⊔ (M ⊓ T) = M := by
  have hBM : betaCore M ≤ M := betaCore_le M
  have hmap := congrArg (fun K : Subgroup ↥M => K.map M.subtype) hkey
  simp only [Subgroup.map_sup] at hmap
  rw [Subgroup.map_subgroupOf_eq_of_le hBM, ← Subgroup.subgroupOf_normalizer_eq hQM,
    Subgroup.subgroupOf_map_subtype] at hmap
  have htop : (⊤ : Subgroup ↥M).map M.subtype = M := by ext x; simp
  rw [htop] at hmap
  refine le_antisymm (sup_le hBM inf_le_left) (hmap.ge.trans ?_)
  exact sup_le_sup_left
    (le_inf inf_le_right (inf_le_left.trans (hNQ.trans inf_le_right))) _

theorem coe_eq_mul_of_sup_eq (hsup : betaCore M ⊔ (M ⊓ T) = M) :
    (M : Set G) = (betaCore M : Set G) * ((M ⊓ T : Subgroup G) : Set G) := by
  rw [← Subgroup.coe_mul_of_right_le_normalizer_left (betaCore M) (M ⊓ T)
    (inf_le_left.trans (le_normalizer_betaCore M)), hsup]

theorem sup_inf_eq_of_sylow (hq : q.Prime) (Q : Sylow q G)
    (hNQ : normalizer ((Q : Subgroup G) : Set G) ≤ M ⊓ T)
    (hQMp : (Q : Subgroup G) ≤ (⁅M, M⁆ : Subgroup G))
    (hBMp : betaCore M ≤ (⁅M, M⁆ : Subgroup G))
    (hNnil : ((betaCore M).subgroupOf (⁅M, M⁆ : Subgroup G)).Normal)
    (hnil : Group.IsNilpotent
      (↥(⁅M, M⁆ : Subgroup G) ⧸ (betaCore M).subgroupOf (⁅M, M⁆ : Subgroup G))) :
    betaCore M ⊔ (M ⊓ T) = M := by
  have := Fact.mk hq
  have hMpM : (⁅M, M⁆ : Subgroup G) ≤ M := Subgroup.commutator_le_self M
  have hQM : (Q : Subgroup G) ≤ M := hQMp.trans hMpM
  have := hNnil
  have := betaCore_normal_subgroupOf M
  have := normal_subgroupOf_commutator_self M
  have hnormBB := normal_subgroupOf_subgroupOf (M := M) hMpM hNnil
  have := hnormBB
  have hnil2 :=
    isNilpotent_quotient_subgroupOf_subgroupOf (M := M) (A := betaCore M)
      (B := (⁅M, M⁆ : Subgroup G)) hMpM hnil
  have hYcard : Nat.card ↥((Q : Subgroup G).subgroupOf M) =
      q ^ (Nat.card ↥((⁅M, M⁆ : Subgroup G).subgroupOf M)).factorization q := by
    rw [natCard_subgroupOf_of_le hQM, natCard_subgroupOf_of_le hMpM]
    exact natCard_eq_pow_factorization_of_le hq hQMp Q.card_eq_multiplicity
  exact sup_inf_eq_of_sup_normalizer_subgroupOf_eq_top hQM hNQ
    (sup_normalizer_eq_top_of_isNilpotent_quotient (X := ↥M)
      (B := (betaCore M).subgroupOf M) (Y := (Q : Subgroup G).subgroupOf M)
      (L := (⁅M, M⁆ : Subgroup G).subgroupOf M) hq (Subgroup.comap_mono hBMp) hnil2
      (Subgroup.comap_mono hQMp) hYcard)

theorem FBG_common_sylow_normalizer_beta_factor
    (h₁ : CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : Statements.FTS_beta_prime_centralizing_sylow.{u})
    (h₃ : Statements.FTS_proper_subgroup_p_length_one.{u}) :
    Statements.FBG_common_sylow_normalizer_beta_factor.{u} := by
  intro G _ _ hG M T hM hT hMT q hq Q hNQ
  have : Fintype G := Fintype.ofFinite G
  have := Fact.mk hq
  have := hG.isSimpleGroup
  have hG2 : CFSG.FeitThompson.IsOddOrderMinimalSimple G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable⟩
  have hG6 : Prep06.IsMinimalOddSimple G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable⟩
  obtain ⟨hHallOf, -, hSMp⟩ := h₁ G hG2 M hM
  obtain ⟨-, -, -, hBMp, -, hNnil, hnil⟩ := FTS_beta_core_hall_quotient h₁ h₃ G hG6 M hM
  have hMpM : (⁅M, M⁆ : Subgroup G) ≤ M := Subgroup.commutator_le_self M
  have hQM : (Q : Subgroup G) ≤ M := Subgroup.le_normalizer.trans (hNQ.trans inf_le_left)
  have hQT : (Q : Subgroup G) ≤ T := Subgroup.le_normalizer.trans (hNQ.trans inf_le_right)
  have hqσ : q ∈ sigmaPrimes M := mem_sigmaPrimes_of_normalizer_le hM hq Q hNQ
  have hQMp : (Q : Subgroup G) ≤ (⁅M, M⁆ : Subgroup G) :=
    (le_sigmaCore_of_isPiSubgroup hHallOf hQM (isPiSubgroup_sylow hq Q hqσ)).trans hSMp
  have hsup : betaCore M ⊔ (M ⊓ T) = M := sup_inf_eq_of_sylow hq Q hNQ hQMp hBMp hNnil hnil
  have hoddq : Odd q := hG.odd_natCard.of_dvd_nat
    ((dvd_natCard_sylow hM hq Q hNQ).trans (Subgroup.card_subgroup_dvd_card _))
  have hqcardM : Nat.card ↥(Q : Subgroup G) = q ^ (Nat.card ↥M).factorization q :=
    natCard_eq_pow_factorization_of_le hq hQM Q.card_eq_multiplicity
  have hqα : q ∉ alphaPrimes ↥M := fun hmem =>
    hMT (eq_of_three_le_elementaryAbelianPRank hG hq hM hT hQM hQT
      ((elementaryAbelianPRank_eq_of_natCard_eq_pow hq hQM hqcardM) ▸
        three_le_elementaryAbelianPRank_of_mem_alphaPrimes hmem))
  have hqβ : q ∉ betaPrimes ↥M := fun h => hqα (betaPrimes_subset_alphaPrimes h)
  have hαβ : alphaPrimes ↥M = betaPrimes ↥M := by
    refine Set.Subset.antisymm (fun r hr => ?_) betaPrimes_subset_alphaPrimes
    by_contra hrβ
    have hrp : r.Prime := prime_of_mem_alphaPrimes hr
    have hrq : r ≠ q := fun h => hqα (h ▸ hr)
    have hrrank : 3 ≤ elementaryAbelianPRank r ↥M :=
      three_le_elementaryAbelianPRank_of_mem_alphaPrimes hr
    have hrdvd : r ∣ Nat.card ↥M := by
      by_contra hd
      rw [(elementaryAbelianPRank_eq_zero_iff hrp).2 hd] at hrrank; omega
    have hoddr : Odd r :=
      hG.odd_natCard.of_dvd_nat (hrdvd.trans (Subgroup.card_subgroup_dvd_card M))
    obtain ⟨n, hn⟩ := Q.isPGroup.exists_card_eq
    obtain ⟨R, hR, hcomm⟩ := h₂ G hG6 M hM r q hrp hq hoddr hoddq hrq hrβ hqβ
      (Q : Subgroup G) n hQM hn (Or.inl hQMp)
    have hrσ : r ∈ sigmaPrimes M :=
      alphaPrimes_subset_sigmaPrimes hG.not_isMulCommutative hG.odd_natCard hG.isSolvable hM hr
    have hfac := factorization_natCard_eq_of_isHallPiSubgroup_subgroupOf (M := M) hrp
      (sigmaCore_le M) hHallOf.2 hrσ
    have hRM : R ≤ M := hR.1.trans (sigmaCore_le M)
    have hRcard : Nat.card ↥R = r ^ (Nat.card ↥M).factorization r := by rw [hR.2, hfac]
    have hRrank : 3 ≤ elementaryAbelianPRank r ↥R := by
      rw [elementaryAbelianPRank_eq_of_natCard_eq_pow hrp hRM hRcard]; exact hrrank
    have hRcent : R ≤ M ⊓ centralizer ((Q : Subgroup G) : Set G) :=
      le_inf hRM (le_centralizer_iff.1 (Subgroup.commutator_eq_bot_iff_le_centralizer.1 hcomm))
    have hCT : (M ⊓ centralizer ((Q : Subgroup G) : Set G) : Subgroup G) ≤ T :=
      (inf_le_right.trans (Subgroup.centralizer_le_normalizer _)).trans (hNQ.trans inf_le_right)
    exact hMT (eq_of_three_le_elementaryAbelianPRank hG hrp hM hT inf_le_left hCT
      (hRrank.trans (elementaryAbelianPRank_mono hrp.one_lt hRcent)))
  refine ⟨coe_eq_mul_of_sup_eq hsup, hαβ, alphaCoreIn_eq_betaCore_of_alphaPrimes_eq hαβ, ?_⟩
  intro hBbot
  rw [hBbot, bot_sup_eq] at hsup
  exact hMT (eq_of_isCoatom_of_le hM hT (hsup.ge.trans inf_le_right))

end

end CFSG.FeitThompson.Proofs
