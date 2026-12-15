/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/TypeIFrobeniusCoherentFamily.lean`.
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
public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.DadeData
public import CFSG.FeitThompson.Definitions.DadeSupportExtension
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.LocalTypeI
public import CFSG.FeitThompson.Definitions.NormalInducedCharacterFamily
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TISubsetWithItsExactNormalizer
public import CFSG.FeitThompson.Definitions.TheLocalFrobeniusTypePredicate
public import CFSG.FeitThompson.Definitions.TheWitnessedPConfiguration
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.NilpotentNormalizerCondition
import CFSG.FeitThompson.Foundations.OrderDescentProperSubgroup
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CentralProductPlaneCentralizer
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
import CFSG.FeitThompson.Local.HallCoreInSigmaCore
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SupportingFrobeniusComplementShape
import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.OddOrder.TypeIIntersectionInSupportingKernel
import CFSG.FeitThompson.Representations.CentralActionCasesComplementOrderBound
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
import CFSG.FeitThompson.Representations.DadeInductionExtendedSupportTypeII
public import CFSG.FeitThompson.Representations.DadeMapWellDefinedLinear
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
import CFSG.FeitThompson.Representations.FrobeniusKernelInductionIrreducible
public import CFSG.FeitThompson.Representations.FrobeniusReciprocityClassFunctions
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
import CFSG.FeitThompson.Representations.NormalKernelLayerWeightedDegreeSum
public import CFSG.FeitThompson.Representations.NormalSubgroupInduction
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.OrientedSeparationFullCoreDadeSupports
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
import CFSG.FeitThompson.Representations.SolvableFrobeniusKernelInducedIndexDegree
import CFSG.FeitThompson.Representations.TISetDadeData
import CFSG.FeitThompson.Representations.TypeIAlternativesFrobeniusDadeCoherence
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.SignalizerTypeStatements
public import CFSG.FeitThompson.Statements.TauThirteenTypeIStatements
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
public import Mathlib.Algebra.Order.Antidiag.Prod
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Nat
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
public import Mathlib.Analysis.Normed.Ring.Lemmas
public import Mathlib.Analysis.Real.Sqrt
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
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.Int.Order.Units
public import Mathlib.Data.Matrix.Mul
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
public import Mathlib.Data.Set.Finite.Range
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
public import Mathlib.LinearAlgebra.ExteriorPower.Basis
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
public import Mathlib.Logic.Equiv.Fintype
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.ArithmeticFunction.Misc
public import Mathlib.NumberTheory.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms
public import Mathlib.Order.Bounds.Defs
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
public import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs
public import Mathlib.RingTheory.MvPolynomial.Symmetric.NewtonIdentities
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
public import Mathlib.Tactic.FinCases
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
public import Mathlib.Tactic.Positivity.Basic
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Topology.Sheaves.Init

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup Pointwise CFSG.FeitThompson
  CFSG.FeitThompson

universe u

variable {G : Type*} [Group G] [Finite G]

theorem dadeMapFun_eq_dadeSupportExtension {L : Subgroup G} {A : Set G} {J : G → Subgroup G}
    (hD : IsDadeData L A J) {f : ↥L → ℂ} (hf : f ∈ dadeDomain L A) :
    dadeMapFun L A J f = dadeSupportExtension A J (extendByZero L f) :=
  (coe_dadeMap hD ⟨f, hf⟩).symm.trans (dadeMap_apply_coe hD ⟨f, hf⟩)

theorem FCH_type_I_frobenius_coherent_family
    (h₁ : Statements.FPF_type_I_frobenius.{u})
    (h₂ : Statements.FTS_type_I_dade_support.{u}) :
    Statements.FCH_type_I_frobenius_coherent_family.{u} := by
  classical
  intro G _ _ hG L hL hI
  let _ : Fintype ↥L := CFSG.FeitThompson.subgroupFintype L
  have hG5 : Prep05.IsMinimalSimpleOdd G :=
    { odd_natCard := hG.odd_natCard
      isSimpleGroup := hG.isSimpleGroup
      not_isMulCommutative := hG.not_isMulCommutative
      isSolvable_of_ne_top := hG.forall_isSolvable }
  have hG9 : Prep09.IsMinimalSimpleOddOrder G :=
    { odd_natCard := hG.odd_natCard
      isSimpleGroup := hG.isSimpleGroup
      not_isMulCommutative := hG.not_isMulCommutative
      isSolvable_of_ne_top := hG.forall_isSolvable }
  obtain ⟨E, hEL, hEbot, hsemi, hfree⟩ := h₁ G hG5 L hL hI
  obtain ⟨hsig, -, -, -, -, hdade, -, -, -⟩ := h₂ G hG9 L hL hI
  have hHL : Prep03.hallCoreIn L ≤ L := Subgroup.map_subtype_le _
  have hsub : (Prep03.hallCoreIn L).subgroupOf L = hallCore ↥L :=
    Subgroup.comap_map_eq_self_of_injective L.subtype_injective _
  have hnormal : ((Prep03.hallCoreIn L).subgroupOf L).Normal := by
    rw [hsub]; exact hallCore_normal
  have hmul : ((Prep03.hallCoreIn L : Set G)) * ((E : Set G)) = (L : Set G) :=
    hsemi.coe_eq_mul.symm
  have hdisj : Prep03.hallCoreIn L ⊓ E = ⊥ := hsemi.inf_eq_bot
  have hfreeG : ∀ e ∈ E, e ≠ 1 → Prep03.hallCoreIn L ⊓ centralizer ({e} : Set G) = ⊥ := by
    intro e he he1
    have h := hfree e he he1
    rwa [Prep05.centralizerIn_eq, centralizer_coe_zpowers] at h
  have hHne : Prep03.hallCoreIn L ≠ ⊥ := fun h =>
    hI.hallCore_ne_bot ((Subgroup.map_eq_bot_iff_of_injective _ L.subtype_injective).1 h)
  have hcard : Nat.card ↥(Prep03.hallCoreIn L) = Nat.card ↥(hallCore ↥L) :=
    (Nat.card_congr ((hallCore ↥L).equivMapOfInjective _ L.subtype_injective).toEquiv).symm
  have hA : {a : G | a ∈ L ∧ a ≠ 1 ∧ Prep03.cent1 (Prep03.hallCoreIn L) a ≠ ⊥}
      = (Prep03.hallCoreIn L : Set G) \ {1} := by
    have := hnormal
    ext a
    simp only [Set.mem_ofPred_eq, Set.mem_sdiff, Set.mem_singleton_iff, SetLike.mem_coe,
      Prep03.cent1]
    constructor
    · rintro ⟨haL, ha1, hcent⟩
      refine ⟨?_, ha1⟩
      by_contra hnot
      exact hcent (inf_centralizer_singleton_eq_bot_of_mem_of_notMem hmul hdisj hfreeG haL hnot)
    · rintro ⟨haH, ha1⟩
      refine ⟨hHL haH, ha1, fun hbot => ha1 ?_⟩
      have hmem : a ∈ Prep03.hallCoreIn L ⊓ centralizer ({a} : Set G) :=
        ⟨haH, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.2 rfl⟩
      rw [hbot] at hmem
      simpa using hmem
  have hAeq : Prep09.coreFixedSet (Prep09.hallCoreIn L) L
      = (Prep03.hallCoreIn L : Set G) \ {1} := hA
  have hdade' : IsDadeData L ((Prep03.hallCoreIn L : Set G) \ {1}) Prep03.sigR := by
    rw [← hAeq]
    refine isDadeData_congr hdade fun a ha => ?_
    rw [hAeq] at ha
    have ha1 : a ≠ 1 := by simpa using ha.2
    rw [Prep09.sigmaSignalizerOn_of_mem (hsig ▸ ha.1) ha1]
    rfl
  have hc : FrobeniusDade.IsSetup L (Prep03.hallCoreIn L) E Prep03.sigR :=
    { odd_card := (odd_natCard_lt_natCard_of_ne_top hG.odd_natCard hL.1).2
      le_left := hHL
      le_right := hEL
      le_normalizer := hsemi.le_normalizer
      sup_eq := hsemi.sup_eq
      inf_eq_bot := hdisj
      ne_bot_left := hHne
      ne_bot_right := hEbot
      free := hfreeG
      isNilpotent := isNilpotent_hallCoreIn L
      isDadeData := hdade' }
  have hfam : hc.family = Prep03.hallIndFamily L := by
    change indFam ((Prep03.hallCoreIn L).subgroupOf L)
      (nonprincipalIrr ↥((Prep03.hallCoreIn L).subgroupOf L)) = Prep03.hallIndFamily L
    rw [hsub]
    ext f
    simp only [Prep03.hallIndFamily, Set.mem_ofPred_eq, mem_indFam, mem_nonprincipalIrr]
    exact ⟨fun ⟨θ, ⟨hθ, hθ1⟩, h⟩ => ⟨θ, hθ, hθ1, h⟩, fun ⟨θ, hθ, hθ1, h⟩ => ⟨θ, ⟨hθ, hθ1⟩, h⟩⟩
  have halt :
      ((∀ g : G, (fun x => g⁻¹ * x * g) '' ((Prep03.hallCoreIn L : Set G) \ {1})
            = (Prep03.hallCoreIn L : Set G) \ {1} ↔ g ∈ L) ∧
          ∀ g ∉ L, ((Prep03.hallCoreIn L : Set G) \ {1}) ∩
            (fun x => g⁻¹ * x * g) '' ((Prep03.hallCoreIn L : Set G) \ {1}) = ∅) ∨
        IsMulCommutative ↥(Prep03.hallCoreIn L) ∨
        ∀ p : ℕ, p.Prime → p ∣ Nat.card ↥(Prep03.hallCoreIn L) →
          Monoid.exponent ↥E ∣ p - 1 := by
    have hsharp : hallCoreSharp L = (Prep03.hallCoreIn L : Set G) \ {1} := hallCoreSharp_eq L
    obtain ⟨E₀, hFrob, halt⟩ := hI.exists_isFrobeniusType
    rcases halt with hti | ⟨habel, -⟩ | ⟨hexp, -⟩
    · refine Or.inl ⟨fun g => ?_, fun g hg => ?_⟩
      · rw [← hsharp, ← mem_normalizer_iff_conjInv_image_eq, hti.normalizer_eq]
      · rw [← hsharp]
        exact Set.disjoint_iff_inter_eq_empty.1 (hti.disjoint_image_conj_inv hg)
    · refine Or.inr (Or.inl ?_)
      have := habel
      rw [Prep03.hallCoreIn]
      infer_instance
    · refine Or.inr (Or.inr fun p hp hpd => ?_)
      have hexpE₀ : Monoid.exponent ↥E₀ = Monoid.exponent ↥E := by
        have hn : (hallCore ↥L).Normal := hallCore_normal
        have h1 : (↥L ⧸ hallCore ↥L) ≃* ↥E₀ := hFrob.isComplement'.symm.QuotientMulEquiv
        have h2 : (↥L ⧸ hallCore ↥L) ≃* ↥(E.subgroupOf L) := by
          have h := hc.isComplement'_core
          rw [show hc.core = hallCore ↥L from hsub] at h
          exact h.symm.QuotientMulEquiv
        rw [(Monoid.exponent_eq_of_mulEquiv h1).symm.trans (Monoid.exponent_eq_of_mulEquiv h2),
          Monoid.exponent_eq_of_mulEquiv (Subgroup.subgroupOfEquivOfLe hEL)]
      rw [← hexpE₀]
      exact hexp p (Nat.mem_primeFactors.2 ⟨hp, hcard ▸ hpd, Nat.card_pos.ne'⟩)
  have hrel : (Prep03.hallCoreIn L).relIndex L = Nat.card ↥E := by
    have h1 : Nat.card ↥(Prep03.hallCoreIn L) * (Prep03.hallCoreIn L).relIndex L
        = Nat.card ↥L := by
      rw [Subgroup.relIndex, ← Nat.card_congr (Subgroup.subgroupOfEquivOfLe hHL).toEquiv]
      exact Subgroup.card_mul_index _
    exact Nat.eq_of_mul_eq_mul_left Nat.card_pos (h1.trans hsemi.natCard_eq_mul)
  have h3 : 1 < Nat.card ↥(Prep03.hallCoreIn L) := by
    have : Nontrivial ↥(Prep03.hallCoreIn L) := (Subgroup.nontrivial_iff_ne_bot _).2 hHne
    exact Finite.one_lt_card
  have h4 : 1 < (Prep03.hallCoreIn L).relIndex L := by
    rw [hrel]
    have : Nontrivial ↥E := (Subgroup.nontrivial_iff_ne_bot _).2 hEbot
    exact Finite.one_lt_card
  have h5 : 2 * (Prep03.hallCoreIn L).relIndex L ≤ Nat.card ↥(Prep03.hallCoreIn L) - 1 := by
    have := hnormal
    have hVne : (Prep03.hallCoreIn L).subgroupOf L ≠ ⊥ := by
      rw [hsub]; exact hI.hallCore_ne_bot
    have key := two_mul_natCard_le_natCard_sub_one (E := E.subgroupOf L) hc.odd_card hVne
      (free_subgroupOf hHL hfreeG)
    rwa [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hEL).toEquiv,
      Nat.card_congr (Subgroup.subgroupOfEquivOfLe hHL).toEquiv, ← hrel] at key
  have hcoh : ∃ ν : (↥L → ℂ) → (G → ℂ),
      Prep03.IsCoherentOn (Prep03.hallIndFamily L) (fun f => Prep03.tauHall L f) ν := by
    obtain ⟨ν, hν⟩ := isCoherent_iff.1 (hc.isCoherent_tau halt)
    refine ⟨fun f => if h : f ∈ Submodule.span ℤ (Prep03.hallIndFamily L)
        then (ν ⟨f, hfam ▸ h⟩ : G → ℂ) else 0, ⟨⟨?_, ?_, ?_⟩, ?_⟩⟩
    · intro f hf g hg
      simp only [dite_eq_left hf, dite_eq_left hg, dite_eq_left (add_mem hf hg)]
      have h : (⟨f + g, hfam ▸ add_mem hf hg⟩ : Submodule.span ℤ hc.family)
          = ⟨f, hfam ▸ hf⟩ + ⟨g, hfam ▸ hg⟩ := rfl
      rw [h, map_add]
      rfl
    · intro f hf
      simp only [dite_eq_left hf]
      exact (ν _).2
    · intro f hf g hg
      simp only [dite_eq_left hf, dite_eq_left hg]
      exact hν.inner_eq _ _
    · intro f hf hf1
      simp only [dite_eq_left hf]
      have hf0 : f ∈ charSpanZero hc.family := mem_charSpanZero.2 ⟨hfam ▸ hf, hf1⟩
      have hz : (⟨f, hfam ▸ hf⟩ : Submodule.span ℤ hc.family)
          = Submodule.inclusion (charSpanZero_le hc.family) ⟨f, hf0⟩ := rfl
      rw [hz, hν.eq_on_zero, hc.coe_tau]
      exact dadeMapFun_eq_dadeSupportExtension hc.isDadeData
        (hc.mem_dadeDomain_of_mem_charSpanZero hc.family_subset_indFam_Irr hf0)
  have hdeg : ∃ φ ∈ Prep03.hallIndFamily L,
      φ 1 = ((Prep03.hallCoreIn L).relIndex L : ℂ) := by
    have hn : (hallCore ↥L).Normal := hallCore_normal
    have hsolv : Group.IsSolvable ↥(hallCore ↥L) := inferInstance
    have hne : (hallCore ↥L : Subgroup ↥L) ≠ ⊥ := hsub ▸ hc.core_ne_bot
    have hmul' : ((hallCore ↥L : Subgroup ↥L) : Set ↥L)
        * ((E.subgroupOf L : Subgroup ↥L) : Set ↥L) = Set.univ := by
      rw [← hsub]; exact hc.mul_core_compl
    have hinf' : (hallCore ↥L : Subgroup ↥L) ⊓ E.subgroupOf L = ⊥ := by
      rw [← hsub]; exact hc.inf_core_compl
    have hC' : ∀ u ∈ E.subgroupOf L, u ≠ 1 →
        (hallCore ↥L : Subgroup ↥L) ⊓ Subgroup.centralizer {u} = ⊥ := by
      rw [← hsub]; exact hc.free_core
    obtain ⟨θ, hθ, hθne, -, -, hdeg⟩ :=
      exists_mem_Irr_indClassFun_mem_Irr_index (E := E.subgroupOf L) hne hmul' hinf' hC'
    exact ⟨indClassFun (hallCore ↥L) θ, ⟨θ, hθ, hθne, rfl⟩, by
      rw [hdeg, Subgroup.relIndex, hsub]⟩
  refine ⟨hA, hsig, h3, h4, h5, hdade', fun _ ha _ hb hab => hdade'.fusion ha hb hab,
    fun _ ha => ⟨hdade'.normal_subgroupOf ha, hdade'.sup_eq ha, hdade'.inf_eq_bot ha⟩,
    fun _ ha _ hb => hdade'.coprime_card ha hb, hfam ▸ hc.family_subset_Irr, ?_, ?_, hcoh, hdeg⟩
  ·
    intro f hf
    have h := hc.star_mem_family (hfam ▸ hf)
    rw [hfam] at h
    exact h
  ·
    rw [← hfam]
    have hfin : hc.family.Finite := hc.family_finite
    have := hfin.to_subtype
    exact Set.one_lt_ncard_iff_nontrivial.2 hc.family_nontrivial

end

end CFSG.FeitThompson.Proofs
