/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/KappaResidualInPrescribedComplement.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AdmissibleCoprimeActionQuadruple
import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.DadeData
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.KappaPrimes
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheLocalFrobeniusTypePredicate
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
import CFSG.FeitThompson.Foundations.QuotientActsOnAbelianNormal
import CFSG.FeitThompson.Foundations.SolvableGroupElemAbelianMinNormal
import CFSG.FeitThompson.Foundations.SolvableHallConjugacy
import CFSG.FeitThompson.Foundations.SolvableHallExistence
import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Foundations.SylowContainmentConjugacy
import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CentralProductPlaneCentralizer
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.InvariantHallSubgroupsConjugate
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
import CFSG.FeitThompson.Local.PrimeCentralizerAbelianCommutatorConjugates
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
import CFSG.FeitThompson.Local.PrimeFreeFactorizationFixedSubgroupTransport
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SigmaCoreNormalHallDerived
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.OddOrder.PConfigCoprimeFrobeniusAction
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
import CFSG.FeitThompson.Representations.ConjugationTransportsDadeSignalizers
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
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
public import Mathlib.Topology.Sheaves.Presheaf

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup Pointwise

variable {G : Type*} [Group G] {π π' : Set ℕ} {H A B X Y N S E : Subgroup G}

theorem eq_of_subgroupOf_eq (hX : X ≤ H) (hY : Y ≤ H)
    (h : X.subgroupOf H = Y.subgroupOf H) : X = Y := by
  have h' := congrArg (Subgroup.map H.subtype) h
  rwa [Subgroup.map_subgroupOf_eq_of_le hX, Subgroup.map_subgroupOf_eq_of_le hY] at h'

theorem isInternalSemidirectProduct_conj_smul
    (h : FreeCore.IsInternalSemidirectProduct X A B) (g : G) :
    FreeCore.IsInternalSemidirectProduct (MulAut.conj g • X) (MulAut.conj g • A)
      (MulAut.conj g • B) where
  sup_eq := by rw [← Subgroup.smul_sup, h.sup_eq]
  le_normalizer := conj_smul_le_normalizer_conj_smul g h.le_normalizer
  disjoint := by
    rw [disjoint_iff, ← Subgroup.smul_inf, ← Subgroup.smul_bot (MulAut.conj g),
      disjoint_iff.1 h.disjoint]

theorem isHallPiSubgroup_conj_smul {L : Type*} [Group L] [Finite L] {A : Subgroup L}
    (h : IsHallPiSubgroup π A) (g : L) : IsHallPiSubgroup π (MulAut.conj g • A) := by
  refine ⟨isPiSubgroup_iff.2 fun p hp => isPiSubgroup_iff.1 h.isPiSubgroup p ?_,
    fun p hp => h.notMem_of_mem_primeFactors_index p ?_⟩
  · rwa [natCard_conj_smul] at hp
  · rwa [index_conj_pointwise_smul] at hp

theorem isHallPiSubgroupOf_conj_smul [Finite G] (h : CFSG.FeitThompson.IsHallPiSubgroupOf π X N)
    {n : G} (hn : n ∈ N) : CFSG.FeitThompson.IsHallPiSubgroupOf π (MulAut.conj n • X) N := by
  refine ⟨Subgroup.conj_smul_le_of_le h.1 ⟨n, hn⟩, ?_⟩
  rw [← Subgroup.conj_smul_subgroupOf h.1 ⟨n, hn⟩]
  exact isHallPiSubgroup_conj_smul h.2 _

theorem isHallPiSubgroupOf_of_isHallPiOf [Finite G]
    (h : CFSG.FeitThompson.Prep03.IsHallPiOf π X N)
    (hπ : ∀ r : ℕ, r.Prime → (r ∈ π ↔ r ∈ π')) : CFSG.FeitThompson.IsHallPiSubgroupOf π' X N := by
  refine ⟨h.1, isPiSubgroup_iff.2 fun p hp => ?_, fun p hp hp' => ?_⟩
  · rw [natCard_subgroupOf h.1] at hp
    exact (hπ p (Nat.prime_of_mem_primeFactors hp)).1 (h.2.1 p hp)
  · exact h.2.2 p hp ((hπ p (Nat.prime_of_mem_primeFactors hp)).2 hp')

theorem isHallPiOf_of_isHallSubgroup_subgroupOf [Finite G]
    (hX : X ≤ N) (h : IsHallSubgroup π (X.subgroupOf N)) :
    CFSG.FeitThompson.Prep03.IsHallPiOf π X N := by
  refine ⟨hX, fun r hr => isPiNumber_iff.1 h.natCard r ?_,
    fun r hr => isPiNumber_iff.1 h.index r hr⟩
  rwa [natCard_subgroupOf hX]

theorem isHallSubgroup_subgroupOf_of_isInternalSemidirectProduct [Finite G]
    (hS : IsHallSubgroup π (S.subgroupOf N))
    (hSE : FreeCore.IsInternalSemidirectProduct N S E) :
    IsHallSubgroup πᶜ (E.subgroupOf N) := by
  have hcard : Nat.card ↥N = Nat.card ↥S * Nat.card ↥E := hSE.natCard_eq_mul
  have hcS : Nat.card ↥(S.subgroupOf N) = Nat.card ↥S := natCard_subgroupOf hSE.left_le
  have hcE : Nat.card ↥(E.subgroupOf N) = Nat.card ↥E := natCard_subgroupOf hSE.right_le
  have hiS : (S.subgroupOf N).index = Nat.card ↥E := by
    have h := Subgroup.card_mul_index (S.subgroupOf N)
    rw [hcS] at h
    exact Nat.eq_of_mul_eq_mul_left Nat.card_pos (h.trans hcard)
  have hiE : (E.subgroupOf N).index = Nat.card ↥S := by
    have h := Subgroup.card_mul_index (E.subgroupOf N)
    rw [hcE] at h
    exact Nat.eq_of_mul_eq_mul_left Nat.card_pos (h.trans (hcard.trans (Nat.mul_comm _ _)))
  exact ⟨by rw [hcE, ← hiS]; exact hS.index, by rw [hiE, compl_compl, ← hcS]; exact hS.natCard⟩

theorem isInternalSemidirectProduct_of_isSemidirect
    (h : CFSG.FeitThompson.Prep03.IsSemidirect X A B) :
    FreeCore.IsInternalSemidirectProduct X A B :=
  ⟨h.2.2.2.1, h.2.2.1, disjoint_iff.2 h.2.2.2.2⟩

end

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

public section

open _root_.Subgroup Pointwise CFSG.FeitThompson
open CFSG.FeitThompson

universe u

theorem FTS_kappa_residual_in_prescribed_complement
    (h₁ : Statements.FNI_kappa_semiprime_complement_existence.{u}) :
    Statements.FTS_kappa_residual_in_prescribed_complement.{u} := by
  intro G _ _ hG N hN hκ E hEN hNE
  have : Fintype G := Fintype.ofFinite G
  have hamb : Prep03.IsAmbient G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable⟩
  have hNco : IsCoatom N := hN
  have hsolvN : Group.IsSolvable ↥N := hG.isSolvable N hNco.1
  have hsimple := hG.isSimpleGroup
  have hS : IsHallSubgroup (sigmaPrimes N) ((sigmaCore N).subgroupOf N) :=
    isHallSubgroup_subgroupOf_sigmaCore hG.not_isMulCommutative hG.odd_natCard hG.isSolvable hNco
  obtain ⟨K', hK'⟩ := exists_isHallSubgroup (X := ↥N) (kappaPrimes N)
  set K₀ : Subgroup G := K'.map N.subtype with hK₀def
  have hK₀N : K₀ ≤ N := map_subtype_le _
  have hK₀sub : K₀.subgroupOf N = K' :=
    comap_map_eq_self_of_injective N.subtype_injective K'
  have hK₀hall : IsHallSubgroup (kappaPrimes N) (K₀.subgroupOf N) := hK₀sub ▸ hK'
  have hK₀pi : Prep03.IsHallPiOf (kappaPrimes N) K₀ N :=
    isHallPiOf_of_isHallSubgroup_subgroupOf hK₀N hK₀hall
  obtain ⟨-, U₀, E₁, hU₀comm, hU₀hall, hsemi1, hsemi2, -, -, -, -, -, -, hfree⟩ :=
    h₁ G hamb N K₀ hNco hκ hK₀pi
  have hNE₀ : FreeCore.IsInternalSemidirectProduct N (sigmaCore N) (U₀ ⊔ K₀) :=
    isInternalSemidirectProduct_of_isSemidirect hsemi1
  have hE₀split : FreeCore.IsInternalSemidirectProduct (U₀ ⊔ K₀) U₀ K₀ :=
    isInternalSemidirectProduct_of_isSemidirect hsemi2
  have hE₀N : U₀ ⊔ K₀ ≤ N := hNE₀.right_le
  have hE₀hall : IsHallSubgroup (sigmaPrimes N)ᶜ ((U₀ ⊔ K₀).subgroupOf N) :=
    isHallSubgroup_subgroupOf_of_isInternalSemidirectProduct hS hNE₀
  have hEhall : IsHallSubgroup (sigmaPrimes N)ᶜ (E.subgroupOf N) :=
    isHallSubgroup_subgroupOf_of_isInternalSemidirectProduct hS hNE
  obtain ⟨n, hn⟩ := exists_conj_smul_eq_of_isHallSubgroup hE₀hall hEhall
  have hconj : MulAut.conj (n : G) • (U₀ ⊔ K₀) = E := by
    refine eq_of_subgroupOf_eq (Subgroup.conj_smul_le_of_le hE₀N n) hEN ?_
    rw [← Subgroup.conj_smul_subgroupOf hE₀N n]
    exact hn
  refine ⟨MulAut.conj (n : G) • K₀, MulAut.conj (n : G) • U₀, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [← hconj, Subgroup.smul_sup]; exact le_sup_right
  · rw [← hconj, Subgroup.smul_sup]; exact le_sup_left
  · exact isHallPiSubgroupOf_conj_smul ⟨hK₀N, hK₀hall.isHallPiSubgroup⟩ n.2
  · exact @isMulCommutative_conj_pointwise_smul _ _ (n : G) U₀ hU₀comm
  · refine isHallPiSubgroupOf_conj_smul (isHallPiSubgroupOf_of_isHallPiOf hU₀hall ?_) n.2
    refine fun r hr => ⟨fun h => ⟨hr, fun hs => h (Or.inl hs), fun hk => h (Or.inr hk)⟩, ?_⟩
    rintro h (hs | hk)
    · exact h.2.1 hs
    · exact h.2.2 hk
  · rw [← hconj]; exact isInternalSemidirectProduct_conj_smul hE₀split _
  · rw [← Subgroup.smul_sup, hconj]; exact hNE
  · intro k hk hk1
    obtain ⟨k₀, hk₀, rfl⟩ := Subgroup.mem_smul_pointwise_iff_exists k _ K₀ |>.1 hk
    have hk₀1 : k₀ ≠ 1 := fun h => hk1 (by rw [h]; simp)
    have hfree' := hfree k₀ hk₀ hk₀1
    rw [Prep03.cent1] at hfree'
    have hbot : MulAut.conj (n : G) • (U₀ ⊓ Subgroup.centralizer {k₀}) = ⊥ := by
      rw [hfree', Subgroup.smul_bot]
    rwa [Subgroup.smul_inf, smul_centralizer_singleton] at hbot

end

end CFSG.FeitThompson.Proofs
