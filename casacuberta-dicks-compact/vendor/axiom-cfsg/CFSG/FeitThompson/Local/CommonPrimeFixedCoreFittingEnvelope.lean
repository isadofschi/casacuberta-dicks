/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/CommonPrimeFixedCoreFittingEnvelope.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.FeitThompson.Definitions.AdmissibleCoprimeActionQuadruple
public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.ConventionForPLengthAtMostOne
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.LocalTypesIIThroughV
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawFittingSubgroupConstruction
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheLocalFrobeniusTypePredicate
import CFSG.FeitThompson.Foundations.CoprimeAutomorphismFaithfulFitting
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
import CFSG.FeitThompson.Foundations.NilpotentSylowNormalCharacteristic
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
import CFSG.FeitThompson.Foundations.PrimeCoreLargestNormalPSubgroup
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CentralProductPlaneCentralizer
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
import CFSG.FeitThompson.Local.ChiefFactorCentralizationFittingBound
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
import CFSG.FeitThompson.Local.CommonFixedActionNilpotentHallQuotient
import CFSG.FeitThompson.Local.CommonFixedOddActionFittingBound
public import CFSG.FeitThompson.Local.CommonPrimeFixedComplementLayout
public import CFSG.FeitThompson.Local.CommonPrimeFixedNormalSylow
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
import CFSG.FeitThompson.Local.FittingFixedFreeDisplacementInFitting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FixedFreeComplementNilpotentSections
import CFSG.FeitThompson.Local.FrattiniArgumentNormalSylow
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
import CFSG.FeitThompson.Local.HallComponentsFixedPointFreeSubgroup
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.HallKappaSubgroupTI
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NilpotentDerivedNormalizerFactorization
import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
import CFSG.FeitThompson.Local.NormalComplementDerivedIntersection
import CFSG.FeitThompson.Local.OddNoncyclicNormalPlane
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
import CFSG.FeitThompson.Local.PrimeFixedKernelsEqualFitting
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
import CFSG.FeitThompson.Local.PrimeFixedSylowNotNarrow
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SigmaCoreNormalHallDerived
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.Local.SolvableDerivedKernelCommutators
import CFSG.FeitThompson.Local.ThreePrimeComplementDecomposition
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.OddOrder.TypeIIntersectionInSupportingKernel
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
import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Associated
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
public import Mathlib.Combinatorics.Matroid.Init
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
public import Mathlib.Tactic.Monotonicity.Lemmas
public import Mathlib.Topology.Sheaves.Presheaf

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup QuotientGroup

variable {G : Type*} [Group G]

theorem subgroupOf_pCoreOf [Finite G] (q : ℕ) (L : Subgroup G) :
    (CFSG.FeitThompson.pCoreOf q L).subgroupOf L = pCore q ↥L := by
  rw [CFSG.FeitThompson.pCoreOf, Subgroup.subgroupOf,
    Subgroup.comap_map_eq_self_of_injective L.subtype_injective]

theorem natCard_pCoreOf [Finite G] (q : ℕ) (L : Subgroup G) :
    Nat.card ↥(CFSG.FeitThompson.pCoreOf q L) = Nat.card ↥(pCore q ↥L) :=
  Subgroup.card_subtype _ _

theorem normal_subgroupOf_pCoreOf [Finite G] (q : ℕ) (L : Subgroup G) :
    ((CFSG.FeitThompson.pCoreOf q L).subgroupOf L).Normal := by
  rw [subgroupOf_pCoreOf]; exact pCore_normal q ↥L

theorem subgroupOf_inf_centralizer_coe_singleton {L S : Subgroup G} (k : ↥L) :
    (S ⊓ centralizer ({(k : G)} : Set G)).subgroupOf L
      = S.subgroupOf L ⊓ centralizer ({k} : Set ↥L) := by
  ext x
  simp only [Subgroup.mem_inf, Subgroup.mem_subgroupOf, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq,
    Subtype.ext_iff, Subgroup.coe_mul]

theorem le_map_subtype_of_subgroupOf_le {L A : Subgroup G} {B : Subgroup ↥L} (hAL : A ≤ L)
    (h : A.subgroupOf L ≤ B) : A ≤ B.map L.subtype := by
  have h2 := Subgroup.map_mono (f := L.subtype) h
  rwa [Subgroup.map_subgroupOf_eq_of_le hAL] at h2

theorem isComplement'_subgroupOf_of_isInternalSemidirectProduct [Finite G] {L A B : Subgroup G}
    (h : FreeCore.IsInternalSemidirectProduct L A B) :
    (A.subgroupOf L).IsComplement' (B.subgroupOf L) := by
  refine Subgroup.isComplement'_of_card_mul_and_disjoint ?_ ?_
  · rw [natCard_subgroupOf_of_le h.left_le, natCard_subgroupOf_of_le h.right_le]
    exact h.natCard_eq_mul.symm
  · rw [disjoint_iff]
    have he : A.subgroupOf L ⊓ B.subgroupOf L = (A ⊓ B).subgroupOf L :=
      (Subgroup.comap_inf _ _ _).symm
    rw [he, h.inf_eq_bot, Subgroup.bot_subgroupOf]

theorem pCore_eq_of_normal_of_isPGroup_of_natCard_eq {X : Type*} [Group X] [Finite X] {q : ℕ}
    (hq : q.Prime) {Q : Subgroup X} (hQn : Q.Normal) (hQp : IsPGroup q ↥Q)
    (hcard : Nat.card ↥Q = q ^ (Nat.card X).factorization q) : pCore q X = Q := by
  have : Fact q.Prime := ⟨hq⟩
  have := pCore_normal q X
  have hle : Q ≤ pCore q X := le_pCore hq hQn hQp
  obtain ⟨P⟩ : Nonempty (Sylow q X) := inferInstance
  have hP : pCore q X ≤ (P : Subgroup X) := (isPGroup_pCore hq X).le_sylow_of_normal P
  have hQP : Q = (P : Subgroup X) :=
    Subgroup.eq_of_le_of_card_ge (hle.trans hP) (by rw [hcard, P.card_eq_multiplicity])
  exact le_antisymm (hP.trans hQP.ge) hle

theorem map_mk'_le_centralizer_map_mk' {N A B : Subgroup G} [N.Normal]
    (h : A ≤ centralizer (B : Set G)) :
    A.map (mk' N) ≤ centralizer ((B.map (mk' N) : Subgroup (G ⧸ N)) : Set (G ⧸ N)) := by
  rintro _ ⟨a, ha, rfl⟩
  rw [mem_centralizer_iff]
  rintro _ ⟨b, hb, rfl⟩
  simp only [mk'_apply, ← QuotientGroup.mk_mul]
  rw [mem_centralizer_iff.1 (h ha) b hb]

variable [Finite G] {L J : Subgroup G} {q : ℕ}

theorem mem_sigmaPrimes_of_prime_dvd_natCard_sigmaCore (hq : q.Prime)
    (hdvd : q ∣ Nat.card ↥(sigmaCore L)) : q ∈ sigmaPrimes L :=
  isPiSubgroup_iff.1 (isPiSubgroup_sigmaCore L) q
    (Nat.mem_primeFactors.2 ⟨hq, hdvd, Nat.card_pos.ne'⟩)

theorem sigmaCore_le_fittingOfNormal_of_isNilpotent (hnil : Group.IsNilpotent ↥(sigmaCore L)) :
    sigmaCore L ≤ fittingOfNormal L := by
  rw [← map_fittingRaw_subtype_eq_fittingOfNormal]
  exact le_map_fittingRaw_subtype (sigmaCore_le L) (sigmaCore_normal_subgroupOf L) hnil

theorem natCard_pCore_eq_of_isNilpotent_sigmaCore [IsSimpleGroup G]
    (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ Y : Subgroup G, Y ≠ ⊤ → Group.IsSolvable ↥Y) (hL : IsCoatom L)
    (hq : q.Prime) (hqσ : q ∈ sigmaPrimes L) (hnil : Group.IsNilpotent ↥(sigmaCore L)) :
    Nat.card ↥(pCore q ↥L) = q ^ (Nat.card ↥L).factorization q := by
  have : Fact q.Prime := ⟨hq⟩
  set S : Subgroup ↥L := (sigmaCore L).subgroupOf L with hS
  have hSn : S.Normal := sigmaCore_normal_subgroupOf L
  have hSnil : Group.IsNilpotent ↥S :=
    Group.nilpotent_of_mulEquiv (_h := hnil) (Subgroup.subgroupOfEquivOfLe (sigmaCore_le L)).symm
  have hHall : IsHallSubgroup (sigmaPrimes L) S :=
    _root_.CFSG.FeitThompson.Proofs.isHallSubgroup_subgroupOf_sigmaCore hna hodd hsolv hL
  have hqidx : ¬ q ∣ S.index := fun hd =>
    isPiNumber_iff.1 hHall.index q
      (Nat.mem_primeFactors.2 ⟨hq, hd, Subgroup.index_ne_zero_of_finite⟩) hqσ
  obtain ⟨P⟩ : Nonempty (Sylow q ↥S) := inferInstance
  have hPnormal : ((P : Subgroup ↥S)).Normal := sylow_normal_of_isNilpotent P
  have : ((P : Subgroup ↥S)).Characteristic := P.characteristic_of_normal hPnormal
  have hmapn : ((P : Subgroup ↥S).map S.subtype).Normal :=
    normal_map_subtype_of_characteristic S _
  have hmapp : IsPGroup q ↥((P : Subgroup ↥S).map S.subtype) := P.isPGroup.map _
  have hmapc : Nat.card ↥((P : Subgroup ↥S).map S.subtype)
      = q ^ (Nat.card ↥L).factorization q := by
    rw [Subgroup.card_subtype, P.card_eq_multiplicity,
      factorization_natCard_eq_of_not_dvd_index hqidx]
  rw [pCore_eq_of_normal_of_isPGroup_of_natCard_eq hq hmapn hmapp hmapc, hmapc]

theorem isCommonPrimeFixedSetup_subgroupOf [IsSimpleGroup G]
    (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ Y : Subgroup G, Y ≠ ⊤ → Group.IsSolvable ↥Y) (hL : IsCoatom L)
    (hq : q.Prime) (hZcard : Nat.card ↥(sigmaCore L ⊓ centralizer (J : Set G)) = q)
    (hnn : ¬ Group.IsNilpotent ↥(sigmaCore L))
    (hsd : FreeCore.IsInternalSemidirectProduct L (sigmaCore L) J) (hJ : J ≠ ⊥)
    (hfix : ∀ X : Subgroup G, X ≤ J → X ≠ ⊥ →
      sigmaCore L ⊓ centralizer (X : Set G) = sigmaCore L ⊓ centralizer (J : Set G)) :
    IsCommonPrimeFixedSetup ↥L q ((sigmaCore L).subgroupOf L) (J.subgroupOf L)
      ((sigmaCore L ⊓ centralizer (J : Set G)).subgroupOf L) := by
  have hLsolv : Group.IsSolvable ↥L := hsolv L hL.1
  have hcompl := isComplement'_subgroupOf_of_isInternalSemidirectProduct hsd
  have hSn : ((sigmaCore L).subgroupOf L).Normal := sigmaCore_normal_subgroupOf L
  have hHall : IsHallSubgroup (sigmaPrimes L) ((sigmaCore L).subgroupOf L) :=
    _root_.CFSG.FeitThompson.Proofs.isHallSubgroup_subgroupOf_sigmaCore hna hodd hsolv hL
  have hZeq : (sigmaCore L ⊓ centralizer (J : Set G)).subgroupOf L
      = (sigmaCore L).subgroupOf L ⊓ centralizer ((J.subgroupOf L : Subgroup ↥L) : Set ↥L) :=
    subgroupOf_inf_centralizer hsd.right_le
  refine
  { prime := hq
    odd_natCard := hodd.of_dvd_nat (Subgroup.card_subgroup_dvd_card L)
    isSolvable := hLsolv
    normal_S := hSn
    isComplement := hcompl
    coprime := ?_
    K_ne_bot := ?_
    not_isNilpotent_S := ?_
    commutator_eq := ?_
    Z_eq := hZeq
    natCard_Z := by rw [natCard_subgroupOf_of_le (le_trans inf_le_left (sigmaCore_le L)), hZcard]
    inf_centralizer_S := ?_ }
  · rw [← index_eq_natCard_of_isComplement' hcompl]
    exact hHall.coprime_natCard_index
  · intro hb
    exact hJ (le_bot_iff.1 (le_of_subgroupOf_le hsd.right_le (by rw [hb]; exact bot_le)))
  · intro hnil
    exact hnn (Group.nilpotent_of_mulEquiv (_h := hnil)
      (Subgroup.subgroupOfEquivOfLe (sigmaCore_le L)))
  · refine (eq_commutator_of_isSolvable_of_le_commutator _ _ hcompl.sup_eq_top
      (disjoint_iff.1 hcompl.disjoint) ?_).symm
    rw [commutator_eq_subgroupOf_commutator]
    exact Subgroup.comap_mono
      (_root_.CFSG.FeitThompson.Proofs.sigmaCore_le_commutator hna hodd hsolv hL)
  · intro k hk hk1
    have hkJ : (k : G) ∈ J := (Subgroup.mem_subgroupOf).1 hk
    have hk1' : (k : G) ≠ 1 := fun h => hk1 (Subtype.ext (by simpa using h))
    have hne : zpowers (k : G) ≠ ⊥ := fun hb =>
      hk1' (Subgroup.mem_bot.1 (hb ▸ Subgroup.mem_zpowers (k : G)))
    have h1 := hfix (zpowers (k : G)) (zpowers_le.2 hkJ) hne
    rw [centralizer_coe_zpowers] at h1
    rw [← subgroupOf_inf_centralizer_coe_singleton, h1]

namespace IsCommonPrimeFixedSetup

variable {X : Type*} [Group X] [Finite X] {S K Z D : Subgroup X}
  (h : IsCommonPrimeFixedSetup X q S K Z) (hDS : D ≤ S)
  (hDhall : IsHallSubgroup ({q}ᶜ : Set ℕ) (D.subgroupOf S))
  (hDK : K ≤ normalizer (D : Set X))

include h hDS hDhall hDK

theorem inf_centralizer_Z_le_fittingRaw : S ⊓ centralizer (Z : Set X) ≤ fittingRaw X := by
  have hsetup := h.isPrimeFixedSectionSetup hDS hDhall hDK
  have hQ0 := h.inf_centralizer_lt_pCoreIn hDS hDhall
  have hD := h.isNilpotent_of_isHallSubgroup hDS hDhall
  have := hsetup.normal_Q
  have := IsPrimeFixedSectionSetup.normal_inf_centralizer hsetup hQ0
  rw [IsPrimeFixedSectionSetup.fittingRaw_eq_sectionFixKer_inf_centralizer_K hsetup hQ0 hD,
    le_sectionFixKer_iff, IsPrimeFixedSectionSetup.inf_centralizer_map_mk'_K_eq hsetup hQ0]
  refine ⟨?_, map_mk'_le_centralizer_map_mk' inf_le_right⟩
  rw [h.sup_pCoreIn_eq' hDS hDhall]
  exact inf_le_left

theorem not_isPNarrow_pCoreIn : ¬ IsPNarrow q ↥(pCoreIn q S) := by
  have hsetup := h.isPrimeFixedSectionSetup hDS hDhall hDK
  have : Group.IsSolvable X := h.isSolvable
  exact not_isPNarrow_of_centralizer_lt h.prime h.odd_natCard hsetup.normal_Q
    (h.isComplement'_pCoreIn_sup hDS hDhall hDK)
    hsetup.normal_D hsetup.inf_D_K hsetup.isPGroup_Q hsetup.coprime_Q hsetup.coprime_D_K
    hsetup.D_ne_bot hsetup.K_ne_bot hsetup.inf_centralizer_D hsetup.inf_centralizer_Q
    hsetup.Z_eq hsetup.natCard_Z rfl (h.inf_centralizer_lt_pCoreIn hDS hDhall)

theorem mem_betaPrimes : q ∈ betaPrimes X := by
  have := Fact.mk h.prime
  refine (mem_betaPrimes_iff_exists h.prime).2
    ⟨h.dvd_natCard_S.trans (Subgroup.card_subgroup_dvd_card S), h.sylow, ?_⟩
  rw [h.coe_sylow]
  exact h.not_isPNarrow_pCoreIn hDS hDhall hDK

end IsCommonPrimeFixedSetup

end

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

public section

open _root_.Subgroup CFSG.FeitThompson CFSG.FeitThompson

universe u

theorem FTS_common_prime_fixed_core_fitting_envelope
    (h₁ : Statements.FBG_nonnilpotent_sigma_core_hall_structure.{u})
    (h₂ : Statements.FNI_kappa_semiprime_complement_existence.{u}) :
    Statements.FTS_common_prime_fixed_core_fitting_envelope.{u} := by
  intro G _ _ hG L hL hκ J hJ q hq hZcard
  have : Fintype G := Fintype.ofFinite G
  have := hG.isSimpleGroup
  have hna := hG.not_isMulCommutative
  have hodd := hG.odd_natCard
  have hsolv := hG.isSolvable
  have hLc : IsCoatom L := hL
  have hFBG : IsFBGAmbient G := ⟨hodd, hG.isSimpleGroup, hna, hsolv⟩
  have hAmb : Prep03.IsAmbient G := ⟨hodd, hG.isSimpleGroup, hna, hsolv⟩
  set Z₀ : Subgroup G := sigmaCore L ⊓ centralizer (J : Set G) with hZ₀
  have hZL : Z₀ ≤ L := le_trans inf_le_left (sigmaCore_le L)
  have hqσ : q ∈ sigmaPrimes L :=
    mem_sigmaPrimes_of_prime_dvd_natCard_sigmaCore hq
      (hZcard ▸ Subgroup.card_dvd_of_le (inf_le_left : Z₀ ≤ sigmaCore L))
  obtain ⟨hJne, U, E₁, h₂'⟩ := h₂ G hAmb L J hLc hκ (isHallPiOf_of_isHallPiSubgroupOf hJ)
  have hfix : ∀ X : Subgroup G, X ≤ J → X ≠ ⊥ →
      sigmaCore L ⊓ centralizer (X : Set G) = sigmaCore L ⊓ centralizer (J : Set G) :=
    h₂'.2.2.2.2.2.2.2.2.1
  have hnncase : ¬ Group.IsNilpotent ↥(sigmaCore L) →
      Nat.card ↥(pCore q ↥L) = q ^ (Nat.card ↥L).factorization q ∧
        sigmaCore L ⊓ centralizer (Z₀ : Set G) ≤ fittingOfNormal L ∧
        q ∈ betaPrimes ↥L := by
    intro hnn
    obtain ⟨-, hstruct, -⟩ := h₁ G hFBG L hLc hnn
    obtain ⟨hsd, -, -⟩ := hstruct J hJ.le hJ.2
    have hsetup := isCommonPrimeFixedSetup_subgroupOf hna hodd hsolv hLc hq hZcard hnn hsd
      hJne hfix
    obtain ⟨D, hDS, hDhall, hDK⟩ := exists_hall_qCompl_normalized_by hsetup
    refine ⟨?_, ?_, hsetup.mem_betaPrimes hDS hDhall hDK⟩
    · exact pCore_eq_of_normal_of_isPGroup_of_natCard_eq hq hsetup.normal_pCoreIn
        hsetup.isPGroup_pCoreIn hsetup.natCard_pCoreIn ▸ hsetup.natCard_pCoreIn
    · have hle := hsetup.inf_centralizer_Z_le_fittingRaw hDS hDhall hDK
      rw [← map_fittingRaw_subtype_eq_fittingOfNormal]
      refine le_map_subtype_of_subgroupOf_le (le_trans inf_le_left (sigmaCore_le L)) ?_
      rw [subgroupOf_inf_centralizer hZL]
      exact hle
  refine ⟨normal_subgroupOf_pCoreOf q L, ⟨CFSG.FeitThompson.pCoreOf_le q L, ?_⟩, ?_, ?_⟩
  · rw [natCard_pCoreOf]
    by_cases hnil : Group.IsNilpotent ↥(sigmaCore L)
    · exact natCard_pCore_eq_of_isNilpotent_sigmaCore hna hodd hsolv hLc hq hqσ hnil
    · exact (hnncase hnil).1
  · by_cases hnil : Group.IsNilpotent ↥(sigmaCore L)
    · exact le_trans inf_le_left (sigmaCore_le_fittingOfNormal_of_isNilpotent hnil)
    · exact (hnncase hnil).2.1
  · intro hnn
    exact (hnncase hnn).2.2

end

end CFSG.FeitThompson.Proofs
