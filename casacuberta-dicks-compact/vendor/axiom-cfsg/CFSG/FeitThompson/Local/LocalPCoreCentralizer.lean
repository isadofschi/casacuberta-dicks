/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/LocalPCoreCentralizer.lean`.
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
public import CFSG.FeitThompson.Definitions.TauTwoPrimes
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
import CFSG.FeitThompson.Local.BetaSylowNormalizerUniqueMaximal
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
import CFSG.FeitThompson.Local.CyclicCentralizerFactorRestriction
import CFSG.FeitThompson.Local.ExceptionalPrimeFixedConfiguration
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FittingSplitsNormalHall
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.KappaDerivedComplement
import CFSG.FeitThompson.Local.KappaFixedSubgroupDerivedAndHall
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
import CFSG.FeitThompson.Local.OutsideSigmaDerivedCentralizerCyclic
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.Local.ThreePrimeComplementDecomposition
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
import CFSG.FeitThompson.Representations.PrimeCentralTorsionCharacteristic
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
import CFSG.FeitThompson.Representations.ProductCharactersFullBasis
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
import CFSG.FeitThompson.Statements.TypeIIIIVExclusionStatements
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
public import Mathlib.Tactic.Basify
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
public import Mathlib

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

open _root_.Subgroup

variable {G : Type*} [Group G]

theorem exists_isSylowProduct_of_forall_prime [Finite G] (X : Subgroup G) (π : Set ℕ)
    (hπ : ∀ p ∈ π, p.Prime) : ∃ Y : Subgroup G, CFSG.FeitThompson.IsSylowProduct Y X π := by
  classical
  have hex : ∀ p : ℕ, ∃ R : Subgroup G,
      p.Prime → CFSG.FeitThompson.IsSylowSubgroupIn R X p := by
    intro p
    by_cases hp : p.Prime
    · have := Fact.mk hp
      obtain ⟨P⟩ : Nonempty (Sylow p ↥X) := inferInstance
      refine ⟨(P : Subgroup ↥X).map X.subtype, fun _ => ⟨Subgroup.map_subtype_le _, ?_⟩⟩
      rw [Subgroup.card_map_of_injective X.subtype_injective, P.card_eq_multiplicity]
    · exact ⟨⊥, fun h => absurd h hp⟩
  choose Q hQ using hex
  exact ⟨_, Q, fun p hp _ => hQ p (hπ p hp), rfl⟩

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

open _root_.Subgroup Pointwise CFSG.FeitThompson
open CFSG.FeitThompson

universe u

theorem FBG_local_p_core_centralizer
    (h₁ : Statements.FBG_nilpotent_sigma_core_fitting_structure.{u})
    (h₂ : Statements.FBG_nonnilpotent_sigma_core_hall_structure.{u})
    (h₃ : Statements.FBG_sigma_core_normal_hall.{u})
    (h₄ : Statements.FNI_kappa_local_pair.{u})
    (h₅ : Statements.FNI_kappa_semiprime_complement_existence.{u})
    (h₆ : Statements.FNI_kappa_trivial_residual_prime_fixed_core.{u})
    (_h₇ : Statements.FNI_outside_sigma_plane_sylow.{u})
    (_h₈ : Statements.FTS_outside_sigma_plane_structure.{u}) :
    Statements.FBG_local_p_core_centralizer.{u} := by
  intro G _ _ hG M K U hsetup hKbot
  have : Fintype G := Fintype.ofFinite G
  have hM := hsetup.isCoatom
  have hKM := hsetup.le_M_K
  have hKhall := hsetup.hall_K
  have hMsolv : Group.IsSolvable ↥M := hG.isSolvable M hM.1
  have hamb : Prep03.IsAmbient G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable⟩
  have hGmin : IsOddOrderMinimalSimple G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable⟩
  obtain ⟨hAne, hAcyc, hAle, hcentM'⟩ :=
    FBG_kappa_fixed_subgroup_derived_and_hall h₂ h₄ h₅ h₆ G hG M K hM hKbot hKM hKhall
  have hHall : Prep03.IsHallPiOf (kappaPrimes M) K M :=
    isHallPiOf_of_isHallPiSubgroup_subgroupOf hKM hKhall
  have hκ : (kappaPrimes M).Nonempty := by
    obtain ⟨p, hp, hpd⟩ := Nat.exists_prime_and_dvd (n := Nat.card ↥K)
      (fun h => hKbot (Subgroup.card_eq_one.1 h))
    exact ⟨p, hHall.2.1 p (Nat.mem_primeFactors.2 ⟨hp, hpd, Nat.card_pos.ne'⟩)⟩
  set A : Subgroup G := centralizerWithin (sigmaCore M) K with hAdef
  have hsetupκ : Prep03.IsKappaSetup G M K A (K ⊔ A) :=
    { ambient := hamb, isCoatom := hM, kappa_nonempty := hκ, isHall_K := hHall,
      A_eq := rfl, Z_eq := rfl }
  obtain ⟨-, -, hM'eq⟩ := FNI_kappa_derived_complement h₄ h₅ G M K A _ hsetupκ
  have hM'sup : (⁅M, M⁆ : Subgroup G) = sigmaCore M ⊔ U :=
    hM'eq U (isSemidirect_of_isInternalSemidirectProduct hsetup.semidirect_M)
      (isSemidirect_of_isInternalSemidirectProduct hsetup.semidirect_UK)
  have hM'set : ((⁅M, M⁆ : Subgroup G) : Set G) = (sigmaCore M : Set G) * (U : Set G) := by
    rw [hM'sup]
    exact Subgroup.coe_mul_of_right_le_normalizer_left _ _
      (hsetup.le_M_U.trans hsetup.semidirect_M.le_normalizer)
  have hM'M : (⁅M, M⁆ : Subgroup G) ≤ M :=
    Subgroup.commutator_le.2 fun x hx y hy => by
      rw [commutatorElement_def]
      exact M.mul_mem (M.mul_mem (M.mul_mem hx hy) (M.inv_mem hx)) (M.inv_mem hy)
  have hnotcyc : ¬ IsCyclic ↥(hallCoreIn M) := by
    intro hcyc
    by_cases hnil : Group.IsNilpotent ↥(sigmaCore M)
    ·
      obtain ⟨Y, hY⟩ := exists_isSylowProduct_of_forall_prime (mixedFitting M)
        {p : ℕ | p.Prime ∧ p ∉ sigmaPrimes M} (fun _ hp => hp.1)
      obtain ⟨hHS, -, hYcyc, hYτ, hdp, -, -, -, -⟩ := h₁ G hG M hM hnil Y hY
      have hScyc : IsCyclic ↥(sigmaCore M) := hHS ▸ hcyc
      have hcop : (Nat.card ↥(sigmaCore M)).Coprime (Nat.card ↥Y) :=
        coprime_natCard_of_primeFactors_disjoint
          (fun r hr => isPiSubgroup_iff.1 (isPiSubgroup_sigmaCore M) r hr)
          (fun r hr => hYτ (Finset.mem_coe.2 hr))
          (fun r hrσ hrτ => (mem_tauTwoPrimes_iff.1 hrτ).2.1 hrσ)
      have : IsCyclic (↥(sigmaCore M) × ↥Y) := Group.isCyclic_prod_iff.2 ⟨hScyc, hYcyc, hcop⟩
      have hFcyc : IsCyclic ↥(mixedFitting M) := isCyclic_of_mulEquiv hdp.mulEquivProd
      have hM'cent : (⁅M, M⁆ : Subgroup G) ≤
          centralizer ((mixedFitting M : Subgroup G) : Set G) :=
        commutator_le_centralizer_of_isCyclic (le_normalizer_mixedFitting M)
      have hM'F : (⁅M, M⁆ : Subgroup G) ≤ mixedFitting M := by
        rw [mixedFitting_eq] at hM'cent ⊢
        exact le_map_fittingRaw_of_le_centralizer hM'M hM'cent
      have hM'cyc : IsCyclic ↥(⁅M, M⁆ : Subgroup G) := Subgroup.isCyclic_of_le hM'F
      have hM'ab : IsMulCommutative ↥(⁅M, M⁆ : Subgroup G) := IsCyclic.isMulCommutative
      have hM''bot : ⁅(⁅M, M⁆ : Subgroup G), (⁅M, M⁆ : Subgroup G)⁆ = ⊥ :=
        Subgroup.commutator_eq_bot_iff_le_centralizer.2
          (Subgroup.le_centralizer_iff_isMulCommutative.2 hM'ab)
      exact hAne (le_bot_iff.1 (hM''bot ▸ (hAle.trans inf_le_right)))
    ·
      obtain ⟨-, hstruct, -⟩ := h₂ G hG M hM hnil
      obtain ⟨hsd, -, hAprime⟩ := hstruct K hKM hKhall
      obtain ⟨-, U₀, E₁, -, -, -, -, -, -, -, -, hXcent, -, -⟩ := h₅ G hamb M K hM hκ hHall
      have hcentS : ∀ k ∈ K, k ≠ 1 → sigmaCore M ⊓ centralizer ({k} : Set G) = A := by
        intro k hk hk1
        have hz := hXcent (zpowers k) (Subgroup.zpowers_le_of_mem hk)
          (fun h => hk1 (Subgroup.zpowers_eq_bot.1 h))
        rw [show Prep03.cent (sigmaCore M) ((zpowers k : Subgroup G) : Set G)
            = sigmaCore M ⊓ centralizer ((zpowers k : Subgroup G) : Set G) from rfl,
          centralizer_coe_zpowers] at hz
        exact hz
      obtain ⟨⟨-, hHallS⟩, -, hSle⟩ := h₃ G hGmin M hM
      have hcpfs := isCommonPrimeFixedSetup_subgroupOf hG.odd_natCard hMsolv hKbot hsd hnil
        hAprime (Z := A) rfl rfl hcentS hHallS hSle
      obtain ⟨hqβ, Q, hQn⟩ := mem_betaPrimes_of_isCommonPrimeFixedSetup hcpfs
      have := Fact.mk hAprime
      have := hQn
      have hmapcyc : IsCyclic ↥((hallCore ↥M).map M.subtype) := by
        rw [← hallCoreIn_eq]; exact hcyc
      have : IsCyclic ↥(hallCore ↥M) :=
        isCyclic_of_mulEquiv
          (Subgroup.equivMapOfInjective (hallCore ↥M) M.subtype M.subtype_injective).symm
      exact not_isPNarrow_of_mem_betaPrimes hqβ Q
        (isPNarrow_of_isCyclic hAprime (Subgroup.isCyclic_of_le (sylow_le_hallCore Q)))
  exact ⟨hAne, hAcyc, hAle, hnotcyc, hM'set, hcentM'⟩

end CFSG.FeitThompson.Proofs

end
