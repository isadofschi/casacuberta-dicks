/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/Tau13CoreFixedSylowRegularNormalizer.lean`.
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
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheThreeTauPrimeSets
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
import CFSG.FeitThompson.Local.BetaCoreHallQuotient
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
import CFSG.FeitThompson.Local.BetaSubgroupNormalizerInMaximal
public import CFSG.FeitThompson.Local.CharacteristicCriticalSubgroup
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
import CFSG.FeitThompson.Local.DerivedComplementCentralizesBetaPrimeHall
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FixedLineCharacteristicChainPrimeFactors
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.InvariantHallPiSubgroupExtension
import CFSG.FeitThompson.Local.KappaFixedPrimeCentralizerSylowUnique
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SigmaHallCentralizerExcludesKappa
import CFSG.FeitThompson.Local.TauThreeHallFixedCentralizer
import CFSG.FeitThompson.Local.ThreePrimeComplementDecomposition
import CFSG.FeitThompson.OddOrder.PConfigCoprimeFrobeniusAction
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.OddOrder.SigmaHallSubgroupNormalizer
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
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
import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import CFSG.FeitThompson.Statements.SignalizerTypeStatements
import CFSG.FeitThompson.Statements.TypeIIIIVExclusionStatements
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

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup CFSG.FeitThompson

universe u

variable {G : Type u} [Group G]

theorem inf_centralizer_le_centralizer_sup {A P Q : Subgroup G}
    (hQ : A ≤ centralizer (Q : Set G)) :
    A ⊓ centralizer (P : Set G) ≤ centralizer ((P ⊔ Q : Subgroup G) : Set G) := by
  rw [le_centralizer_iff]
  exact sup_le (le_centralizer_iff.1 inf_le_right) (le_centralizer_iff.1 (inf_le_left.trans hQ))

variable [Finite G]

theorem factorization_natCard_eq_of_not_dvd_relIndex {u : ℕ} {H C S : Subgroup G}
    (hHC : H ≤ C) (hCS : C ≤ S) (hnd : ¬ u ∣ H.relIndex S) :
    (Nat.card C).factorization u = (Nat.card S).factorization u := by
  have hHS : H ≤ S := hHC.trans hCS
  have hne : H.relIndex S ≠ 0 := by
    rw [← index_subgroupOf]; exact Subgroup.index_ne_zero_of_finite
  have hmul : H.relIndex S * Nat.card H = Nat.card S := relIndex_mul_natCard hHS
  have hSH : (Nat.card S).factorization u = (Nat.card H).factorization u := by
    rw [← hmul, Nat.factorization_mul hne Nat.card_pos.ne']
    simp [Nat.factorization_eq_zero_of_not_dvd hnd]
  have h1 : (Nat.card H).factorization u ≤ (Nat.card C).factorization u :=
    (Nat.factorization_le_iff_dvd Nat.card_pos.ne' Nat.card_pos.ne').2
      (Subgroup.card_dvd_of_le hHC) u
  have h2 : (Nat.card C).factorization u ≤ (Nat.card S).factorization u :=
    (Nat.factorization_le_iff_dvd Nat.card_pos.ne' Nat.card_pos.ne').2
      (Subgroup.card_dvd_of_le hCS) u
  omega

theorem not_dvd_relIndex_of_natCard_eq_pow {u : ℕ} {U S : Subgroup G} (hu : u.Prime)
    (hUS : U ≤ S) (hUcard : Nat.card U = u ^ (Nat.card S).factorization u) :
    ¬ u ∣ U.relIndex S := by
  intro hdvd
  have hne : U.relIndex S ≠ 0 := by
    rw [← index_subgroupOf]; exact Subgroup.index_ne_zero_of_finite
  have hmul : U.relIndex S * Nat.card U = Nat.card (S : Subgroup G) := relIndex_mul_natCard hUS
  have hfac : (Nat.card (S : Subgroup G)).factorization u =
      (U.relIndex S).factorization u + (Nat.card U).factorization u := by
    rw [← hmul, Nat.factorization_mul hne Nat.card_pos.ne']; simp
  rw [hUcard, Nat.Prime.factorization_pow hu] at hfac
  have hpos : 0 < (U.relIndex S).factorization u := hu.factorization_pos_of_dvd hne hdvd
  simp at hfac
  omega

theorem FNI_tau13_core_fixed_sylow_regular_normalizer
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FTS_proper_subgroup_p_length_one.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FTS_tau_one_fixed_line_centralizer_unique.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FTS_tau_one_three_prime_normalizer_transfer.{u}) :
    _root_.CFSG.FeitThompson.Statements.FNI_tau13_core_fixed_sylow_regular_normalizer.{u} := by
  intro G _ _ hG M E E₁ E₂ E₃ hME hsplit p q P Q hp hPE₁ hPcard hq hQsyl hQne hQP hαβ hAC
    L hL hLnc hEL hNQL u U hu huC hUsyl hEU
  have hMc : IsCoatom M := hME.isCoatom
  have := hG.isSimpleGroup
  have hG2 : CFSG.FeitThompson.IsOddOrderMinimalSimple G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hG6 : Prep06.IsMinimalOddSimple G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hG7 : CFSG.FeitThompson.IsFTAmbient G :=
    ⟨hG.isSimpleGroup, hG.not_isMulCommutative, hG.odd_natCard, hG.isSolvable_of_ne_top⟩
  have hG9 : CFSG.FeitThompson.Prep09.IsMinimalSimpleOddOrder G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  obtain ⟨hHallOf, hHallG, hSM⟩ :=
    letI : Fintype G := Fintype.ofFinite G
    h₁ G hG2 M hMc
  have hHallM : IsHallPiSubgroup (sigmaPrimes M) ((sigmaCore M).subgroupOf M) := hHallOf.2
  have hEM : E ≤ M := hME.le
  have hE₃E : E₃ ≤ E := hsplit.le_E₃
  have hQE₃ : Q ≤ E₃ := hQsyl.le
  have hCeq : sigmaCore M ⊓ centralizer (Q : Set G) =
      sigmaCore M ⊓ centralizer (E₃ : Set G) :=
    FNI_tau_three_hall_fixed_centralizer h₄ G hG M E E₁ E₂ E₃ hME hsplit Q hQE₃ hQne
  have hUC : U ≤ sigmaCore M ⊓ centralizer (E₃ : Set G) := hUsyl.le
  have hUS : U ≤ sigmaCore M := hUC.trans inf_le_left
  have hUcentQ : U ≤ centralizer (Q : Set G) :=
    (hUC.trans inf_le_right).trans (centralizer_le (SetLike.coe_subset_coe.2 hQE₃))
  have hUM : U ≤ M := hUS.trans (sigmaCore_le M)
  have hUL : U ≤ L := hUcentQ.trans ((centralizer_le_normalizer _).trans hNQL)
  have hUcardC : Nat.card U =
      u ^ (Nat.card ↥(sigmaCore M ⊓ centralizer (E₃ : Set G) : Subgroup G)).factorization u :=
    (_root_.CFSG.FeitThompson.isSylowIn_iff_natCard hu hUsyl.le).1 hUsyl
  have hudvdU : u ∣ Nat.card U := by
    rw [hUcardC]
    exact dvd_pow_self u (hu.factorization_pos_of_dvd Nat.card_pos.ne' huC).ne'
  have hUne : U ≠ ⊥ := by
    intro h
    rw [h, Subgroup.card_bot] at hudvdU
    exact hu.one_lt.ne' (Nat.eq_one_of_dvd_one hudvdU)
  have hpp : p.Prime := prime_of_mem_tau1Primes hp
  have hPne : P ≠ ⊥ := by
    intro h
    rw [h, Subgroup.card_bot] at hPcard
    exact hpp.one_lt.ne' hPcard.symm
  by_cases huβ : u ∈ betaPrimes ↥M
  ·
    have hUβ : IsPiSubgroup (betaPrimes ↥M) U := isPiSubgroup_of_natCard_eq_pow hu hUcardC huβ
    have hB := isHallPiIn_betaCore h₂ hG6 hMc hHallM hSM
    have hBHall : IsHallPiSubgroup (betaPrimes ↥M) ((betaCore M).subgroupOf M) := by
      constructor
      · refine isPiSubgroup_iff.2 fun r hr => hB.2.1 r ?_
        rwa [natCard_subgroupOf (betaCore_le M)] at hr
      · intro r hr
        rw [index_subgroupOf] at hr
        exact hB.2.2 r hr
    have hAB : _root_.CFSG.FeitThompson.alphaCoreIn M = betaCore M := by
      rw [_root_.CFSG.FeitThompson.alphaCoreIn_eq, betaCore_eq_map_piCore, alphaCore_eq_piCore, hαβ]
    refine ⟨normalizer_le_of_isPiSubgroup_betaPrimes hG.not_isMulCommutative hG.odd_natCard
      hG.isSolvable_of_ne_top hMc hUM hUne hUβ, ?_⟩
    have hUA : U ≤ _root_.CFSG.FeitThompson.alphaCoreIn M := by
      rw [hAB]
      exact le_of_isHallPiSubgroup_subgroupOf (betaCore_le M) (le_normalizer_betaCore M)
        hBHall hUM hUβ
    refine le_bot_iff.1 ?_
    rw [← hAC]
    exact le_inf (inf_le_left.trans hUA) (inf_centralizer_le_centralizer_sup hUcentQ)
  ·
    obtain ⟨H, hHHall, hHcent⟩ := FTS_derived_complement_centralizes_beta_prime_hall h₁ h₂ G hG7
      M hMc E hEM hME.isInternalSemidirectProduct
    have hπ : u ∈ {r : ℕ | r.Prime ∧ r ∉ betaPrimes ↥M} := ⟨hu, huβ⟩
    have hHS : H ≤ sigmaCore M := hHHall.1
    have hHQ : H ≤ centralizer (Q : Set G) :=
      (le_centralizer_iff.1 (Subgroup.commutator_eq_bot_iff_le_centralizer.1 hHcent)).trans
        (centralizer_le (SetLike.coe_subset_coe.2 (hQE₃.trans hsplit.le_commutator_E₃)))
    have hHC : H ≤ sigmaCore M ⊓ centralizer (E₃ : Set G) := by
      rw [← hCeq]; exact le_inf hHS hHQ
    have hnd : ¬ u ∣ H.relIndex (sigmaCore M) := by
      intro hdvd
      refine hHHall.2.notMem_of_mem_primeFactors_index u ?_ hπ
      rw [index_subgroupOf]
      exact Nat.mem_primeFactors.2 ⟨hu, hdvd, by
        rw [← index_subgroupOf]; exact Subgroup.index_ne_zero_of_finite⟩
    have hUfull : Nat.card U = u ^ (Nat.card ↥(sigmaCore M)).factorization u := by
      rw [hUcardC, factorization_natCard_eq_of_not_dvd_relIndex hHC inf_le_left hnd]
    have huσ : u ∈ sigmaPrimes M := isPiSubgroup_iff.1 (isPiSubgroup_sigmaCore M) u
      (Nat.mem_primeFactors.2
        ⟨hu, hudvdU.trans (Subgroup.card_dvd_of_le hUS), Nat.card_pos.ne'⟩)
    have hndM : ¬ u ∣ U.relIndex M := by
      intro hdvd
      have hmul := Subgroup.relIndex_mul_relIndex U (sigmaCore M) M hUS (sigmaCore_le M)
      rcases (Nat.Prime.dvd_mul hu).1 (hmul ▸ hdvd) with h | h
      · exact not_dvd_relIndex_of_natCard_eq_pow hu hUS hUfull h
      · refine hHallM.notMem_of_mem_primeFactors_index u ?_ huσ
        rw [index_subgroupOf]
        exact Nat.mem_primeFactors.2 ⟨hu, h, by
          rw [← index_subgroupOf]; exact Subgroup.index_ne_zero_of_finite⟩
    have hcop : Nat.Coprime (Nat.card U) (U.relIndex M) := by
      rw [hUfull]
      exact Nat.Coprime.pow_left _ ((Nat.Prime.coprime_iff_not_dvd hu).2 hndM)
    refine ⟨normalizer_le_of_le_sigmaCore hUne hUS hcop, ?_⟩
    by_contra hCU
    have hdvdcard : Nat.card ↥(U ⊓ centralizer (P : Set G) : Subgroup G) ∣
        u ^ (Nat.card ↥(sigmaCore M)).factorization u :=
      hUfull ▸ Subgroup.card_dvd_of_le inf_le_left
    obtain ⟨j, -, hjeq⟩ := (Nat.dvd_prime_pow hu).1 hdvdcard
    have hjpos : j ≠ 0 := by
      intro h
      rw [h, pow_zero] at hjeq
      exact hCU (Subgroup.card_eq_one.1 hjeq)
    have hudvd : u ∣ Nat.card ↥(U ⊓ centralizer (P : Set G) : Subgroup G) := by
      rw [hjeq]; exact dvd_pow_self u hjpos
    obtain ⟨x, hx, hxord⟩ := exists_mem_orderOf_eq_of_dvd hu hudvd
    have hXcard : Nat.card (zpowers x) = u := by rw [Nat.card_zpowers, hxord]
    have hXle : zpowers x ≤ U ⊓ centralizer (P : Set G) := zpowers_le.2 hx
    have hXcent : zpowers x ≤
        CFSG.FeitThompson.Prep09.centIn (sigmaCore M) (P : Set G) := by
      rw [CFSG.FeitThompson.Prep09.centIn_def]
      exact le_inf ((hXle.trans inf_le_left).trans hUS) (hXle.trans inf_le_right)
    obtain ⟨-, hsyl⟩ := h₃ G hG9 M hMc E hEM hME.isInternalSemidirectProduct E₁ hsplit.le_E₁
      hsplit.isHall_E₁ P hPE₁ hPne u hu (zpowers x) hXcent hXcard
    have : Fact u.Prime := ⟨hu⟩
    have hcardsub : Nat.card ↥(U.subgroupOf (sigmaCore M)) =
        u ^ (Nat.card ↥(sigmaCore M)).factorization u := by
      rw [natCard_subgroupOf hUS, hUfull]
    have huniq := hsyl (Sylow.ofCard (U.subgroupOf (sigmaCore M)) hcardsub)
    rw [Sylow.coe_ofCard, Subgroup.map_subgroupOf_eq_of_le hUS] at huniq
    exact hLnc 1 (by rw [_root_.CFSG.FeitThompson.conjSubgroup_one]
                     exact (huniq.eq_of_isCoatom hL hUL).symm)

end

end CFSG.FeitThompson.Proofs
