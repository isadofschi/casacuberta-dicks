/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/KappaNormalizerReflection.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.AlphaPrimesOfAFiniteGroup
public import CFSG.FeitThompson.Definitions.DadeData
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
public import CFSG.FeitThompson.Foundations.PiSubgroupInHallSolvable
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AlphaPrimesInSigmaPrimes
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CharacteristicCriticalSubgroup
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
import CFSG.FeitThompson.Local.KappaFixedPrimeCentralizerSylowUnique
import CFSG.FeitThompson.Local.KappaPrimeLineFixedEquivalence
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
import CFSG.FeitThompson.Local.PComplementQuotientSylowRank
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SigmaHallCentralizerExcludesKappa
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.Local.TauTwoSubgroupCentralizerUnique
import CFSG.FeitThompson.Local.ThreePrimeComplementDecomposition
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.OddOrder.SigmaPrimesWellDefined
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import CFSG.FeitThompson.Statements.SignalizerTypeStatements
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

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup

variable {G : Type*} [Group G] {q : ℕ}

theorem sigmaPrimes_map_conj [Finite G] (M : Subgroup G) (g : G) :
    sigmaPrimes (M.map (MulAut.conj g : G →* G)) = sigmaPrimes M := by
  have h := sigmaPrimes_conj_smul M g
  rwa [Subgroup.pointwise_smul_def] at h

theorem sigmaPrimes_prep09_conjSub [Finite G] (M : Subgroup G) (g : G) :
    sigmaPrimes (CFSG.FeitThompson.Prep09.conjSub g M) = sigmaPrimes M :=
  sigmaPrimes_map_conj M g⁻¹

theorem sigmaPrimes_prep03_conjSub [Finite G] (M : Subgroup G) (g : G) :
    sigmaPrimes (CFSG.FeitThompson.Prep03.conjSub M g) = sigmaPrimes M :=
  sigmaPrimes_map_conj M g⁻¹

theorem elementaryAbelianPRank_le_two_of_notMem_sigmaPrimes [Finite G] [IsSimpleGroup G]
    (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ Y : Subgroup G, Y ≠ ⊤ → Group.IsSolvable ↥Y) {T : Subgroup G} (hT : IsCoatom T)
    (hq : q.Prime) (hqσ : q ∉ sigmaPrimes T) : elementaryAbelianPRank q ↥T ≤ 2 := by
  by_contra h
  exact hqσ (alphaPrimes_subset_sigmaPrimes hna hodd hsolv hT (mem_alphaPrimes.2 ⟨hq, by omega⟩))

theorem exists_isCyclic_sylow_of_elementaryAbelianPRank_le_one [Finite G] (T : Subgroup G)
    (hq : q.Prime) (hodd : Odd q) (hrank : elementaryAbelianPRank q ↥T ≤ 1) :
    ∃ S : Sylow q ↥T, IsCyclic ((S : Subgroup ↥T).map T.subtype : Subgroup G) := by
  have : Fact q.Prime := ⟨hq⟩
  obtain ⟨S⟩ : Nonempty (Sylow q ↥T) := inferInstance
  refine ⟨S, (isCyclic_map_subtype_iff _).2 ?_⟩
  refine isCyclic_of_elementaryAbelianPRank_le_one hq hodd S.isPGroup ?_
  rwa [elementaryAbelianPRank_eq_of_natCard_eq_pow_factorization hq S.card_eq_multiplicity]

end

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

public section

open _root_.Subgroup CFSG.FeitThompson
open CFSG.FeitThompson
open CFSG.FeitThompson.Prep03

universe u

theorem FNI_kappa_normalizer_reflection
    (h₁ : Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : Statements.FBG_tau_two_hall_abelian.{u})
    (h₃ : Statements.FNI_kappa_normalizer_centralizer_structure.{u})
    (h₄ : Statements.FNI_kappa_semiprime_complement_existence.{u})
    (h₅ : Statements.FNI_outside_sigma_plane_core_disjoint.{u})
    (h₆ : Statements.FTS_sigma_prime_separation.{u})
    (h₇ : Statements.FTS_tau_one_fixed_line_centralizer_unique.{u}) :
    Statements.FNI_kappa_normalizer_reflection.{u} := by
  intro G _ _ M K A Z hsetup X T hXK hXp hT hNXT
  have hamb := hsetup.ambient
  have hM := hsetup.isCoatom
  have hKH := hsetup.isHall_K
  have hAeq := hsetup.A_eq
  have hZeq := hsetup.Z_eq
  have hsimple := hamb.isSimpleGroup
  have hsolv := hamb.forall_isSolvable
  have hodd := hamb.odd_natCard
  have hna := hamb.not_isMulCommutative
  have hmin : Prep09.IsMinimalSimpleOddOrder G := ⟨hodd, hsimple, hna, hsolv⟩
  obtain ⟨hdir, -, hprimeX⟩ := h₃ G M K A Z hsetup
  obtain ⟨-, hNeq, hXS⟩ := hprimeX X hXK hXp
  have hXT : X ≤ sigmaCore T := hXS T hT hNXT
  have hZT : Z ≤ T := by
    rw [hZeq, hdir.2.2.1, ← hNeq]
    exact le_trans inf_le_left hNXT
  have hpT : Nat.card ↥X ∈ sigmaPrimes T :=
    isPiSubgroup_iff.1 (isPiSubgroup_sigmaCore T) _
      (Nat.mem_primeFactors.2 ⟨hXp, Subgroup.card_dvd_of_le hXT, Nat.card_pos.ne'⟩)
  have hpκM : Nat.card ↥X ∈ kappaPrimes M :=
    hKH.2.1 _ (Nat.mem_primeFactors.2 ⟨hXp, Subgroup.card_dvd_of_le hXK, Nat.card_pos.ne'⟩)
  have hpM : Nat.card ↥X ∉ sigmaPrimes M := notMem_sigmaPrimes_of_mem_kappaPrimes hpκM
  have hnc : ¬ ∃ g : G, conjSub T g = M := by
    rintro ⟨g, hg⟩
    exact hpM (hg ▸ (sigmaPrimes_prep03_conjSub T g).symm ▸ hpT)
  have hdisj : sigmaPrimes M ∩ sigmaPrimes T = ∅ := by
    refine h₆ G hmin M T hM hT fun g hg => hpM ?_
    rw [hg, sigmaPrimes_prep09_conjSub] at hpT
    exact hpT
  have hAS : A ≤ sigmaCore M := by rw [hAeq]; exact inf_le_left
  have hAC : A ≤ Subgroup.centralizer (K : Set G) := by rw [hAeq]; exact inf_le_right
  have hKC : K ≤ Subgroup.centralizer (A : Set G) := Subgroup.le_centralizer_iff.1 hAC
  have hAZ : A ≤ Z := by rw [hZeq]; exact le_sup_right
  have hAT : A ≤ T := hAZ.trans hZT
  obtain ⟨hAbot, hcentA, -⟩ :=
    FNI_kappa_fixed_prime_centralizer_and_sylow_uniqueness h₁ h₄ h₇ G M K A Z hsetup
  have hkey : ∀ r : ℕ, r.Prime → r ∣ Nat.card ↥A → r ∈ kappaPrimes T := by
    intro r hr hrA
    obtain ⟨y, hyA, hyord⟩ := exists_mem_orderOf_eq_of_dvd hr hrA
    have hYA : zpowers y ≤ A := zpowers_le.2 hyA
    have hYcard : Nat.card ↥(zpowers y) = r := by rw [Nat.card_zpowers, hyord]
    have hYT : zpowers y ≤ T := hYA.trans hAT
    have hrσM : r ∈ sigmaPrimes M :=
      isPiSubgroup_iff.1 (isPiSubgroup_sigmaCore M) r
        (Nat.mem_primeFactors.2 ⟨hr, hrA.trans (Subgroup.card_dvd_of_le hAS), Nat.card_pos.ne'⟩)
    have hrσT : r ∉ sigmaPrimes T := by
      intro hrT
      have hmem : r ∈ sigmaPrimes M ∩ sigmaPrimes T := ⟨hrσM, hrT⟩
      rw [hdisj] at hmem
      exact hmem
    have hXY : X ≤ Subgroup.centralizer ((zpowers y : Subgroup G) : Set G) :=
      hXK.trans (hKC.trans (Subgroup.centralizer_le (SetLike.coe_subset_coe.2 hYA)))
    have hXbot : X ≠ ⊥ := fun h => hXp.ne_one (by rw [h]; simp)
    have hcentY : sigmaCore T ⊓ Subgroup.centralizer ((zpowers y : Subgroup G) : Set G) ≠ ⊥ :=
      fun hc => hXbot (le_bot_iff.1 (hc ▸ le_inf hXT hXY))
    have hYbot : (zpowers y : Subgroup G) ≠ ⊥ := fun h => hr.ne_one (by rw [← hYcard, h]; simp)
    have hrτ : r ∉ tauTwoPrimes T := by
      intro hrτ
      obtain ⟨hcle, -⟩ := FTS_tau_two_subgroup_centralizer_unique h₂ h₅ G hmin T hT
        (zpowers y) hYT hYbot (fun s hs => by
          rw [hYcard, hr.primeFactors, Finset.mem_singleton] at hs
          exact hs ▸ hrτ) hcentY
      have hTM : T = M := (hcentA r (zpowers y) hr hYA hYcard).2 T hT hcle
      exact hpM (hTM ▸ hpT)
    have hrdvdT : r ∣ Nat.card ↥T := hYcard ▸ Subgroup.card_dvd_of_le hYT
    have hrank1 : 1 ≤ elementaryAbelianPRank r ↥T :=
      (one_le_elementaryAbelianPRank_iff hr).2 hrdvdT
    have hrank2 : elementaryAbelianPRank r ↥T ≤ 2 :=
      elementaryAbelianPRank_le_two_of_notMem_sigmaPrimes hna hodd hsolv hT hr hrσT
    have hrankne : elementaryAbelianPRank r ↥T ≠ 2 := fun h =>
      hrτ (mem_tauTwoPrimes_iff.2 ⟨hr, hrσT, h⟩)
    have hrodd : Odd r := Odd.of_dvd_nat hodd (hrdvdT.trans T.card_subgroup_dvd_card)
    obtain ⟨S, hScyc⟩ :=
      exists_isCyclic_sylow_of_elementaryAbelianPRank_le_one T hr hrodd (by omega)
    exact (mem_kappaPrimes_iff_inf_centralizer_ne_bot hr hrσT ⟨S, hScyc⟩ hYT hYcard).2 hcentY
  obtain ⟨q₀, hq₀, hq₀A⟩ := Nat.exists_prime_and_dvd (n := Nat.card ↥A)
    (fun h => hAbot (Subgroup.card_eq_one.1 h))
  have hκT : (kappaPrimes T).Nonempty := ⟨q₀, hkey q₀ hq₀ hq₀A⟩
  have hTsolv : Group.IsSolvable ↥T := hsolv T hT.1
  have hApi : IsPiSubgroup (kappaPrimes T) (A.subgroupOf T) := by
    refine isPiSubgroup_iff.2 fun r hr => ?_
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hAT).toEquiv] at hr
    exact hkey r (Nat.prime_of_mem_primeFactors hr) (Nat.dvd_of_mem_primeFactors hr)
  obtain ⟨H, hH, hAH⟩ := exists_isHallSubgroup_ge_of_isPiSubgroup hApi
  have hL : IsHallPiOf (kappaPrimes T) (H.map T.subtype) T := isHallPiOf_map_subtype T hH
  have hAL : A ≤ H.map T.subtype := by
    have h := Subgroup.map_mono (f := T.subtype) hAH
    rwa [Subgroup.map_subgroupOf_eq_of_le hAT] at h
  refine ⟨hnc, hZT, hκT, ⟨H.map T.subtype, hL, hAL⟩, fun Y hYA hYp => ?_⟩
  have hsetupT : IsKappaSetup G T (H.map T.subtype)
      (cent (sigmaCore T) ((H.map T.subtype : Subgroup G) : Set G))
      ((H.map T.subtype) ⊔ cent (sigmaCore T) ((H.map T.subtype : Subgroup G) : Set G)) :=
    { ambient := hamb, isCoatom := hT, kappa_nonempty := hκT, isHall_K := hL,
      A_eq := rfl, Z_eq := rfl }
  obtain ⟨-, -, hprimeT⟩ := h₃ G T (H.map T.subtype) _ _ hsetupT
  have hLY := (hprimeT Y (hYA.trans hAL) hYp).1
  refine le_inf ?_ hZT
  rw [hZeq]
  exact sup_le (hKC.trans ((Subgroup.centralizer_le (SetLike.coe_subset_coe.2 hYA)).trans
    (Subgroup.centralizer_le_normalizer _))) (hAL.trans hLY)

end

end CFSG.FeitThompson.Proofs
