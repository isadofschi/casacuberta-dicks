/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/SharedRankTwoDerivedFactorAlpha.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.AlphaPrimesOfAFiniteGroup
public import CFSG.FeitThompson.Definitions.ConventionForPLengthAtMostOne
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.LocalComplementaryPrimeConstraint
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawFittingSubgroupConstruction
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
import CFSG.FeitThompson.Foundations.NilpotentSylowNormalCharacteristic
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
import CFSG.FeitThompson.Foundations.SylowNormalizerSelfNormalizing
import CFSG.FeitThompson.Local.AbelianSylowNormalPrimeCentralizerFitting
import CFSG.FeitThompson.Local.AlphaCoreNormalHall
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimeDerivedComplement
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
import CFSG.FeitThompson.Local.CentralSylowFixedFreeCycle
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FittingOverlapPrimeCoreNoncyclic
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.InvariantControlUniqueMaximalOvergroup
import CFSG.FeitThompson.Local.KappaFixedPrimeCentralizerSylowUnique
import CFSG.FeitThompson.Local.LowRankFittingDerivedNilpotent
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
import CFSG.FeitThompson.Local.MinimalSimpleProperSubgroupPLengthOne
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NilpotentDerivedNormalizerFactorization
import CFSG.FeitThompson.Local.NormalComplementDerivedIntersection
import CFSG.FeitThompson.Local.NormalComplementSylowDerivedIntersection
import CFSG.FeitThompson.Local.PElementNormalSubgroupPLength
import CFSG.FeitThompson.Local.PLengthOneNarrowSylowNormalComplement
import CFSG.FeitThompson.Local.PLengthOneNormalComplementElementSubgroup
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
import CFSG.FeitThompson.Local.PLengthOneSubgroupInheritance
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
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
import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
import CFSG.FeitThompson.Statements.SignalizerTypeStatements
public import CFSG.FeitThompson.Statements.TypeIIIIVExclusionStatements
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

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open CFSG.FeitThompson _root_.Subgroup Pointwise

universe u

variable {G : Type u} [Group G]

theorem le_normalizer_commutator (M : Subgroup G) :
    M ≤ normalizer ((⁅M, M⁆ : Subgroup G) : Set G) :=
  (Subgroup.normal_subgroupOf_iff_le_normalizer (commutator_le_self M)).1
    (by rw [← commutator_eq_subgroupOf_commutator]; infer_instance)

theorem map_pComplCore_commutatorEquiv [Finite G] (p : ℕ) (M : Subgroup G) :
    (pComplCore p ↥(_root_.commutator ↥M)).map (commutatorEquiv M : _ →* _)
      = pComplCore p ↥(⁅M, M⁆ : Subgroup G) := by
  rw [pComplCore_eq_piCore, pComplCore_eq_piCore, map_piCore_of_mulEquiv]

theorem pComplCoreIn_commutator_le [Finite G] (p : ℕ) (M : Subgroup G) :
    _root_.CFSG.FeitThompson.pComplCoreIn p (⁅M, M⁆ : Subgroup G) ≤ M :=
  (_root_.CFSG.FeitThompson.pComplCoreIn_le p _).trans (commutator_le_self M)

theorem le_normalizer_pComplCoreIn_commutator [Finite G] (p : ℕ) (M : Subgroup G) :
    M ≤ normalizer
      ((_root_.CFSG.FeitThompson.pComplCoreIn p (⁅M, M⁆ : Subgroup G) : Subgroup G) : Set G) := by
  rw [_root_.CFSG.FeitThompson.pComplCoreIn_eq]
  exact le_normalizer_map_subtype_of_characteristic _ (le_normalizer_commutator M)

theorem not_dvd_natCard_pComplCoreIn_commutator [Finite G] {p : ℕ} (hp : p.Prime)
    (M : Subgroup G) :
    ¬ p ∣ Nat.card ↥(_root_.CFSG.FeitThompson.pComplCoreIn p (⁅M, M⁆ : Subgroup G)) := by
  rw [_root_.CFSG.FeitThompson.pComplCoreIn_eq, Subgroup.card_subtype]
  exact not_dvd_natCard_pComplCore hp _

theorem mem_sigmaPrimes_of_not_isMulCommutative
    (h₂ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_sylow.{u})
    [Finite G] (hG : _root_.CFSG.FeitThompson.IsOddSimpleMinimal G)
    {p : ℕ} {M R : Subgroup G} (hM : IsCoatom M) (hp : p.Prime) (hRM : R ≤ M)
    (hRcard : Nat.card ↥R = p ^ (Nat.card G).factorization p)
    (hrank : elementaryAbelianPRank p ↥R = 2) (hRab : ¬ IsMulCommutative ↥R) :
    p ∈ sigmaPrimes M := by
  by_contra hpσ
  obtain ⟨A₀, ⟨e⟩⟩ := mem_elementaryAbelianRanks.1
    (show 2 ∈ elementaryAbelianRanks p ↥R by
      rw [← hrank]; exact elementaryAbelianPRank_mem_elementaryAbelianRanks hp.one_lt)
  have hplane : _root_.CFSG.FeitThompson.IsElementaryAbelianPlane p (A₀.map R.subtype) :=
    ⟨(A₀.equivMapOfInjective R.subtype R.subtype_injective).symm.trans e⟩
  obtain ⟨-, -, hsyl, -⟩ := h₂ G hG p M (A₀.map R.subtype)
    ⟨hM, hp, hpσ, (Subgroup.map_subtype_le _).trans hRM, hplane⟩
  exact hRab (hsyl R ((_root_.CFSG.FeitThompson.isSylowIn_iff_natCard hp hRM).2
    (natCard_eq_pow_factorization_of_le hp hRM hRcard))).1

theorem commutator_le_pComplCoreIn_sup [Finite G] [IsSimpleGroup G] {p : ℕ}
    (hp : p.Prime) (hpodd : Odd p) (hodd : Odd (Nat.card G))
    (hna : ¬ IsMulCommutative G) (hsolv : ∀ Y : Subgroup G, Y ≠ ⊤ → Group.IsSolvable ↥Y)
    {M R : Subgroup G} (hM : IsCoatom M) (hRM' : R ≤ (⁅M, M⁆ : Subgroup G))
    (hRcard : Nat.card ↥R = p ^ (Nat.card G).factorization p)
    (hrank : elementaryAbelianPRank p ↥R = 2) :
    (⁅M, M⁆ : Subgroup G) ≤ _root_.CFSG.FeitThompson.pComplCoreIn p (⁅M, M⁆ : Subgroup G) ⊔ R := by
  have := Fact.mk hp
  have hsolvM : Group.IsSolvable ↥M := hsolv M hM.1
  have hRM : R ≤ M := hRM'.trans (commutator_le_self M)
  have hoddM : Odd (Nat.card ↥M) := hodd.of_dvd_nat M.card_subgroup_dvd_card
  have hPcard : Nat.card ↥(R.subgroupOf M) = p ^ (Nat.card ↥M).factorization p :=
    natCard_subgroupOf_eq_pow_factorization hRcard hRM
  have hnarrow : IsPNarrow p ↥(R.subgroupOf M) :=
    isPNarrow_of_elementaryAbelianPRank_le_two (by
      rw [elementaryAbelianPRank_eq_of_mulEquiv hp.one_lt (subgroupOfEquivOfLe hRM), hrank])
  have hlen : HasPLengthLeOne p ↥M := hasPLengthLeOne_of_ne_top hna hodd hsolv hM.1 hp
  have h := isNormalPComplement_pComplCore_commutator_of_card (X := ↥M) hp hpodd hoddM
    hPcard hnarrow hlen
  have h' : IsNormalPComplement p (pComplCore p ↥(⁅M, M⁆ : Subgroup G)) := by
    have := h.map_mulEquiv (commutatorEquiv M)
    rwa [map_pComplCore_commutatorEquiv] at this
  obtain ⟨n, hn⟩ := h'.exists_index_eq_pow
  have hKcard : Nat.card ↥(R.subgroupOf (⁅M, M⁆ : Subgroup G))
      = p ^ (Nat.card ↥(⁅M, M⁆ : Subgroup G)).factorization p :=
    natCard_subgroupOf_eq_pow_factorization hRcard hRM'
  have hsup := sup_sylow_eq_top hp h'.not_dvd_natCard hn (Sylow.ofCard _ hKcard)
  have hmap := congrArg (Subgroup.map (⁅M, M⁆ : Subgroup G).subtype) hsup
  rw [Subgroup.map_sup, Sylow.coe_ofCard, Subgroup.map_subgroupOf_eq_of_le hRM',
    map_top_subtype] at hmap
  rw [_root_.CFSG.FeitThompson.pComplCoreIn_eq]
  exact hmap.ge

theorem alphaCoreIn_ne_bot_of_ne [Finite G] [IsSimpleGroup G] {p : ℕ}
    (hp : p.Prime) (hodd : Odd (Nat.card G)) (hna : ¬ IsMulCommutative G)
    (hsolv : ∀ Y : Subgroup G, Y ≠ ⊤ → Group.IsSolvable ↥Y)
    {M T R : Subgroup G} (hM : IsCoatom M) (hT : IsCoatom T) (hMT : M ≠ T)
    (hRM' : R ≤ (⁅M, M⁆ : Subgroup G))
    (hRcard : Nat.card ↥R = p ^ (Nat.card G).factorization p)
    (hNR : normalizer (R : Set G) ≤ M ⊓ T) : _root_.CFSG.FeitThompson.alphaCoreIn M ≠ ⊥ := by
  have := Fact.mk hp
  have hsolvM : Group.IsSolvable ↥M := hsolv M hM.1
  intro hB
  rw [_root_.CFSG.FeitThompson.alphaCoreIn_eq, Subgroup.map_eq_bot_iff_of_injective _
    M.subtype_injective] at hB
  have hhall := isHallSubgroup_alphaCore hna hodd hsolv hM
  rw [hB] at hhall
  have hindex := isPiNumber_iff.1 hhall.index
  rw [Subgroup.index_bot] at hindex
  have hα : ∀ q : ℕ, q.Prime → elementaryAbelianPRank q ↥M ≤ 2 := by
    intro q hq
    by_contra hcon
    have hmem : q ∈ alphaPrimes ↥M := mem_alphaPrimes.2 ⟨hq, by omega⟩
    have hqdvd : q ∣ Nat.card ↥M := (one_le_elementaryAbelianPRank_iff hq).1 (by omega)
    exact hindex q (Nat.mem_primeFactors.2 ⟨hq, hqdvd, Nat.card_pos.ne'⟩) hmem
  have hoddM : Odd (Nat.card ↥M) := hodd.of_dvd_nat M.card_subgroup_dvd_card
  have hrank : ∀ q : ℕ, q.Prime → elementaryAbelianPRank q ↥(fittingRaw ↥M) ≤ 2 := fun q hq =>
    le_trans (elementaryAbelianPRank_le_of_injective hq.one_lt
      (fittingRaw ↥M).subtype_injective) (hα q hq)
  have hnil : Group.IsNilpotent ↥(_root_.commutator ↥M) := isNilpotent_commutator hoddM hrank
  have hnil' : Group.IsNilpotent ↥(⁅M, M⁆ : Subgroup G) :=
    Group.nilpotent_of_mulEquiv (_h := hnil) (commutatorEquiv M)
  have hKcard : Nat.card ↥(R.subgroupOf (⁅M, M⁆ : Subgroup G))
      = p ^ (Nat.card ↥(⁅M, M⁆ : Subgroup G)).factorization p :=
    natCard_subgroupOf_eq_pow_factorization hRcard hRM'
  have hchar : (R.subgroupOf (⁅M, M⁆ : Subgroup G)).Characteristic :=
    characteristic_of_natCard_eq_pow_factorization hKcard
  have hMnormR : M ≤ normalizer (R : Set G) := by
    have h1 := normalizer_le_normalizer_map_subtype (⁅M, M⁆ : Subgroup G)
      (R.subgroupOf (⁅M, M⁆ : Subgroup G))
    rw [Subgroup.map_subgroupOf_eq_of_le hRM'] at h1
    exact le_trans (le_normalizer_commutator M) h1
  have hMTle : M ≤ T := (hMnormR.trans hNR).trans inf_le_right
  rcases lt_or_eq_of_le hMTle with h | h
  · exact hT.1 (hM.2 T h)
  · exact hMT h

theorem FNI_shared_rank_two_derived_factor_and_alpha
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_sylow.{u}) :
    _root_.CFSG.FeitThompson.Statements.FNI_shared_rank_two_derived_factor_and_alpha.{u} := by
  intro G _ _ hG p M T R hM hT hMT hp hpodd hRMT hRab hRsyl hrank hNR
  have hsimple := hG.isSimpleGroup
  have := Fact.mk hp
  have hRM : R ≤ M := hRMT.trans inf_le_left
  have hRcard : Nat.card ↥R = p ^ (Nat.card G).factorization p :=
    (_root_.CFSG.FeitThompson.isSylowSubgroup_iff_natCard hp).1 hRsyl
  have hpσ : p ∈ sigmaPrimes M :=
    mem_sigmaPrimes_of_not_isMulCommutative h₂ hG hM hp hRM hRcard hrank hRab
  obtain ⟨hHallOf, -, hSle⟩ :=
    haveI : Fintype G := Fintype.ofFinite G
    h₁ G ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩ M hM
  have hRS : R ≤ sigmaCore M :=
    le_sigmaCore_of_isPiSubgroup_of_isHallPiSubgroup hHallOf.2 hRM
      (isPiSubgroup_of_natCard_eq_pow hp hRcard hpσ)
  have hRM' : R ≤ (⁅M, M⁆ : Subgroup G) := hRS.trans hSle
  refine ⟨pComplCoreIn_commutator_le p M, le_normalizer_pComplCoreIn_commutator p M,
    not_dvd_natCard_pComplCoreIn_commutator hp M, ?_,
    alphaCoreIn_ne_bot_of_ne hp hG.odd_natCard hG.not_isMulCommutative hG.isSolvable_of_ne_top
      hM hT hMT hRM' hRcard hNR⟩
  set D : Subgroup G := _root_.CFSG.FeitThompson.pComplCoreIn p (⁅M, M⁆ : Subgroup G) with hDdef
  have hDR : (⁅M, M⁆ : Subgroup G) ≤ D ⊔ R :=
    commutator_le_pComplCoreIn_sup hp hpodd hG.odd_natCard hG.not_isMulCommutative
      hG.isSolvable_of_ne_top hM hRM' hRcard hrank
  have hfrat : M ≤ (⁅M, M⁆ : Subgroup G) ⊔ normalizer (R : Set G) :=
    le_sup_normalizer_of_le_normalizer hp (commutator_le_self M) (le_normalizer_commutator M)
      hRM' (natCard_eq_pow_factorization_of_le hp hRM hRcard)
  have hMle : M ≤ D ⊔ (M ⊓ T) := by
    refine hfrat.trans (sup_le (hDR.trans (sup_le le_sup_left ?_)) (le_trans hNR le_sup_right))
    exact le_trans (le_trans Subgroup.le_normalizer hNR) le_sup_right
  have hMeq : D ⊔ (M ⊓ T) = M :=
    le_antisymm (sup_le (hDdef ▸ pComplCoreIn_commutator_le p M) inf_le_left) hMle
  have hcoe : ((D ⊔ (M ⊓ T) : Subgroup G) : Set G)
      = (D : Set G) * ((M ⊓ T : Subgroup G) : Set G) :=
    Subgroup.coe_mul_of_right_le_normalizer_left D (M ⊓ T)
      (inf_le_left.trans (hDdef ▸ le_normalizer_pComplCoreIn_commutator p M))
  rwa [hMeq] at hcoe

end

end CFSG.FeitThompson.Proofs
