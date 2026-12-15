/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/OutsideSigmaKappaCoreFixerCyclic.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.KappaPrimes
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TauTwoPrimes
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.NilpotentNormalizerCondition
public import CFSG.FeitThompson.Foundations.PiSubgroupInHallSolvable
import CFSG.FeitThompson.Foundations.QuotientActsOnAbelianNormal
import CFSG.FeitThompson.Foundations.SolvableGroupElemAbelianMinNormal
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CharacteristicCriticalSubgroup
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FittingSplitsNormalHall
import CFSG.FeitThompson.Local.FrattiniArgumentNormalSylow
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.InvariantHallSubgroupsConjugate
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
import CFSG.FeitThompson.Local.NoSigmaKappaPrimesRankTwoPrimes
import CFSG.FeitThompson.Local.OddNoncyclicNormalPlane
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
import CFSG.FeitThompson.Local.PrimeCentralizerMinimalFittingAbelian
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
import CFSG.FeitThompson.Local.PrimeFreeFactorizationFixedSubgroupTransport
import CFSG.FeitThompson.Local.QuotientFittingInvariantComplement
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SigmaCoreNormalHallDerived
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.DirectSum.Module
public import Mathlib.Algebra.EuclideanDomain.Int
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
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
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
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.Unique
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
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

open CFSG.FeitThompson CFSG.FeitThompson _root_.Subgroup

attribute [-instance] instAddCommGroupOfIsSimpleAddGroupOfIsNilpotent

universe u

theorem isElementaryAbelian_of_nonempty_mulEquiv_pi {Y : Type*} [Group Y] {p : ℕ}
    {A : Subgroup Y} (h : Nonempty (↥A ≃* (Fin 2 → Multiplicative (ZMod p)))) :
    IsElementaryAbelian p A := by
  obtain ⟨f⟩ := h
  refine isElementaryAbelian_iff.2
    ⟨⟨⟨fun a b => f.injective (by rw [map_mul, map_mul, mul_comm])⟩⟩, fun x hx => ?_⟩
  have hp : (⟨x, hx⟩ : ↥A) ^ p = 1 :=
    f.injective (by rw [map_pow, pow_eq_one_pi_multiplicative_zmod, map_one])
  exact congrArg Subtype.val hp

theorem isCyclic_of_isMulCommutative_of_isZGroup {Y : Type*} [Group Y] [Finite Y]
    (hab : IsMulCommutative Y) (hz : IsZGroup Y) : IsCyclic Y :=
  have _i := hab
  have _i := hz
  have _i : Group.IsNilpotent Y := CommGroup.isNilpotent
  inferInstance

theorem isCyclic_and_isPiSubgroup_tauTwoPrimes
    (h₁ : Statements.FBG_tau_two_hall_abelian.{u})
    (h₂ : Statements.FTS_outside_sigma_plane_structure.{u})
    {G : Type u} [Group G] [Finite G] (hG : IsOddOrderMinimalSimple G)
    {M X : Subgroup G} (hM : IsCoatom M) (hXM : X ≤ M)
    (hX : IsPiSubgroup (sigmaPrimes M ∪ kappaPrimes M)ᶜ X)
    (hC : sigmaCore M ⊓ centralizer (X : Set G) ≠ ⊥) :
    IsCyclic ↥X ∧ IsPiSubgroup (tauTwoPrimes M) X := by
  have _i := hG.isSimpleGroup
  have hna := hG.not_isMulCommutative
  have hodd := hG.odd_natCard
  have hsolv := hG.isSolvable_of_ne_top
  have hτ : ↑(Nat.card ↥X).primeFactors ⊆ tauTwoPrimes M :=
    primeFactors_subset_tauTwoPrimes_of_isPiSubgroup hna hodd hsolv hM hXM hX hC
  have hXτ : IsPiSubgroup (tauTwoPrimes M) X := isPiSubgroup_iff.2 fun q hq => hτ hq
  refine ⟨?_, hXτ⟩
  have _i : Group.IsSolvable ↥M := hsolv M hM.1
  have hXσ : IsPiSubgroup (sigmaPrimes M)ᶜ (X.subgroupOf M) := isPiSubgroup_iff.2 fun q hq => by
    rw [natCard_subgroupOf_of_le hXM] at hq
    exact notMem_sigmaPrimes_of_mem_tauTwoPrimes (isPiSubgroup_iff.1 hXτ q hq)
  obtain ⟨E', hE', hXE'⟩ := exists_isHallSubgroup_ge_of_isPiSubgroup hXσ
  have hEM : E'.map M.subtype ≤ M := Subgroup.map_subtype_le _
  have hEsub : (E'.map M.subtype).subgroupOf M = E' :=
    Subgroup.comap_map_eq_self_of_injective M.subtype_injective E'
  have hXE : X ≤ E'.map M.subtype := by
    have h := Subgroup.map_mono (f := M.subtype) hXE'
    rwa [Subgroup.map_subgroupOf_eq_of_le hXM] at h
  have hsemi : FreeCore.IsInternalSemidirectProduct M (sigmaCore M) (E'.map M.subtype) := by
    obtain ⟨hsup, hinf⟩ := sup_eq_and_inf_eq_bot_of_isHallSubgroup_compl (sigmaCore_le M) hEM
      (isHallSubgroup_subgroupOf_sigmaCore hna hodd hsolv hM)
      (by rw [hEsub]; exact hE') (hEM.trans (le_normalizer_sigmaCore M))
    exact ⟨hsup, le_normalizer_sigmaCore M, disjoint_iff.2 hinf⟩
  have hEtop : E'.map M.subtype ≠ ⊤ := fun h => hM.1 (top_le_iff.1 (h ▸ hEM))
  have _i : Group.IsSolvable ↥(E'.map M.subtype) := hsolv _ hEtop
  have hXτE : IsPiSubgroup (tauTwoPrimes M) (X.subgroupOf (E'.map M.subtype)) :=
    isPiSubgroup_iff.2 fun q hq => by
      rw [natCard_subgroupOf_of_le hXE] at hq
      exact isPiSubgroup_iff.1 hXτ q hq
  obtain ⟨E₂', hE₂', hXE₂'⟩ := exists_isHallSubgroup_ge_of_isPiSubgroup hXτE
  have hXE₂ : X ≤ E₂'.map (E'.map M.subtype).subtype := by
    have h := Subgroup.map_mono (f := (E'.map M.subtype).subtype) hXE₂'
    rwa [Subgroup.map_subgroupOf_eq_of_le hXE] at h
  have hE₂sub : (E₂'.map (E'.map M.subtype).subtype).subgroupOf (E'.map M.subtype) = E₂' :=
    Subgroup.comap_map_eq_self_of_injective (E'.map M.subtype).subtype_injective E₂'
  have hE₂ab : IsMulCommutative ↥(E₂'.map (E'.map M.subtype).subtype) :=
    @h₁ G _ (Fintype.ofFinite G) hG M hM (E'.map M.subtype) hsemi
      (E₂'.map (E'.map M.subtype).subtype)
      (isHallPiSubgroupOf_iff.2 ⟨Subgroup.map_subtype_le _, by
        rw [hE₂sub]; exact hE₂'.isHallPiSubgroup⟩)
  have _i := hE₂ab
  have hXab : IsMulCommutative ↥X :=
    ⟨⟨fun a b => Subtype.ext (setLike_mul_comm
      (s := E₂'.map (E'.map M.subtype).subtype) (hXE₂ a.2) (hXE₂ b.2))⟩⟩
  have hsylow : ∀ q : ℕ, q.Prime → ∀ P : Sylow q ↥X, IsCyclic ↥(P : Subgroup ↥X) := by
    intro q hq P
    by_contra hnc
    have _i := Fact.mk hq
    obtain ⟨k, hk⟩ := P.isPGroup.exists_card_eq
    have hk0 : k ≠ 0 := by
      rintro rfl
      rw [pow_zero] at hk
      have _i : Subsingleton ↥(P : Subgroup ↥X) := (Nat.card_eq_one_iff_unique.1 hk).1
      exact hnc isCyclic_of_subsingleton
    have hqX : q ∣ Nat.card ↥X :=
      (hk ▸ dvd_pow_self q hk0).trans (Subgroup.card_subgroup_dvd_card _)
    have hqτ : q ∈ tauTwoPrimes M := hτ (Nat.mem_primeFactors.2 ⟨hq, hqX, Nat.card_pos.ne'⟩)
    have hqodd : Odd q := hodd.of_dvd_nat
      (hqX.trans ((Subgroup.card_dvd_of_le hXM).trans (Subgroup.card_subgroup_dvd_card M)))
    obtain ⟨A, -, -, hAiso⟩ := exists_normal_le_mulEquiv_pi_of_not_isCyclic hq hqodd
      P.isPGroup (⊤ : Subgroup ↥(P : Subgroup ↥X))
      (fun _ => hnc (isCyclic_of_surjective (⊤ : Subgroup ↥(P : Subgroup ↥X)).subtype
        fun x => ⟨⟨x, trivial⟩, rfl⟩))
    have hBX : (A.map (P : Subgroup ↥X).subtype).map X.subtype ≤ X := Subgroup.map_subtype_le _
    have hBcard : Nat.card ↥((A.map (P : Subgroup ↥X).subtype).map X.subtype) = q ^ 2 := by
      rw [Subgroup.card_subtype, Subgroup.card_subtype]
      obtain ⟨f⟩ := hAiso
      rw [Nat.card_congr f.toEquiv, card_pi_multiplicative_zmod]
    have hplane : CFSG.FeitThompson.Prep08.IsPlaneAt q
        ((A.map (P : Subgroup ↥X).subtype).map X.subtype) :=
      ⟨((isElementaryAbelian_of_nonempty_mulEquiv_pi hAiso).map _).map _, hBcard⟩
    have hG' : CFSG.FeitThompson.Prep08.IsMinimalSimpleOddOrder G :=
      ⟨hG.isSimpleGroup, hna, hodd, hsolv⟩
    have hCB := (h₂ G hG' M ((A.map (P : Subgroup ↥X).subtype).map X.subtype) q hM hq
      (notMem_sigmaPrimes_of_mem_tauTwoPrimes hqτ) (hBX.trans hXM) hplane).2.1
    refine hC (le_bot_iff.1 ?_)
    calc sigmaCore M ⊓ centralizer (X : Set G)
        ≤ sigmaCore M ⊓ centralizer
            (((A.map (P : Subgroup ↥X).subtype).map X.subtype : Subgroup G) : Set G) :=
          inf_le_inf_left _ (Subgroup.centralizer_le (SetLike.coe_subset_coe.2 hBX))
      _ = ⊥ := hCB
  exact isCyclic_of_isMulCommutative_of_isZGroup hXab ((isZGroup_iff ↥X).2 hsylow)

theorem FBG_outside_sigma_kappa_core_fixer_cyclic
    (h₁ : Statements.FBG_tau_two_hall_abelian.{u})
    (h₂ : Statements.FTS_outside_sigma_plane_structure.{u}) :
    Statements.FBG_outside_sigma_kappa_core_fixer_cyclic.{u} := by
  intro G _ _ hG M hM X hXM hX hC
  exact isCyclic_and_isPiSubgroup_tauTwoPrimes h₁ h₂ hG hM hXM hX hC

end

end CFSG.FeitThompson.Proofs
