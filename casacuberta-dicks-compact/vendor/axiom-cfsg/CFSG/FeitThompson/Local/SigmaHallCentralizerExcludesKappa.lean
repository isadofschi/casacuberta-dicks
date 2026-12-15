/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/SigmaHallCentralizerExcludesKappa.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.KappaPrimes
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
public import CFSG.FeitThompson.Foundations.PiSubgroupInHallSolvable
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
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
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.KappaFixedPrimeCentralizerSylowUnique
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.ThreePrimeComplementDecomposition
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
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
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import CFSG.FeitThompson.Statements.SignalizerTypeStatements
public import Mathlib
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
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
public import Mathlib.Algebra.Module.Torsion.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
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
public import Mathlib.Data.Nat.GCD.BigOperators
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

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup

variable {G : Type*} [Group G] {π : Set ℕ} {A Q W : Subgroup G}

theorem isPiSubgroup_subgroupOf (hQW : Q ≤ W) (hQ : IsPiSubgroup π Q) :
    IsPiSubgroup π (Q.subgroupOf W) := by
  refine isPiSubgroup_iff.2 fun r hr => isPiSubgroup_iff.1 hQ r ?_
  rwa [← Subgroup.card_subtype W (Q.subgroupOf W), Subgroup.map_subgroupOf_eq_of_le hQW] at hr

theorem le_of_isHallPiSubgroup_subgroupOf [Finite G]
    (hAW : A ≤ W) (hW : W ≤ normalizer (A : Set G))
    (hHall : IsHallPiSubgroup π (A.subgroupOf W)) (hQW : Q ≤ W) (hQ : IsPiSubgroup π Q) :
    Q ≤ A := by
  have : (A.subgroupOf W).Normal := Subgroup.normal_subgroupOf_of_le_normalizer hW
  have h := hHall.le_of_isPiSubgroup (isPiSubgroup_subgroupOf hQW hQ)
  have h3 := Subgroup.map_mono (f := W.subtype) h
  rwa [Subgroup.map_subgroupOf_eq_of_le hQW, Subgroup.map_subgroupOf_eq_of_le hAW] at h3

theorem isHallPiOf_map_subtype [Finite G] (M : Subgroup G) {K : Subgroup ↥M}
    (h : IsHallSubgroup π K) :
    CFSG.FeitThompson.Prep03.IsHallPiOf π (K.map M.subtype) M := by
  have hsub : (K.map M.subtype).subgroupOf M = K :=
    Subgroup.comap_map_eq_self_of_injective M.subtype_injective K
  refine ⟨Subgroup.map_subtype_le _, fun r hr => ?_, fun r hr => ?_⟩
  · rw [Subgroup.card_subtype] at hr
    exact isPiNumber_iff.1 h.natCard r hr
  · rw [Subgroup.relIndex, hsub] at hr
    exact isPiNumber_iff.1 h.index r hr

end

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

public section

open _root_.Subgroup CFSG.FeitThompson CFSG.FeitThompson

universe u

theorem FBG_sigma_hall_centralizer_excludes_kappa
    (h₁ : Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : Statements.FNI_kappa_normalizer_centralizer_structure.{u})
    (h₃ : Statements.FNI_kappa_semiprime_complement_existence.{u})
    (h₄ : Statements.FTS_tau_one_fixed_line_centralizer_unique.{u}) :
    Statements.FBG_sigma_hall_centralizer_excludes_kappa.{u} := by
  intro G _ _ hmin M hM π H hHbot hHallH r hr hrκ
  have hamb : Prep03.IsAmbient G :=
    ⟨hmin.odd_natCard, hmin.isSimpleGroup, hmin.not_isMulCommutative, hmin.isSolvable_of_ne_top⟩
  have hrp : r.Prime := Nat.prime_of_mem_primeFactors hr
  obtain ⟨x, hxC, hxo⟩ := exists_mem_orderOf_eq_of_dvd hrp (Nat.dvd_of_mem_primeFactors hr)
  obtain ⟨hxM, hxcent⟩ := Subgroup.mem_inf.1 hxC
  have hXcard : Nat.card ↥(zpowers x) = r := by rw [Nat.card_zpowers, hxo]
  have hXM : zpowers x ≤ M := zpowers_le.2 hxM
  have hXπ : IsPiSubgroup (kappaPrimes M) (zpowers x) := by
    refine isPiSubgroup_iff.2 fun s hs => ?_
    rw [hXcard, hrp.primeFactors, Finset.mem_singleton] at hs
    exact hs ▸ hrκ
  have hMsolv : Group.IsSolvable ↥M := hmin.isSolvable_of_ne_top M hM.1
  obtain ⟨K₀, hK₀Hall, hXK₀⟩ :=
    exists_isHallSubgroup_ge_of_isPiSubgroup (π := kappaPrimes M)
      (isPiSubgroup_subgroupOf hXM hXπ)
  set K : Subgroup G := K₀.map M.subtype with hKdef
  have hKHall : Prep03.IsHallPiOf (kappaPrimes M) K M := isHallPiOf_map_subtype M hK₀Hall
  have hXK : zpowers x ≤ K := by
    have := Subgroup.map_mono (f := M.subtype) hXK₀
    rwa [Subgroup.map_subgroupOf_eq_of_le hXM] at this
  set A : Subgroup G := Prep03.cent (sigmaCore M) (K : Set G) with hAdef
  have hsetup : Prep03.IsKappaSetup G M K A (K ⊔ A) :=
    ⟨hamb, hM, ⟨r, hrκ⟩, hKHall, rfl, rfl⟩
  obtain ⟨hdir, -, hnorm⟩ := h₂ G M K A (K ⊔ A) hsetup
  obtain ⟨-, hZeq, -⟩ := hnorm (zpowers x) hXK (by rw [hXcard]; exact hrp)
  obtain ⟨hHallOf, hHallG, -⟩ := h₁ G hmin M hM
  obtain ⟨q, hq⟩ : (Nat.card ↥H).primeFactors.Nonempty := by
    refine Nat.nonempty_primeFactors.2 (lt_of_le_of_ne Nat.card_pos (Ne.symm ?_))
    exact fun h => hHbot (Subgroup.card_eq_one.1 h)
  have hqp : q.Prime := Nat.prime_of_mem_primeFactors hq
  have hqπ : q ∈ π := isPiSubgroup_iff.1 hHallH.isPiSubgroup q hq
  have hHS : H ≤ sigmaCore M := hHallH.le
  have hqσ : q ∈ sigmaPrimes M :=
    isPiSubgroup_iff.1 (isPiSubgroup_sigmaCore M) q
      (Nat.mem_primeFactors.2 ⟨hqp,
        (Nat.dvd_of_mem_primeFactors hq).trans (Subgroup.card_dvd_of_le hHS),
        Nat.card_pos.ne'⟩)
  have hfq : Fact q.Prime := ⟨hqp⟩
  obtain ⟨SQ⟩ : Nonempty (Sylow q ↥H) := inferInstance
  set Q : Subgroup G := (SQ : Subgroup ↥H).map H.subtype with hQdef
  have hfacHS : (Nat.card ↥(sigmaCore M)).factorization q = (Nat.card ↥H).factorization q :=
    factorization_eq_of_isHallPiSubgroup_subgroupOf hqp hHS hHallH.2 hqπ
  have hfacMS : (Nat.card ↥M).factorization q = (Nat.card ↥(sigmaCore M)).factorization q :=
    factorization_eq_of_isHallPiSubgroup_subgroupOf hqp (sigmaCore_le M) hHallOf.2 hqσ
  have hQcard : Nat.card ↥Q = q ^ (Nat.card ↥M).factorization q := by
    rw [hQdef, Subgroup.card_subtype, SQ.card_eq_multiplicity, hfacMS, hfacHS]
  have hQH : Q ≤ H := Subgroup.map_subtype_le _
  have hQM : Q ≤ M := hQH.trans (hHS.trans (sigmaCore_le M))
  have hHcentX : H ≤ centralizer ((zpowers x : Subgroup G) : Set G) := by
    rw [Subgroup.zpowers_eq_closure, Subgroup.centralizer_closure]
    intro h hh
    refine Subgroup.mem_centralizer_iff.2 fun y hy => ?_
    rw [Set.mem_singleton_iff] at hy
    subst hy
    exact ((Subgroup.mem_centralizer_iff.1 hxcent) h hh).symm
  have hQZ : Q ≤ normalizer (K : Set G) ⊓ M := by
    rw [← hZeq]
    exact le_inf ((hQH.trans hHcentX).trans (centralizer_le_normalizer _)) hQM
  have hAZ : A ≤ normalizer (K : Set G) ⊓ M := hdir.2.1
  have hKcentA : K ≤ centralizer (A : Set G) :=
    Subgroup.commutator_eq_bot_iff_le_centralizer.1 hdir.2.2.2.2
  have hZnorm : normalizer (K : Set G) ⊓ M ≤ normalizer (A : Set G) := by
    rw [← hdir.2.2.1]
    exact sup_le (hKcentA.trans (centralizer_le_normalizer _)) Subgroup.le_normalizer
  have hsd : FreeCore.IsInternalSemidirectProduct (normalizer (K : Set G) ⊓ M) A K :=
    ⟨by rw [sup_comm]; exact hdir.2.2.1, hZnorm,
      disjoint_iff.2 (by rw [inf_comm]; exact hdir.2.2.2.1)⟩
  have hAsub : Nat.card ↥(A.subgroupOf (normalizer (K : Set G) ⊓ M)) = Nat.card ↥A :=
    Nat.card_congr (Subgroup.subgroupOfEquivOfLe hAZ).toEquiv
  have hindex : (A.subgroupOf (normalizer (K : Set G) ⊓ M)).index = Nat.card ↥K := by
    have h := Subgroup.card_mul_index (A.subgroupOf (normalizer (K : Set G) ⊓ M))
    rw [hAsub, hsd.natCard_eq_mul] at h
    exact Nat.eq_of_mul_eq_mul_left Nat.card_pos h
  have hAHall : IsHallPiSubgroup (sigmaPrimes M)
      (A.subgroupOf (normalizer (K : Set G) ⊓ M)) := by
    refine isHallPiSubgroup_iff.2 ⟨fun s hs => ?_, fun s hs => ?_⟩
    · rw [hAsub] at hs
      exact isPiSubgroup_iff.1 ((isPiSubgroup_sigmaCore M).of_le (hAdef ▸ inf_le_left)) s hs
    · rw [hindex] at hs
      exact fun hsσ => (disjoint_kappaPrimes_sigmaPrimes M).ne_of_mem (hKHall.2.1 s hs) hsσ rfl
  have hQσ : IsPiSubgroup (sigmaPrimes M) Q := isPiSubgroup_of_natCard_eq_pow hqp hQcard hqσ
  have hQA : Q ≤ A := le_of_isHallPiSubgroup_subgroupOf hAZ hZnorm hAHall hQZ hQσ
  have hqQ : q ∣ Nat.card ↥Q := by
    rw [hQcard, hfacMS, hfacHS]
    exact dvd_pow_self q (Nat.Prime.factorization_pos_of_dvd hqp Nat.card_pos.ne'
      (Nat.dvd_of_mem_primeFactors hq)).ne'
  have hqA : q ∣ Nat.card ↥A := hqQ.trans (Subgroup.card_dvd_of_le hQA)
  exact ((FNI_kappa_fixed_prime_centralizer_and_sylow_uniqueness h₁ h₃ h₄
    G M K A (K ⊔ A) hsetup).2.2 q Q hqp hqA ⟨hQM, hQcard⟩).2 hQA

end

end CFSG.FeitThompson.Proofs
