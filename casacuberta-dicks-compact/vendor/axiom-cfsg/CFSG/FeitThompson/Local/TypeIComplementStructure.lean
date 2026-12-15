/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/TypeIComplementStructure.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.KappaPrimes
public import CFSG.FeitThompson.Definitions.LocalTypeI
public import CFSG.FeitThompson.Definitions.LocalTypesIIThroughV
public import CFSG.FeitThompson.Definitions.MaximumElementaryAbelianPrimeRank
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TauTwoPrimes
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
import CFSG.FeitThompson.Local.AbelianHallTauTwoControlsCentralizers
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
import CFSG.FeitThompson.Local.CriticalSubgroupFixedLine
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.HallCutoffPrimeTorsionNormal
import CFSG.FeitThompson.Local.HallTauTwoSubgroupsAbelian
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NoSigmaKappaPrimesRankTwoPrimes
import CFSG.FeitThompson.Local.NonabelianAmbientNormalHallFreeComplement
import CFSG.FeitThompson.Local.OutsideSigmaKappaSylowCoreNilpotent
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.Local.TwoBetaFixedCoresHallPosition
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
public import CFSG.FeitThompson.Representations.ProductCharactersFullBasis
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import CFSG.FeitThompson.Statements.SignalizerTypeStatements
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

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup Pointwise CFSG.FeitThompson
open CFSG.FeitThompson.Prep09

universe u

variable {G : Type*} [Group G]

private theorem natCard_subgroupOf_of_le_aux {H K : Subgroup G} (h : H ≤ K) :
    Nat.card ↥(H.subgroupOf K) = Nat.card ↥H :=
  Nat.card_congr (Subgroup.subgroupOfEquivOfLe h).toEquiv

theorem maxElementaryAbelianPRank_le_of_isPGroup {p n : ℕ} {Q : Type*} [Group Q] [Finite Q]
    (hp : p.Prime) (hQ : IsPGroup p Q) (h : elementaryAbelianPRank p Q ≤ n) :
    maxElementaryAbelianPRank Q ≤ n := by
  have hfp : Fact p.Prime := ⟨hp⟩
  obtain ⟨k, hk⟩ := hQ.exists_card_eq
  refine maxElementaryAbelianPRank_le fun d hd => ?_
  obtain ⟨q, hq, hd⟩ := mem_elementaryAbelianPrimeRanks.1 hd
  rcases Nat.eq_zero_or_pos d with rfl | hd0
  · exact Nat.zero_le _
  · obtain ⟨A, hA⟩ := exists_subgroup_card_eq_of_mem_elementaryAbelianRanks hd
    have hdvd : q ∣ Nat.card Q :=
      (dvd_pow_self q (by omega)).trans (hA ▸ A.card_subgroup_dvd_card)
    have hqp : q = p := by
      rw [hk] at hdvd
      exact (Nat.prime_dvd_prime_iff_eq hq hp).1 (hq.dvd_of_dvd_pow hdvd)
    subst hqp
    exact (le_elementaryAbelianPRank hq.one_lt hd).trans h

theorem FTS_type_I_complement_structure
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_complement_normalizer.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_core_disjoint.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₅ : _root_.CFSG.FeitThompson.Statements.FPL_global_sylow_normalizer_derived.{u})
    (h₆ : _root_.CFSG.FeitThompson.Statements.FPL_low_rank_sylow_central_product.{u})
    (h₇ : _root_.CFSG.FeitThompson.Statements.FTS_nonunique_line_centralizer_bounds.{u})
    (h₈ : _root_.CFSG.FeitThompson.Statements.FTS_proper_subgroup_p_length_one.{u})
    (h₉ : _root_.CFSG.FeitThompson.Statements.FTS_type_I_core_kappa_identity.{u}) :
    _root_.CFSG.FeitThompson.Statements.FTS_type_I_complement_structure.{u} := by
  intro G _ _ hG M hM hMI U hUcompl
  have hsimple : IsSimpleGroup G := hG.isSimpleGroup
  have _inst : Fintype G := Fintype.ofFinite G
  have hG4 : CFSG.FeitThompson.IsOddSimpleMinimal G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hG2 : CFSG.FeitThompson.IsOddOrderMinimalSimple G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hG6 : _root_.CFSG.FeitThompson.Prep06.IsMinimalOddSimple G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  obtain ⟨hκ, hHS, hUσ⟩ := h₉ G hG M hM hMI
  obtain ⟨hUM, hprod0, hinf0⟩ := hUcompl
  have hprod : (sigmaCore M : Set G) * (U : Set G) = (M : Set G) := by rw [← hHS]; exact hprod0
  have hinf : sigmaCore M ⊓ U = ⊥ := by rw [← hHS]; exact hinf0
  have hSM : sigmaCore M ≤ M := (isGreatest_sigmaCore M).1.1
  have hSpi : ∀ s ∈ (Nat.card ↥(sigmaCore M)).primeFactors, s ∈ sigmaPrimes M :=
    isPiSubgroup_iff.1 (isGreatest_sigmaCore M).1.2.2
  have hsup : sigmaCore M ⊔ U = M := by
    refine le_antisymm (sup_le hSM hUM) fun x hx => ?_
    have hx' : x ∈ (sigmaCore M : Set G) * (U : Set G) := by rw [hprod]; exact hx
    obtain ⟨a, ha, b, hb, rfl⟩ := hx'
    exact mul_mem (Subgroup.mem_sup_left ha) (Subgroup.mem_sup_right hb)
  have hsemi : FreeCore.IsInternalSemidirectProduct M (sigmaCore M) U :=
    ⟨hsup, le_normalizer_sigmaCore M, disjoint_iff.2 hinf⟩
  have hUne : U ≠ ⊤ := fun h => hM.1 (top_le_iff.1 (h ▸ hUM))
  have hUsolv : Group.IsSolvable ↥U := hG.isSolvable_of_ne_top U hUne
  have hUσ' : ∀ s : ℕ, s.Prime → s ∣ Nat.card ↥U → s ∉ sigmaPrimes M := fun s hs hsU =>
    hUσ U ⟨hUM, hprod0, hinf0⟩ s (Nat.mem_primeFactors.2 ⟨hs, hsU, Nat.card_pos.ne'⟩)
  refine ⟨?_, ?_⟩
  ·
    intro p hp P
    have hfp : Fact p.Prime := ⟨hp⟩
    have hequiv : ↥(P : Subgroup ↥U) ≃* ↥((P : Subgroup ↥U).map U.subtype) :=
      Subgroup.equivMapOfInjective _ _ U.subtype_injective
    have hQU : (P : Subgroup ↥U).map U.subtype ≤ U := Subgroup.map_subtype_le _
    have hQM : (P : Subgroup ↥U).map U.subtype ≤ M := hQU.trans hUM
    have hQpg : IsPGroup p ↥((P : Subgroup ↥U).map U.subtype) := P.isPGroup.of_equiv hequiv
    have hQcard : Nat.card ↥((P : Subgroup ↥U).map U.subtype)
        = p ^ (Nat.card ↥U).factorization p := by
      rw [Subgroup.card_subtype, P.card_eq_multiplicity]
    by_cases hpU : p ∣ Nat.card ↥U
    · have hpσ : p ∉ sigmaPrimes M := hUσ' p hp hpU
      have hpodd : Odd p := by
        rcases hp.eq_two_or_odd with h | h
        · exfalso
          have h1 : Nat.card G % 2 = 1 := Nat.odd_iff.1 hG.odd_natCard
          obtain ⟨c, hc⟩ := (h ▸ hpU : (2 : ℕ) ∣ Nat.card ↥U).trans
            (Subgroup.card_subgroup_dvd_card U)
          omega
        · exact Nat.odd_iff.2 h
      have hpS : ¬ p ∣ Nat.card ↥(sigmaCore M) := fun hdvd =>
        hpσ (hSpi p (Nat.mem_primeFactors.2 ⟨hp, hdvd, Nat.card_pos.ne'⟩))
      have hfact : (Nat.card ↥M).factorization p = (Nat.card ↥U).factorization p := by
        rw [hsemi.natCard_eq_mul, Nat.factorization_mul Nat.card_pos.ne' Nat.card_pos.ne']
        simp [Nat.factorization_eq_zero_of_not_dvd hpS]
      have hQsyl : _root_.CFSG.FeitThompson.IsSylowIn p M
          ((P : Subgroup ↥U).map U.subtype) :=
        (_root_.CFSG.FeitThompson.isSylowIn_iff_natCard hp hQM).2 (by rw [hQcard, hfact])
      have key : IsMulCommutative ↥((P : Subgroup ↥U).map U.subtype) ∧
          elementaryAbelianPRank p ↥((P : Subgroup ↥U).map U.subtype) ≤ 2 := by
        by_cases hr2 : 2 ≤ elementaryAbelianPRank p ↥((P : Subgroup ↥U).map U.subtype)
        ·
          obtain ⟨A, hAQ, hAplane⟩ := exists_isElementaryAbelianPlane_le hp hr2
          obtain ⟨e⟩ := hAplane
          have hos : _root_.CFSG.FeitThompson.IsOutsideSigmaPlane p M A :=
            ⟨hM, hp, hpσ, hAQ.trans hQM, ⟨e⟩⟩
          have hsyl := h₄ G hG4 p M A hos
          refine ⟨(hsyl.2.2.1 _ hQsyl).1, ?_⟩
          have hle := elementaryAbelianPRank_le_of_le (p := p) hp.one_lt hQM
          rw [hsyl.1] at hle
          exact hle
        ·
          have hr1 : elementaryAbelianPRank p ↥((P : Subgroup ↥U).map U.subtype) ≤ 1 := by
            omega
          have hcyc : IsCyclic ↥((P : Subgroup ↥U).map U.subtype) :=
            isCyclic_of_elementaryAbelianPRank_le_one hp hpodd hQpg hr1
          exact ⟨IsCyclic.isMulCommutative, by omega⟩
      refine ⟨isMulCommutative_of_map_subtype key.1, ?_⟩
      rw [maxElementaryAbelianPRank_eq_of_mulEquiv hequiv]
      exact maxElementaryAbelianPRank_le_of_isPGroup hp hQpg key.2
    ·
      have hcard1 : Nat.card ↥(P : Subgroup ↥U) = 1 := by
        rw [P.card_eq_multiplicity, Nat.factorization_eq_zero_of_not_dvd hpU, pow_zero]
      have hss : Subsingleton ↥(P : Subgroup ↥U) := (Nat.card_eq_one_iff_unique.1 hcard1).1
      refine ⟨IsMulCommutative.of_comm fun a b => Subsingleton.elim _ _, ?_⟩
      rw [(maxElementaryAbelianPRank_eq_zero_iff _).2 hss]
      omega
  ·
    intro X hXU hXbot hXc
    rw [centIn_def, hHS] at hXc
    have hXM : X ≤ M := hXU.trans hUM
    have hXdvd : Nat.card ↥X ∣ Nat.card ↥U := Subgroup.card_dvd_of_le hXU
    have hXsk : ∀ r ∈ (Nat.card ↥X).primeFactors, r ∉ sigmaPrimes M ∪ kappaPrimes M := by
      intro r hr
      have hrp : r.Prime := Nat.prime_of_mem_primeFactors hr
      have hrU : r ∣ Nat.card ↥U := (Nat.dvd_of_mem_primeFactors hr).trans hXdvd
      simp only [Set.mem_union, not_or]
      exact ⟨hUσ' r hrp hrU, by rw [hκ]; exact Set.notMem_empty r⟩
    have hXpi : IsPiSubgroup (tauTwoPrimes M) X :=
      isPiSubgroup_iff.2 fun s hs => primeFactors_subset_tauTwoPrimes hG.not_isMulCommutative
        hG.odd_natCard hG.isSolvable_of_ne_top hM hXM hXsk hXc (Finset.mem_coe.2 hs)
    obtain ⟨E₂, hE₂hall, hXE₂⟩ :=
      exists_isHallPiSubgroupOf_ge_of_isPiSubgroup (X := U) (U := X) hUsolv hXU hXpi
    have hE₂ab : IsMulCommutative ↥E₂ :=
      FBG_tau_two_hall_abelian h₁ h₂ h₄ h₅ h₆ h₇ h₈ G hG2 M hM U hsemi E₂ hE₂hall
    have hE₂in : _root_.CFSG.FeitThompson.Prep06.IsHallPiIn (tauTwoPrimes M) E₂ U := by
      refine ⟨hE₂hall.1, fun s hs => ?_, fun s hs => ?_⟩
      · exact (isHallPiSubgroup_iff.1 hE₂hall.2).1 s
          (by rw [natCard_subgroupOf_of_le_aux hE₂hall.1]; exact hs)
      · exact (isHallPiSubgroup_iff.1 hE₂hall.2).2 s hs
    obtain ⟨hCle, huniq⟩ := FTS_abelian_rank_two_hall_centralizer_uniqueness h₃ G hG6 M U E₂
      hM hUM hsup hinf hE₂hall.1 hE₂ab hE₂in X hXE₂ hXbot hXc
    exact ⟨hCle, fun T hT hTle => huniq.eq_of_isCoatom hT hTle⟩

end

end CFSG.FeitThompson.Proofs
