/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/NormalizerComplementPlaneAssembly.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
import CFSG.FeitThompson.Foundations.PiSubgroupInHallSolvable
import CFSG.FeitThompson.Foundations.QuotientActsOnAbelianNormal
import CFSG.FeitThompson.Foundations.SolvableGroupElemAbelianMinNormal
import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
import CFSG.FeitThompson.Local.CentralSylowFixedFreeCycle
import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FittingSplitsNormalHall
import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
import CFSG.FeitThompson.Local.NoncyclicSigmaNormalizer
import CFSG.FeitThompson.Local.NormalizerIntersectionSylow
import CFSG.FeitThompson.Local.OppositeSigmaPlaneCoreIntersection
import CFSG.FeitThompson.Local.OutsideSigmaNormalizerRankTwoPlane
import CFSG.FeitThompson.Local.OutsideSigmaPlaneComplementNormality
import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
import CFSG.FeitThompson.Local.PrimeCentralizerMinimalFittingAbelian
import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
import CFSG.FeitThompson.Local.QuotientFittingInvariantComplement
import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SecondCenterTorsionNoncyclic
import CFSG.FeitThompson.Local.SigmaCoreNormalHallDerived
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
import CFSG.FeitThompson.Representations.PrimeCentralTorsionCharacteristic
import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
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
import Mathlib

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup CFSG.FeitThompson CFSG.FeitThompson.Prep08

universe u

variable {G : Type*} [Group G]

theorem inf_left_eq_right_of_isInternalSemidirectProduct {X S E M : Subgroup G}
    (hX : FreeCore.IsInternalSemidirectProduct X S E) (hEM : E ≤ M) (hSM : S ⊓ M = ⊥) :
    M ⊓ X = E := by
  refine le_antisymm (fun x hx => ?_) (le_inf hEM hX.right_le)
  obtain ⟨s, hs, e, he, rfl⟩ := hX.exists_mul (Subgroup.mem_inf.1 hx).2
  have hsM : s ∈ M := by
    rw [show s = s * e * e⁻¹ by group]
    exact mul_mem (Subgroup.mem_inf.1 hx).1 (inv_mem (hEM he))
  have hs1 : s = 1 := Subgroup.mem_bot.1 (hSM ▸ Subgroup.mem_inf.2 ⟨hs, hsM⟩)
  simpa [hs1] using he

theorem FTS_normalizer_complement_plane_assembly
    (h₁ : Statements.FTS_outside_sigma_plane_structure.{u})
    (h₂ : Statements.FTS_plane_maximal_overgroups.{u}) :
    Statements.FTS_normalizer_complement_plane_assembly.{u} := by
  intro G _ _ hG M N Q q hM hN hMN hqM hQM hQcard hNQ hqN
  have := hG.isSimpleGroup
  have hq : q.Prime := prime_of_mem_sigmaPrimes hqM
  have hQN : Q ≤ N := le_trans Subgroup.le_normalizer hNQ
  have hQMN : Q ≤ M ⊓ N := le_inf hQM hQN
  have hQcardsub : Nat.card ↥(Q.subgroupOf (M ⊓ N)) = q ^ 1 := by
    rw [pow_one, Nat.card_congr (Subgroup.subgroupOfEquivOfLe hQMN).toEquiv, hQcard]
  obtain ⟨S, hS⟩ := (IsPGroup.of_card hQcardsub).exists_le_sylow
  set T : Subgroup G := (S : Subgroup ↥(M ⊓ N)).map (M ⊓ N).subtype with hTdef
  have hTsylow : IsSylowOf q T (M ⊓ N) := ⟨S, rfl⟩
  have hQT : Q ≤ T := by
    rw [hTdef, ← Subgroup.map_subgroupOf_eq_of_le hQMN]; exact Subgroup.map_mono hS
  obtain ⟨-, hTN⟩ := FTS_normalizer_intersection_sylow h₂ G hG M N Q T q hM hN hMN hqM hQM hQcard
    hNQ hTsylow hQT
  have hTp : IsPGroup q ↥T := hTsylow.isPGroup
  have hQTcard : Nat.card ↥(Q.subgroupOf T) = q := by
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hQT).toEquiv, hQcard]
  rcases characteristic_or_exists_isElementaryAbelian_natCard_eq_sq hq hTp hQTcard with
    hchar | ⟨A0, -, hA0ea, hA0card⟩
  ·
    exfalso
    have h := normalizer_le_normalizer_map_subtype T (Q.subgroupOf T)
    rw [Subgroup.map_subgroupOf_eq_of_le hQT] at h
    obtain ⟨S', hS'⟩ := hTN
    refine hqN (mem_sigmaPrimes_iff.2 ⟨hq, hQcard ▸ Subgroup.card_dvd_of_le hQN, S', ?_⟩)
    rw [hS']
    exact h.trans hNQ
  ·
    set A : Subgroup G := A0.map T.subtype with hAdef
    have hAT : A ≤ T := Subgroup.map_subtype_le _
    have hAea : IsElementaryAbelian q A := hA0ea.map_subtype
    have hAcard : Nat.card ↥A = q ^ 2 := by rw [hAdef, Subgroup.card_subtype, hA0card]
    have hplane : IsPlaneAt q A := ⟨hAea, hAcard⟩
    have hAMN : A ≤ M ⊓ N := hAT.trans hTsylow.le
    have hAM : A ≤ M := hAMN.trans inf_le_left
    have hAN : A ≤ N := hAMN.trans inf_le_right
    have hsolvN : Group.IsSolvable ↥N := hG.isSolvable_of_ne_top N hN.1
    have hApi : IsPiSubgroup (sigmaPrimes N)ᶜ (A.subgroupOf N) := by
      refine isPiSubgroup_iff.2 fun r hr => ?_
      have hcard : Nat.card ↥(A.subgroupOf N) = q ^ 2 := by
        rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hAN).toEquiv, hAcard]
      rw [hcard, Nat.primeFactors_pow _ two_ne_zero, hq.primeFactors] at hr
      simpa [Finset.mem_singleton.1 hr] using hqN
    obtain ⟨H, hHhall, hAH⟩ := exists_isHallSubgroup_ge_of_isPiSubgroup hApi
    set E : Subgroup G := H.map N.subtype with hEdef
    have hEN : E ≤ N := Subgroup.map_subtype_le _
    have hEsub : E.subgroupOf N = H :=
      Subgroup.comap_map_eq_self_of_injective N.subtype_injective _
    have hAE : A ≤ E := by
      rw [hEdef, ← Subgroup.map_subgroupOf_eq_of_le hAN]; exact Subgroup.map_mono hAH
    have hHallS : IsHallSubgroup (sigmaPrimes N) ((sigmaCore N).subgroupOf N) :=
      isHallSubgroup_subgroupOf_sigmaCore hG.not_isMulCommutative hG.odd_natCard
        hG.isSolvable_of_ne_top hN
    obtain ⟨hsup, hinf⟩ := sup_eq_and_inf_eq_bot_of_isHallSubgroup_compl (sigmaCore_le N) hEN
      hHallS (hEsub ▸ hHhall) (hEN.trans (le_normalizer_sigmaCore N))
    have hsemi : FreeCore.IsInternalSemidirectProduct N (sigmaCore N) E :=
      ⟨hsup, le_normalizer_sigmaCore N, disjoint_iff.2 hinf⟩
    have hEnormA : E ≤ normalizer ((A : Subgroup G) : Set G) :=
      FTS_outside_sigma_plane_complement_normality h₁ G hG N A E q hN hq hqN hAN hplane hEN
        hsemi hAE
    have hAnc : ¬ IsCyclic ↥A :=
      not_isCyclic_of_natCard_eq_sq_of_exponent hq hAcard fun x hx => hAea.pow_eq_one hx
    have hEM : E ≤ M :=
      hEnormA.trans (FTS_noncyclic_sigma_normalizer h₂ G hG M A q hM hqM hAM hAea.isPGroup hAnc)
    have hcore : sigmaCore N ⊓ M = ⊥ :=
      FTS_opposite_sigma_plane_core_intersection h₁ G hG M N A q hM hN hqM hqN hAMN hplane
    rw [inf_left_eq_right_of_isInternalSemidirectProduct hsemi hEM hcore]
    exact hsemi

end

end CFSG.FeitThompson.Proofs
