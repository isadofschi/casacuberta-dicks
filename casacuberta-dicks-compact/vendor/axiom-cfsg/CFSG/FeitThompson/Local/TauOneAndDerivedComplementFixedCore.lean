/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/TauOneAndDerivedComplementFixedCore.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.DadeData
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TauTwoPrimes
public import CFSG.FeitThompson.Definitions.TheThreeTauPrimeSets
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
import CFSG.FeitThompson.Foundations.QuotientActsOnAbelianNormal
import CFSG.FeitThompson.Foundations.SolvableGroupElemAbelianMinNormal
import CFSG.FeitThompson.Foundations.SolvableHallConjugacy
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CentralProductPlaneCentralizer
public import CFSG.FeitThompson.Local.CharacteristicCriticalSubgroup
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
import CFSG.FeitThompson.Local.ControlledNormalElementaryPlane
import CFSG.FeitThompson.Local.ControlledPlaneCentralizersPrimeCore
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
import CFSG.FeitThompson.Local.CriticalRegularComplementFixedPoints
import CFSG.FeitThompson.Local.CyclicCentralizerFactorRestriction
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FittingOverlapPrimeCoreNoncyclic
import CFSG.FeitThompson.Local.FittingSplitsNormalHall
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.InvariantComplementFittingSelfCentralizing
import CFSG.FeitThompson.Local.InvariantHallSubgroupsConjugate
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
import CFSG.FeitThompson.Local.OutsideSigmaPlaneComplementNormality
import CFSG.FeitThompson.Local.PLengthOneNormalComplementElementSubgroup
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
import CFSG.FeitThompson.Local.PLengthOneSubgroupInheritance
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
import CFSG.FeitThompson.Local.PrimeCentralizerAbelianCommutatorConjugates
import CFSG.FeitThompson.Local.PrimeCentralizerMinimalFittingAbelian
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
import CFSG.FeitThompson.Local.PrimeExtensionMaximalInvariantSubgroup
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SigmaComplementPrimeData
import CFSG.FeitThompson.Local.SigmaComplementThreeHallFactors
import CFSG.FeitThompson.Local.SigmaCoreComplementFixedInDerived
import CFSG.FeitThompson.Local.SignalizerNilpotentSupportingCore
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.Local.TauOnePrimeCentralizerInclusion
import CFSG.FeitThompson.Local.ThreePrimeComplementDecomposition
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.Representations.ChiefActionKernelNormalQuotientLayers
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
import CFSG.FeitThompson.Representations.PrimeCentralTorsionCharacteristic
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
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
open CFSG.FeitThompson.Prep09

universe u

variable {G : Type*} [Group G]

theorem map_subtype_centralizer_subgroupOf {J X : Subgroup G} (hXJ : X ≤ J) :
    (centralizer ((X.subgroupOf J : Subgroup ↥J) : Set ↥J)).map J.subtype =
      J ⊓ centralizer (X : Set G) := by
  rw [centralizer_subgroupOf_of_le hXJ, Subgroup.subgroupOf_map_subtype, inf_comm]

theorem sup_inf_centralizer_commutator_eq_of_le_normalizer [Finite G] {A K : Subgroup G}
    (hA : IsMulCommutative ↥A) (hKA : K ≤ normalizer (A : Set G))
    (hcop : (Nat.card ↥K).Coprime (Nat.card ↥A)) :
    (A ⊓ centralizer (K : Set G)) ⊔ ⁅A, K⁆ = A := by
  have hAL : A ≤ A ⊔ K := le_sup_left
  have hKL : K ≤ A ⊔ K := le_sup_right
  have hVnormal : (A.subgroupOf (A ⊔ K)).Normal :=
    Subgroup.normal_subgroupOf_of_le_normalizer (sup_le Subgroup.le_normalizer hKA)
  have hcop' : (Nat.card ↥(K.subgroupOf (A ⊔ K))).Coprime
      (Nat.card ↥(A.subgroupOf (A ⊔ K))) := by
    rw [natCard_subgroupOf_of_le' hKL, natCard_subgroupOf_of_le' hAL]; exact hcop
  have key := sup_inf_centralizer_commutator_eq (A.subgroupOf (A ⊔ K)) (K.subgroupOf (A ⊔ K))
    (isMulCommutative_subgroupOf_of_isMulCommutative hA) hcop'
  have hmap := congrArg (Subgroup.map (A ⊔ K).subtype) key
  rw [Subgroup.map_sup, Subgroup.map_inf _ _ _ (A ⊔ K).subtype_injective,
    map_subtype_centralizer_subgroupOf hKL, Subgroup.map_subgroupOf_eq_of_le hAL,
    commutator_subgroupOf hAL hKL,
    Subgroup.map_subgroupOf_eq_of_le (commutator_le_sup A K)] at hmap
  rwa [← inf_assoc, inf_eq_left.2 hAL] at hmap

theorem exists_prime_natCard_le_of_ne_bot [Finite G] {Y : Subgroup G} (hY : Y ≠ ⊥) :
    ∃ (r : ℕ) (R : Subgroup G), r.Prime ∧ R ≤ Y ∧ Nat.card ↥R = r ∧ r ∣ Nat.card ↥Y := by
  obtain ⟨r, hr, hrd⟩ := Nat.exists_prime_and_dvd (fun h => hY (Subgroup.card_eq_one.1 h))
  obtain ⟨x, hxY, hx⟩ := exists_mem_orderOf_eq_of_dvd hr hrd
  exact ⟨r, zpowers x, hr, Subgroup.zpowers_le.2 hxY, by rw [Nat.card_zpowers, hx], hrd⟩

theorem FTS_tau_one_and_derived_complement_fixed_core
    (h₁ : Statements.FBG_sigma_core_normal_hall.{u})
    (_h₂ : Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₃ : Statements.FTS_admissible_tau_one_prime_centralizer_inclusion.{u})
    (h₄ : Statements.FTS_outside_sigma_plane_structure.{u})
    (_h₅ : Statements.FTS_plane_maximal_overgroups.{u}) :
    Statements.FTS_tau_one_and_derived_complement_fixed_core.{u} := by
  intro G _ _ hG M hM E hEM hsemi E₁ hE₁E hE₁ne hE₁hall
  have hG4 : _root_.CFSG.FeitThompson.IsOddSimpleMinimal G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hG7 : CFSG.FeitThompson.IsFTAmbient G :=
    ⟨hG.isSimpleGroup, hG.not_isMulCommutative, hG.odd_natCard, hG.isSolvable_of_ne_top⟩
  have hG8 : CFSG.FeitThompson.Prep08.IsMinimalSimpleOddOrder G :=
    ⟨hG.isSimpleGroup, hG.not_isMulCommutative, hG.odd_natCard, hG.isSolvable_of_ne_top⟩
  set U : Subgroup G := centIn (sigmaCore M) (E₁ : Set G) ⊓
    centIn (sigmaCore M) ((⁅E, E⁆ : Subgroup G) : Set G)
  have hUS : U ≤ sigmaCore M := le_trans inf_le_left inf_le_left
  have htwo : (tauTwoPrimes M).Nonempty → U = ⊥ := by
    rintro ⟨p, hp⟩
    obtain ⟨hpp, hpσ, hprank⟩ := mem_tauTwoPrimes_iff.1 hp
    obtain ⟨hπE, hrank, -, -, -, -, -, -⟩ :=
      FNI_sigma_complement_prime_data h₁ G hG4 M E ⟨hM, hsemi⟩
    obtain ⟨A0, hA0M, hA0⟩ := exists_isPlaneAt_of_elementaryAbelianPRank_eq_two hpp hprank
    have hpM : p ∣ Nat.card ↥M :=
      dvd_trans (by rw [hA0.2]; exact dvd_pow_self p two_ne_zero)
        (Subgroup.card_dvd_of_le hA0M)
    have hpE : p ∈ _root_.CFSG.FeitThompson.primeDivisorsOf ↥E := by
      rw [hπE]
      exact ⟨_root_.CFSG.FeitThompson.mem_primeDivisorsOf.2 ⟨hpp, hpM⟩, hpσ⟩
    obtain ⟨A, hAE, hA⟩ :=
      exists_isPlaneAt_of_elementaryAbelianPRank_eq_two hpp (by rw [(hrank p hpE).1, hprank])
    have hAM : A ≤ M := hAE.trans hEM
    have hAexp : ∀ x ∈ A, x ^ p = 1 := (isElementaryAbelian_iff.1 hA.1).2
    have hAnorm : E ≤ normalizer (A : Set G) :=
      FTS_outside_sigma_plane_complement_normality h₄ G hG8 M A E p hM hpp hpσ hAM hA hEM
        hsemi hAE
    have hSA : sigmaCore M ⊓ centralizer (A : Set G) = ⊥ :=
      (h₄ G hG8 M A p hM hpp hpσ hAM hA).2.1
    obtain ⟨r, R, hr, hRE₁, hRcard, hrd⟩ := exists_prime_natCard_le_of_ne_bot hE₁ne
    have hrτ : r ∈ tau1Primes M := by
      refine isPiSubgroup_iff.1 hE₁hall.isPiSubgroup r ?_
      rw [natCard_subgroupOf_of_le' hE₁E]
      exact Nat.mem_primeFactors.2 ⟨hr, hrd, Nat.card_pos.ne'⟩
    have hpnotE₁ : ¬ p ∣ Nat.card ↥E₁ := by
      intro hd
      have hmem : p ∈ tau1Primes M := by
        refine isPiSubgroup_iff.1 hE₁hall.isPiSubgroup p ?_
        rw [natCard_subgroupOf_of_le' hE₁E]
        exact Nat.mem_primeFactors.2 ⟨hpp, hd, Nat.card_pos.ne'⟩
      have h2 := (mem_tau1Primes_iff.1 hmem).2.2.2.1
      rw [hprank] at h2
      exact absurd h2 (by norm_num)
    have hcop : (Nat.card ↥E₁).Coprime (Nat.card ↥A) := by
      rw [hA.2]
      exact Nat.Coprime.pow_right _ ((Nat.Prime.coprime_iff_not_dvd hpp).2 hpnotE₁).symm
    have hsplit : (A ⊓ centralizer (E₁ : Set G)) ⊔ ⁅A, E₁⁆ = A :=
      sup_inf_centralizer_commutator_eq_of_le_normalizer hA.isMulCommutative
        (hE₁E.trans hAnorm) hcop
    have hUcomm : U ≤ centralizer (A : Set G) := by
      intro u hu
      obtain ⟨⟨huS, huE₁⟩, ⟨-, huE'⟩⟩ := hu
      have hcommAE : (⁅A, E₁⁆ : Subgroup G) ≤ ⁅E, E⁆ := commutator_mono hAE hE₁E
      have hu2 : u ∈ centralizer ((⁅A, E₁⁆ : Subgroup G) : Set G) :=
        Subgroup.centralizer_le (by exact_mod_cast hcommAE) huE'
      have hu1 : u ∈ centralizer ((A ⊓ centralizer (E₁ : Set G) : Subgroup G) : Set G) := by
        rw [Subgroup.mem_centralizer_iff]
        intro y hy
        obtain ⟨hyA, hyE₁⟩ := hy
        by_cases hy1 : y = 1
        · simp [hy1]
        ·
          have hyord : orderOf y = p := by
            have hd : orderOf y ∣ p := orderOf_dvd_of_pow_eq_one (hAexp y hyA)
            rcases (Nat.dvd_prime hpp).1 hd with h | h
            · exact absurd (orderOf_eq_one_iff.1 h) hy1
            · exact h
          have hyR : (zpowers y : Subgroup G) ≤ centIn E (R : Set G) := by
            refine le_inf (Subgroup.zpowers_le.2 (hAE hyA)) (Subgroup.zpowers_le.2 ?_)
            exact Subgroup.mem_centralizer_iff.2 fun g hg =>
              Subgroup.mem_centralizer_iff.1 hyE₁ g (hRE₁ hg)
          have hincl := FTS_tau_one_prime_centralizer_inclusion h₃ G hG M hM E hEM hsemi
            r p hr hpp hrτ R (hRE₁.trans hE₁E) hRcard (zpowers y) hyR
            (by rw [Nat.card_zpowers, hyord])
          have huR : u ∈ centIn (sigmaCore M) (R : Set G) :=
            ⟨huS, Subgroup.centralizer_le (by exact_mod_cast hRE₁) huE₁⟩
          exact Subgroup.mem_centralizer_iff.1 (hincl huR).2 y (Subgroup.mem_zpowers y)
      rw [← hsplit]
      exact mem_centralizer_sup hu1 hu2
    rw [eq_bot_iff, ← hSA]
    exact le_inf hUS hUcomm
  refine ⟨?_, htwo⟩
  rcases Set.eq_empty_or_nonempty (tauTwoPrimes M) with hτ₂ | hτ₂
  ·
    obtain ⟨F₁, F₂, F₃, hsplit, -⟩ :=
      FNI_sigma_complement_three_factors h₁ G hG4 M E ⟨hM, hsemi⟩
    have hF₂ : F₂ = ⊥ := by
      refine Subgroup.card_eq_one.1 ?_
      by_contra hne
      obtain ⟨q, hq, hqd⟩ := Nat.exists_prime_and_dvd hne
      have hmem : q ∈ (Nat.card ↥(F₂.subgroupOf E)).primeFactors := by
        rw [natCard_subgroupOf_of_le' hsplit.le_E₂]
        exact Nat.mem_primeFactors.2 ⟨hq, hqd, Nat.card_pos.ne'⟩
      have hq2 := isPiSubgroup_iff.1 hsplit.isHall_E₂.isPiSubgroup q hmem
      rw [hτ₂] at hq2
      exact hq2
    have hEsup : F₃ ⊔ F₁ = E := by
      have h := hsplit.outer.sup_eq
      rwa [hF₂, bot_sup_eq] at h
    have hcommE : (⁅E, E⁆ : Subgroup G) ≤ E := (commutator_le_sup E E).trans (by simp)
    have hFsup : (⁅E, E⁆ : Subgroup G) ⊔ F₁ = E :=
      le_antisymm (sup_le hcommE hsplit.le_E₁)
        (le_trans (le_of_eq hEsup.symm)
          (sup_le (le_sup_of_le_left hsplit.le_commutator_E₃) le_sup_right))
    have hEne : E ≠ ⊤ := fun h => hM.1 (top_le_iff.1 (h ▸ hEM))
    have hEsolv : Group.IsSolvable ↥E := hG.isSolvable_of_ne_top E hEne
    obtain ⟨g, hg⟩ := exists_conj_smul_eq_of_isHallSubgroup
      (isHallSubgroup_iff_isHallPiSubgroup.2 hsplit.isHall_E₁)
      (isHallSubgroup_iff_isHallPiSubgroup.2 hE₁hall)
    have hgG : MulAut.conj (g : G) • F₁ = E₁ := conj_smul_eq_of_subgroupOf hsplit.le_E₁ hE₁E hg
    have hEE₁ : (⁅E, E⁆ : Subgroup G) ⊔ E₁ = E := by
      have h1 : MulAut.conj (g : G) • ((⁅E, E⁆ : Subgroup G) ⊔ F₁) = E := by
        rw [hFsup, conj_smul_eq_self_iff_mem_normalizer]
        exact Subgroup.le_normalizer g.2
      rwa [Subgroup.smul_sup, hgG, conj_smul_eq_self_iff_mem_normalizer.2
        (le_normalizer_commutator_self (S := E) Subgroup.le_normalizer g.2)] at h1
    have hUE : U ≤ sigmaCore M ⊓ centralizer (E : Set G) := by
      intro u hu
      obtain ⟨⟨huS, huE₁⟩, ⟨-, huE'⟩⟩ := hu
      exact ⟨huS, hEE₁ ▸ mem_centralizer_sup huE' huE₁⟩
    exact hUE.trans (FTS_complement_fixed_core_contained_derived G hG7 M hM E hEM hsemi)
  · rw [htwo hτ₂]; exact bot_le

end

end CFSG.FeitThompson.Proofs
